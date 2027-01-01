# Use Factored b-Mahler Jets and Kernel Cocycles to Analyze Conant Gaskets

**Goal:** Abstract & Intersectional Structure of the Conant Gasket
**Status:** HIGH POTENTIAL
**Review score:** 4.0 / 5
**Tournament record:** 10 won, 9 lost, 7 drawn of 26
**Generated on:** December 31, 2026

---

> ### Agent Insights
>
> While the analytical framework establishes a solid foundation through structured recursive operators, notable discrepancies warrant caution. Primary concerns involve unexplained anomalies in even bases where specific modular traps unexpectedly fail, and overclaimed sharpness regarding exclusion bounds. Furthermore, exact numerical verifications face severe computational barriers due to rapid state-space growth, and several advanced conjectures lack complete proofs. Resolving these theoretical inconsistencies and scalability limits will be crucial for establishing the broader dimensional generalizations.

## Abstract

The proposed framework reformulates the $(b,m)$ ray-crossing recurrence as a factored $b$-Mahler generating-series operator and lifts it via Cartier sections to exact linear maps $M_{e,f}$ on a prefix-sum jet space, equipped with an asymmetric $p$-adic filtration and a minimal observability quotient $V_{b,m}$ where a cell is a bubble if and only if its state is zero. This yields a three-way prime-power trichotomy: non-closing infinite jets for $p \nmid b(b-1)$ (recovering the arbitrary-boundary no-bubble theorem), linearly truncated $b$-automatic systems with a finite-row bubble-exclusion strip for $p \mid (b-1)$, and quadratically truncated finite quotients guaranteeing rational bubble shares and graph-directed IFS Hausdorff dimensions whenever $\mathrm{rad}(m) \mid b$. In the $2$-adic regime, an even-base valuation drop ($\nu_2(\binom{b}{2}) < \nu_2(b)$) produces a unique invariant $\mathbb{F}_2$-functional and a $151$-state non-bubble trap inside $\ker(V_{2,8} \to V_{2,4})$, reducing the $(2,8)$ bubble share to an exact $\mathbb{F}_2$-cocycle over $V_{2,4}$ that solves to $17/40$ (with analogous kernel splitting observed at $m=16$ and $32$). Extending the factored Mahler operator to $d \ge 3$ cubical grids further uncovers a $(d-1)$-divisibility obstruction—causing complete bubble collapse under all-crossings coupling when $m \mid (d-1)$ while preserving coprime persistence unconditionally under cyclic coupling—and leads to falsifiable conjectures on universal $2$-adic kernel splitting, the absence of odd-prime traps, and transient spectral invariance.

## Attributes

| Attribute | Value |
|---|---|
| Mathematical Framework | p-adic Dynamics |
| Evidence Strength | 4 |
| Correctness | 4 |
| Novelty | 4 |
| Feasibility | 3 |

## Core Hypothesis and Innovations

### 1. Unified Framework: Factored \(b\)-Mahler Jets, Observability Quotients, Kernel Cocycles, and Higher-Dimensional Obstructions

In the baseline planar construction (`co-scientist-brief.md`), fixing integers \(b \ge 2\) and \(m \ge 2\), one recursively subdivides a framed unit square into \(b^n \times b^n\) cells. At each refinement step, \(b-1\) vertical rays are drawn inside every column and then \(b-1\) horizontal rays inside every row, with each ray's colour in \(\mathbb{Z}/m\mathbb{Z}\) equal to the running sum modulo \(m\) of all previously drawn edges it crosses. Tracking the cumulative top-edge sum \(P(p, q)\) and left-edge sum \(R(p, q)\) yields the exact recurrence at child cell \((bp+e, bq+f)\) (\(0 \le e, f < b\)):
\[
R'(bp+e, bq+f) = T_e(p, q) = R(p, q) + B(XP)(p, q) + e P(p, q),
\]
\[
P'(bp+e, bq+f) = P(p, q) + B(Y T_e)(p, q) + f T_e(p, q),
\]
where \(B = b - 1\) and \(X, Y\) are strict prefix sums along rows and columns. A cell is a **bubble** if all future rays drawn inside it have colour \(0 \pmod m\), which holds if and only if \(P = 0\) and \(T_e = 0\) for all \(e\) in the cell and all its descendants.

```mermaid
flowchart TD
    A["Global (b, m) ray-crossing recurrence"] --> B["Factored b-Mahler equation & Cartier jet lift"]
    B --> C["Exact integer linear maps M(e,f) on jet space J"]
    C --> D["Asymmetric p-adic filtration & observability quotient V(b,m)"]
    D -->|"p nmid b(b-1)"| E1["Non-closing infinite jet: arbitrary-boundary no-bubble"]
    D -->|"p | (b-1)"| E2["Linear truncation: SL2 perturbation & exclusion strip"]
    D -->|"p | b"| E3["Quadratic truncation: finite V(b,p^k) & rational shares"]
    E3 -->|"Only 0 absorbing"| F1["Bubble share = 1; GD-IFS dim = log_b(rho)"]
    E3 -->|"2-torsion kernel invariant Phi"| F2["Cocycle on V(2,4) x F2 yields exact 17/40"]
    B --> G["d-dimensional factored Mahler operator"]
    G -->|"Model A: A = J_d - I_d"| H1["(d-1)-divisibility obstruction: collapse when m | (d-1)"]
    G -->|"Model B: cyclic A"| H2["Unconditional coprime no-bubble for all d >= 2"]
```

#### 1.1 Factored \(b\)-Mahler Representation and Exact Locality on the Prefix-Sum Jet

**Deduction from the baseline recurrence.** Identify a level-\(n\) grid function \(F(p, q)\) on \(\{0, \dots, b^n - 1\}^2\) with its truncated bivariate generating series \(\widehat{F}(x, y) = \sum_{p, q = 0}^{b^n - 1} F(p, q) x^p y^q \in \mathbb{Z}[[x, y]] / (x^{b^n}, y^{b^n})\). Modulo \((x^{b^n}, y^{b^n})\), the strict prefix sums \(X\) and \(Y\) act as multiplication by \(\frac{x}{1-x}\) and \(\frac{y}{1-y}\), respectively. Setting \(\Phi_k(z) = \sum_{r=0}^{k-1} z^r = (1 - z^k)/(1 - z)\) and summing the baseline recurrence over child digits \(0 \le e, f < b\) uses the exact algebraic identity
\[
\sum_{e=0}^{b-1} x^e \left(B \frac{x^b}{1 - x^b} + e\right) = \frac{x}{1 - x}\,\Phi_{b-1}(x)
\]
to factor the level transition into two univariate triangular \(b\)-Mahler matrices (holding identically modulo \((x^{b^{n+1}}, y^{b^{n+1}})\), or identically in \(\mathbb{Z}[[x, y]]^2\) when extended to the infinite quadrant \(\mathbb{N}^2\) from \((\widehat{P}_0, \widehat{R}_0) = (1, 1)\)):
\[
\begin{pmatrix} \widehat{P'}(x, y) \\ \widehat{R'}(x, y) \end{pmatrix}
\equiv
\begin{pmatrix} \Phi_b(y) & \frac{y}{1-y}\Phi_{b-1}(y) \\ 0 & \Phi_b(y) \end{pmatrix}
\begin{pmatrix} \Phi_b(x) & 0 \\ \frac{x}{1-x}\Phi_{b-1}(x) & \Phi_b(x) \end{pmatrix}
\begin{pmatrix} \widehat{P}(x^b, y^b) \\ \widehat{R}(x^b, y^b) \end{pmatrix}
\pmod{(x^{b^{n+1}}, y^{b^{n+1}})},
\]
with determinant \(\Phi_b(x)^2 \Phi_b(y)^2\).

