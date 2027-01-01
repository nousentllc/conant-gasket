#!/bin/bash
set -euo pipefail
cd "$(dirname "$0")"
src="$PWD"
tmp=$(mktemp -d)
trap 'rm -rf "$tmp"' EXIT
cp "$src/../18-observation/Reach.lean" "$src/"{Transfer.lean,Memory.lean,kernels.py,lean-toolchain,roots} "$tmp/"
cd "$tmp"
export LEAN_PATH=.
lean --version
mods=(Reach Transfer Memory)
shasum -a 256 Reach.lean Transfer.lean Memory.lean kernels.py lean-toolchain roots
for m in "${mods[@]}"; do
  lean -DwarningAsError=true -j1 -o "$m.olean" "$m.lean"
  leanchecker --verbose "$m"
  echo "import $m" >> Inspect.lean
done
while read -r r; do echo "#check $r"; echo "#print axioms $r"; done <roots >> Inspect.lean
lean Inspect.lean
bin="$(lean --print-prefix)/bin"
"$bin/leanexport" "${mods[@]}" -- $(cat roots) > proofs.jsonl
python3 kernels.py proofs.jsonl "$(shasum -a 256 proofs.jsonl | cut -d' ' -f1)" $(cat roots)
