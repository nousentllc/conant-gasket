# When do more colours change the dimension?

The last Co-Scientist report asks if the equalities of spectral radii at small prime powers continue up the towers. The answer for equal cuts is **yes throughout the full-bubble regime**. At the first exceptional power the exponential rate jumps to the rate of the whole grid.

## Statement

Use the framed blank page. Let $N_m(n)$ be the number of level-$n$ cells with a nonzero interior colour somewhere in their future, for fixed base $b$ and modulus $m$. Each level includes both orientations. Let $\lambda_m$ be the upper exponential growth rate of $N_m(n)$. For $p\mid b$ prime and $k\ge1$ we have

$$
\lambda_{p^k}=
\begin{cases}
 b^2 & p=2,\ b\equiv2\pmod4,\ k\ge3,\\
 \lambda_p & \text{otherwise}.
\end{cases}
$$

For a general modulus, take the maximum over the exact prime powers. If a prime factor does not divide $b$, the answer is $b^2$ by the no-bubble theorem in §6. In the full-bubble regime this proves $\lambda_m=\lambda_{\operatorname{rad}(m)}$.

Use the infinite active addresses for the residual set. Its Hausdorff and box dimensions equal $\log_b\lambda_m$. For the closure of drawn segments including the frame, include dimension one by taking the maximum with one. This convention makes no difference in the examples in [Folding.md](Folding.md). The assertion concerns exponential growth. Polynomial factors and critical Hausdorff measure can change.

## Counting conventions

Call a state silent modulo $m$ if the output $P$ is zero after every finite string of half-steps, including the empty string. Otherwise call it active. A half-step chooses a digit $e$, refines columns and exchanges axes. Its two fields become $R+(b-1)XP+eP$ and $P$. Here $X,Y$ are strict column and row sums as in §2. A silent state stays silent. At even word lengths this is exactly the bubble test. At a prime power dividing a power of the base, the transfer lemma gives a finite state graph, so the growth rate is the radius of its reachable active adjacency matrix with digit multiplicity. With half-steps the analogous radius is $r_m=\sqrt{\lambda_m}$. The zero digit fixes the initial state, allowing either length parity. An active prefix of length $n+1$ has an active parent and there are at most $b$ choices for the extra digit.

The dimension assertion follows from the same graph. The number of covers at depth $n$ is bounded by a polynomial in $n$ times $\lambda_m^n$. On a reachable component of maximal radius, the positive right Perron vector gives a probability on paths with each length-$n$ cylinder of mass at most $C\lambda_m^{-n}$. A ball of radius $b^{-n}$ meets boundedly many level-$n$ squares. This proves the matching lower bound, including for a periodic component. Extra grid segments have Hausdorff dimension at most one. To bound box dimension cover boundaries of cells first becoming silent at level $j\le n$ using $O(N_m(j-1)b^{n-j})$ boxes of size $b^{-n}$ and cover all later ones by the active depth-$n$ squares. For composites, failure of silence means failure for at least one factor. The count lies between the maximum and the sum of the factor counts, and the infinite active set is the finite union of the factor sets since silence is absorbing.

## The prime layer controls every initial state

Modulo $p\mid b$ write the low tally as $(P,R,X_1,Y_1,Z,W)=(P,R,XP,YP,YR,XYP)$. Put $Q=R-X_1$, $L=Z-W$, $c=\binom b2$ and $u=\binom e2$. Direct transfer gives the half-step
$$
(Q+eP,\ P,\ L+eY_1,\ eQ+uP+cX_1,\ eP,\ eL+uY_1+cW).
$$
Silence implies $P=Q=0$, and then $Q'=0$ for every digit gives $L=Y_1=0$. If $c=0$ the next half-step clears the tally. If $c\ne0$, silence at every child forces $cX_1=cW=0$ too, so the tally is already zero.

For $b\ge3$ the blank-page tallies at the six first-level cells
$$
 (0,1),(0,2),(1,1),(1,2),(2,1),(2,2)
$$
span the whole tally space. Their integer matrix has determinant $-1$. The row at $(i,j)$ is
$$
(1+j(1+i),1+i,i+j\binom{i+1}2,j+(1+i)\binom j2,j(1+i),ij+\binom{i+1}2\binom j2).
$$
For $b=2$ the digit orbit spans all six dimensions, as verified in [verify_towers.py](verify_towers.py). If a word is active from an arbitrary tally, it must be active from at least one of a fixed spanning list by linearity of all future observations. Prefixing the short addresses of those spanning tallies bounds the active word count uniformly by a finite sum of shifted blank-page counts. In particular, for every $\varepsilon>0$ this count at length $n$ is at most $C_\varepsilon(r_p+\varepsilon)^n$ in half-steps.

