# Nine statements as printed

Statements of the paper that Lean had covered in a weaker form, in part, or not at all, now proved as they are printed. Gemini (Google's AI
Co-Scientist) listed the gaps, Claude wrote the files. Lean 4.37.0, Mathlib `b19a33db3379b26e9dd8e640ee93c4f0548fca0a`.

| File | Statement | Main theorems |
|---|---|---|
| `TransferExact` | Lemmas 2.2 and 2.3 | `Exact.sums`, `zero_order`, `leading`, `vanish`, `finite`, `finite_up` |
| `TwoLevels` | Lemma 8.1 with "two levels"; Theorem 8.2 with the residues of `z` | `Exact.lemma81`, `theorem82`, `theorem82_area`, `not_both`, `blank_caseII`, `bubble_residue` |
| `Conserved` | Theorem 8.5, all parts | `Phi.part_a`, `uniqueness`, `ready_bubble`, `phi_zero`, `phi_one`, `part_c` |
| `TauUnique` | Lemma 8.11 | `TauU.exactly_one`, `child_rule`, `J_def`, `colour`, `zero_quiet` |
| `Symbols`, `Invisible`, `Dimension` | Lemma 10.2, Theorem 10.1 | `Count.Hidden.child`, `exists_lm`, `theorem101` |
| `PageCount` | the count in Theorem 10.3 | `Count.page_count` |

**Definitions to read first.** What Lean cannot check is whether these say what the paper says.

- `Exact.cc`: the integers `c_i(j,s,f)` of Lemma 2.2, as coefficients of polynomials. `Exact.At d`: at all cells at least `d` levels inside.
- `Exact.CaseI`, `CaseII`: the two cases of Theorem 8.2 for a cell and everything inside it. "Almost every point" means that the cells at level `n`
  of neither kind cover a share that tends to 0.
- `Phi.RCell T`: a `K`-ready cell, `K = T + 1`. `tp`, `tr`: the parities. `PhiK`: the sum as printed. Colours are integers and `s.map (red n)` is the
  picture modulo `n`; `lift_doodle` says that every doodle modulo `n` arises so.
- `TauU.Star`: equation (star), in the field of fractions of the power series over `Q_2` in `x-1` and `y-1`.
- `Count.U`: the space `U_k`. The symbols `v`, `h`, `X^a Y^c P`, `X^a Y^c R` are free generators. `ev_pullL` says what a combination means in a picture.
- `Count.Seen`: the colours at a fixed position after at most `k` subdivisions, as functions of the cell of the infinite page.

**What changed in the paper.** Nothing in the statements. The uniqueness in Theorem 8.5(a) has a shorter proof without the 13 x 13 matrices.

Checks: `verify.py` builds the files, prints statements and axioms, exports all theorems with everything they use and runs five checkers. Its output
is in `receipts`. It needs the compiled modules of `ConantGasket`, `34-by-hand-to-lean` and `33-power-law` in `LEAN_PATH`. No person has checked the mathematics.
