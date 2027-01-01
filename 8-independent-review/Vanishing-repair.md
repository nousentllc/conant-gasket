# The finite certificate in the vanishing argument

This note concerns Lemma 8.16, the zero-space argument in the version at 5f7fa4d. It uses the coefficient formulas in [Two-lifts.md](Two-lifts.md). The operator $D$ here is the four-term difference of the manuscript. It is unrelated to the depth function.

## A qualification that matters

The phrase “$W^{16}$ has rank one” modulo $2^{14}$ cannot hold on the entire unit ball of $\mathcal F$. The word has 128 full levels. In scaled coordinates the single basis elements at $(132,132)$ and $(133,133)$ go modulo two to the distinct basis elements at $(4,4)$ and $(5,5)$. This follows from the binary half-step in Two-lifts.md, which shifts either high active index down by exactly one. The same objection applies to any fixed finite word. If a restriction to a four-dimensional space was intended, it must cover every unit fixed vector of $D$ and its required prefixes. Agreement at several cutoffs alone does not prove this.

The following check qualifies the claim and supplies an explicit tail argument. **The narrower result suffices.** No infinite rank-one assertion is needed.

## An invariant bound

Write $w(a)=\binom a2$, $g(a)=(a-3)_+$ and use the scaled coefficient array $F$. Consider the closed lattice
$$ \mathcal L=\{ F: v_2(F_{ac})\ge g(\max(a,c))\text{ for all }a,c\}. $$
For the signed scaled series coefficients $L_{h,d}$ in Two-lifts.md, the same inequality holds. For $m=\max(h,d)\ge11$ this follows from $(3m^2-26m+7)/8\ge m-3$. For $m\le10$ use the finite integral recurrence in that note. The script checks this directly. The recurrence only needs indices with bounded total degree, and for every term producing $(a,c)$ both indices of each dependency are at most $\max(a,c)$.

Both half-steps preserve $\mathcal L$. In the first sum the only downward shift is already integral, and an upward shift from $i$ to $a>i\ge1$ pays $w(a)-w(i)\ge a-i$. In the correction term write $a=i+d+q,\ c=l+h$, with $q\ge0$. The valuation of the matrix entry is at least
$$ v_2(L_{h,d})+w(q)+id+q(i+d)+lh. $$
To pay for $g(l+h)-g(l)$ use $lh$ if $l>0$ and the bound for $L$ otherwise. To pay for $g(i+d+q)-g(i)$ use $id$ if $i>0$ or the bound for $L$ if $i=0$, then $q(i+d)$ for the remaining increase if $i+d>0$. If $i+d=0$ use $w(q)\ge g(q)$. These are separate estimates for the maximum, so the same allowance may be used in each. Transposition is harmless.

## Fixed vectors have the bound automatically

Let $\Delta=H_1-H_0$ be the difference of the two normalized half-steps, each including the transposition. Thus $D=\Delta^2$. Before transposition, the unscaled formula for the difference is
$$ U_0+x(1+x)\sum_{i\ge1} z^{i-1}U_i-x\mu(x,y)\sum_{i\ge0}z^iU_i,\qquad z=x(2+x). $$
It only moves indices upwards in the componentwise order, and its diagonal on the active axis is $d_0=1,\ d_i=2^{i-1}$ for $i\ge1$. Scaling does not change the diagonal. The two transpositions cancel, so $D$ is triangular with diagonal $d_i d_l$. If $\max(i,l)\ge2$ this diagonal is even.

Given the four coordinates on $\{0,1\}^2$, impose the equations $F=DF$ only outside that square. In increasing order each coefficient is uniquely determined by division by the odd integer $1-d_i d_l$. By invariance of $\mathcal L$ each determined entry meets the required tail bound, inductively applying $D$ to the previously determined entries with the rest zero. Thus every integral fixed vector lies in $\mathcal L$, and a unit fixed vector has at least one odd low entry. Let $B$ be the four extensions of the standard low basis in order $00,01,10,11$. They may overestimate the fixed space since the four low equations are unnecessary.

Modulo $2^{14}$ every coordinate above index 16 on either axis vanishes in $\mathcal L$. Because the lattice is invariant, cutting to $0,\ldots,16$ **after every half-step** is exact throughout this calculation.

## Reproducible certificate

Run the [independent calculation](vanishing.js) with Node. It constructs the scaled coefficients, both half-steps, the four extensions and all required continuations using integer arithmetic. With $z$ now denoting the coordinate $(2,2)$, put $r=W^{16}e_z$. Its $z$ entry is odd and its interior parity is one. Every one of the sixteen images $v=W^{16}T_w B_j$ satisfies
$$ r_z v=v_z r\pmod {2^{14}} $$
on **every** retained coordinate, where the prefixes $w$ are the empty word, $00,01,10$. The matrix of their scaled $z$ entries, in that row order, is
$$
\begin{pmatrix}
3824&9220&16224&8188\\
7120&15248&632&4956\\
5216&15808&6724&9572\\
9116&2392&2848&14224
\end{pmatrix}.
$$
Its determinant has valuation eight. For a primitive low vector, some image has $z$ valuation at most eight, by the adjugate identity. Dividing that image by the corresponding power of two gives parity one. Thus some fixed finite continuation of every unit fixed vector has permanently positive limit norm. The determinant need only be checked modulo $2^9$.

This supplies the finite part of the manuscript's Fredholm argument. It does not independently prove the separate line and corner estimates of Lemma 8.17. The rank qualification has no bearing on the earlier finite-dimensional settling computations on raw moments.
