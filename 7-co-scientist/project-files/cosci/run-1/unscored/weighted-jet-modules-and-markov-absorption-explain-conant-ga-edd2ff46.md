# Weighted Jet Modules and Markov Absorption Explain Conant Gasket Bubble Shares

**Goal:** Abstract & Intersectional Structure of the Conant Gasket
**Generated on:** December 31, 2026

---

## Abstract

The proposed framework unifies the $(b, m)$ Conant gasket ray-crossing operator via a universal square-root factorization $\Phi_b = S_b^2$—a single-axis $b$-subdivision followed by a coordinate-and-field transpose—that isolates nonlocal prefix sums into one coordinate at a time across any associative ring. Tracking iterated prefix sums as discrete integrals under a base-$b$ umbral difference operator separates the coprime no-bubble regime ($L \nmid b$) from the prime-power regime ($b = p, m = p^k$), where quadratic $p$-adic contraction closes the operator onto a finite weighted triangular-disk jet module $\mathcal{M}_k$ of linear rank $\sim \pi k$, explaining the $(2, 8)$ parity invariant $X^2 Y^2 P \pmod 2$. On $\mathcal{M}_k$, bubble coverage becomes the exact rational absorption probability of a finite Markov chain whose denominator primes arise from transient Schreier cycles, while lifting from $p^k$ to $p^{k+1}$ defines a Hensel lifting fiber of carry obstructions in which a valuation drop unique to $p = 2$ ($\binom{2}{2} = 1$) is conjectured to drive codimension-1 parity collapse and $2^{-k}$ scaling distinct from odd primes. This architecture directly links the operator to 2D $p$-automatic sequences and compact congruence linear schemes, lifts in the inverse limit to 1-Lipschitz profinite dynamics on $\mathbb{Z}_p^2$ via van der Put bases, and generalizes via discrete cubical 1-cochains to a $d$-dimensional cyclic factorization with conjectured quarter-ellipsoid closure.

## Core Hypothesis and Innovations

### Conceptual Architecture: Factorization, Contraction, and Fiber Collapse

To separate prior art from new deductions: Jim Conant (2019) introduced the baseline \((b, m) = (2, 2)\) construction, Neil Sloane identified its transpose-and-stretch symmetry and catalogued its region counts (OEIS A328078), and M. Douglas McIlroy (2023) proved that symmetry alongside slabwise periodicity for \((2, 2)\). The baseline brief (`co-scientist-brief.md`) formulated the general \((b, m)\) recurrence for cumulative top-edge and left-edge sums, proved the coprime no-bubble theorem when a prime \(L \mid m\) satisfies \(L \nmid b\), and reported the prime-power bubble shares \(17/40\) for \((2, 8)\) and approximately \(0.2138787\) for \((2, 16)\).

The framework proposed here unifies these observations into a single dynamical pipeline, shown below.

```mermaid
flowchart TD
    A["Baseline (b, m) ray-crossing operator"] --> B["Square-root factorization into transpose-and-subdivide half-step"]
    B --> C["Action on iterated prefix-sum jet tower"]
    C --> D["Base-b umbral difference operator"]
    D -->|"Prime L divides m, not b"| E["Non-contracting (unit leading term mod L)"]
    E --> F["No finite truncation; bubbles annihilate boundary"]
    D -->|"Prime b = p, m = p^k"| G["Quadratic p-adic contraction"]
    G --> H["Closure on finite triangular-disk jet module"]
    H --> I["Finite p-ary Markov chain; exact rational bubble share"]
    I --> J["Hensel lifting fiber across p^k to p^(k+1)"]
    J -->|"p = 2 valuation drop"| K["Codimension-1 parity collapse; 2^(-k) decay"]
    J -->|"Odd prime p >= 3"| L["Stronger nilpotence; distinct decay exponent"]
    H --> M["Inverse limit on Z_p^2 and d-dimensional cochain lift"]
```

Four plain-English mechanisms carry this architecture:

