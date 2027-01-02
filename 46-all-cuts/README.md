# Theorem 8.23 (b = 6, 10, 14, ...): Uriel's review, and most of Steps 1 and 2 in Lean

All files here are Uriel's, of 1 and 2 January 2027, except this page and `receipts/`.

## In Lean, for every b = 4q+2

| Claim | Names |
|---|---|
| exactly one series tau solves its equation | `CutEq.halfLaw`, `CutEq.uniqueHalf` |
| (T): the scaled coefficient at (i,j) is divisible by 2^((i-3)+ + (j-3)+); tau has size at most 1 | `Cut.decays`, `Cut.boundT`, `Cut.unit` |
| phi = P + tau R obeys phi' = T phi, and its constant term is P | `CutShift.child`, `CutShift.colour` |
| the entries of the operators, with (i)-(iv) of Step 2 | `CutOps.matrixJ`, `CutOps.matrixS`, `CutOps.jDiff`, `CutOps.sDiff`, `AllCuts.*` in `Entries` |

Not in Lean: that the operators T have size at most 1, the bound on the denominators with pq/2, how tau depends on b, the derivation of the formulas for R' and P' from the pen rule for general b, and Steps 3 to 9. So Theorem 8.23 itself is still a proof by hand with finite checks.

`Tau-proof.md` is the proof of (T). It needs no computation and replaces an argument with 56 exceptional coefficients and 64 values of b. `WITNESSES.md` checks the three rises by 3 that Gemini found.
`URIEL-README.md` is Uriel's own description; the folder `prior/` and the file `Audit46.jsonl` (110 MB) that it mentions are left out here, because the files in `prior/` are in the other folders of this repository.
`Audit46.kernels` is the record of the five checkers for 118 theorems. Claude rebuilt all nine files against this repository; `reproduce/build_lean.py` does the same.

## The review

`REVIEW.md` is about the first printed version of the proof. What came of it:

- Step 3 said that the number of levels depends only on the state. It can also depend on the digits. Corrected in the paper. (Example: the line with number 16 and odd entries at 0, 3, 4 arrives at 12 or at 13.)
- In `3-checks/verify_all_cuts.py` the comparison for `j = 7` ran over no cases, and the comparison with the pen rule took a sample for b = 10 and left out b = 14. Both are complete now. `input/` holds the version that was reviewed.
- The parity in Step 6 has a proof for all inputs, and Step 8 has explicit constants.
