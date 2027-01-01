

Locate published definitions and prior proofs of the Conant gasket theorem

1:11AM, 12/31/26

Worked for 37 seconds

Locating published definitions, formal statements, and prior proofs of the Conant gasket theorem, along with related no-bubble or topological-gasket results in the mathematics literature.

1:12AM, 12/31/26

Locate published definitions and prior proofs of the Conant gasket theorem
Literature Search arXiv Deep Review Literature Review

1:12AM, 12/31/26

Worked for 2 minutes 15 seconds

Broader literature queries returned no journal articles matching Conant's gasket, while project records identify key references including M. Douglas McIlroy's Dartmouth technical report, N. J. A. Sloane's notes, OEIS sequence A328078, and a Gathering 4 Gardner presentation. Searching arXiv and literature indices for McIlroy, Sloane, and A328078 while inspecting the primary reference materials in the project archive.

1:15AM, 12/31/26

 Agent would like to pull from Literature Search arXiv that has specific terms and licenses. You can view it here . Please make sure you understand the license when using this.

Allow (This conversation)

Worked for 7 minutes 57 seconds

### Verdict dictionary.cambridge.org

Verified (within searched databases): No peer-reviewed journal publication and no arXiv preprint exists on the Conant gasket or on any theorem called "the Conant gasket theorem." An arXiv search was executed across `"Conant gasket"`, `"Conant's gasket"`, `A328078`, companion OEIS identifiers (`A328079`–`A337780`), `McIlroy`, and `Terlep` queries and returned 0 matching preprints (the 15 `au:McIlroy` records returned are by unrelated authors). OEIS Project literature tracking currently lists 0 works in Added to project and 5 works in Needs review, none of which is a peer-reviewed Conant gasket paper.

Sourced: The sole substantial public mathematical exposition with formal proofs is M. Douglas McIlroy's unrefereed institutional technical report, Reasoning about the Conant Gasket (Dartmouth College Computer Science Technical Report TR2023-1003, 2023) Dartmouth, which explicitly states on p. Dartmouth 1: "I am not aware of any pertinent peer-reviewed literature." All other located public works are grey literature (OEIS entries, preliminary notes, conference talks, and code).

Unverified / Blocking novelty claims: Three grey-literature items referenced in the project archive (conant-gasket-package.zip) could not be retrieved: Jim Conant's October 5, 2019 Facebook post, Jim Conant's 2026 LinkedIn post describing Art Terlep's generalization, and GitHub issue https://github.com/lefttosolve2/open-math-agents/issues/293822 (reported there as a region-count proof). Because these three items were not read, absolute novelty of the $(b,m)$ generalization or region-count results cannot be certified.

### 1. Disambiguation of "the Conant Gasket Theorem"

No public work uses the phrase "the Conant gasket theorem." Across the grey literature and the unpublished local drafts (co-scientist-brief.md and conant-gasket-package.zip), four distinct statements appear: OEIS

CopyExpand

| Claim / Theorem Cluster | Scope | Primary Origin | Proof Status |

| 1. Structural properties (transpose-and-stretch, slabwise periodicity, ruler ticks) | $b=m=2$ Dartmouth | Conjectured by Sloane & Fathauer/Sigrist (OEIS A328078, 2019) OEIS; proved by McIlroy (2023, TR2023-1003) Dartmouth | Sourced & Verified (with minor proof defects detailed in §3) Dartmouth |

