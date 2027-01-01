

THREAD 3 - BREAK THE GENERAL (b,m) THEOREMS AT HOSTILE PARAMETERS
SETUP (self-contained)Fix b, m >= 2. The unit square is a grid of cells; column p is counted from the left, row q from the top. One LEVEL adds b-1 evenly spaced vertical rays in every gap, coming down from the top, then b-1 horizontal rays in every gap, coming in from the left. A ray's colour at any point is the sum mod m of the colours of the lines it has crossed so far, frame included. Old lines keep their colours. BLANK PAGE: one cell, frame colour 1. DOODLE: any colours in Z/m on the sides of a starting grid (left side v, top side h). A cell is a BUBBLE if every line drawn inside it at every later level has colour 0.Running sums: P(p,q) = sum_{k<=q} h(p,k); R(p,q) = sum_{k<=p} v(k,q); X and Y are STRICT running sums over columns and rows. With T_e = R + (b-1)XP + eP, the child (bp+e, bq+f) has R' = T_e and P' = P + (b-1)Y T_e + f T_e. New verticals in a cell have colour P, new horizontals T_e. Conant's gasket is b = m = 2.
RULES OF ENGAGEMENTYour job is to BREAK the claims below, not to confirm them. Write your own code from the definitions; first test it against direct drawing of segments at small levels. Use exact arithmetic. A counterexample must give b, m, the doodle, the cell's digit address, the level, and a direct-drawing check that does not use the running sums. If you cannot break a claim, say "not broken", state the exact range tested, and name the weakest logical step you could not verify. Keep measured, computer-exhaustive and proved apart. Included access only: no paid tools, outreach or uploads.
CLAIMSC1. Blank page: if some prime of m does not divide b, there are no bubbles. If every prime of m divides b, bubbles fill the page, EXCEPT when 8|m and b = 2 mod 4; there they never fill it.C2. In the non-exceptional case above, one fixed digit address is a bubble in every cell of EVERY doodle.C3. If m|b, b>=3 and b(b-1)/2 = 0 mod m, the descendant with digits (e,f) = (0,1),(2,1),(0,0) is a bubble in every cell of every doodle.C4. Let l be prime, l not dividing b(b-1). U_k = span of the colours (mod l) of sides at depth <= k inside one original cell, as formal combinations of v, h, X^aY^cP, X^aY^cR treated as independent symbols. Then dim U_k = k^2+k+2 for all k.C5. With unequal cuts (b1 parts across, b2 down): if a prime l|m does not divide b2(b2-1), a bubble forces the top edge above it to be 0 mod l; the same with b1 and the left edge.ALSO UNSETTLED: in the exceptional case with 2^k colours, do bubbles exist for EVERY k? Find a k with none, or prove existence.ATTACKS WANTED1. Sweep hostile parameters by exact module computation: m with high prime powers (16, 27, 64, 81, 125), b sharing only some primes, b = 1 mod l, b = 0 mod l, large b, mixed m such as 72, 200, 432. Look especially for failures that start only at a large exponent.2. C4: compute dim U_k by Gaussian elimination from the definition, many (b,l), k as large as possible, without using any series or continued fraction.3. Separately, on the actual blank page (not formal symbols): count the independent colour functions for k = 7 and beyond. A number below k^2+k+2 does not contradict C4 but settles an open question.4. C1/C2: for each boundary case (4 exactly divides b or not; 4 exactly divides m) check the claimed address property over the whole module of states.

4:10AM, 12/31/26

Worked for 2 minutes 29 seconds

Direct-drawing test for Claim C3 across $(b, m)$ pairs up to $(9, 9)$ is still running; waiting for completion before inspecting results.

4:13AM, 12/31/26

Worked for 11 minutes 22 seconds

Exact state-module sweep across 25 prime-power $(b, m)$ cases up to $(4, 64), (3, 81), (5, 125)$, and $(7, 49)$ is running in the background; waiting for completion.

4:24AM, 12/31/26

Worked for 4 minutes 34 seconds

The $p$-adic layer-by-layer lifting sweep across 29 prime-power $(b, p^k)$ configurations (up to $2^6, 3^5, 5^4, 7^3$) is running in the background; waiting for completion.

4:29AM, 12/31/26

Worked for 7 minutes 59 seconds

Claim C5 Part B forced $v(0, q) \equiv 0 \pmod \ell$ across all 10 tested unequal-cut $(b_1, b_2, \ell)$ configurations and grid widths $W = 1, \dots, 5$. Waiting for the background blank-page colour-function rank sweep (Attack 3) to finish.

4:37AM, 12/31/26

Worked for 1 minute 35 seconds

Exact module construction and bubble search for the exceptional case $b = 2, m = 2^k$ ($k = 1, \dots, 6$) is running in the background; waiting for completion.

4:38AM, 12/31/26

Worked for 4 minutes 27 seconds

The $2$-adic module growth analysis up to $k = 10$ and direct-drawing verification for $m = 8, 16$ are running in the background; waiting for completion.

4:43AM, 12/31/26

Worked for 14 minutes 45 seconds

Python script execution failed · 29 minutes 38 seconds

Worked for 36 minutes 7 seconds

### Verdict Summary

