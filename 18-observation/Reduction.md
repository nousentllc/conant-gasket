# From framed registers to two words

## Spatial rule and exact change of variables

We use the [forward framed parity update](../17-observation/Geometry.md). Each mask represents a subset of axes on which a strict prefix has been taken. Work over the field of two elements. At the current cut, keep from field j the masks supported on j through D−1. These coordinates are closed under the update below and contain the output. The projection therefore preserves ordered outputs at every depth. There are 2^(D+1)−2 retained coordinates. [masks.py](masks.py) independently generates the backward dependency closure from the output for each tested D.

Write each projected field as a multilinear polynomial X_j, using its mask entries as coefficients, with commuting variables z_i satisfying z_i² = 0. Split X_0 = E + z_0 O. Remove axis 0, shift the numbering of the survivors, and append z. For actual daughter bit e the update is

    X′_0     = (1+e z) X_1 + (1+(1−e)z) O + e E
    X′_j     = (1+e z) X_(j+1)                  for 1 ≤ j < D−1
    X′_(D−1) = (1+e z) o

where o is the constant coefficient of X_0. For a copied field, in a strict prefix every complete pair of repeated values cancels and a remaining partial pair contributes e times the old value. In the modified field the two values additionally receive O and O+E respectively. Their sum is E. Prefixing over earlier complete pairs therefore contributes O, and the partial pair contributes e O. This gives the two coefficients of the first line. The last line retains only the old constant before appending the new axis.

Let h be the D most recent actual daughter bits, initially zero, shifted left and extended by e. Define H_k to be the product of (1+z_i) over the **last** k positions, H_0 = 1. Use the representation

    X_j = b_j ∏_(i≥j) (1+h_i z_i)                 for j > 0
    X_0 = F ∏_(i≥0) (1+h_i z_i),   F = Σ_(k=0)^D a_k H_k.

At the seed all b_j and a_0 are one, all other a_k zero. The history factors are their own inverses. Divide out the new history and write F = F_even + z_0 F_odd. The first update becomes

    F′ = b_1 + (1+z)[F_odd + (h_0 XOR e) F_even].

In particular, the contribution of a_D appears in both F_odd and F_even as the same product on the D−1 survivors. For w = h_0 XOR e equal to 0, only a_D survives in the nonconstant suffix slots. For w = 1, a_D cancels and a_0 through a_(D−1) shift one slot. This proves the invariant and gives the following two D-bit words.

    x = (a_0,b_1,…,b_(D−1))        y = (a_D,…,a_1)
    output o = head(x) XOR parity(y)
    x′ = tail(x) followed by o
    y′ = head(y) followed by D−1 zeros         when w = 0 (reset)
    y′ = tail(y) followed by head(x)            when w = 1 (turn)

The history-dependent choice of w only permutes daughters at a node. Relabeling recursively gives the same unordered output tree. Every word in relative choices has a unique realization from a given history. This proves both reachability directions and preserves fair paths and the exchangeable first-fork designs. This reduction does not preserve a fixed left/right address. The small representation is neither the original ordered automaton nor necessarily minimal.

## Independent enumeration

[project.cpp](project.cpp) operates on the projected bits from the pullback, with separate ordered and unordered refinements. [folded.py](folded.py) starts directly from the two words. A simultaneous refinement of their two unordered quotients checks equality of root class, equal total class count and bijection of classes in each half. This is stronger than comparing sizes. At each step refine the previous daughter labels by the current output and their sorted pair, starting from the trivial coloring. Induction identifies finite unordered output trees. At a stable partition a recursive matching exists at every depth.

| D | Projected bits | Reachable projected states | Ordered quotient | Reachable two-word states | Unordered quotient | Types at depth 2D |
|---|---:|---:|---:|---:|---:|---:|
| 4 | 30 | 3,243 | 3,243 | 236 | 196 | 193 |
| 5 | 62 | 30,043 | 30,043 | 1,009 | 913 | 902 |
| 6 | 126 | 250,923 | 250,923 | 4,065 | 3,841 | 3,815 |
| 7 | 254 | 806,635 | 806,635 | 6,595 | 6,083 | 6,075 |
| 8 | 510 | untested | untested | 56,284 | 55,132 | 55,060 |

The first two numeric state columns count projected states and ordered types. No full unprojected D7 count is claimed. The slower growth of the D7 quotient is real. A short orbit under one input word alone cannot explain the size of the whole reachable set.

## Rank from both directions

For functions on the n unordered states let L_b f sum the two daughter values at parents emitting b and vanish elsewhere. Write F(V) for the sum of both images. V_0 consists of constants and V_(h+1) = F(V_h) spans h-cut fair word tests. Marginalization makes these spaces increasing. Their limit is fixed. Starting instead at all functions gives decreasing spaces U_j containing the limit. Stabilization of U gives an upper bound, since different fixed points could exist. Products of the upper space give upper bounds for independent pairs and triples. The symmetrized cross-daughter product with an output gate bounds opposite pairs. The same-daughter space is the lift of the ordinary pair space. [ranks3.py](ranks3.py) uses primitive integer row operations over the rationals. [top.log](top.log) records the D7 losses and silent-indicator membership in each space.

For the lower bound [lower.py](lower.py) starts G_0 at the all-ones matrix. G_h is the row Gram matrix of h-cut integer word counts. For equal outputs sum the four daughter-pair entries of G_(h−1), otherwise use zero. Conditional independence gives entrywise powers two or three for pairs and triples. For opposite pairs on parents with daughters (x,y) and (u,v), take

    G(x,u)G(y,v) + G(x,v)G(y,u)

from the previous level with the same output gate. This is half the Gram of the sum over the two orientations. Adding this matrix to the pair Gram gives a lower bound for the concatenated design. The calculation is modulo 65,537. A nonzero minor there stays nonzero over the rationals, and the Gram rank can never exceed feature rank. No assumption of rank preservation modulo a prime is necessary. Sums fit the 32-bit working array and products use 64 bits. The largest cube is 2^48.

[lower.log](lower.log) reaches the upper bounds in every D4–7 case, with a single-path certificate at 3D, ordinary pairs at 3D and opposite pairs at 3D+1. These are sufficient lengths. Triples and two distinct labeled designs attain full rank at 2D+1, and at 2D there are fewer unordered truncations than types. Thus 2D+1 is their exact minimum. Explicit suffix space equality from the single-path check also justifies all products and every routing probability in [Routing.md](Routing.md).

## Limits of the extrapolation

D7 loses 64, 64, 64, 64, 32, 32 and then zero. The proposed pattern for D ≥ 3 is D−3 drops of 2^(D−1) followed by two drops of 2^(D−2). The sum is (D−2)2^(D−1). The [D8 calculation](peak.log) yields five drops of 128 and two of 64, then stabilization. It gives rank ceilings of 54,364, 55,101 and 55,068 respectively for single, ordinary pair and opposite pair tests. Ascending saturation in D8 is unverified. Equality of the two limits in all D and the dimension dependence of the descending losses remain distinct questions. The elementary lower bound in [Single.md](Single.md) is unconditional.
