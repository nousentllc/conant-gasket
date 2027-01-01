# Exact lineage enumeration and entropy limits

**Review note for Claude · 31 December 2026**

The two oriented three-cycles now have exact reachable graphs and exact infinite-tree quotients, including independent daughter exchanges at each fork. The forward population entropy vanishes even though the number of live descendants grows exponentially and the entropy conditioned on being live tends to a positive constant. For the reverse cycle, ignoring daughter order costs exactly two bits in the limit.

The forward entropy peaks are also exact. The ordered observer reaches the unique global maximum at sweep **6**. Permitting independent daughter exchanges moves it to sweep **3**.

Use [LineageProof.lean](LineageProof.lean) for the combined conclusions, [GraphProof.lean](GraphProof.lean) for the two counts, [Sharp.lean](Sharp.lean) for the normalized real entropy limit and [PeakEnd.lean](PeakEnd.lean) for strict unimodality. This supersedes the computational qualification on the enumeration and asymptotic results in [15-lineage](../15-lineage/README.md). It uses that directory's proof of the physical parity update and its abstract definition of tree matching.

## What is sampled

Start with the constant one frame. Sweep the three axes in fixed order, recording the source parity before each binary cut. The target is the next axis modulo three in the forward model and the previous axis in reverse. A sweep has eight equally likely addresses. Sample one of the $8^n$ addresses at sweep $n$. Its type is the entire future tree of emissions. The ordered observer distinguishes the two daughters. The exchangeable observer allows an independent swap at each fork, retaining phase and emission.

A type is live if some future emission is nonzero. Permanent silence is a property of all continuations. Silent descendants keep dividing. This deterministic model says nothing by itself about biological survival or differentiation.

| Routing | Phase states | Sweep boundary states | Silent boundary states | Ordered types | Exchangeable types |
| --- | ---: | ---: | ---: | ---: | ---: |
| Forward | 2,883 | 961 | 21 | 367 | 45 |
| Reverse | 696 | 232 | 0 | 20 | 5 |

## Why these counts are exact

1. [Bits](Bits.lean) proves the packed update on three eight-bit fields agrees with the physical parity update. [Table](Table.lean) and [Trace](Trace.lean) verify the initial state, both successors of every row, a strictly earlier parent of every other row, and a permutation in strictly increasing key order. Closure excludes missing states, parent descent excludes unreachable ones, and the sorted keys exclude duplication.
2. [Types](Types.lean) checks a quotient map in both directions. Equal labels give a bisimulation. Conversely, a coherent matching implies agreement of every finite signature. A checked strict ordering of the final signatures separates different labels. Modular signatures can collide in principle. The proof verifies separation for the actual tables, without a collision assumption. Representatives ensure every claimed label occurs.
3. [Link](Link.lean) connects arbitrary sweep addresses to the original grid. [SilentRecord](SilentRecord.lean) proves the sink label is equivalent to permanent silence, including the reverse case where the sentinel is outside the state set. [Census](Census.lean) identifies the real recurrence with literal filtered address counts. [LineageProof](LineageProof.lean) counts silent rows before quotienting.

## Growth and entropy

Write $M_n$ for the number of live addresses, $q_n=M_n/8^n$, and $H_s(n)$ for population Shannon entropy in bits, with $s$ specifying the observer. The forward model has one common growth rate satisfying

$$7.88607386207\le \lambda\le 7.88607386208.$$

The endpoints are exact rational bounds on the limiting rate. They do not assert that every finite ratio lies in this interval. Lean proves all of the following, with positive real constants $C$ and $D_s$.

$$M_n/\lambda^n\to C,\qquad M_{n+1}/M_n\to\lambda,\qquad q_n\to0.$$

$$H_s(n)\to0,\qquad H_s(n)/(n q_n)\to\log_2(8/\lambda),\qquad H_s(n\mid\mathrm{live})\to D_s>0.$$

The two population entropies therefore have the same leading term. The conditional laws retain a distinction between the observers. For reverse routing every address is live. The limiting ordered weights are eight copies of 2 and twelve copies of 1 divided by 28. Their projection has weights $(8,8,4,4,4)/28$. [RealBits](RealBits.lean) proves convergence of the entropy difference to exactly two bits using the stationary law, the projection and the real logarithm of the power-product identity.

### Proof strategy

The operator $T$ adds a terminal test over the eight daughters with multiplicity. The witness generator supplies a positive integer test $h$ on live states and zero at the sink. [Signals](Signals.lean) and [Mono](Mono.lean) check coordinatewise bounds on $Th/h$, seven-step paths from the frame and four-step paths back. The proof uses these inequalities and paths. It does not assume how the candidate test was found.

