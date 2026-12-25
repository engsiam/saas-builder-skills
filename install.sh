#!/usr/bin/env bash
# SaaS Builder Skills installer — copies skills into your agent's skills directory.
# Usage: ./install.sh [claude|codex]   (default: claude)
set -euo pipefail
TARGET="${1:-claude}"
case "$TARGET" in
  claude) DEST="$HOME/.claude/skills" ;;
  codex)  DEST="$HOME/.agents/skills" ;;
  *) echo "Usage: ./install.sh [claude|codex]"; exit 1 ;;
esac
SRC="$(cd "$(dirname "$0")" && pwd)/skills"
mkdir -p "$DEST"
for skill in "$SRC"/*/; do
  name="$(basename "$skill")"
  if [ -e "$DEST/$name" ]; then
    backup="$DEST/$name.bak-$(date +%Y%m%d%H%M%S)"
    echo "Backing up existing $name -> $backup"
    mv "$DEST/$name" "$backup"
  fi
  cp -R "$skill" "$DEST/$name"
  echo "Installed $name"
done
echo "Done. Skills installed to $DEST — restart your agent session to pick them up."
