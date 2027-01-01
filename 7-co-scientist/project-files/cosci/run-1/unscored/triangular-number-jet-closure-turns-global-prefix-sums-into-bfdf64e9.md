# Triangular-number jet closure turns global prefix sums into finite automata

**Goal:** Abstract & Intersectional Structure of the Conant Gasket
**Generated on:** December 31, 2026

---

## Abstract

The proposed framework lifts the $(b, m)$ Conant gasket ray-crossing recurrence over any associative unital ring $A$ to a factored $2 \times 2$ bivariate Mahler transfer matrix and Cartier section operators, establishing a Triangular-Number Jet Closure theorem for iterated prefix sums weighted by $b^{\binom{a}{2}+\binom{c}{2}}$ along with an asymmetric decoupling refinement for $R$-jets (deriving from first principles why $(2, 8)$ cell fates depend only on the parity of $X^2 Y^2 P$). This reveals a sharp dichotomy governed by whether $b$ is nilpotent in the center $Z(A)$: when $b$ is not nilpotent, the jet hierarchy never truncates and bubbles cannot form, whereas when $b^N = 0$ (for $\mathbb{Z}/m\mathbb{Z}$, precisely when $\operatorname{rad}(m) \mid b$), all active jets collapse onto the finite quarter-disk $\binom{a}{2}+\binom{c}{2} < N$. For finite rings in this nilpotent regime, subdivision reduces to a two-dimensional $b$-adic tree automaton and an absorbing Markov chain, proving that the bubble set is $b$-automatic with strictly rational measure and that non-$b$-adic denominators (such as $17/40$) imply infinitely many maximal bubbles bordering a transient fractal of Hausdorff dimension $\log_b \rho(M_Q)$. Finally, the framework predicts quadratic state-space growth over $\mathbb{Z}/p^\alpha\mathbb{Z}$, equicharacteristic collapse over $\mathbb{F}_p[t]/(t^\alpha)$, base compression for $b = p^v$, generalizations to non-commutative finite rings and $d \ge 3$ cubical grids, and a conjectured geometric decay $\mu_p(p^\alpha) \to 0$ in the profinite limit over $\mathbb{Z}_p$, accompanied by an exact finite-graph and linear-algebra verification protocol.

## Core Hypothesis and Innovations

### Conceptual Architecture: Why Global Prefix Sums Collapse Locally

In the baseline planar construction from `co-scientist-brief.md`, passing from a cell at level \(n\) to its \(b^2\) children at level \(n+1\) uses global strict prefix sums along both axes—horizontal summation across all columns to the left and vertical summation across all rows above. Because each subdivision step applies one horizontal sum and one vertical sum to the cumulative edge colors, predicting whether a cell will remain blank across all future levels naively requires knowing an infinite hierarchy of mixed iterated prefix sums.

The dynamics are governed by a competition between two elementary forces:

1. **Order increase:** Each subdivision step can raise the prefix-sum order along each axis by at most one.
2. **Base-scaling attenuation:** By the baseline section lemma applied along each axis, whenever an iterated prefix sum actually increases its order from \(a\) to \(a+1\), the leading higher-order term is multiplied by \(b^a\). Terms that do not increase the order require no higher prefix sums.

Because these attenuation factors accumulate multiplicatively across successive orders—\(b^0 \cdot b^1 \cdot b^2 \cdots b^{a-1} = b^{a(a-1)/2}\)—the cumulative weight grows quadratically with prefix-sum order as a sum of triangular numbers. Over any associative unital coefficient ring \(A\), this produces a sharp structural split controlled entirely by whether the image of \(b\) is nilpotent in the center of \(A\):

```mermaid
flowchart TD
    A["Ray-crossing operator over ring A"] --> B{"Is b nilpotent in the center of A?"}
    B -->|"No (some prime L divides m, L does not divide b)"| C["Unit regime mod L: jet tower never truncates"]
    C --> D["Triangular system locks cell to top edge (No bubbles)"]
    B -->|"Yes (b^N = 0 in A, e.g., rad(m) divides b)"| E["Nilpotent regime: active jets lie in finite quarter-disk"]
    E --> F["Finite filtered jet module and local tree automaton"]
    F --> G["Absorbing Markov chain on reachable jet states"]
    G --> H["Exact rational bubble measure via fundamental matrix"]
    G --> I["Transient boundary Hausdorff dimension from spectral radius"]
    E --> J["Ring anomalies: Z/p^a Z vs F_p[t]/(t^a) and base compression"]
```