1. **Universal square-root factorization.** The transpose-and-stretch symmetry observed for \((2, 2)\) is not a mod-2 coincidence; it holds identically for every base \(b \ge 2\) and every associative ring. Inserting vertical rays and then horizontal rays is algebraically identical to performing a single horizontal subdivision followed by a coordinate-and-field transpose, twice in a row. This isolates the nonlocal prefix sum into one coordinate at a time and cuts the branching factor of the subdivision tree from \(b^2\) to \(b\).
2. **Umbral contraction on iterated discrete integrals.** Iterated strict prefix sums act as discrete integrals. Passing a discrete integral through a \(b\)-fold spatial subdivision replaces the unit finite difference with a \(b\)-step finite difference. Modulo a prime \(L \nmid b\), this operator stretches without losing precision, blocking any finite-state reduction. Modulo a prime power \(p^k\) when \(b = p\), the binomial coefficients of the \(p\)-step difference are divisible by \(p\), so each increase in integration order loses \(p\)-adic precision quadratically. Beyond a triangular-disk threshold of order roughly \(\sqrt{k}\), all higher iterated prefix sums multiply by \(0 \pmod{p^k}\) and drop out completely.
3. **Finite Markov absorption and Hensel fiber collapse.** Because the nonlocal \((p, p^k)\) recurrence closes exactly on a finite abelian \(p\)-group of weighted prefix-sum jets, a cell is a bubble if and only if its jet state enters an absorbing invariant subgroup. Uniformly sampling child cells turns bubble coverage into the absorption probability of a finite rational Markov chain, guaranteeing exact rationality for every prime power. Lifting from \(p^k\) to \(p^{k+1}\) introduces a finite \(\mathbb{F}_p\)-vector space of carry obstructions—the Hensel lifting fiber. An arithmetic anomaly specific to \(p = 2\) (where \(\binom{2}{2} = 1\) is not divisible by \(2\), unlike \(\binom{p}{2}\) for odd primes) weakens contraction on linear child-index terms, collapsing the lifting fiber to an effectively one-bit parity obstruction and driving a near-halving of the bubble share at each power of \(2\).
4. **Geometric and \(p\)-adic lifting.** Viewing the cell edges as a discrete 1-cochain interprets the cumulative sums as discrete line integrals along coordinate rays, extending the cyclic factorization immediately to \(d \ge 3\) cubical grids. Meanwhile, taking the inverse limit as \(k \to \infty\) embeds the prime-power hierarchy into 1-Lipschitz profinite dynamics on \(\mathbb{Z}_p^2\), directly connecting bubble shares to \(p\)-adic Haar measure and van der Put cylinder expansions.

---

### Load-Bearing Algebraic Machinery

#### 1. Universal Square-Root Factorization

Let \(A\) be any associative unital ring (specializing to \(\mathbb{Z}/m\mathbb{Z}\) in the baseline construction) and fix \(b \ge 2\). On an \(M \times N\) grid of cumulative edge-sum pairs \((P, R)\), define two elementary operations:

* **Horizontal \(b\)-subdivision \(V_b\)**, mapping an \(M \times N\) grid to a \((bM) \times N\) grid for \(0 \le e < b\) via
  \[
  P_1(bp + e, q) = P(p, q), \qquad R_1(bp + e, q) = R(p, q) + (b - 1)(XP)(p, q) + e P(p, q) = T_e(p, q).
  \]
* **Transpose-and-swap \(\tau\)**, mapping an \(M \times N\) grid to an \(N \times M\) grid via \(P^\tau(q, p) = R(p, q)\) and \(R^\tau(q, p) = P(p, q)\), which intertwines the strict prefix sums as \((X F^\tau)(q, p) = (Y F)(p, q)\).

**Proposition (Universal Factorization — Deduced).** *Setting \(S_b = \tau \circ V_b\), the baseline level-transition operator \(\Phi_b(P, R) = (P', R')\) satisfies \(\Phi_b = S_b^2\) identically for all \(b \ge 2\) and every ring \(A\).*

*Verification:* One application of \(S_b\) produces \(\tilde{P}(q, bp+e) = T_e(p, q)\) and \(\tilde{R}(q, bp+e) = P(p, q)\). Since \((X \tilde{P})(q, bp+e) = (Y T_e)(p, q)\), applying \(V_b\) subdivides \(q \mapsto bq + f\) and yields \(\tilde{P}_1(bq+f, bp+e) = T_e(p, q)\) and \(\tilde{R}_1(bq+f, bp+e) = P(p, q) + (b - 1)(Y T_e)(p, q) + f T_e(p, q)\). Applying \(\tau\) swaps coordinates and fields back, recovering \(R'(bp+e, bq+f) = T_e(p, q)\) and \(P'(bp+e, bq+f) = P + (b - 1)Y(T_e) + f T_e\).

This identity also audits the baseline recurrence directly: the order of vertical-then-horizontal ray insertion and the partial-block terms are structurally forced by conjugacy under \(\tau\), and the \(e\)-dependence of \(Y(T_e)\) is tracked automatically because \(Y\) commutes identically with \(V_b\).

#### 2. Umbral Difference Operator and Quadratic \(p\)-Adic Contraction

