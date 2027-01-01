#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")"
tmp=$(mktemp -d)
trap 'rm -rf "$tmp"' EXIT
shasum -a 256 -c SHA256SUMS
for f in check sharp groups information; do
  node "$f.js" >"$tmp/$f.log"
  diff -u "$f.log" "$tmp/$f.log"
  echo "matched $f.log"
done
