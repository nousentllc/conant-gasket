# Using Observability Submodules and Cocycles to Determine Conant Gasket Bubble Shares

**Goal:** Abstract & Intersectional Structure of the Conant Gasket
**Status:** HIGH POTENTIAL
**Review score:** 4.0 / 5
**Tournament record:** 8 won, 8 lost, 1 drawn of 17
**Generated on:** December 31, 2026

---

> ### Agent Insights
>
> The foundational algebraic framework, finite-truncation theorems, and exact rational share calculations demonstrate solid analytical rigor and survive independent verification. However, several significant limitations warrant careful attention. First, the proposed linear cocycle reduction breaks down for higher parameter thresholds where minimal order requirements exceed two, necessitating nonlinear generalizations or larger algebraic extensions. Second, empirical assumptions regarding even-base valuation drops fail for doubly even bases like four, indicating a more nuanced parameter dependence than initially claimed. Finally, distinguishing linear-invariant vanishing from the absence of nonlinear non-bubble traps remains methodologically incomplete, leaving certain asymptotic behaviors unresolved without exhaustive state enumeration, which quickly encounters severe computational scalability bottlenecks. Addressing these structural gaps will require refined analytical bounds rather than direct numerical exploration alone.

## Abstract

This framework reformulates the $(b, m)$ ray-crossing operator as local linear transition maps on an infinite jet space of iterated prefix sums, quotiented by an observability submodule to yield a state space $V_{b,m}$ in which $0$ is the unique bubble state. Whenever $\mathrm{rad}(m) \mid b$, vanishing lift coefficients truncate $V_{b,m}$ to a finite set, proving that the bubble measure $\mu(b,m)$ is an exact rational Markov absorption probability and giving the non-bubble fractal's exact Hausdorff dimension via a graph-directed iterated function system (e.g., $\approx 1.9446$ for $(2,2)$). Applying this reduction to $(2,8)$ proves $\mu(2,8) = 17/40$ by showing that the $2$-torsion kernel $\ker(V_{2,8} \to V_{2,4})$ splits into $\{0\}$ and a $151$-state non-bubble trap governed by a unique $\mathbb{F}_2$-cocycle over $V_{2,4}$, while a $2$-adic valuation drop in $\binom{b}{2}$ accounts for the emergence of such traps in even bases versus their observed absence in odd-prime powers. Finally, the proposal connects the operator to a bivariate matrix Mahler functional equation and generalizations over commutative rings and $\mathbb{Z}_p$, culminating in finite-time falsifiable conjectures that higher $(2, 2^k)$ kernels split identically via $\mathbb{F}_2$-cocycles while odd-prime powers maintain $\mu(p, p^k) = 1$.

## Attributes

| Attribute | Value |
|---|---|
| Mathematical Framework | Finite-Ring CA |
| Evidence Strength | 4 |
| Correctness | 4 |
| Novelty | 4 |
| Feasibility | 3 |

## Core Hypothesis and Innovations

### 1. Local Jet-Space Substitution and the Observability Quotient

#### Established Baseline
From `co-scientist-brief.md`, fixing integers \(b \ge 2\) and \(m \ge 2\), the cumulative top-edge and left-edge sums \((P, R)\) over \(\mathbb{Z}/m\mathbb{Z}\) evolve from level \(n\) to level \(n+1\) at child \((bp+e, bq+f)\) (\(0 \le e, f < b\)) via
\[
R'(bp+e, bq+f) = T_e(p, q) = R(p, q) + B(XP)(p, q) + e P(p, q),
\]
\[
P'(bp+e, bq+f) = P(p, q) + B(Y T_e)(p, q) + f T_e(p, q),
\]
where \(B = b - 1\) and \(X, Y\) are strict prefix sums along rows and columns. A cell is a bubble if and only if \(P = 0\) and \(T_e = 0\) for all \(e\) in it and all its descendants. Since \(T_e = T_0 + e P\), visibility is completely captured by the two linear functionals \(P\) and \(T_0 = R + B XP\).

Also established in `co-scientist-brief.md` is the one-dimensional polynomial-lift lemma: for any sequence \(F\) at level \(n\) and \(s \in \{0, 1\}\), setting \(G(bk + f) = \binom{f}{s} F(k)\) gives, for every \(j \ge 1\),
\[
(Y^j G)(bq + f_0) = \sum_{i=0}^{j} c_i(b, j, s, f_0)\, (Y^i F)(q),
\]
with integer coefficients \(c_i\) depending only on \((b, j, s, f_0)\) and leading coefficient \(c_j(b, j, 0, f_0) = b^j\). Directly from the same proof (summing \(\binom{f}{1}\binom{bd + f_0 - f - 1}{j-1}\) over \(0 \le f < b\)), the \(s = 1\) leading coefficient is deduced to be \(c_j(b, j, 1, f_0) = \binom{b}{2} b^{j-1}\). Both the recurrence and the lift lemma hold identically at the top and left edges (\(p = 0\) or \(q = 0\)), where strict prefix sums over empty index sets vanish.

#### Deduction: Exact Locality on the Jet Space
Expanding \(R'\) and \(P'\) in the binomial basis \(\binom{e}{s_x}\binom{f}{s_y}\) (\(s_x, s_y \in \{0, 1\}\)) gives
\[
R'(bp+e, bq+f) = \binom{e}{0}\binom{f}{0}(R + B XP) + \binom{e}{1}\binom{f}{0} P,
\]
\[
P'(bp+e, bq+f) = \binom{e}{0}\binom{f}{0}(P + B YR + B^2 XYP) + \binom{e}{1}\binom{f}{0}(B YP) + \binom{e}{0}\binom{f}{1}(R + B XP) + \binom{e}{1}\binom{f}{1} P.
\]
Because the strict prefix-sum operators \(X'\) and \(Y'\) at level \(n+1\) act independently on the two coordinates and commute, applying the 1D lift lemma along \(x\) and \(y\) expresses every iterated prefix sum \((X'^a Y'^c P')(bp+e_0, bq+f_0)\) and \((X'^a Y'^c R')(bp+e_0, bq+f_0)\) as an exact \(\mathbb{Z}\)-linear combination of \((X^i Y^j P)(p, q)\) and \((X^i Y^j R)(p, q)\) with \(i \le a + 1\) and \(j \le c + 1\).

Let \(\mathcal{J}_m = (\mathbb{Z}/m\mathbb{Z})^{\mathbb{N}^2 \times \{P, R\}}\) be the jet space of a cell, and let \(\mathcal{F}_m = (\mathbb{Z}/m\mathbb{Z})^{\oplus (\mathbb{N}^2 \times \{P, R\})}\) be its finitely supported dual, generated by the coordinate functionals \(P_{a,c}(J) = X^a Y^c P\) and \(R_{a,c}(J) = X^a Y^c R\). The level-to-level update is a family of \(b^2\) linear maps \(M_{e_0, f_0}: \mathcal{J}_m \to \mathcal{J}_m\) (\(0 \le e_0, f_0 < b\)), depending only on \((b, m)\) and independent of cell position \((p, q)\) and level \(n\), whose dual pullbacks \(M_{e_0, f_0}^T\) preserve \(\mathcal{F}_m\).

Define the **observability submodule** \(\mathcal{O}_{b,m} \subseteq \mathcal{F}_m\) as the smallest \(\mathbb{Z}/m\mathbb{Z}\)-submodule containing \(P_{0,0}\) and \(T_0 = R_{0,0} + B P_{1,0}\) that is closed under all \(M_{e_0, f_0}^T\), and let
\[
V_{b,m} = \mathrm{Hom}_{\mathbb{Z}/m\mathbb{Z}}(\mathcal{O}_{b,m}, \mathbb{Z}/m\mathbb{Z}).
\]
Because \(\mathbb{Z}/m\mathbb{Z}\) is a self-injective ring, every homomorphism \(\mathcal{O}_{b,m} \to \mathbb{Z}/m\mathbb{Z}\) extends to \(\mathcal{F}_m\), giving a canonical isomorphism \(V_{b,m} \cong \mathcal{J}_m / \mathcal{O}_{b,m}^\perp\) even when \(\mathcal{O}_{b,m}\) is infinitely generated. By construction:
1. Each \(M_{e_0, f_0}\) descends to a well-defined linear map on \(V_{b,m}\).
2. A cell with projected state \(v \in V_{b,m}\) is a bubble if and only if \(\langle v, g \rangle = 0\) for all \(g \in \mathcal{O}_{b,m}\), i.e., if and only if \(v = 0 \in V_{b,m}\). Thus \(0 \in V_{b,m}\) is the unique bubble state, and \(M_{e,f}(v) = 0\) for all \((e, f)\) forces \(v = 0\).
3. The framed unit square at level \(0\) starts at the jet \(P_{0,0} = R_{0,0} = 1\) with all higher prefix sums \(P_{a,c} = R_{a,c} = 0\) for \(a + c > 0\).

