# Jet-space locality and dual observability determine finite quotients in the Conant gasket

**Goal:** Abstract & Intersectional Structure of the Conant Gasket
**Status:** HIGH POTENTIAL
**Review score:** 4.0 / 5
**Tournament record:** 7 won, 11 lost, 1 drawn of 19
**Generated on:** December 31, 2026

---

> ### Agent Insights
>
> The proposed analytical framework connects multiple mathematical areas through detailed algebraic methods and polynomial models, providing coherent explanations for prior computational results. The derivation of exact rational values and structural properties shows considerable mathematical rigor. However, important methodological gaps remain regarding the asymptotic behavior of infinite limits and global probabilities. Specifically, conclusions drawn from finite-level obstructions do not automatically generalize to infinite sequences without stronger uniformity bounds, and certain scaling relationships lack complete analytic verification. Addressing these limitations requires bridging finite computational tests with rigorous proofs for broader structures.

## Abstract

The proposed framework lifts the global $(b, m)$ ray-crossing operator onto an infinite prefix-sum jet space acted on by local linear child maps $M_{e,f}$, using Chinese Remainder Theorem factorization and a dual observability submodule $\mathcal{O}_{b,m}$ to construct minimal quotient state spaces $V_{b,m}$. This construction separates coprime no-bubble regimes ($p \nmid b$) from the prime-power contracting regime ($p \mid b$), where $p$-adic valuation bounds yield explicit finite quotients $A_{b, p^k} \twoheadrightarrow V_{b, p^k}$ and establish 2D $[b, b]$-automaticity, exact rationality of bubble shares $\mu(b, m)$, and graph-directed IFS Hausdorff dimensions $\log_b(\rho)$ for non-bubble sets, while a pole-free bivariate Mahler–Cartier intertwining connects the operator to profinite $\mathbb{Z}_p$ dynamics. Exact symbolic and finite-state computations verify spectral invariance with size-2 Jordan blocks at $(3, 9)$, prove $\mu(2, 8) = 17/40$ via an $\mathbb{F}_2$-valued cocycle $\Phi = XY^2 T_0 \pmod 2$ governed by a $b \equiv 2 \pmod 4$ self-coupling selection rule, and identify a slicewise $\mathbb{F}_2$-invariant tower paired with a $(-1)^{e+f}$ mod-4 lifting obstruction, yielding falsifiable conjectures on universal trapping for $b \equiv 2 \pmod 4$, vanishing profinite bubble measure at $b=2$, and measure-1 bubbles for odd primes or $4 \mid b$.

## Attributes

| Attribute | Value |
|---|---|
| Mathematical Framework | Automatic Sequences |
| Evidence Strength | 4 |
| Correctness | 4 |
| Novelty | 4 |
| Feasibility | 3 |

## Core Hypothesis and Innovations

### 1. Exact Jet-Space Locality, Dual Observability, and Finite Quotients

```mermaid
flowchart TD
    A["Global (b, m) ray-crossing operator (CRT split to m = p^k)"] --> B["Lift to prefix-sum jet space J_m with local maps M(e,f)"]
    B --> C{"Divisibility of b and b-1 by prime p"}
    C -->|"p | (b-1)"| D1["Nonlocal X, Y vanish mod p; 2D invertible quotient F_p^2"]
    C -->|"p nmid b(b-1)"| D2["Expansive coupling; infinite observability module O(b,p)"]
    C -->|"p | b (r = v_p(b) >= 1)"| D3["p-adic jet contraction: finite quotients A(b,p^k) ->> V(b,p^k)"]
    D1 --> E1["No mod-p bubbles from framed cell (1,1)"]
    D2 --> E2["No mod-p bubbles for any nonzero mod-p top edge"]
    D3 --> F["2D b-automatic tree automaton; exact rational bubble share"]
    F --> G1["Unique absorbing SCC {0}: measure-1 bubbles; GD-IFS dim_H = log_b(rho)"]
    F --> G2["Nontrivial closed SCC in V(b,p^k): rational bubble share < 1"]
```

#### Local Linear Maps and the Dual Observability Module
Fix integers \(b \ge 2\) and \(m \ge 2\), with \(B = b - 1\). In the baseline planar construction (`co-scientist-brief.md`), a cell \((p, q)\) at level \(n\) carries cumulative top-edge and left-edge sums \((P, R) \in (\mathbb{Z}/m\mathbb{Z})^2\) evolving at child \((bp + e, bq + f)\) (\(0 \le e, f < b\)) via
\[
R'(bp + e, bq + f) = T_e(p, q) = R(p, q) + B(XP)(p, q) + e P(p, q),
\]
\[
P'(bp + e, bq + f) = P(p, q) + B(YT_e)(p, q) + f T_e(p, q),
\]
where \(X\) and \(Y\) are strict horizontal and vertical prefix sums. Because the recurrence is \(\mathbb{Z}\)-linear, the Chinese Remainder Theorem (CRT) splits the \((b, m)\) dynamics into an independent direct product over prime-power factors \(p^k \parallel m\), and a cell is a bubble modulo \(m\) if and only if it is simultaneously a bubble modulo every \(p^k \parallel m\).

Expanding \((R', P')\) in the binomial basis \(\binom{e}{s_x}\binom{f}{s_y}\) (\(s_x, s_y \in \{0, 1\}\)) gives
\[
R' = \binom{e}{0}\binom{f}{0}(R + B XP) + \binom{e}{1}\binom{f}{0} P,
\]
\[
P' = \binom{e}{0}\binom{f}{0}(P + B YR + B^2 XYP) + \binom{e}{1}\binom{f}{0}(B YP) + \binom{e}{0}\binom{f}{1}(R + B XP) + \binom{e}{1}\binom{f}{1} P.
\]
From the subdivision lemma in `co-scientist-brief.md`, for any sequence \(F\) at level \(n\) and \(G(bk + f) = \binom{f}{s} F(k)\) (\(s \in \{0, 1\}\)), iterated strict prefix sums satisfy \((Y^j G)(bq + f_0) = \sum_{i=0}^j c_i(b, j, s, f_0)(Y^i F)(q)\) for \(j \ge 1\) (with \(c_0(b, 0, s, f_0) = \binom{f_0}{s}\)), where the leading coefficient is \(c_j(b, j, s, f_0) = b^{j-1}\binom{b}{s+1}\) (proved directly without poles in Section 2). Because \(X'\) and \(Y'\) act independently on the two axes and commute, every child jet \((X'^a Y'^c P')(bp + e_0, bq + f_0)\) and \((X'^a Y'^c R')(bp + e_0, bq + f_0)\) is a finite \(\mathbb{Z}\)-linear combination of parent jets \((X^u Y^v P)(p, q)\) and \((X^u Y^v R)(p, q)\) with \(u \le a + 1\), \(v \le c + 1\). Both the recurrence and the jet lift hold unchanged along the top and left boundaries (\(p = 0\) or \(q = 0\)), where strict prefix sums over empty sets vanish.

Let \(\mathcal{J}_m = (\mathbb{Z}/m\mathbb{Z})^{\mathbb{N}^2 \times \{P, R\}}\) be the infinite-product jet space, and let \(\mathcal{F}_m = \bigoplus_{\mathbb{N}^2 \times \{P, R\}} \mathbb{Z}/m\mathbb{Z}\) be its finitely supported dual, the free \(\mathbb{Z}/m\mathbb{Z}\)-module on formal coordinate functionals \(P_{a,c} = X^a Y^c P\) and \(R_{a,c} = X^a Y^c R\). The child updates define \(b^2\) coordinate- and level-independent linear maps \(M_{e,f}: \mathcal{J}_m \to \mathcal{J}_m\) with dual pullbacks \(M_{e,f}^T: \mathcal{F}_m \to \mathcal{F}_m\).

Since \(T_e = T_0 + eP\), a cell is locally blank if and only if \(P_{0,0} = 0\) and \(T_0 = R_{0,0} + B P_{1,0} = 0\). Define the **observability submodule** \(\mathcal{O}_{b,m} \subseteq \mathcal{F}_m\) as the smallest \(M_{e,f}^T\)-invariant \(\mathbb{Z}/m\mathbb{Z}\)-submodule containing \(P_{0,0}\) and \(T_0\). Because \(\mathbb{Z}/m\mathbb{Z}\) is self-injective (quasi-Frobenius), \(\mathrm{Hom}_{\mathbb{Z}/m\mathbb{Z}}(-, \mathbb{Z}/m\mathbb{Z})\) is exact, giving a canonical isomorphism even when \(\mathcal{O}_{b,m}\) is infinitely generated:
\[
V_{b,m} \;=\; \mathrm{Hom}_{\mathbb{Z}/m\mathbb{Z}}(\mathcal{O}_{b,m}, \mathbb{Z}/m\mathbb{Z}) \;\cong\; \mathcal{J}_m / \mathcal{O}_{b,m}^\perp.
\]
Each \(M_{e,f}\) descends to \(V_{b,m}\), and a cell is a bubble modulo \(m\) if and only if its projected state in \(V_{b,m}\) is \(0\). The framed unit square initializes level \(0\) with \(P_{0,0} = R_{0,0} = 1\) and all higher jets \(0\).

