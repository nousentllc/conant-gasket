# Apply p-adic jet trichotomy and coordinate-aligned quotients to study Conant gaskets

**Goal:** Abstract & Intersectional Structure of the Conant Gasket
**Status:** HIGH POTENTIAL
**Review score:** 4.0 / 5
**Tournament record:** 22 won, 1 lost, 6 drawn of 29
**Generated on:** December 31, 2026

---

> ### Agent Insights
>
> The proposal provides rigorous analytical foundations, including exact jet-space linearization and explicit p-adic valuation stratifications that advance understanding of the ray-crossing operator. The derivation of coordinate-aligned quotients and invariant functionals is solid and well-supported by independent verification. However, significant computational scalability boundaries remain for higher-order parameter lifts due to exponential state-space growth and giant strongly connected components. Furthermore, certain technical assertions regarding specific modular invariants require minor corrections. While the theoretical framework is largely robust, resolving asymptotic coverage shares for composite parameter regimes continues to present substantial analytical and computational challenges.

## Abstract

The proposed framework lifts the $(b, m)$ ray-crossing operator to an infinite jet space of iterated strict prefix sums, establishing a $p$-adic trichotomy for prime-power moduli $m = p^k$ (coupled via the Chinese Remainder Theorem for composite $m$): when $p \nmid b(b-1)$ the observability module has infinite rank; when $p \mid (b-1)$ the jet space truncates linearly to a finite $[b,b]$-automaton with a sharp bubble-exclusion strip $0 \le q < \lceil k/v_p(b-1)\rceil$; and when $p \mid b$ it truncates quadratically to a finite quotient $A_{b,p^k}$ and Pontryagin-dual minimal observability quotient $V_{b,p^k}$, yielding 2D $[b,b]$-automaticity, exact rational bubble shares, and graph-directed IFS Hausdorff dimensions for the non-bubble fractal. Within the $p \mid b$ regime, a $2$-adic valuation drop singles out $p = 2, b \equiv 2 \pmod 4$ for $k \ge 3$, producing a universal $\mathbb{F}_2$-invariant functional $\Phi_k$ that annihilates bubbles and forms a trapping hyperplane through a split extension at $k = 3$ and non-split extensions for $k \ge 4$—giving an exact $\mathbb{F}_2$-cocycle proof of $\mu(2,8) = 17/40$, verified trapping in $(6,8)$, and structural analysis of higher $2$-adic lifts like $(2,16)$. Finally, the framework derives factored multivariate $b$-Mahler equations dual to Cartier section operators, characterizes profinite $\mathbb{Z}_p$-limits and $\mathrm{Ext}^1_R$ duality obstructions, and extends to $d \ge 3$ cubical grids—uncovering a bifurcation between an all-crossings model that collapses to all-bubbles when $m \mid (d-1)$ and a cyclic model with unconditional persistence—while posing testable conjectures on the exclusivity of traps to $b \equiv 2 \pmod 4$ and odd-prime spectral invariance.

## Attributes

| Attribute | Value |
|---|---|
| Mathematical Framework | p-adic Dynamics |
| Evidence Strength | 5 |
| Correctness | 4 |
| Novelty | 5 |
| Feasibility | 3 |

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
    B -->|"p nmid b(b-1)"| C["Both b and b-1 are p-adic units"]
    C --> D["Infinite observability module; nonzero top edge prevents bubbles"]
    B -->|"p | (b-1)"| E["Linear truncation A'(b,p^k), bit-length ~ k^3/(3 r'^2)"]
    E --> F["No framed bubbles; sharp exclusion strip q < ceil(k/r')"]
    B -->|"p | b"| G["Quadratic truncation A(b,p^k) and minimal V(b,p^k)"]
    G --> H["2D [b,b]-automatic; exact rational bubble share in [0,1]"]
    H --> I{"p = 2, b = 2 (mod 4), k >= 3?"}
    I -->|"No (k<=2, odd p, or 4|b)"| J["No parity-freezing invariant on K_k (Conjecture: share = 1, dim_H = log_b rho)"]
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
- Unlike linear realization over arbitrary commutative rings (founded for commutative rings and Noetherian integral domains by Rouchaleau, Wyman, and Kalman 1972)—where observability–controllability duality can fail because injective module maps need not remain residually injective modulo maximal ideals (Sontag 1976, 1977; Brewer, Bunce, and Van Vleck 1986; established prior art)—exact observability minimization over \(\mathbb{Z}/m\mathbb{Z}\) is unconditionally solved by Pontryagin duality.
- When \(p \mid b\), let \(\mathcal{B}_{b, p^k} \le A_{b, p^k}\) be the **bubble subgroup** (the maximal \(M_{e, f}\)-invariant subgroup inside \(\ker \Omega\), where \(\Omega(x) = (P(0, 0), T_0(0, 0))\)). Two states produce identical drawn lines at all descendants if and only if their difference lies in \(\mathcal{B}_{b, p^k}\), giving the canonical identification \(V_{b, p^k} \cong A_{b, p^k} / \mathcal{B}_{b, p^k}\), with \(0 \in V_{b, p^k}\) as the unique bubble state.
- **Dual-HNF pullback closure algorithm:** Represent \(\phi \in \mathrm{Hom}(A_{b, p^k}, \mathbb{Z}/p^k\mathbb{Z})\) as a row vector \(c \in (\mathbb{Z}/p^k\mathbb{Z})^{N_k}\) with \(p^{k - w_i} \mid c_i\). Initialize an integer row Hermite Normal Form (HNF) lattice \(L_0 \subseteq \mathbb{Z}^{N_k}\) from \(\{\Omega_1, \Omega_2\} \cup \{p^k e_1, \dots, p^k e_{N_k}\}\), and iteratively compute the HNF of \(L_t\) together with all pullbacks \(r_i M_{e, f} \bmod p^k\) (\(r_{i, i} < p^k\)) until \(\log_p |C_t| = N_k k - \sum_i v_p(r_{i, i})\) stabilizes (2–4 iterations across all tested cases). The surviving rows directly coordinate \(V_{b, p^k} \cong A_{b, p^k} / \mathcal{B}_{b, p^k}\).

#### 2D \([b, b]\)-Automaticity, Rational Bubble Shares, and Exact GD-IFS Hausdorff Dimension

Notice a clean output distinction: \(V_{b, m}\) outputs the drawn-line pair \((P, T_0) \pmod m\), whereas \(A_{b, p^k}\) and \(A'_{b, p^k}\) output the full edge-sum pair \((P, R) \pmod{p^k}\). On both \(A_{b, p^k}\) and \(A'_{b, p^k}\) (and their CRT product whenever every prime \(p \mid m\) divides \(b(b - 1)\)), the framed root \(s_0 = (P = 1, R = 1, \text{higher jets } 0)\) satisfies the prolongability fixed-point condition \(M_{0, 0}(s_0) = s_0\). Consequently, the level-\(n\) edge-sum arrays \((P, R) \pmod m\) from a framed page nest consistently into a single infinite 2D \([b, b]\)-automatic sequence—equivalently characterized by a finite \([b, b]\)-kernel and 2D uniform morphisms (Salon 1986, 1987; Allouche and Shallit 2003, Ch. 14, generalizing Eilenberg 1974 and Cobham 1972; established prior art). For arbitrary initial states not fixed by \(M_{0, 0}\), the automaton generates a level-indexed family of finite-state tree outputs.

