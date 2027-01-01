# Local Jet-Space Substitutions and Observability Quotients Determine the 17/40 Bubble Share

**Goal:** Abstract & Intersectional Structure of the Conant Gasket
**Status:** HIGH POTENTIAL
**Review score:** 4.0 / 5
**Tournament record:** 3 won, 11 lost, 1 drawn of 15
**Generated on:** December 31, 2026

---

> ### Agent Insights
>
> The proposal provides a rigorous algebraic reformulation of the planar dynamics, successfully transforming non-local prefix-sum updates into exact finite-state jet operators and yielding sound proofs for several parameter regimes. However, significant technical challenges remain regarding higher-modulus parameter extensions. Specifically, proposed cocycle reductions encounter higher-order lift complications that prevent straightforward signed system formulations, and severe computational scaling barriers hinder exact determinations in larger state spaces. Furthermore, certain auxiliary assumptions concerning boundary conditions and automaticity properties require additional refinement to ensure complete generalizability across all stated parameter sets.

## Abstract

The proposed framework reformulates the $(b, m)$ Conant gasket recurrence as position-independent linear child maps on an infinite jet space of iterated prefix sums, quotiented by an observability submodule $\mathcal{O}_{b,m}$ to yield a state space $V_{b,m}$ in which bubbles correspond uniquely to the zero state. This formulation explains the coprime no-bubble regimes and proves that $V_{b,m}$ is finite whenever $\mathrm{rad}(m) \mid b$, establishing the rationality of prime-power bubble shares, a graph-directed iterated function system formula for the Hausdorff dimension of non-bubble fractals, and exact bridges to bivariate matrix Mahler equations, 2D $b$-automatic sequences, and $\mathbb{Z}_p$ profinite dynamics. Computationally, the proposal identifies an even-base $p$-adic valuation anomaly ($v_2(\binom{b}{2}) < v_2(b)$) that enlarges $2$-adic observability relative to odd primes, rigorously proves the $(2, 8)$ bubble share of $17/40$ by reducing an invariant $\mathbb{F}_2$-functional on $\ker(V_{2,8} \to V_{2,4})$ to a signed linear cocycle system over $V_{2,4}$, and outlines finite-state falsification tests to determine whether higher $2$-adic lifts split solely via linear functionals and whether non-bubble traps can occur for odd primes.

## Attributes

| Attribute | Value |
|---|---|
| Mathematical Framework | Jet-Space Dynamics |
| Evidence Strength | 4 |
| Correctness | 3 |
| Novelty | 4 |
| Feasibility | 2 |

## Core Hypothesis and Innovations

### 1. Local Jet-Space Substitution and the Observability Quotient

#### Established Baseline
As established in `co-scientist-brief.md`, fixing integers \(b \ge 2\) and \(m \ge 2\), the cumulative top-edge and left-edge sums \((P, R)\) evolve from level \(n\) to level \(n+1\) at child \((bp+e, bq+f)\) (\(0 \le e, f < b\)) via
\[
R'(bp+e, bq+f) = T_e(p, q) = R(p, q) + B(XP)(p, q) + e P(p, q),
\]
\[
P'(bp+e, bq+f) = P(p, q) + B(Y T_e)(p, q) + f T_e(p, q),
\]
where \(B = b - 1\) and \(X, Y\) are strict prefix sums along rows and columns. A cell is a bubble if and only if \(P = 0\) and \(T_e = 0\) for all \(e\) in it and all its descendants. Since \(T_e = T_0 + e P\), visibility inside any cell is completely determined by the two linear functionals \(P\) and \(T_0 = R + B XP\).

Also established in `co-scientist-brief.md` is the one-dimensional polynomial-lift lemma: for any function \(F\) at level \(n\) and \(s \in \{0, 1\}\), defining \(G(bk + f) = \binom{f}{s} F(k)\) yields, for every \(j \ge 1\),
\[
(Y^j G)(bq + f_0) = \sum_{i=0}^{j} c_i(b, j, s, f_0)\, (Y^i F)(q),
\]
with integer coefficients \(c_i\) depending only on \((b, j, s, f_0)\) and leading coefficient \(c_j(b, j, 0, f_0) = b^j\). Extending the proof of that lemma directly to \(s = 1\) (where \(\sum_{f=0}^{b-1} \binom{f}{1} = \binom{b}{2}\)) gives the leading coefficient \(c_j(b, j, 1, f_0) = \binom{b}{2} b^{j-1}\). Both the baseline recurrence and this lift lemma remain exact at the top and left boundaries (\(p = 0\) or \(q = 0\)), where strict prefix sums over empty index sets vanish.

#### Deduction: Exact Locality on the Jet Space
Expanding \(R'\) and \(P'\) in the binomial basis \(\binom{e}{s_x}\binom{f}{s_y}\) (\(s_x, s_y \in \{0, 1\}\)) gives
\[
R'(bp+e, bq+f) = \binom{e}{0}\binom{f}{0}(R + B XP) + \binom{e}{1}\binom{f}{0} P,
\]
\[
P'(bp+e, bq+f) = \binom{e}{0}\binom{f}{0}(P + B YR + B^2 XYP) + \binom{e}{1}\binom{f}{0}(B YP) + \binom{e}{0}\binom{f}{1}(R + B XP) + \binom{e}{1}\binom{f}{1} P.
\]
Because the strict prefix-sum operators \(X'\) and \(Y'\) at level \(n+1\) act independently along the horizontal and vertical axes and commute, applying the 1D lift lemma along both axes expresses every iterated prefix sum \((X'^a Y'^c P')(bp+e_0, bq+f_0)\) and \((X'^a Y'^c R')(bp+e_0, bq+f_0)\) as a fixed \(\mathbb{Z}\)-linear combination of \((X^i Y^j P)(p, q)\) and \((X^i Y^j R)(p, q)\) with \(i \le a + 1\) and \(j \le c + 1\).

Let \(\mathcal{J} = (\mathbb{Z}/m\mathbb{Z})^{\mathbb{N}^2 \times \{P, R\}}\) be the jet space of a cell, and let \(\mathcal{F}_{b,m} = \bigoplus_{\mathbb{N}^2 \times \{P, R\}} \mathbb{Z}/m\mathbb{Z}\) be its finitely supported dual, spanned by the coordinate functionals \(P_{a,c}(J) = X^a Y^c P\) and \(R_{a,c}(J) = X^a Y^c R\). The level-to-level update acts on \(\mathcal{J}\) as \(b^2\) linear maps \(M_{e_0, f_0}: \mathcal{J} \to \mathcal{J}\) (\(0 \le e_0, f_0 < b\)), completely independent of cell coordinates \((p, q)\) and level \(n\).

Define the **observability submodule** \(\mathcal{O}_{b,m} \subseteq \mathcal{F}_{b,m}\) as the smallest \(\mathbb{Z}/m\mathbb{Z}\)-submodule containing \(P_{0,0}\) and \(T_0 = R_{0,0} + B P_{1,0}\) that is closed under all dual pullbacks \(M_{e_0, f_0}^T\). Because \(\mathbb{Z}/m\mathbb{Z}\) is a self-injective (quasi-Frobenius) ring, the dual state space \(V_{b,m} = \mathrm{Hom}_{\mathbb{Z}/m\mathbb{Z}}(\mathcal{O}_{b,m}, \mathbb{Z}/m\mathbb{Z})\) is canonically isomorphic to the quotient \(\mathcal{J} / \mathcal{O}_{b,m}^\perp\), even when \(\mathcal{O}_{b,m}\) is infinitely generated. This quotient has three exact properties:
1. Every child map \(M_{e_0, f_0}\) descends to a well-defined linear operator on \(V_{b,m}\).
2. A cell with projected state \(v \in V_{b,m}\) is a bubble modulo \(m\) if and only if \(\langle v, g \rangle = 0\) for all \(g \in \mathcal{O}_{b,m}\), so \(0 \in V_{b,m}\) is the unique bubble state.
3. At level \(0\), the framed unit square has initial state \(v_0 \in V_{b,m}\) with \(P_{0,0} = R_{0,0} = 1\) and all higher strict prefix sums \(P_{a,c} = R_{a,c} = 0\) for \(a + c > 0\). At every level, the top-left corner cell \((0, 0)\) retains empty strict prefix sums and unchanged top/left edges, so \(M_{0,0}(v_0) = v_0\) identically.

