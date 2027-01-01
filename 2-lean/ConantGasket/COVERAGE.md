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

## Theorem 8.10: in Lean since 1 January 2027

`Cutoff.theorem810` in `30-area-review` is the theorem as printed: for the blank page with `b = 2`, the region covered by bubbles for
`2^n` colours has an area that tends to 0, and the intersection over all `n >= 1` has area 0. Bubbles are `Bubble` from `Rule.lean`, area is
Lebesgue measure on the plane, and there are no further hypotheses. `Share.vanish` in `29-page-area` is the same for `2^(k+1)` colours.

| Paper | Lean | Folder |
|---|---|---|
| Theorem 8.10 | `Cutoff.theorem810`, `Share.vanish` | `30-area-review`, `29-page-area` |
| Proposition 8.13, for every nonzero state | `States.proposition813` | `31-escape` |
| Lemma 8.16 | `States.lemma816` | `31-escape` |
| Lemma 8.11, in part: the child rule and the integer counts | `Formal.intertwine`, `Formal.counts` | `27-identity` |
| Lemma 8.17, for every nonzero state, with `R = 26`, `r = 70`, `c_0 = 4^-66` | `Rescue.lemma817` | `32-unrestricted` |
| An explicit but extremely weak rate (Section 8.5) | `Ladder.geometric`, `Ladder.towerIndex` | `32-unrestricted` |
| Power-law draft, Thm 8.18, binary blank page | `Sprint.explicit818`, `Sprint.stopArea` | `33-power-law` |
| Half-step and coefficient bound, Lemma 8.19 | `Sprint.lemma819`, `Sprint.uniqueHalf`, `R18.rawTau` | `33-power-law` |
| Corollary 8.20 under bounded jumps | `Sprint.paper820` | `33-power-law` |
| The corner lemma and the case `M <= m` after it | in `Corner.lean`, `Soft.lean`; the finite check (F) is `Cal.calibration` | `23-decay`, `24-origin` |

Two guards on the definition of the region: its area is positive for every `k` (`Share.positive`), and it is exactly 17/40 for eight colours
(`Share.eightColours`), a value with a separate proof in `Eight.lean`.

The estimate for `M > m` has two Lean versions, one by Uriel (`28-jet-estimate`) and one by Claude (`29-page-area`). Both follow the same proof
by hand, so they are not two independent arguments. Each uses the namespace `Jet`, so they cannot be imported together.

All of it uses Lean 4.37.0 and the same Mathlib commit. Each folder's theorems passed the five checkers with everything they use. Not in Lean: any
rate that comes near the observed one.

## Not in Lean

- Proposition 2.5, Theorem 3.3 and the corollary to Theorem 7.1.
- Section 4 apart from the area.
- Section 5 (facets, 260 types), apart from Proposition 5.4(a) (old files) and the count of regions, Theorem 5.1,
  which others proved in Lean (Open Math Agents).
- 6.3-6.6 and 6.10; Theorem 6.7 apart from its binary recurrences (`21-unequal`).
- Theorem 8.5 apart from the invariance, 8.6, 8.8 (the other exact shares), 8.9 and the earlier digit-flip Proposition 8.18.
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