Whenever \(\mathrm{rad}(m) \mid b\), finiteness of \(V_{b, m}\) yields two exact geometric consequences:
1. **Exact rationality of bubble shares.** Selecting a uniformly random point in \([0, 1]^2\) chooses i.i.d. uniform child indices \((e_n, f_n) \in \{0, \dots, b - 1\}^2\), inducing a finite-state Markov chain on the reachable state set \(S \subseteq V_{b, m}\) with stochastic operator \((P_{\mathrm{MC}} h)(v) = \frac{1}{b^2} \sum_{e, f} h(M_{e, f} v)\) on \(\mathbb{Q}^S\). The Lebesgue measure \(\mu(b, m)\) of all bubbles equals the absorption probability into \(0 \in V_{b, m}\), solving a finite \(\mathbb{Q}\)-linear system and hence lying in \(\mathbb{Q}\).
2. **Exact Hausdorff dimension of the non-bubble fractal and spectral invariance.** When \(\{0\}\) is the unique absorbing strongly connected component (SCC) reachable from \(s_0\), bubbles cover measure \(1\), and the reachable transient subgraph \(S_{\mathrm{trans}} = S \setminus \{0\}\) (with adjacency multigraph matrix \(A_{\mathrm{trans}}\) recording parallel edges when distinct \((e, f)\) share a target) defines a graph-directed iterated function system (GD-IFS) with contraction ratio \(1/b\). Crucially, \(S_{\mathrm{trans}}\) has **no sinks**: for every \(b \ge 2\) and \(m \ge 2\), finite differences of \(M_{e, f}^T(P_{0, 0}) = P_{0, 0} + B Y T_e + f T_e\) yield
   \[
   T_0 = \bigl(M_{0, 1}^T - M_{0, 0}^T\bigr)(P_{0, 0}), \qquad
   P_{0, 0} = \bigl(M_{1, 1}^T - M_{1, 0}^T - M_{0, 1}^T + M_{0, 0}^T\bigr)(P_{0, 0}),
   \]
   proving \(\mathcal{O}_{b, m} = \sum_{e, f} M_{e, f}^T(\mathcal{O}_{b, m})\), so \(M_{e, f}(v) = 0\) for all \(e, f\) forces \(v = 0\). Because the \(b^2\) base-\(b\) subcells have disjoint interiors, the graph-directed open set condition holds. By the multigraph Mauldin–Williams (1988) theorem (and Theorem A of Block Gorman and Schulz 2022 for closed \(b\)-automatic subsets of \([0, 1]^2\)), whenever \(\log_b \rho(A_{\mathrm{trans}}) > 1\)—so countable 1D base-\(b\) grid boundary overlaps do not affect dimension—the geometric non-bubble set coincides up to 1D grid segments with the GD-IFS limit set and has exact Hausdorff dimension \(\dim_H = \log_b \rho(A_{\mathrm{trans}})\).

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
| :--- | :---: | :---: | :---: | :---: | :---: | :---: | :--- | :---: | :---: |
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

Extending the framed level-\(n\) grid to \(\mathbb{N}^2\) (starting from \((\widehat{P}_0, \widehat{R}_0)^T = (1, 1)^T\), agreeing with the \(b^n \times b^n\) grid modulo \((x^{b^n}, y^{b^n})\) by causality), encode \((P_n, R_n)\) as formal power series in \(\mathbb{Z}[[x, y]]^2\). Because \(X\) and \(Y\) act as multiplication by \(x/(1 - x)\) and \(y/(1 - y)\), summing the baseline recurrence over \(0 \le e, f < b\) uses \(\sum_{e=0}^{b-1} x^e(B \frac{x^b}{1 - x^b} + e) = \frac{x}{1 - x}\Phi_{b-1}(x)\) (where \(\Phi_k(z) = (1 - z^k)/(1 - z)\)) to yield an exact factored \(2 \times 2\) matrix \(b\)-Mahler equation over \(\mathbb{Z}[[x, y]]^2\):
\[
\begin{pmatrix} \widehat{P}_{n+1}(x, y) \\ \widehat{R}_{n+1}(x, y) \end{pmatrix}
= \underbrace{\begin{pmatrix} \Phi_b(y) & \frac{y}{1 - y}\Phi_{b-1}(y) \\ 0 & \Phi_b(y) \end{pmatrix}}_{M_{b, y}(y)}
  \underbrace{\begin{pmatrix} \Phi_b(x) & 0 \\ \frac{x}{1 - x}\Phi_{b-1}(x) & \Phi_b(x) \end{pmatrix}}_{M_{b, x}(x)}
  \begin{pmatrix} \widehat{P}_n(x^b, y^b) \\ \widehat{R}_n(x^b, y^b) \end{pmatrix},
\]
with \(\det M_b(x, y) = \Phi_b(x)^2 \Phi_b(y)^2\).

Under this encoding, the **dual pullback** \(M_{e_0, f_0}^T\) on \(\mathcal{F}_m\) is algebraically identical to applying the bivariate radix-\(b\) Cartier (section) operator \(\Lambda_{b, e_0}^x \Lambda_{b, f_0}^y\) (where \(\Lambda_{b, r}(\sum_n a_n z^n) = \sum_n a_{bn + r} z^n\)) to the rational-prefix basis \((\frac{x}{1-x})^a (\frac{y}{1-y})^c \widehat{F}(x, y)\) around \((0, 0)\), while the primal map \(M_{e_0, f_0}\) is its transpose on \(\mathcal{J}_m\). This clarifies the precise relationship to the Christol–Salon–Denef–Lipshitz–Rowland–Yassawi literature (Salon 1986, 1987; Denef and Lipshitz 1987; Rowland and Yassawi 2015, 2017):
- When \(b = p^r\) is a prime power, the framed limit series \(\widehat{F}_\infty \bmod p\) is 2D \([p^r, p^r]\)-automatic (hence \([p, p]\)-automatic) by Theorem 1, and therefore **is** algebraic over \(\mathbb{F}_p(x, y)\) by Salon's multivariate Christol theorem [cite: 170].
- For general composite bases \(b\) and prime powers \(p^k\), however, finite jet truncation holds whenever \(p \mid b(b - 1)\) and fails when \(p \nmid b(b - 1)\) specifically because **both \(b\) and \(b - 1\) are units modulo \(p\)** (not because \(b\) and \(p\) are multiplicatively independent—indeed, \(p \mid (b - 1)\) is multiplicatively independent of \(b\) yet still truncates to a finite \([b, b]\)-automaton!). Moreover, unlike the 1D least-significant-digit-first profinite automata of Rowland and Yassawi (2015, 2017) for diagonals of rational functions over \(\mathbb{Z}_p\) [cite: 159, 277], the ray-crossing operator is natively 2D, most-significant-digit-first (top-down), and linear on finite abelian \(p\)-groups.

#### Commutative Rings and Profinite \(\mathbb{Z}_p\)-Limits

Over an arbitrary commutative ring \(R\), the natural embedding \(\mathcal{J}_R / \mathcal{O}_{b, R}^\perp \hookrightarrow \mathrm{Hom}_R(\mathcal{O}_{b, R}, R)\) has cokernel \(\mathrm{Ext}^1_R(\mathcal{F}_R / \mathcal{O}_{b, R}, R)\), which vanishes for the self-injective ring \(\mathbb{Z}/m\mathbb{Z}\) but is nonzero for \(R = \mathbb{Z}\) or \(R = \mathbb{Z}_2\) at \(b = 2\) due to \(2\)-torsion in \(\mathcal{F}_R / \mathcal{O}_{2, R}\) (visible in the order-\(2\) summands of \(\mathcal{O}_{2, 4}\); over \(\mathbb{Z}_p\) for odd \(p\), \(2\) is a unit so this specific \(2\)-torsion vanishes).

When \(p \mid b\), the compatible surjections \(V_{b, p^{k+1}} \twoheadrightarrow V_{b, p^k}\) define the compact profinite \(\mathbb{Z}_p\)-module \(\widehat{V}_{b, p} = \varprojlim_k V_{b, p^k}\) (while \(\varprojlim_k A_{b, p^k} \cong \prod_{a, c \ge 0} (\mathbb{Z}_p \oplus \mathbb{Z}_p)\) as a topological group, with all nontrivial dynamics in the continuous endomorphisms \(\widehat{M}_{e, f}\)). This cleanly separates two distinct objects: because \(\mathbb{Z} \hookrightarrow \mathbb{Z}_p\) is injective, any finite-level \(\mathbb{Z}_p\)-bubble on the framed square would vanish in \(\mathbb{Z}\) and hence modulo any prime \(L \nmid b\), contradicting the coprime no-bubble theorem; thus the set of finite-level \(\mathbb{Z}_p\)-bubbles is **empty (measure \(0\))**. By contrast, the non-increasing limit \(\mu_\infty(b, p) := \lim_{k \to \infty} \mu(b, p^k)\) measures the set \(\bigcap_{k \ge 1} U_k\) of points whose cells bubble modulo \(p^k\) at \(k\)-dependent depths \(n_k \to \infty\).

#### Higher-Dimensional (\(d \ge 3\)) Cubical Generalizations and the \((d - 1)\)-Bifurcation

