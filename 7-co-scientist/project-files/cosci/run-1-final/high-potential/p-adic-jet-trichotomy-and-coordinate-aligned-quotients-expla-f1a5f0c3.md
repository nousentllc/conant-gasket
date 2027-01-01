# p-Adic Jet Trichotomy and Coordinate-Aligned Quotients Explain Conant Gasket Bubble Shares

**Goal:** Abstract & Intersectional Structure of the Conant Gasket
**Status:** HIGH POTENTIAL
**Review score:** 4.0 / 5
**Tournament record:** 16 won, 14 lost, 9 drawn of 39
**Generated on:** December 31, 2026

---

> ### Agent Insights
>
> The proposed algebraic framework provides a rigorous foundation for analyzing planar ray-crossing dynamics through explicit finite-state quotients and verified scaling laws. The derivation of closed-form coefficients and invariant structures yields valuable insights into prime-power behaviours and exact rational shares. However, significant computational barriers remain for scaling exact rational solvers to higher parameter regimes, and certain analytical proofs regarding potential integer lifts require more careful treatment of off-diagonal terms. Resolving these computational limits and completing the remaining uniqueness proofs represent important steps for future work.

## Abstract

The proposed framework lifts the $(b, m)$ ray-crossing dynamics to an infinite jet space of iterated horizontal and vertical strict prefix sums ($X^a Y^c P$ and $X^a Y^c R$), decomposing composite moduli via the Chinese Remainder Theorem into prime powers $p^k$ where a $p$-adic trichotomy governs whether the system closes into finite abelian $p$-group tree automata: when $p \nmid b(b-1)$ no finite jet quotient closes and framed/nonzero-top-edge pages remain bubble-free; when $p \mid (b-1)$ it yields a finite 2D $[b,b]$-automatic quotient $A'_{b,p^k}$ of cubic bit-length growth that still stays bubble-free via $\mathrm{SL}_2(\mathbb{F}_p)$; and when $p \mid b$ it produces a minimal coordinate-aligned finite quotient $A_{b,p^k}$ of quadratic bit-length growth whose bubble coverage share is an exact rational number computed by Markov absorption into a bubble subgroup $\mathcal{B}_{b,p^k}$ (isolated via Pontryagin duality and Hermite Normal Form pullback closure). Analyzing the elementary abelian kernel filtration $K_k = \ker(A_{b,p^k} \to A_{b,p^{k-1}})$ reveals that for $b \equiv 2 \pmod 4$ and $k \ge 3$, diagonal sign oscillation prevents any $\mathbb{Z}_2$-valued conserved lift, but a universal single-step $\mathbb{F}_2$-invariant functional $\Phi_k$ on $K_k$ annihilates bubbles and creates a forward-invariant trapping hyperplane, yielding exact quotients $Q_k$ that split at $k=3$ and become non-split extensions for all $k \ge 4$. This architecture rigorously explains the $17/40$ bubble share for $(2, 8)$ across both framed and arbitrary starting pictures, proves positive-measure trapping for $(6, 8)$ and full bubble coverage ($1$) for $(3, 9)$, characterizes the computational bottleneck for $(2, 16)$, and yields falsifiable conjectures on the uniqueness of $\Phi_k$, the asymptotic decay of $\mu(2, 2^k)$, and the absence of trapping outside $b \equiv 2 \pmod 4$.

## Attributes

| Attribute | Value |
|---|---|
| Mathematical Framework | p-adic Dynamics |
| Evidence Strength | 5 |
| Correctness | 4 |
| Novelty | 4 |
| Feasibility | 2 |

## Core Hypothesis and Innovations

### Structural Architecture: The \(p\)-Adic Jet Trichotomy and Composite Coupling

In the baseline planar construction (`co-scientist-brief.md`), a cell \((p, q)\) at level \(n\) records cumulative top-edge and left-edge sums \((P, R) \in (\mathbb{Z}/m\mathbb{Z})^2\) that evolve across one subdivision via two nonlocal strict prefix-sum operators \(X\) (horizontal) and \(Y\) (vertical). Because the update equations are \(\mathbb{Z}\)-linear, the Chinese Remainder Theorem decomposes the dynamics modulo \(m = \prod_{i=1}^s p_i^{k_i}\) into a direct product over the prime-power factors \(p_i^{k_i} \parallel m\), and a cell is a bubble modulo \(m\) if and only if it is simultaneously a bubble modulo every \(p_i^{k_i}\).

Rather than tracking the entire spatial grid, assign to each cell the infinite jet vector of all iterated strict prefix sums \(X^a Y^c P\) and \(X^a Y^c R\) (\(a, c \ge 0\)). Applying iterated prefix sums to a subdivided grid expands every child jet as a finite integer linear combination of parent jets, with leading coefficients weighted by powers of \(b\) and \(B = b - 1\). For a fixed prime-power modulus \(p^k\), the parameter space splits cleanly into three algebraic regimes according to the divisibility of \(b\) and \(b - 1\) by \(p\):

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

For any row function \(F\) and \(G(bk + f) = \binom{f}{s} F(k)\) with \(s \in \{0, 1\}\), the strict prefix sum satisfies \((Y^j G)(bq + f_0) = \sum_{i=0}^j c_i(b, j, s, f_0) (Y^i F)(q)\). Applying the hockey-stick identity to the block contribution \(g_s(d) = \sum_{f=0}^{b-1} \binom{f}{s} \binom{bd + f_0 - f - 1}{j - 1}\) and expanding in the Newton basis \(\binom{d - 1}{i - 1}\) via forward differences \(\Delta h(t) = h(t + 1) - h(t)\) yields exact closed forms for all \(j \ge 0\), \(0 \le i \le j\), and \(0 \le f_0 < b\) (with convention \(c_{-1} := 0\)):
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

