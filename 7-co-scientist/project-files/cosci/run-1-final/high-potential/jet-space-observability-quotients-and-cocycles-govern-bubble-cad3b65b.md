# Jet-space observability quotients and cocycles govern bubble shares in ray-crossing operators

**Goal:** Abstract & Intersectional Structure of the Conant Gasket
**Status:** HIGH POTENTIAL
**Review score:** 4.0 / 5
**Tournament record:** 11 won, 9 lost, 5 drawn of 25
**Generated on:** December 31, 2026

---

> ### Agent Insights
>
> The proposed framework offers a rigorous algebraic transformation that clarifies complex ray-crossing dynamics through finite observability quotients and localized linear maps. The mathematical derivations effectively unify distinct parameter regimes and resolve specific probability measures. However, several significant gaps remain, notably the analytical jump in the selective coupling proofs and the heavy reliance on ambient approximations rather than minimal quotients in specific kernel evaluations. Additionally, computational scalability limits prevent full verification for larger parameter settings, leaving certain asymptotic behaviors as open questions requiring refined techniques.

## Abstract

The proposed idea reformulates the $(b, m)$ ray-crossing operator by lifting cell states to an infinite iterated prefix-sum jet space on which level transitions act as coordinate- and level-independent linear maps, then passing to a minimal observability quotient $V_{b,m}$ whose zero element is the unique bubble state. Modulo prime powers $p^k$, this quotient unifies the operator's parameter regimes into expansive coprime ($p \nmid b(b-1)$, infinite-dimensional with no bubbles), boundary-contractive ($p \mid b-1$), and base-contractive ($p \mid b$) behaviors; whenever $\mathrm{rad}(m) \mid b$, $V_{b,m}$ is finite (bounded above by an explicit triangular-precision quotient $A_{b, p^k}$), establishing exact rationality of the bubble Lebesgue measure via finite-state Markov absorption and giving the non-bubble fractal's Hausdorff dimension as $\log_b(\rho(A_{\mathrm{trans}}))$ via a graph-directed IFS when $\{0\}$ is the sole absorbing component. Exploiting a $2$-adic valuation anomaly in $\binom{b}{2}$ when $b \equiv 2 \pmod 4$, the framework derives an exact $\mathbb{F}_2$-cocycle invariant that separates bubbles from a $151$-state trap to prove $\mu(2,8) = 17/40$, contrasts this with non-split extensions and deformed $\mathbb{F}_2$ invariants at higher $2^k$ versus trivial traps at odd primes (such as $\mu(3,27)=1$), and links the dynamics to bivariate matrix Mahler equations, 2D $[b,b]$-automaticity, profinite $\mathbb{Z}_p$-limits, and tiered computational predictions for $(2,16)$, $b \equiv 2 \pmod 4$, and odd-prime spectral invariance.

## Attributes

| Attribute | Value |
|---|---|
| Mathematical Framework | Finite-Ring CA |
| Evidence Strength | 4 |
| Correctness | 4 |
| Novelty | 4 |
| Feasibility | 3 |

## Core Hypothesis and Innovations

### Core Insight

```mermaid
flowchart TD
    A["Global (b, m) ray-crossing operator"] --> B["Lift cells to iterated prefix-sum jets J"]
    B --> C["Local linear maps M(e, f) and observability quotient V(b, m)"]
    C -->|"Prime p | m, p nmid b(b-1)"| D1["Expansive coupling: infinite O(b, p), no bubbles"]
    C -->|"Prime p | m, p | (b-1)"| D2["B = b-1 contracts mod p^k: 2D invertible at k=1, finite p-group for k>=2"]
    C -->|"rad(m) | b (e.g. m = p^k)"| D3["Powers of b contract mod p^k: finite V(b, m), rational bubble share"]
    D3 --> E1["p odd or 4 | b: no 1D kernel invariant at k = 2r+1"]
    D3 --> E2["b == 2 (mod 4): unique parity invariant Phi on K_3"]
    E1 --> F1["Unique absorbing state 0: share = 1, dim = log_b(rho)"]
    E2 --> F2["Kernel splits into 0 and 151-state trap: share = 17/40 at (2, 8)"]
    F2 --> F3["Higher 2^k lifts: non-split extensions and deformed F_2 invariants"]
```

---

### 1. Local Jet-Space Dynamics, the Observability Quotient, and the Three Regimes

#### Baseline Recurrence and Exact Locality
In the baseline construction (`co-scientist-brief.md`), fixing integers \(b \ge 2\) and \(m \ge 2\), the cumulative top-edge and left-edge sums \((P, R) \in (\mathbb{Z}/m\mathbb{Z})^2\) evolve from level \(n\) to level \(n+1\) at child \((bp + e, bq + f)\) (\(0 \le e, f < b\)) via
\[
R'(bp+e, bq+f) = T_e(p, q) = R(p, q) + B(XP)(p, q) + e P(p, q),
\]
\[
P'(bp+e, bq+f) = P(p, q) + B(Y T_e)(p, q) + f T_e(p, q),
\]
where \(B = b - 1\) and \(X, Y\) are strict prefix sums along rows and columns. A cell is a bubble if and only if \(P = 0\) and \(T_e = 0\) for all \(e\) in it and all its descendants; since \(T_e = T_0 + eP\), visibility is captured by the two functionals \(P\) and \(T_0 = R + BXP\).

Expanding \(R'\) and \(P'\) in the binomial basis \(\binom{e}{s_x}\binom{f}{s_y}\) (\(s_x, s_y \in \{0, 1\}\)) gives
\[
R'(bp+e, bq+f) = \binom{e}{0}\binom{f}{0}(R + BXP) + \binom{e}{1}\binom{f}{0} P,
\]
\[
P'(bp+e, bq+f) = \binom{e}{0}\binom{f}{0}(P + BYR + B^2 XYP) + \binom{e}{1}\binom{f}{0}(BYP) + \binom{e}{0}\binom{f}{1}(R + BXP) + \binom{e}{1}\binom{f}{1} P.
\]
By the one-dimensional polynomial-lift lemma in `co-scientist-brief.md`, for any sequence \(F\) at level \(n\) and \(s \in \{0, 1\}\), setting \(G(bk+f) = \binom{f}{s} F(k)\) yields, for every \(j \ge 1\),
\[
(Y^j G)(bq + f_0) = \sum_{i=0}^j c_i(b, j, s, f_0)\,(Y^i F)(q),
\]
with integer coefficients \(c_i\) independent of \(q\) and \(n\). Extending the lemma's polynomial-degree proof from \(s = 0\) (stated in `co-scientist-brief.md`) to \(s = 1\) gives the leading coefficients \(c_j(b, j, 0, f_0) = b^j\) and \(c_j(b, j, 1, f_0) = \binom{b}{2} b^{j-1}\) (with the \(j = 0\) convention \(c_0(b, 0, s, f_0) = \binom{f_0}{s}\)). Because strict prefix sums over empty index sets vanish, both the recurrence and the lift lemma hold unchanged along the top and left boundaries (\(p = 0\) or \(q = 0\)).

Since \(X'\) and \(Y'\) act independently on the two coordinates and commute, applying the 1D lift lemma along both axes expresses every iterated child prefix sum \((X'^a Y'^c P')(bp+e_0, bq+f_0)\) and \((X'^a Y'^c R')(bp+e_0, bq+f_0)\) as an exact \(\mathbb{Z}\)-linear combination of parent jets \((X^u Y^v P)(p, q)\) and \((X^u Y^v R)(p, q)\) with \(u \le a + 1\) and \(v \le c + 1\). Let \(\mathcal{J}_m = (\mathbb{Z}/m\mathbb{Z})^{\mathbb{N}^2 \times \{P, R\}}\) be the infinite jet space, and let \(\mathcal{F}_m = \bigoplus_{\mathbb{N}^2 \times \{P, R\}} \mathbb{Z}/m\mathbb{Z}\) be its finitely supported dual spanned by the coordinate functionals \(P_{a,c} = X^a Y^c P\) and \(R_{a,c} = X^a Y^c R\). The level-to-level update is then an exact family of \(b^2\) coordinate- and level-independent linear maps \(M_{e_0, f_0}: \mathcal{J}_m \to \mathcal{J}_m\) whose duals \(M_{e_0, f_0}^T\) preserve \(\mathcal{F}_m\).

#### The Minimal Observability Quotient \(V_{b,m}\)
Define the **observability submodule** \(\mathcal{O}_{b,m} \subseteq \mathcal{F}_m\) as the smallest \(\mathbb{Z}/m\mathbb{Z}\)-submodule containing \(P_{0,0}\) and \(T_0 = R_{0,0} + B P_{1,0}\) that is closed under all \(b^2\) pullbacks \(M_{e_0, f_0}^T\), and set \(V_{b,m} = \mathrm{Hom}_{\mathbb{Z}/m\mathbb{Z}}(\mathcal{O}_{b,m}, \mathbb{Z}/m\mathbb{Z})\). Because \(\mathbb{Z}/m\mathbb{Z}\) is a self-injective ring, [cite: 670] the canonical evaluation map induces an exact isomorphism \(V_{b,m} \cong \mathcal{J}_m / \mathcal{O}_{b,m}^\perp\) (both in the finite and infinite-dimensional cases, since \(\mathcal{O}_{b,m}\) lies in the finitely supported dual \(\mathcal{F}_m\)). By construction:
1. Each \(M_{e_0, f_0}\) descends to a well-defined linear map on \(V_{b,m}\).
2. A cell with projected state \(v \in V_{b,m}\) is a bubble modulo \(m\) if and only if \(\langle v, g \rangle = 0\) for all \(g \in \mathcal{O}_{b,m}\), i.e., if and only if \(v = 0 \in V_{b,m}\). Thus \(0 \in V_{b,m}\) is the **unique** bubble state.
3. For the framed unit square at level \(0\), the initial state \(s_0 \in V_{b,m}\) is the projection of the jet with \(P_{0,0} = R_{0,0} = 1\) and all higher prefix sums \(0\); it satisfies \(M_{0,0}(s_0) = s_0\).