#### Coprime Regimes and Boundary Relaxations
When a prime \(L \mid m\) satisfies \(L \nmid b\), projecting modulo \(L\) splits the baseline no-bubble theorem into two distinct jet-space behaviors and clarifies the exact effect of boundary relaxations:
- **If \(L \mid (b-1)\):** Then \(B \equiv 0 \pmod L\), all \(X\) and \(Y\) couplings vanish, and \(\mathcal{O}_{b,L} = \mathrm{span}_{\mathbb{F}_L}(P_{0,0}, R_{0,0})\) is \(2\)-dimensional. The child maps \((P, R) \mapsto (P + f(R + eP),\, R + eP)\) are invertible on \(\mathbb{F}_L^2\), so the framed cell \((1, 1)\) never hits \((0, 0)\). Relaxing the initial picture so that a cell satisfies \((P, R) \equiv (0, 0) \pmod L\) produces an immediate bubble *modulo \(L\)* (which is a bubble modulo \(m\) only if the cell also becomes a bubble across all other prime-power factors of \(m\)).
- **If \(L \nmid b(b-1)\):** Then \(B b^j\) is invertible modulo \(L\) for every \(j \ge 0\). Iterated pullbacks generate all \(Y^j P_{0,0}\), making \(\mathcal{O}_{b,L}\) infinite-dimensional. Any mod-\(L\) bubble must satisfy \(P(p, k) \equiv 0 \pmod L\) for all \(k \le q\), contradicting \(h(p, 0) = P(p, 0) \not\equiv 0 \pmod L\); relaxing the top edge so that \(h(p, 0) \equiv 0 \pmod L\) allows initial jets in \(\ker(\mathcal{O}_{b,L})\) and hence bubbles modulo \(L\) (again producing mod-\(m\) bubbles only when combined with vanishing modulo the remaining prime-power factors of \(m\)).

