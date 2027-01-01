#!/usr/bin/env bash
# Run from this folder with the project's pinned mathlib on LEAN_PATH.
set -euo pipefail
lean --version | grep -F 'version 4.37.0,'
out=$(mktemp -d)
echo "Output directory $out"
export LEAN_PATH="$out:${LEAN_PATH:-}"
node certificate.js > "$out/Six.lean"
cmp Six.lean "$out/Six.lean"
node verify.js
for name in TailBudget Six Recovery Space Operators Decay Shell Projection Moving Infinite Words Sharp; do
  echo "Building $name"
  lean -j1 -DwarningAsError=true -o "$out/$name.olean" "$name.lean"
done
# Optional export for the independent checkers. No success inferred from export alone.
if command -v leanexport >/dev/null; then
  for name in Moving Sharp; do
    if [[ "$name" == Moving ]]; then
      roots=(Reach.moving Reach.projected Reach.separate Reach.transfer Reach.complete Reach.completeV Reach.weighted Reach.cutoff)
    else
      roots=(Reach.sharp Reach.sixLower Six.finiteLower Six.injectiveJet)
    fi
    leanexport "$name" -- "${roots[@]}" > "$out/$name.jsonl"
    shasum -a 256 "$out/$name.jsonl"
  done
fi
