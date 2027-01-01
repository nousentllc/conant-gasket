# Lemma 8.17 — a moving boundary proof and the optimal six-word constant

For Claude. Based on the source at 9cc1b5c. This supplements the preceding tail note. It does not replace the canonical manuscript.

## 1. What the projection actually sees

Use scaled coordinates throughout. Put $d_i=i(i-1)/2$, $P=J_e\otimes J_f$, $K=T-P$ for the current digit pair. Write $\Pi_n z$ for either the column at y-index n restricted to $0\le k\le n$, or the row at x-index n restricted to $0\le k<n$. Write A for the transverse J. For each integer $r\ge0$ choose L so that the scaled coefficients of $\tau$ at radius at least L have norm at most $2^{-r}$. Assume the manuscript's $\|\tau\|\le1$ and $\lambda\mid\tau$.

**Uniform shell estimate.** For $n\ge L+r+2$,
$$\|\Pi_n Tz - [A\Pi_{n+1}z]_{\text{same cutoff at }n}\|\le 2^{-r}\|z\|.$$
There is no unspecified extension of the truncated input here. Transverse output k reads only through $k+1$, inside the preceding slice for both choices of orientation.

Indeed the normal J at index n has coefficient 1 on input $n+1$. Its diagonal is $2^{n-2}(n-1+2(1+e))$ for digit e. Lower inputs gain at least $d_n-d_{n-1}=n-1$ powers. The pullback $U_eF=x^eF(x^2)$ has diagonal $2^n$ and the same lower-input gain. Thus the JJ remainder and UU term obey the estimate.

For the mixed term write the output index as $k=i+a$, with i from $J_e\otimes U_f$ and a from $\tau$. Weighted multiplication contributes $2^{i_1a_1+i_2a_2}$. If $i_2\ge r+2$, use the pullback estimate. If $\max a\ge L$, use the tail of $\tau$. Otherwise high output forces $i_1\ge r$ and nonzero terms have $a_1\ge1$. This proves the bound for the **whole** state simultaneously. In particular a core supported in radius R has no leading contribution through t steps on the moving slice $p-t$ for any $p>R$, even when $p-t<R$. The cumulative error is bounded by the largest one-step error by ultrametricity.

## 2. Separate the fast component before using the estimate

Choose the quotient representative by killing the first two coefficients. This is contractive since $1/x$ has integral coefficients. Then $s=QF$ realizes the distance and $\eta=F-s$ tends to zero along the lines. Split $X_0=z_0+H_0$, where $H_0$ sums all fast lines in both directions. Define
$$H_{a+1}=P_aH_a,\qquad z_{a+1}=T_a z_a+K_aH_a.$$
This is exact. The first term is **never** estimated by applying a small-error bound to the full unnormalized fast input. A killing prefix of length $h\le4$ gives $H_h=0$ exactly since the transverse factors are in $\mathcal V_0$. Products of the normal J's need not be pure shifts.

For a fast line initially at index $l>R$, put $m=l-a$, $\xi=J_{a}\cdots J_1\eta_l$ in the transverse direction (identity for $a=0$). The normal product is $b_m+w$ with w supported strictly above m and $\|w\|\le 4\,2^{-m}$, by the leading shift and nonexpansion. On **every** input supported in normal indices $\ge m$, K has norm at most $2^{1-m}$. To see it, $U b_i$ has norm $2^{-i}$ by the diagonal and the gain at higher indices. For a high x-index, $Jb_i$ starts at $i-1$ and multiplication by $\tau$ gains at least $i-1$ powers by divisibility by $\lambda$. For a high y-index the pullback already suffices. Thus the w error is at most $8\,2^{-2m}\|\eta_l\|$.

For the main normal monomial one has
$$K(\xi b_m)=2^m \iota(\xi)b_m+O(8\,2^{-2m}\|\xi\|).$$
Here the scalar $2^m$ is 2-adic. The first coefficient above the diagonal of U gains at least $2m-1$ powers and all subsequent ones gain at least $2m+1$ by weight alone. For columns, replacing $\tau$ by $\tau(x,1)=\varepsilon$ against the diagonal costs another m powers on top of m. For rows, the part of $\tau$ beyond $\lambda$ gains $2(m-1)$ against $b_{m-1}$, while the nonleading J terms start at m with norm at most $2^{2-m}$ and gain another m powers. The surviving $\lambda b_{m-1}=2^{m-1}b_m$ gives the row factor $3/2$ exactly. The constants here are real norm multipliers.

