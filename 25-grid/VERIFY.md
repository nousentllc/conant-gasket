# Verification record

The checked scope is the binary transfer model in Grid.lean. Grid.obstruction gives an explicit alternative for every pair of address sets of a common length at least two. Grid.noBijection excludes simultaneous separation of all nonempty supports and realization of every output pattern. The two even and odd lemmas test the indicated scalar of B. Grid.alt proves its alternation. The complete ten-root list and types are in [audit.txt](audit.txt).

The pinned toolchain is Lean 4.37.0 with Std only. No Mathlib dependency is needed for this model. Local runs used arm64 macOS. tools.sha256 identifies the binaries for this run. The transitive axiom set contains only propext, Classical.choice and Quot.sound. No proof depends on a placeholder or native evaluation. No hosted CI result or independent statement comparison is claimed.

The first build and a clean second build agreed byte for byte on the audit and the export. The SHA-256 of the generated Lean export is 75fb15c122c60f3c771bf08e33cb9ba13310a9f4cad74328118bbcd84b3d0668. The checker inputs can be regenerated directly from the source here. [Grid.ext](Grid.ext) records the ten declarations and five checker results. The checker harness checks root presence, proof terms, axiom whitelist and the export digest before each run. [rebuild.txt](rebuild.txt) summarizes the clean run. Checkers validate the same formal statement and do not give independent proofs of its interpretation.

## Reproduce from a fresh folder

Use the pinned Lean toolchain with leanexport, leanchecker-paranoid, lean4lean, nanoda_bin, con-leche and con-ron in its bin directory. Scripts assume shasum, Python with assertions enabled, and NumPy for the experimental checks. Tested with Python 3.13.2 and NumPy 2.3.5.

~~~sh
shasum -a 256 -c SHA256SUMS.txt
sh replay.sh
shasum -a 256 Grid.jsonl
python3 -B R11-grid.py > grids.new
cmp grids.new grids.txt
python3 -B Suffix.py > suffix.new
cmp suffix.new suffix.txt
LEAN_PATH=. lean --run Cross.lean > observations.tmp
python3 -B cross.py < observations.tmp > cross.new
cmp cross.new cross.txt
~~~

Run in a disposable copy. Replay regenerates Grid.ext, the audit and the export. Timing strings may vary. Inspect the digest and exit codes. To check the Lean theorem without the export tools run lean -DwarningAsError=true Grid.lean in this directory.

R11-grid.py compares the closed binary bands with a rational recurrence before testing full and restricted ranks. Its compute function comes from the R9 rational calculation. Cross.lean evaluates the definitions in the proof and cross.py compares them entry by entry against the grids. A cross-check shares mathematical conventions with the model and is finite. Suffix.py iterates spans starting from rows whose last two paired letters are identical, using elimination over the two-element field. Its columns in suffix.txt are depth, rank and the proposed comparison value.

## Decoder and second precision

Run after the Grid build. The additional five roots in [decoder-audit.txt](decoder-audit.txt) are Grid.decodeSample, Grid.sampleInjective, Grid.stable, Grid.history and Grid.recoverAfter. They depend on propext and Classical.choice. The first and clean builds gave identical decoder exports and axiom audits. The export digest is bb289689b6f97f34cb8395419172f7b3c763424a8cd74dda7bab4549a379fdc2. See [Decoder.ext](Decoder.ext) for all five checker outcomes. Across the two exports there are 15 distinct named roots. Grid.decodeSample uses a kernel computation on the entire 64-element family. Grid.stable is an algebraic identity for arbitrary dual test rows. Grid.history extends it through any finite prefix.

~~~sh
sh replay-decoder.sh
shasum -a 256 Decoder.jsonl
python3 -B Reachable.py > reachable.new
cmp reachable.new reachable.txt
python3 -B LiftTest.py > lift.new
cmp lift.new lift.txt
~~~

The 35-state count and the modulo-four collision are exact computations outside the Lean exports. Reachable.py uses the invariant shape, and tests the actual candidate sets by rank and pairwise distinction. LiftTest.py uses side lengths 9 and 10 for total address length at most 8. One step can move each input index down at most one, so neither cutoff can affect those origin readings. It also computes the seven readings from scratch in the integer picture for each prefix.
