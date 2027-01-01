# Use p-adic jet trichotomy and observability submodules to analyze ray-crossing operators

**Goal:** Abstract & Intersectional Structure of the Conant Gasket
**Status:** HIGH POTENTIAL
**Review score:** 4.0 / 5
**Tournament record:** 10 won, 11 lost, 1 drawn of 22
**Generated on:** December 31, 2026

---

> ### Agent Insights
>
> The proposed framework offers a rigorous algebraic approach to analyzing modular fractal structures through finite-state reductions and exact arithmetic invariants. While several structural components and modular counts are well-supported, independent analysis highlights important caveats, including a refuted numerical spectral anomaly that arose from slow convergence in power iteration and an unverified algebraic lifting claim regarding higher-order modular series. Furthermore, severe computational complexity limits state enumeration for larger parameter regimes. Future work would benefit from resolving these formal lifting gaps and employing more robust scaling methods to handle state-space growth.

## Abstract

The proposed $p$-Adic Jet Trichotomy and Dual Observability Framework reduces the $(b, m)$ ray-crossing operator via the Chinese Remainder Theorem to prime powers $p^k$ and lifts the nonlocal spatial recurrence to an infinite jet space of iterated strict prefix sums, converting child subdivisions into coordinate-independent linear maps $M_{e,f}$ that match bivariate base-$b$ Cartier operators on a pole-free $b$-Mahler generating series. Analyzing the dual observability submodule $\mathcal{O}_{b,m}$ and its state quotient $V_{b,m}$ (whose $\mathbb{Z}_p$-extension requires a profinite inverse limit due to an $\mathrm{Ext}^1$ duality obstruction) yields a prime-divisibility trichotomy: primes $p \mid (b-1)$ and $p \nmid b(b-1)$ forbid mod-$p$ bubbles via $2$-dimensional invertible and infinite expansive observability, respectively, whereas $p \mid b$ induces $p$-adic jet contraction into finite triangular-valuation quotients $A_{b, p^k} \twoheadrightarrow V_{b, p^k}$. Whenever $\mathrm{rad}(m) \mid b$, this finiteness establishes 2D $[b,b]$-automaticity, rational bubble shares via Markov absorption, and a multigraph GD-IFS Hausdorff dimension $\log_b(\rho(A_{\mathrm{trans}}))$ for the non-bubble fractal. Within this framework, the $17/40$ bubble share at $(2, 8)$ and its empirical mod-$2$ parity rule are proved using a unique invariant $\mathbb{F}_2$-cocycle on $\ker(V_{2,8} \to V_{2,4})$, which further generalizes to a $b \equiv 2 \pmod 4$ trapping selection rule (with a nontrivial $2$-adic power-series lift observed up to $m = 64$ at $b = 2$) and contrasts with odd-prime behavior such as the failure of $(2,4)/(2,2)$ spectral invariance at $(3, 9)$.

## Attributes

| Attribute | Value |
|---|---|
| Mathematical Framework | p-adic Dynamics |
| Evidence Strength | 4 |
| Correctness | 4 |
| Novelty | 4 |
| Feasibility | 3 |

## Core Hypothesis and Innovations

### Overview: The \(p\)-Adic Jet Trichotomy and Dual Observability Framework

Fix integers \(b \ge 2\) and \(m \ge 2\). In the baseline planar construction (`co-scientist-brief.md`), a cell \((p, q)\) at level \(n\) carries cumulative top-edge and left-edge sums \((P, R) \in (\mathbb{Z}/m\mathbb{Z})^2\) evolving at child \((bp+e, bq+f)\) (\(0 \le e, f < b\), \(B = b - 1\)) via
$$R'(bp+e, bq+f) = T_e(p, q) = R(p, q) + B(XP)(p, q) + e P(p, q),$$
$$P'(bp+e, bq+f) = P(p, q) + B(Y T_e)(p, q) + f T_e(p, q),$$
where \(X\) and \(Y\) are strict horizontal and vertical prefix sums. Because the update is \(\mathbb{Z}\)-linear, the Chinese Remainder Theorem (CRT) splits the \((b, m)\) dynamics into an independent direct product over prime-power factors \(p^k \parallel m\), and a cell is a bubble modulo \(m\) if and only if it is simultaneously a bubble modulo every \(p^k \parallel m\). It therefore suffices to analyze prime-power moduli \(m = p^k\) and recombine via CRT.

Lifting each cell's state to the infinite jet of all iterated strict prefix sums \(X^a Y^c P\) and \(X^a Y^c R\) converts the nonlocal spatial recurrence into a coordinate- and level-independent family of \(b^2\) linear endomorphisms \(M_{e,f}\). The entire parameter space splits into a **trichotomy** governed by the divisibility of \(b\) and \(b - 1\) by each prime \(p \mid m\):

```mermaid
flowchart TD
    A["Global (b, m) ray-crossing operator (CRT split to m = p^k)"] --> B["Lift to infinite prefix-sum jet space J_m with local maps M(e,f)"]
    B --> C{"Divisibility of b and b-1 by prime p"}
    C -->|"p | (b-1)"| D1["Nonlocal X, Y terms vanish mod p; 2D invertible quotient F_p^2"]
    C -->|"p nmid b(b-1)"| D2["Expansive upward coupling; infinite observability module O(b,p)"]
    C -->|"p | b (r = v_p(b) >= 1)"| D3["p-adic jet contraction: finite quotients A(b,p^k) ->> V(b,p^k)"]
    D1 --> E1["No mod-p bubbles from framed cell (1,1)"]
    D2 --> E2["No mod-p bubbles for any nonzero mod-p top edge"]
    D3 --> F["2D b-automatic tree automaton; exact rational bubble share"]
    F --> G1["Unique absorbing SCC {0}: measure-1 bubbles; GD-IFS dim_H = log_b(rho)"]
    F --> G2["Nontrivial closed SCC in V(b,p^k): rational bubble share < 1"]
```

---

### 1. Exact Locality, Dual Observability, and Unification of \(A_{b, p^k}\) and \(V_{b, p^k}\)

#### Local Linear Maps on the Jet Space
Expanding \((R', P')\) in the binomial basis \(\binom{e}{s_x}\binom{f}{s_y}\) (\(s_x, s_y \in \{0, 1\}\)) gives
$$R' = \binom{e}{0}\binom{f}{0}(R + B XP) + \binom{e}{1}\binom{f}{0} P,$$
$$P' = \binom{e}{0}\binom{f}{0}(P + B YR + B^2 XYP) + \binom{e}{1}\binom{f}{0}(B YP) + \binom{e}{0}\binom{f}{1}(R + B XP) + \binom{e}{1}\binom{f}{1} P.$$
From `co-scientist-brief.md`, for any sequence \(F\) at level \(n\) and \(G(bk+f) = \binom{f}{s} F(k)\) (\(s \in \{0,1\}\)), iterated strict prefix sums satisfy \((Y^j G)(bq+f_0) = \sum_{i=0}^j c_i(b, j, s, f_0)(Y^i F)(q)\) for \(j \ge 1\) (and \(c_0(b, 0, s, f_0) = \binom{f_0}{s}\)), with \(c_j(b, j, 0, f_0) = b^j\) stated in the brief and \(c_j(b, j, 1, f_0) = \binom{b}{2} b^{j-1}\) deduced from its proof (see Section 2 for a pole-free derivation). Because \(X'\) and \(Y'\) act independently on the two coordinates and commute, every child jet \((X'^a Y'^c P')(bp+e_0, bq+f_0)\) and \((X'^a Y'^c R')(bp+e_0, bq+f_0)\) is a finite \(\mathbb{Z}\)-linear combination of parent jets \((X^u Y^v P)(p, q)\) and \((X^u Y^v R)(p, q)\) with \(u \le a+1\), \(v \le c+1\). Both the baseline recurrence and the lift hold unchanged at the top and left boundaries (\(p = 0\) or \(q = 0\)), where strict prefix sums over empty sets vanish.

Let \(\mathcal{J}_m = (\mathbb{Z}/m\mathbb{Z})^{\mathbb{N}^2 \times \{P, R\}}\) be the infinite-product jet space, and let \(\mathcal{F}_m = \bigoplus_{\mathbb{N}^2 \times \{P, R\}} \mathbb{Z}/m\mathbb{Z}\) be its **finitely supported dual**, the free \(\mathbb{Z}/m\mathbb{Z}\)-module on the formal coordinate functionals \(P_{a,c} = X^a Y^c P\) and \(R_{a,c} = X^a Y^c R\). The child updates define \(b^2\) coordinate- and level-independent linear maps \(M_{e,f}: \mathcal{J}_m \to \mathcal{J}_m\) whose dual pullbacks \(M_{e,f}^T\) act on \(\mathcal{F}_m\).

