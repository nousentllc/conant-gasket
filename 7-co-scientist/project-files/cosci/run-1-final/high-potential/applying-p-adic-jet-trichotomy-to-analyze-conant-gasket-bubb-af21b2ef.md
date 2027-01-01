# Applying p-Adic Jet Trichotomy to Analyze Conant Gasket Bubble Dynamics

**Goal:** Abstract & Intersectional Structure of the Conant Gasket
**Status:** HIGH POTENTIAL
**Review score:** 4.0 / 5
**Tournament record:** 3 won, 4 lost of 7
**Generated on:** December 31, 2026

---

> ### Agent Insights
>
> The evaluation demonstrates a solid mathematical structure that classifies parameter regimes using algebraic methods and verified benchmarks. The analysis yields valuable insights into structural transitions across different parameter spaces. Nevertheless, certain analytical deductions concerning conserved quantities lack generalizability across higher-order cases, and significant computational scaling barriers limit exhaustive verification for larger parameter values. Addressing these challenges and refining theoretical links for higher-dimensional generalizations will be important for fully supporting the proposed conjectures.

## Abstract

The proposed framework lifts the $(b, m)$ ray-crossing dynamics to an infinite jet space of iterated row and column prefix sums, using the Chinese Remainder Theorem to decompose composite moduli and revealing a $p$-adic trichotomy across prime-power moduli $p^k$: when $p \nmid b(b-1)$ no finite jet quotient closes and top-edge-nonzero configurations remain bubble-free; when $p \mid (b-1)$ the jets truncate to a finite abelian $p$-group quotient $A'_{b, p^k}$ with a linear precision profile that is 2D $[b, b]$-automatic yet still bubble-free via $\mathrm{SL}_2(\mathbb{F}_p)$; and when $p \mid b$ they truncate to a minimal coordinate-aligned finite $p$-group quotient $A_{b, p^k}$ with a quadratic precision profile, guaranteeing exact rational bubble shares via Markov absorption into a bubble subgroup $\mathcal{B}_{b, p^k}$ (with composite shares governed by coupled absorption on the product automaton). For $b \equiv 2 \pmod 4$, a sign oscillation modulo $4$ on the leading critical jet $X^2 Y^2 P$ rules out any continuous $\mathbb{Z}_2$-valued conserved lift and instead yields an explicit hierarchy of single-step $\mathbb{F}_2$-invariant functionals $\Phi_k$ on the kernel filtration $K_k = \ker(A_{b, 2^k} \to A_{b, 2^{k-1}})$ that vanish on bubbles and carve out forward-invariant trapping hyperplanes $\{\Phi_k = 1\}$, producing exact quotients $Q_k = A_{b, 2^k} / \ker \Phi_k$ that split at $k = 3$ and form non-split extensions for $k \ge 4$. Combined with Pontryagin-dual Hermite Normal Form observability minimization ($A_{b, p^k}/\mathcal{B}_{b, p^k}$), this machinery rigorously explains the $17/40$ bubble share at $(2, 8)$ across both framed and arbitrary initial conditions, proves positive-measure trapping at $(6, 8)$ and bubble-completeness at $(3, 9)$, and leads to falsifiable conjectures on universal trapping for $b \equiv 2 \pmod 4$ at $m = 8$, the asymptotic decay of $\mu(2, 2^k)$, the absence of trapping when $p$ is odd or $4 \mid b$, and a $m = 2^{d+1}$ trapping threshold law for $d$-dimensional cubical generalizations.

## Attributes

| Attribute | Value |
|---|---|
| Mathematical Framework | p-Adic Dynamics |
| Evidence Strength | 5 |
| Correctness | 4 |
| Novelty | 4 |
| Feasibility | 2 |

## Core Hypothesis and Innovations

### Structural Architecture: The \(p\)-Adic Jet Trichotomy and Composite Coupling

In the planar construction of `co-scientist-brief.md`, each cell \((p, q)\) at level \(n\) carries cumulative top-edge and left-edge sums \((P, R) \in (\mathbb{Z}/m\mathbb{Z})^2\) that evolve across one subdivision via two nonlocal strict prefix-sum operators: \(X\) along rows and \(Y\) along columns. Because these update rules are \(\mathbb{Z}\)-linear, the Chinese Remainder Theorem decomposes the dynamics modulo \(m = \prod_{i=1}^s p_i^{k_i}\) into a direct product over prime-power factors \(p_i^{k_i} \parallel m\), and a cell is a bubble modulo \(m\) if and only if it is simultaneously a bubble modulo every \(p_i^{k_i}\).

