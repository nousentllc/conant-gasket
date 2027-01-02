# Conant gasket package

By Justin Candler. Prepared with three AI systems, 31 December 2026: Claude, Gemini (in Google's AI Co-Scientist) and OpenAI's ChatGPT through Uriel, a research harness developed through the author's human–AI collaboration. Gemini and Uriel both red-teamed the work; Uriel built on Gemini's findings and extended them.

At G4G16 (February 2026) Jim Conant showed a fractal drawn by weaving rays across a square, and asked for a convincing proof that its large empty blocks ("bubbles") survive for ever. This package holds a proof, a set of extensions, the checks, and the source material.

**Start with the [live page](https://nousentllc.github.io/conant-gasket/)** (`index.html` here): a live drawing, the results in plain words, and links to everything. To download everything, use GitHub's Code button and choose Download ZIP. Folder names and commit numbers in older notes refer to the private working repository.

**Weakest points:** attack these first. Theorem 8.10 (the share tends to 0) is now in Lean, so for it the place to look is whether the Lean definitions say what the paper says: `2-lean/ConantGasket/ConantGasket/Rule.lean`, `29-page-area/Area.lean` and the statement in `30-area-review/PlaneCutoff.lean`. Its proof by hand is the longest here and has been repaired three times. Theorem 11.3 (cubes in every dimension): the threshold is in Lean, but the proof written into the paper is new and has had no second reader. Theorem 6.7 (unequal cuts, prime powers): by hand, with its recurrences in Lean. Theorem 8.23 (the share tends to 0 for b = 6, 10, 14, ...): new, in Lean; look at the statements in `47-escape-all-cuts/WidePage.lean`. Theorem 9.1 for j >= 3 (a white block decides its own future). All AI review rounds are summarized in `5-red-team/review-rounds.md`. `5-red-team/brief.md` is self-contained and can be pasted into any tool; it predates the second round.

**New: the main theorems are now proved in Lean**, from the pen rule on: persistence, white area 1, the classification for every b and m, the exceptional family, 17/40, and cut and paste. See `2-lean/ConantGasket/COVERAGE.md` for exactly what is covered and what is not. **Since 1 January 2027 that includes Theorem 8.10**, the longest proof, from the pen rule to area on the page (folders 19 to 32, mostly Uriel's). Theorem 11.5 (the order of the cuts) is in Lean too, from the cube rule, in `22-cut-order`. So are, since the same day, the power of k (Theorem 8.18, `33-power-law`) and nine statements that had only been proved by hand (`34-by-hand-to-lean`). Nine more were completed later that day, exactly as printed (`36-exact-statements`): Lemmas 2.2, 2.3, 8.1, 8.11 and 10.2 and Theorems 8.2, 8.5, 10.1 and 10.3. **Of the 64 numbered statements of the paper 48 are in Lean and 3 more in part.**

## Read this

**`0-paper/conant_gasket_complete.pdf` is the whole story in one document**: all results in one notation, with proofs, a mark on every statement that says what it rests on (Lean, by hand or computed), and a visual appendix. The 22 plates by Google's AI Co-Scientist are in `0-paper/conant_gasket_supplement.pdf`. The five notes below are the earlier write-ups it was made from. They are frozen. Where a note and the paper differ, the paper is right: in particular the proof of Theorem 2 in the facets note contains a false sentence that the paper corrects.

**`18-companion/conant_gasket_memory.pdf`** is a second, shorter paper: what single cells remember, when their records become alike, and what sampled paths reveal. It draws on folders 13 to 17 and makes no claim about biology.

1. `1-notes/conant_bubbles.pdf`: the answer to Conant's question.
2. `1-notes/conant_odd.pdf`: more colours, arbitrary starting pictures, cut and paste.
3. `1-notes/conant_classification.pdf`: which rules have bubbles at all.
4. `1-notes/conant_facets.pdf`: a short note on the original gasket; answers two open questions in McIlroy's report (shapes and families) and gives a short proof of a third (counting), which others proved first.

5. `1-notes/conant_fate.pdf`: what each white block of the original gasket decides about the pictures with more colours. Start with its figure.

## What is claimed, and how well it is supported

b = parts each gap is cut into. m = number of pen colours. Conant's gasket is b = m = 2.

| Claim | Where | Support |
|---|---|---|
| A cell whose six parities are even is never crossed again; two squares of side 1/8 pass | bubbles, Thm 3-4 | **Lean**, from any starting picture and in both directions; proof by hand |
| Same pen, gaps cut in thirds: every cell is crossed at the next level | odd, Thm 5 | Proof by hand; Lean |
| Exact size of the two big blocks at each stage; bubbles have total area 1; dimension 1.9446; every bubble is a square or an upright 1x2 | bubbles, Thm 5-7 | Finite computer checks; **Lean** for the area |
| Barker's 2019 recurrence for the number of regions (OEIS A328078) holds at every stage | facets, Thm 1 | **Not ours.** Proved in Lean by Open Math Agents, 9 and 12 December 2026. We have a short independent proof with the same 81-state machine |
| In every member of the family the lines cut the page into rectangles; T + 2X = 2F - 2 | paper, Prop 2.5 | By hand; Co-Scientist and Claude; ten rules drawn |
| McIlroy's symmetric patches and trains come from three linear maps; four new colour-symmetric trains | paper, Prop 5.4, Cor 5.5 | Co-Scientist's. **Lean**, for the drawing itself and every scale (`34-by-hand-to-lean`) |
| McIlroy's list of facet shapes is incomplete (4x3, 6x5, 10x9, ... and some thin ones are missing); the corrected list is complete; every facet with both sides at least 3 starts an infinite family | paper, Thm 5.2 and 5.3; [45-facets](45-facets/README.md) | **Lean** (Claude), from the pen rule, by a new and shorter proof: [`Facets.shapes`, `Facets.families`, `Facets.endless`](45-facets/FacetTheorems.lean). Direct surveys of all 213,148,903 facets of stage G15 (Claude) and all 820,441,299 of G16 (Co-Scientist) agree. The older note in `1-notes` has the first proof, with 260 types, which had gaps |
| When m divides b, some bubbles are forced whatever was drawn first | odd, Thm 2-3 | **Lean**; proof by hand |
| Any pattern can be made permanently blank by changing lines within one cell of it | odd, Thm 7 | **Lean**; proof by hand, 600 random tests |
| If some prime of m does not divide b, a blank page never makes a bubble | classification, Thm 2 | **Lean**; proof by hand; one hostile AI review found it correct |
| In that setting, if that prime does not divide b-1 either, a cell in row q under a coloured top edge is crossed within q+1 levels, and no better bound holds | classification, Cor 3 | **Lean** (`34-by-hand-to-lean`); proof by hand, corrected in the paper (Corollary 6.3); exhaustive for small q |
| If every prime of m divides b, bubbles fill the page, except when 8 divides m and b = 2 mod 4 | classification, Thm 5 | **Lean**; proof by hand plus finite checks |
| In the exceptional case the double sum z = X^2Y^2P decides: with 2^k the power of 2 in m, bubbles are where z is eventually divisible by 2^(k-2). From a blank page they never fill the page, and they always occur | classification, Lemma 6 and Thm 7 | **Lean** for Lemma 6, for the dichotomy (bubble or never a bubble, at almost every point), for never filling the page and for "they always occur". By hand plus finite checks. The AI referee found both statements correct, proved b = 2 itself, and named four gaps in our outline of the theorem, now filled. Random tests for m = 8, 16, 32 |
| A blank page has bubbles for every m whose primes divide b | paper, Thm 8.4 | **Lean**, by a shorter version of Co-Scientist's proof; explicit bubbles up to 2^12 colours |
| Once a cell is ready, one conserved parity Phi_K tells whether it fills when the number of colours doubles to 2^K | paper, Thm 8.5 | **Lean**, all parts, from the pen rule (`36-exact-statements`). The invariance is Co-Scientist's, that it decides the fate Claude's; also by hand, and computed for K up to 16 |
| b=2, m=8: bubbles cover exactly 17/40 of the page | classification, Thm 8 | **Lean**, by a new proof that gives the share in any cell of any picture. Exact computation on a 54-state walk; two other computations agree, one of them by Co-Scientist |
| b=2: the share covered by bubbles with 2^k colours tends to 0 as k grows | paper, Thm 8.10 | **Lean**, by Uriel's route without compactness (`Cutoff.theorem810` in `30-area-review`, `Share.vanish` in `29-page-area`). Proposition 8.13 and Lemma 8.16 are in Lean for every state (`31-escape`), and so is Lemma 8.17 (`32-unrestricted`). Also a proof by hand plus one finite check, with Lemmas 8.16 and 8.17 repaired by Uriel. `3-checks/verify_corner.py`, `verify_vanishing.py` and `verify_fixed_space.py` check the finite steps |
| b=2: that share is at most C k^-δ, with a tiny δ | paper, Thm 8.18 | **Lean**, with C = 2 and δ = 1.37e-42: Uriel's [`Sprint.explicit818`](33-power-law/R19Explicit.lean), rebuilt by Claude; a second proof of the local part is in `35-power-law-second-proof`. Also a proof by hand, refereed by Gemini. If v never rises by more than a fixed J in one level, the share falls at least like exp(-a sqrt k) (Cor 8.20, **Lean**), and for J = 1 exponentially. `3-checks/verify_power_law.py` checks the finite steps |
| b=2, blank page: v never rises by more than 1 in one level, so that share falls **exponentially** in k (with a tiny rate) | paper, Thm 8.21; [38-unit-jump](38-unit-jump/README.md) | **Lean**, with no assumption: [`UnitStep.unitJump` and `UnitStep.printed`](38-unit-jump/UnitJump.lean) (Claude), from Uriel's proof and certificate; the step from the first half to the second is Uriel's `R18.unitExponential`. Also by hand with finite checks |
| b = 6, 10, 14, ...: the share covered by bubbles with 2^k colours tends to 0 too, and is at most 2 k^-δ with a tiny δ that depends on b. From any state at least the share b^-51 of all addresses keeps an eighth of the size | paper, Thm 8.23 | **Lean**, from the pen rule on: [`Wide.size823`, `Wide.power823`, `Wide.exponential823`](47-escape-all-cuts/WidePage.lean) (Claude), on Uriel's [46-all-cuts](46-all-cuts/README.md). The theorem and the first proof, by hand, are Gemini's; Claude closed two gaps, Uriel refereed it ([REVIEW](46-all-cuts/REVIEW.md)). Finite checks of the first version: `3-checks/verify_all_cuts.py` |
| For b = 2 mod 4, residues of z with the same power of 2 are equally likely, modulo every power of 2 | classification, Prop 9; paper, Prop 8.9; [44-odd-residues](44-odd-residues/README.md) | **Lean**, for every such b and every doodle: the general part by Uriel, the matrices by Claude. The first proof, by hand, is Co-Scientist's |
| For b=2, a block left blank with 2^j colours already fixes what happens there with 2^(j+1) and 2^(j+2) colours. So each white block of Conant's own gasket is, with 8 colours, all blank (17/40 of the page) or never blank (23/40), and the gasket is the common boundary of the two | paper, Thm 9.1 and Cor 9.2; [40-fate-law](40-fate-law/README.md) | **Lean**, for every starting picture and every j, with an explicit depth: [`Fate.fate`](40-fate-law/FateLaw.lean), `Fate.fate_blank`, `Fate.block_same`, `Fate.areas` (Claude), by a new and shorter proof. That the gasket is the common boundary follows by hand. Co-Scientist found and proved j = 1 on the blank page |
| A random point waits 1097/38 = 28.87 levels on average before it is in a white block; nine classes of cell suffice | fate, Thm 3 | Co-Scientist's; recomputed exactly |
| Every white block is an open square or an upright 1x2 rectangle; two of them never share a piece of an edge, but some touch at corners, so the gasket is not a Sierpinski carpet | paper, Thm 4.3; [41-white-blocks](41-white-blocks/README.md) | **Lean** (Claude), for the components of the complement of the gasket in the plane: [`Blocks.shapes`, `Blocks.contacts`, `Blocks.corner`](41-white-blocks/BlockShapes.lean). That it is no carpet follows by hand. The contacts were first seen by Co-Scientist, which also prepared the lists of states |
| When a prime p does not divide b(b-1), k subdivisions give k^2+k+2 independent colour functions mod p | paper, Thm 10.1 | Pattern found by Co-Scientist. **Lean** (`36-exact-statements`), and a proof by hand (a continued fraction of power series); exact algebra in 12 cases. Co-Scientist's 60 functions, measured on drawings, agree in every coefficient. On the blank page the count is exact too, so no finite automaton reading base-b digits computes the picture: paper, Thm 10.3, **Co-Scientist's proof**, and **Lean** (`34-by-hand-to-lean`, the count in `36-exact-statements`) |
| Shares: b=2 with m=16, 32: 0.213879, 0.106913. m=8 with b=6, 10, 14: 0.516445, 0.519686, 0.520610 | classification, sec. 4; paper, Prop 8.8 | Numerical, by us and by Co-Scientist separately. Now also **exact fractions** for (2,16), (6,8), (10,8), (14,8), with denominators of 206, 51, 56 and 73 digits, confirmed modulo a new prime |
| Unequal cuts: if a prime of m does not divide b1(b1-1), or does not divide b2(b2-1), a blank page has no bubbles | paper, Prop 6.5 | Half of it is Co-Scientist's theorem. Proof by hand; tested directly from the pen rule |
| Unequal cuts, a prime number l of colours: bubbles fill the page if both cuts are 0 or 1 modulo l and not both 1; otherwise a blank page has none | paper, Thm 6.6 | Co-Scientist's; proof by hand, small check for l = 2 |
| Unequal cuts, prime powers: exactly when bubbles fill the page; ten exact shares in between, such as 3/10 for cuts (4,5) with eight colours | paper, Thm 6.7, with a full proof; `21-unequal` | Uriel's proof, rewritten and rechecked step by step by Claude, with the binary recurrences in **Lean**; shares by Gemini, recomputed by Claude |
| Groups whose labels satisfy h^4 = v^4 = 1 with a central commutator of order 2 all have the same white area, and up to area 0 the same white points | paper, Thm 11.2 | **Lean** (`34-by-hand-to-lean`), from the rule for labels in a group to area on the page. Explained by Gemini; short proof by hand by Claude |
| Labels in a group: the quaternion gasket and the dihedral gasket of order 8 have different drawings but the same white area, 0.0790686320..., an exact fraction, and up to area 0 the same white points | paper, Thm 11.1; `9-co-scientist-review/groups` | Uriel: exact finite computation. Claude, from drawings only: 0 of 400,000 random points differ, share 0.07896 +- 0.00043. **Lean** for six early white cells, and for the same points up to area 0 (`34-by-hand-to-lean`); the value of the area is computed |
| In dimension D white boxes first fail to fill the cube at 2^(D+1) colours; 294619023251/569055820288 = 51.7733% for D=3, 49.2503% for D=4 | paper, Thm 11.3; `10-open-problems/cubes`, `11-cyclic-lean`, `12-grid-threshold` | **Lean** (Uriel; rebuilt by Claude) for the threshold 2^(D+1), as counts of boxes; the paper now gives the proof by hand too. Passage to volumes by hand. The two fractions: exact computations, not in Lean |
| In dimension D >= 3 any fixed order of the cuts other than the natural one leaves no white box, for every even number of colours. In space the orders 123 and 132 in turn fill the cube for every power of two. In the plane, taking turns is the rule with b = 4 | paper, Thm 11.5; `22-cut-order` | Found by Co-Scientist. **Lean**, all three parts, five checkers; proof by hand by Claude; all orders for D = 3, 4 and three for D = 5 enumerated. Passage from counts of boxes to volumes by hand |
| Odd weights on the sheets do not change the threshold or, at 2^(D+1) colours, the white points | paper, Thm 11.4; `13-memory-and-weights` | **Lean** (Uriel; rebuilt by Claude), as counts of boxes |
| b=2, m=8: on average 5903/240 = 24.6 binary digits of a point reverse its fate when flipped alone; for two points whose digits differ with chance ε, the chance of different fates is a rational function of ε | paper, Prop 8.22; [42-fragility](42-fragility/README.md) | Co-Scientist's discovery and exact computation. **Lean** (Claude): [`Frag.fragile_a`, `Frag.fragile_b`](42-fragility/FragTheorem.lean) |
| Order of the gaps along the bottom and right edges, all levels | paper, Section 4; `8-independent-review` | Uriel: proof by induction. Claude checked it to level 18 |
| The triangular formula for the depth in the fate law holds up to j=36 and **fails at j=37** | paper, Section 9; `8-independent-review/Depth.md` | Uriel; Claude confirmed D(37)=7 with a separate program |

No person has reviewed any of this.

## Reproduce it

    cd 3-checks
    python3 check_against_conant.py      # needs numpy; a few seconds
    python3 verify_bubbles.py            # standard library only; a second or so
    python3 verify_odd.py                # needs numpy; about half a minute
    python3 verify_facets.py             # needs numpy; about two minutes
    python3 verify_classification.py     # needs numpy; about two minutes
    python3 verify_shares.py             # needs numpy; about a minute and a half (--m32 adds a minute and 2 GB)
    python3 verify_attacks.py            # needs numpy; a few seconds. Tests of the facet proof, 17/40, Theorem 7 and Prop 9
    python3 verify_fate.py               # needs numpy, scipy, sympy; about twenty seconds
    python3 verify_independent.py        # needs numpy, scipy; two seconds. The k^2+k+2 theorem and its series
    python3 compare_rectangle.py         # the same against Co-Scientist's data; a second or so
    python3 verify_unequal.py            # needs numpy; a second
    python3 exact_shares.py              # needs numpy, scipy; five seconds (--m16 adds two minutes)
    python3 verify_wave2.py              # needs numpy, scipy; about fifteen seconds. Everything from the second round
    python3 verify_unequal_fill.py       # needs numpy, scipy, sympy; a few seconds
    python3 verify_unequal_proof.py      # needs numpy; a few seconds. Every finite step in the proof of Theorem 6.7
    python3 verify_exist_short.py        # needs numpy; under two minutes. The short proof of Theorem 8.4, and Corollary 8.6
    python3 verify_limit_share.py        # the same; two seconds
    python3 verify_referee.py            # needs numpy; about fifteen seconds. The last read-through
    python3 verify_power_law.py          # standard library only; a few seconds. Theorem 8.18
    python3 verify_vanishing.py          # standard library only; about fifteen seconds. Theorem 8.10
    python3 verify_reach.py              # standard library only; under a minute. Lemma 8.17, Steps 1 to 3
    python3 verify_reach_flow.py         # the same; a few seconds. Many large lines at once
    python3 verify_corner.py             # needs numpy; a few seconds. The finite check behind the corner lemma, Section 8
    python3 verify_all_cuts.py           # standard library only; about fifteen seconds. Theorem 8.23, every finite step
    python3 verify_review.py             # needs numpy; the headline claims of Uriel
    python3 verify_groups_independent.py # needs numpy; the quaternion and dihedral gaskets, from drawings only
    python3 verify_fragile.py            # needs numpy; a few seconds. Proposition 8.22
    python3 verify_orders.py             # standard library only; a second or so. Theorem 11.5
    python3 make_order_plates.py .       # needs matplotlib; about five minutes. The figures for both
    python3 make_extra_plates.py .       # needs matplotlib; about five minutes, seconds once plate_twins_map.csv is there. The twins and the name
    python3 make_plates.py               # needs matplotlib; under two minutes. Draws the new plates
    cc -O3 -march=native -o survey survey_g15.c && ./survey 15   # all facets of G15
    python3 compare_lean_matrix.py path/to/lean   # the matrix in ConantExtensions.lean against our rule; a minute
    cd ../2-lean && lean Conant.lean     # Lean 4.15.0, no Mathlib; a few seconds
    lean ConantExtensions.lean           # about a minute
    cd ConantGasket && lake exe cache get && lake build   # Lean 4.37.0 with Mathlib: 8 GB to fetch, then two minutes

**In two commands:** `python3 reproduce/build_lean.py` and `python3 reproduce/run_checks.py` (see [reproduce](reproduce/README.md)).

Expected output is in `3-checks/expected-output/`. `Conant.lean` should print only the axioms `propext` and `Quot.sound`. `ConantExtensions.lean` also uses `Classical.choice`. It starts from the one-level rule as a definition; the link from there to the pen rule is not proved in that file. `ConantGasket` starts from the pen rule and proves everything it uses.

`check_against_conant.py` is the link to the real object. It ports Conant's own 2019 program and compares every segment with our model for stages 2 to 20. It also matches Sigrist's published region counts through stage 26.

## Credit and earlier work

- **The gasket** is Jim Conant's. Neil Sloane named it and opened OEIS A328078.
- **Recurrences for the drawn segments** are Doug McIlroy's (2020, and his 2023 report). Our six parities extend them. His report also sketches how one large facet produces the next, and lists open questions. The facets note answers two (shapes, families); two more (counting, binary digits) were settled by Open Math Agents. Why symmetric patches arise and form trains is explained in the paper, Section 5.3.
- **Other labels are Art Terlep's idea.** After G4G16 Conant posted that Terlep had recognized the gasket as one case of an infinite family given by other label sets and composition laws, with pictures for several label groups. We have seen only a search excerpt of that LinkedIn post. Terlep's [G4G16 slides](https://artterlep.com/g4g16.html) (pages 2 to 4) ask about "lines of i" and show the picture. It is our rule with b = 2 and m = 4: all 131,072 segments at 256 x 256 cells agree (`3-checks/compare_terlep_slide.py`). The slides contain no theorem about the gasket. **We have not reviewed any unreleased work, by them or by anyone else, and claim no priority for the results on colours and groups.**
- **Region counts and the 81-state machine:** the GitHub project Open Math Agents (`lefttosolve2/open-math-agents`) proved Barker's conjectured formula in Lean: OEIS A328079, merged 9 December 2026, proof by `bufoproover`; and A328078, submitted 12 December, credited to `JamesSlash`. Discussion in issue 293822. Their machine and ours are identical, state for state. Their files are in `4-sources/open-math-agents`. The corner-counting idea is also in notes by `Eppie` (`Eppie/oeis-proofs`, July 2026). We found nothing there about shapes, families, bubbles or colours.
- The search for earlier work on the colour results was not exhaustive.

## Mistakes made on the way

- The formula for the depth in the fate law fitted all 16 values we had and is false at j = 37.
- The proof of Lemma 8.16 claimed four solutions of its fixed-point equation. There are three. The program never tested the equation that fails, although the matrix it printed showed it. Found by Gemini.
- The proof of Lemma 8.16 said an address has rank one modulo 2^14. True on the vectors that matter, false on the whole space, and the paper did not say why the high coefficients could be ignored. Repaired with a bound from Uriel.
- One second-round brief misquoted the fate corollary; Co-Scientist refuted the misquotation, not the corollary.
- Co-Scientist's atlas picture gives dimensions 1.9474 and 1.9138 for (2,4) and (4,4). They are 1.9446 and 1.9114.
They are listed because the same traps are easy to fall into again.

- (The facet list is now proved in Lean in another way, `45-facets`.) The first proof of the facet list had a real gap: the record of a facet's type dropped its length when only one side had been shortened. A 10x17 facet and a 10x33 one would have looked alike, though their children differ. Co-Scientist and we found this independently. The repaired search still gives 260 types and the same list.
- A test of the fate law seemed to refute it. The test was wrong: white blocks need not line up with the grid of their own size, and four runs had started outside their block.
- We first claimed the region count as ours. Others had proved it weeks earlier.

- The first model of the rule stopped each ray at the first line it met. It is kept in `6-history`, marked WRONG.
- An early table said that all bubbles shrink to nothing. Its code had rows and columns swapped. The table in `6-history` is the corrected one.
- The first red-team brief said that random pictures left no cell uncrossed for more than 3 levels. True of the tests, but misleading: there is no such bound (Cor 3).
- A one-sentence version of Theorem 7 sent to the AI referee left out sums of order 3 and up, and was false for m >= 16. The note's proof handles them, and now quotes the referee's example.
- We expected bubbles to fill the page whenever every prime of m divides b. The case b=2, m=8 refuted that.
- The routine that builds the state space for m = 4, 8, 9 once skipped some rows. It was repaired and everything that used it was rerun.

## Later work (folders 13 to 32)

**Status (1 January 2027).** These folders were merged from `conant-gasket-cosci-review` and `codex/conant-observation-r3`. The merged tree was not rebuilt as a whole. Folder by folder, Claude has rebuilt the Lean in 11 to 15, the twelve modules of `19-reach-budget`, the three of `20-observation`, `22-cut-order`, and `23-decay` with what it imports (`24-replay`). On 1 January 2027 it also rebuilt every module that the proof of Theorem 8.10 uses in folders 19 to 28, in an empty directory, and the Lean files of `30-area-review`. For 16 to 18 and `25-grid` it read the statements and stored logs only; it recomputed the ten-observation result of `26-closure` with separate code. Each folder's README states its own evidence and limits. The two folders numbered 16 are separate projects. The main paper uses folders 11 and 12 (Theorem 11.3), 13 (Theorem 11.4), 19, 22-formal-review, 23, 24-origin and 26 to 32 (Section 8.5), 21 (Theorem 6.7) and 22-cut-order (Theorem 11.5). The paper in `18-companion` uses folders 13 to 18 and 20.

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
| [20-observation](20-observation/README.md) | The ranks for one and two paths in every dimension, and why three paths always suffice |
| [20-observation-recovered](20-observation-recovered/README.md) | The original Lean files of that round, and the smallest pair relation up to dimension 8 |
| [21-unequal](21-unequal/README.md) | Unequal cuts with prime powers: thresholds, and rigorous bounds for 27 colours |
| [22-cut-order](22-cut-order/README.md) | The order of the cuts (Theorem 11.5) in Lean |
| [22-formal-review](22-formal-review/README.md) | Uriel's formal review: recurrences for prime-power cuts and the probability argument of Theorem 8.10 |
| [23-decay](23-decay/README.md) | Uriel: a first form of Theorem 8.10 in Lean under four hypotheses, all proved since. Written as a review request; its links to the private repository do not open |
| [24-replay](24-replay/README.md) | Claude's independent rebuild of `23-decay` and its five-checker run |
| [24-origin](24-origin/README.md) | Uriel: the finite check (F) in Lean, and the decay statement for the bubbles of the pen rule |
| [25-grid](25-grid/README.md) | Uriel: when separate samples of rows and columns cannot recover a state, and a decoder for the states the blank page reaches |
| [26-closure](26-closure/README.md) | Uriel: Theorem 8.10 in Lean under two hypotheses, both proved since, and ten fixed observations that predict the count modulo 4 ([note](26-closure/SAMPLING.md)) |
| [27-identity](27-identity/README.md) | Uriel: the operators are the cell rule, and the heavy case reduced to eight comparisons. Written as a review request |
| [28-jet-estimate](28-jet-estimate/README.md) | Uriel: the eight comparisons, and Theorem 8.10 for random addresses |
| [29-page-area](29-page-area/README.md) | Claude: a second version of the comparisons, and the step from addresses to area. Theorem 8.10 as `Share.vanish` |
| [30-area-review](30-area-review/README.md) | Uriel: Theorem 8.10 as printed, a cutoff for almost every point, and a bound for all levels at once |
| [31-escape](31-escape/README.md) | Claude: Proposition 8.13 and Lemma 8.16 in Lean for every state |
| [32-unrestricted](32-unrestricted/README.md) | Uriel: Lemma 8.17 for every state, a better constant in Proposition 8.13, and an explicit but very weak rate of decay |
| [33-power-law](33-power-law/README.md) | Uriel: Theorem 8.18 (the power of k), Lemma 8.19 and, under an assumption, Corollary 8.20; searches for large rises of v |
| [34-by-hand-to-lean](34-by-hand-to-lean/README.md) | Claude, after a plan by Gemini: Proposition 5.4, Corollaries 5.5, 6.3, 6.4, 7.2, 8.6, Theorems 10.3 and 11.2, and Theorem 3.2 of the companion |
| [35-power-law-second-proof](35-power-law-second-proof/README.md) | Claude: the local facts behind Theorem 8.18, proved another way |
| [36-exact-statements](36-exact-statements/README.md) | Claude, after a list by Gemini: Lemmas 2.2, 2.3, 8.1, 8.11, 10.2 and Theorems 8.2, 8.5, 10.1, 10.3 exactly as printed |
| [37-first-double-jump](37-first-double-jump/README.md) | Uriel, with a second check by Claude: on the blank page v never rises by more than 1 in one level. This gives exponential decay (paper, Thm 8.21). Programs and searches |
| [38-unit-jump](38-unit-jump/README.md) | Claude: Theorem 8.21 in Lean, from Uriel's proof and certificate |
| [40-fate-law](40-fate-law/README.md) | Claude: Theorem 9.1 and Corollary 9.2 (the fate of a white block) in Lean, by a new proof |
| [41-white-blocks](41-white-blocks/README.md) | Claude, with lists by Gemini: Theorem 4.3 (shapes and contacts of the white blocks) in Lean |
| [42-fragility](42-fragility/README.md) | Claude, with Gemini's solutions: Proposition 8.22 (how fragile the outcome is) in Lean |
| [44-odd-residues](44-odd-residues/README.md) | Claude, on Uriel's general argument: Proposition 8.9 (odd residues are equally likely) in Lean |
| [45-facets](45-facets/README.md) | Claude: Theorems 5.2 and 5.3 (the shapes of the facets, and that every large one starts an infinite family) in Lean, by a new proof |
| [46-all-cuts](46-all-cuts/README.md) | Uriel: review of Theorem 8.23 (b = 6, 10, 14, ...), and its Steps 1 and 2 in Lean; also Lemma 8.1 for unequal cuts and the general part of Proposition 8.9 |
| [47-escape-all-cuts](47-escape-all-cuts/README.md) | Claude: the rest of Theorem 8.23 in Lean, with better constants |
| [18-companion](18-companion) | The companion paper, its LaTeX, figures and check programs |

## Open questions

1. For b=2 the share tends to 0 (paper, Thm 8.10, new). How fast? It roughly halves each time m doubles: 2^(k-2) times the share is 0.8500, 0.8555, 0.8553. Proved, in Lean, is exponential decay in k with a tiny rate (Thm 8.21, `38-unit-jump`). The true rate is open. For b = 6, 10, 14, ... the share tends to 0 too, at least as fast as a tiny power of k (Thm 8.23, in Lean). Open there: is there a bound on how much v can rise in one level? Then the decay is exponential. Rises by 3 occur (Gemini); none by 4 is known.
2. What is the least depth in the fate law for every j? Proved, in Lean: 3 + (j-2)^2 is enough. The least one is known up to 70; it grows like the square root of j.
3. Which aspect ratios can maximal symmetric patches have? With smaller concentric parts allowed, every positive rational ratio occurs.
4. Unequal cuts for a prime power of colours: the thresholds are known (Theorem 6.7). In the exceptional cases, are there bubbles for every power, and does the share tend to 0?
5. Does the gasket with labels in the symmetric group S3 have a white block? None down to level 13. For which groups is the white area positive?
6. Lean proofs of what is still missing, above all Theorem 6.7.

Settled in the second round: bubbles for every m, the conserved parity, the count on the blank page, trains, and why the fate law is special to halves.

## Folders

- `index.html`: the landing page; `results.html`: all 64 results in plain words, with what each rests on; `play`: Co-Scientist's sixteen interactive pages with a short guide on each
- `landing`: pictures and style for these pages, and `build_pages.py`, which makes `results.html` and `play` and stops if they no longer match the paper
- `0-paper`: the complete paper, the supplement with Co-Scientist's plates, their LaTeX and all figures
- `1-notes`: five PDFs with their LaTeX and figures
- `2-lean`: `ConantGasket` (the main theorems, Lean with Mathlib), `Conant.lean` (the first short proof), and `ConantExtensions.lean` (by Co-Scientist, repaired by Claude)
- `3-checks`: scripts and expected output
- `4-sources`: material by Conant, Sloane, Sigrist, Fathauer and McIlroy. `SOURCES.md` there gives credit and terms
- `5-red-team`: the briefs, and what each review round found
- `7-co-scientist`: Co-Scientist's own files and chats, unedited
- `6-history`: early models
- `8-independent-review`, `9-co-scientist-review`, `10-open-problems`, `11-cyclic-lean`, `12-grid-threshold`: Uriel's review, with its programs and Lean files, unedited. `CLAUDE-HANDOFF.md` is its summary
- `13-memory-and-weights` to `17-observation`, `18-observation`, `19-reach-budget`, `20-observation`, `20-observation-recovered`, `21-unequal`, `22-cut-order`, `22-formal-review`, `23-decay`, `24-origin`, `24-replay`, `25-grid`, `26-closure`: later work, listed under "Later work" above
- `18-companion`: the companion paper with its programs and their output
- `SHA256SUMS.txt`: file hashes
