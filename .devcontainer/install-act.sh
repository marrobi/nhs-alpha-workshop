#!/usr/bin/env bash
# Installs the pinned nektos/act CLI, which runs the GitHub Actions CI workflow
# locally in Docker. Runs from the dev container postCreateCommand.
set -euo pipefail

ACT_VERSION="0.2.98"
declare -A ACT_SHA256=(
  [amd64]="d3344bd0810c04b000d2444030b08c90ab9fbf905bbe2c3e26298be00c620d65"
  [arm64]="a30ba1a1582cb93810c77f743415cac33c16f60fc288116a8e0943144b6a6a4f"
)
declare -A ACT_ASSET=(
  [amd64]="act_Linux_x86_64.tar.gz"
  [arm64]="act_Linux_arm64.tar.gz"
)

arch="$(dpkg --print-architecture)"
if [[ -z "${ACT_SHA256[$arch]:-}" ]]; then
  echo "No pinned act package for architecture '${arch}'." >&2
  exit 1
fi

if command -v act >/dev/null 2>&1 && [[ "$(act --version)" == *"${ACT_VERSION}"* ]]; then
  exit 0
fi

tmp="$(mktemp -d)"
trap 'rm -rf "${tmp}"' EXIT
curl -fsSL -o "${tmp}/act.tar.gz" \
  "https://github.com/nektos/act/releases/download/v${ACT_VERSION}/${ACT_ASSET[$arch]}"
echo "${ACT_SHA256[$arch]}  ${tmp}/act.tar.gz" | sha256sum --check --status
tar -xzf "${tmp}/act.tar.gz" -C "${tmp}" act
sudo install -m 0755 "${tmp}/act" /usr/local/bin/act
act --version
