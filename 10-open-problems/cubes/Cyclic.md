# The critical modulus for cyclic binary cubes

Fix dimension $D\ge2$. The first power of two for which permanent bubbles fail to occupy almost the entire framed cube is

$$
                 m_{\rm crit}=2^{D+1}.
$$

At this modulus both outcomes have positive volume. In dimension three, the bubble volume is

$$
      \mu_3(2,16)=\frac{294619023251}{569055820288}
       =0.51773308126765643587\ldots .
$$

The four-dimensional fraction at 32 colours is $0.49250349025979381671\ldots$. Section 5 gives the exact rational number.

The proof below is for the **cyclic predecessor rule**. It does not treat the rule that adds every transverse family. The critical modulus means the first failure of full bubble volume, not the first depth at which a particular test seed produces a nonzero interior.

## Model and notation

Let $X_i$ denote strict prefix summation on axis $i$. The fields $F_i$ are inclusive face sums, initially one on the single framed cell. A level visits axes $1,\ldots,D$ in order. At axis $i$, split in two with digit $e$. All unchanged fields are copied onto the two children. The new sheet has the colour of the immediately preceding field $F_{i-1}$, with index zero read as $D$. Update just field $i$ by

$$
 F'_i=F_i+(X_i+e)F_{i-1}.
$$

Use the already updated predecessor within each sweep. A bubble has zero inserted colours in every later subcell, including the current split. This is the cyclic rule specified in the supplied classification discussion, part 2, under “3D Conant Cubes”. A word consists of individual binary digits. We align whole levels when using the word as a positive-volume cylinder. Every fixed aligned word occurs infinitely often along almost every address.

A moment of field $i$ is $F_{i,a}=\prod_j X_j^{a_j}F_i$. Write $z=F_{D,(2,\dots,2)}$. Our first goal is a universal binary word which, modulo two, leaves only the coordinate $z$ among the moments of orders zero, one and two on each axis. This is stronger than testing the response to an isolated input.

## 1. A settling word in every dimension

At one binary split the one-axis moment vectors for copying and for the added predecessor term transform modulo two by

$$
 A_e=\begin{pmatrix}1&0&0\\e&0&0\\0&1&0\end{pmatrix},
 \qquad
 B_e=\begin{pmatrix}e&1&0\\0&1+e&0\\0&e&1\end{pmatrix}.
$$

For example, the first strict sum of the added term is $(1+e)XF+2X^2F$, and the second is $eXF+(3+2e)X^2F+4X^3F$. These identities follow by summing the two subdigits of each preceding parent. Other axes are untouched at that split. A basis tensor in field $i$ always has a copy branch using $A_e$. At the visit to axis $i+1$ it also has an advance branch using $B_e$, which goes into field $i+1$.

Write $a=(1,0,0)^T$, $v=(1,1,0)^T$ and $t=(0,0,1)^T$. The subspace of tensors containing at least one $t$ is invariant since $A_e t=0$ and $B_e t=t$. On the quotient by that subspace encode $a,v$ by bits zero and one. The copy branch overwrites the visited bit with the digit. An advance exists just when that bit differs from the digit, and it keeps the old bit. Branches add modulo two.

**Reduction to constants.** Let $K_i$ be the all-zero bit string in field $i$, and let $C$ be their span. Let $H$ be the sum, over $1\le i\le D$, of the string with its first $i$ bits one and the rest zero in field $i$. After two all-zero sweeps the image lies in $C+\langle H\rangle$. Indeed any missed advance replaces the relevant bit with zero, preventing further advance under zero digits. At the next full sweep any earlier stopped branch is constant. The only path that can cross the junction between sweeps and continue is the all-ones string in field $D$ advancing through the entire first sweep. Its second-sweep advances give exactly the summands of $H$. One zero sweep fixes the constants and takes $H$ to $H+J$, where $J=\sum_i K_i$.

Let $L_r$ be a sweep with a single one on axis $r$, followed by two zero sweeps. On this reduced space

$$
 L_r|_C=I,\qquad L_rH=\sum_{i>r}K_i. \tag{1}
$$

For a constant the only possible extra advance is into $r$. It can occur at the one or on returning to zero, so the two copies cancel. On the summands of $H$ with $i<D$, the same cancellation gives $K_i$. For the last summand the advance run stops before $r$. It gives $K_D$ and one copy of each $K_i$ for $i<r$, then one extra $K_r$ when the bit at $r$ returns to zero. This proves (1), including the endpoints.

