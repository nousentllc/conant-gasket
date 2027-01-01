#!/bin/sh
set -eu
export LEAN_PATH=.
export PATH="$(lean --print-prefix)/bin:$PATH"
lean --version
lean -j2 -DwarningAsError=true -o Decoder.olean Decoder.lean
roots="Grid.decodeSample Grid.sampleInjective Grid.stable Grid.history Grid.recoverAfter"
printf 'import Decoder\n' > DecoderAudit.lean
for root in $roots; do
  printf '#check %s\n#print axioms %s\n' "$root" "$root" >> DecoderAudit.lean
done
lean DecoderAudit.lean > decoder-audit.txt
sh extern Decoder $roots
grep -E 'theorem roots|exit|Export SHA' Decoder.ext
