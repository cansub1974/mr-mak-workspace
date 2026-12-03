#!/bin/bash
# Builds WebApps-HAL3000 at home (needs internet and Docker Desktop): the offline library store, the two Docker
# images, documentation, the starter and the published example. Then copy the folder to the USB.
# Usage (Git Bash): bash build-kit.sh [output folder]      default D:\Downloads\WebApps-HAL3000
set -euo pipefail
src=$(cd "$(dirname "$0")" && pwd)
out=${1:-/d/Downloads/WebApps-HAL3000}
# The same Node 22.12 / npm 10.9 as HAL3000's OpenCode, so its npm reads the cache.
export PATH="${NODE_DIR:-/d/Downloads/HAL3000-OpenCode-stage/payload/node}:$PATH"
work=$(mktemp -d); trap 'rm -rf "$work"' EXIT
cache="$work/npm-cache"
net=(--offline=false --cache "$cache" --no-audit --no-fund)
mkdir -p "$out"; rm -rf "${out:?}"/*

echo "== 1/5 library store (node $(node -v))"
mkdir "$work/starter"; (cd "$src/starter" && tar -cf - --exclude=node_modules --exclude=dist .) | tar -xf - -C "$work/starter"
(cd "$work/starter" && npm ci "${net[@]}" && npm run build)
mkdir "$work/store"
(cd "$work/store" && npm init -y >/dev/null && npm install "${net[@]}" $(grep -v '^#' "$src/packages.txt"))
tar -cf "$out/npm-cache.tar" -C "$cache" .

echo "== 2/5 example app (the starter, published as beam-check)"
mkdir -p "$out/example/site" "$out/example/api"
cp -r "$work/starter/dist" "$out/example/site/beam-check"
cp "$src/starter/api.py" "$out/example/api/beam-check.py"

echo "== 3/5 Docker images"
docker build -q --pull -t hal-apps-web:1 "$src/server/web"
docker build -q --pull -t hal-apps-api:1 "$src/server/api"
docker save -o "$out/images.tar" hal-apps-web:1 hal-apps-api:1
docker run --rm --entrypoint pip hal-apps-api:1 freeze 2>/dev/null > "$out/python-packages.txt"

echo "== 4/5 documentation (Markdown from each project's own repository)"
doc() {  # doc <name> <github repo> <folder>...
  local name=$1 repo=$2; shift 2
  git clone -q --depth 1 --filter=blob:none --sparse "https://github.com/$repo.git" "$work/git-$name"
  git -C "$work/git-$name" sparse-checkout set "$@"
  mkdir -p "$work/docs/$name"
  (cd "$work/git-$name" && find "$@" -type f \( -name '*.md' -o -name '*.mdx' \) -print0 | tar --null -T - -cf -) | tar -xf - -C "$work/docs/$name"
}
doc react reactjs/react.dev src/content/learn src/content/reference
doc vite vitejs/vite docs
doc tailwind tailwindlabs/tailwindcss.com src/docs
doc fastapi fastapi/fastapi docs/en/docs
tar -cf "$out/docs.tar" -C "$work/docs" .

echo "== 5/5 installer, starter, skill, checksums"
cp "$src/ADD-WEB-APPS.bat" "$src/Add-WebApps.ps1" "$src/README.txt" "$src/server/compose.yaml" "$out/"
cp -r "$src/skill" "$out/skill"
mkdir "$out/starter"; (cd "$src/starter" && tar -cf - --exclude=node_modules --exclude=dist .) | tar -xf - -C "$out/starter"
(cd "$out" && find . -type f ! -name SHA256SUMS.txt | sed 's|^\./||' | sort | while read -r f; do sha256sum "$f"; done > SHA256SUMS.txt)
du -sh "$out"; echo "Kit ready: $out"
