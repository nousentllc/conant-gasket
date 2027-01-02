# Odd residues are equally likely: Proposition 8.9 in Lean

Claude wrote these files. The general argument behind them is Uriel's (`OddWalk.cellLimit` in `46-all-cuts`), and the first proof, by hand, is Gemini's.

**Theorem** (`OddGasket.oddResidues`). Let `b = 2 mod 4`. Take any number of colours `2^r`, any starting picture and any cell. For every residue `c`, the share of the cells `n` levels inside with `X²Y²P = c` converges as `n` grows. The limit for `k·c` equals the limit for `c` whenever `k` is odd.

The statement speaks about plain counts: `cellsWith b pic x y n c` is the finite set of those cells, divided by `b^n · b^n`. Nothing is assumed.

## How it goes

Uriel's theorem says: a random walk on rows has this symmetry if some block of digits resets it, and if three single digit pairs act on the reset row, modulo 8, as multiplication by 1, 3 and 7. What was missing is that the gasket's own matrices do this. It turned out simpler than in the proof by hand:

- one word of eight digit pairs, `(1,0) (1,1) (1,0) (0,1) (0,0) (1,0) (0,0) (0,0)`, settles cells for **every** `b = 2 mod 4`, `b = 2` included;
- the digit pairs `(0,0)`, `(0,1)`, `(1,0)` give the factors `1, 3, 7`, again for every such `b`.

So there is no division into `b = 2`, `b = 2 mod 8` and `b = 6 mod 8`, and no separate argument for the period.

| File | Content |
|---|---|
| `OddRows.lean` | Rows on the sums of order below `n`, pulled back along digits; the duality with the transfer `St.child`; its entries |
| `OddTables.lean` | Literal rows modulo 8 for the eight classes of `b` modulo 32, written by `tables.py` |
| `OddCheck.lean` | The finite part: the three computations, by `decide` in the kernel |
| `OddEight.lean` | Why the tables hold for every `b = 4q+2`: the binomials of `b` modulo 8 as polynomials in `q` |
| `OddGasket.lean` | All conditions of `OddWalk.cellLimit`, for `2^R` colours with `R ≥ 3` |
| `OddResidues.lean` | From the walk to plain counts, and down to every `r` |

81 theorems. Lean 4.37.0 and the five checkers accept all of them; the axioms are `propext`, `Classical.choice` and `Quot.sound`. `verify.py` repeats the run (it needs the compiled modules of `2-lean/ConantGasket` and `46-all-cuts` on `LEAN_PATH`), and `receipts` holds its output.
