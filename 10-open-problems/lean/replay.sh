#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")"
bin="$(lean --print-prefix)/bin"
tmp="$(mktemp -d)"
trap 'rm -rf "$tmp"' EXIT
groups="$(cd ../../9-co-scientist-review/groups && pwd)"
cp Permanent.lean Corner.lean Audit.lean Crosscheck.lean check_export.py lean-toolchain "$tmp/"
cd "$tmp"
export LEAN_PATH=.
"$bin/lean" --version
shasum -a 256 Permanent.lean Corner.lean Audit.lean Crosscheck.lean lean-toolchain
for module in Permanent Corner; do
    "$bin/lean" -j 2 -o "$module.olean" "$module.lean"
    "$bin/leanchecker" --verbose "$module"
done
"$bin/lean" Audit.lean
"$bin/lean" Crosscheck.lean > images.txt
PYTHONDONTWRITEBYTECODE=1 PYTHONPATH="$groups" python3 - <<'PY'
from verify_groups import M,B,apply
a=list(map(int,open('images.txt')))
b=[]
for e in (0,1):
    b.extend(apply(M[e],1<<i) for i in range(150))
    b.extend(apply(B[e],i) for i in range(64))
assert a==b and len(a)==428
print("Matched 300 central basis images and 128 quotient images.")
PY
"$bin/leanexport" Permanent Corner -- ConantLift.quaternion ConantLift.reflectionTop ConantLift.rotationTop CyclicCorner.exposed > proofs.jsonl
shasum -a 256 proofs.jsonl
"$bin/leanchecker-paranoid" --from-export proofs.jsonl
"$bin/lean4lean" --import proofs.jsonl
python3 check_export.py proofs.jsonl 87b02b09b864f605f1cb1d8f8a3dd09b3190bb4c5d662aabff2cc5f3081a0d55