#### Uniform Finite Truncation, Rationality, and Hausdorff Dimension When \(\mathrm{rad}(m) \mid b\)
In the binomial expansion of \(R'\) and \(P'\), every term that increases \(X\)-order carries \(s_x = 0\) (namely \(B XP\) in \(R'\), and \(B^2 XYP\) and \(\binom{e}{0}\binom{f}{1}(B XP)\) in \(P'\)), and every term that increases \(Y\)-order carries \(s_y = 0\) (namely \(B Y T_e\) in \(P'\)). Consequently, under \(M_{e,f}^T\), stepping from jet order \(j\) to \(j + 1\) along either axis always multiplies by \(c_j(b, j, 0, \cdot) = b^j\). When \(\mathrm{rad}(m) \mid b\), write \(m = \prod_r p_r^{k_r}\) and \(K = \max_r k_r\); then \(b^j \equiv 0 \pmod m\) for all \(j \ge K\). Since the generators \(P_{0,0}\) and \(T_0\) have jet order at most \(1\), no pullback can cross from order \(K\) to \(K + 1\) along either axis, bounding \(a, c \le K\) and forcing \(\mathcal{O}_{b,m}\) and \(V_{b,m}\) to be finite.

This yields two general structural theorems whenever \(\mathrm{rad}(m) \mid b\):
- **Exact rationality of bubble shares:** Sampling a uniform random point in \([0, 1]^2\) corresponds to an i.i.d. uniform sequence \((e_n, f_n) \in \{0, \dots, b-1\}^2\), inducing a finite-state Markov chain on the reachable subset of \(V_{b,m}\) with transition weights \(1/b^2\). The Lebesgue measure \(\mu(b, m)\) of the union of all bubbles is the absorption probability into \(\{0\}\), which solves a finite linear system over \(\mathbb{Q}\) and is therefore an exact rational number.
- **Exact Hausdorff dimension of the non-bubble fractal:** When \(\{0\}\) is the unique absorbing strongly connected component (SCC), the non-bubble set is the limit set of a graph-directed iterated function system (GD-IFS) on the transient states, with similarity contraction ratio \(1/b\) along every directed edge. Because \(M_{e,f}(v) = 0\) for all \((e, f)\) implies \(v = 0\), the transient subgraph has no sinks; because base-\(b\) subsquares have disjoint interiors, the graph-directed open set condition holds automatically. Applying the multigraph extension of Mauldin and Williams (1988) [cite: 429, 430, 501], the Hausdorff dimension of the non-bubble fractal is \(\log_b(\rho(A_{\mathrm{trans}}))\), where \(\rho(A_{\mathrm{trans}})\) is the spectral radius of the transient adjacency matrix (with parallel edges counted by multiplicity; countable unions of base-\(b\) grid segments have dimension \(1\) and do not alter the Hausdorff dimension whenever \(\log_b(\rho) > 1\)).

---

### 2. Verified Finite-State Invariants, the \(2\)-Adic Valuation Threshold, and Exact Proof of \(17/40\)

#### Verified Finite-State Invariants Across \((b, m)\)
Direct symbolic construction of \(\mathcal{O}_{b,m}\) (via Howell/Smith normal form), breadth-first traversal from the framed unit square, Tarjan SCC decomposition, and exact linear-algebraic and spectral computations yield the following verified invariants:

| \((b, m)\) | Generators of \(\mathcal{O}_{b,m}\) | Max \((a, c;\, a+c)\) | \(|V_{b,m}|\) | Reachable states | Closed SCCs (size, type) | Bubble share | Transient \(\rho\) / \(\dim_H\) |
| :--- | :---: | :---: | :---: | :---: | :--- | :---: | :---: |
| \((2, 2)\) | 6 (all ord 2) | \((1, 1;\, 2)\) | \(2^6 = 64\) | 35 | \((1,\text{bubble})\) | \(1\) (exact) | \(3.84937692\dots\) / \(1.94462494\dots\) |
| \((2, 4)\) | 11 (6 ord 4, 5 ord 2) | \((2, 2;\, 3)\) | \(2^{17} = 131{,}072\) | 3,444 | \((1,\text{bubble})\) | \(1\) (exact) | \(3.84937692\dots\) / \(1.94462494\dots\) |
| \((2, 8)\) | 12 (6 ord 8, 5 ord 4, 1 ord 2) | \((2, 2;\, 4)\) | \(2^{29}\) | 739,032 | \((1,\text{bubble})\), \((151,\text{trap})\) | \(17/40\) (exact) | Non-bubble has measure \(23/40\) |
| \((3, 3)\) | 4 (all ord 3) | \((1, 1;\, 2)\) | \(3^4 = 81\) | 65 | \((1,\text{bubble})\) | \(1\) (exact) | \(8.34003745\dots\) / \(1.93067903\dots\) |
| \((3, 9)\) | 10 (4 ord 9, 6 ord 3) | \((2, 2;\, 3)\) | \(3^{14}\) | 25,909 | \((1,\text{bubble})\) | \(1\) (exact) | — |
| \((3, 27)\) | 12 (\(\dim_{\mathbb{F}_3}\ker = 12\)) | \((3, 3;\, 5)\) | \(3^{26}\) | \(> 10^5\) | \((1,\text{bubble})\) in full \(\ker\) | \(1\) (exact) | — |
| \((5, 5)\) | 4 (all ord 5) | \((1, 1;\, 2)\) | \(5^4 = 625\) | 625 | \((1,\text{bubble})\) | \(1\) (exact) | \(24.36950163\dots\) / \(1.98412899\dots\) |

Four structural findings emerge from these calculations:

1. **The \(2\)-adic (even-base) vs. odd-prime valuation threshold:** For any prime \(p \mid b\), the \(s = 1\) leading lift coefficient \(\binom{b}{2} b^{j-1}\) has \(p\)-adic valuation
   \[
   v_p\!\left(\binom{b}{2} b^{j-1}\right) = \begin{cases} j\,v_2(b) - 1 & \text{if } p = 2 \text{ (i.e., } b \text{ even)}, \\ j\,v_p(b) & \text{if } p \text{ is odd}. \end{cases}
   \]
   Because \(p \mid \binom{p}{2}\) for every odd prime \(p\), both \(s = 0\) and \(s = 1\) leading lift coefficients drop in \(p\)-adic valuation at the same rate \(j v_p(b)\). For even bases \(b\) with \(2 \mid m\), however, the \(s = 1\) coefficient retains one extra surviving power of \(2\), expanding \(\mathcal{O}_{b, 2^k}\). At \(k = 1\), \(\mathcal{O}_{p,p}\) has only \(4\) generators (\(P, T_0, YP, YT_0\)) for \(p = 3, 5\), whereas \(\mathcal{O}_{2,2}\) requires \(6\) (adding \(XP\) and \(XYP\)); at \(k = 2\), \(\mathcal{O}_{3,9}\) has \(10\) generators while \(\mathcal{O}_{2,4}\) has \(11\).
2. **Conant gasket Hausdorff dimension and \((2, 4)/(2, 2)\) spectral invariance:** For the baseline Conant gasket \((2, 2)\), \(\{0\}\) is the unique absorbing SCC, so bubbles cover Lebesgue measure \(1\) and the non-bubble fractal has Hausdorff dimension \(\log_2(\rho) \approx 1.9446249429\), where \(\rho \approx 3.8493769207\) matches the square of the dominant root of the empirical OEIS A328078 half-generation denominator \(1 - x - 2x^2 + 2x^3 - 4x^4 + 4x^6 - 4x^7\). At \((2, 4)\), the reduction \(\pi: V_{2,4} \twoheadrightarrow V_{2,2}\) is a finite-to-one deterministic (right-resolving) graph factor map with identical edge labels, so the fiber over any nonzero mod-\(2\) SCC automatically has relative spectral radius \(1\). The nontrivial verified content of the equality \(\rho(A_{\mathrm{trans}}(2,4)) = \rho(A_{\mathrm{trans}}(2,2))\) is that the fiber \(\ker(\pi) \setminus \{0\}\) over the mod-\(2\) bubble state \(0\) has spectral radius at most \(\rho(A_{\mathrm{trans}}(2,2))\) (attaining equality on a \(34\)-state SCC).
3. **Phase transition at \((2, 8)\) and kernel persistence at \((2, 16)\) and \((2, 32)\):** At \((2, 8)\), the reachable graph splits into two absorbing SCCs: \(\{0\}\) and a \(151\)-state non-bubble trap lying entirely inside the \(2\)-torsion kernel \(K_3 = \ker(V_{2,8} \to V_{2,4})\). Exhaustive SCC analysis of the next kernel \(K_4 = \ker(V_{2,16} \to V_{2,8})\) (\(2^{17} = 131{,}072\) states) reveals the identical structure: a unique nonzero \(M_{e,f}\)-invariant \(\mathbb{F}_2\)-linear functional, exactly two closed SCCs (sizes \(1\) and \(151\)), and zero transient states with intermediate absorption probability \(p \in (0, 1)\). Linear algebra further confirms a \(1\)-dimensional \(M_{e,f}\)-invariant \(\mathbb{F}_2\)-subspace on \(K_5 = \ker(V_{2,32} \to V_{2,16})\).
4. **Absence of traps and invariant functionals at odd primes:** In contrast to \(b = 2\), exhaustive Tarjan SCC analysis over all \(3^{12} = 531{,}441\) states of \(\ker(V_{3,27} \to V_{3,9})\) finds \(0\) nonzero \(M_{e,f}\)-invariant \(\mathbb{F}_3\)-linear functionals and \(\{0\}\) as the unique closed SCC; combined with \(\mu(3, 9) = 1\), this proves \(\mu(3, 27) = 1\). Direct linear-algebraic checks likewise find \(0\) nonzero \(M_{e,f}\)-invariant linear functionals on \(\ker(V_{3,81} \to V_{3,27})\) (\(\dim_{\mathbb{F}_3} = 14\)), \(\ker(V_{5,25} \to V_{5,5})\) (\(\dim_{\mathbb{F}_5} = 8\)), and \(\ker(V_{5,125} \to V_{5,25})\) (\(\dim_{\mathbb{F}_5} = 11\)).

#### Exact \(\mathbb{F}_2\)-Cocycle Reduction and Proof of \(\mu(2, 8) = 17/40\)
Direct Smith normal form computation gives \(\mathcal{O}_{2,8} \cong (\mathbb{Z}/8\mathbb{Z})^6 \oplus (\mathbb{Z}/4\mathbb{Z})^5 \oplus (\mathbb{Z}/2\mathbb{Z})\), whose unique order-\(2\) cyclic summand is generated by
\[
\Phi = 4\,(X^2 Y^2 P + X Y^2 R + X Y^2 P + Y^2 R) = 4\,(X + 1) Y^2 T_0 \pmod 8.
\]
Modulo-\(4\) reduction induces a surjection \(\pi: V_{2,8} \twoheadrightarrow V_{2,4}\) whose kernel \(K_3 = \ker(\pi) = V_{2,8}[2]\) consists of all states evaluating to \(\{0, 4\} \pmod 8\) on \(\mathcal{O}_{2,8}\), giving \(|K_3| = 2^{12} = 4{,}096\).

Algebraic pullback calculation shows that \(\Phi\) is invariant under all four \(M_{e,f}\) on \(K_3\) (where it agrees with the simpler representative \(4(XY^2 R + X^2 Y^2 P) \pmod 8\), which differs from \(\Phi\) on \(V_{2,8}\) by \(4 Y^2 T_0 \in 2\mathcal{O}_{2,8}\)). Exhaustive SCC analysis over all \(4{,}096\) states of \(K_3\) establishes that \(K_3\) has exactly two closed SCCs—\(\{0\}\) (where \(\Phi = 0\)) and the \(151\)-state trap (where \(\Phi = 4\))—and that \(\Phi\) is the unique nonzero \(M_{e,f}\)-invariant functional on \(K_3\). Consequently, any cell entering \(K_3\) becomes a mod-\(8\) bubble with probability \(1\) if \(\Phi = 0\) and probability \(0\) if \(\Phi = 4\).

Computing the exact pullbacks of the representative \(\Phi = 4(X+1)Y^2 T_0 \pmod 8\) on all of \(V_{2,8}\) yields four affine \(\mathbb{F}_2\)-cocycle identities:
\[
\begin{aligned}
M_{0,0}^T(\Phi) - \Phi &\equiv 4\,(Y T_0 + Y^2 R) \pmod 8, \\
M_{0,1}^T(\Phi) - \Phi &\equiv 4\,(X Y T_0 + Y R + Y^2 R) \pmod 8, \\
M_{1,0}^T(\Phi) - \Phi &\equiv 0 \pmod 8, \\
M_{1,1}^T(\Phi) - \Phi &\equiv 4\,(X + 1) Y T_0 \pmod 8.
\end{aligned}
\]
Direct membership testing in \(\mathcal{O}_{2,4}\) proves that every right-hand side is \(2\) times an order-\(2\) functional already in \(\mathcal{O}_{2,4}\), so each cocycle increment \(\delta_{e,f}(s) \in \mathbb{F}_2\) depends *solely* on the projected mod-\(4\) state \(s = \pi(v) \in V_{2,4}\). This also completes the proof of the empirical rule in `co-scientist-brief.md` ("cell fates are decided by the parity of \(X^2 Y^2 P\) once all other prefix sums of order at most \(2\) are even"): although requiring all other order-\(\le 2\) prefix sums to be even defines a \(64\)-state subset of \(V_{2,4}\) (\(42\) reachable) rather than \(K_3\) itself, direct verification shows that this \(64\)-state subset is closed under all four \(M_{e,f}\) and annihilates all four cocycle increments \(\delta_{e,f}\), so \(\Phi\) is conserved throughout that subset and collapses directly to \(4 X^2 Y^2 P \pmod 8\) there.

Because the \(3{,}444\)-state mod-\(4\) chain \(V_{2,4}\) hits \(0\) almost surely at a finite stopping time \(\tau\), the mod-\(8\) bubble share equals \(\frac{1}{2}(1 + z(s_0))\), where the signed expectation \(z(s) = \mathbb{E}[(-1)^{\sum_{t=0}^{\tau-1} \delta_{e_t, f_t}(s_t)} \mid s_0 = s]\) solves the sparse linear system \(z(s) = \frac{1}{4}\sum_{e,f} (-1)^{\delta_{e,f}(s)} z(M_{e,f}(s))\) with \(z(0) = 1\) on \(V_{2,4}\). Solving this \(3{,}444\)-state system exactly over \(\mathbb{Q}\) yields \(z(s_0) = -3/20\) and hence
\[
\mu(2, 8) = \frac{1}{2}\left(1 - \frac{3}{20}\right) = \frac{17}{40}
\]
identically. Notably, \(z(s)\) takes only \(13\) distinct rational values across all \(3{,}444\) states, all with denominators dividing \(20\) (even though forward partition-refinement lumping of the signed chain reduces \(3{,}444\) states only to \(1{,}694\) classes, indicating that the small denominator \(40\) arises from algebraic collapse of the harmonic expectation values rather than a tiny lumped Markov quotient).

---

### 3. Cross-Disciplinary Correspondences and Ring/Profinite Generalizations

#### Exact Bivariate Matrix Mahler System and Cartier-Operator Contrast
Extending the baseline recurrence from the unit square to the infinite quadrant \(\mathbb{N}^2\) (starting from \(F_0(x, y) = (1, 1)^T\), which agrees with the \(b^n \times b^n\) grid modulo \((x^{b^n}, y^{b^n})\)), let \(F_n(x, y) = (P_n(x, y), R_n(x, y))^T \in \mathbb{Z}[[x, y]]^2\). Since \(X\) and \(Y\) act on \(\mathbb{Z}[[x, y]]\) as multiplication by \(x/(1-x)\) and \(y/(1-y)\), summing over \(0 \le e, f < b\) yields an exact \(2 \times 2\) triangular matrix Mahler functional equation in \(\mathbb{Z}[[x, y]]^2\):
\[
F_{n+1}(x, y) = [b]_x [b]_y \begin{pmatrix} 1 & \frac{y[b-1]_y}{(1-y)[b]_y} \\ 0 & 1 \end{pmatrix} \begin{pmatrix} 1 & 0 \\ \frac{x[b-1]_x}{(1-x)[b]_x} & 1 \end{pmatrix} F_n(x^b, y^b), \qquad [k]_x = \frac{1-x^k}{1-x}.
\]
The two triangular factors directly encode the sequential addition of vertical rays followed by horizontal rays. In the dual difference-operator variable \(u = 1 - x\) (which governs the binomial lift polynomials \(\binom{d-1}{i-1}\), rather than a formal expansion of \(F_\infty\) itself, since the transfer matrix has poles at \(x = 1, y = 1\)), the inflation \(x \mapsto x^b\) induces \(\Phi_b(u) = 1 - (1-u)^b = bu - \binom{b}{2}u^2 + \dots\). When a prime \(L \nmid b\), \(\Phi_b'(0) = b \in \mathbb{F}_L^\times\) makes \(\Phi_b\) unramified in characteristic \(L\); when \(p \mid b\), \(\Phi_b\) maps \((u)\) into \((pu, u^2) \subseteq (p, u)^2\), contracting jet order modulo \(p^k\).

This places the ray-crossing operator adjacent to, yet strictly outside, classical Christol–Salon and Cartier-operator automaticity theorems (Denef and Lipshitz 1987 [cite: 175, 431, 432]; Rowland and Yassawi 2015 [cite: 277, 423, 502], 2024–2026). Those theorems establish \(p\)-automaticity modulo \(p^\alpha\) for *algebraic* power series (or diagonals of rational functions) in a prime base \(p\) [cite: 175, 363], whereas \(F_\infty(x, y)\) is a bivariate \(b\)-Mahler series (non-algebraic over \(\mathbb{Z}_p\)) and our jet-truncation proof handles arbitrary composite bases \(b\) satisfying \(\mathrm{rad}(m) \mid b\). Conversely, when \(L \nmid b\), the subdivision base \(b\) and field characteristic \(L\) are multiplicatively independent, explaining why no single automatic-sequence theorem yields the coprime no-bubble theorem directly.

#### Generalization to Arbitrary Commutative Rings and \(\mathbb{Z}_p\)
Because the jet-space matrices \(M_{e,f}\) have integer entries, they act on \(\mathcal{J}_R = R^{\mathbb{N}^2 \times \{P, R\}}\) and descend to the quotient \(\mathcal{J}_R / \mathcal{O}_{b,R}^\perp\) over any commutative ring \(R\). An important algebraic subtlety separates \(\mathbb{Z}/m\mathbb{Z}\) from general rings: the identification \(\mathcal{J}_R / \mathcal{O}_{b,R}^\perp \cong \mathrm{Hom}_R(\mathcal{O}_{b,R}, R)\) relies on the self-injectivity of \(\mathbb{Z}/m\mathbb{Z}\). Over non-self-injective rings such as \(\mathbb{Z}\) or the \(p\)-adic integers \(\mathbb{Z}_p\), the natural map \(\mathcal{J}_R / \mathcal{O}_{b,R}^\perp \hookrightarrow \mathrm{Hom}_R(\mathcal{O}_{b,R}, R)\) has cokernel \(\mathrm{Ext}^1_R(\mathcal{F}_R / \mathcal{O}_{b,R}, R)\), which is already nonzero at \(b = 2\) because \(\mathcal{F}_R / \mathcal{O}_{2,R}\) carries \(2\)-torsion (reflected in the order-\(2\) summands of \(\mathcal{O}_{2,4}\)).

Over \(\mathbb{Z}_p\), the inverse limit \(\varprojlim_k V_{p, p^k}\) defines a profinite dynamical system with a sharp distinction between finite-level bubbles and profinite convergence: for the framed unit square, hitting \(0 \in \varprojlim_k V_{p, p^k}\) at any finite level would create a \(\mathbb{Z}\)-bubble and contradict the coprime no-bubble theorem modulo any prime \(L \nmid p\), so the measure of finite-level \(\mathbb{Z}_p\)-bubbles is identically \(0\). By contrast, the measure of points converging to \(0\) in the profinite topology is the non-increasing limit \(\lim_{k \to \infty} \mu(p, p^k) \in [0, 1]\).

---

### 4. Untested Conjectures, Computational Limits, and Falsification Tests

#### Untested Conjectures
- **Conjecture 1 (Higher \(2\)-adic kernel splitting for all \(k \ge 3\)):** Finiteness of \(V_{2, 2^k}\) already guarantees that every \(\mu(2, 2^k)\) is an exact rational number and is non-increasing in \(k\). Guided by the verified \(1\)-dimensional invariant subspaces and two-SCC splits on \(K_3 = \ker(V_{2,8} \to V_{2,4})\) and \(K_4 = \ker(V_{2,16} \to V_{2,8})\) (and the \(1\)-dimensional invariant on \(K_5 = \ker(V_{2,32} \to V_{2,16})\)), we conjecture that for every \(k \ge 3\), the \(2\)-torsion kernel \(K_k = \ker(V_{2, 2^k} \to V_{2, 2^{k-1}})\) admits a unique nonzero \(M_{e,f}\)-invariant \(\mathbb{F}_2\)-linear functional \(\Phi_k\) and decomposes into exactly two closed SCCs (the bubble \(\{0\}\) and a single non-bubble trap), with zero transient states of intermediate absorption probability \(p \in (0, 1)\). Under this conjecture, every step from \(2^{k-1}\) to \(2^k\) reduces \(\mu(2, 2^k)\) to an exact \(\mathbb{F}_2\)-cocycle expectation over the reachable states of \(V_{2, 2^{k-1}}\)—in particular, explaining the empirical ratio \(\mu(2, 16)/\mu(2, 8) \approx 0.2138787 / 0.425 \approx 0.5032\) via the verified invariant functional \(\Phi_4\) on \(K_4\).
- **Conjecture 2 (Odd-Prime Invariant Obstruction vs. Even-Base Traps):** For every odd prime \(p\) and every \(k \ge 1\), the \(p\)-torsion kernel \(\ker(V_{p, p^{k+1}} \to V_{p, p^k})\) admits no nonzero \(M_{e,f}\)-invariant \(\mathbb{F}_p\)-linear functional, and the bubble share remains \(\mu(p, p^k) = 1\) for all \(k \ge 1\). Conversely, non-bubble absorbing SCCs separated by invariant linear functionals are driven specifically by the \(2\)-adic valuation drop \(v_2(\binom{b}{2}) = v_2(b) - 1\) for even bases \(b\) with \(2 \mid m\).

#### Provenance, Scalability Limits, and Finite-Time Falsification Tests
Locality of \(M_{e,f}\), finiteness of \(\mathcal{O}_{b,m}\) whenever \(\mathrm{rad}(m) \mid b\), exact rationality of all \(\mu(b, m)\) in that regime, the Mauldin–Williams dimension formula, the bivariate matrix Mahler equation, and the \(\mathbb{F}_2\)-cocycle invariance of \(\Phi\) on \(K_3\) are algebraically proved. The invariants in Section 2, the exact rational value \(\mu(2, 8) = 17/40\), the complete SCC decompositions of \(K_3\), \(K_4\), and \(\ker(V_{3,27} \to V_{3,9})\), and the invariant-subspace dimensions on \(K_5\), \(\ker(V_{3,81} \to V_{3,27})\), \(\ker(V_{5,25} \to V_{5,5})\), and \(\ker(V_{5,125} \to V_{5,25})\) are verified by exact finite computation.

The primary computational bottleneck is exponential state-space growth with \(k\): ambient cardinalities grow as \(|V_{2, 2^k}| = 2^{17}, 2^{29}, 2^{46}, 2^{65}, 2^{84}\) for \(k = 2, \dots, 6\), and reachable state counts jump from \(3{,}444\) at \((2, 4)\) to \(739{,}032\) at \((2, 8)\) and exceed \(10^5\) by depth \(9\) at \((2, 16)\). Determining whether the profinite limit \(\lim_{k \to \infty} \mu(2, 2^k)\) is \(0\) or positive therefore lies beyond finite enumeration and requires an analytical bound on the cocycle-splitting factors across \(k\).

Three finite, computationally tractable tests directly probe and can falsify Conjectures 1 and 2:
1. **Exact \(\mu(2, 16)\) cocycle solve and \(K_6\) invariant check (tests Conjecture 1):** Because \(K_4\) is already verified to split cleanly via \(\Phi_4\), solving the sparse \(\mathbb{F}_2\)-cocycle linear system for \(\Phi_4\) over the \(739{,}032\) reachable states of \(V_{2, 8}\) over \(\mathbb{Q}\) will test whether the exact rational share matches the empirical value \(\approx 0.2138787\); checking \(\dim_{\mathbb{F}_2} \bigcap_{e,f} \ker(M_{e,f}^T - I)\) on \(K_6^* = \ker(V_{2, 64} \to V_{2, 32})^*\) (a small linear-algebra problem over \(\mathbb{F}_2\)) immediately falsifies Conjecture 1 if the dimension differs from \(1\).
2. **Polynomial-time odd-prime invariant test (tests Conjecture 2):** Bypassing state-space enumeration entirely, compute the joint invariant subspace
   \[
   \mathcal{I}_{p, k} = \bigcap_{0 \le e, f < p} \ker\!\left(M_{e,f}^T - I\right) \subseteq \ker\!\left(V_{p, p^{k+1}} \to V_{p, p^k}\right)^*
   \]
   over \(\mathbb{F}_p\) (matrices of dimension \(\le 30\)) for \((3, 3^k)\) at \(k = 4, 5, 6\) and \((5, 5^k)\) at \(k = 3, 4, 5\). Finding any \(\mathcal{I}_{p, k} \neq \{0\}\) immediately falsifies Conjecture 2 in finite time; to prove the universal statement \(\mathcal{I}_{p, k} = \{0\}\) for all \(k \ge 1\), the natural analytical target is the graded action of \(M_{e,f}^T - I\) with respect to the \((p, X, Y)\)-filtration on \(\mathcal{O}_{p, p^k}\) when \(p \mid \binom{p}{2}\).
3. **Even-base control test at \(b = 4, 6\) with \(m = 2^k\) (isolates the \(2\)-adic mechanism):** Computing \(\mathcal{I}_{b, 2, k}\) on \(\ker(V_{b, 2^{k+1}} \to V_{b, 2^k})^*\) for \(b = 4\) and \(b = 6\) at small \(k\) distinguishes whether invariant \(\mathbb{F}_2\)-functionals arise from the general even-base valuation drop \(v_2(\binom{b}{2}) = v_2(b) - 1\) (if \(\mathcal{I}_{b,2,k} \neq \{0\}\) occurs for \(b = 4\) or \(6\)) or are specific to \(b = 2\) (where \(B = b - 1 = 1\)).

## Evidence and Assessment

## 1. Key Strengths

* **Unifying local jet-space representation and observability quotient (Section 1):** Reformulating the nonlocal $(b, m)$ prefix-sum recurrence via the 1D polynomial-lift lemma produces $b^2$ position- and level-independent integer-coefficient linear maps $M_{e_0, f_0}$ on the jet space $\mathcal{J}_m$ whose dual pullbacks $M_{e_0, f_0}^T$ preserve the finitely supported dual $\mathcal{F}_m$. Independent symbolic and grid-simulation checks for $b \in \{2, 3, 4\}$ confirm the binomial expansions of $R'$ and $P'$, the $s = 1$ leading lift coefficient $\binom{b}{2} b^{j-1}$, boundary uniformity at $p = 0$ and $q = 0$, and the exact locality bound $i \le a + 1, j \le c + 1$. Invoking the self-injectivity of $\mathbb{Z}/m\mathbb{Z}$ rigorously establishes the canonical quotient $V_{b,m} = \mathrm{Hom}_{\mathbb{Z}/m\mathbb{Z}}(\mathcal{O}_{b,m}, \mathbb{Z}/m\mathbb{Z}) \cong \mathcal{J}_m / \mathcal{O}_{b,m}^\perp$, cleanly unifying both coprime no-bubble regimes ($L \mid b-1$ giving a $2$-dimensional invertible system on $\mathbb{F}_L^2$; $L \nmid b(b-1)$ giving an infinite-dimensional $\mathcal{O}_{b,L}$) with the non-coprime finite-state regime.
* **Uniform finite truncation, exact rationality, and fractal dimension for $\mathrm{rad}(m) \mid b$ (Section 1 & Section 2):** Showing that every order-increasing pullback term carries $s_x = 0$ or $s_y = 0$—and therefore multiplies by $b^j \equiv 0 \pmod m$ for $j \ge K = \max_r k_r$—rigorously proves finite truncation ($a, c \le K$) of $\mathcal{O}_{b,m}$ and finiteness of $V_{b,m}$ for arbitrary composite bases and moduli satisfying $\mathrm{rad}(m) \mid b$. This yields a sound proof that every bubble share $\mu(b, m)$ in this regime is an exact rational number. When $\{0\}$ is the unique absorbing strongly connected component (SCC), the graph-directed iterated function system (GD-IFS) construction satisfies the open set condition and has no sinks, yielding the Hausdorff dimension $\log_b(\rho(A_{\mathrm{trans}}))$ of the limit set. Independent computation confirms the Conant gasket $(2, 2)$ spectral radius $\rho \approx 3.849376920744$ and Hausdorff dimension $\log_2(\rho) \approx 1.944624942924$ (matching the square of the dominant root of the empirical OEIS A328078 half-generation denominator to 12 decimal places), the $(2, 4)/(2, 2)$ spectral invariance, and the reported spectral radii and dimensions for $(3, 3)$ and $(5, 5)$.
* **Complete, independently verified resolution of $(2, 8)$ and the empirical $X^2 Y^2 P$ parity rule (Section 2):** Independent first-principles reconstruction over $\mathbb{Z}/8\mathbb{Z}$ and exact rational arithmetic verify every step of the $\mu(2, 8) = 17/40$ proof: the Smith normal form $\mathcal{O}_{2,8} \cong (\mathbb{Z}/8\mathbb{Z})^6 \oplus (\mathbb{Z}/4\mathbb{Z})^5 \oplus \mathbb{Z}/2\mathbb{Z}$, the $2$-torsion kernel $K_3 = V_{2,8}[2]$ ($4{,}096$ states) splitting into exactly two closed SCCs ($\{0\}$ and a $151$-state trap) separated by the unique invariant functional $\Phi = 4(X+1)Y^2 T_0 \pmod 8$, all four affine $\mathbb{F}_2$-cocycle identities and their factorization through $V_{2,4}$, the exact rational solution $z(s_0) = -3/20$ over the $3{,}444$ reachable states of $V_{2,4}$ giving $\mu(2, 8) = 17/40$, and the collapse of $z(s)$ to $13$ distinct rational values (denominators dividing $20$) versus $1{,}694$ forward-lumped classes. The derivation also rigorously proves the empirical rule from `co-scientist-brief.md` by confirming that the $64$-state ($42$-reachable) subset $S_{64} \subset V_{2,4}$ is forward-invariant, annihilates all four cocycle increments $\delta_{e,f}$, and absorbs into $\{0\} \subset V_{2,4}$ almost surely.
* **Verified finite-state invariants and kernel transitions (Section 2 & Section 4):** Independent Howell/Smith normal form, BFS, Tarjan SCC, and $\mathbb{F}_p$-linear-algebra computations confirm the reported generator counts, ambient state cardinalities ($|V_{2,2^k}| = 2^6, 2^{17}, 2^{29}, 2^{46}, 2^{65}, 2^{84}$ for $k = 1, \dots, 6$; $|V_{3,3^k}| = 3^4, 3^{14}, 3^{26}$; $|V_{5,5}| = 5^4$), reachable state counts for $(2, 2)$, $(2, 4)$, $(2, 8)$, $(3, 3)$, $(3, 9)$, and $(5, 5)$, the two-SCC split of $K_4 = \ker(V_{2,16} \to V_{2,8})$ (sizes $1$ and $151$, zero intermediate-absorption transient states), $\dim_{\mathbb{F}_2}\mathcal{I}_{2,k} = 1$ on $K_5^*$ and $K_6^*$, the exhaustive proof of $\mu(3, 27) = 1$ via the unique closed SCC $\{0\}$ in $\ker(V_{3,27} \to V_{3,9})$, and $\mathcal{I}_{p,k} = \{0\}$ on $\ker(V_{3,81} \to V_{3,27})$, $\ker(V_{5,25} \to V_{5,5})$, and $\ker(V_{5,125} \to V_{5,25})$. *(Note: the reachable-state lower bound $> 10^5$ reported for $(3, 27)$ in the Section 2 table was not independently re-enumerated, and the $(3, 27)$ maximum jet-order entry is contradicted below.)*
* **Exact bivariate matrix Mahler equation and ring/profinite structural framing (Section 3):** Extending the recurrence to the quadrant $\mathbb{N}^2$ yields an exact $2 \times 2$ triangular matrix Mahler functional equation for $F_n(x, y) = (P_n(x, y), R_n(x, y))^T \in \mathbb{Z}[[x, y]]^2$ whose two factors directly mirror the sequential addition of vertical and horizontal rays (independently verified against finite-grid simulations for $b = 2, 3$). The integer-entry action of $M_{e,f}$ validly descends to $\mathcal{J}_R / \mathcal{O}_{b,R}^\perp$ over any commutative ring $R$, the $\mathrm{Ext}^1_R(\mathcal{F}_R / \mathcal{O}_{b,R}, R)$ obstruction to self-injectivity is rigorously established for $R = \mathbb{Z}$ and $R = \mathbb{Z}_2$, and the profinite system $\varprojlim_k V_{p, p^k}$ cleanly separates zero-measure finite-level $\mathbb{Z}_p$-bubbles from profinite convergence of measure $\lim_{k \to \infty} \mu(p, p^k)$.

---

## 2. Prioritized Issues

### [CRITICAL]

No critical flaws found. The core algebraic framework, finite-truncation and rationality theorems for $\mathrm{rad}(m) \mid b$, Hausdorff dimension of the Conant gasket, exact proof of $\mu(2, 8) = 17/40$, and bivariate matrix Mahler recurrence all survive independent first-principles verification.

### [MAJOR]

1. **Algebraic obstruction to the claimed linear $\mathbb{F}_2$-cocycle reduction for $k \ge 4$ and omitted trap boundary conditions (Conjecture 1 and Test 1a):**
   * Conjecture 1 claims that under its kernel-splitting hypothesis, every step from $2^{k-1}$ to $2^k$ reduces $\mu(2, 2^k)$ to an exact $\mathbb{F}_2$-cocycle expectation over the reachable states of $V_{2, 2^{k-1}}$, and Test 1a proposes solving the sparse $\mathbb{F}_2$-cocycle linear system for $\Phi_4$ over the $739{,}032$ reachable states of $V_{2, 8}$ over $\mathbb{Q}$.
   * First-principles Howell/Smith normal form computation of $\mathcal{O}_{2, 2^k}$ for $k = 3, 4, 5, 6$ proves that while $\Phi_3 \in \mathcal{O}_{2, 8}$ has minimal order $2$, **no representative of the unique invariant functional $\Phi_k \in K_k^* = \mathcal{O}_{2, 2^k} / 2\mathcal{O}_{2, 2^k}$ has order $2$ in $\mathcal{O}_{2, 2^k}$ for $k \ge 4$**:
     * $k = 4$ ($m = 16$): $\Phi_4 = 4(XY^2 R + XY^2 P + 3X^2 Y^2 P) \pmod{16}$ has minimal possible order $4$ ($\Phi_4 \notin \mathrm{im}(\mathcal{O}_{2,16}[2] \to K_4^*)$). Direct evaluation on the $(2, 16)$ grid at level $n = 5$ confirms that $\Phi_4$ attains all four residue classes $\{0, 4, 8, 12\} \pmod{16}$ on reachable cells and that its linear pullback increments $M_{e,f}^T(\Phi_4) - \Phi_4$ have order $4$.
     * $k = 5$ ($m = 32$) and $k = 6$ ($m = 64$): the minimal possible order of $\Phi_k$ in $\mathcal{O}_{2, 2^k}$ increases to $8$ and $16$, respectively (with $\mathcal{O}_{2,64}$ having no order-$2$ cyclic summands at all).
   * Consequently, the linear pullback cocycle mechanism of Section 2 ($M_{e,f}^T(\Phi) - \Phi$) cannot produce an $\mathbb{F}_2$-cocycle on $V_{2, 2^{k-1}}$ for any $k \ge 4$. Obtaining an $\mathbb{F}_2$-cocycle on $V_{2, 2^{k-1}}$ requires a nonlinear carry-bit cocycle defined via a set-theoretic section $\sigma: V_{2, 2^{k-1}} \to V_{2, 2^k}$, whereas a linear character-expectation formulation requires $\mathbb{Z}/2^{k-2}\mathbb{Z}$-cocycles over the cyclotomic field $\mathbb{Q}(\zeta_{2^{k-2}})$ (doubling the rational system size at $k = 4$ to $\approx 1.48 \times 10^6$ variables over $\mathbb{Q}(i)$ and scaling field degree exponentially in $k$). Neither obstruction is recognized in Conjecture 1 or Test 1a.
   * Independently, Test 1a fails to specify the modified boundary conditions required on $V_{2, 8}$: unlike $V_{2, 4}$ (where $\{0\}$ is the unique absorbing SCC and $\mu(2, 4) = 1$), $V_{2, 8}$ is absorbed into the $151$-state non-bubble trap with probability $23/40$. Test 1a omits both the trap boundary condition ($z(\text{trap}) = 0$ alongside $z(0) = 1$) and the resulting adjusted formula $\mu(2, 16) = \frac{1}{2}(\mu(2, 8) + z(s_0))$ in place of $\frac{1}{2}(1 + z(s_0))$.

2. **Direct counterexample at $b = 4$ refuting the general even-base valuation-drop attribution (Conjecture 2, Test 3, and Section 2 Finding 1):**
   * Section 2 Finding 1, Conjecture 2, and Test 3 attribute the expansion of $\mathcal{O}_{b, 2^k}$ and the emergence of non-bubble absorbing SCCs separated by invariant linear functionals to the general even-base valuation drop $v_2\!\left(\binom{b}{2}\right) = v_2(b) - 1$ for "even bases $b$ with $2 \mid m$." Test 3 accordingly frames finding $\mathcal{I}_{b, 2, k} \neq \{0\}$ for "$b = 4$ or $6$" as confirming this general even-base mechanism over a $b = 2$ ($B = 1$) special case.
   * First-principles computation directly refutes this attribution for doubly even bases ($4 \mid b$): at $b = 4$ (where $v_2\!\left(\binom{4}{2}\right) = 1 = v_2(4) - 1$ holds), the $j = 1, s = 1$ leading lift coefficient is even and vanishes modulo $2$, giving $\dim_{\mathbb{F}_2} \mathcal{O}_{4, 2} = 4$ (matching odd primes $\mathcal{O}_{3, 3}$ and $\mathcal{O}_{5, 5}$, not $\mathcal{O}_{2, 2}$), $\log_2 |V_{4, 2^k}| = 4, 10, 18, 29, 40, 52, 66, 81$, and $\dim_{\mathbb{F}_2} \mathcal{I}_{4, 2, k} = 0$ for every $k = 1, \dots, 8$ ($m \le 256$).
   * By contrast, $b = 6$ (a singly even base, $b \equiv 2 \pmod 4$, where $v_2\!\left(\binom{6}{2}\right) = 0$) reproduces the exact $b = 2$ sizes ($\dim_{\mathbb{F}_2} \mathcal{O}_{6, 2} = 6$, $\log_2 |V_{6, 2^k}| = 6, 17, 29, 46, 65$) and yields $\dim_{\mathbb{F}_2} \mathcal{I}_{6, 2, k} = 1$ for $k = 3, 4, 5$. Thus the $k = 1$ generator expansion and the invariant $\mathbb{F}_2$-functionals track $v_2\!\left(\binom{b}{2}\right) = 0$ ($b \equiv 2 \pmod 4$), not the general even-base relation $v_2\!\left(\binom{b}{2}\right) = v_2(b) - 1$, and Test 3's binary "$b = 4$ or $6$" criterion is invalid.

3. **Logical and operational gap between linear-invariant vanishing ($\mathcal{I}_{p,k} = \{0\}$) and absence of non-bubble absorbing SCCs ($\mu(p, p^k) = 1$) (Conjecture 2 and Tests 1–2):**
   * Conjecture 2 pairs the absence of nonzero $M_{e,f}$-invariant $\mathbb{F}_p$-linear functionals on $\ker(V_{p, p^{k+1}} \to V_{p, p^k})$ with $\mu(p, p^k) = 1$, and Section 2 Finding 4 presents the linear-algebraic checks $\mathcal{I}_{p,k} = \{0\}$ on $\ker(V_{3,81} \to V_{3,27})$, $\ker(V_{5,25} \to V_{5,5})$, and $\ker(V_{5,125} \to V_{5,25})$ under the heading "Absence of traps and invariant functionals at odd primes."
   * Vanishing of $\mathcal{I}_{p,k}$ rules out only *linearly* separated absorbing SCCs and does not preclude nonlinearly separated non-bubble traps. In characteristic $p \ge 3$, linearity implies $M_{e,f}(-v) = -M_{e,f}(v)$; any non-bubble absorbing SCC $C$ closed under negation ($C = -C$) forces every invariant linear functional to satisfy $\Phi(v) = \Phi(-v) = -\Phi(v)$, hence $\Phi \equiv 0$ on $C$.
   * Consequently, the polynomial-time linear-algebraic checks in Tests 1 and 2 can only falsify the linear-functional component of Conjectures 1 and 2; they cannot verify either the two-SCC kernel decomposition of Conjecture 1 or the absence of traps ($\mu(p, p^k) = 1$) in Conjecture 2. Directly verifying SCC structure on $K_k$ hits rapid exponential blow-up ($|K_7(2, 128)| = 2^{25} \approx 3.36 \times 10^7$, $|K_5(3, 243)| = 3^{18} \approx 3.87 \times 10^8$, $|K_4(5, 625)| = 5^{14} \approx 6.10 \times 10^9$).

4. **Underestimated computational bottleneck of exact rational linear algebra at $N = 739{,}032$ in Test 1a:**
   * Test 1a treats solving the sparse linear system over the $739{,}032$ reachable states of $V_{2, 8}$ **exactly over $\mathbb{Q}$** as a straightforward finite-time test. Even setting aside the order-$4$ obstruction in Issue 1, direct sparse LU over $\mathbb{Q}$ at $N \sim 7.4 \times 10^5$ is blocked by severe fill-in and multi-precision rational coefficient swell, while modular exact solvers (e.g., Block Wiedemann over $\mathbb{F}_p$ with CRT or Dixon $p$-adic lifting) scale with the unknown bit-length $D$ of the numerator and denominator of $\mu(2, 16)$. The proposal provides no bound on $D$, and the unexplained algebraic collapse to denominator $40$ at $(2, 8)$ (despite forward lumping reducing $3{,}444$ states only to $1{,}694$) offers no guarantee that comparable denominator collapse occurs at $(2, 16)$.

---

### [MINOR]

1. **Factual error in the Section 2 invariant table for $(3, 27)$:**
   * The Section 2 table lists `Max (a, c; a+c) = (3, 3; 5)` for $(3, 27)$. Independent exact Howell-form computation of $\mathcal{O}_{3, 27}$ (cross-checked against direct 2D grid simulation) shows that all $15$ active coordinate columns satisfy $a \le 2$ and $c \le 2$, giving `Max (a, c; a+c) = (2, 2; 4)`. Algebraically, every element of $\mathcal{O}_{3, 27}$ involving an $a = 2$ or $c = 2$ coordinate already carries a coefficient divisible by $3$, and stepping from order $2$ to $3$ along either axis multiplies by $c_2(3, 2, 0, \cdot) = 3^2 = 9$, which vanishes modulo $27$ ($3 \cdot 9 \equiv 0 \pmod{27}$).

2. **Invalid $2$-torsion justification for $\mathrm{Ext}^1_{\mathbb{Z}_p}(\mathcal{F}_{\mathbb{Z}_p} / \mathcal{O}_{2, \mathbb{Z}_p}, \mathbb{Z}_p) \neq 0$ when $p$ is odd (Section 3):**
   * Section 3 states that over "non-self-injective rings such as $\mathbb{Z}$ or the $p$-adic integers $\mathbb{Z}_p$," the cokernel $\mathrm{Ext}^1_R(\mathcal{F}_R / \mathcal{O}_{b,R}, R)$ is "already nonzero at $b = 2$ because $\mathcal{F}_R / \mathcal{O}_{2,R}$ carries $2$-torsion." While valid for $R = \mathbb{Z}$ and $R = \mathbb{Z}_2$, this justification fails for $R = \mathbb{Z}_p$ whenever $p$ is an odd prime, because $2 \in \mathbb{Z}_p^\times$ is a unit and $\mathcal{F}_{\mathbb{Z}_p} / \mathcal{O}_{2, \mathbb{Z}_p}$ cannot carry $2$-torsion.

3. **Unproved intermediate claims, dual-operator imprecision, and overstated literature separation in the Mahler / Christol–Salon discussion (Section 3):**
   * *Unproved steps:* The text invokes $F_\infty(x, y)$ without verifying the $(x, y)$-adic convergence of $F_n \to F_\infty$ (which holds because $M(0, 0) = I_2$), and asserts parenthetically that $F_\infty(x, y)$ is "non-algebraic over $\mathbb{Z}_p$" without proof, citation, or specification of the ambient rational function field $\mathbb{Z}_p(x, y)$ (independent analysis of the diagonal $F_\infty(x, x)$ confirms transcendence over $\mathbb{C}(x, y)$ and $\mathbb{Q}_p(x, y)$ via radial divergence at $b^k$-th roots of unity).
   * *Dual-operator imprecision:* Section 3 states that for $p \mid b$, $\Phi_b(u) = 1 - (1 - u)^b$ maps $(u)$ into $(pu, u^2) \subseteq (p, u)^2$, "contracting jet order modulo $p^k$," without noting that forward powers $\Phi_b(u)^j$ expand to degree $bj$ with leading coefficient $\pm 1 \not\equiv 0 \pmod p$; the jet-order contraction occurs on the *dual* (transpose) pullback $\Phi_b^*$.
   * *Overstated separation from Christol–Salon and automaticity literature:* Grouping classical Christol–Salon together with prime-power theorems as "strictly outside" overstates the divide: for prime-power base $b = p^r$ and modulus $m = p$ ($\alpha = 1$), Frobenius gives $F_\infty(x^{p^r}, y^{p^r}) \equiv F_\infty(x, y)^{p^r} \pmod p$, so $F_\infty(x, y) \pmod p$ *is* algebraic over $\mathbb{F}_p(x, y)$ and falls directly inside Salon's (1986, 1987) multivariate Christol theorem. Similarly, attributing the failure of automatic-sequence theorems in the coprime regime $L \nmid b$ to multiplicative independence of $b$ and $L$ is imprecise: whenever $L \mid (b - 1)$, $(1 - x)$ divides $[b - 1]_x$ in $\mathbb{F}_L[x]$, the poles cancel modulo $L$, and $F_\infty(x, y) \pmod L$ is $b$-automatic despite $b$ and $L$ being multiplicatively independent.
   * *Literature grounding and citations:* The discussion omits closely related work on $p$-automaticity of $p$-Mahler solutions modulo $p^d$ for linear cellular automata (e.g., Barbé, Peitgen, and Skordev 1999; von Haeseler–Peitgen–Skordev), relies on bare author-year tags without full bibliographic details (including the vague range "Rowland and Yassawi 2015, 2024–2026"), invokes the "multigraph extension of Mauldin and Williams (1988)" without citing its source, and references OEIS A328078 without stating its definition or provenance.

4. **Under-specified formal hypotheses in the Hausdorff dimension theorem (Section 1):**
   * The general statement $\dim_H(\text{non-bubble fractal}) = \log_b(\rho(A_{\mathrm{trans}}))$ omits two necessary conditions from its formal hypotheses: (i) $A_{\mathrm{trans}}$ must be explicitly restricted to the *reachable* transient subgraph from $s_0$ (to exclude potentially larger unreachable SCCs); and (ii) identifying the GD-IFS limit set with the geometric non-bubble set (which differs by a countable union of dimension-$1$ base-$b$ grid segments) requires $\log_b(\rho(A_{\mathrm{trans}})) > 1$, which is noted only parenthetically rather than stated as a hypothesis or proved in general.

5. **Localized algebraic, prime-power lifting, and terminological imprecisions (Sections 1, 2, and 4):**
   * *Unstated identity in Section 1:* Concluding that "$M_{e,f}(v) = 0$ for all $(e, f)$ forces $v = 0$" is presented via "Thus..." as an immediate consequence of the observability-submodule definition, whereas it actually relies on the specific recurrence identities $T_0 = M_{0,1}^T(P_{0,0}) - M_{0,0}^T(P_{0,0})$ and $P_{0,0} = T_1 - T_0$ (valid for all $b \ge 2$).
   * *Incomplete prime-power lifting caveat in Section 1:* In both coprime boundary-relaxation bullets ($L \mid b - 1$ and $L \nmid b(b - 1)$), the parenthetical remarks that a mod-$L$ bubble becomes a mod-$m$ bubble only when combined with vanishing across "all other prime-power factors of $m$" overlook that when $L^2 \mid m$, the cell must also lift to a bubble modulo the $L$-primary factor $L^a \parallel m$ itself (e.g., at $(b, m) = (3, 4)$ with $L = 2 \mid (b - 1)$, a cell with $(P, R) \equiv (0, 0) \pmod 4$ is a mod-$2$ bubble but produces nonzero horizontal rays of colour $2 \pmod 4$ at level $1$). In the $L \nmid b(b - 1)$ bullet, the text also writes "$\ker(\mathcal{O}_{b,L})$" for the annihilator $\mathcal{O}_{b,L}^\perp$.
   * *Terminological slips in Section 2:* In $\mathcal{O}_{2,8} \cong (\mathbb{Z}/8\mathbb{Z})^6 \oplus (\mathbb{Z}/4\mathbb{Z})^5 \oplus \mathbb{Z}/2\mathbb{Z}$, the order-$2$ *invariant factor* is unique, not the direct summand itself as a canonical subgroup; and describing all four cocycle right-hand sides as "$2$ times an order-$2$ functional already in $\mathcal{O}_{2,4}$" is slightly imprecise for $(e, f) = (1, 0)$, where the right-hand side is $0 = 2 \cdot 0$ ($2$-torsion of order $1$).
   * *Indexing ambiguity in Test 2 (Section 4):* Writing "$\mathcal{I}_{p, k} \subseteq \ker(V_{p, p^{k+1}} \to V_{p, p^k})^*$ ... for $(3, 3^k)$ at $k = 4, 5, 6$ and $(5, 5^k)$ at $k = 3, 4, 5$" leaves ambiguous whether $k$ indexes the upper or lower modulus in the kernel (both interpretations yield $\mathcal{I}_{p,k} = \{0\}$).

## How this idea was made

**Derived from:**

- Observability Submodules and Cocycle Reduction Explain the 17/40 Bubble Share (`prudent-delta-giraffe`): `cosci/run-1/abandoned/observability-submodules-and-cocycle-reduction-explain-the-1-5f8d1bfc.md`

This idea was abandoned.

## References
<!-- citation_style: ieee -->

[175] E. Rowland and R. Yassawi, [**Automatic congruences for diagonals of rational functions**](https://arxiv.org/abs/1310.8635), *arxiv.org*, 2013. 10.5802/jtnb.901

[277] E. Rowland and R. Yassawi, [**Profinite automata**](https://arxiv.org/abs/1403.7659), *arxiv.org*, 2014. 10.1016/j.aam.2016.11.005

[363] E. Rowland and D. Zeilberger, [**A Case Study in Meta-AUTOMATION: AUTOMATIC Generation of Congruence   AUTOMATA For Combinatorial Sequences**](https://arxiv.org/abs/1311.4776), *arxiv.org*, 2013. 10.1080/10236198.2013.876422

[423] E. Rowland, M. Stipulanti, and R. Yassawi, [**An elementary proof of Bridy's theorem**](https://arxiv.org/abs/2308.10977), *arxiv.org*, 2023. 10.1016/j.ffa.2025.102621

[429] V. Chousionis, D. Leykekhman, and M. Urbański, [**The dimension spectrum of graph directed Markov systems**](https://arxiv.org/abs/1802.01125), *arxiv.org*, 2018.

[430] S. Kaliszewski, A. Morgan, and J. Quigg, [**Ionescu's theorem for higher rank graphs**](https://arxiv.org/abs/1405.5922), *arxiv.org*, 2014.

[431] S. Yurkevich, [**Diagonal Representation of Algebraic Power Series: A Glimpse Behind the Scenes**](https://arxiv.org/abs/2010.14386), *arxiv.org*, 2020.

[432] A. Bostan, L. Dumont, and B. Salvy, [**Algebraic Diagonals and Walks**](https://arxiv.org/abs/1510.04080), *arxiv.org*, 2015. 10.1145/2755996.2756663

[501] K. Medynets and B. Solomyak, [**Second Order Ergodic Theorem for Self-Similar Tiling Systems**](https://arxiv.org/abs/1209.4073), *arxiv.org*, 2012.

[502] B. Adamczewski and R. Yassawi, [**A note on Christol's theorem**](https://arxiv.org/abs/1906.08703), *arxiv.org*, 2019.

