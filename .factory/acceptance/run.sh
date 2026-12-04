#!/usr/bin/env bash
set -euo pipefail
exec 3>&1
exec 1>&2
work=$(mktemp -d "$HOME/acceptance-XXXXXX")
trap 'rm -rf "$work"' EXIT
mkdir -p "$work/project" "$work/node" "$work/pnpm"
tar -xf "$PROJECT_ARCHIVE" -C "$work/project"
tar -xzf "$ASSETS/node.tar.gz" -C "$work/node" --strip-components=1
tar -xzf "$ASSETS/pnpm-installed-12.18.0.tar.gz" -C "$work/pnpm"
cd "$work/project"
if [[ ! -f "$ASSETS/lockfiles.sha256" ]] || ! sha256sum -c "$ASSETS/lockfiles.sha256"; then
  echo 'Assets are stale: run flowline assets' >&2
  exit 2
fi
cp -a "$ASSETS/pnpm-store" "$work/store"
cp -a "$ASSETS/pnpm-cache" "$work/cache"
chmod -R u+w "$work/store" "$work/cache"
export PATH="$work/node/bin:$PATH" CI=true
export DATABASE_URL='postgresql://test:test@localhost:5432/test'
export NEON_AUTH_BASE_URL='https://example.invalid'
export NEON_AUTH_COOKIE_SECRET='offline-acceptance-secret-at-least-32-characters'
export OPENROUTER_API_KEY='offline-placeholder'
if ! "$work/pnpm/bin/pnpm" install --offline --frozen-lockfile --store-dir "$work/store" --cache-dir "$work/cache"; then
  echo 'Offline install failed; restage assets' >&2
  exit 2
fi

verdict() {
  COMMIT="$COMMIT" PASS="$1" DETAIL="$2" python3 -c 'import json, os; print(json.dumps({"commit": os.environ["COMMIT"], "pass": os.environ["PASS"] == "true", "detail": os.environ["DETAIL"]}))' >&3
}
if ! "$work/pnpm/bin/pnpm" run build; then
  verdict false 'Build failed'
  exit 0
fi
if ! docker load -i "$ASSETS/playwright-v1.55.0-noble.tar"; then
  echo 'Unable to load staged browser image' >&2
  exit 2
fi
# Use the sandbox user's UID so Vite's generated files remain removable on cleanup.
# The preview and browser share the container's isolated loopback network.
if ! docker run --rm --network none --user "$(id -u):$(id -g)" -e HOME=/tmp -v "$work/project:/app" -w /app \
  -e DATABASE_URL -e NEON_AUTH_BASE_URL -e NEON_AUTH_COOKIE_SECRET -e OPENROUTER_API_KEY \
  mcr.microsoft.com/playwright:v1.55.0-noble bash -eu -c '
    node node_modules/vite/bin/vite.js preview --host 127.0.0.1 --port 4173 &
    server=$!
    trap "kill $server 2>/dev/null || true" EXIT
    for i in $(seq 1 60); do
      if curl -fsS -L http://127.0.0.1:4173/ -o /tmp/page; then break; fi
      sleep 1
    done
    test -s /tmp/page
    browser=$(find /ms-playwright -type f -path "*/chrome-linux*/chrome" -print -quit)
    test -n "$browser"
    "$browser" --headless --no-sandbox --disable-gpu --disable-dev-shm-usage --dump-dom http://127.0.0.1:4173/ > /tmp/dom
    grep -qi "<html" /tmp/dom
  '; then
  verdict false 'Preview or browser smoke test failed'
  exit 0
fi

# --- Checks for this project's work items ---

verdict true 'Built offline and opened the unauthenticated entry page in Chromium'
