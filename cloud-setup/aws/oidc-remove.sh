# Removes the role cycloid-academy-deployer (created by Cycloid's Cloud trust setup, given its
# permissions by oidc-setup.sh) and the policy cycloid-academy-boundary. Paste into AWS CloudShell.
# The IAM OIDC identity provider of your Cycloid address is kept, since other credentials of the
# Workspace may use it. To remove it too (a test account that no Cycloid credential uses any
# more), set CYCLOID_HOST.
# Remove every Academy cluster first (Blueprint action "Remove the cluster"): their machines'
# roles use the boundary, and the state bucket keeps their Terraform state. This block stops
# without changing anything while a machine's role still uses the boundary. The bucket itself is
# removed only when you set REMOVE_BUCKET=yes.

CYCLOID_HOST=          # optional: host of your Cycloid address, without https://, to remove its identity provider
REMOVE_BUCKET=no

(
set -eu
case "$CYCLOID_HOST" in
  '') ;;
  */*|*:*|*[!A-Za-z0-9.-]*) echo "CYCLOID_HOST: a host name only, without https:// or a path." >&2; exit 1 ;;
esac

ACCOUNT=$(aws sts get-caller-identity --query Account --output text)
BUCKET="cycloid-academy-tfstate-$ACCOUNT"
ROLE=cycloid-academy-deployer
BOUNDARY_ARN="arn:aws:iam::${ACCOUNT}:policy/cycloid-academy-boundary"
PROVIDER_ARN="arn:aws:iam::${ACCOUNT}:oidc-provider/$CYCLOID_HOST"

if aws iam get-policy --policy-arn "$BOUNDARY_ARN" >/dev/null 2>&1; then
  IN_USE=$(aws iam list-entities-for-policy --policy-arn "$BOUNDARY_ARN" \
    --policy-usage-filter PermissionsBoundary --query 'PolicyRoles[].RoleName' --output text)
  if [ -n "$IN_USE" ] && [ "$IN_USE" != None ]; then
    echo "These machines' roles still use the boundary: $IN_USE" >&2
    echo "Remove their clusters from Cycloid first. Nothing was changed." >&2
    exit 1
  fi
fi

if aws iam get-role --role-name "$ROLE" >/dev/null 2>&1; then
  aws iam delete-role-policy --role-name "$ROLE" --policy-name cycloid-academy 2>/dev/null || true
  aws iam delete-role --role-name "$ROLE"
  echo "Removed the role $ROLE."
fi

if aws iam get-policy --policy-arn "$BOUNDARY_ARN" >/dev/null 2>&1; then
  aws iam delete-policy --policy-arn "$BOUNDARY_ARN"
  echo "Removed the policy cycloid-academy-boundary."
fi

if [ -z "$CYCLOID_HOST" ]; then
  echo "Kept the OIDC identity provider of your Cycloid address (CYCLOID_HOST is empty)."
elif aws iam get-open-id-connect-provider --open-id-connect-provider-arn "$PROVIDER_ARN" >/dev/null 2>&1; then
  aws iam delete-open-id-connect-provider --open-id-connect-provider-arn "$PROVIDER_ARN"
  echo "Removed the OIDC identity provider of $CYCLOID_HOST."
fi

if [ "$REMOVE_BUCKET" = yes ]; then
  # A removed cluster leaves an empty state file behind; a cluster still running does not:
  # this deletes its state too, so remove every cluster before setting REMOVE_BUCKET=yes.
  # Versioned bucket: delete every version and delete marker, then the bucket.
  VERSIONS=$(mktemp)
  trap 'rm -f "$VERSIONS"' EXIT
  aws s3api list-object-versions --bucket "$BUCKET" --output json \
    --query '{Objects: [Versions, DeleteMarkers][][].{Key: Key, VersionId: VersionId}}' > "$VERSIONS"
  if [ "$(python3 -c 'import json, sys; print(len(json.load(open(sys.argv[1]))["Objects"] or []))' "$VERSIONS")" != 0 ]; then
    aws s3api delete-objects --bucket "$BUCKET" --delete "file://$VERSIONS" >/dev/null
  fi
  aws s3api delete-bucket --bucket "$BUCKET"
  echo "Removed $BUCKET."
fi
)
