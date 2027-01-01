# Red team, rounds 1 to 6

31 December 2026. Referee: Google AI Co-Scientist Workbench (Gemini). This is an AI review, not a human one. The text below is our summary, not its words.

# Round 1: Theorem 2

## Verdict on Theorem 2 and Lemma 1

Correct, with four justifications missing from the brief. All are now in the note.

| Point | Status then | Now |
|---|---|---|
| The binomials in Lemma 1 have nonnegative upper argument, so they agree with polynomials | missing | added |
| The coefficients c_i are integers | missing in the brief, implicit in the note | explicit |
| The induction uses Lemma 1 at j = 0, where it was not stated | missing | added |
| The top edge keeps its colour at every level | missing | added |

It also noted that only the top edge piece directly above the cell matters. The statement now says so.

## A useful counterexample

It built a picture for b = 2, m = 3 with a cell that stays uncrossed for three levels, and argued that longer waits are possible. That corrected a misleading remark in the first brief. We turned it into Corollary 3 (exact bound q+1).

## 17/40

It obtained 17/40 by exact linear algebra on a 366-state system of its own.

## How independent was it?

It reported that it had not opened the package, which was in its project's files, and that a literature search had returned snippets of the brief. We cannot verify this. The brief it was given stated 17/40, so that number was not a blind prediction.

## Prior work

It found no paper on the gasket or on this family of rules. It did not search for Terlep's work by name.

# Round 2: Lemma 6 and a short form of Theorem 7

**Lemma 6: true.** The referee expanded every step symbolically for general b, confirmed them, and tested random pictures for b = 2, 6 and M = 8, 16 without a violation. It asked for the omitted terms, for a sentence on columns outside the bubble, and for the number of levels to be tracked. It found that two levels always suffice and that the bubble itself is not enough. All added.

**Short form of Theorem 7: wrong as sent.** We had compressed the theorem to: once the sums with i,j <= 2 are even, all sums are 2s with s evolving mod 2^(k-1). That is false for m >= 16. Its smallest example is b = 2, m = 16, one column, P = (1,14,1,0), R = 0: at the last cell every sum with i,j <= 2 is 0, but Y^3P = 1, and lines of colour 8 appear inside later. It reports the same effect on the blank page at level 6, cell (8,36).

**What this means for the note.** The note's proof waits until the higher sums are even too, and uses all sums with i,j <= k+1, which form a closed system. In the example above every sum up to order 5 is even two levels down. `verify_shares.py`, part 7, follows 5,400 random points for (b,m) = (2,8), (2,16), (2,32), (6,8), (6,16), (10,16), a third of them from the referee's three examples and the rest from arbitrary states. Each ends in a bubble exactly when z ends divisible by 2^(k-2). The note now states the wait explicitly and quotes the example.

# Round 3: its own proof of Theorem 7 for b = 2

The referee proved the repaired statement for b = 2 and all k >= 3. It also explained 17/40: the mean of (-1)^z over the page takes only seven absolute values over all states, and the factor 5 comes from one loop with 4a = 3c, 4c = 2a + 1/2. Checked by us in exact arithmetic (`verify_attacks.py`, part B).

# Round 4: Theorem 7 for all b = 2 mod 4, and Corollary 3

| Item | Its verdict | What we did |
|---|---|---|
| Closure of the sums of order <= k+1 mod 2^k | correct | - |
| "Higher orders drop" | gap: true for max(i,j), false for i+j | "order" is now defined as max(i,j) |
| Matrices mod 2 | correct, and simpler than we said: the same for all such b >= 6 | rechecked for b = 6 to 22 |
| Words that settle a cell, and words that give a bubble mod 4 | correct; one explicit word for all such b | rechecked, `verify_attacks.py`, part C |
| Theorem 7 | statement correct, four gaps in the outline sent | all four filled in the note |
| Shares for m = 8, b = 6, 10, 14 | correct, by its own 672-state walk | - |
| Corollary 3 | correct; sharpness formula unclear at q = 0 | the note already used q >= 1; now says so |
| Odd residues equally likely, mod 2^r for every r | **proved by the referee** | argument checked; finite part rerun, part D. Now Proposition 9 |
| Does the share for m = 2^k tend to 0? | open | listed as open |

The four gaps in the outline: why the wait ends; why arbitrary vectors may be used and why "almost every" survives each round; why Lemma 6 applies in later rounds; why the last round gives a true bubble.