Along the horizontal coordinate, the subdivision Lemma of `co-scientist-brief.md` states that for \(G(bk + e') = \binom{e'}{s} F(k)\) with \(s \in \{0, 1\}\) and \(a \ge 1\),
\[
(X^a G)(bp + e) = \sum_{j=0}^{a} c_j(b, a, s, e) (X^j F)(p),
\]
where for \(j \ge 1\), \(c_j(b, a, s, e)\) is the coefficient of \(\binom{d - 1}{j - 1}\) in \(g(d) = \sum_{e'=0}^{b-1} \binom{e'}{s} \binom{bd + e - e' - 1}{a - 1}\).

Let \(E\) be the unit upper-index shift on \(\binom{n}{a-1}\) and \(\Delta = E - 1\), so \(\Delta \binom{n}{r} = \binom{n}{r-1}\). Shifting \(d \mapsto d + 1\) shifts the upper index by \(b\), so the block-difference operator is \(\Delta_d = E^b - 1 = (1 + \Delta)^b - 1\). Summing over \(0 \le e' < b\) for \(s = 0\) applies \(\sum_{e'=0}^{b-1} E^{-e'} = \frac{(1+\Delta)^b - 1}{\Delta} E^{-(b-1)}\). Since \(c_j = \Delta_d^{j-1} g(1)\), this gives the exact umbral representations
\[
c_j(b, a, 0, e) = \left. \frac{\bigl((1 + \Delta)^b - 1\bigr)^j}{\Delta} \binom{n}{a - 1} \right|_{n = e}, \qquad
c_j(b, a, 1, e) = \left. \bigl((1 + \Delta)^b - 1\bigr)^{j-1} \sum_{e'=0}^{b-1} e' \binom{b + e - e' - 1}{a - 1} \right|_{\text{eval}}.
\]

**Lemma (Quadratic \(p\)-Adic Contraction Bound — Deduced).** *When \(b = p\) is prime, for every \(1 \le j \le a\) and \(0 \le e < p\):*
\[
v_p\bigl(c_j(p, a, 0, e)\bigr) \ge \left\lceil \frac{pj - a}{p - 1} \right\rceil, \qquad
v_p\bigl(c_j(p, a, 1, e)\bigr) \ge \left\lceil \frac{pj - a - 1}{p - 1} \right\rceil.
\]

*Proof sketch:* Because \(p \mid \binom{p}{r}\) for \(1 \le r < p\), we write \((1 + \Delta)^p - 1 = p\Delta u(\Delta) + \Delta^p\) with \(u(\Delta) \in \mathbb{Z}[\Delta]\). Expanding \(((1+\Delta)^p - 1)^j / \Delta\) gives terms proportional to \(p^{j-r} \Delta^{j - 1 + (p - 1)r}\). Since \(\Delta^m \binom{n}{a-1} = 0\) for \(m > a - 1\), a term survives only when \(r \le \lfloor (a - j)/(p - 1) \rfloor\), leaving a \(p\)-adic valuation at least \(j - \lfloor (a - j)/(p - 1) \rfloor = \lceil (pj - a)/(p - 1) \rceil\). The \(s = 1\) bound follows identically from \(((1+\Delta)^p - 1)^{j-1}\). Crucially, the leading \(j = a\) coefficient for \(s = 1\) is \(c_a(p, a, 1, e) = \binom{p}{2} p^{a-1}\), whose \(p\)-adic valuation is \(a\) for every odd prime \(p \ge 3\) but drops to \(a - 1\) when \(p = 2\).

#### 3. Exact Closure on the Weighted Triangular-Disk Jet Module

For prime \(b = p\) and \(m = p^k\), define the triangular quarter-disk index set
\[
\Delta_k = \left\{ (a, c) \in \mathbb{Z}_{\ge 0}^2 : \binom{a}{2} + \binom{c}{2} < k \right\}
\]
and the finite abelian \(p\)-group of weighted prefix-sum jets
\[
\mathcal{M}_k = \bigoplus_{(a, c) \in \Delta_k} \left( \mathbb{Z}/p^{W_k(a, c)}\mathbb{Z} \right)^2, \qquad W_k(a, c) = k - \binom{a}{2} - \binom{c}{2},
\]
realized on every cell by \(\widetilde{P}_{a,c} = p^{\binom{a}{2}+\binom{c}{2}} X^a Y^c P \pmod{p^k}\) and \(\widetilde{R}_{a,c} = p^{\binom{a}{2}+\binom{c}{2}} X^a Y^c R \pmod{p^k}\). The rank \(2|\Delta_k|\) grows only linearly in \(k\) (asymptotically \(\pi k\)).

**Theorem (Weighted Triangular-Disk Jet Closure — Deduced / Assumed Core Structure).** *For every prime \(p\) and every \(k \ge 1\), the half-step operator \(S_p = \tau \circ V_p\) descends to \(p\) exact linear endomorphisms \(\bar{S}_{p, e} \in \mathrm{End}(\mathcal{M}_k)\) (\(0 \le e < p\)), and the full-step operator \(\Phi_p = S_p^2\) factors faithfully through the \(p^2\) linear endomorphisms \(\Phi_{e,f} = \bar{S}_{p,f} \circ \bar{S}_{p,e} \in \mathrm{End}(\mathcal{M}_k)\).*

*Proof sketch:* By symmetry of \(W_k(a, c) = W_k(c, a)\), \(\tau\) is an automorphism of \(\mathcal{M}_k\). Under \(V_p\), \(Y^c\) commutes with horizontal subdivision, so it suffices to check precision preservation along \(X^a\):
1. For \(X^a Y^c P_1\) and the \(R\) and \(eP\) terms of \(X^a Y^c R_1\), the \(j\)-th summand shifts \((a, c) \mapsto (j, c)\) with \(j \le a\). Since \(\binom{a}{2} \ge \binom{j}{2}\) and \(v_p(c_j) \ge 0\), the required precision never exceeds \(W_k(j, c)\).
2. For the nonlocal term \((p - 1)XP\) in \(R_1\), the \(j\)-th summand shifts \((a, c) \mapsto (j + 1, c)\) with coefficient valuation at least \(v_j = \max(0, \lceil (pj - a)/(p - 1) \rceil)\). Closure requires \(\binom{a}{2} + v_j \ge \binom{j+1}{2}\). At \(j = a\), \(v_a = a\) gives exact equality \(\binom{a}{2} + a = \binom{a+1}{2}\); at \(j = a - 1\), \(\binom{a}{2} + v_{a-1} \ge \binom{a}{2}\); and for \(j \le a - 2\), \(\binom{a}{2} \ge \binom{j+1}{2}\) holds automatically. The \(j = 0\) intra-block term contributes a multiple of \(X Y^c P\), which satisfies \(\binom{a}{2} \ge \binom{1}{2} = 0\) for all \(a \ge 1\).

#### 4. First-Principles Resolution of the \((2, 8)\) Parity Invariant

Specializing to \(p = 2, k = 3\) (\(m = 8\)) immediately explains the empirical observation in `co-scientist-brief.md`. The triangular disk \(\Delta_3\) consists of:
* Weight \(3\) (mod \(8\)): \((0,0), (1,0), (0,1), (1,1)\);
* Weight \(2\) (mod \(4\)): \((2,0), (0,2), (2,1), (1,2)\);
* Weight \(1\) (mod \(2\)): \((2,2)\) alone, since \(\binom{3}{2} = 3\) excludes all indices with \(a \ge 3\) or \(c \ge 3\).

Direct evaluation of \((X^2 G)(2p + e)\) yields \(4 X^2 F + (2e + 1) X F \equiv X F \pmod 2\) for \(s = 0\) and \(2 X^2 F + e X F \equiv e X F \pmod 2\) for \(s = 1\) (with zero intra-block term). Applying \(X^2 Y^2 \pmod 2\) to \(R' = R + XP + eP\) and \(P' = P + Y(R + XP + eP) + f(R + XP + eP)\) when all jets in \(\Delta_3 \setminus \{(2, 2)\}\) are even yields:
\[
X^2 Y^2 R' \equiv X Y R + X^2 Y P + e X Y P \equiv 0 \pmod 2, \qquad
X^2 Y^2 P' \equiv X^2 Y^2(XYP) \equiv X^2 Y^2 P \pmod 2.
\]
Thus \(X^2 Y^2 R \pmod 2\) automatically vanishes on the even-lower-jet locus, while \(X^2 Y^2 P \pmod 2\) is a persistent invariant across all four children. Because the \((XYP)\) term injects \(4 X^2 Y^2 P \pmod 8\) into \(X Y P'\), an odd value of \(X^2 Y^2 P\) perpetually injects \(4 \pmod 8\) and prevents bubble formation, whereas an even value collapses the cell into a bubble.

---

### Prime-Power Scaling: Rational Markov Absorption, Hensel Fiber Collapse, and the \(p = 2\) Anomaly

#### 1. Exact Rationality and the Schreier-Graph Denominator Spectrum

On the finite module \(\mathcal{M}_k\), a cell is a bubble if and only if its jet state belongs to the maximal \(\{\Phi_{e,f}\}\)-invariant subgroup \(\mathcal{B}_k \subseteq \ker(\widetilde{P}_{0,0}, \widetilde{R}_{0,0}, \widetilde{P}_{1,0})\). Starting from the framed unit-square jet \(v_0\) (\(\widetilde{P}_{0,0} = \widetilde{R}_{0,0} = 1\), all other coordinates \(0\)), uniformly sampling child digits \((e, f) \in \{0, \dots, p-1\}^2\) defines a finite-state Markov chain with rational transition matrix \(M_k = \frac{1}{p^2} \sum_{e,f} \Phi_{e,f}\) on the reachable state set \(\mathcal{R}_k \subseteq \mathcal{M}_k\) (and equivalently a \(p\)-ary chain via the half-step \(\bar{S}_{p,e}\)).

**Corollary (Exact Rationality and Transient Dimension — Deduced).** *For every prime \(p\) and every \(k \ge 1\), the asymptotic bubble share \(\beta(p, p^k)\) equals the absorption probability into \(\mathcal{B}_k\) starting from \(v_0\), obtained by solving the rational linear system \((I - Q_k) x = r_k\) on the transient states outside all bottom strongly connected components (BSCCs). Hence \(\beta(p, p^k) \in \mathbb{Q}\) for all \((p, p^k)\).*

This immediately gives two computable spectral invariants:
* **Denominator prime spectrum (Novel Prediction):** Writing \(\beta(p, p^k) = N_k / D_k\) in lowest terms, every prime \(q \neq p\) dividing \(D_k\) must divide \(\det(I - Q_k)\) on the quotient \(\overline{\mathcal{M}}_k = \mathcal{M}_k / \mathcal{B}_k\), and arises from directed cycles of length \(\ell\) in the Schreier graph of \(\{\Phi_{e,f}\}\) via factors of \(p^{2\ell} - 1\). For \((2, 8)\), the odd prime \(5\) in \(D_3 = 40 = 2^3 \cdot 5\) reflects a period-\(2\) full-step (or period-\(4\) half-step) transient cycle since \(5 \mid (2^4 - 1)\).
* **Fractal dimension of the undecided boundary (Deduced):** While the non-bubble set has full Hausdorff dimension \(2\) whenever \(\beta(p, p^k) < 1\), the locus of cells that have neither entered \(\mathcal{B}_k\) nor locked into a permanently non-bubble BSCC decays in area as \(O(\rho(Q_k)^n)\), where \(\rho(Q_k) < 1\) is the spectral radius of the full-step transient matrix \(Q_k\). Its box-counting dimension is \(2 + \log_p \rho(Q_k)\).

By the Chinese Remainder Theorem, for composite \(m = \prod_i p_i^{k_i}\), any prime factor \(L \nmid b\) forces \(\beta(b, m) = 0\), while if every prime dividing \(m\) divides \(b\), the product of the truncated jet automata remains finite and \(\beta(b, m) \in \mathbb{Q}\) (though coupled rather than multiplicative, because all prime-power factors share the same child digits).

#### 2. Codimension-1 Hensel Fiber Collapse and the \(p = 2\) vs. Odd-\(p\) Dichotomy

Comparing the empirical shares \(\beta(2, 8) = 17/40 = 0.425\) and \(\beta(2, 16) \approx 0.2138787\) reveals a striking ratio \(\beta(2, 16)/\beta(2, 8) \approx 0.503244\), remarkably close to \(1/2\) despite the rapid growth of \(\mathcal{M}_k\). To explain this scaling across the projective tower \(\cdots \to \mathcal{M}_{k+1} \xrightarrow{\pi_k} \mathcal{M}_k \to \cdots\), define the **Hensel lifting fiber**
\[
F_k = \pi_k^{-1}(\mathcal{B}_k) / \mathcal{B}_{k+1}.
\]
Because \(\ker(\pi_k)\) is killed by \(p\), \(F_k\) is a finite \(\mathbb{F}_p\)-vector space encoding the exact mod-\(p\) carry obstructions that prevent a mod-\(p^k\) bubble from lifting to a mod-\(p^{k+1}\) bubble.

**Hypothesis (Codimension-1 Hensel Fiber Collapse and the \(p = 2\) Anomaly — Novel Prediction).** *Under the Markov walk \(M_{k+1}\) restricted to \(\pi_k^{-1}(\mathcal{B}_k)\):*
1. *For \(p = 2\), the \(s = 1\) valuation drop \(v_2(\binom{2}{2} 2^{j-1}) = j - 1\) keeps the boundary stratum of \(\Delta_{k+1}\) coupled to lower-order linear child-index terms, causing the exit distribution on \(F_k\) to collapse onto a single effective parity functional (generalizing \(X^2 Y^2 P \pmod 2\) at \(k = 3\)). Consequently, the conditional bubble-survival probability \(\beta(2, 2^{k+1}) / \beta(2, 2^k)\) converges to \(1/2\) as \(k \to \infty\), yielding exponential decay \(\beta(2, 2^k) \sim C_2 \cdot 2^{-k}\).*
2. *For odd primes \(p \ge 3\), where \(v_p(\binom{p}{2} p^{j-1}) = j\) eliminates this valuation drop, the induced action of \(\Phi_{e,f}\) on the boundary of \(\Delta_{k+1}\) is strictly more nilpotent. As a result, odd primes exhibit a qualitatively different scaling exponent \(\beta(p, p^k) \sim C_p \cdot p^{-\gamma_p k}\) with \(\gamma_p \neq 1\) (or a distinct fiber-obstruction codimension).*

---

### Cross-Disciplinary Correspondences and Generalizations

1. **Multidimensional \(p\)-Automatic Sequences and Compact Congruence Linear Schemes.**
   The finite deterministic automaton \(\bar{S}_{p,e} : \mathcal{M}_k \to \mathcal{M}_k\) proves that the \((p, p^k)\) cell-state array is a 2D \(p\)-automatic sequence, bridging directly to the prime-power congruence automata of Rowland and Yassawi [cite: 356, 357] (2015–2025) and to the classical incidence-matrix rational density property for ordinary automatic sequences, as well as its extension in Adamczewski, Drmota, and Müllner (2021), "(Logarithmic) densities for automatic sequences along primes and squares" (*Transactions of the American Mathematical Society*, 375(1), 455–499; arXiv:2009.14773), which develops methods to transfer density results from primitive to general automatic sequences and analyzes computable and rational densities (along subsequences such as primes and squares) [cite: 280, 358] via final strongly connected components and automaton incidence matrices. Crucially, while the naive state-space cardinality \(|\mathcal{M}_k|\) grows super-exponentially as \(p^{\Theta(k^2)}\), the linearity of \(\Phi_{e,f} \in \mathrm{End}(\mathcal{M}_k)\) provides a \(p\)-regular linear representation \((u, \mu, v)\) (a Congruence Linear Scheme) over \(\mathbb{Z}/p^k\mathbb{Z}\) of matrix dimension only \(2|\Delta_k| \sim \pi k\). This enables \(O(k^3 \log n)\) single-cell evaluation and exact symbolic reduction of \(\mathcal{R}_k\) without enumerating \(\mathcal{M}_k\). Conversely, in the coprime regime \(L \nmid b\), recasting the grid as a bivariate formal power series \(F(x, y) \in \mathbb{F}_L[[x, y]]^2\) converts \(X, Y\) into rational multipliers \(x(1-x)^{-1}, y(1-y)^{-1}\) and subdivision into the inverse of a bivariate Cartier operator \(U_b\); the mismatch between the subdivision base \(b\) and the Frobenius characteristic \(L\) aligns with Cobham-type base-independence obstructions and the absence of constant-zero configurations in linear cellular automaton spacetimes over \(\mathbb{F}_L\).

2. **\(p\)-Adic 1-Lipschitz Dynamics and van der Put Cylinders on \(\mathbb{Z}_p^2\).**
   Level-\(n\) cells of the \(p^n \times p^n\) grid correspond bijectively to \(p\)-adic clopen balls of radius \(p^{-n}\) in \(\mathbb{Z}_p^2\), which can be analyzed using 2D products \(\chi(m, x)\chi(m', y)\) of van der Put basis functions (where \(\chi(m, x)\) is the characteristic function of the \(p\)-adic ball of radius \(p^{-\lfloor \log_p m \rfloor - 1}\) centered at \(m\) for \(m \ge 1\), and of radius \(p^{-1}\) centered at \(0\) for \(m = 0\) [cite: 359]). This connects directly to Vladimir Anashin's (2012) \(p\)-adic theory of 1-Lipschitz automata (including the correspondence between 1-Lipschitz maps on \(\mathbb{Z}_p\) and automaton functions and the finiteness criterion via van der Put series) [cite: 360], to Anashin, Khrennikov, and Yurova's (2011) characterization of ergodicity and measure preservation of 1-Lipschitz \(p\)-adic dynamical systems on \(\mathbb{Z}_p\) in terms of the van der Put basis, and to later multivariate extensions of van der Put bases on \(\mathbb{Z}_p^d\) (such as Bolivar-Barbosa, Leon-Cardenal, and Rodriguez-Vega, 2020) [cite: 255]. The projective limit \(\mathcal{M}_\infty = \varprojlim_k \mathcal{M}_k\) therefore lifts \(\Phi_p\) to a continuous 1-Lipschitz dynamical system on \(\mathbb{Z}_p^2\). Under the Hensel fiber collapse hypothesis, the limiting \(p\)-adic bubble density \(\beta(p, \infty) = \lim_{k \to \infty} \beta(p, p^k)\) equals \(0\) (so \(\mathbb{Z}_p\)-bubbles have Haar measure \(0\), matching the coprime no-bubble regime over \(\mathbb{Z}\)), and the decay exponent \(\gamma_p = \lim_{k \to \infty} (-\log_p \beta(p, p^k))/k\) measures the \(p\)-adic Minkowski codimension of the \(\mathbb{Z}_p\)-bubble locus. Meanwhile, in the special coprime subcase \(L \mid b - 1\), the nonlocal terms vanish modulo \(L\) and \(\Phi_b\) collapses to the invertible local affine map \(R' = R + eP, P' = P + fR'\) on \((\mathbb{Z}/L\mathbb{Z})^2\)—a time-reversible local isometry whose orbits never hit \((0, 0)\).

3. **Discrete Cubical 1-Cochains and \(d\)-Dimensional Cyclic Factorization.**
   Interpreting \((h, v)\) as a discrete 1-cochain on the \(b^n \times b^n\) cubical mesh makes \((P, R)\) the discrete line integrals (duality pairings) along rigid coordinate rays from the top and left boundaries. This coordinate-free interpretation generalizes canonically to \(d \ge 3\) dimensions on a \(b^n \times \dots \times b^n\) cubical grid with \(d\) cumulative \((d-1)\)-hyperplane sums \((P^{(1)}, \dots, P^{(d)})\) and strict prefix sums \(X_1, \dots, X_d\): define the single-axis subdivision \(V_{b, 1}\) along axis \(1\) by keeping \(P^{(1)}, \dots, P^{(d-1)}\) constant across the \(b\) sub-slices and updating \(P^{(d)}(bp_1 + e, p_2, \dots, p_d) = P^{(d)} + (b - 1)(X_1 P^{(1)}) + e P^{(1)}\), and let \(\sigma_d\) be the cyclic coordinate-and-field shift \((p_1, \dots, p_d) \mapsto (p_2, \dots, p_d, p_1)\) and \((P^{(1)}, \dots, P^{(d)}) \mapsto (P^{(2)}, \dots, P^{(d)}, P^{(1)})\). The full \(d\)-dimensional ray-crossing operator is then \(\Phi_{b, d} = (\sigma_d \circ V_{b, 1})^d\).

   **Conjecture (\(d\)-Dimensional Quarter-Ellipsoid Closure — Novel Prediction).** *For prime \(b = p\) and \(m = p^k\), \(\Phi_{p, d}\) closes identically on the finite \(d\)-dimensional quarter-ellipsoid jet module with precision \(W_k(a_1, \dots, a_d) = \max(0, k - \sum_{i=1}^d \binom{a_i}{2})\), yielding exact rational bubble volumes \(\beta_d(p, p^k) \in \mathbb{Q}\) for all \(d \ge 2\) and \(k \ge 1\).*

---

### Computable Invariants, Falsifiable Tests, and Limitations

The framework can be tested directly using standard sparse linear algebra and breadth-first automaton exploration—no exotic infrastructure is required.

| Target Regime / Test | Concrete Prediction | Verification / Falsification Criterion |
| :--- | :--- | :--- |
| **\((b, m) = (2, 8)\)** | Breadth-first reachability on \(\mathcal{M}_3\) (rank \(18\), ambient \(42\) bits) under \(\bar{S}_{2, e}\) closes finitely, and \((I - Q_3) x = r_3\) yields \(\beta(2, 8) = 17/40\) with \(5 \mid \det(I - Q_3)\) from a transient Schreier cycle. | Falsified if the Markov absorption probability disagrees with \(17/40\) or if any reachable jet in \(\mathcal{M}_3\) has non-deterministic child transitions. |
| **\((b, m) = (2, 16)\)** | **Order-3 jet threshold:** \(\Delta_4\) adds \((3,0), (0,3), (3,1), (1,3) \pmod 2\) and promotes \((2,2)\) to \(\pmod 4\), while \((3,2)\) remains excluded. Solving \((I - Q_4) x = r_4\) yields an exact rational fraction matching \(0.2138787\dots\). | Falsified if \((2, 16)\) cell fates depend on \(X^3 Y^2 P\) or if the exact rational absorption probability disagrees with \(0.2138787\dots\) at any reported digit. |
| **Odd prime powers \((3, 9), (3, 27)\)** | \(\mathcal{M}_2\) for \((3, 9)\) closes with top stratum \((2,0), (0,2), (2,1), (1,2) \pmod 3\) (\(W_2(2,2) = 0\)); \(\mathcal{M}_3\) for \((3, 27)\) adds \(X^2 Y^2 P \pmod 3\). The ratio \(\beta(3, 27)/\beta(3, 9)\) departs from \(1/3\) due to the absence of the \(s = 1\) valuation drop. | Compute \(\beta(3, 9)\) and \(\beta(3, 27)\) via \(\bar{S}_{3, e}\) reachability, cross-check against direct grid simulation to level \(n = 6\), and test whether the decay exponent differs from \(\gamma_2 = 1\). |
| **Hensel fiber scaling \((2, 2^k)\)** | On the lifting fiber \(F_k = \pi_k^{-1}(\mathcal{B}_k)/\mathcal{B}_{k+1}\) for \(k = 1, 2, 3, 4\), the conditional survival ratio \(\beta(2, 2^{k+1})/\beta(2, 2^k)\) approaches \(1/2\), and \(2^k \beta(2, 2^k)\) stabilizes toward a positive constant \(C_2\). | Compute exact \(\beta(2, 4)\) and \(\beta(2, 16)\) (and Monte Carlo / compressed-automaton \(\beta(2, 32)\)). Falsified if \(\beta(2, 2^k)\) plateaus at a positive limit \(\beta(2, \infty) > 0\) or decays at a rate substantially different from \(2^{-k}\). |

#### Known Limitations and Open Edge Cases

1. **Composite bases with \(v_p(b) \ge 2\) (e.g., \(b = 4, m = 16\)).** When \(b = p^v\) with \(v \ge 2\), Kummer's theorem gives \(v_p(\binom{b}{r}) = v - v_p(r) < v\) whenever \(p \mid r\). While the leading coefficient \(c_a = b^a\) still forces finite-order truncation, the prime-base valuation bound \(\lceil (pj - a)/(p - 1) \rceil\) requires a Kummer carry correction at intermediate \(j < a\). Determining the sharp precision function \(W_{b, p^k}(a, c)\) for composite bases remains open.
2. **State-space growth for \(k \ge 5\).** Although \(\mathcal{M}_k\) has linear rank \(\sim \pi k\) and guarantees finiteness for all \(k\), the reachable state set \(|\mathcal{R}_k|\) can still grow rapidly with \(k\). Quotienting by \(\mathcal{B}_k\) and using the half-step \(\bar{S}_{p, e}\) makes \(k = 3\) and \(k = 4\) directly computable, whereas exact rational shares for \(k \ge 5\) will likely require symbolic compression via the \(O(k)\)-dimensional Congruence Linear Scheme or incremental \(p\)-adic lifting of the transition operator modulo successive powers of \(p\).
3. **Empirical status of the \(2^{-k}\) scaling law.** The ratio \(0.2138787 / 0.425 \approx 0.5032\) is only a single step between \(k = 3\) and \(k = 4\). While the Hensel fiber mechanism and the \(v_2(\binom{2}{2}) = 0\) valuation drop provide a concrete algebraic explanation for why \(p = 2\) behaves anomalously, rigorously proving that \(\beta(2, 2^{k+1}) / \beta(2, 2^k) \to 1/2\) (and ruling out convergence to a positive \(2\)-adic Haar measure \(\beta(2, \infty) > 0\)) requires analyzing the stationary distribution on \(F_k\) for general \(k\), with \(\beta(2, 4)\), \(\beta(2, 16)\), and \(\beta(2, 32)\) serving as the decisive computational checks.

## How this idea was made

No parent idea is recorded.

## References
<!-- citation_style: ieee -->

[255] [**arXiv:2001.06455v3 \[math.NT\] 4 Oct 2021**](https://arxiv.org/pdf/2001.06455), *arxiv.org*.

[280] B. Adamczewski, M. Drmota, and C. Müllner, [**(Logarithmic) densities for automatic sequences along primes and squares**](https://arxiv.org/abs/2009.14773), *arxiv.org*, 2020.

[356] [**Automatic congruences for diagonals of rational functions. - Open Research Online**](https://oro.open.ac.uk/67095/), *open.ac.uk*.

[357] A. Malik and A. Straub, [**Divisibility properties of sporadic Ap\'ery-like numbers**](https://arxiv.org/abs/1508.00297), *arxiv.org*, 2015.

[358] [**(Logarithmic) Densities for Automatic Sequences along Primes and Squares - reposiTUm**](https://repositum.tuwien.at/handle/20.500.12708/138243), *tuwien.at*.

[359] D. Lin, T. Shi, and Z. Yang, [**Ergodic Theory Over ${\F}_2\[\[T\]\]$**](https://arxiv.org/abs/1103.2968), *arxiv.org*, 2011. 10.1016/j.ffa.2011.11.001

[360] V. Anashin, [**Automata finiteness criterion in terms of van der Put series of automata   functions**](https://arxiv.org/abs/1112.5089), *arxiv.org*, 2011. 10.1134/S2070046612020070

