# Two recorded designs suffice, as do three independent paths

Fix D ≥ 4. The claim concerns exact probability laws on unordered types, with the root bit included. Use the [pair reduction](Pair.md), whose proof is independent of this argument. Let H choose a common fair first daughter, O choose opposite daughters in random order, and continue independently thereafter. Two known distinct recorded values of p for K_p=pH+(1−p)O suffice to recover the entire population. This includes the endpoints.

Indeed the two-by-two mixing matrix has determinant p−q, so equality for both designs implies equality under O and under the ordinary independent pair experiment K_(1/2). Let w be a signed difference in this joint kernel. By the pair reduction only S and the following groups can remain, one for each terminal time t and specific hit Z, including the basic hit E_t.

    R,  R+C₁,…,R+C_(t−1),  R+(1−p_t)E_t
    R=2^(−t)(E_t+Z),  p_t=2^(1−t).

Omit the last entry at t=D and count the t=2 duplicate just once. The rows after the first are affinely independent, by the functional in section 3 of Pair.md. Their full path laws are linearly independent, since all have mass one. This argument uses the constant coordinate even when never hitting has positive probability.

## Opposite daughters resolve the remaining coefficient

In the R row we may use first register 1. Reset gives S and turn has a positive probability of the terminal hit. Every other entry has first register 2^k. Reset gives a certain basic hit at time max(2,k) as measured from the original parent. This follows by shifting the single pulse, with the k=1 reset giving T. In particular it cannot give a nonbasic hit or stay silent forever.

First take a nonbasic Z. Test O for a hit in that type at t on one path and no hit on the other. This is an observation because each path has the ordinary marginal and the first-hit-type tests are linear combinations of its word tests. Products are available in the joint law even though the paths are correlated. Only the specified group can contribute. Its nonbasic hit requires turn, and the other path is forced to reset. Only R can contribute, with strictly positive probability. Thus its coefficient is zero. Apply (1) of Pair.md to the nonbasic hit. Positive hit probabilities and independence of the remaining rows eliminate the group.

For the basic groups descend from the greatest t. No earlier group hits at t. Test O for a hit at t on one path and no hit on the other. Again R contributes. In rows with k<t and t≥3 reset hits strictly earlier, so these cannot contribute. In the k=t row both paths hit at t with certainty. At t=2 the duplicate is that same certain-hit row. Thus R is eliminated and (1) again removes all remaining coefficients in the group. The total mass eliminates S. This proves injectivity.

The no-hit test can use the finite cutoff D+2 on the surviving support. All conclusions concern a population law. A single observed pair does not generally identify its parent. Inverting nearly equal routing weights is ill-conditioned as quantified in [the earlier mixing calculation](../18-observation/Routing.md). Discarding labels collapses the experiment to one mixture.

## Three ordinary independent paths

A triple-null contrast is pair-null by marginalization. For each nonbasic group apply its terminal test in one slot and arbitrary quadratic tests of the row in the other two. Then do the same for basic groups in descending time. The selected rows, after subtracting their common translation R, consist of zero and an affinely independent list of distinct nonzero vectors. Quadratic polynomials interpolate arbitrary values on this set.

To see the last assertion, use affine interpolation if zero is outside the affine hull of the list. Otherwise take affine barycentric coordinates on that hull, extending them linearly with a constant term to the ambient space. At zero at least two coordinates are nonzero, since zero is not one of the vertices. Their product vanishes on every vertex and is nonzero at zero. Together with affine interpolation this gives arbitrary values. Thus all coefficients vanish group by group. The result is sharp for ordinary independent paths by the six-type pair obstruction.
