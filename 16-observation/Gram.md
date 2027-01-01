# Replicate rank for the ramified Gram-fiber model

The four digit matrices were transcribed from the archived QFTN appendix and checked against [Hexagon 2612.01207v1, Appendix B](https://hexagonmath.org/pdf/2612.01207v1). The old dated source path was unavailable at the inspected QFTN main head. The public paper is the independent version check, not a second model. We reuse its density recurrence, not its underlying lifting proof.

## Define the observation

For a positive prefix w, let F(w) denote the scalar density. Use the conditional digit law

    p_w(d) = F(wd) / (4 F(w)).

The four probabilities sum to one by the row identity in arithmetic.py. Zero-density prefixes are excluded. This experiment samples repeated independent next digits from a single unobserved prefix class with arbitrary class weights. No physical resampling interpretation is assumed. Prefixes yielding the same conditional law are deliberately merged. Mixing weights across depths are free, not the known weights of a prescribed arithmetic census.

A nonempty-prefix row is (x,y,z,y), read as the current density and three continuation values, up to scale. It determines p by (y,z,y,4x−2y−z)/(4x). Write just (x,y,z). The positive row directions at depth h are

    C = (1,1,1)
    A(a) = (a,a,a+1), a = 16^h
    B(b) = (b,b−1,b+1), b = 16^h/4, only for h ≥ 2.

Proof. The seed (1,2,2,0) has nonzero children A(16) and C after rescaling. For matrices multiplied by 16, child 0 of A(a) is A(16a), child 2 is 4 B(4a), and children 1 and 3 are positive multiples of C. Every child of B(b) and C is a positive multiple of C. This verifies closure and attainability by induction. Gram.lean proves the post-prefix row identities and conservation over integers. The initial seed and identification interpretation are checked outside Lean.

## Rank calculation

Set u=(x−y)/x and v=(z−x)/x−u. These are affine functions of the conditional law and conversely the law is affine in u,v. C is the origin, A gives (0,1/a), and B gives (1/b,0). Thus pooling depths 1 through H places H positive points on one axis and H−1 on the other, plus their common origin. No duplicates occur except C.

The span for k independent next digits contains every polynomial of degree at most k in u,v by marginalization and linear combination. Every joint event is such a polynomial. All mixed monomials vanish on these points. Nonconstant univariate powers on the two axes have disjoint support. On m distinct nonzero nodes the powers 1 through k have rank min(k,m) by the Vandermonde determinant after factoring out each node. The constant adds one dimension at the origin. This proves the rank law in the README for every H ≥ 1. At fixed h the two or three points are affinely independent. Even observing a longer single suffix does not replace independent replicates: each conditional suffix probability remains linear in the normalized starting row by multiplication by fixed matrices.

arithmetic.py checks the published determinant −1/64, the common row restriction and normalization, traverses positive directions through depth 12, and tests the pooled formula by exact elimination. This extends the question asked of that model. It does not change the paper's scalar tensor-train or Hankel ranks.