Because \(T_e = T_0 + e P\), a cell is locally blank if and only if \(P_{0,0} = 0\) and \(T_0 = R_{0,0} + B P_{1,0} = 0\). Define the **observability submodule** \(\mathcal{O}_{b,m} \subseteq \mathcal{F}_m\) as the smallest \(M_{e,f}^T\)-invariant \(\mathbb{Z}/m\mathbb{Z}\)-submodule containing \(P_{0,0}\) and \(T_0\). Because \(\mathbb{Z}/m\mathbb{Z}\) is self-injective (quasi-Frobenius), \(\mathrm{Hom}_{\mathbb{Z}/m\mathbb{Z}}(-, \mathbb{Z}/m\mathbb{Z})\) is exact, and the pairing \(\mathcal{J}_m \times \mathcal{F}_m \to \mathbb{Z}/m\mathbb{Z}\) yields a canonical isomorphism even when \(\mathcal{O}_{b,m}\) is infinitely generated:
$$V_{b,m} \;=\; \mathrm{Hom}_{\mathbb{Z}/m\mathbb{Z}}(\mathcal{O}_{b,m}, \mathbb{Z}/m\mathbb{Z}) \;\cong\; \mathcal{J}_m / \mathcal{O}_{b,m}^\perp.$$
Each \(M_{e,f}\) descends to \(V_{b,m}\), and a cell is a bubble modulo \(m\) if and only if its projected state in \(V_{b,m}\) is \(0\). The framed unit square starts at level \(0\) with \(P_{0,0} = R_{0,0} = 1\) and all higher jets \(0\).

#### Coprime Regimes and Mod-\(L\) vs. Mod-\(m\) Boundary Relaxations
When a prime \(L \mid m\) satisfies \(L \nmid b\):
- **Case \(L \mid (b - 1)\):** Since \(B \equiv 0 \pmod L\), \(\mathcal{O}_{b, L} = \mathrm{span}_{\mathbb{F}_L}(P_{0,0}, R_{0,0})\) is \(2\)-dimensional and the induced maps on \(V_{b, L} \cong \mathbb{F}_L^2\) are invertible, so \((1, 1)\) never reaches \((0, 0)\).
- **Case \(L \nmid b(b - 1)\):** Since \(B b^j \in \mathbb{F}_L^\times\) for all \(j \ge 0\), \(\mathcal{O}_{b, L}\) is infinite-dimensional and contains all \(Y^j P_{0,0}\), forcing \(P(p, k) \equiv 0 \pmod L\) for all \(k \le q\) and contradicting \(h(p, 0) \not\equiv 0 \pmod L\).

*Scope of boundary relaxations:* Relaxing the initial picture so that \((P, R) \equiv (0, 0) \pmod L\) (when \(L \mid (b-1)\)) or \(h(p, 0) \equiv 0 \pmod L\) (when \(L \nmid b(b-1)\)) produces a bubble **modulo \(L\)**, which is a bubble modulo \(m\) only when \(m = L\) (or when the cell is simultaneously a bubble modulo every prime-power factor of \(m\)). For example, at \((b, m, L) = (3, 6, 2)\) or \((3, 10, 2)\), \((h, v) = (2, 2)\) is a mod-\(2\) bubble but not a mod-\(6\) or mod-\(10\) bubble; at \((b, m, L) = (2, 15, 3)\), \((h, v) = (3, 3)\) is a mod-\(3\) bubble but not a mod-\(15\) bubble.

