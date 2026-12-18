#!/bin/sh
# Copy the deck from ../presentation and push it to GitHub Pages (Trylen22/presentation).
set -e
cd "$(dirname "$0")"
SRC=../presentation
rm -rf img && mkdir img
cp "$SRC/index.html" "$SRC/font.css" .
for f in $(grep -o 'img/[a-z-]*\.[a-z]*' index.html | sort -u); do cp "$SRC/$f" "$f"; done
touch .nojekyll
git add -A && git commit -qm "Update presentation $(date +%F)" && git push -q || echo "no changes"
