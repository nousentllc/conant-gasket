#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")"
bin="$(lean --print-prefix)/bin"
dir="$(mktemp -d)"
trap 'rm -rf "$dir"' EXIT
cp CyclicFinite.lean CyclicSix.lean Audit.lean Crosscheck.lean crosscheck.py lean-toolchain "$dir/"
cd "$dir"
export LEAN_PATH=.
"$bin/lean" --version
shasum -a 256 *.lean crosscheck.py lean-toolchain
"$bin/lean" -j 1 -o CyclicFinite.olean CyclicFinite.lean
"$bin/lean" -j 1 -o CyclicSix.olean CyclicSix.lean
"$bin/lean" Audit.lean
"$bin/lean" Crosscheck.lean > images.txt
python3 -B crosscheck.py images.txt
