# Local Jet-Space Substitution and Observability Quotients Classify Conant Gasket Ray-Crossing Dynamics

**Goal:** Abstract & Intersectional Structure of the Conant Gasket
**Status:** HIGH POTENTIAL
**Review score:** 4.0 / 5
**Tournament record:** 6 won, 3 lost, 9 drawn of 18
**Generated on:** December 31, 2026

---

> ### Agent Insights
>
> The proposed framework provides a robust algebraic foundation for analyzing cumulative edge-sum recurrences by successfully lifting them to prefix-sum jet spaces and establishing exact rational bubble shares and finite-state descriptions across multiple parameter regimes. However, certain derivation steps require careful re-evaluation, notably regarding specific subgroup inclusions and modular factorizations that yield localized counterexamples in higher-order extensions. Furthermore, extending computational verification to larger moduli remains constrained by rapid state-space growth, leaving several asymptotic convergence behaviors open for future analytical treatment.

## Abstract

This proposal reformulates the $(b, m)$ Conant gasket ray-crossing recurrence as a level-independent family of linear maps on an iterated prefix-sum jet space, descending to a minimal observability quotient $V_{b,m}$ whose sole bubble state is $0$. Analyzing $V_{b,p^k}$ yields a three-regime prime-power classification: quadratic $p$-adic jet contraction when $p \mid b$ (implying finite quotients, 2D $[b,b]$-automaticity, rational bubble shares, and exact graph-directed IFS Hausdorff dimensions), linear contraction when $p \mid (b-1)$ (giving a sharp row-depth bubble-exclusion strip $0 \le q < \lceil k/r \rceil$), and infinite-dimensional observability when $p \nmid b(b-1)$. Within the $p \mid b$ regime, the framework proves the exact $(2,8)$ bubble share of $17/40$ via a unique invariant mod-$2$ functional on $\ker(V_{2,8} \to V_{2,4})$ whose affine cocycle factors through $V_{2,4}$ and collapses to a $48$-class lumped quotient, establishes a $b \equiv 2 \pmod 4$ arithmetic selection rule for single-step kernel trapping (confirming $\mu(3,27) = \mu(4,32) = 1$), and characterizes non-split extensions, coinvariant obstructions, order-$5$ jet deformations, and a $4{,}386$-class reduced quotient in the $(2, 2^k)$ tower. It concludes by casting the dynamics as an exact $2 \times 2$ triangular matrix Mahler equation over $\mathbb{Z}[[x,y]]$, identifying $\mathrm{Ext}^1$ duality obstructions over non-self-injective rings and profinite $\mathbb{Z}_p$ dynamics, and formulating bounded, falsifiable conjectures for $(6,8)$, exact $\mu(2,16)$, higher-order $2$-adic traps, and low-power odd-prime moduli.

## Attributes

| Attribute | Value |
|---|---|
| Mathematical Framework | p-adic Dynamics |
| Evidence Strength | 4 |
| Correctness | 4 |
| Novelty | 4 |
| Feasibility | 3 |

## Core Hypothesis and Innovations

### 1. Local Jet-Space Substitution, Observability Quotient, and the Three-Regime Classification

#### 1.1 Exact Locality on the Prefix-Sum Jet Space
In the baseline construction (`co-scientist-brief.md`), fixing integers \(b \ge 2\) and \(m \ge 2\), the cumulative top-edge and left-edge sums \((P, R)\) over \(\mathbb{Z}/m\mathbb{Z}\) evolve from level \(n\) to level \(n + 1\) at child \((bp + e, bq + f)\) (\(0 \le e, f < b\)) via
\[
R'(bp + e, bq + f) = T_e(p, q) = R(p, q) + B(XP)(p, q) + e P(p, q),
\]
\[
P'(bp + e, bq + f) = P(p, q) + B(Y T_e)(p, q) + f T_e(p, q),
\]
where \(B = b - 1\) and \(X, Y\) are strict prefix sums along rows and columns. A cell is a bubble modulo \(m\) if and only if \(P = 0\) and \(T_e = 0\) for all \(e\) in it and all its descendants. Because \(T_e = T_0 + e P\), cell visibility is determined by the two linear functionals \(P\) and \(T_0 = R + B XP\).

Expanding \(R'\) and \(P'\) in the binomial basis \(\binom{e}{s_x}\binom{f}{s_y}\) (\(s_x, s_y \in \{0, 1\}\)) gives
\[
R' = \binom{e}{0}\binom{f}{0}(R + B XP) + \binom{e}{1}\binom{f}{0} P,
\]
\[
P' = \binom{e}{0}\binom{f}{0}(P + B YR + B^2 XYP) + \binom{e}{1}\binom{f}{0}(B YP) + \binom{e}{0}\binom{f}{1}(R + B XP) + \binom{e}{1}\binom{f}{1} P.
\]
From the one-dimensional polynomial-lift lemma in `co-scientist-brief.md`, for any sequence \(F\) at level \(n\) and \(s \in \{0, 1\}\), setting \(G(bk + f) = \binom{f}{s} F(k)\) yields, for every \(j \ge 1\),
\[
(Y^j G)(bq + f_0) = \sum_{i=0}^{j} c_i(b, j, s, f_0)\, (Y^i F)(q),
\]
with integer coefficients \(c_i\) depending only on \((b, j, s, f_0)\). The leading coefficient for \(s = 0\) is \(c_j(b, j, 0, f_0) = b^j\) (established in `co-scientist-brief.md`); by the same degree-\((j-1)\) polynomial expansion, the leading coefficient for \(s = 1\) is deduced to be \(c_j(b, j, 1, f_0) = \binom{b}{2} b^{j-1}\). Adopting the \(j = 0\) convention \(c_0(b, 0, s, f_0) = \binom{f_0}{s}\), both the baseline recurrence and this lift formula hold unchanged at the top and left boundaries (\(p = 0\) or \(q = 0\)), where empty strict prefix sums vanish.

Because \(X'\) and \(Y'\) at level \(n + 1\) act on independent coordinates and commute, applying the 1D lift formula along each axis expresses every iterated prefix sum \((X'^a Y'^c P')(bp + e_0, bq + f_0)\) and \((X'^a Y'^c R')(bp + e_0, bq + f_0)\) as an exact \(\mathbb{Z}\)-linear combination of parent jets \((X^u Y^v P)(p, q)\) and \((X^u Y^v R)(p, q)\) with \(u \le a + 1\) and \(v \le c + 1\). Let \(\mathcal{J}_m = (\mathbb{Z}/m\mathbb{Z})^{\mathbb{N}^2 \times \{P, R\}}\) be the jet space of a cell, and let \(\mathcal{F}_m = \bigoplus_{\mathbb{N}^2 \times \{P, R\}} \mathbb{Z}/m\mathbb{Z}\) be its finitely supported dual, spanned by coordinate functionals \(P_{a, c}(J) = X^a Y^c P\) and \(R_{a, c}(J) = X^a Y^c R\). The level-to-level update is then a coordinate- and level-independent family of \(b^2\) linear maps \(M_{e_0, f_0}: \mathcal{J}_m \to \mathcal{J}_m\) (\(0 \le e_0, f_0 < b\)), with dual pullbacks \(M_{e_0, f_0}^T: \mathcal{F}_m \to \mathcal{F}_m\).

#### 1.2 The Minimal Observability Quotient \(V_{b, m}\)
Define the **observability submodule** \(\mathcal{O}_{b, m} \subseteq \mathcal{F}_m\) as the smallest \(\mathbb{Z}/m\mathbb{Z}\)-submodule containing \(P_{0, 0}\) and \(T_0 = R_{0, 0} + B P_{1, 0}\) that is closed under all \(b^2\) dual pullbacks \(M_{e_0, f_0}^T\). Because \(\mathbb{Z}/m\mathbb{Z}\) is a self-injective ring, the canonical evaluation map from the quotient \(\mathcal{J}_m / \mathcal{O}_{b, m}^\perp\) to the dual module \(V_{b, m} = \mathrm{Hom}_{\mathbb{Z}/m\mathbb{Z}}(\mathcal{O}_{b, m}, \mathbb{Z}/m\mathbb{Z})\) is an isomorphism (this holds even when \(\mathcal{O}_{b, m}\) is infinite-dimensional, since \(\mathcal{J}_m = \mathrm{Hom}_{\mathbb{Z}/m\mathbb{Z}}(\mathcal{F}_m, \mathbb{Z}/m\mathbb{Z})\) and \(\mathrm{Ext}^1_{\mathbb{Z}/m\mathbb{Z}}(\mathcal{F}_m / \mathcal{O}_{b, m}, \mathbb{Z}/m\mathbb{Z}) = 0\)). By construction:
1. Every child map \(M_{e_0, f_0}\) descends to a well-defined \(\mathbb{Z}/m\mathbb{Z}\)-linear endomorphism of \(V_{b, m}\).
2. A cell with projected state \(v \in V_{b, m}\) is a bubble modulo \(m\) if and only if \(\langle v, g \rangle = 0\) for all \(g \in \mathcal{O}_{b, m}\), i.e., if and only if \(v = 0 \in V_{b, m}\). Thus \(0\) is the **unique** bubble state in \(V_{b, m}\).
3. For the framed unit square at level \(0\), the initial jet \(s_0\) has \(P_{0, 0} = R_{0, 0} = 1\) and all higher prefix sums \(0\), and satisfies the leading-zero invariance \(M_{0, 0}(s_0) = s_0\).

By the Chinese Remainder Theorem, for \(m = \prod_i p_i^{k_i}\) the jet space and observability quotient split as \(V_{b, m} \cong \prod_i V_{b, p_i^{k_i}}\), and a cell is a bubble modulo \(m\) if and only if it is a bubble modulo every \(p_i^{k_i}\). Two caveats are essential:
- **Mod-\(L\) vs. mod-\(m\) bubbles:** If a prime \(L\) is a proper divisor of \(m\), a cell vanishing modulo \(L\) is a bubble modulo \(L\), not necessarily modulo \(m\). For example, at \((b, m, L) = (3, 6, 2)\) with initial cell \((h, v) = (2, 2)\), \((P, R) \equiv (0, 0) \pmod 2\) yields a mod-\(2\) bubble but not a mod-\(6\) bubble; similarly at \((b, m, L) = (2, 15, 3)\), \((h, v) = (3, 3)\) lies in \(\ker(\mathcal{O}_{2, 3})\) without being a mod-\(15\) bubble.
- **Dynamical coupling of composite bubble shares:** When \(m\) has multiple distinct prime factors dividing \(b\), the CRT components share the same child indices \((e, f)\) at every subdivision step. Consequently, the reachable dynamics lives on a coupled subdirect product of \(\prod_i V_{b, p_i^{k_i}}\), so quantitative bubble shares do not factor as products of prime-power shares.