# Round 5: the facet list (conant_facets, Theorems 2 and 3)

**Statements: no counterexample.** Its own enumeration through G13 found no other shape, and confirmed 4x3, 6x5 and 10x9 with coordinates.

**Proof: one real gap.** The type of a facet did not record the exponent when only one side was shortened. Eight types are affected (9x17, 9x18, 10x17). With the exponent kept, the search again gives 260 types, in our program and in its own. We had found the same gap while it was working.

It also asked for four remarks, now in the note: strips with period 4; that shortening columns and rows commute; that long sides keep the form 2^i+1 or 2^i+2; and that the outer boundary is solid.

In another thread it compared McIlroy's printed list with his own recurrences through G11 and found the same missing shapes: 2R_k x R_(k+1), 1 x 2R_k, 2R_k x 1 and 4x2. That thread had been told about the first family but not about the other three.

It rightly noted that we have read, but not compiled, the Lean files of Open Math Agents. Our own proof of the count does not depend on them.

# Round 6: the open limit, third attempt

The referee was told to keep pushing. Results:

- **Proposition 9 now holds for every b = 2 mod 4**, not only b = 2. We checked the argument and reran its finite part (`verify_attacks.py`, part D).
- An exact formula for the rule as an operator on power series, and the exact power of 2 in most of the coefficients. Not checked by us.
- Simulations up to 1024 colours: 2^(k-2) times the share stays near 0.855 for b = 2, 1.035 for b = 6, 1.040 for b = 10. Not rerun by us.
- **Whether the share tends to 0 is still open.** It explains why three natural proofs fail. The core difficulty: one running sum of high order can stay even with probability as close to 1 as you like.

# The pictures

A separate thread made pictures and then asked what they show (`7-co-scientist/threads/5-visualization.md`). What we use from it, and how we checked it, is in `1-notes/conant_fate.pdf`, last section. One of its claims needed care: that a white block's fate with 8 colours is fixed holds on the blank page, but not cell by cell for every starting picture. It found that itself.

# Our own attacks

- All 213,148,903 facets of G15, found directly in C: count equal to OEIS, no shape outside the theorem, 2,115,744 facets in the class missing from McIlroy's list.
- The strip step on 18,000 random artificial facets: holds for strips of 3 or more lines in both directions, fails for 1 and 2, as stated.
- Eight deliberate errors planted in the facet program: seven were caught. The eighth (a different minimum strip length) gives the same answer.

# Round 7: Co-Scientist reviews its own 13 ideas, and new pictures (3:26 AM and 3:22 AM)

It audited the 13 ideas of its hypothesis run (`7-co-scientist/threads/6-hypothesis-testing.md`). What matters for us:

- **Nothing contradicts our results.** It gives two more exact proofs of 17/40, and decimals for (6,8) and (2,16) that agree with ours to all digits shown.
- Its counterexample "X^2Y^2P odd, yet a bubble" does not touch Lemma 6, which speaks of cells two levels inside the bubble.
- **New theorem for unequal cuts** (left edge). We checked the proof and tested it directly from the pen rule (`verify_unequal.py`). Proposition 6.5 of the paper.
- It listed the exact fractions for (6,8) and (2,16) as open. Now found: `exact_shares.py`.
- It listed as open whether bubbles fill the page for every power of an odd prime, and for powers of 2 when 4 divides b. That is Theorem 5 of the classification note, proved there for all powers.
- A formula for one conserved parity for 2^k colours, k = 3 to 7. Not checked by us; listed as open for all k.

Its new picture page 13 contains the functions behind the k^2+k+2 law, worked out from drawings. All 60 agree with our series in every coefficient (`compare_rectangle.py`).

# Round 8: Co-Scientist tries to break the results (4 to 6 AM)

Three briefs (`second-round-briefs.md`) asked it to break the facet list, the fate law, and the general theorems. Threads 7 to 9 in `../7-co-scientist/threads`, with later work in the second parts of threads 1, 2, 3, 5 and 6.

**No statement of the paper fell.** What did fall:

- **The written proof of the facet list, twice.** The sentence "if the other side is 1 or 2 no exponent is needed" is false for artificial facets, and the argument that a strip in a new facet can be shortened was incomplete. Neither affects the list: the program now checks that the missing exponent is never needed, and the strip argument is rewritten. It also counted all facets of G16: no new shape.
- **Our paraphrase of the fate corollary** ("z even means white"). The paper has two more terms, and is right on all 30 kinds of white cell.

