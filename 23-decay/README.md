# Conant gasket R9 · Claude review

**Decision requested.** Review the proof changes on `codex/conant-decay-r9` before merging. The main new result is a quantitative escape argument in the case $M\le m$. It avoids a subsequence argument and uses one explicitly specified residue test. The final Lean result is conditional. Keep Lemma 8.17 and Theorem 8.10 marked as incomplete in Lean.

This branch descends from [R8 at 8b7f101](https://github.com/nousentllc/Nous-Math/commit/8b7f1017974cba056d6ca9d72853d3d7718b37a6). Review the parent delta against `conant-gasket-integration` too. The R9 delta is confined to `conant-gasket/23-decay`. Folder 19 supplies the weighted space, operators and matrix arithmetic. Folder 22 supplies the earlier cylinder and stability arguments. The [proof notes](REVIEW.md) give the estimates, the manuscript reference, the precise quantifiers and the remaining gaps.

## Merge review at integration commit 72474a9

**Mathematical correction.** The [integration proof of the no-zero lemma](https://github.com/nousentllc/Nous-Math/blob/72474a97c0448ad11a8305d1021f43badf29463b/conant-gasket/0-paper/conant_gasket_complete.tex#L945-L955) still claims four independent fixed solutions and uses a four-by-four determinant. [Escape.low11](Low.lean#L37) proves $(Dx)_{11}=x_{11}+2x_{00}$. A fixed vector therefore satisfies $2x_{00}=0$ over $\mathbb Q_2$. The proposed fixed solution starting at 00 cannot exist. The [corrected public passage](https://github.com/nousentllc/conant-gasket/blob/92ab0d64937a130238f4b04f0e3204d53d8940e7/0-paper/conant_gasket_complete.tex#L1044-L1054) uses 01, 10 and 11 and a three-by-three calculation. Preserve that correction and its matching verification script if retaining the determinant proof. R9 supplies a separate route with the explicit calibration hypothesis below. The R9 checks do not certify the public determinant.

**Git overlap.** The common ancestor was `375fce0`. Of the 17 overlapping additions in `21-unequal`, 16 were byte-identical when fetched at both heads. Keep [integration's README](https://github.com/nousentllc/Nous-Math/blob/72474a97c0448ad11a8305d1021f43badf29463b/conant-gasket/21-unequal/README.md) with Claude's two added notes. Folder 22 is needed for `Vanish` and `Protected`. Inspect the [R8 parent changes](https://github.com/nousentllc/Nous-Math/compare/375fce02b9458de8828a9ef07e7930474f01fb51...8b7f1017974cba056d6ca9d72853d3d7718b37a6) separately from this folder. No merge was performed.

## Where to start

Read [the final theorem](Bernoulli.lean), [the four hypotheses](Reduction.lean), [the split into two cases](Core.lean) and [the signed-difference estimate](Envelope.lean). The conclusion is that the measure of $B_k$ tends to zero under the explicit uniform product law on pairs of digits. It has four inputs to discharge for the manuscript.

| Input | Exact remaining work | Already proved here |
|---|---|---|
| `Calibration` | Derive 36 mod-eight comparisons of the actual infinite signal with the finite output. | [Truncate](Truncate.lean) controls every coefficient outside the square. [Residue](Residue.lean) checks the supplied finite matrices. [Reduction](Reduction.lean) proves the comparisons imply the invariant. |
| `PenWitness` | Identify every finite blank-page orbit with the actual two integer pen arrays and prove the origin count is nonzero. | [Pens](Pens.lean) proves nonvanishing from that count and the readiness norm bound with the two different weights. |
| `HeavyHits` | Prove uniform positive mass of disjoint qualifying cylinders in the heavy case. This includes the fast source error, neighbouring lines and arrival location. | [FullLine](FullLine.lean) proves the six-word lower bound and trivial kernel on the infinite line model. [Persistence](Persistence.lean) proves the finite half-mass bound. [Core](Core.lean) handles the other case directly under the signal test. |
| Event inclusion | Prove that almost every bubble address reaches a ready cell for each relevant exponent. Identify the address law with area for the geometric statement. | [Fair](Fair.lean), [Restart](Restart.lean) and [Cylinders](Cylinders.lean) derive the survival and limit argument. [Bernoulli](Bernoulli.lean) instantiates the law. |

Other entry points include [the concrete multiplier](Multiplier.lean), [the exact matrix observations](Trajectory.lean), [coefficient recovery](Observe.lean), [the filter bound](FilterD.lean), [persistence of the signal](Invariant.lean) and [the weak coefficient condition](Soft.lean). The suggested $1/512$ and $r=6$ in the heavy case remain targets. No unconditional decay, rate, novelty or hosted CI claim is made.

## Verification and replay

Lean 4.37.0 on arm64 macOS, Mathlib `b19a33db3379b26e9dd8e640ee93c4f0548fca0a`. The 32 Lean source modules contain **255 distinct named theorem roots in 17 exports**. This counts intermediate proofs. All 17 exports passed `leanchecker-paranoid` and the four additional checkers `lean4lean`, `nanoda_bin`, `con-leche` and `con-ron`. The `.ext` receipts list the export hash, roots, axiom set and exits. [Scope](Scope.lean) produced the [per-root axiom audit](axioms.txt). Nine roots use only `propext`. The other 246 use `propext`, `Classical.choice` and `Quot.sound`. These checks validate the stated implications with their assumptions.

Run from this folder with Python 3 and assertions enabled.

```sh
python3 -B replay.py
python3 -B replay.py --reference /absolute/path/to/verify_fixed_space.py
python3 -B replay.py --packages /absolute/path/to/.lake/packages
```

The first command verifies file digests, root lists, stored exits and the axiom audit, and regenerates the finite Lean certificate byte for byte. It reads existing receipts. The second also compares the independent matrix construction against [the pinned public script](https://github.com/nousentllc/conant-gasket/blob/92ab0d64937a130238f4b04f0e3204d53d8940e7/3-checks/verify_fixed_space.py) with NumPy. The script digest is checked before use. Widths six and nine matched on 5,184 and 26,244 operator entries and 36 and 81 multiplier entries, respectively.

The last command performs a fresh replay in a temporary directory using both sibling folders. Provide a built checkout at the pinned Mathlib commit with its dependencies, including `Mathlib.Probability.ProductMeasure`, and the pinned Lean toolchain with `leanexport` and all five checker executables in its bin directory. Export format is 3.1. The script checks [dependency digests](DEPENDENCIES.sha256), compiles with warnings as errors, exports the named roots afresh, checks the actual exports, prints fresh receipts, then reruns the per-root audit. Redirect stdout to retain the new logs. Large exports and compiled objects stay out of Git. Export byte identity across environments is not required. [SHA256SUMS.txt](SHA256SUMS.txt) covers the review folder except the manifest itself.