In plain terms, when \(b\) is invertible modulo some prime dividing \(m\), prefix-sum information propagates across arbitrarily high orders without attenuation, locking every cell to the global top-edge boundary. When \(b\) is nilpotent in \(A\) (for \(\mathbb{Z}/m\mathbb{Z}\), precisely when every prime dividing \(m\) also divides \(b\)), cumulative powers of \(b\) annihilate all iterated prefix sums outside a finite quarter-disk of bidegrees. Once the hierarchy truncates, a cell's entire infinite future is determined locally by a finite tuple of modular residues, converting a global geometric subdivision process into a finite-state machine.

This connects the Conant gasket directly to four established mathematical areas: multidimensional automatic sequences (Salon's theorem [cite: 172] and Denef–Lipshitz theory for prime-power moduli), Cartier and section operators on formal power series, absorbing Markov chains [cite: 361, 362] on finite-state transducers, and \(p\)-adic path-set fractals [cite: 276].

---

### Exact Algebraic Formulation

#### 1. The Factored Two-Dimensional Mahler Transfer Matrix

In prior art, McIlroy (2023) decomposed the Boolean \((2, 2)\) Conant gasket relationally as \(C = M ; W_v ; W_h\). We deduce that the general \((b, m)\) recurrence over any associative unital ring \(A\) lifts to an exact bivariate generating-function recursion governed by a factored \(2 \times 2\) Mahler operator.

Extend the cumulative edge sums \((P_n, R_n)\) to \(\mathbb{N}^2\) (working on the infinite first quadrant, or truncating modulo \((x^{b^n}, y^{b^n})\) for the finite unit square at level \(n\)) and define the formal power series
\[
\hat{P}_n(x, y) = \sum_{p, q \ge 0} P_n(p, q) x^p y^q, \qquad \hat{R}_n(x, y) = \sum_{p, q \ge 0} R_n(p, q) x^p y^q \in A[[x, y]].
\]
Strict prefix sums \(X\) and \(Y\) act as multiplication by \(x/(1 - x)\) and \(y/(1 - y)\). Writing
\[
Q_0(z) := \frac{1 - z^b}{1 - z} = \sum_{e=0}^{b-1} z^e, \qquad Q_1(z) := \sum_{e=0}^{b-1} e z^e,
\]
substituting the baseline rules \(R' = T_e = R + (b-1)XP + eP\) and \(P' = P + (b-1)Y(T_e) + f T_e\) produces the rational combination \((b-1) Q_0(z) \frac{z^b}{1 - z^b} + Q_1(z)\), which simplifies identically by direct algebra to
\[
\Phi_b(z) := \frac{z(1 - z^{b-1})}{(1 - z)^2}, \qquad \psi_b(z) := \frac{\Phi_b(z)}{Q_0(z)} = \frac{z(1 - z^{b-1})}{(1 - z)(1 - z^b)}.
\]
The level-\(n\) to level-\((n+1)\) update then takes the exact Mahler form
\[
\begin{pmatrix} \hat{R}_{n+1}(x, y) \\ \hat{P}_{n+1}(x, y) \end{pmatrix} = M_b(x, y) \begin{pmatrix} \hat{R}_n(x^b, y^b) \\ \hat{P}_n(x^b, y^b) \end{pmatrix},
\]
where the transfer matrix factors into scalar magnification times two unipotent shears (vertical pass followed by horizontal pass):
\[
M_b(x, y) = Q_0(x) Q_0(y) \begin{pmatrix} 1 & 0 \\ \psi_b(y) & 1 \end{pmatrix} \begin{pmatrix} 1 & \psi_b(x) \\ 0 & 1 \end{pmatrix}, \qquad \det M_b(x, y) = Q_0(x)^2 Q_0(y)^2.
\]
For \(b = 2\), \(\psi_2(z) = z/(1 - z^2)\), recovering the exact algebraic generating-function lift of Conant's gasket.

The analytic behavior of \(M_b\) at \((x, y) = (1, 1)\) immediately distinguishes all parameter regimes of the baseline theorem:
- The simple pole of \(\psi_b(z)\) at \(z = 1\) has residue \(-(b-1)/b\). When a prime \(L \mid m\) divides \(b-1\), this residue vanishes modulo \(L\), eliminating all prefix-sum coupling and leaving an invertible local map (Case 1 of the baseline theorem).
- When \(L \nmid b(b-1)\), both \(b\) and \(b-1\) are units modulo \(L\), keeping the pole active and preventing any truncation of iterated prefix sums (Case 2 of the baseline theorem).
- When \(p \mid b\), \(Q_0(1) = b \equiv 0 \pmod p\), so \(\det M_b(1, 1) \equiv 0 \pmod p\) degenerates, opening the nilpotent regime.

#### 2. Closed-Form Cartier Section Coefficients

Applying the univariate radix-\(b\) section (Cartier) operator \(S_{f_0}(\sum_{k \ge 0} a_k z^k) = \sum_{k \ge 0} a_{bk + f_0} z^k\) to \(\widehat{Y^j G}(z) = \left(\frac{z}{1-z}\right)^j Q_s(z) \hat{F}(z^b)\) and substituting \(\frac{1}{1-z} = \frac{Q_0(z)}{1 - z^b}\) pulls \((1 - z^b)^{-j}\) out of \(S_{f_0}\):
\[
S_{f_0}\!\left[\left(\frac{z}{1-z}\right)^j Q_s(z) \hat{F}(z^b)\right] = \frac{H_{j, s, f_0}(z)}{(1 - z)^j} \hat{F}(z) = \sum_{i=0}^{j} c_i(b, j, s, f_0) \left(\frac{z}{1-z}\right)^i \hat{F}(z),
\]
where \(H_{j, s, f_0}(z) := S_{f_0}[z^j Q_0(z)^j Q_s(z)]\). The integer coefficients \(c_i(b, j, s, f_0)\) in the baseline Lemma are thus uniquely determined as the expansion coefficients of \(H_{j, s, f_0}(z)\) in the basis \(\{z^i (1 - z)^{j-i}\}_{0 \le i \le j}\).

Evaluating \(H_{j, s, f_0}(1)\) via the \(b\)-th root-of-unity filter \(\frac{1}{b}\sum_{\zeta^b = 1} \zeta^{-f_0} A(\zeta)\) yields exact leading coefficients: for every \(j \ge 1\), \(Q_0(\zeta)^j = 0\) at every nontrivial \(b\)-th root of unity \(\zeta \ne 1\), so only \(\zeta = 1\) survives and
\[
c_j(b, j, s, f_0) = H_{j, s, f_0}(1) = b^{j-1} Q_s(1) = \begin{cases} b^j & \text{if } s = 0, \\ \binom{b}{2} b^{j-1} & \text{if } s = 1, \end{cases}
\]
while for \(j = 0\), \(c_0(b, 0, s, f_0) = \binom{f_0}{s}\).

#### 3. Triangular-Number Jet Closure and Asymmetric \(R\)-Jet Decoupling

Expanding the baseline recurrence explicitly gives
\[
R' = R + (b-1)XP + eP,
\]
\[
P' = P + (b-1)YR + (b-1)^2 XYP + (b-1)e YP + fR + (b-1)f XP + ef P.
\]
A crucial structural cancellation holds across all seven terms of \(P'\) and all three terms of \(R'\): **no term that increases the prefix-sum order along an axis carries a linear child factor (\(s = 1\)) along that same axis.** Specifically, \(e YP\) has \(s_y = 0\) along \(Y\), \(f XP\) has \(s_x = 0\) along \(X\), and \(XYP\) has \(s_x = s_y = 0\).

This yields our central algebraic theorem (a rigorous deduction from the baseline recurrence):

**Theorem (Triangular-Number Jet Closure).** *Let \(A\) be any associative unital ring, and define at every cell \((p, q)\) of level \(n\) the weighted divided-power jet coordinates*
\[
\mathcal{P}_{a, c}(p, q) := b^{\binom{a}{2} + \binom{c}{2}} (X^a Y^c P)(p, q), \qquad \mathcal{R}_{a, c}(p, q) := b^{\binom{a}{2} + \binom{c}{2}} (X^a Y^c R)(p, q) \in A.
\]
1. *(Universal Closure)* *For every \((a, c) \in \mathbb{Z}_{\ge 0}^2\) and every child \((e, f) \in \{0, \dots, b-1\}^2\), \(\mathcal{P}_{a, c}'(bp+e, bq+f)\) and \(\mathcal{R}_{a, c}'(bp+e, bq+f)\) are \(\mathbb{Z}\)-linear combinations (depending only on \(b, a, c, e, f\)) of \(\mathcal{P}_{u, v}(p, q)\) and \(\mathcal{R}_{u, v}(p, q)\) over \((u, v)\) with \(u \le a+1\) and \(v \le c+1\).*
2. *(Nilpotent Truncation)* *If \(\bar{b} = b \cdot 1_A\) is nilpotent of index \(N \ge 1\) in the center \(Z(A)\) (that is, \(b^N = 0\) in \(A\)), then \(\mathcal{P}_{a, c} = \mathcal{R}_{a, c} = 0\) identically outside the finite quarter-disk*
\[
\Omega_{b, A} := \left\{ (a, c) \in \mathbb{Z}_{\ge 0}^2 \;:\; \binom{a}{2} + \binom{c}{2} < N \right\}.
\]
*Consequently, when \(A\) is finite and \(\bar{b} \in \operatorname{Nil}(Z(A))\), subdivision acts as a deterministic local transition system \(\delta_{e, f} : J_{b, A} \to J_{b, A}\) on the finite filtered \(A\)-module*
\[
J_{b, A} := \bigoplus_{(a, c) \in \Omega_{b, A}} \left(b^{\binom{a}{2} + \binom{c}{2}} A\right)^{\oplus 2}.
\]

*Proof of (1):* Applying \(X^a Y^c\) to a term with order shift \((+1, 0)\) and \(s_x = 0\) produces linear combinations of \(c_u(b, a, 0, e) c_v(b, c, s_y, f) X^{u+1} Y^v P\) over \(u \le a, v \le c\). When \(u < a\), we have \(u + 1 \le a\), so \(\binom{u+1}{2} + \binom{v}{2} \le \binom{a}{2} + \binom{c}{2}\), and multiplying by \(b^{\binom{a}{2}+\binom{c}{2}}\) yields an integer multiple of \(\mathcal{P}_{u+1, v}\). When \(u = a\), \(c_a(b, a, 0, e) = b^a\) (for \(a \ge 1\), and \(1 = b^0\) for \(a = 0\)), so multiplying by the prefactor gives \(b^{\binom{a}{2}+\binom{c}{2}} \cdot b^a = b^{\binom{a+1}{2}+\binom{c}{2}}\), matching the exact weight of \(\mathcal{P}_{a+1, v}\) (and exceeding it by a nonnegative power of \(b\) if \(v < c\)). Identical arithmetic closes the \((0, +1)\) and \((+1, +1)\) terms (using \(b^{\binom{a}{2}+\binom{c}{2}} b^a b^c = b^{\binom{a+1}{2}+\binom{c+1}{2}}\)), and all order-preserving terms already have \(u \le a, v \le c\). \(\square\)

**Refinement (Asymmetric \(R\)-Jet Decoupling).** A sharper observable bound holds for the \(R\)-jets. Because neither \(R'\) nor \(P'\) shifts \(R\) along the \(X\)-axis, \(X^a Y^c R\) for \((a, c) \ne (0, 0)\) can feed into lower-order observables only via \(B \cdot YR\) in \(P'\) from bidegree \((a, c-1)\) (when \(c \ge 1\)) or via order-preserving \(X^a\) from \((a, 0)\) (when \(c = 0, a \ge 1\)). In both cases, applying \(X^a\) along the unshifted \(X\)-axis multiplies by \(c_a(b, a, 0, e) = b^a\). Thus the effective observable weight of \(X^a Y^c R\) for \((a, c) \ne (0, 0)\) is \(\binom{a+1}{2} + \binom{c}{2}\)—strictly higher by \(a\) than that of \(X^a Y^c P\).

**Exact Verification Against \((b, m) = (2, 8)\).** For \(A = \mathbb{Z}/8\mathbb{Z}\) and \(b = 2\), the nilpotency index is \(N = 3\). The quarter-disk \(\Omega_{2, 8}\) contains:
- Weight \(0\) (mod \(8\)): \((0,0), (1,0), (0,1), (1,1)\);
- Weight \(1\) (mod \(4\)): \((2,0), (0,2), (2,1), (1,2)\);
- Weight \(2\) (mod \(2\)): the unique peak \((2, 2)\).

By the Asymmetric \(R\)-Jet Decoupling refinement, \(X^2 Y^2 R\) has effective weight \(\binom{3}{2} + \binom{2}{2} = 4\), so it enters lower coordinates only multiplied by \(2^4 = 16 \equiv 0 \pmod 8\) and decouples completely. By contrast, \(X^2 Y^2 P\) has weight \(2\) and enters \(\mathcal{P}'_{1, 1} = XY P'\) with coefficient \(c_1(2,1,0,e) c_1(2,1,0,f) = 4\), acting strictly through its parity modulo \(2\). Every bidegree with \(a \ge 3\) or \(c \ge 3\) has weight at least \(\binom{3}{2} = 3\) and vanishes identically modulo \(8\). This deduces from first principles the exact empirical finding reported in `co-scientist-brief.md` that cell fates for \((2, 8)\) are decided by the parity of \(X^2 Y^2 P\).

---

### Absorbing Markov Chains, Universal Rationality, and Fractal Boundaries

Over any finite ring \(A\) with \(b^N = 0\) (and for \(A = \mathbb{Z}/m\mathbb{Z}\), whenever \(\operatorname{rad}(m) \mid b\)), the finite jet module \(J_{b, A}\) equipped with the \(b^2\) deterministic transitions \(\delta_{e, f}\) is a two-dimensional \(b\)-adic tree automaton reading joint base-\(b\) coordinates of \((p, q)\) most-significant-digit first.

1. **Absorbing Bubble Locus:** In the baseline formulation, a cell is blank at its current level precisely when \(P = 0\) and \(T_e = R + (b-1)XP + eP = 0\) for all \(0 \le e < b\), which is equivalent to \(P = 0\) and \(R + (b-1)XP = 0\). Because \((0, 0)\) and \((1, 0)\) have weight \(0\), they belong to \(\Omega_{b, A}\) for every \(N \ge 1\), defining a linear subspace \(V_0 \subseteq J_{b, A}\). The set of bubble states is the maximal forward-invariant subset \(Z_{\text{bub}} \subseteq V_0\) under all \(\delta_{e, f}\), computable in finite time by backward fixed-point pruning.
2. **Markov Chain Reduction and Universal Rationality:** Starting from the root jet \(s_0\) (for a framed blank page, \(P = R = 1\) and all strict prefix sums \(0\)) and assigning uniform probability \(1/b^2\) to each child \((e, f)\) yields a finite-state Markov chain on the reachable subset of \(J_{b, A}\). Merging \(Z_{\text{bub}}\) into a single accepting absorbing state and merging all non-bubble bottom strongly connected components into a single rejecting absorbing state gives a canonical absorbing Markov chain with transition matrix \(\begin{pmatrix} Q & R \\ 0 & I \end{pmatrix}\), where \(Q = b^{-2} M_Q\) for a nonnegative integer matrix \(M_Q\). Since the fundamental matrix \((I - Q)^{-1} = b^2 (b^2 I - M_Q)^{-1}\) has rational entries, we deduce:

   **Corollary (Universal Rationality and Automaticity).** *For every finite associative unital ring \(A\) with \(b \in \operatorname{Nil}(Z(A))\)—and in particular for \(A = \mathbb{Z}/m\mathbb{Z}\) whenever \(\operatorname{rad}(m) \mid b\), including \((2, 16)\) and all \((p, p^\alpha)\)—the bubble set is a two-dimensional \(b\)-automatic set, and its Lebesgue measure \(\mu_b(A)\) in \([0, 1]^2\) (equivalently, its \(b\)-adic Haar measure) is a strictly rational number whose reduced denominator divides \(\det(b^2 I - M_Q)\).*

   By the Chinese Remainder Theorem, for a general composite modulus \(m = \prod_i p_i^{\alpha_i}\), the ray-crossing operator splits as a direct product across prime-power factors, and a cell is a bubble modulo \(m\) if and only if it is a bubble modulo every \(p_i^{\alpha_i}\). Thus if any prime \(L \mid m\) satisfies \(L \nmid b\), the baseline coprime theorem forces \(\mu_b(m) = 0\); if every prime dividing \(m\) divides \(b\), the bubble set is a finite intersection of \(b\)-automatic sets with strictly rational measure.

3. **Non-Dyadic Denominator Obstruction and Transient Fractal Dimension:** Every maximal bubble appearing at level \(n\) is a \(b\)-adic square of area \(b^{-2n}\). If only finitely many maximal bubbles existed, \(\mu_b(A)\) would necessarily be a \(b\)-adic rational \(k / b^{2n}\). Therefore, the presence of the odd prime \(5 \mid 40\) in the verified baseline value \(\mu_2(8) = 17/40\) is a rigorous proof that \((2, 8)\) contains **infinitely many maximal bubbles** across arbitrarily deep levels. The complement of the open bubble union and non-bubble absorbing basins is a nonempty closed transient boundary \(\mathcal{T}_{b, A} \subset [0, 1]^2\) consisting of infinite paths that remain forever inside the transient subgraph \(M_Q\). By established \(p\)-adic path-set fractal and graph-directed IFS theory, the Hausdorff dimension [cite: 140] of this transient boundary is determined directly by the Perron–Frobenius spectral radius \(\rho(M_Q)\):
   \[
   \dim_H(\mathcal{T}_{b, A}) = \log_b \rho(M_Q) = 2 + \log_b \rho(Q) \in [0, 2).
   \]

---

### Parameter-Regime Anomalies, Profinite Lifting, and Generalizations

The triangular-number jet framework reveals five structural anomalies and cross-field generalizations that are invisible from the coprime proof alone:

1. **Quadratic State-Space Scaling and the Jump from \((2, 8)\) to \((2, 16)\):**
   For \(A = \mathbb{Z}/p^\alpha \mathbb{Z}\) with \(p \mid b\) and \(v = v_p(b)\), the nilpotency index is \(N = \lceil \alpha / v \rceil\). Since \(\binom{a}{2} + \binom{c}{2} \approx \frac{1}{2}(a^2 + c^2)\), the number of active bidegrees in \(\Omega_{b, p^\alpha}\) grows linearly as \(|\Omega_{b, p^\alpha}| \sim \frac{\pi \alpha}{2 v}\), while the total number of base-\(p\) digits in \(J_{b, p^\alpha}\) scales quadratically:
   \[
   \log_p |J_{b, p^\alpha}| = 2 \sum_{(a, c) \in \Omega_{b, p^\alpha}} \left(\alpha - v\left(\binom{a}{2} + \binom{c}{2}\right)\right) \sim \frac{\pi \alpha^2}{2 v_p(b)}
   \]
   (pruning decoupled \(R\)-jets trims the lower-order boundary terms while preserving \(\Theta(\alpha^2 / v_p(b))\) growth). Moving from \((2, 8)\) (\(N = 3\)) to \((2, 16)\) (\(N = 4\)) activates four new weight-\(3\) parity coordinates for \(P\)—\((3,0), (0,3), (3,1), (1,3)\)—plus \((2,0), (2,1), (0,3)\) for \(R\), lifts \(X^2 Y^2 P\) from modulo \(2\) to modulo \(4\), and still leaves \(X^3 Y^2 P\) (weight \(4\)) and \(X^2 Y^2 R\) (effective weight \(4\)) completely decoupled. This quadratic digit explosion mirrors the prime-power state-space growth known for algebraic sequences modulo \(p^\alpha\) in the Denef–Lipshitz and Rowland–Yassawi literature. [cite: 363]

2. **Mixed-Characteristic vs. Equicharacteristic Collapse:**
   Compare two Artinian local rings of identical cardinality \(p^\alpha\) at base \(b = p\): the mixed-characteristic ring \(\mathbb{Z}/p^\alpha \mathbb{Z}\) (truncated Witt vectors) versus the equicharacteristic ring \(\mathbb{F}_p[t]/(t^\alpha)\). In \(\mathbb{Z}/p^\alpha \mathbb{Z}\), additive carries give \(\bar{b} = p\) nilpotency index \(N = \alpha\), sustaining an \(\alpha\)-layered jet cascade. In \(\mathbb{F}_p[t]/(t^\alpha)\), \(\bar{b} = p = 0\) has nilpotency index \(N = 1\) for *every* \(\alpha \ge 1\): the active quarter-disk freezes permanently at \(\{(0,0), (1,0), (0,1), (1,1)\}\), and even with nontrivial \(t\)-adic boundary data, no higher-order prefix sums ever enter the dynamics.

3. **Prime-Power Base Compression (\(b = p^v, v \ge 2\)):**
   Because \(N = \lceil \alpha / v_p(b) \rceil\), increasing the \(p\)-adic valuation of the base compresses the jet quarter-disk. In particular, \((b, m) = (4, 8)\) and \((4, 16)\) both have \(N = 2\), so \(X^2 Y^2 P\) (weight \(2\)) vanishes identically in both—even though \(m = 16\) is strictly larger than \(m = 8\). Thus \((4, 8)\) has strictly lower jet order than \((2, 8)\), proving that \(b = 4\) is algebraically inequivalent to two iterations of \(b = 2\).

4. **Profinite Limit over \(\mathbb{Z}_p\) and the Artinian Lifting Cocycle (Conjecture):**
   Because the transition formulas have integer coefficients, reduction modulo \(p^\alpha\) defines equivariant projections \(\pi_\alpha : J_{b, p^{\alpha+1}} \twoheadrightarrow J_{b, p^\alpha}\). The open bubble unions therefore nest monotonically, \(\mathcal{U}_{b, p} \supseteq \mathcal{U}_{b, p^2} \supseteq \cdots\), and \(\mu_b(p^\alpha)\) converges monotonically to \(\mu_b(\mathbb{Z}_p) := \mu(\bigcap_{\alpha \ge 1} \mathcal{U}_{b, p^\alpha})\). By the baseline coprime theorem, no fixed cell \(C\) can be a bubble over \(\mathbb{Z}_p\) (otherwise its integer entries would vanish modulo every prime \(L \nmid b\)), yet \(\bigcap_\alpha \mathcal{U}_{b, p^\alpha}\) could in principle retain positive measure via points whose \(p\)-adic valuations diverge to \(+\infty\) along shrinking neighborhoods.
   Lifting a bubble state \(s \in Z_{\text{bub}}(p^\alpha)\) across \(\pi_\alpha\) exposes an \(\mathbb{F}_p\)-valued affine cocycle in \(\ker(\pi_\alpha)\). The empirical ratio \(\mu_2(16)/\mu_2(8) \approx 0.2138787 / 0.425 \approx 0.5032 \approx 1/2\) suggests approximate equidistribution of this cocycle over \(\mathbb{F}_p\) on the absorbing subtree. We therefore formulate an untested **conjecture**: for every \(p \mid b\), \(\lim_{\alpha \to \infty} \mu_b(p^\alpha) = 0\), and specifically for \(b = p\), \(\mu_p(p^\alpha)\) decays geometrically (plausibly \(\mu_p(p^\alpha) \asymp C_p \cdot p^{-\alpha}\)).

5. **Non-Commutative Rings and Higher-Dimensional Cubical Grids:**
   - *Non-commutative finite rings:* Because \(b\) and \(b - 1\) lie in the center \(Z(A)\), the Triangular-Number Jet Closure Theorem and Universal Rationality Corollary hold verbatim over non-commutative finite rings with \(b \in \operatorname{Nil}(Z(A))\)—such as matrix rings \(M_r(\mathbb{Z}/p^\alpha \mathbb{Z})\) or finite group rings \((\mathbb{Z}/p^\alpha \mathbb{Z})[G]\)—allowing non-abelian boundary colorings without losing finite-state rationality.
   - *Higher dimensions (\(d \ge 3\)):* Applying \(d\) sequential hyperplane-slice passes along axes \(1, \dots, d\) yields a \(d \times d\) factored Mahler matrix \((\prod_{k=1}^d Q_0(x_k)) \prod_{k=1}^d E_k(\psi_b(x_k))\) and closes on the \(d\)-dimensional quarter-ball \(\sum_{k=1}^d \binom{a_k}{2} < N\), whose digit dimension scales as \(O(\alpha^{1 + d/2})\).

---

### Provenance, Verification Protocol, and Failure Modes

The table below separates established prior art, rigorous deductions from this framework, and untested conjectures:

| Regime \((b, A)\) | Provenance | Nilpotency Index \(N\) | Maximal Active Jet Coordinates | Bubble Measure and Structural Prediction |
| :--- | :--- | :--- | :--- | :--- |
| \(L \mid m,\; L \nmid b\) | Prior art (`co-scientist-brief.md`) | Non-nilpotent | Infinite tower (no truncation) | \(\mu = 0\); no bubbles |
| \((2, \mathbb{Z}/8\mathbb{Z})\) | Baseline + Deduction | \(3\) | \((2, 2)\) mod \(2\) for \(P\) only (\(X^2 Y^2 R\) decouples) | Exact \(17/40\); \(5 \mid 40 \implies\) infinite bubbles, \(\dim_H(\mathcal{T}) = \log_2 \rho(M_Q) > 0\) |
| \((2, \mathbb{Z}/16\mathbb{Z})\) | Deduction + Prediction | \(4\) | \((3,0), (0,3), (3,1), (1,3)\) mod \(2\) and \((2,2)\) mod \(4\) for \(P\) | Strictly rational \(p/q \approx 0.2138787\); \(X^3 Y^2 P\) and \(X^2 Y^2 R\) decouple |
| \((4, \mathbb{Z}/8\mathbb{Z})\), \((4, \mathbb{Z}/16\mathbb{Z})\) | Deduction + Prediction | \(2\) (both) | \((2,0), (0,2), (2,1), (1,2)\) | Strictly rational; \(X^2 Y^2 P\) decouples completely in both |
| \((p, \mathbb{F}_p[t]/(t^\alpha))\) | Deduction + Prediction | \(1\) (all \(\alpha\)) | \((1, 1)\) only | Jet order frozen at \((1, 1)\) for every \(\alpha \ge 1\) |
| \((p, \mathbb{Z}/p^\alpha \mathbb{Z}),\; \alpha \to \infty\) | Conjecture | \(\alpha\) | Quarter-disk radius \(\sqrt{2\alpha}\) | Monotone decay \(\mu_p(p^\alpha) \to 0\) (plausibly \(\asymp C_p \cdot p^{-\alpha}\)) |

#### Actionable Verification Protocol

All finite-level deductions and anomalies can be verified directly using standard finite-graph and exact linear-algebra routines:

1. **Exact Jet-Automaton Construction and Minimization:** Implement the integer transition maps \(\delta_{e, f}\) on the reachable subset of \(J_{b, A}\) from \(s_0\) using breadth-first search, pruning decoupled \(R\)-jets (those with \(\binom{a+1}{2} + \binom{c}{2} \ge N\)) to minimize state count. Compute \(Z_{\text{bub}}\) by backward fixed-point pruning from \(V_0\), collapse absorbing components, and apply Hopcroft/Moore minimization. [cite: 364]
2. **Exact Rational Coverage and Spectral Radius:** Assemble the sparse integer transient matrix \(M_Q\) and solve \((b^2 I - M_Q) x = M_R \mathbf{1}\) over \(\mathbb{Q}\) using exact sparse LU or Wiedemann [cite: 365, 366]/Krylov solvers.
   - *Benchmark:* Confirm \((2, 8)\) reproduces \(17/40\) exactly and compute \(\rho(M_Q)\) to determine \(\dim_H(\mathcal{T}_{2, 8})\).
   - *Primary Falsifiable Test:* Compute the exact reduced fraction \(p/q\) for \((2, 16)\), check that \(p/q = 0.2138787\dots\) to all reported digits, and confirm that perturbing \(X^3 Y^2 P\) or \(X^2 Y^2 R\) never alters cell fate.
   - *Anomaly Tests:* Run \((4, 8)\), \((4, 16)\), \((6, 36)\), and \((2, \mathbb{F}_2[t]/(t^3))\) (with boundary \(1 + t\)) to verify base compression, composite prime-power intersection, and equicharacteristic collapse.
3. **Profinite Decay Test:** Compute exact values of \(\mu_2(2^\alpha)\) for \(\alpha = 1, 2, 3, 4, 5\) and \(\mu_3(3^\alpha)\) for \(\alpha = 1, 2, 3\) to test whether \(\mu_p(p^{\alpha+1}) / \mu_p(p^\alpha)\) stabilizes near \(1/p\) or deviates due to structured Artinian carries.

#### Failure Modes and Limitations

- **State-Space Explosion at Higher \(\alpha\):** Because \(\log_p |J_{b, p^\alpha}| = \Theta(\alpha^2 / v_p(b))\), explicit enumeration of the reachable jet graph will encounter memory limits for moderate \(\alpha\) (likely \(\alpha \ge 5\) at \(b = 2\)) unless quotienting by the pruned \(R\)-jets and exact automaton minimization are applied incrementally across lifts \(\pi_\alpha\).
- **Falsifiability of the Profinite Decay Conjecture:** Universal rationality at every finite \(\alpha\) and the absence of fixed-cell bubbles over \(\mathbb{Z}_p\) are rigorous deductions, whereas \(\lim_{\alpha \to \infty} \mu_b(p^\alpha) = 0\) is an unproven conjecture. If the Artinian lifting cocycle in \(\ker(\pi_\alpha)\) preserves a positive-measure invariant subset of \(Z_{\text{bub}}(p^\alpha)\) across all lifts, \(\mu_b(p^\alpha)\) could plateau at a strictly positive limit—falsifying the geometric decay conjecture while leaving the finite-level jet-bundle theorem and universal rationality intact.

## How this idea was made

No parent idea is recorded.

## References
<!-- citation_style: ieee -->

[140] W. Abram and J. C. Lagarias, [**p-adic path set fractals and arithmetic**](https://arxiv.org/abs/1210.2478), *arxiv.org*, 2012. 10.4171/JFG/2

[172] [**Automatic sequences and transcendence, Lecture 4**](http://www-igm.univ-mlv.fr/~perrin/Enseignement/Master2014-15/Lecture4/lecture4.pdf), *univ-mlv.fr*.

[276] W. C. Abram, A. Bolshakov, and J. C. Lagarias, [**Intersections of multiplicative translates of $3$-adic Cantor sets II:   two infinite families**](https://arxiv.org/abs/1508.05967), *arxiv.org*, 2015. 10.1080/10586458.2016.1205532

[361] [**10.4: Absorbing Markov Chains - Mathematics LibreTexts**](https://math.libretexts.org/Bookshelves/Applied_Mathematics/Applied_Finite_Mathematics_%28Sekhon_and_Bloom%29/10%3A_Markov_Chains/10.04%3A_Absorbing_Markov_Chains), *libretexts.org*.

[362] [**The Fundamental Matrix of a Finite Markov Chain**](https://lips.cs.princeton.edu/the-fundamental-matrix-of-a-finite-markov-chain/), *princeton.edu*.

[363] E. Rowland and D. Zeilberger, [**A Case Study in Meta-AUTOMATION: AUTOMATIC Generation of Congruence   AUTOMATA For Combinatorial Sequences**](https://arxiv.org/abs/1311.4776), *arxiv.org*, 2013. 10.1080/10236198.2013.876422

[364] D. Liu, Z. Huang, Y. Zhang, X. Guo, and S. Su, [**Efficient Deterministic Finite Automata Minimization Based on Backward Depth Information**](https://www.ncbi.nlm.nih.gov/pmc/articles/PMC5091862/), *PLoS ONE*, 2016. 10.1371/journal.pone.0165864

[365] [**Wiedemann algorithm: an efficient approach for solving linear systems with sparse matrices**](https://isarpublisher.com/viewArticle/Wiedemann-algorithm-an-efficient-approach-for-solving-linear-systems-with-sparse-matrices), *isarpublisher.com*.

[366] [**Lecture: Wiedemann's Algorithm for Solving Sparse Linear Systems**](https://www.cs.drexel.edu/~johnsojr/2017-18/winter/cs300/lectures/weidemann.html), *drexel.edu*.

