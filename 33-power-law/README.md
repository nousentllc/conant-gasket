# Conant R17–R19 · Polynomial decay on the blank page

[Review guide](CLAUDE-REVIEW.md) · [Replay](REPLAY.md) · [Original R17 argument](history/R17/README.md)

**For 2^K colours and K ≥ 1, the binary blank-page area is at most 2 K^(−137/10^44).** [Sprint.explicit818](R19Explicit.lean) proves this with rational arithmetic bounding the real exponent. The bound beats the trivial area bound of one only for log K > (10^44/137) log 2. The sharper symbolic exponent below is also available. Conditional results require separate jump assumptions.

## Result for the paper

Let k ≥ 17 and use 2^(k+1) colours. Let p be the Lebesgue area of the union of the binary bubbles on the blank page. Define

    c = 1/(5·4^64)
    f = 1 − c/2
    A = 178257921
    δ = −log(f)/log(A²) ≈ 7.73402751804508 × 10^(-42).

Then p ≤ f⁻¹ (k/17)^(-δ). The proved statement is R18.polynomial. In notation where K is the exponent of the colour count, substitute k = K−1. For K ≥ 18 the right side is at most f⁻¹ (K/34)^(-δ), since K−1 ≥ K/2. This last change of notation is elementary and is given here for the manuscript. Use log1p(−c/2) to evaluate the exponent numerically.

The power concerns the exponent of the colour count. It is a logarithmic power in the number of colours. The numerical saving is very small. The proof gives no sharp exponent or matching lower bound. It applies to the actual blank-page region in Share.region. No assertion about arbitrary doodles is intended.

## What changed since R17

1. R18Tau works directly from Mult.fixed. For first degree a ≥ 1 it bounds the 2-adic norm of the raw multiplier coefficient by 2 raised to 2a+c−2+floor(ac/2). The mixed term pays for both square-root substitutions. The proof does not rely on an external continued-fraction estimate.
2. R18Cut and R18State turn the raw estimate into a quadratic bound after scaling. At radius R ≥ 1 the available valuation is at least (3R²−26R+7)/8. The record identity and integer pen bound then locate a peak within radius 6n+3 for n equal to the prefix length plus one. R18.budget supplies the hypothesis of FloorBound.floorAt at v+15n. The norm valuation v is defined and proved exact by discreteness and the positive integer at the origin.
3. R18Drift uses the least nonnegative s such that every entry at radius R has valuation at least v+max(0,R−3−s). The two tensor terms and the convolution preserve the required bounds. After one digit the new s is at most max(0,s−1) plus the gain in v.
4. The finite argument uses W = 00 00 10 01 01 11 00 10 in Lean digit order. When s=0, W applied after any one digit agrees with W applied immediately, modulo one extra power of two relative to the input norm. R18Cert gives 142 kernel-decided transitions. R18Block lifts them to the actual operator. R18Basis tests all 16 unit inputs and all four digits. R18.peel extends this identity by linearity and the tail bound.
5. The tail property at the original v persists along a continuation. Iterating the identity shows that if a continuation can reach a bubble at index k ≥ v, W already raises v. This avoids using the four-entry parity test outside its valid square. R18.localData supplies every field required by R17. The fixed-block concentration argument in R17 then yields R18.polynomial.

The Python generator chooses finite certificates. Lean checks the integer transitions using decide +kernel and transports them to the actual operator. No Python or search result is a hypothesis of the area theorem.

## Exponential decay is still open

R18.Burst b means that from every prefix u along every suffix w the gain v(uw)−v(u) is at most length(w)+b. R18.suffix gives a witness controlling the potential by the worst such excess plus one. For b ≤ 22 all peaks can be captured in radius 26. The fixed floor cost then gives R18.exponential, an area bound of f^j whenever k ≥ 178257920·j+b+6. R18.unitExponential is the special case of jumps at most one. Neither premise has been proved. A single double jump would refute UnitJump but would not settle Burst 22.

[Computational investigation](experiments/RESULTS.md) and [replay instructions](REPLAY.md) are separate. The original R18 receipts cover the unconditional proof. The sprint export also includes the conditional exponential theorems.
