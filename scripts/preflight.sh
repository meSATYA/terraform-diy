#!/usr/bin/env bash
set -euo pipefail

readonly REQUIRED_TERRAFORM_VERSION="1.17.3"
readonly REGION="${AWS_REGION:-${AWS_DEFAULT_REGION:-}}"
EXPECTED_ACCOUNT_ID="${1:-${EXPECTED_AWS_ACCOUNT_ID:-}}"

fail() { printf 'Preflight failed: %s\n' "$1" >&2; exit 1; }
[[ -n "$REGION" ]] || fail 'Set AWS_REGION before running this script.'
for tool in terraform aws jq; do
  command -v "$tool" >/dev/null 2>&1 || fail "$tool is required. Run scripts/bootstrap-ubuntu.sh or install it first."
done

actual_version="$(terraform version -json | jq -r '.terraform_version')"
[[ "$actual_version" == "$REQUIRED_TERRAFORM_VERSION" ]] || fail "Expected Terraform $REQUIRED_TERRAFORM_VERSION, found $actual_version."
aws --version 2>&1 | grep -q 'aws-cli/2\.' || fail 'AWS CLI v2 is required.'

[[ -f terraform.tfvars ]] || fail 'Copy terraform.tfvars.example to terraform.tfvars first.'
configured_region="$(awk -F '"' '/^[[:space:]]*aws_region[[:space:]]*=/ {print $2; exit}' terraform.tfvars)"
[[ -n "$configured_region" ]] || fail 'terraform.tfvars must set aws_region explicitly.'
[[ "$configured_region" == "$REGION" ]] || fail "terraform.tfvars uses region $configured_region, but AWS_REGION is $REGION."

identity="$(aws sts get-caller-identity --region "$REGION" --output json)" || fail 'AWS identity check failed. Check the EC2 instance role or AWS profile.'
account_id="$(jq -r '.Account' <<< "$identity")"
caller_arn="$(jq -r '.Arn' <<< "$identity")"
if [[ -n "$EXPECTED_ACCOUNT_ID" && "$account_id" != "$EXPECTED_ACCOUNT_ID" ]]; then
  fail "Wrong AWS account. Expected $EXPECTED_ACCOUNT_ID, found $account_id."
fi

az_count="$(aws ec2 describe-availability-zones --region "$REGION" --output json | jq '[.AvailabilityZones[] | select(.State == "available")] | length')" || fail 'Could not list availability zones.'
(( az_count >= 2 )) || fail "Region $REGION has fewer than two available AZs."
printf 'Preflight passed: Terraform %s, AWS CLI v2\nAccount: %s\nCaller: %s\nRegion: %s (%s available AZs)\n' "$actual_version" "$account_id" "$caller_arn" "$REGION" "$az_count"
printf 'This does not check IAM permissions for every resource, service quotas, or live EC2 capacity. Rehearse with the same role and account.\n'