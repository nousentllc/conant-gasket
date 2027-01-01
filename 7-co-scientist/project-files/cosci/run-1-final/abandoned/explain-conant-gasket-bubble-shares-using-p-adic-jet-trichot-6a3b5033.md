# Explain Conant Gasket Bubble Shares Using p-Adic Jet Trichotomy and Composite Coupling

**Goal:** Abstract & Intersectional Structure of the Conant Gasket
**Status:** HIGH POTENTIAL
**Review score:** 4.0 / 5
**Tournament record:** 3 won, 4 lost, 1 drawn of 8
**Generated on:** December 31, 2026

---

> ### Agent Insights
>
> The mathematical derivations and finite jet quotient frameworks are rigorous, robustly substantiated, and successfully resolve the target bubble-share anomaly. However, several limitations and open questions temper this assessment. Specifically, the interpretation of profinite limits requires careful distinction from true measure behaviors, and certain conjectured higher-dimensional extensions face severe computational barriers that preclude exhaustive verification. While the core algebraic structures are well-established, these analytical nuances and scalability hurdles warrant careful consideration in future explorations.

## Abstract

The proposed framework linearizes the $(b, m)$ Conant gasket subdivision by lifting cell states to an infinite jet space of iterated strict prefix sums, where Chinese Remainder Theorem coupling and $p$-adic valuations of $b$ and $b - 1$ induce a trichotomy for prime-power moduli $p^k$: an infinite-rank observability regime ($p \nmid b(b-1)$), a linearly truncated regime ($p \mid b - 1$) with a sharp bubble-exclusion strip, and a quadratically truncated finite-state regime ($p \mid b$) whose Pontryagin-dual minimal observability quotient $V_{b, p^k}$ guarantees 2D $[b, b]$-automaticity, rational bubble shares, and exact graph-directed IFS Hausdorff dimensions for the non-bubble fractal. Within the $p \mid b$ regime, a 2-adic valuation drop selects $p = 2, b \equiv 2 \pmod 4$ ($k \ge 3$) as the arithmetic source of a universal $\mathbb{F}_2$-invariant functional $\Phi_k$ that vanishes on bubbles and produces a forward-invariant trapping hyperplane (splitting at $k = 3$ and non-split for $k \ge 4$), yielding an exact $\mathbb{F}_2$-cocycle proof of the $17/40$ bubble share for $(2, 8)$ and demonstrating positive-measure trapping for $(6, 8)$ and $(2, 16)$. Finally, encoding the grid as formal power series reveals a factored matrix $b$-Mahler equation dual to 2D Cartier decimation, clarifies the profinite $\mathbb{Z}_p$-limits as $k \to \infty$, and motivates a cyclic $d$-dimensional cubical generalization predicted to shift the $2$-adic trapping threshold to $m = 2^{d+1}$.

## Core Hypothesis and Innovations

### 1. Overview: The \(p\)-Adic Jet Trichotomy and Composite Coupling

In the baseline planar construction (`co-scientist-brief.md`, generalizing Conant 2019 and McIlroy 2023), integers \(b \ge 2\) and \(m \ge 2\) govern the evolution of cumulative top-edge and left-edge sums \((P, R) \in (\mathbb{Z}/m\mathbb{Z})^2\) across levels \(n \to n + 1\) at child \((bp + e, bq + f)\) (\(0 \le e, f < b\)) via
\[
R' = T_e = R + B(XP) + eP, \qquad P' = P + B(Y T_e) + f T_e, \qquad B = b - 1,
\]
where \(X\) and \(Y\) are strict prefix sums along rows and columns. Both recurrences hold unchanged along the top and left boundaries (\(p = 0\) or \(q = 0\)), where strict prefix sums over empty index sets vanish. A cell is locally blank when \(P \equiv 0\) and \(T_0 = R + B(XP) \equiv 0 \pmod m\) (since \(T_e = T_0 + eP\)), and is a bubble when this holds in the cell and all its descendants.

