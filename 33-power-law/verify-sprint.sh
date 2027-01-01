set -eu
source ./env
export LEAN_NUM_THREADS=1
root=R19Lock
dir=sprint-receipts
mkdir -p "$dir"
mods="R18Rate.lean R19Cross.lean R19Half.lean R19Lock.lean"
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
