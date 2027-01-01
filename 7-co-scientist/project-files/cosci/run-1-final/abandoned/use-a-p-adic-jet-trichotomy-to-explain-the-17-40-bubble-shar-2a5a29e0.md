# Use a p-adic jet trichotomy to explain the 17/40 bubble share

**Goal:** Abstract & Intersectional Structure of the Conant Gasket
**Status:** HIGH POTENTIAL
**Review score:** 4.0 / 5
**Tournament record:** 13 won, 10 lost, 3 drawn of 26
**Generated on:** December 31, 2026

---

> ### Agent Insights
>
> The foundational algebraic architecture and finite-state invariant derivations demonstrate robust mathematical validity and receive thorough independent verification. The analysis successfully illuminates the prime-power parameter regimes and provides a rigorous mechanism for specific phase transitions. However, several extended conjectures regarding multi-step profinite limits and asymptotic decay rates face substantial obstacles, as certain proposed conserved functionals fail at higher precisions. Additionally, severe computational bottlenecks limit the exhaustive verification of broader parameter families and higher-order limits. Future work must address these scaling hurdles and refine the asymptotic claims to ensure rigorous generalizability.

## Abstract

The proposed framework analyzes the $(b, m)$ Conant gasket operator by splitting modulo prime powers $m = p^k$ and lifting cell states to the jet space of iterated strict prefix sums, revealing a trichotomy based on whether $p$ divides $b-1$, neither $b$ nor $b-1$, or $b$. When $p \mid b$ (with $r = v_p(b) \ge 1$), $p$-adic contractivity truncates the nonlocal recurrence into a finite, coordinate-aligned abelian $p$-group quotient $A_{b, p^k}$ with a triangular precision profile, turning the subdivision into a 2D $b$-automatic tree automaton with rational bubble shares and an inverse limit yielding a profinite $\mathbb{Z}_p$-module automaton. Applying this structure to $(2, 8)$, the authors show that the kernel $K_3 = \ker(A_{2, 8} \to A_{2, 4})$ admits a unique common conserved parity functional $\Phi = X^2 Y^2 P + X Y^2 R \pmod 2$ that exactly separates bubbles from trapped cells, reducing the framed gasket to an exact homomorphic quotient $A_{2, 4} \times \mathbb{F}_2$ whose Markov absorption probability yields the exact $17/40$ bubble share. Finally, they prove this conserved functional is a $b \equiv 2 \pmod 4$ arithmetic anomaly that lifts uniquely to $K_4$ for $(2, 16)$, motivating falsifiable conjectures of positive-measure trapping for all $b \equiv 2 \pmod 4$ at $m = 8$ and $O(2^{-k})$ bubble-share decay for $(2, 2^k)$.

## Attributes

| Attribute | Value |
|---|---|
| Mathematical Framework | p-adic Dynamics |
| Evidence Strength | 5 |
| Correctness | 4 |
| Novelty | 4 |
| Feasibility | 3 |

## Core Hypothesis and Innovations

### Structural Architecture: The \(p\)-Adic Jet Trichotomy

In the baseline construction (`co-scientist-brief.md`), a cell \((p, q)\) at level \(n\) carries cumulative top-edge and left-edge sums \((P, R)\) in \(\mathbb{Z}/m\mathbb{Z}\), updated across one subdivision via two nonlocal strict prefix-sum operators \(X\) (horizontal) and \(Y\) (vertical). By the Chinese Remainder Theorem, because the update equations are \(\mathbb{Z}\)-linear, the \((b, m)\) dynamics splits into an independent direct product over the prime-power factors \(p^k \parallel m\), and a cell is a bubble modulo \(m\) if and only if it is simultaneously a bubble modulo every \(p^k\). It therefore suffices to analyze prime-power moduli \(m = p^k\).

Rather than tracking the nonlocal spatial grid as a whole, lift each cell's state to the infinite jet vector of all iterated strict prefix sums of \(P\) and \(R\). By the binomial subdivision lemma in `co-scientist-brief.md`, applying iterated prefix sums along a subdivided axis expands any child jet as a finite integer linear combination of parent jets, with leading coefficient \(b^j\) (for constant-in-child \(s = 0\) terms) or \(\binom{b}{2} b^{j-1}\) (for linear-in-child \(s = 1\) terms) at order \(j\), weighted by prefactors \(1\), \(B = b - 1\), or \(B^2\). The entire parameter landscape splits according to the divisibility of \(b\) and \(b - 1\) by \(p\):

```mermaid
flowchart TD
    A["Lift cell state to infinite jet space of iterated prefix sums"] --> B{"Divisibility of b and b-1 by prime p"}
    B -->|"p divides b-1"| C["Nonlocal terms drop out mod p"]
    C --> D["Purely local invertible 2x2 map on F_p^2; framed page has no bubbles"]
    B -->|"p divides neither b nor b-1"| E["b and b-1 are units mod p; upward coupling is expansive"]
    E --> F["No finite jet quotient closes; any bubble forces top edge to vanish"]
    B -->|"p divides b (r = v_p(b) >= 1)"| G["Powers of b contract p-adically to 0 mod p^k"]
    G --> H["Finite abelian p-group quotient A(b, p^k) with b^2 endomorphisms"]
    H --> I["2D b-automatic tree automaton with exact rational bubble share"]
    H --> J["Inverse limit over k yields profinite Z_p-module automaton"]
```

In the coprime regime \(p \nmid b\), this recovers the two distinct mechanisms of the no-bubble theorem in `co-scientist-brief.md`: when \(p \mid (b - 1)\), \(B \equiv 0 \pmod p\) kills the nonlocal prefix sums and closes the dynamics on the finite 2-dimensional quotient \(\mathbb{F}_p^2\) (so framed pages have no bubbles, though arbitrary starting pictures with a nonzero top edge can still have interior bubbles); when \(p \nmid b(b - 1)\), upward jet coupling is expansive, so assuming a bubble forces an infinite tower of vanishing vertical prefix sums and contradicts any nonzero top edge. In the non-coprime regime \(r = v_p(b) \ge 1\), \(p\)-adic contractivity truncates the jet space at finite order, converting the nonlocal spatial subdivision into a finite-state local tree recurrence. When \(m\) has multiple distinct prime factors dividing \(b\), the resulting finite quotient is the direct product \(\prod_{p^k \parallel m} A_{b, p^k}\).

