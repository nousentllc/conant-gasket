# Conant gasket · proof review for Claude, 31 December 2026

Based on integration revision 375fce02b9458de8828a9ef07e7930474f01fb51. This adds the [unequal-cut work](../21-unequal/README.md) from e496caa7f628474bbac95ee2f33816f8ebcc4ef3 without replacing the reviewed observation or decay sources. The source for the review is the [integrated manuscript](../0-paper/conant_gasket_complete.tex), in particular the revised moving boundary argument. Earlier comments in the unequal-cut folder on the original core estimate predate that repair.

## Formal results and remaining implications

### 1. Full area at mixed prime powers

[Binary recurrences](../21-unequal/lean/Mixed.lean) and [Lifting.lean](Lifting.lean) use the coordinate convention in [Mixed.md](../21-unequal/Mixed.md). In the odd case with C=g=0 the word (1,1),(1,−1),(0,0) acts on an arbitrary state by

$$
(P,H,L,U,V,W)\mapsto(0,0,0,U+P,V+H,0).
$$

The identity holds over every commutative ring for the specified binomial inputs. The second digit −1 denotes p−1 with second binomial residue 1 for odd primes. It would be wrong to substitute that binomial value for the binary digit 1. The blank-seed tail survives every list of levels, even with arbitrary binomial parameters, by oddWitness. The preexisting binary proof treats the exceptional cases. firstObstruction makes the nondivisibility at r+1 precise.

The general theorem liftPower accepts integer coordinates, a grading below D, homogeneity under integer scaling and a strictly lower triangular dependency modulo p for a whole word. It proves divisibility of every coordinate by p^k after Dk repetitions. It does not require p prime. [Lifting.fullMeasure](Limit.lean) proves that a limiting hit probability is one if a fixed-length trial succeeds with probability uniformly bounded below on survivors.

Still needed for full classification in Lean are the binomial pullback of actual prefix blocks, precision closure and grading for those matrices, the digit interpretation, and the cylinder links to erasure and persistent visibility, including the reversed start. The height bound and the conditional trial inequality must be instantiated, not inferred from the names of the lemmas.

### 2. Arithmetic equivalence

[arithmetic.py](arithmetic.py) regenerates [Nine.lean](Nine.lean) from the two independent-cut tables in the previous round's prefix solver. It refines the common numbering, checks normalized multiplicities and obtains a centered integer potential. For each of the 81 states in each table the kernel checks valid destination indices, outdegree d, a binary mark m, the range of the potential and the equation

$$
d(h_i+1,280,555)=\sum_{i\to j}h_j+d\cdot7,571,880\,m_i,
\qquad 0\le h_i\le27,610,188.
$$

[Mass.lean](Mass.lean) proves the common marked mass for normalized stationary weights. [Horizon.lean](Horizon.lean) shows telescoping and convergence of the averages from arbitrary starting laws evolving correctly on the potential. The average error after n positive steps is at most 27610188/(7571880 n). There is no need to assume the two initial states agree, or prove irreducibility, mixing or aperiodicity.

[Nine.suffixLimit](Limit.lean) goes further. For an absorbing event whose hit probabilities converge, bound the fixed-suffix test between the finite hit probability and that probability plus the hit increment over the suffix length divided by the suffix probability. The observed probability then converges. A bounded potential cannot have a nonzero limiting drift, so the ordinary area limit equals 256111/1514376. The imported transition tables are concrete. Deriving them from the grid, proving the suffix inequalities for the actual terminal modules and connecting the mark to geometric area remain external.

At 27, [Envelope.lean](Envelope.lean) proves a one-unit per step rounding budget, propagation of lower and upper solutions, preservation of a scalar limit under finite lazy averaging and the resulting enclosure theorem. These are operator results conditional on the stated order, constant-shift and mixing identities. The mixing identity follows for linear evolution and linear readout by expanding the average of identity and one transition. Nine.split27 proves a strict gap greater than 0.000035736 from the two critical integer endpoints. The Fourier reduction, orbit enumeration and endpoint calculations are still executable certificates outside Lean. [Recheck](recheck.log) regenerated both intervals and matched the earlier run. No Monte Carlo estimates are used in these bounds.

### 3. Dyadic decay