By the Chinese Remainder Theorem, \(\mathcal{O}_{b,m} \cong \prod_{p^k \parallel m} \mathcal{O}_{b, p^k}\) and \(V_{b,m} \cong \prod_{p^k \parallel m} V_{b, p^k}\). A cell is a bubble modulo \(m\) if and only if it is simultaneously a bubble modulo every \(p^k \parallel m\) (though when \(m\) has multiple prime factors dividing \(b\), quantitative bubble shares depend on the coupled diagonal dynamics on \(\prod V_{b, p^k}\)).

#### Unification of the Three Divisibility Regimes
For any prime power \(m = p^k\), the structure of \(\mathcal{O}_{b, p^k}\) splits cleanly into three regimes:
1. **Expansive coprime regime (\(p \nmid b(b-1)\)):** Both \(B = b - 1\) and \(b^j\) are units modulo \(p\). Repeated pullbacks generate all \(Y^j P_{0,0}\) modulo \(p\), making \(\mathcal{O}_{b, p}\) infinite-dimensional. Any bubble modulo \(p\) (hence any bubble modulo \(p^k\)) must satisfy \(P(p, l) \equiv 0 \pmod p\) for all \(l \le q\), contradicting any starting picture with top edge \(h(p, 0) \not\equiv 0 \pmod p\). Conversely, relaxing the top edge so that \(h(p, 0) \equiv 0 \pmod p\) allows initial jets in \(\mathcal{O}_{b, p}^\perp\) and hence bubbles modulo \(p\) (though when \(p\) is a proper divisor of a composite \(m\), vanishing modulo \(p\) alone does not produce a bubble modulo \(m\)).
2. **Boundary-contractive coprime regime (\(p \mid (b-1)\)):** Here \(v_p(B) \ge 1\). At \(k = 1\), \(B \equiv 0 \pmod p\) kills all \(X\) and \(Y\) couplings, collapsing \(\mathcal{O}_{b, p} = \mathrm{span}_{\mathbb{F}_p}(P_{0,0}, R_{0,0})\) to a \(2\)-dimensional space on which the maps \((P, R) \mapsto (P + f(R + eP), R + eP)\) are invertible; the framed cell \((1, 1)\) never hits \((0, 0)\), whereas an initial cell with \((P, R) \equiv (0, 0) \pmod p\) is an immediate bubble modulo \(p\). For \(k \ge 2\), every upward-coupling term in \((R', P')\) carries a factor \(B\) or \(B^2\) (valuation at least \(v_p(B) \ge 1\)), so \(B\) itself contracts jet order modulo \(p^k\) and \(\mathcal{O}_{b, p^k}\) again truncates to a finite \(p\)-group (for instance, yielding a closed quotient of order \(256\) at \((b, m) = (3, 4)\)), while still forbidding bubbles from the framed cell because its mod-\(p\) projection never vanishes.
3. **Base-contractive non-coprime regime (\(p \mid b\), with \(r = v_p(b) \ge 1\)):** In the binomial expansion of \((R', P')\), terms with \(s_x = 1\) never introduce an extra \(X\), and terms with \(s_y = 1\) never introduce an extra \(Y\). Increasing jet order along an axis from \(j\) to \(j+1\) under \(M_{e,f}^T\) therefore occurs solely through \(s = 0\) upward-coupling terms—\(BXP\) in \(R'\), and \(BYR\), \(B^2 XYP\), \(eBYP\), \(fBXP\) in \(P'\)—each carrying a leading lift factor \(b^j\) of \(p\)-adic valuation \(r j\). Since \(b^j \equiv 0 \pmod{p^k}\) for all \(j \ge \lceil k/r \rceil\), no pullback can cross above jet order \(\lceil k/r \rceil\) along either axis. Hence \(\mathcal{O}_{b, m}\) and \(V_{b, m}\) are **finite** whenever \(\mathrm{rad}(m) \mid b\).

#### Rationality of Bubble Shares and Exact Fractal Dimension
Whenever \(\mathrm{rad}(m) \mid b\), finiteness of the reachable subset \(S \subseteq V_{b, m}\) has two immediate structural consequences:
- **Exact rationality:** Sampling a uniformly random point in \([0, 1]^2\) corresponds to i.i.d. uniform child indices \((e_n, f_n) \in \{0, \dots, b-1\}^2\), inducing a finite-state Markov chain on \(S\) with transition operator \((P_{\mathrm{MC}} h)(x) = \frac{1}{b^2}\sum_{e,f} h(M_{e,f}(x))\) on \(\mathbb{Q}^S\). The Lebesgue measure \(\mu(b, m)\) of the union of all bubbles equals the absorption probability into the unique bubble state \(0 \in S\), which solves a finite linear system over \(\mathbb{Q}\) and is therefore an exact rational number.
- **Exact Hausdorff dimension:** When \(\{0\}\) is the unique absorbing strongly connected component (SCC) of \(S\), \(\mu(b, m) = 1\) and the non-bubble complement is the limit set of a graph-directed iterated function system (GD-IFS) on the transient states \(S \setminus \{0\}\), with similarity contraction ratio \(1/b\) along every directed edge \((e, f)\). Two technical prerequisites for the Mauldin–Williams (1988) dimension theorem [cite: 140] hold automatically: (i) the transient subgraph has no sinks, because \(M_{e,f}(u) = 0\) for all \(e, f\) forces \(u \in \mathcal{O}_{b,m}^\perp\) and hence \(u = 0 \in V_{b,m}\); and (ii) parallel edges in the labeled multigraph preserve the graph-directed open set condition on disjoint-interior base-\(b\) subsquares. Consequently, whenever \(\log_b(\rho(A_{\mathrm{trans}})) > 1\) (so countable \(1\)-dimensional boundary overlaps along grid lines do not affect Hausdorff dimension), the non-bubble fractal has exact Hausdorff dimension \(\dim_H = \log_b(\rho(A_{\mathrm{trans}}))\), where \(\rho(A_{\mathrm{trans}})\) is the spectral radius of the transient adjacency matrix.

---

### 2. Coordinate-Aligned Scaling, Verified Invariants, and the Even-Base Valuation Anomaly

#### Upper-Envelope Scaling via the Coordinate-Aligned Quotient \(A_{b, p^k}\)
While \(V_{b, p^k}\) is the minimal observable state space, its size and jet-order profile are tightly bounded from above by the minimal **coordinate-aligned** (diagonal) finite quotient \(A_{b, p^k}\) of the free jet group. For \(p \mid b\) with \(r = v_p(b) \ge 1\) and \(k \ge 1\), define the triangular-valuation precision profile
\[
w_P(a, c) = \max\!\left(0,\; k - r\!\left(\binom{a}{2} + \binom{c}{2}\right)\right), \qquad
w_R(a, c) = \max\!\left(0,\; k - r\!\left(\binom{a+1}{2} + \binom{c}{2}\right)\right),
\]
and set
\[
A_{b, p^k} = \bigoplus_{a, c \ge 0} \left(\mathbb{Z}/p^{w_P(a,c)}\mathbb{Z} \;\oplus\; \mathbb{Z}/p^{w_R(a,c)}\mathbb{Z}\right).
\]
The triangular deficits arise directly from the tightest upward couplings in \(P'\): \(f B(XP)\) at \((c=0, f_0=1)\) couples \(P_{a,0}\) to \(P_{a+1,0}\) with valuation \(ra\); \(e B(YP)\) at \((a=0, e_0=1)\) couples \(P_{0,c}\) to \(P_{0,c+1}\) with valuation \(rc\); \(f R\) at \((c=0, f_0=1)\) couples \(P_{a,0}\) to \(R_{a,0}\) with valuation \(ra\); and \(B(YR)\) and \(B^2(XYP)\) (across all \(a, c \ge 0\)) couple \(P_{a,c}\) to \(R_{a,c+1}\) and \(P_{a+1,c+1}\) with valuation \(r(a+c)\). Direct breadth-first closure of all exact integer subdivision coefficients (including all non-leading terms \(u < a, v < c\) and all \(R'\) couplings) confirms both closure and coordinate-aligned minimality of \(A_{b, p^k}\) across 11 prime-power and composite tuples \((b, p, r, k) \in \{(2,2,1,6), (3,3,1,6), (4,2,2,6), (5,5,1,6), (8,2,3,7), (6,2,1,5), (6,3,1,5), (12,2,2,5), (12,3,1,5), (10,2,1,5), (10,5,1,5)\}\) and up to \(k = 16\).

Because \(V_{b, p^k}\) is a quotient of \(A_{b, p^k}\) (obtained by dividing out unobservable linear combinations), \(A_{b, p^k}\) provides explicit asymptotic complexity bounds: active jet generators occupy the quarter-disk \(\binom{a}{2} + \binom{c}{2} < k/r\), so the generator count scales as \(N_k \sim \pi k / r\), the bit-length scales as \(\log_p |A_{b, p^k}| \sim \frac{\pi}{2} k^2 / r\) (hence \(|V_{b, p^k}| \le |A_{b, p^k}| = p^{\Theta(k^2/r)}\)), and every single-step kernel \(K_k(A) = \ker(A_{b, p^k} \to A_{b, p^{k-1}}) \cong \mathbb{F}_p^{N_k}\) is an elementary abelian \(p\)-group.

