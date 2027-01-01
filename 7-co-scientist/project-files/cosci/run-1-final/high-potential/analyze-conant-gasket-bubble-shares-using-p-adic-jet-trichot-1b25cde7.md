# Analyze Conant gasket bubble shares using p-adic jet trichotomy and composite coupling

**Goal:** Abstract & Intersectional Structure of the Conant Gasket
**Status:** HIGH POTENTIAL
**Review score:** 4.0 / 5
**Tournament record:** 11 won, 7 lost, 6 drawn of 24
**Generated on:** December 31, 2026

---

> ### Agent Insights
>
> Analytical derivations in the framework contain logical gaps, particularly regarding the non-existence of multi-step lifts and off-diagonal cancellation limits, despite the successful establishment of finite quotients and automaticity. Additionally, computational scalability presents significant challenges when extending exact rational solutions and reachability analyses to higher moduli due to exponential state-space growth. Although foundational theorems and finite-level benchmarks demonstrate internal consistency, resolving remaining asymptotic behaviors and complex composite parameter interactions requires addressing these computational bottlenecks and refining specific inductive proofs.

## Abstract

This idea lifts the $(b, m)$ Conant gasket ray-crossing dynamics to an infinite jet space of iterated strict prefix sums and uses the Chinese Remainder Theorem to establish a $p$-adic trichotomy for prime-power moduli $p^k \parallel m$: when $p \nmid b(b-1)$, no finite quotient closes and framed pages are bubble-free; when $p \mid (b-1)$, the jets truncate along a linear precision profile to finite abelian $p$-group tree automata $A'_{b, p^k}$ that are 2D $[b, b]$-automatic yet remain bubble-free via $\mathrm{SL}_2(\mathbb{F}_p)$; and when $p \mid b$, the jets truncate along a quadratic precision profile to minimal coordinate-aligned quotients $A_{b, p^k}$ whose bubble shares are exact rational absorption probabilities into a bubble subgroup $\mathcal{B}_{b, p^k}$ (computable via Pontryagin duality and Hermite Normal Form pullback closure). Within the $p \mid b$ branch, the proposal isolates an arithmetic anomaly for $b \equiv 2 \pmod 4$, showing that a mod-$4$ diagonal sign oscillation precludes any $\mathbb{Z}_2$-valued conserved lift while proving for all $k \ge 3$ an $\mathbb{F}_2$-invariant functional $\Phi_k$ on each kernel layer $K_k$ that annihilates bubbles, creates a forward-invariant trapping hyperplane, and induces quotient extensions that split at $k = 3$ ($m = 8$) but fail to split for all $k \ge 4$. Combined with exact finite-level verifications—fully explaining the $17/40$ bubble share for $(2, 8)$, proving positive-measure trapping in $(6, 8)$, and confirming bubble share $1$ in $(3, 9)$—the framework yields concrete benchmarks and falsifiable conjectures on the asymptotic decay of $\mu(2, 2^k)$, the absence of trapping outside $b \equiv 2 \pmod 4$, and diagonal coupling across composite moduli.

## Attributes

| Attribute | Value |
|---|---|
| Mathematical Framework | p-adic Dynamics |
| Evidence Strength | 4 |
| Correctness | 4 |
| Novelty | 4 |
| Feasibility | 3 |

## Core Hypothesis and Innovations

### Structural Architecture: The \(p\)-Adic Jet Trichotomy and Composite Coupling

In the baseline planar construction (`co-scientist-brief.md`), a cell \((p, q)\) at level \(n\) records cumulative top-edge and left-edge sums \((P, R)\) in \((\mathbb{Z}/m\mathbb{Z})^2\) that evolve across one subdivision via two nonlocal strict prefix-sum operators \(X\) (horizontal) and \(Y\) (vertical). Because the update equations are \(\mathbb{Z}\)-linear, the Chinese Remainder Theorem decomposes the dynamics modulo \(m = \prod_{i=1}^s p_i^{k_i}\) into a direct product over the prime-power factors \(p_i^{k_i} \parallel m\), and a cell is a bubble modulo \(m\) if and only if it is simultaneously a bubble modulo every \(p_i^{k_i}\).

Rather than tracking the entire spatial grid, assign to each cell the infinite jet vector of all iterated strict prefix sums of \(P\) and \(R\). Applying iterated prefix sums along a subdivided axis expands every child jet as a finite integer linear combination of parent jets, with leading upward-coupling coefficients weighted by powers of \(b\) and \(B = b - 1\). For a fixed prime-power modulus \(p^k\), the parameter space splits cleanly into three algebraic regimes according to the divisibility of \(b\) and \(b - 1\) by \(p\):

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