None of C1–C5 were broken; C3, C5 (both halves), C1 Part 1, and the $m \in \{2, 4\}$ boundary slice of C2 are proved in full generality, while C1 Part 2, C2 (general high prime powers), and C4 are not broken across extensive exact computations. The unsettled $2^k$ existence question remains open in full generality, though bubbles are verified on the blank page through $k = 12$ ($m = 4096$) for $b = 2$, $k = 7$ ($m = 128$) for $b = 6$, and $k = 6$ ($m = 64$) for $b = 10$. On Attack 3, the actual blank page achieves the full formal rank $k^2 + k + 2$ for all tested depths up to $k = 14$ (no drop occurs at $k \ge 7$ within the tested range).

All code was written from scratch from the grid definitions using exact integer/modular arithmetic and validated first against direct segment-by-segment drawing (no running sums) on random $2 \times 2$ doodles for $(b_1, b_2, m, \text{levels}) \in \{(2,2,2,4), (3,3,5,3), (4,4,8,3), (2,3,7,3), (3,2,12,3), (5,4,16,2)\}$, and the integer operator pullback coefficients $\alpha_b(r, s, e_0; i)$ were verified identically against direct iterated strict prefix sums for $b \in \{2,3,4,5\}$, $r \in \{0,\dots,5\}$, $s \in \{0,1\}$.

CopyExpand

| Target | Verdict | Epistemic Status | Exact Scope / Key Quantitative Result |

| C1 | Not broken (Part 1 proved) | Part 1 Proved; Part 2 Computer-exhaustive per $(b, m)$ (and Proved for $m \in \{2,4\}$) | No-bubble half proved for all $\ell \mid m, \ell \nmid b$. Non-exceptional universal filling verified up to $2^{10}, 3^8, 5^5, 7^4$ and mixed $m \in \{72, 200, 432\}$. Exceptional non-filling proved on full blank-page quotient for $(2, 8)$ (exact share $17/40$ over $\mathbb{Q}$), $(6, 8)$ ($0.516445361712$), $(10, 8)$. |

| C2 | Not broken | Proved for $m \mid b, m \mid \binom{b}{2}$ and for all $b \equiv 2 \pmod 4, m \in \{2, 4\}$; Computer-exhaustive on 40+ other prime powers | Universal bubble words verified on all generators of $V_{b, p^k}$ up to $(4, 2^{10}), (3, 3^8), (5, 5^5), (7, 7^4), (100, 16), (100, 125)$, plus mixed $72, 200, 432$ via CRT. |

| C3 | Proved | Proved over $\mathbb{Z}$ + direct-drawing corroborated | Exact $6 \times 6$ integer matrix product $M(0,0) M(2,1) M(0,1) = 0_{6\times 6}$ holds identically over $\mathbb{Z}$ whenever $m \mid b$ and $m \mid b(b-1)/2$. |

| C4 | Not broken | Computer-exhaustive per $(b, \ell, k)$ | Exact sparse Gaussian elimination over $\mathbb{F}_\ell$ matches $k^2 + k + 2$ on 24 $(b, \ell)$ pairs, up to $k = 14$ ($\dim U_{14} = 212$) for $(2, 3), (2, 5)$. |

| C5 | Proved | Proved (both top-edge and left-edge halves) | Top-edge half follows by columnwise $Y$-induction; left-edge half proved for all $b_1, b_2 \ge 2$ and $\ell \nmid b_1(b_1-1)$ via global row-difference $P'(\cdot, b_2 q+1) - P'(\cdot, b_2 q) = R'(\cdot, b_2 q)$ and $X$-induction on $X'^k R'$. |

| Unsettled $2^k$ | Unsettled (no counterexample found) | Computer-exhaustive witness verification for $b = 2$ ($k \le 12$), $b = 6$ ($k \le 7$), $b = 10$ ($k \le 6$) | Bubbles exist at every tested $k$ (direct-drawing verified at $(2, 8)$ depth 9 and $(2, 16)$ depth 11; exact module-verified through $(2, 4096)$ depth 30). Reduced to a single obstruction bit $\Lambda_k \in \mathcal{O}_k / 2\mathcal{O}_k$. |

| Attack 3 (Blank page, $k \ge 7$) | No drop found | Computer-exhaustive exact $\mathbb{F}_\ell$-rank through $k = 14$ | Actual blank-page colour-function rank equals $k^2 + k + 2$ identically for $(2, 3), (2, 5)$ through $k = 14$ ($212$), $(2, 7)$ through $k = 12$ ($158$), $(3, 5)$ through $k = 11$ ($134$). |

### Claim-by-Claim Analysis

#### C1 (Blank-Page Dichotomy) — Part 1 Proved; Part 2 Not Broken

-

Part 1 (No bubbles when some prime $\ell \mid m$ does not divide $b$) — PROVED.
A bubble mod $m$ is a bubble mod $\ell$. Work over $\mathbb{F}_\ell$:

- If $\ell \mid (b-1)$, then $R' \equiv R + eP$ and $P' \equiv P + fR'$, a determinant-$1$ map on $(P, R)^T$. Since $(P, R) = (1, 1) \not\equiv (0, 0)$ at level $0$, $(P, R)$ never vanishes, so either $P \not\equiv 0$ (new verticals nonzero) or $P \equiv 0, R \not\equiv 0$ (new horizontals $T_e \equiv R \not\equiv 0$).