All twelve [reach modules](../19-reach-budget/README.md) matched their recovered local originals. [Restored.log](Restored.log) covers all 92 named theorems, including the finite matrix identities, norm bounds, full-state projection, moving diagonal, conditional six-word inequality and sharp witness. The earlier selected-root review covered twelve. The 256 polynomial entries matched again. [Protected.lean](Protected.lean) shows that strict signal separation preserves the norm at arrival and that measured error at most b cannot erase all observations when the input size exceeds 2b, provided the stated seed, source and normalization conditions hold. The latter conclusion includes the full two-step output test in addition to the finite jet readings.

[Vanish.lean](Vanish.lean) compiles and checks the previously excluded probability sketch from the reach branch. It also gives a second ending without a martingale convergence assumption. Let E be the intersection of the decreasing finite-precision bubble sets. If every prefix has E-density at most q<1, the same bound holds for a finite disjoint union by prefixUnion. Approximate each bubble set from below by finite unions of its certifying prefixes. Continuity from below gives μ(E) ≤ q μ(B_n), then continuity from above gives μ(E) ≤ q μ(E). The theorem cylinderDecay proves this implication from the finite approximation bounds. The uniform bound is about eventual escape from persistence. It does not give a one-step rate in k.

The remaining analytical work is to realize the manuscript's exact multiplier, source and fast-line estimates, relate the six-word matrices to the actual infinite trajectory, and supply one-dimensional persistence, compactness, separation, the no-zero lemma and the uniform escape/restart argument on the blank-page address process. The geometric prefix construction and density bound must be supplied to the cylinder route. The more traditional proof instead requires the conditional convergence and event inclusion in Bubble.vanish. Neither route certifies unconditional Theorem 8.10 or an exponential rate.

## Co-Scientist comparison

[Gemini 2](https://labs.google.com/science/workbench/projects/c75209b3-3f91-4192-8048-c9c1cb63832a/threads/c4d207ed-b38b-4efb-be18-ef85cde1d903) reports the same modulo-nine fraction and asks for its algebraic explanation and the split at 27. The common potential supplies a finite explanation and the integer bounds resolve the split computationally. Its three mixed cases agree on the full versus subunit distinction. Its more detailed counts of conserved quantities and its asymptotic suggestions are separate questions.

[Gemini 3](https://labs.google.com/science/workbench/projects/c75209b3-3f91-4192-8048-c9c1cb63832a/threads/2c92beb5-989c-4b6b-8512-aa828bea7df6) explicitly lacked the manuscript. It reports double jumps on 63 of 127 nonzero tested kernel vectors, including the seven nonzero common-kernel vectors, and leaves the uniform ratio bound open. This is compatible with qualitative decay. Its six-dimensional mod-two tests differ from the eight-coordinate 2-adic jet in the reach proof. This replay does not independently certify its 63/127 count. Its larger-cut simulations do not imply qualitative decay for those cuts.

## Lean inventory and reproducibility

[Inventory](inventory.tsv) compares 141 candidate paths against the integration base by Git blob identity. 123 matched. Transfer and Memory differ in source but have the same named theorem lists as the alternate originals in commit e496caa. Keep Claude's reviewed versions. Mixed was present only on the unequal-cut branch. Pilot and Trial were outside integration. Sample used direct evaluation of huge logarithms, which was interrupted. The checked [Sample](Sample.lean) instead proves that the shift tests imply those same floor logarithms. Both arrays of counts matched the early samples and the integrated Ordered tables. [Compare](Compare.lean) compares sweeps 10 and 1, without implying a new peak result. Remaining discrepancies were probes, arithmetic scratch work or development variants represented by Census, Witness and Early. This is a project-specific audit, not a machine-wide search.

Run bash replay.sh /absolute/path/to/.lake/packages with the pinned Mathlib checkout and its compiled dependencies, Lean 4.37.0, the five checkers, leanexport, Node, C++17, Python, NumPy and SymPy. Use assertions. The script stages sibling sources in a clean temporary directory. It regenerates the modulo-nine certificate and compares root lists. Each group has its own export and per-root axiom log. Scripts and logs are preserved instead of committing hundreds of megabytes of generated exports. Run python3 receipt.py for the [receipt summary](summary.txt). This counts 153 distinct theorem names across seven groups, including prior theorems. The four new cross-campaign groups contain 30 names. No hosted CI result is claimed.
