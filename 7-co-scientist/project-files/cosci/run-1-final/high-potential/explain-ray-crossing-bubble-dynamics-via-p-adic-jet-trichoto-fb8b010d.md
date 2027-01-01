# Explain ray-crossing bubble dynamics via p-adic jet trichotomy and dual observability

**Goal:** Abstract & Intersectional Structure of the Conant Gasket
**Status:** HIGH POTENTIAL
**Review score:** 4.0 / 5
**Tournament record:** 10 won, 8 lost, 6 drawn of 24
**Generated on:** December 31, 2026

---

> ### Agent Insights
>
> The proposed framework presents a solid mathematical approach supported by extensive finite-state computations and clear structural classifications. Nonetheless, important computational and methodological limitations require attention. In particular, the proposed sampling technique assumes unverified transition behaviors and encounters severe scaling barriers, while scaling exact numerical solutions to larger configurations faces substantial computational obstacles due to rapid growth in system complexity. Additional analytical validation is necessary to confirm whether the projected asymptotic limits and reduction techniques hold reliably across broader parameter ranges.

## Abstract

The proposed framework lifts the nonlocal $(b, m)$ ray-crossing operator to an infinite jet space of iterated horizontal and vertical strict prefix sums, rendering cell subdivision local and linear and isolating bubble dynamics in a minimal dual observability quotient $V_{b,m}$. Factoring $m$ into prime powers reveals a sharp trichotomy: primes $p \mid (b-1)$ collapse the dynamics to a $2$D invertible map and $p \nmid b(b-1)$ generates an infinite observability module enforcing no-bubble boundary persistence, whereas $p \mid b$ contracts the jet space via $p$-adic valuations to explicit finite abelian $p$-groups $A_{b, p^k} \twoheadrightarrow V_{b, p^k}$. Whenever $\mathrm{rad}(m) \mid b$, this finite-state reduction proves $2$D $[b, b]$-automaticity, exact rationality of bubble shares, a graph-directed iterated function system Hausdorff dimension for the non-bubble fractal (with $p$-adic filtration Jordan blocks driving infinite Hausdorff measure in higher prime-power towers), and a Cartier-operator intertwining with a bivariate matrix $b$-Mahler equation. Applying this machinery to $2$-power moduli explains a $b \equiv 2 \pmod 4$ trapping transition, gives an exact $\mathbb{F}_2$-cocycle proof of the $17/40$ bubble share at $(2, 8)$ and its mod-$2$ parity rule, identifies a mod-$8$ sign obstruction to linear $2$-adic lifting, and reduces higher shares such as $\mu(2, 16)$ to sparse nonlinear carry-cocycle systems over $V_{2, 2^{k-1}}$.

## Attributes

| Attribute | Value |
|---|---|
| Mathematical Framework | p-Adic Dynamics |
| Evidence Strength | 4 |
| Correctness | 5 |
| Novelty | 4 |
| Feasibility | 3 |

## Core Hypothesis and Innovations

### Overview: The \(p\)-Adic Jet Trichotomy and Dual Observability Framework

The nonlocal \((b, m)\) ray-crossing operator becomes completely local and linear once each cell's state is lifted to the infinite jet of its iterated horizontal and vertical strict prefix sums. In this jet space, subdividing a cell into its \(b^2\) children is governed by \(b^2\) coordinate- and level-independent linear endomorphisms \(M_{e,f}\), and their dual pullback action defines an observability submodule whose quotient \(V_{b,m}\) is the minimal state space controlling bubbles. Splitting \(m\) into prime powers via the Chinese Remainder Theorem (CRT) reveals a sharp **trichotomy** dictated by how each prime \(p \mid m\) divides \(b\) and \(b - 1\): when \(p \mid (b - 1)\), nonlocal terms vanish modulo \(p\) and the dynamics collapses to an invertible \(2\)D map; when \(p \nmid b(b - 1)\), upward jet coupling is expansive and generates an infinite observability module that enforces boundary persistence; and when \(p \mid b\), \(p\)-adic valuation contraction collapses the infinite jet space to a finite abelian \(p\)-group. This single mechanism unifies the coprime no-bubble theorems with the prime-power bubble regimes, proves \(2\)D \([b, b]\)-automaticity and exact rationality of bubble shares whenever \(\mathrm{rad}(m) \mid b\), connects the operator to a bivariate matrix Mahler equation via the Cartier operator, explains the exact rational share \(17/40\) at \((2, 8)\), the \(p\)-adic filtration behind infinite Hausdorff measure in prime-power towers, and a \(b \equiv 2 \pmod 4\) trapping phase transition, and reduces higher \(2\)-power bubble shares such as \(\mu(2, 16) \approx 0.2138787\) to nonlinear carry cocycles over the preceding modulus.

Fix integers \(b \ge 2\) and \(m \ge 2\). In the baseline planar construction (`co-scientist-brief.md`), a cell \((p, q)\) at level \(n\) carries cumulative top-edge and left-edge sums \((P, R) \in (\mathbb{Z}/m\mathbb{Z})^2\) evolving at child \((bp+e, bq+f)\) (\(0 \le e, f < b\), \(B = b - 1\)) via
\[
R'(bp+e, bq+f) = T_e(p, q) = R(p, q) + B(XP)(p, q) + e P(p, q),
\]
\[
P'(bp+e, bq+f) = P(p, q) + B(Y T_e)(p, q) + f T_e(p, q),
\]
where \(X\) and \(Y\) are strict horizontal and vertical prefix sums. Because this update is \(\mathbb{Z}\)-linear, the CRT splits the \((b, m)\) dynamics into an independent direct product over prime-power factors \(p^k \parallel m\), and a cell is a bubble modulo \(m\) if and only if it is simultaneously a bubble modulo every \(p^k \parallel m\). It therefore suffices to analyze prime-power moduli \(m = p^k\) and recombine via CRT.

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

### 1. Exact Locality, Dual Observability, and the Finite Quotients \(A_{b, p^k} \twoheadrightarrow V_{b, p^k}\)

#### Local Linear Maps on the Jet Space
Expanding \((R', P')\) in the binomial basis \(\binom{e}{s_x}\binom{f}{s_y}\) (\(s_x, s_y \in \{0, 1\}\)) gives
\[
R' = \binom{e}{0}\binom{f}{0}(R + B XP) + \binom{e}{1}\binom{f}{0} P,
\]
\[
P' = \binom{e}{0}\binom{f}{0}(P + B YR + B^2 XYP) + \binom{e}{1}\binom{f}{0}(B YP) + \binom{e}{0}\binom{f}{1}(R + B XP) + \binom{e}{1}\binom{f}{1} P.
\]
From `co-scientist-brief.md`, for any sequence \(F\) at level \(n\) and \(G(bk+f) = \binom{f}{s} F(k)\) (\(s \in \{0,1\}\)), iterated strict prefix sums satisfy \((Y^j G)(bq+f_0) = \sum_{i=0}^j c_i(b, j, s, f_0)(Y^i F)(q)\) for \(j \ge 1\) (and \(c_0(b, 0, s, f_0) = \binom{f_0}{s}\)), with leading coefficients \(c_j(b, j, 0, f_0) = b^j\) stated in the brief and \(c_j(b, j, 1, f_0) = \binom{b}{2} b^{j-1}\) deduced from its proof (see Section 2 for a pole-free derivation). Because \(X'\) and \(Y'\) act independently on the two coordinates and commute, every child jet \((X'^a Y'^c P')(bp+e_0, bq+f_0)\) and \((X'^a Y'^c R')(bp+e_0, bq+f_0)\) is a finite \(\mathbb{Z}\)-linear combination of parent jets \((X^u Y^v P)(p, q)\) and \((X^u Y^v R)(p, q)\) with \(u \le a+1\), \(v \le c+1\). Both the baseline recurrence and the lift hold unchanged at the top and left boundaries (\(p = 0\) or \(q = 0\)), where strict prefix sums over empty sets vanish.

Let \(\mathcal{J}_m = (\mathbb{Z}/m\mathbb{Z})^{\mathbb{N}^2 \times \{P, R\}}\) be the infinite-product jet space, and let \(\mathcal{F}_m = \bigoplus_{\mathbb{N}^2 \times \{P, R\}} \mathbb{Z}/m\mathbb{Z}\) be its finitely supported dual, the free \(\mathbb{Z}/m\mathbb{Z}\)-module on the formal coordinate functionals \(P_{a,c} = X^a Y^c P\) and \(R_{a,c} = X^a Y^c R\). The child updates define \(b^2\) coordinate- and level-independent linear maps \(M_{e,f}: \mathcal{J}_m \to \mathcal{J}_m\) whose dual pullbacks \(M_{e,f}^T\) act on \(\mathcal{F}_m\).

Because \(T_e = T_0 + e P\), a cell is locally blank if and only if \(P_{0,0} = 0\) and \(T_0 = R_{0,0} + B P_{1,0} = 0\). Define the **observability submodule** \(\mathcal{O}_{b,m} \subseteq \mathcal{F}_m\) as the smallest \(M_{e,f}^T\)-invariant \(\mathbb{Z}/m\mathbb{Z}\)-submodule containing \(P_{0,0}\) and \(T_0\). Because \(\mathbb{Z}/m\mathbb{Z}\) is self-injective (quasi-Frobenius), \(\mathrm{Hom}_{\mathbb{Z}/m\mathbb{Z}}(-, \mathbb{Z}/m\mathbb{Z})\) is exact, and the pairing \(\mathcal{J}_m \times \mathcal{F}_m \to \mathbb{Z}/m\mathbb{Z}\) yields a canonical isomorphism even when \(\mathcal{O}_{b,m}\) is infinitely generated:
\[
V_{b,m} \;=\; \mathrm{Hom}_{\mathbb{Z}/m\mathbb{Z}}(\mathcal{O}_{b,m}, \mathbb{Z}/m\mathbb{Z}) \;\cong\; \mathcal{J}_m / \mathcal{O}_{b,m}^\perp.
\]
Each \(M_{e,f}\) descends to \(V_{b,m}\), and a cell is a bubble modulo \(m\) if and only if its projected state in \(V_{b,m}\) is \(0\). The framed unit square starts at level \(0\) with \(P_{0,0} = R_{0,0} = 1\) and all higher jets \(0\).

#### Coprime Regimes and Mod-\(L\) vs. Mod-\(m\) Boundary Relaxations
When a prime \(L \mid m\) satisfies \(L \nmid b\):
- **Case \(L \mid (b - 1)\):** Since \(B \equiv 0 \pmod L\), \(\mathcal{O}_{b, L} = \mathrm{span}_{\mathbb{F}_L}(P_{0,0}, R_{0,0})\) is \(2\)-dimensional and the induced maps on \(V_{b, L} \cong \mathbb{F}_L^2\) are invertible, so \((1, 1)\) never reaches \((0, 0)\).
- **Case \(L \nmid b(b - 1)\):** Since \(B b^j \in \mathbb{F}_L^\times\) for all \(j \ge 0\), \(\mathcal{O}_{b, L}\) is infinite-dimensional and contains all \(Y^j P_{0,0}\) and \(Y^j T_0\), forcing \(P(p, k) \equiv 0 \pmod L\) and \(T_0(p, k) \equiv 0 \pmod L\) for all \(k \le q\) on any mod-\(L\) bubble, contradicting \(h(p, 0) \not\equiv 0 \pmod L\).

*Scope of boundary relaxations:* When \(L \nmid b(b-1)\), relaxing the top-edge condition to \(h(p, 0) \equiv 0 \pmod L\) is **necessary** but not sufficient for a mod-\(L\) bubble, because \(\mathcal{O}_{b,L}\) also requires \(T_0(p, 0) \equiv 0 \pmod L\); for example, at \(b = 2, L = 3\), a single cell with \((h, v) = (0, 1) \pmod 3\) satisfies \(h(0, 0) \equiv 0\) yet maintains \(T_0 \equiv 1 \pmod 3\) at every level and produces no mod-\(3\) bubbles. By contrast, setting \((h, v) \equiv (0, 0) \pmod L\) (in either coprime case) produces a bubble **modulo \(L\)**, which is a bubble modulo \(m\) only when \(m = L\) or when the cell is simultaneously a bubble modulo every other prime-power factor of \(m\). For instance, at \((b, m, L) = (3, 6, 2)\) or \((3, 10, 2)\), \((h, v) = (2, 2)\) is a mod-\(2\) bubble but not a mod-\(6\) or mod-\(10\) bubble; at \((b, m, L) = (2, 15, 3)\), \((h, v) = (3, 3)\) is a mod-\(3\) bubble but not a mod-\(15\) bubble.

