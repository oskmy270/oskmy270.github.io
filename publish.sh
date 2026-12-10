#!/bin/bash
# One-time setup: fetch app icons, create the git repo and push it to GitHub.
# Run from this folder:  bash publish.sh
set -e
cd "$(dirname "$0")"

REPO="https://github.com/oskmy270/oskmy270.github.io.git"
BASE="https://is1-ssl.mzstatic.com/image/thumb"
TAIL="AppIcon-0-0-1x_U007ephone-0-1-85-220.png/256x256bb.png"

mkdir -p icons
curl -fsSL -o icons/stackout.png       "$BASE/Purple221/v4/a4/98/d6/a498d608-761e-1110-d101-161d1db1d78d/$TAIL"
curl -fsSL -o icons/shuffle-burn.png   "$BASE/Purple211/v4/41/d4/ae/41d4ae02-23c3-70ab-9a0c-1fb98d1524a5/$TAIL"
curl -fsSL -o icons/norsk-julafton.png "$BASE/Purple211/v4/13/93/76/13937642-174a-90b6-4927-f3049cadcf9f/$TAIL"
echo "Icons downloaded."

if [ ! -d .git ]; then
  git init -q -b main
  git remote add origin "$REPO"
fi
git add -A
git commit -q -m "Myrmex Labs website" || echo "Nothing new to commit."
git push -u origin main
echo
echo "Pushed. Turn on Pages: https://github.com/oskmy270/oskmy270.github.io/settings/pages"
echo "(Source: Deploy from a branch, Branch: main, folder: / (root))"