#### Coprime Regimes and Boundary Relaxations
When a prime \(L \mid m\) satisfies \(L \nmid b\), the no-bubble theorem of `co-scientist-brief.md` splits into two structurally distinct jet-space behaviors:
- If \(L \mid (b-1)\), then \(B \equiv 0 \pmod L\), decoupling all \(X\) and \(Y\) prefix sums so that \(\mathcal{O}_{b,L} = \mathrm{span}_{\mathbb{F}_L}(P_{0,0}, R_{0,0})\) is \(2\)-dimensional. The child maps \((P, R) \mapsto (P + f(R + eP),\, R + eP)\) are invertible on \(\mathbb{F}_L^2\), keeping the framed cell \((1, 1)\) away from \((0, 0)\).
- If \(L \nmid b(b-1)\), then \(B b^j\) is invertible modulo \(L\) for every \(j \ge 0\). Repeated pullbacks generate all \(Y^j P_{0,0}\), making \(\mathcal{O}_{b,L}\) infinite-dimensional and forcing any bubble modulo \(L\) to satisfy \(P(p, k) \equiv 0 \pmod L\) for all \(k \le q\), contradicting \(h(p, 0) \not\equiv 0 \pmod L\).

Relaxing the boundary assumptions exposes an important distinction between modulo-\(L\) and modulo-\(m\) bubbles when \(L\) is a proper divisor of \(m\). Setting \((P, R) \equiv (0, 0) \pmod L\) when \(L \mid (b-1)\), or setting \(h(p, 0) \equiv 0 \pmod L\) to place an initial jet in \(\ker(\mathcal{O}_{b,L})\) when \(L \nmid b(b-1)\), guarantees a bubble modulo \(L\)—not necessarily modulo \(m\) (for example, at \((b, m, L) = (3, 6, 2)\), a cell with \((h, v) = (2, 2)\) is a mod-\(2\) bubble but not a mod-\(6\) bubble). Producing a bubble modulo \(m\) via relaxed boundaries requires the initial jet to vanish on \(\mathcal{O}_{b, L^{v_L(m)}}\) for every prime \(L \mid m\).

#### Finite Truncation, Rationality, and GD-IFS Dimension when \(\mathrm{rad}(m) \mid b\)
In the binomial expansion of \(R'\) and \(P'\), terms with \(s_x = 1\) never introduce a new \(X\), and terms with \(s_y = 1\) never introduce a new \(Y\). Increasing jet order along an axis from \(j\) to \(j+1\) under \(M_{e,f}^T\) happens exclusively through the \(s = 0\) super-diagonal terms—\(B XP\) in \(R'\), \(B Y T_e\) and \(\binom{e}{0}\binom{f}{1}(B XP)\) in \(P'\) (together with \(B^2 XYP\) from \(B Y(B XP)\))—every one of which carries a factor \(B \cdot c_j(b, j, 0, \cdot) = B b^j\) (even when lower-order couplings \(c_r\) with \(r < j\) remain nonzero modulo \(m\)). Whenever \(\mathrm{rad}(m) \mid b\), write \(m = \prod_r p_r^{k_r}\) and \(K = \max_r k_r\); then \(b^j \equiv 0 \pmod m\) for all \(j \ge K\). Since \(P_{0,0}\) and \(T_0\) have order at most \(1\), no pullback can cross from jet order \(K\) to \(K+1\) along either axis, bounding \(a, c \le K\) and forcing \(\mathcal{O}_{b,m}\) and \(V_{b,m}\) to be finite.

This finite truncation directly establishes two geometric and measure-theoretic theorems for every regime with \(\mathrm{rad}(m) \mid b\):
- **Rationality of bubble shares:** Sampling a uniform point in \([0, 1]^2\) selects i.i.d. uniform digits \((e_n, f_n) \in \{0, \dots, b-1\}^2\), inducing a finite-state Markov chain on the reachable subset of \(V_{b,m}\) with transition probability \(1/b^2\). The Lebesgue measure of all bubbles is the hitting probability of the absorbing state \(0 \in V_{b,m}\), which solves a finite linear system over \(\mathbb{Q}\) and is therefore an exact rational number.
- **Hausdorff dimension of the non-bubble fractal:** When \(\{0\}\) is the unique closed strongly connected component (SCC), the non-bubble set is the limit set of a graph-directed iterated function system (GD-IFS) on the transient states with contraction ratio \(1/b\) along each directed edge. The transient subgraph has no sinks (since \(M_{e,f}(u) = 0\) for all \(e, f\) implies \(u \in \mathcal{O}_{b,m}^\perp\), i.e., \(u = 0\) in \(V_{b,m}\)), and base-\(b\) subsquares have disjoint interiors, automatically satisfying the graph-directed open set condition. Applying the multigraph extension of Mauldin and Williams (1988) [cite: 428, 429, 430] yields Hausdorff dimension \(\log_b(\rho(A_{\mathrm{trans}}))\), where \(\rho(A_{\mathrm{trans}})\) is the spectral radius of the transient multigraph adjacency matrix (boundary overlaps along base-\(b\) grid lines form a countable union of \(1\)-dimensional segments and do not affect Hausdorff dimension whenever \(\log_b(\rho) > 1\)).

---

### 2. Verified Invariants, the Even-Base Valuation Anomaly, and Exact Proof of \(17/40\)

#### Verified Finite-State Computations Across \((b, m)\)
Direct computation of \(\mathcal{O}_{b,m}\) via Howell/Smith normal form, breadth-first reachability from \(v_0\), Tarjan SCC decomposition, and sparse spectral/linear-system solves establishes the following exact invariants (each verified directly from the local maps \(M_{e,f}\)):

| \((b, m)\) | Generators of \(\mathcal{O}_{b,m}\) | Max \((a, c;\, a+c)\) | \(|V_{b,m}|\) | Reachable states | Closed SCCs (size, type) | Bubble share | Transient \(\rho\) / \(\dim_H\) |
| :--- | :---: | :---: | :---: | :---: | :--- | :---: | :---: |
| \((2, 2)\) | 6 (all ord 2) | \((1, 1;\, 2)\) | \(2^6 = 64\) | 35 | \((1,\text{bubble})\) | \(1\) (exact) | \(3.84937692\dots\) / \(1.94462494\dots\) |
| \((2, 4)\) | 11 (6 ord 4, 5 ord 2) | \((2, 2;\, 3)\) | \(2^{17} = 131{,}072\) | 3,444 | \((1,\text{bubble})\) | \(1\) (exact) | \(3.84937692\dots\) / \(1.94462494\dots\) |
| \((2, 8)\) | 12 (6 ord 8, 5 ord 4, 1 ord 2) | \((2, 2;\, 4)\) | \(2^{29}\) | 739,032 | \((1,\text{bubble})\), \((151,\text{trap})\) | \(17/40\) (exact) | Non-bubble has measure \(23/40\) |
| \((3, 3)\) | 4 (all ord 3) | \((1, 1;\, 2)\) | \(3^4 = 81\) | 65 | \((1,\text{bubble})\) | \(1\) (exact) | \(8.34003745\dots\) / \(1.93067903\dots\) |
| \((3, 9)\) | 10 (4 ord 9, 6 ord 3) | \((2, 2;\, 3)\) | \(3^{14}\) | 25,909 | \((1,\text{bubble})\) | \(1\) (exact) | — |
| \((3, 27)\) | — | — | — | — | \((1,\text{bubble})\) in \(K^\dagger\) | \(1\) (exact) | — |
| \((5, 5)\) | 4 (all ord 5) | \((1, 1;\, 2)\) | \(5^4 = 625\) | 625 | \((1,\text{bubble})\) | \(1\) (exact) | \(24.36950163\dots\) / \(1.98412899\dots\) |

*\(^\dagger\)Exhaustive Tarjan SCC analysis over all \(3^{12} = 531{,}441\) states of \(\ker(V_{3,27} \to V_{3,9})\) finds \(\{0\}\) as the unique closed SCC and \(0\) nonzero \(M_{e,f}\)-invariant \(\mathbb{F}_3\)-linear functionals; combined with \(\mu(3,9) = 1\), this proves \(\mu(3,27) = 1\).*

Four structural phenomena emerge from these verified computations and accompanying kernel checks:

