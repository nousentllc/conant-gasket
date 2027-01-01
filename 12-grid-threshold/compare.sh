#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")"
tmp="$(mktemp -d)"
trap 'rm -rf "$tmp"' EXIT
bin="$(lean --print-prefix)/bin"
cp ../11-cyclic-lean/*.lean ./*.lean lean-toolchain compare.py "$tmp"
cd "$tmp"
export LEAN_PATH=.
for m in Control Drop High Settlement Bands Pulses Reach Lift Seed Project Align Canonical Synth Direct Kernel Interval Dual Realize Two Cyclic Cylinders Sheet Machine Weight Clear Promote Silence Expose Threshold Volume Grid; do
  "$bin/lean" -j 1 -DwarningAsError=true -o "$m.olean" "$m.lean"
done
"$bin/lean" --run Sample.lean | python3 compare.py
