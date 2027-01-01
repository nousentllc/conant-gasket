#!/bin/bash
set -euo pipefail
group=$1
mod=$2
mkdir -p evidence .runs
exec >"evidence/$group.txt" 2>&1
lean --version
roots=()
while read -r line; do roots+=("$line"); done < "$group.roots"
shasum -a 256 "$group.roots" lean-toolchain kernels.py lake-manifest.json
echo "import $mod" > ".runs/$group.lean"
for root in "${roots[@]}"; do printf '#check %s\n#print axioms %s\n' "$root" "$root" >>".runs/$group.lean"; done
lean ".runs/$group.lean"
out=".runs/$group.jsonl"
leanexport "$mod" -- "${roots[@]}" >"$out"
python3 kernels.py "$out" "$(shasum -a 256 "$out" | cut -d' ' -f1)" "${roots[@]}"
