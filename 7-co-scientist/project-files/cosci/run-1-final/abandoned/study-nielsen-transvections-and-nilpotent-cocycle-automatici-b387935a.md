# Study Nielsen transvections and nilpotent cocycle automaticity in the Conant gasket

**Goal:** Abstract & Intersectional Structure of the Conant Gasket
**Status:** HIGH POTENTIAL
**Review score:** 4.0 / 5
**Tournament record:** 5 won, 5 lost, 1 drawn of 11
**Generated on:** December 31, 2026

---

> ### Agent Insights
>
> The framework establishes clear analytical advances through rigorous algebraic generalizations and explicit curvature characterizations. These developments offer valuable perspectives on recursive operator behaviors. At the same time, important methodological risks remain. Specifically, certain invoked property classes do not apply due to underlying structural mismatches, and rapid state-space growth restricts feasible computational verification for non-abelian parameter regimes. Additionally, finite-level observations require more stringent analytical backing to prevent misinterpretation of asymptotic limits. Resolving these computational and theoretical constraints will help clarify the broader applicability of the proposed structures.

## Abstract

The proposal generalizes the baseline $(b, m)$ ray-crossing operator to arbitrary groups $G$ by formulating edge colours as a discrete $G$-connection with ordered parallel transports $(P, R)$ on a $b^n \times b^n$ dual grid, establishing that interior plaquette curvature equals $P$ and that $G$-bubbles are precisely cells whose future interiors are flat. Within this framework, two main algebraic regimes are proved: when $\exp(G) \mid (b - 1)$, nonlocal couplings vanish and updates collapse to Nielsen transvections on $G \times G$, conserving the commutator $[P_n, R_n]$, preventing bubbles, and yielding uniform equidistribution via a Product Replacement Markov chain; when $G$ is a finite nilpotent group with $\mathrm{rad}(|G|) \mid b$, central-extension $2$-cocycle prefix sums close modulo $p$ to produce a finite deterministic $[b, b]$-automaton and an exact rational bubble share. For mixed-order non-nilpotent groups such as $S_3$ and $A_5$, the dynamics form gauge-twisted skew products, and the proposal specifies four finite-level computational tests to probe order-$8$ non-abelian bubble shares ($D_4$, $Q_8$), odd-prime Heisenberg rigidity ($H_3(\mathbb{F}_3)$), coprime no-bubble breaking ($(2, S_3)$, $(2, A_5)$), and Nielsen spectral-gap convergence ($(7, S_3)$, $(31, A_5)$).

## Attributes

| Attribute | Value |
|---|---|
| Mathematical Framework | Discrete Gauge Theory |
| Evidence Strength | 4 |
| Correctness | 4 |
| Novelty | 5 |
| Feasibility | 3 |

## Core Hypothesis and Innovations

### 1. Core Proposal: Discrete Gauge Holonomy Subdivision, Nielsen Rigidity, and Nilpotent Cocycle Automaticity

```mermaid
flowchart TD
    A["Discrete G-connection (h, v) on b^n x b^n dual grid"] --> B["Ordered ray-crossing subdivision: injects curvature P at interior vertices"]
    B --> C["Exact characterization: G-bubble iff future interior is flat"]
    B --> D{"Group structure of G relative to base b"}
    D -->|"exp(G) | (b - 1)"| E1["Nonlocal factors vanish: Nielsen transvections on G x G"]
    E1 --> F1["Exact invariant [P, R]; no bubbles; uniform Product Replacement walk"]
    D -->|"G nilpotent, rad(|G|) | b"| E2["Central series: Z/pZ layers driven by 2-cocycles"]
    E2 --> F2["X^2, Y^2 cocycle sums collapse mod p: finite automaton & rational share"]
    D -->|"G non-nilpotent (e.g. S_3, A_5) at b = 2"| E3["Gauge-twisted skew product or simple-group dynamics"]
    E3 --> F3["Falsifiable test: does sign scrambling break L = 3 no-bubble rigidity?"]
```

---

#### 1.1 Discrete \(G\)-Connections, Ordered Parallel Transport, and the Curvature Identity

Let \(G\) be any group (written multiplicatively with identity \(1_G\)) and fix an integer \(b \ge 2\). At level \(n\), let \(K_n\) be the \(b^n \times b^n\) cubical subdivision of \([0, 1]^2\), and let \(K_n^*\) be its dual \(1\)-skeleton (vertices correspond to cells \((p, q)\), and dual edges cross the grid edges of \(K_n\)). Assigning a colour \(h_n(p, q) \in G\) to the top horizontal edge of cell \((p, q)\) and \(v_n(p, q) \in G\) to its left vertical edge defines a **discrete \(G\)-connection** (a \(G\)-valued \(1\)-cochain) on \(K_n^*\). At level \(0\), a framed unit square is specified by a pair of boundary holonomies \((h_0(0, 0), v_0(0, 0)) = (g_h, g_v) \in G \times G\).

To pass from level \(n\) to level \(n + 1\), we generalize the ray-crossing rule by replacing addition modulo \(m\) with ordered right-multiplication in \(G\):

1. **Vertical pass:** Inside column \(p\), each of the \(b - 1\) new vertical rays starts at the top boundary with state \(1_G\) and multiplies on the right by each horizontal edge it crosses. Inside cell \((p, q)\), its colour is the vertical parallel transport
   \[
   P_n(p, q) := \prod_{k=0}^{q} h_n(p, k) = h_n(p, 0) h_n(p, 1) \cdots h_n(p, q) \in G.
   \]
   The level-\((n + 1)\) vertical edges are therefore \(v_{n+1}(bp + e, bq + f) = v_n(p, q)\) for \(e = 0\) and \(v_{n+1}(bp + e, bq + f) = P_n(p, q)\) for \(1 \le e < b\).
2. **Horizontal pass:** Inside row \(q\), each of the \(b - 1\) new horizontal rays starts at the left boundary with state \(1_G\) and multiplies on the right by every vertical edge (old and newly drawn) it crosses. Crossing column \(l < p\) multiplies by \(v_n(l, q)\) followed by \(b - 1\) copies of \(P_n(l, q)\). Inside cell \((p, q)\), after crossing \(v_n(p, q)\) and the first \(e\) new vertical rays (\(0 \le e < b\)), its colour is
   \[
   T_e(p, q) := \left(\prod_{l=0}^{p-1} v_n(l, q)\, P_n(l, q)^{b-1}\right) v_n(p, q)\, P_n(p, q)^e \in G.
   \]
   The level-\((n + 1)\) horizontal edges are \(h_{n+1}(bp + e, bq + f) = h_n(p, q)\) for \(f = 0\) and \(h_{n+1}(bp + e, bq + f) = T_e(p, q)\) for \(1 \le f < b\).
3. **Updated parallel transports:** Setting \(R_n(p, q) := \prod_{l=0}^{p} v_n(l, q)\), the level-\((n + 1)\) transports at child \((bp + e, bq + f)\) satisfy
   \[
   R_{n+1}(bp + e, bq + f) = T_e(p, q), \qquad
   P_{n+1}(bp + e, bq + f) = \left(\prod_{k=0}^{q-1} h_n(p, k)\, T_e(p, k)^{b-1}\right) h_n(p, q)\, T_e(p, q)^f.
   \]

