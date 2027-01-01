# SL2 Mahler Cocycles and Cartier-Mahler Jet Modules Model Conant Gasket Bubbles

**Goal:** Abstract & Intersectional Structure of the Conant Gasket
**Generated on:** December 31, 2026

---

## Abstract

The proposed framework reformulates the $(b, m)$ ray-crossing recurrence for the Conant gasket as a unimodular $\mathrm{SL}_2$ Mahler cocycle over bivariate formal power series, factored into non-commuting horizontal and vertical shears driven by a single univariate rational function $\alpha(x)$. Examining the singularity of $\alpha(x)$ at $x = 1 \pmod L$ recovers the baseline no-bubble regimes—corresponding to removable ($L \mid b-1$) or tame simple ($L \nmid b(b-1)$) poles—while identifying wild ramification ($L \mid b$) as the mechanism enabling bubble formation. In this wildly ramified regime with modulus $m = p^k$, a quadratic $p$-adic valuation drop across iterated prefix sums collapses the infinite-dimensional dynamics onto a finite parabolic jet space, reducing the system to a finite-state absorbing Markov chain; this proves that limiting bubble densities $\mu(b, p^k)$ are always exact rationals and explains from first principles why $X^2 Y^2 P \bmod 2$ decides cell fates at $(2, 8)$. Building on these exact deductions, the proposal advances three falsifiable hypotheses—a Mahler-Galois characterization of the coprime no-bubble regime, an exponential $p$-adic bubble decay law driven by a Bockstein carry cocycle, and a deformation to height-$h$ Lubin–Tate formal-group gaskets—paired with exact finite-state linear-algebra tests.

## Core Hypothesis and Innovations

### Conceptual Architecture: From Ray Crossings to Formal-Group Mahler Dynamics

In the baseline planar construction (introduced for \(b = m = 2\) by Jim Conant in 2019, documented in OEIS A328078; named and studied with key conjectures by N. J. A. Sloane in 2019–2020, OEIS A328078 and 2020 Rutgers Experimental Mathematics Seminar; algebraically formalized with proofs of the magnification embedding by M. Douglas McIlroy in 2023, 'Reasoning about the Conant Gasket', Dartmouth Computer Science Technical Report TR2023-1003 [cite: 154, 342]; and generalized to arbitrary \((b, m)\) in `co-scientist-brief.md`), each subdivision step applies a vertical pass followed by a horizontal pass. Passing to bivariate generating functions reveals why this two-pass structure is simultaneously simple to define and dynamically rich. In generating-function space, taking a strict prefix sum along rows or columns is simply multiplication by a geometric series, while subdividing a grid by \(b\) is substitution of \(b\)-th powers of the variables. After multiplying the cumulative-sum generating functions by the two-variable difference factor, all combinatorial prefactors cancel and the recurrence becomes a linear \(2 \times 2\) matrix step over the ring of formal power series.

This matrix factors into a lower-triangular shear and an upper-triangular shear, each driven by the same univariate rational function: the indicator series of positive integers not divisible by \(b\). Structurally, that rational function is an additive coboundary for the \(b\)-th power Frobenius/Mahler endomorphism. A single shear would telescope trivially across levels; the entire fractal complexity of Conant's gasket arises purely from the failure of the horizontal and vertical shears to commute.

```mermaid
flowchart TD
    A["Baseline (b, m) ray-crossing recurrence"] --> B["Normalized SL_2 Mahler cocycle M(x, y)"]
    B --> C["Singularity type of alpha(x) at x = 1 mod L"]
    C -->|"L divides b - 1"| D["Removable pole: invertible local SL_2 orbit (no bubbles)"]
    C -->|"L does not divide b(b - 1)"| E["Tame simple pole: nonzero residue (arbitrary-boundary no bubbles)"]
    C -->|"L divides b"| F["Wildly ramified pole over formal multiplicative group"]
    F --> G["Dual Cartier action on iterated prefix-sum jets"]
    G --> H["Exact parabolic truncation mod p^k to finite-state Markov chain"]
    H --> I["Exact rational bubble shares and Bockstein decay tower"]
    F --> J["Deformation to height-h Lubin-Tate formal group"]
```

