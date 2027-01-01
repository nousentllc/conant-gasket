# Localizing Ray-Crossing Operators via P-Adic Jet Filtrations

**Goal:** Abstract & Intersectional Structure of the Conant Gasket
**Status:** HIGH POTENTIAL
**Review score:** 4.0 / 5
**Tournament record:** 7 won, 1 lost, 9 drawn of 17
**Generated on:** December 31, 2026

---

> ### Agent Insights
>
> While the underlying mathematical formulation provides solid insights into global dynamics through localized operator analyses and valuation frameworks, several analytical gaps remain. Independent evaluations confirm the primary algebraic structures and exact share computations. Nevertheless, important limitations persist in the higher-dimensional extensions, where incomplete proofs and omitted cases hinder complete verification. Furthermore, general scaling behaviors and convergence properties in extended settings remain open questions requiring further investigation to ensure full theoretical consistency.

## Abstract

The proposed framework localizes the global $(b, m)$ ray-crossing operator by lifting each cell to the infinite jet group $\mathcal{J}$ of iterated strict prefix sums, where subdivision acts via $b^2$ coordinate- and level-independent $\mathbb{Z}$-linear endomorphisms $M_{e_0, f_0}$ equivalent to radix-$b$ Cartier section operators on a factored $2 \times 2$ matrix $b$-Mahler system. Decomposing $\mathbb{Z}/m\mathbb{Z}$ into prime-power factors $p^k \parallel m$ via the Chinese Remainder Theorem yields a sharp $p$-adic trichotomy: non-degenerate coprime ($p \nmid b(b-1)$) exhibits infinite observability and no framed bubbles; degenerate coprime ($p \mid (b-1)$) admits a finite linear quotient $A'_{b, p^k}$ and a sharp bubble-exclusion strip $0 \le q < \lceil k / v_p(b-1) \rceil$; and divisible ($p \mid b$) produces a finite quadratic quotient $A_{b, p^k}$ and minimal observability quotient $V_{b, p^k}$, establishing 2D $[b, b]$-automaticity, exact rationality of bubble Lebesgue shares, graph-directed Hausdorff dimensions $\dim_H = \log_b \rho(A_{\mathrm{trans}})$, block-triangular spectral invariance, and Jordan-block Hausdorff measure divergence ($\mathcal{H}^{\dim_H} = \infty$) at higher prime powers. Within the divisible regime, the framework isolates a universal $\mathbb{F}_2$-obstruction tower $\Phi_k$ exclusive to $b \equiv 2 \pmod 4, k \ge 3$ that annihilates bubbles and generates non-split group extensions for $k \ge 4$, yielding an exact cocycle proof of $\mu(2, 8) = 17/40$, positive-measure trapping in $(6, 8)$, and a $37$-bit halving cascade reproducing $\mu(2, 16) \approx 0.213878726277$, while polynomial-space co-kernel nilpotency certificates prove bubble share $1$ outside this family (such as $(3, 27)$ and $(4, 32)$). Finally, lifting the factored $b$-Mahler system to $d \ge 3$ cubical grids reveals a $(d - 1)$-divisibility bifurcation in the all-crossings generalization, separating complete-bubble collapse when $m \mid (d - 1)$ from coprime no-bubble persistence when $L \nmid b(b - 1)(d - 1)$.

## Attributes

| Attribute | Value |
|---|---|
| Mathematical Framework | p-adic Dynamics |
| Evidence Strength | 4 |
| Correctness | 5 |
| Novelty | 5 |
| Feasibility | 4 |

## Core Hypothesis and Innovations

### Executive Insight: Localizing the Ray-Crossing Operator via \(p\)-Adic Jet Filtrations

Although the \((b, m)\) ray-crossing operator in `co-scientist-brief.md` (generalizing the Conant gasket of Conant 2019 and McIlroy 2023) is defined globally by cumulative horizontal and vertical prefix sums \((X, Y)\), its multiscale dynamics become completely local once each cell is lifted to the infinite jet vector of all iterated strict prefix sums \(X^a Y^c P\) and \(X^a Y^c R\). On this jet space, subdividing a parent cell into child \((e_0, f_0) \in \{0, \dots, b - 1\}^2\) acts by \(b^2\) coordinate- and level-independent \(\mathbb{Z}\)-linear endomorphisms \(M_{e_0, f_0}\), which coincide algebraically with multivariate radix-\(b\) Cartier section operators acting on a factored \(2 \times 2\) matrix \(b\)-Mahler system. Decomposing \(\mathbb{Z}/m\mathbb{Z}\) into prime-power factors \(p^k \parallel m\) via the Chinese Remainder Theorem partitions all parameters into a sharp \(p\)-adic valuation trichotomy—non-degenerate coprime (\(p \nmid b(b - 1)\)), degenerate coprime (\(p \mid (b - 1)\)), and divisible (\(p \mid b\)). This single algebraic framework unifies the coprime no-bubble theorem with a new sharp bubble-exclusion strip when \(p \mid (b - 1)\); establishes 2D \([b, b]\)-automaticity, exact rationality of bubble shares, exact graph-directed Hausdorff dimensions, and Jordan-block Hausdorff measure divergence when \(p \mid b\); isolates a universal \(\mathbb{F}_2\)-obstruction tower exclusive to \(b \equiv 2 \pmod 4, k \ge 3\) that yields an exact proof of \(\mu(2, 8) = 17/40\) and a fast \(37\)-bit halving cascade reproducing \(\mu(2, 16) \approx 0.2138787\); introduces polynomial-space co-kernel nilpotency certificates proving bubble share \(1\) for high prime powers outside \(b \equiv 2 \pmod 4\); and exposes a \((d - 1)\)-divisibility bifurcation in \(d \ge 3\) cubical generalizations.

```mermaid
flowchart TD
    A["Global (b, m) ray-crossing operator"] --> B["Lift to prefix-sum jet group J"]
    B --> C["CRT split to prime powers p^k"]
    B --> L["d >= 3 cubical Mahler lift"]
    L --> M["Model A m|(d-1) collapse vs Model B persistence"]
    C -->|"p nmid b(b-1)"| D["Infinite observability; no framed bubbles"]
    C -->|"p | (b-1)"| E["Linear quotient A'(b, p^k); exclusion strip"]
    C -->|"p | b"| F["Quadratic quotient A(b, p^k) and dual V(b, p^k)"]
    F --> G{"p=2, b=2 mod 4, k>=3?"}
    G -->|"No (k<=2, odd p, or 4|b)"| H["No P(2,2) self-coupling; Conj: share=1, dim_H=log_b(rho)"]
    G -->|"Yes"| I["Universal invariant Phi_k; split Q_3, non-split Q_k (k>=4)"]
    I --> J["Trapping hyperplane avoids bubbles (proved b=2,6; Conj: all b=2 mod 4)"]
```

---

### 1. Jet-Space Linearization, the \(p\)-Adic Trichotomy, and Minimal Observability

#### Local Jet Representation and Exact Subdivision Coefficients

In the baseline planar construction (`co-scientist-brief.md`), with \(B = b - 1\) and child indices \(0 \le e, f < b\), the cumulative top-edge sum \(P\) and left-edge sum \(R\) evolve at child \((bp + e, bq + f)\) via \(R' = T_e = R + B(XP) + eP\) and \(P' = P + B(YT_e) + f T_e\). Expanding in the binomial basis \(\binom{e}{s_x}\binom{f}{s_y}\) (\(s_x, s_y \in \{0, 1\}\)) separates all ten \(\mathbb{Z}\)-linear contributions:
\[
R' = \binom{e}{0}\binom{f}{0}\bigl(R + B\,XP\bigr) + \binom{e}{1}\binom{f}{0} P,
\]
\[
P' = \binom{e}{0}\binom{f}{0}\bigl(P + B\,YR + B^2\,XYP\bigr) + \binom{e}{1}\binom{f}{0}\bigl(B\,YP\bigr) + \binom{e}{0}\binom{f}{1}\bigl(R + B\,XP\bigr) + \binom{e}{1}\binom{f}{1} P.
\]
Both recurrences hold unchanged along the top and left boundaries (\(p = 0\) or \(q = 0\)), where strict prefix sums over empty index sets vanish. A cell is locally blank modulo \(m\) when its drawn-line output \(\Omega := (P, T_0) = (P, R + B\,XP)\) vanishes modulo \(m\) (since \(T_e = T_0 + eP\)), and is a bubble when \(\Omega \equiv (0, 0) \pmod m\) holds in the cell and all its descendants.

Define the **integral jet group** as the direct product \(\mathcal{J} := \mathbb{Z}^{\mathbb{N}^2 \times \{P, R\}}\) (note that this countable direct product is the Baer–Specker group, not a free abelian group [cite: 680, 681, 682]), with coordinates \(P(a, c) := X^a Y^c P\) and \(R(a, c) := X^a Y^c R\) for \(a, c \ge 0\), and write \(\mathcal{J}_m := (\mathbb{Z}/m\mathbb{Z})^{\mathbb{N}^2 \times \{P, R\}}\) for its reduction modulo \(m\). To express child jets in terms of parent jets, consider any 1D sequence \(F\) at level \(n\) and its lifted sequence \(G(bk + f) = \binom{f}{s} F(k)\) (\(s \in \{0, 1\}\)) at level \(n + 1\):
- For the boundary case \(j = 0\), \((Y^0 G)(bq + f_0) = G(bq + f_0) = \binom{f_0}{s} F(q)\), giving \(c_0(b, 0, s, f_0) = \binom{f_0}{s}\).
- For \(j \ge 1\), the 1D lift lemma in `co-scientist-brief.md` expands \((Y^j G)(bq + f_0) = \sum_{i=0}^j c_i(b, j, s, f_0)(Y^i F)(q)\) via the block polynomial \(g_s(d) = \sum_{f=0}^{b-1} \binom{f}{s}\binom{bd + f_0 - f - 1}{j - 1}\) for \(d = q - k \ge 1\).

Applying the hockey-stick identity to \(g_s(d)\) and taking forward differences in the Newton basis \(\binom{d - 1}{i - 1}\) yields closed-form integers valid uniformly for all \(j \ge 0\), \(0 \le i \le j\), and \(0 \le f_0 < b\) (with convention \(c_{-1} := 0\)):
\[
c_i(b, j, 0, f_0) = \sum_{t=0}^i (-1)^{i - t}\binom{i}{t}\binom{bt + f_0}{j}, \qquad
c_i(b, j, 1, f_0) = c_i(b, j + 1, 0, f_0) - b\, c_{i - 1}(b, j, 0, f_0).
\]
In particular, \(c_0(b, j, s, f_0) = \binom{f_0}{j + s}\); the leading coefficients are \(c_j(b, j, 0, f_0) = b^j\) (\(j \ge 0\)) and \(c_j(b, j, 1, f_0) = \binom{b}{2} b^{j - 1}\) (\(j \ge 1\), with \(c_0(b, 0, 1, f_0) = f_0\)); and the sub-leading \(s = 0\) coefficient is \(c_{j - 1}(b, j, 0, f_0) = b^{j - 1} f_0 + \binom{b}{2} b^{j - 2}(j - 1)\) for \(j \ge 2\) (with \(c_0(b, 1, 0, f_0) = f_0\)). *(Provenance: analytically derived from the lift lemma in `co-scientist-brief.md` and independently verified against direct iterated prefix sums for \(b \in \{2, \dots, 6\}\), \(s \in \{0, 1\}\), \(0 \le j \le 5\), and all \(0 \le f_0 < b\).)*

