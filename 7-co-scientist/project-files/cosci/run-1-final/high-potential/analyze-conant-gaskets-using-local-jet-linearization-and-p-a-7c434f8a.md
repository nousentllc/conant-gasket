# Analyze Conant Gaskets Using Local Jet Linearization and p-Adic Trichotomy

**Goal:** Abstract & Intersectional Structure of the Conant Gasket
**Status:** HIGH POTENTIAL
**Review score:** 4.0 / 5
**Tournament record:** 8 won, 3 lost, 6 drawn of 17
**Generated on:** December 31, 2026

---

> ### Agent Insights
>
> The framework successfully connects algebraic structures and dynamical systems through rigorous derivations and structural properties. At the same time, certain definitions concerning asymptotic convergence need refinement to prevent apparent contradictions with foundational baseline results. Furthermore, specific numerical calculations present reproducibility challenges due to under-specified parameter definitions, and empirical validation tests face severe computational scaling barriers at higher parameter levels. Resolving these conceptual ambiguities and practical limitations will be essential for confirming the proposed asymptotic behaviors.

## Abstract

The proposed framework linearizes the nonlocal $(b, m)$ Conant gasket ray-crossing operator by lifting cell states to an infinite jet space of iterated strict prefix sums, converting subdivision into coordinate-independent linear endomorphisms dual to radix-$b$ Cartier sections on a factored $2 \times 2$ rational $b$-Mahler system. Applying Chinese Remainder Theorem decomposition and Pontryagin duality over finite Frobenius rings $\mathbb{Z}/p^k\mathbb{Z}$, the dynamics split into three $p$-adic regimes: an infinite-rank coprime regime ($p \nmid b(b-1)$) that forbids bubbles, a linear-truncation regime ($p \mid (b-1)$) governed by $\mathrm{SL}_2$ shears and a sharp row-exclusion strip, and a quadratic-truncation divisible regime ($p \mid b$) whose minimal observability quotients yield $[b, b]$-automaticity, rational bubble shares, exact GD-IFS Hausdorff dimensions, and block-triangular spectral invariance across prime-power towers. Within the divisible regime, an arithmetic selection rule isolates $b \equiv 2 \pmod 4$ ($k \ge 3$) via a universal $\mathbb{F}_2$-obstruction tower and homological splitting dichotomy, proving the trapping mechanism that resolves the exact $17/40$ bubble share for $(2, 8)$, positive-measure trapping for $(6, 8)$, and cocycle lifts at $(2, 16)$. Finally, the framework separates $2$-adic arithmetic carries from nilpotency through equal-characteristic $\mathbb{F}_p[t]/(t^k)$ deformations, extends the Mahler architecture to $d \ge 3$ cubical grids—where sequential all-transverse crossing suffers a $(d-1)$-divisibility collapse while cyclic crossing preserves the trichotomy—and formulates falsifiable conjectures on non-trapping universality, spectral invariance, and profinite $\mathbb{Z}_2$ decay.

## Attributes

| Attribute | Value |
|---|---|
| Mathematical Framework | p-adic Dynamics |
| Evidence Strength | 4 |
| Correctness | 4 |
| Novelty | 5 |
| Feasibility | 2 |

## Core Hypothesis and Innovations

### 1. Overview: Local Jet-Space Linearization and the \(p\)-Adic Trichotomy

In the baseline planar construction (`co-scientist-brief.md`, generalizing the \(b = m = 2\) Conant gasket introduced by Conant in 2019 and formalized algebraically by McIlroy 2023), fixed integers \(b \ge 2\) and \(m \ge 2\) govern the evolution of cumulative top-edge and left-edge sums \((P, R) \in (\mathbb{Z}/m\mathbb{Z})^2\) across subdivision levels \(n \to n + 1\) at child \((bp + e, bq + f)\) (\(0 \le e, f < b\)) via
$$R' = T_e = R + B(XP) + eP, \qquad P' = P + B(Y T_e) + f T_e, \qquad B = b - 1,$$
where \(X\) and \(Y\) are strict prefix sums along rows and columns. Both recurrences hold unchanged along the top and left boundaries (\(p = 0\) or \(q = 0\)), where strict prefix sums over empty index sets vanish. A cell is locally blank modulo \(m\) when \(\Omega := (P, T_0) = (P, R + B(XP)) \equiv (0, 0) \pmod m\) (since \(T_e = T_0 + eP\)), and is a bubble when this holds in the cell and all its descendants.

Although the recurrences are nonlocal on the grid, lifting each cell to the infinite jet vector \(\mathcal{J}_m = (\mathbb{Z}/m\mathbb{Z})^{\mathbb{N}^2 \times \{P, R\}}\) of all iterated strict prefix sums \(P(a, c) = X^a Y^c P\) and \(R(a, c) = X^a Y^c R\) (\(a, c \ge 0\)) converts global subdivision into \(b^2\) coordinate- and level-independent \(\mathbb{Z}\)-linear endomorphisms \(M_{e, f}: \mathcal{J}_m \to \mathcal{J}_m\). These endomorphisms are algebraically dual to multivariate radix-\(b\) Cartier section operators acting on a factored \(2 \times 2\) rational matrix \(b\)-Mahler equation for the generating series of \((P_n, R_n)\).

```mermaid
flowchart TD
    A["Global (b, m) ray-crossing operator"] --> B["Lift to prefix-sum jet space J and factored b-Mahler system"]
    B --> C["CRT split to prime-power moduli p^k"]
    B --> L["d >= 3 cubical Mahler generalization"]
    L --> M["Model A vs Model B: (d-1)-divisibility collapse"]
    C --> D["p divides neither b nor b-1"]
    D --> E["Infinite observability; nonzero top edge forbids bubbles"]
    C --> F["p divides b-1 (r' = v_p(b-1) >= 1)"]
    F --> G["Linear truncation A'(b, p^k); SL(2) shear; sharp exclusion strip q < ceil(k/r')"]
    C --> H["p divides b (r = v_p(b) >= 1)"]
    H --> I["Quadratic truncation A(b, p^k) and dual observability quotient V(b, p^k)"]
    I --> J["Tower block-triangularity: spectral radius determined by base + kernel fibers"]
    I --> K{"p = 2, b = 2 (mod 4), k >= 3?"}
    K -->|No| N["No parity-freezing invariant on K_k^A (Conjecture: share = 1, dim_H = log_b rho)"]
    K -->|Yes| O["Universal F_2-invariant Phi_k; Q_3 split, Q_k non-split (k>=4); trapping hyperplane"]
```

