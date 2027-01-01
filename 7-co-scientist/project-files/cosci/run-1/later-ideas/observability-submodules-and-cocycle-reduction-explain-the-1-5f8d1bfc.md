# Observability Submodules and Cocycle Reduction Explain the 17/40 Bubble Share

**Goal:** Abstract & Intersectional Structure of the Conant Gasket
**Status:** HIGH POTENTIAL
**Review score:** 4.0 / 5
**Tournament record:** 15 won, 0 lost, 3 drawn of 18
**Generated on:** December 31, 2026

---

> ### Agent Insights
>
> The proposed framework successfully reformulates the underlying dynamics through local linear substitutions and algebraic submodules, yielding rigorous finite truncations and exact rational calculations in specific parameter regimes. Furthermore, exhaustive computational analyses validate several structural invariants and reduction steps. Nevertheless, notable challenges remain, including substantial computational scaling barriers that restrict verification across larger parameter spaces, unproved conjectures regarding specific prime moduli that face counterexamples, and incomplete formal links to broader automata theories. These limitations suggest that while the algebraic approach offers valuable perspective, broader generalizations require careful structural refinement.

## Abstract

The proposed framework lifts the $(b, m)$ Conant gasket ray-crossing recurrence to a local linear substitution system on an iterated prefix-sum jet space $\mathcal{J}$ and extracts a dual observability submodule $\mathcal{O}_{b,m}$ with quotient state space $V_{b,m}$, where bubbles correspond uniquely to the zero state. This perspective unifies the coprime no-bubble regimes (via 2D invertible quotients when $L \mid b-1$ and infinite-dimensional observability when $L \nmid b(b-1)$) with the $\mathrm{rad}(m) \mid b$ regime, where vanishing super-diagonal terms $b^j \equiv 0 \pmod m$ truncate $\mathcal{O}_{b,m}$ to a finite space—immediately proving that every prime-power bubble share is an exact rational number and yielding the Hausdorff dimension $\log_b(\rho(A_{\mathrm{trans}}))$ of the non-bubble fractal via a graph-directed IFS. Symbolic and graph computations on $V_{b,m}$ uncover a $b=2$ $p$-adic valuation anomaly (from $2 \nmid \binom{2}{2}$) that enlarges jet survival relative to odd primes, establish measure-$1$ bubble coverage for $(2,2)$, $(2,4)$, $(3,3)$, $(3,9)$, and $(5,5)$, and explain the $(2,8)$ bubble share of $17/40$ through a $151$-state non-bubble trap inside $\ker(V_{2,8} \twoheadrightarrow V_{2,4})$ separated from $0$ by a unique invariant functional $\Phi = 4(X+1)Y^2 T_0 \pmod 8$, reducing the absorption problem to an affine $\mathbb{F}_2$-cocycle over the $3{,}444$-state $V_{2,4}$ chain. Finally, the authors connect this substitution structure to bivariate matrix Mahler equations, linear cellular automata over finite rings, and profinite $\mathbb{Z}_p$ dynamics, and formulate testable conjectures predicting analogous invariant-functional basin splitting at higher $2$-adic moduli such as $(2, 16)$ and delayed trap onset for odd prime powers starting at $(3, 27)$.

## Attributes

| Attribute | Value |
|---|---|
| Mathematical Framework | Jet-Space Observability |
| Evidence Strength | 4 |
| Correctness | 3 |
| Novelty | 4 |
| Feasibility | 3 |

## Core Hypothesis and Innovations

```mermaid
flowchart TD
    A["Global (b, m) ray-crossing operator"] --> B["Lift to iterated prefix-sum jets J"]
    B --> C["Local linear substitution M(e,f) on J"]
    C --> D["Dual observability submodule O(b,m)"]
    D -->|"Prime L | m, L | (b-1)"| E1["2D invertible quotient on (P, R)"]
    D -->|"Prime L | m, L nmid b(b-1)"| E2["Infinite O(b,L) spanning all Y^j P"]
    E1 --> F["No-bubble rigidity for framed cell"]
    E2 --> F
    D -->|"rad(m) | b (e.g. b=p, m=p^k)"| G["Super-diagonal b^j vanishes mod m: finite O(b,m)"]
    G --> H["Finite Markov chain and GD-IFS on dual V(b,m)"]
    H --> I["Only zero absorbing: bubble share = 1, dim = log_b(ρ)"]
    H --> J["Nontrivial closed SCC in V(b,m): rational bubble share < 1"]
```

---

### 1. Local Jet-Space Substitution and the Observability Quotient

#### Established Baseline
From `co-scientist-brief.md`, fixing integers \(b \ge 2\) and \(m \ge 2\), the cumulative top-edge and left-edge sums \((P, R)\) evolve from level \(n\) to level \(n+1\) at child \((bp+e, bq+f)\) (\(0 \le e, f < b\)) via
\[
R'(bp+e, bq+f) = T_e(p, q) = R(p, q) + B(XP)(p, q) + e P(p, q),
\]
\[
P'(bp+e, bq+f) = P(p, q) + B(Y T_e)(p, q) + f T_e(p, q),
\]
where \(B = b - 1\) and \(X, Y\) are strict prefix sums along rows and columns. A cell is a bubble if and only if \(P = 0\) and \(T_e = 0\) for all \(e\) in it and all its descendants. Because \(T_e = T_0 + e P\), cell visibility is completely captured by the two linear functionals \(P\) and \(T_0 = R + B XP\).

Also established in `co-scientist-brief.md` is the one-dimensional polynomial-lift lemma: for any sequence \(F\) at level \(n\) and \(s \in \{0, 1\}\), setting \(G(bk + f) = \binom{f}{s} F(k)\) gives, for every \(j \ge 1\),
\[
(Y^j G)(bq + f_0) = \sum_{i=0}^{j} c_i(b, j, s, f_0)\, (Y^i F)(q),
\]
with integer coefficients \(c_i\) depending only on \((b, j, s, f_0)\), and leading coefficient \(c_j(b, j, 0, f_0) = b^j\) (and \(c_j(b, j, 1, f_0) = \binom{b}{2} b^{j-1}\)). Both the baseline recurrence and this lift lemma hold unchanged at the top and left edges (\(p = 0\) or \(q = 0\)), because strict prefix sums over empty index sets vanish there.

#### New Deduction: Exact Locality on the Jet Space
Expanding \(R'\) and \(P'\) in the binomial basis \(\binom{e}{s_x}\binom{f}{s_y}\) (\(s_x, s_y \in \{0, 1\}\)) gives
\[
R'(bp+e, bq+f) = \binom{e}{0}\binom{f}{0}(R + B XP) + \binom{e}{1}\binom{f}{0} P,
\]
\[
P'(bp+e, bq+f) = \binom{e}{0}\binom{f}{0}(P + B YR + B^2 XYP) + \binom{e}{1}\binom{f}{0}(B YP) + \binom{e}{0}\binom{f}{1}(R + B XP) + \binom{e}{1}\binom{f}{1} P.
\]
Because the strict prefix-sum operators \(X'\) and \(Y'\) at level \(n+1\) act independently on the two coordinates and commute, applying the 1D lift lemma along \(x\) and \(y\) expresses every iterated prefix sum \((X'^a Y'^c P')(bp+e_0, bq+f_0)\) and \((X'^a Y'^c R')(bp+e_0, bq+f_0)\) as an exact \(\mathbb{Z}\)-linear combination of \((X^i Y^j P)(p, q)\) and \((X^i Y^j R)(p, q)\) with \(i \le a + 1\) and \(j \le c + 1\).