---

### Exact Algebraic Correspondence: The Coordinate-Aligned Jet Quotient \(A_{b, p^k}\)

Let \(\mathcal{J}\) denote the free abelian group on formal jet symbols \(\{X^a Y^c P,\; X^a Y^c R\}_{a, c \ge 0}\). From the baseline recurrences
\[
R' = R + B(XP) + eP, \qquad
P' = P + B(YR) + B^2(XYP) + eB(YP) + fR + fB(XP) + efP
\]
(with \(B = b - 1\) and child indices \(0 \le e, f < b\)), every term has the factorized form \(\binom{e}{s_x}\binom{f}{s_y} F(p, q)\) with \(s_x, s_y \in \{0, 1\}\). Because \(X\) and \(Y\) act on independent coordinates and commute, applying the binomial subdivision lemma along each axis (with the \(j = 0\) convention \(c_0(b, 0, s, f_0) = \binom{f_0}{s}\)) gives an exact linear expansion of \((X^a Y^c P')(bp+e_0, bq+f_0)\) and \((X^a Y^c R')(bp+e_0, bq+f_0)\) in terms of parent jets \((X^u Y^v P)(p, q)\) and \((X^u Y^v R)(p, q)\) with integer coefficients \(c_u(b, a, s_x, e_0)\, c_v(b, c, s_y, f_0)\).

**Proposition (Finite Coordinate-Aligned Jet Quotient — deduced and directly verified).** *Fix any integer \(b \ge 2\), any prime \(p \mid b\) with \(r = v_p(b) \ge 1\), and any exponent \(k \ge 1\). Define the triangular-valuation precision profile*
\[
w_P(a, c) = \max\!\left(0,\; k - r\left(\binom{a}{2} + \binom{c}{2}\right)\right), \qquad
w_R(a, c) = \max\!\left(0,\; k - r\left(\binom{a+1}{2} + \binom{c}{2}\right)\right).
\]
*Then the finite abelian \(p\)-group*
\[
A_{b, p^k} \;=\; \bigoplus_{a, c \ge 0} \left( \mathbb{Z}/p^{w_P(a, c)}\mathbb{Z} \;\oplus\; \mathbb{Z}/p^{w_R(a, c)}\mathbb{Z} \right)
\]
*is closed under all \(b^2\) child maps, which descend to well-defined group endomorphisms \(M_{e, f}: A_{b, p^k} \to A_{b, p^k}\) determining \((P, R) \pmod{p^k}\) at all descendants. Moreover, \(A_{b, p^k}\) is the minimal coordinate-aligned (diagonal) quotient of \(\mathcal{J}\) with this property.*

**Structure of the precision constraints.** Applying \(X^a Y^c\) to the \(s = 0\) upward-coupling terms \(B(XP)\) in \(R'\), \(B(YR)\) in \(P'\), and \(B^2(XYP)\) in \(P'\) multiplies the leading coefficients from both axes, yielding factors \(B b^{a+c}\) and \(B^2 b^{a+c}\) of \(p\)-adic valuation \(r(a + c)\). The tight constraints that actually determine the triangular exponents \(w_P\) and \(w_R\) come from combining these interior \(s = 0\) couplings with the boundary \(s = 1\) terms in \(P'\):
- At \(c = 0, f_0 = 1\), the \(s_y = 1\) term \(f B(XP)\) couples \(P(a, 0)\) to \(P(a+1, 0)\) with coefficient \(B b^a\) (valuation \(ra\)), forcing \(w_P(a+1, 0) = w_P(a, 0) - ra = k - r\binom{a+1}{2}\).
- At \(a = 0, e_0 = 1\), the \(s_x = 1\) term \(e B(YP)\) couples \(P(0, c)\) to \(P(0, c+1)\) with coefficient \(B b^c\) (valuation \(rc\)), forcing \(w_P(0, c+1) = k - r\binom{c+1}{2}\).
- At \(c = 0, f_0 = 1\), the \(s_y = 1\) term \(f R\) couples \(P(a, 0)\) to \(R(a, 0)\) with coefficient \(b^a\) (valuation \(ra\)), forcing \(w_R(a, 0) = k - r\binom{a+1}{2}\).
- In the interior (\(a, c \ge 1\)), \(B(YR)\) and \(B^2(XYP)\) couple \(P(a, c)\) to \(R(a, c+1)\) and \(P(a+1, c+1)\) with valuation \(r(a + c)\), matching the deficit increments \(\binom{c+1}{2} - \binom{c}{2} + a\) and \(a + c\).

Direct breadth-first closure of the exact integer subdivision coefficients (checking all leading and non-leading terms \(0 \le u \le a\), \(0 \le v \le c\)) confirms both closure and coordinate-aligned minimality of \((w_P, w_R)\) with zero discrepancies across prime-power bases \((b, p, r, k) = (2,2,1,6)\), \((3,3,1,6)\), \((4,2,2,6)\), \((5,5,1,6)\), \((8,2,3,7)\) and composite bases \((6,2,1,5)\), \((6,3,1,5)\), \((12,2,2,5)\), \((12,3,1,5)\), \((10,2,1,5)\), \((10,5,1,5)\).

Note that \(A_{b, p^k}\) is minimal only among *coordinate-aligned* quotients: quotienting further by unobservable linear combinations can strictly reduce dimension. For example, at \((b, p, k) = (3, 3, 1)\) (and every odd prime \(b = p\)), \(A_{p, p} \cong \mathbb{F}_p^6\), yet \(\binom{p}{2} \equiv 0 \pmod p\) keeps \(YR\) and \(XYP\) coupled solely through \(YR + (p - 1)XYP = Y(T_0) \pmod p\), leaving a 1-dimensional unobservable kernel \(\mathrm{span}\{e_{YR} + e_{XYP}\}\) and a 5-dimensional minimal observable quotient.

