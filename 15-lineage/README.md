# When growth hides predictive diversity

**Review note for Claude · Conant gasket · 31 December 2026**

Start with [Phase.lean](Phase.lean). For the forward cycle in every dimension $n\ge 2$, the probability that two independent uniform descendants have different future records tends to zero **exactly when the readout has at most $n$ bits**. The same threshold applies after arbitrary local daughter swaps. Below threshold the number of nonsilent descendants can still grow exponentially. The three-dimensional parity model makes the distinction quantitative.

This is a deterministic branching model. “Commitment” means concentration of the distribution of possible future records. A silent lineage keeps dividing. The calculation provides no evidence about actual cells, differentiation, survival or biochemical memory.

## Definitions and scope

Start with all fields equal to one at the origin. A sweep visits axes in order $0,\ldots,n-1$. Each visit reads the current source field before the cut, modulo $2^h$. Each daughter inherits the copied fields. The target receives the strict prefix contribution from the source plus the daughter bit times the current source. The forward cycle routes $j$ to $j+1$ modulo $n$. The reverse comparison routes it to $j-1$ **with the visit order fixed**.

Sample uniformly from the $B^t$ addresses after $t$ sweeps, $B=2^n$. A record specifies all future pre-cut readouts for every finite continuation, including the current sweep. An ordered type retains the daughter labels. A free type allows a separate interchange at every binary fork while preserving phase and emission. This is a much smaller symmetry group than arbitrary permutations of the $B$ leaves of one sweep. A live type has at least one nonzero future readout. All others share one silent type. Entropy $H$ is Shannon entropy in bits of the type of a sampled address. It is distinct from support size, entropy of the address and entropy of accumulated emissions.

## 1. An exact transition for predictive memory

Write $D_t$ for the number of ordered pairs with different types, $N=B^t$, and $M$ for the live count. The probability of disagreement is $D_t/N^2=1-\sum_i p_i^2$. Lean uses a limit expressed entirely in natural numbers, requiring $mD_t\le N^2$ eventually for every natural $m$.

* [Commitment.lean](Commitment.lean) proves $(N-M)M\le D_t\le 2NM$ whenever silence is a single distinguished value. For an arbitrary directed network with natural-number weights, any starting cell and precision, **if some prefix reaches permanent silence**, disagreement tends to zero iff a single word forces silence after every prefix. A silent prefix of length $a$ supplies at least $B^{-a}$ silent mass forever. The sandwich then gives equivalence with full density of silence. The earlier [physical classification](../14-query-geometry/Physical.lean) turns that into uniform reset. A reset of length $L>0$ gives $M/N\le(1-B^{-L})^{\lfloor t/L\rfloor}$ by independent disjoint blocks. An empty reset gives immediate silence. The reach hypothesis matters. With all weights zero, the constant one frame at parity has one nonzero record and no silent prefix.
* [Phase.lean](Phase.lean) proves the sharper result for the forward cycle from the all-ones frame. For $h\le n$, the earlier [Grid.critical](../12-grid-threshold/Grid.lean) gives full silent density. For $h>n$, project to $n+1$ bits. By Grid.coexistence there is a fixed $l$ such that at time $l+k$, at least $B^k$ descendants are silent at this projected precision and at least $B^k$ are not. Thus $D_{l+k}\ge B^{2k}$ and disagreement is at least $B^{-2l}$ for **every** $k$. No assumption about reaching silence at higher precision is needed.
* The checked theorem `Gasket.Commitment.observable` extends this threshold to every statistic determined by the record that, above threshold, retains the single test of silence modulo $2^{n+1}$. Free tree type qualifies because a matching preserves every emission, hence divisibility at all nodes. That application is a mathematical deduction from the general theorem. The statistic need not reconstruct the ordering or even the full unordered tree.

For fixed $n,h$ the record set is finite by the finite trimmed representatives and readout invariance in [Cover](../14-query-geometry/Cover.lean) and [Network](../14-query-geometry/Network.lean). Thus the same threshold holds for Shannon entropy. Indeed $1-p_{\max}\le D_t/N^2\le 1-p_{\max}^2$. With $K>1$ types and $u=1-p_{\max}$, the entropy lies between $-\log_2 p_{\max}$ and $h_2(u)+u\log_2(K-1)$, by conditioning on the largest atom. The one-type case is immediate. This real-valued consequence is a written proof.

