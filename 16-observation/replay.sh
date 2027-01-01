#!/bin/bash
set -euo pipefail
cd "$(dirname "$0")"
tmp=$(mktemp -d)
trap 'rm -rf "$tmp"' EXIT
cp ./*.py ./*.inc "$tmp/"
for job in rot lift triple early opposite cross arithmetic;do
   (cd "$tmp"; python3 "$job.py") > "$tmp/$job.log"
   diff -u "$job.log" "$tmp/$job.log"
   echo "matched $job"
done
(cd "$tmp";python3 generate.py;python3 fourgen.py)
for f in Recover.lean Four.lean events3.txt events4.txt;do
  cmp "$f" "$tmp/$f"
  echo "matched $f"
done
