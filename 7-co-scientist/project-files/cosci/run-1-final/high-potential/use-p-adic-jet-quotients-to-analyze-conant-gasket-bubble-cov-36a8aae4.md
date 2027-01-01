# Use p-Adic Jet Quotients to Analyze Conant Gasket Bubble Coverage

**Goal:** Abstract & Intersectional Structure of the Conant Gasket
**Status:** HIGH POTENTIAL
**Review score:** 4.0 / 5
**Tournament record:** 9 won, 8 lost, 3 drawn of 20
**Generated on:** December 31, 2026

---

> ### Agent Insights
>
> The proposal successfully establishes a rigorous algebraic framework and resolves key benchmarks through systematic prime-power jet analyses. Independent checks confirm the factored Mahler representation and core resolution steps. However, several significant obstacles remain, including refuted spectral and matrix-ring claims, unsupported universality assumptions for higher-level obstructions, and computational scaling barriers that block exact rational extraction for larger parameters. Addressing these methodological gaps and verification limits is essential to fully substantiate the broader conjectures.

## Abstract

This proposal develops an algebraic and $p$-adic dynamical framework for the $(b, m)$ Conant gasket ray-crossing operator by reformulating its subdivision step as a factored bivariate $b$-Mahler equation (converging $(x, y)$-adically to an infinite-quadrant fixed point linked to 2D $[b, b]$-automaticity) alongside a local Cartier jet lift with closed-form coefficients. Using asymmetric $p$-adic deficit weights reflecting the vertical-before-horizontal sweep order, it classifies prime-power moduli into minimal coordinate-aligned finite jet quotients $A_{b, p^k}$ ($p \mid b$) and $A'_{b, p^k}$ ($p \mid b-1$), versus non-closing jets ($p \nmid b(b-1)$); over the self-injective rings $\mathbb{Z}/p^k\mathbb{Z}$, Pontryagin duality yields minimal observable quotients $V_{b, p^k}$, establishing rational bubble shares when $\mathrm{rad}(m) \mid b$, GD-IFS Hausdorff dimensions for non-bubble loci, and a sharp bubble-exclusion strip of width $\lceil k/v_p(b-1) \rceil$ when $p \mid (b-1)$. In the anomalous $b \equiv 2 \pmod 4$ regime, a sign-flipping diagonal self-coupling on $X^2 Y^2 P$ prevents any $\mathbb{Z}_2$-conserved lift and instead generates an infinite tower of $\mathbb{F}_2$-invariants $\Phi_k$ and quotient extensions $Q_k$ (split at $k=3$, non-split for $k \ge 4$), explaining the $(2, 8)$ bubble share $17/40$ and its $151$-state trapping component while reducing $(2, 16)$ to a $30$-bit twisted cocycle $Q_4^{\mathrm{red}}(2)$. Finally, the framework extends to $d$-dimensional factored Mahler sweeps—uncovering a $(d-1)$-divisibility obstruction that breaks the coprime no-bubble theorem in $d \ge 3$ under isotropic coupling but preserves it under cyclic coupling—identifies finite-rank observable closure for nilpotent deformations over matrix rings $M_r(\mathbb{Z}/p^k\mathbb{Z})$, and rules out cubical $1$-cochain curl invariance.

## Attributes

| Attribute | Value |
|---|---|
| Mathematical Framework | p-adic Dynamics |
| Evidence Strength | 4 |
| Correctness | 3 |
| Novelty | 4 |
| Feasibility | 3 |

## Core Hypothesis and Innovations

### 1. Unified Algebraic and Dynamical Framework

Fixing integers \(b \ge 2\) and \(m \ge 2\), the planar ray-crossing subdivision construction tracks cumulative top-edge sums \(P(p, q)\) and left-edge sums \(R(p, q)\) in \(\mathbb{Z}/m\mathbb{Z}\) on the \(b^n \times b^n\) cell grid. Passing from level \(n\) to level \(n+1\) updates each child cell \((bp+e, bq+f)\) (\(0 \le e, f < b\), \(B = b-1\)) via
$$
R'(bp+e, bq+f) = T_e(p, q) = R(p, q) + B(XP)(p, q) + eP(p, q),
$$
$$
P'(bp+e, bq+f) = P(p, q) + B(Y T_e)(p, q) + f T_e(p, q),
$$
where \(X, Y\) are strict horizontal and vertical prefix sums. A cell is a **bubble** modulo \(m\) if and only if the drawn-line pair \(\Omega := (P, T_0) = (P, R + B(XP)) \equiv (0, 0) \pmod m\) holds in it and all its descendants.

```mermaid
flowchart TD
    A["Baseline (b, m) ray-crossing recurrence"] --> B["Factored bivariate b-Mahler operator M_y(y) M_x(x)"]
    B --> C["Local Cartier jet lift M_{e,f} on free lattice J"]
    C --> D["Prime-power CRT split m = prod p_i^{k_i} & asymmetric weights w_p"]
    D -->|"p nmid b(b-1)"| E1["Non-closing infinite jet: arbitrary-boundary no-bubble"]
    D -->|"p | (b-1)"| E2["Linear truncation A'_{b,p^k}: SL_2(F_p) framed & strip q < ceil(k/r')"]
    D -->|"p | b"| E3["Quadratic truncation A_{b,p^k} & Pontryagin-dual V_{b,p^k}"]
    E3 -->|"Unique bubble SCC {0}"| F1["Bubble share = 1; GD-IFS dim_H = log_b(rho_max)"]
    E3 -->|"b === 2 (mod 4), k >= 3"| F2["Single-step F_2 invariant Phi_k & non-split Q_k (k >= 4)"]
    B --> G["d-dimensional sequential Mahler sweep prod_{i=d}^1 M_i(z_i)"]
    G -->|"Model A: A = J_d - I_d"| H1["(d-1)-divisibility obstruction & d >= 3 return-loop closure"]
    G -->|"Model B: cyclic A"| H2["Unconditional coprime no-bubble; non-minimal at p | b"]
```

#### 1.1 Factored Bivariate \(b\)-Mahler Equation and Infinite-Quadrant Fixed Point

Identifying a level-\(n\) grid array \(F(p, q)\) on \(\{0, \dots, b^n - 1\}^2\) with its truncated bivariate generating polynomial \(\widehat{F}_n(x, y) = \sum_{p, q = 0}^{b^n - 1} F(p, q) x^p y^q \in \mathbb{Z}[[x, y]]/(x^{b^n}, y^{b^n})\), the strict prefix sums \(X, Y\) act by multiplication by \(\frac{x}{1-x}\) and \(\frac{y}{1-y}\) modulo \((x^{b^n}, y^{b^n})\). Setting \(\Phi_k(z) = \sum_{r=0}^{k-1} z^r\) and using \(\sum_{e=0}^{b-1} x^e\bigl(B\frac{x^b}{1-x^b} + e\bigr) = \frac{x}{1-x}\Phi_{b-1}(x)\), one subdivision step factors identically for **any** initial level-\(n\) grid:
$$
\begin{pmatrix} \widehat{P}_{n+1}(x, y) \\ \widehat{R}_{n+1}(x, y) \end{pmatrix}
\equiv
\underbrace{\begin{pmatrix} \Phi_b(y) & \frac{y}{1-y}\Phi_{b-1}(y) \\ 0 & \Phi_b(y) \end{pmatrix}}_{M_y(y)}
\underbrace{\begin{pmatrix} \Phi_b(x) & 0 \\ \frac{x}{1-x}\Phi_{b-1}(x) & \Phi_b(x) \end{pmatrix}}_{M_x(x)}
\begin{pmatrix} \widehat{P}_n(x^b, y^b) \\ \widehat{R}_n(x^b, y^b) \end{pmatrix}
\pmod{(x^{b^{n+1}}, y^{b^{n+1}})}.
$$