1. **The even-base \(p\)-adic valuation anomaly:** For every odd prime \(p\), \(p\) divides \(\binom{p}{2} = p(p-1)/2\), so both the \(s = 0\) leading lift coefficient \(p^j\) and the \(s = 1\) leading lift coefficient \(\binom{p}{2} p^{j-1}\) have \(p\)-adic valuation at least \(j\). In contrast, for every even base \(b \ge 2\) when \(2 \mid m\), \(\binom{b}{2} = b(b-1)/2\) satisfies \(v_2(\binom{b}{2}) = v_2(b) - 1 < v_2(b)\), so \(s = 1\) linear child-index terms survive one level longer modulo \(2^k\). At \(b = 2\) versus odd primes \(p \in \{3, 5\}\), this doubles or enlarges the observability module: \(\mathcal{O}_{p,p}\) needs only \(4\) generators (\(P, T_0, YP, YT_0\)), whereas \(\mathcal{O}_{2,2}\) requires \(6\) generators (adding \(XP\) and \(XYP\)); \(\mathcal{O}_{3,9}\) has \(10\) generators, whereas \(\mathcal{O}_{2,4}\) has \(11\) and \(\mathcal{O}_{2,8}\) reaches total order \(4\) via \(X^2 Y^2 P\).
2. **Measure-\(1\) bubble coverage, OEIS A328078 growth rate, and \((2, 2)\) vs. \((2, 4)\) spectral invariance:** For both \((2, 2)\) and \((2, 4)\), \(\{0\}\) is the unique closed SCC, giving Lebesgue bubble measure \(1\). For the baseline Conant gasket \((2, 2)\), the transient spectral radius \(\rho \approx 3.8493769207\) (\(\dim_H \approx 1.9446249429\)) equals the square of the dominant root of the empirical OEIS A328078 half-generation generating-function denominator \(1 - x - 2x^2 + 2x^3 - 4x^4 + 4x^6 - 4x^7\). Because \(\pi: V_{2,4} \twoheadrightarrow V_{2,2}\) is a right-resolving graph factor map with identical edge labels \((e, f)\), the fiber over any nonzero mod-\(2\) SCC automatically has relative spectral radius \(1\); the nontrivial content of the verified equality \(\rho(A_{\mathrm{trans}}(2,4)) = \rho(A_{\mathrm{trans}}(2,2))\) is that \(\ker(\pi) \setminus \{0\}\) (the fiber over the mod-\(2\) bubble state, which contains a \(34\)-state SCC attaining \(3.84937692\dots\)) does not exceed \(\rho(A_{\mathrm{trans}}(2,2))\). Whether such spectral invariance holds for odd primes—for instance between \((3, 9)\) and \((3, 3)\)—remains an immediate finite-state test on the \(25{,}909\)-state graph of \((3, 9)\).
3. **The \((2, 8)\) phase transition versus odd-prime kernel triviality:** At \((2, 8)\), the reachable graph acquires a second closed SCC of size \(151\) lying entirely inside the \(2\)-torsion kernel \(K = \ker(V_{2,8} \to V_{2,4}) = V_{2,8}[2]\), dropping the bubble share from \(1\) to \(17/40\). By contrast, exhaustive analysis of \(\ker(V_{3,27} \to V_{3,9})\) (\(531{,}441\) states) finds \(0\) nonzero \(M_{e,f}\)-invariant \(\mathbb{F}_3\)-linear functionals and only the single closed SCC \(\{0\}\), proving \(\mu(3,27) = 1\). Moreover, direct linear-algebra checks find \(0\) nonzero \(M_{e,f}\)-invariant linear functionals on \(\ker(V_{3,81} \to V_{3,27})\) (\(\dim_{\mathbb{F}_3} = 14\)), \(\ker(V_{5,25} \to V_{5,5})\) (\(\dim_{\mathbb{F}_5} = 8\)), and \(\ker(V_{5,125} \to V_{5,25})\) (\(\dim_{\mathbb{F}_5} = 11\)).
4. **Persistence of \(2\)-adic kernel invariants at \((2, 16)\) and \((2, 32)\):** Exhaustive SCC decomposition over all \(2^{17} = 131{,}072\) states of \(\ker(V_{2,16} \to V_{2,8})\) confirms that it behaves identically to \(\ker(V_{2,8} \to V_{2,4})\): it admits a unique nonzero \(M_{e,f}\)-invariant \(\mathbb{F}_2\)-linear functional, splits into exactly two closed SCCs (sizes \(1\) and \(151\)), and contains zero transient states with strictly intermediate absorption probabilities. Linear-algebra checks confirm that a \(1\)-dimensional \(M_{e,f}\)-invariant subspace persists inside \(\ker(V_{2,32} \to V_{2,16})\) as well.

#### Exact Cocycle Proof of \(17/40\) at \((b, m) = (2, 8)\)
Direct Smith normal form computation gives \(\mathcal{O}_{2,8} \cong (\mathbb{Z}/8\mathbb{Z})^6 \oplus (\mathbb{Z}/4\mathbb{Z})^5 \oplus (\mathbb{Z}/2\mathbb{Z})\), whose unique order-\(2\) cyclic summand is generated by
\[
\Phi = 4\,(X + 1) Y^2 T_0 \pmod 8.
\]
Reducing evaluations modulo \(4\) induces a surjection \(\pi: V_{2,8} \twoheadrightarrow V_{2,4}\). Its kernel \(K = \ker(\pi)\) consists of all states \(s \in V_{2,8}\) satisfying \(\langle s, g \rangle \in \{0, 4\} \pmod 8\) for all \(g \in \mathcal{O}_{2,8}\), so \(K = V_{2,8}[2]\) has cardinality \(2^{12} = 4{,}096\). Exhaustive computation across all \(4{,}096\) states of \(K\) establishes two facts:
- \(K\) contains **exactly two** closed SCCs: the bubble state \(\{0\}\) (size \(1\)) and the non-bubble trap (size \(151\)).
- On \(K\), \(\Phi\) is the **unique** nonzero linear functional invariant under all four child maps \(M_{e,f}\) (\(e, f \in \{0, 1\}\)), evaluating to \(0\) on \(\{0\}\) and to \(4\) on all \(151\) trap states.

Consequently, every state entering \(K\) with \(\Phi = 4\) has bubble probability \(0\), while every state entering \(K\) with \(\Phi = 0\) hits \(\{0\}\) with probability \(1\). This also closes the proof of the empirical rule noted in `co-scientist-brief.md` ("cell fates are decided by the parity of \(X^2 Y^2 P\) once all other prefix sums of order at most \(2\) are even"): the condition that all order-\(\le 2\) prefix sums other than \(X^2 Y^2 P\) vanish modulo \(2\) defines a \(64\)-state subspace of \(V_{2,4}\) (\(42\) reachable, only \(1\) of which lies in \(K\)). Direct verification shows that this \(64\)-state mod-\(2\) subset is closed under all four \(M_{e,f}\) and annihilates all four cocycle increments below; thus \(\Phi\) simplifies to \(4 X^2 Y^2 P \pmod 8\) on this entire invariant subspace and stays conserved until absorption into \(K\).

To compute the exact bubble share on \(V_{2,8}\) without solving a \(739{,}032\)-state system, compute the pullbacks of the representative \(\Phi = 4(X+1)Y^2 T_0 \pmod 8\) on all of \(V_{2,8}\) (fixing this representative matters outside \(K\), where elements differing by \(2\mathcal{O}_{2,8}\) can have different cocycle increments):
\[
\begin{aligned}
M_{0,0}^T(\Phi) - \Phi &\equiv 4\,(Y T_0 + Y^2 R) \pmod 8, \\
M_{0,1}^T(\Phi) - \Phi &\equiv 4\,(X Y T_0 + Y R + Y^2 R) \pmod 8, \\
M_{1,0}^T(\Phi) - \Phi &\equiv 0 \pmod 8, \\
M_{1,1}^T(\Phi) - \Phi &\equiv 4\,(X + 1) Y T_0 \pmod 8.
\end{aligned}
\]
Direct membership testing shows that each right-hand side is \(2\) times an order-\(2\) functional already belonging to \(\mathcal{O}_{2,4}\) (for instance, \(2 Y^2 R \in \mathcal{O}_{2,4}\) even though \(Y^2 R \notin \mathcal{O}_{2,2}\)). Multiplying an element of \(\mathcal{O}_{2,4}\) by \(2\) depends only on its value modulo \(4\), so each increment \(\delta_{e,f}(s) \in \mathbb{F}_2\) depends solely on the mod-\(4\) projection \(s \in V_{2,4}\). Because \(V_{2,4}\) reaches \(0\) with probability \(1\) at an almost-surely finite stopping time \(\tau\), the mod-\(8\) bubble share equals the probability that \(\sum_{t=0}^{\tau-1} \delta_{e_t, f_t}(s_t) \equiv 0 \pmod 2\). Writing \(z(s) = \mathbb{E}_s[(-1)^{\sum_{t=0}^{\tau-1} \delta_{e_t, f_t}(s_t)}]\), we have \(z(0) = 1\) and \(z(s) = \frac{1}{4}\sum_{e,f} (-1)^{\delta_{e,f}(s)} z(M_{e,f}(s))\) on the \(3{,}444\) reachable states of \(V_{2,4}\). Solving this \(3{,}444\)-state sparse linear system exactly over \(\mathbb{Q}\) gives \(z(v_0) = -3/20\) (with \(z(s)\) taking only \(13\) distinct rational values, all with denominators dividing \(20\)), proving rigorously that the \((2, 8)\) bubble share is
\[
\mu(2, 8) = \frac{1 + z(v_0)}{2} = \frac{1 - 3/20}{2} = \frac{17}{40}.
\]
(Note that exact forward partition refinement of the signed chain on \(V_{2,4}\) reduces \(3{,}444\) states only to \(1{,}694\) classes, so the small denominator \(40\) reflects special algebraic cancellations in the rational solution rather than a tiny lumped Markov quotient.)

