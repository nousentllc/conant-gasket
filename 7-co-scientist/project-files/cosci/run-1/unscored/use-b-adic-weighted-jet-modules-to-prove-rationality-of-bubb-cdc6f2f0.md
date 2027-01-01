# Use b-adic weighted jet modules to prove rationality of bubble coverage

**Goal:** Abstract & Intersectional Structure of the Conant Gasket
**Generated on:** December 31, 2026

---

## Abstract

The proposed framework explains the Conant gasket’s $(b, m)$ ray-crossing operator by scaling all iterated prefix sums $X^a Y^c P$ and $X^a Y^c R$ by $b^{\binom{a}{2} + \binom{c}{2}}$, forming a weighted jet that evolves via $b^2$ universal integer linear maps independent of the coefficient ring, level, and cell coordinates. Over finite rings, this induces a dichotomy between invertible-$b$ regimes—where information never damps and bubbles are forbidden—and nilpotent-$b$ regimes (such as $b$-smooth moduli in $\mathbb{Z}/m\mathbb{Z}$), where all weighted prefix sums outside a finite triangular-number quarter-disk vanish identically. This collapse turns the operator into a finite-state deterministic branching automaton (and Markov chain), proving that the asymptotic bubble-coverage share $\beta(b, m)$ is always rational for $b$-smooth moduli, distinguishing equal-characteristic rings from mixed-characteristic Witt-vector towers, and predicting exact coordinate-activation thresholds such as an arithmetic gap at $m = 64$. Finally, the theory identifies a parity anomaly unique to $b \equiv 2 \pmod 4$: an eigenvalue-$1$ diagonal self-coupling on $X^2 Y^2 P \pmod 2$ at every $2$-adic level $k \ge 3$ creates a permanent anti-bubble "ghost trap" that accounts for the known $(2, 8)$ and $(2, 16)$ baselines, predicts geometric $2^{-k}$ decay for $\beta(2, 2^k)$, and vanishes for odd primes $b = p \ge 3$ and multiples of $4$.

## Core Hypothesis and Innovations

### Core Insight

The global behavior of the Conant gasket and its \((b, m)\) ray-crossing operator is governed by a single algebraic mechanism: **\(b\)-adic contraction on the infinite-dimensional space of iterated prefix sums**. When every iterated prefix sum \(X^a Y^c P\) and \(X^a Y^c R\) is scaled by the triangular-number power \(b^{\binom{a}{2} + \binom{c}{2}}\), the resulting weighted jet is strictly invariant under \(b^2\) universal integer linear maps that depend only on \(b\) and not on the modulus \(m\) or the cell coordinates. Over any finite commutative ring, the operator's qualitative fate is therefore determined by whether \(b\) is invertible or nilpotent in each local factor. When a prime \(p \mid m\) does not divide \(b\), the scaling factors are units, no finite-dimensional collapse occurs, and the infinite jet remains rigidly coupled to the boundary (yielding the no-bubble regime). Conversely, when \(m\) is \(b\)-smooth (every prime dividing \(m\) divides \(b\), including all prime-power towers \(m = p^k\) with \(p \mid b\)), \(b\) is nilpotent in \(\mathbb{Z}/m\mathbb{Z}\), forcing all weighted prefix sums beyond a finite quarter-disk \(\binom{a}{2} + \binom{c}{2} < k/\nu_p(b)\) to vanish identically.

This collapse immediately converts the \((b, m)\) ray-crossing operator into a **finite-state deterministic branching automaton** (equivalently, a finite-state Markov chain with rational transition probabilities in \(b^{-2}\mathbb{Z}\)). As a direct consequence, the asymptotic bubble-coverage share \(\beta(b, m)\) is **provably a rational number** for every \(b\)-smooth modulus—explaining why \((2, 8)\) yields \(17/40\) and predicting that the empirical \((2, 16)\) share \(\approx 0.2138787\) is also exact and rational. More deeply, this framework exposes a **parity anomaly unique to \(b \equiv 2 \pmod 4\)**: because \(\binom{b}{2}\) is odd precisely when \(b \equiv 2 \pmod 4\), the \((2, 2)\) weighted jet coordinate \(4 X^2 Y^2 P\) acquires a diagonal eigenvalue-\(1\) self-coupling modulo \(2\) at every \(2\)-adic level \(k \ge 3\). This creates a permanent, unkillable anti-bubble trap ("ghost class") that explains both why \(X^2 Y^2 P \pmod 2\) decides cell fates at \(m = 8\) and why \(\beta(2, 16)/\beta(2, 8) \approx 0.5032\) drops by roughly half—and predicts that this autonomous higher-order trap vanishes completely for odd primes \(b = p \ge 3\) and for \(4 \mid b\).

