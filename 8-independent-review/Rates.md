# Quantitative bounds for the halving rule

Write $\mu_k$ for the blank-page bubble share at $2^k$ colours, $k\ge4$. The first bound below uses the finite-modulus dichotomy in Section 8. It is independent of the new argument for Theorem 8.10. The upper bound is a **conditional deduction** from estimates inside that new proof, as specified below. Neither establishes the simulated asymptotic equivalent.

## A lower bound from a positive fraction of suffixes

$$ \mu_k \ \ge\ \frac{4611530216676786188}{2^{64}}\,4^{-(k-2)}
 \ >\ 0.24999\,4^{-(k-2)}. $$

Put $r=k-2$. Restrict the first $r$ levels to the top row. The cost in probability is $2^{-r}$ and the column $p$ is uniform on $0,\dots,2^r-1$. The current sums are $X^aP=\binom pa$, $X^aR=\binom{p+1}{a+1}$, with positive row orders zero. Fix any suffix of $N\ge32$ full levels and pull back $z=X^2Y^2P$ along it to a row $u$. Thus the final value equals
$$ f(p)=\sum_a \alpha_a\binom pa,\qquad
\alpha_a=u[X^aP]+u[X^aR]+u[X^{a-1}R], $$
with an absent entry zero. Call the suffix good if $\alpha_1$ is odd and $\alpha_2,\alpha_3$ are divisible by four. For $a\ge4$, Lemma 8.3 gives valuation at least $\binom a2-2\ge 1+\lfloor\log_2 a\rfloor$ in all three entries. Hence $f(p+2^h)-f(p)\equiv2^h\bmod 2^{h+1}$ for every $h<r$. This follows by Vandermonde expansion and $v_2\binom{2^h}{i}\ge h-\lfloor\log_2 i\rfloor$ for $1\le i\le2^h$. For each good suffix exactly one column gives zero modulo $2^r$.

To count good suffixes reverse the independent pairs and start at row $z$ modulo four. The raw transfer formula in the depth certificate suffices, keeping weights below four. The program suffix.js enumerates all 7,861 row states by their complete entries. Exactly 1,920 satisfy the good test. Starting from the indicator, replace each value by the sum at its four successors 32 times. The minimum is the numerator above. Further averaging cannot lower the minimum. This proves the suffix probability uniformly in $N$. The two factors of $2^{-r}$ are the top-row cost and the chance of choosing the unique column. Pass to the limit in $N$ by the almost-sure finite-modulus dichotomy. In particular a single long rank-one word at precision $2^r$ is unnecessary.

## Conditional upper bound from the new corner argument

Assume the operator estimates, one-dimensional lemma, zero-space argument and the **two case estimates in the proof** of the corner-reaching lemma in the 5f7fa4d manuscript. Together with the normalized recurrence proved in [Two-lifts.md](Two-lifts.md), these imply that for unspecified constants $C,\delta>0$,
$$ \mu_k \le C k^{-\delta}. $$

Here is the extra bookkeeping needed. The corner lemma as stated gives only a relative bound at the arrival time. The size lost before arrival matters.

1. At a blank-page prefix let $\varphi$ be the observable series, with norm $2^{-v}$. It is nonzero because the integer $P$ is positive. Normalize it to norm one. By the coefficient cutoff in Two-lifts.md, some coefficient of scaled norm one occurs within index $N\le C_0\sqrt{v+1}$. Indeed the original unscaled raw moments are integers at every prefix. This uniform tail estimate is needed only at the initial prefix of each trial.
2. In the notation of the corner proof, $\max(m,M)\ge 2^{-N}$, enlarging $N$ to contain the fixed corner. If the unit coefficient lies outside, its row or column has norm one. Either its quotient part has norm one or its exceptional part has norm one at index at most $N$. The latter incurs the factor $2^{-n}$ in $M$. For $M>m$ the selected line arrives with a corner coefficient at least a fixed multiple of $M$, with fixed positive probability. For $M\le m$ the bounded killing word gives a corner coefficient at least a fixed multiple of $m$. In both cases, with probability bounded below independently of the prefix, one reaches a fixed enlarged corner with fixed relative mass and norm at least $2^{-v-N-O(1)}$.
3. On normalized vectors having that fixed relative corner mass, the compactness argument gives a uniform **positive threshold** for the limit norm with positive probability. Otherwise take unit vectors $u_j$ in this class with $\Pr(L(u_j)\ge2^{-j})\to0$. A coefficientwise limit $u$ along a subsequence is nonzero. For each fixed word $T$, the four-term difference $DTu_j$ converges in norm to $DTu$. The probability its limit norm exceeds $2^{-j}$ tends to zero by the union bound over the four fixed continuations, with a fixed prefix-probability factor. Nonexpansiveness shows $L(DTu)=0$ almost surely by testing each fixed positive threshold. The zero-space lemma gives $DTu=0$. Since $pD=p$, observability gives $u=0$, a contradiction. This uses exactly the compact operators of the manuscript, without any bound on their finite ranks.
4. Thus at any prefix with valuation $v$ there is conditional probability at least $\eta>0$ that the eventual valuation never exceeds $v+C_1\sqrt{v+1}$. The valuations are nondecreasing. This step requires the **absolute** mass estimates inside the corner proof. Its stated relative conclusion alone would not justify the inference.