- If $\ell \nmid b(b-1)$, the recurrence $R' = T_e = R + (b-1)XP + eP$, $P' = P + (b-1)Y T_e + f T_e$ is exact (verticals are drawn before horizontals, and in fixed fine column $bp + e$ the digit $e$ is constant across all rows). In the pullback lemma $(Y^j G)(bq + f_0) = \sum_{i=0}^j c_i (Y^i F)(q)$ for $G(bk+f) = \binom{f}{s} F(k)$, the distance polynomial $g(d) = \sum_{f=0}^{b-1} \binom{f}{s} \binom{bd + f_0 - f - 1}{j-1}$ satisfies $bd + f_0 - f - 1 \ge 0$ for all $d \ge 1$ and $0 \le f, f_0 \le b-1$, so the binomial coefficients coincide identically with the polynomial for all $d \ge 1$, with leading coefficient $c_j = b^j$ ($s = 0$). Induction on $j$ over the universally quantified statement $S(j)$ ("$Y^i P \equiv 0$ and $Y^i T_e \equiv 0 \pmod \ell$ for all $0 \le i \le j$, all $e$, all levels $n \ge n_0$, and all descendants of bubble $C$") is non-circular: $S(j)$ at level $n+1$ gives $Y'^j P' \equiv 0$, whose only order-$(j+1)$ term is $b^j(b-1) Y^{j+1} T_e \equiv 0$, forcing $Y^{j+1} T_e \equiv 0$ and hence $Y^{j+1} P = Y^{j+1}(T_1 - T_0) \equiv 0$. At level $n_0$ and $C = (p, q)$, $(Y^q P)(p, q) = P(p, 0) = h(p, 0) \equiv 0 \pmod \ell$ (and directly $P(p, 0) \equiv 0$ when $q = 0$), contradicting the frame colour $h(p, 0) = 1$.

- Direct-drawing sanity check (partial prime sharing): For $(b, m) = (2, 6)$ and $(2, 12)$, level 4 produces immediate-zero cells (3 cells for $m = 6$: $(q, p) \in \{(13,5),(13,7),(14,12)\}$; 1 cell for $m = 12$: $(14,12)$), and all 100% fail by level 5 (`0/3` and `0/1` remain all-zero). For $(3, 6), (6, 10)$ and $b \equiv 1 \pmod \ell$ cases $(4, 3), (5, 4), (6, 5), (7, 6), (10, 9)$, 0 immediate-zero cells appear across all drawn levels.

-

Part 2 (Non-exceptional filling & exceptional non-filling) — NOT BROKEN.

- Non-exceptional cases: Whenever a universal bubble word $w$ of length $L$ exists mod $m$ (Claim C2), at least a $b^{-2L}$ fraction of descendants of every cell become bubbles within $L$ levels, so by independent repetition along $L$-step blocks, bubbles cover measure $1$ (fill the page) on every doodle, blank page included. This is proved for all $m \mid b, m \mid \binom{b}{2}$ (via C3) and all $b \equiv 2 \pmod 4, m \in \{2, 4\}$ (via our $b \pmod 8$ theorem below), and computer-exhaustively verified for every non-exceptional prime power and mixed modulus in Attacks 1 and 4.

- Exceptional cases ($8 \mid m$ and $b \equiv 2 \pmod 4$): For any prime $p \mid b$, the closed-form pullback coefficient

$$\alpha_b(r, 0, e_0; r-1) = b^{r-2}\left[b(e_0 - 1) - \binom{b}{2} + \frac{b(br - r + 2)}{2}\right]$$

shows that for $r \ge 3$ every prime $p \mid b$ divides $\alpha_b(r, 0, e_0; r-1)$, whereas at $r = 2$, $\alpha_b(2, 0, e_0; 1) \equiv -\binom{b}{2} \pmod p$, which is odd for every $e_0$ when $p = 2, b \equiv 2 \pmod 4$. Consequently, the diagonal self-coefficient of $X^2 Y^2 P$ in $X'^2 Y'^2 P'$ is odd for all $(e_0, f_0)$ (for $b = 2$: $25, 31, 31, 41$). Over $\mathbb{Z}/8\mathbb{Z}$, the Pontryagin dual quotient $\mathcal{O}_{b, 8} / 2\mathcal{O}_{b, 8}$ acquires a unique common pullback-fixed functional $\Lambda_3$ (for $b = 2$: $\Lambda_3 = 4 X^2 Y^2 P + 4 Y^2 R + 4 X Y^2 R \pmod 8$) satisfying $\Lambda_3 \circ M_{e,f} - \Lambda_3 \in 2\mathcal{O}_{b, 8}$ for all $(e, f)$. Once a cell enters $B_2 = (2\mathcal{O}_{b,8})^\perp$ (a mod-4 bubble), $\Lambda_3 \pmod 8$ is permanently frozen: cells with $\Lambda_3 = 4 \pmod 8$ can never become mod-8 bubbles.

- Blank-page trap reachability (exact quotient verification): Tracking the pullback-closed quotient $(2\mathcal{O}_3, \Lambda_3)$ from the blank page root proves that both absorbing classes `('B4', 0)` (sure bubble) and `('B4', 4)` (permanent trap) are reached for all three tested exceptional bases:

- $(b = 2, m = 8)$: $6{,}888$ exact reduced states ($6{,}886$ transient, $1{,}724$ bisimulation-lumped transient classes). Solving $(4I - A)x = b$ and verifying identically over $\mathbb{Q}$ (proved) gives exact blank-page bubble measure $17/40 = 0.425$ (maximum denominator across all $1{,}724$ classes is $40$).

- $(b = 6, m = 8)$: $61{,}440$ exact reduced states ($61{,}438$ transient, $15{,}412$ lumped classes), both absorbing classes reached; converged numerical bubble share $0.516445361712$ (max residual $9.99 \times 10^{-16}$).