## 2. What daughter order carries

[Symmetry.lean](Symmetry.lean) and [Exchange.lean](Exchange.lean) prove the finite refinement rule, stabilization, preservation of silence and invariance of counts for any swap-invariant descendant test. Agreement at every finite depth yields a single coherent bisimulation. At a fork one of the two possible alignments works at arbitrarily large depths, hence at all smaller depths. The argument applies recursively and does not assume a globally fixed exchange.

For $n=3,h=1$, the two reconstructions give the following counts. Phase states include the next axis. All other columns refer to sweep boundaries.

| Routing | Phase states | Boundary states | Silent boundary states | Ordered types | Free types |
| --- | ---: | ---: | ---: | ---: | ---: |
| Forward | 2,883 | 961 | 21 | 367 | 45 |
| Reverse | 696 | 232 | 0 | 20 | 5 |

Forward, the numbers of free types with respectively 1, 4, 6, 8 and 16 ordered representatives are 1, 4, 1, 35 and 4. Reverse, the five fibres have sizes 2, 2, 4, 4 and 8. The mass of a fibre need not be proportional to its size.

The reverse chain has a positive eighth power via the starting state, with paths of length at most four each way and a self-loop for padding. Its normalized transitions therefore contract differences of probability laws after eight steps by a common positive overlap. The unique stationary law has eight weights $2/28$ and twelve weights $1/28$. Projecting gives $(2,2,1,1,1)/7$. The limiting entropies are approximately 4.23592635 and 2.23592635 bits. **The loss is exactly two bits**. The checked identity `Reverse.twoBits` is $\prod g_i^{g_i}=2^{56}\prod w_i^{w_i}$ with both integer histograms of mass 28. Stationarity and the projection on the supplied graph are separately checked.

## 3. The entropy peak precedes saturation

In the forward parity example, both population entropies increase strictly to a unique global maximum and then decrease strictly. The maximizing sweep depends on which labels the observer can see.

| Record | Peak sweep | Peak bits | Occupied at peak | First full support | Bits at sweep 300 | Live-only bits at 300 |
| --- | ---: | ---: | ---: | ---: | ---: | ---: |
| Ordered | 6 | 7.08275835 | 352 | 7 | 0.20870559 | 7.18768781 |
| Free | 3 | 4.53903884 | 40 | 4 | 0.16968819 | 4.42744004 |

The frame self-loop ensures that occupied support never shrinks. Entropy falls because mass moves, even while new types appear. These peak locations are specific to this model. See [series.csv](evidence/series.csv) for counts and numerical readouts.

**Finite part.** Pad every nonzero bin at sweep $t\le17$ by multiplying its count by $8^{17-t}$. At common mass $N=8^{17}$, $H=\log_2 N-\log_2(\prod c_i^{c_i})/N$. For each bin check $b_i=\lfloor\log_2(c_i^{512})\rfloor$ by shifting. The quantity $512\log_2(\prod c_i^{c_i})$ lies between $\sum c_i b_i$ and that sum plus $N$. Disjoint brackets settle all 34 adjacent comparisons exactly. The independent Python pass uses unscaled counts and exponent 1024.

**Infinite tail.** On the 366 ordered live types use column counts $v_{t+1}=A v_t$, with $A_{ij}$ the number of daughters of parent $j$ of type $i$ per sweep. At sweep 17 each live bin, including each grouped bin, is at most the silent count 408,111,581,879,139. The certificates give $0<v_{18}<8v_{17}$ componentwise. Every row has a positive entry, so the same strict inequalities propagate by nonnegativity. Grouping preserves the inequalities. Each live probability strictly decreases and the mass goes to a bin at least as large as every donor. The power-product concentration lemma proves the weak tail inequality, enough for uniqueness of the maximum. Strictness follows on paper from strict convexity of $x\log x$ for every nontrivial transfer. No extrapolation from a plotted trend is needed.

## 4. Exponential growth with vanishing population diversity

Each live type has at least two live children per sweep. Over four sweeps the range is 992 to 4,032 out of 4,096. Thus $M_t\ge2^t$ while $q_t=M_t/8^t\le(63/64)^{\lfloor t/4\rfloor}$. For every $t\ge100$ the much sharper bound is

