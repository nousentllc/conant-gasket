#!/bin/bash
set -euo pipefail
cd "$(dirname "$0")"
tmp=$(mktemp -d)
trap 'rm -rf "$tmp"' EXIT
cp ../18-observation/{Reach.lean,kernels.py} Transfer.lean Memory.lean lean-toolchain roots "$tmp/"
cd "$tmp"
export LEAN_PATH=.
lean --version
mods=(Reach Transfer Memory)
shasum -a 256 "${mods[@]/%/.lean}" lean-toolchain roots kernels.py
: > Inspect.lean
for m in "${mods[@]}"; do
  lean -DwarningAsError=true -j1 -o "$m.olean" "$m.lean"
  leanchecker --verbose "$m"
  echo "import $m" >>Inspect.lean
done
while read -r r;do echo "#check $r"; echo "#print axioms $r";done <roots >> Inspect.lean
lean Inspect.lean
bin="$(lean --print-prefix)/bin"
"$bin/leanexport" "${mods[@]}" -- $(cat roots) > proofs.jsonl
python3 kernels.py proofs.jsonl "$(shasum -a 256 proofs.jsonl | cut -d' ' -f1)" $(cat roots)
