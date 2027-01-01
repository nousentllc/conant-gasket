# What changes when paths share a first daughter?

Let H choose one fair first daughter for both paths. Let O assign opposite first daughters in random order. In each case the root bit is observed, and the two suffixes use independent fair choices. Write K_p = pH + (1−p)O. Independent paths use p = 1/2. All comparisons are between populations with identical K_p laws. The diameter is the largest possible difference in their probabilities of permanent silence.

| Sampling rule | D4 nullity | D5 | D6 | D7 | Sharp silent diameter in D4–7 |
|---|---:|---:|---:|---:|---:|
| p = 0 | 4 | 8 | 16 | 32 | 0 |
| 0 < p < 1 | 1 | 3 | 7 | 15 | 3p/8 |
| p = 1 | 8 | 18 | 38 | 78 | 1/2 |
| Two known distinct p values, labeled | 0 | 0 | 0 | 0 | 0 |

At p = 1 the diameter jumps from a left limit of 3/8 to 1/2. At p = 0 the rank drops but the silent fraction is determined. A larger rank alone need not improve a particular target.

## A reachable obstruction in every D ≥ 4

Use the [two-register model](Reduction.md). Extend each bit string with zeros on the right to length D. Each row emits zero. The last column gives the pair of **single-path laws** at the daughters, up to exchange. Equality there need only hold for the suffix laws.

| Type | x | y | Daughter laws |
|---|---|---|---|
| A | 0001 | 0 | R, R |
| S | 0 | 0 | S, S |
| B | 0 | 0011 | S, D′ |
| C | 01 | 101 | T, D′ |
| D′ | 0 | 011 | S, T |
| E | 001 | 011 | T, R |
| R | 001 | 0 | T, T |
| T | 01 | 0 | U₀, U₀ |

U₀ has a single leading one in x and zero y. In particular T starts with 01 and R with 001. D′ has law (S+R)/2. A lone pulse in y can advance through a zero prefix of x without changing the single-path law, since one branch clears it and the other advances it. Fold.singlePulse, aliases and aliases2 check the equalities for arbitrary finite words. Counts for 001 on the six rows A through E in table order are (0,0,0,4,4,4) out of 8 and those for 0001 are (16,0,4,4,0,8) out of 16. The six coordinates are distinct and only S is silent.

Reachability is essential. With y zero, resets rotate x. Rotate two neighboring ones to the front. A turn followed by a reset replaces the pair 11 by 10 up to rotation. Iterating yields one pulse. The turn is injective on equally sized registers. Its final y entry gives the old x head and its final x entry recovers the missing old y head using the retained tail. Finiteness makes the turn a permutation, so any state whose forward turns meet a reachable state is itself reachable. This argument gives existence without a uniform bound on word length.

From the leading x pulse, D turns give x all ones and a leading y pulse. D resets from there give x zero with the same y pulse. B turns three times into this state, and E turns twice into the state one reset earlier. C turns three times to x zero with y ending in 10. Its next D−2 turns give x beginning with 00 followed by ones and y with a leading one, also obtained by D−2 resets from the zero x state with a leading y pulse. B turns to D′, which resets to S. A, R and T are rotations of the unit pulse. [Reach.lean](Reach.lean) checks these arguments from the specified seed.

## The exact ambiguity on the six types

For 0 ≤ p ≤ 1 use the two probability mixtures

    P_p = [ p A + 3p S + (8−4p) C ] / 8
    Q_p = [ 4p B + (4−2p) D′ + (4−2p) E ] / 8.

Their K_p laws agree for every pair of finite suffixes and their silent fractions differ by 3p/8. Fold.hidden checks the polynomial identity using integer weights a,b for same and opposite, with p = a/(a+b). All roots emit zero. Divide the signed mixture by 8(a+b), the test by 2(a+b) and the suffix counts by the respective powers of two. The integer identity extends to rationals by scaling and to every real p by polynomial continuity. This proves a lower bound in **every** dimension at least four.

For p = 1/2 the populations are (A+3S+12C)/16 and (4B+6D′+6E)/16. Three independent paths all reading 0001 differ by 1536/(16·16³) = 3/128. For opposite daughters both reading 0001 the difference is 1/16. Both reading 001 fails to distinguish this example. These are Fold.triple, routed and routedShort. At p = 1 the law of D′ coincides under H with half R plus half S. Fold.sameEndpoint gives the stronger endpoint lower bound 1/2.

## Noise, labels and information

For a different q the probability that both paths read 0001 differs under K_q by (p−q)/8 on the two populations above. Fold.otherDesign checks this in count units. In fact their full signed difference under K_q after suppressing the common initial zero is

    (p−q) (R−S) ⊗ (R−S) / 8.

To see this, subtract K_p. A daughter-law pair X,Y contributes (X−Y)⊗(X−Y)/2 to H−O. Substitute the table and D′=(S+R)/2. The terms containing T cancel, leaving −(R−S)⊗(R−S)/8 before multiplying by q−p. Since R and S are disjoint by the first three suffix bits, total variation is |p−q|/4 at every common path length at least four. This is an exact separation for this example.

