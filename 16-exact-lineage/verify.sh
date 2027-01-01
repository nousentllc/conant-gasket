#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")"
base=$PWD
mkdir -p evidence .runs
export LEAN_NUM_THREADS=2
bin=$(lean --print-prefix)/bin
export PATH="$bin:$PATH"
cache=$(cd "${1:-.lake/packages}" && pwd)
tmp=$(mktemp -d)
trap 'rm -rf "$tmp"' EXIT
mkdir "$tmp/data"
cp generate.py "$tmp/data/"
mkdir "$tmp/15-lineage"
cp -R ../15-lineage/evidence "$tmp/15-lineage/"
(cd "$tmp/data"; python3 generate.py)
for file in Raw{1,2} Label{1,2} Model{1,2}; do cmp "$file.lean" "$tmp/data/$file.lean"; done
exec > evidence/build.txt 2>&1
lean --version
shasum -a 256 generate.py prepare.py verify.sh certify.sh kernels.py lakefile.toml lake-manifest.json lean-toolchain ../15-lineage/evidence/graph{1,2}.json
for t in lean leanchecker leanexport leanchecker-paranoid lean4lean nanoda_bin con-leche con-ron; do
  echo "$t $(shasum -a 256 "$bin/$t" | cut -d' ' -f1)"
done
python3 prepare.py "$tmp" "$cache"
cmp all.roots "$tmp/all.roots"
cd "$tmp"
export LEAN_PATH=.
for d in "$cache"/*/.lake/build/lib/lean; do export LEAN_PATH="$LEAN_PATH:$d"; done
while read -r mod; do
  echo "building $mod"
  lean -j2 -DwarningAsError=true -o "$mod.olean" "$mod.lean"
done <modules
echo 'All modules built'
leanchecker --verbose $(cat modules)
echo 'Lean replay passed'
bash certify.sh all LineageProof || { cp evidence/all.txt "$base/evidence/failed.txt"; exit 1; }
cp evidence/all.txt "$base/evidence/"
cp .runs/all.jsonl "$base/.runs/"
echo 'All checker commands passed'