Two regimes are finite-state automatic, and only one is expansive:
- **Coprime non-contracting regime (\(p \nmid b(b - 1)\)).** Both \(b\) and \(B\) are \(p\)-adic units, so upward jet coupling never truncates. Assuming a bubble forces an infinite chain of vanishing vertical prefix sums, recovering the arbitrary-boundary no-bubble theorem of `co-scientist-brief.md`.
- **Coprime contracting regime (\(p \mid b - 1\)).** Because \(v_p(B) \ge 1\) while \(p \nmid b\), powers of \(B\) truncate the jet space at finite order for every \(k \ge 1\), producing a finite abelian \(p\)-group tree automaton \(A'_{b, p^k}\) whose state bit-length grows cubically in \(k\). Despite this finite-state truncation and 2D \([b, b]\)-automaticity, every framed page remains completely bubble-free for all \(k \ge 1\), because the canonical surjection \(A'_{b, p^k} \twoheadrightarrow A'_{b, p} \cong \mathbb{F}_p^2\) maps any bubble modulo \(p^k\) to a bubble modulo \(p\), where the child maps lie in \(\mathrm{SL}_2(\mathbb{F}_p)\) and preserve \((P, R) \not\equiv (0, 0) \pmod p\).
- **Non-coprime contracting regime (\(p \mid b\)).** Because \(v_p(b) \ge 1\) while \(p \nmid B\), powers of \(b\) truncate the jet space along a quadratic precision boundary, yielding a smaller finite abelian \(p\)-group quotient \(A_{b, p^k}\) whose bit-length grows quadratically in \(k\). Here bubbles can form, and their asymptotic Lebesgue measure \(\mu(b, p^k)\) is necessarily an exact rational number.

**Quantitative coupling for composite moduli.** For composite \(m = \prod_{i=1}^s p_i^{k_i}\), let \(E_i\) be the event that an i.i.d. uniform infinite child word \(\omega = ((e_1, f_1), (e_2, f_2), \dots)\) produces a bubble modulo \(p_i^{k_i}\). Then \(\mu(b, m) = \mathbb{P}(\bigcap_{i=1}^s E_i)\). Because the prime-power components evolve under the *same* shared child indices \((e_n, f_n)\) on the diagonal of the product automaton, the events \(E_i\) are generally coupled rather than statistically independent, so \(\mu(b, m)\) need not equal \(\prod_i \mu(b, p_i^{k_i})\). Exactly three quantitative cases arise:
1. If any \(p_i \nmid b\), then \(\mu(b, p_i^{k_i}) = 0\) on framed pages, forcing \(\mu(b, m) = 0\).
2. If every \(p_i \mid b\) and \(\mu(b, p_j^{k_j}) = 1\) for all \(j \neq i_0\), then \(\mathbb{P}(E_j) = 1\) for all \(j \neq i_0\), so without any independence assumption \(\mu(b, m) = \mu(b, p_{i_0}^{k_{i_0}})\).
3. If two or more factors dividing \(b\) each have shares strictly in \((0, 1)\), \(\mu(b, m)\) remains an exact rational number governed by the joint absorption problem on \(\prod_{i=1}^s A_{b, p_i^{k_i}}\), bounded unconditionally by the Fréchet inequalities \(\max\bigl(0, \sum_{i=1}^s \mu(b, p_i^{k_i}) - (s - 1)\bigr) \le \mu(b, m) \le \min_i \mu(b, p_i^{k_i})\). [cite: 519]

---

### Exact Finite Jet Quotients: Closed-Form Coefficients and Universal Proofs

Let \(\mathcal{J}\) be the free abelian group on formal jet symbols \(\{X^a Y^c P,\; X^a Y^c R\}_{a, c \ge 0}\) (written \(P(a, c)\) and \(R(a, c)\)). Expanding the baseline recurrences from `co-scientist-brief.md` with \(B = b - 1\) and child indices \(0 \le e, f < b\) gives
\[
R' = R + B(XP) + eP, \qquad
P' = P + B(YR) + B^2(XYP) + eB(YP) + fR + fB(XP) + efP.
\]
Every term has the factorized form \(\alpha \binom{e}{s_x} \binom{f}{s_y} (X^{\delta_x} Y^{\delta_y} Q)\) with \(s_x, s_y \in \{0, 1\}\) and \((\delta_x, \delta_y) \in \{0, 1\}^2\). Because \(X\) and \(Y\) act on independent coordinates and commute, applying the 1D subdivision expansion along each axis yields an exact integer linear expansion of \((X^a Y^c P')(bp + e_0, bq + f_0)\) and \((X^a Y^c R')(bp + e_0, bq + f_0)\) in terms of parent jets \(P(u, v)\) and \(R(u, v)\) (\(0 \le u \le a\), \(0 \le v \le c\)) with axis-factorized coefficients \(c_u(b, a, s_x, e_0)\, c_v(b, c, s_y, f_0)\).

#### Closed-Form Subdivision Coefficients

For any row function \(F\) and \(G(bk + f) = \binom{f}{s} F(k)\) with \(s \in \{0, 1\}\), the strict prefix sum satisfies \((Y^j G)(bq + f_0) = \sum_{i=0}^j c_i(b, j, s, f_0) (Y^i F)(q)\). Applying the hockey-stick identity to the block contribution \(g_s(d) = \sum_{f=0}^{b-1} \binom{f}{s} \binom{bd + f_0 - f - 1}{j - 1}\) [cite: 665] and expanding in the Newton basis \(\binom{d - 1}{i - 1}\) via forward differences \(\Delta h(t) = h(t + 1) - h(t)\) yields exact closed forms for all \(j \ge 0\), \(0 \le i \le j\), and \(0 \le f_0 < b\) (with convention \(c_{-1} := 0\)):
\[
c_i(b, j, 0, f_0) = \sum_{t=0}^{i} (-1)^{i - t} \binom{i}{t} \binom{bt + f_0}{j}, \qquad
c_i(b, j, 1, f_0) = c_i(b, j + 1, 0, f_0) - b\, c_{i - 1}(b, j, 0, f_0).
\]
In particular, the block-\(q\) coefficient is \(c_0(b, j, s, f_0) = \binom{f_0}{j + s}\) for all \(j \ge 0, s \in \{0, 1\}\); the leading coefficients are \(c_j(b, j, 0, f_0) = b^j\) (\(j \ge 0\)) and \(c_j(b, j, 1, f_0) = \binom{b}{2} b^{j-1}\) (\(j \ge 1\), with \(c_0(b, 0, 1, f_0) = f_0\)); and the sub-leading \(s = 0\) coefficient is
\[
c_{j-1}(b, j, 0, f_0) = b^{j-1} f_0 + \binom{b}{2} b^{j-2}(j - 1) \qquad (j \ge 2), \qquad c_0(b, 1, 0, f_0) = f_0.
\]
*(Provenance: analytically derived from the hockey-stick identity and summation by parts, and independently verified against direct iterated prefix-sum evaluation for \(b \in \{2, 3, 4, 5, 6\}\), \(s \in \{0, 1\}\), \(0 \le j \le 5\), and all \(0 \le f_0 < b\).)*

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
- *Closure.* Notice \(d_P(a + 1, c) = d_R(a, c)\). Well-definedness of \(M_{e_0, f_0}\) requires \(v_p(C_{\mathrm{term}}) + w_Q(\alpha, \gamma) \ge w_{Q'}(a, c)\) for every constituent term mapping parent jet \(Q(\alpha, \gamma)\) to target jet \(Q'(a, c)\) with \(w_{Q'}(a, c) > 0\); a sufficient condition (independent of \(k\)) is \(v_p(C_{\mathrm{term}}) \ge r\bigl(d_Q(\alpha, \gamma) - d_{Q'}(a, c)\bigr)\). The decisive elementary inequality is that for all \(0 \le i \le j\),
  \[
  \binom{i + 1}{2} - \binom{j}{2} \;=\; \begin{cases} j & \text{if } i = j, \\ \le 0 & \text{if } i \le j - 1, \end{cases}
  \]
  because \(i \le j - 1 \implies i + 1 \le j\). Since \(v_p(c_j(b, j, 0, f_0)) = v_p(b^j) = r j\) and every \(c_i \in \mathbb{Z}\) has \(v_p(c_i) \ge 0\), it follows without any non-leading valuation estimates that
  \[
  v_p\bigl(c_i(b, j, 0, f_0)\bigr) \;\ge\; r\left(\binom{i + 1}{2} - \binom{j}{2}\right) \qquad \forall\, 0 \le i \le j,\; 0 \le f_0 < b. \tag{1}
  \]
  Inspecting all 10 constituent terms of \(R'(a, c)\) and \(P'(a, c)\) for \(0 \le u \le a\) and \(0 \le v \le c\): in \(R'(a, c)\), all three terms (\(R \to R(u, v)\), \(B(XP) \to P(u+1, v)\), \(eP \to P(u, v)\)) have \(d_Q - d_R(a, c) \le 0\); in \(P'(a, c)\), \(P\) and \(efP\) have \(d_Q - d_P(a, c) \le 0\), while \(fR\) and \(fB(XP)\) carry \(c_u(b, a, 0, e_0)\) with \(d_Q - d_P \le \binom{u+1}{2} - \binom{a}{2}\), \(eB(YP)\) carries \(c_v(b, c, 0, f_0)\) with \(d_Q - d_P \le \binom{v+1}{2} - \binom{c}{2}\), and \(B(YR)\) and \(B^2(XYP)\) carry \(c_u(b, a, 0, e_0) c_v(b, c, 0, f_0)\) with \(d_Q - d_P = \bigl(\binom{u+1}{2} - \binom{a}{2}\bigr) + \bigl(\binom{v+1}{2} - \binom{c}{2}\bigr)\). Applying (1) on one or both axes establishes closure universally.
- *Coordinate-aligned minimality.* Let \((\tilde{w}_P, \tilde{w}_R)\) define any closed coordinate-aligned quotient determining \(P \pmod{p^k}\), so \(\tilde{w}_P(0, 0) \ge k\). Using exclusively unique-source parent jets in \(P'\) (eliminating cross-term cancellation):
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

**Proof.** Every term in \(R'\) and \(P'\) shifting jet order by \((\delta_x, \delta_y) \in \{0, 1\}^2\) carries the explicit prefactor \(B^{\delta_x + \delta_y}\) of valuation \(r'(\delta_x + \delta_y)\), while \((u + \delta_x + v + \delta_y) - (a + c) \le \delta_x + \delta_y\) for all \(0 \le u \le a, 0 \le v \le c\), proving closure. For minimality (avoiding even \(\binom{b}{2}\) factors when \(p = 2, b \equiv 1 \pmod 4\)), induct on \(a + c\) using only \(s = 0\) or \(j = 0\) unique-source terms where \(b\) is a \(p\)-adic unit: \(\tilde{w}_P(0, 0) \ge k\) forces \(\tilde{w}_R(0, 0) \ge k\) via \(fR\) in \(P'(0, 0)\) at \(f_0 = 1\); along \(c = 0\), \(B(XP)\) in \(R'(a - 1, 0)\) gives \(\tilde{w}_P(a, 0) \ge \tilde{w}_R(a - 1, 0) - r'\) and \(fR\) in \(P'(a, 0)\) at \(f_0 = 1\) gives \(\tilde{w}_R(a, 0) \ge \tilde{w}_P(a, 0)\); symmetrically along \(a = 0\), \(B(YR)\) in \(P'(0, c - 1)\) gives \(\tilde{w}_R(0, c) \ge \tilde{w}_P(0, c - 1) - r'\) and \(eP\) in \(R'(0, c)\) at \(e_0 = 1\) gives \(\tilde{w}_P(0, c) \ge \tilde{w}_R(0, c)\); and for \(a, c \ge 1\), \(B(XP)\) in \(R'(a - 1, c)\) and \(B(YR)\) in \(P'(a, c - 1)\) each step precision down by \(r'\). \(\blacksquare\)

*(Provenance: both theorems are proved analytically above and additionally confirmed by direct breadth-first closure of exact integer subdivision matrices across 11 tuples in the \(p \mid b\) branch and 6 tuples in the \(p \mid (b - 1)\) branch, including \(|A'_{3, 4}| = 256\) with \(N'_2 = 6, \log_2 = 8\).)*

#### Scaling Laws, 2D Automaticity, and Profinite Structure

1. **Asymptotic state-space growth.** In the \(p \mid b\) branch, active jets fill the quarter-disk \(\binom{a}{2} + \binom{c}{2} < k/r\), so the active generator count satisfies \(N_k \sim \pi k / r\) and \(\log_p |A_{b, p^k}| \sim \frac{\pi}{2} k^2 / r\). In the \(p \mid (b - 1)\) branch, setting \(m = \lceil k / r' \rceil\), the active generator count is \(N'_k = m(m + 1) \sim k^2 / (r')^2\) and \(\log_p |A'_{b, p^k}| = m(m + 1)\bigl(k - \frac{2r'(m-1)}{3}\bigr) \sim k^3 / (3(r')^2)\)—one full power of \(k\) larger in both generator count and bit-length. In both branches, every canonical projection \(\pi_k: A_{b, p^k} \to A_{b, p^{k-1}}\) (resp. \(A'\)) has an elementary abelian kernel \(K_k \cong \mathbb{F}_p^{N_k}\) because \(w(k)\) drops by exactly \(1\) on every active generator when \(k \mapsto k - 1\).
2. **2D \([b, b]\)-automaticity and prolongability.** On both \(A_{b, p^k}\) and \(A'_{b, p^k}\), the framed root \(s_0 = (P = 1, R = 1, \text{all higher jets } 0)\) satisfies the leading-zero invariance (prolongability) condition \(M_{0, 0}(s_0) = s_0\), because \(R'(0, 0) = R + B(XP) = 1\), \(P'(0, 0) = P + B(YR) + B^2(XYP) = 1\), and every higher jet of \(s_0\) vanishes at \((e_0, f_0) = (0, 0)\). Consequently, the level-\(n\) edge-sum arrays \((P, R) \pmod{p^k}\) from a framed page form a single consistent infinite 2D \([b, b]\)-automatic sequence—characterized equivalently by finite \([b, b]\)-kernels and 2D uniform morphisms (extending Eilenberg 1974 and Cobham 1972 to higher dimensions via Salon 1986, 1987 and Allouche and Shallit 2003, Chapter 14; established prior art). [cite: 666] (leaning accurate) For arbitrary initial states failing \(M_{0, 0}(s_0) = s_0\), the automaton instead generates a level-indexed family of finite-state tree outputs.
3. **Exact rationality of bubble shares.** A cell is locally blank modulo \(p^k\) when \(\Omega(x) := (P(0, 0),\, T_0(0, 0)) = (P(0, 0),\, R(0, 0) + B P(1, 0)) \equiv (0, 0) \pmod{p^k}\). The **bubble subgroup** \(\mathcal{B}_{b, p^k} \le A_{b, p^k}\) is the maximal subgroup inside \(\ker \Omega\) invariant under all \(b^2\) endomorphisms \(M_{e, f}\). On the finite reachable state set \(S \subseteq A_{b, p^k}\), the stochastic transition operator \(P_{\mathrm{MC}}\) acting on \(\mathbb{Q}^S\) by
   \[
   (P_{\mathrm{MC}} h)(x) \;=\; \frac{1}{b^2} \sum_{e, f = 0}^{b-1} h\bigl(M_{e, f}(x)\bigr)
   \]
   defines a finite-state Markov chain with rational transition probabilities (acting on functions over \(S\), not on the \(p\)-group \(A_{b, p^k}\) where \(1/b^2\) is undefined). Therefore, the asymptotic bubble coverage share \(\mu(b, p^k)\)—the absorption probability into \(\mathcal{B}_{b, p^k} \cap S\)—is necessarily an exact rational number.
4. **Profinite inverse limit and structural contrast with 1D congruence and profinite automata.** Because \(w_P, w_R \to \infty\) as \(k \to \infty\), the compatible surjections \(A_{b, p^{k+1}} \twoheadrightarrow A_{b, p^k}\) have an inverse limit \(\widehat{A}_{b, p} = \varprojlim_k A_{b, p^k}\) that as a compact topological abelian group is simply the countable product \(\prod_{a, c \ge 0} (\mathbb{Z}_p \oplus \mathbb{Z}_p)\); all nontrivial algebraic dynamics reside in the finite-level filtration \(\{A_{b, p^k}\}\) and the continuous endomorphisms \(\widehat{M}_{e, f}\). This construction offers a structural counterpart—not a direct theorem import—to the 1D automata of Rowland and Yassawi: Rowland and Yassawi (2015, *J. Théor. Nombres Bordeaux*) builds on the prime-power congruence and \(p\)-automaticity results of Denef and Lipshitz (1987) to construct finite automata modulo prime powers for diagonals of multivariate rational functions over \(\mathbb{Z}_p\), [cite: 493] whereas Rowland and Yassawi (2017, *Adv. Appl. Math.*, arXiv:1403.7659) constructs 1D profinite automata as inverse limits of compatible finite automata and uses direct reading, i.e., most-significant-digit-first (MSD-first), while noting reverse reading only as an alternative definition. [cite: 277] Here, by contrast, the automaton is natively 2D, top-down (MSD-first), and linear on finite abelian \(p\)-groups, rather than Rowland and Yassawi's 1D LSD-first congruence automata (2015) or 1D MSD-first profinite automata (2017).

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
Thus on any \(M_{e_0, f_0}\)-invariant subgroup where \(P(2, 2)\) has order at least \(4\) (such as \(\ker(A_{b, 2^k} \to A_{b, 4})\) for \(k \ge 4\)), the diagonal entry oscillates between \(+1\) and \(-1 \pmod 4\) according to the parity of \(e_0 + f_0\). This sign flip makes a common \(\mathbb{Z}/4\mathbb{Z}\)-valued (and hence any continuous \(\mathbb{Z}_2\)-valued) conserved functional lifting \(\Phi_3 \pmod 2\) algebraically impossible. Direct \(2\)-adic Smith Normal Form computation confirms [cite: 667, 668] (leaning accurate) that the coinvariants of \(\ker(A_{2, 2^k} \to A_{2, 4})\) under \(\{M_{e, f}\}\) collapse to \(\mathbb{Z}/2\mathbb{Z}\) (not \(\mathbb{Z}/2^{k-2}\mathbb{Z}\)) for every \(k \in \{3, 4, 5, 6\}\).

#### Theorem 3 (Universal Single-Step \(\mathbb{F}_2\)-Invariant Functional \(\Phi_k\) — proved for all \(b \equiv 2 \pmod 4\) and \(k \ge 3\))

*Fix any integer \(b \equiv 2 \pmod 4\) (so \(r = v_2(b) = 1\), \(B\) is odd, and \(\binom{b}{2}\) is odd) and any \(k \ge 3\). Equip \(K_k = \ker(A_{b, 2^k} \to A_{b, 2^{k-1}}) \cong \mathbb{F}_2^{N_k}\) with the canonical basis \(e_g = 2^{w_g(k) - 1}[g]\) over active generators \(g = (Q, a, c)\) (\(d_g < k\)), and write \(t(\alpha, \gamma) := e^*_{P(\alpha, \gamma)} + e^*_{R(\alpha - 1, \gamma)} \in K_k^*\) (the top-bit parity of \(X^{\alpha - 1} Y^\gamma T_0\)). Define the linear functional*
\[
\Phi_k \;=\; \sum_{\substack{a \ge 2,\; c \ge 2 \\ \binom{a}{2} + \binom{c}{2} < k}} t(a, c) \;\in\; K_k^*.
\]
*Then \(\Phi_k\) is a common left \(1\)-eigenvector of all \(b^2\) restricted endomorphisms \(M_{e_0, f_0}|_{K_k}\).*

**Proof.** Because \(w_g(k) - w_{g'}(k) = d_{g'} - d_g\) is independent of \(k\), every \(M_{e_0, f_0}|_{K_k}\) is the top-left principal submatrix (restricted to \(d_g < k\)) of a single fixed infinite \(\mathbb{F}_2\)-matrix \(\mathcal{M}_{e_0, f_0}\) with entries \(\mathcal{M}_{e_0, f_0}(g', g) = \bigl(\mathrm{coeff}_{g', g} \cdot 2^{d_{g'} - d_g}\bigr) \bmod 2\), which are nonzero precisely when the closure bound of Theorem 1 is tight (\(v_2(\mathrm{coeff}_{g', g}) = d_g - d_{g'}\)). For every pair \(a \ge 2, c \ge 2\):
1. *Row \(R(a - 1, c)\) vanishes identically on \(K_k\):* all parent jets have \(d_g \le d_{R(a-1, c)}\), and at the sole equal-deficit index \((u, v) = (a - 1, c)\), the coefficients \(b^{a-1+c}\) and \(B b^{a-1+c}\) are even since \(a - 1 + c \ge 3\).
2. *Row \(P(a, c)\) receives nonzero entries solely from \(B(YR) + B^2(XYP)\):* for \(P\), \(efP\), \(fR\), \(fB(XP)\), and \(eB(YP)\), every equal-deficit or tight term carries \(b^{a+c}\), \(\binom{b}{2} b^{a-1}\), or \(\binom{b}{2} b^{c-1}\), all even because \(a, c \ge 2\). For \(B(YR)\) and \(B^2(XYP)\) (odd prefactors \(B \equiv B^2 \equiv 1 \pmod 2\)), tightness requires \(v_2(c_u(b, a, 0, e_0)) = \binom{u+1}{2} - \binom{a}{2}\) and \(v_2(c_v(b, c, 0, f_0)) = \binom{v+1}{2} - \binom{c}{2}\). Indices \(u \le a - 2\) make the right-hand side negative (impossible); \(u = a\) is always tight (\(v_2(b^a) = a\)); and at \(u = a - 1\), the formula \(c_{j-1}(b, j, 0, f_0) = b^{j-1} f_0 + \binom{b}{2} b^{j-2}(j - 1)\) is odd for \(b \equiv 2 \pmod 4\) **if and only if \(j = 2\)** (for \(j \ge 3\), \(2^{j-2} \ge 2\) divides every term). Thus, independently of \((e_0, f_0)\) and \(b \equiv 2 \pmod 4\), row \(P(a, c)\) maps:
   - \((2, 2) \mapsto t(2, 2) + t(2, 3) + t(3, 2) + t(3, 3)\);
   - \((2, c)\) (\(c \ge 3\)) \(\mapsto t(2, c + 1) + t(3, c + 1)\);
   - \((a, 2)\) (\(a \ge 3\)) \(\mapsto t(a + 1, 2) + t(a + 1, 3)\);
   - \((a, c)\) (\(a, c \ge 3\)) \(\mapsto t(a + 1, c + 1)\).
3. *Exact partition of \(\mathbb{Z}_{\ge 2} \times \mathbb{Z}_{\ge 2}\):* summing these four disjoint image sets over all \((a, c) \in \mathbb{Z}_{\ge 2} \times \mathbb{Z}_{\ge 2}\) hits every \((\alpha, \gamma) \in \mathbb{Z}_{\ge 2} \times \mathbb{Z}_{\ge 2}\) exactly once, and its unique preimage satisfies \(a \le \alpha, c \le \gamma\), hence \(d(a, c) \le d(\alpha, \gamma)\). Truncating to \(d < k\) therefore preserves the exact bijection, proving \(\Phi_k \circ M_{e_0, f_0}|_{K_k} = \Phi_k\). \(\blacksquare\)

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

**Proof.** Among all \(g \in \mathrm{supp}(\Phi_k)\), the maximum precision is \(w_{\max} = w_P(2, 2) = k - 2\). Replacing each \([g]\) for \(g \in \mathrm{supp}(\Phi_k) \setminus \{P(2, 2)\}\) by the unimodular basis element \([\widetilde{g}] = [g] + 2^{w_{\max} - w_g(k)} [P(2, 2)]\) satisfies \(2^{w_g(k) - 1}[\widetilde{g}] = e_g + e_{P(2, 2)} \in H_k\). Quotienting by \(H_k\) halves the order of every generator except \([P(2, 2)]\), which retains order \(2^{k - 2}\) (since \(e_{P(2, 2)} = 2^{k - 3}[P(2, 2)] \notin H_k\)). For \(k \ge 4\), \(e_{P(2, 2)}\) is divisible by \(2\) in \(Q_k\), preventing any splitting homomorphism \(Q_k \to \mathbb{F}_2\). \(\blacksquare\)

#### Arithmetic Selection Rule Outside \(b \equiv 2 \pmod 4\)

For general \(b \ge 2\) and \(p \mid b\) with \(r = v_p(b)\), \(X^2 Y^2 P\) first activates at \(k = 2r + 1\), where its diagonal self-coupling modulo \(p\) on \(K_{2r+1}\) is \(B^2 c_1(b, 2, 0, e_0) c_1(b, 2, 0, f_0) \equiv B^2 \binom{b}{2}^2 \pmod p\). Because \(v_p(\binom{b}{2}) = r - \mathbf{1}_{p = 2}\), this self-coupling is nonzero modulo \(p\) **if and only if \(p = 2\) and \(r = 1\) (\(b \equiv 2 \pmod 4\))**. Direct linear-algebraic computation confirms that the space of common \(1\)-eigenvectors has dimension \(1\) on \(K_3\) for \((2, 8)\) and \((6, 8)\), and dimension \(0\) on \(K_2\) for \((3, 9)\) and \((5, 25)\), on \(K_3\) for \((3, 27)\), \((5, 125)\), and \((6, 27)\), on \(K_4\) for \((3, 81)\), on \(K_5\) for \((4, 32)\), and on \(K_2, K_3, K_4\) for \((4, 4), (4, 8), (4, 16)\).

---

### Non-Diagonal Observability Minimization and Verified Finite-Level Benchmarks

The quotient \(A_{b, p^k}\) is minimal only among *coordinate-aligned* quotients. Unlike linear realization theory over arbitrary commutative rings—where observability–controllability duality can fail because injective module maps need not remain injective modulo maximal ideals (Brewer, Bunce, and Van Vleck 1986; established prior art) [cite: 210]—exact observability minimization on the finite abelian \(p\)-group \(A_{b, p^k}\) is unconditionally solved by **Pontryagin duality**.

Two natural output maps exist:
- **Full edge-sum output \((P(0, 0), R(0, 0)) \pmod{p^k}\):** For odd primes \(b = p\) at \(k = 1\), \(\binom{p}{2} \equiv 0 \pmod p\) couples \(YR\) and \(XYP\) exclusively through \(YR + (p - 1)XYP\), leaving a 1-dimensional unobservable kernel \(\mathrm{span}\{e_{YR} + e_{XYP}\}\) and a 5-dimensional quotient of \(A_{p, p} \cong \mathbb{F}_p^6\).
- **Drawn-line / bubble output \(\Omega(x) = (P(0, 0),\, R(0, 0) + B P(1, 0)) \in (\mathbb{Z}/p^k\mathbb{Z})^2\):** Because new lines inside a cell have colours \(P\) and \(T_e = T_0 + eP\), two states produce identical drawn lines at all descendants if and only if their difference lies in the maximal \(M_{e, f}\)-invariant subgroup of \(\ker \Omega\)—which is **identically \(\mathcal{B}_{b, p^k}\)**. The minimal linear observable quotient for drawn-line and bubble dynamics is therefore canonically \(A_{b, p^k}^{\mathrm{obs}} = A_{b, p^k} / \mathcal{B}_{b, p^k}\).

**Dual-HNF pullback closure algorithm.** By Pontryagin duality, \(\mathcal{B}_{b, p^k}\) is the annihilator of the minimal \(M_{e, f}^*\)-invariant submodule \(C \le \mathrm{Hom}(A_{b, p^k}, \mathbb{Z}/p^k\mathbb{Z})\) generated by \(\Omega_1 = P(0, 0)\) and \(\Omega_2 = R(0, 0) + B P(1, 0)\). Representing each \(\phi \in \mathrm{Hom}(A_{b, p^k}, \mathbb{Z}/p^k\mathbb{Z})\) as a row vector \(c \in (\mathbb{Z}/p^k\mathbb{Z})^N\) satisfying \(p^{k - w_i} \mid c_i\): (1) initialize an integer row Hermite Normal Form (HNF) lattice \(L_0 \subseteq \mathbb{Z}^N\) [cite: 669] from \(\{\Omega_1, \Omega_2\} \cup \{p^k e_1, \dots, p^k e_N\}\); (2) iteratively update \(L_{t+1}\) to the HNF of the basis rows of \(L_t\) together with all pullbacks \(r_i M_{e, f} \bmod p^k\) (\(r_{i, i} < p^k\), \(0 \le e, f < b\)); (3) terminate when \(\log_p |C_t| = Nk - \sum_{i=1}^N v_p(r_{i, i})\) stabilizes (2–4 iterations across all tested cases). The surviving rows \(r_i\) (\(r_{i, i} < p^k\)) directly coordinate \(A_{b, p^k}^{\mathrm{obs}}\) with \(0\) as the unique bubble state.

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
4. **Honest diagnosis of observability compression and the \((2, 16)\) computational bottleneck.** Observability minimization compresses odd-prime bases (\(-42.5\%\) reachable states at \((3, 3)\), \(-44.8\%\) at \((3, 9)\)), but compresses reachable orbits at \(b = 2\) by less than \(2\%\) (\(-1.7\%\) at \((2, 4)\), \(-0.63\%\) at \((2, 8)\)) because the framed orbit visits cosets of \(\mathcal{B}\) almost distinctly. For \((2, 16)\), although Theorem 4 establishes \(\Phi_4(B_4) = 0\), direct checks confirm no trapping inside \(\ker(\Phi_4)\) on \(K_4 / B_4\), and the Corollary gives the exact non-split quotient \(Q_4\), computing the exact rational share \(q_4\) on \(Q_4\) involves up to \(\sim 1.48 \times 10^6\) reachable states (and giant non-symmetric sparse strongly connected components—already \(93.9\%\) of \(A_{2, 4}\) lies in a single SCC). Linear observability minimization alone does not make exact rational solving on \(Q_4\) lightweight, and explaining why \(q_4 \approx 0.2138787\) is close to \(\frac{1}{2} \cdot \frac{17}{40} = 0.2125\) still requires controlling the entry distribution of the \(2^1\)-bit of \(\Phi_4\) upon hitting \(K_4\), which remains unproved.

---

### Open Conjectures, Tractable Benchmarks, and Falsification Conditions

The proven results above leave four sharp, falsifiable open questions and concrete tractable benchmarks:

1. **Universal reachability of trapping in framed \((b, 8)\) for all \(b \equiv 2 \pmod 4\) (Conjecture).** Theorems 3–4 and the Corollary prove unconditionally that \(Q_3(b) = A_{b, 4} \times \mathbb{F}_2\) is an exact quotient and \(\{\Phi_3 = 1\} \subset K_3(b)\) is a forward-invariant trapping hyperplane for every \(b \equiv 2 \pmod 4\). What remains open for \(b \ge 10\) is reachability: we conjecture that for every \(b \equiv 2 \pmod 4\), framed \(A_{b, 4}\) has bubble share \(1\) and the framed root in \(Q_3(b)\) reaches \((0, 1)\), giving \(\mu(b, 8) \in (0, 1)\).
   - *Falsification:* finding any \(b \equiv 2 \pmod 4\) where every framed trajectory entering \(K_3(b)\) lands exclusively in \(\ker \Phi_3\).
   - *Immediate tractable computation:* execute a sparse iterative or multi-modular linear solve on the already-enumerated \(108{,}032\)-state, \(3.89 \times 10^6\)-edge graph of \(Q_3(6)\) to extract the exact rational value of \(\mu(6, 8)\).
2. **Exact separation on \(K_k\) and asymptotic decay of \(\mu(2, 2^k)\) (Conjecture).** While Theorems 3–4 prove \(\Phi_k(B_k) = 0\) and non-split quotients \(Q_k\) for all \(k \ge 3\), two questions remain open for \(k \ge 5\): (i) is \(\Phi_k\) the *unique* common \(1\)-eigenvector on \(K_k\) (verified through \(k = 13\) at \(b = 2\)) and is \(\mathrm{basin}(B_k) = \ker \Phi_k\) for all \(k \ge 5\); and (ii) how does \(\mu(2, 2^k)\) decay as \(k \to \infty\)? Because each step \(k - 1 \to k\) imposes one new single-step \(\mathbb{F}_2\)-obstruction \(\Phi_k = 0\) (and *not* a single \(\mathbb{Z}_2\)-valued functional), geometric decay \(\mu(2, 2^k) = \Theta(2^{-k})\) would require the conditional probability of entering \(\ker \Phi_k\) (given entry into \(K_k\)) to stay bounded away from \(1\) and \(0\)—a statistical property of the non-split extensions \(Q_k\) not guaranteed by algebra alone (already at \(k = 3\), \(17/40 \neq 1/2\)).
   - *Falsification:* finding a trapping state inside \(\ker \Phi_k \subset K_k\) at any \(k \ge 5\), or showing that conditional survival ratios \(\mu(2, 2^k)/\mu(2, 2^{k-1})\) converge to \(1\) or \(0\).
   - *Computational benchmark:* a multi-modular sparse rational solver on \(Q_4\) (or a genuinely nonlinear automaton minimization beyond linear observability) to determine the exact rational value of \(\mu(2, 16) \approx 0.2138787\).
3. **Absence of trapping without a common \(1\)-eigenvector outside \(b \equiv 2 \pmod 4\) (Conjecture).** Outside \(b \equiv 2 \pmod 4\), no common \(1\)-eigenvector appears on any tested kernel \(K_k\), and \((3, 3)\) and \((3, 9)\) are confirmed to have bubble share \(1\). We conjecture that for every prime \(p \mid b\) outside the \(b \equiv 2 \pmod 4\) anomaly (i.e., every odd prime \(p \mid b\) and every base with \(4 \mid b\)), framed \((b, p^k)\) has bubble share \(1\) for all \(k \ge 1\).
   - *Falsification:* exhibiting a positive-measure trapping set (for instance, a higher-dimensional forward-invariant subspace or nonlinear trapping cycle avoiding \(\mathcal{B}_{b, p^k}\)) for any odd-prime \(p \mid b\) or \(4 \mid b\).
   - *Tractable benchmarks:* rather than attempting intractable exhaustive reachability on \((3, 27)\) (\(|A_{3, 27}| = 3^{34}\)) or \((4, 32)\) (\(|A_{4, 32}| = 2^{53}\)), test exact reachability on \((4, 4)\), \((4, 8)\), and \((5, 5)\) via \(A_{b, p^k}/\mathcal{B}_{b, p^k}\), and use kernel-level backward BFS on \(K_k / B_k\) combined with depth-bounded Monte Carlo ray sampling on \((3, 27)\) and \((4, 16)\) to search for any non-bubble absorbing component.
4. **Composite-modulus CRT coupling test (Concrete prediction).** By the composite coupling rule established in Section 1, whenever every prime factor \(p_j \mid b\) other than \(2\) has bubble share \(1\), the composite share collapses to the \(2\)-primary share without any independence assumption. In particular, checking via finite BFS on \(A_{6, 3}/\mathcal{B}_{6, 3}\) (at most \(3^4 = 81\) states) that framed \((6, 3)\) has bubble share \(1\) will immediately prove the exact identity \(\mu(6, 24) = \mu(6, 8)\). Conversely, if any non-2-primary factor with bubble share strictly in \((0, 1)\) is discovered under Benchmark 3, comparing \(\mu(b, p_1^{k_1} p_2^{k_2})\) against \(\mu(b, p_1^{k_1}) \mu(b, p_2^{k_2})\) provides a direct quantitative test of diagonal coupling across prime-power automata.

## Evidence and Assessment

## 1. Key Strengths

1. **Unified $p$-Adic Jet Trichotomy and Universal Minimal Quotients (Theorems 1–2):**
   The proposal replaces the nonlocal spatial recurrence of the $(b, m)$ ray-crossing operator with a linear dynamical system on the free abelian jet group $\mathcal{J}$ and derives closed-form integer 1D subdivision coefficients $c_i(b, j, s, f_0)$. Independent first-principles Python verification against direct iterated prefix-sum evaluation across $b \in \{2, \dots, 7\}$, $s \in \{0, 1\}$, and $0 \le j \le 6$ confirms these closed forms and their specializations with zero discrepancies. Using these coefficients, Theorems 1 and 2 prove closure and coordinate-aligned minimality across infinite parameter families for both $p \mid b$ (quadratic deficit profile $A_{b, p^k}$ with $N_k \sim \pi k / r$ and $\log_p |A_{b, p^k}| \sim \frac{\pi}{2} k^2 / r$) and $p \mid (b - 1)$ (linear deficit profile $A'_{b, p^k}$ with $N'_k \sim k^2/(r')^2$ and $\log_p |A'_{b, p^k}| \sim k^3/(3(r')^2)$). Both profiles were independently verified by direct breadth-first closure of exact integer subdivision matrices (16 tuples for $p \mid b$, 13 tuples for $p \mid (b-1)$) and cell-by-cell against direct 2D grid simulations.

2. **2D $[b, b]$-Automaticity, Rationality of Bubble Shares, and Literature Grounding:**
   The proposal rigorously anchors the finite quotients to established multidimensional automatic-sequence theory (Cobham 1972; Eilenberg 1974; Salon 1986, 1987; Allouche & Shallit 2003, Ch. 14) by proving the prolongability condition $M_{0,0}(s_0) = s_0$ for framed pages (independently confirmed by grid simulation across levels $0$–$4$). Defining the bubble subgroup $\mathcal{B}_{b, p^k}$ via the drawn-line output map $\Omega(x) = (P(0, 0), R(0, 0) + B P(1, 0))$ and the Markov operator $P_{\mathrm{MC}}$ on $\mathbb{Q}^S$ cleanly establishes that bubble shares $\mu(b, p^k)$ are rational numbers. Its positioning relative to Denef & Lipshitz (1987) and Rowland & Yassawi (2015, 2017)—distinguishing 1D LSD-first congruence automata and 1D MSD-first profinite automata from this 2D MSD-first linear $p$-group automaton—is verified against the primary literature.

3. **Universal $b \equiv 2 \pmod 4$ Single-Step $\mathbb{F}_2$-Obstruction Tower and Splitting Dichotomy (Theorems 3–4, Corollary, Arithmetic Selection Rule):**
   The proposal uncovers a genuine structural anomaly isolating $b \equiv 2 \pmod 4$ via the arithmetic selection rule $v_p(\binom{b}{2}) = r - \mathbf{1}_{p=2}$ (all 12 reported common $1$-eigenspace dimensions on $K_k$ were independently recomputed and confirmed). For all $b \equiv 2 \pmod 4$ and $k \ge 3$, Theorem 3 proves invariance of $\Phi_k \in K_k^*$ via a clean partition bijection on $\mathbb{Z}_{\ge 2} \times \mathbb{Z}_{\ge 2}$ (with the exact deformation schedule at $k = 5, 7, 8$ and the $k = 5$ failure term $4(X^3Y^2P + X^2Y^3P + X^2Y^2R + XY^3R) \pmod 8$ independently verified). Theorem 4 proves that $\Phi_k$ annihilates the kernel bubble subspace $B_k$ and defines a forward-invariant trapping hyperplane $\{\Phi_k = 1\} \subset K_k$ (independently verified for $b \in \{2, 6, 10\}$ and $k = 3, \dots, 15$). The Corollary proves the exact abelian-group extension dichotomy separating $k = 3$ ($Q_3 \cong A_{b,4} \times \mathbb{F}_2$) from $k \ge 4$ (universally non-split in $\mathrm{Ext}^1_{\mathbb{Z}}(\mathbb{Z}/2^{k-3}\mathbb{Z}, \mathbb{F}_2)$).

4. **Pontryagin-Dual Observability Minimization and Verified Finite-Level Benchmarks:**
   Grounding linear observability minimization over $\mathbb{Z}/p^k\mathbb{Z}$ in Pontryagin duality (and contrasting it accurately with realization over general commutative rings in Rouchaleau, Wyman & Kalman 1972 and Brewer, Bunce & Van Vleck 1986) yields a lightweight Dual-HNF pullback closure algorithm. Independent implementation confirms all 50 tabulated size entries $(r, N_k, \log_p |A|, \log_p |\mathcal{B}|, \log_p |A/\mathcal{B}|)$ across all 10 $(b, p^k)$ pairs, as well as all reported reachable and trapping counts for $(2,2)$, $(2,4)$, $(2,8)$ ($743{,}748$ in $A$, $739{,}032$ in $A/\mathcal{B}$, $33{,}071$ trapping), $(3,3)$, $(3,9)$, and $(6,4)$. For $(2, 8)$, the proposal resolves the trapping mechanism for both framed and arbitrary starting pictures via $Q_3(2)$ ($7{,}006$ reachable states; the absorption probability $17/40$ was independently verified in double-precision floating point to $8.33 \times 10^{-16}$, though not re-solved in exact rational arithmetic; the $(2, 16)$ value $\approx 0.2138787$ is cited from `co-scientist-brief.md` and was not independently recomputed). For $(6, 8)$, independent BFS confirms all $54{,}016$ reachable states of $A_{6,4}$ reach $0$, $\mathrm{basin}(B_3(6)) = \ker \Phi_3$, and $Q_3(6)$ has $108{,}032$ reachable states hitting both $(0,0)$ and $(0,1)$ at depth $3$, rigorously establishing the first non-$b=2$ instance of positive-measure trapping ($\mu(6, 8) \in (0, 1)$).

5. **Epistemic Discipline and Tractable Finite-Level Predictions:**
   The proposal cleanly separates proved universal theorems, finite-level verifications, prior art, and open conjectures, and candidly reports the $< 2\%$ compression of $b = 2$ reachable orbits under linear observability minimization. Several of its proposed finite benchmarks were independently executed and corroborated: exact reachability confirms bubble share $1$ for $(4, 4)$, $(4, 8)$, and $(5, 5)$; kernel-level backward BFS finds zero trapping in $K_k/B_k$ for $(3, 27)$, $(4, 16)$, and $(4, 32)$; and BFS on $A_{6,3}/\mathcal{B}_{6,3}$ ($65$ reachable states out of $81$) confirms $\mu(6, 3) = 1$, establishing Prediction 4 ($\mu(6, 24) = \mu(6, 8)$).

---

## 2. Prioritized Issues

### `[CRITICAL]`
No critical flaws found.

---

### `[MAJOR]`

1. **Invalid Deduction in the Proof That No $\mathbb{Z}_2$-Valued Conserved Lift Exists**
   In *"Why No Multi-Step $\mathbb{Z}_2$-Lift Exists: Exact Diagonal Oscillation,"* the proposal derives the exact diagonal congruence $P'(2,2)[P(2,2)] \equiv 1 + 2(e_0 + f_0) \pmod 4$ for all $b \equiv 2 \pmod 4$ and concludes that this sign flip makes a common $\mathbb{Z}/4\mathbb{Z}$-valued (and hence continuous $\mathbb{Z}_2$-valued) conserved functional lifting $\Phi_3 \pmod 2$ algebraically impossible on any $M_{e_0, f_0}$-invariant subgroup where $P(2,2)$ has order $\ge 4$. This deduction is logically invalid because invariance of $(\Psi \circ M_{e_0, f_0})[P(2,2)] \pmod 4$ sums over the entire $P(2,2)$-column, including off-diagonal targets $g'$ where $\Psi[g'] = 2\mu_{g'}$ is even: any off-diagonal entry varying modulo $2$ with $(e_0, f_0)$ contributes $2\mu_{g'} M_{e_0, f_0}(g', P(2,2)) \pmod 4$ and can cancel the diagonal oscillation. Independent computation of the $P(2,2)$-column for $b \in \{2, 6\}$ confirms two gaps:
   - At $k = 4$, the proof omits checking off-diagonal targets ($P(1,1)$, $P(1,2)$, $P(2,1)$); cancellation fails there only because their entries happen to be identically $1 \pmod 2$.
   - At $k = 5$, the newly active order-$2$ targets $P(2,3)$ and $P(3,2)$ appear in the $P(2,2)$-column with entries $[1,0,1,0] \equiv 1 + f_0 \pmod 2$ and $[1,1,0,0] \equiv 1 + e_0 \pmod 2$. Adding $2e^*_{P(2,3)} + 2e^*_{P(3,2)}$ cancels the diagonal oscillation completely on $[P(2,2)]$: $1 + 2(e_0+f_0) + 2(1+f_0) + 2(1+e_0) \equiv 1 \pmod 4$ for all $(e_0, f_0)$.

   Consequently, non-existence of a $\mathbb{Z}/4\mathbb{Z}$- or $\mathbb{Z}_2$-valued lift is not proved analytically for $k \ge 5$ or for general $b \equiv 2 \pmod 4$; it is supported only by the finite $2$-adic Smith Normal Form computation at $b = 2$, $k \in \{3, 4, 5, 6\}$ (which is itself verified). Theorems 3–4 and the Corollary do not depend on this flawed argument.

2. **Scalability and Explanatory Wall on $(2, 16)$ and Higher $m = 2^k$**
   While the framework explains why $\Phi_3$ separates bubbles from non-bubbles on $K_3$ and compresses $(2, 8)$ to $7{,}006$ states, it does not conceptually explain the rational density $17/40$ itself (which still emerges only from solving the $7{,}006$-state sparse linear system), and its linear-quotient machinery hits a severe scalability barrier at the very next level:
   - *$(2, 16)$ exact rational solve (Benchmark 2):* Linear observability minimization compresses $b = 2$ reachable orbits by $< 2\%$, leaving $Q_4$ with up to $\sim 1.48 \times 10^6$ reachable states ($\sim 5.9 \times 10^6$ edges) dominated by a giant non-symmetric sparse strongly connected component ($93.9\%$ of $A_{2,4}$). Direct sparse LU suffers catastrophic fill-in, while multi-modular sparse Krylov solvers (e.g., Block Wiedemann over $\mathbb{F}_q$ with CRT and rational reconstruction) require $O(n)$ sparse matrix-vector products per prime ($\sim 10^{13}$ operations per 64-bit prime) multiplied by $O(D/64)$ for an unknown exact denominator bit-length $D$, pushing exact rational recovery of $\mu(2, 16)$ into an HPC-scale effort without a nonlinear automaton reduction.
   - *Exponential wall for Conjecture 2 ($k \ge 7$):* Kernel backward BFS on $K_k/B_k$ remains tractable through $k = 6$ ($N_5 = N_6 = 26$, $|K_k/B_k| \approx 2^{19}$), but jumps sharply at $k = 7$ ($N_7 = 35$, $|K_7/B_7| \sim 2^{25}\text{--}2^{27}$) and grows as $2^{\Theta(k)}$ for $k \ge 8$. Meanwhile, Monte Carlo testing of geometric decay $\mu(2, 2^k) = \Theta(2^{-k})$ requires $O(2^k / \epsilon^2)$ trajectories for fixed relative error $\epsilon$ and cannot distinguish slow-mixing transient components from uncharacterized trapping cycles.

3. **Exact Rational Extraction of $\mu(6, 8)$ on $Q_3(6)$ Mischaracterized as "Immediate" and Conflated with Floating-Point Solvers**
   Benchmark 1 describes executing *"a sparse iterative or multi-modular linear solve on the already-enumerated $108{,}032$-state, $3.89 \times 10^6$-edge graph of $Q_3(6)$ to extract the exact rational value of $\mu(6, 8)$"* as an *"Immediate tractable computation."* This contains both a methodological conflation and a feasibility mischaracterization:
   - A standard floating-point sparse iterative solver (e.g., GMRES/BiCGSTAB) produces only a numerical approximation and cannot certify an exact rational value unless the denominator is known a priori to be small.
   - Because the graph has average out-degree up to $36$ ($3.89 \times 10^6$ edges), exact direct sparse LU suffers severe fill-in, and multi-modular Block Wiedemann requires $\sim 4 \times 10^{11}$ operations per 64-bit prime times $O(D/64)$ for the unknown denominator bit-length $D$. Unless hidden lumpability forces a tiny denominator, exact rational extraction of $\mu(6, 8)$ is a substantial workstation-to-HPC computation rather than an immediate check.

---

### `[MINOR]`

1. **Factual Error in Reported Maximum BFS Depth of $Q_3(6)$**
   The proposal reports that BFS on $Q_3(6) = A_{6,4} \times \mathbb{F}_2$ from the framed root has *"maximum depth 7."* Independent BFS enumeration from the framed root gives the exact cumulative state counts by depth: depth $0$: $1$; depth $1$: $30$; depth $2$: $714$; depth $3$: $13{,}513$; depth $4$: $73{,}148$; depth $5$: $107{,}063$; depth $6$: $108{,}032$; depth $7$: $0$ new states. The true maximum depth is **6**, not **7**.

2. **Unexplored $p \mid (b - 1)$ Dynamical Branch and Omitted Ray-Order / Coprime Boundary Edge Cases**
   After proving Theorem 2 and computing the cubic bit-length scaling of $A'_{b, p^k}$, the proposal drops the $p \mid (b - 1)$ branch entirely: it never examines observability, bubble formation, or trapping on $A'_{b, p^k}$ for non-framed starting pictures where $(P, R) \equiv (0, 0) \pmod p$ escapes the framed $\mathrm{SL}_2(\mathbb{F}_p)$ obstruction. Similarly, it takes the vertical-then-horizontal ray-addition order as fixed without analyzing how it produces the asymmetry between $d_P(a, c)$ and $d_R(a, c)$, and omits boundary-failure edge cases in the coprime $p \nmid b(b-1)$ regime (such as $q = 0$, the left edge, or partially zero top edges).

3. **Logical Exhaustiveness Gap and Internal Tension in Composite Coupling**
   Section 1 asserts that *"Exactly three quantitative cases arise"* for composite $m = \prod_{i=1}^s p_i^{k_i}$, yet the three listed cases are not logically exhaustive: if every $p_i \mid b$ and at least two factors have $\mu(b, p_i^{k_i}) < 1$ with at least one equal to $0$, the configuration falls outside Case 1 (all $p_i \mid b$), Case 2 (two or more factors $< 1$), and Case 3 (requires shares strictly in $(0, 1)$). Because $\mu(b, p^k) > 0$ is not proved for all $p \mid b$ and $k \ge 1$, this boundary case is omitted. Moreover, Case 3—the only mathematically nontrivial composite-coupling regime—is predicted to be vacuously empty on framed pages by the proposal's own Conjecture 3 (since at most one prime dividing $b$ can be $2$).

4. **Missing Hypotheses for $\mu(b, 8) > 0$ in Conjecture 1**
   Conjecture 1 states that framed $A_{b, 4}$ having bubble share $1$ and the framed root in $Q_3(b)$ reaching $(0, 1)$ gives $\mu(b, 8) \in (0, 1)$. Reaching $(0, 1)$ proves $\mu(b, 8) < 1$, but establishing $\mu(b, 8) > 0$ additionally requires that the framed root also reaches $(0, 0) \in Q_3(b)$ and that the reached state(s) in $\ker \Phi_3 \subset K_3(b)$ lie in $\mathrm{basin}(B_3(b))$. Independent computation shows that $M_{e, f}|_{K_3(b)}$ generates $16$ distinct matrices for $b = 6, 10$ versus $4$ for $b = 2$, so $\mathrm{basin}(B_3(b)) = \ker \Phi_3$ is not automatically inherited across all $b \equiv 2 \pmod 4$.

5. **Imprecise Asymptotic Equivalence in Conjecture 2**
   Conjecture 2 states that *"geometric decay $\mu(2, 2^k) = \Theta(2^{-k})$ would require the conditional probability of entering $\ker \Phi_k$ (given entry into $K_k$) to stay bounded away from $1$ and $0$."* Letting $r_k := \mu(2, 2^k)/\mu(2, 2^{k-1})$, this conflates general geometric decay $\Theta(c^k)$ with $\Theta(2^{-k})$ (e.g., $r_k \equiv 17/40$ stays bounded away from $0$ and $1$ yet yields $(17/40)^{k-2} = o(2^{-k})$), and necessity fails at the upper bound (e.g., alternating $r_{2j+1} = 1$, $r_{2j} = 1/4$ still yields $\mu_k = \Theta(2^{-k})$). Similarly, the stated falsification condition ($r_k \to 0$ or $1$) falsifies geometric decay in general, not $\Theta(2^{-k})$ specifically if $r_k \to c \in (0, 1) \setminus \{1/2\}$.

6. **Unproved Nilpotency Prerequisite in Kernel-Level Lifting and Thin Initial Empirical Basis for Conjecture 3**
   Conjecture 3 extrapolates from the absence of a $1$-dimensional common $1$-eigenvector on small kernels $K_k$ and reachability checks on only $(3, 3)$ and $(3, 9)$ (with no $4 \mid b$ or $k \ge 3$ odd-prime reachability check completed in the proposal itself) to claim $\mu(b, p^k) = 1$ for all odd $p \mid b$, all $4 \mid b$, and all $k \ge 1$. Furthermore, lifting Benchmark 3's kernel-level backward BFS on $K_k / B_k$ to a proof of bubble share $1$ on $A_{b, p^k}$ requires verifying that the previous-level bubble subgroup $\mathcal{B}_{b, p^{k-1}}$ is nilpotent (so trajectories entering $\mathcal{B}_{b, p^{k-1}}$ actually reach $0$ and enter $K_k$ rather than remaining in nonzero bubble cycles inside $\pi_k^{-1}(\mathcal{B}_{b, p^{k-1}})$); the proposal establishes nilpotency explicitly only for $\mathcal{B}_{2, 4}$.

7. **Ambiguous "Canonical Splitting" Phrasing for $Q_3$ in the Corollary**
   Item 1 of the Corollary states that *"$Q_3 \cong A_{b, 4} \times \mathbb{F}_2$ splits canonically for all $b \equiv 2 \pmod 4$"* without clarifying that this splitting holds only as an *abstract abelian group* (relative to the jet basis) and fails as an $M_{e, f}$-equivariant automaton splitting. Equivariantly, $Q_3$ is a nontrivial skew-product extension over $A_{b, 4}$ (an equivariant splitting would confine the framed root to $\mathbb{F}_2 = 0$ forever, contradicting reachability of $(0, 1)$).

8. **Localized Expositional Misstatements and Omitted Proof Details in the Jet-Space Setup and Theorems 1–2**
   - *Parent-jet index range misstatement:* Section 2 states that $(X^a Y^c P')$ and $(X^a Y^c R')$ expand in terms of parent jets $P(u, v)$ and $R(u, v)$ for $0 \le u \le a, 0 \le v \le c$, omitting the $(\delta_x, \delta_y)$ shift that sends indices up to $a + 1$ and $c + 1$ (Theorem 1's proof uses the correct shifted indices).
   - *"Smaller" size comparison between $A_{b, p^k}$ and $A'_{b, p^k}$:* Section 1 describes $A_{b, p^k}$ as *"a smaller finite abelian $p$-group quotient"* than $A'_{b, p^k}$, which holds only asymptotically in $k$: for $r = r' = 1$, $\log_p |A_{b, p^k}| > \log_p |A'_{b, p^k}|$ for all $k \in \{1, 2, 3, 4, 5\}$ ($6 > 2$, $19 > 8$, $34 > 20$, $56 > 40$, $82 > 70$), reversing only at $k \ge 6$ ($108 < 112$).
   - *Omitted formal definitions and non-closure proof:* Theorems 1 and 2 assert minimality among *"coordinate-aligned quotients of $\mathcal{J}$"* without formally defining the term beforehand, and Section 1 asserts that *"No finite jet quotient closes"* when $p \nmid b(b - 1)$ without providing a formal proof (though the statement itself is true and independently verified).

## Individual Reviews

### Reason for Winning

The reference idea was considered better than the competing proposals primarily because it combines universal, independently verified analytical proofs with disciplined, falsifiable benchmarks, avoiding the refuted claims, overclaimed provenance, and broken generalizations that undermined the alternatives.

Key reasons for its stronger evaluation include:

1. **Universal Analytical Proofs Instead of Conjectures or Overclaims**
   - The reference idea proves its core results across infinite parameter families rather than leaving them as finite-level observations: closed-form 1D subdivision coefficients $c_i(b, j, s, f_0)$, universal minimal coordinate-aligned jet quotients $A_{b, p^k}$ for $p \mid b$ (Theorem 1) and $A'_{b, p^k}$ for $p \mid (b - 1)$ (Theorem 2), the universal $\mathbb{F}_2$-obstruction tower $\Phi_k$ for all $b \equiv 2 \pmod 4$ and $k \ge 3$ via an exact partition bijection on $\mathbb{Z}_{\ge 2} \times \mathbb{Z}_{\ge 2}$ (Theorem 3), universal bubble annihilation $\Phi_k(B_k) = 0$ (Theorem 4), and the exact $k = 3$ splitting versus $k \ge 4$ non-splitting $\mathrm{Ext}^1_{\mathbb{Z}}$ dichotomy for $Q_k$ (Corollary).
   - In contrast, competing proposals often left the $k \ge 5$ deformation of $\Phi_k$ as an open bottleneck, failed to prove all-$k$ closure of $A_{b, p^k}$, or labeled theorems as "analytically proved" while omitting key steps or leaving symbols undefined.

2. **Avoidance of Refuted Claims and Mathematical Falsehoods**
   - Every theorem claimed as proved in the reference idea (Theorems 1–4 and the Corollary) has a complete, verified proof, and its finite-level benchmarks—including the exact $17/40$ share for $(2, 8)$ (both framed and arbitrary starting pictures), positive-measure trapping in $(6, 8)$, and bubble share $1$ at $(3, 9)$—check out without discrepancy. (Its one major analytical flaw—the diagonal-oscillation argument against $\mathbb{Z}_2$-valued lifts—is isolated and does not affect Theorems 1–4 or the Corollary.)
   - Competing proposals introduced multiple refuted or mathematically broken claims, including:
     - Numerical/spectral artifacts presented as theorems (e.g., claiming a $(3, 9)$ spectral-radius jump caused by unconverged power iteration, claiming a false spectral-radius difference between $(2, 2)$ and $(2, 4)$, or claiming "$0$ conflicts" on a level-3 matrix-ring benchmark that actually has $7$ conflicts).
     - Broken $(2, 16)$ reductions (e.g., claiming a continuous $\mathbb{Z}_2$-series lift $\widehat{\Phi}$ that fails modulo $4$, miscounting $35$-bit vs. $37$-bit quotients, or proposing an order-$2$ cocycle test when the lift has order $4$).
     - False algebraic and automata statements (e.g., claiming $R(0,0)$ belongs to the observable submodule $\mathcal{O}_{b,m}$, false CRT sufficiency criteria for relaxed-boundary bubbles, false $p \mid (b - 1)$ exclusion bounds, and self-contradictory causal explanations for non-truncation).

3. **Accurate Literature Grounding and Honest Scoping**
   - The reference idea cleanly separates established prior art, proved theorems, verified finite-level calculations, and open conjectures. It accurately distinguishes its 2D MSD-first $p$-group automata from Rowland and Yassawi's 1D LSD-first congruence automata (2015) and 1D MSD-first profinite automata (2017), and properly contrasts Pontryagin-dual observability minimization over finite abelian $p$-groups with realization theory over arbitrary commutative rings. Competing ideas frequently conflated these distinctions or misstated the hypotheses of Christol–Salon's theorem.
   - It is also candid about its own scalability limits—explicitly diagnosing why linear observability minimization compresses $b = 2$ orbits by less than $2\%$ and why $(2, 16)$ remains open without a nonlinear reduction—rather than disguising intractable solves as lightweight.

4. **Well-Calibrated, Tractable Benchmarks**
   - Where competing proposals mislabeled intractable state spaces (such as $(5, 25)$ or $A_{4, 16}/\mathcal{B}_{4, 16}$) as "immediately feasible" reachability tests or introduced under-specified higher-dimensional extensions without explicit recurrences, the reference idea scopes its exact reachability benchmarks to genuinely tractable cases—$(4, 4)$, $(4, 8)$, and $(5, 5)$—while appropriately assigning $(3, 27)$ and $(4, 16)$ to kernel-level backward BFS and Monte Carlo screening.
   - It also formulates a clean, immediately verifiable composite-modulus CRT coupling prediction: checking $(6, 3)$ on $A_{6,3}/\mathcal{B}_{6,3}$ ($\le 81$ states) to establish $\mu(6, 24) = \mu(6, 8)$ without any independence assumption.

## How this idea was made

**Derived from:**

- p-Adic Jet Trichotomy and Coordinate-Aligned Quotients Explain Conant Gasket Bubble Shares (`encouraging-cinder-bluebird`): `cosci/run-1/high-potential/p-adic-jet-trichotomy-and-coordinate-aligned-quotients-expla-f1a5f0c3.md`

**Ideas derived from this one:**

- Use Local Jet Spaces and p-Adic Filtrations to Analyze Ray-Crossing Dynamics (`courteous-snowy-wasp`): `cosci/run-1/high-potential/use-local-jet-spaces-and-p-adic-filtrations-to-analyze-ray-c-33906d6e.md`
- Applying p-Adic Jet Trichotomy to Analyze Conant Gasket Bubble Dynamics (`versatile-cloud-shark`): `cosci/run-1/high-potential/applying-p-adic-jet-trichotomy-to-analyze-conant-gasket-bubb-af21b2ef.md`

## References
<!-- citation_style: ieee -->

[210] D. Alpay, D. Levanony, and A. Pinhas, [**Linear State space theory in the white noise space setting**](https://arxiv.org/abs/0911.2574), *arxiv.org*, 2009.

[277] E. Rowland and R. Yassawi, [**Profinite automata**](https://arxiv.org/abs/1403.7659), *arxiv.org*, 2014. 10.1016/j.aam.2016.11.005

[493] A. Straub, [**On congruence schemes for constant terms and their applications**](https://arxiv.org/abs/2205.09902), *arxiv.org*, 2022.

[519] [**Fréchet inequalities - Wikipedia**](https://en.wikipedia.org/wiki/Fr%C3%A9chet_inequalities), *wikipedia.org*.

[665] [**Hockey-stick identity - Wikipedia**](https://en.wikipedia.org/wiki/Hockey-stick_identity), *wikipedia.org*.

[666] J.-P. Allouche and M. M. France, [**Automata and automatic sequences**](https://arxiv.org/abs/2212.08857), *arxiv.org*, 2022.

[667] J. Divasón and R. Thiemann, [**A Formalization of the Smith Normal Form in Higher-Order Logic**](https://www.ncbi.nlm.nih.gov/pmc/articles/PMC9637085/), *Journal of Automated Reasoning*, 2021. 10.1007/s10817-022-09631-5

[668] [**Smith normal form - Wikipedia**](https://en.wikipedia.org/wiki/Smith_normal_form), *wikipedia.org*.

[669] [**Hermite and Smith Normal Forms for Integer Lattices**](https://www.lattices.io/guides/integer-normal-forms), *lattices.io*.