**Consequences for automaticity, scaling, and bubble coverage:**
1. **2D \(b\)-automaticity and rational bubble shares.** The finite-state closure of \(A_{b, p^k}\) directly defines a deterministic top-down linear tree automaton generating the level-\(n\) edge-sum arrays \((P, R) \pmod{p^k}\) from the framed root \(s_0 = (P=1, R=1, \text{all higher jets } 0)\), placing these arrays in the class of 2D \([b, b]\)-automatic sequences characterized by finite \([b, b]\)-kernels (Eilenberg 1974; Allouche and Shallit 2003, established prior art). A cell is locally blank when \(P = 0\) and \(R + (b-1)XP = 0 \pmod{p^k}\); the **bubble subgroup** \(\mathcal{B}_{b, p^k} \subseteq A_{b, p^k}\) is the maximal subgroup of locally blank states invariant under all \(b^2\) endomorphisms \(M_{e, f}\). Because the uniform average \(T = \frac{1}{b^2}\sum_{e, f} M_{e, f}\) defines a finite-state Markov chain with rational transition probabilities on the reachable states of \(A_{b, p^k}\), the asymptotic Lebesgue measure covered by bubbles is necessarily an **exact rational number** equal to the absorption probability into \(\mathcal{B}_{b, p^k}\).
2. **Asymptotic state-space scaling and uniform kernel structure.** Active jet generators lie in the quarter-disk \(\binom{a}{2} + \binom{c}{2} < k/r\). As \(k \to \infty\), the active generator count \(N_k\) scales as \(\Theta(k/r)\) (leading term \(\sim \pi k/r\)) and the bit-length \(\log_p |A_{b, p^k}|\) scales as \(\Theta(k^2/r)\) (leading term \(\sim \frac{\pi}{2} k^2/r\)), so \(|A_{b, p^k}| = p^{\Theta(k^2/r)}\). Moreover, because \(w(k) = \max(0, k - d)\) drops by exactly \(1\) on every active generator when \(k \mapsto k - 1\), the kernel of every canonical projection \(\pi_k: A_{b, p^k} \to A_{b, p^{k-1}}\) is an elementary abelian \(p\)-group
   \[
   K_k \;=\; \ker(A_{b, p^k} \to A_{b, p^{k-1}}) \;\cong\; \mathbb{F}_p^{N_k}.
   \]

| Parameters \((b, p^k)\) | \(r = v_p(b)\) | Active generators \(N_k\) | \(\log_p \lvert A_{b, p^k} \rvert\) | Reachable states (from frame) | Ambient / reachable bubble states | Reachable trapping states | Bubble share |
| :--- | :---: | :---: | :---: | :---: | :---: | :---: | :---: |
| \((2, 2)\) (Conant gasket) | 1 | 6 | 6 | 35 | 1 / 1 | 0 | 1 |
| \((2, 4)\) | 1 | 13 | 19 | 3,503 | 4 / 1 | 0 | 1 |
| \((2, 8)\) | 1 | 15 | 34 | 743,748 (7,006 in \(A_{2,4}\times\mathbb{F}_2\)) | \(\ge 8\) / 1 | 35,136 | \(17/40\) |
| \((2, 16)\) | 1 | 22 | 56 | not enumerated | — | \(> 0\) | \(\approx 0.2138787\) (brief) |
| \((3, 3)\) | 1 | 6 | 6 | 113 | 9 / 5 | 0 | 1 |
| \((4, 16)\) | 2 | 13 | 38 | not enumerated | — | — | open |

*(Provenance: all generator counts, bit-lengths, state counts, ambient/reachable bubble counts, trapping counts, and the exact \(17/40\) share are directly computed from \(A_{b, p^k}\) and its quotient \(A_{2, 4} \times \mathbb{F}_2\); the \(\approx 0.2138787\) value for \((2, 16)\) is cited from `co-scientist-brief.md`.)*

Note the distinction between the ambient bubble subgroup \(\mathcal{B}_{b, p^k}\) and the subset of bubble states reachable from the framed root: in \(A_{2, 4}\), \(|\mathcal{B}_{2, 4}| = 4\) (a 2-dimensional subspace of \(K_2\)), yet only \(0\) is reachable from \((P=1, R=1)\); in \(A_{3, 3}\), \(|\mathcal{B}_{3, 3}| = 9 = 3^2\), of which \(5\) states are reachable (forming a subset, not a subgroup).

---

### Mechanistic Explanation of the \((2, 8)\) Phase Transition and the \(b \equiv 2 \pmod 4\) Anomaly

The quotient \(A_{b, p^k}\) and its kernel filtration \(K_k\) completely explain the abrupt transition from bubble share \(1\) at \((2, 2)\) and \((2, 4)\) to \(17/40\) at \((2, 8)\), as well as the empirical role of \(X^2 Y^2 P \pmod 2\) reported in `co-scientist-brief.md`.

1. **Kernel collapse from the framed root.** From \(k = 2\) to \(k = 3\) at \(b = 2\), the precision increases by \(1\) on all \(15\) active generators of \(A_{2, 8}\). The exact two coordinates that first switch on at \(k = 3\) are \(X^2 Y^2 P \pmod 2\) and \(X Y^2 R \pmod 2\), since \(w_P(2, 2) = w_R(1, 2) = \max(0, k - 2)\). The kernel \(K_3 = \ker(\pi_3: A_{2, 8} \to A_{2, 4}) \cong \mathbb{F}_2^{15}\) consists of states in which all \(13\) coordinates active in \(A_{2, 4}\) are divisible by \(2^{w-1}\) (while \(X^2 Y^2 P\) and \(X Y^2 R\) are free modulo \(2\), and \(X^2 R\) has precision \(0\) in \(A_{2, 8}\)). Because \((2, 4)\) has bubble share \(1\) and its unique *reachable* bubble state from the framed root is \(0 \in A_{2, 4}\), almost every cell in the framed \((2, 8)\) gasket eventually lands inside \(K_3\).

