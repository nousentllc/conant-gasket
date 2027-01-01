# Inherited information and the rank of observation

Let A be a finite ancestral label, X the present predictive type, and Y an observation chosen by a fixed experimental protocol. Assume A → X → Y is a Markov chain. In particular, conditional on X, the protocol and its sampling do not depend further on ancestry. Define predictive entropy H(X), inherited information I(A;X), and visible inherited information I(A;Y), in bits. Here predictive entropy means entropy of the predictive **type**, which differs from the entropy of an output word. The kernel K has one probability row per type and one column per outcome. Let r be its real rank on the support of X.

## Information bound

    I(A;Y) ≤ min{ I(A;X), log₂ r } ≤ H(X).
    I(A;X) − I(A;Y) = I(A;X | Y).
    H(X | Y) ≥ max{0, H(X) − log₂ r}.

For the first inequality use the chain rule and conditional independence. For the rank term remove zero marginals and let B be the joint probability matrix of A,Y divided entrywise by the square root of the product of its two marginals. The joint matrix factors as the joint matrix of A,X times K. Hence B has rank at most r. It is a contraction in Euclidean norm. Indeed, set g(y)=v(y)/√P(Y=y). Then the squared norm of Bv is E[E[g(Y)|A]²] ≤ E[g(Y)²] = ‖v‖². By concavity of log under the joint law,

    I(A;Y) ≤ log₂ Σ_(a,y) P(a,y)² / [P(a)P(y)]
           = log₂ ‖B‖_F² = log₂ Σ_j σ_j² ≤ log₂ r.

The squared singular-value sum is often more informative than rank alone. Take A=X to obtain the uncertainty bound. For an infinite path use finite prefixes. Mutual information with the finite label increases to its value on the generated output sigma-field by bounded convergence of conditional entropies. The finite upper bounds use the limiting word rank throughout.

## Exactly when an inherited bit disappears

Let p_a be the distribution of X given A=a, and p its marginal distribution. The visible information vanishes exactly if (p_a−p)K=0 for every positive-probability a. If r is deficient, take any nonzero signed row w in the left kernel. Its mass is zero because K preserves total probability. Its positive and negative parts have equal nonzero mass and disjoint supports. Normalize these as the two conditional populations of a fair ancestral bit. Then

    I(A;X) = 1,    I(A;Y) = 0.

This is an existence result over priors. For any prescribed full-support marginal p, the perturbations p ± εw give an invisible label with positive inherited information for small positive ε. A whole bit at that prescribed marginal requires more. Conversely full row rank ensures that every dependent ancestral label leaves some nonzero information, since equality of observation distributions would force equality of all conditional populations. Full rank does not guarantee exact decoding of one sample.

For probability rows on n types the greatest possible hidden contrast dimension is n−r. Even a very small relative deficit may hide a whole bit. The dimension counts directions, not bits. To see why rank and H(X) do not determine I(A;Y), take a fair bit A=X through a binary symmetric channel of error e between zero and one half. Every such nondegenerate channel has rank two, while visible information is 1−h₂(e) and can approach zero. The missing quantity is the strength of the signal along the relevant directions.

## A ceiling on completely hidden inheritance

Write n for the number of supported types and s for the rank of the joint law of A,Y. If M is the joint law of A,X, the row space of M maps under multiplication by K to the row space of MK. The kernel on that subspace has dimension at most n−r. Thus rank M ≤ n−r+s. Applying the same contraction argument to M yields

    I(A;X) ≤ min{ H(X), log₂(n−r+s) }.

If I(A;Y)=0 then s=1. This bounds completely hidden ancestry by log₂(n−r+1) bits. In particular a perfectly stored, completely hidden label can have at most n−r+1 distinct positive-probability values, because its conditional populations have disjoint supports and are linearly independent. The general bound is best possible as a function of n and r alone. For a deterministic channel map n−r+1 inputs to one outcome and each remaining input to its own. Use a uniform label on that large fiber and, with small probability independent of the label, draw instead from the remaining inputs in fixed proportions. Every type can have positive mass. The output is independent of the label and the inherited information approaches log₂(n−r+1) as the latter probability tends to zero. When r=1 omit the second draw.

This is **not** an upper bound on conditional loss I(A;X | Y) in the presence of visible ancestry. A noisy channel can have full rank and still lose almost a bit. The independence hypothesis is essential.

For the forward model the support-restricted nullity cannot exceed the unrestricted one, by extending a contrast by zero. The completely hidden information ceilings are therefore

| Protocol | Ceiling in bits |
|---|---:|
| Single path | log₂(1+(D−2)2^(D−1)) |
| Ordinary independent pair | D−3 |
| Two distinct recorded routes | 0 |
| Three independent paths | 0 |

These are ceilings over possible priors. One hidden bit is attained by the six-type pair example at every D≥4, so the pair bound in bits is attained at D=4. Attainment of D−3 at higher D is a separate question. **Answer from the review:** it is not attained for D = 5, 6, 7, where a linear programme gives at most 1.161, 1.184 and 1.185 bits. For a label determined by the type the ceiling is one bit for every D≥4 (companion paper, Theorem 6.7). At D8 the pair test has rank 55,101 on 55,132 types yet can hide a full ancestral bit. The general ceiling there is five bits.

## Different protocols

For k conditionally independent paths from one shared type, the test space is spanned by products of k single-path tests. Its dimension is at most min(n, binomial(r+k−1,k)) by the count of commutative monomials. A labeled random choice of channels with strictly positive known probabilities gives their concatenated rank and intersection of invisible subspaces. Its information is the probability-weighted average of channel informations when the design is independent of A,X. Discarding the label L loses exactly I(A;L | Y), by the chain rule. Dependence on a common ancestor alone does not imply benefit from a particular design.

For the six-type pair witness of [round four](../18-observation/Routing.md), choose its two disjoint populations equiprobably. A full bit is present in X. Independent pairs reveal zero bits even with infinite path depth. The opposite experiment already separates the two populations at four cuts. The numerical example uses the full four-cut outcome distributions and base-two logarithms. Probabilities are exact dyadic fractions and only the displayed entropies require rounding.

The [independent calculation](information.log) gives H(X)=2.2876878900 bits at D5 for this prior. The one-path and ordinary-pair information is zero. Four cuts give 0.1046718298 bits under three independent paths, 0.0296228257 under H and 0.0982889696 under O. Both routed tests have total variation 1/8 here, so equal total variation need not give equal information. With the two endpoint labels chosen equally often, keeping the labels yields their average, about 0.063956 bits. Pooling gives zero.

These are consequences of a specified observation channel. They neither infer how a real population arose nor equate uncontrolled biological sampling with independent draws. Growth can alter H(X) and the channel simultaneously. There is no universal monotonicity in cell count in these arguments.