**Operations on constants, $D\ge3$.** A pulse at an axis is a single one at one visit, with all remaining digits zero. Pad by zeros to the desired phase and add sufficient trailing zero sweeps. If fewer than $D$ distinct axes are pulsed, an unpulsed axis blocks a complete circuit. Consequently a path of advances cannot repeat an axis. For each pulsed axis, the only two occasions to advance into it are the pulse and its following visit. The coefficient of a given advance path is the parity of the chronologically ordered choices of these occasions. The final strings are all zero.

Two consecutive pulses on successive axes take $K_i$ to $K_i+K_{i+2}$ and fix all other basis elements, indices cyclic. Single advances cancel and the double advance has three chronologically admissible choices. These transvections suffice in odd dimension. For even $D\ge4$, pulse axes $i+1,i+2$ at times 0 and 1 and axis $i+3$ at time $2-D$. The three switch pairs are $(0,D),(1,D+1),(2-D,2)$. The triple advance has just one admissible choice. The only other off-diagonal terms have distance two and can be cancelled by the preceding two-axis operations. Thus the transvection of distance three is also available. The directed graph of available increments is strongly connected. Along simple paths the commutator of successive elementary additions gives the addition from the first to the last coordinate. Elementary additions generate $\mathrm{GL}(D,2)$.

**Forcing a rank drop.** A sweep of ones followed by two zero sweeps maps $C$ into $C+\langle H\rangle$ with nonzero $H$ coefficient on $K_D$. The path staying in field $D$ creates the all-ones string, whereas every advance in the ones sweep keeps at least one zero. If this map already loses rank, compose with any $L_r$. Otherwise its image is a hyperplane other than $C$. In (1) the kernel vectors are $H+\sum_{i>r}K_i$. Prepending one zero sweep also gives the variants with $J$ added. The constant parts of these vectors affinely span $C$ since successive differences give $K_2,\ldots,K_D$ and the variants add $J$. Every hyperplane other than $C$ therefore contains one of the kernel vectors. In either case we have an endomorphism of $C$ with nonzero kernel. Conjugating or precomposing by available invertible operations sends a nonzero vector in any current image into that kernel, reducing the rank. Repeat until zero. Together with the initial reduction and (1), this annihilates the entire quotient.

**Restoring the second-order coordinates.** Only tensors containing $t$ remain. Any path that misses an advance must wait an entire cycle before the next opportunity, applying a copy to every axis and hence dying at the $t$ position. A tensor in an initially inactive field may need to wait for its first opportunity, which occurs within the first sweep. Thereafter, apart from final tails of length less than $D$, every surviving path advances uninterruptedly. Append two zero sweeps and two ones sweeps. In particular the second zero sweep and the first ones sweep on any surviving path consist entirely of advances. Since $B_0 a=0, B_0 v=v, B_0 t=t$ and $B_1 v=t, B_1t=t$, uninterrupted survivors are precisely multiples of $t^{\otimes D}$ in field $D$. Once all factors are $t$, no copy survives. This vector is fixed by every full digit. The resulting word has rank one with image the $z$ axis. For $D=2$ use the directly checked binary word `1011100100100000` instead.

## 2. Both settled parities are reachable

For $D\ge3$ the elementary additions just constructed act on actual pure constants as claimed, even before taking the quotient. An omitted axis stays $a$, preventing any complete circuit. After a missed advance the factor on that axis remains $a$ under copies. Long zero padding leaves only pure constants since $A_0^2$ maps every factor into $\langle a\rangle$. Thus the framed starting vector $J$ can reach any nonzero pure constant vector.

Fix a settling word as above. Its output on pure constants is a linear functional times $z$, so some nonzero constant vector gives zero. If the functional is nonzero another gives one. If the functional vanishes, start with $K_1$, apply one all-ones sweep and then several zero sweeps. The only persistent nonconstant circulating tensor has the form $t\otimes v^{\otimes(D-1)}$ in field $D$, with coefficient one. Here is a path check. During the ones sweep any advance leaves an $a$ at its axis, blocking a full circuit through that axis under the subsequent zeros. Such branches end as constants. The path taking no advances gives $v^{\otimes D}$ in field 1. In the next sweep it copies the first axis to $a+t$ and can advance on axes two through $D$. Only the $t$ term can continue circulating through the first axis. Missing one of those advances instead puts the first factor through another zero copy, removing its $t$ term. After padding, a stopped tail in a lower field can still be present at the sweep boundary. Its first factor is then $t$, so the very next copy on axis 1 kills it. Thus stopped tails from the persistent tensor die within one further cycle, while its uninterrupted advances send $v$ to $v$ or $t$ and keep $t$. It therefore contributes exactly one after the settling word, whereas the constant part contributes zero. For $D=2$ the accompanying finite check exhibits both outputs from the frame.

