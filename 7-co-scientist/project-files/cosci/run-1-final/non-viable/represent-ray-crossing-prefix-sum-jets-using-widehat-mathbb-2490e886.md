# Represent Ray-Crossing Prefix Sum Jets Using \widehat{\mathbb{G}}_m-Formal-Group Commutators

**Goal:** Abstract & Intersectional Structure of the Conant Gasket
**Status:** NON VIABLE
**Review score:** 3.0 / 5
**Tournament record:** 0 won, 7 lost of 7
**Generated on:** December 31, 2026

---

> ### Agent Insights: the review rated this idea non-viable
>
> The proposal suffers from a fundamental incompleteness due to severe text truncation at a crucial juncture, leaving the core theoretical framework, analytical derivations, and empirical predictions entirely unaddressed. Because the text terminates mid-sentence before developing its central mechanisms, the submission remains limited to an introductory change of coordinates without offering concrete invariants, scaling laws, or falsifiable predictions. Furthermore, several key analytical claims regarding prime-power regimes rely on problematic algebraic assumptions or fail to distinguish key structural properties properly. Consequently, while the initial operator formulation shows technical promise, the absence of completed derivations and testable outcomes prevents the framework from yielding actionable scientific insights at this stage.

## Critical Flaws

- Severe truncation of Section 1.2 leaves the core theoretical framework, regime derivations, and testable predictions unsubmitted: The text terminates mid-sentence at the opening of Section 1.2 (`Evaluating the commutator on monomials \(S^i`). Every load-bearing analytical and dynamical mechanism previewed in the Section 1.1 flowchart—including `quadratic deficit weights`, `linear truncation and exclusion strip`, the `Phi_k trap and cocycle`, and `predicted full bubble absorption`—is completely undefined and unproved. Consequently, the submitted proposal stops at an unexploited change of coordinates (Theorem 1), provides no computable finite-level invariant, scaling law, or falsifiable prediction, and fails to derive or anchor any of the known baseline regimes (\(L \nmid b\) no-bubble, \(L \nmid b(b-1)\) arbitrary-boundary persistence, or the prime-power bubble shares \(17/40\) for \((2,8)\) and \(\approx 0.2138787\) for \((2,16)\)).

## Abstract

The proposed framework reformulates the $(b, m)$ ray-crossing dynamics by encoding each cell's full hierarchy of iterated horizontal and vertical prefix sums into a pair of bivariate formal power series $(\Pi_{(p,q)}, \Rho_{(p,q)}) \in (\mathbb{Z}/m\mathbb{Z})[[S, T]]^2$. Using these generating series, the transition from a parent cell to a child cell $(bp+e_0, bq+f_0)$ is represented exactly as the product of two commuting $2 \times 2$ triangular operator matrices acting independently on $T$ and $S$, built from tilted pullbacks $\Psi_{e_0}^{(S)}$ and $\Psi_{f_0}^{(T)}$ along the multiplicative formal group $\widehat{\mathbb{G}}_m$ endomorphism $\xi(S) = (1+S)^b - 1$ and their commutators $[D_S, \Psi_{e_0}^{(S)}]$ and $[D_T, \Psi_{f_0}^{(T)}]$ with the backward shift operators. In this setting, bubbles are characterized by the vanishing of two local functionals $\Omega_1$ and $\Omega_2$ along all infinite child paths, while the distinct behaviors across prime-power moduli dividing $m$ are unified through the Newton polygon of $\xi(S)$—separating the $p \nmid b(b-1)$, $p \mid (b-1)$, and $p \mid b$ regimes as well as the $(p, r, i) = (2, 1, 2)$ resonance for $b \equiv 2 \pmod 4$.

## Attributes

| Attribute | Value |
|---|---|
| Mathematical Framework | Formal-Group Commutators |
| Evidence Strength | 4 |
| Correctness | 3 |
| Novelty | 4 |
| Feasibility | 3 |

## Core Hypothesis and Innovations