On a \(d\)-dimensional cubical grid (\(d \ge 2\)) with cells \(\mathbf{p} = (p_1, \dots, p_d) \in \{0, \dots, b^n - 1\}^d\), let \(f_j(\mathbf{p}) \in \mathbb{Z}/m\mathbb{Z}\) be the colour of the codimension-\(1\) face of cell \(\mathbf{p}\) orthogonal to axis \(x_j\) on its low-index side, let \(S_j(\mathbf{p}) = \sum_{u=0}^{p_j} f_j(p_1, \dots, u, \dots, p_d)\) be its cumulative sum, and let \((X_k F)(\mathbf{p}) = \sum_{u=0}^{p_k - 1} F(p_1, \dots, u, \dots, p_d)\) be the strict prefix sum along axis \(k\). Given a zero-diagonal coupling matrix \(A = (A_{kj}) \in M_d(\mathbb{Z}/m\mathbb{Z})\), one level performs \(d\) sequential passes \(k = 1, \dots, d\): pass \(k\) inserts \(b - 1\) hyperplanes orthogonal to \(x_k\) of colour \(C_k = \sum_{j < k} A_{kj} S'_j + \sum_{j > k} A_{kj} S_j\) (depending only on child indices \(e_1, \dots, e_{k-1}\)) and updates \(S'_k = S_k + B X_k C_k + e_k C_k\). On formal power series \(\widehat{\mathbf{S}}(\mathbf{x}) \in (\mathbb{Z}/m\mathbb{Z})[[x_1, \dots, x_d]]^d\), this gives the exact factored \(d \times d\) matrix \(b\)-Mahler equation
\[
\widehat{\mathbf{S}}_{n+1}(x_1, \dots, x_d) = M_{b, x_d}(x_d) \cdots M_{b, x_1}(x_1)\,\widehat{\mathbf{S}}_n(x_1^b, \dots, x_d^b), \qquad
M_{b, x_k}(x_k) = \Phi_b(x_k) I_d + \frac{x_k}{1 - x_k}\Phi_{b-1}(x_k)\,\mathbf{e}_k \mathbf{a}_k^T,
\]
where \(\mathbf{a}_k^T\) is row \(k\) of \(A\) and \(\det M_b^{(d)}(\mathbf{x}) = \prod_{k=1}^d \Phi_b(x_k)^d\). Define the discrete difference operator \(\Delta_{e_k} F(\dots, e_k, \dots) := F(\dots, 1, \dots) - F(\dots, 0, \dots)\) (valid since \(b \ge 2\)); note that \(\Delta_{e_k} S'_k = C_k\) and \(\Delta_{e_k} S'_r = 0\) for \(r < k\).

In \(d \ge 3\), the unique 2D coupling \(\begin{pmatrix} 0 & 1 \\ 1 & 0 \end{pmatrix}\) bifurcates into **Model A** (all-crossings hyperplane rule, \(A = J_d - I_d\)) and **Model B** (cyclic rule, \(A_{k, k+1 \bmod d} = 1\)), with completely different persistence laws proved below for all \(d \ge 3\):

