#!/usr/bin/env bash
# Kouri overlay. Runs at every container start, before Unsloth Studio launches.
# Safe to run again and again. Never deletes anything: originals are kept in
# <dist>/.unsloth-original/ the first time a file is replaced.
set -u
K="${KOURI_OVERLAY:-/kouri}"
log() { echo "[kouri] $*"; }

[ -d "$K" ] || { log "no overlay at $K, starting plain Unsloth"; exit 0; }

# 1. Branding: icons, page title, app name.
dists=$(find /opt /usr/local /usr/lib /root -path '*/studio/frontend/dist/index.html' 2>/dev/null | xargs -r -n1 dirname)
[ -n "$dists" ] || log "frontend not found, branding skipped"
for dist in $dists; do
  bk="$dist/.unsloth-original"
  first=0
  if [ ! -e "$bk/.done" ]; then first=1; mkdir -p "$bk"; fi
  for f in "$K"/branding/*; do
    n=$(basename "$f")
    if [ "$first" = 1 ] && [ -e "$dist/$n" ]; then cp -p "$dist/$n" "$bk/$n"; fi
    cp "$f" "$dist/$n"
  done
  for n in index.html manifest.webmanifest; do
    if [ "$first" = 1 ] && [ -e "$dist/$n" ]; then cp -p "$dist/$n" "$bk/$n"; fi
  done
  touch "$bk/.done"
  sed -i 's#<title>Unsloth</title>#<title>Kouri</title>#' "$dist/index.html"
  if [ -e "$dist/manifest.webmanifest" ]; then
    sed -i 's#"name": "Unsloth"#"name": "Kouri"#; s#"short_name": "Unsloth"#"short_name": "Kouri"#' "$dist/manifest.webmanifest"
  fi
  log "branded $dist"
done

# 2. Skills: add Kouri's skills if they are not there yet. Your edits are kept.
skills_home="${UNSLOTH_STUDIO_SKILLS_HOME:-$HOME/.agents/skills}"
mkdir -p "$skills_home"
for s in "$K"/skills/*/; do
  name=$(basename "$s")
  if [ ! -e "$skills_home/$name" ]; then
    cp -r "$s" "$skills_home/$name"
    log "added skill $name"
  fi
done

log "overlay applied"
