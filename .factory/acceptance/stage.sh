#!/usr/bin/env bash
set -euo pipefail

node_version=24.14.0
pnpm_version=12.18.0
image=mcr.microsoft.com/playwright:v1.55.0-noble
mkdir -p "$ASSETS"
tmp=$(mktemp -d)
trap 'rm -rf "$tmp"' EXIT

download() {
  local url=$1 dest=$2
  if [[ ! -s "$dest" ]]; then
    curl -fsSL "$url" -o "$tmp/download"
    mv "$tmp/download" "$dest"
  fi
}
download "https://nodejs.org/dist/v$node_version/node-v$node_version-linux-x64.tar.gz" "$ASSETS/node.tar.gz"
# pnpm 12 requires its platform-specific executable dependency.
if [[ ! -s "$ASSETS/pnpm-installed-$pnpm_version.tar.gz" ]]; then
  mkdir -p "$tmp/node" "$tmp/pnpm-prefix"
  tar -xzf "$ASSETS/node.tar.gz" -C "$tmp/node" --strip-components=1
  PATH="$tmp/node/bin:$PATH" npm install -g --ignore-scripts --prefix "$tmp/pnpm-prefix" "pnpm@$pnpm_version"
  tar -czf "$tmp/pnpm-installed.tar.gz" -C "$tmp/pnpm-prefix" .
  mv "$tmp/pnpm-installed.tar.gz" "$ASSETS/pnpm-installed-$pnpm_version.tar.gz"
fi

if [[ ! -f "$ASSETS/lockfiles.sha256" ]] || ! sha256sum -c "$ASSETS/lockfiles.sha256" >/dev/null 2>&1 || [[ ! -d "$ASSETS/pnpm-store" || ! -d "$ASSETS/pnpm-cache" ]]; then
  mkdir -p "$tmp/node" "$tmp/pnpm" "$tmp/project"
  tar -xzf "$ASSETS/node.tar.gz" -C "$tmp/node" --strip-components=1
  tar -xzf "$ASSETS/pnpm-installed-$pnpm_version.tar.gz" -C "$tmp/pnpm"
  cp pnpm-lock.yaml package.json .npmrc "$tmp/project/"
  export PATH="$tmp/node/bin:$PATH"
  (cd "$tmp/project" && "$tmp/pnpm/bin/pnpm" fetch --store-dir "$ASSETS/pnpm-store" --cache-dir "$ASSETS/pnpm-cache")
fi

if [[ ! -s "$ASSETS/playwright-v1.55.0-noble.tar" ]]; then
  docker pull "$image"
  docker save "$image" -o "$tmp/browser.tar"
  mv "$tmp/browser.tar" "$ASSETS/playwright-v1.55.0-noble.tar"
fi
sha256sum pnpm-lock.yaml > "$tmp/lockfiles.sha256"
mv "$tmp/lockfiles.sha256" "$ASSETS/lockfiles.sha256"
