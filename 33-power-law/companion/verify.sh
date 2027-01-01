set -eu
here=$(cd "$(dirname "$0")" && pwd)
m=$1
prefix=$2
mkdir -p receipts
f=receipts/$m
lean -j1 -s32768 -o $m.olean $m.lean >$m.log 2>&1
roots=$(awk -v ns=$prefix '/^theorem /{print ns"."$2}' $m.lean)
leanexport "$m" -- $roots >$m.jsonl
shasum -a 256 $m.jsonl >$f.sha256
leanchecker --from-export $m.jsonl >$f.std 2>&1
python3 "$here"/../kernels.py $m.jsonl "$(awk '{print $1}' $f.sha256)" $roots >$f.ext 2>&1
