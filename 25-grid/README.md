# When independent coordinate samples lose a bit

Can separate lists of horizontal and vertical addresses recover a square of Conant coefficients with no spare measurements?

**No, in the binary transfer model, at every depth at least two.** Any Cartesian product of addresses either misses a nonzero signal on at most three cells or contains a four-reading parity relation. In particular, at the exact information budget of $(n+1)^2$ readings it cannot be injective. The two obstructions can coexist. With more readings the second obstruction is compatible with recovery.

This is an observation theorem for arbitrary coefficient arrays. It does not exclude injectivity over $\mathbb Q_2$ with loss of precision or recovery on a smaller set of reachable states. The original decay claim in [R10](../24-origin/README.md) still needs both the origin identity and control of the heavy case, or an alternative almost-sure argument.

The reachable orbit has a different answer. A fixed three-by-two grid recovers its binary state after every finite history. The identical probes collide at precision four. See [the decoder and exact collision](#which-arrays-can-the-blank-actually-reach).

## What is observed

Let $u,v$ be binary words of equal length $n$, read in chronological order. The row $O(u,v)$ evaluates the constant coefficient after the paired transfers. It has input indices $0\le i,j\le n$ since each step decreases either index by at most one. Over $\mathbb F_2$ an input is specified by the list of distinct cells carrying a one.

Let $b_i$ be the unit vector at coordinate $i$. On the primal space the reduced operators are

$$
J_e b_0=e b_0,\quad J_e b_1=b_0+(1+e)b_1,\quad
J_e b_2=b_1+b_2,\quad J_e b_i=b_{i-1}\quad(i\ge3).
$$

$U_e$ vanishes on positive indices and $U_e b_0=b_0+e b_1$. The map $L$ also vanishes on positive indices, with $L b_0=b_1+b_2+b_3$. Put $K_e=U_e+LJ_e$ and $T_{ef}=J_e\otimes J_f+K_e\otimes U_f$. The functions in [Grid.lean](Grid.lean) act on **dual rows**. The recursive case prefixes a digit and applies its matrix on the right. The empty address reads the origin.

### Why these reductions apply to the weighted transfer

The following comparison is a paper argument. The Lean theorem starts with the explicit binary recurrence.

Write $d_i=i(i-1)/2$. Use [Operators.lean](../19-reach-budget/Operators.lean), [Multiplier.lean](../23-decay/Multiplier.lean) and [Parity.lean](../23-decay/Parity.lean). In the scaled $J$ band the shift is exactly one. The diagonal at $i\ge2$ is $(1+e)2^{i-1}+(i-1)2^{i-2}$, odd just at two. At input one the coefficient of degree one is $1+e$. Higher outputs acquire a positive cross-weight difference. The pull band has even diagonal $2^i$ for $i>0$. Input zero gives the two exceptional columns stated above.

For the multiplier, positive second degrees vanish modulo two by Escape.tauY. Along the horizontal axis the first three raw nonconstant coefficients of $\lambda(1+\lambda)^{-1/2}$ are $1,-1/2,3/8$. Scaling gives $1,-1,3$. Higher coefficients are even by the multiplier bound. Each surviving multiplier degree $p>0$ interacting with a positive input degree $i$ gains $2^{pi}$. This leaves exactly $L$ on the first axis.

## Proof of the obstruction

1. An input on the edge $j=n$ requires a downward shift in the second index at every step. The reading there is the one-variable $J$ row on $u$. On $i=n$ it is the corresponding row on $v$. The $K$ term cannot contribute to the mandatory last shift from one to zero. These are Grid.edgeX and Grid.edgeY.
2. Write $a_i$ for a one-variable row. Then $a_0$ detects the all-one word, and $a_0+a_1$ detects the all-zero word, by the two low columns of $J$. Thus, unless a one- or two-cell signal is missed, both axes contain both constant words. At $n\ge3$, $a_1+a_2+a_3$ detects exactly a word whose first bit is the complement of its constant remaining suffix. Indeed deleting the first digit reduces this expression to the all-one test if that digit was zero and the all-zero test otherwise. Hence at least one such word is forced on the vertical axis. These are Grid.mustX, Grid.mustY and Grid.mustFlip.
3. Write $B_m=O(0^m,0^m)$. Let $A_e$ send $b_0$ to $b_0+e b_1$ and fix the other vectors. This involution conjugates $J_0,U_0,K_0$ to their digit-$e$ versions and preserves the origin functional. Consequently $O(e^m,f^m)=B_m(A_e\otimes A_f)$ by Grid.corners. Direct recurrence gives $B_m(0,0)=1$, all other axis entries zero, and $B_{m+1}(1,1)=1+B_m(1,1)$. Also $\sum_{i=1}^3 B_m(i,1)=1$ for $m\ge1$.
4. Let $D_n(v)=O(0^n,v)+O(1^n,v)$. For even $n$, $D_n(0^n)+D_n(1^n)$ is supported at $(0,0)$ with value $B_n(1,1)=0$. For odd $n\ge3$, put $m=n-1$. Choose a forced word $(1-f)f^m$ from step 2. Then $D_n(0 f^m)+D_n(1 f^m)=0$. To see this, conjugate the constant suffix and subtract the two first-digit rules. The first input index must be zero. Up to the invertible $A_f$ on the second input, the two surviving entries are $1+\sum_{i=1}^3 B_m(i,1)$ and $B_m(1,1)$, both zero. In either case the four rows are distinct as addresses. See Grid.evenRows and Grid.oddRows.

Grid.obstruction proves the disjunction for all products. Grid.noBijection proves that trivial binary kernel and realization of every binary output pattern cannot both hold. At equal input and output dimension, injectivity would imply surjectivity by finiteness. In contrast, applying [Escape.detect](../23-decay/Observe.lean) to a nonzero mod-two input lifted by zeros and ones rules out an all-even observation vector when every address is allowed. Ordinary elimination therefore selects $(n+1)^2$ paired readings with an odd determinant. Each axis of a successful product needs at least $n+1$ words by the two edge restrictions. It follows that at least $(n+1)(n+2)$ product readings are needed. No claim of sharpness in all dimensions is made.

## Finite checks

| Depth | Rank using all words | Best rank at square budget | Grids exhausted | Smallest working product size |
|---|---:|---:|---:|---:|
| 1 | 4 | 4 | 1 | 4 |
| 2 | 9 | 8 | 16 | 12 |
| 3 | 16 | 15 | 4,900 | 20 |

At depth two, the horizontal addresses 00, 01, 11 and all four vertical addresses work. At depth three, horizontal 000, 001, 011, 111 and vertical 000, 001, 011, 101, 111 work. For arbitrary pairs the full ranks at depths four to six were 25, 36 and 49. The Lean executable and the separately coded transfer program agreed on 245,152 entries at depths one to six. This comparison checks implementation consistency at finite depths.

Co-Scientist independently explored a different restriction after receiving the finite examples. Keeping all pairs for which the last two bits agree on each respective axis gave rank $n^2-1$ in our span computations from two through eight. See Suffix.py. The universal version of this further claim is unverified here.

## Which arrays can the blank actually reach?

**Six readings suffice at depth two.** The obstruction above concerns arbitrary input squares. The binary blank and all its successors have the six-coordinate form

$$
\begin{pmatrix}
a&b\\
c&d\\
p&q\\
p&q
\end{pmatrix}
$$

with all other entries zero. The blank is $(1,0,1,0,1,0)$ in this order. The equality of the last two rows is preserved because $J_e(b_2+b_3)=b_1$ and the only new high coordinates come in equal pairs from $L$. The pull operator cannot create a vertical degree above one.

Read the horizontal words 00, 01, 10 against vertical words 00, 11. In that order, with vertical words varying fastest, call the six results $u,v,w,x,y,z$. Addition means XOR. The inverse is

$$
(a,b,c,d,p,q)=(w+x+y+z,\ w+y,\ u+v+w+x,\ u+w,\ u+v,\ u+w+x+y+z).
$$

[Decoder.lean](Decoder.lean) proves that this formula works for all 64 states of the indicated form and that the family is invariant. Grid.recoverAfter applies the inverse after **any finite history** from the binary blank. Its proof uses the same observation rows as Grid.obstruction.

[Reachable.py](Reachable.py) separately exhausts the binary orbit by a queue. It starts at the blank, applies all four successors of each newly seen state, and stops when the queue empties. It finds 35 distinct states, with the last new ones first appearing at depth five. They span six dimensions. The six readings are optimal for distinguishing this set since five binary answers allow only 32 outcomes. Counting the 35 states and deducing this lower bound are outside the Lean theorem. Zero itself occurs after digit pairs 10, 01, 11. A zero residue says nothing about vanishing over the 2-adics.

For predictive memory, distinct binary states must be distinguished by some future reading by the decoder. Equal ones produce identical future readings by determinism. The computed orbit therefore gives 35 predictive classes for the binary transfer observable, subject to the stated initial condition. Linking it universally to the integer pen observable still requires the reduction and origin bridges.

### A collision at precision four in the actual drawing rule

This specific six-probe grid stops separating histories modulo four. The words below are lists of paired digits in chronological order. Each entry is the exact vertical count after the indicated two-step extension.

| Prefix | Six counts in grid order | Extra suffix 00, 01 |
|---|---|---:|
| 00, 10, 01, 01 | 811, 1613, 973, 1964, 1021, 2063 | 1122 |
| 10, 11, 11, 10 | 111223, 182757, 120961, 199320, 122053, 200955 | 140644 |

The six residues coincide at $(3,1,1,0,1,3)$, but the last column gives 2 and 0 modulo four. [LiftTest.py](LiftTest.py) first found the pair by the scaled transfer at two cutoffs and then independently reconstructed the integer picture on the 64 by 64 grid using [Rule.lean](../2-lean/ConantGasket/ConantGasket/Rule.lean). This finite counterexample does not depend on the open all-word origin identity. It rules out the same six-probe decoder at the next precision. The optimal choice of probes modulo four is open here.

## How this relates to the arithmetic tensor curve

The [December 30 preprints](https://github.com/openai/math/tree/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-arithmetic-tensor-curve-December-30-2026) motivated separating rank over a field from integral recovery, and asking whether independent choices of positions preserve information. Read I §2 and VII.A Theorem 1.1(ii). Our two coordinates are coupled by a sum of tensors and the time-ordered maps need not commute. Independent multiplication of sections in the preprints supplies no automatic factorization here.

Two further questions remain useful. Can compatible rectangular truncations with one extra input row and column per step give a finite proof of Ink.Origin? Can simultaneous estimates survive the change from the global norm to the projected scale in Page.HeavyHits? Compare VII.B Theorem 1.1 and XXIX Theorem 1.1 on the limits of comparisons. Neither a density-one assertion nor an asymptotic estimate on its own gives the uniform probability bound.

For a possible weaker route, let $q_t$ be the conditional probability of survival given the length-$t$ prefix. By differentiation of the prefix filtration, $q_t$ tends to zero almost surely on loss. The restart bound gives a fixed positive lower bound on $q_t$ whenever the current state qualifies for fixed $R,r$. Thus on almost every losing path, each fixed class is visited only finitely often. It would suffice to prove that almost every losing path returns infinitely often to some one fixed class, where the class may depend on the path. Countability matters. The recurrence assertion itself remains open. This observation alone provides no new lower bound.

## Verification and review

See [verification](VERIFY.md) for replay, source hashes, named declarations and checker outputs. The first review priority is the all-depth reduction from Reach.T to the explicit binary bands, followed by the separate finite-dimensional cardinality argument. Neither is an assumption hidden inside the binary theorem. There was no automated comparison against a separately specified theorem and no novelty determination.
