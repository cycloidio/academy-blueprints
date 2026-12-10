# C2 setup: lets one Cycloid credential deploy the Academy cluster in a TEST AWS account, with no
# access key (decision D3). Cycloid signs a short-lived OIDC token for each run; AWS exchanges it
# for the role created here.
#
# Before this block, in Cycloid:
#   1. enable the AWS plugin (Settings, Platform, Plugins);
#   2. connect a Provider from the Blueprint "AWS account" and, on its Credentials tab, add a
#      credential of type AWS (OIDC) with the Role ARN
#      arn:aws:iam::<this account's ID>:role/cycloid-academy-deployer and an empty audience;
#   3. link the Provider to the Environment (its Relations tab, "uses provider");
#   4. read the audience and the subject of the tokens Cycloid signs for that credential. Until
#      the credential's page shows them (asked of the Cycloid team, who gave this way on
#      2026-12-10): start one deployment that uses the credential. It fails when AWS refuses the
#      token, which is expected. Then open Settings, Audit log, the event runner:oidc_token_issued,
#      and copy "audience" and "subject" from its Metadata. They carry the Workspace's ID, which
#      is not the slug that Settings, General shows.
#
# Then paste this block into AWS CloudShell, in the TEST account, after setting the four values
# below. It creates:
#   - the S3 bucket cycloid-academy-tfstate-<account> (versioned, encrypted, no public access);
#   - the IAM OIDC identity provider of your Cycloid address, accepting this Workspace's audience;
#   - the policy cycloid-academy-boundary: the most a cluster machine's role may ever be allowed;
#   - the role cycloid-academy-deployer, which only this Workspace and this credential can take.
#     It is limited to EC2 in REGION, cycloid-academy-* secrets in REGION, the state bucket, and
#     the machines' roles (cycloid-academy-*-node), which it can only create with the boundary.
# Run oidc-remove.sh to undo it. Running this twice is harmless: a second run with another
# subject moves the role's trust to that credential. After it, start the deployment again.

REGION=eu-west-1
CYCLOID_HOST=          # host of your Cycloid address, without https:// (for example cycloid.example.com)
OIDC_AUDIENCE=         # "audience" of the event, as shown: cycloid:<host>:<Workspace ID>
OIDC_SUBJECT=          # "subject" of the event, as shown: cycloid:<Workspace ID>:credential:<credential ID>