| 2. Region-count recurrence & g.f. (OEIS A328078 / A328080) | $b=m=2$ OEIS | Conjectured by Colin Barker (Oct 15, 2019); checked to 40 terms by Sloane (Sep 8, 2020) OEIS | Conjectural in OEIS & McIlroy (2023); claimed GitHub proof (`open-math-agents` #293822) is Unverified Dartmouth |

| 3. Bubble persistence (existence of permanently uncrossed dyadic squares, area $1$, Hausdorff dimension $\log_2 \lambda$) | $b=m=2$ | Posed as an open problem by Jim Conant (G4G16 talk, Feb 2026) YouTube | No published proof; proved only in unpublished local draft (conant_bubbles.tex, Dec 30, 2026) & Lean 4.15 file inside conant-gasket-package.zip |

| 4. $(b,m)$ No-bubble theorem ($\ell \mid m,\ \ell \nmid b \implies$ no bubbles from blank page; $\ell \nmid b(b-1) \implies$ none from any nonzero-mod-$\ell$ top-edge doodle) | General $b \ge 2$, $m \ge 2$ | Unpublished local drafts (co-scientist-brief.md; conant_classification.tex, Theorem 2, Dec 30, 2026) | No published proof located; Terlep's 2026 generalization is Unverified |

### 2. Published and Archived Definitions

#### Definition A — Geometric "Basket-Weave" Dissection ($b=m=2$)

- Sourced from OEIS Foundation (2019/2023, Sequence A328078, https://oeis.org/A328078, based on Robert Fathauer's Oct 2019 email relaying Jim Conant's Oct 5, 2019 Facebook post; named "Conant Gasket" by N. J. A. Sloane on Oct 29, 2019) OEIS, N. J. A. Sloane (Aug 23, 2020, Notes on the Conant Gasket, the Conant Lattice, and Associated Sequences, https://oeis.org/A328078/a328078_2.txt, archived in conant-gasket-package.zip), and Jim Conant (Feb 2026, A Fractal Gasket Construction, G4G16 talk, YouTube https://www.youtube.com/watch?v=vzsd8LW6y9Q, published Oct 14, 2026) YouTube: OEIS

- Start with a unit square. OEIS

- Draw a vertical bisector from bottom to top. OEIS

- Draw a horizontal bisector from left to right, stopping at the vertical line. OEIS

- Draw vertical rays from the bottom edge at midpoints of remaining intervals ($1/4, 3/4, \dots$), starting pen-down and toggling pen off/on at each existing perpendicular segment. OEIS

- Draw horizontal rays from the left edge at midpoints of remaining intervals, starting pen-down and toggling at each existing perpendicular segment. OEIS Repeat steps 4–5.

- Verified orientation discrepancy: OEIS A328078, Conant's Oct 12, 2019 Mathematica implementation in A328078, Sloane (2020), and McIlroy (2023) place the origin $(0,0)$ at the bottom-left and shoot verticals bottom-to-top. OEIS Conant's Feb 2026 G4G16 talk ("two new rays shooting down") and the local drafts (co-scientist-brief.md, conant_bubbles.tex, conant_classification.tex) place $(0,0)$ at the top-left with $y$ increasing downward. Under the reflection $y \mapsto 1-y$, the two definitions are strictly isomorphic (Verified).

#### Definition B — Algebraic Mod-2 Lattice Recurrence ($b=m=2$)

- Sourced from M. Douglas McIlroy (email to Sloane, Feb 6, 2020, reproduced in Sloane, Aug 23, 2020; formalized in McIlroy, 2023, TR2023-1003, Sec. 1, eqs. (1)–(9), https://digitalcommons.dartmouth.edu/cs_tr/385/) DartmouthDartmouth: Dartmouth
On $\mathbb{Z}_{\ge 0}^2$ (even generations $G_n$ magnified by $2^n$ and nested at the origin to form the limit $G = \bigcup_{n \ge 0} G_n$), with `/` denoting integer floor division and sums taken modulo $2$, define $v(i,j), h(i,j) \in \{0,1\}$ as indicator functions for the unit vertical segment $(i,j)\to(i,j+1)$ and horizontal segment $(i,j)\to(i+1,j)$, with initial condition $v(0,0) = h(0,0) = 1$: Dartmouth

$$v(i,j) = \begin{cases} v(i/2, j/2) & (i\text{ even}), \\ \sum_{k=0}^{j/2} h(i, 2k) \pmod 2 & (i\text{ odd}), \end{cases} \qquad h(i,j) = \begin{cases} h(i/2, j/2) & (j\text{ even}), \\ \sum_{k=0}^{i} v(k, j) \pmod 2 & (j\text{ odd}). \end{cases}$$

McIlroy rewrites the odd cases inductively (eqs. (5)–(9)) as $v(i,j) = v(i, j-2) + h(i/2, j/2)$ ($i$ odd) and $h(i,j) = h(i-1, j) + v(i,j)$ ($j$ odd) with $v(i,-2)=v(i,-1)=h(-1,j)=0$.

- Verified equivalence with Sloane (2020): Sloane's Aug 23, 2020 notes replace $h(i, 2k)$ with $h((i-1)/2, k)$ for odd $i$ and state explicit base cases $i=0 \text{ or } j=0 \implies v=h=1$ and $(1,1) \implies (v,h)=(1,0)$. Because $h(2r+1, 2k) = h(r, k)$ by McIlroy's eq. (3), the two definitions generate the exact same binary arrays on $\mathbb{Z}_{\ge 0}^2$. Sloane (2020) also defines the Odd Conant Lattice $(V,H)$ for odd generations $G_{2k+1}$, and McIlroy (2023, Sec. 3.1) factors the step operator as $C = M;W_v;W_h = (T;S_v;W_h)^2 = Q^2$ so that Conant's $k$-th generation is $(Q^k; T^k)(G_0)$. Dartmouth

#### Definition C — Multi-Colour / Multi-Subdivision $(b,m)$ Generalization

- Verified absent from OEIS A328078, Sloane (2020), and McIlroy (2023). OEIS

- Unverified lead: conant_classification.tex (p. 1) and SOURCES.md in conant-gasket-package.zip note that Art Terlep suggested labelling lines by other groups in 2026 (reported in an inaccessible LinkedIn post by Jim Conant). Neither Terlep's exact definition nor any theorem by Terlep was retrieved.

### 3. Line-by-Line Referee Audit of Prior Proofs in McIlroy (2023, TR2023-1003) Dartmouth

All page, equation, and line references below are verified directly against the complete text of M. Douglas McIlroy (2023), Reasoning about the Conant Gasket, TR2023-1003 (https://digitalcommons.dartmouth.edu/cgi/viewcontent.cgi?article=1392&context=cs_tr). DartmouthDartmouth

-

Section 1 (Well-definedness of $G$ and eqs. (1)–(9)):

- Verified correct: Given $v(0,0)=h(0,0)=1$, eqs. (1)–(4) uniquely determine $v(i,j)$ and $h(i,j)$ on $\mathbb{Z}_{\ge 0}^2$ by strong induction on $i+j$.

- Minor typo (p. 2): A horizontal segment between $(i,j)$ and $(i+1,j)$ is said to "encounter vertical $j+1$" (should be vertical $i+1$). Dartmouth

-

Section 2 (Boundary lines, pairing, outer edges of $G_n$, $v(i,2)$; eqs. (10)–(19)):

- Verified correct for all formulas: $v(0,j)=h(i,0)=v(i,0)=h(0,j)=v(i,1)=1$; $v(i,2j)=v(i,2j+1)$; Dartmouth $h(2i,2j)=h(2i+1,2j)$; Dartmouth $h(i,2^n)=\operatorname{bit}(n,i)+1$; Dartmouth $v(2^n,j)=\operatorname{bit}(n+1,j)+1$; Dartmouth and $v(i,2)=0 \iff i \equiv 1 \pmod 4$.

- Minor citation typos (p. 5): In the derivation of (17), the first equality cites `(1)` instead of `(3)`. In (18), the step $h(1,2k)=h(0,k)$ uses `(3)` without citing it.

-

Section 3 (Transpose-and-Stretch; eqs. (20)–(21), proving Sloane's Oct 14, 2019 OEIS conjecture): OEIS

- Statements: $v(i,j)=h(j,2i)$ (20) and $h(i,j)=v(j,2i)=v(j,2i+1)$ (21).

- Verified correct, with two minor omissions/typos:

- Base cases (p. 5): Cites only (10)–(11) for $i=0$ or $j=0$; (12)–(13) are also required (e.g., $v(i,0)=1=h(0,2i)$).

- Upper-limit typo (p. 6): In the odd-$i'$ reduction of (20), the first sum $\sum_{k=0}^{j'} h(i',2k)$ prints upper limit $j'$ instead of $j'/2$.

- Unstated intra-level dependency in the omitted proof of (21): McIlroy writes "(21) may be proved similarly by case analysis on $j'$." For odd $j'$, $h(i',j') = \sum_{k=0}^{i'} v(k,j')$ and $v(j',2i') = \sum_{k=0}^{i'} h(j',2k)$; the $k=i'$ summand requires (20) at the same point $(i',j')$, not strictly smaller $(i,j)$. The induction remains non-circular provided (20) is proved first at $(i',j')$ and then used to establish (21) at $(i',j')$.

-

Section 4 (Periodicity Theorem & Corollary; eqs. (24)–(28)):

- Statement: In slab $S_n = \{(i,j): 0 \le j \le 2^n\}$, $v(i,j)$ and $h(i,j)$ have exact horizontal period $2^{n+1}$ in $i$ Dartmouth; Dartmouth by Section 3, a vertical slab of width $2^n$ has exact vertical period $2^{n+2}$ in $j$.

- Core theorem is Verified TRUE and the mutual-induction architecture is sound, using blocks $B_n = [0, 2^{n+1}-1] \times (2^{n-1}, 2^n]$. Table 1 ($B_2$: $v(i,3)$ sum $6$, odd-$i$ sum $2$; $v(i,4)$ sum $5$, odd-$i$ sum $2$) was independently verified against eqs. (1)–(19). Dartmouth

- Four written defects / gaps found in Section 4:

- Wrong upper sum limit in eq. (28) (p. 9): The Horizontal-bar lemma states $\sum_{i=0}^{2^n - 1} h(i,j) = 0$ on $B_n$, whereas $B_n$ has width $2^{n+1}$ (McIlroy's own proof five lines below sums $i=0$ to $2^{n+1}-1$).

- Index mismatch in the odd-vertical induction step (p. 9): The displayed proof for $B_{n+1}$ (which has $2^{n+1}$ odd verticals) writes upper limit $2^n - 1$ instead of $2^{n+1}-1$ (an off-by-one shift in $n$ matching the error in eq. (28)). Fixing the upper index to $2^{n+1}-1$ makes the step valid for even $j \in (2^n, 2^{n+1}]$ because $j/2 \in B_n$. Dartmouth

- Overly narrow case in the even-$j$ horizontal-bar step (p. 9): The text states "Doubling of even horizontal $j$ in $B_n$ to make horizontal $2j$ produces an even number of pairs...". Dartmouth This omits even horizontals $2j \in B_{n+1}$ arising from odd $j \in B_n$ (e.g., $j=6 \in B_3$ from $j=3 \in B_2$). Dartmouth The argument works cleanly once "even horizontal $j$" is replaced by "any horizontal $j$ in $B_n$" via the full Horizontal-bar lemma on $B_n$.

- Missing base case for the Horizontal-bar lemma on $B_2$ ($j=4$): Table 1 tabulates only $v(i,j)$ (despite its caption mentioning $h(i,j)$). Dartmouth The odd row $j=3$ follows from $v(i,3)$ in Table 1 via eq. (4), while the even row $j=4$ requires checking $h(i,4) = \operatorname{bit}(2,i)+1$ (from eq. (17)), which has 4 bars (2 even-odd pairs) on $0 \le i < 8$. Dartmouth

- Minor prose defect (p. 8): Vertical-bar lemma reads "where $n > 1$ is even" (missing comma after $n > 1$; the parity claim applies to the bar counts, not to $n$).

-

Section 5 (Ruler Ticks along bottom edge, proving Fathauer–Sigrist/Sloane conjecture for OEIS A330569):

- Statement: Tick height preceding odd vertical is $1$; Dartmouth preceding positive even vertical $2i$ is $2^{v_2(i)} + 1$. Dartmouth

- Theorem is Verified TRUE, but the written proof has two unstated steps (pp. 9–10):

- Even-horizontal gaps are unproved in Section 4: Page 10 asserts "In Section [4] it was shown that the final segment on every horizontal in block $B_n$ is a gap." Section 4 proved $h(2^{n+1}-1, j) = 0$ only for odd $j$ (via eq. (6), which holds only for odd $j$). For even $j = 2^a u$ ($u$ odd, $1 \le j \le 2^n$), one must additionally apply eq. Dartmouth (3) $a$ times to get $h(2^{n+1}-1, 2^a u) = h(2^{n+1-a}-1, u) = 0$.

- Translating the top cap to general $2i = (2t+1)2^{n+1}$: The cap $h(2^{n+1}-1, 2^n+1) = 1$ lies at height $2^n + 1$, which is outside $S_n$ (period $2^{n+1}$) and inside $S_{n+1}$ (period $2^{n+2}$). Dartmouth Translating it to every odd multiple $(2t+1)2^{n+1}$ requires $S_{n+1}$ periodicity together with the congruence $(2t+1)2^{n+1} - 1 \equiv 2^{n+1} - 1 \pmod{2^{n+2}}$; Dartmouth McIlroy omits this step (as well as the trivial check for odd verticals $2m+1$ from (11), (12), (17)). Dartmouth

-

Sections 6–8 (Empirical Observations and Explicitly Open Problems):

- Section 6 (Facet shapes & families): Unproved / Empirical only (surveyed exhaustively through $G_{15}$ to 9 shape classes in eq. (29)). McIlroy explicitly leaves completeness of the shape classes and whether all facet families are infinite as open problems in Section 8. In particular, McIlroy does not prove bubble persistence (nor does he state a finite-state automaton or binary-digit closed form for $v, h$, which he lists as an open desideratum in Section 8).

- Section 7–7.1 (Symmetry & color-symmetry trains): Infinite vertical-axis symmetry for Train 1 is sketched via ruler-tick synchronization; McIlroy explicitly states he does not know why the remaining symmetry trains preserve parity (p. 13). In Section 7.1, the base central symmetry eq. (30), $h(6\cdot 2^m - 1, j) = h(6\cdot 2^m, 2^{m+3}-j)$, is asserted without proof.

### 4. Adjacent Published Theorems (Does Known Theory Yield the No-Bubble Theorem Directly?)

To evaluate Question 5 of co-scientist-brief.md, published literature on automatic sequences, linear cellular automata over finite fields/abelian groups, and graph-directed fractals was examined: Jakub Byszewski & Gunther Cornelissen, 2022

- Linear cellular automata & $p$-automaticity:

- Gütschow, J., Nesme, V., & Werner, R. F. (2010), The fractal structure of cellular automata on abelian groups, https://doi.org/10.46298/dmtcs.2759 Johannes Gütschow et al., 2010: proves that every 1D linear CA over a finite abelian group decomposes into prime-power components $\mathbb{Z}_{p^k}^d$ whose spacetime diagrams converge to self-similar matrix substitution patterns at scales $p^{mn}$. Johannes Gütschow et al., 2010

- Rowland, E., & Yassawi, R. (2014), A characterization of $p$-automatic sequences as columns of linear cellular automata, https://doi.org/10.1016/j.aam.2014.10.002 Eric Rowland & Reem Yassawi, 2014, and Rowland, E., & Yassawi, R. (2019), Automaticity and Invariant Measures of Linear Cellular Automata, https://doi.org/10.4153/s0008414x19000488 Eric Rowland & Reem Yassawi, 2019: prove that spacetime diagrams of 1D linear CAs over $\mathbb{F}_p$ with $(-p)$-automatic initial data are $[-p,p]$-automatic (finite $[p,p]$-kernel, algebraic generating function) and give decidability for horizontal $M$-power-freeness. Eric Rowland & Reem Yassawi, 2014

- Byszewski, J., & Cornelissen, G. (2022), Multiband linear cellular automata and endomorphisms of algebraic vector groups, https://doi.org/10.48550/arxiv.2211.02866 (arXiv:2211.02866) Jakub Byszewski & Gunther Cornelissen, 2022: identifies 1D multiband linear CAs over $\mathbb{F}_p^r$ with endomorphisms of $\mathbb{G}_a^r$ over $\mathbb{F}_p[\phi]$ and proves nilpotency equivalences. Jakub Byszewski & Gunther Cornelissen, 2022

- First-order decidability & $p$-adic / graph-directed fractals: William C. Abram & Jeffrey C. Lagarias, 2014

- Bruyère, V., Hansel, G., Michaux, C., & Villemaire, R. (1994) (Sourced secondarily via Finkel & Leroux, 2005, https://doi.org/10.1016/j.ipl.2005.04.004 Alain Finkel & Jérôme Leroux, 2005, and Ollinger & Shallit, 2024, https://doi.org/10.48550/arxiv.2406.17867, arXiv:2406.17867 Nicolas Ollinger & Jeffrey Shallit, 2024; primary 1994 full text not directly retrieved): equates $r$-recognizable sets of integer vectors with first-order definability in $\langle \mathbb{N}, +, \le, V_r \rangle$.

- Mauldin, R. D., & Williams, S. C. (1988) (Sourced secondarily via Abram, W. C., & Lagarias, J. C., 2014, $p$-adic path set fractals and arithmetic, https://doi.org/10.4171/jfg/2 William C. Abram & Jeffrey C. Lagarias, 2014; primary 1988 full text not directly retrieved): establishes Hausdorff dimension of graph-directed self-similar constructions via spectral radius, linked by Abram & Lagarias to $p$-adic finite-automaton path sets with contraction ratio $1/p$. William C. Abram & Jeffrey C. Lagarias, 2014

- Also retrieved from arXiv-backed index: Mathonet, P., Rigo, M., Stipulanti, M., & Zénaïdi, N. (2022), On digital sequences associated with Pascal's triangle, https://doi.org/10.48550/arxiv.2201.06636 (arXiv:2201.06636) Pierre Mathonet et al., 2022 (base-$p$ automaticity of Nim-sum/Pascal digital arrays). Pierre Mathonet et al., 2022

Verified mathematical assessment of coverage: None of these published theorems directly yields the $(b,m)$ no-bubble theorem:

- Characteristic-to-base alignment: The published CA automaticity and matrix-substitution results Eric Rowland & Reem Yassawi, 2014Eric Rowland & Reem Yassawi, 2019Johannes Gütschow et al., 2010 require the scaling base to share the prime characteristic $p$ of the coefficient field/group. That matches the finite-automaton regime where every prime $\ell \mid m$ divides $b$ (including $b=m=2$), not the cross-base regime $\ell \mid m,\ \ell \nmid b$ of the no-bubble theorem.

- Non-local 2D prefix-sum coupling: Each Conant subdivision step couples both spatial axes through unbounded prefix sums ($X$ and $Y$), not a finite-radius 1D local CA rule. The no-bubble mechanism in co-scientist-brief.md exploits precisely the non-vanishing of the leading binomial-difference coefficient $b^j \not\equiv 0 \pmod{\ell}$ under base-$b$ aggregation of iterated prefix sums $Y^j$, forcing a triangular system back to the top boundary $q=0$—a phenomenon outside the scope of same-base $p$-automatic CA theorems.

### 5. Complete Inventory of Unverified / Unretrieved Leads

To preserve strict epistemic accounting, the following external items referenced in OEIS A328078 or conant-gasket-package.zip (SOURCES.md) were not retrieved and remain unverified: OEIS

- Jim Conant (Oct 5, 2019): Original post in the "Bridges - Art and Mathematics" Facebook group (https://www.facebook.com/groups/20666497429/) — inaccessible (also noted inaccessible by Sloane in OEIS A328078 and McIlroy in TR2023-1003). Dartmouth

- Art Terlep / Jim Conant (2026): LinkedIn post describing Terlep's group-labelling generalization — 0 web hits; content and any proved claims unknown. Dartmouth

- GitHub `lefttosolve2/open-math-agents` issue #293822 (https://github.com/lefttosolve2/open-math-agents/issues/293822): Listed in SOURCES.md as reporting a region-count proof ("not read") — 0 web hits; validity and scope unknown.

- Audio/interactive grey literature not directly inspected: N. J. A. Sloane's Sep 10, 2020 Rutgers Experimental Math Seminar video (https://vimeo.com/457349959), Christian Lawson-Perfect's interactive page (https://conant-gasket.think.somethingorotherwhatever.com/), and the May 2025 NodeBox forum thread (https://forum.nodebox.net/t/8997016862/conant-gasket).

1:25AM, 12/31/26

FYI claude and I checked the git.

That's the project I couldn't open earlier. I'm trying it again now.

The repository itself is reachable by git. I'm cloning it read-only and opening the issue page in a separate browser tab, so yours stays put.

It has Lean files for A328078. I'm reading those as text only, along with the issue page.

Their machine is identical to ours, state for state. The second review also names two more projects with notes on this gasket. I'm checking those before claiming the shape results are new.

Reading Eppie's gasket notes and Prizmic's proof repository, plus OEIS A328081 (regions by size), which could already record the missing shapes.

Nobody has the shape result. Eppie's notes simply quote McIlroy's list as complete. Now I'm finishing the source record, typesetting both notes and rebuilding.

One sentence needs to be more candid: we knew a proof had been announced, just not what was in it. Fixing that, then sending.

This time I could read it, and it changes what we can claim: the region-count result is theirs, not ours. **Send Uriel this new zip**; the one from earlier tonight credits that result wrongly.

## What they proved
- **Region count:** Open Math Agents proved Barker's formula in Lean before we did. An equivalent version was merged on 9 December, and the direct proof was submitted on 12 December.
- **Same method:** their proof counts corner cells with an 81-state machine. I decoded their table, and it matches ours state for state.
- **Bit formulas:** the same machine answers McIlroy's question about binary digits, so that one is theirs too.

I haven't compiled their Lean files. They contain no `sorry` or added axioms, and a reviewer there reports that the 9 December proof passes the checker.

## What still looks like ours
I also checked two other projects their reviewers cite, the OEIS pages, and ran a web search. None of them covers these:

| Result | What I found elsewhere |
|---|---|
| McIlroy's shape list is incomplete (4×3, 6×5, 10×9, …), and the corrected list is complete | Nothing; one project (Eppie's notes) quotes his list as it stands |
| Every block with both sides at least 3 starts an infinite family | Nothing |
| The two big bubbles persist, plus the results on colours and other cuts | Nothing in these sources |

That was a short search, not a full literature review. Art Terlep's work on other label sets is still unread, so check with him or Conant before claiming the colour results as new.

## What I changed
- The facet note now credits them for the count and claims only the shapes and families.
- The bubbles note had a remark that depended on Barker's formula being right. It's proved now, so I removed the "if".
- The package includes their proofs, with license and commit recorded.

**Next step:** the shape correction is the easiest result to publish. It's short, it corrects a specific published list, and anyone can check it with McIlroy's own program. I'd have Uriel attack the strip-shortening step in Theorem 2 of the facet note first, because the completeness claim rests on it.

Files are in /mnt/user-data/outputs:
- package/conant-gasket-package.zip
- conant_facets.pdf

2:10AM, 12/31/26

Worked for 2 minutes 38 seconds

### Status of Updated Files & Verification Boundaries

- Workspace state (Verified): The workspace still holds only the earlier conant-gasket-package.zip (65 entries: `conant_bubbles`, `conant_odd`, `conant_classification`, `Conant.lean`, and archived OEIS/Sloane/McIlroy files). Neither the updated package nor conant_facets.pdf (referenced at `/mnt/user-data/outputs/...` from your other session) is present here yet, so Theorem 2's strip-shortening step cannot be refereed until you upload it.

- External repositories (Partially Verified / Unverified):

- `lefttosolve2/open-math-agents` is confirmed via public web search as an active Lean 4 problem registry launched November 26, 2026 (Apache-2.0, 5,000+ forks). GitHubGitHubdisruptive.observer However, neither issue #293822 nor its A328078 Lean files were retrieved here, so your/Claude's summary of their December 9 and December 12 proofs is unverified by me.

- Eppie's gasket notes, Prizmic's proof repository, and the full text of OEIS A328081 returned no retrievable content in web search and remain unverified by me.

- Art Terlep's 2026 label/group generalization remains unverified. palomar-registry.org

### Independent Verification of McIlroy's Shape List (Eq. 29) — Critical Referee Catch

I implemented McIlroy's exact recurrence (TR2023-1003, Program 1 / eqs. (1)–(9)), cross-checked it against literal Program 1 at $N=7$ (exact match) and OEIS A328080 through $G_{10}$ (`1, 3, 9, 27, 91, 325, 1201, 4527, 17227, 65929, 252997`), verified all four walls and empty interiors of every facet through $G_7$, and audited all distinct facet shapes in $G_1$–$G_{11}$ against McIlroy's nine classes in eq. OEIS (29) ($R_0 = 1$, $R_k = 2^{k-1}+1$ for $k \ge 1$, horizontal dimension first).

1. McIlroy's eq. (29) is Verified FALSE — already at $G_4$ and $G_5$, not only on $2R_k \times R_{k+1}$:

All nine of McIlroy's listed classes do occur in $G_{11}$ (including $2R_k \times R_{k+2}$: $2\times 3, 4\times 5, \dots, 130\times 257$). However, four distinct shape sets occur strictly in the interior of $G_n$ and are absent from McIlroy's eq. (29):

CopyExpand

| Omitted shape / family | First appearance in $G_n$ (bottom-left $(i,j)$, McIlroy coords) | Strictly interior? | Observed instances in $G_{11}$ (count) |

| $2R_k \times R_{k+1}$ ($k \ge 1$) | $4\times 3$ in $G_5$ at $(2,25)$ | Yes | $4\times 3$ (7,142), $6\times 5$ (1,845), $10\times 9$ (483), $18\times 17$ (122), $34\times 33$ (32), $66\times 65$ (7), $130\times 129$ (1) |

| $1 \times 2R_k$ ($k \ge 1$) | $1\times 4$ in $G_4$ at $(11,10)$ | Yes | $1\times 4$ (27,119), $1\times 6$ (6,443), $1\times 10$ (1,659), $1\times 18$ (427), $1\times 34$ (107), $1\times 66$ (27), $1\times 130$ (5), $1\times 258$ (1) |

| $2R_k \times 1$ ($k \ge 1$) | $4\times 1$ in $G_5$ at $(2,24)$ | Yes | $4\times 1$ (33,738), $6\times 1$ (8,666), $10\times 1$ (2,226), $18\times 1$ (554), $34\times 1$ (138), $66\times 1$ (30), $130\times 1$ (4) |

| $4 \times 2$ (isolated) | $4\times 2$ in $G_5$ at $(10,22)$ | Yes | $4\times 2$ (1,144); no $6\times 2$, $10\times 2$, or $6\times 3$ appears in $G_{11}$ |

2. Direct check on your summary's completeness claim (Referee warning):

- If conant_facets.pdf corrects McIlroy's list only by adding $2R_k \times R_{k+1}$ ($4\times 3, 6\times 5, 10\times 9, \dots$) and claims completeness over all facets of $G$, that claim is FALSE, refuted by the explicit interior counterexamples $1\times 4$ at $(11,10)$ in $G_4$, $4\times 1$ at $(2,24)$ in $G_5$, and $4\times 2$ at $(10,22)$ in $G_5$.

- If conant_facets.pdf already includes $1 \times 2R_k$, $2R_k \times 1$, and $4\times 2$ (or restricts eq. (29)'s correction to blocks with both sides $\ge 3$), then no other shape occurs anywhere in $G_1$–$G_{11}$ (Verified through $G_{11}$; completeness for all $n$ remains unverified until Theorem 2 is inspected).

- Verified behaviour at the $\min(w,h) = 2$ vs. $3$ boundary:

- The $4\times 3$ facet at $(2,25)$ in $G_5$ maps inside $[4,12]\times[50,56]$ in $G_6$ to a $6\times 5$ facet at $(5,51)$ flanked by a $6\times 1$ strip at $(5,50)$ and vertical ladder segments $(4,50)$–$(4,55)$ and $(11,50)$–$(11,55)$, confirming McIlroy's Section 6.1 family-growth mechanism for $2R_k \times R_{k+1}$.

- By contrast, the $4\times 2$ facet at $(10,22)$ in $G_5$ splits inside $[20,28]\times[44,48]$ in $G_6$ into two $3\times 3$ blocks (`(20,45)`, `(25,45)`), one $2\times 3$ (`(23,44)`), two $3\times 1$ strips, and one $2\times 1$ strip—it does not seed a family. Likewise $1\times 4$ at $(11,10)$ splits into `2x3, 2x2, 2x3`, and $4\times 1$ at $(2,24)$ splits into `3x1, 2x2, 3x1`. This independently explains why any "starts an infinite family" theorem requires $\min(w,h) \ge 3$.

### Referee Warning on Crediting Open Math Agents Before Local Verification

Before removing the "if" on Barker's formula in conant_bubbles.tex based on an uncompiled read of `lefttosolve2/open-math-agents`:

- You have not compiled their Lean files (as your note explicitly states). Reading text for absence of `sorry` and extra axioms does not establish that the file type-checks cleanly or avoids `#print axioms`-visible loopholes or non-standard imports.

- Formalization-fidelity risk (Sourced): Reporting on `lefttosolve2/open-math-agents` explicitly flags that automated Lean submissions have outpaced human verification of whether the formalized statement faithfully matches the original OEIS definition rather than a subtly altered recurrence. GitHubdisruptive.observer

- Required gate before citing Barker's formula as proved: Compile their exact commit locally with Lean, run `#print axioms` on the main theorem, and check line-by-line that their Lean definition of the region count is provably equivalent to Conant's dissection / McIlroy's eqs. (1)–(4) (not merely equivalent to the 81-state automaton itself).

Upload the updated `conant-gasket-package.zip` and conant_facets.pdf when ready and I will red-team Theorem 2's strip-shortening step and audit the Open Math Agents Lean files directly.

2:16AM, 12/31/26

Extend our Lit review to newly covered areas so we arent missing anything

3:11AM, 12/31/26

Worked for 9 minutes 1 second

### Hostile-Referee Verdict

No peer-reviewed paper or arXiv preprint on the Conant gasket itself exists in the searched indices (0 arXiv hits across six direct Conant-gasket query sets; McIlroy's Dartmouth Technical Report TR2023-1003 dartmouth.edu and OEIS A328078/A328080 oeis.orgoeis.org remain the only accessible primary records). However, extending the review across all eight mathematical domains implicated by your unpublished notes (co-scientist-brief.md, conant_bubbles.tex, conant_odd.tex, conant_classification.tex, and the newly reported `conant_facets` results) surfaces three major prior-art overlaps that are not yet cited and would draw immediate referee objections:

- Hausdorff/box dimension formula for $m \mid b$ (conant_bubbles.tex, conant_odd.tex Corollary) — Subsumed. Once $K \subseteq [0,1]^2$ is presented as a closed $b$-automatic set (equivalently, a constant-ratio Mauldin–Williams graph-directed fractal), $d_H(K) = d_B(K) = \frac{1}{\log b} h(L(\mathcal{A})) = \log_b \lambda$ follows directly from Abram & Lagarias (2014) William C. Abram & Jeffrey C. Lagarias, 2014 and Gorman & Schulz (2022, Theorems A–B). Gorman, A. B. & Schulz, C., 2022 Only the explicit automaton and spectral radius $\lambda(b, m)$ are new.

- Modular $\mathrm{SL}_2(\mathbb{Z})$ continuants and $2/3$ asymptotic density for $b=3, m=2$ (conant_odd.tex Sec. 3) — Closely anticipated. Alkauskas & Steuding (2007) solved the exact $p$-adic Markov chain of the Calkin–Wilf / $\mathrm{SL}_2(\mathbb{Z})$ tree modulo $p$ and $p^\nu$, proving finite recurrent orbits of length $p^\kappa + p^{\kappa-1}$ and stationary density $\mu_p(z, 1) = \frac{1}{p+1}$ on $\mathbb{P}^1(\mathbb{F}_p)$. Giedrius Alkauskas & Jörn Steuding, 2007 For $p=2$, $\mu_2(0, 1) = 1/3$ immediately gives $2/3$ odd numerators. The Conant-specific reduction of $\gcd(b-1, m) > 1$ to $\mathrm{SL}_2(\mathbb{Z})$ continuants is unclaimed, but the modular Markov density law is not.

- Prime-power exception $(b, m) = (2, 8)$ with density $17/40$ (conant_classification.tex) — Partially contextualized; specific $17/40$ class unclaimed. Rationality of the density of any $k$-automatic set is subsumed by Cobham's theorem and Bell (2020). Bell, J. P., 2020 Structurally, the qualitative jump from $\mathbb{F}_p$ to $\mathbb{Z}/p^r\mathbb{Z}$ mirrors Hartman's (2011) theorem that linear cellular automaton semigroups over $\mathbb{Z}/s\mathbb{Z}$ lose the ID property (permitting proper infinite closed invariant sets) if and only if $s$ is composite Yair Hartman, 2011, and connects directly to prime-power congruence automata / $p$-linear schemes (Rowland & Zeilberger, 2014; Henningsen & Straub, 2021; Beukers, 2023; Rowland & Yassawi, 2024). Frits Beukers, 2023Rowland, E. & Zeilberger, D., 2013Eric Rowland & Reem Yassawi, 2024 Nevertheless, the existence of the positive-density $17/40$ absorbing set at $(2, 8)$ in Conant's coupled 2D prefix-sum system is unclaimed in reviewed literature.

The full persistent review (54 cited works across all eight domains, with verified bibliographic records ordered by project literature index ID) is saved at literature_review_conant_gasket_extended.md; the full recorded bibliography is indexed in Project literature (Literature_Index).

### Prior-Art & Subsumption Matrix

CopyExpand

| Project Claim / Result | Mathematical Domain | Closest Prior Art | Referee Verdict | Blocking Unverified Leads |

| Region count A328078, Barker g.f., binary digit rules | 2D $k$-automatic counting & Lean verification | Open Math Agents (Dec 2026); Allouche & Shallit (2021); Bosma et al. (2025) | Priority conceded to Open Math Agents (unverified locally); g.f. rationality standard from DFA | `lefttosolve2/open-math-agents` issue #293822 & Lean source |

| McIlroy eq. (29) incompleteness (4 omitted shape sets) & completeness | Automaton facet classification | McIlroy TR2023-1003 (2023); OEIS A328080/A328081 | Incompleteness Verified through G_11 & unclaimed; completeness proof (conant_facets.pdf Thm 2) unrefereed locally | Full OEIS A328081 text; Eppie's notes; Prizmic repo; conant_facets.pdf |

| Infinite facet families for every w x h block with min(w,h) >= 3 | Graph-directed / automaton motif propagation | None found in reviewed literature | Unclaimed in reviewed literature (proof not yet in workspace) | conant_facets.pdf; Eppie's notes; Prizmic repo |

| Complement topology of K: open rectangles & 2 large bubbles (conant_bubbles.tex Thm 5) | Fractal squares & graph-directed IFS topology | Lau–Luo–Rao (2013); Luo–Rao (2025); Conner–Kent–Luo–Yang (2026) | Unclaimed / NOT subsumed: single-template N=2 fractal squares degenerate to segment, square, or Sierpiński triangle | None identified in peer-reviewed fractal-square corpus |

| Dimension formula d_H = d_B = log_b(lambda) for m | b (conant_odd.tex Cor.) | Fractal dimensions of $k$-automatic sets | Abram & Lagarias (2014); Gorman & Schulz (2022) | General formula subsumed; explicit transition matrices and spectral radii lambda(b,m) are new | None |

| Forced bubbles via length L <= 10 zero-matrix words for all m | b (conant_odd.tex Thms 2–3) | Matrix mortality & synchronizing automata | Paterson (1970); Bell–Potapov–Semukhin (2021); Ryzhikov (2024) | Uniform algebraic construction unclaimed; single-(b,m) finite-ring decidability is trivial | Art Terlep (2026) on alternate label sets (unread) |

| Prime-power anomaly b=2, m=8: 17/40 absorbing set (conant_classification.tex) | Linear CAs over Z/p^k Z, prime-power p-schemes, automatic densities | Bell (2020); Hartman (2011); Beukers (2023); Rowland & Yassawi (2024) | Rationality subsumed; composite-modulus context known; 17/40 absorbing class unclaimed | Art Terlep (2026) on alternate label/color sets (unread) |

| SL(2,Z) continuants & 2/3 density for gcd(b-1, m) > 1 (conant_odd.tex Sec. 3) | Modular SL(2,Z) / Calkin–Wilf p-adic Markov walks | Alkauskas & Steuding (2007); Smirnov (2025); Ko & Potapov (2016) | Closely anticipated: Alkauskas–Steuding give 1/(p+1) law (= 2/3 odd at p=2); Conant reduction to SL(2,Z) is new | None |

| Distance-1 local grafting via P = Delta_x Delta_y B, R = Delta_y W (conant_odd.tex Thm 6) | Quantified block gluing & multidimensional subshifts | Gangloff & Sablik (2017); Salo (2025); Béaur & Kari (2023) | Unclaimed in reviewed literature (elementary once written in potential coordinates) | None |

| Cross-base no-bubble conjecture (l | m, l nmid b) (co-scientist-brief.md) | Multidimensional Cobham–Semenov theorem | Charlier–Lacroix–Rampersad (2010); Brusten (2011); Albayrak–Bell (2023) | Open & NOT subsumed: Cobham–Semenov kills b-automaticity, but does not prove absence of bubbles | None |

### Domain-by-Domain Referee Findings

1. Multidimensional Automatic Sequences, Walnut/Pecan, & Formal OEIS Proofs

- CA & algebraic characterization (Sourced): Generalized Christol characterizations link $p^m$-automatic sequences to algebraic power series over $\mathbb{F}_{p^r}(x)$ László Mérai & Arne Winterhof, 2021 and extend to multidimensional multinomial arrays mod $p$. Pierre Mathonet et al., 2022 Rowland & Yassawi (2014, 2019) constructively equate $p^n$-automatic sequences with columns of linear CAs with memory and show cone-indexed linear CA spacetime diagrams have finite $[p,p]$-kernels and Eilenberg-style automaton realizations Eric Rowland & Reem Yassawi, 2014Eric Rowland & Reem Yassawi, 2019; prefixes of $k$-automatic sequences are real-time CA-generable. Martin Kutrib & Andreas Malcher, 2022

- Walnut / Pecan decidability for OEIS & running sums (Sourced): First-order formulas in $\mathrm{FO}(\mathbb{N}, +, n \mapsto a_n)$ are decidable and yield explicit linear representations for counting functions. Jean‐Paul Allouche & Jeffrey Shallit, 2021 Recent Walnut papers resolve open OEIS sequences directly via finite automata Narad Rampersad & Jeffrey Shallit, 2023Nicolas Ollinger & Jeffrey Shallit, 2024Jeffrey Shallit & Anatoly Zavyalov, 2023Jean-Michel Couvreur et al., 2025Wieb Bosma et al., 2025, and Burns (2024) verifies a 2-synchronizing automaton for the running sum of an automatic sequence in Walnut Rob Burns, 2024 (the 1D analogue of Conant's prefix sums). Pecan extends automated verification to Büchi automata over infinite words. Reed Oei et al., 2021

- Lean CA formalization (Sourced): Silváši & Tomášek (2020) formalize 2D CA canonicalization (`make_canonical`) in Lean to support counting arguments František Silváši & Martin Tomášek, 2020, but no published paper formalizes Conant's gasket.

- Referee critique: Before relying solely on a hand strip-shortening argument in conant_facets.pdf Theorem 2, check whether the 81-state DFA allows expressing facet-shape completeness as a decidable first-order predicate in Walnut.

2. Fractal Squares, Graph-Directed Topology, & Automatic Fractal Dimensions

- Single-template fractal squares vs. Conant's gasket (Sourced): Lau, Luo, & Rao (2013) classify fractal squares $F = K(N, \mathcal{D})$ via bounded vs. unbounded components of $H^c = \mathbb{R}^2 \setminus (F + \mathbb{Z}^2)$ KA–SING LAU, JUN JASON LUO & HUI RAO, 2013; Drozdov & Tetenov (2023) refine the 3-type dendrite classification Dmitry Drozdov & Andrei Tetenov, 2023; Luo, Rao, & Xiong (2018) prove every component is a Peano continuum (failing in 3D) Jun Luo et al., 2018; Xiao (2021) proves a finite-vs.-uncountable component dichotomy Jian-Ci Xiao, 2021; Bandt & Mekhontsev (2018) and Liang, Miao, & Ruan (2020) study Cantor boundaries and gap sequences Christoph Bandt & Dmitry Mekhontsev, 2018Zhen Liang et al., 2020; Luo & Rao (2025) note that fractal-square components form a graph-directed IFS. Luo, Jun & Rao, Hui, 2025 Crucially, Conner, Kent, Luo, & Yang (2026) prove that an order-$N=2$ single-template fractal square can only be a line segment, the unit square, or an affine Sierpiński triangle. Gregory R. Conner et al., 2026 Hence single-template fractal-square theory does not subsume conant_bubbles.tex Theorem 5; Conant's 77-state graph-directed structure is genuinely required to produce nontrivial dyadic gasket topology.

- Dimension theory subsumption (Sourced): Abram & Lagarias (2014, 2015, 2016) prove equivalence between $p$-adic automaton path-set fractals and constant-ratio Mauldin–Williams graph-directed fractals with spectral-radius Hausdorff dimension. William C. Abram & Jeffrey C. Lagarias, 2014William C. Abram & Jeffrey C. Lagarias, 2015William C. Abram & Jeffrey C. Lagarias, 2014 Gorman & Schulz (2022, Theorems A–B) prove directly in $[0,1]^d$ that any closed $k$-automatic set recognized by $\mathcal{A}$ satisfies $d_H(X) = d_B(X) = \frac{1}{\log k} h(L(\mathcal{A}))$ (and give Büchi cycle-entropy formulas plus Theorem D for $d_B \ne d_H$). Gorman, A. B. & Schulz, C., 2022 Cite both and downgrade the general dimension equality to a corollary.

3. Linear CAs over Z/p^k Z, Prime-Power p-Schemes, & Automatic Densities

- Abelian-group & commutative-monoid CAs (Sourced): Gütschow, Nesme, & Werner (2010) prove every 1D linear CA on a finite abelian group splits into $p$-Sylow fractal components described by matrix substitution systems Johannes Gütschow et al., 2010; Nesme (2022) relaxes this to commutative monoids Nesme, V., 2022; Berenstein & Kent (2021) extract fractal dimensions from Clifford quantum CA characteristic equations. David Berenstein & Brian Kent, 2021

- Ergodic / invariant-set phase transition for composite moduli (Sourced): Akın (2009) establishes Bernoulli/strong-mixing properties for invertible permutative 1D LCAs over $\mathbb{Z}/p^k\mathbb{Z}$ Akin, H., 2009; Tisseur (2009) proves Cesàro convergence for $\mu$-almost equicontinuous CAs Pierre Tisseur, 2009; Rowland & Yassawi (2019) construct nontrivial $(\sigma, \Phi)$-invariant measures on $\mathbb{F}_3^{\mathbb{Z}}$ Eric Rowland & Reem Yassawi, 2019; Byszewski & Cornelissen (2022) characterize nilpotent confined multiband LCAs over $\mathbb{F}_p^r$ via algebraic vector groups. Jakub Byszewski & Gunther Cornelissen, 2022 Most directly, Hartman (2011) proves $\mathrm{LCAT}(\Lambda_s^{\mathbb{N}})$ has the ID property (no proper infinite closed invariant set) if and only if $s$ is prime. Yair Hartman, 2011

- Prime-power congruence automata ($p$-linear schemes) & density rationality (Sourced): Rowland & Zeilberger (2014), Henningsen & Straub (2021), Straub (2022), and Beukers (2022, 2023) construct finite $p$-linear schemes generating multivariate rational/constant-term sequences modulo $p^r$ with explicit state bounds $\le \rho^n d_1 \cdots d_n$. Joel Henningsen & Armin Straub, 2021Frits Beukers, 2023Rowland, E. & Zeilberger, D., 2013Beukers, F., 2022Armin Straub, 2022 Rowland & Yassawi (2024) prove the minimal $p$-automaton state complexity modulo $p^\alpha$ scales as $(1+o(1)) p^{\frac{1}{6}\alpha(\alpha+1)((2hd-1)\alpha + hd + 1)}$ via a compact base-$p/Q$ representation. Eric Rowland & Reem Yassawi, 2024 Bell (2020) shows upper and lower densities of any $k$-automatic set are recursively computable rationals (extending Cobham's rationality theorem) with 0/1 extremality rigidity. Bell, J. P., 2020

4. Cross-Base Obstructions (Cobham–Semenov), Matrix Mortality, SL(2, Z) Walks, Block Gluing, & Weaving Fractals

- Cross-base $\ell \nmid b$ & Cobham–Semenov (Sourced): Semenov's multidimensional Cobham theorem states that $X \subseteq \mathbb{N}^d$ is both $k$- and $\ell$-recognizable (multiplicatively independent $k, \ell$) iff $X$ is semi-linear Charlier, E. et al., 2010Albayrak, S. & Bell, J., 2023; Brusten (2011) extends this to real subsets $S \subseteq \mathbb{R}^n$ recognizable in two bases not sharing the same prime factors ($\iff$ definable in $\langle \mathbb{R}, \mathbb{Z}, +, < \rangle$) Brusten, Julien, 2011; Albayrak & Bell (2023) prove effective finiteness bounds for sparse cross-base intersections and the zero-density power-saving dichotomy $\pi_S(x) = O(x^{1-\epsilon})$. Albayrak, S. & Bell, J., 2023 Referee warning: this explains why $b$-automaticity fails when $\ell \nmid b$, but does not prove the cross-base no-bubble conjecture.

- Matrix mortality (conant_odd.tex Thms 2–3, Sourced): Paterson (1970) proved mortality undecidable in $\mathbb{Z}^{3 \times 3}$, with current thresholds $M(6, 3\times 3)$ through $M(2, 15\times 15)$ surveyed by Bell (2007) and Bell, Potapov, & Semukhin (2021) Paul C. Bell et al., 2021Bell, Paul Charles, 2007; Heckman (2019) and Salehi & Say (2018) map $2\times 2$ and $3\times 3$ boundaries Christopher Heckman, 2019Özlem Salehi & A. C. Cem Say, 2018; Ryzhikov (2024) reviews the polynomial-time $n^5$ threshold for nonnegative matrices with joint spectral radius $\le 1$ Andrew Ryzhikov, 2024; Trahtman (2019) gives a matrix approach to synchronizing automata A. N. Trahtman, 2019 (do NOT rely on Trahtman 2022 A. N. Trahtman, 2022, an unrefereed Černý claim). Over a fixed finite ring $\mathbb{Z}/m\mathbb{Z}$, decidability is trivial; the genuine contribution of conant_odd.tex is the uniform constant-length ($L \le 10$) explicit algebraic word valid for all $m \mid b$ simultaneously.

- $\mathrm{SL}_2(\mathbb{Z})$ continuants (conant_odd.tex Sec. 3, Sourced): Alkauskas & Steuding (2007) derive the exact modular Markov transition matrix of the Calkin–Wilf / $\mathrm{SL}_2(\mathbb{Z})$ tree on $\mathbb{P}^1(\mathbb{F}_p)$ with stationary density $\mu_p(z, 1) = \frac{1}{p+1}$ (yielding $1 - \frac{1}{3} = \frac{2}{3}$ odd numerators at $p=2$, and generalizing to $\frac{\ell}{\ell+1}$ nonzero numerators on $\mathbb{F}_\ell^2 \setminus \{0\}$). Giedrius Alkauskas & Jörn Steuding, 2007 Smirnov (2025) links $\mathrm{PSL}_2(\mathbb{Z})$ continuants to Farey friezes Smirnov, Evgeny, 2025, and Ko & Potapov (2016) prove non-freeness in $\mathrm{SL}_2(\mathbb{Z})$ is NP-complete. Sang‐Ki Ko & Igor Potapov, 2016

- Block gluing (conant_odd.tex Thm 6) & weaving/tiling fractals (Sourced): Gangloff & Sablik (2017) study quantified $f(n)$-block gluing in 2D SFTs (contrasting sharp $\Theta(n)$ separation against constant-gap gluing) Silvère Gangloff & Mathieu Sablik, 2017; Salo (2025), Salo & Törmä (2025), and Béaur & Kari (2020, 2023) establish directional non-locality, asymptotic-vs.-strict nilpotency, and full decidability of group CAs over finite group shifts. Ville Salo, 2025Ville Salo & Ilkka Törmä, 2025Béaur, P. & Kari, J., 2023 Theorem 6's discrete potential gauge ($P = \Delta_x \Delta_y B, R = \Delta_y W$) achieves gap-1 local grafting and is unclaimed in reviewed literature. Textile/weaving fractals (GraftalLace CA András Kaszanyitzky, 2018, fabric CAs Xing Fan, 2014) and fractal dual/blow-up tilings Natalie Priebe Frank et al., 2016Michael F. Barnsley & Andrew Vince, 2019 do not overlap Conant's rule.

### Unverified / Blocked Grey-Literature Items (Must Clear Before Final Priority Claims)

- `lefttosolve2/open-math-agents` (issue #293822 & Lean 4 proofs): Not yet in the workspace; formal soundness, axiom footprint, and geometric definition fidelity remain Unverified locally.

- Art Terlep (2026) on alternate label sets (via Conant's LinkedIn post): Unretrieved / Unverified — blocks unconditional novelty claims on multi-color or generalized-modulus $(b, m)$ theorems.

- Eppie's gasket notes, Prizmic's proof repository, and full OEIS A328081 text: Unretrieved / Unverified — must be inspected directly alongside the updated conant_facets.pdf (Theorem 2 strip-shortening proof, also not yet uploaded to the workspace) before claiming unconditional completeness or priority on the four omitted shape classes and infinite families.

### Immediate Next Actions for the Manuscript Campaign

- Upload the updated `conant-gasket-package.zip` / conant_facets.pdf (plus Open Math Agents' Lean files) so Theorem 2's strip-shortening proof can be line-by-line audited and the Lean formalization checked against Conant's geometric definition.

- Add the missing citations flagged above—specifically Abram & Lagarias (2014) William C. Abram & Jeffrey C. Lagarias, 2014 and Gorman & Schulz (2022) Gorman, A. B. & Schulz, C., 2022 for fractal dimension, Alkauskas & Steuding (2007) Giedrius Alkauskas & Jörn Steuding, 2007 for the $\mathrm{SL}_2(\mathbb{Z})$ modular density, Bell (2020) Bell, J. P., 2020 / Hartman (2011) Yair Hartman, 2011 / Beukers (2023) Frits Beukers, 2023 / Rowland & Yassawi (2024) Eric Rowland & Reem Yassawi, 2024 for the $(2, 8)$ prime-power exception, Conner et al. (2026) Gregory R. Conner et al., 2026 for the $N=2$ fractal-square contrast, and Brusten (2011) Brusten, Julien, 2011 / Albayrak & Bell (2023) Albayrak, S. & Bell, J., 2023 for the cross-base framing.

3:21AM, 12/31/26

Literature report

Open

I also added mcllroy's full work.

3:26AM, 12/31/26

Worked for 6 minutes 59 seconds

Confirming the citation formatting preference for literature_review_conant_gasket_extended.md before adding McIlroy's full-text record, the OEIS A328078 printout, and the GitHub issue #293822 review evidence. Dartmouth College

3:33AM, 12/31/26

literature_review_conant_gasket_extended.md has no saved citation format. Would you like to format its citations and references in IEEE to match your preference, or leave it as-is?

Format as IEEE

Worked for 2 minutes 42 seconds

### Verdict & Updated Verification Status docs.sel4.systems

M. Douglas McIlroy's full 16-page technical report (Reasoning about the Conant Gasket, Dartmouth CS TR2023-1003, dated Jan 9, 2023; identical to the OEIS local copy `a328078_6.pdf`) is now indexed in full text in Project literature (Added to project) and audited page-by-page alongside your uploaded 6-page OEIS A328078 printout and the two GitHub issue #293822 review screenshots. The extended hostile-referee review has been updated in place (formatted in IEEE as requested) at literature_review_conant_gasket_extended.md.

Three concrete findings from McIlroy's full text and the OEIS record directly sharpen what you can—and cannot—claim:

- Exact refutation target in McIlroy TR2023-1003 (Verified): McIlroy's eq. (29) reports a "complete survey of $G_{15}$" yielding nine facet shape classes Dartmouth College and asserts explicitly on p. Dartmouth College 11: "Every class in (29) is represented in $G_6$; no further classes are represented in $G_{15}$." That published claim fails already in $G_4$ ($1 \times 4$ at `(11, 10)`) and $G_5$ ($4 \times 3$ at `(2, 25)`, $4 \times 1$ at `(2, 24)`, and isolated $4 \times 2$ at `(10, 22)`). McIlroy also explicitly writes on p. 1 that he is "not aware of any pertinent peer-reviewed literature" (his bibliography contains only `[OEIS]` and `[C99]`), independently corroborating the absence of prior peer-reviewed papers on the Conant gasket through Jan 2023.

- Mandatory prior-art attribution for `conant_facets` (Verified): McIlroy's Section 8 ("What next?", p. 14) poses both of your facet questions verbatim—"Is the inventory of shape classes complete? Are all facet families infinite?"—and Section 6.1 (Figure 6, p. 11) already sketches the geometric doubling-plus-weaving mechanism (magnifying a facet, slicing one unit off odd edges via odd verticals/horizontals, and generating flanking "ladder rungs"). A referee will require `conant_facets` to cite McIlroy Section 6.1 as the heuristic precursor and isolate what McIlroy left unproved: that odd weaving never cuts across the interior of the doubled facet and the exact seed condition ($\min(w, h) \ge 3$, ruling out isolated $4 \times 2$).

- OEIS A328078 status as of December 31, 2026 (Verified): Dartmouth College Per @uploads/A328078%20-%20OEIS.pdf (captured Dec 31, 2026 02:54 AM EST; page last modified Dec 31, 2026 02:31 EST), Colin Barker's Oct 15, 2019 rational generating function and order-12 recurrence (`n > 12`) are still listed as unproved Conjectures on OEIS, with no OEIS reference yet to Open Math Agents, Prizmic, or Eppie.

### Summary of Newly Verified vs. Remaining Unverified Evidence

CopyExpand

| Artifact / Lead | Status | Key Verified Facts or Blocking Gaps |

| McIlroy (2023, TR2023-1003) (Reasoning about the Conant Gasket.pdf) | Verified (Full Text) | Proves algebraic recurrence model & Program 1 Dartmouth College, facet rectangularity Dartmouth College, even-odd vertical & even-horizontal pairing Dartmouth College, boundary tick marks Dartmouth College, boundary bit formulas $h(i, 2^n) = \mathrm{bit}(n, i) + 1 \pmod 2$ Dartmouth College and $v(2^n, j) = \mathrm{bit}(n+1, j) + 1 \pmod 2$ Dartmouth College, transpose-and-stretch edge twinning Dartmouth College, slabwise Periodicity Theorem ($2^{n+1}$ horizontal / $2^{n+2}$ vertical, Sec. 4), and ruler-tick heights (Sec. 5). Lists 7 open problems in Sec. 8 (p. 14), including local-symmetry trains (Sec. 7, Table 2) and bar/gap-inverting "color symmetry" (Sec. 7.1, eqs. (30)–(31)). (Note: indexed in Literature_Index under its PDF header title `"Dartmouth College"`.) Dartmouth College |

| OEIS A328078 (A328078 - OEIS.pdf, 6 pp.) | Verified (Full Record) Dartmouth College | Documents Conant's Oct 5, 2019 Bridges Facebook origin, Oct 12, 2019 Mathematica code (p. 5), Fathauer's Oct 16, 2019 equilateral-triangle Sierpiński gasket (A047999) analogy, Sloane's Oct 29, 2019 naming, `a(0..35)` (Sigrist b-file to `n=42`), Barker's unproved g.f. & recurrence (`n > 12`), Sloane's Sep 8, 2020 seven denominator roots (smallest real root `0.509688436780776`), Sloane's Sep 10, 2020 Rutgers Experimental Math Seminar talk, and crossrefs `A001511`, `A047999`, `A328079`, `A328080`, `A328081`, `A330569`, `A337642`, `A337780`. Dartmouth College |

| Open Math Agents PR #263887 / issue #293822 (`uploads/Screenshot 2026-12-31 at 3.17.38 AM.png` & `3.17.43 AM.png`) | Partially Verified | Verified from screenshots: Independent reviews by `Cameron-Lyons`, `mradon1337` (reporting 1,886-line `proofs/oeis-a328078.lean`, zero `sorry`, zero custom axioms), and `jswiergo` (checking Barker numerator `[1, 0, -3, 1, -2, -5, 8, -1, -4, 8, -4, 0, 4]` and McIlroy's `a328078_6.pdf`). Unverified locally: Raw `.lean` source files (`statements/oeis-a328078.lean`, `proofs/oeis-a328078.lean`) are not in the workspace, so local Lean 4 compilation and definition-equivalence audit remain unexecuted. |

| Updated conant_facets.pdf (Theorem 2 strip-shortening proof) | Unverified / Not in workspace | The workspace still holds only the earlier archive; completeness of the corrected shape list cannot yet be marked verified. |

| Art Terlep (2026), Eppie's notes, Prizmic's repo, & full OEIS A328081 text | Unretrieved / Unverified | Still unread directly. Do not claim unconditional priority on multi-modulus / alternate-label ("color") generalizations before checking Terlep's 2026 work, and confirm A328081 / Eppie / Prizmic directly before final submission. |

Terminology Caution & Untouched Open Problems from McIlroy Sec. 7–8

- Terminology collision ("color symmetry"): McIlroy Section 7.1 (pp. 13–14) uses "color symmetry" exclusively for bar/gap inversion ($0 \leftrightarrow 1$, eqs. (30)–(31)) across vertical centerlines $i = 6 \cdot 2^m$ in the binary Conant gasket, whereas your drafts and Art Terlep's notes use "colors" / "label sets" for general moduli $\mathbb{Z}/m\mathbb{Z}$. Disambiguate this explicitly in any manuscript citing TR2023-1003.

- McIlroy Section 8 open problems still untouched by both your campaign and Open Math Agents:

- Finding a direct proof that $H_n$ is the left half of $G_n$ without Section 3's algebraic machinery.

- Explaining the origin, train/spray structure, and admissible aspect ratios of the six local-symmetry patch trains in Section 7 (Table 2, p. 13).

- Determining whether bar/gap color-symmetric trains unrelated to Section 7.1 exist.

### Updated Project Files

- Updated extended prior-art review (IEEE format): literature_review_conant_gasket_extended.md

- Project literature index: Literature_Index (64 full-text works currently in Added to project; 4 works with failed downloads remain in Needs review).

If you upload the updated conant_facets.pdf (or `.tex`) and the Open Math Agents `.lean` files next, I will run a line-by-line hostile-referee audit on Theorem 2's strip-shortening completeness step and verify the Lean proof's axiom footprint and definition fidelity locally.

Dartmouth College

3:42AM, 12/31/26

quick question. Can you actually see the sources in my zip files or?

3:52AM, 12/31/26

Worked for 7 seconds

Yes — I can read everything inside your `.zip` files, but with two important details:

- Inside a zip vs. Project literature: I can list, extract, and read any file inside a `.zip` directly in the workspace, whereas Project literature (Added to project) does not automatically index PDFs packed inside a `.zip` (which is why uploading Reasoning about the Conant Gasket.pdf separately got it indexed there).

- Which zip is currently in the project: Only one zip is present right now—conant-gasket-package.zip (10.53 MB, timestamp `2026-12-31 05:49 UTC`, 65 files)—and it is the earlier package (before your Turn 3 update).

### What I can see inside `conant-gasket-package.zip`

- `4-sources/` (all readable):

- reasoning-about-the-conant-gasket-TR2023-1003.pdf (236,991 bytes — identical byte-for-byte to the copy in `uploads/`)

- `conant/`: g4g16-talk-transcript.txt, g4g16-slide-the-construction.png, conant-2019-mathematica.txt, and OEIS illustrations (`a4`, `a8`, `a10`)

- `fathauer/`: triangle-version-sierpinski.png, coloured-illustration-a16.jpg

- `sloane/`: notes-on-the-conant-gasket.txt, even-conant-lattice.pdf, odd-conant-lattice.pdf, illustrations-a1-to-a7.pdf, coloured-illustration-a8.pdf

- `sigrist/`: region-counts-n0-to-42.txt, bottom-edge-sizes.png, program-cpp.txt, program-cpp-low-memory.txt, program-csharp.txt

- oeis-A328078-entry.txt and SOURCES.md

- `1-notes/`, `2-lean/`, `3-checks/`, `5-red-team/`, `6-history/`: `conant_bubbles`, `conant_odd`, `conant_classification` (`.tex`/`.pdf`), `Conant.lean`, and all Python verification scripts.

### What is not in this zip yet

- No conant_facets.pdf / `.tex`

- No Open Math Agents `.lean` files (`statements/oeis-a328078.lean`, `proofs/oeis-a328078.lean`)

- No Eppie notes, Prizmic repo, OEIS A328081, or Art Terlep notes

If you want me to read g4g16-talk-transcript.txt, notes-on-the-conant-gasket.txt, or SOURCES.md from the current zip—or upload the newer zip with `conant_facets` and the Open Math Agents proofs—just say the word.

3:52AM, 12/31/26

I just adde the entire package unzipped so

3:57AM, 12/31/26

Worked for 13 seconds

Yes — I can now see and read all 52 files inside `@conant-gasket-package/` directly.

### One Immediate Catch on Version

This unpacked folder is the earlier release of the package (matching conant-gasket-package.zip byte-for-byte):

- Present and readable now: `1-notes/` (`conant_bubbles`, `conant_odd`, `conant_classification` in `.tex`/`.pdf`), `2-lean/Conant.lean`, `3-checks/` verification scripts, `4-sources/` (Conant, Sloane, Fathauer, Sigrist, McIlroy), brief.md, and `6-history/`.

- Not in this unpacked folder yet: conant_facets.pdf/`.tex` and the Open Math Agents `.lean` proofs (README.md line 51 still notes that GitHub issue #293822 could not be opened).

### Newly Verified Facts from `4-sources/` (Just Audited)

- Conant's G4G16 talk transcript (g4g16-talk-transcript.txt, Verified): Confirms the pattern originated in Conant's 2002 clayboard painting (a bifurcating spiral limiting onto a Cantor set where a ruler/scratching tool stopped and restarted at prior scratches) and records his exact G4G16 open problem verbatim: a convincing proof that the large bubbles persist in the limit despite $2^{-n}$ edge-shaving.

- Sloane's Aug 23, 2020 notes (notes-on-the-conant-gasket.txt, Verified): Establishes an earlier priority date for the algebraic recurrence—Sloane credits the $(v, h)$ recurrences for the Even Conant Lattice directly to Doug McIlroy (email, Feb 6, 2020), three years before TR2023-1003. Also gives the explicit corner-cell sum for `A328080`, the Odd Conant Lattice recurrences $(V, H)$ for `A337262`, and the path-count array `A337266`.

- Additional external references logged in SOURCES.md: Sloane's Sep 10, 2020 Rutgers talk (`vimeo.com/457349959`), Christian Lawson-Perfect's interactive viewer (`conant-gasket.think.somethingorotherwhatever.com`), a May 2025 NodeBox implementation, and the G4G16 abstracts PDF.

### Ready to Referee Right Now

Your README.md flags Lemma 1 and Theorem 2 of conant_classification.tex (the hand-only proof that $\ell \mid m, \ell \nmid b$ never creates a bubble from a blank page) as the primary red-team target. Say the word and I will:

- Run a hostile-referee line-by-line audit trying to break Lemma 1 & Theorem 2 of conant_classification.tex (and verify all `3-checks/*.py` scripts and `2-lean/Conant.lean`), or

- Wait for you to upload the newer `conant_facets` note / Open Math Agents `.lean` files and audit Theorem 2 (strip-shortening completeness) first.

3:58AM, 12/31/26

the facets are in the complete gasket pdf and tex

4:12AM, 12/31/26

Worked for 8 minutes 59 seconds

Confirmed: I have inspected the full consolidated manuscript conant_gasket_complete.tex (896 lines, Sections 1–11 and Appendices A–C, including the repaired 260-type facet proof in Section 5), conant_facets.tex, and all three Open Math Agents Lean statement/proof pairs under `@lean-for-cosci/others-open-math-agents/`. The extended prior-art review has been updated in place at literature_review_conant_gasket_extended.md (now covering all ten implicated mathematical domains and 76 resolved references).

### Verdict: Novelty & Referee Exposure in conant_gasket_complete.tex

-

Sections 5, 9, and 10 are unclaimed in the reviewed peer-reviewed and arXiv literature, subject to checking Art Terlep's unread 2026 label-set notes (for Sections 6–10) and running the independent Wave 2 computational stress tests (wave2_attack_threads.md):

- Section 5 (Theorems `shapes` & `families`): arxiv.org The repaired 260-type proof (recording single shortened-side exponents when the unshortened side is $\ge 3$ and enforcing the shortened-side $\le 10$ check against period-4 strips) is present and unclaimed. However, Theorem `families` must explicitly cite McIlroy TR2023-1003 Section 6.1 (Figure 6) as the heuristic doubling-and-ladder precursor, not only the global report reference.

- Section 9 (Theorem `fate`, Corollary `twokinds`): Closest 1D algebraic context is Fiorot, Gilblas, & Tonolo (2023, 2024) on nilpotent periodic sequences over $\mathbb{Z}/p^\ell\mathbb{Z}$ and iterated running sums $\Sigma^s[1] = \binom{n}{s} \bmod p^\ell$ Fiorot, L. et al., 2023Luisa Fiorot et al., 2024, Laugier & Saikia (2012) on minimal periods of $\binom{n}{x} \bmod m$ Alexandre Laugier & Manjil P. Saikia, 2012, and Byszewski & Cornelissen (2022) on multiband linear cellular automaton nilpotency. Jakub Byszewski & Gunther Cornelissen, 2022Alexandre Laugier & Manjil P. Saikia, 2012 None of these subsume the 2D coupled $b=2$, $2^j$-colour bounded-depth fate trichotomy or the $17/40$–$23/40$ pure-block parity law.

- Section 10 (Theorem `indep`, $\dim U_k = k^2 + k + 2$ for $\ell \nmid b(b-1)$): Closest context is univariate hyperquadratic/Frobenius continued fractions in $\mathbb{F}_p((T^{-1}))$ Alain Lasjaunias, 2017Alain Lasjaunias & Khalil Ayadi, 2014Alain Lasjaunias, 2017, exact formal power-series continued fractions over integral domains Alan D. Sokal, 2022, multivariable Mahler systems and finite automata Boris Adamczewski & Colin Faverjon, 2020Boris Adamczewski & Colin Faverjon, 2018, and Mahler growth-filtration purity. Colin Faverjon & Julien Roques, 2025Boris Adamczewski & Colin Faverjon, 2018 The alternating bivariate $(s^{1/b}, t^{1/b})$ Mahler continued fraction $\lambda(s, t) \in \mathbb{F}_\ell[[x, y]]$ and exact quadratic rank growth $k^2 + k + 2$ are novel; as Open Question 3 (line 734) candidly flags, proving linear independence on the blank page for all $k$ (currently checked only through $k = 6$) remains open.

-

Direct Textual Audit of All Three Open Math Agents Lean Proofs (`@lean-for-cosci/others-open-math-agents/`):

- All three proof files contain 0 occurrences of `sorry`, `admit`, `axiom`, `unsafe`, `implemented_by`, `extern`, `native_decide`, or `partial`:

- proof-a328078.lean (1,886 lines, 87,693 B): proves `OMA.S_oeis_a328078.main` (statement-a328078.lean, 86 lines), a 3-part conjunction covering (i) Sloane's left-half transposition/stretch theorem, (ii) Barker's cross-multiplied generating function in $\mathbb{Z}[[X]]$, and (iii) Barker's order-12 recurrence for all $n > 12$.

- proof-a328079.lean (414 lines, 25,048 B): proves `OMA.S_oeis_a328079.main` (Sloane's Oct 16, 2019 rational g.f. for first differences $\Delta a(n)$).

- proof-a330569.lean (343 lines, 12,769 B): proves `OMA.S_oeis_a330569.main` directly from McIlroy's bar recurrences (TR2023-1003 eqs. 1, 3, 5, 6), giving bottom facet height `1` for odd $n$ and $2^{v_2(n)-1}+1$ for even $n$ for every $n > 0$.

- Verification caveat: Neither `lean` nor `lake` is installed in this sandbox, so live Lean 4 compilation and `#print axioms` checks could not be executed locally.

-

Four Concrete Hostile-Referee Catches in conant_gasket_complete.tex:

- Missed Open Math Agents credit (`\bibitem{oma}`, line 809 & Sec. 5.1, line 271): The manuscript cites `proofs/oeis-a328078.lean` and `proofs/oeis-a328079.lean` but omits `proofs/oeis-a330569.lean`, and does not note that `proof-a328078.lean` also formalizes Sloane's left-half transposition identity.

- Line 250 bottom-edge remark vs. proved boundary theorems: Line 250 states "Along the bottom edge the gaps between lines longer than $1$ have lengths $2^k+1$, once or twice each in alternation; this we checked only up to level $16$." Cross-check this directly against McIlroy TR2023-1003 Section 5 (ruler ticks) and Open Math Agents' `proof-a330569.lean` rather than leaving a boundary height/gap law as an empirical check through level 16.

- Line 641 topological wording: "Conant's gasket is the common boundary of the two" invites misreading as two connected complementary Wada domains (cf. planar indecomposable continua and complementary-domain boundaries Clinton P. Curry, 2008). Revise to "the common boundary of the two disjoint open unions of white blocks (of Lebesgue measures $17/40$ and $23/40$)".

- Severely under-cited 9-item bibliography (lines 801–811): The manuscript cites only `bhmv`, `talk`, `terlep`, `eppie`, `mw`, `M`, `oeis`, `oma`, and `whyburn`, omitting established prior-art results that directly frame or subsume parts of the paper:

- Corollary `dims` ($d_H = d_B = \log_b \lambda$): Subsumed in general by Abram & Lagarias (2014) William C. Abram & Jeffrey C. Lagarias, 2014 and Gorman & Schulz (2022). Gorman, A. B. & Schulz, C., 2022

- Corollary `cf` ($\mathrm{SL}_2(\mathbb{Z})$ continuants & $2/3$ density): Closely anticipated by Alkauskas & Steuding (2007), whose $p$-adic Calkin–Wilf distribution yields $\mu(0, -\nu) = 1 - \frac{1}{p^{\nu+1}+p^\nu}$ and $\mu_2(0,1) = 1/3$ (hence $2/3$ odd). Giedrius Alkauskas & Jörn Steuding, 2007

- Section 8 (prime-power $17/40$ absorbing set): Automatic density rationality is subsumed by Cobham and Bell (2020) Bell, J. P., 2020, and the prime-power / linear-CA literature Eric Rowland & Reem Yassawi, 2019Jakub Byszewski & Gunther Cornelissen, 2022 plus Sections 9–10 references above should be cited explicitly. Bell, J. P., 2020

Summary Matrix of Newly Audited Sections & Remaining Gaps

CopyExpand

| Manuscript Item | Verification Status | Prior-Art Verdict | Remaining Blocker / Action |

| Sec. 5.1 Counting & `\bibitem{oma}` | Textually audited across `a328078`, `a328079`, `a330569` (0 `sorry`/axioms) | Priority conceded to Open Math Agents | Add `oeis-a330569.lean` & left-half attribution; compile in Lean 4 locally |

| Sec. 5.2 Facets (`shapes`, `families`) | Repaired 260-type proof inspected; McIlroy eq. (29) refuted at G_4–G_5 | Unclaimed in reviewed literature | Cite McIlroy Sec. 6.1 Fig. 6; run Wave 2 Thread 1; inspect Eppie/Prizmic/A328081 |

| Sec. 4 / line 250 bottom-edge remark | Textually inspected | Overlaps McIlroy Sec. 5 & `proof-a330569.lean` | Reconcile horizontal-gap vs. A330569 vertical-height proof |

| Sec. 9 Fate Law (`fate`, `twokinds`) | Inspected; literature searched | Unclaimed in reviewed literature Luisa Fiorot et al., 2024Jakub Byszewski & Gunther Cornelissen, 2022 | Clarify line 641 topology Clinton P. Curry, 2008; check Terlep (2026); run Wave 2 Thread 2 |

| Sec. 10 Colour Independence (`indep`) | Inspected; literature searched | Unclaimed in reviewed literature Alain Lasjaunias & Khalil Ayadi, 2014Alan D. Sokal, 2022Colin Faverjon & Julien Roques, 2025Boris Adamczewski & Colin Faverjon, 2018 | Blank-page independence for all k open; check Terlep (2026); run Wave 2 Thread 3 |

Updated Deliverable: literature_review_conant_gasket_extended.md (with full bibliography, Domains 1–10 synthesis, and the line-by-line hostile-referee checklist for conant_gasket_complete.tex).

4:21AM, 12/31/26

