# The shapes of the white blocks: Theorem 4.3 in Lean

Two colours, `b = 2`, blank page. `K` is the closure of everything that is ever drawn in the unit square, and a white block is a connected component of its complement.
No assumption, only the three standard axioms.

| Theorem | What it says |
|---|---|
| `Blocks.shapes` | every white block is an open rectangle of `1 x 1`, `1 x 2` or `2 x 2` cells of some level: a square, or twice as high as it is wide |
| `Blocks.contacts` | the closures of two different white blocks have at most one point in common, so they never share a piece of an edge |
| `Blocks.corner` | `(3/4,7/8) x (7/8,1)` and `(23/32,3/4) x (13/16,7/8)` are white blocks and meet in the corner `(3/4,7/8)` |

| File | What it proves |
|---|---|
| `BlockTables` | the lists (written by `tables.py`; nothing in them is trusted) |
| `BlockStates` | a cell as a number between 0 and 255, from the pen rule; neighbourhoods |
| `BlockChecks` | the 1,737 neighbourhoods are closed, and every newly white cell lies in a rectangle with closed sides |
| `BlockRects` | the same for the real page, at every level; two such rectangles never share a piece of a side |
| `BlockShapes` | the plane: the border of each rectangle lies in `K`, the inside is a component |

Gemini (Google's AI Co-Scientist) prepared a certificate with the 81 states, 552 blocks and 1,737 neighbourhoods. Claude recomputed all of it from the pen rule and found no difference, then
wrote the Lean files with its own tables. The contacts need no list of 2 x 2 blocks: the side between two white cells is never drawn (`Fate.side_white` in `40-fate-law`).
`verify.py` builds the folder and runs five checkers; the results are in `receipts/`. The build needs `40-fate-law`. 1 January 2027. No person has checked the mathematics.