### 1. Core Proposal: The \(\widehat{\mathbb{G}}_m\)-Formal-Group Commutator Representation

#### 1.1 Plain-English Machinery and Exact Operator Identity

(In the baseline \((b, m)\) construction, integers \(b \ge 2\) and \(m \ge 2\) fix a subdivision factor and a cyclic color ring \(\mathbb{Z}/m\mathbb{Z}\), \((P, R)\) are cumulative top-edge and left-edge sums, \(X\) (horizontal) and \(Y\) (vertical) are strict prefix sums, and a cell is a bubble if every line added inside it at all subsequent levels has color \(0 \pmod m\).)

Instead of tracking a cell's history through isolated sums \(X^a Y^c P\) and \(X^a Y^c R\) tied together by complicated binomial coefficients, attach to each cell \((p, q)\) at level \(n\) two bivariate formal power series encoding its entire hierarchy of horizontal and vertical prefix sums at once:
\[\Pi_{(p,q)}(S, T) := \sum_{a, c \ge 0} (X^a Y^c P)(p, q)\, S^a T^c, \qquad \Rho_{(p,q)}(S, T) := \sum_{a, c \ge 0} (X^a Y^c R)(p, q)\, S^a T^c \;\in\; (\mathbb{Z}/m\mathbb{Z})[[S, T]].\]
At any finite cell \((p, q)\), \(X^a = 0\) for \(a > p\) and \(Y^c = 0\) for \(c > q\), so these series are actually polynomials; embedding them in the formal series ring \((\mathbb{Z}/m\mathbb{Z})[[S, T]]\) puts every cell across every level in the same state space. Geometrically, \(\Pi_{(p,q)}(0, 0) = P(p, q)\) and \(\Rho_{(p,q)}(0, 0) = R(p, q)\) record the local boundary sums at the cell itself, while higher powers \(S^a T^c\) store the cumulative memory of upstream crossings to the left and above.

Passing from a parent cell \((p, q)\) to its child \((bp + e_0, bq + f_0)\) mixes two operations along each coordinate axis: shifting a sequence by \(X\) or \(Y\) (which corresponds in power-series variables to the **backward shift** \(D_S F(S, T) := (F(S, T) - F(0, T))/S\), and analogously \(D_T\)), and scaling the \(b\)-adic grid while interpolating to sub-index \(e_0\) (which pulls back the series along the multiplication-by-\(b\) endomorphism \(\xi(S) := (1+S)^b - 1\) of the multiplicative formal group \(\widehat{\mathbb{G}}_m\)). Explicitly, define the tilted \(\widehat{\mathbb{G}}_m\)-isogeny pullbacks:
\[(\Psi_{e_0}^{(S)} F)(S, T) := (1+S)^{e_0}\, F\bigl(\xi(S),\, T\bigr), \qquad (\Psi_{f_0}^{(T)} F)(S, T) := (1+T)^{f_0}\, F\bigl(S,\, \xi(T)\bigr).\]

Why does the ray-crossing rule involve a commutator? Because multiplying a coarse sequence by \(e\) and summing up to \(bp + e_0\) fails by a boundary correction to match summing first and then subdividing; adding the \((b-1)X\) crossing term cancels the leading \(b\)-factor in the difference and leaves **precisely the operator commutator** \([D_S, \Psi_{e_0}^{(S)}] := D_S \circ \Psi_{e_0}^{(S)} - \Psi_{e_0}^{(S)} \circ D_S\).

