#!/usr/bin/env bash
# Offer to commit+push bash_aliases after newalias.
set -euo pipefail

ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
cd "$ROOT"

git add bash_aliases
if git diff --cached --quiet; then
  echo "No alias changes to commit."
  exit 0
fi

read -r -p "Commit and push aliases to GitHub? [y/N] " ans
case "$ans" in
  y|Y|yes|YES)
    ;;
  *)
    git restore --staged bash_aliases
    echo "Skipped GitHub push."
    exit 0
    ;;
esac

msg="aliases $(date +%Y%m%d-%H%M%S)-$RANDOM"
git commit -m "$msg"
git push
echo "Pushed: $msg"
