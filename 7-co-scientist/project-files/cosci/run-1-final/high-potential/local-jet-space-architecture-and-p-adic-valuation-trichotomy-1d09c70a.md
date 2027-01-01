# Local Jet-Space Architecture and p-Adic Valuation Trichotomy Govern Ray-Crossing Dynamics

**Goal:** Abstract & Intersectional Structure of the Conant Gasket
**Status:** HIGH POTENTIAL
**Review score:** 4.0 / 5
**Tournament record:** 18 won, 4 lost, 5 drawn of 27
**Generated on:** December 31, 2026

---

> ### Agent Insights
>
> The proposed framework offers a rigorous algebraic lift and clear p-adic regime classifications, supported by extensive verification across multiple parameters. However, several technical gaps remain. Specifically, a claimed surjectivity property fails for higher exponents, leaving certain invariant descents algebraically incomplete. Furthermore, exact rational computations face severe computational bottlenecks due to rapid state-space expansion, and broader infinite-family claims rely on numerical evidence without uniform analytical proofs. Resolving these discrepancies will require refined algebraic bounds and alternative computational strategies for high-precision moduli.

## Abstract

The proposed framework localizes the global $(b, m)$ ray-crossing operator by lifting cell states to an infinite jet space of iterated strict prefix sums, where child subdivisions act as level-independent linear endomorphisms equivalent to bivariate radix-$b$ Cartier sections on a factored $2 \times 2$ matrix $b$-Mahler system. Decomposing the modulus into prime powers $p^k \parallel m$ via the Chinese Remainder Theorem yields a three-way $p$-adic trichotomy: non-degenerate coprime primes ($p \nmid b(b-1)$) retain infinite observability and forbid framed bubbles; degenerate coprime primes ($p \mid b-1$) produce a linearly truncated finite quotient $A'_{b,p^k}$, an $\mathrm{SL}_2$ shear cocycle, and a sharp row-wise bubble-exclusion strip; and divisible primes ($p \mid b$) yield a quadratically truncated coordinate quotient $A_{b,p^k}$ alongside a Pontryagin-dual minimal observability quotient $V_{b,p^k}$, proving that prime-power bubble shares are exact rational Markov absorption probabilities while non-bubble complements form graph-directed fractals with spectral Hausdorff dimensions. Within the divisible regime, an arithmetic selection rule isolates $b \equiv 2 \pmod 4$ ($k \ge 3$) as the unique parameter family generating a universal hierarchy of deformed $\mathbb{F}_2$-invariants $\Phi_k$ and non-split group extensions that form forward-invariant traps disjoint from bubbles—completely explaining $\mu(2,8) = 17/40$, reducing $\mu(2,16)$ to a tractable two-stage halving cascade, and motivating conjectures that trapping is absent for odd primes and $4 \mid b$. Extending this factored Mahler formalism to profinite $\mathbb{Z}_p$-limits and $d \ge 3$ cubical grids further reveals a dimensional bifurcation between an all-crossings rule, which collapses completely into bubbles whenever $m \mid (d-1)$, and a cyclic crossing rule that preserves coprime bubble-freeness across all dimensions.

## Attributes

| Attribute | Value |
|---|---|
| Mathematical Framework | p-adic Dynamics |
| Evidence Strength | 4 |
| Correctness | 4 |
| Novelty | 4 |
| Feasibility | 3 |

## Core Hypothesis and Innovations

### Overview: The Local Jet-Space Architecture and \(p\)-Adic Valuation Trichotomy

Although the \((b, m)\) ray-crossing operator in `co-scientist-brief.md` is defined globally via nonlocal horizontal and vertical prefix sums \((X, Y)\), its dynamics become completely local once each cell's state is lifted to the infinite jet vector of all iterated strict prefix sums \(X^a Y^c P\) and \(X^a Y^c R\) (\(a, c \ge 0\)). On this jet space, passing from a parent cell to child \((e_0, f_0) \in \{0, \dots, b-1\}^2\) acts via \(b^2\) coordinate- and level-independent integer linear endomorphisms \(M_{e_0, f_0}\), which are algebraically identical to applying multivariate radix-\(b\) Cartier section operators to a factored \(2 \times 2\) matrix \(b\)-Mahler equation. Decomposing \(\mathbb{Z}/m\mathbb{Z}\) by the Chinese Remainder Theorem into prime-power factors \(p^k \parallel m\) partitions the parameter space into three sharp \(p\)-adic regimes—non-degenerate coprime (\(p \nmid b(b-1)\)), degenerate coprime (\(p \mid (b-1)\)), and divisible (\(p \mid b\))—explaining why coprime primes forbid bubbles, why prime-power shares such as \(\mu(2, 8) = 17/40\) are exact rationals governed by a universal parity-freezing \(\mathbb{F}_2\)-obstruction tower exclusive to \(b \equiv 2 \pmod 4\), and why higher-dimensional cubical generalizations exhibit a \((d-1)\)-divisibility collapse absent in 2D.

```mermaid
flowchart TD
    A["Global (b, m) ray-crossing operator"] --> B["Lift to prefix-sum jet space J"]
    B --> C["CRT split to prime-power moduli p^k"]
    B --> L["d >= 3 cubical Mahler lift"]
    L --> M["Model A vs Model B (d-1)-divisibility bifurcation"]
    C --> D["p divides neither b nor b-1"]
    D --> E["Infinite observability; no framed bubbles"]
    C --> F["p divides b-1"]
    F --> G["Linear truncation; SL(2) shear and exclusion strip"]
    C --> H["p divides b"]
    H --> I["Quadratic truncation A(b, p^k) and dual quotient V(b, p^k)"]
    I --> J["b not 2 mod 4: no parity trap; GD-IFS dimension"]
    I --> K["b = 2 mod 4, k >= 3: invariant Phi_k trap; rational share in (0, 1)"]
```

Two distinct algebraic quotients organize the divisible regime \(p \mid b\) and must be kept strictly separated:
- The **coordinate-aligned quotient** \(A_{b, p^k}\), obtained by truncating individual jet coordinates according to an explicit quadratic \(p\)-adic precision profile. Its single-step kernels \(K_k(A) := \ker(A_{b, 2^k} \to A_{b, 2^{k-1}}) \cong \mathbb{F}_2^{N_k}\) support universal closed-form proofs of an infinite hierarchy of deformed \(\mathbb{F}_2\)-invariants \(\Phi_k\) and non-split group extensions \(Q_k(A)\) for all \(b \equiv 2 \pmod 4\) and \(k \ge 3\).
- The **minimal observability quotient** \(V_{b, p^k} \cong A_{b, p^k} / \mathcal{B}_{b, p^k}\), obtained by Pontryagin duality as the dual of the minimal \(M_{e,f}^T\)-invariant submodule containing the drawn-line forms. On \(V_{b, p^k}\), \(0\) is the unique bubble state, yielding compact transition graphs whose spectral radii give exact Hausdorff dimensions for the non-bubble fractal and whose single-step kernels \(K_k(V) := \ker(V_{b, 2^k} \to V_{b, 2^{k-1}})\) expose the trapping strongly connected components behind \(\mu(2, 8) = 17/40\) and \(\mu(6, 8) \in (0, 1)\).

---

### Exact Local Jet Quotients, Dual Observability, and Fractal Dimension

#### Closed-Form Subdivision Coefficients and Universal Jet Quotients

In `co-scientist-brief.md`, with \(B = b - 1\) and child indices \(0 \le e, f < b\), the level transition at child \((bp + e, bq + f)\) is \(R' = T_e = R + B(XP) + eP\) and \(P' = P + B(YT_e) + fT_e\). Expanding in the binomial basis \(\binom{e}{s_x}\binom{f}{s_y}\) (\(s_x, s_y \in \{0, 1\}\)) gives
\[
R' = \binom{e}{0}\binom{f}{0}(R + B XP) + \binom{e}{1}\binom{f}{0} P,
\]
\[
P' = \binom{e}{0}\binom{f}{0}(P + B YR + B^2 XYP) + \binom{e}{1}\binom{f}{0}(B YP) + \binom{e}{0}\binom{f}{1}(R + B XP) + \binom{e}{1}\binom{f}{1} P.
\]
Both the baseline recurrence and the one-dimensional lift lemma hold unchanged along the top and left boundaries (\(p = 0\) or \(q = 0\)), where strict prefix sums vanish. Because \(X\) and \(Y\) act along independent axes and commute, applying the 1D lift lemma along each axis expresses every child jet \(P'(a, c) := X^a Y^c P'\) and \(R'(a, c) := X^a Y^c R'\) at \((bp + e_0, bq + f_0)\) as an exact \(\mathbb{Z}\)-linear combination of parent jets \(P(u, v)\) and \(R(u, v)\) (\(0 \le u \le a + 1\), \(0 \le v \le c + 1\)) with axis-factorized coefficients \(c_u(b, a, s_x, e_0)\, c_v(b, c, s_y, f_0)\).

Applying the hockey-stick identity to the block contribution \(g_s(d) = \sum_{f=0}^{b-1} \binom{f}{s} \binom{bd + f_0 - f - 1}{j - 1}\) and expanding in the Newton basis \(\binom{d-1}{i-1}\) via forward differences yields exact closed forms for all \(j \ge 0\), \(0 \le i \le j\), and \(0 \le f_0 < b\) (with convention \(c_{-1} := 0\)):
\[
c_i(b, j, 0, f_0) = \sum_{t=0}^{i} (-1)^{i - t} \binom{i}{t} \binom{bt + f_0}{j}, \qquad
c_i(b, j, 1, f_0) = c_i(b, j + 1, 0, f_0) - b\, c_{i - 1}(b, j, 0, f_0).
\]
In particular, \(c_0(b, j, s, f_0) = \binom{f_0}{j + s}\); the leading coefficients are \(c_j(b, j, 0, f_0) = b^j\) (\(j \ge 0\)) and \(c_j(b, j, 1, f_0) = \binom{b}{2} b^{j-1}\) (\(j \ge 1\), with \(c_0(b, 0, 1, f_0) = f_0\)); and the sub-leading \(s = 0\) coefficient is
\[
c_{j-1}(b, j, 0, f_0) = b^{j-1} f_0 + \binom{b}{2} b^{j-2}(j - 1) \qquad (j \ge 2), \qquad c_0(b, 1, 0, f_0) = f_0.
\]
*(Provenance: analytically derived from the lift lemma in `co-scientist-brief.md` and independently verified against direct iterated prefix sums for \(b \in \{2, \dots, 6\}\), \(s \in \{0, 1\}\), \(0 \le j \le 5\), and all \(0 \le f_0 < b\).)*

Let \(\mathcal{J}\) be the free abelian group on formal jet symbols \(\{P(a, c), R(a, c)\}_{a, c \ge 0}\), with coordinate- and level-independent child endomorphisms \(M_{e_0, f_0}: \mathcal{J} \to \mathcal{J}\). Passing to a prime-power modulus \(p^k\), the \(p\)-adic valuations of \(b\) and \(B = b - 1\) produce two exact finite-state coordinate-aligned quotients.