- **Theorem 5A (Model A \((d - 1)\)-dichotomy — proved for all \(d \ge 3\)).**
  1. *Complete-bubble collapse when \(m \mid (d - 1)\):* On the framed \(d\)-cube \(\mathbf{S} = (1, \dots, 1)^T\), induction on \(k = 1, \dots, d\) gives \(C_k = \sum_{j \neq k} 1 = d - 1 \equiv 0 \pmod m\), so \(S'_k \equiv 1 \pmod m\) at every pass and level; the **entire framed \(d\)-cube is a bubble (share \(1\))** even in the coprime regime. Smallest coprime non-degenerate counterexample: \((d, b, m) = (4, 2, 3)\); smallest \(L \mid (b - 1)\) counterexample: \((d, b, m) = (3, 3, 2)\) (both verified by simulation; partial divisibility such as \((4, 2, 6)\) or \((4, 2, 9)\) collapses modulo \(3\) but remains active modulo \(m\)).
  2. *Arbitrary-boundary persistence when a prime \(L \mid m\) satisfies \(L \nmid b(b - 1)\):* Work modulo \(L\). If cell \(C = (p_1, \dots, p_d)\) at level \(n_0\) is a bubble modulo \(L\), then \(C_k \equiv 0 \pmod L\) for all \(k = 1, \dots, d\) on \(C\) and all descendants at every level \(n \ge n_0\). Because \(C_k = \sum_{j < k} S'_j + \sum_{j > k} S_j\), we have \(\Delta_{e_{k-1}} C_k = \Delta_{e_{k-1}} S'_{k-1} = C_{k-1}\) for all \(2 \le k \le d\), and for \(d \ge 3\),
     \[
     \Delta_{e_{d-1}} C'_1 = \Delta_{e_{d-1}}\!\left(\sum_{j=2}^{d} S'_j\right) = C_{d-1} + B X_d C_{d-1} + e_d C_{d-1}.
     \]
     We prove by induction on \(r \ge 0\) that \(X_d^r C_k \equiv 0 \pmod L\) for all \(k = 1, \dots, d - 1\) on \(C\) at all levels \(n \ge n_0\). Given \(r\), commuting \(\Delta_{e_{d-1}}\) with \(X_d^r\) gives \(X_d^r(\Delta_{e_{d-1}} C'_1) \equiv 0 \pmod L\) at level \(n + 1\); expanding via the 1D lift lemma along \(x_d\) leaves \(B b^r X_d^{r+1} C_{d-1} \equiv 0 \pmod L\), so \(X_d^{r+1} C_{d-1} \equiv 0 \pmod L\) (since \(L \nmid b(b - 1)\)). Applying \(\Delta_{e_{d-2}}, \dots, \Delta_{e_1}\) sequentially (each commuting with \(X_d^{r+1}\)) yields \(X_d^{r+1} C_k \equiv 0 \pmod L\) for all \(k = 1, \dots, d - 1\), closing the induction. By the unit-diagonal triangular system along \(x_d\), every descendant of \(C\) satisfies \(C_k(\dots, 0) \equiv 0 \pmod L\) (\(k = 1, \dots, d - 1\)) on the hyperplane \(x_d = 0\) (where \(X_d = 0, e_d = 0 \implies S'_d = S_d\)). Descending dimension by dimension onto \(x_3 = \dots = x_d = 0\) leaves \(C'_1 = C_1 + B X_2 C_2 + e_2 C_2\) with \(\Delta_{e_1} C_2 = C_1\); identical \(X_2\)-induction forces \(C_1(p_1, 0, \dots, 0) = \sum_{j=2}^d f_j(p_1, 0, \dots, 0) \equiv 0 \pmod L\). Thus **no bubble can form** whenever the collective edge sum \(\sum_{j=2}^d f_j(p_1, 0, \dots, 0) \not\equiv 0 \pmod L\) (on the framed \(d\)-cube, this sum is \(d - 1\), requiring \(L \nmid (d - 1)\)). \(\blacksquare\)

- **Theorem 5B (Unconditional persistence for Model B — proved for all \(d \ge 2\)).**
  *For every \(d \ge 2\) and every prime \(L \mid m\) with \(L \nmid b(b - 1)\), any starting picture whose \(x_d = 0\) face satisfies \(f_d(p_1, \dots, p_{d-1}, 0) \not\equiv 0 \pmod L\) everywhere (in particular, the framed \(d\)-cube) never produces a bubble modulo \(L\).*
  **Proof.** In a bubble modulo \(L\), \(S_2 = C_1, \dots, S_d = C_{d-1}\) and \(S'_1 = C_d\) all vanish modulo \(L\) on \(C\) and all descendants at every level \(n \ge n_0\). We prove by induction on \(r \ge 0\) that \(X_d^r S_k \equiv 0\) (\(k = 2, \dots, d\)) and \(X_d^r S'_1 \equiv 0 \pmod L\) on \(C\) at all levels \(n \ge n_0\). Given \(r\), expanding \(X_d^r S'_d = X_d^r(S_d + B X_d S'_1 + e_d S'_1) \equiv 0 \pmod L\) at level \(n + 1\) leaves \(B b^r X_d^{r+1} S'_1 \equiv 0 \pmod L\), hence \(X_d^{r+1} S'_1 \equiv 0 \pmod L\). Applying \(\Delta_{e_1}\) (since \(\Delta_{e_1} S'_1 = S_2\)) gives \(X_d^{r+1} S_2 \equiv 0 \pmod L\) at every level \(n \ge n_0\). For \(k = 2, \dots, d - 1\) sequentially, applying \(\Delta_{e_k}\) to \(X_d^{r+1} S'_k \equiv 0 \pmod L\) at level \(n + 1\) yields \(X_d^{r+1}\) acting on the level-\(n\) block-constant function \(S_{k+1}\) (\(s = 0\)), which by the inductive hypothesis reduces to \(b^{r+1} X_d^{r+1} S_{k+1} \equiv 0 \pmod L\), forcing \(X_d^{r+1} S_{k+1} \equiv 0 \pmod L\) (since \(L \nmid b\)). At \(k = d - 1\) this gives \(X_d^{r+1} S_d \equiv 0 \pmod L\), completing the induction. The triangular system in \(p_d\) forces \(f_d(p_1, \dots, p_{d-1}, 0) = S_d(p_1, \dots, p_{d-1}, 0) \equiv 0 \pmod L\), contradiction. \(\blacksquare\)

---

### 5. Open Conjectures, Tractable Falsification Tests, and Computational Boundaries

#### Provenance Partition and Computational Honesty

- **Established prior art:** Conant gasket definition and empirical sequences (Conant 2019; OEIS A328078/A328080, whose order-12 linear recurrence is conjectural; McIlroy 2023, Dartmouth TR2023-1003); 2D \([b, b]\)-automaticity and multivariate Christol theory (Eilenberg 1974; Cobham 1972; Salon 1986, 1987; Allouche and Shallit 2003) [cite: 170, 655]; GD-IFS Hausdorff dimension (Mauldin and Williams 1988; Block Gorman and Schulz 2022) [cite: 301, 428]; \(p\)-adic automaticity of algebraic/diagonal series and profinite automata (Denef and Lipshitz 1987; Rowland and Yassawi 2015, 2017) [cite: 175]; linear realization theory over commutative rings and Noetherian integral domains (Rouchaleau, Wyman, and Kalman 1972); ring-theoretic observability duality limits (Sontag 1976, 1977) [cite: 210].
- **Analytically proved here:** Closed-form subdivision coefficients \(c_i(b, j, s, f_0)\); Theorems 1 and 2 (closure, minimality, scaling, and sharp \(p \mid (b - 1)\) exclusion strip \(0 \le q < \lceil k/r' \rceil\)); Pontryagin-dual isomorphism \(V_{b, m} \cong \mathcal{J}_m / \mathcal{O}_{b, m}^\perp \cong A_{b, p^k} / \mathcal{B}_{b, p^k}\) and finite-difference no-sink proof; CRT Fréchet bounds and measure-\(1\) decoupling; Theorems 3, 4, and the Corollary (universal deformed invariant \(\Phi_k\), bubble annihilation \(\Phi_k(B_k) = 0\), and split \(Q_3\) vs. non-split \(Q_k\) for \(k \ge 4\)); factored \(2 \times 2\) and \(d \times d\) \(b\)-Mahler equations and Cartier duality; \(\mathrm{Ext}^1_R\) obstruction for \(R = \mathbb{Z}, \mathbb{Z}_2\); emptiness of finite-level \(\mathbb{Z}_p\)-bubbles; and Theorems 5A–5B (general-\(d\) Model A vs. Model B bifurcation).
- **Verified by finite-level computation:** All entries of the Section 3 table; exact \(\mathbb{Q}\)-solution \(\mu(2, 8) = 17/40\) and the \(64\)-state mod-\(2\) rule closure; depth-6 BFS on \(Q_3(6)\) proving \(\mu(6, 8) \in (0, 1)\); \(\mu(3, 27) = \mu(4, 32) = 1\) via explicit annihilating words; spectral invariance \(\rho(2, 4) = \rho(2, 2)\) and \(\rho(3, 9) = \rho(3, 3)\); \(\dim = 1\) uniqueness of \(\Phi_k\) on \(K_k^A\) for \(b = 2\) (\(k \le 13\)) and \(b = 6, 10\) (\(k \le 5\)); one-step annihilation \(M_{e, f}(\mathcal{B}_{2, 8}) = \{0\}\); SNF coinvariant collapse of \(\ker(A_{2, 2^k} \to A_{2, 4})\) to \(\mathbb{Z}/2\mathbb{Z}\) (\(k \in \{3, 4, 5, 6\}\)); and the auxiliary \(37\)-bit numerical check \(\approx 0.213878724910\).
- **Honest computational boundary (giant-SCC fill-in):** Across all tested prime powers, over \(90\%\) of reachable states form a single non-symmetric giant transient SCC (already causing \(\sim 122\times\) LU fill-in on \(A_{2, 4}\)), while observability minimization compresses reachable \(b = 2\) orbits by less than \(2\%\). Consequently, exact rational \(\mathbb{Q}\)-solving on \(Q_3(6)\) (\(108{,}032\) states, outdegree \(36\)) or \(Q_4\) (\(\sim 1.48 \times 10^6\) states) is computationally hard without a genuinely new nonlinear state-lumping theorem, and direct enumeration becomes intractable beyond \(k = 4\) at \(b = 2\).

#### Open Conjectures and Tractable Falsification Tests

1. **Conjecture 1 (Universal reachability of trapping in framed \((b, 8)\) for all \(b \equiv 2 \pmod 4\)).** For every \(b \equiv 2 \pmod 4\), framed \(A_{b, 4}\) has bubble share \(1\) and the framed root in \(Q_3(b) = A_{b, 4} \times \mathbb{F}_2\) reaches \((0, 1)\), giving \(\mu(b, 8) \in (0, 1)\).
   - *Tractable test & falsification:* Run high-precision sparse iterative convergence on the already-enumerated \(108{,}032\)-state graph \(Q_3(6)\) (predicting \(\mu(6, 8) \approx 0.5164453617\)), and verify whether framed \((6, 3)\) has bubble share \(1\) (which by CRT Case 2 forces \(\mu(6, 24) = \mu(6, 8)\)). Falsified if any \(b \equiv 2 \pmod 4\) keeps all framed trajectories entering \(K_3^A(b)\) inside \(\ker \Phi_3\).

2. **Conjecture 2 (Uniqueness and exact basin separation of \(\Phi_k\) on \(K_k^A\) for \(b \equiv 2 \pmod 4, k \ge 5\)).** For every \(b \equiv 2 \pmod 4\) and \(k \ge 3\), \(\Phi_k\) is the unique common \(1\)-eigenvector on \(K_k^A\), and \(\mathrm{basin}(B_k) = \ker \Phi_k\) (so no secondary trap exists inside \(\ker \Phi_k\)). We deliberately leave the asymptotic decay rate of \(\mu(2, 2^k)\) and whether \(\mu_\infty(2, 2) = 0\) open: because each lift \(k - 1 \to k\) imposes a fresh single-step \(\mathbb{F}_2\)-obstruction via a non-split extension \(Q_k\) rather than a \(\mathbb{Z}_2\)-valued invariant, the asymptotic limit depends on the entry distribution into \(K_k^A\), which algebra alone does not control.
   - *Tractable test & falsification:* Check \(\dim = 1\) of the common \(1\)-eigenspace on \(K_k^A\) via \(\mathbb{F}_2\) linear algebra for higher \(k\) and \(b \in \{6, 10, 14\}\), and run high-precision iterative numerical evaluation on \(Q_4\) to verify convergence to \(\mu(2, 16) \approx 0.2138787249\). Falsified if \(\dim > 1\) at any \((b, k)\), or if any reachable forward-invariant *subset* (not necessarily a linear subspace) inside \(\ker \Phi_k\) avoids \(B_k\).

3. **Conjecture 3 (Exclusivity of traps to \(p = 2, b \equiv 2 \pmod 4\) and odd-prime spectral invariance).** On framed pages, \(\mu(b, p^k) = 1\) whenever \(p \mid b\) and \((p, b \bmod 4) \neq (2, 2)\) (i.e., for all odd primes \(p \mid b\) and for \(4 \mid b\) at \(p = 2\)), and \(\rho(A_{\mathrm{trans}}(p, p^k)) = \rho(A_{\mathrm{trans}}(p, p))\) for all odd primes \(p\) and \(k \ge 1\). *(Scope note: if Conjecture 3 holds on framed pages, then CRT composite-coupling Case 3—which requires two distinct primes dividing \(b\) to simultaneously have shares in \((0, 1)\)—is vacuous on framed pages, remaining active only for arbitrary starting pictures or if Conjecture 3 is falsified.)*
   - *Tractable test & falsification:* Perform inductive kernel SCC checks (checking whether \(0\) is the unique closed SCC on \(K_k^V\)) for \((4, 8)\), \((4, 32)\), and \((3, 81)\), and test spectral invariance \(\rho(p, p^2) = \rho(p, p)\) at \(p = 5\) (comparing against \(\rho(5, 5) \approx 24.36950163\)) or higher powers. Falsified immediately if any reachable forward-invariant subset avoiding \(\mathcal{B}_{b, p^k}\) is found outside \(p = 2, b \equiv 2 \pmod 4\), or if \(\rho(p, p^2) > \rho(p, p)\).

## Evidence and Assessment

## 1. Key Strengths

The proposal constructs a cohesive, genuinely novel algebraic-dynamical framework for the $(b, m)$ ray-crossing operator that goes substantially beyond restating the baseline no-bubble proof in `co-scientist-brief.md`, directly addressing the Research Goal across multiple mathematical domains.

* **Exact jet-space linearization and $p$-adic valuation trichotomy (Theorems 1–2):**
  * Independent first-principles analytical and Python/SymPy checks confirm the boundary invariance of the baseline $(P, R)$ recurrence along $p = 0$ and $q = 0$, the 10-term binomial-basis expansion, the closed-form 1D lift coefficients $c_i(b, j, s, f_0)$ and their special values, and the axis-factorized 2D child jet expansion.
  * **Theorem 1 ($p \mid b$, $r = v_p(b) \ge 1$)** is independently verified for closure, coordinate-aligned minimality (via unique-source parent jets), and asymptotic scaling ($N_k \sim \pi k / r$, $\log_p |A_{b, p^k}| \sim \frac{\pi}{2} k^2 / r$).
  * **Theorem 2 ($p \mid (b - 1)$, $r' = v_p(b - 1) \ge 1$)** uncovers a nontrivial structural phenomenon: even though $p$ and $b$ are multiplicatively independent, powers of $B = b - 1$ truncate the jet space to a finite $[b, b]$-automaton $A'_{b, p^k}$ with exact cubic bit-length scaling $L_0(L_0 + 1)(k - \frac{2r'(L_0 - 1)}{3})$ ($L_0 = \lceil k/r' \rceil$). Both the sharp bubble-exclusion strip $0 \le q_0 < L_0$ and the explicit binomial witness realizing bubbles at $q_0 = L_0$ with nonzero frame edges were independently verified analytically and by direct 2D grid simulation.

* **Canonical observability minimization, 2D $[b, b]$-automaticity, and GD-IFS Hausdorff dimension:**
  * Leveraging the self-injectivity of $\mathbb{Z}/m\mathbb{Z}$ to identify $V_{b, m} = \mathrm{Hom}_{\mathbb{Z}/m\mathbb{Z}}(\mathcal{O}_{b, m}, \mathbb{Z}/m\mathbb{Z}) \cong \mathcal{J}_m / \mathcal{O}_{b, m}^\perp \cong A_{b, p^k} / \mathcal{B}_{b, p^k}$ (when $p \mid b$) is rigorously grounded in both Pontryagin duality and the commutative-ring realization literature (Rouchaleau–Wyman–Kalman 1972; Sontag 1976, 1977; Brewer–Bunce–Van Vleck 1986).
  * Independent implementation of the dual-HNF pullback closure algorithm reproduces every reported group size ($r, N_k, \log_p |A|, \log_p |V|$) across all 12 rows of the Section 3 table, as well as the CRT cell-wise splitting and Fréchet coupling bounds.
  * The prolongability condition $M_{0, 0}(s_0) = s_0$ (yielding 2D $[b, b]$-automaticity), the finite-difference no-sink proof ($\mathcal{O}_{b, m} = \sum_{e, f} M_{e, f}^T(\mathcal{O}_{b, m})$), and the application of Mauldin–Williams (1988) and Block Gorman–Schulz (2022, Theorem A) under $\log_b \rho(A_{\mathrm{trans}}) > 1$ are mathematically sound.
  * Independent first-principles computation confirms the transient spectral radii and Hausdorff dimensions for $(2, 2)$ ($\rho \approx 3.849376920744$, $\dim_H \approx 1.944624942924$), $(2, 4)$, $(3, 3)$ ($\rho \approx 8.3400374506$, $\dim_H \approx 1.93067903$), $(3, 9)$, and $(5, 5)$ ($\rho \approx 24.3695016304$, $\dim_H \approx 1.98412899$). Exact symbolic computation of the characteristic polynomial of $A_{\mathrm{trans}}(2, 2)$ confirms that $\rho(2, 2)$ is algebraically identical to the square of the reciprocal of the smallest-modulus root of the degree-7 factor $1 - x - 2x^2 + 2x^3 - 4x^4 + 4x^6 - 4x^7$ in the conjectural OEIS A328078/A328080 denominator.

* **Universal $b \equiv 2 \pmod 4$ obstruction tower and exact resolution of $(2, 8)$ (Theorems 3–4 and Corollary):**
  * The arithmetic selection rule—pinpointing $p = 2, b \equiv 2 \pmod 4$ via the $2$-adic valuation drop in $v_p(\binom{b}{2}) = r - \mathbf{1}_{p = 2}$—is independently verified, as are the $\mathbb{F}_p$ common $1$-eigenspace dimensions on $K_k^A$ for all reported $(b, p^k)$ pairs (including $\dim = 1$ for $b \in \{2, 6, 10, 14\}, k \le 7$).
  * **Theorem 3** (the universal deformed $\mathbb{F}_2$-invariant functional $\Phi_k$ on $K_k^A$), **Theorem 4** (universal bubble annihilation $\Phi_k(B_k) = 0$ via telescoping nilpotent projection), and the **Corollary** (universal splitting of $Q_3 \cong A_{b, 4} \times \mathbb{F}_2$ versus non-splitting of $Q_k$ for all $k \ge 4$) are analytically verified and independently confirmed computationally across tested $(b, k)$.
  * The resolution of the baseline $(2, 8)$ puzzle is a highlight of the proposal: independent first-principles computation verifies $\mathcal{O}_{2, 8} \cong (\mathbb{Z}/8\mathbb{Z})^6 \oplus (\mathbb{Z}/4\mathbb{Z})^5 \oplus (\mathbb{Z}/2\mathbb{Z})$, the four exact affine $\mathbb{F}_2$-cocycle identities factoring through $V_{2, 4}$, the exact rational solution $\mu(2, 8) = 17/40$ with $13$ distinct values of $\mathbb{E}[(-1)^{\Phi/4}]$ (denominators dividing $20$), one-step annihilation of $\mathcal{B}_{2, 4}$ and $\mathcal{B}_{2, 8}$, and the $64$-state ($42$-reachable) subgroup $2 V_{2, 4}$ underlying the brief's empirical mod-$2$ freezing rule.
  * Additional finite-level invariants independently verified include the explicit annihilating words $w_3^3 = 0$ on $A_{3, 27}$ and $w_4^5 = 0$ on $A_{4, 32}$ (under left-to-right composition), $\mu(6, 3) = 1$, $54{,}016$ reachable states of $A_{6, 4}$ reaching $0$, and iterative convergence to $\mu(6, 8) \approx 0.5164453617$ on $Q_3(6)$.

* **Factored multivariate $b$-Mahler equations, profinite distinction, and $d \ge 3$ cubical bifurcation (Theorems 5A–5B):**
  * The factored $2 \times 2$ and $d \times d$ matrix $b$-Mahler equations, their determinants, and the identification of $M_{e_0, f_0}^T$ with the bivariate Cartier section operator $\Lambda_{b, e_0}^x \Lambda_{b, f_0}^y$ are verified symbolically and by grid simulation, grounding the algebraicity of $\widehat{F}_\infty \bmod p$ for $b = p^r$ via Salon's multivariate Christol theorem.
  * The distinction between the empty (measure-$0$) set of finite-level $\mathbb{Z}_p$-bubbles on the framed square and the monotone limit $\mu_\infty(b, p) = \lim_{k \to \infty} \mu(b, p^k)$ is rigorously established.
  * **Theorems 5A and 5B** uncover a sharp higher-dimensional bifurcation in $d \ge 3$: all-crossings Model A suffers complete-bubble collapse ($\mu = 1$) whenever $m \mid (d - 1)$—even in the coprime regime, with verified minimal counterexamples $(d, b, m) = (4, 2, 3)$ and $(3, 3, 2)$—whereas cyclic Model B retains unconditional arbitrary-boundary persistence for all $d \ge 2$ when $L \nmid b(b - 1)$.

* **Epistemic transparency and explicit scope of unverified computational claims:**
  * Section 5 provides a clear provenance partition separating prior art, proved theorems, finite-level computations, computational intractability boundaries (giant-SCC fill-in), and open conjectures.
  * *Scope of verification:* Several reported finite-level computational checks were not independently re-executed within this review and therefore remain unverified: exhaustive Tarjan SCC decompositions of $V_{2, 4}$, $K_3^V$ (two closed SCCs of sizes $1$ and $151$), and $K_4^V$ ($131{,}072$ states); exhaustive backward BFS on $A_{2, 4}$ ($524{,}288$ states) and $K_3^A(6)$ ($32{,}768$ states); depth-6 BFS reaching $(0, 0)$ and $(0, 1)$ at depth $3$ on $Q_3(6)$; reachable state counts for $(2, 8)$ ($743{,}748$ / $739{,}032$); $2$-adic SNF coinvariant collapse of $\ker(A_{2, 2^k} \to A_{2, 4})$ for $k \in \{3, 4, 5, 6\}$; $\dim = 1$ uniqueness for $b = 2, 8 \le k \le 13$; the LU fill-in benchmark ($\sim 122\times$); and the auxiliary $(2, 16)$ numerical check.

---

## 2. Prioritized Issues

### [CRITICAL]
No critical flaws found.

---

### [MAJOR]

1. **The claimed invariant $\mathbb{F}_2$-functional $8(X^2 Y^2 P + X Y^2 R) \pmod{16}$ on $K_4^V$ is identically zero (Section 3, item 3).**
   * Section 3 asserts that the two closed SCCs on $K_4^V = \ker(V_{2, 16} \to V_{2, 8})$ are separated by *"the unique invariant $\mathbb{F}_2$-functional $8(X^2 Y^2 P + X Y^2 R) \pmod{16}$."*
   * This formula vanishes identically on both $K_4^A$ and $K_4^V$:
     * On $K_4^A = \ker(A_{2, 16} \to A_{2, 8})$, both $P(2, 2)$ and $R(1, 2)$ have precision $w(4) = 2$ in $A_{2, 16}$ and $w(3) = 1$ in $A_{2, 8}$, so every element of $K_4^A$ is divisible by $2$ in these coordinates, giving $8 \cdot 2 \equiv 0 \pmod{16}$.
     * On $K_4^V = \mathrm{Hom}(\mathcal{O}_{2, 16}/2\mathcal{O}_{2, 16}, \mathbb{F}_2)$, independent dual-HNF membership confirms $\widetilde{\Phi}_4 = 4(X^2 Y^2 P - X Y^2 R) \in \mathcal{O}_{2, 16}$, so $8(X^2 Y^2 P + X Y^2 R) \equiv 2\widetilde{\Phi}_4 \in 2\mathcal{O}_{2, 16}$ annihilates every element of $K_4^V$.
   * Exact $\mathbb{F}_2$ nullspace computation on $K_4^V$ confirms that the actual unique common $1$-eigenvector (taking values in $\{0, 8\} \subset \mathbb{Z}/16\mathbb{Z}$) is $\widetilde{\Phi}_4 = 4(X^2 Y^2 P - X Y^2 R) \pmod{16}$ itself, not $8(X^2 Y^2 P + X Y^2 R) \pmod{16}$.

2. **Incorrect quotient notation ($35$ vs. $37$ bits) and unjustified lower-bound / boundary-condition specification in the $(2, 16)$ auxiliary check (Section 3, item 3).**
   * The proposal states that its auxiliary $(2, 16)$ check evaluates iterative hitting probabilities on *"the $37$-bit quotient $(A_{2, 8} \bmod 4,\; A_{2, 16} \setminus A_{2, 8} \bmod 2)$."* Literally, that quotient has **$35$ bits**, not $37$: in $A_{2, 8}$, the two $d = 2$ generators $P(2, 2)$ and $R(1, 2)$ have precision $w_g(3) = 1$, so reducing $A_{2, 8} \bmod 4$ yields $2 \times 13 + 1 \times 2 = 28$ bits, plus $7$ bits for the $d = 3$ generators ($35$ bits total). The $37$-bit quotient is $A_{2, 16} / 4 A_{2, 16}$ ($15 \times 2 + 7 \times 1 = 37$ bits).
   * Moreover, $4 A_{2, 16} \not\subseteq \mathcal{B}_{2, 16}$ (for example, $4 P(0, 0) \not\equiv 0 \pmod{16}$ corresponds to visible lines), so $0$ in this quotient collapses non-bubble states together with bubbles. The proposal neither specifies the absorbing versus trapping conditions imposed on the $1{,}204$ even states nor proves that hitting $0$ in this quotient yields a valid lower bound on $\mu(2, 16)$ (omitting the required structural step characterizing the kernel $4 A_{2, 16}$).

3. **Combinatorial blowup in designated "tractable" falsification tests for Conjectures 2 and 3 (Section 5).**
   * Independent dual-HNF and BFS calculations show that several specific falsification procedures labeled "tractable" in Section 5 encounter severe state-space explosion:
     * **Spectral invariance test $\rho(5, 25) = \rho(5, 5)$ (Conjecture 3):** $\log_5 |V_{5, 25}| = 12$ ($|V_{5, 25}| = 5^{12} \approx 2.44 \times 10^8$, outdegree $25$). Direct BFS from the framed root $s_0$ generates $25 \to 605 \to 14{,}191 \to >50{,}000$ states by depth $4$ ($> 12\times$ expansion per level), projecting $10^7$–$10^8$ reachable states and $2.5 \times 10^8$–$2.5 \times 10^9$ directed edges.
     * **Kernel SCC check on $K_4^V(3, 81)$ (Conjecture 3):** $\log_3 |V_{3, 81}| = 40$ and $\dim_{\mathbb{F}_3} K_4^V(3, 81) = 14$, giving $|K_4^V(3, 81)| = 3^{14} = 4{,}782{,}969$ states and $\approx 4.30 \times 10^7$ directed edges (and the proposal does not report $\log_3 |V_{3, 27}|$ or $\log_3 |V_{3, 81}|$ to substantiate tractability).
     * **Nonlinear basin separation $\mathrm{basin}(B_k) = \ker \Phi_k$ for $k \ge 5$ (Conjecture 2):** Unlike the $\mathbb{F}_2$ eigenspace dimension check, ruling out nonlinear reachable forward-invariant subsets inside $\ker \Phi_k$ requires exhaustive graph traversal on $K_k^V$ ($|K_5^V(2, 32)| = 2^{19}$, $|K_7^V(2, 128)| = 2^{25} \approx 3.36 \times 10^7$; $|K_4^V(6, 16)| = 2^{17}$ with outdegree $36$) and reachability checking inside the full reachable state space of $V_{b, 2^k}$ (already intractable past $k = 4$ at $b = 2$).

---

### [MINOR]

1. **Undefined observability quotient $Q_4^V$ and unstated non-surjectivity of $K_4^A \to K_4^V$ (Section 3, item 3).**
   * Section 3 asserts that $\widetilde{\Phi}_4$ realizes *"the non-split extension $0 \to \mathbb{F}_2 \to Q_4^V \to V_{2, 8} \to 0$,"* without ever defining $Q_4^V$ (the Corollary defines only $Q_k := A_{b, 2^k}/H_k$). Unlike $k = 3$—where $K_3^A \to K_3^V$ is surjective ($\dim = 12$)—independent computation shows $\dim \mathrm{im}(K_4^A \to K_4^V) = 15 < 17 = \dim K_4^V$, so $Q_4^V$ cannot simply be inherited from $Q_4$ without defining the kernel inside all $17$ dimensions of $K_4^V$.

2. **Unsubstantiated $V_{2, 8}$-factoring claim for $\widetilde{\Phi}_4$ (Section 3, item 3).**
   * Direct symbolic pullback evaluation confirms that $M_{e_0, f_0}^T(\widetilde{\Phi}_4) - (-1)^{e_0 + f_0}\widetilde{\Phi}_4 \pmod{16}$ vanishes on $\ker(A_{2, 16} \to A_{2, 8})$ and thus factors through $A_{2, 8}$, but the proposal asserts without proof or explicit expression in $\mathcal{O}_{2, 8}$ that the remainder factors through the smaller quotient $V_{2, 8}$ (i.e., vanishes on $\mathcal{B}_{2, 8}$).

3. **Redundancy of surviving HNF rows as coordinates for $V_{b, p^k}$ at $k \ge 3$ (Section 2).**
   * The dual-HNF algorithm description states that *"The surviving rows directly coordinate $V_{b, p^k} \cong A_{b, p^k} / \mathcal{B}_{b, p^k}$."* Independent computation shows that for $k \ge 3$ the surviving HNF rows form an overcomplete generating set with nontrivial $\mathbb{Z}/p^k\mathbb{Z}$-linear relations rather than minimal direct-sum coordinates: at $(2, 8)$, there are $14$ surviving HNF rows (individual orders summing to $35$ bits) versus $12$ Smith Normal Form invariant factors ($29$ bits); at $(2, 16)$, $20$ surviving HNF rows ($57$ bits) versus $17$ SNF invariant factors ($46$ bits).

4. **Overstatement of "exact spectral invariance" from sparse eigensolvers and omitted block-triangular reduction (Section 2).**
   * Claiming that *"direct sparse eigenvalue computation verifies exact spectral invariance"* for $\rho(2, 4) = \rho(2, 2)$ and $\rho(3, 9) = \rho(3, 3)$ overstates what floating-point Arnoldi/Lanczos solvers establish (default-tolerance `eigs` on the full reducible $A_{\mathrm{trans}}(2, 4)$ differs in the 8th decimal place due to the repeated dominant eigenvalue across two SCCs of sizes $3{,}264$ and $34$); no exact algebraic proof or characteristic-polynomial verification is provided for $(2, 4)$ or $(3, 9)$. Furthermore, the text omits noting that the surjection $V_{p, p^k} \twoheadrightarrow V_{p, p^{k-1}}$ makes $A_{\mathrm{trans}}(p, p^k)$ block-triangular, reducing spectral invariance to $\max_{2 \le j \le k} \rho(A_{\mathrm{trans}}|_{K_j^V \setminus \{0\}}) \le \rho(p, p)$.

5. **Erroneous parenthetical equivalence in the OEIS A328078 root claim and unbridged cell-to-facet equivalence (Section 2).**
   * Section 2 describes $\rho(2, 2) \approx 3.849376920744$ as *"the square of the reciprocal of the smallest-modulus root (equivalently, the dominant root of the reciprocal polynomial)"* of $1 - x - 2x^2 + 2x^3 - 4x^4 + 4x^6 - 4x^7$. The dominant root of the reciprocal polynomial is $\approx 1.9619829053$, whose *square* is $\approx 3.849376920744$; the parenthetical erroneously equates the root with its square. In addition, no formal bridge is established between non-bubble *cell* counts in $V_{2, 2}$ and merged rectangular *facet* counts in Conant's gasket (OEIS A328078).

6. **Mischaracterization of Rowland & Yassawi (2015, 2017) (Section 4).**
   * Section 4 characterizes Rowland & Yassawi (2015, 2017) as constructing *"1D least-significant-digit-first profinite automata ... for diagonals of rational functions over $\mathbb{Z}_p$."* This conflates the two papers: Rowland & Yassawi (2015) construct *finite* LSD-first automata modulo $p^\alpha$ for diagonals of rational functions, whereas Rowland & Yassawi (2017, *Profinite automata*) explicitly use *most-significant-digit-first* (direct reading) profinite automata for general algebraic and cocycle sequences.

7. **Incomplete analytical proof and provenance overstatement for the $\mathrm{Ext}^1_R$ obstruction over $R = \mathbb{Z}, \mathbb{Z}_2$ (Sections 4–5).**
   * Section 5 lists the $\mathrm{Ext}^1_R$ obstruction for $R = \mathbb{Z}, \mathbb{Z}_2$ under *"Analytically proved here,"* whereas Section 4 justifies $2$-torsion in $\mathcal{F}_R / \mathcal{O}_{2, R}$ solely by pointing to the order-$2$ summands computationally observed in $\mathcal{O}_{2, 4}$. Those summands directly witness only $2$-torsion in the mod-$4$ quotient $\mathcal{F}_{\mathbb{Z}}/(\mathcal{O}_{2, \mathbb{Z}} + 4\mathcal{F}_{\mathbb{Z}})$, not in $\mathcal{F}_R / \mathcal{O}_{2, R}$ itself (though the nonvanishing of $\mathrm{Ext}^1_R$ is true by comparing the infinite rank of $\mathcal{O}_{2, \mathbb{Z}}$ with $\dim_{\mathbb{F}_2} \mathcal{O}_{2, 2} = 6$).

8. **Logical gap in Conjecture 1's lower bound $\mu(b, 8) > 0$ and unstated provenance of $\mu(6, 8) \approx 0.5164453617$ (Section 5).**
   * Conjecture 1 states that $\mu(b, 4) = 1$ together with reachability of $(0, 1)$ in $Q_3(b)$ yields $\mu(b, 8) \in (0, 1)$. By Theorem 4, those hypotheses imply $\mu(b, 8) < 1$ but do not imply $\mu(b, 8) > 0$, which additionally requires reachability of $(0, 0)$ and basin separation ($\mathrm{basin}(B_3(b)) = \ker \Phi_3$, deferred to Conjecture 2). Additionally, the 10-digit prediction $\mu(6, 8) \approx 0.5164453617$ is presented without stating how it was obtained or listing it in the provenance partition (though independent computation confirmed all 10 digits).

9. **Redundant falsification test for $(4, 8)$ and $(4, 32)$ in Conjecture 3 (Section 5).**
   * Section 5 proposes inductive kernel SCC checks on $K_k^V$ for $(4, 8)$ and $(4, 32)$ to test Conjecture 3, even though Section 3 already establishes $\mu(4, 32) = 1$ via the explicit annihilating word $w_4^5 = 0$ on $A_{4, 32}$ (which surjects onto $A_{4, 8}, V_{4, 32}, V_{4, 8}$ and already excludes any non-bubble closed SCC).

10. **Overstated universal absence of $K_k$ invariants in the Section 1 flowchart.**
    * The Mermaid flowchart's `No (k<=2, odd p, or 4|b)` branch states unconditionally (outside the `Conjecture:` parenthetical) `"No parity-freezing invariant on K_k"`, whereas Section 3 proves analytically only the vanishing of the single diagonal $P(2, 2)$ entry on $K_{2r+1}^A$ and checks $\dim = 0$ on a finite list of small $(b, p^k)$ pairs (up to $k = 4$ or $5$).

11. **Non-canonical description of the Corollary's $\mathrm{Ext}^1$ class ("along $P(2, 2)$") (Section 3).**
    * In the natural coordinate decomposition of $A_{b, 2^{k-1}}$, the extension class of $Q_k$ ($k \ge 4$) is supported on every $g \in \mathrm{supp}(\Phi_k)$ with $d_g < k - 1$ (symmetrically on both $P(2, 2)$ and $R(1, 2)$ for all $k \ge 4$), and is isolated *"along $P(2, 2)$"* only after applying the non-canonical basis change $[\widetilde{g}]$ from the proof.

12. **Omitted composition direction for annihilating words $w_3$ and $w_4$ (Section 3).**
    * Both $w_3 = (0,0),(1,2),(0,2),(1,0),(0,0)$ and $w_4 = (0,1),(3,1),(0,0)$ annihilate $A_{3, 27}$ and $A_{4, 32}$ only under left-to-right (chronological) application; right-to-left application fails ($w_3^3 \neq 0$, $w_4^5 \neq 0$), and the composition convention is omitted.

13. **External jet-level condition required to recover the brief's $(2, 8)$ mod-$2$ rule (Section 3, item 1).**
    * Collapsing $\Phi = 4(X^2 Y^2 P + X Y^2 R)$ on $2 V_{2, 4}$ to $4 X^2 Y^2 P$ requires imposing $X Y^2 R \equiv 0 \pmod 2$ (a total-order-$3$ jet absent from $V_{2, 4}$ since $w_R(1, 2) = 0$ at $k = 2$) by interpreting *"order at most $2$"* as per-axis order $\max(a, c) \le 2$.

14. **Localized notational, terminological, and scope-resolution limitations:**
    * *Undefined misnomer:* Theorems 1 and 2 refer to *"the free jet group $\mathcal{J}$"*; only $\mathcal{J}_m$ is defined, and the integral direct product $\mathbb{Z}^{\mathbb{N}^2 \times \{P, R\}}$ is a Baer–Specker group, not a free abelian group.
    * *Compressed expositions and wording slips:* Section 4 omits level subscripts on $\widehat{F}(x, y)$ and omits explicit verification of Cartier-section transpose duality for general non-fixed-point initial states; Theorem 3's parenthetical "$\pmod 8$" at $k = 5$ is scaled to $2^{w_P(2, 2)}$ rather than the ambient modulus $32$; Theorem 5A loosely states that *"every descendant of $C$ satisfies $C_k(\dots, 0) \equiv 0 \pmod L$ on the hyperplane $x_d = 0$"* (strictly, the *projections* of descendants onto $x_d = 0$) and uses single-$r$ shorthand for strong induction; Conjecture 2's heading states "$k \ge 5$" while its body states "$k \ge 3$".
    * *Parsimony and unresolved $(2, 16)$ / $m = 2^k$ anchor:* Section 4's $b$-Mahler/Cartier and $\mathrm{Ext}^1_R$ discussions function largely as structural reformulations rather than generating independent finite-level predictions beyond Theorems 1–5; and, as acknowledged in Section 5's giant-SCC boundary, the framework does not provide an exact state-lumping mechanism to resolve $\mu(2, 16)$ rationally or determine $\mu(2, 2^k)$ for $k \ge 4$.

## Individual Reviews

### Reason for Winning

The reference idea was consistently judged better than the competing proposals for the following reasons:

1. **Complete, Universal Proofs Instead of Sketches and Unverified Claims**
   - It provides full, valid, universal proofs for its core theorems: the closed-form subdivision coefficients $c_i(b, j, s, f_0)$; the $p \mid b$ and $p \mid (b-1)$ jet quotients (Theorems 1–2, including the sharp bubble-exclusion strip $0 \le q_0 < \lceil k/r' \rceil$ with an explicit general binomial witness); the universal $b \equiv 2 \pmod 4$ $\mathbb{F}_2$-obstruction tower and homological splitting dichotomy (Theorems 3–4 and Corollary for all $k \ge 3$); the finite-difference no-sinks identity for GD-IFS; and the general-$d$ cubical bifurcation (Theorems 5A–5B).
   - Competing proposals frequently relied on compressed proof sketches containing errors (such as false telescoping identities, inverted indices, or false nilpotency claims on $W_k$), truncated or omitted general-$d$ proofs, or claimed computational verifications that were false (such as claiming $\mathcal{B}_{2, 2^k} \twoheadrightarrow \mathcal{B}_{2, 2^{k-1}}$ was verified through $k \le 6$ when surjectivity fails at $k = 4, 5, 6$).

2. **Mathematical Discipline and Intellectual Honesty**
   - **$\mathbb{Z}_2$-lift obstruction:** It explicitly warns that diagonal sign oscillation on $P(2, 2)$ does not analytically rule out a $\mathbb{Z}_2$-lift at $k \ge 5$ due to potential off-diagonal cancellation, reporting the $\mathbb{Z}/2\mathbb{Z}$ coinvariant collapse strictly as a verified finite-level check for $k \le 6$. Competing ideas fell into the trap of claiming an invalid analytical impossibility proof.
   - **Profinite $\mathbb{Z}_p$-limits:** It cleanly separates empty finite-level $\mathbb{Z}_p$-bubbles (measure $0$ by $\mathbb{Z} \hookrightarrow \mathbb{Z}_p$ injectivity) from the monotone limit $\mu_\infty(b, p) = \lim_{k \to \infty} \mu(b, p^k)$ and honestly leaves $\mu_\infty(2, 2) = 0$ open, rather than conflating the two or making non-falsifiable asymptotic claims.
   - **Algebraic accuracy:** It avoids several recurring errors found in competing proposals, such as claiming $2$-torsion over $\mathbb{Z}_p$ for odd $p$, misattributing non-truncation when $p \nmid b(b-1)$ to multiplicative independence rather than $p$-adic units, or mishandling the $X Y^2 R$ term in the $(2, 8)$ mod-$2$ rule.

3. **Realistic Assessment of Computational Boundaries**
   - It explicitly diagnoses the giant-SCC LU fill-in barrier (over $90\%$ of reachable states in a single non-symmetric SCC and $<2\%$ observability compression at $b = 2$) and recognizes that exact $\mathbb{Q}$-solving on $Q_3(6)$ or $Q_4$ is intractable without a new nonlinear state-lumping theorem, proposing sparse iterative convergence for $\mu(6, 8)$ instead.
   - Competing ideas repeatedly proposed infeasible exact-rational multi-modular Wiedemann/CRT solves on $10^5$-state non-symmetric graphs (ignoring $\sim 10^5$-digit Hadamard bounds), unexecuted $V_{2, 8}$ solves, contradictory $O(2^k)$ rejection-sampling estimators, or astronomically intractable 3D kernel enumerations ($2^{107}$–$2^{189}$ states).

4. **Broader, Rigorous Cross-Disciplinary Scope**
   - Beyond the shared $p$-adic jet trichotomy and $\mu(2, 8) = 17/40$ resolution, it delivers verified, non-fragile bridges to:
     - **Fractal geometry:** proving no-sinks for $S_{\mathrm{trans}}$, deriving exact GD-IFS Hausdorff dimensions $\dim_H = \log_b \rho(A_{\mathrm{trans}})$, and matching $\rho(2, 2)$ to the dominant factor of OEIS A328078/A328080.
     - **$b$-Mahler equations and Cartier duality:** deriving factored $2 \times 2$ and $d \times d$ matrix $b$-Mahler systems and identifying $M_{e_0, f_0}^T$ with bivariate radix-$b$ Cartier section operators.
     - **Higher-dimensional ($d \ge 3$) cubical dynamics:** proving the $(d-1)$-bifurcation between all-crossings Model A (which collapses to $\mu = 1$ whenever $m \mid (d-1)$, even in the coprime regime, with verified counterexamples $(4, 2, 3)$ and $(3, 3, 2)$) and cyclic Model B (which retains unconditional persistence for all $d \ge 2$).

5. **Localized vs. Structural Flaws**
   - Although the reference idea contains a few localized slips—most notably writing an identically zero functional $8(X^2 Y^2 P + X Y^2 R)$ on $K_4^V$ right before the correct $\widetilde{\Phi}_4$, a 35-vs-37-bit mislabeling on an auxiliary $(2, 16)$ check, and some over-optimistic "tractable" labels for high-parameter falsification tests like $\rho(5, 25)$ and $K_4^V(3, 81)$—these are minor compared to the structural errors, false verifications, ill-defined formulas, and missing proofs in the competing proposals.

## How this idea was made

**Derived from:**

- p-Adic Jet Trichotomy and Coordinate-Aligned Quotients Explain Conant Gasket Bubble Shares (`encouraging-cinder-bluebird`): `cosci/run-1/high-potential/p-adic-jet-trichotomy-and-coordinate-aligned-quotients-expla-f1a5f0c3.md`
- Local Jet-Space Quotients and p-Adic Trichotomy Reveal Conant Gasket Bubble Shares (`vibrant-ink-herring`): `cosci/run-1/abandoned/local-jet-space-quotients-and-p-adic-trichotomy-reveal-conan-6f7c2f67.md`

**Ideas derived from this one:**

- Localizing Ray-Crossing Operators via P-Adic Jet Filtrations (`principled-ivy-harrier`): `cosci/run-1/high-potential/localizing-ray-crossing-operators-via-p-adic-jet-filtrations-07661568.md`
- Explain Conant Gasket Bubble Shares Using p-Adic Jet Trichotomy and Composite Coupling (`purposeful-azalea-osprey`): `cosci/run-1/abandoned/explain-conant-gasket-bubble-shares-using-p-adic-jet-trichot-6a3b5033.md`
- Analyze Conant Gaskets Using Local Jet Linearization and p-Adic Trichotomy (`quiet-chrome-gecko`): `cosci/run-1/high-potential/analyze-conant-gaskets-using-local-jet-linearization-and-p-a-7c434f8a.md`

## References
<!-- citation_style: ieee -->

[159] E. Rowland and R. Yassawi, [**Algebraic power series and their automatic complexity II: modulo prime powers**](https://arxiv.org/abs/2408.00750), *arxiv.org*, 2024.

[170] B. Adamczewski, A. Bostan, and X. Caruso, [**A sharper multivariate Christol's theorem with applications to diagonals and Hadamard products**](https://arxiv.org/abs/2306.02640), *arxiv.org*, 2023.

[175] E. Rowland and R. Yassawi, [**Automatic congruences for diagonals of rational functions**](https://arxiv.org/abs/1310.8635), *arxiv.org*, 2013. 10.5802/jtnb.901

[210] D. Alpay, D. Levanony, and A. Pinhas, [**Linear State space theory in the white noise space setting**](https://arxiv.org/abs/0911.2574), *arxiv.org*, 2009.

[277] E. Rowland and R. Yassawi, [**Profinite automata**](https://arxiv.org/abs/1403.7659), *arxiv.org*, 2014. 10.1016/j.aam.2016.11.005

[301] [**arXiv:2205.02915v1 \[math.LO\] 5 May 2022**](https://arxiv.org/pdf/2205.02915), *arxiv.org*.

[428] J. Evans, [**The Entropy and Hausdorff Dimension of self-similar sets**](https://arxiv.org/abs/2012.00177), *arxiv.org*, 2020.

[655] [**Multidimensional Automatic Sequences (Chapter 14) - Cambridge University Press & Assessment**](https://www.cambridge.org/core/books/automatic-sequences/multidimensional-automatic-sequences/546CC923C8A6D61F9C865CC54B74B035), *cambridge.org*.

