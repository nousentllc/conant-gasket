#!/bin/bash
set -euo pipefail
cd "$(dirname "$0")"
export LEAN_PATH=.
lean --version
mods=(Frontier)
shasum -a 256 Frontier.lean Lineage.lean Four.lean lean-toolchain frontier.roots kernels.py
: > InspectFrontier.lean
for m in "${mods[@]}"; do
  lean -DwarningAsError=true -j1 -o "$m.olean" "$m.lean"
  leanchecker --verbose "$m"
  echo "import $m" >>InspectFrontier.lean
done
while read -r r; do echo "#check $r"; echo "#print axioms $r"; done <frontier.roots >>InspectFrontier.lean
lean InspectFrontier.lean
bin="$(lean --print-prefix)/bin"
"$bin/leanexport" Lineage Four "${mods[@]}" -- $(cat frontier.roots) > frontier.jsonl
python3 kernels.py frontier.jsonl "$(shasum -a 256 frontier.jsonl | cut -d' ' -f1)" $(cat frontier.roots)