- $(b = 10, m = 8)$: $61{,}440$ exact reduced states ($61{,}438$ transient, $15{,}412$ lumped classes), both absorbing classes reached (numerical iteration timed out after full state-graph construction; non-filling is already proved by reachability of `('B4', 4)`).

- Weakest unverified logical step in C1: Two gaps remain unproved in full generality: (i) proving C2/filling for arbitrarily large prime powers $p^k$ when $p \mid b, p \mid \binom{b}{2}$ (see C2 below); and (ii) proving that for every $b \equiv 2 \pmod 4$, the blank page actually reaches a trapped state in `('B4', 4)` (rather than staying inside $\Lambda_3 = 0$ by some arithmetic coincidence at large $b$).

#### C2 (Universal Bubble Address in Every Non-Exceptional Case) — Not Broken

- Exact reduction via $\mathcal{O}_{b, p^k} / p\mathcal{O}_{b, p^k}$ (PROVED): By CRT, a cell is a bubble mod $m = \prod p_i^{v_i}$ iff it is a bubble mod each $p_i^{v_i}$; concatenating universal words for each prime power yields a universal word mod $m$. For a prime power $p^k$ with $p \mid b$, let $V_{b, p^k} = \prod_i \mathbb{Z}/(p^k/g_i)\mathbb{Z}$ be the exact finite pullback-closed monomial module and $\mathcal{O}_{b, p^k} \le \operatorname{Hom}(V_{b, p^k}, \mathbb{Z}/p^k\mathbb{Z})$ the pullback-closed module of observable functionals generated by $P$ and $T_0$. By $\mathbb{Z}/p^k\mathbb{Z}$-linearity, a universal bubble word exists mod $p^k$ if and only if some finite word $w$ maps $\mathcal{O}_{b, p^k}$ into $p\mathcal{O}_{b, p^k}$ (since then $P_{w^k}(\mathcal{O}_{b, p^k}) \subseteq p^k \mathcal{O}_{b, p^k} = \{0\}$).

- PROVED sub-families:

- All $m \mid b$ with $m \mid \binom{b}{2}$ ($b \ge 3$): Proved via C3 with length-3 word $w_3 = [(0,1),(2,1),(0,0)]$.

- All $b \equiv 2 \pmod 4$ with $m \in \{2, 4\}$: On $V_{b, 4}$, the transition matrices $M_{e,f}$ for digits $(e, f) \in \{0, 1\}^2$ involve $\alpha_b(r, s, e_0; i) \pmod 4$ only for $r \le 2$, which are polynomial in $b$ with denominators dividing $6$ ($3$ invertible mod $4$), hence depend only on $b \pmod 8$ (verified identically across $b \in \{2, 10, 18, 26\}$ and $b \in \{6, 14, 22, 30\}$). Explicit universal words over $\{0, 1\}^2$ kill all generators of $V_{b, 4}$:

- $b \equiv 2 \pmod 8$ (len 16): `[(1,1),(0,1),(1,0),(1,0),(0,0),(1,1),(0,1),(1,1),(0,1),(1,0),(0,0),(0,0),(0,1),(0,0),(0,1),(0,0)]`.

- $b \equiv 6 \pmod 8$ (len 15): `[(1,1),(0,1),(0,1),(1,1),(0,1),(0,0),(1,1),(0,1),(1,1),(0,0),(1,0),(0,0),(0,1),(1,0),(1,0)]`.

- Computer-exhaustive range verified (exact universal words checked on every generator of $V_{b, p^k}$ / full Howell basis of $\mathcal{O}_{b, p^k}$):

- $p = 2, 4 \mid b$: $(4, 2^k)$ for $k = 1 \dots 10$ (up to $m = 1024$); $(8, 2^k)$ for $k = 3 \dots 6$; $(12, 8), (12, 16), (20, 8), (20, 16), (24, 16), (100, 16)$.

- Odd $p \mid b$: $(3, 3^k)$ for $k = 1 \dots 8$ (up to $m = 6561$); $(6, 9), (6, 27), (6, 81), (9, 243), (12, 9), (12, 27), (15, 9), (18, 9), (24, 27), (30, 9)$; $(5, 5^k)$ for $k = 1 \dots 5$ (up to $m = 3125$); $(10, 25), (10, 125), (15, 25), (20, 25), (30, 25), (100, 125)$; $(7, 7^k)$ for $k = 1 \dots 4$ (up to $m = 2401$).

- Mixed moduli via CRT (explicit power of $w_3$ kills every prime-power factor): $(12, 72)$ via $w_3^3$ (len 9); $(20, 200)$ via $w_3^3$ (len 9); $(12, 432)$ and $(24, 432)$ via $w_3^4$ (len 12).

- Weakest unverified logical step in C2 (critical nuance discovered in Attack 1):
For every tested non-exceptional case with $p \mid b$ and $p \mid \binom{b}{2}$, the C3 word $w_3 = [(0,1),(2,1),(0,0)]$ was nilpotent on $\mathcal{O}_{b, p^k}/p\mathcal{O}_{b, p^k}$ — however, its nilpotency index is NOT uniformly $2$: for $(b = 3, m = 3^k)$, the minimal $r$ with $P_{w_3}^r(\mathcal{O}) \subseteq 3\mathcal{O}$ was $r = 2$ for $k \in \{2,\dots,7\}$ ($3^2$ through $3^7 = 2187$), and jumped to $r = 3$ at $k = 8$ ($m = 6561$, requiring $w_3^{12}$ to kill $\mathcal{O}_{3, 3^8}$) when scaled degree-$(4,4)$ observables entered the normalized quotient $\mathcal{O}/3\mathcal{O}$. Because rescaling by $g_i$ can cancel factors of $p$ in off-diagonal pullback entries, proving that $P_{w_3}$ (or some word) stays nilpotent on $\mathcal{O}_{b, p^k}/p\mathcal{O}_{b, p^k}$ for all $k \ge 1$ — i.e., ruling out an off-diagonal mod-$p$ cycle at arbitrarily high $k$ — is the unverified step.