Let \(\mathcal{J} = (\mathbb{Z}/m\mathbb{Z})^{\mathbb{N}^2 \times \{P, R\}}\) be the jet space of a cell, with dual coordinate functionals \(P_{a,c}(J) = X^a Y^c P\) and \(R_{a,c}(J) = X^a Y^c R\). The level-to-level update is then a family of \(b^2\) linear maps \(M_{e_0, f_0}: \mathcal{J} \to \mathcal{J}\) (\(0 \le e_0, f_0 < b\)), depending only on \((b, m)\) and not on the cell coordinates \((p, q)\) or level \(n\).

Define the **observability submodule** \(\mathcal{O}_{b,m} \subseteq \mathrm{Hom}(\mathcal{J}, \mathbb{Z}/m\mathbb{Z})\) as the smallest \(\mathbb{Z}/m\mathbb{Z}\)-submodule containing \(P_{0,0}\) and \(T_0 = R_{0,0} + B P_{1,0}\) that is closed under all dual pullbacks \(M_{e_0, f_0}^T\). Let \(V_{b,m} = \mathrm{Hom}_{\mathbb{Z}/m\mathbb{Z}}(\mathcal{O}_{b,m}, \mathbb{Z}/m\mathbb{Z}) \cong \mathcal{J} / \mathcal{O}_{b,m}^\perp\) be its dual quotient. By construction:
1. Each \(M_{e_0, f_0}\) descends to a well-defined linear map on \(V_{b,m}\).
2. A cell with projected state \(v \in V_{b,m}\) is a bubble if and only if \(\langle v, g \rangle = 0\) for all \(g \in \mathcal{O}_{b,m}\), i.e., if and only if \(v = 0 \in V_{b,m}\). Thus \(0 \in V_{b,m}\) is the unique bubble state.
3. For the framed unit square at level \(0\), the initial jet has \(P_{0,0} = R_{0,0} = 1\) and all higher prefix sums \(P_{a,c} = R_{a,c} = 0\) for \(a + c > 0\).

#### Coprime Regimes and Boundary Relaxations
When a prime \(L \mid m\) satisfies \(L \nmid b\), the no-bubble theorem in `co-scientist-brief.md` splits into two distinct jet-space behaviors—and clarifies exactly when boundary relaxations allow bubbles:
- If \(L \mid (b-1)\), then \(B = b - 1 \equiv 0 \pmod L\), so all \(X\) and \(Y\) couplings disappear and \(\mathcal{O}_{b,L} = \mathrm{span}_{\mathbb{F}_L}(P_{0,0}, R_{0,0})\) is \(2\)-dimensional. The child maps \((P, R) \mapsto (P + f(R + eP),\, R + eP)\) are invertible on \(\mathbb{F}_L^2\), so the framed cell \((1, 1)\) never hits \((0, 0)\); however, relaxing the initial picture so that any cell has \((P, R) \equiv (0, 0) \pmod L\) produces an immediate bubble.
- If \(L \nmid b(b-1)\), then \(B b^j\) is a unit modulo \(L\) for every \(j \ge 0\). Repeated pullbacks generate all \(Y^j P_{0,0}\), making \(\mathcal{O}_{b,L}\) infinite-dimensional. Any bubble must therefore satisfy \(P(p, k) \equiv 0 \pmod L\) for all \(k \le q\), contradicting a nonzero top edge \(h(p, 0) = P(p, 0) \not\equiv 0 \pmod L\); relaxing the top-edge assumption so that a column starts with \(h(p, 0) \equiv 0 \pmod L\) allows initial jets in \(\ker(\mathcal{O}_{b,L})\) and hence bubbles.

#### Why \(\mathcal{O}_{b,m}\) Truncates When \(\mathrm{rad}(m) \mid b\)
In the binomial expansion of \(R'\) and \(P'\), terms with \(s_x = 1\) never carry an extra \(X\), and terms with \(s_y = 1\) never carry an extra \(Y\). Consequently, increasing jet order along an axis from \(j\) to \(j + 1\) under \(M_{e,f}^T\) occurs *only* through the \(s = 0\) super-diagonal terms (\(B XP\) in \(R'\), \(B Y T_e\) in \(P'\)), which multiply by \(B \cdot c_j(b, j, 0, \cdot) = B b^j\) (even though lower-order couplings \(c_r\) with \(r < j\) may remain nonzero modulo \(m\)). When \(\mathrm{rad}(m) \mid b\), write \(m = \prod_r p_r^{k_r}\) and \(K = \max_r k_r\); then \(b^j \equiv 0 \pmod m\) for all \(j \ge K\) (equivalently, prime-by-prime via the Chinese Remainder Theorem). Because the generators \(P_{0,0}\) and \(T_0\) start at jet order at most \(1\), no pullback can cross from jet order \(K\) to \(K + 1\) along either axis, bounding both \(a, c \le K\) and forcing \(\mathcal{O}_{b,m}\) and \(V_{b,m}\) to be finite.

