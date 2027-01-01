# More colours change the critical measure while preserving the dimension

For the blank-page rule in bases two and four, replacing two colours by four leaves the exact half-step and full-step Perron polynomials unchanged. The same conclusion holds in base three on passing from three to nine colours. In each of these three examples the square modulus produces a second critical component accessible from the first. This changes the critical Hausdorff measure from finite positive to infinite.

## Exact factors

Let $r$ be the positive half-step Perron root and set $\lambda=r^2$. The Hausdorff and box dimensions are $s=\log_b\lambda$.

| Base | Moduli | Full-step radius $\lambda$ | Dimension $s$ |
|---|---|---:|---:|
| 2 | 2, 4 | 3.849376920743612 | 1.944624942924257 |
| 4 | 2, 4 | 14.15135830113272 | 1.911434314970832 |
| 3 | 3, 9 | 8.340037450573695 | 1.930679029094503 |

The entries are rounded. The exact polynomials in the two disputed cases are

$$
\begin{aligned}
p_{2,4}(x)&=x^7-x^6-2x^5+2x^4-4x^3+4x-4,\\
q_{2,4}(y)&=y^7-5y^6+20y^4-8y^3-16y^2+16y-16,\\
p_{4,4}(x)&=x^5-3x^4-2x^3-8x-16,\\
q_{4,4}(y)&=y^5-13y^4-12y^3-64y^2+64y-256 .
\end{aligned}
$$

In base three the common half-step polynomial is

$$
x^{15}-2x^{14}-6x^{13}+8x^{12}+5x^{11}+x^{10}-x^8+14x^7
 +6x^6+10x^5-4x^4+2x^3+4x+4 .
$$

All three pairs satisfy $q(x^2)=-p(x)p(-x)$. These are minimal polynomials of the radii. The full characteristic polynomials of the larger automata have additional factors and multiplicities.

## Which states are counted?

For each cell let $P$ be the inclusive column sum of top colours and $R$ the inclusive row sum of left colours. Write $X,Y$ for the strict sums to the left and above. A half-step inserts verticals and exchanges axes. At column digit $e$, it updates the pair by

$$
 (P',R')=\bigl(R+(b-1)XP+eP,\ P\bigr).
$$

An output is the current $P$, the colour of the next inserted ray. Two states are observationally equivalent if this output agrees after every finite word, including the empty word. The silent class gives zero on every word. It is precisely the condition that no later interior colour is nonzero. We retain reachable states, minimize by this equivalence and delete the silent class. An edge is counted once for each digit producing it.

With the same output convention and the same reachable state space after exchange of axes, the non-silent full-step adjacency matrix is $A^2$, where $A$ is the non-silent half-step matrix. This uses the absorbing nature of silence. The blank root has a zero-digit self-loop, so all reachable states also occur after even-length words. No invariance of each finite drawing under transposition is required.

| Rule | Reachable weighted states | Reachable observable states | Active observable states | Critical half-step component sizes |
|---|---:|---:|---:|---|
| (2,2) | 35 | 35 | 34 | 34 |
| (2,4) | 3,503 | 3,444 | 3,443 | 3,264 and 34 |
| (4,2) | 36 | 16 | 15 | 15 |
| (4,4) | 1,648 | 544 | 543 | 504 and 15 |
| (3,3) | 113 | 65 | 64 | 64 |
| (3,9) | 46,943 | 25,909 | 25,908 | 24,072 and 64 |

In base four the six coordinates $P,R,XP,YP,YR,XYP$ alone also close, with 36 and 1,044 reachable values for moduli two and four. Subtracting just the all-zero value reproduces the previously reported 35 and 1,043. Three different six-coordinate states are silent in each case. Minimization also identifies many active states. The count 3,443 for base two and modulus four already uses the minimized convention. A difference of state counts by itself cannot explain a new exponential growth rate.

## Exact finite proof

For prime $\ell\mid b$ and modulus $\ell^k$, here $k\in\{1,2\}$, retain $X^iY^jP$ or $X^iY^jR$ with type $t=0$ or $1$ and weight

$$
 w=\binom{i+t}{2}+\binom j2 < k,
$$

at precision $\ell^{k-w}$. The rule above induces a closed update. For a strict sum of order $j$ of data $d^sF$ at subdigit $d$, the contribution of a previous parent at distance $r$ is

$$
 \sum_{d=0}^{b-1}\binom{br+e-d-1}{j-1}d^s .
$$

At positive orders this is a polynomial of degree at most $j-1$. Its forward differences at 1 give the coefficients in the basis $\binom{r-1}{a-1}$, exactly the parent strict sums. A same-parent term uses the digits below $e$ directly. The program checks divisibility of every update coefficient against the input and output precisions, including the omitted coordinates. Only orders at most two are retained and no donor order can exceed three. Thus these finite checks suffice. The root has only $P=R=1$ nonzero.

Starting with the current output as partition, repeatedly refine by the ordered tuple of child classes. After stabilization this quotient preserves all output words, by induction on word length. The accompanying code enumerates the six graphs, checks the quotient transitions and finds their strongly connected components.

For each prime modulus the active graph is one primitive component. Its exact characteristic polynomial has just one real root between the indicated lower bound and $b$, and no root at $b$. The lower bounds are $19/10,37/10,28/10$ in bases two, four, three respectively. Row sums are at most $b$, so Perron–Frobenius identifies this root with $r$. Exact factorization and real root counting isolate the irreducible factors above.

