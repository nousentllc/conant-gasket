#!/usr/bin/env bash
# Run from the original project after lake build. Supply the directory
# containing coverage.txt as the first argument.
set -eu
out="${1:?supply the audit directory}"
bin="$(lean --print-prefix)/bin"
tmp="$(mktemp -d)"
trap 'rm -rf "$tmp"' EXIT
names=$(awk -F"'" '/^\047Conant\./ {print $2}' "$out/coverage.txt")
test "$(echo "$names" | wc -l)" -eq 25
echo "Roots"
echo "$names"
lake env "$bin/leanexport" ConantGasket -- $names > "$tmp/base.jsonl"
wc -c < "$tmp/base.jsonl"
shasum -a 256 "$tmp/base.jsonl" | cut -d ' ' -f 1
"$bin/leanchecker-paranoid" --from-export "$tmp/base.jsonl"
"$bin/lean4lean" --import "$tmp/base.jsonl"
python3 "$out/../check_export.py" "$tmp/base.jsonl" 4c4467e8c8e9976dcba1e51773fda830a57c6b56dcb5b24cd733ee43557e1c3e $names
