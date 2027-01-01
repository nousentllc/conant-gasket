set -euo pipefail
source env.sh "$1"
group=$2
shift 2
python3 roots.py "$@" > "$group.roots"
shasum -a 256 "$group.roots" lean-toolchain kernels.py lake-manifest.json
for m in "$@"; do shasum -a 256 "$m.lean"; done
leanchecker --verbose "$@"
for m in "$@"; do echo "import $m"; done > "Audit$group.lean"
while read -r r; do echo "#check $r"; echo "#print axioms $r"; done <"$group.roots" >> "Audit$group.lean"
lean -j2 -DwarningAsError=true "Audit$group.lean"
leanexport "$@" -- $(cat "$group.roots") > "$group.jsonl"
python3 kernels.py "$group.jsonl" "$(shasum -a 256 "$group.jsonl"|cut -d' ' -f1)" $(cat "$group.roots")