```mermaid
flowchart TD
    A["Cell state (Pi, Rho) in (Z/mZ)[[S, T]]^2"] -->|"Horizontal ray step (e_0)"| B["Apply L_x(e_0) with Psi_x and [D_S, Psi_x]"]
    B -->|"Vertical ray step (f_0)"| C["Apply L_y(f_0) with Psi_y and [D_T, Psi_y]"]
    C -->|"Newton polygon of xi(S) = (1+S)^b - 1"| D{"Prime p | m?"}
    D -->|"p nmid b(b-1)"| E["xi'(0)=b unit: invertible D_T cascade (no bubbles)"]
    D -->|"p | (b-1)"| F["xi(S) = S mod p: linear truncation and exclusion strip"]
    D -->|"p | b, r = v_p(b)"| G["Newton slope jump at S^{p^r}: quadratic deficit weights"]
    G -->|"p^r(i-1)=i check"| H{"(p, r, i) = (2, 1, 2)?"}
    H -->|"Yes: b = 2 mod 4"| I["+/-1 mod 4 twist on S^2 T^2: Phi_k trap and cocycle"]
    H -->|"No: p > 2 or 4 | b"| J["No unit resonance: predicted full bubble absorption"]
```

**Theorem 1 (Exact Formal-Group Commutator Representation, proved).** *For all integers \(b \ge 2\), \(m \ge 2\), level \(n \ge 0\), and any initial grid \((P, R)\), the child jet series at \((bp + e_0, bq + f_0)\) satisfy the exact local equation in \((\mathbb{Z}/m\mathbb{Z})[[S, T]]^2\):*
\[\begin{pmatrix} \Pi_{(bp+e_0, bq+f_0)} \\ \Rho_{(bp+e_0, bq+f_0)} \end{pmatrix} \;=\; \begin{pmatrix} \Psi_{f_0}^{(T)} & [D_T, \Psi_{f_0}^{(T)}] \\ 0 & \Psi_{f_0}^{(T)} \end{pmatrix} \begin{pmatrix} \Psi_{e_0}^{(S)} & 0 \\ [D_S, \Psi_{e_0}^{(S)}] & \Psi_{e_0}^{(S)} \end{pmatrix} \begin{pmatrix} \Pi_{(p,q)} \\ \Rho_{(p,q)} \end{pmatrix}.\]
*Moreover, all operators in the left matrix act solely on \(T\) and commute with all operators in the right matrix acting solely on \(S\).*

*Proof sketch.* Expanding the hockey-stick block sum \(g_s(d) = \sum_{f=0}^{b-1}\binom{f}{s}\binom{bd+f_0-f-1}{j-1}\) against \(S^j\) converts the binomial transition coefficients \(c_i(b, j, 0, e_0)\) directly into the generating identity \(\sum_{j \ge 0} c_i(b, j, 0, e_0) S^j = (1+S)^{e_0} \xi(S)^i\), yielding \(\Psi_{e_0}^{(S)}\) for the \(s = 0\) transfer. For the mixed ray-crossing transfer \(G(bk+e) = ((b-1)X + e)F(k)\), summing \(s = 1\) against \(S^j\) produces \((1+S)^{e_0}(\frac{1}{S} - \frac{b}{\xi(S)})F(\xi(S)) + (\frac{b(1+S)^{e_0}}{\xi(S)} - \frac{1}{S})F(0)\); adding \((b-1)\Psi_{e_0}^{(S)}(D_S F)(S)\) cancels the factor \(b\) and leaves \(\frac{(1+S)^{e_0}F(\xi(S)) - F(0)}{S} - (1+S)^{e_0}\frac{F(\xi(S)) - F(0)}{\xi(S)} = [D_S, \Psi_{e_0}^{(S)}]F(S)\). Because \(X\) and \(Y\) act on orthogonal coordinates, the \(x\)-sweep and \(y\)-sweep compose without cross-terms, holding uniformly up to the boundaries \(p = 0\) and \(q = 0\). \(\square\)

In this representation, the drawn-line observable functionals at any cell simplify to
\[\Omega_1(\Pi, \Rho) = \Pi(0, 0), \qquad \Omega_2(\Pi, \Rho) = \Rho(0, 0) + (b-1)(D_S \Pi)(0, 0),\]
and a cell is a bubble modulo \(m\) if and only if \(\Omega_1\) and \(\Omega_2\) vanish modulo \(m\) along all infinite child paths. On the top boundary (\(q = 0\), achieved by \(f_n = 0\) at all levels), \(T\)-independence makes \([D_T, \Psi_0^{(T)}] = 0\) identically; for the framed start \(\Pi_0 = 1\), the identity \(1 + \xi(S) = (1+S)^b\) immediately gives \(\Pi_{(p, 0)}(S, T) = (1+S)^p\) and recovers the top-row invariants in closed form.

