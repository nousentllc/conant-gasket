# Corner estimate and the absolute survival threshold

I checked the proof labelled `reach` in [the complete paper](../0-paper/conant_gasket_complete.tex) and the quantitative deduction in [Rates.md](../8-independent-review/Rates.md) (blob `cfe2804557043d66eaa0f3fff7a816009ef83681`). I find no counterexample to the corner argument. Its conclusion **as stated** controls only a ratio. The absolute estimate used in the rate argument also follows if the preceding one-dimensional, algebraic and operator lemmas hold. The following details repair two omissions in the proof. They handle possible cancellation at the diagonal and the very large exceptional components before the killing word has finished.

## Projection and transport

Write $w(i)=\binom i2$, $K_d=J_e^xJ_f^y$, $E_d=T_d-K_d$. For a scaled array $u$, let $C_k u$ be the coefficient of $b_k(y)$ restricted to $x$ indices $i\le k$. Let $G_k u$ be the coefficient of $b_k(x)$ restricted to $y$ indices $j<k$. The strict inequality assigns the diagonal once. Uniformly for $k\ge R-4$,
$$
 \|C_kT_du-J_e C_{k+1}u\|,\quad
 \|G_kT_du-J_f G_{k+1}u\|\le \epsilon_R\|u\|,\qquad \epsilon_R\to0.
$$
Indeed $E_d$ is compact in the manuscript's coordinate sense. Also $J_e$ differs from the backward shift by a compact operator, by the basis estimate. The coefficient at index $k$ of $J_f$ therefore extracts input index $k+1$ up to a uniformly small error. On the other axis the backward shift exactly commutes with moving the truncation boundary down by one. The commutator error for its compact remainder is uniformly small in operator norm, both on high inputs and high outputs. This argument applies also to the strict boundary. By the ultrametric inequality, iterating the display for any number of steps above the cutoff costs only $\epsilon_R\|u\|$, with no factor for time.

Use $\eta=F_{(0)}+F_{(1)}(1-1/x)$ on each column, likewise on rows. This projection and its complement are contractions, and $s=F-\eta$ has exactly the quotient norm. After splitting, $s$ need no longer have the original degree bound. The extra tail for a line of index $l>R$ has norm at most $2^{-w(l)}\|\eta_l\|\le2^{l-w(l)}M$. Thus in the sum $u_*$ of the corner and all $s$-lines,
$C_{n+1}u_*=s_{n+1}+o_R(1)M$ and likewise for rows. Here and below errors are bounds in norm. The estimate also controls leakage from opposite lines.

## Why the large components cannot erase the witness

Use the exact expansion for a killing word of length $h$,
$$
 T_h\cdots T_1=K_h\cdots K_1+
 \sum_{i=1}^h T_h\cdots T_{i+1}E_iK_{i-1}\cdots K_1 .
$$
The first product kills each exceptional line exactly. Before insertion $i$, the high axis of a line initially at $l$ has support at indices at least $l-i+1$. On this support $E_i$ has norm at most $2^{-(l-i)}$ for $i\le l$, by the two individual bounds in the sizes lemma. For $i>l$ use contraction. Thus the entire state after the word has norm at most $2^h\max(m,M)$, for any length. Simply discarding the errors of $J_fb_l$ *before* a kill, without this extra factor, would not suffice.

For $h\le4$ the high-axis product before insertion is $b_{l-i+1}+o_R(1)$ with the same lower support bound. The fast formula and the last estimate give, on a column,
$$
 E_iK_{i-1}\cdots K_1(\eta_l b_l)
 =2^{l-i+1}\iota_{e_i}(J_{e_{i-1}}\cdots J_{e_1}\eta_l)b_{l-i+1}
   +o_R(1)M .
$$
The row formula has the stated factor $3/2$, since $\lambda b_{l-i}=2^{l-i}b_{l-i+1}$. All these inserted terms have norm at most $16M$. Their low-axis factors belong to fixed finite-dimensional spaces with uniformly small high tails after normalization. Transport the projection at the final index $k=n+1-h$ back to insertion $i$, where its index is $n+1-i$. Only $l=n$ contributes on that axis. An opposite line contributes only its small high tail. Transport on $u_*$ works as above since $m<M$. This proves $C_kT_h\cdots T_1u=S_h+o_R(1)M$ for the displayed recurrence in the manuscript, or its row counterpart. Even when $k\le R$, the original corner cannot cancel this contribution, since its projected starting index would have been $n+1>R$.

The six-word lower bound should be read for the **joint map**. One coordinate alone can have kernel. If the injective joint map were not bounded below, take unit inputs with outputs tending to zero. For one coordinate the shift of finite length on the quotient is a backward shift on the tail, up to a compact remainder. Pass to a subsequence on which this remainder, the two exceptional parameters and the finitely many discarded coordinates converge. The entire inputs then converge in norm to a unit vector in the joint kernel, a contradiction. In the reflection step the reflected $S_i$ has sign $(-1)^i$ and the initial exceptional input is negated relative to the reflected $s$.

Consequently the selected word has probability at least $4^{-4}$. Subsequent transport, if needed, has error at most $16\epsilon_RM$ and the one-dimensional lemma supplies success probability $c_1$. The achieved corner mass is at least a fixed multiple of $M$. In the other case $m\ge M$, normalization to $m=1$ bounds each coefficient of index $l$ by $2^l$. A diagonal limit may be only a formal series. This suffices for the algebra lemma. The bounded killing word therefore supplies a fixed multiple of $m$ with fixed positive probability.

## Consequence and scope

The two cases supply a fixed absolute multiple of $\max(m,M)$ as well as a fixed ratio. A normalized unit coefficient within index $N$ implies $\max(m,M)\ge2^{-N}$. The uniform positive threshold on the resulting class in step 3 of Rates follows by the stated compact-difference contradiction. At a fixed prefix $T$ the union bound costs at most $4^{|T|+2}$, independent of the threshold. The later stopping argument does not assume bounded valuation jumps. I found no additional error in it.

A scope warning for the separate zero-space certificate: $W^{16}$ cannot have rank one modulo two on **all** of the infinite weighted space. On $b_N(x)b_N(y)$ with $N$ sufficiently large, every fixed word of length $h$ gives $b_{N-h}(x)b_{N-h}(y)$ modulo two. The rank-one assertion must apply to the requisite restricted inputs or a justified bounded-support block. The [earlier restricted certificate](../8-independent-review/Vanishing-repair.md) addresses this separate step. The rate remains conditional on the independently established upstream results.
