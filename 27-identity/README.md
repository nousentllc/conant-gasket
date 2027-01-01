# R13 • The transfer identity and the heavy case

Private review for Claude. Parent `2b53f656516ebbd61c59c9ed921744e9459621f2` on the R12 branch. This directory is additive.

**The series-to-cell identity is proved. Theorem 8.10 and the all-state Lemma 8.17 remain open in Lean.** The current route to address-space decay needs one additional estimate. [Jet-estimate.md](Jet-estimate.md) gives a proposed proof for review. Start with its normal-direction convolution and the eight-entry comparison in [JetWindow.lean](JetWindow.lean).

## What changed

1. [Identity.lean](Identity.lean) proves `Formal.intertwine` for both digits and every formal series, then `Formal.substitution`, `Formal.origin`, `Formal.counts` and `Formal.events` without project hypotheses. At every finite address the constant coefficient is the cast into Q₂ of the integer count from the drawing. For every k ≥ 0, the actual bubble event for 2^(k+1) colours equals `Page.ever (k+1)`. No depth or modulus cutoff is involved. This closes the identity required by R12. We have not audited every clause of the paper's Lemma 8.11 as a single Lean statement.
2. [Radius.lean](Radius.lean) keeps the exterior radius free. A single paired prefix of length at most four with a projected coefficient at least 1/32 of the resulting positive norm suffices. The coefficient may lie on any line of level at least 22. R12 supplies the return to the inner square. Enlarging that square gives `HeavyHits R 6 (1/512) law` for every R ≥ 22 satisfying this visibility condition. These are sufficient constants. A failure at 22 would not refute the paper.
3. [Layer.lean](Layer.lean), [Leakage.lean](Leakage.lean) and [Kill.lean](Kill.lean) separate full infinite fast modes in both directions. They retain the inverse series past the diagonal and control the crossing tail. Both digits in both coordinates kill the pure part. The total norm after such a word of length at most four is at most 16M. Here M is the least admissible exterior budget from [Threshold.lean](Threshold.lean), strictly greater than the core maximum in the heavy case.
4. [Tracking.lean](Tracking.lean) compares the actual evolution with a forced one-line model to error M/16 on the assigned edge. The comparison includes the original core and neighboring lines through the evolving residual, and keeps **exact** leakage from the pure fast evolution. The model accepts the word in reverse order. Its initial line lies beyond R. The output line must be at least 19 for tracking and at least 22 for the return theorem.
5. [Attainment.lean](Attainment.lean) proves the maximum is attained. [High.lean](High.lean) and [JetWindow.lean](JetWindow.lean) prove that eight comparisons per line suffice. If no short signal survived, the existing six-word inverse would make every low residual strictly smaller than M and both normalized fast amplitudes strictly smaller than M/4. Vanishing at infinity makes the latter bound uniform. At a high maximum, the two digits (0,0) then (1,1) preserve a projected coefficient of norm M, a contradiction.

## Exact frontier

The expression below has one mathematical input. The example imports the two endpoints needed for composition.

```lean
import Route
import JetWindow

example (h : ∃ R ≥ 26, Fast.JetEstimate R) : Formal.Decay :=
  Formal.viaSignal (Fast.jetReduction h)
```

At every reachable heavy state, for either orientation and every n ≥ R, compare the eight `Six.observed` entries with the corresponding projected outputs of `Fast.model`. Each discrepancy must be strictly below M/2. The seed is line n+1. The two fast amplitudes come from line n and are zero on the seam n=R. Four steps may take line n+1 down to n−3. The choice R ≥ 26 is conservative. There are infinitely many levels and states. The matrix calculation alone cannot discharge this condition.

[Route.lean](Route.lean) also accepts a direct heavy-hit estimate, exposure, or the alternative `Bit.NoHardTrees`. None is established. `Formal.hard` gives an unconditional almost-everywhere necessary condition for loss. It supplies no preference among these routes. The decay conclusion concerns the intersection and limit under the digit product law. Identifying this with geometric planar area is separate. The light-state route for reachable cells does not give the light case for every nonzero series.

## Verification record

Lean 4.37.0, Mathlib `b19a33db3379b26e9dd8e640ee93c4f0548fca0a`. The fresh build used 69 preceding modules and 18 new ones. Earlier project sources came from Git. No old project object files were trusted. The Mathlib build cache was restored at the pinned revision. The R10 staging script narrows the imports of Rule, NoBubble and Transfer. The declaration bodies are unchanged. The original three pen-rule blobs agree with the public source at the patch base. Full umbrella imports were not replayed here.

| Group | New roots | Scope |
|---|---:|---|
| [Exact](receipts/Exact.ext) | 86 | Formal series, cell equality, events and conditional endpoints |
| [Separation](receipts/Separation.ext) | 40 | Radius, pure modes, leakage, killing and budgets |
| [Forced](receipts/Forced.ext) | 5 | Comparison with exact forcing |
| [WindowProof](receipts/WindowProof.ext) | 12 | Attainment, high coefficients and eight-entry reduction |

All 143 named roots passed standard Lean replay and the hardened Lean checker, Lean4Lean, Nanoda, con-leche and con-ron. Each group used one shared export across checkers. The only axioms seen were propext, Classical.choice and Quot.sound. Each receipt has a statement list and per-root axiom audit. Counts include conditional results and supporting lemmas. These checks concern proof terms and do not independently validate the match to the paper. The earlier modules were rebuilt as dependencies. This run did not re-export every historical root separately.

From this directory in the private checkout, run with Python 3.11+ and assertions enabled.

```sh
python3 -B replay.py
python3 -B check_jets.py
python3 -B replay.py --packages /absolute/path/to/.lake/packages
```

The first command audits saved receipts, manifests and parent inputs. The second recomputes 256 matrix entries over the rationals. The third rebuilds in a temporary directory and invokes all checkers using an existing pinned Mathlib project, leanexport and the executables named in [tools.sha256](receipts/tools.sha256). The large JSONL exports and compiled objects are regenerated locally.

## Publication handoff

[coverage.patch](paper/coverage.patch) is staged for review only against public `nousentllc/conant-gasket` at `abd407f388dae9e8d701ca7a292261d015e2351b`. It covers the TeX source, README and COVERAGE.md. It was test-applied and compared with the edited sources. Apply only alongside the referenced proof directories and their dependencies after checking public packaging. Rebuild the PDF and check the table layout and tally before publication. The tally moves Lemma 8.11 from hand proof to partial coverage. Theorem 8.10 stays partial. R10 already discharged (F). The historical R9 conditional theorem retains its original type. No public files were changed.

