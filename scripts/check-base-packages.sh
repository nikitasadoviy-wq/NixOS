#!/usr/bin/env bash
set -euo pipefail

packages_json="$(nix eval --json .#nixosConfigurations.base.config.environment.systemPackages --apply 'packages: map (package: package.name) packages')"

required=(
  fastfetch
  eza
  bat
  fzf
  nh
  ripgrep
  fd
  btop
  git
  neovim
)

for package in "${required[@]}"; do
  if ! jq -e --arg package "$package" 'any(.[]; startswith($package + "-"))' <<<"$packages_json" >/dev/null; then
    echo "::error::Required base package is missing: $package"
    exit 1
  fi
  echo "OK: $package"
done

echo "Base software inventory passed."
