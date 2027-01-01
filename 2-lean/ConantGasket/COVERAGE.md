# What is proved in Lean, and what is not

Numbers refer to `0-paper/conant_gasket_complete.pdf`. "Here" is this folder: Lean 4.37.0 with Mathlib, everything
derived from the pen rule in `Rule.lean`. "Old files" are `../Conant.lean` and `../ConantExtensions.lean` (Lean 4.15, no Mathlib).
`ConantExtensions.lean` starts from a matrix for one level; that this matrix is the pen rule is not proved there.

## Proved here in full

| Paper | Statement | Lean |
|---|---|---|
| Lemma 2.1 | one level of the rule in running sums; a bubble in terms of lines = in terms of sums | `R_step`, `P_step`, `bubble_iff_quiet` |
| Lemma 2.2 | how sums of every order pass to the finer grid, with explicit coefficients; (b) in the form that is used: `n^(2i-j)` divides the coefficient if `n` divides `b` | `S_iter_ext`, `S_iter_dig`, `st_step`, `pow_dvd_kap` |
| Lemma 2.4 | six sums suffice if `m` divides `b`; zero tally gives a bubble | `tally_step`, `persistence` |
| Theorem 3.1 | bubble if and only if the six sums are even; otherwise a line within two levels. From **any** doodle | `bubble_iff_tally`, `line_within_two` |
| Theorem 3.2 | `B1` and `B2` are never entered | `B1_bubble`, `B2_bubble` |
| Theorem 6.1 | the classification: (i), (ii), and in (iii) that bubbles exist but never cover more than `1 - b^-8`. In one line: the blank page has a bubble if and only if every prime of `m` divides `b` | `classification`, `share_le`, `bubble_iff_primes` |
| Theorem 6.2 | no bubbles if a prime of `m` does not divide `b`; coloured top edge | `no_bubble_of_prime`, `not_bubble_of_top`; integer colours: `no_bubble_int` |
| Theorem 6.8 | the forced bubble | `forced_bubble` |
| Theorem 6.9 | a fixed address is always a bubble; bubbles fill the page | `exists_universal_all`, `fill_page` |
| Theorem 7.1 | cut and paste | `cut_and_paste`, `same_inside` |
| Lemma 8.1 | `b^2 X^2Y^2P = 0` deep enough inside a bubble (the paper adds: two levels are enough) | `bubble_z` |
| Lemma 8.3 | the weights, over the integers and for the law derived from the pen rule | `Exc.Ready.child` |
| Theorem 8.4 | a blank page has bubbles for every number of colours whose primes divide `b` (`Exists.lean`, 31 December 2026) | `exists_bubble` |
| Theorem 8.7 | with eight colours the bubbles cover exactly 17/40 of the page; also the share in any cell of any doodle | `Eight.seventeen_fortieths`, `Eight.share_eight` |

## Proved here in part

| Paper | Proved | Missing |
|---|---|---|
| Lemma 2.3 | the sums of order at most `k` are closed modulo `n^k`, `n` dividing `b` (`St.Low.child`) | that higher orders depend on lower ones only: proved modulo `n`, in the cases used (`St.Low.up`, `Exc.low_wait`) |
| Theorem 4.1 | the white blocks have total area 1 (`conant_white_area`) | the dimension 1.9446 |
| Theorem 8.2 | almost every point ends in a bubble or in a cell without bubbles at any scale, for every `m` (`dichotomy`, `almost_all`); the second kind has positive area from a blank page (`never_white`) | the list of residues of `z` in (i) and (ii) is only inside the proofs (`Exc.Locked`, `bubble_z`), not in the statement |

## Only in the old files

Proposition 5.4(a), the invariance in Theorem 8.5(a), and two statements about `b = 2` and `b = 6` in Section 9.

## Lean in other folders

| Paper | Statement | Folder |
|---|---|---|
| Lemma 8.14 | the one-dimensional count (`oneDimension`) | `23-decay` |
| Theorem 11.3 | the threshold `2^(D+1)`, as counts of boxes (`Gasket.Grid.critical`, `coexistence`); not the two fractions | `11-cyclic-lean`, `12-grid-threshold` (no Mathlib) |
| Theorem 11.4 | odd weights (`Gasket.Odd`) | `13-memory-and-weights` |
| Theorem 11.5 | the order of the cuts (`Gasket.CutOrder`) | `22-cut-order` |

## Theorem 8.10: in Lean only under hypotheses

`23-decay` proves `Page.dyadicDecay`, a statement about its own transfer operators: under four hypotheses, the measure of a
family of events tends to 0. It also contains the corner lemma and the case `M <= m`, both given the finite check (F). It is **not** a Lean proof of
Theorem 8.10. Five things are open:

1. `HeavyHits`: the heavy case of Lemma 8.17.
2. `Calibration`: 36 comparisons modulo 8 of the actual signal with the finite table.
3. The substitution identities behind Lemma 8.11: that the operators are the cell rule.
4. `PenWitness`: every orbit from the blank page is given by the two integer pen arrays, with a nonzero count at the origin.
5. Event inclusion: the bubbles lie in the "ready" events, and the law on addresses is area.

`23-decay` does not import `ConantGasket`, so the final statement still has to be joined to `Bubble` in `Rule.lean`.
Both use Lean 4.37.0 and the same Mathlib commit.

## Not in Lean

- Proposition 2.5, Theorem 3.3 and the corollary to Theorem 7.1.
- Section 4 apart from the area.
- Section 5 (facets, 260 types), apart from Proposition 5.4(a) (old files) and the count of regions, Theorem 5.1,
  which others proved in Lean (Open Math Agents).
- 6.3-6.6 and 6.10; Theorem 6.7 apart from its binary recurrences (`21-unequal`).
- Theorem 8.5 apart from the invariance, 8.6, 8.8 (the other exact shares), 8.9 and 8.18.
- Section 9 apart from the two statements in the old files, and Section 10.
- Theorem 11.1 apart from six white cells (`10-open-problems/lean`), Theorem 11.2, and the two fractions of Theorem 11.3.

The companion paper lists its own support in its Table 2.

## Where Lean changed the paper

1. The converse in Theorem 3.1 holds for every doodle: all 63 nonzero tallies were checked, not only the states seen from a blank page.
2. One argument covers all primes at once in Theorem 6.9, Case 1, and sums of order at most `k` are enough modulo a `k`th power (the paper used `k+1`).
3. The last part of Theorem 8.2 had been checked for `b = 2, 6, 10`. One cell with digits 0 and 1 works for every `b = 2 mod 4`.
4. Theorem 8.7 has a second proof, by a maximum principle, and holds for every cell of every doodle.
5. Theorem 8.4 has a shorter proof: one address, `(0,1)` and then the settling word twice, works for every `b = 2 mod 4`, and the check
   modulo 4 involves only 18 sums and two cases.

No statement in the paper turned out to be wrong.