#### Coprime Regimes and Boundary Relaxations
When a prime \(L \mid m\) satisfies \(L \nmid b\):
- **Case \(L \mid (b - 1)\):** Since \(B \equiv 0 \pmod L\), \(\mathcal{O}_{b, L} = \mathrm{span}_{\mathbb{F}_L}(P_{0,0}, R_{0,0})\) is \(2\)-dimensional and the induced maps on \(V_{b, L} \cong \mathbb{F}_L^2\) are invertible, so \((1, 1)\) never reaches \((0, 0)\).
- **Case \(L \nmid b(b - 1)\):** Since \(B b^j \in \mathbb{F}_L^\times\) for all \(j \ge 0\), \(\mathcal{O}_{b, L}\) is infinite-dimensional and contains all \(Y^j P_{0,0}\) and \(Y^j T_0\), forcing \(P(p, k) \equiv 0 \pmod L\) and \(T_0(p, k) \equiv 0 \pmod L\) for all \(k \le q\) at any mod-\(L\) bubble \((p, q)\).

*Boundary relaxations:* In the \(L \nmid b(b - 1)\) regime, \(h(p, 0) \equiv 0 \pmod L\) is a **necessary** condition for a mod-\(L\) bubble in column \(p\), not a sufficient one, because \(T_0(p, 0) \equiv 0 \pmod L\) is also required. For instance, at \(b = 2, L = 3\) with a single level-\(0\) cell \((h, v) = (0, 1) \pmod 3\), \(h(0, 0) \equiv 0 \pmod 3\) holds yet \(T_0(p, 0) \equiv 1 \not\equiv 0 \pmod 3\) at every level, producing no mod-\(3\) bubbles. Moreover, a mod-\(L\) bubble (such as \((h, v) \equiv (0, 0) \pmod L\)) is a bubble modulo \(m\) only when \(m = L\) or when the cell is simultaneously a bubble modulo every prime-power factor of \(m\).

#### The Triangular-Valuation Quotient \(A_{b, p^k}\) and Canonical Surjection \(A_{b, p^k} \twoheadrightarrow V_{b, p^k}\)
Now specialize to \(m = p^k\) with \(p \mid b\) and \(r = v_p(b) \ge 1\). Define the triangular-valuation weights \(v_P(a, c) = r\bigl(\binom{a}{2} + \binom{c}{2}\bigr)\) and \(v_R(a, c) = r\bigl(\binom{a+1}{2} + \binom{c}{2}\bigr) = v_P(a + 1, c)\), the precision profile
\[
w_P(a, c) = \max\bigl(0,\; k - v_P(a, c)\bigr), \qquad w_R(a, c) = \max\bigl(0,\; k - v_R(a, c)\bigr),
\]
and the finite coordinate-aligned abelian \(p\)-group
\[
A_{b, p^k} \;=\; \bigoplus_{a, c \ge 0} \left(\mathbb{Z}/p^{w_P(a, c)}\mathbb{Z} \;\oplus\; \mathbb{Z}/p^{w_R(a, c)}\mathbb{Z}\right),
\]
dual to the submodule \(\mathcal{A}^*_{b, p^k} = \bigoplus_{w_P > 0} p^{v_P(a,c)}(\mathbb{Z}/p^k\mathbb{Z}) P_{a,c} \oplus \bigoplus_{w_R > 0} p^{v_R(a,c)}(\mathbb{Z}/p^k\mathbb{Z}) R_{a,c} \subseteq \mathcal{F}_{p^k}\).

**Proposition (Unified Finite Quotients — algebraically proved).** *For every \(b \ge 2\), prime \(p \mid b\) with \(r = v_p(b) \ge 1\), and \(k \ge 1\):*
1. *\(A_{b, p^k}\) is closed under all \(b^2\) maps \(M_{e,f}\) and is the minimal coordinate-aligned quotient of \(\mathcal{J}_{p^k}\) determining \((P, R) \pmod{p^k}\) at all descendants.*
2. *Because \(\mathcal{A}^*_{b, p^k}\) is \(M_{e,f}^T\)-invariant and contains \(P_{0,0}\) and \(T_0\), there is an inclusion \(\mathcal{O}_{b, p^k} \subseteq \mathcal{A}^*_{b, p^k} \subseteq \mathcal{F}_{p^k}\) and a canonical \(M_{e,f}\)-equivariant surjection*
   \[
   \mathcal{J}_{p^k} \;\twoheadrightarrow\; A_{b, p^k} \;\twoheadrightarrow\; V_{b, p^k} \;=\; \mathcal{J}_{p^k} / \mathcal{O}_{b, p^k}^\perp,
   \]
   *whose kernel is the **bubble subgroup** \(\mathcal{B}_{b, p^k} = \mathcal{O}_{b, p^k}^\perp / (\mathcal{A}^*_{b, p^k})^\perp \subseteq A_{b, p^k}\), the maximal \(M_{e,f}\)-invariant subgroup of locally blank states in \(A_{b, p^k}\).*
3. *By submodule monotonicity for finite abelian \(p\)-groups, the Smith normal form invariant factors of \(\mathcal{O}_{b, p^k}\) are dominated term-by-term by the positive values of \(\{p^{w_P(a,c)}, p^{w_R(a,c)}\}\) inside the quarter-disk \(\binom{a}{2} + \binom{c}{2} < k/r\). Consequently, letting \(N_k\) be the number of positive precision entries,*
   \[
   \mathrm{rank}(\mathcal{O}_{b, p^k}) \;\le\; N_k \;\sim\; \frac{\pi k}{r}, \qquad \log_p |V_{b, p^k}| \;\le\; \log_p |A_{b, p^k}| \;\sim\; \frac{\pi k^2}{2r} \qquad (k \to \infty).
   \]
4. *For every \(k \ge 1\), the projection kernel \(K_k = \ker(A_{b, p^k} \to A_{b, p^{k-1}})\) is an elementary abelian \(p\)-group isomorphic to \(\mathbb{F}_p^{N_k}\).*

*Proof sketch of item 1.* Closure of \(A_{b, p^k}\) is equivalent to \(M_{e,f}^T(\mathcal{A}^*_{b, p^k}) \subseteq \mathcal{A}^*_{b, p^k}\), i.e., every transition \(U_{a,c} \to W_{u,v}\) with integer coefficient \(C\) must satisfy \(v_p(C) \ge v_W(u, v) - v_U(a, c)\). Because \(v_P\) and \(v_R\) are non-decreasing in both indices and \(v_R(a, c) = v_P(a + 1, c) = v_P(a, c) + ra\), every transition from \(R_{a,c}\) (to \(R_{u,v}\) with \(u \le a, v \le c\), or to \(P_{u,v}\) with \(u \le a + 1, v \le c\)) satisfies \(v_W(u, v) \le v_R(a, c)\) automatically. For transitions from \(P_{a,c}\): any non-increasing axis contributes \(\le 0\) to the weight difference; an increment \(u = a + 1\) (to \(P\)) or \(u = a\) (to \(R\)) arises solely from terms with \(s_x = 0\), supplying the leading subdivision factor \(c_a(b, a, 0, e_0) = b^a\) of valuation \(ra\); and an increment \(v = c + 1\) (to \(P\) or \(R\)) arises solely from terms with \(s_y = 0\), supplying \(c_c(b, c, 0, f_0) = b^c\) of valuation \(rc\). Thus \(v_p(C) \ge v_W(u, v) - v_U(a, c)\) holds for every leading and non-leading transition. Minimality follows inductively on \(a + c\) by differencing child indices \(e, f \in \{0, 1\}\) to isolate the \(p\)-adic units \(B\) times \(b^a\) and \(b^c\) along the leading transitions from \(P_{0,0}\) to \(P_{a,c}\) and \(R_{a,c}\). \(\square\)

This surjection \(V_{b, p^k} \cong A_{b, p^k}/\mathcal{B}_{b, p^k}\) unites explicit closed-form coordinates and uniform elementary abelian kernels \(K_k \cong \mathbb{F}_p^{N_k}\) with the minimal observable state space \(V_{b, p^k}\) in which \(0\) is the unique bubble state (with, for example, \(|\mathcal{B}_{2, 4}| = 4\), \(|\mathcal{B}_{2, 8}| = 32\), and \(|\mathcal{B}_{3, 3}| = 9\)).

#### Exact Consequences: Automaticity, Rationality, and Multigraph GD-IFS Dimension
Whenever \(\mathrm{rad}(m) \mid b\), finiteness of \(A_{b, m} \twoheadrightarrow V_{b, m}\) yields three direct structural consequences:
1. **2D \([b, b]\)-automaticity:** The finite-state closure defines a deterministic top-down linear tree automaton generating the level-\(n\) arrays \((P, R) \pmod m\) from the framed root, placing them in the class of multidimensional \([b, b]\)-automatic sequences with finite \([b, b]\)-kernels (Salon 1987; Allouche and Shallit 2003).
2. **Exact rationality of bubble shares:** Choosing a uniformly random point in \([0, 1]^2\) induces a finite-state Markov chain on the reachable states of \(V_{b, m}\) with transition probabilities \(1/b^2\). The Lebesgue measure \(\mu(b, m)\) of the union of all bubbles equals the absorption probability into \(\{0\}\), which solves a finite linear system over \(\mathbb{Q}\) and is therefore strictly rational.
3. **Hausdorff dimension of the non-bubble fractal:** When \(\{0\}\) is the unique absorbing strongly connected component (SCC) of \(V_{b, m}\), the non-bubble set is the limit set of a graph-directed iterated function system (GD-IFS) on the reachable transient subgraph \(V_{b, m} \setminus \{0\}\) with contraction ratio \(1/b\) along every directed edge. No sinks exist in \(V_{b, m} \setminus \{0\}\) (if \(M_{e,f}(u) = 0\) for all \(e, f\), then \(u \in \mathcal{O}_{b,m}^\perp\), so \(u = 0\)), and parallel edges in the transient adjacency multigraph \(A_{\mathrm{trans}}\) carry distinct base-\(b\) labels \((e, f)\) corresponding to subsquares with disjoint interiors. By the directed-multigraph extension of Mauldin and Williams (1988) (Mauldin and Urbański 2003), the graph-directed open set condition holds, giving \(\dim_H = \log_b(\rho(A_{\mathrm{trans}}))\) whenever \(\log_b(\rho) > 1\) (grid-line overlaps have dimension \(1\)).

