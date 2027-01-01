#!/bin/sh
set -eu
export LEAN_PATH=.
export PATH="$(lean --print-prefix)/bin:$PATH"
lean --version
lean -j2 -DwarningAsError=true -o Grid.olean Grid.lean
roots="Grid.noBijection Grid.obstruction Grid.evenRows Grid.oddRows Grid.edgeX Grid.edgeY Grid.corners Grid.mustFlip Grid.mustX Grid.mustY"
printf 'import Grid\n' > Audit.lean
for root in $roots; do
  printf '#check %s\n#print axioms %s\n' "$root" "$root" >> Audit.lean
done
lean Audit.lean > audit.txt
sh extern Grid $roots
grep -E 'theorem roots|exit|Export SHA' Grid.ext
