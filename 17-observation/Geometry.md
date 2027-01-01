# What the path laws identify

## Model

Use the [forward framed parity system](../15-lineage/README.md). The input field cycles through D axes. At each binary cut emit its current value, copy the fields, and XOR its strict line prefix plus the daughter bit times the input into the next field. Start with all fields one, other prefix registers zero. One sweep is D cuts. The integer counts below work in cuts. A type identifies reachable histories up to a separate daughter exchange at every fork. This convention matters for every number below.

In the mask representation, bit a of field j is the parity of its iterated strict prefixes on the subset a of axes. For an even mask a, a copied field's low output equals its old low bit and its high output equals that bit times the daughter digit e. Complete earlier pairs cancel. In the modified field the new low bit also receives the old input high bit plus e times the old input low bit. The high bit additionally receives (1−e) times the old input high bit. These are XORs. Rotate the processed axis to the back. direct.cpp updates individual bits. machine.py compresses alternate bits using a byte lookup. Both BFS numberings give the same full transition table on D5. D6 uses the direct implementation. Partition refinement starts indiscrete and replaces each label with the current output and the sorted pair of daughter labels. Equality at depth h is unordered isomorphism of the observed h-level trees by induction. At stationarity it gives the entire quotient. Sorting is omitted for the ordered counts.

The data are exact laws of repeated experiments. One latent type is drawn from the unknown population per group. Independent paths choose daughters fairly with replacement, resetting to that type. Opposite-daughter pairs assign one path per first daughter in random order and take independent suffixes. The combined experiment uses **two separately labeled designs** with the same mixing weights. It never needs three paths in one group. Neither one pair nor finitely many sampled groups identify unrestricted real weights with certainty.

## Two recursions that bound the rank from both sides

Let V_h be the column space of h-cut word probabilities on the n types. Start at constants. For each bit b let L_b f at state i be zero when the output differs, and otherwise f(left i)+f(right i). Write F(V) for the sum of the two images. Then V_(h+1) = F(V_h). Factors of two do not affect spans. Marginalization gives nesting. A plateau proves equality forever. The pointwise product span V_h to order k gives all independent k-path tests because the paths are conditionally independent. The constant permits lower orders.

Dually, for a signed population w and a fixed bit b, send each weight with that bit to each daughter, counting multiplicity. Call this pushforward A_b w. The invisible subspace W_(h+1) consists exactly of those w with both pushforwards in W_h. Start with zero total mass. If r_b is the rank of A_b restricted to its own output block, then

    dim W_(h+1) = n − r_0 − r_1
                    + dim(image A_0 ∩ W_h) + dim(image A_1 ∩ W_h).

This follows by taking the preimage on each disjoint block separately. The graph for each A_b has one edge per parent, joining its daughters. Its unsigned incidence rank over the rationals is n minus the number of bipartite components including isolated vertices. Indeed a left null vector changes sign across every edge. A loop or odd cycle forces zero throughout its component. This supplies the local loss. The intersections supply inherited losses.

An alternative initialization gives a particularly short certificate. Start U_0 at **all** functions on types and set U_(j+1) = F(U_j). These spaces decrease and contain every V_h at stationarity, since V_infinity is fixed by F. In all five cases the two limits meet. Successive nonzero losses from U are

| D | Rank losses | Total single-path deficit | Pair deficit | Opposite deficit |
|---|---|---:|---:|---:|
| 2 | 1 | 1 | 0 | 0 |
| 3 | 2, 2 | 4 | 0 | 2 |
| 4 | 8, 4, 4 | 16 | 1 | 4 |
| 5 | 16, 16, 8, 8 | 48 | 3 | 8 |
| 6 | 32, 32, 32, 16, 16 | 128 | 7 | 16 |

The earlier power-of-four proposal fails twice. A more specific conjecture for D ≥ 3 is D−3 losses of 2^(D−1), then two of 2^(D−2), with no difference between the two limiting spaces. It implies a one-path deficit of (D−2)2^(D−1), or the recurrence Δ(D+1)=2Δ(D)+2^D. The corresponding pair and opposite proposals are 2^(D−3)−1 and 2^(D−2). These are extrapolations. The dimension-independent recursion above is proved. The across-dimension multiplicities are open. A prospective D7 test is losses 64,64,64,64,32,32 and deficits 320,15,32. A single differing loss refutes the stronger conjecture even if the total agrees.

## How two pair designs replace triples

For suffix tests f and g let A and B be the two daughter evaluations of f, and C and D the corresponding evaluations of g. The independent test is proportional to (A+B)(C+D), the opposite test to AD+BC and the same-daughter test to AC+BD. With the same first-emission restriction, independent minus opposite in count units equals same-daughter. In normalized probabilities use twice independent minus opposite. The latter is precisely a one-step lift of the pointwise suffix product. Therefore the joint space is

    V_h² + F(V_(h−1)²).

This gives a general criterion. At saturation a pair-null signed population survives the joint design exactly when both output-restricted pushforwards remain pair-null. This can happen in other systems. Here no nonzero pair-null population survives in D4–6. Designs.split and Designs.pairTest prove the local sum and null-test equivalence for arbitrary lists, weights, forks and suffix tests.