(
set -eu
case "$CYCLOID_HOST" in
  ''|*/*|*:*|*[!A-Za-z0-9.-]*) echo "CYCLOID_HOST: a host name only, without https:// or a path." >&2; exit 1 ;;
esac
UUID='[0-9a-fA-F]{8}(-[0-9a-fA-F]{4}){3}-[0-9a-fA-F]{12}'
printf '%s' "$OIDC_SUBJECT" | grep -Eq "^cycloid:${UUID}:credential:[A-Za-z0-9_-]+\$" || {
  echo "OIDC_SUBJECT: copy the event's subject as shown: cycloid:<Workspace ID>:credential:<credential ID>, where the Workspace ID is a UUID, not the slug." >&2; exit 1; }
case "$OIDC_AUDIENCE" in
  ''|*[!A-Za-z0-9._:/-]*) echo "OIDC_AUDIENCE: copy the event's audience as shown, without quotes." >&2; exit 1 ;;
esac
# Unless the credential sets its own audience, Cycloid's audience names this host and the same
# Workspace as the subject: a mismatch means the two values come from different places.
WORKSPACE_ID=$(printf '%s' "$OIDC_SUBJECT" | cut -d: -f2)
case "$OIDC_AUDIENCE" in
  cycloid:*) [ "$OIDC_AUDIENCE" = "cycloid:${CYCLOID_HOST}:$WORKSPACE_ID" ] || {
    echo "OIDC_AUDIENCE: expected cycloid:${CYCLOID_HOST}:$WORKSPACE_ID for this host and this subject. Copy both values from the same event, and check CYCLOID_HOST." >&2; exit 1; } ;;
esac

ACCOUNT=$(aws sts get-caller-identity --query Account --output text)
BUCKET="cycloid-academy-tfstate-$ACCOUNT"
ROLE=cycloid-academy-deployer
BOUNDARY=cycloid-academy-boundary
BOUNDARY_ARN="arn:aws:iam::${ACCOUNT}:policy/$BOUNDARY"
PROVIDER_ARN="arn:aws:iam::${ACCOUNT}:oidc-provider/$CYCLOID_HOST"
AUDIENCE=$OIDC_AUDIENCE
SUBJECT=$OIDC_SUBJECT
TMP=$(mktemp -d)
trap 'rm -rf "$TMP"' EXIT

# --- State bucket --------------------------------------------------------------------------------
if ! aws s3api head-bucket --bucket "$BUCKET" 2>/dev/null; then
  if [ "$REGION" = us-east-1 ]; then
    aws s3api create-bucket --bucket "$BUCKET" --region "$REGION"
  else
    aws s3api create-bucket --bucket "$BUCKET" --region "$REGION" \
      --create-bucket-configuration "LocationConstraint=$REGION"
  fi
fi
aws s3api put-public-access-block --bucket "$BUCKET" --public-access-block-configuration \
  BlockPublicAcls=true,IgnorePublicAcls=true,BlockPublicPolicy=true,RestrictPublicBuckets=true
aws s3api put-bucket-versioning --bucket "$BUCKET" --versioning-configuration Status=Enabled
aws s3api put-bucket-encryption --bucket "$BUCKET" --server-side-encryption-configuration \
  '{"Rules":[{"ApplyServerSideEncryptionByDefault":{"SSEAlgorithm":"AES256"}}]}'

# --- Cycloid as an OIDC identity provider --------------------------------------------------------
# AWS reads https://$CYCLOID_HOST/.well-known/openid-configuration itself, so the address must
# answer without a sign-in.
if aws iam get-open-id-connect-provider --open-id-connect-provider-arn "$PROVIDER_ARN" >/dev/null 2>&1; then
  aws iam add-client-id-to-open-id-connect-provider \
    --open-id-connect-provider-arn "$PROVIDER_ARN" --client-id "$AUDIENCE"
else
  aws iam create-open-id-connect-provider --url "https://$CYCLOID_HOST" \
    --client-id-list "$AUDIENCE" --tags Key=cycloid-academy,Value=true >/dev/null
fi

# --- Permissions boundary of the machines' roles -------------------------------------------------
# A cluster machine only writes its kubeconfig to its own secret. Whatever policy a machine's role
# is given, it can never do more than this.
cat > "$TMP/boundary.json" <<EOF
{
  "Version": "2012-10-17",
  "Statement": [
    {
      "Sid": "WriteAcademySecrets",
      "Effect": "Allow",
      "Action": "secretsmanager:PutSecretValue",
      "Resource": "arn:aws:secretsmanager:*:${ACCOUNT}:secret:cycloid-academy-*"
    }
  ]
}
EOF
aws iam get-policy --policy-arn "$BOUNDARY_ARN" >/dev/null 2>&1 || aws iam create-policy \
  --policy-name "$BOUNDARY" --policy-document "file://$TMP/boundary.json" \
  --description "The most a Cycloid Academy cluster machine's role may be allowed" \
  --tags Key=cycloid-academy,Value=true >/dev/null

# --- The role Cycloid's runs take ----------------------------------------------------------------
# Trust: Cycloid's own template. AWS can test the audience (this Workspace) and the subject (this
# credential), so the role pins both.
cat > "$TMP/trust.json" <<EOF
{
  "Version": "2012-10-17",
  "Statement": [
    {
      "Effect": "Allow",
      "Principal": { "Federated": "$PROVIDER_ARN" },
      "Action": "sts:AssumeRoleWithWebIdentity",
      "Condition": {
        "StringEquals": {
          "${CYCLOID_HOST}:aud": "$AUDIENCE",
          "${CYCLOID_HOST}:sub": "$SUBJECT"
        }
      }
    }
  ]
}
EOF
if aws iam get-role --role-name "$ROLE" >/dev/null 2>&1; then
  aws iam update-assume-role-policy --role-name "$ROLE" --policy-document "file://$TMP/trust.json"
else
  aws iam create-role --role-name "$ROLE" --assume-role-policy-document "file://$TMP/trust.json" \
    --description "Deploys Cycloid Academy clusters from one Cycloid credential" \
    --tags Key=cycloid-academy,Value=true >/dev/null
fi

cat > "$TMP/policy.json" <<EOF
{
  "Version": "2012-10-17",
  "Statement": [
    {
      "Sid": "Ec2InOneRegion",
      "Effect": "Allow",
      "Action": "ec2:*",
      "Resource": "*",
      "Condition": { "StringEquals": { "aws:RequestedRegion": "$REGION" } }
    },
    {
      "Sid": "MachineRolesOnlyWithTheBoundary",
      "Effect": "Allow",
      "Action": ["iam:CreateRole", "iam:PutRolePolicy", "iam:DeleteRolePolicy"],
      "Resource": "arn:aws:iam::${ACCOUNT}:role/cycloid-academy-*-node",
      "Condition": { "StringEquals": { "iam:PermissionsBoundary": "$BOUNDARY_ARN" } }
    },
    {
      "Sid": "MachineRoles",
      "Effect": "Allow",
      "Action": [
        "iam:DeleteRole", "iam:GetRole", "iam:TagRole", "iam:UntagRole", "iam:GetRolePolicy",
        "iam:ListRolePolicies", "iam:ListAttachedRolePolicies", "iam:ListInstanceProfilesForRole",
        "iam:PassRole"
      ],
      "Resource": "arn:aws:iam::${ACCOUNT}:role/cycloid-academy-*-node"
    },
    {
      "Sid": "MachineInstanceProfiles",
      "Effect": "Allow",
      "Action": [
        "iam:CreateInstanceProfile", "iam:DeleteInstanceProfile", "iam:GetInstanceProfile",
        "iam:TagInstanceProfile", "iam:AddRoleToInstanceProfile", "iam:RemoveRoleFromInstanceProfile"
      ],
      "Resource": "arn:aws:iam::${ACCOUNT}:instance-profile/cycloid-academy-*-node"
    },
    {
      "Sid": "AcademySecrets",
      "Effect": "Allow",
      "Action": "secretsmanager:*",
      "Resource": "arn:aws:secretsmanager:${REGION}:${ACCOUNT}:secret:cycloid-academy-*"
    },
    {
      "Sid": "StateBucket",
      "Effect": "Allow",
      "Action": "s3:ListBucket",
      "Resource": "arn:aws:s3:::$BUCKET"
    },
    {
      "Sid": "StateObjects",
      "Effect": "Allow",
      "Action": ["s3:GetObject", "s3:PutObject", "s3:DeleteObject"],
      "Resource": "arn:aws:s3:::$BUCKET/cycloid-academy/*"
    }
  ]
}
EOF
aws iam put-role-policy --role-name "$ROLE" --policy-name cycloid-academy \
  --policy-document "file://$TMP/policy.json"

echo "Role ARN of the Cycloid credential: arn:aws:iam::${ACCOUNT}:role/$ROLE"
echo "It trusts the audience $AUDIENCE and the subject $SUBJECT only."
echo "State bucket: $BUCKET in $REGION."
)