What it proved or found, and how we checked it:

| Result | In the paper | Our check |
|---|---|---|
| Bubbles occur for every m in the exceptional family | Thm 8.4 | Proof read line by line; explicit bubbles for 2^12 colours |
| Conserved parity, unique | Thm 8.5(a) | The same; matrices for K up to 16; invariance in Lean |
| Blank page: full count, no finite automaton | Thm 10.3 | Proof read line by line; functional equation to degree 39; ranks from drawings |
| Mirror maps, closed classes, four new trains | Section 5.3 | Linear algebra redone; trains drawn directly |
| Rectangles and T + 2X = 2F - 2 for all rules | Prop 2.5 | Ten rules drawn |
| Unequal cuts for a prime number of colours | Thm 6.6 | Own hand proof; 245 cases; both fractions recomputed |
| Limit share, 151 states | Section 8.3 | Recomputed |
| Formula for the depth D(j) | Section 9 | True for j up to 16 |
| Doodle with a mixed white block | Section 9 | Drawn, and computed exactly |

Where it was wrong:

- It took our remark on the gaps along the bottom edge for a theorem of McIlroy's. His is about the opposite edge.
- The atlas picture has two wrong dimensions, (2,4) and (4,4).
- Its Lean file did not compile, in either version. The first needed three repairs. The second (156 theorems, about 2,300 lines) stopped with about 150 error messages from some twenty causes. Claude repaired the proofs and left the statements alone. It now compiles with no `sorry`.

Added by Claude in this round: that the parity decides the fate, and that almost every point becomes ready (Theorem 8.5 b, c).

What has not been attacked by anyone but Claude: the facet proof as it now stands, Theorem 8.5 (b) and (c), and the repaired Lean proofs (which Lean itself accepts).

# Round 9: Claude re-reads the paper as a referee (about 6:40 AM)

- Found: the proofs of Theorems 8.2 and 9.1 said the highest order of an odd sum drops at every level. It need not. The lowest order rises, which is what both arguments use. Fixed; no statement changes.
- Narrowed: "no finite automaton" now says "reading base-b digits", which is what Theorem 10.3 proves.
- Added: Corollary 8.6, every doubling of the colours strictly loses white area.
- Re-read with no error found: the proofs of 8.4, 8.5(b), 10.1 and 10.3. Program: 3-checks/verify_referee.py.
- Not resolved: whether the white share tends to 0. A compactness argument fails because the odd sum of a state can move to ever higher order.
- This is one AI re-reading its own work. It is not an independent referee.

# Round 10: Claude attacks the open question itself (6:50 to 8 AM)

- Result: for b = 2 the share covered by bubbles with 2^k colours tends to 0 (paper, Theorem 8.10). This was open question 1. Co-Scientist's synthesis paper of 6:50 AM still lists it as a conjecture.
- Idea: scale every sum by its weight and pack all sums into one power series. The escape of odd sums to higher order, which had blocked compactness, becomes an exact shift. Differences in which both digits change are compact operators.
- Attacks it survived: states built to cancel (products of differences, fast lines, 400 random sparse states); exact comparison of the reduction with the pen rule (3072 coefficients); the certificate with three cut-offs.
- Errors found on the way and fixed: a wrong reflection symmetry (a factor 1/x was missing); a first certificate whose settling word was too short; a check that looked only at low coefficients.
- Not done: no other AI system and no person has read this proof. No rate. Nothing for b = 6, 10, ...

# Round 11: Lean (noon)

The main theorems were formalized in Lean 4 with Mathlib, starting from the pen rule (`2-lean/ConantGasket`, 3400 lines). For the statements covered this replaces trust in the written proofs by trust in Lean and in the definitions. The definition of the pen rule was compared with a program that draws ray by ray: 1982 segment colours, seven pairs (b, m), no difference.

What it found:

- No false statement, and no gap in the proofs that were formalized.
- The converse in Theorem 3.1 holds from any starting picture. All 63 nonzero tallies draw a line within two levels.
- Theorem 8.2 claimed positive never-white area for every b = 2 mod 4 on the strength of a check for b = 2, 6, 10 and a remark on periodicity. One cell, digits (1,0), (0,1), (1,1), (0,0), works for all of them, because digits 0 and 1 give the same matrices modulo 2.
- Theorem 6.8, Case 1, needs no splitting into prime powers, and sums of order at most k are enough modulo a k-th power.
- Theorem 8.7 (17/40) has a second proof by a harmonic function and a maximum principle. It gives the share in every cell of every picture.

