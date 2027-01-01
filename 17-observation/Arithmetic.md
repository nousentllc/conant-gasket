# Why replication costs differ between two arithmetic models

## Ramified Gram fibers

The [previous derivation](../16-observation/Gram.md) specifies the matrices, density law and prefix interpretation. Retain only positive, nonempty prefixes through depth H. Merge identical conditional next-digit laws and assign arbitrary mixture weights. At each observation, choose a latent class and independently draw k next digits from its law.

The digit probabilities and the two coordinates u,v in that derivation are affine functions of one another. Products of k probabilities span every polynomial of degree at most k restricted to the dictionary, since marginalization supplies lower orders. On the two axes all mixed monomials vanish. Scale both coordinates by 16^H. The resulting points are the origin, H nodes 16^i on the A axis and H−1 nodes 4·16^i on the B axis, indexed from zero. Every restricted polynomial thus consists of its constant at the origin plus a coordinate times a polynomial with k coefficient slots on each axis. This is a statement about real linear spans. The integer formulation below uses denominator clearing.

Pooled.lean gives an explicit Newton coordinate proof. series recursively peels off the constant and multiplies the remaining terms by x minus the next node. coordinates proves equivalence with ordinary Horner polynomials. linear checks linearity. triangular proves that equality at m distinct ordered nodes is exactly equality of the first min(k,m) coordinates, by cancellation and induction. axisExact allows the extra nonzero coordinate factor. exactSlots and allSlots prove equality of the two-axis evaluations iff the free coordinates match, and surjectivity onto all choices. There is one constant and two independent lists of lengths min(k,H) and min(k,H−1). This gives

    r(k,H) = 1 + min(k,H) + min(k,H−1).

threshold checks r(k,H)=2H exactly when k≥H for H≥1. Over the rationals the same result follows by clearing denominators, and over the reals by equality of ranks of rational matrices. The Lean proof concerns integer polynomial evaluations and free coordinates. It does not formalize real vector-space dimension, density semantics, the full prefix orbit from the seed, or the probability-to-polynomial correspondence. Gram.lean rechecks the four earlier orbit and conservation identities.

## Prime-power event addresses

The archived finite smoothed prime sums source uses odd prime powers n_i=p^j, weights χ₄(n_i) log p and hinges (y/n_i−1)₊. The original scalar curve is signed and has a separate centering term. Define a new observation on its event addresses by normalizing the positive magnitudes

    q_i(y) ∝ (log p / n_i) · (y−n_i)₊.

The original signs can be read from the sampled addresses. The centering term is excluded. This is a proposed conditional observation, distinct from asking for the scalar prime sum, a reconstruction of its errors or a claim of a new number-theoretic bound. The factor log p / n_i is positive for every address. In the k-fold probability matrix these factors rescale columns and row normalization rescales rows, all invertibly. Thus integer hinge computations suffice.

Take one anchor strictly between events 1 and 2. For each i from 2 to m choose L distinct interior queries in the interval starting at event i, ending at event i+1 or a fixed final endpoint. Assign arbitrary weights to these queries. For every k≥1 the rank is

    1 + (m−1) min(k,L).

For the upper bound, the unnormalized columns are continuous piecewise polynomials of degree at most k. On the first interval they are multiples of the single known shape (y−n₁)^k. Each further interval adds at most k coefficients because continuity fixes its value at the preceding endpoint, and at most L observed row dimensions. For the lower bound select the anchor and l=min(k,L) queries per later interval. Use the first-address kth power and, in block i, the products with j copies of address i and k−j copies of address 1 for j=1,…,l. Earlier query rows are zero in each new block. After dividing by (y−n₁)^k each diagonal block is the first l positive powers of the distinct positive ratios (y−n_i)/(y−n₁). Strict increase follows from n_i>n₁. The Vandermonde determinant is nonzero. In contrast, on just one interval with at least two active events, the available exponents include zero, giving min(L,k+1). The anchor and the shared boundaries matter.

hinges.py independently enumerates the 592 positions through 4096 by two methods. It checks every diagonal minor at k=1,…,7 for six queries per later interval, plus direct product elimination on nine events. The ranks are 592, 1183, 1774, 2365, 2956, 3547 and 3547. For any L this construction can require L repetitions. Consequently a universal three-path ceiling across arithmetic observation models is false. The forward parity family remains a separate question.
