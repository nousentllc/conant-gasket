#!/bin/bash
set -euo pipefail
cd "$(dirname "$0")"
tmp="$(mktemp -d)"
trap 'rm -rf "$tmp"' EXIT
cp ./*.py direct.cpp "$tmp/"
root="$PWD"
cd "$tmp"
${CXX:-clang++} -std=c++17 -O3 direct.cpp -o direct
(./direct 5 > t5; ./direct 6 > t6) 2> direct.log
diff -u "$root/direct.log" direct.log
python3 -u exact.py >exact.log
diff -u "$root/exact.log" exact.log
python3 gramcheck.py >gramcheck.log
diff -u "$root/gramcheck.log" gramcheck.log
python3 hinges.py >hinges.log
diff -u "$root/hinges.log" hinges.log
python3 observations.py >observations.log
python3 observations.py --other >other.log
diff -u "$root/observations.log" observations.log
diff -u "$root/other.log" other.log
echo "All six logs match."
