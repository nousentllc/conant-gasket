# p-Adic Jet Trichotomy and Composite Coupling Govern Conant Gasket Bubbles

**Goal:** Abstract & Intersectional Structure of the Conant Gasket
**Status:** HIGH POTENTIAL
**Review score:** 4.0 / 5
**Tournament record:** 6 won, 6 lost, 9 drawn of 21
**Generated on:** December 31, 2026

---

> ### Agent Insights
>
> The proposed mathematical framework offers a prime-power classification for the ray-crossing operator, supported by algebraic proofs and computational checks. However, certain analytical deductions concerning modular lifts require tighter validation, and verifying full dynamical reachability in larger composite regimes remains computationally demanding. While the finite-state reductions provide insight into fractal structures and automatic sequences, establishing exact asymptotic decay rates for higher modulus values involves unverified transition assumptions. Future work should prioritize refining these boundary estimates and testing broader cubical generalizations to confirm robustness across higher dimensions.

## Abstract

The proposed framework analyzes the $(b, m)$ ray-crossing operator by lifting cell edge-sums to an infinite jet space of iterated strict prefix sums and decomposing the $\mathbb{Z}$-linear dynamics via the Chinese Remainder Theorem into prime-power components $p^k \parallel m$ coupled along the diagonal of their product automaton. Depending on the divisibility of $b$ and $b-1$ by $p$, the dynamics fall into a $p$-adic trichotomy: a non-contracting bubble-free regime ($p \nmid b(b-1)$); a coprime contracting regime ($p \mid b-1$) forming a 2D $[b,b]$-automatic quotient $A'_{b,p^k}$ of cubic bit-length that remains bubble-free on framed pages; and a non-coprime contracting regime ($p \mid b$) yielding a minimal coordinate-aligned finite $p$-group quotient $A_{b,p^k}$ of quadratic bit-length whose bubble share is an exact rational absorption probability (further compressible via Pontryagin duality to the observable quotient $A_{b,p^k}/\mathcal{B}_{b,p^k}$). Focusing on $b \equiv 2 \pmod 4$, the framework shows that diagonal coefficient oscillation modulo $4$ precludes a $\mathbb{Z}_2$-valued conserved lift, while proving an infinite hierarchy of single-step $\mathbb{F}_2$-invariant functionals $\Phi_k$ on kernel layers $K_k$ that annihilate bubbles and form forward-invariant trapping hyperplanes via quotients $Q_k$ that split at $k=3$ and become non-split extensions for $k \ge 4$. These results fully resolve the $17/40$ share at $(2, 8)$ (including for arbitrary starting pictures), establish positive-measure trapping at $(6, 8)$ and unit share at $(3, 9)$, diagnose the computational bottleneck at $(2, 16)$, and motivate falsifiable conjectures regarding the exclusivity of trapping to $b \equiv 2 \pmod 4$, the asymptotic decay of $\mu(2, 2^k)$, and a $d$-dimensional cubical generalization.

## Attributes

| Attribute | Value |
|---|---|
| Mathematical Framework | p-adic Dynamics |
| Evidence Strength | 5 |
| Correctness | 4 |
| Novelty | 5 |
| Feasibility | 3 |

## Core Hypothesis and Innovations

### Structural Architecture: The \(p\)-Adic Jet Trichotomy and Composite Coupling

In the baseline planar construction (`co-scientist-brief.md`), each cell at level \(n\) records cumulative top-edge and left-edge sums \((P, R) \in (\mathbb{Z}/m\mathbb{Z})^2\) that evolve across one subdivision via two nonlocal strict prefix-sum operators \(X\) (horizontal) and \(Y\) (vertical). Because the update equations are \(\mathbb{Z}\)-linear, the Chinese Remainder Theorem decomposes the dynamics modulo \(m = \prod_{i=1}^s p_i^{k_i}\) into a direct product over prime-power factors \(p_i^{k_i} \parallel m\), and a cell is a bubble modulo \(m\) if and only if it is simultaneously a bubble modulo every \(p_i^{k_i}\).

Rather than tracking the full spatial grid, assign to each cell the infinite jet vector of all iterated strict prefix sums of \(P\) and \(R\). Applying iterated prefix sums to a subdivided grid expands every child jet as a finite integer linear combination of parent jets, with leading coefficients weighted by powers of \(b\) and \(B = b - 1\). For any prime-power modulus \(p^k\), the parameter space partitions into three algebraic regimes according to the divisibility of \(b\) and \(b - 1\) by \(p\):

```mermaid
flowchart TD
    A["Lift cell state to infinite jet space of prefix sums"] --> B{"Divisibility of b and b-1 by prime p"}
    B -->|"p divides b"| C["Powers of b contract p-adically"]
    C --> D["Quadratic precision profile: finite quotient A(b, p^k)"]
    D --> E["2D b-automatic; exact rational bubble share in [0, 1]"]
    B -->|"p divides b-1"| F["Powers of b-1 contract p-adically"]
    F --> G["Linear precision profile: finite quotient A'(b, p^k)"]
    G --> H["2D b-automatic; framed page stays bubble-free via SL(2, F_p)"]
    B -->|"p divides neither"| I["Both b and b-1 are p-adic units"]
    I --> J["No finite jet quotient closes; nonzero top edge prevents bubbles"]
```