#### Coordinate-Aligned Triangular-Valuation Quotient \(A_{b, p^k}\) and Canonical Surjection \(A_{b, p^k} \twoheadrightarrow V_{b, p^k}\)
Now specialize to \(m = p^k\) with \(p \mid b\) and \(r = v_p(b) \ge 1\). Define the triangular valuation offsets
\[
d_P(a, c) = r\left(\binom{a}{2} + \binom{c}{2}\right), \qquad d_R(a, c) = r\left(\binom{a+1}{2} + \binom{c}{2}\right) = d_P(a+1, c),
\]
the corresponding precision profile \(w_P(a, c) = \max(0, k - d_P(a, c))\), \(w_R(a, c) = \max(0, k - d_R(a, c))\), and the coordinate-aligned finite abelian \(p\)-group
\[
A_{b, p^k} \;=\; \bigoplus_{a, c \ge 0} \left(\mathbb{Z}/p^{w_P(a, c)}\mathbb{Z} \;\oplus\; \mathbb{Z}/p^{w_R(a, c)}\mathbb{Z}\right),
\]
dual to the coordinate-aligned submodule \(\mathcal{A}^*_{b, p^k} = \bigoplus_{w_P > 0} p^{d_P(a,c)}(\mathbb{Z}/p^k\mathbb{Z}) P_{a,c} \oplus \bigoplus_{w_R > 0} p^{d_R(a,c)}(\mathbb{Z}/p^k\mathbb{Z}) R_{a,c} \subseteq \mathcal{F}_{p^k}\).

