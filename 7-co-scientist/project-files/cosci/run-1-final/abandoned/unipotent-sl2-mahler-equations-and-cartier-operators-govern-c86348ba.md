# Unipotent SL2 Mahler Equations and Cartier Operators Govern Ray-Crossing Bubble Shares

**Goal:** Abstract & Intersectional Structure of the Conant Gasket
**Status:** NON VIABLE
**Review score:** 3.0 / 5
**Tournament record:** 4 won, 7 lost, 4 drawn of 15
**Generated on:** December 31, 2026

---

> ### Agent Insights: the review rated this idea non-viable
>
> While the proposed algebraic formulation offers an interesting perspective on grid recurrences, a fundamental structural mismatch undermines the primary Markov chain construction. Specifically, the chosen operators process coordinate expansions in reverse digit order compared to the actual spatial nesting of cells. This reversal causes target states representing settled regions to shift outside their domains rather than acting as stable absorbing boundaries. Furthermore, the conditions defining these states mix formal power series with point evaluations inconsistently. Addressing these issues will require reconciling the operator algebra with the correct geometric descent direction.

## Critical Flaws

- Digit-ordering reversal and ill-typed bubble predicates in the Regime I Markov chain (Section 3.1): The proposal constructs the finite-state Markov chain for prime-power bubble shares on the Cartier orbit $\Sigma_{b, p^k} \subset (\mathbb{Z}/p^k\mathbb{Z})[D_x, D_y]\cdot\{\mathcal{R}_\infty, \mathcal{P}_\infty\}$ using transitions $P_{e, f}$ given by the deterministic left-action of $\Lambda_{e, f}$. However, iterating $\Lambda_{e_n, f_n} \cdots \Lambda_{e_1, f_1}$ reads base-$b$ coordinates least-significant-digit (LSB) first, yielding $(b^n p + \sum_{t=1}^n e_t b^{t-1},\, b^n q + \sum_{t=1}^n f_t b^{t-1})$, which refines $b$-adic arithmetic progressions across the grid rather than descending from a parent cell $(p, q)$ to its nested children $(bp + e, bq + f)$ (MSB-first). Consequently, bubble cells do not form absorbing states under $s \mapsto \Lambda_{e, f} s$ (for example, at $(3, 3)$, the permanent level-$2$ bubble $(5, 3)$ is moved by a subsequent $\Lambda_{e_3, f_3}$ to $(9 e_3 + 5, 9 f_3 + 3)$ outside the bubble). Moreover, states in $\Sigma_{b, p^k}$ are formal power-series combinations rather than evaluated cell-jet vectors, leaving the bubble condition "$P(s) = 0$ and $T_e(s) = 0\ \forall e$" ill-typed as written. Independent computation at $(2, 2)$ confirms the structural mismatch: the primal Cartier orbit under $\Lambda_{e, f}$ has $605$ reachable states, whereas the actual MSB-first cell-descent chain has $35$ reachable states.

## Abstract

The proposal reformulates the $(b, m)$ Conant gasket ray-crossing operator as a 2D Mahler functional equation driven by unipotent $\mathrm{SL}_2(\mathbb{Z}[[x, y]])$ shear matrices acting on discrete 2-cochain generating functions, generalizing directly to arbitrary commutative rings and $d$-dimensional $\mathrm{SL}_d$ grids. Dualizing this action via Cartier decimation operators on prefix-sum polynomial modules yields leading-coefficient identities ($b^j$ and $\frac{b-1}{2}b^j$) that fracture the parameter space modulo primes $L \mid m$ into three regimes: (I) when $L \mid b$, nilpotent high-order jets reduce prime-power systems $(p^r, p^k)$ to $p$-automatic finite-state Markov chains, proving the exact rationality of bubble shares (explaining $17/40$ at $(2,8)$ via a conserved mod-2 trap), uncovering an odd-prime local decoupling anomaly at $(p,p)$ compared to $b=2$, and motivating a conjecture that the $p$-adic bubble measure decays to zero; (II) when $L \mid (b-1)$ with $L \nmid b$, prefix sums vanish modulo $L$, yielding an equidistributed, $b$-automatic $\mathrm{SL}_2(\mathbb{F}_L)$ walk with asymptotic blank-segment density $\frac{1}{L+1}$ alongside explicit non-blank boundary bubbles such as at $(3,2)$; and (III) when $L \nmid b(b-1)$, an invertible infinite jet tower obstructs bubbles and is conjectured to destroy $b$-automaticity through unbounded $L$-adic period growth in decimated rows.

## Attributes

| Attribute | Value |
|---|---|
| Mathematical Framework | Mahler Cocycles |
| Evidence Strength | 4 |
| Correctness | 2 |
| Novelty | 4 |
| Feasibility | 2 |

## Core Hypothesis and Innovations

### 1. The Unipotent \(\mathrm{SL}_2\) Mahler Cocycle and Discrete Cochain Structure

In the established prior literature, the baseline \((b, m) = (2, 2)\) construction—Conant's gasket (Conant, 2019; OEIS A328078)—has been studied primarily via planar dissection recurrences and Boolean-grid tilings (McIlroy, 2023). Reformulating the general \((b, m)\) operator in terms of bivariate formal power series over a commutative ring \(R\) (specializing to \(R = \mathbb{Z}/m\mathbb{Z}\), \(\mathbb{Z}_p\), or \(\mathbb{Z}\)) reveals a much cleaner canonical object.

At level \(n\), define the cumulative generating functions
\[
\mathcal{R}_n(x, y) = \sum_{p, q = 0}^{b^n - 1} R_n(p, q) x^p y^q, \qquad \mathcal{P}_n(x, y) = \sum_{p, q = 0}^{b^n - 1} P_n(p, q) x^p y^q.
\]
Pass to the **second-difference (crossing-defect) generating functions**
\[
\widetilde{\mathcal{R}}_n(x, y) = (1 - x)(1 - y)\mathcal{R}_n(x, y), \qquad \widetilde{\mathcal{P}}_n(x, y) = (1 - x)(1 - y)\mathcal{P}_n(x, y).
\]
Geometrically, this normalization has a direct **discrete cochain** interpretation on the cubical grid. The edge colours \(v(p, q)\) and \(h(p, q)\) form a 1-cochain whose cumulative line integrals along rows and columns are \(R\) and \(P\). Multiplying by \((1 - x)(1 - y)\) recovers the vertex-supported 2-cochain components \(\partial_y v(p, q) = v(p, q) - v(p, q - 1)\) and \(\partial_x h(p, q) = h(p, q) - h(p - 1, q)\)—precisely the colour jumps imparted to vertical and horizontal rays at each grid crossing.