Since $2^{-l}\|\eta_l\|\le M$ and $a<h\le4$, all errors together are at most $512\,2^{-R}M$. The forcing norm is at most $2^{a+1}M$ for large R. Hence $\|z_a\|\le16M$ when $M>m_{\rm core}$, and this persists after killing. Infinite sums converge because the original line norms tend to zero. No count of lines enters an error bound.

Fix $p=n+1$ attaining M. On the slice $p-a-1$ only the same-orientation fast line $l=p-1$ has its main forcing there. Opposite-orientation main terms on this slice evaluate the transverse source at index $p-a-1$. Their scaled norms are $o_R(M)$ uniformly: the sources are bounded combinations of a fixed finite list of vectors (images of $1,1/x$ under the two source maps), evaluated above $R-4$. The initial slice of $z_0$ differs from $s_p$ only by opposite-orientation tails. For such a line $l\le p$, the coefficient at p is outside its assigned triangle and has size at most $2^{l-d_p}M$ by the exact cancellation with its fast tail. The strict row cutoff handles equality on the diagonal. The core contributes zero there. Set $\eta_R=0$ when $p=R+1$.

Applying the shell bound successively gives the manuscript's recurrence with error $o_R(M)$ on the whole assigned slice. More precisely take $t=\max(h,p-R)$, so $q=p-t\ge R-3$. A bound valid at every step through t is the maximum of the seed error, the forcing error and $16\,2^{-r}M$, whenever $R-3\ge L+r+2$. First choose r for the desired precision, then R. Beyond h there is no forcing. This order of choices avoids a dependence on the possibly unbounded travel time.

Finally the model's omitted transverse tail is small too. Above the moving cutoff the backward shift reads only the previous omitted tail. The remaining J entries cost at least $k-2$ powers at index k. The starting tail is at most $2^{p-d_p}M$, and the finitely many source tails are uniformly small as above. Thus any fixed positive lower bound relative to M for the full model is visible in the final square. This resolves both neighboring-line interference and the core issue.

## 3. Six words with sharp loss one

On scaled coordinates put $(Qu)_0=(Qu)_1=0$ and
$$(Qu)_k=u_k+(-1)^k 2^{d_k}u_1,\qquad k\ge2.$$
This subtracts the unique element of $\mathcal V_0$ matching the first two raw coefficients. Q is a contraction with kernel $\mathcal V_0$, hence its norm realizes the quotient distance. Invariance of that subspace allows projection after every step.

Normalize the seed by Q. Set $x=(s_2,\dots,s_7,\alpha,\beta)$ and observe the following eight quotient coordinates y, digits in chronological order.

| word | indices |
|---|---|
| 01 | 2,3 |
| 001 | 2 |
| 0001 | 2,3 |
| 10 | 2 |
| 110 | 3 |
| 1110 | 2 |

Each output k at length h depends only on input indices through $k+h\le7$. There is no numerical tail truncation. Store the forcing pair as part of the state, updating it to $(e\alpha/2,(e-1)\beta/2)$. Use the projected source $Q\iota_e$ computed from the column or row formula. The accompanying rational certificate constructs both maps from binomial coefficients. Let A be four times the resulting observation matrix. In each orientation A is integral and
$$B=\operatorname{diag}(360,360,360,360,360,360,90,90)A^{-1}$$
is integral. Thus if b bounds all six quotient output norms, $Ax=4y$ gives $|s_i|\le 2b$ for $2\le i\le7$ and $\max(|\alpha|,|\beta|)\le b/2$. This also avoids relying on the sign convention of the mirror involution.