#### C3 (Universal Length-3 Bubble Word When $m \mid b$ and $m \mid \binom{b}{2}$) — PROVED

- Proof over $\mathbb{Z}$: Under $b \equiv 0 \pmod m$ and $\binom{b}{2} = b(b-1)/2 \equiv 0 \pmod m$, every $i \ge 1$ block-sum coefficient in $\alpha_b(1, 0, e_0; 1) = b$ and $\alpha_b(1, 1, e_0; 1) = \binom{b}{2}$ vanishes mod $m$, and $B = b - 1 \equiv -1 \pmod m$. Therefore the $6$-coordinate state vector $u = (P, R, XP, YP, YR, XYP)^T \pmod m$ closes under exact $(b, m)$-independent integer matrices $M(e, f) \in \mathbb{Z}^{6 \times 6}$ (verified identically against the symbolic pullback engine for $(3, 3), (5, 5), (8, 4), (9, 9)$). Direct exact integer multiplication yields:

$$M(0, 0) \, M(2, 1) \, M(0, 1) = 0_{6 \times 6} \quad \text{identically over } \mathbb{Z}.$$

Thus, for every $b \ge 3$ and $m \ge 2$ satisfying $m \mid b$ and $m \mid b(b-1)/2$, the descendant with digits $(0, 1), (2, 1), (0, 0)$ has $u' \equiv 0 \pmod m$ in every cell of every doodle, hence is a bubble. (Also verified exhaustively over digits $\{0..3\}^2$: no length-2 product vanishes identically over $\mathbb{Z}$.)

- Direct-drawing corroboration: 0 failures across blank pages and random $2 \times 2$ / $3 \times 3$ doodles for $(3, 3), (4, 2), (5, 5), (6, 3), (7, 7), (8, 4), (9, 3), (9, 9)$ (1–2 subsequent levels checked).

#### C4 (Formal Dimension $\dim U_k = k^2 + k + 2$) — Not Broken

- Attack 2 exact Gaussian elimination results (from definition, no series/continued fractions):
Matched $\dim U_k = k^2 + k + 2$ across all 24 tested $(b, \ell)$ pairs with $\ell \nmid b(b-1)$:

- $k \le 14$ ($\dim U_{14} = 212$): $(2, 3), (2, 5)$.

- $k \le 12$ ($\dim U_{12} = 158$): $(2, 7)$.

- $k \le 11$ ($\dim U_{11} = 134$): $(3, 5)$.

- $k \le 10$ ($\dim U_{10} = 112$): $(2, 11), (2, 13), (2, 17), (2, 101), (3, 7)$.

- $k \le 9$ ($\dim U_9 = 92$): $(3, 11), (3, 13), (4, 5), (4, 7)$.

- $k \le 8$ ($\dim U_8 = 74$): $(4, 11), (5, 3), (5, 7)$.

- $k \le 7$ ($\dim U_7 = 58$): $(5, 11), (6, 7), (6, 11), (7, 5)$.

- $k \le 6$ ($\dim U_6 = 44$): $(7, 11), (8, 3), (8, 5), (10, 7)$.
(Cross-checked at $(2, 3, k \le 4)$ against brute-force enumeration of all $4^k$ digit paths: `[2, 4, 8, 14, 22]`.)

- Observed algebraic structure & weakest unverified logical step:
Under the monomial ordering `(a + c, a, c, v < h < P < R)`, across every tested pair and every depth $k \ge 1$ (explicitly verified through $k = 14$ for $(2, 3), (2, 5)$ and verified as an exact set equality for $(2, 3), k = 2 \dots 6$), the pivot set of $U_k$ is identically

$$\{v, h\} \cup \{X^a Y^c P : 0 \le a \le k,\; 0 \le c \le k - 1\},$$

adding exactly $2k$ new pivots at depth $k$ (the $k+1$ pivots $X^a Y^{k-1} P$ for $a \le k$ and the $k-1$ pivots $X^k Y^c P$ for $c \le k-2$). No $R$-pivot ever separates from $S = R + (b-1)XP$: projecting $U_k / \operatorname{span}\{v, h\}$ onto the $P$-monomials is injective in every tested case. The weakest unverified step is proving both halves of this rigidity for all $k$: (a) why the $k^2 - k$ linear relations locking $\{X^a Y^c R\}$ to $\{X^a Y^c P\}$ persist for all $k$ without an $R$-pivot ever splitting off (which would push $\dim U_k > k^2 + k + 2$), and (b) why all $k(k+1)$ rectangular $P$-pivots remain non-degenerate mod $\ell$ for arbitrary $k$ (even when $k \ge \ell$, where binomial coefficients in $\alpha_b$ vanish mod $\ell$ — note $k = 14 \gg \ell = 3, 5, 7$ already crosses multiple $\ell$-adic thresholds without rank drop).

