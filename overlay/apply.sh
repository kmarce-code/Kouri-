#!/usr/bin/env bash
# Kouri overlay. Runs at every container start, before the server launches.
# Safe to run again and again. Never deletes your data: Unsloth's original files
# are kept next to what Kouri replaces, and older Kouri skills are backed up.
set -u
K="${KOURI_OVERLAY:-/kouri}"
log() { echo "[kouri] $*"; }

[ -d "$K" ] || { log "no overlay at $K, starting plain Unsloth"; exit 0; }
log "overlay $(cat "$K/VERSION" 2>/dev/null || echo unknown) starting"

dists=$(find /opt /usr/local /usr/lib /root -path '*/studio/frontend/dist/index.html' 2>/dev/null | xargs -r -n1 dirname)
[ -n "$dists" ] || log "WARNING: Unsloth frontend not found, interface not replaced"

# 1. Interface: replace Unsloth's built frontend with Kouri's.
for dist in $dists; do
  if [ -d "$K/dist" ]; then
    bk="$(dirname "$dist")/dist.unsloth-original"
    if [ ! -d "$bk" ]; then
      cp -a "$dist" "$bk"
      # Undo v0.2's icon swap inside the backup, if it was ever applied here.
      if [ -d "$dist/.unsloth-original" ]; then
        cp -a "$dist/.unsloth-original/." "$bk/"
        rm -rf "$bk/.unsloth-original"
      fi
      log "saved Unsloth's original interface to $bk"
    fi
    find "$dist" -mindepth 1 -delete
    cp -a "$K/dist/." "$dist/"
    log "Kouri interface installed in $dist"
  else
    log "WARNING: no dist folder in the overlay, interface not replaced"
  fi
done

# 2. Server patch: log the real cause behind "An internal error occurred".
for dist in $dists; do
  py="$(dirname "$(dirname "$dist")")/backend/routes/inference.py"
  python3 "$K/patches/log_internal_errors.py" "$py" || log "WARNING: error-logging patch failed"
done

# 3. Skills: install or update Kouri's skills. An older copy is backed up first.
skills_home="${UNSLOTH_STUDIO_SKILLS_HOME:-$HOME/.agents/skills}"
backups="$(dirname "$skills_home")/kouri-backups/skills"
mkdir -p "$skills_home"
found=0
for s in "$K"/skills/*/; do
  [ -f "$s/SKILL.md" ] || continue
  found=$((found+1))
  name=$(basename "$s")
  want=$(cat "$s/.kouri-version" 2>/dev/null || echo 0)
  have=$(cat "$skills_home/$name/.kouri-version" 2>/dev/null || echo none)
  if [ ! -e "$skills_home/$name" ]; then
    cp -r "$s" "$skills_home/$name"
    log "skill $name installed (v$want)"
  elif [ "$have" = "$want" ]; then
    log "skill $name up to date (v$want)"
  else
    mkdir -p "$backups"
    stamp=$(date +%Y%m%d-%H%M%S)
    mv "$skills_home/$name" "$backups/$name-$stamp"
    cp -r "$s" "$skills_home/$name"
    log "skill $name updated to v$want (old copy saved in $backups/$name-$stamp)"
  fi
done

[ "$found" -gt 0 ] || log "WARNING: no skills found in $K/skills"

log "overlay applied"