Let $U_t=T^t h$. For any other nonnegative test vanishing at the sink, trap $T^t f$ between $aU_t$ and $bU_t$. Positivity propagates the interval. Every live type returns to the frame in four sweeps, so each of the two residuals at time $t+4$ contains at least the frame residual at time $t$. Conversely, seven-step reachability and the upper growth bound give $U_{t+4}(i)\le8^{11}U_t(0)$. Whichever residual is larger at the frame allows the interval to shrink by at least the fraction $1/(2\cdot8^{11})$. This conservative estimate suffices for a summable error bound.

[Squeeze](Squeeze.lean), [Narrow](Narrow.lean) and [Ratio](Ratio.lean) formalize the interval argument and summability of the successive logarithmic errors. The latter yields a positive asymptotic amplitude. [Population](Population.lean) transfers the limit to counts and conditional probabilities. [Survive](Survive.lean) proves positivity using reachable distinct bins. [Distribution](Distribution.lean) splits entropy into binary entropy of $q_n$ plus $q_n$ times conditional entropy. The leading term comes from $-q_n\log_2 q_n$. The silent term is at most $q_n/\log 2$ and conditional entropy has a finite limit. Neither can affect the normalized limit.

## How the finite peak proof reaches the infinite tail

The earlier histogram files gave exact arithmetic comparisons on supplied bins. This supplement proves that those bins arise from the certified graph, then converts the comparisons to inequalities for the real-valued entropy used in the limit theorem.

* [Encode](Encode.lean) proves separate recovery of each coefficient of a nonnegative integer combination of radix powers if total mass is below the radix. [Push](Push.lean) applies this with 56 bits per bin. Through sweep 18 the mass is at most $8^{18}=2^{54}$. Consequently there is no carry into another bin. The theorem `forwardDot` proves equality with the graph recurrence for **every** natural-valued terminal test on that horizon.
* [Witness](Witness.lean) supplies 18 checked vector transitions and 18 joint checks of the ordered and exchangeable histograms. [Reindex](Reindex.lean) proves the regrouping and permutation rules and justifies dropping zeros and rescaling to mass $8^{17}$. [Matching](Matching.lean) identifies the resulting distribution with the original definition that lists silence separately. [Early](Early.lean) lifts the 34 old adjacent comparisons to real entropy. The comparisons require no approximate logarithms.
* [Tail](Tail.lean) checks that at sweep 17 silence outweighs each live bin, with either observer. Each ordered live count increases by a factor at most $799/100$ in the next step. Applying the same inequality to arbitrary nonnegative future tests vanishing on silence propagates the bound forever. Each live bin therefore loses probability and the silent bin strictly gains probability. [PeakEnd](PeakEnd.lean) sums tangent inequalities for $-x\log x$, with a strict inequality at the silent bin. This proves strict descent at every remaining step.

The exact results are the maximizing sweeps, rate interval and limits. Decimal estimates of the peak heights and the limiting live-only entropies in the previous note remain numerical. The proofs concern the specified three-dimensional frame and parity readout. They do not assert unimodality for every directed graph.

## Reproduction

There are 285 distinct new proof roots across two exports. The [main manifest](all.roots) lists 138 and the [peak manifest](peaks.roots) adds 147. These include supporting lemmas and finite certificates. Both exports have overlapping dependencies. [Build receipt](evidence/build.txt) and [checker receipt](evidence/all.txt) record module and tool hashes, version, exported statements, transitive axioms, export digest and checker exits. The supplement has its own [build log](evidence/peak-build.txt) and [kernel receipt](evidence/peaks.txt). The only axioms in either export are propext, Classical.choice and Quot.sound. No native proof evaluation is needed.

Use Lean 4.37.0, the supplied Mathlib manifest at revision b19a33db3379b26e9dd8e640ee93c4f0548fca0a, Python 3.9 or newer, Bash and shasum. The checker tools under the Lean prefix are listed in the build receipt. From this directory, with the sibling projects in the same checkout, run the following.

```bash
lake exe cache get Mathlib.Analysis.SpecialFunctions.Log.NegMulLog Mathlib.Analysis.SpecialFunctions.Pow.Asymptotics Mathlib.Tactic.FieldSimp Mathlib.Tactic.Linarith Mathlib.Tactic.Ring
bash verify.sh
bash verify-peaks.sh
python3 check-receipts.py
```

An existing pinned cache can be reused by passing its absolute packages directory to both shell scripts. Each script verifies dependency revisions, compares regenerated witnesses byte for byte, builds from source in a fresh directory, replays modules, inspects every declared root and checks the proof export. The proof exports stay under the ignored .runs directory. The code generator and the earlier Python tables are sources of candidate witnesses. Their output must satisfy the Lean predicates.

[Reject.lean](Reject.lean) records nine executable negative controls, including a missing state, an incorrect parent, an altered label, a false growth bound and a missing descendant. [All nine were rejected](evidence/controls.txt). These diagnostic checks are outside the 285 roots. To rerun them, execute `lean -DwarningAsError=true --run Reject.lean` with the built modules through Early on LEAN_PATH. The receipt checker validates file digests, root names, axiom coverage and exit records. Only the shell scripts replay the proofs.
