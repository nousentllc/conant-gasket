# Conant gasket · Review of the completed Co-Scientist run

31 December 2026 · Research review

**The quaternion and dihedral gaskets have the same permanent bubble fraction for the specified frames. It is approximately 7.9068632%.** All three first candidates survive indefinitely. For ordinary additive colours, extra powers of a prime preserve dimension throughout the full-bubble range. The critical Hausdorff measure can still change from finite to infinite.

This branch takes the subsequent Lean update as its base and joins Claude’s archive at 960b40c with the [earlier independent review](../8-independent-review/). The manuscripts remain unchanged. The new material below supersedes the earlier review's open-status statements for the folded polynomials and the two group examples.

## What the new results settle

| Research question | Conclusion | Evidence |
|---|---|---|
| Are the first quaternion and dihedral candidates permanent? | Yes, with the frame ordering specified in the proof. At the later L11 horizon only 89 of 1,564 quaternion candidates and 157 of 1,628 dihedral candidates survive. | [Group calculation and coordinates](groups/Group-bubbles.md) |
| What is their limiting area? | The exact common fraction is 0.0790686320197503057693… . The group is noncommutative, so crossing order matters. | [Exact fraction and derivation](groups/Exact-area.md) · [second calculation](groups/validation.txt) |
| Does the spectral radius persist up a prime-power tower? | For equal cuts it is unchanged throughout the full-bubble range. At the exceptional threshold with a positive-area exclusion the residual dimension becomes two. | [General proof](folding/Towers.md) · [finite binary check](folding/tower-results.txt) |
| What are the two missing four-colour polynomials? | They are the two-colour factors in the corresponding bases. The synthesis values 1.9473805991 and 1.9137915341 should be replaced by 1.9446249429 and 1.9114343150. | [Polynomials and proof](folding/Folding.md) · [exact replay](folding/replay.txt) |
| Can the critical Hausdorff measure change with the same dimension? | Yes. For the transitions from (2,2) to (2,4), (4,2) to (4,4), and (3,3) to (3,9), two linked components change the critical measure from finite positive to infinite. | [Component and measure argument](folding/Folding.md) |
| Does the corner argument support a quantitative decay estimate? | The projection and cancellation estimates support the absolute threshold used earlier, conditional on the upstream operator and one-dimensional arguments. The fitted asymptotic remains open. | [Corner analysis](corner.md) · [earlier certificate](../8-independent-review/Vanishing-repair.md) · [rate argument](../8-independent-review/Rates.md) |

The group calculation uses two independent probability calculations from a common transition rule. One solves stationary equations after quotienting by the differences between frames. The other solves the Poisson equations on functionals of the full central lift. A separate physical simulation verifies all 162 entries for each word through length 14 in all three frames. These are computer-assisted results with hand derivations. No new Lean theorems or independent human verification are claimed.

## Which documents answer which questions

The newly supplied TeX and the version in the supplied source ZIP agree. The manuscript explicitly stops at the 3:22 and 3:26 a.m. updates, even though the copies arrived later. The [complete paper in Git](../0-paper/conant_gasket_complete.tex) includes later work on parity, blank-page independence, trains, unequal cuts and vanishing. The [Co-Scientist synthesis](../7-co-scientist/project-files/synthesis-paper/conant_gasket_synthesis.tex) and the [final hypothesis report](../7-co-scientist/project-files/cosci/run-1-final/summary.md) have different scopes. The last report separately supports equality of dimensions in two cases and proposes checking Jordan blocks. The synthesis still reproduces the incorrect four-colour numbers from the visualization table. The [ten rounds of review](../5-red-team/review-rounds.md) already warned about those numbers. The new contribution is the proof of the factors, the tower argument and the measure result.

| Synthesis problem | Disposition after this review |
|---|---|
| 1. Decay and the constant | Claude's Theorem 8.10 addresses vanishing at base two. Retain the restricted rank correction and the analytic dependencies. The constant and other exceptional bases are unresolved. |
| 2. Deciding depth | The [earlier certificate](../8-independent-review/Depth.md) gives $D(37)=7$, refuting the triangular prediction of 8. The [two-lift identity](../8-independent-review/Two-lifts.md) gives the order of growth. The full sequence of thresholds is unknown. |
| 3. Wall symmetry and frame dependence | [Half-step stationarity](../8-independent-review/Wall-laws.md) explains the three equal probabilities and the split at sixteen colours. |
| 4. Folding and Fourier duality | [Folding](folding/Folding.md) completes the two missing cases. The [explicit Fourier map](../8-independent-review/Fourier.md) has a kernel. The single primitive character sector mixes with its conjugate modulo four. |
| 5. Non-abelian and rectangular rules | Both named order-eight groups are resolved under ordered right multiplication. [Unequal cuts](../8-independent-review/Unequal-cuts.md) classifies full area. Positivity at higher exceptional powers and the separate $S_3$ case remain open. |
| 6. Higher dimensions | The specific cyclic models and the proposed complementary cochain model require separate definitions. The universal threshold and the three-dimensional share have not been proved here. |
| 7. Formalization and priority | The synthesis describes an older uncompiled Lean draft. The [new Lean project](../2-lean/ConantGasket/) now contains the classification theorem. See the scope below. No priority claim is made against Conant and Terlep. |