#### C5 (Unequal Cuts $(b_1, b_2)$ Edge Forcing) — PROVED (Both Halves)

Let $b_1, b_2 \ge 2$, $B_1 = b_1 - 1$, $B_2 = b_2 - 1$, and suppose cell $C = (p_0, q_0)$ at level $n_0$ is a bubble mod $m$, hence mod $\ell \mid m$. Recall the exact unequal-cut recurrence for every cell $(p, q)$ of the entire grid:

$$R'(b_1 p + e, b_2 q + f) = T_e(p, q) = R(p, q) + B_1 (XP)(p, q) + e P(p, q),$$

$$P'(b_1 p + e, b_2 q + f) = P(p, q) + B_2 (Y T_e)(p, q) + f T_e(p, q).$$

-

Top-edge half ($\ell \nmid b_2(b_2 - 1) \implies h(p_0, 0) \equiv 0 \pmod \ell$) — PROVED.
Identical to the C1 Part 1 proof: expanding $Y'^j P'(b_1 p + e, b_2 q + f_0)$ uses only $b_2$, isolating $b_2^j B_2 Y^{j+1} T_e \equiv 0 \pmod \ell$; since $b_1 \ge 2$, $T_1 - T_0 = P$ gives $Y^{j+1} P \equiv 0 \pmod \ell$. At level $n_0$, $(Y^{q_0} P)(p_0, q_0) = P(p_0, 0) = h(p_0, 0) \equiv 0 \pmod \ell$ (and $P(p_0, 0) \equiv 0$ directly when $q_0 = 0$).

-

Left-edge half ($\ell \nmid b_1(b_1 - 1) \implies v(0, q_0) \equiv 0 \pmod \ell$, regardless of $b_2 \pmod \ell$) — PROVED.
Note that when $\ell \mid b_2$, $W_\infty$ never contains $X^a R$ alone as a formal symbol (its $Y$-order caps at $c \le 1$ and $\dim W_k = 2k + 4$); nevertheless, the left edge is still forced to $0 \pmod \ell$ on every finite grid as follows:

- Case $p_0 = 0$: $0 \equiv T_0(0, q_0) = R(0, q_0) + B_1(XP)(0, q_0) = R(0, q_0) = v(0, q_0) \pmod \ell$.

- Case $p_0 \ge 1$: Define $S(k)$ ($k \ge 0$): "For every level $n \ge n_0$, every descendant $(p, q)$ of $C$ at level $n$, and all $e_0 < b_1, f_0 < b_2$, $(X'^k R')(b_1 p + e_0, b_2 q + f_0) \equiv 0 \pmod \ell$."

- Base $k = 0$: $(X'^0 R')(b_1 p + e_0, b_2 q + f_0) = T_{e_0}(p, q) \equiv 0 \pmod \ell$ by the bubble definition.

- Global row-difference identities (using $b_2 \ge 2$): Across all columns $x = b_1 u + e \ge 0$ (including outside $C$), $R'(x, b_2 q + f)$ is independent of $f$, and

$$P'(x, b_2 q + 1) - P'(x, b_2 q + 0) = T_e(u, q) = R'(x, b_2 q + 0).$$

Since $X'^a$ acts strictly horizontally along a fixed row, it commutes with this row difference, giving for every $a \ge 0$:

$$(X'^a P')(x, b_2 q + 1) - (X'^a P')(x, b_2 q + 0) = (X'^a R')(x, b_2 q + 0),$$

$$(X'^a T_0')(x, b_2 q + 1) - (X'^a T_0')(x, b_2 q + 0) = B_1 (X'^{a+1} R')(x, b_2 q + 0).$$

- Base $k = 1$: Evaluating $T_0' \equiv 0$ at descendants $(b_1 p + e_0, b_2 q + 1)$ and $(b_1 p + e_0, b_2 q + 0)$ and subtracting yields $B_1 (X' R')(b_1 p + e_0, b_2 q + 0) \equiv 0 \pmod \ell$; since $\ell \nmid B_1$ and $R'$ is independent of $f_0$, $S(1)$ holds.

- Induction $S(0), \dots, S(k) \implies S(k+1)$ ($k \ge 1$): Apply $S(k)$ at level $n+1$ to $x = b_1 p + e_0$ and $y \in \{b_2 q + 0, b_2 q + 1\}$ with $e_0'' = 0$. Expanding $(X''^k R'')(b_1 x, b_2 y)$ via the $X$-pullback lemma on $R''(b_1 u + e, b_2 y) = T_0'(u, y) + e P'(u, y)$ gives (since $a = 0$ has $\binom{0}{k} = \binom{0}{k+1} = 0$ for $k \ge 1$):

$$0 \equiv \sum_{a=1}^k \alpha_{b_1}(k, 0, 0; a) (X'^a T_0')(x, y) + \sum_{a=1}^k \alpha_{b_1}(k, 1, 0; a) (X'^a P')(x, y) \pmod \ell.$$

Subtracting $y = b_2 q + 0$ from $y = b_2 q + 1$ yields:

$$0 \equiv \sum_{a=1}^k \alpha_{b_1}(k, 0, 0; a) B_1 (X'^{a+1} R')(x, b_2 q + 0) + \sum_{a=1}^k \alpha_{b_1}(k, 1, 0; a) (X'^a R')(x, b_2 q + 0) \pmod \ell.$$

By $S(1), \dots, S(k)$ at level $n$, every term vanishes except $a = k$ in the first sum:

