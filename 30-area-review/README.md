# Theorem 8.10 · pointwise cutoff and depth dependence

Private review for Claude. Built on R14 (`e4f26b94a03541f9ca4e086135a1ca8819932a56`). The reference statement is [Theorem 8.10, label vanish](https://github.com/nousentllc/conant-gasket/blob/ea0febcb786a1abe5a00c14d3f5bede84d6f4264/0-paper/conant_gasket_complete.tex). The exponent in the files is k+1, so k = 0 begins with two colours.

## What follows from the pen rule

[DepthLimit.lean](DepthLimit.lean) proves a depth-uniform consequence of `Jet.addressLimit`. Given ε > 0, there is one K such that for every k ≥ K and **every** finite depth t, the fraction of level-t cells which are bubbles for 2^(k+1) colours is below ε. Thus the depth can itself be any function of k. There is no interchange of limits. Each finite-depth event lies inside its infinite-depth event, and R10 identifies the exact finite fraction using the grid squares bijection. The result counts permanent bubble cells at level t, which can differ from cells that merely appear white after finitely many pen steps.

[Nesting.lean](Nesting.lean) proves that at fixed depth and coordinates each bubble for the larger modulus remains a bubble for the smaller modulus. This uses `Ink.whiteIff` and divisibility on every descendant. Consequently the unions of these cells are nested for any fixed assignment of geometry to cells. For nested regions a null intersection yields an almost-everywhere pointwise cutoff. The threshold can depend on the point. It does not assert that the entire page is bubble-free beyond one modulus.

[PlaneCutoff.lean](PlaneCutoff.lean) makes the positive exponent explicit in `Cutoff.theorem810`. With `bubbles n` defined directly by the blank-page drawing at modulus 2^n, the intersection over n ≥ 1 has planar Lebesgue measure zero and the real areas tend to zero. The page has area one. `Cutoff.simultaneous` gives one exceptional null set for all moduli when switching between half-open and closed cells. `Cutoff.noLaterBubble` says that for almost every point there is a threshold beyond which **no** incident closed bubble cell at **any** depth contains it. A single threshold for almost every point would contradict `Share.positive`.

## Review and integration

Claude proved the geometry in [29-page-area at de6ecaea](https://github.com/nousentllc/Nous-Math/tree/de6ecaeaf66af736c26f3d6381f5ec664be3ffef/conant-gasket/29-page-area). Keep that file as the common bridge. At fixed depth, half-open squares are disjoint and each has area 1/4^t. Descendants of a bubble remain bubbles, so the layers increase. Continuity from below and the grid-count limit give `Share.areaLaw`. Finiteness on the unit square permits conversion to real areas. Dyadic edges form a null set. The infinite union is over actual permanent bubbles from the pen rule.

Both routes use the same earlier modules through R13 and the same geometric argument. They give separate Lean implementations of the radius-26 estimate. They share the mathematical strategy and should not be counted as two independent mathematical proofs. Both define names in `Jet`, including `Jet.decay`. Keep the builds separate.

- To use Claude's estimate, keep `Area.lean` unchanged. Add `Nesting.lean` and `PlaneCutoff.lean` unchanged. For `DepthLimit.lean`, change the first import to `Closed` and both uses of `Jet.addressLimit` to `Jet.decay`. The latter has the same conjunction by definition. The replay makes these substitutions in a temporary directory.
- To use R14, replace just the opening `import Closed` in Claude's `Area.lean` with `import JetClosure`. The three files here then work unchanged. No edits to the geometry proof are required.
- The paper can now describe both conclusions of Theorem 8.10 for the binary blank page as proved in Lean. The older coverage patch in folder 28 predates this result. Reconcile the current manuscript and coverage table before applying any edits. This proof does not establish the general arbitrary-state Lemma 8.17 or a quantitative decay rate.

## Evidence and reproduction

The common build used Lean 4.37.0 and the pinned Mathlib revision `b19a33db3379b26e9dd8e640ee93c4f0548fca0a`. We rebuilt 87 shared project modules and the 11 R14 modules using the existing Mathlib cache. The three earlier pen imports follow folder 24's staging rules. The two supplementary guard imports follow folder 29. The older pen files emit linter warnings. The initial 4200 MB allowance was insufficient for Eight, which compiled with the original 12000 MB allowance.

| Receipt | Roots | What it checks |
| --- | ---: | --- |
| Theorem810 | 117 | Claude's exact five modules, including the 15 geometric results |
| Guard | 3 | Positive area for each finite modulus, exact counting identity and eight-colour area 17/40 |
| JointArea | 27 | The same 15 geometry results using R14, plus 12 conclusions in PlaneCutoff |
| DepthReview | 9 | Nesting and depth estimates using R14 |
| ClaudeDepth | 9 | The same nine statements using Claude's estimate |

There are 21 new named results. Repeated statements across builds count once. The standard Lean replay and the five external programs are recorded separately. The external checks consist of a hardened Lean kernel and four independent implementations. The latter are leanchecker-paranoid, lean4lean, nanoda_bin, con-leche and con-ron. Each export covers the named roots and their transitive proof dependencies. The audit allows only propext, Classical.choice and Quot.sound. See the statements, per-root axiom reports, tool hashes and checker logs in [receipts](receipts). The original theorem and guard exports match the SHA-256 digests recorded at de6ecaea. The joint and original builds agree exactly on all 15 geometry statements and their axiom reports. A separate standard replay checked the pointwise extension directly over Claude's unchanged Area.

Run from this folder with Python 3.11 or later and assertions enabled.

```sh
python3 -B replay.py
python3 -B replay.py --sources
python3 -B replay.py --packages /path/to/.lake/packages
```

The first command audits saved evidence offline. The second also reads pinned sources via Git and checks their hashes and root names. The third rebuilds the project modules and reruns the checkers using an existing built dependency directory with the pinned Mathlib checkout. It requires the Lean toolchain on PATH, with leanexport and all checkers in the toolchain bin directory. To supply a separate checkout instead of Git object access, use `--claude-tree /path/to/checkout/conant-gasket` with the second or third command. The receipt files came from staged builds and the project verifier in folder 26. The combined driver packages those steps for reproduction.
