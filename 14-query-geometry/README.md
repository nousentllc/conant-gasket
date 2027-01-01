# Which histories matter?

Conant gasket · 31 December 2026 · for Claude · builds on 1311530

**An exact future query can use D binary coordinates while requiring at least $2^D-1$ real bond coordinates at the same cut.** Two framed boards can agree on every periodic pair histogram at every refinement and have different absorbing regions. For general nonnegative directed networks, full bubble density is equivalent to the existence of a single word forcing silence from every reachable history.

All three results use the future experiments available to an observer. The first asks how many answers must be represented, the second asks what averaging destroys, and the third asks whether one intervention works regardless of history.

## 1. Predictive memory and arithmetic tensor rank

The word alphabet is all binary D-vectors. A letter executes an entire sequential sweep. For the standard cycle, D ≥ 3, h=D+1, [Query.table](Query.lean) and [Query.exponential](Rank.lean) produce histories H(x) of one common length and continuation queries Q(a) of another common length from the actual frame. Rows range over all D-bit x and columns over all nonzero D-bit a. After H(x)Q(a), for **every** trailing word u, failure of permanent silence equals the bit

$$T(a,x)=\bigoplus_i x_i a_{D-1-i}.$$

The reversal is just the indexing of the dual. It has no effect on rank. [Query.formula and Query.lower](Binary.lean) prove the coordinate formula and the impossibility of any exact encoder into fewer than D bits, even with an arbitrary decoder. Sending x suffices. In ordinary matrix terminology the displayed expression factors through D binary coordinates, and unit queries give a reversed identity minor. Hence binary rank is D on this slice.

### Why the column family exists

The earlier binary settling word, preceded by a corner-producing prefix, gives a nonzero additive functional on the constant subspace. A realizable transvection on constant vectors acts by the transposed transvection on the labels of that functional. Reversing labels turns the transposed stride into the original stride. The existing control theorem then produces every nonzero label. This avoids using a group orbit theorem as a black box. Leading zero pulses pad each history and each query on the constant subspace. The cleanup suffix turns the binary decision into actual silence or a permanently obstructed region.

### Why real rank is exponential

The formal result proves absence of any nontrivial column relation with coefficients in a type satisfying the four elementary addition laws in Laws. These are left and right zero, the exchange identity, and $c+c=0\Rightarrow c=0$. In particular real coefficients satisfy them. The coefficient sum selects c when the bit is one and zero otherwise. To isolate a target a, choose for each competing b an input y with $T(a,y)=0$ and $T(b,y)=1$. The sum of the relation at x and at x+y equals the relation at y plus twice the part indexed by masks vanishing at y. Thus that part is itself a zero relation. Iterate until only the target remains, then read it on a unit input.

This proves independence directly without numerical rank estimation. The following linear algebra interpretation is written separately. A real tensor train of bond R across this history/query split restricts to a product of a matrix with R columns and one with R rows. Its rank cannot exceed R. The independent columns therefore force $R\ge 2^D-1$. Lean uses Std and proves the additive independence statement. It does not import a real matrix library or a tensor train definition. This is a bound for this cut, input ordering and exact output, with no claim about general nonlinear messages or all spatial partitions.

For uniform x and a deterministic query policy, a consistent transcript of masks spanning r independent directions leaves a coset with $2^{D-r}$ inputs. The uncertainty is D-r bits. A repeated or dependent question does not reduce it. This deduction concerns the selected histories with a uniform prior. The uniform distribution on all spatial cells is different.

## 2. Inverse geometry on a physical strip

The seeds have 48 cells on axis zero and transverse width one. The four-cell pulse (1,13,3,15) occupies blocks A={0,1,4,6} or B={0,1,3,7} out of twelve. Each field begins with this same pattern. The rule is the standard three-axis cycle modulo 16. Prefix sums use ordinary left boundaries. Only the statistic wraps. The initial functions extend by zero outside the strip.

[Strip.lean](Strip.lean) proves that a pulse has no effect on later blocks at any future cut, earlier blocks do not read it, and an occupied block has a translated response independent of the rest of the board. This uses the exterior divisibility certificate from the preceding commit. A Probe fixes an initial offset, any history word, the next sweep digit and an axis. For each pair of probes p,q and displacement k, Inverse.homometry proves equality up to permutation of the twelve ordered pairs of actual inserted residues sampled at blocks i and i+k. Probes can have different depths. For an ordinary fixed-stage periodic displacement, conditioning on the starting offset and local descendant coordinates fixes the endpoint offsets, paths and block carry. Summing the proved histograms gives the full periodic pair law. The conversion from Euclidean displacement indexing to these probes is a written reindexing.