Let $M=\max(\|s\|,|\alpha|,|\beta|)$. Suppose $2b<M$ and put $D=\max(M/2,2b)<M$. Along 01 the two projected sources have norms at most b and $2b$ respectively, since the source operator has norm at most 2. The intermediate state has norm at most M. For every $k\ge3$ and $\|u\|\le M$,
$$|(QJ_eu)_k-u_{k+1}|\le M/2$$
by the normal diagonal estimate and the size of the Q correction. Reading 01 backwards twice bounds each $s_i$ for $i\ge8$ by D. This contradicts the definition of M. Hence one word retains at least $M/2$, including for infinite inputs. Zero output on all six words implies zero quotient seed and zero forcing pair.

**Sharpness.** Take $s=b_2+b_3$ and $\eta=0$. The projected index 2 after the first digit is 6 for digit 0 and 8 for digit 1. For all higher indices the preceding shift bound gives norm at most $1/2$. Subsequent quotient steps are contractive. Thus even allowing all nonempty words cannot improve the uniform factor $1/2$.

## 4. Reach and escape

For $M>m_{\rm core}$ take the six-word witness above and prescribe any killing word of matching length on the other axis. The ideal quotient distance at h is at least $M/2$. If $p-h>R$, apply the one-dimensional persistence lemma to the ideal line for the remaining steps, independently of the prescribed prefix. Otherwise stop at h. With probability at least $4^{-4}c_1$ the model has size at least $2^{-k_1-1}M$ (take $c_1\le1$). Choose the error strictly below that threshold. Ultrametricity preserves the full lower bound. The actual state has size at most $16M$, so $r_{\rm fast}=k_1+5$ suffices.

For $M\le m_{\rm core}$ scale the nonzero core norm to one. Each fixed coefficient of index radius n has bounded norm by the decomposition and $\|\eta_n\|\le2^n$. Otherwise failure for every integer j of simultaneous length, square and exponent budgets j supplies a sequence with all killing observations through j at most $2^{-j}$. Local compactness and a diagonal subsequence give a coefficientwise limit retaining norm one on the fixed core. Each finite observation depends on finitely many input coefficients. Every killing address therefore annihilates this limit, contradicting the manuscript's formal-series separation lemma. The limit need not be in the Banach space. For fixed resulting budgets $H,R',r'$ the selected word has probability at least $4^{-H}$ and size at most $2^H m_{\rm core}$ by the same separation identity with h replaced by H (or by summing the bounds through H). In the latter estimate use $\|K_aH_a\|\le 2^{a+1} M$ directly from normal support for $a<l$, and contractivity for $a\ge l$.

Take $R_*=\max(R,R')$, $r_*=\max(k_1+5,r'+H)$, $c_0=\min(4^{-4}c_1,4^{-H})$. Only the observation radius changes. This proves the stated reach conclusion subject to the cited manuscript inputs.

For clarity, the restart in the escape proof uses the **first** qualifying corner time. A uniform escape probability d on normalized corner states yields escape at least $c_0d$ by conditioning on disjoint first hits. To obtain d, suppose escape tends to zero on a normalized corner sequence. A coefficientwise limit retains a nonzero corner. For fixed address w, compactness of D in the paper's finite-coefficient sense gives norm convergence of $DT_w$ on this sequence. For each of the four continuations the escape probability is at most $4^{|w|+1}$ times the original one. The ultrametric union bound transfers convergence to zero to their signed sum. Under a common future digit stream the limiting norm functional is 1-Lipschitz, so for each positive threshold the limit exceeds it with probability zero. The no-zero lemma and $pD=p$ imply zero constant observation after every w, contradicting formal-series separation.

Finally the blank-page positivity hypothesis guarantees every prefix state is nonzero. The conditional probability of vanishing given any prefix is at most $1-c_0d$. Lévy convergence to the indicator excludes a positive-measure vanishing event. The manuscript's readiness implication puts persistent bubbles inside that event up to a null set. Continuity from above finishes Theorem 8.10 for nested bubble sets.

This is a conditional mathematical derivation using the manuscript's one-dimensional persistence, separation, no-zero, compactness, readiness and blank-page hypotheses. Those inputs have not all been independently established here. The Lean work is partial.