Looking at the singularity of this shear function at the unit point explains the baseline phase diagram without ad hoc case analysis. The function has a pole whose residue is determined solely by \(b\) and \(b - 1\). Reducing modulo a prime \(L\) dividing the modulus \(m\) yields three geometric regimes that match the known no-bubble theorem in `co-scientist-brief.md` word for word:
- **Removable singularity (\(L \mid b - 1\)):** The numerator acquires an extra zero that cancels the pole. Locally, the cocycle reduces to an invertible finite-field linear map, preserving a non-degenerate orbit from the framed initial state and preventing bubbles.
- **Tame simple pole (\(L \nmid b(b - 1)\)):** The pole survives with a nonzero residue in the prime field. Because the leading prefix-sum operators remain invertible under subdivision, any bubble forces an infinite triangular cascade of vanishing prefix sums back to the top boundary.
- **Wildly ramified pole (\(L \mid b\)):** The \(b\)-th roots of unity coalesce at the unit point, raising the pole order and making the leading subdivision coefficients divisible by \(L\). This valuation collapse breaks the infinite cascade and is the unique mechanism that permits bubbles to form.

In the wildly ramified regime, changing to local coordinates centered at the unit point identifies the \(b\)-th power map with the multiplication-by-\(b\) endomorphism of the multiplicative formal group. Zooming into a child cell corresponds to applying the dual Cartier (decimation) operator to the generating functions. On the space of iterated prefix sums (the local jet space at the pole), each step up in prefix-sum order incurs an additional factor of \(b\) in the leading coefficient. Consequently, ascending to order \(a\) in columns and order \(c\) in rows accumulates a quadratic \(p\)-adic valuation drop. Modulo \(p^k\), every jet beyond a parabolic boundary in \((a, c)\)-space multiplies into the recurrence by a multiple of \(p^k\) and decouples completely. The infinite-dimensional ray-crossing operator therefore collapses canonically to a finite-state absorbing Markov chain.

---

### Exact Algebraic Formulation and Proven Deductions

The statements in this section are rigorous algebraic deductions from the baseline recurrence in `co-scientist-brief.md`, valid over any commutative ring \(A\) (including \(\mathbb{Z}\), \(\mathbb{Z}_p\), and \(\mathbb{Z}/m\mathbb{Z}\)).

#### 1. The Unimodular \(\mathrm{SL}_2\) Mahler Cocycle

Extend the level-\(n\) cumulative sums \(R_n(p, q)\) and \(P_n(p, q)\) to all \((p, q) \in \mathbb{Z}_{\ge 0}^2\) and form their ordinary generating functions \(R_n(x, y) = \sum_{p,q \ge 0} R_n(p, q) x^p y^q\) and \(P_n(x, y) = \sum_{p,q \ge 0} P_n(p, q) x^p y^q\). Because the recurrence at cell \((bp+e, bq+f)\) uses only prefix sums over indices \(\le p\) and \(\le q\), the values on the level-\(n\) square \(\{0, \dots, b^n - 1\}^2\) are uniquely determined by the constant initial condition \(R_0(p, q) = P_0(p, q) = 1\) for all \(p, q \ge 0\).

Define the normalized generating functions
\[
\widetilde{R}_n(x, y) = (1 - x)(1 - y) R_n(x, y), \qquad \widetilde{P}_n(x, y) = (1 - x)(1 - y) P_n(x, y),
\]
so that the framed blank page corresponds to \((\widetilde{R}_0, \widetilde{P}_0)^T = (1, 1)^T\). Substituting the baseline recurrence \(R_{n+1}(bp+e, bq+f) = R_n(p,q) + (b-1)(XP_n)(p,q) + e P_n(p,q)\) and \(P_{n+1}(bp+e, bq+f) = P_n(p,q) + (b-1)(Y T_e)(p,q) + f T_e(p,q)\) into the generating functions and summing over \(0 \le e, f < b\) yields the exact identity
\[
\begin{pmatrix} \widetilde{R}_{n+1}(x, y) \\ \widetilde{P}_{n+1}(x, y) \end{pmatrix} = M(x, y) \begin{pmatrix} \widetilde{R}_n(x^b, y^b) \\ \widetilde{P}_n(x^b, y^b) \end{pmatrix}, \qquad M(x, y) = \begin{pmatrix} 1 & 0 \\ \alpha(y) & 1 \end{pmatrix} \begin{pmatrix} 1 & \alpha(x) \\ 0 & 1 \end{pmatrix} \in \mathrm{SL}_2\big(\mathbb{Z}[[x,y]] \cap \mathbb{Q}(x,y)\big),
\]
where
\[
\alpha(x) = \frac{x(1 - x^{b-1})}{(1 - x)(1 - x^b)} = \frac{x}{1 - x} - \frac{x^b}{1 - x^b} = \sum_{\substack{k \ge 1 \\ b \nmid k}} x^k.
\]

