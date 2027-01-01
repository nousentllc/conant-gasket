# Two lifts of a bubble at any exponent

In the halving rule a $2^j$-bubble already decides whether $2^{j+1}$-bubbles occupy almost all its area or none. When the first lift succeeds, the second is controlled by a finite affine function of the address bits. Consequently **every mixed second lift splits area exactly in half**. The worst deciding depth is $\Theta(\sqrt j)$, although the precise triangular conjecture fails.

## Coordinates

Work over $\mathbb Q_2$. Write $s=1+x$, $t=1+y$, $S=\sqrt{s}$, $w(i)=\binom i2$, $W(a,c)=w(a)+w(c)$. In increment notation the continued fraction of Section 10 obeys
$$ \lambda(x,y)=-x/S+(x/S)\lambda(y,S-1)\lambda(x,y),\qquad \mu(x,y)=\lambda(y,x). $$
This $\lambda$ is the negative of $\tau$ in the new vanishing proof. Write
$$ U=\widehat P-\lambda\widehat R,\quad F_{ac}=2^{W(a,c)}[x^ay^c]U,\quad A_{ac}=2^{-j}F_{ac}. $$
Hats denote the strict sum series. Before transposition, after an x half-step the new observable is
$$ V=s^{e+1}\sum_{i\ge1}z^{i-1}U_i+eU_0-s^e\mu(x,y)\sum_{i\ge0}z^i U_i,\quad z=x(2+x),\quad U_i=[x^i]U. $$
Here $z$ is local substitution notation. Indeed subtract $\mu$ times the replicated field $s^e\widehat P(z,y)$ from
$s^e(\widehat R(z,y)+s\widehat P(z,y)/z)-\widehat P(0,y)(1/x-s^e/z)$.
The terms in $\widehat R$ cancel since $1/\lambda(z,y)=-s/z+\mu(x,y)$. The constant-column term uses $(s^e-1)/x=e$.

## Integrality and cutoff

Put $L_{ac}=2^{W(a,c)}[x^ay^c]\lambda$. Substitution $x=u(2+u)$ in formal residue extraction gives
$$ [x^k](S-1)^i/S=(-1)^{k-i}2^{i-2k}\binom{2k-i}k,\quad k\ge i. $$
Thus $L_{a0}=(-1)^a2^{w(a)-2a+2}\binom{2a-2}{a-1}$ for $a\ge1$ and $L_{0c}=0$. For $a=b+1+k$, $b\ge1$, $1\le h\le c$, $0\le i\le k$, each nonlinear contribution to $L_{ac}$ is
$$ (-1)^{k-i}\binom{2k-i}k L_{b,c-h}L_{h,i}\,2^{1+(k+1)(b-1)+w(k)-w(i)+i+h(c-h)}. $$
This proves integrality inductively. Modulo four the nonzero entries are $L_{10},L_{20},L_{30}=-1,1,1$ respectively, and $L_{2h}=2$ for $1\le h\le3$. Indeed an exponent below two forces $b=1,i=0,h=c,k\le1$, and $k=1$ contributes an even binomial.

For $a\ge1$ the negative valuation of the unscaled coefficient is at most $p(a,c)=2a+c-2+ac/2$. This holds on the axis. For a nonlinear term
$$p(a,c)-p(b,c-h)-p(h,i)-(2k-i)=4-h+((k+1)(c-h)+(a-i)h)/2\ge4.$$
Each coefficient of the raw row $F_{ac}$ thus has valuation at least $W(a,c)-p(a,c)$. Minimizing in the smaller index for $m=\max(a,c)\ge5$ gives the lower bound $(3m^2-26m+7)/8$. For $a=0$ the pure row $2^{w(c)}Y^cP$ satisfies this too. All sums below are consequently finite at their stated precision.

## Recognizing bubbles

The update $B_{ac}=2^{W(a,c)-j}[x^ay^c]V$ is integral on the $A$ coordinates. In the first sum $i\le a+1$, and for $i=a+1$ the factor $2^a$ cancels the weight difference. In the last term an input $(i,l)$ paired with $L_{h,d}$ has $c=l+h$, $a\ge i+d$ and excess exponent $w(a)-w(i)-w(d)+lh\ge0$.

