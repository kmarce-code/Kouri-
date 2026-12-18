#!/usr/bin/env bash
# Rebuilds Kouri's interface from Unsloth's source at the pinned version.
# Usage: build/build.sh [unsloth-tag]   (default: the pinned tag below)
set -euo pipefail
TAG="${1:-v0.1.935-beta}"
HERE="$(cd "$(dirname "$0")" && pwd)"
WORK="$(mktemp -d)"
git clone --depth 1 --branch "$TAG" https://github.com/unslothai/unsloth "$WORK/unsloth"
cd "$WORK/unsloth"
git apply --binary "$HERE/kouri-frontend.patch"
cd studio/frontend
npm ci --no-audit --no-fund
NODE_OPTIONS=--max-old-space-size=6144 npx vite build
rm -rf "$HERE/../overlay/dist"
cp -a dist "$HERE/../overlay/dist"
echo "Built Kouri interface from Unsloth $TAG into overlay/dist"