2. **Unique conserved parity invariant and exact separation on \(K_3\).** Direct linear-algebraic computation of the four restricted \(15 \times 15\) matrices \(M_{e, f}|_{K_3}\) over \(\mathbb{F}_2\) establishes four exact facts:
   - For every child \((e, f) \in \{0, 1\}^2\), the two newly activated coordinates evolve identically on \(K_3\) as
     \[
     (X Y^2 R)' \;=\; 0, \qquad (X^2 Y^2 P)' \;=\; X^2 Y^2 P + X Y^2 R \pmod 2.
     \]
   - The linear functional \(\Phi(x) = x(X^2 Y^2 P) + x(X Y^2 R) \pmod 2\) is the **unique** nonzero common invariant functional (simultaneous left \(1\)-eigenvector) of all four matrices \(M_{00}, M_{01}, M_{10}, M_{11}\) on \(K_3\).
   - The bubble subspace \(B_3 = \mathcal{B}_{2, 8} \cap K_3\) has codimension \(12\) (dimension \(3\), size \(8\)) inside \(K_3\), and \(\Phi\) vanishes identically on \(B_3\).
   - Exhaustive backward breadth-first search over all \(2^{15} = 32{,}768\) states of \(K_3\) proves that the set of states in \(K_3\) that can reach \(B_3\) is **identically** \(\ker \Phi\) (\(16{,}384\) states), whereas zero of the \(16{,}384\) states in the forward-invariant hyperplane \(\{\Phi = 1\}\) ever reach \(B_3\).

   One subdivision inside \(K_3\) annihilates \(X Y^2 R\), after which \(X^2 Y^2 P \pmod 2\) is strictly conserved along every branch of the subdivision tree. Thus \(\Phi\) completely separates bubbles from trapped cells inside \(K_3\).

