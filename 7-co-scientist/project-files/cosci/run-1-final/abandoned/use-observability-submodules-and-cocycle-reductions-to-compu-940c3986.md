# Use observability submodules and cocycle reductions to compute bubble shares

**Goal:** Abstract & Intersectional Structure of the Conant Gasket
**Status:** HIGH POTENTIAL
**Review score:** 4.0 / 5
**Tournament record:** 7 won, 9 lost, 4 drawn of 20
**Generated on:** December 31, 2026

---

> ### Agent Insights
>
> The proposed framework provides a rigorous local jet-space reduction and exact probability calculations for specific parameter regimes, yet certain theoretical extensions face hurdles. A core conjecture regarding even-base trap mechanisms fails under direct computation at a base of four. Furthermore, exact rational solutions for larger parameter scales encounter substantial computational obstacles concerning dense linear systems and unknown denominator bounds. While the foundational algebraic machinery and low-parameter invariants are sound, these discrepancies indicate that broader universality claims require careful re-evaluation and more refined structural constraints prior to general application.

## Abstract

The proposed framework reformulates the $(b, m)$ Conant gasket recurrence as a position-independent family of linear child maps acting on an infinite jet space of iterated prefix sums $(X^a Y^c P, X^a Y^c R)$, and quotients by an observability submodule $\mathcal{O}_{b,m}$ to produce a canonical state space $V_{b,m}$ in which $0$ is the unique bubble state. This unifies all parameter regimes: when $\mathrm{rad}(m) \mid b$, jet orders truncate uniformly and $V_{b,m}$ is finite, establishing that the array is a 2D $b$-automatic sequence, that bubble measures are exact rational numbers, and that non-bubble fractals have Hausdorff dimensions given by the spectral radius of a graph-directed IFS. Computationally and algebraically, the authors identify an even-base $2$-adic valuation anomaly ($v_2(\binom{b}{2}) < v_2(b)$) that enlarges $\mathcal{O}_{b,m}$ and produces unique invariant $\mathbb{F}_2$-functionals and a $151$-state non-bubble trap in the $2$-torsion kernels at $b=2$, enabling an exact $\mathbb{F}_2$-cocycle reduction over the $3{,}444$-state graph $V_{2,4}$ that proves the $(2,8)$ bubble share is $17/40$ (alongside proof that $(3,27)$ has measure $1$ and $(2,4)$ shares the $(2,2)$ transient spectral radius). Finally, the framework bridges the recurrence to bivariate $b$-Mahler generating-function systems and profinite inverse limits over $\mathbb{Z}_p$, yielding falsifiable conjectures—testable via sparse modular linear solves for $(2,16)$ and kernel-invariant checks at $b=4$ and odd primes—positing that non-bubble traps occur for even bases via persistent $1$-dimensional kernel cocycles while remaining absent for odd primes.

## Attributes

| Attribute | Value |
|---|---|
| Mathematical Framework | Transfer Matrices |
| Evidence Strength | 5 |
| Correctness | 4 |
| Novelty | 4 |
| Feasibility | 3 |

## Core Hypothesis and Innovations

### 1. Local Jet-Space Substitution and the Observability Quotient

#### Established Baseline
From `co-scientist-brief.md`, fixing integers \(b \ge 2\) and \(m \ge 2\), the cumulative top-edge and left-edge sums \((P, R)\) over \(\mathbb{Z}/m\mathbb{Z}\) evolve from level \(n\) to level \(n+1\) at child \((bp + e, bq + f)\) (\(0 \le e, f < b\)) via
\[
R'(bp + e, bq + f) = T_e(p, q) = R(p, q) + B (XP)(p, q) + e P(p, q),
\]
\[
P'(bp + e, bq + f) = P(p, q) + B (Y T_e)(p, q) + f T_e(p, q),
\]
where \(B = b - 1\) and \(X, Y\) are strict prefix sums along rows and columns. A cell is a bubble if and only if \(P = 0\) and \(T_e = 0\) for all \(e\) in it and all its descendants. Because \(T_e = T_0 + e P\), cell visibility is completely captured by the two linear functionals \(P\) and \(T_0 = R + B XP\).

Also established in `co-scientist-brief.md` is the one-dimensional polynomial-lift lemma: for any sequence \(F\) at level \(n\) and \(s \in \{0, 1\}\), setting \(G(bk + f) = \binom{f}{s} F(k)\) yields, for every \(j \ge 1\),
\[
(Y^j G)(bq + f_0) = \sum_{i=0}^{j} c_i(b, j, s, f_0)\, (Y^i F)(q),
\]
with integer coefficients \(c_i\) depending only on \((b, j, s, f_0)\) and leading coefficient \(c_j(b, j, 0, f_0) = b^j\). Direct expansion of the same proof's degree-\((j-1)\) polynomial \(g(d) = \sum_{f=0}^{b-1} \binom{f}{s} \binom{bd + f_0 - f - 1}{j-1}\) in the basis \(\binom{d-1}{i-1}\) yields the companion leading coefficient for \(s = 1\), namely \(c_j(b, j, 1, f_0) = \binom{b}{2} b^{j-1}\). Both the baseline recurrence and this lift lemma hold unchanged at the top and left boundaries (\(p = 0\) or \(q = 0\)), because strict prefix sums over empty index sets vanish there.

#### Exact Locality on the Jet Space
Expanding \(R'\) and \(P'\) in the binomial basis \(\binom{e}{s_x}\binom{f}{s_y}\) (\(s_x, s_y \in \{0, 1\}\)) gives
\[
R'(bp+e, bq+f) = \binom{e}{0}\binom{f}{0}(R + B XP) + \binom{e}{1}\binom{f}{0} P,
\]
\[
P'(bp+e, bq+f) = \binom{e}{0}\binom{f}{0}(P + B YR + B^2 XYP) + \binom{e}{1}\binom{f}{0}(B YP) + \binom{e}{0}\binom{f}{1}(R + B XP) + \binom{e}{1}\binom{f}{1} P.
\]
Because the strict prefix-sum operators \(X'\) and \(Y'\) at level \(n+1\) act independently on the two coordinates and commute, applying the 1D lift lemma along each axis expresses every iterated prefix sum \((X'^a Y'^c P')(bp+e_0, bq+f_0)\) and \((X'^a Y'^c R')(bp+e_0, bq+f_0)\) as an exact \(\mathbb{Z}\)-linear combination of \((X^i Y^j P)(p, q)\) and \((X^i Y^j R)(p, q)\) with \(i \le a + 1\) and \(j \le c + 1\).

Let \(\mathcal{J}_m = (\mathbb{Z}/m\mathbb{Z})^{\mathbb{N}^2 \times \{P, R\}}\) be the jet space of a cell, and let \(\mathcal{F}_m = \bigoplus_{\mathbb{N}^2 \times \{P, R\}} (\mathbb{Z}/m\mathbb{Z}) \subseteq \mathrm{Hom}(\mathcal{J}_m, \mathbb{Z}/m\mathbb{Z})\) be its finitely supported dual, with basis functionals \(P_{a,c}(J) = X^a Y^c P\) and \(R_{a,c}(J) = X^a Y^c R\). The level-to-level update is then a family of \(b^2\) linear maps \(M_{e_0, f_0}: \mathcal{J}_m \to \mathcal{J}_m\) (\(0 \le e_0, f_0 < b\)), depending only on \((b, m)\) and not on the cell coordinates \((p, q)\) or level \(n\), whose dual pullbacks \(M_{e_0, f_0}^T\) preserve \(\mathcal{F}_m\).

