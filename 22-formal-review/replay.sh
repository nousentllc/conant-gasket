#!/bin/bash
set -euo pipefail
here=$(cd "$(dirname "$0")" && pwd)
cache=$(cd "${1:?Pass the pinned Mathlib .lake/packages directory}" && pwd)
out=$(mktemp -d)
trap 'rm -rf "$out"' EXIT
cd "$here"
cp *.lean *.sh *.py *.roots lean-toolchain lake-manifest.json restored newmods endmods pilotmods "$out/"
cp ../19-reach-budget/{certificate.js,verify.js} "$out/"
for m in $(cat restored); do cp "../19-reach-budget/$m.lean" "$out/"; done
cp ../15-lineage/{Entropy,Histogram}.lean "$out/"
cp ../3-checks/{verify_vanishing,verify_reach,verify_reach_flow}.py "$out/"
cp ../21-unequal/{model,proof}.py "$out/"
cp -R ../21-unequal "$out/unequal"
cd "$out"
bash audit.sh "$cache"
bash unequal/run.sh >combined.log
tail -n $(wc -l < unequal/replay.log) combined.log | diff - unequal/replay.log
grep -E 'theorem roots|exit 0|Export SHA256' combined.log
python3 arithmetic.py
cmp Nine.lean "$here/Nine.lean"
for group in Restored New Extensions Bound Bridge PilotRun; do
  case "$group" in
    Restored) mods=$(cat restored);;
    New) mods=$(cat newmods);;
    Extensions) mods=$(cat endmods);;
    Bound) mods=Envelope;;
    Bridge) mods=Limit;;
    PilotRun) mods=$(cat pilotmods);;
  esac
  bash compile.sh "$cache" $mods
  bash check.sh "$cache" "$group" $mods
  cmp "$group.roots" "$here/$group.roots"
done
python3 verify_reach.py
python3 verify_reach_flow.py