A cell is a bubble modulo $2^j$ precisely when all $F_{ac}$ vanish at that modulus. Sufficiency follows by iteration since $F_{00}$ is the next inserted colour. For necessity, orient each step with the active direction first. Its output index $(a,c)$ becomes $(c,a)$ after transposition. The coordinate $F_{00}$ vanishes at every stage inside a bubble. Suppose all entries in the square $0\le a,c\le k$ do. The leading input $F_{a+1,c}$ with coefficient one in the child equations extends the first index through $k+1$ for $c\le k$. The difference of the digit choices in the equation at $(0,k+1)$ gives $F_{0,k+1}=0$, since the child values after transposition are already known. Use the equations at $(a,k+1)$ in increasing order through $a=k$ to fill the remaining entries. Thus $A$ is integral throughout a bubble.

## The two bits

Define
$$ C=\sum_{a,c\ge2}A_{ac}+2\sum_{a\ge2}(A_{a1}+A_{1a})\pmod4,\qquad
H_r=\sum_{a\ge r,c\ge2}A_{ac}\pmod2,\quad V_r(A)=H_r(A^\top),\quad r\ge3. $$
Before transposition the x half-step satisfies
$$ C(B)=(-1)^e C(A)+2eH_3(A),\qquad H_r(B)=H_{r+1}(A),\qquad V_r(B)=V_r(A). $$
Exchange $H,V$ for a y half-step.

For verification, the first two terms of the series for $V$ act down each column on input basis vectors modulo four by
$$
 E_0\mapsto eE_0,\quad E_1\mapsto E_0+(1+e)E_1+2eE_2,\quad
 E_2\mapsto E_1+(3+2e)E_2,\quad E_i\mapsto E_{i-1}\ (i\ge3).
$$
For $i\ge3$ the diagonal term is $2^{i-2}(i-1+2(1+e))$, divisible by four. Higher terms vanish by weight. For the last term involving $\mu$, call its signed weighted contribution $D$. In the interior $a,c\ge2$ the list of $L\bmod4$ and the excess exponent give only
$$ D_{22}=2A_{00}+2A_{10},\quad D_{23}=2A_{10},\quad D_{32}=2A_{00}\pmod4. $$
For $d=0$ only $i=1,a=2$ can contribute, and for $d>0$ one needs $i=l=0,a=d,h=2$. Also $D_{a1}$ is even for $a\ge2$ and $D_{1c}\equiv eA_{00}$ for $c=2,3$, zero for $c>3$, modulo two. Thus the corrections cancel in the displayed sums. Summing the basis rules proves the identities.

Odd $C$ persists, excluding every next-lift bubble. To see that even $C$ suffices almost everywhere, reduce the same recurrence modulo two. With $I_c=\mathbf1_{1\le c\le3}$,
$$
 B_{0c}=A_{1c}+eA_{0c}+I_cA_{00},\quad B_{1c}=A_{2c}+(1+e)A_{1c}+eI_cA_{00},\quad B_{2c}=A_{3c}+A_{2c},\quad B_{ac}=A_{a+1,c}\ (a\ge3).
$$
After finitely many levels the support lies in the square through index three. On this square apply the paired digit strings 000100100 and 010111100, x first, three times in succession. The resulting array is $C\bmod2$ at $(0,0),(0,1),(1,2),(2,0),(2,1),(2,2),(3,0)$ and zero elsewhere. This is a 16-column binary multiplication. Independent fair digits almost surely encounter this word. When $C$ is even all entries vanish modulo two, giving a bubble at the next exponent.

For even $C$ the eventual bit of $C/2$ is
$$ Z=C/2+\sum_{i\ge1}(e_iH_{i+2}+f_iV_{i+2})\pmod2. $$
After reading the finitely many relevant digits and entering a next-lift bubble, the parity criterion there is $C(A/2)\bmod2=Z$. Therefore $Z=0$ gives almost sure entry at the second lift, and $Z=1$ excludes it on that prefix. A positive-area bubble cannot hide in a null event. A nonconstant affine binary function is balanced. The exact depth of this bubble is zero for odd $C$ and otherwise
$$\max(\{0\}\cup\{r-2:r\ge3,\ (H_r,V_r)\ne(0,0)\}).$$

The cutoff gives $D(j)=O(\sqrt j)$. For $j=w(n)+1,\ n\ge3$, take $X^nY^2P=1$, $X^2Y^2P=2^{j-2}$ and every other entry zero. Then $A_{n2}=A_{22}=1$, so $C$ is even and $H_n=1$. Realizability and monotonicity as in the direct certificate give $D(j)=\Theta(\sqrt j)$. An exact formula for all transition exponents is still open.