**Proof.** Every term in \(R'\) and \(P'\) shifting jet order by \((\delta_x, \delta_y) \in \{0, 1\}^2\) carries the explicit prefactor \(B^{\delta_x + \delta_y}\) of valuation \(r'(\delta_x + \delta_y)\), while \((u + \delta_x + v + \delta_y) - (a + c) \le \delta_x + \delta_y\) for all \(0 \le u \le a, 0 \le v \le c\), proving closure. For minimality (avoiding even \(\binom{b}{2}\) factors when \(p = 2, b \equiv 1 \pmod 4\)), induct on \(a + c\) using only \(s = 0\) or \(j = 0\) unique-source terms where \(b\) is a \(p\)-adic unit: \(\tilde{w}_P(0, 0) \ge k\) forces \(\tilde{w}_R(0, 0) \ge k\) via \(fR\) in \(P'(0, 0)\) at \(f_0 = 1\); along \(c = 0\), \(B(XP)\) in \(R'(a - 1, 0)\) gives \(\tilde{w}_P(a, 0) \ge \tilde{w}_R(a - 1, 0) - r'\) and \(fR\) in \(P'(a, 0)\) gives \(\tilde{w}_R(a, 0) \ge \tilde{w}_P(a, 0)\); symmetrically along \(a = 0\), \(B(YR)\) in \(P'(0, c - 1)\) and \(eP\) in \(R'(0, c)\) give the bound; and for \(a, c \ge 1\), \(B(XP)\) in \(R'(a - 1, c)\) and \(B(YR)\) in \(P'(a, c - 1)\) each step precision down by \(r'\). \(\blacksquare\)

*(Provenance: both theorems are proved analytically above and additionally confirmed by direct BFS closure of exact integer subdivision matrices across 11 tuples in the \(p \mid b\) branch and 6 tuples in the \(p \mid (b - 1)\) branch, including \(|A'_{3, 4}| = 256\) with \(N'_2 = 6, \log_2 = 8\).)*

#### Scaling Laws, 2D Automaticity, and Profinite Structure

