# Conant R17 | Finite blocks for Step 7

1 January 2027. The Lean endpoint FixedTrial.power is conditional on LocalData. The previous unconditional convergence proof is unchanged.

## What the proof needs

Use the paper's binary blank page. Lean index k means 2^(k+1) colours. Put n = length(u)+1, v = valuation of the norm, S = nonnegative excess radius from Step 2. The conditions are given verbatim in R17Bridge.lean. Besides the exact norm, depth and width bounds, they require the radius-26 floor inequality, the one-digit drift and a local escape. The latter only applies if S = 0, v ≤ k and some continuation reaches the bubble event B k. In particular this does not assume that four entries alone diagnose locking for arbitrary states.

## Proof

Fix a prefix u. Freeze m = v(u)+15n throughout this epoch. Let E = B k, F = safe m on the blank page. A prefix is live for an event if its cylinder intersects the event. The two witnesses can be different. By restartFloor and floorAt, F has relative mass at least c = 1/(5·4^64) at u. For k ≥ 17n² we have m ≤ k.

At any descendant z assign rank zero if v(z)>m, and otherwise S(z)+2(m+1−v(z)). Initially this is ≤38n. A live F continuation implies v(z)≤m. In eight digits, writing g for the valuation gain, drift gives S' ≤ max(S−8,0)+g. The rank never rises. If S>0 it strictly falls. For S=0 and both events live, local escape supplies one strict child. This is the only use of the killing word. There is no counting of overlapping attempts.

Write M(z) for cylinder mass, E(z),F(z) for the two intersection masses. Suppose E≤D M at every prefix exactly j blocks below u. The same bound holds above that level by partitioning. Put X=E+D F−D M. On any prefix where one event has no continuation, X≤0. Else the sum of child masses weighted by 2^rank is at most q·2^rank M, where q=1−1/131072. One child of relative mass 1/65536 loses at least half its weight. Induction using exact additivity proves

    X(u) ≤ q^j D 2^rank(u) M(u).

At j=0 use E≤D M and F≤M. No conditioning on a future floor event occurs. Since q^131072≤1/2, j=131072(38n+132) suffices for the error to be at most 2^(-132) D M ≤ (c/2) D M. Hence E(u)≤(1−c/2)D M(u). The next prefix length plus one is at most A n for A=178257921.

Iterating from the empty address and applying Share.areaLaw gives area ≤ f^j for k≥17 A^(2j), f=1−c/2. For k≥17 choose j=floor(log(k/17)/log(A²)). Then area ≤ f⁻¹(k/17)^(-δ), δ=−log(f)/log(A²) ≈ 7.73403·10^(-42). Compute via log1p to avoid rounding f to one. The rate is qualitative in practice.

## Audit of the inputs

The drift and cutoff need separate operator proofs. If the raw tau coefficient estimate in the power-law note holds, the scaled coefficient valuation at radius R is ≥ 3R²/8−13R/4+7/8 for R≥1. Indeed with smaller index t, subtract 2R+t−2+Rt/2 from [R(R−1)+t(t−1)]/2, then complete the square in t. The integral polynomial term meets this bound as well. For R≥6n+3 this exceeds n²+n+R−3−6n by substitution and monotonicity for n≥1. Smaller radii already have excess ≤6n. Thus S≤6n and a norm peak has radius ≤6n+3≤9n. The exterior line estimate at that peak gives the required budget since 9n+6≤15n. These implications do not establish the raw tau estimate itself.

Review priorities are to certify the raw coefficient bound, identify S with an actual finite maximum, derive drift on the scaled operator, and verify the four parity maps on the closed square and the eight-letter annihilator. The local odd case needs persistence starting in that square and disjointness from B k. The finite-block proof requires no global locking classification.


The original R17 replay used Trials, Concentration, Scale, R17Bridge and Power in that order. All five modules live two directories above this note. From 33-power-law run `shasum -a 256 -c history/R17/sources.sha256`. The 20 roots are also included in the R18 verification. The raw coefficient bound and other pending inputs described above were subsequently proved in R18.