---

### 3. Cross-Disciplinary Correspondences and Ring Generalizations

#### 3.1 Bivariate Matrix Mahler Systems and 2D \(b\)-Automaticity
Extending the baseline recurrence to the infinite quadrant \(\mathbb{N}^2\) via the formal generating vector \(F_n(x, y) = \sum_{p, q \ge 0} (P_n(p, q), R_n(p, q))^T x^p y^q \in \mathbb{Z}[[x, y]]^2\) starting from \(F_0(x, y) = (1, 1)^T\), the horizontal and vertical prefix-sum identities translate directly into an exact \(2 \times 2\) matrix Mahler functional equation in \(\mathbb{Z}[[x, y]]^2\) (analytic around \((0, 0)\)):
\[
F_{n+1}(x, y) = A(x, y) F_n(x^b, y^b), \qquad A(x, y) = [b]_x [b]_y \begin{pmatrix} 1 & \frac{y[b-1]_y}{(1-y)[b]_y} \\ 0 & 1 \end{pmatrix} \begin{pmatrix} 1 & 0 \\ \frac{x[b-1]_x}{(1-x)[b]_x} & 1 \end{pmatrix},
\]
where \([k]_x = (1 - x^k)/(1 - x)\). Because \(A(x, y) \equiv I_2 \pmod{(x, y)}\), an immediate induction shows \(F_{n+1}(x, y) \equiv F_n(x, y) \pmod{(x^{b^n}, y^{b^n})}\); hence \(F_n\) converges in the \((x, y)\)-adic topology to a unique formal series \(F_\infty(x, y) \in \mathbb{Z}[[x, y]]^2\) satisfying \(F_\infty(x, y) = A(x, y) F_\infty(x^b, y^b)\), whose truncation modulo \((x^{b^n}, y^{b^n})\) reproduces the level-\(n\) \(b^n \times b^n\) unit-square grid exactly.

This Mahler representation gives an exact bridge to **multidimensional \(b\)-automatic sequences** (Salon 1987). Because \(M_{0,0}(v_0) = v_0\), the \(2\)-dimensional \(b\)-uniform substitution \(\sigma(v)_{e,f} = M_{e,f}(v)\) (\(0 \le e, f < b\)) fixes the \((0, 0)\) corner and defines a unique infinite array \(v_\infty \in V_{b,m}^{\mathbb{N}^2}\) whose projection \((P_{0,0}(v_\infty), R_{0,0}(v_\infty))\) equals \(F_\infty(x, y) \bmod m\). Whenever \(\mathrm{rad}(m) \mid b\), finiteness of \(V_{b,m}\) implies that \(F_\infty(x, y) \bmod m\) is a **2D \(b\)-automatic double sequence**, and prime-power automaticity modulo \(p^k\) follows directly from \(p\)-adic jet truncation (providing a substitution mechanism complementary to Cartier-operator proofs of \(p\)-automaticity modulo \(p^k\) for algebraic series and rational diagonals in Denef–Lipshitz 1987 [cite: 159, 175, 503] and Rowland–Yassawi 2015 [cite: 159, 277, 504], 2024–2026). Conversely, when \(L \nmid b(b-1)\), \(\mathcal{O}_{b,L}\) is infinite-dimensional, placing \(F_\infty(x, y) \bmod L\) outside finite-state \(b\)-automaticity and explaining why Christol–Salon-type algebraicity theorems [cite: 170] do not resolve the coprime no-bubble theorem. On the dynamical side, the finite-state substitution \(\sigma\) on \(V_{b,m}\) shares the same algebraic mechanism—invertible finite matrix actions versus nilpotent contractions—used in matrix-substitution rescalings of fractal linear cellular automata over finite rings and abelian groups (von Haeseler–Peitgen–Skordev 1993 [cite: 433, 434, 435]; Gütschow–Nesme–Werner 2010 [cite: 189, 434, 505]), while exhibiting a richer three-way split when the infinite-observability regime \(L \nmid b(b-1)\) is included.

#### 3.2 Arbitrary Commutative Rings and \(\mathbb{Z}_p\) Profinite Dynamics
Because the child matrices \(M_{e,f}\) have integer entries, the jet space \(\mathcal{J}_R = R^{\mathbb{N}^2 \times \{P, R\}}\) and observability submodule \(\mathcal{O}_{b,R} \subseteq \mathcal{F}_{b,R}\) are well-defined over any commutative ring \(R\), including \(\mathbb{Z}\) and the \(p\)-adic integers \(\mathbb{Z}_p\). Over general rings that are not self-injective, however, the state space must be defined directly as the quotient \(V_{b,R} := \mathcal{J}_R / \mathcal{O}_{b,R}^\perp\): the natural injection \(\mathcal{J}_R / \mathcal{O}_{b,R}^\perp \hookrightarrow \mathrm{Hom}_R(\mathcal{O}_{b,R}, R)\) has cokernel \(\mathrm{Ext}^1_R(\mathcal{F}_{b,R}/\mathcal{O}_{b,R}, R)\), which is nonzero at \(b = 2\) over \(\mathbb{Z}\) and \(\mathbb{Z}_2\) due to \(2\)-torsion in \(\mathcal{F}_{b,R}/\mathcal{O}_{b,R}\) (already visible in the order-\(2\) summands of \(\mathcal{O}_{2,4}\)).

For \(R = \mathbb{Z}_p\) at base \(b = p\), the inverse limit \(\varprojlim_k V_{p, p^k}\) defines a profinite dynamical system with a sharp distinction between finite-level vanishing and profinite convergence:
- Because \(\mathbb{Z} \hookrightarrow \mathbb{Z}_p\) and the framed unit square has integer edge weights, hitting \(0 \in \varprojlim_k V_{p, p^k}\) at any finite level would produce an integer bubble and hence a bubble modulo every prime \(L \nmid p\), contradicting the coprime no-bubble theorem. Thus exact \(\mathbb{Z}_p\)-bubbles have measure \(0\).
- By contrast, the set of points whose states converge to \(0\) in the profinite topology of \(\varprojlim_k V_{p, p^k}\) has exact measure \(\lim_{k \to \infty} \mu(p, p^k)\).

---

### 4. Untested Hypotheses, Limitations, and Falsification Tests