This immediately yields two structural consequences for every regime with \(\mathrm{rad}(m) \mid b\):
- **Rationality of bubble shares:** Choosing a uniformly random point in \([0, 1]^2\) corresponds to choosing an i.i.d. uniform sequence \((e_n, f_n) \in \{0, \dots, b-1\}^2\), inducing a finite-state Markov chain on the reachable subset of \(V_{b,m}\) with transition probabilities \(1/b^2\). The Lebesgue measure of the union of all bubbles is the absorption probability into the absorbing state \(0 \in V_{b,m}\), which solves a finite linear system over \(\mathbb{Q}\) and is therefore necessarily an exact rational number.
- **Exact Hausdorff dimension of the non-bubble fractal:** When \(0\) is the unique absorbing strongly connected component (SCC), the non-bubble set is the limit set of a graph-directed iterated function system (GD-IFS) on the transient states, with similarity contraction ratio \(1/b\) along every directed edge. Because the \(b \times b\) base-\(b\) subcells have disjoint interiors, the graph-directed open set condition holds automatically. By Mauldin and Williams (1988) [428](https://arxiv.org/abs/2012.00177)[429](https://arxiv.org/abs/1802.01125)[430](https://arxiv.org/abs/1405.5922), the Hausdorff dimension of the non-bubble fractal is \(\log_b(\rho(A_{\mathrm{trans}}))\), where \(\rho(A_{\mathrm{trans}})\) is the spectral radius of the transient adjacency matrix (equivalently, the maximum spectral radius across reachable transient SCCs; boundary overlaps along base-\(b\) grid lines form a countable union of \(1\)-dimensional segments and do not alter Hausdorff dimension whenever \(\log_b(\rho) > 1\)).

---

### 2. Verified Finite-Level Invariants, the \(b=2\) Valuation Anomaly, and Exact Cocycle Reduction for \(17/40\)

#### Verified Finite-State Computations Across \((b, m)\)
Direct symbolic computation of \(\mathcal{O}_{b,m}\) via Smith/Howell normal form, breadth-first traversal of the reachable state graph from the framed unit square, SCC decomposition, and sparse eigenvalue computation yields the following verified invariants:

| \((b, m)\) | Generators of \(\mathcal{O}_{b,m}\) | Max \((a, c;\, a+c)\) | \(|V_{b,m}|\) | Reachable states | Closed SCCs (size, type) | Bubble share | Transient \(\rho\) / \(\dim_H\) |
| :--- | :---: | :---: | :---: | :---: | :--- | :---: | :---: |
| \((2, 2)\) | 6 (all ord 2) | \((1, 1;\, 2)\) | \(2^6 = 64\) | 35 | \((1,\text{bubble})\) | \(1\) (exact) | \(3.84937692\dots\) / \(1.94462494\dots\) |
| \((2, 4)\) | 11 (6 ord 4, 5 ord 2) | \((2, 2;\, 3)\) | \(2^{17} = 131{,}072\) | 3,444 | \((1,\text{bubble})\) | \(1\) (exact) | \(3.84937692\dots\) / \(1.94462494\dots\) |
| \((2, 8)\) | 12 (6 ord 8, 5 ord 4, 1 ord 2) | \((2, 2;\, 4)\) | \(2^{29}\) | 739,032 | \((1,\text{bubble})\), \((151,\text{trap})\) | \(17/40^\dagger\) | Non-bubble has positive measure \(23/40\) |
| \((3, 3)\) | 4 (all ord 3) | \((1, 1;\, 2)\) | \(3^4 = 81\) | 65 | \((1,\text{bubble})\) | \(1\) (exact) | \(8.34003745\dots\) / \(1.93067903\dots\) |
| \((3, 9)\) | 10 (4 ord 9, 6 ord 3) | \((2, 2;\, 3)\) | \(3^{14}\) | 25,909 | \((1,\text{bubble})\) | \(1\) (exact) | — |
| \((5, 5)\) | 4 (all ord 5) | \((1, 1;\, 2)\) | \(5^4 = 625\) | 625 | \((1,\text{bubble})\) | \(1\) (exact) | \(24.36950163\dots\) / \(1.98412899\dots\) |

*\(^\dagger\)Exact rationality follows from finiteness of \(V_{2,8}\); Jacobi iteration on the \(739{,}032\)-state graph confirms \(17/40 = 0.425\) to within \(4.3 \times 10^{-10}\), matching the exhaustive value in `co-scientist-brief.md`.*

Three structural discoveries emerge from this table:

1. **The \(b = 2\) vs. odd-prime \(b\) valuation anomaly:** For any odd prime \(p\), \(p\) divides \(\binom{p}{2} = p(p-1)/2\), so both the \(s = 0\) leading lift coefficient \(p^j\) and the \(s = 1\) leading lift coefficient \(\binom{p}{2} p^{j-1}\) have \(p\)-adic valuation at least \(j\). For \(b = 2\), however, \(\binom{2}{2} = 1\) is odd, so the \(s = 1\) leading lift coefficient has \(2\)-adic valuation only \(j - 1\). This extra survival of linear child-index terms expands the observability module at \(b = 2\): \(\mathcal{O}_{p,p}\) has only \(4\) generators (\(P, T_0, YP, YT_0\)) for \(p = 3\) and \(p = 5\), whereas \(\mathcal{O}_{2,2}\) requires \(6\) generators (adding \(XP\) and \(XYP\)). Similarly, \(\mathcal{O}_{3,9}\) has \(10\) generators (\(\max(a+c) = 3\)), while \(\mathcal{O}_{2,4}\) has \(11\) generators (\(\max(a+c) = 3\)) and \(\mathcal{O}_{2,8}\) reaches \(a + c = 4\) via \(X^2 Y^2 P\).
2. **Measure-\(1\) bubble coverage, OEIS A328078 growth rate, and \((2, 2)\) vs. \((2, 4)\) spectral invariance:** For both \((2, 2)\) and \((2, 4)\), the zero state is the unique absorbing SCC, so bubbles cover Lebesgue measure \(1\) of the unit square. For \((2, 2)\), the transient spectral radius \(\rho \approx 3.8493769207\) (giving Hausdorff dimension \(\log_2(\rho) \approx 1.9446249429\) for the baseline Conant gasket) matches the square of the dominant root of the empirical OEIS A328078 generating-function denominator \(1 - x - 2x^2 + 2x^3 - 4x^4 + 4x^6 - 4x^7\) (reflecting that A328078 counts half-generations). Moreover, because \(V_{2,4} \twoheadrightarrow V_{2,2}\) is a graph factor map, \(\rho(A_{\mathrm{trans}}(2,4)) \ge \rho(A_{\mathrm{trans}}(2,2))\) holds automatically; their verified equality means the fiber over the dominant mod-\(2\) SCC has relative spectral radius \(1\), contributing no extra topological entropy.
3. **Phase transition at \((2, 8)\) via a \(151\)-state non-bubble trap:** At \((2, 8)\), the reachable graph splits into two absorbing SCCs: the bubble state \(\{0\}\) and a single non-bubble closed SCC of size \(151\). Every evaluation coordinate of every state in this \(151\)-state trap is divisible by \(4\), placing the entire trap inside the \(2\)-torsion kernel of the mod-\(4\) reduction map.

#### Exact Cocycle Reduction for \(17/40\) at \((b, m) = (2, 8)\)
Direct Smith normal form computation shows \(\mathcal{O}_{2,8} \cong (\mathbb{Z}/8\mathbb{Z})^6 \oplus (\mathbb{Z}/4\mathbb{Z})^5 \oplus (\mathbb{Z}/2\mathbb{Z})\), with \(12\) cyclic summands; its unique order-\(2\) cyclic factor is generated by
\[
\Phi = 4\,(X^2 Y^2 P + X Y^2 R + X Y^2 P + Y^2 R) = 4\,(X + 1) Y^2 T_0 \pmod 8
\]
(equivalently, modulo \(2\mathcal{O}_{2,8}\), by \(4(X Y^2 R + X^2 Y^2 P) \pmod 8\)).

Using the identification \(V_{b,m} \cong \mathcal{J}_m / \mathcal{O}_{b,m}^\perp\), modulo-\(4\) reduction of jet evaluations induces a natural surjection \(\pi: V_{2,8} \twoheadrightarrow V_{2,4}\) defined by \(\langle \pi(s), \bar{g} \rangle \equiv \langle s, g \rangle \pmod 4\) for all \(g \in \mathcal{O}_{2,8}\). A state \(s \in V_{2,8}\) becomes a bubble modulo \(4\) (i.e., lies in \(K = \ker(\pi)\)) if and only if \(\langle s, g \rangle \in \{0, 4\} \pmod 8\) for every \(g \in \mathcal{O}_{2,8}\). Thus \(K = V_{2,8}[2]\), which has exact cardinality \(2^{12} = 4{,}096\).

Exhaustive computation over all \(4{,}096\) states of \(K\) establishes two exact facts:
- \(K\) has **exactly two** closed SCCs: the bubble state \(\{0\}\) (size \(1\)) and the non-bubble trap (size \(151\)).
- On \(K\), \(\Phi = 4(X+1) Y^2 T_0 \pmod 8\) is the **unique** nonzero linear functional invariant under all four child maps \(M_{e,f}\) (\(e, f \in \{0, 1\}\)), evaluating to \(0\) on \(\{0\}\) and to \(4\) on all \(151\) states of the non-bubble trap.

Because \(\Phi\) is strictly conserved on \(K\), any cell entering \(K\) with \(\Phi = 4\) has probability \(0\) of becoming a bubble modulo \(8\), whereas any cell entering \(K\) with \(\Phi = 0\) is absorbed into \(\{0\}\) with probability \(1\). This refines and proves the empirical observation in `co-scientist-brief.md` ("cell fates are decided by the parity of \(X^2 Y^2 P\) once all other prefix sums of order at most \(2\) are even"): whenever \(X Y^2 R\), \(X Y^2 P\), and \(Y^2 R\) are even, \(\Phi\) collapses directly to \(4 X^2 Y^2 P \pmod 8\).

Furthermore, computing the exact pullbacks of \(\Phi\) on all of \(V_{2,8}\) yields four affine \(\mathbb{F}_2\)-cocycle identities:
\[
\begin{aligned}
M_{0,0}^T(\Phi) - \Phi &\equiv 4\,(Y T_0 + Y^2 R) \pmod 8, \\
M_{0,1}^T(\Phi) - \Phi &\equiv 4\,(X Y T_0 + Y R + Y^2 R) \pmod 8, \\
M_{1,0}^T(\Phi) - \Phi &\equiv 0 \pmod 8, \\
M_{1,1}^T(\Phi) - \Phi &\equiv 4\,(X + 1) Y T_0 \pmod 8.
\end{aligned}
\]
Direct membership testing in \(\mathcal{O}_{2,4}\) shows that each right-hand side is **\(2\) times** an order-\(2\) linear functional already belonging to \(\mathcal{O}_{2,4}\) (for instance, \(2 Y^2 R\) and \(2(X Y R + X^2 Y P)\) belong to \(\mathcal{O}_{2,4}\), even though \(Y^2 R\) and \(X Y R + X^2 Y P\) do not lie in \(\mathcal{O}_{2,4} \bmod 2 = \mathcal{O}_{2,2}\)). Because multiplying an element of \(\mathcal{O}_{2,4}\) by \(2\) depends only on its value modulo \(4\), the evolution of \(\Phi \in \{0, 4\}\) is driven *solely* by the \(3{,}444\)-state mod-\(4\) chain \(V_{2,4}\). Since \(V_{2,4}\) hits \(0\) with probability \(1\) at an almost-surely finite stopping time \(\tau\), the mod-\(8\) bubble share equals the exact probability that the accumulated \(\mathbb{F}_2\)-cocycle \(\sum_{t=0}^{\tau-1} \delta_{e_t, f_t}(s_t)\) vanishes modulo \(2\)—reducing the exact rational linear system from \(739{,}032\) states to at most \(6{,}888\) states on \(V_{2,4} \times \mathbb{F}_2\), while Jacobi iteration on \(V_{2,8}\) confirms \(17/40\) numerically to within \(4.3 \times 10^{-10}\).

---

### 3. Cross-Disciplinary Correspondences and Natural Generalizations

1. **Bivariate Matrix Mahler Systems and Formal-Disk Ramification:** Extending the baseline \((b, m)\) recurrence from the unit square to the infinite quadrant \(\mathbb{N}^2\) (starting from \(F_0(x, y) = (1, 1)^T\), which agrees with the finite \(b^n \times b^n\) grid modulo the ideal \((x^{b^n}, y^{b^n})\)), let \(F_n(x, y) = (P_n(x, y), R_n(x, y))^T \in \mathbb{Z}[[x, y]]^2\). Because \(X\) and \(Y\) act as multiplication by \(x/(1-x)\) and \(y/(1-y)\), summing the recurrence over \(0 \le e, f < b\) yields an exact \(2 \times 2\) matrix Mahler functional equation over \(\mathbb{Z}[[x, y]]\):
   \[
   F_{n+1}(x, y) = [b]_x [b]_y \begin{pmatrix} 1 & \frac{y[b-1]_y}{(1-y)[b]_y} \\ 0 & 1 \end{pmatrix} \begin{pmatrix} 1 & 0 \\ \frac{x[b-1]_x}{(1-x)[b]_x} & 1 \end{pmatrix} F_n(x^b, y^b), \qquad [k]_x = \frac{1-x^k}{1-x}.
   \]
   In local coordinates \(u = 1 - x,\; v = 1 - y\), the inflation \(x \mapsto x^b\) becomes \(\Phi_b(u) = 1 - (1-u)^b = bu - \binom{b}{2} u^2 + \dots\). When \(L \nmid b\), \(\Phi_b'(0) = b \in \mathbb{F}_L^\times\) makes \(\Phi_b\) an unramified (étale) formal automorphism of \(\mathbb{F}_L[[u]]\); when \(p \mid b\), \(\Phi_b\) contracts the \((p, u)\)-adic filtration, connecting directly to Cartier-operator automaticity modulo prime powers established by Denef and Lipshitz (1987) [175](https://arxiv.org/abs/1310.8635)[431](https://arxiv.org/abs/2010.14386)[432](https://arxiv.org/abs/1510.04080) and Rowland and Yassawi (2015, 2024–2026). This also explains why no single existing theorem of Christol–Salon type gives the coprime no-bubble theorem at once: when \(L \nmid b\), the subdivision base \(b\) and field characteristic \(L\) are multiplicatively independent, placing the \((b, L)\) system outside the \(q\)-automaticity equivalence.
2. **Linear Cellular Automata over Finite Rings:** The dichotomy between invertible dynamics when \(L \mid (b-1)\) (no bubbles) and nilpotent jet contraction when \(p \mid b\) (fractal voids) mirrors the established distinction in additive cellular automata over finite rings between reversible automata on \(\mathbb{Z}/m\mathbb{Z}\) and weakly \(p\)-Fermat automata that generate zero-filled voids (von Haeseler–Peitgen–Skordev 1993 [433](https://arxiv.org/abs/2203.05236)[434](https://arxiv.org/abs/2207.13062)[435](https://arxiv.org/abs/2207.13557)). Moreover, whereas prior literature on fractal cellular automata typically relied on irreversible, ring-homomorphic, weakly \(p\)-Fermat rules [436](https://arxiv.org/abs/1011.0313), Johannes Gütschow, Vincent Nesme, and Reinhard F. Werner (2010, *The fractal structure of cellular automata on abelian groups*, Automata 2010 [434](https://arxiv.org/abs/2207.13062) / arXiv:1011.0313 [436](https://arxiv.org/abs/1011.0313)) demonstrated that even linear cellular automata over abelian groups without ring multiplication—including reversible automata motivated by Clifford quantum cellular automata that are far from weakly \(p\)-Fermat—still exhibit fractal spacetime diagrams governed by matrix substitution systems.
3. **Generalization to Arbitrary Commutative Rings and \(\mathbb{Z}_p\):** Because the jet-space matrices \(M_{e,f}\) have integer entries, the local substitution framework extends without modification to any commutative ring \(R\), including the \(p\)-adic integers \(\mathbb{Z}_p\), where the inverse limit \(\varprojlim_k V_{p, p^k}\) defines a profinite dynamical system. Note a sharp distinction between finite-level bubbles and profinite limits: for the framed unit square, hitting \(0 \in \varprojlim_k V_{p, p^k}\) at a finite level would produce a \(\mathbb{Z}\)-bubble and hence contradict the coprime no-bubble theorem modulo any prime \(L \nmid p\), so the \(\mathbb{Z}_p\)-bubble measure is identically \(0\), whereas the measure of points converging to \(0\) in the profinite topology is the non-increasing limit \(\lim_{k \to \infty} \mu(p, p^k)\).

---

### 4. Untested Predictions, Assumptions, and Falsification Criteria

#### Untested Conjectures
- **Conjecture 1 (Higher \(2\)-adic lifts and the \((2, 16)\) bubble share):** Finiteness of \(V_{2, 2^k}\) guarantees that every \(\mu(2, 2^k)\) is an exact rational number and is non-increasing in \(k\). We conjecture as a stronger structural hypothesis that for \(k \ge 3\), lifting from \(V_{2, 2^k}\) to \(V_{2, 2^{k+1}}\) continues to split the surviving bubble basin via linear \(M_{e,f}\)-invariant functionals on \(\ker(V_{2, 2^{k+1}} \to V_{2, 2^k})\) (rather than through transient kernel states with strictly intermediate absorption probabilities \(p \in (0, 1)\)). In particular, the empirical ratio \(\mu(2, 16) / \mu(2, 8) \approx 0.2138787 / 0.425 \approx 0.5032\) motivates testing whether the mod-\(16\) kernel carries a single dominant invariant parity functional that splits the mod-\(8\) bubble basin by roughly half.
- **Conjecture 2 (Delayed trap onset for odd primes \(b = p\)):** Because \(p \mid \binom{p}{2}\) suppresses \(s = 1\) jet survival at odd primes, non-bubble absorbing SCCs require higher powers \(k\) in \(m = p^k\) than at \(b = 2\). Having verified that \((3, 3)\), \((3, 9)\), and \((5, 5)\) all have exact bubble share \(1\), we predict that \((3, 27)\) is the first candidate modulus for a nontrivial closed SCC at \(b = 3\), and that if one exists inside \(\ker(V_{3, 27} \to V_{3, 9})\), it is separated from \(\{0\}\) by an \(M_{e,f}\)-invariant \(\mathbb{F}_3\)-functional analogous to \(\Phi\).
- **Conjecture 3 (Exact rational confirmation of \(17/40\)):** Solving the affine \(\mathbb{F}_2\)-cocycle linear system on \(V_{2,4} \times \mathbb{F}_2\) (or its minimal lumping on the four cocycle increments in \(\mathcal{O}_{2,4}\)) over \(\mathbb{Q}\) will yield \(17/40\) exactly and explain the small denominator \(40\) via a compact lumped Markov quotient.

#### Provenance, Limitations, and Falsification Tests
Locality of \(M_{e,f}\), finiteness of \(\mathcal{O}_{b,m}\) whenever \(\mathrm{rad}(m) \mid b\), exact rationality of all prime-power bubble shares, and the \(2\)-torsion kernel invariant \(\Phi\) on \(K = \ker(V_{2,8} \to V_{2,4})\) are algebraically proved; the state counts, SCC decompositions, and transient spectral radii in Section 2 are verified by exhaustive finite-state computation, while the value \(17/40\) is confirmed numerically on \(V_{2,8}\) to \(4.3 \times 10^{-10}\). The main practical limitation is rapid growth of \(|V_{b, p^k}|\) with \(k\) (mirroring Rowland–Yassawi state-complexity growth modulo prime powers [363](https://arxiv.org/abs/1311.4776)[437](https://arxiv.org/abs/1701.02975)), which makes direct enumeration intractable for large \(k\) without a general classification of kernel invariants. Three concrete computations would directly test and potentially falsify the conjectures above: (a) an exact rational solve of the \(\Phi\)-cocycle on \(V_{2,4} \times \mathbb{F}_2\) disagreeing with \(17/40\); (b) finding transient states with intermediate absorption probabilities \(p \in (0, 1)\) or non-linearly separated closed SCCs inside \(\ker(V_{2,16} \to V_{2,8})\); or (c) verifying that \((3, 27)\) and higher \(3^k\) retain bubble share \(1\), which would show that non-bubble traps are specific to the \(b = 2\) valuation anomaly rather than a general \(p^k\) phenomenon.

## Evidence and Assessment

## 1. Key Strengths

* **Rigorous, unifying local jet-space framework:** Lifting the nonlocal $(X, Y)$ prefix-sum recurrence to the jet space $\mathcal{J} = (\mathbb{Z}/m\mathbb{Z})^{\mathbb{N}^2 \times \{P, R\}}$ via the binomial decomposition of $(R', P')$ and the 1D polynomial-lift lemma converts the $(b, m)$ ray-crossing operator into a coordinate- and level-independent family of $b^2$ linear maps $M_{e_0, f_0}$. Independent symbolic verification and direct geometric ray-crossing simulations over $\mathbb{Z}$ (for $b \in \{2, 3, 4\}$) confirm that the recurrence, boundary invariance at $p = 0$ and $q = 0$, and exact locality of $M_{e_0, f_0}$ hold with zero discrepancy. Passing to the observability submodule $\mathcal{O}_{b,m}$ and its dual quotient $V_{b,m} = \mathrm{Hom}_{\mathbb{Z}/m\mathbb{Z}}(\mathcal{O}_{b,m}, \mathbb{Z}/m\mathbb{Z}) \cong \mathcal{J}/\mathcal{O}_{b,m}^\perp$ (valid unconditionally over the self-injective ring $\mathbb{Z}/m\mathbb{Z}$) identifies $0 \in V_{b,m}$ as the unique bubble state and unifies all three baseline regimes—$L \mid (b-1)$, $L \nmid b(b-1)$, and $\mathrm{rad}(m) \mid b$—under a single algebraic object.
* **Uniform finite truncation, exact rationality, and Hausdorff dimension when $\mathrm{rad}(m) \mid b$:** Independent algebraic and computational checks confirm that every pullback term increasing jet order along an axis carries $s = 0$ and hence a factor $b^j$, forcing $a, c \le K = \max_r k_r$ whenever $m = \prod_r p_r^{k_r}$ satisfies $\mathrm{rad}(m) \mid b$. This yields a clean conceptual proof that $\mathcal{O}_{b,m}$ and $V_{b,m}$ are finite and that every prime-power bubble share $\mu(p, p^k)$ is an exact rational number. When $\{0\}$ is the unique absorbing strongly connected component (SCC), the graph-directed open set condition holds automatically on base-$b$ subsquares, giving the Hausdorff dimension $\log_b(\rho(A_{\mathrm{trans}}))$ for the non-bubble fractal whenever $\log_b(\rho) > 1$.
* **Independently reproduced finite-state invariants and structural discoveries:** First-principles reconstruction of $\mathcal{O}_{b,m}$ (via Howell/Smith normal form), reachable state graphs, SCC decompositions, and transient spectral radii independently reproduces every entry in the Section 2 table across $(2, 2)$, $(2, 4)$, $(2, 8)$, $(3, 3)$, $(3, 9)$, and $(5, 5)$ with zero discrepancies. In particular, the framework uncovers and validates three genuinely novel structural phenomena:
  1. The $p$-adic valuation threshold $v_2(\binom{2}{2}) = 0$ vs. $v_p(\binom{p}{2}) \ge 1$ for odd primes $p$, explaining why $\mathcal{O}_{2, 2^k}$ retains extra $s = 1$ jet generators compared to $\mathcal{O}_{p, p^k}$ ($6$ vs. $4$ generators at $k = 1$; $11$ vs. $10$ at $k = 2$).
  2. The exact transient spectral radius $\rho = 3.849376920744\dots$ ($\dim_H = 1.944624942924\dots$) for the baseline Conant gasket $(2, 2)$, which matches the square of the dominant root of the empirical OEIS A328078 half-generation generating-function denominator to all computed digits, and persists unchanged at $(2, 4)$.
  3. The $(2, 8)$ phase transition driven by a $151$-state non-bubble closed SCC lying entirely inside the $2$-torsion kernel $K = \ker(V_{2,8} \to V_{2,4}) = V_{2,8}[2]$.
* **Verified $\mathbb{F}_2$-cocycle reduction for $(2, 8)$ and partial confirmation of Conjecture 1:** Independent computation verifies the Smith normal form $\mathcal{O}_{2,8} \cong (\mathbb{Z}/8\mathbb{Z})^6 \oplus (\mathbb{Z}/4\mathbb{Z})^5 \oplus (\mathbb{Z}/2\mathbb{Z})$, the exact decomposition of all $4{,}096$ states of $K$ into two closed SCCs ($\{0\}$ and the $151$-state trap), the uniqueness of the $M_{e,f}$-invariant functional $\Phi = 4(X+1)Y^2 T_0 \pmod 8$ on $K$, all four affine $\mathbb{F}_2$-cocycle pullback identities on $V_{2,8}$, and their exact factorization through $\mathcal{O}_{2,4}$ ($3{,}444$ reachable states). Furthermore, an independent exact rational solve of the reduced cocycle system over $\mathbb{Q}$ confirms $\mu(2, 8) = 17/40$ identically, and independent exhaustive SCC analysis of $\ker(V_{2,16} \to V_{2,8})$ ($2^{17} = 131{,}072$ states) confirms Conjecture 1's kernel-splitting prediction at $(2, 16)$ (a unique nonzero $M_{e,f}$-invariant $\mathbb{F}_2$-functional, exactly two closed SCCs of sizes $1$ and $151$, and $0$ intermediate-probability states), with a $1$-dimensional invariant also confirmed on $\ker(V_{2,32} \to V_{2,16})$.
* **Exact bivariate matrix Mahler equation and $\mathbb{Z}_p$ distinction:** Independent symbolic derivation and grid checks for $b = 2, 3$ confirm that the $2 \times 2$ triangular matrix Mahler functional equation in Section 3.1 holds identically in $\mathbb{Z}[[x, y]]^2$, accurately encodes the ray-addition order, and agrees with the finite $b^n \times b^n$ grid modulo $(x^{b^n}, y^{b^n})$. The distinction in Section 3.3 between finite-level $\mathbb{Z}_p$-bubbles (measure $0$, via $\mathbb{Z} \hookrightarrow \mathbb{Z}_p$ and the coprime no-bubble theorem) and profinite convergence to $0$ (measure $\lim_{k \to \infty} \mu(p, p^k)$) is rigorously established.

---

## 2. Prioritized Issues

### [CRITICAL]
No critical flaws found.

### [MAJOR]

1. **Direct refutation and internal inconsistency of Conjecture 2 at $(3, 27)$, plus unbounded falsification test (c) (Section 4):**
   * *Internal contradiction:* At $b = 2$, the first non-bubble absorbing SCC occurs at $k = 3$ ($m = 2^3 = 8$). Conjecture 2 asserts that odd primes "require higher powers $k$ in $m = p^k$ than at $b = 2$" (requiring $k \ge 4$), yet the very next sentence predicts $(3, 27)$ ($k = 3$, the same exponent) as the first candidate modulus.
   * *Direct refutation:* Independent first-principles computation of $\mathcal{O}_{3, 27}$ gives $\dim_{\mathbb{F}_3}(\ker(V_{3, 27} \to V_{3, 9})) = 12$ ($531{,}441$ states). Exhaustive Tarjan SCC analysis over all $531{,}441$ states shows $0$ nonzero $M_{e,f}$-invariant $\mathbb{F}_3$-linear functionals and exactly $1$ closed SCC, namely $\{0\}$, with all $531{,}441$ states reaching $\{0\}$. Combined with $\mu(3, 9) = 1$, this proves $\mu(3, 27) = 1$, refuting Conjecture 2's $(3, 27)$ prediction. Moreover, independent linear-algebra checks find $0$ nonzero $M_{e,f}$-invariant linear functionals on $\ker(V_{3, 81} \to V_{3, 27})$ ($\dim_{\mathbb{F}_3} = 14$), $\ker(V_{5, 25} \to V_{5, 5})$ ($\dim_{\mathbb{F}_5} = 8$), and $\ker(V_{5, 125} \to V_{5, 25})$ ($\dim_{\mathbb{F}_5} = 11$).
   * *Non-sequitur and untestable falsification criterion:* The $b = 2$ valuation anomaly explains why $\mathcal{O}_{p, p^k}$ grows more slowly at odd primes, but supplies no mechanism implying that a nontrivial closed SCC must appear at $(3, 27)$ or at any finite $k$. Additionally, falsification test (c) calls for verifying that "$(3, 27)$ and higher $3^k$ retain bubble share $1$", which is an unbounded universal claim that cannot be executed by finite enumeration (reachable BFS for $(3, 27)$ already surpasses $10^5$ states at depth $6$, and kernel sizes grow exponentially as $3^{12}, 3^{14}, \dots$).

2. **Informal analogy rather than an explicit correspondence for linear cellular automata (Section 3.2):**
   * Section 3.2 asserts that the $(b, m)$ ray-crossing dynamics "mirrors the established distinction in additive cellular automata over finite rings between reversible automata on $\mathbb{Z}/m\mathbb{Z}$ and weakly $p$-Fermat automata" (von Haeseler–Peitgen–Skordev 1993; Gütschow–Nesme–Werner 2010), without defining any cellular automaton rule, neighborhood, alphabet, or explicit algebraic/dynamical morphism relating the scale-refining 2D subdivision operator to a translation-invariant CA evolving in time. This directly fails the Goal and Criterion 1 requirement for an explicit structural equivalence or embedding rather than an informal analogy.
   * Furthermore, framing the baseline behavior as a dichotomy between invertible dynamics ($L \mid (b-1)$) and nilpotent jet contraction ($p \mid b$) omits the third baseline regime $L \nmid b(b-1)$, which produces no bubbles via infinite-dimensional observability $\mathcal{O}_{b,L}$ without being either a 2D invertible map on $(P, R)$ or a nilpotent contraction.

3. **Formal-domain mismatch and filtration/scope imprecisions in the Mahler–Cartier bridge (Section 3.1):**
   * Although $F_{n+1}(x, y) = A(x, y) F_n(x^b, y^b)$ is exact in $\mathbb{Z}[[x, y]]^2$ (expanded around $(0, 0)$), the subsequent argument shifts to local coordinates $u = 1 - x, v = 1 - y$ and reasons in $\mathbb{F}_L[[u]]$ without addressing that $A(x, y)$ has poles at $u = 0$ and $v = 0$ (via $1/(1-x)$ and $1/(1-y)$) and that $F_\infty(x, y)$ has no formal expansion in $\mathbb{F}_L[[u, v]]$. The link between formal-disk ramification of $\Phi_b(u)$ at $(1, 1)$ and Cartier-operator automaticity at $(0, 0)$ is therefore formally unbridged.
   * Strictly speaking, $\Phi_b$ fixes $p$ and does not contract the ideal $(p, u)$ into $(p, u)^2$ (since $\Phi_b((p, u)) = (p, \Phi_b(u)) \not\subseteq (p, u)^2$); rather, when $p \mid b$, it maps $(u)$ into $(pu, u^2) \subseteq (p, u)^2$.
   * The cited Cartier-operator theorems (Denef–Lipshitz 1987; Rowland–Yassawi 2015, 2024–2026) establish $p$-automaticity modulo $p^\alpha$ for *algebraic* power series (or diagonals of rational functions) in prime base $p$, whereas $F_\infty(x, y)$ is a $b$-Mahler series (not algebraic over $\mathbb{Z}_p$, and the jet-truncation mechanism applies to composite bases $b$ with $p \mid b$).

4. **Unexecuted exact confirmation of $17/40$ in the proposal and refuted "compact lumped Markov quotient" claim (Section 2 & Conjecture 3):**
   * Despite titling the subsection "Exact Cocycle Reduction for $17/40$", the proposal only verifies $17/40$ numerically via Jacobi iteration on $V_{2,8}$ (to $4.3 \times 10^{-10}$) and defers the exact rational solve of the $6{,}888$-state system on $V_{2,4} \times \mathbb{F}_2$ to Conjecture 3.
   * While an independent exact $\mathbb{Q}$-solve confirms $17/40$ (with the signed expectation $z(s)$ taking only $13$ distinct rational values with denominators dividing $20$), Conjecture 3's claim that minimal lumping on the four cocycle increments in $\mathcal{O}_{2,4}$ will explain the small denominator $40$ via a "compact lumped Markov quotient" is refuted: exact forward partition-refinement lumping of the signed chain on $V_{2,4}$ reduces $3{,}444$ states only to $1{,}694$ lumped classes.

5. **Failure of the dual-quotient isomorphism over general commutative rings $R$ and $\mathbb{Z}_p$ (Section 3.3):**
   * Section 3.3 claims that because $M_{e,f}$ has integer entries, the local substitution framework "extends without modification to any commutative ring $R$, including the $p$-adic integers $\mathbb{Z}_p$." While $M_{e,f}$ does act on $\mathcal{J}_R$ and descend to $\mathcal{J}_R / \mathcal{O}_{b,R}^\perp$, the Section 1 identification $V_{b,m} = \mathrm{Hom}_{\mathbb{Z}/m\mathbb{Z}}(\mathcal{O}_{b,m}, \mathbb{Z}/m\mathbb{Z}) \cong \mathcal{J}/\mathcal{O}_{b,m}^\perp$ relies crucially on the self-injectivity of $\mathbb{Z}/m\mathbb{Z}$. Over a non-self-injective ring $R$ (including $\mathbb{Z}$ and $\mathbb{Z}_p$), the cokernel of $\mathcal{J}_R/\mathcal{O}_{b,R}^\perp \hookrightarrow \mathrm{Hom}_R(\mathcal{O}_{b,R}, R)$ is $\mathrm{Ext}^1_R(\mathcal{F}_R/\mathcal{O}_{b,R}, R)$, which is nonzero at $b = 2$ because $\mathcal{F}_R/\mathcal{O}_{2,R}$ has $2$-torsion (already evidenced by the order-$2$ summands of $\mathcal{O}_{2,4}$).

6. **Exponential scalability wall blocking general verification of Conjecture 1 and untestability of the $\mathbb{Z}_p$ profinite limit measure (Sections 3.3 & 4):**
   * Independent computation establishes rapid ambient state-space growth $|V_{2, 2^k}| = 2^{17}, 2^{29}, 2^{46}, 2^{65}, 2^{84}$ for $k = 2, \dots, 6$, with reachable states jumping from $3{,}444$ at $(2, 4)$ to $739{,}032$ at $(2, 8)$ and exceeding $10^5$ by depth $9$ at $(2, 16)$ without saturating. Even after cocycle reduction, obtaining an exact rational $\mu(2, 16)$ requires exact rational linear solving on a $739{,}032$-state sparse system, and testing reachability of kernel SCCs or computing $\mu(2, 2^k)$ at $k \ge 5$ is computationally intractable without an analytical classification of kernel invariants.
   * Similarly, Section 3.3 identifies the measure of points converging to $0$ in $\varprojlim_k V_{p, p^k}$ as $\lim_{k \to \infty} \mu(p, p^k)$, but provides no convergence rate, computable finite-level bounds, or finite-level obstruction separating a zero limit from a positive limit, rendering quantitative claims about the $\mathbb{Z}_p$ profinite limit untestable by finite computation.

### [MINOR]

1. **Conflation of modulo-$L$ and modulo-$m$ bubbles in boundary relaxations (Section 1):**
   * Under the hypothesis $L \mid m$, Section 1 states that when $L \mid (b-1)$, having a cell with $(P, R) \equiv (0, 0) \pmod L$ "produces an immediate bubble", and when $L \nmid b(b-1)$, having $h(p, 0) \equiv 0 \pmod L$ "allows initial jets in $\ker(\mathcal{O}_{b,L})$ and hence bubbles." When $L$ is a proper divisor of $m$, vanishing modulo $L$ only produces a bubble modulo $L$, not modulo $m$. Direct simulation confirms counterexamples: for $(b, m, L) = (3, 6, 2)$ and $(3, 10, 2)$, the cell $(h, v) = (2, 2)$ satisfies $(P, R) \equiv (0, 0) \pmod 2$ but is not a mod-$6$ or mod-$10$ bubble; for $(b, m, L) = (2, 15, 3)$, $(h, v) = (3, 3)$ lies in $\ker(\mathcal{O}_{2,3})$ but is not a mod-$15$ bubble.

2. **Misdiagnosis of the $(2, 4)$ vs. $(2, 2)$ spectral-radius equality (Section 2):**
   * Section 2 asserts that the verified equality $\rho(A_{\mathrm{trans}}(2, 4)) = \rho(A_{\mathrm{trans}}(2, 2))$ "means the fiber over the dominant mod-$2$ SCC has relative spectral radius $1$, contributing no extra topological entropy." Because $\pi: V_{2, 4} \twoheadrightarrow V_{2, 2}$ is a finite-to-one deterministic (right-resolving) graph factor map with identical edge labels $(e, f)$, the fiber over any nonzero mod-$2$ SCC automatically has relative spectral radius $1$ without requiring verification. The nontrivial content of the equality is instead that $\ker(\pi) \setminus \{0\}$ (the fiber over the mod-$2$ bubble state $0$, which contains a $34$-state SCC attaining $3.84937692\dots$) has spectral radius at most $\rho(A_{\mathrm{trans}}(2, 2))$.

3. **Missing closure step in claiming to prove the mod-$2$ empirical observation from `co-scientist-brief.md` (Section 2):**
   * Section 2 claims that conservation of $\Phi$ on $K = \ker(V_{2,8} \to V_{2,4})$ proves the brief's empirical observation ("cell fates are decided by the parity of $X^2 Y^2 P$ once all other prefix sums of order at most $2$ are even"). However, requiring all other prefix sums of order $\le 2$ to be even ($\equiv 0 \pmod 2$) does not place a cell in $K$, which requires the six order-$8$ generators to vanish modulo $4$. Independent computation shows there are $64$ states in $V_{2, 4}$ ($42$ reachable) satisfying the brief's mod-$2$ condition, only $1$ of which lies in $K$. The brief's observation remains true because this $64$-state subset is closed under all four $M_{e,f}$ and annihilates all four cocycle increments $\delta_{e,f}$, but that step is omitted from the proposal's proof.

4. **Representative dependence of $\Phi$'s cocycle increments on $V_{2,8}$ and slight epistemic blurring (Sections 2 & 4):**
   * Section 2 states that $\Phi = 4(X+1)Y^2 T_0 \pmod 8$ is "equivalently, modulo $2\mathcal{O}_{2,8}$, [generated] by $4(X Y^2 R + X^2 Y^2 P) \pmod 8$." Although both representatives agree on $K = V_{2,8}[2]$, they differ by $4 Y^2 T_0 \in 2\mathcal{O}_{2,8}$ on $V_{2,8}$, so their pullback cocycle increments $M_{e,f}^T(\Phi) - \Phi$ on $V_{2,8}$ differ (for $4(X Y^2 R + X^2 Y^2 P)$, $M_{0,0}^T(\Phi) - \Phi \equiv 0 \pmod 8$ rather than $M_{1,0}^T(\Phi) - \Phi \equiv 0 \pmod 8$).
   * In Section 4, grouping the fate-determining role of $\Phi$ on $K$ under "algebraically proved" slightly blurs the boundary between the algebraic proof of $\Phi$'s invariance and the exhaustive $4{,}096$-state computation needed to verify that $K$ has no other closed SCCs or intermediate states.

5. **Omitted technical prerequisites in the Mauldin–Williams GD-IFS citation (Section 1):**
   * Invoking Mauldin and Williams (1988) directly omits verifying two formal prerequisites: (a) that the transient subgraph has no sinks (which holds here because $M_{e,f}(u) = 0$ for all $e, f$ forces $u = 0$, but is unstated), and (b) that $A_{\mathrm{trans}}$ encodes a multigraph with parallel edges whereas Mauldin and Williams (1988) is stated for simple directed graphs (though the multigraph extension preserves GD-OSC and $\rho(A_{\mathrm{trans}})$).

6. **Localized notation, provenance, and completeness inaccuracies (Sections 1 & 2):**
   * *Provenance misattribution (Section 1):* Attributes $c_j(b, j, 1, f_0) = \binom{b}{2} b^{j-1}$ as "established in `co-scientist-brief.md`", whereas the brief explicitly states only $c_j = b^j$ for $s = 0$ (the $s = 1$ formula is a valid deduction from its proof).
   * *Incomplete parenthetical (Section 1):* The parenthetical `($B XP$ in $R'$, $B Y T_e$ in $P'$)` in the super-diagonal truncation explanation omits the $f T_e$ term $\binom{e}{0}\binom{f}{1}(B XP)$ in $P'$ (which also increases $X$-order via $s_x = 0$) and does not distinguish the $B^2$ factor in $B^2 XYP$ (neither affects closure since $b^K \equiv 0 \pmod m$).
   * *Continuous/finite-support dual omission (Section 1):* Writing $\mathcal{O}_{b,m} \subseteq \mathrm{Hom}(\mathcal{J}, \mathbb{Z}/m\mathbb{Z})$ omits noting that $\mathcal{O}_{b,m}$ lies in the finitely supported dual $F$ of the infinite product $\mathcal{J}$, which is the mechanism behind $\mathcal{J}/\mathcal{O}_{b,m}^\perp \cong V_{b,m}$ in the infinite-dimensional case.
   * *Overly narrow attribution of the valuation anomaly (Section 2):* Frames the $s = 1$ valuation drop as a "$b = 2$ vs. odd-prime $b$" anomaly, whereas the identical drop $v_2(\binom{b}{2}) = v_2(b) - 1 < v_2(b)$ occurs for every even base $b \ge 2$ whenever $2 \mid m$.
   * *Omitted spectral entry for $(3, 9)$ (Section 2):* The verified table leaves the transient spectral radius and Hausdorff dimension blank for $(3, 9)$ despite its modest $25{,}909$ reachable states, leaving untested whether the $(2, 4)/(2, 2)$ spectral invariance extends to odd primes.

## How this idea was made

No parent idea is recorded.

**Ideas derived from this one:**

- Use p-adic jet trichotomy and observability submodules to analyze ray-crossing operators (`conscientious-papaya-horse`): `cosci/run-1/unscored/use-p-adic-jet-trichotomy-and-observability-submodules-to-an-0a441e31.md`
- Use Factored b-Mahler Jets and Kernel Cocycles to Analyze Conant Gaskets (`upright-vermilion-peacock`): `cosci/run-1/unscored/use-factored-b-mahler-jets-and-kernel-cocycles-to-analyze-co-8e546c65.md`
- Use observability submodules and cocycle reductions to compute bubble shares (`merciful-clover-bear`): `cosci/run-1/unscored/use-observability-submodules-and-cocycle-reductions-to-compu-940c3986.md`
- Jet-space observability quotients and cocycles govern bubble shares in ray-crossing operators (`genial-sleek-koala`): `cosci/run-1/unscored/jet-space-observability-quotients-and-cocycles-govern-bubble-cad3b65b.md`
- Local Jet-Space Substitution and Observability Quotients Classify Conant Gasket Ray-Crossing Dynamics (`upstanding-chrome-gerbil`): `cosci/run-1/unscored/local-jet-space-substitution-and-observability-quotients-cla-68e76467.md`
- Jet-space observability duality and p-adic truncation explain ray-crossing bubble dynamics (`ingenious-lapis-wolf`): `cosci/run-1/unscored/jet-space-observability-duality-and-p-adic-truncation-explai-2f777474.md`
- Lifting Nonlocal Recurrences to Infinite Jet Spaces of Iterated Prefix Sums (`upright-aspen-guppy`): `cosci/run-1/unscored/lifting-nonlocal-recurrences-to-infinite-jet-spaces-of-itera-c57e9bf0.md`
- Local Jet-Space Quotients and p-Adic Trichotomy Reveal Conant Gasket Bubble Shares (`vibrant-ink-herring`): `cosci/run-1/unscored/local-jet-space-quotients-and-p-adic-trichotomy-reveal-conan-6f7c2f67.md`
- Use Twisted Cartier Operators and Mahler-Cartier Duality to Study Ray Crossings (`carefree-pistachio-gazelle`): `cosci/run-1/unscored/use-twisted-cartier-operators-and-mahler-cartier-duality-to-59ed1a1b.md`
- Using Observability Submodules and Cocycles to Determine Conant Gasket Bubble Shares (`temperate-riverside-oryx`): `cosci/run-1/unscored/using-observability-submodules-and-cocycles-to-determine-con-914ca2e7.md`
- Local Jet-Space Substitutions and Observability Quotients Determine the 17/40 Bubble Share (`ambitious-lightning-buffalo`): `cosci/run-1/high-potential/local-jet-space-substitutions-and-observability-quotients-de-c553dbd1.md`

## References

[175] E. Rowland and R. Yassawi, [**Automatic congruences for diagonals of rational functions**](https://arxiv.org/abs/1310.8635), *arxiv.org*, 2013. 10.5802/jtnb.901

[363] E. Rowland and D. Zeilberger, [**A Case Study in Meta-AUTOMATION: AUTOMATIC Generation of Congruence   AUTOMATA For Combinatorial Sequences**](https://arxiv.org/abs/1311.4776), *arxiv.org*, 2013. 10.1080/10236198.2013.876422

[428] J. Evans, [**The Entropy and Hausdorff Dimension of self-similar sets**](https://arxiv.org/abs/2012.00177), *arxiv.org*, 2020.

[429] V. Chousionis, D. Leykekhman, and M. Urbański, [**The dimension spectrum of graph directed Markov systems**](https://arxiv.org/abs/1802.01125), *arxiv.org*, 2018.

[430] S. Kaliszewski, A. Morgan, and J. Quigg, [**Ionescu's theorem for higher rank graphs**](https://arxiv.org/abs/1405.5922), *arxiv.org*, 2014.

[431] S. Yurkevich, [**Diagonal Representation of Algebraic Power Series: A Glimpse Behind the Scenes**](https://arxiv.org/abs/2010.14386), *arxiv.org*, 2020.

[432] A. Bostan, L. Dumont, and B. Salvy, [**Algebraic Diagonals and Walks**](https://arxiv.org/abs/1510.04080), *arxiv.org*, 2015. 10.1145/2755996.2756663

[433] A. Kawaharada, [**Cellular automata that generate symmetrical patterns give singular functions**](https://arxiv.org/abs/2203.05236), *arxiv.org*, 2022. 10.1016/j.physd.2022.133428

[434] V. Nesme, [**Automaticity of spacetime diagrams generated by cellular automata on commutative monoids**](https://arxiv.org/abs/2207.13062), *arxiv.org*, 2022.

[435] A. Kawaharada, [**$D$-dimensional cellular automata provide Salem's singular function $L_{\alpha}$ with $\alpha=1/(2D+1)$ and $1/(2^D+1)$**](https://arxiv.org/abs/2207.13557), *arxiv.org*, 2022.

[436] [**\[1011.0313\] The fractal structure of cellular automata on Abelian groups - arXiv**](https://arxiv.org/abs/1011.0313), *arxiv.org*.

[437] R. Burns, [**Structure and asymptotics for Catalan numbers modulo primes using   automata**](https://arxiv.org/abs/1701.02975), *arxiv.org*, 2017.

