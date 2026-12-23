#!/usr/bin/env bash
#BUILD CeruOS PACKAGES, THE LOCAL REPO AND A DEV ISO

set -euo pipefail
cd "$(dirname "$0")/.."

repo=/tmp/ceruos-repo
work=/tmp/ceruos-work
version="$(date +%Y.%m.%d)-$(git describe --always --dirty)"

rm -rf "$repo"
mkdir -p "$repo"

for dir in packages/*/; do
  (cd "$dir" && PKGDEST="$repo" makepkg -fd)
done
repo-add "$repo/ceruos.db.tar.gz" "$repo"/*.pkg.tar.zst

sudo rm -rf "$work"
sudo CERUOS_DEV=1 CERUOS_VERSION="$version" mkarchiso -v -w "$work" -o out profile
