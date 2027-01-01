# The proposed triangular law first fails at 37

For the halving rule let $D(j)$ denote the least depth in Theorem 9.1 that works in every bubble modulo $2^j$ of every initial doodle. The conjecture predicts 8 at $j=37$, since $\binom92=36$. In fact **$D(37)=7$**. This result concerns arbitrary starting drawings. It gives no lower bound of seven for the single framed blank page.

| $j$ | $D(j)$ |
|---|---:|
| 1–3 | 1 |
| 4–6 | 2 |
| 7–10 | 3 |
| 11–15 | 4 |
| 16–21 | 5 |
| 22–28 | 6 |
| 29–37 | 7 |
| 38–47 | 8 |
| 48–58 | 9 |
| 59–70 | 10 |

## Direct certificate in the original coordinates

A half-step cuts the active direction with digit $e$, then exchanges axes. Its action $H_e$ on the vector of strict sums is obtained from
$$ (P',R')=(R+XP+eP,P). $$
Here $X,Y$ sum strictly left and above, $P,R$ are the inclusive column and row sums of the top and left colours. For a chronological word $w$ let $H_w$ mean the product with its first digit on the right. Let $p,z$ select $P,X^2Y^2P$ respectively. The inserted colour is the current $P$. Thus modulo $2^j$ a vector $s$ represents a bubble exactly when every row in
$$ \mathcal B=\operatorname{span}\{pH_w:w\text{ any word, including the empty word}\} $$
vanishes on $s$. This module is closed under right multiplication by either half-step.

Define $c=zH_1H_1$. The finite checks for the upper bound at depth $d$ prove for all words of length $2d$ that
$$ (cH_0-c)H_w,\qquad(cH_1-3c)H_w,\qquad 4cH_w \quad\text{belong to }\mathcal B. $$
Closure gives the same for all longer words. Thus after depth $d$ the capped valuation of $c$ never changes. Each next half-step multiplies its value by 1 or 3, both units. Almost every continuation contains the pair $(1,1)$ at infinitely many aligned levels, at each of which the next $z$ equals the current $c$. By Theorem 8.2 applied at exponent $j+2$, the valuation of $z$ capped at $j$ eventually stabilizes almost surely. It must therefore be that of $c$. The equation $4c=0$ leaves only valuations $j-2,j-1,j$ (discard negative indices, and assign valuation $j$ to the zero residue). They give the three alternatives of Theorem 9.1. Any forbidden bubble would have positive area.

## Why depth six fails at 37

Take a ten-column, three-row doodle, zero verticals, and horizontal top-side rows $A,-2A,A$, where
$$
 A_i=E_9(9-i)+2^{35}E_2(9-i),\qquad
 E_a(r)=(-1)^{a-r}\binom{a-1}{r-1}\quad(1\le r\le a),
$$
and $E_a$ is zero elsewhere. At $(9,2)$ the only nonzero sums are $X^9Y^2P=1$ and $X^2Y^2P=2^{35}$. Indeed the column totals are $A,-A,0$, and $\sum_{r=1}^a\binom{r-1}{k-1}E_a(r)=\mathbf1_{k=a}$ for $k\ge1$.

This state annihilates the bubble rows. After six consecutive $(0,0)$ choices the next pairs $(0,0)$ and $(1,0)$ yield $c=2^{36}$ and $c=0$ respectively, modulo $2^{37}$. Their fates are therefore (b) and (c). Both have positive area. Their common six-level parent has mixed fate.

## Why the finite computation suffices

Use weight $\binom i2+\binom l2$ for $X^iY^lP$ and $\binom{i+1}2+\binom l2$ for $X^iY^lR$. A donor of weight $v$ in a row of weight $u$ has coefficient divisible by $2^{\max(0,v-u)}$. The unsplit index is unchanged. In the split direction an order $l$ can increase in effective degree only to $l+1$, in the repeated terms $R,XP$, and the top coefficient is $2^l$. This pays the whole weight increase. Thus a backwards path from $p$ or $z$ reaching weight $j+2$ has already vanished modulo $2^j$. Truncation is exact for these rows and their pullbacks. At 37 there are just 152 retained coordinates.

For a repeated field multiplied by the digit to power $s=0,1$, a strict sum of order $l>0$ at digit $e$ has same-parent coefficient $\sum_{d<e}\binom{e-d-1}{l-1}d^s$. A parent at distance $r\ge1$ contributes $\sum_{d=0}^1\binom{2r+e-d-1}{l-1}d^s$. Successive forward differences at one give its coefficients in the basis $\binom{r-1}{i-1}$, precisely the strict parent sums. At order zero use $e^s$.

The accompanying BigInt program uses odd unit inversions, retains annihilator multiples of pivots and checks containment by literal zero residuals. It generates the bubble module from $p$, tests closure, and compresses the three rows above at each step while checking that the compressed span contains all inputs. For the lower endpoint of each interval it solves for a vector annihilating the bubble rows and assigning $2^{j-1},0$ to the two child values after $d-1$ zero pairs. It then checks these equations directly. Every finite list of raw sums is realizable by a doodle. Strict running sums on a sufficiently wide row have unit triangular matrix $\binom{r-1}{i-1}$ at distances $r\ge1$, with the present value separate. Tensor the inversions in both directions and difference $P,R$ to obtain arbitrary side colours. Set all unspecified moments zero.

Doubling the starting colours shifts every modulus and fate up one exponent. Hence $D(j+1)\ge D(j)$ and the endpoint checks suffice. The raw argument is independent of the continued fraction calculation in the companion note and uses no asymptotic vanishing theorem.
