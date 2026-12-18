#!/usr/bin/env bash
set -e
TAG="$1"
TITLE="$2"
FILE="$3"
MODE="${4:---prerelease}"

if [ -z "$TAG" ] || [ -z "$FILE" ]; then
  echo "Cach dung: bash scripts/publish_release.sh <tag> <title> <file.zip> [--prerelease|--latest]"
  exit 1
fi

cd ~/nokia-x-os-2.5
if gh release view "$TAG" >/dev/null 2>&1; then
  gh release upload "$TAG" "$FILE" "${FILE}.sha256" --clobber
else
  gh release create "$TAG" "$FILE" "${FILE}.sha256" \
    --title "$TITLE" \
    --notes-file PROGRESS.md \
    $MODE
fi
echo "Da day $TAG len GitHub Releases!"