## Odd primes and bases divisible by four

Here $c=0$. Fix the target exponent $k$ and retain both raw fields $X^iY^j$ for $0\le i,j\le k+1$. This box closes modulo $p^k$ by the transfer lemma. Work first modulo $p$. Once silent, the tally clears after one half-step. The two remaining entries of the order-one box clear too since $XR'=YP$ and $XYR'=eYP$ in the transposed notation. Zero low entries stay zero.

Put $a=p^{v_p(b)}\ge3$. In a full step, an order $j$ in either direction needs at most $1+\lfloor j/a\rfloor$ in that direction modulo $p$. Indeed the repeated-field terms can shift the donor order by one, and the digit-weighted terms need at most $\lfloor(j+1)/a\rfloor$. For $j\ge2$ this is strictly less than $j$. Hence after a bounded number of further half-steps, uniformly in the digits, the entire box vanishes modulo $p$. The lag depends only on the fixed box size. Divide the box by $p$ and continue with the same linear update modulo $p^{k-1}$. The divided state can be arbitrary, which is why the spanning argument above is useful.

Split active words at the first silent prefix modulo $p$, allow the fixed lag, and repeat. A first silent prefix of length $t>0$ has an active predecessor, so there are at most $b C_\varepsilon(r_p+\varepsilon)^{t-1}$ such prefixes. Length zero is also allowed. Before silence and after each division use the uniform prime bound. There are at most $k-1$ divisions and boundedly many freely chosen digits per lag. Summing over the division times gives at most
$$
 C_{k,\varepsilon}(1+n)^{k-1}(r_p+\varepsilon)^n .
$$
A final incomplete lag costs only a constant. Taking roots and then letting $\varepsilon$ decrease to zero gives $r_{p^k}\le r_p$. Reduction gives the opposite inequality.

## The exceptional base before the jump

Suppose $b=4t+2$ and $p=2$. It remains to pass from two to four colours. Retain $X^iY^j$ of field $P$ or $R$ with type $s=0$ or $1$ and weight $\binom{i+s}2+\binom j2$ less than two, at precision $2^{2-\mathrm{weight}}$. This is exact by the one-axis weight argument of Lemma 8.3. Only the six low entries and seven weight-one entries remain.

Once silent modulo two, the low tally is even since $c=1$ in the field. After one more half-step, $R_{10},R_{11},R_{02}$ are even by the repeated-field transfer formulas, where subscripts are strict orders. The other four weight-one parities are two pairs $a=(P_{20},P_{21})$, $d=(P_{02},P_{12})$. Substitution in the transfer formula gives
$$
 (a,d)\longmapsto (L_e d,a),\qquad L_e(x,y)=(ex+y,\binom e2 x+(1+e)y)\pmod2.
$$
The two strings of alternate digits are independent. In either string, a nonzero pair survives two updates with probability at most $3/4$. From $10$ or $11$ one of residues 0 and 1 already kills, each with probability at least $1/4$. From $01$ every choice leads to $10$ or $11$. Thus the number of continuations of length $n$ with any remaining odd entry is bounded by $2b^n(3/4)^{\lfloor n/4\rfloor}$. When the four parities clear, halve the low tally. Its future modulo two is autonomous since every weight-one donor to it had an even coefficient before division.

For comparison $r_2\ge(19/20)b$. Here is a short finite certificate valid for every $t$. On the 48 reachable low states using residues 0 through 3, let $A_j$ sum the first $j$ digit successors, $j=2,4$. Start with the indicator of nonzero states. Iterate $w\leftarrow\min(2A_2w,A_4w)$ componentwise twelve times. The program checks that $w$ stays positive off zero and both $A_jw/(jw)$ have minimum $8683/9132>19/20$ there. The actual transition sum is $A_2+tA_4$. Iterating the inequality at the initial state proves the bound, also when $t=0$. Since $(19/20)^4>3/4$, the intervening four-parity phase has strictly smaller exponential growth. The same prefix convolution, now with prime, intervening and divided prime segments, gives $r_4=r_2$.

For $k\ge3$ at these bases a positive-area cylinder excludes every bubble by the exceptional-family theorem of §8, so $\lambda_{2^k}=b^2$. This finishes the classification. The certificate uses the base-six table for the four residue actions. All entries used in the parity proof depend only on the residues displayed in the formulas.

## Relation to the numerical examples

The tower result settles the equal-cut spectral question in the 7:22 a.m. Co-Scientist report. The stronger statements about a second dominant component, precise linear growth prefactors and infinite critical measure in [Folding.md](Folding.md) use additional checks for three specific pairs. Spectral invariance alone does not establish those statements for every exponent.