#### Coordinate-Aligned Triangular-Valuation Quotient \(A_{b, p^k}\) and Canonical Surjection \(A_{b, p^k} \twoheadrightarrow V_{b, p^k}\)
Now specialize to \(m = p^k\) with \(p \mid b\) and \(r = v_p(b) \ge 1\). Under \(M_{e,f}^T\), increasing \(X\)- or \(Y\)-jet order occurs exclusively through terms carrying \(s_x = 0\) with an \(X\) factor (\(B XP\) in \(R'\), \(B^2 XYP\) and \(\binom{e}{0}\binom{f}{1}(B XP)\) in \(P'\)) or \(s_y = 0\) with a \(Y\) factor (\(B YR\), \(B^2 XYP\), and \(\binom{e}{1}\binom{f}{0}(B YP)\) in \(P'\)), each multiplying by \(c_j(b, j, 0, \cdot) = b^j\) along the incremented axis. Define the triangular-valuation precision profile
$$w_P(a, c) = \max\!\left(0,\; k - r\left(\binom{a}{2} + \binom{c}{2}\right)\right), \qquad w_R(a, c) = \max\!\left(0,\; k - r\left(\binom{a+1}{2} + \binom{c}{2}\right)\right),$$
and the coordinate-aligned finite abelian \(p\)-group
$$A_{b, p^k} \;=\; \bigoplus_{a, c \ge 0} \left(\mathbb{Z}/p^{w_P(a, c)}\mathbb{Z} \;\oplus\; \mathbb{Z}/p^{w_R(a, c)}\mathbb{Z}\right),$$
dual to the coordinate-aligned submodule \(\mathcal{A}^*_{b, p^k} = \bigoplus_{w_P > 0} p^{k - w_P}(\mathbb{Z}/p^k\mathbb{Z}) P_{a,c} \oplus \bigoplus_{w_R > 0} p^{k - w_R}(\mathbb{Z}/p^k\mathbb{Z}) R_{a,c} \subseteq \mathcal{F}_{p^k}\).

**Proposition (Unified Finite Quotients — algebraically deduced and directly verified).** *For every \(b \ge 2\), prime \(p \mid b\) with \(r = v_p(b) \ge 1\), and \(k \ge 1\):*
1. *\(A_{b, p^k}\) is closed under all \(b^2\) maps \(M_{e,f}\) and is the minimal coordinate-aligned quotient of \(\mathcal{J}_{p^k}\) determining \((P, R) \pmod{p^k}\) at all descendants (directly verified across all leading and non-leading subdivision coefficients for prime-power and composite bases up to \(k = 16\)).*
2. *Because \(\mathcal{A}^*_{b, p^k}\) is \(M_{e,f}^T\)-invariant and contains \(P_{0,0}\) and \(T_0\), there is an inclusion \(\mathcal{O}_{b, p^k} \subseteq \mathcal{A}^*_{b, p^k} \subseteq \mathcal{F}_{p^k}\) and hence a canonical \(M_{e,f}\)-equivariant surjection*
   $$\mathcal{J}_{p^k} \;\twoheadrightarrow\; A_{b, p^k} \;\twoheadrightarrow\; V_{b, p^k} \;=\; \mathcal{J}_{p^k} / \mathcal{O}_{b, p^k}^\perp,$$
   *whose kernel is precisely the **bubble subgroup** \(\mathcal{B}_{b, p^k} = \mathcal{O}_{b, p^k}^\perp / (\mathcal{A}^*_{b, p^k})^\perp \subseteq A_{b, p^k}\), the maximal \(M_{e,f}\)-invariant subgroup of locally blank states in \(A_{b, p^k}\).*
3. *By submodule monotonicity for finite abelian \(p\)-groups, the Smith normal form invariant factors \(p^{\lambda_1} \ge \dots \ge p^{\lambda_s}\) of \(\mathcal{O}_{b, p^k}\) are dominated term-by-term by the sorted positive values \(p^{\mu_1} \ge \dots \ge p^{\mu_{N_k}}\) of \(\{p^{w_P(a,c)}, p^{w_R(a,c)}\}\) inside the quarter-disk \(\binom{a}{2} + \binom{c}{2} < k/r\). Consequently, as \(k \to \infty\),*
   $$s(\mathcal{O}_{b, p^k}) \;\le\; N_k \;\sim\; \frac{\pi k}{r}, \qquad \log_p |V_{b, p^k}| \;\le\; \log_p |A_{b, p^k}| \;\sim\; \frac{\pi k^2}{2r}.$$
4. *For every \(k \ge 1\), the kernel of the canonical projection \(\pi_k: A_{b, p^k} \to A_{b, p^{k-1}}\) is an elementary abelian \(p\)-group \(K_k = \ker(\pi_k) \cong \mathbb{F}_p^{N_k}\).*

This exact surjection \(V_{b, p^k} \cong A_{b, p^k}/\mathcal{B}_{b, p^k}\) reconciles the two perspectives: \(A_{b, p^k}\) provides explicit closed-form coordinates, exact uniform kernels \(K_k \cong \mathbb{F}_p^{N_k}\), and sharp asymptotic bounds, while \(V_{b, p^k}\) quotients out the unobservable bubble subgroup \(\mathcal{B}_{b, p^k}\) (e.g., \(|\mathcal{B}_{2,4}| = 4\), \(|\mathcal{B}_{2,8}| = 32\), \(|\mathcal{B}_{3,3}| = 9\)) so that \(0 \in V_{b, p^k}\) is the unique bubble state.

#### Exact Consequences: Rationality, 2D \(b\)-Automaticity, and Multigraph GD-IFS Dimension
Whenever \(\mathrm{rad}(m) \mid b\), finiteness of \(A_{b, m} \twoheadrightarrow V_{b, m}\) immediately yields three structural consequences:
1. **2D \([b, b]\)-automaticity:** The finite-state closure defines a deterministic top-down linear tree automaton generating the level-\(n\) arrays \((P, R) \pmod m\) from the framed root, placing them in the class of multidimensional \([b, b]\)-automatic sequences with finite \([b, b]\)-kernels (Salon 1987; Allouche and Shallit 2003 [cite: 159]).
2. **Exact rationality of bubble shares:** Choosing a uniformly random point in \([0, 1]^2\) induces a finite-state Markov chain on the reachable states of \(V_{b,m}\) with transition probabilities \(1/b^2\). The Lebesgue measure \(\mu(b, m)\) of the union of all bubbles equals the absorption probability into \(\{0\}\), which solves a finite linear system over \(\mathbb{Q}\) and is therefore strictly rational.
3. **Hausdorff dimension of the non-bubble fractal:** When \(\{0\}\) is the unique absorbing strongly connected component (SCC) of \(V_{b,m}\), the non-bubble set is the limit set of a graph-directed iterated function system (GD-IFS) on the transient subgraph \(V_{b,m} \setminus \{0\}\) with similarity contraction ratio \(1/b\) along every directed edge. Two technical prerequisites hold automatically:
   - *No sinks:* If \(M_{e,f}(u) = 0\) in \(V_{b,m}\) for all \(e, f\), then \(u\) annihilates all pullbacks of \(P_{0,0}\) and \(T_0\) and hence lies in \(\mathcal{O}_{b,m}^\perp\), forcing \(u = 0\).
   - *Directed multigraph GD-OSC:* The transient adjacency matrix \(A_{\mathrm{trans}}\) encodes a directed multigraph whose parallel edges carry distinct base-\(b\) labels \((e, f)\) corresponding to subsquares with disjoint interiors. By the directed-multigraph extension of Mauldin and Williams (1988) [cite: 428, 429] (see Mauldin and Urbański 2003 [cite: 429, 517]; Troscheit 2015; Ghenciu, Munday, and Roy 2015), the graph-directed open set condition holds, giving Hausdorff dimension \(\dim_H = \log_b(\rho(A_{\mathrm{trans}}))\) whenever \(\log_b(\rho) > 1\) (boundary overlaps along base-\(b\) grid lines form a countable union of \(1\)-dimensional segments and do not affect Hausdorff dimension above \(1\)).

---

### 2. Pole-Free Bivariate Mahler–Cartier Equivalence and Profinite \(\mathbb{Z}_p\) Obstructions

#### Exact Matrix Mahler Equation and Cartier Operator Equivalence in \(\mathbb{Z}[[x,y]]^2\)
Extending the \((b, m)\) recurrence to the infinite quadrant \(\mathbb{N}^2\) (which agrees with the \(b^n \times b^n\) grid modulo \((x^{b^n}, y^{b^n})\)), let \(F_n(x, y) = \sum_{p,q \ge 0} (P_n(p,q), R_n(p,q))^T x^p y^q \in \mathbb{Z}[[x, y]]^2\). Because \((1 - x)\) and \((1 - y)\) are units in \(\mathbb{Z}[[x, y]]\), summing over \(0 \le e, f < b\) yields an exact \(2 \times 2\) matrix Mahler functional equation in \(\mathbb{Z}[[x, y]]^2\) with no poles:
$$F_{n+1}(x, y) = A(x, y) F_n(x^b, y^b), \qquad A(x, y) = [b]_x [b]_y \begin{pmatrix} 1 & \frac{y[b-1]_y}{(1-y)[b]_y} \\ 0 & 1 \end{pmatrix} \begin{pmatrix} 1 & 0 \\ \frac{x[b-1]_x}{(1-x)[b]_x} & 1 \end{pmatrix}, \qquad [k]_x = \frac{1-x^k}{1-x}.$$
Since strict prefix sums \(X\) and \(Y\) act as multiplication by \(\frac{x}{1-x}\) and \(\frac{y}{1-y}\), the generating series of the \((a, c)\)-jet is \(\left(\frac{x}{1-x}\right)^a \left(\frac{y}{1-y}\right)^c F_n(x, y) \in \mathbb{Z}[[x, y]]^2\). Define the bivariate base-\(b\) Cartier (section) operator \(\Lambda_{e_0, f_0}: \mathbb{Z}[[x, y]] \to \mathbb{Z}[[x, y]]\) by
$$\Lambda_{e_0, f_0}\!\left(\sum_{p, q \ge 0} c_{p,q} x^p y^q\right) = \sum_{p, q \ge 0} c_{bp+e_0,\, bq+f_0}\, x^p y^q.$$
Using \(\Lambda_{e_0, f_0}(g(x,y) h(x^b, y^b)) = \Lambda_{e_0, f_0}(g(x,y)) h(x,y)\) and the exact identity \(\frac{1}{1-x} = \frac{[b]_x}{1-x^b}\) in \(\mathbb{Z}[[x]]\), pulling \((1-x^b)^{-j}\) out of the 1D Cartier operator \(\Lambda_{f_0}\) gives, for \(Q_s(x) = \sum_{f=0}^{b-1} \binom{f}{s} x^f\) (\(s \in \{0, 1\}\)) and all \(j \ge 0\):
$$\Lambda_{f_0}\!\left(\left(\frac{x}{1-x}\right)^j Q_s(x)\right) \;=\; \frac{\Lambda_{f_0}\!\left(x^j [b]_x^j Q_s(x)\right)}{(1 - x)^j} \;=\; \sum_{i=0}^{j} c_i(b, j, s, f_0) \left(\frac{x}{1-x}\right)^i.$$
This establishes two exact facts directly in \(\mathbb{Z}[[x,y]]^2\) without crossing any poles at \(x = 1\) or \(y = 1\):
1. **Operator equivalence:** \(\Lambda_{e_0, f_0}\) preserves the free \(\mathbb{Z}\)-module \(\mathbb{Z}\!\left[\frac{x}{1-x}, \frac{y}{1-y}\right] \cdot F_n(x, y) \subseteq \mathbb{Z}[[x,y]]^2\), and its matrix in the jet basis is **literally \(M_{e_0, f_0}^T\)**.
2. **Pole-free derivation of \(c_j(b, j, s, f_0)\):** Clearing \((1-x)^j\) gives the polynomial identity \(\Lambda_{f_0}(x^j [b]_x^j Q_s(x)) = \sum_{i=0}^j c_i(b, j, s, f_0)\, x^i (1-x)^{j-i} \in \mathbb{Z}[x]\). Evaluating at \(x = 1\) and using \(x^j [b]_x^j Q_s(x) \equiv b^{j-1} Q_s(1) [b]_x \pmod{x^b - 1}\) for \(j \ge 1\) immediately yields
   $$c_j(b, j, s, f_0) \;=\; b^{j-1} Q_s(1) \;=\; b^{j-1} \binom{b}{s + 1}.$$

*Scope relative to Denef–Lipshitz and Rowland–Yassawi:* Established Cartier-operator automaticity theorems (Denef and Lipshitz 1987 [cite: 159, 175, 518]; Rowland and Yassawi 2015, 2017, 2024) prove \(p\)-automaticity modulo \(p^k\) and construct profinite \(p\)-automata for **algebraic** power series (or diagonals of rational functions) in a **prime base \(p\)**. Here, \(F_\infty(x, y)\) is instead a bivariate **\(b\)-Mahler series** (not algebraic over \(\mathbb{Z}_p\)), and the jet-space truncation operates for arbitrary **composite bases \(b\)** whenever \(\mathrm{rad}(m) \mid b\). Conversely, when \(L \mid m\) satisfies \(L \nmid b\), \(b\) is a unit modulo \(L\), so \(\Lambda_{e_0, f_0}\) does not contract the \((1-x)^{-a}(1-y)^{-c}\) filtration modulo \(L\), explaining why Christol–Salon–Denef–Lipshitz automaticity does not yield the coprime no-bubble theorem.

#### General Rings, the \(\mathrm{Ext}^1\) Duality Obstruction, and the Profinite \(\mathbb{Z}_p\)-Limit
Because the matrices \(M_{e,f}\) have integer entries, \(M_{e,f}\) acts on \(\mathcal{J}_R\) and descends to \(\mathcal{J}_R / \mathcal{O}_{b,R}^\perp\) over any commutative ring \(R\). However, the isomorphism \(\mathcal{J}_R / \mathcal{O}_{b,R}^\perp \cong \mathrm{Hom}_R(\mathcal{O}_{b,R}, R)\) requires self-injectivity of \(R\) (which holds for \(\mathbb{Z}/m\mathbb{Z}\)). Over a non-self-injective ring such as \(R = \mathbb{Z}\) or \(\mathbb{Z}_p\), the cokernel of \(\mathcal{J}_R / \mathcal{O}_{b,R}^\perp \hookrightarrow \mathrm{Hom}_R(\mathcal{O}_{b,R}, R)\) is \(\mathrm{Ext}^1_R(\mathcal{F}_R / \mathcal{O}_{b,R}, R)\), which is nonzero at \(b = 2\) because \(\mathcal{F}_R / \mathcal{O}_{2,R}\) carries \(2\)-torsion (already reflected in the order-\(2\) summands of \(\mathcal{O}_{2,4}\)).

Accordingly, the canonical \(p\)-adic dynamical object is the **profinite inverse limit**
$$\widehat{A}_{b, p} = \varprojlim_k A_{b, p^k} \;\twoheadrightarrow\; \widehat{V}_{b, p} = \varprojlim_k V_{b, p^k},$$
a compact profinite \(\mathbb{Z}_p\)-module acted on continuously by \(\widehat{M}_{e,f}\). For the framed unit square, hitting \(0 \in \widehat{V}_{p, p}\) at a finite level would produce a \(\mathbb{Z}\)-bubble and contradict the coprime no-bubble theorem modulo any prime \(L \nmid p\), so finite-level \(\mathbb{Z}_p\)-bubbles have measure \(0\); by contrast, the measure of points converging to \(0\) in the profinite topology is the non-increasing limit \(\lim_{k \to \infty} \mu(p, p^k)\).

---

### 3. Verified Finite-Level Invariants, Spectral Anomalies, and the \(b \equiv 2 \pmod 4\) Phase Transition

#### Verified Finite-State Invariants Across \((b, m)\)
Direct symbolic computation of \(\mathcal{O}_{b,m}\) (via Howell/Smith normal form), construction of \(A_{b,m}\) and \(V_{b,m}\), breadth-first reachability from the framed root, Tarjan SCC decomposition, and sparse spectral-radius / rational absorption solves yield the following verified table:

| \((b, m)\) | \(\log_p |A_{b,m}|\) / \(\log_p |V_{b,m}|\) | Reachable in \(A_{b,m}\) / \(V_{b,m}\) | Closed SCCs in \(V_{b,m}\) | Bubble share \(\mu(b, m)\) | Transient \(\rho\) / \(\dim_H\) |
| :--- | :---: | :---: | :--- | :---: | :---: |
| \((2, 2)\) | \(6\) / \(6\) | \(35\) / \(35\) | \((1, \text{bubble})\) | \(1\) (exact) | \(3.84937692\dots\) / \(1.94462494\dots\) |
| \((2, 4)\) | \(19\) / \(17\) | \(3{,}503\) / \(3{,}444\) | \((1, \text{bubble})\) | \(1\) (exact) | \(3.84937692\dots\) / \(1.94462494\dots\) |
| \((2, 8)\) | \(34\) / \(29\) | \(743{,}748\) / \(739{,}032\) | \((1, \text{bubble})\), \((151, \text{trap})\) | \(17/40\) (exact) | Non-bubble measure \(23/40\) |
| \((3, 3)\) | \(6\) / \(4\) | \(113\) / \(65\) | \((1, \text{bubble})\) | \(1\) (exact) | \(8.34003745\dots\) / \(1.93067903\dots\) |
| \((3, 9)\) | \(19\) / \(14\) | \(46{,}943\) / \(25{,}909\) | \((1, \text{bubble})\) | \(1\) (exact) | \(8.39191466\dots\) / \(1.93632342\dots\) |
| \((3, 27)\) | \(34\) / — | — / — | \((1, \text{bubble})\) in \(\ker(\pi_3)\) | \(1\) (exact) | — |
| \((5, 5)\) | \(6\) / \(4\) | — / \(625\) | \((1, \text{bubble})\) | \(1\) (exact) | \(24.36950163\dots\) / \(1.98412899\dots\) |
| \((6, 4)\) | \(19\) / — | \(54{,}016\) / — | \(3\) reachable bubbles in \(A_{6,4}\) | \(1\) (exact) | — |

*(Note on \((3, 27)\): exhaustive Tarjan SCC analysis over all \(3^{12} = 531{,}441\) states of \(\ker(V_{3,27} \to V_{3,9})\) confirms a unique closed SCC \(\{0\}\); combined with \(\mu(3, 9) = 1\), this proves \(\mu(3, 27) = 1\).)*

Four structural phenomena emerge from these computations:

1. **General even-\(b\) valuation drop:** For every even base \(b \ge 2\) and \(2 \mid m\), \(v_2(\binom{b}{2}) = v_2(b) - 1 < v_2(b)\), whereas for every odd prime \(p \mid b\), \(v_p(\binom{b}{2}) = v_p(b)\). Thus \(s = 1\) linear child-index terms survive at lower precision whenever \(2 \mid \gcd(b, m)\), expanding \(\mathcal{O}_{2, 2}\) to \(6\) generators (vs. \(4\) generators \(P, T_0, YP, YT_0\) for \(\mathcal{O}_{3,3}\) and \(\mathcal{O}_{5,5}\), where \(\mathcal{B}_{3,3} = \mathrm{span}_{\mathbb{F}_3}\{e_R + e_{XP}, e_{YR} + e_{XYP}\}\) is \(2\)-dimensional).
2. **Conant's gasket dimension and failure of \((2,4)/(2,2)\) spectral invariance at \(p = 3\):** For the baseline Conant gasket \((2, 2)\), the exact GD-IFS Hausdorff dimension \(\log_2(\rho) \approx 1.9446249429\) has \(\rho \approx 3.8493769207\) matching the square of the dominant root of Colin Barker's conjectured OEIS A328078 half-generation generating-function denominator \(1 - x - 2x^2 + 2x^3 - 4x^4 + 4x^6 - 4x^7\). For any finite-to-one deterministic graph factor map \(\pi: V_{b, p^2} \twoheadrightarrow V_{b, p}\) with identical edge labels \((e, f)\), the fiber over any nonzero mod-\(p\) SCC automatically has relative spectral radius \(1\); thus the nontrivial content of \(\rho(A_{\mathrm{trans}}(2,4)) = \rho(A_{\mathrm{trans}}(2,2))\) is that the kernel fiber \(\ker(\pi) \setminus \{0\}\) has spectral radius at most \(\rho(A_{\mathrm{trans}}(2,2))\). By contrast, at \((3, 9)\), direct power iteration on the \(46{,}943\) reachable states of \(A_{3, 9}\) outside its \(7\) reachable bubble states yields \(\rho(A_{\mathrm{trans}}(3, 9)) \approx 8.3919146645 > \rho(A_{\mathrm{trans}}(3, 3)) \approx 8.34003745\), proving that spectral invariance fails at \(p = 3\) because \(\ker(V_{3,9} \to V_{3,3}) \setminus \{0\}\) carries strictly larger topological entropy.
3. **Exact \(\mathbb{F}_2\)-cocycle proof of \(17/40\) at \((2, 8)\) and complete proof of the brief's mod-\(2\) rule:**
   - Algebraically, \(\mathcal{O}_{2,8} \cong (\mathbb{Z}/8\mathbb{Z})^6 \oplus (\mathbb{Z}/4\mathbb{Z})^5 \oplus (\mathbb{Z}/2\mathbb{Z})\), and its \(2\)-torsion kernel \(K = \ker(V_{2,8} \to V_{2,4}) = V_{2,8}[2]\) has size \(2^{12} = 4{,}096\) (corresponding to \(K_3 \cong \mathbb{F}_2^{15}\) in \(A_{2,8}\), where \(X^2 Y^2 P \pmod 2\) and \(X Y^2 R \pmod 2\) first activate).
   - On \(K_3\), all four child maps satisfy \((X Y^2 R)' = 0\) and \((X^2 Y^2 P)' = X^2 Y^2 P + X Y^2 R \pmod 2\), making \(\Phi' = 4(X^2 Y^2 P + X Y^2 R) \pmod 8\) (equivalently \(\Phi = 4(X+1) Y^2 T_0 \pmod 8\) on \(K\)) the **unique** nonzero \(M_{e,f}\)-invariant linear functional on \(K\).
   - *Exhaustive computation* over all \(4{,}096\) states of \(K\) (and \(32{,}768\) states of \(K_3\)) establishes that \(K\) has exactly two closed SCCs—\(\{0\}\) (size \(1\), \(\Phi = 0\)) and a non-bubble trap (size \(151\), \(\Phi = 4\))—and that the basin of attraction of \(\{0\}\) in \(K\) is identically \(\ker \Phi\).
   - Globally on \(V_{2,8}\), the pullback increment \(\delta_{e,f} = M_{e,f}^T(\Phi) - \Phi \pmod 8\) factors through \(\pi: V_{2,8} \twoheadrightarrow V_{2,4}\) (note representative dependence: \(\Phi\) and \(\Phi'\) differ by \(4 Y^2 T_0 \in 2\mathcal{O}_{2,8}\) globally, so \(M_{1,0}^T(\Phi) - \Phi \equiv 0 \pmod 8\) whereas \(M_{0,0}^T(\Phi') - \Phi' \equiv 0 \pmod 8\); in \(A_{2,8}\), \(\Phi'\) yields the exact group-homomorphic quotient \(A_{2,4} \times \mathbb{F}_2\) with \(7{,}006\) reachable states). Exact rational linear solving of the resulting signed cocycle system on \(V_{2,4} \times \mathbb{F}_2\) yields \(\mu(2, 8) = 17/40\) identically (with the signed expectation \(z(s) = \mathbb{E}[(-1)^{\Phi_\tau} \mid s]\) taking \(13\) distinct rational values with denominators dividing \(20\), though forward partition-refinement lumping of \(V_{2,4}\) still requires \(1{,}694\) classes).
   - *Proof of the brief's empirical mod-\(2\) rule:* Requiring all order-\(\le 2\) prefix sums other than \(X^2 Y^2 P\) to be even defines a \(64\)-state subset \(S \subseteq V_{2,4}\) (\(42\) reachable), only \(1\) state of which lies in \(K\). The rule holds because \(S\) is forward-invariant under all four \(M_{e,f}\) and annihilates all four cocycle increments \(\delta_{e,f}\), so \(\Phi\) is already conserved upon entering \(S\) (before reaching \(K\)), where it collapses to \(4 X^2 Y^2 P \pmod 8\).
4. **The \(b \equiv 2 \pmod 4\) selection rule and non-trivial \(2\)-adic series lift of \(\Phi\):**
   - For general \((b, p)\) with \(r = v_p(b)\), \(X^2 Y^2 P\) first activates in \(K_{2r+1} = \ker(A_{b, p^{2r+1}} \to A_{b, p^{2r}})\) with self-coupling coefficient \(B^2 c_1(b, 2, 0, e_0) c_1(b, 2, 0, f_0) \equiv B^2 \binom{b}{2}^2 \pmod p\). This is nonzero modulo \(p\) **if and only if \(p = 2\) and \(r = 1\), i.e., \(b \equiv 2 \pmod 4\)**.
   - Direct computation confirms \(0\) common \(1\)-eigenvectors on \(K_{2r+1}\) (and higher \(K_k\)) for \((3, 27)\), \((3, 81)\), \((5, 25)\), \((5, 125)\), \((4, 32)\), and \((6, 27)\), versus a \(1\)-dimensional common \(1\)-eigenspace spanned by \(\Phi = X Y^2 T_0 \pmod 2\) for both \((2, 8)\) and \((6, 8)\). For \((6, 8)\), \(\Phi' - \Phi \pmod 2\) factors through \(A_{6, 4}\) and vanishes on all \(3\) reachable bubble states of \(A_{6, 4}\); Jacobi iteration on the \(54{,}016\)-state signed cocycle system gives \(z(\text{root}) \approx 0.0327\) (residual \(2.12 \times 10^{-4}\)), predicting \(\mu(6, 8) \approx 0.5163\).
   - **Verified \(2\)-adic series lift at \(b = 2\) (\(k = 3, 4, 5, 6\)):** Computing the common left \(1\)-eigenspace of \(M_{e,f}|_{K_k}\) over \(\mathbb{F}_2\) yields \(\dim = 1\) for every \(k \in \{3, 4, 5, 6\}\):
     * \(k = 3\) (\(N_3 = 15\)): \(R_{1,2}^{[1]} + P_{2,2}^{[1]} = X Y^2 T_0 \pmod 2\).
     * \(k = 4\) (\(N_4 = 22\)): \(R_{1,2}^{[2]} + P_{2,2}^{[2]}\) (the \(2^1\)-bit of \(X Y^2 T_0\)). Moreover, exhaustive Tarjan SCC analysis over all \(2^{17} = 131{,}072\) states of \(\ker(V_{2,16} \to V_{2,8})\) confirms exactly two closed SCCs (sizes \(1\) and \(151\)) and \(0\) intermediate-probability states, explaining the approximate halving \(\mu(2, 16) \approx 0.2138787 \approx \frac{1}{2}(17/40)\).
     * \(k = 5\) (\(N_5 = 26\)): \(R_{1,2}^{[3]} + P_{2,2}^{[3]} + R_{1,3}^{[1]} + R_{2,2}^{[1]} + P_{2,3}^{[1]} + P_{3,2}^{[1]}\), corresponding in jet coordinates to \(X Y^2 \bigl(1 + 4(X + Y)\bigr) T_0 \pmod 8\).
     * \(k = 6\) (\(N_6 = 26\)): the exact same \(6\) coordinates lifted by one bit.
     Thus, any continuous \(\mathbb{Z}_2\)-valued conserved functional lifting \(\Phi\) is **not** simply \(X Y^2 T_0\), but a non-trivial \(2\)-adic power series \(\widehat{\Phi} = X Y^2(1 + 4(X + Y) + O(8)) T_0\) acquiring higher-order terms at triangular-number thresholds.

---

### 4. Falsifiable Conjectures, Provenance, and Limitations

#### Sharp Finite-Level Conjectures
- **Conjecture A (Non-trivial \(2\)-adic series lift at \(b = 2\)):** For every \(k \ge 3\), the common \(1\)-eigenspace of \(M_{e,f}|_{K_k}\) on \(K_k = \ker(A_{2, 2^k} \to A_{2, 2^{k-1}})\) is \(1\)-dimensional, arising as the mod-\(2\) reduction of a single continuous \(\mathbb{Z}_2\)-valued conserved functional \(\widehat{\Phi} = X Y^2(1 + 4(X+Y) + O(8)) T_0\) on \(\ker(\widehat{A}_{2,2} \to A_{2,4})\), and \(\ker(V_{2, 2^k} \to V_{2, 2^{k-1}})\) splits cleanly into \(\ker \Phi_k\) (attracted to \(0\)) and \(\{\Phi_k = 1\}\) (trapped). *Falsification:* compute the common \(1\)-eigenspace dimension on \(K_7\) (\(m = 128\), \(N_7 = 35\)) over \(\mathbb{F}_2\), or detect intermediate-probability states or additional traps inside \(\ker(V_{2,32} \to V_{2,16})\).
- **Conjecture B (Universal \(b \equiv 2 \pmod 4\) trapping at \(m = 8\)):** Every framed \((b, 8)\) gasket with \(b \equiv 2 \pmod 4\) has rational bubble share \(\mu(b, 8) < 1\) governed by the \(\mathbb{F}_2\)-cocycle of \(\Phi = X Y^2 T_0 \pmod 2\) on \(V_{b, 4} \times \mathbb{F}_2\). *Falsification:* complete the exhaustive \(32{,}768\)-state SCC check on \(K_3(6, 8)\) and the exact rational solve on \(V_{6, 4} \times \mathbb{F}_2\) to test whether \(\mu(6, 8) \approx 0.5163\) is exact and whether any secondary trap exists inside \(\ker \Phi\).
- **Conjecture C (Absence of linear traps for odd primes and \(4 \mid b\)):** Whenever \(p \ge 3\) is odd or \(4 \mid b\), \(K_k\) carries no nonzero common \(1\)-eigenvector for \(k \ge 1\). Testing whether \(\mu(4, 32) < 1\) or \(\mu(3, 81) < 1\) via finite-state reachability/SCC analysis directly tests whether trapping can occur without a common \(1\)-eigenvector (e.g., via higher-dimensional forward-invariant subspaces).

#### Provenance and Structural Limitations
Locality of \(M_{e,f}\), the pole-free Mahler–Cartier equivalence, the surjection \(A_{b, p^k} \twoheadrightarrow V_{b, p^k}\), finiteness and rationality whenever \(\mathrm{rad}(m) \mid b\), multigraph GD-IFS dimension \(\log_b(\rho(A_{\mathrm{trans}}))\), the \(b \equiv 2 \pmod 4\) self-coupling rule, and \(M_{e,f}\)-invariance and cocycle factorization of \(\Phi\) are algebraically proved. The table invariants, the exact rational value \(\mu(2, 8) = 17/40\), the absence of secondary traps in \(K_3(2, 8)\), \(\ker(V_{2,16} \to V_{2,8})\), and \(\ker(V_{3,27} \to V_{3,9})\), the \((3, 9)\) spectral-radius increase, and the \(K_3\)–\(K_6\) \(2\)-adic series lift are verified by finite-state computation. Two fundamental limitations remain: (1) ambient state-space growth is quadratic-exponential in \(k\) (\(|V_{2, 2^k}| = 2^{17}, 2^{29}, 2^{46}, 2^{65}, 2^{84}\) for \(k = 2, \dots, 6\)), preventing direct state enumeration or exact rational solving of \(\mu(2, 2^k)\) for \(k \ge 5\) without an analytical classification of kernel invariants; and (2) no convergence rate or finite-level obstruction yet determines whether the profinite limit \(\lim_{k \to \infty} \mu(2, 2^k)\) is \(0\) or strictly positive.

## Evidence and Assessment

## 1. Key Strengths

The proposal introduces a mathematically rigorous, unifying algebraic and dynamical framework—the **$p$-adic jet trichotomy and dual observability framework**—that addresses the core objectives of the research goal with genuine structural novelty and high fidelity to the baseline $(b, m)$ ray-crossing operator.

* **Exact Jet-Space Linearization and Dual Observability Trichotomy:**
  * The CRT factorization of the $\mathbb{Z}$-linear $(b, m)$ dynamics to prime powers $m = p^k$, the binomial expansion of $(R', P')$ in $\binom{e}{s_x}\binom{f}{s_y}$, the 1D iterated strict prefix-sum subdivision identity with leading coefficient $c_j(b, j, s, f_0) = b^{j-1}\binom{b}{s+1}$, the coordinate- and level-independent locality of the $b^2$ linear endomorphisms $M_{e,f}$ on $\mathcal{J}_m$, and boundary invariance at $p = 0$ and $q = 0$ (including framed root initialization) are all independently verified from first principles and match direct geometric ray-crossing simulations.
  * Formulating local blankness via $(P_{0,0}, T_0)$, defining the observability submodule $\mathcal{O}_{b,m} \subseteq \mathcal{F}_m$, and invoking self-injectivity of $\mathbb{Z}/m\mathbb{Z}$ to establish the canonical isomorphism $V_{b,m} = \mathrm{Hom}_{\mathbb{Z}/m\mathbb{Z}}(\mathcal{O}_{b,m}, \mathbb{Z}/m\mathbb{Z}) \cong \mathcal{J}_m / \mathcal{O}_{b,m}^\perp$ (even when $\mathcal{O}_{b,m}$ is infinitely generated) is sound. This single mechanism cleanly unifies the coprime $L \mid (b-1)$ invertible $2$D regime, the $L \nmid b(b-1)$ infinite-dimensional persistence regime, and the $p \mid b$ contracting prime-power regime.

* **Explicit Triangular-Valuation Quotient $A_{b, p^k}$ and Canonical Surjection $A_{b, p^k} \twoheadrightarrow V_{b, p^k}$:**
  * The closed-form precision profile $w_P(a, c), w_R(a, c)$ defining $A_{b, p^k}$, its closure and minimality as a coordinate-aligned quotient, the canonical $M_{e,f}$-equivariant surjection $A_{b, p^k} \twoheadrightarrow V_{b, p^k}$ with bubble subgroup kernel $\mathcal{B}_{b, p^k}$, Smith normal form term-by-term domination, asymptotic growth bounds ($N_k \sim \frac{\pi k}{r}$ and $\log_p |A_{b, p^k}| \sim \frac{\pi k^2}{2r}$), and uniform elementary abelian projection kernels $K_k = \ker(A_{b, p^k} \to A_{b, p^{k-1}}) \cong \mathbb{F}_p^{N_k}$ are all mathematically valid and independently verified.
  * Exact finite-state sizes are independently confirmed across $(2, 2^k)$ ($|V_{2, 2^k}| = 2^{17}, 2^{29}, 2^{46}, 2^{65}, 2^{84}$ for $k = 2, \dots, 6$), $(3, 3^k)$ ($k \le 4$), $(4, 2^k)$ ($k \le 5$), $(5, 5)$, and $(6, 4)$, including $|\mathcal{B}_{2,4}| = 4$, $|\mathcal{B}_{2,8}| = 32$, and $|\mathcal{B}_{3,3}| = 9$.

* **Cross-Disciplinary Bridges (Automaticity, Rationality, GD-IFS Dimension, and Matrix Mahler Equation):**
  * Whenever $\mathrm{rad}(m) \mid b$, finiteness of $A_{b,m} \twoheadrightarrow V_{b,m}$ rigorously establishes 2D $[b,b]$-automaticity of $(P, R) \pmod m$ from the framed root (via $A_{b,m}$), exact rationality of bubble shares $\mu(b, m)$, and a directed-multigraph GD-IFS satisfying the open set condition (yielding $\dim_H = \log_b(\rho)$ on the reachable transient subgraph when $\log_b(\rho) > 1$).
  * The exact $2 \times 2$ matrix Mahler functional equation $F_{n+1}(x, y) = A(x, y) F_n(x^b, y^b)$ in $\mathbb{Z}[[x, y]]^2$ and the pole-free Cartier-operator derivation of $c_j(b, j, s, f_0) = b^{j-1}\binom{b}{s+1}$ are independently verified symbolically. The profinite inverse limit $\widehat{A}_{b,p} \twoheadrightarrow \widehat{V}_{b,p}$ and the proof that finite-level $\mathbb{Z}_p$-bubbles have measure $0$ while profinite-convergent points have measure $\lim_{k \to \infty} \mu(p, p^k)$ are sound.
  * Independently verified table invariants include $(2, 2)$ ($\mu = 1$, $\rho \approx 3.84937692$, $\dim_H \approx 1.94462494$, matching OEIS A328078's denominator polynomial), $(2, 4)$ ($\mu = 1$, identical $\rho$ and $\dim_H$), $(3, 3)$ ($\mu = 1$, $\rho \approx 8.34003745$, $\dim_H \approx 1.93067903$), $(5, 5)$ ($\mu = 1$, $\rho \approx 24.36950163$, $\dim_H \approx 1.98412899$), and $(6, 4)$ ($\mu = 1$, $54{,}016$ reachable states in $A_{6,4}$ with $3$ bubbles). *(Note: the $(2, 8)$ reachable state counts $743{,}748 / 739{,}032$, the $(3, 27)$ $531{,}441$-state kernel SCC check, and the $(2, 16)$ $2^{17}$-state kernel SCC check were not independently re-executed in this review.)*

* **Exact $\mathbb{F}_2$-Cocycle Proof of $\mu(2, 8) = 17/40$ and the Brief's Mod-$2$ Rule:**
  * Every step of the $(2, 8)$ analysis is independently verified: the structure $\mathcal{O}_{2,8} \cong (\mathbb{Z}/8\mathbb{Z})^6 \oplus (\mathbb{Z}/4\mathbb{Z})^5 \oplus (\mathbb{Z}/2\mathbb{Z})$, the $4{,}096$-state kernel $K = \ker(V_{2,8} \to V_{2,4})$, the uniqueness of the $M_{e,f}$-invariant functional $\Phi$ (and $\Phi'$) on $K$, the exhaustive two-SCC decomposition of $K$ (sizes $1$ and $151$), the global factorization of $\delta_{e,f}$ through $V_{2,4}$, the exact rational solution $\mu(2, 8) = 17/40$ (with $13$ distinct rational values of $z(s)$ and $1{,}694$ partition-refinement lumping classes), and the proof of the brief's empirical mod-$2$ rule for $X^2 Y^2 P$ via the forward-invariant $64$-state subgroup $S = 2 V_{2,4}$ ($42$ reachable states).

* **Even-$b$ Valuation Drop and $b \equiv 2 \pmod 4$ Selection Rule:**
  * The valuation drop $v_2(\binom{b}{2}) = v_2(b) - 1 < v_2(b)$ (versus $v_p(\binom{b}{2}) = v_p(b)$ for odd $p \mid b$) and the resulting $b \equiv 2 \pmod 4$ self-coupling selection rule ($B^2 \binom{b}{2}^2 \not\equiv 0 \pmod p \iff p = 2, r = 1$) are independently verified.
  * All eight claimed $\mathbb{F}_p$ common $1$-eigenspace dimensions on $K_k$ (zero for $(3,27), (3,81), (5,25), (5,125), (4,32), (6,27)$; $1$-dimensional for $(2,8)$ and $(6,8)$), as well as the $1$-dimensional $\mathbb{F}_2$ common $1$-eigenspaces on $K_3$–$K_6$ (and further through $K_9$) at $b = 2$, are independently confirmed. Follow-up verification also confirms that $K_3(6,8)$ splits cleanly into two closed SCCs (sizes $1$ and $768$) and that its cocycle increments factor through $V_{6,4}$.

---

## 2. Prioritized Issues

### [CRITICAL]
No critical flaws found. Although two headline findings in Sections 3–4 are refuted by independent computation (listed first under `[MAJOR]` below), the core $p$-adic jet trichotomy, dual observability framework, finite quotient $A_{b, p^k} \twoheadrightarrow V_{b, p^k}$, automaticity/rationality/GD-IFS consequences, exact $17/40$ cocycle proof, and $b \equiv 2 \pmod 4$ selection rule remain mathematically sound and viable.

---

### [MAJOR]

1. **Refuted $(3, 9)$ Spectral-Invariance Failure (Numerical Artifact of Unconverged Power Iteration):**
   * Section 3 (table and item 2) and Section 4 claim that $\rho(A_{\mathrm{trans}}(3, 9)) \approx 8.3919146645 > \rho(A_{\mathrm{trans}}(3, 3)) \approx 8.34003745$ ($\dim_H \approx 1.93632342$ vs. $1.93067903$), concluding that spectral invariance fails at $p = 3$ because $\ker(V_{3,9} \to V_{3,3}) \setminus \{0\}$ carries strictly larger topological entropy.
   * Independent Tarjan SCC decomposition and exact sparse eigenvalue computation on $V_{3,9} \setminus \{0\}$, on $A_{3,9} \setminus \{7\text{ bubbles}\}$, and exhaustively on all $3^{10} = 59{,}049$ states of $\ker(V_{3,9} \to V_{3,3}) \setminus \{0\}$ refute this claim: the exact dominant spectral radius of both the fiber SCC and the kernel SCC is **$8.340037450574\dots$** ($\dim_H = 1.930679029095\dots$), identical to $(3, 3)$.
   * Because the fiber SCC (size $42{,}216$ in $A_{3,9}$) transitions into the kernel SCC (size $108$) with the *same* spectral radius $\rho$, the reducible adjacency matrix has a size-$2$ Jordan block at $\rho$, causing raw power iteration to converge slowly from above as $\rho(1 + 1/n)$. Re-running raw power iteration on $A_{3,9} \setminus \{7\text{ bubbles}\}$ from the all-ones vector reproduces the proposal's `8.3919146645` to all $10$ significant digits at iteration $150$, proving the claimed spectral jump is a numerical artifact.

2. **Refuted Conserved $2$-Adic Series Lift $\widehat{\Phi} = X Y^2(1 + 4(X + Y) + O(8)) T_0$ (Falsification of Conjecture A's Lifting Claim):**
   * Section 3 (item 4), Conjecture A, and Section 4 assert that the $1$-dimensional $\mathbb{F}_2$ common $1$-eigenspaces on $K_3$–$K_6$ arise as the mod-$2$ reduction of a continuous $\mathbb{Z}_2$-valued conserved functional $\widehat{\Phi} = X Y^2(1 + 4(X + Y) + O(8)) T_0$ on $\ker(\widehat{A}_{2,2} \to A_{2,4})$, and Section 4 lists this "$K_3$–$K_6$ $2$-adic series lift" as verified by finite-state computation.
   * While the slicewise $\mathbb{F}_2$ common $1$-eigenspaces on $K_3$–$K_6$ (and $K_7$–$K_9$) are indeed $1$-dimensional and match the proposal's bit-plane expressions on each $2$-torsion slice $K_k$, direct computation of $M_{e,f}^T(\Phi) - \Phi$ refutes invariance of the lifted series already modulo $4$ and modulo $8$: $X Y^2 T_0 \pmod 4$ fails $M_{e,f}$-invariance on $\ker(A_{2,16} \to A_{2,4})$ for all four $(e, f)$, and $X Y^2(1 + 4(X+Y)) T_0 \pmod 8$ fails on $\ker(A_{2,32} \to A_{2,4})$ for all four $(e, f)$.
   * Exact $\mathbb{F}_2$ rank tests for a general lift $a_0 + 2 a_1 \pmod 4$ prove that **no** $M_{e,f}$-invariant $\mathbb{Z}/4\mathbb{Z}$-valued linear functional lifting $X Y^2 T_0 \pmod 2$ exists on $\ker(A_{2, 2^k} \to A_{2, 4})$ for $k = 4, 5, 6$. In the exact integer expansion of $P'_{2,2}$, the coefficient of $P_{2,2}$ is $25 \equiv +1 \pmod 8$ at $(0,0)$ and $41 \equiv +1 \pmod 8$ at $(1,1)$, but $31 \equiv -1 \pmod 8$ at $(0,1)$ and $(1,0)$; this sign discrepancy is invisible modulo $2$ on each $K_k$ but breaks invariance modulo $4$.

3. **Formal Errors in the Section 2 Mahler–Cartier Operator Equivalence Statement:**
   * Section 2 (item 1) states that $\Lambda_{e_0, f_0}$ "preserves the free $\mathbb{Z}$-module $\mathbb{Z}[\frac{x}{1-x}, \frac{y}{1-y}] \cdot F_n(x, y) \subseteq \mathbb{Z}[[x,y]]^2$, and its matrix in the jet basis is literally $M_{e_0, f_0}^T$." While the transpose matrix identification is correct, the module statement contains three substantiated formal errors:
     1. *Finite-$n$ non-invariance:* $\Lambda_{e_0, f_0}$ maps level-$(n+1)$ series to level-$n$ series rather than preserving a fixed level-$n$ module (at $b = 2, n = 0$ with $F_0 = (1,1)^T$, $\Lambda_{1,0}(F_0) = (0,0)^T$, disagreeing with $M_{1,0}^T$); invariance requires the limit $F_\infty(x,y) = \lim_{n \to \infty} F_n(x,y)$, which is invoked later without definition or convergence proof.
     2. *Vector vs. scalar module mismatch:* Even for $F_\infty(x,y)$, scalar multiples $\mathbb{Z}[\frac{x}{1-x}, \frac{y}{1-y}] \cdot F_\infty(x,y) \subseteq \mathbb{Z}[[x,y]]^2$ are not closed under $\Lambda_{e_0, f_0}$ because $A(x,y)$ couples the $P$ and $R$ components (at $b = 2$, $\Lambda_{1,0}(F_1)(0,0) = (1,2)^T$, not a scalar multiple of $F_0(0,0) = (1,1)^T$).
     3. *Unproved freeness:* Calling the module *free* on the jet basis fails for $F_0 = (1,1)^T$ (where $P_0 = R_0$) and, for $F_\infty$, assumes without proof that $P_\infty(x,y)$ and $R_\infty(x,y)$ satisfy no nontrivial linear relation over $\mathbb{Z}[\frac{x}{1-x}, \frac{y}{1-y}]$.

4. **Computational Intractability and Exact-Solver Bottlenecks in Proposed Verification Tests:**
   * *Global reachability in Conjecture C's test:* Conjecture C proposes testing whether $\mu(4, 32) < 1$ or $\mu(3, 81) < 1$ via finite-state reachability/SCC analysis. While inductive kernel SCC checks ($|\ker(V_{4,32} \to V_{4,16})| = 2^{11}$, $|\ker(V_{3,81} \to V_{3,27})| = 3^{14} = 4{,}782{,}969$) are feasible, global reachability from the framed root in $V_{4,32}$ ($2^{40} \approx 1.1 \times 10^{12}$ states) or $V_{3,81}$ ($3^{40} \approx 1.2 \times 10^{19}$ states) is intractable; if a nontrivial closed SCC were found in the kernel, finite-state reachability could not determine whether it is reachable from the root.
   * *Exact rational linear-algebra bottleneck in Conjecture B's $(6, 8)$ test and at $(2, 16)$:* Exact rational solving of the signed cocycle system on $V_{6,4} \times \mathbb{F}_2$ ($30{,}720$ reachable states in $V_{6,4}$ with up to $36$ transitions/state, $\sim 1.1 \times 10^6$ nonzeros) or on $V_{2,8}$ for $\mu(2,16)$ ($739{,}032$ reachable states, $\sim 3 \times 10^6$ nonzeros) suffers severe fill-in and coefficient swell under direct rational elimination and depends on unknown denominator bit-lengths even under specialized multi-modular sparse solvers.

---

### [MINOR]

1. **Incomplete Proof and Epistemic Overstatement in Proposition 1:**
   * Section 4 lists the surjection $A_{b, p^k} \twoheadrightarrow V_{b, p^k}$ as "algebraically proved," and Proposition item 1 asserts closure and minimality of $A_{b, p^k}$ for all $k \ge 1$. However, the text only analyzes the leading $s = 0$ jet-increment terms ($c_j = b^j$), omitting the general-$k$ proof for non-leading coefficients ($u < a, v < c$), the $P_{a,c} \to R_{a,c}$ transition, and minimality, and instead citing computational verification up to $k = 16$. (Independent verification confirms the proposition itself is true for all $k \ge 1$.)

2. **False Sufficiency Statement for $L \nmid b(b-1)$ Boundary Relaxations:**
   * Section 1 asserts that relaxing the initial picture so that $h(p, 0) \equiv 0 \pmod L$ (when $L \nmid b(b-1)$) "produces a bubble modulo $L$." This condition is necessary, not sufficient, because $\mathcal{O}_{b,L}$ also contains $Y^j T_0$, requiring $T_0(p, 0) \equiv 0 \pmod L$. For $b = 2, L = 3$ with a single level-$0$ cell $(h, v) = (0, 1) \pmod 3$, $h(0, 0) \equiv 0 \pmod 3$ holds yet $T_0(p, 0) \equiv 1 \not\equiv 0 \pmod 3$ at every level, producing $0$ mod-$3$ bubbles (whereas the proposal's concrete $(2, 15, 3)$ example sets both $h$ and $v$ to $3$).

3. **Omitted Reachability Restriction in the GD-IFS Dimension Formula and Bubble-Share Dichotomy:**
   * Section 1 (item 3) states $\dim_H = \log_b(\rho(A_{\mathrm{trans}}))$ on the ambient transient subgraph $V_{b,m} \setminus \{0\}$, and the Overview flowchart states that a nontrivial closed SCC in $V_{b, p^k}$ yields a rational bubble share $< 1$. In a reducible graph, both statements hold only when restricted to the subgraph **reachable from the initial (framed root) state**; unreachable SCCs in the ambient quotient $V_{b,m}$ can inflate $\rho$ or exist without making $\mu(b, p^k) < 1$.

4. **Localized Logical Gap in the One-Line "No Sinks" Proof:**
   * In Section 1 (item 3), the justification that $M_{e,f}(u) = 0$ for all $e, f$ implies $u \in \mathcal{O}_{b,m}^\perp$ only establishes annihilation of *nonempty* pullbacks $M_w^T(P_{0,0}), M_w^T(T_0)$ ($|w| \ge 1$). While the conclusion holds, it requires the omitted algebraic step that $P_{0,0}$ and $T_0$ lie in $\sum_{e,f} M_{e,f}^T(\mathcal{O}_{b,m})$ via finite differences of $M_{e,f}^T(P_{0,0})$.

5. **Quotient Imprecision ($V_{b,m}$ vs. $A_{b,m}$) and Unstated Padding Invariance for 2D $[b,b]$-Automaticity:**
   * While $A_{b,m}$ generates $(P, R) \pmod m$, the minimized quotient $V_{b,m}$ does not in general determine $R \pmod m$: at $(3, 3)$, $R_{0,0} \notin \mathcal{O}_{3,3}$ (since $e_R + e_{XP} \in \mathcal{B}_{3,3}$ has $R_{0,0} = 1 \ne 0$), so $V_{b,m}$ outputs $(P, T_0) \pmod m$ rather than $(P, R) \pmod m$. Additionally, placing the framed arrays in the Salon / Allouche–Shallit class of 2D $[b,b]$-automatic sequences relies implicitly on leading-$(0,0)$-padding invariance $M_{0,0}(\text{root}) = \text{root}$, which is not stated.

6. **Prime-Mismatch in the $\mathrm{Ext}^1_R$ Duality Obstruction over $R = \mathbb{Z}_p$:**
   * Section 2 states that $\mathrm{Ext}^1_R(\mathcal{F}_R / \mathcal{O}_{b,R}, R)$ is nonzero over $R = \mathbb{Z}$ or $\mathbb{Z}_p$ at $b = 2$ because $\mathcal{F}_R / \mathcal{O}_{2,R}$ carries $2$-torsion. For any odd prime $p \neq 2$, $2$ is a unit in $\mathbb{Z}_p$, so $\mathcal{F}_{\mathbb{Z}_p}/\mathcal{O}_{2,\mathbb{Z}_p}$ has no $2$-torsion; the $b = 2$ obstruction applies specifically to $R = \mathbb{Z}$ and $R = \mathbb{Z}_2$, not arbitrary $\mathbb{Z}_p$.

7. **Fourth-Decimal-Place Error in the $(6, 8)$ Bubble-Share Prediction:**
   * Section 3 reports $z(\text{root}) \approx 0.0327$ and $\mu(6, 8) \approx 0.5163$ based on a Jacobi residual of $2.12 \times 10^{-4}$ without bounding $\|(I - P)^{-1}\|_\infty$. Converging the exact $V_{6,4}$ signed cocycle system to residual $9.53 \times 10^{-14}$ gives $z(\text{root}) = 0.032890723425\dots$ and $\mu(6, 8) = 0.516445361712\dots$, showing that the reported fourth decimal digits are biased downward by $\approx 1.9 \times 10^{-4}$ and $\approx 1.5 \times 10^{-4}$.

8. **Literature Misattributions, OEIS Root Terminology Error, and Unproved Transcendence Claim:**
   * *GD-IFS citations:* Troscheit (2015) (random GD-IFS) and Ghenciu, Munday, and Roy (2015) (Hausdorff dimension spectra of nearest-integer continued fractions) are misattributed as references for the deterministic directed-multigraph extension of Mauldin and Williams (1988), which Mauldin–Williams (1988) and Mauldin–Urbański (2003) already cover.
   * *Rowland–Yassawi (2017) scope and transcendence:* Describing Rowland and Yassawi (2017) as restricted to algebraic power series / diagonals of rational functions is overly narrow (it constructs profinite $p$-automata generally, including non-algebraic cocycle sequences in Section 4.4). Additionally, the parenthetical claim that $F_\infty(x, y)$ is "not algebraic over $\mathbb{Z}_p$" is unproved and imprecisely phrased (meaning over $\mathbb{Q}_p(x, y)$ or $\mathrm{Frac}(\mathbb{Z}_p[x, y])$).
   * *OEIS A328078 root terminology:* Section 3 states that $\rho \approx 3.8493769207$ matches the square of the "dominant root" of $D(x) = 1 - x - 2x^2 + 2x^3 - 4x^4 + 4x^6 - 4x^7$; in fact, the largest-modulus root of $D(x)$ has modulus $\approx 1.1354$ (square $\approx 1.2891$), whereas $1.9619829053$ (square $\approx 3.8494$) is the *reciprocal of the smallest-modulus root* of $D(x)$ (the dominant root of its reciprocal polynomial).

9. **Localized Notational, Scope, and Hypothesis Imprecisions in Sections 3–4:**
   * *Cocycle scaling and mod-$2$ rule precision:* Writing $z(s) = \mathbb{E}[(-1)^{\Phi_\tau} \mid s]$ while defining $\Phi \pmod 8 \in \{0, 4\}$ implicitly rescales $\Phi_\tau/4 \in \mathbb{F}_2$; calling $S \subseteq V_{2,4}$ a $64$-state subset "only $1$ state of which lies in $K$" is type-imprecise since $K \subseteq V_{2,8}$ (only $0 \in S$ lies in $\pi(K)$); and the proof of the brief's mod-$2$ rule leaves implicit that "order at most 2" means per-axis order $\max(a, c) \le 2$ and that collapsing $\Phi$ to $4 X^2 Y^2 P \pmod 8$ also uses evenness of $X Y^2 R$ (a coordinate of $V_{2,8}$, not $V_{2,4}$).
   * *Miscellaneous scope/conjecture slips:* Listing $(5, 25)$ under tests on "$K_{2r+1}$ (and higher $K_k$)" is inaccurate since $K_2(5, 25)$ is $K_{2r}$; inferring approximate halving $\mu(2, 16) \approx \frac{1}{2}(17/40)$ solely from a two-SCC split of $\ker(V_{2,16} \to V_{2,8})$ implicitly assumes near-uniformity of the entry distribution of $\Phi_4$; Conjecture B implicitly assumes $\mu(b, 4) = 1$ for all $b \equiv 2 \pmod 4$; and Conjecture C's proposed test ($\mu(4, 32) < 1$ or $\mu(3, 81) < 1$) tests whether trapping occurs *without* a common $1$-eigenvector rather than falsifying Conjecture C's statement about the absence of common $1$-eigenvectors on $K_k$.

## How this idea was made

**Derived from:**

- Observability Submodules and Cocycle Reduction Explain the 17/40 Bubble Share (`prudent-delta-giraffe`): `cosci/run-1/abandoned/observability-submodules-and-cocycle-reduction-explain-the-1-5f8d1bfc.md`
- Use a p-adic jet trichotomy to explain the 17/40 bubble share (`nice-marigold-snail`): `cosci/run-1/abandoned/use-a-p-adic-jet-trichotomy-to-explain-the-17-40-bubble-shar-2a5a29e0.md`
- Use Cartier Operators and p-Adic Jet Filtrations to Compute Bubble Shares (`disciplined-watermelon-kestrel`): `cosci/run-1/abandoned/use-cartier-operators-and-p-adic-jet-filtrations-to-compute-180f3b87.md`
- Triangular-Weight Jet Modules and Parity Invariants Govern Conant Gaskets (`thankful-harbor-sailfish`): `cosci/run-1/abandoned/triangular-weight-jet-modules-and-parity-invariants-govern-c-69fefa68.md`

This idea was abandoned.

**Ideas derived from this one:**

- Explain ray-crossing bubble dynamics via p-adic jet trichotomy and dual observability (`prudent-bramble-caribou`): `cosci/run-1/high-potential/explain-ray-crossing-bubble-dynamics-via-p-adic-jet-trichoto-fb8b010d.md`
- Study Nielsen transvections and nilpotent cocycle automaticity in the Conant gasket (`respectful-fiery-roadrunner`): `cosci/run-1/abandoned/study-nielsen-transvections-and-nilpotent-cocycle-automatici-b387935a.md`
- Jet-space locality and dual observability determine finite quotients in the Conant gasket (`kindhearted-flaming-grebe`): `cosci/run-1/high-potential/jet-space-locality-and-dual-observability-determine-finite-q-fba37d06.md`

## References
<!-- citation_style: ieee -->

[159] E. Rowland and R. Yassawi, [**Algebraic power series and their automatic complexity II: modulo prime powers**](https://arxiv.org/abs/2408.00750), *arxiv.org*, 2024.

[175] E. Rowland and R. Yassawi, [**Automatic congruences for diagonals of rational functions**](https://arxiv.org/abs/1310.8635), *arxiv.org*, 2013. 10.5802/jtnb.901

[428] J. Evans, [**The Entropy and Hausdorff Dimension of self-similar sets**](https://arxiv.org/abs/2012.00177), *arxiv.org*, 2020.

[429] V. Chousionis, D. Leykekhman, and M. Urbański, [**The dimension spectrum of graph directed Markov systems**](https://arxiv.org/abs/1802.01125), *arxiv.org*, 2018.

[517] J. Atnip, G. Froyland, C. González-Tokman, and S. Vaienti, [**Thermodynamic Formalism for Random Weighted Covering Systems**](https://arxiv.org/abs/2002.11421), *arxiv.org*, 2020. 10.1007/s00220-021-04156-1

[518] A. Bostan, L. Dumont, and B. Salvy, [**Algebraic Diagonals and Walks: Algorithms, Bounds, Complexity**](https://arxiv.org/abs/1510.04526), *arxiv.org*, 2015.

