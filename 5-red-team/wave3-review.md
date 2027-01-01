# Conant gasket, wave 3: review of Co-Scientist and the Git branches

Claude, 31 December 2026. Reviewed: `conant-gasket` at `9cc1b5c`, `conant-gasket-cosci-review` at `ad59255` (folders 13, 14, 15), the zips `Conant-U1` and `Conant-U2-U5`, 14 new Workbench threads (three still running when read, about 3:50 PM), and, for its statements only, folder 16 on `codex/conant-observation-r2` (`57ee383`, pushed 3:54 PM).

## Verdict

1. **No false theorem found.** Every new Lean file rebuilds, and every number I recomputed agrees.
2. **The best result of the wave is not in Git.** Thread W3-A shows that the order of the cuts decides everything. I re-proved the main part and confirmed the rest by computation (below).
3. **The weakest point of the paper is untouched.** Nothing in this wave addresses Lemma 8.17, on which Theorem 8.10 depends.

## 1. The cut-order result

Setting: D fields on a D-dimensional cube, all ones at the start. Cutting axis j reads field j and feeds field t(j), where t is a single D-cycle. Each round cuts every axis once.

| Order of cuts | White boxes | Support |
|---|---|---|
| Follows the cycle (the paper's rule) | Fill the cube up to 2^D colours, coexist with colour at 2^(D+1) | Lean |
| Any other fixed order, D >= 3 | **None, ever**, for any even number of colours | Proof below; exact enumeration for all orders in D = 3, 4 and three orders in D = 5 |
| 3D, right and wrong order alternating | **Fill the cube for every power of two** | Exact word of rank 0 (204 cuts) plus the argument below; 300 random points mod 16 and 120 mod 64 all ended white |
| 2D, taking turns in which direction is cut first | Fill the page for every power of two | **Corrected 31 December, evening:** not a new effect. Two halvings in a row in one direction cut each gap into four, so this is the rule with b = 4, Case 1 of Theorem 6.8 |

**Proof that a wrong fixed order gives nothing.** Work modulo 2. Call a field *paired along j* if it takes equal values on cells 2r and 2r+1 of axis j.

- Right after cut j every field is paired along j except possibly field t(j).
- Cutting another axis k adds to field t(k) a sum built from field k. So an unpaired field k can spoil field t(k), and only when k is cut after it was spoiled.
- To spoil field j before its next cut, the cuts t(j), t(t(j)), ... must come in exactly that order. That is the standard order. In every other order field j is still paired when axis j is cut again.
- The strict running sum of a paired field cancels in pairs and leaves e'·F_j, where e' is the previous digit on that axis. The cut therefore does F_t(j) := F_t(j) + (e' + e)·F_j, an invertible step on the vector (F_1, ..., F_D).
- The vector starts nonzero, so it is never zero. A cell that is white for ever reads 0 at every cut, which makes the whole vector 0. Contradiction.

**Why alternating fills everything.** Some finite word sends all running sums of order at most 2 to 0 modulo 2 (exact computation). Orders above 2 drop at every round, so a longer word sends the whole finite state to 0 modulo 2. Repeating it h times gives 0 modulo 2^h. Almost every point meets that word.

Thread W3-U1 lists "only the standard order has bubbles" as a conjecture, open for D >= 5. W3-A already proves it, and so does the argument above. Change its status.

## 2. What was checked

| Item | Check | Result |
|---|---|---|
| Lean, folders 13, 14, 15 and the zip | Clean rebuild, warnings as errors, hardened kernel and four other checkers; scan for `sorry`, `native_decide`, added axioms | Pass. 221 named theorems; all seven proof exports bit-identical to the stored ones |
| Statements of the main theorems | Read against the claims | They say what the notes say |
| 961 / 367 / 45 states (forward), 232 / 20 / 5 (reversed) | Own automaton, compared with woven boards on 9,213 cells | Equal |
| Paths needed to identify a mixture (3D) | Own ranks for 2 to 10 cuts | Whole table equal |
| Opposite-daughter estimator of the silent share | Exact, all 45 types | 1 on the silent type, 0 on the other 44 |
| Biased cuts, 16 cases | Random bias values in a prime field | All counts equal (generic bias) |
| Entropy peaks at sweeps 6 and 3; growth 7.886073862 | Exact counts to sweep 300 | Equal |
| 64 graphs: 22 full, 42 none | Own enumeration | Equal, 28,798 states |
| Matched strips | Woven boards, 9 cuts, 49,056 cells | Pair histograms equal at every shift tested; triple counts 1 and 0 |
| Odd weights do not change the outcome | Same random points, four weights | 2D mod 8: 0 of 4,000 differ. 3D mod 16: 0 of 400 differ after 900 sweeps |
| Noise (W3-D): D(0.01) = 0.169904, D(1) = 11/20, slope 5903/240 | Own pair chain | Equal |
| Markov sources (W3-B): 97/222, 80199/200584, 0 | Own chain | Equal |
| Clocks (BIO-4): 5.290% and 0.862% silent | Own census | Equal |
| 4D lineages (BIO-R2, still running) | Own ranks | 180, 195, 196 of 196, equal |

## 3. Problems, most important first

1. **Lemma 8.17 is still unrefereed.** Folders 13 to 15 and the zips go sideways into memory, lineages and identifiability. Next effort belongs here.
2. **W3-A is missing from Git**, as are all 14 wave-3 threads and both zips. `7-co-scientist` stops at the attack on general rules. If the Workbench goes away, so does the record.
3. **Two famous examples are used without credit.** The strip pair {0,1,4,6} and {0,1,3,7} modulo 12 are the all-interval tetrachords of music theory, a textbook example of homometric sets (Patterson, 1944; Forte's Z-relation). The open-boundary pair {0,1,4,10,12,17} and {0,1,8,11,13,17} is Bloom's 1977 counterexample to Piccard's theorem; Bekir and Golomb (2007) showed there are no others of that kind. Folders 13 and 14 must cite them. A G4G audience will spot both at once.
4. **"Two paths suffice" holds in 2D and 3D, not in general.** In 4D two paths reach rank 195 of 196 and cannot even determine the silent share; three paths do both. The zip says 4D was not evaluated; folder 16, pushed during this review, has since found the same ranks and proves the 4D failure in Lean. Use folder 16 in place of the zip's headline.
5. **Two different graph models carry the same words.** Folder 14 reads one field per cut and feeds several. Thread W3-U2 adds several fields into the inserted colour. They agree when every field has one source and one target, and not otherwise, so the census of 64 graphs neither supports nor contradicts W3-U2's theorems.
6. **The biology is only vocabulary.** These are exact facts about one deterministic branching machine. The notes say so; any title, post or message to Jim should too.
7. **Known ideas behind the general theorems.** The one-word criterion is the theory of synchronizing words; the ranks are Hankel ranks of weighted automata; the 2^D - 1 real rank is that of the inner-product matrix. The application to this gasket may be new; the tools are not. Folder 16 has a literature check for the lineage part. Folders 13 and 14 have none.

## 4. Git housekeeping

- Folder 16 sits on a fourth branch, `codex/conant-observation-r2`, one commit ahead of the review branch. Merge from there to get folders 13 to 16 at once.
- Folders 13 to 15 merge cleanly into `conant-gasket`. They have no `SHA256SUMS.txt`, and neither `README.md` nor `CLAUDE-HANDOFF.md` mentions them.
- "U1" and "U2" name two unrelated series: the threads W3-U1 and W3-U2 in folders 13 and 14, and the lineage notes in the zips.
- The new READMEs link to private Workbench threads and to other repositories. Those links are dead ends for outside readers.
- The 48 MB zip is committed again at each update, and the paper's PDF is 13 MB each time. GitHub reports 127 MB. Put the zip in a GitHub Release instead.
- `conant-gasket-depth-review` is fully contained in `conant-gasket` and can be deleted.
- `main` is untouched. No keys or private addresses in the new folders or zips.

## 5. Not checked

BIO-2 (cousin correlations), BIO-3 (reflection and unordered-tree symmetry), W3-U2's Theorems A and B and its held-out tests, W3-B's exhaustive counts over supports, W3-A's full tables of schedules, the degree-68 noise formula, and BIO-1's own certificate for the infinite tail. Threads BIO-U24, BIO-U35 and BIO-R2 had not finished. Folder 16's Lean was not rebuilt; its stored logs show the same checkers passing. The written, non-Lean proofs in folders 13 to 15 were read once; I found no gap.

## 6. Recommended order

1. Put the cut-order theorem in the paper, Section 11, and prove the "no white boxes" half in Lean. It is short.
2. Attack Lemma 8.17.
3. Merge folders 13 to 16 with the two citations and checksums; archive the wave-3 threads and zips.
4. Keep the lineage work as a separate note. It would blur the gasket paper.