#### 1.3 Complete Three-Regime Prime-Power Classification (\(m = p^k\))

**Regime (a): \(p \mid b\) with \(r = v_p(b) \ge 1\) (Quadratic \(p\)-Adic Jet Contraction).**
Define the triangular-valuation deficit profile \(d_P(a, c) = r(\binom{a}{2} + \binom{c}{2})\) and \(d_R(a, c) = r(\binom{a+1}{2} + \binom{c}{2})\), and the corresponding precision profile
\[
w_P(a, c) = \max\!\left(0,\; k - d_P(a, c)\right), \qquad w_R(a, c) = \max\!\left(0,\; k - d_R(a, c)\right).
\]

**Proposition 1 (Universal Closure and Coordinate-Aligned Minimality of \(A_{b, p^k}\)).** *For every integer \(b \ge 2\), every prime \(p \mid b\) with \(r = v_p(b) \ge 1\), and every \(k \ge 1\), the finite abelian \(p\)-group*
\[
A_{b, p^k} = \bigoplus_{a, c \ge 0} \left(\mathbb{Z}/p^{w_P(a, c)}\mathbb{Z} \oplus \mathbb{Z}/p^{w_R(a, c)}\mathbb{Z}\right)
\]
*is closed under all \(b^2\) child maps \(M_{e_0, f_0}\), which determine \((P, R) \pmod{p^k}\) at all descendants. Moreover, \(A_{b, p^k}\) is the minimal coordinate-aligned (diagonal) quotient of \(\mathcal{J}\) with this property, and \(V_{b, p^k}\) is a canonical quotient of \(A_{b, p^k}\).*