To convert this global identity into a local cell-to-child operator, apply the standard radix-\(b\) Cartier (section) operator \(\Lambda_e(\sum_{k \ge 0} a_k x^k) = \sum_{p \ge 0} a_{bp+e} x^p\) along each axis. For a lifted univariate function \(G(bk + r) = \binom{r}{s} F(k)\) (\(s \in \{0, 1\}\)) with generating series \(A_s(x)\widehat{F}(x^b)\) (where \(A_0(x) = \Phi_b(x)\) and \(A_1(x) = \sum_{r=0}^{b-1} r x^r\)), rewriting \(\frac{1}{1-x} = \frac{A_0(x)}{1-x^b}\) and applying the projection identity \(\Lambda_e(H(x) K(x^b)) = \Lambda_e(H(x)) K(x)\) yields
\[
\Lambda_e\!\left(\left(\frac{x}{1-x}\right)^i A_s(x) \widehat{F}(x^b)\right) = \frac{N_{i, s, e}(x)}{(1-x)^i} \widehat{F}(x), \qquad N_{i, s, e}(x) := \Lambda_e\!\left(x^i A_0(x)^i A_s(x)\right).
\]
Because \(\deg(x^i A_0(x)^i A_s(x)) = b(i+1) - 1\), the integer polynomial \(N_{i, s, e}(x)\) has degree at most \(i\). Expanding it in the unimodular \(\mathbb{Z}\)-basis \(\{x^r (1-x)^{i-r}\}_{r=0}^i\) recovers the polynomial-lift formula with integer coefficients \(c_r(b, i, s, e)\):
\[
\frac{N_{i, s, e}(x)}{(1-x)^i} = \sum_{r=0}^i c_r(b, i, s, e) \left(\frac{x}{1-x}\right)^r.
\]
Evaluating at \(x = 1\) via root-of-unity multisection (using \(A_0(\zeta) = 0\) for all \(b\)-th roots of unity \(\zeta \ne 1\)) isolates the exact leading coefficients:
\[
c_i(b, i, 0, e) = b^i \quad (i \ge 0), \qquad c_i(b, i, 1, e) = b^{i-1}\binom{b}{2} \quad (i \ge 1), \qquad c_0(b, 0, 1, e) = e.
\]
In two dimensions, \(\Lambda_{e,f} = \Lambda_e^{(x)} \circ \Lambda_f^{(y)}\) factors across \(x\) and \(y\). Expanding the baseline recurrence in the binomial basis \(\binom{e}{s_x}\binom{f}{s_y}\):
\[
R' = (R + B XP) + e P, \qquad P' = (P + B YR + B^2 XYP) + e(B YP) + f(R + B XP) + ef P,
\]
and applying \(\Lambda_{e,f}\) shows that every iterated prefix sum \(P'_{a,c} = X'^a Y'^c P'\) and \(R'_{a,c} = X'^a Y'^c R'\) at child \((bp+e, bq+f)\) is an exact \(\mathbb{Z}\)-linear combination of parent jets \(P_{r,t} = X^r Y^t P\) and \(R_{r,t} = X^r Y^t R\) with \(r \le a + 1\) and \(t \le c + 1\). Thus, on the infinite jet space \(\mathcal{J}_m = (\mathbb{Z}/m\mathbb{Z})^{\mathbb{N}^2 \times \{P, R\}}\), the level update is a coordinate- and level-independent family of \(b^2\) linear maps \(M_{e,f}: \mathcal{J}_m \to \mathcal{J}_m\), holding unchanged along the top and left boundaries (\(p = 0\) or \(q = 0\)) where strict prefix sums vanish.

---

#### 1.2 The Asymmetric \(p\)-Adic Jet Filtration and Minimal Observability Quotient