#### Untested Conjectures
- **Hypothesis 1 (Uniform \(2\)-adic kernel splitting at \(b = 2\)):** Finiteness of \(V_{2, 2^k}\) guarantees that every \(\mu(2, 2^k)\) is rational and non-increasing in \(k\). Extending the verified structures at \((2, 8)\), \((2, 16)\), and \((2, 32)\), we hypothesize that for every \(k \ge 3\), \(\ker(V_{2, 2^{k+1}} \to V_{2, 2^k})\) contains no transient states with strictly intermediate absorption probabilities \(p \in (0, 1)\), so each prime-power lift splits the surviving bubble basin solely via \(M_{e,f}\)-invariant \(\mathbb{F}_2\)-linear functionals (consistent with \(\mu(2, 16)/\mu(2, 8) \approx 0.2138787 / 0.425 \approx 0.5032\) reflecting a single binary splitting functional).
- **Hypothesis 2 (Even-base trap specificity vs. delayed nonlinear odd-prime traps):** Given that \((3, 3)\), \((3, 9)\), \((3, 27)\), and \((5, 5)\) all have bubble share \(1\) and that \(\ker(V_{3,81} \to V_{3,27})\), \(\ker(V_{5,25} \to V_{5,5})\), and \(\ker(V_{5,125} \to V_{5,25})\) admit no nonzero \(M_{e,f}\)-invariant linear functionals, two mutually exclusive possibilities remain for odd primes:
  - *Hypothesis 2A (Even-base trap specificity):* Non-bubble closed SCCs in prime-power regimes require the extra \(s = 1\) jet survival induced by the even-base valuation drop \(v_2(\binom{b}{2}) < v_2(b)\), so \(\mu(p, p^k) = 1\) (and \(\lim_{k \to \infty} \mu(p, p^k) = 1\) in \(\mathbb{Z}_p\)) for every odd prime \(p\) and every \(k \ge 1\).
  - *Hypothesis 2B (Delayed nonlinear trap onset):* If any odd-prime trap exists at \(b = 3\), it must first appear at \(k \ge 4\) (\(m \ge 81\)) and—because \(\ker(V_{3,81} \to V_{3,27})\) has no invariant \(\mathbb{F}_3\)-linear functionals—any closed SCC at \((3, 81)\) cannot be separated from \(\{0\}\) by a \(\Phi\)-like linear functional and must instead arise from a nonlinear graph obstruction inside the \(3^{14}\)-state kernel (or at \(k \ge 5\)).

#### Provenance, Scalability Limits, and Falsification Tests
Locality of \(M_{e,f}\), finiteness of \(\mathcal{O}_{b,m}\) when \(\mathrm{rad}(m) \mid b\), rationality of prime-power bubble shares, the Mauldin–Williams [cite: 428, 429, 430] GD-IFS dimension formula, the invariance of \(\Phi\) on \(K = V_{2,8}[2]\), the exact \(17/40\) cocycle reduction and \(\mathbb{Q}\)-solve, and the Mahler fixed-point equation are proved; the state counts, SCC structures, spectral radii, \(\mu(3,27) = 1\), and \((2,16)\)/\((2,32)\)/\((3,81)\)/\((5,25)\)/\((5,125)\) kernel decompositions are verified by exhaustive finite-state computation. The primary practical obstacle is exponential ambient growth: \(|V_{2, 2^k}| = 2^{17}, 2^{29}, 2^{46}, 2^{65}, 2^{84}\) for \(k = 2, \dots, 6\), with reachable states jumping from \(3{,}444\) at \((2, 4)\) to \(739{,}032\) at \((2, 8)\) and exceeding \(10^5\) by depth \(9\) at \((2, 16)\). Even with cocycle reduction, an exact rational solve for \(\mu(2, 16)\) operates on \(739{,}032\) states, and no finite-level convergence bound currently determines whether \(\lim_{k \to \infty} \mu(2, 2^k)\) vanishes or remains positive.

Four finite, executable computations directly test these hypotheses:
1. **Exact or high-precision cocycle evaluation of \(\mu(2, 16)\):** Using the verified unique invariant \(\mathbb{F}_2\)-functional on \(\ker(V_{2,16} \to V_{2,8})\), extract its pullback cocycle over the \(739{,}032\)-state \(V_{2,8}\) graph and solve for the signed expectation on \(V_{2,8}\) to test whether \(\mu(2, 16)\) reproduces \(\approx 0.2138787\); simultaneously run Tarjan SCC analysis on \(\ker(V_{2,32} \to V_{2,16})\) (if tractable via sparse decomposition) to test Hypothesis 1 for intermediate-probability states.
2. **Finite \(k = 4\) test at \((3, 81)\):** Perform backward reachability from \(\{0\}\) across \(\ker(V_{3,81} \to V_{3,27})\) (\(3^{14} \approx 4.78 \times 10^6\) states) to determine whether every state reaches \(\{0\}\) (proving \(\mu(3, 81) = 1\)) or a nonlinear trap emerges (confirming Hypothesis 2B and falsifying Hypothesis 2A).
3. **Even-base generalization tests at \(b = 4, 6\):** Compute \(\mathcal{O}_{b, 2^k}\) and kernel SCCs on \(\ker(V_{b, 2^{k+1}} \to V_{b, 2^k})\) for \(b = 4, 6\) at \(k = 1, 2, 3\) to test whether non-bubble traps and invariant \(\mathbb{F}_2\)-functionals follow the general even-base valuation drop \(v_2(\binom{b}{2}) < v_2(b)\) or are specific to \(b = 2\).
4. **Uniform algebraic reachability bound for Hypothesis 2A:** To prove \(\mu(p, p^k) = 1\) for all \(k \ge 1\) without enumerating exponentially growing kernels, test whether every vector in \(V_{p, p^{k+1}}[p]\) admits a uniform bounded-length path to \(0\) under \(\{M_{e,f}\}\) for odd primes \(p\).

## Evidence and Assessment

## Key Strengths

1. **Rigorous, Exact Localization of the Non-Local $(b, m)$ Operator onto the Jet Space**
   - The proposal's central algebraic construction—expanding the baseline recurrence $(R', P')$ in the binomial basis $\binom{e}{s_x}\binom{f}{s_y}$ and applying the extended 1D polynomial-lift lemma (with leading $s = 1$ coefficient $\binom{b}{2} b^{j-1}$) along both commuting axes—converts the non-local prefix-sum dynamics into $b^2$ coordinate- and level-independent $\mathbb{Z}$-linear child maps $M_{e_0, f_0}$ on the jet space $\mathcal{J}$. Independent symbolic and grid-level verification confirms that this representation is exact across all cells, including the top and left boundaries ($p = 0, q = 0$), and reproduces the baseline geometric ray-crossing construction identically.
   - Defining the observability submodule $\mathcal{O}_{b,m} \subseteq \mathcal{F}_{b,m}$ and dual state space $V_{b,m} = \mathrm{Hom}_{\mathbb{Z}/m\mathbb{Z}}(\mathcal{O}_{b,m}, \mathbb{Z}/m\mathbb{Z}) \cong \mathcal{J}/\mathcal{O}_{b,m}^\perp$ leverages the self-injectivity of $\mathbb{Z}/m\mathbb{Z}$ validly even when $\mathcal{O}_{b,m}$ is infinitely generated. It unifies all three divisibility regimes ($L \mid b-1$ yielding a $2$-dimensional invertible system, $L \nmid b(b-1)$ yielding infinite-dimensional $\mathcal{O}_{b,L}$ recovering the baseline no-bubble induction, and $\mathrm{rad}(m) \mid b$ yielding finite truncation) within a single operator-theoretic framework.

2. **Finite Truncation, Rationality of Prime-Power Bubble Shares, and Verified GD-IFS Hausdorff Dimensions**
   - Because all order-increasing pullbacks along either axis occur exclusively through $s = 0$ super-diagonal terms carrying $B b^j$, the condition $\mathrm{rad}(m) \mid b$ forces $a, c \le K = \max_r k_r$ and finiteness of $\mathcal{O}_{b,m}$ and $V_{b,m}$. This rigorously establishes that every bubble share $\mu(b, m)$ with $\mathrm{rad}(m) \mid b$ is an exact rational number.
   - When $\{0\}$ is the unique reachable closed SCC, the transient subgraph has no sinks (since $P_{0,0}$ and $T_0$ lie in $\sum_{e,f} M_{e,f}^T(\mathcal{O}_{b,m})$) and satisfies the graph-directed open set condition on $(0, 1)^2$, making the Mauldin–Williams (1988) formula $\dim_H = \log_b(\rho(A_{\mathrm{trans}}))$ applicable whenever $\log_b(\rho) > 1$.
   - Independent first-principles computation verifies the reported finite-state invariants across all tabulated regimes: $(2, 2)$ ($35$ reachable states, $\rho \approx 3.8493769207$, $\dim_H \approx 1.9446249429$, matching the reciprocal-root square of the OEIS A328078 denominator to $12$ significant digits), $(2, 4)$ ($3{,}444$ reachable states, spectral invariance $\rho(A_{\mathrm{trans}}(2,4)) = \rho(A_{\mathrm{trans}}(2,2))$), $(2, 8)$ ($739{,}032$ reachable states, closed SCCs of sizes $1$ and $151$), $(3, 3)$ ($65$ reachable states, $\rho \approx 8.3400374506$, $\dim_H \approx 1.9306790291$), $(3, 9)$ ($25{,}909$ reachable states, $\mu = 1$), $(3, 27)$ (exhaustive $3^{12}$-state kernel verification proving $\mu(3, 27) = 1$), and $(5, 5)$ ($625$ reachable states, $\rho \approx 24.3695016304$, $\dim_H \approx 1.9841289885$).