#### Verified Finite-State Invariants Across \((b, m)\)
Direct symbolic computation of \(\mathcal{O}_{b, m}\) via Smith/Howell normal form, [cite: 671, 672] reachable-state breadth-first search from the framed root \(s_0\), Tarjan SCC decomposition, [cite: 673] and sparse eigenvalue computation establishes the following invariants (all entries verified independently from first principles):

| \((b, m)\) | Generators of \(\mathcal{O}_{b, m}\) | \(\log_p \lvert V_{b, m} \rvert\) (vs. \(\log_p \lvert A_{b, m} \rvert\)) | Reachable states in \(V_{b, m}\) | Closed SCCs (size, type) | Bubble share | Transient \(\rho\) / \(\dim_H\) |
| :--- | :---: | :---: | :---: | :--- | :---: | :---: |
| \((2, 2)\) | 6 (all ord 2) | 6 (6) | 35 | \((1, \text{bubble})\) | \(1\) | \(3.84937692\dots\) / \(1.94462494\dots\) |
| \((2, 4)\) | 11 (6 ord 4, 5 ord 2) | 17 (19) | 3,444 | \((1, \text{bubble})\) | \(1\) | \(3.84937692\dots\) / \(1.94462494\dots\) |
| \((2, 8)\) | 12 (6 ord 8, 5 ord 4, 1 ord 2) | 29 (34) | 739,032 | \((1, \text{bubble})\), \((151, \text{trap})\) | \(17/40\) | Non-bubble has measure \(23/40\) |
| \((3, 3)\) | 4 (all ord 3) | 4 (6) | 65 | \((1, \text{bubble})\) | \(1\) | \(8.34003745\dots\) / \(1.93067903\dots\) |
| \((3, 9)\) | 10 (4 ord 9, 6 ord 3) | 14 (19) | 25,909 | \((1, \text{bubble})\) | \(1\) | — |
| \((3, 27)\) | 12 (4 ord 27, 6 ord 9, 2 ord 3) | 26 (34) | not enumerated | \((1, \text{bubble})\) in kernel | \(1\) | — |
| \((5, 5)\) | 4 (all ord 5) | 4 (6) | 625 | \((1, \text{bubble})\) | \(1\) | \(24.36950163\dots\) / \(1.98412899\dots\) |

Three structural phenomena emerge directly from this data:
1. **Even-base valuation anomaly:** For any odd prime \(p \mid b\), \(v_p(\binom{b}{2}) = v_p(b) = r\), so both \(s = 0\) and \(s = 1\) leading lift coefficients (\(b^j\) and \(\binom{b}{2} b^{j-1}\)) have \(p\)-adic valuation at least \(r j\). For any even base \(b\) with \(p = 2\), however, \(v_2(\binom{b}{2}) = r - 1 < r\), allowing \(s = 1\) linear child-index terms to survive one extra \(2\)-adic precision level. This widens the observability module whenever \(2 \mid b\): \(\mathcal{O}_{p, p}\) needs only \(4\) generators (\(P, T_0, YP, Y T_0\)) for \(p \in \{3, 5\}\) (versus \(6\) in \(A_{p,p}\)), whereas \(\mathcal{O}_{2, 2}\) requires all \(6\) generators (retaining \(XP\) and \(XYP\)).
2. **OEIS A328078 match and \((2, 4)/(2, 2)\) spectral invariance:** For the baseline Conant gasket \((2, 2)\), the transient spectral radius \(\rho \approx 3.8493769207\) (\(\dim_H \approx 1.9446249429\)) equals the square of the dominant root of the empirical OEIS A328078 generating-function denominator \(1 - x - 2x^2 + 2x^3 - 4x^4 + 4x^6 - 4x^7\) (accounting for A328078 counting half-generations). Moreover, \(\rho(A_{\mathrm{trans}}(2, 4)) = \rho(A_{\mathrm{trans}}(2, 2))\). Because \(\pi: V_{2, 4} \twoheadrightarrow V_{2, 2}\) is a finite-to-one deterministic (right-resolving) graph factor map with identical edge labels, the fiber over any nonzero mod-\(2\) SCC automatically has relative spectral radius \(1\); the nontrivial content of the verified equality is that the fiber over the mod-\(2\) bubble state, \(\ker(\pi) \setminus \{0\}\), also has spectral radius at most \(\rho(A_{\mathrm{trans}}(2, 2))\) (attaining \(3.84937692\dots\) on a \(34\)-state SCC inside \(\ker(\pi)\)).
3. **Odd-prime stability at \((3, 27)\):** Exhaustive Tarjan SCC analysis over all \(3^{12} = 531{,}441\) states of \(\ker(V_{3, 27} \to V_{3, 9})\) shows \(0\) nonzero \(M_{e,f}\)-invariant \(\mathbb{F}_3\)-functionals and a unique closed SCC \(\{0\}\). Combined with \(\mu(3, 9) = 1\), this proves \(\mu(3, 27) = 1\) without needing to enumerate all reachable states of \(V_{3, 27}\).

---

### 3. Exact Mechanism of the \((2, 8)\) Phase Transition and the \(b \equiv 2 \pmod 4\) Selection Rule

#### Exact Cocycle Proof of \(17/40\) at \((2, 8)\)
Smith normal form computation shows \(\mathcal{O}_{2, 8} \cong (\mathbb{Z}/8\mathbb{Z})^6 \oplus (\mathbb{Z}/4\mathbb{Z})^5 \oplus (\mathbb{Z}/2\mathbb{Z})\), whose unique order-\(2\) cyclic summand is generated by
\[
\Phi = 4(X + 1) Y^2 T_0 = 4(X^2 Y^2 P + X Y^2 R + X Y^2 P + Y^2 R) \pmod 8.
\]
Let \(\pi_3: V_{2, 8} \twoheadrightarrow V_{2, 4}\) be reduction modulo \(4\), with kernel \(K = \ker(\pi_3) = V_{2, 8}[2]\) of cardinality \(2^{12} = 4{,}096\). Because every state of \(V_{2, 4}\) reaches \(0\) (verified by exhaustive backward BFS, so \(\mu(2, 4) = 1\) holds even for arbitrary starting pictures), almost every cell in \((2, 8)\) enters \(K\) at an almost-surely finite stopping time \(\tau\).

Exhaustive computation over all \(4{,}096\) states of \(K\) establishes two exact facts:
- \(K\) contains **exactly two** closed SCCs: the bubble state \(\{0\}\) (size \(1\)) and a non-bubble trap (size \(151\)).
- On \(K\), \(\Phi\) is the **unique** nonzero linear functional invariant under all four child maps \(M_{e, f}\) (\(e, f \in \{0, 1\}\)); it evaluates to \(0\) on \(\{0\}\) and to \(4\) on all \(151\) states of the trap, and every state in \(K\) with \(\Phi = 0\) reaches \(\{0\}\) with probability \(1\).

Thus \(\Phi\) strictly separates bubbles from trapped cells on \(K\). (Note that on \(K\), \(\Phi\) agrees with the two-term representative \(4(X^2 Y^2 P + X Y^2 R) \pmod 8\), which differs from \(\Phi\) on all of \(V_{2, 8}\) by \(4 Y^2 T_0 \in 2\mathcal{O}_{2, 8}\) and therefore has distinct global cocycle increments.) For \(\Phi = 4(X + 1)Y^2 T_0 \pmod 8\), direct pullback computation on all of \(V_{2, 8}\) yields four exact affine \(\mathbb{F}_2\)-cocycle identities:
\[
\begin{aligned}
M_{0,0}^T(\Phi) - \Phi &\equiv 4\,(Y T_0 + Y^2 R) \pmod 8, \\
M_{0,1}^T(\Phi) - \Phi &\equiv 4\,(X Y T_0 + Y R + Y^2 R) \pmod 8, \\
M_{1,0}^T(\Phi) - \Phi &\equiv 0 \pmod 8, \\
M_{1,1}^T(\Phi) - \Phi &\equiv 4\,(X + 1) Y T_0 \pmod 8.
\end{aligned}
\]
Every right-hand side is \(2\) times an order-\(2\) functional already lying in \(\mathcal{O}_{2, 4}\), so its value modulo \(8\) depends solely on \(\pi_3(s) \in V_{2, 4}\). Hence the pair \((\pi_3(s), \Phi(s))\) defines an exact group-homomorphic quotient \(V_{2, 4} \times \mathbb{F}_2\) of \(V_{2, 8}\) with at most \(2 \times 3{,}444 = 6{,}888\) reachable states (compared to \(739{,}032\) in \(V_{2, 8}\)). Solving the resulting sparse linear absorption system over \(\mathbb{Q}\) yields **\(\mu(2, 8) = 17/40\)** identically (with the signed expectation taking only \(13\) distinct rational values with denominators dividing \(20\), even though minimal forward partition-refinement lumping of \(V_{2, 4}\) reduces \(3{,}444\) states only to \(1{,}694\) classes).

This also completes the proof of the empirical observation in `co-scientist-brief.md` ("cell fates are decided by the parity of \(X^2 Y^2 P\) once all other prefix sums of order at most \(2\) are even"): although that mod-\(2\) condition defines a \(64\)-state subset of \(V_{2, 4}\) (\(42\) reachable, only \(1\) of which lies in \(K\)), direct check shows this \(64\)-state subset is forward-invariant under all four \(M_{e, f}\) and annihilates all four cocycle increments above, so \(\Phi \equiv 4 X^2 Y^2 P \pmod 8\) is already conserved upon entering it.

