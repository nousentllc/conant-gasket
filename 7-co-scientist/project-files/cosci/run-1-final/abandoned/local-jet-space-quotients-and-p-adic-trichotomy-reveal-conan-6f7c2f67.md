# Local Jet-Space Quotients and p-Adic Trichotomy Reveal Conant Gasket Bubble Shares

**Goal:** Abstract & Intersectional Structure of the Conant Gasket
**Status:** HIGH POTENTIAL
**Review score:** 4.0 / 5
**Tournament record:** 17 won, 6 lost, 9 drawn of 32
**Generated on:** December 31, 2026

---

> ### Agent Insights
>
> The evaluation confirms the validity of the core mathematical framework, local jet-space formulation, and finite-level invariants, successfully addressing several baseline parameter anomalies through careful algebraic and valuation analyses. Independent checks validate the rational bubble shares and structural reduction mechanisms. Nevertheless, important scaling and proof limitations remain. Certain congruence-cascade reductions rely on unproved state equivalences rather than complete derivations, and substantial state-space growth restricts exhaustive verification beyond moderate parameter bounds. Furthermore, extending specific single-parameter observations to broader dimensional or prime-power regimes requires deeper analytical treatment rather than reliance on finite-state enumeration alone. Addressing these computational and theoretical gaps will be essential for resolving remaining open conjectures and establishing full asymptotic behavior.

## Abstract

The proposal lifts the $(b, m)$ ray-crossing operator onto a prefix-sum jet space and its dual observability quotient $V_{b, m}$, establishing an exact $p$-adic valuation trichotomy for prime-power moduli $m = p^k$: infinite observability and arbitrary-boundary no-bubble rigidity when $p \nmid b(b-1)$; linear jet truncation with an $SL_2$ shear cocycle and a sharp bubble-exclusion strip of width $\lceil k / v_p(b-1) \rceil$ when $p \mid (b-1)$; and quadratic finite truncation when $p \mid b$, which guarantees rational bubble shares via finite-state Markov absorption and yields an exact graph-directed IFS Hausdorff dimension $\log_b \rho(A_{\mathrm{trans}})$ for the non-bubble fractal (verified at $\dim_H \approx 1.94462$ for $(2, 2)$ and $(2, 4)$). Within the $p \mid b$ regime, a $2$-adic valuation drop in the linear child-index lift coefficients creates a selective $b \equiv 2 \pmod 4$ mechanism for parity-freezing traps, yielding an exact $\mathbb{F}_2$-cocycle proof of $\mu(2, 8) = 17/40$, a $117{,}784$-state non-split congruence cascade for computing $\mu(2, 16)$, and higher-order deformed kernel invariants for $k \ge 5$, in contrast to verified unit bubble shares at $(3, 3), (3, 9), (3, 27), (5, 5)$, and $(4, 32)$. Finally, the framework translates the operator into factored multivariate $b$-Mahler equations and Cartier section automata, analyzes profinite $\mathbb{Z}_p$-limits, generalizes to $d \ge 3$ cubical grids—uncovering a bifurcation between an all-crossings rule (with full-bubble collapse whenever $m \mid (d-1)$) and a cyclic rule preserving unconditional persistence—and proposes concrete computational tests to verify $\mu(2, 16)$, universal $b \equiv 2 \pmod 4$ trapping at $m = 8$, and unit bubble shares with spectral invariance across odd primes.

## Attributes

| Attribute | Value |
|---|---|
| Mathematical Framework | p-adic Dynamics |
| Evidence Strength | 4 |
| Correctness | 4 |
| Novelty | 4 |
| Feasibility | 3 |

## Core Hypothesis and Innovations

### 1. Local Jet-Space Substitution, Observability Quotients, and the \(p\)-Adic Valuation Trichotomy

```mermaid
flowchart TD
    A["Global (b, m) ray-crossing operator"] --> B["Lift to prefix-sum jet space J"]
    B --> C["Local linear maps M(e,f) and observability quotient V(b,m)"]
    C -->|"p nmid b(b-1)"| D["Infinite O(b,p): arbitrary-boundary no-bubble rigidity"]
    C -->|"p | (b-1), r = v_p(b-1)"| E["Linear truncation at order ceil(k/r); SL2 shear mod p^r"]
    E --> F["No framed bubbles; sharp exclusion strip q < ceil(k/r)"]
    C -->|"p | b, r = v_p(b)"| G["Quadratic truncation: finite V(b,p^k), rational bubble shares"]
    G -->|"b not = 2 (mod 4)"| H["No parity-freezing self-coupling; share = 1, dim_H = log_b(rho)"]
    G -->|"b = 2 (mod 4), k >= 3"| I["Kernel invariant Phi: non-bubble trap, rational share < 1"]
```

#### Baseline Recurrence and Binomial Lift
In the planar construction of `co-scientist-brief.md`, fixing integers \(b \ge 2\) and \(m \ge 2\), the cumulative top-edge and left-edge sums \((P, R)\) in \(\mathbb{Z}/m\mathbb{Z}\) evolve from level \(n\) to level \(n + 1\) at child \((bp + e, bq + f)\) (\(0 \le e, f < b\)) via
\[
R'(bp + e, bq + f) = T_e(p, q) = R(p, q) + B(XP)(p, q) + e P(p, q),
\]
\[
P'(bp + e, bq + f) = P(p, q) + B(Y T_e)(p, q) + f T_e(p, q),
\]
where \(B = b - 1\) and \(X, Y\) are strict prefix sums along rows and columns. A cell is a bubble if and only if \(P = 0\) and \(T_e = 0\) for all \(e\) in it and all its descendants. Since \(T_e = T_0 + e P\), visibility at a cell is determined by the two linear functionals \(P\) and \(T_0 = R + B XP\).

By the one-dimensional polynomial-lift lemma in `co-scientist-brief.md`, for any sequence \(F\) at level \(n\) and \(s \in \{0, 1\}\), setting \(G(bk + f) = \binom{f}{s} F(k)\) gives, for every \(j \ge 1\),
\[
(Y^j G)(bq + f_0) = \sum_{i=0}^{j} c_i(b, j, s, f_0)\, (Y^i F)(q),
\]
with integer coefficients \(c_i\) depending only on \((b, j, s, f_0)\) (and convention \(c_0(b, 0, s, f_0) = \binom{f_0}{s}\)). The brief establishes the leading coefficient \(c_j(b, j, 0, f_0) = b^j\); directly from its polynomial-degree proof, summing \(\binom{f}{1} = f\) over \(0 \le f < b\) yields the complementary \(s = 1\) leading coefficient \(c_j(b, j, 1, f_0) = \binom{b}{2} b^{j-1}\). Both the baseline recurrence and this lift lemma hold unchanged along the top and left boundaries (\(p = 0\) or \(q = 0\)), because strict prefix sums over empty index sets vanish there.

#### Exact Local Substitution and Dual Observability Quotient
Expanding \(R'\) and \(P'\) in the binomial basis \(\binom{e}{s_x}\binom{f}{s_y}\) (\(s_x, s_y \in \{0, 1\}\)) gives
\[
R'(bp + e, bq + f) = \binom{e}{0}\binom{f}{0}(R + B XP) + \binom{e}{1}\binom{f}{0} P,
\]
\[
P'(bp + e, bq + f) = \binom{e}{0}\binom{f}{0}(P + B YR + B^2 XYP) + \binom{e}{1}\binom{f}{0}(B YP) + \binom{e}{0}\binom{f}{1}(R + B XP) + \binom{e}{1}\binom{f}{1} P.
\]
Because the strict prefix-sum operators \(X'\) and \(Y'\) at level \(n + 1\) act independently along the two axes and commute, applying the 1D lift lemma in \(x\) and \(y\) expresses every iterated prefix sum \((X'^a Y'^c P')(bp + e_0, bq + f_0)\) and \((X'^a Y'^c R')(bp + e_0, bq + f_0)\) as an exact \(\mathbb{Z}\)-linear combination of \((X^i Y^j P)(p, q)\) and \((X^i Y^j R)(p, q)\) with \(i \le a + 1\) and \(j \le c + 1\).

Let \(\mathcal{J}_m = (\mathbb{Z}/m\mathbb{Z})^{\mathbb{N}^2 \times \{P, R\}}\) be the jet space of a cell, and let \(\mathcal{F}_m = \bigoplus_{\mathbb{N}^2 \times \{P, R\}} (\mathbb{Z}/m\mathbb{Z})\) be its finitely supported dual spanned by the coordinate functionals \(P_{a, c}(J) = X^a Y^c P\) and \(R_{a, c}(J) = X^a Y^c R\). The level transition defines \(b^2\) coordinate- and level-independent linear maps \(M_{e_0, f_0}: \mathcal{J}_m \to \mathcal{J}_m\) (\(0 \le e_0, f_0 < b\)), with dual pullbacks \(M_{e_0, f_0}^T: \mathcal{F}_m \to \mathcal{F}_m\).

Define the **observability submodule** \(\mathcal{O}_{b, m} \subseteq \mathcal{F}_m\) as the smallest \(\mathbb{Z}/m\mathbb{Z}\)-submodule containing \(P_{0, 0}\) and \(T_0 = R_{0, 0} + B P_{1, 0}\) that is closed under all \(M_{e_0, f_0}^T\), and set \(V_{b, m} = \mathrm{Hom}_{\mathbb{Z}/m\mathbb{Z}}(\mathcal{O}_{b, m}, \mathbb{Z}/m\mathbb{Z})\). Because \(\mathbb{Z}/m\mathbb{Z}\) is a self-injective (Frobenius) ring, the natural restriction map yields a canonical isomorphism \(V_{b, m} \cong \mathcal{J}_m / \mathcal{O}_{b, m}^\perp\) (even when \(\mathcal{O}_{b, m}\) has infinite rank). Consequently:
1. Every \(M_{e_0, f_0}\) descends to a well-defined linear map on \(V_{b, m}\).
2. A cell with state \(v \in V_{b, m}\) is a bubble if and only if \(\langle v, g \rangle = 0\) for all \(g \in \mathcal{O}_{b, m}\), i.e., if and only if \(v = 0 \in V_{b, m}\). Thus \(0\) is the unique bubble state.
3. For the framed unit square at level \(0\), the initial state \(s_0 \in V_{b, m}\) has \(P_{0, 0} = R_{0, 0} = 1\) and all higher prefix sums \(0\); moreover, \(M_{0, 0}(s_0) = s_0\).

By the Chinese Remainder Theorem, for composite \(m = \prod_i p_i^{k_i}\), the observability quotient decomposes as \(V_{b, m} \cong \prod_i V_{b, p_i^{k_i}}\), and a cell is a bubble modulo \(m\) if and only if it is simultaneously a bubble modulo every \(p_i^{k_i}\). Analyzing prime-power moduli \(m = p^k\) therefore suffices to determine bubble existence (in particular, no-bubble persistence modulo any prime factor \(L \mid m\) prevents bubbles modulo \(m\)). However, for quantitative bubble shares when multiple distinct primes divide both \(m\) and \(b\) (such as \(b = 6, m = 2^3 \cdot 3^3\)), the prime-power factors share the same child indices \((e, f)\) and must be tracked jointly on the product state space \(\prod_i V_{b, p_i^{k_i}}\).