Two immediate consequences follow without further assumptions:
1. **Universal Quadrant Embedding:** Since \(M(x^{b^k}, y^{b^k}) \equiv I_2 \pmod{(x^{b^k}, y^{b^k})}\), the infinite product \(W_\infty(x, y) = \prod_{k=0}^\infty M(x^{b^k}, y^{b^k})\) converges \((x, y)\)-adically in \(\mathrm{SL}_2(\mathbb{Z}[[x, y]])\). The level-\(n\) gasket on \(\{0, \dots, b^n - 1\}^2\) is the exact degree-\((< b^n)\) truncation of \(W_\infty(x, y)(1, 1)^T\), generalizing McIlroy's magnification embedding \(G_n \subset G_{n+1}\) from \((2, 2)\) to all \((b, m)\) and all commutative rings \(A\).
2. **Singularity Residue Trichotomy:** Expanding \(\alpha(x)\) in the local coordinate \(u = x - 1\) gives
   \[
   \alpha(1 + u) = \frac{1}{(1 + u)^b - 1} - \frac{1}{u} = -\frac{b - 1}{b}\,\frac{1}{u} + O(1).
   \]
   Over \(\mathbb{F}_L\), the pole at \(u = 0\) is removable when \(L \mid (b - 1)\), simple with nonzero residue when \(L \nmid b(b - 1)\), and of order at least \(L\) (wildly ramified) when \(L \mid b\).

#### 2. Exact Parabolic Jet Truncation and Rationality for All \(p \mid b\)

Fix a prime \(p\), a base \(b \ge 2\) with \(r = v_p(b) \ge 1\) (note that \(b\) need not be a prime power), and modulus \(m = p^k\) with \(k \ge 1\). By the prefix-sum Lemma in `co-scientist-brief.md`, applying \(X^a\) (respectively \(Y^c\)) at level \(n+1\) to a function constant on \(b\)-blocks expresses the result as an integer linear combination of \(X^i\) for \(i \le a\) (respectively \(Y^j\) for \(j \le c\)) at level \(n\), with leading diagonal coefficient \(c_a = b^a\) (valuation \(ra\)).

Tracking the valuation drop across the two-pass recurrence—where \(P\) is shifted by \((1, 0)\) in \(R'\) and \((1, 1)\) in \(P'\), while \(R\) is shifted by \((0, 0)\) in \(R'\) and \((0, 1)\) in \(P'\)—proves that the subdivision transitions \((p, q) \mapsto (bp+e, bq+f)\) close *exactly* on the finite jet module
\[
\mathcal{S}_{r,k} = \bigoplus_{(a,c)} \mathbb{Z}/p^{E_P(a,c)}\mathbb{Z} \;\oplus\; \bigoplus_{(a,c)} \mathbb{Z}/p^{E_R(a,c)}\mathbb{Z},
\]
with parabolic valuation exponents
\[
E_P(a, c) = \max\left(0,\; k - r\binom{a}{2} - r\binom{c}{2}\right), \qquad E_R(a, c) = \max\left(0,\; k - r\binom{a+1}{2} - r\binom{c}{2}\right).
\]