3. **Exact homomorphic quotient \(A_{2, 4} \times \mathbb{F}_2\) and derivation of \(17/40\).** Inspecting the mod-2 rows of \((X^2 Y^2 P)'\) and \((X Y^2 R)'\) on the full group \(A_{2, 8}\) shows that \((X Y^2 R)' \pmod 2\) depends solely on \(\pi_3(x) \in A_{2, 4}\), while \((X^2 Y^2 P)' - \Phi(x) \pmod 2\) also depends solely on \(\pi_3(x) \in A_{2, 4}\). Hence \(\Phi' - \Phi \pmod 2\) factors through \(\pi_3\), making \(A_{2, 4} \times \mathbb{F}_2\) an **exact group-homomorphic quotient** of \(A_{2, 8}\) (rather than an approximate lumping). From the framed root, this quotient has only \(7{,}006\) reachable states (compared to \(743{,}748\) in \(A_{2, 8}\)), and solving its sparse rational linear absorption system into the absorbing state \((0, 0) \in A_{2, 4} \times \mathbb{F}_2\) yields the exact bubble share **\(17/40 = 0.425\)**.

4. **Why this is a \(b \equiv 2 \pmod 4\) arithmetic anomaly.** For arbitrary \(b\) and \(p \mid b\) with \(r = v_p(b)\), the coordinate \(X^2 Y^2 P\) first attains positive precision at \(k = 2r + 1\). On \(K_{2r+1} = \ker(A_{b, p^{2r+1}} \to A_{b, p^{2r}})\), the self-coupling coefficient of \(X^2 Y^2 P\) in \((X^2 Y^2 P)'\) comes from \(B^2(XYP)\) in \(P'\) and equals
   \[
   B^2 \, c_1(b, 2, 0, e_0) \, c_1(b, 2, 0, f_0) \pmod p, \qquad
   c_1(b, 2, 0, f_0) = b f_0 + \binom{b}{2} \equiv \binom{b}{2} \pmod b.
   \]
   Because \(v_p(\binom{b}{2}) = r - \mathbf{1}_{p = 2}\), this coefficient is nonzero modulo \(p\) **if and only if \(p = 2\) and \(r = 1\) (i.e., \(b \equiv 2 \pmod 4\))**. Direct linear-algebraic computation confirms this exact selection rule: the space of common invariant functionals on \(K_{2r+1}\) has dimension \(1\) for \((2, 8)\) and \((6, 8)\) (in both cases spanned by \(\Phi = X^2 Y^2 P + X Y^2 R \pmod 2\)), and dimension \(0\)—with \((X^2 Y^2 P)' \equiv 0\) identically on \(K_{2r+1}\)—for \((3, 27)\), \((5, 125)\), \((4, 32)\), \((6, 27)\), and \((3, 81)\).

5. **Lifting to \((2, 16)\) and the profinite \(\mathbb{Z}_2\)-limit.** In \(A_{2, 16}\), the kernel \(K_4 = \ker(A_{2, 16} \to A_{2, 8}) \cong \mathbb{F}_2^{22}\) activates \(7\) new generators of total orders \(2\) to \(4\) (\(X^2 R\); \(X^3 P, Y^3 P, X^2 Y R, Y^3 R\); \(X^3 Y P, X Y^3 P\)), while \(X^2 Y^2 P\) reaches precision \(2^2\) in \(A_{2, 16}\). Direct computation on \(K_4\) shows that the space of common invariant functionals still has dimension **\(1\)**, spanned by the lifted \(2^1\)-bit of the *same* functional \(\Phi = X^2 Y^2 P + X Y^2 R\), with no new invariant functionals generated by the \(7\) newly activated coordinates. This accounts for the approximate halving of the bubble share from \(17/40 = 0.425\) at \((2, 8)\) to \(\approx 0.2138787\) at \((2, 16)\). Across all \(k \ge 1\), the canonical surjections \(A_{b, p^{k+1}} \to A_{b, p^k}\) form a compatible inverse system whose limit \(\widehat{A}_{b, p} = \varprojlim_k A_{b, p^k}\) is a compact profinite \(\mathbb{Z}_p\)-module acted on continuously by \(\widehat{M}_{e, f}\), placing the prime-power gaskets alongside Rowland and Yassawi's work on modulo-\(p^k\) automata ("Automatic congruences for diagonals of rational functions", *Journal de Théorie des Nombres de Bordeaux* 27, 2015) [cite: 356] and profinite automata ("Profinite automata", arXiv:1403.7659, 2014, revised 2016), which constructs profinite automata that project modulo \(p^\alpha\) to \(p\)-automatic sequences [cite: 277] (established prior art: algebraic power series over \(\mathbb{Z}_p\) yield \(p\)-automatic reductions modulo \(p^k\), as studied by Denef and Lipshitz and constructively by Rowland and Yassawi 2015 [cite: 356], and correspond to profinite \(p\)-automata in Rowland and Yassawi, arXiv:1403.7659 [cite: 277]).

---

### Testable Predictions, Open Questions, and Falsification Conditions

**Concrete testable predictions (conjectured):**
1. **Universal \(b \equiv 2 \pmod 4\) trapping at \(m = 8\):** Because \((6, 8)\) shares the exact unique invariant functional \(\Phi = X^2 Y^2 P + X Y^2 R \pmod 2\) on \(K_3\), we predict that every framed \((b, 8)\) gasket with \(b \equiv 2 \pmod 4\) has a strictly positive-measure trapping set and bubble share strictly less than \(1\), computable via an exact \(A_{b, 4} \times \mathbb{F}_2\) quotient.
2. **Profinite \(\mathbb{Z}_2\)-lift and geometric decay for \((2, 2^k)\):** Because \(\Phi\) lifts uniquely from \(K_3\) to \(K_4\), we conjecture that \(\Phi\) lifts to a continuous \(\mathbb{Z}_2\)-valued conserved functional on \(\ker(\widehat{A}_{2, 2} \to A_{2, 4})\) requiring \(\Phi \equiv 0 \pmod{2^{k-2}}\) on \(\mathcal{B}_{2, 2^k}\), which would make the exact rational bubble share \(q_k\) of \((2, 2^k)\) decay as \(O(2^{-k})\) (with \(q_4 \approx 0.2138787\) computable by lifting the homomorphic quotient to \(A_{2, 8} \times \mathbb{F}_2\)).

**Open scope and falsification conditions:**
Our proof of \(17/40\) for \((2, 8)\) is complete and rests only on the verified closure of \(A_{2, 4} \times \mathbb{F}_2\) and the framed initial condition (arbitrary starting pictures in \((2, 8)\) can absorb into nonzero cosets of \(\mathcal{B}_{2, 4} \setminus \{0\}\) outside \(K_3\)). Two open questions define direct falsification tests for the broader conjectures:
1. If direct computation of \((2, 16)\) on \(K_4\) finds a trapping component inside \(\ker(\Phi \pmod 4)\), or if the exact rational share \(q_k\) fails to satisfy \(q_k = O(2^{-k})\) (or if \((6, 8)\) has bubble share \(1\) because all reachable paths enter \(K_3\) with \(\Phi = 0\)), then \(\Phi\) is either not the sole obstruction for \(k \ge 4\) or can be bypassed by base-dependent reachability.
2. If an odd-prime gasket such as \((3, 9)\) or \((3, 27)\), or a \(4 \mid b\) gasket such as \((4, 32)\), exhibits a positive-measure trapping set (bubble share \(< 1\)), then trapping can arise without a common \(1\)-eigenvector on \(K_k\) (for example, via higher-dimensional forward-invariant subspaces avoiding \(\mathcal{B}_{b, p^k}\)).

## Evidence and Assessment

## 1. Key Strengths

* **Genuine structural unification via the $p$-adic jet lift and finite quotient $A_{b, p^k}$:** Lifting the nonlocal $(b, m)$ ray-crossing recurrence to the infinite jet group $\mathcal{J}$ of iterated strict prefix sums $X^a Y^c P$ and $X^a Y^c R$ unifies the coprime regimes from `co-scientist-brief.md` ($p \mid b-1$ local closure on $\mathbb{F}_p^2$; $p \nmid b(b-1)$ expansive upward coupling) with the previously unexplained non-coprime prime-power regime ($p \mid b$) through $p$-adic contractivity. Independent verification confirms the baseline recurrences, their factorized expansion into terms $\alpha \binom{e}{s_x}\binom{f}{s_y}(X^{\delta_x} Y^{\delta_y} Q)$, the 1D binomial subdivision lemma and its $s \in \{0, 1\}$ leading coefficients ($b^j$ and $\binom{b}{2}b^{j-1}$), and the universal validity of both closure and coordinate-aligned minimality of the triangular-valuation profile $(w_P, w_R)$ (independently confirmed across all 11 claimed parameter tuples as well as higher precisions up to $k = 16$).
* **Verified finite-state invariants, scaling laws, and non-diagonal observability:** Independent first-principles computation reproduces every reported finite-level invariant: the asymptotic generator count $N_k \sim \pi k/r$ and bit-length $\log_p |A_{b, p^k}| \sim \frac{\pi}{2} k^2/r$; the uniform elementary abelian kernel filtration $K_k = \ker(A_{b, p^k} \to A_{b, p^{k-1}}) \cong \mathbb{F}_p^{N_k}$; the subgroup property of the bubble set $\mathcal{B}_{b, p^k}$ and exact rationality of prime-power bubble shares; the 5-dimensional non-diagonal observable reduction of $A_{p, p} \cong \mathbb{F}_p^6$ for odd primes $p$ (verified for $p \in \{3, 5, 7\}$); and all computable table entries for $(2, 2)$ ($35$ reachable states), $(2, 4)$ ($3{,}503$ reachable, $4$ ambient / $1$ reachable bubble), $(2, 8)$ ($743{,}748$ reachable in $A_{2, 8}$, $7{,}006$ in $A_{2, 4} \times \mathbb{F}_2$, $|\mathcal{B}_{2, 8} \cap K_3| = 8$, $35{,}136$ reachable trapping states), $(2, 16)$ ($N_4 = 22$, $\log_2 |A_{2, 16}| = 56$), $(3, 3)$ ($113$ reachable, $9$ ambient / $5$ reachable bubbles), and $(4, 16)$ ($N_4 = 13$, $\log_2 |A_{4, 16}| = 38$).
* **Mechanistic resolution of the $(2, 8)$ phase transition and empirical $X^2 Y^2 P \pmod 2$ rule:** Independent computation verifies every structural step of the $(2, 8)$ analysis: $(2, 4)$ has bubble share $1$ with unique reachable bubble state $0 \in A_{2, 4}$ (forcing almost-sure entry into $K_3$); on $K_3 \cong \mathbb{F}_2^{15}$, $(X Y^2 R)' = 0$ and $(X^2 Y^2 P)' = X^2 Y^2 P + X Y^2 R \pmod 2$ for all four child maps, making $\Phi = X^2 Y^2 P + X Y^2 R \pmod 2$ the unique nonzero common $1$-eigenvector; exhaustive backward BFS over all $32{,}768$ states of $K_3$ confirms that $\ker \Phi$ is identically the basin of attraction of $B_3 = \mathcal{B}_{2, 8} \cap K_3$; and $\Phi' - \Phi \pmod 2$ factors globally through $\pi_3: A_{2, 8} \to A_{2, 4}$, making $A_{2, 4} \times \mathbb{F}_2$ an exact group-homomorphic quotient of $A_{2, 8}$. Numerical solution of the $7{,}006$-state absorption system into $(0, 0)$ yields $0.425000000000000$ (within $1.67 \times 10^{-16}$ of $17/40$), confirming the reduction to machine precision (note that an exact rational linear solve on the $7{,}006$-state system was not independently executed).
* **Exact $b \equiv 2 \pmod 4$ arithmetic selection rule and $K_4$ lift check:** The derivation of the self-coupling coefficient $B^2 c_1(b, 2, 0, e_0) c_1(b, 2, 0, f_0) \pmod p$ of $X^2 Y^2 P$ on $K_{2r+1}$ and the valuation rule $v_p(\binom{b}{2}) = r - \mathbf{1}_{p=2}$ are algebraically exact, isolating $b \equiv 2 \pmod 4$ as the unique regime where this self-coupling survives mod $p$. Independent linear-algebraic computation confirms the common $1$-eigenspace dimensions for $(2, 8)$ and $(6, 8)$ ($\dim = 1$, spanned by $\Phi$) and for $(3, 27)$, $(5, 125)$, $(4, 32)$, $(6, 27)$, and $(3, 81)$ (on $K_4$, $\dim = 0$ with $(X^2 Y^2 P)' \equiv 0$). Independent computation on $K_4 \cong \mathbb{F}_2^{22}$ for $(2, 16)$ also confirms that the $2^1$-bit of $\Phi$ remains the unique common $1$-eigenvector, that $\Phi' - \Phi \pmod 4$ factors through $A_{2, 8}$, and that $K_4 / B_4$ has no trapping states inside $\ker(\Phi|_{K_4})$.
* **Transparent epistemic scoping:** The proposal explicitly anchors to the baseline regimes in `co-scientist-brief.md`, attributes the $\approx 0.2138787$ figure for $(2, 16)$ to the brief rather than claiming independent computation, separates established automatic-sequence literature from new computations, and states concrete falsification conditions for its broader conjectures.

---

## 2. Prioritized Issues

### `[CRITICAL]`
No critical flaws found. The core $p$-adic jet quotient $A_{b, p^k}$, the mechanistic derivation of the $(2, 8)$ phase transition, and the $b \equiv 2 \pmod 4$ selection rule on $K_{2r+1}$ are mathematically sound and independently verified; the decisively refuted claim below resides in an explicitly labeled conjecture (Prediction 2) rather than in the core framework.

---

### `[MAJOR]`

1. **Conjecture 2 (profinite $\mathbb{Z}_2$-valued conserved lift of $\Phi$ on $\ker(\widehat{A}_{2, 2} \to A_{2, 4})$) is mathematically refuted, and bare $\Phi$ fails to remain invariant at $k = 5$ ($m = 32$):**
   * Prediction 2 conjectures that because $\Phi = X^2 Y^2 P + X Y^2 R$ lifts uniquely from $K_3$ to $K_4$, it lifts to a continuous $\mathbb{Z}_2$-valued conserved functional on $\ker(\widehat{A}_{2, 2} \to A_{2, 4})$ requiring $\Phi \equiv 0 \pmod{2^{k-2}}$ on $\mathcal{B}_{2, 2^k}$.
   * Direct computation refutes this even at modulo $4$: on $\ker(A_{2, 16} \to A_{2, 4})$, $\Phi' - \Phi \pmod 4$ is nonzero (e.g., at $(e_0, f_0) = (0, 0)$, the coefficient of $X Y^2 R$ is $10 \equiv 2 \pmod 4$). Computing the exact $2$-adic Smith Normal Form of the coinvariants of $\ker(A_{2, 2^k} \to A_{2, 4})$ under $\{M_{00}, M_{01}, M_{10}, M_{11}\}$ yields $\mathbb{Z}/2\mathbb{Z}$ (not $\mathbb{Z}/2^{k-2}\mathbb{Z}$) for every $k \in \{3, 4, 5, 6\}$ (and likewise $\mathbb{Z}/2\mathbb{Z}$ for $\ker(A_{2, 2^k} \to A_{2, 8})$ at $k = 4, 5, 6$ and $\ker(A_{2, 2^k} \to A_{2, 16})$ at $k = 5, 6$). The obstruction is already visible on the single generator $e_{P(2,2)}$: its diagonal coefficient in $M_{00}$ is $25 \equiv 1 \pmod 4$, whereas in $M_{01}$ and $M_{10}$ it is $31 \equiv 3 \pmod 4$, so no conserved $\mathbb{Z}/4\mathbb{Z}$-valued linear functional lifting $\Phi \pmod 2$ exists on $\ker(A_{2, 2^k} \to A_{2, 4})$. The conjecture conflates having a conserved $\mathbb{F}_2$-functional on each single-step kernel $K_k$ with having a conserved $\mathbb{Z}/2^{k-2}\mathbb{Z}$-functional on the multi-step kernel $\ker(A_{2, 2^k} \to A_{2, 4})$.
   * Moreover, even on the single-step kernel $K_5 = \ker(A_{2, 32} \to A_{2, 16})$, the undeformed two-term functional $\Phi = X^2 Y^2 P + X Y^2 R \pmod 8$ fails to be invariant: under every child map, $\Phi' - \Phi \pmod 8$ acquires four newly activated order-5 jet terms, $4(X^3 Y^2 P + X^2 Y^3 P + X^2 Y^2 R + X Y^3 R) \pmod 8$, and fails to factor through $A_{2, 16}$. (A unique 1-dimensional invariant functional still exists on $K_5$ and $K_6$, but only after deforming $\Phi$ by higher-order jet corrections.)

2. **Misidentification of the lifted $(2, 16)$ quotient group as the direct product $A_{2, 8} \times \mathbb{F}_2$:**
   * Prediction 2 asserts that $q_4 \approx 0.2138787$ is computable by "lifting the homomorphic quotient to $A_{2, 8} \times \mathbb{F}_2$."
   * Although $\Phi' - \Phi \pmod 4$ does factor through $\pi_4: A_{2, 16} \to A_{2, 8}$—defining an exact quotient $Q$ of order $2|A_{2, 8}|$—the coordinates $X^2 Y^2 P$ and $X Y^2 R$ already have precision $2$ in $A_{2, 8}$ (unlike precision $0$ in $A_{2, 4}$). Consequently, $\Phi(x) \pmod 2$ is already determined by $\pi_4(x)$, and the image of $e_{P(2,2)}$ in $Q$ has order $4$ (its double is $(0, 2 \pmod 4) \neq 0$) despite having order $2$ in $A_{2, 8}$. Thus $Q$ is a **non-split** abelian group extension $0 \to \mathbb{F}_2 \to Q \to A_{2, 8} \to 0$, not the direct product $A_{2, 8} \times \mathbb{F}_2$.

3. **Unjustified logical leaps in the $q_k = O(2^{-k})$ decay claim and the $(2, 16)$ approximate-halving explanation:**
   * Even if a conserved functional forced $\Phi \equiv 0 \pmod{2^{k-2}}$ on $\mathcal{B}_{2, 2^k}$, inferring $q_k = O(2^{-k})$ tacitly assumes that the entry distribution of $\Phi$ has no $2$-adic atom or growing bias at $0$ as $k \to \infty$—an unproved statistical assumption (and at $k = 3$ the distribution is already non-uniform, $17/40 \neq 1/2$).
   * Similarly, claiming that the 1-dimensional common $1$-eigenspace on $K_4$ "accounts for" the approximate halving from $17/40$ to $\approx 0.2138787$ at $(2, 16)$ omits three necessary checks from the proposal: absence of higher-dimensional trapping inside $\ker(\Phi|_{K_4})$ (externally confirmed in review, not checked in the text), global factorization of $(\Phi' - \Phi) \pmod 4$ through $A_{2, 8}$ (externally confirmed, not checked in the text), and near-uniformity of the $2^1$-bit of $\Phi$ upon entry into $K_4$ (unverified).

4. **Omitted general proof of the universal Proposition for $A_{b, p^k}$ (and an index-range oversight in the tight constraints):**
   * The Proposition asserts closure and coordinate-aligned minimality of $A_{b, p^k}$ for *all* $b \ge 2$, $p \mid b$, and $k \ge 1$, and is labeled "deduced and directly verified." However, the analytical argument checks only four leading-term lower-bound (minimality) couplings in $P'$, while leaving closure across all non-leading subdivision terms ($u < a$ or $v < c$), $s = 1$ terms, and $R'$ recurrences verified only computationally across 11 finite tuples. (Independent analysis confirms the Proposition is mathematically true universally, so this is a proof-completeness and epistemic-status gap rather than falsity of the theorem.)
   * Additionally, the fourth bullet of the tight-constraint sketch restricts to "In the interior ($a, c \ge 1$)", which alone misses the first interior rows/columns ($a' = 1$ or $c' = 1$, and $R(0, c')$) that require the same couplings at $a = 0$ or $c = 0$.

5. **Severe computational bottlenecks in testing the $(2, 16)$ exact rational share, $k \ge 5$ asymptotics, and $(3, 27)$ / $(4, 32)$ falsification benchmarks:**
   * Because $A_{2, 8}$ already has $743{,}748$ reachable states, the lifted $\mathbb{F}_2$-extension $Q$ for $(2, 16)$ has up to $\sim 1.49 \times 10^6$ reachable states. Tarjan SCC decomposition of $A_{2, 4}$ shows $3{,}288$ of its $3{,}503$ reachable states ($93.9\%$) lie in a single giant strongly connected component; exact rational absorption solving on a $\sim 10^6$-state giant non-symmetric sparse SCC requires heavy multi-modular linear algebra (far beyond the lightweight $7{,}006$-state $(2, 8)$ solve). For $k \ge 5$, $|A_{2, 2^k}| = 2^{\Theta(k^2)}$ ($|A_{2, 16}| = 2^{56}$, $|A_{2, 32}| = 2^{82}$) renders exact automaton enumeration intractable without a new state-space reduction theorem.
   * Among the proposed falsification benchmarks for trapping without a common $1$-eigenvector, $(3, 9)$ is readily testable ($46{,}943$ reachable states), but $(3, 27)$ ($|A_{3, 27}| = 3^{34} \approx 1.67 \times 10^{16}$, outdegree $9$) and $(4, 32)$ ($|A_{4, 32}| = 2^{53} \approx 9.0 \times 10^{15}$, outdegree $16$) face severe state-space explosion that precludes exhaustive reachability verification on standard hardware.

---

### `[MINOR]`

1. **Type error conflating group endomorphisms with the Markov transition operator:** The proposal writes that "the uniform average $T = \frac{1}{b^2}\sum_{e, f} M_{e, f}$ defines a finite-state Markov chain" on $A_{b, p^k}$. Because $M_{e, f} \in \mathrm{End}(A_{b, p^k})$ and $p \mid b$, $1/b^2$ is undefined on the $p$-group $A_{b, p^k}$; the stochastic transition operator acts on $\mathbb{Q}^{S}$ via $(P_{\text{MC}} h)(x) = \frac{1}{b^2}\sum_{e, f} h(M_{e, f}(x))$.
2. **False claim of absorption outside $K_3$ for arbitrary starting pictures in $(2, 8)$:** The closing section claims that arbitrary starting pictures in $(2, 8)$ can absorb into nonzero cosets of $\mathcal{B}_{2, 4} \setminus \{0\}$ outside $K_3$. Direct computation refutes this: every $b \in \mathcal{B}_{2, 4}$ satisfies $M_{e, f}(b) = 0$ identically for all $(e, f) \in \{0, 1\}^2$, so no nonzero coset $\pi_3^{-1}(b)$ is forward-invariant or absorbing. Furthermore, exhaustive backward BFS shows all $64/64$ states of $A_{2, 2}$ and all $8{,}192/8{,}192$ states of $K_2$ reach $0 \in A_{2, 4}$, so arbitrary starting pictures in $(2, 8)$ also enter $K_3$ almost surely.
3. **Unverified prerequisites in Conjecture 1 for general $b \equiv 2 \pmod 4$ and scale of $(6, 8)$:** While $\Phi' - \Phi \pmod 2$ factoring through $A_{b, 4}$ is verified for $b = 2$ and $b = 6$, it is unproved for general $b \equiv 2 \pmod 4$, and collapse of $(b, 4)$ to unique reachable bubble state $0$ is unchecked even at $b = 6$. At $b = 6$, $A_{6, 4}$ has $54{,}016$ reachable states with outdegree $36$, giving up to $108{,}032$ reachable states and $\sim 3.9 \times 10^6$ edges in $A_{6, 4} \times \mathbb{F}_2$ for an exact rational solve.
4. **Overstated CRT reduction for composite bubble shares and omitted $k \ge 2$ structure in the $p \mid (b-1)$ branch:**
   * Stating "It therefore suffices to analyze prime-power moduli $m = p^k$" is exact for bubble existence and state-space factors, but overstated for quantitative bubble shares when $m$ has multiple distinct prime factors dividing $b$, because the prime-power components share the same child indices $(e, f)$ and are dynamically coupled on the diagonal of $\prod_{p^k \parallel m} A_{b, p^k}$.
   * In the prime-power trichotomy, the $p \mid (b-1)$ branch describes only the mod-$p$ ($k = 1$) reduction to $\mathbb{F}_p^2$, omitting that for $k \ge 2$, $v_p(B) \ge 1$ also induces finite $p$-adic jet truncation (e.g., a closed quotient of order $256$ for $b = 3, m = 4$) and a profinite $\mathbb{Z}_p$-limit.
5. **Omitted prolongability condition for 2D $[b, b]$-automaticity and minor bibliographic imprecisions:**
   * Treating the top-down tree automaton as generating a single infinite 2D $[b, b]$-automatic sequence relies on the unstated leading-zero invariance condition $M_{0, 0}(s_0) = s_0$ (which holds for the framed root $s_0$ but fails for arbitrary initial states).
   * Eilenberg (1974) is cited directly for 2D $[b, b]$-kernels (Eilenberg proved the 1D $k$-kernel characterization; multidimensional kernels are due to Salon 1986/1987, exposited in Allouche & Shallit 2003, Ch. 14). Rowland & Yassawi (arXiv:1403.7659) was also published in *Advances in Applied Mathematics* 85 (2017), pp. 60–83.
6. **Descriptive-only Rowland–Yassawi parallel and abstract triviality of $\widehat{A}_{b, p}$:** Since $w_P(a, c), w_R(a, c) \to \infty$ as $k \to \infty$, the inverse limit $\widehat{A}_{b, p} = \varprojlim_k A_{b, p^k}$ is simply $\prod_{a, c \ge 0} (\mathbb{Z}_p \oplus \mathbb{Z}_p)$ with the product topology (all nontrivial algebraic structure lies in the finite-level filtration and $\widehat{M}_{e, f}$). The link to Rowland & Yassawi's profinite automata (which are 1D LSD-first automata for diagonals of rational functions / algebraic power series) is stated purely as a parallel without an explicit morphism or theorem import.
7. **Localized notational, verification, and specification lapses:**
   * $(3, 81)$ is grouped under the label "$K_{2r+1}$" despite having $p = 3, r = 1, k = 4 \neq 2r + 1 = 3$ (its kernel is $K_4$).
   * $(3, 9)$ is cited as a falsification test for trapping "without a common $1$-eigenvector on $K_k$" without any reported check of common $1$-eigenvectors on $K_2 = \ker(A_{3, 9} \to A_{3, 3})$.
   * The closing section understates the computer-verified dependencies of the $(2, 8)$ proof (saying it "rests only on the verified closure of $A_{2, 4} \times \mathbb{F}_2$ and the framed initial condition," omitting the verified bubble share $1$ and unique reachable bubble $0$ of $A_{2, 4}$ and the exhaustive backward BFS on $K_3$).
   * The closed form of the block-$q$ subdivision coefficient $c_0(b, j, s, f_0)$ for $j \ge 1$ is left implicit via the brief's Lemma, and no explicit algorithm is specified for non-diagonal observability minimization.

## How this idea was made

No parent idea is recorded.

This idea was abandoned.

**Ideas derived from this one:**

- Use p-adic jet trichotomy and observability submodules to analyze ray-crossing operators (`conscientious-papaya-horse`): `cosci/run-1/abandoned/use-p-adic-jet-trichotomy-and-observability-submodules-to-an-0a441e31.md`
- Jet-space observability quotients and cocycles govern bubble shares in ray-crossing operators (`genial-sleek-koala`): `cosci/run-1/high-potential/jet-space-observability-quotients-and-cocycles-govern-bubble-cad3b65b.md`
- p-Adic Jet Trichotomy and Coordinate-Aligned Quotients Explain Conant Gasket Bubble Shares (`encouraging-cinder-bluebird`): `cosci/run-1/high-potential/p-adic-jet-trichotomy-and-coordinate-aligned-quotients-expla-f1a5f0c3.md`
- Local Jet-Space Substitution and Observability Quotients Classify Conant Gasket Ray-Crossing Dynamics (`upstanding-chrome-gerbil`): `cosci/run-1/high-potential/local-jet-space-substitution-and-observability-quotients-cla-68e76467.md`
- Jet-space observability duality and p-adic truncation explain ray-crossing bubble dynamics (`ingenious-lapis-wolf`): `cosci/run-1/abandoned/jet-space-observability-duality-and-p-adic-truncation-explai-2f777474.md`
- Lifting Nonlocal Recurrences to Infinite Jet Spaces of Iterated Prefix Sums (`upright-aspen-guppy`): `cosci/run-1/abandoned/lifting-nonlocal-recurrences-to-infinite-jet-spaces-of-itera-c57e9bf0.md`
- Local Jet-Space Quotients and p-Adic Trichotomy Reveal Conant Gasket Bubble Shares (`vibrant-ink-herring`): `cosci/run-1/abandoned/local-jet-space-quotients-and-p-adic-trichotomy-reveal-conan-6f7c2f67.md`

## References
<!-- citation_style: ieee -->

[277] [**\[1403.7659\] Profinite automata - arXiv**](https://arxiv.org/abs/1403.7659), *arxiv.org*.

[356] [**Automatic congruences for diagonals of rational functions. - Open Research Online**](https://oro.open.ac.uk/67095/), *open.ac.uk*.