Because the recurrences are \(\mathbb{Z}\)-linear, lifting each cell to the infinite jet vector \(\mathcal{J}_m = (\mathbb{Z}/m\mathbb{Z})^{\mathbb{N}^2 \times \{P, R\}}\) of all iterated strict prefix sums \(P(a, c) = X^a Y^c P\) and \(R(a, c) = X^a Y^c R\) converts the global subdivision into \(b^2\) local linear maps \(M_{e, f}: \mathcal{J}_m \to \mathcal{J}_m\). For a prime-power modulus \(m = p^k\), the \(p\)-adic valuations \(r = v_p(b)\) and \(r' = v_p(b - 1)\) partition the dynamics into three regimes:

```mermaid
flowchart TD
    A["Lift cell state to infinite prefix-sum jet space"] --> B{"Prime p dividing m"}
    B -->|"p does not divide b(b-1)"| C["Both b and b-1 are p-adic units"]
    C --> D["Infinite observability module; nonzero top edge prevents bubbles"]
    B -->|"p divides (b-1)"| E["Linear truncation A'(b,p^k), bit-length ~ k^3/(3 r'^2)"]
    E --> F["No framed bubbles; sharp exclusion strip q < ceil(k/r')"]
    B -->|"p divides b"| G["Quadratic truncation A(b,p^k) and minimal V(b,p^k)"]
    G --> H["2D [b,b]-automatic; exact rational bubble share in [0,1]"]
    H --> I{"p = 2, b = 2 (mod 4), k >= 3?"}
    I -->|"No (k<=2, odd p, or 4 divides b)"| J["No parity-freezing invariant on K_k (Conjecture: share = 1, dim_H = log_b rho)"]
    I -->|"Yes"| K["Universal F_2-obstruction Phi_k; split Q_3, non-split Q_k (k>=4)"]
    K --> L["Trapping hyperplane avoids bubbles (proved b=2,6; conjectured all b=2 mod 4)"]
```

- **Coprime non-contracting regime (\(p \nmid b(b - 1)\)).** Both \(b\) and \(B\) are \(p\)-adic units, so upward jet coupling never truncates; the observability module has infinite rank, recovering the arbitrary-boundary no-bubble theorem of `co-scientist-brief.md`. (Note that non-closure of finite jet quotients proves infinite rank of the general observability module, not that the specific framed-root sequence fails to be \([b, b]\)-automatic.)
- **Coprime contracting regime (\(p \mid (b - 1)\), \(r' = v_p(b - 1) \ge 1\)).** Powers of \(B\) truncate the jet space along a linear order boundary \(a + c < \lceil k / r' \rceil\), yielding a finite abelian \(p\)-group tree automaton \(A'_{b, p^k}\) whose bit-length grows cubically in \(k\). Every framed page remains bubble-free because reduction modulo \(p\) acts via \(\mathrm{SL}_2(\mathbb{F}_p)\) on \((P, R) = (1, 1) \not\equiv (0, 0) \pmod p\), while arbitrary nonzero-top-edge pictures obey a sharp bubble-exclusion strip \(0 \le q < \lceil k / r' \rceil\).
- **Divisible contracting regime (\(p \mid b\), \(r = v_p(b) \ge 1\)).** Powers of \(b\) truncate the jet space along a quadratic precision boundary, producing a finite abelian \(p\)-group quotient \(A_{b, p^k}\) (bit-length quadratic in \(k\)) and its minimal observability quotient \(V_{b, p^k}\). Here bubbles can form, their Lebesgue measure \(\mu(b, p^k)\) is necessarily an exact rational number, and when \(\{0\}\) is the unique absorbing component, the non-bubble fractal has exact Hausdorff dimension \(\log_b \rho(A_{\mathrm{trans}})\).

#### Chinese Remainder Theorem (CRT) Decomposition and Composite Coupling

For composite \(m = \prod_{i=1}^s p_i^{k_i}\), \(\mathbb{Z}/m\mathbb{Z} \cong \prod_{i=1}^s \mathbb{Z}/p_i^{k_i}\mathbb{Z}\) splits **cell-wise** bubble membership: a specific cell is a bubble modulo \(m\) if and only if it is simultaneously a bubble modulo every \(p_i^{k_i}\). (CRT does not split *global* bubble existence across primes, since different cells could in principle bubble modulo different prime powers without any single cell bubbling modulo both.) Letting \(E_i\) be the event that an i.i.d. uniform infinite child word \(((e_1, f_1), (e_2, f_2), \dots)\) produces a bubble modulo \(p_i^{k_i}\), the composite bubble share is \(\mu(b, m) = \mathbb{P}(\bigcap_{i=1}^s E_i)\). Because all components evolve under the *same* shared child indices \((e_n, f_n)\), the events \(E_i\) are coupled on the diagonal of the product automaton, giving three exact quantitative cases:
1. If any \(p_i \nmid b\), then \(\mu(b, p_i^{k_i}) = 0\) on framed pages, forcing \(\mu(b, m) = 0\).
2. If every \(p_i \mid b\) and \(\mu(b, p_j^{k_j}) = 1\) for all \(j \neq i_0\), then \(\mathbb{P}(E_j) = 1\) for all \(j \neq i_0\), so without any independence assumption \(\mu(b, m) = \mu(b, p_{i_0}^{k_{i_0}})\) (for instance, \(\mu(6, 24) = \mu(6, 8)\) whenever \(\mu(6, 3) = 1\)).
3. If two or more factors dividing \(b\) each have shares strictly in \((0, 1)\), \(\mu(b, m)\) remains an exact rational number governed by joint absorption on \(\prod_{i=1}^s V_{b, p_i^{k_i}}\), bounded unconditionally by the Fréchet inequalities \(\max(0, \sum_{i=1}^s \mu(b, p_i^{k_i}) - (s - 1)) \le \mu(b, m) \le \min_i \mu(b, p_i^{k_i})\).

---

### 2. Exact Jet-Space Linearization, Finite Quotients, Observability, and Fractal Dimension

#### Closed-Form Subdivision Coefficients and Local Jet Expansion

Expanding \(R'\) and \(P'\) in the binomial basis \(\binom{e}{s_x}\binom{f}{s_y}\) (\(s_x, s_y \in \{0, 1\}\)) gives
\[
R' = R + B(XP) + eP, \qquad
P' = P + B(YR) + B^2(XYP) + eB(YP) + fR + fB(XP) + efP.
\]
Every constituent term has the factorized form \(\alpha \binom{e}{s_x}\binom{f}{s_y}(X^{\delta_x} Y^{\delta_y} Q)\) with scalar prefactor \(\alpha \in \{1, B, B^2\}\), \(s_x, s_y \in \{0, 1\}\), and shift \((\delta_x, \delta_y) \in \{0, 1\}^2\). By the 1D lift lemma in `co-scientist-brief.md`, for any sequence \(F\) at level \(n\) and \(G(bk + f) = \binom{f}{s} F(k)\), \((Y^j G)(bq + f_0) = \sum_{i=0}^j c_i(b, j, s, f_0)(Y^i F)(q)\). Applying the hockey-stick identity and forward differences in the Newton basis \(\binom{d-1}{i-1}\) yields exact closed forms for all \(j \ge 0\), \(0 \le i \le j\), and \(0 \le f_0 < b\) (with convention \(c_{-1} := 0\)):
\[
c_i(b, j, 0, f_0) = \sum_{t=0}^{i} (-1)^{i - t} \binom{i}{t} \binom{bt + f_0}{j}, \qquad
c_i(b, j, 1, f_0) = c_i(b, j + 1, 0, f_0) - b\, c_{i - 1}(b, j, 0, f_0).
\]
In particular, \(c_0(b, j, s, f_0) = \binom{f_0}{j + s}\); the leading coefficients are \(c_j(b, j, 0, f_0) = b^j\) (\(j \ge 0\)) and \(c_j(b, j, 1, f_0) = \binom{b}{2} b^{j-1}\) (\(j \ge 1\), with \(c_0(b, 0, 1, f_0) = f_0\)); and the sub-leading \(s = 0\) coefficient is \(c_{j-1}(b, j, 0, f_0) = b^{j-1} f_0 + \binom{b}{2} b^{j-2}(j - 1)\) for \(j \ge 2\) (with \(c_0(b, 1, 0, f_0) = f_0\)). *(Provenance: analytically derived from the hockey-stick identity and independently verified against direct iterated prefix-sum evaluation for \(b \in \{2, \dots, 6\}\), \(s \in \{0, 1\}\), \(0 \le j \le 5\), and all \(0 \le f_0 < b\).)*

Because \(X\) and \(Y\) act on independent coordinates and commute, applying this 1D expansion along each axis expresses every child jet \((X^a Y^c P')(bp + e_0, bq + f_0)\) and \((X^a Y^c R')(bp + e_0, bq + f_0)\) as a finite \(\mathbb{Z}\)-linear combination of parent jets \(Q(u + \delta_x, v + \delta_y)\) (\(0 \le u \le a\), \(0 \le v \le c\), \(Q \in \{P, R\}\)) with axis-factorized coefficients \(\alpha\, c_u(b, a, s_x, e_0)\, c_v(b, c, s_y, f_0)\).

#### Theorem 1 (Coordinate-Aligned Jet Quotient for \(p \mid b\) — proved universally)

*Fix \(b \ge 2\), a prime \(p \mid b\) with \(r = v_p(b) \ge 1\), and \(k \ge 1\). Define the deficit functions \(d_P(a, c) = \binom{a}{2} + \binom{c}{2}\) and \(d_R(a, c) = \binom{a+1}{2} + \binom{c}{2}\), and precision profile \(w_Q(a, c) = \max(0, k - r\, d_Q(a, c))\) for \(Q \in \{P, R\}\). Then the finite abelian \(p\)-group*
\[
A_{b, p^k} = \bigoplus_{a, c \ge 0} \left(\mathbb{Z}/p^{w_P(a, c)}\mathbb{Z} \;\oplus\; \mathbb{Z}/p^{w_R(a, c)}\mathbb{Z}\right)
\]
*is closed under all \(b^2\) child maps \(M_{e, f}\), determines \((P, R) \pmod{p^k}\) at all descendants, and is the minimal coordinate-aligned quotient of the free jet group \(\mathcal{J}\) determining \(P \pmod{p^k}\) at all descendants.*

**Proof.**
- *Closure.* Observe \(d_P(a + 1, c) = d_R(a, c)\). Closure requires \(v_p(C_{\mathrm{term}}) \ge r(d_Q(\alpha, \gamma) - d_{Q'}(a, c))\) for every term mapping parent jet \(Q(\alpha, \gamma)\) to target \(Q'(a, c)\). For all \(0 \le i \le j\), \(\binom{i+1}{2} - \binom{j}{2}\) equals \(j\) if \(i = j\) and is \(\le 0\) if \(i \le j - 1\). Since \(v_p(c_j(b, j, 0, f_0)) = rj\) and every \(c_i \in \mathbb{Z}\) has \(v_p(c_i) \ge 0\),
  \[
  v_p\bigl(c_i(b, j, 0, f_0)\bigr) \;\ge\; r\left(\binom{i + 1}{2} - \binom{j}{2}\right) \qquad \forall\, 0 \le i \le j,\; 0 \le f_0 < b. \tag{1}
  \]
  Inspecting all 10 constituent terms of \(R'(a, c)\) and \(P'(a, c)\): in \(R'(a, c)\), all three terms (\(R, B(XP), eP\)) have \(d_Q - d_R(a, c) \le 0\); in \(P'(a, c)\), \(P\) and \(efP\) have \(d_Q - d_P(a, c) \le 0\), while \(fR\) and \(fB(XP)\) carry \(c_u(b, a, 0, e_0)\) with \(d_Q - d_P \le \binom{u+1}{2} - \binom{a}{2}\), \(eB(YP)\) carries \(c_v(b, c, 0, f_0)\) with \(d_Q - d_P \le \binom{v+1}{2} - \binom{c}{2}\), and \(B(YR)\) and \(B^2(XYP)\) carry \(c_u(b, a, 0, e_0) c_v(b, c, 0, f_0)\) with \(d_Q - d_P = (\binom{u+1}{2} - \binom{a}{2}) + (\binom{v+1}{2} - \binom{c}{2})\). Applying (1) along one or both axes establishes closure universally.
- *Coordinate-aligned minimality.* Let \((\tilde{w}_P, \tilde{w}_R)\) define any closed coordinate-aligned quotient determining \(P \pmod{p^k}\), so \(\tilde{w}_P(0, 0) \ge k\). Using exclusively unique-source parent jets in \(P'\) (eliminating cross-term cancellation): (i) in \(X^a P'\), \(P(a + 1, 0)\) arises uniquely from \(fB(XP)\) with coefficient \(B b^a f_0\), so \(f_0 = 1\) forces \(\tilde{w}_P(a, 0) \ge k - r\binom{a}{2}\); (ii) symmetrically, in \(Y^c P'\), \(P(0, c + 1)\) arises uniquely from \(eB(YP)\) with coefficient \(B e_0 b^c\), so \(e_0 = 1\) forces \(\tilde{w}_P(0, c) \ge k - r\binom{c}{2}\); (iii) in \(X^a Y^c P'\) for all \(a, c \ge 0\), \(P(a + 1, c + 1)\) arises uniquely from \(B^2(XYP)\) with coefficient \(B^2 b^{a+c}\) of valuation \(r(a + c)\), so induction on \(\min(a, c)\) yields \(\tilde{w}_P(a, c) \ge k - r d_P(a, c)\); (iv) \(R(a, 0)\) arises uniquely in \(X^a P'\) from \(fR\) with coefficient \(b^a f_0\) (\(f_0 = 1\)), and \(R(a, c)\) (\(c \ge 1\)) arises uniquely in \(X^a Y^{c-1} P'\) from \(B(YR)\) with coefficient \(B b^{a+c-1}\), forcing \(\tilde{w}_R(a, c) \ge k - r d_R(a, c)\). Taking \(\max(0, \cdot)\) proves \(\tilde{w}_Q \ge w_Q\). \(\blacksquare\)

Active generators fill the quarter-disk \(\binom{a}{2} + \binom{c}{2} < k/r\), so the generator count scales as \(N_k \sim \pi k / r\) and the ambient bit-length scales as \(\log_p |A_{b, p^k}| \sim \frac{\pi}{2} k^2 / r\).

#### Theorem 2 (Coordinate-Aligned Jet Quotient and Sharp Exclusion Strip for \(p \mid (b - 1)\) — proved universally)

*Fix \(b \ge 2\), a prime \(p \mid (b - 1)\) with \(r' = v_p(b - 1) \ge 1\), and \(k \ge 1\), and set \(L_0 = \lceil k / r' \rceil\).*
1. *(Linear jet quotient)* *With \(w'_P(a, c) = w'_R(a, c) = \max(0, k - r'(a + c))\), the finite abelian \(p\)-group \(A'_{b, p^k} = \bigoplus_{a, c \ge 0} (\mathbb{Z}/p^{w'_P(a, c)}\mathbb{Z} \oplus \mathbb{Z}/p^{w'_R(a, c)}\mathbb{Z})\) is closed under all \(b^2\) child maps and is the minimal coordinate-aligned quotient of \(\mathcal{J}\) determining \(P \pmod{p^k}\) at all descendants. Its active generator count is \(N'_k = L_0(L_0 + 1) \sim k^2/(r')^2\) and \(\log_p |A'_{b, p^k}| = L_0(L_0 + 1)(k - \frac{2r'(L_0 - 1)}{3}) \sim k^3/(3(r')^2)\).*
2. *(Sharp bubble-exclusion strip)* *For any starting picture whose top edge satisfies \(h(p_0, 0) \not\equiv 0 \pmod p\) for all \(p_0\), no cell \((p_0, q_0)\) in rows \(0 \le q_0 < L_0\) can be a bubble modulo \(p^k\). Conversely, bubbles with nonzero top edge exist at row \(q_0 = L_0\) for every \(p \mid (b - 1)\) and every \(k \ge 1\); in particular, when \(k \le r'\), \(A'_{b, p^k} = (\mathbb{Z}/p^k\mathbb{Z})^2\) acts by the invertible \(\mathrm{SL}_2(\mathbb{Z}/p^k\mathbb{Z})\) shear \(\begin{pmatrix} 1 + ef & f \\ e & 1 \end{pmatrix}\).*

**Proof.**
1. *Closure and minimality.* Every term in \(R', P'\) shifting jet order by \((\delta_x, \delta_y) \in \{0, 1\}^2\) carries the prefactor \(B^{\delta_x + \delta_y}\) of valuation \(r'(\delta_x + \delta_y)\), while \((u + \delta_x + v + \delta_y) - (a + c) \le \delta_x + \delta_y\), proving closure. Order-preserving \(s = 0\) terms carry the \(p\)-adic unit coefficient \(b^{a+c} \equiv 1 \pmod p\) (note that \(s = 1\) coefficients can carry non-unit factors \(\binom{b}{2}\) when \(p = 2, b \equiv 1 \pmod 4\)). Inducting on \(a + c\) using only \(s = 0\) or \(j = 0\) unique-source terms—\(fR\) in \(P'(a, 0)\) at \(f_0 = 1\), \(B(XP)\) in \(R'(a - 1, c)\), \(B(YR)\) in \(P'(a, c - 1)\), and \(eP\) in \(R'(0, c)\) at \(e_0 = 1\)—proves minimality.
2. *Exclusion strip.* Suppose cell \(C = (p_0, q_0)\) at level \(n_0\) is a bubble modulo \(p^k\) with \(q_0 < L_0\). We prove by induction on \(j \in \{0, \dots, L_0 - 1\}\) that \(B^j Y^j P \equiv 0\) and \(B^j Y^j T_e \equiv 0 \pmod{p^k}\) on \(C\) and all its descendants at every level \(n \ge n_0\). The base case \(j = 0\) is the bubble definition. Given \(j \le L_0 - 2\), expanding \(B^j (Y^j P')(bp + e, bq + f_0) \equiv 0 \pmod{p^k}\) via \(P' = (P + B Y T_e) + f T_e\) annihilates every term with \(i \le j\) in \(B^j Y^i P, B^j Y^i T_e\) and every term with \(i < j\) in \(B^{j+1} Y^{i+1} T_e\), leaving \(b^j B^{j+1} Y^{j+1} T_e \equiv 0 \pmod{p^k}\). Since \(p \nmid b\), \(B^{j+1} Y^{j+1} T_e \equiv 0 \pmod{p^k}\) for all \(e\); subtracting \(e = 0\) from \(e = 1\) gives \(B^{j+1} Y^{j+1} P \equiv 0 \pmod{p^k}\). At level \(n_0\), since \(v_p(B^j) = j r' \le (L_0 - 1)r' < k\) for all \(0 \le j \le q_0\), dividing by \(p^{j r'}\) gives \(Y^j P(p_0, q_0) \equiv 0 \pmod p\) for \(0 \le j \le q_0\). The unit-diagonal triangular system \(Y^j P(p_0, q_0) = \sum_{u < q_0} \binom{q_0 - u - 1}{j - 1} P(p_0, u) \equiv 0 \pmod p\) forces \(P(p_0, u) \equiv 0 \pmod p\) for all \(u \le q_0\), contradicting \(h(p_0, 0) = P(p_0, 0) \not\equiv 0 \pmod p\).
3. *Explicit sharpness at \(q_0 = L_0\).* Choose \(n_0\) with \(b^{n_0} > L_0\). Set \(P(p, q) = (-1)^q \binom{L_0 - 1}{q}\) for \(0 \le q < L_0\) and \(P(p, q) = 0\) for \(q \ge L_0\) (realized by \(h(p, 0) = 1 \not\equiv 0 \pmod p\) and \(h(p, q) = P(p, q) - P(p, q - 1)\)). For every \(1 \le c < L_0\), the binomial identity \(\sum_{u=0}^{L_0 - 1} (-1)^u \binom{L_0 - 1}{u} \binom{L_0 - 1 - u}{c - 1} = \binom{L_0 - 1}{c - 1} \sum_{u=0}^{L_0 - c} (-1)^u \binom{L_0 - c}{u} = 0\) gives \(Y^c P(p, L_0) = 0\) identically in \(\mathbb{Z}\) (and \(P(p, L_0) = 0\) for \(c = 0\)), hence \(X^a Y^c P(p, L_0) = 0\) for all \(a \ge 0, 0 \le c < L_0\). Setting \(v \equiv 0\) (\(R \equiv 0\)) makes \((0, L_0)\) a minimal modulo-\(p^k\) bubble when the left edge vanishes. To make *both* frame edges nonzero modulo \(p\), additionally set \(R(p, q) = (-1)^p \binom{L_0 - 1}{p}\) for \(0 \le p < L_0\) and \(R(p, q) = 0\) for \(p \ge L_0\) (so \(v(0, q) = 1 \not\equiv 0 \pmod p\)); then \(X^a Y^c R(L_0, L_0) = 0\) for all \(0 \le a < L_0, c \ge 0\), making \((L_0, L_0)\) a bubble modulo \(p^k\) (verified directly at \((1, 1)\) for \((3, 2)\) and \((2, 2)\) for \((3, 4)\)). As \(k \to \infty\), the exclusion strip expands across all finite rows \(q \ge 0\), restoring arbitrary-boundary bubble exclusion over \(\mathbb{Z}_p\). \(\blacksquare\)

#### Canonical Minimal Observability Quotient \(V_{b, m}\) and Pontryagin-Dual HNF Algorithm

Let \(\mathcal{F}_m = \bigoplus_{\mathbb{N}^2 \times \{P, R\}} (\mathbb{Z}/m\mathbb{Z})\) be the finitely supported dual of \(\mathcal{J}_m\), spanned by coordinate functionals \(P_{a, c}\) and \(R_{a, c}\). Define the **observability submodule** \(\mathcal{O}_{b, m} \subseteq \mathcal{F}_m\) as the smallest \(\mathbb{Z}/m\mathbb{Z}\)-submodule containing the local drawn-line outputs \(P_{0, 0}\) and \(T_0 = R_{0, 0} + B P_{1, 0}\) and closed under all dual pullbacks \(M_{e, f}^T\), and set
\[
V_{b, m} \;=\; \mathrm{Hom}_{\mathbb{Z}/m\mathbb{Z}}(\mathcal{O}_{b, m}, \mathbb{Z}/m\mathbb{Z}).
\]
Because \(\mathbb{Z}/m\mathbb{Z}\) is a self-injective (Frobenius) ring, the restriction map gives a canonical isomorphism \(V_{b, m} \cong \mathcal{J}_m / \mathcal{O}_{b, m}^\perp\) even when \(\mathcal{O}_{b, m}\) has infinite rank. Thus:
- Unlike linear realization over arbitrary commutative rings (founded for commutative rings and Noetherian integral domains by Rouchaleau, Wyman, and Kalman 1972)—where observability–controllability duality can fail because injective module maps need not remain residually injective modulo maximal ideals (Brewer, Bunce, and Van Vleck 1986 [cite: 529, 677, 678]; established prior art)—exact observability minimization over \(\mathbb{Z}/m\mathbb{Z}\) is unconditionally solved by Pontryagin duality.
- When \(p \mid b\), let \(\mathcal{B}_{b, p^k} \le A_{b, p^k}\) be the **bubble subgroup** (the maximal \(M_{e, f}\)-invariant subgroup inside \(\ker \Omega\), where \(\Omega(x) = (P(0, 0), T_0(0, 0))\)). Two states produce identical drawn lines at all descendants if and only if their difference lies in \(\mathcal{B}_{b, p^k}\), giving the canonical identification \(V_{b, p^k} \cong A_{b, p^k} / \mathcal{B}_{b, p^k}\), with \(0 \in V_{b, p^k}\) as the unique bubble state.
- **Dual-HNF pullback closure algorithm:** Represent \(\phi \in \mathrm{Hom}(A_{b, p^k}, \mathbb{Z}/p^k\mathbb{Z})\) as a row vector \(c \in (\mathbb{Z}/p^k\mathbb{Z})^{N_k}\) with \(p^{k - w_i} \mid c_i\). Initialize an integer row Hermite Normal Form (HNF) lattice \(L_0 \subseteq \mathbb{Z}^{N_k}\) from \(\{\Omega_1, \Omega_2\} \cup \{p^k e_1, \dots, p^k e_{N_k}\}\), and iteratively compute the HNF of \(L_t\) together with all pullbacks \(r_i M_{e, f} \bmod p^k\) (\(r_{i, i} < p^k\)) until \(\log_p |C_t| = N_k k - \sum_i v_p(r_{i, i})\) stabilizes (2–4 iterations across all tested cases). The surviving rows directly coordinate \(V_{b, p^k} \cong A_{b, p^k} / \mathcal{B}_{b, p^k}\).

#### 2D \([b, b]\)-Automaticity, Rational Bubble Shares, and Exact GD-IFS Hausdorff Dimension

Notice a clean output distinction: \(V_{b, m}\) outputs the drawn-line pair \((P, T_0) \pmod m\), whereas \(A_{b, p^k}\) and \(A'_{b, p^k}\) output the full edge-sum pair \((P, R) \pmod{p^k}\). On both \(A_{b, p^k}\) and \(A'_{b, p^k}\) (and their CRT product whenever every prime \(p \mid m\) divides \(b(b - 1)\)), the framed root \(s_0 = (P = 1, R = 1, \text{higher jets } 0)\) satisfies the prolongability fixed-point condition \(M_{0, 0}(s_0) = s_0\). Consequently, the level-\(n\) edge-sum arrays \((P, R) \pmod m\) from a framed page nest consistently into a single infinite 2D \([b, b]\)-automatic sequence—equivalently characterized by a finite \([b, b]\)-kernel and 2D uniform morphisms (Salon 1986, 1987 [cite: 498, 506, 650]; Allouche and Shallit 2003 [cite: 499, 648, 655], Ch. 14, generalizing Eilenberg 1974 and Cobham 1972; established prior art). For arbitrary initial states not fixed by \(M_{0, 0}\), the automaton generates a level-indexed family of finite-state tree outputs.

Whenever \(\mathrm{rad}(m) \mid b\), finiteness of \(V_{b, m}\) yields two exact geometric consequences:
1. **Exact rationality of bubble shares.** Selecting a uniformly random point in \([0, 1]^2\) chooses i.i.d. uniform child indices \((e_n, f_n) \in \{0, \dots, b - 1\}^2\), inducing a finite-state Markov chain on the reachable state set \(S \subseteq V_{b, m}\) with stochastic operator \((P_{\mathrm{MC}} h)(v) = \frac{1}{b^2} \sum_{e, f} h(M_{e, f} v)\) on \(\mathbb{Q}^S\). The Lebesgue measure \(\mu(b, m)\) of all bubbles equals the absorption probability into \(0 \in V_{b, m}\), solving a finite \(\mathbb{Q}\)-linear system and hence lying in \(\mathbb{Q}\).
2. **Exact Hausdorff dimension of the non-bubble fractal and spectral invariance.** When \(\{0\}\) is the unique absorbing strongly connected component (SCC) reachable from \(s_0\), bubbles cover measure \(1\), and the reachable transient subgraph \(S_{\mathrm{trans}} = S \setminus \{0\}\) (with adjacency multigraph matrix \(A_{\mathrm{trans}}\) recording parallel edges when distinct \((e, f)\) share a target) defines a graph-directed iterated function system (GD-IFS) with contraction ratio \(1/b\). Crucially, \(S_{\mathrm{trans}}\) has **no sinks**: for every \(b \ge 2\) and \(m \ge 2\), finite differences of \(M_{e, f}^T(P_{0, 0}) = P_{0, 0} + B Y T_e + f T_e\) yield
   \[
   T_0 = \bigl(M_{0, 1}^T - M_{0, 0}^T\bigr)(P_{0, 0}), \qquad
   P_{0, 0} = \bigl(M_{1, 1}^T - M_{1, 0}^T - M_{0, 1}^T + M_{0, 0}^T\bigr)(P_{0, 0}),
   \]
   proving \(\mathcal{O}_{b, m} = \sum_{e, f} M_{e, f}^T(\mathcal{O}_{b, m})\), so \(M_{e, f}(v) = 0\) for all \(e, f\) forces \(v = 0\). Because the \(b^2\) base-\(b\) subcells have disjoint interiors, the graph-directed open set condition holds. By the multigraph Mauldin–Williams (1988) [cite: 141, 428, 430] theorem (and Theorem A of Block Gorman and Schulz 2022 for closed \(b\)-automatic subsets of \([0, 1]^2\)), whenever \(\log_b \rho(A_{\mathrm{trans}}) > 1\)—so countable 1D base-\(b\) grid boundary overlaps do not affect dimension—the geometric non-bubble set coincides up to 1D grid segments with the GD-IFS limit set and has exact Hausdorff dimension \(\dim_H = \log_b \rho(A_{\mathrm{trans}})\).

Direct computation on the baseline Conant gasket \((2, 2)\) yields \(\rho(A_{\mathrm{trans}}(2, 2)) \approx 3.849376920744\) and \(\dim_H \approx 1.944624942924\). This \(\rho(2, 2)\) is identically the square of the reciprocal of the smallest-modulus root (equivalently, the dominant root of the reciprocal polynomial) of the dominant degree-7 factor \(1 - x - 2x^2 + 2x^3 - 4x^4 + 4x^6 - 4x^7\) of the conjectural OEIS A328078 generating-function denominator, matching the dominant growth factor of its full-generation bisection OEIS A328080. Furthermore, direct sparse eigenvalue computation verifies **exact spectral invariance** across prime-power lifts: \(\rho(A_{\mathrm{trans}}(2, 4)) = \rho(A_{\mathrm{trans}}(2, 2)) \approx 3.849376920744\) and \(\rho(A_{\mathrm{trans}}(3, 9)) = \rho(A_{\mathrm{trans}}(3, 3)) \approx 8.3400374506\) (\(\dim_H \approx 1.93067903\)).

---

### 3. The Universal \(b \equiv 2 \pmod 4\) Obstruction Tower, \((2, 8)\), and Higher \(2\)-Adic Lifts

Throughout this section, we keep the coordinate-aligned single-step kernel \(K_k^A := \ker(A_{b, p^k} \to A_{b, p^{k-1}}) \cong \mathbb{F}_p^{N_k}\) (with bubble intersection \(B_k := \mathcal{B}_{b, p^k} \cap K_k^A\)) notationally distinct from the observability single-step kernel \(K_k^V := \ker(V_{b, p^k} \to V_{b, p^{k-1}})\).

#### Arithmetic Selection Rule: Why Trapping Singled Out \(p = 2, b \equiv 2 \pmod 4\)

For any \(b \ge 2\) and prime \(p \mid b\) with \(r = v_p(b)\), the \(s = 1\) leading lift coefficient satisfies \(v_p(\binom{b}{2} b^{j-1}) = jr - \mathbf{1}_{p = 2}\). This \(2\)-adic valuation drop expands \(\mathcal{O}_{2, 2}\) to \(6\) generators versus \(4\) generators for odd primes \(p = 3, 5\). More decisively, \(P(2, 2) = X^2 Y^2 P\) first activates at \(k = 2r + 1\), where its diagonal self-coupling modulo \(p\) on \(K_{2r+1}^A\) arises from \(B^2(XYP)\) and equals
\[
B^2\, c_1(b, 2, 0, e_0)\, c_1(b, 2, 0, f_0) \;\equiv\; B^2 \binom{b}{2}^2 \pmod p.
\]
Because \(v_p(\binom{b}{2}) = r - \mathbf{1}_{p = 2}\), this self-coupling is nonzero modulo \(p\) **if and only if \(p = 2\) and \(r = 1\), i.e., \(b \equiv 2 \pmod 4\)**. Direct linear-algebraic computation confirms that the space of common \(1\)-eigenvectors on \(K_{2r+1}^A\) has dimension \(1\) for \((2, 8)\) and \((6, 8)\), and dimension \(0\) for \((3, 27)\), \((5, 125)\), \((4, 32)\), and \((6, 27)\) (as well as on \(K_2^A\) for \((3, 9), (5, 25)\), \(K_4^A\) for \((3, 81)\), and \(K_2^A, K_3^A, K_4^A\) for \((4, 4), (4, 8), (4, 16)\)).

#### Theorem 3 (Universal Single-Step \(\mathbb{F}_2\)-Invariant Functional \(\Phi_k\) — proved for all \(b \equiv 2 \pmod 4, k \ge 3\))

*Fix any \(b \equiv 2 \pmod 4\) (\(r = 1\), \(B\) and \(\binom{b}{2}\) odd) and any \(k \ge 3\). Equip \(K_k^A \cong \mathbb{F}_2^{N_k}\) with canonical basis \(e_g = 2^{w_g(k) - 1}[g]\) over active generators \(g = (Q, a, c)\) (\(d_g < k\)), and write \(t(\alpha, \gamma) := e^*_{P(\alpha, \gamma)} + e^*_{R(\alpha - 1, \gamma)} \in (K_k^A)^*\). Then*
\[
\Phi_k \;=\; \sum_{\substack{a \ge 2,\; c \ge 2 \\ \binom{a}{2} + \binom{c}{2} < k}} t(a, c) \;\in\; (K_k^A)^*
\]
*is a common left \(1\)-eigenvector of all \(b^2\) restricted endomorphisms \(M_{e_0, f_0}|_{K_k^A}\).*

**Proof.** Because \(w_g(k) - w_{g'}(k) = d_{g'} - d_g\) is independent of \(k\), \(M_{e_0, f_0}|_{K_k^A}\) is the \(d < k\) principal submatrix of a fixed infinite \(\mathbb{F}_2\)-matrix \(\mathcal{M}_{e_0, f_0}\) whose entries are nonzero precisely when the closure bound of Theorem 1 is tight (\(v_2(\mathrm{coeff}_{g', g}) = d_g - d_{g'}\)). For every \(a, c \ge 2\): (1) row \(R(a - 1, c)\) vanishes identically on \(K_k^A\) since the sole equal-deficit coefficients \(b^{a-1+c}, B b^{a-1+c}\) are even (\(a - 1 + c \ge 3\)); (2) row \(P(a, c)\) receives nonzero entries solely from \(B(YR) + B^2(XYP)\), where tightness along an axis requires \(u = a\) (always tight) or \(u = a - 1\) with \(c_{a-1}(b, a, 0, e_0)\) odd—which holds for \(b \equiv 2 \pmod 4\) **if and only if \(a = 2\)**. Hence, independently of \((e_0, f_0)\) and \(b \equiv 2 \pmod 4\), row \(P(a, c)\) maps \((2, 2) \mapsto t(2, 2) + t(2, 3) + t(3, 2) + t(3, 3)\); \((2, c)\) (\(c \ge 3\)) \(\mapsto t(2, c + 1) + t(3, c + 1)\); \((a, 2)\) (\(a \ge 3\)) \(\mapsto t(a + 1, 2) + t(a + 1, 3)\); and \((a, c)\) (\(a, c \ge 3\)) \(\mapsto t(a + 1, c + 1)\). Summing these four disjoint image sets over \(\mathbb{Z}_{\ge 2} \times \mathbb{Z}_{\ge 2}\) hits every \((\alpha, \gamma) \in \mathbb{Z}_{\ge 2} \times \mathbb{Z}_{\ge 2}\) exactly once from a preimage of smaller or equal deficit. Truncating to \(d < k\) preserves this exact bijection, proving \(\Phi_k \circ M_{e_0, f_0}|_{K_k^A} = \Phi_k\). \(\blacksquare\)

At \(k = 3, 4\), \(\Phi_3 = \Phi_4 = t(2, 2)\); at \(k = 5\), \((2, 3)\) and \((3, 2)\) enter (explaining the exact 4-term order-5 deformation \(4(X^3 Y^2 P + X^2 Y^3 P + X^2 Y^2 R + X Y^3 R) \pmod 8\)); at \(k = 7\), \((3, 3)\) enters; at \(k = 8\), \((2, 4)\) and \((4, 2)\) enter. Uniqueness (\(\dim = 1\)) is verified computationally for \(b = 2\) through \(k = 13\) and for \(b = 6, 10\) through \(k = 5\).

#### Theorem 4 (Universal Bubble Annihilation — proved for all \(b \equiv 2 \pmod 4, k \ge 3\))

*For every \(b \equiv 2 \pmod 4\) and \(k \ge 3\), \(\Phi_k\) vanishes identically on \(B_k = \mathcal{B}_{b, 2^k} \cap K_k^A\). Consequently, the affine hyperplane \(\{\Phi_k = 1\} \subset K_k^A\) of size \(2^{N_k - 1}\) is a forward-invariant trapping set disjoint from \(\mathcal{B}_{b, 2^k}\).*

**Proof.** Let \(\mathrm{obs}_k \subseteq (K_k^A)^*\) be the minimal \(M_{e_0, f_0}^*\)-invariant subspace containing \(\{e^*_{P(0, 0)}, t(1, 0)\}\); by finite-dimensional duality, \(B_k = \mathrm{obs}_k^\perp\). Evaluating \(\mathcal{M}_{e_0, f_0}\) at \((0, 0)\) and \((0, 1)\) gives \(t(1, 1) = (M_{0, 0}^* + I)(e^*_{P(0, 0)}) \in \mathrm{obs}_k\) and \(u := M_{0, 1}^*(t(1, 1)) + t(1, 0) = e^*_{P(1, 2)} + t(2, 2) \in \mathrm{obs}_k\). With \(L := M_{0, 1}^*\), one has \(L(e^*_{P(1, 2)}) = e^*_{P(1, 2)} + e^*_{P(1, 3)} + t(2, 2) + t(2, 3)\) and \(L(e^*_{P(1, c)}) = e^*_{P(1, c + 1)} + t(2, c + 1)\) (\(c \ge 3\), dropping terms of deficit \(\ge k\)). By Theorem 3, \(W_k = \mathrm{span}\{t(a, c) : a, c \ge 2, d < k\} = \mathbb{F}_2 \Phi_k \oplus W'_k\) with \(W'_k = \mathrm{span}\{t(a, c) \in W_k : (a, c) \neq (2, 2)\}\) \(L\)-invariant and nilpotent, and \(U_k = \mathrm{span}\{e^*_{P(1, c)} : c \ge 3, d < k\} \oplus W'_k\) is also \(L\)-invariant and nilpotent. Writing \(u = \Psi_k + r_k + t(2, 2)\) with \(\Psi_k = \sum_{c \ge 2, \binom{c}{2} < k} e^*_{P(1, c)}\) and \(r_k \in U_k\), the \(e^*_{P(1, c)}\) terms telescope in \((L + I)(\Psi_k) = \sum_{c \ge 2, 1 + \binom{c}{2} < k} t(2, c) \in W_k\) (coefficient \(1\) on \(t(2, 2)\)), while \((L + I)(r_k + t(2, 2)) \in U_k\). Applying \(L^m\) for \(m \ge \max\{a + c - 3 : t(a, c) \in W_k\}\) annihilates \(U_k\) and projects \((L + I)(\Psi_k)\) onto \(\Phi_k\), giving \((M_{0, 1}^*)^m(M_{0, 1}^* + I)(u) = \Phi_k \in \mathrm{obs}_k\). \(\blacksquare\)

#### Corollary (Universal Homological Splitting Dichotomy — proved for all \(b \equiv 2 \pmod 4, k \ge 3\))

*For every \(b \equiv 2 \pmod 4\) and \(k \ge 3\), \(H_k := \ker(\Phi_k) \le K_k^A\) is \(M_{e_0, f_0}\)-invariant, so \(Q_k := A_{b, 2^k} / H_k\) is an exact group-homomorphic quotient fitting into the short exact sequence \(0 \to \mathbb{F}_2 \to Q_k \to A_{b, 2^{k-1}} \to 0\) with trivial child action on \(\mathbb{F}_2\), and abstractly \(Q_k \cong (\bigoplus_{g \neq P(2, 2)} \mathbb{Z}/2^{w_g(k - 1)}\mathbb{Z}) \oplus \mathbb{Z}/2^{k - 2}\mathbb{Z}\). Consequently:*
1. ***Universal \(k = 3\) splitting:*** *At \(k = 3\), \(Q_3 \cong A_{b, 4} \times \mathbb{F}_2\) splits canonically for all \(b \equiv 2 \pmod 4\).*
2. ***Universal \(k \ge 4\) non-splitting:*** *For every \(k \ge 4\), \(Q_k\) is a **non-split** abelian \(2\)-group extension representing the nonzero class in \(\mathrm{Ext}^1_{\mathbb{Z}}(\mathbb{Z}/2^{k-3}\mathbb{Z}, \mathbb{F}_2) \cong \mathbb{F}_2\) along \(P(2, 2)\), doubling its cyclic summand from \(\mathbb{Z}/2^{k-3}\mathbb{Z}\) to \(\mathbb{Z}/2^{k-2}\mathbb{Z}\).*

**Proof.** Among \(g \in \mathrm{supp}(\Phi_k)\), the maximum precision is \(w_{\max} = w_P(2, 2) = k - 2\). Replacing each \([g]\) (\(g \in \mathrm{supp}(\Phi_k) \setminus \{P(2, 2)\}\)) by the unimodular basis element \([\widetilde{g}] = [g] + 2^{w_{\max} - w_g(k)}[P(2, 2)]\) places \(2^{w_g(k) - 1}[\widetilde{g}] = e_g + e_{P(2, 2)} \in H_k\). Quotienting by \(H_k\) halves the order of every generator except \([P(2, 2)]\), which retains order \(2^{k-2}\); for \(k \ge 4\), \(e_{P(2, 2)}\) is divisible by \(2\) in \(Q_k\), preventing any splitting \(Q_k \to \mathbb{F}_2\). \(\blacksquare\)

#### Complete Resolution of \((2, 8)\), Positive-Measure Trapping in \((6, 8)\), and Higher \(2\)-Adic Lifts

1. **Exact \(\mathbb{F}_2\)-cocycle proof of \(\mu(2, 8) = 17/40\) and the empirical mod-\(2\) rule:**
   On \(V_{2, 8}\), Smith/Howell normal form yields \(\mathcal{O}_{2, 8} \cong (\mathbb{Z}/8\mathbb{Z})^6 \oplus (\mathbb{Z}/4\mathbb{Z})^5 \oplus (\mathbb{Z}/2\mathbb{Z})\), whose unique order-\(2\) factor is generated by \(\Phi = 4(X + 1)Y^2 T_0 \pmod 8\). On \(V_{2, 4}\) (\(3{,}444\) reachable states), \(\{0\}\) is the unique reachable absorbing SCC (bubble share \(1\)), forcing almost-sure entry into \(K_3^V = \ker(V_{2, 8} \to V_{2, 4})\) (\(2^{12} = 4{,}096\) states). Exhaustive Tarjan SCC analysis on \(K_3^V\) proves there are **exactly two** closed SCCs—\(\{0\}\) (size \(1\), \(\Phi = 0\)) and a non-bubble trap (size \(151\), \(\Phi = 4\))—with zero intermediate-probability states. On all of \(V_{2, 8}\), the pullbacks satisfy four exact affine \(\mathbb{F}_2\)-cocycle identities:
   \[
   \begin{aligned}
   M_{0, 0}^T(\Phi) - \Phi &\equiv 4(Y T_0 + Y^2 R), &
   M_{0, 1}^T(\Phi) - \Phi &\equiv 4(X Y T_0 + Y R + Y^2 R), \\
   M_{1, 0}^T(\Phi) - \Phi &\equiv 0, &
   M_{1, 1}^T(\Phi) - \Phi &\equiv 4(X + 1)Y T_0 \pmod 8,
   \end{aligned}
   \]
   each factoring through \(V_{2, 4}\). Solving the resulting sparse rational absorption system on \(V_{2, 4} \times \mathbb{F}_2\) (at most \(6{,}888\) reachable states; equivalently on \(Q_3(2) = A_{2, 4} \times \mathbb{F}_2\) with \(7{,}006\) reachable states) yields **\(\mu(2, 8) = 17/40\) identically**, with the signed expectation \(\mathbb{E}[(-1)^{\Phi/4}]\) taking only \(13\) distinct rational values with denominators dividing \(20\).
   - *Arbitrary starting pictures:* Exhaustive backward BFS confirms that all \(524{,}288\) states of \(A_{2, 4}\) reach \(0\) (with \(\mathcal{B}_{2, 4}\) annihilated in one step), so every starting picture in \((2, 8)\) enters \(K_3^A\) almost surely; the bubble share of an arbitrary level-\(n_0\) starting picture is the uniform average of its \(2^{2n_0}\) cell absorption probabilities into \((0, 0)\) in \(Q_3(2)\).
   - *Proof of the brief's empirical mod-\(2\) rule:* Interpreting "order at most \(2\)" as per-axis order \(\max(a, c) \le 2\), the \(64\)-state subgroup \(2 V_{2, 4} \le V_{2, 4}\) (\(42\) reachable states) is verified to be forward-closed under all four \(M_{e, f}\) and to annihilate all four cocycle increments. On \(2 V_{2, 4}\), \(\Phi\) freezes and collapses to \(4(X^2 Y^2 P + X Y^2 R) \pmod 8\) (since \(X Y^2 P\) and \(Y^2 R\) are even), which reduces to \(4 X^2 Y^2 P \pmod 8\) once the jet-level hypothesis \(X Y^2 R \equiv 0 \pmod 2\) (per-axis order \(\max(1, 2) \le 2\)) is imposed.

2. **Verified positive-measure trapping in framed \((6, 8)\):**
   Exhaustive BFS confirms that all \(54{,}016\) reachable states of framed \(A_{6, 4}\) reach \(0\) (proving \(\mu(6, 4) = 1\)), and exhaustive backward BFS over all \(32{,}768\) states of \(K_3^A(6)\) confirms \(\mathrm{basin}(B_3(6)) = \ker \Phi_3\) (with \(|B_3(6)| = 8\)). On the exact split quotient \(Q_3(6) = A_{6, 4} \times \mathbb{F}_2\), verified depth-6 BFS enumerates all \(108{,}032\) reachable states and reaches both \((0, 0)\) and \((0, 1)\) at depth \(3\), proving unconditionally that framed \((6, 8)\) enters the trapping hyperplane \(\{\Phi_3 = 1\}\) with probability at least \(1/36^3 = 1/46{,}656\) and has an exact rational share \(\mu(6, 8) \in (0, 1)\).

3. **Higher \(2\)-adic lifts at \((2, 16)\) and verified finite-level coinvariant collapse:**
   At \(k = 4\), exhaustive SCC analysis on \(K_4^V = \ker(V_{2, 16} \to V_{2, 8})\) (\(2^{17} = 131{,}072\) states) confirms exactly two closed SCCs—\(\{0\}\) (size \(1\)) and a \(151\)-state trap—separated by the unique invariant \(\mathbb{F}_2\)-functional \(8(X^2 Y^2 P + X Y^2 R) \pmod{16}\). On all of \(V_{2, 16}\), the verified order-\(4\) lift whose pullbacks factor modulo \(V_{2, 8}\) carries a **minus sign**:
   \[
   \widetilde{\Phi}_4 \;=\; 4\bigl(X^2 Y^2 P - X Y^2 R\bigr) \pmod{16},
   \]
   which satisfies \(M_{e_0, f_0}^T(\widetilde{\Phi}_4) \equiv (-1)^{e_0 + f_0}\widetilde{\Phi}_4 \pmod{16}\) up to terms determined by \(V_{2, 8}\), realizing the non-split extension \(0 \to \mathbb{F}_2 \to Q_4^V \to V_{2, 8} \to 0\) (and on \(A_{2, 8}\), direct verification confirms one-step annihilation \(M_{e, f}(\mathcal{B}_{2, 8}) = \{0\}\)).
   - *Verified finite-level obstruction to multi-step \(\mathbb{Z}_2\)-lifting:* Direct \(2\)-adic Smith Normal Form computation confirms that the coinvariants of the multi-step kernel \(\ker(A_{2, 2^k} \to A_{2, 4})\) under \(\{M_{e, f}\}\) collapse to \(\mathbb{Z}/2\mathbb{Z}\) (not \(\mathbb{Z}/2^{k-2}\mathbb{Z}\)) for every \(k \in \{3, 4, 5, 6\}\). (Note: while the diagonal self-coupling \(P'(2, 2)[P(2, 2)] \equiv 1 + 2(e_0 + f_0) \pmod 4\) oscillates in sign for all \(b \equiv 2 \pmod 4\), this diagonal oscillation alone does not analytically rule out a \(\mathbb{Z}_2\)-lift at \(k \ge 5\) because off-diagonal terms such as \(P(2, 3), P(3, 2)\) could cancel it; we therefore report the \(\mathbb{Z}/2\mathbb{Z}\) collapse strictly as a verified finite-level computational obstruction for \(k \le 6\).)
   - *Auxiliary numerical convergence check for \((2, 16)\):* Evaluating the iterative hitting probability on the \(37\)-bit quotient \((A_{2, 8} \bmod 4,\; A_{2, 16} \setminus A_{2, 8} \bmod 2)\)—which has \(1{,}204\) even states and \(116{,}562\) non-even states—yields an auxiliary numerical lower-bound / convergence check of \(\approx 0.213878724910\), matching the empirical value in `co-scientist-brief.md` to 7 digits (without claiming exact state-space equivalence to \(Q_4\)).

#### Unified Table of Verified Finite-Level Invariants

All quantities below are directly computed via dual-HNF/Howell normal form, BFS, Tarjan SCC, sparse eigenvalue, or explicit annihilating matrix-word verification (with \((2, 16)\) numerical share cited from `co-scientist-brief.md`):

| \((b, p^k)\) | \(r\) | \(N_k\) | \(\log_p \lvert A \rvert\) | \(\log_p \lvert V \rvert\) | Reachable in \(A\) | Reachable in \(V\) | Closed SCCs in \(V\) | Bubble share | Transient \(\rho\) / \(\dim_H\) |
| :--- | :---: | :---: | :---: | :---: | :---: | :---: | :---: | :---: | :---: |
| \((2, 2)\) | 1 | 6 | 6 | 6 | 35 | 35 | \((1, \text{bubble})\) | \(1\) (exact) | \(3.84937692\dots\) / \(1.94462494\dots\) |
| \((2, 4)\) | 1 | 13 | 19 | 17 | 3,503 | 3,444 | \((1, \text{bubble})\) | \(1\) (exact) | \(3.84937692\dots\) / \(1.94462494\dots\) |
| \((2, 8)\) | 1 | 15 | 34 | 29 | 743,748 | 739,032 | \((1, \text{bubble})\), \((151, \text{trap})\) | \(17/40\) (exact) | Positive measure \(23/40\) |
| \((2, 16)\) | 1 | 22 | 56 | 46 | — | — | \(K_4^V\): \((1)\), \((151)\) | \(\approx 0.2138787\) (brief) | Positive measure |
| \((2, 32)\) | 1 | 26 | 82 | 65 | — | — | Trapping \(> 0\) | open | Positive measure |
| \((3, 3)\) | 1 | 6 | 6 | 4 | 113 | 65 | \((1, \text{bubble})\) | \(1\) (exact) | \(8.34003745\dots\) / \(1.93067903\dots\) |
| \((3, 9)\) | 1 | 13 | 19 | 14 | 46,943 | 25,909 | \((1, \text{bubble})\) | \(1\) (exact) | \(8.34003745\dots\) / \(1.93067903\dots\) |
| \((3, 27)\) | 1 | 15 | 34 | — | — | — | \((1, \text{bubble})\) in \(K_3^V\) | \(1\) (word \(w_3^3 = 0\)) | — |
| \((5, 5)\) | 1 | 6 | 6 | 4 | — | 625 | \((1, \text{bubble})\) | \(1\) (exact) | \(24.36950163\dots\) / \(1.98412899\dots\) |
| \((4, 32)\) | 2 | 15 | 53 | — | — | — | — | \(1\) (word \(w_4^5 = 0\)) | — |
| \((6, 4)\) | 1 | 13 | 19 | 17 | 54,016 | — | \((1, \text{bubble})\) in \(A\) | \(1\) (exact) | — |
| \((6, 8)\) | 1 | 15 | 34 | 29 | — | — | \(Q_3(6)\): \(108{,}032\) states | \(\in (0, 1)\) (proved) | Positive measure |

*(Explicit verified annihilating words: \(w_3 = (0,0),(1,2),(0,2),(1,0),(0,0)\) vanishes on \(A_{3, 27} \bmod 3\) and \(w_3^3 = 0\) on \(A_{3, 27}\); \(w_4 = (0,1),(3,1),(0,0)\) satisfies \(w_4^5 = 0\) on \(A_{4, 32}\).)*

---

### 4. Factored Multivariate \(b\)-Mahler Equations, Cartier Duality, Profinite Limits, and \(d \ge 3\) Cubical Bifurcation

#### Factored \(b\)-Mahler Equations and Cartier Section Duality

Extending the framed level-\(n\) grid to \(\mathbb{N}^2\) (starting from \((\widehat{P}_0, \widehat{R}_0)^T = (1, 1)^T\), agreeing with the \(b^n \times b^n\) grid modulo \((x^{b^n}, y^{b^n})\) by causality), encode \((P_n, R_n)\) as formal power series in \(\mathbb{Z}[[x, y]]^2\). Writing \(S_k(z) = (1 - z^k)/(1 - z)\) for the finite geometric sum, because \(X\) and \(Y\) act as multiplication by \(x/(1 - x)\) and \(y/(1 - y)\), summing the baseline recurrence over \(0 \le e, f < b\) uses \(\sum_{e=0}^{b-1} x^e(B \frac{x^b}{1 - x^b} + e) = \frac{x}{1 - x} S_{b-1}(x)\) to yield an exact factored \(2 \times 2\) matrix \(b\)-Mahler equation over \(\mathbb{Z}[[x, y]]^2\):
\[
\begin{pmatrix} \widehat{P}_{n+1}(x, y) \\ \widehat{R}_{n+1}(x, y) \end{pmatrix}
= \underbrace{\begin{pmatrix} S_b(y) & \frac{y}{1 - y} S_{b-1}(y) \\ 0 & S_b(y) \end{pmatrix}}_{M_{b, y}(y)}
  \underbrace{\begin{pmatrix} S_b(x) & 0 \\ \frac{x}{1 - x} S_{b-1}(x) & S_b(x) \end{pmatrix}}_{M_{b, x}(x)}
  \begin{pmatrix} \widehat{P}_n(x^b, y^b) \\ \widehat{R}_n(x^b, y^b) \end{pmatrix},
\]
with \(\det M_b(x, y) = S_b(x)^2 S_b(y)^2\).

Under this encoding, the **2D Cartier (decimation) operators** \(\Lambda_{e, f}\) acting on \(F(x, y) = \sum_{p, q \ge 0} a_{p, q} x^p y^q\) by \((\Lambda_{e, f} F)(x, y) = \sum_{p, q \ge 0} a_{bp+e, bq+f} x^p y^q\) are formally dual to the subdivision operator \(F(x, y) \mapsto M_b(x, y) F(x^b, y^b)\), and applying \(\Lambda_{e, f}\) directly recovers the jet-space transitions \(M_{e, f}\). Because the framed root satisfies \(M_{0, 0}(s_0) = s_0\), the level-\(n\) series converge \((x, y)\)-adically to a fixed-point pair \((\widehat{P}_\infty, \widehat{R}_\infty)^T \in \mathbb{Z}[[x, y]]^2\) satisfying
\[
\begin{pmatrix} \widehat{P}_\infty(x, y) \\ \widehat{R}_\infty(x, y) \end{pmatrix}
= M_b(x, y) \begin{pmatrix} \widehat{P}_\infty(x^b, y^b) \\ \widehat{R}_\infty(x^b, y^b) \end{pmatrix}.
\]
When \(b = p^r\) is a prime power, reduction modulo \(p\) converts \(F(x^b, y^b)\) into \(F(x, y)^{p^r}\), so the Mahler relation becomes an explicit algebraic system over \(\mathbb{F}_p(x, y)\)—recovering Christol–Salon algebraicity of the 2D \([p^r, p^r]\)-automatic array \((\widehat{P}_\infty, \widehat{R}_\infty) \pmod p\) (Christol, Kamae, Mendès France, and Rauzy 1980 [cite: 171, 173, 679]; Salon 1987; Allouche and Shallit 2003 [cite: 499, 648, 655]; established prior art). By contrast, when \(p \nmid b(b - 1)\), \(S_b(z)\) and \(S_{b-1}(z)\) have simple zeros on the unit circle without \(p\)-adic nilpotency in \((1 - z)\), reflecting the infinite-rank observability module of Section 1.

#### Profinite \(\mathbb{Z}_p\)-Limits

Passing to the inverse limit \(k \to \infty\) separates the two contracting regimes sharply:
- **When \(p \mid b\):** The surjective projections \(A_{b, p^k} \to A_{b, p^{k-1}}\) and \(V_{b, p^k} \to V_{b, p^{k-1}}\) define profinite \(\mathbb{Z}_p\)-modules \(A_{b, \mathbb{Z}_p} = \varprojlim_k A_{b, p^k}\) and \(V_{b, \mathbb{Z}_p} = \varprojlim_k V_{b, p^k}\) with continuous \(b^2\)-branching linear endomorphisms \(M_{e, f}\). The bubble shares form a non-increasing sequence \(\mu(b, p) \ge \mu(b, p^2) \ge \dots\) converging to the \(\mathbb{Z}_p\)-bubble measure \(\mu(b, \mathbb{Z}_p) = \lim_{k \to \infty} \mu(b, p^k) \in [0, 1]\). For \(b = 2\), \(\mu(2, \mathbb{Z}_2) \le \mu(2, 16) \approx 0.2138787 < 17/40\); whether \(\mu(2, \mathbb{Z}_2) = 0\) or remains strictly positive is open.
- **When \(p \mid (b - 1)\):** Because \(w'_Q(a, c) = \max(0, k - r'(a + c)) \to \infty\) for every fixed \((a, c)\), the inverse limit \(A'_{b, \mathbb{Z}_p} = \varprojlim_k A'_{b, p^k}\) recovers the full jet space over \(\mathbb{Z}_p\), and the sharp bubble-exclusion strip \(0 \le q < \lceil k / r' \rceil\) of Theorem 2 expands across all finite rows \(q \ge 0\), restoring arbitrary-boundary bubble exclusion over \(\mathbb{Z}_p\).

#### Higher-Dimensional (\(d \ge 3\)) Cubical Generalization and Threshold Bifurcation

The factored Mahler structure suggests a canonical cyclic \(d\)-dimensional generalization on a \(b^n \times \dots \times b^n\) cubical grid with cumulative face-sum fields \((S_1, \dots, S_d) \in (\mathbb{Z}/m\mathbb{Z})^d\) and strict coordinate prefix sums \(X_1, \dots, X_d\). Subdividing sequentially along axes \(i = 1, \dots, d\) (indices modulo \(d\)) via
\[
S_i' = S_i + B\bigl(X_i S_{i-1}^{(\mathrm{curr})}\bigr) + e_i S_{i-1}^{(\mathrm{curr})}, \qquad 0 \le e_i < b,
\]
where \(S_j^{(\mathrm{curr})}\) denotes the already-updated \(S_j'\) for \(j < i\) and \(S_j\) for \(j \ge i\), reduces identically to the baseline 2D construction at \(d = 2\) (with \(S_1 = R, S_2 = P\)) and yields a \(d\)-factor matrix \(b\)-Mahler equation \(M_b^{(d)}(x_1, \dots, x_d) = M_{b, d}(x_d) \cdots M_{b, 1}(x_1)\) with \(\det M_b^{(d)} = \prod_{i=1}^d S_b(x_i)^d\).

Two structural predictions follow analytically from this \(d\)-dimensional operator (untested computationally for \(d \ge 3\)):
1. **Persistence of coprime invertibility:** When \(p \mid (b - 1)\), the modulo-\(p\) update on \((S_1, \dots, S_d) \in \mathbb{F}_p^d\) is a product of \(d\) elementary shears in \(\mathrm{SL}_d(\mathbb{F}_p)\), preserving invertibility and framed-page bubble exclusion in every dimension \(d \ge 2\).
2. **Dimensional shift of the \(2\)-adic trapping threshold:** When \(p \mid b\) with \(r = v_p(b)\), the \(d\)-dimensional analog of Theorem 1 assigns \(S_d(a_1, \dots, a_d) = X_1^{a_1} \cdots X_d^{a_d} S_d\) the quadratic deficit \(\sum_{i=1}^d \binom{a_i}{2}\), so the active generator count scales as \((k/r)^{d/2}\) and the bit-length as \(k^{d/2 + 1}/r^{d/2}\). In particular, the parity-freezing diagonal self-coupling on \(X_1^2 \cdots X_d^2 S_d\) (with coefficient \(B^d \binom{b}{2}^d \equiv 1 \pmod 2\) for \(b \equiv 2 \pmod 4\)) has deficit \(d\) and therefore first activates at \(k = d + 1\) (\(m = 2^{d+1}\)) rather than \(k = 3\).

#### Open Conjectures and Falsifiable Tests

Separating the proved theorems and verified finite-level calculations above from untested predictions yields three concrete, falsifiable conjectures:
1. **Complete Trapping Dichotomy (\(p \mid b\)):** On framed 2D pages with \(p \mid b\), \(\mu(b, p^k) = 1\) whenever \(k \le 2r\), \(p\) is odd, or \(4 \mid b\), whereas \(\mu(b, 2^k) \in (0, 1)\) for every \(b \equiv 2 \pmod 4\) and \(k \ge 3\). *(Falsifiable by finding a non-bubble closed SCC in \((3, 81)\), \((4, 64)\), or \((5, 125)\), or by proving \(\mu(10, 8) = 1\).)*
2. **Prime-Power Spectral Invariance:** Whenever \(\mu(b, p^k) = 1\), the transient spectral radius \(\rho(A_{\mathrm{trans}}(b, p^k))\) equals \(\rho(A_{\mathrm{trans}}(b, p))\), leaving the non-bubble Hausdorff dimension \(\dim_H\) invariant across prime-power lifts. *(Verified for \((2, 4)\) and \((3, 9)\); directly testable on \((3, 27)\) and \((5, 25)\).)*.
3. **3D Cubical Threshold Shift:** In the cyclic \(d = 3\) cubical gasket at \(b = 2\), bubbles cover full measure at \(m = 8\) (\(\mu^{(3)}(2, 8) = 1\)), with positive-measure trapping first appearing at \(m = 16\) (\(\mu^{(3)}(2, 16) \in (0, 1)\)). *(Directly testable by finite-state SCC enumeration on the \(d = 3\) jet quotient \(A_{2, 8}^{(3)}\) and \(A_{2, 16}^{(3)}\).)*

## Evidence and Assessment

## 1. Key Strengths

The proposal introduces a cohesive, mathematically novel algebraic and dynamical framework—the **$p$-adic jet trichotomy** governed by $(v_p(b), v_p(b - 1))$—that illuminates the $(b, m)$ ray-crossing operator across all baseline regimes, resolves the $(2, 8)$ bubble-share anomaly, and establishes rigorous cross-disciplinary links to 2D automatic sequences, self-injective ring duality, fractal geometry, and factored multivariate $b$-Mahler equations.

* **Sound baseline encoding and exact 2D jet linearization (Sections 1–2):** Independent first-principles geometric simulation confirms that the baseline recurrences $R' = T_e = R + B(XP) + eP$ and $P' = P + B(Y T_e) + f T_e$ hold across all cells, including the top ($q = 0$) and left ($p = 0$) boundaries under empty-sum conventions. The closed-form 1D lift coefficients $c_i(b, j, s, f_0)$ and the resulting axis-factorized 2D jet-space maps $M_{e, f}$ were independently verified against direct iterated prefix sums and 2D integer grids with zero discrepancies. The Chinese Remainder Theorem (CRT) analysis accurately distinguishes cell-wise bubble splitting from global bubble existence and correctly captures the diagonal coupling of prime-power events on the shared child-word probability space.
* **Rigorous finite jet-quotient theorems across both contracting regimes (Theorems 1 and 2):** Both Theorem 1 ($p \mid b$, quadratic deficit $d_P(a, c) = \binom{a}{2} + \binom{c}{2}$, ambient scaling $N_k \sim \pi k/r$, $\log_p |A_{b, p^k}| \sim \frac{\pi}{2} k^2/r$) and Theorem 2 ($p \mid (b - 1)$, linear deficit $a + c$, exact size formulas, sharp bubble-exclusion strip $0 \le q_0 < \lceil k/r' \rceil$, and explicit sharpness construction at $q_0 = \lceil k/r' \rceil$) are proved with complete algebraic precision and were independently confirmed by backward fixed-point propagation and direct 2D grid simulations (for $(3, 2)$, $(3, 4)$, $(4, 9)$, $(5, 4)$, and $(5, 8)$). Theorem 2 in particular exposes the exact boundary mechanism separating framed-page bubble exclusion from arbitrary-boundary breakdown when $p \mid (b - 1)$.
* **Canonical observability minimization, 2D automaticity, and GD-IFS Hausdorff dimension (Section 2):** Invoking the self-injectivity (Frobenius property) of $\mathbb{Z}/m\mathbb{Z}$ yields the unconditional Pontryagin-dual isomorphism $V_{b, m} \cong \mathcal{J}_m / \mathcal{O}_{b, m}^\perp$, properly contrasted against the failure of general reachability–observability duality over arbitrary commutative rings (accurately citing Rouchaleau, Wyman, and Kalman 1972; Brewer, Bunce, and Van Vleck 1986). The Dual-HNF pullback closure algorithm, prolongability $M_{0,0}(s_0) = s_0$ (yielding 2D $[b, b]$-automaticity per Salon 1986, 1987; Allouche and Shallit 2003), exact rationality of $\mu(b, m)$ for $\mathrm{rad}(m) \mid b$, the no-sinks identity $\mathcal{O}_{b, m} = \sum_{e,f} M_{e,f}^T(\mathcal{O}_{b, m})$, and the application of Mauldin–Williams (1988) and Block Gorman–Schulz (2022, Theorem A) are all mathematically sound and grounded in verified primary literature. Independent first-principles computation reproduced all reported spectral radii and Hausdorff dimensions for $(2, 2)$, $(2, 4)$, $(3, 3)$, $(3, 9)$, and $(5, 5)$, confirmed the exact algebraic match between $\rho(2, 2)$ and the degree-7 denominator factor of OEIS A328078/A328080, and corroborated prime-power spectral invariance on $(2, 4)$, $(3, 9)$, and additionally on $K_j^V(4, 2^j) \setminus \{0\}$ for $j = 3, 4, 5$.
* **Universal $b \equiv 2 \pmod 4$ obstruction tower and homological splitting dichotomy (Theorems 3, 4, and Corollary):** The arithmetic selection rule $v_p(\binom{b}{2} b^{j-1}) = jr - \mathbf{1}_{p=2}$ cleanly isolates $p = 2, b \equiv 2 \pmod 4$ as the sole prime-power regime supporting a diagonal self-coupling on $P(2, 2)$. The proofs of Theorem 3 (existence of the universal common left $1$-eigenvector $\Phi_k \in (K_k^A)^*$ for all $b \equiv 2 \pmod 4, k \ge 3$), Theorem 4 (universal bubble annihilation $\Phi_k|_{B_k} = 0$ and forward-invariant trapping hyperplane $\{\Phi_k = 1\}$), and the Corollary ($k = 3$ canonical abelian-group splitting $Q_3 \cong A_{b, 4} \times \mathbb{F}_2$ vs. $k \ge 4$ non-split $\mathrm{Ext}^1$ extension) are self-contained and were independently verified across tested bases and levels ($b = 2$ through $k = 13$; $b = 6, 10$ through $k = 5$).
* **Complete resolution of $(2, 8)$ and verified finite-level table invariants (Section 3):** Independent first-principles computation verified the full proof of $\mu(2, 8) = 17/40$: the invariant factors of $\mathcal{O}_{2, 8}$, the $3{,}444$ reachable states of $V_{2, 4}$ with $\mu(2, 4) = 1$, the exhaustive $4{,}096$-state Tarjan SCC decomposition of $K_3^V$ (exact partition into $\{0\}$ and a $151$-state trap with zero intermediate states), all four affine $\mathbb{F}_2$-cocycle identities factoring through $V_{2, 4}$, the exact rational solution $17/40$ ($13$ distinct values of $\mathbb{E}[(-1)^{\Phi/4}]$), the exhaustive $524{,}288$-state backward BFS on $A_{2, 4}$, one-step annihilation of $\mathcal{B}_{2, 4}$ and $\mathcal{B}_{2, 8}$, and the derivation of the brief's empirical mod-$2$ $X^2 Y^2 P$ rule on $2V_{2, 4}$. Independent checks also confirmed all $12$ table entries for $(r, N_k, \log_p |A|)$, all $10$ reported values of $\log_p |V|$, the annihilating words $w_3$ on $A_{3, 27}$ ($w_3^3 = 0$) and $w_4$ on $A_{4, 32}$ ($w_4^5 = 0$), and the coinvariant collapse to $\mathbb{Z}/2\mathbb{Z}$ for $k \in \{3, 4, 5, 6\}$. *(Note: the following specific finite-level computational claims in Section 3 were not independently re-executed in this review and remain unverified: the $(6, 4)$/$Q_3(6)$ BFS counts of $54{,}016$ and $108{,}032$ states and depth-3 reachability in $(6, 8)$, the reachable state counts for $(2, 8)$ and $(5, 5)$, the $131{,}072$-state $K_4^V$ SCC decomposition for $(2, 16)$, and the auxiliary numerical iteration yielding $\approx 0.213878724910$.)*
* **Factored $b$-Mahler equation and $d = 3$ mode-activation check (Section 4):** Independent symbolic and numerical verification confirmed the exact factored $2 \times 2$ matrix $b$-Mahler equation $M_b(x, y) = M_{b,y}(y) M_{b,x}(x)$, its $d = 3$ sequential cubical generalization $M_b^{(3)} = M_{b,3}(x_3) M_{b,2}(x_2) M_{b,1}(x_1)$, and the predicted $k = d + 1 = 4$ jump in the dimension of common left $1$-eigenvectors on $K_k^A$ for $d = 3, b = 2$ (from $0$ at $k = 1, 2, 3$ to $1$ at $k = 4$).

---

## 2. Prioritized Issues

### [CRITICAL]
No critical flaws found. The core 2D algebraic framework, primary theorems (Theorems 1–4 and Corollary), observability duality, GD-IFS dimension formula, and exact resolution of $(2, 8)$ are mathematically sound and supported by independent verification.

### [MAJOR]

1. **Mathematical error in identifying $\lim_{k \to \infty} \mu(b, p^k)$ with the $\mathbb{Z}_p$-bubble measure (Section 4):**
   In the profinite $\mathbb{Z}_p$-limits subsection for $p \mid b$, the proposal identifies the non-increasing limit $\lim_{k \to \infty} \mu(b, p^k)$ as *"the $\mathbb{Z}_p$-bubble measure $\mu(b, \mathbb{Z}_p)$"* and states that *"whether $\mu(2, \mathbb{Z}_2) = 0$ or remains strictly positive is open."* This conflates two distinct events by invalidly commuting $\bigcap_{k \ge 1}$ and $\bigcup_{n \ge 0}$. On any framed page over $\mathbb{Z}$ (and hence over $\mathbb{Z}_p$, since $\mathbb{Z} \hookrightarrow \mathbb{Z}_p$ is injective), the initial values $P_0 = R_0 = 1$ are strictly positive and all recurrence coefficients are non-negative integers, so by trivial induction $P(p, q) \ge 1$ and $R(p, q) \ge 1$ in $\mathbb{Z} \subset \mathbb{Z}_p$ on every cell at every finite level $n$. Consequently, no finite-level cell is ever a $\mathbb{Z}_p$-bubble, and the true measure of $\mathbb{Z}_p$-bubble cells $\mathbb{P}(\bigcup_{n \ge 0} \bigcap_{k \ge 1} E_{n, k})$ is identically $0$ for all $b \ge 2$ and all primes $p$. What $\lim_{k \to \infty} \mu(b, p^k) = \mathbb{P}(\bigcap_{k \ge 1} \bigcup_{n \ge 0} E_{n, k})$ actually measures is the set of infinite branches along which cell colours converge $p$-adically to $0$ (hitting a $p^k$-bubble at a $k$-dependent level $n_k \to \infty$).

2. **Intractable computational feasibility of the proposed finite-state tests for Conjectures 1, 2, and 3 (Section 4):**
   While the core 2D framework and $(2, 8)$/$(6, 8)$/$(10, 8)$ verifications are readily computable, the specific finite-level tests claimed as "directly testable" or "falsifiable" for the three open conjectures hit severe exponential state-space barriers that contradict the proposal's testability claims:
   * *Conjecture 3 (3D Cubical Threshold Shift):* Claimed to be *"directly testable by finite-state SCC enumeration on the $d = 3$ jet quotient $A_{2, 8}^{(3)}$ and $A_{2, 16}^{(3)}$."* First-principles construction of the minimal closed 3D quotients yields $|A_{2, 8}^{(3)}| = 2^{107} \approx 1.62 \times 10^{32}$ ($|K_3^A| = 2^{54} \approx 1.80 \times 10^{16}$) and $|A_{2, 16}^{(3)}| = 2^{189} \approx 7.85 \times 10^{56}$ ($|K_4^A| = 2^{82} \approx 4.84 \times 10^{24}$). Even on the smaller $53$-bit quotient $A_{2, 4}^{(3)}$, direct BFS from the framed root already exceeds $50{,}000$ states at depth $6$ (growing by $\sim 5.6\times$ per level). Exhaustive SCC enumeration on $A_{2, 8}^{(3)}$ or $A_{2, 16}^{(3)}$ is computationally intractable by dozens of orders of magnitude—especially given that the proposal itself leaves the $56$-bit 2D quotient $A_{2, 16}$ unenumerated—and no quotient reduction for $d = 3$ is supplied.
   * *Conjecture 2 (Prime-Power Spectral Invariance):* Claimed to be *"directly testable on $(3, 27)$ and $(5, 25)$."* First-principles sizing gives $|A_{3, 27}| = 3^{34} \approx 1.67 \times 10^{16}$ and $|A_{5, 25}| = 5^{19} \approx 1.91 \times 10^{13}$, with direct BFS growing near $b^2$ per level (passing $250{,}000$ states before depth $6$ for $(3, 27)$ and before depth $4$ for $(5, 25)$), placing the explicit transient multigraph $S_{\mathrm{trans}}$ in the $10^6$–$10^8$ vertex ($10^8$–$10^9$ edge) HPC regime with no provided algebraic reduction.
   * *Conjecture 1 (Complete Trapping Dichotomy):* While $(10, 8)$ (independently verified here to reach $(0, 1) \in \{\Phi_3 = 1\}$ at depth $3$) and the single-step kernel $K_6^A$ of $(4, 64)$ ($2^{15}$ states) are tractable, the odd-prime falsification targets $(3, 81)$ ($|A_{3, 81}| = 3^{56}$, $|K_4^A| = 3^{22} \approx 3.14 \times 10^{10}$) and $(5, 125)$ ($|A_{5, 125}| = 5^{34}$, $|K_3^A| = 5^{15} \approx 3.05 \times 10^{10}$ with $b^2 = 25$ edges per state) are infeasible for exhaustive SCC search without further reduction.

3. **Incomplete mathematical specification of the $d \ge 3$ cubical generalization (Section 4):**
   Section 4 states the sequential cyclic update for $(S_1, \dots, S_d)$ and conjectures $\mu^{(3)}(2, 8) = 1$ and $\mu^{(3)}(2, 16) \in (0, 1)$, but omits three load-bearing definitions required to make the $d \ge 3$ framework and Conjecture 3 well-defined: (i) it never defines the local drawn-hyperplane output map $\Omega^{(d)}$ or what constitutes a bubble in $d \ge 3$ (whereas in 2D, local blankness is $P \equiv T_0 \equiv 0 \pmod m$, not $P \equiv R \equiv 0$); (ii) it specifies the quadratic deficit only for $S_d(a_1, \dots, a_d)$ while omitting the shifted deficits $d_{S_1}, \dots, d_{S_{d-1}}$ required to define the closed quotients $A_{2, 8}^{(3)}$ and $A_{2, 16}^{(3)}$ invoked in Conjecture 3; and (iii) it omits the explicit matrix entries of the $d \times d$ Mahler factors $M_{b, i}(x_i)$.

### [MINOR]

1. **Undefined quotient $Q_4^V$, omitted proof of $V_{2, 8}$-factorization, and action mismatch for $\widetilde{\Phi}_4$ (Section 3.3):**
   Section 3.3 (#3) asserts that the order-$4$ functional $\widetilde{\Phi}_4 = 4(X^2 Y^2 P - X Y^2 R) \pmod{16}$, which satisfies $M_{e_0, f_0}^T(\widetilde{\Phi}_4) \equiv (-1)^{e_0 + f_0} \widetilde{\Phi}_4 \pmod{16}$ up to $V_{2, 8}$-terms, *"realiz[es] the non-split extension $0 \to \mathbb{F}_2 \to Q_4^V \to V_{2, 8} \to 0$."* Although independent HNF testing confirmed that $\widetilde{\Phi}_4 \in \mathcal{O}_{2, 16}$ and that its four remainders do lie in $2\mathcal{O}_{2, 8}$ (factoring through $V_{2, 8}$), the text never formally defines $Q_4^V$ (unlike $Q_k = A_{b, 2^k}/H_k$ in the Corollary), omits any proof of the $V_{2, 8}$-factorization, and conflates the Corollary's extension (which has *trivial* child action on its $\mathbb{F}_2$ kernel) with a $\mathbb{Z}/4\mathbb{Z}$-valued functional carrying a *sign-flipping* action $(-1)^{e_0 + f_0} \pmod 4$.

2. **Inconsistent bit count ($37$ vs. $35$ bits) and unjustified "lower-bound" label for the $(2, 16)$ auxiliary quotient (Section 3.3):**
   The auxiliary numerical check for $(2, 16)$ cites *"the $37$-bit quotient $(A_{2, 8} \bmod 4,\; A_{2, 16} \setminus A_{2, 8} \bmod 2)$."* From the verified precision profile of $A_{2, 8}$ ($6$ generators with $w = 3$, $7$ with $w = 2$, and $2$ with $w = 1$), $A_{2, 8} \bmod 4$ has $12 + 14 + 2 = 28$ bits, and $A_{2, 16} \setminus A_{2, 8} \bmod 2$ adds $22 - 15 = 7$ bits, totaling **$35$ bits**, not $37$ bits ($37$ bits is instead the size of $A_{2, 16} \bmod 4$, where $P(2, 2)$ and $R(1, 2)$ have $w = 2$). Furthermore, describing the hitting probability on this truncation as a *"lower-bound"* while disclaiming equivalence to $Q_4$ is unjustified in the text, since hitting $0$ in a quotient ordinarily yields an *upper* bound on bubble probability unless a one-sided monotonicity or kernel-absorption argument is established.

3. **Logical gaps in the heuristic motivation for Conjecture 1 (Sections 1, 3, and 4):**
   First, both the Section 1 flowchart and Section 3.1 link the absence of a common left $1$-eigenvector on $K_k^A$ (when $p$ is odd or $4 \mid b$) directly to the conjecture that $\mu(b, p^k) = 1$, without noting that ruling out a rank-$1$ fixed functional on $K_k^A$ does not rule out higher-dimensional invariant subspaces, periodic cycles, or nonlinear closed non-bubble SCCs in $A_{b, p^k}$ (indeed, the verified cases $(3, 27)$ and $(4, 32)$ rely on explicit annihilating matrix words rather than eigenspace vanishing). Second, for $b \equiv 2 \pmod 4$ and $k \ge 3$, Conjecture 1 asserts $\mu(b, 2^k) \in (0, 1)$, yet the proposal provides no structural mechanism motivating the strict lower bound $\mu(b, 2^k) > 0$ for arbitrarily large $k \ge 5$ (which is logically independent of trapping and sits in tension with the proposal's own remark that $\lim_{k \to \infty} \mu(2, 2^k) = 0$ is open).

4. **Imprecise Cartier duality statement and mixed complex/characteristic-$p$ terminology (Section 4):**
   Section 4 states that the 2D Cartier operators $\Lambda_{e, f}$ are *"formally dual to the subdivision operator $F(x, y) \mapsto M_b(x, y) F(x^b, y^b)$"* without specifying a duality pairing or explicit identity; strictly, $\Lambda_{e, f}$ is left-inverse/adjoint to the pure shift-dilation $F(x, y) \mapsto x^e y^f F(x^b, y^b)$, and composing it with the subdivision operator gives $\Lambda_{e, f}(M_b(x, y) F(x^b, y^b)) = (\Lambda_{e, f} M_b)(x, y) F(x, y)$. In the same subsection, stating that for $p \nmid b(b - 1)$, *"$S_b(z)$ and $S_{b-1}(z)$ have simple zeros on the unit circle without $p$-adic nilpotency in $(1 - z)$, reflecting the infinite-rank observability module of Section 1"* mixes complex-analytic and characteristic-$p$ terminology ($S_b$ and $S_{b-1}$ always have simple zeros on the complex unit circle; the $p$-dependent property is simple roots distinct from $1$ over $\overline{\mathbb{F}}_p$) and asserts the link to infinite observability rank only as an informal heuristic.

5. **Modulus and context mismatch in the $k = 5$ deformation remark (Section 3):**
   Immediately following Theorem 3, the text states that *"at $k = 5$, $(2, 3)$ and $(3, 2)$ enter (explaining the exact 4-term order-5 deformation $4(X^3 Y^2 P + X^2 Y^3 P + X^2 Y^2 R + X Y^3 R) \pmod 8$)."* At $k = 5$, the ambient modulus of $A_{b, 32}$ is $32$ and these four deficit-$4$ generators have precision $w_g(5) = 1$, so their contribution to $\Phi_5$ on $A_{b, 32}$ is $16(\dots) \pmod{32}$, not $4(\dots) \pmod 8$. Reading $4(\dots) \pmod 8$ as living in the order-$8$ cyclic summand of $Q_5$ is unsupported at this point in the text because $Q_k$ is not introduced until the later Corollary and is not referenced here.

6. **Localized expository, notational, and terminological imprecisions (Sections 1–3):**
   * *Omitted dimension condition in overview (Section 1):* The Section 1 bullet for $p \mid b$ asserts that when $\{0\}$ is the unique absorbing component, the non-bubble fractal has exact Hausdorff dimension $\log_b \rho(A_{\mathrm{trans}})$, omitting the hypothesis $\log_b \rho(A_{\mathrm{trans}}) > 1$ (which Section 2 later requires so that 1D base-$b$ grid lines do not dominate).
   * *Theorem 2 minor inaccuracies (Section 2):* (i) The parenthetical remark that $s = 1$ coefficients can carry non-unit factors $\binom{b}{2}$ *"when $p = 2, b \equiv 1 \pmod 4$"* omits that $\binom{b}{2}$ is also a non-unit mod $p$ for every odd prime $p \mid (b - 1)$; (ii) the exclusion-strip induction is stated as single-step induction on $j$ whereas annihilating the lower-order terms requires strong induction on $0 \le i \le j$; and (iii) calling $\begin{pmatrix} 1 + ef & f \\ e & 1 \end{pmatrix}$ a "shear" is imprecise (its trace is $2 + ef$; it is a product of two elementary shears).
   * *Undefined symbols and scoping ambiguities (Sections 2–3):* (i) Theorems 1 and 2 refer to *"the free jet group $\mathcal{J}$"* whereas only $\mathcal{J}_m$ is defined in Section 1; (ii) the Dual-HNF algorithm in Section 2 invokes $C_t$ and $r_i$ without defining them; (iii) the OEIS A328078 root sentence in Section 2 is syntactically ambiguous as to whether the parenthetical *"equivalently, the dominant root of the reciprocal polynomial"* equals $\sqrt{\rho(2, 2)} \approx 1.96198$ or $\rho(2, 2) \approx 3.84938$ (it equals $\sqrt{\rho(2, 2)}$); (iv) Section 3.1 writes *"common $1$-eigenvectors on $K_{2r+1}^A$"* without specifying *left* $1$-eigenvectors (the common *right* $1$-eigenspace has dimension $0$ for $(2, 8)$ and $(6, 8)$); and (v) the Corollary's statement that $Q_k$ ($k \ge 4$) represents the nonzero $\mathrm{Ext}^1$ class *"along $P(2, 2)$"* holds only after the unimodular change of basis (in the canonical jet basis it is nonzero on every $g \in \mathrm{supp}(\Phi_k)$ with $d_g < k - 1$).

## How this idea was made

**Derived from:**

- Apply p-adic jet trichotomy and coordinate-aligned quotients to study Conant gaskets (`authentic-citron-bobcat`): `cosci/run-1/high-potential/apply-p-adic-jet-trichotomy-and-coordinate-aligned-quotients-d4aa82f7.md`

This idea was abandoned.

## References
<!-- citation_style: ieee -->

[141] S. Verma, [**Hausdorff dimension and infinitesimal similitudes on complete metric spaces**](https://arxiv.org/abs/2101.07520), *arxiv.org*, 2021.

[171] Y. Hu, [**Coefficient Extraction Formula and Furstenberg's Theorems**](https://arxiv.org/abs/1505.01379), *arxiv.org*, 2015.

[173] C. Wang, [**Expansions in completions of global function fields**](https://arxiv.org/abs/2404.09175), *arxiv.org*, 2024.

[428] J. Evans, [**The Entropy and Hausdorff Dimension of self-similar sets**](https://arxiv.org/abs/2012.00177), *arxiv.org*, 2020.

[430] S. Kaliszewski, A. Morgan, and J. Quigg, [**Ionescu's theorem for higher rank graphs**](https://arxiv.org/abs/1405.5922), *arxiv.org*, 2014.

[498] E. Rowland and J. Shallit, [**Automatic sets of rational numbers**](https://arxiv.org/abs/1110.2382), *arxiv.org*, 2011. 10.1142/S0129054115500197

[499] C. Heuberger and D. Krenn, [**Asymptotic Analysis of Regular Sequences**](https://www.ncbi.nlm.nih.gov/pmc/articles/PMC7004440/), *Algorithmica*, 2018. 10.1007/s00453-019-00631-3

[506] R. J. Fokkink, C. Kraaikamp, and J. Shallit, [**Hankel Matrices for the Period-Doubling Sequence**](https://arxiv.org/abs/1511.06569), *arxiv.org*, 2015.

[529] D. Alpay and G. Salomon, [**Non-commutative stochastic distributions and applications to linear   systems theory**](https://arxiv.org/abs/1209.4580), *arxiv.org*, 2012.

[648] [**Automatic Sequences - Cambridge University Press & Assessment**](https://www.cambridge.org/core/books/automatic-sequences/B092437A099192BA22DE4CF638142558), *cambridge.org*.

[650] F. Durand, [**Decidability of the HD0L ultimate periodicity problem**](https://arxiv.org/abs/1111.3268), *arxiv.org*, 2011.

[655] [**Multidimensional Automatic Sequences (Chapter 14) - Cambridge University Press & Assessment**](https://www.cambridge.org/core/books/automatic-sequences/multidimensional-automatic-sequences/546CC923C8A6D61F9C865CC54B74B035), *cambridge.org*.

[677] M. V. Carriegos and Á. L. M. Castañeda, [**On the K-theory of feedback actions on linear systems**](https://arxiv.org/abs/1306.1021), *arxiv.org*, 2013.

[678] T. Bellotti, [**Initialisation from lattice Boltzmann to multi-step Finite Difference methods: modified equations and discrete observability**](https://arxiv.org/abs/2302.07558), *arxiv.org*, 2023.

[679] [**Suites algébriques, automates et substitutions - EuDML**](https://eudml.org/doc/87381), *eudml.org*.

