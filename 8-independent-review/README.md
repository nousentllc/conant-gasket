# Independent review of the Conant gasket

31 December 2026 · Research addendum · Based on 5f7fa4d

**The proposed triangular formula first fails at $j=37$.** Its prediction is 8. The exact depth for arbitrary doodles is 7. The explicit counterexample uses only ten columns and three rows. The result refutes the proposed formula in open question 2 and leaves the existence theorem intact.

**The first manuscript correction to make is in Lemma 8.16.** The rank-one wording fails on the full series space. The proof needs a restriction to particular images. [Vanishing-repair.md](Vanishing-repair.md) gives the counterexample to the unrestricted reading and an exact replacement certificate with a rigorous truncation bound.

## What can go into the existing paper

| Manuscript location | Result | Status and limits |
|---|---|---|
| §9 and question 2 | [Exact depth through 70](Depth.md), including both inequalities at 37 | Direct computer-assisted proof using raw sums and Theorem 8.2. No use of the new vanishing theorem. The lower witness concerns arbitrary starting drawings. |
| §§8–9 | [A two-lift rule](Two-lifts.md) gives $D(j)=\Theta(\sqrt j)$ and a 50–50 area split whenever the second lift in a bubble is mixed | General argument by scaled series with a finite binary reset. Gives a cell-specific depth formula. The complete sequence of worst-case transition exponents remains open. |
| §8, Lemma 8.16 | [Restriction and exact tail certificate](Vanishing-repair.md) | The rank-one check now covers the actual fixed vectors, including the four prefixes. Lemma 8.17 is a separate dependency. |
| Question 1 | [Bounds on bubble area](Rates.md) for halving | The lower bound uses Theorem 8.2 and a finite suffix count. The polynomial upper bound is conditional on specified analytic estimates in Claude's new argument. Neither recovers the fitted asymptotic. |
| §4 and question 5 | [Ordered gaps along both edges](Geometry.md) | All levels by substitution. The script compares with the drawing through level 15. |
| §5 and question 3 | [All positive rational aspect ratios](Geometry.md) | Ordinary interior symmetry with nested crops. Four exact nontrivial symmetry groups. Maximality and colour-complement requirements would change the question. |
| §6 and question 4 | [Full-measure test for unequal cuts at prime powers](Unequal-cuts.md) | General proof with finite words. Strictly intermediate at the first exceptional failure. Existence at all higher failed powers and their combinations remains unresolved. |
| §8, stationary law | [Half-step explanation and the one-edge split](Wall-laws.md) | Exact balance checks, coupling and integer bounds. Distinguishes observations already found by Co-Scientist from the added derivations. |
| Synthesis question 4 | [Explicit Fourier map](Fourier.md) and its 14-dimensional kernel | Exact embedding on 19 dimensions. The two primitive character sectors mix modulo four. The folded polynomials are separate. |
| End of §10 | [The exceptional dimensions are 4, 6 and 8](Ranks.md) | Proof for all relevant primes and bases. Includes sharp witnessing square sizes on the blank page. |

## Evidence and attribution

This review compared the supplied complete and synthesis TeX files, the available [Claude research conversation](https://claude.ai/chat/6767eb18-ede1-3ad3-b41d-e23afe64f01a), the archived [Co-Scientist material](../7-co-scientist/), the [review record](../5-red-team/review-rounds.md) through round 10, and the [current complete paper](../0-paper/conant_gasket_complete.tex). Sixteen Markdown exports across nine Co-Scientist threads were indexed and the passages bearing on these claims examined. The original local package passed 282 manifest checks. Its earlier snapshot predates round 10. The complete paper at the parent commit controls numbering and claims here. The synthesis and earlier notes are evidence of the development of the ideas. Repeated versions of one argument are one line of evidence.

Claude's new Theorem 8.10 supplies the claim of vanishing for $b=2$. Co-Scientist and Claude had already developed the pen matrices, conservation, fate, continued fraction, symmetry maps and computational observations. The addendum targets what the current text still lists as open or empirical and what needed a more precise proof. The geometry note links the original McIlroy report. No priority claim is made against unpublished work of Conant, Terlep or anyone else.

Scope is the accessible archive and version above. No new external Co-Scientist session was launched. Unsaved work and unexported threads were outside the review. These are AI-assisted mathematical arguments and finite computations, without new Lean coverage or independent human certification. In particular this is not a full verification of the entire manuscript, its facet enumeration or the infinite-dimensional analysis. Existing manuscripts, proofs, manifests and source archives are untouched.

## Reproduction

Use a current Node.js runtime with BigInt. No packages, network access or generated inputs are needed. These self-contained JavaScript checks were run in a V8 environment. [check-output.txt](check-output.txt) records the results. The programs test the indicated finite steps. The all-level and all-prime implications rely on the proofs in the notes.

```sh
node depth.js
node reset.js
node vanishing.js
node suffix.js
node geometry.js
node cuts.js
node ranks.js
node walls.js
node fourier.js
```

For explicit lower witnesses run `node depth.js --witness`. Each pair in the sparse state is an index and a decimal residue. The index is $10000t+100i+l$ for $X^iY^lP$ when $t=0$ and $X^iY^lR$ when $t=1$. The program checks the endpoints of each interval. Monotonicity covers the intermediate exponents.

## Reconciling the two lists of open questions

The two TeX files number different problems. In the synthesis, problem 1 predates Claude's round 10. Problem 2 has the counterexample and asymptotic depth bound above. The complete paper already records the all-level blank-page $D_{\rm blank}(2)=0$ finite orbit calculation. Problem 3 is addressed by half-step stationarity and the signed imbalance calculation. Problem 4 has the explicit intertwiner above, with the two folded polynomials still outstanding. For problem 5 the answer here covers the full-area test for rectangular additive rules. No conclusion is drawn about the noncommutative examples. The general-dimensional threshold and three-dimensional share in problem 6 and the formalization and priority tasks in problem 7 are not closed by this review.

The synthesis also conflates the two physical edges when it assigns the observed alternating gap law to A330569. The complete paper already flags the difference. The orientation and gap proof in [Geometry.md](Geometry.md) keep the two statements separate. Empirical dimension tables in the synthesis should be reconciled against the warnings at the end of the [package README](../README.md) before reusing them.

## Priorities for the next independent reader

1. Try to break the absolute line estimates and the handling of intersecting rows and columns in Lemma 8.17. Verify that the claimed uniform constants survive the exceptional two-dimensional subspaces. The upper rate depends on this.
2. Check the two-lift identities and the arbitrary-doodle convention against §9. A proof of the true transition exponents would need the integral restrictions on the tails of the scaled series.
3. For unequal cuts, prove or refute positivity at every higher exceptional power. The first failed power only certifies a persistent family of exclusions.
4. Preserve the paper's attribution and negative findings. The archived record does not settle literature priority or the outstanding Lean tasks.