1. **Asymptotic state-space growth.** In the \(p \mid b\) branch, active jets fill the quarter-disk \(\binom{a}{2} + \binom{c}{2} < k/r\), so the active generator count satisfies \(N_k \sim \pi k / r\) and \(\log_p |A_{b, p^k}| \sim \frac{\pi}{2} k^2 / r\). In the \(p \mid (b - 1)\) branch, setting \(m = \lceil k / r' \rceil\), the active generator count is \(N'_k = m(m + 1) \sim k^2 / (r')^2\) and \(\log_p |A'_{b, p^k}| = m(m + 1)(k - \frac{2r'(m-1)}{3}) \sim k^3 / (3(r')^2)\)—one full power of \(k\) larger in both generator count and bit-length. In both branches, every canonical projection \(\pi_k: A_{b, p^k} \to A_{b, p^{k-1}}\) (resp. \(A'\)) has an elementary abelian kernel \(K_k \cong \mathbb{F}_p^{N_k}\) (because \(w(k)\) drops by exactly \(1\) on every active generator when \(k \mapsto k - 1\)).
2. **2D \([b, b]\)-automaticity and prolongability.** On both \(A_{b, p^k}\) and \(A'_{b, p^k}\), the framed root \(s_0 = (P = 1, R = 1, \text{all higher jets } 0)\) satisfies the leading-zero invariance (prolongability) condition \(M_{0, 0}(s_0) = s_0\), because \(R'(0, 0) = R + B(XP) = 1\), \(P'(0, 0) = P + B(YR) + B^2(XYP) = 1\), and every higher jet of \(s_0\) vanishes at \((e_0, f_0) = (0, 0)\). Consequently, the level-\(n\) edge-sum arrays \((P, R) \pmod{p^k}\) from a framed page form a single consistent infinite 2D \([b, b]\)-automatic sequence—characterized equivalently by finite \([b, b]\)-kernels and 2D uniform morphisms (extending Eilenberg 1974 and Cobham 1972 to higher dimensions via Salon 1986, 1987 [cite: 164, 353, 498] and Allouche and Shallit 2003 [cite: 520, 521], Chapter 14; established prior art). For arbitrary initial states failing \(M_{0, 0}(s_0) = s_0\), the automaton instead generates a level-indexed family of finite-state tree outputs.
3. **Exact rationality of bubble shares.** A cell is locally blank modulo \(p^k\) when \(\Omega(x) := (P(0, 0),\, T_0(0, 0)) = (P(0, 0),\, R(0, 0) + B P(1, 0)) \equiv (0, 0) \pmod{p^k}\). The **bubble subgroup** \(\mathcal{B}_{b, p^k} \le A_{b, p^k}\) is the maximal subgroup inside \(\ker \Omega\) invariant under all \(b^2\) endomorphisms \(M_{e, f}\). On the finite reachable state set \(S \subseteq A_{b, p^k}\), the stochastic transition operator \(P_{\mathrm{MC}}\) acting on \(\mathbb{Q}^S\) by
   \[
   (P_{\mathrm{MC}} h)(x) \;=\; \frac{1}{b^2} \sum_{e, f = 0}^{b-1} h\bigl(M_{e, f}(x)\bigr)
   \]
   defines a finite-state Markov chain with rational transition probabilities (note that \(P_{\mathrm{MC}}\) acts on functions over \(S\), not on the \(p\)-group \(A_{b, p^k}\) where \(1/b^2\) is undefined). Therefore, the asymptotic bubble coverage share \(\mu(b, p^k)\)—the absorption probability into \(\mathcal{B}_{b, p^k} \cap S\)—is necessarily an exact rational number.
4. **Profinite inverse limit and structural contrast with LSD-first profinite automata.** Because \(w_P, w_R \to \infty\) as \(k \to \infty\), the compatible surjections \(A_{b, p^{k+1}} \twoheadrightarrow A_{b, p^k}\) have an inverse limit \(\widehat{A}_{b, p} = \varprojlim_k A_{b, p^k}\) that as a compact topological abelian group is simply the countable product \(\prod_{a, c \ge 0} (\mathbb{Z}_p \oplus \mathbb{Z}_p)\); all nontrivial algebraic dynamics reside in the finite-level filtration \(\{A_{b, p^k}\}\) and the continuous endomorphisms \(\widehat{M}_{e, f}\). This construction offers a structural counterpart—not a direct theorem import—to the 1D profinite automata constructed by Rowland and Yassawi (2015, *J. [cite: 159, 522, 523] Théor. Nombres Bordeaux*; 2017, *Adv. [cite: 159, 524] Appl. Math.*, arXiv:1403.7659), which build on the prime-power congruence and \(p\)-automaticity results of Denef and Lipshitz (1987) for algebraic power series and diagonals of rational functions [cite: 175, 423, 431] over the \(p\)-adic integers \(\mathbb{Z}_p\) (originally proved in one and several variables) and read digits least-significant-digit-first [cite: 277] (LSD-first); here, the automaton is natively 2D, most-significant-digit-first (top-down), and linear on finite abelian \(p\)-groups.

---

### The \(b \equiv 2 \pmod 4\) Single-Step \(\mathbb{F}_2\)-Obstruction Tower and Non-Split Extensions

The finite quotient \(A_{b, p^k}\) and its elementary abelian kernel filtration \(K_k = \ker(A_{b, p^k} \to A_{b, p^{k-1}}) \cong \mathbb{F}_p^{N_k}\) reveal the exact algebraic mechanism behind the phase transition at \((2, 8)\), explain why no \(\mathbb{Z}_2\)-valued conserved lift exists, and uncover an infinite universal hierarchy of single-step \(\mathbb{F}_2\)-obstructions governing all bases \(b \equiv 2 \pmod 4\).

#### Why No Multi-Step \(\mathbb{Z}_2\)-Lift Exists: Exact Diagonal Oscillation

At \(b = 2\), the coordinate \(P(2, 2) = X^2 Y^2 P\) and its companion \(R(1, 2) = X Y^2 R\) (both having deficit \(d = 2\)) first switch on at \(k = 3\) (\(m = 8\)). Evaluating the exact diagonal coefficient of \(P(2, 2)\) in \(P'(2, 2)\) from the closed-form coefficients \(c_2(b, 2, 0, f_0) = b^2\), \(c_1(b, 2, 0, f_0) = b f_0 + \binom{b}{2}\), and \(c_2(b, 2, 1, f_0) = b\binom{b}{2}\) gives, for every \(b \ge 2\),
\[
P'(2, 2)[P(2, 2)] \;=\; b^4 + \Bigl(B\bigl(b e_0 + \tbinom{b}{2}\bigr) + b\tbinom{b}{2}\Bigr)\Bigl(B\bigl(b f_0 + \tbinom{b}{2}\bigr) + b\tbinom{b}{2}\Bigr).
\]
At \(b = 2\), this evaluates to \(25, 31, 31, 41\) for \((e_0, f_0) = (0, 0), (0, 1), (1, 0), (1, 1)\). For **every** \(b \equiv 2 \pmod 4\), \(b^4 \equiv 0 \pmod 4\), \(B^2 \equiv 1 \pmod 4\), and \(b \equiv 2 \pmod 4\), yielding the universal congruence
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

The quotient \(A_{b, p^k}\) is minimal only among *coordinate-aligned* quotients. Unlike linear realization theory over arbitrary commutative rings—where observability–controllability duality can fail because injective module maps need not remain injective modulo maximal ideals (Rouchaleau, Wyman, and Kalman 1972 [cite: 525]; Sontag 1976, 1977 [cite: 526, 527, 528]; Brewer, Bunce, and Van Vleck 1986 [cite: 210, 529, 530]; established prior art)—exact observability minimization on the finite abelian \(p\)-group \(A_{b, p^k}\) is unconditionally solved by **Pontryagin duality**. [cite: 531, 532]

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
4. **Honest diagnosis of observability compression and the \((2, 16)\) computational bottleneck.** Observability minimization compresses odd-prime bases (\(-42.5\%\) reachable states at \((3, 3)\), \(-44.8\%\) at \((3, 9)\)), but compresses reachable orbits at \(b = 2\) by less than \(2\%\) (\(-1.7\%\) at \((2, 4)\), \(-0.63\%\) at \((2, 8)\)) because the framed orbit visits cosets of \(\mathcal{B}\) almost distinctly. For \((2, 16)\), although Theorem 4 establishes \(\Phi_4(B_4) = 0\), direct checks confirm no trapping inside \(\ker(\Phi_4)\) on \(K_4 / B_4\), and the Corollary gives the exact non-split quotient \(Q_4\), computing the exact rational share \(q_4\) on \(Q_4\) involves up to \(\sim 1.48 \times 10^6\) reachable states (and giant non-symmetric sparse strongly connected components—already \(93.9\%\) of \(A_{2, 4}\) lies in a single SCC). Linear observability minimization alone does not make exact rational solving on \(Q_4\) lightweight, and explaining why \(q_4 \approx 0.2138787\) is close to \(\frac{1}{2} \cdot \frac{17}{40} = 0.2125\) still requires controlling the entry distribution of the \(2^1\)-bit of \(\Phi_4\) upon hitting \(K_4\), which remains unproved.

---

### Open Conjectures, Tractable Benchmarks, and Falsification Conditions

The proven results above leave four sharp, falsifiable open questions and concrete tractable benchmarks:

1. **Universal reachability of trapping in framed \((b, 8)\) for all \(b \equiv 2 \pmod 4\) (Conjecture).** Theorems 3–4 and the Corollary prove unconditionally that \(Q_3(b) = A_{b, 4} \times \mathbb{F}_2\) is an exact quotient and \(\{\Phi_3 = 1\} \subset K_3(b)\) is a forward-invariant trapping hyperplane for every \(b \equiv 2 \pmod 4\). What remains open for \(b \ge 10\) is reachability: we conjecture that for every \(b \equiv 2 \pmod 4\), framed \(A_{b, 4}\) has bubble share \(1\) and the framed root in \(Q_3(b)\) reaches \((0, 1)\), giving \(\mu(b, 8) \in (0, 1)\). *Falsification:* finding any \(b \equiv 2 \pmod 4\) where every framed trajectory entering \(K_3(b)\) lands exclusively in \(\ker \Phi_3\). *Immediate tractable computation:* execute a sparse iterative or multi-modular linear solve on the already-enumerated \(108{,}032\)-state, \(3.89 \times 10^6\)-edge graph of \(Q_3(6)\) to extract the exact rational value of \(\mu(6, 8)\), and check whether framed \((6, 3)\) has bubble share \(1\) (which by the CRT coupling rule would imply \(\mu(6, 24) = \mu(6, 8)\)).
2. **Exact separation on \(K_k\) and asymptotic decay of \(\mu(2, 2^k)\) (Conjecture).** While Theorems 3–4 prove \(\Phi_k(B_k) = 0\) and non-split quotients \(Q_k\) for all \(k \ge 3\), two questions remain open for \(k \ge 5\): (i) is \(\Phi_k\) the *unique* common \(1\)-eigenvector on \(K_k\) (verified through \(k = 13\) at \(b = 2\)) and is \(\mathrm{basin}(B_k) = \ker \Phi_k\) for all \(k \ge 5\); and (ii) how does \(\mu(2, 2^k)\) decay as \(k \to \infty\)? Because each step \(k - 1 \to k\) imposes one new single-step \(\mathbb{F}_2\)-obstruction \(\Phi_k = 0\) (and *not* a single \(\mathbb{Z}_2\)-valued functional), geometric decay \(\mu(2, 2^k) = \Theta(2^{-k})\) would require the conditional probability of entering \(\ker \Phi_k\) (given entry into \(K_k\)) to stay bounded away from \(1\) and \(0\)—a statistical property of the non-split extensions \(Q_k\) that is not guaranteed by algebra alone (already at \(k = 3\), \(17/40 \neq 1/2\)). *Falsification:* finding a trapping state inside \(\ker \Phi_k \subset K_k\) at any \(k \ge 5\), or showing that conditional survival probabilities \(\mu(2, 2^k)/\mu(2, 2^{k-1})\) converge to \(1\) or \(0\). *Computational benchmark:* a multi-modular sparse rational solver on \(Q_4\) (or a genuinely nonlinear automaton minimization beyond linear observability) to determine the exact rational value of \(\mu(2, 16) \approx 0.2138787\).
3. **Absence of trapping without a common \(1\)-eigenvector outside \(b \equiv 2 \pmod 4\) (Conjecture).** Whenever \(p\) is odd or \(v_2(b) \ge 2\), the \(\Phi_k\) obstruction vanishes, and every tested case (\((3, 3)\), \((3, 9)\), \((2, 4)\), \((6, 4)\)) has bubble share \(1\). We conjecture that trapping in framed \((b, p^k)\) with \(p \mid b\) occurs only when \(p = 2\) and \(v_2(b) = 1\) (with \(k \ge 3\)). *Falsification and tractable benchmarks:* rather than the intractable \((3, 27)\) (\(|A| = 3^{34}\)) or \((4, 32)\) (\(|A| = 2^{53}\)), test framed \((4, 8)\) on \(A_{4, 8}/\mathcal{B}_{4, 8}\) (\(\log_2 |A| = 25\), outdegree \(16\)) and framed \((5, 25)\) on \(A_{5, 25}/\mathcal{B}_{5, 25}\) (where odd-prime observability compression is strong); discovering a positive-measure trapping set in either system would prove that trapping can arise via higher-dimensional forward-invariant subspaces avoiding \(\mathcal{B}_{b, p^k}\) without any common \(1\)-eigenvector on \(K_k\).
4. **Analytical uniqueness of \(\Phi_k\).** Proving analytically that the common \(1\)-eigenspace of \(\{M_{e_0, f_0}|_{K_k}\}\) has dimension \(1\) for all \(b \equiv 2 \pmod 4\) and \(k \ge 3\) (currently verified computationally up to \(k = 13\) for \(b = 2\)) remains an open linear-algebraic problem on the fixed infinite \(\mathbb{F}_2\)-matrices \(\mathcal{M}_{e_0, f_0}\).

## Evidence and Assessment

## 1. Key Strengths

1. **Rigorous algebraic lifting and universal finite jet quotients (Theorems 1–2).**
   Lifting the nonlocal prefix-sum recurrence of the $(b, m)$ ray-crossing operator to the free abelian jet space $\mathcal{J}$ yields a clean, well-defined $p$-adic trichotomy for prime-power moduli $p^k$ ($p \mid b$, $p \mid (b-1)$, and $p \nmid b(b-1)$). Both the baseline recurrences (verified independently against geometric ray-crossing simulations) and the closed-form 1D subdivision coefficients $c_i(b, j, s, f_0)$ (analytically confirmed via the hockey-stick identity and forward differences, and verified computationally for $b \in \{2, \dots, 6\}$, $s \in \{0, 1\}$, $0 \le j \le 5$) are sound. Theorems 1 and 2 establish exact closure and coordinate-aligned minimality for the quadratic-profile quotient $A_{b, p^k}$ ($p \mid b$) and linear-profile quotient $A'_{b, p^k}$ ($p \mid b - 1$); both proofs are analytically airtight and independently confirmed by BFS closure of exact integer matrices across 21 tuples ($p \mid b$) and 24 tuples ($p \mid b - 1$).

2. **Verified scaling laws, 2D $[b, b]$-automaticity, rationality of bubble shares, and CRT coupling.**
   - The asymptotic growth laws ($N_k \sim \pi k / r$, $\log_p |A_{b, p^k}| \sim \frac{\pi}{2} k^2 / r$ for $p \mid b$ versus $N'_k \sim k^2/(r')^2$, $\log_p |A'_{b, p^k}| \sim k^3/(3(r')^2)$ for $p \mid (b-1)$) and the elementary abelian kernel filtration $K_k \cong \mathbb{F}_p^{N_k}$ are verified.
   - Leading-zero prolongability $M_{0,0}(s_0) = s_0$ on the framed root, the resulting 2D $[b, b]$-automaticity (properly grounded in Salon 1986, 1987 and Allouche & Shallit 2003, Ch. 14), the $\mathrm{SL}_2(\mathbb{F}_p)$ no-bubble persistence for $p \mid (b-1)$, and the unconditional rationality of $\mu(b, p^k)$ via the finite-state Markov chain $P_{\mathrm{MC}}$ on $\mathbb{Q}^S$ absorbing into the bubble subgroup $\mathcal{B}_{b, p^k}$ are all rigorously established.
   - The Chinese Remainder Theorem coupling analysis correctly identifies shared-index diagonal dependence across prime-power factors (avoiding naive independence assumptions), derives Fréchet bounds, and establishes $\mu(b, m) = \mu(b, p_{i_0}^{k_{i_0}})$ when all other prime-power factors have bubble share $1$. Independent verification confirmed $\mu(6, 3) = 1$ ($113$ reachable states, $0$ trapping states), unconditionally validating the proposal's prediction $\mu(6, 24) = \mu(6, 8)$.

3. **Genuine structural novelty in the $b \equiv 2 \pmod 4$ obstruction tower (Theorems 3–4, Corollary, and Selection Rule).**
   - **Theorem 3** proves universally for all $b \equiv 2 \pmod 4$ and $k \ge 3$ that $\Phi_k = \sum_{a,c \ge 2,\, \binom{a}{2}+\binom{c}{2} < k} t(a, c) \in K_k^*$ is a common left $1$-eigenvector of all $b^2$ restricted endomorphisms $M_{e_0, f_0}|_{K_k}$, together with its exact deformation schedule across $k$. Independent computation confirmed both invariance and $\dim = 1$ uniqueness for $b = 2$ ($k = 3, \dots, 13$) and $b \in \{6, 10\}$ ($k = 3, 4, 5$).
   - **Theorem 4** proves analytically for all $b \equiv 2 \pmod 4$ and $k \ge 3$ that $\Phi_k(B_k) = 0$, making $\{\Phi_k = 1\} \subset K_k$ an unconditional forward-invariant trapping hyperplane disjoint from $\mathcal{B}_{b, 2^k}$. *(Note: the supplementary computational check of Theorem 4 for $b \in \{2, 6, 10\}, k = 3, \dots, 15$ was not independently re-executed, though the universal analytical proof is verified.)*
   - **The Corollary** proves the exact quotient extension hierarchy $0 \to \mathbb{F}_2 \to Q_k \to A_{b, 2^{k-1}} \to 0$ and the homological splitting dichotomy: universal canonical splitting $Q_3 \cong A_{b, 4} \times \mathbb{F}_2$ at $k = 3$ versus universal non-split extensions in $\mathrm{Ext}^1_{\mathbb{Z}}(\mathbb{Z}/2^{k-3}\mathbb{Z}, \mathbb{F}_2)$ for all $k \ge 4$.
   - **The Arithmetic Selection Rule** ($v_p(\binom{b}{2}) = r - \mathbf{1}_{p=2}$) rigorously explains why this single-step self-coupling survives modulo $p$ if and only if $p = 2, v_2(b) = 1$. All 12 reported common $1$-eigenspace dimensions across $(2, 8)$, $(6, 8)$, $(3, 9)$, $(3, 27)$, $(3, 81)$, $(5, 25)$, $(5, 125)$, $(6, 27)$, and $(4, 2^k)$ ($k \in \{2, 3, 4, 5\}$) were independently verified.

4. **Pontryagin-dual observability minimization and verified finite-level resolutions.**
   - Contrasting general commutative-ring realization theory (Rouchaleau, Wyman, and Kalman 1972; Sontag 1976, 1977; Brewer, Bunce, and Van Vleck 1986) with exact Pontryagin duality on finite abelian $p$-groups is accurate and yields the canonical minimal linear observable quotient $A_{b, p^k}/\mathcal{B}_{b, p^k}$ via the Dual-HNF pullback closure algorithm. All 40 ambient and quotient dimension entries ($N_k$, $\log_p |A|$, $\log_p |\mathcal{B}|$, $\log_p |A/\mathcal{B}|$) across the 10-row benchmark table were independently verified.
   - The resolution of $(2, 8)$ is independently verified across all four pillars: framed $A_{2,4}$ has $3{,}503$ reachable states all reaching $0$, $\mathrm{basin}(B_3) = \ker \Phi_3$ on $K_3$, $Q_3(2)$ has $7{,}006$ reachable states, and double-precision linear solving reproduces $17/40 = 0.425$ (residual $9.55 \times 10^{-15}$; exact rational arithmetic was not independently re-executed). The extension to arbitrary starting pictures in $(2, 8)$ (universal reachability to $0$ on $A_{2,2}$ and $K_2$, and one-step annihilation of $\mathcal{B}_{2,4}$) is independently verified.
   - Positive-measure trapping in framed $(6, 8)$ is independently verified: $54{,}016$ reachable states in $A_{6,4}$ all reach $0$, $\mathrm{basin}(B_3(6)) = \ker \Phi_3$, and $Q_3(6)$ has $108{,}032$ reachable states hitting both $(0, 0)$ and $(0, 1)$ at depth $3$ (trapping measure $\ge 1/46{,}656$).
   - Non-trapping benchmarks for $(2, 2)$, $(2, 4)$, $(3, 3)$, $(3, 9)$ ($46{,}943$ reachable in $A$, $25{,}909$ in $A/\mathcal{B}$, $0$ trapping, share $1$), and $(6, 4)$ are independently verified, and independent checks additionally verified $\mathrm{basin}(B_5) = \ker \Phi_5$ at $b = 2, k = 5$ and bubble share $1$ for framed $(4, 8)$ ($21{,}054$ reachable states in $A_{4,8}/\mathcal{B}_{4,8}$).
   - *Unverified quantitative entries:* Full-graph reachable and trapping counts for $(2, 8)$ in $A$ and $A/\mathcal{B}$ ($743{,}748$, $739{,}032$, $33{,}071$) and the $(2, 16)$ numerical share $\approx 0.2138787$ (cited from `co-scientist-brief.md`) were not independently recomputed.

5. **Literature grounding and epistemic discipline.**
   Connections to multidimensional automatic sequences, profinite automata (Denef & Lipshitz 1987; Rowland & Yassawi 2015, 2017, properly framed as a structural contrast rather than a theorem import), and linear systems over commutative rings are accurately attributed, and the proposal generally maintains a clear boundary between proved theorems, finite-level computations, and open conjectures while candidly diagnosing negative findings such as $< 2\%$ observability compression at $b = 2$.

---

## 2. Prioritized Issues

### [CRITICAL]
No critical flaws found.

### [MAJOR]

1. **Invalid analytical proof of non-existence of $\mathbb{Z}/4\mathbb{Z}$- and continuous $\mathbb{Z}_2$-valued conserved lifts of $\Phi_3$.**
   While the diagonal congruence $P'(2, 2)[P(2, 2)] \equiv 1 + 2(e_0 + f_0) \pmod 4$ for $b \equiv 2 \pmod 4$ and the computational Smith Normal Form collapse of the coinvariants of $\ker(A_{2, 2^k} \to A_{2, 4})$ to $\mathbb{Z}/2\mathbb{Z}$ for $k \in \{3, 4, 5, 6\}$ are both verified, the analytical argument that this diagonal sign oscillation alone makes a $\mathbb{Z}/4\mathbb{Z}$-valued or continuous $\mathbb{Z}_2$-valued lift of $\Phi_3 \pmod 2$ algebraically impossible is **false**. Computing the full column of $[P(2, 2)]$ in $\ker(A_{b, 2^k} \to A_{b, 4})$ for $b \in \{2, 6\}$ shows that at $k = 4$, off-diagonal terms are present whose parity dependence on $(e_0, f_0)$ is left unchecked; decisively, at $k \ge 5$ (and hence on the inverse limit $\ker(\widehat{A}_{b,2} \to A_{b,4})$), the column acquires the off-diagonal terms $(1 - f_0)P(2, 3) + (1 - e_0)P(3, 2) \pmod 2$. Assigning weight $1$ to $[P(2, 2)], [R(1, 2)]$ and weight $2$ to $[P(2, 3)], [P(3, 2)]$ yields a valid $\mathbb{Z}/4\mathbb{Z}$-lift $\psi$ of $\Phi_3 \pmod 2$ for which the off-diagonal contribution $2(1 - f_0) + 2(1 - e_0) \equiv 2(e_0 + f_0) \pmod 4$ exactly cancels the diagonal oscillation, giving $\psi(M_{e_0, f_0}([P(2, 2)])) \equiv \psi([P(2, 2)]) \pmod 4$ for all $(e_0, f_0) \in \{0, 1\}^2$.

2. **Computational intractability of the proposed $Q_4$ benchmark for exact $\mu(2, 16)$ and super-exponential barrier for $k \ge 5$.**
   Because $\log_2 |A_{2, 2^k}| \sim \frac{\pi}{2} k^2$ and linear observability minimization compresses $b = 2$ orbits by less than $2\%$, the proposed benchmark of running a "multi-modular sparse rational solver on $Q_4$" ($\sim 1.48 \times 10^6$ reachable states, $\sim 5.95 \times 10^6$ edges, dominated by a giant non-symmetric strongly connected component) to extract exact $\mu(2, 16)$ faces severe algorithmic barriers. First-principles sparse LU testing on the much smaller $A_{2, 4}$ graph ($3{,}502$ non-absorbing states, $93.9\%$ in one SCC) already produces a $122.3\times$ fill-in ratio ($17.3\%$ dense), implying catastrophic $\Omega(N^2)$ fill-in (terabytes of RAM) for sparse LU on $Q_4$. Matrix-free Krylov methods (Block Wiedemann/Lanczos) over $\mathbb{F}_q$ require $\approx 1.76 \times 10^{13}$ modular operations *per prime*, with no a priori denominator bound to cap the number of primes (pushing total cost to $10^{15}$–$10^{17}$ operations). The alternative invoked by the proposal—"a genuinely nonlinear automaton minimization beyond linear observability"—is completely under-specified, with no algorithm, memory model, or compression guarantee. At $k \ge 5$, $|A_{2, 2^k}|$ explodes super-exponentially ($2^{82}$ at $k = 5$, $2^{108}$ at $k = 6$, $2^{143}$ at $k = 7$) and backward BFS on $K_k/B_k$ hits an exponential wall by $k = 7$–$8$, leaving both exact $\mu(2, 16)$ and the asymptotic decay of $\mu(2, 2^k)$ unresolved.

3. **Overstated tractability of exact rational extraction of $\mu(6, 8)$ on $Q_3(6)$.**
   Open Conjecture 1 describes extracting the exact rational value of $\mu(6, 8)$ on the $108{,}032$-state, $3.89 \times 10^6$-edge graph of $Q_3(6)$ via "a sparse iterative or multi-modular linear solve" as an "immediate tractable computation." This conflates floating-point iterative solvers (which are fast but cannot certify an exact rational value without an a priori denominator bound) with exact multi-modular linear solving. With outdegree $36$ ($9\times$ denser than $A_{2, 4}$) and a giant SCC, sparse LU over $\mathbb{F}_q$ suffers prohibitive fill-in, while Wiedemann requires $\approx 8.4 \times 10^{11}$ modular operations per prime with no proved denominator bound.

4. **Severe state-space explosion in the proposed "tractable benchmark" $(5, 25)$.**
   Open Conjecture 3 pairs framed $(5, 25)$ on $A_{5, 25}/\mathcal{B}_{5, 25}$ with $(4, 8)$ as a tractable benchmark on the strength of odd-prime observability compression. While first-principles verification confirms $(4, 8)$ is genuinely lightweight ($21{,}054$ reachable states in $A_{4,8}/\mathcal{B}_{4,8}$), $(5, 25)$ still has an ambient observable quotient of $5^{12} = 244{,}140{,}625$ states with outdegree $25$. Direct BFS from the framed root exhibits near-maximal early branching ($1$ state at depth $0$, $24$ at depth $1$, $580$ at depth $2$, and $> 30{,}000$ visited states after expanding only $725$ nodes at depth $3$), indicating an exhaustive reachability search of $10^7$–$10^8$ states and $10^8$–$10^9+$ edges—orders of magnitude beyond $(4, 8)$ or $(3, 9)$.

### [MINOR]

1. **Omitted shift $(\delta_x, \delta_y)$ in the prose statement of the jet expansion.**
   The prose summary of the axis-factorized expansion states that $(X^a Y^c P')$ and $(X^a Y^c R')$ expand in terms of parent jets $P(u, v), R(u, v)$ with $0 \le u \le a, 0 \le v \le c$ and coefficients $c_u(b, a, s_x, e_0)\, c_v(b, c, s_y, f_0)$, omitting both the shift $(\delta_x, \delta_y) \in \{0, 1\}^2$ (parent indices reach $(a + 1, c + 1)$) and the scalar prefactor $\alpha$. The subsequent proof of Theorem 1 uses the correct shifted indices.

2. **Off-by-one maximum BFS depth on $Q_3(6)$ and omitted depth-3 trapping witness.**
   The proposal reports a maximum BFS depth of $7$ on $Q_3(6)$, whereas independent exact BFS from the framed root (under the same $0$-indexed convention that places $(0, 0)$ and $(0, 1)$ at depth $3$) yields a maximum depth of **$6$**, with exact level counts `(1, 29, 684, 12799, 59635, 33915, 969)` summing to $108{,}032$. Additionally, the explicit depth-3 child word witnessing entry into $(0, 1)$ is not stated.

3. **Omitted prerequisite in the $Q_4$ reduction for $\mu(2, 16)$.**
   The proposal asserts that $Q_4 = A_{2, 16}/\ker \Phi_4$ captures exact $\mu(2, 16)$ without checking or stating that reachable states in $\mathcal{B}_{2, 8}$ necessarily reach $0 \in A_{2, 8}$ (required so that mod-$8$ bubbles must enter $K_4 = \pi_4^{-1}(0)$). Independent computation verified that $M_{e, f}(\mathcal{B}_{2, 8}) = \{0\}$ in one step, so the conclusion holds, but the justification omits a required logical step.

4. **Unacknowledged scope tension between Composite-Coupling Case 3 and Conjecture 3.**
   The architecture highlights Case 3 of composite coupling (two or more prime factors $p_i \mid b$ each having bubble share strictly in $(0, 1)$) as one of three main quantitative regimes, yet Conjecture 3 conjectures that trapping on framed pages with $p \mid b$ occurs only when $p = 2, v_2(b) = 1$. Since any base $b$ has at most one even prime factor, Conjecture 3 renders Case 3 vacuous on all framed pages without noting this tension.

5. **Overstated phrasing on non-automaticity in the $p \nmid b(b-1)$ regime.**
   The statement *"Two regimes are finite-state automatic, and only one is expansive"* mildly overstates what is proved: non-closure of any finite jet quotient on the free jet space $\mathcal{J}$ does not by itself prove that the specific 2D sequence generated from the framed root has an infinite $[b, b]$-kernel (i.e., is non-$[b, b]$-automatic).

6. **Descriptive-only role of the profinite inverse limit and absence of positive dynamical mechanisms outside $b \equiv 2 \pmod 4$.**
   Because $\widehat{A}_{b, p} \cong \prod_{a, c \ge 0} (\mathbb{Z}_p \oplus \mathbb{Z}_p)$ is topologically a trivial countable product and no continuous $\mathbb{Z}_2$-valued conserved functional is established, the profinite inverse limit serves only as conceptual framing rather than an active analytical or computational tool. Similarly, outside $p = 2, b \equiv 2 \pmod 4$, the framework provides no positive dynamical mechanism explaining why framed pages should achieve bubble share $1$, beyond observing that common $1$-eigenvectors on $K_k$ vanish.

7. **Localized precision and wording slips in benchmarks, algorithms, and falsification criteria.**
   - *SCC percentage for $A_{2, 4}$:* The text states that "$93.9\%$ of $A_{2, 4}$ lies in a single SCC", whereas $3{,}288 / 3{,}503 = 93.86\%$ is the fraction of the *framed reachable subgraph*, not of the full $524{,}288$-state group $A_{2, 4}$.
   - *HNF coordinates:* In the Dual-HNF algorithm, the surviving rows ($r_{i, i} < p^k$) generate the dual submodule $C$ and yield an injective embedding of $A_{b, p^k}^{\mathrm{obs}}$ into $(\mathbb{Z}/p^k\mathbb{Z})^m$ with $0$ as the unique bubble state, but unlike Smith Normal Form they need not form independent cyclic coordinates.
   - *Arbitrary starting pictures in $(2, 8)$:* Describing the bubble share of every arbitrary starting picture as "its absorption probability into $(0, 0)$ in $A_{2, 4} \times \mathbb{F}_2$" treats a level-$n_0$ starting picture as a single state, whereas it comprises $2^{2n_0}$ distinct cells whose bubble share is the uniform average of their individual absorption probabilities.
   - *Falsification remarks in Conjectures 1 and 3:* Conjecture 1's falsification criterion covers only non-reachability of $\{\Phi_3 = 1\}$ and omits the possibility that framed $A_{b, 4}$ already has bubble share $< 1$ (which would falsify the first clause of the conjecture). Conjecture 3's falsification remark refers to "higher-dimensional forward-invariant subspaces avoiding $\mathcal{B}_{b, p^k}$", whereas no linear subspace can avoid $\mathcal{B}_{b, p^k}$ because $0 \in \mathcal{B}_{b, p^k}$ (any trapping set must be a forward-invariant subset, such as an affine coset or nonlinear closed communicating class).

## Individual Reviews

### Reason for Winning

The reference idea was considered superior to competing proposals primarily because it replaces finite-level heuristics, unproved conjectures, and fragile cross-disciplinary extensions with complete, universal analytical proofs and disciplined mathematical precision.

Key reasons for its stronger evaluation include:

* **Universal Proofs of the Core Algebraic Structure:** Rather than relying on finite-level checks or crude box bounds, the proposal universally proves closure and coordinate-aligned minimality for all $b \ge 2$, primes $p$, and $k \ge 1$ in both the $p \mid b$ regime (quadratic precision profile $A_{b, p^k}$) and the $p \mid (b-1)$ regime (linear precision profile $A'_{b, p^k}$ with $\mathrm{SL}_2(\mathbb{F}_p)$ no-bubble persistence). It also derives exact closed-form subdivision coefficients $c_i(b, j, s, f_0)$ for all orders.
* **Complete Resolution of the $b \equiv 2 \pmod 4$ Obstruction Tower:** Where competing ideas left general-$k$ invariants as open conjectures or verified them only for small $(b, k)$, the reference idea analytically proves the exact deformed $\mathbb{F}_2$-invariant functional $\Phi_k$, its deformation schedule across $k$, and universal bubble annihilation $\Phi_k(B_k) = 0$ (yielding the forward-invariant trapping hyperplane $\{\Phi_k = 1\}$) for all $b \equiv 2 \pmod 4$ and all $k \ge 3$. It further proves the homological splitting dichotomy: $Q_3 \cong A_{b,4} \times \mathbb{F}_2$ splits canonically at $k=3$, whereas $Q_k$ is a non-split $\mathrm{Ext}^1_{\mathbb{Z}}(\mathbb{Z}/2^{k-3}\mathbb{Z}, \mathbb{F}_2)$ extension for all $k \ge 4$.
* **Exact Arithmetic Selection Rule:** By deriving $v_p(\binom{b}{2}) = r - \mathbf{1}_{p=2}$, the proposal pinpoints $p = 2, v_2(b) = 1$ ($b \equiv 2 \pmod 4$) as the exact arithmetic condition for self-coupling survival. This avoids the errors of competing proposals that misattributed trapping to all even bases (which is refuted at $b = 4$) or conjectured that trapping is unique to $b = 2$ (missing composite even bases like $b = 6$, where the reference idea rigorously proves positive-measure trapping at $(6, 8)$).
* **Clean Algebraic Hygiene and Composite Coupling:** It maintains a sharp distinction between the ambient coordinate-aligned quotient $A_{b, p^k}$ and its Pontryagin-dual minimal observable quotient $A_{b, p^k}/\mathcal{B}_{b, p^k}$, avoiding the conflations between primal and dual actions, ambient and observable quotients, and $(P, T_0)$ vs. $(P, R)$ that appeared in other proposals. It also establishes rigorous Chinese Remainder Theorem (CRT) coupling rules for composite moduli and extends the $17/40$ resolution of $(2, 8)$ to arbitrary starting pictures.
* **Parsimony and Epistemic Discipline:** The proposal clearly separates established literature, proved theorems, verified finite-level computations, and falsifiable open conjectures. By staying focused on the 2D $p$-adic jet architecture, it avoids the refuted claims, undefined symbols, contradicted causal explanations, and unsubstantiated proof-status claims that undermined broader but less rigorous competitors.

## How this idea was made

**Derived from:**

- Use a p-adic jet trichotomy to explain the 17/40 bubble share (`nice-marigold-snail`): `cosci/run-1/abandoned/use-a-p-adic-jet-trichotomy-to-explain-the-17-40-bubble-shar-2a5a29e0.md`

**Ideas derived from this one:**

- Local Jet-Space Architecture and p-Adic Valuation Trichotomy Govern Ray-Crossing Dynamics (`noble-hyacinth-rabbit`): `cosci/run-1/high-potential/local-jet-space-architecture-and-p-adic-valuation-trichotomy-1d09c70a.md`
- Analyze Conant gasket bubble shares using p-adic jet trichotomy and composite coupling (`willing-rose-orca`): `cosci/run-1/high-potential/analyze-conant-gasket-bubble-shares-using-p-adic-jet-trichot-1b25cde7.md`
- p-Adic Jet Trichotomy and Composite Coupling Govern Conant Gasket Bubbles (`harmonious-lime-abalone`): `cosci/run-1/high-potential/p-adic-jet-trichotomy-and-composite-coupling-govern-conant-g-ec57ab60.md`
- Use p-Adic Jet Quotients to Analyze Conant Gasket Bubble Coverage (`jaunty-butter-emu`): `cosci/run-1/high-potential/use-p-adic-jet-quotients-to-analyze-conant-gasket-bubble-cov-36a8aae4.md`
- Study Nielsen transvections and nilpotent cocycle automaticity in the Conant gasket (`respectful-fiery-roadrunner`): `cosci/run-1/abandoned/study-nielsen-transvections-and-nilpotent-cocycle-automatici-b387935a.md`
- Apply p-adic jet trichotomy and coordinate-aligned quotients to study Conant gaskets (`authentic-citron-bobcat`): `cosci/run-1/high-potential/apply-p-adic-jet-trichotomy-and-coordinate-aligned-quotients-d4aa82f7.md`

## References
<!-- citation_style: ieee -->

[159] E. Rowland and R. Yassawi, [**Algebraic power series and their automatic complexity II: modulo prime powers**](https://arxiv.org/abs/2408.00750), *arxiv.org*, 2024.

[164] E. Charlier, T. Karki, and M. Rigo, [**Multidimensional Generalized Automatic Sequences and Shape-symmetric   Morphic Words**](https://arxiv.org/abs/0907.0615), *arxiv.org*, 2009.

[175] E. Rowland and R. Yassawi, [**Automatic congruences for diagonals of rational functions**](https://arxiv.org/abs/1310.8635), *arxiv.org*, 2013. 10.5802/jtnb.901

[210] D. Alpay, D. Levanony, and A. Pinhas, [**Linear State space theory in the white noise space setting**](https://arxiv.org/abs/0911.2574), *arxiv.org*, 2009.

[277] [**Profinite automata - arXiv**](https://arxiv.org/html/1403.7659v4), *arxiv.org*.

[353] Z.-X. Wen and W. Wu, [**Hankel determinants of the Cantor sequence**](https://arxiv.org/abs/1407.3578), *arxiv.org*, 2014. 10.1360/012014-53

[423] E. Rowland, M. Stipulanti, and R. Yassawi, [**An elementary proof of Bridy's theorem**](https://arxiv.org/abs/2308.10977), *arxiv.org*, 2023. 10.1016/j.ffa.2025.102621

[431] S. Yurkevich, [**Diagonal Representation of Algebraic Power Series: A Glimpse Behind the Scenes**](https://arxiv.org/abs/2010.14386), *arxiv.org*, 2020.

[498] E. Rowland and J. Shallit, [**Automatic sets of rational numbers**](https://arxiv.org/abs/1110.2382), *arxiv.org*, 2011. 10.1142/S0129054115500197

[519] [**Fréchet inequalities - Wikipedia**](https://en.wikipedia.org/wiki/Fr%C3%A9chet_inequalities), *wikipedia.org*.

[520] C. D. Greenman, S. L. Cooke, J. Marshall, M. R. Stratton, and P. J. Campbell, [**Modeling the evolution space of breakage fusion bridge cycles with a stochastic folding process**](https://www.ncbi.nlm.nih.gov/pmc/articles/PMC4702116/), *Journal of Mathematical Biology*, 2012. 10.1007/s00285-015-0875-2

[521] L. Schaeffer and J. Shallit, [**The Critical Exponent is Computable for Automatic Sequences**](https://arxiv.org/abs/1104.2303), *arxiv.org*, 2011. 10.4204/EPTCS.63.29

[522] E. Rowland, R. Yassawi, and C. Krattenthaler, [**Lucas congruences for the Ap\'ery numbers modulo $p^2$**](https://arxiv.org/abs/2005.04801), *arxiv.org*, 2020.

[523] A. Straub, [**Gessel-Lucas congruences for sporadic sequences**](https://arxiv.org/abs/2301.12248), *arxiv.org*, 2023.

[524] [**Currently browsing: Items authored or edited by Reem Yassawi - Open Research Online**](https://oro.open.ac.uk/view/person/ry652.html), *open.ac.uk*.

[525] [**Algebraic Structure of Linear Dynamical Systems. III. Realization Theory Over a Commutative Ring - PubMed**](https://pubmed.ncbi.nlm.nih.gov/16592029/), *nih.gov*.

[526] [**Eduardo SONTAG | Distinguished University Professor | PhD | Northeastern University, Boston | NEU | Bioengineering and Electrical and Computer Engineering | Research profile - Page 10 - ResearchGate**](https://www.researchgate.net/profile/Eduardo-Sontag/10), *researchgate.net*.

[527] [**systems over rings - Sontag Lab**](https://sontaglab.org/PUBDIR/Keyword/SYSTEMS-OVER-RINGS.html), *sontaglab.org*.

[528] [**Publications 1976 - Sontag Lab**](https://sontaglab.org/PUBDIR/Year/1976.html), *sontaglab.org*.

[529] D. Alpay and G. Salomon, [**Non-commutative stochastic distributions and applications to linear   systems theory**](https://arxiv.org/abs/1209.4580), *arxiv.org*, 2012.

[530] [**Linear systems over commutative rings James W. Brewer, John W ...**](https://www.ebay.de/itm/128192987655), *ebay.de*.

[531] Y. L. Liu, [**Abelian duality in topological field theory**](https://arxiv.org/abs/2112.02199), *arxiv.org*, 2021. 10.1007/s00220-022-04527-2

[532] B. de Smit and P. Solomatin, [**A remark On Abelianized Absolute Galois Group of Imaginary Quadratic   Fields**](https://arxiv.org/abs/1703.07241), *arxiv.org*, 2017.

