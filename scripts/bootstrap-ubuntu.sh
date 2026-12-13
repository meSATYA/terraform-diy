#!/usr/bin/env bash
set -euo pipefail

readonly TERRAFORM_VERSION="1.17.3"

if [[ ! -r /etc/os-release ]]; then
  echo 'Cannot identify this Linux distribution.' >&2
  exit 1
fi
. /etc/os-release
[[ "${ID:-}" == 'ubuntu' ]] || { echo 'This bootstrap script supports Ubuntu only.' >&2; exit 1; }
if command -v aws >/dev/null 2>&1 && ! aws --version 2>&1 | grep -q 'aws-cli/2\.'; then
  echo 'An AWS CLI other than v2 is already installed. Remove it using its install method before running this script.' >&2
  exit 1
fi

sudo apt-get update
sudo apt-get install -y ca-certificates curl gnupg jq unzip

sudo install -d -m 0755 /usr/share/keyrings
curl -fsSL https://apt.releases.hashicorp.com/gpg | sudo gpg --dearmor --yes -o /usr/share/keyrings/hashicorp-archive-keyring.gpg
sudo chmod 0644 /usr/share/keyrings/hashicorp-archive-keyring.gpg
codename="${UBUNTU_CODENAME:-${VERSION_CODENAME:-}}"
[[ -n "$codename" ]] || { echo 'Could not determine the Ubuntu codename.' >&2; exit 1; }
printf 'deb [arch=%s signed-by=/usr/share/keyrings/hashicorp-archive-keyring.gpg] https://apt.releases.hashicorp.com %s main\n' "$(dpkg --print-architecture)" "$codename" | sudo tee /etc/apt/sources.list.d/hashicorp.list >/dev/null
sudo apt-get update

package_version="$(apt-cache madison terraform | awk -v v="$TERRAFORM_VERSION" '$3 ~ ("^" v "([.-]|$)") {print $3; exit}')"
[[ -n "$package_version" ]] || { echo "Terraform $TERRAFORM_VERSION is not available from the configured HashiCorp apt repository." >&2; exit 1; }
sudo apt-get install -y --allow-downgrades "terraform=$package_version"
sudo apt-mark hold terraform >/dev/null

if command -v aws >/dev/null 2>&1; then
  if ! aws --version 2>&1 | grep -q 'aws-cli/2\.'; then
    echo 'An AWS CLI other than v2 is already installed. Remove it using its install method, then rerun this script.' >&2
    exit 1
  fi
else
  curl -fsSL https://awscli.amazonaws.com/v2/install.sh | sudo bash -s -- --system
fi

terraform version
aws --version
jq --version
printf '\nInstalled Terraform %s and AWS CLI v2. Terraform is held from unattended apt upgrades; review vendor guidance before changing the pin.\n' "$TERRAFORM_VERSION"