## 3. Divisibility and passage to the critical precision

At each individual digit cyclically rename axes and fields so that axis 1 is next and $F_D$ is the current predecessor. Put $T(j)=j(j-1)/2$. Give a moment of $F_i$ the weight

$$
 w(i,a)=\sum_{j=1}^D T\bigl(a_j+\mathbf 1_{i<D,\ j\le i}\bigr).
$$

In a retained output row of weight $w'$, a donor of weight $w$ has coefficient divisible by $2^{\max(0,w-w')}$. Indeed on the visited axis the strict sum of order $j$ of copied data uses orders through $j$, with top coefficient $2^j$. The copy of a dormant field loses the unit shift on this axis, costing at most $T(j+1)-T(j)=j$ in weight, only at that top order. The predecessor term can raise the donor order to $j+1$, again only at coefficient $2^j$. The new dormant copy of the predecessor adds shifts on other axes, which only increase the output weight. This proves the divisibility. Thus for modulus $2^k$ one may keep weights $w<k$ at precision $2^{k-w}$.

Define $L_h$ by requiring divisibility by $2^{h-w}$ for $w<h$. The update preserves each $L_h$. On $L_h/L_{h+1}$ the coordinates are the rescaled parities at weights $w\le h$. A row depends only on donors of equal or greater weight, and the equal-weight diagonal blocks are the ordinary mod-two blocks. In the ordinary system dependence is in the opposite triangular direction.

For $h<D$, restrict first to the ordinary mod-two system at weights through $h$. The settling word clears all moments of orders at most two that occur there, since $z$ has weight $D$. Higher orders then clear after boundedly many sweeps. On a visited axis an output order $j$ needs parent orders at most $1+\lfloor j/2\rfloor$, strictly below $j$ for $j>2$. To see this, represent the parent contribution at distance $r\ge1$ by the coefficient of $u^{j-1}$. Over $\mathbb F_2$ the two complete-block copies give
$$
 (1+u)^{2r+e-1}+(1+u)^{2r+e-2}=u(1+u)^e(1+u^2)^{r-1}.
$$
Thus the largest copy order is at most $\lfloor j/2\rfloor$, by expansion in $\binom{r-1}{k-1}$. Applying this to $XF$ raises that bound by one. The digit-weighted part retains only the second summand and has order at most $1+\lfloor(j-1)/2\rfloor$. Same-parent terms involve only $F,XF$. Each axis is visited once per sweep. Hence a sufficiently padded settling word has zero ordinary matrix at these weights. On $L_h/L_{h+1}$ it therefore has zero diagonal blocks and is nilpotent. Repeating the word enough times carries $L_h$ into $L_{h+1}$. Iteration for $h=0,\ldots,D-1$ gives one finite word sending every input into $L_D$. Every later output is then zero modulo $2^D$. Almost every address hits this word.

## 4. Why a settled odd moment excludes every bubble

Suppose a cell is settled modulo two with odd $z$. Its descendants retain that property at full levels. If any descendant were a bubble modulo $2^{D+1}$, apply the preceding finite word inside it to reach $L_D$. Work in the normalized binary system $L_D/L_{D+1}$. The active field at multi-index zero is the inserted colour divided by $2^D$, so it vanishes at every subsequent split by silence.

The copy of the active field into a dormant slot is now zero. Indeed any positive order on an unvisited axis raises the output weight through the added shift, and so vanishes in the normalized action. On the visited axis only input order zero can contribute, because the top coefficient at positive copy order is even and all lower orders of smaller weight disappear. The order-one copy can still receive the term $eF$ from order zero. Input order zero is precisely the silent output, so this term also vanishes. After a full sweep all dormant fields therefore vanish and stay zero.

Only the added predecessor terms remain. On the visited axis, rows zero and one of their normalized transfer, with columns zero, one and two, are

$$
                   (e,1,0),\qquad (0,1+e,1).
$$

