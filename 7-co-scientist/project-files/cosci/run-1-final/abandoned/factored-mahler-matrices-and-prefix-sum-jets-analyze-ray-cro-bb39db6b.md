# Factored Mahler Matrices and Prefix-Sum Jets Analyze Ray-Crossing Dynamics

**Goal:** Abstract & Intersectional Structure of the Conant Gasket
**Status:** HIGH POTENTIAL
**Review score:** 4.0 / 5
**Tournament record:** 10 won, 15 lost, 1 drawn of 26
**Generated on:** December 31, 2026

---

> ### Agent Insights
>
> The proposed framework effectively combines factored Mahler matrices and Cartier operators to analyze ray-crossing dynamics, providing solid algebraic foundations and verified finite-level computations across multiple regimes. However, several specific predictions regarding parameter-dependent traps, higher-dimensional bubble collapses, and invariant scaling behaviors require revision. In particular, certain universal extinction and boundary dimension conjectures fail under exhaustive testing, and specific asymptotic decay rates remain unproven. Future investigations must refine these parameter-dependent transitions and address the unresolved observability conditions to establish full rigor across all moduli.

## Abstract

This proposal reformulates the $(b, m)$ ray-crossing recurrence using factored $b$-Mahler matrices on bivariate formal power series and lifts it via radix-$b$ Cartier section operators to an exact linear map on the infinite jet of iterated prefix sums. Over finite commutative local rings of characteristic $p^s$ and residue characteristic $p$, $p$-adic valuation analysis partitions the dynamics into three regimes: $p \mid b$ forces quadratic-cost finite jet truncation and Salon $b$-automaticity; $p \mid (b-1)$ yields linear-cost nilpotent perturbations of an $SL_2$ cocycle that remain bubble-free on the framed square (with a sharp row-depth exclusion strip for arbitrary boundaries); and $p \nmid b(b-1)$ preserves an infinite-rank non-truncating jet. In the $p \mid b$ regime, the proposal attributes nontrivial bubble shares strictly below $1$ exclusively to mixed-characteristic Witt-vector carries rather than pure nilpotency—explaining the $(2, 8)$ share via a $510$-state mod-$2$ Markov chain on a $15$-variable closed jet that proves $\beta(2, 8) \ge 17/40$—and conjectures rational prime-power shares decaying to zero profinite Haar measure through an iterated mod-$p$ halving cascade, alongside a Perron–Frobenius spectral dimension ($\approx 1.9446$) for the mod-$2$ undecided fractal boundary of $(2, 8)$. Extending the Mahler factorization to $d \ge 3$ cubical grids further uncovers a bifurcation between an all-crossings rule, which collapses completely to bubbles when $L \mid (d-1)$ (e.g., $d=4, b=2, m=3$), and a cyclic rule that preserves the coprime no-bubble theorem in all dimensions.

## Attributes

| Attribute | Value |
|---|---|
| Mathematical Framework | p-adic Dynamics |
| Evidence Strength | 4 |
| Correctness | 3 |
| Novelty | 4 |
| Feasibility | 4 |

## Core Hypothesis and Innovations

## Conceptual Architecture: From Factored Mahler Matrices to Prefix-Sum Jets

In the baseline planar construction (`co-scientist-brief.md`), subdividing a framed unit square into \(b^n \times b^n\) cells updates the cumulative top-edge and left-edge sums \((P, R)\) over \(\mathbb{Z}/m\mathbb{Z}\) in two sequential half-steps: first weaving vertical rays using the horizontal prefix sum \(X\), then weaving horizontal rays using the vertical prefix sum \(Y\). When the level-\(n\) grid is encoded as a pair of bivariate formal power series, the strict prefix-sum operators \(X\) and \(Y\) act as rational multiplications, and the entire level transition factors into two triangular \(b\)-Mahler matrices—one depending solely on \(x\), the other solely on \(y\).

To track what happens inside a single cell and its descendants, one applies the radix-\(b\) section (Cartier) operators to this factored Mahler equation. This lifts the planar recurrence to an exact integer linear map on the infinite jet of iterated prefix sums \(X^a Y^c P\) and \(X^a Y^c R\). Crucially, the upward-coupling coefficients that feed higher-order prefix sums back into lower-order ones are integer multiples of powers of \(b\) and \(B = b - 1\). Over a finite commutative local ring \(R\) of residue characteristic \(p\) and ring characteristic \(p^s\), the \(p\)-adic valuations of \(b\) and \(b - 1\) split the dynamics into three structurally distinct regimes:

```mermaid
flowchart TD
    A["Ray-crossing operator over finite local ring R of char p^s"] -->|"p divides b"| B["Quadratic-cost finite jet truncation"]
    A -->|"p divides b-1"| C["Linear-cost nilpotent SL2 perturbation"]
    A -->|"p does not divide b(b-1)"| D["Non-truncating infinite-rank jet"]
    B -->|"s = 1 (equal char, e.g. F2[e]/(e^k))"| E["Decoupled layers; bubble share = 1"]
    B -->|"s >= 3 (mixed char, e.g. Z/8Z)"| F["Witt-vector carry traps; rational share < 1"]
    C --> G["Salon b-automatic; bubble share = 0 on framed square"]
    D --> H["Coprime no-bubble theorem for nonzero top edge"]
```

When \(p \mid b\), growing \(p\)-adic valuations in the radix-\(b\) section coefficients decouple all prefix sums beyond a finite order, collapsing the dynamics into a finite-state linear automaton over \(R\) and making the limiting bubble set \(b\)-automatic in the sense of Salon. When \(p \mid (b-1)\), \(B = b - 1\) is nilpotent in \(R\), so the nonlocal prefix sums enter only as a \(p\)-adically small perturbation of a local \(SL_2\) shear cocycle, again yielding a finite closed jet but keeping the framed square bubble-free. Only when \(p \nmid b(b-1)\) do both \(b\) and \(b-1\) remain units, preserving infinite-order upward coupling and supporting the unbounded \(Y\)-induction behind the baseline no-bubble theorem.

---

## Explicit Algebraic Formulation

### Factored Bivariate and \(d\)-Variate \(b\)-Mahler Operators

Let \(R\) be a commutative ring with unity, and identify a level-\(n\) grid function \(F(p, q)\) (extended by zero outside \(\{0, \dots, b^n - 1\}^2\)) with its bivariate formal power series \(\widehat{F}(x, y) = \sum_{p, q \ge 0} F(p, q) x^p y^q \in R[[x, y]]\). The strict prefix-sum operators act as
\[
\widehat{XF}(x, y) = \frac{x}{1 - x}\widehat{F}(x, y), \qquad \widehat{YF}(x, y) = \frac{y}{1 - y}\widehat{F}(x, y).
\]
Set \(\Phi_k(z) = \sum_{r=0}^{k-1} z^r = (1 - z^k)/(1 - z)\) and \(B = b - 1\). Summing the baseline recurrence \(R'(bp+e, bq+f) = T_e(p, q)\) with \(T_e = R + B X P + e P\) and \(P'(bp+e, bq+f) = P + B Y T_e + f T_e\) over \(0 \le e, f < b\) uses the exact algebraic cancellation
\[
\sum_{e=0}^{b-1} x^e \left(B \frac{x^b}{1 - x^b} + e\right) = \frac{x}{1 - x}\,\Phi_{b-1}(x),
\]
producing the factored \(b\)-Mahler equation (derived directly from the baseline recurrence):
\[
\begin{pmatrix} \widehat{P'}(x, y) \\ \widehat{R'}(x, y) \end{pmatrix}
= M_b(x, y) \begin{pmatrix} \widehat{P}(x^b, y^b) \\ \widehat{R}(x^b, y^b) \end{pmatrix},
\qquad
M_b(x, y) = \underbrace{\begin{pmatrix} \Phi_b(y) & \frac{y}{1-y}\Phi_{b-1}(y) \\ 0 & \Phi_b(y) \end{pmatrix}}_{M_{b, y}(y)}
\underbrace{\begin{pmatrix} \Phi_b(x) & 0 \\ \frac{x}{1-x}\Phi_{b-1}(x) & \Phi_b(x) \end{pmatrix}}_{M_{b, x}(x)},
\]
with \(\det M_b(x, y) = \Phi_b(x)^2 \Phi_b(y)^2\).