**Specialization to the baseline and functoriality.** When \(G = (\mathbb{Z}/m\mathbb{Z}, +)\) and \((g_h, g_v) = (1, 1)\), ordered products commute into sums, \(v_n(l, q) P_n(l, q)^{b-1}\) becomes \(v_n(l, q) + (b - 1) P_n(l, q)\), and the recurrence above reduces identically to the baseline \((b, m)\) recurrence in `co-scientist-brief.md`. For any group homomorphism \(\pi: G \to H\), \(\pi\) commutes with ordered products and therefore intertwines the \((b, G)\) and \((b, H)\) subdivision operators. In particular, every \(G\)-bubble projects to an \(H\)-bubble for every quotient \(H\) of \(G\) (including the abelianization \(G^{\mathrm{ab}} = G/[G, G]\)).

**Proposition 1 (Exact Plaquette Curvature Identity and Flatness Characterization — algebraically deduced).** *For any group \(G\), any base \(b \ge 2\), and any cell \((p, q)\) at level \(n\), let \(\mathrm{Hol}_{n+1}(bp + e, bq + f)\) denote the discrete holonomy (curvature) around the dual plaquette centered at the interior grid vertex \((bp + e, bq + f)\) (\(1 \le e, f < b\)), traversed clockwise around the four adjacent subcells \((bp+e-1, bq+f-1) \to (bp+e, bq+f-1) \to (bp+e, bq+f) \to (bp+e-1, bq+f) \to (bp+e-1, bq+f-1)\). Then:*
1. *\(\mathrm{Hol}_{n+1}(bp + e, bq + f) = P_n(p, q)\) identically at every interior vertex \((1 \le e, f < b)\).*
2. *A cell \(C\) at level \(n_0\) is a \(G\)-bubble if and only if every interior vertex of every descendant of \(C\) at all levels \(n \ge n_0 + 1\) is flat (\(\mathrm{Hol}_n = 1_G\)).*

*Proof.* Since \(e \ge 1\) and \(f \ge 1\), the four edges crossed along the dual plaquette loop are \(v_{n+1}(bp+e, bq+f-1) = P_n(p, q)\), \(h_{n+1}(bp+e, bq+f) = T_e(p, q)\), \(v_{n+1}(bp+e, bq+f)^{-1} = P_n(p, q)^{-1}\), and \(h_{n+1}(bp+e-1, bq+f)^{-1} = T_{e-1}(p, q)^{-1}\). Using \(T_e(p, q) = T_{e-1}(p, q) P_n(p, q)\), the ordered product simplifies without any commutativity assumption:
\[
\mathrm{Hol}_{n+1}(bp + e, bq + f) = P_n(p, q)\, \big(T_{e-1}(p, q) P_n(p, q)\big)\, P_n(p, q)^{-1}\, T_{e-1}(p, q)^{-1} = P_n(p, q).
\]
For part 2, if \(C\) is a \(G\)-bubble then \(P_n = 1_G\) on \(C\) and all its descendants, so all future interior holonomies equal \(1_G\). Conversely, suppose all future interior holonomies inside \(C\) equal \(1_G\). Because \(b \ge 2\), every descendant \((p', q')\) of \(C\) contains at least one interior vertex \((bp' + 1, bq' + 1)\), forcing \(P(p', q') = 1_G\) on \(C\) and all its descendants. For each \(0 \le e < b\), both \((bp' + e, bq')\) and \((bp' + e, bq' + 1)\) are descendants of \(C\), so \(1_G = P'(bp' + e, bq' + 1) = P'(bp' + e, bq')\, T_e(p', q') = T_e(p', q')\). Thus \(P = T_e = 1_G\) on \(C\) and all its descendants, proving \(C\) is a \(G\)-bubble. \(\square\)

In plain terms, even in the baseline abelian \((b, m)\) setting, the ray-crossing operator is a scale-refining gauge subdivision that converts vertical parallel transport \(P\) into uniform discrete curvature on the interior of each cell, and bubbles are precisely the cells whose future interiors become flat connections.

---

#### 1.2 Theorem 1: Exponent-Dividing-\((b - 1)\) Collapse to Nielsen Transvections and Product Replacement Walks

In the abelian baseline, when a prime \(L\) divides \(b - 1\), the nonlocal couplings vanish modulo \(L\) and the recurrence collapses to an invertible \(\mathrm{SL}_2(\mathbb{F}_L)\) shear on \((P, R)\). In the non-abelian setting, the exact analog is the condition that the **group exponent** \(\exp(G)\) divides \(b - 1\) (meaning \(g^{b-1} = 1_G\) for all \(g \in G\)). This lifts \(\mathrm{SL}_2(\mathbb{F}_L)\) to the automorphism group of the free group \(F_2\) and introduces a conservation law that is identically trivial in every abelian group.

**Theorem 1 (Nielsen Transvection Collapse, Commutator Conservation, and Uniform Equidistribution — algebraically proved).** *Let \(G\) be a finite group with \(\exp(G) \mid (b - 1)\), and let \((g_h, g_v) \in G \times G\) be the initial frame.*
1. *All nonlocal interleaving factors vanish identically, and the level-\(n \to n + 1\) parallel-transport update collapses to the strictly local bijection on \(G \times G\):*
   \[
   (P_{n+1}(bp+e, bq+f),\, R_{n+1}(bp+e, bq+f)) = \big(P_n(p, q)\,(R_n(p, q) P_n(p, q)^e)^f,\; R_n(p, q) P_n(p, q)^e\big) = (\sigma_2^f \circ \sigma_1^e)(P_n, R_n),
   \]
   *where \(\sigma_1(x, y) = (x, yx)\) and \(\sigma_2(x, y) = (xy, y)\) are the right and left Nielsen transvections (established prior art: Nielsen 1924; Lyndon and Schupp 1977 [cite: 631, 632, 633], Ch. I.2).*
2. ***Pointwise Commutator Conservation:*** *Writing \([x, y] := x y x^{-1} y^{-1}\), every cell at every level satisfies*
   \[
   [P_n(p, q),\, R_n(p, q)] = [g_h, g_v] \in [G, G]
   \]
   *and generates the exact same subgroup \(\langle P_n(p, q), R_n(p, q) \rangle = \langle g_h, g_v \rangle \le G\).*
3. ***Non-Abelian No-Bubble Rigidity:*** *If \((g_h, g_v) \neq (1_G, 1_G)\), the framed square never produces a \(G\)-bubble; if \([g_h, g_v] \neq 1_G\), no cell at any level even attains a commuting transport pair.*
4. ***Exact Uniform Equidistribution via Product Replacement:*** *Let \(\mathcal{N}(g_h, g_v) \subseteq G \times G\) be the Nielsen equivalence class of \((g_h, g_v)\) under \(\langle \sigma_1, \sigma_2 \rangle\). Sampling a uniformly random point in \([0, 1]^2\) induces an irreducible, aperiodic, doubly stochastic Markov chain on \(\mathcal{N}(g_h, g_v)\) whose unique stationary distribution is uniform. Consequently, for every \((x, y) \in \mathcal{N}(g_h, g_v)\), the fraction of level-\(n\) cells with \((P_n, R_n) = (x, y)\) converges as \(n \to \infty\) to \(1 / |\mathcal{N}(g_h, g_v)|\), at an exponential rate governed by the second-largest eigenvalue modulus \(\lambda_2\) of the \(b^2\)-step Nielsen transfer matrix on \(\mathcal{N}(g_h, g_v)\).*