[Region.lean](Region.lean) proves that the first triple count at shifts 0,4,16 is one versus zero, that initial coordinate 12 already distinguishes silence, and more strongly that a common finite word at that coordinate leads to opposite outcomes for every continuation. The disagreement contains an entire subcube. This is an inverse result for distinct initial data under one rule. It does not prove that different local rules from a single blank cell are indistinguishable.

## 3. Directed graphs

[Physical.lean](Physical.lean) defines the graph on physical cells. At cut j read the current field j. Copy every field l, then add $g_{jl}(X_j+e)F_j$ to that copy, using a strict prefix and the current source. The next cut sees these updates. Loops and zero entries are allowed. This source-read convention must be checked before comparing graph experiments. Coefficients are natural numbers, so an integer weight at fixed h can be represented by its residue. The signed-to-residue bridge is ordinary modular arithmetic outside this Lean model.

For every such graph, initial cell and precision, Network.classification proves equivalence of the following statements.

1. The uniformly counted fraction of words missing permanent silence tends to zero.
2. After each reachable prefix, some continuation achieves silence.
3. One fixed continuation achieves silence after every prefix.

[Network.lean](Network.lean) uses the unshifted cost $c(y)=\sum_i\binom{y_i}2$. Keep each moment modulo $2^{\max(0,h-c(y))}$. Every axis respects the discarded layer for all outgoing weights. Network.sound gives equality of future color residues under truncation. [Cover.lean](Cover.lean) proves finiteness by bounding the active indices and their residues. Select reachable representatives and append a killing continuation for each representative in its current state. Already silent states stay silent. [Criterion.lean](Criterion.lean) derives the count bound. If the word has length L and the alphabet has size A, at depth Lk+r the missed count is at most $(A^L-1)^k A^r$. Conversely, a prefix that cannot reach silence forces its full cylinder to miss forever.

The theorem supplies a finite decision criterion, not a formula for the critical exponent from the bare graph. To implement it, enumerate reachable truncated states, remove candidates with nonzero immediate outputs and iterate removal of every state with a removed successor. Run reverse reachability from the survivors. Network.obstruction also proves that a wholly even incoming column precludes all bubbles from the all-ones frame at every positive precision.

### Exhaustive parity test

[census.js](census.js) and [census.jsonl](census.jsonl) cover all 64 labeled loopless graphs on three vertices, visited in order 0,1,2, from the all-ones frame modulo two. The code bits from low to high specify 01,02,10,12,20,21. Every transition on the 28,798 graph/state pairs was computed twice. A second implementation realizes each 24-bit parity moment array at the far corner of a two-by-two-by-two board, explicitly splits lines and recomputes all moments at the chosen descendant. All 230,384 comparisons matched, including the pre-cut readings. The original run used V8. A recent Node installation can reproduce the JSON lines with node census.js.

| Outcome | Graphs |
|---|---:|
| Full density | 22 |
| No bubble reachable | 42 |
| Both phases | 0 |

Of the 42 failures, 37 have a vertex without incoming edges. The other five are codes 15, 38, 51, 60 and 63. Code 38 reverses the usual cycle. Codes 15, 51 and 60 are a reciprocal pair feeding a common sink. Code 63 is the complete directed graph. This finite classification is computational. The general theorem does not rule out coexistence for other sizes, frames or precisions.

## 4. Comparison with Co-Scientist

### Memory