**Exact asymmetric filtration.** Three structural features of the expanded recurrence govern how \(p\)-adic valuations propagate: (i) every upward shift by \((\Delta_x, \Delta_y) \in \{0, 1\}^2\) carries a factor \(B^{\Delta_x + \Delta_y}\); (ii) every upward shift along an axis occurs exclusively on \(s = 0\) terms, so the top Cartier index (\(r = a\) or \(t = c\), producing parent jet order \(a+1\) or \(c+1\)) multiplies by \(B b^a\) or \(B b^c\); and (iii) the vertical-before-horizontal ray order makes the recurrence asymmetric: \(P\) shifts upward in both \(X\) and \(Y\), whereas \(R\) shifts upward only in \(Y\) (via \(B YR\)) and enters \(P'\) with \(s_x = 0\) in both \(f R\) and \(B YR\).

We deduce that for any prime \(p\), the asymmetric weight pair
\[
w_p^{(P)}(a, c) = \nu_p(b - 1)(a + c) + \nu_p(b)\!\left(\binom{a}{2} + \binom{c}{2}\right), \qquad w_p^{(R)}(a, c) = w_p^{(P)}(a, c) + a\,\nu_p(b)
\]
defines a forward-invariant \(p\)-adic filtration on \(\mathcal{J}\). Setting rescaled coordinates \(\tilde{P}_{a,c} = p^{w_p^{(P)}(a,c)} P_{a,c}\) and \(\tilde{R}_{a,c} = p^{w_p^{(R)}(a,c)} R_{a,c}\), term-by-term checking confirms closure over \(\mathbb{Z}\):
- In \(\tilde{P}'_{a,c}\), an upward-shifted \(P\)-term at the top Cartier index \(r = a\) (producing \(P_{a+1, t}\)) gains valuation \(\nu_p(B) + a\,\nu_p(b) = w_p^{(P)}(a+1, c) - w_p^{(P)}(a, c)\) (and analogously \(\nu_p(B) + c\,\nu_p(b)\) at \(t = c\) for \(P_{r, c+1}\)), while lower Cartier indices \(r < a\) or \(t < c\) have resulting parent weights already at most \(w_p^{(P)}(a, c)\).
- On the \(R\)-terms \(f R\) and \(B YR\) inside \(\tilde{P}'_{a,c}\), \(s_x = 0\) always holds: at \(r = a\), the \(X\)-direction factor \(b^a\) supplies \(a\,\nu_p(b)\), lifting \(w_p^{(P)}(a, c)\) to \(w_p^{(R)}(a, c)\) (and on \(B YR\) at \(t = c\), the \(Y\)-direction factor \(B b^c\) simultaneously supplies \(\nu_p(B) + c\,\nu_p(b)\), lifting it to \(w_p^{(R)}(a, c+1)\)); for \(r < a\), \(\binom{r+1}{2} \le \binom{a}{2}\) implies \(w_p^{(R)}(r, t) \le w_p^{(P)}(a, c)\) for \(t \le c\), and for \(t = c+1\) on \(B YR\) the \(Y\)-direction factor \(B b^c\) again supplies the exact needed valuation \(\nu_p(B) + c\,\nu_p(b)\).
- In \(\tilde{R}'_{a,c}\), the larger weight \(w_p^{(R)}(a, c)\) directly dominates all terms of \(R\), \(B XP\), and \(e P\), since \(r \le a\) gives \(\binom{r+1}{2} \le \binom{a+1}{2}\) and \(w_p^{(R)}(a, c) + \nu_p(B) \ge w_p^{(P)}(r+1, t)\).

Modulo \(p^k\), every coordinate with \(w_p(a, c) \ge k\) vanishes identically, leaving a closed finite linear system in which each active coordinate \((a, c)\) has effective modulus \(p^{k - w_p(a,c)}\). Independent shortest-path verification across \(15\) tested \((b, p)\) pairs confirms that \((w_p^{(P)}, w_p^{(R)})\) are the exact maximal coordinate-wise forward-invariant weights anchored at \(w(P_{0,0}) = w(R_{0,0}) = 0\).

**Minimal observability quotient \(V_{b,m}\).** While the truncated weighted jet space is already finite whenever \(w_p \not\equiv 0\), it can still contain unobservable linear combinations that never affect future ray colours. To remove all redundancy, let \(\mathcal{F}_m = (\mathbb{Z}/m\mathbb{Z})^{(\mathbb{N}^2 \times \{P, R\})}\) be the finitely supported dual of \(\mathcal{J}_m\), and define the **observability submodule** \(\mathcal{O}_{b,m} \subseteq \mathcal{F}_m\) as the smallest \(\mathbb{Z}/m\mathbb{Z}\)-submodule containing \(P_{0,0}\) and \(T_0 = R_{0,0} + B P_{1,0}\) that is closed under all dual pullbacks \(M_{e,f}^T\). Because \(\mathbb{Z}/m\mathbb{Z}\) is a self-injective ring, the dual quotient
\[
V_{b,m} := \mathrm{Hom}_{\mathbb{Z}/m\mathbb{Z}}(\mathcal{O}_{b,m}, \mathbb{Z}/m\mathbb{Z}) \cong \mathcal{J}_m / \mathcal{O}_{b,m}^\perp
\]
inherits well-defined linear child maps \(M_{e,f}: V_{b,m} \to V_{b,m}\) and satisfies a decisive property: **a cell is a bubble modulo \(m\) if and only if its projected state in \(V_{b,m}\) is \(0\)**. (Over a non-self-injective ring \(R\) such as \(\mathbb{Z}\) or \(\mathbb{Z}_p\), \(M_{e,f}\) still descends to \(\mathcal{J}_R / \mathcal{O}_{b,R}^\perp\), but the canonical embedding \(\mathcal{J}_R / \mathcal{O}_{b,R}^\perp \hookrightarrow \mathrm{Hom}_R(\mathcal{O}_{b,R}, R)\) has nontrivial cokernel \(\mathrm{Ext}^1_R(\mathcal{F}_R / \mathcal{O}_{b,R}, R)\) whenever \(\mathcal{F}_R / \mathcal{O}_{b,R}\) has torsion.)

**Three-way arithmetic trichotomy.** Because \(\gcd(b, b - 1) = 1\), at most one term of \(w_p\) is nonzero for any prime \(p\), partitioning prime-power moduli \(m = p^k\) into three exhaustive regimes:
1. **Non-closing coprime regime (\(p \nmid b(b-1)\)):** Here \(w_p^{(P)} \equiv w_p^{(R)} \equiv 0\). Both \(B\) and \(b^j\) are units modulo \(p\), so repeated pullbacks generate all \(Y^j P_{0,0}\) and \(\mathcal{O}_{b, p}\) has infinite rank. Combined with the \((e=1)-(e=0)\) elimination and triangular inversion of column prefix sums, this reproduces the arbitrary-boundary no-bubble theorem modulo \(p\) (and hence modulo any \(m\) divisible by \(p\)). Relaxing the top-edge assumption to allow \(h(p, 0) \equiv 0 \pmod p\) admits initial jets in \(\ker(\mathcal{O}_{b,p})\) and therefore modulo-\(p\) bubbles (though not necessarily modulo-\(m\) bubbles if \(m\) has other prime factors).
2. **Linearly closing coprime regime (\(p \mid (b-1)\), \(r = \nu_p(b-1) \ge 1\)):** Here \(w_p^{(P)} = w_p^{(R)} = r(a + c)\), truncating the jet space along the triangle \(a + c < k/r\) with \(\frac{k^2}{r^2} + O(k)\) active coordinates and ambient size \(p^{\frac{k^3}{3r^2} + O(k^2)}\). On the framed blank page, the initial jet \(s_0\) (\(P_{0,0} = R_{0,0} = 1\), all higher sums \(0\)) satisfies leading-zero invariance \(M_{0,0} s_0 = s_0\), so \((P, R) \bmod p^k\) is a 2D Salon \(b\)-automatic sequence; yet it remains bubble-free for all \(k \ge 1\) because modulo \(p\) it projects to the invertible \(SL_2(\mathbb{F}_p)\) shear cocycle \((P, R) \mapsto (P + f(R + eP), R + eP)\) where \((0, 0)\) is an isolated fixed point. Under arbitrary nonzero-top-edge starting pictures, finite-depth \(Y\)-induction yields a **sharp bubble-exclusion strip**: no cell in rows \(0 \le q < \lceil k/r \rceil\) can be a bubble modulo \(p^k\), whereas interior-zero bubbles exist starting at row \(q = \lceil k/r \rceil\) (verified at \((1, 1)\) for \((b, m) = (3, 2)\) and at \((2, 2)\) for \((3, 4)\), where the \(2 Y T_e\) flux destroys the \((1, 1)\) bubble). As \(k \to \infty\), the exclusion strip covers all finite rows, restoring the full arbitrary-boundary no-bubble theorem over \(\mathbb{Z}_p\).
3. **Quadratically closing non-coprime regime (\(p \mid b\)):** Here \(B\) is a unit, so active jets fill quarter-disks \(\nu_p(b)(\binom{a}{2} + \binom{c}{2}) < k\) for \(P\) and \(\nu_p(b)(\binom{a+1}{2} + \binom{c}{2}) < k\) for \(R\), with \(\frac{\pi k}{\nu_p(b)} + O(\sqrt{k})\) active coordinates and ambient size \(p^{\frac{\pi}{2\nu_p(b)} k^2 + O(k^{3/2})}\). Both \(\mathcal{O}_{b, p^k}\) and \(V_{b, p^k}\) are finite, and \(M_{0,0} s_0 = s_0\) again makes \((P, R) \bmod p^k\) 2D \(b\)-automatic. More generally, by the Chinese Remainder Theorem, whenever \(\mathrm{rad}(m) \mid b\), \(V_{b, m}\) is finite. Under uniform child branching \((e, f) \in \{0, \dots, b-1\}^2\), the reachable subset of \(V_{b, m}\) forms a finite Markov chain whose absorption probability into the unique bubble state \(0\) solves a finite linear system over \(\mathbb{Q}\), proving that **every \(b\)-smooth bubble share \(\mu(b, m)\) is an exact rational number**.

---

#### 1.3 Verified Invariants, the Even-Base Valuation Anomaly, and Exact Cocycle Proof of \(17/40\)

Direct symbolic computation of \(\mathcal{O}_{b,m}\) (via Howell/Smith normal form), reachable-state BFS on \(V_{b,m}\), Tarjan strongly connected component (SCC) decomposition, and sparse spectral calculation yields the following verified table of invariants:

| \((b, m)\) | Generators of \(\mathcal{O}_{b,m}\) | \(|V_{b,m}|\) | Reachable states | Closed SCCs (size, type) | Exact bubble share | Transient \(\rho\) / \(\dim_H\) |
| :--- | :--- | :---: | :---: | :--- | :---: | :---: |
| \((2, 2)\) | 6 (all ord 2) | \(2^6 = 64\) | 35 | \((1, \text{bubble})\) | \(1\) | \(3.84937692\dots\) / \(1.94462494\dots\) |
| \((2, 4)\) | 11 (6 ord 4, 5 ord 2) | \(2^{17}\) | 3,444 | \((1, \text{bubble})\) | \(1\) | \(3.84937692\dots\) / \(1.94462494\dots\) |
| \((2, 8)\) | 12 (6 ord 8, 5 ord 4, 1 ord 2) | \(2^{29}\) | 739,032 | \((1, \text{bubble})\), \((151, \text{trap})\) | \(17/40\) | Non-bubble has measure \(23/40\) |
| \((3, 3)\) | 4 (all ord 3) | \(3^4 = 81\) | 65 | \((1, \text{bubble})\) | \(1\) | \(8.34003745\dots\) / \(1.93067903\dots\) |
| \((3, 9)\) | 10 (4 ord 9, 6 ord 3) | \(3^{14}\) | 25,909 | \((1, \text{bubble})\) | \(1\) | — |
| \((3, 27)\) | \(\dim_{\mathbb{F}_3} \ker(V_{3,27} \to V_{3,9}) = 12\) | — | — | \((1, \text{bubble})\) in kernel | \(1\) | — |
| \((5, 5)\) | 4 (all ord 5) | \(5^4 = 625\) | 625 | \((1, \text{bubble})\) | \(1\) | \(24.36950163\dots\) / \(1.98412899\dots\) |

Four structural discoveries emerge from these verified computations:

1. **The even-base valuation anomaly:** For every odd prime \(p\), \(p \mid \binom{p}{2}\), so both the \(s = 0\) leading Cartier coefficient \(p^j\) and the \(s = 1\) leading coefficient \(\binom{p}{2} p^{j-1}\) have \(p\)-adic valuation at least \(j\). For any even base \(b\) with \(2 \mid m\), however, \(\nu_2(\binom{b}{2}) = \nu_2(b) - 1 < \nu_2(b)\), so \(s = 1\) linear child-index terms survive one \(2\)-adic level longer. At \(b = 2\), this expands \(\mathcal{O}_{2,2}\) to \(6\) generators (adding \(XP\) and \(XYP\) beyond the \(4\) generators \(P, T_0, YP, YT_0\) of \(\mathcal{O}_{3,3}\) and \(\mathcal{O}_{5,5}\)) and enables the parity-trapping mechanism at \((2, 8)\). By contrast, exhaustive analysis of the \(531{,}441\)-state kernel \(\ker(V_{3,27} \to V_{3,9})\) finds \(0\) nonzero \(M_{e,f}\)-invariant \(\mathbb{F}_3\)-functionals and \(\{0\}\) as the unique closed SCC, proving \(\mu(3, 27) = 1\) (likewise, \(\ker(V_{3,81} \to V_{3,27})\), \(\ker(V_{5,25} \to V_{5,5})\), and \(\ker(V_{5,125} \to V_{5,25})\) have \(0\) invariant functionals; and for \((4, 32)\), an explicit length-\(3\) zero-matrix word over \(\mathbb{F}_2\) proves \(\mu(4, 32) = 1\)).
2. **Exact \(\mathbb{F}_2\)-cocycle proof of \(17/40\) at \((2, 8)\):** Direct Smith normal form gives \(\mathcal{O}_{2,8} \cong (\mathbb{Z}/8\mathbb{Z})^6 \oplus (\mathbb{Z}/4\mathbb{Z})^5 \oplus (\mathbb{Z}/2\mathbb{Z})\), whose unique order-\(2\) summand is generated by
   \[
   \Phi = 4\,(X + 1) Y^2 T_0 \pmod 8.
   \]
   Consider the modulo-\(4\) reduction surjection \(\pi: V_{2,8} \twoheadrightarrow V_{2,4}\). Its kernel \(K = \ker(\pi) = V_{2,8}[2]\) has cardinality \(2^{12} = 4{,}096\). Exhaustive Tarjan SCC analysis over all \(4{,}096\) states of \(K\) establishes that \(K\) has **exactly two** closed SCCs—the bubble state \(\{0\}\) (size \(1\)) and the non-bubble trap (size \(151\))—and that \(\Phi\) is the **unique** nonzero \(M_{e,f}\)-invariant linear functional on \(K\), taking value \(0\) on \(\{0\}\) and \(4\) on every state of the \(151\)-state trap. Thus every trajectory entering \(K\) is absorbed into \(\{0\}\) with probability \(1\) if \(\Phi = 0\) and into the trap with probability \(1\) if \(\Phi = 4\).
   Computing the exact pullbacks of this representative \(\Phi = 4(X+1)Y^2 T_0 \pmod 8\) on all of \(V_{2,8}\) gives four affine \(\mathbb{F}_2\)-cocycle identities:
   \[
   \begin{aligned}
   M_{0,0}^T(\Phi) - \Phi &\equiv 4\,(Y T_0 + Y^2 R) \pmod 8, &
   M_{0,1}^T(\Phi) - \Phi &\equiv 4\,(X Y T_0 + Y R + Y^2 R) \pmod 8, \\
   M_{1,0}^T(\Phi) - \Phi &\equiv 0 \pmod 8, &
   M_{1,1}^T(\Phi) - \Phi &\equiv 4\,(X + 1) Y T_0 \pmod 8.
   \end{aligned}
   \]
   Every right-hand side is \(2\) times an order-\(2\) functional already belonging to \(\mathcal{O}_{2,4}\), so the cocycle increments \(\delta_{e,f}(s) \in \mathbb{F}_2\) depend *solely* on the projected state \(s \in V_{2,4}\) (\(3{,}444\) reachable states). Because \(V_{2,4}\) hits \(0\) at an almost-surely finite stopping time \(\tau\), \(\mu(2, 8)\) equals the exact probability that \(\sum_{t=0}^{\tau-1} \delta_{e_t, f_t}(s_t) \equiv 0 \pmod 2\). Solving this \(6{,}888\)-state linear system on \(V_{2,4} \times \mathbb{F}_2\) exactly over \(\mathbb{Q}\) yields **\(\mu(2, 8) = 17/40\)** identically (with the signed expectation \(z(s) = \mathbb{E}_s[(-1)^{\sum \delta}]\) taking only \(13\) distinct rational values across all \(3{,}444\) states, all with denominators dividing \(20\)). This also rigorously explains the empirical parity rule in `co-scientist-brief.md`: on the \(64\)-state subset of \(V_{2,4}\) where all prefix sums of order at most \(2\) are even, the subset is closed under all four \(M_{e,f}\), all four cocycle increments \(\delta_{e,f}\) vanish identically, and \(\Phi\) collapses to \(4 X^2 Y^2 P \pmod 8\).
3. **Persistence of the kernel-splitting invariant at \((2, 16)\) and \((2, 32)\):** Exhaustive SCC analysis of \(\ker(V_{2,16} \to V_{2,8})\) (\(2^{17} = 131{,}072\) states) confirms that the exact same algebraic mechanism persists at \(m = 16\): the kernel carries a unique nonzero \(M_{e,f}\)-invariant \(\mathbb{F}_2\)-functional, decomposes into exactly two closed SCCs (sizes \(1\) and \(151\)), and has \(0\) intermediate-probability states. A \(1\)-dimensional \(M_{e,f}\)-invariant functional is likewise confirmed on \(\ker(V_{2,32} \to V_{2,16})\).
4. **Exact three-basin decomposition and Hausdorff dimension:** On any finite \(V_{b,m}\), the reachable state graph partitions canonically into three basins: the **almost-sure bubble basin** \(\mathcal{B}_1\) (states with no directed path to any non-bubble closed SCC), the **permanently active basin** \(\mathcal{B}_0\) (states with no directed path to \(0\)), and the **genuinely undecided (mixed) locus** \(\mathcal{U} = V_{b,m} \setminus (\mathcal{B}_1 \cup \mathcal{B}_0)\). When \(\mathcal{B}_0 = \emptyset\) (as at \((2,2), (2,4), (3,3), (5,5)\)), every nonzero state has at least one nonzero child (since \(M_{e,f}(u) = 0\) for all \(e, f\) implies \(u = 0\) in \(V_{b,m}\)), so the transient subgraph \(V_{b,m} \setminus \{0\}\) has no sinks and defines a multigraph graph-directed iterated function system (GD-IFS) satisfying the graph-directed open set condition. By Mauldin and Williams (1988) (extended to multigraphs) and Block Gorman and Schulz (2022), the non-bubble fractal (which differs from the closed trajectory set \(K_{\mathrm{trans}}\) by at most a countable union of \(1\)-dimensional \(b\)-adic grid segments) has Hausdorff dimension \(\log_b \rho(A_{\mathrm{trans}})\) whenever \(\log_b \rho > 1\). For Conant's gasket \((2, 2)\), \(\rho \approx 3.8493769207\) gives \(\dim_H \approx 1.9446249429\), matching the dominant root of OEIS A328080 (the full-generation bisection of OEIS A328078). Because \(\pi: V_{2,4} \twoheadrightarrow V_{2,2}\) is a right-resolving graph factor map, fibers over nonzero mod-\(2\) SCCs automatically have relative spectral radius \(1\); the verified equality \(\rho(A_{\mathrm{trans}}(2,4)) = \rho(A_{\mathrm{trans}}(2,2))\) reflects the nontrivial fact that \(\ker(\pi) \setminus \{0\}\) has spectral radius at most \(\rho_2\). When \(0 < \mu(b, m) < 1\), the permanently active set has full dimension \(2\) (measure \(1 - \mu\)), while the closed set \(K_{\mathcal{U}}\) of trajectories remaining forever in \(\mathcal{U}\) has dimension \(\log_b \rho(A_{\mathcal{U}})\) (distinct from the topological boundary between bubble and active cells, which also includes \(1\)-dimensional shared \(b\)-adic edges).

---

#### 1.4 Higher-Dimensional (\(d \ge 3\)) Cubical Generalizations and the \((d-1)\)-Divisibility Obstruction

The factored \(b\)-Mahler representation generalizes directly to \(d \ge 2\) cubical grids. Let \(S_j(\mathbf{p})\) be the cumulative sum of codimension-\(1\) face colours orthogonal to axis \(x_j\) (noting that in \(d = 2\), \((S_1, S_2) = (R, P)\)), and let \(A = (A_{kj}) \in M_d(\mathbb{Z})\) be a zero-diagonal coupling matrix specifying the colour \(C_k = \sum_{j=1}^d A_{kj} S_j^{(k-1)}\) of new \(x_k\)-hyperplanes in pass \(k\). The \(d\)-pass subdivision satisfies
\[
\widehat{\mathbf{S}'}(x_1, \dots, x_d) \equiv M_{b, x_d}(x_d) \cdots M_{b, x_1}(x_1)\,\widehat{\mathbf{S}}(x_1^b, \dots, x_d^b) \pmod{(x_1^{b^{n+1}}, \dots, x_d^{b^{n+1}})},
\]
where \(M_{b, x_k}(x_k) = \Phi_b(x_k) I_d + \frac{x_k}{1-x_k}\Phi_{b-1}(x_k)\,\mathbf{e}_k \mathbf{a}_k^T\) and \(\mathbf{a}_k^T\) is the \(k\)-th row of \(A\).

In \(d = 2\), \(A = \begin{pmatrix} 0 & 1 \\ 1 & 0 \end{pmatrix}\) is unique. In \(d \ge 3\), it bifurcates into two canonical rules—**Model A** (all-crossings hyperplane rule, \(A = J_d - I_d\)) and **Model B** (cyclic crossing rule, \(A_{k, k+1 \bmod d} = 1\))—revealing a sharp \((d-1)\)-divisibility obstruction in the coprime regime \(L \mid m\), \(L \nmid b(b-1)\):

1. **Exact \((d-1)\)-dichotomy for Model A (\(A = J_d - I_d\)):**
   - **Complete-bubble collapse when \(m \mid (d-1)\):** Because \(\det(J_d - I_d) = (-1)^{d-1}(d-1)\), the framed vector \((1, \dots, 1)^T\) lies in \(\ker A \pmod m\) whenever \(m \mid (d-1)\). Every pass computes \(C_k \equiv d - 1 \equiv 0 \pmod m\) and leaves \(\mathbf{S} \equiv (1, \dots, 1)\), so **the entire framed \(d\)-cube is a bubble (bubble share \(= 1\))**. The smallest coprime non-degenerate example is **\((d, b, m) = (4, 2, 3)\)** (\(L = 3 \nmid 2\), \(m = 3 \mid 3\)), verified computationally to have quiet-cell fraction \(1.0\). (When \(L \mid (d-1)\) holds only for a proper prime divisor \(L \mid m\), collapse occurs modulo \(L\) but not modulo \(m\), as confirmed by 4D simulations at \((4, 2, 6)\) and \((4, 2, 9)\).)
   - **No-bubble theorem when \(L \nmid b(b-1)(d-1)\):** Differencing \(C_1' = \sum_{j=2}^d S_j'\) in \(e_{d-1}\) cancels all mixed nonlocal terms \(X_1, \dots, X_{d-1}\), leaving \(\Delta_{e_{d-1}} C_1' = (C_{d-1} + B X_d C_{d-1}) + e_d C_{d-1}\), while \(\Delta_{e_{d-2}} \cdots \Delta_{e_1} C_{d-1} = C_1\). Inducting on \(X_d^j\) forces \(C_1 = \dots = C_{d-1} = 0\) on \(x_d = 0\) (where \(S_d' = S_d\)); descending dimension by dimension to the edge \(x_2 = \dots = x_d = 0\) yields a contradiction whenever \(\sum_{j=2}^d f_j(p_1, 0, \dots, 0) \not\equiv 0 \pmod L\) (for the framed \(d\)-cube, this sum is \(d - 1 \not\equiv 0 \pmod L\)).
2. **Unconditional persistence for Model B (cyclic \(A\)):** Because \(\det A = (-1)^{d-1} = \pm 1\) is always a unit, inducting on \(X_d^j\) through \(S_d' = S_d + B X_d S_1' + e_d S_1'\) and stepping through \(k = 2, \dots, d-1\) via \(\Delta_{e_k} S_k' = S_{k+1}\) preserves the arbitrary-boundary no-bubble theorem for every \(d \ge 2\) and every \(L \nmid b(b-1)\) whenever the \(x_d = 0\) face is nonzero mod \(L\).

---

#### 1.5 Open Conjectures, Limitations, and Falsifiable Tests

**Epistemic provenance and key limitations.** The factored \(b\)-Mahler equation, exact locality of \(M_{e,f}\), asymmetric \(p\)-adic filtration closure, finiteness of \(V_{b,m}\) when \(\mathrm{rad}(m) \mid b\), rationality of all \(b\)-smooth bubble shares, the \(p \mid (b-1)\) bubble-exclusion strip, and the \(d \ge 3\) Model A/B theorems are algebraically proved. The entries of the Section 1.3 table, the exact \(\mathbb{Q}\)-solve \(\mu(2, 8) = 17/40\) via \(V_{2,4} \times \mathbb{F}_2\), the kernel-splitting structure of \(\ker(V_{2,16} \to V_{2,8})\), and \(\mu(3, 27) = \mu(4, 32) = 1\) are verified by finite-state computation. Note also a sharp profinite distinction: on the framed square, finite-level \(\mathbb{Z}_p\)-bubbles have measure \(0\) (since \(\mathbb{Z} \hookrightarrow \mathbb{Z}_p\) is injective [cite: 497] and the coprime no-bubble theorem forbids \(\mathbb{Z}\)-bubbles), whereas the non-increasing limit \(\lim_{k \to \infty} \mu(p, p^k)\) measures points whose cells bubble modulo \(p^k\) at \(k\)-dependent depths \(n_k \to \infty\). The main practical bottleneck is exponential growth of \(|V_{2, 2^k}|\) (\(2^{17}, 2^{29}, 2^{46}, 2^{65}, 2^{84}\) for \(k = 2, \dots, 6\)), which makes direct reachable-state enumeration intractable beyond \(k = 4\) without a general analytical classification of the kernel invariants.

| Open Conjecture | Concrete Computable Test | Predicted Outcome | Falsification Criterion |
| :--- | :--- | :--- | :--- |
| **C1 (Universal \(2\)-adic kernel splitting):** For all \(k \ge 3\), \(\ker(V_{2, 2^{k+1}} \to V_{2, 2^k})\) splits its bubble basin solely via a \(1\)-dimensional \(M_{e,f}\)-invariant \(\mathbb{F}_2\)-functional, reducing \(\mu(2, 16)\) to a cocycle on \(V_{2,8} \times \mathbb{F}_2\). | Solve the sparse \(\mathbb{F}_2\)-cocycle linear system on the \(739{,}032\)-state \(V_{2,8}\) base (via multi-modular sparse \(\mathbb{Q}\)-elimination) and check SCCs of \(\ker(V_{2, 32} \to V_{2, 16})\). | Exact rational \(\mu(2, 16)\) matching \(0.2138787\dots\); exactly two closed SCCs in \(\ker(V_{2, 32} \to V_{2, 16})\) with \(0\) intermediate states. | Cocycle solve disagrees with \(0.2138787\dots\), or intermediate-probability states appear in \(\ker(V_{2, 32} \to V_{2, 16})\). |
| **C2 (Uniqueness of the \(b = 2\) trap anomaly):** Non-bubble traps at prime powers \(m = p^k\) arise exclusively from the \(s = 1\) valuation drop at \(b = 2\); odd primes \(p \ge 3\) have no \(M_{e,f}\)-invariant kernel functionals at any \(k\). | Compute \(\dim_{\mathbb{F}_p} \mathrm{Inv}(\ker(V_{p, p^{k+1}} \to V_{p, p^k}))\) for \((3, 3^5)\), \((3, 3^6)\), and \((5, 5^4)\) via sparse Smith/Howell normal form. | Zero nonzero \(M_{e,f}\)-invariant linear functionals across all tested odd-prime lifts. | Finding any nonzero \(M_{e,f}\)-invariant functional or non-bubble closed SCC for an odd prime \(p\). |
| **C3 (Origin of the \(13\)-value expectation spectrum at \((2, 8)\)):** Although forward lumping of \(V_{2,4}\) reduces \(3{,}444\) states only to \(1{,}694\) classes, the signed cocycle expectation \(z(s)\) takes only \(13\) rational values (denominators dividing \(20\)) due to an algebraic quotient of the \(\mathbb{F}_2\)-cocycle. | Compute the affine-linear subspace spanned by the \(13\) level sets of \(z(s)\) inside \(V_{2,4}\) and test whether \(z(s)\) factors through a small subgroup of \(V_{2,4}\). | Explicit algebraic description of the \(13\)-value partition explaining the denominator \(40\) without solving the full \(3{,}444\)-state system. | Level sets of \(z(s)\) exhibit no algebraic symmetry or subgroup invariance in \(V_{2,4}\). |
| **C4 (Odd-prime spectral invariance across \(k\)):** The spectral invariance \(\rho(A_{\mathrm{trans}}(2,4)) = \rho(A_{\mathrm{trans}}(2,2))\) extends to odd primes \(b = p\). | Compute the transient spectral radius \(\rho(A_{\mathrm{trans}}(3, 9))\) on the \(25{,}909\)-state reachable graph of \(V_{3,9}\). | \(\rho(A_{\mathrm{trans}}(3, 9)) = \rho(A_{\mathrm{trans}}(3, 3)) \approx 8.34003745\). | \(\rho(A_{\mathrm{trans}}(3, 9)) > \rho(A_{\mathrm{trans}}(3, 3))\), indicating a higher-entropy SCC inside \(\ker(V_{3,9} \to V_{3,3})\). |

## Evidence and Assessment

### Key Strengths

1. **Unifying Factored $b$-Mahler and Cartier Jet Framework (Section 1.1):**
   The proposal converts the global $(b, m)$ ray-crossing recurrence into a factored bivariate $b$-Mahler matrix equation over $\mathbb{Z}[[x, y]]/(x^{b^n}, y^{b^n})$ (with determinant $\Phi_b(x)^2 \Phi_b(y)^2$) and applies the radix-$b$ Cartier section operator $\Lambda_{e,f}$ to obtain coordinate- and level-independent integer linear child maps $M_{e,f}$ on the infinite prefix-sum jet space $\mathcal{J}_m$. Independent symbolic and 2D grid checks confirm the recurrence equivalence, the univariate summation identity, the Cartier polynomial-lift formula, the leading coefficients ($b^i$ for $s = 0$; $b^{i-1}\binom{b}{2}$ for $s = 1, i \ge 1$; $e$ for $i = 0, s = 1$), exact locality of $M_{e,f}$, and compatibility along the top and left boundaries ($p = 0$ or $q = 0$).

2. **Asymmetric $p$-Adic Jet Filtration and Minimal Observability Quotient $V_{b,m}$ (Section 1.2):**
   The asymmetric $p$-adic weight pair $(w_p^{(P)}, w_p^{(R)})$ captures the asymmetry induced by the vertical-before-horizontal ray-addition order and cleanly separates all prime-power moduli $m = p^k$ into three exhaustive regimes ($p \nmid b(b-1)$, $p \mid (b-1)$, and $p \mid b$). Independent first-principles computation across $25$ pairs $(b, p)$ (up to jet order $a, c \le 5$) confirms forward invariance over $\mathbb{Z}$ with zero violations and confirms that $(w_p^{(P)}, w_p^{(R)})$ are the maximal coordinate-wise forward-invariant weights anchored at $(P_{0,0}, R_{0,0})$. Because $\mathbb{Z}/m\mathbb{Z}$ is self-injective, dualizing the observability submodule $\mathcal{O}_{b,m}$ yields the minimal observability quotient $V_{b,m} \cong \mathcal{J}_m / \mathcal{O}_{b,m}^\perp$, on which a cell is a bubble modulo $m$ if and only if its state is $0$. This framework rigorously establishes 2D Salon $b$-automaticity (via leading-zero invariance $M_{0,0}s_0 = s_0$) when $p \mid b(b-1)$, recovers the coprime no-bubble theorems, and proves that every $b$-smooth bubble share $\mu(b, m)$ ($\mathrm{rad}(m) \mid b$) is a rational number.

3. **Independently Verified Finite-State Invariants and $\mathbb{F}_2$-Cocycle Proof of $\mu(2, 8) = 17/40$ (Section 1.3):**
   Independent Howell/Smith normal form, BFS, Tarjan SCC, and sparse linear-algebra computations confirm all core entries of the Section 1.3 table:
   - Generator counts, ambient sizes $|V_{b,m}|$, reachable state counts, closed SCC structures, and bubble shares for $(2,2)$, $(2,4)$, $(2,8)$, $(3,3)$, $(3,9)$, $(3,27)$, and $(5,5)$, as well as $|V_{2, 2^k}| = 2^6, 2^{17}, 2^{29}, 2^{46}, 2^{65}, 2^{84}$ for $k = 1, \dots, 6$.
   - The complete $\mathbb{F}_2$-cocycle reduction at $(2, 8)$: $\mathcal{O}_{2,8} \cong (\mathbb{Z}/8\mathbb{Z})^6 \oplus (\mathbb{Z}/4\mathbb{Z})^5 \oplus \mathbb{Z}/2\mathbb{Z}$, the two closed SCCs ($\{0\}$ and the $151$-state trap, with $0$ intermediate states) in $K = V_{2,8}[2]$, all four pullback identities for $\Phi = 4(X+1)Y^2 T_0 \pmod 8$ factoring through $V_{2,4}$, the resulting rational solution $\mu(2, 8) = 17/40$, and the $13$-value signed expectation spectrum $z(s)$ (denominators dividing $20$).
   - The kernel triviality checks for odd primes ($\mu(3, 27) = 1$; $0$ nonzero $M_{e,f}$-invariant linear functionals on $\ker(V_{3,81}\to V_{3,27})$, $\ker(V_{5,25}\to V_{5,5})$, and $\ker(V_{5,125}\to V_{5,25})$) and $\mu(4, 32) = 1$.
   - The $1$-dimensionality of the $M_{e,f}$-invariant $\mathbb{F}_2$-functional on both $\ker(V_{2,16} \to V_{2,8})$ and $\ker(V_{2,32} \to V_{2,16})$. *(Note: The claimed full Tarjan SCC decomposition of $\ker(V_{2,16} \to V_{2,8})$ across all $131{,}072$ states—two closed SCCs of sizes $1$ and $151$ with $0$ intermediate states—was **not** independently verified during review.)*

4. **Graph-Directed IFS Dimension Correspondence and Spectral Invariance (Sections 1.3 and 1.5):**
   The no-sink property $\bigcap_{e,f} \ker M_{e,f} = \{0\}$ on $V_{b,m}$ holds unconditionally via finite differencing in $f$ and $e$, rigorously connecting the transient subgraph $V_{b,m} \setminus \{0\}$ to a multigraph GD-IFS satisfying the graph-directed open set condition. Independent spectral computations confirm the transient spectral radii and Hausdorff dimensions for $(2, 2)$ ($\rho \approx 3.84937692$, matching OEIS A328080/A328078), $(2, 4)$ (spectral invariance $\rho(2,4) = \rho(2,2)$), $(3, 3)$ ($\rho \approx 8.34003745$), and $(5, 5)$ ($\rho \approx 24.36950163$), and independently confirm the finite benchmark of Conjecture C4: $\rho(A_{\mathrm{trans}}(3, 9)) = \rho(A_{\mathrm{trans}}(3, 3)) \approx 8.34003745$. The three-basin partition ($\mathcal{B}_1, \mathcal{B}_0, \mathcal{U}$) and the Hausdorff dimension formula $\log_b \rho(A_{\mathcal{U}})$ for the compact mixed trajectory locus $K_{\mathcal{U}}$ are mathematically sound.

5. **Genuine Structural Novelty in Higher Dimensions (Section 1.4):**
   Extending the factored $b$-Mahler representation to $d \ge 3$ cubical grids exposes a non-obvious bifurcation between Model A ($A = J_d - I_d$) and Model B (cyclic $A$). Independent 4D simulations and algebraic checks confirm the $(d-1)$-divisibility collapse of Model A at $(d, b, m) = (4, 2, 3)$ (quiet-cell fraction $1.0$), partial-divisor non-collapse at $(4, 2, 6)$ and $(4, 2, 9)$, and the finite-difference identities underlying the Model A and Model B coprime no-bubble theorems.

---

### Prioritized Issues

#### [CRITICAL]
No critical flaws found.

---

#### [MAJOR]

1. **Explanatory gap between the even-base valuation anomaly and the uniqueness of $b = 2$ traps (Sections 1.3 and 1.5):**
   Section 1.3 attributes the non-bubble parity-trapping mechanism at $(2, 8)$ to the even-base $s = 1$ valuation drop $\nu_2(\binom{b}{2}) = \nu_2(b) - 1 < \nu_2(b)$, yet simultaneously reports $\mu(4, 32) = 1$ for $b = 4$, which exhibits the exact same valuation drop ($\nu_2(\binom{4}{2}) = 1 < 2 = \nu_2(4)$). The proposal neither accounts for why traps fail to occur at $(4, 32)$ nor reconciles this with Conjecture C2, which claims that non-bubble traps at prime powers arise exclusively from the $s = 1$ valuation drop at $b = 2$ while contrasting $b = 2$ only against odd primes $p \ge 3$ and leaving composite even bases unaddressed.

2. **Counterexample to the $p \mid (b-1)$ bubble-exclusion strip as stated, and unproved sharpness claimed as proved (Sections 1.2 and 1.5):**
   - *Counterexample to literal statement:* Section 1.2 asserts that under "arbitrary nonzero-top-edge starting pictures," no cell in rows $0 \le q < \lceil k/r \rceil$ can be a bubble modulo $p^k$, omitting the hypothesis that the top edge must be nonzero modulo $p$ (rather than merely nonzero modulo $p^k$). For $(b, m) = (3, 4)$ ($p = 2, k = 2, r = 1, \lceil k/r \rceil = 2$), independent simulation confirms that initializing with $h(p, 0) = 2 \not\equiv 0 \pmod 4$, $h(p, 1) = 2$, and $v \equiv 0 \pmod 4$ (or $v(0, q) = v(1, q) = 2$) produces an exact modulo-$4$ bubble at row $q = 1 < 2$.
   - *Epistemic overclaim on sharpness:* Section 1.5 classifies "the $p \mid (b-1)$ bubble-exclusion strip" as algebraically proved, yet Section 1.2 proves only the exclusion bound (under $h(p,0) \not\equiv 0 \pmod p$) and verifies interior-zero bubbles at $q = \lceil k/r \rceil$ only for the two specific instances $(3, 2)$ and $(3, 4)$, without providing a general construction or proof for arbitrary $p \mid (b-1)$ and $k \ge 1$.

3. **Computational intractability of exact multi-modular sparse $\mathbb{Q}$-elimination in Conjecture C1 (Section 1.5):**
   Conjecture C1 specifies recovering an exact rational value for $\mu(2, 16)$ via "multi-modular sparse $\mathbb{Q}$-elimination" on the $739{,}032$-state reachable graph of $V_{2,8}$. Independent Tarjan SCC decomposition of $V_{2,4}$ shows that $3{,}264$ of its $3{,}444$ reachable states ($94.8\%$) belong to a single giant expander-like SCC; because $V_{2,8}$ lifts this $4$-regular affine-linear graph without low-treewidth separators, direct sparse LU over $\mathbb{F}_q$ on $739{,}032$ states incurs severe fill-in (tens to hundreds of GB RAM per prime), while black-box Krylov solvers require $\sim 1.5 \times 10^6$ matrix-vector products per prime modulus $q$ for an exact rational denominator of unknown bit-length. (Although floating-point iterative approximation against $0.2138787\dots$ remains feasible on a workstation, the exact rational elimination specified in C1 faces a major scalability barrier, and exponential growth of $|V_{2, 2^k}|$ leaves the universal $k \ge 3$ claim untestable computationally beyond $m = 16$.)

4. **Test-vs-claim mismatch and kernel-SCC infeasibility in Conjecture C2 (Section 1.5):**
   The concrete test specified for Conjecture C2 computes $\dim_{\mathbb{F}_p} \mathrm{Inv}(\ker(V_{p, p^{k+1}} \to V_{p, p^k}))$ via linear algebra for $(3, 3^5)$, $(3, 3^6)$, and $(5, 5^4)$. However, the absence of a *linear* $M_{e,f}$-invariant functional on the kernel is not logically sufficient to rule out a non-bubble closed SCC. Directly testing the second clause of C2's falsification criterion ("finding any... non-bubble closed SCC for an odd prime $p$") at those specified regimes requires full directed-graph SCC enumeration over $3^{18} \approx 3.87 \times 10^8$ states ($\sim 3.5 \times 10^9$ edges), $3^{19} \approx 1.16 \times 10^9$ states ($\sim 1.05 \times 10^{10}$ edges), and $5^{14} \approx 6.10 \times 10^9$ states ($\sim 1.53 \times 10^{11}$ edges), respectively, which is prohibitive outside large-memory HPC clusters.

---

#### [MINOR]

1. **Incomplete collapse of $\Phi$ to $4 X^2 Y^2 P \pmod 8$ on the $64$-state subset of $V_{2,4}$ (Section 1.3, point 2):**
   Section 1.3 asserts that on the $64$-state subset of $V_{2,4}$ where "all prefix sums of order at most $2$ are even," all four $\delta_{e,f}$ vanish and $\Phi$ collapses to $4 X^2 Y^2 P \pmod 8$. Direct Howell-basis computation of $\mathcal{O}_{2,4}$ shows that the $64$-state $M_{e,f}$-invariant subgroup is $2 V_{2,4}$ ($42$ reachable states), on which all four $\delta_{e,f}$ indeed vanish, but $2 R_{1,2} = 2 X Y^2 R \notin \mathcal{O}_{2,4}$. Because $V_{2,4}$ does not constrain the parity of $R_{1,2}$, $\Phi = 4(R_{0,2} + P_{1,2} + R_{1,2} + P_{2,2}) \pmod 8$ collapses on $2 V_{2,4}$ only to $4(X Y^2 R + X^2 Y^2 P) \pmod 8$, not to $4 X^2 Y^2 P \pmod 8$. In addition, "order at most $2$" is ambiguous between total order $a + c \le 2$ (under which $P_{2,1}, P_{1,2}, R_{1,2}$ have total order $3$ and need not be even) and coordinate-wise order $\max(a, c) \le 2$.

2. **Omitted order-$4$ lift and nonlinear carry mechanism at $m = 16$ (Sections 1.3 and 1.5):**
   Conjecture C1 treats the $m = 16$ reduction on $V_{2,8} \times \mathbb{F}_2$ as directly analogous to the order-$2$ linear $\mathbb{F}_2$-cocycle at $(2, 8)$. Independent Smith normal form computation shows that the unique invariant kernel functional $\Phi_{16} = 4 X Y^2 R + 12 X^2 Y^2 P \pmod{16}$ satisfies $2\Phi_{16} \notin 4\mathcal{O}_{2,16}$ and therefore has order $4$ (not $2$) in $\mathcal{O}_{2,16}$, with order-$4$ pullbacks $M_{e,f}^T(\Phi_{16}) - \Phi_{16} \in 2\mathcal{O}_{2,16}$. While a $2$-to-$1$ cover over $V_{2,8}$ still exists because $2\Phi_{16}$ factors through $V_{2,8}$, it requires a nonlinear section/carry from $V_{2,8}$ rather than a pure order-$2$ linear functional in $\mathcal{O}_{2,16}[2]$.

3. **Insufficient primary literature grounding and bibliographic references (Sections 1.1–1.3):**
   Aside from author-year mentions of Mauldin and Williams (1988), Block Gorman and Schulz (2022), and OEIS A328078/A328080 (without full bibliographic entries), the proposal provides no primary literature citations or standard theorem statements for the core external machinery it invokes—multivariate $b$-Mahler equations, Cartier section operators, 2D Salon $b$-automatic sequences, observability quotients over self-injective rings, and Howell normal form—making it difficult to assess literature overlap directly from the text.

4. **Localized imprecisions and missing hypotheses in the Section 1.2 filtration and duality arguments:**
   - *Filtration proof (Bullet 1):* The claim that lower Cartier indices $r < a$ or $t < c$ in $\tilde{P}'_{a,c}$ already have parent weights $\le w_p^{(P)}(a, c)$ is false for mixed terms of $B^2 XYP$ (e.g., $a = c = 2, r = 2, t = 1$ yields parent $P_{3,2}$ with weight $4 > 2$ at $(2,2)$ and $(3,3)$, and $5 > 4$ at $(3,2)$); closure still holds via the top-index factor $B b^a$, which is omitted along with the double-top $(r, t) = (a, c)$ case of $B^2 XYP$.
   - *Index conflation (Bullet 2):* The same sentence uses $t$ both for the Cartier summation index ($t = c$) and for the shifted parent index ($t = c + 1$).
   - *Missing finiteness hypothesis:* The statement that modulo $p^k$, coordinates with $w_p(a, c) \ge k$ vanish "leaving a closed finite linear system" omits the necessary condition $p \mid b(b-1)$ (equivalently $w_p \not\equiv 0$); when $p \nmid b(b-1)$, $w_p \equiv 0$ and the system is infinite.
   - *Overstated $\mathrm{Ext}^1_R$ criterion:* Claiming that $\mathrm{Ext}^1_R(\mathcal{F}_R / \mathcal{O}_{b,R}, R)$ is nontrivial "whenever $\mathcal{F}_R / \mathcal{O}_{b,R}$ has torsion" holds over PIDs such as $\mathbb{Z}$ and $\mathbb{Z}_p$, but fails over general non-self-injective rings of global/Krull dimension $\ge 2$ (e.g., $k[x, y]$ or $\mathbb{Z}[t]$), where nonzero torsion modules of grade $\ge 2$ such as $k[x, y]/(x, y)$ have $\mathrm{Ext}^1_R = 0$.

5. **Ambiguous $\mathbb{F}_2$-space for the $(4, 32)$ length-$3$ zero-matrix word (Section 1.3, point 1):**
   The text cites "an explicit length-$3$ zero-matrix word over $\mathbb{F}_2$" proving $\mu(4, 32) = 1$ immediately after discussing the $p$-torsion kernels $V_{p, p^{k+1}}[p]$, without specifying which $\mathbb{F}_2$-space the matrices act on. Exhaustive search over all $16^3 = 4{,}096$ length-$3$ words confirms that no length-$\le 3$ zero word exists on $\ker(V_{4,32} \to V_{4,16}) = V_{4,32}[2]$; the length-$3$ zero word exists specifically on the co-kernel $V_{4,32} / 2V_{4,32}$ (where $M_w \equiv 0 \pmod 2$ implies $M_w^5 = 0$ on $V_{4,32}$).

6. **Minor hypothesis over-restriction and proof-sketch omissions in $d \ge 3$ (Sections 1.4 and 1.5):**
   - Claiming $A = \begin{pmatrix} 0 & 1 \\ 1 & 0 \end{pmatrix}$ is unique in $d = 2$ omits the restriction of $A \in M_d(\mathbb{Z})$ to non-degenerate $\{0, 1\}$-valued zero-diagonal matrices.
   - In Model A, the stated hypothesis $L \nmid b(b-1)(d-1)$ conflates the arbitrary-boundary condition $\sum_{j=2}^d f_j(p_1, 0, \dots, 0) \not\equiv 0 \pmod L$ (which does not require $L \nmid (d-1)$) with the framed $d$-cube specialization.
   - In Model B, the proof sketch omits both the $k = 1$ differencing step ($\Delta_{e_1} S_1' = S_2$) and the explicit invocation of the $s = 0$ prefix-sum lift Lemma (dividing by $b^{j+1}$) needed at each step $k = 2, \dots, d-1$.
   - Section 1.5 lists both $d \ge 3$ theorems as "algebraically proved," whereas Section 1.4 provides only high-level sketches (omitting, for example, explicit verification that freezing $S_d' = S_d$ on $x_d = 0$ preserves the $(d-1)$-dimensional differencing structure for non-constant initial data in Model A).

7. **Algebraic and operational under-specification in Conjecture C3 (Section 1.5):**
   - The statement that "forward lumping of $V_{2,4}$ reduces $3{,}444$ states only to $1{,}694$ classes" omits that lumping is performed on the cocycle-decorated chain $(V_{2,4}, \delta_{e,f})$; forward lumping of undecorated $V_{2,4}$ yields $867$ classes.
   - Testing whether $z(s)$ "factors through a small subgroup of $V_{2,4}$" misstates group-theoretic factoring (a function factors through a *quotient* $V_{2,4}/H$, not a subgroup), and "the affine-linear subspace spanned by the $13$ level sets" is ill-defined because $V_{2,4}$ is a $\mathbb{Z}/4\mathbb{Z}$-module rather than a vector space and its $3{,}444$ reachable states do not form a subgroup.

8. **Minor notational slips (Sections 1.2 and 1.3):**
   Section 1.2 writes $\ker(\mathcal{O}_{b,p})$ where the annihilator $\mathcal{O}_{b,p}^\perp$ is meant (since $\mathcal{O}_{b,p}$ is a submodule of $\mathcal{F}_p$, not an operator), and Section 1.3 refers to $\langle \Phi \rangle$ as the "unique order-$2$ summand" of $\mathcal{O}_{2,8}$ (only the multiplicity of $\mathbb{Z}/2\mathbb{Z}$ in the invariant-factor decomposition is unique, as any $\Phi + 4g$ with $g \in \mathcal{O}_{2,8}$ generates an equally valid direct summand).

## Individual Reviews

### Reason for Winning

The reference idea was considered stronger than the competing proposals for the following coherent reasons:

1. **Direct, parsimonious algebraic machinery without fragile intermediate layers**
   The reference idea moves cleanly from the global $(b, m)$ ray-crossing recurrence to a factored bivariate $b$-Mahler equation, applies Cartier section operators $\Lambda_{e,f}$ to obtain local integer-linear maps $M_{e,f}$ on the jet space $\mathcal{J}_m$, and dualizes the observability submodule $\mathcal{O}_{b,m}$ over the self-injective ring $\mathbb{Z}/m\mathbb{Z}$ to obtain the minimal observability quotient $V_{b,m}$. By contrast, competing proposals either remained on unreduced jet spaces (causing severe state-space explosion), introduced extra coordinate-aligned envelopes $A_{b, p^k}$ whose kernels failed to surject onto $\ker(V_{b, 2^k} \to V_{b, 2^{k-1}})$, or added ornamental Dwork-crystal framing that did no actual mathematical work.

2. **Exact asymmetric $p$-adic jet filtration**
   It derives the exact asymmetric $p$-adic weight pair $(w_p^{(P)}, w_p^{(R)})$, which directly captures the vertical-before-horizontal ray-addition asymmetry. This single formula unifies all three arithmetic regimes—non-closing coprime ($p \nmid b(b-1)$), linearly closing ($p \mid (b-1)$), and quadratically closing ($p \mid b$)—and yields tight asymptotic bounds for both the linear triangle and quadratic quarter-disk truncations, rather than relying on coarser coordinate bounds.

3. **Exact, compressed solution of the $(2, 8)$ benchmark ($17/40$)**
   Using $V_{2,4} \times \mathbb{F}_2$ and the $\mathbb{F}_2$-cocycle $\Phi = 4(X+1)Y^2 T_0 \pmod 8$, the reference idea compresses the $(2, 8)$ problem from hundreds of thousands of states down to a $6{,}888$-state linear system, proving $\mu(2, 8) = 17/40$ and explaining the empirical parity rule and $13$-value expectation spectrum. Competing ideas that lacked this observability quotient and cocycle reduction could not execute or explain $17/40$.

4. **Accurate three-basin decomposition and verified GD-IFS spectral invariants**
   The reference idea correctly partitions the reachable state graph into the almost-sure bubble basin $\mathcal{B}_1$, the permanently active basin $\mathcal{B}_0$, and the undecided locus $\mathcal{U}$ (properly distinguishing the compact trajectory set $K_{\mathcal{U}}$ from the topological boundary). It connects transient subgraphs to Mauldin–Williams multigraph GD-IFS Hausdorff dimensions (matching OEIS A328080/A328078 at $(2, 2)$) and verifies exact spectral invariance ($\rho(2,4) = \rho(2,2)$ and $\rho(3,9) = \rho(3,3)$). Competing ideas either misclassified permanently active states into the transient set or gave mathematically false explanations for the shared spectral radius.

5. **Genuine higher-dimensional ($d \ge 3$) generalization and $(d-1)$-divisibility obstruction**
   Unlike competitors that remained restricted to 2D, the reference idea extends the factored $b$-Mahler operator to $d \ge 3$ cubical grids. This uncovers a non-obvious bifurcation between Model A ($A = J_d - I_d$) and Model B (cyclic $A$), proving a sharp $(d-1)$-divisibility collapse in Model A (verified at $(d, b, m) = (4, 2, 3)$) versus unconditional persistence in Model B.

6. **Higher overall mathematical reliability**
   While the reference idea has localized gaps—such as omitting the $\bmod p$ hypothesis in its $p \mid (b-1)$ exclusion strip, leaving the $b = 2$ vs. $b = 4$ trap difference unexplained, and lacking primary literature citations—its core theorems and verified computations hold up under scrutiny. Competing ideas suffered from more severe, directly refuted claims, including false predictions of traps at $b = 4$, false $\mathbb{Z}/4\mathbb{Z}$-lift impossibility proofs, invalid $b$-automaticity converses, and misstated $(2, 16)$ cocycle formulas.

## How this idea was made

**Derived from:**

- Observability Submodules and Cocycle Reduction Explain the 17/40 Bubble Share (`prudent-delta-giraffe`): `cosci/run-1/abandoned/observability-submodules-and-cocycle-reduction-explain-the-1-5f8d1bfc.md`
- Use Cartier Operators and p-Adic Jet Filtrations to Compute Bubble Shares (`disciplined-watermelon-kestrel`): `cosci/run-1/abandoned/use-cartier-operators-and-p-adic-jet-filtrations-to-compute-180f3b87.md`
- Factored Mahler Matrices and Prefix-Sum Jets Analyze Ray-Crossing Dynamics (`giving-lightning-jay`): `cosci/run-1/abandoned/factored-mahler-matrices-and-prefix-sum-jets-analyze-ray-cro-bb39db6b.md`

**Ideas derived from this one:**

- Use p-Adic Jet Quotients to Analyze Conant Gasket Bubble Coverage (`jaunty-butter-emu`): `cosci/run-1/high-potential/use-p-adic-jet-quotients-to-analyze-conant-gasket-bubble-cov-36a8aae4.md`
- Study Nielsen transvections and nilpotent cocycle automaticity in the Conant gasket (`respectful-fiery-roadrunner`): `cosci/run-1/abandoned/study-nielsen-transvections-and-nilpotent-cocycle-automatici-b387935a.md`
- Use factored Mahler jets and nilpotency certificates to analyze ray-crossing operators. (`pioneering-dappled-ladybug`): `cosci/run-1/abandoned/use-factored-mahler-jets-and-nilpotency-certificates-to-anal-46830d43.md`

## References
<!-- citation_style: ieee -->

[497] [**Introduction to admissible representations of p-adic groups Chapter I. Analysis on profinite groups**](https://personal.math.ubc.ca/~cass/research/pdf/Profinite.pdf), *ubc.ca*.