Two items in Claude’s open list use different numbering. See [Geometry.md](../8-independent-review/Geometry.md) for the ordered edge-gap law and ordinary symmetric interiors with concentric crops. Maximal and colour-complement patches are separate questions. The visualization report already discusses the exceptional ranks 4, 6, 8. The [rank note](../8-independent-review/Ranks.md) supplies its own proof and sharp observation widths.

## Source coverage

* The [live project](https://labs.google.com/science/workbench/projects/c75209b3-3f91-4192-8048-c9c1cb63832a) listed ten threads. The earlier archive contains 16 Markdown exports across nine threads. All 16 local export hashes match the current Git manifest. The later LaTeX thread and its 7:12 a.m. outcome were visible directly. The three older classification, facet-review and literature threads were covered by their archived exports after the native browser timed out while loading them. This review does not assume that every unexported message was recovered.
* The 4:34 a.m. visualization conclusion was checked against a fresh export. Its report matched the existing copy byte for byte. The [6:56 a.m. Hypothesis Testing update](https://labs.google.com/science/workbench/projects/c75209b3-3f91-4192-8048-c9c1cb63832a/threads/a6514dff-b77c-479b-bd5f-e63f92e32d92) supplied a [second proof report](sources/open_problems_part2_all_k_proofs.md) and a [verification program](sources/verify_all_k_theorems.py) missing from the earlier snapshot. They are preserved as received. The [fresh run](sources/replay_cosci.txt) passed. This verifies its executed checks. All-exponent reasoning still requires the proof. Its displayed spectral approximations use numerical eigensolvers.
* The [completed generation run](https://labs.google.com/science/workbench/projects/c75209b3-3f91-4192-8048-c9c1cb63832a/threads/5ed8d99e-af32-44fb-b4c3-c1bc66314155) ended at 7:22 a.m. The [indexed idea records](Ideas.md) include 18 high-potential entries, one non-viable entry and 23 abandoned ones. Their arguments overlap. They were screened as research leads, with the group and spectral proposals checked in detail. The abandoned proposal b387935a is an important source for the ordered-product model. Tournament scores do not establish correctness.
* The [Claude conversation](https://claude.ai/chat/6767eb18-ede1-3ad3-b41d-e23afe64f01a) and the earlier source package were reviewed in the first pass. This pass used the current Git manuscript, review history and completed run for changes. The new calculations are separate from those earlier records. No new external agent run, publication or main-branch update was made.

## Formal coverage at f4068e8

The [new project](../2-lean/ConantGasket/) pins Lean 4.37.0 and Mathlib at b19a33db3379b26e9dd8e640ee93c4f0548fca0a. The local compiler reported Lean 4.37.0 (8ace68f13a4e75a6379035dc8cb6366221ca8c1d). All 18 added project files matched the repository manifest. A source scan of the 13 Lean files found no occurrences of the words `sorry`, `admit`, `native_decide`, `unsafe` or `axiom`. That is a source inspection. The [audit file](../2-lean/ConantGasket/Audit.lean) requests 25 named dependency reports, and the upstream README reports standard axioms. No fresh kernel or axiom replay is claimed here.

In [Classification.lean](../2-lean/ConantGasket/ConantGasket/Classification.lean), `Conant.classification` starts with $b\ge2$ and $m\ne0$. A prime divisor of the colour count missing from the base excludes bubbles at every level. When every such prime divides the base, convergence of the blank-page white share to one is equivalent to avoiding the exceptional case. The separate declarations `fill_page`, `never_white`, `share_le` and `bubble_z` support the full-area and exclusion arguments. The final classification statement does not prove that the exceptional share is positive, compute any exact non-abelian fraction, establish the dimension results here, or prove the decay rate. Keep these distinctions when revising the synthesis.

## Reproduction

Run from this directory with assertions enabled, using Python 3.10 or later. The group calculations use only the standard library. The other checks require NumPy, SciPy and SymPy. The original Co-Scientist code is kept separate from the new checks.

```sh
python3 groups/verify_groups.py
python3 groups/exact_groups.py
python3 groups/validate_lift.py
python3 folding/verify_folding.py
python3 folding/verify_towers.py
python3 sources/verify_all_k_theorems.py
```

The highest priority for integration is the correction to the spectral table. Cite the hypothesis run for the group-lift idea and spectral prediction, and include the actual proof dependencies. The strongest next mathematical test is the decay rate at base two. The equality of two group areas does not imply the conjectured dyadic decay law.
