# Boundary gaps and symmetric patches

All coordinates use the manuscript's orientation and zero-based indexing. This concerns the framed blank page with $b=m=2$. The computation in [geometry.js](geometry.js) uses equation (2) only.

## The complete ordered gap lists

At level $n$ mark the endpoints of a side and the points at which a perpendicular drawn segment meets it. Work in units of $2^{-n}$ and suppress gaps of length one. Define
$$ L_t=(2^{t-1}+1,2^{t-3}+1,\ldots) $$
down to exponent zero or one, with $L_t$ empty for $t\le0$. The right edge read from top to bottom has list $L_n$. The **bottom edge** read from left to right has list
$$ L_{n-1}\ \Vert\ \operatorname{rev}(L_{n-2})\ \Vert\ L_{n-2}, $$
where $\Vert$ means concatenation. Thus for $0\le k\le n-2$ a gap $2^k+1$ occurs once if $k\equiv n\pmod 2$ and twice otherwise. The list is empty at levels zero and one on the bottom.

**Proof.** Encode the last column by $(h,T,XYP+YP,R)$ with $T=R+XP+P$. Encode the last row from level one by $(v,P,XP+XYP,YP)$. On this row $YR=R$ because the last row digit was one. Substituting $e=1$ on the column and $f=1$ on the row in equation (2) gives the same pair of children for either code $(a,p,w,y)$ over $\mathbb F_2$,
$$ (a,p+w,w,p),\qquad (p,w+y,0,p). $$
The first bit marks a contact at the start of each unit interval. Append one final contact. The right starts at $A$ at level zero, the bottom at $AB$ at level one.

| Code | Bits | Children |
|---|---|---|
| A | 1001 | CD |
| B | 1111 | EA |
| C | 1000 | CZ |
| D | 0100 | FA |
| E | 1011 | GZ |
| F | 0101 | FH |
| G | 1110 | EH |
| H | 1101 | HH |
| Z | 0000 | ZZ |

Let $Q_t$ denote the word of first bits after $t$ substitutions on letter $Q$. Reading off the table gives $A_0=E_0=1$, $A_1=E_1=10$ and for $t\ge2$
$$
 A_t=1\,0^{2^{t-1}}1^{2^{t-2}-1} A_{t-2},
 \qquad E_t=E_{t-2}1^{2^{t-2}}0^{2^{t-1}}.
$$
Indeed $C_t=1\,0^{2^t-1}$ and $F_t=0\,1^{2^t-1}$. Hence $E_t1$ is the reversal of $A_t1$. The right word $A_n1$ yields $L_n$ by induction. For $n\ge2$ the bottom word is $A_{n-1} E_{n-2} A_{n-2}1$. The initial one of each next word supplies the previous endpoint, proving the formula.

A further consequence concerns closure in the unit interval. The right contact set over finite levels is countable and its closure is
$$ K=\{0,1\}\cup\bigcup_{j\ge0}[1-4^{-j}/2,\ 1-4^{-j}/4]. $$
Indeed the recursion fills dyadic points in $[1/2,3/4]$ and repeats on the final quarter. The bottom closure is the union of the images of $K$ under $x/2$, $3/4-x/4$, and $3/4+x/4$. Both closures have length $1/3$.

## Ordinary symmetry with nested crops

Use a rectangular block of cells and its **interior** drawn edges. Allow concentric subrectangles, as in the nesting of trains discussed in [McIlroy, §§7–8](https://oeis.org/A328078/a328078_6.pdf). We distinguish ordinary symmetry from colour-complement rules along a train. Under this convention **every positive rational aspect ratio** occurs with any of four exact nontrivial symmetry groups. In fact every even width and height at least four works. A restriction to maximal patches, prescribed exterior boundaries or colour-complement trains would be a separate problem.

The following list specifies the NW, NE, SW, SE cells meeting at the vertex $(i,j)$. Each word gives $v,h,P,R,XP,YP,YR,XYP$. Here $X$ means a left-right reflection, $Y$ a top-bottom reflection, $C$ the half turn and $G$ the group they generate. In the table an indicated generator stands for the group it generates.

| Centre | Group | NW | NE | SW | SE |
|---|---|---|---|---|---|
| $(6,10)$ | $X$ | 10101101 | 00100100 | 10111000 | 00110000 |
| $(10,12)$ | $Y$ | 01010010 | 01110110 | 00010000 | 00110000 |
| $(8,28)$ | $C$ | 01010010 | 01110110 | 11111000 | 01010000 |
| $(12,18)$ | $G$ | 10101101 | 00100100 | 10101000 | 00100000 |

The words follow by reading paired binary digits from the most significant end, starting at 11110000. The last six bits of each transformed pair correspond by the mirror proposition in Section 5. The four internal unit edges of the seed are invariant as a set, using the $v$ bits on the right and the $h$ bits below. The proposition then preserves symmetry in the growing blocks at every refinement. Moreover, in the cell at position $(e,f)$ of each seed the child $(1-e,1-f)$ has exactly the same eight bits as its parent. Thus the central two-by-two seed repeats, and its once-subdivided four-by-four interior appears at every later level.

To exclude extra symmetries let $E$ be the set of drawn interior unit segments in this central four-by-four square. The entries below are $|E\cap gE|$. An equality to the first column is necessary and sufficient for that square's symmetry.

| Group | Identity | X | Y | C | Diagonal | Other diagonal | Quarter turn | Inverse |
|---|---:|---:|---:|---:|---:|---:|---:|---:|
| X | 12 | 12 | 8 | 8 | 8 | 8 | 8 | 8 |
| Y | 10 | 4 | 10 | 4 | 6 | 6 | 6 | 6 |
| C | 14 | 8 | 8 | 14 | 4 | 4 | 8 | 8 |
| G | 12 | 12 | 12 | 12 | 8 | 8 | 8 | 8 |

For any allowed dimensions refine the seed until its sides exceed both requested lengths. Crop concentrically. Every symmetry must preserve the central four-by-four interior, and each intended symmetry preserves the crop. Scaling both dimensions by a common even factor realizes any positive rational ratio. The converse is immediate for grid rectangles. The construction can be placed in a finite blank page by taking enough leading binary digits.

This answers the ordinary nested-patch reading of Section 11, question 3. The manuscript should spell out the convention before using it as an answer to the historical question.
