#!/usr/bin/env bash
set -euo pipefail
# Run after verify.sh with the same manifest. Recreate the complete source closure.
cd "$(dirname "$0")"
base=$PWD
export LEAN_NUM_THREADS=2
bin=$(lean --print-prefix)/bin
export PATH="$bin:$PATH"
cache=$(cd "${1:-.lake/packages}" && pwd)
tmp=$(mktemp -d)
trap 'rm -rf "$tmp"' EXIT
mkdir -p evidence .runs "$tmp/15-lineage" "$tmp/data"
cp ../15-lineage/evidence/graph1.json "$tmp/15-lineage/graph1.json"
mkdir "$tmp/15-lineage/evidence"
mv "$tmp/15-lineage/graph1.json" "$tmp/15-lineage/evidence/"
cp generate.py tablegen.py "$tmp/data/"
(cd "$tmp/data"; python3 tablegen.py)
cmp "$tmp/data/Early.lean" Early.lean
cmp "$tmp/data/Witness.lean" Witness.lean
exec > evidence/peak-build.txt 2>&1
lean --version
shasum -a 256 verify-peaks.sh tablegen.py generate.py kernels.py prepare.py certify.sh lean-toolchain lake-manifest.json ../15-lineage/evidence/graph1.json
python3 prepare.py "$tmp" "$cache"
cmp all.roots "$tmp/all.roots"
extras=(GridCounts Witness Encode Push Reindex Matching Early Tail PeakEnd)
for file in ../15-lineage/{Histogram,Ordered,Unordered}.lean "${extras[@]/%/.lean}"; do
  shasum -a 256 "$file"
  cp "$file" "$tmp/"
done
cp peaks.roots "$tmp/"
cd "$tmp"
export LEAN_PATH=.
for d in "$cache"/*/.lake/build/lib/lean; do export LEAN_PATH="$LEAN_PATH:$d"; done
while read -r mod; do
  echo "building $mod"
  lean -j2 -DwarningAsError=true -o "$mod.olean" "$mod.lean"
done < modules
for mod in Histogram Ordered Unordered "${extras[@]}"; do
  echo "building $mod"
  lean -j2 -DwarningAsError=true -o "$mod.olean" "$mod.lean"
done
echo 'Clean build complete'
leanchecker --verbose "${extras[@]}"
echo 'Peak replay passed'
bash certify.sh peaks PeakEnd || { cp evidence/peaks.txt "$base/evidence/peak-failed.txt"; exit 1; }
cp evidence/peaks.txt "$base/evidence/"
cp .runs/peaks.jsonl "$base/.runs/"
echo 'All peak checks passed'
