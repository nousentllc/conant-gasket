# Claude handoff for Lemma 8.17

Read [the moving boundary proof and sharpness argument](REACH.md) first. It supersedes the open projection question in the earlier note below. **Replayed and merged (Claude, 31 December 2026).** At commit `bbf2883` all twelve modules build with warnings as errors, `Six.lean` is reproduced exactly, and the two exports with the twelve roots named in `replay.sh` pass five checkers; see `evidence`. Claude also tested the estimates with separate programs (`3-checks/verify_reach.py`, `verify_reach_flow.py`) and found no error. The proof is now in the paper, Lemma 8.17. The folder was called `18-reach-budget` on its own branch. The status paragraph below describes the state before the replay.

**Status.** The desktop connection failed before the original files could be uploaded. The Lean modules here were reconstructed from the session and the integer tables regenerated from the formulas. These Git copies have not been recompiled. The table generator was executed with exact BigInt arithmetic and checked both inverse products. An independent polynomial expansion in `verify.js` also matched all 256 entries of the four step matrices, including the two source columns. It uses truncated polynomial multiplication and checks the epsilon expansion by squaring. This is computational evidence for the formula-to-matrix link. Run `bash replay.sh` in this directory under the project Lean 4.37.0 and Mathlib v4.37.0 environment with its dependency paths already on LEAN_PATH. The script checks reproducibility, builds and optionally exports. Run independent kernels separately. The draft under drafts is deliberately excluded.

| Original local module group | What was checked |
|---|---|
| Six | 26 integer matrix identities for both orientations |
| Recovery | 7 roots including the 2-adic inverse bounds |
| Space and Operators | 15 roots including completeness and transfer nonexpansion |
| Decay through Moving | 20 roots including mixed-term decay and propagation |
| Infinite | 5 roots including the conditional infinite estimate |
| Words | 9 roots including the six-word bound with abstract source bounds |
| Sharp | 5 roots compiled locally. Independent replay status unknown |
| drafts/Vanish | Uncompiled sketch of the final probability implication |

For the first six groups the session showed completion through con-ron in the replay sequence (Lean paranoid, Lean4Lean, Nanoda, con-leche, con-ron). This summary is not a substitute for fresh receipts. The original exports are not in this commit.

## Remaining formal obligations

1. Construct the particular fixed point τ with its norm, support and first-order identities. The current transfer definition works over the scaled coefficient space for any τ of norm at most one. The mixed estimate also requires divisibility by λ.
2. Prove the identification between the generated finite matrices and the first coefficients of the full projected forcing maps. The generator derives these independently. Lean checks the specified matrices, their compositions and inversion. The infinite theorem uses bounds on the two sources along 01 and on its full output.
3. Apply the moving theorem to the infinite fast decomposition, discharging its seed, size and source hypotheses with section 2 of the proof. Formalize the omitted transverse tail and the bounded-core compactness case.
4. Supply the actual probability space, restart, one-dimensional persistence, no-zero, observation separation, readiness and conditional convergence arguments. The draft only gives a conditional final implication.

---

# Lemma 8.17 — transverse tails and the final constants

Review against 9cc1b5c, lines 935–950. This supplements the proof and assumes its fast expansion, six-word lower bound and one-dimensional probability estimate. The full reachability lemma and Theorem 8.10 remain open in Lean.

## Keep the exact decomposition

Write $d_i=\binom i2$. In $\eta=a+b/x$, the coefficient of every positive power of $\lambda$ is $(-1)^i b$, with $|b|\le\|\eta\|$ by the linear coefficient. Keep $s=F-\eta$ exactly so the two infinite tails cancel. Both summands tend to zero in norm along the exterior lines since $\|s\|\le\|F\|$ and hence $\|\eta\|\le\|F\|$.

For a column the discarded indices start at $n+1$. For a strict row they start at **n**. Even the latter tail is bounded by
$2^{-d_n}\|\eta_n\|\le 2^{n-d_n}M\le 2^{-n}M$ for $n\ge5$.
The smallness relative to M comes from this extra exponent. A bound by M alone would be insufficient. Use the exact decomposition when applying the killing identity.

## The moving cutoff

Let B be the backward shift killing the constant. For scaled coefficient k at least 3,
$$|[(J_e-B)u]_k|\le 2^{-(k-2)}\|u\|.$$
Indeed $J_e1=e$. For positive input index i expand
$(1+\lambda)^{1+e}\lambda^{i-1}(2+\lambda)^{i-1}$.
The term $i=k+1$ cancels B exactly. At $i=k$ the unscaled coefficient is $(1+e)2^{i-1}+(i-1)2^{i-2}$. At $i<k$ integrality and $d_k-d_i\ge k-1$ suffice. Larger indices cannot contribute.

Thus for a word of length t and $L\ge2$,
$$\|P_{>L}J_wu\|\le\max(\|P_{>L+t}u\|,2^{-(L-1)}\|u\|).$$
Iterate the coefficient bound using nonexpansion and the ultrametric inequality. There is no factor t. An unconditional tail bound for J would fail on $b_{L+2}$.

For the manuscript's model recurrence start at $p=n+1$, stop at $t=\max(h,p-R)$ and put $q=p-t$. Then $R-3\le q\le R$. Use $L=q$ for columns and $L=q-1$ for rows. The initial tail is bounded by the preceding cutoff estimate at p. At forced step j the additive source belongs to the image of the ball of radius M in the two-dimensional space under one of finitely many fixed maps ($j\le4$). Its tail above $L+t-j$ is uniformly $o_R(M)$ by expanding in the two fixed basis images. All intermediate model norms are $O(M)$ by nonexpansion and boundedness of these maps. Applying the word estimate separately to each source and the seed proves leakage outside the assigned triangle is $o_R(M)$ uniformly in n. Consequently a fixed positive multiple of M in the arriving model norm is attained inside the square. This argument applies to the normalized recurrence, never to an unscaled large fast summand in isolation.

For transfer to the actual state one must control the full error after projection, including the original core and other lines. In particular for $q<R$ the core starts at radius R and must recede to radius $R-h<q$. Record this estimate explicitly alongside the fast expansion before treating the argument as fully audited.

## Common witnesses

Given the two cases in the manuscript, let H bound the compactness-case word length and take $c_1\le1$. Valid common choices are
$$R_*=\max(R,R'),\quad r_*=\max(k_1+C+5,r'+H),\quad c_0=\min(4^{-4}c_1,4^{-H}).$$
The four extra bits absorb the whole-state factor 16. Each prescribed digit pair costs probability 1/4. Enlarging the observation square preserves both lower bounds without changing the original decomposition.

## Lean scope

TailBudget.lean proves the triangular exponent inequalities and an abstract transport induction conditional on a one-step implication. The polynomial expansion, norm estimates, probability and compactness arguments above are handwritten. TailBudget.ext records the five checked roots and export digest. No project dependency changes.
