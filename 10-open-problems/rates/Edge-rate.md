# A stronger lower bound from two edge strips

Let $\mu_k$ be the blank-page bubble share for halving with $2^k$ colours, and put $r=k-2\ge3$. Then
$$
\boxed{\displaystyle
 \mu_k\ \ge\ \frac{24\cdot650897815574571}{2^{54}}\,
 \frac{4^{-r}}{1+8\cdot4^{-r}}
 \ >\ 0.86717\,\frac{4^{-r}}{1+8\cdot4^{-r}} .}
$$
This improves the previous lower coefficient $0.24999$ by a factor exceeding $3.46$ asymptotically. The exponential order of the lower bound is unchanged. The number $0.86717$ belongs to a bound on the $4^{-r}$ scale. It is unrelated to the simulated coefficient near $0.8553$ on the $2^{-r}$ scale. This argument uses the fixed-modulus dichotomy and the weight lemma only.

## A two-bit saving

Set $t=r-2$. Force only the first $t$ row digits to be zero. After those levels the column $p$ is uniform on $[0,2^t)$ among the integers. As in [Rates.md](../../8-independent-review/Rates.md), pull the observation $z=X^2Y^2P$ backwards through any fixed suffix of full levels to get a row $u$. The final value is
$$
 f(p)=\sum_{a\ge0}\alpha_a\binom pa,\qquad
 \alpha_a=u[X^aP]+u[X^aR]+u[X^{a-1}R],
$$
where negative indices give zero. These identities follow from $P=1$ and $R=p+1$ along the top. The weight bound gives $v_2(\alpha_a)\ge\binom a2-2\ge3+\lfloor\log_2 a\rfloor$ for $a\ge5$. The finite check below gives $16\mid\alpha_3$ and $32\mid\alpha_4$ for every suffix.

Give a suffix zero score unless
$$
 4\mid\alpha_0,\qquad 4\mid\alpha_1,\qquad
 2\alpha_1+\alpha_2\equiv 8\pmod{16}.
$$
If these hold, its score is the number of $e\in\{0,1\}$ with $\alpha_0+e\alpha_1\equiv0\pmod8$. Each counted residue yields one root modulo $2^r$ in the specified interval. Indeed $8\mid\alpha_2$, and for every $h\ge1$,
$$
 f(p+2^h)-f(p)\equiv2^{h+2}\pmod{2^{h+3}}.
$$
The first two nonconstant terms give $2^h(\alpha_1-\alpha_2/2)$ at this precision. Higher terms vanish by Vandermonde's identity and $v_2\binom{2^h}i\ge h-\lfloor\log_2 i\rfloor$ for $1\le i\le 2^h$. Thus exactly one of the two extensions of each root gains the next bit. This also covers $t=1$, which needs no extension.

## A uniform score bound

The accompanying script uses integer half-step transfer rows, with the axes swapped after each step. At precision $2^h$ only coordinates of weight less than $h+2$ matter in the pullback of $z$. The input coordinate $X^iY^jP$ has weight $\binom i2+\binom j2$, and the $R$ coordinate has weight $\binom{i+1}2+\binom j2$. Every discarded path costs at least $h$ accumulated factors of two by the weight lemma. The transfer coefficients are computed by finite differences on a complete two-digit block.

1. Modulo 32 the checker constructs a 23-generator row module, checks that it contains $z$ and is stable under both transfers, then checks the two higher divisibilities on every generator. No stationarity or rank assumption is needed.
2. The score appears to require a walk modulo 16. Separate the **first four chronological half-steps** of the suffix. Write $c_a$ for the column vector giving $\alpha_a=u c_a$. For all 16 words $w$ of those four digits, the retained entries of $M_w c_2$ are multiples of four at precision 16. Thus the row for the remaining suffix modulo eight suffices, even for $\alpha_2$ modulo 16. Coordinates omitted modulo eight have row entries divisible by eight. The terms $\alpha_0,\alpha_1$ need only precision eight.
3. Enumerate the 1,739,517 reachable rows from $z$ modulo eight under the two reversed half-step choices. Sum the score over the 16 words for each row. Multiply these integer sums by $2^{50}$, then 90 times replace each entry by the floor of the mean of its two successors. The minimum is $650897815574571$. Rounding down preserves a lower bound. Further true averages cannot decrease the minimum. Since reversing independent fair digits preserves their law, the expected score for every suffix of at least 47 full levels is at least $b=650897815574571/2^{54}$.

The strip has probability $2^{-t}$ and each counted root costs $2^{-t}$ conditionally. Taking the suffix length to infinity by the finite-modulus dichotomy, the probability of success **and** membership in this strip is therefore at least $b4^{-t}$.

## Count the rotated copy without double counting

Impose an initial zero column half-digit. At the resulting origin both inclusive sums are again one and all strict sums are zero. After transposition this is the same blank origin for subsequent half-steps. Ordinary bubble membership at some level is unchanged by switching the alignment of pairs, since inside any bubble every finer cell is a bubble. Thus the rotated strip contributes at least $b4^{-t}/2$. It requires the first $t+1$ column digits to be zero. Their intersection fixes the first $2t+1$ half-digits to zero. Each returns to the blank origin after exchanging the axes. The exact intersection probability with success is therefore $2^{-1}4^{-t}\mu_k$. Consequently
$$
 (1+\tfrac12 4^{-t})\mu_k\ge\tfrac32 b4^{-t},
$$
as asserted.

Reproduce with `python3 verify_edge_rate.py` using NumPy, without optimization flags. The integer matrix products modulo 8 and 16 may wrap modulo 256 without changing the low bits. Averaging uses signed 64-bit integers with all sums at most $2^{56}$.
