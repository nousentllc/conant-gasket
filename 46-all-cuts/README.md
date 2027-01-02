# Theorem 8.23 (b = 6, 10, 14, ...): Uriel's review, and Steps 1 and 2 in Lean

All files here are Uriel's, of 1 and 2 January 2027, except this page and `receipts/`.

## In Lean, for every b = 4q+2 and every starting picture

| Claim | Names |
|---|---|
| exactly one series tau solves its equation | `CutEq.halfLaw`, `CutEq.uniqueHalf` |
| its sizes: (T), at most 1, and the older bound | `Cut.decays`, `Cut.unit`, `Cut.denominator` |
| for b = b' mod 2^(j+1) the scaled coefficients agree modulo 2^j | `Cut.dependence` |
| the sums of a child cell follow the formulas for P' and R'; phi' = T phi; the constant term is the colour P | `CutCells.cellSums`, `CutCells.weightedChild`, `CutCells.weightedColour` |
| T never increases size | `CutNorm.concrete` |
| the entries of the operators, (i)-(iv) of Step 2 | `CutOps.matrixJ`, `matrixS`, `jDiff`, `sDiff`, `AllCuts.*` |
| equation (L) for rows and columns, with the cut-offs | `CutLine.shellL` |

**Not in Lean: Steps 3 to 9.** So Theorem 8.23 itself is still a proof by hand with finite checks.

## Also here

- `Unequal*.lean`: Lemma 8.1 for two different cuts, from a pen rule with two cuts (`Unequal.lemma81`). One ingredient of Theorem 6.7, not the theorem.
- `Odd*.lean`: the general part of Proposition 8.9 (`OddWalk.cellLimit`). It assumes conditions on the matrices that have **not** been checked for the gasket, so 8.9 is still a proof by hand.

`THEOREM-MAP.md` says what each of the 153 theorems of the second delivery states. `README-Steps12.md` is Uriel's own description, `receipts-steps12` its record of the five checkers.
Claude rebuilt all 24 files against this repository and read the definitions. `reproduce/build_lean.py` rebuilds them too.

`Tau-proof.md` is the proof of (T). It needs no computation and replaces an argument with 56 exceptional coefficients and 64 values of b. `WITNESSES.md` checks the three rises by 3 that Gemini found.
`URIEL-README.md` is Uriel's own description; the folder `prior/` and the file `Audit46.jsonl` (110 MB) that it mentions are left out here, because the files in `prior/` are in the other folders of this repository.
`Audit46.kernels` is the record of the five checkers for the 118 theorems of the first delivery.

## The review

`REVIEW.md` is about the first printed version of the proof. What came of it:

- Step 3 said that the number of levels depends only on the state. It can also depend on the digits. Corrected in the paper. (Example: the line with number 16 and odd entries at 0, 3, 4 arrives at 12 or at 13.)
- In `3-checks/verify_all_cuts.py` the comparison for `j = 7` ran over no cases, and the comparison with the pen rule took a sample for b = 10 and left out b = 14. Both are complete now. `input/` holds the version that was reviewed.
- The parity in Step 6 has a proof for all inputs, and Step 8 has explicit constants.