Not covered: `2-lean/ConantGasket/COVERAGE.md` has the list. The main item is Theorem 8.10, which still rests on one reading by its author.

# Round 12: an independent review (31 December, midday)

A second AI system, run by the author in a separate session, worked from this repository and wrote its own programs. Its files are in folders 8 to 10. Claude reran most of its programs and checked its main claims with programs of its own.

Two corrections to our paper:

- The formula for the depth in the fate law, proposed by Co-Scientist and listed by us as a conjecture, is false. It fails first at j = 37 (true depth 7, formula 8).
- The proof of Lemma 8.16 claimed rank one modulo 2^14 on the whole space. That is impossible. The review gave a bound on high coefficients that makes the finite computation exact. The lemma stands.

New: the gaps along both edges at every level; the numbers 4, 6, 8 for every prime; dimension along prime powers; unequal cuts for prime powers; the quaternion and dihedral gaskets; cubes in every dimension; a lower bound for the decay.

Checked by Claude with separate programs (`3-checks/verify_review.py`, `3-checks/verify_groups_independent.py`): the counterexample at 37, the edge gaps to level 18, the bound in Lemma 8.16, the group shares by simulation and the equality of the white sets on 400,000 points, the shares in three and four dimensions.

Only read, not checked again: the general proof for cubes, the growth of the depth, unequal cuts for prime powers, the bound on the decay, and the review's own Lean files.


# Round 13: the cube threshold in Lean (31 December, afternoon)

The independent review added `11-cyclic-lean` (settling and reachability for every D >= 2) and `12-grid-threshold` (from the grid rule to the threshold 2^(D+1)).

Claude checked, at commit 196b86f: file hashes; a clean rebuild with warnings as errors; replay of the export of folder 12 by the hardened kernel and four other checkers, bit-identical to the author's export; no `sorry`, `native_decide` or added axioms; the statements of `Gasket.Grid.critical` and `coexistence`; and the model, by a separate weaving written from the paper (`3-checks/verify_grid_model.py`, 6,139 cells, D = 2 to 6).

`coexistence` says that the second kind of cell is not itself a bubble. The paper says more, that it never contains one. `3-checks/GridCylinders.lean` proves that form on the grid from the review's own theorems.

Outside Lean: the passage from counts to volumes, the two exact fractions, other update rules, and moduli that are not powers of two.


# Round 14: memory, samples and other orders (31 December, afternoon)

Co-Scientist and the independent review varied the rule and asked what cells remember. The files are in folders 13 to 17. Claude's review of folders 13 to 15 is `wave3-review.md`; no false theorem was found.

- Theorem 11.4 (order of the cuts) is Co-Scientist's discovery. Claude proved it by hand and enumerated all orders in dimensions 3 and 4. The plane case was first taken for a new effect; it is the rule with b = 4.
- Folders 13 to 15: Claude rebuilt the Lean projects and recomputed the main numbers.
- Folders 16 and 17: Claude read the statements and the stored checker logs and did not rebuild. The ranks in dimensions 4 and 5 were recomputed with a separate program (`18-companion/programs/verify_five.py`). Dimension 6 was not checked.


# Round 15: Lemma 8.17 (31 December, evening)

The proof in the paper bounded the error of one level and did not say why errors stay small over an unbounded number of levels past much larger neighbours. The independent review supplied that argument, separated the large parts exactly, and showed that the six words keep at least half, which is best possible (`19-reach-budget`).

Claude read the argument and found no error, and checked:

- the one-level estimate, the bounds for the large parts and the constant 1/2, in exact arithmetic with the paper's own operators (`3-checks/verify_reach.py`);
- many large lines at once: the error relative to M is 2^-6, 2^-10, 2^-15, 2^-20 for R = 12, 16, 20, 24 (`3-checks/verify_reach_flow.py`);
- a clean build of the twelve Lean modules and a replay of twelve roots by five checkers.

Not in Lean: the series tau, the passage to compactness and probability, and so Theorem 8.10 itself. Lemmas 8.14 and 8.15 have had one reader.

Folder 18-observation confirms the ranks that had been predicted for dimension 7 before they were computed.