$$b_1^k B_1 (X'^{k+1} R')(b_1 p + e_0, b_2 q + 0) \equiv 0 \pmod \ell.$$

Since $\ell \nmid b_1(b_1 - 1)$, $S(k+1)$ follows (with zero circularity).

- Conclusion: Applying $S(b_1 p_0)$ at level $n_0$ with $(e_0, f_0) = (0, 0)$ yields

$$0 \equiv (X'^{b_1 p_0} R')(b_1 p_0, b_2 q_0) = \sum_{u=0}^{b_1 p_0 - 1} \binom{b_1 p_0 - u - 1}{b_1 p_0 - 1} R'(u, b_2 q_0) = R'(0, b_2 q_0) = T_0(0, q_0) = v(0, q_0) \pmod \ell.$$

- Computational corroboration: Truncating $W_{22}$ to $a \le p, c \le 1$ gave full rank $4(p+1)$ (nullity $0$, forcing all $c = 0$ monomials including $X^p R$) for all $p \le 7$ across $(2,3,3), (2,5,5), (3,5,5), (2,6,3)$.

#### Unsettled Question: Exceptional $2^k$ Case ($b \equiv 2 \pmod 4$, $m = 2^k$)

- Status: Unsettled (neither broken nor proved for all $k$).

- Exact structural characterization (computer-exhaustive per $k$):
For $b = 2$ ($k = 3 \dots 10$) and $b = 6$ ($k = 3 \dots 7$), Pontryagin duality identifies $\operatorname{Hom}(B_{k-1}/B_k, \mathbb{F}_2) \cong \mathcal{O}_{b, 2^k} / 2\mathcal{O}_{b, 2^k}$. Across every tested $k \ge 3$, $\mathcal{O}_{b, 2^k} / 2\mathcal{O}_{b, 2^k}$ has dimension 1 of common pullback-fixed functionals, spanned by a unique functional $\Lambda_k$ always led by $4 X^2 Y^2 P$ (e.g., for $b = 2$: $\Lambda_3 = 4 P_{2,2} + 4 R_{0,2} + 4 R_{1,2}$; $\Lambda_4 = 4 P_{2,2} + 4 R_{0,2} + 12 R_{1,2}$), and the complement $\ker(\Lambda_k) \subset B_{k-1}/B_k$ always admits a universal killing word (length $\le 18$ for $b = 2, k \le 10$; length $\le 13$ for $b = 6, k \le 5$). Thus, every mod-$2^{k-1}$ bubble with $\Lambda_k(v) \equiv 0 \pmod{2^k}$ lifts to a mod-$2^k$ bubble, while every mod-$2^{k-1}$ bubble with $\Lambda_k(v) \equiv 2^{k-1} \pmod{2^k}$ is permanently trapped.

- Verified blank-page bubbles (exact module check across the full Howell basis of $\mathcal{O}_{b, 2^k}$, plus direct drawing at $m = 8, 16$):

CopyExpand

| $k$ | $m = 2^k$ | $b = 2$: verified bubble depth (direct-drawn?) | $b = 6$: verified bubble depth | $b = 10$: verified bubble depth |

| 1 | 2 | 3 | 2 | 2 |

| 2 | 4 | 5 | 3 | 3 |

| 3 | 8 | 9 (direct-drawn at `(147, 265)` through lv 12) | 4 | 5 |

| 4 | 16 | 10 (also direct-drawn at depth 11, `(936, 1061)` through lv 13) | 6 | 7 |

| 5 | 32 | 13 | 9 | 9 |

| 6 | 64 | 15 | 10 | 11 |

| 7 | 128 | 17 | 12 | Not tested |

| 8 | 256 | 19 | Not tested | Not tested |

| 9 | 512 | 23 | Not tested | Not tested |

| 10 | 1024 | 24 | Not tested | Not tested |

| 11 | 2048 | 28 | Not tested | Not tested |

| 12 | 4096 | 30 | Not tested | Not tested |

- What blocks an all-$k$ proof: To prove existence for all $k$, one must show (1) that $\operatorname{Fix}(\mathcal{O}_{b, 2^k}/2\mathcal{O}_{b, 2^k})$ stays $1$-dimensional with $\ker(\Lambda_k)$ universally killable for all $k$, and (2) that from a non-trapped state in $B_{k-1} \setminus B_k$ (or earlier), the branching choices of $2\mathcal{O}_{b, 2^{k+1}}$-shifts $\Lambda_{k+1} \circ M_w - \Lambda_{k+1}$ can always steer $\Lambda_{k+1}$ to $0 \pmod{2^{k+1}}$ upon entering $B_k$.

### Summary of Attacks 1–4

Attack 1 & Attack 4 Exact Parameter Tables

- Attack 1 (Hostile prime powers, mixed moduli, large $b$, partial primes, $b \equiv 1 \pmod \ell$):