To verify closure, observe that \(\binom{a+1}{2} - \binom{a}{2} = a\). In \(X^a Y^c P' \bmod p^{E_P(a,c)}\), the highest-order term \(X^{a+1} Y^{c+1} P\) enters with coefficient \((b-1)^2 b^{a+c}\) (valuation \(r(a+c)\)), requiring \(E_P(a+1, c+1) \ge E_P(a, c) - r(a+c)\), which holds with equality. Lower-order cross terms \(X^{i+1} Y^{j+1} P\) with \(i < a\) or \(j < c\) satisfy \(E_P(i+1, j+1) \ge E_P(a, c) - r(a\mathbf{1}_{i=a} + c\mathbf{1}_{j=c})\) automatically by monotonicity of \(\binom{\cdot}{2}\). The same exact identities hold for \(X^a Y^c (YR)\) in \(P'\) (since \(E_R(a, c+1) = E_P(a, c) - r(a+c)\)) and for \(X^a Y^c R'\).

This exact truncation theorem yields three immediate consequences:
1. **Exact Rationality for All \(p \mid b\):** Because \(\mathcal{S}_{r,k}\) is finite and every cell branches uniformly into \(b^2\) children, the bubble states form a closed absorbing subset \(\mathcal{B}_{r,k} \subset \mathcal{S}_{r,k}\) (the largest transition-invariant subset on which \(P \equiv R \equiv 0 \pmod{p^k}\)). The limiting bubble area \(\mu(b, p^k)\) is therefore the absorption probability of a finite-state Markov chain with transition matrix \(b^{-2} T_k\), hence an **exact rational number** computable from the linear system \((I - b^{-2} T_k)\mathbf{v} = \mathbf{b}\) on the reachable component of \(\mathcal{S}_{r,k}\). This accounts structurally for \(\mu(2, 8) = 17/40\), predicts an exact rational value for \(\mu(2, 16) \approx 0.2138787\), and proves that \(\mu(b, p^k) \in \mathbb{Q}\) even for composite bases such as \(b = 6, m = 2^k\).
2. **First-Principles Explanation of the \((2, 8)\) Decider Jet:** For \(b = 2, m = 8\) (\(r = 1, k = 3\)), the parabolic domain \(\binom{a}{2} + \binom{c}{2} < 3\) forces \(E_P = E_R = 0\) whenever \(a \ge 3\) or \(c \ge 3\), and gives \(E_P(2, 2) = 1\) while \(E_R(2, 2) = 0\). Thus \(X^2 Y^2 P \bmod 2\) is the unique highest-order jet tracked modulo \(2\), explaining directly why cell fates at \((2, 8)\) are decided by the parity of \(X^2 Y^2 P\) once all other prefix sums of order at most \(2\) in each variable are even.
3. **Sub-Linear Jet Growth:** Because the valuation drop is quadratic in \(a\) and \(c\), the maximum active jet order scales as \(\sqrt{2k/r}\) rather than \(k\), and the number of active jet coordinates grows only linearly as \(O(k/r)\) (with total bit-length \(O(k^2/r)\)). For \((2, 16)\) (\(r = 1, k = 4\)), the active mod-\(2\) frontier shifts to \(E_P = 1\) at \((a, c) \in \{(3,0), (3,1), (0,3), (1,3)\}\) and \(E_R = 1\) at \((a, c) \in \{(0,3), (2,0), (2,1)\}\), while \(X^3 Y^3 P\) does not enter the recurrence at all.

---

### Novel Conjectures and Cross-Disciplinary Extensions

The following three hypotheses extend the proven framework above into untested territory. Each is formulated as an explicit, falsifiable claim anchored in primary mathematical literature.

#### Conjecture 1: Mahler-Galois Characterization of the Coprime No-Bubble Regime

In the difference Galois theory of Mahler equations (Roques; Dreyfus–Hardouin–Roques), the algebraic relations among solutions of a linear Mahler system are controlled by its difference Galois group [cite: 343, 344] over the base rational function field. For the \(\mathrm{SL}_2\) system \(V(x, y) = M(x, y) V(x^b, y^b)\) over \(\mathbb{F}_L(x, y)\) with \(L \nmid b\):
- **Hypothesis:** When \(L \nmid b(b - 1)\), the tame simple poles of \(\alpha(x)\) and \(\alpha(y)\) at \(x = 1\) and \(y = 1\) with nonzero residue \(-\frac{b-1}{b} \in \mathbb{F}_L^\times\) force the Mahler-Galois group of the system to be Zariski-dense in \(\mathrm{SL}_2\) (over \(\overline{\mathbb{F}_L}\)). Consequently, no nontrivial rational invariant subspace exists, and the formal solution \((\widetilde{R}_\infty, \widetilde{P}_\infty)\) cannot collapse onto a periodic or vanishing sub-lattice—providing a Galois-theoretic obstruction to bubble formation that extends verbatim to higher-dimensional \(\mathrm{SL}_d\) ray-crossing cocycles \(M_d(x_1, \dots, x_d) = U_d(\alpha(x_d)) \cdots U_1(\alpha(x_1))\).
- **Boundary and Failure Mode:** When \(L \mid (b - 1)\), the singularity at \((1, 1)\) is removable, so the local monodromy collapses to a finite subgroup of \(\mathrm{SL}_2(\mathbb{F}_L)\). This explains why the no-bubble theorem for \(L \mid (b - 1)\) requires the specific framed initial condition \((P, R) = (1, 1)\) and fails for arbitrary nonzero top edges (where a cell can land in a zero-colour orbit).

#### Conjecture 2: Bockstein Carry Obstruction and Exponential \(p\)-adic Decay

Passing from \(\mathbb{Z}/p^k\mathbb{Z}\) to \(\mathbb{Z}/p^{k+1}\mathbb{Z}\) lifts the finite-state automaton via a short exact sequence of abelian groups whose kernel is an \(\mathbb{F}_p\)-vector space supported on the \(p^k\)-level carries of interior jets and the newly activated parabolic frontier \(\partial \mathcal{D}_{r, k+1} = \{(a, c) : E(a, c) = 1\}\).
- **Hypothesis:** For fixed \(b\) with \(r = v_p(b) \ge 1\), the survival of a level-\(k\) bubble cell at level \(k + 1\) is governed by an \(\mathbb{F}_p\)-valued carry (Bockstein) cocycle on the absorbing component \(\mathcal{B}_{r,k}\), inducing an asymptotic exponential decay law
  \[
  \mu(b, p^k) \sim C_{b,p} \, \rho_{b,p}^k \qquad (k \to \infty)
  \]
  with \(0 < \rho_{b,p} < 1\). For \(b = p\), the empirical ratio \(\mu(2, 16) / \mu(2, 8) \approx 0.2138787 / 0.425 \approx 0.5032\) motivates the stronger speculative target \(\rho_{p,p} \approx 1/p\) (though the exact spectral radius may differ slightly from \(1/p\) due to state-space correlations). In particular, the bubble set over the \(p\)-adic integers \(\mathbb{Z}_p\) is conjectured to have Lebesgue measure zero.
- **Potential Failure Mode:** Because the number of new frontier jets grows as \(O(\sqrt{k/r})\) rather than remaining constant, the effective survival probability per \(k\)-step could decay faster than geometrically (e.g., sub-exponentially in \(k^{3/2}\)) if the frontier jets impose independent constraints, or could exhibit periodic oscillations in \(k\) aligned with jumps in the triangular-number threshold \(\binom{a}{2} + \binom{c}{2} = k\).

#### Conjecture 3: Higher-Height Lubin–Tate Formal-Group Gaskets

In local coordinates \(u = x - 1\), the baseline \(b = p\) cocycle is driven by the height-\(1\) multiplicative formal group endomorphism \([p]_{\widehat{\mathbb{G}}_m}(u) = (1 + u)^p - 1\) via \(\alpha(1+u) = [p]_{\widehat{\mathbb{G}}_m}(u)^{-1} - u^{-1}\). By Lemma 1 of Lubin and Tate (1965, Formal Complex Multiplication in Local Fields, Ann. of Math. 81, 380–387), any integral power series \([p]_{\mathcal{F}_h}(u)\) over \(\mathbb{Z}_p\) satisfying \([p]_{\mathcal{F}_h}(u) \equiv pu \pmod{u^2}\) and \([p]_{\mathcal{F}_h}(u) \equiv u^{p^h} \pmod p\) uniquely determines a height-\(h\) formal group law \(\mathcal{F}_h\) over \(\mathbb{Z}_p\) admitting it as an endomorphism (whereas general higher-height formal groups and their deformations are classified by Lubin & Tate 1966, Formal moduli for one-parameter formal Lie groups [cite: 345, 346], Bull. Soc. Math. France 94, 49–59, over a ring with \(h - 1\) deformation parameters, and standard Lubin–Tate theory over \(\mathbb{Z}_p\) covers all height-\(1\) formal groups).

To obtain a well-posed integral power-series operator with \(0\) and \(1\) both fixed, define for any prime \(p\) and height \(h \ge 1\) the explicit polynomial
\[
f_{p,h}(x) = x^{p^h} + p\big(x - x^{p^{h-1}}\big).
\]
This polynomial satisfies \(f_{p,h}(0) = 0\), \(f_{p,h}(1) = 1\), \(f'_{p,h}(1) = p\), and \(f_{p,h}(x) \equiv x^{p^h} \pmod p\); hence \([p]_{\mathcal{F}_h}(u) = f_{p,h}(1 + u) - 1\) is a genuine height-\(h\) Lubin–Tate endomorphism, and for \(h = 1\) it reduces identically to the baseline \(f_{p,1}(x) = x^p\). Defining the shear entry
\[
\alpha_{p,h}(x) = \frac{1}{f_{p,h}(x) - 1} - \frac{1}{x - 1} = \frac{x - f_{p,h}(x)}{(x - 1)(f_{p,h}(x) - 1)} \in x\mathbb{Z}[[x]],
\]
we obtain the **height-\(h\) Lubin–Tate ray-crossing cocycle**
\[
V_{n+1}(x, y) = \begin{pmatrix} 1 & 0 \\ \alpha_{p,h}(y) & 1 \end{pmatrix} \begin{pmatrix} 1 & \alpha_{p,h}(x) \\ 0 & 1 \end{pmatrix} V_n\big(f_{p,h}(x),\, f_{p,h}(y)\big).
\]
Over \(\mathbb{Z}_p[[x, y]]\) (and every finite quotient \(\mathbb{Z}/p^k\mathbb{Z}[[x, y]]\)), iterates of \(f_{p,h}\) converge to \(0\) in the \((p, x)\)-adic topology (note: not purely \(x\)-adically over \(\mathbb{Z}[[x]]\) when \(h \ge 2\), because of the linear term \(px\)).
- **Hypothesis:** Modulo \(p^k\), this operator defines a \(p^h\)-ary subdivision gasket whose local pole residue at \(x = 1\) remains \(-\frac{p-1}{p}\), but whose \(p\)-adic valuation drop per \(p^h\)-ary branching step is \(r = 1\) (Newton slope \(1/h\) per factor of \(p^h\)) rather than \(r = h\) as in the baseline \((p^h, p^k)\) gasket. Consequently, \(\mu_{\mathcal{F}_h}(p, p^k)\) is predicted to remain an exact rational number for all \(k \ge 1\), but with a slower decay rate per \(p\)-adic level than the baseline \((p^h, p^k)\) gasket—testing whether the formal-group height \(h\) acts as a genuine scaling exponent (such as \(\rho_{p,h} \approx p^{-1/h}\)) controlling \(p\)-adic bubble persistence.

---

### Concrete Verification and Falsification Plan

Every component of this framework can be tested directly using standard sparse linear algebra and finite-state graph traversal over \(\mathbb{Q}\) (e.g., in Python or SageMath), without needing large-grid Monte Carlo simulation:

1. **Exact Automaton Reconstruction at \((2, 4)\), \((2, 8)\), and \((2, 16)\):**
   - Implement the exact transition maps on the parabolic jet space \(\mathcal{S}_{1,k}\) from the initial framed state \((P, R) = (1, 1)\) and higher jets \(0\), perform breadth-first search to enumerate the reachable state graph, identify the maximal absorbing bubble subgraph \(\mathcal{B}_{1,k}\), and solve \((I - \frac{1}{4} T_k)\mathbf{v} = \mathbf{b}\) over \(\mathbb{Q}\).
   - **Success / Falsification Criteria:** For \(k = 3\), the solver must reproduce \(\mu(2, 8) = 17/40\) exactly. For \(k = 4\), it must produce an exact rational number agreeing with \(0.2138787\) to all reported digits, and confirm that the mod-\(2\) fate-deciding frontier consists of the parabolic boundary jets \((3,0), (3,1), (0,3), (1,3)\) in \(P\) (and \((0,3), (2,0), (2,1)\) in \(R\)) rather than \(X^3 Y^3 P\). Any discrepancy in \((2, 8)\) or \((2, 16)\) immediately falsifies the parabolic truncation bounds.
2. **Composite-Base Rationality Test at \((6, 4)\) and \((6, 8)\):**
   - Run the same automaton construction for \(b = 6, p = 2\) (\(r = v_2(6) = 1\), branching factor \(b^2 = 36\)) to compute exact rational values \(\mu(6, 2)\), \(\mu(6, 4)\), and \(\mu(6, 8)\). Compare \(\mu(6, 2^k)\) against \(\mu(2, 2^k)\) to isolate the effect of the non-\(2\)-adic poles of \(\alpha(x)\) at primitive cube roots of unity.
3. **\(p\)-adic Scaling Test for \(p = 2, 3\):**
   - Compute exact ratios \(\mu(2, 2^{k+1}) / \mu(2, 2^k)\) for \(k = 1, 2, 3\) (and \(k = 4\) if reachable state size permits) and \(\mu(3, 3^{k+1}) / \mu(3, 3^k)\) for \(k = 1, 2\).
   - **Falsification Criterion:** If the ratios drop sharply with \(k\) rather than stabilizing near a constant \(\rho_{p,p} \in (0, 1)\), Conjecture 2's exponential scaling law is falsified in favor of super-exponential decay driven by the growing parabolic frontier.
4. **Height-\(2\) Lubin–Tate Deformation Test:**
   - Implement the \((2, 2^k)\) height-\(2\) operator defined by \(f_{2,2}(x) = x^4 + 2(x - x^2)\) modulo \(2, 4, 8\) and compute its finite-level bubble densities (comparing against the baseline \((4, 2^k)\) and \((2, 2^k)\) gaskets).
   - **Falsification Criterion:** If the height-\(2\) deformation either fails to admit a finite-state truncation mod \(2^k\) or exhibits the exact same decay rate as the baseline \((4, 2^k)\) gasket, Conjecture 3's formal-group height scaling prediction is falsified.

---

### Summary of Provenance and Scope Limits

- **Established Prior Art:** The \((2, 2)\) Conant gasket—introduced by Conant (2019), named and conjectured upon by Sloane (2019–2020), and algebraically formalized with the magnification embedding by McIlroy (2023); the \((b, m)\) recurrence, prefix-sum Lemma, coprime no-bubble theorem, and numerical/exact values \(\mu(2, 8) = 17/40\) and \(\mu(2, 16) \approx 0.2138787\) (`co-scientist-brief.md`); Lubin–Tate formal groups and Mahler-Galois theory.
- **Verified Algebraic Deductions (This Proposal):** The exact \(\mathrm{SL}_2\) Mahler cocycle \(M(x, y)\); the residue trichotomy at \(x = 1\); the parabolic jet truncation theorem with exact exponents \(E_P(a, c)\) and \(E_R(a, c)\); the resulting exact rationality of \(\mu(b, p^k)\) for all \(b\) with \(p \mid b\); and the first-principles derivation of the \((2, 8)\) decider jet \(X^2 Y^2 P \bmod 2\).
- **Untested Conjectures and Known Limits:** The Mahler-Galois characterization (Conjecture 1), the asymptotic exponential decay rate \(\rho_{b,p}\) (Conjecture 2), and the height-\(h\) Lubin–Tate scaling shift (Conjecture 3) remain open. Computationally, while \(\mathcal{S}_{r,k}\) is finite, the ambient state space size \(p^{O(k^2/r)}\) grows rapidly with \(k\), so verifying Conjecture 2 beyond \(k = 4\) or \(5\) depends on the reachable component from \((1, 1)\) remaining a tiny sparse fraction of \(\mathcal{S}_{r,k}\).

## How this idea was made

No parent idea is recorded.

## References
<!-- citation_style: ieee -->

[154] [**Reasoning about the Conant Gasket - Dartmouth Digital Commons**](https://digitalcommons.dartmouth.edu/cgi/viewcontent.cgi?article=1392&context=cs_tr), *dartmouth.edu*.

[342] [**Publications by MD McIlroy - Dartmouth**](https://mcilroy.cs.dartmouth.edu/pubs.html), *dartmouth.edu*.

[343] [**Julien Roques | Claude Bernard University Lyon 1 | 46 Publications | 139 Citations | Related Authors - SciSpace**](https://scispace.com/authors/julien-roques-18kufufut4), *scispace.com*.

[344] F. Chyzak, T. Dreyfus, P. Dumas, and M. Mezzarobba, [**First-order factors of linear Mahler operators**](https://arxiv.org/abs/2403.11545), *arxiv.org*, 2024. 10.1016/j.jsc.2025.102424

[345] [**SAG Seminar – Lubin-Tate Deformation Theory - Shay Ben-Moshe**](https://shaybm.com/pdfs/notes/Lubin-Tate.pdf), *shaybm.com*.

[346] Y. Zhu, [**Semistable models for modular curves and power operations for Morava   E-theories of height 2**](https://arxiv.org/abs/1508.03358), *arxiv.org*, 2015. 10.1016/j.aim.2019.106758

