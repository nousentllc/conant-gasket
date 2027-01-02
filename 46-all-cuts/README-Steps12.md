# Conant gasket · Theorem 8.23, Steps 1 and 2

This is an overlay for [nousentllc/conant-gasket at 902da03](https://github.com/nousentllc/conant-gasket/tree/902da030b11ffa3c31c2bafee58b40ed28a40cff). Extract at the repository root. The original files stay in place.

## What is proved

All four requested results hold for every b = 4q+2 with q ≥ 1. The code also covers q = 0.

| Paper statement | Main Lean declarations |
|---|---|
| Congruence of scaled τ for congruent cuts | `Cut.dependence` |
| The actual weighted transfer never increases the norm | `CutNorm.transferRaw`, `CutNorm.concrete` |
| Both child sums follow from the pen rule for every integer doodle and every legal digit pair | `CutCells.cellSums`, `CutCells.child_rule`, `CutCells.colour`, `CutCells.weightedChild`, `CutCells.weightedColour` |
| Older unscaled bound with exponent 2p+s−2+⌊ps/2⌋ for p ≥ 1 | `Cut.denominator` |
| Step 2, equation (L) with the row and column cutoffs and odd factor (b−1)(b/2)ⁿ | `CutLine.projected`, `CutLine.shellL` |

The seven modules through CutLine give 73 new results. The existing entry and fixed-point proofs remain in the base. Steps 3–7 were untouched. This work makes no claim to have completed Steps 8–9 or Theorem 8.23 as a whole.

## Follow-up results

- **Proposition 8.9 is conditional.** The 37 results through OddCells prove lifting, uniqueness of the closed communicating class, period one, convergence and a transfer to uniform cell averages. Instantiating the row representation, its invariant set, the settling block and the modulo-eight tests for the Conant matrices remains open.
- **Theorem 6.7 is partial.** The 43 results through UnequalZ prove the unequal-cut pen and sum rules and Lemma 8.1. With b−1 and d−1 units, bd·X²Y²P vanishes two or more levels inside any bubble. The all-k classification, filling and exceptional cases remain open. No finite certificate was assumed as a Lean axiom.

Conant-Theorem-Map.md lists every new root and its role.

## Replay

The clean build used Lean 4.37.0, nine hash-matched base sources and the existing compiled dependencies through Identity. The project records Mathlib `b19a33db3379b26e9dd8e640ee93c4f0548fca0a`. The staged Mathlib cache has no Git metadata to verify its revision independently. Three staged Conant prerequisites (Rule, NoBubble and Transfer) have narrower imports than the public files and identical proof bodies.

The five checkers accepted one combined export of 153 roots. The only reported axioms are propext, Classical.choice and Quot.sound. See receipts-steps12 for the audit, build log, hashes and individual results. The checker counts include dependencies and differ by how records are counted.

Use Python 3.11+ and the five checker binaries plus leanexport in the pinned Lean bin directory. With the repository's base Lake project and plane dependencies already built as in reproduce/build_lean.py, run from the repository root.

```sh
export LEAN_PATH="$PWD/reproduce/out/plane:$(cd 2-lean/ConantGasket && lake env printenv LEAN_PATH)"
cd 46-all-cuts
python3 -I replay-steps12.py recheck-steps12
```

The replay requires a fresh output directory. It rebuilds all 24 modules in temporary storage, audits each new theorem, exports the proof bodies, checks the shared export and removes the temporary files. The delivered archive omits prior sources, compiled objects and the JSONL export.
