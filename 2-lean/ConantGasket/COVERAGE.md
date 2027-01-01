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

## Statements first proved by hand, in Lean since 1 January 2027

Folder `34-by-hand-to-lean` (written by Claude, following a plan by Gemini). Everything starts from `Rule.lean`, except the two rows
that say otherwise.

| Paper | Statement | Lean |
|---|---|---|
| Proposition 5.4(b) | the interiors of two cells are mirror images (or half turns) for ever if and only if the tallies correspond; also 5.4(a) for tallies of pictures, without uniqueness | `Conant.Mirror.same_iff`, `sig_kid` |
| Corollary 5.5 | the five colour-symmetric trains, in the drawing itself and for every scale | `Conant.Trains.trains` |
| Corollary 6.3 | a line within `q + 1` levels; sharp for every `q`, every `b` and every ring of colours | `Conant.Waiting.line_within`, `sharp` |
| Corollary 6.4 | the colour is the numerator of the continued fraction | `Conant.Waiting.continued_fraction` |
| Corollary 7.2 | blanking a pattern, with the frame untouched; the two strokes | `Conant.Blanking.blanking`, `blanking_frame`, `two_strokes` |
| Corollary 8.6 | a cell that is a bubble for `2^k` colours and contains none for `2^(k+1)`, `k >= 2`; both shares have limits and the second is smaller | `Conant.Doubling.exists_strict`, `area_strict` |
| Theorem 10.3, without the count `k^2+k+2` | `v`, `h` and all running sums are independent on the infinite page; the `b`-kernel is infinite | `Blank.independent`, `Blank.not_automatic` |
| Theorem 11.2, and the "same points" half of Theorem 11.1 | the white points agree up to Lebesgue measure 0. The rule for labels in a group is defined in the file: ordered products along a ray | `Conant.Twins.twins`, `twins_central`, `quaternion_dihedral` |
| Companion, Theorem 3.2 | if no axis hears itself, no cell is ever silent. The wired rule is defined in the file; `WiringBridge.same_cut` says that for the ring it is the cut used for Theorem 11.5 | `WiringLock.wiring_lock` |

Folder `33-power-law` (Uriel; rebuilt by Claude). `Share.region (K-1)` is the region for `2^K` colours.

| Paper | Statement | Lean |
|---|---|---|
| Theorem 8.18 | the area for `2^K` colours is at most `2 K^-d` with `d = 137/10^44`, for every `K >= 1` | `Sprint.explicit818`; by the stopping time of the printed proof: `Sprint.stopArea` |
| Lemma 8.19 | the half-step rule, its uniqueness, the denominators | `Sprint.lemma819`, `Sprint.uniqueHalf`, `R18.rawTau` |
| Corollary 8.20 | `C exp(-a sqrt K)`, if no step raises `v` by more than `J` | `Sprint.paper820`, hypothesis `Sprint.Jump J` |
| After 8.20 | exponential decay, if no step raises `v` by more than 1 | `unitExponential` in `R18Rate.lean`, hypothesis `UnitJump` |

Folder `35-power-law-second-proof` (Claude): the local facts again, by another route (`Local.localData`), and `3 K^-d` with `d = 7.5e-42` (`Printed.power818`).

The companion gained `Gasket.Query.cor42b` (the real rank in Corollary 4.2(b), `14-query-geometry/RealRank.lean`) and `Fold.Grid.theorem63` (the step from the full
set of bits to the two-word model, `18-observation/GridBridge.lean`), both by Uriel.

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
| The corner lemma and the case `M <= m` after it | in `Corner.lean`, `Soft.lean`; the finite check (F) is `Cal.calibration` | `23-decay`, `24-origin` |

Two guards on the definition of the region: its area is positive for every `k` (`Share.positive`), and it is exactly 17/40 for eight colours
(`Share.eightColours`), a value with a separate proof in `Eight.lean`.

The estimate for `M > m` has two Lean versions, one by Uriel (`28-jet-estimate`) and one by Claude (`29-page-area`). Both follow the same proof
by hand, so they are not two independent arguments. Each uses the namespace `Jet`, so they cannot be imported together.

All of it uses Lean 4.37.0 and the same Mathlib commit. Each folder's theorems passed the five checkers with everything they use. Not in Lean: any
rate that comes near the observed one.

## Not in Lean

- Proposition 2.5 and Theorem 3.3.
- Section 4 apart from the area.
- Section 5 (facets, 260 types), apart from Proposition 5.4, Corollary 5.5 and the count of regions, Theorem 5.1,
  which others proved in Lean (Open Math Agents).
- 6.5, 6.6 and 6.10; Theorem 6.7 apart from its binary recurrences (`21-unequal`).
- Theorem 8.5 apart from the invariance, 8.8 (the other exact shares), 8.9 and 8.21. Corollary 8.20 only under its assumption.
- Section 9 apart from the two statements in the old files.
- Theorem 10.1, Lemma 10.2 and the count in Theorem 10.3.
- The value of the area in Theorem 11.1 (six white cells are in `10-open-problems/lean`), and the two fractions of Theorem 11.3.

The companion paper lists its own support in its Table 2.

## Where Lean changed the paper

1. The converse in Theorem 3.1 holds for every doodle: all 63 nonzero tallies were checked, not only the states seen from a blank page.
2. One argument covers all primes at once in Theorem 6.9, Case 1, and sums of order at most `k` are enough modulo a `k`th power (the paper used `k+1`).
3. The last part of Theorem 8.2 had been checked for `b = 2, 6, 10`. One cell with digits 0 and 1 works for every `b = 2 mod 4`.
4. Theorem 8.7 has a second proof, by a maximum principle, and holds for every cell of every doodle.
5. Theorem 8.4 has a shorter proof: one address, `(0,1)` and then the settling word twice, works for every `b = 2 mod 4`, and the check
   modulo 4 involves only 18 sums and two cases.

6. Corollary 6.3, sharpness: the step from one level to the next needs the sums `X^a Y^i P` and `X^a Y^i R` with all `a`, not only
   `Y^i P` and `Y^i T_e`. The paper had used the latter; its proof is corrected.

No statement in the paper turned out to be wrong.