- High prime powers (all PROVED C2 via exact Howell $\mathcal{O}_{b, p^k}$): $(4, 2^7=128)$ [$|V|=22, w_3^2 \in 2\mathcal{O}$], $(4, 2^8=256)$ [$|V|=22, w_3^2 \in 2\mathcal{O}$], $(4, 2^9=512)$ [$|V|=26, w_3^9 = 0$], $(4, 2^{10}=1024)$ [$|V|=26, w_3^{10} = 0$], $(8, 64)$ [$|V|=13, w_3^2 \in 2\mathcal{O}$], $(3, 3^6=729)$ [$|V|=26, w_3^2 \in 3\mathcal{O}$], $(3, 3^7=2187)$ [$|V|=35, w_3^{10} = 0$], $(3, 3^8=6561)$ [$|V|=39, w_3^3 \in 3\mathcal{O}, w_3^{12} = 0$], $(5, 5^4=625)$ [$|V|=22, w_3^2 \in 5\mathcal{O}$], $(5, 5^5=3125)$ [$|V|=26, w_3^5 = 0$], $(7, 7^3=343)$ [$|V|=15, w_3^2 \in 7\mathcal{O}$], $(7, 7^4=2401)$ [$|V|=22, w_3^4 = 0$], $(9, 3^5=243)$ [$|V|=15, w_3^2 \in 3\mathcal{O}$].

- Mixed moduli $m \in \{72, 200, 432\}$:

- Non-exceptional (PROVED C2 via CRT): $(12, 72)$ [$w_3^3$, len 9], $(20, 200)$ [$w_3^3$, len 9], $(12, 432)$ [$w_3^4$, len 12], $(24, 432)$ [$w_3^4$, len 12].

- Exceptional (failed at $2^3 = 8$ as predicted by C1/C2, succeeded on odd prime-power factor): $(6, 72), (6, 432), (18, 72), (10, 200), (30, 72), (30, 200)$.

- Large $b$ (all PROVED C2 on non-exceptional factors): $(15, 9), (15, 25), (30, 4), (30, 9), (30, 25), (100, 16), (100, 125)$.

- Partial prime sharing & $b \equiv 1 \pmod \ell$: proved no bubbles by C1 Part 1; direct-drawing corroborated on $(2, 6), (2, 12), (3, 6), (6, 10), (4, 3), (5, 4), (6, 5), (7, 6), (10, 9)$.

- Attack 4 (2-adic boundary matrix over full state module $V_{b, 2^k}$):

- $2 \parallel b,\; 2 \parallel m$ ($m = 2$): $(2, 2)$ $|V|=6$, 35 blank states, 0 trapped, universal word len 9 (PROVED for all $b \equiv 2 \pmod 4$).

- $2 \parallel b,\; 4 \parallel m$ ($m = 4$): $(2, 4)$ $|V|=13$, 3,444 blank states, 0 trapped, universal word len 16; $(6, 4), (10, 4)$ $|V|=13$, 30,720 blank states, 0 trapped, universal word len 15 (PROVED for all $b \equiv 2 \pmod 4$ via $b \pmod 8$ invariance).

- $2 \parallel b,\; 8 \mid m$ ($m = 8$): $(2, 8), (6, 8), (10, 8), (18, 8), (30, 8)$ all have $|V|=15, \dim(\mathcal{O}/2\mathcal{O}) = 12$, unique fixed obstruction $\Lambda_3$ leading on $4 X^2 Y^2 P$, NO universal word; blank page reaches both `('B4', 0)` and `('B4', 4)` in $(2, 8), (6, 8), (10, 8)$.

- $4 \parallel b,\; 4 \parallel m$ and $4 \parallel b,\; 8 \mid m$: $(4, 4)$ 544 blank states, 0 trapped, universal word len 6; $(4, 8)$ 21,054 blank states, 0 trapped, universal word len 8; $(4, 16) \dots (4, 1024)$ all universally killed by powers of $w_3$ (no fixed functional in $\mathcal{O}/2\mathcal{O}$).

- $8 \mid b,\; 8 \mid m$: $(8, 8)$ 8,576 blank states, 0 trapped, universal word len 6; $(8, 16), (8, 32), (8, 64)$ all universally killed by powers of $w_3$.

- Attack 3 (Actual blank page independent colour functions for $k \ge 7$):
Evaluating the exact formal basis of $U_k$ directly on the level-$n$ blank-page grid (cross-checked against direct level-$(n+k)$ segment drawing at $(2, 3, n = 3, k = 4) \to \text{rank } 22$) and performing exact Gaussian elimination over $\mathbb{F}_\ell$:

- $(b = 2, \ell = 3)$ at $n = 6$ ($4{,}096$ cells): exact $\mathbb{F}_3$-ranks for $k = 0 \dots 14$ are `[2, 4, 8, 14, 22, 32, 44, 58, 74, 92, 112, 134, 158, 184, 212]` $= k^2 + k + 2$ identically. (At $n = 3$, $64$ cells, rank hits the full $58$ at $k = 7$ before saturating at the grid cell count $64$ for $k \ge 8$.)

- $(b = 2, \ell = 5)$ at $n = 6$: exact $\mathbb{F}_5$-ranks for $k = 0 \dots 14$ equal $k^2 + k + 2$ identically (`212` at $k = 14$).

- $(b = 2, \ell = 7)$ at $n = 6$: exact $\mathbb{F}_7$-ranks for $k = 0 \dots 12$ equal $k^2 + k + 2$ identically (`158` at $k = 12$).

- $(b = 3, \ell = 5)$ at $n = 4$ ($6{,}561$ cells): exact $\mathbb{F}_5$-ranks for $k = 0 \dots 11$ equal $k^2 + k + 2$ identically (`134` at $k = 11$).
Because the rank on a single finite blank-page level $n$ already attains the formal upper bound $\dim U_k = k^2 + k + 2$, the actual blank-page function rank is proved to equal $k^2 + k + 2$ (no drop below formal dimension) across all larger levels $n$ as well for these $(b, \ell, k)$ ranges.

5:35AM, 12/31/26