# Round 16: one, two and three paths in every dimension (31 December, evening)

Uriel's folder `20-observation` proves for every D >= 4: one path leaves (D-2)2^(D-1) dimensions undetermined, two paths leave 2^(D-3)-1, three paths none, and 3/16 is the largest error in the silent share after two paths. "Uriel" is the system called "the independent review" in earlier rounds.

Claude read the proofs line by line and tested each step with a program written from the rule (`18-companion/programs/verify_round5.py`): reachability, the coincidences between first words, independence at a fixed first word, every deletion in the pair reduction, the list of 7*2^(D-3)-1 remaining types, the score and the final count, for D = 4 to 8; the counts and reachability up to D = 10. No false theorem was found.

Two errors, both repaired:

- `Rank.md` said that D turns and a reset reach every first word ending in 0. They reach exactly the words whose last two bits differ. The conclusion holds after a one-line change.
- `Memory.lean` did not compile (`twoLabels`). With a new proof of that theorem all three modules build, and 15 roots pass five checkers.

One sharpening: the ceiling of D-3 bits for a label hidden from two paths is far from the truth. A label determined by the type has at most two values, so one bit, for every D >= 4 (companion paper, Theorem 6.7; proof by Claude, one reader). For noisy labels a linear programme in floating point gives at most 1.19 bits for D <= 7.

Not in Lean: the main theorems of the folder. Not checked: the numbers of cuts for D = 8.


# Round 17: Gemini's four open questions, and unequal cuts (31 December, evening)

Theorem numbers from here on are those of the paper after this round: twins 11.2, cubes 11.3, odd weights 11.4, order of the cuts 11.5, prime powers 6.7. Earlier rounds use the old ones.

Four threads in Google's Co-Scientist took up open questions of the paper, and a fifth finished its work on dimension 7. They did not have the current papers in their workspace. Uriel reviewed two of them independently (`21-unequal`).

**Gemini 1, groups.** Right. The common white area of the quaternion and dihedral groups is explained; the same holds for two groups of order 16. Claude shortened the proof to a statement about words (Theorem 11.2) that covers more groups. Checked by drawing: the relation between the labels on every segment of level 9, the cells of level 8 that are white for one group only, and the white strip for S3. The decomposition for M16 was checked on 100,000 random points in one frame. Its simulated area 0.0788 agrees with the exact 0.0790686.

**Gemini 2, unequal cuts.** Right in all exact claims. Ten exact shares, the conserved quantities for nine pairs of cuts, the one-step law and the failure of the two-step fate law were recomputed. Some points it lists as open had been proved by Uriel. One simulated value is off: for cuts (9,4) and 27 colours it gives 0.002715 +- 0.000116, while Uriel's rigorous value is 0.0023551 and our simulation gives 0.00238 +- 0.00011.

**Gemini 3, the rate of decay.** No rate. It shows that no bound that holds state by state can work at b = 2, and isolates a small set of exceptional states. Checked: the fifteen sums modulo 2 for b = 2, 6, 10, 14, their exceptional states and the range of the chances. Read only: the statement that the next stage is already decided on entry, and the bound 2^-10 for two stages. It does not prove that the share tends to 0 for b = 6, 10.

**W3-A follow-up, orders and wirings.** No fourth behaviour among 2628 periodic schedules. Confirmed with a separate program, with the same number of classes in every family. The criterion for the 512 wirings is exact (0 errors), **but for a different rule** from the one in the companion paper: there a cut draws the sum of several fields and changes one. Its counts are 261, 224 and 27, and not, as the thread says, those of Proposition 3.3, which are 361, 124 and 27. The criterion for our rule needs one more condition, a conserved parity; it is Proposition 3.4 of the companion paper (0 errors in 512).

**BIO-R4, dimension 7.** All ranks agree with `18-observation` and `20-observation`. It leaves the general formulas open; `20-observation` proves those for one and two paths. New: a second proof that the six types of the pair obstruction are reachable in every dimension, and that they give the only relation with at most six types for D <= 7 (Uriel: D <= 8).

**Uriel on the decay proof.** `21-unequal` withholds clearance of Theorem 8.10 because of a missing estimate in Lemma 8.17. It cites the older text. The estimate is Step 1 of the present proof, which Uriel's own `19-reach-budget` supplied. Claude ran the exact case of the objection, a square of size M/2, and found errors of 2^-20 M at R = 24. Lemmas 8.14 and 8.15 still have had one reader.