#### The Exact \(b \equiv 2 \pmod 4\) Arithmetic Selection Rule
Why does a conserved parity invariant appear at \((2, 8)\) yet vanish at \((3, 27)\), \((5, 125)\), and \((4, 32)\)? For any \(b \ge 2\) and prime \(p \mid b\) with \(r = v_p(b) \ge 1\), the coordinate \(X^2 Y^2 P\) first attains positive precision in \(A_{b, p^k}\) at \(k = 2r + 1\) (since \(w_P(2, 2) = \max(0, k - 2r)\)). On the single-step kernel \(K_{2r+1} = \ker(A_{b, p^{2r+1}} \to A_{b, p^{2r}})\), the self-coupling coefficient of \(X^2 Y^2 P\) inside \((X^2 Y^2 P)'\) comes from \(B^2(XYP)\) in \(P'\) and equals
\[
B^2 \, c_1(b, 2, 0, e_0)\, c_1(b, 2, 0, f_0) \pmod p, \qquad
c_1(b, 2, 0, f_0) = b f_0 + \binom{b}{2} \equiv \binom{b}{2} \pmod b.
\]
Because \(p \nmid B\) and \(v_p(\binom{b}{2}) = r - \mathbf{1}_{p=2}\), this self-coupling coefficient is nonzero modulo \(p\) **if and only if \(p = 2\) and \(r = 1\), i.e., \(b \equiv 2 \pmod 4\)**.

