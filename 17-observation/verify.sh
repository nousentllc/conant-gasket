#!/bin/bash
set -euo pipefail
cd "$(dirname "$0")"
export LEAN_PATH=.
lean --version
mods=(Gram Pooled Motif Designs)
shasum -a 256 Gram.lean Pooled.lean Motif.lean Designs.lean lean-toolchain pooled.roots kernels.py
: > InspectPooled.lean
for m in "${mods[@]}"; do
  lean -DwarningAsError=true -j1 -o "$m.olean" "$m.lean"
  leanchecker --verbose "$m"
  echo "import $m" >>InspectPooled.lean
done
while read -r r; do echo "#check $r"; echo "#print axioms $r"; done <pooled.roots >>InspectPooled.lean
lean InspectPooled.lean
bin="$(lean --print-prefix)/bin"
"$bin/leanexport" "${mods[@]}" -- $(cat pooled.roots) > pooled.jsonl
python3 kernels.py pooled.jsonl "$(shasum -a 256 pooled.jsonl | cut -d' ' -f1)" $(cat pooled.roots)
