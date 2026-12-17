# C2 setup, second part: gives the role of one Cycloid credential what it needs to deploy the
# Academy cluster in a TEST AWS account, with no access key (decision D3). Cycloid signs a
# short-lived OIDC token for each run; AWS exchanges it for that role.
#
# Before this block, in Cycloid:
#   1. enable the AWS plugin (Settings, Platform, Plugins);
#   2. connect a Provider from the Blueprint "AWS account" and, on its Credentials tab, add a
#      credential of type AWS (OIDC) with the Role ARN
#      arn:aws:iam::<this account's ID>:role/cycloid-academy-deployer and an empty audience;
#   3. link the Provider to the Environment (its Relations tab, "uses provider");
#   4. on that credential, open Cloud trust setup (the credential's menu), choose Open AWS
#      CloudShell in the TEST account, copy the panel's setup script, paste it and press Enter.
#      Cycloid's script makes AWS trust this one credential: it creates the IAM OIDC identity
#      provider of your Cycloid address and the role cycloid-academy-deployer with its trust
#      policy, and ends with OK for each subject. The role has no permission yet.
#
# Then paste this block into the same CloudShell. It never touches the identity provider nor the
# role's trust policy, which stay Cycloid's. It creates:
#   - the S3 bucket cycloid-academy-tfstate-<account> (versioned, encrypted, no public access);
#   - the policy cycloid-academy-boundary: the most a cluster machine's role may ever be allowed;
#   - the permissions of the role cycloid-academy-deployer (inline policy cycloid-academy): EC2 in
#     REGION, cycloid-academy-* secrets in REGION, the state bucket, and the machines' roles
#     (cycloid-academy-*-node), which it can only create with the boundary.
# It stops without changing anything while the role does not exist. Running it twice is harmless.
# Run oidc-remove.sh to undo it. After it, start the deployment again.

REGION=eu-west-1

(
set -eu
ACCOUNT=$(aws sts get-caller-identity --query Account --output text)
BUCKET="cycloid-academy-tfstate-$ACCOUNT"
ROLE=cycloid-academy-deployer
BOUNDARY=cycloid-academy-boundary
BOUNDARY_ARN="arn:aws:iam::${ACCOUNT}:policy/$BOUNDARY"
TMP=$(mktemp -d)
trap 'rm -rf "$TMP"' EXIT

# --- The role comes from Cycloid's Cloud trust setup ----------------------------------------------
if ! TRUST=$(aws iam get-role --role-name "$ROLE" --query Role.AssumeRolePolicyDocument \
  --output json 2>"$TMP/err"); then
  if grep -q NoSuchEntity "$TMP/err"; then
    echo "The role $ROLE does not exist in account $ACCOUNT. Run the setup script of the credential's Cloud trust setup panel first, in this account (step 4 above). Nothing was changed." >&2
  else
    cat "$TMP/err" >&2
    echo "Could not read the role $ROLE. Nothing was changed." >&2
  fi
  exit 1
fi
case "$TRUST" in
  *sts:AssumeRoleWithWebIdentity*) ;;
  *) echo "The role $ROLE trusts no OIDC identity provider: its trust policy has no sts:AssumeRoleWithWebIdentity statement. Run the setup script of the credential's Cloud trust setup panel first (step 4 above). Nothing was changed." >&2
     exit 1 ;;
esac

# --- State bucket --------------------------------------------------------------------------------
if ! aws s3api head-bucket --bucket "$BUCKET" >/dev/null 2>&1; then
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

# --- What the role may do -------------------------------------------------------------------------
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

echo "The role arn:aws:iam::${ACCOUNT}:role/$ROLE can now deploy Academy clusters in $REGION."
echo "Its trust policy is unchanged: Cycloid's Cloud trust setup decides who may take the role."
echo "State bucket: $BUCKET in $REGION."
)