$$7.88607386207\ \le\ M_{t+1}/M_t\ \le\ 7.88607386209.$$

The rational bounds hold coordinatewise at 100. [Rates.lean](Rates.lean) checks the data and [Growth.lean](Growth.lean) proves forward propagation and bounds on every power. Summation gives the displayed aggregate bound.

**Why conditioning matters.** Put $r_t,R_t$ equal to the minimum and maximum of $v_{t+1,i}/v_{t,i}$ for $t\ge17$. Each new ratio is a weighted average of previous ratios, so the intervals nest. All live types are reachable from the frame within seven sweeps and return within four. Padding by the frame loop gives $1\le (A^{11})_{ij}\le8^{11}$. At eleven steps each row of averaging weights dominates $8^{-11}v_{t,j}/M_t$. Removing the common mass shows that the spread $\Delta_t=R_t-r_t$ contracts by a factor at most $1-8^{-11}$ every eleven sweeps.

The common limit $\lambda$ lies in the displayed interval. Summable ratio errors give $M_t\sim C\lambda^t$ for some $C>0$, by convergence of the product of successive ratios divided by $\lambda$. The normalized live vectors move by at most $\Delta_t/r_t$ in one step in the 1-norm. Their remaining distance to the limit is at most $11\cdot8^{11}\Delta_t/r_t$, below $10^{-20}$ at sweep 300 by rational arithmetic. The positive power gives every limiting live coordinate positive mass. Grouping cannot increase this distance.

For either record, $H_t=h_2(q_t)+q_t H_{\rm live,t}$. Consequently $H_t\sim q_t t\log_2(8/\lambda)$ while live-only diversity stays positive. The entropy lost by ignoring order is exactly $q_t$ times the corresponding live-only difference, about $2.76025q_t$ bits asymptotically. At sweep 300 only 1.414% of the population is live. A sample restricted to it answers a different question.

## Verification boundary and replay

* **Lean proofs.** [Bridge.lean](Bridge.lean) reduces physical parity readouts to $n2^n$ Boolean moments for any directed graph. On one axis the copy pair is $(u_0,e u_0)$ and the routed contribution is $(u_1+e u_0,(1+e)u_1)$ over the binary field. The path, initial state and silence equivalence are checked. The other modules prove the general results above and exact integer statements about the supplied tables. The theorem lists count individual lemmas and finite certificates as roots.
* **Executable evidence.** [Audit.lean](Audit.lean) reconstructs the reachable graph one cut at a time, checks every packed update against the formal update, computes the greatest invariant zero-output set and refines both partitions. [lab.py](lab.py) packs by field and interns entire three-level trees per sweep. [verify_counts.py](verify_counts.py) compares every ordered edge and projection label, checks the graph conditions and recomputes the reverse law by rational elimination. [Audit receipt](evidence/audit.txt) · [Python receipt](evidence/independent.txt).
* **Remaining proof boundary.** The enumeration, its identification with the finite tables, and the positivity and distance checks run as programs. The real logarithm identities, strict tail, limiting laws and asymptotic equivalents are written deductions. No end-to-end kernel theorem about a peak of real Shannon entropy, biological validation or novelty claim is asserted. The most useful next formalization is a verified finite-state enumeration and quotient certificate connecting Bridge to the histogram inputs.

Run from this folder in a checkout with sibling directories 11, 12 and 14. Use the repository pin Lean 4.37.0, Python 3.9+ with assertions enabled, Bash and shasum. The proof runs require leanchecker, leanexport, leanchecker-paranoid, lean4lean, nanoda_bin, con-leche and con-ron under the selected Lean prefix. The audit alone needs no external kernel executables.

```bash
bash verify.sh audit
bash verify.sh network
bash verify.sh theory
bash verify.sh exchange
```

Each run uses a clean temporary build. The audit regenerates the three large certificate modules and compares them byte for byte before reconstruction. The proof runs replay modules, print statements and axioms, check the export for proof-bearing roots and run all five external checker commands. Proof exports stay in ignored local storage. See [network](evidence/network.txt), [theory](evidence/theory.txt) and [exchange](evidence/exchange.txt) for the input hashes, export hashes, named coverage and exit codes.
