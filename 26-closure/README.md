# Conant R12 · Claude review

**Lemma 8.17 and Theorem 8.10 remain open in Lean.** The new [endpoint proof](Endpoints.lean) gives both the zero intersection and vanishing bubble share, conditional on the origin identity and either of two explicit deterministic statements. The [precision-four sampling result](SAMPLING.md) is independent of these assumptions. It is ready for a separate review.

Parent revision [250b1618](https://github.com/nousentllc/Nous-Math/commit/250b1618c4313da7bf884728d9979133eb830a82). No changes to the parent files, manuscript or dependency pins. This is a private research handoff. The four Workbench reports were leads. No model-generated verdict is used as a Lean premise.

## What to read first

1. [Bit.endpoints and Bit.viaSeries](receipts/MainProof.statements.txt) show the remaining quantifiers and conclusions. Ink.B k is the address event for modulus 2^(k+1). The area limit uses distinct grid cells. The geometric translation at ambiguous dyadic endpoints is outside these declarations.
2. [Bit.Exposure](Bridge.lean) is the remaining uniform heavy-state obligation for the blank orbit. The separate [Bit.NoHardTrees](Endpoints.lean) suffices for Theorem 8.10 even if the uniform proposed constants fail. Neither is proved here.
3. [Ink.childIff](Defect.lean) gives the exact residual identity needed for the encoded child. [Ink.residualOfRules](Cancellation.lean) isolates the missing formal series implementation. The weaker Ink.Origin alone also suffices.
4. [Ten fixed observations](SAMPLING.md) gives the finite argument, including what is and is not kernel checked.

## T2 · Projected arrival and the hit probability

The input to the newly proved part is one projected coefficient. For orientation r, let u be the slice on line n+t for 19≤n≤22. A nonzero state x is visible if for some k≤22+t,

$$32\, |(Q u)_k|_2 \geq \|x\|.$$

Only a finite maximum is used to normalize. Beyond 22+t the auxiliary vector is zero. The actual state is never truncated.

* [Quotient](Quotient.lean) proves the transition error on the full state. For n≥19, each projection after one paired digit differs from the projected one-dimensional action on line n+1 by at most 2⁻⁷‖x‖. This includes the original core and all neighboring lines. For the extra quotient error, coefficients k<5 agree exactly and the discarded part for larger k is bounded by 2^(-tri k)‖x‖. The proof uses the non-Archimedean maximum and R10's full transfer estimate.
* [Landing](Landing.lean) iterates on a shrinking interval. With the initial peak scaled by c, ‖x‖≤32|c| so the error stays at most |c|/4 at every step. The positive signal threshold is |c|/2. Q involves the current coefficient and coefficient one, both in range at the end.
* [Peak](Peak.lean) proves by pairing that at least half of all along-line continuations of length t retain a coefficient of size at least one half within index 22. The opposite digit stream is unrestricted. [Pairing](Pairing.lean) is recovered earlier local work, rebuilt here with the reconstructed dependencies.
* [Count](Count.lean) uses a common along-line prefix p of length h between 2 and 4. For every nonconstant normal prefix of length h, the hypothesis requires visibility with the same orientation and t. The peak, successful suffix set, index and scaling may depend on that normal prefix. The stitched addresses are injective and their equal-length cylinders disjoint. The resulting mass is at least (2^h−2)/(2·4^h), minimized at h=4 with 7/256. The empty continuation is covered.
* [Bridge](Bridge.lean) proves that even one arbitrary successful paired prefix of length at most four gives mass at least 1/512. This fallback does not require every mixed normal word.

**Review priority.** Prove that a heavy state supplies the required initial visibility, or find a violating state. The estimate above begins once the prefix has exposed a line. It does not bound leakage during the initial fast-component separation. In particular the mixed-prefix uniformity, the simultaneous line selection and the 32-to-1 comparison still need proofs. The full manuscript lemma quantifies over every nonzero Banach-space state. Restricting the heavy case to reachable states and treating light states via R10's weak restart would prove the needed decay without establishing that stronger lemma.

## T4 · An alternative to uniform arrival

[Return](Return.lean) gives a first-entrance proof using countably many classes. Intersect a class with the norm barrier, take disjoint first visits and apply the cylinder probability ceiling to the increasing finite unions. This avoids assuming convergence of conditional expectations. Class-dependent positive constants suffice. A different class for every return would weaken the condition too far.

[EscapeTest](EscapeTest.lean) proves an unconditional restriction. For almost every lost path, for each fixed N, eventually **every** continuation of length at most N has its 22-square bounded by ‖x‖/64 and every exterior projected coefficient k≤n bounded by ‖x‖/32. In particular, off the first two axes the exterior coefficients are at most ‖x‖/2. The continuation quantifier includes alternatives to the actual path. This statement allows the zero state.

[Endpoints](Endpoints.lean) strengthens this using R10's light-state restart. Given Ink.Origin, for any fixed R and N, eventually every such continuation is nonzero, has the preceding bounds, and is heavy at R for every top coordinate. The deterministic target Bit.NoHardTrees asks for just one R,N such that every reachable state has some continuation of length ≤N escaping these bounds or entering the nonzero light case. The contradiction then proves decay. A finite search for that depth cannot alone settle the unbounded orbit.

## T1 · The integer and analytic transfer laws

[Bands](Bands.lean) identifies the actual polynomial coefficients kap and jap with both scaled bands, including the exceptional shift coefficient. [Conjugacy](Conjugacy.lean) proves the unscaling identities for the tensor product, the cross exponent in the convolution, the full transfer and the pen encoding. [Defect](Defect.lean) cancels the entire P contribution. For the remaining R array the equation is

$$T_{e,f}(\tau R)=P_e^xJ_f^yR+\tau P_e^xP_f^yR.$$

Here P with a digit subscript denotes pullback. Ink.Trajectory needs only the R arrays of actual addresses. On any already encoded input, the residual is equivalent to child encoding.

[Cancellation](Cancellation.lean) proves the pole-free algebra over a commutative ring. For X=x²−1, Y=y²−1, t=τ(x,y) and T=τ(x²,y²), the shifted multiplier recurrence implies

$$(xy+xYt+XY)T=X(y+Yt).$$

The remaining implementation must supply a faithful additive realization of series, multiplication by τ, regularity of XY, the substituted fixed-point recurrence, the pullback rule and both cleared J identities in Ink.residualOfRules. The boundary term in the y identity is essential. No cancellation of a nonunit in a general ring was assumed.

## Verification and provenance

See [VERIFY.md](VERIFY.md) for the checks and reproduction instructions. The four Workbench reports used as leads are private and are not linked here. They are not needed to review the proofs. No result relies on the arithmetic tensor curve preprints. The proposed general sampling threshold, sharp determinant claims and a superexponential escape argument remain outside the verified scope.