Define the **observability submodule** \(\mathcal{O}_{b,m} \subseteq \mathcal{F}_m\) as the smallest \(\mathbb{Z}/m\mathbb{Z}\)-submodule containing \(P_{0,0}\) and \(T_0 = R_{0,0} + B P_{1,0}\) that is closed under all \(M_{e_0, f_0}^T\). Because \(\mathcal{J}_m = \mathrm{Hom}_{\mathbb{Z}/m\mathbb{Z}}(\mathcal{F}_m, \mathbb{Z}/m\mathbb{Z})\) and \(\mathbb{Z}/m\mathbb{Z}\) is a self-injective ring, the restriction map induces a canonical isomorphism
\[
V_{b,m} := \mathcal{J}_m / \mathcal{O}_{b,m}^\perp \xrightarrow{\;\sim\;} \mathrm{Hom}_{\mathbb{Z}/m\mathbb{Z}}(\mathcal{O}_{b,m}, \mathbb{Z}/m\mathbb{Z})
\]
unconditionally, whether \(\mathcal{O}_{b,m}\) is finite or infinite. By construction:
1. Each \(M_{e_0, f_0}\) descends to a well-defined linear map on \(V_{b,m}\).
2. A cell with projected state \(v \in V_{b,m}\) is a bubble if and only if \(\langle v, g \rangle = 0\) for all \(g \in \mathcal{O}_{b,m}\), i.e., if and only if \(v = 0 \in V_{b,m}\). Thus \(0 \in V_{b,m}\) is the unique bubble state.
3. For the framed unit square at level \(0\), the initial jet has \(P_{0,0} = R_{0,0} = 1\) and all higher prefix sums \(P_{a,c} = R_{a,c} = 0\) for \(a + c > 0\).

#### Unification of the Three Baseline Regimes
The structure of \(\mathcal{O}_{b,m}\) cleanly separates all parameter regimes and clarifies the exact boundary conditions under which bubbles can appear:

- **Invertible coprime regime (\(L \mid m\), \(L \mid (b-1)\)):** Modulo \(L\), \(B = b - 1 \equiv 0\), so all \(X\) and \(Y\) couplings disappear and \(\mathcal{O}_{b,L} = \mathrm{span}_{\mathbb{F}_L}(P_{0,0}, R_{0,0})\) is \(2\)-dimensional. The child maps \((P, R) \mapsto (P + f(R + eP),\, R + eP)\) are invertible on \(\mathbb{F}_L^2\), so the framed cell \((1, 1)\) never hits \((0, 0)\). Relaxing the initial picture so that a cell satisfies \((P, R) \equiv (0, 0) \pmod L\) produces an immediate modulo-\(L\) bubble; it yields a modulo-\(m\) bubble when \(m = L\) (or when the initial data vanish modulo every prime-power factor of \(m\)), whereas for composite \(m\) such as \((b, m, L) = (3, 6, 2)\) with \((h, v) = (2, 2)\), the cell remains visible modulo \(m\).
- **Infinite-observability coprime regime (\(L \mid m\), \(L \nmid b(b-1)\)):** Modulo \(L\), \(B b^j\) is a unit for every \(j \ge 0\). Repeated pullbacks generate all \(Y^j P_{0,0}\), making \(\mathcal{O}_{b,L}\) infinite-dimensional. Any modulo-\(L\) bubble must satisfy \(P(p, k) \equiv 0 \pmod L\) for all \(k \le q\), contradicting a nonzero top edge \(h(p, 0) = P(p, 0) \not\equiv 0 \pmod L\). Relaxing the top-edge condition so that \(h(p, 0) \equiv 0 \pmod L\) permits initial jets in \(\ker(\mathcal{O}_{b,L})\) and hence modulo-\(L\) bubbles (and modulo-\(m\) bubbles when \(m = L\), though not automatically for composite \(m\) such as \((b, m, L) = (2, 15, 3)\) with \((h, v) = (3, 3)\)).
- **Nilpotent truncation regime (\(\mathrm{rad}(m) \mid b\)):** In the binomial expansion of \(R'\) and \(P'\), every term that increases \(X\)-order (\(B XP\) in \(R'\), and \(B^2 XYP\) and \(f B XP\) in \(P'\)) carries \(s_x = 0\), while every term that increases \(Y\)-order (\(B Y T_e\) in \(P'\)) carries \(s_y = 0\). No \(s_x = 1\) term carries an extra \(X\), and no \(s_y = 1\) term carries an extra \(Y\). Consequently, increasing jet order from \(j\) to \(j+1\) along either axis under \(M_{e,f}^T\) always multiplies by the \(s = 0\) leading lift coefficient \(c_j(b, j, 0, \cdot) = b^j\). Writing \(m = \prod_r p_r^{k_r}\) and \(K = \max_r k_r\), we have \(b^j \equiv 0 \pmod m\) for all \(j \ge K\). Since the generators \(P_{0,0}\) and \(T_0\) start at jet order at most \(1\), no pullback can cross from jet order \(K\) to \(K+1\) along either axis, bounding \(a, c \le K\) and forcing \(\mathcal{O}_{b,m}\) and \(V_{b,m}\) to be finite.

Finiteness of \(V_{b,m}\) whenever \(\mathrm{rad}(m) \mid b\) immediately yields two structural consequences:
1. **Exact rationality of bubble shares:** Choosing a uniformly random point in \([0, 1]^2\) corresponds to choosing an i.i.d. uniform sequence \((e_n, f_n) \in \{0, \dots, b-1\}^2\), inducing a finite-state Markov chain on the reachable subset of \(V_{b,m}\) with transition probabilities \(1/b^2\). The Lebesgue measure of the union of all bubbles is the absorption probability into \(\{0\}\), which solves a finite linear system over \(\mathbb{Q}\) and is therefore an exact rational number.
2. **Exact Hausdorff dimension of the non-bubble fractal:** When \(\{0\}\) is the unique absorbing strongly connected component (SCC), the non-bubble set is the limit set of a graph-directed iterated function system (GD-IFS) on the transient states, with similarity contraction ratio \(1/b\) along every directed edge. Every transient state \(v \ne 0\) has at least one transient child (otherwise \(M_{e,f}(v) = 0\) for all \(e, f\), forcing every descendant to vanish and hence \(v = 0\)), so the transient subgraph has no sinks. Because the \(b \times b\) base-\(b\) subcells have disjoint interiors, the graph-directed open set condition holds automatically. Applying the standard multigraph extension of Mauldin and Williams (1988) (allowing parallel edges when distinct \((e, f)\) map a state to the same target), the Hausdorff dimension of the non-bubble fractal is \(\log_b(\rho(A_{\mathrm{trans}}))\), where \(\rho(A_{\mathrm{trans}})\) is the spectral radius of the transient adjacency matrix (boundary overlaps along base-\(b\) grid lines form a countable union of \(1\)-dimensional segments and do not alter Hausdorff dimension whenever \(\log_b(\rho) > 1\)).

---

### 2. Verified Finite-State Invariants, the Even-Base Valuation Anomaly, and Exact Cocycle Reduction for \(17/40\)

#### Verified Finite-State Computations Across \((b, m)\)
Direct symbolic computation of \(\mathcal{O}_{b,m}\) via Smith/Howell normal form, breadth-first traversal of the reachable state graph from the framed unit square, Tarjan SCC decomposition, exact rational linear solving, and sparse eigenvalue computation yields the following verified invariants:

| \((b, m)\) | Generators of \(\mathcal{O}_{b,m}\) | Max \((a, c;\, a+c)\) | \(|V_{b,m}|\) | Reachable states | Closed SCCs (size, type) | Bubble share | Transient \(\rho\) / \(\dim_H\) |
| :--- | :---: | :---: | :---: | :---: | :--- | :---: | :---: |
| \((2, 2)\) | 6 (all ord 2) | \((1, 1;\, 2)\) | \(2^6 = 64\) | 35 | \((1,\text{bubble})\) | \(1\) (exact) | \(3.84937692\dots\) / \(1.94462494\dots\) |
| \((2, 4)\) | 11 (6 ord 4, 5 ord 2) | \((2, 2;\, 3)\) | \(2^{17} = 131{,}072\) | 3,444 | \((1,\text{bubble})\) | \(1\) (exact) | \(3.84937692\dots\) / \(1.94462494\dots\) |
| \((2, 8)\) | 12 (6 ord 8, 5 ord 4, 1 ord 2) | \((2, 2;\, 4)\) | \(2^{29}\) | 739,032 | \((1,\text{bubble})\), \((151,\text{trap})\) | \(17/40\) (exact) | Non-bubble measure \(23/40\) |
| \((3, 3)\) | 4 (all ord 3) | \((1, 1;\, 2)\) | \(3^4 = 81\) | 65 | \((1,\text{bubble})\) | \(1\) (exact) | \(8.34003745\dots\) / \(1.93067903\dots\) |
| \((3, 9)\) | 10 (4 ord 9, 6 ord 3) | \((2, 2;\, 3)\) | \(3^{14}\) | 25,909 | \((1,\text{bubble})\) | \(1\) (exact) | Not yet computed |
| \((3, 27)\) | 12 (4 ord 27, 6 ord 9, 2 ord 3) | \((3, 3;\, 5)\) | \(3^{26}\) | \(>10^5\) (at depth 6) | \((1,\text{bubble})\) in ker | \(1\) (exact)\(^\dagger\) | Not yet computed |
| \((5, 5)\) | 4 (all ord 5) | \((1, 1;\, 2)\) | \(5^4 = 625\) | 625 | \((1,\text{bubble})\) | \(1\) (exact) | \(24.36950163\dots\) / \(1.98412899\dots\) |

*\(^\dagger\)Exhaustive Tarjan SCC analysis over all \(3^{12} = 531{,}441\) states of \(\ker(V_{3,27} \to V_{3,9})\) confirms \(\{0\}\) is the unique closed SCC and every kernel state reaches \(\{0\}\); combined with the bubble share \(\mu(3, 9) = 1\), this proves \(\mu(3, 27) = 1\) identically without enumerating all of \(V_{3,27}\).*

Three structural discoveries emerge from these computations:

1. **The even-base \(2\)-adic valuation anomaly:** For any odd prime \(p\), \(p\) divides \(\binom{p}{2} = p(p-1)/2\), so both the \(s = 0\) leading lift coefficient \(p^j\) and the \(s = 1\) leading lift coefficient \(\binom{p}{2} p^{j-1}\) have \(p\)-adic valuation at least \(j\). For any even base \(b \ge 2\), however, \(v_2(\binom{b}{2}) = v_2(b) - 1 < v_2(b)\), so the \(s = 1\) leading lift coefficient loses one power of \(2\) relative to \(b^j\). At \(b = 2\) (where \(\binom{2}{2} = 1\) is odd), this survival of linear child-index terms expands the observability module: \(\mathcal{O}_{p,p}\) has only \(4\) generators (\(P, T_0, YP, YT_0\)) for \(p = 3\) and \(p = 5\), whereas \(\mathcal{O}_{2,2}\) requires \(6\) generators (adding \(XP\) and \(XYP\)). Strikingly, linear-algebraic kernel checks show that this expansion correlates with the existence of \(M_{e,f}\)-invariant kernel functionals:
   - At \(b = 2\), the successive \(2\)-torsion kernels \(\ker(V_{2, 8} \to V_{2, 4})\) (\(\dim_{\mathbb{F}_2} = 12\)), \(\ker(V_{2, 16} \to V_{2, 8})\) (\(\dim_{\mathbb{F}_2} = 17\)), and \(\ker(V_{2, 32} \to V_{2, 16})\) each admit a **unique** nonzero \(M_{e,f}\)-invariant \(\mathbb{F}_2\)-linear functional.
   - At odd primes \(p \in \{3, 5\}\), the kernels \(\ker(V_{3, 9} \to V_{3, 3})\), \(\ker(V_{3, 27} \to V_{3, 9})\) (\(\dim_{\mathbb{F}_3} = 12\)), \(\ker(V_{3, 81} \to V_{3, 27})\) (\(\dim_{\mathbb{F}_3} = 14\)), \(\ker(V_{5, 25} \to V_{5, 5})\) (\(\dim_{\mathbb{F}_5} = 8\)), and \(\ker(V_{5, 125} \to V_{5, 25})\) (\(\dim_{\mathbb{F}_5} = 11\)) all have **zero** nonzero \(M_{e,f}\)-invariant linear functionals.
2. **Baseline Conant gasket dimension and \((2, 4)/(2, 2)\) spectral invariance:** For both \((2, 2)\) and \((2, 4)\), \(\{0\}\) is the unique absorbing SCC, so bubbles cover Lebesgue measure \(1\). For \((2, 2)\), the transient spectral radius \(\rho = 3.849376920744\dots\) (giving Hausdorff dimension \(\log_2(\rho) = 1.944624942924\dots\)) matches the square of the dominant root of the empirical OEIS A328078 generating-function denominator \(1 - x - 2x^2 + 2x^3 - 4x^4 + 4x^6 - 4x^7\) (reflecting that A328078 counts half-generations). Because \(\pi: V_{2,4} \twoheadrightarrow V_{2,2}\) is a finite-to-one deterministic (right-resolving) graph factor map with identical edge labels \((e, f)\), the fiber over any nonzero mod-\(2\) SCC automatically shares the same spectral radius as its base SCC. The nontrivial content of the verified equality \(\rho(A_{\mathrm{trans}}(2, 4)) = \rho(A_{\mathrm{trans}}(2, 2))\) is therefore that the nonzero kernel \(\ker(\pi) \setminus \{0\}\) (the fiber over the mod-\(2\) bubble state \(0\), which contains a \(34\)-state SCC attaining the same spectral radius \(3.84937692\dots\)) does not exceed the mod-\(2\) transient spectral radius.
3. **Recurring \(151\)-state non-bubble trap at \((2, 8)\) and \((2, 16)\):** At \((2, 8)\), the reachable graph splits into two absorbing SCCs: \(\{0\}\) and a \(151\)-state non-bubble trap lying entirely inside the \(2\)-torsion kernel \(K_3 = \ker(V_{2,8} \to V_{2,4}) = V_{2,8}[2]\). Exhaustive SCC analysis over all \(2^{17} = 131{,}072\) states of \(K_4 = \ker(V_{2,16} \to V_{2,8})\) confirms the exact same kernel anatomy at \((2, 16)\): \(K_4\) has precisely two closed SCCs—\(\{0\}\) (size \(1\)) and a non-bubble trap of size \(151\)—separated by its unique nonzero \(M_{e,f}\)-invariant \(\mathbb{F}_2\)-functional, with zero intermediate-probability states.

#### Exact Cocycle Reduction and Proof of \(17/40\) at \((b, m) = (2, 8)\)
Direct Smith normal form computation shows \(\mathcal{O}_{2,8} \cong (\mathbb{Z}/8\mathbb{Z})^6 \oplus (\mathbb{Z}/4\mathbb{Z})^5 \oplus (\mathbb{Z}/2\mathbb{Z})\), with \(12\) cyclic summands. Its unique order-\(2\) cyclic factor is generated by
\[
\Phi = 4\,(X^2 Y^2 P + X Y^2 R + X Y^2 P + Y^2 R) = 4\,(X + 1) Y^2 T_0 \pmod 8.
\]
Modulo-\(4\) reduction of jet evaluations induces a surjection \(\pi: V_{2,8} \twoheadrightarrow V_{2,4}\) whose kernel \(K_3 = \ker(\pi) = V_{2,8}[2]\) has cardinality \(2^{12} = 4{,}096\).
- **Algebraically proved:** On \(K_3\), \(\Phi\) is invariant under all four child maps \(M_{e,f}\) (\(e, f \in \{0, 1\}\)), evaluating to \(0\) on \(\{0\}\) and to \(4\) on the \(151\)-state trap.
- **Computationally verified:** Exhaustive SCC analysis over all \(4{,}096\) states of \(K_3\) confirms that \(\{0\}\) and the \(151\)-state trap are the only closed SCCs in \(K_3\), and that \(\Phi\) is the unique nonzero \(M_{e,f}\)-invariant linear functional on \(K_3\). Consequently, any cell entering \(K_3\) with \(\Phi = 0\) becomes a mod-\(8\) bubble with probability \(1\), whereas any cell entering \(K_3\) with \(\Phi = 4\) becomes a mod-\(8\) bubble with probability \(0\).

This also completes the rigorous proof of the empirical observation in `co-scientist-brief.md` ("cell fates are decided by the parity of \(X^2 Y^2 P\) once all other prefix sums of order at most \(2\) are even"): requiring all prefix sums of order \(\le 2\) other than \(X^2 Y^2 P\) to be even defines a \(64\)-state subset \(S \subseteq V_{2,4}\) (\(42\) reachable states, only one of which is \(0 \in V_{2,4}\)). Direct check shows that \(S\) is closed under all four \(M_{e,f}\) and annihilates all four cocycle increments below; hence \(\Phi\) is already strictly conserved on \(\pi^{-1}(S)\) and collapses directly to \(4 X^2 Y^2 P \pmod 8\) there.

On all of \(V_{2,8}\), computing the pullbacks of the specific representative \(\Phi = 4(X+1) Y^2 T_0 \pmod 8\) yields four affine \(\mathbb{F}_2\)-cocycle identities:
\[
\begin{aligned}
M_{0,0}^T(\Phi) - \Phi &\equiv 4\,(Y T_0 + Y^2 R) \pmod 8, \\
M_{0,1}^T(\Phi) - \Phi &\equiv 4\,(X Y T_0 + Y R + Y^2 R) \pmod 8, \\
M_{1,0}^T(\Phi) - \Phi &\equiv 0 \pmod 8, \\
M_{1,1}^T(\Phi) - \Phi &\equiv 4\,(X + 1) Y T_0 \pmod 8.
\end{aligned}
\]
(Note that replacing \(\Phi\) by a representative agreeing on \(K_3\)—such as \(4(X Y^2 R + X^2 Y^2 P) \pmod 8\), which differs by \(4 Y^2 T_0 \in 2\mathcal{O}_{2,8}\)—shifts these four cocycle increments by a coboundary on \(V_{2,8}\).) Each right-hand side is \(2\) times an order-\(2\) functional already belonging to \(\mathcal{O}_{2,4}\), so its value modulo \(8\) depends only on the projected mod-\(4\) state \(s \in V_{2,4}\). Because \(V_{2,4}\) hits \(0\) with probability \(1\) at an almost-surely finite stopping time \(\tau\), the mod-\(8\) bubble share equals the probability that the accumulated \(\mathbb{F}_2\)-cocycle \(\sum_{t=0}^{\tau-1} \delta_{e_t, f_t}(s_t)\) vanishes modulo \(2\). Equivalently, the signed expectation \(z(s) = \mathbb{E}[(-1)^{\Phi_\tau / 4} \mid s_0 = s]\) solves a \(3{,}444\)-state sparse linear system over \(\mathbb{Q}\) (reduced from \(739{,}032\) states on \(V_{2,8}\)).

Exact rational Gaussian elimination on this \(3{,}444\)-state system yields \(\mu(2, 8) = (1 + z(s_{\mathrm{init}}))/2 = 17/40\) identically. Curiously, \(z(s)\) takes only \(13\) distinct rational values across all \(3{,}444\) reachable states (every denominator dividing \(20\)), yet exact forward partition-refinement lumping of the signed chain compresses \(3{,}444\) states only to \(1{,}694\) classes—indicating that the small denominator \(40\) arises from a non-lumpable algebraic or cohomological symmetry of the cocycle rather than a small forward Markov quotient.

---

### 3. Cross-Disciplinary Correspondences and Ring/Profinite Generalizations

1. **Bivariate Matrix Mahler Systems and Polar Ramification:** Extending the baseline \((b, m)\) recurrence to the infinite quadrant \(\mathbb{N}^2\) with \(F_0(x, y) = (1, 1)^T\) (agreeing with the finite \(b^n \times b^n\) grid modulo \((x^{b^n}, y^{b^n})\)), let \(F_n(x, y) = (P_n(x, y), R_n(x, y))^T \in \mathbb{Z}[[x, y]]^2\). Because \(X\) and \(Y\) act on generating series as multiplication by \(x/(1-x)\) and \(y/(1-y)\), summing the recurrence over \(0 \le e, f < b\) yields an exact \(2 \times 2\) triangular matrix Mahler functional equation over \(\mathbb{Z}[[x, y]]\):
   \[
   F_{n+1}(x, y) = [b]_x [b]_y \begin{pmatrix} 1 & \frac{y[b-1]_y}{(1-y)[b]_y} \\ 0 & 1 \end{pmatrix} \begin{pmatrix} 1 & 0 \\ \frac{x[b-1]_x}{(1-x)[b]_x} & 1 \end{pmatrix} F_n(x^b, y^b), \qquad [k]_x = \frac{1-x^k}{1-x}.
   \]
   The limit series \(F_\infty(x, y) \in \mathbb{Z}[[x, y]]^2\) is a bivariate \(b\)-Mahler series. Its \(b\)-ary Cartier (section) operators \(\Lambda_{e,f}\)—defined on \(\mathbb{Z}[[x, y]]\) by \(H(x, y) = \sum_{e,f=0}^{b-1} x^e y^f \Lambda_{e,f}(H)(x^b, y^b)\)—act on rational multiples of \(F_\infty\) with poles only along \(u = 1 - x = 0\) and \(v = 1 - y = 0\), where pole order \((a, c)\) mirrors jet order \((a, c)\). Under \(x \mapsto x^b\), the polar coordinate transforms via \(\Phi_b(u) = 1 - (1-u)^b = b u - \binom{b}{2} u^2 + \dots\).
   - When \(p \mid b\), \(\Phi_b\) maps the ideal \((u)\) into \((p u, u^2) \subseteq (p, u)^2\), forcing the polar orders of iterated Cartier images modulo \(p^k\) to truncate uniformly—the generating-function dual of jet-order truncation \(a, c \le K\).
   - When \(L \nmid b\), \(\Phi_b'(0) = b \in \mathbb{F}_L^\times\) prevents contraction of \((u)\) modulo \(L\). This also clarifies why classical \(p\)-automaticity theorems (Christol 1979; Christol, Kamae, Mendes France, and Rauzy 1980; Salon 1986, 1987, 'Suites automatiques a multi-indices et algebricite'; Denef–Lipshitz 1987; Rowland–Yassawi 2015, 2024–2026) do not yield the coprime no-bubble theorem at once: Christol (1979; 1980) and Salon (1987) establish automaticity for algebraic power series over finite fields \(\mathbb{F}_q\) (such as \(\mathbb{F}_p\)), while Denef–Lipshitz (1987) (alongside Christol's \(p\)-adic work for univariate series) and Rowland–Yassawi (2015, 2024–2026) extend \(p\)-automaticity modulo \(p^k\) to algebraic power series over \(\mathbb{Z}_p\) or diagonals of rational functions in prime base \(p\) [cite: 159, 356], whereas \(F_\infty(x, y)\) is a \(b\)-Mahler series whose coprime regime has base \(b\) multiplicatively independent of characteristic \(L\).
2. **Multidimensional \(b\)-Automatic Sequences and Substitution Systems:** Whenever \(\mathrm{rad}(m) \mid b\), the finite state space \(V_{b,m}\) equipped with the \(b^2\) transitions \(M_{e,f}\) and the output map \(v \mapsto (P_{0,0}(v), T_0(v))\) is an explicit deterministic finite automaton with output (DFAO) reading the base-\(b\) expansions of \((p, q)\) most-significant-digit first. Consequently, the level-\(n\) cell-color array modulo \(m\) is a **2D \(b\)-automatic sequence** (in the sense of Allouche–Shallit and Salon), realized as the coding of a \(b \times b\) uniform matrix substitution on the finite alphabet \(V_{b,m}\). In the coprime \(L \mid (b-1)\) regime, the array is still \(b\)-automatic via the \(2\)-dimensional invertible quotient \(V_{b,L} = \mathbb{F}_L^2\); in the \(L \nmid b(b-1)\) regime, \(\mathcal{O}_{b,L}\) is infinite-dimensional, so the jet automaton is infinite-state.
3. **Generalization to Arbitrary Commutative Rings \(R\) and \(\mathbb{Z}_p\):** Because the matrices \(M_{e,f}\) have integer entries, they act on \(\mathcal{J}_R\) and descend to the state quotient \(\mathcal{J}_R / \mathcal{O}_{b,R}^\perp\) over any commutative ring \(R\). However, when \(R\) is not self-injective (including \(R = \mathbb{Z}\) and \(R = \mathbb{Z}_p\)), the natural injection \(\mathcal{J}_R / \mathcal{O}_{b,R}^\perp \hookrightarrow \mathrm{Hom}_R(\mathcal{O}_{b,R}, R)\) need not be surjective: its cokernel is controlled by \(\mathrm{Ext}^1_R(\mathcal{F}_R / \mathcal{O}_{b,R}, R)\), which is nonzero at \(b = 2\) because \(\mathcal{F}_R / \mathcal{O}_{2,R}\) carries \(2\)-torsion (already witnessed by the order-\(2\) summands of \(\mathcal{O}_{2,4}\) and \(\mathcal{O}_{2,8}\)). Over \(\mathbb{Z}_p\), the natural dynamical completion is therefore the profinite inverse limit \(\varprojlim_k V_{p, p^k}\) of the finite self-injective quotients. This exhibits a sharp distinction between finite-level bubbles and profinite convergence: hitting \(0 \in \varprojlim_k V_{p, p^k}\) at a finite level would produce a \(\mathbb{Z}\)-bubble and contradict the coprime no-bubble theorem modulo any prime \(L \nmid p\), so the finite-level \(\mathbb{Z}_p\)-bubble measure is identically \(0\), whereas the measure of points converging to \(0\) in the profinite topology is the non-increasing limit \(\lim_{k \to \infty} \mu(p, p^k)\).

---

### 4. Untested Conjectures, Computational Boundaries, and Falsification Criteria

#### Untested Conjectures
- **Conjecture 1 (Persistent \(1\)-dimensional kernel cocycle splitting at \(b = 2\)):** Finiteness of \(V_{2, 2^k}\) proves that every \(\mu(2, 2^k)\) is an exact rational number and is non-increasing in \(k\). Having verified that \(\ker(V_{2, 8} \to V_{2, 4})\) and \(\ker(V_{2, 16} \to V_{2, 8})\) both contain exactly two closed SCCs (sizes \(1\) and \(151\)) separated by a unique nonzero \(M_{e,f}\)-invariant \(\mathbb{F}_2\)-functional, and that \(\ker(V_{2, 32} \to V_{2, 16})\) also has a \(1\)-dimensional invariant functional, we conjecture that for every \(k \ge 3\), \(\ker(V_{2, 2^k} \to V_{2, 2^{k-1}})\) splits the surviving mod-\(2^{k-1}\) bubble basin via a unique \(M_{e,f}\)-invariant \(\mathbb{F}_2\)-functional without introducing intermediate-probability kernel states. In particular, the \((2, 16)\) bubble share \(\mu(2, 16) \approx 0.2138787\) is governed by a single \(\mathbb{F}_2\)-cocycle driven by the \(739{,}032\)-state chain \(V_{2, 8}\) (whose ratio \(\mu(2, 16)/\mu(2, 8) \approx 0.5032\) reflects near-equidistribution of the mod-\(16\) cocycle parity).
- **Conjecture 2 (Even-base versus odd-prime trap dichotomy):** We conjecture that non-bubble absorbing SCCs in the \(\mathrm{rad}(m) \mid b\) regime are driven specifically by the even-base valuation drop \(v_2(\binom{b}{2}) = v_2(b) - 1 < v_2(b)\). Specifically: (a) for every even base \(b \ge 2\) (starting with \(b = 4\) and \(b = 6\)), the \(2\)-torsion kernels \(\ker(V_{b, 2^{k+1}} \to V_{b, 2^k})\) develop a nonzero \(M_{e,f}\)-invariant \(\mathbb{F}_2\)-functional for sufficiently large \(k\), yielding rational bubble shares \(\mu(b, 2^k) < 1\); whereas (b) for every odd prime \(p\) and every \(k \ge 1\), \(\ker(V_{p, p^{k+1}} \to V_{p, p^k})\) admits no nonzero \(M_{e,f}\)-invariant \(\mathbb{F}_p\)-linear functional (consistent with all verified cases \((3, 9), (3, 27), (3, 81), (5, 25), (5, 125)\)).

#### Provenance, Scalability Limits, and Concrete Falsification Tests
Locality of \(M_{e,f}\), finiteness of \(\mathcal{O}_{b,m}\) whenever \(\mathrm{rad}(m) \mid b\), exact rationality of all \(\mathrm{rad}(m) \mid b\) bubble shares, the multigraph GD-IFS dimension formula, the invariance of \(\Phi\) on \(K_3\), and the bivariate matrix Mahler equation are algebraically proved. The state counts, SCC decompositions, spectral radii, exact rational solve \(\mu(2, 8) = 17/40\), proof of \(\mu(3, 27) = 1\), and kernel invariant dimensions up to \((2, 32)\), \((3, 81)\), and \((5, 125)\) are verified by exhaustive finite-state computation.

The principal limitation is exponential growth of the ambient state space with exponent \(k\): \(|V_{2, 2^k}| = 2^{17}, 2^{29}, 2^{46}, 2^{65}, 2^{84}\) for \(k = 2, \dots, 6\), and reachable states jump from \(3{,}444\) at \((2, 4)\) to \(739{,}032\) at \((2, 8)\) and exceed \(10^5\) by depth \(9\) at \((2, 16)\) without saturating. Consequently, determining whether the profinite limit \(\lim_{k \to \infty} \mu(2, 2^k)\) vanishes (as suggested if each lift halves the bubble basin) requires an analytical bound on conditional cocycle splitting rather than finite enumeration.

Four concrete, finite-level computations directly test and could falsify the open claims above:
1. **Exact rational value of \(\mu(2, 16)\):** Solve the sparse signed-expectation linear system for the verified \(K_4\) cocycle on the \(739{,}032\)-state graph \(V_{2,8}\) using modular (CRT or Dixon \(p\)-adic lifting) sparse linear algebra over \(\mathbb{F}_q\). Obtaining an exact rational disagreeing with \(0.2138787\dots\) would falsify Conjecture 1's cocycle reduction at \(k = 4\).
2. **Even-base \(b = 4\) kernel test:** Compute \(\mathcal{O}_{4, 2^k}\) and the \(M_{e,f}\)-invariant subspace of \(\ker(V_{4, 2^{k+1}} \to V_{4, 2^k})\) for \(k = 1, 2, 3, 4\). Finding zero invariant functionals and no non-bubble closed SCCs at \(b = 4\) would falsify Conjecture 2(a) and show the trap is specific to \(b = 2\) rather than the general \(v_2(\binom{b}{2}) < v_2(b)\) anomaly.
3. **Odd-prime kernel and spectral checks:** Compute the transient spectral radius \(\rho(A_{\mathrm{trans}}(3, 9))\) on the \(25{,}909\)-state graph to test whether the \((2, 4)/(2, 2)\) spectral invariance extends to odd primes, and compute the \(M_{e,f}\)-invariant subspace of \(\ker(V_{7, 49} \to V_{7, 7})\) and \(\ker(V_{3, 243} \to V_{3, 81})\); any nonzero invariant functional would directly falsify Conjecture 2(b).
4. **Non-linear trap search at \((2, 32)\):** Test whether \(\ker(V_{2, 32} \to V_{2, 16})\) contains any closed SCC beyond \(\{0\}\) and the image of the \(151\)-state trap, or any state with strictly intermediate absorption probability \(p \in (0, 1)\), which would falsify Conjecture 1 at \(k = 5\).

## Evidence and Assessment

## 1. Key Strengths

* **Rigorous local jet-space formulation and unification of the $(b, m)$ regimes:** Expanding the baseline recurrence $(R', P')$ in the bivariate binomial basis $\binom{e}{s_x}\binom{f}{s_y}$ and applying the 1D polynomial-lift lemma independently along each axis turns the non-local prefix-sum recurrence into a coordinate- and level-independent linear action $M_{e_0, f_0}$ on the jet space $\mathcal{J}_m$. Independent algebraic and Python verification confirms the 1D lift-lemma leading coefficients ($b^j$ for $s=0$ and $\binom{b}{2}b^{j-1}$ for $s=1$), boundary invariance at $p = 0$ and $q = 0$, the exactness of the dual observability submodule $\mathcal{O}_{b,m}$, the self-injective quotient isomorphism $V_{b,m} = \mathcal{J}_m / \mathcal{O}_{b,m}^\perp \xrightarrow{\sim} \mathrm{Hom}_{\mathbb{Z}/m\mathbb{Z}}(\mathcal{O}_{b,m}, \mathbb{Z}/m\mathbb{Z})$, and the characterization of $0 \in V_{b,m}$ as the unique bubble state. This single construction cleanly unifies the invertible coprime regime ($L \mid (b-1)$), the infinite-observability coprime regime ($L \nmid b(b-1)$), and the nilpotent truncation regime ($\mathrm{rad}(m) \mid b$).
* **Proved rationality and GD-IFS Hausdorff dimension in the $\mathrm{rad}(m) \mid b$ regime:** The nilpotent truncation proof ($a, c \le K$ for $m = \prod_r p_r^{k_r}$ with $K = \max_r k_r$) was independently verified algebraically and across 14 $(b, m)$ parameter pairs, establishing finiteness of $V_{b,m}$ and thereby exact rationality of all $\mathrm{rad}(m) \mid b$ bubble shares. Applying the multigraph Mauldin–Williams (1988) theorem to the reachable transient subgraph yields the Hausdorff dimension $\log_b(\rho(A_{\mathrm{trans}}))$ when $\{0\}$ is the unique absorbing SCC; independent computation confirms the reported transient spectral radii and dimensions for $(2, 2)$ ($\rho \approx 3.84937692$, $\dim_H \approx 1.94462494$), $(3, 3)$ ($\rho \approx 8.34003745$, $\dim_H \approx 1.93067903$), and $(5, 5)$ ($\rho \approx 24.36950163$, $\dim_H \approx 1.98412899$), and additionally confirms that the $(3, 9)$ reachable transient spectral radius ($\rho \approx 8.34003757$) matches $(3, 3)$.
* **Exact $\mathbb{F}_2$-cocycle reduction explaining $\mu(2, 8) = 17/40$:** Independent Howell/Smith normal form computation confirms the cyclic decomposition $\mathcal{O}_{2,8} \cong (\mathbb{Z}/8\mathbb{Z})^6 \oplus (\mathbb{Z}/4\mathbb{Z})^5 \oplus (\mathbb{Z}/2\mathbb{Z})$, the order-$2$ generator $\Phi = 4(X+1)Y^2 T_0 \pmod 8$, the $K_3 = \ker(V_{2,8} \to V_{2,4})$ anatomy ($4{,}096$ states with exactly two closed SCCs: $\{0\}$ and the $151$-state non-bubble trap, separated by the unique nonzero invariant linear functional $\Phi|_{K_3}$), and all four affine $\mathbb{F}_2$-cocycle identities on $V_{2,8}$. Independent breadth-first traversal of $V_{2,4}$ confirms $3{,}444$ reachable states, and exact rational solution of the resulting $3{,}444$-state signed-expectation system confirms $\mu(2, 8) = 17/40$ as well as the observation that $z(s)$ takes exactly $13$ distinct rational values with denominators dividing $20$. Furthermore, independent computation confirms the $K_5 = \ker(V_{2,32} \to V_{2,16})$ anatomy ($524{,}288$ states, exactly two closed SCCs of sizes $1$ and $151$, zero intermediate-probability states) and zero nonzero invariant linear functionals on $\ker(V_{7, 49} \to V_{7, 7})$ and $\ker(V_{3, 243} \to V_{3, 81})$.
* **Substantive cross-disciplinary correspondences and ring/profinite structure:** Independent symbolic and computational checks confirm the closed-form $2 \times 2$ triangular bivariate matrix Mahler functional equation for $F_n(x, y)$, its $(x, y)$-adic convergence to $F_\infty(x, y)$, the polar-ramification contraction of Cartier operators $\Lambda_{e,f}$ when $p \mid b$, and the primary literature boundaries explaining why classical $p$-automaticity theorems (Christol 1979; Christol–Kamae–Mendès France–Rauzy 1980; Salon 1986, 1987; Denef–Lipshitz 1987; Rowland–Yassawi 2015, 2024–2026) do not directly yield the coprime no-bubble theorem. The profinite inverse limit $\varprojlim_k V_{p, p^k}$ over $\mathbb{Z}_p$ and the sharp separation between finite-level $\mathbb{Z}_p$-bubbles (measure $0$ from integer initial data) and profinite convergence ($\lim_{k \to \infty} \mu(p, p^k)$) are rigorously established.
* **Explicit scope of unverified reported computations:** Because two deep-validation subgroups (Subgroups 4 and 8) were cancelled prior to completion due to budget exhaustion, several reported numerical claims were **not** independently re-verified: the $1{,}694$-class forward partition-refinement lumping count on $V_{2,4}$; the exhaustive SCC checks on $K_4 = \ker(V_{2,16} \to V_{2,8})$ ($2^{17}$ states) and $\ker(V_{3,27} \to V_{3,9})$ ($3^{12}$ states, underlying $\mu(3, 27) = 1$); the absorption verifications $\mu(2, 4) = 1$ (on which the $(2, 8)$ cocycle reduction depends) and $\mu(3, 9) = 1$; the reported kernel invariant dimensions for $(3, 81)$ and $(5, 125)$; and $|V_{2, 64}| = 2^{84}$.

---

## 2. Prioritized Issues

### [CRITICAL]
No critical flaws found.

---

### [MAJOR]

1. **Direct falsification of Conjecture 2(a) and the $v_2(\binom{b}{2}) < v_2(b)$ trap mechanism at $b = 4$**
   * Section 2 (Discovery 1) and Conjecture 2(a) attribute both the $4 \to 6$ observability-module expansion and the emergence of non-bubble absorbing SCCs in the $\mathrm{rad}(m) \mid b$ regime to the general even-base $2$-adic valuation drop $v_2(\binom{b}{2}) = v_2(b) - 1 < v_2(b)$, explicitly predicting that every even base $b \ge 2$ (starting with $b = 4$ and $b = 6$) develops a nonzero $M_{e,f}$-invariant $\mathbb{F}_2$-functional in $\ker(V_{b, 2^{k+1}} \to V_{b, 2^k})$ for sufficiently large $k$.
   * Direct computation at $b = 4$—where $v_2(\binom{4}{2}) = 1 < 2 = v_2(4)$ holds—directly contradicts this mechanism and triggers the proposal's own Falsification Test 2:
     * $\mathcal{O}_{4, 2}$ has only $4$ generators ($|V_{4, 2}| = 2^4 = 16$, identical in rank to odd primes $\mathcal{O}_{p, p}$), not $6$.
     * The $M_{e,f}$-invariant subspace of $\ker(V_{4, 2^{k+1}} \to V_{4, 2^k})$ has dimension **$0$** for every $k = 1, 2, 3, 4, 5, 6$ ($m = 4$ through $m = 128$, including $m = 64 = 4^3$ where the 12th generator of order $2$ appears).
     * Exhaustive Tarjan SCC decomposition confirms that $\{0\}$ is the **unique** closed SCC across all states of $\ker(V_{4, 4} \to V_{4, 2})$ ($64$ states, $50$ SCCs), $\ker(V_{4, 8} \to V_{4, 4})$ ($256$ states, $242$ SCCs), and $\ker(V_{4, 16} \to V_{4, 8})$ ($2{,}048$ states, $2{,}034$ SCCs), and all $16$ reachable states of $V_{4, 2}$ reach $\{0\}$, proving $\mu(4, 2) = \mu(4, 4) = \mu(4, 8) = \mu(4, 16) = 1$ (ruling out both linear invariant functionals and non-linear absorbing traps).
   * Conversely, direct computation for $b = 6$ and $b = 10$ (where $b \equiv 2 \pmod 4$, so $v_2(\binom{b}{2}) = 0$) reproduces the exact $(2, 8)$ kernel anatomy ($\log_2|V| = 29$, $\dim(\ker) = 12$, invariant dimension $1$) already at $k = 3$. This also invalidates the binary framing of Falsification Test 2, which asserts that failure at $b = 4$ would show the trap is specific to $b = 2$.

2. **Unanalyzed computational bottleneck in Falsification Test 1 ($\mu(2, 16)$ exact rational linear solve on $739{,}032$ states)**
   * Falsification Test 1 proposes computing the exact rational value of $\mu(2, 16)$ by solving the sparse signed-expectation linear system on the $739{,}032$-state reachable graph $V_{2,8}$ using modular CRT or Dixon $p$-adic lifting over $\mathbb{F}_q$.
   * The transition graph of $V_{2,8}$ is a non-symmetric, $4$-regular affine state graph without low-treewidth planar structure. Without a reported SCC decomposition showing that the transient states split into much smaller components, direct sparse LU over $\mathbb{F}_q$ (for standard Dixon lifting) is vulnerable to severe fill-in (tens to hundreds of GB of RAM), while fill-free black-box solvers (Wiedemann / Block Wiedemann) require $\approx 2N \approx 1.48 \times 10^6$ sparse matrix-vector products per prime ($\sim 4.4 \times 10^{12}$ modular operations per prime).
   * Moreover, the proposal provides no theoretical upper bound on the denominator bit-length of $\mu(2, 16)$. Because the required number of CRT primes or $p$-adic lifting steps scales linearly with the denominator bit-length—and a generic $7.4 \times 10^5$-state rational Markov chain can have denominators of $10^5$–$10^6$ digits—exact rational recovery is potentially intractable if $\mu(2, 16)$ does not share the unexplained small-denominator behavior of $\mu(2, 8) = 17/40$.

---

### [MINOR]

1. **Factual error in the Section 2 invariant table for $(b, m) = (3, 27)$**
   * The Section 2 table of "verified invariants" reports `Max (a, c; a+c) = (3, 3; 5)` for $(3, 27)$. Direct Howell normal form computation and closure verification under all nine pullback operators $M_{e,f}^T \pmod{27}$ show this is false: the $12$ generators of $\mathcal{O}_{3, 27}$ have exact maximum jet order **`(2, 2; 4)`**, and no pullback produces a nonzero term with $a = 3$ or $c = 3$ (algebraically, any term reaching order $2$ already carries a factor of $b^1 = 3$, so lifting to order $3$ multiplies by $b^2 = 9$ and vanishes modulo $27$).

2. **Imprecise collapse of $\Phi$ in the proof of the `co-scientist-brief.md` empirical $X^2 Y^2 P$-parity rule (Section 2)**
   * Section 2 states that on $\pi^{-1}(S) \subseteq V_{2,8}$ (where $S \subseteq V_{2,4}$ is the $64$-state subset obtained by requiring all prefix sums of order $\le 2$ other than $X^2 Y^2 P$ to be even), $\Phi = 4(X^2 Y^2 P + X Y^2 R + X Y^2 P + Y^2 R) \pmod 8$ "collapses directly to $4 X^2 Y^2 P \pmod 8$ there."
   * Direct computation of the Howell basis of $\mathcal{O}_{2,4}$ shows that $2 X Y^2 R$ ($2 R_{1,2}$) does **not** belong to $\mathcal{O}_{2,4}$ (and $R_{1,2}$ does not appear in any generator of $\mathcal{O}_{2,4}$). Thus membership in $S \subseteq V_{2,4}$ forces $Y^2 R$ and $X Y^2 P$ to be even, but does not constrain $X Y^2 R$; on $\pi^{-1}(S)$ alone, $\Phi$ only collapses to $4(X^2 Y^2 P + X Y^2 R) \pmod 8$, and the further reduction to $4 X^2 Y^2 P \pmod 8$ holds only on the strictly smaller jet-space locus where all prefix sums of *coordinatewise* order $\le 2$ (implicitly $a \le 2, c \le 2$ rather than total order $a + c \le 2$, and including $X Y^2 R$) are even.

3. **Scope/quantifier error on $R$ in the $\mathrm{Ext}^1_R$ non-vanishing claim (Section 3.3)**
   * Section 3.3 considers general non-self-injective rings $R$ "(including $R = \mathbb{Z}$ and $R = \mathbb{Z}_p$)" and asserts without restricting $R$ that $\mathrm{Ext}^1_R(\mathcal{F}_R / \mathcal{O}_{b,R}, R)$ "is nonzero at $b = 2$ because $\mathcal{F}_R / \mathcal{O}_{2,R}$ carries $2$-torsion." For $R = \mathbb{Z}_p$ with any odd prime $p$ (and any non-self-injective ring in which $2 \in R^\times$), multiplication by $2$ is invertible, so $\mathcal{F}_R / \mathcal{O}_{2,R}$ has no $2$-torsion.

4. **Output-map mismatch ("cell-color array") and unstated leading-zero invariance in the 2D $b$-automatic realization (Section 3.2)**
   * Section 3.2 states that $V_{b,m}$ with output map $v \mapsto (P_{0,0}(v), T_0(v))$ realizes "the level-$n$ cell-color array modulo $m$" as a coding of a $b \times b$ uniform substitution on $V_{b,m}$. In `co-scientist-brief.md`, cell sides have colours $(h, v)$, whereas $(P_{0,0}, T_0)$ determines only the new interior ray colours and bubble status. Direct check at $(3, 3)$, level $n = 3$ shows that out of $45$ reachable states in $V_{3,3}$, $16$ map to multiple $R$ values, $16$ to multiple $h$ values, and $27$ to multiple $v$ values, so $(h, v)$ is not a coding of $V_{b,m}$.
   * Realizing the array as a single level-independent MSD-first DFAO / fixed point of a uniform substitution relies on the unstated condition $M_{0,0}(s_{\mathrm{init}}) = s_{\mathrm{init}}$, which holds for the framed unit square but fails for general non-framed starting pictures.

5. **Omitted boundary condition, operational underspecification, and epistemic inconsistency in Falsification Test 1 (Section 4)**
   * Unlike $V_{2,4}$ (which hits $\{0\}$ almost surely), $V_{2,8}$ is absorbed by the $151$-state non-bubble trap with probability $23/40$. Section 4 omits both the required zero boundary condition on the $151$-state trap and the resulting formula $\mu(2,16) = (\mu(2,8) + z_4(s_{\mathrm{init}}))/2$ (as opposed to $(1 + z_4)/2$), as well as the explicit formula for the $K_4$ invariant functional and the SCC structure of $V_{2,8}$.
   * In addition, because Section 2 already reports exhaustive SCC verification of all $2^{17}$ states of $K_4$ showing the two-SCC anatomy and zero intermediate-probability states, the $K_4$ cocycle reduction at $k = 4$ is already implied; a discrepancy against $0.2138787\dots$ would therefore indicate truncation error in the baseline numerical estimate or an error in the $K_4$ check rather than falsifying an untested part of Conjecture 1 at $k = 4$.

6. **Omitted step in the transient "no sinks" proof and unstated GD-IFS technicalities (Section 1)**
   * Section 1 argues that every transient state $v \ne 0$ has a transient child because "otherwise $M_{e,f}(v) = 0$ for all $e, f$, forcing every descendant to vanish and hence $v = 0$." Vanishing of all strict descendants does not imply $v = 0$ without also deducing $P_{0,0}(v) = 0$ and $T_0(v) = 0$ at $v$ itself (which holds only because $b \ge 2$ allows recovering $T_0 = M_{0,1}^T(P_{0,0}) - M_{0,0}^T(P_{0,0})$ and $P_{0,0} = (M_{1,1}^T - M_{1,0}^T - M_{0,1}^T + M_{0,0}^T)(P_{0,0})$).
   * The dimension formula $\log_b(\rho(A_{\mathrm{trans}}))$ does not explicitly state that $A_{\mathrm{trans}}$ must be restricted to the *reachable* transient subgraph from $s_{\mathrm{init}}$, and does not note that at $(2, 4)$ distinct SCCs with directed transitions between them share the maximal spectral radius $\rho = 3.84937692\dots$ (which preserves $\dim_H$ under Mauldin–Williams 1988, but affects finiteness of the $\alpha$-dimensional Hausdorff measure).

7. **Reciprocal-root wording error in the OEIS A328078 comparison (Section 2, Discovery 2)**
   * Section 2 states that $\rho = 3.849376920744\dots$ matches the square of the dominant root of the generating-function denominator $1 - x - 2x^2 + 2x^3 - 4x^4 + 4x^6 - 4x^7$. Direct root computation shows that $1.9619829053138\dots$ (whose square is $\rho$) is the dominant root of the *reciprocal* (characteristic) polynomial $x^7 - x^6 - 2x^5 + 2x^4 - 4x^3 + 4x - 4$, i.e., the *reciprocal* of the smallest-modulus root $x_0 \approx 0.5096884\dots$ of the stated denominator.

8. **Missing primary literature grounding and qualitative intertwining morphism for Mahler systems (Section 3.1)**
   * Section 3.1 introduces bivariate matrix Mahler systems and $b$-ary Cartier operators as a primary cross-disciplinary correspondence, yet cites no primary literature on Mahler functions, matrix Mahler systems, or multivariate Mahler's method, preventing assessment of overlap with existing theorems on Cartier-operator bounds for Mahler series modulo $p^k$. Furthermore, the link between the action of $\Lambda_{e,f}$ on polar multiples of $F_\infty$ and the jet-space operators $M_{e,f}$ is described qualitatively ("mirrors jet order $(a, c)$", "generating-function dual") rather than as an explicit intertwining morphism.

9. **Notational inconsistency in Section 1**
   * In the infinite-observability coprime regime, Section 1 refers to "initial jets in $\ker(\mathcal{O}_{b,L})$" rather than $\mathcal{O}_{b,L}^\perp$, inconsistent with the annihilator notation defined earlier in the same section.

## How this idea was made

**Derived from:**

- Observability Submodules and Cocycle Reduction Explain the 17/40 Bubble Share (`prudent-delta-giraffe`): `cosci/run-1/abandoned/observability-submodules-and-cocycle-reduction-explain-the-1-5f8d1bfc.md`

This idea was abandoned.

**Ideas derived from this one:**

- Use p-Adic Jet Quotients to Analyze Conant Gasket Bubble Coverage (`jaunty-butter-emu`): `cosci/run-1/high-potential/use-p-adic-jet-quotients-to-analyze-conant-gasket-bubble-cov-36a8aae4.md`
- Study Nielsen transvections and nilpotent cocycle automaticity in the Conant gasket (`respectful-fiery-roadrunner`): `cosci/run-1/abandoned/study-nielsen-transvections-and-nilpotent-cocycle-automatici-b387935a.md`

## References
<!-- citation_style: ieee -->

[159] [**\[2408.00750\] Algebraic power series and their automatic complexity modulo prime powers - arXiv**](https://arxiv.org/abs/2408.00750), *arxiv.org*.

[356] [**Automatic congruences for diagonals of rational functions. - Open Research Online**](https://oro.open.ac.uk/67095/), *open.ac.uk*.