3. **Novel, Verified Cocycle Proof of $\mu(2, 8) = 17/40$**
   - Identifying the unique order-$2$ summand generator $\Phi = 4(X+1)Y^2 T_0 \pmod 8 \in \mathcal{O}_{2,8}$ and proving its invariance on the $4{,}096$-state $2$-torsion kernel $K = V_{2,8}[2]$—where it cleanly separates the absorbing bubble $\{0\}$ ($\Phi = 0$) from the unique $151$-state non-bubble trap ($\Phi = 4$)—provides a genuinely original structural explanation of the $(2, 8)$ phase transition.
   - Independent computation confirms all four pullback cocycle increments $M_{e,f}^T(\Phi) - \Phi \pmod 8$, their factorization through $\mathcal{O}_{2,4}$ (and hence $V_{2,4}$), the nonsingularity of the resulting $3{,}444$-state signed linear system over $\mathbb{Q}$, and its exact rational solution $z(v_0) = -3/20$ (with $13$ distinct rational values, all denominators dividing $20$), rigorously establishing $\mu(2, 8) = (1 + z(v_0))/2 = 17/40$. *(Note: the parenthetical remark that exact forward partition refinement lumps $V_{2,4}$ to $1{,}694$ classes was not independently verified.)*

4. **Sound Bivariate Mahler Equation and $\mathbb{Z}_p$ Profinite Formulation**
   - The $2 \times 2$ factored matrix Mahler functional equation $F_{n+1}(x, y) = A(x, y) F_n(x^b, y^b)$ is independently verified against direct level-$n$ grid computation for $b \in \{2, 3, 4\}$, with $(x, y)$-adic convergence reproducing the $b^n \times b^n$ framed square exactly modulo $(x^{b^n}, y^{b^n})$.
   - The extension to arbitrary commutative rings $R$ correctly identifies the homological obstruction $\mathrm{Ext}^1_R(\mathcal{F}_{b,R}/\mathcal{O}_{b,R}, R) \neq 0$ over non-self-injective rings such as $\mathbb{Z}$ and $\mathbb{Z}_2$ (independently confirmed via $2$-torsion lifted from $2 Y^2 P \pmod 4 \in \mathcal{O}_{2,4}$), and the $\mathbb{Z}_p$ inverse limit $\varprojlim_k V_{p, p^k}$ rigorously separates measure-$0$ exact $\mathbb{Z}_p$-bubbles from profinite convergence of measure $\lim_{k \to \infty} \mu(p, p^k)$.

---

## Prioritized Issues

### [CRITICAL]
No critical flaws found.

### [MAJOR]

1. **$(2, 16)$ Cocycle Reduction in Test 1 Fails to Produce a $\pm 1$ Signed Linear System and Omits the $V_{2,8}$ Trap Boundary Condition (Section 4)**
   - Test 1 instructs extracting the pullback cocycle of the unique invariant $\mathbb{F}_2$-functional on $K_{16} = \ker(V_{2,16} \to V_{2,8})$ over $V_{2,8}$ and solving for a real "signed expectation" on $V_{2,8}$ to recover $\mu(2, 16) \approx 0.2138787$. Independent Howell-basis computation shows this procedure is mathematically invalid for $k \ge 3$:
     - The unique invariant $\mathbb{F}_2$-functional on $K_{16}$ lifts to $\Psi = 4 X Y^2 T_0 \pmod{16}$, which has **order $4$** in $\mathcal{O}_{2,16}$ (unlike $\Phi$ at $(2, 8)$, which has order $2$ in $\mathcal{O}_{2,8}$), and direct membership testing confirms $2\Psi \notin 4\mathcal{O}_{2,16}$, so **no** lift in $\mathcal{O}_{2,16}$ has order $2$. Consequently, the pullback increments $M_{e,f}^T(\Psi) - \Psi \pmod{16}$ take values in $4\mathbb{Z}/16\mathbb{Z} \cong \mathbb{Z}/4\mathbb{Z}$ rather than $\mathbb{F}_2$. A real $\pm 1$ signed expectation cannot distinguish $\Psi = 0$ from $\Psi = 8 \pmod{16}$ on $K_{16}$, since $(-1)^{\Delta/4} = +1$ for both values. (At $(2, 32)$, the minimal lift and pullback cocycle similarly jump to order $8$.)
     - Unlike $V_{2,4}$ (where $\{0\}$ is the unique closed SCC), the $739{,}032$-state reachable graph of $V_{2,8}$ contains the $151$-state non-bubble trap absorbing $23/40$ of the measure. Test 1 omits the required absorbing boundary condition ($0$ on the trap) and assumes the $(1 + z(v_0))/2$ signed-expectation formula carries over directly.

2. **$R_{0,0} \notin \mathcal{O}_{b,m}$ Breaks the Substitution Projection to $F_\infty(x, y) \bmod m$ and the Proof of 2D $b$-Automaticity for $R_\infty \bmod m$ (Section 3.1)**
   - Section 3.1 asserts that the fixed point $v_\infty \in V_{b,m}^{\mathbb{N}^2}$ of $\sigma(v)_{e,f} = M_{e,f}(v)$ projects via $(P_{0,0}(v_\infty), R_{0,0}(v_\infty))$ to $F_\infty(x, y) \bmod m$, deducing 2D $b$-automaticity of $F_\infty(x, y) \bmod m$ whenever $\mathrm{rad}(m) \mid b$.
   - Independent computation of $\mathcal{O}_{p,p}$ for $(3, 3)$ and $(5, 5)$ shows $\mathcal{O}_{p,p} = \mathrm{span}_{\mathbb{F}_p}(P_{0,0}, P_{0,1}, T_0, Y T_0)$ does **not** contain $R_{0,0}$ (since $T_0 = R_{0,0} + (p-1) P_{1,0}$ and $P_{1,0} \notin \mathcal{O}_{p,p}$). Hence $R_{0,0}$ is not a well-defined functional on $V_{p,p}$: at $(3, 3)$ level $1$, cells $(0, 0)$ and $(1, 0)$ share the exact same $V_{3,3}$-state $(1, 0, 1, 0)$ while having $R(0, 0) = 1 \not\equiv 2 = R(1, 0) \pmod 3$ ($22$ such conflicts occur at level $2$). Thus finiteness of $V_{b,m}$ establishes 2D $b$-automaticity for $P_\infty \bmod m$ (and $T_0(v_\infty)$), not for the full vector $F_\infty(x, y) \bmod m$.

3. **Unjustified Deduction of Non-$b$-Automaticity from $\dim \mathcal{O}_{b,L} = \infty$ and Misstatement of Christol–Salon Applicability (Section 3.1)**
   - Claiming that infinite-dimensionality of $\mathcal{O}_{b,L}$ when $L \nmid b(b-1)$ "plac[es] $F_\infty(x, y) \bmod L$ outside finite-state $b$-automaticity" is a logical gap: $\dim_{\mathbb{F}_L} \mathcal{O}_{b,L} = \infty$ proves only that the operator over *all* initial jets in $\mathcal{J}$ does not factor through a finite-state automaton, not that the specific orbit of $v_0$ or the 2D $b$-kernel of $F_\infty(x, y) \bmod L$ is infinite.
   - Attributing the inapplicability of Christol–Salon algebraicity theorems in the coprime regime $L \nmid b$ to $\dim \mathcal{O}_{b,L} = \infty$ misstates the hypotheses of Christol (1979) and Salon (1987). Salon's theorem characterizes $q$-automatic sequences over $\mathbb{F}_q$ when the base $q$ is a power of the field characteristic; in the coprime regime $L \nmid b$, Christol–Salon algebraicity does not apply at all—even in the $L \mid (b-1)$ sub-regime where $\dim \mathcal{O}_{b,L} = 2$ and $F_\infty(x, y) \bmod L$ *is* 2D $b$-automatic.