**Theorem 1 (Coordinate-aligned jet quotient for \(p \mid b\); proved universally).** *Fix integers \(b \ge 2\), a prime \(p \mid b\) with \(r = v_p(b) \ge 1\), and \(k \ge 1\). Define deficits \(d_P(a, c) = \binom{a}{2} + \binom{c}{2}\) and \(d_R(a, c) = \binom{a+1}{2} + \binom{c}{2}\), and precision profile \(w_Q(a, c) = \max(0, k - r\, d_Q(a, c))\) for \(Q \in \{P, R\}\). Then the finite abelian \(p\)-group*
\[
A_{b, p^k} = \bigoplus_{a, c \ge 0} \left(\mathbb{Z}/p^{w_P(a, c)}\mathbb{Z} \;\oplus\; \mathbb{Z}/p^{w_R(a, c)}\mathbb{Z}\right)
\]
*is closed under all \(b^2\) child maps \(M_{e_0, f_0}\), which determine \((P, R) \pmod{p^k}\) at all descendants. Moreover, \(A_{b, p^k}\) is the minimal coordinate-aligned quotient of \(\mathcal{J}\) determining \(P \pmod{p^k}\) at all descendants.*

*Proof sketch.* Notice \(d_P(a + 1, c) = d_R(a, c)\). Closure requires \(v_p(C_{\mathrm{term}}) \ge r(d_Q(\alpha, \gamma) - d_{Q'}(a, c))\) for every term mapping parent jet \(Q(\alpha, \gamma)\) to \(Q'(a, c)\). For all \(0 \le i \le j\), \(\binom{i+1}{2} - \binom{j}{2}\) equals \(j\) when \(i = j\) and is \(\le 0\) when \(i \le j - 1\); since \(v_p(c_j(b, j, 0, f_0)) = v_p(b^j) = rj\) and \(v_p(c_i) \ge 0\) for \(i < j\), it follows universally that \(v_p(c_i(b, j, 0, f_0)) \ge r(\binom{i+1}{2} - \binom{j}{2})\) without estimating non-leading coefficients. Checking all \(10\) terms in \(R'(a, c)\) and \(P'(a, c)\) confirms closure. Coordinate-aligned minimality follows by tracing unique-source terms: \(fB(XP)\) at \(f_0 = 1\) steps \(\tilde{w}_P(a, 0) \mapsto \tilde{w}_P(a + 1, 0) - ra\); symmetrically \(eB(YP)\) at \(e_0 = 1\) steps \(\tilde{w}_P(0, c)\); \(B^2(XYP)\) steps \(\tilde{w}_P(a, c) \mapsto \tilde{w}_P(a+1, c+1) - r(a+c)\) for all \(a, c \ge 0\); and \(fR\) (\(c = 0\)) together with \(B(YR)\) (\(c \ge 1\)) forces \(\tilde{w}_R(a, c) \ge k - r d_R(a, c)\). \(\blacksquare\)

**Theorem 2 (Coordinate-aligned jet quotient for \(p \mid (b - 1)\); proved universally).** *Fix \(b \ge 2\), a prime \(p \mid (b - 1)\) with \(r' = v_p(b - 1) \ge 1\), and \(k \ge 1\). With the linear precision profile \(w'_P(a, c) = w'_R(a, c) = \max(0, k - r'(a + c))\), the finite abelian \(p\)-group \(A'_{b, p^k} = \bigoplus_{a, c \ge 0} (\mathbb{Z}/p^{w'_P(a, c)}\mathbb{Z} \oplus \mathbb{Z}/p^{w'_R(a, c)}\mathbb{Z})\) is closed under all \(b^2\) child maps and is the minimal coordinate-aligned quotient determining \(P \pmod{p^k}\) at all descendants.*

*Proof sketch.* Every term shifting jet order by \((\delta_x, \delta_y) \in \{0, 1\}^2\) carries \(B^{\delta_x + \delta_y}\) of valuation \(r'(\delta_x + \delta_y)\), while \((u + \delta_x + v + \delta_y) - (a + c) \le \delta_x + \delta_y\) for \(u \le a, v \le c\), proving closure. Minimality follows by induction on \(a + c\) using only \(s = 0\) and \(j = 0\) unique-source terms where \(b\) is a \(p\)-adic unit, avoiding \(\binom{b}{2}\) valuation anomalies at \(p = 2, b \equiv 1 \pmod 4\). \(\blacksquare\)

*(Provenance: both theorems are proved analytically and confirmed by exact BFS closure of integer subdivision matrices across \(11\) tuples for \(p \mid b\) and \(6\) tuples for \(p \mid (b-1)\), including \(|A'_{3, 4}| = 256\).)*

In the \(p \mid b\) branch, active generators fill the quarter-disk \(\binom{a}{2} + \binom{c}{2} < k/r\), so generator count scales as \(N_k \sim \pi k / r\) and bit-length as \(\log_p |A_{b, p^k}| \sim \frac{\pi}{2} k^2 / r\). In the \(p \mid (b-1)\) branch, setting \(m = \lceil k/r' \rceil\), generator count scales as \(N'_k = m(m + 1) \sim k^2 / (r')^2\) and bit-length as \(\log_p |A'_{b, p^k}| = m(m+1)(k - \frac{2r'(m-1)}{3}) \sim k^3 / (3(r')^2)\)—a full order higher in \(k\). On both quotients, the framed root \(s_0 = (P = 1, R = 1, \text{higher jets } 0)\) satisfies leading-zero invariance \(M_{0, 0}(s_0) = s_0\), so the level-\(n\) edge-sum arrays nest into a consistent infinite 2D \([b, b]\)-automatic sequence (Salon 1986, 1987 [cite: 164, 650, 651]; Allouche and Shallit 2003 [cite: 499, 521, 652], Ch. 14).

#### Dual Observability Quotients and the Three-Way \(p\)-Adic Trichotomy

A cell is locally blank modulo \(m\) when \(\Omega(x) := (P(0, 0),\, T_0(0, 0)) = (P(0, 0),\, R(0, 0) + B P(1, 0)) \equiv (0, 0) \pmod m\). On \(\mathcal{J}_m = (\mathbb{Z}/m\mathbb{Z})^{\mathbb{N}^2 \times \{P, R\}}\) with finitely supported dual \(\mathcal{F}_m = \bigoplus_{\mathbb{N}^2 \times \{P, R\}} (\mathbb{Z}/m\mathbb{Z})\), let \(\mathcal{O}_{b, m} \subseteq \mathcal{F}_m\) be the minimal \(M_{e, f}^T\)-invariant submodule containing \(P_{0, 0}\) and \(T_0 = R_{0, 0} + B P_{1, 0}\), and define the **dual observability quotient** \(V_{b, m} := \mathrm{Hom}_{\mathbb{Z}/m\mathbb{Z}}(\mathcal{O}_{b, m}, \mathbb{Z}/m\mathbb{Z})\). Because \(\mathbb{Z}/m\mathbb{Z}\) is a self-injective (Frobenius) ring [cite: 653, 654], restriction gives a canonical isomorphism \(V_{b, m} \cong \mathcal{J}_m / \mathcal{O}_{b, m}^\perp\) even when \(\mathcal{O}_{b, m}\) has infinite rank. Thus \(0 \in V_{b, m}\) is the unique bubble state. When \(p \mid b\), \(\mathcal{O}_{b, p^k}\) factors through \(A_{b, p^k}\), and \(V_{b, p^k} \cong A_{b, p^k} / \mathcal{B}_{b, p^k}\) where the bubble subgroup \(\mathcal{B}_{b, p^k} \le A_{b, p^k}\) is the maximal \(M_{e, f}\)-invariant subgroup of \(\ker \Omega\). By Pontryagin duality on \(A_{b, p^k}\), \(\mathcal{B}_{b, p^k}\) is the exact annihilator of the finite Hermite Normal Form (HNF) closure of \(\{\Omega_1, \Omega_2\}\) under pullbacks \(r_i M_{e, f} \bmod p^k\) (stabilizing in \(2\)–\(4\) iterations across all tested parameters).

For prime-power moduli \(m = p^k\), the \(p\)-adic valuations of \(b\) and \(B\) dictate three distinct behaviors:
1. **Non-degenerate coprime base (\(p \nmid b(b - 1)\)).** Both \(b\) and \(B\) are \(p\)-adic units, so \(B b^j \in (\mathbb{Z}/p\mathbb{Z})^\times\) for all \(j \ge 0\). Pullbacks generate \(Y^j P_{0, 0}\) for all \(j\), making \(\mathcal{O}_{b, p}\) infinite-dimensional and preventing any modulo-\(p\) bubble whenever every column's top edge \(h(p_0, 0)\) is nonzero modulo \(p\) (recovering the brief's theorem).
2. **Degenerate coprime base (\(p \mid (b - 1)\), \(r' = v_p(b - 1) \ge 1\)) and the sharp bubble-exclusion strip.** For \(k \le r'\), \(B \equiv 0 \pmod{p^k}\) decouples \(X\) and \(Y\), reducing \(V_{b, p^k}\) to \((\mathbb{Z}/p^k\mathbb{Z})^2\) acted on by the invertible \(\mathrm{SL}_2(\mathbb{Z}/p^k\mathbb{Z})\) shear cocycle \(\binom{P'}{R'} \equiv \binom{1+ef \;\; f}{e \;\; 1}\binom{P}{R}\). For all \(k \ge 1\), \(V_{b, p^k}\) is finite (quotienting \(A'_{b, p^k}\)), and the framed root stays bubble-free because it projects onto \((1, 1) \not\equiv (0, 0) \pmod p\) in \(V_{b, p} \cong \mathbb{F}_p^2\). For arbitrary nonzero-top-edge starting pictures (\(h(p_0, 0) \not\equiv 0 \pmod p\)), finite-depth \(Y\)-induction up to order \(\lceil k/r' \rceil - 1\) establishes a **sharp bubble-exclusion strip**: no cell in rows \(0 \le q < \lceil k/r' \rceil\) can bubble modulo \(p^k\), whereas nonzero-top-edge bubbles exist starting at row \(q = \lceil k/r' \rceil\). Direct grid simulation verifies minimal counterexamples at \((1, 1)\) for \((b, m) = (3, 2)\) and at \((2, 2)\) for \((b, m) = (3, 4)\).
3. **Divisible base (\(p \mid b\), \(r = v_p(b) \ge 1\)).** By Theorem 1, \(V_{b, p^k}\) is finite for every \(k \ge 1\). On the finite reachable set \(S \subseteq V_{b, p^k}\), choosing a uniformly random point in \([0, 1]^2\) selects i.i.d. uniform child indices \((e_n, f_n)\), inducing a finite-state Markov chain \((P_{\mathrm{MC}} h)(v) = \frac{1}{b^2} \sum_{e, f} h(M_{e, f} v)\) on \(\mathbb{Q}^S\). Therefore, the asymptotic bubble coverage share \(\mu(b, p^k)\)—the absorption probability into \(\{0\}\)—is **always an exact rational number**. Furthermore, when \(\{0\}\) is the unique absorbing strongly connected component (SCC), \(S_{\mathrm{trans}} = S \setminus \{0\}\) has no sinks (since \(M_{e, f}(v) = 0\) for all \(e, f\) implies \(v = 0\) in \(V_{b, p^k}\)), and the \(b^2\) base-\(b\) subcells satisfy the graph-directed open set condition. By the multigraph extension of Mauldin and Williams (1988) [cite: 141, 428, 430] and Theorem A of Block Gorman and Schulz (2022) [cite: 301] for closed \(b\)-automatic subsets of \([0, 1]^2\), whenever \(\log_b \rho(A_{\mathrm{trans}}) > 1\), the complementary non-bubble fractal has exact Hausdorff dimension \(\dim_H = \log_b \rho(A_{\mathrm{trans}})\), where \(\rho(A_{\mathrm{trans}})\) is the spectral radius of the transient multigraph adjacency matrix.

#### Composite Moduli and Coupled Absorption

By the Chinese Remainder Theorem, for \(m = \prod_{i=1}^s p_i^{k_i}\), \(V_{b, m} \cong \prod_{i=1}^s V_{b, p_i^{k_i}}\), and a cell is a bubble modulo \(m\) if and only if it is a bubble modulo every \(p_i^{k_i}\). Letting \(E_i\) be the modulo-\(p_i^{k_i}\) bubble event under the *same* shared random child word \(\omega = ((e_1, f_1), (e_2, f_2), \dots)\), we have \(\mu(b, m) = \mathbb{P}(\bigcap_{i=1}^s E_i)\). Because the prime-power components are driven by identical child indices on the diagonal of the product automaton, the events \(E_i\) are generally coupled rather than independent. Unconditionally:
1. If any \(p_i \nmid b\), then \(\mu(b, p_i^{k_i}) = 0\) on framed pages, forcing \(\mu(b, m) = 0\).
2. If every \(p_i \mid b\) and \(\mu(b, p_j^{k_j}) = 1\) for all \(j \neq i_0\), then \(\mathbb{P}(E_j) = 1\) for \(j \neq i_0\), so without any independence assumption \(\mu(b, m) = \mu(b, p_{i_0}^{k_{i_0}})\).
3. If two or more factors dividing \(b\) have shares strictly in \((0, 1)\), \(\mu(b, m)\) remains an exact rational number computed on \(\prod_i V_{b, p_i^{k_i}}\), bounded by the Fréchet inequalities \(\max(0, \sum_{i=1}^s \mu(b, p_i^{k_i}) - (s - 1)) \le \mu(b, m) \le \min_i \mu(b, p_i^{k_i})\).

---

### The \(b \equiv 2 \pmod 4\) Obstruction Tower and Verified Finite-Level Benchmarks

#### Arithmetic Selection Rule and Universal \(\mathbb{F}_2\)-Invariants

For general \(b \ge 2\) and \(p \mid b\) with \(r = v_p(b)\), the \(s = 1\) leading lift coefficient satisfies \(v_p(\binom{b}{2} b^{j-1}) = j r - \mathbf{1}_{p = 2}\), giving \(2 \mid b\) an extra valuation step at every order \(j\) (expanding \(\mathcal{O}_{2, 2}\) to \(6\) generators versus \(4\) at odd primes). More decisively, when \(P(2, 2) = X^2 Y^2 P\) first enters with precision \(p\) at \(k = 2r + 1\), its diagonal self-coupling modulo \(p\) on \(K_{2r + 1}(A)\) arises from \(B^2(XYP)\) and equals
\[
B^2\, c_1(b, 2, 0, e_0)\, c_1(b, 2, 0, f_0) \equiv B^2 \binom{b}{2}^2 \pmod p.
\]
Since \(v_p(\binom{b}{2}) = r - \mathbf{1}_{p = 2}\), this self-coupling is nonzero modulo \(p\) **if and only if \(p = 2\) and \(r = 1\), i.e., \(b \equiv 2 \pmod 4\)**. Direct linear algebra confirms that the common \(1\)-eigenspace of \(\{M_{e, f}\}\) has dimension \(1\) on \(K_3(A)\) for \((2, 8)\) and \((6, 8)\), and dimension \(0\) on \(K_{2r+1}\) for \((3, 27)\), \((5, 125)\), \((4, 32)\), and \((6, 27)\) (as well as on \(K_2(A)\) for \((3, 9)\), \((4, 4)\), \((5, 25)\), and on \(K_3, K_4\) for \((4, 8), (4, 16), (3, 81)\)).

For all \(b \equiv 2 \pmod 4\), this single-step mechanism propagates across every \(k \ge 3\) through a universal deformed \(\mathbb{F}_2\)-functional on \(K_k(A) = \ker(A_{b, 2^k} \to A_{b, 2^{k-1}}) \cong \mathbb{F}_2^{N_k}\). Equip \(K_k(A)\) with the canonical basis \(e_g = 2^{w_g(k) - 1}[g]\) over active generators \(g = (Q, a, c)\) (\(d_g < k\)), and write \(t(\alpha, \gamma) := e^*_{P(\alpha, \gamma)} + e^*_{R(\alpha - 1, \gamma)} \in K_k(A)^*\) for the top-bit parity of \(X^{\alpha - 1} Y^\gamma T_0\).

**Theorem 3 (Universal deformed \(\mathbb{F}_2\)-invariant \(\Phi_k\); proved for all \(b \equiv 2 \pmod 4\) and \(k \ge 3\)).** *For any \(b \equiv 2 \pmod 4\) and \(k \ge 3\), the linear functional*
\[
\Phi_k \;=\; \sum_{\substack{a \ge 2,\; c \ge 2 \\ \binom{a}{2} + \binom{c}{2} < k}} t(a, c) \;\in\; K_k(A)^*
\]
*is a common left \(1\)-eigenvector of all \(b^2\) restricted endomorphisms \(M_{e_0, f_0}|_{K_k(A)}\).*

*Proof sketch.* Because \(w_g(k) - w_{g'}(k) = d_{g'} - d_g\) is independent of \(k\), every \(M_{e_0, f_0}|_{K_k(A)}\) is the \(d_g < k\) principal submatrix of a single fixed \(\mathbb{F}_2\)-matrix \(\mathcal{M}_{e_0, f_0}\) whose nonzero entries occur precisely where the closure bound of Theorem 1 is tight (\(v_2(\mathrm{coeff}_{g', g}) = d_g - d_{g'}\)). For \(a, c \ge 2\), every row \(R(a - 1, c)\) vanishes identically on \(K_k(A)\) (since \(a - 1 + c \ge 3\)), and in row \(P(a, c)\), only \(B(YR) + B^2(XYP)\) produces tight entries. Using \(c_{j-1}(b, j, 0, f_0) = b^{j-1} f_0 + \binom{b}{2} b^{j-2}(j - 1)\), which is odd for \(b \equiv 2 \pmod 4\) **if and only if \(j = 2\)**, every row \(P(a, c)\) maps independently of \((e_0, f_0)\) as \((2, 2) \mapsto t(2, 2) + t(2, 3) + t(3, 2) + t(3, 3)\), \((2, c) \mapsto t(2, c+1) + t(3, c+1)\) (\(c \ge 3\)), \((a, 2) \mapsto t(a+1, 2) + t(a+1, 3)\) (\(a \ge 3\)), and \((a, c) \mapsto t(a+1, c+1)\) (\(a, c \ge 3\)). These four disjoint image blocks partition \(\mathbb{Z}_{\ge 2} \times \mathbb{Z}_{\ge 2}\) with \(d(a, c) \le d(\alpha, \gamma)\) for every preimage, preserving the exact bijection under truncation \(d < k\). \(\blacksquare\)

Thus \(\Phi_3 = \Phi_4 = t(2, 2)\); at \(k = 5\) (\(m = 32\)), \((2, 3)\) and \((3, 2)\) enter \(K_5(A)\), explaining why the bare functional \(t(2, 2)\) fails invariance on \(K_5(A)\) by the four order-\(5\) terms \(t(2, 3) + t(3, 2)\) until they are added to form \(\Phi_5\).

**Theorem 4 (Universal bubble annihilation; proved for all \(b \equiv 2 \pmod 4\) and \(k \ge 3\)).** *For every \(b \equiv 2 \pmod 4\) and \(k \ge 3\), \(\Phi_k\) vanishes identically on \(B_k(A) := \mathcal{B}_{b, 2^k} \cap K_k(A)\). Consequently, the affine hyperplane \(\{\Phi_k = 1\} \subset K_k(A)\) is a forward-invariant trapping set disjoint from \(\mathcal{B}_{b, 2^k}\).*

*Proof sketch.* Let \(\mathrm{obs}_k \subseteq K_k(A)^*\) be the minimal \(M_{e_0, f_0}^*\)-invariant subspace containing \(\{e^*_{P(0, 0)}, t(1, 0)\}\), so \(B_k(A) = \mathrm{obs}_k^\perp\). Exact evaluation at \((e_0, f_0) \in \{(0, 0), (0, 1)\}\) yields \(t(1, 1) = (M_{0, 0}^* + I)(e^*_{P(0, 0)}) \in \mathrm{obs}_k\) and \(u := M_{0, 1}^*(t(1, 1)) + t(1, 0) = e^*_{P(1, 2)} + t(2, 2) \in \mathrm{obs}_k\). Under \(L := M_{0, 1}^*\), the \(e^*_{P(1, c)}\) (\(c \ge 2\)) terms telescope in \((L + I)(u)\) onto \(\sum_{c \ge 2, 1 + \binom{c}{2} < k} t(2, c)\) modulo a nilpotent subspace \(U_k\) (where \(a + c\) strictly increases). Applying a sufficiently high power \(L^m\) annihilates \(U_k\) and projects onto \(\Phi_k \in \mathrm{obs}_k\). \(\blacksquare\)

**Corollary (Universal quotient extension hierarchy and splitting dichotomy).** *For every \(b \equiv 2 \pmod 4\) and \(k \ge 3\), \(H_k := \ker(\Phi_k) \le K_k(A)\) is \(M_{e_0, f_0}\)-invariant, so \(Q_k(A) := A_{b, 2^k} / H_k\) is an exact group-homomorphic quotient fitting into \(0 \to \mathbb{F}_2 \to Q_k(A) \to A_{b, 2^{k-1}} \to 0\). Abstractly, \(Q_k(A) \cong (\bigoplus_{g \neq P(2, 2)} \mathbb{Z}/2^{w_g(k-1)}\mathbb{Z}) \oplus \mathbb{Z}/2^{k-2}\mathbb{Z}\). Consequently, \(Q_3(A) \cong A_{b, 4} \times \mathbb{F}_2\) splits canonically for all \(b \equiv 2 \pmod 4\), whereas for every \(k \ge 4\), \(Q_k(A)\) is a **non-split** abelian \(2\)-group extension representing the nonzero class in \(\mathrm{Ext}^1_{\mathbb{Z}}(\mathbb{Z}/2^{k-3}\mathbb{Z}, \mathbb{F}_2)\) along \(P(2, 2)\).*

*Proof sketch.* Among \(g \in \mathrm{supp}(\Phi_k)\), the maximum precision is \(w_P(2, 2) = k - 2\). Performing unimodular basis changes \([\widetilde{g}] = [g] + 2^{w_{\max} - w_g(k)}[P(2, 2)]\) for \(g \neq P(2, 2)\) places \(2^{w_g(k)-1}[\widetilde{g}] \in H_k\), halving every generator's order except \([P(2, 2)]\), which retains order \(2^{k-2}\). For \(k \ge 4\), \(e_{P(2, 2)} = 2^{k-3}[P(2, 2)] \notin H_k\) is divisible by \(2\) in \(Q_k(A)\), obstructing any splitting. \(\blacksquare\)

To relate \(K_k(A)\) to the observability kernel \(K_k(V) = \ker(V_{b, 2^k} \to V_{b, 2^{k-1}})\), applying the snake lemma to \(0 \to \mathcal{B}_{b, 2^k} \to A_{b, 2^k} \to V_{b, 2^k} \to 0\) gives
\[
0 \longrightarrow B_k(A) \longrightarrow K_k(A) \longrightarrow K_k(V) \longrightarrow \mathcal{B}_{b, 2^{k-1}} / \pi_k(\mathcal{B}_{b, 2^k}) \longrightarrow 0.
\]
By Theorem 4, \(\Phi_k\) descends canonically to \(K_k(A) / B_k(A) \subseteq K_k(V)\). Whenever \(\mathcal{B}_{b, 2^k} \twoheadrightarrow \mathcal{B}_{b, 2^{k-1}}\) is surjective (verified at \(b = 2\) through \(k \le 6\)), \(K_k(V)\) is itself an elementary abelian \(\mathbb{F}_2\)-space of dimension \(N_k - (\log_2 |\mathcal{B}_{b, 2^k}| - \log_2 |\mathcal{B}_{b, 2^{k-1}}|)\) on which \(\Phi_k\) acts directly. Note also that multi-step kernels do not support a \(\mathbb{Z}/4\mathbb{Z}\)-linear lift of \(\Phi_k\): exact \(2\)-adic Smith normal form computation confirms that the coinvariants of \(\ker(V_{2, 2^k} \to V_{2, 4})\) (and \(\ker(A_{2, 2^k} \to A_{2, 4})\)) collapse to \(\mathbb{Z}/2\mathbb{Z}\) rather than \(\mathbb{Z}/2^{k-2}\mathbb{Z}\) for \(k \in \{3, 4, 5, 6\}\), accompanying the exact diagonal oscillation \(P'(2, 2)[P(2, 2)] \equiv 1 + 2(e_0 + f_0) \pmod 4\) valid for all \(b \equiv 2 \pmod 4\) (which evaluates to \(25, 31, 31, 41\) at \(b = 2\)).

#### Verified Invariants Across Finite-Level Regimes

Executing the Dual-HNF pullback algorithm, BFS reachability from \(s_0\), Tarjan SCC decomposition, and sparse matrix/eigenvalue computations produces the following verified invariants (citing only the numerical \((2, 16)\) share from `co-scientist-brief.md`):

| \((b, p^k)\) | \(N_k\) | \(\log_p \lvert A \rvert\) | \(\log_p \lvert \mathcal{B} \rvert\) | \(\log_p \lvert V \rvert\) | Reachable in \(A\) | Reachable in \(V\) | Closed SCCs in \(V\) | Bubble share | Transient \(\rho\) / \(\dim_H\) |
| :--- | :---: | :---: | :---: | :---: | :---: | :---: | :--- | :---: | :--- |
| \((2, 2)\) | 6 | 6 | 0 | 6 | 35 | 35 | \((1, \text{bubble})\) | \(1\) (exact) | \(3.84937692\dots\) / \(1.94462494\dots\) |
| \((2, 4)\) | 13 | 19 | 2 | 17 | 3,503 | 3,444 | \((1, \text{bubble})\) | \(1\) (exact) | \(3.84937692\dots\) / \(1.94462494\dots\) |
| \((2, 8)\) | 15 | 34 | 5 | 29 | 743,748 | 739,032 | \((1, \text{bubble})\), \((151, \text{trap})\) | \(17/40\) (exact) | Positive measure \(23/40\) |
| \((2, 16)\) | 22 | 56 | 10 | 46 | — | — | \(K_4(V)\): \((1, \text{bubble})\), \((151, \text{trap})\) | \(\approx 0.2138787\) (brief) | — |
| \((2, 32)\) | 26 | 82 | 17 | 65 | — | — | — | open | — |
| \((3, 3)\) | 6 | 6 | 2 | 4 | 113 | 65 | \((1, \text{bubble})\) | \(1\) (exact) | \(8.34003745\dots\) / \(1.93067903\dots\) |
| \((3, 9)\) | 13 | 19 | 5 | 14 | 46,943 | 25,909 | \((1, \text{bubble})\) | \(1\) (exact) | Open (tractable on \(V_{3,9}\)) |
| \((3, 27)\) | — | — | — | — | — | — | \(K_3(V)\) (\(3^{12}\) states): \((1, \text{bubble})\) | \(1\) (exact) | — |
| \((5, 5)\) | — | — | — | 4 | — | 625 | \((1, \text{bubble})\) | \(1\) (exact) | \(24.36950163\dots\) / \(1.98412899\dots\) |
| \((6, 4)\) | 13 | 19 | 2 | 17 | 54,016 | — | \(0\) traps in \(A_{6,4}\) | \(1\) (exact) | — |
| \((6, 8)\) | 15 | 34 | 5 | 29 | — | — | \(K_3(A)\): \((1, \text{bubble})\), trap in \(Q_3\) | \(\in (0, 1)\) (exact open) | — |
| \((4, 16)\) | 13 | 38 | 9 | 29 | — | — | — | open | — |
| \((4, 32)\) | — | — | — | — | — | — | — | \(1\) (exact) | — |

Key resolved findings from these computations include:
1. **Complete resolution of \((2, 8)\) — framed and arbitrary starting pictures — and proof of the brief's mod-\(2\) rule.** On \(V_{2, 4}\), all \(3{,}444\) reachable states reach \(0\) (\(\mu(2, 4) = 1\)), and in fact exhaustive backward BFS over \(A_{2, 2}\) (\(64\) states) and \(K_2(A)\) (\(8{,}192\) states), together with one-step annihilation \(M_{e, f}(\mathcal{B}_{2, 4}) = 0\) on \(\mathcal{B}_{2, 4} = \mathrm{span}_{\mathbb{F}_2}\{e_{R(1,0)} + e_{P(2,0)}, e_{R(1,1)} + e_{P(2,1)}\}\), proves that **all \(2^{19}\) states of \(A_{2, 4}\)** reach \(0\). Hence *every* starting picture in \((2, 8)\) enters \(K_3(A)\) almost surely. On \(K_3(V)\) (\(2^{12} = 4{,}096\) states) and \(K_3(A)\) (\(2^{15} = 32{,}768\) states), exhaustive SCC analysis proves that \(\mathrm{basin}(B_3) = \ker \Phi_3\), with exactly two closed SCCs on \(K_3(V)\): \(\{0\}\) and a \(151\)-state trap where \(\Phi_3 = 4 \pmod 8\). On \(V_{2, 8}\), the representative \(\Phi = 4(X+1)Y^2 T_0 \pmod 8\) (which agrees with \(4(X^2 Y^2 P + X Y^2 R)\) on \(K_3(V)\)) satisfies exact affine \(\mathbb{F}_2\)-cocycle identities whose increments \(M_{e,f}^T(\Phi) - \Phi\) lie in \(2\mathcal{O}_{2, 4}\):
   \[
   \begin{aligned}
   M_{0,0}^T(\Phi) - \Phi &\equiv 4(Y T_0 + Y^2 R), & M_{0,1}^T(\Phi) - \Phi &\equiv 4(XY T_0 + Y R + Y^2 R), \\
   M_{1,0}^T(\Phi) - \Phi &\equiv 0, & M_{1,1}^T(\Phi) - \Phi &\equiv 4(X+1)Y T_0 \pmod 8.
   \end{aligned}
   \]
   Solving the resulting sparse \(\mathbb{Q}\)-linear absorption system on \(V_{2, 4} \times \mathbb{F}_2\) (\(6{,}888\) reachable states, vs. \(7{,}006\) in \(Q_3(A) = A_{2, 4} \times \mathbb{F}_2\)) yields \(\mu(2, 8) = 17/40\) (with \(\mathbb{E}[(-1)^{\Phi/4}] = -3/20\) at \(s_0\)), and gives the exact rational bubble share for every arbitrary starting picture. Moreover, the brief's empirical condition ("all other prefix sums of order \(\le 2\) are even") defines the \(64\)-state subgroup \(2 V_{2, 4} \le V_{2, 4}\) (\(42\) reachable states), which is verified to be forward-closed under all \(M_{e, f}\) and to annihilate all four cocycle increments identically, locking \(\Phi\) to \(4 X^2 Y^2 P \pmod 8\) before \(K_3\) is reached.
2. **Conant gasket Hausdorff dimension and \((2, 2)/(2, 4)\) spectral invariance.** For \((2, 2)\), \(\rho_2 \approx 3.849376920744\) gives \(\dim_H \approx 1.944624942924\), matching the square of the dominant reciprocal root (\(r \approx 1.9619829053\)) of the empirical OEIS A328078 generating-function denominator \(1 - x - 2x^2 + 2x^3 - 4x^4 + 4x^6 - 4x^7\) (the dominant root of its even-generation bisection OEIS A328080). Furthermore, \(\rho(A_{\mathrm{trans}}(2, 4)) = \rho_2\) identically: while the right-resolving factor map \(V_{2, 4} \twoheadrightarrow V_{2, 2}\) preserves spectral radius over nonzero mod-\(2\) SCCs, the nontrivial content is that the fiber over \(0 \in V_{2, 2}\) (\(\ker \pi \setminus \{0\}\)) contains a \(34\)-state SCC attaining \(\rho_2\) without exceeding it.
3. **Positive-measure trapping in \((6, 8)\) and share \(1\) in \((3, 27)\) and \((4, 32)\).** On \(A_{6, 4}\), all \(54{,}016\) reachable states reach \(0\) (\(\mu(6, 4) = 1\)); on \(K_3(6) \subset A_{6, 8}\), backward BFS confirms \(\mathrm{basin}(B_3(6)) = \ker \Phi_3\); and on \(Q_3(6) = A_{6, 4} \times \mathbb{F}_2\) (\(108{,}032\) reachable states, \(3.89 \times 10^6\) edges), BFS reaches both \((0, 0)\) and \((0, 1)\) at depth \(3\), proving that at least \(1/36^3 = 1/46{,}656\) of the square enters the trap and hence \(\mu(6, 8) \in (0, 1)\). Conversely, explicit annihilating matrix words \(w_3 = (0,0),(1,2),(0,2),(1,0),(0,0)\) (cube annihilates \(A_{3, 27}\)) and \(w_4 = (0,1),(3,1),(0,0)\) (fifth power annihilates \(A_{4, 32}\)) prove \(\mu(3, 27) = \mu(4, 32) = 1\).
4. **\((2, 16)\) reduction and realistic computational complexity.** On \(K_4(V)\) (\(2^{17} = 131{,}072\) states), exhaustive SCC analysis confirms that \(\Phi_4\) (the \(2^1\)-bit lift of \(t(2, 2)\)) remains the unique nonzero \(M_{e,f}\)-invariant \(\mathbb{F}_2\)-functional, separating \(\{0\}\) from the sole \(151\)-state closed trap, and \(Q_4(A)\) has up to \(\sim 1.48 \times 10^6\) reachable states in a single giant non-symmetric SCC (preventing direct rational elimination). However, notice that in \(A_{2, 16}\), truncating precisions to \(\tilde{w}_g = \min(w_g(4), 2)\) defines the closed \(37\)-bit quotient \(A_{2, 16} / 4 A_{2, 16}\) (precision \(4\) on the \(15\) generators of \(A_{2, 8}\) and precision \(2\) on the \(7\) generators of \(A_{2, 16} \setminus A_{2, 8}\)). Because \(2 A_{2, 16} \cong A_{2, 8}\) is \(M_{e,f}\)-invariant and \(\mu(2, 4) = 1\) holds for all starting states, provided \(\{0\}\) is the unique closed SCC inside the \(1{,}024\)-state bubble subgroup \(\mathcal{B}_{2, 16}\) (a directly verifiable finite check), hitting \(\mathcal{B}_{2, 16}\) equals hitting \(0 \in A_{2, 16}\), which occurs if and only if the trajectory first hits \(0 \bmod 2\) in \(A_{2, 16}\) (landing in \(2 A_{2, 16}\)) and the halved state \(y \in A_{2, 8}\) then hits \(0 \bmod 2\) in the \(510\)-state \(A_{2, 8} \bmod 2\) quotient. This two-stage halving cascade has \(117{,}784\) reachable states (\(115{,}372\) transient, \(\sim 4.7 \times 10^5\) edges), making high-precision numerical solution immediate; nevertheless, extracting the *exact* rational fraction for \(\mu(2, 16)\) on a non-symmetric \(117{,}784\)-state Markov chain still requires multi-modular Krylov/Wiedemann solves over finite fields with Chinese Remainder and rational reconstruction rather than naive \(\mathbb{Q}\)-Gaussian elimination.

---

### Multivariate \(b\)-Mahler Equations, Profinite Limits, and \(d \ge 3\) Cubical Bifurcation

#### Factored \(b\)-Mahler System and Automaticity Contrast

Extending the level-\(n\) grid to \(\mathbb{N}^2\) with \((\widehat{P}_0, \widehat{R}_0)^T = (1, 1)^T\) (agreeing with the \(b^n \times b^n\) grid modulo \((x^{b^n}, y^{b^n})\)), encode \((P_n, R_n)\) as formal power series in \(\mathbb{Z}[[x, y]]^2\). Since \(X\) and \(Y\) multiply by \(x/(1 - x)\) and \(y/(1 - y)\), summing over \(0 \le e, f < b\) yields an exact factored \(2 \times 2\) matrix \(b\)-Mahler equation over \(\mathbb{Z}[[x, y]]^2\) (with \(\Phi_k(z) = (1 - z^k)/(1 - z)\)):
\[
\begin{pmatrix} \widehat{P}_{n+1}(x, y) \\ \widehat{R}_{n+1}(x, y) \end{pmatrix}
= \begin{pmatrix} \Phi_b(y) & \frac{y}{1 - y}\Phi_{b-1}(y) \\ 0 & \Phi_b(y) \end{pmatrix}
  \begin{pmatrix} \Phi_b(x) & 0 \\ \frac{x}{1 - x}\Phi_{b-1}(x) & \Phi_b(x) \end{pmatrix}
  \begin{pmatrix} \widehat{P}_n(x^b, y^b) \\ \widehat{R}_n(x^b, y^b) \end{pmatrix}.
\]
The jet maps \(M_{e_0, f_0}\) coincide algebraically with applying the bivariate radix-\(b\) Cartier section operators \(\Lambda_{b, e_0}^x \Lambda_{b, f_0}^y\) to the rational-prefix basis \((\frac{x}{1-x})^a (\frac{y}{1-y})^c \widehat{F}(x, y)\).

This representation clarifies the exact relationship to classical automaticity theorems. The results of Christol–Salon–Denef–Lipshitz and Rowland–Yassawi (2015, 2017) [cite: 159] establish \(p\)-automaticity modulo \(p^k\) for *algebraic* power series or diagonals of rational functions over \(\mathbb{Z}_p\) using base-\(p\) (typically LSD-first) automata. By contrast, the ray-crossing operator is a top-down (MSD-first) 2D \(b\)-Mahler system whose automaticity holds for arbitrary bases \(b\)—including composite bases such as \(b = 6, m = 2^k\)—via finite \(p\)-adic pole truncation in the off-diagonal factor \(\frac{z}{1-z}\Phi_{b-1}(z)\): when \(p \mid (b - 1)\), \(\Phi_{b-1}(1) = B\) contracts pole creation \(p\)-adically; when \(p \mid b\), Cartier pullback of \((1 - z)^{-j}\) multiplies by \(b^j\); and when \(p \nmid b(b - 1)\), neither mechanism contracts \(p\)-adically, leaving \(\mathcal{O}_{b, p}\) infinite-dimensional. (Conversely, in the special case \(b = p^r, m = p\), finite truncation combined with Salon's multivariate Christol theorem [cite: 170, 173] implies that the limit bivariate series \(\widehat{P}_\infty(x, y) \bmod p\) is algebraic over \(\mathbb{F}_p(x, y)\).)

#### Commutative Rings and Profinite \(\mathbb{Z}_p\)-Limits

While \(M_{e, f}\) is defined over any commutative ring \(R\), over non-self-injective rings such as \(\mathbb{Z}\) or \(\mathbb{Z}_p\) the natural embedding \(\mathcal{J}_R / \mathcal{O}_{b, R}^\perp \hookrightarrow \mathrm{Hom}_R(\mathcal{O}_{b, R}, R)\) has cokernel \(\mathrm{Ext}^1_R(\mathcal{F}_R / \mathcal{O}_{b, R}, R)\), which is already nonzero at \(b = 2\) due to \(2\)-torsion in \(\mathcal{F}_R / \mathcal{O}_{2, R}\). For \(p \mid b\), the inverse limits \(\widehat{A}_{b, p} = \varprojlim_k A_{b, p^k} \cong \prod_{a, c \ge 0}(\mathbb{Z}_p \oplus \mathbb{Z}_p)\) and \(\widehat{V}_{b, p} = \varprojlim_k V_{b, p^k}\) define compact profinite \(\mathbb{Z}_p\)-modules acted on continuously by \(\widehat{M}_{e, f}\). Because \(\mathbb{Z} \hookrightarrow \mathbb{Z}_p\) is injective, any finite-level \(\mathbb{Z}_p\)-bubble on the framed square would vanish modulo every prime \(L \nmid b\), contradicting the coprime no-bubble theorem; thus finite-level \(\mathbb{Z}_p\)-bubbles are empty. By contrast, \(\mu_\infty(b, p) := \lim_{k \to \infty} \mu(b, p^k)\) measures points bubbling modulo \(p^k\) at \(k\)-dependent depths \(n_k \to \infty\) (matching 2D \(\mathbb{Z}_p^2\) Haar measure via the Monna map when \(b = p^r\)).

#### Higher-Dimensional (\(d \ge 3\)) Cubical Generalizations and the \((d - 1)\)-Obstruction

The factored Mahler equation lifts directly to \(d \ge 2\) cubical grids. Let \(\mathbf{S} = (S_1, \dots, S_d)^T\) track cumulative codimension-\(1\) face sums orthogonal to axes \(x_1, \dots, x_d\), and let \(A = (A_{kj}) \in M_d(\mathbb{Z}/m\mathbb{Z})\) be a zero-diagonal coupling matrix defining the colour \(C_k = \sum_{j=1}^d A_{kj} S_j^{(k-1)}\) of new \(x_k\)-hyperplanes in pass \(k\). Then
\[
\widehat{\mathbf{S}}_{n+1}(\mathbf{x}) = M_{b, x_d}(x_d) \cdots M_{b, x_1}(x_1)\, \widehat{\mathbf{S}}_n(x_1^b, \dots, x_d^b), \qquad
M_{b, x_k}(x_k) = \Phi_b(x_k) I_d + \frac{x_k}{1 - x_k}\Phi_{b-1}(x_k)\, \mathbf{e}_k \mathbf{a}_k^T,
\]
where \(\mathbf{a}_k^T\) is row \(k\) of \(A\). In \(d \ge 3\), the unique 2D rule \(\begin{pmatrix} 0 & 1 \\ 1 & 0 \end{pmatrix}\) bifurcates into **Model A** (all-crossings hyperplane rule, \(A = J_d - I_d\)) and **Model B** (cyclic crossing rule, \(A_{k, k+1 \bmod d} = 1\)), exposing a sharp dimensional obstruction absent in 2D:

1. **Exact \((d - 1)\)-dichotomy for Model A (\(A = J_d - I_d\)).**
   - *Complete-bubble collapse when \(m \mid (d - 1)\):* Because \((J_d - I_d)(1, \dots, 1)^T = (d - 1)(1, \dots, 1)^T \equiv 0 \pmod m\), every pass on the framed \(d\)-cube draws only colour \(0\) and turns the entire framed \(d\)-cube into a bubble (share \(1\)) even in coprime regimes. The smallest coprime non-degenerate counterexample is **\((d, b, m) = (4, 2, 3)\)** (\(3 \nmid 2\), \(3 \mid 3\)), and the smallest \(L \mid (b - 1)\) counterexample is **\((d, b, m) = (3, 3, 2)\)**, both verified by direct simulation to have quiet-cell fraction \(1\). Complete collapse requires \(m \mid (d - 1)\), not merely a prime divisor \(L \mid (d - 1)\): 4D simulations at \((4, 2, 6)\) and \((4, 2, 9)\) stay active modulo \(m\) (level-\(2\) quiet-cell fractions \(25/256\) and \(2/256\)).
   - *No-bubble theorem when a prime \(L \mid m\) satisfies \(L \nmid b(b - 1)(d - 1)\):* Differencing \(C_1' = \sum_{j=2}^d S_j'\) in \(e_{d-1}\) cancels mixed nonlocal terms, leaving \(\Delta_{e_{d-1}} C_1' = (C_{d-1} + B X_d C_{d-1}) + e_d C_{d-1}\), while \(\Delta_{e_{d-2}} \cdots \Delta_{e_1} C_{d-1} = C_1\) (verified symbolically for \(d = 3, 4, 5\)). Inducting on \(X_d^j\) forces \(C_1 = \dots = C_{d-1} = 0\) on \(x_d = 0\) and descends to \(\sum_{j=2}^d f_j(p_1, 0, \dots, 0) \equiv 0 \pmod L\), contradicting the framed value \(d - 1 \not\equiv 0 \pmod L\). Consistently, 3D simulations at \((2, 3)\) and \((2, 5)\) leave no cell quiet for two consecutive levels.
2. **Unconditional persistence for Model B (cyclic \(A\)).** Since \(\det A = (-1)^{d-1} = \pm 1\) is always a unit, \(X_d^j\)-induction on \(S_d' = S_d + B X_d S_1' + e_d S_1'\) together with \(\Delta_{e_k} S_k' = S_{k+1}\) preserves the arbitrary-boundary no-bubble theorem for all \(d \ge 2\) and every prime \(L \mid m\) with \(L \nmid b(b - 1)\) whenever the \(x_d = 0\) face is nonzero modulo \(L\) (verified at \((4, 2, 3)\)).

---

### Open Conjectures, Computable Benchmarks, and Falsification Criteria

1. **Universal trapping in framed \((b, 8)\) for all \(b \equiv 2 \pmod 4\) (Conjecture).** Theorems 3–4 and the Extension Corollary establish unconditionally that \(Q_3(A) = A_{b, 4} \times \mathbb{F}_2\) is an exact quotient containing the forward-invariant trapping hyperplane \(\{\Phi_3 = 1\} \subset K_3(A)\) for all \(b \equiv 2 \pmod 4\). We conjecture that for every \(b \equiv 2 \pmod 4\), framed \(A_{b, 4}\) has bubble share \(1\) and reaches \((0, 1) \in Q_3(A)\), giving \(\mu(b, 8) \in (0, 1)\).
   - *Benchmark & falsification:* Compute \(\mu(6, 8)\) on the already-enumerated \(108{,}032\)-state, \(3.89 \times 10^6\)-edge graph of \(Q_3(6)\) (fast numerical estimate via iterative linear solvers; exact rational fraction via multi-modular Krylov/Wiedemann + rational reconstruction, aided by reducing \(A_{6, 4}\) to \(V_{6, 4}\)), and test whether \(\mu(6, 3) = 1\) (which by CRT coupling forces \(\mu(6, 24) = \mu(6, 8)\)). Falsified if any \(b \equiv 2 \pmod 4\) fails to reach \(\{\Phi_3 = 1\}\) from \(s_0\).

2. **Exact separation on \(K_k(A)\), \(\mu(2, 16)\), and asymptotic decay of \(\mu(2, 2^k)\) (Conjecture).** We conjecture that for all \(k \ge 3\) at \(b = 2\), \(\Phi_k\) is the unique nonzero common \(1\)-eigenvector on \(K_k(A)\) (verified for \(k \le 13\)) and \(\mathrm{basin}(B_k(A)) = \ker \Phi_k\) (verified for \(k \le 4\)), and that \(\mu(2, 16)\) equals the absorption probability of the \(117{,}784\)-state \(37\)-bit halving-cascade quotient (matching \(\approx 0.2138787\)). We explicitly refrain from conjecturing \(\mu_\infty(2, 2) = 0\): exact linear solves on \(A_{2, 8} \bmod 2\) show \(128\) states with unit survival probability (visited by \(4.16\%\) of simulated halved \((2, 16)\) trajectories), leaving \(\lim_{k \to \infty} \mu(2, 2^k)\) open.
   - *Benchmark & falsification:* Verify directly over the \(1{,}024\) states of \(\mathcal{B}_{2, 16}\) that \(\{0\}\) is its unique closed SCC, then compute \(\mu(2, 16)\) numerically and via multi-modular rational reconstruction on the \(117{,}784\)-state \(37\)-bit cascade. Falsified if the computed share disagrees with \(0.2138787\dots\), if \(\mathcal{B}_{2, 16}\) contains a nonzero closed SCC, or if any \(k \ge 5\) exhibits a trapping state inside \(\ker \Phi_k\).

3. **Exclusivity of traps to \(b \equiv 2 \pmod 4\) and odd-prime spectral invariance (Conjecture).** Based on the proved shares \(\mu(3, 3) = \mu(3, 9) = \mu(3, 27) = \mu(5, 5) = \mu(4, 32) = 1\) and zero-dimensional kernel \(1\)-eigenspaces outside \(b \equiv 2 \pmod 4\), we conjecture that \(\mu(p, p^k) = 1\) for all odd primes \(p\) and all \(k \ge 1\) (and for \(4 \mid b\) at \(m = 2^k\)), and that \(\rho(A_{\mathrm{trans}}(p, p^k)) = \rho(A_{\mathrm{trans}}(p, p))\) holds universally for odd primes.
   - *Benchmark & falsification:* Compute the Perron eigenvalue \(\rho(A_{\mathrm{trans}}(3, 9))\) on the \(25{,}909\)-state graph \(V_{3, 9}\) and compare to \(\rho(3, 3) \approx 8.34003745\); falsified if \(\rho(3, 9) > \rho(3, 3)\). Run exhaustive Tarjan SCC decomposition over \(\mathbb{F}_5\) on the \(390{,}625\)-state, \(\sim 9.77 \times 10^6\)-edge kernel \(\ker(V_{5, 25} \to V_{5, 5})\); falsified if any nonzero closed SCC exists.

## Evidence and Assessment

## Key Strengths

1. **Unifying Local Jet-Space Architecture and Exact $p$-Adic Truncation Quotients (Theorems 1–2):** Lifting the nonlocal $(b, m)$ ray-crossing operator to the infinite jet space $\mathcal{J}$ of iterated strict prefix sums $X^a Y^c P, X^a Y^c R$ yields coordinate- and level-independent linear endomorphisms $M_{e_0, f_0}$ whose axis-factorized coefficients $c_i(b, j, s, f_0)$ are given in closed form. Direct first-principles grid simulations and symbolic checks independently confirm the baseline recurrence (including along the $p = 0$ and $q = 0$ boundaries), the closed-form lift coefficients across $b \in \{2, \dots, 7\}$, $0 \le j \le 6$, and the exact minimal coordinate-aligned precision profiles of Theorems 1 and 2 across $20$ tuples for $p \mid b$ and $18$ tuples for $p \mid (b - 1)$. This cleanly explains the asymptotic state-space scaling split between quadratic truncation ($\log_p |A_{b, p^k}| \sim \frac{\pi}{2} k^2 / r$ for $p \mid b$) and linear truncation ($\log_p |A'_{b, p^k}| \sim k^3 / (3(r')^2)$ for $p \mid (b - 1)$).

2. **Productive Separation of $A_{b, p^k}$ and Dual Observability Quotients $V_{b, m}$:** Keeping the coordinate-aligned quotient $A_{b, p^k}$ distinct from the Pontryagin-dual observability quotient $V_{b, m} = \mathrm{Hom}_{\mathbb{Z}/m\mathbb{Z}}(\mathcal{O}_{b, m}, \mathbb{Z}/m\mathbb{Z}) \cong \mathcal{J}_m / \mathcal{O}_{b, m}^\perp$ (rigorously justified via self-injectivity of the Frobenius ring $\mathbb{Z}/m\mathbb{Z}$) unifies all three $p$-adic parameter regimes under one algebraic mechanism. Independent Dual-HNF pullback computations reproduce every reported value of $N_k$, $\log_p |A|$, $\log_p |\mathcal{B}|$, and $\log_p |V|$ across all $13$ rows of the benchmark table. The framework rigorously recovers the coprime $L \nmid b(b - 1)$ no-bubble theorem, establishes the sharp bubble-exclusion strip $0 \le q < \lceil k/r' \rceil$ for $p \mid (b - 1)$, proves unconditional rationality of $\mu(b, p^k)$ for $p \mid b$, and treats composite moduli via CRT-coupled absorption on the diagonal product automaton without assuming independence.

3. **Genuine Structural Explanation of the $(2, 8)$ Anomaly and the $b \equiv 2 \pmod 4$ Obstruction Tower (Theorems 3–4 and Corollary):** Deriving the arithmetic selection rule $v_p(\binom{b}{2}) = r - \mathbf{1}_{p = 2}$ that isolates $b \equiv 2 \pmod 4$ turns the empirical $17/40$ bubble share at $(2, 8)$ into an instance of a general $2$-adic obstruction mechanism. Independent algebraic and computational checks confirm:
   - Theorems 3 and 4 on $K_k(A)$ (invariance and bubble annihilation of the deformed $\mathbb{F}_2$-functional $\Phi_k$ for all $b \equiv 2 \pmod 4, k \ge 3$, explaining why bare $t(2, 2)$ breaks at $k = 5$), the uniqueness of the common left $1$-eigenvector on $K_k(A)$ for $b = 2, k \le 13$, and the $\mathrm{Ext}^1_{\mathbb{Z}}$ splitting dichotomy of $Q_k(A)$ between $k = 3$ and $k \ge 4$.
   - The core $(2, 8)$ resolution: all $2^{19}$ states of $A_{2, 4}$ reach $0$, $K_3(V)$ has exactly two closed SCCs ($\{0\}$ and a $151$-state trap on $\Phi_3 = 1$), all four affine $\mathbb{F}_2$-cocycle identities hold on $A_{2, 8}$, and solving the $6{,}888$-state $V_{2, 4} \times \mathbb{F}_2$ absorption system yields $\mu(2, 8) = 0.425000000000000 = 17/40$ (verified numerically to $15$ digits; exact rational elimination was not independently run).
   - Annihilating matrix words $w_3^3$ on $A_{3, 27}$ and $w_4^5$ on $A_{4, 32}$, proving $\mu(3, 27) = \mu(4, 32) = 1$, and depth-$3$ reachability of $(0, 0)$ and $(0, 1)$ in $Q_3(6)$ and $Q_3(10)$.

4. **Rigorous Hausdorff Dimension of Conant's Gasket and Spectral Invariance:** Invoking Mauldin–Williams (1988) and Theorem A of Block Gorman–Schulz (2022) on the sink-free transient subgraph $S_{\mathrm{trans}} \subset V_{b, p^k}$ yields exact Hausdorff dimensions grounded in primary literature. Independent eigenvalue and SCC computations reproduce the $12$-digit spectral radii and Hausdorff dimensions for $(2, 2)$, $(2, 4)$, $(3, 3)$, and $(5, 5)$, confirm spectral invariance $\rho(A_{\mathrm{trans}}(2, 4)) = \rho(A_{\mathrm{trans}}(2, 2)) \approx 3.849376920744$ ($\dim_H \approx 1.944624942924$, including the $34$-state fiber SCC), and verify the exact match to the dominant reciprocal root of OEIS A328078 / A328080.

5. **Effective Numerical Reduction for $(2, 16)$ and Validated Cross-Domain Generalizations:**
   - The $37$-bit halving-cascade quotient $A_{2, 16} / 4 A_{2, 16}$ is independently verified to be algebraically closed, to contain $117{,}784$ reachable states from $s_0$, and to converge via sparse iterative solution ($\sim 2$ seconds on a single CPU core) to an absorption probability of $0.213878726277$, matching the baseline figure $0.2138787$ in `co-scientist-brief.md` to $7$ decimal places. Moreover, executing the proposal's own open finite check on $\mathcal{B}_{2, 16}$ ($1{,}024$ states) confirms that $\{0\}$ is indeed its unique closed SCC.
   - The factored $2 \times 2$ and $d \times d$ matrix $b$-Mahler equations and Cartier-section identification are independently verified symbolically and against direct grid simulations, as are the $d \ge 3$ Model A $(d - 1)$-divisibility collapse (all reported quiet-cell fractions at $(4, 2, 3), (3, 3, 2), (4, 2, 6), (4, 2, 9)$) and Model B persistence at $(4, 2, 3)$.

*(Verification boundary note: Several larger computational artifacts reported in the proposal—including full reachable state counts for $(2, 8)$ [$743{,}748 / 739{,}032$], $(3, 9)$ [$46{,}943 / 25{,}909$], $(6, 4)$ [$54{,}016$], $Q_3(6)$ [$108{,}032$], and $Q_4(A)$ [$\sim 1.48 \times 10^6$]; exhaustive SCC decompositions on $K_4(V)$ and $K_3(V)$ for $(3, 27)$; and the $2$-adic SNF coinvariant collapse for $k \in \{3, 4, 5, 6\}$—were not independently re-executed and remain unverified.)*

---

## Prioritized Issues

### [CRITICAL]
No critical flaws found.

### [MAJOR]

1. **False Surjectivity Claim for $\mathcal{B}_{2, 2^k} \twoheadrightarrow \mathcal{B}_{2, 2^{k-1}}$ ($k = 4, 5, 6$) and Unbridged Descent of $\Phi_k$ to $K_k(V)$**
   - In the snake-lemma paragraph relating $K_k(A)$ and $K_k(V)$, the proposal claims that $\mathcal{B}_{b, 2^k} \twoheadrightarrow \mathcal{B}_{b, 2^{k-1}}$ is surjective "(verified at $b = 2$ through $k \le 6$)." Independent exact modular HNF computation (which reproduces the proposal's own values of $N_k$, $\log_2 |A|$, $\log_2 |\mathcal{B}|$, and $\log_2 |V|$) contradicts this claim: surjectivity holds for $k = 2, 3$ but **fails for $k = 4, 5, 6$**, with cokernel $\mathcal{B}_{2, 2^{k-1}} / \pi_k(\mathcal{B}_{2, 2^k})$ of order $4, 8, 8$ respectively ($\log_2 |K_k(A)/B_k(A)| = 15, 16, 16$ versus $\log_2 |K_k(V)| = 17, 19, 19$).
   - Consequently, for $k \ge 4$ at $b = 2$, Theorem 4 and the snake lemma only descend $\Phi_k$ to the proper subgroup $K_k(A)/B_k(A) \subsetneq K_k(V)$ of index $4, 8, 8$, leaving Item 4's claim that $\Phi_4$ acts on all of $K_4(V)$ ($2^{17} = 131{,}072$ states) algebraically unbridged (even though direct computation confirms that a unique common invariant functional does exist on $K_4(V)$ and $K_5(V)$). In addition, the snake-lemma paragraph erroneously conditions both the elementary abelian structure of $K_k(V)$ and its dimension formula $N_k - (\log_2 |\mathcal{B}_{b, 2^k}| - \log_2 |\mathcal{B}_{b, 2^{k-1}}|)$ on surjectivity, whereas both hold unconditionally from exactness and $2\mathcal{O}_{b, 2^k} = \iota(\mathcal{O}_{b, 2^{k-1}})$.

2. **HPC-Scale Bottleneck for Exact Rational Extraction of $\mu(2, 16)$ and $\mu(6, 8)$**
   - While iterative floating-point verification of $\mu(2, 16) \approx 0.2138787$ on the $37$-bit cascade is fast on a laptop, Conjectures 1 and 2 (and Item 4) propose recovering *exact* rational fractions for $\mu(2, 16)$ ($117{,}784$ states) and $\mu(6, 8)$ ($108{,}032$ states, $3.89 \times 10^6$ edges) via multi-modular Krylov/Wiedemann solves with CRT and rational reconstruction without accounting for rational height blowup.
   - Independent SCC decomposition of the $111{,}611$-state transient subgraph of $A_{2, 16} / 4 A_{2, 16}$ reveals a single giant non-symmetric SCC of $105{,}520$ states, and continued-fraction analysis of $0.213878726277$ finds no rational with denominator $\le 10^7$ matching to $10^{-14}$. Without small-denominator cancellation, Hadamard bounds on $|\det(4I - W)|$ reach $\sim 10^5$ decimal digits; reconstructing fractions of $10^4$–$10^5$ bits requires hundreds to thousands of $64$-bit prime Wiedemann solves ($\sim 10^{11}$–$8 \times 10^{11}$ modular operations per prime), pushing exact rational recovery into hundreds to thousands of HPC CPU-hours.

3. **Super-Exponential State-Space Explosion and Analytical Gap for Universal Infinite-Family Conjectures**
   - Conjectures 1–3 assert universal properties across infinite families ($b \equiv 2 \pmod 4$, all $k \ge 3$ at $b = 2$, and all odd prime powers $p^k$) without supplying a uniform analytical mechanism (such as parametrized annihilating words or ergodic bounds), and the framework does not yet determine $\lim_{k \to \infty} \mu(2, 2^k)$ or a closed-form share law for $m = 2^k$.
   - While the near-term finite benchmarks at $(2, 16)$, $(3, 9)$, $(5, 25)$, and $(6, 8)$ are workstation-tractable, Theorem 1's scaling $N_k \sim \pi k / r$ causes exhaustive kernel falsification tests to explode immediately beyond those points: $|K_5(A)| = 2^{26} \approx 6.7 \times 10^7$ and $|K_6(A)| = 2^{32} \approx 4.3 \times 10^9$ at $b = 2$, while odd-prime kernels reach $7^8 \approx 5.8 \times 10^6$ states at $(7, 49)$ and $5^{12} \approx 2.4 \times 10^8$ states at $(5, 125)$.

### [MINOR]

1. **Internal Contradiction on the Stage-2 $A_{2, 8} \bmod 2$ State Space and Unexplained Transient Count in the $(2, 16)$ Cascade**
   - Item 4 states that halved states $y \in A_{2, 8}$ evolve "in the $510$-state $A_{2, 8} \bmod 2$ quotient," whereas Conjecture 2 cites "$128$ states with unit survival probability" in $A_{2, 8} \bmod 2$. Independent computation shows that the full quotient $A_{2, 8} / 2 A_{2, 8} \cong \mathbb{F}_2^{15}$ has $32{,}768$ states (with $128$ unit-survival states), while its $s_0$-reachable component has $510$ states (with only $13$ unit-survival states). Moreover, Stage 1 of $A_{2, 16} / 4 A_{2, 16}$ reaches $1{,}156 > 510$ distinct $0 \bmod 2$ states, proving halved $(2, 16)$ trajectories leave the $510$-state component.
   - Independent BFS of $A_{2, 16} / 4 A_{2, 16}$ matches the total $117{,}784$ reachable states, but yields $111{,}611$ transient states able to reach $0$ (and $117{,}764$ non-closed states), while Stage-1 BFS stopping at $0 \bmod 2$ yields $117{,}736$ states—disagreeing with the stated "$115{,}372$ transient" count due to an unspecified stage-boundary convention. Item 4 also places a conditional equivalence (dependent on $\mathcal{B}_{2, 16}$ having $\{0\}$ as its unique closed SCC, deferred to Conjecture 2) inside "Key resolved findings," and conflates precision exponents $\tilde{w}_g \in \{1, 2\}$ with moduli ("precision $4$" and "precision $2$").

2. **Localized Algebraic Inaccuracy in Explaining the Brief's Mod-$2$ Rule via $2 V_{2, 4}$**
   - Item 1 states that membership in the $64$-state forward-closed subgroup $2 V_{2, 4}$ locks $\Phi = 4(X + 1)Y^2 T_0 \pmod 8$ to "$4 X^2 Y^2 P \pmod 8$ before $K_3$ is reached." Expanding $\Phi = 4(P(2, 2) + R(1, 2) + P(1, 2) + R(0, 2)) \pmod 8$, $2 V_{2, 4}$ annihilates $4 P(1, 2)$ and $4 R(0, 2)$, but $R(1, 2) = X Y^2 R$ has deficit $d_R(1, 2) = 2$ and precision $0$ in $A_{2, 4}$, so it is invisible to $2 V_{2, 4}$. Thus $2 V_{2, 4}$ locks $\Phi$ to $4(X^2 Y^2 P + X Y^2 R) \pmod 8$, not $4 X^2 Y^2 P \pmod 8$.

3. **False Intermediate Telescoping Identity in the Proof Sketch of Theorem 4**
   - For $u = e^*_{P(1, 2)} + t(2, 2)$ and $L = M_{0, 1}^*$, the proof sketch claims that the $e^*_{P(1, c)}$ ($c \ge 2$) terms telescope in $(L + I)(u)$ onto $\sum_{c \ge 2,\, 1 + \binom{c}{2} < k} t(2, c)$ modulo the nilpotent subspace $U_k$. Direct evaluation yields $(L + I)(u) = e^*_{P(1, 3)} + t(2, 2) + t(3, 2) + t(3, 3)$: the $e^*_{P(1, 3)}$ term does not cancel in $(L + I)(u)$, and no $c \ge 3$ terms $t(2, c)$ appear until $L^m$ is iterated. (Theorem 4 itself and $L^m((L + I)(u)) = \Phi_k \in \mathrm{obs}_k$ remain valid.)

4. **Internal Table Contradiction Between $(4, 16)$ and $(4, 32)$**
   - The verified invariants table lists the bubble share for $(4, 16)$ as "open" while listing $(4, 32)$ as "$1$ (exact)" (backed by $M_{w_4}^5 = 0$ on $A_{4, 32}$). Because every modulo-$32$ bubble is a modulo-$16$ bubble, $\mu(4, 32) = 1$ logically forces $\mu(4, 16) = 1$.

5. **Incomplete Falsification Criteria in Conjectures 1 and 3**
   - In Conjecture 1, reaching $(0, 1) \in Q_3(A)$ from $s_0$ establishes only $\mu(b, 8) < 1$ (entering the trap $\{\Phi_3 = 1\}$), not $\mu(b, 8) > 0$; establishing $\mu(b, 8) \in (0, 1)$ additionally requires reaching a bubble state in $A_{b, 8}$, and the stated falsification criterion tests only $\mu(b, 8) < 1$.
   - In Conjecture 3, the falsification criterion for framed $\mu(5, 25) = 1$ ("falsified if any nonzero closed SCC exists" in $\ker(V_{5, 25} \to V_{5, 5})$) omits reachability from the framed root $s_0$; an unreachable nonzero closed SCC in the kernel would not falsify $\mu(5, 25) = 1$ on the framed page.

6. **Proof-Sketch Omissions and Undefined Symbols in the $d \ge 3$ Cubical Section**
   - In Model A ($L \nmid b(b - 1)(d - 1)$), the general-$d$ differencing identity $\Delta_{e_{d-2}} \cdots \Delta_{e_1} C_{d-1} = C_1$ is cited only as symbolically verified for $d \in \{3, 4, 5\}$ without a general-$d$ proof, and the $(d - 2)$-step recursive dimension descent across $x_d = 0, \dots, x_2 = 0$ (including invariance of $S_d|_{x_d = 0}$) is compressed into a single word. In Model B, the sketch omits the intermediate 1D lift steps ($s = 0$, coefficient $b^{j+1} \not\equiv 0 \pmod L$) needed to pass $X_d^{j+1}$ cyclically through $S_2 \to \dots \to S_d$ for $d \ge 3$. Several operators and symbols ($\Delta_{e_k}, X_d, e_k, f_j(p_1, 0, \dots, 0)$) are also used without formal definition. (Both underlying $d \ge 3$ theorems are mathematically valid.)

7. **Localized Technical, Scope, and Attribution Inaccuracies**
   - *Incorrect pole-scaling exponent for bare Cartier pullback:* The text asserts that when $p \mid b$, Cartier pullback of $(1 - z)^{-j}$ multiplies by $b^j$. Symbolic computation shows $\Lambda_{b, f_0}((1 - z)^{-j})$ has leading coefficient $b^{j - 1}$ (e.g., $1$ for $j = 1$); the factor $b^j$ arises only on $\Lambda_{b, f_0}(\Phi_b(z)(1 - z)^{-j})$ via $\Phi_b(1) = b$.
   - *Overstated minimality of Regime 2 counterexamples:* Under the stated hypothesis requiring only a nonzero top edge ($h(p_0, 0) \not\equiv 0 \pmod p$), direct grid simulation confirms that $(0, 1)$ already bubbles for $(3, 2)$ and $(0, 2)$ already bubbles for $(3, 4)$; the claimed minimal cells $(1, 1)$ and $(2, 2)$ are minimal only under an unstated additional requirement that the left edge $v(0, q_0) \not\equiv 0 \pmod p$ is also nonzero.
   - *Overly broad $\mathbb{Z}_p$ scope for $2$-torsion in $\mathrm{Ext}^1_R$:* Claiming $\mathrm{Ext}^1_R(\mathcal{F}_R / \mathcal{O}_{2, R}, R) \neq 0$ over "$R = \mathbb{Z}$ or $\mathbb{Z}_p$" due to $2$-torsion fails for $R = \mathbb{Z}_p$ at any odd prime $p$, where $2$ is a unit and $\mathcal{F}_{\mathbb{Z}_p} / \mathcal{O}_{2, \mathbb{Z}_p}$ has no $2$-torsion. (More broadly, the commutative-ring $\mathrm{Ext}^1_R$ and profinite $\mathbb{Z}_p$-limit subsection is descriptive and yields no quantitative dynamical invariant beyond finite-level monotonicity.)
   - *Missing left-eigenspace qualifier:* The text states that "the common $1$-eigenspace of $\{M_{e, f}\}$ has dimension $1$ on $K_3(A)$ for $(2, 8)$ and $(6, 8)$" without specifying *left* eigenspace ($M_{e, f}^T$ on $K_3(A)^*$); the common *right* $1$-eigenspace has dimension $0$.
   - *Loose literature attribution:* Grouping Christol–Salon with Denef–Lipshitz and Rowland–Yassawi as establishing $p$-automaticity *modulo $p^k$* overstates Christol (1979) and Salon (1986, 1987), which apply over finite fields $\mathbb{F}_q$ (modulo $p$).

8. **Minor Notational, Expositional, and Diagram Imprecisions**
   - *Symbol collision and undefined morphisms:* $\Phi_k$ denotes both the universal $\mathbb{F}_2$-invariant in $K_k(A)^*$ and the polynomial $\Phi_k(z) = (1 - z^k)/(1 - z)$ in the $b$-Mahler equation; the bivariate Cartier operator $\Lambda_{b, e_0}^x \Lambda_{b, f_0}^y$, the Monna map, and the reduction morphism from direct-sum $\mathcal{J}$ to direct-product $\mathcal{J}_m$ are referenced without explicit definitions.
   - *Minor proof-sketch imprecisions in Section 1:* Theorem 1's minimality sketch inverts indices in "$\tilde{w}_P(a, 0) \mapsto \tilde{w}_P(a + 1, 0) - ra$" (and similarly for $(a+1, c+1)$) and omits why $s = 1$ terms do not violate closure at $p = 2$ (which holds because $s = 1$ axes carry zero shift); deriving the closed-form $c_i$ for all $j \ge 0$ from $g_s(d)$ overlooks the negative lower binomial index $j - 1 = -1$ at $j = 0$.
   - *Overview flowchart and automaticity/dimension caveats:* The overview Mermaid flowchart presents Conjectures 1 and 3 as unqualified outcomes under $p \mid b$ and omits the $b \equiv 2 \pmod 4,\; k \in \{1, 2\}$ cases; the text compresses outward-growing lattice $[b, b]$-automaticity (via $M_{0, 0}(s_0) = s_0$) with inward-refined unit-square $\omega$-automaton recognition, and leaves the geometric role of the $\log_b \rho(A_{\mathrm{trans}}) > 1$ threshold (dominating the dimension-$1$ $b$-adic grid skeleton) unexplained.

## Individual Reviews

### Reason for Winning

The reference idea was consistently judged stronger than the competing proposals for the following reasons:

1. **Universal Algebraic Proofs Instead of Empirical Extrapolations or Broken Deductions**
   - Where competing proposals relied on small-$k$ computational checks, heuristics, or flawed analytical arguments (such as invalid deductions against $\mathbb{Z}/4\mathbb{Z}$- or $\mathbb{Z}_2$-lifts, refuted all-even-base trapping conjectures, or false mod-$2$ reductions), the reference idea establishes universal, proved structure:
     - Exact closed-form subdivision coefficients $c_i(b, j, s, f_0)$.
     - Universal closure and minimality of the coordinate-aligned jet quotients $A_{b, p^k}$ (quadratic precision for $p \mid b$) and $A'_{b, p^k}$ (linear precision for $p \mid (b-1)$) (Theorems 1 and 2).
     - The exact arithmetic selection rule $v_p(\binom{b}{2}) = r - \mathbf{1}_{p=2}$ isolating $b \equiv 2 \pmod 4$.
     - Universal deformed $\mathbb{F}_2$-invariants $\Phi_k$, universal bubble annihilation, and the $\mathrm{Ext}^1_{\mathbb{Z}}$ splitting dichotomy ($k=3$ split vs. $k \ge 4$ non-split) for all $b \equiv 2 \pmod 4$ and $k \ge 3$ (Theorems 3, 4, and Extension Corollary).
   - It also proves the sharp bubble-exclusion strip $0 \le q < \lceil k/r' \rceil$ in the $p \mid (b-1)$ regime and settles $\mu(3, 27) = \mu(4, 32) = 1$ using explicit annihilating matrix words.

2. **A Tractable, Verified Reduction for the $(2, 16)$ Benchmark**
   - By exploiting $2 A_{2, 16} \cong A_{2, 8}$ and $\mu(2, 4) = 1$, the reference idea compresses the $(2, 16)$ problem to a $37$-bit two-stage halving cascade ($A_{2, 16} / 4 A_{2, 16}$) with $117{,}784$ reachable states.
   - This reduction is $6\times$ to $12\times$ smaller than the $739{,}032$-state or $\sim 1.48 \times 10^6$-state systems that stalled competing proposals, and sparse iteration reproduces the baseline share $0.213878726277$ in seconds on a single CPU core, with its sole finite prerequisite ($\{0\}$ being the unique closed SCC in $\mathcal{B}_{2, 16}$) directly verifiable.

3. **Full-Scope Engagement and Rigorous Cross-Disciplinary Bridges**
   - Rather than stopping at 2D finite-group quotients, the reference idea delivers verified connections across the full scope of the research goal:
     - **Fractal geometry:** Connects the transient subgraph of $V_{b, p^k}$ to Mauldin–Williams and Block Gorman–Schulz GD-IFS theory, computing exact Hausdorff dimensions ($\dim_H \approx 1.94462494$ for Conant's gasket, matching OEIS A328078/A328080) and establishing $(2, 2)/(2, 4)$ spectral invariance.
     - **Mahler equations and automaticity:** Formulates the exact factored $2 \times 2$ matrix $b$-Mahler equation and Cartier-section correspondence, accurately distinguishing its top-down MSD-first automaticity (valid for composite bases like $b=6$) from classical Christol–Salon–Denef–Lipshitz and Rowland–Yassawi theorems.
     - **Higher-dimensional ($d \ge 3$) cubical generalizations:** Uncovers the bifurcation between Model A (all-crossings) and Model B (cyclic crossings), revealing a $(d-1)$-divisibility collapse in Model A (with minimal coprime counterexamples at $(4, 2, 3)$ and $(3, 3, 2)$) versus unconditional persistence in Model B.
     - **Composite moduli:** Handles composite $m$ via coupled diagonal absorption and Fréchet bounds without assuming independence across prime-power factors.

4. **Scientific Discipline and Contained Errors**
   - Unlike competitors that overclaimed asymptotic decay ($\lim_{k \to \infty} \mu(2, 2^k) = 0$) or relied on non-falsifiable/contradictory claims, the reference idea explicitly refrains from conjecturing $\mu_\infty(2, 2) = 0$ after its own linear solves on $A_{2, 8} \bmod 2$ revealed $128$ unit-survival states visited by $4.16\%$ of halved $(2, 16)$ trajectories.
   - Its primary mathematical error—a false surjectivity claim for $\mathcal{B}_{2, 2^k} \twoheadrightarrow \mathcal{B}_{2, 2^{k-1}}$ at $k = 4, 5, 6$—is localized to the snake-lemma bridge between $K_k(A)$ and $K_k(V)$ and leaves Theorems 1–4, the $(2, 8)$ resolution, and the $(2, 16)$ halving cascade intact.

## How this idea was made

**Derived from:**

- p-Adic Jet Trichotomy and Coordinate-Aligned Quotients Explain Conant Gasket Bubble Shares (`encouraging-cinder-bluebird`): `cosci/run-1/high-potential/p-adic-jet-trichotomy-and-coordinate-aligned-quotients-expla-f1a5f0c3.md`
- Local Jet-Space Quotients and p-Adic Trichotomy Reveal Conant Gasket Bubble Shares (`vibrant-ink-herring`): `cosci/run-1/abandoned/local-jet-space-quotients-and-p-adic-trichotomy-reveal-conan-6f7c2f67.md`

**Ideas derived from this one:**

- Localizing Ray-Crossing Operators via P-Adic Jet Filtrations (`principled-ivy-harrier`): `cosci/run-1/high-potential/localizing-ray-crossing-operators-via-p-adic-jet-filtrations-07661568.md`
- Use Local Jet Spaces and p-Adic Filtrations to Analyze Ray-Crossing Dynamics (`courteous-snowy-wasp`): `cosci/run-1/high-potential/use-local-jet-spaces-and-p-adic-filtrations-to-analyze-ray-c-33906d6e.md`
- Analyze Conant Gaskets Using Local Jet Linearization and p-Adic Trichotomy (`quiet-chrome-gecko`): `cosci/run-1/high-potential/analyze-conant-gaskets-using-local-jet-linearization-and-p-a-7c434f8a.md`

## References
<!-- citation_style: ieee -->

[141] S. Verma, [**Hausdorff dimension and infinitesimal similitudes on complete metric spaces**](https://arxiv.org/abs/2101.07520), *arxiv.org*, 2021.

[159] E. Rowland and R. Yassawi, [**Algebraic power series and their automatic complexity II: modulo prime powers**](https://arxiv.org/abs/2408.00750), *arxiv.org*, 2024.

[164] E. Charlier, T. Karki, and M. Rigo, [**Multidimensional Generalized Automatic Sequences and Shape-symmetric   Morphic Words**](https://arxiv.org/abs/0907.0615), *arxiv.org*, 2009.

[170] B. Adamczewski, A. Bostan, and X. Caruso, [**A sharper multivariate Christol's theorem with applications to diagonals and Hadamard products**](https://arxiv.org/abs/2306.02640), *arxiv.org*, 2023.

[173] C. Wang, [**Expansions in completions of global function fields**](https://arxiv.org/abs/2404.09175), *arxiv.org*, 2024.

[301] A. B. Gorman and C. Schulz, [**Fractal dimensions of $k$-automatic sets**](https://arxiv.org/abs/2205.02915), *arxiv.org*, 2022.

[428] J. Evans, [**The Entropy and Hausdorff Dimension of self-similar sets**](https://arxiv.org/abs/2012.00177), *arxiv.org*, 2020.

[430] S. Kaliszewski, A. Morgan, and J. Quigg, [**Ionescu's theorem for higher rank graphs**](https://arxiv.org/abs/1405.5922), *arxiv.org*, 2014.

[499] C. Heuberger and D. Krenn, [**Asymptotic Analysis of Regular Sequences**](https://www.ncbi.nlm.nih.gov/pmc/articles/PMC7004440/), *Algorithmica*, 2018. 10.1007/s00453-019-00631-3

[521] L. Schaeffer and J. Shallit, [**The Critical Exponent is Computable for Automatic Sequences**](https://arxiv.org/abs/1104.2303), *arxiv.org*, 2011. 10.4204/EPTCS.63.29

[650] F. Durand, [**Decidability of the HD0L ultimate periodicity problem**](https://arxiv.org/abs/1111.3268), *arxiv.org*, 2011.

[651] [**multidimensional generalized automatic sequences and shape-symmetric morphic words - ORBi**](https://orbi.uliege.be/bitstream/2268/125824/1/ckr-final-20090114-AutoMathA.pdf), *uliege.be*.

[652] J.-M. Zhang, J. Chen, Y. Guo, and Z. Wen, [**Morphisms on infinite alphabets, countable states automata and regular   sequences**](https://arxiv.org/abs/1610.03971), *arxiv.org*, 2016. 10.1016/j.chaos.2017.04.018

[653] M. Shi, [**MacWilliams Type identities for $m$-spotty Rosenbloom-Tsfasman weight   enumerators over finite commutative Frobenius rings**](https://arxiv.org/abs/1307.2555), *arxiv.org*, 2013.

[654] M. Shi, [**MacWilliams type identities for some new $m$-spotty weight enumerators   over finite commutative Frobenius rings**](https://arxiv.org/abs/1307.1786), *arxiv.org*, 2013.

