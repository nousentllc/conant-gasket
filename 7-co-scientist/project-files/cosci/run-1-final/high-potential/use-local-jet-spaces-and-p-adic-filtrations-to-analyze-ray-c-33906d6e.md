# Use Local Jet Spaces and p-Adic Filtrations to Analyze Ray-Crossing Dynamics

**Goal:** Abstract & Intersectional Structure of the Conant Gasket
**Status:** HIGH POTENTIAL
**Review score:** 4.0 / 5
**Tournament record:** 9 won, 0 lost, 8 drawn of 17
**Generated on:** December 31, 2026

---

> ### Agent Insights
>
> The proposal successfully reformulates the operator through local jet spaces and filtrations, offering solid algebraic foundations and verified invariants across multiple parameter regimes. However, notable technical gaps remain, including minor domain mismatches in asymptotic recursions, scalability bottlenecks in exact rational recovery, and ambiguities in higher-dimensional cochain extensions. Addressing these analytical boundary conditions and computational constraints will be essential for fully establishing the proposed asymptotic universality and extending the framework to non-abelian structures.

## Abstract

The proposed framework lifts the nonlocal $(b, m)$ ray-crossing operator to a local jet space of iterated strict prefix sums, where cell subdivision acts via coordinate- and level-independent linear endomorphisms equivalent to bivariate radix-$b$ Cartier operators on a factored $2 \times 2$ matrix $b$-Mahler system. Decomposing $\mathbb{Z}/m\mathbb{Z}$ into prime powers $p^k$ and constructing minimal coordinate-aligned jet quotients alongside dual observability quotients $V_{b, m}$ partitions the parameter space into three $p$-adic regimes: non-degenerate coprime ($p \nmid b(b-1)$, yielding infinite observability and no framed bubbles), degenerate coprime ($p \mid b-1$, exhibiting $\mathrm{SL}_2$ shear dynamics and a sharp bubble-exclusion strip), and divisible ($p \mid b$, producing finite-state Markov quotients with rational bubble shares and exact Hausdorff dimensions for the non-bubble fractals). Within the $p \mid b$ regime, a bottom-up filtration and Freshman's-Dream mod-$p$ contraction theorem prove that the bubble share is identically $1$ whenever $p$ is odd or $4 \mid b$, while proving exact invariance of the $17/40$ first-stage hitting probability for $b = 2$, $k \ge 3$ and deriving a recursive halving cascade for $(2, 2^k)$; dually, a top-down precision filtration isolates nontrivial trapping exclusively to $b \equiv 2 \pmod 4$ via a tower of invariant $\mathbb{F}_2$-functionals $\Phi_k$, non-split $2$-group extensions, and a nonvanishing monoid-cohomology Bockstein obstruction preventing $\mathbb{Z}/4\mathbb{Z}$ lifts. Finally, the proposal extends these structures to discrete cubical cochain complexes—exposing a $(d-1)$-divisibility collapse in $d \ge 3$ all-crossings hyperplane generalizations—and to non-abelian finite groups via path-ordered products that reveal commutator revival in $S_3$ and discrete Chen iterated-integral cocycles in $Q_8$, paired with explicit finite-level benchmarks and falsifiable conjectures.

## Attributes

| Attribute | Value |
|---|---|
| Mathematical Framework | p-adic Dynamics |
| Evidence Strength | 4 |
| Correctness | 4 |
| Novelty | 4 |
| Feasibility | 3 |

## Core Hypothesis and Innovations

### Overview: Local Jet-Space Architecture, \(p\)-Adic Filtrations, and Structural Extensions

Although the \((b, m)\) ray-crossing operator in `co-scientist-brief.md` is defined globally via nonlocal horizontal and vertical strict prefix sums \((X, Y)\), its dynamics become strictly local when each cell is lifted to the infinite jet vector of all iterated strict prefix sums \(P(a, c) := X^a Y^c P\) and \(R(a, c) := X^a Y^c R\) (\(a, c \ge 0\)). Passing from a parent cell to child \((e_0, f_0) \in \{0, \dots, b - 1\}^2\) acts on this jet space via \(b^2\) coordinate- and level-independent integer linear endomorphisms \(M_{e_0, f_0}\), algebraically identical to applying bivariate radix-\(b\) Cartier section operators to a factored \(2 \times 2\) matrix \(b\)-Mahler equation.

Decomposing \(\mathbb{Z}/m\mathbb{Z}\) by the Chinese Remainder Theorem into prime-power factors \(p^k \parallel m\) partitions the parameter space into three sharp \(p\)-adic regimes: non-degenerate coprime (\(p \nmid b(b-1)\)), degenerate coprime (\(p \mid (b-1)\)), and divisible (\(p \mid b\)). Within the divisible regime \(p \mid b\), two dual \(p\)-adic filtrations of the minimal coordinate-aligned jet quotient \(A_{b, p^k}\) govern the entire bubble phenomenology:
1. A **bottom-up filtration** \(p^j A_{b, p^k} \cong A_{b, p^{k-j}}\) with \(\mathbb{F}_p\)-graded pieces \(E_k = A_{b, p^k} / p A_{b, p^k}\) yields a Freshman's-Dream mod-\(p\) contraction theorem that **proves** the universal share-\(1\) dichotomy \(\mu(b, p^k) = 1\) whenever \(p\) is odd or \(4 \mid b\) (for all \(k \ge 1\) and all starting pictures), and proves exact invariance of the first-stage hitting probability \(\alpha_k = 17/40\) for all \(k \ge 3\) at \(b = 2\).
2. A **top-down precision filtration** with single-step kernels \(K_k(A) = \ker(A_{b, 2^k} \to A_{b, 2^{k-1}})\) explains why nontrivial trapping occurs exclusively for \(b \equiv 2 \pmod 4\), via an infinite tower of deformed \(\mathbb{F}_2\)-invariants \(\Phi_k \in K_k(A)^*\), a non-split abelian \(2\)-group extension hierarchy \(Q_k(A) = A_{b, 2^k} / \ker \Phi_k\), and a nonvanishing monoid-cohomology Bockstein obstruction \(\beta_k^{(\chi)}([\Phi_k]) \in H^1(\Sigma_b, K_{k-1}(A)^*)\) preventing \(\mathbb{Z}/4\mathbb{Z}\) lifts.

Beyond the planar abelian setting, the same structure lifts to discrete cubical cochain complexes (exposing a \((d-1)\)-divisibility collapse in \(d \ge 3\) hyperplane generalizations and a complementary \(k\)-cochain pairing) and to non-abelian finite groups via path-ordered cumulative products (where commutator subgroups revive Conant-gasket blanks and introduce discrete Chen iterated-integral cocycles).

```mermaid
flowchart TD
    A["Global (b, m) ray-crossing operator"] --> B["Lift to prefix-sum jet space J (factored b-Mahler)"]
    B --> C["CRT split to prime-power moduli p^k"]
    B --> L["Cubical cochains & d >= 3 generalizations"]
    B --> N["Non-abelian path-ordered group operators"]
    C --> D["p divides neither b nor b-1"]
    D --> E["Infinite observability; no framed bubbles"]
    C --> F["p divides b-1"]
    F --> G["Linear truncation A'(b, p^k); SL(2) shear & exclusion strip"]
    C --> H["p divides b"]
    H --> I["Quadratic truncation A(b, p^k) & dual quotient V(b, p^k)"]
    I --> J["p odd or 4 | b: mod-p contraction proves share = 1 for all k"]
    I --> K["b = 2 mod 4, k >= 3: Phi_k trap, Bockstein H^1 obstruction, halving cascade"]
```

---

### 1. Exact Local Jet Quotients, Dual Observability, and the \(p\)-Adic Trichotomy

#### Closed-Form Subdivision Coefficients and Universal Jet Quotients

With \(B = b - 1\) and \(0 \le e, f < b\), expanding the baseline recurrences \(R' = T_e = R + B(XP) + eP\) and \(P' = P + B(YT_e) + fT_e\) in the binomial basis \(\binom{e}{s_x}\binom{f}{s_y}\) (\(s_x, s_y \in \{0, 1\}\)) gives
$$R' = (R + B XP) + eP, \qquad P' = (P + B YR + B^2 XYP) + eB(YP) + f(R + B XP) + efP.$$
Both recurrences and the one-dimensional lift lemma of `co-scientist-brief.md` hold unchanged on the boundary \(p = 0\) or \(q = 0\), where strict prefix sums vanish. Because \(X\) and \(Y\) commute along independent axes, every child jet \(P'(a, c)\) and \(R'(a, c)\) at \((bp + e_0, bq + f_0)\) is an exact \(\mathbb{Z}\)-linear combination of parent jets \(P(u, v), R(u, v)\) (\(0 \le u \le a + 1\), \(0 \le v \le c + 1\)) with axis-factorized coefficients \(c_u(b, a, s_x, e_0)\, c_v(b, c, s_y, f_0)\).

Expanding the 1D block contribution \(g_s(d) = \sum_{f=0}^{b-1} \binom{f}{s}\binom{bd + f_0 - f - 1}{j - 1}\) in the Newton basis \(\binom{d-1}{i-1}\) via forward differences gives exact closed forms for all \(j \ge 0\), \(0 \le i \le j\), and \(0 \le f_0 < b\) (with \(c_{-1} := 0\)):
$$c_i(b, j, 0, f_0) = \sum_{t=0}^{i} (-1)^{i - t} \binom{i}{t} \binom{bt + f_0}{j}, \qquad c_i(b, j, 1, f_0) = c_i(b, j + 1, 0, f_0) - b\, c_{i - 1}(b, j, 0, f_0).$$
In particular, \(c_0(b, j, s, f_0) = \binom{f_0}{j + s}\), \(c_j(b, j, 0, f_0) = b^j\), \(c_j(b, j, 1, f_0) = \binom{b}{2} b^{j-1}\) (\(j \ge 1\)), and \(c_{j-1}(b, j, 0, f_0) = b^{j-1} f_0 + \binom{b}{2} b^{j-2}(j - 1)\) (\(j \ge 2\)). *(Analytically derived and verified against direct iterated prefix sums for \(b \in \{2, \dots, 6\}\), \(s \in \{0, 1\}\), \(0 \le j \le 5\), all \(0 \le f_0 < b\).)*

Let \(\mathcal{J}\) be the free abelian group on \(\{P(a, c), R(a, c)\}_{a, c \ge 0}\) with child endomorphisms \(M_{e_0, f_0}: \mathcal{J} \to \mathcal{J}\).

**Theorem 1 (Coordinate-aligned jet quotient for \(p \mid b\); proved universally).** *Fix \(b \ge 2\), a prime \(p \mid b\) with \(r = v_p(b) \ge 1\), and \(k \ge 1\). Define deficits \(d_P(a, c) = \binom{a}{2} + \binom{c}{2}\), \(d_R(a, c) = \binom{a+1}{2} + \binom{c}{2}\), and precisions \(w_Q(a, c) = \max(0, k - r\, d_Q(a, c))\) (\(Q \in \{P, R\}\)). Then the finite abelian \(p\)-group*
$$A_{b, p^k} = \bigoplus_{a, c \ge 0} \left(\mathbb{Z}/p^{w_P(a, c)}\mathbb{Z} \;\oplus\; \mathbb{Z}/p^{w_R(a, c)}\mathbb{Z}\right)$$
*is closed under all \(b^2\) child maps \(M_{e_0, f_0}\), which determine \((P, R) \pmod{p^k}\) at all descendants, and is the minimal coordinate-aligned quotient of \(\mathcal{J}\) determining \(P \pmod{p^k}\) at all descendants.*

