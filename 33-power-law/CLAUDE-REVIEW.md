# Claude review · 1 January 2027

The result concerns the binary pen rule on the blank page. Use K for the exponent in the colour count. In the existing geometry library the region for 2^K colours is `Share.region (K-1)` for K ≥ 1. The observable is Lebesgue area, expressed as `(volume ...).toReal`. Keep the subtraction when quoting these results.

[Sprint.explicit818](R19Explicit.lean) proves C = 2 and δ = 137/10^44 for the paper index. The exact lower bound on δ uses log(A²) ≤ 56 and −log(1−c/2) ≥ c/2. The numbering here follows the power-law draft. The package also contains an earlier digit-flip Proposition 8.18.

## Proof map

* **Theorem 8.18.** [Sprint.paper818](R19Stop.lean) gives positive C and δ uniformly for K ≥ 1. [Sprint.thm818](R19Cross.lean) extends the earlier [R18.polynomial](R18Escape.lean) to all positive Lean indices. It uses R17 fixed blocks with A = 178257921 and δ = −log(1−c/2)/log(A²), where c = 1/(5·4^64). A second derivation of the discrete scale bound follows the stopping-time argument below. These routes share the operator proof.
* **Lemma 8.19.** [Sprint.lemma819](R19Half.lean) is the formal series identity with denominator cleared. The denominator has constant term one because ε has constant term zero. The defect obeys a recurrence whose right side gains one total degree. [Sprint.uniqueHalf](R19Details.lean) proves uniqueness. [R18.rawTau](R18Tau.lean) bounds the unscaled coefficient norm by 2^(2p+q−2+⌊pq/2⌋) for p ≥ 1. That proof uses the original full-step equation directly. [Sprint.axis and Sprint.quadratic](R19Details.lean) supply the axial and radial bounds for the actual scaled state. The equality to a finite dyadic norm in the quadratic theorem excludes zero coefficients, which satisfy every finite lower valuation bound.
* **Drift and floor.** [Sprint.entryDrift](R19Details.lean) specializes the full tail estimate to a single matrix entry. [R18.drift](R18Drift.lean) controls the minimal potential. [Sprint.sharpDepth, sharpPot, peakRadius and saveAt](R19Cross.lean) give v ≤ n²+n, S ≤ 6n, N = 6n+3 and H = 6n+9 for n ≥ 1. The floor proof calls the original radius-26 theorem. The exposed peak can lie outside the square.
* **Locking.** [Sprint.conserved, lock and force](R19Lock.lean) use the sum of the four coefficients with both indices in {2,3}. Evenness relative to v is exactly the test that its norm is at most 2^(−v−1). The eight-digit word sends each of the 16 basis inputs to mask 5988 or zero modulo one further binary digit. The four selected indices are 10, 11, 14, 15 in row-major order. The peeling argument includes the infinite tail. Conservation uses the fixed original valuation, even if a subsequent valuation rises.
* **Corollary 8.20.** [Sprint.paper820](R19Stop.lean) assumes a single bound J on every one-digit jump at every blank-page prefix. [Sprint.finiteCross, cross, geom and stretch](R19Cross.lean) use thresholds ((J+20)r)² and pass from finite crossings to the increasing union. The proof gives α = c/(J+20) and C = exp(c) exp(α) for the paper convention. No universal J is proved. The [exponential result](R18Rate.lean) assumes the stronger bounded excess over suffix length, with excess at most 22. The finite searches do not discharge either hypothesis.

## Finite stopping argument

[R19Stop](R19Stop.lean) defines elapsed time recursively on a finite suffix. It stops on entering the locked set or exceeding m = v+H. The sum over words of length t is weighted by the masses of the corresponding cylinders. Consequently the expected duration conditional on a prefix is the displayed total divided by its mass.

The credit is S + 524289(m+1−v) before overshooting, and zero after overshooting. At positive S a single digit pays at least one unit. At S = 0 while active, the distinguished eight-digit suffix pays at least 524288 units and has relative mass 1/65536. Every other suffix has nonincreasing credit. Expanding for eight levels overcounts early stops, which is valid for an upper bound. Strong induction yields the bound 8388630 n for every truncation.

The Markov step charges a full elapsed duration on cylinders admitting both an eventual bubble and a safe continuation. These can be different continuations. This avoids assuming probabilistic independence. With A = 1 + 2·8388630/c, [Sprint.stopArea](R19Stop.lean) gives area at most (1−c/2)^r for Lean index k ≥ 2A^(2r). This A is larger than the R17 scale, so the real-power endpoint uses the R17 argument.

## Companion

[Corollary 4.2(b)](../14-query-geometry/RealRank.lean) proves the Gram identity and exact real rank. [Theorem 6.3 bridge](../18-observation/GridBridge.lean) proves matching of reachable unordered output trees in both directions from the strict-prefix register update. See [scope and replay](companion/README.md) for the boundary between the register model and its spatial interpretation.