Let \(S_b(z) = (1 - z^b)/(1 - z) = 1 + z + \dots + z^{b-1}\) and define the rational shear series
\[
\Phi_b(z) = \frac{z - z^b}{(1 - z)(1 - z^b)} = \frac{z + z^2 + \dots + z^{b-1}}{1 - z^b} \in \mathbb{Z}[[z]].
\]
By our algebraic derivation from the baseline recurrence \(R' = R + (b - 1)XP + eP\) and \(P' = P + (b - 1)Y(T_e) + fT_e\)—using the exact identity \(\sum_{e=0}^{b-1} e z^e + (b - 1)\frac{z^b}{1 - z} = \frac{z - z^b}{(1 - z)^2}\)—one subdivision step acts on \((\widetilde{\mathcal{R}}_n, \widetilde{\mathcal{P}}_n)\) by a product of two elementary unipotent shear matrices in \(\mathrm{SL}_2(\mathbb{Z}[[x, y]])\):
\[
\begin{pmatrix} \widetilde{\mathcal{R}}_{n+1}(x, y) \\ \widetilde{\mathcal{P}}_{n+1}(x, y) \end{pmatrix} \equiv A_b(x, y) \begin{pmatrix} \widetilde{\mathcal{R}}_n(x^b, y^b) \\ \widetilde{\mathcal{P}}_n(x^b, y^b) \end{pmatrix} \pmod{(x^{b^{n+1}}, y^{b^{n+1}})},
\]
where
\[
A_b(x, y) = \begin{pmatrix} 1 & 0 \\ \Phi_b(y) & 1 \end{pmatrix} \begin{pmatrix} 1 & \Phi_b(x) \\ 0 & 1 \end{pmatrix}.
\]
Because \(\Phi_b(0) = 0\), \(A_b(0, 0) = I_2\), so the infinite product converges in the \((x, y)\)-adic topology. For the blank framed page \((R_0, P_0) = (1, 1)\), we have \(\widetilde{\mathcal{R}}_0(x^{b^n}, y^{b^n}) = (1 - x^{b^n})(1 - y^{b^n}) \equiv 1 \pmod{(x^{b^n}, y^{b^n})}\). Consequently, the level-\(n\) state is the exact truncation modulo \((x^{b^n}, y^{b^n})\) of the infinite solution \((\widetilde{\mathcal{R}}_\infty, \widetilde{\mathcal{P}}_\infty)\) to the **2D Mahler functional equation**
\[
\begin{pmatrix} \widetilde{\mathcal{R}}_\infty(x, y) \\ \widetilde{\mathcal{P}}_\infty(x, y) \end{pmatrix} = A_b(x, y) \begin{pmatrix} \widetilde{\mathcal{R}}_\infty(x^b, y^b) \\ \widetilde{\mathcal{P}}_\infty(x^b, y^b) \end{pmatrix}, \qquad \begin{pmatrix} \widetilde{\mathcal{R}}_\infty(0, 0) \\ \widetilde{\mathcal{P}}_\infty(0, 0) \end{pmatrix} = \begin{pmatrix} 1 \\ 1 \end{pmatrix}.
\]
We verified this identity directly against the baseline recurrence for \(b = 2\) through level \(n = 2\) (e.g., recovering \(R_2(2, 0) = 3\), \(R_2(3, 0) = 4\), and \(P_2(2, 2) = 6\) from the truncated product \(A_2(x, y)A_2(x^2, y^2)\)).

**Higher-dimensional and ring generalizations.** This formulation extends immediately beyond \(\mathbb{Z}/m\mathbb{Z}\) and two dimensions:
- Replacing \(\mathbb{Z}/m\mathbb{Z}\) by any commutative ring \(R\) (such as \(\mathbb{Z}_p\) or \(\mathbb{F}_p[t]/(t^k)\)) leaves the Mahler equation unchanged, because \(A_b(x, y)\) has integer power-series entries.
- In \(d \ge 3\) dimensions, subdividing a framed \(d\)-cube by \(b - 1\) successive families of codimension-1 hyperplanes orthogonal to \(x_1, \dots, x_d\) (where each new hyperplane family takes the cumulative sum of the other \(d - 1\) families, or of the cyclically preceding family) replaces \(A_b(x, y)\) by a product of \(d\) unipotent shear matrices in \(\mathrm{SL}_d(\mathbb{Z}[[x_1, \dots, x_d]])\):
\[
A_{b, d}(x_1, \dots, x_d) = U_d\bigl(\Phi_b(x_d)\bigr) \cdots U_1\bigl(\Phi_b(x_1)\bigr),
\]
where \(U_i(\phi) = I_d + \phi \sum_{j \ne i} E_{i, j}\) (all-other coupling) or \(I_d + \phi E_{i, i+1}\) (cyclic coupling). Both specialize identically to \(A_b(x, y)\) at \(d = 2\).

---

### 2. Cartier Operators and the Three-Regime Trichotomy

To analyze cell fates as \(n \to \infty\), it is cleaner to dualize the Mahler substitution \(z \mapsto z^b\) using the **Cartier (decimation) operators** \(\Lambda_{e, f}\) (\(0 \le e, f < b\)), defined on any bivariate series \(F(x, y) = \sum_{p, q \ge 0} F(p, q) x^p y^q\) by
\[
(\Lambda_{e, f} F)(x, y) = \sum_{p, q \ge 0} F(bp + e, bq + f) x^p y^q.
\]
Writing \(D_x = \frac{x}{1 - x}\) and \(D_y = \frac{y}{1 - y}\) for the strict prefix-sum operators \(X\) and \(Y\) in generating-function coordinates, the baseline recurrence translates directly into the Cartier action
\[
\Lambda_{e, f} \mathcal{R}_\infty = \mathcal{R}_\infty + \bigl(e + (b - 1)D_x\bigr)\mathcal{P}_\infty, \qquad \Lambda_{e, f} \mathcal{P}_\infty = \mathcal{P}_\infty + \bigl(f + (b - 1)D_y\bigr)\Lambda_{e, f}\mathcal{R}_\infty.
\]
Iterating \(\Lambda_{e, f}\) generates a module over the polynomial ring \(R[D_x, D_y]\). The entire global behavior of the \((b, m)\) operator is controlled by how a one-variable Cartier operator \(\Lambda_e\) acts on monomials \(D^j\) multiplied by the two polynomial profiles appearing in the recurrence: the block-constant profile \(S_b(z) = \sum_{e=0}^{b-1} z^e\) (\(s = 0\)) and the linear ramp \(E_b(z) = \sum_{e=0}^{b-1} e z^e\) (\(s = 1\)).

Using root-of-unity multisection \(\Lambda_e(Q)(1) = \frac{1}{b}\sum_{\zeta^b = 1} \zeta^{-e} Q(\zeta)\) together with \(S_b(\zeta) = 0\) for every \(b\)-th root of unity \(\zeta \ne 1\), we obtain the **leading-coefficient identity** for every \(j \ge 1\) and every \(0 \le e < b\):
- For \(s = 0\): \(\Lambda_e\bigl(D^j S_b(z) F(z^b)\bigr) = \bigl(b^j D^j + \text{lower degree in } D\bigr) F(z)\).
- For \(s = 1\): \(\Lambda_e\bigl(D^j E_b(z) F(z^b)\bigr) = \bigl(\tfrac{b - 1}{2} b^j D^j + \text{lower degree in } D\bigr) F(z)\).

This single calculation explains why the \((b, m)\) parameter space fractures into three fundamentally different algebraic and dynamical regimes modulo a prime \(L \mid m\):