For a prime-power modulus \(m = p^k\), the \(p\)-adic valuations \(r = v_p(b)\) and \(r' = v_p(b - 1)\) partition the dynamics into three regimes:
1. **Non-degenerate coprime regime (\(p \nmid b(b - 1)\)):** Both \(b\) and \(B\) are \(p\)-adic units, so upward jet coupling never truncates; the observability module has infinite rank, recovering the arbitrary-boundary no-bubble theorem of `co-scientist-brief.md`. (Infinite rank of the general observability module does not by itself imply that the specific framed-root sequence fails to be \([b, b]\)-automatic.)
2. **Degenerate coprime regime (\(p \mid (b - 1)\), \(r' \ge 1\)):** Powers of \(B\) truncate the jet space along a linear boundary \(a + c < \lceil k / r' \rceil\), yielding a finite abelian \(p\)-group automaton \(A'_{b, p^k}\) whose bit-length grows cubically in \(k\). Framed pages remain bubble-free via \(\mathrm{SL}_2(\mathbb{F}_p)\) reduction, while arbitrary nonzero-top-edge pictures obey a sharp bubble-exclusion strip \(0 \le q < \lceil k / r' \rceil\).
3. **Divisible regime (\(p \mid b\), \(r \ge 1\)):** Powers of \(b\) truncate the jet space along a quadratic boundary, yielding two finite abelian \(p\)-group quotients that must be kept strictly distinct:
   - The **coordinate-aligned quotient** \(A_{b, p^k}\) (single-step kernel \(K_k^A := \ker(A_{b, p^k} \to A_{b, p^{k-1}}) \cong \mathbb{F}_p^{N_k}\)), which supports closed-form proofs of an infinite \(\mathbb{F}_2\)-obstruction tower \(\Phi_k\) and non-split group extensions \(Q_k\) for all \(b \equiv 2 \pmod 4\), \(k \ge 3\).
   - The **minimal observability quotient** \(V_{b, p^k} \cong A_{b, p^k} / \mathcal{B}_{b, p^k}\) (single-step kernel \(K_k^V := \ker(V_{b, p^k} \to V_{b, p^{k-1}})\)), obtained via Pontryagin duality over the Frobenius ring \(\mathbb{Z}/p^k\mathbb{Z}\). Here \(0 \in V_{b, p^k}\) is the unique bubble state, bubble coverage shares \(\mu(b, p^k)\) are unconditionally rational, and tower block-triangularity explains exact spectral invariance across non-trapping prime-power lifts as well as trapping jumps.

#### Chinese Remainder Theorem (CRT) Decomposition and Coupled Absorption

For composite \(m = \prod_{i=1}^s p_i^{k_i}\), \(\mathbb{Z}/m\mathbb{Z} \cong \prod_{i=1}^s \mathbb{Z}/p_i^{k_i}\mathbb{Z}\) splits **cell-wise** bubble membership: a cell is a bubble modulo \(m\) if and only if it is simultaneously a bubble modulo every \(p_i^{k_i}\). Letting \(E_i\) be the event that an i.i.d. uniform infinite child word \(((e_1, f_1), (e_2, f_2), \dots)\) produces a bubble modulo \(p_i^{k_i}\), the composite bubble share is \(\mu(b, m) = \mathbb{P}(\bigcap_{i=1}^s E_i)\). Because all prime-power factors are driven by the *same* shared child indices on the diagonal of \(\prod_i V_{b, p_i^{k_i}}\), the events \(E_i\) are generally coupled:
- If any \(p_i \nmid b\), then \(\mu(b, p_i^{k_i}) = 0\) on framed pages, forcing \(\mu(b, m) = 0\).
- If every \(p_i \mid b\) and \(\mu(b, p_j^{k_j}) = 1\) for all \(j \neq i_0\), then \(\mathbb{P}(E_j) = 1\) for all \(j \neq i_0\), so without any independence assumption \(\mu(b, m) = \mu(b, p_{i_0}^{k_{i_0}})\) (e.g., \(\mu(6, 24) = \mu(6, 8)\) whenever \(\mu(6, 3) = 1\)).
- If two or more factors dividing \(b\) have shares strictly in \((0, 1)\), \(\mu(b, m)\) remains an exact rational number bounded unconditionally by the Fréchet inequalities \(\max(0, \sum_i \mu(b, p_i^{k_i}) - (s - 1)) \le \mu(b, m) \le \min_i \mu(b, p_i^{k_i})\).

---

### 2. Local Jet Quotients, Pontryagin Observability, and Tower Spectral Invariance

#### Closed-Form Subdivision Coefficients

Expanding \(R'\) and \(P'\) in the binomial basis \(\binom{e}{s_x}\binom{f}{s_y}\) (\(s_x, s_y \in \{0, 1\}\)) gives
$$R' = R + B(XP) + eP, \qquad P' = P + B(YR) + B^2(XYP) + eB(YP) + fR + fB(XP) + efP.$$
By the 1D lift lemma in `co-scientist-brief.md`, for any sequence \(F\) at level \(n\) and \(G(bk + f) = \binom{f}{s} F(k)\), \((Y^j G)(bq + f_0) = \sum_{i=0}^j c_i(b, j, s, f_0)(Y^i F)(q)\). Applying the hockey-stick identity and forward differences in the Newton basis \(\binom{d-1}{i-1}\) yields exact closed forms for all \(j \ge 0\), \(0 \le i \le j\), \(0 \le f_0 < b\) (with \(c_{-1} := 0\)):
$$c_i(b, j, 0, f_0) = \sum_{t=0}^{i} (-1)^{i - t} \binom{i}{t} \binom{bt + f_0}{j}, \qquad c_i(b, j, 1, f_0) = c_i(b, j + 1, 0, f_0) - b\, c_{i - 1}(b, j, 0, f_0).$$
In particular, \(c_0(b, j, s, f_0) = \binom{f_0}{j + s}\); the leading coefficients are \(c_j(b, j, 0, f_0) = b^j\) (\(j \ge 0\)) and \(c_j(b, j, 1, f_0) = \binom{b}{2} b^{j-1}\) (\(j \ge 1\), with \(c_0(b, 0, 1, f_0) = f_0\)); and the sub-leading \(s = 0\) coefficient is \(c_{j-1}(b, j, 0, f_0) = b^{j-1} f_0 + \binom{b}{2} b^{j-2}(j - 1)\) for \(j \ge 2\) (with \(c_0(b, 1, 0, f_0) = f_0\)). *(Provenance: analytically derived and verified against direct iterated prefix sums for \(b \in \{2, \dots, 6\}\), \(s \in \{0, 1\}\), \(0 \le j \le 5\), all \(0 \le f_0 < b\).)* Since \(X\) and \(Y\) commute on independent axes, each child jet \(Q'(a, c)\) at \((bp + e_0, bq + f_0)\) is a finite \(\mathbb{Z}\)-linear combination of parent jets \(Q(u + \delta_x, v + \delta_y)\) with axis-factorized coefficients \(\alpha\, c_u(b, a, s_x, e_0)\, c_v(b, c, s_y, f_0)\).

#### Theorem 1 (Coordinate-Aligned Jet Quotient for \(p \mid b\) — Proved)

*Fix \(b \ge 2\), a prime \(p \mid b\) with \(r = v_p(b) \ge 1\), and \(k \ge 1\). Define deficits \(d_P(a, c) = \binom{a}{2} + \binom{c}{2}\) and \(d_R(a, c) = \binom{a+1}{2} + \binom{c}{2}\), and precision profile \(w_Q(a, c) = \max(0, k - r\, d_Q(a, c))\) for \(Q \in \{P, R\}\). Then*
$$A_{b, p^k} = \bigoplus_{a, c \ge 0} \left(\mathbb{Z}/p^{w_P(a, c)}\mathbb{Z} \;\oplus\; \mathbb{Z}/p^{w_R(a, c)}\mathbb{Z}\right)$$
*is closed under all \(b^2\) child maps \(M_{e, f}\), determines \((P, R) \pmod{p^k}\) at all descendants, and is the minimal coordinate-aligned quotient of the free jet group \(\mathcal{J}\) determining \(P \pmod{p^k}\) at all descendants.*

**Proof.** Note \(d_P(a + 1, c) = d_R(a, c)\). For every \(0 \le i \le j\), \(\binom{i+1}{2} - \binom{j}{2}\) equals \(j\) if \(i = j\) and is \(\le 0\) if \(i < j\); since \(v_p(c_j(b, j, 0, f_0)) = rj\) and \(c_i \in \mathbb{Z}\), we have \(v_p(c_i(b, j, 0, f_0)) \ge r(\binom{i+1}{2} - \binom{j}{2})\) universally. Checking all 10 constituent terms of \(R'(a, c)\) and \(P'(a, c)\) shows \(v_p(C_{\mathrm{term}}) \ge r(d_Q(\alpha, \gamma) - d_{Q'}(a, c))\), proving closure. For coordinate-aligned minimality, trace unique-source parent jets in \(P'\): \(fB(XP)\) at \(f_0 = 1\) forces \(\tilde{w}_P(a, 0) \ge k - r\binom{a}{2}\); \(eB(YP)\) at \(e_0 = 1\) forces \(\tilde{w}_P(0, c) \ge k - r\binom{c}{2}\); \(B^2(XYP)\) (coefficient \(B^2 b^{a+c}\)) inductively forces \(\tilde{w}_P(a, c) \ge k - r d_P(a, c)\); and \(fR\) (\(c = 0, f_0 = 1\)) together with \(B(YR)\) (\(c \ge 1\)) forces \(\tilde{w}_R(a, c) \ge k - r d_R(a, c)\). \(\blacksquare\)

Active generators fill the quarter-disk \(\binom{a}{2} + \binom{c}{2} < k/r\), so \(N_k \sim \pi k / r\) and \(\log_p |A_{b, p^k}| \sim \frac{\pi}{2} k^2 / r\).

#### Theorem 2 (Linear Jet Quotient and Sharp Exclusion Strip for \(p \mid (b - 1)\) — Proved)

*Fix \(b \ge 2\), a prime \(p \mid (b - 1)\) with \(r' = v_p(b - 1) \ge 1\), and \(k \ge 1\), and set \(L_0 = \lceil k / r' \rceil\).*
1. *With \(w'_P(a, c) = w'_R(a, c) = \max(0, k - r'(a + c))\), \(A'_{b, p^k} = \bigoplus_{a, c \ge 0} (\mathbb{Z}/p^{w'_P(a, c)}\mathbb{Z} \oplus \mathbb{Z}/p^{w'_R(a, c)}\mathbb{Z})\) is closed under all \(b^2\) child maps and is the minimal coordinate-aligned quotient of \(\mathcal{J}\) determining \(P \pmod{p^k}\) at all descendants, with \(N'_k = L_0(L_0 + 1) \sim k^2/(r')^2\) and \(\log_p |A'_{b, p^k}| = L_0(L_0 + 1)(k - \frac{2r'(L_0 - 1)}{3}) \sim k^3 / (3(r')^2)\).*
2. *For any starting picture whose top edge satisfies \(h(p_0, 0) \not\equiv 0 \pmod p\) for all \(p_0\), no cell \((p_0, q_0)\) in rows \(0 \le q_0 < L_0\) can be a bubble modulo \(p^k\). Conversely, bubbles with nonzero top (and left) edge modulo \(p\) exist at row \(q_0 = L_0\) for every \(p \mid (b - 1)\) and every \(k \ge 1\). When \(k \le r'\), \(A'_{b, p^k} = (\mathbb{Z}/p^k\mathbb{Z})^2\) acts via the \(\mathrm{SL}_2(\mathbb{Z}/p^k\mathbb{Z})\) shear \(\begin{pmatrix} 1 + ef & f \\ e & 1 \end{pmatrix}\).*

**Proof.** (1) Every shift \((\delta_x, \delta_y) \in \{0, 1\}^2\) carries prefactor \(B^{\delta_x + \delta_y}\) of valuation \(r'(\delta_x + \delta_y)\), while \((u + \delta_x + v + \delta_y) - (a + c) \le \delta_x + \delta_y\), proving closure. Minimality follows by induction on \(a + c\) using only \(s = 0\) and \(j = 0\) unique-source terms (\(fR\) at \(f_0 = 1\), \(B(XP)\), \(B(YR)\), \(eP\) at \(e_0 = 1\)), where \(b\) is a \(p\)-adic unit, avoiding \(\binom{b}{2}\) valuation drops at \(p = 2, b \equiv 1 \pmod 4\).
(2) If \(C = (p_0, q_0)\) at level \(n_0\) is a bubble modulo \(p^k\) with \(q_0 < L_0\), induction on \(j \in \{0, \dots, L_0 - 1\}\) using \(B^j (Y^j P') \equiv 0 \pmod{p^k}\) and \(p \nmid b\) yields \(B^j Y^j P \equiv 0\) and \(B^j Y^j T_e \equiv 0 \pmod{p^k}\) on \(C\) and all descendants. Since \(v_p(B^j) = j r' < k\) for \(0 \le j \le q_0\), dividing by \(p^{jr'}\) gives \(Y^j P(p_0, q_0) \equiv 0 \pmod p\) for \(0 \le j \le q_0\); the unit-diagonal triangular system forces \(h(p_0, 0) = P(p_0, 0) \equiv 0 \pmod p\), contradiction. For sharpness at \(q_0 = L_0\), choose \(b^{n_0} > L_0\) and set \(P(p, q) = (-1)^q \binom{L_0 - 1}{q}\) for \(0 \le q < L_0\) and \(0\) for \(q \ge L_0\), and symmetrically \(R(p, q) = (-1)^p \binom{L_0 - 1}{p}\) for \(0 \le p < L_0\) and \(0\) for \(p \ge L_0\). Then \(h(p, 0) = v(0, q) = 1 \not\equiv 0 \pmod p\), while \(\sum_{u=0}^{L_0 - 1} (-1)^u \binom{L_0 - 1}{u} \binom{L_0 - 1 - u}{c - 1} = 0\) annihilates all jets of order \(< L_0\) at \((L_0, L_0)\), making \((L_0, L_0)\) a bubble modulo \(p^k\) (verified directly at \((1, 1)\) for \((3, 2)\) and \((2, 2)\) for \((3, 4)\)). \(\blacksquare\)

#### Pontryagin-Dual Observability Quotients, \([b, b]\)-Automaticity, and GD-IFS Dimension

Let \(\mathcal{F}_m = \bigoplus_{\mathbb{N}^2 \times \{P, R\}} (\mathbb{Z}/m\mathbb{Z})\) be the finitely supported dual of \(\mathcal{J}_m\), and let \(\mathcal{O}_{b, m} \subseteq \mathcal{F}_m\) be the minimal \(M_{e, f}^T\)-invariant submodule containing \(P_{0, 0}\) and \(T_0 = R_{0, 0} + B P_{1, 0}\). Define
$$V_{b, m} := \mathrm{Hom}_{\mathbb{Z}/m\mathbb{Z}}(\mathcal{O}_{b, m}, \mathbb{Z}/m\mathbb{Z}).$$
Because \(\mathbb{Z}/m\mathbb{Z}\) is a finite principal Artinian (hence self-injective / Frobenius) ring, Pontryagin duality gives a canonical isomorphism \(V_{b, m} \cong \mathcal{J}_m / \mathcal{O}_{b, m}^\perp\) even when \(\mathcal{O}_{b, m}\) has infinite rank. This contrasts with linear systems realization over general commutative rings (Rouchaleau, Wyman, and Kalman 1972; Sontag 1976; Brewer, Bunce, and Van Vleck 1986) [cite: 210, 525, 683], where observability–controllability duality can fail; over finite Frobenius rings, exact duality is restored (Wood 1999). [cite: 684, 685, 686] When \(p \mid b\), \(V_{b, p^k} \cong A_{b, p^k} / \mathcal{B}_{b, p^k}\), where the bubble subgroup \(\mathcal{B}_{b, p^k}\) is the maximal \(M_{e, f}\)-invariant subgroup of \(\ker \Omega\), computable in 2–4 iterations via integer Hermite Normal Form (HNF) pullback closure of \(\{\Omega_1, \Omega_2\}\) modulo \(p^k\).

Whenever \(\mathrm{rad}(m) \mid b(b - 1)\), the framed root \(s_0 = (P = 1, R = 1, \text{higher jets } 0)\) satisfies \(M_{0, 0}(s_0) = s_0\), so the level-\(n\) edge-sum arrays nest into a single 2D \([b, b]\)-automatic sequence (Salon 1986, 1987 [cite: 164, 647, 687]; Allouche and Shallit 2003, Ch. 14). Whenever \(\mathrm{rad}(m) \mid b\):
1. **Exact rationality of bubble shares:** Choosing a uniform point in \([0, 1]^2\) induces a finite-state Markov chain \((P_{\mathrm{MC}} h)(v) = \frac{1}{b^2}\sum_{e, f} h(M_{e, f} v)\) on the reachable set \(S \subseteq V_{b, m}\); the bubble share \(\mu(b, m)\) equals the absorption probability into \(\{0\}\) and is therefore unconditionally in \(\mathbb{Q}\).
2. **Exact GD-IFS Hausdorff dimension:** Finite differences of \(M_{e, f}^T(P_{0, 0})\) yield \(T_0 = (M_{0, 1}^T - M_{0, 0}^T)(P_{0, 0})\) and \(P_{0, 0} = (M_{1, 1}^T - M_{1, 0}^T - M_{0, 1}^T + M_{0, 0}^T)(P_{0, 0})\), proving \(\mathcal{O}_{b, m} = \sum_{e, f} M_{e, f}^T(\mathcal{O}_{b, m})\). Thus \(M_{e, f}(v) = 0\) for all \((e, f)\) forces \(v = 0\), so the transient multigraph \(S_{\mathrm{trans}} = S \setminus \{0\}\) (with adjacency matrix \(A_{\mathrm{trans}}\) counting parallel edges) has **no sinks**. Because base-\(b\) subcells have disjoint interiors, the graph open set condition holds. By Mauldin and Williams (1988) and Theorem A of Block Gorman and Schulz (2022) for closed \(b\)-automatic subsets of \([0, 1]^2\), whenever \(\{0\}\) is the unique reachable absorbing SCC and \(\log_b \rho(A_{\mathrm{trans}}) > 1\) (so countable 1D grid overlaps have smaller dimension), the non-bubble fractal has exact Hausdorff dimension \(\dim_H = \log_b \rho(A_{\mathrm{trans}})\).
   - For the baseline Conant gasket \((2, 2)\), direct computation gives \(\rho(A_{\mathrm{trans}}(2, 2)) \approx 3.849376920744\) (\(\dim_H \approx 1.944624942924\)). This matches the dominant growth factor of the full-generation facet sequence OEIS A328080 and equals the square of the reciprocal smallest-modulus root of the degree-7 factor \(1 - x - 2x^2 + 2x^3 - 4x^4 + 4x^6 - 4x^7\) in the conjectural OEIS A328078 generating-function denominator. [cite: 151]

#### Theorem 3 (Tower Block-Triangular Spectral Invariance — Proved)

*Fix \(b \ge 2\), a prime \(p \mid b\), and \(k \ge 2\). For each \(2 \le j \le k\), let \(\pi_j : V_{b, p^j} \twoheadrightarrow V_{b, p^{j-1}}\) be the canonical \(M_{e, f}\)-equivariant projection, \(K_j^V := \ker(\pi_j)\) (which is unconditionally an \(\mathbb{F}_p\)-vector space), and \(S_{\mathrm{trans}, j} := S_j \setminus \{0\}\) the reachable transient set from the framed root \(s_0^{(j)}\). Then unconditionally:*
$$\rho\bigl(A_{\mathrm{trans}}(b, p^k)\bigr) \;=\; \max\!\left(\rho\bigl(A_{\mathrm{trans}}(b, p)\bigr),\; \max_{2 \le j \le k} \rho\bigl(A_{\mathrm{trans}}(b, p^j)\big|_{K_j^V \cap S_{\mathrm{trans}, j}}\bigr)\right),$$
*with the convention \(\rho(\emptyset) = 0\).*

**Proof.** Partition \(S_{\mathrm{trans}, j} = G_{\mathrm{top}, j} \sqcup (K_j^V \cap S_{\mathrm{trans}, j})\), where \(G_{\mathrm{top}, j} := \{v \in S_j : \pi_j(v) \neq 0\}\). Because \(\pi_j(S_j) = S_{j-1}\) and \(\pi_j(0) = 0\), the restriction \(\pi_j|_{G_{\mathrm{top}, j}} : G_{\mathrm{top}, j} \twoheadrightarrow S_{\mathrm{trans}, j-1}\) is unconditionally surjective. Moreover, \(K_j^V \cap S_j\) is forward-closed under all \(M_{e, f}\), so \(A_{\mathrm{trans}, j}\) is block upper-triangular with diagonal blocks \(A_{\mathrm{top}, j}\) and \(A_{\mathrm{ker}, j} := A_{\mathrm{trans}, j}|_{K_j^V \cap S_{\mathrm{trans}, j}}\), giving \(\rho(A_{\mathrm{trans}, j}) = \max(\rho(A_{\mathrm{top}, j}), \rho(A_{\mathrm{ker}, j}))\). Letting \((\Pi_j)_{v, u} = \mathbf{1}_{\{\pi_j(v) = u\}}\) be the factor-map matrix, for every \(v \in G_{\mathrm{top}, j}\) and \(u' \in S_{\mathrm{trans}, j-1}\) the preimage fibers partition \(\{0, \dots, b - 1\}^2\), yielding exact multigraph intertwining \(A_{\mathrm{top}, j} \Pi_j = \Pi_j A_{\mathrm{trans}, j-1}\). Inductively \(A_{\mathrm{top}, j}^n \mathbf{1} = \Pi_j (A_{\mathrm{trans}, j-1}^n \mathbf{1})\). By surjectivity of \(\pi_j|_{G_{\mathrm{top}, j}}\), every coordinate of \(A_{\mathrm{trans}, j-1}^n \mathbf{1}\) appears at least once in \(A_{\mathrm{top}, j}^n \mathbf{1}\), so \(\|A_{\mathrm{top}, j}^n\|_\infty = \|A_{\mathrm{trans}, j-1}^n\|_\infty\) for all \(n \ge 1\). Gelfand's spectral radius formula gives \(\rho(A_{\mathrm{top}, j}) = \rho(A_{\mathrm{trans}, j-1})\) unconditionally; induction on \(j = 2, \dots, k\) completes the proof. \(\blacksquare\)

**Dynamical consequences and falsifiable criterion:**
- **Explaining verified spectral invariance:** Sparse eigenvalue computations confirm \(\rho(A_{\mathrm{trans}}(2, 4)) = \rho(A_{\mathrm{trans}}(2, 2)) \approx 3.849376920744\) and \(\rho(A_{\mathrm{trans}}(3, 9)) = \rho(A_{\mathrm{trans}}(3, 3)) \approx 8.3400374506\); Theorem 3 explains both as instances of \(\rho(A_{\mathrm{ker}, 2}) \le \rho(A_{\mathrm{trans}}(b, p))\).
- **Explaining trapping jumps:** In \((2, 8)\) and \((6, 8)\), a closed trapping SCC inside \(K_3^V \cap S_{\mathrm{trans}, 3}\) has constant out-degree \(b^2\), forcing \(\rho(A_{\mathrm{ker}, 3}) = b^2\) and jumping \(\dim_H\) to \(2\).
- **Falsifiable prediction for intermediate dimension jumps:** In the non-trapping regime (\(\mu(b, p^k) = 1\), no closed SCC in any \(K_j^V \cap S_{\mathrm{trans}, j}\)), exact dimension invariance \(\dim_H(b, p^k) = \dim_H(b, p)\) holds if and only if \(\rho(A_{\mathrm{ker}, j}) \le \rho(A_{\mathrm{trans}}(b, p))\) for all \(2 \le j \le k\). Any non-trapping parameter tuple whose kernel fiber contains a transient SCC with \(\rho(A_{\mathrm{trans}}(b, p)) < \rho(A_{\mathrm{ker}, j}) < b^2\) would produce a strict Hausdorff dimension jump while maintaining \(\mu(b, p^k) = 1\).

---

### 3. The Universal \(b \equiv 2 \pmod 4\) Obstruction Tower, \((2, 8)\), and Higher \(2\)-Adic Lifts

#### Arithmetic Selection Rule

For any prime \(p \mid b\) (\(r = v_p(b)\)), the \(s = 1\) leading coefficient satisfies \(v_p(\binom{b}{2} b^{j-1}) = jr - \mathbf{1}_{p = 2}\). The jet \(P(2, 2) = X^2 Y^2 P\) first activates at \(k = 2r + 1\), where its diagonal self-coupling on \(K_{2r+1}^A\) arises from \(B^2(XYP)\) and equals \(B^2 c_1(b, 2, 0, e_0) c_1(b, 2, 0, f_0) \equiv B^2 \binom{b}{2}^2 \pmod p\). This is nonzero modulo \(p\) **if and only if \(p = 2\) and \(r = 1\), i.e., \(b \equiv 2 \pmod 4\)**. Direct computation confirms that the common \(1\)-eigenspace on \(K_{2r+1}^A\) has dimension \(1\) for \((2, 8)\) and \((6, 8)\), and dimension \(0\) for \((3, 27)\), \((5, 125)\), \((4, 32)\), and \((6, 27)\) (as well as on \(K_2^A\) for \((3, 9), (5, 25)\), \(K_4^A\) for \((3, 81)\), and \(K_2^A, K_3^A, K_4^A\) for \((4, 4), (4, 8), (4, 16)\)).

#### Theorem 4 (Universal \(\mathbb{F}_2\)-Obstruction Tower \(\Phi_k\) and Bubble Annihilation — Proved)

*Fix any \(b \equiv 2 \pmod 4\) and any \(k \ge 3\). Equip \(K_k^A \cong \mathbb{F}_2^{N_k}\) with canonical basis \(e_g = 2^{w_g(k) - 1}[g]\) over active generators \(g = (Q, a, c)\) (\(d_g < k\)), and write \(t(\alpha, \gamma) := e^*_{P(\alpha, \gamma)} + e^*_{R(\alpha - 1, \gamma)} \in (K_k^A)^*\). Then:*
1. *(Universal invariant)* *The functional*
   $$\Phi_k \;=\; \sum_{\substack{a \ge 2,\; c \ge 2 \\ \binom{a}{2} + \binom{c}{2} < k}} t(a, c) \;\in\; (K_k^A)^*$$
   *is a common left \(1\)-eigenvector of all \(b^2\) restricted endomorphisms \(M_{e_0, f_0}|_{K_k^A}\).*
2. *(Universal bubble annihilation)* *\(\Phi_k\) vanishes identically on \(B_k := \mathcal{B}_{b, 2^k} \cap K_k^A\). Hence the affine hyperplane \(\{\Phi_k = 1\} \subset K_k^A\) of size \(2^{N_k - 1}\) is a forward-invariant trapping set disjoint from \(\mathcal{B}_{b, 2^k}\).*
3. *(Universal homological splitting dichotomy)* *Let \(H_k := \ker(\Phi_k) \le K_k^A\) and \(Q_k := A_{b, 2^k} / H_k\), fitting into \(0 \to \mathbb{F}_2 \to Q_k \to A_{b, 2^{k-1}} \to 0\) with trivial child action on \(\mathbb{F}_2\). Abstractly, \(Q_k \cong (\bigoplus_{g \neq P(2, 2)} \mathbb{Z}/2^{w_g(k - 1)}\mathbb{Z}) \oplus \mathbb{Z}/2^{k - 2}\mathbb{Z}\). Thus \(Q_3 \cong A_{b, 4} \times \mathbb{F}_2\) splits canonically for all \(b \equiv 2 \pmod 4\), whereas for every \(k \ge 4\), \(Q_k\) is a **non-split** abelian \(2\)-group extension representing the nonzero class in \(\mathrm{Ext}^1_{\mathbb{Z}}(\mathbb{Z}/2^{k-3}\mathbb{Z}, \mathbb{F}_2) \cong \mathbb{F}_2\) along \(P(2, 2)\).*

**Proof.**
1. On \(K_k^A\), \(M_{e_0, f_0}|_{K_k^A}\) is the \(d < k\) principal submatrix of a fixed infinite \(\mathbb{F}_2\)-matrix \(\mathcal{M}_{e_0, f_0}\) whose nonzero entries correspond to tight closure bounds (\(v_2(\mathrm{coeff}_{g', g}) = d_g - d_{g'}\)). For \(a, c \ge 2\), row \(R(a - 1, c)\) vanishes identically, while row \(P(a, c)\) receives tight entries solely from \(B(YR) + B^2(XYP)\), where \(u = a - 1\) is tight if and only if \(a = 2\) (since \(b \equiv 2 \pmod 4\)). Independently of \((e_0, f_0)\), row \(P(a, c)\) maps \((2, 2) \mapsto t(2, 2) + t(2, 3) + t(3, 2) + t(3, 3)\); \((2, c)\) (\(c \ge 3\)) \(\mapsto t(2, c + 1) + t(3, c + 1)\); \((a, 2)\) (\(a \ge 3\)) \(\mapsto t(a + 1, 2) + t(a + 1, 3)\); and \((a, c)\) (\(a, c \ge 3\)) \(\mapsto t(a + 1, c + 1)\). These four disjoint image sets partition \(\mathbb{Z}_{\ge 2}^2\) with every target hit from smaller or equal deficit; truncating to \(d < k\) yields \(\Phi_k \circ M_{e_0, f_0}|_{K_k^A} = \Phi_k\).
2. Let \(\mathrm{obs}_k \subseteq (K_k^A)^*\) be the minimal \(M_{e_0, f_0}^*\)-invariant subspace containing \(\{e^*_{P(0, 0)}, t(1, 0)\}\), so \(B_k = \mathrm{obs}_k^\perp\). Direct evaluation gives \(t(1, 1) = (M_{0, 0}^* + I)(e^*_{P(0, 0)}) \in \mathrm{obs}_k\) and \(u := M_{0, 1}^*(t(1, 1)) + t(1, 0) = e^*_{P(1, 2)} + t(2, 2) \in \mathrm{obs}_k\). Setting \(L := M_{0, 1}^*\), \(W_k = \mathrm{span}\{t(a, c) : a, c \ge 2, d < k\} = \mathbb{F}_2 \Phi_k \oplus W'_k\) and \(U_k = \mathrm{span}\{e^*_{P(1, c)} : c \ge 3, d < k\} \oplus W'_k\) are \(L\)-invariant and nilpotent. Writing \(u = \Psi_k + r_k + t(2, 2)\) with \(\Psi_k = \sum_{c \ge 2, \binom{c}{2} < k} e^*_{P(1, c)}\) and \(r_k \in U_k\), \((L + I)(\Psi_k) = \sum_{c \ge 2, 1 + \binom{c}{2} < k} t(2, c) \in W_k\) has coefficient \(1\) on \(t(2, 2)\) while \((L + I)(r_k + t(2, 2)) \in U_k\). Applying \(L^m\) for \(m \ge \max\{a + c - 3 : t(a, c) \in W_k\}\) annihilates \(U_k\) and projects \((L + I)(\Psi_k)\) onto \(\Phi_k\), proving \(\Phi_k \in \mathrm{obs}_k\).
3. Among \(g \in \mathrm{supp}(\Phi_k)\), the maximum precision is \(w_P(2, 2) = k - 2\). Changing basis via \([\widetilde{g}] = [g] + 2^{(k-2) - w_g(k)}[P(2, 2)]\) for \(g \in \mathrm{supp}(\Phi_k) \setminus \{P(2, 2)\}\) puts \(e_g + e_{P(2, 2)} \in H_k\). Quotienting by \(H_k\) halves the order of every generator except \([P(2, 2)]\), which retains order \(2^{k-2}\); for \(k \ge 4\), \(e_{P(2, 2)}\) is divisible by \(2\) in \(Q_k\), precluding any splitting \(Q_k \to \mathbb{F}_2\). \(\blacksquare\)

At \(k = 3, 4\), \(\Phi_3 = \Phi_4 = t(2, 2)\); at \(k = 5\), \((2, 3)\) and \((3, 2)\) enter; at \(k = 7\), \((3, 3)\) enters; at \(k = 8\), \((2, 4)\) and \((4, 2)\) enter. Uniqueness (\(\dim = 1\)) is verified computationally for \(b = 2\) through \(k = 13\) and for \(b = 6, 10\) through \(k = 5\).

#### Resolution of \(\mu(2, 8) = 17/40\), Positive-Measure Trapping in \((6, 8)\), and Higher \(2\)-Adic Lifts

1. **Exact resolution of \((2, 8)\) and the empirical mod-\(2\) rule (Verified Computation + Proof):**
   On \(V_{2, 8}\), Howell/Smith normal form yields \(\mathcal{O}_{2, 8} \cong (\mathbb{Z}/8\mathbb{Z})^6 \oplus (\mathbb{Z}/4\mathbb{Z})^5 \oplus (\mathbb{Z}/2\mathbb{Z})\), whose unique order-\(2\) factor is generated by \(\Phi = 4(X + 1)Y^2 T_0 \pmod 8\). On \(V_{2, 4}\) (\(3{,}444\) reachable states), \(\{0\}\) is the unique absorbing SCC (\(\mu(2, 4) = 1\)), forcing almost-sure entry into \(K_3^V = \ker(V_{2, 8} \to V_{2, 4})\) (\(4{,}096\) states). Exhaustive Tarjan SCC analysis on \(K_3^V\) proves there are **exactly two** closed SCCs—\(\{0\}\) (size \(1\), \(\Phi = 0\)) and a non-bubble trap (size \(151\), \(\Phi = 4\))—with zero intermediate-probability states. On \(V_{2, 8}\), the pullbacks satisfy four affine \(\mathbb{F}_2\)-cocycle identities factoring through \(V_{2, 4}\):
   $$\begin{aligned}
   M_{0, 0}^T(\Phi) - \Phi &\equiv 4(Y T_0 + Y^2 R), &
   M_{0, 1}^T(\Phi) - \Phi &\equiv 4(X Y T_0 + Y R + Y^2 R), \\
   M_{1, 0}^T(\Phi) - \Phi &\equiv 0, &
   M_{1, 1}^T(\Phi) - \Phi &\equiv 4(X + 1)Y T_0 \pmod 8.
   \end{aligned}$$
   Solving the resulting sparse \(\mathbb{Q}\)-linear absorption system on \(V_{2, 4} \times \mathbb{F}_2\) (at most \(6{,}888\) reachable states; equivalently on \(Q_3(2) = A_{2, 4} \times \mathbb{F}_2\) with \(7{,}006\) reachable states) yields **\(\mu(2, 8) = 17/40\) identically**, with \(\mathbb{E}[(-1)^{\Phi/4}]\) taking only \(13\) distinct rational values with denominators dividing \(20\). Exhaustive backward BFS confirms all \(524{,}288\) states of \(A_{2, 4}\) reach \(0\), so arbitrary starting pictures enter \(K_3^A\) almost surely. Moreover, the \(64\)-state subgroup \(2 V_{2, 4} \le V_{2, 4}\) (\(42\) reachable states) is forward-closed and annihilates all four cocycle increments; on \(2 V_{2, 4}\), \(\Phi\) freezes and reduces to \(4(X^2 Y^2 P + X Y^2 R) \pmod 8\), proving the empirical rule in `co-scientist-brief.md` that cell fate is decided by the parity of \(X^2 Y^2 P\) once all other prefix sums of per-axis order \(\max(a, c) \le 2\) (including \(X Y^2 R\)) are even.

2. **Verified positive-measure trapping in framed \((6, 8)\):**
   Exhaustive BFS confirms all \(54{,}016\) reachable states of framed \(A_{6, 4}\) reach \(0\) (\(\mu(6, 4) = 1\)), and exhaustive backward BFS over all \(32{,}768\) states of \(K_3^A(6)\) confirms \(\mathrm{basin}(B_3(6)) = \ker \Phi_3\) (\(|B_3(6)| = 8\)). On \(Q_3(6) = A_{6, 4} \times \mathbb{F}_2\), depth-6 BFS enumerates all \(108{,}032\) reachable states and hits both \((0, 0)\) and \((0, 1)\) at depth \(3\), proving unconditionally that framed \((6, 8)\) enters \(\{\Phi_3 = 1\}\) with probability \(\ge 1/36^3 = 1/46{,}656\) and has exact rational share \(\mu(6, 8) \in (0, 1)\).

3. **Higher \(2\)-adic lifts at \((2, 16)\) and verified coinvariant collapse:**
   Exhaustive SCC analysis on \(K_4^V = \ker(V_{2, 16} \to V_{2, 8})\) (\(2^{17} = 131{,}072\) states) confirms exactly two closed SCCs—\(\{0\}\) (size \(1\)) and a \(151\)-state trap—separated by \(8(X^2 Y^2 P + X Y^2 R) \pmod{16}\). On \(V_{2, 16}\), the verified order-\(4\) lift factoring modulo \(V_{2, 8}\) is \(\widetilde{\Phi}_4 = 4(X^2 Y^2 P - X Y^2 R) \pmod{16}\), satisfying \(M_{e_0, f_0}^T(\widetilde{\Phi}_4) \equiv (-1)^{e_0 + f_0}\widetilde{\Phi}_4 \pmod{16}\) modulo \(V_{2, 8}\)-terms and realizing the non-split extension \(0 \to \mathbb{F}_2 \to Q_4^V \to V_{2, 8} \to 0\). Direct \(2\)-adic Smith Normal Form computation confirms that the coinvariants of \(\ker(A_{2, 2^k} \to A_{2, 4})\) under \(\{M_{e, f}\}\) collapse to \(\mathbb{Z}/2\mathbb{Z}\) (rather than \(\mathbb{Z}/2^{k-2}\mathbb{Z}\)) for every \(k \in \{3, 4, 5, 6\}\); whether this collapse persists for all \(k \ge 7\) remains open. An auxiliary iterative hitting computation on the \(37\)-bit quotient \((A_{2, 8} \bmod 4,\, A_{2, 16} \setminus A_{2, 8} \bmod 2)\) (\(1{,}204\) even and \(116{,}562\) non-even states) yields \(\approx 0.213878724910\), matching the empirical value in `co-scientist-brief.md` to 7 digits (without claiming exact state-space equivalence to \(Q_4\)).

#### Verified Finite-Level Invariants

| \((b, p^k)\) | \(r\) | \(N_k\) | \(\log_p \lvert A \rvert\) | \(\log_p \lvert V \rvert\) | Reachable in \(A\) | Reachable in \(V\) | Closed SCCs in \(V\) | Bubble share | Transient \(\rho\) / \(\dim_H\) |
| :--- | :---: | :---: | :---: | :---: | :---: | :---: | :--- | :---: | :---: |
| \((2, 2)\) | 1 | 6 | 6 | 6 | 35 | 35 | \((1, \text{bubble})\) | \(1\) (exact) | \(3.84937692\dots\) / \(1.94462494\dots\) |
| \((2, 4)\) | 1 | 13 | 19 | 17 | 3,503 | 3,444 | \((1, \text{bubble})\) | \(1\) (exact) | \(3.84937692\dots\) / \(1.94462494\dots\) |
| \((2, 8)\) | 1 | 15 | 34 | 29 | 743,748 | 739,032 | \((1, \text{bubble})\), \((151, \text{trap})\) | \(17/40\) (exact) | Positive measure \(23/40\) |
| \((2, 16)\) | 1 | 22 | 56 | 46 | — | — | \(K_4^V\): \((1)\), \((151)\) | \(\approx 0.2138787\) (brief) | Positive measure |
| \((2, 32)\) | 1 | 26 | 82 | 65 | — | — | Trapping \(> 0\) | open | Positive measure |
| \((3, 3)\) | 1 | 6 | 6 | 4 | 113 | 65 | \((1, \text{bubble})\) | \(1\) (exact) | \(8.34003745\dots\) / \(1.93067903\dots\) |
| \((3, 9)\) | 1 | 13 | 19 | 14 | 46,943 | 25,909 | \((1, \text{bubble})\) | \(1\) (exact) | \(8.34003745\dots\) / \(1.93067903\dots\) |
| \((3, 27)\) | 1 | 15 | 34 | — | — | — | \((1, \text{bubble})\) in \(K_3^V\) | \(1\) (word \(w_3^3 = 0\)) | — |
| \((5, 5)\) | 1 | 6 | 6 | 4 | — | 625 | \((1, \text{bubble})\) | \(1\) (exact) | \(24.36950163\dots\) / \(1.98412899\dots\) |
| \((4, 32)\) | 2 | 15 | 53 | — | — | — | — | \(1\) (word \(w_4^5 = 0\)) | — |
| \((6, 4)\) | 1 | 13 | 19 | 17 | 54,016 | — | \((1, \text{bubble})\) in \(A\) | \(1\) (exact) | — |
| \((6, 8)\) | 1 | 15 | 34 | 29 | — | — | \(Q_3(6)\): \(108{,}032\) states | \(\in (0, 1)\) (proved) | Positive measure |

*(Verified annihilating words: \(w_3 = (0,0),(1,2),(0,2),(1,0),(0,0)\) satisfies \(w_3^3 = 0\) on \(A_{3, 27}\); \(w_4 = (0,1),(3,1),(0,0)\) satisfies \(w_4^5 = 0\) on \(A_{4, 32}\).) *

---

### 4. Factored \(b\)-Mahler–Cartier Duality, Equal-Characteristic Rings, and \(d \ge 3\) Bifurcations

#### Factored Matrix \(b\)-Mahler Equation and Cartier Section Duality (Proved)

Encoding the framed level-\(n\) grid as \(\mathbf{F}_n(x, y) = (\widehat{P}_n(x, y), \widehat{R}_n(x, y))^T \in \mathbb{Z}[[x, y]]^2\) (agreeing with the \(b^n \times b^n\) grid modulo \((x^{b^n}, y^{b^n})\)), the operators \(X\) and \(Y\) act as multiplication by \(x/(1 - x)\) and \(y/(1 - y)\). Using the polynomial identity \(\sum_{e=0}^{b-1} x^e(B\frac{x^b}{1 - x^b} + e) = \frac{x}{1 - x}\Phi_{b-1}(x)\) (where \(\Phi_k(z) = (1 - z^k)/(1 - z)\)), the recurrence lifts to the factored \(2 \times 2\) rational matrix \(b\)-Mahler equation
$$\mathbf{F}_{n+1}(x, y) = \underbrace{\begin{pmatrix} \Phi_b(y) & \frac{y}{1 - y}\Phi_{b-1}(y) \\ 0 & \Phi_b(y) \end{pmatrix}}_{M_{b, y}(y)} \underbrace{\begin{pmatrix} \Phi_b(x) & 0 \\ \frac{x}{1 - x}\Phi_{b-1}(x) & \Phi_b(x) \end{pmatrix}}_{M_{b, x}(x)} \mathbf{F}_n(x^b, y^b),$$
with \(M_b(0, 0) = I_2\) and \(\det M_b(x, y) = \Phi_b(x)^2 \Phi_b(y)^2\). Hence \(\mathbf{F}(x, y) = \lim_{n \to \infty} \mathbf{F}_n(x, y)\) exists in \(\mathbb{Z}[[x, y]]^2\) as the unique formal solution with \(\mathbf{F}(0, 0) = (1, 1)^T\) to \(\mathbf{F}(x, y) = M_b(x, y) \mathbf{F}(x^b, y^b)\) (a rational—rather than polynomial isolating—Mahler system, explaining why finiteness of the \([b, b]\)-kernel modulo \(p\) requires \(p \mid b(b-1)\); compare Dumas 1993, Becker 1994, Bell, Chyzak, Coons, and Dumas 2018, and Adamczewski and Faverjon 2020). Applying the bivariate radix-\(b\) Cartier section operator \(\Lambda_{e, f}(\sum a_{p, q} x^p y^q) = \sum a_{bp+e, bq+f} x^p y^q\) (Rowland and Yassawi 2015, 2024) yields
$$\Lambda_{e, f}\!\left(\left(\frac{x}{1-x}\right)^a \left(\frac{y}{1-y}\right)^c \mathbf{F}_{n+1}(x, y)\right) = \Lambda_{e, f}\!\left(\left(\frac{x}{1-x}\right)^a \left(\frac{y}{1-y}\right)^c M_b(x, y)\right) \mathbf{F}_n(x, y),$$
whose partial-fraction expansion in \(\mathbb{Z}[\frac{x}{1-x}, \frac{y}{1-y}]\) is algebraically identical to the jet endomorphism \(M_{e, f}\) on \(\mathcal{J}\).

#### Equal-Characteristic Local Ring Discriminator: \(\mathbb{F}_p[t]/(t^k)\) vs. \(\mathbb{Z}/p^k\mathbb{Z}\) (Proved)

Both \(R_{\mathrm{mix}} = \mathbb{Z}/p^k\mathbb{Z}\) and \(R_{\mathrm{eq}} = \mathbb{F}_p[t]/(t^k)\) are finite local Frobenius rings (so exact Pontryagin observability duality holds identically for both), but comparing them separates **nilpotency** from **mixed-characteristic \(p\)-adic carries**:
1. **Undeformed integer recurrence over \(\mathbb{F}_p[t]/(t^k)\):** Because \(\mathbb{Z}\) acts via \(\mathbb{Z} \to \mathbb{F}_p \hookrightarrow R_{\mathrm{eq}}\), \(\mathcal{J}_{R_{\mathrm{eq}}} \cong (\mathcal{J}_{\mathbb{F}_p})^k\) splits completely into \(k\) decoupled copies of \(\mathbb{F}_p\). On a framed page, all \(t^d\) layers (\(d \ge 1\)) vanish identically and no \(k \ge 3\) trap can occur.
2. **Uniformizer deformation of \(p \mid (b - 1)\) (\(B \mapsto t\)):** Replacing \(B = b - 1\) by \(t \in R_{\mathrm{eq}}\) while keeping \(b \equiv 1 \pmod p\) a unit transfers Theorem 2 verbatim (linear precision profile \(k - (a + c)\) and exclusion strip \(0 \le q < k\)), showing that the \(p \mid (b - 1)\) linear-truncation regime is purely a nilpotent-ideal phenomenon.
3. **Uniformizer deformation of \(b = 2\) (\(\Phi_{2, t}(x) = (1 + t) + x\)) over \(\mathbb{F}_2[t]/(t^k)\):** In \(\mathbb{Z}/2^k\mathbb{Z}\), \(b \equiv 2 \pmod 4\) is selected by the valuation pair \((v_2(\Phi_b(1)), v_2(\Phi_b'(1))) = (1, 0)\). Deforming the \(b = 2\) child weights from \((1, 1)\) to \((1 + t, 1)\) over \(\mathbb{F}_2[t]/(t^k)\) reproduces this valuation pair (\(\Phi_{2, t}(1) = t\), \(\Phi_{2, t}'(1) = 1\)) in equal characteristic \(2\). Using Frobenius cancellation \((1 - x)^2 = 1 - x^2\) in characteristic \(2\):
   - At \(j = 1\), \(\frac{x}{1 - x}(1 + t + x)\widehat{F}(x^2) = (x + t\frac{x + x^2}{1 - x^2})\widehat{F}(x^2)\) gives \(c_1^{(t)}(2, 1, 0, f_0) = t\), so \(P(2, 2)\) still activates at \(k = 3\) with precision \(k - 2\).
   - At \(j = 2\), \(\frac{x^2}{(1 - x)^2}(1 + t + x)\widehat{F}(x^2) = (1 + t + x)\frac{x^2}{1 - x^2}\widehat{F}(x^2)\) gives \((Y^2 G)(2q) = (1 + t)(YF)(q)\) and \((Y^2 G)(2q + 1) = (YF)(q)\), so \(c_1^{(t)}(2, 2, 0, f_0) \equiv 1 \pmod t\) **while \(c_2^{(t)}(2, 2, 0, f_0) = 0\) identically**.

   **Falsifiable discrimination:** Under this equal-characteristic deformation, the \(k = 3\) onset of parity trapping (\(\Phi_3 = t(2, 2)\)) **persists**, whereas the entire \(k \ge 5\) higher-order deformation tower \(\Phi_k = \sum_{\binom{a}{2} + \binom{c}{2} < k} t(a, c)\) **collapses to \(\Phi_k = t(2, 2)\) for all \(k \ge 3\)**, demonstrating that the higher-order tower in \(\mathbb{Z}/2^k\mathbb{Z}\) is driven specifically by \(2\)-adic arithmetic carries generating \(c_j(2, j, 0, f_0) = 2^j\).

#### Profinite \(\mathbb{Z}_p\)-Limits and \(d \ge 3\) Cubical Generalization

For \(p \mid b(b - 1)\), \(V_{b, \mathbb{Z}_p} := \varprojlim_k V_{b, p^k}\) is a compact profinite \(\mathbb{Z}_p\)-module with continuous \(\{M_{e, f}\}\)-action. For \(p \mid (b - 1)\), Theorem 2 proves that as \(k \to \infty\) the exclusion strip \(0 \le q < \lceil k / r' \rceil\) covers all finite rows, forbidding \(\mathbb{Z}_p\)-bubbles whenever the top edge is nonzero modulo \(p\).

Extending the factored Mahler architecture to \(d \ge 3\) cubical grids with axes \((x_1, \dots, x_d)\) and cumulative wall-sum fields \(\mathbf{F} = (F_1, \dots, F_d)^T\) bifurcates into two natural models that coincide at \(d = 2\) (where \(d - 1 = 1\) has no prime divisors):
- **Model A (Sequential All-Transverse Crossing):** Pass \(i \in \{1, \dots, d\}\) uses \(M_{b, i}^{(A)}(x_i) = \Phi_b(x_i) I_d + \frac{x_i}{1 - x_i}\Phi_{b-1}(x_i) \sum_{j \neq i} E_{i, j}\).
  - *Proved \((d - 1)\)-divisibility collapse:* Whenever a prime \(p \mid (d - 1)\), on the framed cube \(\mathbf{F}_0 = (1, \dots, 1)^T\), pass \(1\) draws walls of color \(d - 1 \equiv 0 \pmod p\), leaving \(\mathbf{F} \equiv (1, \dots, 1)^T \pmod p\) unchanged across all passes and levels. Thus the entire framed \(d\)-cube is a level-\(0\) bubble (\(\mu = 1\)) for **every** \(b \ge 2\), breaking the coprime no-bubble theorem even when \(p \nmid b(b - 1)\) (smallest explicit example: \(d = 4, b = 2, m = 3\)).
- **Model B (Sequential Cyclic Crossing):** Pass \(i \in \{1, \dots, d\}\) uses \(M_{b, i}^{(B)}(x_i) = \Phi_b(x_i) I_d + \frac{x_i}{1 - x_i}\Phi_{b-1}(x_i) E_{i, i - 1}\) (indices mod \(d\)).
  - *Proved preservation of the \(p\)-adic trichotomy:* On the framed cube, pass \(1\) draws color \(F_d = 1 \not\equiv 0 \pmod p\), eliminating the \((d - 1)\)-divisibility collapse. Cyclic \(Y\)-induction preserves the arbitrary-boundary no-bubble theorem for \(p \nmid b(b - 1)\); \(p \mid (b - 1)\) acts via \(\mathrm{SL}_d(\mathbb{Z}/p^k\mathbb{Z})\) shears for \(k \le r'\) and linear jet truncation for all \(k \ge 1\); and \(p \mid b\) retains quadratic jet truncation for all \(k \ge 1\).

---

### 5. Open Conjectures, Boundaries of Validity, and Falsifiable Tests

To maintain strict separation between proved results and open claims, the following conjectures remain unproved and carry explicit falsification tests:

1. **Non-trapping universality conjecture:** For all \(b \ge 2\), prime \(p \mid b\), and \(k \ge 1\) outside \((p = 2,\, b \equiv 2 \pmod 4,\, k \ge 3)\), \(\{0\}\) is the unique reachable absorbing SCC in \(V_{b, p^k}\) (so \(\mu(b, p^k) = 1\), and \(\mu(b, \mathbb{Z}_p) = 1\)). *Falsification test:* Find a closed nonzero SCC in \(K_j^V \cap S_{\mathrm{trans}, j}\) for any odd \(p \mid b\) or \(4 \mid b\) (e.g., \((3, 81)\), \((4, 64)\), \((5, 125)\)).
2. **Non-trapping spectral invariance conjecture:** Whenever \(\mu(b, p^k) = 1\), \(\rho(A_{\mathrm{ker}, j}) \le \rho(A_{\mathrm{trans}}(b, p))\) for all \(2 \le j \le k\), so by Theorem 3, \(\dim_H(b, p^k) = \dim_H(b, p)\). *Falsification test:* Compute \(\rho(A_{\mathrm{ker}, 3})\) on \(K_3^V \cap S_{\mathrm{trans}, 3}\) for \((3, 27)\) or \((4, 16)\) and test whether it exceeds \(\rho(A_{\mathrm{trans}}(b, p))\).
3. **Universal trapping and asymptotic decay for \(b \equiv 2 \pmod 4\):** For every \(b \equiv 2 \pmod 4\) and \(k \ge 3\), framed pages reach \(\{\Phi_k = 1\}\) with positive probability (so \(\mu(b, 2^k) \in (0, 1)\), proved for \((2, 8)\) and \((6, 8)\)), and the profinite limit satisfies \(\mu(b, \mathbb{Z}_2) = \lim_{k \to \infty} \mu(b, 2^k) = 0\) (motivated by \(\mu(2, 8) = 17/40 = 0.425 \to \mu(2, 16) \approx 0.2138787\), though exact halving \(\mu(2, 2^k) \approx C \cdot 2^{-k}\) is not established). *Falsification test:* Compute exact \(\mu(2, 16)\) on \(Q_4^V\) and \(\mu(10, 8)\) on \(Q_3(10)\).
4. **Higher-dimensional cyclic trapping threshold (Model B):** Whether \(d\)-dimensional Model B with \(b \equiv 2 \pmod 4\) develops an \(\mathbb{F}_2\)-trapping invariant on \(X_1^2 \cdots X_d^2 F_i\) at precision threshold \(k = d + 1\) (e.g., \(d = 3, b = 2, m = 16\)) is an open, directly computable test.

## Evidence and Assessment

## 1. Key Strengths

* **Unifying Algebraic-Dynamical Architecture:** Lifting the nonlocal $(b, m)$ ray-crossing recurrence to the infinite prefix-sum jet space $\mathcal{J}_m$ converts global grid subdivision into coordinate- and level-independent $\mathbb{Z}$-linear endomorphisms $M_{e, f}$ that are algebraically dual to bivariate radix-$b$ Cartier section operators $\Lambda_{e, f}$ on a factored $2 \times 2$ rational matrix $b$-Mahler equation $\mathbf{F}_{n+1}(x, y) = M_{b, y}(y) M_{b, x}(x) \mathbf{F}_n(x^b, y^b)$. Independent symbolic and numerical checks confirm the baseline recurrence (including uniformity on $p = 0$ and $q = 0$ boundaries), the closed-form 1D lift coefficients $c_i(b, j, s, f_0)$, the axis factorization of $M_{e, f}$, the factored Mahler identity $\sum_{e=0}^{b-1} x^e(B\frac{x^b}{1 - x^b} + e) = \frac{x}{1 - x}\Phi_{b-1}(x)$, and the exact agreement of Cartier partial-fraction expansions in $\mathbb{Z}[\frac{x}{1-x}, \frac{y}{1-y}]$ with $M_{e, f}$.
* **Exact Frobenius-Ring Observability Duality and the $p$-Adic Trichotomy:** Exploiting self-injectivity of the finite Frobenius ring $\mathbb{Z}/m\mathbb{Z}$ yields the canonical Pontryagin-dual observability quotient $V_{b, m} \cong \mathcal{J}_m / \mathcal{O}_{b, m}^\perp$, unifying all prime-power regimes under the valuations $r = v_p(b)$ and $r' = v_p(b - 1)$. Independent checks validate:
  * **Theorem 1 ($p \mid b$):** Closure, sufficiency, and quadratic precision asymptotics ($N_k \sim \pi k / r$, $\log_p |A_{b, p^k}| \sim \frac{\pi}{2} k^2 / r$) of $A_{b, p^k}$, as well as coordinate-aligned minimality on all tested prime powers.
  * **Theorem 2 ($p \mid (b - 1)$):** Closure, exact counts ($N'_k = L_0(L_0+1)$, cubic bit-length), $\mathrm{SL}_2(\mathbb{Z}/p^k\mathbb{Z})$ shear reduction for $k \le r'$, the sharp bubble-exclusion strip $0 \le q_0 < \lceil k / r' \rceil$, and the explicit binomial counterexample producing bubbles at $(L_0, L_0)$ with nonzero top and left edges mod $p$.
  * **Automaticity, Rationality, and GD-IFS Dimension:** Exact $[b, b]$-automaticity for $\mathrm{rad}(m) \mid b(b-1)$, unconditional rationality of $\mu(b, m)$ for $\mathrm{rad}(m) \mid b$, the dual no-sink property of $S_{\mathrm{trans}}$, and the GD-IFS Hausdorff dimension formula $\dim_H = \log_b \rho(A_{\mathrm{trans}})$.
  * **Theorem 3 (Tower Block-Triangular Spectral Invariance):** Unconditional $\mathbb{F}_p$-vector-space structure of $K_j^V$, exact multigraph intertwining $A_{\mathrm{top}, j} \Pi_j = \Pi_j A_{\mathrm{trans}, j-1}$, and the resulting spectral-radius identity, independently confirmed on $(2, 4)$ and $(3, 9)$ (and extended by independent checks of Conjecture 2 on $(3, 27)$ and $(4, 16)$).
* **Genuine Structural Novelty — The Universal $b \equiv 2 \pmod 4$ Obstruction Tower and Baseline Anchoring:**
  * The arithmetic selection rule isolating $(p = 2, b \equiv 2 \pmod 4, k \ge 3)$ from the $2$-adic valuation drop of $\binom{b}{2}$, the closed-form universal $\mathbb{F}_2$-invariant tower $\Phi_k$ on $K_k^A$, universal bubble annihilation ($\Phi_k|_{B_k} = 0$), and the homological splitting dichotomy ($Q_3$ split vs. $Q_k$ non-split for $k \ge 4$) in **Theorem 4** are genuinely novel mechanisms that were independently verified across $b \in \{2, 6, 10\}$ and $k \in \{3, \dots, 8\}$ (with uniqueness verified for $b = 2$ through $k = 13$ and $b = 6, 10$ through $k = 5$).
  * Independent first-principles computation confirms the headline baseline resolutions: the exact $(2, 8)$ bubble share $\mu(2, 8) = 17/40$ via the four affine $\mathbb{F}_2$-cocycle identities on $V_{2, 4} \times \mathbb{F}_2$ (and $Q_3(2)$ with $7{,}006$ reachable states); the exact algebraic match between the Conant gasket $(2, 2)$ spectral radius $\rho(A_{\mathrm{trans}}(2, 2)) \approx 3.849376920744$ ($\dim_H \approx 1.944624942924$) and the degree-$7$ factor $1 - x - 2x^2 + 2x^3 - 4x^4 + 4x^6 - 4x^7$ of OEIS A328078/A328080; the $(3, 3)$ and $(5, 5)$ table invariants; the annihilating words $w_3, w_4$ (under left-to-right application); the order-$4$ lift $\widetilde{\Phi}_4$; and the $k \in \{3, 4, 5, 6\}$ coinvariant collapse to $\mathbb{Z}/2\mathbb{Z}$.
  * In $d \ge 3$, Model A's proved $(d - 1)$-divisibility collapse (breaking the coprime no-bubble theorem at e.g. $d = 4, b = 2, m = 3$) exposes a genuine higher-dimensional bifurcation invisible at $d = 2$, and independent 3D Model B computation at $(d, b, m) = (3, 2, 16)$ corroborates Conjecture 4's $k = d + 1$ threshold with a unique coupled $\mathbb{F}_2$-invariant on $K_4^A$.
* **Strong Literature Grounding and Epistemic Discipline:** All cited primary literature (Conant 2019; McIlroy 2023; Rouchaleau–Wyman–Kalman 1972; Sontag 1976; Brewer–Bunce–Van Vleck 1986; Wood 1999; Salon 1986, 1987; Allouche–Shallit 2003; Mauldin–Williams 1988; Block Gorman–Schulz 2022; Dumas 1993; Becker 1994; Bell–Chyzak–Coons–Dumas 2018; Adamczewski–Faverjon 2020; Rowland–Yassawi 2015, 2024) is real and accurately characterized, and the proposal explicitly separates proved results, finite-level calculations, and open conjectures (noting that CRT prime-power events are coupled rather than independent and that Theorem 4 does not by itself prove reachability of $\{\Phi_k = 1\}$).
* **Scope of Independent Computational Verification:** While the core theorems and the computations listed above were independently verified from first principles, several specific large-scale counts reported in Section 3 were *not* independently re-executed: the exhaustive Tarjan SCC enumerations on $K_3^V$ ($4{,}096$ states) and $K_4^V$ ($131{,}072$ states), the full reachable state counts for $V_{2, 8}$ ($739{,}032$) and $A_{2, 8}$ ($743{,}748$), the exhaustive backward BFS over all $524{,}288$ states of $A_{2, 4}$, and the $(6, 8)$ depth-$6$ BFS ($108{,}032$ states) and $K_3^A(6)$ backward BFS (though $|S(A_{6, 4})| = 54{,}016$ was independently confirmed).

---

## 2. Prioritized Issues

### [CRITICAL]

No critical flaws found.

### [MAJOR]

1. **Definitional Contradiction Between Finite-Level $\mathbb{Z}_p$-Bubbles and Asymptotic $p$-Adic Convergence (Sections 4 and 5, Conjectures 1 and 3):**
   Conjecture 1 asserts that $\mu(b, p^k) = 1$ for all $k \ge 1$ implies $\mu(b, \mathbb{Z}_p) = 1$, and Conjecture 3 defines $\mu(b, \mathbb{Z}_2) = \lim_{k \to \infty} \mu(b, 2^k) = 0$. Because the baseline recurrence is defined over $\mathbb{Z}$ and $\mathbb{Z} \hookrightarrow \mathbb{Z}_p$ is injective, any finite-level cell that is a bubble over $\mathbb{Z}_p$ must be a bubble over $\mathbb{Z}$, and hence a bubble modulo every prime $L \nmid b$. By the coprime no-bubble theorem in `co-scientist-brief.md`, no framed page ever produces a finite-level $\mathbb{Z}_p$-bubble cell for any $b \ge 2$ and any prime $p$; the set of finite-level $\mathbb{Z}_p$-bubbles $\bigcup_{n \ge 0} \bigcap_{k \ge 1} E_n(b, p^k)$ is empty (measure $0$). By contrast, the monotone limit $\lim_{k \to \infty} \mu(b, p^k) = \lambda(\bigcap_{k \ge 1} \bigcup_{n \ge 0} E_n(b, p^k))$ measures the set of points whose $V_{b, \mathbb{Z}_p}$-orbit converges $p$-adically to $0$ as $n \to \infty$ (with bubble level $n_k$ allowed to diverge with $k$). Equating these two distinct sets contradicts Section 4's usage of "$\mathbb{Z}_p$-bubbles" (which refers to finite-level cells in rows $0 \le q < \lceil k/r' \rceil$).

2. **Bit-Count Contradiction and Under-Specification in the Auxiliary $(2, 16)$ Quotient (Section 3):**
   To reproduce the baseline benchmark $\mu(2, 16) \approx 0.2138787$, Section 3 cites an iterative hitting computation on a "$37$-bit quotient $(A_{2, 8} \bmod 4,\, A_{2, 16} \setminus A_{2, 8} \bmod 2)$." By Theorem 1's own precision profile, $A_{2, 8} \bmod 4$ has $6 \cdot 2 + 7 \cdot 2 + 2 \cdot 1 = 28$ bits (since $P(2, 2)$ and $R(1, 2)$ have precision $1$ in $A_{2, 8}$) and $A_{2, 16} \setminus A_{2, 8} \bmod 2$ has $7$ bits, totaling **$35$ bits**, not $37$ bits (a $37$-bit space corresponds instead to $A_{2, 16} / 4 A_{2, 16}$). Furthermore, the text neither defines the transition map and closure of this auxiliary quotient under $M_{e, f}$ nor specifies how mod-$16$ bubble/trap absorbing sets are defined when $P(0, 0)$ is tracked only modulo $4$, leaving the claimed 7-digit numerical match unreproducible and ungrounded as an explanation of $\mu(2, 16)$.

3. **Under-Specified Equal-Characteristic $\mathbb{F}_2[t]/(t^k)$ Deformation and Broken Root Nesting (Section 4):**
   Item 3 of the equal-characteristic discriminator (labeled "Proved") deforms $\Phi_2(x) = 1 + x$ to $\Phi_{2, t}(x) = (1 + t) + x$ over $\mathbb{F}_2[t]/(t^k)$ and computes $c_j^{(t)}(2, j, 0, f_0)$ for $(1 + t + x)\widehat{F}(x^2)$, without specifying the deformed 2D recurrence or deformed $2 \times 2$ Mahler matrix. Independent computation demonstrates that substituting $\Phi_2 \mapsto \Phi_{2, t}$ into $M_2(x, y)$ while leaving the off-diagonal entry $\frac{x}{1 - x}$ unchanged fails to activate $P(2, 2)$ at all (only $8$ generators with $a, c \le 1$ activate), falsifying the claimed persistence of $P(2, 2)$ and $\Phi_3 = t(2, 2)$; those claims hold only under a recurrence-level $s = 0$ weight deformation that implicitly modifies the off-diagonal Mahler entry to $\frac{x}{1 - x} + t\frac{x^2}{1 - x^2}$. Moreover, under $\Phi_{2, t}(x) = (1 + t) + x$, $M_{2, t}(0, 0) = (1 + t)^2 I_2 = (1 + t^2) I_2 \neq I_2$ for $k \ge 3$, so $M_{0, 0}(s_0) \neq s_0$, breaking the nesting of level-$n$ framed grids into a single automatic sequence over $\mathbb{F}_2[t]/(t^k)$ for $k \ge 3$.

4. **Severe Computational Scaling Barriers in the Proposed Falsification Tests for Conjectures 1–3 (Section 5):**
   While the core theorems are lightweight to test, exact state-space computations from the proposal's own definitions show steep scaling cliffs for its headline falsification tests:
   * *Conjecture 3 ($\mu(2, 16)$ on $Q_4^V$ and higher $k$):* $Q_4^V$ is a double cover of $V_{2, 8}$ ($739{,}032$ reachable states), requiring exact $\mathbb{Q}$-solution of a non-symmetric sparse linear system of dimension $\sim 7.4 \times 10^5\text{--}1.48 \times 10^6$ (subject to severe fill-in and coefficient swell). At $k = 5$ ($m = 32$), $\log_2 |V_{2, 16}| = 46$ ($\approx 7.0 \times 10^{13}$ ambient states), blocking exact transfer-matrix enumeration beyond $k = 4$. (On $Q_3(10)$, $A_{10, 4}$ has $54{,}016$ reachable states with up to $64$ distinct child maps per state, making exact $\mathbb{Q}$-elimination substantially heavier than at $(2, 8)$.)
   * *Conjectures 1 and 2 ($K_j^V \cap S_{\mathrm{trans}, j}$):* Unrestricted kernels reach $|K_4^V| = 3^{14} = 4.78 \times 10^6$ states ($4.30 \times 10^7$ edges) for $(3, 81)$ and $|K_3^V| = 5^{11} = 4.88 \times 10^7$ states ($1.22 \times 10^9$ edges) for $(5, 125)$. More critically, determining reachability in $S_{\mathrm{trans}, j}$ requires navigating ambient state spaces of size $3^{26} \approx 2.5 \times 10^{12}$ for $(3, 27)$, $3^{40} \approx 1.2 \times 10^{19}$ for $(3, 81)$, and $5^{23} \approx 1.2 \times 10^{16}$ for $(5, 125)$, rendering decisive reachability verification prohibitive if an unrestricted kernel search yields a candidate component.

5. **Non-Falsifiability of the Asymptotic Decay Claim in Conjecture 3 (Section 5):**
   Conjecture 3 asserts both $\mu(b, 2^k) \in (0, 1)$ for all $b \equiv 2 \pmod 4, k \ge 3$ and $\lim_{k \to \infty} \mu(b, 2^k) = 0$ (explicitly without any quantitative decay rate or bound), motivated solely by a single observed step $k = 3 \to 4$ at $b = 2$ ($0.425 \to \approx 0.2139$). Its stated falsification test ("Compute exact $\mu(2, 16)$ on $Q_4^V$ and $\mu(10, 8)$ on $Q_3(10)$") tests finite-$k$ trapping at $(10, 8)$ and refines an already estimated value at $k = 4$, but cannot falsify an unquantified $k \to \infty$ limit at any finite $k$.

### [MINOR]

1. **False Nilpotency Statement and Omitted $a = 1$ Derivation in the Proof of Theorem 4(2) (Section 3):**
   The proof states that "$W_k = \mathrm{span}\{t(a, c) : a, c \ge 2, d < k\} = \mathbb{F}_2 \Phi_k \oplus W'_k$ and $U_k = \mathrm{span}\{e^*_{P(1, c)} : c \ge 3, d < k\} \oplus W'_k$ are $L$-invariant and nilpotent." This is false for $W_k$: by Theorem 4(1), $\Phi_k \in W_k$ is a nonzero $1$-eigenvector of $L = M_{0, 1}^*$, so $W_k$ is not $L$-nilpotent (only $W'_k$ and $U_k$ are). Additionally, $W'_k$ is never explicitly defined, and the evaluation of $(L + I)(\Psi_k)$ uses the action of $L$ on $e^*_{P(1, c)}$ ($c \ge 2$) without deriving the $a = 1$ row action in Part 1.

2. **Omitted $M_{e, f}$-Closure Hypothesis in the Minimality Clauses of Theorems 1 and 2 (Section 2):**
   Both theorem statements assert minimality among "coordinate-aligned quotients of the free jet group $\mathcal{J}$ determining $P \pmod{p^k}$ at all descendants" without explicitly requiring $M_{e, f}$-closure in the minimality clause. Both proofs, however, deduce precision lower bounds from single-step pullback coefficients on higher child jets $P'(a, c)$ and $R'(a, c)$, which rigorously establishes minimality only among *closed* ($M_{e, f}$-invariant) coordinate-aligned quotients (avoiding the question of multi-step path cancellation in arbitrary non-closed quotients).

3. **Unqualified "2–4 Iterations" Convergence Claim for HNF Pullback Closure (Section 2):**
   Section 2 states without qualification on $k$ that $\mathcal{B}_{b, p^k}$ is "computable in 2–4 iterations" via HNF pullback closure. Independent computation refutes this bound at $(b, p^k) = (2, 128)$ ($k = 7$), which requires **5 iterations**; structurally, the maximum active jet order scales as $\Theta(\sqrt{k/r})$ while each pullback increases jet order by at most $(1, 1)$, so the required iteration count grows unboundedly with $k$.

4. **Internal Overstatement Regarding Necessity of $p \mid b(b - 1)$ for Framed-Root Automaticity (Section 4):**
   Section 4 states that rationality of $M_b(x, y)$ explains "why finiteness of the $[b, b]$-kernel modulo $p$ requires $p \mid b(b - 1)$." This contradicts Section 1's own explicit caveat that infinite rank of the general observability module does not by itself imply that the specific framed-root sequence fails to be $[b, b]$-automatic.

5. **Model B ($d \ge 3$) Trichotomy Preservation Labeled "Proved" Without Proof or Complete Hypotheses (Section 4):**
   Section 4 labels Model B's preservation of the full $p$-adic trichotomy as "Proved," yet supplies no proof, omits the exact boundary-face condition required for the arbitrary-boundary no-bubble theorem when $p \nmid b(b - 1)$, and omits the $d$-dimensional quadratic deficit profile for $p \mid b$.

6. **Category and Coordinate-Dependence Imprecisions in Theorem 4(3) (Section 3):**
   Claiming that $Q_3 \cong A_{b, 4} \times \mathbb{F}_2$ "splits canonically" holds only in the category of abelian groups (relative to the coordinate basis of $A_{b, 8}$), not as an $\{M_{e, f}\}$-module, where the child maps couple $A_{b, 4}$ nontrivially into $\mathbb{F}_2$ via affine cocycles. Likewise, describing the non-split extension class of $Q_k$ ($k \ge 4$) as lying in $\mathrm{Ext}^1_{\mathbb{Z}}(\mathbb{Z}/2^{k-3}\mathbb{Z}, \mathbb{F}_2)$ "along $P(2, 2)$" is basis-dependent; prior to the chosen unimodular basis change, $R(1, 2)$ and all other active generators in $\mathrm{supp}(\Phi_k)$ carry nonzero components of the extension class symmetrically.

7. **Unnoted Coboundary Shift Between $\Phi_3$ and $\Phi$, and Silent Reinterpretation of the Brief's Empirical Mod-$2$ Rule (Section 3):**
   Theorem 4(3) defines $Q_3(2)$ via $\Phi_3 = t(2, 2) = 4(X^2 Y^2 P + X Y^2 R) \pmod 8$, whereas the $(2, 8)$ affine cocycle equations use $\Phi = 4(X + 1)Y^2 T_0 = 4(X^2 Y^2 P + X Y^2 R + Y^2 R + X Y^2 P) \pmod 8$. Because $4(Y^2 R + X Y^2 P)$ is nonzero on general states of $V_{2, 4}$ (vanishing only on $K_3^A$ and $2 V_{2, 4}$), $\Phi_3$ does not satisfy the four listed cocycle identities, leaving an unnoted $A_{2, 4}$-coboundary shift between Theorem 4(3) and the $(2, 8)$ solve. In addition, `co-scientist-brief.md` states that cell fate is decided by the parity of $X^2 Y^2 P$ once all other prefix sums of "order at most $2$" are even; because $X Y^2 R$ has total order $3$ and is absent from $V_{2, 4}$, membership in $2 V_{2, 4}$ does not force $X Y^2 R$ to be even, and the proposal silently replaces "order at most $2$" with "per-axis order $\max(a, c) \le 2$ (including $X Y^2 R$)" while presenting it as a proof rather than a refinement of the brief's rule.

8. **Unspecified Composition Convention for Annihilating Words $w_3$ and $w_4$ (Section 3, Table Footnote):**
   The table footnote states that $w_3 = (0,0),(1,2),(0,2),(1,0),(0,0)$ satisfies $w_3^3 = 0$ on $A_{3, 27}$ and $w_4 = (0,1),(3,1),(0,0)$ satisfies $w_4^5 = 0$ on $A_{4, 32}$ without specifying composition order. Direct verification shows that both identities hold **only** under left-to-right application ($M_{e_\ell, f_\ell} \cdots M_{e_1, f_1}$) and fail ($w_3^3 \neq 0$, $w_4^5 \neq 0$) under standard right-to-left operator composition ($M_{e_1, f_1} \cdots M_{e_\ell, f_\ell}$).

9. **Localized Edge-Case and Indexing Imprecisions in Conjectures 1–4 (Section 5):**
   * *Conjecture 1 test:* Restricts the search to $K_j^V \cap S_{\mathrm{trans}, j}$, omitting the base level $j = 1$ (where a counterexample would lie in $S_{\mathrm{trans}, 1} \subseteq V_{b, p}$).
   * *Conjecture 2 test:* Specifies computing $\rho(A_{\mathrm{ker}, 3})$ on $K_3^V \cap S_{\mathrm{trans}, 3}$ for $(4, 16)$, even though $16 = 2^4$ has top kernel $K_4^V$ (whereas $K_3^V$ is the kernel of $(4, 8)$).
   * *Conjecture 3 ($Q_4^V$ equivalence):* Treats absorption on $Q_4^V$ as equal to exact $\mu(2, 16)$ on $V_{2, 16}$ without explicitly noting that this equivalence depends on the unverified claim in Section 3 that $H_4^V = \ker(\Phi_4) \subset K_4^V$ contains no secondary closed nonzero SCC.
   * *Conjecture 4:* Describes the $d$-dimensional trapping invariant as being "on $X_1^2 \cdots X_d^2 F_i$" without noting that it is a coupled linear combination across all $d$ fields (e.g., $F_2(2, 2, 2) + F_0(1, 2, 2) + F_1(1, 1, 2)$ at $d = 3$), and does not distinguish existence of the invariant on $K_{d+1}^A$ from reachability of $\{\Phi_{d+1} = 1\}$ from the framed root.

## Individual Reviews

### Reason for Winning

The reference proposal was considered stronger than the competing ideas primarily because it pairs a shared, verified jet-space and $\mathbb{F}_2$-obstruction core with several deeper, proved structural theorems and broader cross-disciplinary bridges, while avoiding the fatal analytical and computational overclaims that undermined rival proposals:

1. **Unconditional Tower Block-Triangular Spectral Invariance (Theorem 3) and GD-IFS Hausdorff Dimension:**
   - Unlike competing ideas that treated spectral invariance across prime-power lifts as an empirical coincidence or open conjecture, the reference proposal proves unconditionally that $\rho(A_{\mathrm{trans}}(b, p^k))$ is governed by the base and kernel fibers via exact multigraph intertwining.
   - Combined with the Pontryagin-dual no-sink property of $S_{\mathrm{trans}}$, this yields exact GD-IFS Hausdorff dimensions ($\dim_H = \log_b \rho(A_{\mathrm{trans}})$), reproduces the $(2, 2)$ Conant gasket growth factor matching OEIS A328078/A328080 to 12 digits, and rigorously explains why $\dim_H(2, 4) = \dim_H(2, 2)$ and $\dim_H(3, 9) = \dim_H(3, 3)$ while $(2, 8)$ and $(6, 8)$ jump to $2$.

2. **Factored $b$-Mahler–Cartier Duality:**
   - The proposal derives a factored $2 \times 2$ rational matrix $b$-Mahler equation and bivariate Cartier section duality, explaining algebraically why $p \mid b(b-1)$ is the exact threshold for finite-rank observability. Competing proposals either omitted this bridge, stayed within narrower 2D $p$-group/shear frameworks, or invoked external machinery (such as Dwork crystals) without using its theorems.

3. **Sharp Structural Law in the $p \mid (b - 1)$ Regime (Theorem 2(2)):**
   - Rather than dropping the degenerate coprime branch after constructing $A'_{b, p^k}$ or omitting the boundary hypothesis $h(p, 0) \not\equiv 0 \pmod p$, the reference proposal proves the sharp bubble-exclusion strip $0 \le q_0 < \lceil k/r' \rceil$ and constructs explicit binomial bubbles at $q_0 = L_0$.

4. **Higher-Dimensional ($d \ge 3$) Bifurcation (Model A vs. Model B):**
   - The proposal gives explicit Mahler matrices for two $d \ge 3$ cubical generalizations and exposes a genuine structural crack invisible in 2D: Model A's proved $(d - 1)$-divisibility collapse, where any prime $p \mid (d - 1)$ turns the entire framed $d$-cube into a level-0 bubble ($\mu = 1$) for all $b \ge 2$ (breaking the coprime no-bubble theorem at $d = 4, b = 2, m = 3$), contrasted with Model B's preservation of the $p$-adic trichotomy. Rival proposals either left 3D operators under-specified, misframed cochain pairings, or proposed infeasible $2^{189}$-state enumerations.

5. **Exact Arithmetic Selection and Epistemic Discipline:**
   - The proposal correctly isolates $p = 2, b \equiv 2 \pmod 4, k \ge 3$ as the exact selection rule for the universal $\mathbb{F}_2$-obstruction tower $\Phi_k$ and non-split extensions $Q_k$ ($k \ge 4$), whereas a competing idea falsely conjectured trapping for all even $b$ (refuted at $b = 4$).
   - It reports the 2-adic SNF coinvariant collapse for $k \in \{3, 4, 5, 6\}$ while honestly leaving $k \ge 7$ open, avoiding the invalid analytical impossibility proofs, refuted global spectral-gap claims, and internal automaticity contradictions that damaged competing proposals.

## How this idea was made

**Derived from:**

- Apply p-adic jet trichotomy and coordinate-aligned quotients to study Conant gaskets (`authentic-citron-bobcat`): `cosci/run-1/high-potential/apply-p-adic-jet-trichotomy-and-coordinate-aligned-quotients-d4aa82f7.md`
- Local Jet-Space Architecture and p-Adic Valuation Trichotomy Govern Ray-Crossing Dynamics (`noble-hyacinth-rabbit`): `cosci/run-1/high-potential/local-jet-space-architecture-and-p-adic-valuation-trichotomy-1d09c70a.md`

## References
<!-- citation_style: ieee -->

[151] [**A328078 - OEIS**](https://oeis.org/A328078), *oeis.org*.

[164] E. Charlier, T. Karki, and M. Rigo, [**Multidimensional Generalized Automatic Sequences and Shape-symmetric   Morphic Words**](https://arxiv.org/abs/0907.0615), *arxiv.org*, 2009.

[210] D. Alpay, D. Levanony, and A. Pinhas, [**Linear State space theory in the white noise space setting**](https://arxiv.org/abs/0911.2574), *arxiv.org*, 2009.

[525] [**Algebraic Structure of Linear Dynamical Systems. III. Realization Theory Over a Commutative Ring - PubMed**](https://pubmed.ncbi.nlm.nih.gov/16592029/), *nih.gov*.

[647] F. Durand and J. Leroy, [**Decidability of the isomorphism and the factorization between minimal substitution subshifts**](https://arxiv.org/abs/1806.04891), *arxiv.org*, 2018.

[683] [**LINEAR SYSTEMS OVER COMMUTATIVE RINGS: A SURVEY. - Research With Rutgers**](https://www.researchwithrutgers.org/en/publications/linear-systems-over-commutative-rings-a-survey), *researchwithrutgers.org*.

[684] M. Greferath, T. Honold, C. M. Fadden, J. A. Wood, and J. Zumbrägel, [**MacWilliams' Extension Theorem for Bi-Invariant Weights over Finite   Principal Ideal Rings**](https://arxiv.org/abs/1309.3292), *arxiv.org*, 2013.

[685] X.-D. Hou, [**Lattice of Ideals of the Polynomial Ring over a Commutative Chain Ring**](https://arxiv.org/abs/1308.0727), *arxiv.org*, 2013.

[686] T. Westerbäck, [**Parity check systems of nonlinear codes over finite commutative   Frobenius rings**](https://arxiv.org/abs/1604.06996), *arxiv.org*, 2016.

[687] É. Charlier, S. Puzynina, and É. Vandomme, [**Recurrence along directions in multidimensional words**](https://arxiv.org/abs/1907.00192), *arxiv.org*, 2019.