*Proof.* Under \(M_{e_0, f_0}\), a term \(\alpha \binom{e}{s_x}\binom{f}{s_y} (X^{\delta_x} Y^{\delta_y} \tilde{Q})\) in \(Q'\) (\(Q, \tilde{Q} \in \{P, R\}\)) couples \((X^a Y^c Q')\) to \((X^{u + \delta_x} Y^{v + \delta_y} \tilde{Q})\) for \(0 \le u \le a\) and \(0 \le v \le c\) with integer coefficient \(\alpha\, c_u(b, a, s_x, e_0)\, c_v(b, c, s_y, f_0)\). Closure modulo \(p^{w_Q(a, c)}\) is equivalent to the valuation inequality
\[
d_{\tilde{Q}}(u + \delta_x, v + \delta_y) \le d_Q(a, c) + v_p(\alpha) + v_p(c_u(b, a, s_x, e_0)) + v_p(c_v(b, c, s_y, f_0))
\]
for every term and all \(0 \le u \le a,\; 0 \le v \le c\). Note that \(d_R(u, v) = d_P(u + 1, v)\).
- For \(Q = R\), all three terms of \(R'\) (\(R\), \(B XP\), \(e P\)) satisfy \(d_{\tilde{Q}}(u + \delta_x, v + \delta_y) \le d_R(u, v) \le d_R(a, c)\) identically for all \(u \le a, v \le c\), because \(d_P(u + 1, v) = d_R(u, v)\) and \(d_P(u, v) \le d_R(u, v)\).
- For \(Q = P\), rewrite \(d_{\tilde{Q}}(u + \delta_x, v + \delta_y) = r(\binom{u + \tilde{\delta}_x}{2} + \binom{v + \tilde{\delta}_y}{2})\), where \((\tilde{\delta}_x, \tilde{\delta}_y) = (\delta_x + \mathbf{1}_{\tilde{Q}=R},\, \delta_y)\). Inspecting all seven terms of \(P'\) shows that whenever \(\tilde{\delta}_x = 1\) we have \(s_x = 0\) (namely \(B YR, B^2 XYP, f R, f B XP\)), and whenever \(\tilde{\delta}_y = 1\) we have \(s_y = 0\) (namely \(B YR, B^2 XYP, e B YP\)). On each axis independently: if \(\tilde{\delta} = 0\), then \(\binom{u}{2} \le \binom{a}{2}\) and \(v_p(c_u) \ge 0\); if \(\tilde{\delta} = 1\) (so \(s = 0\)), then for all non-leading terms \(u \le a - 1\) we have \(\binom{u + 1}{2} \le \binom{a}{2}\) with \(v_p(c_u) \ge 0\), while for the leading term \(u = a\) we have \(\binom{a + 1}{2} - \binom{a}{2} = a\) and \(v_p(c_a(b, a, 0, e_0)) = v_p(b^a) = ra\). Summing the two axes proves the inequality for every term and every \((u, v)\).

For coordinate-aligned minimality, any closed diagonal quotient tracking \(P, R \pmod{p^k}\) has \(w_P(0, 0) \ge k\). Since \(p \nmid B\), the unique boundary couplings in \(P'\)—namely \(f B XP\) at \((c = 0, f_0 = 1, e_0 = 0)\) with leading coefficient \(B b^a\) and \(e B YP\) at \((a = 0, e_0 = 1, f_0 = 0)\) with leading coefficient \(B b^c\)—force by induction \(w_P(a, 0) \ge k - r\binom{a}{2}\) and \(w_P(0, c) \ge k - r\binom{c}{2}\) for all \(a, c \ge 0\). From this boundary, the unique diagonal term \(B^2 XYP\) in \(P'\) (leading coefficient \(B^2 b^{a+c}\)) forces \(w_P(a + 1, c + 1) \ge w_P(a, c) - r(a + c)\), establishing \(w_P(a, c) \ge k - d_P(a, c)\) for all \(a, c \ge 0\). Finally, \(f R\) at \((c = 0, f_0 = 1, e_0 = 0)\) (leading coefficient \(b^a\)) forces \(w_R(a, 0) \ge k - r\binom{a+1}{2}\), and \(B YR\) at \((a, c - 1)\) for all \(a \ge 0, c \ge 1\) (leading coefficient \(B b^{a+c-1}\)) forces \(w_R(a, c) \ge w_P(a, c - 1) - r(a + c - 1) = k - d_R(a, c)\). \(\square\)

Active generators of \(A_{b, p^k}\) lie in the quarter-disk \(\binom{a}{2} + \binom{c}{2} < k/r\), so as \(k \to \infty\) the generator count scales as \(N_k \sim \pi k / r\) and the bit-length as \(\log_p |A_{b, p^k}| \sim \frac{\pi}{2} k^2 / r\). Every single-step projection \(A_{b, p^k} \twoheadrightarrow A_{b, p^{k-1}}\) has an elementary abelian kernel \(\mathbb{F}_p^{N_k}\). Passing from \(A_{b, p^k}\) to the minimal observability quotient \(V_{b, p^k}\) removes all unobservable linear combinations (for example, at any odd prime \(b = p\), \(A_{p, p} \cong \mathbb{F}_p^6\) collapses to \(V_{p, p} \cong \mathbb{F}_p^4\)).

Finiteness of \(V_{b, p^k}\) immediately delivers three structural consequences:
1. **2D \([b, b]\)-automaticity:** Because \(V_{b, p^k}\) is finite and the framed root satisfies leading-zero invariance \(M_{0, 0}(s_0) = s_0\), the level-\(n\) grids \((P_n, R_n) \pmod{p^k}\) stabilize to a single infinite 2D array with finite \([b, b]\)-kernel—hence a 2D \([b, b]\)-automatic sequence in the sense of Salon (1986, 1987) and Allouche–Shallit (2003, Ch. 14).
2. **Exact rationality of bubble shares:** Choosing a uniform random point in \([0, 1]^2\) selects i.i.d. uniform child indices \((e_n, f_n) \in \{0, \dots, b - 1\}^2\), inducing a finite-state Markov chain on the reachable states \(S \subseteq V_{b, p^k}\) with stochastic transition operator \((P_{\mathrm{MC}} h)(x) = \frac{1}{b^2}\sum_{e, f} h(M_{e, f}(x))\) acting on \(\mathbb{Q}^S\). The Lebesgue measure \(\mu(b, p^k)\) of the union of all bubbles equals the absorption probability into \(\{0\}\), which solves a finite linear system over \(\mathbb{Q}\) and is therefore an **exact rational number**.
3. **Exact GD-IFS Hausdorff dimension of the non-bubble fractal:** When \(\{0\}\) is the unique absorbing strongly connected component (SCC) of \(S\), the non-bubble set is the limit set of a graph-directed iterated function system (GD-IFS) on the transient states \(S \setminus \{0\}\), where each directed edge labeled \((e, f)\) acts as a similarity of ratio \(1/b\) mapping \([0, 1]^2\) onto the base-\(b\) subsquare \([e/b, (e+1)/b] \times [f/b, (f+1)/b]\). All prerequisites of Mauldin and Williams (1988) [cite: 141, 428, 429] hold: (i) the transient subgraph has no sinks, because \(M_{e, f}(u) = 0\) for all \(e, f\) forces \(u\) to be a bubble and hence \(u = 0\) in \(V_{b, p^k}\); (ii) although \(A_{\mathrm{trans}}\) is a multigraph adjacency matrix (distinct \((e, f)\) may connect the same state pair), distinct edges map to subsquares with disjoint interiors, so the multigraph graph-directed open set condition (GD-OSC) holds automatically. Consequently, the symbolic transient locus has Hausdorff dimension \(\log_b(\rho(A_{\mathrm{trans}}))\), where \(\rho(A_{\mathrm{trans}})\) is the spectral radius of \(A_{\mathrm{trans}}\); because boundary overlaps along base-\(b\) grid lines form a countable union of \(1\)-dimensional segments, the geometric non-bubble fractal in \([0, 1]^2\) has exact Hausdorff dimension \(\log_b(\rho(A_{\mathrm{trans}}))\) whenever \(\log_b(\rho(A_{\mathrm{trans}})) > 1\).

**Regime (b): \(p \mid (b - 1)\) with \(r = v_p(b - 1) \ge 1\) (Linear \(p\)-Adic Jet Contraction).**
Here \(b \equiv 1 \pmod p\) is a \(p\)-adic unit while \(v_p(B) = r \ge 1\). In \(R'\) and \(P'\), every term increasing total jet order \(a + c\) by \(1\) carries a factor \(B\), and the term \(B^2 XYP\) increasing \(a + c\) by \(2\) carries \(B^2\). Consequently, total jet order \(a + c\) enters with precision \(\max(0, k - r(a + c))\), giving a **linear** truncation \(a + c < \lceil k / r \rceil\) and a finite quotient of \(p\)-group order \(p^{\Theta((k/r)^3)}\) (for instance, \(256\) states at \((b, m) = (3, 4)\)). At \(k = 1\), all \(X, Y\) couplings vanish modulo \(p\), recovering the 2D invertible \(\mathrm{SL}_2(\mathbb{F}_p)\) cocycle \((P, R) \mapsto (P + f(R + eP),\, R + eP)\) on \(\mathbb{F}_p^2\).

For arbitrary starting pictures whose top-edge pieces satisfy \(h(p, 0) \not\equiv 0 \pmod p\), this linear filtration yields a **sharp row-depth bubble-exclusion strip** \(0 \le q < \lceil k / r \rceil\):
- *Obstruction inside the strip:* If cell \((p, q)\) is a bubble modulo \(p^k\), then since \(b^j\) is invertible modulo \(p^k\) and \(v_p(B) = r\), the same induction as in `co-scientist-brief.md` yields \(Y^j T_e \equiv 0\) and \(Y^j P \equiv 0 \pmod{p^{k - jr}}\) for all \(0 \le j \le \lceil k / r \rceil - 1\). Because \(k - jr \ge 1\), if \(q < \lceil k / r \rceil\) then \(Y^j P(p, q) \equiv 0 \pmod p\) for \(0 \le j \le q\); the triangular binomial system then forces \(h(p, 0) = P(p, 0) \equiv 0 \pmod p\), a contradiction.
- *Sharpness via minimal interior-zero counterexamples:* Bubbles can appear immediately at \(q = \lceil k / r \rceil\):
  - At \((b, m) = (3, 2)\) (\(r = 1, k = 1, \lceil k / r \rceil = 1\)), setting \(h(0, 0) = 1\), \(h(0, 1) = 1\), \(v(0, 1) = 0\) gives \(P(0, 1) \equiv R(0, 1) \equiv 0 \pmod 2\), making cell \((0, 1)\) at \(q = 1\) an immediate bubble.
  - At \((b, m) = (3, 4)\) (\(r = 1, k = 2, \lceil k / r \rceil = 2\)), setting column \(p = 0\) to \((h(0, 0), h(0, 1), h(0, 2)) = (1, 0, 3)\) and \((v(0, 0), v(0, 1), v(0, 2)) = (1, 1, 0)\) gives \(P(0, 2) \equiv R(0, 2) \equiv 0 \pmod 4\), \(XP = XR = 0\), and \(YP(0, 2) = YR(0, 2) = 2 \equiv 0 \pmod 2\). Direct verification of the linear-truncation equations shows all descendants of \((0, 2)\) retain \(P' \equiv R' \equiv 0 \pmod 4\) and order-\(1\) jets \(\equiv 0 \pmod 2\), making cell \((0, 2)\) at \(q = 2\) a mod-\(4\) bubble despite the odd top edge \(h(0, 0) = 1\).

**Regime (c): \(p \nmid b(b - 1)\) (Infinite-Dimensional Observability).**
Both \(b\) and \(B = b - 1\) are units modulo \(p\). Repeated pullbacks generate all \(Y^j P_{0, 0}\) (\(j \ge 0\)), making \(\mathcal{O}_{b, p}\) infinite-dimensional and obstructing bubbles at every row \(q \ge 0\) whenever \(h(p, 0) \not\equiv 0 \pmod p\).

---

### 2. Verified Finite-State Invariants and the Complete Resolution of \(\mu(2, 8) = 17/40\)

#### 2.1 Verified Finite-State Invariants Across \((b, p^k)\)
Direct symbolic construction of \(\mathcal{O}_{b, p^k}\) via Smith/Howell normal form, breadth-first reachability from the framed root \(s_0\), Tarjan SCC decomposition, and sparse spectral computation yields the following independently verified invariants:

| \((b, p^k)\) | \(\mathcal{O}_{b, p^k}\) invariant factors | \(\lvert V_{b, p^k} \rvert\) | Reachable in \(V_{b, p^k}\) | Closed SCCs (size, type) | Bubble share \(\mu\) | Transient \(\rho\) / \(\dim_H\) |
| :--- | :--- | :---: | :---: | :--- | :---: | :---: |
| \((2, 2)\) | \((\mathbb{Z}/2)^6\) | \(2^6\) | \(35\) | \((1, \text{bubble})\) | \(1\) (exact) | \(3.84937692\dots\) / \(1.94462494\dots\) |
| \((2, 4)\) | \((\mathbb{Z}/4)^6 \oplus (\mathbb{Z}/2)^5\) | \(2^{17}\) | \(3{,}444\) | \((1, \text{bubble})\) | \(1\) (exact) | \(3.84937692\dots\) / \(1.94462494\dots\) |
| \((2, 8)\) | \((\mathbb{Z}/8)^6 \oplus (\mathbb{Z}/4)^5 \oplus (\mathbb{Z}/2)\) | \(2^{29}\) | \(739{,}032\) | \((1, \text{bubble}), (151, \text{trap})\) | \(17/40\) (exact) | Non-bubble measure \(23/40\) |
| \((3, 3)\) | \((\mathbb{Z}/3)^4\) | \(3^4\) | \(65\) | \((1, \text{bubble})\) | \(1\) (exact) | \(8.34003745\dots\) / \(1.93067903\dots\) |
| \((3, 9)\) | \((\mathbb{Z}/9)^4 \oplus (\mathbb{Z}/3)^6\) | \(3^{14}\) | \(25{,}909\) | \((1, \text{bubble})\) | \(1\) (exact) | — |
| \((3, 27)\) | \(\dim_{\mathbb{F}_3} \ker(V_{3,27}\to V_{3,9}) = 12\) | \(3^{26}\) | \(> 10^5\) | \((1, \text{bubble})\) in kernel | \(1\) (exact) | — |
| \((4, 32)\) | \(0\) inv. functionals on \(K_5\) | — | — | \((1, \text{bubble})\) | \(1\) (exact) | — |
| \((5, 5)\) | \((\mathbb{Z}/5)^4\) | \(5^4\) | \(625\) | \((1, \text{bubble})\) | \(1\) (exact) | \(24.36950163\dots\) / \(1.98412899\dots\) |

Two structural highlights stand out in the measure-\(1\) bubble regimes:
- **Conant gasket Hausdorff dimension and OEIS A328078:** At \((2, 2)\), the transient spectral radius \(\rho = 3.849376920744\dots\) yields the exact Hausdorff dimension \(\dim_H = \log_2(\rho) = 1.944624942924\dots\) of the baseline Conant gasket. This \(\rho\) equals the reciprocal square of the smallest-modulus root of \(1 - x - 2x^2 + 2x^3 - 4x^4 + 4x^6 - 4x^7\)—the degree-\(7\) factor of the conjectural OEIS A328078 half-generation generating-function denominator \((1 - x)(1 + x^2)(1 - 2x^2)(1 - x - 2x^2 + 2x^3 - 4x^4 + 4x^6 - 4x^7)\)—or equivalently, the square of the dominant root of the corresponding reciprocal polynomial \(x^7 - x^6 - 2x^5 + 2x^4 - 4x^3 + 4x - 4\).
- **Spectral invariance from \((2, 2)\) to \((2, 4)\):** Because \(\pi: V_{2, 4} \twoheadrightarrow V_{2, 2}\) is a finite-to-one deterministic (right-resolving) graph factor map with identical edge labels \((e, f)\), the fiber over any nonzero mod-\(2\) SCC automatically has relative spectral radius \(1\). The nontrivial content of the verified equality \(\rho(A_{\mathrm{trans}}(2, 4)) = \rho(A_{\mathrm{trans}}(2, 2))\) is that \(\ker(\pi) \setminus \{0\}\)—the fiber over the mod-\(2\) bubble state \(0\), which contains a \(34\)-state SCC attaining \(3.84937692\dots\)—has spectral radius at most \(\rho(A_{\mathrm{trans}}(2, 2))\).

#### 2.2 Complete Proof of \(\mu(2, 8) = 17/40\) and the \(48\)-Class Lumped Quotient
Direct Smith normal form computation gives \(\mathcal{O}_{2, 8} \cong (\mathbb{Z}/8\mathbb{Z})^6 \oplus (\mathbb{Z}/4\mathbb{Z})^5 \oplus (\mathbb{Z}/2\mathbb{Z})\), whose unique order-\(2\) cyclic summand is generated by
\[
\Phi = 4\,(X + 1) Y^2 T_0 \pmod 8.
\]
Let \(\pi_3: V_{2, 8} \twoheadrightarrow V_{2, 4}\) be the mod-\(4\) reduction map, with kernel \(K = \ker(\pi_3) = V_{2, 8}[2]\) of size \(2^{12} = 4{,}096\). Because \((2, 4)\) has bubble share \(1\) with unique absorbing state \(0 \in V_{2, 4}\) (and exhaustive backward BFS confirms all states of \(A_{2, 4}\) reach \(0\), so even arbitrary starting pictures in \((2, 8)\) enter \(K\) almost surely), almost every point in \([0, 1]^2\) lands in \(K\) at an almost-surely finite stopping time \(\tau\).

Exhaustive Tarjan SCC analysis over all \(4{,}096\) states of \(K\) establishes two exact facts:
1. \(K\) contains **exactly two** closed SCCs: the bubble state \(\{0\}\) (size \(1\)) and a single non-bubble trap of size \(151\).
2. On \(K\), \(\Phi = 4(X + 1) Y^2 T_0 \pmod 8\) is the **unique** nonzero linear functional invariant under all four child maps \(M_{e, f}\), taking value \(0\) on \(\{0\}\) (and on the entire \(2{,}048\)-state basin of \(\{0\}\)) and value \(4\) on all \(151\) states of the trap (and its entire \(2{,}048\)-state basin).

Computing the global pullbacks of \(\Phi\) on \(V_{2, 8}\) yields four affine \(\mathbb{F}_2\)-cocycle identities:
\[
\begin{aligned}
M_{0,0}^T(\Phi) - \Phi &\equiv 4\,(Y T_0 + Y^2 R) \pmod 8, &
M_{0,1}^T(\Phi) - \Phi &\equiv 4\,(X Y T_0 + Y R + Y^2 R) \pmod 8, \\
M_{1,0}^T(\Phi) - \Phi &\equiv 0 \pmod 8, &
M_{1,1}^T(\Phi) - \Phi &\equiv 4\,(X + 1) Y T_0 \pmod 8.
\end{aligned}
\]
(Note on representative dependence: modulo \(2\mathcal{O}_{2, 8}\), \(\Phi\) agrees on \(K\) with \(4(X Y^2 R + X^2 Y^2 P) \pmod 8\), which is the form emerging directly in the coordinate-aligned kernel \(K_3 \subset A_{2, 8}\); however, the two differ by \(4 Y^2 T_0 \in 2\mathcal{O}_{2, 8}\) on \(V_{2, 8}\), so their global cocycle increments differ—for \(4(X Y^2 R + X^2 Y^2 P)\), \(M_{0,0}^T - \mathrm{id}\) vanishes instead of \(M_{1,0}^T - \mathrm{id}\).)

Every right-hand side \(\delta_{e, f}\) above is \(2\) times an element of \(\mathcal{O}_{2, 4}\), so \(\Phi' - \Phi \pmod 8\) factors globally through \(\pi_3: V_{2, 8} \twoheadrightarrow V_{2, 4}\). Hence the signed expectation \(z(s) = \mathbb{E}[(-1)^{\Phi_{\tau}/4} \mid s_0 = s]\) solves a \(3{,}444\)-state sparse linear system over \(\mathbb{Q}\) on \(V_{2, 4}\) (equivalently a \(7{,}006\)-state system on \(A_{2, 4} \times \mathbb{F}_2\)). Solving this system exactly over \(\mathbb{Q}\) yields \(z(s_0) = -3/20\) and therefore
\[
\mu(2, 8) = \frac{1 + z(s_0)}{2} = \frac{17}{40}.
\]
Remarkably, while forward partition-refinement lumping of the signed chain on \(V_{2, 4}\) itself reduces \(3{,}444\) states only to \(1{,}694\) classes, the solution vector \(z(s)\) takes only **\(13\) distinct rational values**, all with denominators dividing \(20\). The reason is revealed by passing from \(V_{2, 4}\) to the compact **\(510\)-state mod-\(2\) congruence quotient** tracking only the mod-\(2\) parity functionals that drive the cocycle increments \(\delta_{e, f}\): exact bisimulation lumping collapses this \(510\)-state quotient to just **\(48\) classes** (\(46\) transient \(+\) \(2\) absorbing), directly explaining the small denominator \(40\).

Finally, this exact cocycle closes the proof of the empirical observation in `co-scientist-brief.md` ("cell fates are decided by the parity of \(X^2 Y^2 P\) once all other prefix sums of order at most \(2\) are even"). Requiring all other order-\(\le 2\) prefix sums to be even defines a \(64\)-state subset \(U \subseteq V_{2, 4}\) (\(42\) reachable, of which only \(0\) lies in \(K\)). Direct verification shows that \(U\) is **forward-invariant** under all four \(M_{e, f}\) and **annihilates all four cocycle increments** \(\delta_{e, f}\); hence once a cell enters \(U\), \(\Phi\) is frozen at \(4 X^2 Y^2 P \pmod 8\) all the way to absorption in \(K\), proving the brief's empirical rule.

---

### 3. The \(b \equiv 2 \pmod 4\) Arithmetic Selection Rule and the Non-Split \(2\)-Adic Tower

#### 3.1 Exact Selection Rule for Single-Step Kernel Trapping
Why does a non-bubble trap appear at \((2, 8)\) yet fail to appear at \((3, 27)\) or \((4, 32)\)? For any \(b \ge 2\) and \(p \mid b\) with \(r = v_p(b) \ge 1\), the coordinate \(X^2 Y^2 P\) first attains positive precision in \(A_{b, p^k}\) at \(k = 2r + 1\) (since \(d_P(2, 2) = 2r\)). On the single-step kernel \(K_{2r+1} = \ker(A_{b, p^{2r+1}} \to A_{b, p^{2r}})\), the diagonal self-coupling coefficient of \(X^2 Y^2 P\) in \((X^2 Y^2 P)'\) comes from the \(B^2 XYP\) term in \(P'\) and equals
\[
B^2 \, c_1(b, 2, 0, e_0) \, c_1(b, 2, 0, f_0) \pmod p, \qquad
c_1(b, 2, 0, f_0) = b f_0 + \binom{b}{2} \equiv \binom{b}{2} \pmod b.
\]
Because \(v_p(\binom{b}{2}) = r - \mathbf{1}_{p = 2}\), we have \(v_p(c_1(b, 2, 0, f_0)) = 0\) if and only if \(p = 2\) and \(r = 1\)—that is, **if and only if \(p = 2\) and \(b \equiv 2 \pmod 4\)**.

Direct linear-algebraic and SCC computations confirm this selection rule across bases:
- **Even bases with \(b \equiv 2 \pmod 4\):** Both \((2, 8)\) and \((6, 8)\) have a \(1\)-dimensional common \(1\)-eigenspace on \(K_3\), spanned by the exact same functional \(\Phi = X^2 Y^2 P + X Y^2 R \pmod 2\).
- **Odd primes and \(4 \mid b\):** The common \(1\)-eigenspace has dimension \(0\) (with \((X^2 Y^2 P)' \equiv 0\) identically) on \(K_{2r+1}\) for \((3, 27)\), \((5, 125)\), \((4, 32)\), and \((6, 27)\), as well as on \(\ker(V_{3, 81} \to V_{3, 27})\) (\(\dim_{\mathbb{F}_3} = 14\)), \(\ker(V_{5, 25} \to V_{5, 5})\) (\(\dim_{\mathbb{F}_5} = 8\)), and \(\ker(V_{5, 125} \to V_{5, 25})\) (\(\dim_{\mathbb{F}_5} = 11\)). Moreover, exhaustive Tarjan SCC analysis over all \(3^{12} = 531{,}441\) states of \(\ker(V_{3, 27} \to V_{3, 9})\) confirms that \(\{0\}\) is the unique closed SCC, proving **\(\mu(3, 27) = 1\)**, and likewise **\(\mu(4, 32) = 1\)**.

*(Note also that the lower-order valuation drop \(v_2(\binom{b}{2}) = v_2(b) - 1 < v_2(b)\) occurs for every even base \(b\) whenever \(2 \mid m\), expanding \(\mathcal{O}_{b, 2^k}\) relative to odd primes—e.g. \(6\) generators for \(\mathcal{O}_{2, 2}\) vs. \(4\) for \(\mathcal{O}_{3, 3}\) and \(\mathcal{O}_{5, 5}\)—whereas surviving mod-\(2\) self-coupling on \(K_{2r+1}\) requires the sharper condition \(b \equiv 2 \pmod 4\).)*

#### 3.2 Non-Split Extension Structure and Higher-Order Deformation in the \((2, 2^k)\) Tower
Extending the kernel analysis up the \(2\)-adic tower \(m = 2^k\) reveals three subtle algebraic phenomena verified by direct computation:
1. **Non-split extension at \((2, 16)\):** Exhaustive SCC analysis of \(K_4 = \ker(V_{2, 16} \to V_{2, 8})\) (\(2^{17} = 131{,}072\) states) confirms a unique nonzero \(M_{e, f}\)-invariant \(\mathbb{F}_2\)-functional—the \(2^1\)-bit of \(\Phi\)—which splits \(K_4\) cleanly into \(\{0\}\) and a single \(151\)-state non-bubble trap with zero intermediate-probability states. Furthermore, \(\Phi' - \Phi \pmod 4\) factors globally through \(\pi_4: V_{2, 16} \twoheadrightarrow V_{2, 8}\), defining an exact quotient \(Q_4\) of order \(2|V_{2, 8}|\). Crucially, however, \(Q_4\) is a **non-split** abelian group extension
   \[
   0 \longrightarrow \mathbb{F}_2 \longrightarrow Q_4 \longrightarrow V_{2, 8} \longrightarrow 0,
   \]
   *not* the direct product \(V_{2, 8} \times \mathbb{F}_2\), because \(\Phi \pmod 2\) is already determined in \(V_{2, 8}\) and the generator \(e_{P(2, 2)}\) has order \(4\) in \(Q_4\) despite having order \(2\) in \(V_{2, 8}\).
2. **Obstruction to a conserved \(\mathbb{Z}/4\mathbb{Z}\)-lift on \(\ker(V_{2, 16} \to V_{2, 4})\):** No conserved \(\mathbb{Z}/4\mathbb{Z}\)-valued linear functional lifting \(\Phi \pmod 2\) exists on the two-step kernel \(\ker(V_{2, 16} \to V_{2, 4})\) (nor does a \(\mathbb{Z}_2\)-valued conserved lift exist on \(\ker(\widehat{A}_{2, 2} \to A_{2, 4})\)). Computing the exact \(2\)-adic Smith normal form of the coinvariants of \(\ker(A_{2, 2^k} \to A_{2, 4})\) under \(\{M_{00}, M_{01}, M_{10}, M_{11}\}\) gives \(\mathbb{Z}/2\mathbb{Z}\) (not \(\mathbb{Z}/2^{k-2}\mathbb{Z}\)) for every \(k \in \{3, 4, 5, 6\}\); the obstruction is already visible on \(e_{P(2, 2)}\), whose diagonal coefficient is \(25 \equiv 1 \pmod 4\) in \(M_{00}\) versus \(31 \equiv 3 \pmod 4\) in \(M_{01}\) and \(M_{10}\).
3. **Order-\(5\) jet deformation at \((2, 32)\):** On the single-step kernel \(K_5 = \ker(A_{2, 32} \to A_{2, 16})\), bare two-term \(\Phi = X^2 Y^2 P + X Y^2 R \pmod 8\) fails to remain invariant: under every child map, \(\Phi' - \Phi \pmod 8\) acquires four newly activated order-\(5\) jet terms, \(4(X^3 Y^2 P + X^2 Y^3 P + X^2 Y^2 R + X Y^3 R) \pmod 8\). A unique \(1\)-dimensional invariant \(\mathbb{F}_2\)-functional \(\Phi_5\) still exists on \(K_5\) (and likewise \(\Phi_6\) on \(K_6\)), but only after deforming \(\Phi\) by higher-order jet corrections.

#### 3.3 Asymptotic Caveats and Computational Scalability
Even if every single-step kernel \(K_k\) (\(k \ge 3\)) carries a unique deformed invariant \(\Phi_k\) splitting the surviving bubble basin, deducing a geometric decay law such as \(\mu(2, 2^k) = O(2^{-k})\) requires an **unproved statistical assumption**: that the entry distribution of \(\Phi_k \in \mathbb{F}_2\) upon hitting \(K_k\) neither concentrates on a \(2\)-adic atom at \(0\) nor develops growing bias as \(k \to \infty\) (at \(k = 3\) the distribution is already non-uniform, \(17/40 \neq 1/2\)).

Computationally, the ambient state space grows as \(|V_{2, 2^k}| = 2^{17}, 2^{29}, 2^{46}, 2^{65}, 2^{84}\) for \(k = 2, \dots, 6\), and naive BFS already exceeds \(739{,}032\) states at \((2, 8)\), rendering unreduced enumeration intractable for \(k \ge 5\). At \((2, 16)\), however, the mod-\(4\) analog of the \(510\)-state \((2, 8)\) reduction yields a **\(37\)-bit mod-\(4\) congruence-cascade quotient** of \(V_{2, 16}\) with \(117{,}784\) reachable states that bisimulation-lumps to **\(4{,}386\) classes**—providing a concrete, tractable multi-modular rational-solve route to the exact rational value of \(\mu(2, 16)\).

---

### 4. Exact Matrix Mahler Formulation and Generalization to Arbitrary Commutative Rings

#### 4.1 Bivariate Triangular Matrix Mahler Equation
Extending the baseline \((b, m)\) recurrence from the unit square to the infinite quadrant \(\mathbb{N}^2\) with initial generating vector \(F_0(x, y) = (1, 1)^T\) (which agrees with the finite \(b^n \times b^n\) grid modulo the ideal \((x^{b^n}, y^{b^n})\)), let \(F_n(x, y) = (P_n(x, y), R_n(x, y))^T \in \mathbb{Z}[[x, y]]^2\). Because \(X\) and \(Y\) act on formal power series as multiplication by \(x/(1 - x)\) and \(y/(1 - y)\), summing the recurrence over \(0 \le e, f < b\) yields an exact \(2 \times 2\) triangular matrix Mahler functional equation in \(\mathbb{Z}[[x, y]]^2\):
\[
F_{n+1}(x, y) = A(x, y)\, F_n(x^b, y^b), \qquad
A(x, y) = [b]_x [b]_y
\begin{pmatrix} 1 & \frac{y[b-1]_y}{(1-y)[b]_y} \\ 0 & 1 \end{pmatrix}
\begin{pmatrix} 1 & 0 \\ \frac{x[b-1]_x}{(1-x)[b]_x} & 1 \end{pmatrix},
\]
where \([k]_x = (1 - x^k)/(1 - x)\). This identity is exact over \(\mathbb{Z}[[x, y]]^2\) and faithfully encodes the order of vertical and horizontal ray weaving.

Examining the rational transfer matrix \(A(x, y)\) in local Laurent coordinates \(u = 1 - x,\; v = 1 - y\) (restricted strictly to the rational entries of \(A(x, y)\), since \(F_\infty(x, y)\) has no formal power-series expansion at the poles \(u = 0, v = 0\)) clarifies why no single Christol–Salon or Denef–Lipshitz theorem yields the coprime no-bubble theorem at once: \(F_\infty(x, y)\) is a \(b\)-Mahler series rather than an algebraic power series over \(\mathbb{Z}_p\), and our 2D \(b\)-automaticity for \(p \mid b\) is proved directly from finiteness of \(V_{b, p^k}\) and leading-zero invariance \(M_{0, 0}(s_0) = s_0\), without invoking algebraic-series Cartier-operator theorems.

#### 4.2 Arbitrary Commutative Rings \(R\) and Profinite \(\mathbb{Z}_p\)-Dynamics
Because the child matrices \(M_{e, f}\) have integer entries, the \((b, m)\) recurrence is \(\mathbb{Z}\)-linear and sees only the additive abelian group \((R, +)\) of any coefficient ring \(R\). Over an arbitrary commutative ring \(R\), \(M_{e, f}\) acts on \(\mathcal{J}_R = R^{\mathbb{N}^2 \times \{P, R\}}\) and descends to the canonical quotient \(\mathcal{J}_R / \mathcal{O}_{b, R}^\perp\). However, the duality isomorphism \(\mathcal{J}_R / \mathcal{O}_{b, R}^\perp \cong \mathrm{Hom}_R(\mathcal{O}_{b, R}, R)\) established in Section 1.2 relies crucially on the self-injectivity of \(\mathbb{Z}/m\mathbb{Z}\). Over non-self-injective rings such as \(\mathbb{Z}\) or \(\mathbb{Z}_p\), the exact sequence \(0 \to \mathcal{O}_{b, R} \to \mathcal{F}_R \to \mathcal{F}_R / \mathcal{O}_{b, R} \to 0\) gives an embedding
\[
0 \longrightarrow \mathcal{J}_R / \mathcal{O}_{b, R}^\perp \longrightarrow \mathrm{Hom}_R(\mathcal{O}_{b, R}, R) \longrightarrow \mathrm{Ext}^1_R(\mathcal{F}_R / \mathcal{O}_{b, R}, R) \longrightarrow 0
\]
with **nonzero cokernel** \(\mathrm{Ext}^1_R(\mathcal{F}_R / \mathcal{O}_{b, R}, R)\) whenever \(\mathcal{F}_R / \mathcal{O}_{b, R}\) has torsion (already witnessed at \(b = 2\) by the order-\(2\) summands of \(\mathcal{O}_{2, 4}\)).

Over the \(p\)-adic integers \(\mathbb{Z}_p\), the compatible projections \(V_{p, p^{k+1}} \twoheadrightarrow V_{p, p^k}\) define a profinite dynamical system on \(\widehat{V}_p = \varprojlim_k V_{p, p^k}\). This exposes a sharp distinction between finite-level bubbles and profinite convergence:
- **Finite-level \(\mathbb{Z}_p\)-bubbles are empty (measure \(0\)):** Because \(\mathbb{Z} \hookrightarrow \mathbb{Z}_p\) is injective, a cell of the framed unit square hitting \(0 \in \widehat{V}_p\) at a finite level would be a \(\mathbb{Z}\)-bubble, contradicting the coprime no-bubble theorem modulo any prime \(L \nmid p\).
- **Profinite convergence to \(0\):** The Lebesgue measure of points in \([0, 1]^2\) whose trajectory converges to \(0\) in the profinite topology of \(\widehat{V}_p\) equals the non-increasing limit \(\lim_{k \to \infty} \mu(p, p^k)\). Whether this limit is \(0\) or strictly positive at \(p = 2\), and what finite-level bounds control its convergence rate, remain open.

---

### 5. Provenance Summary and Bounded Falsifiable Conjectures

#### 5.1 Provenance Ledger
- **Established prior art:** The baseline \((2, 2)\) Conant gasket (Conant 2019; algebraic weaving formulation in McIlroy 2023 [cite: 154]), the empirical/conjectural region-count recurrence OEIS A328078 and bisection A328080 [cite: 151], the baseline \((b, m)\) recurrence, 1D \(s = 0\) lift lemma, coprime no-bubble theorem, and numerical \((2, 16)\) share \(\approx 0.2138787\) (`co-scientist-brief.md`), multidimensional \(b\)-automaticity via finite \([b, b]\)-kernels (Salon 1986, 1987; Allouche and Shallit 2003, Ch. 14), and GD-IFS Hausdorff dimension (Mauldin and Williams 1988) [cite: 141, 428, 429].
- **Algebraically proved and computationally verified here:** Exact locality of \(M_{e, f}\) on \(\mathcal{J}_m\); the observability quotient \(V_{b, m}\) and \(\mathrm{Ext}^1\) obstruction over non-self-injective rings; Proposition 1 (universal closure and coordinate-aligned minimality of \(A_{b, p^k}\)); the linear truncation and sharp strip \(0 \le q < \lceil k / r \rceil\) for \(p \mid (b - 1)\) with counterexamples at \((3, 2)\) and \((3, 4)\); rationality of all \(\mu(b, p^k)\) and GD-IFS Hausdorff dimensions; the Section 2 table including \(\mu(2, 8) = 17/40\) (exact \(\mathbb{Q}\)-solve), the \(48\)-class lumped mod-\(2\) quotient, and the \(64\)-state closure proof of the brief's empirical mod-\(2\) rule; the \(b \equiv 2 \pmod 4\) selection rule on \(K_{2r+1}\), \(\mu(3, 27) = \mu(4, 32) = 1\), the non-split extension \(Q_4\), the \(\mathbb{Z}/2\mathbb{Z}\) coinvariant obstruction on \(\ker(V_{2, 16} \to V_{2, 4})\), the order-\(5\) deformation \(\Phi_5\) on \(K_5\), and the exact \(2 \times 2\) matrix Mahler equation.

#### 5.2 Bounded, Falsifiable Conjectures
1. **Conjecture 1 (Trapping at \((6, 8)\)):** Because \((6, 8)\) shares the exact \(1\)-dimensional invariant functional \(\Phi = X^2 Y^2 P + X Y^2 R \pmod 2\) on \(K_3\), we conjecture that \((6, 8)\) has a strictly positive-measure trapping set with exact rational bubble share \(\mu(6, 8) \in (0, 1)\).
   - *Bounded test & falsification:* Compute the reachable graph of \(V_{6, 4}\) (at most \(54{,}016\) states in \(A_{6, 4}\)), verify whether \((6, 4)\) collapses to unique absorbing state \(0\) and whether \(\Phi' - \Phi \pmod 2\) factors globally through \(V_{6, 4}\), and solve the resulting \(\mathbb{F}_2\)-cocycle absorption system over \(\mathbb{Q}\). Finding \(\mu(6, 8) = 1\) (e.g., if all reachable paths enter \(K_3\) with \(\Phi = 0\)) or finding non-factorization through \(V_{6, 4}\) falsifies the conjecture.
2. **Conjecture 2 (Exact rational \(\mu(2, 16)\) via the \(4{,}386\)-class cascade quotient):** Solving the exact rational absorption system on the \(4{,}386\)-class bisimulation-lumped \(37\)-bit mod-\(4\) congruence-cascade quotient of \(V_{2, 16}\) (using multi-modular sparse linear algebra) will yield the exact rational value of \(\mu(2, 16)\), agreeing with the empirical value \(\approx 0.2138787\) from `co-scientist-brief.md` to all reported digits.
   - *Bounded test & falsification:* Execute the multi-modular \(\mathbb{Q}\)-solve on the \(4{,}386 \times 4{,}386\) sparse system (with cross-check via high-precision floating-point iteration on the \(117{,}784\)-state unlumped quotient). Disagreement with \(0.2138787\) beyond sampling/truncation error would falsify completeness of the \(37\)-bit mod-\(4\) cascade reduction.
3. **Conjecture 3 (Deformed invariant functionals \(\Phi_k\) and absence of low-power odd-prime traps):** In the \((2, 2^k)\) tower, every single-step kernel \(K_k = \ker(V_{2, 2^k} \to V_{2, 2^{k-1}})\) for \(k \in \{5, 6, 7\}\) carries a unique \(1\)-dimensional deformed invariant \(\mathbb{F}_2\)-functional \(\Phi_k\) separating \(\{0\}\) from a unique non-bubble closed SCC of size \(151\); conversely, at bounded odd-prime moduli \((3, 81)\) and \((5, 25)\), the absence of \(1\)-dimensional invariant functionals on the single-step kernels reflects the absence of any higher-dimensional non-bubble closed SCC, so \(\mu(3, 81) = \mu(5, 25) = 1\).
   - *Bounded test & falsification:* Compute the explicit deformed functionals \(\Phi_5, \Phi_6, \Phi_7\) via sparse \(\mathbb{F}_2\) nullspace computation on \(K_5, K_6, K_7\), and test for non-bubble closed SCCs inside \(\ker(V_{5, 25} \to V_{5, 5})\) (\(5^8 = 390{,}625\) states—directly tractable via Tarjan SCC). Finding a non-bubble closed SCC in \(\ker(V_{5, 25} \to V_{5, 5})\), or finding a second independent invariant functional or trap size \(\neq 151\) on \(K_5\), directly refutes Conjecture 3.

## Evidence and Assessment

### Key Strengths

1. **Exact Local Jet-Space Formulation and Observability Quotient (Sections 1.1–1.2)**
   * Lifting the nonlocal $(b, m)$ ray-crossing recurrence to the prefix-sum jet space $\mathcal{J}_m = (\mathbb{Z}/m\mathbb{Z})^{\mathbb{N}^2 \times \{P, R\}}$ via the binomial-basis expansion and the 1D polynomial-lift formula produces coordinate- and level-independent row-finite linear maps $M_{e_0, f_0}: \mathcal{J}_m \to \mathcal{J}_m$ and finitely supported dual pullbacks $M_{e_0, f_0}^T: \mathcal{F}_m \to \mathcal{F}_m$. Independent symbolic and numerical checks against direct 2D grid simulations confirm the visibility reduction ($P = T_e = 0 \iff P = T_0 = 0$), the $s = 1$ leading lift coefficient $c_j(b, j, 1, f_0) = \binom{b}{2}b^{j-1}$, boundary compatibility at $p = 0$ and $q = 0$, and exact agreement of $M_{e_0, f_0}$ with direct grid prefix sums.
   * Invoking the self-injectivity of $\mathbb{Z}/m\mathbb{Z}$ to establish $\mathcal{J}_m / \mathcal{O}_{b, m}^\perp \cong V_{b, m} := \mathrm{Hom}_{\mathbb{Z}/m\mathbb{Z}}(\mathcal{O}_{b, m}, \mathbb{Z}/m\mathbb{Z})$ is valid even when $\mathcal{O}_{b, m}$ is infinitely generated. The unique bubble state $0 \in V_{b, m}$, framed-root leading-zero invariance $M_{0,0}(s_0) = s_0$, CRT decomposition $V_{b, m} \cong \prod_i V_{b, p_i^{k_i}}$, mod-$L$ vs. mod-$m$ bubble counterexamples ($(3, 6, 2)$ and $(2, 15, 3)$), and subdirect-product dynamical coupling (confirmed at $(6, 6)$, where the coupled reachable set has $4{,}632$ states versus $48 \times 113 = 5{,}424$) are all independently verified.

2. **Unified Three-Regime Prime-Power Classification and Proposition 1 (Section 1.3)**
   * **Regime (a) ($p \mid b$, $r = v_p(b) \ge 1$):** Independent first-principles computation confirms both universal closure and coordinate-aligned minimality of $A_{b, p^k}$ under the quadratic deficit profile $d_P(a, c) = r(\binom{a}{2} + \binom{c}{2})$, $d_R(a, c) = d_P(a+1, c)$, as well as the asymptotic scaling $N_k \sim \pi k / r$, $\log_p |A_{b, p^k}| \sim \frac{\pi}{2} k^2 / r$, the elementary abelian single-step kernel $\mathbb{F}_p^{N_k}$, and the odd-prime collapse $A_{p, p} \cong \mathbb{F}_p^6 \to V_{p, p} \cong \mathbb{F}_p^4$.
   * **Dynamical and geometric consequences:** Exact rationality of $\mu(b, p^k)$ via absorbing Markov chains on $V_{b, p^k}$, 2D $[b, b]$-automaticity of $(P_n, R_n) \pmod{p^k}$ via finite-state stabilization (with the minor caveat noted below regarding $V_{b, p^k}$ vs. $A_{b, p^k}$), and the GD-IFS Hausdorff dimension formula $\log_b(\rho(A_{\mathrm{trans}}))$ via Mauldin and Williams (1988) (including the no-sink property on $S \setminus \{0\}$ and multigraph GD-OSC) are rigorously established.
   * **Regime (b) ($p \mid b - 1$) and Regime (c) ($p \nmid b(b - 1)$):** Independent checks verify the linear contraction precision profile $\max(0, k - r(a + c))$ (e.g., $256$ states at $(3, 4)$), the $k = 1$ reduction to the $\mathrm{SL}_2(\mathbb{F}_p)$ cocycle, the row-depth bubble-exclusion strip $0 \le q < \lceil k/r \rceil$, the explicit minimal counterexamples at $(3, 2)$ ($q = 1$) and $(3, 4)$ ($q = 2$), and the infinite-dimensionality of $\mathcal{O}_{b, p}$ in Regime (c).

3. **Verified Finite-State Invariants, Conant Gasket Hausdorff Dimension, and Exact Proof of $\mu(2, 8) = 17/40$ (Section 2)**
   * Independent first-principles construction reproduces every verified entry of the Section 2.1 table for $(2, 2)$, $(2, 4)$, $(3, 3)$, $(3, 9)$, $(3, 27)$, and $(5, 5)$, along with $\mathcal{O}_{2, 8} \cong (\mathbb{Z}/8)^6 \oplus (\mathbb{Z}/4)^5 \oplus (\mathbb{Z}/2)$ and $|V_{2, 2^k}| = 2^{17}, 2^{29}, 2^{46}, 2^{65}, 2^{84}$ for $k = 2, \dots, 6$. (The reachable BFS count $739{,}032$ at $(2, 8)$ was not independently recomputed.)
   * The Conant gasket Hausdorff dimension $\dim_H = \log_2(\rho) = 1.944624942924\dots$ ($\rho = 3.849376920744\dots$) is independently confirmed, together with its exact algebraic match to the degree-$7$ factor $1 - x - 2x^2 + 2x^3 - 4x^4 + 4x^6 - 4x^7$ of the conjectural OEIS A328078 denominator and the spectral invariance $\rho(A_{\mathrm{trans}}(2, 4)) = \rho(A_{\mathrm{trans}}(2, 2))$ (including the $34$-state SCC in $\ker(\pi) \setminus \{0\}$).
   * The primary proof of $\mu(2, 8) = 17/40$ is independently verified: $|K| = 4{,}096$ splits into exactly two closed SCCs ($\{0\}$ and a $151$-state trap) with two $2{,}048$-state basins separated by $\Phi = 4(X + 1)Y^2 T_0 \pmod 8$; all four global $\mathbb{F}_2$-cocycle identities and representative-dependence behavior match; the cocycle increments factor through $V_{2, 4}$ ($3{,}444$ reachable states; $7{,}006$ on $A_{2, 4} \times \mathbb{F}_2$); and solving the exact rational system yields $z(s_0) = -3/20$ and $\mu(2, 8) = 17/40$, with $z(s)$ taking $13$ distinct rational values whose denominators divide $20$.

4. **Arithmetic Selection Rule ($b \equiv 2 \pmod 4$) and Higher $2$-Adic Tower Phenomena (Section 3)**
   * The exact diagonal self-coupling $B^2 c_1(b, 2, 0, e_0) c_1(b, 2, 0, f_0) \pmod p$ on $K_{2r+1}$ and the resulting $v_p(\binom{b}{2}) = r - \mathbf{1}_{p=2}$ selection rule isolating $p = 2, b \equiv 2 \pmod 4$ are verified analytically and computationally across $(2, 8), (6, 8), (3, 27), (5, 125), (4, 32), (6, 27)$, and the single-step kernels for $(3, 81), (5, 25), (5, 125)$. Both $\mu(3, 27) = 1$ and $\mu(4, 32) = 1$ are independently verified true.
   * Independent computations also confirm key structural discoveries in the $(2, 2^k)$ tower: $|K_4| = 2^{17} = 131{,}072$ has exactly two closed SCCs ($\{0\}$ and a $151$-state trap) partitioning $K_4$ into two $65{,}536$-state basins; a non-split abelian extension $0 \to \mathbb{F}_2 \to Q_4 \to V_{2, 8} \to 0$ with $\mathrm{ord}_{V_{2, 8}}(e_{P(2, 2)}) = 2$ and $\mathrm{ord}_{Q_4}(e_{P(2, 2)}) = 4$ exists (for the minus-sign functional noted under Major Issues); the $2$-adic Smith normal form of the coinvariants of $\ker(A_{2, 2^k} \to A_{2, 4})$ is $\mathbb{Z}/2\mathbb{Z}$ for $k \in \{3, 4, 5, 6\}$; the diagonal coefficients of $e_{P(2, 2)}$ are $25$ and $31$; the four-term order-$5$ remainder on $\ker(A_{2, 32} \to A_{2, 16})$ is exact; and the common $1$-eigenspace on $\ker(A_{2, 2^k} \to A_{2, 2^{k-1}})$ is $1$-dimensional for $k \in \{3, 4, 5, 6, 7\}$. (The substantive claims of Conjectures 1–3—specifically $\mu(6, 8) \in (0, 1)$, the rational value of $\mu(2, 16)$, the $151$-state trap sizes on $K_5, K_6, K_7$, and $\mu(3, 81) = \mu(5, 25) = 1$—were not executed/verified.)

5. **Matrix Mahler Formulation, Ring-Theoretic Obstruction, and Epistemic Discipline (Sections 4–5)**
   * The bivariate matrix Mahler equation $F_{n+1}(x, y) = A(x, y) F_n(x^b, y^b)$ over $\mathbb{Z}[[x, y]]^2$ and its pole obstruction at $(1, 1)$ are independently verified against direct grid simulations for $b \in \{2, 3, 4, 5\}$.
   * The exact sequence $0 \to \mathcal{J}_R / \mathcal{O}_{b, R}^\perp \to \mathrm{Hom}_R(\mathcal{O}_{b, R}, R) \to \mathrm{Ext}^1_R(\mathcal{F}_R / \mathcal{O}_{b, R}, R) \to 0$, the profinite system $\widehat{V}_p = \varprojlim_k V_{p, p^k}$, the emptiness of finite-level $\mathbb{Z}_p$-bubbles, and the profinite convergence measure $\lim_{k \to \infty} \mu(p, p^k)$ are mathematically sound.
   * The proposal exhibits strong structural novelty and generally disciplined epistemic separation between prior art (Conant 2019, McIlroy 2023, OEIS A328078/A328080, Salon 1986/1987, Allouche–Shallit 2003, Mauldin–Williams 1988), proved/computed claims, and open conjectures.

---

### Prioritized Issues

#### [CRITICAL]
No critical flaws found.

---

#### [MAJOR]

1. **Refuted $64$-State Proof of the Empirical Mod-$2$ Rule with Explicit Level-$6$ Counterexamples (Section 2.2 & Section 5.1)**
   * Section 2.2 claims that requiring all other order-$\le 2$ prefix sums to be even defines a $64$-state forward-invariant subset $U \subseteq V_{2, 4}$ ($42$ reachable states) that annihilates all four cocycle increments $\delta_{e, f}$, and concludes that *"once a cell enters $U$, $\Phi$ is frozen at $4 X^2 Y^2 P \pmod 8$ all the way to absorption in $K$, proving the brief's empirical rule."*
   * Independent computation confirms $|U| = |2 V_{2, 4}| = 64$ with $42$ reachable states, but refutes the claimed implication. In $\Phi = 4(X + 1) Y^2 T_0 \equiv 4(X^2 Y^2 P + X Y^2 R + X Y^2 P + Y^2 R) \pmod 8$, the coordinate $X Y^2 R$ has deficit $d_R(1, 2) = 2$ and precision $w_R(1, 2) = 0$ in $A_{2, 4}$, making it invisible to $V_{2, 4}$. Thus entering $U = 2 V_{2, 4}$ freezes $\Phi$ at $4(X^2 Y^2 P + X Y^2 R) \pmod 8$, not $4 X^2 Y^2 P \pmod 8$.
   * Direct simulation of the framed $(2, 8)$ grid at level $6$ ($64 \times 64$ cells) yields five reachable cells inside $U$ where $X Y^2 R \equiv 1 \pmod 2$ and the claim fails: cells $(13, 23)$, $(17, 15)$, $(25, 55)$, and $(49, 15)$ have $X^2 Y^2 P \equiv 0 \pmod 2$ yet $\Phi \equiv 4 \pmod 8$ (trapped), while cell $(50, 23)$ has $X^2 Y^2 P \equiv 1 \pmod 2$ yet $\Phi \equiv 0 \pmod 8$ (bubble). Even the stricter coordinate-aligned subgroup $2 A_{2, 4}$ ($39$ reachable states) omits $X Y^2 R$. The corresponding provenance claim in Section 5.1 (*"the $64$-state closure proof of the brief's empirical mod-$2$ rule"*) is therefore false as stated.

2. **Sign Error in $\Phi$ at $(2, 16)$ Breaking Membership in $\mathcal{O}_{2, 16}$ and Global Factorization Through $V_{2, 8}$ (Section 3.2(1))**
   * Section 3.2(1) identifies the unique invariant $\mathbb{F}_2$-functional on $K_4 = \ker(V_{2, 16} \to V_{2, 8})$ as *"the $2^1$-bit of $\Phi$"* and asserts that $\Phi' - \Phi \pmod 4$ factors globally through $\pi_4: V_{2, 16} \twoheadrightarrow V_{2, 8}$ to produce the exact quotient $Q_4$ of order $2 |V_{2, 8}|$.
   * Direct lattice-membership and pullback verification in $\mathcal{O}_{2, 16}$ refutes this for both definitions of $\Phi$ written in the proposal ($4(X + 1) Y^2 T_0$ in Section 2.2 and $X^2 Y^2 P + X Y^2 R$ in Sections 3.1 and 3.2(3)): neither $4(X^2 Y^2 P + X Y^2 R) \pmod{16}$ nor $4(X + 1) Y^2 T_0 \pmod{16}$ lies in $\mathcal{O}_{2, 16}$ (both miss $\mathcal{O}_{2, 16}$ by $8 X Y^2 R \pmod{16} \notin \mathcal{O}_{2, 16}$), and for both, $M_{e, f}^T(4\Phi) - 4\Phi \pmod{16}$ fails to lie in $2 \mathcal{O}_{2, 16}$ (or even $\mathcal{O}_{2, 16}$) for all four $(e, f) \in \{0, 1\}^2$. In contrast, the unique order-$4$ cyclic summand of $\mathcal{O}_{2, 16}$ whose pullback difference lies in $2 \mathcal{O}_{2, 16}$ and generates $Q_4$ is the minus-sign functional $4(X^2 Y^2 P - X Y^2 R) \pmod{16}$.

3. **Under-Specification and State-Count Tension of the $37$-Bit Mod-$4$ Congruence-Cascade Quotient at $(2, 16)$ (Section 3.3 & Conjecture 2)**
   * Section 3.3 and Conjecture 2 hinge on a *"$37$-bit mod-$4$ congruence-cascade quotient of $V_{2, 16}$ with $117{,}784$ reachable states that bisimulation-lumps to $4{,}386$ classes,"* yet the proposal never defines this quotient: it omits the $37$ generating functionals, the defining submodule, any proof of deterministic closure under $M_{e, f}$, and any explanation of how a mod-$4$ quotient separates $\{0\} \in V_{2, 8}$ from the $151$-state mod-$8$ trap.
   * Moreover, there is an unexplained quantitative tension: $Q_4$ has order $2|V_{2, 8}| = 2^{30}$ ($30$ bits) and $V_{2, 8}$ already has $739{,}032$ reachable states, yet this $37$-bit quotient has *fewer* reachable states ($117{,}784 < 739{,}032$), which is only possible if it fails to factor through $V_{2, 8}$. Because the quotient is undefined, Conjecture 2 cannot be independently executed from the text, and its stated falsification criterion (matching the $7$-digit empirical value $0.2138787$) cannot certify exactness of the rational number without an algebraic closure proof on the quotient's defining submodule.

4. **Incomplete Test Protocols and Unquantified Exponential Bottlenecks in Conjectures 1 and 3 (Section 5.2)**
   * Conjecture 3 asserts that $K_k = \ker(V_{2, 2^k} \to V_{2, 2^{k-1}})$ for $k \in \{5, 6, 7\}$ each have a unique deformed invariant $\Phi_k$ separating $\{0\}$ from a unique non-bubble closed SCC of size $151$, and that $\mu(3, 81) = \mu(5, 25) = 1$. However, its bounded test protocol omits any procedure to verify $\mu(3, 81) = 1$ (where $|\ker(V_{3, 81} \to V_{3, 27})| = 3^{14} = 4{,}782{,}969$ states and $\approx 4.30 \times 10^7$ directed edges) and omits SCC verification for $K_6$ and $K_7$ (giving only sparse $\mathbb{F}_2$ nullspace computation, which cannot establish the absence of additional closed SCCs or the trap size $151$). First-principles precision-profile counts show that active generators jump from $26$ at $k = 5, 6$ to $35$ at $k = 7$, pushing $K_7$ to $\approx 1.68 \times 10^7\text{–}2.68 \times 10^8$ states and $> 10^9$ edges, an unquantified scale well beyond standard scripting.
   * In Conjecture 1, independent BFS confirms $30{,}720$ reachable states in $V_{6, 4}$ (and $54{,}016$ reachable states in $A_{6, 4}$) with $b^2 = 36$ transitions per state; solving the resulting exact rational absorption system over $\mathbb{Q}$ is specified without establishing whether bisimulation lumping reduces this system to a tractable size.

---

#### [MINOR]

1. **Unreproducible and Under-Specified $510 \to 48$ Mod-$2$ Quotient (Section 2.2)**
   * Section 2.2 attributes the small denominator $40$ in $\mu(2, 8) = 17/40$ to a *"$510$-state mod-$2$ congruence quotient tracking only the mod-$2$ parity functionals that drive the cocycle increments $\delta_{e, f}$"* that bisimulation-lumps to $48$ classes, without specifying its generating functionals. Independently closing $\{2 \delta_{e, f}\}$ inside $\mathcal{O}_{2, 4}$ under $M_{e, f}^T$ yields $(\mathbb{Z}/2)^8$ with only $61$ reachable states (not $510$), whose product with $\mathbb{F}_2$ bisimulation-lumps to $56$ classes (not $48$). Because $\mu(2, 8) = 17/40$ is independently verified directly on $V_{2, 4}$, this does not affect the main theorem.

2. **Incorrect $r$-Dependence in Regime (b) Group-Order Scaling (Section 1.3)**
   * For Regime (b) ($p \mid b - 1$, $r = v_p(b - 1) \ge 1$), Section 1.3 states that the linear truncation $a + c < \lceil k/r \rceil$ with precision $\max(0, k - r(a + c))$ gives a $p$-group of order $p^{\Theta((k/r)^3)}$. The exact exponent is $2 \sum_{d = 0}^{\lceil k/r \rceil - 1} (d + 1)(k - r d) \sim \frac{k^3}{3 r^2} = \frac{1}{3} r (k/r)^3$ (and $2k$ for $k \le r$), dropping a factor of $r$ whenever $r$ varies with $b$ (e.g., at $k = r$ the true order is $p^{2r}$, not $p^{\Theta(1)}$; at $k/r = 2$, $(5, 16)$ has $\log_2 = 16$ versus $8$ at $(3, 4)$).

3. **Incomplete Written Proof Chain for $\mu(4, 32) = 1$ and Unchecked Higher-Dimensional SCCs at $(5, 125)$ and $(6, 27)$ (Sections 2.1, 3.1, 5.1)**
   * Sections 2.1, 3.1, and 5.1 state $\mu(4, 32) = 1$ as proved without reporting the required inductive prerequisites $\mu(4, 2) = \mu(4, 4) = \mu(4, 8) = \mu(4, 16) = 1$, $|V_{4, 32}|$, or $|K_5|$ (and the Section 2.1 table places *"0 inv. functionals on $K_5$"* in the invariant-factors column). Although independent computation confirms $\mu(4, 2^k) = 1$ for all $k \in \{1, \dots, 5\}$, the written proof is incomplete. Similarly, Section 3.1 cites vanishing $1$-dimensional linear eigenspaces on $K_{2r+1}$ for $(5, 125)$ and $(6, 27)$ without noting that vanishing $1$-eigenspaces alone do not exclude higher-dimensional non-bubble closed SCCs.

4. **Inaccurate Justification for 2D $[b, b]$-Automaticity of $(P_n, R_n) \pmod{p^k}$ (Section 1.3, Consequence 1)**
   * Section 1.3 attributes 2D $[b, b]$-automaticity of $(P_n, R_n) \pmod{p^k}$ directly to the finiteness of $V_{b, p^k}$. However, $R_{0, 0} \notin \mathcal{O}_{b, p}$ in general: direct computation confirms $R_{0, 0} \notin \mathcal{O}_{3, 3}$ and $R_{0, 0} \notin \mathcal{O}_{5, 5}$, and at $(3, 3)$, $17$ of the $65$ reachable states in $V_{3, 3}$ lift to multiple reachable states in $A_{3, 3}$ with conflicting values of $R_{0, 0} \pmod 3$. Automaticity of $(P_n, R_n) \pmod{p^k}$ as a state readout relies on finiteness of $A_{b, p^k}$, not $V_{b, p^k}$ alone.

5. **Overstated Modulus Condition for Even-Base Valuation Drop (Section 3.1)**
   * Section 3.1 claims that the lower-order valuation drop $v_2(\binom{b}{2}) = v_2(b) - 1 < v_2(b)$ expands $\mathcal{O}_{b, 2^k}$ relative to odd primes *"for every even base $b$ whenever $2 \mid m$."* Independent computation refutes this for $4 \mid b$ when $1 \le k < r = v_2(b)$, where $v_2(\binom{b}{2}) = r - 1 \ge k$: specifically, at $(4, 2)$ ($r = 2, k = 1$), $\log_2 |V_{4, 2}| = 4$, identical to $\log_3 |V_{9, 3}| = \log_3 |V_{3, 3}| = 4$.

6. **Sufficiency Overstated as Equivalence in Proposition 1's Proof (Section 1.3)**
   * The proof of Proposition 1 states that closure modulo $p^{w_Q(a, c)}$ is *equivalent* to the term-by-term valuation inequality, whereas that inequality is only *sufficient* (multiple terms in $Q'$ can contribute to the same parent coordinate, and $w_Q(a, c)$ is truncated at $0$). Because only sufficiency is used to establish closure, the proposition itself is unaffected.

7. **General Sharpness of the Regime (b) Strip Supported Only by Two Examples (Section 1.3)**
   * Section 1.3 asserts in general that bubbles can appear immediately at $q = \lceil k/r \rceil$ across Regime (b), but supports this only with explicit counterexamples at $(3, 2)$ and $(3, 4)$ rather than a general construction for arbitrary $(b, p^k)$.

8. **Imprecise Definition of $z(s)$ and Set-Membership Slip in Section 2.2**
   * Writing $z(s) = \mathbb{E}[(-1)^{\Phi_\tau / 4} \mid s_0 = s]$ for $s \in V_{2, 4}$ is imprecise because $\Phi_0$ is not a function of $s \in V_{2, 4}$; the linear system on $V_{2, 4}$ solves for the increment expectation $\mathbb{E}[(-1)^{(\Phi_\tau - \Phi_0)/4} \mid \pi_3(v_0) = s]$ (matching at $s_0$ because $\Phi(s_0) = 0$). Additionally, the parenthetical phrase *"$U \subseteq V_{2, 4}$ ($42$ reachable, of which only $0$ lies in $K$)"* conflates $0 \in V_{2, 4}$ with $K \subseteq V_{2, 8}$.

9. **Inconsistent Definition of $K_k$ and Incomplete Explanatory Remark on $e_{P(2, 2)}$ (Section 3.2 & Conjecture 3)**
   * The notation $K_k$ is defined as $\ker(V_{2, 2^k} \to V_{2, 2^{k-1}})$ in Section 3.2(1) and Conjecture 3, but as $\ker(A_{2, 32} \to A_{2, 16})$ in Section 3.2(3), even though these kernels have different dimensions ($19$ vs. $26$ at $k = 5$). Also, in Section 3.2(2), observing that $e_{P(2, 2)}$ has diagonal coefficient $25 \equiv 1 \pmod 4$ in $M_{00}$ versus $31 \equiv 3 \pmod 4$ in $M_{01}, M_{10}$ is by itself insufficient to prove the absence of a conserved $\mathbb{Z}/4\mathbb{Z}$-lift without accounting for off-diagonal couplings (though the coinvariant SNF calculation does establish the obstruction).

10. **Terminological, Derivational, and Unproved-Transcendence Gaps in Section 4.1**
    * Section 4.1 refers to $F_{n+1}(x, y) = A(x, y) F_n(x^b, y^b)$ as a *"triangular matrix"* Mahler equation even though $A(x, y)$ has both off-diagonal entries nonzero for all $b \ge 2$ (it is a product of two triangular shear matrices).
    * The text claims that examining $A(x, y)$ in local Laurent coordinates $u = 1 - x, v = 1 - y$ clarifies why Christol–Salon and Denef–Lipshitz do not yield the coprime no-bubble theorem at once, but never computes $A(1 - u, 1 - v)$ or connects its Laurent expansion to those theorems.
    * The text asserts without proof that $F_\infty(x, y)$ is not an algebraic power series over $\mathbb{Z}_p$ (its boundary slices are rational, and at $b = p$ its mod-$p$ reduction is explicitly algebraic over $\mathbb{F}_p(x, y)$).

11. **Over-Generalized $\mathrm{Ext}^1$ Torsion Criterion Over Arbitrary Non-Self-Injective Rings (Section 4.2)**
    * Section 4.2 asserts that $\mathrm{Ext}^1_R(\mathcal{F}_R / \mathcal{O}_{b, R}, R)$ is nonzero *"whenever $\mathcal{F}_R / \mathcal{O}_{b, R}$ has torsion"* over non-self-injective rings $R$. While true over PIDs and Dedekind domains ($\mathbb{Z}, \mathbb{Z}_p$), this is false in general for non-self-injective rings of depth $\ge 2$ (e.g., $\mathrm{Ext}^1_{\mathbb{Z}[x]}(\mathbb{Z}[x]/(2, x), \mathbb{Z}[x]) = 0$).

12. **Localized Notational, Definitional, and Logical Slips (Sections 1.2, 1.3, 5.1, 5.2)**
    * **Section 1.2:** Writes $\ker(\mathcal{O}_{2, 3})$ instead of $\mathcal{O}_{2, 3}^\perp$ for the $(2, 15, 3)$ example, and states unconditionally that composite bubble shares *"do not factor as products of prime-power shares"* (whereas asymptotic Lebesgue measures $\mu(b, m)$ still factor trivially whenever at most one prime-power factor has $\mu \in (0, 1)$, and no concrete composite example of asymptotic non-factorization is provided).
    * **Section 1.3 (Consequence 3):** Does not formally specify whether points on base-$b$ grid lines belong to the *"geometric non-bubble fractal"* (open-bubble complement vs. closed-bubble complement vs. GD-IFS limit set); under Mauldin–Williams (1988), GD-OSC already governs the GD-IFS limit set without requiring $\log_b(\rho) > 1$, whereas the $> 1$ condition applies specifically when grid-line segments are included.
    * **Section 5.1:** The prior-art attribution for `co-scientist-brief.md` omits that the brief already stated the exhaustive computational value $\mu(2, 8) = 17/40$ and the empirical $X^2 Y^2 P$ parity rule.
    * **Section 5.2 (Conjecture 1):** Lists non-factorization of $\Phi' - \Phi \pmod 2$ through $V_{6, 4}$ as falsifying Conjecture 1 ($\mu(6, 8) \in (0, 1)$), whereas non-factorization would falsify only the proposed reduction to $V_{6, 4}$, not the existence of a positive-measure trapping set in $V_{6, 8}$.

## How this idea was made

**Derived from:**

- Observability Submodules and Cocycle Reduction Explain the 17/40 Bubble Share (`prudent-delta-giraffe`): `cosci/run-1/high-potential/observability-submodules-and-cocycle-reduction-explain-the-1-5f8d1bfc.md`
- Use a p-adic jet trichotomy to explain the 17/40 bubble share (`nice-marigold-snail`): `cosci/run-1/high-potential/use-a-p-adic-jet-trichotomy-to-explain-the-17-40-bubble-shar-2a5a29e0.md`

**Ideas derived from this one:**

- Study Nielsen transvections and nilpotent cocycle automaticity in the Conant gasket (`respectful-fiery-roadrunner`): `cosci/run-1/high-potential/study-nielsen-transvections-and-nilpotent-cocycle-automatici-b387935a.md`

## References
<!-- citation_style: ieee -->

[141] S. Verma, [**Hausdorff dimension and infinitesimal similitudes on complete metric spaces**](https://arxiv.org/abs/2101.07520), *arxiv.org*, 2021.

[151] [**A328078 - OEIS**](https://oeis.org/A328078), *oeis.org*.

[154] [**Reasoning about the Conant Gasket - Dartmouth Digital Commons**](https://digitalcommons.dartmouth.edu/cgi/viewcontent.cgi?article=1392&context=cs_tr), *dartmouth.edu*.

[428] J. Evans, [**The Entropy and Hausdorff Dimension of self-similar sets**](https://arxiv.org/abs/2012.00177), *arxiv.org*, 2020.

[429] V. Chousionis, D. Leykekhman, and M. Urbański, [**The dimension spectrum of graph directed Markov systems**](https://arxiv.org/abs/1802.01125), *arxiv.org*, 2018.

