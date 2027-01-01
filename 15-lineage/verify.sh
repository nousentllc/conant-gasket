#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")"
group=${1:?select theory, exchange, network or audit}
case "$group" in
  theory) src=(Entropy.lean Histogram.lean Growth.lean Symmetry.lean Ordered.lean Unordered.lean Rates.lean);;
  exchange) src=(Entropy.lean Symmetry.lean Exchange.lean);;
  network|audit) src=(../11-cyclic-lean/Control.lean ../11-cyclic-lean/Drop.lean ../11-cyclic-lean/High.lean ../11-cyclic-lean/Settlement.lean ../11-cyclic-lean/Bands.lean ../11-cyclic-lean/Pulses.lean ../11-cyclic-lean/Reach.lean ../11-cyclic-lean/Lift.lean ../11-cyclic-lean/Seed.lean ../11-cyclic-lean/Project.lean ../11-cyclic-lean/Align.lean ../11-cyclic-lean/Canonical.lean ../11-cyclic-lean/Synth.lean ../11-cyclic-lean/Direct.lean ../11-cyclic-lean/Kernel.lean ../11-cyclic-lean/Interval.lean ../11-cyclic-lean/Dual.lean ../11-cyclic-lean/Realize.lean ../11-cyclic-lean/Two.lean ../11-cyclic-lean/Cyclic.lean ../11-cyclic-lean/Cylinders.lean ../12-grid-threshold/Sheet.lean ../12-grid-threshold/Machine.lean ../12-grid-threshold/Weight.lean ../12-grid-threshold/Clear.lean ../12-grid-threshold/Promote.lean ../12-grid-threshold/Silence.lean ../12-grid-threshold/Expose.lean ../12-grid-threshold/Threshold.lean ../12-grid-threshold/Volume.lean ../12-grid-threshold/Grid.lean ../14-query-geometry/Network.lean ../14-query-geometry/Cover.lean ../14-query-geometry/Criterion.lean ../14-query-geometry/Physical.lean Commitment.lean Bridge.lean Phase.lean);;
  *) exit 2;;
esac
if [[ "$group" == audit ]]; then
  src+=(Entropy.lean Histogram.lean Symmetry.lean Exchange.lean Ordered.lean Unordered.lean Rates.lean)
fi
base="$PWD"
mkdir -p evidence .runs
tmp="$(mktemp -d)"
trap 'rm -rf "$tmp"' EXIT
exec > "evidence/$group.txt" 2>&1
bin="$(lean --print-prefix)/bin"
export LEAN_PATH=. LEAN_NUM_THREADS=1
"$bin/lean" --version
if [[ "$group" == audit ]]; then
  shasum -a 256 lean-toolchain "${src[@]}" Audit.lean lab.py emit.py verify_counts.py
  cp Audit.lean lab.py emit.py verify_counts.py "$tmp/"
else
  shasum -a 256 lean-toolchain "${src[@]}" "$group.roots"
fi
cp "${src[@]}" lean-toolchain "$tmp/"
cd "$tmp"
if [[ "$group" == audit ]]; then
  python3 emit.py
  for module in Ordered Unordered Rates; do cmp "$module.lean" "$base/$module.lean"; done
  for path in "${src[@]}"; do
    name="$(basename "$path" .lean)"
    "$bin/lean" -DwarningAsError=true -j 1 -o "$name.olean" "$name.lean"
  done
  mkdir -p evidence
  "$bin/lean" -DwarningAsError=true --run Audit.lean
  python3 verify_counts.py > evidence/independent.txt
  cp evidence/* "$base/evidence/"
  echo "Reconstruction and independent comparisons passed."
  exit 0
fi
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