Higher input columns do not enter these two rows. Their unscaled expressions are $eF+XF$ and $(1+e)XF+2X^2F$. Consequently a zero digit followed on that same axis by a one digit reads exactly order two at output order zero, since $(0,1,0)+(0,1,1)=(0,0,1)$. Applying one zero sweep followed by one ones sweep reads the tensor product of these order-two rows, precisely $z\bmod2$, at the next inserted colour. This contradicts silence. The argument uses only the first two rows and does not require discarding higher moments.

Conversely, after settling with even $z$, the low-order moments vanish modulo two. Within the finite ordinary box through weight $D$, the same higher-order contraction makes every coordinate even after boundedly many further sweeps. Divide by two and use the word for $L_D$ to obtain a bubble modulo $2^{D+1}$ almost surely. A settled odd cylinder therefore has no bubbles, while a settled even cylinder fills almost everywhere. Section 2 makes both cylinders accessible from the frame. This proves the asserted threshold and reduces the critical share to the probability of eventual even $z$.

## 5. Exact volumes in three and four dimensions

For a uniform random cell the digit order can be reversed in distribution. Starting from the row selecting $z$, multiply on the right by full-level matrices over $\mathbb F_2$. The program enumerates 488 distinct rows. Its stationary vector is supported on one communicating class of 440 rows. It verifies exact rational stationarity and that every row reaches the class. A periodicity assumption is unnecessary since the forward parity settles almost surely, so its limiting probability equals its Cesàro limit. Summing the stationary weights of rows pairing to zero with the all-ones framed root gives the fraction in the introduction.

The same argument at $D=4$ gives an exact value at the next threshold. The fraction, in decimal integers, is

```text
67752773685375595295940871667506318947073286119155811
divided by
137568108704440350823998505156816760318009759272714240
```

| Dimension | Modulus | Rows at whole sweeps | Recurrent rows | Bubble fraction |
|---|---:|---:|---:|---:|
| 2 | 8 | 54 | 48 | 0.425 |
| 3 | 16 | 488 | 440 | 0.5177330812676564 |
| 4 | 32 | 3,742 | 3,584 | 0.4925034902597938 |

### How to check the probabilities

1. [verify_cubes.py](verify_cubes.py) tests the two reported settling words, both output parities, the pulse operations and a circulating input through dimension six. For dimensions two and three it uses integer path counts to propose weights, then checks exact balance, nonnegativity, total mass and the single recurrent class. See [checks.txt](checks.txt).
2. [balance.py](balance.py) pulls back one digit at a time and rotates the names of the axes and fields so the active axis is always last. This yields 58, 490 and 3,756 rows in dimensions two through four. The program solves the homogeneous stationary equations by sparse integer elimination and rational substitution. It then checks *every* full-sweep edge against a second graph computed from strict integer sums, reducing the coefficients modulo two only after taking forward differences. The aligned graph is the subset reached at multiples of $D$ digits. Its weights are checked directly for total mass, closure, support, connectivity and all balance equations. Thus no assumption about intermediate phases or periodicity is needed. See [balance.txt](balance.txt).
3. [interval.py](interval.py) independently bounds the parity limit without solving balance equations. Start with the indicator that the row evaluates to zero on the frame. After $n$ full sweeps of averaging, each future value lies between the smallest and largest entries. Integer arithmetic encloses each limit in an interval of width less than $10^{-30}$. This is a numerical cross-check with rigorous bounds. Exact identification of the fraction uses the stationary certificate. See [interval.txt](interval.txt).

4. [quotient.py](quotient.py) tests the two-sweep reduction, equation (1), and the source of the extra coordinate on the quotient in dimensions 2 through 10. Its [output](quotient.txt) records the basis size in each dimension. The proof in Section 1 gives the argument beyond that range.

Run the four Python files with standard Python 3.10 or later and assertions enabled. The 3D decimal and 440-state sink were already reported in [the classification discussion](../../7-co-scientist/threads/1-referee-classification-part-2.md). The all-dimension question and the exact 3D share appear together in the [synthesis](../../7-co-scientist/project-files/synthesis-paper/conant_gasket_synthesis.tex). This note supplies a proof for the cyclic rule and the two exact shares. Independent human review is outstanding. [CyclicCorner.exposed](../lean/Corner.lean) formalizes the two-sweep readout for arbitrary dimension with just the low-row transfer hypotheses. Settling, reachability, the weight argument, and the measure calculation are outside that formal theorem.