Two of the three regimes are finite-state automatic, and only one is expansive:
- **Coprime non-contracting regime (\(p \nmid b(b - 1)\)).** Both \(b\) and \(B\) are \(p\)-adic units, so upward jet coupling never truncates. Assuming a bubble forces an infinite chain of vanishing vertical prefix sums, recovering the arbitrary-boundary no-bubble theorem of `co-scientist-brief.md`.
- **Coprime contracting regime (\(p \mid b - 1\)).** Because \(v_p(B) \ge 1\) while \(p \nmid b\), powers of \(B\) truncate the jet space along a linear precision boundary, yielding a finite abelian \(p\)-group tree automaton \(A'_{b, p^k}\) whose state bit-length grows cubically in \(k\). Despite this finite-state truncation and 2D \([b, b]\)-automaticity, every framed page remains completely bubble-free for all \(k \ge 1\): the canonical surjection \(A'_{b, p^k} \twoheadrightarrow A'_{b, p} \cong \mathbb{F}_p^2\) maps any bubble modulo \(p^k\) to a bubble modulo \(p\), where the child maps lie in \(\mathrm{SL}_2(\mathbb{F}_p)\) and preserve \((P, R) \not\equiv (0, 0) \pmod p\).
- **Non-coprime contracting regime (\(p \mid b\)).** Because \(v_p(b) \ge 1\) while \(p \nmid B\), powers of \(b\) truncate the jet space along a tighter quadratic precision boundary, yielding a finite abelian \(p\)-group quotient \(A_{b, p^k}\) whose bit-length grows quadratically in \(k\). Here bubbles can form, and their asymptotic Lebesgue measure \(\mu(b, p^k)\) is necessarily an exact rational number.

**Quantitative coupling for composite moduli.** For composite \(m = \prod_{i=1}^s p_i^{k_i}\), let \(E_i\) be the event that an i.i.d. uniform infinite child word \(\omega = ((e_1, f_1), (e_2, f_2), \dots)\) produces a bubble modulo \(p_i^{k_i}\). Then \(\mu(b, m) = \mathbb{P}(\bigcap_{i=1}^s E_i)\). Because the prime-power components share the *same* child indices \((e_n, f_n)\) on the diagonal of the product automaton, the events \(E_i\) are dynamically coupled rather than statistically independent, so \(\mu(b, m)\) need not equal \(\prod_i \mu(b, p_i^{k_i})\). Exactly three quantitative cases arise:
1. If any \(p_i \nmid b\), then \(\mu(b, p_i^{k_i}) = 0\) on framed pages, forcing \(\mu(b, m) = 0\).
2. If every \(p_i \mid b\) and \(\mu(b, p_j^{k_j}) = 1\) for all \(j \neq i_0\), then \(\mathbb{P}(E_j) = 1\) for all \(j \neq i_0\), so without any independence assumption \(\mu(b, m) = \mu(b, p_{i_0}^{k_{i_0}})\).
3. If two or more prime factors dividing \(b\) each have shares strictly in \((0, 1)\), \(\mu(b, m)\) remains an exact rational number governed by joint absorption on \(\prod_{i=1}^s A_{b, p_i^{k_i}}\), bounded unconditionally by the Fréchet inequalities \(\max\bigl(0, \sum_{i=1}^s \mu(b, p_i^{k_i}) - (s - 1)\bigr) \le \mu(b, m) \le \min_i \mu(b, p_i^{k_i})\).

---

### Exact Finite Jet Quotients: Closed-Form Coefficients and Universal Proofs

Let \(\mathcal{J}\) be the free abelian group on formal jet symbols \(\{X^a Y^c P,\; X^a Y^c R\}_{a, c \ge 0}\), abbreviated \(P(a, c)\) and \(R(a, c)\). Expanding the baseline recurrences from `co-scientist-brief.md` with \(B = b - 1\) and child indices \(0 \le e, f < b\) gives
\[
R' = R + B(XP) + eP, \qquad
P' = P + B(YR) + B^2(XYP) + eB(YP) + fR + fB(XP) + efP.
\]
Every term has the factorized form \(\alpha \binom{e}{s_x} \binom{f}{s_y} (X^{\delta_x} Y^{\delta_y} Q)\) with \(s_x, s_y \in \{0, 1\}\) and \((\delta_x, \delta_y) \in \{0, 1\}^2\). Because \(X\) and \(Y\) act on independent coordinates and commute, applying the 1D subdivision expansion along each axis yields an exact integer linear expansion of \((X^a Y^c P')(bp + e_0, bq + f_0)\) and \((X^a Y^c R')(bp + e_0, bq + f_0)\) in terms of parent jets \(P(u, v)\) and \(R(u, v)\) (\(0 \le u \le a\), \(0 \le v \le c\)) with axis-factorized coefficients \(c_u(b, a, s_x, e_0)\, c_v(b, c, s_y, f_0)\).

#### Closed-Form Subdivision Coefficients

For any row function \(F\) and \(G(bk + f) = \binom{f}{s} F(k)\) with \(s \in \{0, 1\}\), the strict prefix sum satisfies \((Y^j G)(bq + f_0) = \sum_{i=0}^j c_i(b, j, s, f_0) (Y^i F)(q)\). Applying the hockey-stick identity to the block contribution \(g_s(d) = \sum_{f=0}^{b-1} \binom{f}{s} \binom{bd + f_0 - f - 1}{j - 1}\) and expanding in the Newton basis \(\binom{d - 1}{i - 1}\) via forward differences yields exact closed forms for all \(j \ge 0\), \(0 \le i \le j\), and \(0 \le f_0 < b\) (with convention \(c_{-1} := 0\)):
\[
c_i(b, j, 0, f_0) = \sum_{t=0}^{i} (-1)^{i - t} \binom{i}{t} \binom{bt + f_0}{j}, \qquad
c_i(b, j, 1, f_0) = c_i(b, j + 1, 0, f_0) - b\, c_{i - 1}(b, j, 0, f_0).
\]
In particular, the block-\(q\) coefficient is \(c_0(b, j, s, f_0) = \binom{f_0}{j + s}\) for all \(j \ge 0, s \in \{0, 1\}\); the leading coefficients are \(c_j(b, j, 0, f_0) = b^j\) (\(j \ge 0\)) and \(c_j(b, j, 1, f_0) = \binom{b}{2} b^{j-1}\) (\(j \ge 1\), with \(c_0(b, 0, 1, f_0) = f_0\)); and the sub-leading \(s = 0\) coefficient is
\[
c_{j-1}(b, j, 0, f_0) = b^{j-1} f_0 + \binom{b}{2} b^{j-2}(j - 1) \qquad (j \ge 2), \qquad c_0(b, 1, 0, f_0) = f_0.
\]
*(Provenance: analytically derived from the hockey-stick identity and independently verified against direct iterated prefix-sum evaluation for \(b \in \{2, 3, 4, 5, 6\}\), \(s \in \{0, 1\}\), \(0 \le j \le 5\), and all \(0 \le f_0 < b\).)*

#### Theorem 1 (Coordinate-Aligned Jet Quotient for \(p \mid b\) — proved universally)

*Fix integers \(b \ge 2\), a prime \(p \mid b\) with \(r = v_p(b) \ge 1\), and \(k \ge 1\). Define the deficit functions \(d_P(a, c) = \binom{a}{2} + \binom{c}{2}\) and \(d_R(a, c) = \binom{a+1}{2} + \binom{c}{2}\), and precision profile*
\[
w_P(a, c) = \max\bigl(0,\; k - r\, d_P(a, c)\bigr), \qquad
w_R(a, c) = \max\bigl(0,\; k - r\, d_R(a, c)\bigr).
\]
*Then the finite abelian \(p\)-group*
\[
A_{b, p^k} \;=\; \bigoplus_{a, c \ge 0} \left(\mathbb{Z}/p^{w_P(a, c)}\mathbb{Z} \;\oplus\; \mathbb{Z}/p^{w_R(a, c)}\mathbb{Z}\right)
\]
*is closed under all \(b^2\) child maps, which descend to group endomorphisms \(M_{e, f}: A_{b, p^k} \to A_{b, p^k}\) determining \((P, R) \pmod{p^k}\) at all descendants. Moreover, \(A_{b, p^k}\) is the minimal coordinate-aligned quotient of \(\mathcal{J}\) determining \(P \pmod{p^k}\) at all descendants.*

**Proof.**
- *Closure.* Note \(d_P(a + 1, c) = d_R(a, c)\). Well-definedness of \(M_{e_0, f_0}\) requires \(v_p(C_{\mathrm{term}}) + w_Q(\alpha, \gamma) \ge w_{Q'}(a, c)\) for every constituent term mapping parent jet \(Q(\alpha, \gamma)\) to target jet \(Q'(a, c)\) with \(w_{Q'}(a, c) > 0\); a sufficient \(k\)-independent condition is \(v_p(C_{\mathrm{term}}) \ge r\bigl(d_Q(\alpha, \gamma) - d_{Q'}(a, c)\bigr)\). For all \(0 \le i \le j\),
  \[
  \binom{i + 1}{2} - \binom{j}{2} \;=\; \begin{cases} j & \text{if } i = j, \\ \le 0 & \text{if } i \le j - 1. \end{cases}
  \]
  Since \(v_p(c_j(b, j, 0, f_0)) = v_p(b^j) = r j\) and every \(c_i \in \mathbb{Z}\) has \(v_p(c_i) \ge 0\), it follows without any non-leading valuation estimates that
  \[
  v_p\bigl(c_i(b, j, 0, f_0)\bigr) \;\ge\; r\left(\binom{i + 1}{2} - \binom{j}{2}\right) \qquad \forall\, 0 \le i \le j,\; 0 \le f_0 < b. \tag{1}
  \]
  Inspecting all 10 constituent terms of \(R'(a, c)\) and \(P'(a, c)\) for \(0 \le u \le a\) and \(0 \le v \le c\): in \(R'(a, c)\), all three terms (\(R \to R(u, v)\), \(B(XP) \to P(u+1, v)\), \(eP \to P(u, v)\)) satisfy \(d_Q - d_R(a, c) \le 0\); in \(P'(a, c)\), \(P\) and \(efP\) satisfy \(d_Q - d_P(a, c) \le 0\), while \(fR\) and \(fB(XP)\) carry \(c_u(b, a, 0, e_0)\) with \(d_Q - d_P \le \binom{u+1}{2} - \binom{a}{2}\), \(eB(YP)\) carries \(c_v(b, c, 0, f_0)\) with \(d_Q - d_P \le \binom{v+1}{2} - \binom{c}{2}\), and \(B(YR)\) and \(B^2(XYP)\) carry \(c_u(b, a, 0, e_0) c_v(b, c, 0, f_0)\) with \(d_Q - d_P = \bigl(\binom{u+1}{2} - \binom{a}{2}\bigr) + \bigl(\binom{v+1}{2} - \binom{c}{2}\bigr)\). Applying (1) on one or both axes establishes closure universally.
- *Coordinate-aligned minimality.* Let \((\tilde{w}_P, \tilde{w}_R)\) define any closed coordinate-aligned quotient determining \(P \pmod{p^k}\), so \(\tilde{w}_P(0, 0) \ge k\). Using exclusively unique-source parent jets in \(P'\) (preventing cross-term cancellation):
  1. In \(X^a P'\) (\(a \ge 0\)), \(P(a + 1, 0)\) arises uniquely from \(fB(XP)\) with coefficient \(B b^a f_0\); setting \(f_0 = 1\) (valid since \(b \ge 2\)) forces \(\tilde{w}_P(a + 1, 0) \ge \tilde{w}_P(a, 0) - ra\), hence \(\tilde{w}_P(a, 0) \ge k - r\binom{a}{2}\) for all \(a \ge 0\).
  2. Symmetrically, in \(Y^c P'\) (\(c \ge 0\)), \(P(0, c + 1)\) arises uniquely from \(eB(YP)\) with coefficient \(B e_0 b^c\); setting \(e_0 = 1\) forces \(\tilde{w}_P(0, c) \ge k - r\binom{c}{2}\) for all \(c \ge 0\).
  3. In \(X^a Y^c P'\) for **all** \(a \ge 0, c \ge 0\) (including \(a = 0\) and \(c = 0\)), \(P(a + 1, c + 1)\) arises uniquely from \(B^2(XYP)\) with coefficient \(B^2 b^{a+c}\) of valuation \(r(a + c)\), giving \(\tilde{w}_P(a + 1, c + 1) \ge \tilde{w}_P(a, c) - r(a + c)\); induction on \(\min(a, c)\) from Steps 1–2 yields \(\tilde{w}_P(a, c) \ge k - r d_P(a, c)\) for all \(a, c \ge 0\).
  4. For \(R(a, 0)\) (\(a \ge 0\)), the unique source in \(X^a P'\) is \(fR\) with coefficient \(b^a f_0\); setting \(f_0 = 1\) forces \(\tilde{w}_R(a, 0) \ge \tilde{w}_P(a, 0) - ra \ge k - r\binom{a+1}{2}\). For \(R(a, c)\) with \(c \ge 1\), the unique source in \(X^a Y^{c-1} P'\) is \(B(YR)\) with coefficient \(B b^{a+c-1}\), forcing \(\tilde{w}_R(a, c) \ge \tilde{w}_P(a, c - 1) - r(a + c - 1) \ge k - r d_R(a, c)\). Taking \(\max(0, \cdot)\) proves \(\tilde{w}_Q \ge w_Q\). \(\blacksquare\)

#### Theorem 2 (Coordinate-Aligned Jet Quotient for \(p \mid (b - 1)\) — proved universally)

*Fix integers \(b \ge 2\), a prime \(p \mid (b - 1)\) with \(r' = v_p(b - 1) \ge 1\), and \(k \ge 1\). Define the linear-valuation profile*
\[
w'_P(a, c) \;=\; w'_R(a, c) \;=\; \max\bigl(0,\; k - r'(a + c)\bigr).
\]
*Then \(A'_{b, p^k} = \bigoplus_{a, c \ge 0} (\mathbb{Z}/p^{w'_P(a, c)}\mathbb{Z} \oplus \mathbb{Z}/p^{w'_R(a, c)}\mathbb{Z})\) is closed under all \(b^2\) child maps and is the minimal coordinate-aligned quotient of \(\mathcal{J}\) determining \(P \pmod{p^k}\) at all descendants.*

**Proof.** Every term in \(R'\) and \(P'\) shifting jet order by \((\delta_x, \delta_y) \in \{0, 1\}^2\) carries the explicit prefactor \(B^{\delta_x + \delta_y}\) of valuation \(r'(\delta_x + \delta_y)\), while \((u + \delta_x + v + \delta_y) - (a + c) \le \delta_x + \delta_y\) for all \(0 \le u \le a, 0 \le v \le c\), proving closure. For minimality, induct on \(a + c\) using only unique-source terms where \(b\) is a \(p\)-adic unit: \(\tilde{w}_P(0, 0) \ge k\) forces \(\tilde{w}_R(0, 0) \ge k\) via \(fR\) in \(P'(0, 0)\) at \(f_0 = 1\); along \(c = 0\), \(B(XP)\) in \(R'(a - 1, 0)\) gives \(\tilde{w}_P(a, 0) \ge \tilde{w}_R(a - 1, 0) - r'\) and \(fR\) in \(P'(a, 0)\) at \(f_0 = 1\) gives \(\tilde{w}_R(a, 0) \ge \tilde{w}_P(a, 0)\); symmetrically along \(a = 0\), \(B(YR)\) in \(P'(0, c - 1)\) gives \(\tilde{w}_R(0, c) \ge \tilde{w}_P(0, c - 1) - r'\) and \(eP\) in \(R'(0, c)\) at \(e_0 = 1\) gives \(\tilde{w}_P(0, c) \ge \tilde{w}_R(0, c)\); and for \(a, c \ge 1\), \(B(XP)\) in \(R'(a - 1, c)\) and \(B(YR)\) in \(P'(a, c - 1)\) each step precision down by \(r'\). \(\blacksquare\)

*(Provenance: both theorems are proved analytically above and additionally confirmed by direct BFS closure of exact integer subdivision matrices across 11 tuples in the \(p \mid b\) branch and 6 tuples in the \(p \mid (b - 1)\) branch, including \(|A'_{3, 4}| = 256\) with \(N'_2 = 6, \log_2 = 8\).)*

#### Scaling Laws, 2D Automaticity, and Profinite Structure

1. **Asymptotic state-space growth.** In the \(p \mid b\) branch, active jets fill the quarter-disk \(\binom{a}{2} + \binom{c}{2} < k/r\), so the active generator count satisfies \(N_k \sim \pi k / r\) and \(\log_p |A_{b, p^k}| \sim \frac{\pi}{2} k^2 / r\). In the \(p \mid (b - 1)\) branch, setting \(m = \lceil k / r' \rceil\), the active generator count is \(N'_k = m(m + 1) \sim k^2 / (r')^2\) and \(\log_p |A'_{b, p^k}| = m(m + 1)(k - \frac{2r'(m-1)}{3}) \sim k^3 / (3(r')^2)\)—one full power of \(k\) larger in both generator count and bit-length. In both branches, every canonical projection \(\pi_k: A_{b, p^k} \to A_{b, p^{k-1}}\) (resp. \(A'\)) has an elementary abelian kernel \(K_k \cong \mathbb{F}_p^{N_k}\) because \(w(k)\) drops by \(1\) on every active generator when \(k \mapsto k - 1\).
2. **2D \([b, b]\)-automaticity and prolongability.** On both \(A_{b, p^k}\) and \(A'_{b, p^k}\), the framed root \(s_0 = (P = 1, R = 1, \text{all higher jets } 0)\) satisfies the leading-zero invariance (prolongability) condition \(M_{0, 0}(s_0) = s_0\), because \(R'(0, 0) = R + B(XP) = 1\), \(P'(0, 0) = P + B(YR) + B^2(XYP) = 1\), and every higher jet of \(s_0\) vanishes at \((e_0, f_0) = (0, 0)\). Consequently, the level-\(n\) edge-sum arrays \((P, R) \pmod{p^k}\) from a framed page form a single consistent infinite 2D \([b, b]\)-automatic sequence—characterized equivalently by finite \([b, b]\)-kernels and 2D uniform morphisms (extending Eilenberg 1974 and Cobham 1972 to higher dimensions via Salon 1986, 1987 [cite: 498, 506, 647] and Allouche and Shallit 2003, Chapter 14 [cite: 648]; established prior art). For arbitrary initial states failing \(M_{0, 0}(s_0) = s_0\), the automaton generates a level-indexed family of finite-state tree outputs.
3. **Exact rationality of bubble shares.** A cell is locally blank modulo \(p^k\) when \(\Omega(x) := (P(0, 0),\, T_0(0, 0)) = (P(0, 0),\, R(0, 0) + B P(1, 0)) \equiv (0, 0) \pmod{p^k}\). The **bubble subgroup** \(\mathcal{B}_{b, p^k} \le A_{b, p^k}\) is the maximal subgroup inside \(\ker \Omega\) invariant under all \(b^2\) endomorphisms \(M_{e, f}\). On the finite reachable state set \(S \subseteq A_{b, p^k}\), the stochastic transition operator \(P_{\mathrm{MC}}\) acting on \(\mathbb{Q}^S\) by
   \[
   (P_{\mathrm{MC}} h)(x) \;=\; \frac{1}{b^2} \sum_{e, f = 0}^{b-1} h\bigl(M_{e, f}(x)\bigr)
   \]
   defines a finite-state Markov chain with rational transition probabilities (acting on functions over \(S\), not on the \(p\)-group \(A_{b, p^k}\) where \(1/b^2\) is undefined). Therefore, the asymptotic bubble coverage share \(\mu(b, p^k)\)—the absorption probability into \(\mathcal{B}_{b, p^k} \cap S\)—is necessarily an exact rational number.
4. **Profinite inverse limit and structural contrast with LSD-first profinite automata.** Because \(w_P, w_R \to \infty\) as \(k \to \infty\), the compatible surjections \(A_{b, p^{k+1}} \twoheadrightarrow A_{b, p^k}\) have an inverse limit \(\widehat{A}_{b, p} = \varprojlim_k A_{b, p^k}\) that as a compact topological abelian group is simply the countable product \(\prod_{a, c \ge 0} (\mathbb{Z}_p \oplus \mathbb{Z}_p)\); all nontrivial algebraic dynamics reside in the finite-level filtration \(\{A_{b, p^k}\}\) and the continuous endomorphisms \(\widehat{M}_{e, f}\). This provides a structural counterpart—not a direct theorem import—to the 1D profinite automata of Rowland and Yassawi [cite: 159, 524] (2015, *J. Théor. Nombres Bordeaux*; 2017, *Adv. Appl. Math.*, arXiv:1403.7659), which build on the prime-power congruence and \(p\)-automaticity results of Denef and Lipshitz (1987) for algebraic power series and diagonals of rational functions [cite: 175, 431, 432] over \(\mathbb{Z}_p\) (with the 2015 construction reading digits least-significant-digit-first and the 2017 profinite automata reading most-significant-digit-first [cite: 277]); here, the automaton is natively 2D, most-significant-digit-first (top-down), and linear on finite abelian \(p\)-groups.

---

### The \(b \equiv 2 \pmod 4\) Single-Step \(\mathbb{F}_2\)-Obstruction Tower and Non-Split Extensions

The finite quotient \(A_{b, p^k}\) and its elementary abelian kernel filtration \(K_k = \ker(A_{b, p^k} \to A_{b, p^{k-1}}) \cong \mathbb{F}_p^{N_k}\) reveal the exact algebraic mechanism behind the phase transition at \((2, 8)\), explain why no \(\mathbb{Z}_2\)-valued conserved lift exists, and uncover an infinite universal hierarchy of single-step \(\mathbb{F}_2\)-obstructions governing all bases \(b \equiv 2 \pmod 4\).

#### Why No Multi-Step \(\mathbb{Z}_2\)-Lift Exists: Exact Diagonal Oscillation

At \(b = 2\), the coordinate \(P(2, 2) = X^2 Y^2 P\) and its companion \(R(1, 2) = X Y^2 R\) (both having deficit \(d = 2\)) first switch on at \(k = 3\) (\(m = 8\)). Evaluating the exact diagonal coefficient of \(P(2, 2)\) in \(P'(2, 2)\) from the closed-form coefficients \(c_2(b, 2, 0, f_0) = b^2\), \(c_1(b, 2, 0, f_0) = b f_0 + \binom{b}{2}\), and \(c_2(b, 2, 1, f_0) = b\binom{b}{2}\) gives, for every \(b \ge 2\),
\[
P'(2, 2)[P(2, 2)] \;=\; b^4 + \Bigl(B\bigl(b e_0 + \tbinom{b}{2}\bigr) + b\tbinom{b}{2}\Bigr)\Bigl(B\bigl(b f_0 + \tbinom{b}{2}\bigr) + b\tbinom{b}{2}\Bigr).
\]
At \(b = 2\), this evaluates to \(25, 31, 31, 41\) for \((e_0, f_0) = (0, 0), (0, 1), (1, 0), (1, 1)\). For **every** \(b \equiv 2 \pmod 4\), \(b^4 \equiv 0 \pmod 4\), \(B \equiv 1 \pmod 4\), \(b \equiv 2 \pmod 4\), and \(\binom{b}{2}\) is odd, yielding the universal congruence
\[
P'(2, 2)[P(2, 2)] \;\equiv\; 1 + 2(e_0 + f_0) \pmod 4.
\]
Thus on any \(M_{e_0, f_0}\)-invariant subgroup where \(P(2, 2)\) has order at least \(4\) (such as \(\ker(A_{b, 2^k} \to A_{b, 4})\) for \(k \ge 4\)), the diagonal entry oscillates between \(+1\) and \(-1 \pmod 4\) according to the parity of \(e_0 + f_0\). This sign flip makes a common \(\mathbb{Z}/4\mathbb{Z}\)-valued (and hence any continuous \(\mathbb{Z}_2\)-valued) conserved functional lifting \(\Phi_3 \pmod 2\) algebraically impossible. Direct \(2\)-adic Smith Normal Form computation confirms that the coinvariants of \(\ker(A_{2, 2^k} \to A_{2, 4})\) under \(\{M_{e, f}\}\) collapse to \(\mathbb{Z}/2\mathbb{Z}\) (not \(\mathbb{Z}/2^{k-2}\mathbb{Z}\)) for every \(k \in \{3, 4, 5, 6\}\).

#### Theorem 3 (Universal Single-Step \(\mathbb{F}_2\)-Invariant Functional \(\Phi_k\) — proved for all \(b \equiv 2 \pmod 4\) and \(k \ge 3\))

*Fix any integer \(b \equiv 2 \pmod 4\) (so \(r = v_2(b) = 1\), \(B\) is odd, and \(\binom{b}{2}\) is odd) and any \(k \ge 3\). Equip \(K_k = \ker(A_{b, 2^k} \to A_{b, 2^{k-1}}) \cong \mathbb{F}_2^{N_k}\) with the canonical basis \(e_g = 2^{w_g(k) - 1}[g]\) over active generators \(g = (Q, a, c)\) (\(d_g < k\)), and write \(t(\alpha, \gamma) := e^*_{P(\alpha, \gamma)} + e^*_{R(\alpha - 1, \gamma)} \in K_k^*\) (the top-bit parity of \(X^{\alpha - 1} Y^\gamma T_0\)). Define the linear functional*
\[
\Phi_k \;=\; \sum_{\substack{a \ge 2,\; c \ge 2 \\ \binom{a}{2} + \binom{c}{2} < k}} t(a, c) \;\in\; K_k^*.
\]
*Then \(\Phi_k\) is a common left \(1\)-eigenvector of all \(b^2\) restricted endomorphisms \(M_{e_0, f_0}|_{K_k}\).*

**Proof.** Because \(w_g(k) - w_{g'}(k) = d_{g'} - d_g\) is independent of \(k\), every \(M_{e_0, f_0}|_{K_k}\) is the top-left principal submatrix (restricted to \(d_g < k\)) of a fixed infinite \(\mathbb{F}_2\)-matrix \(\mathcal{M}_{e_0, f_0}\) with entries \(\mathcal{M}_{e_0, f_0}(g', g) = \bigl(\mathrm{coeff}_{g', g} \cdot 2^{d_{g'} - d_g}\bigr) \bmod 2\), nonzero precisely when the closure bound of Theorem 1 is tight (\(v_2(\mathrm{coeff}_{g', g}) = d_g - d_{g'}\)). For every pair \(a \ge 2, c \ge 2\):
1. *Row \(R(a - 1, c)\) vanishes identically on \(K_k\):* all parent jets have \(d_g \le d_{R(a-1, c)}\), and at the sole equal-deficit index \((u, v) = (a - 1, c)\), the coefficients \(b^{a-1+c}\) and \(B b^{a-1+c}\) are even since \(a - 1 + c \ge 3\).
2. *Row \(P(a, c)\) receives nonzero entries solely from \(B(YR) + B^2(XYP)\):* for \(P\), \(efP\), \(fR\), \(fB(XP)\), and \(eB(YP)\), every equal-deficit or tight term carries \(b^{a+c}\), \(\binom{b}{2} b^{a-1}\), or \(\binom{b}{2} b^{c-1}\), all even because \(a, c \ge 2\). For \(B(YR)\) and \(B^2(XYP)\) (odd prefactors \(B \equiv B^2 \equiv 1 \pmod 2\)), tightness requires \(v_2(c_u(b, a, 0, e_0)) = \binom{u+1}{2} - \binom{a}{2}\) and \(v_2(c_v(b, c, 0, f_0)) = \binom{v+1}{2} - \binom{c}{2}\). Indices \(u \le a - 2\) make the right-hand side negative (impossible); \(u = a\) is always tight (\(v_2(b^a) = a\)); and at \(u = a - 1\), the formula \(c_{j-1}(b, j, 0, f_0) = b^{j-1} f_0 + \binom{b}{2} b^{j-2}(j - 1)\) is odd for \(b \equiv 2 \pmod 4\) **if and only if \(j = 2\)**. Thus, independently of \((e_0, f_0)\) and \(b \equiv 2 \pmod 4\), row \(P(a, c)\) maps:
   - \((2, 2) \mapsto t(2, 2) + t(2, 3) + t(3, 2) + t(3, 3)\);
   - \((2, c)\) (\(c \ge 3\)) \(\mapsto t(2, c + 1) + t(3, c + 1)\);
   - \((a, 2)\) (\(a \ge 3\)) \(\mapsto t(a + 1, 2) + t(a + 1, 3)\);
   - \((a, c)\) (\(a, c \ge 3\)) \(\mapsto t(a + 1, c + 1)\).
3. *Exact partition of \(\mathbb{Z}_{\ge 2} \times \mathbb{Z}_{\ge 2}\):* summing these four disjoint image sets over all \((a, c) \in \mathbb{Z}_{\ge 2} \times \mathbb{Z}_{\ge 2}\) hits every \((\alpha, \gamma) \in \mathbb{Z}_{\ge 2} \times \mathbb{Z}_{\ge 2}\) exactly once, and its unique preimage satisfies \(a \le \alpha, c \le \gamma\), hence \(d(a, c) \le d(\alpha, \gamma)\). Truncating to \(d < k\) preserves the bijection, proving \(\Phi_k \circ M_{e_0, f_0}|_{K_k} = \Phi_k\). \(\blacksquare\)

**Exact deformation schedule across \(k\).** For \(k = 3, 4\), only \((2, 2)\) satisfies \(\binom{a}{2} + \binom{c}{2} < k\), so \(\Phi_3 = \Phi_4 = t(2, 2)\) (supported on \(X^2 Y^2 P\) and \(X Y^2 R\)). At \(k = 5\) (\(m = 32\)), the pairs \((2, 3)\) and \((3, 2)\) (deficit \(4 < 5\)) enter \(K_5\), so the bare two-term functional \(X^2 Y^2 P + X Y^2 R\) fails invariance on \(K_5\) by the exact four order-5 terms \(4(X^3 Y^2 P + X^2 Y^3 P + X^2 Y^2 R + X Y^3 R) \pmod 8\), and adding \(t(2, 3) + t(3, 2)\) restores exact invariance. Similarly, \((3, 3)\) enters at \(k = 7\), and \((2, 4), (4, 2)\) enter at \(k = 8\). *(Provenance: invariance of \(\Phi_k\) is proved analytically above for all \(b \equiv 2 \pmod 4\) and \(k \ge 3\); uniqueness, i.e., \(\dim = 1\) for the common \(1\)-eigenspace on \(K_k\), is verified computationally for \(b = 2\) across \(k = 3, \dots, 13\) and for \(b = 6, 10\) across \(k = 3, 4, 5\), while an analytical proof of uniqueness remains open.)*

#### Theorem 4 (Universal Bubble Annihilation and Trapping Hyperplane — proved for all \(b \equiv 2 \pmod 4\) and \(k \ge 3\))

*For every \(b \equiv 2 \pmod 4\) and every \(k \ge 3\), \(\Phi_k\) vanishes identically on the kernel bubble subspace \(B_k := \mathcal{B}_{b, 2^k} \cap K_k\). Consequently, the affine hyperplane \(\{\Phi_k = 1\} \subset K_k\) of size \(2^{N_k - 1}\) is unconditionally a forward-invariant trapping set disjoint from \(\mathcal{B}_{b, 2^k}\).*

**Proof.** Let \(\mathrm{obs}_k \subseteq K_k^*\) be the minimal subspace containing the local blankness forms \(\{e^*_{P(0, 0)},\, t(1, 0)\}\) and invariant under \(M_{e_0, f_0}^*\) for all \(0 \le e_0, f_0 < b\); by finite-dimensional duality over \(\mathbb{F}_2\), \(B_k = \mathrm{obs}_k^\perp\), so \(\Phi_k(B_k) = 0 \iff \Phi_k \in \mathrm{obs}_k\). Evaluating rows of \(\mathcal{M}_{e_0, f_0}\) at \((e_0, f_0) \in \{(0, 0), (0, 1)\}\) from the closed-form coefficients for any \(b \equiv 2 \pmod 4\) yields:
- \(M_{0, 0}^*(e^*_{P(0, 0)}) = e^*_{P(0, 0)} + t(1, 1)\), so \(t(1, 1) = (M_{0, 0}^* + I)(e^*_{P(0, 0)}) \in \mathrm{obs}_k\);
- \(M_{0, 1}^*(e^*_{R(0, 1)}) = t(1, 0)\) and \(M_{0, 1}^*(e^*_{P(1, 1)}) = e^*_{P(1, 2)} + t(2, 2)\) (after mod-2 cancellation of \(efP\) with \(v = 0\) of \(eB(YP)\), and of \(fR + fB(XP)\) with \(v = 0\) of \(B(YR) + B^2(XYP)\)), so \(u := M_{0, 1}^*(t(1, 1)) + t(1, 0) = e^*_{P(1, 2)} + t(2, 2) \in \mathrm{obs}_k\);
- for all \(c \ge 2\) (dropping terms with deficit \(\ge k\)),
  \[
  M_{0, 1}^*(e^*_{P(1, 2)}) = e^*_{P(1, 2)} + e^*_{P(1, 3)} + t(2, 2) + t(2, 3), \qquad
  M_{0, 1}^*(e^*_{P(1, c)}) = e^*_{P(1, c + 1)} + t(2, c + 1) \;\; (c \ge 3).
  \]
Set \(L := M_{0, 1}^*\). By Theorem 3, \(W_k = \mathrm{span}\{t(a, c) : a, c \ge 2, d < k\}\) decomposes as \(\mathbb{F}_2 \Phi_k \oplus W_k'\), where \(W_k' = \mathrm{span}\{t(a, c) \in W_k : (a, c) \neq (2, 2)\}\) is \(L\)-invariant and nilpotent (strictly increasing \(a + c\)); likewise \(U_k = \mathrm{span}\{e^*_{P(1, c)} : c \ge 3, d < k\} \oplus W_k'\) is \(L\)-invariant and nilpotent. Writing \(u = \Psi_k + r_k + t(2, 2)\) with \(\Psi_k = \sum_{c \ge 2, \binom{c}{2} < k} e^*_{P(1, c)}\) and \(r_k \in U_k\), the \(e^*_{P(1, c)}\) terms telescope in \((L + I)(\Psi_k) = \sum_{c \ge 2, 1 + \binom{c}{2} < k} t(2, c) \in W_k\) (whose \(t(2, 2)\)-coefficient is \(1\)), while \((L + I)(r_k + t(2, 2)) \in U_k\). Applying \(L^m\) for any \(m \ge \max\{a + c - 3 : t(a, c) \in W_k\}\) annihilates \(U_k\) and projects \((L + I)(\Psi_k)\) onto \(\Phi_k\), giving
\[
(M_{0, 1}^*)^m (M_{0, 1}^* + I)(u) \;=\; \Phi_k \;\in\; \mathrm{obs}_k.
\]
Hence \(\Phi_k(B_k) = 0\), and since \(K_k\) and \(\{\Phi_k = 1\}\) are forward-invariant under all \(M_{e_0, f_0}\), no state in \(\{\Phi_k = 1\}\) ever reaches \(\mathcal{B}_{b, 2^k}\). \(\blacksquare\)

*(Provenance: proved analytically above for all \(b \equiv 2 \pmod 4, k \ge 3\), and independently checked computationally against exact integer matrices for \(b \in \{2, 6, 10\}\) and \(k = 3, \dots, 15\).)*

#### Corollary (Exact Quotient Extension Hierarchy and Splitting Dichotomy — proved universally)

*For every \(b \equiv 2 \pmod 4\) and every \(k \ge 3\), the hyperplane \(H_k := \ker(\Phi_k) \le K_k\) is \(M_{e_0, f_0}\)-invariant under all \(b^2\) child maps, so \(Q_k := A_{b, 2^k} / H_k\) is an exact group-homomorphic quotient of \(A_{b, 2^k}\) fitting into the short exact sequence*
\[
0 \longrightarrow K_k / H_k \cong \mathbb{F}_2 \longrightarrow Q_k \longrightarrow A_{b, 2^{k - 1}} \longrightarrow 0
\]
*with trivial child action on \(\mathbb{F}_2\). As an abstract abelian group,*
\[
Q_k \;\cong\; \left(\bigoplus_{g \neq P(2, 2)} \mathbb{Z}/2^{w_g(k - 1)}\mathbb{Z}\right) \;\oplus\; \mathbb{Z}/2^{k - 2}\mathbb{Z}.
\]
*Consequently:*
1. ***Universal \(k = 3\) splitting:*** *At \(k = 3\), \(w_P(2, 2) = 1\), so \(Q_3 \cong A_{b, 4} \times \mathbb{F}_2\) splits canonically for **all** \(b \equiv 2 \pmod 4\) (equivalently, \((\Phi_3' - \Phi_3) \pmod 2\) factors globally through \(A_{b, 4}\)).*
2. ***Universal \(k \ge 4\) non-splitting:*** *For **every** \(k \ge 4\), \(Q_k\) is a **non-split** abelian \(2\)-group extension representing the nonzero class in \(\mathrm{Ext}^1_{\mathbb{Z}}(\mathbb{Z}/2^{k-3}\mathbb{Z}, \mathbb{F}_2) \cong \mathbb{F}_2\) along \(P(2, 2)\), doubling its cyclic summand from \(\mathbb{Z}/2^{k-3}\mathbb{Z}\) to \(\mathbb{Z}/2^{k-2}\mathbb{Z}\). In particular, for \((2, 16)\), \(Q_4\) is a non-split extension of \(A_{2, 8}\) by \(\mathbb{F}_2\) (doubling \(P(2, 2)\) from \(\mathbb{Z}/2\mathbb{Z}\) to \(\mathbb{Z}/4\mathbb{Z}\)), not the direct product \(A_{2, 8} \times \mathbb{F}_2\).*

**Proof.** Among all \(g \in \mathrm{supp}(\Phi_k)\), the maximum precision is \(w_{\max} = w_P(2, 2) = k - 2\). Replacing each \([g]\) for \(g \in \mathrm{supp}(\Phi_k) \setminus \{P(2, 2)\}\) by the unimodular basis element \([\widetilde{g}] = [g] + 2^{w_{\max} - w_g(k)} [P(2, 2)]\) preserves its order \(2^{w_g(k)}\) and satisfies \(2^{w_g(k) - 1}[\widetilde{g}] = e_g + e_{P(2, 2)} \in H_k\). Quotienting by \(H_k\) halves the order of every generator except \([P(2, 2)]\), which retains order \(2^{k - 2}\) (since \(e_{P(2, 2)} = 2^{k - 3}[P(2, 2)] \notin H_k\)). For \(k \ge 4\), \(e_{P(2, 2)} \in 2 Q_k\) prevents any splitting homomorphism \(Q_k \to \mathbb{F}_2\). \(\blacksquare\)

#### Arithmetic Selection Rule Outside \(b \equiv 2 \pmod 4\)

For general \(b \ge 2\) and \(p \mid b\) with \(r = v_p(b)\), \(X^2 Y^2 P\) first activates at \(k = 2r + 1\), where its diagonal self-coupling modulo \(p\) on \(K_{2r+1}\) is \(B^2 c_1(b, 2, 0, e_0) c_1(b, 2, 0, f_0) \equiv B^2 \binom{b}{2}^2 \pmod p\). Because \(v_p(\binom{b}{2}) = r - \mathbf{1}_{p = 2}\), this self-coupling is nonzero modulo \(p\) **if and only if \(p = 2\) and \(r = 1\) (\(b \equiv 2 \pmod 4\))**. Direct linear-algebraic computation confirms that the space of common \(1\)-eigenvectors has dimension \(1\) on \(K_3\) for \((2, 8)\) and \((6, 8)\), and dimension \(0\) on \(K_2\) for \((3, 9)\) and \((5, 25)\), on \(K_3\) for \((3, 27)\), \((5, 125)\), and \((6, 27)\), on \(K_4\) for \((3, 81)\), on \(K_5\) for \((4, 32)\), and on \(K_2, K_3, K_4\) for \((4, 4), (4, 8), (4, 16)\).

---

### Non-Diagonal Observability Minimization and Verified Finite-Level Benchmarks

The quotient \(A_{b, p^k}\) is minimal only among *coordinate-aligned* quotients. Unlike linear realization theory over arbitrary commutative rings—where observability–controllability duality can fail because injective module maps need not remain injective modulo maximal ideals (Rouchaleau, Wyman, and Kalman 1972 [cite: 525, 649]; Brewer, Bunce, and Van Vleck 1986 [cite: 210, 529, 530]; established prior art)—exact observability minimization on the finite abelian \(p\)-group \(A_{b, p^k}\) is unconditionally solved by **Pontryagin duality**.

Two natural output maps exist:
- **Full edge-sum output \((P(0, 0), R(0, 0)) \pmod{p^k}\):** For odd primes \(b = p\) at \(k = 1\), \(\binom{p}{2} \equiv 0 \pmod p\) couples \(YR\) and \(XYP\) exclusively through \(YR + (p - 1)XYP\), leaving a 1-dimensional unobservable kernel \(\mathrm{span}\{e_{YR} + e_{XYP}\}\) and a 5-dimensional quotient of \(A_{p, p} \cong \mathbb{F}_p^6\).
- **Drawn-line / bubble output \(\Omega(x) = (P(0, 0),\, R(0, 0) + B P(1, 0)) \in (\mathbb{Z}/p^k\mathbb{Z})^2\):** Because new lines inside a cell have colours \(P\) and \(T_e = T_0 + eP\), two states produce identical drawn lines at all descendants if and only if their difference lies in the maximal \(M_{e, f}\)-invariant subgroup of \(\ker \Omega\)—which is **identically \(\mathcal{B}_{b, p^k}\)**. The minimal linear observable quotient for drawn-line and bubble dynamics is therefore canonically \(A_{b, p^k}^{\mathrm{obs}} = A_{b, p^k} / \mathcal{B}_{b, p^k}\).

**Dual-HNF pullback closure algorithm.** By Pontryagin duality, \(\mathcal{B}_{b, p^k}\) is the annihilator of the minimal \(M_{e, f}^*\)-invariant submodule \(C \le \mathrm{Hom}(A_{b, p^k}, \mathbb{Z}/p^k\mathbb{Z})\) generated by \(\Omega_1 = P(0, 0)\) and \(\Omega_2 = R(0, 0) + B P(1, 0)\). Representing each \(\phi \in \mathrm{Hom}(A_{b, p^k}, \mathbb{Z}/p^k\mathbb{Z})\) as a row vector \(c \in (\mathbb{Z}/p^k\mathbb{Z})^N\) satisfying \(p^{k - w_i} \mid c_i\): (1) initialize an integer row Hermite Normal Form (HNF) lattice \(L_0 \subseteq \mathbb{Z}^N\) from \(\{\Omega_1, \Omega_2\} \cup \{p^k e_1, \dots, p^k e_N\}\); (2) iteratively update \(L_{t+1}\) to the HNF of the basis rows of \(L_t\) together with all pullbacks \(r_i M_{e, f} \bmod p^k\) (\(r_{i, i} < p^k\), \(0 \le e, f < b\)); (3) terminate when \(\log_p |C_t| = Nk - \sum_{i=1}^N v_p(r_{i, i})\) stabilizes (2–4 iterations across all tested cases). The surviving rows \(r_i\) (\(r_{i, i} < p^k\)) directly coordinate \(A_{b, p^k}^{\mathrm{obs}}\) with \(0\) as the unique bubble state.

Executing this algorithm and enumerating reachable orbits from the framed root \(s_0\) yields the following verified invariants (with the \((2, 16)\) numerical share cited from `co-scientist-brief.md` and all other quantities directly computed):

| \((b, p^k)\) | \(r\) | \(N_k\) | \(\log_p \lvert A \rvert\) | \(\log_p \lvert \mathcal{B} \rvert\) | \(\log_p \lvert A/\mathcal{B} \rvert\) | Reachable in \(A\) | Reachable in \(A/\mathcal{B}\) | Trapping in \(A/\mathcal{B}\) | Bubble share |
| :--- | :---: | :---: | :---: | :---: | :---: | :---: | :---: | :---: | :---: |
| \((2, 2)\) | 1 | 6 | 6 | 0 | 6 | 35 | 35 | 0 | \(1\) |
| \((2, 4)\) | 1 | 13 | 19 | 2 | 17 | 3,503 | 3,444 | 0 | \(1\) |
| \((2, 8)\) | 1 | 15 | 34 | 5 | 29 | 743,748 | 739,032 | 33,071 | \(17/40\) |
| \((2, 16)\) | 1 | 22 | 56 | 10 | 46 | — | — | \(> 0\) | \(\approx 0.2138787\) (brief) |
| \((2, 32)\) | 1 | 26 | 82 | 17 | 65 | — | — | \(> 0\) | open |
| \((3, 3)\) | 1 | 6 | 6 | 2 | 4 | 113 | 65 | 0 | \(1\) |
| \((3, 9)\) | 1 | 13 | 19 | 5 | 14 | 46,943 | 25,909 | 0 | \(1\) |
| \((6, 4)\) | 1 | 13 | 19 | 2 | 17 | 54,016 | — | 0 (in \(A\)) | \(1\) |
| \((6, 8)\) | 1 | 15 | 34 | 5 | 29 | — | — | \(> 0\) (in \(Q_3\)) | \(\in (0, 1)\) (exact open) |
| \((4, 16)\) | 2 | 13 | 38 | 9 | 29 | — | — | — | open |

#### Verified Finite-Level Theorems and Diagnostic Findings

1. **Complete resolution of \((2, 8)\) — framed and arbitrary starting pictures.** For the framed root, the exact \(17/40\) share rests on four verified pillars: (i) all \(3{,}503\) reachable states of framed \(A_{2, 4}\) reach the unique reachable bubble state \(0 \in A_{2, 4}\) (bubble share \(1\)), forcing almost-sure entry into \(K_3\); (ii) exhaustive backward BFS over all \(32{,}768\) states of \(K_3\) confirms that \(\mathrm{basin}(B_3) = \ker \Phi_3\) (with \(|B_3| = 8\)); (iii) by the Corollary above, \(Q_3(2) = A_{2, 4} \times \mathbb{F}_2\) is an exact quotient with only \(7{,}006\) reachable states; and (iv) solving its sparse rational linear absorption system into \((0, 0)\) gives \(17/40 = 0.425\). Moreover, this mechanism extends to **every arbitrary starting picture** in \((2, 8)\): exhaustive backward BFS confirms that all \(64/64\) states of \(A_{2, 2}\) and all \(8{,}192/8{,}192\) states of \(K_2\) reach \(0 \in A_{2, 4}\), while \(\mathcal{B}_{2, 4} = \mathrm{span}_{\mathbb{F}_2}\{e_{R(1, 0)} + e_{P(2, 0)},\, e_{R(1, 1)} + e_{P(2, 1)}\}\) is annihilated in one step (\(M_{e, f}(b) = 0\) for all \(b \in \mathcal{B}_{2, 4}\) and all \(e, f\)). Hence every one of the \(524{,}288\) states of \(A_{2, 4}\) has a directed path to \(0\), so *every* starting picture in \((2, 8)\) enters \(K_3\) almost surely, and its exact bubble share is its absorption probability into \((0, 0)\) in \(A_{2, 4} \times \mathbb{F}_2\).
2. **Proof of positive-measure trapping in framed \((6, 8)\).** Exhaustive BFS on \(A_{6, 4}\) shows that all \(54{,}016\) reachable states from the framed root have directed paths to \(0\) (proving bubble share \(1\) for \((6, 4)\)). On \(K_3(6) \cong \mathbb{F}_2^{15}\), exhaustive backward BFS over all \(32{,}768\) states confirms \(\mathrm{basin}(B_3(6)) = \ker \Phi_3\) (with \(|B_3(6)| = 8\)). On the exact split quotient \(Q_3(6) = A_{6, 4} \times \mathbb{F}_2\), BFS from the framed root enumerates all \(108{,}032\) reachable states (maximum depth \(7\)) and reaches **both \((0, 0)\) and \((0, 1)\) at depth \(3\)**. Thus at least \(1/36^3 = 1/46{,}656\) of the unit square enters the trapping hyperplane \(\{\Phi_3 = 1\}\) by level \(3\), rigorously proving that framed \((6, 8)\) has a strictly positive-measure trapping set and an exact rational bubble share strictly inside \((0, 1)\). This confirms the first non-\(b = 2\) instance of the \(b \equiv 2 \pmod 4\) trapping mechanism.
3. **Completed non-trapping benchmark at \((3, 9)\).** On \(K_2 = \ker(A_{3, 9} \to A_{3, 3})\), the common \(1\)-eigenspace has dimension \(0\), and exhaustive BFS on \(A_{3, 9}/\mathcal{B}_{3, 9}\) (\(25{,}909\) reachable states) proves **\(0\) trapping states** and exact bubble share **\(1\)**.
4. **Honest diagnosis of observability compression and the \((2, 16)\) computational bottleneck.** Observability minimization compresses odd-prime bases (\(-42.5\%\) reachable states at \((3, 3)\), \(-44.8\%\) at \((3, 9)\)), but compresses reachable orbits at \(b = 2\) by less than \(2\%\) (\(-1.7\%\) at \((2, 4)\), \(-0.63\%\) at \((2, 8)\)) because the framed orbit visits cosets of \(\mathcal{B}\) almost distinctly. For \((2, 16)\), although Theorem 4 establishes \(\Phi_4(B_4) = 0\), direct checks confirm no trapping inside \(\ker(\Phi_4)\) on \(K_4 / B_4\), and the Corollary gives the exact non-split quotient \(Q_4\), computing the exact rational share \(q_4\) on \(Q_4\) involves up to \(\sim 1.48 \times 10^6\) reachable states (with giant non-symmetric sparse strongly connected components—already \(93.9\%\) of \(A_{2, 4}\) lies in a single SCC). Linear observability minimization alone does not make exact rational solving on \(Q_4\) lightweight, and explaining why \(q_4 \approx 0.2138787\) is close to \(\frac{1}{2} \cdot \frac{17}{40} = 0.2125\) still requires controlling the entry distribution of the \(2^1\)-bit of \(\Phi_4\) upon hitting \(K_4\), which remains unproved.

---

### Open Conjectures, Tractable Benchmarks, and Falsification Conditions

The proven results above leave four sharp, falsifiable open questions and concrete computational targets:

1. **Universal reachability of trapping in framed \((b, 8)\) for all \(b \equiv 2 \pmod 4\) (Conjecture).** Theorems 3–4 and the Corollary prove unconditionally that \(Q_3(b) = A_{b, 4} \times \mathbb{F}_2\) is an exact quotient and \(\{\Phi_3 = 1\} \subset K_3(b)\) is a forward-invariant trapping hyperplane for every \(b \equiv 2 \pmod 4\). What remains open for \(b \ge 10\) is reachability: we conjecture that for every \(b \equiv 2 \pmod 4\), framed \(A_{b, 4}\) has bubble share \(1\) and the framed root in \(Q_3(b)\) reaches \((0, 1)\), yielding \(\mu(b, 8) \in (0, 1)\).
   - *Falsification:* Finding any \(b \equiv 2 \pmod 4\) where every framed trajectory entering \(K_3(b)\) lands exclusively in \(\ker \Phi_3\).
   - *Immediate tractable benchmark:* Run a sparse iterative or multi-modular linear solver on the already-enumerated \(108{,}032\)-state, \(3.89 \times 10^6\)-edge graph of \(Q_3(6)\) to extract the exact rational value of \(\mu(6, 8)\), and check whether framed \((6, 3)\) has bubble share \(1\) (which by the CRT coupling rule would imply \(\mu(6, 24) = \mu(6, 8)\)).

2. **Exact kernel separation and asymptotic decay of \(\mu(2, 2^k)\) for \(k \ge 4\) (Conjecture).** While Theorems 3–4 prove \(\Phi_k(B_k) = 0\) and non-split quotients \(Q_k\) for all \(k \ge 3\), two questions remain open for \(k \ge 5\): (i) is \(\Phi_k\) the *unique* common \(1\)-eigenvector on \(K_k\) (verified through \(k = 13\) at \(b = 2\)) and is \(\mathrm{basin}(B_k) = \ker \Phi_k\) for all \(k \ge 5\); and (ii) how does \(\mu(2, 2^k)\) decay as \(k \to \infty\)? Because each step \(k - 1 \to k\) imposes a new single-step \(\mathbb{F}_2\)-obstruction \(\Phi_k = 0\) (and *not* a single \(\mathbb{Z}_2\)-valued functional), geometric decay \(\mu(2, 2^k) = \Theta(2^{-k})\) requires the conditional probability of entering \(\ker \Phi_k\) (given entry into \(K_k\)) to remain bounded away from \(0\) and \(1\)—a statistical property of the non-split extensions \(Q_k\) not forced by algebra alone (already at \(k = 3\), \(17/40 \neq 1/2\)).
   - *Falsification:* Finding a trapping state inside \(\ker \Phi_k \subset K_k\) at any \(k \ge 5\), or showing that conditional survival probabilities \(\mu(2, 2^k)/\mu(2, 2^{k-1})\) converge to \(0\) or \(1\).
   - *Computational benchmark:* Deploy a multi-modular sparse rational solver on \(Q_4\) (or discover a nonlinear automaton reduction beyond linear observability) to determine the exact rational value of \(\mu(2, 16) \approx 0.2138787\).

3. **Absence of trapping outside \(b \equiv 2 \pmod 4\) (Conjecture).** Because no common \(1\)-eigenvector exists on \(K_k\) in any tested case outside \(b \equiv 2 \pmod 4\) (and \((3, 3)\), \((3, 9)\) are already proved to have bubble share \(1\)), we conjecture that positive-measure trapping in prime-power \((b, p^k)\) gaskets with \(p \mid b\) occurs *exclusively* when \(p = 2\) and \(b \equiv 2 \pmod 4\), i.e., \(\mu(b, p^k) = 1\) for all odd primes \(p \mid b\) and all \(4 \mid b\).
   - *Falsification:* Discovering a positive-measure trapping set (for instance, a higher-dimensional forward-invariant subspace avoiding \(\mathcal{B}_{b, p^k}\) or a non-absorbing recurrent SCC in the reachable orbit) at any odd prime \(p \mid b\) or \(4 \mid b\).
   - *Tractable vs. intractable benchmarks:* Direct reachability and SCC checks are immediately feasible on \((4, 4)\), \((4, 8)\), \((5, 5)\), and \(A_{4, 16}/\mathcal{B}_{4, 16}\), whereas larger cases such as \((3, 27)\) (\(|A_{3, 27}| = 3^{34}\)) and \((4, 32)\) (\(|A_{4, 32}| = 2^{53}\)) exceed exhaustive BFS and require either Monte Carlo survival screening or further state-space reduction.

4. **Higher-dimensional \(p\)-adic jet generalization (Open Extension).** For the \(d\)-dimensional cubical generalization of the ray-crossing operator (adding \((b - 1)\) hyperplanes along each of \(d\) sequential axes with \(d\) cumulative edge-sum fields), the same axis-factorized binomial subdivision lemma produces a finite coordinate-aligned quotient \(A^{(d)}_{b, p^k}\) whenever \(p \mid b\) with deficit \(\sum_{i=1}^d \binom{a_i}{2}\) on the top field. The \(d\)-dimensional analog of \(X^2 Y^2 P\) is \(X_1^2 \cdots X_d^2 P\), which first activates at \(k = d r + 1\) with self-coupling proportional to \(\binom{b}{2}^d \pmod p\)—again surviving modulo \(p\) **if and only if \(p = 2\) and \(b \equiv 2 \pmod 4\)**. Testing whether the \(d = 3\), \((b, m) = (2, 16)\) cubical gasket exhibits an analogous \(\mathbb{F}_2\)-obstruction on \(K_4\) (shifting the first phase transition from \(m = 8\) in 2D to \(m = 16\) in 3D) provides a clean, directly computable higher-dimensional test of this framework.

## Evidence and Assessment

## Key Strengths

1. **Unified, Rigorous $p$-Adic Jet Trichotomy and Universal Minimal Quotients (Theorems 1–2):**
   The proposal recasts the nonlocal 2D $(b, m)$ ray-crossing operator (independently verified against direct geometric ray-crossing simulation for $b \in \{2, 3, 4, 5\}$ and $m \in \{2, 3, 4, 6, 8, 9\}$) into a clean prime-power trichotomy via CRT factorization and closed-form 1D binomial subdivision coefficients $c_i(b, j, s, f_0)$ (independently verified against direct strict prefix-sum evaluation through $b \le 7, j \le 8$). Theorems 1 and 2 are analytically sound and independently confirmed via exact BFS closure across 15 tuples in the $p \mid b$ branch and 14 tuples in the $p \mid (b - 1)$ branch:
   - For $p \mid b$, quadratic precision truncation yields the finite abelian $p$-group $A_{b, p^k}$ with $N_k \sim \pi k / r$ and $\log_p |A_{b, p^k}| \sim \frac{\pi}{2} k^2 / r$.
   - For $p \mid (b - 1)$, linear precision truncation yields $A'_{b, p^k}$ with $N'_k \sim k^2 / (r')^2$ and $\log_p |A'_{b, p^k}| \sim k^3 / (3(r')^2)$, while preserving framed bubble-freeness via the surjection $A'_{b, p^k} \twoheadrightarrow \mathbb{F}_p^2$ with $\mathrm{SL}_2(\mathbb{F}_p)$ action.
   - Leading-zero invariance $M_{0,0}(s_0) = s_0$ rigorously establishes 2D $[b, b]$-automaticity of framed pages in both contracting regimes, and finite-state Markov absorption on $\mathbb{Q}^S$ proves exact rationality of prime-power bubble shares $\mu(b, p^k)$ (and composite shares on $\prod_i A_{b, p_i^{k_i}}$).

2. **Novel $b \equiv 2 \pmod 4$ Single-Step $\mathbb{F}_2$-Obstruction Tower and Splitting Dichotomy (Theorems 3–4, Corollary):**
   This is a genuinely original structural discovery not transparent from the baseline recurrence:
   - The arithmetic selection rule $v_p(\binom{b}{2}) = r - \mathbf{1}_{p=2}$ isolates $p = 2, b \equiv 2 \pmod 4$ as the unique regime where the $X^2 Y^2 P$ diagonal self-coupling survives modulo $p$, and independent $\mathbb{F}_p$-nullspace checks confirmed all 12 reported common $1$-eigenspace dimensions across $(2, 8), (6, 8)$ ($\dim = 1$) and 10 non-$b \equiv 2 \pmod 4$ pairs ($\dim = 0$).
   - Theorem 3 proves invariance of $\Phi_k \in K_k^*$ for all $b \equiv 2 \pmod 4$ and $k \ge 3$ via an exact bijection on $\mathbb{Z}_{\ge 2}^2$ (explaining the exact deformation schedule at $k = 5, 7, 8, \dots$), and Theorem 4 proves universal bubble annihilation $\Phi_k(B_k) = 0$ via a sharp nilpotent-projection identity $(M_{0,1}^*)^m (M_{0,1}^* + I)(u) = \Phi_k$ (independently verified computationally for $b \in \{2, 6, 10\}$ and $k = 3, \dots, 15$).
   - The Corollary rigorously establishes the quotient extension hierarchy $0 \to \mathbb{F}_2 \to Q_k \to A_{b, 2^{k-1}} \to 0$ and the universal homological transition from canonical splitting at $k = 3$ ($Q_3 \cong A_{b, 4} \times \mathbb{F}_2$) to non-split $\mathrm{Ext}^1_{\mathbb{Z}}(\mathbb{Z}/2^{k-3}\mathbb{Z}, \mathbb{F}_2)$ extensions for all $k \ge 4$.

3. **Canonical Observability Minimization via Pontryagin Duality and Verified Finite-Level Benchmarks:**
   Identifying the unobservable kernel of the drawn-line output $\Omega = (P(0,0), R(0,0) + B P(1,0))$ with the bubble subgroup $\mathcal{B}_{b, p^k}$ and computing $A_{b, p^k}^{\mathrm{obs}} = A_{b, p^k} / \mathcal{B}_{b, p^k}$ via the Dual-HNF pullback closure algorithm is algebraically sound and independently verified across all 10 prime-power tuples in the benchmark table (reproducing every structural column $r, N_k, \log_p |A|, \log_p |\mathcal{B}|, \log_p |A/\mathcal{B}|$). Independent BFS and linear-algebra checks also confirmed:
   - The $(2, 8)$ absorption reduction on the $7{,}006$-state split quotient $Q_3(2)$ (including extension to arbitrary starting pictures via exhaustive backward BFS on $A_{2,2}$, $K_2$, and $K_3(2)$ and 1-step annihilation of $\mathcal{B}_{2, 4}$), corroborating the share $17/40 = 0.425$ to float64 precision ($8.33 \times 10^{-16}$; symbolic elimination over $\mathbb{Q}$ was not independently run).
   - The proof of positive-measure trapping in framed $(6, 8)$ on the $108{,}032$-state graph of $Q_3(6)$ (reaching both $(0, 0)$ and $(0, 1)$ at depth $3$, establishing the $\ge 1/46{,}656$ trapping bound) and the CRT-linked $(6, 3)$ benchmark ($\mu(6, 3) = 1 \implies \mu(6, 24) = \mu(6, 8)$).
   - Non-trapping ($\mu = 1$) benchmarks for $(2, 2)$, $(2, 4)$, $(3, 3)$, $(3, 9)$, $(6, 4)$, $(4, 4)$, $(4, 8)$, and $(5, 5)$, as well as $\mathrm{basin}(0) = \ker(\Phi_4)$ on $K_4 / B_4$ for $(2, 16)$.
   - *Explicitly unverified quantities:* The full-graph $(2, 8)$ reachability and trapping counts ($743{,}748$ in $A_{2,8}$; $739{,}032$ in $A_{2,8}/\mathcal{B}_{2,8}$; $33{,}071$ trapping in $A_{2,8}/\mathcal{B}_{2,8}$) were not independently re-enumerated; the exact rational value of $\mu(6, 8)$ on $Q_3(6)$ was not solved; and the numerical value $\mu(2, 16) \approx 0.2138787$ is cited from `co-scientist-brief.md` without independent verification.

4. **Disciplined Literature Grounding and Epistemic Separation:**
   The proposal accurately distinguishes proved universal theorems, computationally verified finite-level checks, open conjectures, and established primary literature (Cobham 1972; Eilenberg 1974; Salon 1986, 1987; Allouche & Shallit 2003, Ch. 14; Denef & Lipshitz 1987; Rowland & Yassawi 2015, 2017; Rouchaleau, Wyman, & Kalman 1972; Brewer, Bunce, & Van Vleck 1986), and candidly diagnoses the weak compression ($< 2\%$) of linear observability minimization at $b = 2$.

---

## Prioritized Issues

### [CRITICAL]
No critical flaws found.

---

### [MAJOR]

1. **Invalid Analytical Deduction from Diagonal Oscillation to the Impossibility of a $\mathbb{Z}/4\mathbb{Z}$- or Continuous $\mathbb{Z}_2$-Valued Conserved Lift:**
   While the exact formula for $P'(2, 2)[P(2, 2)]$ and its mod-$4$ congruence $1 + 2(e_0 + f_0) \pmod 4$ for $b \equiv 2 \pmod 4$ are correct, the deduction that this single diagonal oscillation makes a $\mathbb{Z}/4\mathbb{Z}$-valued (and hence any continuous $\mathbb{Z}_2$-valued) conserved lift of $\Phi_3 \pmod 2$ algebraically impossible is logically invalid. Independent computation of the full $P(2, 2)$ column of $M_{e_0, f_0}$ on $\ker(A_{b, 2^k} \to A_{b, 4})$ shows that at $k = 5$ (for both $b = 2$ and $b = 6$), the newly active higher-deficit generators $P(2, 3)$ and $P(3, 2)$ enter the $P(2, 2)$ column with entries $1$ at $(e_0, f_0) = (0, 0)$ (both), $(0, 1)$ ($P(3, 2)$), $(1, 0)$ ($P(2, 3)$), and $(1, 1)$ (neither). Setting $\psi(P(2, 3)) = \psi(P(3, 2)) = 2 \pmod 4$ cancels the $2(e_0 + f_0) \pmod 4$ diagonal shift identically on the $P(2, 2)$ column. Because a continuous $\mathbb{Z}_2$-valued functional reduced modulo $4$ only needs to factor through $\ker(A_{b, 2^k} \to A_{b, 4})$ for *some* finite $k \ge 4$, diagonal oscillation alone does not rule out lifts at $k \ge 5$ or continuous $\mathbb{Z}_2$-lifts; the impossibility is established only computationally via 2-adic Smith Normal Form for $b = 2, k \in \{3, 4, 5, 6\}$, not analytically.

2. **Omitted Reachability-to-$0$ Condition When Reducing $\mu(b, 2^k)$ to $Q_k$ for $k \ge 4$:**
   Reducing the exact bubble share $\mu(b, 2^k)$ on $A_{b, 2^k}$ to an absorption problem on the quotient $Q_k = A_{b, 2^k} / \ker(\Phi_k)$ requires not only $\mathrm{basin}(B_k) = \ker(\Phi_k)$ inside $K_k$, but also that every reachable state in $\mathcal{B}_{b, 2^{k-1}}$ has a directed path to $0 \in A_{b, 2^{k-1}}$, ensuring that trajectories entering $\pi_k^{-1}(\mathcal{B}_{b, 2^{k-1}})$ actually enter $K_k = \ker(A_{b, 2^k} \to A_{b, 2^{k-1}})$. The proposal verifies this condition for $\mathcal{B}_{2, 4}$ (via 1-step annihilation), but omits both the requirement and any proof for $k \ge 4$ when asserting that $Q_4$ governs the exact rational share $q_4$ of $(2, 16)$ (and similarly omits the sizes of $B_4$ and $K_4 / B_4$ when citing direct checks on $K_4 / B_4$). Independent Dual-HNF enumeration confirms that all $32/32$ elements of $\mathcal{B}_{2, 8}$ and all $1{,}024/1{,}024$ elements of $\mathcal{B}_{2, 16}$ do reach $0$ in at most $1$ step, so this is an omitted proof obligation rather than a factual failure at $k = 4, 5$, but it remains unproved for general $k \ge 4$.

3. **Limited Structural and Computational Leverage on $(2, 16)$, General $m = 2^k$ Shares, and Dynamical Reachability:**
   While the linear jet quotients $A_{b, 2^k}$ and kernel invariants $\Phi_k, Q_k$ prove rationality of $\mu(b, p^k)$ and algebraic existence of trapping hyperplanes, they do not control dynamical reachability of $\{\Phi_k = 1\}$ (left open for all $b \equiv 2 \pmod 4, b \ge 10$) or the entry distribution into $K_k$ governing conditional survival probabilities $\mu(2, 2^k) / \mu(2, 2^{k-1})$. Even at $(2, 8)$, $17/40$ is obtained via sparse linear-system inversion rather than an analytical derivation. Because linear observability minimization compresses $b = 2$ orbits by $< 2\%$ and $\log_2 |A_{2, 2^k}| \sim \frac{\pi}{2} k^2$, exact rational computation on $Q_4$ ($\sim 1.49 \times 10^6$ states, $\sim 5.9 \times 10^6$ edges, giant non-symmetric SCC) faces severe multi-modular Krylov/Wiedemann scaling with no a priori denominator height bound, while $Q_5$ ($\log_2 |A_{2, 32}/\mathcal{B}_{2, 32}| = 65$) and exhaustive backward BFS on $K_k / B_k$ (scaling as $2^{N_k - \log_2 |B_k|}$) become computationally intractable for $k \ge 5$ and $k \approx 8\text{--}9$ respectively.

4. **Overstated Tractability of the Proposed $Q_3(6)$ Exact Rational Solve and $A_{4, 16}/\mathcal{B}_{4, 16}$ Full Reachability Benchmarks:**
   - The proposal describes running a "sparse iterative or multi-modular linear solver on the already-enumerated $108{,}032$-state, $3.89 \times 10^6$-edge graph of $Q_3(6)$ to extract the exact rational value of $\mu(6, 8)$" as an "immediate tractable benchmark." Floating-point iterative solvers cannot certify an exact rational value without a known denominator bound, whereas exact multi-modular Wiedemann on an out-degree-$36$, non-symmetric SCC requires $\sim 8.4 \times 10^{11}$ modular operations per prime ($\sim 2.1 \times 10^{11}$ if halved via the $\mathbb{F}_2$ involution) multiplied by an unknown number of primes determined by the rational height of $\mu(6, 8)$.
   - The proposal groups $A_{4, 16}/\mathcal{B}_{4, 16}$ with $(4, 4)$, $(4, 8)$, and $(5, 5)$ as "immediately feasible" for direct reachability and SCC checks. Independent BFS confirms $(4, 4)$ ($1{,}044$ states), $(4, 8)$ ($45{,}212$ states), and $(5, 5)$ ($2{,}065$ states) are small, whereas $A_{4, 16}/\mathcal{B}_{4, 16}$ (ambient size $2^{29}$, out-degree $16$) grows to $50{,}086$ states at depth $4$ and exceeds $300{,}000$ states partway through depth $5$, risking $10^7\text{--}10^8$ states and $> 10^8$ edges.

---

### [MINOR]

1. **Under-Specified $d$-Dimensional Cubical Generalization (Open Extension 4):**
   Open Extension 4 describes the $d$-dimensional operator only verbally ("adding $(b - 1)$ hyperplanes along each of $d$ sequential axes with $d$ cumulative edge-sum fields"), omitting explicit update recurrences, lower-field deficits, and exact self-coupling coefficients. Independent 3D verification shows that two natural interpretations—crossing all $d - 1$ other hyperplane families versus cyclic single-axis crossing—coincide at $d = 2$ but diverge for $d \ge 3$, yielding different generator counts at $(2, 16)$ ($N_4 = 82$ vs. $117$), different lower-field deficits, and different $1$-eigenvector supports (though both do confirm the predicted shift of the first $1$-eigenvector to $K_4$). Referring to "cumulative edge-sum fields" in $d \ge 3$ is also a minor terminological slip for codimension-$1$ facets.

2. **Underdeveloped Dynamical Analysis of the $p \mid (b - 1)$ Branch:**
   While Theorem 2 establishes the cubic-bit-length finite quotient $A'_{b, p^k}$ and 2D $[b, b]$-automaticity for $p \mid (b - 1)$, no new dynamical or bubble-coverage results are extracted from $A'_{b, p^k}$: on framed pages, the no-bubble argument reduces directly to the $\mathrm{SL}_2(\mathbb{F}_p)$ argument already present in `co-scientist-brief.md`, and non-framed starting pictures (where bubbles can form in this regime) are neither analyzed nor benchmarked.

3. **Incomplete Logical Implication and Falsification Condition in Conjecture 1:**
   Conjecture 1 states that framed $A_{b, 4}$ having bubble share $1$ together with the framed root in $Q_3(b)$ reaching $(0, 1)$ "yield[s] $\mu(b, 8) \in (0, 1)$." Reaching $(0, 1)$ guarantees only $\mu(b, 8) < 1$; establishing $\mu(b, 8) > 0$ additionally requires reaching a bubble state (or reaching $(0, 0)$ in $Q_3(b)$ with the reached state in $\ker \Phi_3$ lying in $\mathrm{basin}(B_3(b))$, verified only for $b \in \{2, 6\}$). Correspondingly, the stated falsification condition tests only the $\mu(b, 8) < 1$ half of the conjecture.

4. **Imprecise Characterization of $\Theta(2^{-k})$ Decay in Conjecture 2:**
   Conjecture 2 states that $\mu(2, 2^k) = \Theta(2^{-k})$ requires the conditional survival probabilities $p_k := \mu(2, 2^k)/\mu(2, 2^{k-1})$ to remain bounded away from $0$ and $1$, and sets $p_k \to 0$ or $1$ as its falsification condition. Having $0 < c_1 \le p_k \le c_2 < 1$ implies only generic exponential bounds $C_1 c_1^k \le \mu(2, 2^k) \le C_2 c_2^k$, not $\Theta(2^{-k})$ (which requires $\sum_{j=3}^k \log(2 p_j)$ to stay bounded; e.g., $p_k \to \rho \in (0, 1) \setminus \{1/2\}$ violates $\Theta(2^{-k})$ while remaining bounded away from $0$ and $1$). Conversely, $\mu(2, 2^k) = \Theta(2^{-k})$ does not strictly imply $\limsup p_k < 1$.

5. **Incorrect Maximum BFS Depth Reported for $Q_3(6)$:**
   The proposal reports that BFS from the framed root on $Q_3(6)$ has "maximum depth $7$" while using $0$-indexed depths in the same sentence ("reaches both $(0, 0)$ and $(0, 1)$ at depth $3$"). Independent first-principles BFS gives the exact $0$-indexed depth histogram `[(0, 1), (1, 29), (2, 684), (3, 12799), (4, 59635), (5, 33915), (6, 969)]` (summing to $108{,}032$), so the true maximum depth is $6$ (with $7$ distinct depths $0, \dots, 6$). This does not affect the trapping proof or the $1/46{,}656$ lower bound.

6. **Subheading Contradiction on Rowland & Yassawi Profinite Automata Digit Order:**
   The bold subheading *"Profinite inverse limit and structural contrast with LSD-first profinite automata"* contradicts both the body text of the same paragraph and the cited primary literature: Rowland and Yassawi (2017) define their *profinite automata* in most-significant-digit-first reading (contrasting with their 2015 LSD-first finite automata).

7. **Localized Notational, Rounding, and Phrasing Slips:**
   - *Parent-jet index range:* The text preceding Theorem 1 states that $(X^a Y^c P')$ and $(X^a Y^c R')$ expand in terms of parent jets $P(u, v), R(u, v)$ with $0 \le u \le a, 0 \le v \le c$, omitting the shifts $(\delta_x, \delta_y) \in \{0, 1\}^2$ that reach $a + 1$ and $c + 1$ (the proofs of Theorems 1 and 2 use the correct shifted indices).
   - *Arbitrary starting pictures in $(2, 8)$:* Stating that for every starting picture in $(2, 8)$, "its exact bubble share is its absorption probability into $(0, 0)$ in $A_{2, 4} \times \mathbb{F}_2$" treats a level-$n_0$ starting grid as a single state rather than the cell-wise average of absorption probabilities over its $2^{2n_0}$ initial cell states.
   - *Rounding and scope imprecisions:* The $2$-to-$1$ upper bound on reachable states of $Q_4$ from the claimed $743{,}748$ reachable states of $A_{2, 8}$ is $2 \times 743{,}748 = 1{,}487{,}496 \approx 1.49 \times 10^6$, not $\sim 1.48 \times 10^6$; saying "$93.9\%$ of $A_{2, 4}$ lies in a single SCC" refers specifically to the $3{,}503$-state framed reachable subgraph ($3{,}288/3{,}503 = 93.86\%$), not the $524{,}288$-state group $A_{2, 4}$; and calling all four terms of $4(X^3 Y^2 P + X^2 Y^3 P + X^2 Y^2 R + X Y^3 R)$ "order-5" is imprecise because $X^2 Y^2 R$ and $X Y^3 R$ have prefix-sum order $4$.

## Individual Reviews

### Reason for Winning

The reference idea was considered superior to the competing proposals primarily for its **universal analytical rigor, mathematical hygiene, and factual reliability**, even when compared against broader or more ambitious frameworks:

1. **Universal, Complete Analytical Proofs of Core Theorems**
   - The reference idea provides full, universal analytical proofs for its central structural results rather than relying on finite-level observations or heuristic extrapolations:
     - Exact closed-form 1D binomial subdivision coefficients $c_i(b, j, s, f_0)$.
     - Universal closure and coordinate-aligned minimality of the finite abelian $p$-group quotients $A_{b, p^k}$ (Theorem 1, $p \mid b$, quadratic precision profile) and $A'_{b, p^k}$ (Theorem 2, $p \mid b-1$, linear precision profile).
     - The entire infinite tower of single-step $\mathbb{F}_2$-invariant functionals $\Phi_k$ for all $b \equiv 2 \pmod 4$ and all $k \ge 3$ (Theorem 3, proved via an exact partition of $\mathbb{Z}_{\ge 2}^2$).
     - Universal bubble annihilation $\Phi_k(B_k) = 0$ and forward-invariant trapping hyperplanes (Theorem 4, via nilpotent projection).
     - The universal $\mathrm{Ext}^1_{\mathbb{Z}}$ splitting-to-non-splitting dichotomy for $Q_k$ between $k = 3$ and $k \ge 4$ (Corollary).
   - By contrast, competing proposals frequently left $A_{b, p^k}$ closure supported only by finite BFS checks, left the $b \equiv 2 \pmod 4$ selection rule justified by a single diagonal entry, left general-$k$ $\Phi_k$ invariance ($k \ge 5$) as open conjectures, or omitted load-bearing proofs (such as $\Phi_k(B_k) = 0$) while still labeling them as analytically proved.

2. **Superior Mathematical Hygiene and Avoidance of Refuted Claims**
   - The reference idea cleanly separates the coordinate-aligned universal quotient $A_{b, p^k}$ from its Pontryagin-dual observability minimization $A_{b, p^k}/\mathcal{B}_{b, p^k}$ (via Dual-HNF), and explicitly distinguishes proved theorems from finite-level computations and open conjectures.
   - Competing ideas repeatedly introduced mathematically false or self-contradictory claims when extrapolating past $m = 8$, including:
     - Conjecturing that $\Phi$ lifts to a continuous $\mathbb{Z}_2$-valued conserved functional or that $(2, 16)$ lives on the direct product $A_{2, 8} \times \mathbb{F}_2$ (both refuted, as $Q_4$ is a non-split extension and bare $\Phi$ fails at $k = 5$).
     - Falsely claiming surjectivity of $\mathcal{B}_{2, 2^k} \twoheadrightarrow \mathcal{B}_{2, 2^{k-1}}$ through $k \le 6$ (which fails at $k = 4, 5, 6$).
     - Presenting refuted proofs of the $(2, 8)$ mod-$2$ rule, sign errors in $\Phi$ at $(2, 16)$, identically zero formulas on $K_4^V$, false spectral-radius explanations for $(2, 2)/(2, 4)$, refuted $(3, 5)$ matrix-ring benchmarks, and false global spectral-gap claims.
     - Conflating ambient $A_{b, p^k}$ with minimal observable quotients $V_{b, p^k}$ or exponent-$8$ kernels with their mod-$2$ reductions.

3. **Executed, Verified Benchmarks Beyond $(2, 8)$**
   - Beyond resolving $(2, 8)$ ($\mu = 17/40$) for both framed and arbitrary starting pictures, the reference idea rigorously proves positive-measure trapping in framed $(6, 8)$ ($\ge 1/46{,}656$ via $Q_3(6)$)—establishing the first non-$b = 2$ instance of the $b \equiv 2 \pmod 4$ mechanism—and completes the non-trapping benchmark at $(3, 9)$ ($\mu = 1$). Several competing proposals left $(6, 8)$ as an unexecuted prediction.

4. **Candid Diagnosis of the $(2, 16)$ Bottleneck**
   - The reference idea honestly diagnoses why linear observability minimization compresses $b = 2$ reachable orbits by less than $2\%$, leaving $Q_4$ with $\sim 1.48 \times 10^6$ states in a giant non-symmetric SCC and leaving $\mu(2, 16) \approx 0.2138787$ open. Competing ideas often claimed to bypass this bottleneck using undefined, unproved, or self-contradictory reduction schemes.

5. **Goal-Aligned Higher-Dimensional Prediction**
   - When compared against nearly identical frameworks, the reference idea offered a sharper, goal-aligned extension to $d \ge 3$ cubical grids—predicting that $X_1^2 \cdots X_d^2 P$ activates at $k = dr + 1$ and shifts the first $\mathbb{F}_2$-obstruction from $m = 8$ in 2D to $m = 16$ in 3D—alongside tractable small benchmarks such as $(4, 4)$ and $(5, 5)$.

## How this idea was made

**Derived from:**

- p-Adic Jet Trichotomy and Coordinate-Aligned Quotients Explain Conant Gasket Bubble Shares (`encouraging-cinder-bluebird`): `cosci/run-1/high-potential/p-adic-jet-trichotomy-and-coordinate-aligned-quotients-expla-f1a5f0c3.md`

**Ideas derived from this one:**

- Use Local Jet Spaces and p-Adic Filtrations to Analyze Ray-Crossing Dynamics (`courteous-snowy-wasp`): `cosci/run-1/high-potential/use-local-jet-spaces-and-p-adic-filtrations-to-analyze-ray-c-33906d6e.md`
- Alternating 1D Shears and p-Adic Jet Trichotomy Govern Conant Gasket Dynamics (`satisfied-diamond-albatross`): `cosci/run-1/high-potential/alternating-1d-shears-and-p-adic-jet-trichotomy-govern-conan-9a9e1533.md`

## References
<!-- citation_style: ieee -->

[159] E. Rowland and R. Yassawi, [**Algebraic power series and their automatic complexity II: modulo prime powers**](https://arxiv.org/abs/2408.00750), *arxiv.org*, 2024.

[175] E. Rowland and R. Yassawi, [**Automatic congruences for diagonals of rational functions**](https://arxiv.org/abs/1310.8635), *arxiv.org*, 2013. 10.5802/jtnb.901

[210] D. Alpay, D. Levanony, and A. Pinhas, [**Linear State space theory in the white noise space setting**](https://arxiv.org/abs/0911.2574), *arxiv.org*, 2009.

[277] E. Rowland and R. Yassawi, [**Profinite automata**](https://arxiv.org/abs/1403.7659), *arxiv.org*, 2014. 10.1016/j.aam.2016.11.005

[431] S. Yurkevich, [**Diagonal Representation of Algebraic Power Series: A Glimpse Behind the Scenes**](https://arxiv.org/abs/2010.14386), *arxiv.org*, 2020.

[432] A. Bostan, L. Dumont, and B. Salvy, [**Algebraic Diagonals and Walks**](https://arxiv.org/abs/1510.04080), *arxiv.org*, 2015. 10.1145/2755996.2756663

[498] E. Rowland and J. Shallit, [**Automatic sets of rational numbers**](https://arxiv.org/abs/1110.2382), *arxiv.org*, 2011. 10.1142/S0129054115500197

[506] R. J. Fokkink, C. Kraaikamp, and J. Shallit, [**Hankel Matrices for the Period-Doubling Sequence**](https://arxiv.org/abs/1511.06569), *arxiv.org*, 2015.

[524] [**Currently browsing: Items authored or edited by Reem Yassawi - Open Research Online**](https://oro.open.ac.uk/view/person/ry652.html), *open.ac.uk*.

[525] [**Algebraic Structure of Linear Dynamical Systems. III. Realization Theory Over a Commutative Ring - PubMed**](https://pubmed.ncbi.nlm.nih.gov/16592029/), *nih.gov*.

[529] D. Alpay and G. Salomon, [**Non-commutative stochastic distributions and applications to linear   systems theory**](https://arxiv.org/abs/1209.4580), *arxiv.org*, 2012.

[530] [**Linear systems over commutative rings James W. Brewer, John W ...**](https://www.ebay.de/itm/128192987655), *ebay.de*.

[647] F. Durand and J. Leroy, [**Decidability of the isomorphism and the factorization between minimal substitution subshifts**](https://arxiv.org/abs/1806.04891), *arxiv.org*, 2018.

[648] [**Automatic Sequences - Cambridge University Press & Assessment**](https://www.cambridge.org/core/books/automatic-sequences/B092437A099192BA22DE4CF638142558), *cambridge.org*.

[649] [**Docworks PDF 600 dpi - Centrum Wiskunde & Informatica**](https://ir.cwi.nl/pub/12984/12984D.pdf), *cwi.nl*.

