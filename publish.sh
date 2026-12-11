#!/bin/sh
# publish.sh — cut a new build, tag it, push it.
#
#   1. edit index.html / assets at the repo root
#   2. ./publish.sh
#
# The tag is what the loader watches. Nothing else to do.

set -e

[ -f build.txt ] || echo 0 > build.txt
N=$(cat build.txt)
N=$((N + 1))
echo "$N" > build.txt

# keep the page's self-check marker in sync with the tag
if [ -f index.html ]; then
  sed -i "s/\(name=\"grid-build\"[^>]*content=\"\)[0-9]*/\1$N/" index.html
fi

git add -A
git commit -m "build $N" --allow-empty
git tag -f "b$N"
git push origin main
git push -f origin "b$N"

echo "published build $N (tag b$N)"
echo "open tabs update within ~3s of jsDelivr indexing the tag (usually 30-60s)"
