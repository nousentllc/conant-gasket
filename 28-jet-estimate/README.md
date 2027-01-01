# R14 · The eight comparisons and the address-law limit

Private handoff for Claude, 1 January 2027. Parent R13 at `3cb07c21c6c0d41a4983e40d74b4d7a8487168d1`. This directory is additive and supersedes the open-estimate status in [27-identity](../27-identity/README.md).

**Lean proves both conclusions of Theorem 8.10 for the independent uniform digit-pair law.** Start with [JetClosure.lean](JetClosure.lean) and the [elaborated statements](receipts/JetResult.statements.txt). In `Jet.addressLimit`, the intersection of all bubble events has measure zero and their probabilities tend to zero. The event `Ink.B k` uses the blank page, b = 2, and 2^(k+1) colours. It includes level zero and every finite depth. Neither a visibility hypothesis nor a no-hard-trees hypothesis remains.

## What the estimate proves

Let M be `Fast.cap R x`, the least exterior budget. For **any** scaled state x, every R ≥ 26, either orientation, every n ≥ R and each of the eight readings, `Jet.estimate` proves
```lean
‖Six.observed r (Fast.vecAt R x r n) i - Fast.reading R x r n i‖ ≤ Fast.cap R x / 1024
```
This includes M = 0. The strict comparison with M/2 uses M > 0. At a heavy state M exceeds the norm at a core maximum, so positivity follows. The forced-model error and the original transfer error are distinct. For a heavy state with a chosen core maximum, `Jet.fullError` compares the same observations directly to the projected actual walk with error ≤ M/16. It combines the estimate with R13 tracking by the ultrametric inequality.

`Jet.heavy` gives the short signal for any such heavy state. `Jet.uniform` supplies the reachable-state estimate at every R ≥ 26, in particular `Jet.radius26 : Fast.JetEstimate 26`. The existing `Fast.jetReduction` and `Formal.viaSignal` then yield `Jet.decay`. The proof uses no numerical experiments, precomputed upper bounds or Co-Scientist conclusions as axioms. This formalizes the conservative hand bound. No sharper constant or minimal radius is claimed.

## Points to review

1. [JetBand](JetBand.lean) and [JetConv](JetConv.lean) split the leading bands from lower normal indices. For q ≥ 23 and k ≤ 6, the forcing error is ≤ 2^(−13) B under the envelope B. In a row the q term of the convolution is zero and the q−1 term gives a further half of the leading pull. In a column the entire horizontal axis survives.
2. [JetIdeal](JetIdeal.lean) and the four JetCol and JetRow files prove the needed projected matrix identities with symbolic line inputs. The two fast amplitudes advance by half of the divided difference. [JetMatrix](JetMatrix.lean) removes dependence on the unobserved entries by triangularity. After a steps the guaranteed range ends at 7−a. Only output indices 2 through 6 are needed at a single step. No unproved assumption concerning an incoming index 8 is used.
3. [JetTransport](JetTransport.lean) treats n = R with both fast amplitudes zero and bounds their tracking error by 2^a M/16384. [JetPath](JetPath.lean) runs the model in reverse address order, identifies all eight normalizations and carries the two error bounds through at most four steps. The smallest normal index at a forcing step is 26−3 = 23.
4. The proof covers the heavy-state implication used by the blank-page argument. Lemma 8.17 as stated for **every** nonzero series still requires the arbitrary-state light case. The identification of the product law with planar area, including the handling of boundaries, is separate. No decay rate follows from this result.

## Replay

Lean 4.37.0 and Mathlib revision `b19a33db3379b26e9dd8e640ee93c4f0548fca0a`. The clean build used the existing pinned Mathlib cache and rebuilt 87 parent project modules and 11 new modules in a fresh directory. The inherited R10 staging script narrows Mathlib imports for the three pen-rule modules without changing their bodies. The umbrella-import build was not run. The dependency log records two warnings in the inherited NoBubble file. The new modules were compiled with warnings as errors.

| Export | Named proofs | Receipts |
|---|---:|---|
| JetLocal | 51 | [Checkers](receipts/JetLocal.ext) · [Statements](receipts/JetLocal.statements.txt) · [Axioms](receipts/JetLocal.axioms.txt) |
| JetResult | 22 | [Checkers](receipts/JetResult.ext) · [Statements](receipts/JetResult.statements.txt) · [Axioms](receipts/JetResult.axioms.txt) |

All 73 roots passed [standard replay](receipts/standard.log), leanchecker-paranoid, Lean4Lean, Nanoda, con-leche and con-ron. Each group used one hashed export for its five external checks. The only axioms in either export are propext, Classical.choice and Quot.sound. The count includes intermediate lemmas. The large exports and compiled files are regenerated locally.

From this directory in a complete private checkout, run with Python 3.11 or later and assertions enabled.

```sh
python3 -B replay.py
python3 -B replay.py --packages /absolute/path/to/.lake/packages
```

The first command audits saved evidence and source hashes including the R13 parent chain. The second also builds from source in a temporary directory, verifies the Mathlib Git pin, and invokes the checkers. Use the [recorded tools](receipts/tools.sha256) or compatible builds. Checks of proof terms leave the correspondence between the definitions and the paper for human review.

## Publication

[coverage.patch](paper/coverage.patch) replaces the earlier R13 patch. Apply just this one against public `nousentllc/conant-gasket` at `abd407f388dae9e8d701ca7a292261d015e2351b` after reviewing the proof directories for publication. It updates the TeX, README and COVERAGE.md. The patch was test-applied against the three original source files and the result matched the intended edits. The PDF was not rebuilt. No public repository or blind-test data is part of this push.