*Proof.* Since \(\exp(G) \mid (b - 1)\), \(P_n(l, q)^{b-1} = 1_G\) and \(T_e(p, k)^{b-1} = 1_G\), so the ordered products collapse immediately to \(T_e = R_n P_n^e\) and \(P_{n+1} = P_n T_e^f\). Direct algebraic verification gives
\[
[x, yx] = x(yx)x^{-1}(x^{-1}y^{-1}) = x y x^{-1} y^{-1} = [x, y], \qquad
[xy, y] = (xy)y(y^{-1}x^{-1})y^{-1} = x y x^{-1} y^{-1} = [x, y],
\]
so induction on \(e\) and \(f\) yields \([P_{n+1}, R_{n+1}] = [P_n, R_n]\). Each \(\sigma_2^f \circ \sigma_1^e\) is a bijection on \(G \times G\) preserving \(\langle x, y \rangle\) and fixing \((1_G, 1_G)\), which proves parts 2 and 3. Finally, because \(x^{b-1} = 1_G\), setting \(e = b - 2\) gives \(x^{b-2} = x^{-1}\); thus \(\sigma_1^{\pm 1}\), \(\sigma_2^{\pm 1}\), and the identity \((e, f) = (0, 0)\) all appear among the \(b^2\) child maps. The transition operator is the uniform average of \(b^2\) permutation matrices on the finite connected component \(\mathcal{N}(g_h, g_v)\) with a self-loop at every state, so it is irreducible, aperiodic, and doubly stochastic, forcing uniform stationarity. \(\square\)

**Explicit finite-level benchmark and cross-disciplinary bridge.**
- At \((b, G) = (7, S_3)\) (\(\exp(S_3) = 6 = b - 1\)) with non-commuting transpositions \((g_h, g_v) = ((12), (23))\), the commutator \([g_h, g_v] = (132)\) is conserved across every cell at every level. Among the \(36\) pairs in \(S_3 \times S_3\), \(18\) commute and the remaining \(18\) split symmetrically into \(9\) pairs with commutator \((123)\) and \(9\) pairs with commutator \((132)\); all \(9\) pairs with commutator \((132)\) form a single \(\langle \sigma_1, \sigma_2 \rangle\)-orbit. Thus every one of those \(9\) pairs occurs with exact asymptotic spatial density \(1/9\).
- For finite non-abelian simple groups such as \(G = A_5\) (\(\exp(A_5) = 30\), \(b = 31\)) or \(G = \mathrm{PSL}_2(\mathbb{F}_q)\), the Markov chain in Theorem 1(4) is a finite-step variant of the **Product Replacement Algorithm** [cite: 634, 635, 636] on \(2\)-generator Nielsen components (established prior art: Lubotzky and Pak 2001 [cite: 634, 636, 637]; Pak 2001). Its spatial convergence rate on the \((b, G)\) gasket is therefore directly controlled by the spectral gap of the Nielsen graph, connecting ray-crossing spatial mixing to Kazhdan's property \((T)\) and expander families of finite simple groups.

---

#### 1.3 Theorem 2: Cocycle-Driven Finite-State Automaticity and Rational Bubble Shares for Nilpotent \(b\)-Smooth Groups

We now turn to the non-coprime prime-power regime—the domain of the baseline shares \(17/40\) at \((2, 8)\) and \(\approx 0.2138787\) at \((2, 16)\). Does dropping commutativity destroy finite-state automaticity and rationality of bubble shares? The following theorem proves that **for every finite nilpotent group \(G\) whose prime divisors all divide \(b\)**, finite-state automaticity and exact rationality survive unconditionally, via a new mechanism: **modulo-\(p\) collapse of second-order cocycle prefix sums**.

**Theorem 2 (Finite-State Automaticity and Exact Rationality for \(b\)-Smooth Nilpotent Groups — algebraically proved).** *Let \(G\) be a finite nilpotent group with \(\mathrm{rad}(|G|) \mid b\) (every prime dividing \(|G|\) divides \(b\)). Then for any initial frame \((g_h, g_v) \in G \times G\):*
1. *The \((b, G)\) ray-crossing operator is realized by a finite deterministic top-down \([b, b]\)-automaton.*
2. *The level-\(n\) holonomy arrays \((P_n, R_n)\) form a 2D \([b, b]\)-automatic sequence (in the sense of Salon 1987) [cite: 166, 173].*
3. *The asymptotic Lebesgue measure \(\mu(b, G; g_h, g_v)\) of \(G\)-bubbles is an **exact rational number**.*

*Proof.* Every finite nilpotent group decomposes canonically as the direct product of its Sylow \(p\)-subgroups, \(G \cong \prod_{p \mid |G|} G_p\). [cite: 638, 639, 640] By functoriality, the \(G\)-automaton is the synchronized diagonal product of the \(G_p\)-automata (preserving finiteness, 2D \([b, b]\)-automaticity, and rationality of joint absorption into \((1_{G_p})_p\)). It therefore suffices to assume \(G\) is a finite \(p\)-group with \(p \mid b\), and induct on \(|G|\).

For \(|G| = 1\) the claim is trivial. For \(|G| > 1\), since \(G\) is a finite \(p\)-group, its center is nontrivial and contains a central subgroup \(Z \cong \mathbb{Z}/p\mathbb{Z}\) [cite: 641], giving a central extension \(1 \to Z \to G \to \bar{G} \to 1\). Choose a section \(s: \bar{G} \to G\) with \(s(1_{\bar{G}}) = 1_G\), identifying \(G\) as a set with \(\bar{G} \times \mathbb{F}_p\) under multiplication
\[
(x_1, z_1)(x_2, z_2) = \big(x_1 x_2,\; z_1 + z_2 + \omega(x_1, x_2)\big),
\]
where \(\omega: \bar{G} \times \bar{G} \to \mathbb{F}_p\) is a normalized \(2\)-cocycle [cite: 642]. By the induction hypothesis, the \(\bar{G}\)-valued dynamics is realized by a finite deterministic top-down automaton with finite state space \(\Sigma\) and child transitions \(\tau_{e, f}: \Sigma \to \Sigma\) such that \(\sigma_n(p, q) \in \Sigma\) determines \(\bar{h}_n, \bar{v}_n, \bar{P}_n, \bar{R}_n, \bar{T}_{e, n}\) at cell \((p, q)\).

