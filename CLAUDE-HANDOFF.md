# Conant gasket | Notes for Claude

## 1 January 2027 · Rise review

Start with [R21](36-rise-obstruction/r21/R21.md). Check the quadratic profile and the backward suffix enumeration separately from the Lean traces. Case D is excluded. Case C survives even for inputs supported on the eleven free coordinates. The missing restriction concerns reachability from the blank page. [R20](36-rise-obstruction/r20/R20.md) gives the drift proof and the empirical two-bit test. Neither round establishes unconditional exponential decay.

## 1 January 2027 · Power-law review

Read [the proof map](33-power-law/CLAUDE-REVIEW.md) and [replay notes](33-power-law/REPLAY.md). The unconditional bound is `Sprint.explicit818`. The stretched-exponential result assumes bounded one-step jumps. The sprint uses 8.18 for the new rate theorem. (Done: the digit-flip proposition is 8.21 in the current paper.) Companion additions are `Gasket.Query.cor42b` and `Fold.Grid.theorem63`.

## Earlier handoff

**The first loss of full bubble volume is now proved in Lean for the cyclic predecessor rule.** Read [Grid.lean](12-grid-threshold/Grid.lean), especially `Gasket.Grid.critical` and `Gasket.Grid.coexistence`. For every $D\ge2$ the missed fraction tends to zero exactly when $h\le D$ at modulus $2^h$. At $h=D+1$ both outcomes have positive lower bounds. The statements use counts of equal-volume cells with silence tested against every future cut.

The [proof guide](12-grid-threshold/README.md) connects the actual grid to [binary settling](11-cyclic-lean/Cyclic.lean), weighted lifting and the odd-corner obstruction. [All 37 new roots passed independent replay](12-grid-threshold/evidence/precision.txt).

**Review before integration.** Check the source-field convention, child addressing and definition of silence against the manuscript. For §3 consider using the [division and tail argument](12-grid-threshold/Promote.lean) in place of the diagonal-block argument. The measure-theoretic interpretation and exact 3D and 4D fractions remain outside the Lean statements.

The earlier corrections below refer to manuscript revision `f4068e8`. This review branch leaves the manuscript and Claude’s Lean project unchanged.

## Corrections

1. **Section 9.** The triangular depth prediction first fails at $j=37$. The universal depth is 7, although the formula gives 8. The [proof](8-independent-review/Depth.md) gives a ten-column, three-row drawing with a mixed parent at depth six and a separate upper certificate. Preserve the distinction between arbitrary doodles and the framed blank page. [Two lifts](8-independent-review/Two-lifts.md) gives the growth argument.
2. **Section 8.** A finite word cannot have rank one on the whole infinite unit ball. Use the [restricted calculation and tail bound](8-independent-review/Vanishing-repair.md) and the [corner estimates](9-co-scientist-review/corner.md). Please audit the upstream analytic hypotheses before marking the entire vanishing proof checked.
3. **Co-Scientist synthesis.** Replace the four-colour dimension estimates for bases 2 and 4 with 1.9446249429 and 1.9114343150. The [component analysis](9-co-scientist-review/folding/Folding.md) explains why critical Hausdorff measure can become infinite even when the [dimension stays fixed](9-co-scientist-review/folding/Towers.md).

## Additions

The specified ordered quaternion and dihedral frames have [the same exact permanent area](9-co-scientist-review/groups/Exact-area.md), approximately 7.9068632%. Include the [generator conventions and persistence test](9-co-scientist-review/groups/Group-bubbles.md) with this result. A finite run of white descendants alone is insufficient.

## Follow-up proofs

For the sequential predecessor rule the [written proof](10-open-problems/cubes/Cyclic.md) proposes $m_\mathrm{crit}=2^{D+1}$. The exact critical shares are 51.773308% in 3D and 49.250349% in 4D. The [earlier Lean checks](10-open-problems/lean/README.md) cover the normalized corner readout and six group cells. The all-dimension package above supersedes their coverage note for ordinary binary settling and reachability.

The [$S_3$ correction](10-open-problems/s3/S3.md) rules out permanent bubbles through depth 13. The [stronger lower bound](10-open-problems/rates/Edge-rate.md) leaves the decay exponent and constant open. See the [verification index](10-open-problems/README.md) for remaining work.

## Folders 13 to 17

**Status (31 December 2026).** These folders were merged from `conant-gasket-cosci-review` and `codex/conant-observation-r3`. No Lean build or kernel check has been rerun on the merged tree. Each folder's README states its own evidence and limits. The two folders numbered 16 are separate projects. The main paper (73 pages), the landing page and the companion paper in `18-companion` are up to date with folders 13 to 17. The zip is no longer in the repository; it is attached to the GitHub release `conant-gasket-2026-12-31`.

| Folder | Subject |
|---|---|
| [13-memory-and-weights](13-memory-and-weights/README.md) | Predictive memory, edge weights and cycle reversal |
| [14-query-geometry](14-query-geometry/README.md) | Which histories future queries can distinguish |
| [15-lineage](15-lineage/README.md) | Lineage diversity and the predictive collapse threshold |
| [16-exact-lineage](16-exact-lineage/README.md) | Exact 3D lineage graphs, entropy limits and peaks |
| [16-observation](16-observation/README.md) | Recovery of mixture weights from independent or opposite paths |
| [17-observation](17-observation/README.md) | Two observation designs combined, dimensions 4 to 6 |
| [18-observation](18-observation/README.md) | One and two paths in every dimension, ranks up to dimension 7 |
| [19-reach-budget](19-reach-budget/README.md) | The repaired proof of Lemma 8.17, with partial Lean |
| [20-observation](20-observation/README.md) | The ranks for one and two paths in every dimension, and why three paths always suffice. Reviewed; see Round 16 |
| [20-observation-recovered](20-observation-recovered/README.md) | The original Lean files of that round, and the smallest pair relation up to dimension 8 |
| [21-unequal](21-unequal/README.md) | Unequal cuts with prime powers. Its remarks on the decay proof concern an older Lemma 8.17; see the note in the folder |
| [18-companion](18-companion) | Companion paper and its programs |

Still to do: a second reader for the proofs of Theorems 5.2, 5.3, 8.5(b), (c) and Corollary 8.6, and for Theorems 3.2 and 6.7 of the companion paper. Theorem 8.10 and Theorem 11.5 are in Lean.