*Proof sketch.* Closure requires \(v_p(C_{\mathrm{term}}) \ge r(d_Q(\alpha, \gamma) - d_{Q'}(a, c))\) for every parent-to-child term. Because \(\binom{i+1}{2} - \binom{j}{2}\) equals \(j\) when \(i = j\) and is \(\le 0\) when \(i \le j - 1\), \(v_p(c_j(b, j, 0, f_0)) = rj\) and \(v_p(c_i) \ge 0\) immediately yield \(v_p(c_i(b, j, 0, f_0)) \ge r(\binom{i+1}{2} - \binom{j}{2})\) for all \(0 \le i \le j\), proving closure across all \(10\) terms of \(R'\) and \(P'\) without non-leading valuation estimates. Coordinate-aligned minimality follows by tracing unique-source terms: \(fB(XP)\) at \(f_0 = 1\) along \(c = 0\), \(eB(YP)\) at \(e_0 = 1\) along \(a = 0\), \(B^2(XYP)\) for all \(a, c \ge 0\), and \(fR\) (\(c = 0\)) together with \(B(YR)\) (\(c \ge 1\)) for \(R(a, c)\). \(\blacksquare\)

**Theorem 2 (Coordinate-aligned jet quotient for \(p \mid (b - 1)\); proved universally).** *Fix \(b \ge 2\), a prime \(p \mid (b - 1)\) with \(r' = v_p(b - 1) \ge 1\), and \(k \ge 1\). With \(w'_P(a, c) = w'_R(a, c) = \max(0, k - r'(a + c))\), the finite abelian \(p\)-group \(A'_{b, p^k} = \bigoplus_{a, c \ge 0} (\mathbb{Z}/p^{w'_P(a, c)}\mathbb{Z} \oplus \mathbb{Z}/p^{w'_R(a, c)}\mathbb{Z})\) is closed under all \(b^2\) child maps and is the minimal coordinate-aligned quotient determining \(P \pmod{p^k}\) at all descendants.*

*Proof sketch.* Every term shifting jet order by \((\delta_x, \delta_y) \in \{0, 1\}^2\) carries \(B^{\delta_x + \delta_y}\) of valuation \(r'(\delta_x + \delta_y)\), proving closure; minimality follows by induction on \(a + c\) using only \(s = 0\) and \(j = 0\) unique-source terms where \(b\) is a \(p\)-adic unit. \(\blacksquare\)

For \(p \mid b\), active generators fill the quarter-disk \(\binom{a}{2} + \binom{c}{2} < k/r\), giving \(N_k \sim \pi k / r\) and \(\log_p |A_{b, p^k}| \sim \frac{\pi}{2} k^2 / r\). For \(p \mid (b-1)\), setting \(m = \lceil k/r' \rceil\) gives \(N'_k = m(m + 1) \sim k^2/(r')^2\) and \(\log_p |A'_{b, p^k}| \sim k^3/(3(r')^2)\). On both quotients, the framed root \(s_0 = (P = 1, R = 1, \text{higher jets } 0)\) satisfies \(M_{0, 0}(s_0) = s_0\), so level-\(n\) arrays nest into a 2D \([b, b]\)-automatic sequence (Salon 1986, 1987 [cite: 164, 166, 353]; Allouche and Shallit 2003, Ch. 14).

#### Dual Observability Quotients, Composite Coupling, and Fractal Dimension

A cell is locally blank modulo \(m\) when \(\Omega(x) := (P(0, 0),\, R(0, 0) + B P(1, 0)) \equiv (0, 0) \pmod m\). Let \(\mathcal{O}_{b, m}\) be the minimal \(M_{e, f}^T\)-invariant submodule of the finitely supported dual \(\mathcal{F}_m\) containing \(\Omega_1, \Omega_2\), and define the **dual observability quotient** \(V_{b, m} := \mathrm{Hom}_{\mathbb{Z}/m\mathbb{Z}}(\mathcal{O}_{b, m}, \mathbb{Z}/m\mathbb{Z})\). Because \(\mathbb{Z}/m\mathbb{Z}\) is a self-injective (Frobenius) ring, \(V_{b, m} \cong \mathcal{J}_m / \mathcal{O}_{b, m}^\perp\), so \(0 \in V_{b, m}\) is the unique bubble state. When \(p \mid b\), \(V_{b, p^k} \cong A_{b, p^k} / \mathcal{B}_{b, p^k}\), where the bubble subgroup \(\mathcal{B}_{b, p^k} \le A_{b, p^k}\) is the annihilator of the finite \(p\)-adic Hermite Normal Form (HNF) closure of \(\{\Omega_1, \Omega_2\}\) under pullbacks \(r_i M_{e, f} \bmod p^k\).

This yields a three-way \(p\)-adic trichotomy for \(m = p^k\):
1. **Non-degenerate coprime (\(p \nmid b(b-1)\)):** \(B b^j\) is a unit for all \(j\), so \(\mathcal{O}_{b, p}\) is infinite-dimensional and any starting picture with top edge nonzero mod \(p\) is bubble-free.
2. **Degenerate coprime (\(p \mid (b-1)\), \(r' = v_p(b-1)\)):** \(V_{b, p^k}\) is finite (quotienting \(A'_{b, p^k}\)). Framed pages remain bubble-free for all \(k \ge 1\) because \(V_{b, p} \cong \mathbb{F}_p^2\) evolves via \(\mathrm{SL}_2(\mathbb{F}_p)\) shears preserving \((1, 1) \not\equiv (0, 0)\). For arbitrary nonzero-top-edge pictures, finite-depth \(Y\)-induction proves a **sharp bubble-exclusion strip**: no cell in rows \(0 \le q < \lceil k/r' \rceil\) can bubble modulo \(p^k\), whereas bubbles exist starting at row \(q = \lceil k/r' \rceil\) (verified at \((1, 1)\) for \((3, 2)\) and \((2, 2)\) for \((3, 4)\)).
3. **Divisible (\(p \mid b\)):** \(V_{b, p^k}\) is finite. A uniformly random point in \([0, 1]^2\) induces a finite-state Markov chain \((P_{\mathrm{MC}} h)(v) = b^{-2} \sum_{e, f} h(M_{e, f} v)\) on the reachable set \(S \subseteq V_{b, p^k}\), so the asymptotic bubble share \(\mu(b, p^k)\) is **always an exact rational number**. When \(\{0\}\) is the unique absorbing strongly connected component (SCC) and \(\log_b \rho(A_{\mathrm{trans}}) > 1\), the multigraph extension of Mauldin and Williams (1988) [cite: 141, 428, 429] and Theorem A of Block Gorman and Schulz (2022) for closed \(b\)-automatic subsets of \([0, 1]^2\) give the exact Hausdorff dimension \(\dim_H = \log_b \rho(A_{\mathrm{trans}})\) for the non-bubble fractal, where \(\rho(A_{\mathrm{trans}})\) is the spectral radius of the transient multigraph adjacency matrix on \(S \setminus \{0\}\).

For composite \(m = \prod_{i=1}^s p_i^{k_i}\), \(V_{b, m} \cong \prod_i V_{b, p_i^{k_i}}\) driven by the *same* shared child word \(\omega\), so \(\mu(b, m) = \mathbb{P}(\bigcap_i E_i)\): it vanishes if any \(p_i \nmid b\), equals \(\mu(b, p_{i_0}^{k_{i_0}})\) unconditionally if every other \(p_j \mid b\) has share \(1\), and otherwise is an exact rational bounded by the Fréchet inequalities.

#### Factored \(b\)-Mahler System and Automaticity Contrast

Encoding \((P_n, R_n)\) as formal power series in \(\mathbb{Z}[[x, y]]^2\) (with \(\Phi_k(z) = (1 - z^k)/(1 - z)\)) yields an exact factored \(2 \times 2\) matrix \(b\)-Mahler equation:
$$\begin{pmatrix} \widehat{P}_{n+1}(x, y) \\ \widehat{R}_{n+1}(x, y) \end{pmatrix} = \begin{pmatrix} \Phi_b(y) & \frac{y}{1 - y}\Phi_{b-1}(y) \\ 0 & \Phi_b(y) \end{pmatrix} \begin{pmatrix} \Phi_b(x) & 0 \\ \frac{x}{1 - x}\Phi_{b-1}(x) & \Phi_b(x) \end{pmatrix} \begin{pmatrix} \widehat{P}_n(x^b, y^b) \\ \widehat{R}_n(x^b, y^b) \end{pmatrix}.$$
The jet maps \(M_{e_0, f_0}\) coincide with applying bivariate radix-\(b\) Cartier section operators \(\Lambda_{b, e_0}^x \Lambda_{b, f_0}^y\) to the rational-prefix basis \((\frac{x}{1-x})^a (\frac{y}{1-y})^c \widehat{F}(x, y)\). Whereas Christol–Salon–Denef–Lipshitz established \(p\)-automaticity modulo \(p^k\) for algebraic power series and rational diagonals [cite: 159, 356, 702] in base \(p\), and Rowland–Yassawi (2015, 2024) provided constructive algorithms and minimal automaton size bounds for these sequences modulo prime powers [cite: 356] (Eric Rowland and Reem Yassawi, *Automatic congruences for diagonals of rational functions*, J. Theor. Nombres Bordeaux 27(1), 2015 [cite: 356], and *Algebraic power series and their automatic complexity II: modulo prime powers*, arXiv:2408.00750, 2024 [cite: 159]), this top-down (MSD-first) \(b\)-Mahler system yields finite-state automaticity for arbitrary composite bases \(b\) whenever \(p \mid b\) or \(p \mid (b-1)\) via \(p\)-adic pole truncation. Over non-self-injective rings such as \(\mathbb{Z}\) or \(\mathbb{Z}_p\), the map \(\mathcal{J}_R / \mathcal{O}_{b, R}^\perp \hookrightarrow \mathrm{Hom}_R(\mathcal{O}_{b, R}, R)\) has nontrivial cokernel \(\mathrm{Ext}^1_R(\mathcal{F}_R / \mathcal{O}_{b, R}, R)\). For \(p \mid b\), the inverse limits \(\widehat{A}_{b, p} = \varprojlim_k A_{b, p^k}\) and \(\widehat{V}_{b, p} = \varprojlim_k V_{b, p^k}\) are compact profinite \(\mathbb{Z}_p\)-modules; finite-level \(\mathbb{Z}_p\)-bubbles on the framed square are empty (by \(\mathbb{Z} \hookrightarrow \mathbb{Z}_p\) and the coprime no-bubble theorem), while \(\mu_\infty(b, p) := \lim_{k \to \infty} \mu(b, p^k)\) measures points bubbling modulo \(p^k\) at \(k\)-dependent depths (matching 2D Haar measure on \(\mathbb{Z}_p^2\) via the Monna map [cite: 263, 703] when \(b = p^r\)).

---

### 2. Bottom-Up \(p\)-Adic Filtration, Universal Share-\(1\) Dichotomy, and Halving Cascades

For every \(b \ge 2\), prime \(p \mid b\) (\(r = v_p(b) \ge 1\)), and \(0 \le j \le k\), multiplying by \(p^j\) shifts each active precision \(w_g(k) = \max(0, k - r d_g)\) to \(w_g(k - j)\), inducing an exact \(\{M_{e, f}\}\)-module isomorphism
$$p^j A_{b, p^k} \;\cong\; A_{b, p^{k-j}} \qquad (0 \le j \le k).$$
The top graded piece \(E_k := A_{b, p^k} / p A_{b, p^k} \cong \mathbb{F}_p^{N_k}\) is acted on by \(M_{e_0, f_0} \bmod p\), which retains only *unit* entries (\(v_p(\mathrm{coeff}) = 0\))—in sharp contrast to \(K_k(A)\), which retains *tight* entries (\(v_p(\mathrm{coeff}) = r(d_g - d_{g'})\)).

**Lemma (Freshman's-Dream mod-\(p\) vanishing).** *For all \(b \ge 2\), prime \(p \mid b\) with \(p^r \parallel b\), \(j \ge 0\), \(0 \le f_0 < b\), and \(s \in \{0, 1\}\),*
$$c_i(b, j, 0, f_0) \equiv 0 \pmod p \quad \forall\, i > \lfloor j / p^r \rfloor, \qquad c_i(b, j, 1, f_0) \equiv 0 \pmod p \quad \forall\, i > \lfloor (j + 1) / p^r \rfloor.$$

*Proof.* In \(\mathbb{Z}[z]\), \(\sum_{j \ge 0} c_i(b, j, 0, f_0) z^j = (1 + z)^{f_0}((1 + z)^b - 1)^i\). Writing \(b = p^r m\) and reducing modulo \(p\) gives \(((1 + z)^b - 1)^i = ((1 + z^{p^r})^m - 1)^i \in z^{i p^r} \mathbb{F}_p[z]\), so \([z^j] \equiv 0 \pmod p\) for \(j < i p^r\). For \(s = 1\), \(c_i(b, j, 1, f_0) \equiv c_i(b, j + 1, 0, f_0) \pmod p\) since \(p \mid b\). \(\blacksquare\)

**Theorem 3 (Joint nilpotency of higher mod-\(p\) jet kernels; proved universally).**
1. *If \(p^r \ge 3\) (i.e., \(p\) is odd or \(4 \mid b\)), then for every \(k \ge 1\), \(\ker(E_k \to E_1)\) is jointly nilpotent under \(\{M_{e_0, f_0} \bmod p\}\) of index \(L_k \le \max_{(Q, a, c) \in E_k} \max(a, c)\).*
2. *If \(p^r = 2\) (i.e., \(b \equiv 2 \pmod 4\), \(p = 2\)), then for every \(k \ge 3\), \(\ker(E_k \to E_3)\) is jointly nilpotent under \(\{M_{e_0, f_0} \bmod 2\}\).*

*Proof.* By the Lemma, every parent jet \((u, v)\) entering \(P'(a, c)\) or \(R'(a, c)\) modulo \(p\) satisfies \(u \le \max(\lfloor a/p^r \rfloor + 1, \lfloor (a+1)/p^r \rfloor)\) and \(v \le \max(\lfloor c/p^r \rfloor + 1, \lfloor (c+1)/p^r \rfloor)\) (and \(u \le \lfloor a/p^r \rfloor\) for \(R\) in \(R'\)). For \(p^r \ge 3\), this bound is strictly less than \(x\) for all \(x \ge 2\), while the only generators in \(\ker(E_k \to E_1)\) with \(\max(a, c) = 1\) are \(R(1, 0), R(1, 1)\), whose rows depend only on \(E_1\). For \(p^r = 2\), the bound is strictly less than \(x\) for all \(x \ge 3\), while the only generators outside \(E_3\) with \(\max(a, c) \le 2\) are \(R(2, 0), R(2, 1), R(2, 2)\), whose rows depend only on \(E_3\). Thus \(\ell(Q, a, c) = \max(a, c)\) strictly decreases at every step on the respective kernels. \(\blacksquare\)

This contraction theorem yields two immediate structural consequences:

**Theorem 4 (Universal Share-\(1\) Dichotomy outside \(b \equiv 2 \pmod 4\); proved universally).** *For every integer \(b \ge 2\), every prime \(p \mid b\) such that either \(p\) is odd or \(4 \mid b\), every \(k \ge 1\), and every arbitrary starting picture, there exists an explicit finite child word \(W_k\) annihilating \(A_{b, p^k}\) identically (\(M_{W_k} = 0\)). Consequently, \(\mu(b, p^k) = 1\) for all \(k \ge 1\).*

*Proof.* On the \(6\)-generator space \(E_1 = A_{b, p}\), \(p^r \ge 3\) implies \(\binom{b}{2} \equiv 0 \pmod p\) and \(B \equiv -1 \pmod p\), so \(M_{e_0, f_0} \bmod p\) depends only on \(e_0, f_0, \binom{e_0}{2}, \binom{f_0}{2} \pmod p\). Direct symbolic multiplication on \(E_1\) gives the exact \(6 \times 6\) zero matrix for the length-\(3\) word
$$w = \begin{cases} (0, 0)(p - 1, 1)(0, 1) & \text{if } p \text{ is odd } (p - 1 < b), \\ (0, 0)(1, 0)(0, 1) & \text{if } p = 2, \; 4 \mid b. \end{cases}$$
Setting \(u_k := w \cdot (0, 0)^{L_k}\) (with \(L_k\) from Theorem 3(1)), \(M_{u_k}\) maps \(E_k\) into \(\ker(E_k \to E_1)\) and annihilates it, so \(M_{u_k}(A_{b, p^k}) \subseteq p A_{b, p^k}\). Iterating \(k\) times gives \(M_{u_k}^k(A_{b, p^k}) \subseteq p^k A_{b, p^k} = 0\). Every state reaches \(0\) with probability \(\ge b^{-2|W_k|} > 0\), forcing \(\mu(b, p^k) = 1\). \(\blacksquare\)

**Corollary (Exact first-stage invariance and halving cascade for \(b \equiv 2 \pmod 4\)).** *For every \(b \equiv 2 \pmod 4\) and every \(k \ge 3\), the first-stage hitting probability \(\alpha_k := \mathbb{P}_{E_k}(s_0 \text{ hits } 0 \in E_k)\) satisfies \(\alpha_k = \alpha_3\). At \(b = 2\), direct solution on the \(510\)-state reachable graph of \(E_3 = A_{2, 8}/2 A_{2, 8}\) yields*
$$\alpha_k \;=\; \frac{17}{40} \qquad \text{for all } k \ge 3$$
*(independently confirmed by sparse linear solves on \(E_3, E_4, E_5, E_6, E_7\) with \(510, 1282, 1309, 1309, 3324\) reachable states). Consequently, whenever \(M_{e, f}\) is nilpotent on \(\mathcal{B}_{2, 2^k}\), hitting \(\mathcal{B}_{2, 2^k}\) coincides with hitting \(0 \in A_{2, 2^k}\), yielding the exact quotient-shaving reduction to \(A_{2, 2^k} / 2^{k-2} A_{2, 2^k}\) (saving \(19\) bits for all \(k \ge 3\)) and the recursive halving-cascade factorization*
$$\mu(2, 2^k) \;=\; \frac{17}{40}\, \mathbb{E}_{Y \sim \nu_k}\bigl[\mu(2, 2^{k-1}; Y)\bigr] \qquad (k \ge 4),$$
*where \(\nu_k\) is the hitting distribution on \(2 A_{2, 2^k} / 4 A_{2, 2^k} \cong E_{k-1}\) conditioned on hitting \(2 A_{2, 2^k}\).*

In particular, exact \(p\)-adic HNF span-inclusion checks verify **one-step bubble annihilation** \(M_{e, f}(\mathcal{B}_{b, p^k}) = 0\) (equivalently, \(\sum_{e, f} \mathrm{im}(M_{e, f}^T) \subseteq \mathcal{O}_{b, p^k}\)) with zero failures across all \(10\) tested tuples \((2, 4), (2, 8), (2, 16), (3, 3), (3, 9), (4, 2), (4, 4), (4, 8), (5, 5), (6, 8)\). For \((2, 16)\), this unconditionally validates the \(37\)-bit shaved quotient \(A_{2, 16} / 4 A_{2, 16}\) (\(117{,}784\) reachable states, \(115{,}372\) transient) as an exact model for \(\mu(2, 16)\), and explains \(\mu(2, 16) \approx 0.2138787\) as \(\frac{17}{40} \times \mathbb{E}_{Y \sim \nu_4}[\mu_8(Y)] \approx 0.425 \times 0.503244\).

---

### 3. The \(b \equiv 2 \pmod 4\) Obstruction Tower and Monoid-Cohomology Bockstein Class

For \(p \mid b\) (\(r = v_p(b)\)), when \(P(2, 2) = X^2 Y^2 P\) first enters with precision \(p\) at \(k = 2r + 1\), its diagonal self-coupling on \(K_{2r+1}(A)\) equals \(B^2 c_1(b, 2, 0, e_0) c_1(b, 2, 0, f_0) \equiv B^2 \binom{b}{2}^2 \pmod p\), which is nonzero modulo \(p\) **if and only if \(p = 2\) and \(r = 1\), i.e., \(b \equiv 2 \pmod 4\)**.

Equip \(K_k(A) = \ker(A_{b, 2^k} \to A_{b, 2^{k-1}}) \cong \mathbb{F}_2^{N_k}\) with the basis \(e_g = 2^{w_g(k)-1}[g]\) (\(d_g < k\)), and let \(t(\alpha, \gamma) := e^*_{P(\alpha, \gamma)} + e^*_{R(\alpha-1, \gamma)} \in K_k(A)^*\).

**Theorem 5 (Universal deformed \(\mathbb{F}_2\)-invariant and bubble annihilation; proved for all \(b \equiv 2 \pmod 4\), \(k \ge 3\)).** *For every \(b \equiv 2 \pmod 4\) and \(k \ge 3\), the functional*
$$\Phi_k \;=\; \sum_{\substack{a \ge 2,\; c \ge 2 \\ \binom{a}{2} + \binom{c}{2} < k}} t(a, c) \;\in\; K_k(A)^*$$
*is a common left \(1\)-eigenvector of all \(b^2\) maps \(M_{e_0, f_0}|_{K_k(A)}\) and vanishes identically on \(B_k(A) := \mathcal{B}_{b, 2^k} \cap K_k(A)\). Hence the affine hyperplane \(\{\Phi_k = 1\} \subset K_k(A)\) is a forward-invariant trapping set disjoint from \(\mathcal{B}_{b, 2^k}\). Moreover, \(Q_k(A) := A_{b, 2^k} / \ker \Phi_k\) is an exact quotient fitting into \(0 \to \mathbb{F}_2 \to Q_k(A) \to A_{b, 2^{k-1}} \to 0\), which splits canonically at \(k = 3\) (\(Q_3(A) \cong A_{b, 4} \times \mathbb{F}_2\)) and is a **non-split** abelian \(2\)-group extension for every \(k \ge 4\).*

*Proof sketch.* On \(K_k(A)\), every row \(R(a - 1, c)\) (\(a, c \ge 2\)) vanishes and in row \(P(a, c)\) only \(B(YR) + B^2(XYP)\) produces tight entries; since \(c_{j-1}(b, j, 0, f_0) = b^{j-1} f_0 + \binom{b}{2} b^{j-2}(j - 1)\) is odd iff \(j = 2\), the rows \(P(a, c)\) (\(a, c \ge 2\)) partition \(\mathbb{Z}_{\ge 2}^2\) into four disjoint image blocks independent of \((e_0, f_0)\), preserving invariance under truncation \(d < k\). Bubble annihilation follows by iterating \(M_{0, 1}^*\) on \(u = e^*_{P(1, 2)} + t(2, 2) \in \mathrm{obs}_k\), which telescopes onto \(\Phi_k\) modulo a nilpotent subspace. Unimodular basis changes relative to \(P(2, 2)\) (which attains the unique maximum precision \(w_P(2, 2) = k - 2\) on \(\mathrm{supp}(\Phi_k)\)) give \(Q_k(A) \cong (\bigoplus_{g \neq P(2,2)} \mathbb{Z}/2^{w_g(k-1)}\mathbb{Z}) \oplus \mathbb{Z}/2^{k-2}\mathbb{Z}\), obstructing splitting for \(k \ge 4\). \(\blacksquare\)

#### Exact Monoid-Cohomology Bockstein Obstruction to \(\mathbb{Z}/4\mathbb{Z}\) Lifts

A natural question is whether \(\Phi_k\) lifts to a \(\mathbb{Z}/4\mathbb{Z}\)-invariant (or character-twisted) functional on the two-step kernel \(L_k := \ker(A_{b, 2^k} \to A_{b, 2^{k-2}})\) (\(k \ge 4\)). Let \(\Sigma_b = \{0, \dots, b-1\}^2\) be the free monoid of child words. Because \(\mathbb{Z}/4\mathbb{Z}\) is injective in the category of abelian groups of exponent \(\le 4\), applying \(\mathrm{Hom}_{\mathbb{Z}}(-, \mathbb{Z}/4\mathbb{Z})\) to \(0 \to K_k(A) \xrightarrow{\iota} L_k \xrightarrow{\pi} K_{k-1}(A) \to 0\) gives the exact sequence of right \(\Sigma_b\)-modules
$$0 \longrightarrow K_{k-1}(A)^* \xrightarrow{\;\pi^*\;} \mathrm{Hom}_{\mathbb{Z}}(L_k, \mathbb{Z}/4\mathbb{Z}) \xrightarrow{\;\iota^*\;} K_k(A)^* \longrightarrow 0.$$
For any \(\mathbb{Z}/4\mathbb{Z}\)-character \(\chi: \Sigma_b \to \{\pm 1\}\) (which acts trivially on the \(\mathbb{F}_2\)-modules \(K_j(A)^*\)), monoid cohomology produces the **\(\chi\)-twisted Bockstein connecting homomorphism**
$$\beta_k^{(\chi)}: H^0\bigl(\Sigma_b, K_k(A)^*\bigr) \;\longrightarrow\; H^1\bigl(\Sigma_b, K_{k-1}(A)^*\bigr),$$
whose vanishing is necessary and sufficient for \(\phi \in H^0(\Sigma_b, K_k(A)^*)\) to lift to a \(\chi\)-twisted \(\mathbb{Z}/4\mathbb{Z}\)-eigenfunctional on \(L_k\).

**Proposition (Nonvanishing Bockstein at \((b = 2, k = 4)\); verified by exact \(\mathbb{Z}/4\mathbb{Z}\) linear algebra).** *At \(b = 2\), \(k = 4\), even though the diagonal entry \(P'(2, 2)[P(2, 2)] \equiv 1 + 2(e_0 + f_0) \equiv (-1)^{e_0 + f_0} \pmod 4\) transforms by the parity character, \(H^0(\Sigma_2, \mathrm{Hom}(L_4, \mathbb{Z}/4\mathbb{Z})(\chi))\) is purely \(2\)-torsion (\(\mathbb{Z}/4\mathbb{Z}\)-rank \(0\), \(\mathbb{Z}/2\mathbb{Z}\)-rank \(8\)) for **all four** characters \(\chi \in \{1, (-1)^e, (-1)^f, (-1)^{e+f}\}\). Hence \(\beta_4^{(\chi)}([\Phi_4]) \neq 0 \in H^1(\Sigma_2, K_3(A)^*)\) for every \(\chi\), proving that the obstruction to thickening \(\{\Phi_4 = 1\}\) into a \(\mathbb{Z}/4\mathbb{Z}\)-invariant trapping cylinder is a genuine non-split \(H^1\)-extension obstruction.*

#### Summary of Verified Finite-Level Invariants

| \((b, p^k)\) | \(N_k\) | \(\log_p \lvert A \rvert\) | \(\log_p \lvert \mathcal{B} \rvert\) | \(\log_p \lvert V \rvert\) | Reachable in \(V\) | Closed SCCs in \(V\) | Bubble share | Transient \(\rho\) / \(\dim_H\) |
| :--- | :---: | :---: | :---: | :---: | :---: | :--- | :---: | :--- |
| \((2, 2)\) | 6 | 6 | 0 | 6 | 35 | \((1, \text{bubble})\) | \(1\) (proved) | \(3.84937692\dots\) / \(1.94462494\dots\) |
| \((2, 4)\) | 13 | 19 | 2 | 17 | 3,444 | \((1, \text{bubble})\) | \(1\) (proved) | \(3.84937692\dots\) / \(1.94462494\dots\) |
| \((2, 8)\) | 15 | 34 | 5 | 29 | 739,032 | \((1, \text{bubble})\), \((151, \text{trap})\) | \(17/40\) (proved) | Positive measure \(23/40\) |
| \((2, 16)\) | 22 | 56 | 10 | 46 | — | \(K_4(V)\): \((1, \text{bubble})\), \((151, \text{trap})\) | \(\approx 0.2138787\) (brief) | — |
| \((3, 3)\) | 6 | 6 | 2 | 4 | 65 | \((1, \text{bubble})\) | \(1\) (Theorem 4) | \(8.34003745\dots\) / \(1.93067903\dots\) |
| \((3, 9)\) | 13 | 19 | 5 | 14 | 25,909 | \((1, \text{bubble})\) | \(1\) (Theorem 4) | Open (tractable on \(V_{3, 9}\)) |
| \((5, 5)\) | 6 | 6 | 2 | 4 | 625 | \((1, \text{bubble})\) | \(1\) (Theorem 4) | \(24.36950163\dots\) / \(1.98412899\dots\) |
| \((6, 4)\) | 13 | 19 | 2 | 17 | 54,016 (in \(A\)) | \(0\) traps in \(A_{6, 4}\) | \(1\) (proved) | — |
| \((6, 8)\) | 15 | 34 | 5 | 29 | — | \(K_3(A)\): \((1, \text{bubble})\), trap in \(Q_3\) | \(\in (0, 1)\) (proved) | — |

Key resolved findings:
- **Complete resolution of \((2, 8)\) and the brief's parity rule:** All \(2^{19}\) states of \(A_{2, 4}\) reach \(0\), so every starting picture in \((2, 8)\) enters \(K_3(A)\) almost surely. On \(V_{2, 8}\), \(\Phi = 4(X + 1)Y^2 T_0 \pmod 8\) has exact affine \(\mathbb{F}_2\)-cocycle increments lying in \(2\mathcal{O}_{2, 4}\), and solving the \(510\)-state system on \(E_3\) (or the \(6{,}888\)-state system on \(V_{2, 4} \times \mathbb{F}_2\)) yields \(\mu(2, 8) = 17/40\). The brief's empirical condition ("all other prefix sums of order \(\le 2\) are even") defines the forward-closed \(64\)-state subgroup \(2 V_{2, 4} \le V_{2, 4}\), on which all four cocycle increments vanish identically and lock \(\Phi\) to \(4 X^2 Y^2 P \pmod 8\).
- **Conant gasket Hausdorff dimension and \((2, 2)/(2, 4)\) spectral invariance:** \(\rho(A_{\mathrm{trans}}(2, 2)) \approx 3.849376920744\) (\(\dim_H \approx 1.944624942924\)) matches the dominant reciprocal root of the conjectured OEIS A328080 even-generation denominator (square of the A328078 root \(r \approx 1.9619829053\)). Moreover, \(\rho(A_{\mathrm{trans}}(2, 4)) = \rho(A_{\mathrm{trans}}(2, 2))\) identically, as the fiber over \(0 \in V_{2, 2}\) attains \(\rho_2\) on a \(34\)-state SCC without exceeding it.
- **Positive-measure trapping in \((6, 8)\):** On \(Q_3(6) = A_{6, 4} \times \mathbb{F}_2\) (\(108{,}032\) reachable states), BFS reaches both \((0, 0)\) and \((0, 1)\) at depth \(3\), proving \(\mu(6, 8) \in (0, 1)\) (with at least \(1/36^3\) trapped).

---

### 4. Discrete Cubical Cochains, \(d \ge 3\) Bifurcations, and Non-Abelian Extensions

#### Discrete Cubical Cochain and Curvature-Defect Reformulation

Let \(\mathcal{K}_n\) be the level-\(n\) cubical subdivision of \([0, 1]^2\) into \(b^n \times b^n\) cells. The edge colourings \((h, v)\) form a cellular \(1\)-cochain \(\omega_n \in C^1(\mathcal{K}_n; R)\) over any commutative ring \(R\), with \((P, R) = (H_y \omega_n, H_x \omega_n)\) its discrete Poincaré homotopy integrals (\(\partial_y P = h\), \(\partial_x R = v\)). One subdivision defines a nonlocal extension operator \(\mathcal{E}_b: C^1(\mathcal{K}_n; R) \to C^1(\mathcal{K}_{n+1}; R)\) that does not commute with the coboundary \(d: C^1 \to C^2\): its discrete curvature \((d\omega_{n+1})(\sigma'_{bp+e, bq+f})\) vanishes identically on every strictly interior sub-cell (\(1 \le e, f \le b - 2\)) and concentrates purely on the cell boundary layer (\(e \in \{0, b - 1\}\) or \(f \in \{0, b - 1\}\)). A cell \(\sigma\) at level \(n_0\) is a bubble if and only if for all \(k \ge 1\), the relative \(1\)-cochain \(\omega_{n_0 + k} - \omega_{n_0}|_{\mathcal{K}_{n_0}^{(1)}} \in C^1(\mathcal{K}_{n_0 + k}, \mathcal{K}_{n_0}^{(1)}; R)\) vanishes identically on \(\sigma\).

In \(d \ge 3\), this separates two distinct geometric generalizations:
1. **Codimension-\(1\) hyperplane generalizations (Model A vs. Model B):** Let \(\mathbf{S} = (S_1, \dots, S_d)^T\) track cumulative codimension-\(1\) face sums and \(A = (A_{kj}) \in M_d(\mathbb{Z}/m\mathbb{Z})\) be a zero-diagonal coupling matrix giving the colour \(C_k = \sum_j A_{kj} S_j^{(k-1)}\) of new \(x_k\)-hyperplanes in pass \(k\). The factored Mahler equation lifts directly to \(\widehat{\mathbf{S}}_{n+1}(\mathbf{x}) = M_{b, x_d}(x_d) \cdots M_{b, x_1}(x_1)\, \widehat{\mathbf{S}}_n(x_1^b, \dots, x_d^b)\).
   - **Model A (all-crossings, \(A = J_d - I_d\)) and the \((d - 1)\)-dichotomy:** Whenever \(m \mid (d - 1)\), \((J_d - I_d)\mathbf{1} \equiv \mathbf{0} \pmod m\) turns the entire framed \(d\)-cube into a bubble even in coprime regimes; the minimal counterexamples are **\((d, b, m) = (4, 2, 3)\)** (\(3 \nmid 2\)) and **\((3, 3, 2)\)** (\(2 \mid b - 1\)), both verified to have quiet-cell fraction \(1\) (whereas \((4, 2, 6)\) and \((4, 2, 9)\) remain active). Conversely, if a prime \(L \mid m\) satisfies **\(L \nmid b(b - 1)(d - 1)\)**, then no bubble can form on any starting picture whose \(1\)D edge \(x_2 = \cdots = x_d = 0\) satisfies \(\sum_{j=2}^d f_j(p_1, 0, \dots, 0) \not\equiv 0 \pmod L\) (in particular, any framed \(d\)-cube). *Proof via flag-of-hyperplanes descent:* Since \(S_j'\) depends only on \(e_1, \dots, e_j\), backward induction gives \(\Delta_{e_{k-1}} C_k = C_{k-1}\) and hence \(\Delta_{e_1} \cdots \Delta_{e_{d-2}} C_{d-1} = C_1\) for all \(d \ge 3\), while \(\Delta_{e_{d-1}} C_1' = (C_{d-1} + B X_d C_{d-1}) + e_d C_{d-1}\). Applying \(X_d^j\)-induction forces \(C_1 = \dots = C_{d-1} = 0\) on the projection of the bubble cell and all its descendants onto \(\{x_d = 0\}\), where \(S_d' = S_d\) is frozen (independent of \(e_1, \dots, e_{d-1}\)). Because \(\Delta_{e_{d-2}} S_d' = 0\), the projected cell is a bubble for the decoupled \((d - 1)\)-dimensional system on \(\{x_d = 0\}\). Inducting along the flag \(\{x_d = 0\} \supset \{x_d = x_{d-1} = 0\} \supset \dots \supset \{x_2 = \cdots = x_d = 0\}\) yields \(\sum_{j=2}^d f_j(p_1, 0, \dots, 0) \equiv 0 \pmod L\), a contradiction.
   - **Model B (cyclic crossing, \(A_{k, k+1 \bmod d} = 1\)):** Here \(\det A = (-1)^{d-1}\) is a unit. Inducting jointly on \(X_d^i S_k = 0\) (\(k = 2, \dots, d\)) and \(X_d^i S_1' = 0\) via \(X_d^j S_d' = 0 \implies X_d^{j+1} S_1' = 0 \implies X_d^{j+1} S_2 = 0\), then cycling \(S_2 \to S_3 \to \dots \to S_d\) via \(\Delta_{e_k}((X_d')^{j+1} S_k') = 0\), proves the arbitrary-boundary no-bubble theorem for all \(d \ge 2\) and all \(L \nmid b(b - 1)\) whenever \(f_d \not\equiv 0 \pmod L\) on \(\{x_d = 0\}\) (verified at \((4, 2, 3)\)).
2. **Complementary \(k\)-cochain / \((d - k)\)-cochain pairing:** In \(d = 3\), one can alternatively evolve pairs \((\alpha_n, \beta_n) \in C^1(\mathcal{K}_n; R) \oplus C^2(\mathcal{K}_n; R)\) where new \(1\)-cells accumulate intersected \(2\)-cells and vice versa via the cubical cup-product incidence pairing \(\smile: C^1 \times C^2 \to C^3\), offering a genuinely non-hyperplane test of whether finite coordinate-aligned jet quotients persist for \(p \mid b\).

#### Non-Abelian Group Ray-Crossing Operators

Because vertical rays are drawn strictly before horizontal rays, the crossing order is canonical and requires no commutativity. For any finite group \(G\) (identity \(1_G\) = blank) with edge colours \(h(p, q), v(p, q) \in G\), define path-ordered cumulative products \(P(p, q) := \prod_{k=0}^q h(p, k)\) and child updates \(v'(bp + e, bq + f) = P(p, q)\) (\(e \ge 1\)), \(h'(bp + e, bq + f) = T_e(p, q)\) (\(f \ge 1\)), where
$$T_e(p, q) \;:=\; \left(\prod_{l=0}^{p-1} v(l, q)\, P(l, q)^{b-1}\right) v(p, q)\, P(p, q)^e.$$
When \(G\) is abelian, this recovers the baseline operator identically. In general, abelianization \(G \twoheadrightarrow G^{\mathrm{ab}}\) is a morphism of ray-crossing systems, giving \(\mu(b, G) \le \mu(b, G^{\mathrm{ab}})\), but \((P, R)\) alone no longer closes because \(v(l, q)\) and \(P(l, q)^{b-1}\) are interleaved.

Explicit level \(0\)–\(2\) computations at \(b = 2\) reveal two sharp non-abelian phenomena:
1. **Commutator revival in \((b = 2, G = S_3)\) with non-commuting frame \(h_0 = (12)\), \(v_0 = (23)\):** Its abelianization \(S_3^{\mathrm{ab}} \cong \mathbb{Z}/2\mathbb{Z}\) is identically Conant's gasket \((2, 2)\) (\(\mu = 1\)). Yet every segment that is blank in Conant's gasket at levels \(1\) and \(2\) (\(T_1(0, 0), T_1(1, 0), P_1(0, 1), T_0(1, 1)\)) lifts in \(S_3\) to a nontrivial \(3\)-cycle in \([S_3, S_3] = A_3 \cong \mathbb{Z}/3\mathbb{Z}\) (\(3 \nmid 2\)), leaving zero blank segments through level \(2\). Because non-commutativity outside a putative bubble breaks the abelian \(Y^j\)-induction proof, whether \(A_3\) forces \(\mu(2, S_3) = 0\) or yields an intermediate share is an open structural question.
2. **Discrete Chen iterated-integral cocycle in \((b = 2, G = Q_8)\) with \(h_0 = i\), \(v_0 = j\):** Writing elements as \((-1)^z i^x j^y\) (\(x, y, z \in \mathbb{F}_2\)), \((x, y)\) evolves as two decoupled copies of Conant's gasket \((2, 2)\), while the central commutator bit \(z\) accumulates as the quadratic discrete Chen integral
   $$z(g_0 \cdots g_n) = \sum_{r=0}^n z_r + \sum_{0 \le r < s \le n} (x_r x_s + y_r y_s + y_r x_s) \pmod 2.$$
   At level \(2\), \(T_0(1, 1) = -1 \in Z(Q_8)\) already revives a blank of \((x, y)\) via the antisymmetric area pairing \(y_r x_s\).

---

### 5. Open Conjectures, Computable Benchmarks, and Falsification Criteria

1. **Universal one-step bubble annihilation (Conjecture).** For all \(b \ge 2\), prime \(p \mid b\), and \(k \ge 1\), \(M_{e, f}(\mathcal{B}_{b, p^k}) = 0\) for all \((e, f)\), equivalently \(\sum_{e, f} \mathrm{im}(M_{e, f}^T) \subseteq \mathcal{O}_{b, p^k}\).
   - *Benchmark & falsification:* Verified for \(10\) tuples including \((2, 16)\) and \((6, 8)\). Test via \(p\)-adic HNF span inclusion at \((2, 32)\), \((2, 64)\), \((5, 25)\), and \((6, 16)\); falsified by a single tuple where \(\mathrm{im}(M_{e, f}^T) \not\subseteq \mathcal{O}_{b, p^k}\).

2. **Exact rational share for \((2, 16)\), separation on \(K_k(A)\), and the limit \(\mu_\infty(2, 2)\) (Conjecture & Open Problem).** We conjecture that for all \(k \ge 3\) at \(b = 2\), \(\Phi_k\) is the unique nonzero common \(1\)-eigenvector on \(K_k(A)\) (verified for \(k \le 13\)) and \(\mathrm{basin}(B_k(A)) = \ker \Phi_k\) (verified for \(k \le 4\)). We explicitly refrain from conjecturing whether \(\mu_\infty(2, 2) = \lim_{k \to \infty} \mu(2, 2^k)\) vanishes or stays positive: \(E_3\) contains \(128\) states with unit survival probability (visited by \(4.16\%\) of simulated halved \((2, 16)\) trajectories), leaving the asymptotic limit open.
   - *Benchmark & falsification:* Compute \(\mu(2, 16)\) on the unconditionally validated \(117{,}784\)-state, \(37\)-bit shaved quotient \(A_{2, 16} / 4 A_{2, 16}\) (numerically via iterative solvers, and as an exact rational via multi-modular Krylov/Wiedemann + rational reconstruction); falsified if it disagrees with \(0.2138787\dots\) or if any \(k \ge 5\) exhibits a trapping state inside \(\ker \Phi_k\).

3. **Universal Bockstein obstruction and \((b, 8)\) trapping for \(b \equiv 2 \pmod 4\) (Conjecture).** For all \(b \equiv 2 \pmod 4\), all \(k \ge 4\), and all \(\mathbb{Z}/4\mathbb{Z}\)-characters \(\chi\) of \(\Sigma_b\), \(\beta_k^{(\chi)}([\Phi_k]) \neq 0 \in H^1(\Sigma_b, K_{k-1}(A)^*)\); moreover, framed \(A_{b, 4}\) has share \(1\) and reaches \((0, 1) \in Q_3(A)\), giving \(\mu(b, 8) \in (0, 1)\).
   - *Benchmark & falsification:* Compute \(\mu(6, 8)\) on the \(108{,}032\)-state graph of \(Q_3(6)\) (note that by Theorem 4, \(\mu(6, 3^j) = 1\), so CRT coupling forces \(\mu(6, 8 \cdot 3^j) = \mu(6, 8)\) unconditionally), and test \(\beta_k^{(\chi)}([\Phi_k]) \neq 0\) at \((b = 2, k = 5)\) and \((b = 6, k = 4)\). Falsified if any \((b, k, \chi)\) admits a \(\mathbb{Z}/4\mathbb{Z}\)-lift or if some \(b \equiv 2 \pmod 4\) fails to reach \(\{\Phi_3 = 1\}\) from \(s_0\).

4. **Spectral invariance of transient non-bubble fractals (Conjecture).** For all odd primes \(p\) and all \(k \ge 1\) (and for \(b = 2, k = 2\), already verified), \(\rho(A_{\mathrm{trans}}(p, p^k)) = \rho(A_{\mathrm{trans}}(p, p))\).
   - *Benchmark & falsification:* Compute the Perron eigenvalue of \(A_{\mathrm{trans}}\) on the \(25{,}909\)-state graph \(V_{3, 9}\) and compare against \(\rho(3, 3) \approx 8.34003745\); falsified if \(\rho(3, 9) > \rho(3, 3)\).

5. **Non-abelian and \(1\)-cochain/\(2\)-cochain frontiers (Exploratory Benchmarks).** Simulate \((b = 2, G = S_3, h_0 = (12), v_0 = (23))\) and \((b = 2, G = Q_8, h_0 = i, v_0 = j)\) through levels \(n = 3, \dots, 10\) to test whether \([S_3, S_3] = A_3\) forbids bubbles (\(\mu(2, S_3) = 0\)) and whether the quadratic \(Q_8\) Chen cocycle closes on a finite jet automaton with \(\mu(2, Q_8) \in (0, 1)\) or \(\mu(2, Q_8) = 1\). In 3D, test the complementary \(1\)-cochain/\(2\)-cochain incidence operator at \((b, m) \in \{(2, 2), (2, 3), (3, 2)\}\) to determine its bubble thresholds and whether finite \(p\)-adic jet quotients exist.

## Evidence and Assessment

### 1. Key Strengths

* **Unifying local jet-space lift and exact $p$-adic quotients (Section 1):** Lifting the nonlocal $(b, m)$ ray-crossing operator to the infinite jet space $\mathcal{J}$ of iterated strict prefix sums $(P(a, c), R(a, c))$ successfully converts the global recurrence into $b^2$ level-independent integer linear endomorphisms $M_{e_0, f_0}$. Independent symbolic and numerical verification confirms the expanded recurrences, boundary validity on $p = 0$ and $q = 0$, the closed-form subdivision coefficients $c_i(b, j, s, f_0)$ and their special values, the Cartier-section equivalence, and both **Theorem 1** (quadratic precision truncation $A_{b, p^k}$ for $p \mid b$, with $N_k \sim \pi k / r$ and $\log_p |A_{b, p^k}| \sim \frac{\pi}{2} k^2 / r$) and **Theorem 2** (linear precision truncation $A'_{b, p^k}$ for $p \mid (b-1)$, with $N'_k = \lceil k/r'\rceil(\lceil k/r'\rceil + 1)$ and $\log_p |A'_{b, p^k}| \sim k^3/(3(r')^2)$). Nesting ($M_{0,0}(s_0) = s_0$), 2D $[b, b]$-automaticity, CRT coupling for composite $m$, and the three-way $p$-adic trichotomy anchor the framework cleanly to all baseline regimes in `co-scientist-brief.md` (including explicit verified bubbles at $(1, 1)$ for $(3, 2)$ and $(2, 2)$ for $(3, 4)$ in the degenerate coprime regime).
* **Bottom-up $p$-adic filtration and universal share-$1$ dichotomy (Section 2):** The bottom-up filtration $p^j A_{b, p^k} \cong A_{b, p^{k-j}}$, the Freshman's-Dream mod-$p$ vanishing lemma, and **Theorem 3** (joint nilpotency of $\ker(E_k \to E_1)$ for $p^r \ge 3$ and $\ker(E_k \to E_3)$ for $p^r = 2$) are independently verified both analytically and computationally. This yields a genuinely novel proof of **Theorem 4** (that $\mu(b, p^k) = 1$ for every odd $p \mid b$ and every $4 \mid b$, across all $k \ge 1$ and all starting pictures) and proves exact first-stage hitting-probability invariance $\alpha_k = 17/40$ for all $k \ge 3$ at $b = 2$ (independently confirmed on $E_3, \dots, E_7$ with exact reachable counts $510, 1{,}282, 1{,}309, 1{,}309, 3{,}324$). Independent $p$-adic HNF calculations confirm universal one-step bubble annihilation $M_{e,f}(\mathcal{B}_{b, p^k}) = 0$ across all $10$ claimed tuples as well as all four proposed Benchmark 1 tuples—$(2, 32)$, $(2, 64)$, $(5, 25)$, and $(6, 16)$—and confirm universal absorption of all $2^{19}$ states of $A_{2, 4}$. Together, these unconditionally validate the $37$-bit shaved quotient $A_{2, 16}/4 A_{2, 16}$ ($117{,}784$ reachable states, independently reproduced; iterative Jacobi solve yields $\mu(2, 16) \approx 0.2138787263$, matching `co-scientist-brief.md`).
* **Top-down precision filtration, $\Phi_k$ obstruction tower, and Bockstein class (Section 3):** The proposal isolates $b \equiv 2 \pmod 4$ as the unique prime-power regime exhibiting nontrivial trapping via the $P(2, 2)$ self-coupling threshold. Independent computation confirms **Theorem 5** (the common left $1$-eigenvector $\Phi_k \in K_k(A)^*$, its vanishing on $B_k(A)$, and the non-split abelian $2$-group extension $Q_k(A)$ for $k \ge 4$), the exact monoid-cohomology Bockstein framework, and the nonvanishing of $\beta_k^{(\chi)}([\Phi_k])$ for all $\mathbb{Z}/4\mathbb{Z}$-characters at $(2, 4)$, $(2, 5)$, and $(6, 4)$.
* **Verified finite-level invariants and spectral/fractal connections (Sections 1 & 3):** Independent calculations reproduced all $9$ rows of group-order invariants ($N_k, \log_p|A|, \log_p|\mathcal{B}|, \log_p|V|$) in the summary table, the reachable state counts and closed SCCs for $(2, 2)$, $(2, 4)$, $(3, 3)$, $(3, 9)$, $(5, 5)$, and $A_{6, 4}$ ($54{,}016$ states), $K_3(A_{2,8})$'s closed SCC sizes $\{1, 151\}$, $E_3$'s $128$ unit-survival states, and $Q_3(6)$ reaching $(0, 0)$ and $(0, 1)$ at depth $3$. The Hausdorff dimension correspondence $\dim_H = \log_b \rho(A_{\mathrm{trans}})$ (under $\log_b \rho > 1$) is rigorously grounded in Mauldin–Williams (1988) and Block Gorman–Schulz (2022), reproduces $\rho(2, 2) \approx 3.849376920744$ ($\dim_H \approx 1.944624942924$) matching the dominant reciprocal root of OEIS A328078/A328080 to $12$ digits, and satisfies exact spectral invariance $\rho(2, 4) = \rho(2, 2)$ and $\rho(3, 9) = \rho(3, 3) \approx 8.340037450574$ (independently confirmed on $V_{3, 9}$, validating Benchmark 4). Primary literature citations (Salon 1986, 1987; Denef–Lipshitz 1987; Allouche–Shallit 2003; Rowland–Yassawi 2015, 2024) are accurate and properly contrasted with the proposal's composite-base MSD-first setting.
* **Productive $d \ge 3$ hyperplane and non-abelian extensions (Section 4):** Independent $d$-dimensional simulations and symbolic checks confirm the Model A $(d-1)$-divisibility collapse at $(4, 2, 3)$ and $(3, 3, 2)$ (versus activity at $(4, 2, 6)$ and $(4, 2, 9)$), the flag-of-hyperplanes descent proof for Model A, and the cyclic Model B no-bubble theorem (verified at $(4, 2, 3)$). For non-abelian finite groups, the canonical path-ordered operator, the $S_3$ commutator revival through level $2$, and the $Q_8$ $n$-fold product cocycle formula and level-$2$ revival are all independently verified.
* **Scope of unverified numerical claims:** The following secondary numerical figures in the proposal were not independently executed during verification and therefore remain unverified here: the $739{,}032$ reachable state count in $V_{2, 8}$ and the $6{,}888$-state solve on $V_{2, 4} \times \mathbb{F}_2$; the $108{,}032$ reachable state count in $Q_3(6)$; the $K_4(V)$ closed SCC sizes for $(2, 16)$; uniqueness of $\Phi_k$ on $K_k(A)$ for $10 \le k \le 13$ (independently confirmed for $3 \le k \le 9$); $\mathrm{basin}(B_4(A)) = \ker \Phi_4$ at $b = 2$ (independently confirmed for $k = 3$); and the $4.16\%$ simulated trajectory visitation rate of $E_3$'s $128$ unit-survival states.

---

### 2. Prioritized Issues

#### [CRITICAL]
No critical flaws found.

#### [MAJOR]

1. **Ill-defined domain of $\nu_k$ in the Section 2 Corollary (halving-cascade factorization for $k \ge 5$):**
   The Corollary asserts for all $k \ge 4$ that $\mu(2, 2^k) = \frac{17}{40}\,\mathbb{E}_{Y \sim \nu_k}[\mu(2, 2^{k-1}; Y)]$, defining $\nu_k$ as "the hitting distribution on $2 A_{2, 2^k} / 4 A_{2, 2^k} \cong E_{k-1}$ conditioned on hitting $2 A_{2, 2^k}$." While this is valid at $k = 4$ (because universal absorption of $A_{2, 4}$ makes $\mu(2, 8; Y)$ factor through $A_{2, 8}/2 A_{2, 8} = E_3$), $\mu(2, 2^{k-1}; Y)$ is **not** a well-defined function on $E_{k-1} = A_{2, 2^{k-1}} / 2 A_{2, 2^{k-1}}$ for any $k \ge 5$. At $k = 5$, the states $Y_1 = 0 \in A_{2, 16}$, $Y_2 = 2 s_0 \in 2 A_{2, 16}$, and $Y_3 = 2 Z$ (for $Z \in K_3(A_{2, 8})$ with $\Phi_3(Z) = 1$) all project to the same class $0 \in E_4$, yet their bubble shares are $\mu(2, 16; Y_1) = 1$, $\mu(2, 16; Y_2) = 17/40$, and $\mu(2, 16; Y_3) = 0$.

2. **Incorrect and internally inconsistent $\mathbb{Z}/2\mathbb{Z}$-rank in the Section 3 Proposition (Bockstein at $(b = 2, k = 4)$):**
   The Proposition claims that $H^0(\Sigma_2, \mathrm{Hom}(L_4, \mathbb{Z}/4\mathbb{Z})(\chi))$ has "$\mathbb{Z}/2\mathbb{Z}$-rank $8$" for all four parity characters $\chi$. Independent exact Smith Normal Form computation over $\mathbb{Z}/4\mathbb{Z}$ proves that the true group is $\mathbb{Z}/2\mathbb{Z}$ ($\mathbb{Z}/4\mathbb{Z}$-rank $0$, **$\mathbb{Z}/2\mathbb{Z}$-rank $1$**). Moreover, $\mathbb{Z}/2\mathbb{Z}$-rank $8$ (order $256$) directly contradicts the proposal's own exact sequence $0 \to H^0(\Sigma_2, K_3^*) \to H^0(\Sigma_2, \mathrm{Hom}(L_4, \mathbb{Z}/4\mathbb{Z})(\chi)) \to H^0(\Sigma_2, K_4^*)$ together with $\dim H^0(\Sigma_2, K_3^*) = \dim H^0(\Sigma_2, K_4^*) = 1$, which bounds the group order by at most $4$. The reported value $8 = 1 + 7$ is a computational artifact from taking the raw kernel on $(\mathbb{Z}/4\mathbb{Z})^{22}$ without quotienting out the $7$ redundant order-$2$ relations $2e_i = 0$ on $L_4$. (The nonvanishing conclusion $\beta_4^{(\chi)}([\Phi_4]) \neq 0$ remains valid.)

3. **Severe under-specification and mathematical misframing of the 3D complementary $1$-cochain / $2$-cochain operator (Section 4 & Benchmark 5):**
   Section 4 describes a 3D operator on $(\alpha_n, \beta_n) \in C^1(\mathcal{K}_n; R) \oplus C^2(\mathcal{K}_n; R)$ in which "new $1$-cells accumulate intersected $2$-cells and vice versa via the cubical cup-product incidence pairing $\smile: C^1 \times C^2 \to C^3$." This is both mathematically misframed—the cubical cup product $\smile$ is a bilinear multiplication mapping $C^1 \times C^2 \to C^3$, not a linear additive accumulation rule mapping $C^2 \to C^1$ and $C^1 \to C^2$—and severely under-specified: no explicit recurrence, pass ordering across cell orientations, rule distinguishing interior versus face-subdividing $1$-cells, or initial boundary cochain is given. Consequently, the 3D cochain portion of Exploratory Benchmark 5 at $(2, 2), (2, 3), (3, 2)$ cannot be unambiguously implemented or falsified as written.

4. **Misidentification of $(P, R)$ as "discrete Poincaré homotopy integrals" (Section 4):**
   Section 4 identifies $(P, R) = (H_y \omega_n, H_x \omega_n)$ as discrete Poincaré homotopy integrals of the $1$-cochain $\omega_n \in C^1(\mathcal{K}_n; R)$. In a cubical cochain complex, a Poincaré homotopy operator $H: C^1 \to C^0$ integrates a $1$-cochain *along* its $1$-cells to produce a single $0$-cochain satisfying $dH + Hd = \mathrm{id}$. Here, $P(p, q) = \sum_{k=0}^q h(p, k)$ sums horizontal edges *transversely* along $y$ and $R(p, q) = \sum_{k=0}^p v(k, q)$ sums vertical edges *transversely* along $x$, producing two independent grid functions (corresponding to transverse intersection / integrating the Hodge dual $\star \omega_n$, not a Poincaré homotopy integral of $\omega_n$).

5. **Explicit counterexample to the Section 1 "sharp bubble-exclusion strip" for $p \mid (b - 1)$ as stated:**
   Section 1 states that for "arbitrary nonzero-top-edge pictures," no cell in rows $0 \le q < \lceil k/r' \rceil$ can bubble modulo $p^k$, omitting the required unit condition $h(p, 0) \not\equiv 0 \pmod p$. If the top edge is nonzero modulo $p^k$ but divisible by $p$, the claimed bound fails: independent simulation at $(b, m) = (3, 4)$ ($p = 2, r' = 1, k = 2$, so $\lceil k/r' \rceil = 2$) with top-edge colour $h(p, 0) = 2 \not\equiv 0 \pmod 4$ produces bubbles in row $q = 1 < 2$ (e.g., cell $(0, 1)$ for $h(p, 1) = 2, v \equiv 0$, or cell $(1, 1)$ for $h_0 = [[2,2],[2,2]], v_0 = [[2,2],[0,2]]$, with $A'_{3, 4}$-state identically $0$).

6. **Severe computational scalability bottlenecks in exact rational recovery (Benchmark 2) and higher-$k$ testing (Conjecture 2):**
   * *Exact rational recovery of $\mu(2, 16)$ (Benchmark 2):* Independent SCC decomposition of the $117{,}784$-state graph of $A_{2, 16}/4 A_{2, 16}$ reveals that the root $s_0$ lies in a single irreducible SCC of $n = 105{,}520$ states, and determinant bit-lengths on smaller irreducible SCCs average $1.90$–$2.00$ bits per state. Although numerical solutions indicate substantial hidden lumpability ($3{,}250$ distinct hitting probabilities to $10^{-9}$), the proposal supplies no exact state-lumping reduction. Without one, unreduced multi-modular Wiedemann/Krylov plus rational reconstruction faces an extreme bit-length and runtime bottleneck ($\sim 2 \times 10^5$ determinant bits, requiring $> 6{,}000$ primes and $\sim 1.3 \times 10^9$ sparse matvecs). Exact rational evaluation of $\mu(6, 8)$ on the $108{,}032$-state graph $Q_3(6)$ (Benchmark 3) faces the same bottleneck, compounded by $9\times$ higher edge density ($36$ transitions per state) and larger diagonal scaling ($36I - A$).
   * *Testing Conjecture 2 beyond $k = 4$:* Because $19$-bit quotient shaving saves a fixed $19$ bits for all $k \ge 3$, the shaved state spaces still span $63$ bits at $k = 5$ ($m = 32$, $\log_2|A_{2, 32}| = 82$) and $89$ bits at $k = 6$ ($m = 64$, $\log_2|A_{2, 64}| = 108$), hitting severe exponential explosion without further algebraic reduction.

7. **Inability of finite-level grid simulation ($n \le 10$) to decide non-abelian asymptotic claims (Benchmark 5):**
   Because $(P, R)$ does not close for non-abelian groups and no finite jet quotient or algebraic closure criterion is established, simulating $(2, S_3)$ and $(2, Q_8)$ through level $n = 10$ ($2^{20} \approx 10^6$ cells) yields only empirical finite-level blank/quiet fractions (direct simulation shows blanks emerge at level $3$ for both $S_3$ and $Q_8$) and cannot decisively test whether $\mu(2, S_3) = 0$, whether $\mu(2, Q_8) \in (0, 1)$ versus $1$, or whether the quadratic $Q_8$ Chen cocycle closes on a finite jet automaton.

#### [MINOR]

1. **Contradictory word-composition order in the proof of Theorem 4:**
   The explicit length-$3$ word $w = (0,0)(p-1,1)(0,1)$ (odd $p$) or $(0,0)(1,0)(0,1)$ ($4 \mid b$) annihilates $E_1$ under right-to-left composition ($M_{(0,0)} M_{(p-1,1)} M_{(0,1)} \equiv 0 \pmod p$) and fails under left-to-right composition. Yet the next line defines $u_k := w \cdot (0,0)^{L_k}$ and asserts that $M_{u_k}$ maps $E_k$ into $\ker(E_k \to E_1)$ and annihilates it, which assumes left-to-right composition. Under right-to-left composition, $M_w M_{(0,0)}^{L_k} \not\equiv 0 \pmod p$ on $E_k$ (verified at $(3, 9)$ and $(3, 27)$), so the explicit annihilating word $W_k = u_k^k$ fails under either consistent convention (though the theorem statement itself remains valid).

2. **Inaccuracy in the Section 3 explanation of the $X^2 Y^2 P$ parity rule on $2V_{2, 4}$ and ambiguous $2\mathcal{O}_{2, 4}$ notation:**
   * Restricting to $2V_{2, 4}$ does **not** lock $\Phi = 4(X+1)Y^2 T_0 \pmod 8 = 4(P(2,2) + R(1,2) + P(1,2) + R(0,2)) \pmod 8$ to $4 X^2 Y^2 P \pmod 8$: the generator $R(1, 2) = X Y^2 R$ has deficit $d_R(1, 2) = 2$ and is not a generator of $A_{2, 4}$, so it is invisible to $2V_{2, 4}$ and remains unconstrained modulo $2$. Thus $2V_{2, 4}$ locks $\Phi$ only to $4(X^2 Y^2 P + X Y^2 R) \pmod 8$.
   * The cocycle increments $\delta_{e,f}/2 \pmod 4$ lie in the $2$-torsion subgroup $\mathcal{O}_{2, 4}[2] \subset \mathcal{O}_{2, 4}$, **not** in the subgroup $2\mathcal{O}_{2, 4} \le \mathcal{O}_{2, 4}$ (verified via HNF span checks). The statement holds only if "$2\mathcal{O}_{2, 4}$" denotes the $\times 2$-embedding of $\mathcal{O}_{2, 4}$ inside $\mathcal{O}_{2, 8}$, conflicting with the subgroup notation $2V_{2, 4} \le V_{2, 4}$ in the immediately following sentence.

3. **Logical gap in inferring $\mu(b, 8) > 0$ from $Q_3(A)$ reachability (Section 3 & Conjecture 3):**
   In Section 3 (for $(6, 8)$) and Conjecture 3 (for general $b \equiv 2 \pmod 4$), reaching $(0, 1) \in Q_3(A)$ proves $\mu(b, 8) < 1$, but reaching $(0, 0) \in Q_3(A)$ (or having share $1$ in $A_{b, 4}$) only proves entry into $\ker \Phi_3 \subset K_3(A)$, not that $\ker \Phi_3$ contains no trapping SCCs (i.e., $\mathrm{basin}(B_3(A)) = \ker \Phi_3$). Similarly, Benchmark 3 equates $\mu(6, 8)$ with the hitting probability of $(0, 0)$ in $Q_3(6)$ without stating or verifying $\mathrm{basin}(B_3(A_{6,8})) = \ker \Phi_3$ (independent reverse-BFS confirmed that this separation does in fact hold for $b = 6$).

4. **Factual error in the proof sketch of Theorem 5 (non-unique maximum precision on $\mathrm{supp}(\Phi_k)$):**
   The proof sketch states that $P(2, 2)$ attains the "unique maximum precision $w_P(2, 2) = k - 2$ on $\mathrm{supp}(\Phi_k)$." In fact, $R(1, 2) \in \mathrm{supp}(\Phi_k)$ has the same deficit $d_R(1, 2) = 2$ and attains the exact same maximum precision $w_R(1, 2) = k - 2$. (Uniqueness is not needed for the unimodular basis change, so the resulting isomorphism and non-splitting conclusion remain valid.)

5. **Omitted truncation / infinite-grid convention in the Section 1 factored $b$-Mahler equation:**
   Multiplying by $\frac{x}{1-x}$ and $\frac{y}{1-y}$ generates nonzero spillover terms at degrees $\ge b^{n+1}$ (e.g., at $n = 0$ for the framed cell, $[x^b]\mathrm{RHS}_R = b - 1 \neq 0$ and $[y^b]\mathrm{RHS}_P = b - 1 \neq 0$). For finite $b^n \times b^n$ arrays, the matrix identity holds only modulo $(x^{b^{n+1}}, y^{b^{n+1}})$, and it is a genuine $b$-Mahler functional equation (same series on both sides) only for the infinite-quadrant nested limit $(\widehat{P}_\infty, \widehat{R}_\infty)$ arising from a fixed-point root such as $M_{0,0}(s_0) = s_0$.

6. **Direct-sum versus direct-product duality mismatch in infinite-rank regimes (Section 1):**
   Because $\mathcal{J}$ is defined as the free abelian group (direct sum $\bigoplus_{a, c} \mathbb{Z}^2$), $\mathcal{J}_m / \mathcal{O}_{b, m}^\perp$ is countable, whereas $V_{b, m} = \mathrm{Hom}(\mathcal{O}_{b, m}, \mathbb{Z}/m\mathbb{Z})$ is uncountable whenever $\mathcal{O}_{b, m}$ has infinite rank (the non-degenerate coprime regime $p \nmid b(b-1)$, and analogously for $\mathcal{J}_R$ over $\mathbb{Z}$ or $\mathbb{Z}_p$). Thus $V_{b, m} \cong \mathcal{J}_m / \mathcal{O}_{b, m}^\perp$ requires replacing $\mathcal{J}_m$ by the direct product $\prod_{a, c}(\mathbb{Z}/m\mathbb{Z})^2$ in infinite-rank regimes. (This does not affect the finite quotients for $p \mid b$ or $p \mid (b-1)$.)

7. **Transient state-count discrepancy on $A_{2, 16}/4 A_{2, 16}$ (Section 2):**
   Independent graph analysis of the $117{,}784$-state shaved quotient $A_{2, 16}/4 A_{2, 16}$ finds $111{,}611$ states with positive probability of reaching $0$ and $6{,}172$ trapped states (with closed SCCs of sizes $1, 1, 18$), rather than the "$115{,}372$ transient" states reported in Section 2.

8. **Localized inaccuracies and omissions in Section 4 (non-abelian $Q_8$, $d \ge 3$ hyperplane models, and 2D cochain notation):**
   * *Non-abelian $Q_8$ and abelianization bound:* For $(b = 2, G = Q_8)$ with $h_0 = i, v_0 = j$, the $(x, y)$ coordinates evolve as two decoupled copies of the $(2, 2)$ *operator* with half-framed initial conditions $(1, 0)$ and $(0, 1)$, not two copies of Conant's gasket $(1, 1)$ (only $x + y$ is Conant's gasket). In addition, $y_r x_s$ is an asymmetric $2$-fold discrete iterated-integral term rather than an "antisymmetric area pairing," and the inequality $\mu(b, G) \le \mu(b, G^{\mathrm{ab}})$ suppresses dependence on the chosen initial frame $(h_0, v_0)$.
   * *$d \ge 3$ hyperplane models:* In Model A, the hypothesis $L \nmid (d - 1)$ is redundant for arbitrary starting pictures already satisfying $\sum_{j=2}^d f_j(p_1, 0, \dots, 0) \not\equiv 0 \pmod L$ (it is used only to ensure the framed $d$-cube satisfies this boundary sum), and the slice $\{x_d = 0\}$ retains $S_d$ as a frozen inhomogeneous additive term rather than being a strictly decoupled homogeneous $(d - 1)$-dimensional system (the descent proof still holds). The explicit matrix entries of the lifted Mahler factors $M_{b, x_k}(x_k)$ are also omitted.
   * *2D cubical cochain notation:* On the closed cubical complex $\mathcal{K}_n$, edge values on the right and bottom boundaries ($p = b^n, q = b^n$) are left unspecified, and writing $\omega_{n_0 + k} - \omega_{n_0}|_{\mathcal{K}_{n_0}^{(1)}}$ conflates $\omega_{n_0}$ with its subdivision pullback to $\mathcal{K}_{n_0 + k}^{(1)}$.

9. **Minor scoping and notational inconsistencies (Sections 1–3 & Conjecture 3):**
   * *Character quantification mismatch:* Section 3 defines $\Sigma_b = \{0, \dots, b-1\}^2$ as the free monoid (which admits $2^{b^2}$ characters to $\{\pm 1\}$), yet the Proposition at $(2, 4)$ states it tests "all four characters" (only the coordinate-parity characters factoring through $(\mathbb{Z}/2\mathbb{Z})^2$), whereas Conjecture 3 quantifies over "all $\mathbb{Z}/4\mathbb{Z}$-characters $\chi$ of $\Sigma_b$."
   * *Individual vs. joint nilpotency:* The Section 2 Corollary's hypothesis "whenever $M_{e, f}$ is nilpotent on $\mathcal{B}_{2, 2^k}$" requires *joint* nilpotency (or universal absorption to $0$) rather than individual nilpotency of each $M_{e, f}$.
   * *Symbol overloading:* $\Phi_k$ denotes both the geometric polynomial $(1 - z^k)/(1 - z)$ in Section 1 and the $\mathbb{F}_2$-invariant functional in Section 3; $m$ denotes both the modulus and auxiliary integers in Sections 1 and 2.

## Individual Reviews

### Reason for Winning

The reference proposal was consistently judged stronger than the competing ideas for the following reasons:

1. **Proving Universal Theorems Where Competitors Leave Conjectures**
   While the competing proposals share the core jet-space lifting, $p$-adic trichotomy, $b$-Mahler/Cartier correspondence, and $\Phi_k$ obstruction tower, they leave the universal share-$1$ behavior outside $b \equiv 2 \pmod 4$ as an unproved conjecture supported only by isolated word checks or intractable brute-force kernel searches. The reference proposal introduces the bottom-up $p$-adic filtration $p^j A_{b, p^k} \cong A_{b, p^{k-j}}$ and a Freshman's-Dream mod-$p$ contraction theorem (Theorems 3 and 4) that **universally proves** $\mu(b, p^k) = 1$ for all $b \ge 2$, all odd primes $p \mid b$ and $4 \mid b$, all $k \ge 1$, and all starting pictures. By the same mechanism, it proves exact invariance of the first-stage hitting probability $\alpha_k = 17/40$ for all $k \ge 3$ at $b = 2$, and proves the $\Phi_k$ invariant universally for all $b \equiv 2 \pmod 4$ and $k \ge 3$ (Theorem 5).

2. **Unconditionally Validated, Tighter Reduction for $(2, 16)$**
   By combining the proved $\alpha_k = 17/40$ invariance with verified one-step bubble annihilation $M_{e,f}(\mathcal{B}_{b, p^k}) = 0$ across $10$ parameter tuples, the reference proposal unconditionally validates the $37$-bit shaved quotient $A_{2, 16}/4 A_{2, 16}$ ($117{,}784$ states) as an exact model for $\mu(2, 16) \approx 0.2138787$. Competing proposals either require a $\sim 6\times$ larger state space ($\sim 708{,}000$–$739{,}032$ states), leave a $10$-bit kernel gap with an unjustified lower bound, or rely on flawed conditional Monte Carlo and refuted global spectral-gap claims.

3. **Cohomological Explanation of the $\mathbb{Z}/4\mathbb{Z}$-Lift Obstruction**
   Instead of merely observing $2$-torsion collapse computationally, the reference proposal formulates the exact monoid-cohomology Bockstein connecting homomorphism $\beta_k^{(\chi)}([\Phi_k]) \in H^1(\Sigma_b, K_{k-1}(A)^*)$ and verifies its nonvanishing at $(2, 4)$ across all four characters, identifying the genuine $H^1$-extension obstruction preventing $\Phi_k$ from thickening into a $\mathbb{Z}/4\mathbb{Z}$-invariant trapping cylinder.

4. **Complete $d \ge 3$ Proofs and Novel Non-Abelian Extensions**
   In $d \ge 3$ cubical grids, the reference proposal supplies complete general-$d$ proofs for both the Model A $(d-1)$-divisibility collapse (via flag-of-hyperplanes descent) and the Model B cyclic no-bubble theorem, whereas competitors either only check small dimensions ($d \le 5$) or leave proofs incomplete. Furthermore, it introduces path-ordered non-abelian group ray-crossing operators, uncovering concrete, verified phenomena—commutator revival in $[S_3, S_3] = A_3$ and a quadratic discrete Chen iterated-integral cocycle in $Q_8$—that directly illuminate the role of commutativity in the baseline operator.

5. **Stronger Core Reliability Despite Localized Secondary Flaws**
   Although the reference proposal contains localized, fixable errors in secondary parts (such as the $k \ge 5$ halving-cascade domain, a raw-kernel rank-$8$ typo in the Bockstein proposition, an omitted unit hypothesis in the $p \mid (b-1)$ exclusion strip, and an under-specified 3D $1$-cochain/$2$-cochain pairing), its core theorems are sound and it cleanly separates proved results from falsifiable conjectures. This outweighs competitors that suffer from false verification claims, identically zero invariant formulas, or refuted dynamical conjectures.

## How this idea was made

**Derived from:**

- Local Jet-Space Architecture and p-Adic Valuation Trichotomy Govern Ray-Crossing Dynamics (`noble-hyacinth-rabbit`): `cosci/run-1/high-potential/local-jet-space-architecture-and-p-adic-valuation-trichotomy-1d09c70a.md`
- Analyze Conant gasket bubble shares using p-adic jet trichotomy and composite coupling (`willing-rose-orca`): `cosci/run-1/high-potential/analyze-conant-gasket-bubble-shares-using-p-adic-jet-trichot-1b25cde7.md`
- Explain ray-crossing bubble dynamics via p-adic jet trichotomy and dual observability (`prudent-bramble-caribou`): `cosci/run-1/high-potential/explain-ray-crossing-bubble-dynamics-via-p-adic-jet-trichoto-fb8b010d.md`
- p-Adic Jet Trichotomy and Composite Coupling Govern Conant Gasket Bubbles (`harmonious-lime-abalone`): `cosci/run-1/high-potential/p-adic-jet-trichotomy-and-composite-coupling-govern-conant-g-ec57ab60.md`

## References
<!-- citation_style: ieee -->

[141] S. Verma, [**Hausdorff dimension and infinitesimal similitudes on complete metric spaces**](https://arxiv.org/abs/2101.07520), *arxiv.org*, 2021.

[159] E. Rowland and R. Yassawi, [**Algebraic power series and their automatic complexity II: modulo prime powers**](https://arxiv.org/abs/2408.00750), *arxiv.org*, 2024.

[164] E. Charlier, T. Karki, and M. Rigo, [**Multidimensional Generalized Automatic Sequences and Shape-symmetric   Morphic Words**](https://arxiv.org/abs/0907.0615), *arxiv.org*, 2009.

[166] M. Rigo, [**Numeration Systems: a Link between Number Theory and Formal Language   Theory**](https://arxiv.org/abs/1204.5887), *arxiv.org*, 2012.

[263] V. Anashin, [**Free Choice in Quantum Theory: A p -adic View**](https://www.ncbi.nlm.nih.gov/pmc/articles/PMC10217028/), *Entropy*, 2023. 10.3390/e25050830

[353] Z.-X. Wen and W. Wu, [**Hankel determinants of the Cantor sequence**](https://arxiv.org/abs/1407.3578), *arxiv.org*, 2014. 10.1360/012014-53

[356] [**Automatic congruences for diagonals of rational functions. - Open Research Online**](https://oro.open.ac.uk/67095/), *open.ac.uk*.

[428] J. Evans, [**The Entropy and Hausdorff Dimension of self-similar sets**](https://arxiv.org/abs/2012.00177), *arxiv.org*, 2020.

[429] V. Chousionis, D. Leykekhman, and M. Urbański, [**The dimension spectrum of graph directed Markov systems**](https://arxiv.org/abs/1802.01125), *arxiv.org*, 2018.

[702] [**Algebraic power-series and diagonals - Lirias - KU Leuven**](https://lirias.kuleuven.be/1411065), *kuleuven.be*.

[703] S. Biswas and B. Saurabh, [**Spectral dimension of $p$-adic integers**](https://arxiv.org/abs/2406.18890), *arxiv.org*, 2024.