4. **False CRT Criterion for Producing a Mod-$m$ Bubble Under Relaxed Boundaries (Section 1)**
   - Section 1 states that *"Producing a bubble modulo $m$ via relaxed boundaries requires the initial jet to vanish on $\mathcal{O}_{b, L^{v_L(m)}}$ for every prime $L \mid m$."* This conflates the condition for the **level-0 cell itself** to be a mod-$m$ bubble with the condition for the starting picture to **produce** a mod-$m$ bubble at a later level $n \ge 0$.
   - The proposal's own example $(b, m) = (3, 6)$ with initial cell $(h, v) = (2, 2)$ is an explicit counterexample: its initial jet does not vanish on $\mathcal{O}_{3,3}$ ($P = T_0 = 2 \not\equiv 0 \pmod 3$), yet direct grid simulation confirms it produces $7$ mod-$6$ bubble cells at level $2$ (e.g., cell $(1, 5)$) and $114$ at level $3$, covering Lebesgue measure $1$.

5. **Overgeneralization of the "Even-Base Valuation Anomaly" to All Even $b \ge 2$ (Section 2)**
   - Section 2 (item 1) claims that for *every* even base $b \ge 2$ when $2 \mid m$, $v_2(\binom{b}{2}) = v_2(b) - 1 < v_2(b)$ causes $s = 1$ linear child-index terms to survive one level longer modulo $2^k$, enlarging observability modules and motivating Hypothesis 2A for all even bases.
   - However, the $s = 1$ leading lift coefficient $\binom{b}{2} b^{j-1}$ has $2$-adic valuation $j v_2(b) - 1$, not $j - 1$. Direct computation at $(b, m) = (4, 2)$ (where $v_2(b) = 2$ and $v_2(\binom{4}{2}) = 1 \ge v_2(2)$) yields $\dim_{\mathbb{F}_2}(\mathcal{O}_{4,2}) = 4$—matching odd primes $(3, 3)$ and $(5, 5)$—and $|V_{4, 2^k}| = 2^4, 2^{10}, 2^{18}$ with $0$ invariant $\mathbb{F}_2$-functionals on their kernels for $k = 1, 2, 3$. By contrast, $b = 6$ ($v_2(b) = 1$, $b \equiv 2 \pmod 4$) matches $b = 2$ with $|V_{6, 2^k}| = 2^6, 2^{17}, 2^{29}$ and a unique order-$2$ invariant functional at $m = 8$. Extra $s = 1$ survival modulo $2^k$ therefore depends on $v_2(b)$ relative to $k$, rather than holding uniformly across all even bases and all even moduli.

6. **Internal Provenance Contradiction Overstating Exhaustive Finite-State Verification (Section 4)**
   - Section 4 asserts that the *"$(2,16)/(2,32)/(3,81)/(5,25)/(5,125)$ kernel decompositions are verified by exhaustive finite-state computation,"* and Hypothesis 1 claims to extend *"the verified structures at $(2, 8)$, $(2, 16)$, and $(2, 32)$."*
   - This directly contradicts Section 2 (items 3–4) and Section 4 (Tests 1–2): for $(2, 32)$, $(3, 81)$, $(5, 25)$, and $(5, 125)$, the proposal performed only small-dimensional $\mathbb{F}_p$-linear-algebra checks for invariant functionals, while exhaustive SCC/reachability decompositions on $\ker(V_{2,32} \to V_{2,16})$ ($2^{19}$ states) and $\ker(V_{3,81} \to V_{3,27})$ ($3^{14}$ states) are explicitly deferred as unexecuted Tests 1 and 2 (and $\ker(V_{5,125} \to V_{5,25})$ has $5^{11} \approx 4.88 \times 10^7$ states).

7. **Severe Exponential Scalability Barrier Blocking Verification of General Conjectures and Exact $\mu(2, 2^k)$ Beyond $(2, 8)$ (Section 4)**
   - Independent computation confirms super-exponential growth of ambient spaces ($|V_{2, 2^k}| = 2^{17}, 2^{29}, 2^{46}, 2^{65}, 2^{84}$ for $k = 2, \dots, 6$), rapid explosion of reachable states ($35 \to 3{,}444 \to 739{,}032$ for $k = 1, 2, 3$), and exponential kernel growth ($\dim_{\mathbb{F}_2} \ker(V_{2, 2^k} \to V_{2, 2^{k-1}}) = 6, 11, 12, 17, 19, 19, 25, 27$ for $k = 1, \dots, 8$, reaching $2^{27} \approx 1.34 \times 10^8$ states and $5.37 \times 10^8$ edges at $k = 8$; and $|\ker(V_{5,125} \to V_{5,25})| = 5^{11} \approx 4.88 \times 10^7$ states with $1.22 \times 10^9$ edges).
   - Consequently, even with cocycle reduction (which lowers modulus by only one factor of $2$), exact rational recovery on the $739{,}032$-state $V_{2,8}$ system faces prohibitive sparse fill-in and coefficient swell, cocycle evaluation of $\mu(2, 32)$ requires enumerating reachable $V_{2,16}$ (infeasible), and the framework provides no convergence bound or algebraic collapse to test Hypothesis 1 for $k \ge 5$, Hypothesis 2A/2B for higher $(p, k)$, or whether $\lim_{k \to \infty} \mu(2, 2^k)$ is zero or positive.

8. **Test 4 (Uniform Bounded-Length Reachability to $0$ in $V_{p, p^{k+1}}[p]$) Is Under-Specified and Empirically Undermined at $p = 3$ (Section 4)**
   - Test 4 proposes proving Hypothesis 2A by checking whether every vector in $V_{p, p^{k+1}}[p]$ admits a uniform bounded-length path to $0$ under $\{M_{e,f}\}$, without specifying any candidate length bound, contraction invariant, or inductive mechanism across growing kernel dimensions ($4, 10, 12, 14, \dots$ for $p = 3$).
   - Exact backward BFS from $\{0\}$ on $V_{3, 3^k}[3]$ shows that the maximum shortest-path distance to $0$ strictly increases with $k$: $2$ at $(3, 3)$ ($81$ states), $3$ at $(3, 9)$ ($59{,}049$ states), and $4$ at $(3, 27)$ ($531{,}441$ states). This $k + 1$ growth directly challenges the premise of a $k$-independent uniform length bound.

### [MINOR]

1. **Inaccurate Boundary-Relaxation Sufficiency Claim for $L \nmid b(b-1)$ (Section 1)**
   - Section 1 states that *"setting $h(p, 0) \equiv 0 \pmod L$ to place an initial jet in $\ker(\mathcal{O}_{b,L})$ when $L \nmid b(b-1)$, guarantees a bubble modulo $L$."* Beyond the inconsistent notation $\ker(\mathcal{O}_{b,L})$ for $\mathcal{O}_{b,L}^\perp$, $h(p, 0) \equiv 0 \pmod L$ is necessary rather than sufficient: at $(b, L) = (2, 3)$, a single cell with $(h, v) = (0, 1)$ has $T_0 = 1 \not\equiv 0$, and even a $2 \times 2$ initial grid where cell $(1, 0)$ satisfies $h(1,0) = P(1,0) = T_0(1,0) = 0$ and all $Y^j P = Y^j T_0 = 0$ fails to be a mod-$3$ bubble at level $1$ due to horizontal prefix sums $X^i P \in \mathcal{O}_{2,3}$.

2. **Localized Precision and Domain-Conflation Errors in the Empirical Parity-Rule Proof (Section 2)**
   - In proving the `co-scientist-brief.md` empirical rule, Section 2 asserts that $\Phi = 4(X+1)Y^2 T_0 \pmod 8$ *"simplifies to $4 X^2 Y^2 P \pmod 8$ on this entire invariant subspace [$S_{64} \subset V_{2,4}$]."* Direct Howell membership testing shows $2 X Y^2 R \notin \mathcal{O}_{2,4}$, so membership in $S_{64}$ does not constrain $X Y^2 R \pmod 2$; on $S_{64}$ alone, $\Phi$ simplifies only to $4(X Y^2 R + X^2 Y^2 P) \pmod 8$ (the empirical rule still holds because the `co-scientist-brief.md` hypothesis explicitly assumes $X Y^2 R$ is even at the initial cell, and $M_{e,f}^T(X Y^2 R) \bmod 2 \in \{XYP, YR\}$ vanishes on $S_{64}$).
   - The parenthetical *"($42$ reachable, only $1$ of which lies in $K$)"* conflates domains: $S_{64} \subset V_{2,4}$, whereas $K = \ker(\pi: V_{2,8} \twoheadrightarrow V_{2,4}) \subset V_{2,8}$; the single state is $0 = \pi(K) \in V_{2,4}$.

