# The Fourier map and its kernel

This answers the intertwining part of problem 4 in the supplied Co-Scientist synthesis. The rectangular map is explicit. There is a nontrivial kernel, so an isomorphism of the complete matrices is impossible. The calculation also decides what happens to the proposed primitive character modulo four.

## Binary operator

Let $M_d$ be the full-level raw sum update modulo two, with $d$ ranging over the four digit pairs. Use both fields through order two, hence 18 entries. Let $X$ be the forward orbit of the framed blank page, $Z$ the **column** at the coordinate $X^2Y^2P$, and $z$ the corresponding dual row. Write $U$ for the recurrent class of the row walk $u\mapsto uM_d$ starting at $z$. In this note $X$ as a set is distinct from the strict column summation operator. Use transition **counts**.

$$
 (Af)(x)=\sum_d f(M_d x),\qquad
 (Bb)_v=\sum_{u\in U} b_u\#\{d:uM_d=v\}.
$$
Thus $B=(4P_{48})^\top$ with the row-stochastic convention. Define
$$
 (\mathcal E b)(x)=\sum_{u\in U} b_u(-1)^{ux}.
$$
Termwise evaluation gives $A\mathcal E=\mathcal E B$. Every $u$ has $uZ=1$, so these functions are antisymmetric under $x\mapsto x+Z$. On each of the 30 bubble states all 48 signs are identical for that state. Consequently on the invariant augmentation subspace $\sum b_u=0$ the function vanishes on the bubble states. These assertions are verified by enumeration in [fourier.js](fourier.js).

Choose one representative $x$ of each surviving pair by $zx=0$ and any $u_0\in U$. In basis $\delta_u-\delta_{u_0}$ the desired matrix is
$$ E_{x,u}=(-1)^{ux}-(-1)^{u_0x}. $$
It satisfies $Q^-_{348}E=EB_0$, where $B_0$ is $B$ on the augmentation subspace. In the forward matrix a move to the other member of a pair has weight $-1$, and a move to a bubble has weight zero.

## What it actually embeds

The exact finite checks give 726 forward states, 696 survivors and 54 backward states of which 48 are recurrent. The $348\times47$ matrix $E$ has rank 33. Put $H=B_0^3(B_0^2-I)$. Over the rationals,
$$
 \operatorname{rank}\begin{pmatrix}E\\ H\end{pmatrix}=33,\qquad
 \operatorname{rank}H=\operatorname{rank}H^2=\operatorname{rank}(EH)=19 .
$$
Hence $\ker E\subseteq\ker H$ and $E$ embeds the invariant 19-dimensional image of $H$. This includes the full generalized eigenspaces away from $0,1,-1$. The characteristic polynomial of $B_0$, checked by Newton identities from integral traces, is
$$
 x^{22}(x-1)^4(x+1)^2 (x-2)^2(x+2)^2
 (x^2-2x+2)^2(x^2-x-4)^2
 (x^7-4x^6+8x^4+4x^3-16x^2+64x-64).
$$
In particular the shared seventh-degree factor and both quadratic factors follow from the map itself. The computation does not require factoring the forward characteristic polynomial. Removing the stationary direction accounts for the factor $x-4$ in the backward walk. The additional kernel of dimension 14 matters when comparing multiplicities.

## What changes modulo four

On the full module the same identity holds with $i^{ux}$ replacing $(-1)^{ux}$ by direct substitution. A **single** sector transforming by $i$ under translation by $Z$ is not invariant. Already the four successors of $z$ have coefficients at $Z$ equal to $1,3,3,1$ modulo four. The row orbit from $z$ has 7,861 states, with a unique recurrent class of 7,816. Exactly 3,908 have $uZ=1$ and 3,908 have $uZ=3$. At every recurrent row precisely two of the four digit choices change sector. The two character spaces together are invariant, and both are antisymmetric for the translation $2Z$. This concerns the unrestricted character walk. It does not assert injectivity after restriction to a smaller forward orbit modulo four.

The script generates the orbit by raw transfer. Modulo two it uses the closed square through index two. Modulo four it retains weights below four, which is exact for every pullback of $z$ by the weight proof in [Depth.md](Depth.md). All ranks use integral row operations and exact division by row content. The 7,861 count is for the paired steps. The 7,913 count in [Wall-laws.md](Wall-laws.md) includes intermediate half-steps.

The other part of synthesis problem 4, extracting the two folded dimension polynomials, is separate and remains outside this result.