#### 1.2 Unification of the Prime-Power Trichotomy via the Newton Polygon of \(\xi(S)\)

By the Chinese Remainder Theorem, working modulo \(m\) splits into prime powers \(p^k \parallel m\). [cite: 688] Evaluating the commutator on monomials \(S^i

## Evidence and Assessment

### 1. Key Strengths

* **Exact, independently verified local operator representation (Theorem 1):** Independent first-principles Python simulations of the baseline $(b, m)$ ray-crossing recurrence and symbolic bivariate-polynomial checks across $(b, m) \in \{(2, 8), (3, 5), (3, 7), (3, 9), (4, 6)\}$ (including random initial grids and boundary cells $p = 0, q = 0$) confirm that the bivariate jet series $(\Pi_{(p,q)}, \Rho_{(p,q)}) \in (\mathbb{Z}/m\mathbb{Z})[[S, T]]^2$, backward shifts $D_S, D_T$, and tilted pullbacks $\Psi_{e_0}^{(S)}, \Psi_{f_0}^{(T)}$ satisfy the exact local transition identity
  $$\begin{pmatrix} \Pi_{(bp+e_0, bq+f_0)} \\ \Rho_{(bp+e_0, bq+f_0)} \end{pmatrix} = L_y(f_0)\, L_x(e_0) \begin{pmatrix} \Pi_{(p,q)} \\ \Rho_{(p,q)} \end{pmatrix}.$$
  The orthogonal axis-factorization—with every $T$-operator in $L_y(f_0)$ commuting with every $S$-operator in $L_x(e_0)$—and the cancellation of the $s=1$ transfer with $(b-1)X$ into the exact commutator $[D_S, \Psi_{e_0}^{(S)}]$ hold identically for all $b \ge 2$, $m \ge 2$, and arbitrary initial grids.
* **Genuine structural novelty in the commutator factorization:** While encoding prefix sums into formal power series and pulling back along $(1+S)^b - 1$ are classical tools in umbral calculus and Mahler/Iwasawa theory, discovering that the nonlocal 2D $(b, m)$ ray-crossing recurrence collapses exactly into a purely local, coordinate-factored $2 \times 2$ triangular matrix action whose off-diagonal entries are the operator commutators $[D_S, \Psi_{e_0}^{(S)}]$ and $[D_T, \Psi_{f_0}^{(T)}]$ is genuinely novel relative to existing literature on Conant's gasket.
* **Verified bubble criterion, CRT decomposition, and top-boundary closed form:** Independent algebraic and computational checks confirm that:
  1. $\Omega_1(\Pi, \Rho) = P$ and $\Omega_2(\Pi, \Rho) = T_0$, and a cell is a bubble modulo $m$ if and only if $\Omega_1 \equiv \Omega_2 \equiv 0 \pmod m$ along all infinite child paths;
  2. the transition operators and bubble condition split cleanly via the Chinese Remainder Theorem into prime-power factors $\mathbb{Z}/p^k\mathbb{Z}$; and
  3. along the top boundary $q = 0$ ($f_n = 0$ at all levels), $T$-independence gives $[D_T, \Psi_0^{(T)}] = 0$ identically and yields $\Pi_{(p,0)}(S, T) = (1+S)^p \pmod m$ for the framed start.
* **Corroborated algebraic kernel behind the $b \equiv 2 \pmod 4$ resonance hint:** Although Section 1.2 is truncated before any derivation is provided, independent symbolic checks confirm two specific algebraic facts previewed in the flowchart: (i) for primes $p \ge 2$ and integers $r, i \ge 1$, $p^r(i-1) = i$ has the unique integer solution $(p, r, i) = (2, 1, 2)$ (i.e., $b \equiv 2 \pmod 4$), which aligns with the empirical role of $X^2 Y^2 P$ ($S^2 T^2$) at $(b, m) = (2, 8)$; and (ii) for $b = 2$ and $b = 6$, $L_y(f_0) L_x(e_0)$ multiplies the $S^2 T^2$ coefficient of $(S^2 T^2, 0)$ by $(-1)^{e_0 + f_0} \pmod 4$, whereas it maps $(S^2 T^2, 0)$ to $0$ for $b = 4 \pmod 4$ and $b = 3 \pmod 9$. (All downstream claims regarding the $\Phi_k$ trap/cocycle, quadratic deficit weights, and general $p^k$ absorption remain unverified.)

---

### 2. Prioritized Issues

#### [CRITICAL]

* **Severe truncation of Section 1.2 leaves the core theoretical framework, regime derivations, and testable predictions unsubmitted:** The text terminates mid-sentence at the opening of Section 1.2 (`Evaluating the commutator on monomials \(S^i`). Every load-bearing analytical and dynamical mechanism previewed in the Section 1.1 flowchart—including `quadratic deficit weights`, `linear truncation and exclusion strip`, the `Phi_k trap and cocycle`, and `predicted full bubble absorption`—is completely undefined and unproved. Consequently, the submitted proposal stops at an unexploited change of coordinates (Theorem 1), provides no computable finite-level invariant, scaling law, or falsifiable prediction, and fails to derive or anchor any of the known baseline regimes ($L \nmid b$ no-bubble, $L \nmid b(b-1)$ arbitrary-boundary persistence, or the prime-power bubble shares $17/40$ for $(2,8)$ and $\approx 0.2138787$ for $(2,16)$).

#### [MAJOR]

* **The $p$-adic Newton polygon of $\xi(S)$ cannot distinguish or unify the claimed prime-power trichotomy:** Both the Section 1.2 heading and the Mermaid flowchart assert that the Newton polygon of $\xi(S) = (1+S)^b - 1$ organizes the three regimes $p \nmid b(b-1)$, $p \mid (b-1)$, and $p \mid b$. However, whenever $p \nmid b$, $\xi(S) = \sum_{j=1}^b \binom{b}{j} S^j$ satisfies $v_p(\binom{b}{1}) = v_p(b) = 0$, $v_p(\binom{b}{b}) = 0$, and $v_p(\binom{b}{j}) \ge 0$ for all $1 \le j \le b$. Its $p$-adic Newton polygon is therefore identically the single horizontal segment from $(1, 0)$ to $(b, 0)$ regardless of whether $p \mid (b-1)$ or $p \nmid (b-1)$ (e.g., for $b = 3$, both $p = 2$ and $p = 5$ yield $[(1,0), (3,0)]$). Likewise, the condition $\xi'(0) = b$ being a $p$-adic unit (cited in node `E` for $p \nmid b(b-1)$) holds in both branches. The Newton polygon of $\xi(S)$ detects only the binary dichotomy $p \nmid b$ vs. $p \mid b$ (and $v_p(b)$) and is structurally blind to the $p \mid (b-1)$ split, which depends on the residue condition $b \equiv 1 \pmod p$ rather than the Newton polygon.
* **False algebraic congruence $\xi(S) \equiv S \pmod p$ in the $p \mid (b-1)$ branch:** Node `F` of the Mermaid flowchart explicitly states `xi(S) = S mod p` when $p \mid (b-1)$. This identity is mathematically false for every integer $b \ge 2$ and every prime $p \mid (b-1)$, because $\xi(S) = (1+S)^b - 1$ is a monic integer polynomial of degree $b \ge 2$ and never reduces to a degree-$1$ polynomial modulo $p$ (e.g., $\xi(S) \equiv S + S^2 + S^3 \pmod 2$ for $b=3, p=2$; $\xi(S) \equiv S + S^3 + S^4 \pmod 3$ for $b=4, p=3$; $\xi(S) \equiv S + S^4 + S^5 \pmod 2$ for $b=5, p=2$). Only low-order truncations such as $\xi(S) \equiv S \pmod{(p, S^2)}$ hold.
* **Missing boundary hypotheses, $k$-thresholds, and unsubstantiated prime-power absorption claims in the flowchart:**
  * The $p \nmid b(b-1)$ branch asserts `no bubbles` unconditionally without specifying the required boundary hypothesis (nonzero top-edge colors mod $p$; an identically zero initial grid consists trivially of bubbles).
  * The $p \mid (b-1)$ branch omits both the restriction to the framed blank page and any treatment of prime powers $p^k$ with $k \ge 2$ (where $b - 1 \not\equiv 0 \pmod{p^k}$).
  * The $b \equiv 2 \pmod 4$ branch fails to distinguish $k = 1, 2$ from $k \ge 3$: exact Markov-chain calculations confirm bubble share $= 1.0$ (no non-bubble traps) for $(b, m) = (2, 2)$ and $(6, 2)$, and starting from $(\Pi, \Rho) = (S^2 T^2, 0)$ at $b = 2$ yields $(\Omega_1, \Omega_2) \equiv (0, 0) \pmod 4$ on its closed 36-state orbit, producing nonzero observables only modulo $8$ ($k \ge 3$).
  * For $p > 2$ or $4 \mid b$, `predicted full bubble absorption` is neither formally defined (e.g., asymptotic density $1$ vs. finite-level termination, framed start vs. arbitrary initial grids, all $k \ge 1$) nor established for general $p^k$ ($k \ge 2$). While exact finite-state calculations confirm bubble share $= 1.0$ for $(3,3), (4,2), (4,4), (5,5)$, independent inspection shows that mod-$p$ bubble states for $(3,3)$ and $(4,2)$ are not all congruent to $0 \pmod{(p, S^2, T^2)}$, so full absorption modulo $p$ does not trivially lift to arbitrary prime powers $p^k$.
* **Exponential state-space explosion and non-terminating bubble criterion without a finite quotient:** In the completed Section 1.1, representing cell states in the infinite-dimensional ring $(\mathbb{Z}/m\mathbb{Z})[[S, T]]^2$ incurs $O(b^{2n})$ monomials per cell ($O(b^{4n})$ coefficients across a level-$n$ grid) and leaves the bubble criterion—vanishing of $\Omega_1, \Omega_2$ along all infinite child paths—non-terminating without an explicit finite-dimensional invariant quotient ideal. Independent symbolic calculation for $b = 2$ modulo $2^k$ shows that the smallest pure-degree ideal $(S^d, T^d)$ invariant under $[D_S, \Psi_{e_0}^{(S)}]$ is $d = k + 1$, giving an ambient state space of $2^{2k(k+1)^2}$ states ($2^{96}$ for $(2,8)$ and $2^{200}$ for $(2,16)$), making direct transfer-matrix verification intractable. Likewise, direct grid simulation cannot decisively test "full bubble absorption" for $p > 2$ or $4 \mid b$: at accessible depths, even the necessary upper-bound fraction of cells with $P = T_0 = 0$ is only $3.71\%$ for $(3, 9)$ at $n = 5$ ($59{,}049$ cells) and $3.20\%$ for $(4, 8)$ at $n = 4$ ($65{,}536$ cells).
* **Absence of primary literature grounding, epistemic separation, and parsimony justification for the $\widehat{\mathbb{G}}_m$ framing:** The proposal contains no primary-literature citations (e.g., to Conant's gasket literature such as OEIS A328078/McIlroy, or to formal groups, Mahler/Amice transforms, $b$-automatic sequences, and linear cellular automata over finite rings) to contextualize novelty or overlap. It does not separate established theorems, verified finite-level computations, and new conjectures, nor does it identify failure modes or edge cases. Furthermore, in the text provided, nothing from formal-group theory beyond the identity $1 + \xi(S) = (1+S)^b$ is used; under $u = 1+S$, $\Psi_{e_0}^{(S)}$ reduces to the elementary Mahler shift $\tilde{F}(u) \mapsto u^{e_0}\tilde{F}(u^b)$ and $D_S$ to the divided difference at $u = 1$, leaving the parsimony of the $\widehat{\mathbb{G}}_m$ formalism unestablished.

#### [MINOR]

* **Inverted horizontal/vertical ray labels in the Mermaid flowchart:** Edge `A --> B` is labeled `"Horizontal ray step (e_0)"` (applying $L_x(e_0)$) and edge `B --> C` is labeled `"Vertical ray step (f_0)"` (applying $L_y(f_0)$). This swaps the geometric ray orientations relative to `co-scientist-brief.md` and Theorem 1: the first step ($L_x(e_0)$, subdividing along $x$ via $e_0$ and updating $R' = T_e$) adds **vertical** rays, whereas the second step ($L_y(f_0)$, subdividing along $y$ via $f_0$ and updating $P'$) adds **horizontal** rays. The matrix product $L_y(f_0) L_x(e_0)$ in Theorem 1 is in the correct order; only the flowchart's prose edge labels are inverted.
* **Imprecise characterization of the $p$-adic Newton polygon for $p \mid b$:** Node `G` characterizes the Newton polygon of $\xi(S)$ solely as having a `"Newton slope jump at S^{p^r}"`. In two standard cases this is inaccurate: (i) when $b = p^r$ (including the primary benchmark $b = 2, p = 2$), the polygon terminates at $(p^r, 0)$ with no subsequent segment to form a slope jump there; and (ii) when $r \ge 2$ (e.g., $b = 4, 8, 9$), there are additional slope jumps at every intermediate vertex $(p^k, r - k)$ for $1 \le k \le r - 1$.
* **Exposition gaps in the proof sketch of Theorem 1:** The proof sketch relies on the hockey-stick block sum $g_s(d)$ (which is defined in `co-scientist-brief.md` only for $d \ge 1, j \ge 1$) to assert generating identities for all $i, j \ge 0$ without explicitly verifying the $i = 0$ partial-block and $j = 0$ constant terms; it switches dummy axis indices mid-sentence ($g_s(d)$ uses $f, f_0$ while $c_i(b, j, 0, e_0)$ uses $e_0, S^j$); and it manipulates $1/\xi(S)$ and $b/\xi(S)$ without stating the integrality/unit justification (either lifting to $\mathbb{Z}[[S]]$ prior to reduction mod $m$, or noting that $\xi(S)$ is a unit in $(\mathbb{Z}/m\mathbb{Z})((S))$).
* **Imprecise phrasing on $\Omega_2$ and terse top-row summary:** Describing $(\Omega_1, \Omega_2)$ as "the drawn-line observable functionals" is slightly imprecise for non-bubble cells, since the newly drawn horizontal ray colors are $T_e = \Omega_2 + e\Omega_1$ ($0 \le e < b$) rather than $\Omega_2$ alone (though $\Omega_1 = \Omega_2 = 0$ is exact for the bubble condition). Additionally, stating that $\Pi_{(p,0)}(S, T) = (1+S)^p$ "recovers the top-row invariants in closed form" is terse, leaving those invariants undefined and omitting the companion formula for $\Rho_{(p,0)}(S, T)$.

## How this idea was made

**Derived from:**

- Use p-Adic Jet Quotients to Analyze Conant Gasket Bubble Coverage (`jaunty-butter-emu`): `cosci/run-1/high-potential/use-p-adic-jet-quotients-to-analyze-conant-gasket-bubble-cov-36a8aae4.md`

## References
<!-- citation_style: ieee -->

[688] V. S. Dimitrov and E. W. Howe, [**Powers of 3 with few nonzero bits and a conjecture of Erd\H{o}s**](https://arxiv.org/abs/2105.06440), *arxiv.org*, 2021.