```mermaid
flowchart TD
    A["Cartier action on prefix-sum jets over Z/mZ (prime L | m)"] -->|"L | b"| B["Regime I: Nilpotent high jets"]
    A -->|"L nmid b"| C["Leading coeff b^j is a unit in F_L"]
    B --> B1["Finite p-adic jet module (m = p^k)"]
    B1 --> B2["Finite-state Markov chain; rational bubble share"]
    B1 --> B3["b=2 vs odd p parity anomaly in (b-1)/2 * b^j"]
    C -->|"L | (b-1)"| D["Regime II: Prefix sums vanish mod L"]
    C -->|"L nmid (b-1)"| E["Regime III: Invertible infinite jet tower"]
    D --> D1["Local SL_2(F_L) walk; b-automatic; equidistributed"]
    D --> D2["Bubbles possible for non-blank boundaries"]
    E --> E1["No bubbles from any nonzero top edge"]
    E --> E2["Unbounded L-adic period growth; non-b-automatic"]
```

---

### 3. Load-Bearing Specifics: Exact Theorems, Parameter Anomalies, and Computable Invariants

#### 3.1. Regime I (\(b = p^r, m = p^k\)): Finite-State Markov Chains, Rationality of Bubble Shares, and \(p\)-adic Dynamics

When \(b = p^r\) and \(m = p^k\), the leading coefficients \(b^j\) and \(\frac{b-1}{2} b^j\) vanish modulo \(p^k\) as soon as \(r j \ge k\) (or \(r j - 1 \ge k\) for \(\frac{b-1}{2} b^j\) when \(p = 2\)). More strongly, the finite-difference expansion of the multisection polynomials shows that the \(p\)-adic valuation of the coefficient of \(D^t\) in \(\Lambda_e(D^j S_b(z) F(z^b))\) grows linearly in \(2t - j\), so the \(\mathbb{Z}/p^k\mathbb{Z}\)-submodule \(J_{b, p^k}\) generated by the Cartier orbit of \((\mathcal{R}_\infty, \mathcal{P}_\infty)\) in \((\mathbb{Z}/p^k\mathbb{Z})[D_x, D_y]\cdot\{\mathcal{R}_\infty, \mathcal{P}_\infty\}\) is **finitely generated**, hence a **finite set** \(\Sigma_{b, p^k}\).

This yields three concrete consequences:

1. **Christol–Denef–Lipshitz Automaticity.** In characteristic \(p\) (for \(b = p^r, m = p\)), the Mahler substitution \(z \mapsto z^{p^r}\) is a power of the Frobenius endomorphism, turning the \(\mathrm{SL}_2\) Mahler equation into a system of algebraic equations over \(\mathbb{F}_p(x, y)\). By the multivariate Christol theorem (Salon, 1987; Sharif–Woodcock, 1988) and its modulo-\(p^k\) lift (Denef–Lipshitz, 1987), the 2D array \((R(p, q), P(p, q)) \pmod{p^k}\) is **\(p\)-automatic**.
2. **Exact Rationality Theorem for Prime-Power Bubble Shares (Deduction).** Identifying a uniformly random point in \([0, 1]^2\) with an i.i.d. sequence of base-\(b\) digit pairs \((e_t, f_t) \in \{0, \dots, b - 1\}^2\) induces a finite-state Markov chain on \(\Sigma_{b, p^k}\) with transition matrix \(M_{b, p^k} = \frac{1}{b^2}\sum_{e, f} P_{e, f}\), where \(P_{e, f}\) is the deterministic action of \(\Lambda_{e, f}\). The set of bubble states \(\mathcal{B}_{b, p^k} \subset \Sigma_{b, p^k}\) is the largest closed (absorbing) subset of \(\{s : P(s) = 0 \text{ and } T_e(s) = 0 \ \forall e\}\). Therefore, the bubble share \(\mu(p^r, p^k)\) is the absorption probability into \(\mathcal{B}_{b, p^k}\) starting from the level-0 state \(s_0\), obtained by solving the rational linear system \((I - Q)h = r\) on the transient states. **Every prime-power bubble share \(\mu(p^r, p^k)\) is an exact rational number.**
   - *Anchoring to baseline data:* For \((b, m) = (2, 2)\), the growth rate of regions in OEIS A328078 is strictly below \(4^n\), meaning \(\mathcal{B}_{2, 2}\) is the unique recurrent class reachable from \(s_0\) and \(\mu(2, 2) = 1\). For \((b, m) = (2, 8)\), the baseline computation reports \(\mu(2, 8) = 17/40\) and observes that cell fates are decided by the parity of \(X^2 Y^2 P\) once all other order-\(\le 2\) prefix sums are even. In our Markov framework, lifting from mod \(2\) to mod \(8\) splits the fiber above \(\mathcal{B}_{2, 2}\) into at least two disjoint recurrent classes separated by a conserved mod-2 invariant (the parity of \(X^2 Y^2 P\)): one is \(\mathcal{B}_{2, 8}\) and the other is a **non-bubble recurrent trap**. The fraction \(17/40\) is literally the hitting probability of \(\mathcal{B}_{2, 8}\) from \(s_0\).
   - *Testable prediction:* The reported share \(\mu(2, 16) \approx 0.2138787\) must be an **exact rational number** (computable by exact rational elimination on the truncated mod-16 jet automaton, which requires only jet orders up to \(j \le 3\) with 2-adic weight bounds).
3. **The \(p\)-adic Basin of Attraction (Conjecture).** Since \(B_{k+1} \subseteq B_k\) for the bubble unions \(B_k \subset [0, 1]^2\) modulo \(p^k\), the limit \(\mu_\infty(p^r) = \lim_{k \to \infty} \mu(p^r, p^k)\) equals the Haar measure of the set of points whose nested cell states \((R_n, P_n)\) satisfy \(v_p(R_n) \to \infty\) and \(v_p(P_n) \to \infty\)—that is, the **\(p\)-adic basin of attraction of \((0, 0)\)** for the profinite Cartier cocycle over \(\mathbb{Z}_p\). Note that no single finite-level cell can be a bubble over \(\mathbb{Z}_p\) (since \(R_n, P_n\) are positive integers over \(\mathbb{Z}\)), yet \(\mu_\infty\) could a priori be positive if \(v_p(R_n), v_p(P_n) \to \infty\) on a positive-measure set. Based on the near-halving ratio \(\mu(2, 16)/\mu(2, 8) \approx 0.2138787 / 0.425 \approx 0.5032\), we conjecture that \(\mu(2, 2^k)\) decays geometrically (roughly as \(c \cdot 2^{-k}\)) and that \(\mu_\infty(2) = 0\).

#### 3.2. Parameter-Regime Anomaly: The \(b = 2\) vs. Odd Prime \(b = p \ge 3\) Parity Split

Our leading-coefficient formula \(\frac{b-1}{2} b^j\) for the \(s = 1\) term exposes an unexpected structural anomaly between \(b = 2\) and every odd prime \(b = p \ge 3\):
- For \(b = 2\), \(\frac{b-1}{2} 2^j = 2^{j-1}\) has \(2\)-adic valuation \(j - 1\). At \(m = 2\) (\(k = 1\)), the \(j = 1\) prefix sums \(X\) and \(Y\) **survive** modulo \(2\), so inter-block coupling persists across the entire grid in Conant's gasket.
- For **every odd prime \(b = p \ge 3\)**, \(\frac{p-1}{2}\) is an integer, so \(\frac{p-1}{2} p^j\) has \(p\)-adic valuation \(j\). Consequently, at \((b, m) = (p, p)\), **both** \(s = 0\) and \(s = 1\) leading coefficients vanish at \(j = 1\)!