---

### 2. Pole-Free Bivariate Mahler–Cartier Equivalence and Profinite \(\mathbb{Z}_p\) Dynamics

#### Exact Matrix Mahler Equation and Cartier Intertwining in \(\mathbb{Z}[[x, y]]\)
Extending the \((b, m)\) recurrence to the infinite quadrant \(\mathbb{N}^2\) (which agrees with the \(b^n \times b^n\) grid modulo \((x^{b^n}, y^{b^n})\)), let \(F_n(x, y) = (P_n(x, y), R_n(x, y))^T = \sum_{p, q \ge 0} (P_n(p, q), R_n(p, q))^T x^p y^q \in \mathbb{Z}[[x, y]]^2\) with \(F_0(x, y) = (1, 1)^T\). Because \(1 - x\) and \(1 - y\) are units in \(\mathbb{Z}[[x, y]]\), summing over \(0 \le e, f < b\) yields an exact \(2 \times 2\) matrix Mahler functional equation in \(\mathbb{Z}[[x, y]]^2\) with no poles:
\[
F_{n+1}(x, y) = A(x, y) F_n(x^b, y^b), \qquad A(x, y) = [b]_x [b]_y \begin{pmatrix} 1 & \frac{y[b-1]_y}{(1-y)[b]_y} \\ 0 & 1 \end{pmatrix} \begin{pmatrix} 1 & 0 \\ \frac{x[b-1]_x}{(1-x)[b]_x} & 1 \end{pmatrix}, \qquad [k]_x = \frac{1 - x^k}{1 - x}.
\]
Because \(A(0, 0) = I_2\) and \(F_1(0, 0) = F_0(0, 0) = (1, 1)^T\), induction gives \(F_{n+1}(x, y) - F_n(x, y) \in (x, y)^{b^n} \mathbb{Z}[[x, y]]^2\), so \(F_n(x, y)\) converges in the \((x, y)\)-adic topology to the unique formal power series fixed point \(F_\infty(x, y) = (P_\infty(x, y), R_\infty(x, y))^T = A(x, y) F_\infty(x^b, y^b)\) with \(F_\infty(0, 0) = (1, 1)^T\).

Define the bivariate base-\(b\) Cartier (section) operator \(\Lambda_{e_0, f_0}: \mathbb{Z}[[x, y]] \to \mathbb{Z}[[x, y]]\) by \(\Lambda_{e_0, f_0}\bigl(\sum c_{p,q} x^p y^q\bigr) = \sum c_{bp + e_0,\, bq + f_0} x^p y^q\). Since strict prefix sums \(X\) and \(Y\) act as multiplication by \(\frac{x}{1-x}\) and \(\frac{y}{1-y}\), define for each \(n \in \mathbb{N} \cup \{\infty\}\) the \(\mathbb{Z}\)-linear jet-evaluation homomorphism \(\mathrm{ev}_n: \mathcal{F}_{\mathbb{Z}} \to \mathbb{Z}[[x, y]]\) by
\[
\mathrm{ev}_n(P_{a, c}) = \left(\frac{x}{1 - x}\right)^a \left(\frac{y}{1 - y}\right)^c P_n(x, y), \qquad \mathrm{ev}_n(R_{a, c}) = \left(\frac{x}{1 - x}\right)^a \left(\frac{y}{1 - y}\right)^c R_n(x, y).
\]
Using \(\Lambda_{e_0, f_0}(g(x, y) h(x^b, y^b)) = \Lambda_{e_0, f_0}(g(x, y)) h(x, y)\) and the exact identity \(\frac{1}{1 - x} = \frac{[b]_x}{1 - x^b}\) in \(\mathbb{Z}[[x]]\), pulling \((1 - x^b)^{-j}\) out of the 1D Cartier operator \(\Lambda_{f_0}\) gives, for \(Q_s(x) = \sum_{f=0}^{b-1} \binom{f}{s} x^f\) (\(s \in \{0, 1\}\)) and all \(j \ge 0\):
\[
\Lambda_{f_0}\!\left(\left(\frac{x}{1 - x}\right)^j Q_s(x)\right) \;=\; \frac{\Lambda_{f_0}\bigl(x^j [b]_x^j Q_s(x)\bigr)}{(1 - x)^j} \;=\; \sum_{i=0}^{j} c_i(b, j, s, f_0) \left(\frac{x}{1 - x}\right)^i.
\]
This establishes two exact identities directly in \(\mathbb{Z}[[x, y]]\) without crossing any poles at \(x = 1\) or \(y = 1\):
1. **Cartier–jet intertwining:** For every \(n \ge 0\) and every \(0 \le e_0, f_0 < b\),
   \[
   \Lambda_{e_0, f_0} \circ \mathrm{ev}_{n+1} \;=\; \mathrm{ev}_n \circ M_{e_0, f_0}^T, \qquad \Lambda_{e_0, f_0} \circ \mathrm{ev}_\infty \;=\; \mathrm{ev}_\infty \circ M_{e_0, f_0}^T.
   \]
   In particular, \(\Lambda_{e_0, f_0}\) preserves the \(\mathbb{Z}\)-submodule \(\mathrm{im}(\mathrm{ev}_\infty) = \mathbb{Z}\!\left[\frac{x}{1-x}, \frac{y}{1-y}\right] P_\infty + \mathbb{Z}\!\left[\frac{x}{1-x}, \frac{y}{1-y}\right] R_\infty \subseteq \mathbb{Z}[[x, y]]\) (without requiring injectivity of \(\mathrm{ev}_\infty\)), with action lifted by the matrix \(M_{e_0, f_0}^T\) on \(\mathcal{F}_{\mathbb{Z}}\).
2. **Pole-free derivation of \(c_j(b, j, s, f_0)\):** Clearing \((1 - x)^j\) yields the polynomial identity \(\Lambda_{f_0}(x^j [b]_x^j Q_s(x)) = \sum_{i=0}^j c_i(b, j, s, f_0)\, x^i (1 - x)^{j-i} \in \mathbb{Z}[x]\). Evaluating at \(x = 1\) and using \(x^j [b]_x^j Q_s(x) \equiv b^{j-1} Q_s(1) [b]_x \pmod{x^b - 1}\) for \(j \ge 1\) gives \(c_j(b, j, s, f_0) = b^{j-1} Q_s(1) = b^{j-1} \binom{b}{s + 1}\).

*Relation to Denef–Lipshitz and Rowland–Yassawi:* Established Cartier-operator automaticity theorems (Denef and Lipshitz 1987; Rowland and Yassawi 2015, 2024) prove \(p\)-automaticity modulo \(p^k\) for algebraic power series or diagonals of rational functions in a prime base \(p\). [cite: 159, 175, 502] Here, \(F_\infty(x, y)\) is a bivariate \(b\)-Mahler series (not algebraic over \(\mathbb{Z}_p\)), and jet-space truncation operates for arbitrary composite bases \(b\) whenever \(\mathrm{rad}(m) \mid b\). Conversely, when \(L \mid m\) satisfies \(L \nmid b\), \(b\) is a unit modulo \(L\), so \(\Lambda_{e_0, f_0}\) does not contract the \((1 - x)^{-a}(1 - y)^{-c}\) filtration modulo \(L\), explaining why classical automaticity theorems do not yield the coprime no-bubble theorem.

#### General Rings, the \(\mathrm{Ext}^1\) Obstruction, and the Profinite \(\mathbb{Z}_p\)-Limit
Because \(M_{e,f}\) has integer entries, it acts on \(\mathcal{J}_R / \mathcal{O}_{b, R}^\perp\) over any commutative ring \(R\). However, the duality isomorphism \(\mathcal{J}_R / \mathcal{O}_{b, R}^\perp \cong \mathrm{Hom}_R(\mathcal{O}_{b, R}, R)\) requires self-injectivity of \(R\); over \(R = \mathbb{Z}\) or \(\mathbb{Z}_p\), the cokernel of the natural injection is \(\mathrm{Ext}^1_R(\mathcal{F}_R / \mathcal{O}_{b, R}, R)\), which is nonzero at \(b = 2\) because \(\mathcal{F}_R / \mathcal{O}_{2, R}\) carries \(2\)-torsion. The canonical \(p\)-adic dynamical object is therefore the compact profinite \(\mathbb{Z}_p\)-module
\[
\widehat{A}_{b, p} = \varprojlim_k A_{b, p^k} \;\twoheadrightarrow\; \widehat{V}_{b, p} = \varprojlim_k V_{b, p^k},
\]
acted on continuously by \(\widehat{M}_{e,f}\). For the framed unit square, hitting \(0 \in \widehat{V}_{p, p}\) at a finite level would produce a \(\mathbb{Z}\)-bubble and contradict the coprime no-bubble theorem modulo any prime \(L \nmid p\), so finite-level \(\mathbb{Z}_p\)-bubbles have measure \(0\); by contrast, the measure of points converging to \(0\) in the profinite topology is the non-increasing limit \(\lim_{k \to \infty} \mu(p, p^k)\).