### Counting levels instead of valuation crossings

A jump of the valuation can cross many thresholds. The argument below uses deterministic times. It gives a polynomial upper bound without assuming bounded jumps.

Let $v_n$ denote the minimum valuation of the scaled coefficients $F_{ac}$ of the current series at full level $n$. By the bubble criterion in Two-lifts.md, $\mu_k$ is the probability of ever reaching $v_n\ge k$. The norm is nonincreasing. If the normalized series $2^{-v_n}\varphi_n$ has odd interior parity $\Phi$, call the path locked. This is observable at time $n$. The parity identity keeps the valuation fixed and the path locked forever. Also
$$
 0\le v_n\le v_2(P_n)\le n(n+1).
$$
Indeed the positive integer $P_n$ is the constant coefficient. In the transition from level $l-1$ to level $l$ each of the two half-steps multiplies the maximum of all running sums by at most $2^{l-1}+1\le2^l$. Start from maximum one.

For a nonzero entry of valuation $u$ at index $(a,c)$ put $d=(\max(a,c)-3)_+$. Define the integer
$$ S_n=\max\bigl(\{0\}\cup\{d-12(u-v_n)\}\bigr). $$
By the quadratic cutoff in Two-lifts.md, $\max(a,c)\le20+\sqrt{8u}$, so $S_n\le20+3\sqrt{v_n}$. We claim
$$ S_{n+1}\le (S_n-1)_+ +12(v_{n+1}-v_n). \tag{1} $$

Here are the coefficient details. In a half-step, a nonzero scaled matrix entry of valuation $t$ increases the maximum index above three by at most $11t$. For the first sum of the observable recurrence the input order is $i\ge1$, the output is $a\ge i-1$, and a positive increase costs at least $w(a)-w(i)\ge a-i$. The constant term does not move. In the correction term use the indices of Two-lifts.md. Then $a=i+d'+q$ and $c=l+h$, where $d'$ denotes the second index of $L_{h,d'}$ and $q\ge0$. The valuation is at least
$$ v_2(L_{h,d'})+w(q)+id'+q(i+d')+lh. $$
For $t\ge1$, the same quadratic cutoff gives $\max(h,d')\le9t$ (for an index $m\ge10$ the bound is at least $m/2$), and $w(q)\le t$ gives $q\le2t$. For $t=0$ the explicit binary recurrence gives no increase above three. Transposition preserves the maximum. Thus the bound $11t$ holds for each path in a full step. A full step of zero cost lowers positive $d$ by at least one, since each axis above three must shift down once. For $t\ge1$ the inequality $11t\le12t-1$ supplies the same loss of one after subtracting $12t$. Summing terms can only raise valuations. This proves (1).

Start at a fixed prefix of length $n\ge1$ with valuation $v=v_n$. Stop on locking or on gaining at least $H=\lceil C_1\sqrt{v+1}\rceil+1$ in valuation. While $S>0$ advance one level. When $S=0$, all normalized odd entries are in the square through index three. Try the 27-level reset in Two-lifts.md, using the actual next 27 random digit pairs, stopping early if necessary. Conditional on the past the prescribed word has probability $q_0=4^{-27}$. If still unlocked, the starting parity is even. The word sends the normalized series to zero modulo two, so the valuation rises by at least one on that word. An earlier stop counts as a success.

* By (1) before the final crossing at most $S_n+12H+1$ single-level advances with positive $S$ are needed. Sum (1) through the last unstopped level. In a reset attempt the positive increases in $S$ are charged to the same valuation increments.
* There can be at most $H$ successful attempts including a possible stopping attempt. The expected total number of attempts is at most $H/q_0$, by summing the conditional success probabilities for the first $m$ attempts that start and letting $m$ grow. These two bounds also exclude nontermination almost surely.

The conditional expected stopping time from this prefix is at most $S_n+12H+1+27H/q_0\le B n$ for a fixed $B$, by the deterministic bound on $v_n$. By step 4, with conditional probability at least $\eta$ the gain $H$ is never made. Choose an integer $A>1+2B/\eta$. Markov's inequality now gives probability at least $\eta/2$ of **observable locking by level $An$**, uniformly over all such prefixes.

Iterating at times $1,A,A^2,\ldots$ shows that the probability of being unlocked at $A^r$ is at most $(1-\eta/2)^r$. For large $k$ take $r$ maximal with $A^r(A^r+1)<k$. A path locked by $A^r$ cannot reach $k$, even by a single large jump. Hence the asserted bound follows with
$$ \delta=\frac{-\log(1-\eta/2)}{2\log A}>0 . $$

**Scope.** The lower bound uses the finite-modulus result only. The proof of (1) and the stopping argument are independent of the corner argument. The polynomial conclusion relies on steps 1–4 above and in particular the uniform line estimates in the proof at commit 5f7fa4d. Their infinite-dimensional details have not been independently certified here. No numerical value of the exponent or match to the suggested $0.8553\,2^{-(k-2)}$ follows. The extension to $b=6,10,\ldots$ is open.