Direct linear-algebraic computation of the common \(1\)-eigenspace of \(\{M_{e,f}\}\) on the single-step kernel confirms this selection rule across all tested bases:
- **\(b \equiv 2 \pmod 4\):** Dimension \(1\) on \(K_3\) for both \((2, 8)\) and \((6, 8)\), spanned in both cases by \(X^2 Y^2 P + X Y^2 R \pmod 2\).
- **Odd primes and \(4 \mid b\):** Dimension \(0\) (with \((X^2 Y^2 P)' \equiv 0\) identically on \(K_{2r+1}\)) for \((3, 27)\), \((5, 125)\), \((4, 32)\), and \((6, 27)\), and also dimension \(0\) on the higher kernels of \((3, 81)\), \((5, 25)\), and \((5, 125)\).

#### Higher \(2\)-Adic Lifts: Non-Split Extensions and Deformed Single-Step Invariants
Lifting beyond \((2, 8)\) reveals a subtler algebraic structure than a direct product or a rigid \(\mathbb{Z}_2\)-valued invariant:
1. **Verified kernel splitting at \((2, 16)\):** Exhaustive computation on \(\ker(V_{2, 16} \to V_{2, 8})\) (\(2^{17} = 131{,}072\) states) confirms the exact same kernel geometry: a unique nonzero \(M_{e,f}\)-invariant \(\mathbb{F}_2\)-functional (the lifted \(2^1\)-bit of \(\Phi\)), exactly two closed SCCs (sizes \(1\) and \(151\)), and \(0\) intermediate-probability states. Moreover, the cocycle increment of this lifted bit factors through \(V_{2, 8}\), defining an exact quotient \(Q\) of order \(2|V_{2, 8}|\). However, because \(\Phi \pmod 2\) is already nonzero on \(V_{2, 8}\), \(Q\) is a **non-split** abelian group extension \(0 \to \mathbb{F}_2 \to Q \to V_{2, 8} \to 0\) rather than a direct product \(V_{2, 8} \times \mathbb{F}_2\).
2. **Obstruction to a \(\mathbb{Z}_2\)-valued conserved lift and order-\(5\) deformation at \((2, 32)\):** Smith normal form computation of the coinvariants of the multi-step kernel \(\ker(A_{2, 2^k} \to A_{2, 4})\) yields \(\mathbb{Z}/2\mathbb{Z}\) (not \(\mathbb{Z}/2^{k-2}\mathbb{Z}\)) for every \(k \in \{3, 4, 5, 6\}\): on \(e_{P(2,2)}\), the diagonal entry of \(M_{00}\) is \(25 \equiv 1 \pmod 4\) whereas in \(M_{01}\) and \(M_{10}\) it is \(31 \equiv 3 \pmod 4\), obstructing any conserved \(\mathbb{Z}/4\mathbb{Z}\)-linear functional on \(\ker(V_{2, 16} \to V_{2, 4})\). Furthermore, on the single-step kernel \(\ker(V_{2, 32} \to V_{2, 16})\), the bare two-term functional \(\Phi\) acquires four order-\(5\) jet terms under pullback and ceases to be invariant; nevertheless, a **unique** \(1\)-dimensional \(M_{e,f}\)-invariant \(\mathbb{F}_2\)-functional persists at both \(k = 5\) (\((2, 32)\)) and \(k = 6\) (\((2, 64)\)) after deforming \(\Phi\) by higher-order jet corrections.

---

### 4. Exact Cross-Disciplinary Correspondences: Matrix Mahler Systems, 2D Automaticity, and Profinite Limits

1. **Exact Bivariate Matrix Mahler System over \(\mathbb{Z}[[x, y]]\):** Extending the framed recurrence from the finite \(b^n \times b^n\) grid to the infinite quadrant \(\mathbb{N}^2\) (starting from \(F_0(x, y) = (1, 1)^T\), which agrees with level \(n\) modulo \((x^{b^n}, y^{b^n})\)), let \(F_n(x, y) = (P_n(x, y), R_n(x, y))^T \in \mathbb{Z}[[x, y]]^2\). Because \(X\) and \(Y\) act as multiplication by \(x/(1-x)\) and \(y/(1-y)\), summing the recurrence over \(0 \le e, f < b\) yields an exact \(2 \times 2\) triangular matrix Mahler functional equation over \(\mathbb{Z}[[x, y]]\):
   \[
   F_{n+1}(x, y) = [b]_x [b]_y \begin{pmatrix} 1 & \frac{y[b-1]_y}{(1-y)[b]_y} \\ 0 & 1 \end{pmatrix} \begin{pmatrix} 1 & 0 \\ \frac{x[b-1]_x}{(1-x)[b]_x} & 1 \end{pmatrix} F_n(x^b, y^b), \qquad [k]_x = \frac{1-x^k}{1-x}.
   \]
   The two triangular factors directly encode the sequential order in which vertical and horizontal rays are added.
2. **2D \([b, b]\)-Automaticity vs. Multiplicative Independence:** When \(\mathrm{rad}(m) \mid b\), the finite quotient \(V_{b, m}\) with initial state \(s_0\) satisfying the prolongability condition \(M_{0,0}(s_0) = s_0\) is an explicit deterministic top-down linear tree automaton generating the level-\(n\) arrays \((P, R) \pmod m\). By the multidimensional kernel characterization of Salon (1986; exposited in Allouche and Shallit 2003), [cite: 163] the limiting quadrant array modulo \(m\) is a 2D \([b, b]\)-automatic sequence. By contrast, when \(L \mid m\) and \(L \nmid b(b-1)\), the subdivision base \(b\) and field characteristic \(L\) are multiplicatively independent and \(\mathcal{O}_{b, L}\) is infinite-dimensional, placing the \((b, L)\) system outside the Christol–Salon algebraic/automaticity equivalence [cite: 172, 674] and explaining why no single standard automaticity theorem yields the coprime no-bubble theorem at once. (Similarly, \(F_\infty(x, y)\) is a \(b\)-Mahler series rather than an algebraic power series over \(\mathbb{Z}_p\), distinguishing its prime-power truncation mechanism from the Denef–Lipshitz 1987 and Rowland–Yassawi 2015 Cartier-operator automaticity of algebraic series and rational diagonals. [cite: 159] (leaning accurate))
3. **Commutative Rings and Profinite \(\mathbb{Z}_p\)-Dynamics:** Because the jet-space matrices \(M_{e,f}\) have integer entries, they act on \(\mathcal{J}_R\) and descend to \(\mathcal{J}_R / \mathcal{O}_{b, R}^\perp\) over any commutative ring \(R\). Over a non-self-injective ring such as \(\mathbb{Z}\) or \(\mathbb{Z}_p\), [cite: 675] (leaning accurate) the evaluation map \(\mathcal{J}_R / \mathcal{O}_{b, R}^\perp \hookrightarrow \mathrm{Hom}_R(\mathcal{O}_{b, R}, R)\) is generally only injective with cokernel \(\mathrm{Ext}^1_R(\mathcal{F}_R / \mathcal{O}_{b, R}, R)\) (which is nonzero at \(b = 2\) due to \(2\)-torsion in \(\mathcal{F}_R / \mathcal{O}_{2, R}\)). For \(p \mid b\) or \(p \mid (b-1)\), the compatible surjections \(V_{b, p^{k+1}} \twoheadrightarrow V_{b, p^k}\) instead form a canonical inverse system whose profinite limit \(\widehat{V}_{b, p} = \varprojlim_k V_{b, p^k}\) carries a continuous action of \(\widehat{M}_{e, f}\). For the framed unit square, hitting \(0 \in \widehat{V}_{p, p}\) at any finite level would produce a \(\mathbb{Z}\)-bubble and contradict the coprime no-bubble theorem modulo any prime \(L \nmid p\); thus the measure of finite-level \(\mathbb{Z}_p\)-bubbles is identically \(0\), whereas the measure of points converging to \(0\) in the profinite topology equals the non-increasing limit \(\lim_{k \to \infty} \mu(p, p^k)\).

---

### 5. Tiered Predictions, Scalability Limits, and Falsification Criteria

#### Provenance and Scalability Bottleneck
Exact locality of \(M_{e,f}\), finiteness of \(V_{b, m}\) when \(\mathrm{rad}(m) \mid b\), rationality of \(\mu(b, m)\), the GD-IFS Hausdorff dimension formula, the bivariate matrix Mahler equation, and the \(b \equiv 2 \pmod 4\) self-coupling selection rule are algebraically proved. The state counts, SCC decompositions, transient spectral radii, \(\mu(2, 8) = 17/40\), \(\mu(3, 27) = 1\), the \((2, 16)\) kernel-splitting theorem, and the coinvariant/deformation results through \(k = 6\) are verified by direct computation. The primary computational bottleneck is the \(p^{\Theta(k^2/r)}\) state-space explosion (\(|V_{2, 2^k}| = 2^{17}, 2^{29}, 2^{46}, 2^{65}, 2^{84}\) for \(k = 2, \dots, 6\)) combined with giant transient SCCs (e.g., \(93.9\%\) of reachable states in \(A_{2, 4}\) lie in one SCC), which renders raw reachable-state enumeration intractable for \(k \ge 5\). To remain directly testable, we organize our untested predictions into three tiers by computational tractability:

#### Tier 1: Directly Executable Linear-Algebra and Small-Graph Tests
- **Prediction 1 (Persistence of \(1\)-dimensional deformed invariants for \(b = 2\)):** For every \(k \ge 3\), the single-step kernel \(\ker(V_{2, 2^{k+1}} \to V_{2, 2^k})\) has a \(1\)-dimensional common \(1\)-eigenspace under \(\{M_{e,f}\}\) over \(\mathbb{F}_2\), spanned by a uniquely deformed functional \(\Phi_k\). *Executable test:* Compute the joint \(1\)-eigenspace on \(K_k\) over \(\mathbb{F}_2\) (linear algebra of dimension \(N_k \sim \pi k\), tractable for \(k \le 20\)); finding dimension \(0\) or \(\ge 2\) at any \(k \ge 7\) falsifies this prediction.
- **Prediction 2 (Extension of the \(b \equiv 2 \pmod 4\) selection rule and odd-prime spectral invariance):** (a) The joint \(1\)-eigenspace on \(K_3(A_{b, 8})\) has dimension \(1\) for every \(b \equiv 2 \pmod 4\) (testable immediately for \(b = 10, 14, 18\)), and dimension \(0\) on \(K_k\) for odd primes \(p \ge 3\) and \(4 \mid b\) across testable \(k\). (b) At \((3, 9)\) (\(25{,}909\) reachable states), the transient spectral radius satisfies \(\rho(A_{\mathrm{trans}}(3, 9)) = \rho(A_{\mathrm{trans}}(3, 3)) \approx 8.34003745\), testing whether the \((2, 4)/(2, 2)\) kernel-fiber spectral invariance extends to odd primes. *Falsification:* A strict inequality \(\rho(A_{\mathrm{trans}}(3, 9)) > \rho(A_{\mathrm{trans}}(3, 3))\) proves that the mod-\(3\) bubble fiber generates strictly higher topological entropy at \((3, 9)\).

#### Tier 2: Medium-Scale Exact Rational Cocycle Solves
- **Prediction 3 (Universal \(b \equiv 2 \pmod 4\) trapping at \(m = 8\)):** Every framed \((b, 8)\) gasket with \(b \equiv 2 \pmod 4\) has a strictly positive-measure trapping set and exact rational bubble share \(\mu(b, 8) < 1\). *Executable test at \(b = 6\):* Check whether \(V_{6, 4}\) collapses to unique reachable bubble state \(0\) and solve the reduced cocycle system on \(V_{6, 4} \times \mathbb{F}_2\) (at most \(\sim 1.08 \times 10^5\) reachable states); finding \(\mu(6, 8) = 1\) (for example, if all reachable trajectories enter \(K_3\) with \(\Phi = 0\)) falsifies universal \(b \equiv 2 \pmod 4\) trapping.
- **Prediction 4 (Exact rational share for \((2, 16)\) via the non-split extension):** Solving the sparse absorption system on the non-split extension \(0 \to \mathbb{F}_2 \to Q \to V_{2, 8} \to 0\) (at most \(\sim 1.48 \times 10^6\) reachable states, feasible via multi-modular sparse linear algebra or high-precision iterative refinement) will recover the exact rational value of \(\mu(2, 16)\) matching the empirical \(\approx 0.2138787\) in `co-scientist-brief.md` and directly measure the entry-bit bias \(\mu(2, 16)/\mu(2, 8) \approx 0.5032\).

#### Tier 3: Open Analytical Obstructions Beyond Finite Enumeration
- **Open Problem (Profinite convergence measure \(\lim_{k \to \infty} \mu(2, 2^k)\) and odd-prime rigidity):** Because each single-step kernel \(K_k\) at \(b = 2\) carries a deformed \(\mathbb{F}_2\)-invariant \(\Phi_k\) rather than a rigid \(\mathbb{Z}_2\)-valued lift, determining whether \(\lim_{k \to \infty} \mu(2, 2^k) = 0\) (and whether \(\mu(2, 2^k)\) decays geometrically) requires deriving a closed-form algebraic expression for \(\Phi_k\) and bounding the entry-bit bias of \(\Phi_k\) on \(K_k\) away from \(1\). Conversely, for odd primes \(p \ge 3\) and \(4 \mid b\), while \(\mu(3, 3) = \mu(3, 9) = \mu(3, 27) = 1\) and all tested kernels lack \(1\)-dimensional invariants, proving \(\mu(p, p^k) = 1\) for all \(k\) remains open and would be falsified if any higher-dimensional forward-invariant subspace avoiding \(\{0\}\) emerges inside \(\ker(V_{p, p^{k+1}} \to V_{p, p^k})\).

## Evidence and Assessment

## Key Strengths

1. **Exact Localization of a Nonlocal Operator via Jet-Space Observability**
   - The proposal rigorously transforms the nonlocal $(b, m)$ prefix-sum recurrence into a coordinate- and level-independent family of $b^2$ linear maps $M_{e, f}$ on the infinite jet space $\mathcal{J}_m$, and defines the minimal observability quotient $V_{b, m} = \mathrm{Hom}_{\mathbb{Z}/m\mathbb{Z}}(\mathcal{O}_{b, m}, \mathbb{Z}/m\mathbb{Z}) \cong \mathcal{J}_m / \mathcal{O}_{b, m}^\perp$.
   - Independent first-principles symbolic and numerical verification confirms the baseline recurrence (including sequential vertical-then-horizontal ray addition and boundary behavior at $p = 0, q = 0$), the binomial expansion, the 1D polynomial-lift lemma (including $s = 1$ leading coefficients $\binom{b}{2} b^{j-1}$), exact locality of $M_{e, f}$ with order bounds $u \le a+1, v \le c+1$, the self-injectivity isomorphism, the prolongability identity $M_{0,0}(s_0) = s_0$, and the Chinese Remainder Theorem decomposition $V_{b, m} \cong \prod_{p^k \parallel m} V_{b, p^k}$.

2. **Clean Unification of All Three Prime-Power Regimes and Exact Structural Consequences**
   - The observability submodule $\mathcal{O}_{b, p^k}$ unifies the expansive coprime regime ($p \nmid b(b-1)$, infinite-dimensional $\mathcal{O}_{b, p}$), the boundary-contractive coprime regime ($p \mid (b-1)$, 2D invertible at $k = 1$ and finite $p$-group for $k \ge 2$, independently verified as order $256$ at $(3, 4)$), and the base-contractive non-coprime regime ($p \mid b$, finite $V_{b, m}$ whenever $\mathrm{rad}(m) \mid b$).
   - Finiteness when $\mathrm{rad}(m) \mid b$ yields exact rationality of $\mu(b, m)$ via a finite Markov chain on the reachable set $S \subseteq V_{b, m}$, and links the non-bubble complement to a graph-directed iterated function system (GD-IFS) whose Mauldin–Williams Hausdorff dimension $\dim_H = \log_b(\rho(A_{\mathrm{trans}}))$ (when $\log_b(\rho) > 1$) matches the empirical growth rate of OEIS A328078.

3. **Complete Algebraic Resolution of $\mu(2, 8) = 17/40$ and Verification of the Multi-Parameter Invariant Table**
   - The proposal resolves the $(2, 8)$ problem from `co-scientist-brief.md` via an exact structural reduction rather than brute-force enumeration. Independent first-principles computation verifies every step: $\mathcal{O}_{2, 8} \cong (\mathbb{Z}/8\mathbb{Z})^6 \oplus (\mathbb{Z}/4\mathbb{Z})^5 \oplus (\mathbb{Z}/2\mathbb{Z})$ with order-$2$ generator $\Phi = 4(X+1)Y^2 T_0 \pmod 8$; exhaustive backward BFS on $V_{2, 4}$ ($131{,}072$ states) confirming almost-sure entry into $K = \ker(V_{2, 8} \to V_{2, 4})$ ($4{,}096$ states); exact splitting of $K$ into two closed SCCs ($\{0\}$ and a $151$-state trap) separated by $\Phi$; all four affine $\mathbb{F}_2$-cocycle identities; reduction to $V_{2, 4} \times \mathbb{F}_2$ ($6{,}888$ reachable states); exact rational solution $\mu(2, 8) = 17/40$ ($13$ distinct values with denominators dividing $20$, minimal forward lumping to $1{,}694$ classes); and proof of the brief's empirical $X^2 Y^2 P$ parity criterion via the forward-invariant $64$-state subgroup of $V_{2, 4}$.
   - Every entry in the Section 2 invariant table across $(2,2)$, $(2,4)$, $(2,8)$, $(3,3)$, $(3,9)$, $(3,27)$, and $(5,5)$—including generator counts, $\log_p |V_{b,m}|$ vs. $\log_p |A_{b,m}|$, reachable state counts ($35$, $3{,}444$, $739{,}032$, $65$, $25{,}909$, $625$), closed SCCs, transient spectral radii/Hausdorff dimensions, $(2,4)/(2,2)$ spectral invariance (including the $34$-state SCC in $\ker(\pi)$), and $\mu(3, 27) = 1$ via exhaustive $531{,}441$-state kernel SCC analysis—is independently confirmed.

4. **Genuinely Novel Arithmetic-Dynamical Discoveries and Cross-Disciplinary Grounding**
   - The identification of the $2$-adic valuation anomaly $v_2(\binom{b}{2}) = v_2(b) - 1 < v_2(b)$, the resulting $b \equiv 2 \pmod 4$ anomaly at $k = 2r + 1$, the non-split abelian group extension $0 \to \mathbb{F}_2 \to Q \to V_{2, 8} \to 0$ at $(2, 16)$ (independently verified, including the $131{,}072$-state kernel splitting into closed SCCs of sizes $1$ and $151$ with $0$ intermediate-probability states), the multi-step coinvariant obstruction $\mathbb{Z}/2\mathbb{Z}$ for $k = 3, 4, 5, 6$, and the persistence of uniquely deformed $1$-dimensional $\mathbb{F}_2$-invariant functionals at $k = 5, 6$ (and on $K_k(A_{2, 2^k})$ through $k = 12$) represent genuine structural insights well beyond prior Conant-gasket literature.
   - The factored $2 \times 2$ triangular bivariate matrix Mahler functional equation over $\mathbb{Z}[[x, y]]$ is independently verified and encodes the sequential ray-addition order directly, while cleanly distinguishing the operator from Christol–Salon and Denef–Lipshitz / Rowland–Yassawi settings.
   - Tier 1 predictions are sharply falsifiable and immediately executable; independent computation confirms Prediction 2b ($\rho(A_{\mathrm{trans}}(3, 9)) = \rho(A_{\mathrm{trans}}(3, 3)) \approx 8.3400374506$) and the dual eigenspace dimensions in Prediction 2a across $b \in \{2, 6, 10, 14, 18\}$ and tested odd-prime / $4 \mid b$ cases. (Tier 2 Predictions 3 and 4—specifically $\mu(6, 8) < 1$ and the exact rational value of $\mu(2, 16)$ on $Q$—were not independently executed and remain unverified.)

---

## Prioritized Issues

### [CRITICAL]
No critical flaws found.

---

### [MAJOR]

1. **Logical Gap and Overclaimed Proof Status for the "$b \equiv 2 \pmod 4$ Selection Rule"**
   - **Location:** Section 3 (*The Exact $b \equiv 2 \pmod 4$ Arithmetic Selection Rule*) and Section 5 (*Provenance*).
   - **Issue & Evidence:** Section 5 lists "the $b \equiv 2 \pmod 4$ self-coupling selection rule" as algebraically proved, and Section 3 presents it as explaining why a conserved parity invariant exists at $(2, 8)$ yet vanishes at $(3, 27)$, $(5, 125)$, and $(4, 32)$. However, the algebraic argument in Section 3 evaluates only a single diagonal matrix entry: the self-coupling coefficient $B^2 \binom{b}{2}^2 \pmod p$ of $X^2 Y^2 P$ inside $(X^2 Y^2 P)'$ on $K_{2r+1}(A_{b, p^{2r+1}})$. Non-vanishing of one diagonal entry for $b \equiv 2 \pmod 4$ does not prove that off-diagonal terms cancel uniformly across all $b^2$ pullbacks $M_{e,f}^T$ to yield a genuine $1$-dimensional invariant, nor does vanishing of that single diagonal entry for odd $p$ or $4 \mid b$ rule out a common $1$-eigenvector supported on other coordinates of $K_{2r+1}$. This gap is reflected internally by Section 5's Prediction 2a, which still treats the general eigenspace dimension for $b = 10, 14, 18$ and odd $p$ / $4 \mid b$ as an untested conjecture.

2. **Unjustified Substitution of the Ambient Quotient $A_{b, p^k}$ for the Minimal Quotient $V_{b, p^k}$ in Kernel-Invariant Claims and Prediction 1**
   - **Location:** Section 3 (*Selection Rule*) and Section 5 (*Tier 1: Predictions 1 and 2a*).
   - **Issue & Evidence:** Prediction 1 is stated for the observability kernel $\ker(V_{2, 2^{k+1}} \to V_{2, 2^k})$, yet its proposed executable test specifies $\mathbb{F}_2$ linear algebra of dimension $N_k \sim \pi k$ on $K_k$, which actually tests the ambient kernel $K_k(A_{2, 2^k})$. Because $V_{b, p^k}$ is a strict quotient of $A_{b, p^k}$ (e.g., $\log_2 |V_{2, 8}| = 29 < 34 = \log_2 |A_{2, 8}|$), an invariant functional on $K_k(A)$ governs bubble trapping only if it lies in $\mathcal{O}_{b, p^k}$ and descends non-trivially to $\ker(V_{b, p^k} \to V_{b, p^{k-1}})$—which cannot be verified by $\mathbb{F}_p$ linear algebra on $K_k(A)$ alone and requires computing $\mathcal{O}_{b, p^k}$ over $\mathbb{Z}/p^k\mathbb{Z}$. The same gap affects Section 3's selection-rule analysis and Prediction 2a, which compute eigenspaces on $K_3(A_{b, 8})$ without establishing for general $b \equiv 2 \pmod 4$ that the resulting functional descends non-trivially to $V_{b, 8}$.

3. **Underestimated Computational Complexity of Exact Rational Recovery for $\mu(2, 16)$ (Prediction 4) and Poor Scalability of the Cocycle Reduction**
   - **Location:** Section 3 (*Higher $2$-Adic Lifts*) and Section 5 (*Tier 2: Prediction 4*).
   - **Issue & Evidence:** Prediction 4 describes solving the sparse absorption system on the non-split extension $0 \to \mathbb{F}_2 \to Q \to V_{2, 8} \to 0$ (up to $\sim 1.48 \times 10^6$ reachable states) as "medium-scale" and "feasible via multi-modular sparse linear algebra or high-precision iterative refinement" to recover the exact rational value of $\mu(2, 16)$. Three substantiated bottlenecks contradict this characterization:
     - *Severe LU fill-in:* Direct sparse LU testing (`scipy.sparse.linalg.splu`) on the much smaller baseline $V_{2, 4}$ ($N = 3{,}444$ states, $\text{nnz} = 17{,}110$) already produces $\text{nnz}(L + U) = 2{,}147{,}874$—a **$125.5\times$ fill-in ratio** ($18.11\%$ dense). At $N \sim 1.48 \times 10^6$, expander-like connectivity precludes direct sparse LU and mod-$p$ Dixon lifting due to terabyte-scale memory blowup.
     - *Cost and unbounded prime count for Krylov solvers:* Multi-modular Wiedemann/Lanczos avoids fill-in but requires $\sim 10^{13}$ modular operations per prime at $N = 1.48 \times 10^6$, with no a priori bound on the denominator bit-length of $\mu(2, 16)$ to bound the number of primes needed.
     - *Non-certifiability of iterative refinement:* High-precision floating-point iterative refinement can estimate $\mu(2, 16)$ numerically, but cannot prove an exact rational value without reconstructing and exactly verifying the full $1.48 \times 10^6$-entry rational solution vector.
   - More broadly, because the lifted extension $Q \to V_{2, 2^{k-1}}$ still inherits the full reachable state space of $V_{2, 2^{k-1}}$ ($|V_{2, 2^k}| = 2^{17}, 2^{29}, 2^{46}, 2^{65}, 2^{84}$), the cocycle reduction hits the same combinatorial wall by $k = 4, 5$ and leaves the baseline's general $m = 2^k$ share problem unresolved.

---

### [MINOR]

1. **Unproved All-$k$ Closure of $A_{b, p^k}$ and Overstated Lower-Bound Notation for $|V_{b, p^k}|$**
   - **Location:** Section 2 (*Upper-Envelope Scaling*) and Section 5 (*Provenance and Scalability Bottleneck*).
   - **Issue & Evidence:** Closure and coordinate-aligned minimality of $A_{b, p^k}$ under all non-leading lift terms are supported in the text only by finite breadth-first checks on 11 tuples up to $k = 16$, yet Section 2 asserts unconditionally that $V_{b, p^k}$ is a quotient of $A_{b, p^k}$ and uses this to claim the general all-$k$ bound $|V_{b, p^k}| \le |A_{b, p^k}| = p^{\Theta(k^2/r)}$. (Independent algebraic verification confirms universal closure is mathematically true, so this is an epistemic/expositional gap rather than a mathematical falsehood.) Additionally, Section 5 refers to "$p^{\Theta(k^2/r)}$ state-space explosion" for $|V_{b, p^k}|$, whereas only an upper bound $p^{O(k^2/r)}$ (and not a general $p^{\Omega(k^2/r)}$ lower bound) is established for $|V_{b, p^k}|$.

2. **Incorrect Claim That $V_{b, m}$ Generates $(P, R) \pmod m$**
   - **Location:** Section 4.2 (*2D $[b, b]$-Automaticity*).
   - **Issue & Evidence:** The proposal states that $V_{b, m}$ is an explicit deterministic top-down linear tree automaton generating the level-$n$ arrays $(P, R) \pmod m$. This is false whenever $R_{0,0} \notin \mathcal{O}_{b, m}$. Specifically, at $(b, m) = (3, 3)$, $\mathcal{O}_{3, 3} = \mathrm{span}_{\mathbb{F}_3}(P, T_0, YP, YT_0)$ omits $XP$ and hence $R = T_0 - 2XP$; independent simulation confirms that at level $1$, cells $(0, 0)$, $(1, 0)$, and $(2, 0)$ have the identical state $(1, 1, 0, 0) \in V_{3, 3}$ while having distinct values $R = 1, 2, 0 \pmod 3$. Thus $V_{b, m}$ generates $(P, T_0) \pmod m$, not $(P, R) \pmod m$ (though $(P, R) \pmod m$ remains 2D $[b, b]$-automatic via $A_{b, m}$).

3. **Primal vs. Dual Action Confusion and Indexing Errors in Kernel Eigenspace Statements**
   - **Location:** Section 3 (*Selection Rule*) and Section 5 (*Tier 1: Predictions 1 and 2a*).
   - **Issue & Evidence:** The text refers to the "common $1$-eigenspace of $\{M_{e,f}\}$ on the single-step kernel" and identifies its basis as a functional ($X^2 Y^2 P + X Y^2 R \pmod 2$ or $\Phi_k$). Independent computation over $\mathbb{F}_2$ shows that the primal common $1$-eigenspace of $\{M_{e,f}\}$ (invariant states) has dimension $0$ for $(2, 2^k)$ ($k = 2, \dots, 12$) and $(b, 8)$ ($b \in \{2, 6, 10, 14, 18\}$); only the dual pullback action $\{M_{e,f}^T\}$ (invariant functionals) has dimension $1$. Furthermore, Prediction 1 shifts the kernel index by $1$ ("For every $k \ge 3$, $\ker(V_{2, 2^{k+1}} \to V_{2, 2^k})$" starts at $m = 16$ instead of $m = 8$), and Section 3's phrase "on the higher kernels of $(3, 81)$, $(5, 25)$, and $(5, 125)$" duplicates $(5, 125)$ and mislabels $(5, 25)$ ($K_2$, below $K_{2r+1} = K_3$) as a higher kernel.

4. **Inaccuracies in the $(2, 32)$ Deformation Description**
   - **Location:** Section 3 (*Higher $2$-Adic Lifts*, point 2).
   - **Issue & Evidence:** The statement that *"on the single-step kernel $\ker(V_{2, 32} \to V_{2, 16})$, the bare two-term functional $\Phi$ acquires four order-$5$ jet terms under pullback"* contains three factual slips: (i) $\Phi$ was defined earlier as a four-term functional $4(X+1)Y^2 T_0$, distinct from its two-term representative $4(X^2 Y^2 P + X Y^2 R)$; (ii) independent Howell-normal-form membership testing over $\mathbb{Z}/32\mathbb{Z}$ shows that none of the bare representatives lie in $\mathcal{O}_{2, 32}$, so the bare functional is not well-defined on $\ker(V_{2, 32} \to V_{2, 16})$ and the pullback actually occurs on $K_5(A_{2, 32})$; and (iii) the four acquired terms are $16 R_{1,3}, 16 R_{2,2}, 16 P_{2,3}, 16 P_{3,2} \pmod{32}$, of which only two ($P_{2,3}, P_{3,2}$) have total jet order $5$ while $R_{1,3}$ and $R_{2,2}$ have total jet order $4$.

5. **Omitted Precision Threshold in the Even-Base Widening Claim**
   - **Location:** Section 2 (*Verified Finite-State Invariants*, point 1).
   - **Issue & Evidence:** The text claims that $v_2(\binom{b}{2}) = r - 1 < r$ *"widens the observability module whenever $2 \mid b$."* Independent computation shows that for $r = v_2(b) \ge 2$ and $1 \le k \le r - 1$, $\binom{b}{2} \equiv 0 \pmod{2^k}$ and no widening occurs: $\mathcal{O}_{4, 2}$, $\mathcal{O}_{8, 2}$, and $\mathcal{O}_{8, 4}$ each have $4$ generators, matching odd-prime bases. The widening activates only once $k \ge r$.

6. **Incomplete Proof Steps for the GD-IFS Hausdorff Dimension Formula**
   - **Location:** Section 1 (*Exact Hausdorff dimension*) and Section 5 (*Provenance*).
   - **Issue & Evidence:** Although Section 5 lists the GD-IFS Hausdorff dimension formula as algebraically proved, Section 1 omits two required steps: (i) proving prerequisite (i) (no sinks) requires showing that the base observability functionals $P_{0,0}$ and $T_0$ lie in $\sum_{e,f} M_{e,f}^T(\mathcal{O}_{b,m})$ (using $b \ge 2$), without which $M_{e,f}(u) = 0\ \forall e,f$ does not automatically force $u \in \mathcal{O}_{b,m}^\perp$; and (ii) the text conflates the root component $K_{s_0}$ with the full GD-IFS attractor $\bigcup_{v \in S \setminus \{0\}} K_v$ and omits the reducibility/reachability argument needed to apply Mauldin–Williams (1988) when $S \setminus \{0\}$ is not strongly connected (as occurs at $(2, 4)$).

7. **Terminological Error in the OEIS A328078 Root Comparison**
   - **Location:** Section 2 (*Verified Finite-State Invariants*, point 2).
   - **Issue & Evidence:** Section 2 states that $\rho \approx 3.8493769207$ equals the square of the *"dominant root"* of the generating-function denominator $P(x) = 1 - x - 2x^2 + 2x^3 - 4x^4 + 4x^6 - 4x^7$. The dominant (largest-modulus) roots of $P(x)$ are a complex pair of modulus $\approx 1.13539$. The value $\approx 1.96198291$ (whose square is $\rho$) is the reciprocal of the smallest-modulus root ($\approx 0.50968844$) of $P(x)$—equivalently, the dominant root of the reciprocal polynomial $x^7 - x^6 - 2x^5 + 2x^4 - 4x^3 + 4x - 4$.

8. **Overstated Causal Branch in the Core Insight Diagram**
   - **Location:** *Core Insight* Mermaid flowchart (`E1 --> F1`).
   - **Issue & Evidence:** The flowchart connects `E1` (*"p odd or 4 | b: no 1D kernel invariant at k = 2r+1"*) directly to `F1` (*"Unique absorbing state 0: share = 1, dim = log_b(rho)"*). This overstates what is established: Section 5 explicitly classifies $\mu(p, p^k) = 1$ for odd $p$ or $4 \mid b$ as an open problem (verified only through $(3, 27)$ and $(5, 5)$, and untested for $4 \mid b$), and the diagram omits the threshold condition $\log_b(\rho) > 1$ required for $\dim_H = \log_b(\rho)$.

9. **Omitted Specification of $Q$ and Inaccurate State-Count Estimate / Fill-In Risk in Tier 2 Predictions**
   - **Location:** Section 5 (*Tier 2: Predictions 3 and 4*).
   - **Issue & Evidence:** For Prediction 3, the stated bound of "at most $\sim 1.08 \times 10^5$ reachable states" in $V_{6, 4} \times \mathbb{F}_2$ is unexplained and inaccurate (independent BFS yields $30{,}720$ reachable states in $V_{6, 4}$, hence $61{,}440$ in $V_{6, 4} \times \mathbb{F}_2$, while $2|V_{6, 4}| = 262{,}144$); moreover, while numerical estimation is fast, exact rational solving at $(6, 8)$ with $36$ transitions per state faces substantial sparse LU fill-in and rational swell without a lumping reduction. For Prediction 4, the proposal omits the explicit cocycle increment formulas defining the non-split extension $Q \to V_{2, 8}$, requiring full reconstruction of the $V_{2, 16}$ kernel machinery prior to running the test.

10. **Localized Algebraic, Notational, and Literature-Grounding Imprecisions**
    - **Regime 1 (Section 1):** The symbol $p$ is reused simultaneously for the prime modulus and the column coordinate in $P(p, l) \equiv 0 \pmod p$ and $h(p, 0) \not\equiv 0 \pmod p$; additionally, the converse wording implies that $h(p, 0) \equiv 0 \pmod p$ alone yields initial jets in $\mathcal{O}_{b, p}^\perp$, whereas $T_0$ and higher jets must also vanish.
    - **Section 3 cocycle and lift wording:** (i) Claiming every cocycle RHS is "$2$ times an order-$2$ functional" overlooks that the $(1, 0)$ RHS is $0$ (order $1$, dividing $2$); (ii) writing "a $64$-state subset of $V_{2, 4}$ ($42$ reachable, only $1$ of which lies in $K$)" conflates $0 = \pi_3(K) \in V_{2, 4}$ with $K \subset V_{2, 8}$; (iii) justifying non-splitting of $Q$ via "$\Phi \pmod 2$ is already nonzero on $V_{2, 8}$" is imprecise because $\Phi = 4(X+1)Y^2 T_0$ vanishes identically modulo $2$ (the actual condition is $\Phi \notin 2\mathcal{O}_{2, 8}$, i.e., $2\tilde{\Phi} \notin 4\mathcal{O}_{2, 16}$); and (iv) citing the diagonal mismatch $25 \equiv 1$ vs. $31 \equiv 3 \pmod 4$ on $e_{P(2,2)}$ as obstructing a conserved $\mathbb{Z}/4\mathbb{Z}$-linear functional on $\ker(V_{2, 16} \to V_{2, 4})$ is incomplete as a standalone proof because it omits off-diagonal terms in $(M_{01} - M_{00}) e_{P(2,2)}$.
    - **Section 4 ($\mathrm{Ext}^1_R$ and Mahler reference class):** Stating that $\mathrm{Ext}^1_R(\mathcal{F}_R / \mathcal{O}_{2, R}, R)$ over $\mathbb{Z}$ or $\mathbb{Z}_p$ is nonzero due to $2$-torsion omits the restriction $p = 2$ (for odd primes $p$, $2$ is a unit in $\mathbb{Z}_p$, so no $2$-torsion exists). Separately, Section 4 omits the standard reference class of $b$-regular sequences and their Mahler-type functional equations (Allouche–Shallit 1992; Becker 1994), which contextualizes why $F_\infty$ lacks a finite-rank $\mathbb{Z}$-kernel despite finite mod-$p^k$ automaticity.
    - **Section 5 (Tier 3 Open Problems):** Open Problem 1 conflates one proposed proof strategy with mathematical necessity (asserting that determining $\lim_{k \to \infty} \mu(2, 2^k) = 0$ *requires* a closed-form $\Phi_k$ and entry-bit bias bounds) while omitting the prerequisite that $\ker(V_{2, 2^{k+1}} \to V_{2, 2^k})$ continues to split cleanly into $\{0\}$ and $\Phi_k$-separated trap(s) for all $k$. Open Problem 2 states that $\mu(p, p^k) = 1$ would be falsified by a *"higher-dimensional forward-invariant subspace avoiding $\{0\}$"* inside $\ker(V_{p, p^{k+1}} \to V_{p, p^k})$, which is impossible because every linear subspace contains $\{0\}$ (falsification requires a reachable forward-invariant *subset*, such as a nontrivial closed SCC or nonzero affine coset, avoiding $\{0\}$).

## Individual Reviews

### Reason for Winning

The reference proposal was consistently favored over competing ideas because it paired the shared jet-space observability framework with verified algebraic and computational results, avoided refuted conjectures, and provided deeper, well-grounded cross-disciplinary bridges:

1. **Accurate Diagnosis of the $2$-Adic Tower at $(2, 16)$ and Beyond:**
   - Competing proposals frequently extrapolated the $(2, 8)$ mechanism into false structures—such as a direct product $V_{2,8} \times \mathbb{F}_2$, an order-$2$ signed-expectation cocycle at $(2, 16)$, or a rigid $\mathbb{Z}_2$-valued conserved lift.
   - The reference proposal instead identified the true algebraic structure verified by computation: a **non-split** abelian group extension $0 \to \mathbb{F}_2 \to Q \to V_{2,8} \to 0$ at $(2, 16)$, a $\mathbb{Z}/2\mathbb{Z}$ coinvariant obstruction ruling out any rigid $\mathbb{Z}_2$-valued conserved lift, and the necessity of higher-order jet deformations to preserve a unique $1$-dimensional $\mathbb{F}_2$-invariant $\Phi_k$ at $(2, 32)$ and $(2, 64)$.

2. **Exact Arithmetic Selection Rule ($b \equiv 2 \pmod 4$) via $A_{b, p^k}$:**
   - Several competing ideas overgeneralized the even-base $2$-adic valuation drop $v_2(\binom{b}{2}) = v_2(b) - 1 < v_2(b)$ to all even bases $b \ge 2$, leading to predictions of traps at $b = 4$ that are directly refuted by computation ($\mu(4, 2) = \mu(4, 4) = \mu(4, 8) = \mu(4, 16) = 1$).
   - By introducing the coordinate-aligned upper-envelope quotient $A_{b, p^k}$ with its triangular-valuation precision profile, the reference proposal isolated the exact $b \equiv 2 \pmod 4$ selection rule, cleanly separating $b \equiv 2 \pmod 4$ from both $4 \mid b$ and odd primes.

3. **Minimal Observability Quotient ($V_{b, m}$) and Verified Computations:**
   - Formulating the dynamics on the minimal observability quotient $V_{b, m}$ (where $\{0\}$ is the unique bubble state) while using $A_{b, p^k}$ as an explicit complexity bound enabled concrete, verified proofs—such as proving $\mu(3, 27) = 1$ via an exhaustive $531{,}441$-state Tarjan SCC check on $\ker(V_{3, 27} \to V_{3, 9})$, solving $\mu(2, 8) = 17/40$ exactly over $\mathbb{Q}$, and proving the $64$-state closure step for the baseline's empirical $X^2 Y^2 P$ parity rule.
   - In contrast, several competitors relied on refuted predictions (e.g., expecting $(3, 27)$ to trap or $V_{2, 4}$ to lump to a tiny chain), undefined or unreproducible quotients, or non-minimal state spaces that hit combinatorial walls earlier.

4. **Richer, Literature-Grounded Cross-Disciplinary Bridges:**
   - The reference proposal explicitly connected the non-bubble complement to graph-directed iterated function systems (GD-IFS) and Mauldin–Williams Hausdorff dimensions (matching OEIS A328078 and uncovering $(2, 4)/(2, 2)$ and $(3, 9)/(3, 3)$ spectral invariance).
   - It derived an exact $2 \times 2$ factored triangular bivariate matrix Mahler functional equation over $\mathbb{Z}[[x, y]]$ reflecting the sequential ray-addition order.
   - It grounded its automaticity, Mahler, and profinite $\mathbb{Z}_p$ correspondences in primary literature (Salon, Allouche–Shallit, Denef–Lipshitz, Rowland–Yassawi, Mauldin–Williams) and properly accounted for the $\mathrm{Ext}^1_R$ obstruction over non-self-injective rings like $\mathbb{Z}$ and $\mathbb{Z}_p$, avoiding the informal analogies and misstatements of Christol–Salon or Dwork-crystal theory found in competing proposals.

5. **Crisp, Tiered, and Executable Predictions:**
   - While sharing the same fundamental $p^{\Theta(k^2/r)}$ scalability barrier at $(2, 16)$ and beyond, the reference proposal organized its untested claims into transparent tiers. Its Tier 1 predictions—such as $\mathbb{F}_2$ linear-algebra checks on $K_k$ and the $(3, 9)/(3, 3)$ spectral-invariance test—are immediately executable and diagnostic.

## How this idea was made

**Derived from:**

- Observability Submodules and Cocycle Reduction Explain the 17/40 Bubble Share (`prudent-delta-giraffe`): `cosci/run-1/abandoned/observability-submodules-and-cocycle-reduction-explain-the-1-5f8d1bfc.md`
- Use a p-adic jet trichotomy to explain the 17/40 bubble share (`nice-marigold-snail`): `cosci/run-1/abandoned/use-a-p-adic-jet-trichotomy-to-explain-the-17-40-bubble-shar-2a5a29e0.md`

**Ideas derived from this one:**

- Use p-Adic Jet Quotients to Analyze Conant Gasket Bubble Coverage (`jaunty-butter-emu`): `cosci/run-1/high-potential/use-p-adic-jet-quotients-to-analyze-conant-gasket-bubble-cov-36a8aae4.md`
- Study Nielsen transvections and nilpotent cocycle automaticity in the Conant gasket (`respectful-fiery-roadrunner`): `cosci/run-1/abandoned/study-nielsen-transvections-and-nilpotent-cocycle-automatici-b387935a.md`

## References
<!-- citation_style: ieee -->

[140] W. Abram and J. C. Lagarias, [**p-adic path set fractals and arithmetic**](https://arxiv.org/abs/1210.2478), *arxiv.org*, 2012. 10.4171/JFG/2

[159] E. Rowland and R. Yassawi, [**Algebraic power series and their automatic complexity II: modulo prime powers**](https://arxiv.org/abs/2408.00750), *arxiv.org*, 2024.

[163] Y. Hu, [**On a family of 2-automatic sequences generating algebraic continued fractions in characteristic 2**](https://arxiv.org/abs/2301.12350), *arxiv.org*, 2023.

[172] [**Automatic sequences and transcendence, Lecture 4**](http://www-igm.univ-mlv.fr/~perrin/Enseignement/Master2014-15/Lecture4/lecture4.pdf), *univ-mlv.fr*.

[670] [**Injective module - Wikipedia**](https://en.wikipedia.org/wiki/Injective_module), *wikipedia.org*.

[671] R. Sarkar and T. J. Yoder, [**The qudit Pauli group: non-commuting pairs, non-commuting sets, and structure theorems**](https://arxiv.org/abs/2302.07966), *arxiv.org*, 2023. 10.22331/q-2024-04-04-1307

[672] R. A. Moy, J. Schmurr, and J. Varlack, [**Monodromy Groups of Dessins d'Enfant on Rational Polygonal Billiards Surfaces**](https://arxiv.org/abs/2306.01633), *arxiv.org*, 2023.

[673] R. E. Tarjan and U. Zwick, [**Finding Strong Components Using Depth-First Search**](https://arxiv.org/abs/2201.07197), *arxiv.org*, 2022.

[674] [**automaticity and invariant measures of linear cellular automata - Open Research Online**](https://oro.open.ac.uk/67147/1/automatic%20sequences%20and%20LCA.pdf), *open.ac.uk*.

[675] E. Momtahan, [**Remarks On $\aleph_0$-Injectivity**](https://arxiv.org/abs/0910.1995), *arxiv.org*, 2009.