At h=2D, unordered truncation has only 193, 902 and 3,815 classes for D4, D5 and D6. This bounds every design invariant under recursive swaps, even full observation of the unordered finite tree. At h=2D+1 both independent triples and labeled joint pairs have rank n. At arbitrarily long horizons, ordinary pairs alone still fail. These are sharp minimum cut lengths for the two successful protocols in these three dimensions.

## The six-state obstruction and its exact cost

Each row below gives the corresponding state IDs in the direct quotient. For D4 use machine.py.

| D | A | S | B | C | D′ | E | R | T |
|---|---:|---:|---:|---:|---:|---:|---:|---:|
| 4 | 81 | 103 | 112 | 77 | 91 | 122 | 44 | 56 |
| 5 | 191 | 228 | 260 | 261 | 289 | 773 | 146 | 142 |
| 6 | 439 | 464 | 592 | 669 | 653 | 3479 | 276 | 329 |

All eight emit zero. The daughter pairs are A=(R,R), S=(S,S), B=(S,D′), C=(T,D′), D′=(T,S), E=(R,T), R=(T,T). Both daughters of T emit one. These facts suffice. No other feature of the rest of the graph is used.

For any emission event let lower-case letters denote its probabilities at these six starting states. Since 2D′ = R + S as single-path laws, prefixing the zero yields

    4b = a + 3s
    4c = 4d′ + a − s
    2e = 2d′ + a − s.

In particular S,B,A and D′,C,E lie on two parallel lines. The events 0001 and 001, each scaled by four, have coordinates x=(4,0,1,1,0,2) and y=(0,0,0,2,2,2) in table order. This verifies nondegeneracy. Substituting any two such event columns into the preceding relations proves equality of every pair probability under

    P = (A + 3S + 12C)/16
    Q = (4B + 6D′ + 6E)/16.

Here types stand for point masses. Equality extends from cylinder events to all finite tests of the two paths. The five tests 1, x, y, x², xy force every pair-null vector on these six points to be proportional to P−Q. The additional test x³ forces it to vanish. Specifically three occurrences of 0001 have probability difference 24/(16·4³) = 3/128. The S fractions differ by 3/16. Motif.lean checks these algebraic steps over integers after clearing denominators. Extending rank to real weights uses rational matrix rank. circuits.py checks the actual daughter identities and event values separately.

To prove the *global* upper bound let w be any pair-null signed difference on all n types. For each dimension circuits.py supplies a small explicit vector g with values from zero to three, verifying on an exact basis of the entire nullspace that

    16 w(S) = sum_i g(i) w(i).

The difference of expectations of g under two probability distributions has magnitude at most three. Thus the gap cannot exceed 3/16. Designs.gap proves the bound given that identity for integer masses. This also yields a minimax absolute error of 3/32 with the exact pair law. For each law the feasible silent fractions form a compact interval. Its midpoint attains the upper bound and the displayed mixtures give the matching lower bound. Sampling noise is outside this statement.

## Exhaustive geometry of the pair kernel

A circuit here means an inclusion-minimal nonempty support of a signed relation, up to an overall scalar. Put a basis of the pair kernel into the rows of a matrix K with m rows. A relation has coordinates c K. Its zero coordinates are the columns in the hyperplane perpendicular to c. Minimal support is equivalent to those columns spanning dimension m−1. Otherwise annihilate an additional independent column while retaining a nonzero normal. Conversely the normal to a spanning set is unique up to scale. Ignore identically zero columns and merge proportional columns for the search. Enumerating all independent m−1 column subsets, taking primitive normals, expanding and deduplicating therefore enumerates all circuits, including m=1 with the empty subset.

| Dimension | Pair nullity | Types in any relation | Circuits | Smallest support | Support cap needed to span the kernel | Circuits attaining 3/16 |
|---|---:|---:|---:|---:|---:|---:|
| 4 | 1 | 6 | 1 | 6 | 6 | 1 |
| 5 | 3 | 15 | 20 | 6 | 10 | 2 |
| 6 | 7 | 34 | 515 | 6 | 12 | 4 |

Each dimension has exactly one six-point circuit. Its persistence alone cannot explain the growing nullity.

## Independent lower checks

gramcheck.py builds no word basis. Given a word-count matrix, its row Gram matrix G starts at the all-ones matrix. At each cut retain same-output blocks and sum all four daughter-to-daughter entries of the previous G. Product k corresponds to entrywise kth powers. Opposite pairs use the sum of the two cross matchings, up to a nonzero constant. Add the two Gram matrices for the joint design. The ranks modulo 65537 give lower bounds over the rationals since a nonzero modular minor lifts to a nonzero integer minor. All intermediate products use at most 64-bit signed integers with reduction between steps. Exact upper bounds come from the rational computation, truncation or simply n. The two calculations share the D5–6 transition files, so this checks the linear algebra independently of the sparse implementation. No independent full D6 grid reconstruction is claimed.