3. **Primal/Dual Wording Error in the $(2, 32)$ Kernel Statement (Section 2, Item 4)**
   - Section 2 claims that *"a $1$-dimensional $M_{e,f}$-invariant subspace persists inside $\ker(V_{2,32} \to V_{2,16})$."* Independent $\mathbb{F}_2$ linear algebra confirms there is no $1$-dimensional $M_{e,f}$-invariant subspace inside $\ker(V_{2,32} \to V_{2,16})$; rather, there is a $1$-dimensional subspace of $M_{e,f}$-invariant $\mathbb{F}_2$-linear functionals in the dual $\ker(V_{2,32} \to V_{2,16})^*$ (equivalently, a codimension-$1$ invariant subspace).

4. **Reciprocal-Polynomial Inversion in the OEIS A328078 Root Statement (Section 2, Item 2)**
   - Section 2 states that $\rho \approx 3.8493769207$ equals *"the square of the dominant root of the empirical OEIS A328078 half-generation generating-function denominator $1 - x - 2x^2 + 2x^3 - 4x^4 + 4x^6 - 4x^7$."* The largest-modulus (dominant) roots of $Q(x)$ are $0.923673 \pm 0.660261i$ ($|r|^2 \approx 1.289$); $\rho$ is instead the square of the **reciprocal** of the smallest-modulus root $r_0 \approx 0.509688$ (equivalently, the square of the dominant root of $x^7 Q(1/x)$).

5. **Mischaracterization of $\mathrm{rad}(m) \mid b$ Maps as "Nilpotent Contractions" and Omitted Initial Condition in Mahler Uniqueness (Section 3.1)**
   - Describing the substitution $\sigma$ on $V_{b,m}$ in the LCA comparison as *"invertible finite matrix actions versus nilpotent contractions"* is inaccurate: $M_{0,0}(v_0) = v_0 \neq 0$ always has eigenvalue $1$, and independent computation confirms that **none** of the $M_{e,f}$ on $V_{2,2}$ or $V_{3,3}$ are nilpotent (for $(3, 3)$, $M_{1,1}$ is invertible of full rank $4/4$).
   - The uniqueness statement for $F_\infty(x, y) = A(x, y) F_\infty(x^b, y^b)$ in $\mathbb{Z}[[x, y]]^2$ omits the required initial condition $F_\infty(0, 0) = (1, 1)^T$; as a homogeneous linear equation, its solution space is a rank-$2$ free $\mathbb{Z}$-module.

6. **Omitted Reachability Qualifier and Terse No-Sink Justification in the GD-IFS Theorem Statement (Section 1)**
   - The Mauldin–Williams Hausdorff dimension statement refers to "the transient states" of $V_{b,m}$ without explicitly reiterating the restriction (introduced in the preceding bullet) to transient states *reachable from $v_0$*, which is required because $V_{b,m}$ contains many unreachable states (e.g., $29/64$ at $(2, 2)$ and $127{,}628/131{,}072$ at $(2, 4)$). Its parenthetical no-sink justification also omits the explicit step showing $P_{0,0}, T_0 \in \sum_{e,f} M_{e,f}^T(\mathcal{O}_{b,m})$.

7. **Logical Framing Defects in Hypothesis 1, Hypothesis 2A/2B, and Test 2 (Section 4)**
   - Hypothesis 1 claims that the absence of intermediate-probability transient states in $\ker(V_{2, 2^{k+1}} \to V_{2, 2^k})$ implies that each prime-power lift splits the bubble basin *"solely via $M_{e,f}$-invariant $\mathbb{F}_2$-linear functionals."* Absence of intermediate-probability states implies only a partition into $M_{e,f}$-invariant basins, not that those basins are linear subspaces rather than nonlinear $M_{e,f}$-invariant subsets.
   - Hypotheses 2A and 2B are presented as *"two mutually exclusive possibilities"* for odd primes, yet 2B is phrased conditionally (*"If any odd-prime trap exists at $b = 3$..."*), making it vacuously true whenever 2A holds; even read existentially, the pair is not exhaustive across odd primes (omitting $\mu(3, 3^k) = 1$ for all $k$ with a trap at some $p \ge 5$), and 2B asserts nonlinearity for traps at $k \ge 5$ without linear-functional checks beyond $k = 4$.
   - In Test 2, while every state of $\ker(V_{3,81} \to V_{3,27})$ reaching $\{0\}$ proves $\mu(3, 81) = 1$, finding a closed non-bubble SCC in the ambient kernel only falsifies $\mu(3, 81) = 1$ if that SCC is verified to be reachable from $v_0$.

8. **Incomplete Baseline Anchoring and Literature Grounding (Sections 2–4)**
   - The baseline benchmark $\mu(2, 16) \approx 0.2138787$ is deferred to unexecuted Test 1 rather than reproduced, and the transient spectral radius of $(3, 9)$ is left uncomputed ("—") despite its $25{,}909$-state reachable graph being readily tractable.
   - Literature grounding omits Douglas McIlroy's *Reasoning about the Conant Gasket* (Dartmouth CS TR2023-1003, 2023), the primary existing algebraic study of the $(2, 2)$ baseline, and gives informal author-year references without full bibliographic details (including the imprecise range "Rowland–Yassawi 2015, 2024–2026") and qualitative rather than formal comparisons to fractal linear cellular automata.

## How this idea was made

**Derived from:**

- Observability Submodules and Cocycle Reduction Explain the 17/40 Bubble Share (`prudent-delta-giraffe`): `cosci/run-1/abandoned/observability-submodules-and-cocycle-reduction-explain-the-1-5f8d1bfc.md`

This idea was abandoned.

## References
<!-- citation_style: ieee -->

[159] E. Rowland and R. Yassawi, [**Algebraic power series and their automatic complexity II: modulo prime powers**](https://arxiv.org/abs/2408.00750), *arxiv.org*, 2024.

[170] B. Adamczewski, A. Bostan, and X. Caruso, [**A sharper multivariate Christol's theorem with applications to diagonals and Hadamard products**](https://arxiv.org/abs/2306.02640), *arxiv.org*, 2023.

[175] E. Rowland and R. Yassawi, [**Automatic congruences for diagonals of rational functions**](https://arxiv.org/abs/1310.8635), *arxiv.org*, 2013. 10.5802/jtnb.901

[189] A. Gajardo, V. Nesme, and G. Theyssier, [**Pre-Expansivity in Cellular Automata**](https://arxiv.org/abs/1603.07215), *arxiv.org*, 2016. 10.1016/j.tcs.2019.10.034

[277] E. Rowland and R. Yassawi, [**Profinite automata**](https://arxiv.org/abs/1403.7659), *arxiv.org*, 2014. 10.1016/j.aam.2016.11.005

[428] J. Evans, [**The Entropy and Hausdorff Dimension of self-similar sets**](https://arxiv.org/abs/2012.00177), *arxiv.org*, 2020.

[429] V. Chousionis, D. Leykekhman, and M. Urbański, [**The dimension spectrum of graph directed Markov systems**](https://arxiv.org/abs/1802.01125), *arxiv.org*, 2018.

[430] S. Kaliszewski, A. Morgan, and J. Quigg, [**Ionescu's theorem for higher rank graphs**](https://arxiv.org/abs/1405.5922), *arxiv.org*, 2014.

[433] A. Kawaharada, [**Cellular automata that generate symmetrical patterns give singular functions**](https://arxiv.org/abs/2203.05236), *arxiv.org*, 2022. 10.1016/j.physd.2022.133428

[434] V. Nesme, [**Automaticity of spacetime diagrams generated by cellular automata on commutative monoids**](https://arxiv.org/abs/2207.13062), *arxiv.org*, 2022.

[435] A. Kawaharada, [**$D$-dimensional cellular automata provide Salem's singular function $L_{\alpha}$ with $\alpha=1/(2D+1)$ and $1/(2^D+1)$**](https://arxiv.org/abs/2207.13557), *arxiv.org*, 2022.

[503] [**Diagonals of rational functions and selected differential Galois groups - arXiv**](https://arxiv.org/html/1507.03227v2), *arxiv.org*.

[504] E. Rowland and R. Yassawi, [**$p$-adic asymptotic properties of constant-recursive sequences**](https://arxiv.org/abs/1602.00176), *arxiv.org*, 2016. 10.1016/j.indag.2016.11.019

[505] B. Hudcová and J. Krásenský, [**Simulation Limitations of Affine Cellular Automata**](https://arxiv.org/abs/2311.14477), *arxiv.org*, 2023. 10.1016/j.tcs.2024.114606

