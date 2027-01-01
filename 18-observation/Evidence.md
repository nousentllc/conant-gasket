# Verification and comparison

## External cross-check

We read the [Co-Scientist D7 thread](https://labs.google.com/science/workbench/projects/c75209b3-3f91-4192-8048-c9c1cb63832a/threads/dc68000c-0e33-4225-b49b-74c9c79d724e) on 31 December 2026. The request specified the model, the descending-lift approach and the questions. It did not supply the new local D7 counts or ranks. The Workbench shared the project and earlier conjectures, so this is corroboration by a separate implementation with shared context. Its higher-dimensional investigation was still in progress. We used no Workbench code or outputs as proof inputs.

| D7 quantity | Workbench observation | Local verification |
|---|---|---|
| Observable bits, ordered and unordered counts | 254, 806,635, 6,083 | Same by projected enumeration. The two-word graph independently gives 6,083 and matches all unordered transitions. |
| Successive rank losses | 64, 64, 64, 64, 32, 32, then 0 | Same by exact descending elimination. |
| Single law | Rank 5,763 at 21, all pure types distinct | Same rank at 21 by a modular Gram minor bound, distinct rows on the certified rational basis. |
| Ordinary pair | Rank 6,068, kernel support 73, silence ambiguous | Same three conclusions. |
| Opposite first daughters with root observed | Rank 6,051, support 65, silence identified | Same, including the common daughter on support. |
| Combined labels and independent triples | Full rank 6,083 for each | Same. Locally each reaches full rank at 15 and fails at 14. |
| Six-point obstruction | Reachable and minimum support in D4–7 | Same. Local minimality uses only possible kernel support and an affine second-moment argument. |

We do not attribute the universal two-register proof, the all-D single diameter, the Lean reachability argument, the continuum of routing parameters or the sharp dual bounds to Workbench. Its orbit observations may help explain the D7 state count but do not establish a causal explanation. Claims about variants dropping the root observation are outside this comparison.

## Replay

Use a clean working directory for the formal run. The numerical replay builds in a temporary directory and compares all seven logs with the tracked originals. It requires a C++17 compiler and Python 3.13 with the packages in requirements.txt. It does not download data. Leave Python assertions enabled. On the reference machine the heaviest step was the dense modular D7 calculation.

    shasum -a 256 -c SHA256SUMS
    python3 -m pip install -r requirements.txt
    bash replay.sh
    bash verify.sh

[project.log](project.log), [folded.log](folded.log), [peak.log](peak.log), [top.log](top.log), [routing.log](routing.log), [geometry.log](geometry.log) and [lower.log](lower.log) record the numeric evidence. [replay.log](replay.log) records a second end-to-end execution. The two numerical linear algebra methods share the quotient table. The graph is checked separately by a different representation. D8 uses only the two-word enumeration and upper-space calculation. All numerical results in the table on the front page are exact rank determinations, not estimates from floating point fits.

## What the kernels checked

Pinned Lean 4.37.0, release commit 8ace68f13a4e75a6379035dc8cb6366221ca8c1d. In addition to the ordinary installation, verify.sh requires leanchecker, leanexport and the binaries invoked in kernels.py under the Lean binary directory. It compiles all eight modules with warnings as errors, replays them, prints the 49 statements and their axiom reports, exports the named roots, verifies every requested proof body and checks the allowed axioms. The stock toolchain by itself may lack the extra binaries.

The [original receipt](verification.log) includes source hashes, the export digest and every exit code. The shared export was accepted by leanchecker-paranoid, lean4lean, nanoda_bin, con-leche and con-ron. The proof allowlist is propext, Classical.choice and Quot.sound. Different declaration counts reflect checker reporting conventions. This is kernel diversity on one export. Statement interpretation requires separate review.

| Module | Scope |
|---|---|
| Motif, Designs | Six inherited roots on moment cancellation, local recovery and conditional design tests. |
| Reach | Reachability from the specified seed for every D = n+4, including backwards use of a finite injection. |
| Laws | All-word aliases, distinct event columns, silence on the six states, ordinary pair cancellation, triple and routed contrasts. |
| Routing | Integer weights, routed cancellation, second-design contrast, nonsingular design identity and same-daughter endpoint. |
| Delay | Reachability and all-word identities for delayed pulses, including the sharp four-state single-law equality. |
| Score | Pointwise lower and upper scores and uniqueness of the zero-score state for valid lengths. |
| Population | Counted-word recovery of the score and sharp one-sided upper inequality for arbitrary equal-size lists of valid states. Exchange the lists to obtain the other direction. |

The Lean starting point is the relative two-word update. The spatial change of variables, identification of unordered types, graph enumeration, rank and determinant certificates, minimality argument, real-weight normalization, total variation calculation and general rank lower-bound count are written mathematics or executable checks outside the Lean export. There is no claim of a checked universal rank formula, exact global pair diameter beyond D7, or empirical biological identification.