This factorization extends naturally to \(d \ge 2\) cubical grids. Let \(S_j(\mathbf{p})\) be the cumulative sum of codimension-\(1\) face colours orthogonal to axis \(x_j\), and let \(A = (A_{kj}) \in M_d(R)\) be a zero-diagonal coupling matrix specifying the colour \(C_k = \sum_{j=1}^d A_{kj} S_j^{(k-1)}\) of new \(x_k\)-hyperplanes in pass \(k\). The \(d\)-pass subdivision updates \(\widehat{\mathbf{S}}(\mathbf{x})\) by
\[
\widehat{\mathbf{S}'}(x_1, \dots, x_d) = M_{b, x_d}(x_d) \cdots M_{b, x_1}(x_1)\,\widehat{\mathbf{S}}(x_1^b, \dots, x_d^b),
\qquad
M_{b, x_k}(x_k) = \Phi_b(x_k) I_d + \frac{x_k}{1 - x_k}\Phi_{b-1}(x_k)\,\mathbf{e}_k \mathbf{a}_k^T,
\]
where \(\mathbf{a}_k^T\) is the \(k\)-th row of \(A\) and \(\det M_b^{(d)}(\mathbf{x}) = \prod_{k=1}^d \Phi_b(x_k)^d\).

### Action on the Prefix-Sum Jet via Radix-\(b\) Section Operators

In \(d = 2\), define the local jet coordinates \(P_{(a,c)}(p, q) := (X^a Y^c P)(p, q)\) and \(R_{(a,c)}(p, q) := (X^a Y^c R)(p, q)\). Applying the standard univariate radix-\(b\) section (Cartier) operator \(\Lambda_{b, f_0}(\sum_n a_n y^n) = \sum_n a_{bn+f_0} y^n\) (as studied by Bostan–Christol–Dumas and Rowland–Yassawi) to \(G(bk+f) = \binom{f}{s} F(k)\) (\(s \in \{0, 1\}\)) gives
\[
\Lambda_{b, f_0}\!\left(\left(\frac{y}{1-y}\right)^j \widehat{G}(y)\right) = \sum_{i=0}^j c_i(b, j, s, f_0) \left(\frac{y}{1-y}\right)^i \widehat{F}(y),
\]
where the integer coefficients \(c_i(b, j, s, f_0)\) come from expanding \(\Lambda_{b, f_0}(y^j \Phi_b(y)^j \sum_{f=0}^{b-1} \binom{f}{s} y^f)\) in the basis \(\{y^i (1-y)^{j-i}\}_{i=0}^j\), with leading coefficient \(c_j(b, j, 0, f_0) = b^j\). Applying this in both \(x\) and \(y\) yields exact integer linear transition rules from parent \((p, q)\) to child \((bp+e_0, bq+f_0)\):
- \(R'_{(a, c)}\) is a \(\mathbb{Z}\)-linear combination of \(R_{(i, j)}\), \(P_{(i+1, j)}\), and \(P_{(i, j)}\) for \(0 \le i \le a, 0 \le j \le c\), with unique highest-order term \(B b^{a+c} P_{(a+1, c)}\).
- \(P'_{(a, c)}\) is a \(\mathbb{Z}\)-linear combination of \(P_{(i, j)}\), \(R_{(i, j+1)}\), \(P_{(i+1, j+1)}\), \(P_{(i, j+1)}\), \(R_{(i, j)}\), and \(P_{(i+1, j)}\) for \(0 \le i \le a, 0 \le j \le c\), with highest-order terms \(B b^{a+c} R_{(a, c+1)}\) and \(B^2 b^{a+c} P_{(a+1, c+1)}\).

---

## Core Structural Hypotheses, Verified Invariants, and Regime Anomalies

### 1. Exact Jet-Truncation Law and Three-Way Automaticity Trichotomy over Finite Local Rings

**Hypothesis.** Let \((R, \mathfrak{m})\) be any finite commutative local ring with residue characteristic \(p\) and ring characteristic \(\operatorname{char}(R) = p^s\) (\(s \ge 1\)). Because the ray-crossing recurrence has integer coefficients, its evolution depends only on the \(\mathbb{Z}/p^s\mathbb{Z}\)-module structure of \(R\), and falls into a sharp three-way trichotomy:

1. **Divisible base (\(p \mid b\), i.e., \(b \in \mathfrak{m}\)):** Propagating \(p\)-adic precision requirements backwards from \((P_{(0,0)}, R_{(0,0)}) \pmod{p^s}\) via \(r(u) \ge r(v) - v_p(\text{coeff}(v' \leftarrow u))\) terminates in a finite minimal closed graded jet \(\mathcal{J}(b, p^s)\). Because stepping \((a, c) \to (a+1, c)\) via \(c_a(b, a, 0, e_0) = b^a\) incurs a \(p\)-adic valuation cost of \(a \cdot v_p(b)\) (and \(c \cdot v_p(b)\) in \(y\)), the jet support is predicted to obey the quadratic threshold
   \[
   \left(\binom{a}{2} + \binom{c}{2}\right) v_p(b) < s.
   \]
   Consequently, the maximum prefix-sum order grows sublinearly as \(\Theta(\sqrt{s / v_p(b)})\), the variable count grows as \(\Theta(s / v_p(b))\), and the cell-colour array and limiting bubble set in \([0, 1]^2\) are Salon \(b\)-automatic for every \(s \ge 1\).
2. **Degenerate coprime base (\(p \mid (b-1)\), i.e., \(B \in \mathfrak{m}\)):** Let \(r = v_p(b-1) \ge 1\). Modulo \(p^r\), \(B \equiv 0\) eliminates \(X\) and \(Y\), collapsing the operator to the purely local \(SL_2(\mathbb{Z}/p^r\mathbb{Z})\) shear cocycle
   \[
   \begin{pmatrix} P' \\ R' \end{pmatrix} \equiv \begin{pmatrix} 1 + ef & f \\ e & 1 \end{pmatrix} \begin{pmatrix} P \\ R \end{pmatrix} \pmod{p^r}.
   \]
   For \(s > r\), every increase in total jet order \(a + c\) by \(\Delta\) carries a factor of \(B^\Delta\) (valuation \(\Delta r\)), while order-preserving terms have unit coefficients \(b^a \equiv 1 \pmod p\). Hence all jet orders \(a + c \ge \lceil s / r \rceil\) decouple identically modulo \(p^s\), making the configuration Salon \(b\)-automatic for every \(s \ge 1\). On the framed square, \((P, R) = (1, 1) \not\equiv (0, 0) \pmod p\) never enters the isolated fixed point \((0, 0)\) of \(SL_2(\mathbb{F}_p)\), so bubbles remain impossible for all \(s \ge 1\) and in the profinite limit over \(\mathbb{Z}_p\). Under arbitrary nonzero-top-edge starting pictures (\(h(p, 0) \not\equiv 0 \pmod p\)), finite-depth \(Y\)-induction yields a **sharp bubble-exclusion strip**: no cell in rows \(0 \le q < \lceil s / r \rceil\) can be a bubble modulo \(p^s\), whereas bubbles exist starting at row \(q = \lceil s / r \rceil\), and in the profinite limit \(s \to \infty\) the exclusion strip covers all finite rows \(q \ge 0\), restoring the full arbitrary-boundary no-bubble theorem over \(\mathbb{Z}_p\).
3. **Coprime non-degenerate base (\(p \nmid b(b-1)\)):** Both \(b\) and \(b - 1\) are units in \(R\). The ambient jet operator never truncates, matching the unbounded \(Y\)-induction of the baseline no-bubble theorem and breaking the Frobenius collapse \((1 - x)^p \equiv 1 - x^p \pmod p\) behind Christol–Salon–Denef–Lipshitz automaticity.

**Provenance and Verified Evidence.** Salon's equivalence between finite \(b\)-kernels and \(b\)-automaticity is established prior art. Backward valuation propagation on the exact integer jet transitions directly verifies the quadratic support table for \(b = 2, p = 2\) (\(s = 1..5\), giving \(6, 13, 15, 22, 26\) variables with \(\max(a+c) = 2, 3, 4, 4, 5\)) and \(b = 3, p = 3\) (\(s = 1..3\), giving the identical \(6, 13, 15\) variable supports), as well as the exact linear truncation order \(\lceil s/r \rceil - 1\) for \((b, p, s) = (3, 2, 1..3)\), \((4, 3, 2)\), and \((5, 2, 2..3)\). For the boundary-exclusion strip in the \(p \mid (b-1)\) regime, direct grid simulation verifies minimal interior-zero bubble counterexamples with all-ones top and left frame at row \(q = 1\) for \((b, m) = (3, 2)\) (a \(2 \times 2\) grid with \(h(1, 1) = v(1, 1) = 1\)) and at row \(q = 2\) for \((b, m) = (3, 4)\) (a \(3 \times 3\) grid where the \(k = 1\) bubble at \((1, 1)\) is destroyed by the nonlocal \(2 Y T_e\) flux, while setting the order-\(<2\) jet to zero at \((2, 2)\) makes all \(1, 9, 81\) descendants quiet through level \(2\)).

**Limits and Potential Failure Modes.**
- *Non-truncation versus non-automaticity:* Infinite rank of the ambient jet when \(p \nmid b(b-1)\) does not by itself prove that the specific framed-square trajectory \((1, 1)\) is non-automatic; a hidden algebraic relation over \(\mathbb{F}_p(x, y)\) could still yield a finite \(b\)-kernel for that special initial condition.
- *Sub-leading valuation leaks:* The quadratic threshold \(\binom{a}{2} + \binom{c}{2}\) reflects the leading \(s = 0\) section coefficients \(b^j\). At larger \(s\) or composite \(b\), sub-leading terms \(c_i\) (\(i < j\)) or \(s = 1\) terms could occasionally carry lower \(p\)-adic valuation and widen the minimal closed jet slightly beyond the triangular-number bound.

---

### 2. Mixed-Characteristic Witt-Vector Carries as the Sole Mechanism for Non-Trivial Bubble Shares

**Hypothesis.** In the \(p \mid b\) regime, bubble shares strictly between \(0\) and \(1\)—such as \(17/40\) at \((b, m) = (2, 8)\)—are strictly a mixed-characteristic Witt-vector carry phenomenon requiring \(\operatorname{char}(R) = p^s\) with \(s\) large enough for additive carries to couple a higher-order parity-freezing jet coordinate into lower-order variables. Pure nilpotency of the maximal ideal \(\mathfrak{m}\) without additive carries cannot produce bubble shares less than \(1\).

**Machinery and Verified Evidence.** Comparing equal-characteristic and mixed-characteristic rings of size \(8\) at \(b = 2\) isolates the mechanism cleanly:
- **Equal-characteristic nilpotent rings \(\mathbb{F}_2[\varepsilon]/(\varepsilon^k)\) (\(\operatorname{char} = 2\), pure nilpotency):** Here \(b = 2 = 0\) in \(R\), so there are no Witt-vector carries between \(\varepsilon^j\)-layers and the operator decouples into \(k\) copies of the \((2, \mathbb{F}_2)\) operator on its \(6\)-bit closed jet \(\{P_{(0,0)}, P_{(0,1)}, P_{(1,0)}, P_{(1,1)}, R_{(0,0)}, R_{(0,1)}\}\). Exhaustive matrix-semigroup search over \(M_6(\mathbb{F}_2)\) finds an explicit length-\(7\) child word
  \[
  w = (0,0),\,(0,1),\,(0,0),\,(1,1),\,(0,1),\,(0,1),\,(1,1)
  \]
  whose \(6 \times 6\) transition-matrix product is identically the zero matrix. By Borel–Cantelli, every starting picture over any characteristic-\(2\) ring (including \(\mathbb{F}_2[\varepsilon]/(\varepsilon^k)\)) has **bubble share strictly \(1\)**.
- **Mixed-characteristic ring \(\mathbb{Z}/8\mathbb{Z}\) (\(\operatorname{char} = 8\), Witt-vector carries):** Additive carries couple \(P_{(2,2)} = X^2 Y^2 P\) into \(P'_{(1,1)} \pmod 8\) with coefficient \(4\), expanding the minimal closed jet \(\mathcal{J}(2, 8)\) to \(15\) variables (\(34\) bits): \(6\) variables mod \(8\), \(7\) variables mod \(4\), and \(2\) variables mod \(2\) (\(R_{(1,2)}\) and \(P_{(2,2)}\)). Because any variable entering a closed-jet coordinate with an odd coefficient must itself belong to the closed jet, the mod-\(2\) reduction of \(\mathcal{J}(2, 8)\) is an exact closed \(15\)-bit linear automaton over \(\mathbb{F}_2\).
  - Exhaustive BFS from the framed initial state \(s_0\) (\(P_{(0,0)} = R_{(0,0)} = 1\), all higher sums \(0\)) visits exactly **510 reachable states** partitioned into one \(484\)-state transient strongly connected component, \(24\) transient singletons, and two absorbing singletons: the all-zero state \(0\) and the pure trap state \(e_{P(2,2)}\) (where all \(14\) lower-order variables are even and \(P'_{(2,2)} \equiv P_{(2,2)} \equiv 1 \pmod 2\) across all four children).
  - Solving the resulting \(510 \times 510\) linear system over \(\mathbb{Q}\) gives the exact hitting probabilities \(\mathbb{P}(\text{hit } 0 \bmod 2) = 17/40\) and \(\mathbb{P}(\text{hit } e_{P(2,2)} \bmod 2) = 23/40\). (Single-edge frames \((1, 0)\) and \((0, 1)\) each yield \(510\) reachable states and exact hitting probability \(2/5\).)
  - Global reverse-BFS on the entire mod-\(2\) spaces of \(m = 2\) (\(64/64\) states reach \(0\), with full \(6/6\) observability rank) and \(m = 4\) (\(8{,}192/8{,}192\) states reach \(0\)) proves that **every** state in the full \(m = 4\) jet space bubbles with probability \(1\). Dividing an all-even \(m = 8\) jet by \(2\) lands in the \(m = 4\) jet space, rigorously proving \(\beta(2, 8) \ge 17/40\) and explaining the empirical observation in `co-scientist-brief.md` that \(X^2 Y^2 P \pmod 2\) decides cell fates.

**Limits and Potential Failure Modes.**
- *Remaining algebraic step for \(\beta(2, 8) \le 17/40\):* While \(\beta(2, 8) \ge 17/40\) is proven algebraically and the pure trap state \(e_{P(2,2)}\) itself produces a visible line \(P_{(0,0)} \equiv 4 \pmod 8\) at depth \(2\), a self-contained algebraic proof that *no* state in the trapped coset \(2\mathcal{J}(2, 8) + e_{P(2,2)}\) is an unobservable bubble state requires completing the \(2\)-torsion observability check of the \(15\)-variable \(\mathbb{Z}/8\mathbb{Z}\)-module (which reached \(\mathbb{F}_2\)-rank \(12/15\) at depth \(4\)) or passing to its minimal observable quotient. Until then, the upper bound \(\beta(2, 8) \le 17/40\) rests on the exhaustive computation cited in `co-scientist-brief.md`.

---

### 3. Iterated Mod-\(p\) Halving Cascade, Rationality of Prime-Power Shares, and Profinite Haar Measure

**Hypothesis.** For every prime power \(m = p^k\) with \(p \mid b\), the exact bubble share \(\beta(b, p^k)\) is a **rational number** equal to the absorption probability of a finite Markov chain on \(\mathcal{J}(b, p^k)\) with transition weights \(b^{-2}\). Bubble formation proceeds through an iterated mod-\(p\) halving cascade: a cell must avoid all mod-\(p\) traps in the mod-\(p\) quotient of \(\mathcal{J}(b, p^k)\), hit the all-zero-mod-\(p\) subspace, divide by \(p\) to enter \(\mathcal{J}(b, p^{k-1})\), and repeat down to the globally absorbing base levels. Once \(k\) exceeds the trap-onset threshold \(k_0(b, p)\) (with \(k_0(2, 2) = 3\)), we conjecture that each additional halving layer multiplies the survival probability by a factor uniformly bounded above by a constant \(c < 1\), yielding exponential decay \(\beta(b, p^k) = O(c^k)\) and **zero normalized Haar measure** \(\beta(b, \mathbb{Z}_p) = \lim_{k \to \infty} \beta(b, p^k) = 0\) for the profinite bubble set in \(\mathbb{Z}_p^2\).

**Provenance and Evidence.** Identifying the nested limit \(\lim_{k \to \infty} \beta(b, p^k)\) with the normalized 2D Haar measure on \(\mathbb{Z}_p^2\) via the Monna map follows established \(p\)-adic measure theory (Anashin 2023). Strict rationality of \(\beta(b, p^k)\) for every \(k \ge 1\) follows directly from Hypothesis 1. For \(b = 2\), the known values \(\beta(2, 2) = 1\), \(\beta(2, 4) = 1\), \(\beta(2, 8) = 17/40 = 0.425\), and \(\beta(2, 16) \approx 0.2138787\) give a ratio \(\beta(2, 16)/\beta(2, 8) \approx 0.503244\). Under the halving cascade, a cell in \(\mathcal{J}(2, 16)\) (\(22\) variables, \(56\) bits) must first survive its \(22\)-bit mod-\(2\) quotient (which projects onto the \(15\)-bit \(m = 8\) quotient) and then, after dividing by \(2\), survive the \(m = 8\) parity trap a second time—naturally producing a near-halving factor.

**Limits and Potential Failure Modes.**
- *Possibility of positive profinite Haar measure:* Exponential decay to \(\beta(b, \mathbb{Z}_p) = 0\) fails if the conditional distribution of halved states entering \(\mathcal{J}(b, p^{k-1})\) concentrates progressively on \(0 \bmod p\) (or on high-survival states) as \(k \to \infty\), such that \(\prod_{k} (\beta(b, p^{k+1}) / \beta(b, p^k)) > 0\). Computing the exact rational fraction for \((2, 16)\) and the hitting-probability spectrum over halved states in \(\mathbb{F}_2^{15}\) provides a direct falsifiable test.

---

### 4. Spectral Dimension of the Undecided Fractal Boundary

**Hypothesis.** Whenever \(p \mid b\) and \(0 < \beta(b, p^k) < 1\), the unit square partitions into three \(b\)-automatic regions: an open bubble set of measure \(\beta\), a trapped active set of measure \(1 - \beta\) (which has full Hausdorff dimension \(2\)), and a measure-zero closed fractal boundary \(\partial_{\text{trans}}(b, p^k)\) of points whose base-\(b\) cell trajectories remain forever inside the transient strongly connected components of the minimal jet automaton. By Theorem A of Gorman and Schulz (2022) on closed \(b\)-automatic subsets of \([0, 1]^d\), the Hausdorff and box-counting dimensions of \(\partial_{\text{trans}}(b, p^k)\) coincide and equal \(\log_b \rho(b, p^k)\), where \(\rho(b, p^k)\) is the Perron–Frobenius spectral radius of the transient adjacency matrix. We conjecture that \(\dim_H(\partial_{\text{trans}}(b, p^k))\) is monotone non-decreasing in \(k\) and approaches \(2\) as \(k \to \infty\).

**Verified Invariant.** For the \(508\)-state transient block of the \((2, 8)\) mod-\(2\) quotient automaton (dominated by its \(484\)-state strongly connected component), the top three eigenvalues by modulus are \(\rho_8 \approx 3.8493769207\), \(\lambda_2 \approx 2.93487859\), and \(\lambda_3 \approx 2.73205081\), yielding the exact spectral dimension of the mod-\(2\) undecided boundary:
\[
\dim_H(\partial_{\text{trans}}^{\bmod 2}(2, 8)) = \dim_B(\partial_{\text{trans}}^{\bmod 2}(2, 8)) = \log_2 \rho_8 \approx 1.9446249429.
\]

**Limits and Potential Failure Modes.**
- *Multi-stage transient dominance:* A point that enters \(0 \bmod 2\) at a finite level halves into \(\mathcal{J}(2, 4)\) and could still remain forever in the transient graph of \(\mathcal{J}(2, 4)\) or \(\mathcal{J}(2, 2)\). Thus the full undecided boundary of \((2, 8)\) has Hausdorff dimension \(\max(\log_2 \rho_8, \log_2 \rho_4, \log_2 \rho_2)\); confirming that \(\rho_8\) dominates requires computing \(\rho_4\) (on the \(3{,}502\)-state transient block of \(\mathcal{J}(2, 4)\)) and \(\rho_2\) (on the \(34\)-state transient block of \(\mathcal{J}(2, 2)\), which should also match the dominant root of the rational generating function for Conant's gasket regions, OEIS A328078).

---

### 5. Higher-Dimensional (\(d \ge 3\)) Cubical Generalizations and the \((d-1)\)-Divisibility Obstruction

**Hypothesis.** In \(d \ge 3\), the unique 2D coupling matrix \(A = \begin{pmatrix} 0 & 1 \\ 1 & 0 \end{pmatrix}\) bifurcates into two canonical rules—**Model A** (all-crossings hyperplane rule, \(A = J_d - I_d\), \(C_k = \sum_{j \ne k} S_j^{(k-1)}\)) and **Model B** (cyclic ray-crossing rule, \(A_{k, k+1 \bmod d} = 1\), \(C_k = S_{k+1}^{(k-1)}\))—which exhibit a sharp structural split in the coprime regime \(L \mid m\), \(L \nmid b(b-1)\):

1. **Exact \((d-1)\)-dichotomy for Model A (\(A = J_d - I_d\)):**
   - **Complete-bubble collapse when \(L \mid (d-1)\):** Since \(\det(J_d - I_d) = (-1)^{d-1}(d-1)\) [cite: 427], the vector \((1, \dots, 1)^T\) lies in \(\ker A\) modulo \(L\) whenever \(L \mid (d-1)\). On the framed \(d\)-cube, every pass computes \(C_k \equiv d - 1 \equiv 0 \pmod L\) and leaves \(\mathbf{S} \equiv (1, \dots, 1)\), so **the entire framed \(d\)-cube is a bubble (bubble share \(= 1\))** even in the coprime non-degenerate regime. The smallest explicit coprime non-degenerate counterexample is **\(d = 4, b = 2, m = 3\)** (\(L = 3 \nmid 2\), \(3 \mid (4-1)\)), and the smallest \(L \mid (b-1)\) counterexample is **\(d = 3, b = 3, m = 2\)** (verified computationally through level \(3\) to have quiet-cell fraction \(1.0\)).
   - **No-bubble theorem when \(L \nmid b(b-1)(d-1)\):** Differencing \(C_1' = \sum_{j=2}^d S_j'\) in \(e_{d-1}\) cancels all mixed nonlocal terms \(X_1, \dots, X_{d-1}\), leaving \(\Delta_{e_{d-1}} C_1' = (C_{d-1} + B X_d C_{d-1}) + e_d C_{d-1}\), while \(\Delta_{e_{d-2}} \cdots \Delta_{e_1} C_{d-1} = C_1\). Inducting on \(X_d^j\) forces \(C_1 = \dots = C_{d-1} = 0\) on the boundary hyperplane \(x_d = 0\); descending dimension by dimension to the edge \(x_2 = \dots = x_d = 0\) forces \(d - 1 \equiv 0 \pmod L\), a contradiction. Consistent with this proof, 3D simulations of Model A for \((b, m) = (2, 3)\) and \((2, 5)\) through level \(5\) show no quiet cell surviving two consecutive levels. Under arbitrary boundaries in \(d \ge 3\), individual nonzero faces \(f_j \not\equiv 0 \pmod L\) no longer suffice; the obstruction requires \(\sum_{j=2}^d f_j(p_1, 0, \dots, 0) \not\equiv 0 \pmod L\).
2. **Unconditional persistence for Model B (cyclic \(A\)):** Because \(\det A = (-1)^{d-1} = \pm 1\) is always a unit, inducting on \(X_d^j\) through \(S_d' = S_d + B X_d S_1' + e_d S_1'\) and stepping through \(k = 2, \dots, d-1\) via \(\Delta_{e_k} S_k' = S_{k+1}\) preserves the arbitrary-boundary no-bubble theorem for every \(d \ge 2\) and every \(L \nmid b(b-1)\) whenever the \(x_d = 0\) face is nonzero mod \(L\).

---

## Summary of Falsifiable Tests and Computable Invariants

| Hypothesis / Regime | Concrete Computable Test or Invariant | Predicted Outcome | Falsification Criterion |
|---|---|---|---|
| **H1:** Quadratic cost law (\(v_p(b) = 2\)) | Compute minimal closed jet \(\mathcal{J}(4, 2^s)\) for \(s = 1..6\) | \(P_{(2,2)}\) first enters at \(s = 5\) (\(m = 32\)), delaying \(\beta < 1\) from \(m = 8\) to \(m = 32\) | \(P_{(2,2)}\) enters at \(s \le 4\) or \(\beta(4, 16) < 1\) |
| **H2:** Base-3 Witt-vector carry onset | Compute \(\beta(3, 3)\), \(\beta(3, 9)\), and the \(15\)-variable mod-\(3\) quotient of \(\mathcal{J}(3, 27)\) | \(\beta(3, 3) = \beta(3, 9) = 1\), with an abrupt drop \(\beta(3, 27) < 1\) via a frozen \(P_{(2,2)} \pmod 3\) invariant | \(\beta(3, 27) = 1\) or \(\beta(3, 9) < 1\) |
| **H2:** Twisted Galois-ring frame \(GR(8, 2)\) | Joint evolution of \((1, 0)\) and \((0, 1)\) in the \(510\)-state mod-\(2\) quotient of \(\mathcal{J}(2, 8)\) | Exact rational bubble share strictly less than \(17/40\) and at most \(2/5\) | Bubble share equals \(17/40\) or exceeds \(2/5\) |
| **H2:** Complete \((2, 8)\) upper bound | Compute \(2\)-torsion observability of \(\mathcal{J}(2, 8)\) beyond depth \(4\) (or minimal quotient over \(\mathbb{Z}/8\mathbb{Z}\)) | Trivial intersection between the bubble submodule and \(2\mathcal{J}(2, 8) + e_{P(2,2)}\) | Nonzero bubble state found in \(2\mathcal{J}(2, 8) + e_{P(2,2)}\) |
| **H3:** Exact \((2, 16)\) rational share & profinite decay | Solve the \(22\)-bit mod-\(2\) quotient of \(\mathcal{J}(2, 16)\) coupled to halved \(m = 8\) states | Exact rational fraction matching \(0.2138787\dots\); uniform survival factor \(c < 1\) over halved states | Halved-state survival approaches \(1\) as \(k\) grows (positive Haar measure) |
| **H4:** Multi-stage spectral boundary dimension | Compute Perron–Frobenius radii \(\rho_2\) (\(34\)-state) and \(\rho_4\) (\(3{,}502\)-state) | \(\log_2 \rho_2 \le \log_2 \rho_4 \le \log_2 \rho_8 \approx 1.9446249429\); \(\rho_2\) matches OEIS A328078 | \(\rho_4 > \rho_8\) or \(\rho_2 > \rho_8\) |
| **H5:** 4D Model A coprime counterexample | Direct 4D simulation of Model A at \((d, b, m) = (4, 2, 3)\) and Model B at \((4, 2, 3)\) | Model A has bubble share \(1\); Model B has bubble share \(0\) | Any non-bubble cell in 4D Model A at \((2, 3)\), or any bubble in Model B |

## Evidence and Assessment

## Key Strengths

* **Verified Factored $b$-Mahler Representation and Exact Integer Jet Lift:** The core algebraic formulation—encoding the sequential two-pass planar recurrence as a product of two triangular univariate $b$-Mahler matrices $M_b(x,y) = M_{b,y}(y) M_{b,x}(x)$ with $\det M_b(x,y) = \Phi_b(x)^2 \Phi_b(y)^2$ and extending it to $d \ge 2$ cubical grids via $M_{b,x_k}(x_k) = \Phi_b(x_k) I_d + \frac{x_k}{1-x_k}\Phi_{b-1}(x_k)\mathbf{e}_k\mathbf{a}_k^T$—was independently verified symbolically and on finite grids with zero mismatches. Applying radix-$b$ Cartier/section operators $\Lambda_{b, f_0}$ yields exact integer linear transition rules on the prefix-sum jet $(P_{(a,c)}, R_{(a,c)})$ whose leading upward-coupling coefficients $B b^{a+c}$ and $B^2 b^{a+c}$ were independently confirmed across $b \in \{2, 3, 4\}$.
* **Unifying Three-Way $p$-Adic Valuation Trichotomy:** Lifting the recurrence to prefix-sum jets organizes all parameter regimes under a single valuation mechanism governed by whether $p \mid b$, $p \mid (b-1)$, or $p \nmid b(b-1)$. Independent backward valuation propagation confirms finite jet termination for $p \mid b$ (reproducing variable counts $6, 13, 15, 22, 26$ for $(b,p) = (2,2), s = 1..5$; $6, 13, 15$ for $(3,3), s = 1..3$; and $6, 6, 13, 13, 15, 15$ for $(4,2), s = 1..6$, with $P_{(2,2)}$ entering at $s = 5$), linear decoupling at $a+c \ge \lceil s/r \rceil$ for $p \mid (b-1)$ (verified across $(3,2,1..3)$, $(4,3,2)$, and $(5,2,2..3)$), and non-truncation of the ambient jet when $p \nmid b(b-1)$.
* **Sharp Bubble-Exclusion Strip in the Degenerate Coprime Regime ($p \mid (b-1)$):** In the $p \mid (b-1)$ regime (where the baseline arbitrary-boundary proof breaks down), finite-depth $Y$-induction rigorously establishes the exact exclusion strip $0 \le q < \lceil s/r \rceil$ for arbitrary nonzero-top-edge starting pictures, its restoration over $\mathbb{Z}_p$ as $s \to \infty$, and the existence of interior-zero bubbles starting at $q = \lceil s/r \rceil$. Independent grid simulations confirm the minimal counterexamples at $(1,1)$ for $(3,2)$ and at $(2,2)$ for $(3,4)$ (where $(1,1)$ is destroyed by the $2YT_e$ flux).
* **Mechanistic Explanation and Verified Lower Bound for $(b, m) = (2, 8)$:** Independent computations confirm the core $(2, 8)$ artifacts: the length-$7$ zero-matrix word in $M_6(\mathbb{F}_2)$ proving $\beta = 1$ in characteristic $2$; the $15$-variable closed jet $\mathcal{J}(2, 8)$ with coefficient $4$ on $P_{(2,2)}$ in $P'_{(1,1)}$; the $510$-state reachable mod-$2$ quotient automaton (one $484$-state SCC, $24$ transient singletons, and two absorbing singletons $\{0\}$ and $\{e_{P(2,2)}\}$) yielding $\mathbb{P}(\text{hit } 0 \bmod 2) = 17/40$ for $(1,1)$ and $2/5$ for single-edge frames $(1,0)$ and $(0,1)$; global absorption of $\mathcal{J}(2, 2)$ ($64/64$ states) and $\mathcal{J}(2, 4)$ ($8{,}192/8{,}192$ states) proving $\beta(2, 8) \ge 17/40$; and depth-$2$ visibility $P_{(0,0)} \equiv 4 \pmod 8$ from $e_{P(2,2)}$.
* **Genuine Structural Novelty in Higher Dimensions ($d \ge 3$):** Bifurcating the 2D coupling matrix into Model A ($A = J_d - I_d$) and Model B (cyclic $A$) uncovers a nontrivial $(d-1)$-divisibility obstruction in $d \ge 3$. Both the algebraic differencing identities ($\Delta_{e_{d-1}} C_1' = (C_{d-1} + B X_d C_{d-1}) + e_d C_{d-1}$, $\Delta_{e_{d-2}} \cdots \Delta_{e_1} C_{d-1} = C_1$) and the full no-bubble theorems—for Model A when $L \nmid b(b-1)(d-1)$ with boundary sum $\sum_{j=2}^d f_j(p_1, 0, \dots, 0) \not\equiv 0 \pmod L$, and unconditionally for Model B when $L \nmid b(b-1)$—were independently verified symbolically for $d = 3, 4, 5$. Direct 3D and 4D simulations confirm the sharp dichotomy at $(d, b, m) = (4, 2, 3)$ (quiet-cell fraction $1.0$ for Model A; no 2-level surviving quiet cells for Model B) and the $(3, 3, 2)$ collapse.
* **Clear Epistemic Separation:** The proposal explicitly distinguishes prior literature (Salon, Christol–Salon–Denef–Lipshitz, Bostan–Christol–Dumas, Rowland–Yassawi, Block Gorman–Schulz, Anashin), verified finite-level computations, and open conjectures, and candidly flags several of its own open gaps (such as ambient non-truncation vs. trajectory non-automaticity and the unfinished $(2, 8)$ algebraic upper bound).

---

## Prioritized Issues

### Critical Issues
No critical flaws found.

### Major Issues

1. **Direct Falsification of the Base-$3$ and Base-$4$ Onset Predictions and Overgeneralized $P_{(2,2)}$ Trap Mechanism (Hypotheses 1 & 2; Summary Table Rows 1–2)**
   * The conceptual architecture diagram and Hypotheses 1–2 treat $p \mid b$, $s \ge 3$, and the entry of $P_{(2,2)}$ into $\mathcal{J}(b, p^s)$ as a general trigger for parity-freezing traps and $\beta(b, p^s) < 1$, specifically predicting $\beta(3, 27) < 1$ via a frozen $P_{(2,2)} \pmod 3$ invariant (with explicit falsification criterion $\beta(3, 27) = 1$) and $\beta(4, 32) < 1$ when $P_{(2,2)}$ enters $\mathcal{J}(4, 2^s)$ at $s = 5$.
   * Independent construction of the exact integer jet transitions falsifies both predictions:
     * For $(3, 27)$, $P'_{(2,2)} \pmod 3$ does not contain $P_{(2,2)}$ at all; BFS on the $15$-variable mod-$3$ quotient visits $755$ reachable states with $\{0\}$ as the sole terminal SCC. The explicit length-$5$ word $w_3 = (0,0),(1,2),(0,2),(1,0),(0,0)$ has an identically zero $15 \times 15$ product over $\mathbb{F}_3$, and $w_3^3$ annihilates every coordinate of $\mathcal{J}(3, 27)$ identically, proving **$\beta(3, 27) = 1$**.
     * For $(4, 32)$, $P'_{(2,2)} \pmod 2$ does not depend on $P_{(2,2)}$; the explicit length-$3$ word $w_4 = (0,1),(3,1),(0,0)$ has an identically zero $15 \times 15$ product over $\mathbb{F}_2$, and $w_4^5$ annihilates $\mathcal{J}(4, 32)$ identically, proving **$\beta(4, 32) = 1$**. (Furthermore, Table Row 1's falsification criterion omits testing $\beta(4, 32) < 1$.)
   * The frozen $P_{(2,2)} \pmod 2$ trap at $(2, 8)$ is therefore specific to $b = 2$ rather than a universal consequence of $s \ge 3$ or of $P_{(2,2)}$ entering $\mathcal{J}(b, p^s)$.

2. **Contradiction of the Spectral Dimension Growth Conjecture and Mischaracterization of $\rho_8$ (Hypothesis 4; Summary Table Row 6)**
   * Hypothesis 4 presents $\rho_8 \approx 3.8493769207$ ($\log_2 \rho_8 \approx 1.9446249429$) as a $(2, 8)$ spectral invariant whose dominance over uncomputed $\rho_2$ and $\rho_4$ must be checked, and conjectures that $\dim_H(\partial_{\text{trans}}(b, p^k))$ is monotone non-decreasing in $k$ and approaches $2$ as $k \to \infty$.
   * Independent computation of exact minimal closed jets $\mathcal{J}(2, 2^s)$ for $s = 1, \dots, 8$ ($m = 2, \dots, 256$) shows that $\rho_2 = \rho_4 = \rho_8 = 3.8493769207\dots$ identically (even $\lambda_3 = 1 + \sqrt{3} \approx 2.73205081$ is already the second eigenvalue of $\mathcal{J}(2, 2)$). For every $s \in \{3, \dots, 8\}$, the transient states of the mod-$2$ quotient split into states projecting to nonzero states of $\mathcal{J}(2, 2)$—whose trajectories project bijectively onto $\text{trans}(\mathcal{J}(2, 2))$, algebraically forcing their spectral radius to equal $\rho_2$—and states projecting to $0 \in \mathcal{J}(2, 2)$, whose spectral radius is exactly $2.0$ ($\log_2 2 = 1 < 1.9446249429$). The full mod-$2$ state spaces for $s = 1, 2, 3$ ($64$, $8{,}192$, $32{,}768$ states) yield the same $\rho_2$. Thus $\dim_H(\partial_{\text{trans}}(2, 2^k))$ under the proposal's multi-stage formula is strictly flat at $\log_2 \rho_2 \approx 1.9446249429$ through $k = 8$, contradicting the conjectured convergence toward $2$.

3. **Unproved Upper Bound $\beta(2, 8) \le 17/40$, Stalled $2$-Torsion Observability Test, and Unproved Necessity of the Halving Cascade (Hypotheses 2 & 3; Summary Table Row 4)**
   * The algebraic argument in Hypothesis 2 proves only $\beta(2, 8) \ge 17/40$ and relies on the external computation in `co-scientist-brief.md` for $\beta(2, 8) \le 17/40$.
   * Table Row 4 proposes closing this gap by computing $2$-torsion observability of $\mathcal{J}(2, 8)$ beyond depth $4$ (noting rank $12/15$ at depth $4$). Direct computation of the exact $\mathbb{F}_2$-linear observability matrix on the $15$-dimensional $2$-torsion submodule shows ranks $2, 5, 10, 12, 12$ at depths $0, 1, 2, 3, 4$: the rank **permanently stabilizes at depth $3$** with a $3$-dimensional unobservable $2$-torsion kernel spanned by $\{2P_{(2,0)} + 2R_{(1,0)},\; 2P_{(2,1)} + 2R_{(1,1)},\; e_{P(2,2)} + e_{R(1,2)}\}$. Extending $2$-torsion observability past depth $4$ cannot close the gap; excluding bubbles in $2\mathcal{J}(2, 8) + e_{P(2,2)}$ requires observability over the full $\mathbb{Z}/8\mathbb{Z}$-module.
   * For the same reason, Hypothesis 3's claim that a bubbling cell in $\mathcal{J}(b, p^k)$ *must* avoid mod-$p$ traps and hit $0 \bmod p$ is unproved: backward precision propagation does not minimize observability, so nonzero mod-$p$ states are not automatically excluded as unobservable bubbles.

4. **Falsification of the Uniform Halved-State Survival Bound ($c < 1$) and Mis-Specified/Intractable Halving-Cascade Scaling (Hypothesis 3; Summary Table Row 5)**
   * Hypothesis 3 predicts a uniform survival factor $c < 1$ over halved states entering $\mathcal{J}(b, p^{k-1})$. Exact linear-system solution over all $2^{15} = 32{,}768$ states of $\mathcal{J}(2, 8) \pmod 2$ falsifies this pointwise claim: **$128$ states** (a $7$-dimensional subspace) have survival probability identically **$1.0$**, and in $200{,}000$ simulated $(2, 16)$ trajectories, **$4.16\%$ of actual halved states** land in this $p = 1.0$ subspace.
   * The test specification in Table Row 5 ("solve the $22$-bit mod-$2$ quotient of $\mathcal{J}(2, 16)$ coupled to halved $m = 8$ states") is technically incomplete: the $22$-bit mod-$2$ quotient ($1{,}282$ reachable states) does not determine the halved state in $\mathbb{F}_2^{15}$ because of additive carries. Determining the halved state requires the **$37$-bit** closed quotient $(\mathcal{J}(2, 8) \bmod 4,\; \mathcal{J}(2, 16) \setminus \mathcal{J}(2, 8) \bmod 2)$, which has **$117{,}784$ reachable states** ($115{,}372$ transient), requiring multi-modular sparse $\mathbb{Q}$-linear algebra for an exact rational solution.
   * Extending one layer further to $(2, 32)$ ($k = 5$, $63$ bits) exceeds $100{,}000$ states before depth $9$ ($\sim 10^7\text{--}10^8$ total states, growing $\sim 200\times$ per layer), making exact verification of the conjectured exponential decay $\beta(b, p^k) = O(c^k)$ (currently extrapolated from two nontrivial points, $k = 3, 4$) computationally intractable for $k \ge 5$.

5. **Conflation of $\lim_{k \to \infty} \beta(b, p^k)$ with the $\mathbb{Z}_p$-Bubble Set and Overstated Monna-Map Scope (Hypothesis 3)**
   * Hypothesis 3 equates $\lim_{k \to \infty} \beta(b, p^k) = \lambda(\bigcap_{k=1}^\infty U_k)$ with the Haar measure of the profinite bubble set over $\mathbb{Z}_p$. However, on the framed square all cell colours at every finite level lie in $\mathbb{Z} \hookrightarrow \mathbb{Z}_p$; since $\mathbb{Z} \hookrightarrow \mathbb{Z}_p$ is injective, any finite-level $\mathbb{Z}_p$-bubble would have all descendant colours $0 \in \mathbb{Z}$, hence $0 \pmod L$ for any prime $L \nmid b$, which is impossible by the baseline no-bubble theorem. Thus the union of finite-level $\mathbb{Z}_p$-bubble cells is identically $\emptyset$ (trivially measure $0$) regardless of whether $\lim_{k \to \infty} \beta(b, p^k) = 0$; the nested limit $\bigcap_k U_k$ instead measures points whose cells bubble mod $p^k$ at $k$-dependent depths $n_k \to \infty$.
   * Additionally, invoking Anashin (2023) to identify base-$b$ Lebesgue measure on $[0, 1]^2$ with Haar measure on $\mathbb{Z}_p^2$ via the base-$p$ Monna map holds only when $b = p^r$, not for general $b$ with $p \mid b$ (e.g., $b = 6, p = 2$, where base-$b$ cylinders correspond to $\mathbb{Z}_b^2 \cong \prod_{q \mid b} \mathbb{Z}_q^2$ rather than $\mathbb{Z}_p^2$).

6. **Overstated Complete-Bubble Collapse Condition for $d$-Dimensional Model A (Hypothesis 5)**
   * Hypothesis 5 asserts that in the coprime regime $L \mid m$, $L \nmid b(b-1)$, whenever $L \mid (d-1)$, the entire framed $d$-cube is a bubble (bubble share $= 1$).
   * While the *absence* of bubbles mod $L$ lifts to mod $m$, the *presence* of bubbles mod $L$ does not. Independent 4D Model A simulations from the framed initial state at $(d, b, m) = (4, 2, 6)$ and $(4, 2, 9)$ (both satisfying $L = 3 \mid m$, $L \nmid 2$, $3 \mid (4-1)$) give quiet-cell fractions $0/1$ at level $0$, $0/16$ at level $1$, and $25/256$ ($m = 6$) or $2/256$ ($m = 9$) at level $2$. Complete-bubble collapse requires $m \mid (d-1)$ (e.g., $m = L$), not merely $L \mid m$ and $L \mid (d-1)$.

7. **Over-Parameterized Ring-Theoretic Framing and Tautological $GR(8, 2)$ Falsification Criterion (Hypotheses 1 & 2; Summary Table Row 3)**
   * Because the ray-crossing recurrence is strictly $\mathbb{Z}$-linear and never uses ring multiplication, framing the dynamics around finite commutative local rings $(R, \mathfrak{m})$, "pure nilpotency of $\mathfrak{m}$", and "mixed-characteristic Witt-vector carries" attributes non-existent ring-theoretic structure to elementary additive group behavior: $\mathbb{F}_2[\varepsilon]/(\varepsilon^k)$ behaves like $(\mathbb{Z}/2\mathbb{Z})^k$ solely because its additive exponent is $2$, "Witt-vector carries" are ordinary base-$p$ additive carries in $\mathbb{Z}/p^s\mathbb{Z}$, and the Galois ring $GR(8, 2)$—which is never defined in the body text—evolves simply as two independent $\mathbb{Z}/8\mathbb{Z}$ coordinates in parallel.
   * Moreover, Table Row 3's falsification criterion for $GR(8, 2)$ ("Bubble share equals $17/40$ or exceeds $2/5$") is logically impossible to trigger: since each single-edge frame $(1, 0)$ and $(0, 1)$ individually has bubble share $2/5$, the joint bubble share of their parallel evolution is forced by elementary probability monotonicity to satisfy $\mathbb{P}(A \cap B) \le \mathbb{P}(A) = 2/5 < 17/40$.

---

### Minor Issues

1. **Untruncated Power-Series Identity Under Zero-Extension:** Extending level-$n$ grid functions by zero outside $\{0, \dots, b^n - 1\}^2$ makes $\widehat{F}(x, y)$ a polynomial, whereas multiplying by $\frac{x}{1-x}$ and $\frac{y}{1-y}$ in $M_b(x, y)$ generates nonzero infinite tails for $p \ge b^{n+1}$ or $q \ge b^{n+1}$. The stated Mahler identities in $2$ and $d$ dimensions therefore hold only modulo $(x^{b^{n+1}}, y^{b^{n+1}})$ (or $(x_1^{b^{n+1}}, \dots, x_d^{b^{n+1}})$), not as exact equalities in $R[[x, y]]$ for zero-extended polynomials. Causality prevents interior contamination.
2. **Asymmetry of the Quadratic Jet-Support Threshold for $R_{(a,c)}$:** The stated threshold $\left(\binom{a}{2} + \binom{c}{2}\right) v_p(b) < s$ is exact for $P_{(a,c)}$, but only an upper bound for $R_{(a,c)}$, which obeys the tighter asymmetric threshold $\left(\binom{a+1}{2} + \binom{c}{2}\right) v_p(b) < s$ (for example, $R_{(1,0)}$ is absent at $(b, p, s) = (2, 2, 1)$ and $R_{(2,0)}$ at $(2, 2, 2)$).
3. **Automaticity Terminology and Citation Imprecisions:**
   * *Salon vs. Büchi automaticity:* Salon's theorem characterizes static multidimensional sequences on $\mathbb{N}^2$, whereas the ray-crossing operator produces a level-indexed family of $b^n \times b^n$ grids (embedding into $\mathbb{N}^2$ depends on the unstated fixed-point property of $s_0$ under $(0, 0)$), and automatic subsets of $[0, 1]^2$ are Büchi $b$-recognizable sets rather than Salon sequences.
   * *OEIS A328078 half-generation mismatch:* OEIS A328078 counts regions after $n$ *half-generations* with dominant reciprocal root $r \approx 1.9619829053$; $\rho_2 = r^2 \approx 3.8493769207$ matches the square of A328078's root—i.e., the dominant root of its full-generation bisection OEIS A328080.
   * *Author surname truncation:* The first author of Gorman and Schulz (2022) is Alexi **Block Gorman**.
4. **Topological and Spectral-Definition Imprecisions in Hypothesis 4:**
   * The three-way union of open bubble interiors, open trapped active interiors, and $\partial_{\text{trans}}(b, p^k)$ omits measure-zero $1$-dimensional $b$-adic segments separating bubble cells from trapped active cells, so it is not a literal pointwise partition of $[0, 1]^2$.
   * Describing $\partial_{\text{trans}}$ as trajectories remaining forever in "transient strongly connected components" omits transitions between transient states/SCCs (the closed set is defined by remaining forever in the transient *subgraph*), and defining it on the minimal jet automaton does not separate truly undecided trajectories from transient trajectories already inside a permanently active coset.
   * Invoking countable stability for the multi-stage formula $\max(\log_2 \rho_8, \log_2 \rho_4, \log_2 \rho_2)$ justifies $\dim_H$ only, not box-counting dimension $\dim_B$, which is not countably stable.
   * Restricting $\rho_4$ to the $3{,}502$-state $(1, 1)$-reachable block of $\mathcal{J}(2, 4)$ does not logically bound arbitrary halved states entering $\mathcal{J}(2, 4)$ (though independent verification over all $8{,}192$ mod-$2$ states confirms the global spectral radius is unchanged).
5. **Localized Technical and Scoping Omissions:**
   * *Frobenius-collapse phrasing in Regime 3:* The identity $(1-x)^p \equiv 1 - x^p \pmod p$ holds unconditionally in characteristic $p$; what fails when $p \nmid b$ is the base-$b$ collapse $(1-x)^b \equiv 1 - x^b \pmod p$.
   * *Depth-$0$ observable equivalence:* Being a bubble at cell $C$ requires $P(C) = 0$ and $T_e(C) = 0$, not $R(C) = 0$ (e.g., at $b = m = 2$, $P = 0, R = 1, XP = 1$ gives $T_e \equiv 0 \pmod 2$); $R' = T_e = 0$ holds at all strict descendants.
   * *Implicit coordinate swap and omitted step in $d \ge 2$:* The 2D matrix $M_b(x,y)$ acts on $(\widehat{P}, \widehat{R})^T$, whereas the $d$-dimensional formula acts on $(S_1, S_2)^T = (R, P)^T$ without stating the swap. In Hypothesis 5's Model A proof sketch, the dimension-by-dimension descent omits explicitly noting that $S_d' = S_d$ on $x_d = 0$.
   * *Omitted parameter cases:* Composite moduli with multiple primes dividing $b$ (e.g., $b = 6, m = 2^3 \cdot 3^3$) require a joint product automaton rather than independent local-ring shares, and the conceptual architecture flowchart omits the $s = 2$ branch (e.g., $\mathbb{Z}/4\mathbb{Z}$, $\mathbb{Z}/9\mathbb{Z}$) between $s = 1$ and $s \ge 3$.

## How this idea was made

No parent idea is recorded.

This idea was abandoned.

**Ideas derived from this one:**

- Use Factored b-Mahler Jets and Kernel Cocycles to Analyze Conant Gaskets (`upright-vermilion-peacock`): `cosci/run-1/high-potential/use-factored-b-mahler-jets-and-kernel-cocycles-to-analyze-co-8e546c65.md`
- Local Jet-Space Quotients and p-Adic Trichotomy Reveal Conant Gasket Bubble Shares (`vibrant-ink-herring`): `cosci/run-1/abandoned/local-jet-space-quotients-and-p-adic-trichotomy-reveal-conan-6f7c2f67.md`

## References
<!-- citation_style: ieee -->

[427] M. Chico, T. W. Mattman, and A. Richards, [**Ihara zeta functions for some simple graph families**](https://arxiv.org/abs/2501.00639), *arxiv.org*, 2024.