For arbitrary populations the two labeled laws invert a two-by-two system. The determinant is p−q. With absolute error at most ε per event in each labeled law, the recovered event probabilities of H and O have error at most

    max(p+q, 2−p−q) ε / |p−q|.

The two endpoints give factor 1. Ordinary and opposite pairs give factor 3. This bound concerns recovering the endpoint laws. Inferring all population weights involves a second inverse and may be ill-conditioned. A full-rank test gives no general guarantee of sample efficiency.

Pooling the two labels in fractions λ and 1−λ yields only K_r for r = λp+(1−λ)q. Even infinite data lose the distinction between P_r and Q_r. Equal groups of always-same and always-opposite observations give the ordinary 3/16 ambiguity if the labels are discarded. If the labels are retained, those populations have joint total variation 1/8 by the preceding formula. Uniform identification with labels through D7 follows from [the rank checks](Reduction.md). Sufficiency in all dimensions is open.

## How the finite sharpness certificates work

[routing.py](routing.py) checks the whole open interval symbolically, without a parameter grid. Every invisible signed population annihilates the single-path tests by marginalization. Choose an integer basis of that kernel, dimension m. On this basis form paired rows (O_i,H_i) of symmetrized daughter products for suffix basis functions, separately gated by first output. Both orientations enter with the same normalization. Bilinearity and the certified single space cover every finite word pair. For t = p/(1−p) > 0 we need the rank of rows O_i + t H_i.

1. Compute the rational row span of the pairs. Every pure row (x,0) or (0,x) imposes the same fixed constraint x for all positive t. Adjoin both copies of every such constraint, repeating to stability. This preserves the evaluated row space for every positive t. Reduce modulo the common constraint space C on both sides, using joint scaling so the relative coefficient is preserved.
2. The remaining paired rows (A,B) have independent projections on each side. Any dependence cA = −t cB requires cA in the row span of B. Restrict the coefficient space to all such candidates. This is obtained by taking the nullspace of the transpose of the stacked matrices and projecting to the first coordinates. The projection is injective because B has independent rows. Apply the same coefficient transformation to A and B and repeat. Every possible dependence survives each restriction. Either no rows remain or a square minor of the final A+tB has nonzero determinant with coefficients all of one weak sign. Thus no dependence can exist at any t > 0. The rank is the dimension of C plus the **initial** residual row count.

| D | m | Fixed constraints | Initial residual rows | Final minor size | Interior nullity |
|---|---:|---:|---:|---:|---:|
| 4 | 16 | 14 | 1 | 0 | 1 |
| 5 | 48 | 40 | 5 | 1 | 3 |
| 6 | 128 | 106 | 15 | 4 | 7 |
| 7 | 320 | 268 | 37 | 11 | 15 |

3. Solve for polynomial kernel vectors w(t) of degree at most D−3 by equating coefficients of (O+tH)w(t) to zero, including both outer coefficients. Among these solutions choose a maximal minor at t = 1. Recompute its determinant as a polynomial and certify that it is nonzero on the positive axis. It has the previously established nullity as its size. Consequently the polynomial vectors span the entire kernel for every positive t. [routing.log](routing.log) gives both determinant tests where applicable.
4. The rational certificates in [bounds.json](bounds.json) use ascending type IDs on the union of polynomial coefficient supports, zero elsewhere. There is one vector g or two vectors defining g(t) = (g₀+t g₁)/(1+t). The verifier checks the component interval [0,3] and the identity

       8(1+t) w_S(t) = t g(t) · w(t)

   coefficient by coefficient after clearing denominators. The constant term of w_S vanishes, so division of both sides by t is exact. By spanning this holds for all invisible differences at the given t. The difference of two means of g(t) has magnitude at most 3. Therefore the silent gap is at most 3p/8. Candidate rational certificates were found by linear optimization and rational reconstruction. Verification uses exact arithmetic only.
5. At p = 0 the silent indicator lies in the opposite space. At p = 1 recompute the kernel of the lift of the pair space. On its support verify a vector h in [0,1] with h·w = 2 w_S for every basis vector. This proves the 1/2 bound independently of the open-interval result.

[geometry.py](geometry.py) confirms that no two distinct types share a single law in these dimensions. The union of all ordinary pair-null supports has size 6, 15, 34, 73 respectively. No four points in each such union are collinear in single-law coordinates, checked by counting normalized directions from every point. If a nonzero pair-null difference used fewer than six points, after cancelling common mass one side would have at most two points. Every affine form vanishing there has mean square zero on the other side too, because pair equality includes first and second moments. Thus all points lie on that same line or singleton. Three distinct collinear points already have independent quadratic evaluations by univariate interpolation. This proves minimality, without claiming uniqueness. For the opposite design all types in the union of the null supports share one daughter type in each tested dimension. This last fact is an observation about four finite graphs.
