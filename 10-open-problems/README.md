# Conant gasket · Open questions after the Co-Scientist review

31 December 2026 · Research notes for the manuscript team

The cyclic binary cube first loses full bubble volume at $2^{D+1}$ colours. The proof uses the sequential predecessor rule, in which each new sheet uses the immediately preceding field. At the threshold the exact permanent fraction is **51.773308% in dimension three** and **49.250349% in dimension four**. This is the first argument to check before incorporating the results into the manuscript.

| Question | Finding | Evidence and limits |
|---|---|---|
| General cyclic threshold | A finite sequence of cuts eliminates the lower moments. At the critical precision the remaining parity distinguishes a region containing no bubble from one that fills almost everywhere. Both are reachable from the frame. | [Proof, §§1–4](cubes/Cyclic.md). The all-dimension argument is a written proof awaiting human review. Lean proves its two-sweep readout lemma. |
| Exact volume | The earlier 3D decimal agrees with the exact fraction. The 4D calculation finds 3,584 recurrent states among 3,742 reachable rows. | [Exact fractions and method](cubes/Cyclic.md) · [integer balance](cubes/balance.txt) · [independent bounds](cubes/interval.txt). The 4D fraction is below one half. No monotonicity claim follows. |
| $S_3$ | The reported L11 zero is inconsistent with both direct products and a separate affine implementation. All L11 candidates revive, and exhaustive testing excludes permanent cells through depth 13 for every generating frame. | [Analysis](s3/S3.md) · [scan](s3/counts16.txt). Whether any generating frame has a permanent bubble remains open. |
| Binary decay | For $r=k-2\ge3$, the blank-page share exceeds $0.86717\,4^{-r}/(1+8\,4^{-r})$. This improves the previous asymptotic lower coefficient by a factor greater than 3.46. | [Proof](rates/Edge-rate.md) · [integer check](rates/rate.log). The lower bound still decays faster than the proposed equivalent. Neither the true exponent nor the limiting constant is determined. |
| Formal coverage | The new proofs certify six permanent cells of the ordered central recurrence and the all-dimension two-sweep readout. The existing project was rebuilt at its pinned revisions and checked separately. | [Declarations, scope and replay](lean/README.md). The derivation of the central recurrence, the general threshold and the exact volumes remain outside the formalization. |

## Where to continue

1. Review the all-dimension reachability and filtration proofs against the original sheet convention. Formalize the passage from the grid to the normalized transfer. This is the gap between the written argument and the present corner theorem.
2. For $S_3$, control the translation contributed by earlier cells. Three explicit examples refute the proposed shortcut of dropping exterior signs. At depth 14 the 21, 18 and 31 three-refinement candidates are concrete stress tests.
3. For the decay problem, seek contributions away from the two boundary strips. Improving only their coefficient leaves the gap in the exponent.

The [handoff](../CLAUDE-HANDOFF.md) links the earlier proofs and corrections. Reproduction details accompany each result. [SHA256SUMS.txt](SHA256SUMS.txt) covers this directory except the checksum file itself. No claim of external publication priority is made.
