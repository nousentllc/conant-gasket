# Theorem 8.23 (b = 6, 10, 14, ...): Uriel's review and the first Lean file

`REVIEW.md`, `Entries.lean`, `independent.py` and the logs are Uriel's, unchanged, of 1 January 2027. The review is of the first printed version of the proof. What came of it:

- Step 3 said that the number of levels depends only on the state. It can also depend on the digits. Corrected in the paper. (Example: the line with number 16 and odd entries at 0, 3, 4 arrives at 12 or at 13.)
- In `3-checks/verify_all_cuts.py` the comparison for `j = 7` ran over no cases, and the comparison with the pen rule took a sample for b = 10 and left out b = 14. Both are complete now. `input/` holds the version that was reviewed.
- The parity in Step 6 has a proof for all inputs, and Step 8 has explicit constants.

`Entries.lean` proves (i), (ii) and (iii) of Step 2 for every b = 4q+2, as statements about coefficients; the link to the power series of the paper is not in Lean yet. Claude ran the five checkers on it
(`receipts/`): all accept it, with the three standard axioms. Everything else in Theorem 8.23 is by hand with finite checks.