At the square modulus, reduce all outputs modulo $\ell$ and minimize again. The program checks the resulting digit-labelled graph is isomorphic to the prime graph. The states projecting to active prime states form precisely one component $U$, containing the root. If $a$ is a positive prime Perron eigenvector, its pullback to $U$ is positive and has eigenvalue $r$ there. Indeed the digits that leave $U$ are exactly those entering the silent prime class. Hence $\rho(A_U)=r$ without factoring a matrix of size 24,072.

A second component $V$ has exactly the prime characteristic polynomial. Both $U,V$ have self-loops, and hence are primitive. All other components have smaller radius. In base two the remaining nontrivial sizes are 37, 37 and 4. Both size-37 factors are

$$
 x^{13}(x-1)^3(x+1)^3(x^2-2)(x^2+1)^2(x^4+x^2+2)^3,
$$

meaning the characteristic polynomial of each component is the displayed product. The size-four component has polynomial $x^4-1$. In base four only singletons remain. In base three the remaining nontrivial component has polynomial $x^{16}-1$. All singleton loops are checked separately. These facts prove spectral invariance exactly.

**Why folding holds here.** A primitive integral component with Perron root $r>0$ has no eigenvalue $-r$, so $-r$ is not conjugate to $r$. Consequently $\mathbb Q(r)=\mathbb Q(r^2)$, since a quadratic extension would interchange the two square roots. Multiplying over conjugates gives $q(x^2)=(-1)^{\deg p}p(x)p(-x)$. Odd degree of the full-step factor alone is insufficient. The nonnegative integral matrix with rows $(0,2),(1,0)$ squares to $2I$, yet its half-step minimal polynomial is $x^2-2$. This example concerns the proposed algebraic inference, without asserting that this matrix occurs in a gasket.

## Why the critical measure changes

At the square modulus $U$ reaches $V$ because every vertex is reachable from the root in $U$. There are eight direct half-step edges in base two, 64 in base four and a path through smaller components in base three. Self-loops allow alignment to full steps. In the full-step graph the two primitive diagonal blocks with radius $\lambda$ have simple positive Perron eigenvalues. They are connected in one direction. The number of active length-$n$ full-step words is therefore $\Theta(n\lambda^n)$. For the lower bound one may spend any sufficiently long initial duration in $U$, follow a fixed exit path into $V$, and remain in $V$ for the balance. Each choice contributes order $\lambda^n$. For the upper bound decompose by component itinerary. Each smaller component contributes a summable geometric factor after division by $\lambda^n$, and at most two critical components occur. Since $\lambda$ has algebraic multiplicity two, this growth also proves that its Jordan block has size two. At the prime modulus the corresponding count is $\Theta(\lambda^n)$.

For completeness, use the Euclidean set of points with an infinite active address. Each full step places the children in distinct grid squares of side $1/b$ relative to the parent. In a critical primitive component, give each outgoing digit retained in that component probability $a_j/(\lambda a_i)$, where $a$ is a positive right Perron vector. The mass of any length-$n$ cylinder is bounded by $C\lambda^{-n}$ by telescoping. A ball of radius comparable to $b^{-n}$ meets only boundedly many level-$n$ grid squares. The mass bound and the cylinder count show that the component has finite positive Hausdorff measure at $s=\log_b\lambda$.

For square moduli, fix a route from $U$ to $V$ with no intermediate visits to either component. For each large $n$, order $\lambda^n$ distinct paths in $U$ of length $n$ lead from the root to the route's initial vertex. Follow the route, then stay in $V$. Each resulting copy has critical measure proportional to $\lambda^{-n}$. The copies for different initial paths or exit times are disjoint except on countably many grid lines, of zero critical measure since $s>1$. Each exit time contributes a positive amount bounded below independently of $n$. Summation gives infinite critical measure. The word-count upper bound still gives box dimension at most $s$, proving equality of both dimensions.

Deleting just the open interiors of bubble cells may retain extra first-bubble boundaries. The same dimensions and critical-measure conclusions hold for this convention and for the closure of the drawn segments. Away from grid lines the sets agree, because every active cell contains a later drawn segment. For the box upper bound the level-$j$ first-bubble boundaries require at most a constant times $j\lambda^{j-1}b^{n-j}$ boxes of side $b^{-n}$ when $j\le n$. Summing gives $O(n\lambda^n)$ since $\lambda>b$. Deeper boundaries lie in level-$n$ active squares. This argument avoids assuming that countably many line segments have small box dimension.

## Source comparison and replay

The supplied synthesis, Theorem “Area, Fractal Dimension, and Spectral Folding”, Table “Universal half-step spectral folding” and open problem 4, reproduces the values 3.856736547086 and 14.197677744698 from `7-co-scientist/project-files/second-round/visualization/data/full_bubble_spectral_folding.csv`. The associated discussion is in `7-co-scientist/threads/5-visualization-part-3.md`. These values are incompatible with the exact component calculation. The supplied research summary separately reports invariance for (2,4) and (3,9), and flags critical-measure divergence as a conjecture. The manuscript's visual appendix also warns that the two four-colour bars are too long. The extra linear factor in the active word counts can bias finite-scale estimates. The precise origin of the archived numbers has not been established.

Run `python3 verify_folding.py` with NumPy, SciPy and SymPy. The replay uses exact integer transition tables and rational polynomial operations. Only the displayed decimal approximations are rounded. Results are recorded in `replay.txt`. This proves the two requested polynomial cases and the measure statement for the three pairs above. The [tower argument](Towers.md) handles general powers. The [earlier Fourier calculation](../../8-independent-review/Fourier.md) handles the separate intertwiner.
