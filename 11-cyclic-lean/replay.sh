#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")"
group="${1:?specify a group}"
case "$group" in
  small) src=(finite/CyclicFinite.lean);;
  six) src=(finite/CyclicFinite.lean finite/CyclicSix.lean);;
  general) src=(Control.lean Drop.lean High.lean Settlement.lean Bands.lean Pulses.lean Reach.lean Lift.lean Seed.lean Project.lean Align.lean Canonical.lean Synth.lean Direct.lean Kernel.lean Interval.lean Dual.lean Realize.lean Two.lean Cyclic.lean Cylinders.lean);;
  *) exit 2;;
esac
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
