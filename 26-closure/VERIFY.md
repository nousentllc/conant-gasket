# R12 verification record

The run used Lean 4.37.0 on arm64 macOS and the R10 Mathlib revision b19a33db3379b26e9dd8e640ee93c4f0548fca0a. [Tools](receipts/tools.sha256) and [versions](receipts/toolchain.txt) identify the local environment. [Input identities](receipts/inputs.git) lists the 107 reconstructed Git blobs for this run, relative to conant-gasket at parent 250b1618c4313da7bf884728d9979133eb830a82. That subset contains the required sources and receipts. It is not an inventory of the whole repository.

R10 was staged with [its own import logic](../24-origin/replay.py). The local cache lacked the umbrella Mathlib module. In temporary copies only, Rule imports selected dependencies instead of Mathlib, and NoBubble and Transfer have additional explicit imports. This preserves the original theorem bodies and pins. No original source file was edited. The 56 compiled modules and two diagnostic Lean inputs were rebuilt. The R10 axiom and statement reports matched the prior reports byte for byte. The unmodified full-import variant has not been run here. R11's two exports reproduced the prior digests.

The standard Lean checker ran on the 56 R10 modules, the grid and decoder, and each R12 module group. The [status summary](receipts/standard.txt) records successful commands. The export audit separately checks the named roots have proof entries and restricts the export axioms to propext, Classical.choice and Quot.sound. Each export was checked by leanchecker-paranoid, lean4lean, nanoda_bin, con-leche and con-ron. The latter two ran in verified mode. The digest was recomputed before each tool. The files below contain the export digest, root names and exit codes. These checks certify the Lean propositions with their hypotheses. They do not establish that the hypotheses hold.

| Export | Roots | Scope |
|---|---:|---|
| [AllTen](receipts/AllTen.ext) | 162 | R10 named roots, combined for this run |
| [Grid](receipts/Grid.ext) | 10 | R11 binary obstruction |
| [Decoder](receipts/Decoder.ext) | 5 | R11 six-bit decoder |
| [Census](receipts/Census.ext) | 6 | R12 exact binary reachability |
| [Returns](receipts/Returns.ext) | 50 | Projection, localized persistence, counting, recurrence and bridges |
| [SeriesProof](receipts/SeriesProof.ext) | 28 | 24 series and transfer roots plus 4 conditional counting and mask roots |
| [Trees](receipts/Trees.ext) | 8 | Bounded continuations and the obstruction |
| [MainProof](receipts/MainProof.ext) | 6 | Light-state exclusion and the two conditional decay endpoints |

The 275 distinct roots include 177 replayed roots and 98 roots in this folder, including eight recovered Pairing declarations. These numbers count audited names. The transitive dependencies overlap substantially across exports. The term “independent” refers to the external checking programs, which consume the same Lean export.

## Reproduce

Run from this directory in a checkout with its siblings. The first command audits the hash list, upstream Git identities, root inventories, receipts and printed axiom reports. It does not invoke the theorem provers. The second command uses a private temporary build directory. Supply the existing pinned Lake packages directory and install the five checker executables and leanexport in the pinned toolchain bin directory.

~~~sh
python3 -B replay.py
python3 -B replay.py --packages /absolute/path/to/.lake/packages --check-modules
~~~

The driver collects the steps run for this handoff. The component builds, audits and checker commands were executed during development. The packaged driver was tested in stored-audit mode. The full rebuild command also supports the optional --full-imports flag on a complete Mathlib cache. That flag can alter export hashes. Keep changed digests separate for a new review. Large exports and oleans are intentionally omitted.

## Repeat finite calculations

Use Python 3.13 and NumPy 2.3.5. Run with assertions enabled. Residues.py also executes Direct.py, which reads the omitted-vector list in Ten.lean. Pictures.py uses the direct child coefficients on one side and the literal picture rule on the other side.

~~~sh
python3 -B Residues.py > /tmp/conant12-residues.txt
cmp receipts/residues.txt /tmp/conant12-residues.txt
python3 -B Pictures.py > /tmp/conant12-pictures.txt
cmp receipts/pictures.txt /tmp/conant12-pictures.txt
~~~

The census.py generator writes Census.lean in the current working directory. Run it in a scratch directory to compare the generated source with the tracked proof. Regeneration matched byte for byte in this run.