---

### 3. Verified Finite-Level Invariants, Exact \(17/40\) Cocycle, and the Mod-\(4\) Lifting Obstruction

#### Verified Finite-State Invariants Across \((b, m)\)
Symbolic computation of \(\mathcal{O}_{b,m}\) (via Howell/Smith normal form), explicit construction of \(A_{b,m}\) and \(V_{b,m}\), breadth-first reachability from the framed root, Tarjan SCC decomposition, and exact sparse spectral-radius / rational absorption solves yield the following verified invariants:

| \((b, m)\) | \(\log_p |A_{b,m}|\) / \(\log_p |V_{b,m}|\) | Reachable in \(A_{b,m}\) / \(V_{b,m}\) | Closed SCCs in \(V_{b,m}\) | Bubble share \(\mu(b, m)\) | Transient \(\rho\) / \(\dim_H\) |
| :--- | :---: | :---: | :--- | :---: | :---: |
| \((2, 2)\) | \(6\) / \(6\) | \(35\) / \(35\) | \((1, \text{bubble})\) | \(1\) (exact) | \(3.84937692\dots\) / \(1.94462494\dots\) |
| \((2, 4)\) | \(19\) / \(17\) | \(3{,}503\) / \(3{,}444\) | \((1, \text{bubble})\) | \(1\) (exact) | \(3.84937692\dots\) / \(1.94462494\dots\) |
| \((2, 8)\) | \(34\) / \(29\) | \(743{,}748\) / \(739{,}032\) | \((1, \text{bubble})\), \((151, \text{trap})\) | \(17/40\) (exact) | Non-bubble measure \(23/40\) |
| \((3, 3)\) | \(6\) / \(4\) | \(113\) / \(65\) | \((1, \text{bubble})\) | \(1\) (exact) | \(8.34003745\dots\) / \(1.93067903\dots\) |
| \((3, 9)\) | \(19\) / \(14\) | \(46{,}943\) / \(25{,}909\) | \((1, \text{bubble})\) | \(1\) (exact) | \(8.34003745\dots\) / \(1.93067903\dots\) |
| \((3, 27)\) | \(34\) / — | — / — | \((1, \text{bubble})\) in \(\ker(\pi_3)\) | \(1\) (exact) | — |
| \((5, 5)\) | \(6\) / \(4\) | — / \(625\) | \((1, \text{bubble})\) | \(1\) (exact) | \(24.36950163\dots\) / \(1.98412899\dots\) |
| \((6, 4)\) | \(19\) / — | \(54{,}016\) / \(30{,}720\) | \(3\) reachable bubbles in \(A_{6,4}\) | \(1\) (exact) | — |

*(Notes: for \((3, 27)\), exhaustive Tarjan SCC analysis over all \(3^{12} = 531{,}441\) states of \(\ker(V_{3,27} \to V_{3,9})\) confirms a unique closed SCC \(\{0\}\), which together with \(\mu(3, 9) = 1\) proves \(\mu(3, 27) = 1\). For \(b = 2\), the full observable group sizes are \(|V_{2, 2^k}| = 2^{17}, 2^{29}, 2^{46}, 2^{65}, 2^{84}\) for \(k = 2, \dots, 6\).)*

Four concrete structural phenomena emerge from these calculations:

1. **Even-\(b\) valuation drop:** For every even base \(b \ge 2\) and \(2 \mid m\), \(v_2(\binom{b}{2}) = v_2(b) - 1 < v_2(b)\), whereas for every odd prime \(p \mid b\), \(v_p(\binom{b}{2}) = v_p(b)\). Thus \(s = 1\) linear child-index terms survive at lower precision whenever \(2 \mid \gcd(b, m)\), expanding \(\mathcal{O}_{2, 2}\) to \(6\) generators versus \(4\) generators (\(P, T_0, YP, YT_0\)) for \(\mathcal{O}_{3, 3}\) and \(\mathcal{O}_{5, 5}\) (where \(\mathcal{B}_{3, 3} = \mathrm{span}_{\mathbb{F}_3}\{e_R + e_{XP}, e_{YR} + e_{XYP}\}\) is \(2\)-dimensional).
2. **Conant's gasket dimension and \(p\)-adic spectral invariance with Jordan blocks:** For Conant's gasket \((2, 2)\), the exact GD-IFS Hausdorff dimension \(\log_2(\rho) \approx 1.9446249429\) has \(\rho \approx 3.8493769207\), matching the square of the reciprocal of the smallest-modulus root of the conjectured OEIS A328078 half-generation generating function denominator factor \(1 - x - 2x^2 + 2x^3 - 4x^4 + 4x^6 - 4x^7\). Passing from \(m = p\) to \(m = p^2\), exact Tarjan SCC decomposition and per-SCC sparse eigenvalue computation show that **spectral invariance holds at both \(p = 2\) and \(p = 3\)**: \(\rho(A_{\mathrm{trans}}(2, 4)) = \rho(A_{\mathrm{trans}}(2, 2))\) and \(\rho(A_{\mathrm{trans}}(3, 9)) = \rho(A_{\mathrm{trans}}(3, 3)) \approx 8.3400374506\). At \((3, 9)\), however, the \(42{,}216\)-state fiber SCC in \(A_{3, 9}\) transitions into the \(108\)-state kernel SCC in \(\ker(V_{3, 9} \to V_{3, 3}) \setminus \{0\}\) carrying the *identical* spectral radius \(\rho\). This produces a **size-\(2\) Jordan block** at \(\rho\) in the reducible transfer matrix \(A_{\mathrm{trans}}(3, 9)\), causing level-\(n\) non-bubble cell counts to grow as \(\Theta(n \rho^n)\) rather than \(\Theta(\rho^n)\) while leaving the Hausdorff dimension \(\log_3(\rho)\) unchanged.
3. **Exact \(\mathbb{F}_2\)-cocycle proof of \(\mu(2, 8) = 17/40\) and the brief's mod-\(2\) rule:**
   - Algebraically, \(\mathcal{O}_{2, 8} \cong (\mathbb{Z}/8\mathbb{Z})^6 \oplus (\mathbb{Z}/4\mathbb{Z})^5 \oplus (\mathbb{Z}/2\mathbb{Z})\), and its \(2\)-torsion kernel \(K = \ker(V_{2, 8} \to V_{2, 4}) = V_{2, 8}[2]\) has size \(2^{12} = 4{,}096\) (inside \(K_3 \cong \mathbb{F}_2^{15}\) in \(A_{2, 8}\), where \(X^2 Y^2 P \pmod 2\) and \(X Y^2 R \pmod 2\) first activate).
   - On \(K_3\), all four child maps satisfy \((X Y^2 R)' = 0\) and \((X^2 Y^2 P)' = X^2 Y^2 P + X Y^2 R \pmod 2\), making \(\Phi' = 4(X^2 Y^2 P + X Y^2 R) \pmod 8\) (equivalently \(\Phi = 4(X + 1) Y^2 T_0 \pmod 8\) on \(K\)) the **unique** nonzero \(M_{e,f}\)-invariant linear functional on \(K\).
   - Exhaustive Tarjan SCC analysis over all \(4{,}096\) states of \(K\) (and \(32{,}768\) states of \(K_3\)) establishes that \(K\) has exactly two closed SCCs—\(\{0\}\) (size \(1\), \(\Phi = 0\)) and a non-bubble trap (size \(151\), \(\Phi = 4\))—and that the basin of attraction of \(\{0\}\) in \(K\) is identically \(\ker \Phi\).
   - Globally on \(V_{2, 8}\), the pullback increment \(\delta_{e,f} = M_{e,f}^T(\Phi) - \Phi \pmod 8\) factors through \(\pi: V_{2, 8} \twoheadrightarrow V_{2, 4}\) (in \(A_{2, 8}\), \(\Phi'\) yields the exact group-homomorphic quotient \(A_{2, 4} \times \mathbb{F}_2\) with \(7{,}006\) reachable states). Exact rational linear solving of the resulting signed cocycle system on \(V_{2, 4} \times \mathbb{F}_2\) yields \(\mu(2, 8) = 17/40\) identically (the signed expectation \(z(s) = \mathbb{E}[(-1)^{\Phi_\tau} \mid s]\) takes \(13\) distinct rational values with denominators dividing \(20\); forward partition-refinement lumping of \(V_{2, 4}\) has \(1{,}694\) classes).
   - *Proof of the brief's empirical mod-\(2\) rule:* Requiring all order-\(\le 2\) prefix sums other than \(X^2 Y^2 P\) to be even defines the \(64\)-state subgroup \(S = 2 V_{2, 4} \subseteq V_{2, 4}\) (\(42\) reachable states, only \(1\) of which lies in \(K\)). The rule holds because \(S\) is forward-invariant under all four \(M_{e,f}\) and annihilates all four cocycle increments \(\delta_{e,f}\), so \(\Phi\) is conserved upon entering \(S\) and reduces there to \(4 X^2 Y^2 P \pmod 8\).
4. **The \(b \equiv 2 \pmod 4\) selection rule and the mod-\(4\) lifting obstruction:**
   - For general \((b, p)\) with \(r = v_p(b)\), \(X^2 Y^2 P\) first activates in \(K_{2r+1} = \ker(A_{b, p^{2r+1}} \to A_{b, p^{2r}})\) with self-coupling coefficient \(B^2 c_1(b, 2, 0, e_0) c_1(b, 2, 0, f_0) \equiv B^2 \binom{b}{2}^2 \pmod p\). This is nonzero modulo \(p\) **if and only if \(p = 2\) and \(r = 1\), i.e., \(b \equiv 2 \pmod 4\)**.
   - Direct computation confirms \(0\) common \(1\)-eigenvectors on \(K_k\) for \((3, 27)\), \((3, 81)\), \((5, 25)\), \((5, 125)\), \((4, 32)\), and \((6, 27)\), versus a \(1\)-dimensional common \(1\)-eigenspace spanned by \(\Phi = X Y^2 T_0 \pmod 2\) for both \((2, 8)\) and \((6, 8)\). For \((6, 8)\), \(K_3(6, 8)\) splits cleanly into two closed SCCs (sizes \(1\) and \(768\)), \(\Phi' - \Phi \pmod 2\) factors through \(V_{6, 4}\) (\(30{,}720\) reachable states), and Jacobi iteration on the \(54{,}016\)-state \(A_{6, 4}\) signed cocycle system gives \(z(\text{root}) \approx 0.0327\) (residual \(2.12 \times 10^{-4}\)), predicting \(\mu(6, 8) \approx 0.5163\).
   - **Slicewise \(\mathbb{F}_2\) invariant tower vs. mod-\(4\) lifting obstruction at \(b = 2\):** Computing the common left \(1\)-eigenspace of \(M_{e,f}|_{K_k}\) over \(\mathbb{F}_2\) yields \(\dim = 1\) for every \(k \in \{3, 4, \dots, 9\}\) (explicitly, \(R_{1,2}^{[1]} + P_{2,2}^{[1]}\) at \(k = 3\), its \(2^1\)-bit lift at \(k = 4\), and \(R_{1,2}^{[3]} + P_{2,2}^{[3]} + R_{1,3}^{[1]} + R_{2,2}^{[1]} + P_{2,3}^{[1]} + P_{3,2}^{[1]}\) at \(k = 5\), lifted by one bit at \(k = 6\)). Moreover, exhaustive Tarjan SCC analysis over all \(2^{17} = 131{,}072\) states of \(\ker(V_{2, 16} \to V_{2, 8})\) confirms exactly two closed SCCs (sizes \(1\) and \(151\)) and \(0\) intermediate-probability states, explaining the approximate halving \(\mu(2, 16) \approx 0.2138787 \approx \frac{1}{2}(17/40)\).
   - However, exact \(\mathbb{F}_2\) rank tests for a general lift \(a_0 + 2 a_1 \pmod 4\) prove that **no** \(M_{e,f}\)-invariant \(\mathbb{Z}/4\mathbb{Z}\)-valued linear functional lifting \(X Y^2 T_0 \pmod 2\) exists on \(\ker(A_{2, 2^k} \to A_{2, 4})\) for \(k = 4, 5, 6\) (and hence no continuous \(\mathbb{Z}_2\)-valued linear lift exists on \(\ker(\widehat{A}_{2, 2} \to A_{2, 4})\)). The obstruction is an exact sign flip in the integer expansion of \(P'_{2, 2}\): the self-coupling coefficient of \(P_{2, 2}\) is \(25 \equiv +1 \pmod 8\) at \((e, f) = (0, 0)\) and \(41 \equiv +1 \pmod 8\) at \((1, 1)\), but \(31 \equiv -1 \pmod 8\) at \((0, 1)\) and \((1, 0)\). This \((-1)^{e+f}\) sign discrepancy is invisible modulo \(2\) on every \(2\)-torsion slice \(K_k\), allowing a \(1\)-dimensional \(\mathbb{F}_2\) invariant \(\Phi_k\) on each slice, yet breaks invariance modulo \(4\) across slices.

---

### 4. Falsifiable Conjectures, Provenance, and Limitations

#### Sharp Finite-Level Conjectures and Feasible Verification Protocols
- **Conjecture A (Slicewise \(\mathbb{F}_2\)-invariant tower and vanishing profinite limit at \(b = 2\)):** For every \(k \ge 3\), the common \(1\)-eigenspace of \(M_{e,f}|_{K_k}\) over \(\mathbb{F}_2\) is \(1\)-dimensional (obstructed from lifting to \(\mathbb{Z}/4\mathbb{Z}\) by the \((-1)^{e+f}\) self-coupling sign flip), and \(\ker(V_{2, 2^k} \to V_{2, 2^{k-1}})\) splits cleanly into \(\ker \Phi_k\) (attracted to \(0\)) and \(\{\Phi_k = 1\}\) (trapped), driving geometric decay \(\mu(2, 2^k) \to 0\) as \(k \to \infty\). *Falsification:* compute the common \(1\)-eigenspace dimension on \(K_{10}\) and higher over \(\mathbb{F}_2\), or detect intermediate-probability states or secondary traps in \(\ker(V_{2, 32} \to V_{2, 16})\) via sparse SCC decomposition.
- **Conjecture B (Universal \(b \equiv 2 \pmod 4\) trapping at \(m = 8\)):** Every framed \((b, 8)\) gasket with \(b \equiv 2 \pmod 4\) has rational bubble share \(\mu(b, 8) < 1\) governed by the \(\mathbb{F}_2\)-cocycle of \(\Phi = X Y^2 T_0 \pmod 2\) on \(V_{b, 4} \times \mathbb{F}_2\). *Falsification:* apply partition-refinement lumping to the \(30{,}720\) reachable states of \(V_{6, 4}\) paired with high-precision Krylov/BiCGSTAB solving and Monte Carlo cross-validation to test whether \(\mu(6, 8) \approx 0.5163\) is exact, and run the analogous \(K_3(10, 8)\) SCC decomposition to verify the two-SCC split at \(b = 10\).
- **Conjecture C (Absence of traps for odd primes and \(4 \mid b\), and \(p\)-adic spectral invariance):** Whenever \(p \ge 3\) is odd or \(4 \mid b\), \(K_k\) carries no nonzero common \(1\)-eigenvector for \(k \ge 1\), \(\mu(b, p^k) = 1\) for all \(k \ge 1\), and \(\rho(A_{\mathrm{trans}}(b, p^k)) = \rho(A_{\mathrm{trans}}(b, p))\) (with higher-order Jordan blocks at \(\rho\)). *Falsification:* perform **inductive kernel SCC decomposition** rather than intractable global reachability—specifically, an exhaustive Tarjan SCC check on \(\ker(V_{3, 81} \to V_{3, 27})\) (\(3^{14} = 4{,}782{,}969\) states) and on the tower \(\ker(V_{4, 2^k} \to V_{4, 2^{k-1}})\) through \(k = 5\) (\(|\ker(V_{4, 32} \to V_{4, 16})| = 2^{11}\)). A unique closed SCC \(\{0\}\) in \(\ker(V_{3, 81} \to V_{3, 27})\) unconditionally proves \(\mu(3, 81) = 1\); conversely, any nontrivial closed SCC would demonstrate trapping without a common \(1\)-eigenvector (whose reachability from the root could then be probed by directed search or Monte Carlo sampling).

#### Provenance and Structural Limitations
CRT factorization, locality of \(M_{e,f}\), Proposition 1 (closure, minimality, and surjection \(A_{b, p^k} \twoheadrightarrow V_{b, p^k}\)), finiteness, 2D \([b, b]\)-automaticity, exact rationality of \(\mu(b, m)\) for \(\mathrm{rad}(m) \mid b\), multigraph GD-IFS dimension \(\log_b(\rho(A_{\mathrm{trans}}))\), the pole-free Mahler–Cartier intertwining \(\Lambda_{e_0, f_0} \circ \mathrm{ev}_{n+1} = \mathrm{ev}_n \circ M_{e_0, f_0}^T\), the \(b \equiv 2 \pmod 4\) self-coupling rule, and \(M_{e,f}\)-invariance and cocycle factorization of \(\Phi\) are algebraically proved. The table invariants, the exact value \(\mu(2, 8) = 17/40\), the \((3, 9)\) spectral invariance and Jordan-block structure, the two-SCC splits of \(K_3(2, 8)\), \(\ker(V_{2, 16} \to V_{2, 8})\), and \(K_3(6, 8)\), the unique-SCC check on \(\ker(V_{3, 27} \to V_{3, 9})\), the \(K_3\)–\(K_9\) \(\mathbb{F}_2\) eigenspaces, and the mod-\(4\) lifting obstruction at \(k = 4, 5, 6\) are verified by finite-state computation.

Two fundamental limitations remain: (1) ambient state-space growth is quadratic-exponential in \(k\) (\(\log_p |A_{b, p^k}| \sim \frac{\pi k^2}{2r}\)), and exact rational elimination on large signed cocycle systems (such as \(V_{6, 4} \times \mathbb{F}_2\) or \(V_{2, 8}\) for \(\mu(2, 16)\)) faces severe sparse fill-in and coefficient swell, restricting direct exact rational solving to small \(k\) unless lumping or analytical invariants reduce the state space; and (2) while the slicewise \(\mathbb{F}_2\) invariant tower explains the approximate halving from \(\mu(2, 8) = 17/40\) to \(\mu(2, 16) \approx 0.2138787\), no general proof yet establishes whether \(\lim_{k \to \infty} \mu(2, 2^k) = 0\).

## Evidence and Assessment

## Key Strengths

1. **Unifying Jet-Space Lift and Dual Observability Framework (Section 1):**
   The proposal rigorously lifts the nonlocal $(b, m)$ ray-crossing recurrence to coordinate- and level-independent row-finite linear maps $M_{e,f}: \mathcal{J}_m \to \mathcal{J}_m$ on the infinite-product prefix-sum jet space, with dual pullbacks $M_{e,f}^T$ on the finitely supported free module $\mathcal{F}_m$. Independent symbolic and numerical checks confirm the CRT splitting, the binomial-basis expansion of $(R', P')$, the 1D subdivision formula with leading coefficient $c_j(b, j, s, f_0) = b^{j-1}\binom{b}{s+1}$, boundary invariance along $p = 0$ and $q = 0$, and the root initialization. Dualizing the observability submodule $\mathcal{O}_{b,m}$ via the self-injectivity of $\mathbb{Z}/m\mathbb{Z}$ yields $V_{b,m} = \mathrm{Hom}_{\mathbb{Z}/m\mathbb{Z}}(\mathcal{O}_{b,m}, \mathbb{Z}/m\mathbb{Z}) \cong \mathcal{J}_m / \mathcal{O}_{b,m}^\perp$, cleanly unifying all three arithmetic regimes ($L \mid (b-1)$, $L \nmid b(b-1)$ including boundary relaxations such as $(b, L) = (2, 3)$ with $(h, v) = (0, 1)$, and $p \mid b$) in a single algebraic formalism.

2. **Triangular-Valuation Quotient $A_{b, p^k}$ and Exact Finite-State Consequences (Section 1, Proposition 1):**
   For $p \mid b$ with $r = v_p(b) \ge 1$, the closed-form valuation weights $v_P(a,c) = r(\binom{a}{2} + \binom{c}{2})$ and $v_R(a,c) = v_P(a+1,c)$ define a finite coordinate-aligned abelian $p$-group $A_{b, p^k}$ surjecting $M_{e,f}$-equivariantly onto $V_{b, p^k}$ with elementary abelian projection kernels $K_k = \ker(A_{b, p^k} \to A_{b, p^{k-1}}) \cong \mathbb{F}_p^{N_k}$ and quarter-disk scaling $N_k \sim \frac{\pi k}{r}$, $\log_p |A_{b, p^k}| \sim \frac{\pi k^2}{2r}$. Both the closure proof and the minimality statement (independently checked across 17 $(b, p^k)$ test cases up to $k = 5$) hold, as do the resulting structural consequences for $\mathrm{rad}(m) \mid b$: 2D $[b,b]$-automaticity of $(P, R) \pmod m$ via $A_{b,m}$, strict rationality of $\mu(b, m)$, and the multigraph GD-IFS Hausdorff dimension formula $\dim_H = \log_b(\rho(A_{\mathrm{trans}}))$ when $\{0\}$ is the unique absorbing SCC and $\log_b(\rho) > 1$.

3. **Pole-Free Bivariate Mahler–Cartier Intertwining and Profinite Formulation (Section 2):**
   The $2 \times 2$ shear-factorized matrix Mahler equation $F_{n+1}(x, y) = A(x, y) F_n(x^b, y^b)$ in $\mathbb{Z}[[x, y]]^2$, its $(x, y)$-adic convergence to $F_\infty(x, y)$, the exact Cartier–jet intertwining $\Lambda_{e_0, f_0} \circ \mathrm{ev}_{n+1} = \mathrm{ev}_n \circ M_{e_0, f_0}^T$, and the pole-free polynomial derivation of $c_j(b, j, s, f_0) = b^{j-1}\binom{b}{s+1}$ are all independently confirmed. This establishes a precise cross-disciplinary bridge to multidimensional automatic sequences and Cartier-operator theory (Salon 1987; Allouche and Shallit 2003; Denef and Lipshitz 1987; Rowland and Yassawi 2015, 2024), while clarifying why classical prime-base Cartier contraction fails in the coprime $L \nmid b$ regime and why $\widehat{V}_{b,p} = \varprojlim_k V_{b, p^k}$ is the canonical $p$-adic object over non-self-injective rings.

4. **Resolution of $\mu(2, 8) = 17/40$ and Independently Confirmed Structural Anomalies (Section 3):**
   - **Exact $\mathbb{F}_2$-cocycle derivation of $\mu(2, 8) = 17/40$:** Independent first-principles computation verifies $\mathcal{O}_{2,8} \cong (\mathbb{Z}/8\mathbb{Z})^6 \oplus (\mathbb{Z}/4\mathbb{Z})^5 \oplus (\mathbb{Z}/2\mathbb{Z})$, the $2^{12} = 4{,}096$-state kernel $K = \ker(V_{2,8} \to V_{2,4})$, the unique nonzero $M_{e,f}$-invariant functional on $K$, the exhaustive two-SCC split of $K$ (sizes $1$ and $151$) and $K_3$ ($32{,}768$ states), the factorization of the cocycle increment through $V_{2,4}$ (and $A_{2,4} \times \mathbb{F}_2$ with $7{,}006$ reachable states), and the exact rational linear solve yielding $\mu(2, 8) = 17/40$ (with $13$ distinct rational values of $z(s)$ having denominators dividing $20$). The $64$-state forward-invariant subgroup $S = 2V_{2,4}$ ($42$ reachable states) and vanishing of $\delta_{e,f}$ on $2A_{2,4}$ are also independently confirmed.
   - **Finite-level invariants and spectral/Jordan structure:** Independent calculations confirm the table entries for $(2, 2)$, $(2, 4)$, $(3, 3)$, $(3, 9)$ (group sizes, reachable counts, $\mu = 1$, and spectral radii $\rho(2, 2) = \rho(2, 4) \approx 3.8493769207$ matching the OEIS A328078 denominator root factor, and $\rho(3, 3) = \rho(3, 9) \approx 8.3400374506$), $(5, 5)$, $(6, 4)$, the full group sizes $|V_{2, 2^k}| = 2^{17}, 2^{29}, 2^{46}, 2^{65}, 2^{84}$ for $k = 2, \dots, 6$, the even-$b$ valuation drop $v_2(\binom{b}{2}) = v_2(b) - 1$, and the presence of a size-$2$ Jordan block at $\rho$ in $A_{\mathrm{trans}}(3, 9)$ producing $\Theta(n \rho^n)$ non-bubble cell growth with unchanged $\dim_H = \log_3(\rho)$.
   - **$b \equiv 2 \pmod 4$ selection rule and slicewise $\mathbb{F}_2$ eigenspaces:** Independent symbolic and linear-algebraic checks confirm the $P_{2,2}$ self-coupling criterion $B^2 \binom{b}{2}^2 \not\equiv 0 \pmod p \iff b \equiv 2 \pmod 4$, the $0$-dimensional vs. $1$-dimensional common left $1$-eigenspaces across all listed $(b, m)$ pairs, the $1$-dimensional $\mathbb{F}_2$ common $1$-eigenspaces on $K_k$ at $b = 2$ for $k = 3, \dots, 9$ (and beyond through $k = 12$) with the exact reported generators, the two-SCC split of $K_3(6, 8)$ (sizes $1$ and $768$) and $K_3(10, 8)$, the $(6, 8)$ cocycle factorization through $V_{6, 4}$, the integer self-coupling coefficients $(25, 31, 31, 41)$ of $P'_{2,2}$, and the infeasibility of a mod-$4$ lift on $\ker(A_{2, 2^k} \to A_{2, 4})$ for $k = 4, 5, 6$.

*Note on unverified computational claims:* The following large-scale finite-state numbers reported in Sections 3–4 were not independently re-executed within the review's computational budget and remain unverified: the full reachable state counts in $A_{2,8} / V_{2,8}$ ($743{,}748 / 739{,}032$), the $1{,}694$ forward partition-refinement lumping classes on $V_{2,4}$, the exhaustive Tarjan SCC decompositions of $\ker(V_{3, 27} \to V_{3, 9})$ ($3^{12} = 531{,}441$ states) and $\ker(V_{2, 16} \to V_{2, 8})$ ($2^{17} = 131{,}072$ states), and the Jacobi iteration value $z(\text{root}) \approx 0.0327$ on $A_{6,4}$ (although Monte Carlo sampling is consistent with $\mu(6, 8) \approx 0.5163$).

---

## Prioritized Issues

### [CRITICAL]
No critical flaws found.

### [MAJOR]

1. **Invalid profinite deduction from finite-$k$ mod-$4$ lifting checks and overclaimed causal role of the $(-1)^{e+f}$ sign flip (Section 3, item 4):**
   - The proposal verifies that no $M_{e,f}$-invariant $\mathbb{Z}/4\mathbb{Z}$-valued linear lift of $X Y^2 T_0 \pmod 2$ exists on $\ker(A_{2, 2^k} \to A_{2, 4})$ for $k = 4, 5, 6$, and immediately concludes *"(and hence no continuous $\mathbb{Z}_2$-valued linear lift exists on $\ker(\widehat{A}_{2, 2} \to A_{2, 4})$)."* This is a logical non sequitur: a continuous $\mathbb{Z}_2$-valued linear functional reduces modulo $4$ to a continuous $\mathbb{Z}/4\mathbb{Z}$-valued functional, which only has to factor through $\ker(A_{2, 2^k} \to A_{2, 4})$ for *some* finite $k \ge 4$, not $k \le 6$.
   - Independent computation confirms that finite-$k$ obstructions do not automatically propagate to all $k$: higher-order coordinates absent at $k \le 6$ (such as $P_{3,3}, P_{4,4}, P_{5,5}$, entering at $k \ge 7$) couple into $P_{2,2}$ with $(e,f)$-dependent odd coefficients, and the minimal infeasibility certificates change across levels $k = 4, 5, 6$, showing that newly active coordinates at larger $k$ invalidate lower-$k$ obstruction certificates.
   - For the same reason, the $(-1)^{e+f}$ diagonal sign discrepancy ($25, 41 \equiv +1 \pmod 8$ vs. $31 \equiv -1 \pmod 8$) in $P'_{2,2}$ neither proves mod-$4$ lifting failure for all $k$ nor suffices to explain why a $1$-dimensional mod-$2$ invariant $\Phi_k$ persists on every slice $K_k$.

2. **Unjustified leap from binary kernel SCC splits to global absorption probabilities and geometric decay (Section 3, item 4; Section 4, Conjecture A):**
   - In Section 3, the proposal claims that the two-SCC split of $\ker(V_{2, 16} \to V_{2, 8})$ with $0$ intermediate-probability states *"explain[s] the approximate halving $\mu(2, 16) \approx 0.2138787 \approx \frac{1}{2}(17/40)$."* Likewise, Conjecture A asserts that the clean split of $\ker(V_{2, 2^k} \to V_{2, 2^{k-1}})$ into $\ker \Phi_k$ and $\{\Phi_k = 1\}$ *"driv[es] geometric decay $\mu(2, 2^k) \to 0$ as $k \to \infty$."*
   - A binary SCC split in the kernel fiber alone establishes only $\mu(2, 2^k) = \mu(2, 2^{k-1}) \cdot \mathbb{P}(\Phi_k = 0 \mid \text{enters kernel})$. It does not explain why the conditional hitting probability is near $1/2$ at $k = 4$ (contrast $k = 3$, where the analogous split gives $\mu(2, 8) = 17/40 = 0.425 \ne 0.5$), nor does it imply geometric decay or even $\mu(2, 2^k) \to 0$ without an additional bound keeping $\mathbb{P}(\Phi_k = 0 \mid \text{enters kernel})$ uniformly bounded away from $1$ as $k \to \infty$.

3. **Unmitigated scalability and testability gaps in the falsification protocols for Conjectures A, B, and C (Section 4):**
   - While Section 4 acknowledges quadratic-exponential ambient growth ($\log_p |A_{b, p^k}| \sim \frac{\pi k^2}{2r}$) and sparse fill-in for exact rational solving, the proposed falsification protocols leave major parts of the conjectures untestable:
     - **Conjecture C spectral invariance:** Inductive kernel SCC decomposition on $\ker(V_{b, p^k} \to V_{b, p^{k-1}})$ tests only $\mu(b, p^k) = 1$; it cannot test the claimed spectral invariance $\rho(A_{\mathrm{trans}}(b, p^k)) = \rho(A_{\mathrm{trans}}(b, p))$ or higher-order Jordan blocks at $\rho$, which require global transient reachability (already prohibitive at $(3, 27)$ with $|V_{3, 27}| = 3^{26}$ and intractable at $(3, 81)$ with $|V_{3, 81}| = 3^{40}$).
     - **Exponential kernel blow-up and one-sided reachability:** Even inductive kernel sizes grow exponentially in $k$ (e.g., $|\ker(V_{2, 128} \to V_{2, 64})| = 2^{25}$, $|\ker(V_{2, 256} \to V_{2, 128})| = 2^{27}$, and $|\ker(V_{3, 243} \to V_{3, 81})| = 3^{18} \approx 3.87 \times 10^8$ with $\sim 3.49 \times 10^9$ edges). Moreover, if a nontrivial closed SCC is found in $\ker(V_{3, 81} \to V_{3, 27})$, probing its reachability from the framed root inside the $3^{40}$-state ambient space $V_{3, 81}$ is strictly one-sided.
     - **Exact rational values for Conjectures A and B:** Exact rational solving of $\mu(2, 16)$ (on $739{,}032$ reachable states of $V_{2, 8}$) and $\mu(b, 8)$ for larger $b \equiv 2 \pmod 4$ (where edge counts grow as $O(b^2 |V_{b, 4}^{\mathrm{reach}}|)$) remains blocked by fill-in and coefficient swell, leaving exact rational verification confined to $(2, 8)$.

### [MINOR]

1. **Flawed mechanism in the minimality proof sketch of Proposition 1, item 1 (Section 1):**
   Although the minimality claim itself is confirmed across all 17 tested $(b, p^k)$ pairs, the proof sketch asserts that minimality follows inductively on $a + c$ by differencing $e, f \in \{0, 1\}$ to isolate $B$ times $b^a$ and $b^c$. Independent computation shows that differencing $e, f \in \{0, 1\}$ annihilates the diagonal leading transitions $P_{a-1, c-1} \to P_{a, c}$ and produces strictly higher valuations than $v_P(u, v) - v_P(a, c)$ on interior single-axis increments (e.g., at $b = 3, p = 3$, $P_{2, 1} \to P_{2, 2}$ requires $v_3 = 1$, whereas $(M_{1, 0}^T - M_{0, 0}^T)(P_{2, 1})$ has coefficient $36$ with $v_3 = 2$).

2. **Omitted algebraic step in the "no sinks in $V_{b, m} \setminus \{0\}$" justification (Section 1):**
   The parenthetical argument *(if $M_{e,f}(u) = 0$ for all $e, f$, then $u \in \mathcal{O}_{b,m}^\perp$, so $u = 0$)* omits a necessary operator-specific step: $M_{e,f}(u) = 0$ for all $e, f$ directly implies only $u \in (\sum_{e,f} M_{e,f}^T(\mathcal{O}_{b,m}))^\perp$, not immediately $u \in \mathcal{O}_{b,m}^\perp$. The conclusion holds only because the generators $P_{0,0}$ and $T_0$ themselves lie in $\sum_{e,f} M_{e,f}^T(\mathcal{O}_{b,m})$ via finite differences in $(e, f)$.

3. **Inaccurate derivation and domain mismatch in the proof of the brief's empirical mod-$2$ rule for $(2, 8)$ (Section 3, item 3):**
   - Requiring all order-$\le 2$ prefix sums other than $X^2 Y^2 P$ to be even does not merely define $S = 2V_{2,4} \subseteq V_{2,4}$: the coordinate $X Y^2 R$ has $w_R(1, 2) = 0$ in $A_{2, 4}$ and $w_R(1, 2) = 1$ in $A_{2, 8}$, so $X Y^2 R \pmod 2$ is unconstrained by $S$. On $\pi^{-1}(S)$ alone, $\Phi$ reduces to $4(X^2 Y^2 P + X Y^2 R) \pmod 8$, not $4 X^2 Y^2 P \pmod 8$; reducing to $4 X^2 Y^2 P \pmod 8$ additionally relies on the brief's hypothesis $X Y^2 R \equiv 0 \pmod 2$, which lies outside $V_{2, 4}$.
   - Stating *"$42$ reachable states [of $S$], only $1$ of which lies in $K$"* conflates domains: $S = 2V_{2,4} \subseteq V_{2,4}$, whereas $K = \ker(V_{2,8} \to V_{2,4}) \subseteq V_{2,8}$ (only the projection $\pi(K) = \{0\}$ lies in $S$).

4. **Misattribution of $(3, 9)$ SCC sizes between $A_{3, 9}$ and $V_{3, 9}$ (Section 3, item 2):**
   The text states that at $(3, 9)$, *"the $42{,}216$-state fiber SCC in $A_{3, 9}$ transitions into the $108$-state kernel SCC in $\ker(V_{3, 9} \to V_{3, 3}) \setminus \{0\}$."* Independent Tarjan SCC decomposition shows that $42{,}216$ and $108$ are the SCC sizes in **$A_{3, 9}$**, whereas in **$V_{3, 9}$** the fiber SCC has **$24{,}072$** states and the kernel SCC in $\ker(V_{3, 9} \to V_{3, 3}) \setminus \{0\}$ has **$64$** states. (The size-$2$ Jordan block at $\rho$ and $\Theta(n \rho^n)$ growth remain valid in $V_{3, 9}$.)

5. **Uncertified precision in the $(6, 8)$ Jacobi estimate and methodological mismatch in Conjecture B's exactness test (Section 3, item 4; Section 4):**
   Reporting 4-digit predictions ($z(\text{root}) \approx 0.0327$, $\mu(6, 8) \approx 0.5163$) from a Jacobi iteration with residual $2.12 \times 10^{-4}$ provides no spectral-gap or error bound controlling $\|z - z^*\|$. Furthermore, Conjecture B's falsification protocol proposes using floating-point Krylov/BiCGSTAB solvers and Monte Carlo cross-validation *"to test whether $\mu(6, 8) \approx 0.5163$ is exact,"* even though $0.5163$ is a 4-digit decimal approximation and floating-point/Monte Carlo methods cannot certify an exact rational value.

6. **Notational conflations and scaling slips around $\Phi$, $\Phi'$, and $z(s)$ (Section 3, items 3–4):**
   - Defining $z(s) = \mathbb{E}[(-1)^{\Phi_\tau} \mid s]$ is inconsistent with $\Phi = 4(X + 1) Y^2 T_0 \pmod 8 \in \{0, 4\}$, for which $(-1)^{\Phi_\tau} \equiv +1$ identically (the exponent must be the $\mathbb{F}_2$-rescaled value $\Phi_\tau / 4 \in \{0, 1\}$).
   - Item 3 introduces $\Phi' = 4(X^2 Y^2 P + X Y^2 R) \pmod 8$ and equates it parenthetically with $\Phi = 4(X + 1) Y^2 T_0 \pmod 8$ on $K$, then uses $\Phi$ globally on $V_{2, 8}$ to define $\delta_{e,f}$, even though $\Phi$ and $\Phi'$ are distinct globally on $V_{2, 8}$ with different cocycle increments $\delta_{e,f}$.
   - Immediately afterward in item 4, *"$\Phi' - \Phi \pmod 2$ factors through $V_{6, 4}$"* silently repurposes $\Phi'$ to mean the next-level pullback $M_{e,f}^T(\Phi)$, colliding with the item-3 definition of $\Phi'$.
   - The bracketed bit-slice superscript notation $R_{1,2}^{[1]} + P_{2,2}^{[1]}$ in item 4 is used without prior definition.

7. **Unproved transcendence claim over $\mathbb{Z}_p$ for $F_\infty(x, y)$ (Section 2):**
   Section 2 parenthetically asserts that $F_\infty(x, y)$ is *"not algebraic over $\mathbb{Z}_p$"* without proof and with imprecise phrasing (for $F_\infty \in \mathbb{Z}_p[[x, y]]$, algebraicity is defined over $\mathbb{Q}_p(x, y)$ or $\mathbb{Z}_p[x, y]$; modulo $p$ at $b = p$, $F_\infty \pmod p$ is algebraic over $\mathbb{F}_p(x, y)$, and its boundary restrictions $P_\infty(x, 0), R_\infty(x, 0), P_\infty(0, y), R_\infty(0, y)$ are rational).

8. **Omitted $p = 2$ ($p \mid b$) restriction in the $\mathrm{Ext}^1$ $2$-torsion justification over $\mathbb{Z}_p$ (Section 2):**
   Section 2 states that over $R = \mathbb{Z}$ or $\mathbb{Z}_p$, $\mathrm{Ext}^1_R(\mathcal{F}_R / \mathcal{O}_{b, R}, R)$ is nonzero at $b = 2$ because $\mathcal{F}_R / \mathcal{O}_{2, R}$ carries $2$-torsion. For odd primes $p$, $2$ is a unit in $\mathbb{Z}_p$, so $\mathcal{F}_{\mathbb{Z}_p} / \mathcal{O}_{2, \mathbb{Z}_p}$ cannot carry $2$-torsion; the argument relies on $p = 2$ ($p \mid b$) without stating it.

9. **Imprecisions in automaticity readout, leading-zero invariance, and reducible GD-IFS citation/measure details (Section 1):**
   - 2D $[b, b]$-automaticity of $(P, R) \pmod m$ relies on $A_{b, m}$ rather than $V_{b, m}$ (at $(3, 3)$, $R_{0,0} \notin \mathcal{O}_{3,3}$) and depends on leading-zero invariance $M_{0,0}(s_{\mathrm{root}}) = s_{\mathrm{root}}$, which is left unstated in Section 1.
   - Citing Mauldin and Urbański (2003) as the multigraph extension for reducible graphs (such as $(2, 4)$ and $(3, 9)$) is slightly imprecise because Mauldin and Urbański (2003) primarily assumes finite irreducibility (the reducible multigraph formula follows by combining Mauldin and Williams 1988 Theorem 4 with countable stability). Additionally, the text does not note that the $(3, 9)$ size-$2$ Jordan block at $\rho$ causes the $s$-dimensional Hausdorff measure $\mathcal{H}^s$ to diverge while preserving $\dim_H$.

10. **Missing hypotheses, implicit prerequisites, and scope slips in the Section 1 flowchart, Conjectures A–C, and provenance summary (Sections 1, 3, and 4):**
    - In the Section 1 Mermaid flowchart, node `G2` asserts *"Nontrivial closed SCC in V(b,p^k): rational bubble share < 1"* without restricting to the subgraph **reachable** from the framed root (conflicting with Section 4's Conjecture C falsification protocol).
    - Conjecture C's literal condition *"Whenever $p \ge 3$ is odd or $4 \mid b$"* omits the required hypothesis $p \mid b$; without it, $(b, p) = (4, 3)$ satisfies both clauses yet lies in the coprime regime with $\mu(4, 3^k) = 0$.
    - Conjecture A defines $\Phi_k$ on $K_k \subseteq A_{2, 2^k}$ while stating the two-SCC split on $\ker(V_{2, 2^k} \to V_{2, 2^{k-1}})$, implicitly requiring $\Phi_k$ to vanish on $\mathcal{B}_{2, 2^k} \cap K_k$; Conjecture B leaves the prerequisite $\mu(b, 4) = 1$ implicit for general $b \equiv 2 \pmod 4$.
    - The Section 4 provenance summary lists *"$M_{e,f}$-invariance and cocycle factorization of $\Phi$"* as *"algebraically proved"* without restricting to $(2, 8)$, even though it is only derived for $(2, 8)$ and checked computationally for $(6, 8)$, not proved for general $b \equiv 2 \pmod 4$. Likewise, the $b \equiv 2 \pmod 4$ selection rule in Section 3 proves non-vanishing of the $P_{2,2} \to P_{2,2}$ diagonal entry in $K_{2r+1}$, not the absence of other common $1$-eigenvectors when $p \ge 3$ or $4 \mid b$.

## Individual Reviews

### Reason for Winning

The reference idea was considered better than the competing proposals for the following reasons:

* **Correct identification of the $b \equiv 2 \pmod 4$ trapping mechanism:** It derives the exact algebraic self-coupling selection rule ($B^2 \binom{b}{2}^2 \not\equiv 0 \pmod p \iff p = 2, v_2(b) = 1$) and verifies the resulting two-SCC trapping structure at $(6, 8)$ and $(10, 8)$. By contrast, competing proposals falsely claimed that $b = 2$ traps are unique, predicted nonexistent traps at $(3, 27)$, or proposed invalid $p \mid (b-1)$ exclusion strips with explicit counterexamples.
* **Accurate $(3, 9)$ spectral-invariance and Jordan-block analysis:** It correctly establishes spectral invariance $\rho(A_{\mathrm{trans}}(3, 9)) = \rho(A_{\mathrm{trans}}(3, 3))$ and identifies the size-2 Jordan block at $\rho$ responsible for $\Theta(n \rho^n)$ non-bubble growth without altering $\dim_H$. Competing proposals either misattributed a phantom spectral-radius jump to unconverged power iteration or gave mathematically false explanations for $(2, 2)/(2, 4)$ spectral invariance.
* **Rigorous, pole-free Mahler–Cartier intertwining:** It formulates an exact, pole-free bivariate Mahler–Cartier intertwining ($\Lambda_{e_0, f_0} \circ \mathrm{ev}_{n+1} = \mathrm{ev}_n \circ M_{e_0, f_0}^T$) directly in $\mathbb{Z}[[x, y]]$, avoiding broken formal-disk expansions around poles ($u = 1 - x$) and invalid module-freeness or invariance claims found in competing proposals.
* **Sound handling of boundary relaxations and ring extensions:** It correctly distinguishes necessity from sufficiency for $h(p, 0) \equiv 0 \pmod L$ when $L \nmid b(b-1)$, separates mod-$L$ bubbles from mod-$m$ bubbles, and identifies the $\mathrm{Ext}^1$ obstruction over non-self-injective rings ($\mathbb{Z}, \mathbb{Z}_p$) rather than falsely claiming the dual-quotient isomorphism holds over arbitrary commutative rings.
* **Executed exact calculations and feasible slicewise tests:** It executes the exact rational solve on $V_{2,4} \times \mathbb{F}_2$ to prove $\mu(2, 8) = 17/40$ (along with the $1{,}694$ lumping classes) and completes the $531{,}441$-state Tarjan SCC check proving $\mu(3, 27) = 1$. Its closed-form $A_{b, p^k}$ hierarchy with elementary abelian slices $K_k \cong \mathbb{F}_p^{N_k}$ also enables tractable slicewise linear algebra ($K_3$–$K_9$) and inductive kernel SCC checks (such as $(3, 81)$ and $(4, 32)$), avoiding the intractable $5^{14}$-state enumerations and severely underestimated compute budgets of competing proposals.
* **Explicit primary-literature grounding:** It directly satisfies the goal's requirement to ground cross-disciplinary connections in primary literature (Salon, Allouche–Shallit, Denef–Lipshitz, Rowland–Yassawi, Mauldin–Williams, Mauldin–Urbański) and explains why classical automaticity theorems do not yield the coprime no-bubble theorem, whereas several competing proposals omitted citations or relied on informal cellular-automaton analogies.

## How this idea was made

**Derived from:**

- Use p-adic jet trichotomy and observability submodules to analyze ray-crossing operators (`conscientious-papaya-horse`): `cosci/run-1/abandoned/use-p-adic-jet-trichotomy-and-observability-submodules-to-an-0a441e31.md`

## References
<!-- citation_style: ieee -->

[159] E. Rowland and R. Yassawi, [**Algebraic power series and their automatic complexity II: modulo prime powers**](https://arxiv.org/abs/2408.00750), *arxiv.org*, 2024.

[175] E. Rowland and R. Yassawi, [**Automatic congruences for diagonals of rational functions**](https://arxiv.org/abs/1310.8635), *arxiv.org*, 2013. 10.5802/jtnb.901

[502] [**A note on Christol's theorem - ResearchGate**](https://www.researchgate.net/publication/333915699_A_note_on_Christol's_theorem), *researchgate.net*.