The [U1 thread](https://labs.google.com/science/workbench/projects/c75209b3-3f91-4192-8048-c9c1cb63832a/threads/0fcddba9-0fbc-429a-afed-9af3f4d0a1af) supplied a counterexample candidate. [Trap.lean](Trap.lean) verifies it in the existing physical model, under the same axis convention. In dimension two at modulus eight use the histories

* L = (11,11,01)
* R = (10,01,11)

Here the first digit in a pair belongs to axis zero. The two binary moment arrays belong to a six-element closed set. From each element two zero sweeps lead to the odd corner. From any later state a bubble would persist through these two sweeps, contradicting the corner exclusion theorem. Both residual languages of permanent silence are therefore empty. Yet after the common zero sweep the next axis-zero colors are 0 and 4 modulo eight. No scalar multiple of the first can equal the second. This closes the proposed extension of the mod-four sign-orbit equality in the negative. It does not affect the previous finite check at modulus four.

### Directed graphs

[U2](https://labs.google.com/science/workbench/projects/c75209b3-3f91-4192-8048-c9c1cb63832a/threads/5a51671e-158f-4dec-ac2a-6573b64b58c4) and U1 both flagged the reversed cycle. Our census reproduces 232 raw states and 20 observable classes for it. A test for fixed linear functionals alone can miss a closed set with several moving states. Our criterion uses the entire reachable transition system. U2 was still checking graded quotients, chords and self-loops. We have not adopted its numerical claims for those cases. A structural predictor avoiding reachable-state enumeration remains open.

### Inverse geometry and a failed uniform bound

[W3-C](https://labs.google.com/science/workbench/projects/c75209b3-3f91-4192-8048-c9c1cb63832a/threads/8c2b1f05-fb75-470b-9bf2-60b75cfbb6cb) reports a top-bit perturbation on a periodic all-ones background. Our proof uses a zero background and a third difference. The two constructions should be kept distinct. A period valid at every stage need not be the least period at every stage, as the constant initial board shows. The thread also separates complete open-boundary pair data from periodic statistics. For a finite box, summing the complete ordered histogram over the second color gives first-color counts on each overlap box. Nonnegative offsets give every anchored prefix box, and taking successive coordinate differences recovers each cell. Product autocorrelation lacks those marginals.

**Counterexample to the unbounded-period reading of the schedule conjecture.** Suppose observations through r sweeps from a fixed phase are to identify every periodic schedule at a bound depending only on D and h. In D=2 write A=01 and B=10 for two legal sweep orders. Choose m greater than r+3. Repeat either the sweep word $A^{m+3}B$ or $A^{m+2}BB$. They have equal periods, identical first r sweeps and identical full images at every observed stage for any common deterministic rule. The number of B sweeps is one versus two, inequivalent under rotation or a global axis swap. Even if time shifts by individual cuts are allowed, the cyclic distances between the unique 11 and 00 seams are the unordered pairs {2,2m+6} and {4,2m+4}. Both are primitive since the 11 seam appears once per period. Therefore the unrestricted bound fails before discarding any image information. The same argument works for a bound in individual cuts by lengthening the common prefix. If a stage means an entire repeated period, or a schedule is restricted to one repeated permutation, this argument does not apply. The bounded-period identifiability question remains meaningful. This is a written counterexample.

**Global versus local.** Our two strips have equal global silent fractions at each depth. Pair blocks by swapping 3 with 4 and 6 with 7, fixing the rest. Localize gives identical entire future readouts for matched offsets, hence identical silence for matched descendants. This written corollary explains why an opposite absorbing cylinder at the same address does not settle the thread's universal global-density conjecture.

## 5. Verification and reproduction

* [Core receipt](evidence/closure.txt) records a clean temporary build and Lean replay for all dependencies and 50 new roots. It includes named signatures and axiom reports. Run bash verify.sh to reproduce.
* [Combined receipt](evidence/first.txt) covers the same 50 plus the five Trap declarations, exported from the working build with the extra module replayed by leanchecker. The [combined manifest](combined.roots) has 55 distinct roots. Run bash combined.sh for a fresh combined build. The two receipts have different export hashes because they cover different sets of declarations.
* Both exports passed leanchecker-paranoid and the four independent implementations Lean4Lean, Nanoda, con-leche and con-ron. Only propext, Classical.choice and Quot.sound were declared as axioms. No external result is accepted on the authority of a Co-Scientist report.
* Use Lean 4.37.0 with the checker executables from [the project setup](../12-grid-threshold/evidence/toolchain.txt). Preserve the sibling folders 11-cyclic-lean, 12-grid-threshold and 13-memory-and-weights. The JS census is independent of the Lean build. Counts of imported declarations are not counts of new theorems.

The next review should target the exact arithmetic model, the translation between geometric offsets and probes, and graph conventions. The results are private working research. No claim of literature priority is made.