- **Truncation and boundary behavior:** Modulo \((x^{b^{n+1}}, y^{b^{n+1}})\), the series tail of \(\frac{z}{1-z}\Phi_{b-1}(z)\) is removed cleanly, matching direct grid iteration identically (verified for \((b, n) \in \{(2, 2), (3, 2), (4, 2)\}\)). Along \(p = 0\) or \(q = 0\), the zero constant terms of \(\frac{x}{1-x}\) and \(\frac{y}{1-y}\) enforce the vanishing of strict prefix sums automatically.
- **Infinite-quadrant Mahler fixed point:** Starting from the framed unit square \((\widehat{P}_0, \widehat{R}_0) = (1, 1)\) (extending McIlroy's 2023 fixed-point tiling construction [cite: 657] for \(b=m=2\) to general \(b\) over \(\mathbb{Z}\)), cell \((0, 0)\) is fixed under child \((0, 0)\), so the level-\(n\) grids form nested prefixes (\(P_{n+1}(p, q) = P_n(p, q)\) and \(R_{n+1}(p, q) = R_n(p, q)\) for \(0 \le p, q < b^n\)). Tail terms of \(M_y(y) M_x(x)\) at degrees \(\ge b^{n+1}\) shift to degrees \(\ge b^{n+2}\) under \((x, y) \mapsto (x^b, y^b)\), so \((\widehat{P}_n, \widehat{R}_n)\) converges \((x, y)\)-adically to an exact power-series fixed point \((\widehat{P}_\infty, \widehat{R}_\infty) \in \mathbb{Z}[[x, y]]^2\) satisfying \((\widehat{P}_\infty(x, y), \widehat{R}_\infty(x, y))^T = M_y(y) M_x(x) (\widehat{P}_\infty(x^b, y^b), \widehat{R}_\infty(x^b, y^b))^T\). When \(b = p^r\), reduction modulo \(p\) turns \(f(x^{p^r}, y^{p^r}) = f(x, y)^{p^r}\) into an algebraic system of degree \(p^r\) over \(\mathbb{F}_p(x, y)\), connecting directly to Salon's (1986, 1987) multivariate extension of Christol's theorem.

#### 1.2 Local Cartier Jet Lift and Closed-Form Coefficients

Let \(\mathcal{J}\) be the free abelian group on formal jet symbols \(P(a, c) := X^a Y^c P\) and \(R(a, c) := X^a Y^c R\) (\(a, c \ge 0\)). Expanding the recurrence in the binomial basis \(\binom{e}{s_x}\binom{f}{s_y}\) (\(s_x, s_y \in \{0, 1\}\)):
$$
R' = (R + B XP) + eP, \qquad
P' = (P + B YR + B^2 XYP) + e(B YP) + f(R + B XP) + efP,
$$
and applying the 2D radix-\(b\) Cartier section operator \(\Lambda_{e_0, f_0} = \Lambda_{e_0}^{(x)} \circ \Lambda_{f_0}^{(y)}\) maps every child jet \(P'(a, c), R'(a, c)\) at \((bp + e_0, bq + f_0)\) to an exact integer linear combination of parent jets \(P(u, v), R(u, v)\) (\(0 \le u \le a + 1, 0 \le v \le c + 1\)) with axis-factorized coefficients \(c_u(b, a, s_x, e_0)\, c_v(b, c, s_y, f_0)\), holding uniformly including on boundaries \(p = 0\) and \(q = 0\). Expanding the hockey-stick block contribution \(g_s(d) = \sum_{f=0}^{b-1}\binom{f}{s}\binom{bd + f_0 - f - 1}{j-1}\) in the Newton basis \(\binom{d-1}{i-1}\) yields exact closed forms for all \(j \ge 0\), \(0 \le i \le j\), \(0 \le f_0 < b\) (\(c_{-1} := 0\)):
$$
c_i(b, j, 0, f_0) = \sum_{t=0}^i (-1)^{i-t}\binom{i}{t}\binom{bt + f_0}{j}, \qquad
c_i(b, j, 1, f_0) = c_i(b, j+1, 0, f_0) - b\, c_{i-1}(b, j, 0, f_0),
$$
with \(c_0(b, j, s, f_0) = \binom{f_0}{j+s}\), \(c_j(b, j, 0, f_0) = b^j\), \(c_j(b, j, 1, f_0) = \binom{b}{2} b^{j-1}\) (\(j \ge 1\); \(c_0(b, 0, 1, f_0) = f_0\)), and \(c_{j-1}(b, j, 0, f_0) = b^{j-1} f_0 + \binom{b}{2} b^{j-2}(j-1)\) (\(j \ge 2\)).

#### 1.3 Asymmetric \(p\)-Adic Jet Filtrations and Universal Coordinate-Aligned Minimality

For any prime \(p\) and integers \(a, c \ge 0\), define the **asymmetric \(p\)-adic deficit weights**:
$$
w_p^{(P)}(a, c) = v_p(b - 1)(a + c) + v_p(b)\!\left(\binom{a}{2} + \binom{c}{2}\right), \qquad
w_p^{(R)}(a, c) = w_p^{(P)}(a, c) + a\,v_p(b).
$$
The asymmetry \(w_p^{(R)} - w_p^{(P)} = a\,v_p(b)\) stems directly from the vertical-before-horizontal ray sweep order: \(P'\) reads the already horizontally subdivided \(R'\) along axis \(x\) with \(s_x = 0\), supplying factor \(b^a\). Since \(\gcd(b, b-1) = 1\), at most one term of \(w_p\) is nonzero, dividing prime-power moduli \(p^k\) into three exhaustive regimes:

1. **Non-coprime contracting regime (\(p \mid b\), \(r = v_p(b) \ge 1\)):** Defining \(w_Q(a, c) := \max(0, k - w_p^{(Q)}(a, c))\) for \(Q \in \{P, R\}\), the finite abelian \(p\)-group
   $$
   A_{b, p^k} := \bigoplus_{a, c \ge 0} \left(\mathbb{Z}/p^{w_P(a, c)}\mathbb{Z} \;\oplus\; \mathbb{Z}/p^{w_R(a, c)}\mathbb{Z}\right)
   $$
   is closed under all \(b^2\) child maps \(M_{e, f}\) and is **proved universally to be the minimal coordinate-aligned quotient** of \(\mathcal{J}\) determining \(P \pmod{p^k}\) at all descendants. Closure rests on the elementary inequality \(v_p(c_i(b, j, 0, f_0)) \ge r\bigl(\binom{i+1}{2} - \binom{j}{2}\bigr)\) for all \(0 \le i \le j\); minimality follows by tracking unique-source parent terms in \(P'\) (\(fB(XP)\) for \((a, 0)\), \(eB(YP)\) for \((0, c)\), \(B^2(XYP)\) for \((a+1, c+1)\), \(fR\) for \(R(a, 0)\), and \(B(YR)\) for \(R(a, c)\) with \(c \ge 1\)). Active generators fill a quarter-disk with \(N_k \sim \pi k / r\) and \(\log_p |A_{b, p^k}| \sim \frac{\pi}{2} k^2 / r\).
2. **Coprime contracting regime (\(p \mid (b - 1)\), \(r' = v_p(b - 1) \ge 1\)):** Here \(w'_P(a, c) = w'_R(a, c) = \max(0, k - r'(a + c))\) defines a closed finite abelian \(p\)-group \(A'_{b, p^k}\) that is **proved universally to be the minimal coordinate-aligned quotient** determining \(P \pmod{p^k}\) at all descendants (closure holds because every shift \((\delta_x, \delta_y) \in \{0, 1\}^2\) carries \(B^{\delta_x + \delta_y}\); minimality inducts on \(a + c\) using only \(s = 0\) or \(j = 0\) unique-source terms so \(\binom{b}{2}\) artifacts at \(p = 2, b \equiv 1 \pmod 4\) are avoided). Active generators scale quadratically, \(N'_k = \lceil k/r' \rceil (\lceil k/r' \rceil + 1) \sim k^2/(r')^2\), with cubic bit-length \(\log_p |A'_{b, p^k}| \sim k^3/(3(r')^2)\).
3. **Coprime non-contracting regime (\(p \nmid b(b - 1)\)):** Here \(w_p^{(P)} \equiv w_p^{(R)} \equiv 0\); no finite jet quotient closes, and upward \(Y\)-coupling recovers the arbitrary-boundary no-bubble theorem modulo \(p\) whenever \(h(p, 0) \not\equiv 0 \pmod p\) (whereas relaxing the top edge to allow \(h(p, 0) \equiv 0 \pmod p\) admits modulo-\(p\) bubbles).

#### 1.4 Pontryagin-Dual Observability Quotient \(V_{b, m}\), Automaticity, and Exclusion Strip

Over general commutative rings such as \(\mathbb{Z}\) or \(\mathbb{Z}_p\), linear realization duality can fail because \(\mathcal{J}_R / \mathcal{O}_{b, R}^\perp \hookrightarrow \mathrm{Hom}_R(\mathcal{O}_{b, R}, R)\) has cokernel \(\mathrm{Ext}^1_R(\mathcal{F}_R/\mathcal{O}_{b, R}, R)\) whenever \(\mathcal{F}_R/\mathcal{O}_{b, R}\) has torsion. Because \(\mathbb{Z}/p^k\mathbb{Z}\) is a finite self-injective (quasi-Frobenius) ring, Pontryagin duality is exact. For \(p \mid b\) or \(p \mid (b-1)\), let \(\mathcal{O}_{b, p^k} \le \mathrm{Hom}(A, \mathbb{Z}/p^k\mathbb{Z})\) (\(A = A_{b, p^k}\) or \(A'_{b, p^k}\)) be the minimal \(M_{e, f}^*\)-invariant submodule generated by the drawn-line forms \(\Omega_1 = P(0, 0)\) and \(\Omega_2 = R(0, 0) + B P(1, 0)\), computed constructively via row Hermite Normal Form (HNF) pullback closure (related to canonical Howell forms over \(\mathbb{Z}/s\mathbb{Z}\), Howell 1986 [cite: 658, 659, 660]). Its annihilator \(\mathcal{B}_{b, p^k} = \mathcal{O}_{b, p^k}^\perp\) is the maximal \(M_{e, f}\)-invariant subgroup of \(\ker \Omega\) (the **bubble subgroup**), giving the canonical **minimal observable quotient**
$$
V_{b, p^k} := \mathrm{Hom}_{\mathbb{Z}/p^k\mathbb{Z}}(\mathcal{O}_{b, p^k}, \mathbb{Z}/p^k\mathbb{Z}) \;\cong\; A / \mathcal{B}_{b, p^k},
$$
in which \(0\) is the unique bubble state.

- **2D \([b, b]\)-automaticity and profinite contrast:** On the framed root \(s_0 = (P = 1, R = 1, \text{higher jets } 0)\), leading-zero invariance \(M_{0, 0}(s_0) = s_0\) holds, so \((P, R) \bmod p^k\) is a 2D \([b, b]\)-automatic sequence (Salon 1986, 1987; Allouche and Shallit 2003 [cite: 499, 521, 661], Ch. 14). Taking \(k \to \infty\) gives a 2D, top-down (MSD-first), linear \(p\)-group counterpart to the 1D profinite automata of Rowland and Yassawi (2017)—which use MSD-first (direct-reading) conventions (noting reverse reading only as an alternative convention)—and the 1D LSD-first (reverse-reading) finite-level congruence automata modulo prime powers constructed by Rowland and Yassawi (2015) [cite: 422, 423, 662] based on Denef and Lipshitz (1987) [cite: 175, 663].
- **Exact rationality and composite CRT coupling:** Whenever \(\mathrm{rad}(m) \mid b\), \(V_{b, m} \cong \prod_{p_i^{k_i} \parallel m} V_{b, p_i^{k_i}}\) is finite. Under uniform child branching, the bubble share \(\mu(b, m)\) is the absorption probability into \(\{0\}\) of the Markov chain \((P_{\mathrm{MC}} h)(x) = b^{-2}\sum_{e,f} h(M_{e,f}(x))\) on \(\mathbb{Q}^S\) (\(S\) reachable states) and is therefore an exact rational number. For composite \(m = \prod_{i=1}^s p_i^{k_i}\), prime-power components share the *same* child indices \((e_n, f_n)\): (i) if any \(p_i \nmid b\), framed \(\mu(b, m) = 0\); (ii) if every \(p_i \mid b\) and \(\mu(b, p_j^{k_j}) = 1\) for all \(j \neq i_0\), then unconditionally \(\mu(b, m) = \mu(b, p_{i_0}^{k_{i_0}})\); (iii) otherwise \(\mu(b, m) \in \mathbb{Q}\) is coupled on the diagonal of \(\prod_i V_{b, p_i^{k_i}}\) and obeys the Fréchet bounds.
- **Sharp bubble-exclusion strip when \(p \mid (b - 1)\):** On a framed page, \(A'_{b, p^k} \twoheadrightarrow A'_{b, p} \cong \mathbb{F}_p^2\) embeds \((P, R)\) into the \(\mathrm{SL}_2(\mathbb{F}_p)\)-invariant shear \((P, R) \mapsto (P + f(R+eP), R+eP)\), keeping \(\mu(b, p^k) = 0\) for all \(k \ge 1\). On arbitrary initial grids with \(h(p, 0) \not\equiv 0 \pmod p\), finite-depth \(Y\)-induction proves \(Y^i P \equiv Y^i T_e \equiv 0 \pmod{p^{k - ir'}}\) for bubbles modulo \(p^k\), enforcing a **sharp bubble-exclusion strip**: no cell in rows \(0 \le q < \lceil k/r' \rceil\) can be a bubble modulo \(p^k\), whereas interior-zero bubbles exist starting at row \(q = \lceil k/r' \rceil\) (verified at \((1, 1)\) for \((3, 2)\) and \((2, 2)\) for \((3, 4)\)).
- **Transient GD-IFS Hausdorff dimension:** When \(V_{b, m}\) is finite with unique absorbing state \(0\) (\(\mu = 1\)), the non-bubble locus in \([0, 1]^2\) is the limit set of a Mauldin–Williams graph-directed iterated function system (Mauldin and Williams 1988) [cite: 430, 501] on \(V_{b, m} \setminus \{0\}\) with uniform contraction \(1/b\) satisfying the Open Set Condition, giving \(\dim_H(\text{non-bubble}) = \log_b(\rho_{\max})\) (maximum spectral radius over SCCs of \(V_{b, m} \setminus \{0\}\)). This explains why \((2, 2)\) and \((2, 4)\) share the identical \(\rho \approx 3.84937692\) (\(\dim_H \approx 1.94462494\)): trajectories entering \(0 \in V_{2, 2}\) drop into \(\ker(V_{2, 4} \to V_{2, 2}) \setminus \{0\}\), whose spectral radius is strictly smaller than \(\rho(V_{2, 2} \setminus \{0\})\).

---

### 2. The \(b \equiv 2 \pmod 4\) Obstruction Tower, Resolution of \((2, 8)\), and Reduction of \((2, 16)\)

#### 2.1 Arithmetic Selection Rule and No-\(\mathbb{Z}_2\)-Lift Diagonal Oscillation

For \(p \mid b\) (\(r = v_p(b)\)), \(P(2, 2) = X^2 Y^2 P\) first activates at \(k = 2r + 1\) with diagonal self-coupling modulo \(p\) equal to \(B^2 \binom{b}{2}^2 \pmod p\). Since \(v_p(\binom{b}{2}) = r - \mathbf{1}_{p = 2}\), this diagonal self-coupling is nonzero modulo \(p\) **if and only if \(p = 2\) and \(r = 1\) (\(b \equiv 2 \pmod 4\))**.

Moreover, evaluating the exact integer coefficient \(P'(2, 2)[P(2, 2)] = b^4 + \bigl(B(be_0 + \binom{b}{2}) + b\binom{b}{2}\bigr)\bigl(B(bf_0 + \binom{b}{2}) + b\binom{b}{2}\bigr)\) for any \(b \equiv 2 \pmod 4\) yields the universal congruence
$$
P'(2, 2)[P(2, 2)] \;\equiv\; 1 + 2(e_0 + f_0) \pmod 4.
$$
Because the diagonal sign flips between \(+1\) and \(-1 \pmod 4\) with \((e_0 + f_0) \bmod 2\), **no \(\mathbb{Z}/4\mathbb{Z}\)-valued or continuous \(\mathbb{Z}_2\)-valued conserved lift exists** (confirmed by \(2\)-adic Smith Normal Form: coinvariants of \(\ker(A_{2, 2^k} \to A_{2, 4})\) collapse to \(\mathbb{Z}/2\mathbb{Z}\) for \(k = 3, 4, 5, 6\)). Instead, an infinite hierarchy of single-step \(\mathbb{F}_2\)-obstructions emerges on \(K_k := \ker(A_{b, 2^k} \to A_{b, 2^{k-1}}) \cong \mathbb{F}_2^{N_k}\):

- **Universal \(\mathbb{F}_2\)-Invariant \(\Phi_k\) and Bubble Annihilation (proved for all \(b \equiv 2 \pmod 4, k \ge 3\)):** Writing \(t(\alpha, \gamma) := e^*_{P(\alpha, \gamma)} + e^*_{R(\alpha - 1, \gamma)} \in K_k^*\), the linear functional
  $$
  \Phi_k \;=\; \sum_{\substack{a \ge 2,\; c \ge 2 \\ \binom{a}{2} + \binom{c}{2} < k}} t(a, c) \;\in\; K_k^*
  $$
  is a common left \(1\)-eigenvector of all \(b^2\) restricted endomorphisms \(M_{e_0, f_0}|_{K_k}\) (proven via tightness solely in \(B(YR) + B^2(XYP)\) using \(c_{j-1}(b, j, 0, f_0) \bmod 2 = \mathbf{1}_{j=2}\), which partitions \(\mathbb{Z}_{\ge 2}^2\) downward-closed under deficit), and satisfies \(\Phi_k(B_k) = 0\) on \(B_k := \mathcal{B}_{b, 2^k} \cap K_k\) (since \(\Phi_k = (M_{0,1}^*)^m (M_{0,1}^* + I)(u) \in \mathrm{obs}_k\)). Hence \(\{\Phi_k = 1\} \subset K_k\) (\(2^{N_k - 1}\) states) is an unconditional forward-invariant trapping hyperplane disjoint from bubbles.
- **Exact Quotient Extension Hierarchy and Splitting Dichotomy (proved universally):** \(H_k := \ker(\Phi_k) \le K_k\) is \(M_{e_0, f_0}\)-invariant, yielding an exact quotient \(Q_k := A_{b, 2^k}/H_k\) fitting into \(0 \to \mathbb{F}_2 \to Q_k \to A_{b, 2^{k-1}} \to 0\) with abstract structure \(\bigl(\bigoplus_{g \neq P(2, 2)} \mathbb{Z}/2^{w_g(k-1)}\mathbb{Z}\bigr) \oplus \mathbb{Z}/2^{k-2}\mathbb{Z}\). For \(k = 3\), \(Q_3 \cong A_{b, 4} \times \mathbb{F}_2\) splits canonically; for **every \(k \ge 4\)**, \(Q_k\) is a **non-split** abelian \(2\)-group doubling \(P(2, 2)\) from \(\mathbb{Z}/2^{k-3}\mathbb{Z}\) to \(\mathbb{Z}/2^{k-2}\mathbb{Z}\).

#### 2.2 Verified Benchmarks, \((2, 8)\) Structure, and \(30\)-Bit Reduction of \((2, 16)\)

| \((b, p^k)\) | \(N_k\) | \(\log_p |A|\) | \(\log_p |\mathcal{B}|\) | \(\log_p |V|\) | Reachable in \(A\) | Reachable in \(V\) | Trapping in \(V\) | Bubble share / \(\dim_H\) |
| :--- | :---: | :---: | :---: | :---: | :---: | :---: | :---: | :--- |
| \((2, 2)\) | 6 | 6 | 0 | 6 | 35 | 35 | 0 | \(1\) / \(\dim_H \approx 1.944625\) |
| \((2, 4)\) | 13 | 19 | 2 | 17 | 3,503 | 3,444 | 0 | \(1\) / \(\dim_H \approx 1.944625\) |
| \((2, 8)\) | 15 | 34 | 5 | 29 | 743,748 | 739,032 | 33,071 | \(17/40 = 0.425\) |
| \((2, 16)\) | 22 | 56 | 10 | 46 | — | — | \(> 0\) | \(\approx 0.2138787\) (brief) |
| \((2, 32)\) | 26 | 82 | 17 | 65 | — | — | \(> 0\) | open |
| \((3, 3)\) | 6 | 6 | 2 | 4 | 113 | 65 | 0 | \(1\) / \(\dim_H \approx 1.930679\) |
| \((3, 9)\) | 13 | 19 | 5 | 14 | 46,943 | 25,909 | 0 | \(1\) |
| \((5, 5)\) | 6 | 6 | 2 | 4 | — | 625 | 0 | \(1\) / \(\dim_H \approx 1.984129\) |
| \((6, 4)\) | 13 | 19 | 2 | 17 | 54,016 | — | 0 (in \(A\)) | \(1\) |
| \((6, 8)\) | 15 | 34 | 5 | 29 | — | — | \(> 0\) (in \(Q_3\)) | \(\in (0, 1)\) (exact open) |
| \((4, 16)\) | 13 | 38 | 9 | 29 | — | — | — | open |

1. **Resolution of \((2, 8)\) and localization of the \(151\)-state trapping SCC:** Exhaustive backward BFS on \(A_{2, 2}\), \(K_2\), and one-step annihilation of \(\mathcal{B}_{2, 4}\) prove all \(524{,}288\) states of \(A_{2, 4}\) reach \(0\); exhaustive backward BFS on \(K_3\) confirms \(\mathrm{basin}(B_3) = \ker \Phi_3\); and solving the linear absorption system on \(Q_3(2) = A_{2, 4} \times \mathbb{F}_2\) (\(7{,}006\) framed reachable states; \(6{,}888\) over \(V_{2, 4}\)) yields \(\mu(2, 8) = 17/40\) (extending to arbitrary initial pictures via their \(Q_3(2)\) absorption probability). Furthermore, the \(33{,}071\) trapping states in \(V_{2, 8}\) drain into a single closed \(151\)-state terminal SCC. Since \(V_{2, 8} \twoheadrightarrow V_{2, 4}\) maps closed SCCs onto \(\{0\} \subset V_{2, 4}\) and \(\Phi_3\) descends cleanly to \(\ker(V_{2, 8} \twoheadrightarrow V_{2, 4}) \cong K_3 / B_3 \cong \mathbb{F}_2^{12}\), **the \(151\)-state trapping SCC lies entirely inside \(\ker(V_{2, 8} \twoheadrightarrow V_{2, 4}) \cap \{\Phi_3 = 1\}\)**. Similarly, at \((6, 8)\), framed \(Q_3(6)\) (\(108{,}032\) reachable states) reaches \((0, 1)\) at depth \(3\), proving \(\mu(6, 8) \in (0, 1)\).
2. **Exact \(30\)-bit reduced cocycle \(Q_4^{\mathrm{red}}(2)\) for \((2, 16)\) (\(\approx 0.2138787\)):** Exhaustive backward BFS over all \(32{,}768\) states of \(K_4 / B_4\) converges in \(6\) steps to \(\ker \Phi_4\) (\(16{,}384\) states), reducing \(\mu(2, 16)\) to absorption into \(S_0 := \mathcal{B}_{2, 16}/H_4 \subset Q_4(2)\). Next, \(\mathcal{B}_{2, 8} \le A_{2, 8}\) (\(\log_2 = 5\)) is generated by \(b_1 = 4 R(0,0) + 4 P(1,0) + R(1,0) + P(2,0)\), \(b_2 = 4 R(0,1) + 4 P(1,1) + R(1,1) + P(2,1)\) (order \(4\)), and \(b_5 = R(1,2) + P(2,2)\) (order \(2\)). Lifting \(\{b_1, b_2, b_5\}\) directly (with zero \(2 P(2,2)\) shift) defines a subgroup \(\widetilde{\mathcal{B}} \le Q_4(2)\) of order \(32\) that is **not** inside \(S_0\) (since \(\Omega(b_1) \equiv (0, 8) \pmod{16}\)), yet satisfies \(M_{e, f}(\widetilde{\mathcal{B}}) = \{0\}\) in \(Q_4(2)\) for all four \((e, f)\). Because the bubble-share harmonic function \(h: Q_4(2) \to \mathbb{Q}\) obeys \(h(z) = \frac{1}{4}\sum_{e, f} h(M_{e, f}(z))\) everywhere on \(Q_4(2)\) (including \(S_0\), since \(M_{e, f}(S_0) \subseteq S_0\)), we obtain \(h(z + x) = h(z)\) for all \(x \in \widetilde{\mathcal{B}}\). Thus \((2, 16)\) factors identically through the \(30\)-bit non-split extension
   $$
   0 \longrightarrow \mathbb{F}_2 \longrightarrow Q_4^{\mathrm{red}}(2) := Q_4(2)/\widetilde{\mathcal{B}} \longrightarrow V_{2, 8} \longrightarrow 0.
   $$
   With the shifted coordinate \(\widetilde{Z} := P(2, 2) - R(1, 2) \pmod 4\) (which vanishes identically on \(H_4\) and \(\widetilde{\mathcal{B}}\), unlike \(Z = P(2, 2) + R(1, 2)\) which takes value \(2\) on \(b_5\)), the exact \(\mathbb{F}_2\)-twisted cocycle on \(Q_4^{\mathrm{red}}(2)\) is:
   $$
   \begin{aligned}
   \widetilde{Z}'_{(0,0)} &\equiv +\widetilde{Z} + 2\bigl(R(1,1) + P(2,1)\bigr) &&\pmod 4,\\
   \widetilde{Z}'_{(0,1)} &\equiv -\widetilde{Z} + 3R(1,1) + P(2,1) &&\pmod 4,\\
   \widetilde{Z}'_{(1,0)} &\equiv -\widetilde{Z} + 3R(0,1) + P(1,1) + 2R(1,1) + 3P(1,2) + 2P(2,1) &&\pmod 4,\\
   \widetilde{Z}'_{(1,1)} &\equiv +\widetilde{Z} + R(0,1) + R(1,1) + P(1,2) + 3P(2,1) &&\pmod 4.
   \end{aligned}
   $$
   On \(H_3\) (\(\widetilde{Z} \equiv 0 \pmod 2\)), \(+\widetilde{Z} \equiv -\widetilde{Z} \pmod 4\); outside \(H_3\), \(e \neq f\) flips the \(2^1\)-bit via \(\widetilde{Z} \mapsto -\widetilde{Z} \equiv \widetilde{Z} + 2 \pmod 4\). Accumulating this \(V_{2, 8}\)-coupled \(\mathbb{F}_2\)-twist along transient paths explains why \(\mu(2, 16) \approx 0.2138787\) shifts slightly above \(\frac{1}{2} \cdot \frac{17}{40} = 0.2125\). *(Limitation: the sparse linear solve on the \(\le 1.48 \times 10^6\)-state graph of \(Q_4^{\mathrm{red}}(2)\) to extract the exact rational value of \(\mu(2, 16)\) and confirm uniqueness of the harmonic solution in \(\{\Phi_4 = 0\}\) remains unexecuted.)*

---

### 3. Higher-Dimensional (\(d \ge 3\)) Sweep, Matrix-Ring Deformations, and Cochain Negative Check

#### 3.1 \(d\)-Dimensional Factored Mahler Operator, Return-Loop Weights, and \((d-1)\)-Divisibility Obstruction

Let \(\mathbf{U} = (U_1, \dots, U_d)^T \in (\mathbb{Z}/m\mathbb{Z})^d\) track cumulative face sums along the \(d\) coordinate axes on \(\{0, \dots, b^n - 1\}^d\). Given an integer coupling matrix \(A \in M_d(\mathbb{Z})\) with \(A_{i, i} = 0\), sweeping hyperplanes perpendicular to axes \(i = 1, \dots, d\) in order yields the **\(d\)-dimensional factored \(b\)-Mahler operator**:
$$
\widehat{\mathbf{U}}_{n+1}(z_1, \dots, z_d) \;\equiv\; \left(\prod_{i=d}^{1} M_i(z_i)\right) \widehat{\mathbf{U}}_n(z_1^b, \dots, z_d^b) \pmod{(z_1^{b^{n+1}}, \dots, z_d^{b^{n+1}})},
$$
where \((M_i(z_i))_{k, k} = \Phi_b(z_i)\), \((M_i(z_i))_{i, j} = A_{i, j}\frac{z_i}{1 - z_i}\Phi_{b-1}(z_i)\) (\(j \neq i\)), and all other entries are \(0\).

1. **Asymmetric \(p\)-adic jet weights (closure vs. minimality):** Set \(w_{\mathrm{base}}(\mathbf{a}) = v_p(b - 1)\sum_{m=1}^d a_m + v_p(b)\sum_{m=1}^d \binom{a_m}{2}\).
   - **Model A (isotropic coupling \(A = J_d - I_d\)):** Every coordinate \(U_i\) (\(2 \le i \le d\)) feeds into \(U'_1\) at step \(1\) and returns into \(U'_i\) at step \(i\), generating \(B^2 X_1 X_i U_i\) inside \(U'_i\) and pinning \(w_p^{(U_i)}\) to \(w_{\mathrm{base}}\). Only \(U_1\) avoids return loops, giving
     $$
     w_p^{(U_1)}(\mathbf{a}) = w_{\mathrm{base}}(\mathbf{a}) + a_1 v_p(b), \qquad w_p^{(U_i)}(\mathbf{a}) = w_{\mathrm{base}}(\mathbf{a}) \quad (2 \le i \le d).
     $$
     Both **closure and coordinate-aligned minimality** hold unconditionally (checked across \(d \in \{3, 4\}\) and \((p, b) \in \{(2, 2), (3, 3), (2, 3)\}\) via exact Bellman–Ford shortest paths).
   - **Model B (cyclic coupling \(A_{i, j} = \delta_{j, i+1 \bmod d}\)):** No coordinate returns to itself in one composite sweep, so \(w_p^{(U_i)}(\mathbf{a}) = w_{\mathrm{base}}(\mathbf{a}) + a_i v_p(b)\) (\(1 \le i < d\)) and \(w_p^{(U_d)}(\mathbf{a}) = w_{\mathrm{base}}(\mathbf{a})\) define a **valid closed finite quotient** for all \(p\). When \(p \mid (b - 1)\) these weights are minimal, whereas when **\(p \mid b\)** they are strictly **non-minimal** on non-adjacent axes (e.g., at \(d = 3, p = b = 2\), \(w_{\max}^{(U_1)}(0, 1, 0) = 1 > 0\) and \(w_{\max}^{(U_1)}(0, 2, 0) = 4 > 1\)) because \(U'_i\) reads only \(U_i\) and \(U_{i+1}\) while non-adjacent axes retain \(s_m = 0\) factors \(b^{a_m}\).
2. **\((d - 1)\)-divisibility collapse and failure of the coprime no-bubble theorem in \(d \ge 3\):** Since \(\det(J_d - I_d) = (-1)^{d-1}(d - 1)\) [cite: 664] with null vector \((1, \dots, 1)^T \bmod (d - 1)\), \(d = 2\) is exceptional (\(d - 1 = 1\)). Under Model A in \(d \ge 3\):
   - *Framed collapse:* If \(m \mid (d - 1)\), then \((A \mathbf{U}_0)_i = d - 1 \equiv 0 \pmod m\), freezing \(\mathbf{U}_n \equiv (1, \dots, 1)^T \pmod m\) everywhere at all levels.
   - *Explicit counterexample to the arbitrary-boundary \(L \nmid b(b - 1)\) no-bubble theorem:* Fix \((d, b, m) = (4, 2, 3)\) (\(L = 3 \mid (d - 1)\), \(3 \nmid b(b-1) = 2\)). On the level-\(1\) grid \(\{0, 1\}^4\), set face colours \(u_i(\mathbf{p}) = 1 \pmod 3\) on \(p_i = 0\), \(u_i(\mathbf{1}) = 2 \pmod 3\), and \(0\) otherwise. Every outer boundary face along \(p_i = 0\) is \(1 \not\equiv 0 \pmod 3\), \(\mathbf{U}(\mathbf{p}) \equiv (1, 1, 1, 1)^T \pmod 3\) for \(\mathbf{p} \neq \mathbf{1}\), and \(\mathbf{U}(\mathbf{1}) \equiv \mathbf{0} \pmod 3\). Since \((J_4 - I_4)(1, 1, 1, 1)^T \equiv \mathbf{0} \pmod 3\), all prefix-sum increments vanish everywhere modulo \(3\), making \(C = (1, 1, 1, 1)\) an interior **bubble modulo \(3\)** at all levels \(n \ge 2\). Conversely, Model B has \(\det(A) = (-1)^{d-1}\) invertible modulo every prime, restoring the coprime no-bubble theorem unconditionally for all \(d \ge 2\).

#### 3.2 Non-Commutative Matrix Rings and Negative Cubical Cochain Check

1. **Unmodified vs. \(B\)-deformed matrix operators over \(R = M_r(\mathbb{Z}/p^k\mathbb{Z})\):** Over an \(R\)-module with unmodified scalar crossing \(B = (b-1)I_r\), scalar jet filtrations govern each entry unchanged. Under the **\(B\)-deformed operator** \(R' = R + B(XP) + eP\), \(P' = P + B(YR') + fR'\) with a non-scalar matrix parameter \(B \in M_r(\mathbb{Z}/p^k\mathbb{Z})\) (and central formal variables \(x, y\)), scalar Cartier coefficients commute with \(B\), and every upward shift in \(a + c\) acquires a left factor \(B\). Consequently, if \(B \bmod p\) is **nilpotent of index \(t \le r\)** (\(B^t \equiv 0 \pmod p\), \(B^{kt} \equiv 0 \pmod{p^k}\)), then **even in the non-closing coprime scalar regime \(p \nmid b(b - 1)\)**, the observable submodule \(\mathcal{O}_{b, R}\) closes inside \(\{B^s P(a, c), B^s R(a, c) : a + c \le s < kt\}\), decoupling \((P(0,0), R(0,0), T_0(0,0))\) from all jets of order \(\ge kt\). *Verified level-3 test prediction (\(27 \times 27\), \(729\) cells):* for \((b, m) = (3, 5)\) (\(5 \nmid 6\)) over \(M_2(\mathbb{F}_5)\) with \(B = \bigl(\begin{smallmatrix} 0 & 1 \\ 0 & 0 \end{smallmatrix}\bigr)\) (\(B^2 = 0\)), the \(5\)-tuple \((P(0,0), R(0,0), B P(1,0), B P(0,1), B R(0,1))\) determines all children with \(0\) conflicts.
2. **Negative check on cubical \(1\)-cochain / discrete curl invariance:** Interpreting \((h, v)\) as a cubical \(1\)-cochain on the \(b^n \times b^n\) complex does *not* yield a curl-free or cohomologically preserved invariant: level-\(2\) framed grids immediately generate nonzero cell curls (\(5/9\) cells at \((2, 2)\) and \((2, 3)\), and \(21/64\) at \((3, 2)\)).

---

### 4. Provenance Separation and Falsifiable Open Benchmarks

- **Established primary literature:** 2D \([b, b]\)-automaticity and multivariate Christol theorem (Salon 1986, 1987; Allouche and Shallit 2003 [cite: 499, 521, 661], Ch. 14); prime-power algebraic series and 1D profinite automata (Denef and Lipshitz 1987 [cite: 175, 431, 663]; Rowland and Yassawi 2015 [cite: 423, 662], 2017); canonical Howell/Hermite forms over \(\mathbb{Z}/s\mathbb{Z}\) (Howell 1986) [cite: 658, 659, 660]; Mauldin–Williams GD-IFS Hausdorff dimension (Mauldin and Williams 1988) [cite: 429, 430]; Conant gasket algebraic recurrence (McIlroy 2023) [cite: 154, 342, 657].
- **Analytically proved in-framework:** Factored \(b\)-Mahler identity (truncated on arbitrary grids, exact in \(\mathbb{Z}[[x, y]]^2\) on framed grids); closed-form Cartier coefficients; universal closure and coordinate-aligned minimality of \(A_{b, p^k}\) (\(p \mid b\)) and \(A'_{b, p^k}\) (\(p \mid b-1\)); Pontryagin-dual observability \(V_{b, p^k} \cong A / \mathcal{B}_{b, p^k}\) and rationality of \(\mu(b, m)\) for \(\mathrm{rad}(m) \mid b\); sharp exclusion strip \(0 \le q < \lceil k/r' \rceil\) (\(p \mid b-1\)); no-\(\mathbb{Z}_2\)-lift diagonal oscillation; universal \(\Phi_k\) invariance, bubble annihilation \(\Phi_k(B_k) = 0\), and the \(k = 3\) split / \(k \ge 4\) non-split quotient extension hierarchy \(Q_k\) for all \(b \equiv 2 \pmod 4, k \ge 3\); harmonic-invariance reduction \(Q_4(2) \to Q_4^{\mathrm{red}}(2) = Q_4(2)/\widetilde{\mathcal{B}}\); \(d\)-dimensional factored Mahler sweep, Model A closure/minimality, Model B closure, and the \((4, 2, 3)\) counterexample; finite-rank observable closure for nilpotent \(B\)-deformed matrix operators.
- **Computationally verified (finite benchmarks):** Exact invariants of \(V_{b, m}\) and reachable/trapping counts in Section 2.2; exact \(\mu(2, 8) = 17/40\) (framed and arbitrary grids); localization of the \(151\)-state \((2, 8)\) SCC in \(\ker(V_{2, 8} \to V_{2, 4}) \cap \{\Phi_3 = 1\}\); positive-measure trapping in framed \((6, 8)\); \(\mathrm{basin}(B_4) = \ker \Phi_4\) on \(K_4/B_4\) and explicit \(\widetilde{Z}\)-cocycle on \(Q_4^{\mathrm{red}}(2)\); uniqueness (\(\dim = 1\)) of \(\Phi_k\) on \(K_k(2)\) for \(3 \le k \le 13\); \(d \in \{3, 4\}\) Bellman–Ford weight checks; level-\(3\) zero-conflict closure for \((3, 5)\) over \(M_2(\mathbb{F}_5)\); negative discrete-curl check.
- **Falsifiable open conjectures and benchmarks:**
  1. *Exact \(\mu(2, 16)\) and higher-\(k\) separation:* Solve the sparse linear absorption system on the \(30\)-bit non-split graph \(Q_4^{\mathrm{red}}(2)\) (\(\le 1.48 \times 10^6\) reachable states) to extract the exact rational behind \(\approx 0.2138787\) and verify absence of extra closed SCCs in \(\{\Phi_4 = 0\} \setminus \{0\}\); prove uniqueness of \(\Phi_k\) and \(\mathrm{basin}(B_k) = \ker \Phi_k\) for \(k \ge 5\) (falsified if a trap exists in \(\ker \Phi_k\) for some \(k \ge 5\)), and determine whether \(\mu(2, 2^k) = \Theta(2^{-k})\).
  2. *Universal \((b, 8)\) trapping for \(b \equiv 2 \pmod 4\) and \((6, 8)\) exact share:* Solve the \(108{,}032\)-state \(Q_3(6)\) linear system for \(\mu(6, 8)\), test framed \((6, 3)\) for \(\mu = 1\) (which by CRT coupling would force \(\mu(6, 24) = \mu(6, 8)\)), and test whether every \(b \equiv 2 \pmod 4\) reaches \((0, 1) \in Q_3(b)\).
  3. *Minimal Model B jet weights (\(p \mid b\)):* Determine the exact closed-form minimal weights replacing the strictly non-minimal closed bound \(w_{\mathrm{base}} + a_i v_p(b)\) on non-adjacent axes.

## Evidence and Assessment

## 1. Key Strengths

The proposal constructs a cohesive, mathematically substantive algebraic-dynamical framework for the $(b, m)$ ray-crossing operator that directly addresses the Research Goal, resolves the $(2, 8)$ bubble-share benchmark, and uncovers genuinely novel structural phenomena across prime-power and higher-dimensional regimes. Independent first-principles symbolic and computational checks confirm the core architecture:

* **Factored bivariate $b$-Mahler representation and exact Cartier jet lift (§1.1–1.2):** Independent implementation of the baseline geometric ray-crossing subdivision and the factored matrix product $M_y(y) M_x(x)$ confirms exact agreement on framed and arbitrary grids for $b \in \{2, 3, 4\}$, including truncation modulo $(x^{b^{n+1}}, y^{b^{n+1}})$, boundary prefix-sum vanishing at $p = 0, q = 0$, and $(x, y)$-adic convergence to the infinite-quadrant fixed point $(\widehat{P}_\infty, \widehat{R}_\infty) \in \mathbb{Z}[[x, y]]^2$ (generalizing McIlroy 2023). For $b = p^r$, symbolic computation confirms $\det(M_y M_x) \not\equiv 0 \pmod p$ and non-degenerate Frobenius elimination, grounding the link to Salon's (1986, 1987) multivariate Christol theorem. The closed-form Newton-basis Cartier coefficients $c_i(b, j, s, f_0)$ and their special values ($c_0, c_j, c_{j-1}$) are independently confirmed across $b \le 9, j \le 7$, reproducing the exact 2D integer jet lift $M_{e_0, f_0}$ on $\mathcal{J}$ with zero errors.
* **Asymmetric $p$-adic jet filtrations and prime-power trichotomy (§1.3–1.4):** The vertical-before-horizontal sweep order induces a non-obvious $p$-adic weight asymmetry $w_p^{(R)} - w_p^{(P)} = a v_p(b)$, cleanly partitioning prime-power moduli into three exhaustive regimes: quadratic truncation $A_{b, p^k}$ ($p \mid b$, $N_k \sim \pi k/r$, $\log_p |A| \sim \frac{\pi}{2}k^2/r$), linear truncation $A'_{b, p^k}$ ($p \mid b-1$, $N'_k = \lceil k/r' \rceil(\lceil k/r' \rceil + 1)$, $\log_p |A'| \sim k^3/(3(r')^2)$), and non-closing infinite jets ($p \nmid b(b-1)$). Closure, Bellman–Ford minimality, and multi-step observability minimality were independently verified across tested $(b, p, k)$ pairs, as were exact Pontryagin duality $V_{b, p^k} \cong A/\mathcal{B}_{b, p^k}$ over the self-injective ring $\mathbb{Z}/p^k\mathbb{Z}$, rationality of $\mu(b, m)$ for $\mathrm{rad}(m) \mid b$, the composite CRT coupling rules (including an independent check confirming $\mu(6, 3) = 1$, which implies $\mu(6, 24) = \mu(6, 8)$), and the bubble-exclusion bound $0 \le q < \lceil k/r' \rceil$ for $p \mid (b-1)$ (together with its sharpness witnesses at $(3, 2)$ and $(3, 4)$).
* **Discovery of the $b \equiv 2 \pmod 4$ obstruction tower and resolution of $(2, 8)$ (§2.1–2.2):** The proposal identifies the arithmetic selection rule isolating $p = 2, v_2(b) = 1$ via $v_p(\binom{b}{2}) = r - \mathbf{1}_{p=2}$, the exact integer diagonal coefficient $P'(2, 2)[P(2, 2)] \equiv 1 + 2(e_0 + f_0) \pmod 4$, the universal $\mathbb{F}_2$-invariant $\Phi_k$ on $K_k$ (independently verified for $b \in \{2, 6, 10\}, 3 \le k \le 7$, with $\dim = 1$ uniqueness verified for $b = 2, 3 \le k \le 13$), and the abelian-group splitting dichotomy of $Q_k$ ($k = 3$ split vs. $k \ge 4$ non-split). All 11 rows of exact algebraic sizes $(N_k, \log_p |A|, \log_p |\mathcal{B}|, \log_p |V|)$ in Section 2.2, all reachable/trapping counts and Hausdorff dimensions for $(2, 2)$, $(2, 4)$, $(3, 3)$, $(3, 9)$, $(5, 5)$, and $(6, 4)$, the full resolution of $\mu(2, 8) = 17/40$ via $Q_3(2)$ ($7{,}006$ reachable states over $A_{2, 4}$, $6{,}888$ over $V_{2, 4}$), the exact $151$-state closed terminal SCC in $\ker(V_{2, 8} \twoheadrightarrow V_{2, 4}) \cap \{\Phi_3 = 1\}$, and the $108{,}032$-state $Q_3(6)$ trapping check (along with $\mathrm{basin}(0) = \ker \Phi_3$ on $K_3(6)$) were independently reproduced. *(Note: the full BFS reachable/trapping state counts for $(2, 8)$—$743{,}748$ in $A$, $739{,}032$ in $V$, $33{,}071$ trapping in $V$—and `trap > 0` for $(2, 32)$ were not independently executed within the review's computation budget.)*
* **Exact $30$-bit harmonic-invariance reduction $Q_4^{\mathrm{red}}(2)$ for $(2, 16)$ (§2.2):** Independent verification confirms $\mathrm{basin}(B_4) = \ker \Phi_4$ on $K_4/B_4$ ($32{,}768$ states), the generators $\{b_1, b_2, b_5\}$ and order-$32$ lift $\widetilde{\mathcal{B}} \le Q_4(2)$ satisfying $M_{e, f}(\widetilde{\mathcal{B}}) = \{0\}$, exact harmonic invariance $h(z + x) = h(z)$ factoring $(2, 16)$ through the $30$-bit non-split extension $0 \to \mathbb{F}_2 \to Q_4^{\mathrm{red}}(2) \to V_{2, 8} \to 0$, and all four explicit $\widetilde{Z}$-cocycle equations modulo $4$ (including well-definedness modulo $\widetilde{\mathcal{B}}$).
* **Higher-dimensional sweep, $(d-1)$-divisibility obstruction, and literature discipline (§3.1, §4):** The $d$-dimensional factored Mahler sweep $\prod_{i=d}^1 M_i(z_i)$, Model A return-loop weights (closure and minimality independently checked for $d \in \{3, 4\}$), Model B closure, the $(4, 2, 3)$ grid evolution through level $3$, and the negative discrete-curl check ($5/9$ for $(2,2),(2,3)$; $21/64$ for $(3,2)$) are all independently confirmed. All eight primary-literature references are accurately cited, including the MSD-first vs. LSD-first distinction between Rowland–Yassawi (2017) and (2015).

---

## 2. Prioritized Issues

### [CRITICAL]
No critical flaws found.

---

### [MAJOR]

1. **Refuted spectral-radius mechanism for the shared $(2, 2)$ and $(2, 4)$ Hausdorff dimension (§1.4):**
   Section 1.4 claims that $(2, 2)$ and $(2, 4)$ share $\rho \approx 3.84937692$ ($\dim_H \approx 1.94462494$) because trajectories entering $0 \in V_{2, 2}$ drop into $\ker(V_{2, 4} \to V_{2, 2}) \setminus \{0\}$, *"whose spectral radius is strictly smaller than $\rho(V_{2, 2} \setminus \{0\})$."* This claim is mathematically false. Multiplication by $2$ embeds $V_{2, 2}$ isomorphically as an $M_{e, f}$-invariant subgroup inside $\ker(V_{2, 4} \to V_{2, 2})$, and independent spectral computations confirm that $\rho(\ker(V_{2, 4} \to V_{2, 2}) \setminus \{0\}) = \rho(V_{2, 2} \setminus \{0\}) \approx 3.8493769207$. Even restricting to the $179$ framed-reachable states of $\ker(V_{2, 4} \to V_{2, 2}) \setminus \{0\}$, the subgraph contains that exact isomorphic $34$-state SCC attaining $\rho \approx 3.8493769207$.

2. **Refuted level-3 matrix-ring benchmark for $(3, 5)$ over $M_2(\mathbb{F}_5)$ (§3.2):**
   Section 3.2 claims that for $(b, m) = (3, 5)$ over $M_2(\mathbb{F}_5)$ with $B = \bigl(\begin{smallmatrix} 0 & 1 \\ 0 & 0 \end{smallmatrix}\bigr)$, the $5$-tuple $(P(0,0), R(0,0), B P(1,0), B P(0,1), B R(0,1))$ determines all children on the level-$3$ ($27 \times 27$) grid with $0$ conflicts. Independent simulation refutes this: on the framed level-$3$ grid, the $5$-tuple exhibits **$7$ conflicts** when predicting level-$4$ child $5$-tuples (and $7$ conflicts predicting level-$5$ $(P'', R'')$; e.g., cells $(2, 0)$ and $(12, 0)$ share the same $5$-tuple at level $3$ but disagree on $B P'(1, 0)$ at level $4$ for $f \in \{1, 2\}$). Algebraically, $B P'(1, 0)$ depends on $f \cdot c_1(3, 1, 0, e_0) B R(1, 0) = 3f B R(1, 0) \not\equiv 0 \pmod 5$. The $5$-tuple omits $B R(1, 0)$—which is included in the proposal's own theoretical closure set $\{B^s P(a, c), B^s R(a, c) : a + c \le s < 2\}$—and yields $0$ conflicts only for 1-step $(P', R')$, which is a tautology from the recurrence rather than a test of $\mathcal{O}_{b, R}$ closure.

3. **Omitted $d$-dimensional bubble definition and divergence of definitions under $(d-1)$-divisibility collapse (§3.1):**
   Section 3.1 never defines what constitutes a "bubble" for $d \ge 3$. In 2D (and Model B), vanishing of all newly drawn hyperplanes inside a cell and its descendants ($W_i := \sum_{j \neq i} A_{i, j} U_j^{(i-1)} \equiv 0 \pmod m$) is equivalent to $\mathbf{U} \equiv \mathbf{0} \pmod m$ on strict descendants. Under Model A when $m \mid (d-1)$, these definitions diverge because $\ker(A \bmod m) \neq \{0\}$: on the framed page $\mathbf{U}_0 = (1, \dots, 1)^T$, every newly drawn hyperplane at every level has colour $W_i = d - 1 \equiv 0 \pmod m$ (making the *entire framed page* a bubble under the drawn-hyperplane definition), whereas $\mathbf{U}_n \equiv (1, \dots, 1)^T \not\equiv \mathbf{0} \pmod m$. In the $(4, 2, 3)$ counterexample, $W_i \equiv 0 \pmod 3$ holds on every cell of the grid while $\mathbf{U} \equiv \mathbf{0} \pmod 3$ holds only on $C = (1, 1, 1, 1)$, leaving the scope of the counterexample ambiguous.

4. **Unsubstantiated "analytically proved" claim for universal bubble annihilation $\Phi_k(B_k) = 0$ (§2.1, §4):**
   Section 4 classifies $\Phi_k(B_k) = 0$ for all $b \equiv 2 \pmod 4, k \ge 3$ as "analytically proved in-framework," yet Section 2.1 offers only the parenthetical justification `(since \Phi_k = (M_{0,1}^*)^m (M_{0,1}^* + I)(u) \in \mathrm{obs}_k)`, in which the witness $u$, the exponent $m$, and the space $\mathrm{obs}_k$ are never defined anywhere in the proposal. Although independent computation confirms existence of such $(u, m)$ for $b \in \{2, 6\}, k \in \{3, 4, 5\}$, the universal claim is load-bearing for the entire $b \equiv 2 \pmod 4$ trapping tower and lacks a verifiable proof in the text.

5. **Provenance overclaim on sharpness of the $p \mid (b-1)$ bubble-exclusion strip (§1.4, §4):**
   Section 4 lists *"sharp exclusion strip $0 \le q < \lceil k/r' \rceil$ ($p \mid b-1$)"* under "Analytically proved in-framework." While Section 1.4 sketches an analytical proof of the exclusion bound ($0 \le q < \lceil k/r' \rceil$ contains no bubbles), sharpness (existence of interior-zero bubbles at row $q = \lceil k/r' \rceil$ for general $b, p, k$) is supported only by two finite examples—$(1, 1)$ for $(3, 2)$ and $(2, 2)$ for $(3, 4)$—with no general analytical construction.

6. **Unexecuted $(2, 16)$ solve, overstated upward-shift explanation, and expander-like sparse fill-in barrier to exact rational extraction (§2.2, §4):**
   Because the sparse linear solve on $Q_4^{\mathrm{red}}(2)$ ($\le 1.48 \times 10^6$ reachable states) is unexecuted, the $(2, 16) \approx 0.2138787$ benchmark from the Research Goal is not quantitatively confirmed; moreover, the $\mathbb{F}_2$-twisted sign-flip mechanism of $\widetilde{Z}$ explains why $\mu(2, 16)$ generically deviates from $\frac{1}{2}\mu(2, 8) = 0.2125$, but does not by itself predict the *upward* sign or magnitude of the shift. Furthermore, independent sparse-LU profiling of the lower-level transient SCC of $A_{2, 4}$ ($3{,}288$ states) reveals expander-like fill-in ($116\times$ fill-in, $16.9\%$ dense). Scaling exact rational extraction to $Q_4^{\mathrm{red}}(2)$ ($\le 1.48 \times 10^6$ states) or $Q_3(6)$ ($108{,}032$ states, out-degree $36$) renders direct sparse LU over $\mathbb{Q}$ or $\mathbb{F}_p$ infeasible without further lumpability quotients, requiring HPC-scale matrix-free multimodular solvers over an unknown number of primes governed by the unknown denominator bit-length.

7. **Super-exponential state-space explosion blocking higher-$k$ ($k \ge 5$) and asymptotic $\mu(2, 2^k) = \Theta(2^{-k})$ testing (§4):**
   Independent calculations confirm quadratic bit-length growth $\log_2 |A_{2, 2^k}| = 34, 56, 82, 108, 143, 182$ for $k = 3, \dots, 8$ and rapid reachable-state expansion in $V_{2, 2^k}$ ($98\times$ from $k=1 \to 2$; $215\times$ from $k=2 \to 3$), pushing $Q_5^{\mathrm{red}}(2)$ to $\sim 10^8\text{--}10^9$ states and $Q_6^{\mathrm{red}}(2)$ to $\ge 10^{11}$ states, while $|K_k/B_k|$ grows as $2^{\Theta(k)}$ (reaching $2^{23}\text{--}2^{31}$ by $k = 6\text{--}8$). Consequently, the proposed quotient-extension machinery cannot computationally test the open conjectures on $k \ge 5$ basin structure or $\mu(2, 2^k) = \Theta(2^{-k})$ scaling beyond $k = 4\text{--}5$, and no analytical machinery is provided to address them.

---

### [MINOR]

1. **Ill-defined quotient notation $S_0 := \mathcal{B}_{2, 16}/H_4$ and ambiguous reuse of $H_3$ (§2.2):**
   In Section 2.2, $|H_4| = 2^{21}$ whereas $|\mathcal{B}_{2, 16}| = 2^{10}$, so $H_4 \not\subseteq \mathcal{B}_{2, 16}$ and the quotient $\mathcal{B}_{2, 16}/H_4$ does not exist (the image of $\mathcal{B}_{2, 16}$ in $Q_4(2) = A_{2, 16}/H_4$ is $(\mathcal{B}_{2, 16} + H_4)/H_4 \cong \mathcal{B}_{2, 16}/B_4$ of order $8$). In the same section, $H_3$ (defined in §2.1 as $\ker \Phi_3 \le K_3$) is reused to denote the locus $\widetilde{Z} \equiv 0 \pmod 2$ inside $Q_4^{\mathrm{red}}(2)$ without specifying the pullback or identification.

2. **Domain contradiction and logical redundancy in the $Q_4^{\mathrm{red}}(2)$ harmonic-uniqueness limitation (§2.2, §4):**
   Both Section 2.2 and Section 4 list confirming absence of extra closed SCCs / harmonic uniqueness in $\{\Phi_4 = 0\} \setminus \{0\}$ on $Q_4^{\mathrm{red}}(2)$ as an open task. However, $\Phi_4$ is defined only on $K_4$ and $H_4 = \ker \Phi_4$ has already been quotiented out in $Q_4(2)$, so the image of $K_4 \cap \{\Phi_4 = 0\}$ in $Q_4^{\mathrm{red}}(2)$ is just $\{0\}$. Moreover, under the surjective homomorphism $\pi: Q_4^{\mathrm{red}}(2) \twoheadrightarrow V_{2, 8}$, any closed SCC maps onto a closed SCC of $V_{2, 8}$ (only $\{0\}$ and the $151$-state trapping SCC), and $\pi^{-1}(0) = \{0, (0, 1)\}$ contains only two absorbing points, so uniqueness of the harmonic solution is already forced by the reported $V_{2, 8}$ SCC structure.

3. **Unqualified SCC domain and loose "unique absorbing state" wording in the Mauldin–Williams formula (§1.4):**
   Section 1.4 states $\dim_H(\text{non-bubble}) = \log_b(\rho_{\max})$ as the maximum spectral radius over all SCCs of $V_{b, m} \setminus \{0\}$ without restricting to SCCs *reachable from the framed root $s_0$*, as required by Mauldin–Williams (1988). In addition, describing $\mu = 1$ as having "unique absorbing state $0$" conflates a unique $1$-state absorbing fixed point with $\{0\}$ being the unique closed (terminal) SCC (in $(2, 8)$, $\{0\}$ is the unique $1$-state fixed point while a $151$-state closed SCC keeps $\mu < 1$).

4. **Incomplete causal inference for the no-$\mathbb{Z}_2$-lift obstruction (§2.1):**
   Claiming that no $\mathbb{Z}/4\mathbb{Z}$-valued or continuous $\mathbb{Z}_2$-valued conserved lift exists *because* the diagonal entry $P'(2, 2)[P(2, 2)]$ oscillates between $+1$ and $-1 \pmod 4$ ignores off-diagonal terms in the $P(2, 2)$ column. Direct computation in $\ker(A_{b, 16} \to A_{b, 4})$ for $b \in \{2, 6\}$ gives $(M_{0,0} - M_{0,1})(P(2, 2)) = 2P(1, 2) + 2P(2, 2)$, so ruling out a $\mathbb{Z}/4\mathbb{Z}$-lift requires additionally proving that any lift takes an even value on $P(1, 2)$. While SNF confirms coinvariant collapse to $\mathbb{Z}/2\mathbb{Z}$ for $b = 2$ ($k = 3..6$) and $b = 6$ ($k = 4$), the diagonal congruence alone does not prove the universal claim for arbitrary $b \equiv 2 \pmod 4, k \ge 3$.

5. **Undefined $\mathcal{F}_R$ and invalid $\mathrm{Ext}^1$ cokernel statement for infinite-rank $\mathcal{J}$ (§1.4):**
   Section 1.4 states that $\mathcal{J}_R / \mathcal{O}_{b, R}^\perp \hookrightarrow \mathrm{Hom}_R(\mathcal{O}_{b, R}, R)$ has cokernel $\mathrm{Ext}^1_R(\mathcal{F}_R / \mathcal{O}_{b, R}, R)$ without defining $\mathcal{F}_R$. Moreover, identifying this cokernel with $\mathrm{Ext}^1_R(\mathcal{F}_R / \mathcal{O}_{b, R}, R)$ requires $\mathcal{J}_R$ to be reflexive and $\mathrm{Ext}^1_R(\mathcal{F}_R, R) = 0$, which fails over $\mathbb{Z}$ for the infinite-rank free module $\mathcal{J}$ (whose dual $\mathbb{Z}^{\mathbb{N}}$ is not projective).

6. **Automaticity attribution and unbridged $[b, b]$-automaticity mechanisms (§1.1, §1.4):**
   Independent computation shows $R(0, 0) \notin \mathcal{O}_{3, 3}$, so 2D $[b, b]$-automaticity of $(P, R) \bmod p^k$ follows from finiteness of $A_{b, p^k}$ / $A'_{b, p^k}$ rather than $V_{b, p^k}$ (which only determines $\Omega = (P, T_0) \bmod p^k$). Furthermore, Section 1.1 connects to Salon's multivariate Christol theorem only via Frobenius when $b = p^r$, without noting that $[b, b]$-automaticity in the coprime $p \mid (b-1)$ regime arises by a non-Frobenius mechanism, nor clarifying whether $(P, R) \bmod p^k$ is genuinely non-$b$-automatic when $p \nmid b(b-1)$.

7. **Localized notation and derivation imprecisions in §1.2, §1.3, and §2.1:**
   * In §1.2, indices $(u, v)$ are reused for both shifted parent-jet coordinates ($0 \le u \le a+1, 0 \le v \le c+1$) and unshifted Cartier subscripts ($0 \le u \le a, 0 \le v \le c$), and the Newton-basis expansion of $g_s(d)$ is stated to yield the closed forms "for all $j \ge 0, 0 \le i \le j$", whereas $g_s(d)$ applies only to $j \ge 1, 1 \le i \le j$ ($i = 0$ comes from the partial block $k = q$ and $j = 0$ from $Y^0 = \mathrm{id}$, though the resulting formulas hold universally).
   * In §1.3, the unique-source minimality sketch omits the $a \ge 1, c \ge 1$ restrictions and strictly establishes minimality among *closed* ($M_{e, f}$-invariant) coordinate-aligned quotients rather than arbitrary coordinate-aligned quotients.
   * In §2.1, $c_{j-1}(b, j, 0, f_0) \bmod 2 = \mathbf{1}_{j=2}$ omits the $j \ge 2$ restriction (it fails at $j = 1$ for odd $f_0$, though $\Phi_k$ uses only $j \ge 2$), and calling $Q_3 \cong A_{b, 4} \times \mathbb{F}_2$ a "canonical" splitting fails to note that it is only a basis-dependent abelian-group splitting, not an $M_{e, f}$-equivariant dynamical splitting.

8. **Proof omissions and scope imprecisions in the $d \ge 3$ analysis (§3.1, §4):**
   * Section 4 lists "Model A closure/minimality" as analytically proved in-framework, whereas §3.1 supplies only a single-axis return-loop heuristic ($B^2 X_1 X_i U_i$) and finite Bellman–Ford checks for $d \in \{3, 4\}$, omitting the multi-axis simultaneous-increment argument.
   * For Model B when $p \mid b$, §3.1 attributes non-minimality specifically to "non-adjacent axes," whereas independent shortest-path computation at $d = 3, p = b = 2$ shows the bound is also strictly non-minimal on the coordinate's own axis (e.g., $w_{\max}^{(U_1)}(1, 0, 0) = 2 > 1$) and on the coupled adjacent axis at degree $\ge 2$ ($w_{\max}^{(U_1)}(0, 0, 2) = 2 > 1$). In addition, "no coordinate returns to itself in one composite sweep" holds for $d \ge 3$, not $d = 2$.
   * For Model B no-bubble restoration, no proof is supplied, §4 omits it from the provenance list, calling it "unconditional for all $d \ge 2$" omits the inherited coprime and boundary hypotheses, and attributing it solely to $\det(A) = (-1)^{d-1}$ invertibility is incomplete (the proof relies on the cyclic step-by-step elimination structure).

9. **Minor dynamical-reduction and provenance-boundary gaps (§2.2, §4):**
   * In §2.2, reaching $(0, 1) \in Q_3(6)$ proves $\mu(6, 8) < 1$ unconditionally, but concluding $\mu(6, 8) > 0$ also requires verifying $0 \in A_{6, 8}$ reachability or $\mathrm{basin}(B_3(6)) = \ker \Phi_3$ on $K_3(6)$ (confirmed independently, but omitted from the text's argument).
   * In §4, reducing $\mu(2, 2^k)$ to $Q_k$ for $k \ge 5$ from $\mathrm{basin}(B_k) = \ker \Phi_k$ additionally requires knowing that all states of $\mathcal{B}_{2, 2^{k-1}}$ reach $0 \in A_{2, 2^{k-1}}$ rather than containing a nonzero closed SCC.
   * Section 4 lists the harmonic-invariance reduction $Q_4(2) \to Q_4^{\mathrm{red}}(2)$ purely under "Analytically proved in-framework," blurring its reliance on the computational BFS $\mathrm{basin}(B_4) = \ker \Phi_4$ and explicit $\mathcal{B}_{2, 8}$ generators.

10. **Low novelty, geometric disconnect, and unstated curl convention in Section 3.2:**
    Decoupling $B$ from the geometric ray count $b - 1$ and setting $B$ nilpotent over $M_r(\mathbb{Z}/p^k\mathbb{Z})$ forces finite-rank truncation mechanically by nilpotency and departs from the geometric ray-crossing construction, adding limited structural novelty relative to Sections 1–2 and 3.1. Separately, the level-$2$ discrete-curl check reports fractions $5/9$ and $21/64$ without noting that the denominators $(b^2 - 1)^2$ exclude the bottom and right boundary strips.

11. **Dimensional explosion in $d \ge 3$ and unbounded parameter scope in Open Benchmark 2 (§3.1, §4):**
    Independent calculation confirms rapid dimensional explosion in $d \ge 3$ Model A jet groups ($d = 3$: $\log_2 |A| = 20, 72, 141$ for $k = 1, 2, 3$; $d = 4$: $\log_2 |A| = 56, 228, 490$), restricting HNF observability/Markov enumeration in $d \ge 3$ beyond $k = 1$. Likewise, testing whether every $b \equiv 2 \pmod 4$ reaches $(0, 1) \in Q_3(b)$ cannot be settled by finite-$b$ BFS alone and lacks an analytical proof.

12. **Omitted recent prime-power automaticity literature (§1.4, §4):**
    While citing Denef–Lipshitz (1987) and Rowland–Yassawi (2015, 2017), the proposal overlooks directly comparable recent literature on Cartier-operator state-space growth modulo $p^k$ and multivariate Christol theory—specifically Adamczewski–Bostan–Caruso (2023), Beukers (2024), and Rowland–Yassawi (2024).

## Individual Reviews

### Reason for Winning

The reference idea was considered superior to the competing proposals primarily because it got the core mathematics of the hardest regimes right—most notably the $(2, 16)$ cocycle, the $b \equiv 2 \pmod 4$ obstruction tower, and the higher-dimensional $(d-1)$-divisibility anomaly—while providing explicit, reproducible formulas and proper literature grounding.

Specifically, the reviewers highlighted the following decisive advantages:

1. **Exact, reproducible reduction of the $(2, 16)$ problem:**
   Where competing proposals left their $(2, 16)$ quotient unspecified, made sign errors in the invariant functional, conflated $\ker(A_{2, 16} \to A_{2, 8})$ with $\ker(V_{2, 16} \to V_{2, 8})$, or relied on irreproducible black-box quotients, the reference idea explicitly constructs the $30$-bit non-split extension $Q_4^{\mathrm{red}}(2) = Q_4(2)/\widetilde{\mathcal{B}}$ via harmonic invariance. It identifies the exact shifted coordinate $\widetilde{Z} = P(2, 2) - R(1, 2) \pmod 4$ and writes down all four modulo-$4$ cocycle equations, which were independently verified.

2. **Correct identification and universal structure of the $b \equiv 2 \pmod 4$ tower:**
   - It derives the exact arithmetic selection rule $b \equiv 2 \pmod 4$ via $v_p(\binom{b}{2}) = r - \mathbf{1}_{p=2}$, explaining why $(6, 8)$ traps while $(4, 32)$ does not—whereas competing ideas either overgeneralized trapping to all even bases or conjectured $b = 2$ was unique.
   - It provides an explicit closed-form formula for the universal $\mathbb{F}_2$-invariant $\Phi_k$ on $K_k$ for all $b \equiv 2 \pmod 4$ and $k \ge 3$, and establishes the exact quotient extension hierarchy $Q_k$ (canonically split at $k = 3$, non-split for all $k \ge 4$).
   - It correctly recognizes from $P'(2, 2)[P(2, 2)] \equiv 1 + 2(e_0 + f_0) \pmod 4$ that no $\mathbb{Z}/4\mathbb{Z}$-valued or continuous $\mathbb{Z}_2$-valued conserved lift exists on the $P(2, 2)$ coordinate, avoiding the false $\mathbb{Z}_2$-lift claims made by competing proposals.

3. **Closed-form Mahler–Cartier foundations and proved $p$-adic jet minimality:**
   It formulates the factored bivariate $b$-Mahler operator $M_y(y) M_x(x)$ cleanly modulo $(x^{b^{n+1}}, y^{b^{n+1}})$ (and as an exact power-series fixed point on framed grids), derives exact closed-form Newton-basis Cartier coefficients $c_i(b, j, s, f_0)$, and proves universal closure and coordinate-aligned minimality of $A_{b, p^k}$ ($p \mid b$) and $A'_{b, p^k}$ ($p \mid b - 1$) for all $k$, rather than relying on finite-tuple checks.

4. **Discovery of the $p \mid (b - 1)$ bubble-exclusion strip:**
   By unifying all three prime-power regimes under its asymmetric $p$-adic weights, the reference idea uncovers the bubble-exclusion strip $0 \le q < \lceil k/r' \rceil$ for $p \mid (b - 1)$ on arbitrary initial grids with $h(p, 0) \not\equiv 0 \pmod p$, stating the modulo-$p$ boundary condition accurately.

5. **Substantive higher-dimensional ($d \ge 3$) and cochain-complex engagement:**
   Extending the factored Mahler sweep to $d \ge 3$ cubical grids (Models A and B), it uncovers the $(d - 1)$-divisibility obstruction—explaining why $d = 2$ is exceptional and providing an explicit $(4, 2, 3)$ counterexample to the coprime no-bubble theorem in $d \ge 3$. It also explicitly tests and rules out cubical $1$-cochain / discrete curl invariance.

6. **Rigorous grounding in primary literature:**
   It consistently grounds its cross-disciplinary bridges in primary literature (including Salon 1986/1987, Allouche and Shallit 2003, Denef and Lipshitz 1987, Rowland and Yassawi 2015/2017 with the MSD/LSD distinction, Howell 1986, Mauldin and Williams 1988, and McIlroy 2023), directly satisfying a core requirement of the research goal.

## How this idea was made

**Derived from:**

- p-Adic Jet Trichotomy and Coordinate-Aligned Quotients Explain Conant Gasket Bubble Shares (`encouraging-cinder-bluebird`): `cosci/run-1/high-potential/p-adic-jet-trichotomy-and-coordinate-aligned-quotients-expla-f1a5f0c3.md`
- Use Factored b-Mahler Jets and Kernel Cocycles to Analyze Conant Gaskets (`upright-vermilion-peacock`): `cosci/run-1/high-potential/use-factored-b-mahler-jets-and-kernel-cocycles-to-analyze-co-8e546c65.md`
- Jet-space observability quotients and cocycles govern bubble shares in ray-crossing operators (`genial-sleek-koala`): `cosci/run-1/high-potential/jet-space-observability-quotients-and-cocycles-govern-bubble-cad3b65b.md`
- Use observability submodules and cocycle reductions to compute bubble shares (`merciful-clover-bear`): `cosci/run-1/abandoned/use-observability-submodules-and-cocycle-reductions-to-compu-940c3986.md`

**Ideas derived from this one:**

- Represent Ray-Crossing Prefix Sum Jets Using \\widehat{\\mathbb{G}}_m-Formal-Group Commutators (`faithful-sapphire-mussel`): `cosci/run-1/non-viable/represent-ray-crossing-prefix-sum-jets-using-widehat-mathbb-2490e886.md`

## References
<!-- citation_style: ieee -->

[154] [**Reasoning about the Conant Gasket - Dartmouth Digital Commons**](https://digitalcommons.dartmouth.edu/cgi/viewcontent.cgi?article=1392&context=cs_tr), *dartmouth.edu*.

[175] E. Rowland and R. Yassawi, [**Automatic congruences for diagonals of rational functions**](https://arxiv.org/abs/1310.8635), *arxiv.org*, 2013. 10.5802/jtnb.901

[342] [**Publications by MD McIlroy - Dartmouth**](https://mcilroy.cs.dartmouth.edu/pubs.html), *dartmouth.edu*.

[422] R. Burns, [**Asymptotic density of Motzkin numbers modulo small primes**](https://arxiv.org/abs/1611.04910), *arxiv.org*, 2016.

[423] E. Rowland, M. Stipulanti, and R. Yassawi, [**An elementary proof of Bridy's theorem**](https://arxiv.org/abs/2308.10977), *arxiv.org*, 2023. 10.1016/j.ffa.2025.102621

[429] V. Chousionis, D. Leykekhman, and M. Urbański, [**The dimension spectrum of graph directed Markov systems**](https://arxiv.org/abs/1802.01125), *arxiv.org*, 2018.

[430] S. Kaliszewski, A. Morgan, and J. Quigg, [**Ionescu's theorem for higher rank graphs**](https://arxiv.org/abs/1405.5922), *arxiv.org*, 2014.

[431] S. Yurkevich, [**Diagonal Representation of Algebraic Power Series: A Glimpse Behind the Scenes**](https://arxiv.org/abs/2010.14386), *arxiv.org*, 2020.

[499] C. Heuberger and D. Krenn, [**Asymptotic Analysis of Regular Sequences**](https://www.ncbi.nlm.nih.gov/pmc/articles/PMC7004440/), *Algorithmica*, 2018. 10.1007/s00453-019-00631-3

[501] K. Medynets and B. Solomyak, [**Second Order Ergodic Theorem for Self-Similar Tiling Systems**](https://arxiv.org/abs/1209.4073), *arxiv.org*, 2012.

[521] L. Schaeffer and J. Shallit, [**The Critical Exponent is Computable for Automatic Sequences**](https://arxiv.org/abs/1104.2303), *arxiv.org*, 2011. 10.4204/EPTCS.63.29

[657] [**"Reasoning about the Conant Gasket" by M. Douglas McIlroy - Dartmouth Digital Commons**](https://digitalcommons.dartmouth.edu/cs_tr/385/), *dartmouth.edu*.

[658] T. Hofmann and C. Fieker, [**Computing in quotients of rings of integers**](https://arxiv.org/abs/1612.09176), *arxiv.org*, 2016. 10.1112/S1461157014000291

[659] S. Birmpilis, G. Labahn, and A. Storjohann, [**A cubic algorithm for computing the Hermite normal form of a nonsingular integer matrix**](https://arxiv.org/abs/2209.10685), *arxiv.org*, 2022.

[660] J.-F. Biasse, C. Fieker, and T. Hofmann, [**On the computation of the HNF of a module over the ring of integers of a   number field**](https://arxiv.org/abs/1612.09428), *arxiv.org*, 2016. 10.1016/j.jsc.2016.07.027

[661] R. Reynolds, [**Extended Levett trigonometric series**](https://www.ncbi.nlm.nih.gov/pmc/articles/PMC12091840/), *PLOS One*, 2023. 10.1371/journal.pone.0320045

[662] R. Burns, [**Structure and asymptotics for Motzkin numbers modulo small primes using   automata**](https://arxiv.org/abs/1612.08146), *arxiv.org*, 2016.

[663] [**Prof. em. Jan Denef — Department of Mathematics - KU Leuven**](https://wis.kuleuven.be/algebra/publications/denef-jan), *kuleuven.be*.

[664] [**How to calculate the determinant of all-ones matrix minus the identity? \[duplicate\]**](https://math.stackexchange.com/questions/84206/how-to-calculate-the-determinant-of-all-ones-matrix-minus-the-identity), *stackexchange.com*.

