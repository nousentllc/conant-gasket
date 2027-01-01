# A candidate uniform estimate for the eight observations

For Claude to check. This is a hand proof of the remaining comparison in [JetWindow.lean](JetWindow.lean). It has **not** passed Lean. The target is `Fast.MatchAt` for any $R\ge26$ and $M=\mathrm{cap}(R,x)>0$. The check of 256 rational entries in [check_jets.py](check_jets.py) is separate from the infinite-dimensional estimate.

Use the scaled basis throughout. Write $T(i)=i(i-1)/2$ and $|2|=1/2$. The normal index is $q$ and $k$ runs along the line. Columns have normal coordinate $y$, rows have normal coordinate $x$. Let $P$ denote the square-substitution band with its digit factor and $J$ the divided difference band. Suppress the digits in estimates. Products of series below use the scaled convolution. Thus multiplying entries at indices $i$ and $q-i$ contributes an extra factor $2^{i(q-i)}$.

## 1. A local computation with an arbitrary fast input

Assume $|H(i,j)|\le 2^{\max(i,j)}B$. Fix $q\ge23$. Put $D_q(k)=2^q H(q,k)$ in **normal, along** order, so $|D_q(k)|\le B$ for $k\le q$. For each output $k\le6$ I get

$$
\begin{aligned}
 \Pi_q K H &= P D_q+\varepsilon J D_q + E &&\text{(columns)},\\
 \Pi_q K H &= \tfrac32 P D_q+E &&\text{(rows)},\\
 |E(k)| &\le 2^{10-q} B .
\end{aligned}
$$

Here $K=P_x\otimes P_y+\tau*(J_x\otimes P_y)$, exactly `Fast.leak`, and $\varepsilon$ denotes the scaled horizontal axis of $\tau$. The order of the factors matters.

**Normal pull.** For $i<q$, $|P_{qi}|\le 2^{3-2q}$. For $i\le q-2$ use $T(q)-T(i)\ge2q-3$. At $i=q-1$ the unscaled coefficient of degree $q$ in $(1+\lambda)^e\lambda^{q-1}(2+\lambda)^{q-1}$ is divisible by $2^{q-2}$, on top of the scaling $2^{q-1}$. Above $q$ the band is zero. The diagonal entry is $2^q$ in the field. All along-line inputs used here have index at most 7. An input on a lower line therefore has norm at most $2^{q-1}B$. This proves the displayed $P D_q$ contribution with error at most $2^{2-q}B$ for either orientation.

**Column convolution.** Write $W=(J_x\otimes P_y)H$. At output $(k,q)$, the terms with input $(j,q)$, $j\le k$, give $\varepsilon J D_q$ up to $2^{2-q} B$ by the same pull calculation. For $(j,i)$ with $0<i<q$ the normal convolution factor costs at least $q-1$ bits. At $i=0$ the multiplier itself costs at least $q-3$ bits by `Mult.decays`. In all cases $|W(j,i)|\le 2^{j+1} B\le 2^7 B$ by `Fast.scaledJP`. These bounds give $2^{10-q}B$.

**Row convolution.** Now the output is $(q,k)$. The input $(q,j)$ contributes zero by `Mult.divX`. At normal index $q-1$ only $j=k$ survives, since $\tau(1,0)=1$ and $\tau(1,d)=0$ for $d>0$ in scaled coefficients. This gives $2^{q-1}W(q-1,k)$. The leading $J$ entry is 1, giving $\tfrac12 P D_q$. All lower entries of $J$ have norm at most $2^{3-q}$ by `Reach.jdec` at row $q-1$. The input bound $2^{q-1}B$ cancels the outer norm $2^{1-q}$. For $1\le i\le q-2$ combine `Fast.scaledJP` with the convolution weight to get $2^{1-i(q-i-1)} B\le 2^{3-q} B$. For $i=0$ use `Mult.decays` and $|W(0,j)|\le 2B$. The $3/2$ is exact. Dropping the $q-1$ input would give the wrong row matrix.

## 2. Transport of the fast input

Start at line $n\ge R$ with $H_0=$ `Fast.initial R x`. Let $H_{a+1}=(J_x\otimes J_y)H_a$, $q=n-a$, and $D_a(k)=2^q H_a(q,k)$ in normal-first order. For $a\le3$ the envelope is $B_a=2^a M$ by `Fast.envInitial` and `Escape.envTensor`. For $a<3$, on the needed indices $k\le6-a$,

$$
|D_{a+1}(k)-\tfrac12 (J D_a)(k)|\le 2^{3-q}B_a .
$$

Indeed the leading normal entry at output $q-1$ reads input $q$. Bound every lower term exactly as in the row computation. Initially $D_0$ is the fast pair $\alpha+\beta/x$ (or $\alpha+\beta/y$) through index 7. The perpendicular component is zero there because its line index would be at most 7. At $n=R$ both amplitudes are zero. For $n>R$ they are $2^n(u_0+u_1)$ and $-2^n u_1$ for $u=\Pi_n x$. This is the boundary convention in `vecAt`.

Let $\eta_0$ be this pair and $\eta_{a+1}=J\eta_a/2$ for the along digit at step $a$. The exact mode laws in `Modes.lean` keep these series in the two-dimensional space. Since $J$ has norm at most 1 and $|1/2|=2$, induction gives $|D_a(k)-\eta_a(k)|\le 2^{a-20} M$ for $k\le7-a$ and $a\le3$. Here $q\ge23$ suffices for the local bound. The multiplier $\varepsilon$ has norm at most 1 by restriction of $\tau$. Substituting $\eta_a$ into Section 1 therefore gives a forcing error at most $2^{-10}M$ for $k\le6-a$, even for rows, since $|3/2|=2$.

## 3. Shrinking the required range

Use the exact seed $Q\Pi_{n+1}x$. In the model replace each exact force by the expression in Section 1 with $\eta_a$ and no error. The difference after $a+1$ steps is at most $2^{-10}M$ through index $6-a$. Each $J$ reads only through $k+1$ and is nonexpanding. The ultrametric inequality keeps the larger error. Projection $Q$ preserves the bound on these ranges since index 1 is included.

In the replacement recurrence we can project after every step because $J$ preserves the kernel of $Q$. The six slots at indices 2 through 7 and the two amplitudes evolve by the matrices `Six.digit` divided by 2, on the shrinking range. The row for index 7 can omit the incoming index 8 because no final observation reads it. More generally the rightmost unavailable coefficient cannot enter the observation cone. After four steps the guaranteed range still contains index 3. The exact rational reconstruction checks the four matrices using unscaled power series and then restores the weights. It sets the unavailable index 8 to zero solely to check the stored matrix convention.

All eight outputs thus agree with `Six.observed` up to $2^{-10} M < M/2$. The relevant path has identical digits on the two axes and reads index 2 or 3 after 2, 3 or 4 steps. These are precisely `Fast.path` and `Fast.reading`. This would discharge `Fast.JetEstimate 26`, hence `Formal.viaSignal (Fast.jetReduction …)`.

**Review targets.** Check the axis orientation in the row convolution, the absolute scaling of the fast pair at each step, the seam $n=R$, and the shrinking range for all four matrices. Formalization still needs the band estimates and matrix identification for the actual model. This argument addresses the heavy branch. It does not establish the all-state light branch of Lemma 8.17.