---

### Provenance and Relationship to Prior Art

The baseline construction for \((b, m) = (2, 2)\)—Conant's gasket—originated with Jim Conant (2019, OEIS A328078), was discussed by N. J. A. Sloane in his September 10, 2020 Rutgers University Experimental Mathematics Seminar Zoom talk (*Conant's Gasket, Recaman Variations, the Enots Wolley Sequence, and Stained Glass Windows*) [cite: 347], and was analyzed by M. Douglas McIlroy (2023), who established slabwise periodicity and recurrence properties for the \(b = m = 2\) grid. The baseline document `co-scientist-brief.md` formulates the general \((b, m)\) ray-crossing recurrence, proves the no-bubble theorem for primes \(L \mid m\) with \(L \nmid b\) (and arbitrary nonzero top-edge persistence when \(L \nmid b(b-1)\)), and reports two computational baselines: exact bubble coverage \(17/40\) for \((2, 8)\) (noting empirically that the parity of \(X^2 Y^2 P\) decides fates once lower-order sums are even) and approximate coverage \(0.2138787\) for \((2, 16)\).

The framework developed below uses standard tools from Artinian ring structure theory, finite-state Markov chain absorption theory, and classical elementary number theory (Vandermonde forward differences and Jacobi's two-square theorem). From these, we derive **new rigorous theorems** (the universal \(b\)-adic weighted jet invariance, the finite Markov collapse and rationality theorem for \(b\)-smooth moduli, the triangular-number activation threshold law, and the exact classification of diagonal higher-order ghost obstructions) alongside **untested falsifiable predictions** (geometric \(2^{-k}\) decay of \(\beta(2, 2^k)\), qualitative divergence of odd-prime and \(4 \mid b\) towers, and synchronous coupling in composite \(b\)-smooth moduli).

---

### Conceptual Architecture: Why \(b\)-Nilpotency Collapses the Operator

To see what is mechanically pushing the system toward rigidity versus bubbles, consider what happens when a cell at level \(n\) is subdivided into \(b^2\) children at level \(n+1\). The ray-crossing rule updates the cumulative top-edge and left-edge sums \((P, R)\) by adding horizontal and vertical prefix sums \((X P, Y R, X Y P)\). Naively, tracking the future of a cell requires knowing not just its current \((P, R)\), but its first-order prefix sums \((XP, YP, YR, XYP)\), which in turn depend on second-order prefix sums, and so on ad infinitum.

The key mechanism is a **scale-dependent damping** built into iterated prefix sums. When you take an \(a\)-fold prefix sum across a grid subdivided by a factor of \(b\), summing over \(b\) sub-cells per parent block multiplies the leading \(a\)-th-order term by \(b^a\). Because the ray-crossing recurrence increases the prefix-sum order by at most \(1\) per level in each direction, any influence from an \(a\)-th-order prefix sum must pass through orders \(a, a-1, \dots, 1\) on its way back to \((P, R)\), accumulating factors of \(b^{a-1}, b^{a-2}, \dots, b^1\) along the way. Their product is \(b^{\binom{a}{2}}\).

This single factor \(b^{\binom{a}{2} + \binom{c}{2}}\) splits all finite commutative coefficient rings into two worlds:

- **Invertible-\(b\) world (\(b\) is a unit in the local ring):** Multiplying by \(b^{\binom{a}{2} + \binom{c}{2}}\) never loses information. High-order prefix sums remain permanently visible to \((P, R)\), which is why the boundary condition at the top edge propagates downward forever and forbids bubbles.
- **Nilpotent-\(b\) world (\(b\) lies in the maximal ideal of the local ring):** Sufficiently high powers of \(b\) are identically zero. High-order prefix sums are completely damped out before they can ever reach \((P, R)\). The infinite-dimensional prefix-sum history collapses onto a finite-dimensional state vector, turning the geometric subdivision into a finite-state Markov chain whose absorption probabilities are necessarily rational.

```mermaid
flowchart TD
    A["Finite commutative ring A"] -->|"Primary decomposition"| B["Local Artinian factors (A_i, m_i)"]
    B -->|"b not in m_i (p does not divide b)"| C["Unit-scale rigid regime"]
    B -->|"b in m_i (p divides b)"| D["Nilpotent-scale automaton regime"]
    C -->|"b-1 not in m_i"| E["No bubbles for nonzero top edge"]
    C -->|"b-1 in m_i"| F["Invertible mod m_i, no blank-page bubbles"]
    D -->|"Equal char (e.g. F_p[t]/t^k)"| G["b = 0: order-1 collapse (6 variables)"]
    D -->|"Mixed char (Z/p^k Z)"| H["Triangular collapse: C(a,2)+C(c,2) < k/v_p(b)"]
    H -->|"b = 2 mod 4, p = 2"| I["Eigenvalue-1 ghost trap at X^2 Y^2 P"]
    H -->|"Odd p or 4 divides b"| J["No higher-order diagonal ghost traps"]
```

---

### Algebraic Framework: The Universal \(b\)-Adic Weighted Jet Module

To avoid notational collision with primes \(p\), we relabel cell coordinates from \((p, q)\) in `co-scientist-brief.md` to \((u, v)\) with \(0 \le u, v < b^n\), and reserve \(p\) for prime numbers. Fix an integer \(b \ge 2\), set \(B = b - 1\), and let \(A\) be any associative unital ring. The baseline recurrence over \(A\) at child \((bu + e, bv + f)\) (\(0 \le e, f < b\)) is:
\[
R'(bu + e, bv + f) = R + B(XP) + e P,
\]
\[
P'(bu + e, bv + f) = P + B(YR) + B^2(XYP) + B e (YP) + f R + B f (XP) + e f P.
\]
Observe that every term on the right-hand side has the form \(\alpha \binom{e}{r}\binom{f}{s} X^{\delta_X} Y^{\delta_Y} F\) with \(F \in \{P, R\}\), integer coefficient \(\alpha \in \mathbb{Z}\), and binary indices \(r, s, \delta_X, \delta_Y \in \{0, 1\}\) satisfying the structural constraint
\[
r + \delta_X \le 1 \qquad \text{and} \qquad s + \delta_Y \le 1.
\]
No term simultaneously multiplies by \(e\) and applies \(X\), and no term simultaneously multiplies by \(f\) and applies \(Y\).

#### Definition (Weighted Prefix-Sum Jet)
For any cell \((u, v)\) at level \(n\), define its **weighted prefix-sum jet** \(\widetilde{\mathbf{J}}_n(u, v) \in A^{\mathbb{N}^2 \times \{P, R\}}\) by
\[
\widetilde{P}_{a, c}(u, v) := b^{\binom{a}{2} + \binom{c}{2}} (X^a Y^c P)(u, v), \qquad
\widetilde{R}_{a, c}(u, v) := b^{\binom{a}{2} + \binom{c}{2}} (X^a Y^c R)(u, v)
\]
for all integers \(a, c \ge 0\) (with \(\binom{0}{2} = \binom{1}{2} = 0\)).

#### Theorem 1 (Universal \(b\)-Adic Jet Invariance)
*There exist \(b^2\) universal \(\mathbb{Z}\)-linear operators \(\widetilde{M}_{e, f}\) (\(0 \le e, f < b\)), depending only on \(b\) (and independent of the ring \(A\), the level \(n\), and the cell coordinates \((u, v)\)), such that for every cell \((u, v)\) at level \(n\) and every child \((bu + e, bv + f)\) at level \(n + 1\),*
\[
\widetilde{\mathbf{J}}_{n+1}(bu + e, bv + f) = \widetilde{M}_{e, f}\big(\widetilde{\mathbf{J}}_n(u, v)\big).
\]

**Proof (logical deduction).** By the 1D Lemma in `co-scientist-brief.md` applied separately along rows and columns, for any \(G(bu + e, bv + f) = \binom{e}{r}\binom{f}{s} F(u, v)\) we have the exact identity (valid for all \(u, v \ge 0\), including boundary cells \(u = 0\) or \(v = 0\), since \(bd + e_0 - f - 1 \ge 0\) for all \(d \ge 1\)):
\[
(X^a Y^c G)(bu + e_0, bv + f_0) = \sum_{i=0}^{a} \sum_{j=0}^{c} c^{(X)}_{a, i}(b, r, e_0)\, c^{(Y)}_{c, j}(b, s, f_0)\, (X^i Y^j F)(u, v),
\]
where \(c_{a, i}(b, r, e_0) \in \mathbb{Z}\) depends only on \(b, a, i, r, e_0\), and \(c_{a, a}(b, 0, e_0) = b^a\). Applying \(b^{\binom{a}{2} + \binom{c}{2}} X^a Y^c\) to a term \(\alpha \binom{e}{r}\binom{f}{s} X^{\delta_X} Y^{\delta_Y} F\) produces integer combinations of \(X^{i + \delta_X} Y^{j + \delta_Y} F\) weighted by \(b^{\binom{a}{2}} c^{(X)}_{a, i}(b, r, e_0)\) in the \(X\)-coordinate and \(b^{\binom{c}{2}} c^{(Y)}_{c, j}(b, s, f_0)\) in the \(Y\)-coordinate. To express this as a \(\mathbb{Z}\)-linear combination of the weighted variables \(\widetilde{F}_{i+\delta_X, j+\delta_Y}\), it suffices that \(b^{\binom{i+\delta_X}{2}}\) divides \(b^{\binom{a}{2}} c^{(X)}_{a, i}(b, r, e_0)\) in \(\mathbb{Z}\) (and identically in \(Y\)):
- If \(i + \delta_X \le a\), then \(\binom{i+\delta_X}{2} \le \binom{a}{2}\), so \(b^{\binom{a}{2} - \binom{i+\delta_X}{2}} c^{(X)}_{a, i} \in \mathbb{Z}\).
- If \(i + \delta_X > a\), then since \(i \le a\) and \(\delta_X \le 1\), we must have \(i = a\) and \(\delta_X = 1\). By the structural constraint \(r + \delta_X \le 1\), this forces \(r = 0\), whence \(c^{(X)}_{a, a}(b, 0, e_0) = b^a\) and \(b^{\binom{a}{2}} \cdot b^a = b^{\binom{a+1}{2}} = b^{\binom{i+\delta_X}{2}}\).

Thus every matrix entry of \(\widetilde{M}_{e, f}\) is an integer, proving universal invariance over any ring \(A\). \(\square\)

---

### Finite-State Collapse, Rationality, and Equal- vs. Mixed-Characteristic Rings

Let \(N_b(A) := \min\{N \ge 1 : b^N \cdot 1_A = 0\}\) be the **\(b\)-nilpotency index** of a ring \(A\) (with \(N_b(A) = \infty\) if \(b\) is not nilpotent in \(A\)). Whenever \(A\) is finite and \(N_b(A) < \infty\), Theorem 1 forces \(\widetilde{P}_{a, c} = \widetilde{R}_{a, c} = 0\) identically for every pair \((a, c)\) with \(\binom{a}{2} + \binom{c}{2} \ge N_b(A)\).

#### Theorem 2 (Finite Automaton Collapse and Rationality of Bubble Shares)
*Let \(A\) be any finite ring with \(N_b(A) < \infty\) (in particular, \(A = \mathbb{Z}/m\mathbb{Z}\) for any \(b\)-smooth modulus \(m\), including all prime powers \(m = p^k\) with \(p \mid b\)). Then:*
1. *The active weighted jet coordinates lie inside the finite quarter-disk \(\Omega(b, A) = \{(a, c) \in \mathbb{N}^2 : \binom{a}{2} + \binom{c}{2} < N_b(A)\}\), so the ray-crossing operator factors through a finite state space \(\mathcal{S}_{b, A} \subseteq A^{2|\Omega(b, A)|}\) equipped with \(b^2\) deterministic transitions \(\widetilde{M}_{e, f}\).*
2. *A cell is a bubble if and only if its state lies in the maximal \(\{\widetilde{M}_{e, f}\}\)-invariant subset \(\mathcal{B}_{b, A} \subseteq \{s \in \mathcal{S}_{b, A} : \widetilde{P}_{0,0} = 0 \text{ and } \widetilde{R}_{0,0} + B\widetilde{P}_{1,0} = 0\}\).*
3. *For any finite-level starting configuration, the asymptotic Lebesgue measure \(\beta(b, A)\) of the union of all bubbles equals the absorption probability into \(\mathcal{B}_{b, A}\) of the finite-state Markov chain with transition matrix \(T_{b, A} = b^{-2} \sum_{e, f} \widetilde{M}_{e, f}\), and is therefore an **exact rational number**.*

**Proof (logical deduction).** Because \((0, 0)\) and \((1, 0)\) have weight \(0 < N_b(A)\), the values \(P = \widetilde{P}_{0,0}\), \(R = \widetilde{R}_{0,0}\), and \(XP = \widetilde{P}_{1,0}\) are exact coordinates of the finite state \(s \in \mathcal{S}_{b, A}\). Hence the condition "\(P = 0\) and \(T_e = 0\) for all \(e\) in the cell and all its descendants" depends solely on \(s\), identifying bubbles exactly with the absorbing set \(\mathcal{B}_{b, A}\). The area fraction \(h(s)\) covered by bubbles starting from state \(s\) satisfies the finite rational linear system \(h(s) = 1\) on \(\mathcal{B}_{b, A}\), \(h(s) = 0\) on all states unable to reach \(\mathcal{B}_{b, A}\), and \(h(s) = b^{-2}\sum_{e,f} h(\widetilde{M}_{e, f}(s))\) on transient states. By standard finite Markov chain theory, this system has a unique rational solution. \(\square\)

#### Ring-Theoretic Consequence: Equal Characteristic vs. Mixed Characteristic (Witt Carries)
This theorem immediately exposes a sharp separation among Artinian local rings of the same length \(k\) and residue field \(\mathbb{F}_p\) (with \(p \mid b\)):
- **Equal-characteristic rings**, such as \(A = \mathbb{F}_p[t]/(t^k)\) or \(\mathbb{F}_p[\![t]\!]\): Here \(p \cdot 1_A = 0\) identically, so \(b \cdot 1_A = 0\) and \(N_b(A) = 1\) regardless of \(k\). Every coordinate with \(a \ge 2\) or \(c \ge 2\) vanishes identically; the entire system collapses at order \(1\) onto the six base variables \((P, R, XP, YP, YR, XYP) \in A^6\) (for \(b = 2, A = \mathbb{F}_2\), this gives a state space of at most \(64\) states with \(\mathcal{B}_{2, 2} = \{\mathbf{0}\}\), first hit at level \(3\) at cell \((6, 7)\)).
- **Mixed-characteristic Witt-vector rings**, \(A = W_k(\mathbb{F}_p) = \mathbb{Z}/p^k\mathbb{Z}\) [cite: 348]: Here \(p \cdot 1_A \ne 0\), so \(N_b(A) = \lceil k / \nu_p(b) \rceil\) grows linearly with \(k\). Non-trivial \(p\)-adic carry propagation activates progressively higher prefix-sum orders across the quarter-disk \(\Omega(b, p^k)\).
- **Scope note on non-commutative lifts:** Because the baseline ray-crossing recurrence only uses integer scalar multiplication and addition, lifting the coefficient alphabet directly to a non-commutative ring \(A\) (such as matrix rings \(M_d(\mathbb{Z}/m\mathbb{Z})\)) only sees the underlying \(\mathbb{Z}\)-module \((A, +)\) and its \(b\)-nilpotency index \(N_b(A)\). To make non-commutativity genuinely dynamical, one must lift the crossing rule itself to a non-abelian group \((G, \cdot)\) using path-ordered products in place of \(X\) and \(Y\), where the failure of \(X\) and \(Y\) to commute breaks the 1D Lemma and moves outside Theorem 1.

---

### Structural Anomalies: Triangular Thresholds and the \(p = 2\) Ghost Obstruction

Theorem 2 does more than prove rationality; it predicts **exact arithmetic thresholds** and a **unique \(2\)-adic obstruction** that quantitatively explain the \((2, 8)\) and \((2, 16)\) baselines.

#### 1. The Triangular-Number Activation Law and the \(m = 64\) Gap
For \(A = \mathbb{Z}/p^k\mathbb{Z}\) with \(\nu = \nu_p(b) \ge 1\), a prefix-sum pair \((a, c)\) first becomes active (nonzero modulo \(p^k\)) at the exact exponent
\[
k_{\text{crit}}(a, c) = \nu \left(\binom{a}{2} + \binom{c}{2}\right) + 1.
\]
For \(b = 2\) (\(\nu = 1\)), new coordinates activate at \(k = n + 1\) if and only if \(n\) is a **sum of two triangular numbers**, which by the identity
\[
\binom{a}{2} + \binom{c}{2} = n \iff (2a - 1)^2 + (2c - 1)^2 = 8n + 2
\]
and Jacobi's two-square theorem occurs if and only if every prime \(q \equiv 3 \pmod 4\) divides \(4n + 1\) to an even power.

| Modulus \(m = 2^k\) | Weight \(n = k - 1\) | Newly activated \((a, c)\) pairs (mod 2) | Key structural event |
| :--- | :--- | :--- | :--- |
| \(m = 2\) (\(k=1\)) | \(0\) | \((0,0), (1,0), (0,1), (1,1)\) | Base 6-variable Conant automaton |
| \(m = 4\) (\(k=2\)) | \(1\) | \((2,0), (2,1), (0,2), (1,2)\) | Order-2 pure/mixed sums enter |
| \(m = 8\) (\(k=3\)) | \(2\) | **Only \((2, 2)\)** | \(\binom{3}{2} = 3\) still zero; \(4 X^2 Y^2 P\) isolated |
| \(m = 16\) (\(k=4\)) | \(3\) | \((3,0), (3,1), (0,3), (1,3)\) | Order-3 enters; \((2,2)\) lifts to mod 4 |
| \(m = 32\) (\(k=5\)) | \(4\) | \((3,2), (2,3)\) | Order-5 mixed sums enter |
| \(m = 64\) (\(k=6\)) | \(5\) | **None (arithmetic gap)** | \(4(5)+1 = 21 = 3 \cdot 7\); no new coordinates |
| \(m = 128\) (\(k=7\)) | \(6\) | \((4,0), (4,1), (0,4), (1,4), (3,3)\) | Double activation: \(6 = 6+0 = 3+3\) |

Notice how this immediately explains the exact coordinate reported in `co-scientist-brief.md` for \(b = 2, m = 8\): because \(\binom{3}{2} = 3 \ge 3\), every order-3 prefix sum (\(X^3 P, Y^3 P\), etc.) is **automatically annihilated modulo \(8\)**, leaving \(4 X^2 Y^2 P \pmod 8\) as the **sole** weight-2 coordinate.

#### 2. Proof of the Eigenvalue-1 Ghost Trap for \(b \equiv 2 \pmod 4\) and Its Vanishing for Odd \(p\) and \(4 \mid b\)
To understand why \((2, 8)\) drops to \(17/40\) and \((2, 16)\) drops by another factor of \(\approx 1/2\), consider the profinite tower of factor maps
\[
\dots \twoheadrightarrow \mathcal{S}_{b, p^{k+1}} \xrightarrow{\pi_k} \mathcal{S}_{b, p^k} \twoheadrightarrow \dots \twoheadrightarrow \mathcal{S}_{b, p}.
\]
When a cell becomes a bubble modulo \(p^k\) (entering \(\mathcal{B}_{b, p^k}\)), its lifted state in \(\mathcal{S}_{b, p^{k+1}}\) lies in the invariant \(\mathbb{F}_p\)-vector space \(\ker(\pi_k)\) (the top \(p^k\)-digit layer). Inside \(\ker(\pi_k)\), the self-preserving diagonal action on a higher-order coordinate \(\widetilde{P}_{a, c}\) (mapping \(X^a Y^c(XYP) \to X^a Y^c P\)) has coefficient \(B^2 c_{a, a-1}(b, 0, e_0) c_{c, c-1}(b, 0, f_0) \pmod p\).

#### Theorem 3 (The Parity Anomaly and Higher-Order Diagonal Classification)
*For any integer \(b \ge 2\) and any prime \(p \mid b\):*
1. *For \(a = 2\), the exact diagonal coefficient is \(c_{2, 1}(b, 0, e_0) = \frac{b(b + 2e_0 - 1)}{2}\). Consequently:*
   - *If \(p = 2\) and \(b \equiv 2 \pmod 4\) (so \(\nu_2(b) = 1\)), then \(c_{2, 1}(b, 0, e_0) \equiv 1 \pmod 2\) for all \(e_0\).*
   - *If \(p = 2\) and \(4 \mid b\), or if \(p \ge 3\) is any odd prime dividing \(b\), then \(c_{2, 1}(b, 0, e_0) \equiv 0 \pmod p\).*
2. *For every odd prime \(b = p \ge 3\) and every \(a \ge 2\), \(c_{a, a-1}(p, 0, e_0) \equiv 0 \pmod p\).*

**Proof (logical deduction).** For \(a = 2\), direct summation gives \(g(d) = \sum_{f=0}^{b-1} (bd + e_0 - f - 1) = b^2 d + b(e_0 - 1) - \binom{b}{2}\), whose constant value at \(d = 1\) is \(c_{2, 1}(b, 0, e_0) = \frac{b(b + 2e_0 - 1)}{2}\). Since \(b + 2e_0 - 1\) is odd whenever \(b\) is even, \(\nu_2(c_{2, 1}) = \nu_2(b) - 1\), which vanishes if and only if \(b \equiv 2 \pmod 4\). For any odd prime \(p \mid b\), \(2\) is a unit modulo \(p\), so \(\nu_p(c_{2, 1}) = \nu_p(b) \ge 1\). For \(b = p\) odd and \(a \ge 3\), Vandermonde's identity gives the forward difference \(\Delta_d \binom{pd + C}{a - 1} = \sum_{t=1}^p \binom{p}{t} \binom{pd + C}{a - 1 - t} \equiv \binom{pd + C}{a - 1 - p} \pmod p\). Applying \(\Delta_d^{a-2}\) to extract \(c_{a, a-1}\) lowers the bottom index to \((a - 1) - (a - 2)p\), which is strictly negative for all \(p \ge 3\) and \(a \ge 3\); hence \(c_{a, a-1}(p, 0, e_0) \equiv 0 \pmod p\). \(\square\)

**Why this explains \(17/40\) and \(\approx 0.2138787\):**
For \(b = 2\) and \(m = 8\), whenever all coordinates of weight \(\le 1\) are even, every lower-order term in \(X^2 Y^2 P' \pmod 2\) vanishes, leaving \(X^2 Y^2 P' \equiv c_{2,1}(2,0,e_0) c_{2,1}(2,0,f_0) X^2 Y^2 P \equiv X^2 Y^2 P \pmod 2\) in **all four children**. Thus, the state \(X^2 Y^2 P \equiv 1 \pmod 2\) is an unkillable eigenvalue-\(1\) invariant that perpetually injects \(4 \pmod 8\) into \(XY P'\) and thence into \(P'' \equiv 4 \pmod 8\), creating a permanent **anti-bubble ghost trap** disjoint from \(\mathcal{B}_{2, 8}\). At every subsequent power \(m = 2^{k+1}\) (\(k \ge 3\)), the same identity holds on the top bit of \(4 X^2 Y^2 P \pmod{2^{k+1}}\): any cell that becomes a bubble modulo \(2^k\) (forcing \(X^2 Y^2 P \equiv 0 \pmod{2^{k-2}}\)) must also have its \((k-2)\)-th bit of \(X^2 Y^2 P\) equal to \(0\), or else \(4 X^2 Y^2 P \equiv 2^k \pmod{2^{k+1}}\) locks the entire subtree into an anti-bubble ghost trap. Each bit kills roughly half of the surviving bubble measure, matching the empirical ratio \(\beta(2, 16) / \beta(2, 8) \approx 0.2138787 / 0.425 \approx 0.50324\).

---

### Profinite Measure Theory: Exact vs. Asymptotic \(p\)-Adic Bubbles

Lifting to the inverse limit \(\mathbb{Z}_p = \varprojlim_k \mathbb{Z}/p^k\mathbb{Z}\) (for \(p \mid b\)) reveals an important measure-theoretic distinction:
- **Exact \(\mathbb{Z}_p\)-bubbles** (finite-level cells whose future colors are identically \(0 \in \mathbb{Z}_p\)) cannot exist on the blank page: because all finite-level ray colors are integers and \(\mathbb{Z} \hookrightarrow \mathbb{Z}_p\) is injective, an exact \(\mathbb{Z}_p\)-bubble would be a \(\mathbb{Z}\)-bubble, contradicting the no-bubble theorem at any prime \(L \nmid b\).
- **Asymptotic \(p\)-adic bubbles**, defined as the profinite intersection \(\mathcal{A}_p := \bigcap_{k=1}^\infty \text{Bubbles}(b, p^k) \subseteq [0, 1]^2\), consist of points whose nested \(b\)-adic neighborhoods have ray colors converging to \(0\) in the \(p\)-adic norm (\(|P_n|_p, |R_n|_p \to 0\)), with bubble-onset level \(n_k \to \infty\). By continuity of Lebesgue measure from above,
\[
\mu(\mathcal{A}_p) = \lim_{k \to \infty} \beta(b, p^k) \in [0, 1].
\]
Thus \(\mu(\mathcal{A}_p)\) is a well-defined \(p\)-adic dynamical invariant that can in principle be \(0\), strictly between \(0\) and \(1\), or even \(1\), depending on whether non-bubble closed classes exist in \(\ker(\pi_k)\).

---

### Falsifiable Predictions, Failure Modes, and Computational Verification Plan

Every prediction below can be tested directly by constructing the explicit finite integer matrices \(\widetilde{M}_{e, f}\) from Theorem 1, computing the reachable state graph from the blank-page root \(\widetilde{P}_{0,0} = \widetilde{R}_{0,0} = 1\) (all other coordinates \(0\)), finding its strongly connected components (Tarjan's algorithm) [cite: 349, 350, 351], and solving the resulting sparse rational linear system for \(h(s_0) = \beta(b, m)\).

1. **Exact Rationality and Geometric \(2\)-Adic Decay for \((2, 2^k)\) (Conjecture):**
   - *Prediction:* \(\beta(2, 16)\) is an exact rational number agreeing with \(0.2138787\dots\), and for \(k \ge 3\), \(\beta(2, 2^k)\) decays geometrically at rate \(2^{-k}\) (\(\lim_{k \to \infty} \beta(2, 2^{k+1})/\beta(2, 2^k) = 1/2\)), yielding \(\mu(\mathcal{A}_2) = 0\).
   - *Verification:* Solve the exact Markov chain for \((2, 2), (2, 4), (2, 8), (2, 16)\), and \((2, 32)\) (confirming \(17/40\) at \(k = 3\) and obtaining the exact rational fraction for \(k = 4\)).
   - *Falsification:* If \(\beta(2, 32)/\beta(2, 16)\) deviates sharply from \(1/2\) (for example, dropping toward \(1/4\) due to a second independent non-diagonal ghost class in \(\ker(\pi_4)\)), the single-bit \(X^2 Y^2 P\) decay rate would be falsified and must be refined by the rank of the non-bubble invariant subspace in \(\ker(\pi_k)\).

2. **Qualitative Anomaly Between \(b \equiv 2 \pmod 4\) and Odd Primes / \(4 \mid b\) (Conjecture):**
   - *Prediction:* Because Theorem 3 eliminates all higher-order diagonal eigenvalue-\(1\) ghost traps for odd primes \(b = p \ge 3\) and for \(4 \mid b\), the towers \(\beta(4, 2^k)\) and \(\beta(3, 3^k)\) will exhibit qualitatively different behavior from \(\beta(2, 2^k)\)—specifically, no \(1/2\)-factor drop triggered at \(k_{\text{crit}}(2, 2)\) (which is \(k = 3\) for \(b = 3\), and \(k = 5\) for \(b = 4\) since \(\nu_2(4) = 2\)).
   - *Calibration and failure mode:* Theorem 3 proves only that the **diagonal** entries \(c_{a, a-1}\) vanish modulo \(p\) for \(a \ge 2\). Inside \(\ker(\pi_k)\), upward couplings (\(\widetilde{P}_{a, c}' \leftarrow B^2 \widetilde{P}_{a+1, c+1}\), which have unit coefficient \(B^2 \equiv 1 \pmod p\)) and downward couplings (\(\widetilde{P}_{a, c}' \leftarrow c_{a, i} \widetilde{P}_{i+\delta_X, \dots}\) for \(i < a - 1\)) remain active. Therefore, multi-weight non-diagonal anti-bubble cycles could still exist in \(\ker(\pi_k)\) for \(b = 3\) or \(b = 4\). Computing the closed communicating classes of \(\mathcal{S}_{3, 3}, \mathcal{S}_{3, 9}, \mathcal{S}_{3, 27}\) and \(\mathcal{S}_{4, 2}, \mathcal{S}_{4, 4}, \mathcal{S}_{4, 8}, \mathcal{S}_{4, 16}\) directly tests whether \(\mu(\mathcal{A}_3) > 0\) (or even \(1\)) versus decaying via multi-weight cycles.

3. **Synchronous Coupling in Composite \(b\)-Smooth Moduli (Computable Test):**
   - *Prediction:* For \(b = 6, m = 6\), both primes \(2\) and \(3\) divide \(b\), so \(\mathcal{S}_{6, 6} \subseteq \mathcal{S}_{6, 2} \times \mathcal{S}_{6, 3}\) collapses at order \(1\) (at most \(6^6 = 46{,}656\) states total, with far fewer reachable). Because both factors are driven synchronously by the same child pair \((e, f) \in \{0, \dots, 5\}^2\), the exact rational share \(\beta(6, 6)\) can be computed in seconds and compared against the independent product \(\beta(6, 2)\cdot \beta(6, 3)\) to measure whether synchronous branching induces positive correlation or mutual obstruction (\(\beta(6, 6) = 0\)).

4. **The \(m = 64\) No-New-Coordinate Plateau (Computable Test):**
   - *Prediction:* Comparing the transition from \(k = 5 \to 6\) (\(m = 32 \to 64\), where no new \((a, c)\) coordinates activate) against \(k = 6 \to 7\) (\(m = 64 \to 128\), where five new \((a, c)\) pairs activate simultaneously) should reveal a sharp jump in the dimension of \(\ker(\pi_k)\) and in the transient mixing time (second eigenvalue of \(T_{2, 2^k}\)) at \(k = 7\) relative to \(k = 6\).

## How this idea was made

No parent idea is recorded.

## References
<!-- citation_style: ieee -->

[347] [**NJA Sloane: Videos (2), Other Videos and Slides of Talks**](http://neilsloane.com/doc/videos_2.html), *neilsloane.com*.

[348] J. Commelin and R. Y. Lewis, [**Formalizing the Ring of Witt Vectors**](https://arxiv.org/abs/2010.02595), *arxiv.org*, 2020. 10.1145/3437992.3439919

[349] [**Tarjan's Strongly Connected Components Algorithm**](https://animated-algorithms.com/algorithms/tarjan/), *animated-algorithms.com*.

[350] [**Tarjan's strongly connected components algorithm - Wikipedia**](https://en.wikipedia.org/wiki/Tarjan%27s_strongly_connected_components_algorithm), *wikipedia.org*.

[351] [**Finding Strongly Connected Components: Tarjan's Algorithm | Baeldung on Computer Science**](https://www.baeldung.com/cs/scc-tarjans-algorithm), *baeldung.com*.