Algebraically, this happens because \(T_e(p_0, q_0)\) is linear in \(e\), and any linear function summed over \(0 \le e < p\) vanishes identically modulo an odd prime \(p\). Thus, for all \(n \ge 1\) at \((b, m) = (p, p)\), every \(p\)-block sum of \(R_n\) and \(P_n\) along any row or column is \(0 \pmod p\), which means **the prefix sums \(X\) and \(Y\) completely decouple beyond the immediate \(p\)-block**!

*Verified finite-level calculation for \((b, m) = (3, 3)\):* Starting from the blank framed page \((1, 1)\):
- At level 1, cell \((1, 1)\) has \(P_1 = 0, R_1 = 2, XP_1 = 2\), giving \(T_e(1, 1) \equiv 0 \pmod 3\) for all \(e \in \{0, 1, 2\}\).
- At level 2, the 9 children of \((1, 1)\) have \(R_2 = 0\) and \(P_2(3+e, 3+f) \equiv 2(1+e) \pmod 3\), which is \((2, 1, 0)\) across \(e = 0, 1, 2\).
- By exact \(3\)-block cancellation, \((XP_2)(5, 3+f) \equiv 2 + 1 \equiv 0 \pmod 3\) and \((YT_{e'})(5, 3+f) \equiv 0 \pmod 3\) for all \(f \in \{0, 1, 2\}\). Hence the three level-2 cells \((5, 3), (5, 4), (5, 5)\) (total area \(1/27\)) are **permanent bubbles**, verified purely locally without tracking global prefix sums.

This predicts that the state-space complexity of the \((p, p)\) Markov chain for odd primes \(p \ge 3\) is dramatically lower than naive extrapolation from \(b = 2\) would suggest, and invites direct computation of \(\mu(3, 3)\) and \(\mu(3, 9)\) to test whether \(\mu(3, 3) = 1\) or \(< 1\).

#### 3.3. Regime II (\(L \mid (b - 1), L \nmid b\)): Equidistribution and the Boundary-Relaxation Crack

When \(L \mid (b - 1)\), the coefficient \(B = b - 1\) vanishes modulo \(L\), eliminating \(X\) and \(Y\) entirely. The operator reduces to a purely local 0-jet cocycle in \(\mathrm{SL}_2(\mathbb{F}_L)\):
\[
\begin{pmatrix} R(bp+e, bq+f) \\ P(bp+e, bq+f) \end{pmatrix} = \begin{pmatrix} 1 & 0 \\ f & 1 \end{pmatrix} \begin{pmatrix} 1 & e \\ 0 & 1 \end{pmatrix} \begin{pmatrix} R(p, q) \\ P(p, q) \end{pmatrix} \pmod L.
\]
Two exact structural consequences follow:
1. **\(b\)-Automaticity and Exact Equidistribution (Deduction).** The sequence \((R, P) \pmod L\) is computed by a finite \(b\)-automaton with \(L^2 - 1\) reachable states on the blank page. Since \(b \ge 2\), the transition matrices include the two Steinberg generators \((e, f) = (1, 0), (0, 1)\) of \(\mathrm{SL}_2(\mathbb{F}_L)\) and the identity \((0, 0)\). The resulting Markov chain on \(\mathbb{F}_L^2 \setminus \{(0, 0)\}\) is irreducible, aperiodic, and doubly stochastic (every transition is a bijection). Hence \((R, P) \pmod L\) converges exponentially fast to the **uniform distribution** on \(\mathbb{F}_L^2 \setminus \{(0, 0)\}\), yielding an exact asymptotic density of \(\frac{L - 1}{L^2 - 1} = \frac{1}{L + 1}\) for blank vertical segments (\(P \equiv 0 \pmod L\)).
2. **Explicit Boundary-Relaxation Counterexample (Verified).** Because prefix sums vanish, the arbitrary-boundary no-bubble theorem fails cleanly here. Take the smallest case \((b, m) = (3, 2)\) (\(L = 2 \mid b - 1\), \(L \nmid b\)) at level \(n_0 = 1\): choose a starting picture with every top-edge piece nonzero (\(h(p, 0) = 1\)), set \(h(p, 1) = 1\) (so \(P(p, 1) = 0 \pmod 2\)), and set \(v(0, 1) = v(1, 1) = 1\) (so \(R(1, 1) = 0 \pmod 2\)). Then cell \((1, 1)\) has \((R, P) = (0, 0) \pmod 2\) and is an immediate permanent bubble.

#### 3.4. Regime III (\(L \nmid b(b - 1)\)): Infinite Jet Obstruction and Breakdown of \(b\)-Automaticity

When \(L \nmid b(b - 1)\), both \(b\) and \(B = b - 1\) are units in \(\mathbb{F}_L^\times\). Applying \(\Lambda_{0, 0}\) repeatedly to \(\mathcal{P}_\infty\) increases the \((D_x, D_y)\)-degree of the \(\mathcal{P}_\infty\)-coefficient by \((+1, +1)\) at every step, with nonzero leading coefficients in \(\mathbb{F}_L^\times\). Beyond reproducing the baseline no-bubble obstruction (the Cartier shift on the jet tower has trivial kernel), this drives a qualitative complexity phase transition: **the breakdown of \(b\)-automaticity**.

*Mechanism and verified \((b, L) = (2, 3)\) test:* By standard Myhill–Nerode theory (Allouche–Shallit, 2003), any base-\(b\) finite automaton computing a purely periodic 1D sequence of minimal period \(M\) with \(\gcd(M, b) = 1\) requires at least \(M\) states. In Regime III, decimated rows acquire binomial-coefficient terms \(\binom{m}{d} \pmod L\) whose minimal periods grow as powers of \(L\) (by Lucas's theorem):
- For \((b, L) = (2, 3)\), row \(q = 0\) has \(R(p, 0) = 1 + p\) (period \(3\)); row \(q = 2\) has \(R(2p+e, 2) = (1+p) + (2p + \binom{p}{2}) + e(2+p)\) (quadratic in \(p\)); and row \(q = 6\) accumulates \((XP)(p, 3)\), producing a cubic binomial term \(\binom{\lfloor p/2 \rfloor}{3} \pmod 3\), whose minimal period in \(m = \lfloor p/2 \rfloor\) jumps to \(9 = 3^2\).
- *Conjecture (Non-\(b\)-Automaticity in Regime III):* For every \((b, L)\) with \(L \nmid b(b - 1)\), the \(L\)-part of the minimal period of the decimated rows \(m \mapsto R(b^k m, q_k) \pmod L\) along the \(f = 1\) (or \(f = b - 1\)) branch grows unboundedly as \(L^{r(k)} \to \infty\), proving that \((R, P) \pmod L\) is **not \(b\)-automatic** (and is instead a genuinely transcendental 2D \(b\)-Mahler sequence over \(\mathbb{F}_L(x, y)\)). This can be tested directly on small coprime pairs such as \((2, 3)\) and \((2, 5)\) by computing the rank of the Cartier-orbit Hankel matrices across levels \(n = 1, \dots, 8\).

---

### 4. Summary of Provenance, Assumptions, and Falsifiability

To keep the distinction between established results, verified deductions, and open conjectures explicit:

| Claim / Structure | Provenance | Exact Hypotheses | Falsification / Verification Test |
| :--- | :--- | :--- | :--- |
| Conant's gasket (\(2, 2\)) dissection & region g.f. | Prior art (Conant 2019; McIlroy 2023; OEIS A328078) | \(b = 2, m = 2\), blank framed page | Already established; \(\mu(2, 2) = 1\) follows from growth rate \(< 4^n\). |
| \(\mathrm{SL}_2(\mathbb{Z}[[x, y]])\) Mahler equation & \(\mathrm{SL}_d\) lift | Verified algebraic deduction | Any \(b \ge 2\), any commutative ring \(R\) | Fails if any level-\(n\) coefficient disagrees with the truncated product \(\prod_{k=0}^{n-1} A_b(x^{b^k}, y^{b^k})\). |
| Rationality of \(\mu(p^r, p^k)\) via finite \(p\)-adic jet Markov chain | Verified algebraic deduction | Prime power \(b = p^r, m = p^k\) | Construct the exact finite transition matrix \(M_{2, 8}\) and \(M_{2, 16}\); verify \(17/40\) and extract the exact rational for \(\mu(2, 16) \approx 0.2138787\). |
| Odd-prime local decoupling at \((p, p)\) & level-2 bubbles at \((3, 3)\) | Verified deduction & hand calculation | Odd prime \(b = p \ge 3, m = p\) | Fails if any \(p\)-block sum of \(R_n\) or \(P_n\) is nonzero mod \(p\) for \(n \ge 1\), or if \((5,3),(5,4),(5,5)\) are crossed at level \(\ge 3\) for \((3, 3)\). |
| Regime II equidistribution (\(\frac{1}{L+1}\) blank density) & \((3, 2)\) boundary counterexample | Verified deduction | \(L \mid (b - 1), L \nmid b\) | Compute empirical \((R, P) \pmod L\) frequencies at \(n = 6\text{--}8\) for \((3, 2)\) and \((4, 3)\); deviations beyond spectral-gap decay falsify equidistribution. |
| Geometric decay \(\mu(2, 2^k) \sim c \cdot 2^{-k}\) and \(\mu_\infty(p^r) = 0\) | Untested conjecture | \(b = p^r, m = p^k, k \to \infty\) | Falsified if \(\mu(2, 2^k)\) stabilizes to a positive constant or if \(v_2(R_n), v_2(P_n)\) exhibit positive drift on a positive-measure set. |
| Non-\(b\)-automaticity in Regime III via unbounded \(L\)-adic period growth | Partially verified (up to period \(9\) at \((2, 3)\)); general case conjectured | \(L \nmid b(b - 1)\), blank page | Falsified if accidental mod-\(L\) cancellations cap the binomial degree in \(p\) along all branches \(q_k\), or if the Cartier-orbit rank saturates at a finite value. |

**Key limitations and edge cases.** First, for **composite moduli \(m\)** with mixed prime factors (e.g. \(m = 6\) at \(b = 2\), where \(2 \mid b\) and \(3 \nmid b\)), the Chinese Remainder Theorem splits the state space into a direct product of Regime I and Regime III components; a cell is a bubble mod \(m\) only if it is simultaneously a bubble modulo every prime-power factor \(p^k \parallel m\), so any single coprime prime factor \(L \nmid b\) forces \(\mu(b, m) = 0\) on the blank page even when \(p\)-adic bubbles abound modulo \(p^k\). Second, our non-\(b\)-automaticity argument in Regime III requires ruling out systematic mod-\(L\) cancellations of the leading binomial coefficient at arbitrary depth \(k\) (as we observed occurring accidentally at \(f = 0\), \(q = 2\) for \((2, 3)\) before reappearing at \(f = 1\)); proving non-cancellation along a fixed branch \(q_k\) for all \(L \nmid b(b - 1)\) remains an open algebraic step. Third, in the \(d \ge 3\) unipotent \(\mathrm{SL}_d\) generalization, whether the prime-power bubble share \(\mu_d(2, 2)\) remains \(1\) or drops strictly below \(1\) already at \(m = 2\) is completely open and directly testable by finite-state jet enumeration.

## Evidence and Assessment

### Key Strengths

* **Exact, parsimonious $\mathrm{SL}_2(\mathbb{Z}[[x, y]])$ Mahler cocycle formulation (Section 1):** Reformulating the $(b, m)$ ray-crossing recurrence via the second-difference generating functions $\widetilde{\mathcal{R}}_n = (1 - x)(1 - y)\mathcal{R}_n$ and $\widetilde{\mathcal{P}}_n = (1 - x)(1 - y)\mathcal{P}_n$ yields a compact unipotent shear matrix $A_b(x, y) \in \mathrm{SL}_2(\mathbb{Z}[[x, y]])$ that preserves the non-commuting ray-addition order (verticals before horizontals) and converges $(x, y)$-adically to a 2D Mahler functional equation for the blank framed page. Independent symbolic and numerical checks confirm the algebraic shear identity $\Phi_b(z) = \frac{z - z^b}{(1 - z)(1 - z^b)}$, the finite-level congruence modulo $(x^{b^{n+1}}, y^{b^{n+1}})$ on both blank and arbitrary level-$n$ inputs for $b \in \{2, 3\}$, the stabilization of $(\mathcal{R}_n, \mathcal{P}_n)$ to $(\mathcal{R}_\infty, \mathcal{P}_\infty)$ on the blank page, the exact numerical benchmark values at $b = 2, n = 2$ ($R_2(2, 0) = 3$, $R_2(3, 0) = 4$, $P_2(2, 2) = 6$), and the immediate extension of the recurrence to any unital commutative ring $R$. This structural correspondence is genuinely novel relative to the existing Conant-gasket literature (Conant 2019; McIlroy 2023).
* **Discovery and verification of the $b = 2$ vs. odd-prime $b = p \ge 3$ parity anomaly (Section 3.2):** The Cartier leading-coefficient formulas $b^j$ ($s = 0$) and $\frac{b - 1}{2} b^j$ ($s = 1$)—independently verified symbolically for $b \le 6, j \le 4$—expose a genuine, non-obvious structural split between $b = 2$ (where $j = 1$ inter-block coupling survives modulo $2$) and every odd prime $b = p \ge 3$ (where all four $p$-block sums of $R_n$ and $P_n$ vanish identically modulo $p$ for $n \ge 1$, decoupling $X$ and $Y$ beyond the immediate $p$-block). Independent first-principles simulations confirm the $p$-block cancellations for $(3, 3)$ and $(5, 5)$, the hand-calculated level-$1$ and level-$2$ values for $(3, 3)$, the permanent level-$2$ bubbles at $(5, 3), (5, 4), (5, 5)$ (area $1/27$), and the collapse of the odd-prime $(p, p)$ dynamics to a $5$-tuple local state space in $\mathbb{F}_p^5$ (with exact finite-state enumeration yielding $\mu(3, 3) = 1$ and $\mu(5, 5) = 1$).
* **Rigorous Regime II ($L \mid (b - 1), L \nmid b$) characterization and boundary-relaxation counterexample (Section 3.3):** The reduction to a local $\mathrm{SL}_2(\mathbb{F}_L)$ cocycle, the $b$-automaticity on the $L^2 - 1$ nonzero states, the ergodicity and exponential convergence of the doubly stochastic walk to the uniform distribution on $\mathbb{F}_L^2 \setminus \{(0, 0)\}$, the exact asymptotic blank-vertical density $\frac{1}{L + 1}$, and the minimal level-$1$ non-blank counterexample at $(b, m) = (3, 2)$ are all independently verified across multiple $(b, L)$ pairs.
* **Accurate prime-power jet-order bound for $(2, 16)$ and qualitative splitting structure at $(2, 8)$ (Section 3.1):** Independent Howell-form / $2$-adic weight closure of the minimal $\mathbb{Z}/2^k\mathbb{Z}$-module $J_{2, 2^k}$ confirms finite generation for $m \in \{2, 4, 8, 16\}$ (and $(3, 3)$), verifies that individual jet orders $j \le 3$ (specifically $a, c \le 3, a + c \le 4$, $22$ active monomials) suffice for $(2, 16)$, confirms that $4 X^2 Y^2 P \pmod 8$ is the unique order-$4$ jet entering modulo $8$, and confirms (on the dual cell-jet chain) that the $(2, 8)$ state space splits into exactly two recurrent classes—a single bubble state and a $151$-state non-bubble trap. (Note: exact recovery of $17/40$ from the $743{,}748$-state dual $(2, 8)$ chain, exact rational evaluation of $\mu(2, 16)$, and a general proof of finite generation of $J_{b, p^k}$ for arbitrary $(p, r, k)$ were not independently verified.)
* **Sound composite-modulus reduction via CRT (Section 4):** Because the baseline recurrence and bubble condition are strictly $\mathbb{Z}$-linear, reduction modulo prime-power factors commutes with the dynamics, confirming that any prime factor $L \mid m$ with $L \nmid b$ forces $\mu(b, m) = 0$ on the blank page.

---

### Prioritized Issues

#### **[CRITICAL]**

1. **Digit-ordering reversal and ill-typed bubble predicates in the Regime I Markov chain (Section 3.1):**
   The proposal constructs the finite-state Markov chain for prime-power bubble shares on the Cartier orbit $\Sigma_{b, p^k} \subset (\mathbb{Z}/p^k\mathbb{Z})[D_x, D_y]\cdot\{\mathcal{R}_\infty, \mathcal{P}_\infty\}$ using transitions $P_{e, f}$ given by the deterministic left-action of $\Lambda_{e, f}$. However, iterating $\Lambda_{e_n, f_n} \cdots \Lambda_{e_1, f_1}$ reads base-$b$ coordinates **least-significant-digit (LSB) first**, yielding $(b^n p + \sum_{t=1}^n e_t b^{t-1},\, b^n q + \sum_{t=1}^n f_t b^{t-1})$, which refines $b$-adic arithmetic progressions across the grid rather than descending from a parent cell $(p, q)$ to its nested children $(bp + e, bq + f)$ (**MSB-first**). Consequently, bubble cells do **not** form absorbing states under $s \mapsto \Lambda_{e, f} s$ (for example, at $(3, 3)$, the permanent level-$2$ bubble $(5, 3)$ is moved by a subsequent $\Lambda_{e_3, f_3}$ to $(9 e_3 + 5, 9 f_3 + 3)$ outside the bubble). Moreover, states in $\Sigma_{b, p^k}$ are formal power-series combinations rather than evaluated cell-jet vectors, leaving the bubble condition "$P(s) = 0$ and $T_e(s) = 0\ \forall e$" ill-typed as written. Independent computation at $(2, 2)$ confirms the structural mismatch: the primal Cartier orbit under $\Lambda_{e, f}$ has $605$ reachable states, whereas the actual MSB-first cell-descent chain has $35$ reachable states.

---

#### **[MAJOR]**

1. **False implication from non-$b$-automaticity to transcendence over $\mathbb{F}_L(x, y)$ in Regime III (Section 3.4):**
   Section 3.4 asserts that proving non-$b$-automaticity of $(R, P) \pmod L$ when $L \nmid b(b - 1)$ proves that it is "a genuinely transcendental 2D $b$-Mahler sequence over $\mathbb{F}_L(x, y)$." This inference is mathematically false. By the multivariate Christol theorem (Salon, 1987; Sharif–Woodcock, 1988), algebraicity over $\mathbb{F}_L(x, y)$ is equivalent to **$L$-automaticity**, not $b$-automaticity. When $L \nmid b$, non-$b$-automaticity does not even exclude rationality: the rational function $F(x, y) = \frac{1}{1 - x - y} = \sum_{p, q \ge 0} \binom{p+q}{q} x^p y^q \in \mathbb{F}_3[[x, y]]$ satisfies the 2D $2$-Mahler equation $F(x, y) = \frac{1 - x^2 - y^2}{1 - x - y} F(x^2, y^2)$, is non-$2$-automatic, and has decimated rows $m \mapsto \binom{2^k m + q_k}{q_k} \pmod 3$ whose $3$-adic minimal periods grow unboundedly as $3^{\lfloor \log_3 q_k \rfloor + 1} \to \infty$, yet $F(x, y)$ is rational over $\mathbb{F}_3(x, y)$.

2. **Misapplication of Denef–Lipshitz (1987) to lift $p$-automaticity from modulo $p$ to modulo $p^k$ (Section 3.1):**
   Section 3.1 correctly notes that at $b = p^r, m = p$, the Frobenius identity $z \mapsto z^{p^r}$ converts the $\mathrm{SL}_2$ Mahler equation into an algebraic system over $\mathbb{F}_p(x, y)$, allowing multivariate Christol's theorem to apply. However, citing Denef–Lipshitz (1987) as a "modulo-$p^k$ lift" to deduce $p$-automaticity modulo $p^k$ for $k \ge 2$ mischaracterizes that theorem's hypotheses. Denef–Lipshitz (1987) applies to modulo-$p^k$ reductions of power series that are **algebraic over $\mathbb{Z}_p[x, y]$** (or diagonals of rational functions). Over $\mathbb{Z}_p$ and $\mathbb{Z}/p^k\mathbb{Z}$ ($k \ge 2$), $z \mapsto z^{p^r}$ is not Frobenius, and $(\mathcal{R}_\infty, \mathcal{P}_\infty)$ is not shown to be algebraic over $\mathbb{Z}_p(x, y)$.

3. **Incomplete proof of finite generation and nilpotency for the coupled 2D jet module $J_{b, p^k}$ (Sections 2 & 3.1):**
   * In Section 2, the leading-coefficient identity does not by itself imply nilpotency of high jets in Regime I: because the recurrence multiplies by $(b - 1)D_x$ and $(b - 1)D_y$, the sub-leading $D^{j-1}$ term of $\Lambda_e(D^j S_b(z))$ is promoted back to degree $D^j$ (e.g., at $b = 2, j = 2, e = 1$, $\Lambda_1(D^2 S_2(z))\cdot D = 4D^3 + 3D^2 \equiv D^2 \pmod 2$). Likewise, in Regime II, the leading-coefficient identity is not the operative mechanism (at $(3, 2)$, both leading coefficients are $1 \pmod 2$, and prefix sums vanish solely because $B = b - 1 \equiv 0 \pmod L$).
   * In Section 3.1, the $p$-adic valuation bound (linear growth in $2t - j$) is asserted only for $S_b(z)$ ($s = 0$) and is strictly false as stated for the linear ramp $E_b(z)$ ($s = 1$) at $b = 2$, where direct computation shows $v_2(c_t)$ drops to $2t - j - 1$ (e.g., $j = 1, t = 1 \Rightarrow v_2 = 0$; $j = 2, t = 2 \Rightarrow v_2 = 1$; $j = 3, t = 2 \Rightarrow v_2 = 0$). No general proof for arbitrary $(p, r, k)$ is given showing that valuation growth in the coupled 2D $(S_b, E_b)$ recurrence dominates the $+1$ degree increments in both variables.

4. **Invalid deduction of $\mu(2, 2) = 1$ from OEIS A328078 and misstated epistemic status (Sections 3.1 & 4):**
   Section 3.1 and the Section 4 provenance table claim as "Already established" that the region growth rate $< 4^n$ in OEIS A328078 implies $\mathcal{B}_{2, 2}$ is the unique recurrent class reachable from $s_0$ and $\mu(2, 2) = 1$. This fails on two grounds:
   * **Conjectural status & indexing mismatch:** The rational generating function and order-$12$ linear recurrence on OEIS A328078 (yielding $\approx 1.961983^k$ for single-pass generations, or $\approx 3.849377^n < 4^n$ for the even bisection OEIS A328080 corresponding to level $n$ of the $(2, 2)$ operator) are explicitly listed as **conjectures**, not proven theorems, and are not proven in McIlroy (2023).
   * **Logical non sequitur:** Even if proven, a region growth rate $< 4^n$ does not imply $\mu = 1$ (or uniqueness of the recurrent class). A single new segment increments the region count by $1$ while crossing arbitrarily many $2^{-n} \times 2^{-n}$ cells (for instance, adding only vertical lines yields $2^n \ll 4^n$ regions yet $\mu = 0$; in $(2, 2)$ at $n = 6$, there are $1{,}201$ regions versus $3{,}083$ crossed cells).

5. **Unproven identification of $\bigcap_k B_k$ with the pointwise $p$-adic basin of attraction (Section 3.1):**
   Section 3.1(3) asserts that $\mu_\infty(p^r) = \lim_{k \to \infty} \mu(p^r, p^k)$ equals the Haar measure of $\{x \in [0, 1]^2 : v_p(R_n(x)) \to \infty \text{ and } v_p(P_n(x)) \to \infty\}$. While $B_{k+1} \subseteq B_k$ and the inclusion $\bigcap_{k \ge 1} B_k \subseteq \{x : v_p(R_n(x)), v_p(P_n(x)) \to \infty\}$ hold immediately, the converse inclusion—that pointwise $p$-adic vanishing along a single infinite branch implies that for every $k$ some finite-level ancestor subsquare has *all* descendants vanishing modulo $p^k$—is neither proved nor justified.

6. **Severe unaddressed state-space explosion in exact rational elimination for $(2, 8)$ and $(2, 16)$ and intractability of testing geometric decay (Sections 3.1 & 4):**
   The proposal claims that $\mu(2, 16) \approx 0.2138787$ is directly computable by exact rational elimination on the truncated mod-$16$ jet automaton and conjectures $\mu(2, 2^k) \sim c \cdot 2^{-k}$ (extrapolated from a single non-unit step $k = 3 \to 4$, since $\mu(2, 2) = \mu(2, 4) = 1$). Independent enumeration of the dual cell-jet chain shows rapid state-space explosion: $|\Sigma_{2, 2}| = 35$, $|\Sigma_{2, 4}| \approx 3.5 \times 10^3$, $|\Sigma_{2, 8}| = 743{,}748$ (ambient $2^{30}$), and at $(2, 16)$ the minimal ambient module already has size $2^{47} \approx 1.41 \times 10^{14}$. Without any state-space reduction or automaton-minimization mechanism, exact rational elimination for $(2, 16)$ is computationally prohibitive, and the proposal never constructs a reduced transition matrix to reproduce $17/40$ for $(2, 8)$. Empirically distinguishing geometric decay to $0$ from stabilization at a small positive $\mu_\infty(2) > 0$ requires $k \ge 5$ ($m \ge 32$, ambient $> 2^{65}$), where neither exact enumeration nor Monte Carlo sampling (lacking a computable criterion separating permanent absorption from long transients) is feasible as specified.

7. **Under-specified, internally contradictory $d \ge 3$ generalization and ambiguity of $\mu_d(2, 2)$ (Sections 1 & 4):**
   * Section 1 provides no explicit $d$-dimensional cubical recurrence, boundary conditions, or formal definition of a $d$-dimensional bubble. Furthermore, its prose for cyclic coupling ("the cyclically **preceding** family," $i - 1 \pmod d$) contradicts its matrix formula $U_i(\phi) = I_d + \phi E_{i, i+1}$ (the cyclically **succeeding** family, $i + 1 \pmod d$, with $\bmod\ d$ omitted); at $d = 3$, these yield different degree-$2$ versus degree-$3$ products in $A_{b, 3}$.
   * Section 4 treats $\mu_d(2, 2)$ as a single open quantity "directly testable by finite-state jet enumeration." Independent first-principles testing at $(d, b, m) = (3, 2, 2)$ shows that the two variants immediately collapse to opposite extremes: all-other coupling freezes trivially at level $0$ with $\mu_3^{\text{all-other}}(2, 2) = 1$ (and similarly for every odd $d \ge 3$), whereas cyclic coupling has a $673$-state jet orbit that never reaches $(0, 0, 0)$, giving $\mu_3^{\text{cyclic}}(2, 2) = 0$. Moreover, the testability claim inherits the LSB-first vs. MSB-first mismatch and encounters immediate combinatorial explosion at $d = 4$ (ambient space $2^{256}$; BFS exceeds $20{,}000$ states without closing for both variants).

8. **Operational under-specification and finite-vs.-asymptotic gap in testing Regime III non-$b$-automaticity (Sections 3.4 & 4):**
   Section 3.4 proposes testing Regime III non-$b$-automaticity on $(2, 3)$ and $(2, 5)$ by computing "the rank of the Cartier-orbit Hankel matrices across levels $n = 1, \dots, 8$," without defining the row/column indexing of those matrices or a rank criterion. Furthermore, finite-level checks up to $n = 8$ yield only lower bounds on automaton state count and cannot rule out higher-depth mod-$L$ cancellations; independent simulation of $(2, 3)$ through level $11$ ($2048 \times 2048$) along $q_k = 2^k - 1$ shows that the $3$-part of the minimal period plateaus at $9$ across four consecutive levels ($k = 3, 4, 5, 6$). In addition, formal $(+1, +1)$ degree growth under $\Lambda_{0, 0}$ does not establish that $\mathbb{F}_L[D_x, D_y]\cdot\{\mathcal{R}_\infty, \mathcal{P}_\infty\}$ is a free $\mathbb{F}_L[D_x, D_y]$-module inside $\mathbb{F}_L[[x, y]]$.

---

#### **[MINOR]**

1. **Misstated discrete cochain terminology, crossing-jump wording, and truncation imprecision (Section 1):**
   Calling $(\partial_y v, \partial_x h)$ "vertex-supported 2-cochain components" misstates standard cubical cohomology (2-cochains are scalar functions supported on 2-cells/faces, and the coboundary of the 1-cochain $(v, h)$ is $\partial_x v - \partial_y h$, whereas $\partial_y v$ and $\partial_x h$ are two vertex-supported 0-cochains). No cochain complex or coboundary operator is defined, and this geometric gloss plays no load-bearing role in Sections 2–3. In addition, because old lines retain their colours when later rays cross them, $\partial_y v$ and $\partial_x h$ record only crossings with lines existing when the segment was created rather than all level-$n$ crossings, and $(\widetilde{\mathcal{R}}_n, \widetilde{\mathcal{P}}_n)$ equals $(\partial_y v, \partial_x h)$ only modulo $(x^{b^n}, y^{b^n})$ under implicit zero-padding $v(p, -1) = h(-1, q) = 0$.

2. **Technical flaws in the Section 2 multisection proof and module wording (Section 2):**
   * The quoted multisection formula $\Lambda_e(Q)(1) = \frac{1}{b}\sum_{\zeta^b = 1} \zeta^{-e} Q(\zeta)$ cannot be evaluated at $z = 1$ for $Q(z) = D(z)^j S_b(z)$ or $D(z)^j E_b(z)$ because $D(z) = \frac{z}{1 - z}$ has a pole of order $j \ge 1$ at $z = 1$; extracting the leading term requires a Laurent expansion of $\Lambda_e(Q)(w)$ as $w \to 1$.
   * Invoking $S_b(\zeta) = 0$ for $\zeta \ne 1$ is irrelevant to the leading pole and fails for $s = 1$, where $E_b(\zeta) = \frac{b}{\zeta - 1} \ne 0$ for all $\zeta \ne 1$.
   * Stating that iterating $\Lambda_{e, f}$ "generates a module over the polynomial ring $R[D_x, D_y]$" is inaccurate: it generates an $R$-submodule *contained in* $R[D_x, D_y]\{\mathcal{R}_\infty, \mathcal{P}_\infty\}$, which is not in general closed under multiplication by $D_x, D_y$ (e.g., in Regime II).

3. **Period-index slip for $(b, L) = (2, 3)$ at row $q = 6$ (Section 3.4):**
   Section 3.4 states that row $q = 6$ produces a cubic binomial term $\binom{\lfloor p/2 \rfloor}{3} \pmod 3$ "whose minimal period in $m = \lfloor p/2 \rfloor$ jumps to $9 = 3^2$." Direct computation shows that $m \mapsto R(2m, 6) \pmod 3$ has minimal period **$18$** (not $9$), while $R(2m + 1, 6)$ has period $9$; it is the further-decimated sequence $R(4m + r, 6)$ ($m = \lfloor \text{col}/4 \rfloor$) that uniformly has minimal period $9$ and exact cubic term $2\binom{m}{3} \pmod 3$.

4. **Parity of $X^2 Y^2 P$ is not conserved on the fiber above $\mathcal{B}_{2, 2}$ (Section 3.1):**
   Section 3.1(2) states that lifting from modulo $2$ to modulo $8$ splits the fiber above $\mathcal{B}_{2, 2}$ along a conserved mod-$2$ invariant, the parity of $X^2 Y^2 P$. Direct symbolic expansion of $(X^2 Y^2 P')(2p + e_0, 2q + f_0) \pmod 2$ contains the terms $X Y^2 R$, $X^2 Y P$, $X Y^2 P$, and $X Y R$, which are unconstrained on the fiber above $\mathcal{B}_{2, 2}$ (where only the six order-$\le(1, 1)$ generators vanish mod $2$). Thus $X^2 Y^2 P \pmod 2$ is conserved only on the strictly smaller sub-fiber where all other order-$\le 2$ prefix sums are already even (as stated in `co-scientist-brief.md`).

5. **Overstated claim that Cartier-shift kernel triviality reproduces the baseline Regime III no-bubble obstruction (Section 3.4):**
   Section 3.4 asserts that formal $(+1, +1)$ degree growth under $\Lambda_{0, 0}$ reproduces the baseline no-bubble obstruction via triviality of the Cartier-shift kernel. However, $\Lambda_{0, 0}$ acts on the infinite blank-page series $(\mathcal{R}_\infty, \mathcal{P}_\infty)$, whereas the defining feature of the baseline Regime III theorem is arbitrary starting pictures with nonzero top edge; even on the blank page, ruling out a finite-level bubble cell $(p, q)$ requires inverting a finite triangular binomial system back to $P(p, 0) = h(p, 0) \ne 0$, which formal degree growth under $\Lambda_{0, 0}$ does not carry out.

6. **Expositional compressions and overstated state-space complexity drop for odd primes $(p, p)$ (Section 3.2):**
   The proof sketch of $p$-block cancellation cites only $e$-linearity of $T_e$, omitting verification of the remaining three block sums ($\sum_f R'$, $\sum_f P'$, $\sum_e P'$), and the $(3, 3)$ permanence check omits the inductive closure showing that zero local jets regenerate at all levels $\ge 3$ (both omitted arguments are valid). In addition, the claim that odd-prime $(p, p)$ Markov-chain complexity is "dramatically lower" than extrapolation from $b = 2$ is overstated without specifying ambient jet dimension ($p^5$ vs. $p^8$): raw minimal automaton state counts still grow rapidly with $p$ ($35$ at $p = 2$, $99$ at $p = 3$, $1{,}641$ at $p = 5$), and in the formal Cartier jet module $(3, 3)$ has the same $6$ active monomials as $(2, 2)$ with a larger orbit.

7. **Omission of explicit bivariate Cartier transition formulas and $p$-adic weight truncation rules (Sections 2 & 3.1):**
   Sections 2 and 3.1 derive only 1D leading coefficients and omit the explicit bivariate transition formulas for $\Lambda_{e, f}(X^a Y^c R)$ and $\Lambda_{e, f}(X^a Y^c P)$ as well as the exact $p$-adic weight truncation rules defining the finite quotient module $J_{b, p^k}$, forcing any independent replication to reconstruct the full bivariate multisection machinery from scratch.

8. **Internal contradictions and omitted boundary hypotheses in the Section 4 provenance table and CRT wording (Section 4):**
   * Row 5 bundles Regime II equidistribution on $\mathbb{F}_L^2 \setminus \{(0, 0)\}$ with the $(3, 2)$ non-blank boundary counterexample under the single hypothesis "$L \mid (b - 1), L \nmid b$," omitting the blank-page initial condition required for equidistribution (which the bundled counterexample itself violates).
   * Row 2 lists "Any $b \ge 2$, any commutative ring $R$" as exact hypotheses for matching level-$n$ coefficients against $\prod_{k=0}^{n-1} A_b(x^{b^k}, y^{b^k})$, omitting both the blank-page initial condition $(R_0, P_0) = (1, 1)$ and the conversion to $(R_n, P_n)$ (applying the product to $(1, 1)^T$ and dividing by $(1 - x)(1 - y)$).
   * Describing CRT as splitting the state space into a "direct product" of Regime I and Regime III components is accurate for the ambient state space, whereas the reachable Cartier orbit from the blank page is in general a *subdirect* product.

## How this idea was made

No parent idea is recorded.

This idea was abandoned.

