# How fragile the outcome is: Proposition 8.22 in Lean

Eight colours, `b = 2`, blank page. No assumption, only the three standard axioms.

- **`Frag.fragile_a`**: take a random point and a second one whose binary digits each differ from the first with probability `e`. The probability `Frag.D n e` that after `n` levels exactly
  one of them is in a white cell tends, for every `e` in `[0,1]`, to `P(e)/Q(e)` with fixed polynomials and `Q` without zero in `[0,1]`. The value is 0, 391/800, 11/20 at 0, 1/2, 1, and the
  derivative at 0 is 5903/240.
- **`Frag.fragile_b`**: for each binary digit, the share of the points whose outcome changes when this digit alone is flipped has a limit. The limits add up to 5903/240; the first six are
  11/30, 13/30, 7/16, 13/30, 13/30, 11/24.

| File | What it proves |
|---|---|
| `FragChain` | two points that move through any finite chain in which almost every point settles |
| `FragRational` | the limit as a rational function of `e`, its derivative at 0, single flips |
| `FragTables`, `FragStates` | 78 classes of states and the solutions of the systems in whole numbers (written by `tables.py`), checked by the kernel; the exact values |
| `FragPage`, `FragTheorem` | the classes describe the cells of the page; the two theorems |

The proposition and the exact values are Gemini's (Google's AI Co-Scientist), which also reduced the 1,452 states to 78 classes and wrote its solutions out in whole numbers. Claude confirmed all of
that from the pen rule. The Lean files are Claude's and use a version with one row for each level instead of two half-steps. `verify.py` builds the folder and runs five checkers; the results are in
`receipts/`. The build needs `40-fate-law`. 1 January 2027. No person has checked the mathematics.