Rather than tracking the entire \(b^n \times b^n\) grid, attach to each cell the infinite jet vector of all iterated prefix sums of \(P\) and \(R\). Expanding iterated prefix sums along a subdivided axis expresses every child jet as a finite integer linear combination of parent jets, with leading upward-coupling coefficients proportional to powers of \(b\) and \(B = b - 1\). For a fixed prime-power modulus \(p^k\), this splits the parameter space into three regimes:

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
1. **Coprime non-contracting regime (\(p \nmid b(b - 1)\)).** Both \(b\) and \(B\) are \(p\)-adic units, so upward jet coupling never truncates. Any bubble forces an infinite chain of vanishing vertical prefix sums, recovering the arbitrary-boundary no-bubble theorem of `co-scientist-brief.md`.
2. **Coprime contracting regime (\(p \mid b - 1\)).** Because \(v_p(B) \ge 1\) while \(p \nmid b\), powers of \(B\) truncate the jet space at finite order for every \(k \ge 1\), yielding a finite abelian \(p\)-group tree automaton \(A'_{b, p^k}\) whose bit-length grows cubically in \(k\). Despite this finite-state truncation and 2D \([b, b]\)-automaticity, every framed page stays completely bubble-free for all \(k \ge 1\): the canonical reduction modulo \(p\) maps any bubble modulo \(p^k\) to a bubble modulo \(p\), where the child maps lie in \(\mathrm{SL}_2(\mathbb{F}_p)\) and preserve \((P, R) \not\equiv (0, 0) \pmod p\).
3. **Non-coprime contracting regime (\(p \mid b\)).** Because \(v_p(b) \ge 1\) while \(p \nmid B\), powers of \(b\) truncate the jet space along a quadratic precision boundary, yielding a smaller finite abelian \(p\)-group quotient \(A_{b, p^k}\) whose bit-length grows quadratically in \(k\). Bubbles can form here, and their asymptotic Lebesgue measure \(\mu(b, p^k)\) is necessarily an exact rational number.

**Quantitative coupling for composite moduli.** For composite \(m = \prod_{i=1}^s p_i^{k_i}\), let \(E_i\) be the event that an i.i.d. uniform infinite child word \(\omega = ((e_1, f_1), (e_2, f_2), \dots)\) produces a bubble modulo \(p_i^{k_i}\). Then \(\mu(b, m) = \mathbb{P}(\bigcap_{i=1}^s E_i)\). Because all prime-power components are driven by the *same* shared child coordinates \((e_n, f_n)\) on the diagonal of the product automaton, the events \(E_i\) are generally coupled rather than independent, so \(\mu(b, m)\) need not equal \(\prod_i \mu(b, p_i^{k_i})\). Three exact cases govern composite shares:
- If any \(p_i \nmid b\), then \(\mu(b, p_i^{k_i}) = 0\) on framed pages, forcing \(\mu(b, m) = 0\).
- If every \(p_i \mid b\) and \(\mu(b, p_j^{k_j}) = 1\) for all \(j \neq i_0\), then \(\mathbb{P}(E_j) = 1\) for all \(j \neq i_0\), so without any independence assumption \(\mu(b, m) = \mu(b, p_{i_0}^{k_{i_0}})\).
- If two or more prime-power factors dividing \(b\) each have shares strictly in \((0, 1)\), then \(\mu(b, m)\) remains an exact rational number determined by joint absorption on \(\prod_{i=1}^s A_{b, p_i^{k_i}}\), bounded unconditionally by the Fréchet inequalities \(\max\bigl(0, \sum_{i=1}^s \mu(b, p_i^{k_i}) - (s - 1)\bigr) \le \mu(b, m) \le \min_i \mu(b, p_i^{k_i})\).

---

### Exact Finite Jet Quotients: Closed-Form Coefficients and Universal Proofs

Let \(\mathcal{J}\) be the free abelian group on formal jet symbols \(\{X^a Y^c P,\; X^a Y^c R\}_{a, c \ge 0}\), abbreviated \(P(a, c)\) and \(R(a, c)\). Expanding the baseline recurrences of `co-scientist-brief.md` with \(B = b - 1\) and child indices \(0 \le e, f < b\) gives
\[
R' = R + B(XP) + eP, \qquad
P' = P + B(YR) + B^2(XYP) + eB(YP) + fR + fB(XP) + efP.
\]
Every summand has the factorized form \(\alpha \binom{e}{s_x} \binom{f}{s_y} (X^{\delta_x} Y^{\delta_y} Q)\) with \(s_x, s_y \in \{0, 1\}\) and \((\delta_x, \delta_y) \in \{0, 1\}^2\). Because \(X\) and \(Y\) act on independent axes and commute, applying the 1D subdivision expansion along each axis expresses \((X^a Y^c P')(bp + e_0, bq + f_0)\) and \((X^a Y^c R')(bp + e_0, bq + f_0)\) as exact integer linear combinations of parent jets \(P(u, v)\) and \(R(u, v)\) (\(0 \le u \le a\), \(0 \le v \le c\)) with axis-factorized coefficients \(c_u(b, a, s_x, e_0)\, c_v(b, c, s_y, f_0)\).

#### Closed-Form Subdivision Coefficients

For any row function \(F\) and \(G(bk + f) = \binom{f}{s} F(k)\) with \(s \in \{0, 1\}\), the iterated strict prefix sum satisfies \((Y^j G)(bq + f_0) = \sum_{i=0}^j c_i(b, j, s, f_0) (Y^i F)(q)\). Applying the hockey-stick identity and summation by parts to the block contribution \(g_s(d) = \sum_{f=0}^{b-1} \binom{f}{s} \binom{bd + f_0 - f - 1}{j - 1}\) and expanding in the Newton basis \(\binom{d - 1}{i - 1}\) via forward differences gives exact closed forms for all \(j \ge 0\), \(0 \le i \le j\), and \(0 \le f_0 < b\) (with convention \(c_{-1} := 0\)):
\[
c_i(b, j, 0, f_0) = \sum_{t=0}^{i} (-1)^{i - t} \binom{i}{t} \binom{bt + f_0}{j}, \qquad
c_i(b, j, 1, f_0) = c_i(b, j + 1, 0, f_0) - b\, c_{i - 1}(b, j, 0, f_0).
\]
In particular:
- The block-\(q\) coefficient is \(c_0(b, j, s, f_0) = \binom{f_0}{j + s}\) for all \(j \ge 0, s \in \{0, 1\}\).
- The leading coefficients are \(c_j(b, j, 0, f_0) = b^j\) (\(j \ge 0\)) and \(c_j(b, j, 1, f_0) = \binom{b}{2} b^{j-1}\) (\(j \ge 1\), with \(c_0(b, 0, 1, f_0) = f_0\)).
- The sub-leading \(s = 0\) coefficient is
\[
c_{j-1}(b, j, 0, f_0) = b^{j-1} f_0 + \binom{b}{2} b^{j-2}(j - 1) \qquad (j \ge 2), \qquad c_0(b, 1, 0, f_0) = f_0.
\]
*(Provenance: analytically derived from the hockey-stick identity and summation by parts, and verified against direct iterated prefix-sum evaluation for \(b \in \{2, 3, 4, 5, 6\}\), \(s \in \{0, 1\}\), \(0 \le j \le 5\), and all \(0 \le f_0 < b\).)*

#### Theorem 1 (Minimal Coordinate-Aligned Jet Quotient for \(p \mid b\))

*Fix integers \(b \ge 2\), a prime \(p \mid b\) with \(r = v_p(b) \ge 1\), and \(k \ge 1\). Define the deficit functions \(d_P(a, c) = \binom{a}{2} + \binom{c}{2}\) and \(d_R(a, c) = \binom{a+1}{2} + \binom{c}{2}\), and the precision profile*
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
- *Closure.* Notice \(d_P(a + 1, c) = d_R(a, c)\). Well-definedness of \(M_{e_0, f_0}\) requires \(v_p(C_{\mathrm{term}}) + w_Q(\alpha, \gamma) \ge w_{Q'}(a, c)\) whenever \(w_{Q'}(a, c) > 0\); a sufficient condition (independent of \(k\)) is \(v_p(C_{\mathrm{term}}) \ge r\bigl(d_Q(\alpha, \gamma) - d_{Q'}(a, c)\bigr)\). For all \(0 \le i \le j\),
  \[
  \binom{i + 1}{2} - \binom{j}{2} \;=\; \begin{cases} j & \text{if } i = j, \\ \le 0 & \text{if } i \le j - 1, \end{cases}
  \]
  because \(i \le j - 1 \implies i + 1 \le j\). Since \(v_p(c_j(b, j, 0, f_0)) = v_p(b^j) = r j\) and every \(c_i \in \mathbb{Z}\) has \(v_p(c_i) \ge 0\), it follows immediately that
  \[
  v_p\bigl(c_i(b, j, 0, f_0)\bigr) \;\ge\; r\left(\binom{i + 1}{2} - \binom{j}{2}\right) \qquad \forall\, 0 \le i \le j,\; 0 \le f_0 < b. \tag{1}
  \]
  Checking all 10 constituent terms of \(R'(a, c)\) and \(P'(a, c)\) for \(0 \le u \le a\) and \(0 \le v \le c\): in \(R'(a, c)\), all three terms (\(R\), \(B(XP)\), \(eP\)) satisfy \(d_Q - d_R(a, c) \le 0\); in \(P'(a, c)\), \(P\) and \(efP\) satisfy \(d_Q - d_P(a, c) \le 0\), while \(fR\) and \(fB(XP)\) carry \(c_u(b, a, 0, e_0)\) with \(d_Q - d_P \le \binom{u+1}{2} - \binom{a}{2}\), \(eB(YP)\) carries \(c_v(b, c, 0, f_0)\) with \(d_Q - d_P \le \binom{v+1}{2} - \binom{c}{2}\), and \(B(YR)\) and \(B^2(XYP)\) carry \(c_u(b, a, 0, e_0) c_v(b, c, 0, f_0)\) with \(d_Q - d_P = \bigl(\binom{u+1}{2} - \binom{a}{2}\bigr) + \bigl(\binom{v+1}{2} - \binom{c}{2}\bigr)\). Applying (1) on one or both axes proves closure universally.
- *Coordinate-aligned minimality.* Let \((\tilde{w}_P, \tilde{w}_R)\) define any closed coordinate-aligned quotient determining \(P \pmod{p^k}\), so \(\tilde{w}_P(0, 0) \ge k\). Using only unique-source parent jets in \(P'\) (ruling out cross-term cancellation):
  1. In \(X^a P'\) (\(a \ge 0\)), \(P(a + 1, 0)\) arises uniquely from \(fB(XP)\) with coefficient \(B b^a f_0\); setting \(f_0 = 1\) gives \(\tilde{w}_P(a + 1, 0) \ge \tilde{w}_P(a, 0) - ra\), hence \(\tilde{w}_P(a, 0) \ge k - r\binom{a}{2}\).
  2. Symmetrically, in \(Y^c P'\) (\(c \ge 0\)), \(P(0, c + 1)\) arises uniquely from \(eB(YP)\) with coefficient \(B e_0 b^c\); setting \(e_0 = 1\) gives \(\tilde{w}_P(0, c) \ge k - r\binom{c}{2}\).
  3. In \(X^a Y^c P'\) for all \(a, c \ge 0\), \(P(a + 1, c + 1)\) arises uniquely from \(B^2(XYP)\) with coefficient \(B^2 b^{a+c}\) of valuation \(r(a + c)\), giving \(\tilde{w}_P(a + 1, c + 1) \ge \tilde{w}_P(a, c) - r(a + c)\); induction on \(\min(a, c)\) from Steps 1–2 yields \(\tilde{w}_P(a, c) \ge k - r d_P(a, c)\).
  4. For \(R(a, 0)\) (\(a \ge 0\)), the unique source in \(X^a P'\) is \(fR\) with coefficient \(b^a f_0\); setting \(f_0 = 1\) forces \(\tilde{w}_R(a, 0) \ge \tilde{w}_P(a, 0) - ra \ge k - r\binom{a+1}{2}\). For \(R(a, c)\) with \(c \ge 1\), the unique source in \(X^a Y^{c-1} P'\) is \(B(YR)\) with coefficient \(B b^{a+c-1}\), forcing \(\tilde{w}_R(a, c) \ge \tilde{w}_P(a, c - 1) - r(a + c - 1) \ge k - r d_R(a, c)\). Taking \(\max(0, \cdot)\) proves \(\tilde{w}_Q \ge w_Q\). \(\blacksquare\)

#### Theorem 2 (Minimal Coordinate-Aligned Jet Quotient for \(p \mid (b - 1)\))

*Fix integers \(b \ge 2\), a prime \(p \mid (b - 1)\) with \(r' = v_p(b - 1) \ge 1\), and \(k \ge 1\). Define the linear-valuation profile*
\[
w'_P(a, c) \;=\; w'_R(a, c) \;=\; \max\bigl(0,\; k - r'(a + c)\bigr).
\]
*Then \(A'_{b, p^k} = \bigoplus_{a, c \ge 0} (\mathbb{Z}/p^{w'_P(a, c)}\mathbb{Z} \oplus \mathbb{Z}/p^{w'_R(a, c)}\mathbb{Z})\) is closed under all \(b^2\) child maps and is the minimal coordinate-aligned quotient of \(\mathcal{J}\) determining \(P \pmod{p^k}\) at all descendants.*

**Proof.** Every term in \(R'\) and \(P'\) shifting jet order by \((\delta_x, \delta_y) \in \{0, 1\}^2\) carries the explicit factor \(B^{\delta_x + \delta_y}\) of valuation \(r'(\delta_x + \delta_y)\), while \((u + \delta_x + v + \delta_y) - (a + c) \le \delta_x + \delta_y\) for all \(0 \le u \le a, 0 \le v \le c\), proving closure. For minimality (avoiding even \(\binom{b}{2}\) factors when \(p = 2, b \equiv 1 \pmod 4\)), induct on \(a + c\) using only \(s = 0\) or \(j = 0\) unique-source terms where \(b\) is a \(p\)-adic unit: \(\tilde{w}_P(0, 0) \ge k\) forces \(\tilde{w}_R(0, 0) \ge k\) via \(fR\) in \(P'(0, 0)\) at \(f_0 = 1\); along \(c = 0\), \(B(XP)\) in \(R'(a - 1, 0)\) gives \(\tilde{w}_P(a, 0) \ge \tilde{w}_R(a - 1, 0) - r'\) and \(fR\) in \(P'(a, 0)\) at \(f_0 = 1\) gives \(\tilde{w}_R(a, 0) \ge \tilde{w}_P(a, 0)\); symmetrically along \(a = 0\), \(B(YR)\) in \(P'(0, c - 1)\) gives \(\tilde{w}_R(0, c) \ge \tilde{w}_P(0, c - 1) - r'\) and \(eP\) in \(R'(0, c)\) at \(e_0 = 1\) gives \(\tilde{w}_P(0, c) \ge \tilde{w}_R(0, c)\); and for \(a, c \ge 1\), \(B(XP)\) in \(R'(a - 1, c)\) and \(B(YR)\) in \(P'(a, c - 1)\) each step precision down by \(r'\). \(\blacksquare\)

*(Provenance: Theorems 1 and 2 are proved analytically above and additionally checked by breadth-first closure of exact integer subdivision matrices across 11 tuples in the \(p \mid b\) branch and 6 tuples in the \(p \mid (b - 1)\) branch, including \(|A'_{3, 4}| = 256\) with \(N'_2 = 6, \log_2 = 8\).)*

#### Scaling Laws, 2D Automaticity, Exact Rationality, and Profinite Limits

1. **Asymptotic state-space growth.** In the \(p \mid b\) branch, active jets fill the quarter-disk \(\binom{a}{2} + \binom{c}{2} < k/r\), so the active generator count satisfies \(N_k \sim \pi k / r\) and \(\log_p |A_{b, p^k}| \sim \frac{\pi}{2} k^2 / r\). In the \(p \mid (b - 1)\) branch, setting \(m = \lceil k / r' \rceil\), the active generator count is \(N'_k = m(m + 1) \sim k^2 / (r')^2\) and \(\log_p |A'_{b, p^k}| = m(m + 1)\bigl(k - \frac{2r'(m-1)}{3}\bigr) \sim k^3 / (3(r')^2)\)—one full power of \(k\) larger in both generator count and bit-length. In both branches, every canonical surjection \(\pi_k: A_{b, p^k} \to A_{b, p^{k-1}}\) (resp. \(A'\)) has an elementary abelian kernel \(K_k \cong \mathbb{F}_p^{N_k}\) because \(w(k)\) drops by \(1\) on every active generator when \(k \mapsto k - 1\).
2. **2D \([b, b]\)-automaticity and prolongability.** On both \(A_{b, p^k}\) and \(A'_{b, p^k}\), the framed root \(s_0 = (P = 1, R = 1, \text{all higher jets } 0)\) satisfies the leading-zero invariance (prolongability) condition \(M_{0, 0}(s_0) = s_0\), because \(R'(0, 0) = R + B(XP) = 1\), \(P'(0, 0) = P + B(YR) + B^2(XYP) = 1\), and every higher jet of \(s_0\) vanishes at \((e_0, f_0) = (0, 0)\). Thus the level-\(n\) edge-sum arrays \((P, R) \pmod{p^k}\) from a framed page form a single consistent infinite 2D \([b, b]\)-automatic sequence—equivalently characterized by finite \([b, b]\)-kernels and 2D uniform morphisms (extending Eilenberg 1974 and Cobham 1972 to higher dimensions via Salon 1986, 1987 [cite: 164, 175, 651] and Allouche and Shallit 2003, Chapter 14 [cite: 648, 655]; established prior art). For arbitrary initial states failing \(M_{0, 0}(s_0) = s_0\), the automaton instead generates a level-indexed family of finite-state tree outputs.
3. **Exact rationality of bubble shares.** A cell is locally blank modulo \(p^k\) when \(\Omega(x) := (P(0, 0),\, T_0(0, 0)) = (P(0, 0),\, R(0, 0) + B P(1, 0)) \equiv (0, 0) \pmod{p^k}\). The **bubble subgroup** \(\mathcal{B}_{b, p^k} \le A_{b, p^k}\) is the maximal subgroup inside \(\ker \Omega\) invariant under all \(b^2\) endomorphisms \(M_{e, f}\). On the finite reachable state set \(S \subseteq A_{b, p^k}\), the transition operator \(P_{\mathrm{MC}}\) acting on \(\mathbb{Q}^S\) by
   \[
   (P_{\mathrm{MC}} h)(x) \;=\; \frac{1}{b^2} \sum_{e, f = 0}^{b-1} h\bigl(M_{e, f}(x)\bigr)
   \]
   defines a finite-state Markov chain with rational transition probabilities (acting on functions over \(S\), not on the \(p\)-group \(A_{b, p^k}\) where \(1/b^2\) is undefined). Therefore, the asymptotic bubble coverage share \(\mu(b, p^k)\)—the absorption probability into \(\mathcal{B}_{b, p^k} \cap S\)—is necessarily an exact rational number.
4. **Profinite inverse limit and contrast with 1D congruence and profinite automata.** Because \(w_P, w_R \to \infty\) as \(k \to \infty\), the compatible surjections \(A_{b, p^{k+1}} \twoheadrightarrow A_{b, p^k}\) have an inverse limit \(\widehat{A}_{b, p} = \varprojlim_k A_{b, p^k}\) that as a compact topological abelian group is the countable product \(\prod_{a, c \ge 0} (\mathbb{Z}_p \oplus \mathbb{Z}_p)\); all nontrivial algebraic dynamics reside in the finite-level filtration \(\{A_{b, p^k}\}\) and the continuous endomorphisms \(\widehat{M}_{e, f}\). This provides a structural counterpart—not a direct theorem import—to the 1D automata of Rowland and Yassawi: Rowland and Yassawi (2015, *J. Théor. Nombres Bordeaux*) builds on the prime-power congruence and \(p\)-automaticity results of Denef and Lipshitz (1987) [cite: 175, 431, 432] to construct 1D finite congruence automata modulo prime powers for diagonals of rational functions [cite: 159, 522, 523] and algebraic power series over \(\mathbb{Z}_p\) reading digits least-significant-digit-first (LSD-first), whereas Rowland and Yassawi (2017, *Adv. Appl. Math.*) constructs 1D profinite automata [cite: 159, 524, 676] as inverse limits of compatible finite automata using most-significant-digit-first (MSD-first) reading. Here, the automaton is natively 2D, top-down (MSD-first), and linear on finite abelian \(p\)-groups.

---

### The \(b \equiv 2 \pmod 4\) Single-Step \(\mathbb{F}_2\)-Obstruction Tower and Non-Split Extensions

The finite quotient \(A_{b, p^k}\) and its elementary abelian kernel filtration \(K_k = \ker(A_{b, p^k} \to A_{b, p^{k-1}}) \cong \mathbb{F}_p^{N_k}\) expose the exact mechanism behind the phase transition at \((2, 8)\), prove why no continuous \(\mathbb{Z}_2\)-valued conserved lift exists, and uncover an infinite universal hierarchy of single-step \(\mathbb{F}_2\)-obstructions for all bases \(b \equiv 2 \pmod 4\).

#### Exact Diagonal Oscillation: Why No Multi-Step \(\mathbb{Z}_2\)-Lift Exists

At \(b = 2\), the coordinate \(P(2, 2) = X^2 Y^2 P\) and its companion \(R(1, 2) = X Y^2 R\) (both having deficit \(d = 2\)) first activate at \(k = 3\) (\(m = 8\)). Evaluating the exact diagonal coefficient of \(P(2, 2)\) in \(P'(2, 2)\) from \(c_2(b, 2, 0, f_0) = b^2\), \(c_1(b, 2, 0, f_0) = b f_0 + \binom{b}{2}\), and \(c_2(b, 2, 1, f_0) = b\binom{b}{2}\) gives, for every \(b \ge 2\),
\[
P'(2, 2)[P(2, 2)] \;=\; b^4 + \Bigl(B\bigl(b e_0 + \tbinom{b}{2}\bigr) + b\tbinom{b}{2}\Bigr)\Bigl(B\bigl(b f_0 + \tbinom{b}{2}\bigr) + b\tbinom{b}{2}\Bigr).
\]
At \(b = 2\), this evaluates to \(25, 31, 31, 41\) for \((e_0, f_0) = (0, 0), (0, 1), (1, 0), (1, 1)\). For **every** \(b \equiv 2 \pmod 4\), \(b^4 \equiv 0 \pmod 4\), \(B \equiv 1 \pmod 4\), \(b \equiv 2 \pmod 4\), and \(\binom{b}{2}\) is odd, giving the universal congruence
\[
P'(2, 2)[P(2, 2)] \;\equiv\; 1 + 2(e_0 + f_0) \pmod 4.
\]
Thus on any \(M_{e_0, f_0}\)-invariant subgroup where \(P(2, 2)\) has order at least \(4\) (such as \(\ker(A_{b, 2^k} \to A_{b, 4})\) for \(k \ge 4\)), the diagonal entry oscillates between \(+1\) and \(-1 \pmod 4\) with the parity of \(e_0 + f_0\). This sign flip makes any common \(\mathbb{Z}/4\mathbb{Z}\)-valued (and hence any continuous \(\mathbb{Z}_2\)-valued) conserved functional lifting \(\Phi_3 \pmod 2\) algebraically impossible. Direct \(2\)-adic Smith Normal Form computation confirms that the coinvariants of \(\ker(A_{2, 2^k} \to A_{2, 4})\) under \(\{M_{e, f}\}\) collapse to \(\mathbb{Z}/2\mathbb{Z}\) (not \(\mathbb{Z}/2^{k-2}\mathbb{Z}\)) for every \(k \in \{3, 4, 5, 6\}\).

#### Theorem 3 (Universal Single-Step \(\mathbb{F}_2\)-Invariant Functional \(\Phi_k\) for \(b \equiv 2 \pmod 4\))

*Fix any integer \(b \equiv 2 \pmod 4\) (so \(r = v_2(b) = 1\), \(B\) is odd, and \(\binom{b}{2}\) is odd) and any \(k \ge 3\). Equip \(K_k = \ker(A_{b, 2^k} \to A_{b, 2^{k-1}}) \cong \mathbb{F}_2^{N_k}\) with the canonical basis \(e_g = 2^{w_g(k) - 1}[g]\) over active generators \(g = (Q, a, c)\) (\(d_g < k\)), and write \(t(\alpha, \gamma) := e^*_{P(\alpha, \gamma)} + e^*_{R(\alpha - 1, \gamma)} \in K_k^*\) (the top-bit parity of \(X^{\alpha - 1} Y^\gamma T_0\)). Define*
\[
\Phi_k \;=\; \sum_{\substack{a \ge 2,\; c \ge 2 \\ \binom{a}{2} + \binom{c}{2} < k}} t(a, c) \;\in\; K_k^*.
\]
*Then \(\Phi_k\) is a common left \(1\)-eigenvector of all \(b^2\) restricted endomorphisms \(M_{e_0, f_0}|_{K_k}\).*

**Proof.** Because \(w_g(k) - w_{g'}(k) = d_{g'} - d_g\) is independent of \(k\), every \(M_{e_0, f_0}|_{K_k}\) is the top-left principal submatrix (restricted to \(d_g < k\)) of a single fixed infinite \(\mathbb{F}_2\)-matrix \(\mathcal{M}_{e_0, f_0}\) with entries \(\mathcal{M}_{e_0, f_0}(g', g) = \bigl(\mathrm{coeff}_{g', g} \cdot 2^{d_{g'} - d_g}\bigr) \bmod 2\), nonzero precisely when the closure bound of Theorem 1 is tight (\(v_2(\mathrm{coeff}_{g', g}) = d_g - d_{g'}\)). For every pair \(a \ge 2, c \ge 2\):
1. *Row \(R(a - 1, c)\) vanishes identically on \(K_k\):* all parent jets have \(d_g \le d_{R(a-1, c)}\), and at the unique equal-deficit index \((u, v) = (a - 1, c)\), the coefficients \(b^{a-1+c}\) and \(B b^{a-1+c}\) are even since \(a - 1 + c \ge 3\).
2. *Row \(P(a, c)\) receives nonzero entries solely from \(B(YR) + B^2(XYP)\):* for \(P\), \(efP\), \(fR\), \(fB(XP)\), and \(eB(YP)\), every equal-deficit or tight term carries \(b^{a+c}\), \(\binom{b}{2} b^{a-1}\), or \(\binom{b}{2} b^{c-1}\), all even because \(a, c \ge 2\). For \(B(YR)\) and \(B^2(XYP)\) (odd prefactors \(B \equiv B^2 \equiv 1 \pmod 2\)), tightness requires \(v_2(c_u(b, a, 0, e_0)) = \binom{u+1}{2} - \binom{a}{2}\) and \(v_2(c_v(b, c, 0, f_0)) = \binom{v+1}{2} - \binom{c}{2}\). Indices \(u \le a - 2\) make the right-hand side negative (impossible); \(u = a\) is always tight (\(v_2(b^a) = a\)); and at \(u = a - 1\), the formula \(c_{j-1}(b, j, 0, f_0) = b^{j-1} f_0 + \binom{b}{2} b^{j-2}(j - 1)\) is odd for \(b \equiv 2 \pmod 4\) **if and only if \(j = 2\)** (for \(j \ge 3\), \(2^{j-2} \ge 2\) divides every term). Thus, independently of \((e_0, f_0)\) and \(b \equiv 2 \pmod 4\), row \(P(a, c)\) maps:
   - \((2, 2) \mapsto t(2, 2) + t(2, 3) + t(3, 2) + t(3, 3)\);
   - \((2, c)\) (\(c \ge 3\)) \(\mapsto t(2, c + 1) + t(3, c + 1)\);
   - \((a, 2)\) (\(a \ge 3\)) \(\mapsto t(a + 1, 2) + t(a + 1, 3)\);
   - \((a, c)\) (\(a, c \ge 3\)) \(\mapsto t(a + 1, c + 1)\).
3. *Exact partition of \(\mathbb{Z}_{\ge 2} \times \mathbb{Z}_{\ge 2}\):* summing these four disjoint image sets over all \((a, c) \in \mathbb{Z}_{\ge 2} \times \mathbb{Z}_{\ge 2}\) hits every \((\alpha, \gamma) \in \mathbb{Z}_{\ge 2} \times \mathbb{Z}_{\ge 2}\) exactly once, with unique preimage satisfying \(a \le \alpha, c \le \gamma\) and hence \(d(a, c) \le d(\alpha, \gamma)\). Truncating to \(d < k\) preserves the bijection, proving \(\Phi_k \circ M_{e_0, f_0}|_{K_k} = \Phi_k\). \(\blacksquare\)

**Exact deformation schedule across \(k\).** For \(k = 3, 4\), only \((2, 2)\) satisfies \(\binom{a}{2} + \binom{c}{2} < k\), so \(\Phi_3 = \Phi_4 = t(2, 2)\) (supported on \(X^2 Y^2 P\) and \(X Y^2 R\)). At \(k = 5\) (\(m = 32\)), the pairs \((2, 3)\) and \((3, 2)\) (deficit \(4 < 5\)) enter \(K_5\), so the bare two-term functional \(X^2 Y^2 P + X Y^2 R\) fails invariance on \(K_5\) by the four order-5 terms \(4(X^3 Y^2 P + X^2 Y^3 P + X^2 Y^2 R + X Y^3 R) \pmod 8\), and adding \(t(2, 3) + t(3, 2)\) restores exact invariance. Similarly, \((3, 3)\) enters at \(k = 7\), and \((2, 4), (4, 2)\) enter at \(k = 8\). *(Provenance: invariance of \(\Phi_k\) is proved analytically above for all \(b \equiv 2 \pmod 4\) and \(k \ge 3\); uniqueness, i.e., \(\dim = 1\) for the common \(1\)-eigenspace on \(K_k\), is verified computationally for \(b = 2\) across \(k = 3, \dots, 13\) and for \(b = 6, 10\) across \(k = 3, 4, 5\), while an analytical proof of uniqueness remains open.)*

#### Theorem 4 (Universal Bubble Annihilation and Trapping Hyperplane)

*For every \(b \equiv 2 \pmod 4\) and every \(k \ge 3\), \(\Phi_k\) vanishes identically on the kernel bubble subspace \(B_k := \mathcal{B}_{b, 2^k} \cap K_k\). Consequently, the affine hyperplane \(\{\Phi_k = 1\} \subset K_k\) of size \(2^{N_k - 1}\) is unconditionally a forward-invariant trapping set disjoint from \(\mathcal{B}_{b, 2^k}\).*

**Proof.** Let \(\mathrm{obs}_k \subseteq K_k^*\) be the minimal subspace containing the local blankness forms \(\{e^*_{P(0, 0)},\, t(1, 0)\}\) and invariant under \(M_{e_0, f_0}^*\) for all \(0 \le e_0, f_0 < b\); by duality over \(\mathbb{F}_2\), \(B_k = \mathrm{obs}_k^\perp\), so \(\Phi_k(B_k) = 0 \iff \Phi_k \in \mathrm{obs}_k\). Evaluating rows of \(\mathcal{M}_{e_0, f_0}\) at \((e_0, f_0) \in \{(0, 0), (0, 1)\}\) for any \(b \equiv 2 \pmod 4\) gives:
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

#### Corollary (Exact Quotient Extension Hierarchy and Splitting Dichotomy)

*For every \(b \equiv 2 \pmod 4\) and every \(k \ge 3\), the hyperplane \(H_k := \ker(\Phi_k) \le K_k\) is \(M_{e_0, f_0}\)-invariant under all \(b^2\) child maps, so \(Q_k := A_{b, 2^k} / H_k\) is an exact group-homomorphic quotient of \(A_{b, 2^k}\) fitting into the short exact sequence*
\[
0 \longrightarrow K_k / H_k \cong \mathbb{F}_2 \longrightarrow Q_k \longrightarrow A_{b, 2^{k - 1}} \longrightarrow 0
\]
*with trivial child action on \(\mathbb{F}_2\). As an abstract abelian group,*
\[
Q_k \;\cong\; \left(\bigoplus_{g \neq P(2, 2)} \mathbb{Z}/2^{w_g(k - 1)}\mathbb{Z}\right) \;\oplus\; \mathbb{Z}/2^{k - 2}\mathbb{Z}.
\]
*Consequently:*
1. ***Universal \(k = 3\) splitting:*** *At \(k = 3\), \(w_P(2, 2) = 1\), so \(Q_3 \cong A_{b, 4} \times \mathbb{F}_2\) splits canonically for every \(b \equiv 2 \pmod 4\) (equivalently, \((\Phi_3' - \Phi_3) \pmod 2\) factors globally through \(A_{b, 4}\)).*
2. ***Universal \(k \ge 4\) non-splitting:*** *For every \(k \ge 4\), \(Q_k\) is a non-split abelian \(2\)-group extension representing the nonzero class in \(\mathrm{Ext}^1_{\mathbb{Z}}(\mathbb{Z}/2^{k-3}\mathbb{Z}, \mathbb{F}_2) \cong \mathbb{F}_2\) along \(P(2, 2)\), doubling its cyclic summand from \(\mathbb{Z}/2^{k-3}\mathbb{Z}\) to \(\mathbb{Z}/2^{k-2}\mathbb{Z}\). In particular, for \((2, 16)\), \(Q_4\) is a non-split extension of \(A_{2, 8}\) by \(\mathbb{F}_2\), not the direct product \(A_{2, 8} \times \mathbb{F}_2\).*

**Proof.** Among all \(g \in \mathrm{supp}(\Phi_k)\), the maximum precision is \(w_{\max} = w_P(2, 2) = k - 2\). Replacing each \([g]\) for \(g \in \mathrm{supp}(\Phi_k) \setminus \{P(2, 2)\}\) by the unimodular basis element \([\widetilde{g}] = [g] + 2^{w_{\max} - w_g(k)} [P(2, 2)]\) satisfies \(2^{w_g(k) - 1}[\widetilde{g}] = e_g + e_{P(2, 2)} \in H_k\). Quotienting by \(H_k\) halves the order of every generator except \([P(2, 2)]\), which retains order \(2^{k - 2}\) (since \(e_{P(2, 2)} = 2^{k - 3}[P(2, 2)] \notin H_k\)). For \(k \ge 4\), \(e_{P(2, 2)}\) is divisible by \(2\) in \(Q_k\), preventing any splitting homomorphism \(Q_k \to \mathbb{F}_2\). \(\blacksquare\)

#### Arithmetic Selection Rule Outside \(b \equiv 2 \pmod 4\)

For general \(b \ge 2\) and \(p \mid b\) with \(r = v_p(b)\), \(X^2 Y^2 P\) first activates at \(k = 2r + 1\), where its diagonal self-coupling modulo \(p\) on \(K_{2r+1}\) is \(B^2 c_1(b, 2, 0, e_0) c_1(b, 2, 0, f_0) \equiv B^2 \binom{b}{2}^2 \pmod p\). Because \(v_p(\binom{b}{2}) = r - \mathbf{1}_{p = 2}\), this self-coupling is nonzero modulo \(p\) **if and only if \(p = 2\) and \(r = 1\) (\(b \equiv 2 \pmod 4\))**. Direct linear-algebraic computation confirms that the common \(1\)-eigenspace has dimension \(1\) on \(K_3\) for \((2, 8)\) and \((6, 8)\), and dimension \(0\) on \(K_2\) for \((3, 9)\) and \((5, 25)\), on \(K_3\) for \((3, 27)\), \((5, 125)\), and \((6, 27)\), on \(K_4\) for \((3, 81)\), on \(K_5\) for \((4, 32)\), and on \(K_2, K_3, K_4\) for \((4, 4), (4, 8), (4, 16)\).

---

### Non-Diagonal Observability Minimization and Verified Finite-Level Benchmarks

The quotient \(A_{b, p^k}\) is minimal only among coordinate-aligned quotients. Unlike linear realization theory over arbitrary commutative rings—where observability–controllability duality can fail because injective module maps need not remain injective modulo maximal ideals (Rouchaleau, Wyman, and Kalman 1972; Brewer, Bunce, and Van Vleck 1986 [cite: 210, 529]; established prior art)—exact observability minimization on the finite abelian \(p\)-group \(A_{b, p^k}\) is unconditionally solved by **Pontryagin duality**.

Two natural output maps arise:
- **Full edge-sum output \((P(0, 0), R(0, 0)) \pmod{p^k}\):** For odd primes \(b = p\) at \(k = 1\), \(\binom{p}{2} \equiv 0 \pmod p\) couples \(YR\) and \(XYP\) solely through \(YR + (p - 1)XYP\), leaving a 1-dimensional unobservable kernel \(\mathrm{span}\{e_{YR} + e_{XYP}\}\) and a 5-dimensional quotient of \(A_{p, p} \cong \mathbb{F}_p^6\).
- **Drawn-line / bubble output \(\Omega(x) = (P(0, 0),\, R(0, 0) + B P(1, 0)) \in (\mathbb{Z}/p^k\mathbb{Z})^2\):** Because new lines inside a cell have colours \(P\) and \(T_e = T_0 + eP\), two states produce identical drawn lines at all descendants if and only if their difference lies in the maximal \(M_{e, f}\)-invariant subgroup of \(\ker \Omega\)—which is **identically \(\mathcal{B}_{b, p^k}\)**. The minimal linear observable quotient for drawn-line and bubble dynamics is therefore canonically \(A_{b, p^k}^{\mathrm{obs}} = A_{b, p^k} / \mathcal{B}_{b, p^k}\).

**Dual-HNF pullback closure algorithm.** By Pontryagin duality, \(\mathcal{B}_{b, p^k}\) is the annihilator of the minimal \(M_{e, f}^*\)-invariant submodule \(C \le \mathrm{Hom}(A_{b, p^k}, \mathbb{Z}/p^k\mathbb{Z})\) generated by \(\Omega_1 = P(0, 0)\) and \(\Omega_2 = R(0, 0) + B P(1, 0)\). Representing each \(\phi \in \mathrm{Hom}(A_{b, p^k}, \mathbb{Z}/p^k\mathbb{Z})\) as a row vector \(c \in (\mathbb{Z}/p^k\mathbb{Z})^N\) satisfying \(p^{k - w_i} \mid c_i\): (1) initialize an integer row Hermite Normal Form (HNF) lattice \(L_0 \subseteq \mathbb{Z}^N\) from \(\{\Omega_1, \Omega_2\} \cup \{p^k e_1, \dots, p^k e_N\}\); (2) iteratively update \(L_{t+1}\) to the HNF of the basis rows of \(L_t\) together with all pullbacks \(r_i M_{e, f} \bmod p^k\) (\(r_{i, i} < p^k\), \(0 \le e, f < b\)); (3) terminate when \(\log_p |C_t| = Nk - \sum_{i=1}^N v_p(r_{i, i})\) stabilizes (2–4 iterations across all tested cases). The surviving rows directly coordinate \(A_{b, p^k}^{\mathrm{obs}}\) with \(0\) as the unique bubble state.

Executing this algorithm and enumerating reachable orbits from the framed root \(s_0\) yields the following benchmarks (with the \((2, 16)\) numerical share cited from `co-scientist-brief.md` and all other values from direct finite-state computation):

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

#### Verified Finite-Level Results and Diagnostic Findings

1. **Complete resolution of \((2, 8)\) — framed and arbitrary starting pictures.** For the framed root, the exact \(17/40\) share rests on four verified steps: (i) all \(3{,}503\) reachable states of framed \(A_{2, 4}\) reach the unique reachable bubble state \(0 \in A_{2, 4}\) (bubble share \(1\)), forcing almost-sure entry into \(K_3\); (ii) exhaustive backward BFS over all \(32{,}768\) states of \(K_3\) confirms \(\mathrm{basin}(B_3) = \ker \Phi_3\) (with \(|B_3| = 8\)); (iii) by the Corollary, \(Q_3(2) = A_{2, 4} \times \mathbb{F}_2\) is an exact quotient with only \(7{,}006\) reachable states; and (iv) solving its sparse rational linear absorption system into \((0, 0)\) yields \(17/40 = 0.425\). Moreover, this extends to **every arbitrary starting picture** in \((2, 8)\): exhaustive backward BFS confirms that all \(64/64\) states of \(A_{2, 2}\) and all \(8{,}192/8{,}192\) states of \(K_2\) reach \(0 \in A_{2, 4}\), while \(\mathcal{B}_{2, 4} = \mathrm{span}_{\mathbb{F}_2}\{e_{R(1, 0)} + e_{P(2, 0)},\, e_{R(1, 1)} + e_{P(2, 1)}\}\) is annihilated in one step (\(M_{e, f}(b) = 0\) for all \(b \in \mathcal{B}_{2, 4}\)). Hence all \(524{,}288\) states of \(A_{2, 4}\) have directed paths to \(0\), so every starting picture in \((2, 8)\) enters \(K_3\) almost surely, with exact bubble share equal to its absorption probability into \((0, 0)\) in \(A_{2, 4} \times \mathbb{F}_2\).
2. **Proof of positive-measure trapping in framed \((6, 8)\).** Exhaustive BFS on \(A_{6, 4}\) shows that all \(54{,}016\) reachable states from the framed root have directed paths to \(0\) (proving \(\mu(6, 4) = 1\)). On \(K_3(6) \cong \mathbb{F}_2^{15}\), exhaustive backward BFS over all \(32{,}768\) states confirms \(\mathrm{basin}(B_3(6)) = \ker \Phi_3\) (with \(|B_3(6)| = 8\)). On the exact split quotient \(Q_3(6) = A_{6, 4} \times \mathbb{F}_2\), BFS from the framed root enumerates all \(108{,}032\) reachable states (maximum depth \(7\)) and reaches **both \((0, 0)\) and \((0, 1)\) at depth \(3\)**. Thus at least \(1/36^3 = 1/46{,}656\) of the unit square enters the trapping hyperplane \(\{\Phi_3 = 1\}\) by level \(3\), rigorously establishing that framed \((6, 8)\) has a strictly positive-measure trapping set and an exact rational bubble share strictly inside \((0, 1)\)—the first confirmed non-\(b = 2\) instance of the \(b \equiv 2 \pmod 4\) trapping mechanism.
3. **Completed non-trapping benchmark at \((3, 9)\).** On \(K_2 = \ker(A_{3, 9} \to A_{3, 3})\), the common \(1\)-eigenspace has dimension \(0\), and exhaustive BFS on \(A_{3, 9}/\mathcal{B}_{3, 9}\) (\(25{,}909\) reachable states) confirms \(0\) trapping states and exact bubble share \(1\).
4. **Honest diagnosis of observability compression and the \((2, 16)\) bottleneck.** Observability minimization compresses odd-prime bases substantially (\(-42.5\%\) reachable states at \((3, 3)\), \(-44.8\%\) at \((3, 9)\)), but compresses reachable orbits at \(b = 2\) by less than \(2\%\) (\(-1.7\%\) at \((2, 4)\), \(-0.63\%\) at \((2, 8)\)) because the framed orbit visits cosets of \(\mathcal{B}\) almost distinctly. For \((2, 16)\), although Theorem 4 proves \(\Phi_4(B_4) = 0\), direct checks show no trapping inside \(\ker(\Phi_4)\) on \(K_4 / B_4\), and the Corollary provides the exact non-split quotient \(Q_4\), computing the exact rational share \(q_4\) on \(Q_4\) involves up to \(\sim 1.48 \times 10^6\) reachable states with giant non-symmetric strongly connected components (already \(93.9\%\) of \(A_{2, 4}\) lies in a single SCC). Linear observability minimization alone does not make exact rational solving on \(Q_4\) lightweight, and explaining why \(q_4 \approx 0.2138787\) lies close to \(\frac{1}{2} \cdot \frac{17}{40} = 0.2125\) still requires controlling the entry distribution of the \(2^1\)-bit of \(\Phi_4\) upon hitting \(K_4\), which remains open.

---

### Open Conjectures, Higher-Dimensional Scaling, and Falsification Tests

The proved theorems and finite-level benchmarks leave four concrete, falsifiable open questions and tractable next computations:

1. **Universal reachability of trapping in framed \((b, 8)\) for all \(b \equiv 2 \pmod 4\) (Conjecture).** Theorems 3–4 and the Corollary prove unconditionally that \(Q_3(b) = A_{b, 4} \times \mathbb{F}_2\) is an exact quotient and \(\{\Phi_3 = 1\} \subset K_3(b)\) is a forward-invariant trapping hyperplane for every \(b \equiv 2 \pmod 4\). What remains open for \(b \ge 10\) is reachability: we conjecture that for every \(b \equiv 2 \pmod 4\), framed \(A_{b, 4}\) has bubble share \(1\) and the framed root in \(Q_3(b)\) reaches \((0, 1)\), giving \(\mu(b, 8) \in (0, 1)\).
   - *Falsification:* finding any \(b \equiv 2 \pmod 4\) where every framed trajectory entering \(K_3(b)\) lands exclusively in \(\ker \Phi_3\).
   - *Immediate tractable computation:* run a sparse iterative or multi-modular linear solve on the already-enumerated \(108{,}032\)-state, \(3.89 \times 10^6\)-edge graph of \(Q_3(6)\) to extract the exact rational value of \(\mu(6, 8)\).
2. **Exact separation on \(K_k\) and asymptotic decay of \(\mu(2, 2^k)\) (Conjecture).** Two structural questions remain open for \(k \ge 5\): (i) is \(\Phi_k\) the unique common \(1\)-eigenvector on \(K_k\) (verified through \(k = 13\) at \(b = 2\)) and does \(\mathrm{basin}(B_k) = \ker \Phi_k\) hold for all \(k \ge 5\); and (ii) how does \(\mu(2, 2^k)\) decay as \(k \to \infty\)? Because each step \(k - 1 \to k\) imposes one new single-step \(\mathbb{F}_2\)-obstruction \(\Phi_k = 0\) rather than a single \(\mathbb{Z}_2\)-valued functional, geometric decay \(\mu(2, 2^k) = \Theta(2^{-k})\) requires the conditional entry probability into \(\ker \Phi_k\) (given entry into \(K_k\)) to remain bounded away from \(0\) and \(1\)—a statistical property of the non-split extensions \(Q_k\) not forced by algebra alone (already at \(k = 3\), \(17/40 \neq 1/2\)).
   - *Falsification:* exhibiting a trapping state inside \(\ker \Phi_k \subset K_k\) at any \(k \ge 5\), or demonstrating that the conditional survival probabilities \(\mu(2, 2^k) / \mu(2, 2^{k-1})\) converge to \(0\) or \(1\).
3. **Absence of trapping outside \(b \equiv 2 \pmod 4\) (Conjecture).** The arithmetic selection rule proves that the linear single-step obstruction on \(K_k\) vanishes at the first critical thresholds whenever \(p\) is odd or \(4 \mid b\), and \((3, 9)\) has bubble share \(1\). We conjecture that \(\mu(b, p^k) = 1\) for all odd primes \(p \mid b\) and all \(k \ge 1\) (and testably for \(4 \mid b\) as well), unless a nonlinear or multi-step trapping set can form without a linear invariant on \(K_k\).
   - *Falsification:* discovering any trapping strongly connected component in \(A_{b, p^k}/\mathcal{B}_{b, p^k}\) for an odd prime \(p \mid b\) or for \(4 \mid b\).
   - *Immediate tractable computation:* enumerate reachable states and backward-BFS bubble basins in \(A_{4, 16}/\mathcal{B}_{4, 16}\) (whose ambient size \(\log_2 |A/\mathcal{B}| = 29\) matches \((2, 8)\)) and in \(A_{3, 27}/\mathcal{B}_{3, 27}\).
4. **Higher-dimensional threshold scaling \(m = 2^{d + 1}\) on \(d\)-dimensional cubical grids (Conjecture).** Extending the sequential ray-crossing operator to a \(d\)-dimensional cubical grid—adding \(b - 1\) hyperplanes along axis \(1\), then axis \(2\), through axis \(d\)—produces \(d\) cumulative hyperplane sums \(S_1, \dots, S_d\) whose last component \(S_d'\) contains \(B^d (X_1 \cdots X_d S_d)\) with axis-factorized coefficients \(c_{u_1} \cdots c_{u_d}\). By the same inequality (1) on each axis, the \(p \mid b\) jet deficit generalizes to \(d_{S_d}(a_1, \dots, a_d) = \sum_{i=1}^d \binom{a_i}{2}\). At \(b \equiv 2 \pmod 4\), the critical multi-index \((2, 2, \dots, 2)\) has deficit \(d\), predicting that the first single-step \(\mathbb{F}_2\)-obstruction switches on at \(k = d + 1\) (modulus \(m = 2^{d + 1}\): \(m = 4\) in 1D, \(m = 8\) in 2D, \(m = 16\) in 3D), with universal splitting at \(k = d + 1\) and non-split \(\mathrm{Ext}^1\) extensions for all \(k \ge d + 2\).
   - *Falsification and immediate test:* in 1D, the update \(P'(bp + e_0) = P + B(XP) + e_0 P\) already yields the exact diagonal coefficient \(b^2 + B(b e_0 + \binom{b}{2}) + b \binom{b}{2} \equiv \binom{b}{2} + 2(e_0 + 1) \pmod 4\) on \(P(2)\) at \(k = 2\) (\(m = 4\)) and an exact \(\mathbb{F}_2\)-invariant \(\Phi_k^{(1\mathrm{D})} = \sum_{a \ge 2, \binom{a}{2} < k} e^*_{P(a)}\) on \(K_k\) for all \(k \ge 2\); testing bubble annihilation and trapping reachability in 1D at \((2, 4)\) and in 3D at \((2, 16)\) directly validates or falsifies the \(2^{d + 1}\) threshold law.

## Evidence and Assessment

### 1. Key Strengths

* **Unified, rigorously proved $p$-adic jet-quotient framework (Theorems 1 and 2):** Lifting the nonlocal 2D prefix-sum ray-crossing operator into the free abelian jet group $\mathcal{J}$ and deriving closed-form 1D iterated prefix-sum subdivision coefficients $c_i(b, j, s, f_0)$ cleanly partitions the entire $(b, p^k)$ parameter space into three distinct algebraic regimes: the non-truncating coprime regime ($p \nmid b(b-1)$), the linear-deficit coprime regime ($p \mid b-1$, yielding finite quotients $A'_{b, p^k}$ with $\mathrm{SL}_2(\mathbb{F}_p)$ reduction mod $p$), and the quadratic-deficit non-coprime regime ($p \mid b$, yielding finite quotients $A_{b, p^k}$). Independent first-principles simulation and exact integer closure checks confirmed the baseline recurrences, the closed-form $c_i$ formulas, the valuation inequality (1), and the precision profiles $(w_P, w_R)$ and $(w'_P, w'_R)$ across all tested tuples (16 in the $p \mid b$ branch and 18 in the $p \mid (b-1)$ branch), along with the exact and asymptotic bit-length formulas ($\log_p |A_{b, p^k}| \sim \frac{\pi}{2} k^2/r$ vs. $\log_p |A'_{b, p^k}| \sim k^3/(3(r')^2)$).
* **Exact 2D $[b, b]$-automaticity, CRT coupling, and rationality of bubble shares:** The proposal properly establishes leading-zero invariance $M_{0,0}(s_0) = s_0$ on framed pages, grounding 2D $[b, b]$-automaticity in primary literature (Eilenberg 1974; Cobham 1972; Salon 1986, 1987; Allouche & Shallit 2003, Ch. 14) and accurately contrasting its 2D MSD-first finite-group automata with the 1D congruence and profinite automata of Denef & Lipshitz (1987) and Rowland & Yassawi (2015, 2017). The CRT factorization of composite moduli into coupled diagonal events $E_{\mathrm{mod}\, m} = \bigcap_i E_i$ and the Markov-chain proof that $\mu(b, p^k) \in \mathbb{Q}$ for all $p \mid b$ are mathematically sound.
* **Novel universal $\mathbb{F}_2$-obstruction tower, bubble annihilation, and $\mathrm{Ext}^1$ splitting dichotomy for $b \equiv 2 \pmod 4$ (Theorems 3 and 4, Corollary):** Discovering and proving that $\Phi_k = \sum_{a, c \ge 2,\, \binom{a}{2}+\binom{c}{2} < k} (e^*_{P(a,c)} + e^*_{R(a-1,c)})$ is an exact common left $1$-eigenvector on $K_k = \ker(A_{b, 2^k} \to A_{b, 2^{k-1}})$ for every $b \equiv 2 \pmod 4$ and $k \ge 3$—arising from an exact four-part partition of $\mathbb{Z}_{\ge 2}^2$—is a genuinely novel structural result. The proof of Theorem 4 ($\Phi_k \in \mathrm{obs}_k$, hence $\Phi_k(B_k) = 0$ and unconditional forward-invariance of the trapping hyperplane $\{\Phi_k = 1\}$), the Corollary's unimodular basis-change proof separating universal splitting at $k = 3$ ($Q_3 \cong A_{b,4} \times \mathbb{F}_2$) from non-split $\mathrm{Ext}^1$ extensions for all $k \ge 4$, and the arithmetic selection rule isolating $b \equiv 2 \pmod 4$ from $4 \mid b$ and odd $p \mid b$ were all independently verified analytically and computationally.
* **Exact Pontryagin-dual observability minimization:** Recognizing that finite abelian $p$-groups avoid the observability–controllability duality obstructions of general commutative rings (Rouchaleau, Wyman & Kalman 1972; Brewer, Bunce & Van Vleck 1986), the proposal canonically identifies the minimal drawn-line observable quotient as $A_{b, p^k}^{\mathrm{obs}} = A_{b, p^k}/\mathcal{B}_{b, p^k}$ and provides a sound Dual-HNF pullback closure algorithm. Independent implementation reproduced every reported value of $N_k$, $\log_p |A|$, $\log_p |\mathcal{B}|$, and $\log_p |A/\mathcal{B}|$ across all 10 benchmark rows, as well as the 5D edge-sum quotient for odd primes $b = p, k = 1$.
* **Verified finite-level resolutions of $(2, 8)$, $(6, 8)$, and $(3, 9)$:** Independent computation confirmed the reachable-state, trapping-state, and bubble-share benchmarks for $(2, 2)$, $(2, 4)$, $(2, 8)$ ($743{,}748$ in $A$, $739{,}032$ in $A/\mathcal{B}$, $33{,}071$ trapping), $(3, 3)$, $(3, 9)$ ($25{,}909$ in $A/\mathcal{B}$, $0$ trapping, share $1$), and $(6, 4)$. For $(2, 8)$, independent checks confirmed the $7{,}006$-state split quotient $Q_3(2)$, global connectivity of all $524{,}288$ states of $A_{2, 4}$ to $0$ (extending the quotient reduction to arbitrary starting pictures), and the framed root absorption value $0.425$ (corroborating $17/40$ to machine precision $1.67 \times 10^{-16}$; exact symbolic/rational linear inversion was not independently executed). For $(6, 8)$, independent BFS confirmed $\mu(6, 4) = 1$, $\mathrm{basin}(B_3(6)) = \ker \Phi_3$, $108{,}032$ reachable states in $Q_3(6)$, and reachability of both $(0, 0)$ and $(0, 1)$ at depth $3$, rigorously establishing positive-measure trapping ($\ge 1/46{,}656$) in the first non-$b = 2$ instance. For $(2, 16)$, independent checks confirmed that $0$ is the unique reachable state in $\mathcal{B}_{2, 8}$ and that $\mathrm{basin}(B_4) = \ker \Phi_4$ on $K_4/B_4$ (note: full-graph trapping counts in $A/\mathcal{B}$ for $(2, 16)$ and $(2, 32)$ were not independently enumerated, and the $(2, 16)$ numerical share $\approx 0.2138787$ is properly attributed to `co-scientist-brief.md`).

---

### 2. Prioritized Issues

#### **[CRITICAL]**
No critical flaws found.

---

#### **[MAJOR]**

1. **Invalid algebraic deduction of the impossibility of $\mathbb{Z}/4\mathbb{Z}$- and continuous $\mathbb{Z}_2$-valued conserved lifts from the diagonal oscillation on $P(2, 2)$**
   * The proposal proves $P'(2, 2)[P(2, 2)] \equiv 1 + 2(e_0 + f_0) \pmod 4$ for all $b \equiv 2 \pmod 4$ and asserts that this $\pm 1 \pmod 4$ diagonal sign flip alone makes any common $\mathbb{Z}/4\mathbb{Z}$-valued (and hence any continuous $\mathbb{Z}_2$-valued) conserved functional lifting $\Phi_3 \pmod 2$ algebraically impossible on $\ker(A_{b, 2^k} \to A_{b, 4})$ for $k \ge 4$.
   * This deduction is logically unsound because it ignores off-diagonal contributions in column $P(2, 2)$. At $k = 4$, column $P(2, 2)$ has nonzero entries in rows $P(1, 1)$, $P(1, 2)$, and $P(2, 1)$ that are not checked in the argument. At $k = 5$ ($b = 2$), column $P(2, 2)$ acquires entries in rows $P(2, 3)$ and $P(3, 2)$ whose parities vary as $1 + f_0 \pmod 2$ and $1 + e_0 \pmod 2$; the well-defined homomorphism $v = e^*_{P(2, 2)} + e^*_{R(1, 2)} + 2 e^*_{P(2, 3)} + 2 e^*_{P(3, 2)} : \ker(A_{2, 32} \to A_{2, 4}) \to \mathbb{Z}/4\mathbb{Z}$ lifts $\Phi_3 \bmod 2$ and satisfies $(v M_{e_0, f_0})[P(2, 2)] \equiv 1 \pmod 4$ for all $(e_0, f_0) \in \{0, 1\}^2$, completely canceling the diagonal sign flip. While independent $2$-adic Smith Normal Form computation confirms that the coinvariants of $\ker(A_{2, 2^k} \to A_{2, 4})$ collapse to $\mathbb{Z}/2\mathbb{Z}$ for $k \in \{3, 4, 5, 6\}$, non-existence of a $\mathbb{Z}/4\mathbb{Z}$- or continuous $\mathbb{Z}_2$-valued lift remains unproved for general $k \ge 7$ and on the profinite limit.

2. **Falsification of Conjecture 4's proposed 1D $(2, 4)$ test case**
   * Conjecture 4 predicts a $d$-dimensional trapping threshold at $m = 2^{d+1}$ ($m = 4$ in 1D) and asserts that testing bubble annihilation and trapping reachability in 1D at $(2, 4)$ directly validates or falsifies this law.
   * Independent exhaustive computation of the 1D update $P'(2p + e_0) = P + XP + e_0 P$ shows that on $A_{2, 2}^{(1\mathrm{D})} \cong \mathbb{F}_2^2$, both child maps $M_0$ and $M_1$ are invertible in $\mathrm{GL}_2(\mathbb{F}_2)$. Consequently, the framed root $(1, 0)$ orbits exclusively within the $3$ nonzero states of $\mathbb{F}_2^2$, never reaches $(0, 0) \pmod 2$, and never enters $K_2$ at all. Framed 1D $(2, 2)$ is already completely bubble-free ($\mu^{(1\mathrm{D})}(2, 2) = 0$, hence $\mu^{(1\mathrm{D})}(2, 4) = 0$ trivially with $|B_2| = 1$), demonstrating that algebraic activation of $\Phi_{d+1}$ at $k = d + 1$ does not automatically produce a dynamical trapping transition or reachability into $\{\Phi_{d+1} = 1\}$ from the framed root.

3. **Mathematical under-specification and intractability of the $d \ge 3$ cubical grid generalization in Conjecture 4**
   * Conjecture 4 verbally sketches a $d$-dimensional extension via $d$ cumulative hyperplane sums $S_1, \dots, S_d$, but omits the explicit sequential update equations for $S_1', \dots, S_d'$ (leaving ambiguous whether each added hyperplane along axis $i$ accumulates crossings from all other axes or a cyclic/partial subset), the deficit profiles for $S_1, \dots, S_{d-1}$, and the $d$-dimensional local blankness map $\Omega^{(d)}$ and bubble subgroup $\mathcal{B}^{(d)}$.
   * Even under the natural all-other-axes 3D recurrence (which independently confirms algebraic activation of a 1D common left $1$-eigenspace on $K_4$ at $(2, 16)$), the proposed "immediate test" of trapping reachability in 3D at $(2, 16)$ hits severe dimensional explosion: $A_{2, 16}^{(3\mathrm{D})}$ has $82$–$104$ active generators and ambient size $\ge 2^{189}$ (with $A_{2, 8}^{(3\mathrm{D})}$ already $\sim 2^{107}$), while direct 3D grid simulation scales as $8^n$ cells ($> 10^9$ cells by level $10$), making exhaustive reachability or backward-BFS basin verification infeasible.

4. **Severe scalability miscalculations in the proposed "immediate tractable computations" for Conjectures 1 and 3, and computational wall at $k \ge 4$**
   * **$(3, 27)$ and $(4, 16)$ (Conjecture 3):** Labeling reachable-state enumeration and backward-BFS basin searches in $A_{3, 27}/\mathcal{B}_{3, 27}$ and $A_{4, 16}/\mathcal{B}_{4, 16}$ as "immediate tractable computations" severely underestimates their scale. Independent Dual-HNF computation yields $\log_3 |A_{3, 27}/\mathcal{B}_{3, 27}| = 26$ ($3^{26} \approx 2.54 \times 10^{12}$, $4{,}700\times$ larger than $(2, 8)$'s $2^{29}$) with branching factor $9$ and near-zero state collisions through depth $4$ ($6{,}340 / 6{,}561$) and $> 30{,}000$ states at depth $5$. For $(4, 16)$, equating $\log_2 |A/\mathcal{B}| = 29$ to $(2, 8)$ ignores both the $4\times$ higher branching factor ($b^2 = 16$) and much higher ambient fill fraction ($(4, 4)$ reaches $25.5\%$ of $A_{4, 4}$ vs. $0.67\%$ for $(2, 4)$, and $(4, 8)$ already reaches $45{,}212$ states). Full enumeration and reverse-edge BFS risk $10^7$–$10^9+$ states and $10^8$–$10^{10}$ edges.
   * **Exact rational $\mu(6, 8)$ on $Q_3(6)$ (Conjecture 1):** Extracting an *exact rational* value (as opposed to floating-point approximation) from the $108{,}032$-state, $3.89 \times 10^6$-edge non-symmetric graph of $Q_3(6)$ (average out-degree $36$, giant SCC) faces severe sparse-LU fill-in or $O(N \cdot \mathrm{nnz}) \approx 4.2 \times 10^{11}$ modular operations per prime in black-box Krylov/Wiedemann solvers, with no a priori bound on denominator bit-length for CRT reconstruction.
   * **State-space explosion for $(2, 2^k)$ ($k \ge 4$):** Because $\log_p |A_{b, p^k}| \sim \frac{\pi}{2} k^2/r$ and observability minimization compresses framed $b = 2$ orbits by $< 2\%$, exact rational solving already reaches $\sim 1.48 \times 10^6$ states in giant non-symmetric SCCs at $(2, 16)$ and becomes practically intractable at $k \ge 5$ ($\log_2 |A_{2, 32}/\mathcal{B}_{2, 32}| = 65$), leaving the motivating $m = 2^k$ density problem unresolved beyond $k = 3$.

---

#### **[MINOR]**

1. **Mathematical imprecision in the $\Theta(2^{-k})$ decay criterion of Conjecture 2**
   * Conjecture 2 states that geometric decay $\mu(2, 2^k) = \Theta(2^{-k})$ requires the conditional entry probabilities $p_k := \mu(2, 2^k)/\mu(2, 2^{k-1})$ into $\ker \Phi_k$ to remain bounded away from $0$ and $1$, and defines falsification as $p_k \to 0$ or $1$. Because $\mu(2, 2^k) = \prod_{j=3}^k p_j$ (assuming $\mathrm{basin}(B_k) = \ker \Phi_k$), keeping $p_j$ bounded away from $0$ and $1$ only yields $c_1^k \le \mu(2, 2^k) \le c_2^k$; exact $\Theta(2^{-k})$ scaling requires the partial sums $\sum_{j=3}^k \log(2 p_j)$ to remain bounded, and $p_k$ converging to any constant in $(0, 1) \setminus \{1/2\}$ already falsifies $\Theta(2^{-k})$.

2. **Unstated reachability hypothesis for reducing $\mu(b, 2^k)$ to $Q_k$ at $k \ge 5$**
   * Equating $\mu(b, 2^k)$ to absorption into $(0, 0) \in Q_k$ requires not only $\mathrm{basin}(B_k) = \ker \Phi_k$ (explicitly flagged as open for $k \ge 5$ in Conjecture 2), but also that every reachable bubble state in $\mathcal{B}_{b, 2^{k-1}}$ eventually enters $0 \in A_{b, 2^{k-1}}$ so trajectories lift into $K_k$. While independently verified for framed $(2, 8)$ and $(2, 16)$ ($k = 3, 4$), this condition is not proved or explicitly listed as a required hypothesis for general $k \ge 5$ or general $b \equiv 2 \pmod 4$ at $k \ge 4$.

3. **Off-by-one factual error in the reported BFS maximum depth of $Q_3(6)$**
   * The proposal reports a maximum depth of $7$ for the BFS on $Q_3(6)$ from the framed root. Independent 0-indexed BFS yields the exact depth distribution `[(0, 1), (1, 29), (2, 684), (3, 12799), (4, 59635), (5, 33915), (6, 969)]` (summing to $108{,}032$), so the true maximum depth is **6**, not **7**. This does not affect the depth-3 trapping proof.

4. **Omission of the qualifier "closed" in the statements of Theorems 1 and 2**
   * Both theorem statements assert that $A_{b, p^k}$ (resp. $A'_{b, p^k}$) is "the minimal coordinate-aligned quotient of $\mathcal{J}$ determining $P \pmod{p^k}$ at all descendants," omitting the qualifier *closed* under all $b^2$ child maps $M_{e, f}$, whereas both proofs assume a closed coordinate-aligned quotient to invoke well-definedness of higher child jets.

5. **Inaccurate small-$k$ size comparison between $A_{b, p^k}$ and $A'_{b, p^k}$**
   * The introduction describes $A_{b, p^k}$ as "a smaller finite abelian $p$-group quotient" than $A'_{b, p^k}$. For $r = r' = 1$, exact evaluation of the proposal's own precision profiles gives $\log_p |A_{b, p^k}| > \log_p |A'_{b, p^k}|$ throughout $1 \le k \le 5$ ($6$ vs. $2$, $19$ vs. $8$, $34$ vs. $20$, $56$ vs. $40$, $82$ vs. $70$), with $A_{b, p^k}$ becoming smaller only asymptotically for $k \ge 6$ ($108$ vs. $112$).

6. **Localized notational and phrasing inaccuracies**
   * *Section 2 (Expanded recurrence):* Parent jets appearing in $(X^a Y^c P')$ and $(X^a Y^c R')$ are described as "$P(u, v)$ and $R(u, v)$ ($0 \le u \le a, 0 \le v \le c$)," omitting the $(\delta_x, \delta_y)$ shift (actual parent indices reach $a + 1$ and $c + 1$).
   * *Section 4 ($(2, 8)$ arbitrary starting pictures):* The statement "all $64/64$ states of $A_{2, 2}$ and all $8{,}192/8{,}192$ states of $K_2$ reach $0 \in A_{2, 4}$" conflates the quotient $A_{2, 2}$ (whose states reach $0 \in A_{2, 2}$, lifting elements of $A_{2, 4}$ into $K_2$) with a subgroup of $A_{2, 4}$.
   * *Section 4 ($(2, 16)$ bottleneck):* The claim "already $93.9\%$ of $A_{2, 4}$ lies in a single SCC" applies to the *reachable* framed subgraph ($3{,}288 / 3{,}503$), not the full $524{,}288$-state group $A_{2, 4}$.
   * *Conjecture 4 (1D diagonal formula):* The mod-$4$ congruence $b^2 + B(b e_0 + \binom{b}{2}) + b\binom{b}{2} \equiv \binom{b}{2} + 2(e_0 + 1) \pmod 4$ omits repeating the restriction $b \equiv 2 \pmod 4$ on the congruence itself (it fails for $b \not\equiv 2 \pmod 4$, e.g., $b = 3, 4$).

7. **Computational rather than closed-form derivation of $17/40$ and limited parsimony/leverage of auxiliary machinery for $b = 2$**
   * While $Q_3(2) = A_{2, 4} \times \mathbb{F}_2$ reduces framed $(2, 8)$ from $743{,}748$ to $7{,}006$ states, obtaining $17/40$ still relies on solving a $7{,}006$-variable sparse linear system without yielding a conceptual derivation of the denominator $40$ or an analytic ergodic/mixing mechanism for $k \ge 4$. Additionally, for the primary $b = 2$ regime, the Dual-HNF observability machinery yields $< 2\%$ reachable-state compression (and risks intermediate coefficient swell in unreduced integer HNF as row counts grow as $O(b^2 N_k)$), while the profinite limit $\widehat{A}_{b, p} \cong \prod_{a, c \ge 0}(\mathbb{Z}_p \oplus \mathbb{Z}_p)$ serves primarily as descriptive framing.

8. **Incomplete literature positioning against $p$-linear schemes and baseline Conant gasket prior art**
   * While the proposal accurately positions itself against Salon (1986, 1987), Allouche & Shallit (2003), Denef & Lipshitz (1987), and Rowland & Yassawi (2015, 2017), it omits the closely related matrix formalism of $p$-linear schemes modulo $p^r$ (Henningsen & Straub 2022; Beukers 2024) and the primary technical report on the baseline Conant gasket (McIlroy 2023), slightly overstating the novelty of the linear prime-power automaton wrapper (though not of the graded jet-deficit or obstruction-tower theorems).

## Individual Reviews

### Reason for Winning

The reference idea was considered stronger than the competing proposals for the following reasons:

1. **Direct, Comprehensive Engagement with the $(b, m)$ Parameter Space:**
   - It directly addresses every core anchor of the research goal: the coprime no-bubble regimes ($L \nmid b$ and $L \nmid b(b-1)$), the prime-power bubble shares ($17/40$ for $(2, 8)$ and the transition at $(2, 16)$), and composite moduli via Chinese Remainder Theorem coupling and Fréchet bounds.
   - It unifies the $(b, p^k)$ parameter space through a three-way $p$-adic jet trichotomy ($p \nmid b(b-1)$, $p \mid b-1$, and $p \mid b$), establishing exact closed-form subdivision coefficients $c_i(b, j, s, f_0)$ and minimal coordinate-aligned finite abelian $p$-group quotients ($A_{b, p^k}$ and $A'_{b, p^k}$).

2. **Complete Analytical Proofs of the $\mathbb{F}_2$-Obstruction Tower and $\mathrm{Ext}^1$ Dichotomy:**
   - Rather than bypassing the $2^k$ bubble-coverage mechanism or relying solely on finite-$k$ computer checks, the reference idea analytically proves the universal single-step $\mathbb{F}_2$-invariant functional $\Phi_k$ (Theorem 3), universal bubble annihilation $\Phi_k(B_k) = 0$ (Theorem 4), and the exact $\mathrm{Ext}^1$ splitting dichotomy ($k = 3$ splits as $A_{b, 4} \times \mathbb{F}_2$, whereas $k \ge 4$ yields non-split extensions) for all $b \equiv 2 \pmod 4$ and all $k \ge 3$.
   - Its proof discipline and completeness stand out against competitors that either omit key proofs (such as $\Phi_k(B_k) = 0$) or suffer from frequent proof-sketch, domain, and notational errors.

3. **Verified Finite-Level Resolutions and Right-Sized Linear Algebra:**
   - By combining finite abelian $p$-group quotients with Pontryagin-dual observability minimization (Dual-HNF pullback closure), it compresses $(2, 8)$ to a $7{,}006$-state split quotient $Q_3(2)$ and resolves $\mu(2, 8) = 17/40$ for both framed and arbitrary starting pictures.
   - It rigorously proves positive-measure trapping in framed $(6, 8)$ at depth $3$ and verifies the non-trapping benchmark $\mu(3, 9) = 1$.

4. **Avoidance of Severe Core-Narrative Errors:**
   - Compared to non-abelian or alternative formulations that introduce steep complexity only to hit $10^{32}$-scale state-space walls, rely on invalid finite-level bubble criteria, or make false cross-disciplinary claims (such as attributing Kazhdan's property $(T)$ to $\mathrm{Aut}(F_2)$ or claiming odd-prime cocycle decoupling that fails on nearly half the grid), the reference idea's core theorems and finite-level benchmarks remain mathematically sound and independently verified.

## How this idea was made

**Derived from:**

- Analyze Conant gasket bubble shares using p-adic jet trichotomy and composite coupling (`willing-rose-orca`): `cosci/run-1/high-potential/analyze-conant-gasket-bubble-shares-using-p-adic-jet-trichot-1b25cde7.md`

## References
<!-- citation_style: ieee -->

[159] E. Rowland and R. Yassawi, [**Algebraic power series and their automatic complexity II: modulo prime powers**](https://arxiv.org/abs/2408.00750), *arxiv.org*, 2024.

[164] E. Charlier, T. Karki, and M. Rigo, [**Multidimensional Generalized Automatic Sequences and Shape-symmetric   Morphic Words**](https://arxiv.org/abs/0907.0615), *arxiv.org*, 2009.

[175] E. Rowland and R. Yassawi, [**Automatic congruences for diagonals of rational functions**](https://arxiv.org/abs/1310.8635), *arxiv.org*, 2013. 10.5802/jtnb.901

[210] D. Alpay, D. Levanony, and A. Pinhas, [**Linear State space theory in the white noise space setting**](https://arxiv.org/abs/0911.2574), *arxiv.org*, 2009.

[431] S. Yurkevich, [**Diagonal Representation of Algebraic Power Series: A Glimpse Behind the Scenes**](https://arxiv.org/abs/2010.14386), *arxiv.org*, 2020.

[432] A. Bostan, L. Dumont, and B. Salvy, [**Algebraic Diagonals and Walks**](https://arxiv.org/abs/1510.04080), *arxiv.org*, 2015. 10.1145/2755996.2756663

[522] E. Rowland, R. Yassawi, and C. Krattenthaler, [**Lucas congruences for the Ap\'ery numbers modulo $p^2$**](https://arxiv.org/abs/2005.04801), *arxiv.org*, 2020.

[523] A. Straub, [**Gessel-Lucas congruences for sporadic sequences**](https://arxiv.org/abs/2301.12248), *arxiv.org*, 2023.

[524] [**Currently browsing: Items authored or edited by Reem Yassawi - Open Research Online**](https://oro.open.ac.uk/view/person/ry652.html), *open.ac.uk*.

[529] D. Alpay and G. Salomon, [**Non-commutative stochastic distributions and applications to linear   systems theory**](https://arxiv.org/abs/1209.4580), *arxiv.org*, 2012.

[648] [**Automatic Sequences - Cambridge University Press & Assessment**](https://www.cambridge.org/core/books/automatic-sequences/B092437A099192BA22DE4CF638142558), *cambridge.org*.

[651] [**multidimensional generalized automatic sequences and shape-symmetric morphic words - ORBi**](https://orbi.uliege.be/bitstream/2268/125824/1/ckr-final-20090114-AutoMathA.pdf), *uliege.be*.

[655] [**Multidimensional Automatic Sequences (Chapter 14) - Cambridge University Press & Assessment**](https://www.cambridge.org/core/books/automatic-sequences/multidimensional-automatic-sequences/546CC923C8A6D61F9C865CC54B74B035), *cambridge.org*.

[676] [**Browse by publication year: 2017 - Open Research Online**](https://oro.open.ac.uk/view/year/2017.html), *open.ac.uk*.