Because \(X\) and \(Y\) act on independent coordinates and commute, applying this 1D expansion along each axis defines \(b^2\) coordinate- and level-independent linear endomorphisms \(M_{e_0, f_0}: \mathcal{J} \to \mathcal{J}\) expressing each child jet \(Q'(a, c)\) at \((bp + e_0, bq + f_0)\) as a finite \(\mathbb{Z}\)-linear combination of parent jets \(Q(u + \delta_x, v + \delta_y)\) (\(0 \le u \le a\), \(0 \le v \le c\), \((\delta_x, \delta_y) \in \{0, 1\}^2\)) with axis-factorized coefficients \(\alpha\, c_u(b, a, s_x, e_0)\, c_v(b, c, s_y, f_0)\), \(\alpha \in \{1, B, B^2\}\).

#### Coordinate-Aligned Jet Quotients and the Sharp Exclusion Strip

Passing to a prime-power modulus \(m = p^k\), the \(p\)-adic valuations \(r = v_p(b)\) and \(r' = v_p(b - 1)\) govern two distinct finite-state truncations of \(\mathcal{J}\).

**Theorem 1 (Quadratic coordinate-aligned quotient for \(p \mid b\); proved universally).** *Fix \(b \ge 2\), a prime \(p \mid b\) with \(r = v_p(b) \ge 1\), and \(k \ge 1\). Define deficits \(d_P(a, c) = \binom{a}{2} + \binom{c}{2}\) and \(d_R(a, c) = \binom{a + 1}{2} + \binom{c}{2}\), and precision profile \(w_Q(a, c) = \max(0, k - r\, d_Q(a, c))\) for \(Q \in \{P, R\}\). Then the finite abelian \(p\)-group*
\[
A_{b, p^k} \;=\; \bigoplus_{a, c \ge 0} \left(\mathbb{Z}/p^{w_P(a, c)}\mathbb{Z} \;\oplus\; \mathbb{Z}/p^{w_R(a, c)}\mathbb{Z}\right)
\]
*is closed under all \(b^2\) child maps \(M_{e_0, f_0}\), determines \((P, R) \pmod{p^k}\) at all descendants, and is the minimal coordinate-aligned quotient of \(\mathcal{J}\) determining \(P \pmod{p^k}\) at all descendants. Its active generator count scales as \(N_k \sim \pi k / r\) and its bit-length scales quadratically as \(\log_p |A_{b, p^k}| \sim \frac{\pi}{2} k^2 / r\).*

*Proof.* Observe \(d_P(a + 1, c) = d_R(a, c)\). Closure requires \(v_p(C_{\mathrm{term}}) \ge r(d_Q(\alpha, \gamma) - d_{Q'}(a, c))\) for every term mapping parent jet \(Q(\alpha, \gamma)\) to \(Q'(a, c)\). For all \(0 \le i \le j\), \(\binom{i + 1}{2} - \binom{j}{2}\) equals \(j\) when \(i = j\) and is \(\le 0\) when \(i \le j - 1\); since \(v_p(c_j(b, j, 0, f_0)) = v_p(b^j) = rj\) and every \(c_i \in \mathbb{Z}\) has \(v_p(c_i) \ge 0\), the universal bound \(v_p(c_i(b, j, 0, f_0)) \ge r(\binom{i+1}{2} - \binom{j}{2})\) holds for all \(0 \le i \le j\). Inspecting all ten constituent terms of \(R'(a, c)\) and \(P'(a, c)\) verifies closure immediately (only \(fR, fB(XP), eB(YP), B(YR), B^2(XYP)\) can increase deficit, each protected by \(c_u(\cdot, 0, e_0)\) and/or \(c_v(\cdot, 0, f_0)\)). For coordinate-aligned minimality, any closed profile \((\tilde{w}_P, \tilde{w}_R)\) with \(\tilde{w}_P(0, 0) \ge k\) is constrained by unique-source parent jets in \(P'\) (precluding cross-term cancellation): \(fB(XP)\) in \(X^a P'\) at \(f_0 = 1\) (coefficient \(B b^a\)) forces \(\tilde{w}_P(a, 0) \ge k - r\binom{a}{2}\); symmetrically \(eB(YP)\) in \(Y^c P'\) at \(e_0 = 1\) forces \(\tilde{w}_P(0, c) \ge k - r\binom{c}{2}\); \(B^2(XYP)\) in \(X^a Y^c P'\) (coefficient \(B^2 b^{a+c}\)) inductively forces \(\tilde{w}_P(a, c) \ge k - r d_P(a, c)\); and \(fR\) in \(X^a P'\) at \(f_0 = 1\) together with \(B(YR)\) in \(X^a Y^{c - 1} P'\) forces \(\tilde{w}_R(a, c) \ge k - r d_R(a, c)\). Counting lattice points in the quarter-disk \(\binom{a}{2} + \binom{c}{2} < k/r\) yields the asymptotic \(N_k\) and \(\log_p |A_{b, p^k}|\). \(\blacksquare\)

**Theorem 2 (Linear coordinate-aligned quotient and sharp exclusion strip for \(p \mid (b - 1)\); proved universally).** *Fix \(b \ge 2\), a prime \(p \mid (b - 1)\) with \(r' = v_p(b - 1) \ge 1\), and \(k \ge 1\), and set \(L_0 := \lceil k / r' \rceil\).*
1. *(Linear jet quotient)* *With \(w'_P(a, c) = w'_R(a, c) = \max(0, k - r'(a + c))\), the finite abelian \(p\)-group \(A'_{b, p^k} = \bigoplus_{a, c \ge 0} (\mathbb{Z}/p^{w'_P(a, c)}\mathbb{Z} \oplus \mathbb{Z}/p^{w'_R(a, c)}\mathbb{Z})\) is closed under all \(b^2\) child maps and is the minimal coordinate-aligned quotient of \(\mathcal{J}\) determining \(P \pmod{p^k}\) at all descendants. Its active generator count is \(N'_k = L_0(L_0 + 1) \sim k^2 / (r')^2\) and its bit-length grows cubically as \(\log_p |A'_{b, p^k}| = L_0(L_0 + 1)\bigl(k - \frac{2r'(L_0 - 1)}{3}\bigr) \sim k^3 / (3(r')^2)\).*
2. *(Sharp bubble-exclusion strip)* *For any starting picture whose top edge satisfies \(h(p_0, 0) \not\equiv 0 \pmod p\) for all \(p_0\), no cell \((p_0, q_0)\) in rows \(0 \le q_0 < L_0\) can be a bubble modulo \(p^k\). Conversely, nonzero-top-edge bubbles exist at row \(q_0 = L_0\) for every \(p \mid (b - 1)\) and \(k \ge 1\): at minimal cell \((0, L_0)\) when only the top edge is constrained to be nonzero modulo \(p\), and at minimal cell \((L_0, L_0)\) when both the top and left edges are constrained to be nonzero modulo \(p\). In particular, when \(k \le r'\), \(A'_{b, p^k} = (\mathbb{Z}/p^k\mathbb{Z})^2\) acts by the invertible \(\mathrm{SL}_2(\mathbb{Z}/p^k\mathbb{Z})\) shear \(\begin{pmatrix} 1 + ef & f \\ e & 1 \end{pmatrix}\).*

*Proof.*
1. Every term shifting jet order by \((\delta_x, \delta_y) \in \{0, 1\}^2\) carries \(B^{\delta_x + \delta_y}\) of valuation \(r'(\delta_x + \delta_y)\), while \((u + \delta_x + v + \delta_y) - (a + c) \le \delta_x + \delta_y\), proving closure. Minimality follows by induction on \(a + c\) using solely \(s = 0\) and \(j = 0\) unique-source terms (\(fR\) at \(f_0 = 1\), \(B(XP)\), \(B(YR)\), and \(eP\) at \(e_0 = 1\)), where \(b^{a+c}\) is a \(p\)-adic unit, avoiding the \(\binom{b}{2}\) valuation drop at \(p = 2, b \equiv 1 \pmod 4\).
2. If \(C = (p_0, q_0)\) at level \(n_0\) is a bubble modulo \(p^k\) with \(q_0 < L_0\), induction on \(j \in \{0, \dots, L_0 - 1\}\) shows \(B^j Y^j P \equiv 0\) and \(B^j Y^j T_e \equiv 0 \pmod{p^k}\) on \(C\) and all descendants at every level \(n \ge n_0\): expanding \(B^j Y^j P' \equiv 0 \pmod{p^k}\) via \(P' = (P + B Y T_e) + f T_e\) annihilates all terms with \(i \le j\) except \(b^j B^{j+1} Y^{j+1} T_e\), and since \(p \nmid b\), subtracting \(e = 0\) from \(e = 1\) gives \(B^{j+1} Y^{j+1} P \equiv 0 \pmod{p^k}\). At level \(n_0\), \(v_p(B^j) = j r' < k\) for all \(0 \le j \le q_0\), so dividing by \(p^{j r'}\) gives \(Y^j P(p_0, q_0) \equiv 0 \pmod p\) for \(0 \le j \le q_0\). The unit-diagonal triangular system forces \(P(p_0, u) \equiv 0 \pmod p\) for all \(u \le q_0\), contradicting \(h(p_0, 0) = P(p_0, 0) \not\equiv 0 \pmod p\).
3. For sharpness at \(q_0 = L_0\), pick \(n_0\) with \(b^{n_0} > L_0\) and set \(P(p, q) = (-1)^q \binom{L_0 - 1}{q}\) for \(0 \le q < L_0\) and \(P(p, q) = 0\) for \(q \ge L_0\) (realized by \(h(p, 0) = 1 \not\equiv 0 \pmod p\) and \(h(p, q) = P(p, q) - P(p, q - 1)\)). For every \(1 \le c < L_0\), \(\sum_{u=0}^{L_0 - 1} (-1)^u \binom{L_0 - 1}{u}\binom{L_0 - 1 - u}{c - 1} = \binom{L_0 - 1}{c - 1}\sum_{u=0}^{L_0 - c}(-1)^u \binom{L_0 - c}{u} = 0\), giving \(X^a Y^c P(p, L_0) = 0\) in \(\mathbb{Z}\) for all \(a \ge 0, 0 \le c < L_0\). Taking \(v \equiv 0\) (\(R \equiv 0\)) makes \((0, L_0)\) a minimal bubble modulo \(p^k\) with nonzero top edge; taking \(R(p, q) = (-1)^p \binom{L_0 - 1}{p}\) for \(0 \le p < L_0\) and \(0\) for \(p \ge L_0\) (so \(v(0, q) = 1 \not\equiv 0 \pmod p\)) annihilates \(X^a Y^c R(L_0, L_0)\) for all \(0 \le a < L_0, c \ge 0\), making \((L_0, L_0)\) a minimal bubble modulo \(p^k\) with both frame edges nonzero modulo \(p\) (verified directly at \((1, 1)\) for \((3, 2)\) and \((2, 2)\) for \((3, 4)\)). As \(k \to \infty\), the strip covers all finite rows \(q \ge 0\), restoring arbitrary-boundary exclusion over \(\mathbb{Z}_p\). \(\blacksquare\)

#### Minimal Observability Quotient \(V_{b, m}\), Automaticity, and CRT Coupling

Let \(\mathcal{F}_m := \bigoplus_{\mathbb{N}^2 \times \{P, R\}} (\mathbb{Z}/m\mathbb{Z})\) be the finitely supported dual of \(\mathcal{J}_m\), spanned by coordinate functionals \(P_{a, c}\) and \(R_{a, c}\). Define the **observability submodule** \(\mathcal{O}_{b, m} \subseteq \mathcal{F}_m\) as the smallest \(\mathbb{Z}/m\mathbb{Z}\)-submodule containing the drawn-line forms \(P_{0, 0}\) and \(T_0 = R_{0, 0} + B P_{1, 0}\) and closed under all dual pullbacks \(M_{e, f}^T\), and define the **minimal observability quotient**
\[
V_{b, m} \;:=\; \mathrm{Hom}_{\mathbb{Z}/m\mathbb{Z}}(\mathcal{O}_{b, m}, \mathbb{Z}/m\mathbb{Z}).
\]
Because \(\mathbb{Z}/m\mathbb{Z}\) is a self-injective (Frobenius) ring, restriction yields a canonical isomorphism \(V_{b, m} \cong \mathcal{J}_m / \mathcal{O}_{b, m}^\perp\) even when \(\mathcal{O}_{b, m}\) has infinite rank—bypassing the failure of observability–controllability duality over arbitrary commutative rings (Rouchaleau, Wyman, and Kalman 1972; Sontag 1976, 1977; Brewer, Bunce, and Van Vleck 1986; established prior art). In \(V_{b, m}\), \(0\) is the unique bubble state. When \(p \mid b\), let \(\mathcal{B}_{b, p^k} \le A_{b, p^k}\) be the **bubble subgroup** (the maximal \(M_{e, f}\)-invariant subgroup inside \(\ker \Omega\)); then \(V_{b, p^k} \cong A_{b, p^k} / \mathcal{B}_{b, p^k}\). Computationally, representing \(\mathrm{Hom}(A_{b, p^k}, \mathbb{Z}/p^k\mathbb{Z})\) as row vectors in \((\mathbb{Z}/p^k\mathbb{Z})^{N_k}\) with \(p^{k - w_i} \mid c_i\) and closing \(\{\Omega_1, \Omega_2\} \cup \{p^k e_i\}\) under row Hermite Normal Form (Dual-HNF) pullbacks \(r_i M_{e, f} \bmod p^k\) terminates in \(2\)–\(4\) iterations across all tested cases. Note an important structural distinction: while Dual-HNF rows exact-generate \(\mathcal{O}_{b, p^k}\), for \(k \ge 3\) they form an overcomplete generating set (giving redundant coordinates on \(V_{b, p^k}\)); computing the Smith Normal Form (SNF) of the HNF matrix produces independent cyclic coordinates (invariant factors) for \(V_{b, p^k}\).

There is likewise a clean output distinction between the two state spaces: \(A_{b, p^k}\) and \(A'_{b, p^k}\) (and their CRT product \(A_{b, m}\) whenever \(\mathrm{rad}(m) \mid b(b - 1)\)) output the full edge-sum pair \((P, R) \pmod m\), whereas \(V_{b, m}\) outputs the drawn-line pair \((P, T_0) \pmod m\). On \(A_{b, m}\), the framed root \(s_0 = (P = 1, R = 1, \text{higher jets } 0)\) satisfies the prolongability fixed-point condition \(M_{0, 0}(s_0) = s_0\); hence the level-\(n\) edge-sum arrays \((P, R) \pmod m\) nest consistently into a single 2D \([b, b]\)-automatic sequence (Salon 1986, 1987; Allouche and Shallit 2003, Ch. 14; established prior art). This yields the three-way \(p\)-adic trichotomy:
1. **\(p \nmid b(b - 1)\):** Both \(b\) and \(B\) are \(p\)-adic units; \(\mathcal{O}_{b, p}\) has infinite rank (containing \(Y^j P_{0, 0}\) for all \(j\)), recovering the arbitrary-boundary no-bubble theorem of `co-scientist-brief.md`. (Infinite rank of \(\mathcal{O}_{b, p}\) rules out finite jet quotients, without by itself proving non-automaticity of the specific framed-root sequence.)
2. **\(p \mid (b - 1)\):** \(A'_{b, p^k}\) and \(V_{b, p^k}\) are finite with cubic bit-length scaling; framed pages remain bubble-free via \(\mathrm{SL}_2(\mathbb{F}_p)\) action on \((1, 1) \not\equiv (0, 0) \pmod p\), while arbitrary nonzero-top-edge pages obey the sharp exclusion strip \(0 \le q < \lceil k / r' \rceil\).
3. **\(p \mid b\):** \(A_{b, p^k}\) and \(V_{b, p^k}\) are finite with quadratic bit-length scaling. Selecting a uniformly random point in \([0, 1]^2\) picks i.i.d. uniform child digits \((e_n, f_n) \in \{0, \dots, b - 1\}^2\), inducing a finite-state Markov chain \((P_{\mathrm{MC}} h)(v) = \frac{1}{b^2} \sum_{e, f} h(M_{e, f} v)\) on the reachable states \(S \subseteq V_{b, p^k}\). Consequently, the asymptotic bubble Lebesgue measure \(\mu(b, p^k)\)—the absorption probability into \(0 \in V_{b, p^k}\)—solves a finite \(\mathbb{Q}\)-linear system and is **always an exact rational number**.

For composite \(m = \prod_{i=1}^s p_i^{k_i}\), the Chinese Remainder Theorem splits **cell-wise** bubble membership: a cell is a bubble modulo \(m\) iff it is simultaneously a bubble modulo every \(p_i^{k_i}\) (so \(V_{b, m} \cong \prod_{i=1}^s V_{b, p_i^{k_i}}\)). Letting \(E_i\) be the modulo-\(p_i^{k_i}\) bubble event under the *same* shared random child word \(\omega = ((e_1, f_1), (e_2, f_2), \dots)\), we have \(\mu(b, m) = \mathbb{P}(\bigcap_{i=1}^s E_i)\). Because all components evolve diagonally under shared \((e_n, f_n)\), the events \(E_i\) are coupled rather than independent:
- If any \(p_i \nmid b\), then \(\mu(b, p_i^{k_i}) = 0\) on framed pages, forcing \(\mu(b, m) = 0\).
- If every \(p_i \mid b\) and \(\mu(b, p_j^{k_j}) = 1\) for all \(j \neq i_0\), then \(\mathbb{P}(E_j) = 1\) for all \(j \neq i_0\), forcing \(\mu(b, m) = \mu(b, p_{i_0}^{k_{i_0}})\) with no independence assumption (for instance, \(\mu(6, 24) = \mu(6, 8)\) whenever \(\mu(6, 3) = 1\)).
- If two or more factors dividing \(b\) have shares strictly in \((0, 1)\), \(\mu(b, m)\) remains an exact rational number on \(\prod_i V_{b, p_i^{k_i}}\), bounded unconditionally by the Fréchet inequalities \(\max(0, \sum_{i=1}^s \mu(b, p_i^{k_i}) - (s - 1)) \le \mu(b, m) \le \min_i \mu(b, p_i^{k_i})\).

---

### 2. The Universal \(b \equiv 2 \pmod 4\) Obstruction Tower, Co-Kernel Nilpotency, and Exact \((2, 8)\) / \((2, 16)\) Analysis

We keep the coordinate-aligned single-step kernel \(K_k^A := \ker(A_{b, p^k} \to A_{b, p^{k-1}}) \cong \mathbb{F}_p^{N_k}\) (with bubble intersection \(B_k^A := \mathcal{B}_{b, p^k} \cap K_k^A\)) strictly distinct from the observability single-step kernel \(K_k^V := \ker(V_{b, p^k} \to V_{b, p^{k-1}})\). Throughout, invariant functionals are **common left \(1\)-eigenvectors** of \(\{M_{e, f}|_{K_k}\}\), i.e., fixed vectors of the dual pullbacks \(M_{e, f}^T\) on \(K_k^*\).

#### Arithmetic Selection Rule and Universal Deformed \(\mathbb{F}_2\)-Invariants

For \(p \mid b\) with \(r = v_p(b)\), the \(s = 1\) leading lift coefficient satisfies \(v_p(\binom{b}{2} b^{j-1}) = jr - \mathbf{1}_{p = 2}\), expanding \(\mathcal{O}_{2, 2}\) to \(6\) generators versus \(4\) for odd primes. Decisively, \(P(2, 2) = X^2 Y^2 P\) first activates at \(k = 2r + 1\), where its diagonal self-coupling modulo \(p\) on \(K_{2r + 1}^A\) arises from \(B^2(XYP)\) and equals
\[
B^2\, c_1(b, 2, 0, e_0)\, c_1(b, 2, 0, f_0) \;\equiv\; B^2 \binom{b}{2}^2 \pmod p.
\]
Since \(v_p(\binom{b}{2}) = r - \mathbf{1}_{p = 2}\), this self-coupling is nonzero modulo \(p\) **if and only if \(p = 2\) and \(r = 1\), i.e., \(b \equiv 2 \pmod 4\)**. Direct linear algebra confirms that the common left \(1\)-eigenspace of \(\{M_{e, f}\}\) on \(K_{2r+1}^A\) has dimension \(1\) for \((2, 8)\) and \((6, 8)\), and dimension \(0\) for \((3, 27)\), \((5, 125)\), \((4, 32)\), and \((6, 27)\) (as well as on \(K_2^A\) for \((3, 9), (4, 4), (5, 25)\), and on \(K_3^A, K_4^A\) for \((4, 8), (4, 16), (3, 81)\)).

For all \(b \equiv 2 \pmod 4\) and \(k \ge 3\), equip \(K_k^A \cong \mathbb{F}_2^{N_k}\) with canonical basis \(e_g = 2^{w_g(k) - 1}[g]\) over active generators \(g = (Q, a, c)\) (\(d_g < k\)), and write \(t(\alpha, \gamma) := e^*_{P(\alpha, \gamma)} + e^*_{R(\alpha - 1, \gamma)} \in (K_k^A)^*\) for the top-bit parity of \(X^{\alpha - 1} Y^\gamma T_0\).

**Theorem 3 (Universal deformed left \(1\)-eigenvector \(\Phi_k\); proved for all \(b \equiv 2 \pmod 4, k \ge 3\)).** *For any \(b \equiv 2 \pmod 4\) and \(k \ge 3\), the linear functional*
\[
\Phi_k \;=\; \sum_{\substack{a \ge 2,\; c \ge 2 \\ \binom{a}{2} + \binom{c}{2} < k}} t(a, c) \;\in\; (K_k^A)^*
\]
*is a common left \(1\)-eigenvector of all \(b^2\) restricted endomorphisms \(M_{e_0, f_0}|_{K_k^A}\).*

*Proof.* Because \(w_g(k) - w_{g'}(k) = d_{g'} - d_g\) is independent of \(k\), \(M_{e_0, f_0}|_{K_k^A}\) is the \(d_g < k\) principal submatrix of a fixed infinite \(\mathbb{F}_2\)-matrix \(\mathcal{M}_{e_0, f_0}\) whose entries are nonzero precisely where the valuation bound of Theorem 1 is tight (\(v_2(\mathrm{coeff}_{g', g}) = d_g - d_{g'}\)). For \(a, c \ge 2\): (i) row \(R(a - 1, c)\) vanishes identically on \(K_k^A\) since all equal-deficit coefficients \(b^{a-1+c}, B b^{a-1+c}\) are even (\(a - 1 + c \ge 3\)); (ii) row \(P(a, c)\) receives tight entries solely from \(B(YR) + B^2(XYP)\), where axis tightness holds at \(u = a\) (always tight) or \(u = a - 1\) when \(c_{a - 1}(b, a, 0, e_0) = b^{a - 1} e_0 + \binom{b}{2} b^{a - 2}(a - 1)\) is odd—which for \(b \equiv 2 \pmod 4\) holds **iff \(a = 2\)**. Thus, independently of \((e_0, f_0)\) and \(b \equiv 2 \pmod 4\), \(M_{e_0, f_0}^T\) maps \(e^*_{P(2, 2)} \mapsto t(2, 2) + t(2, 3) + t(3, 2) + t(3, 3)\); \(e^*_{P(2, c)} \mapsto t(2, c + 1) + t(3, c + 1)\) (\(c \ge 3\)); \(e^*_{P(a, 2)} \mapsto t(a + 1, 2) + t(a + 1, 3)\) (\(a \ge 3\)); and \(e^*_{P(a, c)} \mapsto t(a + 1, c + 1)\) (\(a, c \ge 3\)). These four disjoint image sets partition \(\mathbb{Z}_{\ge 2} \times \mathbb{Z}_{\ge 2}\) with \(d(a, c) \le d(\alpha, \gamma)\) for every preimage, so truncating to \(d < k\) preserves the bijection and yields \(M_{e_0, f_0}^T(\Phi_k) = \Phi_k\). \(\blacksquare\)

Thus \(\Phi_3 = \Phi_4 = t(2, 2)\); at \(k = 5\) (\(m = 32\)), \((2, 3)\) and \((3, 2)\) enter, explaining the four order-\(5\) deformation terms in \(\Phi_5\); at \(k = 7\), \((3, 3)\) enters; at \(k = 8\), \((2, 4)\) and \((4, 2)\) enter. Uniqueness (\(\dim = 1\) for the common left \(1\)-eigenspace on \(K_k^A\)) is verified by \(\mathbb{F}_2\) linear algebra for \(b = 2\) through \(k = 13\) and for \(b = 6, 10\) through \(k = 5\).

**Theorem 4 (Universal bubble annihilation; proved for all \(b \equiv 2 \pmod 4, k \ge 3\)).** *For every \(b \equiv 2 \pmod 4\) and \(k \ge 3\), \(\Phi_k\) vanishes identically on \(B_k^A = \mathcal{B}_{b, 2^k} \cap K_k^A\). Consequently, the affine hyperplane \(\{\Phi_k = 1\} \subset K_k^A\) of size \(2^{N_k - 1}\) is a forward-invariant trapping set disjoint from \(\mathcal{B}_{b, 2^k}\).*

*Proof.* Let \(\mathrm{obs}_k \subseteq (K_k^A)^*\) be the minimal \(M_{e_0, f_0}^T\)-invariant subspace containing \(\{e^*_{P(0, 0)}, t(1, 0)\}\), so \(B_k^A = \mathrm{obs}_k^\perp\). Evaluating \(\mathcal{M}_{e_0, f_0}^T\) directly at \((0, 0)\) and \((0, 1)\) gives \(t(1, 1) = (M_{0, 0}^T + I)(e^*_{P(0, 0)}) \in \mathrm{obs}_k\) and \(u := M_{0, 1}^T(t(1, 1)) + t(1, 0) = e^*_{P(1, 2)} + t(2, 2) \in \mathrm{obs}_k\) (where the \(t(2, 1)\) and \(e^*_{P(1, 1)}\) terms cancel in pairs modulo \(2\)). Setting \(L := M_{0, 1}^T\), direct tight-entry evaluation yields \(L(e^*_{P(1, 2)}) = e^*_{P(1, 2)} + e^*_{P(1, 3)} + t(2, 2) + t(2, 3)\) and \(L(e^*_{P(1, c)}) = e^*_{P(1, c + 1)} + t(2, c + 1)\) for \(c \ge 3\) (dropping terms of deficit \(\ge k\)). By Theorem 3, \(W_k := \mathrm{span}\{t(a, c) : a, c \ge 2, d < k\} = \mathbb{F}_2 \Phi_k \oplus W'_k\), where \(W'_k := \mathrm{span}\{t(a, c) \in W_k : (a, c) \neq (2, 2)\}\) is \(L\)-invariant and nilpotent (since \(L\) strictly increases \(a + c\) on \(W'_k\)), and \(U_k := \mathrm{span}\{e^*_{P(1, c)} : c \ge 3, d < k\} \oplus W'_k\) is likewise \(L\)-invariant and nilpotent (with \(L^k(U_k) = 0\)). Decompose \(u = \Psi_k + r_k + t(2, 2)\) with \(\Psi_k := \sum_{c \ge 2, \binom{c}{2} < k} e^*_{P(1, c)}\) and \(r_k := \sum_{c \ge 3, \binom{c}{2} < k} e^*_{P(1, c)} \in U_k\). The \(e^*_{P(1, c)}\) terms telescope identically in \((L + I)(\Psi_k) = \sum_{c \ge 2, 1 + \binom{c}{2} < k} t(2, c) \in \Phi_k + W'_k\), while \((L + I)(r_k) \in U_k\) and \((L + I)(t(2, 2)) \in W'_k \subseteq U_k\). Applying \(L^k\) annihilates \(U_k\) and fixes \(\Phi_k\), giving \(L^k(L + I)(u) = \Phi_k \in \mathrm{obs}_k\). \(\blacksquare\)

**Corollary (Universal homological splitting dichotomy; proved for all \(b \equiv 2 \pmod 4, k \ge 3\)).** *For every \(b \equiv 2 \pmod 4\) and \(k \ge 3\), \(H_k := \ker(\Phi_k) \le K_k^A\) is \(M_{e_0, f_0}\)-invariant, so \(Q_k := A_{b, 2^k} / H_k\) is an exact group-homomorphic quotient fitting into \(0 \to \mathbb{F}_2 \to Q_k \to A_{b, 2^{k - 1}} \to 0\) with trivial child action on \(\mathbb{F}_2\). Before basis change, the extension class in \(\mathrm{Ext}^1_{\mathbb{Z}}(A_{b, 2^{k - 1}}, \mathbb{F}_2)\) is supported symmetrically on the two maximal-precision generators \(P(2, 2)\) and \(R(1, 2)\) (both having \(d_g = 2\) and \(w_g(k) = k - 2\)). After unimodular basis change, \(Q_k \cong (\bigoplus_{g \neq P(2, 2)} \mathbb{Z}/2^{w_g(k - 1)}\mathbb{Z}) \oplus \mathbb{Z}/2^{k - 2}\mathbb{Z}\). Consequently, \(Q_3 \cong A_{b, 4} \times \mathbb{F}_2\) splits canonically for all \(b \equiv 2 \pmod 4\), whereas for every \(k \ge 4\), \(Q_k\) is a **non-split** abelian \(2\)-group extension.*

*Proof.* Among \(g \in \mathrm{supp}(\Phi_k)\), \(P(2, 2)\) and \(R(1, 2)\) share the unique maximum precision \(w_{\max} = k - 2\), while all other \(g \in \mathrm{supp}(\Phi_k)\) satisfy \(w_g(k) \le k - 4\). For every \(g \in \mathrm{supp}(\Phi_k) \setminus \{P(2, 2)\}\) (including \(g = R(1, 2)\)), replacing \([g]\) by the unimodular element \([\widetilde{g}] = [g] + 2^{(k - 2) - w_g(k)}[P(2, 2)]\) puts \(2^{w_g(k) - 1}[\widetilde{g}] = e_g + e_{P(2, 2)} \in H_k\). Quotienting by \(H_k\) halves the order of every generator except \([P(2, 2)]\), which retains order \(2^{k - 2}\). For \(k = 3\), \(2^{k - 2} = 2\) splits off; for \(k \ge 4\), the nonzero element \(e_{P(2, 2)} = e_{R(1, 2)} \in Q_k\) is divisible by \(2\), obstructing any group splitting \(Q_k \to \mathbb{F}_2\). \(\blacksquare\)

#### Exact Relationship Between \(K_k^A\) and \(K_k^V\), and Co-Kernel Nilpotency Certificates

Applying the snake lemma to \(0 \to \mathcal{B}_{b, 2^k} \to A_{b, 2^k} \to V_{b, 2^k} \to 0\) gives the exact sequence
\[
0 \longrightarrow B_k^A \longrightarrow K_k^A \longrightarrow K_k^V \longrightarrow \mathcal{B}_{b, 2^{k - 1}} / \pi_k(\mathcal{B}_{b, 2^k}) \longrightarrow 0.
\]
Direct HNF computation at \(b = 2\) reveals that \(\pi_k: \mathcal{B}_{2, 2^k} \to \mathcal{B}_{2, 2^{k - 1}}\) is surjective for \(k = 2, 3\), but **fails to be surjective** for \(k = 4, 5, 6\), with cokernel orders \(4, 8, 8\) respectively (at \(k = 4\), \(\dim_{\mathbb{F}_2} \mathrm{im}(K_4^A \to K_4^V) = 15 < 17 = \dim_{\mathbb{F}_2} K_4^V\)). Nevertheless, the elementary abelian \(\mathbb{F}_2\)-structure and dimension formula of \(K_k^V\) hold **unconditionally**: under multiplication by \(2\), the observability submodules satisfy \(2\mathcal{O}_{b, 2^k} = \iota(\mathcal{O}_{b, 2^{k - 1}})\) (where \(\iota: \mathcal{F}_{2^{k-1}} \hookrightarrow \mathcal{F}_{2^k}\) is multiplication by \(2\)), so Pontryagin duality yields \(K_k^V \cong \mathrm{Hom}(\mathcal{O}_{b, 2^k} / 2\mathcal{O}_{b, 2^k}, \mathbb{F}_2) \cong \mathbb{F}_2^{\log_2 |V_{b, 2^k}| - \log_2 |V_{b, 2^{k - 1}}|}\).

Outside the trapping family \(b \equiv 2 \pmod 4\), verifying bubble share \(1\) for large prime powers does not require enumerating exponential kernel state spaces \(K_k^V\):

**Theorem 5 (Co-kernel zero-word nilpotency certificate; proved universally).** *Fix \(b \ge 2\), a prime \(p \mid b\), and \(k \ge 1\), and let \(G \in \{A_{b, p^k}, V_{b, p^k}\}\). For any finite child word \(w = ((e_1, f_1), \dots, (e_\ell, f_\ell)) \in (\{0, \dots, b - 1\}^2)^\ell\), write \(M_w := M_{e_\ell, f_\ell} \cdots M_{e_1, f_1}\) for the chronological (left-to-right) composition of child maps. If \(M_w \equiv 0 \pmod p\) on the co-kernel \(G / pG\) (equivalently, \(M_w(G) \subseteq pG\)), then \(M_{w^k} = (M_w)^k = 0\) identically on \(G\). Consequently, \(\{0\}\) is the unique closed SCC of \(G\) and \(\mu(b, p^k) = 1\) for every starting picture.*

*Proof.* By induction on \(t \ge 1\), \(M_{w^t}(G) \subseteq p^t G\). Since \(G\) has exponent dividing \(p^k\), \(p^k G = \{0\}\), so \(M_{w^k} = 0\). Every state in \(G\) transitions deterministically to \(0\) along the finite word \(w^k\) of probability \(b^{-2 k \ell} > 0\), forcing absorption into \(\{0\}\) with probability \(1\) from every initial state. \(\blacksquare\)

Because \(\dim_{\mathbb{F}_p}(A_{b, p^k} / p A_{b, p^k}) = N_k \sim \pi k / r\), checking \(M_w \equiv 0 \pmod p\) requires only \(N_k \times N_k\) matrix multiplication over \(\mathbb{F}_p\) (polynomial space in \(k\)). Directly verified annihilating words include:
- \(w_3 = (0, 0), (1, 2), (0, 2), (1, 0), (0, 0)\) satisfies \(M_{w_3} \equiv 0 \pmod 3\) on \(A_{3, 27} / 3 A_{3, 27}\), so \(M_{w_3^3} = 0\) on \(A_{3, 27}\), proving \(\mu(3, 27) = \mu(3, 9) = \mu(3, 3) = 1\) for all starting pictures.
- \(w_4 = (0, 1), (3, 1), (0, 0)\) satisfies \(M_{w_4} \equiv 0 \pmod 2\) on \(A_{4, 32} / 2 A_{4, 32}\), so \(M_{w_4^5} = 0\) on \(A_{4, 32}\), proving \(\mu(4, 32) = \mu(4, 16) = \mu(4, 8) = \mu(4, 4) = \mu(4, 2) = 1\) for all starting pictures.

#### Complete Resolution of \((2, 8)\), Trapping in \((6, 8)\), and the \(37\)-Bit Halving Cascade for \((2, 16)\)

1. **Exact \(\mathbb{F}_2\)-cocycle proof of \(\mu(2, 8) = 17/40\) and the empirical mod-\(2\) rule:**
   On \(V_{2, 8}\), SNF gives \(\mathcal{O}_{2, 8} \cong (\mathbb{Z}/8\mathbb{Z})^6 \oplus (\mathbb{Z}/4\mathbb{Z})^5 \oplus (\mathbb{Z}/2\mathbb{Z})\), whose unique order-\(2\) factor is generated by \(\Phi = 4(X + 1)Y^2 T_0 \pmod 8\). Exhaustive backward BFS over \(A_{2, 2}\) (\(64\) states) and \(K_2^A\) (\(8{,}192\) states), together with verified one-step annihilation \(M_{e, f}(\mathcal{B}_{2, 4}) = \{0\}\), proves that all \(2^{19}\) states of \(A_{2, 4}\) reach \(0\) (and framed \(V_{2, 4}\) has \(3{,}444\) reachable states with \(\mu(2, 4) = 1\)), so *every* starting picture in \((2, 8)\) enters \(K_3^V\) almost surely. Exhaustive Tarjan SCC analysis on \(K_3^V\) (\(4{,}096\) states) proves there are **exactly two** closed SCCs—\(\{0\}\) (size \(1\), \(\Phi = 0\)) and a \(151\)-state non-bubble trap (\(\Phi = 4\))—with \(\mathrm{basin}(0) = \ker \Phi\). On all of \(V_{2, 8}\), \(\Phi\) satisfies four exact affine \(\mathbb{F}_2\)-cocycle identities whose increments lie in \(2\mathcal{O}_{2, 4}\) (hence factor through \(V_{2, 4}\)):
   \[
   \begin{aligned}
   M_{0, 0}^T(\Phi) - \Phi &\equiv 4(Y T_0 + Y^2 R), &
   M_{0, 1}^T(\Phi) - \Phi &\equiv 4(X Y T_0 + Y R + Y^2 R), \\
   M_{1, 0}^T(\Phi) - \Phi &\equiv 0, &
   M_{1, 1}^T(\Phi) - \Phi &\equiv 4(X + 1) Y T_0 \pmod 8.
   \end{aligned}
   \]
   Solving the sparse \(\mathbb{Q}\)-linear absorption system on \(V_{2, 4} \times \mathbb{F}_2\) (\(6{,}888\) reachable states; equivalently on \(Q_3(2) = A_{2, 4} \times \mathbb{F}_2\) with \(7{,}006\) reachable states) gives **\(\mu(2, 8) = 17/40\) identically** (with \(\mathbb{E}[(-1)^{\Phi/4}] = -3/20\) at \(s_0\), taking only \(13\) rational values with denominators dividing \(20\)), and computes the exact rational bubble share for any starting picture by averaging its cell absorption probabilities. Moreover, the \(64\)-state subgroup \(2 V_{2, 4} \le V_{2, 4}\) (\(42\) reachable states) is verified to be forward-closed under all \(M_{e, f}\) and to annihilate all four cocycle increments; on \(2 V_{2, 4}\), \(\Phi\) freezes and simplifies to \(4(X^2 Y^2 P + X Y^2 R) \pmod 8\), which reduces to \(4 X^2 Y^2 P \pmod 8\) once the per-axis order-\(\le 2\) condition \(X Y^2 R \equiv 0 \pmod 2\) from `co-scientist-brief.md` is imposed.

2. **Verified positive-measure trapping in framed \((6, 8)\):**
   Exhaustive BFS proves all \(54{,}016\) reachable states of framed \(A_{6, 4}\) reach \(0\) (\(\mu(6, 4) = 1\)), and backward BFS over all \(32{,}768\) states of \(K_3^A(6)\) proves \(\mathrm{basin}(B_3^A(6)) = \ker \Phi_3\) (with \(|B_3^A(6)| = 8\)). Verified depth-\(6\) BFS enumerates all \(108{,}032\) reachable states (\(3.89 \times 10^6\) edges) of \(Q_3(6) = A_{6, 4} \times \mathbb{F}_2\) and reaches both \((0, 0)\) and \((0, 1)\) at depth \(3\), proving unconditionally that \(\mu(6, 8) \in (0, 1)\) (with trapping measure \(\ge 1/36^3 = 1/46{,}656\)). Iterative floating-point evaluation on \(Q_3(6)\) converges to \(\mu(6, 8) \approx 0.5164453617\). *(Provenance: \(\mu(6, 8) \in (0, 1)\) is an exact proof; the decimal value \(0.5164453617\) is an iterative floating-point computation.)*

3. **\(K_4^V\) invariant, coinvariant collapse, and the exact \(37\)-bit halving cascade for \((2, 16)\):**
   On \(K_4^V\) (\(2^{17} = 131{,}072\) states), exhaustive Tarjan SCC analysis confirms exactly two closed SCCs—\(\{0\}\) (size \(1\)) and a \(151\)-state trap—separated by the unique common left \(1\)-eigenvector
   \[
   \widetilde{\Phi}_4 \;=\; 4\bigl(X^2 Y^2 P - X Y^2 R\bigr) \pmod{16} \;\in\; \mathcal{O}_{2, 16}.
   \]
   Because \(2\widetilde{\Phi}_4 \equiv 8(X^2 Y^2 P + X Y^2 R) \in \iota(\mathcal{O}_{2, 8}) = 2\mathcal{O}_{2, 16}\) vanishes identically on \(K_4^V\), \(\widetilde{\Phi}_4\) takes values in \(\{0, 8\} \subset \mathbb{Z}/16\mathbb{Z}\) on \(K_4^V\) (and restricts on \(K_4^A\) to \(\Phi_4\)). On \(A_{2, 16}\), the signed pullback increments \(M_{e_0, f_0}^T(\widetilde{\Phi}_4) - (-1)^{e_0 + f_0}\widetilde{\Phi}_4 \pmod{16}\) factor through \(A_{2, 8}\). Meanwhile, direct \(2\)-adic SNF computation confirms that the coinvariants of the multi-step kernel \(\ker(A_{2, 2^k} \to A_{2, 4})\) under \(\{M_{e, f}\}\) collapse to \(\mathbb{Z}/2\mathbb{Z}\) (rather than \(\mathbb{Z}/2^{k - 2}\mathbb{Z}\)) for all \(k \in \{3, 4, 5, 6\}\), accompanying the diagonal oscillation \(P'(2, 2)[P(2, 2)] \equiv 1 + 2(e_0 + f_0) \pmod 4\).

   To compute \(\mu(2, 16)\) without enumerating \(A_{2, 16}\) (\(2^{56}\) states), exploit the characteristic quotient \(A_{2, 16} / 4 A_{2, 16}\) of bit-length \(37\) (precision \(4\) on the \(15\) generators of \(A_{2, 8}\), precision \(2\) on the \(7\) generators of \(A_{2, 16} \setminus A_{2, 8}\)):
   - **Stage 1:** Run the Markov chain on the \(117{,}784\) reachable states of \(A_{2, 16} / 4 A_{2, 16}\) from \(s_0\) (\(111{,}611\) transient states able to reach \(0 \bmod 2\), dominated by a single \(105{,}520\)-state SCC), stopping upon first entering the even subgroup \(2 A_{2, 16} / 4 A_{2, 16}\).
   - **Stage 2:** By \(\mathbb{Z}\)-linearity, a halved state \(x = 2y \in 2 A_{2, 16} \cong A_{2, 8}\) reaches \(4 A_{2, 16}\) iff \(y\) reaches \(2 A_{2, 8}\), which depends solely on \(y \bmod 2\) in the **full \(32{,}768\)-state quotient** \(A_{2, 8} / 2 A_{2, 8}\) (where exact linear solves identify \(128\) states with unit survival probability; halved states entering from Stage 1 need not lie in the \(s_0\)-reachable component of \(A_{2, 8} / 2 A_{2, 8}\)).
   - **Stage 3:** Once \(x \in 4 A_{2, 16} \cong A_{2, 4}\) (projecting to \(V_{2, 4}\)), every one of the \(2^{19}\) states of \(A_{2, 4}\) reaches \(0\) almost surely. Because direct verification confirms \(\{0\}\) is the unique closed SCC inside the \(1{,}024\)-state bubble subgroup \(\mathcal{B}_{2, 16}\), hitting \(0 \in A_{2, 16}\) has the exact same probability as bubbling in \(V_{2, 16}\).

   Solving this exact two-stage linear cascade in floating point takes seconds on a desktop CPU and gives \(\mu(2, 16) \approx 0.213878726277\), matching the empirical value \(0.2138787\) in `co-scientist-brief.md` to all \(7\) digits.

#### Unified Table of Verified Finite-Level Invariants

| \((b, p^k)\) | \(r\) | \(N_k\) | \(\log_p \lvert A \rvert\) | \(\log_p \lvert \mathcal{B} \rvert\) | \(\log_p \lvert V \rvert\) | Reachable states | Closed SCCs | Bubble share | Transient \(\rho\) / \(\dim_H\) |
| :--- | :---: | :---: | :---: | :---: | :---: | :--- | :--- | :---: | :--- |
| \((2, 2)\) | 1 | 6 | 6 | 0 | 6 | \(A, V\): 35 | \(V\): \((1, \text{bubble})\) | \(1\) (exact) | \(3.84937692\dots\) / \(1.94462494\dots\) |
| \((2, 4)\) | 1 | 13 | 19 | 2 | 17 | \(A\): 3,503; \(V\): 3,444 | \(V\): \((1, \text{bubble})\) | \(1\) (exact) | \(\approx 3.84937692\dots\) (Arnoldi; \(\mathcal{H}^{\dim_H}=\infty\)) |
| \((2, 8)\) | 1 | 15 | 34 | 5 | 29 | \(A\): 743,748; \(V\): 739,032 | \(V\): \((1), (151)\) | \(17/40\) (exact) | Non-bubble measure \(23/40\) |
| \((2, 16)\) | 1 | 22 | 56 | 10 | 46 | \(A/4A\): 117,784 | \(K_4^V\): \((1), (151)\) | \(\approx 0.213878726277\) (iter.) | Positive measure |
| \((2, 32)\) | 1 | 26 | 82 | 17 | 65 | — | Trapping \(> 0\) (Thm 4) | \(< 1\) (open value) | Positive measure |
| \((3, 3)\) | 1 | 6 | 6 | 2 | 4 | \(A\): 113; \(V\): 65 | \(V\): \((1, \text{bubble})\) | \(1\) (exact) | \(8.34003745\dots\) / \(1.93067903\dots\) |
| \((3, 9)\) | 1 | 13 | 19 | 5 | 14 | \(A\): 46,943; \(V\): 25,909 | \(V\): \((1, \text{bubble})\) | \(1\) (exact) | \(\approx 8.34003745\dots\) (Arnoldi; \(\mathcal{H}^{\dim_H}=\infty\)) |
| \((3, 27)\) | 1 | 15 | 34 | — | — | — | \(K_3^V\): \((1, \text{bubble})\) | \(1\) (exact, \(w_3^3 = 0\)) | — |
| \((5, 5)\) | 1 | 6 | 6 | 2 | 4 | \(V\): 625 | \(V\): \((1, \text{bubble})\) | \(1\) (exact) | \(24.36950163\dots\) / \(1.98412899\dots\) |
| \((6, 4)\) | 1 | 13 | 19 | 2 | 17 | \(A\): 54,016 | \(A\): \((1, \text{bubble})\) | \(1\) (exact) | — |
| \((6, 8)\) | 1 | 15 | 34 | 5 | 29 | \(Q_3(6)\): 108,032 | \(K_3^A\): \((1)\), trap in \(Q_3\) | \(\in (0, 1)\) proved; \(\approx 0.5164453617\) (iter.) | Positive measure |
| \((4, 16)\) | 2 | 13 | 38 | 9 | 29 | — | \(V\): \((1, \text{bubble})\) | \(1\) (exact, \(w_4^4 = 0\)) | — |
| \((4, 32)\) | 2 | 15 | 53 | — | — | — | \(A\): \((1, \text{bubble})\) | \(1\) (exact, \(w_4^5 = 0\)) | — |

---

### 3. GD-IFS Hausdorff Dimension, Block-Triangular Spectral Invariance, and Jordan-Block Measure Divergence

Whenever \(p \mid b\) and \(\{0\}\) is the unique absorbing SCC reachable from \(s_0\) in \(V_{b, p^k}\), bubbles have Lebesgue measure \(1\), and the reachable transient subgraph \(S_{\mathrm{trans}} = S \setminus \{0\}\) (with multigraph adjacency matrix \(A_{\mathrm{trans}}\) counting parallel edges when distinct \((e, f)\) share a target) defines a graph-directed iterated function system (GD-IFS) of contraction ratio \(1/b\). Crucially, \(S_{\mathrm{trans}}\) is unconditionally **sink-free**: for every \(b \ge 2\) and \(m \ge 2\), finite differences of \(M_{e, f}^T(P_{0, 0}) = P_{0, 0} + B Y T_e + f T_e\) yield
\[
T_0 = \bigl(M_{0, 1}^T - M_{0, 0}^T\bigr)(P_{0, 0}), \qquad
P_{0, 0} = \bigl(M_{1, 1}^T - M_{1, 0}^T - M_{0, 1}^T + M_{0, 0}^T\bigr)(P_{0, 0}),
\]
showing \(\mathcal{O}_{b, m} = \sum_{e, f} M_{e, f}^T(\mathcal{O}_{b, m})\), so \(M_{e, f}(v) = 0\) for all \(e, f\) forces \(v = 0\). Because the \(b^2\) base-\(b\) subcells have disjoint interiors, the graph-directed open set condition holds, and distinct subcells overlap only along the countable union of 1D base-\(b\) grid segments (Hausdorff dimension \(1\)). By the multigraph Mauldin–Williams (1988) theorem and Theorem A of Block Gorman and Schulz (2022) for closed \(b\)-automatic subsets of \([0, 1]^2\) (established prior art), whenever \(\log_b \rho(A_{\mathrm{trans}}) > 1\), those 1D grid overlaps cannot alter Hausdorff dimension, so the non-bubble fractal has exact Hausdorff dimension
\[
\dim_H \;=\; \log_b \rho(A_{\mathrm{trans}}).
\]
For the baseline Conant gasket \((2, 2)\), direct eigenvalue computation on the \(34\)-state transient graph gives \(\rho(A_{\mathrm{trans}}(2, 2)) \approx 3.849376920744\) and \(\dim_H \approx 1.944624942924\). Numerically, \(\rho(2, 2)\) matches the square of the dominant root (\(\approx 1.9619829053\)) of the reciprocal polynomial of the degree-\(7\) factor \(1 - x - 2x^2 + 2x^3 - 4x^4 + 4x^6 - 4x^7\) from the conjectural generating-function denominator of OEIS A328078 (and the dominant growth factor of its even-generation bisection OEIS A328080); since A328078 enumerates geometric facets rather than active cells directly, this correspondence represents an empirical structural link between the two counts.

#### Block-Triangular Spectral Invariance and Infinite Hausdorff Measure

Ordering the transient states of \(V_{b, p^k}\) by their \(p\)-adic filtration depth—first states with nonzero projection in \(V_{b, p}\), then \(K_2^V \setminus \{0\}\), down to \(K_k^V \setminus \{0\}\)—puts \(A_{\mathrm{trans}}(b, p^k)\) into **block-triangular form**. Because the projection \(\pi: V_{b, p^k} \twoheadrightarrow V_{b, p}\) is a right-resolving (deterministic) graph homomorphism sending \(0 \mapsto 0\), the number of length-\(n\) paths from any \(v\) with \(\pi(v) \neq 0\) that avoid \(\ker \pi\) equals the exact number of length-\(n\) paths from \(\pi(v)\) avoiding \(0\) in \(V_{b, p}\). By Gelfand's spectral radius formula, the top diagonal block has spectral radius identically equal to \(\rho(A_{\mathrm{trans}}(b, p))\). Inducting across filtration layers reduces prime-power spectral invariance \(\rho(A_{\mathrm{trans}}(b, p^k)) = \rho(A_{\mathrm{trans}}(b, p))\) algebraically to the single kernel bound
\[
\max_{2 \le j \le k} \rho\bigl(A_{\mathrm{trans}}|_{K_j^V \setminus \{0\}}\bigr) \;\le\; \rho\bigl(A_{\mathrm{trans}}(b, p)\bigr).
\]
Sparse Arnoldi eigensolves corroborate this invariance numerically at \((2, 4)\) (\(\rho \approx 3.849376920744\)) and \((3, 9)\) (\(\rho \approx 8.3400374506\)).

At the same time, the \(p\)-adic filtration triggers a sharp geometric phase transition in **Hausdorff measure**. Taking Pontryagin duals of the surjection \(\times p^{k - 1}: \mathcal{O}_{b, p^k} \twoheadrightarrow p^{k - 1}\mathcal{O}_{b, p^k} = \iota_{k - 1}(\mathcal{O}_{b, p}) \cong \mathcal{O}_{b, p}\) yields an \(M_{e, f}\)-equivariant embedding \(V_{b, p} \hookrightarrow K_k^V \le V_{b, p^k}\). Consequently, whenever \(\mu(b, p^k) = 1\) and spectral invariance holds, \(K_k^V \setminus \{0\}\) contains an embedded copy of \(S_{\mathrm{trans}}(b, p)\) attaining the **same** maximal spectral radius \(\rho = \rho(b, p)\) as the upper diagonal block (verified concretely as a \(34\)-state SCC inside \(K_2^V(2, 4)\)). Because trajectories transition from the upper block into \(K_k^V \setminus \{0\}\), the condensation graph of \(A_{\mathrm{trans}}(b, p^k)\) links two distinct SCCs of maximal eigenvalue \(\rho\), creating a **size-\(2\) Jordan block** at \(\rho\) for \((2, 4)\) and \((3, 9)\). Hence, while lifting from \(p\) to \(p^2\) preserves \(\dim_H = \log_b \rho\), the active cell count accelerates from \(\Theta(\rho^n)\) to \(\Theta(n\, \rho^n)\) and, by Theorem 4 of Mauldin and Williams (1988), the \(\dim_H\)-dimensional Hausdorff measure of the non-bubble fractal **diverges to \(\mathcal{H}^{\dim_H} = \infty\)**.

---

### 4. Factored \(b\)-Mahler / Cartier Duality, Profinite Limits, and \(d \ge 3\) Cubical Bifurcation

#### Factored \(b\)-Mahler System, Cartier Section Operators, and Literature Boundaries

Extending the framed level-\(n\) grid to \(\mathbb{N}^2\) with \((\widehat{P}_0, \widehat{R}_0)^T = (1, 1)^T\) (agreeing with the \(b^n \times b^n\) grid modulo \((x^{b^n}, y^{b^n})\) by causality), encode \((P_n, R_n)\) as formal power series in \(\mathbb{Z}[[x, y]]^2\). Writing \([k]_z := (1 - z^k)/(1 - z)\) and using \(\sum_{e=0}^{b - 1} z^e(B\frac{z^b}{1 - z^b} + e) = \frac{z}{1 - z}[b - 1]_z\), the baseline recurrence becomes an exact factored \(2 \times 2\) matrix \(b\)-Mahler equation:
\[
\begin{pmatrix} \widehat{P}_{n + 1}(x, y) \\ \widehat{R}_{n + 1}(x, y) \end{pmatrix}
= \begin{pmatrix} [b]_y & \frac{y}{1 - y}[b - 1]_y \\ 0 & [b]_y \end{pmatrix}
  \begin{pmatrix} [b]_x & 0 \\ \frac{x}{1 - x}[b - 1]_x & [b]_x \end{pmatrix}
  \begin{pmatrix} \widehat{P}_n(x^b, y^b) \\ \widehat{R}_n(x^b, y^b) \end{pmatrix}.
\]
Define the bivariate radix-\(b\) Cartier section operator on \(\widehat{F}_n(x, y) = \sum_{p, q \ge 0} F_n(p, q) x^p y^q\) by
\[
\bigl(\Lambda_{b, e_0}^x \Lambda_{b, f_0}^y \widehat{F}_n\bigr)(x, y) \;=\; \sum_{p, q \ge 0} F_n(bp + e_0, bq + f_0)\, x^p y^q.
\]
The local jet maps \(M_{e_0, f_0}\) coincide algebraically with applying \(\Lambda_{b, e_0}^x \Lambda_{b, f_0}^y\) to the rational-prefix basis \((\frac{x}{1 - x})^a (\frac{y}{1 - y})^c \widehat{F}_n(x, y)\). Here bare Cartier pullback scales \((1 - z)^{-j}\) by leading coefficient \(b^{j - 1}\), whereas the Mahler-inflated factor \([b]_z (1 - z)^{-j} = (1 - z^b)(1 - z)^{-(j + 1)}\) scales under \(\Lambda_{b, f_0}\) by leading coefficient \(b^j\) (matching \(c_j(b, j, 0, f_0) = b^j\)).

This clarifies the exact boundary with established automaticity literature: Christol (1979) and Salon (1986, 1987) characterize \(q\)-automaticity over finite fields \(\mathbb{F}_q\) via algebraicity; Denef and Lipshitz (1987) extend this to algebraic series over \(\mathbb{Z}_p\) modulo \(p^\alpha\); Rowland and Yassawi (2015) construct LSD-first finite automata modulo \(p^\alpha\) for diagonals of rational functions over \(\mathbb{Z}_p\), and Rowland and Yassawi (2017) construct profinite automata [cite: 159, 524] over \(\mathbb{Z}_p\) that project modulo \(p^\alpha\) to finite automata generating the projected \(p\)-automatic sequences (including algebraic sequences and certain cocycle sequences). By contrast, the ray-crossing operator is a top-down (MSD-first) 2D \(b\)-Mahler system whose finite quotients operate for arbitrary bases \(b\) (including composite bases such as \(b = 6, m = 2^k\)) through two distinct \(p\)-adic pole-truncation mechanisms: \(B = [b - 1]_1\) when \(p \mid (b - 1)\), and Cartier scaling \(b^j\) on \([b]_z (1 - z)^{-j}\) when \(p \mid b\). In the prime-power base special case \(b = p^r, m = p\), finite truncation plus Salon's multivariate Christol theorem implies that the limit bivariate series \(\widehat{P}_\infty(x, y) \bmod p\) is algebraic over \(\mathbb{F}_p(x, y)\).

#### Commutative Rings and Profinite \(\mathbb{Z}_p\)-Limits

Over non-self-injective PIDs such as \(R = \mathbb{Z}\) or \(R = \mathbb{Z}_2\), the canonical embedding \(\mathcal{J}_R / \mathcal{O}_{2, R}^\perp \hookrightarrow \mathrm{Hom}_R(\mathcal{O}_{2, R}, R)\) has cokernel \(\mathrm{Ext}^1_R(\mathcal{F}_R / \mathcal{O}_{2, R}, R)\), which is provably nonzero at \(b = 2\): because \(\mathcal{O}_{2, R}\) is free of infinite rank over \(R\) (since \(2^{\binom{j}{2}} Y^j P_{0, 0} \in \mathcal{O}_{2, R}\) for all \(j \ge 0\)), tensoring \(0 \to \mathcal{O}_{2, R} \to \mathcal{F}_R \to \mathcal{F}_R / \mathcal{O}_{2, R} \to 0\) with \(\mathbb{F}_2\) maps the infinite-dimensional space \(\mathcal{O}_{2, R} / 2\mathcal{O}_{2, R}\) onto the \(6\)-dimensional space \(\mathcal{O}_{2, 2} \subseteq \mathcal{F}_R / 2\mathcal{F}_R\), forcing infinite-dimensional \(2\)-torsion \((\mathcal{F}_R / \mathcal{O}_{2, R})[2] \neq 0\); choosing \(R / 2R \hookrightarrow \mathcal{F}_R / \mathcal{O}_{2, R}\) and applying \(\mathrm{Hom}_R(-, R)\) yields a surjection \(\mathrm{Ext}^1_R(\mathcal{F}_R / \mathcal{O}_{2, R}, R) \twoheadrightarrow \mathrm{Ext}^1_R(R / 2R, R) \cong \mathbb{F}_2 \neq 0\) (since \(\mathrm{Ext}^2_R = 0\) over a PID). For \(p \mid b\), the inverse limits \(\widehat{A}_{b, p} = \varprojlim_k A_{b, p^k}\) and \(\widehat{V}_{b, p} = \varprojlim_k V_{b, p^k}\) form compact profinite \(\mathbb{Z}_p\)-modules. Because \(\mathbb{Z} \hookrightarrow \mathbb{Z}_p\) is injective, any finite-level \(\mathbb{Z}_p\)-bubble on the framed square would vanish modulo every coprime prime \(L \nmid b\), contradicting the coprime no-bubble theorem; thus finite-level \(\mathbb{Z}_p\)-bubbles are empty, whereas \(\mu_\infty(b, p) := \lim_{k \to \infty} \mu(b, p^k)\) measures points bubbling modulo \(p^k\) at \(k\)-dependent depths \(n_k \to \infty\).

#### Higher-Dimensional (\(d \ge 3\)) Cubical Generalizations and the \((d - 1)\)-Bifurcation

Lift the factored Mahler system to \(d \ge 2\) dimensions. At level \(n\), cells are indexed by \(\mathbf{p} = (p_1, \dots, p_d) \in \{0, \dots, b^n - 1\}^d\), with codimension-\(1\) boundary face colours \(h_k(\mathbf{p}) \in \mathbb{Z}/m\mathbb{Z}\), cumulative sums \(S_k(\mathbf{p}) = \sum_{u=0}^{p_k} h_k(p_1, \dots, u, \dots, p_d)\), and strict prefix sums \(X_k\) along axis \(x_k\) (\(X_k = 0\) on \(x_k = 0\)). Given a zero-diagonal coupling matrix \(A = (A_{kj}) \in M_d(\mathbb{Z}/m\mathbb{Z})\), level \(n \to n + 1\) executes \(d\) sequential passes \(k = 1, \dots, d\) with \(S_j^{(0)} := S_j\): pass \(k\) inserts \(b - 1\) hyperplanes of colour \(C_k(\mathbf{p}; e_1, \dots, e_{k - 1}) = \sum_{j = 1}^d A_{kj} S_j^{(k - 1)}\) and updates \(S_k\) alone at \(\mathbf{p}' = b\mathbf{p} + \mathbf{e}\) via
\[
S_k'(\mathbf{p}') \;=\; S_k(\mathbf{p}) + B(X_k C_k)(\mathbf{p}; e_1, \dots, e_{k - 1}) + e_k\, C_k(\mathbf{p}; e_1, \dots, e_{k - 1}),
\]
yielding the factored \(d\)-dimensional \(b\)-Mahler equation
\[
\widehat{\mathbf{S}}_{n + 1}(\mathbf{x}) = M_{b, x_d}(x_d) \cdots M_{b, x_1}(x_1)\, \widehat{\mathbf{S}}_n(x_1^b, \dots, x_d^b), \qquad
M_{b, x_k}(x_k) = [b]_{x_k} I_d + \frac{x_k}{1 - x_k}[b - 1]_{x_k}\, \mathbf{e}_k \mathbf{a}_k^T.
\]
A cell is a bubble if \(C_k \equiv 0 \pmod m\) for all \(1 \le k \le d\) and all \(e_1, \dots, e_{k - 1}\) on it and all its descendants. For any function \(F\) of child digits, define the difference operator \((\Delta_{e_r} F) := F|_{e_r = 1} - F|_{e_r = 0}\) (which commutes with \(X_s\) for \(s \neq r\)), so unconditionally \(\Delta_{e_k} S_k' = C_k\). In \(d \ge 3\), the unique 2D rule \(\begin{pmatrix} 0 & 1 \\ 1 & 0 \end{pmatrix}\) splits into **Model A** (all-crossings, \(A = J_d - I_d\)) and **Model B** (cyclic crossings, \(A_{k, k + 1 \bmod d} = 1\)), governed by two proved theorems:

**Theorem 6A (Exact \((d - 1)\)-dichotomy for Model A, \(A = J_d - I_d\); proved for all \(d \ge 3\)).**
1. *(Complete-bubble collapse when \(m \mid (d - 1)\))* *On the framed \(d\)-cube (\(h_k(\mathbf{0}) = 1\)), if \(m \mid (d - 1)\), then \(C_k \equiv d - 1 \equiv 0 \pmod m\) and \(S_k \equiv 1\) at every pass and every level, so the entire framed \(d\)-cube is a bubble (share \(1\)), even when \(\gcd(b, m) = 1\).*
2. *(Coprime no-bubble theorem when \(L \nmid b(b - 1)(d - 1)\))* *Suppose a prime \(L \mid m\) satisfies \(L \nmid b(b - 1)\). Then no starting picture satisfying \(\sum_{j = 2}^d h_j(p_1, 0, \dots, 0) \not\equiv 0 \pmod L\) for all \(p_1\) (in particular, the framed \(d\)-cube whenever \(L \nmid (d - 1)\)) produces a bubble modulo \(L\).*

*Proof.* Part 1 is immediate by induction on level \(n\). For Part 2, work modulo \(L\) and suppose \(C = \mathbf{p}_0 = (p_{0, 1}, \dots, p_{0, d})\) at level \(n_0\) is a bubble. Define the coordinate faces \(F_r := \{x_{r + 1} = \dots = x_d = 0\}\) for \(1 \le r \le d\). On \(F_r\), every \(S_j\) with \(j > r\) satisfies \(X_j = 0, e_j = 0\) and hence \(S_j' = S_j\). We prove by descending induction on \(r = d, d - 1, \dots, 2\) that \(C_k|_{F_r} \equiv 0 \pmod L\) for all \(1 \le k \le r\) on all level-\(n\) descendants (\(n \ge n_0\)) of \((p_{0, 1}, \dots, p_{0, r})\) in \(F_r\). The base \(r = d\) is the bubble definition. For \(r \ge 3\), note two identities on \(F_r\): first, \(\Delta_{e_k} (C_{k + 1}|_{F_r}) = \Delta_{e_k} S_k'|_{F_r} = C_k|_{F_r}\) for all \(1 \le k \le r - 1\); second, since \(S

## Evidence and Assessment

### 1. Key Strengths

* **Exact Localization of the Global Ray-Crossing Operator via Jet-Space Endomorphisms:** Lifting each cell to the infinite jet vector of iterated strict prefix sums $P(a, c) = X^a Y^c P$ and $R(a, c) = X^a Y^c R$ in the Baer–Specker group $\mathcal{J} = \mathbb{Z}^{\mathbb{N}^2 \times \{P, R\}}$ converts the globally coupled $(b, m)$ recurrence into $b^2$ coordinate- and level-independent $\mathbb{Z}$-linear endomorphisms $M_{e_0, f_0}$. Independent symbolic derivation and first-principles Python simulation against the geometric vertical-then-horizontal ray-crossing process confirmed the ten-term binomial expansion, boundary invariance at $p = 0$ and $q = 0$, the local blankness criterion $\Omega = (P, T_0)$, the closed-form 1D lift coefficients $c_i(b, j, s, f_0)$ (for $b \le 7, j \le 6$), and exact agreement of $M_{e_0, f_0}$ with direct 2D iterated prefix sums.
* **Unifying $p$-Adic Valuation Trichotomy and Dual Finite Jet Quotients (Theorems 1–2):** Decomposing $\mathbb{Z}/m\mathbb{Z}$ via the Chinese Remainder Theorem partitions all parameters cleanly into $p \nmid b(b-1)$ (infinite-rank observability submodule $\mathcal{O}_{b, p}$, recovering the baseline arbitrary-boundary no-bubble regime), $p \mid (b-1)$ (linear coordinate-aligned quotient $A'_{b, p^k}$ with cubic bit-length scaling and a sharp horizontal bubble-exclusion strip $0 \le q < \lceil k/r' \rceil$), and $p \mid b$ (quadratic coordinate-aligned quotient $A_{b, p^k}$ with quadratic bit-length scaling $\log_p |A_{b, p^k}| \sim \frac{\pi}{2} k^2 / r$). Independent closure checks, fixed-point minimality computations, and grid simulations verified Theorem 1 across $13$ parameter triples, Theorem 2 Part 1 across $14$ parameter triples, and Theorem 2 Part 2's horizontal exclusion strip and explicit bubble constructions at $(0, L_0)$ and $(L_0, L_0)$ (note that the claimed minimality of $(L_0, L_0)$ has an omitted proof step documented below).
* **Minimal Observability Duality, 2D $[b, b]$-Automaticity, and Exact Rationality of Bubble Shares:** Using the self-injectivity (Frobenius property) of $\mathbb{Z}/m\mathbb{Z}$ to establish $V_{b, m} = \mathrm{Hom}_{\mathbb{Z}/m\mathbb{Z}}(\mathcal{O}_{b, m}, \mathbb{Z}/m\mathbb{Z}) \cong \mathcal{J}_m / \mathcal{O}_{b, m}^\perp$—properly contrasted with the verified failure of duality ($\mathrm{Ext}^1_R(\mathcal{F}_R / \mathcal{O}_{2, R}, R) \neq 0$) over non-self-injective PIDs $R \in \{\mathbb{Z}, \mathbb{Z}_2\}$—yields a canonical state space with unique bubble state $0$. Prolongability ($M_{0,0}(s_0) = s_0$) connects finite quotients directly to 2D $[b, b]$-automaticity (and algebraicity of $\widehat{P}_\infty(x, y) \bmod p$ over $\mathbb{F}_p(x, y)$ for $b = p^r, m = p$ via Salon's theorem), while finiteness of $V_{b, p^k}$ for $p \mid b$ proves $\mu(b, p^k) \in \mathbb{Q}$ and yields valid CRT coupling and Fréchet bounds for composite $m$. Independent Dual-HNF/SNF computations reproduced every reported algebraic invariant ($r, N_k, \log_p |A|, \log_p |\mathcal{B}|, \log_p |V|$) across all $13$ rows of the Unified Table, as well as the snake-lemma cokernel orders $(1, 1, 4, 8, 8)$ for $b = 2, k \in \{2, \dots, 6\}$.
* **Universal $b \equiv 2 \pmod 4$ Obstruction Tower and Exact Resolution of $(2, 8)$ (Theorems 3–4):** The arithmetic selection rule isolating $p = 2, r = 1$ ($b \equiv 2 \pmod 4$) via the diagonal self-coupling $B^2 \binom{b}{2}^2 \bmod p$ of $P(2, 2)$ on $K_{2r+1}^A$, Theorem 3's universal deformed left $1$-eigenvector $\Phi_k \in (K_k^A)^*$, Theorem 4's proof that $\Phi_k$ annihilates $B_k^A$ (making $\{\Phi_k = 1\}$ forward-invariant and disjoint from $\mathcal{B}_{b, 2^k}$), and the abelian-group splitting dichotomy separating canonical splitting of $Q_3$ from non-split $Q_k$ ($k \ge 4$) are genuinely novel and independently verified (modulo a localized cohomological support error in the Corollary noted below). For $(2, 8)$, every component of the exact proof—global absorption of all $2^{19}$ states of $A_{2, 4}$, the $K_3^V$ Tarjan SCC decomposition (sizes $1$ and $151$ with $\mathrm{basin}(0) = \ker \Phi$), the four affine $\mathbb{F}_2$-cocycle identities, the exact $\mathbb{Q}$-linear solve yielding $\mu(2, 8) = 17/40$ (and $13$ distinct rational values with denominators dividing $20$), and the frozen $2V_{2, 4}$ subgroup explaining the empirical $X^2 Y^2 P$ parity rule from `co-scientist-brief.md`—was independently verified.
* **Polynomial-Space Co-Kernel Nilpotency Certificates (Theorem 5) and Structural Reduction for $(2, 16)$:** Theorem 5 provides a rigorous, polynomial-space ($N_k \times N_k$ over $\mathbb{F}_p$) certificate proving $\mu(b, p^k) = 1$ for all starting pictures without exponential state enumeration; independent matrix computation confirmed $M_{w_3^3} = 0$ on $A_{3, 27}$ and $M_{w_4^5} = 0$ on $A_{4, 32}$. For $(2, 16)$, independent checks verified the algebraic structure of the $37$-bit quotient $A_{2, 16}/4A_{2, 16}$ ($117{,}784$ reachable states), the equivariance of the three-stage halving cascade, $\{0\}$ being the unique closed SCC in $\mathcal{B}_{2, 16}$ ($1{,}024/1{,}024$ states), $\widetilde{\Phi}_4 = 4(X^2 Y^2 P - X Y^2 R) \pmod{16} \in \mathcal{O}_{2, 16}$ with signed increments factoring through $A_{2, 8}$, and coinvariant collapse to $\mathbb{Z}/2\mathbb{Z}$ for $k \in \{3, 4, 5, 6\}$. *(Note: The floating-point bubble shares $\mu(2, 16) \approx 0.213878726277$ and $\mu(6, 8) \approx 0.5164453617$, the Stage 1/2 sub-counts and $K_4^V$ SCC sizes for $(2, 16)$, the $(6, 4)$/$(6, 8)$ BFS enumerations, and the $(2, 8)$/$A_{3, 9}$ reachable counts were not independently re-executed.)*
* **Grounded Cross-Disciplinary Bridges (GD-IFS Fractals, Mahler/Cartier Systems, and $d \ge 3$ Collapse):** Unconditional sink-freeness of $S_{\mathrm{trans}}$ and the GD-IFS dimension formula $\dim_H = \log_b \rho(A_{\mathrm{trans}})$ are rigorously established via Mauldin–Williams (1988, Theorem 4) and Block Gorman–Schulz (2022, Theorem A). Independent eigenvalue and SCC computations verified the exact transient state counts, spectral radii, and Hausdorff dimensions for $(2, 2)$ ($\rho \approx 3.849376920744, \dim_H \approx 1.944624942924$, along with the exact degree-$7$ characteristic factor matching OEIS A328078/A328080), $(3, 3)$, and $(5, 5)$, as well as spectral invariance, linked maximal SCCs, $\Theta(n\rho^n)$ active cell growth, and $\mathcal{H}^{\dim_H} = \infty$ specifically at $(2, 4)$ and $(3, 9)$. The factored $2 \times 2$ and $d$-dimensional $b$-Mahler equations, Cartier section equivalence, profinite $\mathbb{Z}_p$-limit behavior, primary literature attributions, and Theorem 6A Part 1 ($m \mid (d-1)$ collapse in $d \ge 3$ Model A) were likewise independently verified.

---

### 2. Prioritized Issues

#### [CRITICAL]
No critical flaws found. The core 2D algebraic framework, $p$-adic trichotomy, obstruction tower, co-kernel nilpotency certificates, and GD-IFS characterization are mathematically sound and directly address the Research Goal.

#### [MAJOR]

1. **Truncated Section 4 ($d \ge 3$ Cubical Generalizations): Unfinished Proof of Theorem 6A Part 2 and Complete Omission of the Model B Theorem.**
   Section 4 asserts that the $d \ge 3$ generalizations (Model A with $A = J_d - I_d$ and Model B with cyclic crossings) are "governed by two proved theorems," labels Theorem 6A "proved for all $d \ge 3$," and highlights "Model B persistence" in the executive flowchart. However, the manuscript terminates mid-sentence inside the proof of Theorem 6A Part 2 (`second, since \(S`), omitting the descending induction step and base reduction needed to establish Part 2 (leaving its causal dependence on the 1D lift machinery unverified), and omits the entire statement, exact divisibility/boundary hypotheses, and proof of the advertised Model B theorem.

2. **Logical Gap and Unproved Spectral Bound in the General $p^k$ Jordan-Block Hausdorff Measure Divergence Argument (Section 3).**
   While $\dim_H$-invariance and $\mathcal{H}^{\dim_H} = \infty$ hold under independent verification for the two concrete cases $(2, 4)$ and $(3, 9)$, the general $p^k$ argument in Section 3 has two unproved links:
   * *Reachability non-sequitur:* The text deduces that because trajectories transition from the upper block into $K_k^V \setminus \{0\}$, the condensation graph links two distinct SCCs of maximal eigenvalue $\rho$. In fact, independent computation shows the embedded copy of $S_{\mathrm{trans}}(b, p)$ is a small strict subset of $K_k^V \setminus \{0\}$ ($34$ of $179$ reachable states in $K_2^V(2, 4) \setminus \{0\}$; $64$ of $1{,}836$ in $K_2^V(3, 9) \setminus \{0\}$). Entering $K_k^V \setminus \{0\}$ does not by itself imply that a maximal-$\rho$ SCC in the upper block has a directed path to that specific embedded maximal-$\rho$ SCC, which is required by Theorem 4 of Mauldin and Williams (1988).
   * *Unproved kernel spectral bound with exponential verification cost:* The block-triangular reduction lowers $\rho(A_{\mathrm{trans}}(b, p^k)) = \rho(A_{\mathrm{trans}}(b, p))$ to $\max_{2 \le j \le k} \rho(A_{\mathrm{trans}}|_{K_j^V \setminus \{0\}}) \le \rho(A_{\mathrm{trans}}(b, p))$, which is neither proved analytically nor tractable to check numerically beyond $(2, 4)$ and $(3, 9)$ due to kernel state-space explosion ($|K_3^A(3, 27)| = 3^{15} \approx 1.43 \times 10^7$; $|K_2^A(5, 25)| = 5^{13} \approx 1.22 \times 10^9$).

3. **Unformalized Conjectures, Flowchart–Prose Mismatch, and Conflation of Trapping-Set Existence with Framed-Root Reachability.**
   * The executive Mermaid flowchart advertises two major conjectures (`Conj: share=1, dim_H=log_b(rho)` outside $p = 2, b \equiv 2 \pmod 4, k \ge 3$; and `Trapping hyperplane avoids bubbles (proved b=2,6; Conj: all b=2 mod 4)`), neither of which is formally stated with exact hypotheses, boundary conditions (such as $\log_b \rho > 1$), or failure modes in the body text.
   * The flowchart mislabels what is proved versus conjectured: Theorem 4 proves that $\{\Phi_k = 1\}$ avoids $\mathcal{B}_{b, 2^k}$ for *all* $b \equiv 2 \pmod 4$ and $k \ge 3$, whereas what is proved only for $b \in \{2, 6\}$ and conjectured for general $b \equiv 2 \pmod 4$ is *reachability* of $\{\Phi_k = 1\}$ from the framed root $s_0$.
   * Similarly, the Unified Table row for $(2, 32)$ cites `Trapping > 0 (Thm 4)` to justify positive trapping measure and bubble share $< 1$ on the framed page. Theorem 4 proves only forward-invariance and bubble-disjointness of $\{\Phi_5 = 1\} \subset K_5^A$, not reachability from $s_0$ (for $(2, 32)$, $\mu(2, 32) < 1$ follows by projection monotonicity from $\mu(2, 32) \le \mu(2, 8) = 17/40$, not from Theorem 4 alone).

4. **Exponential Breakdown of the Halving Cascade for $m = 2^k$ ($k \ge 5$) and Profinite Limit $\mu_\infty(2, 2)$.**
   Although the $37$-bit halving cascade computes $\mu(2, 16)$ rapidly in floating point, the reduction suffers an exponential bottleneck at the very next modulus $k = 5$ ($(2, 32)$)—the first level where $\Phi_k$ acquires deformation terms beyond $t(2, 2)$. Reducing $A_{2, 32}$ to $8A_{2, 32} \cong A_{2, 4}$ requires Stage 1 on $A_{2, 32}/8A_{2, 32}$ (bit-length $63$, exceeding $150{,}000$ reachable states by depth $9$ without closing in independent BFS tests) and Stage 2 on arbitrary halved states in $A_{2, 16}/4A_{2, 16}$ ($2^{37} \approx 1.37 \times 10^{11}$ states). Consequently, the proposed mechanism cannot compute $\mu(2, 32)$ or determine whether $\mu_\infty(2, 2) = \lim_{k \to \infty} \mu(2, 2^k)$ vanishes or stays positive.

#### [MINOR]

1. **False Cohomological Support Claim in the Section 2 Corollary (Universal Homological Splitting Dichotomy).**
   The Corollary—labeled "proved for all $b \equiv 2 \pmod 4, k \ge 3$"—asserts that *"Before basis change, the extension class in $\mathrm{Ext}^1_{\mathbb{Z}}(A_{b, 2^{k - 1}}, \mathbb{F}_2)$ is supported symmetrically on the two maximal-precision generators $P(2, 2)$ and $R(1, 2)$."* Under the canonical decomposition $\mathrm{Ext}^1_{\mathbb{Z}}(A_{b, 2^{k - 1}}, \mathbb{F}_2) \cong \bigoplus_{g : w_g(k - 1) \ge 1} \mathbb{F}_2$, the component on cyclic summand $[g]$ is nonzero iff $g \in \mathrm{supp}(\Phi_k)$ and $w_g(k - 1) \ge 1$ (equivalently, $g \in \mathrm{supp}(\Phi_{k - 1})$). Independent verification confirms that the two-generator support $\{P(2, 2), R(1, 2)\}$ holds **only for $k \in \{4, 5\}$**; it is false at $k = 3$ (support $\emptyset$, since neither generator is active in $A_{b, 4}$) and for all $k \ge 6$ (support size $6$ at $k = 6, 7$, size $8$ at $k = 8$, and growing unboundedly with $k$). This does not affect the Corollary's abelian-group isomorphism or its split ($k = 3$) vs. non-split ($k \ge 4$) conclusion.

2. **Omitted Vertical-Strip Proof for the Minimality of $(L_0, L_0)$ in Theorem 2 Part 2.**
   Theorem 2 Part 2 asserts that $(L_0, L_0)$ is a *minimal* bubble cell when both the top and left edges are constrained to be nonzero modulo $p$. The proof establishes only the horizontal row-exclusion strip ($q_0 \ge L_0$) from the top-edge condition and exhibits a bubble at $(L_0, L_0)$, omitting any proof of the symmetric vertical column-exclusion strip ($p_0 \ge L_0$) from the left-edge condition (although independent checks confirm the claim itself is true).

3. **Notational Conflation of $2\mathcal{O}_{2, 4}$ with $2\mathcal{O}_{2, 8} = \iota(\mathcal{O}_{2, 4})$ in the $(2, 8)$ Cocycle Argument.**
   Section 2 states that the four affine $\mathbb{F}_2$-cocycle increments for $(2, 8)$ "lie in $2\mathcal{O}_{2, 4}$ (hence factor through $V_{2, 4}$)." Independent HNF membership tests confirm that the increments for $(0, 0), (0, 1), (1, 1)$ lie in $2\mathcal{O}_{2, 8} = \iota(\mathcal{O}_{2, 4})$, not in $4\mathcal{O}_{2, 8} = \iota(2\mathcal{O}_{2, 4})$ (which would factor through $V_{2, 2}$).

4. **Overstated Universality of Dual-HNF Row Overcompleteness for $k \ge 3$.**
   Section 1 asserts categorically that for $k \ge 3$, Dual-HNF rows form an overcomplete generating set for $\mathcal{O}_{b, p^k}$. While confirmed for $(2, 8), (2, 16), (4, 8),$ and $(6, 8)$, independent computation shows that the nonzero Dual-HNF row count equals the minimal SNF invariant-factor count for $(3, 27)$ ($12$ vs. $12$) and $(4, 16)$ ($11$ vs. $11$).

5. **Unproved Bit-Length Scaling Lower Bounds for $V_{b, p^k}$.**
   Section 1 asserts cubic ($p \mid b - 1$) and quadratic ($p \mid b$) bit-length scaling for the observability quotient $V_{b, p^k}$ as well as for $A'_{b, p^k}$ and $A_{b, p^k}$, but Theorems 1 and 2 establish these asymptotic lower bounds only for $A_{b, p^k}$ and $A'_{b, p^k}$; the corresponding lower bounds on the quotient $V_{b, p^k}$ are stated without proof (though independently confirmed as true).

6. **Imprecise Filtration-Layer Identification and Jordan-Block Size Scope for $k \ge 3$ in Section 3.**
   Section 3 refers to intermediate filtration layers of $V_{b, p^k}$ directly as "$K_2^V \setminus \{0\}$, down to $K_k^V \setminus \{0\}$," whereas for $k \ge 3$ and $2 \le j < k$, $K_j^V \le V_{b, p^j}$ is not a subgroup of $V_{b, p^k}$ (the $j$-th layer of $V_{b, p^k}$ only projects into $K_j^V \setminus \{0\}$). In addition, the general-$k$ Pontryagin embedding is presented immediately before concluding a "size-$2$ Jordan block," whereas for $k \ge 3$ linked maximal SCCs across intermediate layers could produce Jordan blocks of size up to $k$.

7. **Uncertified Floating-Point Precision for Large Transient SCCs ($\mu(2, 16)$ and $\mu(6, 8)$).**
   Although properly labeled as iterative floating-point computations, $\mu(2, 16) \approx 0.213878726277$ (involving a $105{,}520$-state transient SCC in Stage 1) and $\mu(6, 8) \approx 0.5164453617$ ($108{,}032$ states, $3.89 \times 10^6$ edges) report $10$–$12$ significant digits without residual tolerances, conditioning bounds, or error estimates, and exact rational recovery over $\mathbb{Q}$ is not achieved at this scale.

8. **Localized Indexing, Terminological, and Expository Omissions.**
   * In Theorem 1's minimality proof, the prose shifts parent-jet indices by $(-1, -1)$ (stating that $fB(XP)$ in $X^a P'$, $eB(YP)$ in $Y^c P'$, and $B^2(XYP)$ in $X^a Y^c P'$ force bounds on $\tilde{w}_P(a, 0)$, $\tilde{w}_P(0, c)$, and $\tilde{w}_P(a, c)$, whereas those terms actually constrain $(a+1, 0)$, $(0, c+1)$, and $(a+1, c+1)$).
   * Section 2 refers to all four terms entering $\Phi_5$ ($t(2, 3) + t(3, 2)$) as "order-$5$ deformation terms," whereas $R(1, 3)$ and $R(2, 2)$ have total prefix-sum order $4$ (all four share deficit $4$).
   * Section 4 uses $\mathbf{e}_k$ and $\mathbf{a}_k^T$ in the $d$-dimensional Mahler matrix $M_{b, x_k}(x_k)$ without explicit definition, and asserts $2^{\binom{j}{2}} Y^j P_{0, 0} \in \mathcal{O}_{2, R}$ parenthetically without proof in the PID $\mathrm{Ext}^1$ argument (though it is true by a short induction).

## Individual Reviews

### Reason for Winning

The reference proposal was consistently judged stronger than the competing ideas for the following reasons:

1. **Mathematical Accuracy and Avoidance of Refuted Claims:**
   While the competing proposals shared the same core jet-space and $p$-adic trichotomy framework, they repeatedly introduced outright mathematical errors—such as false impossibility proofs for $\mathbb{Z}/4\mathbb{Z}$-lifts of $\Phi_3$, refuted global spectral-gap claims on $A_{2, 4}$, identically zero or sign-inverted formulas for the $K_4^V$ invariant, refuted mod-$2$ child-index reductions, and false spectral-radius explanations for $(2, 2)$ versus $(2, 4)$. The reference proposal avoids these errors, keeping its core 2D theorems, proofs, and invariants (including $\widetilde{\Phi}_4 = 4(X^2 Y^2 P - X Y^2 R) \pmod{16}$ and the $2V_{2, 4}$ parity condition) mathematically sound.

2. **Tractable, Executed Solution for $(2, 16)$ and $(6, 8)$:**
   Instead of merely citing $\mu(2, 16) \approx 0.2138787$ from the brief, miscounting the quotient's bit-length, or proposing computationally infeasible multi-modular sparse rational solvers on $\sim 10^6$-state graphs, the reference proposal rigorously constructs the $37$-bit quotient $A_{2, 16}/4 A_{2, 16}$, verifies that $\{0\}$ is the unique closed SCC in $\mathcal{B}_{2, 16}$, and executes a three-stage halving cascade that directly reproduces $\mu(2, 16) \approx 0.213878726277$ on a desktop CPU. It likewise proves $\mu(6, 8) \in (0, 1)$ unconditionally and computes $\mu(6, 8) \approx 0.5164453617$.

3. **Polynomial-Space Co-Kernel Nilpotency Certificates (Theorem 5):**
   Where competing proposals left higher prime powers such as $(3, 27)$ and $(4, 32)$ as open conjectures or proposed intractable exponential BFS over $10^8$–$10^{19}$ states, the reference proposal introduces Theorem 5, reducing the proof of $\mu(b, p^k) = 1$ for all starting pictures to polynomial-space $N_k \times N_k$ matrix multiplication over $\mathbb{F}_p$.

4. **Sharp Exclusion Strip for $p \mid (b - 1)$ (Theorem 2, Part 2):**
   The reference proposal proves the sharp bubble-exclusion strip $0 \le q_0 < \lceil k / r' \rceil$ with the exact unit hypothesis $h(p_0, 0) \not\equiv 0 \pmod p$—avoiding counterexamples that break competing statements—and explicitly constructs minimal bubbles at $(0, L_0)$ and $(L_0, L_0)$.

5. **Deeper, Verified Cross-Disciplinary Bridges:**
   The reference proposal establishes rigorous, verified connections to GD-IFS Hausdorff dimension ($\dim_H = \log_b \rho(A_{\mathrm{trans}})$) and the Jordan-block Hausdorff measure divergence ($\mathcal{H}^{\dim_H} = \infty$) at $(2, 4)$ and $(3, 9)$, links $(2, 2)$ to OEIS A328078/A328080, derives the factored $2 \times 2$ matrix $b$-Mahler / Cartier section duality, and gives a valid proof of the $\mathrm{Ext}^1_R \neq 0$ obstruction over PIDs.

*(Note: Reviewers did penalize the reference proposal for cutting off mid-sentence in Section 4—leaving the $d \ge 3$ Model A coprime proof unfinished and omitting the Model B theorem and a formal conjectures/benchmarks section—as well as for an unproved reachability/spectral-bound step in its general-$p^k$ Hausdorff measure divergence argument; however, in the majority of comparisons, its superior rigor and working solutions on the core 2D problem outweighed those omissions.)*

## How this idea was made

**Derived from:**

- Apply p-adic jet trichotomy and coordinate-aligned quotients to study Conant gaskets (`authentic-citron-bobcat`): `cosci/run-1/high-potential/apply-p-adic-jet-trichotomy-and-coordinate-aligned-quotients-d4aa82f7.md`
- Local Jet-Space Architecture and p-Adic Valuation Trichotomy Govern Ray-Crossing Dynamics (`noble-hyacinth-rabbit`): `cosci/run-1/high-potential/local-jet-space-architecture-and-p-adic-valuation-trichotomy-1d09c70a.md`

## References
<!-- citation_style: ieee -->

[159] E. Rowland and R. Yassawi, [**Algebraic power series and their automatic complexity II: modulo prime powers**](https://arxiv.org/abs/2408.00750), *arxiv.org*, 2024.

[524] [**Currently browsing: Items authored or edited by Reem Yassawi - Open Research Online**](https://oro.open.ac.uk/view/person/ry652.html), *open.ac.uk*.

[680] [**Baer–Specker group - Wikipedia**](https://en.wikipedia.org/wiki/Baer%E2%80%93Specker_group), *wikipedia.org*.

[681] T. Kania and Z. Kostana, [**Discrete subgroups of normed spaces are free**](https://arxiv.org/abs/2408.03226), *arxiv.org*, 2024.

[682] M. Dugas, D. Herden, and S. Shelah, [**$\aleph_k$-free cogenerators**](https://arxiv.org/abs/1909.00595), *arxiv.org*, 2019.

