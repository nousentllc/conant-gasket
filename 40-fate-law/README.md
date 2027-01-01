# What a white block decides: Theorem 9.1 and Corollary 9.2 in Lean

`b = 2`. Inside a block left white with `2^j` colours, every small enough cell already decides what happens there with `2^(j+1)` and `2^(j+2)` colours.
Everything below starts from the pen rule, has no assumption and uses only the three standard axioms.

| Theorem | What it says |
|---|---|
| `Fate.fate` | Theorem 9.1 for every doodle and every `j >= 1`, with an explicit depth: `1` level for `j <= 2`, `3 + (j-2)^2` levels for `j >= 3` |
| `Fate.fate_one` | for `j = 1` the first kind does not occur |
| `Fate.not_both_kinds`, `Fate.AllWhite.mono` | the kinds exclude each other |
| `Fate.fate_blank` | on the blank page the bubble itself has one of the three kinds, for `j = 1` and `j = 2` |
| `Fate.even_kind`, `Fate.odd_kind` | Corollary 9.2: the parity of `X²Y²P + XY²P + X²YP` decides the kind of a white cell of Conant's gasket |
| `Fate.block_same`, `Fate.side_white` | all cells of a white block have the same kind; the sides between them are not drawn |
| `Fate.areas` | the two kinds cover `17/40` and `23/40` of the page |
| `Fate.crossed_both` | a cell that is not white contains both kinds, each in proportion at least `1/4` |
| `Fate.B1_odd` | `B₁` and `B₂` are of the second kind |

**The idea.** With `c = X²Y²P + XY²P + X²YP + 2 XYP + 3 XYR + 3 XY²R`, the value of `c` at the four parts of a cell is `c, -c, -c, c`, and `z = X²Y²P` at the last part
is `c`, modulo `2^j`. So the power of 2 in `c` never changes, and Lemma 8.1 and Theorem 8.2 turn it into the three kinds.

| File | What it proves |
|---|---|
| `FateRules` | the sums at the four parts of a cell, the relations inside a bubble in any ring of colours, the law for `c` (written by `rules.py`) |
| `FateSums` | three levels inside a bubble four times every sum of order at most 2 is zero; then the same up to order `j` |
| `FateLaw` | Theorem 9.1 for every doodle |
| `FateTree`, `FateTables`, `FateMoves` | lists of the vectors of sums that occur on the blank page (written by `tables.py`) |
| `FatePage` | the lists are closed; the last claim of Theorem 9.1 (3,486 vectors modulo 4, 41 modulo 2) |
| `FateBlocks` | neighbours (325 kinds side by side, 268 one above the other) and blocks |
| `FateAreas` | the areas and the cells that are not white (726 vectors) |

The Python programs (numpy, scipy) only search; nothing in them is trusted. `verify.py` builds the folder, exports all its theorems and runs five checkers; the
results are in `receipts/`. The build needs `36-exact-statements/TwoLevels.lean` and the base project in `2-lean`.

Written by Claude on 1 January 2027. The law is joint earlier work of Claude and Gemini (Google's AI Co-Scientist); the earlier proof, with a limit taken by computer, is replaced by
this one. Gemini had written out a certificate of 1,152 identities for that proof. Claude confirmed all of them with its own program, but they are not needed here.
Not in Lean: the least depths (1, 1, 1, 2, 2, 2, 3, ...), including `D(37) = 7`. No person has checked the mathematics.