#### The Three-Way \(p\)-Adic Valuation Trichotomy
In the binomial expansion of \(R'\) and \(P'\), every term that increases \(X\)-order (\(B XP\) in \(R'\), \(B^2 XYP\) and \(f B XP\) in \(P'\)) carries \(s_x = 0\), and every term that increases \(Y\)-order (\(B YR\), \(B^2 XYP\), and \(e B YP\) in \(P'\)) carries \(s_y = 0\). Increasing jet order along an axis from \(j\) to \(j + 1\) under \(M_{e, f}^T\) therefore always multiplies by \(c_j(b, j, 0, \cdot) = b^j\) together with a prefactor \(B\) (or \(B^2\) when increasing both axes simultaneously). Fixing a prime-power modulus \(m = p^k\), the \(p\)-adic valuations of \(b\) and \(B = b - 1\) split the dynamics into three exact regimes:

1. **Non-degenerate coprime base (\(p \nmid b(b - 1)\)):** Both \(b\) and \(B\) are units modulo \(p\), so \(B b^j \in (\mathbb{Z}/p\mathbb{Z})^\times\) for all \(j \ge 0\). Repeated pullbacks generate all \(Y^j P_{0, 0}\), making \(\mathcal{O}_{b, p}\) infinite-dimensional. Any modulo-\(p\) bubble at \((p_0, q_0)\) forces \(P(p_0, k) \equiv 0 \pmod p\) for all \(k \le q_0\), contradicting a nonzero top edge \(h(p_0, 0) \not\equiv 0 \pmod p\) and preventing bubbles modulo any multiple \(m\) of \(p\). Relaxing the top edge so that \(h(p_0, 0) \equiv 0 \pmod p\) permits initial jets in \(\mathcal{O}_{b, p}^\perp\) and hence modulo-\(p\) bubbles (which become modulo-\(m\) bubbles only if all other prime-power components of \(m\) also bubble).

2. **Degenerate coprime base (\(p \mid (b - 1)\), \(r = v_p(b - 1) \ge 1\)) and the sharp bubble-exclusion strip:**
   - When \(k \le r\), \(B \equiv 0 \pmod{p^k}\) eliminates all \(X\) and \(Y\) couplings, collapsing \(\mathcal{O}_{b, p^k}\) to the \(2\)-generator module \(\mathrm{span}(P_{0, 0}, R_{0, 0})\) acted on by the invertible \(SL_2(\mathbb{Z}/p^k\mathbb{Z})\) shear cocycle
     \[
     \begin{pmatrix} P' \\ R' \end{pmatrix} \equiv \begin{pmatrix} 1 + ef & f \\ e & 1 \end{pmatrix} \begin{pmatrix} P \\ R \end{pmatrix} \pmod{p^k}.
     \]
     Because \((P, R) = (1, 1) \not\equiv (0, 0) \pmod p\), the framed square never reaches \((0, 0)\) for any \(k \ge 1\) (or over \(\mathbb{Z}_p\)). Any cell with \((P, R) \equiv (0, 0) \pmod{p^k}\) is immediately a modulo-\(p^k\) bubble (and a modulo-\(m\) bubble if \(m = p^k\), though not if another prime factor of \(m\) stays nonzero).
   - When \(k > r\), every increase of total jet order \(a + c\) by \(\Delta\) multiplies by \(B^\Delta\) (of \(p\)-adic valuation \(\Delta r\)), whereas order-preserving terms carry unit coefficients \(b^a \equiv 1 \pmod p\). Consequently, all jet orders \(a + c \ge \lceil k/r \rceil\) decouple identically modulo \(p^k\), making \(\mathcal{O}_{b, p^k}\) and \(V_{b, p^k}\) finite for every \(k \ge 1\) (verified by backward valuation propagation for \((b, p, k) = (3, 2, 1..3)\), \((4, 3, 2)\), and \((5, 2, 2..3)\)).
   - **Sharp bubble-exclusion strip (deduced and verified):** Under arbitrary nonzero-top-edge starting pictures (\(h(p_0, 0) \not\equiv 0 \pmod p\)), finite-depth \(Y\)-induction through orders \(j < \lceil k/r \rceil\) proves that no cell in rows \(0 \le q < \lceil k/r \rceil\) can be a bubble modulo \(p^k\), whereas bubbles with nonzero top edge exist starting at row \(q = \lceil k/r \rceil\). Direct grid simulation verifies minimal nonzero-top-edge counterexamples at \((1, 1)\) for \((b, m) = (3, 2)\) (\(q = 1\)) and at \((2, 2)\) for \((b, m) = (3, 4)\) (\(q = 2\), where a \(k = 1\) bubble at \((1, 1)\) is destroyed by the nonlocal \(2 Y T_e\) flux). As \(k \to \infty\), the exclusion strip expands across all finite rows \(q \ge 0\), restoring the full arbitrary-boundary no-bubble theorem over \(\mathbb{Z}_p\).

3. **Divisible base (\(p \mid b\), \(r = v_p(b) \ge 1\)):**
   - **Uniform finite truncation:** Because every upward-coupling term multiplies by \(b^j\) along the axis whose order increases from \(j\) to \(j + 1\), setting \(K = \lceil k/r \rceil\) yields \(b^j \equiv 0 \pmod{p^k}\) for all \(j \ge K\). Since \(P_{0, 0}\) and \(T_0\) have initial jet order at most \(1\), no pullback can cross from order \(K\) to \(K + 1\) along either axis, bounding \(a, c \le K\) and proving unconditionally that \(\mathcal{O}_{b, p^k}\) and \(V_{b, p^k}\) are finite for every \(k \ge 1\) (and hence \(\mathcal{O}_{b, m}\) and \(V_{b, m}\) are finite whenever \(\mathrm{rad}(m) \mid b\)).
   - **Coordinate-aligned quadratic precision envelope:** Tracking the accumulated valuation deficit of stepping \((a, c) \to (a + 1, c)\) (cost \(r a\)) and \((a, c) \to (a, c + 1)\) (cost \(r c\)) yields the tighter coordinate-aligned finite abelian \(p\)-group quotient
     \[
     A_{b, p^k} = \bigoplus_{a, c \ge 0} \left( \mathbb{Z}/p^{w_P(a, c)}\mathbb{Z} \;\oplus\; \mathbb{Z}/p^{w_R(a, c)}\mathbb{Z} \right),
     \]
     \[
     w_P(a, c) = \max\!\left(0,\; k - r\left(\binom{a}{2} + \binom{c}{2}\right)\right), \qquad
     w_R(a, c) = \max\!\left(0,\; k - r\left(\binom{a + 1}{2} + \binom{c}{2}\right)\right).
     \]
     Direct breadth-first closure of all exact integer subdivision coefficients (including all non-leading terms \(u < a, v < c\) and \(s = 1\) terms) confirms closure and coordinate-aligned minimality of \(A_{b, p^k}\) across prime-power and composite bases up to \(k = 16\). Active generators lie in a quarter-disk of radius \(\sim \sqrt{2k/r}\), so the active generator count scales as \(N_k \sim \pi k / r\) and the ambient bit-length scales as \(\log_p |A_{b, p^k}| \sim \frac{\pi}{2} k^2 / r\). The minimal observability quotient \(V_{b, p^k}\) is a further (generally non-diagonal) quotient of \(A_{b, p^k}\).

#### Rational Bubble Shares and Exact GD-IFS Hausdorff Dimension
Whenever \(\mathrm{rad}(m) \mid b\), finiteness of \(V_{b, m}\) yields two exact geometric theorems:
- **Exact rationality of bubble shares:** Selecting a uniformly random point in \([0, 1]^2\) selects i.i.d. uniform child indices \((e_n, f_n) \in \{0, \dots, b - 1\}^2\), inducing a finite-state Markov chain on the reachable state set \(S \subseteq V_{b, m}\) with stochastic transition operator \((P_{\mathrm{MC}} h)(v) = \frac{1}{b^2} \sum_{e, f} h(M_{e, f} v)\) on \(\mathbb{Q}^S\). The Lebesgue measure \(\mu(b, m)\) of the union of all bubbles equals the absorption probability into the absorbing state \(0 \in V_{b, m}\), which solves a finite linear system over \(\mathbb{Q}\) and is therefore necessarily an exact rational number.
- **Exact Hausdorff dimension of the non-bubble fractal:** When \(\{0\}\) is the unique absorbing strongly connected component (SCC), bubbles cover Lebesgue measure \(1\), and the complementary non-bubble set is the limit set of a graph-directed iterated function system (GD-IFS) on the transient states \(S_{\mathrm{trans}}\), with similarity contraction ratio \(1/b\) along every directed edge \((v \xrightarrow{(e, f)} M_{e, f} v)\). Two formal prerequisites hold automatically: (a) \(S_{\mathrm{trans}}\) has no sinks, because \(M_{e, f}(v) = 0\) for all \(e, f\) implies \(v\) annihilates all pullbacks of \(\mathcal{O}_{b, m}\) and hence \(v = 0\); and (b) because the \(b^2\) base-\(b\) subcells have disjoint interiors, the graph-directed open set condition holds on the directed multigraph (allowing parallel edges when distinct \((e, f)\) map \(v\) to the same target). By the multigraph extension of Mauldin and Williams (1988) [cite: 141, 428, 429]—equivalently by Theorem A of Block Gorman and Schulz (2022) for closed \(b\)-automatic subsets of \([0, 1]^2\)—whenever \(\log_b \rho(A_{\mathrm{trans}}) > 1\) (so countable 1D boundary overlaps along base-\(b\) grid segments do not affect dimension), the non-bubble set has exact Hausdorff dimension \(\dim_H = \log_b \rho(A_{\mathrm{trans}})\), where \(\rho(A_{\mathrm{trans}})\) is the spectral radius of the transient multigraph adjacency matrix.

---

### 2. Verified Finite-Level Invariants, the \(b \equiv 2 \pmod 4\) Anomaly, and Exact Reductions for \((2, 8)\) and \((2, 16)\)

#### Verified Invariants Across Prime-Power Regimes
Direct symbolic construction of \(\mathcal{O}_{b, m}\) via Smith/Howell normal form, reachable-graph traversal from the framed root \(s_0\), Tarjan SCC decomposition, and sparse eigenvalue computation yields the following independently verified invariants:

| \((b, m)\) | Generators of \(\mathcal{O}_{b, m}\) | Max \((a, c;\, a + c)\) | \(\lvert V_{b, m} \rvert\) | Reachable states | Closed SCCs (size, type) | Bubble share | Transient \(\rho\) / \(\dim_H\) |
| :--- | :---: | :---: | :---: | :---: | :--- | :---: | :---: |
| \((2, 2)\) | 6 (all ord 2) | \((1, 1;\, 2)\) | \(2^6 = 64\) | 35 | \((1, \text{bubble})\) | \(1\) (exact) | \(3.8493769207\dots\) / \(1.9446249429\dots\) |
| \((2, 4)\) | 11 (6 ord 4, 5 ord 2) | \((2, 2;\, 3)\) | \(2^{17} = 131{,}072\) | 3,444 | \((1, \text{bubble})\) | \(1\) (exact) | \(3.8493769207\dots\) / \(1.9446249429\dots\) |
| \((2, 8)\) | 12 (6 ord 8, 5 ord 4, 1 ord 2) | \((2, 2;\, 4)\) | \(2^{29}\) | 739,032 | \((1, \text{bubble})\), \((151, \text{trap})\) | \(17/40\) (exact) | Positive measure \(23/40\) |
| \((3, 3)\) | 4 (all ord 3) | \((1, 1;\, 2)\) | \(3^4 = 81\) | 65 | \((1, \text{bubble})\) | \(1\) (exact) | \(8.34003745\dots\) / \(1.93067903\dots\) |
| \((3, 9)\) | 10 (4 ord 9, 6 ord 3) | \((2, 2;\, 3)\) | \(3^{14}\) | 25,909 | \((1, \text{bubble})\) | \(1\) (exact) | Open (cheap check) |
| \((3, 27)\) | \(\dim_{\mathbb{F}_3} K_3 = 12\) | \((2, 2;\, 4)\) | — | \(K_3\): \(3^{12} = 531{,}441\) | \((1, \text{bubble})\) in \(K_3\) | \(1\) (exact) | — |
| \((5, 5)\) | 4 (all ord 5) | \((1, 1;\, 2)\) | \(5^4 = 625\) | 625 | \((1, \text{bubble})\) | \(1\) (exact) | \(24.36950163\dots\) / \(1.98412899\dots\) |

In addition, exact matrix-word annihilation confirms \(\mu(3, 27) = 1\) (via the explicit length-\(5\) word \(w_3 = (0,0),(1,2),(0,2),(1,0),(0,0)\) whose product vanishes on \(A_{3, 27} \bmod 3\) and whose cube annihilates \(A_{3, 27}\)) and \(\mu(4, 32) = 1\) (via the length-\(3\) word \(w_4 = (0,1),(3,1),(0,0)\) whose fifth power annihilates \(A_{4, 32}\)).

#### Three Structural Discoveries

1. **The \(2\)-adic valuation drop and the exact \(b \equiv 2 \pmod 4\) selection rule for parity-freezing traps:**
   For any base \(b\) and prime \(p \mid b\) with \(r = v_p(b)\), the \(s = 1\) leading lift coefficient \(\binom{b}{2} b^{j-1}\) has \(p\)-adic valuation
   \[
   v_p\!\left(\binom{b}{2} b^{j-1}\right) = j r - \mathbf{1}_{p = 2}.
   \]
   Whenever \(2 \mid b\) and \(2 \mid m\), linear child-index (\(s = 1\)) terms survive one valuation step higher than at odd primes, expanding \(\mathcal{O}_{2, 2}\) to \(6\) generators versus \(4\) generators (\(P, T_0, YP, YT_0\)) for \(\mathcal{O}_{p, p}\) at odd primes \(p = 3, 5\).

   A sharper arithmetic condition governs whether a parity-freezing trap forms when \(X^2 Y^2 P\) first enters with precision \(p\) at modulus \(p^{2r + 1}\). On the kernel \(K_{2r + 1} = \ker(A_{b, p^{2r + 1}} \to A_{b, p^{2r}})\), the self-coupling coefficient of \(X^2 Y^2 P\) in \((X^2 Y^2 P)'\) arises from the \(B^2(XYP)\) term in \(P'\) and equals
   \[
   B^2\, c_1(b, 2, 0, e_0)\, c_1(b, 2, 0, f_0) \pmod p, \qquad
   c_1(b, 2, 0, f_0) = b f_0 + \binom{b}{2} \equiv \binom{b}{2} \pmod b.
   \]
   Because \(v_p(\binom{b}{2}) = r - \mathbf{1}_{p = 2}\), this self-coupling coefficient is nonzero modulo \(p\) **if and only if \(p = 2\) and \(r = 1\), i.e., \(b \equiv 2 \pmod 4\)**. Direct linear-algebraic computation confirms this exact selection rule across bases: the space of common \(M_{e, f}\)-invariant linear functionals on \(K_{2r + 1}\) has dimension \(1\) for \((2, 8)\) and \((6, 8)\), and dimension \(0\)—with \((X^2 Y^2 P)' \equiv 0\) identically on the kernel—for \((3, 27)\), \((5, 125)\), \((4, 32)\), and \((6, 27)\) (as well as on \(\ker(V_{3, 81} \to V_{3, 27})\) and \(\ker(V_{5, 25} \to V_{5, 5})\)). This explains why \((3, 27)\) and \((4, 32)\) retain bubble share \(1\) even after \(X^2 Y^2 P\) activates.

2. **Exact Conant gasket Hausdorff dimension and \((2, 2)\) vs. \((2, 4)\) spectral invariance:**
   For the baseline Conant gasket \((2, 2)\), the verified transient spectral radius \(\rho_2 \approx 3.849376920744\) yields \(\dim_H \approx 1.944624942924\). This matches the square of the dominant reciprocal root (\(r \approx 1.9619829053\)) of the empirical OEIS A328078 half-generation generating-function denominator \(1 - x - 2x^2 + 2x^3 - 4x^4 + 4x^6 - 4x^7\), i.e., the dominant root of its full-generation bisection OEIS A328080 [cite: 151]. Moreover, \(\rho(A_{\mathrm{trans}}(2, 4)) = \rho(A_{\mathrm{trans}}(2, 2))\) identically. Because \(\pi: V_{2, 4} \twoheadrightarrow V_{2, 2}\) is a finite-to-one deterministic (right-resolving) graph factor map preserving edge labels \((e, f)\), the fiber over any nonzero mod-\(2\) SCC automatically has relative spectral radius \(1\); the nontrivial verified content of the equality is that the fiber over the mod-\(2\) bubble state \(0\)—namely \(\ker(\pi) \setminus \{0\}\), which contains a \(34\)-state SCC attaining \(3.8493769207\dots\)—does not exceed \(\rho_2\). The same spectral radius \(\rho_2\) also governs the mod-\(2\) undecided transient boundary for all tested higher powers \(m = 2^k\) (\(k \le 8\)), where states projecting to \(0 \in V_{2, 2}\) have mod-\(2\) spectral radius \(2 < \rho_2\).

3. **Exact \(\mathbb{F}_2\)-cocycle proof of \(\mu(2, 8) = 17/40\) and the empirical mod-\(2\) rule:**
   Direct Smith normal form computation gives \(\mathcal{O}_{2, 8} \cong (\mathbb{Z}/8\mathbb{Z})^6 \oplus (\mathbb{Z}/4\mathbb{Z})^5 \oplus (\mathbb{Z}/2\mathbb{Z})\), whose unique order-\(2\) cyclic factor is generated on \(V_{2, 8}\) by
   \[
   \Phi = 4\,(X + 1) Y^2 T_0 = 4\,(X^2 Y^2 P + X Y^2 R + X Y^2 P + Y^2 R) \pmod 8.
   \]
   Consider the modulo-\(4\) surjection \(\pi_3: V_{2, 8} \twoheadrightarrow V_{2, 4}\) with kernel \(K_3 = \ker(\pi_3) = V_{2, 8}[2]\) of size \(2^{12} = 4{,}096\). Because \(V_{2, 4}\) has unique absorbing SCC \(\{0\}\), every trajectory (both from the framed root and from arbitrary starting pictures) enters \(K_3\) almost surely at a finite stopping time \(\tau\). Algebraic verification proves that \(\Phi\) is strictly invariant under all four child maps \(M_{e, f}\) on \(K_3\) (where it agrees with the simpler representative \(4(X^2 Y^2 P + X Y^2 R) \pmod 8\), which differs from \(\Phi\) by \(4 Y^2 T_0 \in 2\mathcal{O}_{2, 8}\)), and exhaustive Tarjan SCC analysis over all \(4{,}096\) states of \(K_3\) proves that:
   - \(K_3\) has **exactly two** closed SCCs: \(\{0\}\) (size \(1\), \(\Phi = 0\)) and the non-bubble trap (size \(151\), \(\Phi = 4\)), with zero intermediate-probability states.
   - \(\Phi\) is the unique nonzero \(M_{e, f}\)-invariant linear functional on \(K_3\).

   Consequently, a cell entering \(K_3\) becomes a modulo-\(8\) bubble with probability \(1\) if \(\Phi = 0\) and probability \(0\) if \(\Phi = 4\). On all of \(V_{2, 8}\), the pullbacks of the representative \(\Phi = 4(X + 1) Y^2 T_0\) satisfy four exact affine \(\mathbb{F}_2\)-cocycle identities (note that changing representatives by \(2\mathcal{O}_{2, 8}\) shifts which child map has zero increment):
   \[
   \begin{aligned}
   M_{0, 0}^T(\Phi) - \Phi &\equiv 4\,(Y T_0 + Y^2 R) \pmod 8, \\
   M_{0, 1}^T(\Phi) - \Phi &\equiv 4\,(X Y T_0 + Y R + Y^2 R) \pmod 8, \\
   M_{1, 0}^T(\Phi) - \Phi &\equiv 0 \pmod 8, \\
   M_{1, 1}^T(\Phi) - \Phi &\equiv 4\,(X + 1) Y T_0 \pmod 8.
   \end{aligned}
   \]
   Direct membership testing shows that each right-hand side is \(2\) times an element of \(\mathcal{O}_{2, 4}\) (for example, \(2 Y^2 R\) and \(2(X Y R + X^2 Y P)\) lie in \(\mathcal{O}_{2, 4}\)). Hence the increments \(\delta_{e, f}\) depend solely on the \(3{,}444\)-state mod-\(4\) chain \(V_{2, 4}\), making \(V_{2, 4} \times \mathbb{F}_2\) an exact homomorphic quotient of \(V_{2, 8}\) with at most \(6{,}888\) reachable states (compared to \(739{,}032\) in \(V_{2, 8}\)). Solving the sparse linear absorption system over \(\mathbb{Q}\) yields **\(\mu(2, 8) = 17/40\) identically** (with the signed expectation \(\mathbb{E}[(-1)^{\Phi/4}]\) taking only \(13\) distinct rational values with denominators dividing \(20\)). Independently, the mod-\(2\) reduction of the \(15\)-variable coordinate-aligned jet \(A_{2, 8}\) produces a compact \(510\)-state reachable automaton with exact hitting probability \(17/40\) into \(0 \bmod 2\) (and \(2/5\) for single-edge frames \((1, 0)\) and \((0, 1)\)).

   This also supplies the complete proof of the empirical observation in `co-scientist-brief.md` ("cell fates are decided by the parity of \(X^2 Y^2 P\) once all other prefix sums of order at most \(2\) are even"): requiring all other prefix sums of order \(\le 2\) to be even does not by itself place a cell in \(K_3\) (it selects a \(64\)-state subset of \(V_{2, 4}\), \(42\) reachable, only \(1\) of which is \(0 \in V_{2, 4}\)), but direct verification shows that this \(64\)-state subset is forward-closed under all four \(M_{e, f}\) and annihilates all four cocycle increments \(\delta_{e, f}\). Thus \(\Phi\) already freezes to \(4 X^2 Y^2 P \pmod 8\) upon entering this mod-\(2\) subspace.

#### Higher \(2\)-Adic Lifts at \((2, 16)\) and \((2, 32)\): Non-Split Extensions and Higher-Order Deformations
Extending the kernel analysis to \(k \ge 4\) reveals an unexpected structural subtlety:
- **At \(k = 4\) (\((2, 16)\)):** Exhaustive SCC analysis of \(K_4 = \ker(V_{2, 16} \to V_{2, 8})\) (\(2^{17} = 131{,}072\) states) confirms that the \(2^1\)-bit lift of \(\Phi\) remains the unique nonzero \(M_{e, f}\)-invariant \(\mathbb{F}_2\)-functional, with exactly two closed SCCs of sizes \(1\) and \(151\) and zero intermediate-probability states. Moreover, \(\Phi' - \Phi \pmod 4\) factors globally through \(V_{2, 8}\), yielding an exact quotient \(Q_4\) of size \(2 |V_{2, 8}|\). Crucially, because \(V_{2, 8}\) already carries \(\Phi \pmod 2\), \(Q_4\) is a **non-split** abelian group extension \(0 \to \mathbb{F}_2 \to Q_4 \to V_{2, 8} \to 0\), not the direct product \(V_{2, 8} \times \mathbb{F}_2\).
- **Obstruction to naive \(\mathbb{Z}_2\)-lifting and higher-order deformation at \(k = 5\):** Computing the \(2\)-adic Smith normal form of the coinvariants of the multi-step kernel \(\ker(V_{2, 2^k} \to V_{2, 4})\) yields \(\mathbb{Z}/2\mathbb{Z}\) (not \(\mathbb{Z}/2^{k-2}\mathbb{Z}\)) for all \(k \in \{3, 4, 5, 6\}\): the diagonal self-coupling of \(X^2 Y^2 P\) varies modulo \(4\) across child maps (\(25 \equiv 1 \pmod 4\) at \((0, 0)\) versus \(31 \equiv 3 \pmod 4\) at \((0, 1), (1, 0)\)), preventing a conserved \(\mathbb{Z}/4\mathbb{Z}\)-linear lift of \(\Phi\) on multi-step kernels. Furthermore, on the single-step kernel \(K_5 = \ker(V_{2, 32} \to V_{2, 16})\), the bare two-term functional \(\Phi\) ceases to be invariant, acquiring four order-\(5\) jet terms \(4(X^3 Y^2 P + X^2 Y^3 P + X^2 Y^2 R + X Y^3 R) \pmod 8\); nevertheless, direct linear algebra confirms that a **unique** \(1\)-dimensional \(M_{e, f}\)-invariant \(\mathbb{F}_2\)-functional still survives on both \(K_5\) and \(K_6\) once \(\Phi\) is deformed by these higher-order jet corrections.
- **Tractable congruence-cascade reduction for \((2, 16)\):** Although \(|V_{2, 16}| = 2^{46}\) and the non-split extension \(Q_4\) has up to \(\sim 1.49 \times 10^6\) reachable states, tracking the two-stage mod-\(2\) halving cascade—surviving into \(0 \bmod 2\) in \(A_{2, 16}\) and evaluating the resulting halved state in the \(510\)-state mod-\(2\) quotient of \(A_{2, 8}\)—requires only the \(37\)-bit closed quotient \((A_{2, 8} \bmod 4,\; A_{2, 16} \setminus A_{2, 8} \bmod 2)\), which has exactly \(117{,}784\) reachable states (\(115{,}372\) transient), bringing exact rational determination of \(\mu(2, 16)\) within reach of multi-modular sparse \(\mathbb{Q}\)-linear algebra.

---

### 3. Cross-Disciplinary Correspondences and Higher-Dimensional (\(d \ge 3\)) Cubical Bifurcation

#### Factored Multivariate \(b\)-Mahler Equations and Cartier Section Operators
Extending the framed level-\(n\) grid to the infinite quadrant \(\mathbb{N}^2\) (starting from \((\widehat{P}_0, \widehat{R}_0)^T = (1, 1)^T\), which agrees with the finite zero-extended \(b^n \times b^n\) grid polynomials modulo \((x^{b^n}, y^{b^n})\) by causality), encode \((P_n, R_n)\) as bivariate formal power series in \(\mathbb{Z}[[x, y]]^2\). Because \(X\) and \(Y\) act as multiplication by \(x / (1 - x)\) and \(y / (1 - y)\), summing the baseline recurrence over \(0 \le e, f < b\) uses the identity \(\sum_{e=0}^{b-1} x^e (B \frac{x^b}{1 - x^b} + e) = \frac{x}{1 - x} \Phi_{b-1}(x)\) (where \(\Phi_k(z) = (1 - z^k)/(1 - z)\)) to yield an exact factored \(2 \times 2\) matrix \(b\)-Mahler equation over \(\mathbb{Z}[[x, y]]^2\):
\[
\begin{pmatrix} \widehat{P}_{n+1}(x, y) \\ \widehat{R}_{n+1}(x, y) \end{pmatrix}
= \underbrace{\begin{pmatrix} \Phi_b(y) & \frac{y}{1 - y}\Phi_{b-1}(y) \\ 0 & \Phi_b(y) \end{pmatrix}}_{M_{b, y}(y)}
  \underbrace{\begin{pmatrix} \Phi_b(x) & 0 \\ \frac{x}{1 - x}\Phi_{b-1}(x) & \Phi_b(x) \end{pmatrix}}_{M_{b, x}(x)}
  \begin{pmatrix} \widehat{P}_n(x^b, y^b) \\ \widehat{R}_n(x^b, y^b) \end{pmatrix},
\]
with \(\det M_b(x, y) = \Phi_b(x)^2 \Phi_b(y)^2\).

The jet-space substitution maps \(M_{e_0, f_0}\) are algebraically identical to applying the bivariate radix-\(b\) section (Cartier) operators \(\Lambda_{b, e_0}^x \Lambda_{b, f_0}^y\) (where \(\Lambda_{b, r}(\sum_n a_n z^n) = \sum_n a_{bn + r} z^n\)) to the rational-prefix basis \((\frac{x}{1 - x})^a (\frac{y}{1 - y})^c \widehat{F}(x, y)\) around \((0, 0)\). This places the operator precisely within multidimensional automaticity theory:
- When \(\mathcal{O}_{b, p^k}\) is finite (\(p \mid b\) or \(p \mid (b - 1)\)), the fixed-point property \(M_{0, 0}(s_0) = s_0\) of the framed root ensures that the level-\(n\) grids nest consistently into a single infinite 2D array on \(\mathbb{N}^2\) with a finite \([b, b]\)-kernel—making it a 2D \([b, b]\)-automatic sequence in the sense of Salon (1986/1987; Allouche and Shallit 2003 [cite: 498, 506, 507], Ch. 14, generalizing Eilenberg's 1974 1D characterization). For arbitrary initial states not fixed by \(M_{0, 0}\), the operator still defines a finite-state top-down tree automaton at each level \(n\), while the resulting bubble subset of \([0, 1]^2\) is Büchi \(b\)-recognizable.
- This also clarifies why existing Christol–Salon–Denef–Lipshitz and Rowland–Yassawi (2015, 2017) theorems do not directly yield either the coprime no-bubble theorem or prime-power bubble shares: those theorems establish \(p\)-automaticity modulo \(p^k\) for *algebraic* power series or diagonals of rational functions in prime base \(p\), whereas the ray-crossing limit is a non-algebraic \(b\)-Mahler series whose automaticity holds for composite bases \(b\) via jet-space truncation when \(p \mid b(b - 1)\), and fails to truncate when \(p \nmid b(b - 1)\) because \(b\) and \(p\) are multiplicatively independent (breaking \((1 - x)^b \equiv 1 - x^b \pmod p\)).

#### Higher-Dimensional (\(d \ge 3\)) Cubical Generalizations and the \((d - 1)\)-Divisibility Obstruction
The factored Mahler representation generalizes directly to \(d \ge 2\) cubical grids. Let \(\mathbf{S} = (S_1, \dots, S_d)^T\) denote the cumulative sums of codimension-\(1\) face colours orthogonal to axes \(x_1, \dots, x_d\) (so in \(d = 2\), \((S_1, S_2) = (R, P)\)), and let \(A = (A_{kj}) \in M_d(\mathbb{Z}/m\mathbb{Z})\) be a zero-diagonal coupling matrix specifying the colour \(C_k = \sum_{j=1}^d A_{kj} S_j^{(k-1)}\) of new \(x_k\)-hyperplanes added in pass \(k\). The \(d\)-pass subdivision updates \(\widehat{\mathbf{S}}(\mathbf{x}) \in (\mathbb{Z}/m\mathbb{Z})[[x_1, \dots, x_d]]^d\) via
\[
\widehat{\mathbf{S}}_{n+1}(x_1, \dots, x_d) = M_{b, x_d}(x_d) \cdots M_{b, x_1}(x_1)\,\widehat{\mathbf{S}}_n(x_1^b, \dots, x_d^b),
\qquad
M_{b, x_k}(x_k) = \Phi_b(x_k) I_d + \frac{x_k}{1 - x_k}\Phi_{b-1}(x_k)\,\mathbf{e}_k \mathbf{a}_k^T,
\]
where \(\mathbf{a}_k^T\) is the \(k\)-th row of \(A\) and \(\det M_b^{(d)}(\mathbf{x}) = \prod_{k=1}^d \Phi_b(x_k)^d\).

In \(d \ge 3\), the unique 2D coupling matrix \(\begin{pmatrix} 0 & 1 \\ 1 & 0 \end{pmatrix}\) bifurcates into two canonical rules—**Model A** (all-crossings hyperplane rule, \(A = J_d - I_d\), \(C_k = \sum_{j \ne k} S_j^{(k-1)}\)) and **Model B** (cyclic crossing rule, \(A_{k, k+1 \bmod d} = 1\), \(C_k = S_{k+1}^{(k-1)}\))—exposing a sharp dimensional obstruction absent in 2D:

1. **Exact \((d - 1)\)-dichotomy for Model A (\(A = J_d - I_d\)):**
   - *Complete-bubble collapse when \(m \mid (d - 1)\):* Because \((J_d - I_d)(1, \dots, 1)^T = (d - 1)(1, \dots, 1)^T \equiv 0 \pmod m\), every pass on the framed \(d\)-cube computes \(C_k \equiv 0 \pmod m\) and leaves \(\mathbf{S} \equiv (1, \dots, 1)\), turning the **entire framed \(d\)-cube into a bubble (bubble share \(= 1\))** even in the coprime non-degenerate regime. The smallest coprime non-degenerate counterexample is **\((d, b, m) = (4, 2, 3)\)** (\(3 \nmid 2\), \(3 \mid 3\)), and the smallest \(L \mid (b - 1)\) counterexample is **\((d, b, m) = (3, 3, 2)\)**, both verified by direct simulation to have quiet-cell fraction \(1\). Crucially, complete collapse requires \(m \mid (d - 1)\), not merely a prime factor \(L \mid m\) dividing \(d - 1\): direct 4D simulations at \((4, 2, 6)\) and \((4, 2, 9)\) collapse modulo \(3\) but remain active modulo \(m\) (quiet-cell fractions \(0/16\) at level \(1\), and \(25/256\) or \(2/256\) at level \(2\)).
   - *No-bubble theorem when a prime \(L \mid m\) satisfies \(L \nmid b(b - 1)(d - 1)\):* Differencing \(C_1' = \sum_{j=2}^d S_j'\) in \(e_{d-1}\) cancels all mixed nonlocal terms \(X_1, \dots, X_{d-1}\), leaving \(\Delta_{e_{d-1}} C_1' = (C_{d-1} + B X_d C_{d-1}) + e_d C_{d-1}\), while \(\Delta_{e_{d-2}} \cdots \Delta_{e_1} C_{d-1} = C_1\) (verified symbolically for \(d = 3, 4, 5\)). Inducting on \(X_d^j\) forces \(C_1 = \dots = C_{d-1} = 0\) on the boundary hyperplane \(x_d = 0\) (where \(S_d' = S_d\)); descending dimension by dimension to the edge \(x_2 = \dots = x_d = 0\) forces \(\sum_{j=2}^d f_j(p_1, 0, \dots, 0) \equiv 0 \pmod L\), contradicting the framed boundary value \(d - 1 \not\equiv 0 \pmod L\). Consistent with this theorem, 3D simulations of Model A at \((2, 3)\) and \((2, 5)\) show no quiet cell surviving two consecutive levels. Under arbitrary boundaries in \(d \ge 3\), individual nonzero faces no longer suffice; persistence requires the collective boundary sum \(\sum_{j=2}^d f_j(p_1, 0, \dots, 0) \not\equiv 0 \pmod L\).
2. **Unconditional persistence for Model B (cyclic \(A\)):** Because \(\det A = (-1)^{d-1} = \pm 1\) is always a unit, inducting on \(X_d^j\) through \(S_d' = S_d + B X_d S_1' + e_d S_1'\) and stepping through \(k = 2, \dots, d - 1\) via \(\Delta_{e_k} S_k' = S_{k+1}\) preserves the arbitrary-boundary no-bubble theorem for every \(d \ge 2\) and every prime \(L \mid m\) with \(L \nmid b(b - 1)\) whenever the \(x_d = 0\) face is nonzero modulo \(L\) (verified at \((d, b, m) = (4, 2, 3)\)).

#### Commutative Rings and Profinite \(\mathbb{Z}_p\)-Limits
Because the jet-space matrices \(M_{e, f}\) have integer entries, the quotient dynamics on \(\mathcal{J}_R / \mathcal{O}_{b, R}^\perp\) is well-defined over any commutative ring \(R\). However, unlike the self-injective ring \(\mathbb{Z}/m\mathbb{Z}\), over a non-self-injective ring such as \(\mathbb{Z}\) or \(\mathbb{Z}_p\) the natural embedding \(\mathcal{J}_R / \mathcal{O}_{b, R}^\perp \hookrightarrow \mathrm{Hom}_R(\mathcal{O}_{b, R}, R)\) has cokernel \(\mathrm{Ext}^1_R(\mathcal{F}_R / \mathcal{O}_{b, R}, R)\), which is nonzero at \(b = 2\) due to \(2\)-torsion in \(\mathcal{F}_R / \mathcal{O}_{2, R}\) (already visible in the order-\(2\) summands of \(\mathcal{O}_{2, 4}\)).

Over \(\mathbb{Z}_p\) with \(p \mid b\), the compatible surjections \(V_{b, p^{k+1}} \twoheadrightarrow V_{b, p^k}\) define a compact profinite \(\mathbb{Z}_p\)-module \(\widehat{V}_{b, p} = \varprojlim_k V_{b, p^k}\) acted on continuously by \(\widehat{M}_{e, f}\). Note a sharp distinction between finite-level \(\mathbb{Z}_p\)-bubbles and profinite convergence: because \(\mathbb{Z} \hookrightarrow \mathbb{Z}_p\) is injective, any finite-level \(\mathbb{Z}_p\)-bubble on the framed square would vanish in \(\mathbb{Z}\) and hence modulo any prime \(L \nmid b\), contradicting the coprime no-bubble theorem. Thus the union of finite-level \(\mathbb{Z}_p\)-bubbles is identically empty (measure \(0\)). By contrast, the non-increasing limit \(\mu_\infty(b, p) := \lim_{k \to \infty} \mu(b, p^k)\) is the Lebesgue measure of \(\bigcap_{k \ge 1} U_k\)—the set of points whose cells bubble modulo \(p^k\) at \(k\)-dependent depths \(n_k \to \infty\) (which corresponds to normalized 2D Haar measure on \(\mathbb{Z}_p^2\) under the base-\(p\) Monna map when \(b = p^r\), and to \(\mathbb{Z}_b^2 \cong \prod_{q \mid b} \mathbb{Z}_q^2\) for composite \(b\)).

---

### 4. Untested Conjectures, Computable Invariants, and Falsification Tests

#### Conjectures and Concrete Verification Benchmarks

1. **Conjecture 1 (Universal \(b \equiv 2 \pmod 4\) trapping at \(m = 8\)):** Because the selection rule \(v_p(\binom{b}{2}) = r - \mathbf{1}_{p = 2}\) produces the exact same \(1\)-dimensional invariant functional \(\Phi = 4(X + 1) Y^2 T_0 \pmod 8\) on \(K_3\) for all \(b \equiv 2 \pmod 4\) (verified at \(b = 2\) and \(b = 6\)), we conjecture that every framed \((b, 8)\) gasket with \(b \equiv 2 \pmod 4\) has exact rational bubble share strictly less than \(1\), computable via a \(V_{b, 4} \times \mathbb{F}_2\) cocycle reduction.
   - *Tractable test & falsification:* Construct the observability quotient \(V_{6, 4}\) (strictly smaller than the \(54{,}016\)-state coordinate-aligned \(A_{6, 4}\)), verify whether \(0\) is its unique reachable absorbing state and whether \(\Phi' - \Phi \pmod 2\) factors through \(V_{6, 4}\), and solve the resulting cocycle system over \(\mathbb{Q}\). Falsified if \(\mu(6, 8) = 1\) (for instance, if every reachable trajectory enters \(K_3\) with \(\Phi = 0\)) or if \(V_{6, 4}\) already exhibits a non-bubble trap.

2. **Conjecture 2 (Deformed single-step kernel invariants and exact rational \(\mu(2, 16)\)):** Motivated by the verified \(1\)-dimensional invariant subspaces on \(K_3, K_4, K_5, K_6\) (undeformed \(\Phi\) at \(k = 3, 4\); deformed by higher-order jet corrections at \(k = 5, 6\)), we conjecture that for every \(k \ge 3\), the single-step kernel \(K_k = \ker(V_{2, 2^k} \to V_{2, 2^{k-1}})\) carries a unique (up to scaling) nonzero \(M_{e, f}\)-invariant \(\mathbb{F}_2\)-functional \(\Phi_k\) separating \(\{0\}\) from the sole non-bubble closed SCC of \(K_k\), and that the exact rational bubble share \(\mu(2, 16)\) equals the absorption probability of the \(37\)-bit halving-cascade quotient (\(117{,}784\) reachable states), matching the empirical \(0.2138787\dots\).
   - *Tractable test & falsification:* Solve the \(117{,}784\)-state \(37\)-bit sparse linear system over \(\mathbb{Q}\) via multi-modular elimination to extract the exact rational fraction for \(\mu(2, 16)\). Falsified if the exact value disagrees with \(0.2138787\dots\), or if SCC analysis of \(K_5\) finds a second non-bubble closed SCC or intermediate-probability states inside \(\ker \Phi_5\). Note that we deliberately do *not* claim exponential decay \(\mu(2, 2^k) = O(c^k)\) or \(\mu_\infty(2, 2) = 0\): exact linear solves on \(A_{2, 8} \bmod 2\) show \(128\) states with survival probability identically \(1\) (hit by \(4.16\%\) of simulated halved \((2, 16)\) trajectories), so whether \(\mu_\infty(2, 2)\) vanishes or stays positive remains an open quantitative question depending on whether the entry distribution concentrates on this unit-survival subspace as \(k \to \infty\).

3. **Conjecture 3 (Exclusivity of traps to \(b \equiv 2 \pmod 4\) and odd-prime spectral invariance):** Given the proved shares \(\mu(3, 3) = \mu(3, 9) = \mu(3, 27) = \mu(5, 5) = \mu(4, 32) = 1\) and the absence of \(M_{e, f}\)-invariant linear functionals on every tested kernel outside \(b \equiv 2 \pmod 4\), we conjecture that \(\mu(p, p^k) = 1\) for every odd prime \(p\) and every \(k \ge 1\) (and for \(4 \mid b\) at \(m = 2^k\)), and that the spectral invariance \(\rho(A_{\mathrm{trans}}(p, p^k)) = \rho(A_{\mathrm{trans}}(p, p))\) extends to odd primes.
   - *Tractable test & falsification:* (a) Compute \(\rho(A_{\mathrm{trans}}(3, 9))\) on the already-enumerated \(25{,}909\)-state graph \(V_{3, 9}\) and compare to \(\rho(A_{\mathrm{trans}}(3, 3)) \approx 8.34003745\); falsified immediately if \(\rho(3, 9) > \rho(3, 3)\). (b) Run exhaustive Tarjan SCC analysis on \(\ker(V_{5, 25} \to V_{5, 5})\) (\(\dim_{\mathbb{F}_5} = 8\), \(390{,}625\) states—fully tractable); falsified if any non-bubble closed SCC exists outside \(\{0\}\).

#### Provenance Summary and Computational Boundaries
- **Algebraically proved:** Exact locality of \(M_{e, f}\); canonical dual isomorphism \(V_{b, m} \cong \mathcal{J}_m / \mathcal{O}_{b, m}^\perp\) over \(\mathbb{Z}/m\mathbb{Z}\) (and the \(\mathrm{Ext}^1_R\) obstruction over non-self-injective rings); uniform finite truncation and rationality of \(\mu(b, m)\) when \(\mathrm{rad}(m) \mid b\); GD-IFS Hausdorff dimension formula \(\log_b \rho(A_{\mathrm{trans}})\); linear truncation and sharp bubble-exclusion strip \(0 \le q < \lceil k/r \rceil\) when \(p \mid (b - 1)\); the \(b \equiv 2 \pmod 4\) selection rule for \(X^2 Y^2 P\) self-coupling; the factored multivariate \(b\)-Mahler equations; the \(d \ge 3\) Model A vs. Model B \((d - 1)\)-dichotomy; and emptiness of finite-level \(\mathbb{Z}_p\)-bubbles.
- **Verified by finite-state computation:** Coordinate-aligned minimality of \(A_{b, p^k}\) up to \(k = 16\); all table entries in Section 2, including \(\dim_H \approx 1.9446249429\) for \((2, 2)\) and \((2, 4)\), the exact \(\mathbb{Q}\)-solution \(\mu(2, 8) = 17/40\) via the \(V_{2, 4} \times \mathbb{F}_2\) cocycle (and the \(64\)-state closure completing the brief's mod-\(2\) rule), \(\mu(3, 27) = \mu(4, 32) = 1\), the \(151\)-state trap and non-split extension at \((2, 16)\), the \(\mathbb{Z}/2\mathbb{Z}\) multi-step coinvariant obstruction and higher-order deformation on \(K_5\) and \(K_6\), and the 3D/4D Model A and B simulations.
- **Key scalability boundary:** Ambient observability quotients grow quadratically in bit-length (\(|V_{2, 2^k}| = 2^{17}, 2^{29}, 2^{46}, 2^{65}, 2^{84}\) for \(k = 2, \dots, 6\)), and reachable state graphs contain a single giant transient SCC covering over \(90\%\) of states. Consequently, direct enumeration becomes intractable beyond \(k = 4\) at \(b = 2\) (or \(k = 3\) at \(b = 3\)); deciding \(\lim_{k \to \infty} \mu(2, 2^k)\) or proving Conjecture 3 for all \(k\) will require an analytical classification of the deformed kernel invariants \(\Phi_k\) rather than brute-force automaton traversal.

## Evidence and Assessment

## Key Strengths

The proposal introduces a unified, algebraically explicit framework for the $(b, m)$ ray-crossing operator that goes substantially beyond restating the no-bubble proof in `co-scientist-brief.md` and directly resolves several baseline anomalies. Independent first-principles symbolic and computational checks confirm the core mathematical machinery and nearly all reported finite-level invariants:

1. **Exact Local Jet-Space Formulation and Dual Observability Quotient:**
   * Independent simulation of the geometric ray-crossing construction and symbolic verification over $\mathbb{Z}$ confirm the baseline recurrence for $(R', P')$, its boundary invariance at $p = 0$ and $q = 0$, the complementary $s = 1$ leading lift coefficient $c_j(b, j, 1, f_0) = \binom{b}{2} b^{j-1}$, and the exact locality of the coordinate- and level-independent jet transition maps $M_{e_0, f_0}$ on $\mathcal{J}_m$ (with dual pullbacks $M_{e_0, f_0}^T$ preserving finite support on $\mathcal{F}_m$).
   * Using the self-injectivity of the Frobenius ring $\mathbb{Z}/m\mathbb{Z}$ to establish the canonical isomorphism $V_{b, m} = \mathrm{Hom}_{\mathbb{Z}/m\mathbb{Z}}(\mathcal{O}_{b, m}, \mathbb{Z}/m\mathbb{Z}) \cong \mathcal{J}_m / \mathcal{O}_{b, m}^\perp$ (even in infinite rank) cleanly identifies $0 \in V_{b, m}$ as the unique bubble state and preserves the fixed-point property $M_{0, 0}(s_0) = s_0$ of the framed root.

2. **Three-Way $p$-Adic Valuation Trichotomy and Rigorous Geometric Consequences:**
   * Isolating the universal upward-coupling prefactor $B b^j$ partitions prime-power moduli $m = p^k$ into three sharply distinct dynamical regimes: infinite-rank rigidity for $p \nmid b(b - 1)$; linear truncation at order $a + c \ge \lceil k/r \rceil$ with an $SL_2(\mathbb{Z}/p^k\mathbb{Z})$ shear cocycle for $k \le r$ and a bubble-exclusion strip $0 \le q < \lceil k/r \rceil$ when $p \mid (b - 1)$; and uniform finite truncation ($a, c \le \lceil k/r \rceil$) with a quadratic coordinate-aligned precision envelope $A_{b, p^k}$ ($N_k \sim \pi k / r$, $\log_p |A_{b, p^k}| \sim \frac{\pi}{2} k^2 / r$) when $p \mid b$. Independent breadth-first valuation closure confirms closure and coordinate-aligned minimality of $A_{b, p^k}$ across $12$ prime-power and composite $(b, p)$ pairs up to $k = 16$.
   * Whenever $\mathrm{rad}(m) \mid b$, finiteness of $V_{b, m}$ yields a rigorous proof that the bubble share $\mu(b, m)$ is an exact rational number, and—when $\{0\}$ is the unique absorbing SCC and $\log_b \rho(A_{\mathrm{trans}}) > 1$—establishes the exact Hausdorff dimension $\dim_H = \log_b \rho(A_{\mathrm{trans}})$ via the multigraph Mauldin–Williams (1988) theorem and Theorem A of Block Gorman and Schulz (2022) for closed $b$-automatic subsets of $[0, 1]^2$.

3. **Arithmetic Explanation of the $(2, 8)$ Anomaly ($17/40$) and the $b \equiv 2 \pmod 4$ Selection Rule:**
   * The $2$-adic valuation drop $v_p(\binom{b}{2} b^{j-1}) = jr - \mathbf{1}_{p = 2}$ and the exact self-coupling coefficient $B^2 c_1(b, 2, 0, e_0) c_1(b, 2, 0, f_0) \equiv \binom{b}{2}^2 \pmod p$ on $K_{2r+1}$ provide a genuine structural explanation for why parity-freezing traps arise specifically when $p = 2$ and $r = 1$ ($b \equiv 2 \pmod 4$). Independent Howell-form and linear-algebraic checks confirm the $1$-dimensional invariant functional space on $K_{2r+1}$ for $(2, 8)$ and $(6, 8)$ versus $0$-dimensional spaces for $(3, 27)$, $(5, 125)$, $(4, 32)$, and $(6, 27)$, as well as the explicit annihilating matrix words proving $\mu(3, 27) = 1$ and $\mu(4, 32) = 1$.
   * Every step of the $\mathbb{F}_2$-cocycle proof of $\mu(2, 8) = 17/40$ is independently verified: $|V_{2, 4}| = 2^{17}$ ($3{,}444$ reachable states, unique absorbing SCC $\{0\}$), $|K_3| = 2^{12} = 4{,}096$ with exactly two closed SCCs ($\{0\}$ and a $151$-state trap) separated by $\Phi = 4(X + 1)Y^2 T_0 \pmod 8$, all four affine $\mathbb{F}_2$-cocycle identities factoring through $V_{2, 4}$, the exact rational solution $h(s_0) = -3/20$ ($\mu(2, 8) = 17/40$, $13$ distinct rational values with denominators dividing $20$), and the forward-closed $64$-state subgroup $2 V_{2, 4}$ ($42$ reachable states) that annihilates all cocycle increments and proves the empirical mod-$2$ rule in `co-scientist-brief.md`.

4. **Verified Finite-Level Invariants, Spectral Invariance, and Higher $2$-Adic Obstructions:**
   * Independent Howell-form, BFS, Tarjan SCC, and sparse eigenvalue computations reproduce all tabulated invariants in Section 2 for $(2, 2)$, $(2, 4)$, $(2, 8)$, $(3, 3)$, $(3, 9)$, $(3, 27)$, and $(5, 5)$, the ambient quotient sizes $|V_{2, 2^k}| = 2^{17}, 2^{29}, 2^{46}, 2^{65}, 2^{84}$ ($k = 2, \dots, 6$), the $14$-digit numerical match between $\rho(A_{\mathrm{trans}}(2, 2)) \approx 3.849376920744$ ($\dim_H \approx 1.944624942924$) and OEIS A328078/A328080, and the spectral invariance $\rho(2, 4) = \rho(2, 2)$ (including the $34$-state SCC in $\ker(\pi)\setminus\{0\}$). Independent execution of Conjecture 3 Test (a) also confirms $\rho(A_{\mathrm{trans}}(3, 9)) = \rho(A_{\mathrm{trans}}(3, 3)) \approx 8.3400374506$.
   * At higher $2$-adic powers, independent computation confirms the $151$-state trap and unique invariant on $K_4$ ($2^{17}$ states), the non-splitness of $Q_4$, the $\mathbb{Z}/2\mathbb{Z}$ multi-step coinvariants for $k \in \{3, 4, 5, 6\}$, the higher-order jet deformations on $K_5$ and $K_6$, the $128$ unit-survival states in $A_{2, 8} \bmod 2$, and the $36$ cocycle increments at $(6, 8)$ factoring through $V_{6, 4}$. (The reported $4.16\%$ Monte Carlo hit rate of the $128$ unit-survival states by halved $(2, 16)$ trajectories, the exact rational value of $\mu(6, 8)$, and the Tarjan SCC decompositions of $K_5$ and $\ker(V_{5, 25} \to V_{5, 5})$ were not independently executed.)

5. **Factored Multivariate $b$-Mahler Equations and Productive $d \ge 3$ Cubical Generalization:**
   * Independent symbolic and grid checks confirm the exact factored $2 \times 2$ and $d \times d$ matrix $b$-Mahler equations, their determinant formulas, and the 2D $[b, b]$-automaticity / Büchi $b$-recognizability characterizations grounded in Salon (1986/1987) and Allouche and Shallit (2003).
   * The $d \ge 3$ bifurcation between Model A ($A = J_d - I_d$) and Model B (cyclic $A$) uncovers a genuine dimensional obstruction invisible in 2D: complete-bubble collapse on the framed $d$-cube whenever $m \mid (d - 1)$ (minimal coprime non-degenerate counterexample $(4, 2, 3)$, confirmed by simulation alongside $(3, 3, 2)$, $(4, 2, 6)$, $(4, 2, 9)$, and 3D $(2, 3), (2, 5)$) versus unconditional arbitrary-boundary persistence in Model B.

6. **Epistemic Discipline and Concrete Falsification Benchmarks:**
   * The proposal avoids overclaiming $\mu_\infty(2, 2) = 0$ or exponential decay of $\mu(2, 2^k)$, candidly documents the quadratic bit-length scalability ceiling, and pairs each of its three conjectures with explicit, falsifiable finite-level tests.

---

## Prioritized Issues

### [CRITICAL]
No critical flaws found.

### [MAJOR]

1. **Unproved equivalence and operational specification discrepancies in the $(2, 16)$ $37$-bit congruence-cascade reduction (Section 2 & Conjecture 2):**
   * *Unproved kernel equivalence:* Independent calculation shows $|A_{2, 16}| = 2^{56}$ versus $|V_{2, 16}| = 2^{46}$ ($10$-bit kernel) and $|A_{2, 8}| = 2^{34}$ versus $|V_{2, 8}| = 2^{29}$ ($5$-bit kernel). Bubbling modulo $16$ is absorption into $0 \in V_{2, 16}$, not $0 \bmod 2$ in the strictly larger ambient group $A_{2, 16}$. The proposal neither proves nor verifies on $\ker(A_{2, 16} \to V_{2, 16})$ that a trajectory bubbling in $V_{2, 16}$ cannot retain an odd redundant coordinate in $A_{2, 16} \setminus V_{2, 16}$; thus the two-stage halving cascade is only established as a lower bound on $\mu(2, 16)$, not an equality. (Although equality is placed inside Conjecture 2, Section 2 asserts unconditionally that tracking the cascade brings exact rational determination of $\mu(2, 16)$ within reach.)
   * *Halved states exit the stated $510$-state automaton:* Section 2 specifies evaluating halved even states *"in the $510$-state mod-$2$ quotient of $A_{2, 8}$."* Direct enumeration of the $117{,}784$ reachable states of the $37$-bit quotient shows **$1{,}204$ even states**, whose halved images span **$1{,}204$ distinct states** in $A_{2, 8} \bmod 2$—more than double the $510$ states reachable from the framed root $s_0$.
   * *Transient state count mismatch and ambiguous bit-width notation:* Direct SCC decomposition of the $117{,}784$-state graph yields $1{,}204$ even states, $18$ closed non-even states, and **$116{,}562$** remaining non-even states ($110{,}436$ with strictly positive probability of hitting an even state); none of these matches the reported *"$115{,}372$ transient"* states. Moreover, the notation $(A_{2, 8} \bmod 4,\; A_{2, 16} \setminus A_{2, 8} \bmod 2)$ is ambiguous: reducing $A_{2, 8}$ modulo $4$ using its own moduli gives $28 + 7 = 35$ bits (since $R_{1, 2}$ and $P_{2, 2}$ have order $2$ in $A_{2, 8}$), whereas obtaining $37$ bits requires keeping all $15$ coordinates of $A_{2, 8}$ modulo $4$ as embedded in $A_{2, 16}$ ($15 \times 2 + 7 = 37$).

2. **Severe computational bottleneck in the exact rational extraction benchmark for $\mu(2, 16)$ (Conjecture 2):**
   * While floating-point Jacobi evaluation of the $117{,}784$-state $37$-bit quotient converges in $< 1\text{ s}$ to $\mu(2, 16) \approx 0.213878724910$, Conjecture 2's benchmark calls for solving this system *"over $\mathbb{Q}$ via multi-modular elimination to extract the exact rational fraction for $\mu(2, 16)$."*
   * Direct graph analysis shows that the $117{,}784$-state transition graph contains a **single giant transient SCC of $105{,}520$ states** ($511{,}280$ nonzeros, an expander-like $4$-out-regular directed graph), which induces severe fill-in under direct sparse LU over $\mathbb{F}_p$ and requires $O(N \cdot \text{nnz}) \approx 5 \times 10^{10}$ field operations per prime even for matrix-free Krylov/Wiedemann solvers. Unlike $(2, 8)$ (which collapses to $13$ rational values with denominators dividing $20$), numerical evaluation of the $37$-bit system reveals at least **$3{,}336$ distinct probability values** (at $10^{-10}$ precision), implying large rational bit-lengths (worst-case Hadamard bound $\sim 2.3 \times 10^5$ bits) and hundreds to thousands of independent prime solves for CRT reconstruction.

3. **Overstated "Algebraically proved" provenance for two general theorems (Sections 1, 3, and 4):**
   * *Sharp bubble-exclusion strip ($p \mid (b - 1)$):* The Provenance Summary lists the *"sharp bubble-exclusion strip $0 \le q < \lceil k/r \rceil$"* as algebraically proved, but the text only proves the exclusion half ($0 \le q < \lceil k/r \rceil$ via finite-depth $Y$-induction). Sharpness (existence of nonzero-top-edge bubbles at $q = \lceil k/r \rceil$ for all $p \mid (b - 1)$ and $k \ge 1$) is supported only by two concrete simulated examples ($(3, 2)$ and $(3, 4)$), with no general construction given in the proposal.
   * *$d \ge 3$ Model A vs. Model B $(d - 1)$-dichotomy:* Listed as algebraically proved for general $d \ge 3$ in Section 4, contradicting Section 3's own explicit qualification that the key Model A differencing identities $\Delta_{e_{d-1}} C_1' = (C_{d-1} + B X_d C_{d-1}) + e_d C_{d-1}$ and $\Delta_{e_{d-2}} \cdots \Delta_{e_1} C_{d-1} = C_1$ were *"(verified symbolically for $d = 3, 4, 5$)"* rather than proved for arbitrary $d \ge 3$. (Independent verification confirms that both sharpness in Regime 2 and the $d \ge 3$ Model A/B identities do hold in general, so the mathematical statements are valid, but their proof status in the text is overstated.)

4. **Contradicted causal explanation of non-truncation and unqualified non-algebraicity claim in the Mahler/Christol comparison (Section 3):**
   * The proposal claims that the ray-crossing operator *"fails to truncate when $p \nmid b(b - 1)$ because $b$ and $p$ are multiplicatively independent (breaking $(1 - x)^b \equiv 1 - x^b \pmod p$)."* This causal claim is logically unsound and directly contradicted by the proposal's own Regimes 2 and 3: for $(b, p) = (6, 2)$ ($p \mid b$) and $(b, p) = (3, 2)$ ($p \mid (b - 1)$), $b$ and $p$ are multiplicatively independent and $(1 - x)^b \not\equiv 1 - x^b \pmod p$, yet jet-space truncation succeeds in both cases. The actual obstruction when $p \nmid b(b - 1)$ is that both $b$ and $b - 1$ are units modulo $p$.
   * Calling the ray-crossing limit *"a non-algebraic $b$-Mahler series"* without specifying the ground field is unproved over $\mathbb{Q}(x, y)$ and false over $\mathbb{F}_p(x, y)$ when $b = p^r$, where Salon's multivariate Christol theorem guarantees that $[p^r, p^r]$-automatic mod-$p$ series (including the baseline Conant gasket $(2, 2)$) are algebraic over $\mathbb{F}_p(x, y)$.

5. **Quadratic-exponent state-space explosion leaves the general $m = 2^k$ asymptotic problem and general-$k$ conjectures unresolved (Sections 2 & 4):**
   * Because $|V_{2, 2^k}|$ scales quadratically in bit-length ($2^{17}$ to $2^{84}$ for $k = 2, \dots, 6$) with $> 90\%$ of reachable states lying in a single giant transient SCC, direct finite-state enumeration becomes intractable beyond $k = 4$ at $b = 2$ and $k = 3$ at $b = 3$, and single-step kernel enumeration ($\ker(V_{5, 25} \to V_{5, 5})$ at $5^8 = 390{,}625$ states, $K_5$ at $2^{19} = 524{,}288$ states) hits single-node limits one step higher. Without an analytical classification of the deformed kernel invariants $\Phi_k$ for general $k$, the framework cannot computationally test or resolve Conjectures 2 and 3 for arbitrary $k$, nor settle the baseline open question of determining $\mu(2, 2^k)$ in general or whether $\mu_\infty(2, 2) = 0$. (The proposal candidly acknowledges this scalability ceiling and supplies tractable finite-level falsification tests.)

### [MINOR]

1. **Internal contradiction and epistemic conflation in the Section 1 Mermaid flowchart:**
   * Under the $p \mid b$ branch, the diagram splits directly into `b not = 2 (mod 4)` versus `b = 2 (mod 4), k >= 3`, omitting the requirement $p = 2$. This routes composite-base odd-prime cases such as $(b, m) = (6, 27)$ ($b = 6 \equiv 2 \pmod 4$, $p = 3$, $k = 3$) into the parity-freezing trap branch, directly contradicting Section 2's selection rule and verified computation. The diagram also leaves $p = 2$, $b \equiv 2 \pmod 4$, $k \in \{1, 2\}$ (including $(2, 2)$ and $(2, 4)$) unrouted, and presents the open Conjectures 1 and 3 (`share = 1` and `rational share < 1`) as established consequences without marking them as conjectural.

2. **Logical overstatement in the CRT reduction for bubble existence (Section 1):**
   * The statement *"Analyzing prime-power moduli $m = p^k$ therefore suffices to determine bubble existence"* is invalid in general. CRT yields only a necessary condition for bubble existence (sufficient for non-existence), because prime-power bubble sets can be disjoint. Independent verification for $b = 7, m = 6 = 2 \cdot 3$ on a two-cell starting picture with $(P, R) = (4, 4)$ and $(3, 3)$ confirms bubbles mod $2$ and mod $3$ separately with no simultaneous mod-$6$ bubble at any level.

3. **Omitted load-bearing step in the GD-IFS "no sinks" proof (Section 1):**
   * Justifying that $S_{\mathrm{trans}}$ has no sinks by stating that $M_{e, f}(v) = 0$ for all $e, f$ implies $v$ annihilates all pullbacks of $\mathcal{O}_{b, m}$ and hence $v = 0$ omits the nontrivial step showing that the initial generators $P_{0, 0}$ and $T_0$ themselves lie in $\sum_{e, f} M_{e, f}^T(\mathcal{O}_{b, m})$ (which holds via $T_0 = (M_{0, 1}^T - M_{0, 0}^T)(P_{0, 0})$ and $P_{0, 0} = (M_{1, 1}^T - M_{1, 0}^T - M_{0, 1}^T + M_{0, 0}^T)(P_{0, 0})$).

4. **Localized algebraic and minimality imprecisions in the $p \mid (b - 1)$ Regime 2 exposition (Section 1):**
   * Claiming that *"order-preserving terms carry unit coefficients $b^a \equiv 1 \pmod p$"* is imprecise: the $s_x = s_y = 0$ order-preserving coefficient is $b^{a+c}$ (not $b^a$), and $s_x = 1$ or $s_y = 1$ order-preserving terms carry non-unit coefficients ($\binom{b}{2} b^{a-1} b^c$, or $e_0, f_0$ at order $0$) whenever $p$ is odd, $4 \mid (b - 1)$, or $e_0 = 0 / f_0 = 0$.
   * Under the stated nonzero-top-edge hypothesis ($h(p_0, 0) \not\equiv 0 \pmod p$), the reported counterexamples $(1, 1)$ for $(3, 2)$ and $(2, 2)$ for $(3, 4)$ are minimal in row $q$ ($q = 1, 2$), but not minimal in $(p, q)$: direct simulation shows $(0, 1)$ and $(0, 2)$ are already nonzero-top-edge bubbles when $v(0, q) = 0$. Minimality in both coordinates requires the unstated assumption that the left edge is also nonzero mod $p$.

5. **Incomplete causal link between invariant linear functionals and non-bubble traps (Section 2, Discovery 1):**
   * Explaining why $(3, 27)$ and $(4, 32)$ retain share $1$ via the absence of $M_{e, f}$-invariant *linear* functionals on $K_{2r+1}$ omits that (i) absence of an invariant linear functional does not algebraically exclude non-bubble closed SCCs, and (ii) existence of an invariant linear functional on $K_{2r+1}$ does not guarantee $\mu < 1$ from $s_0$ unless trajectories from $s_0$ actually hit its nonzero level set (a caveat noted in Conjecture 1, but omitted in Section 2).

6. **Undefined terminology and omitted qualifier in the $(2, 2^k)$ mod-$2$ spectral claim (Section 2, Discovery 2):**
   * Immediately after noting that $\ker(\pi) \setminus \{0\} \subset V_{2, 4}$ attains $\rho_2 \approx 3.8493769207$, the text states that for $k \le 8$, *"states projecting to $0 \in V_{2, 2}$ have mod-$2$ spectral radius $2 < \rho_2$."* Because *"mod-$2$ spectral radius"* is never formally defined (referring to $A_{2, 2^k} \bmod 2$ rather than $V_{2, 2^k}$) and the qualifier *"transient"* is omitted from the clause (for $k \ge 3$, $A_{2, 2^k} \bmod 2$ also contains absorbing trap SCCs projecting to $0 \in V_{2, 2}$ with spectral radius $4 > \rho_2$), the consecutive statements appear contradictory on their face.

7. **Implicit dependency and terminological ambiguity in the $(2, 8)$ mod-$2$ verification (Section 2, Discovery 3):**
   * Calling the $510$-state mod-$2$ reduction of $A_{2, 8}$ an *"independent"* verification of $\mu(2, 8) = 17/40$ omits the bridge proving that hitting $0 \bmod 2$ in $A_{2, 8}$ is necessary and sufficient for bubbling modulo $8$ (which depends on the $K_3$/$\Phi$ dichotomy and the freezing of $\Phi$ on $2 V_{2, 4}$).
   * Echoing `co-scientist-brief.md`, the phrase *"all other prefix sums of order at most $2$"* does not clarify that this means per-axis order $\max(a, c) \le 2$ rather than total order $a + c \le 2$ (terms such as $X Y^2 R$, $X Y^2 P$, $X^2 Y P$, and $X^2 Y^2 P$ have total order $3$ or $4$).

8. **Notational, normalization, rounding, and causal slips in the $(2, 16)$ and $(2, 32)$ higher-lift analysis (Section 2):**
   * Describing the $K_4$ / $V_{2, 16}$ invariant as *"the $2^1$-bit lift of $\Phi$"* and writing *"$\Phi' - \Phi \pmod 4$"* is algebraically imprecise: direct membership testing shows neither $4(X^2 Y^2 P + X Y^2 R)$ nor $4(X + 1)Y^2 T_0$ belongs to $\mathcal{O}_{2, 16} \pmod{16}$; the true invariant generator is $\phi_4 = 4(X Y^2 R + 3 X^2 Y^2 P) = 4(X Y^2 R - X^2 Y^2 P) \pmod{16}$.
   * At $k = 5$, writing $4(X^3 Y^2 P + X^2 Y^3 P + X^2 Y^2 R + X Y^3 R) \pmod 8$ silently switches normalization relative to $\Phi$ (in $\mathbb{Z}/32\mathbb{Z}$, these terms carry coefficient $16 \pmod{32}$, appearing as $4(\dots) \pmod 8$ only after dividing the functional by $4$, where the order-$4$ part is $X Y^2 R + 7 X^2 Y^2 P \pmod 8$).
   * The upper bound on reachable states of $Q_4$ is rounded as $\sim 1.49 \times 10^6$, whereas $2 \times 739{,}032 = 1{,}478{,}064 \approx 1.48 \times 10^6$.
   * Citing the mod-$4$ variation of the diagonal self-coupling of $X^2 Y^2 P$ ($25 \equiv 1$ vs. $31 \equiv 3 \pmod 4$) as preventing a conserved $\mathbb{Z}/4\mathbb{Z}$-linear lift of $\Phi$ only rules out lifting $X^2 Y^2 P$ alone; ruling out conserved $\mathbb{Z}/4\mathbb{Z}$-linear combinations with off-diagonal jet terms relies on the full Smith normal form computation.

9. **Primal vs. dual conflation in the Cartier operator equivalence (Section 3):**
   * Stating that $M_{e_0, f_0}$ is *"algebraically identical to applying"* $\Lambda_{b, e_0}^x \Lambda_{b, f_0}^y$ to the rational-prefix generating-series basis conflates primal and dual actions: applying $\Lambda_{b, e_0}^x \Lambda_{b, f_0}^y$ to the series basis yields the dual pullback $M_{e_0, f_0}^T$ on coordinate functionals, while obtaining the primal action $M_{e_0, f_0}$ on cell jets requires evaluating the resulting series at $(x, y) = (0, 0)$.

10. **Omitted definitions and compressed proof-sketch steps in $d \ge 3$ (Section 3):**
    * The face-colour functions $f_j(p_1, 0, \dots, 0)$ and difference operators $\Delta_{e_k}$ are used without formal definition.
    * The Model A dimension-descent sketch omits noting that $S_d$ remains present as a frozen additive term in $C_1, \dots, C_{d-1}$ on the boundary hyperplane $x_d = 0$ (where it cancels under $\Delta_{e_{d-2}}$ and in $C_1' - C_1$), and the Model B sketch omits the level-$(n + 1)$ lift-lemma step $(X_d')^{j+1}(\Delta_{e_k} S_k') = b^{j+1} X_d^{j+1} S_{k+1}$ (requiring $L \nmid b$ at each $k$) while citing $\det A = \pm 1$ heuristically.

11. **Overgeneralized $2$-torsion claim for $\mathrm{Ext}^1_R$ over $\mathbb{Z}_p$ and programmatic depth of the ring/profinite remarks (Section 3):**
    * Asserting that over *"a non-self-injective ring such as $\mathbb{Z}$ or $\mathbb{Z}_p$"*, $\mathrm{Ext}^1_R(\mathcal{F}_R / \mathcal{O}_{b, R}, R)$ *"is nonzero at $b = 2$ due to $2$-torsion in $\mathcal{F}_R / \mathcal{O}_{2, R}$"* is false for $R = \mathbb{Z}_p$ with any odd prime $p \ge 3$, where $2$ is a unit and no $2$-torsion exists (and for general higher-global-dimension non-self-injective rings, $2$-torsion alone does not guarantee $\mathrm{Ext}^1_R \neq 0$ without checking $\mathrm{Ext}^2_R$).
    * The base-$p$ Monna map is referenced without an explicit formula, and the $\mathrm{Ext}^1_R$ / profinite $\widehat{V}_{b, p}$ subsection remains largely programmatic without feeding back into the main finite-level invariants.

12. **Wording inaccuracy for $|A_{6, 4}|$ and branching-factor density in Conjecture 1 (Section 4):**
    * Referring to *"the $54{,}016$-state coordinate-aligned $A_{6, 4}$"* omits the qualifier *reachable*: the ambient group has order $|A_{6, 4}| = 2^{19} = 524{,}288$ ($54{,}016$ is its reachable subgraph from $s_0$, while $V_{6, 4}$ has $30{,}720$ reachable states). Additionally, at $b = 6$ ($b^2 = 36$ outgoing edges per state vs. $4$ at $b = 2$), exact rational solving of the $V_{6, 4} \times \mathbb{F}_2$ cocycle system faces denser transition matrices unless small-order lumpability occurs.

13. **Omission of McIlroy's prior algebraic note on the baseline Conant gasket ($b = 2, m = 2$):**
    * Although OEIS A328078 and A328080 are cited, the proposal omits Douglas McIlroy's prior note *"Reasoning about the Conant Gasket"* (linked directly on OEIS A328078), which gave an algebraic recurrence formulation and proved slabwise periodicity and nesting properties for the baseline $b = m = 2$ case.

## How this idea was made

**Derived from:**

- Observability Submodules and Cocycle Reduction Explain the 17/40 Bubble Share (`prudent-delta-giraffe`): `cosci/run-1/abandoned/observability-submodules-and-cocycle-reduction-explain-the-1-5f8d1bfc.md`
- Use a p-adic jet trichotomy to explain the 17/40 bubble share (`nice-marigold-snail`): `cosci/run-1/abandoned/use-a-p-adic-jet-trichotomy-to-explain-the-17-40-bubble-shar-2a5a29e0.md`
- Factored Mahler Matrices and Prefix-Sum Jets Analyze Ray-Crossing Dynamics (`giving-lightning-jay`): `cosci/run-1/abandoned/factored-mahler-matrices-and-prefix-sum-jets-analyze-ray-cro-bb39db6b.md`

This idea was abandoned.

**Ideas derived from this one:**

- Local Jet-Space Architecture and p-Adic Valuation Trichotomy Govern Ray-Crossing Dynamics (`noble-hyacinth-rabbit`): `cosci/run-1/high-potential/local-jet-space-architecture-and-p-adic-valuation-trichotomy-1d09c70a.md`
- Observability Submodules and F₂-Cocycles Reveal the 17/40 Bubble Share in Conant Gaskets (`steadfast-opal-eagle`): `cosci/run-1/high-potential/observability-submodules-and-f2-cocycles-reveal-the-17-40-bu-8fb89559.md`
- Apply p-adic jet trichotomy and coordinate-aligned quotients to study Conant gaskets (`authentic-citron-bobcat`): `cosci/run-1/high-potential/apply-p-adic-jet-trichotomy-and-coordinate-aligned-quotients-d4aa82f7.md`

## References
<!-- citation_style: ieee -->

[141] S. Verma, [**Hausdorff dimension and infinitesimal similitudes on complete metric spaces**](https://arxiv.org/abs/2101.07520), *arxiv.org*, 2021.

[151] [**A328078 - OEIS**](https://oeis.org/A328078), *oeis.org*.

[428] J. Evans, [**The Entropy and Hausdorff Dimension of self-similar sets**](https://arxiv.org/abs/2012.00177), *arxiv.org*, 2020.

[429] V. Chousionis, D. Leykekhman, and M. Urbański, [**The dimension spectrum of graph directed Markov systems**](https://arxiv.org/abs/1802.01125), *arxiv.org*, 2018.

[498] E. Rowland and J. Shallit, [**Automatic sets of rational numbers**](https://arxiv.org/abs/1110.2382), *arxiv.org*, 2011. 10.1142/S0129054115500197

[506] R. J. Fokkink, C. Kraaikamp, and J. Shallit, [**Hankel Matrices for the Period-Doubling Sequence**](https://arxiv.org/abs/1511.06569), *arxiv.org*, 2015.

[507] [**References - Cambridge University Press & Assessment**](https://www.cambridge.org/core/services/aop-cambridge-core/content/view/769410CC458669F5B795CE6D9D90C464/9781108745246bib1_330-349.pdf/bibliography.pdf), *cambridge.org*.

