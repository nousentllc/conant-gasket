set -eu
source ./env
export LEAN_NUM_THREADS=1
root=R18Escape
dir=receipts
mkdir -p "$dir"
mods="Trials.lean Concentration.lean Scale.lean R17Bridge.lean Power.lean R18Tau.lean R18Cut.lean R18State.lean R18Drift.lean R18Cert.lean R18Block.lean R18Basis.lean R18Escape.lean"
shasum -a 256 $mods lean-toolchain kernels.py > "$dir/sources.sha256"
lean --version > "$dir/version.txt"
roots=$(awk '/^namespace / {ns=$2} /^theorem / {print ns"."$2}' $mods)
echo "$roots" > "$dir/roots.txt"
echo exporting
leanexport "$root" -- $roots > "$root.jsonl"
shasum -a 256 "$root.jsonl" > "$dir/export.sha256"
echo standard
leanchecker --from-export "$root.jsonl" > "$dir/standard.log" 2>&1
echo "leanchecker exit 0" >> "$dir/standard.log"
echo external
python3 kernels.py "$root.jsonl" "$(awk '{print $1}' "$dir/export.sha256")" $roots > "$dir/independent.log" 2>&1
shasum -a 256 -c "$dir/sources.sha256"
echo complete