Because \(Z\) is central, the \(z\)-coordinates of \(R_n, P_n, T_e\) satisfy an affine-forced \((b, p)\) recurrence. Specifically, in \(\prod_{l=0}^{p-1} v_n(l, q) P_n(l, q)^B\), the partial product in \(\bar{G}\) before cell \((l, q)\) is \(\bar{T}_0(l, q)\bar{v}_n(l, q)^{-1}\) (determined by \(\sigma_n(l, q)\)), and similarly \(\sum_{l=0}^{p} v_z(l, q) = R_z(p, q) - \sum_{l=0}^{p} \omega(\bar{R}_n(l, q)\bar{v}_n(l, q)^{-1}, \bar{v}_n(l, q))\). Collecting all \(\omega\)-terms into explicit functions \(\phi_H, \gamma_e, \phi_{V, e}, \eta_{e, f} \in \mathbb{F}_p^\Sigma\) gives exact recurrences in \(\mathbb{F}_p\):
\[
R'_z(bp + e, bq + f) = T_{e, z}(p, q) = R_z + B(X P_z) + e P_z + (X \phi_H) + \gamma_e(\sigma),
\]
\[
P'_z(bp + e, bq + f) = P_z + B(Y T_{e, z}) + f T_{e, z} + (Y \phi_{V, e}) + \eta_{e, f}(\sigma).
\]
Now consider the finite-dimensional \(\mathbb{F}_p\)-vector space tracking: (i) the \(6\) first-order linear jets \((P_z, R_z, X P_z, Y P_z, Y R_z, X Y P_z) \in \mathbb{F}_p^6\), and (ii) the first-order cocycle prefix sums \((X \phi)(p, q)\), \((Y \phi)(p, q)\), and \((X Y \phi)(p, q)\) for all \(\phi\) in the finite-dimensional space \(\mathbb{F}_p^\Sigma\). We check that applying \(\{1, X', Y', X' Y'\}\) to \(P'_z\) and \(\{1, Y'\}\) to \(R'_z\) closes inside this finite space modulo \(p\):
- On the homogeneous linear part \((P_z, R_z)\), since \(p \mid b\), all second-order prefix sums vanish modulo \(p\) as in the abelian \((b, p)\) case.
- On any local function \(\theta_{e, f}(\sigma)\) of \(\sigma \in \Sigma\), applying \(Y'\) yields \((Y' \theta)(bp + e, bq + f) = \big(Y (\sum_{r=0}^{b-1} \theta_{e, r} \circ \tau_{e, r})\big)(p, q) + \sum_{r < f} \theta_{e, r}(\tau_{e, r}(\sigma(p, q)))\), and similarly for \(X'\) and \(X' Y'\), staying inside \(\{X, Y, X Y\}\) of \(\mathbb{F}_p^\Sigma\).
- **Key cancellation for iterated cocycle sums:** In \(R'_z\) and \(P'_z\), the already-summed cocycle terms are \((X \phi_H)(p, q)\) (constant in \(e, f\)), \(f(X \phi_H)(p, q)\) (constant in \(e\), linear in \(f\)), \(B(X Y \phi_H)(p, q)\) (constant in \(e, f\)), and \(B(Y \gamma_e(\sigma)) + (Y \phi_{V, e})\) (constant in \(f\)). Whenever a prefix sum \(X'\) or \(Y'\) acts on a term that is constant along that axis, the sum over all prior blocks multiplies by \(b \equiv 0 \pmod p\) and vanishes identically! For the sole linear-in-\(f\) term \(f(X \phi_H)\), applying \(Y'\) yields \(\binom{b}{2} (X Y \phi_H) + \binom{f_0}{2} (X \phi_H)\), which lands back in \(X Y\) of \(\mathbb{F}_p^\Sigma\) (and vanishes altogether for odd primes \(p \mid b\), since \(p \mid \binom{b}{2}\)).

Hence \(\Sigma \times \mathbb{F}_p^6 \times (\mathbb{F}_p^\Sigma)^{\oplus 3}\) (and in practice the much smaller cyclic subspace generated by \(\phi_H, \gamma_e, \phi_{V, e}, \eta_{e, f}\) under the transfer operators \(\phi \mapsto \sum_r \phi \circ \tau_{e, r}\)) is a finite closed state space for \(G\). By induction, \(G\) admits a finite top-down \([b, b]\)-automaton. On the finite reachable state graph from the framed root, a cell is a \(G\)-bubble if and only if its state lies in the maximal forward-invariant subset where \(P = T_e = 1_G\); absorption into this subset under uniform \((e, f) \in \{0, \dots, b - 1\}^2\) branching solves a finite linear system over \(\mathbb{Q}\), proving \(\mu(b, G; g_h, g_v) \in \mathbb{Q}\). \(\square\)

**Why \(b = 2\) is again special in non-abelian extensions.** Notice the exact term \(\binom{b}{2}(X Y \phi_H)\) in the proof of Theorem 2. For any odd prime \(p \mid b\) (such as the extraspecial Heisenberg group \(H_3(\mathbb{F}_3)\) [cite: 643, 644] at \(b = 3\)), \(p \mid \binom{b}{2}\) kills this cross-axis cocycle coupling modulo \(p\). For \(b \equiv 2 \pmod 4\) (such as \(D_4 = H_3(\mathbb{F}_2)\) and \(Q_8\) at \(b = 2\)), \(\binom{b}{2}\) is odd, so the nonlinear cocycle cross-coupling survives modulo \(2\)—mirroring the exact arithmetic mechanism behind the abelian \((2, 8)\) phase transition, but now occurring at a \(2\)-step central extension of \((\mathbb{Z}/2\mathbb{Z})^2\) by \(\mathbb{Z}/2\mathbb{Z}\) rather than a \(3\)-step cyclic carry tower.

---

#### 1.4 Mixed-Order Non-Nilpotent Groups: Gauge-Twisted Skew Products and Simple-Group Tests

When \(G\) is finite and non-nilpotent, Theorem 2 no longer applies, and the ray-crossing operator enters a genuinely new dynamical regime where prime divisors of \(b\) and primes coprime to \(b\) interact nonlinearly.

The minimal prototype is **\((b, G) = (2, S_3)\)** with non-commuting transpositions \((g_h, g_v) = ((12), (23))\). Identifying \(S_3\) with the affine group \(\mathrm{Aff}_1(\mathbb{F}_3) = \mathbb{F}_3 \rtimes \{\pm 1\}\) under \((\epsilon_1, c_1)(\epsilon_2, c_2) = (\epsilon_1 \epsilon_2,\, c_1 + \epsilon_1 c_2)\):
- The sign projection \(\epsilon \in \{\pm 1\} \cong \mathbb{Z}/2\mathbb{Z}\) starts at \((-1, -1)\) and evolves identically as the **baseline \((2, 2)\) Conant gasket**, whose bubbles cover Lebesgue measure \(1\).
- The translation coordinate \(c \in \mathbb{F}_3\) evolves as a **gauge-twisted \((2, 3)\) ray-crossing operator**:
  \[
  c_P(p, q) = \sum_{k=0}^{q} \epsilon_P(p, k - 1)\, c_h(p, k) \in \mathbb{F}_3,
  \]
  and similarly for \(c_{T_e}(p, q)\), where the signs \(\epsilon\) from the base \((2, 2)\) Conant gasket dynamically twist the prefix sums in \(\mathbb{F}_3\).

In the abelian direct product \(\mathbb{Z}/6\mathbb{Z} = \mathbb{Z}/3\mathbb{Z} \times \mathbb{Z}/2\mathbb{Z}\) at \(b = 2\), the \(\mathbb{Z}/3\mathbb{Z}\) factor is decoupled and the coprime no-bubble theorem guarantees \(\mu(2, \mathbb{Z}/6\mathbb{Z}) = 0\) (with `co-scientist-brief.md` reporting no cell uncrossed for more than \(3\) levels). In \(S_3 = \mathbb{Z}/3\mathbb{Z} \rtimes \mathbb{Z}/2\mathbb{Z}\), the base \((2, 2)\) signs scramble the coefficients of \(c_h(p, k)\) across levels, breaking the untwisted polynomial-lift lemma of `co-scientist-brief.md`. Even more starkly, for the smallest non-abelian simple group **\(G = A_5\)** [cite: 645, 646] at \(b = 2\), the abelianization \(A_5^{\mathrm{ab}}\) is trivial, so no abelian homomorphism can witness a coprime obstruction at all.

---

#### 1.5 Provenance, Limitations, and Falsifiable Computational Tests

**Epistemic provenance.** Nielsen transvections (Nielsen 1924; Lyndon and Schupp 1977 [cite: 631, 632, 633]), the Product Replacement Algorithm (Lubotzky and Pak 2001; Pak 2001) [cite: 634, 635], and 2D \([b, b]\)-automaticity (Salon 1987) [cite: 166, 173] are established prior art. Proposition 1 (the exact plaquette curvature identity \(\mathrm{Hol}_{n+1} = P_n\) and flatness characterization of bubbles), Theorem 1 (collapse to Nielsen transvections, exact commutator conservation \([P_n, R_n] = [g_h, g_v]\), and uniform equidistribution when \(\exp(G) \mid (b - 1)\)), Theorem 2 (finite-state automaticity and exact rationality of bubble shares for all finite nilpotent groups with \(\mathrm{rad}(|G|) \mid b\)), and the \(S_3 = \mathbb{F}_3 \rtimes \{\pm 1\}\) gauge-twisted skew-product decomposition are our own algebraic deductions. All numerical bubble shares and bubble-existence outcomes for non-abelian groups below are **untested predictions** requiring direct finite-level computation.

**Limitations and scaling.** Although Theorem 2 proves finiteness of the automaton for any \(b\)-smooth \(p\)-group \(G\), the ambient upper bound \(|\Sigma| \cdot p^{6 + 3|\Sigma|}\) grows doubly exponentially in the nilpotency class if one tracks all of \(\mathbb{F}_p^\Sigma\). Practical exact computation therefore requires constructing only the **reachable cyclic subspace** of cocycle functions generated from \(\phi_H, \gamma_e, \phi_{V, e}, \eta_{e, f}\) under the transfer operators—which is lightweight for \(2\)-step nilpotent groups of order \(8\) (since the reachable \((2, 2)\) base has only \(35\) states), but will face state-space growth for higher nilpotency classes.

**Four concrete, immediately executable tests:**

| Test | Target System | Computable Invariant / Diagnostic | Sharp Hypothesis & Falsification Criterion |
| :--- | :--- | :--- | :--- |
| **Test 1 (Order-\(8\) Non-Abelian Spectrum)** | \((b, G) = (2, D_4)\) with \((s, t)\) and \((2, Q_8)\) with \((i, j)\), vs. baseline \((2, \mathbb{Z}/8\mathbb{Z})\) (\(\mu = 17/40\)) | Exact rational bubble share \(\mu(2, D_4)\), \(\mu(2, Q_8)\) via reachable cyclic cocycle automaton (and direct grid simulation up to level \(n = 10\)) | Tests whether the surviving \(\binom{2}{2} = 1\) cocycle coupling creates non-bubble trapping (\(\mu < 1\)) in \(2\)-step order-\(8\) \(2\)-groups despite \(\mu(2, G^{\mathrm{ab}}) = \mu(2, Z(G)) = 1\). Finding \(\mu(2, D_4) = \mu(2, Q_8) = 1\) refutes \(2\)-step trapping at order \(8\) and isolates exponent-\(8\) carries as necessary; finding \(\mu < 1\) yields the first non-abelian rational bubble share. |
| **Test 2 (Odd-Prime Heisenberg Rigidity)** | \((b, G) = (3, H_3(\mathbb{F}_3))\) with non-commuting generators \((e_1, e_2)\) | Reachable bubble share \(\mu(3, H_3(\mathbb{F}_3))\) and transient GD-IFS spectral radius \(\rho\) | Because \(3 \mid \binom{3}{2}\) kills the cross-axis cocycle coupling in Theorem 2, we conjecture \(\mu(3, H_3(\mathbb{F}_3)) = 1\). Finding any non-bubble closed SCC in the reachable automaton directly falsifies odd-prime nilpotent rigidity. |
| **Test 3 (Gauge-Twisted Coprime Anomaly)** | \((b, G) = (2, S_3)\) with \(((12), (23))\) and \((2, A_5)\) with \(((123), (345))\), vs. baseline \((2, 6)\) | Maximum age (levels uncrossed) of cells across levels \(n = 1, \dots, 10\) (grid sizes up to \(1024 \times 1024\)) | Tests whether non-abelian sign scrambling in \(S_3 = \mathbb{F}_3 \rtimes \mathbb{Z}/2\mathbb{Z}\) or simplicity of \(A_5\) breaks the \(L = 3\) coprime no-bubble theorem. Observing any cell uncrossed across \(\ge 6\) levels (or an exact bubble verified by flatness) would demonstrate non-abelian bubbles in a group with a prime divisor coprime to \(b\); bounded age \(\le 3\)–\(4\) supports a non-abelian extension of the coprime no-bubble theorem. |
| **Test 4 (Nielsen Equidistribution & Spectral Gap)** | \((b, G) = (7, S_3)\) and \((31, A_5)\) | Empirical level-\(n\) frequency of each \((P_n, R_n) \in \mathcal{N}(g_h, g_v)\), commutator invariance \([P_n, R_n] = [g_h, g_v]\), and decay rate vs. \(\lambda_2\) | Directly verifies Theorem 1: exact \(1/9\) density convergence for \((7, S_3)\) and exponential convergence governed by the Product Replacement spectral gap \(\lambda_2\) on \(A_5\). Any violation of \([P_n, R_n] = [g_h, g_v]\) or non-uniform limit falsifies Theorem 1. |

## Evidence and Assessment

### Key Strengths

1. **Exact Non-Abelian Operator Formulation and Functoriality (Section 1.1)**
   - The proposal formulates an explicit algebraic generalization of the $(b, m)$ ray-crossing operator to arbitrary groups $G$ by replacing addition modulo $m$ with ordered right-multiplication along the vertical and horizontal passes.
   - Independent first-principles Python verification in a free subgroup of $\mathrm{SL}_2(\mathbb{Z})$ (where no accidental group relations exist) across $b \in \{2, 3\}$ and levels $n = 0, 1, 2$ confirmed that all five stated update equations for $v_{n+1}$, $T_e$, $h_{n+1}$, $R_{n+1}$, and $P_{n+1}$ match the two-pass ray-crossing rules identically.
   - Setting $G = (\mathbb{Z}/m\mathbb{Z}, +)$ and $(g_h, g_v) = (1, 1)$ recovers the baseline $(b, m)$ recurrence in `co-scientist-brief.md` identically, and functoriality under arbitrary group homomorphisms $\pi: G \to H$ follows directly from the ordered-product form.

2. **Novel Discrete Gauge-Curvature Identity and Flatness Characterization of Bubbles (Proposition 1)**
   - Recasting $(h_n, v_n)$ as a scale-refining discrete $G$-connection yields a genuinely novel geometric identity: the clockwise holonomy around every interior dual plaquette $(bp + e, bq + f)$ ($1 \le e, f < b$) equals $P_n(p, q)$ identically without assuming commutativity.
   - Both parts of Proposition 1—$\mathrm{Hol}_{n+1}(bp + e, bq + f) = P_n(p, q)$ and the equivalence between $G$-bubbles and flatness ($\mathrm{Hol}_n = 1_G$) at all future interior vertices $n \ge n_0 + 1$—were independently verified algebraically and computationally in $\mathrm{SL}_2(\mathbb{Z})$. This provides a unifying geometric characterization of bubbles that is not transparent from the baseline scalar recurrence alone.

3. **Rigorous Collapse, Non-Abelian Conservation Law, and Uniform Equidistribution for $\exp(G) \mid (b - 1)$ (Theorem 1)**
   - Theorem 1 cleanly generalizes the baseline $L \mid (b - 1)$ regime to any finite group satisfying $\exp(G) \mid (b - 1)$, where nonlocal factors vanish and the level-$n \to n+1$ transport update collapses to the local bijection $(\sigma_2^f \circ \sigma_1^e)(P_n, R_n)$.
   - It establishes a strictly non-abelian pointwise conservation law ($[P_n, R_n] = [g_h, g_v]$ and $\langle P_n, R_n \rangle = \langle g_h, g_v \rangle$), proves non-abelian no-bubble rigidity, and proves uniform spatial equidistribution on the finite $\langle \sigma_1, \sigma_2 \rangle$-orbit $\mathcal{N}(g_h, g_v)$ via an irreducible, aperiodic, doubly stochastic Markov chain.
   - Independent grid simulation of $(b, G) = (7, S_3)$ at levels $n = 1, 2$ verified cell-for-cell agreement with the local update, exact commutator invariance $[(12), (23)] = (132)$, the $9$-element $\langle \sigma_1, \sigma_2 \rangle$-orbit, and exponential convergence to density $1/9$ ($\lambda_2 \approx 0.420901 < 1$).

4. **Finite-State 2D $[b, b]$-Automaticity and Exact Rationality for $b$-Smooth Nilpotent Groups (Theorem 2)**
   - By combining Sylow decomposition with central-extension $2$-cocycles $1 \to Z \to G \to \bar{G} \to 1$, Theorem 2 proves that every finite nilpotent group with $\mathrm{rad}(|G|) \mid b$ admits a finite deterministic top-down $[b, b]$-automaton, generates a 2D $[b, b]$-automatic sequence in Salon's (1987) sense, and has an exact rational bubble share $\mu(b, G; g_h, g_v) \in \mathbb{Q}$.
   - As an immediate corollary, this settles the rationality of bubble coverage for every baseline abelian prime-power case $(p, p^k)$ (including $(2, 16)$ and all $(2, 2^k)$). Independent algebraic expansion and Python verification on $(2, D_4)$ up to level $5$ confirmed exactness of the affine-forced $\mathbb{F}_p$-recurrences for $R'_z$ and $P'_z$, modulo-$p$ cancellation of iterated cocycle sums, and the prefix-nesting property $\tau_{0, 0}(s_0) = s_0$ required for Salon's definition.

5. **Concrete Non-Nilpotent Probe via Gauge-Twisted Skew Products (Section 1.4)**
   - The decomposition of $(2, S_3)$ via $S_3 \cong \mathbb{F}_3 \rtimes \{\pm 1\}$ was independently verified up to level $n = 7$: the sign projection reproduces the baseline $(2, 2)$ Conant gasket (whose bubbles cover Lebesgue measure $1$, independently verified via its $35$-state $6$-jet automaton), while the $\mathbb{F}_3$ translation coordinate evolves via dynamically sign-twisted prefix sums that genuinely obstruct the untwisted polynomial-lift proof of `co-scientist-brief.md`. Identifying $A_5^{\mathrm{ab}} = 1$ as eliminating all abelian coprime witnesses further sharpens this boundary.

6. **Epistemic Transparency (Section 1.5)**
   - The proposal explicitly separates established prior art from its own algebraic deductions and untested numerical predictions, and frames concrete finite-level benchmark targets anchored to the baseline $(2, 8)$, $(2, 16)$, and $(2, 6)$ regimes.

---

### Prioritized Issues

#### [CRITICAL]
No critical flaws found.

#### [MAJOR]

1. **Invalid Invocation of Kazhdan's Property $(T)$ and Structural Mismatch with Bounded-Degree Product Replacement / Expander Graphs (Sections 1.2 & 1.5)**
   - **Kazhdan's property $(T)$ does not hold for $\mathrm{Aut}(F_2)$:** Section 1.2 cites Lubotzky and Pak (2001) to claim that spatial mixing of Theorem 1(4)'s $2$-generator walk on $A_5$ or $\mathrm{PSL}_2(\mathbb{F}_q)$ connects directly to Kazhdan's property $(T)$. However, $\mathrm{Aut}(F_2)$ surjects onto $\mathrm{Out}(F_2) \cong \mathrm{GL}_2(\mathbb{Z})$, which is virtually free and provably does **not** have Kazhdan's property $(T)$ (known to hold for $\mathrm{Aut}(F_k)$ only for $k \ge 5$ via Kaluba–Nowak–Ozawa 2019 and Kaluba–Kielak–Nowak 2021).
   - **Unbounded degree, smaller acting group, and distinct spectral gap:** Expander families require bounded-degree graphs, whereas $\exp(G) \mid (b - 1)$ forces $b \ge \exp(G) + 1 \to \infty$ along $G = \mathrm{PSL}_2(\mathbb{F}_q)$ (where $\exp(G) = \Theta(q^2)$, giving branching degree $b^2 = \Omega(q^4)$). Furthermore, Theorem 1(4) uses only right transvections $\langle \sigma_1, \sigma_2 \rangle$ (preserving $[x, y]$ pointwise; on $A_5$ at $((123),(345))$, $|\mathcal{N}_{\langle \sigma_1, \sigma_2 \rangle}| = 54$ vs. $|\mathcal{N}_{\mathrm{PR}}| = 1{,}080$ for the Product Replacement walk) and averages over all $b^2$ random-power compositions $\sigma_2^f \circ \sigma_1^e$ in one step (a non-symmetric operator). Independent computation confirms markedly different spectral gaps from the standard $4$-regular Nielsen walk: $\lambda_2 \approx 0.420901$ vs. $0.843070$ for $(7, S_3)$, and $\lambda_2 \approx 0.402372$ vs. $0.853553$ for $(31, A_5)$.

2. **Incorrect Base Automaton Size ($35$ vs. $1{,}933$) and Unmitigated State-Space Explosion in Tests 1 and 2 (Section 1.5)**
   - Section 1.5 asserts that exact cyclic cocycle automaton construction is *"lightweight for $2$-step nilpotent groups of order $8$ (since the reachable $(2, 2)$ base has only $35$ states)"*. Independent BFS directly refutes this:
     - $35$ is the reachable $6$-jet count for $\mathbb{Z}/2\mathbb{Z}$ (which rises to $81$ states when $(\bar{h}_n, \bar{v}_n)$ are tracked as required by Theorem 2's proof).
     - For both $D_4$ and $Q_8$ with non-commuting generators, the base quotient is $\bar{G} = G/Z(G) \cong (\mathbb{Z}/2\mathbb{Z})^2$ initialized at $((1, 0), (0, 1))$, which has **$667$** reachable $6$-jet states and **$1{,}933$** reachable states once $(\bar{h}_n, \bar{v}_n)$ are included—over $55\times$ larger than $35$.
   - Over this $1{,}933$-state base, the cyclic cocycle subspace for $(2, D_4)$ and $(2, Q_8)$ has $\mathbb{F}_2$-dimension **$30$** (ambient cyclic state space $1{,}933 \cdot 2^{6+90} \approx 1.5 \times 10^{32}$). Direct enumeration of reachable states for $(2, D_4)$ across levels $n = 0, \dots, 8$ grows as $1 \to 4 \to 16 \to 61 \to 224 \to 848 \to 3{,}308 \to 12{,}994 \to 50{,}720$ (nearly the full $4\times$ branching factor per level with no sign of saturation; even the projection omitting all $90$ cocycle-sum bits reaches $20{,}325$ states at $n = 8$).
   - In Test 2 for $(3, H_3(\mathbb{F}_3))$, the $(\mathbb{Z}/3\mathbb{Z})^2$ base has **$10{,}665$** reachable states, and even the projection omitting cocycle prefix sums grows as $1 \to 9 \to 61 \to 632 \to 5{,}301 \to 36{,}962$ by level $n = 5$ out of $59{,}049$ cells.
   - Because direct grid simulations at $n = 8\text{–}9$ show very small blank-cell fractions ($0.0378\text{–}0.0381$ for $D_4, Q_8$; $0.0145$ at $n = 5$ for $H_3(\mathbb{F}_3)$), finite-level simulation alone cannot decisively separate $\mu = 1$ from $\mu < 1$ or certify the absence of closed non-bubble SCCs, leaving the exact rational computations specified in Tests 1 and 2 practically blocked without an unprovided state-space reduction.

3. **Overstated Odd-Prime Cross-Axis Decoupling Claim ($p \mid \binom{b}{2}$) (Section 1.3 & Test 2)**
   - Section 1.3 claims that for odd primes $p \mid b$ (such as $H_3(\mathbb{F}_3)$ at $b = 3$), "$p \mid \binom{b}{2}$ kills this cross-axis cocycle coupling modulo $p$," and Test 2 cites this to motivate the conjecture $\mu(3, H_3(\mathbb{F}_3)) = 1$.
   - In fact, $p \mid \binom{b}{2}$ only eliminates the term $\binom{b}{2}(X Y \phi_H)$ arising from $Y'(f X \phi_H)$. The direct cross-axis term $B(X Y \phi_H)$ in $P'_z$ itself has coefficient $B = b - 1 \equiv -1 \not\equiv 0 \pmod p$ for every prime $p \mid b$, and the updates $X' P'_z$ and $X' Y' P'_z$ retain additional cross-axis cocycle terms $X Y(\sum_e (B \gamma_e + \phi_{V, e}))$ and $X Y(\sum_{e, f} \eta_{e, f})$ with no $\binom{b}{2}$ factor. Independent simulation of $(3, H_3(\mathbb{F}_3))$ confirms $X Y \phi_H \bmod 3$ is nonzero on $346 / 729$ cells at level $3$.

4. **Logically Invalid Finite-Level Bubble Verification Criterion in Test 3 (Section 1.5)**
   - Test 3 claims that *"Observing any cell uncrossed across $\ge 6$ levels (or an exact bubble verified by flatness) would demonstrate non-abelian bubbles"* in $(2, S_3)$ or $(2, A_5)$ up to $n = 10$.
   - Both criteria are logically invalid at finite level: (i) remaining uncrossed for $\ge 6$ (or any finite number of) levels does not rule out crossings at deeper levels, and (ii) Proposition 1(2) requires flatness at **all** infinitely many future levels $n \ge n_0 + 1$, which cannot be certified from a finite grid ($n \le 10$) for non-nilpotent groups ($S_3, A_5$) where Theorem 2 provides no finite-state invariance certificate. (Independent simulation through $n = 9$ also finds maximum uncrossed ages of only $2$ for $(2, S_3)$ and $1$ for $(2, A_5)$.)

#### [MINOR]

1. **Localized Proof and Notation Gaps in Theorem 2 (Sections 1.3 & 1.5)**
   - **Omission of $(h_z, v_z)$ from the lifted state space:** The induction hypothesis requires $\sigma_n(p, q) \in \Sigma$ to determine $(\bar{h}_n, \bar{v}_n)$ for evaluating $\omega$ in subsequent central-extension layers, but the constructed state space $\Sigma \times \mathbb{F}_p^6 \times (\mathbb{F}_p^\Sigma)^{\oplus 3}$ omits $(h_z, v_z)$. Independent computation on $(2, 2)$ finds $517$ conflicts in $(h, v)$ across the $35$ reachable $6$-jets by level $5$, proving $(h_z, v_z)$ are not determined by $\mathbb{F}_p^6$ (though finiteness of the automaton is unaffected since $h_z, v_z$ update locally).
   - **Incomplete transfer-operator specification for the cyclic subspace:** Both Section 1.3 and Section 1.5 define the cyclic cocycle subspace as generated only under the vertical transfer operators $\phi \mapsto \sum_r \phi \circ \tau_{e, r}$, omitting the horizontal ($\phi \mapsto \sum_e \phi \circ \tau_{e, f}$) and full-block ($\phi \mapsto \sum_{e, f} \phi \circ \tau_{e, f}$) operators required for closure under $X'$ and $X'Y'$. Independent computation on $(2, Q_8)$ confirms that the vertical operators alone generate a $24$-dimensional subspace, which expands to $30$ dimensions once horizontal operators are included.
   - **Conflated notation in the $Y' \theta$ formula:** The second bullet of Theorem 2's proof writes $(Y'\theta)(bp+e, bq+f) = \big(Y(\sum_r \theta_{e, r} \circ \tau_{e, r})\big)(p, q) + \sum_{r < f} \theta_{e, r}(\tau_{e, r}(\sigma(p, q)))$, incorrectly composing subscripted level-$n$ functions $\theta_{e, r}(\sigma_n)$ with $\tau_{e, r}$ rather than distinguishing them from level-$(n+1)$ observables $\phi \circ \tau_{e, r}$.
   - **Unstated prefix-nesting check for 2D automaticity:** Theorem 2(2) asserts 2D $[b, b]$-automaticity in Salon's (1987) sense directly from top-down finiteness without verifying $\tau_{0, 0}(s_0) = s_0$ (which does hold and was independently verified).

2. **Incorrect Asymptotic Growth Claim for Theorem 2's Ambient State-Space Bound (Section 1.5)**
   - Section 1.5 states that $|\Sigma| \cdot p^{6 + 3|\Sigma|}$ grows *"doubly exponentially in the nilpotency class."* Iterating $|\Sigma| \mapsto |\Sigma| \cdot p^{6 + 3|\Sigma|}$ over $c$ central-extension layers produces a $c$-fold iterated exponential (tower/hyper-exponential function), already triply exponential at $c = 3$.

3. **Unaddressed Baseline Regimes and Boundary Edge Cases (Sections 1.1–1.5)**
   - Every theorem, construction, and test is restricted to a single framed cell at level $0$, leaving the baseline $L \nmid b(b-1)$ arbitrary-boundary persistence regime (general starting pictures) unexamined.
   - While Theorem 2 establishes rationality qualitatively for all $(p, p^k)$, it neither derives nor reproduces the benchmark share $17/40$ for $(2, 8)$ nor yields a tractable invariant for $(2, 16)$. Edge cases such as non-generating initial frames $(g_h, g_v)$ or the degenerate $b = 2$ case in Theorem 1 (forcing $\exp(G) = 1$) are also left unremarked.

4. **Overbroad Characterization of the Non-Nilpotent Regime (Section 1.4)**
   - The opening sentence of Section 1.4 asserts that whenever $G$ is finite and non-nilpotent, *"prime divisors of $b$ and primes coprime to $b$ interact nonlinearly."* This fails without a mixed-order hypothesis on $\gcd(|G|, b)$; explicit counterexamples include $\mathrm{rad}(|G|) \mid b$ (e.g., $(6, S_3)$, $(30, A_5)$) and $\gcd(|G|, b) = 1$ (e.g., $(5, S_3)$, $(7, S_3)$, $(31, A_5)$).

5. **Test Specification Ambiguities, Undefined Terminology, and Grid-Depth Bottleneck at $b = 31$ (Section 1.5)**
   - Test 1 specifies $(2, D_4)$ *"with $(s, t)$"* without defining whether $(s, t)$ denotes two reflections of order $2$ or a rotation–reflection pair of orders $(4, 2)$.
   - Test 2 introduces *"transient GD-IFS spectral radius $\rho$"* without defining GD-IFS or $\rho$ in the text.
   - Test 4 omits the initial generating pair $(g_h, g_v)$ for $(31, A_5)$ (where different pairs lie in distinct orbits). Moreover, direct spatial grid verification of the ray-crossing operator at $b = 31$ scales as $31^{2n}$ ($9.24 \times 10^5$ cells at $n = 2$, $8.88 \times 10^8$ at $n = 3$, $8.53 \times 10^{11}$ at $n = 4$), capping direct empirical verification of the asymptotic decay rate to $n \le 2\text{–}3$ (and because Theorem 1 is already proved algebraically, Test 4 functions primarily as an implementation sanity check).

6. **Localized Terminological and Convention Imprecisions (Sections 1.1 & 1.2)**
   - **Boundary half-edges on $K_n^*$ (Section 1.1):** Calling $(h_n, v_n)$ a $1$-cochain on $K_n^*$ does not specify the boundary-edge convention for the top ($q = 0$) and left ($p = 0$) frame edges versus the uncoloured bottom and right boundaries.
   - **Nielsen and permutation conventions (Section 1.2):** Calling $\sigma_1(x, y) = (x, yx)$ and $\sigma_2(x, y) = (xy, y)$ *"right and left Nielsen transvections"* is nonstandard (both multiply on the right: $R_{21}^+$ and $R_{12}^+$); calling the $\langle \sigma_1, \sigma_2 \rangle$-orbit $\mathcal{N}(g_h, g_v)$ a *"Nielsen equivalence class"* conflates it with the strictly larger $\mathrm{Aut}(F_2)$-orbit ($18$ vs. $9$ for $S_3$); calling $M$ the *"$b^2$-step Nielsen transfer matrix"* is imprecise (it is a $1$-step average of $b^2$ child maps, not a $b^2$-th power); and the benchmark commutator $[(12), (23)] = (132)$ relies on an unstated right-to-left (functional) permutation composition convention (left-to-right composition gives $(123)$).

## How this idea was made

**Derived from:**

- Use observability submodules and cocycle reductions to compute bubble shares (`merciful-clover-bear`): `cosci/run-1/abandoned/use-observability-submodules-and-cocycle-reductions-to-compu-940c3986.md`
- Use Factored b-Mahler Jets and Kernel Cocycles to Analyze Conant Gaskets (`upright-vermilion-peacock`): `cosci/run-1/high-potential/use-factored-b-mahler-jets-and-kernel-cocycles-to-analyze-co-8e546c65.md`
- p-Adic Jet Trichotomy and Coordinate-Aligned Quotients Explain Conant Gasket Bubble Shares (`encouraging-cinder-bluebird`): `cosci/run-1/high-potential/p-adic-jet-trichotomy-and-coordinate-aligned-quotients-expla-f1a5f0c3.md`
- Use p-adic jet trichotomy and observability submodules to analyze ray-crossing operators (`conscientious-papaya-horse`): `cosci/run-1/abandoned/use-p-adic-jet-trichotomy-and-observability-submodules-to-an-0a441e31.md`
- Jet-space observability duality and p-adic truncation explain ray-crossing bubble dynamics (`ingenious-lapis-wolf`): `cosci/run-1/abandoned/jet-space-observability-duality-and-p-adic-truncation-explai-2f777474.md`
- Jet-space observability quotients and cocycles govern bubble shares in ray-crossing operators (`genial-sleek-koala`): `cosci/run-1/high-potential/jet-space-observability-quotients-and-cocycles-govern-bubble-cad3b65b.md`
- Local Jet-Space Substitution and Observability Quotients Classify Conant Gasket Ray-Crossing Dynamics (`upstanding-chrome-gerbil`): `cosci/run-1/high-potential/local-jet-space-substitution-and-observability-quotients-cla-68e76467.md`
- Use Twisted Cartier Operators and Mahler-Cartier Duality to Study Ray Crossings (`carefree-pistachio-gazelle`): `cosci/run-1/high-potential/use-twisted-cartier-operators-and-mahler-cartier-duality-to-59ed1a1b.md`

This idea was abandoned.

## References
<!-- citation_style: ieee -->

[166] M. Rigo, [**Numeration Systems: a Link between Number Theory and Formal Language   Theory**](https://arxiv.org/abs/1204.5887), *arxiv.org*, 2012.

[173] C. Wang, [**Expansions in completions of global function fields**](https://arxiv.org/abs/2404.09175), *arxiv.org*, 2024.

[631] A. I. S. Moldenhauer and G. Rosenberger, [**Cryptographic protocols based on Nielsen transformations**](https://arxiv.org/abs/1504.03141), *arxiv.org*, 2015.

[632] [**Lyndon, R.C. and Schupp, P.E. (1977) Combinatorial Group Theory. Ergebnisse der Mathematik und ihre Grenzgebiete 89, Springer-Verlag, New York. - References - Scientific Research Publishing - SciRP.org**](https://www.scirp.org/reference/referencespapers?referenceid=1900028), *scirp.org*.

[633] R. D. Wade, [**Folding free-group automorphisms**](https://arxiv.org/abs/1111.6794), *arxiv.org*, 2011. 10.1093/qmath/hat002

[634] J. S. Ellenberg, [**Superstrong approximation for monodromy groups**](https://arxiv.org/abs/1210.3757), *arxiv.org*, 2012.

[635] W. Chen, [**Nonabelian level structures, Nielsen equivalence, and Markoff triples**](https://arxiv.org/abs/2011.12940), *arxiv.org*, 2020.

[636] A. Malyshev and I. Pak, [**Growth in product replacement graphs**](https://arxiv.org/abs/1304.5320), *arxiv.org*, 2013.

[637] A. Lubotzky, [**Expander Graphs in Pure and Applied Mathematics**](https://arxiv.org/abs/1105.2389), *arxiv.org*, 2011.

[638] [**Finite nilpotent group - Groupprops**](https://groupprops.subwiki.org/wiki/Finite_nilpotent_group), *subwiki.org*.

[639] I. Morales, [**On the profinite rigidity of free and surface groups**](https://www.ncbi.nlm.nih.gov/pmc/articles/PMC11424743/), *Mathematische Annalen*, 2023. 10.1007/s00208-023-02785-6

[640] A. Conversano, [**Nilpotent groups, o-minimal Euler characteristic, and linear algebraic groups**](https://arxiv.org/abs/1904.09738), *arxiv.org*, 2019.

[641] [**3 p-groups**](https://people.brandeis.edu/~igusa/Math131b/pGroups.pdf), *brandeis.edu*.

[642] M. Szymik and T. Vik, [**Groups, conjugation and powers**](https://arxiv.org/abs/2111.08998), *arxiv.org*, 2021. 10.2140/involve.2025.18.387

[643] [**Group rings that are weakly quadratent - HEP Journals**](https://journal.hep.com.cn/aimsmath/EN/PDF/10.3934/math.20261306), *hep.com.cn*.

[644] K. Cziszter, [**On the Noether number of $p$-groups**](https://arxiv.org/abs/1604.01938), *arxiv.org*, 2016.

[645] [**A5 is the unique simple non-abelian group of smallest order - Groupprops**](https://groupprops.subwiki.org/wiki/A5_is_the_unique_simple_non-abelian_group_of_smallest_order), *subwiki.org*.

[646] N. Caplinger and K. Kordek, [**Small Quotients of Braid Groups**](https://arxiv.org/abs/2009.10139), *arxiv.org*, 2020.

