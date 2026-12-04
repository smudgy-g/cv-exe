#!/usr/bin/env bash
set -euo pipefail

NODE_VERSION=24.14.0
PNPM_VERSION=12.18.0
export PATH="$HOME/node/bin:$HOME/.local/bin:$PATH"
export npm_config_cache="$HOME/.cache/npm"

if [[ ! -x "$HOME/node/bin/node" ]] || [[ "$("$HOME/node/bin/node" --version)" != "v$NODE_VERSION" ]]; then
  mkdir -p "$HOME/node"
  curl -fsSL "https://nodejs.org/dist/v$NODE_VERSION/node-v$NODE_VERSION-linux-x64.tar.gz" |
    tar -xz -C "$HOME/node" --strip-components=1
fi

if [[ ! -x "$HOME/node/bin/pnpm" ]] || [[ "$("$HOME/node/bin/pnpm" --version)" != "$PNPM_VERSION" ]]; then
  npm install -g --prefix "$HOME/node" "pnpm@$PNPM_VERSION"
fi

pnpm install --frozen-lockfile --store-dir "$HOME/.pnpm-store"
