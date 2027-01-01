# Alternating 1D Shears and p-Adic Jet Trichotomy Govern Conant Gasket Dynamics

**Goal:** Abstract & Intersectional Structure of the Conant Gasket
**Status:** HIGH POTENTIAL
**Review score:** 4.0 / 5
**Tournament record:** 9 won, 8 lost, 1 drawn of 18
**Generated on:** December 31, 2026

---

> ### Agent Insights
>
> The evaluation highlights rigorous algebraic factorizations and valuable analytical insights regarding modular dynamics and symmetry structures. While core foundational proofs and select benchmark verifications demonstrate high reliability, subsequent analytical claims regarding global spectral gaps and asymptotic decay rates face substantial mathematical and computational challenges. Specifically, certain global spectral properties do not hold uniformly across all components, and the extensive state-space growth presents notable obstacles for exhaustive verification at higher parameter levels. Addressing these remaining gaps requires refined local bounding techniques and alternative computational strategies to substantiate the asymptotic conjectures.

## Abstract

The proposed framework factors the 2D $(b, m)$ Conant gasket subdivision map into alternating 1D horizontal and vertical prefix-sum shears acting on infinite jet spaces, yielding—via Chinese Remainder Theorem decomposition over prime-power moduli $p^k$—a $p$-adic trichotomy: coprime non-contracting ($p \nmid b(b-1)$, no finite quotient), coprime contracting ($p \mid b-1$, linear-precision finite abelian $p$-group quotients $A'_{b, p^k}$ that remain bubble-free on framed pages), and non-coprime contracting ($p \mid b$, quadratic-precision minimal coordinate-aligned quotients $A_{b, p^k}$ generating 2D $b$-automatic sequences with exact rational bubble shares). Within the $p \mid b$ branch, the authors prove that outside $b \equiv 2 \pmod 4$ the high-order jet block is jointly nilpotent, whereas for all $b \equiv 2 \pmod 4$ and $k \ge 3$ a universal single-step $\mathbb{F}_2$-invariant functional $\Phi_k$ (with no $\mathbb{Z}/4\mathbb{Z}$ lift) annihilates kernel bubbles and creates a trapping hyperplane, inducing a hierarchy of central $\mathbb{F}_2$-extensions and a factored Walsh–Fourier fiber-bias transfer operator $T_\psi = T^H_\psi \circ T^V_\psi$ that halves the rational linear system, reduces sparse out-degree from $b^2$ to $2b$, explains the $17/40$ bubble share at $(2,8)$, proves positive-measure trapping at $(6,8)$, and reduces $(2,16)$. Extending this shear decomposition to $d$-dimensional cubical grids yields a $d$-dimensional $p$-adic trichotomy, uncovers an instantaneous level-0 collapse and permanent coset lock whenever $p \mid (d-1)$ (overturning the 2D coprime no-bubble theorem), and predicts a dimension-shifted parity transition at $m = 2^{d+1}$, accompanied by Pontryagin-dual observability minimization and concrete computational benchmarks and falsification criteria.

## Attributes

| Attribute | Value |
|---|---|
| Mathematical Framework | p-adic Dynamics |
| Evidence Strength | 5 |
| Correctness | 4 |
| Novelty | 4 |
| Feasibility | 3 |

## Core Hypothesis and Innovations

### Structural Architecture: Alternating 1D Shears, the \(p\)-Adic Jet Trichotomy, and Composite Coupling

In the baseline planar construction (`co-scientist-brief.md`), each cell at level \(n\) records cumulative top-edge and left-edge sums \((P, R) \in (\mathbb{Z}/m\mathbb{Z})^2\) that evolve across one subdivision via strict horizontal and vertical prefix-sum operators \(X\) and \(Y\). Because the update equations are \(\mathbb{Z}\)-linear, the Chinese Remainder Theorem decomposes the dynamics modulo \(m = \prod_{i=1}^s p_i^{k_i}\) into a direct product over prime-power factors \(p_i^{k_i} \parallel m\), and a cell is a bubble modulo \(m\) if and only if it is simultaneously a bubble modulo every \(p_i^{k_i}\).

Rather than expanding the 2D subdivision map directly, observe that the baseline construction already executes in two sequential 1D half-steps: first adding \(b - 1\) vertical rays inside every column (refining the \(b^n \times b^n\) grid to a \(b^{n+1} \times b^n\) rectangular grid), and then adding \(b - 1\) horizontal rays inside every row (refining to \(b^{n+1} \times b^{n+1}\)). Writing \(B = b - 1\), the full child map \(M_{e, f}\) (\(0 \le e, f < b\)) factors exactly as a composition of two 1D shears,
\[
M_{e, f} \;=\; V_f \circ H_e,
\]
where the horizontal shear \(H_e\) and vertical shear \(V_f\) act on the grid fields by
\[
H_e(P, R) \;=\; \bigl(P,\; R + B(XP) + eP\bigr) \;=:\; (P_1, R_1), \qquad
V_f(P_1, R_1) \;=\; \bigl(P_1 + B(Y R_1) + f R_1,\; R_1\bigr) \;=:\; (P', R').
\]
Because \(Y\) acts solely on the unrefined row index during \(H_e\), it commutes with \(H_e\) (so \(Y R_1 = Y T_e\)), and symmetrically the refined horizontal prefix sum \(X_1\) commutes with \(V_f\). Lifting each cell state to the infinite jet vector of all iterated strict prefix sums \(X^a Y^c P\) and \(X^a Y^c R\), each 1D shear expands child jets as finite integer linear combinations of parent jets along a single axis, with leading coefficients weighted by powers of \(b\) and \(B = b - 1\). For any prime-power modulus \(p^k\), this partitions the parameter space into three algebraic regimes:

```mermaid
flowchart TD
    A["Factor M(e,f) = V(f) o H(e) on infinite prefix-sum jets"] --> B{"Divisibility of b and b-1 by prime p"}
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
- **Coprime contracting regime (\(p \mid b - 1\)).** Because \(v_p(B) \ge 1\) while \(p \nmid b\), powers of \(B\) truncate the jet space along a linear precision boundary, yielding a finite abelian \(p\)-group tree automaton \(A'_{b, p^k}\) on which both \(H_e\) and \(V_f\) act as endomorphisms, with state bit-length growing cubically in \(k\). On framed pages, every cell remains bubble-free for all \(k \ge 1\): the canonical surjection \(A'_{b, p^k} \twoheadrightarrow A'_{b, p} \cong \mathbb{F}_p^2\) maps any bubble modulo \(p^k\) to a bubble modulo \(p\), where \(H_e\) and \(V_f\) reduce to elementary shears in \(\mathrm{SL}_2(\mathbb{F}_p)\) preserving \((P, R) \not\equiv (0, 0) \pmod p\). On non-framed starting pictures containing cells with \((P, R) \equiv (0, 0) \pmod p\), trajectories enter \(\ker(A'_{b, p^k} \to A'_{b, p})\), where \(A'_{b, p^k}\) governs the 2D automatic dynamics modulo \(p^k\) (\(k \ge 2\)); whether partial bubble coverage can arise inside this kernel remains an untested question, directly inspectable at \((b, p^k) = (3, 4)\) where \(|A'_{3, 4}| = 256\).
- **Non-coprime contracting regime (\(p \mid b\)).** Because \(v_p(b) \ge 1\) while \(p \nmid B\), powers of \(b\) truncate the jet space along a tighter quadratic precision boundary, yielding a finite abelian \(p\)-group quotient \(A_{b, p^k}\) whose bit-length grows quadratically in \(k\). Here bubbles can form, and their asymptotic Lebesgue measure \(\mu(b, p^k)\) is necessarily an exact rational number.

**Quantitative coupling for composite moduli.** For composite \(m = \prod_{i=1}^s p_i^{k_i}\), let \(E_i\) be the event that an i.i.d. uniform infinite child word \(\omega = ((e_1, f_1), (e_2, f_2), \dots)\) produces a bubble modulo \(p_i^{k_i}\). Then \(\mu(b, m) = \mathbb{P}(\bigcap_{i=1}^s E_i)\). Because the prime-power components share the *same* child indices \((e_n, f_n)\) on the diagonal of the product automaton, the events \(E_i\) are dynamically coupled rather than statistically independent, so \(\mu(b, m)\) need not equal \(\prod_i \mu(b, p_i^{k_i})\). Exactly three quantitative cases arise:
1. If any \(p_i \nmid b\), then \(\mu(b, p_i^{k_i}) = 0\) on framed pages, forcing \(\mu(b, m) = 0\).
2. If every \(p_i \mid b\) and \(\mu(b, p_j^{k_j}) = 1\) for all \(j \neq i_0\), then \(\mathbb{P}(E_j) = 1\) for all \(j \neq i_0\), so without any independence assumption \(\mu(b, m) = \mu(b, p_{i_0}^{k_{i_0}})\).
3. If two or more prime factors dividing \(b\) each have shares strictly in \((0, 1)\), \(\mu(b, m)\) remains an exact rational number governed by joint absorption on \(\prod_{i=1}^s A_{b, p_i^{k_i}}\), bounded unconditionally by the Fréchet inequalities \(\max\bigl(0, \sum_{i=1}^s \mu(b, p_i^{k_i}) - (s - 1)\bigr) \le \mu(b, m) \le \min_i \mu(b, p_i^{k_i})\) [cite: 519]. (Under Conjecture 4 below, at most \(p = 2\) yields a share strictly in \((0, 1)\) on framed pages, making Case 3 vacuous on framed pages unless Conjecture 4 fails.)

---

### Exact Finite Jet Quotients via 1D Shear Factorization

Let \(\mathcal{J}\) be the free abelian group on formal jet symbols \(\{X^a Y^c P,\; X^a Y^c R\}_{a, c \ge 0}\), abbreviated \(P(a, c)\) and \(R(a, c)\), and let \(\mathcal{J}^{\mathrm{mid}}\) denote the corresponding intermediate jet group on symbols \(P_1(a, c), R_1(a, c)\) after horizontal subdivision.

#### Closed-Form 1D Subdivision Coefficients

For any 1D function \(F\) and \(G(bk + f) = \binom{f}{s} F(k)\) with \(s \in \{0, 1\}\), the iterated strict prefix sum satisfies \((Y^j G)(bq + f_0) = \sum_{i=0}^j c_i(b, j, s, f_0) (Y^i F)(q)\). Applying the hockey-stick identity to the block contribution [cite: 689, 690] \(g_s(d) = \sum_{f=0}^{b-1} \binom{f}{s} \binom{bd + f_0 - f - 1}{j - 1}\) and expanding in the Newton basis \(\binom{d - 1}{i - 1}\) via forward differences yields exact closed forms for all \(j \ge 0\), \(0 \le i \le j\), and \(0 \le f_0 < b\) (with convention \(c_{-1} := 0\)):
\[
c_i(b, j, 0, f_0) = \sum_{t=0}^{i} (-1)^{i - t} \binom{i}{t} \binom{bt + f_0}{j}, \qquad
c_i(b, j, 1, f_0) = c_i(b, j + 1, 0, f_0) - b\, c_{i - 1}(b, j, 0, f_0).
\]
In particular, \(c_0(b, j, s, f_0) = \binom{f_0}{j + s}\); the leading coefficients are \(c_j(b, j, 0, f_0) = b^j\) (\(j \ge 0\)) and \(c_j(b, j, 1, f_0) = \binom{b}{2} b^{j-1}\) (\(j \ge 1\), with \(c_0(b, 0, 1, f_0) = f_0\)); and the sub-leading \(s = 0\) coefficient is
\[
c_{j-1}(b, j, 0, f_0) = b^{j-1} f_0 + \binom{b}{2} b^{j-2}(j - 1) \qquad (j \ge 2), \qquad c_0(b, 1, 0, f_0) = f_0.
\]
*(Provenance: analytically derived from the hockey-stick identity and independently verified against direct iterated prefix-sum evaluation for \(b \in \{2, 3, 4, 5, 6\}\), \(s \in \{0, 1\}\), \(0 \le j \le 5\), and all \(0 \le f_0 < b\).)*

In jet coordinates, the two 1D shears take the purely single-axis forms
\[
\begin{aligned}
P_1(a, c) &= \sum_{u=0}^{a} c_u(b, a, 0, e_0)\, P(u, c), \\
R_1(a, c) &= \sum_{u=0}^{a} c_u(b, a, 0, e_0)\bigl(R(u, c) + B P(u + 1, c)\bigr) + \sum_{u=0}^{a} c_u(b, a, 1, e_0)\, P(u, c),
\end{aligned}
\]
and
\[
\begin{aligned}
R'(a, c) &= \sum_{v=0}^{c} c_v(b, c, 0, f_0)\, R_1(a, v), \\
P'(a, c) &= \sum_{v=0}^{c} c_v(b, c, 0, f_0)\bigl(P_1(a, v) + B R_1(a, v + 1)\bigr) + \sum_{v=0}^{c} c_v(b, c, 1, f_0)\, R_1(a, v).
\end{aligned}
\]

#### Theorem 1 (Coordinate-Aligned Jet Quotient for \(p \mid b\) — proved universally)

*Fix integers \(b \ge 2\), a prime \(p \mid b\) with \(r = v_p(b) \ge 1\), and \(k \ge 1\). Define the deficit functions \(d_P(a, c) = \binom{a}{2} + \binom{c}{2}\) and \(d_R(a, c) = \binom{a+1}{2} + \binom{c}{2}\), the precision profile \(w_Q(a, c) = \max(0,\, k - r\, d_Q(a, c))\), and the finite abelian \(p\)-groups*
\[
A_{b, p^k} \;=\; \bigoplus_{a, c \ge 0} \left(\mathbb{Z}/p^{w_P(a, c)}\mathbb{Z} \;\oplus\; \mathbb{Z}/p^{w_R(a, c)}\mathbb{Z}\right), \qquad
A^{\mathrm{mid}}_{b, p^k} \;=\; \bigoplus_{a, c \ge 0} \left(\mathbb{Z}/p^{w_P(a, c)}\mathbb{Z} \;\oplus\; \mathbb{Z}/p^{w_P(a, c)}\mathbb{Z}\right)
\]
*(where \(A^{\mathrm{mid}}_{b, p^k}\) has completely symmetric deficits \(d_{P_1}(a, c) = d_{R_1}(a, c) = \binom{a}{2} + \binom{c}{2}\)). Then \(H_{e_0}\) descends to a group homomorphism \(A_{b, p^k} \to A^{\mathrm{mid}}_{b, p^k}\), \(V_{f_0}\) descends to \(A^{\mathrm{mid}}_{b, p^k} \to A_{b, p^k}\), and their composition \(M_{e_0, f_0} = V_{f_0} \circ H_{e_0}\) is an endomorphism of \(A_{b, p^k}\) determining \((P, R) \pmod{p^k}\) at all descendants. Moreover, \(A_{b, p^k}\) is the minimal coordinate-aligned quotient of \(\mathcal{J}\) determining \(P \pmod{p^k}\) at all descendants.*

The deficit asymmetry \(d_R(a, c) = d_P(a + 1, c)\) in \(A_{b, p^k}\) is thus purely a phase offset of the alternating cycle \(V_f \circ H_e\): the midpoint quotient \(A^{\mathrm{mid}}_{b, p^k}\) is completely symmetric in \((P_1, R_1)\), and observing the cycle after \(V_f\) catches \(R\) just before \(H_e\) multiplies its \(a\)-th horizontal jet by \(b^a\), saving \(ra\) digits of precision on \(R(a, c)\) relative to \(R_1(a, c)\).

**Proof.**
- *Closure via two 1D checks.* Well-definedness requires \(v_p(C_{\mathrm{term}}) \ge r\bigl(d_{\mathrm{src}} - d_{\mathrm{tgt}}\bigr)\) on every term. Since \(\binom{i + 1}{2} - \binom{j}{2}\) equals \(j\) for \(i = j\) and is \(\le 0\) for \(i \le j - 1\), while \(v_p(c_j(b, j, 0, f_0)) = v_p(b^j) = r j\) and every \(c_i \in \mathbb{Z}\) has \(v_p(c_i) \ge 0\), the single 1D valuation bound
  \[
  v_p\bigl(c_i(b, j, 0, f_0)\bigr) \;\ge\; r\left(\binom{i + 1}{2} - \binom{j}{2}\right) \qquad \forall\, 0 \le i \le j,\; 0 \le f_0 < b \tag{1}
  \]
  holds unconditionally.
  1. *Horizontal shear \(H_{e_0}: A_{b, p^k} \to A^{\mathrm{mid}}_{b, p^k}\).* For all \(0 \le u \le a\), \(P(u, c)\) in \(P_1(a, c)\) and \(e_0 P(u, c)\) in \(R_1(a, c)\) satisfy \(d_{\mathrm{src}} - d_{\mathrm{tgt}} = \binom{u}{2} - \binom{a}{2} \le 0\), while both \(R(u, c)\) and \(B P(u + 1, c)\) in \(R_1(a, c)\) satisfy \(d_{\mathrm{src}} - d_{\mathrm{tgt}} = \binom{u + 1}{2} - \binom{a}{2}\) with coefficient \(c_u(b, a, 0, e_0)\) (times \(1\) or \(B\)), covered directly by (1).
  2. *Vertical shear \(V_{f_0}: A^{\mathrm{mid}}_{b, p^k} \to A_{b, p^k}\).* For all \(0 \le v \le c\), \(R_1(a, v)\) in \(R'(a, c)\) satisfies \(d_{R_1}(a, v) - d_R(a, c) = -a + \binom{v}{2} - \binom{c}{2} \le 0\); \(P_1(a, v)\) and \(f_0 R_1(a, v)\) in \(P'(a, c)\) satisfy \(\binom{v}{2} - \binom{c}{2} \le 0\); and \(B R_1(a, v + 1)\) in \(P'(a, c)\) satisfies \(\binom{v + 1}{2} - \binom{c}{2}\) with coefficient \(B c_v(b, c, 0, f_0)\), again covered by (1).
- *Coordinate-aligned minimality.* Let \((\tilde{w}_P, \tilde{w}_R)\) define any closed coordinate-aligned quotient determining \(P \pmod{p^k}\), so \(\tilde{w}_P(0, 0) \ge k\). Using exclusively unique-source parent jets in \(M_{e_0, f_0} = V_{f_0} \circ H_{e_0}\) (preventing cross-term cancellation):
  1. In \(X^a P'\) (\(a \ge 0\)), \(P(a + 1, 0)\) arises uniquely via \(f_0 R_1 \leftarrow B(XP)\) with coefficient \(B b^a f_0\); setting \(f_0 = 1\) (valid since \(b \ge 2\)) forces \(\tilde{w}_P(a + 1, 0) \ge \tilde{w}_P(a, 0) - ra\), hence \(\tilde{w}_P(a, 0) \ge k - r\binom{a}{2}\).
  2. Symmetrically, in \(Y^c P'\) (\(c \ge 0\)), \(P(0, c + 1)\) arises uniquely via \(B(YR_1) \leftarrow e_0 P\) with coefficient \(B e_0 b^c\); setting \(e_0 = 1\) forces \(\tilde{w}_P(0, c) \ge k - r\binom{c}{2}\).
  3. In \(X^a Y^c P'\) for all \(a, c \ge 0\), \(P(a + 1, c + 1)\) arises uniquely via \(B(YR_1) \leftarrow B(XP)\) with coefficient \(B^2 b^{a+c}\) of valuation \(r(a + c)\), giving \(\tilde{w}_P(a + 1, c + 1) \ge \tilde{w}_P(a, c) - r(a + c)\); induction on \(\min(a, c)\) from Steps 1–2 yields \(\tilde{w}_P(a, c) \ge k - r d_P(a, c)\).
  4. For \(R(a, 0)\) (\(a \ge 0\)), the unique source in \(X^a P'\) is \(f_0 R_1 \leftarrow R\) with coefficient \(b^a f_0\); setting \(f_0 = 1\) forces \(\tilde{w}_R(a, 0) \ge \tilde{w}_P(a, 0) - ra \ge k - r\binom{a+1}{2}\). For \(R(a, c)\) with \(c \ge 1\), the unique source in \(X^a Y^{c-1} P'\) is \(B(YR_1) \leftarrow R\) with coefficient \(B b^{a+c-1}\), forcing \(\tilde{w}_R(a, c) \ge \tilde{w}_P(a, c - 1) - r(a + c - 1) \ge k - r d_R(a, c)\). Taking \(\max(0, \cdot)\) proves \(\tilde{w}_Q \ge w_Q\). \(\blacksquare\)

#### Theorem 2 (Coordinate-Aligned Jet Quotient for \(p \mid (b - 1)\) — proved universally)

*Fix integers \(b \ge 2\), a prime \(p \mid (b - 1)\) with \(r' = v_p(b - 1) \ge 1\), and \(k \ge 1\). Define the linear-valuation profile*
\[
w'_P(a, c) \;=\; w'_R(a, c) \;=\; \max\bigl(0,\; k - r'(a + c)\bigr).
\]
*Then \(A'_{b, p^k} = \bigoplus_{a, c \ge 0} (\mathbb{Z}/p^{w'_P(a, c)}\mathbb{Z} \oplus \mathbb{Z}/p^{w'_R(a, c)}\mathbb{Z})\) is closed under both 1D shears \(H_{e_0}\) and \(V_{f_0}\) as endomorphisms, and is the minimal coordinate-aligned quotient of \(\mathcal{J}\) determining \(P \pmod{p^k}\) at all descendants.*

**Proof.** In \(H_{e_0}\), every term in \(P_1(a, c)\) and \(R_1(a, c)\) preserves or decreases \(a + c\), except \(B P(u + 1, c)\) (\(u \le a\)) which increases \(a + c\) by at most \(1\) while carrying the prefactor \(B\) of valuation \(r'\). Symmetrically, in \(V_{f_0}\), only \(B R_1(a, v + 1)\) (\(v \le c\)) increases \(a + c\) by at most \(1\), again carrying \(B\). Thus \(H_{e_0}\) and \(V_{f_0}\) are both endomorphisms of \(A'_{b, p^k}\). Minimality follows by induction on \(a + c\) using unique-source terms where \(b\) is a \(p\)-adic unit: \(\tilde{w}_P(0, 0) \ge k\) forces \(\tilde{w}_R(0, 0) \ge k\) via \(f_0 R\) in \(P'(0, 0)\) at \(f_0 = 1\); along \(c = 0\), \(B(XP)\) in \(R'(a - 1, 0)\) gives \(\tilde{w}_P(a, 0) \ge \tilde{w}_R(a - 1, 0) - r'\) and \(f_0 R\) in \(P'(a, 0)\) at \(f_0 = 1\) gives \(\tilde{w}_R(a, 0) \ge \tilde{w}_P(a, 0)\); symmetrically along \(a = 0\), \(B(YR)\) in \(P'(0, c - 1)\) gives \(\tilde{w}_R(0, c) \ge \tilde{w}_P(0, c - 1) - r'\) and \(e_0 P\) in \(R'(0, c)\) at \(e_0 = 1\) gives \(\tilde{w}_P(0, c) \ge \tilde{w}_R(0, c)\); and for \(a, c \ge 1\), \(B(XP)\) in \(R'(a - 1, c)\) and \(B(YR)\) in \(P'(a, c - 1)\) each step precision down by \(r'\). \(\blacksquare\)

*(Provenance: both theorems are proved analytically above and additionally confirmed by direct BFS closure of exact integer subdivision matrices across 11 tuples in the \(p \mid b\) branch and 6 tuples in the \(p \mid (b - 1)\) branch, including \(|A'_{3, 4}| = 256\) with \(N'_2 = 6, \log_2 = 8\).)*

#### Scaling Laws, 2D Automaticity, and Profinite Structure

1. **Asymptotic state-space growth.** In the \(p \mid b\) branch, active jets fill the quarter-disk \(\binom{a}{2} + \binom{c}{2} < k/r\), so the active generator count satisfies \(N_k \sim \pi k / r\) and \(\log_p |A_{b, p^k}| \sim \frac{\pi}{2} k^2 / r\). In the \(p \mid (b - 1)\) branch, setting \(m = \lceil k / r' \rceil\), the active generator count is \(N'_k = m(m + 1) \sim k^2 / (r')^2\) and \(\log_p |A'_{b, p^k}| = m(m + 1)\bigl(k - \frac{2r'(m-1)}{3}\bigr) \sim k^3 / (3(r')^2)\)—one full power of \(k\) larger in both generator count and bit-length. In both branches, every canonical projection \(\pi_k: A_{b, p^k} \to A_{b, p^{k-1}}\) (resp. \(A'\)) has an elementary abelian kernel \(K_k \cong \mathbb{F}_p^{N_k}\) because \(w(k)\) drops by \(1\) on every active generator when \(k \mapsto k - 1\).
2. **2D \([b, b]\)-automaticity and prolongability.** On both \(A_{b, p^k}\) and \(A'_{b, p^k}\), the framed root \(s_0 = (P = 1, R = 1, \text{all higher jets } 0)\) satisfies the leading-zero invariance (prolongability) condition \(M_{0, 0}(s_0) = s_0\), because \(H_0(s_0) = (1, 1, 0, \dots)\) and \(V_0(1, 1, 0, \dots) = s_0\). Consequently, the level-\(n\) edge-sum arrays \((P, R) \pmod{p^k}\) from a framed page form a single consistent infinite 2D \([b, b]\)-automatic sequence—characterized equivalently by finite \([b, b]\)-kernels and 2D uniform morphisms (extending Eilenberg 1974 and Cobham 1972 to higher dimensions via Salon 1986, 1987 and Allouche and Shallit 2003, Chapter 14; established prior art [cite: 166, 691]). For arbitrary initial states failing \(M_{0, 0}(s_0) = s_0\), the automaton generates a level-indexed family of finite-state tree outputs.
3. **Exact rationality of bubble shares.** A cell is locally blank modulo \(p^k\) when \(\Omega(x) := (P(0, 0),\, T_0(0, 0)) = (P(0, 0),\, R(0, 0) + B P(1, 0)) \equiv (0, 0) \pmod{p^k}\). The **bubble subgroup** \(\mathcal{B}_{b, p^k} \le A_{b, p^k}\) is the maximal subgroup inside \(\ker \Omega\) invariant under all \(b^2\) endomorphisms \(M_{e, f}\). On the finite reachable state set \(S \subseteq A_{b, p^k}\), the stochastic transition operator \(P_{\mathrm{MC}}\) acting on \(\mathbb{Q}^S\) by \((P_{\mathrm{MC}} h)(x) = \frac{1}{b^2} \sum_{e, f = 0}^{b-1} h(M_{e, f}(x))\) factors through \(S_{\mathrm{mid}} = \bigcup_e H_e(S) \subseteq A^{\mathrm{mid}}_{b, p^k}\) as \(P_{\mathrm{MC}} = P_H P_V\), where \((P_H g)(x) = \frac{1}{b}\sum_e g(H_e(x))\) and \((P_V h)(y) = \frac{1}{b}\sum_f h(V_f(y))\). Because \(P_{\mathrm{MC}}\) defines a finite-state Markov chain with rational transition probabilities (acting on functions over \(S\), not on the \(p\)-group \(A_{b, p^k}\) where \(1/b^2\) is undefined), the asymptotic bubble share \(\mu(b, p^k)\)—the absorption probability into \(\mathcal{B}_{b, p^k} \cap S\)—is necessarily an exact rational number.
4. **Profinite inverse limit and structural contrast with 1D profinite automata.** Because \(w_P, w_R \to \infty\) as \(k \to \infty\), the compatible surjections \(A_{b, p^{k+1}} \twoheadrightarrow A_{b, p^k}\) have an inverse limit \(\widehat{A}_{b, p} = \varprojlim_k A_{b, p^k}\) that as a compact topological abelian group is simply the countable product \(\prod_{a, c \ge 0} (\mathbb{Z}_p \oplus \mathbb{Z}_p)\); all nontrivial algebraic dynamics reside in the finite-level filtration \(\{A_{b, p^k}\}\) and the continuous endomorphisms \(\widehat{M}_{e, f}\). This provides a structural counterpart—not a direct theorem import—to the 1D finite congruence automata of Rowland and Yassawi (2015, *J. Théor. Nombres Bordeaux*) and the profinite automata of Rowland and Yassawi (2017, *Adv. Appl. Math.*), where the 2015 work builds constructively on Denef and Lipshitz (1987) for diagonals of rational functions and algebraic power series over \(\mathbb{Z}_p\) and reads base-\(p\) digits least-significant-digit-first, while the 2017 work constructs profinite automata that project modulo \(p^\alpha\) to the finite automata for the projected sequences; here, the automaton is natively 2D, most-significant-digit-first (top-down), and linear on finite abelian \(p\)-groups.

---

### The \(b \equiv 2 \pmod 4\) Obstruction Tower, Central Extensions, and Factored Twisted Transfer Dynamics

The finite quotient \(A_{b, p^k}\) and its elementary abelian kernel filtration \(K_k = \ker(A_{b, p^k} \to A_{b, p^{k-1}}) \cong \mathbb{F}_p^{N_k}\) (with midpoint counterpart \(K^{\mathrm{mid}}_k = \ker(A^{\mathrm{mid}}_{b, p^k} \to A^{\mathrm{mid}}_{b, p^{k-1}})\)) reveal the exact algebraic mechanism behind the phase transition at \((2, 8)\), explain why no \(\mathbb{Z}_2\)-valued conserved lift exists, uncover an infinite universal hierarchy of single-step \(\mathbb{F}_2\)-obstructions governing all bases \(b \equiv 2 \pmod 4\), prove joint nilpotency of the entire high-order jet block outside \(b \equiv 2 \pmod 4\), and induce a Walsh–Fourier fiber-bias decomposition that halves the bubble-share linear system while factoring its sparse out-degree from \(b^2\) to \(2b\).

#### Why No Multi-Step \(\mathbb{Z}_2\)-Lift Exists: Exact Diagonal Oscillation and Column Rigidity

At \(b = 2\), the coordinate \(P(2, 2) = X^2 Y^2 P\) and its companion \(R(1, 2) = X Y^2 R\) (both having deficit \(d = 2\)) first switch on at \(k = 3\) (\(m = 8\)). Evaluating the exact diagonal coefficient of \(P(2, 2)\) in \(P'(2, 2)\) from \(c_2(b, 2, 0, f_0) = b^2\), \(c_1(b, 2, 0, f_0) = b f_0 + \binom{b}{2}\), and \(c_2(b, 2, 1, f_0) = b\binom{b}{2}\) gives, for every \(b \ge 2\),
\[
P'(2, 2)[P(2, 2)] \;=\; b^4 + \Bigl(B\bigl(b e_0 + \tbinom{b}{2}\bigr) + b\tbinom{b}{2}\Bigr)\Bigl(B\bigl(b f_0 + \tbinom{b}{2}\bigr) + b\tbinom{b}{2}\Bigr).
\]
At \(b = 2\), this evaluates to \(25, 31, 31, 41\) for \((e_0, f_0) = (0, 0), (0, 1), (1, 0), (1, 1)\). For every \(b \equiv 2 \pmod 4\), \(b^4 \equiv 0 \pmod 4\), \(B \equiv 1 \pmod 4\), \(b \equiv 2 \pmod 4\), and \(\binom{b}{2}\) is odd, yielding the universal congruence
\[
P'(2, 2)[P(2, 2)] \;\equiv\; 1 + 2(e_0 + f_0) \pmod 4.
\]
To rule out any common \(\mathbb{Z}/4\mathbb{Z}\)-valued conserved functional \(\tilde{\Phi}: \ker(A_{b, 16} \to A_{b, 4}) \to \mathbb{Z}/4\mathbb{Z}\) lifting \(\Phi_3 \pmod 2\) (and hence any continuous \(\mathbb{Z}_2\)-valued lift), inspect the full \(P(2, 2)\)-column of \(M_{e_0, f_0}\) in the canonical basis of \(\ker(A_{b, 16} \to A_{b, 4})\)—namely \(2^{2 - d_g}[g]\) for \(d_g \le 2\) (order \(4\)) and \([g]\) for \(d_g = 3\) (order \(2\)). Any lift \(\tilde{\Phi}\) of \(\Phi_3 \pmod 2\) takes odd values on \([P(2, 2)]\) and \([R(1, 2)]\), and even values (in \(2\mathbb{Z}/4\mathbb{Z}\)) on all other kernel basis elements:
- On \(R(1, 2)\), the entry is \(R'(1, 2)[P(2, 2)] = B b^3 \equiv 0 \pmod 8\), contributing \(0 \pmod 4\).
- On generators with \(d_g \le 1\), the coefficient of \(2^{2 - d_g}[g]\) in \(M_{e_0, f_0}([P(2, 2)])\) is \(M_{e_0, f_0}[g, P(2, 2)] / 2^{2 - d_g}\), which only enters \(\tilde{\Phi}\) modulo \(2\). The only such generators with a nonzero \(P(2, 2)\)-entry are \(P(1, 1)\) (entry \(B^2 b^2 / 4 \equiv 1 \pmod 2\)), \(P(1, 2)\) (entry \(B^2 b(b f_0 + \binom{b}{2}) / 2 \equiv 1 \pmod 2\)), and \(P(2, 1)\) (entry \(B b(B(b e_0 + \binom{b}{2}) + b\binom{b}{2}) / 2 \equiv 1 \pmod 2\)), all independent of \((e_0, f_0)\) modulo \(2\).
- On generators with \(d_g = 3\) (order \(2\) in the kernel), every \(P(2, 2)\)-entry carries a factor of \(b\) and hence vanishes modulo \(2\), contributing \(0 \pmod 4\).

Thus \(\tilde{\Phi}(M_{e_0, f_0}([P(2, 2)])) \equiv \tilde{\Phi}([P(2, 2)])\bigl(1 + 2(e_0 + f_0)\bigr) + C \pmod 4\) for a constant \(C\) independent of \((e_0, f_0)\), which cannot equal \(\tilde{\Phi}([P(2, 2)]) \pmod 4\) for both \(e_0 + f_0 \equiv 0\) and \(1 \pmod 2\). Direct \(2\)-adic Smith Normal Form computation independently confirms that the coinvariants of \(\ker(A_{2, 2^k} \to A_{2, 4})\) under \(\{M_{e, f}\}\) collapse to \(\mathbb{Z}/2\mathbb{Z}\) [cite: 692, 693] (not \(\mathbb{Z}/2^{k-2}\mathbb{Z}\)) for every \(k \in \{3, 4, 5, 6\}\).

#### Theorem 3 (Universal Single-Step \(\mathbb{F}_2\)-Invariant Functional \(\Phi_k\) — proved for all \(b \equiv 2 \pmod 4\) and \(k \ge 3\))

*Fix any integer \(b \equiv 2 \pmod 4\) (so \(r = v_2(b) = 1\), \(B\) is odd, and \(\binom{b}{2}\) is odd) and any \(k \ge 3\). Equip \(K_k \cong \mathbb{F}_2^{N_k}\) and \(K^{\mathrm{mid}}_k\) with their canonical top-bit bases \(e_g = 2^{w_g(k) - 1}[g]\) over active generators \(g\) (\(d_g < k\)), and write \(t(\alpha, \gamma) := e^*_{P(\alpha, \gamma)} + e^*_{R(\alpha - 1, \gamma)} \in K_k^*\). Define*
\[
\Phi_k \;=\; \sum_{\substack{a \ge 2,\; c \ge 2 \\ \binom{a}{2} + \binom{c}{2} < k}} t(a, c) \;\in\; K_k^*, \qquad
\Phi_k^{\mathrm{mid}} \;=\; \sum_{\substack{a \ge 2,\; c \ge 2 \\ \binom{a}{2} + \binom{c}{2} < k}} e^*_{R_1(a, c)} \;\in\; (K^{\mathrm{mid}}_k)^*.
\]
*Then \(\Phi_k \circ V_{f_0}|_{K^{\mathrm{mid}}_k} = \Phi_k^{\mathrm{mid}}\) and \(\Phi_k^{\mathrm{mid}} \circ H_{e_0}|_{K_k} = \Phi_k\) for all \(0 \le e_0, f_0 < b\). In particular, \(\Phi_k\) is a common left \(1\)-eigenvector of all \(b^2\) restricted endomorphisms \(M_{e_0, f_0}|_{K_k}\).*

**Proof.** On top-bit kernels, a matrix entry \(\bigl(\mathrm{coeff}_{g', g} \cdot 2^{d_{g'} - d_g}\bigr) \bmod 2\) is nonzero precisely when the closure bound of Theorem 1 is tight (\(v_2(\mathrm{coeff}_{g', g}) = d_g - d_{g'}\)). For \(a, c \ge 2\):
1. *Action of \(V_{f_0}^*\):* In \(R'(a - 1, c)\), every parent jet satisfies \(d_{R_1}(a - 1, v) - d_R(a - 1, c) \le -(a - 1) \le -1\), so row \(R'(a - 1, c)\) vanishes on \(K^{\mathrm{mid}}_k\). In \(P'(a, c)\), \(P_1(a, v)\) and \(f_0 R_1(a, v)\) are even at \(v = c\) (carrying \(b^c\) and \(\binom{b}{2} b^{c-1}\)) and non-tight for \(v < c\). In \(B R_1(a, v + 1)\), tightness holds at \(v = c\) (\(v_2(b^c) = c\)) and—because \(c_{j-1}(b, j, 0, f_0) = b^{j-1} f_0 + \binom{b}{2} b^{j-2}(j - 1)\) is odd for \(b \equiv 2 \pmod 4\) **if and only if \(j = 2\)**—at \(v = c - 1\) iff \(c = 2\). Hence \(V_{f_0}^*(e^*_{P(a, 2)}) = e^*_{R_1(a, 2)} + e^*_{R_1(a, 3)}\) and \(V_{f_0}^*(e^*_{P(a, c)}) = e^*_{R_1(a, c + 1)}\) (\(c \ge 3\)). Summing over \(c \ge 2\) bijects \(\mathbb{Z}_{\ge 2}\) onto itself while never decreasing \(d\), yielding \(\Phi_k \circ V_{f_0}|_{K^{\mathrm{mid}}_k} = \Phi_k^{\mathrm{mid}}\).
2. *Action of \(H_{e_0}^*\):* In \(R_1(a, c)\), \(e_0 P(u, c)\) vanishes for \(a \ge 2\), while \(R(u, c) + B P(u + 1, c)\) is tight at \(u = a\) and at \(u = a - 1\) iff \(a = 2\). Hence \(H_{e_0}^*(e^*_{R_1(2, c)}) = t(2, c) + t(3, c)\) and \(H_{e_0}^*(e^*_{R_1(a, c)}) = t(a + 1, c)\) (\(a \ge 3\)). Summing over \(a \ge 2\) bijects \(\mathbb{Z}_{\ge 2}\) onto itself while preserving \(d < k\), yielding \(\Phi_k^{\mathrm{mid}} \circ H_{e_0}|_{K_k} = \Phi_k\). Composing gives \(\Phi_k \circ M_{e_0, f_0}|_{K_k} = \Phi_k\). \(\blacksquare\)

**Exact deformation schedule across \(k\).** For \(k = 3, 4\), only \((2, 2)\) satisfies \(\binom{a}{2} + \binom{c}{2} < k\), so \(\Phi_3 = \Phi_4 = t(2, 2)\) (supported on \(X^2 Y^2 P\) and \(X Y^2 R\)). At \(k = 5\) (\(m = 32\)), \((2, 3)\) and \((3, 2)\) (deficit \(4 < 5\)) enter \(K_5\), so the bare two-term functional \(X^2 Y^2 P + X Y^2 R\) fails invariance on \(K_5\) by the four order-5 terms \(4(X^3 Y^2 P + X^2 Y^3 P + X^2 Y^2 R + X Y^3 R) \pmod 8\), and adding \(t(2, 3) + t(3, 2)\) restores exact invariance. Similarly, \((3, 3)\) enters at \(k = 7\), and \((2, 4), (4, 2)\) enter at \(k = 8\). *(Provenance: invariance of \(\Phi_k\) is proved analytically above for all \(b \equiv 2 \pmod 4\) and \(k \ge 3\); uniqueness, i.e., \(\dim = 1\) for the common \(1\)-eigenspace on \(K_k\), is verified computationally for \(b = 2\) across \(k = 3, \dots, 13\) and for \(b = 6, 10\) across \(k = 3, 4, 5\), while an analytical proof of uniqueness remains open.)*

#### Theorem 4 (Universal Bubble Annihilation and Trapping Hyperplane — proved for all \(b \equiv 2 \pmod 4\) and \(k \ge 3\))

*For every \(b \equiv 2 \pmod 4\) and every \(k \ge 3\), \(\Phi_k\) vanishes identically on the kernel bubble subspace \(B_k := \mathcal{B}_{b, 2^k} \cap K_k\). Consequently, the affine hyperplane \(\{\Phi_k = 1\} \subset K_k\) of size \(2^{N_k - 1}\) is unconditionally a forward-invariant trapping set disjoint from \(\mathcal{B}_{b, 2^k}\).*

**Proof.** Let \(\mathrm{obs}_k \subseteq K_k^*\) be the minimal subspace containing the local blankness forms \(\{e^*_{P(0, 0)},\, t(1, 0)\}\) and invariant under \(M_{e_0, f_0}^*\) for all \(0 \le e_0, f_0 < b\); by finite-dimensional duality over \(\mathbb{F}_2\), \(B_k = \mathrm{obs}_k^\perp\), so \(\Phi_k(B_k) = 0 \iff \Phi_k \in \mathrm{obs}_k\). Evaluating \(M_{e_0, f_0}^* = H_{e_0}^* \circ V_{f_0}^*\) at \((e_0, f_0) \in \{(0, 0), (0, 1)\}\) for any \(b \equiv 2 \pmod 4\) yields:
- \(M_{0, 0}^*(e^*_{P(0, 0)}) = e^*_{P(0, 0)} + t(1, 1)\), so \(t(1, 1) = (M_{0, 0}^* + I)(e^*_{P(0, 0)}) \in \mathrm{obs}_k\);
- \(M_{0, 1}^*(e^*_{R(0, 1)}) = t(1, 0)\) and \(M_{0, 1}^*(e^*_{P(1, 1)}) = e^*_{P(1, 2)} + t(2, 2)\), so \(u := M_{0, 1}^*(t(1, 1)) + t(1, 0) = e^*_{P(1, 2)} + t(2, 2) \in \mathrm{obs}_k\);
- for all \(c \ge 2\) (dropping terms with deficit \(\ge k\)),
  \[
  M_{0, 1}^*(e^*_{P(1, 2)}) = e^*_{P(1, 2)} + e^*_{P(1, 3)} + t(2, 2) + t(2, 3), \qquad
  M_{0, 1}^*(e^*_{P(1, c)}) = e^*_{P(1, c + 1)} + t(2, c + 1) \;\; (c \ge 3).
  \]
Set \(L := M_{0, 1}^*\). By Theorem 3, \(W_k = \mathrm{span}\{t(a, c) : a, c \ge 2, d < k\}\) decomposes as \(\mathbb{F}_2 \Phi_k \oplus W_k'\), where \(W_k' = \mathrm{span}\{t(a, c) \in W_k : (a, c) \neq (2, 2)\}\) is \(L\)-invariant and nilpotent (strictly increasing \(a + c\)); likewise \(U_k = \mathrm{span}\{e^*_{P(1, c)} : c \ge 3, d < k\} \oplus W_k'\) is \(L\)-invariant and nilpotent. Writing \(u = \Psi_k + r_k + t(2, 2)\) with \(\Psi_k = \sum_{c \ge 2, \binom{c}{2} < k} e^*_{P(1, c)}\) and \(r_k \in U_k\), the \(e^*_{P(1, c)}\) terms telescope in \((L + I)(\Psi_k) = \sum_{c \ge 2, 1 + \binom{c}{2} < k} t(2, c) \in W_k\) (whose \(t(2, 2)\)-coefficient is \(1\)), while \((L + I)(r_k + t(2, 2)) \in U_k\). Applying \(L^m\) for any \(m \ge \max\{a + c - 3 : t(a, c) \in W_k\}\) annihilates \(U_k\) and projects \((L + I)(\Psi_k)\) onto \(\Phi_k\), giving \((M_{0, 1}^*)^m (M_{0, 1}^* + I)(u) = \Phi_k \in \mathrm{obs}_k\). Hence \(\Phi_k(B_k) = 0\), and forward invariance of \(\{\Phi_k = 1\}\) prevents any state in it from reaching \(\mathcal{B}_{b, 2^k}\). \(\blacksquare\)

*(Provenance: proved analytically above for all \(b \equiv 2 \pmod 4, k \ge 3\), and independently checked computationally against exact integer matrices for \(b \in \{2, 6, 10\}\) and \(k = 3, \dots, 15\).)*

#### Corollary (Exact Central \(\mathbb{F}_2\)-Extension Hierarchy and Splitting Dichotomy — proved universally)

*For every \(b \equiv 2 \pmod 4\) and every \(k \ge 3\), the hyperplanes \(H_k := \ker(\Phi_k) \le K_k\) and \(H_k^{\mathrm{mid}} := \ker(\Phi_k^{\mathrm{mid}}) \le K^{\mathrm{mid}}_k\) satisfy \(H_{e_0}(H_k) \subseteq H_k^{\mathrm{mid}}\) and \(V_{f_0}(H_k^{\mathrm{mid}}) \subseteq H_k\) for all \(0 \le e_0, f_0 < b\). Thus \(Q_k := A_{b, 2^k} / H_k\) and \(Q_k^{\mathrm{mid}} := A^{\mathrm{mid}}_{b, 2^k} / H_k^{\mathrm{mid}}\) form exact group-homomorphic quotients linked by \(H_{e_0}: Q_k \to Q_k^{\mathrm{mid}}\) and \(V_{f_0}: Q_k^{\mathrm{mid}} \to Q_k\), fitting into the central short exact sequence*
\[
0 \longrightarrow K_k / H_k \cong \mathbb{F}_2 \longrightarrow Q_k \xrightarrow{\;\pi\;} A_{b, 2^{k - 1}} \longrightarrow 0
\]
*with trivial shear action on the central subgroup \(\mathbb{F}_2 = \{0, \bar{e}\}\). As an abstract abelian group,*
\[
Q_k \;\cong\; \left(\bigoplus_{g \neq P(2, 2)} \mathbb{Z}/2^{w_g(k - 1)}\mathbb{Z}\right) \;\oplus\; \mathbb{Z}/2^{k - 2}\mathbb{Z}.
\]
*Consequently: (1) at \(k = 3\), \(Q_3 \cong A_{b, 4} \times \mathbb{F}_2\) splits canonically for all \(b \equiv 2 \pmod 4\); and (2) for every \(k \ge 4\), \(Q_k\) is a non-split abelian \(2\)-group extension representing the nonzero class in \(\mathrm{Ext}^1_{\mathbb{Z}}(\mathbb{Z}/2^{k-3}\mathbb{Z}, \mathbb{F}_2) \cong \mathbb{F}_2\) along \(P(2, 2)\), doubling its cyclic summand from \(\mathbb{Z}/2^{k-3}\mathbb{Z}\) to \(\mathbb{Z}/2^{k-2}\mathbb{Z}\).*

**Proof.** Among all \(g \in \mathrm{supp}(\Phi_k)\), the maximum precision is \(w_{\max} = w_P(2, 2) = k - 2\). Replacing each \([g]\) for \(g \in \mathrm{supp}(\Phi_k) \setminus \{P(2, 2)\}\) by the unimodular basis element \([\widetilde{g}] = [g] + 2^{w_{\max} - w_g(k)} [P(2, 2)]\) preserves its order \(2^{w_g(k)}\) and satisfies \(2^{w_g(k) - 1}[\widetilde{g}] = e_g + e_{P(2, 2)} \in H_k\). Quotienting by \(H_k\) halves the order of every generator except \([P(2, 2)]\), which retains order \(2^{k - 2}\) (since \(e_{P(2, 2)} = 2^{k - 3}[P(2, 2)] \notin H_k\)). For \(k \ge 4\), \(e_{P(2, 2)} \in 2 Q_k\) prevents any splitting homomorphism \(Q_k \to \mathbb{F}_2\). \(\blacksquare\)

#### Theorem 5 (Fiber-Bias Walsh–Fourier Decomposition and Factored Twisted Transfer Operator — proved universally)

*Fix any \(b \equiv 2 \pmod 4\) and \(k \ge 3\), and fix set-theoretic sections \(\sigma: A_{b, 2^{k-1}} \to Q_k\) and \(\sigma_{\mathrm{mid}}: A^{\mathrm{mid}}_{b, 2^{k-1}} \to Q_k^{\mathrm{mid}}\) sending \(0 \mapsto 0\) and \(\sigma(s_0^{(k-1)}) = s_0^{(k)}\) (explicitly realized by lifting the \(P(2, 2)\)- or \(R_1(2, 2)\)-coordinate with top bit \(0\)). Identifying \(Q_k \leftrightarrow A_{b, 2^{k-1}} \times \mathbb{F}_2\) and \(Q_k^{\mathrm{mid}} \leftrightarrow A^{\mathrm{mid}}_{b, 2^{k-1}} \times \mathbb{F}_2\):*
1. ***Factored cocycle-twisted skew-product dynamics:*** *The 1D shears act as*
   \[
   H_e(x, z) = \bigl(H_e(x),\; z + \psi^H_e(x)\bigr), \qquad
   V_f(y, z) = \bigl(V_f(y),\; z + \psi^V_f(y)\bigr),
   \]
   *so \(M_{e, f}(x, z) = \bigl(M_{e, f}(x),\; z + \psi_{e, f}(x)\bigr)\) with split cocycle \(\psi_{e, f}(x) = \psi^H_e(x) + \psi^V_f(H_e(x)) \pmod 2\) (a group homomorphism at \(k = 3\), and a nonlinear carry-bit map for \(k \ge 4\)).*
2. ***Exact fiber-sum / fiber-bias decoupling and \(2b\)-out-degree factorization:*** *Let \(p_0(x, z)\) be the probability of absorption into \((0, 0) \in Q_k\) and \(q_{k-1}(x)\) the probability of absorption into \(0 \in A_{b, 2^{k-1}}\). Then \(p_0(x, 0) + p_0(x, 1) = q_{k-1}(x)\) and \(p_0(x, 0) = \frac{1}{2}(q_{k-1}(x) + \Delta_k(x))\), where the **fiber bias** \(\Delta_k(x) := p_0(x, 0) - p_0(x, 1)\) satisfies \(\Delta_k(0) = 1\), \(\Delta_k(x) = 0\) on base-trapped states, and on the set \(V\) of non-trapped, nonzero base states:*
   \[
   \Delta_k(x) \;=\; (T_\psi \Delta_k)(x) \;:=\; \frac{1}{b^2} \sum_{e, f = 0}^{b-1} (-1)^{\psi_{e, f}(x)}\, \Delta_k\bigl(M_{e, f}(x)\bigr) \;=\; \bigl((T^H_\psi \circ T^V_\psi)\Delta_k\bigr)(x),
   \]
   *where \((T^H_\psi g)(x) = \frac{1}{b} \sum_{e=0}^{b-1} (-1)^{\psi^H_e(x)} g(H_e(x))\) and \((T^V_\psi h)(y) = \frac{1}{b} \sum_{f=0}^{b-1} (-1)^{\psi^V_f(y)} h(V_f(y))\) act across the bipartite graph \((V, V_{\mathrm{mid}})\) with \(V_{\mathrm{mid}} = \bigcup_e H_e(V)\).*
3. ***Unconditional invertibility and cocycle path-sum representation:*** *On \(V\), \(\rho((T_\psi)_V) \le \rho(P_V) < 1\), so \(I - (T_\psi)_V\) is unconditionally invertible and its unique rational solution equals the expected cocycle phase at the hitting time \(\tau_0\) of \(0\) in \(A_{b, 2^{k-1}}\):*
   \[
   \Delta_k(x) \;=\; \mathbb{E}_x\!\left[\mathbf{1}_{\{\tau_0 < \infty\}}\, (-1)^{\sum_{t=0}^{\tau_0 - 1} \psi_{e_{t+1}, f_{t+1}}(X_t)}\right].
   \]
   *By Wielandt's theorem on irreducible non-negative matrices (established prior art) [cite: 694, 695], on any strongly connected component \(C \subseteq V\) the spectral inequality is strict (\(\rho((T_\psi)_C) < \rho(P_C)\)) whenever either two child pairs map some \(x \in C\) to the same \(y \in C\) with opposite cocycle values, or \(C\) fails unitary diagonal gauge equivalence \((T_\psi)_C = e^{i\alpha} D P_C D^{-1}\).*
4. ***Exact bubble-share discrepancy:*** *Define \(\mathrm{basin}(B_k) \subseteq K_k\) as the set of states reaching \(B_k\) with positive probability. Whenever every reachable state of \(\mathcal{B}_{b, 2^{k-1}}\) reaches \(0 \in A_{b, 2^{k-1}}\) almost surely and kernel separation \(\mathrm{basin}(B_k) = \ker \Phi_k = H_k\) holds on \(K_k\), the bubble absorption probability \(h_k\) factors through \(Q_k\) as \(h_k(y) = p_0(y + H_k)\), and*
   \[
   \mu(b, 2^k) - \frac{1}{2}\,\mu(b, 2^{k-1}) \;=\; \frac{1}{2}\,\Delta_k(s_0).
   \]

**Proof.** By Theorem 3 and the Corollary, both \(H_e\) and \(V_f\) fix the central element \(\bar{e}\), giving the skew-product formulas in (1). The central involution \(\tau(x, z) = (x, z + 1)\) commutes with all \(M_{e, f}\) and swaps \((0, 0)\) and \((0, 1)\), so \(p_1(x, 0) = p_0(x, 1)\), giving \(p_0(x, 0) + p_0(x, 1) = q_{k-1}(x)\). Subtracting the harmonic equations for \(p_0(x, 0)\) and \(p_0(x, 1)\) yields \(\Delta_k = T_\psi \Delta_k\), and substituting \(\psi_{e, f}(x) = \psi^H_e(x) + \psi^V_f(H_e(x))\) factors \(T_\psi = T^H_\psi \circ T^V_\psi\), proving (2). Entrywise domination \(|(T_\psi)_V| \le P_V\) with Perron–Frobenius [cite: 696, 697] and Wielandt's theorem gives (3). Under the hypotheses of (4), because \(H_k\) is finite and forward-invariant under all \(M_{e, f}\), positive-probability reachability of \(B_k\) from every state in \(H_k\) automatically implies almost-sure absorption into \(B_k\). Thus a trajectory from a reachable \(y \in A_{b, 2^k}\) is absorbed into \(\mathcal{B}_{b, 2^k}\) iff its projection in \(A_{b, 2^{k-1}}\) hits \(0\) and its lift lands in \(K_k \setminus \{\Phi_k = 1\} = H_k\) (by Theorem 4), equivalently iff \(y + H_k \in Q_k\) hits \((0, 0)\); evaluating at \(s_0\) yields the discrepancy formula. \(\blacksquare\)

Theorem 5 delivers three immediate payoffs. First, it **halves the exact rational linear system** for every \(b \equiv 2 \pmod 4\) and \(k \ge 3\). Second, factoring \(T_\psi = T^H_\psi \circ T^V_\psi\) **reduces the sparse transfer-operator out-degree from \(b^2\) to \(2b\)**: applying \(T_\psi\) to a vector in a Krylov or multi-modular Wiedemann solver costs \(b(|V| + |V_{\mathrm{mid}}|)\) operations instead of \(b^2 |V|\) (e.g., an effective out-degree drop from \(36\) to \(12\) at \(b = 6\) whenever \(|V_{\mathrm{mid}}| \approx |V|\), scaling linearly in \(b\) for larger bases). Third, it explains near-halving dynamically: when trajectories mix through a giant strongly connected component in \(A_{b, 2^{k-1}}\) satisfying Wielandt's criterion, destructive cocycle interference (\(\rho((T_\psi)_V) < \rho(P_V)\)) exponentially damps long-path contributions to \(\Delta_k(s_0)\).

#### Proposition 6 (Joint Nilpotency of the High-Order Jet Block Outside \(b \equiv 2 \pmod 4\) — proved universally)

*Fix any integer \(b \ge 2\), a prime \(p \mid b\) with \(r = v_p(b) \ge 1\), and any \(k \ge 1\). Suppose \((p, r) \neq (2, 1)\) (either \(p\) is odd, or \(p = 2\) and \(4 \mid b\)). Then on \(K_k^* = \mathrm{Hom}(K_k, \mathbb{F}_p)\), the high-order jet subspace \(W_k := \mathrm{span}_{\mathbb{F}_p}\{e^*_{P(a, c)},\, e^*_{R(a - 1, c)} : a \ge 2, c \ge 2, r d < k\}\) is invariant under every \(M_{e_0, f_0}^*|_{K_k^*}\), and satisfies*
\[
M_{e_0, f_0}^*(e^*_{R(a - 1, c)}) \;=\; 0, \qquad
M_{e_0, f_0}^*(e^*_{P(a, c)}) \;=\; (b / p^r)^{a + c} B\, \bigl(e^*_{R(a, c + 1)} + B\, e^*_{P(a + 1, c + 1)}\bigr) \pmod p
\]
*(dropping terms with \(r d \ge k\)). Because every \(M_{e_0, f_0}^*|_{W_k}\) strictly increases \(a + c\) by \(2\), the semigroup generated by \(\{M_{e_0, f_0}^*|_{W_k}\}\) is jointly nilpotent: any product of more than \(\max(a + c) / 2\) operators vanishes identically on \(W_k\). Consequently, no nonzero subspace \(U \subseteq W_k\) can support a non-nilpotent (in particular, invertible, unit-eigenvalue, or non-unit-eigenvalue \(\lambda_{e, f} \in \mathbb{F}_p^\times\)) action of the semigroup, so no quotient of \(W_k^*\) can support a persistent obstruction functional at any \(k \ge 1\).*

**Proof.** Repeat the two 1D tightness checks of Theorem 3 modulo \(p\). Because \(v_p(\binom{b}{2}) = r - \mathbf{1}_{p = 2} \ge 1\) whenever \((p, r) \neq (2, 1)\), the sub-leading coefficient \(c_{j-1}(b, j, 0, f_0) \equiv \binom{b}{2}\mathbf{1}_{j = 2} \pmod p\) is divisible by \(p\) even at \(j = 2\). Hence only the leading \(u = a\) and \(v = c\) indices are tight, giving \(V_{f_0}^*(e^*_{R(a-1, c)}) = 0\), \(V_{f_0}^*(e^*_{P(a, c)}) = (b/p^r)^c B\, e^*_{R_1(a, c + 1)}\), and \(H_{e_0}^*(e^*_{R_1(a, c + 1)}) = (b/p^r)^a \bigl(e^*_{R(a, c + 1)} + B\, e^*_{P(a + 1, c + 1)}\bigr)\). Composing yields the displayed shift formula, which strictly increases \(a + c\) by \(2\) on every step and therefore makes the generated semigroup jointly nilpotent. \(\blacksquare\)

Direct linear-algebraic computation on the full kernel \(K_k\) (including low-index jets \(a \le 1\) or \(c \le 1\)) confirms that the space of common \(1\)-eigenvectors has dimension \(1\) on \(K_3\) for \((2, 8)\) and \((6, 8)\), and dimension \(0\) on \(K_2\) for \((3, 9)\) and \((5, 25)\), on \(K_3\) for \((3, 27)\), \((5, 125)\), and \((6, 27)\), on \(K_4\) for \((3, 81)\), on \(K_5\) for \((4, 32)\), and on \(K_2, K_3, K_4\) for \((4, 4), (4, 8), (4, 16)\).

---

### Extension to \(d\)-Dimensional Cubical Conant Gaskets

The alternating 1D shear factorization generalizes directly to any dimension \(d \ge 2\). At level \(n\), subdivide the unit \(d\)-cube \([0, 1]^d\) into \(b^n \times \dots \times b^n\) cubical cells indexed by \(x = (x_1, \dots, x_d)\), recording \(d\) cumulative codimension-\(1\) face sums \(F_1(x), \dots, F_d(x) \in \mathbb{Z}/m\mathbb{Z}\) (with \(F_1 = \dots = F_d = 1\) on the framed unit \(d\)-cube, and \((F_1, F_2) = (R, P)\) at \(d = 2\)). Passing from level \(n\) to \(n + 1\) applies \(d\) sequential 1D hyperplane subdivisions
\[
M_{e_1, \dots, e_d} \;=\; S^{(d)}_{e_d} \circ \dots \circ S^{(1)}_{e_1} \qquad (0 \le e_i < b),
\]
where \(S^{(i)}_{e_i}\) inserts \(b - 1\) hyperplanes normal to axis \(i\), each carrying the cumulative sum \(C_i := \sum_{j \neq i} F_j\) of all walls it crosses:
\[
S^{(i)}_{e_i}: \quad F_i' \;=\; F_i + B(X_i C_i) + e_i C_i, \qquad F_j' \;=\; F_j \;\; (j \neq i).
\]
Applying the exact same 1D closure argument of Theorems 1–2 to multi-index jets \(X_1^{a_1} \cdots X_d^{a_d} F_j\) (\(\mathbf{a} \in \mathbb{Z}_{\ge 0}^d\)) establishes three higher-dimensional structural results immediately:

1. **The \(d\)-dimensional \(p\)-adic jet trichotomy (proved universally).**
   - When \(p \mid b\) (\(r = v_p(b) \ge 1\)), the symmetric precision profile \(w_j(\mathbf{a}) = \max\bigl(0,\, k - r \sum_{\ell=1}^d \binom{a_\ell}{2}\bigr)\) defines a finite abelian \(p\)-group \(A^{(d),\mathrm{sym}}_{b, p^k}\) closed under every elementary shear \(S^{(i)}_{e_i}\) (tightening \(F_1\) to \(\binom{a_1+1}{2} + \sum_{\ell=2}^d \binom{a_\ell}{2}\) recovers \(A_{b, p^k}\) at \(d = 2\)). Active multi-indices fill a \(d\)-dimensional positive-orthant ball of radius \(\sqrt{2k/r}\), so \(N^{(d)}_k = \Theta((k/r)^{d/2})\) and \(\log_p |A^{(d),\mathrm{sym}}_{b, p^k}| = \Theta(k^{d/2 + 1}/r^{d/2})\). The framed \(d\)-cube generates a \(d\)-dimensional \([b, \dots, b]\)-automatic sequence with exact rational bubble share \(\mu_d(b, p^k)\).
   - When \(p \mid (b - 1)\) (\(r' = v_p(b - 1) \ge 1\)), \(w'_j(\mathbf{a}) = \max\bigl(0,\, k - r' \sum_{\ell=1}^d a_\ell\bigr)\) defines a finite quotient \(A'^{(d)}_{b, p^k}\) closed under every \(S^{(i)}_{e_i}\), with simplex scaling \(N'^{(d)}_k = \Theta((k/r')^d)\) and \(\log_p |A'^{(d)}_{b, p^k}| = \Theta(k^{d+1}/(r')^d)\).
   - When \(p \nmid b(b - 1)\), neither \(b\) nor \(B\) contracts \(p\)-adically and no finite jet quotient closes.

2. **A universal \(d \ge 3\) parameter-regime anomaly: instantaneous framed collapse and coset locking whenever \(p \mid (d - 1)\) (proved universally).** On the framed unit \(d\)-cube, \(F_1 = \dots = F_d = 1\) at level \(0\), so every wall sum evaluates to \(C_i = d - 1\). Whenever a prime \(p\) divides \(d - 1\) (with \(\nu := v_p(d - 1) \ge 1\)), we have \(C_i \equiv 0 \pmod{p^\nu}\) at level \(0\), hence \(X_i C_i = 0\) and \(F_i' = F_i + B(X_i C_i) + e_i C_i \equiv 1 \pmod{p^\nu}\) across every shear \(S^{(i)}_{e_i}\)—regardless of \(b \ge 2\). By induction across all levels, two sharp consequences hold unconditionally for every \(b \ge 2\):
   - **Instantaneous level-0 collapse modulo \(p\) (and modulo \(p^\nu\)), overturning the 2D coprime no-bubble theorem:** Every hyperplane added inside the framed \(d\)-cube at every level has colour \(0 \pmod{p^\nu}\), so the entire framed \(d\)-cube is instantaneously a level-0 bubble modulo \(p^\nu\). This occurs even in the coprime non-contracting regime \(p \nmid b(b - 1)\)—for example at \((d, b, m) = (4, 2, 3)\), where \(3 \nmid 2(2 - 1)\) yet \(3 \mid (4 - 1)\)—showing that the 2D coprime no-bubble theorem breaks down for framed \(d\)-cubes whenever \(p \mid (d - 1)\).
   - **Permanent coset lock modulo \(p^k\):** For every \(k \ge 1\) and every \(b \ge 2\), every cell at every level of the framed \(d\)-cube remains permanently locked into the nonzero coset \(F_j \equiv 1 \pmod{p^\nu}\) (in particular \(F_j \equiv 1 \pmod p\)), and can never reach \(0 \in A^{(d),\mathrm{sym}}_{b, p^k}\).
   - Conversely, when \(p \mid (b - 1)\) and \(p \nmid (d - 1)\), \(B \equiv 0 \pmod p\) removes the prefix-sum terms modulo \(p\), reducing each \(S^{(i)}_{e_i}\) to a transvection in \(\mathrm{SL}_d(\mathbb{F}_p)\) and reducing local blankness sequentially to \((J_d - I_d) F \equiv 0 \pmod p\). Because \(\det(J_d - I_d) = (-1)^{d-1}(d - 1) \not\equiv 0 \pmod p\), this forces \(F \equiv 0 \pmod p\), so framed \(d\)-cubes remain strictly bubble-free modulo \(p^k\) for all \(k \ge 1\).

3. **The \(d\)-dimensional parity obstruction tower at \(b \equiv 2 \pmod 4\) (proved universally).** On the top-bit kernel \(K^{(d),\mathrm{sym}}_k = \ker(A^{(d),\mathrm{sym}}_{b, 2^k} \to A^{(d),\mathrm{sym}}_{b, 2^{k-1}})\) for \(b \equiv 2 \pmod 4\), set \(\Psi^{(d)}_{k, j} := \sum_{\mathbf{a} \in \mathbb{Z}_{\ge 2}^d,\, d(\mathbf{a}) < k} e^*_{F_j(\mathbf{a})}\). The exact 1D tightness calculation of Theorem 3 gives \(S^{(i)*}_{e_i}(\Psi^{(d)}_{k, i}) = \sum_{j \neq i} \Psi^{(d)}_{k, j}\) and \(S^{(i)*}_{e_i}(\Psi^{(d)}_{k, j}) = 0\) for \(j \neq i\), independently of \(e_i\). Composing \(S^{(1)*}_{e_1} \circ \dots \circ S^{(d)*}_{e_d}\) maps \(\Psi^{(d)}_{k, d} \mapsto \sum_{j=2}^d \Psi^{(d)}_{k, j}\) and annihilates \(\Psi^{(d)}_{k, 1}, \dots, \Psi^{(d)}_{k, d-1}\). Therefore, for every \(d \ge 2\), every \(b \equiv 2 \pmod 4\), and every \(k \ge d + 1\) (since \(\min_{\mathbf{a} \in \mathbb{Z}_{\ge 2}^d} d(\mathbf{a}) = d(2, \dots, 2) = d\)),
   \[
   \Phi^{(d)}_k \;:=\; \sum_{j=2}^{d} \Psi^{(d)}_{k, j} \;\in\; \bigl(K^{(d),\mathrm{sym}}_k\bigr)^*
   \]
   is a **common left \(1\)-eigenvector of all \(b^d\) child maps \(M_{e_1, \dots, e_d}|_{K^{(d),\mathrm{sym}}_k}\)**, switching on at the dimension-dependent threshold modulus \(m = 2^{d+1}\). Conversely, whenever \((p, v_p(b)) \neq (2, 1)\), the same 1D shift argument proves that the high-order block \(\mathbf{a} \in \mathbb{Z}_{\ge 2}^d\) is jointly nilpotent on every \(K^{(d),\mathrm{sym}}_k\).

---

### Non-Diagonal Observability Minimization and Verified Finite-Level Benchmarks

Returning to the 2D baseline, the quotient \(A_{b, p^k}\) is minimal only among *coordinate-aligned* quotients. Unlike linear realization theory over arbitrary commutative rings—where observability–controllability duality can fail because injective module maps need not remain injective modulo maximal ideals (Rouchaleau, Wyman, and Kalman 1972; Brewer, Bunce, and Van Vleck 1986; established prior art) [cite: 210, 529]—exact observability minimization on the finite abelian \(p\)-group \(A_{b, p^k}\) is unconditionally solved by **Pontryagin duality**.

For the drawn-line / bubble output \(\Omega(x) = (P(0, 0),\, R(0, 0) + B P(1, 0)) \in (\mathbb{Z}/p^k\mathbb{Z})^2\), two states produce identical drawn lines at all descendants iff their difference lies in \(\mathcal{B}_{b, p^k}\), so the minimal linear observable quotient is canonically \(A_{b, p^k}^{\mathrm{obs}} = A_{b, p^k} / \mathcal{B}_{b, p^k}\). By Pontryagin duality, \(\mathcal{B}_{b, p^k}\) is the annihilator [cite: 698, 699] of the minimal \(M_{e, f}^*\)-invariant submodule \(C \le \mathrm{Hom}(A_{b, p^k}, \mathbb{Z}/p^k\mathbb{Z})\) generated by \(\Omega_1, \Omega_2\), computed in 2–4 iterations via integer row Hermite Normal Form (HNF) [cite: 700, 701] pullback closure modulo \(p^k\). (For the full edge-sum output \((P(0, 0), R(0, 0)) \pmod p\) at odd primes \(b = p, k = 1\), \(\binom{p}{2} \equiv 0 \pmod p\) leaves a 1D unobservable kernel \(\mathrm{span}\{e_{YR} + e_{XYP}\}\) and a 5D quotient of \(A_{p, p} \cong \mathbb{F}_p^6\).)

Executing this algorithm and enumerating reachable orbits from the framed root \(s_0\) yields the following verified 2D invariants (with the \((2, 16)\) numerical share cited from `co-scientist-brief.md` and all other quantities directly computed):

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

1. **Complete resolution of \((2, 8)\) — framed and arbitrary starting pictures.** For the framed root, all \(3{,}503\) reachable states of \(A_{2, 4}\) reach \(0 \in A_{2, 4}\) (bubble share \(1\)), exhaustive backward BFS over all \(32{,}768\) states of \(K_3\) confirms \(\mathrm{basin}(B_3) = \ker \Phi_3\) (\(|B_3| = 8\)), and Theorem 5 reduces the \(7{,}006\)-state system on \(Q_3(2) = A_{2, 4} \times \mathbb{F}_2\) to the \(3{,}502\) nonzero reachable states of \(A_{2, 4}\), yielding \(\Delta_3(s_0) = -3/20\) and \(\mu(2, 8) = \frac{1}{2}(1 - \frac{3}{20}) = 17/40\). Moreover, exhaustive backward BFS confirms that all \(64/64\) states of \(A_{2, 2}\) and all \(8{,}192/8{,}192\) states of \(K_2\) reach \(0 \in A_{2, 4}\), while \(M_{e, f}(\mathcal{B}_{2, 4}) = 0\) identically. Thus every one of the \(524{,}288\) states of \(A_{2, 4}\) reaches \(0\), so *every* arbitrary starting picture in \((2, 8)\) has exact bubble share \(\frac{1}{2}(1 + \Delta_3(x))\) for its base state \(x \in A_{2, 4}\).
2. **Proof of positive-measure trapping in framed \((6, 8)\).** Exhaustive BFS on \(A_{6, 4}\) shows all \(54{,}016\) reachable states reach \(0\) (bubble share \(1\) for \((6, 4)\)), backward BFS on \(K_3(6)\) confirms \(\mathrm{basin}(B_3(6)) = \ker \Phi_3\) (\(|B_3(6)| = 8\)), and BFS on \(Q_3(6) = A_{6, 4} \times \mathbb{F}_2\) enumerates all \(108{,}032\) reachable states (max depth \(7\)), hitting **both \((0, 0)\) and \((0, 1)\) at depth \(3\)**. Thus at least \(1/36^3 = 1/46{,}656\) of the unit square enters \(\{\Phi_3 = 1\}\) by level \(3\), proving \(\mu(6, 8) \in (0, 1)\). By Theorem 5, computing the exact rational value of \(\mu(6, 8)\) reduces to solving \((I - T^H_\psi T^V_\psi)\Delta_3 = b\) on the \(54{,}015\) nonzero states of \(A_{6, 4}\) with factored out-degree \(2 \times 6 = 12\) rather than \(36\).
3. **Completed non-trapping benchmark at \((3, 9)\).** On \(K_2(3)\), the common \(1\)-eigenspace has dimension \(0\), and exhaustive BFS on \(A_{3, 9}/\mathcal{B}_{3, 9}\) (\(25{,}909\) reachable states) proves \(0\) trapping states and exact bubble share \(1\).
4. **Unconditional reduction of \((2, 16)\) and exact state accounting.** Because on \(K_k\) every restricted matrix \(M_{e_0, f_0}|_{K_k}\) depends on \((b, e_0, f_0)\) only through \((e_0 \bmod 2, f_0 \bmod 2)\) when \(b \equiv 2 \pmod 4\) (the only \(f_0\)-dependent tight entry being \(c_0(b, 1, 0, f_0) = f_0\)), verifying \(M_{0, 0}^2(B_3) = 0\) at \(b = 2\) proves it universally for all \(b \equiv 2 \pmod 4\). Combined with \(M_{e, f}(\mathcal{B}_{2, 4}) = 0\), this gives \(M_{0, 0}^3(\mathcal{B}_{2, 8}) = 0\), so every state of \(\mathcal{B}_{2, 8}\) reaches \(0 \in A_{2, 8}\) almost surely. Together with direct verification of \(\mathrm{basin}(B_4) = \ker \Phi_4\) on \(K_4\), Theorem 5(4) applies unconditionally to \((2, 16)\), giving \(\mu(2, 16) - \frac{1}{2}\mu(2, 8) = \frac{1}{2}\Delta_4(s_0)\) (\(\Delta_4(s_0) \approx +0.0027574\)) on the non-trapped nonzero subset \(V \subset A_{2, 8}\). Via fiber-collision bounds between \(A_{2, 8}\) (\(743{,}748\) reachable states) and \(A_{2, 8}/\mathcal{B}_{2, 8}\) (\(739{,}032\) reachable states, \(33{,}071\) trapping), the system size satisfies \(705{,}960 = 739{,}032 - 33{,}071 - 1 \le |V| \le 743{,}748 - 33{,}071 - 1 = 710{,}676\) (acting on \(A_{2, 8}\) rather than \(A_{2, 8}/\mathcal{B}_{2, 8}\) because shifting by \(\mathcal{B}_{2, 8}\) can alter the mod-\(16\) carry bit). While observability minimization compresses odd-prime bases strongly (\(-42.5\%\) at \((3, 3)\), \(-44.8\%\) at \((3, 9)\)), it compresses \(b = 2\) by under \(2\%\) (\(-0.63\%\) at \((2, 8)\)), so exact rational solution of \((I - (T_\psi)_V)\Delta_4 = b\) requires a multi-modular sparse solver.

---

### Open Conjectures, Tractable Benchmarks, and Falsification Conditions

The proven results leave five sharp, falsifiable open questions and concrete computational targets:

1. **Universal reachability of trapping in framed 2D \((b, 8)\) for all \(b \equiv 2 \pmod 4\) (Conjecture).** We conjecture that for every \(b \equiv 2 \pmod 4\), framed \(A_{b, 4}\) has bubble share \(1\) and the framed root in \(Q_3(b) = A_{b, 4} \times \mathbb{F}_2\) reaches \((0, 1)\), yielding \(\mu(b, 8) \in (0, 1)\).
   - *Falsification:* Finding any \(b \equiv 2 \pmod 4\) where every framed trajectory entering \(K_3(b)\) lands exclusively in \(\ker \Phi_3\).
   - *Tractable benchmark:* Solve the \(54{,}015\)-unknown factored system \((I - T^H_\psi T^V_\psi)\Delta_3 = b\) on \(A_{6, 4}\) to extract the exact rational value of \(\mu(6, 8)\), and check whether framed \((6, 3)\) has bubble share \(1\) (which by CRT Case 2 would imply \(\mu(6, 24) = \mu(6, 8)\)).

2. **Exact kernel separation and uniqueness of \(\Phi_k\) for \(k \ge 5\) (Conjecture).** For every \(b \equiv 2 \pmod 4\) and \(k \ge 3\), we conjecture that: (i) \(\Phi_k\) is the unique common \(1\)-eigenvector on \(K_k\) (verified through \(k = 13\) at \(b = 2\)); (ii) \(\mathrm{basin}(B_k) = \ker \Phi_k\) holds for all \(k \ge 5\); and (iii) every reachable state of \(\mathcal{B}_{b, 2^{k-1}}\) reaches \(0\) almost surely (proved for \(k = 3, 4\)), making Theorem 5(4) exact at every level \(k \ge 3\).
   - *Falsification:* Exhibiting a trapping state inside \(\ker \Phi_k \subset K_k\) at any \(k \ge 5\), a second common \(1\)-eigenvector on \(K_k\), or a nonzero reachable cycle inside \(\mathcal{B}_{b, 2^{k-1}}\) disjoint from \(0\).

3. **Cocycle phase cancellation and asymptotic halving \(\mu(2, 2^k) / \mu(2, 2^{k-1}) \to \frac{1}{2}\) (Conjecture).** By Theorem 5, \(\mu(2, 2^k)/\mu(2, 2^{k-1}) = \frac{1}{2}\bigl(1 + \Delta_k(s_0)/\mu(2, 2^{k-1})\bigr)\). We conjecture that the cocycle \(\psi_{e, f}\) on the giant strongly connected component of \(A_{2, 2^{k-1}}\) satisfies Wielandt's strict spectral gap criterion \(\rho((T_\psi)_V) < \rho(P_V)\) with enough quantitative damping to drive \(|\Delta_k(s_0)| / \mu(2, 2^{k-1}) \to 0\) as \(k \to \infty\), giving the ratio limit \(\mu(2, 2^k) / \mu(2, 2^{k-1}) \to \frac{1}{2}\) (i.e., \(\mu(2, 2^k) = 2^{-k + o(k)}\)); moreover, if the relative bias is summable (\(\sum_{k \ge 4} |\Delta_k(s_0)| / \mu(2, 2^{k-1}) < \infty\), e.g., via geometric decay of the relative bias), then \(\mu(2, 2^k) \sim C \cdot 2^{-k}\) for a strictly positive constant \(C > 0\).
   - *Falsification:* Showing \(\Delta_k(s_0)/\mu(2, 2^{k-1})\) fails to vanish (or fails summability for the stronger \(C \cdot 2^{-k}\) scaling), or computing \(\mu(2, 32)\) and finding a large departure from \(\frac{1}{2}\mu(2, 16) \approx 0.10694\).
   - *Computational benchmark:* Compute \(\rho((T_\psi)_V)\) versus \(\rho(P_V)\) via Arnoldi iteration on \(A_{2, 4}\), \(A_{6, 4}\), and \(A_{2, 8}\), and solve \((I - (T_\psi)_V)\Delta_4 = b\) on \(A_{2, 8}\) via a multi-modular sparse solver to obtain the exact rational value of \(\mu(2, 16)\).

4. **Absence of trapping outside \(b \equiv 2 \pmod 4\) (Conjecture).** Supported by Proposition 6 (joint nilpotency of the high-order block \(W_k\) whenever \((p, v_p(b)) \neq (2, 1)\)), zero-dimensional common \(1\)-eigenspaces across all tested full kernels \(K_k\), and bubble share \(1\) at \((3, 3)\) and \((3, 9)\), we conjecture that whenever \(p \mid b\) and \((p, v_p(b)) \neq (2, 1)\), framed 2D pages have no trapping sets and satisfy \(\mu(b, p^k) = 1\) for all \(k \ge 1\).
   - *Failure modes and falsification:* Proposition 6 does not rule out non-unit common eigenvalues or persistent invariant quotients involving low-index jets (\(a \le 1\) or \(c \le 1\)) on \(K_k\), nor nonlinear trapping components outside \(K_k\); the sharpest untested benchmarks are \((4, 16)\) (where \(r = 2\) and \(\log_2 |A/\mathcal{B}| = 29\) matches \((2, 8)\)) and \((3, 27)\).

5. **Dimension-shifted parity phase transition at \(m = 2^{d+1}\) in \(d\)-dimensional cubical gaskets (Conjecture).** We proved above that for all \(d \ge 2\) and \(b \equiv 2 \pmod 4\), the invariant functional \(\Phi^{(d)}_k\) on \(K^{(d),\mathrm{sym}}_k\) first switches on at \(k = d + 1\) (\(m = 2^{d+1}\)). We conjecture that for every \(d \ge 3\) and \(b \equiv 2 \pmod 4\), \(\Phi^{(d)}_k\) annihilates the \(d\)-dimensional kernel bubble subspace \(B^{(d)}_k\) (the \(d\)-dimensional analogue of Theorem 4), creating a forward-invariant trapping hyperplane \(\{\Phi^{(d)}_k = 1\} \subset K^{(d),\mathrm{sym}}_k\) at \(m = 2^{d+1}\). Because \(2 \mid (d - 1)\) locks framed odd-dimensional cubes out of \(0 \pmod 2\), dynamical reachability splits cleanly by the parity of \(d\):
   - **Even dimensions \(d \ge 4\) (\(2 \nmid (d - 1)\)).** The framed \(d\)-cube has non-degenerate mod-\(2\) dynamics and can reach \(0 \in A^{(d),\mathrm{sym}}_{b, 2^k}\). We conjecture that framed trajectories reach \(\{\Phi^{(d)}_{d+1} = 1\}\) at \(m = 2^{d+1}\), shifting the framed onset of partial bubble coverage to \(m = 2^{d+1}\) (e.g., at \(d = 4, b = 2\), predicting \(\mu_4(2, 2^k) = 1\) for \(k \le 4\) and \(\mu_4(2, 32) \in (0, 1)\)).
   - **Odd dimensions \(d \ge 3\) (\(2 \mid (d - 1)\)).** On the framed \(d\)-cube, every cell at every level is permanently locked into the odd coset \(F_1 \equiv \dots \equiv F_d \equiv 1 \pmod 2\), so \(\mu_d(b, 2) = 1\) holds trivially by level-0 collapse and trajectories never reach \(0 \in A^{(d),\mathrm{sym}}_{b, 2^k}\) for \(k \ge 2\). Testing the \(m = 2^{d+1}\) parity transition at \(d = 3, b = 2\) therefore separates into two distinct concrete benchmarks: (i) initialize a non-framed 3D starting picture with \(F_1 + F_2 + F_3 \equiv 0 \pmod 2\) (for example, \((F_1, F_2, F_3) = (1, 1, 0)\), which avoids the odd-coset lock while remaining prolongable), where the conjecture predicts bubble share \(1\) at \(m = 2, 4, 8\) and partial coverage \(\in (0, 1)\) at \(m = 16\); and (ii) on the framed odd coset itself, explicitly compute via BFS on \(A^{(3),\mathrm{sym}}_{2, 2^k}\) (or its dual-HNF observable quotient) whether any bubbles exist at \(m = 4\) and \(m = 8\) at all.
   - *Falsification:* Showing \(\Phi^{(d)}_{d+1}(B^{(d)}_{d+1}) \neq 0\) at \(d = 3\) or \(4\), finding partial coverage already at \(m = 8\) for non-framed \((1, 1, 0)\) at \(d = 3, b = 2\) (or at \(m \le 16\) for framed \(d = 4, b = 2\)), or showing that \(\{\Phi^{(3)}_4 = 1\}\) is unreachable from \((1, 1, 0)\) at \(m = 16\) (resp. \(\{\Phi^{(4)}_5 = 1\}\) unreachable from the framed \(4\)-cube at \(m = 32\)).

## Evidence and Assessment

### Key Strengths

1. **Exact 1D Shear Factorization and the $p$-Adic Jet Trichotomy (Theorems 1–2):**
   - Factoring the 2D subdivision map as $M_{e,f} = V_f \circ H_e$ faithfully reflects the vertical-then-horizontal ray-addition order of `co-scientist-brief.md` and collapses 2D prefix-sum recurrences into single-axis expansions governed by closed-form 1D subdivision coefficients $c_i(b, j, s, f_0)$. Both the closed-form coefficients and the single-axis jet formulas were independently verified analytically and computationally across $b \in \{2, 3, 4, 5, 6\}$, $s \in \{0, 1\}$, and $0 \le j \le 5$.
   - This factorization yields a unified algebraic partition of prime-power regimes: non-closing jets when $p \nmid b(b-1)$ (recovering arbitrary-boundary persistence), linear-valuation finite quotients $A'_{b, p^k}$ with $\log_p |A'_{b, p^k}| \sim k^3/(3(r')^2)$ when $p \mid (b-1)$, and quadratic-valuation finite quotients $A_{b, p^k}$ with $\log_p |A_{b, p^k}| \sim \frac{\pi}{2}k^2/r$ when $p \mid b$. It also explains the deficit asymmetry $d_R(a, c) = d_P(a+1, c)$ as a phase offset of the symmetric midpoint quotient $A^{\mathrm{mid}}_{b, p^k}$. Closure, scaling laws, prolongability $M_{0,0}(s_0) = s_0$, 2D $[b, b]$-automaticity, and exact rationality of $\mu(b, p^k)$ are all rigorously established and independently verified across multiple $(b, p, k)$ tuples.

2. **Genuine Structural Novelty in the $b \equiv 2 \pmod 4$ Obstruction Tower and Outside-Regime Nilpotency (Theorems 3–4, Corollary, Proposition 6):**
   - Identifying $\binom{b}{2} \bmod p$ as the arithmetic mechanism separating $(p, v_p(b)) = (2, 1)$ from all other prime-power divisors of $b$ is a sharp, non-obvious structural contribution.
   - The proof that no continuous $\mathbb{Z}_2$-valued conserved lift of $\Phi_3$ exists (via exact diagonal oscillation $P'(2,2)[P(2,2)] \equiv 1 + 2(e_0 + f_0) \pmod 4$, independently confirmed alongside 2-adic Smith Normal Form coinvariants $\cong \mathbb{Z}/2\mathbb{Z}$ for $b = 2, k \in \{3, 4, 5, 6\}$) rules out naive $p$-adic lifting.
   - Theorems 3 and 4 analytically establish the universal single-step $\mathbb{F}_2$-invariant functional $\Phi_k \in K_k^*$ (with its exact deformation schedule across $k$), universal bubble annihilation $\Phi_k(B_k) = 0$, and the forward-invariant trapping hyperplane $\{\Phi_k = 1\}$ of size $2^{N_k - 1}$ for all $b \equiv 2 \pmod 4$ and $k \ge 3$. Independent matrix checks confirmed $\Phi_k$ invariance and $\dim = 1$ uniqueness for $b = 2$ ($k = 3, \dots, 13$) and $b \in \{6, 10\}$ ($k = 3, 4, 5$), and confirmed Theorem 4's explicit dual identities for $b = 2$ ($k = 3, \dots, 15$) and $b \in \{6, 10\}$ ($k = 3, \dots, 9$; computational checks for $b \in \{6, 10\}$ at $k = 10, \dots, 15$ were not independently re-run, though the analytical proof covers all $b \equiv 2 \pmod 4, k \ge 3$).
   - The Corollary establishes the central $\mathbb{F}_2$-extension $0 \to \mathbb{F}_2 \to Q_k \to A_{b, 2^{k-1}} \to 0$ and its splitting dichotomy between $k = 3$ (split) and $k \ge 4$ (non-split), independently verified via 2-adic SNF for $k = 3, \dots, 6$.
   - Proposition 6 proves joint nilpotency of the high-order jet block $W_k$ whenever $(p, v_p(b)) \neq (2, 1)$, and all 12 reported full-$K_k$ common left $1$-eigenspace dimensions were independently confirmed.

3. **Walsh–Fourier Fiber-Bias Reduction and Exact Resolution of Framed $(2, 8)$ and $(6, 8)$ Benchmarks (Theorem 5):**
   - Theorem 5(1)–(4) rigorously decouples fiber sums and fiber biases on $Q_k$, halves the exact rational linear system for $\mu(b, 2^k)$, factors the twisted transfer operator as $T_\psi = T^H_\psi \circ T^V_\psi$, and expresses $\Delta_k(x)$ as a cocycle path-sum with an SCC-level Wielandt spectral bound.
   - Independent first-principles computation confirmed the Pontryagin-duality HNF observability sizes ($\log_p |A|, \log_p |\mathcal{B}|, \log_p |A/\mathcal{B}|$) across all 10 rows of the 2D benchmark table, as well as the dynamical results for $(2, 2)$ ($35$ states, share $1$), $(2, 4)$ ($3{,}503$ reachable states, share $1$), $(3, 3)$ ($113$ / $65$ states, share $1$), $(3, 9)$ ($46{,}943$ / $25{,}909$ states, share $1$), $(6, 4)$ ($54{,}016$ states, share $1$), framed $(2, 8)$ ($\mathrm{basin}(B_3) = \ker \Phi_3$, $\Delta_3(s_0) = -3/20$, exact share $17/40$), and framed $(6, 8)$ ($108{,}032$ reachable states in $Q_3(6)$ hitting $(0, 0)$ and $(0, 1)$ at depth $3$, proving $\mu(6, 8) \in (0, 1)$).
   - *Explicitly unverified table/benchmark entries:* The reported $(2, 8)$ reachable and trapping counts ($743{,}748$ in $A$, $739{,}032$ in $A/\mathcal{B}$, $33{,}071$ trapping), the $> 0$ trapping entries for $(2, 16)$ and $(2, 32)$, the verification of $\mathrm{basin}(B_4) = \ker \Phi_4$ on $K_4$, and the numerical share $\mu(2, 16) \approx 0.2138787$ (cited from `co-scientist-brief.md`) were not independently recomputed.

4. **Productive $d$-Dimensional Cubical Extension and Sharp Dimensional Anomalies:**
   - Extending the sequential 1D shears $S^{(i)}_{e_i}$ to $[0, 1]^d$ reproduces the $p$-adic jet trichotomy with verified scaling laws ($\Theta((k/r)^{d/2})$ vs. $\Theta((k/r')^d)$) and reveals two genuinely unexpected higher-dimensional phenomena: (i) instantaneous level-0 collapse modulo $p^\nu$ and permanent coset locking whenever $p \mid (d - 1)$—overturning the 2D coprime no-bubble theorem even when $p \nmid b(b-1)$, as independently simulated at $(d, b, m) = (4, 2, 3)$ and $(5, 2, 4)$—with a verified $\mathrm{SL}_d(\mathbb{F}_p)$ converse when $p \mid (b-1)$ and $p \nmid (d-1)$; and (ii) the universal $d$-dimensional parity obstruction functional $\Phi^{(d)}_k$ switching on at $m = 2^{d+1}$, independently verified across $d \in \{2, 3, 4\}$ (including $\Phi^{(3)}_4(B^{(3)}_4) = 0$ at $d = 3, b = 2, k = 4$).

5. **Literature Grounding and Epistemic Structure:**
   - Connections to multidimensional automatic sequences (Eilenberg 1974; Cobham 1972; Salon 1986, 1987; Allouche & Shallit 2003, Ch. 14), 1D congruence/profinite automata (Denef & Lipshitz 1987; Rowland & Yassawi 2015, 2017), linear realization over commutative rings (Rouchaleau, Wyman, & Kalman 1972; Brewer, Bunce, & Van Vleck 1986), and Wielandt's theorem are accurately positioned without conflating structural analogies with direct theorem imports.

---

### Prioritized Issues

#### [CRITICAL]
No critical flaws found.

---

#### [MAJOR]

1. **Refuted Global Spectral-Gap Claim $\rho((T_\psi)_V) < \rho(P_V)$ in Theorem 5 Commentary and Conjecture 3**
   - *Location:* Post-Theorem 5 dynamical commentary and Conjecture 3 (statement and Arnoldi benchmark).
   - *Substantiation:* While Theorem 5(3) correctly states Wielandt's strict inequality at the level of an individual strongly connected component $C \subseteq V$, both the commentary immediately following Theorem 5 and Conjecture 3 assert a *global* strict spectral gap $\rho((T_\psi)_V) < \rho(P_V)$ on $V$, and Conjecture 3 prescribes computing $\rho((T_\psi)_V)$ versus $\rho(P_V)$ via Arnoldi iteration on $A_{2, 4}$, $A_{6, 4}$, and $A_{2, 8}$ as its computational benchmark. Independent first-principles spectral computation on $A_{2, 4}$ ($|V| = 3{,}502$) directly falsifies this global inequality:
     - $\rho(P_V) = \rho((T_\psi)_V) \approx 0.9623442302$ (zero global gap).
     - Decomposing $V$ into its $110$ SCCs shows that although the giant SCC $C_{\mathrm{giant}}$ ($3{,}288$ states) exhibits a large strict gap ($\rho(P_{C_{\mathrm{giant}}}) \approx 0.9623442302$ vs. $\rho((T_\psi)_{C_{\mathrm{giant}}}) \approx 0.7337196481$), $V$ also contains a $34$-state SCC $C_0 \subset K_2 \setminus \{0\}$ (specifically $2 A_{2, 4} \setminus \{0\} \cong A_{2, 2} \setminus \{0\}$) on which the $k = 3$ group-homomorphic cocycle vanishes identically ($\psi_{e, f}(2x) = 2\psi_{e, f}(x) \equiv 0 \pmod 2$ for every $b \equiv 2 \pmod 4$). Thus $(T_\psi)_{C_0} = P_{C_0}$ and $\rho((T_\psi)_{C_0}) = \rho(P_{C_0}) = \rho(P_V)$.
   - Additionally, Conjecture 3 invokes Wielandt's theorem only qualitatively and provides no analytical mechanism to bound the spectral gap on the giant SCC uniformly in $k$ as needed to drive $|\Delta_k(s_0)|/\mu(2, 2^{k-1}) \to 0$.

2. **Incorrect Arbitrary-Starting-Picture Bubble-Share Formula in Diagnostic Finding 1 for $(2, 8)$**
   - *Location:* Verified Finite-Level Theorems and Diagnostic Findings, Item 1.
   - *Substantiation:* The proposal claims that because all $524{,}288$ states of $A_{2, 4}$ reach $0$, *"every arbitrary starting picture in $(2, 8)$ has exact bubble share $\frac{1}{2}(1 + \Delta_3(x))$ for its base state $x \in A_{2, 4}$."* By Theorem 5(2), a state $y \in A_{2, 8}$ projecting to $(x, z) \in Q_3(2) = A_{2, 4} \times \mathbb{F}_2$ (where $z = \Phi_3(y) = (X^2 Y^2 P + X Y^2 R) \bmod 2$) has exact bubble share $p_0(x, z) = \frac{1}{2}\bigl(1 + (-1)^z \Delta_3(x)\bigr)$. Whenever $z = 1$, the true share is $\frac{1}{2}(1 - \Delta_3(x))$, contradicting the stated formula. For example, $(x, z) = (0, 1)$ has bubble share $0$ rather than $\frac{1}{2}(1 + \Delta_3(0)) = 1$, and $z = 1$ arises explicitly in multi-cell starting pictures (e.g., on a $4 \times 4$ grid with $h(0,0) = 1$ and all other edges $0$, cell $(2, 2)$ has $(X^2 Y^2 P)(2, 2) = 1$ and $(X Y^2 R)(2, 2) = 0$, giving $z = 1$). The stated formula holds only for initial states with $z = 0$.

3. **False $(e_0 \bmod 2, f_0 \bmod 2)$ Universality Premise in Diagnostic Finding 4**
   - *Location:* Verified Finite-Level Theorems and Diagnostic Findings, Item 4.
   - *Substantiation:* To deduce $M_{0,0}^2(B_3) = 0$ universally for all $b \equiv 2 \pmod 4$ from its verification at $b = 2$, the proposal asserts that on $K_k$ every restricted matrix $M_{e_0, f_0}|_{K_k}$ depends on $(b, e_0, f_0)$ only through $(e_0 \bmod 2, f_0 \bmod 2)$ because *"the only $f_0$-dependent tight entry"* is $c_0(b, 1, 0, f_0) = f_0$. Both claims are false:
     - Algebraically, $c_0(b, 0, 1, f_0) = f_0$, $c_0(b, 1, 1, f_0) = \binom{f_0}{2}$, and symmetrically $c_0(b, 1, 1, e_0) = \binom{e_0}{2}$ are also tight on $K_k$ (zero deficit shift on $P'(a, 1) \leftarrow R_1(a, 0)$ and $R_1(1, c) \leftarrow P(0, c)$), introducing genuine dependence on $(e_0 \bmod 4, f_0 \bmod 4)$.
     - Explicitly at $(b, k) = (6, 3)$, $20$ of the $36$ matrices $M_{e_0, f_0}|_{K_3}$ differ from $M_{e_0 \bmod 2, f_0 \bmod 2}|_{K_3}$ at $b = 2$; for instance, at $(e_0, f_0) = (0, 2)$, the entries in row $P(0, 1)$ at columns $R(0, 0)$ and $P(1, 0)$ are $1$ for $b = 6$ versus $0$ for $b = 2$.
     - Although the specific conclusion $M_{0,0}^2(B_3(b)) = 0$ still holds (because $M_{0,0}|_{K_3}$ is $b$-independent and additional child maps can only shrink $B_3(b) \subseteq B_3(2)$), the stated reduction of $K_k$ endomorphisms to mod-$2$ child indices is incorrect.

4. **Severe 2D Computational and Multi-Modular Solver Bottlenecks for Flagship Open Benchmarks (Conjectures 2, 3, and 4)**
   - *Location:* Theorem 5 / Diagnostic Finding 4 and Conjectures 2, 3, and 4.
   - *Substantiation:*
     - *Exact rational $\mu(2, 16)$ (Conjecture 3):* First-principles SCC analysis of $A_{2, 4}$ shows $93.9\%$ of reachable states ($3{,}288/3{,}503$) form a single giant unsymmetric SCC, precluding low-fill-in direct LU on its lift $A_{2, 8}$ ($|V| \in [705{,}960, 710{,}676]$). Block Wiedemann over $\mathbb{F}_p$ requires $O(N)$ sparse matvecs per prime ($\sim 10^{12}$–$10^{13}$ modular operations per prime), and the proposal provides no bound or diagnostic on the rational denominator bit-length of $\mu(2, 16)$ (generically $O(N \log N)$ bits, requiring tens of thousands of primes for CRT reconstruction unless unproven cancellation occurs).
     - *Kernel separation and $\mu(2, 32)$ at $k \ge 5$–$7$ (Conjectures 2 and 3):* Exhaustive backward BFS over $K_k$ faces $|K_5| = |K_6| = 2^{26} \approx 6.71 \times 10^7$ states, then jumps to $|K_7| = 2^{35} \approx 3.44 \times 10^{10}$ and $|K_8| = 2^{39} \approx 5.50 \times 10^{11}$ states, rendering exhaustive kernel separation intractable for $k \ge 7$. Similarly, observed reachable-set growth in $A_{2, 2^k}$ ($35 \to 3{,}503 \to 743{,}748$) projects $\sim 10^8$–$10^9$ reachable states in $A_{2, 16}$ for exact $\mu(2, 32)$, while Monte Carlo cannot certify asymptotic decay or summability of $|\Delta_k(s_0)|/\mu(2, 2^{k-1})$.
     - *Sharpest untested benchmarks for Conjecture 4:* First-principles BFS frontier checks from the framed root show near-maximal tree branching at $(4, 16)$ ($1 \to 15 \to 240 \to 3{,}652/4{,}096 \to >20{,}000$ at depth $4$) and $(3, 27)$ ($1 \to 8 \to 72 \to 648 \to 5{,}616/6{,}561 \to >20{,}000$ at depth $5$), risking tens of millions to billions of states for the exhaustive BFS needed to rule out small-measure trapping.

5. **Severe Dimensional State-Space Explosion Blocking Exhaustive Verification of $d \ge 3$ Benchmarks (Conjecture 5)**
   - *Location:* Conjecture 5 (even $d \ge 4$ framed benchmarks and odd $d \ge 3$ non-framed/coset benchmarks).
   - *Substantiation:* First-principles enumeration of $A^{(d),\mathrm{sym}}_{2, 2^k}$ gives $\log_2 |A^{(3),\mathrm{sym}}| = 84, 162, 279$ at $m = 4, 8, 16$ ($|K^{(3)}_4| = 2^{117}$) and $\log_2 |A^{(4),\mathrm{sym}}| = 64, 256, 544, 992, 1{,}636$ at $m = 2, 4, 8, 16, 32$ ($|K^{(4)}_5| = 2^{644}$). Direct BFS frontier diagnostics show rapid explosion: while $(d = 3, b = 2, m = 2)$ from $(1, 1, 0)$ ($5{,}305$ states, share $1$) and $(d = 3, b = 2, m = 4)$ on the framed odd coset $(1, 1, 1)$ ($18{,}432$ states, $0$ bubbles—already resolving $m = 4, 8$ on that coset) are tractable, $(d = 3, b = 2, m = 4)$ from $(1, 1, 0)$ reaches $3{,}484/4{,}096$ unique states at depth $4$ and $>30{,}000$ at depth $5$, and $(d = 4, b = 2, m = 2)$ on $(1, 1, 1, 1)$ reaches $2{,}928/4{,}096$ states at depth $3$ and $>10{,}000$ at depth $4$. Exhaustive BFS to certify exact bubble share $1$ or unreachability—and exhaustive backward BFS for kernel separation on $K^{(3)}_4$ or $K^{(4)}_5$—are computationally intractable.

---

#### [MINOR]

1. **Overstated Sparse Out-Degree Reduction ("from $b^2$ to $2b$") in Theorem 5 Commentary**
   - Although the exact cost $b(|V| + |V_{\mathrm{mid}}|)$ is written and the $b = 6$ illustration notes *"whenever $|V_{\mathrm{mid}}| \approx |V|$"*, $A^{\mathrm{mid}}_{b, 2^{k-1}}$ is strictly larger than $A_{b, 2^{k-1}}$ ($\log_2 |A^{\mathrm{mid}}_{b, 4}| = 22$ vs. $19$). Independent BFS shows $|V_{\mathrm{mid}}|/|V| = 6{,}872/3{,}502 = 1.962$ at $(2, 3)$—where factoring *increases* matrix-vector operations by $48\%$ ($20{,}748$ vs. $14{,}008$; effective out-degree $5.92$ vs. $4$)—and $|V_{\mathrm{mid}}|/|V| = 130{,}748/54{,}015 = 2.421$ at $(6, 3)$, giving a $1.75\times$ reduction (effective out-degree $20.52$, not $12$).

2. **Omitted Closure Hypothesis in the Minimality Statements of Theorems 1 and 2**
   - Both theorem statements assert minimality among *"coordinate-aligned quotients of $\mathcal{J}$"* without specifying that the competing quotient must be **closed** under $M_{e_0, f_0}$, whereas the minimality proofs explicitly assume closure under $M_{e_0, f_0}$ to propagate single-step valuation bounds.

3. **Implicit Specification of the $d$-Dimensional Local Blankness Map $\Omega^{(d)}$ and $B^{(d)}_k$**
   - Unlike the 2D section (which explicitly defines $\Omega(x) = (P(0,0), R(0,0) + B P(1,0))$), the $d \ge 3$ section never writes out $\Omega^{(d)}$ when $B \not\equiv 0 \pmod p$, leaving the $d$-dimensional kernel bubble subspace $B^{(d)}_k$ referenced in Conjecture 5 formally implicit (though uniquely determined by the stated sequential hyperplane-colour rule $C_i = \sum_{j \neq i} F_j$).

4. **Omitted Even Term in the $P(1, 2)$-Entry Formula of the $\mathbb{Z}_2$-Non-Liftability Proof**
   - The scaled $P(1, 2)$-entry in the $P(2, 2)$-column of $M_{e_0, f_0}$ is stated as $B^2 b(b f_0 + \binom{b}{2})/2$, omitting the $c_2(b, 2, 1, f_0) R_1(1, 2) = b\binom{b}{2} R_1(1, 2)$ contribution. The true scaled entry is $B b\bigl(B(b f_0 + \binom{b}{2}) + b\binom{b}{2}\bigr)/2$ (e.g., at $b = 2, f_0 = 0$: $3$ vs. $1$; at $b = 6, f_0 = 1$: $2{,}925$ vs. $1{,}575$). Because $b\binom{b}{2}$ is even for $b \equiv 2 \pmod 4$, the mod-$2$ residue and the non-liftability conclusion are unaffected.

5. **Incomplete Case Partition for Composite Moduli**
   - The claim *"Exactly three quantitative cases arise"* for composite $m = \prod_{i=1}^s p_i^{k_i}$ omits the fourth logical case in which every $p_i \mid b$, at least one factor has $\mu(b, p_i^{k_i}) = 0$, and at least one other factor has $\mu(b, p_j^{k_j}) < 1$ (since $\mu(b, p^k) > 0$ is not proved for all $p \mid b$ and can fail on non-framed starting pictures).

6. **Incorrect Maximum BFS Depth Reported for $Q_3(6)$ in Diagnostic Finding 2**
   - Diagnostic Finding 2 reports max depth $7$ for the $108{,}032$ reachable states of $Q_3(6)$ (while using 0-indexed depth from $(s_0, 0)$ at depth $0$, matching hitting $(0, 0)$ and $(0, 1)$ at depth $3$). Independent BFS from $(s_0, 0)$ at depth $0$ gives **max depth $6$**.

7. **Localized Notation, Scope, and Basis-Dependence Imprecisions**
   - *Theorem 1 proof:* The $s = 1$ terms in $R_1(a, c)$ and $P'(a, c)$ are loosely written as "$e_0 P(u, c)$" and "$f_0 R_1(a, v)$" instead of $c_u(b, a, 1, e_0) P(u, c)$ and $c_v(b, c, 1, f_0) R_1(a, v)$.
   - *Corollary:* At $k = 3$, the splitting $Q_3 \cong A_{b, 4} \times \mathbb{F}_2$ is canonical only relative to the fixed jet-coordinate direct-sum decomposition, not as an abstract abelian group extension or $M_{e,f}$-module; for $k \ge 4$, the $\mathrm{Ext}^1$ class localizes *"along $P(2, 2)$"* only after the unimodular basis change (in the original jet basis it is nonzero on every active $g \in \mathrm{supp}(\Phi_k)$).
   - *Theorem 5(3)–(4):* Part (3) invokes Wielandt's strict inequality on arbitrary SCCs $C \subseteq V$ without excluding trivial zero-matrix singletons with no self-loop; part (4) writes $h_k(y) = p_0(y + H_k)$ without explicitly restricting $y \in A_{b, 2^k}$ to reachable states (as required by its hypothesis (a) and used in its proof).
   - *Proposition 6 commentary:* Reports the dimension of *"common $1$-eigenvectors"* on $K_k$ without specifying *left* $1$-eigenvectors (in $K_k^*$); the common *right* $1$-eigenspace has dimension $0$ on $K_3$ for $(2, 8)$ and $(6, 8)$.
   - *$d$-dimensional permanent coset lock ($p \mid (d-1)$):* On the mod-$p^k$ state when $k < \nu$ (e.g., $d = 5, p = 2, \nu = 2, k = 1$), the congruence holds modulo $p^{\min(k, \nu)}$ rather than $p^\nu$; and quantifying over *"every $b \ge 2$"* while referencing $A^{(d),\mathrm{sym}}_{b, p^k}$ is imprecise because $A^{(d),\mathrm{sym}}_{b, p^k}$ is only defined when $p \mid b$.

8. **Localized Logical and Epistemic Imprecisions in Conjectures 1, 2, 3, and 5**
   - *Conjecture 1:* Its two hypotheses (framed $A_{b, 4}$ has share $1$, and the framed root in $Q_3(b)$ reaches $(0, 1)$) only imply $\mu(b, 8) < 1$; concluding $\mu(b, 8) > 0$ also requires reaching $(0, 0)$ and landing in $\mathrm{basin}(B_3(b))$.
   - *Conjecture 2(iii) falsification criterion:* Exhibiting a nonzero reachable directed cycle inside $\mathcal{B}_{b, 2^{k-1}}$ disjoint from $0$ does not falsify almost-sure absorption into $0$ unless the cycle lies in a nonempty *forward-invariant* (trapping) subset disjoint from $0$.
   - *Conjecture 3:* Omits noting that the Theorem 5(4) identity for $k \ge 5$ is conditional on Conjecture 2(ii)–(iii); conflates the strictly stronger ratio limit $\mu(2, 2^k)/\mu(2, 2^{k-1}) \to 1/2$ with $\mu(2, 2^k) = 2^{-k + o(k)}$ via *"i.e."*; and omits the unproved positivity condition $\mu(2, 2^k) > 0$ for all $k \ge 4$ needed for summability to imply $\mu(2, 2^k) \sim C \cdot 2^{-k}$ with $C > 0$.
   - *Conjecture 5 (even $d \ge 4$):* Asserts as an unqualified premise prior to the conjecture that the framed $d$-cube *"can reach $0 \in A^{(d),\mathrm{sym}}_{b, 2^k}$"*, which is neither proved nor verified for arbitrary even $d \ge 4$ and $k \ge 1$.

## Individual Reviews

### Reason for Winning

The reference idea was considered stronger than the competing proposals for the following reasons:

* **1D Shear Factorization as the Core Structural Insight:** Factoring the 2D subdivision map into two sequential 1D shears ($M_{e,f} = V_f \circ H_e$) directly mirrors the vertical-then-horizontal ray-addition rule of the baseline construction. This reduces 2D prefix-sum recurrences to single-axis expansions with exact closed-form subdivision coefficients $c_i(b, j, s, f_0)$, explains the asymmetric precision deficit $d_R(a, c) = d_P(a+1, c)$ as a half-step phase offset of a symmetric midpoint quotient $A^{\mathrm{mid}}_{b, p^k}$, and proves both finite-quotient regimes ($A_{b, p^k}$ for $p \mid b$ and $A'_{b, p^k}$ for $p \mid b-1$) universally.

* **Universal Analytical Proofs Instead of Finite-Level Extrapolation:** Rather than relying on finite-state searches or leaving general-$k$ behavior as conjectures, the reference idea leverages its 1D factorization to prove key structural results universally:
  * **The $b \equiv 2 \pmod 4$ Obstruction Tower:** Proves for all $b \equiv 2 \pmod 4$ and all $k \ge 3$ that $\Phi_k$ is a common $1$-eigenvector (Theorem 3), that $\Phi_k$ annihilates the kernel bubble subspace $B_k$ to form a trapping hyperplane $\{\Phi_k = 1\}$ (Theorem 4), and that $Q_k$ splits at $k=3$ while forming a non-split $\mathrm{Ext}^1$ extension for $k \ge 4$ (Corollary).
  * **Rigorous $\mathbb{Z}_2$ Non-Liftability:** Rules out continuous $\mathbb{Z}_2$-valued conserved lifts universally via full $P(2,2)$-column rigidity, avoiding the logical non sequiturs and finite-SNF-only arguments found in competing proposals.
  * **Joint Nilpotency Outside $b \equiv 2 \pmod 4$:** Proves that the entire high-order jet block $W_k$ is jointly nilpotent whenever $(p, v_p(b)) \neq (2, 1)$ (Proposition 6).

* **Walsh–Fourier Fiber-Bias Decomposition:** Theorem 5 decouples the bubble-share problem into $\mu(b, 2^k) - \frac{1}{2}\mu(b, 2^{k-1}) = \frac{1}{2}\Delta_k(s_0)$, halving the exact rational linear system for $b \equiv 2 \pmod 4$ and expressing $\Delta_k$ as a signed cocycle path-sum. This provides a concrete dynamical mechanism (destructive phase interference on the giant strongly connected component) for why $\mu(2, 16) \approx 0.2138787$ hovers near $\frac{1}{2}\mu(2, 8) = 0.2125$, and enables a rigorous proof of positive-measure trapping ($\mu(6, 8) \in (0, 1)$) via exact BFS on $Q_3(6)$.

* **$d$-Dimensional Cubical Extension and Parameter-Regime Anomalies:** The 1D shear factorization lifts cleanly to $d \ge 2$ dimensions as $S^{(d)}_{e_d} \circ \dots \circ S^{(1)}_{e_1}$, uncovering and proving two striking phenomena:
  * **Instantaneous Collapse for $p \mid (d - 1)$:** Whenever a prime $p$ divides $d - 1$, framed $d$-cubes suffer instantaneous level-0 collapse modulo $p^\nu$ and permanent coset locking, overturning the 2D coprime no-bubble theorem even when $p \nmid b(b-1)$ (e.g., at $(d, b, m) = (4, 2, 3)$).
  * **Dimension-Shifted Parity Threshold:** Proves that the $b \equiv 2 \pmod 4$ parity obstruction tower $\Phi^{(d)}_k$ shifts cleanly to $m = 2^{d+1}$ in $d$ dimensions, backed by sharply formulated, falsifiable conjectures.

* **Core Mathematical Soundness:** Although reviewers identified real errors in the reference idea—most notably a refuted global spectral-gap claim in the commentary and Conjecture 3, an omitted $(-1)^z$ sign in Diagnostic Finding 1, and a false mod-2 reduction premise in Diagnostic Finding 4—these flaws were localized to secondary remarks and commentary. Its core theorems (Theorems 1–5, Proposition 6, and the $d$-dimensional results) remained intact, whereas competing proposals suffered from load-bearing structural or algorithmic contradictions in their flagship mechanisms.

## How this idea was made

**Derived from:**

- p-Adic Jet Trichotomy and Composite Coupling Govern Conant Gasket Bubbles (`harmonious-lime-abalone`): `cosci/run-1/high-potential/p-adic-jet-trichotomy-and-composite-coupling-govern-conant-g-ec57ab60.md`

## References
<!-- citation_style: ieee -->

[166] M. Rigo, [**Numeration Systems: a Link between Number Theory and Formal Language   Theory**](https://arxiv.org/abs/1204.5887), *arxiv.org*, 2012.

[210] D. Alpay, D. Levanony, and A. Pinhas, [**Linear State space theory in the white noise space setting**](https://arxiv.org/abs/0911.2574), *arxiv.org*, 2009.

[519] [**Fréchet inequalities - Wikipedia**](https://en.wikipedia.org/wiki/Fr%C3%A9chet_inequalities), *wikipedia.org*.

[529] D. Alpay and G. Salomon, [**Non-commutative stochastic distributions and applications to linear   systems theory**](https://arxiv.org/abs/1209.4580), *arxiv.org*, 2012.

[689] A. Gale, A. Marian, and D. M. Pennock, [**Post-Match Error Mitigation for Deferred Acceptance**](https://arxiv.org/abs/2409.13604), *arxiv.org*, 2024.

[690] N. Beluhov, [**One Curious Identity Counting Graceful Labelings**](https://arxiv.org/abs/2102.00412), *arxiv.org*, 2021. 10.54550/ECA2022V2S1R6

[691] F. Durand and M. Rigo, [**Syndeticity and independent substitutions**](https://arxiv.org/abs/0907.4583), *arxiv.org*, 2009.

[692] H. Chen and B. Mohar, [**The sandpile group of polygon rings and twisted polygon rings**](https://arxiv.org/abs/2011.08702), *arxiv.org*, 2020.

[693] J. E. Ducey, I. Hill, and P. Sin, [**The critical group of the Kneser graph on $2$-subsets of an $n$-element set**](https://arxiv.org/abs/1707.09115), *arxiv.org*, 2017.

[694] L. Altenberg, [**A Sharpened Condition for Strict Log-Convexity of the Spectral Radius   via the Bipartite Graph**](https://arxiv.org/abs/1208.1036), *arxiv.org*, 2012. 10.1016/j.laa.2013.01.008

[695] [**Perron–Frobenius theorem - Wikipedia**](https://en.wikipedia.org/wiki/Perron%E2%80%93Frobenius_theorem), *wikipedia.org*.

[696] D. Gromov and E. O. Romero-Severson, [**Within-Host Phenotypic Evolution and the Population-Level Control of Chronic Viral Infections by Treatment and Prophylaxis**](https://www.ncbi.nlm.nih.gov/pmc/articles/PMC8274820/), *Mathematics (Basel, Switzerland)*, 2020. 10.3390/math8091500

[697] S. Rawat, D. J. Heeger, and S. Martiniani, [**Unconditional stability of a recurrent neural circuit implementing divisive normalization**](https://www.ncbi.nlm.nih.gov/pmc/articles/PMC11469413/), *ArXiv*, 2025.

[698] A. Vourdas, [**Partial order and a $T_0$-topology in a set of finite quantum systems**](https://arxiv.org/abs/1204.5107), *arxiv.org*, 2012. 10.1063/1.4764858

[699] D. Dikranjan, A. G. Bruno, and L. Salce, [**Adjoint algebraic entropy**](https://arxiv.org/abs/1006.5204), *arxiv.org*, 2010. 10.1016/j.jalgebra.2010.03.025

[700] M. Kauers and C. Koutschan, [**Guessing with Little Data**](https://arxiv.org/abs/2202.07966), *arxiv.org*, 2022. 10.1145/3476446.3535486

[701] Y. Cheng, Y. Feng, and Y. Pan, [**Embedding Integer Lattices as Ideals into Polynomial Rings**](https://arxiv.org/abs/2307.12497), *arxiv.org*, 2023.