**Proposition (Unified Finite Quotients).** *For every \(b \ge 2\), prime \(p \mid b\) with \(r = v_p(b) \ge 1\), and \(k \ge 1\):*
1. *(Unconditional closure.) \(\mathcal{A}^*_{b, p^k}\) is \(M_{e_0, f_0}^T\)-invariant, and hence \(A_{b, p^k}\) is closed under all \(b^2\) maps \(M_{e_0, f_0}\). Proof:* By \(d_R(u, v) = d_P(u+1, v)\), a term in \(M_{e_0, f_0}^T(R_{a, c})\) or \(M_{e_0, f_0}^T(P_{a, c})\) increases \(d\) only when a coordinate index shifts by \(+1\) along an axis—specifically \(R_{u,v}\) and \(P_{u+1, v}\) in \(R'_{a,c}\) (where \(d_P(u+1,v) = d_R(u,v) \le d_R(a,c)\) for all \(u \le a, v \le c\), requiring no valuation gain), or \(B R_{u,v+1}\), \(B^2 P_{u+1, v+1}\), \(e B P_{u, v+1}\), and \(f(R_{u,v} + B P_{u+1,v})\) in \(P'_{a,c}\). Along each shifted axis, the term carries \(s = 0\) (never \(s = 1\)). For any non-leading index \(u \le a - 1\), \(\binom{u+1}{2} \le \binom{a}{2}\), so the required valuation gain along that axis is \(\le 0\) and holds automatically from \(c_u \in \mathbb{Z}\). For the leading index \(u = a\), the required gain is \(r(\binom{a+1}{2} - \binom{a}{2}) = ra\), which is matched identically by \(v_p(c_a(b, a, 0, e_0)) = v_p(b^a) = ra\) (and symmetrically \(rc = v_p(b^c)\) along \(y\)). Because \(x\)- and \(y\)-shifts decouple additively in \(d_P\) and \(d_R\), every generator \(p^{d_P(a,c)} P_{a,c}\) and \(p^{d_R(a,c)} R_{a,c}\) maps back into \(\mathcal{A}^*_{b, p^k}\). *(Note: coordinate-aligned minimality—the property that lowering any single coordinate's precision \(w_P(a,c)\) or \(w_R(a,c)\) by \(1\) breaks \(M_{e,f}\)-closure of the quotient—is subtler when \(b \equiv 2 \pmod 4\), because \(v_2(\binom{b}{2}) = 0\) allows \(s = 1\) terms to enter at the same \(2\)-adic valuation as \(s = 0\) terms and potentially cancel; coordinate-aligned minimality has been verified symbolically for prime-power and composite bases up to \(k = 16\).)*
2. *(Canonical surjection.) Because \(\mathcal{A}^*_{b, p^k}\) is \(M_{e,f}^T\)-invariant and contains \(P_{0,0}\) and \(T_0 = R_{0,0} + B P_{1,0}\), there is an unconditional inclusion \(\mathcal{O}_{b, p^k} \subseteq \mathcal{A}^*_{b, p^k} \subseteq \mathcal{F}_{p^k}\) and hence a canonical \(M_{e,f}\)-equivariant surjection*
   \[
   \mathcal{J}_{p^k} \;\twoheadrightarrow\; A_{b, p^k} \;\twoheadrightarrow\; V_{b, p^k} \;=\; \mathcal{J}_{p^k} / \mathcal{O}_{b, p^k}^\perp,
   \]
   *whose kernel is precisely the **bubble subgroup** \(\mathcal{B}_{b, p^k} = \mathcal{O}_{b, p^k}^\perp / (\mathcal{A}^*_{b, p^k})^\perp \subseteq A_{b, p^k}\), the maximal \(M_{e,f}\)-invariant subgroup of locally blank states in \(A_{b, p^k}\).*
3. *(Asymptotic size bounds.) By submodule monotonicity for finite abelian \(p\)-groups, the Smith normal form invariant factors \(p^{\lambda_1} \ge \dots \ge p^{\lambda_s}\) of \(\mathcal{O}_{b, p^k}\) are dominated term-by-term by the sorted positive values \(p^{\mu_1} \ge \dots \ge p^{\mu_{N_k}}\) of \(\{p^{w_P(a,c)}, p^{w_R(a,c)}\}\) inside the quarter-disk \(\binom{a}{2} + \binom{c}{2} < k/r\). Consequently, as \(k \to \infty\),*
   \[
   s(\mathcal{O}_{b, p^k}) \;\le\; N_k \;\sim\; \frac{\pi k}{r}, \qquad \log_p |V_{b, p^k}| \;\le\; \log_p |A_{b, p^k}| \;\sim\; \frac{\pi k^2}{2r}.
   \]
4. *(Elementary abelian projection kernels.) For every \(k \ge 1\), the kernel of the canonical projection \(\pi_k: A_{b, p^k} \to A_{b, p^{k-1}}\) is an elementary abelian \(p\)-group \(K_k = \ker(\pi_k) = A_{b, p^k}[p] \cong \mathbb{F}_p^{N_k}\), and likewise \(\widetilde{K}_k = \ker(V_{b, p^k} \to V_{b, p^{k-1}}) = V_{b, p^k}[p]\) is the elementary abelian \(p\)-torsion subgroup of \(V_{b, p^k}\), with canonical dual \(\mathrm{Hom}(\widetilde{K}_k, \mathbb{F}_p) \cong \mathcal{O}_{b, p^k} / p\mathcal{O}_{b, p^k}\).*

This exact surjection \(V_{b, p^k} \cong A_{b, p^k}/\mathcal{B}_{b, p^k}\) unifies two complementary tools: \(A_{b, p^k}\) provides explicit closed-form coordinates, uniform elementary abelian projection kernels \(K_k \cong \mathbb{F}_p^{N_k}\), and sharp asymptotic size bounds, while \(V_{b, p^k}\) quotients out the unobservable bubble subgroup \(\mathcal{B}_{b, p^k}\) (for example, \(|\mathcal{B}_{2,4}| = 4\), \(|\mathcal{B}_{2,8}| = 32\), \(|\mathcal{B}_{3,3}| = 9\)) so that \(0 \in V_{b, p^k}\) is the unique bubble state.

#### Exact Consequences: Rationality, \(2\)D \(b\)-Automaticity, and Multigraph GD-IFS Dimension
Whenever \(\mathrm{rad}(m) \mid b\), unconditional finiteness of \(A_{b, m} \twoheadrightarrow V_{b, m}\) yields three structural consequences:
1. **\(2\)D \([b, b]\)-automaticity:** The finite-state closure on \(A_{b, m}\) defines a deterministic top-down linear tree automaton generating the level-\(n\) arrays \((P, R) \pmod m\) from the framed root, placing them in the class of multidimensional \([b, b]\)-automatic sequences with finite \([b, b]\)-kernels (Salon 1987; Allouche and Shallit 2003).
2. **Exact rationality of bubble shares:** Choosing a uniformly random point in \([0, 1]^2\) induces a finite-state Markov chain on the reachable states of \(V_{b,m}\) with transition probabilities \(1/b^2\). The Lebesgue measure \(\mu(b, m)\) of the union of all bubbles equals the absorption probability into \(\{0\}\), which solves a finite linear system over \(\mathbb{Q}\) and is therefore strictly rational.
3. **Hausdorff dimension of the non-bubble fractal:** When \(\{0\}\) is the unique absorbing strongly connected component (SCC) of \(V_{b,m}\), defining the compact non-bubble fractal by deleting *open* bubble cells realizes it literally as the limit set of a graph-directed iterated function system (GD-IFS) on the reachable transient subgraph \(V_{b,m} \setminus \{0\}\) with similarity contraction ratio \(1/b\) along every directed edge. Two technical prerequisites hold automatically:
   - *No sinks:* Because \(b \ge 2\), both \(e, f \in \{0, 1\}\) exist, and the baseline update satisfies the depth-\(1\) pullback identities
     \[
     T_e = M_{e, 1}^T(P_{0,0}) - M_{e, 0}^T(P_{0,0}), \qquad P_{0,0} = T_1 - T_0.
     \]
     Thus the depth-\(0\) generators \(P_{0,0}\) and \(T_0\) themselves lie in \(\sum_{e, f} M_{e,f}^T(\mathcal{O}_{b,m})\). Consequently, if \(M_{e,f}(u) = 0\) in \(V_{b,m}\) for all \(e, f\), then \(u\) annihilates every pullback of \(\mathcal{O}_{b,m}\) including \(P_{0,0}\) and \(T_0\), forcing \(u \in \mathcal{O}_{b,m}^\perp\), i.e., \(u = 0\).
   - *Directed multigraph GD-OSC:* The transient adjacency matrix \(A_{\mathrm{trans}}\) encodes a directed multigraph whose parallel edges carry distinct base-\(b\) labels \((e, f)\) corresponding to subsquares with disjoint interiors. Using the open unit square \((0, 1)^2\) at each vertex, the directed-multigraph extension of Mauldin and Williams (1988) (see Mauldin and Urbański 2003; Ghenciu, Munday, and Roy 2015) verifies the graph-directed open set condition unconditionally, giving Hausdorff dimension \(\dim_H = \log_b(\rho(A_{\mathrm{trans}}))\). (If one instead deletes *closed* bubble cells, the two sets differ by at most a countable union of \(1\)-dimensional base-\(b\) grid segments, so the Hausdorff dimension is identical whenever \(\log_b(\rho(A_{\mathrm{trans}})) > 1\).)

---

### 2. Bivariate Mahler–Cartier Equivalence and Profinite \(\mathbb{Z}_p\)-Dynamics

#### Exact Matrix Mahler Equation and Cartier Operator Intertwining in \(\mathbb{Z}[[x,y]]^2\)
Extending the level-\(0\) framed cell by \(0\) outside \((0, 0)\) to the infinite quadrant \(\mathbb{N}^2\), let \(F_n(x, y) = \sum_{p,q \ge 0} (P_n(p,q), R_n(p,q))^T x^p y^q \in \mathbb{Z}[[x, y]]^2\) with \(F_0(x, y) = (1, 1)^T\). Because \((1 - x)\) and \((1 - y)\) are units in \(\mathbb{Z}[[x, y]]\), summing over \(0 \le e, f < b\) yields an exact \(2 \times 2\) matrix Mahler functional equation in \(\mathbb{Z}[[x, y]]^2\) with no poles:
\[
F_{n+1}(x, y) = A(x, y) F_n(x^b, y^b), \qquad A(x, y) = [b]_x [b]_y \begin{pmatrix} 1 & \frac{y[b-1]_y}{(1-y)[b]_y} \\ 0 & 1 \end{pmatrix} \begin{pmatrix} 1 & 0 \\ \frac{x[b-1]_x}{(1-x)[b]_x} & 1 \end{pmatrix}, \qquad [k]_x = \frac{1-x^k}{1-x}.
\]
Because \(A(x, y) \equiv I_2 \pmod{(x, y)}\), induction gives \(F_{n+1}(x, y) - F_n(x, y) \in (x^{b^n}, y^{b^n})\mathbb{Z}[[x, y]]^2\); hence each level-\(n\) grid embeds unchanged as the top-left \(b^n \times b^n\) corner of level \(n + 1\), and \(F_n(x, y)\) converges in the \((x, y)\)-adic topology to a unique formal power-series fixed point \(F_\infty(x, y) = (P_\infty(x, y), R_\infty(x, y))^T = A(x, y) F_\infty(x^b, y^b)\) agreeing with every level-\(n\) grid modulo \((x^{b^n}, y^{b^n})\).

Define the bivariate base-\(b\) Cartier (section) operator \(\Lambda_{e_0, f_0}: \mathbb{Z}[[x, y]] \to \mathbb{Z}[[x, y]]\) by
\[
\Lambda_{e_0, f_0}\!\left(\sum_{p, q \ge 0} c_{p,q} x^p y^q\right) = \sum_{p, q \ge 0} c_{bp+e_0,\, bq+f_0}\, x^p y^q.
\]
Using \(\Lambda_{e_0, f_0}(g(x,y) h(x^b, y^b)) = \Lambda_{e_0, f_0}(g(x,y)) h(x,y)\) and the exact identity \(\frac{1}{1-x} = \frac{[b]_x}{1-x^b}\) in \(\mathbb{Z}[[x]]\), pulling \((1-x^b)^{-j}\) out of the \(1\)D Cartier operator \(\Lambda_{f_0}\) gives, for \(Q_s(x) = \sum_{f=0}^{b-1} \binom{f}{s} x^f\) (\(s \in \{0, 1\}\)) and all \(j \ge 0\):
\[
\Lambda_{f_0}\!\left(\left(\frac{x}{1-x}\right)^j Q_s(x)\right) \;=\; \frac{\Lambda_{f_0}\!\left(x^j [b]_x^j Q_s(x)\right)}{(1 - x)^j} \;=\; \sum_{i=0}^{j} c_i(b, j, s, f_0) \left(\frac{x}{1-x}\right)^i.
\]
This establishes two exact facts directly in \(\mathbb{Z}[[x,y]]\) without crossing any poles at \(x = 1\) or \(y = 1\):
1. **Operator intertwining:** Let \(\mathrm{ev}_n: \mathcal{F}_{\mathbb{Z}} \to \mathbb{Z}[[x, y]]\) be the \(\mathbb{Z}\)-linear evaluation map sending \(P_{a,c} \mapsto (\frac{x}{1-x})^a (\frac{y}{1-y})^c P_n(x, y)\) and \(R_{a,c} \mapsto (\frac{x}{1-x})^a (\frac{y}{1-y})^c R_n(x, y)\), with limit \(\mathrm{ev}_\infty\) defined via \(F_\infty(x, y)\). Then for every \(n \ge 0\) and every \(0 \le e_0, f_0 < b\),
   \[
   \Lambda_{e_0, f_0} \circ \mathrm{ev}_{n+1} \;=\; \mathrm{ev}_n \circ M_{e_0, f_0}^T, \qquad \Lambda_{e_0, f_0} \circ \mathrm{ev}_\infty \;=\; \mathrm{ev}_\infty \circ M_{e_0, f_0}^T.
   \]
   Thus \(\Lambda_{e_0, f_0}\) preserves the image \(\mathrm{ev}_\infty(\mathcal{F}_{\mathbb{Z}}) \subseteq \mathbb{Z}[[x, y]]\) (without requiring freeness of that image), and its action on the jet generators is governed by \(M_{e_0, f_0}^T\).
2. **Pole-free derivation of \(c_j(b, j, s, f_0)\):** Clearing \((1-x)^j\) gives the polynomial identity \(\Lambda_{f_0}(x^j [b]_x^j Q_s(x)) = \sum_{i=0}^j c_i(b, j, s, f_0)\, x^i (1-x)^{j-i} \in \mathbb{Z}[x]\). Evaluating at \(x = 1\) and using \(x^j [b]_x^j Q_s(x) \equiv b^{j-1} Q_s(1) [b]_x \pmod{x^b - 1}\) for \(j \ge 1\) immediately yields
   \[
   c_j(b, j, s, f_0) \;=\; b^{j-1} Q_s(1) \;=\; b^{j-1} \binom{b}{s + 1}.
   \]

*Scope relative to Denef–Lipshitz and Rowland–Yassawi:* Established Cartier-operator automaticity theorems (Denef and Lipshitz 1987; Rowland and Yassawi 2015, 2017, 2024) prove \(p\)-automaticity modulo \(p^k\) and construct profinite \(p\)-automata for **algebraic** power series (or diagonals of rational functions) in a **prime base \(p\)**. [cite: 159, 356] Here, \(F_\infty(x, y)\) is instead a bivariate **\(b\)-Mahler series**, and the jet-space truncation operates for arbitrary **composite bases \(b\)** whenever \(\mathrm{rad}(m) \mid b\). Conversely, when \(L \mid m\) satisfies \(L \nmid b\), \(b\) is a unit modulo \(L\), so \(\Lambda_{e_0, f_0}\) does not contract the \((1-x)^{-a}(1-y)^{-c}\) filtration modulo \(L\), explaining why automaticity methods do not yield the coprime no-bubble theorem.

#### General Rings, the \(\mathrm{Ext}^1\) Duality Obstruction, and the Profinite \(\mathbb{Z}_p\)-Limit
Because the matrices \(M_{e,f}\) have integer entries, \(M_{e,f}\) acts on \(\mathcal{J}_R\) and descends to \(\mathcal{J}_R / \mathcal{O}_{b,R}^\perp\) over any commutative ring \(R\). However, the isomorphism \(\mathcal{J}_R / \mathcal{O}_{b,R}^\perp \cong \mathrm{Hom}_R(\mathcal{O}_{b,R}, R)\) requires self-injectivity of \(R\) (which holds for \(\mathbb{Z}/m\mathbb{Z}\)). Over a non-self-injective ring such as \(R = \mathbb{Z}\) or \(\mathbb{Z}_p\), the cokernel of \(\mathcal{J}_R / \mathcal{O}_{b,R}^\perp \hookrightarrow \mathrm{Hom}_R(\mathcal{O}_{b,R}, R)\) is \(\mathrm{Ext}^1_R(\mathcal{F}_R / \mathcal{O}_{b,R}, R)\), which is nonzero at \(b = 2\) because \(\mathcal{F}_R / \mathcal{O}_{2,R}\) carries \(2\)-torsion (already reflected in the order-\(2\) summands of \(\mathcal{O}_{2,4}\)).

Accordingly, the canonical \(p\)-adic dynamical object is the **profinite inverse limit**
\[
\widehat{A}_{b, p} = \varprojlim_k A_{b, p^k} \;\twoheadrightarrow\; \widehat{V}_{b, p} = \varprojlim_k V_{b, p^k},
\]
a compact profinite \(\mathbb{Z}_p\)-module acted on continuously by \(\widehat{M}_{e,f}\). For the framed unit square, hitting \(0 \in \widehat{V}_{p, p}\) at a finite level would produce a \(\mathbb{Z}\)-bubble and contradict the coprime no-bubble theorem modulo any prime \(L \nmid p\), so finite-level \(\mathbb{Z}_p\)-bubbles have measure \(0\); by contrast, the measure of points converging to \(0\) in the profinite topology is the non-increasing limit \(\lim_{k \to \infty} \mu(p, p^k)\).

---

### 3. Verified Finite-Level Invariants, Exact Proof of \(17/40\), and the Carry-Cocycle Reduction

#### Verified Finite-State Invariants Across \((b, m)\)
Direct symbolic computation of \(\mathcal{O}_{b,m}\) (via Howell/Smith normal form), construction of \(A_{b,m}\) and \(V_{b,m}\), breadth-first reachability from the framed root, Tarjan SCC decomposition, and SCC-level spectral-radius / rational absorption solves yield the following verified table:

| \((b, m)\) | \(\log_p |A_{b,m}|\) / \(\log_p |V_{b,m}|\) | Reachable in \(A_{b,m}\) / \(V_{b,m}\) | Closed SCCs in \(V_{b,m}\) | Bubble share \(\mu(b, m)\) | Transient \(\rho\) / \(\dim_H\) |
| :--- | :---: | :---: | :---: | :---: | :---: |
| \((2, 2)\) | \(6\) / \(6\) | \(35\) / \(35\) | \((1, \text{bubble})\) | \(1\) (exact) | \(3.84937692\dots\) / \(1.94462494\dots\) |
| \((2, 4)\) | \(19\) / \(17\) | \(3{,}503\) / \(3{,}444\) | \((1, \text{bubble})\) | \(1\) (exact) | \(3.84937692\dots\) / \(1.94462494\dots\) |
| \((2, 8)\) | \(34\) / \(29\) | \(743{,}748\) / \(739{,}032\) | \((1, \text{bubble})\), \((151, \text{trap})\) | \(17/40\) (exact) | Non-bubble measure \(23/40\) |
| \((3, 3)\) | \(6\) / \(4\) | \(113\) / \(65\) | \((1, \text{bubble})\) | \(1\) (exact) | \(8.34003745\dots\) / \(1.93067903\dots\) |
| \((3, 9)\) | \(19\) / \(14\) | \(46{,}943\) / \(25{,}909\) | \((1, \text{bubble})\) | \(1\) (exact) | \(8.34003745\dots\) / \(1.93067903\dots\) |
| \((3, 27)\) | \(34\) / — | — / — | \((1, \text{bubble})\) in \(\ker(\pi_3)\) | \(1\) (exact) | — |
| \((5, 5)\) | \(6\) / \(4\) | — / \(625\) | \((1, \text{bubble})\) | \(1\) (exact) | \(24.36950163\dots\) / \(1.98412899\dots\) |
| \((6, 4)\) | \(19\) / — | \(54{,}016\) / — | \(3\) reachable bubbles in \(A_{6,4}\) | \(1\) (exact) | — |

*(Note on \((3, 27)\): exhaustive Tarjan SCC analysis over all \(3^{12} = 531{,}441\) states of \(\ker(V_{3,27} \to V_{3,9})\) confirms a unique closed SCC \(\{0\}\); combined with \(\mu(3, 9) = 1\), this proves \(\mu(3, 27) = 1\).)*

Five structural phenomena emerge from these computations and the kernel-extension algebra:

1. **General even-\(b\) valuation drop:** For every even base \(b \ge 2\) and \(2 \mid m\), \(v_2(\binom{b}{2}) = v_2(b) - 1 < v_2(b)\), whereas for every odd prime \(p \mid b\), \(v_p(\binom{b}{2}) = v_p(b)\). Thus \(s = 1\) linear child-index terms survive at lower precision whenever \(2 \mid \gcd(b, m)\), expanding \(\mathcal{O}_{2, 2}\) to \(6\) generators (versus \(4\) generators \(P, T_0, YP, YT_0\) for \(\mathcal{O}_{3,3}\) and \(\mathcal{O}_{5,5}\), where \(\mathcal{B}_{3,3} = \mathrm{span}_{\mathbb{F}_3}\{e_R + e_{XP}, e_{YR} + e_{XYP}\}\) is \(2\)-dimensional).
2. **Conant's gasket dimension, \(p\)-adic filtration Jordan blocks, and infinite Hausdorff measure:** For the baseline Conant gasket \((2, 2)\), the exact GD-IFS Hausdorff dimension \(\log_2(\rho) \approx 1.9446249429\) has \(\rho \approx 3.8493769207\) matching the square of the dominant root of Colin Barker's conjectured OEIS A328078 half-generation generating-function denominator \(1 - x - 2x^2 + 2x^3 - 4x^4 + 4x^6 - 4x^7\). Passing from \(V_{b, p}\) to \(V_{b, p^k}\) (\(k \ge 2\)) when \(\mu(b, p^k) = 1\) exposes a general algebraic phenomenon driven by the linearity of \(M_{e,f}\):
   - For any finite-to-one deterministic graph factor map \(\pi: V_{b, p^2} \twoheadrightarrow V_{b, p}\) with identical edge labels \((e, f)\), the fiber over any nonzero mod-\(p\) SCC automatically has relative spectral radius \(1\); thus \(\rho(A_{\mathrm{trans}}(b, p^2)) = \rho(A_{\mathrm{trans}}(b, p))\) holds if and only if \(\ker(\pi) \setminus \{0\}\) has spectral radius at most \(\rho(A_{\mathrm{trans}}(b, p))\). Exact Tarjan SCC decomposition and sparse eigenvalue computation confirm this spectral invariance at both \((2, 4)\) (\(\rho \approx 3.8493769207\)) and \((3, 9)\) (\(\rho \approx 8.3400374506\), \(\dim_H \approx 1.9306790291\)).
   - Whenever the generators of \(\mathcal{O}_{b, p}\) lift to full precision \(p^k\) in \(\mathcal{O}_{b, p^k}\), the \(p\)-adic filtration \(V_{b, p^k} \supset p V_{b, p^k} \supset \dots \supset p^{k-1} V_{b, p^k}\) embeds \(M_{e,f}\)-invariant copies of \(V_{b, p}\) inside each successive kernel layer (in particular, \(p V_{b, p^2} \subseteq \ker(V_{b, p^2} \to V_{b, p})\)). Because \(\mu(b, p) = 1\), paths from the upstream maximal-spectral-radius SCC in \(V_{b, p^2} \setminus \ker(\pi)\) necessarily enter \(\ker(\pi)\). Whenever those transitions reach the maximal SCC inside the embedded copy \(p V_{b, p^2} \setminus \{0\}\), the adjacency matrix \(A_{\mathrm{trans}}(b, p^2)\) develops a size-\(2\) Jordan block at \(\rho(b, p)\). By Mauldin and Williams (1988), a chain of \(k\) linked SCCs attaining the maximal spectral radius \(\rho\) leaves the Hausdorff dimension unchanged at \(\log_b(\rho)\) but forces the \(\dim_H\)-dimensional Hausdorff measure \(\mathcal{H}^{\dim_H}\) of the non-bubble fractal to be **infinite** (in contrast to irreducible GD-IFSs such as \((2, 2)\) and \((3, 3)\), where \(\mathcal{H}^{\dim_H}\) is positive and finite). This size-\(2\) Jordan block is verified at \((3, 9)\); the same \(p\)-adic filtration mechanism predicts a size-\(2\) Jordan block at \((2, 4)\) (where \(2 V_{2, 4}\) is already known to contain \(42\) reachable states) and a size-\(3\) Jordan block along \(V_{3, 27} \supset 3 V_{3, 27} \supset 9 V_{3, 27}\) at \((3, 27)\), pending direct reachability checks of the maximal SCC inside \(2 V_{2, 4} \setminus \{0\}\) and \(9 V_{3, 27} \setminus \{0\}\).
3. **Exact \(\mathbb{F}_2\)-cocycle proof of \(17/40\) at \((2, 8)\) and complete proof of the brief's mod-\(2\) rule:**
   - Algebraically, \(\mathcal{O}_{2,8} \cong (\mathbb{Z}/8\mathbb{Z})^6 \oplus (\mathbb{Z}/4\mathbb{Z})^5 \oplus (\mathbb{Z}/2\mathbb{Z})\), and its \(2\)-torsion kernel \(\widetilde{K}_3 = \ker(V_{2,8} \to V_{2,4}) = V_{2,8}[2]\) has size \(2^{12} = 4{,}096\) (corresponding to \(K_3 \cong \mathbb{F}_2^{15}\) in \(A_{2,8}\), where \(X^2 Y^2 P \pmod 2\) and \(X Y^2 R \pmod 2\) first activate).
   - On \(K_3\), all four child maps satisfy \((X Y^2 R)' = 0\) and \((X^2 Y^2 P)' = X^2 Y^2 P + X Y^2 R \pmod 2\), making \(\Phi' = 4(X^2 Y^2 P + X Y^2 R) \pmod 8\) (equivalently \(\Phi = 4(X+1) Y^2 T_0 \pmod 8\) on \(\widetilde{K}_3\)) the **unique** nonzero \(M_{e,f}\)-invariant linear functional on \(\widetilde{K}_3\).
   - *Exhaustive computation* over all \(4{,}096\) states of \(\widetilde{K}_3\) (and \(32{,}768\) states of \(K_3\)) establishes that \(\widetilde{K}_3\) has exactly two closed SCCs—\(\{0\}\) (size \(1\), \(\Phi = 0\)) and a non-bubble trap (size \(151\), \(\Phi = 4\))—and that the basin of attraction of \(\{0\}\) in \(\widetilde{K}_3\) is identically \(\ker \Phi\).
   - Globally on \(V_{2,8}\), the pullback increment \(\delta_{e,f} = M_{e,f}^T(\Phi) - \Phi \pmod 8\) factors through \(\pi_3: V_{2,8} \twoheadrightarrow V_{2,4}\) (note representative dependence: \(\Phi\) and \(\Phi'\) differ by \(4 Y^2 T_0 \in 2\mathcal{O}_{2,8}\) globally, so \(M_{1,0}^T(\Phi) - \Phi \equiv 0 \pmod 8\) whereas \(M_{0,0}^T(\Phi') - \Phi' \equiv 0 \pmod 8\); in \(A_{2,8}\), \(\Phi'\) yields the exact group-homomorphic quotient \(A_{2,4} \times \mathbb{F}_2\) with \(7{,}006\) reachable states). Exact rational linear solving of the resulting signed cocycle system on \(V_{2,4} \times \mathbb{F}_2\) yields \(\mu(2, 8) = 17/40\) identically (with the signed expectation \(z(s) = \mathbb{E}[(-1)^{\Phi_\tau} \mid s]\) taking \(13\) distinct rational values with denominators dividing \(20\), though forward partition-refinement lumping of \(V_{2,4}\) still requires \(1{,}694\) classes).
   - *Proof of the brief's empirical mod-\(2\) rule:* In \(V_{2,4}\), requiring all visible coordinates to be even defines the \(64\)-state subgroup \(S = 2 V_{2,4} \subseteq V_{2,4}\) (\(42\) reachable states, whose only element in \(\pi_3(\widetilde{K}_3) = \{0\}\) is \(0\)). Because \(S\) is forward-invariant under all four \(M_{e,f}\) and annihilates all four cocycle increments \(\delta_{e,f}\), \(\Phi\) is already conserved upon entering \(\pi_3^{-1}(S) \subseteq V_{2,8}\) (before reaching \(\widetilde{K}_3\)). On \(\pi_3^{-1}(S)\), \(\Phi = 4(X+1)Y^2 T_0 \pmod 8\) reduces to \(4(X^2 Y^2 P + X Y^2 R) \pmod 8\)—note that \(X Y^2 R \pmod 2\) is not visible in \(V_{2,4}\) since \(w_R(1, 2) = 0\) in \(A_{2,4}\). Requiring all other prefix sums of per-axis order at most \((2, 2)\) to be even additionally sets \(X Y^2 R \equiv 0 \pmod 2\) in \(V_{2,8}\), collapsing \(\Phi\) to \(4 X^2 Y^2 P \pmod 8\) and deciding every cell's fate solely by the parity of \(X^2 Y^2 P\).
4. **The \(b \equiv 2 \pmod 4\) selection rule, slicewise \(\mathbb{F}_2\) invariants, and the mod-\(8\) sign obstruction:**
   - For general \((b, p)\) with \(r = v_p(b)\), \(X^2 Y^2 P\) first activates in \(K_{2r+1} = \ker(A_{b, p^{2r+1}} \to A_{b, p^{2r}})\) with self-coupling coefficient \(B^2 c_1(b, 2, 0, e_0) c_1(b, 2, 0, f_0) \equiv B^2 \binom{b}{2}^2 \pmod p\). This is nonzero modulo \(p\) **if and only if \(p = 2\) and \(r = 1\), i.e., \(b \equiv 2 \pmod 4\)**.
   - Direct computation confirms \(0\) common \(1\)-eigenvectors on \(K_{2r+1}\) (and higher \(K_k\)) for \((3, 27)\), \((3, 81)\), \((5, 25)\), \((5, 125)\), \((4, 32)\), and \((6, 27)\), versus a \(1\)-dimensional common \(1\)-eigenspace spanned by \(\Phi = X Y^2 T_0 \pmod 2\) for both \((2, 8)\) and \((6, 8)\). For \((6, 8)\), exhaustive SCC analysis confirms that \(K_3(6, 8)\) splits cleanly into two closed SCCs (sizes \(1\) and \(768\)), and \(\Phi' - \Phi \pmod 2\) factors through \(V_{6, 4}\) (\(30{,}720\) reachable states) and vanishes on all \(3\) reachable bubble states of \(A_{6, 4}\). Preliminary Jacobi iteration on the \(54{,}016\)-state signed cocycle system over \(A_{6, 4}\) gives \(z(\text{root}) \approx 0.0327\) at residual \(2.12 \times 10^{-4}\), suggesting \(\mu(6, 8) \approx 0.5163\) (uncertified until verified by an exact multi-modular \(\mathbb{Q}\)-solve or preconditioned Krylov method).
   - **Verified slicewise \(\mathbb{F}_2\) invariants at \(b = 2\) (\(k = 3, 4, 5, 6\)):** Computing the common left \(1\)-eigenspace of \(M_{e,f}|_{K_k}\) over \(\mathbb{F}_2\) on each \(2\)-torsion kernel slice \(K_k = \ker(A_{2, 2^k} \to A_{2, 2^{k-1}})\) yields \(\dim = 1\) for every \(k \in \{3, 4, 5, 6\}\):
     * \(k = 3\) (\(N_3 = 15\)): \(R_{1,2}^{[1]} + P_{2,2}^{[1]}\) (i.e., \(X Y^2 T_0 \pmod 2\)), which descends to the unique invariant on \(\widetilde{K}_3\).
     * \(k = 4\) (\(N_4 = 22\)): \(R_{1,2}^{[2]} + P_{2,2}^{[2]}\) (the \(2^1\)-bit of \(X Y^2 T_0\)), which descends to the unique invariant on \(\widetilde{K}_4\). Exhaustive Tarjan SCC analysis over all \(2^{17} = 131{,}072\) states of \(\widetilde{K}_4 = \ker(V_{2,16} \to V_{2,8})\) confirms exactly two closed SCCs (sizes \(1\) and \(151\)) and \(0\) intermediate-probability states.
     * \(k = 5\) (\(N_5 = 26\)): \(R_{1,2}^{[3]} + P_{2,2}^{[3]} + R_{1,3}^{[1]} + R_{2,2}^{[1]} + P_{2,3}^{[1]} + P_{3,2}^{[1]}\) on \(K_5\).
     * \(k = 6\) (\(N_6 = 26\)): the exact same \(6\) coordinates shifted up by one bit on \(K_6\).
     *(Duality caveat for \(k = 5, 6\): the \(1\)-dimensional eigenspace calculations at \(k = 5, 6\) were performed on \(K_k \subseteq A_{2, 2^k}\) rather than directly on \(\widetilde{K}_k \subseteq V_{2, 2^k}\). Applying the Snake Lemma to the surjection of short exact sequences \(0 \to \mathcal{B}_{2, 2^k} \to A_{2, 2^k} \to V_{2, 2^k} \to 0\) onto level \(k - 1\) yields*
     \[
     0 \to K_k \cap \mathcal{B}_{2, 2^k} \to K_k \to \widetilde{K}_k \to \mathrm{coker}\!\left(\pi_k: \mathcal{B}_{2, 2^k} \to \mathcal{B}_{2, 2^{k-1}}\right) \to 0.
     \]
     *Descending an invariant from \(K_k\) to \(\widetilde{K}_k\) therefore requires checking both the kernel \(K_k \cap \mathcal{B}_{2, 2^k}\) and the cokernel \(\mathrm{coker}(\pi_k: \mathcal{B}_{2, 2^k} \to \mathcal{B}_{2, 2^{k-1}})\), or equivalently computing the common \(1\)-eigenspace directly on \(\widetilde{K}_5, \widetilde{K}_6\) via the canonical dual \(\mathrm{Hom}(\widetilde{K}_k, \mathbb{F}_2) \cong \mathcal{O}_{2, 2^k}/2\mathcal{O}_{2, 2^k}\).)
   - **The mod-\(8\) sign obstruction to linear \(2\)-adic lifting:** Although each isolated bit-plane slice \(K_k\) carries a unique \(\mathbb{F}_2\)-invariant linear functional, this family fails to lift to a \(\mathbb{Z}/4\mathbb{Z}\)- or \(\mathbb{Z}_2\)-invariant linear functional across adjacent slices. In the exact integer expansion of \(P'_{2,2} = (X^2 Y^2 P)'\), the self-coupling coefficient of \(P_{2,2}\) is \(16 + (2e_0 + 3)(2f_0 + 3)\), which evaluates to \(25 \equiv +1 \pmod 8\) at \((0, 0)\) and \(41 \equiv +1 \pmod 8\) at \((1, 1)\), but \(31 \equiv -1 \pmod 8\) at the off-diagonal children \((0, 1)\) and \((1, 0)\). This \(\pm 1 \pmod 8\) diagonal sign flip is invisible modulo \(2\) on each \(2\)-torsion slice \(K_k\), yet introduces a \(2 \pmod 4\) discrepancy across children; exact \(\mathbb{F}_2\) rank tests on the full linear system (accounting for all off-diagonal couplings) confirm that no \(M_{e,f}\)-invariant \(\mathbb{Z}/4\mathbb{Z}\)-valued linear functional lifting \(X Y^2 T_0 \pmod 2\) exists on \(\ker(A_{2, 2^k} \to A_{2, 4})\) for \(k = 4, 5, 6\).
5. **Exact set-theoretic carry-cocycle reduction on \(V_{2, 2^{k-1}}\) and unconditional dual evaluation on \(A_{2, 2^k}\):** Even when a slicewise invariant \(\Phi_k: \widetilde{K}_k \to \mathbb{F}_2\) on \(\widetilde{K}_k = \ker(\pi_k: V_{2, 2^k} \to V_{2, 2^{k-1}}) = V_{2, 2^k}[2]\) does not lift to a group homomorphism on \(V_{2, 2^k}\), the dynamics still factors cleanly over \(V_{2, 2^{k-1}}\). Choose any set-theoretic section \(\sigma: V_{2, 2^{k-1}} \to V_{2, 2^k}\) satisfying \(\pi_k \circ \sigma = \mathrm{id}\) and \(\sigma(0) = 0\) (and, if desired, \(\sigma(r_{k-1}) = r_k\) on the framed root). Every \(x \in V_{2, 2^k}\) decomposes uniquely as \(x = \sigma(s) + w\) with \(s = \pi_k(x) \in V_{2, 2^{k-1}}\) and \(w \in \widetilde{K}_k\). Because \(M_{e,f}\) is a group homomorphism commuting with \(\pi_k\),
   \[
   M_{e,f}\bigl(\sigma(s) + w\bigr) \;=\; \sigma\bigl(M_{e,f}(s)\bigr) + \gamma^{(k)}_{e,f}(s) + M_{e,f}(w),
   \]
   where the \(\widetilde{K}_k\)-valued **carry cocycle**
   \[
   \gamma^{(k)}_{e,f}(s) \;=\; M_{e,f}\bigl(\sigma(s)\bigr) - \sigma\bigl(M_{e,f}(s)\bigr) \;\in\; \widetilde{K}_k
   \]
   depends solely on \(s \in V_{2, 2^{k-1}}\). For any \(M_{e,f}\)-invariant \(\mathbb{F}_2\)-linear functional \(\Phi_k: \widetilde{K}_k \to \mathbb{F}_2\), the lifted observable \(\widetilde{\Phi}_k(\sigma(s) + w) = \Phi_k(w) \in \mathbb{F}_2\) therefore satisfies
   \[
   \widetilde{\Phi}_k\bigl(M_{e,f}(\sigma(s) + w)\bigr) \;=\; \widetilde{\Phi}_k\bigl(\sigma(s) + w\bigr) + \delta^{(k)}_{e,f}(s) \pmod 2, \qquad \delta^{(k)}_{e,f}(s) \;=\; \Phi_k\bigl(\gamma^{(k)}_{e,f}(s)\bigr) \in \mathbb{F}_2,
   \]
   so its increment \(\delta^{(k)}_{e,f}(s)\) is a nonlinear cocycle factoring purely through \(V_{2, 2^{k-1}}\). Whenever \(\widetilde{K}_k\) splits cleanly into \(\ker \Phi_k\) (attracted to \(0\)) and \(\{\Phi_k = 1\}\) (trapped), let \(\tau\) be the hitting time of \(0 \in V_{2, 2^{k-1}}\) (\(\tau = \infty\) if never reached). Defining the signed expectation \(z_k(s) = \mathbb{E}[\mathbf{1}_{\{\tau < \infty\}} (-1)^{\widetilde{\Phi}_k(x_\tau)} \mid x_0 = \sigma(s)]\) yields a sparse signed linear system natively on \(V_{2, 2^{k-1}}\):
   \[
   z_k(s) \;=\; \frac{1}{4}\sum_{e, f \in \{0, 1\}} (-1)^{\delta^{(k)}_{e,f}(s)}\, z_k\bigl(M_{e,f}(s)\bigr),
   \]
   with unconditional boundary conditions \(z_k(0) = 1\) and \(z_k(s) = 0\) on non-bubble closed SCCs of \(V_{2, 2^{k-1}}\).
   - *Unconditional coordinate-explicit evaluation on \(A_{2, 2^k}\) and \(A_{2, 2^{k-1}}\):* Because \(\mathrm{Hom}(\widetilde{K}_k, \mathbb{F}_2)\) is canonically isomorphic to \(\mathcal{O}_{2, 2^k} / 2\mathcal{O}_{2, 2^k}\), any representative lift \(\widehat{\Phi}_k \in \mathcal{O}_{2, 2^k} \subseteq \mathcal{A}^*_{2, 2^k}\) of \(\Phi_k\) vanishes identically on \(\mathcal{B}_{2, 2^k}\). Moreover, whenever \(x \in A_{2, 2^k}\) projects to \(\pi_k(x) \in \mathcal{B}_{2, 2^{k-1}}\), its image \(\bar{x} \in V_{2, 2^k}\) lies in \(\widetilde{K}_k = V_{2, 2^k}[2]\); hence \(\langle \widehat{\Phi}_k, x \rangle = \bar{x}(\widehat{\Phi}_k) = 2^{k-1} \Phi_k(\bar{x})\) evaluates unconditionally in \(\{0, 2^{k-1}\} \pmod{2^k}\), independent of whether \(K_k \to \widetilde{K}_k\) is surjective. Using any coordinate-wise section \(\sigma_A: A_{2, 2^{k-1}} \to A_{2, 2^k}\) (preserving representatives in \(\{0, \dots, 2^{w-1}-1\}\) and zeroing newly activated coordinates), the carry increment \(\delta^{(k)}_{A, e, f}(s) = \langle \widehat{\Phi}_k, M_{e,f}(\sigma_A(s)) - \sigma_A(M_{e,f}(s)) \rangle / 2^{k-1} \in \mathbb{F}_2\), the boundary values \(z_k(s) = (-1)^{\langle \widehat{\Phi}_k, \sigma_A(s) \rangle / 2^{k-1}}\) on \(s \in \mathcal{B}_{2, 2^{k-1}}\), and direct conditional Monte Carlo evaluation of \(\langle \widehat{\Phi}_k, x_\tau \rangle\) on \(A_{2, 2^k}\) are all unconditional once \(\widehat{\Phi}_k \in \mathcal{O}_{2, 2^k}\) is known.
   - *Exact computability of \(\mu(2, 16)\):* At \(k = 4\), where the two-SCC split of \(\widetilde{K}_4\) is already exhaustively verified, determining the exact rational value of \(\mu(2, 16) \approx 0.2138787\) drops from the intractable \(2^{46}\)-state space \(V_{2, 16}\) to a sparse signed linear system on the \(739{,}032\) reachable states of \(V_{2, 8}\) (with at most \(4\) nonzeros per row and \(z_4 = 0\) on the size-\(151\) mod-\(8\) trap), giving \(\mu(2, 16) = \frac{1}{2}(\mu(2, 8) + (-1)^{\widetilde{\Phi}_4(r_4)} z_4(r_3))\) (simply \(\frac{1}{2}(\mu(2, 8) + z_4(r_3))\) when \(\sigma(r_3) = r_4\)).
   - *Exact profinite limit criterion and conditional Monte Carlo:* For every \(k \ge 4\) satisfying the two-SCC split on \(\widetilde{K}_k\), letting \(\beta_k = \mathbb{E}[(-1)^{\widetilde{\Phi}_k(x_\tau)} \mid \tau < \infty] = (-1)^{\widetilde{\Phi}_k(r_k)} z_k(r_{k-1}) / \mu(2, 2^{k-1}) \in [-1, 1]\) gives the exact step ratio
     \[
     \frac{\mu(2, 2^k)}{\mu(2, 2^{k-1})} \;=\; \frac{1 + \beta_k}{2} \;=\; 1 - \frac{1 - \beta_k}{2}.
     \]
     The brief's empirical value \(\mu(2, 16) \approx 0.2138787\) against \(\mu(2, 8) = 17/40 = 0.425\) corresponds to a small positive carry bias \(\beta_4 \approx +0.00649\). Provided \(\beta_k > -1\) for all \(k\) and the two-SCC split persists, the infinite-product criterion yields
     \[
     \lim_{k \to \infty} \mu(2, 2^k) = 0 \quad \Longleftrightarrow \quad \sum_{k=4}^{\infty} (1 - \beta_k) = \infty.
     \]
     Moreover, because updating a single state in \(A_{2, 2^k}\) tracks only \(N_k \sim \pi k\) coordinates, sampling random paths conditioned on hitting a mod-\(2^{k-1}\) bubble (i.e., \(\pi_k(x_\tau) \in \mathcal{B}_{2, 2^{k-1}}\)) and evaluating \(\langle \widehat{\Phi}_k, x_\tau \rangle \in \{0, 2^{k-1}\} \pmod{2^k}\) provides an unconditional, variance-reduced conditional Monte Carlo estimator of \(\beta_k\) (and hence of \(\mu(2, 2^k)/\mu(2, 2^{k-1})\)) without the exponential rare-event degradation of unconditional sampling.

---

### 4. Falsifiable Conjectures, Immediate Benchmarks, and Limitations

#### Sharp Finite-Level Conjectures
- **Conjecture A (Slicewise \(\mathbb{F}_2\) invariants and two-SCC splitting at \(b = 2\)):** For every \(k \ge 3\), the common left \(1\)-eigenspace of \(M_{e,f}|_{\widetilde{K}_k}\) on \(\widetilde{K}_k = \ker(V_{2, 2^k} \to V_{2, 2^{k-1}})\) over \(\mathbb{F}_2\) (equivalently, the common \(1\)-eigenspace of \(M_{e,f}^T\) on \(\mathcal{O}_{2, 2^k}/2\mathcal{O}_{2, 2^k}\)) is \(1\)-dimensional (spanned by a functional \(\Phi_k\) that does not lift linearly to \(\mathbb{Z}/4\mathbb{Z}\) across adjacent slices), and \(\widetilde{K}_k\) splits cleanly into \(\ker \Phi_k\) (attracted to \(0\)) and \(\{\Phi_k = 1\}\) (trapped in a non-bubble SCC with no intermediate-probability states). *Falsification:* compute the common \(1\)-eigenspace directly on \(\mathcal{O}_{2, 2^k}/2\mathcal{O}_{2, 2^k}\) starting at \(k = 5, 6\) and for \(k \ge 7\), or detect intermediate-probability states or secondary traps inside \(\widetilde{K}_5 = \ker(V_{2, 32} \to V_{2, 16})\).
- **Conjecture B (Universal \(b \equiv 2 \pmod 4\) trapping at \(m = 8\)):** For every base \(b \equiv 2 \pmod 4\), the \(\{\Phi = 1\}\) coset of \(\Phi = X Y^2 T_0 \pmod 2\) in \(\widetilde{K}_3(b, 8)\) contains a closed non-bubble SCC and a state with nonzero probability of hitting \(\{\Phi = 1\}\) is reachable from the framed root, yielding a rational bubble share \(\mu(b, 8) < 1\) governed by the \(\mathbb{F}_2\)-cocycle of \(\Phi\) on \(V_{b, 4} \times \mathbb{F}_2\). *Falsification:* verify reachability of the trap and solve the \(30{,}720\)-state sparse signed cocycle system on \(V_{6, 4} \times \mathbb{F}_2\) exactly over \(\mathbb{Q}\) to certify \(\mu(6, 8)\), and test the \(\widetilde{K}_3(10, 8)\) SCC decomposition and root reachability for \(b = 10\).
- **Conjecture C (Absence of linear traps for odd primes and \(4 \mid b\)):** Whenever \(p \ge 3\) is odd or \(4 \mid b\), \(K_k\) carries no nonzero common \(1\)-eigenvector for \(k \ge 1\). *Falsification and tractability:* inductive kernel SCC analysis on \(\ker(V_{4, 32} \to V_{4, 16})\) (\(2^{11}\) states) and \(\ker(V_{3, 81} \to V_{3, 27})\) (\(3^{14} = 4{,}782{,}969\) states) is computationally tractable; confirming \(\{0\}\) as the unique closed SCC in these kernels provides a sufficient certificate that \(\mu = 1\), whereas finding a nontrivial closed kernel SCC would establish trapping without a common \(1\)-eigenvector (testing its reachability from the framed root in \(V_{4,32}\) or \(V_{3,81}\) would then require Monte Carlo or algebraic reachability methods rather than full state-space enumeration).

#### Immediate Computational Benchmarks
Three concrete calculations provide immediate end-to-end tests of the framework:
1. **Exact \(\mu(6, 8)\) and high-precision/exact \(\mu(2, 16)\):** Solve the \(30{,}720\)-state \(V_{6, 4}\) cocycle system over \(\mathbb{Q}\) (via sparse LU or multi-modular Krylov/Wiedemann) to certify \(\mu(6, 8)\), and solve the \(739{,}032\)-state \(V_{2, 8}\) carry-cocycle system (at most \(4\) nonzeros per row) to high precision or exact \(\mathbb{Q}\) to test direct agreement with the brief's empirical \(\mu(2, 16) \approx 0.2138787\).
2. **Direct \(\widetilde{K}_5, \widetilde{K}_6\) eigenspaces and explicit lifts \(\widehat{\Phi}_k \in \mathcal{O}_{2, 2^k}\):** Compute the common \(1\)-eigenspace directly on \(\mathcal{O}_{2, 2^k}/2\mathcal{O}_{2, 2^k}\) for \(k = 5, 6\) (resolving the Snake Lemma descent from \(K_5, K_6\) to \(\widetilde{K}_5, \widetilde{K}_6\)), and extract explicit lifts \(\widehat{\Phi}_5, \widehat{\Phi}_6 \in \mathcal{O}_{2, 2^k} \subseteq \mathcal{A}^*_{2, 2^k}\) to enable unconditional conditional Monte Carlo estimation of \(\beta_5, \beta_6\) directly on \(A_{2, 32}\) and \(A_{2, 64}\).
3. **\(p\)-Adic filtration Jordan blocks at \((2, 4)\) and \((3, 27)\):** Test whether the maximal-spectral-radius SCC of \(2 V_{2, 4} \setminus \{0\}\) (and \(9 V_{3, 27} \setminus \{0\}\)) is reachable from the framed root, confirming whether infinite \(\dim_H\)-dimensional Hausdorff measure is a general feature of prime-power towers \(V_{b, p^k}\) (\(k \ge 2\)) with \(\mu(b, p^k) = 1\).

#### Provenance and Structural Limitations
Locality of \(M_{e,f}\), the dual observability isomorphism \(V_{b,m} \cong \mathcal{J}_m / \mathcal{O}_{b,m}^\perp\), closure of \(A_{b, p^k}\) and the canonical surjection \(A_{b, p^k} \twoheadrightarrow V_{b, p^k}\), the matrix Mahler equation and Cartier intertwining \(\Lambda_{e_0, f_0} \circ \mathrm{ev}_\infty = \mathrm{ev}_\infty \circ M_{e_0, f_0}^T\), the pole-free leading coefficient \(c_j = b^{j-1}\binom{b}{s+1}\), \(2\)D \([b, b]\)-automaticity and rationality whenever \(\mathrm{rad}(m) \mid b\), the no-sinks property and multigraph GD-IFS dimension \(\log_b(\rho(A_{\mathrm{trans}}))\), the \(p\)-adic filtration mechanism for Jordan blocks, the \(b \equiv 2 \pmod 4\) self-coupling rule, \(M_{e,f}\)-invariance and cocycle factorization of \(\Phi\), the diagonal \(\pm 1 \pmod 8\) sign flip on \(P_{2,2}\), and the exact set-theoretic carry-cocycle reduction on \(V_{2, 2^{k-1}}\) (along with its unconditional dual lift \(\widehat{\Phi}_k \in \mathcal{O}_{2, 2^k} \subseteq \mathcal{A}^*_{2, 2^k}\) to \(A_{2, 2^k}\) and infinite-product criterion for \(\mu(2, 2^k)\)) are algebraically proved. Coordinate-aligned minimality of \(A_{b, p^k}\) up to \(k = 16\), the table invariants, spectral invariance at \((2, 4)\) and \((3, 9)\), the size-\(2\) Jordan block at \((3, 9)\), the exact rational value \(\mu(2, 8) = 17/40\), the absence of secondary traps in \(K_3(2, 8)\), \(K_3(6, 8)\), \(\widetilde{K}_4(2, 16)\), and \(\widetilde{K}_3(3, 27)\), the slicewise \(1\)-dimensional \(\mathbb{F}_2\) eigenspaces on \(K_3\)–\(K_6\) (and on \(\widetilde{K}_3, \widetilde{K}_4\)), and the non-existence of a \(\mathbb{Z}/4\mathbb{Z}\)-invariant lift on \(\ker(A_{2, 2^k} \to A_{2, 4})\) for \(k = 4, 5, 6\) are verified by finite-state computation.

Two fundamental limitations remain: (1) while the carry-cocycle reduction brings the exact rational determination of \(\mu(2, 16)\) down to a tractable \(739{,}032\)-state sparse signed linear system on \(V_{2, 8}\), quadratic-exponential growth of the preceding-level state space (\(|V_{2, 2^k}| = 2^{17}, 2^{29}, 2^{46}, 2^{65}, 2^{84}\) for \(k = 2, \dots, 6\)) still prevents exact rational solving of \(\mu(2, 2^k)\) for \(k \ge 5\) without further algebraic state-space lumping; and (2) no analytical bound on the carry biases \(\beta_k\) yet proves whether \(\sum_k (1 - \beta_k)\) diverges (giving profinite limit \(0\)) or converges (giving a strictly positive profinite limit). However, solving the sparse linear system for \(\mu(2, 16)\) over \(V_{2, 8}\) and running conditional Monte Carlo estimation of \(\beta_5, \beta_6, \dots\) directly on \(A_{2, 32}\) and \(A_{2, 64}\) via explicit lifts \(\widehat{\Phi}_k \in \mathcal{O}_{2, 2^k}\) provide immediate, concrete computational tests of both the exact rational value at \(m = 16\) and the asymptotic decay of \(\mu(2, 2^k)\).

## Evidence and Assessment

## Key Strengths

1. **Rigorous Unifying Algebraic Framework ($p$-Adic Jet Trichotomy and Dual Observability):**
   - Lifting the nonlocal $(b, m)$ ray-crossing recurrence to the infinite prefix-sum jet space $\mathcal{J}_m = (\mathbb{Z}/m\mathbb{Z})^{\mathbb{N}^2 \times \{P, R\}}$ with finitely supported dual $\mathcal{F}_m$ makes the child-subdivision maps $M_{e,f}$ genuinely local, linear, and independent of cell coordinates and level (independently verified over $\mathbb{Z}$ across boundary cells $p = 0$ and $q = 0$ as well as interior cells).
   - Exploiting the self-injectivity of $\mathbb{Z}/m\mathbb{Z}$ to establish $V_{b,m} = \mathrm{Hom}_{\mathbb{Z}/m\mathbb{Z}}(\mathcal{O}_{b,m}, \mathbb{Z}/m\mathbb{Z}) \cong \mathcal{J}_m / \mathcal{O}_{b,m}^\perp$ (and correctly identifying $\mathrm{Ext}^1_R(\mathcal{F}_R/\mathcal{O}_{b,R}, R)$ as the duality obstruction over non-self-injective rings such as $\mathbb{Z}$) is algebraically sound. Combining this with CRT decomposition cleanly organizes the coprime no-bubble regimes ($p \mid b-1$ and $p \nmid b(b-1)$) and the prime-power bubble regime ($p \mid b$) into a single structural trichotomy.

2. **Exact Triangular-Valuation Contraction ($A_{b, p^k} \twoheadrightarrow V_{b, p^k}$) and Structural Consequences:**
   - For $p \mid b$ with $r = v_p(b) \ge 1$, the closed-form triangular offsets $d_P(a, c) = r(\binom{a}{2} + \binom{c}{2})$ and $d_R(a, c) = d_P(a+1, c)$ define a finite coordinate-aligned quotient $A_{b, p^k}$ whose unconditional $M_{e,f}$-closure, canonical surjection $A_{b, p^k} \twoheadrightarrow V_{b, p^k}$ with bubble kernel $\mathcal{B}_{b, p^k}$, asymptotic bounds ($N_k \sim \pi k / r$ and $\log_p |A_{b, p^k}| \sim \pi k^2 / (2r)$), and elementary abelian kernel duality $\mathrm{Hom}(\widetilde{K}_k, \mathbb{F}_p) \cong \mathcal{O}_{b, p^k} / p\mathcal{O}_{b, p^k}$ are all algebraically valid and independently corroborated by first-principles computation (including $|\mathcal{B}_{2,4}| = 4$, $|\mathcal{B}_{2,8}| = 32$, $|\mathcal{B}_{3,3}| = 9$, coordinate-aligned minimality up to $k = 16$ on tested bases, and $\log_2 |V_{2, 2^k}| = 6, 17, 29, 46, 65, 84$ for $k = 1, \dots, 6$).
   - Whenever $\mathrm{rad}(m) \mid b$, finiteness of $A_{b,m} \twoheadrightarrow V_{b,m}$ rigorously establishes $2$D $[b, b]$-automaticity (matching Salon 1987 and Allouche & Shallit 2003), exact rationality of the bubble share $\mu(b, m) \in \mathbb{Q}$, the no-sinks property on $V_{b,m} \setminus \{0\}$, and the multigraph GD-IFS Hausdorff dimension $\dim_H(L_{r_0}) = \log_b(\rho(A_{\mathrm{trans}}))$ for the GD-IFS limit set $L_{r_0}$.

3. **Resolution of the Baseline $(2, 8)$ Problem and Verified Finite-State Invariants:**
   - Independent first-principles computation reproduced the full finite-state invariants reported for $(2, 2)$, $(2, 4)$, $(3, 3)$, $(3, 9)$, $(5, 5)$, and $(6, 4)$ (including the Conant gasket spectral radius $\rho \approx 3.8493769207$ and $\dim_H \approx 1.9446249429$, which matches Colin Barker's OEIS A328078 denominator polynomial).
   - At $(2, 8)$, the entire algebraic and dynamical proof of $\mu(2, 8) = 17/40$—including $\mathcal{O}_{2,8} \cong (\mathbb{Z}/8\mathbb{Z})^6 \oplus (\mathbb{Z}/4\mathbb{Z})^5 \oplus (\mathbb{Z}/2\mathbb{Z})$, the unique $\mathbb{F}_2$-invariant functional $\Phi$ on $\widetilde{K}_3$ ($4{,}096$ states), the exhaustive two-SCC split of $\widetilde{K}_3$ (closed SCCs of sizes $1$ and $151$), the global cocycle factorization ($7{,}006$ reachable states in $A_{2,4} \times \mathbb{F}_2$), the exact rational solve giving $\mu(2, 8) = 17/40$ (with $13$ distinct rational values of $z(s)$ having denominators dividing $20$), and the complete proof of the brief's empirical mod-$2$ rule on $X^2 Y^2 P$ via the forward-invariant subgroup $S = 2 V_{2, 4}$—was independently verified. *(Note: the claimed reachable state counts for $(2, 8)$ ($743{,}748$ in $A_{2,8}$ and $739{,}032$ in $V_{2,8}$), the $1{,}694$-class forward partition-refinement lumping of $V_{2,4}$, the $3^{12}$-state kernel SCC check at $(3, 27)$, and the $(6, 8)$ cocycle factorization and Jacobi iteration estimate $\mu(6, 8) \approx 0.5163$ were not independently executed in this review and remain unverified.)*

4. **Genuinely Novel Structural Obstructions and Phase Transitions:**
   - The framework uncovers concrete, non-obvious algebraic phenomena invisible from the raw recurrence and independently verified from first principles:
     - The **$b \equiv 2 \pmod 4$ selection rule** ($v_p(\binom{b}{2}) = 0 \iff p = 2, r = 1$), explaining the emergence of a $1$-dimensional common $1$-eigenspace at $(2, 8)$ and $(6, 8)$ versus $0$-dimensional eigenspaces at $(3, 27)$, $(3, 81)$, $(5, 25)$, $(5, 125)$, $(4, 32)$, and $(6, 27)$, along with the verified two-SCC splits of $K_3(6, 8)$ (sizes $1$ and $768$) and $\widetilde{K}_4(2, 16)$ ($131{,}072$ states, closed SCCs of sizes $1$ and $151$).
     - The **mod-$8$ diagonal sign obstruction** on $P_{2,2}$ at $b = 2$ (exact integer self-coupling $16 + (2e_0 + 3)(2f_0 + 3) \equiv \pm 1 \pmod 8$), backed by verified rank tests ruling out $\mathbb{Z}/4\mathbb{Z}$-invariant linear lifts for $k = 4, 5, 6$, alongside verified $1$-dimensional slicewise $\mathbb{F}_2$ eigenspaces on $K_3$–$K_6$ (and independently confirmed directly on $\widetilde{K}_5, \widetilde{K}_6, \widetilde{K}_7$).
     - The **$p$-adic filtration Jordan-block mechanism** embedding $V_{b, p}$ inside $p^{k-1} V_{b, p^k}$ to preserve $\dim_H$ while forcing $\mathcal{H}^{\dim_H} = \infty$ via Mauldin & Williams (1988, Theorem 4), independently confirmed at both $(3, 9)$ and $(2, 4)$.
     - The **set-theoretic carry-cocycle reduction** and unconditional dual lift $\widehat{\Phi}_k \in \mathcal{O}_{2, 2^k}$ to $A_{2, 2^k}$, which algebraically reduces $\mu(2, 16)$ from $V_{2, 16}$ ($2^{46}$ states) to a sparse signed linear system on reachable states of $V_{2, 8}$.

5. **Pole-Free Mahler–Cartier Correspondence and Epistemic Discipline:**
   - The $2 \times 2$ matrix Mahler functional equation $F_{n+1}(x, y) = A(x, y) F_n(x^b, y^b)$ in $\mathbb{Z}[[x,y]]^2$, its $(x,y)$-adic fixed point, the Cartier intertwining $\Lambda_{e_0, f_0} \circ \mathrm{ev}_\infty = \mathrm{ev}_\infty \circ M_{e_0, f_0}^T$, and the pole-free derivation of $c_j(b, j, s, f_0) = b^{j-1}\binom{b}{s+1}$ are all mathematically exact (independently verified symbolically) and accurately scoped relative to Denef & Lipshitz (1987) and Rowland & Yassawi (2015, 2017, 2024).
   - Throughout, the proposal explicitly separates proved results, finite-state computations, uncertified estimates, and open conjectures with concrete falsification criteria.

---

## Prioritized Issues

### [CRITICAL]
No critical flaws found.

### [MAJOR]

1. **Algorithmic Contradiction and Unstated Dependencies in the "Variance-Reduced Conditional Monte Carlo" Estimator (Section 3, item 5; Section 4, Benchmark 2):**
   - Section 3 (item 5) claims that sampling random paths in $A_{2, 2^k}$ conditioned on hitting a mod-$2^{k-1}$ bubble ($\pi_k(x_\tau) \in \mathcal{B}_{2, 2^{k-1}}$) and evaluating $\langle \widehat{\Phi}_k, x_\tau \rangle \in \{0, 2^{k-1}\} \pmod{2^k}$ provides *"an unconditional, variance-reduced conditional Monte Carlo estimator of $\beta_k$ (and hence of $\mu(2, 2^k)/\mu(2, 2^{k-1})$) without the exponential rare-event degradation of unconditional sampling."*
   - **No conditional sampling mechanism without exponential rejection:** Drawing trajectories directly from $\mathbb{P}(\cdot \mid \tau < \infty)$ requires a Doob $h$-transform built from the exact absorption probabilities $h(s) = \mathbb{P}(\tau < \infty \mid s)$ on $V_{2, 2^{k-1}}$—which is the exact intractable quantity unavailable for $k \ge 5$ ($|V_{2, 16}| = 2^{46}$, $|V_{2, 32}| = 2^{65}$). Without such a kernel, one must simulate unconditional forward paths from the framed root and reject those that miss $\mathcal{B}_{2, 2^{k-1}}$. The acceptance rate is $\mu(2, 2^{k-1})$, which decays exponentially in $k$ (roughly $2^{-(k-2)}$ if $\beta_j \approx 0$), reintroducing the exact $O(2^k)$ rare-event degradation the method claims to eliminate. (While rejection sampling remains usable at $k = 5, 6$ where $\mu(2, 16) \approx 0.214$, it degrades exponentially with $k$, and resolving small biases on the scale of $\beta_4 \approx +0.00649$ requires $10^6$–$10^8$ *accepted* paths.)
   - **Not unconditional:** Although evaluating $\langle \widehat{\Phi}_k, x_\tau \rangle / 2^{k-1}$ is unconditional once $\widehat{\Phi}_k \in \mathcal{O}_{2, 2^k}$ is extracted, equating $(1 + \beta_k)/2$ with the true bubble-share ratio $\mu(2, 2^k)/\mu(2, 2^{k-1})$ strictly requires the unverified clean two-SCC split of $\widetilde{K}_k$ (Conjecture A) at level $k$, and aborting trapped paths ($\tau = \infty$) in finite time without truncation bias requires trapping certificates at all lower levels $3 \le j < k$.

2. **Unexecuted Flagship Benchmarks and Understated Complexity of Exact $\mathbb{Q}$-Solving on Giant-SCC Sparse Systems (Section 3, items 4–5; Section 4, Benchmark 1):**
   - The proposal's headline computational demonstrations beyond $(2, 8)$—computing $\mu(2, 16)$ from the $739{,}032$-state carry-cocycle system on $V_{2, 8}$ to confirm agreement with the baseline empirical value $\approx 0.2138787$, and certifying $\mu(6, 8)$ on the $30{,}720$-state $V_{6, 4}$ system (currently only an uncertified Jacobi estimate $\approx 0.5163$ at residual $2.12 \times 10^{-4}$)—remain unexecuted.
   - While high-precision *floating-point* solution of the $739{,}032$-state system on $V_{2, 8}$ ($\le 4$ nonzeros/row) is straightforward, characterizing **exact rational ($\mathbb{Q}$) recovery** as an immediate benchmark overlooks severe bit-complexity and fill-in barriers. First-principles Tarjan SCC decomposition of $A_{2, 4}$ shows that $3{,}288$ of its $3{,}503$ reachable states ($93.9\%$) belong to a single giant SCC; a non-planar $4$-regular affine transition graph on $\sim 7.4 \times 10^5$ states (and a $36$-regular graph on $30{,}720$ states for $(6, 8)$) causes prohibitive fill-in for direct sparse LU (even modulo a prime for Dixon lifting) and rational expression swell over $\mathbb{Q}$. Black-box multi-modular Block Wiedemann avoids fill-in but requires $O(N)$ matrix-vector products *per prime* with no a priori bound on the denominator bit-length of $\mu(2, 16)$ (note that even at $V_{2, 4}$, forward partition-refinement lumping already requires $1{,}694$ classes).

### [MINOR]

1. **False Literal Set-Equality Claim in the GD-IFS Correspondence (Section 1):**
   - Section 1 states that deleting *open* bubble cells realizes the compact non-bubble fractal *"literally"* as the GD-IFS limit set $L_{r_0}$ on $V_{b,m} \setminus \{0\}$. Direct simulation of $(2, 2)$ disproves literal equality: at level $3$, bubble cell $(6, 7)$ has its bottom edge $(6/8, 7/8) \times \{1\} \subset \partial([0,1]^2)$, and at level $4$, nine adjacent bubble pairs share interior open edges. Every such $1$-dimensional segment remains in $K_{\mathrm{open}} = [0, 1]^2 \setminus \bigcup\{\text{open bubble cells}\}$ but is excluded from $L_{r_0}$ because every base-$2$ coding of points on it enters state $0$. Thus $L_{r_0} \subsetneq K_{\mathrm{open}}$, and $\dim_H(K_{\mathrm{open}}) = \log_b(\rho(A_{\mathrm{trans}}))$ requires $\log_b(\rho(A_{\mathrm{trans}})) \ge 1$ (which holds in all computed cases since $\log_b(\rho) > 1.9$, leaving reported dimensions unaffected).

2. **Factual Misstatement in the $(b, L) = (2, 3)$ Boundary-Relaxation Example (Section 1):**
   - Section 1 asserts that at $b = 2, L = 3$, a single cell with $(h, v) = (0, 1) \pmod 3$ *"maintains $T_0 \equiv 1 \pmod 3$ at every level."* Direct computation shows $T_0(1, 1) \equiv 2 \pmod 3$ already at level $1$, and $T_0$ attains all residues $\{0, 1, 2\} \pmod 3$ by level $2$. Only the top row ($q = 0$) maintains $T_0(p, 0) \equiv 1 \pmod 3$ at every level (which still suffices to prevent mod-$3$ bubbles).

3. **Omission of the $L^2 \mid m$ Case in the Mod-$L$ vs. Mod-$m$ Bubble Characterization (Section 1):**
   - Section 1 states that a mod-$L$ bubble is a mod-$m$ bubble *"only when $m = L$ or when the cell is simultaneously a bubble modulo every other prime-power factor of $m$."* When $v_L(m) \ge 2$ (e.g., $m = L^2$), there are no "other" prime-power factors of $m$, making the stated condition vacuously satisfied; yet direct checks at $(b, m, L) = (2, 9, 3)$ with $(h, v) = (3, 3)$ and $(3, 4, 2)$ with $(h, v) = (2, 2)$ show cells that are mod-$L$ bubbles but not mod-$m$ bubbles.

4. **Overstated Scope of the Even-$b$ Valuation Drop (Section 3, item 1):**
   - Section 3 (item 1) states that because $v_2(\binom{b}{2}) = v_2(b) - 1 < v_2(b)$, $s = 1$ linear child-index terms survive at lower precision *"whenever $2 \mid \gcd(b, m)$."* First-principles computation gives $\dim_{\mathbb{F}_2} \mathcal{O}_{4, 2} = 4$ (matching $\mathcal{O}_{3, 3}$ and $\mathcal{O}_{5, 5}$, rather than $\mathcal{O}_{2, 2}$'s $6$): at $(b, m) = (4, 2)$, $2 \mid \gcd(4, 2)$ holds, yet $v_2(\binom{4}{2}) = 1 = v_2(2)$, so $s = 1$ leading terms vanish modulo $2$. The valuation drop only produces surviving $s = 1$ terms modulo $2^k$ once $k \ge v_2(b)$.

5. **Missing $p = 2$ Qualification in the $\mathrm{Ext}^1_R$ Duality Obstruction over $\mathbb{Z}_p$ (Section 2):**
   - Section 2 states that over $R = \mathbb{Z}$ or $\mathbb{Z}_p$, $\mathrm{Ext}^1_R(\mathcal{F}_R / \mathcal{O}_{b,R}, R)$ is nonzero at $b = 2$ because $\mathcal{F}_R / \mathcal{O}_{2,R}$ carries $2$-torsion, without qualifying $p = 2$. For any odd prime $p$, $2$ is a unit in $\mathbb{Z}_p$, so $\mathcal{F}_{\mathbb{Z}_p} / \mathcal{O}_{2, \mathbb{Z}_p}$ has no $2$-torsion.

6. **Missing Reachability Qualifiers in the Spectral-Invariance Criterion and Overview Flowchart (Overview; Section 3, item 2):**
   - Section 3 (item 2) states that $\rho(A_{\mathrm{trans}}(b, p^2)) = \rho(A_{\mathrm{trans}}(b, p))$ holds *"if and only if $\ker(\pi) \setminus \{0\}$ has spectral radius at most $\rho(A_{\mathrm{trans}}(b, p))$."* Because $A_{\mathrm{trans}}$ is defined on the *reachable* transient subgraph, the "only if" direction requires restricting $\ker(\pi) \setminus \{0\}$ to its reachable subset.
   - Similarly, the Overview flowchart asserts unconditionally that `Nontrivial closed SCC in V(b,p^k)` implies `rational bubble share < 1`, omitting reachability from the framed root (contrasting with Section 4's own explicit reachability distinction).

7. **Logical and Formulation Imprecisions in Conjectures B and C (Section 4):**
   - In Conjecture B, the stated hypotheses (existence of a closed non-bubble SCC in $\{\Phi = 1\}$—which is automatic by $M_{e,f}$-invariance—and nonzero probability of hitting $\{\Phi = 1\}$ from the root) imply $\mu(b, 8) < 1$, but do not alone imply that $\mu(b, 8)$ is governed solely by the $\mathbb{F}_2$-cocycle of $\Phi$ on $V_{b, 4} \times \mathbb{F}_2$; that additionally requires no secondary non-bubble traps inside $\ker \Phi$ and appropriate boundary conditions on any non-bubble closed SCCs of $V_{b, 4}$.
   - Conjecture C is stated for $K_k \subseteq A_{b, p^k}$ rather than $\widetilde{K}_k \subseteq V_{b, p^k}$ (and does not specify "left" vs. "right" $1$-eigenvector), even though by the proposal's own Snake Lemma sequence, absence of a common left $1$-eigenvector on $K_k$ does not automatically rule out one on $\widetilde{K}_k$. In addition, its tractability sub-claim asserts that checking $\ker(V_{4, 32} \to V_{4, 16})$ certifies $\mu(4, 32) = 1$ without citing or tabulating the required inductive base case $\mu(4, 16) = 1$ (though independent computation confirmed $\mu(4, 16) = 1$).

8. **Unproved Reachability Hypothesis in the $p$-Adic Filtration Jordan-Block Mechanism and Asymmetric Testability at $(3, 27)$ (Section 3, item 2; Section 4, Benchmark 3):**
   - No algebraic theorem guarantees that transitions from the upstream maximal SCC reach the maximal SCC inside $p V_{b, p^2} \setminus \{0\}$ in general. While independent computation confirmed the size-$2$ Jordan block at $(2, 4)$ as well as $(3, 9)$, full BFS enumeration on $V_{3, 27}$ ($|V_{3, 27}| = 3^{26} \approx 2.54 \times 10^{12}$) is infeasible, so Benchmark 3 at $(3, 27)$ is asymmetrically testable (a finite witness path can confirm reachability, whereas non-reachability cannot be certified by enumeration).

9. **Exponential Scaling of Higher-$k$ Two-SCC Verification and Untestability of the Profinite Limit Criterion (Section 3, item 5; Section 4):**
   - Although the proposal candidly discloses Conjecture A as open and notes the absence of analytical bounds on $\beta_k$, both the step-ratio formula beyond $k = 4$ and the infinite-product criterion $\lim_{k \to \infty} \mu(2, 2^k) = 0 \iff \sum_{k=4}^\infty (1 - \beta_k) = \infty$ rely on an unverified clean two-SCC split of $\widetilde{K}_k$ for all $k \ge 5$ whose exhaustive verification scales exponentially ($|\widetilde{K}_k| = 2^{\Theta(k)}$). Combined with quadratic-exponential state growth $|V_{2, 2^k}| = 2^{\Theta(k^2)}$ and no analytical bounds on $\beta_k$, the profinite limit criterion is not decisively testable within the proposed framework.

10. **Low Parsimony of the Mahler–Cartier Apparatus and Limited Coprime Novelty (Sections 1–2):**
    - Aside from the clean pole-free derivation of $c_j(b, j, s, f_0) = b^{j-1}\binom{b}{s+1}$ and conceptual grounding against Denef–Lipshitz and Rowland–Yassawi, none of the core structural or computational results in Sections 1 and 3 depend on the matrix Mahler equation or Cartier intertwining, and because injectivity of $\mathrm{ev}_\infty$ is not established, the Cartier action on $\mathrm{ev}_\infty(\mathcal{F}_\mathbb{Z})$ does not directly recover $\mathcal{O}_{b, m}$ or $V_{b, m}$. Likewise, in the coprime regime ($L \nmid b$), the framework reformulates the baseline proof from `co-scientist-brief.md` in dual module notation without introducing a new coprime proof mechanism.

11. **Imprecise Literature Attribution for Multigraph GD-IFS (Section 1):**
    - Section 1 cites Ghenciu, Munday, and Roy (2015) alongside Mauldin and Urbański (2003) as "the directed-multigraph extension of Mauldin and Williams (1988)." Mauldin and Williams (1988) already accommodates directed multigraphs with parallel edges, whereas Ghenciu, Munday, and Roy (arXiv 2015; *J. Number Theory* 2017) studies the Hausdorff dimension spectrum of infinite conformal graph-directed Markov systems.

12. **Localized Notational, Table, and Provenance Slips (Sections 1, 3, and 4):**
    - *Quarter-disk domain for $w_R$ (Section 1, Proposition Part 3):* $w_R(a, c) > 0$ is defined by $\binom{a+1}{2} + \binom{c}{2} < k/r$ rather than $\binom{a}{2} + \binom{c}{2} < k/r$ (a boundary-strip shift of $O(\sqrt{k/r})$ points that does not affect leading asymptotics).
    - *Normalization slip in $z(s)$ (Section 3, item 3):* $\Phi = 4(X+1)Y^2 T_0 \pmod 8$ takes values in $\{0, 4\} \pmod 8$, yet the text writes $z(s) = \mathbb{E}[(-1)^{\Phi_\tau} \mid s]$ without dividing $\Phi_\tau$ by $4$ (literally $(-1)^4 = +1$).
    - *Symbol collision on $\Phi'$ (Section 3, items 3–4):* $\Phi'$ denotes a distinct functional $4(X^2 Y^2 P + X Y^2 R) \pmod 8$ in item 3, but is reused to denote the pullback $M_{e,f}^T(\Phi)$ in item 4.
    - *Table column mismatch at $(6, 4)$ (Section 3):* Places `3 reachable bubbles in A_{6,4}` under the column `Closed SCCs in V_{b,m}` and leaves `Reachable in V_{b,m}` blank despite item 4 reporting $30{,}720$ reachable states in $V_{6, 4}$.
    - *Provenance overstatement (Section 4):* Lists the $M_{e,f}$-invariance of $\Phi$ and the diagonal $\pm 1 \pmod 8$ sign flip on $P_{2,2}$ as "algebraically proved," whereas the body text states the underlying formulas without providing their derivations (though both formulas were independently verified).

## Individual Reviews

### Reason for Winning

The reference idea was considered superior to the competing proposals for the following reasons:

1. **Mathematical Soundness and Epistemic Discipline**
   - Unlike competing ideas that contained outright mathematical falsehoods, refuted conjectures, or invalid deductions—such as false halving-cascade corollaries, contradictory Bockstein ranks, invalid deductions from a single diagonal entry to profinite $\mathbb{Z}_2$ impossibility, numerical artifacts misread as spectral-invariance failures at $(3, 9)$, or false surjectivity claims—the reference idea has no critical flaws and no false core theorems.
   - It maintains a clear separation between proved theorems, verified finite-state computations, and open conjectures. Where gaps remain (such as the two-SCC split in Conjecture A, the Snake Lemma cokernel when descending from $K_k$ to $\widetilde{K}_k$ at $k = 5, 6$, or unexecuted exact solves), they are explicitly flagged rather than disguised as proved results.
   - It proves foundational steps that competing proposals skipped or mishandled, including unconditional closure of $A_{b, p^k}$ for all $b, p, k$, the "no-sinks" property required for the GD-IFS Hausdorff dimension formula, and the exact arithmetic condition for the $b \equiv 2 \pmod 4$ selection rule ($v_p(\binom{b}{2}) = 0 \iff p = 2, v_2(b) = 1$).

2. **Superior Resolution of the $m = 2^k$ Tower and $(2, 16)$ Reduction**
   - Rather than assuming a linear $2$-adic lift exists or overclaiming an analytical proof from a single diagonal congruence, the reference idea identifies the exact $\pm 1 \pmod 8$ diagonal sign flip on $P_{2,2}$ and uses exact rank tests on the full linear system to rule out $\mathbb{Z}/4\mathbb{Z}$-valued lifts at $k = 4, 5, 6$.
   - It turns this obstruction into a constructive **set-theoretic carry-cocycle reduction** directly on $V_{2, 2^{k-1}}$, paired with an unconditional dual lift $\widehat{\Phi}_k \in \mathcal{O}_{2, 2^k}$. This algebraically collapses the $(2, 16)$ problem from an intractable $2^{46}$-state space ($V_{2, 16}$) to a sparse signed linear system on the $739{,}032$ reachable states of $V_{2, 8}$—half the size of competing $1.48 \times 10^6$-state $Q_4$ formulations—and yields an exact infinite-product criterion for $\lim_{k \to \infty} \mu(2, 2^k) = 0$.

3. **Accurate Proof of $(2, 8) = 17/40$ and the Empirical Mod-$2$ Rule**
   - It provides an exact, computer-verified proof of $\mu(2, 8) = 17/40$ and rigorously proves the brief's empirical $X^2 Y^2 P$ parity rule on $S = 2 V_{2, 4}$, accurately accounting for the subtlety that $X Y^2 R \pmod 2$ is invisible in $V_{2, 4}$ (a detail missed by several competing proposals).

4. **Novel, Verified Cross-Disciplinary Bridge to Fractal Geometry**
   - Beyond the shared jet-space, observability, and Mahler–Cartier machinery, the reference idea introduces a genuinely original geometric-dynamical discovery: connecting $V_{b, m} \setminus \{0\}$ to a multigraph GD-IFS (matching OEIS A328078 for Conant's gasket) and showing how the $p$-adic filtration embeds copies of $V_{b, p}$ inside $p^{k-1} V_{b, p^k}$ to create Jordan blocks at $\rho(b, p)$ (verified at $(3, 9)$ and $(2, 4)$). This mechanism explains why prime-power towers preserve the Hausdorff dimension $\dim_H$ of the non-bubble fractal while forcing its $\dim_H$-dimensional Hausdorff measure $\mathcal{H}^{\dim_H}$ to be infinite.

5. **Primary Literature Grounding and Definitional Consistency**
   - It properly grounds its external connections in primary literature (Denef–Lipshitz, Rowland–Yassawi, Salon, Allouche–Shallit, Mauldin–Williams, Mauldin–Urbański) and keeps its profinite definitions consistent, cleanly distinguishing finite-level $\mathbb{Z}_p$-bubbles (which have measure $0$) from the profinite limit $\lim_{k \to \infty} \mu(p, p^k)$.

## How this idea was made

**Derived from:**

- Use p-adic jet trichotomy and observability submodules to analyze ray-crossing operators (`conscientious-papaya-horse`): `cosci/run-1/abandoned/use-p-adic-jet-trichotomy-and-observability-submodules-to-an-0a441e31.md`

**Ideas derived from this one:**

- Use Local Jet Spaces and p-Adic Filtrations to Analyze Ray-Crossing Dynamics (`courteous-snowy-wasp`): `cosci/run-1/high-potential/use-local-jet-spaces-and-p-adic-filtrations-to-analyze-ray-c-33906d6e.md`

## References
<!-- citation_style: ieee -->

[159] [**Algebraic power series and their automatic complexity modulo prime powers - arXiv**](https://arxiv.org/pdf/2408.00750), *arxiv.org*.

[356] [**Automatic congruences for diagonals of rational functions. - Open Research Online**](https://oro.open.ac.uk/67095/), *open.ac.uk*.

