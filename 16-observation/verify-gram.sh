#!/bin/bash
set -euo pipefail
cd "$(dirname "$0")"
export LEAN_PATH=.
lean --version
mods=(Gram)
shasum -a 256 Gram.lean lean-toolchain gram.roots kernels.py
: > InspectGram.lean
for m in "${mods[@]}"; do
  lean -DwarningAsError=true -j1 -o "$m.olean" "$m.lean"
  leanchecker --verbose "$m"
  echo "import $m" >>InspectGram.lean
done
while read -r r; do echo "#check $r"; echo "#print axioms $r"; done <gram.roots >>InspectGram.lean
lean InspectGram.lean
bin="$(lean --print-prefix)/bin"
"$bin/leanexport" "${mods[@]}" -- $(cat gram.roots) > gram.jsonl
python3 kernels.py gram.jsonl "$(shasum -a 256 gram.jsonl | cut -d' ' -f1)" $(cat gram.roots)
