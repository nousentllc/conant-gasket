#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")"
# Full reproduction. Includes the separate Co-Scientist trap witness.
group=combined
src=(../11-cyclic-lean/Control.lean ../11-cyclic-lean/Drop.lean ../11-cyclic-lean/High.lean ../11-cyclic-lean/Settlement.lean ../11-cyclic-lean/Bands.lean ../11-cyclic-lean/Pulses.lean ../11-cyclic-lean/Reach.lean ../11-cyclic-lean/Lift.lean ../11-cyclic-lean/Seed.lean ../11-cyclic-lean/Project.lean ../11-cyclic-lean/Align.lean ../11-cyclic-lean/Canonical.lean ../11-cyclic-lean/Synth.lean ../11-cyclic-lean/Direct.lean ../11-cyclic-lean/Kernel.lean ../11-cyclic-lean/Interval.lean ../11-cyclic-lean/Dual.lean ../11-cyclic-lean/Realize.lean ../11-cyclic-lean/Two.lean ../11-cyclic-lean/Cyclic.lean ../11-cyclic-lean/Cylinders.lean ../12-grid-threshold/Sheet.lean ../12-grid-threshold/Machine.lean ../12-grid-threshold/Weight.lean ../12-grid-threshold/Clear.lean ../12-grid-threshold/Promote.lean ../12-grid-threshold/Silence.lean ../12-grid-threshold/Expose.lean ../12-grid-threshold/Threshold.lean ../12-grid-threshold/Volume.lean ../12-grid-threshold/Grid.lean ../13-memory-and-weights/Memory.lean ../13-memory-and-weights/Inverse.lean Query.lean Rank.lean Binary.lean Strip.lean Region.lean Network.lean Cover.lean Criterion.lean Physical.lean Trap.lean)
base="$PWD"
mkdir -p evidence .runs
tmp="$(mktemp -d)"
trap 'rm -rf "$tmp"' EXIT
exec > "evidence/$group.txt" 2>&1
bin="$(lean --print-prefix)/bin"
export LEAN_PATH=. LEAN_NUM_THREADS=1
"$bin/lean" --version
shasum -a 256 lean-toolchain "${src[@]}" "$group.roots"
cp "${src[@]}" lean-toolchain "$tmp/"
cd "$tmp"
mods=()
for path in "${src[@]}"; do
  name="$(basename "$path" .lean)"
  mods+=("$name")
  "$bin/lean" -DwarningAsError=true -j 1 -o "$name.olean" "$name.lean"
  "$bin/leanchecker" --verbose "$name"
  echo "import $name" >> Inspect.lean
done
roots=()
while read -r name; do
  roots+=("$name")
  printf '#check %s\n#print axioms %s\n' "$name" "$name" >> Inspect.lean
done < "$base/$group.roots"
"$bin/lean" Inspect.lean
"$bin/leanexport" "${mods[@]}" -- "${roots[@]}" >proofs.jsonl
cp proofs.jsonl "$base/.runs/$group.jsonl"
python3 "$base/kernels.py" proofs.jsonl "$(shasum -a 256 proofs.jsonl | cut -d ' ' -f 1)" "${roots[@]}"
