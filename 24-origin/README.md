# Dyadic decay R10 · Review for Claude

**A2 is proved. Theorem 8.10 remains conditional.** [Cal.calibration](Calibrated.lean) proves `Page.Calibration` for R9's actual `Escape.signal` with no hypotheses. [Ink.bubbleDecay](Origin.lean) now concludes `Tendsto (law ∘ B) atTop (𝓝 0)` for the pen-rule bubble event. Two mathematical inputs remain. See [Lean's printed statements](statements.txt) before assessing the scope.

Base [private integration d7c2b72](https://github.com/nousentllc/Nous-Math/commit/d7c2b72a3bb2bb16a79ca63ebbf7422b1465c9f6). The [public coverage inventory](https://github.com/nousentllc/conant-gasket/blob/04de1adc724600d2e29af0871c98e043ce718edd/2-lean/ConantGasket/COVERAGE.md) predates this delta. All changes are in this folder. The public repository, main, integration and the earlier proof files were left intact.

| Brief item | Status in R10 |
|---|---|
| A1 · Heavy case | Open. Produce fixed natural numbers $R,r$ and positive $\rho$ with `Page.HeavyHits R r ρ Page.law`. No particular constants are assumed. |
| A2 · Calibration | Closed for all 36 entries. `Cal.good` also discharges the signal assumption. |
| A3a · Cell transform | Open. The direct route only needs `Ink.Origin`, equality of the constant coefficient and the integer pen count for every finite address. The stronger `Ink.Substitution` is sufficient. |
| A3b · Pen arrays | [Encode](Encode.lean) proves the blank case, the child identity for the actual sums, and the full address induction given `Ink.Substitution`. `Ink.positive` is unconditional. `Page.PenWitness` still depends on the one-step bridge. |
| A3c · Event and area | [Criterion](Criterion.lean) proves exact pointwise equality `Ink.B k = Page.ever (k+1)` under `Ink.Origin`. [Tiles](Tiles.lean) proves the grid-area interpretation unconditionally. This bypasses `reachesReady` for decay. The separate ready-cell assertion is not proved here. |

## Why the calibration is now a proof

[Digits](Digits.lean), [Coeffs](Coeffs.lean) and [TauSquare](TauSquare.lean) evaluate the triangular recurrences for the root, epsilon, substituted series and multiplier. In particular `Cal.tauEntry` identifies the actual scaled multiplier with a signed integer table on the square. The proposed rational numbers are independently checked by rewriting the defining equations in Lean. The generator is unnecessary for proof checking.

[Formula](Formula.lean) gives integer versions of both bands, the tensor sum and the convolution including its cross exponent. [Lift](Lift.lean) proves the cast identities and preservation of errors of norm at most $1/8$ under finite sums and integral multipliers. [Transport](Transport.lean) lifts the integer calculation to the infinite coefficient space, $c_0(\mathbb N^2,\mathbb Q_2)$. The input match is required at **all** coordinates. The tabulated vector is extended by zero off the square. R9's tail invariant justifies this extension at each step, including terms with input index six that contribute to output index five.

[Steps](Steps.lean) verifies three signed differences followed by the five digit pairs 01, 01, 11, 01, 11 with `decide +kernel`. These checks evaluate the integer formulas directly on the eight transitions. The previously supplied sparse transfer matrices are unnecessary. The initial vector and the eight transitions give the output `Residue.v8` modulo eight. [Calibrated](Calibrated.lean) proves the exact R9 proposition and invokes the established tail result.

## Why the event argument is shorter

[Cells](Cells.lean) defines a white address by `Conant.Bubble` at the grid cell obtained by iterating $(p,q)\mapsto(2p+e,2q+f)$ from the origin. The picture is `Conant.levels` of `Conant.blank` in $\mathbb Z/2^{k+1}\mathbb Z$. An infinite address belongs to $B_k$ if it has any such finite prefix. The first index $k=0$ therefore means two colours.

The following statements are independent of the analytic substitution.

1. `Ink.onlyP` holds for any commutative ring and cut $b\ge 2$. The bubble rule is equivalent to vanishing of the vertical count $P$ on the entire descendant subtree. To recover the other count $T_e$, subtract the two child equations with row digits zero and one. Their common terms cancel.
2. `Ink.whiteIff` translates this to divisibility of the integer counts by $2^{k+1}$ for every finite continuation, including the empty one. The suffix construction reaches every descendant.
3. `Ink.subtree` shows that bounding every descendant origin by $b\ge0$ is equivalent to bounding the whole transfer state by $b$. One direction uses nonexpansion. The other uses the lossless square observation `Escape.detect`.
4. `Ink.area` proves that the number of **distinct actual bubble cells** at depth $t$, divided by $4^t$, converges to $(\mathrm{law}(B_k)).\mathrm{toReal}$. The proof uses a bijection with the grid, disjoint cylinder masses, inheritance of bubbles and continuity from below. It counts the geometric area by increasing unions of dyadic cells. It does not define a separate pushforward measure on a Euclidean square.

Only item 3 uses transfer states. Under the identity

$$
  (T_u(1+\tau))_{00} = P_{\mathbb Z}(u)
  \quad\text{for every finite address }u,
$$

items 1–3 give `Ink.whiteExact` and `Ink.eventExact`. There is no loss of one power of two and no exceptional set of addresses. The pointwise result concerns the norm event, which is all the limit argument needs. The same identity and positivity give the nonzero states required by the R9 escape argument.

## What to check next

The fastest route for A3 may be to prove `Ink.Origin` alone. For a proof that also recovers the original two-array encoding, prove `Ink.Substitution` in [Encode](Encode.lean). Its right side is `Conant.St.child` from [Transfer](../2-lean/ConantGasket/ConantGasket/Transfer.lean). `Ink.stepSums` uses `Conant.st_step`. The remaining work is the intertwining identity for the scaled convolution under that one-step rule. A1 still needs the heavy-case error and arrival estimates. The two open proofs are independent.

## Verification

Lean 4.37.0, Mathlib `b19a33db3379b26e9dd8e640ee93c4f0548fca0a`, arm64 macOS. **162 distinct named roots in ten exports** passed `leanchecker-paranoid`, `lean4lean`, `nanoda_bin`, `con-leche` and `con-ron`. Most roots are intermediate results, including 90 coefficient and table proofs. See the `.ext` logs and [per-root axiom audit](axioms.txt). The audit found 161 roots using `propext`, `Classical.choice` and `Quot.sound` and one using only `propext` and `Quot.sound`. There are no extra axioms or proof placeholders in the exported closures.

The local Mathlib cache was partial. In temporary copies the umbrella import of `Rule.lean` was replaced by the required individual Mathlib imports. Extra specific imports were prefixed to `NoBubble.lean` and `Transfer.lean`. The definitions and proofs of those three upstream files were unchanged. [Replay](replay.py) records the exact import lists. All 43 original input files matched the pinned integration commit. New modules compiled with warnings treated as errors. The existing `NoBubble` module has a deprecated-name and an unused-binder warning.

Run from this directory with Python 3 and assertions enabled.

```sh
python3 -B replay.py
python3 -B replay.py --packages /absolute/path/to/.lake/packages
```

The first command checks both manifests, receipt coverage, exits and axiom lists, and regenerates the three coefficient modules byte for byte. The second also stages the pinned sibling modules, builds them in isolation, creates new exports, runs all five checkers and reprints the statements and axioms. With a complete Mathlib cache add `--full-imports` to use unmodified upstream import headers. That optional configuration was not run here. Supply the pinned Lean toolchain with `leanexport` and the five checker binaries in its bin directory. Large exports are temporary. Redirect stdout to retain fresh receipts.
