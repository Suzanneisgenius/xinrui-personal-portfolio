#!/bin/sh
# Copy only the files the website serves into the public repository (Suzanneisgenius.github.io).
# Notes, version history, the handoff and this script stay in the private source repository.
# Usage: sh tools/build-public.sh   (run from anywhere; then commit and push in the public folder)
set -eu
SRC="$(cd "$(dirname "$0")/.." && pwd)"
DEST="${PUBLIC_DIR:-$HOME/xinrui-site/deploy/Suzanneisgenius.github.io}"
mkdir -p "$DEST"
rsync -a --delete --exclude .DS_Store \
  --include '/index.html' --include '/malaria_dashboard_v3_8_4.html' --include '/.nojekyll' \
  --include '/assets/***' --include '/images/***' --include '/projects/***' \
  --include '/cv/' --include '/cv/*.pdf' \
  --exclude '*' \
  --filter 'P .git' --filter 'P README.md' \
  "$SRC"/ "$DEST"/
echo "Public files copied to $DEST"