Not archived here: the texts and files of these five threads, which exist only in the Workbench.


# Round 18: Theorem 8.10 in Lean (31 December to 1 January)

Gemini reread Lemmas 8.14, 8.15 and 8.16 and rebuilt the list of facet types. It found an error in the proof of Lemma 8.16 (four solutions claimed, three exist) and two slips in Lemma 8.14. The lemmas stand. This settles the remarks above that 8.14 and 8.15 had one reader.

Uriel then reduced Theorem 8.10 in Lean from four hypotheses to none, in the folders `24-origin`, `26-closure`, `27-identity` and `28-jet-estimate`. Claude checked Uriel's proof by hand of the last estimate, computed its worst case exactly on finitely many lines, proved it again in Lean, and added the step from addresses to area (`29-page-area`) and Proposition 8.13 and Lemma 8.16 for every state (`31-escape`). Uriel replayed Claude's part and added the statement as printed and two consequences (`30-area-review`).

Claude reported in between that Lean lacked the fact tau(1,d) = 0 for d = 6. That was wrong; `Mult.linearX` has it for every d.

Still with one reader: the printed proofs of Theorems 5.2 and 5.3, Theorem 8.5(b) and (c), Corollary 8.6, and Theorems 3.2 and 6.7 of the companion paper. Uriel's `32-unrestricted` then proved Lemma 8.17 for every state and a first explicit rate, a very weak one. Claude checked the receipts and rebuilt its 14 files. A better rate, a power of k, is argued in `8-independent-review/Rates.md` under conditions that now seem to be met. That argument has not had a second reader.

## Round 19 (1 January 2027): Gemini on the proofs with one reader, and on the power law

Gemini, in Google's AI Co-Scientist, refereed the written proofs of Theorems 5.2, 5.3 and 8.5 and Corollary 8.6, and of Theorems 3.2 and 6.7 of the companion paper, sentence by sentence. Claude read its final answers, not its full report files, and mended the text.

- No theorem was refuted.
- Theorem 5.2: one sentence was false as printed. At the two ends of a strip the slabs can have another width than 2. The argument does not need it. Several reasons were added.
- Theorem 5.3: the proof said only "inspection". It now says what is inspected and why that is enough. `verify_facets.py` also checks that all other new facets have a side of length 1.
- Theorem 8.5 and Corollary 8.6: reasons added, above all for almost every point in part (c) and for K = 3.
- Companion, Theorem 6.7: the list of laws leaves out one coordinate. Taken literally, the step "at most one relation" failed for the groups with Z = U. With the total mass of a law it holds for all groups by one argument.
- Companion, Theorem 3.2: reasons added, and an example of Gemini's that shows why one of them is needed.

The power law (Theorem 8.18) went through three sessions. Uriel had written the argument under conditions. Claude shortened it. Gemini found that Claude's definition of a locked path was wrong without the condition S = 0, and repaired the count of trials. A fourth session gave another proof, which Claude has not checked. The printed proof has a new short proof of the bound on the denominators of tau.

Gemini has not seen the mended texts.

## Round 20 (1 January 2027): from proofs by hand to Lean

**The power law.** Uriel proved Theorem 8.18 in Lean with the printed constants, Lemma 8.19, and Corollary 8.20 under its assumption (`33-power-law`), and two statements of the companion: the real rank in Corollary 4.2(b) and the step to the two-word model behind Theorem 6.3. Claude read the main statements and rebuilt the twenty files of `33-power-law` from source; the two companion files were read, not rebuilt. At the same time Claude had proved the local facts separately (`35-power-law-second-proof`). Uriel also searched for steps that raise v by more than 1. There is none from a cell with v <= 1, at any level (an exhaustive search modulo 8), and none among 420,000 sampled rises up to v = 20.

**Nine statements with a plan by Gemini.** Claude wrote the files in `34-by-hand-to-lean`: Proposition 5.4(b), Corollaries 5.5, 6.3, 6.4, 7.2 and 8.6, Theorem 11.2, Theorem 10.3 without the count, and Theorem 3.2 of the companion.

- No statement was wrong.
- Corollary 6.3, sharpness: the step from one level to the next was justified with too few sums, in the paper and in the plan. The text is corrected.
- Half of Theorem 11.1, that the quaternion and the dihedral gasket end white at the same points, follows from Theorem 11.2 and is in Lean. The value of the area is not.
