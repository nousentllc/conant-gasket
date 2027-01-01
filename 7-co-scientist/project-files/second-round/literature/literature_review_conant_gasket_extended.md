# Extended Literature Review & Hostile-Referee Prior-Art Audit: The Conant Gasket Research Program

**Scope:** Direct Conant gasket literature (published, technical reports, OEIS, and grey literature) plus ten implicated pure-mathematics domains arising across the consolidated master manuscript (`lean-for-cosci/conant_gasket_complete.tex`, Sections 1–11; `uploads/conant_facets.tex`) and the three Open Math Agents Lean formalizations (`A328078`, `A328079`, `A330569`).
**Epistemic Standard:** Every claim is tagged by verification status (**Verified**, **Sourced**, **Conjectural/Believed**, or **Unverified/Not retrieved**) and every theorem in the Conant gasket campaign is assigned a strict prior-art verdict (**Subsumed**, **Closely Anticipated / Partial Overlap**, **Unclaimed in Reviewed Literature**, or **Priority Conceded / Unverified Grey Literature**).

---

## Executive Verdict & Prior-Art Subsumption Matrix

No peer-reviewed journal article or arXiv preprint on the Conant gasket itself exists in the searched indices (0 arXiv hits across six Conant-gasket query sets; McIlroy's Dartmouth Technical Report TR2023-1003 remains the sole formal technical monograph on the object). However, extending the audit across all ten mathematical domains deployed in `conant_gasket_complete.tex` reveals **three substantial prior-art overlaps that a hostile referee will immediately raise**—none of which are cited in the manuscript's 9-item bibliography:

1. **Hausdorff/box dimension formula for $m \mid b$ (`conant_gasket_complete.tex` Cor. `dims`):** **Subsumed by general theory.** Once $K \subseteq [0,1]^2$ is presented as a closed $b$-automatic set (equivalently, a constant-ratio Mauldin–Williams graph-directed fractal), $d_H(K) = d_B(K) = \frac{1}{\log b} h(L(\mathcal{A})) = \log_b \lambda$ follows directly from Abram & Lagarias (2014) [cite: 140(87,449)] and Gorman & Schulz (2022, Theorems A–B) [cite: 301(459,461)]. Only the explicit automaton construction and numerical spectral radius $\lambda$ for each $(b, m)$ are new.
2. **Modular $\mathrm{SL}_2(\mathbb{Z})$ continuants and $2/3$ asymptotic density for $b=3, m=2$ (`conant_gasket_complete.tex` Cor. `cf`):** **Closely anticipated.** Alkauskas & Steuding (2007) analyzed the exact $p$-adic Markov chain of the Calkin–Wilf / $\mathrm{SL}_2(\mathbb{Z})$ tree modulo $p$ and $p^\nu$, establishing stationary distribution $\mu_p(z, 1) = \frac{1}{p+1}$ on $\mathbb{P}^1(\mathbb{F}_p)$ (yielding $1 - \frac{1}{3} = \frac{2}{3}$ odd numerators at $p=2$) and finite orbit lengths $p^\kappa + p^{\kappa-1}$ [cite: 461(337,340,347)]. Any paper presenting the $b=3, m=2$ density via $\mathrm{SL}_2(\mathbb{Z})$ matrices must cite this prior framework and isolate what is specific to Conant's composite step $\begin{pmatrix}1&f\\0&1\end{pmatrix}\begin{pmatrix}1&0\\e&1\end{pmatrix}$.
3. **Prime-power anomalies ($b=2, m=8$, density $17/40$ in `conant_gasket_complete.tex` Sec. 8):** Rationality of the asymptotic density of any $k$-automatic set is **subsumed** by Cobham's theorem and Bell (2020) [cite: 282(450,454)]. Structurally, the sharp qualitative jump from prime moduli $\mathbb{F}_p$ to prime-power moduli $\mathbb{Z}/p^r\mathbb{Z}$ parallels two established literatures not yet cited: (i) Hartman's (2011) theorem that linear cellular automaton semigroups over $\mathbb{Z}/s\mathbb{Z}$ lose the ID property (existence of proper infinite closed invariant sets) *if and only if* $s$ is composite [cite: 495(483,485)], and (ii) prime-power congruence automata / $p$-linear schemes (Rowland & Zeilberger, 2014; Henningsen & Straub, 2021; Beukers, 2022, 2023; Straub, 2022; Rowland & Yassawi, 2024) [cite: 492(467), 363(468), 494(472,476)]. Nevertheless, the *existence* of the positive-density $17/40$ absorbing set at $(b, m) = (2, 8)$ in Conant's 2D prefix-sum system—as well as Sections 9–10's 2-adic fate law and quadratic colour-space growth $\dim U_k = k^2+k+2$—remains **unclaimed in reviewed literature**.

| Project Claim / Result | Implicated Mathematical Domain | Closest Prior Art | Referee Verdict on Novelty / Subsumption | Blocking Unverified Leads |
| :--- | :--- | :--- | :--- | :--- |
| Region count A328078/A328079, bottom heights A330569, & left-half transposition | 2D $k$-automatic enumeration & formal verification | Open Math Agents (Dec 2026: `proof-a328078.lean` [1,886 L], `proof-a328079.lean` [414 L], `proof-a330569.lean` [343 L]); McIlroy Sec. 3 & 5; Bosma et al. (2025) | **Priority conceded to Open Math Agents** (`sorry`-free, `axiom`-free, `native_decide`-free verified by direct source audit; Lean 4 not installed locally for re-compilation); OEIS A328078 still lists Barker's g.f. as a conjecture as of Dec 31, 2026 | Local Lean 4 compilation (`lean` unavailable in sandbox) |
| McIlroy eq. (29) incompleteness (4 omitted shape sets: 2R_k x R_{k+1}, 1 x 2R_k, 2R_k x 1, isolated 4 x 2) & completeness (`conant_gasket_complete.tex` Sec. 5, Thm 6) | Orthogonal fractal dissection / automaton facet classification | McIlroy TR2023-1003 Sec. 6 & Sec. 8 [cite: 508(492)]; OEIS A328080/A328081 | **Verified computationally through G_11 (refutes McIlroy p. 11 claim for G_15 already at G_4–G_5); unclaimed in reviewed literature**; repaired 260-type proof (recording one-sided exponents) now in `conant_gasket_complete.tex` Sec. 5 | Full OEIS A328081 text; Eppie's notes; Prizmic repo; Wave 2 Thread 1 independent stress-test |
| Infinite facet families seeded by every w x h block with min(w,h) >= 3 (`conant_gasket_complete.tex` Sec. 5, Thm 7) | Graph-directed / automaton motif propagation | McIlroy TR2023-1003 Sec. 6.1 (Fig. 6 doubling/ladder heuristic) & Sec. 8 open question ("Are all facet families infinite?") | **Proof unclaimed in reviewed literature**; **must cite McIlroy Sec. 6.1** as heuristic precursor | Eppie's notes; Prizmic repo; Wave 2 Thread 1 check |
| Complement topology of K: open rectangles, Whyburn Sierpiński curve, & persistence of 2 large bubbles (`conant_gasket_complete.tex` Sec. 3–4) | Fractal squares & graph-directed IFS topology | Whyburn (1958); Lau–Luo–Rao (2013); Huang–Wen–Yang–Zhu (2021); Luo–Rao (2025); Conner–Kent–Luo–Yang (2026) | **Unclaimed / NOT subsumed**: single-template N=2 fractal squares degenerate to segment, square, or Sierpiński triangle; K is 77-state graph-directed | None identified in peer-reviewed fractal-square corpus |
| Hausdorff/box dimension d_H = d_B = log_b(lambda) for m \| b (`conant_gasket_complete.tex` Cor. `dims`) | Fractal dimensions of $k$-automatic sets / graph-directed IFS | Mauldin–Williams (1988); Abram & Lagarias (2014); Gorman & Schulz (2022) | **General formula subsumed**; explicit automata and spectral radii lambda(b,m) are new | None |
| Forced bubbles via constant-length (L <= 10) zero-matrix words for all m \| b (`conant_gasket_complete.tex` Thms `forced`/`fill`) | Finite-ring matrix mortality & synchronizing automata | Paterson (1970); Bell–Potapov–Semukhin (2021); Ryzhikov (2024) | **Explicit uniform algebraic construction unclaimed**; decidability over finite rings is trivial (unlike Z^{3x3}) | Art Terlep (2026) on alternate label sets (unread) |
| Prime-power anomaly b=2, m=8: absorbing set of density 17/40 (`conant_gasket_complete.tex` Sec. 8) | Linear CAs over Z/p^k Z, prime-power p-schemes, automatic densities | Bell (2020); Hartman (2011); Rowland–Yassawi (2019, 2024); Beukers (2023) | **Rationality subsumed**; prime-power structural mechanism illuminated by Hartman/Beukers; **17/40 absorbing class unclaimed** | Art Terlep (2026) on label/color sets (unread) |
| Bounded-depth 2-adic fate trichotomy & 17/40–23/40 pure-block common boundary (`conant_gasket_complete.tex` Sec. 9, Thm `fate`, Cor. `twokinds`) | Iterated running sums mod p^k & 2-adic CA valuation stabilization | Fiorot–Gilblas–Tonolo (2024) [cite: 536(509)]; Byszewski–Cornelissen (2022) [cite: 8(508)]; Curry (2008) [cite: 534(506)] | **Unclaimed in reviewed literature**; clarify topological wording ("common boundary of two open unions of white blocks", not two connected Wada domains) | Art Terlep (2026); Wave 2 Thread 2 independent SNF & adversarial-doodle audit |
| Quadratic colour-space dimension dim U_k = k^2+k+2 for l nmid b(b-1) via bivariate Mahler continued fraction (`conant_gasket_complete.tex` Sec. 10, Thm `indep`) | Formal power series continued fractions & Mahler functional equations over F_l | Lasjaunias & Ayadi (2014) [cite: 541(528)]; Lasjaunias (2017) [cite: 543(531)]; Sokal (2022) [cite: 542(530)]; Faverjon–Roques (2025) [cite: 546(537)] | **Unclaimed in reviewed literature**: alternating bivariate (s^{1/b}, t^{1/b}) Mahler continued fraction & exact k^2+k+2 growth are novel | Wave 2 Thread 3 independent Gaussian-elimination check; blank-page independence for all k remains open |
| SL(2,Z) continuants & 2/3 density when gcd(b-1, m) > 1 (`conant_gasket_complete.tex` Cor. `cf`) | Modular SL(2,Z) / Calkin–Wilf p-adic Markov walks | Alkauskas & Steuding (2007); Smirnov (2025); Ko & Potapov (2016) | **Closely anticipated**: Alkauskas–Steuding establish 1/(p+1) modular Markov law (= 2/3 odd at p=2); specific Conant reduction to SL(2,Z) is new | None |
| Local cut-and-paste / distance-1 grafting via P = Delta_x Delta_y B, R = Delta_y W (`conant_gasket_complete.tex` Sec. 7, Thm `graft`) | Quantified block gluing & discrete potentials in 2D subshifts / CAs | Gangloff & Sablik (2017); Salo (2025); Béaur & Kari (2020, 2023) | **Unclaimed in reviewed literature**; achieves gap-1 gluing via free potential gauge (elementary once formulated) | None |
| Cross-base no-bubble theorem (l \| m, l nmid b) & unequal cuts (`conant_gasket_complete.tex` Sec. 6.1, Thm `none`, Prop. `unequal`) | Multidimensional Cobham–Semenov theorem & sparse intersections | Charlier–Lacroix–Rampersad (2010); Brusten (2011); Albayrak–Bell (2023) | **NOT subsumed**: Cobham–Semenov explains failure of b-automaticity, but does NOT prove absence of bubbles | Hand-only proof of Thm `none` (priority red-team target) |

---

## Domain 1: Direct Conant Gasket Literature & Grey-Literature Audit

### 1.1 Verified Primary Technical Records
- **OEIS A328078 & Companion Entries (2019–2026, Verified via uploaded 6-page printout `uploads/A328078 - OEIS.pdf`, captured Dec 31, 2026 02:54 AM EST, page last modified Dec 31, 2026 02:31 EST):**
  - **Origin & Naming:** Initiated by Jim Conant's October 5, 2019 post to the *"Bridges - Art and Mathematics"* Facebook group; authored on OEIS by N. J. A. Sloane (Oct 13, 2019) from Robert Fathauer's email description and formally named **"the Conant Gasket"** by Sloane (Oct 29, 2019) after Fathauer's Oct 16, 2019 observation that the analogous over-and-under interlacing dissection on an equilateral triangle ($120^\circ$ rotations) yields the Sierpiński Gasket (A047999). Sloane (Oct 16, 2019) also noted the descriptive phrase *"basket-weave dissection"*. Conant's original Oct 12, 2019 Mathematica code is archived verbatim on page 5 of the record.
  - **Sequence & Formula Status (as of Dec 31, 2026):** Lists `a(0..35)` (`1, 2, 3, 5, 9, 15, 27, 48, 91, 169, 325, 618, 1201, ..., 6196050718`; Rémy Sigrist's b-file extends to `n = 42`, and McIlroy's Program 1 was verified computationally in this session to match the even bisection A328080 through $G_{10}$: `1, 3, 9, 27, 91, 325, 1201, 4527, 17227, 65929, 252997`). **Crucially, Colin Barker's Oct 15, 2019 rational generating function**
    $$\frac{1 - 3x^2 + x^3 - 2x^4 - 5x^5 + 8x^6 - x^7 - 4x^8 + 8x^9 - 4x^{10} + 4x^{12}}{(1-x)(1+x^2)(1-2x^2)(1 - x - 2x^2 + 2x^3 - 4x^4 + 4x^6 - 4x^7)}$$
    **and order-12 linear recurrence (`n > 12`) are STILL marked as Conjectures on OEIS A328078 as of Dec 31, 2026**, with no OEIS citation yet to Open Math Agents, Prizmic, or Eppie. Sloane (Sep 8, 2020) confirmed Maple `gfun` reproduces the same rational g.f. across all 40 terms and computed the seven roots of the irreducible septic denominator factor (smallest real root `0.509688436780776`, controlling exponential growth).
  - **Cross-Referenced OEIS Sequences & Links:** Cross-references `A001511`, `A047999`, `A328079` (first differences), `A328080` (even bisection), `A328081` (numbers of regions of each size), `A330569` (bottom-edge region sizes, independently observed by Fathauer & Sigrist with an error correction credited to McIlroy), `A337642` (coordination sequence), and `A337780` (length of drawn lines). Links also record Sloane's Aug 23, 2020 preliminary notes (`a328078_2.txt`), *The Even/Odd Conant Lattice*, Sloane's Sep 10, 2020 Rutgers Experimental Math Seminar talk, Sigrist's C#/C++ implementations, and McIlroy's TR2023-1003 (`https://digitalcommons.dartmouth.edu/cs_tr/385` and local OEIS copy `a328078_6.pdf`).
- **McIlroy, M. D. (2023, Jan 9 — Verified Full Text):** *Reasoning about the Conant Gasket*, Dartmouth Computer Science Technical Report TR2023-1003 (`uploads/Reasoning about the Conant Gasket.pdf`, 16 pp., identical to OEIS local copy `a328078_6.pdf`; full-text indexed in Project literature [cite: 508(494,495,498)]).
  - **Scope & Literature Check:** Explicitly states *"I am not aware of any pertinent peer-reviewed literature"* (p. 1) and cites only `[OEIS]` and `[C99]` (p. 15).
  - **Proved Results in TR2023-1003:** Establishes an algebraic recurrence model and C99 generator (Program 1) [cite: 508(494)], rectangularity of all facets [cite: 508(493)], vertical even-odd pairing `v(i, 2j) = v(i, 2j+1)` and even-horizontal pairing `h(2i, 2j) = h(2i+1, 2j)` [cite: 508(499)], boundary tick marks `v(i, 0) = 1`, `h(0, j) = 1` [cite: 508(500)], exact boundary bit formulas `h(i, 2^n) = bit(n, i) + 1 (mod 2)` [cite: 508(497)] and `v(2^n, j) = bit(n+1, j) + 1 (mod 2)` [cite: 508(496)], Sloane's transpose-and-stretch theorem and edge-twinning consequence [cite: 508(491,495)], slabwise Periodicity Theorem (`2^{n+1}` horizontal period in slab $S_n$; `2^{n+2}` vertical period by corollary, Sec. 4), and Sloane's ruler-tick conjecture (Sec. 5).
  - **Refuted Eq. (29) Claim & Precursor Mechanism (Sec. 6–6.1):** McIlroy's eq. (29) reports a *"complete survey of $G_{15}$"* yielding nine shape classes (`1 x R_k`, `2 x R_k`, `R_k x 1`, `R_k x 2`, `R_k x R_k`, `R_k x 2R_k`, `R_{k+1} x 2R_k`, `R_k x R_{k+1}`, `2R_k x R_{k+2}`) [cite: 508(492)] and asserts on p. 11: *"Every class in (29) is represented in $G_6$; no further classes are represented in $G_{15}$."* Our Turn 1–2 audit refutes this already in $G_4$–$G_5$: **four** distinct interior shape sets are omitted—$2R_k \times R_{k+1}$ (first $4 \times 3$ in $G_5$ at `(2, 25)`), $1 \times 2R_k$ (first $1 \times 4$ in $G_4$ at `(11, 10)`), $2R_k \times 1$ (first $4 \times 1$ in $G_5$ at `(2, 24)`), and isolated $4 \times 2$ (first in $G_5$ at `(10, 22)`, splitting in $G_6$). In **Section 6.1 (Figure 6, p. 11)**, McIlroy already illustrates the heuristic doubling-plus-weaving mechanism (slicing 1 unit along odd edges and forming flanking "ladder rungs") for facet-family growth, without proving interior survival or seed thresholds; `conant_gasket_complete.tex` Sec. 5 (Theorem `families`) must explicitly cite Section 6.1 when proving its $\min(w, h) \ge 3$ infinite-family theorem.
  - **Remaining Open Problems in McIlroy Sec. 7–8 (pp. 11–14):** McIlroy's Section 8 explicitly poses seven open questions: (1) facet-count formula for A328080/A328078 *(priority conceded to Open Math Agents)*, (2) binary-bit formulas for `v(i, j)` and `h(i, j)` *(priority conceded to Open Math Agents)*, (3) completeness of the eq. (29) shape inventory *(refuted & corrected here)*, (4) whether all facet families are infinite *(addressed by `conant_gasket_complete.tex` Sec. 5, Thm `families`)*, (5) direct proof that $H_n$ is the left half of $G_n$ without Section 3's algebra *(still open)*, (6) origin, train/spray structure, and aspect ratios of local-symmetry rectangular patches (Sec. 7, Table 2 Trains 1–6; *(still open)*), and (7) existence of additional "color-symmetric" (bar/gap-inverting, eqs. (30)–(31), Sec. 7.1) trains *(still open; distinct in terminology from multi-modulus $\mathbb{Z}/m\mathbb{Z}$ labelings in `conant_gasket_complete.tex`)*.
- **Conant, J. (Feb 2026; video published Oct 14, 2026, Sourced):** *A Fractal Gasket Construction* (G4G16 talk, `https://www.youtube.com/watch?v=vzsd8LW6y9Q`; transcript verified in `conant-gasket-package/4-sources/conant/g4g16-talk-transcript.txt`, documenting the 2002 clayboard origin and the explicit bubble-persistence question).

### 1.2 Directly Audited & Remaining Unverified Grey Literature (Mandatory Priority Caution)
1. **`lefttosolve2/open-math-agents` (Dec 2026; PR #263887 / issue #293822 — Textually Audited Across All Three Lean Statement/Proof Pairs in `lean-for-cosci/others-open-math-agents/`):**
   - **Verified from uploaded Lean source files and screenshots (`uploads/Screenshot 2026-12-31 at 3.17.38 AM.png` & `3.17.43 AM.png`):** All three proof files contain **zero** occurrences of `sorry`, `admit`, `axiom`, `unsafe`, `implemented_by`, `extern`, `native_decide`, or `partial`:
     - `proof-a328078.lean` (1,886 lines, 87,693 B; `statement-a328078.lean`, 86 lines): proves `OMA.S_oeis_a328078.main`, a 3-part conjunction establishing (i) Sloane's left-half transposition/stretch identity (`drawing (n+1) ∩ {p | p.1 ≤ 1/2} = (fun p => (p.2/2, p.1)) '' drawing n`), (ii) Barker's cross-multiplied generating function in $\mathbb{Z}[[X]]$, and (iii) Barker's degree-12 linear recurrence for all $n > 12$.
     - `proof-a328079.lean` (414 lines, 25,048 B; `statement-a328079.lean`, 71 lines): proves `OMA.S_oeis_a328079.main` (Sloane's Oct 16, 2019 rational g.f. for first differences $\Delta a(n)$).
     - `proof-a330569.lean` (343 lines, 12,769 B; `statement-a330569.lean`, 46 lines): proves `OMA.S_oeis_a330569.main` directly from McIlroy's bar recurrences (TR2023-1003 eqs. 1, 3, 5, 6), showing that for every $n > 0$ the bottom facet in column $n$ has exact height `heightForValuation (n.factorization 2)` ($1$ for odd $n$, $2^{v_2(n)-1}+1$ for even $n$).
   - **Remaining Local Limitation:** Neither `lean` nor `lake` is installed in the sandbox environment, so live Lean 4 compilation and `#print axioms` checks could not be executed locally. Priority for A328078, A328079, A330569, Sloane's left-half transposition formalization, and binary-digit formulas is conceded to Open Math Agents.
2. **Repaired Facet Proof in `lean-for-cosci/conant_gasket_complete.tex` (Sec. 5, Thms `shapes` & `families`) & `uploads/conant_facets.tex` (Uploaded & Inspected):** The repaired 260-type proof—recording the single shortened-side exponent whenever the unshortened side is $\ge 3$ and verifying the shortened-side $\le 10$ bound to rule out period-4 strips—is now present in the workspace. Independent computational stress testing (`wave2_attack_threads.md` Thread 1) has not yet been executed in this session, so completeness of the corrected shape list remains **Sourced / Pending Independent Stress-Test**.
3. **Art Terlep's label-set generalization (2026, via Conant's LinkedIn post — Unretrieved / Unverified):** Unread. **Do not claim unconditional novelty** on multi-color / alternate-label / general-modulus $(b, m)$ results (Sections 6–10) before checking Terlep's notes or contacting Conant/Terlep.
4. **Eppie's gasket notes (`Eppie/oeis-proofs`, `proofs/A328078-notes.md`), Prizmic's proof repository, and full OEIS A328081 page text (Unretrieved / Unverified):** Cited in `conant_gasket_complete.tex` (`\bibitem{eppie}`) and by `open-math-agents` reviewers per user report; not uploaded to the workspace. The user reports Eppie's notes quote McIlroy's eq. (29) verbatim without correcting it.

---

## Domain 2: Multidimensional $k$-Automatic Sequences, Walnut/Pecan Decidability, & Formal OEIS Proofs

The core computational engine across Barker's conjecture, `Conant.lean`, and `open-math-agents` is representing a 2D discrete gasket (or its corner indicators) as a $k$-automatic structure and extracting counting recurrences or first-order properties.

- **Characterizing $p$-automatic sequences via linear CAs & algebraicity:** Mérai & Winterhof (2021) summarize the generalized Christol theorem: a sequence over $\mathbb{F}_{p^r}$ is $p^m$-automatic if and only if its generating function is algebraic over $\mathbb{F}_{p^r}(x)$ [cite: 450(307)]. Mathonet, Rigo, Stipulanti, & Zénaïdi (2022) extend this to multidimensional $p$-automatic arrays such as multinomial coefficients modulo $p$ [cite: 11(276)]. Rowland & Yassawi (2014, 2019) prove constructively that $p$-automatic (and $p^n$-automatic) sequences are precisely columns of linear cellular automata with memory, and that cone-indexed spacetime diagrams of linear CAs on $(-p)$-automatic initial conditions have algebraic generating functions and finite $[p,p]$-kernels (with an explicit Eilenberg-type automaton construction, e.g., minimizing a 486-state automaton over $\mathbb{F}_3$ to 54 states) [cite: 144(137,138), 7(139,106,279,108)]. Kutrib & Malcher (2022) show prefixes of any $k$-automatic sequence are generable by a 1D CA in real time [cite: 49(107)].
- **First-order decidability, linear representations, & Walnut/Pecan:** Allouche, Rampersad, & Shallit (2008) and Allouche & Shallit (2021) document the Büchi–Bruyère decision procedure for $\mathrm{FO}(\mathbb{N}, +, n \mapsto a_n)$: any first-order formula over a $k$-automatic sequence is decidable, free-variable formulas yield DFAs, and counting formulas yield computable **linear representations** (hence $k$-regular sequences and rational generating functions along $k^n$ slices) [cite: 453(275,400,401), 474(398)]. Recent Walnut workflows routinely resolve open OEIS conjectures directly via finite automata: Rampersad & Shallit (2023) on Rudin–Shapiro sums [cite: 470(392,394)]; Shallit & Zavyalov (2023) implementing Dekking transductions in Walnut [cite: 472(395,396)]; Ollinger & Shallit (2024) on 72-state DFAOs [cite: 148(273)]; Couvreur et al. (2025) computing 487,964-state DFAs in 75 seconds [cite: 475(399,404)]; and **Bosma et al. (2025)** explicitly resolving open OEIS problems (A265389, A297464–6, A299409, A026471, A026475) in Walnut [cite: 487(441,446)]. **Burns (2024)** specifically constructs and verifies in Walnut a 2-synchronizing automaton for the *running sum* of an automatic sequence [cite: 488(442)], which is the 1D analogue of the prefix-sum step inside Conant's rule. Oei, Ma, Schulz, & Hieronymi (2021) extend automated proving to Büchi automata over infinite words in **Pecan** [cite: 490(447)].
- **Lean formalization of cellular automata:** Silváši & Tomášek (2020) formalize 2D cellular automaton canonicalization (`make_canonical`, eliminating empty boundary rows/columns) in Lean to support counting invariants [cite: 486(439,440)]. No published paper in the indexed literature formalizes a 2D automatic fractal dissection or Conant's gasket in Lean 4 (leaving `open-math-agents` as grey-literature prior art).
- **Referee Implication:** If `conant_facets` proves shape completeness or infinite families using the 81-state DFA, a referee will ask whether **first-order logic in Walnut** already decides (or automatically verifies) facet-shape existence, boundedness, or absence of other shapes inside the 2-automatic grid—potentially replacing fragile hand case-analysis (such as strip-shortening) with a machine-checked automaton proof.

---

## Domain 3: Topology & Fractal Dimensions of Fractal Squares, Graph-Directed Fractals, and $k$-Automatic Sets

Two distinct theorems in the project drafts intersect fractal geometry: (a) `conant_bubbles.tex` Theorem 5 (every connected component of $[0,1]^2 \setminus K$ is an open rectangle; the two large bubbles persist), and (b) the Hausdorff/box dimension computations $d_H(K) = d_B(K) = \log_b \lambda$ in `conant_bubbles.tex` and `conant_odd.tex`.

### 3.1 Single-Template Fractal Squares vs. Graph-Directed Conant Gaskets
The extensive modern theory of **fractal squares** $F = K(N, \mathcal{D}) = \bigcup_{d \in \mathcal{D}} (F + d)/N \subset [0,1]^2$ classifies the topology of $F$ via the connected components of the periodic complement $H^c = \mathbb{R}^2 \setminus (F + \mathbb{Z}^2)$:
- **Lau, Luo, & Rao (2013)** proved the fundamental trichotomy/dichotomy: either $H^c$ has a bounded component (iff $F$ has a nontrivial component that is not a line segment, e.g., the Sierpiński carpet), or $H^c$ has an unbounded component (in which case $F$ is totally disconnected or every nontrivial component is a parallel line segment), decidable via inductively constructed paths [cite: 38(430,433,384)]. Drozdov & Tetenov (2023) refine the 3-type classification for fractal square dendrites [cite: 482(425,431)].
- **Luo, Rao, & Xiong (2018)** proved every connected component of a fractal square is a locally connected Peano continuum (while showing the 3D analogue for fractal cubes fails) [cite: 443(426,434)].
- **Xiao (2021)** proved every fractal square has either finitely many or uncountably many connected components, with an effective graph criterion [cite: 483(429,432)].
- **Bandt & Mekhontsev (2018)** and **Liang, Miao, & Ruan (2020)** analyze Cantor boundary intersections and gap-sequence comparability in fractal squares and Bedford–McMullen carpets [cite: 485(437), 446(438)].
- **Luo & Rao (2025)** survey the field, noting that for a fractal square $K(N, \mathcal{D})$, the components $\{K_i^{(1)}\}$ themselves form a **graph-directed IFS** under $N$-scaling, and classify $K(3, \mathcal{D})$ with $|\mathcal{D}| = 8$ into three topological types [cite: 444(427,428,388)].
- **Conner, Kent, Luo, & Yang (2026)** prove a decisive contrast for our audit: **a single-template fractal square of order $N = 2$ has only three possibilities—a line segment, the whole unit square, or an affine image of the classical Sierpiński triangle** [cite: 445(383)].

**Referee Verdict on Complement Topology:** Because Conant's gasket $K$ is a **77-state graph-directed** dyadic set (not a single-template $N=2$ fractal square), single-template fractal-square theorems do **not** subsume `conant_bubbles.tex` Theorem 5. On the contrary, Conner et al. (2026) sharpen the motivation: at scaling factor $N=2$, genuinely rich gasket topology with infinitely many open rectangular holes *requires* graph-directed / automaton state memory!

### 3.2 Dimension Theory of $k$-Automatic & Graph-Directed Fractals (**Subsumption Alert**)
- **Abram & Lagarias (2014, 2015, 2016)** prove that $p$-adic path set fractals (images of automaton-accepted $p$-adic expansions under $\phi_p: \mathbb{Z}_p \to [0,1]$) are **equivalent to constant-ratio Mauldin–Williams graph-directed fractals**, satisfy variants of the open set condition, and have Hausdorff dimension given explicitly in terms of the **spectral radius of the adjacency matrix** of a right-resolving automaton presentation [cite: 140(87,121,449), 479(417,420), 478(418)].
- **Gorman & Schulz (2022)** prove directly in $[0,1]^d$ (Theorems A & B) that for any closed $k$-automatic subset $X \subseteq [0,1]^d$ recognized by a closed automaton $\mathcal{A}$, $d_H(X) = d_B(X) = \frac{1}{\log k} h(L(\mathcal{A}))$, and for a trim Büchi automaton with accept states $F$, $d_H(X) = \frac{1}{\log k} \max_{q \in F} h(C_q(\mathcal{A}))$ and $d_B(X) = \frac{1}{\log k} \max_{q \in Q} h(C_q(\mathcal{A}))$, plus an exact characterization (Theorem D) of when $d_B \ne d_H$ for definable subsets [cite: 301(448,455,459,461)].

**Referee Verdict on Dimension Claims:** Any paper stating $d_H(K) = d_B(K) = \log_b \lambda$ for Conant gaskets when $m \mid b$ MUST cite Abram & Lagarias (2014) and Gorman & Schulz (2022) and present the dimension equality as an immediate corollary of those theorems applied to the project's explicit transition matrix, rather than proving $d_H = d_B = \log_b \lambda$ from scratch as a new theorem.

---

## Domain 4: Linear Cellular Automata over $\mathbb{Z}/p^k\mathbb{Z}$, Prime-Power $p$-Schemes, & Automatic Densities

This domain governs `conant_classification.tex`'s striking $(b, m) = (2, 8)$ exception (absorbing set of asymptotic density $17/40$ rather than total collapse to zero-density gasket bubbles).

- **Fractal structure of abelian-group and commutative-monoid CAs:** Gütschow, Nesme, & Werner (2010) prove that *every* 1D linear CA on a finite abelian group $G$ splits along $p$-Sylow components and converges to self-similar fractal spacetime patterns described by matrix substitution systems, even without a ring structure or $p$-Fermat property [cite: 3(4,128,129,132,387)]. Nesme (2022) relaxes the alphabet further from finite abelian groups to commutative monoids, showing spacetime diagrams remain $\varnothing$-automatic on finite initial configurations [cite: 434(405,408,411)]. Berenstein & Kent (2021) extract fractal dimensions (e.g., $h \approx 1.830$) from characteristic equations of Clifford quantum CAs [cite: 477(406,413)].
- **Invariant measures, nilpotency, and the prime vs. composite phase transition:**
  - **Akın (2009)** proves right/left-permutative invertible 1D linear CAs over $\mathbb{Z}/p^k\mathbb{Z}$ are Bernoulli automorphisms and strong mixing [cite: 199(313,318,319)]; Akın & Chang (2020) compute infinite measure entropy on Cayley trees [cite: 147(258)].
  - **Tisseur (2009)** proves Cesàro-mean convergence $\mu \circ F^{-n} \to \mu_c$ to an $F$-invariant measure for $\mu$-almost equicontinuous CAs [cite: 449(312,317)].
  - **Rowland & Yassawi (2019)** construct nontrivial $(\sigma, \Phi)$-invariant measures on $\mathbb{F}_3^{\mathbb{Z}}$ from automatic spacetime diagrams [cite: 7(257,412)], and **Byszewski & Cornelissen (2022)** characterize nilpotency of confined multiband linear CAs over $\mathbb{F}_p^r$ via endomorphisms of algebraic vector groups $\mathbf{G}_a^r$ (showing $g^n = 0 \iff$ zero is the unique periodic point) [cite: 8(110,481,260)].
  - **Hartman (2011) (Critical Structural Link):** Proves that the semigroup $\mathrm{LCAT}(\Lambda_s^{\mathbb{N}})$ of linear cellular automata over $\mathbb{Z}/s\mathbb{Z}$ is **ID** (meaning the only infinite closed invariant set is the full shift) **if and only if $s$ is prime** [cite: 495(478,482,483,485)]. Over composite or prime-power rings like $\mathbb{Z}/8\mathbb{Z}$, proper ideals ($2\mathbb{Z}/8\mathbb{Z}$, $4\mathbb{Z}/8\mathbb{Z}$) necessarily break ID rigidity and permit proper infinite closed invariant/absorbing subsystems!
- **Prime-power congruence automata ($p$-linear schemes):**
  - **Rowland & Zeilberger (2014)** introduce *Congruence Linear Schemes* for combinatorial sequences modulo prime powers $p^a$, proving finite termination [cite: 363(468,469)].
  - **Henningsen & Straub (2021)** and **Straub (2022)** connect linear $p$-schemes over $\mathbb{Z}/p^r\mathbb{Z}$ directly to $p$-regular/$p$-automatic sequences and $p$-adic valuations [cite: 491(466,477), 493(471,474)].
  - **Beukers (2022, 2023)** proves that multivariate rational power series $Q(\mathbf{x})/P(\mathbf{x})$ ($p \nmid P_0$) have $p$-linear schemes modulo $p^r$ with at most $\rho^n d_1 \cdots d_n$ states ($r - 1 \le \rho - \lceil \rho/p \rceil$) [cite: 492(467,473), 252(470,475)].
  - **Rowland & Yassawi (2024)** establish exact state-complexity asymptotics $(1 + o(1)) p^{\frac{1}{6}\alpha(\alpha+1)((2hd-1)\alpha + hd + 1)}$ for minimal $p$-automata of algebraic power series modulo $p^\alpha$ using a compact base-$p/Q$ numeration system [cite: 494(472,476)].
- **Rationality of densities of automatic sets:** **Bell (2020)** recalls Cobham's theorem that whenever a $k$-automatic set has a natural density it must be rational, proves both upper and lower densities are recursively computable rationals, shows every pair $0 < \alpha \le \beta < 1$ is realized, and proves a 0/1 extremality rigidity ($\liminf = 0 \implies \limsup = 0$ and $\limsup = 1 \implies \liminf = 1$) [cite: 282(450,453,454,460)].

**Referee Verdict:** None of these papers treat Conant's coupled 2D prefix-sum gasket or exhibit the $17/40$ absorbing class for $(b, m) = (2, 8)$. However, a referee will expect `conant_classification.tex` to frame the $(2, 8)$ anomaly within prime-power $p$-linear schemes (Beukers; Rowland & Yassawi), Hartman's composite-modulus breakdown of ID rigidity, and Bell/Cobham's automatic density rationality.

---

## Domain 5: Cross-Base $\ell \nmid b$ Obstructions & Multidimensional Cobham–Semenov Rigidity

The open cross-base conjecture in `co-scientist-brief.md` asserts that when a prime $\ell \mid m$ does not divide the subdivision base $b$, the Conant construction produces no permanent bubbles (equivalently, no reset to zero).

- **Multidimensional Cobham–Semenov Theorem:** Charlier, Lacroix, & Rampersad (2010) and Albayrak & Bell (2023) recall Semenov's multidimensional extension of Cobham's theorem: for multiplicatively independent integers $k, \ell \ge 2$, a subset $X \subseteq \mathbb{N}^d$ is both $k$-recognizable and $\ell$-recognizable if and only if $X$ is **semi-linear** (definable in Presburger arithmetic $\langle \mathbb{N}, +, < \rangle$, equivalently recognizable in all bases $k \ge 2$) [cite: 287(320,329), 286(321)].
- **Extension to real fractals in $\mathbb{R}^n$:** **Brusten (2011)** proves that a subset $S \subseteq \mathbb{R}^n$ is simultaneously recognizable by general infinite-word automata in two bases **that do not share the same set of prime factors** if and only if $S$ is definable in $\langle \mathbb{R}, \mathbb{Z}, +, < \rangle$ (and likewise for weak deterministic automata in any two multiplicatively independent bases) [cite: 460(326,330,332)].
- **Quantitative sparse intersections & power-saving zero-density dichotomy:** **Albayrak & Bell (2023)** prove that for multiplicatively independent $k, \ell \ge 2$, any $k$-automatic set $S \subseteq \mathbb{N}$ either has positive lower density or satisfies $\pi_S(x) = O(x^{1-\epsilon})$ for some $\epsilon > 0$, and the intersection of a sparse $k$-automatic set and a sparse $\ell$-automatic set in $\mathbb{N}^d$ is finite with an effectively computable bound [cite: 286(323,334,463)].

**Hostile-Referee Distinction:** Be rigorously careful not to overclaim what Cobham–Semenov proves here!
- What Cobham–Semenov / Brusten (2011) *does* explain: a genuinely fractal ($\ell$-automatic, non-semilinear) mod-$\ell$ binomial/CA pattern cannot remain $b$-automatic when $\ell \nmid b$, explaining why the finite-state $b$-adic transfer-matrix closure (`conant_odd.tex` Lemma 1) breaks down completely when $m \nmid b^k$.
- What Cobham–Semenov *does NOT* prove: non-automaticity does not by itself forbid an accidental finite-scale rectangle of zeros ("bubble") from forming and persisting under subdivision! Proving the cross-base no-bubble theorem requires an independent dynamical or algebraic obstruction (such as the $\mathrm{SL}_2(\mathbb{Z})$ invertibility mechanism in Domain 7 when $\ell \mid b-1$, or a new non-singularity invariant for general $\ell \nmid b$).

---

## Domain 6: Matrix Mortality & Synchronizing Automata (`conant_odd.tex` Thms 2–3)

In `conant_odd.tex`, Theorems 2 and 3 prove that for every $m \mid b$, there is a fixed address word of length $L \le 10$ whose transfer-matrix product is $0 \pmod m$, forcing permanent bubbles of total area $1$ from any starting doodle.

- **Integer & real matrix mortality:** Paterson (1970) proved general matrix mortality (whether $0$ lies in the semigroup generated by a finite set of matrices) is undecidable in $\mathbb{Z}^{3 \times 3}$; Bell (2007) and Bell, Potapov, & Semukhin (2021) survey current undecidability thresholds $M(6, 3\times 3)$, $M(4, 5\times 5)$, $M(3, 9\times 9)$, and $M(2, 15\times 15)$, as well as bounded-language mortality reductions to linear recurrence sequences [cite: 462(350,356,358), 463(351,352)]. Heckman (2019) analyzes $2 \times 2$ mortality with invertible generators, showing decidability does not depend on the number of non-invertible generators [cite: 464(353,354)]. Salehi & Say (2018) note membership/identity in $\mathbb{Z}^{3 \times 3}$ semigroups remain open while $\mathbb{Z}^{2 \times 2}$ subgroup membership is decidable [cite: 466(361,363)].
- **Nonnegative matrix mortality & synchronizing words:** **Ryzhikov (2024)** summarizes polynomial-time mortality and the $n^5$ length bound for nonnegative integer matrices with joint spectral radius $\le 1$ [cite: 442(359)]. Trahtman (2019) develops a row-monomial matrix framework for synchronizing automata [cite: 441(306)]. *(Referee caveat: Trahtman's 2022 arXiv preprint claiming a short proof of Černý's conjecture [cite: 438(305)] is unrefereed and must NOT be cited as an established theorem.)*

**Referee Verdict:** Over a *fixed* finite ring $\mathbb{Z}/m\mathbb{Z}$, the matrix semigroup $M_6(\mathbb{Z}/m\mathbb{Z})$ is finite, so mortality for a single $(b, m)$ is trivially decidable by BFS—unlike over $\mathbb{Z}$. What is genuinely nontrivial and **unclaimed in reviewed literature** in `conant_odd.tex` Theorems 2–3 is exhibiting an **explicit, uniform, modulus-independent resetting word of length $L \le 10$** valid for *all* pairs $(b, m)$ with $m \mid b$ simultaneously!

---

## Domain 7: $\mathrm{SL}_2(\mathbb{Z})$ Continuants & Modular Calkin–Wilf / Farey Walks (`conant_odd.tex` Sec. 3)

In `conant_odd.tex` Section 3 (Theorem 5 & Corollary), when $\ell \mid \gcd(b-1, m)$, the Conant step reduces modulo $\ell$ to $\begin{pmatrix}1 & f\\0 & 1\end{pmatrix}\begin{pmatrix}1 & 0\\e & 1\end{pmatrix} \in \mathrm{SL}_2(\mathbb{Z})$, identifying the cell label with a continued-fraction numerator (continuant) $N \bmod m$; invertibility prevents zero-matrix reset (no bubbles), and for $b=3, m=2$ the uniform walk on $(\mathbb{Z}/2\mathbb{Z})^2 \setminus \{0\}$ yields asymptotic drawn density $2/3$.

- **Exact $p$-adic / modular Markov chain of Calkin–Wilf ($\mathrm{SL}_2(\mathbb{Z})$) trees (**Major Prior-Art Overlap**):** **Alkauskas & Steuding (2007)** analyze the exact $p$-adic distribution of the Calkin–Wilf tree generated by $\frac{a}{b} \mapsto \frac{a}{a+b}, \frac{a+b}{b}$ (i.e., the two standard unipotent generators $\begin{pmatrix}1&0\\1&1\end{pmatrix}$ and $\begin{pmatrix}1&1\\0&1\end{pmatrix}$ of $\mathrm{SL}_2(\mathbb{Z}_{\ge 0})$). They construct the exact Markov transition matrix modulo $p$ and $p^\nu$ (`[6.2]`, `[6.5]`, `[6.7]`), prove every orbit is finite and recurrent of length $p^\kappa + p^{\kappa-1}$ [cite: 461(337)], derive the exact transition recurrence $L_i(n+1) = \frac{1}{2} L_{i/(1-i)}(n) + \frac{1}{2} L_{i-1}(n)$ on $\mathbb{P}^1(\mathbb{F}_p)$ [cite: 461(347)], and prove the stationary density $\mu_p(z, 1) = \frac{1}{p+1}$ (and $\mu(0, -\nu) = 1 - \frac{1}{p^{\nu+1}+p^\nu}$) [cite: 461(340,342)]. At $p=2$, $\mu_2(0, 1) = 1/3$ for even numerators immediately gives **$2/3$ odd numerators**!
- **$\mathrm{SL}_2(\mathbb{Z})$ semigroup dynamics, Farey friezes, and algorithmic complexity:** Smirnov (2025) connects $\mathrm{PSL}_2(\mathbb{Z})$ matrix products, continued fractions, Coxeter–Conway friezes, and the Farey graph [cite: 459(335)]. Ko & Potapov (2016) prove deciding non-freeness of matrix semigroups in $\mathrm{SL}_2(\mathbb{Z})$ is NP-complete [cite: 465(360)]. *(Note: Rickards & Stange 2024 on reciprocity obstructions in $\mathrm{SL}_2(\mathbb{Z})$ semigroup orbits is also logged in the project literature index at `source_id: 456`.)*

**Referee Verdict:** While the **reduction of Conant's $(b, m)$ gasket for $\gcd(b-1, m) > 1$ to $\mathrm{SL}_2(\mathbb{Z})$ continuants** is novel and unclaimed in reviewed literature, the resulting modular Markov chain and $2/3$ stationary density at $p=2$ are directly anticipated by Alkauskas & Steuding (2007) [cite: 461(340,347)]. A clean generalization to all primes $\ell \mid \gcd(b-1, m)$ should check whether Conant's composite step $\begin{pmatrix}1&f\\0&1\end{pmatrix}\begin{pmatrix}1&0\\e&1\end{pmatrix}$ ($e, f \in \{0,\dots,b-1\}$) yields the exact uniform stationary distribution on $(\mathbb{F}_\ell)^2 \setminus \{0\}$ (giving drawn density $1 - \frac{1}{\ell+1} = \frac{\ell}{\ell+1}$ or $1 - \frac{1}{\ell}$ depending on whether drawn means $N \not\equiv 0 \pmod \ell$ vs. ratio $0 \in \mathbb{P}^1(\mathbb{F}_\ell)$—wait: verify exact zero-numerator fraction carefully: among the $\ell^2 - 1$ nonzero vectors $(N, D) \in \mathbb{F}_\ell^2 \setminus \{(0,0)\}$, exactly $\ell - 1$ have $N = 0$, so uniform measure on nonzero vectors gives $P(N \equiv 0) = \frac{\ell - 1}{\ell^2 - 1} = \frac{1}{\ell + 1}$, hence $P(N \not\equiv 0) = \frac{\ell}{\ell+1}$! At $\ell=2$ this is $2/3$, matching Alkauskas–Steuding's $\mu_p(0,1) = \frac{1}{p+1}$ identically!).

---

## Domain 8: Multidimensional Block Gluing, Group Shifts, & Weaving/Dissection Fractals

### 8.1 Local Cut-and-Paste Grafting (`conant_odd.tex` Thm 6) vs. Subshift Block Gluing
- **Quantified block gluing:** **Gangloff & Sablik (2017)** quantify the separation gap $f(n)$ required to glue two $n \times n$ admissible patterns in a 2D SFT, constructing a sharp linearly block-gluing SFT $X_{\mathrm{Linear}}$ requiring $\Theta(n)$ separation (not $o(n)$) [cite: 469(370,374)].
- **Directional determinism & group-shift decidability:** **Salo (2025)** shows that in the Ledrappier subshift, reversing a deterministic CA direction requires highly non-local determination across a row [cite: 467(364,366)]; **Salo & Törmä (2025)** establish equivalence between axially deterministic $\mathbb{Z}^{d+1}$-SFTs and partial $\mathbb{Z}^d$-CA spacetime subshifts, separating asymptotic nilpotency from nilpotency [cite: 468(367,378)]; and **Béaur & Kari (2020, 2023)** prove injectivity, surjectivity, equicontinuity, sensitivity, and nilpotency are all decidable for $d$-dimensional group CAs over arbitrary finite group shifts via effective projections [cite: 448(368,373), 203(372,375,377)].

**Referee Verdict:** Theorem 6 of `conant_odd.tex` achieves **constant gap 1** local grafting (modifying lines only within 1 cell of a target pattern $S$) despite the apparent non-locality of prefix sums, because writing $P = \Delta_x \Delta_y B$ and $R = \Delta_y W$ identifies the space of drawings with an *unconstrained* free discrete potential pair $(B, W)$. While mathematically elementary once cast in discrete potential coordinates, this explicit constant-gap grafting construction for Conant drawings is **unclaimed in reviewed literature**.

### 8.2 Orthogonal Dissections, Weaving/Textile CAs, & Self-Similar Tilings
- **Kaszanyitzky (2018)** introduces the *GraftalLace Cellular Automaton* (GLCA) motivated by lace/weaving grids, showing GLCA rules realize all four Wolfram classes and multiple distinct realizations of Sierpiński-like Pascal modulo 2 and modulo 3 fractals [cite: 1(380,381,382)].
- **Fan (2014)** applies 1D CAs to warp-and-weft fabric organization matrices [cite: 2(390)].
- **Frank, Webster, & Whittaker (2016)** construct fractal dual substitution tilings (e.g., 2D Thue–Morse with 8 fractal prototiles and Čech cohomology $\mathbb{Z}[1/4]^2 \oplus \mathbb{Z}^2$) [cite: 368(379,385)], and **Barnsley & Vince (2019)** prove quasiperiodicity and uncountability of self-similar blow-up tilings [cite: 369(386,389)].

**Referee Verdict:** None of these weaving/dissection/tiling constructions match Conant's coupled running-parity orthogonal line-drawing dissection or produce the Conant gasket.

---

## Domain 9: 2-Adic Iterated Running Sums, Prime-Power Fate Laws, & Common-Boundary Topology (`conant_gasket_complete.tex` Sec. 9)

Section 9 of `conant_gasket_complete.tex` (Theorem `fate` and Corollary `twokinds`) establishes a bounded-depth 2-adic fate trichotomy for $b = 2$ and $m = 2^j$ colours, showing that on the blank page every white block of Conant's gasket is pure under eight colours—either almost-everywhere in bubbles (total Lebesgue measure $17/40$) or containing no bubble at all (total Lebesgue measure $23/40$), classified by the single parity $X^2Y^2P + XY^2P + X^2YP \bmod 2$—while every crossed cell contains both fates in proportion at least $1/4$.

- **Iterated running sums (anti-differences) modulo prime powers $p^\ell$:** The closest published algebraic framework is **Fiorot, Gilblas, & Tonolo (2023, 2024)**, who study periodic sequences over $\mathbb{Z}/p^\ell\mathbb{Z}$ under finite differences $\Delta$ and iterated running sums (anti-differences) $\Sigma$ [cite: 246(563), 536(564)]. They show that nilpotent periodic sequences in $\mathbb{Z}/p^\ell\mathbb{Z}$ (those whose period is a power of $p$) are precisely linear combinations of iterated anti-differences $\Sigma^s[1] = \binom{n}{s} \bmod p^\ell$ [cite: 536(564,566)], and derive recursive prime-power valuation laws governing how periods and residue frequencies proliferate under iterated primitives (resolving Anatol Vieru's $\mathbb{Z}_{12}$ primitive-proliferation problem) [cite: 246(563,567)]. Earlier period formulas for $\binom{n}{x} \bmod m$ were established by **Laugier & Saikia (2012)** and **Saikia & Vogrinc (2012)**, giving exact minimal period $l(m, x) = m \prod_i p_i^{\lfloor \log_{p_i} x \rfloor}$ [cite: 551(568,569,571)].
- **Nilpotency and valuation invariants in linear cellular automata:** **Byszewski & Cornelissen (2022)** characterize nilpotency of confined multiband linear cellular automata over $\mathbb{F}_p^r$ via endomorphisms of algebraic vector groups, proving equivalence between vanishing of an algebraic invariant, uniqueness of the zero periodic point, and finite-step nilpotency [cite: 8(110)].
- **Topological precision on "common boundary of the two" (line 641):** Section 9 concludes with the striking sentence *"Conant's gasket is the common boundary of the two."* In planar continuum theory, characterizing a continuum as the common boundary of complementary domains is tightly linked to Lakes of Wada and indecomposable continua (cf. **Curry, 2008**, characterizing indecomposability of planar continua via the double-pass condition on complementary domains [cite: 534(549,550)]). Because here the $17/40$ and $23/40$ sets are each *countable disjoint unions of open rectangular white blocks* (not two connected complementary domains), a hostile topology referee will flag *"common boundary of the two"* unless phrased explicitly as *"the common boundary of the two disjoint open unions of white blocks (of Lebesgue measures $17/40$ and $23/40$)"*.

**Referee Verdict:** Neither the 1D prime-power anti-difference theory of Fiorot–Gilblas–Tonolo (2023, 2024) nor multiband linear CA nilpotency subsumes Conant's 2D coupled $b=2$, $2^j$-colour bounded-depth fate trichotomy or the $17/40$–$23/40$ pure-block parity law; **Section 9 is unclaimed in reviewed literature** (subject to checking Art Terlep's unread 2026 notes and executing independent verification of the $j \ge 2$ reduction, `wave2_attack_threads.md` Thread 2).

---

## Domain 10: Bivariate Mahler Continued Fractions & Quadratic Colour-Space Growth (`conant_gasket_complete.tex` Sec. 10)

Section 10 of `conant_gasket_complete.tex` (Theorem `indep`) proves that for any prime $\ell \nmid b(b-1)$, the $\mathbb{F}_\ell$-vector space $U_k$ of formal linear combinations of $(v, h, X^aY^cP, X^aY^cR)$ appearing on cell sides at depth $\le k$ has exact dimension $\dim U_k = k^2 + k + 2$ for every $k \ge 0$. The proof introduces an alternating bivariate Mahler continued fraction $\lambda(s, t), \mu(s, t) \in \mathbb{F}_\ell[[x, y]]$ ($s = 1+x, t = 1+y$) solving $\lambda(s, t) = 1/(-\kappa(s^{1/b}) + \mu(s^{1/b}, t))$ and $\mu(s, t) = 1/(-\kappa(t^{1/b}) + \lambda(s, t^{1/b}))$, which characterizes "invisible" formal pictures ($\hat P = \lambda \hat R$) and forces unique relations $u_{a,c}$ for each $(a, c)$ with $a \le k, c < k$.

- **Continued fractions in formal power series fields over finite fields:** **Lasjaunias & Ayadi (2014)** and **Lasjaunias (2017)** develop the univariate theory of algebraic and hyperquadratic continued fractions in $\mathbb{F}_p((T^{-1}))$ satisfying Frobenius functional equations $\alpha^r = P \alpha_{l+1} + Q$ ($r = p$ or $p^2$) and convergent continuant recurrences [cite: 545(540), 541(543), 543(546)]. **Sokal (2022)** develops exact formal power series continued fraction expansions over integral domains and fraction fields (such as $\mathbb{Q}(x_1, \dots, x_n)$) [cite: 542(542,545)].
- **Multivariable Mahler systems, finite automata, and growth filtrations:** **Adamczewski & Faverjon (2018, 2020)** develop the general theory of regular singular multivariable Mahler systems $f(T\mathbf{z}) = A(\mathbf{z}) f(\mathbf{z})$ and their connections to finite automata and base-change independence [cite: 554(576), 556(579)], and **Faverjon & Roques (2025)** establish a purity theorem for arithmetic growth filtrations of generalized Mahler series [cite: 546(573)].

**Referee Verdict:** While univariate Frobenius continued fractions over $\mathbb{F}_p((T^{-1}))$ and multivariable linear Mahler systems over $\overline{\mathbb{Q}}$ are active research areas, **no reviewed paper constructs an alternating bivariate $(s^{1/b}, t^{1/b})$ continued fraction in $\mathbb{F}_\ell[[x, y]]$ or proves the exact quadratic rank growth $\dim U_k = k^2 + k + 2$ for a 2D discrete running-sum system**. Section 10 is **unclaimed in reviewed literature**—and, as the manuscript itself notes honestly in Open Question 3 (line 734), establishing that the $k^2 + k + 2$ formal functions remain linearly independent *evaluated on the blank page* for all $k$ (currently verified only through $k = 6$) remains an open problem needed to complete an unconditional non-automaticity proof for $(b, m) = (2, 3)$.

---

## Concrete Recommendations Before Submission (Hostile-Referee Checklist)

1. **Overhaul the 9-item bibliography in `conant_gasket_complete.tex` (lines 801–811):** The current bibliography cites only `bhmv`, `talk`, `terlep`, `eppie`, `mw`, `M`, `oeis`, `oma`, and `whyburn`. Add mandatory peer-reviewed citations across all newly audited domains before submission:
   - **McIlroy (2023, TR2023-1003, Sec. 5, Sec. 6, Sec. 6.1 Fig. 6, Sec. 7.1, Sec. 8)** precisely—citing Section 6.1 explicitly in Theorem `families` as the heuristic doubling/ladder precursor, and distinguishing McIlroy's bar/gap-inversion "color symmetry" (Sec. 7.1) from multi-modulus $\mathbb{Z}/m\mathbb{Z}$ labelings [cite: 508(492)].
   - **Open Math Agents (`\bibitem{oma}`, line 809):** Add the missing third Lean file `proofs/oeis-a330569.lean` (bottom facet heights, 343 lines) alongside `oeis-a328078.lean` and `oeis-a328079.lean`, and note in Section 5.1 that `proof-a328078.lean` also formalizes Sloane's left-half transposition/stretch theorem (`part1` of `OMA.S_oeis_a328078.main`).
   - **Abram & Lagarias (2014)** [cite: 140(87,449)] and **Gorman & Schulz (2022)** [cite: 301(459,461)] for Corollary `dims` ($d_H = d_B = \log_b \lambda$).
   - **Alkauskas & Steuding (2007)** [cite: 461(340,347)] for Corollary `cf` (modular $\mathrm{SL}_2(\mathbb{Z})$ / Calkin–Wilf Markov chain and $\frac{1}{p+1}$ / $2/3$ density).
   - **Bell (2020)** [cite: 282(450,454)], **Hartman (2011)** [cite: 495(483,485)], **Beukers (2023)** [cite: 492(467)], and **Rowland & Yassawi (2024)** [cite: 494(472,476)] for Section 8 (prime-power $17/40$ absorbing-set anomaly).
   - **Fiorot, Gilblas, & Tonolo (2024)** [cite: 536(564,566)], **Byszewski & Cornelissen (2022)** [cite: 8(110)], and **Curry (2008)** [cite: 534(549)] for Section 9 (2-adic iterated running sums and common-boundary topology).
   - **Lasjaunias & Ayadi (2014)** [cite: 541(543)], **Lasjaunias (2017)** [cite: 545(540), 543(546)], **Sokal (2022)** [cite: 542(542,545)], **Adamczewski & Faverjon (2018, 2020)** [cite: 554(576), 556(579)], and **Faverjon & Roques (2025)** [cite: 546(573)] for Section 10 (bivariate Mahler continued fraction).
   - **Lau, Luo, & Rao (2013)** [cite: 38(430)], **Luo & Rao (2025)** [cite: 444(427)], and **Conner, Kent, Luo, & Yang (2026)** [cite: 445(383)] for Sections 3–4 (77-state graph-directed gasket vs. degenerate $N=2$ single-template fractal squares).
   - **Charlier, Lacroix, & Rampersad (2010)** [cite: 287(320)], **Brusten (2011)** [cite: 460(326)], and **Albayrak & Bell (2023)** [cite: 286(321)] for Section 6.1 (cross-base $\ell \nmid b$ obstruction, noting Cobham–Semenov does not itself prove absence of bubbles).
   - **Gangloff & Sablik (2017)** [cite: 469(370)] and **Béaur & Kari (2023)** [cite: 203(372)] for Section 7 (constant-gap grafting).
2. **Fix two specific precision catches in `conant_gasket_complete.tex`:**
   - **Line 250 (bottom-edge gaps remark):** *"Along the bottom edge the gaps between lines longer than $1$ have lengths $2^k+1$, once or twice each in alternation; this we checked only up to level $16$."* Cross-check this directly against **McIlroy TR2023-1003 Section 5** (ruler ticks) and **Open Math Agents `proof-a330569.lean`** (which proves the exact bottom facet height for every $n > 0$ via $v_2(n)$) so an already-proved boundary property is not presented as an empirical check through level 16.
   - **Line 641 (topological wording):** Revise *"Conant's gasket is the common boundary of the two"* to *"Conant's gasket is the common boundary of the two disjoint open unions of white blocks (of Lebesgue measures $17/40$ and $23/40$)"* to prevent confusion with two connected Wada complementary domains.
3. **Complete remaining grey-literature checks and independent computational verification:**
   - Verify **Art Terlep's (2026)** label-set work (directly with Conant/Terlep) before claiming novelty on multi-colour results (Sections 6–10), and inspect `Eppie/oeis-proofs` (`proofs/A328078-notes.md`), Prizmic's repository, and full OEIS A328081 text.
   - Run the independent Wave 2 verification threads (`lean-for-cosci/wave2_attack_threads.md` Threads 1–3: independent 260-type facet closure check, $j \ge 2$ fate-law SNF/adversarial-doodle check, and Gaussian-elimination verification of $\dim U_k = k^2 + k + 2$), and consider encoding Theorem `shapes` in **Walnut** (following Bosma et al., 2025 [cite: 487(446)] and Burns, 2024 [cite: 488(442)]) or Lean 4 alongside local Lean 4 compilation of `others-open-math-agents/` and `ours/Conant.lean` once a Lean toolchain is available.

---

### Primary OEIS, Technical-Report Metadata Note, & Grey Literature Ledger
- **McIlroy, M. D. (2023, Jan 9).** *Reasoning about the Conant Gasket*. Dartmouth Computer Science Technical Report TR2023-1003, 16 pp. (`https://digitalcommons.dartmouth.edu/cs_tr/385`; OEIS local copy `a328078_6.pdf`; full text uploaded at `uploads/Reasoning about the Conant Gasket.pdf` and indexed in **References** entry `[9]` under PDF header title `"Dartmouth College"`).
- **OEIS Foundation (2019–2026).** *A328078: Number of regions after n generations of Jim Conant's iterative dissection of a square*. https://oeis.org/A328078 (**Verified** via 6-page printout `uploads/A328078 - OEIS.pdf`, captured Dec 31, 2026 02:54 AM EST, last modified Dec 31, 2026 02:31 EST; companion sequences A328079, A328080, A328081, A330569, A337642, A337780).
- **Sloane, N. J. A. (2020, Aug 23 & Sep 10).** *Notes on the Conant Gasket, the Conant Lattice, and Associated Sequences* (`conant-gasket-package/4-sources/sloane/notes-on-the-conant-gasket.txt`, https://oeis.org/A328078/a328078_2.txt); *Conant's Gasket, Recamán Variations, the Enots Wolley Sequence, and Stained Glass Windows* (Rutgers Experimental Math Seminar talk, Sep 10, 2020).
- **Conant, J. (2026, Feb / published Oct 14, 2026).** *A Fractal Gasket Construction* [G4G16 talk]. https://www.youtube.com/watch?v=vzsd8LW6y9Q (transcript verified in `conant-gasket-package/4-sources/conant/g4g16-talk-transcript.txt`).
- **Open Math Agents (`lefttosolve2/open-math-agents`, PR #263887 / issue #293822, Dec 2026):** All three statement/proof pairs uploaded under `lean-for-cosci/others-open-math-agents/` and **textually audited** (`proof-a328078.lean` 1,886 L, `proof-a328079.lean` 414 L, `proof-a330569.lean` 343 L — 0 `sorry`, 0 `axiom`, 0 `native_decide`, 0 `unsafe`/`partial`/`extern`); live Lean 4 compilation and `#print axioms` remain **unexecuted locally** (`lean`/`lake` unavailable in sandbox).
- **Consolidated Manuscript (`lean-for-cosci/conant_gasket_complete.tex`, 895 L; `conant_gasket_complete.pdf`) & Repaired Facet Note (`uploads/conant_facets.tex`, 101 L):** Uploaded and inspected across Sections 1–11 and Appendices A–C; Wave 2 independent verification (`lean-for-cosci/wave2_attack_threads.md`) not yet executed in this thread.
- **Terlep, A. (2026).** Alternate label-set generalizations of the Conant gasket (cited via Conant's LinkedIn post — **Unretrieved / Unverified**).
- **Eppie's gasket notes (`Eppie/oeis-proofs`, `proofs/A328078-notes.md`), Prizmic's proof repository, & full OEIS A328081 text** (cited by Open Math Agents reviewers and `\bibitem{eppie}` — **Unretrieved / Unverified**).

## References
<!-- citation_style: ieee; numbering: sequential -->

[1] W. C. Abram and J. C. Lagarias, [**$p$-adic path set fractals and arithmetic**](https://doi.org/10.4171/jfg/2), *arxiv.org*, 2014. 10.4171/jfg/2

[2] A. B. Gorman and C. Schulz, [**Fractal dimensions of $k$-automatic sets**](https://arxiv.org/abs/2205.02915), *arxiv.org*, 2022. 10.48550/arxiv.2205.02915

[3] G. Alkauskas and J. Steuding, [**Statistical properties of the Calkin--Wilf tree: real an p-adic distribution**](https://doi.org/10.48550/arxiv.0801.0054), 2007. 10.48550/arxiv.0801.0054

[4] J. P. Bell, [**The upper density of an automatic set is rational**](https://arxiv.org/abs/2002.07256), *arxiv.org*, 2020. 10.5802/jtnb.1135

[5] Y. Hartman, [**Large semigroups of cellular automata**](https://doi.org/10.1017/s0143385711000551), 2011. 10.1017/s0143385711000551

[6] F. Beukers, [**p-linear schemes for sequences modulo pr**](https://doi.org/10.1016/j.indag.2023.12.003), 2023. 10.1016/j.indag.2023.12.003

[7] E. Rowland and D. Zeilberger, [**A Case Study in Meta-AUTOMATION: AUTOMATIC Generation of Congruence AUTOMATA For Combinatorial Sequences**](https://arxiv.org/abs/1311.4776), *arxiv.org*, 2013. 10.1080/10236198.2013.876422

[8] E. Rowland and R. Yassawi, [**Algebraic power series and their automatic complexity modulo prime powers**](https://doi.org/10.48550/arxiv.2408.00750), 2024. 10.48550/arxiv.2408.00750

[9] **Dartmouth College**.

[10] L. Fiorot, R. Gilblas, and A. Tonolo, [**Periodic sequences, binomials modulo a prime power, and a math/music application**](https://doi.org/10.1016/j.aam.2024.102786), 2024. 10.1016/j.aam.2024.102786

[11] J. Byszewski and G. Cornelissen, [**Multiband linear cellular automata and endomorphisms of algebraic vector groups**](https://doi.org/10.48550/arxiv.2211.02866), 2022. 10.48550/arxiv.2211.02866

[12] C. P. Curry, [**Recognizing indecomposable subcontinua of surfaces from their complements**](https://doi.org/10.48550/arxiv.0806.4009), 2008. 10.48550/arxiv.0806.4009

[13] A. Lasjaunias and K. Ayadi, [**On a quartic equation and two families of hyperquadratic continued fractions in power series fields**](https://doi.org/10.48550/arxiv.1412.0388), 2014. 10.48550/arxiv.1412.0388

[14] A. Lasjaunias, [**Continued Fractions**](https://doi.org/10.48550/arxiv.1711.11276), 2017. 10.48550/arxiv.1711.11276

[15] A. D. Sokal, [**A simple algorithm for expanding a power series as a continued fraction**](https://doi.org/10.1016/j.exmath.2022.12.001), 2022. 10.1016/j.exmath.2022.12.001

[16] C. Faverjon and J. Roques, [**A purity theorem for Mahler equations**](https://doi.org/10.48550/arxiv.2512.10661), 2025. 10.48550/arxiv.2512.10661

[17] L. Mérai and A. Winterhof, [**Pseudorandom sequences derived from automatic sequences**](https://doi.org/10.48550/arxiv.2105.03086), 2021. 10.48550/arxiv.2105.03086

[18] P. Mathonet, M. Rigo, M. Stipulanti, and N. Zénaïdi, [**On digital sequences associated with Pascal's triangle**](https://doi.org/10.48550/arxiv.2201.06636), 2022. 10.48550/arxiv.2201.06636

[19] E. Rowland and R. Yassawi, [**A characterization of p-automatic sequences as columns of linear cellular automata**](https://doi.org/10.1016/j.aam.2014.10.002), *arxiv.org*, 2014. 10.1016/j.aam.2014.10.002

[20] E. Rowland and R. Yassawi, [**Automaticity and Invariant Measures of Linear Cellular Automata**](https://doi.org/10.4153/s0008414x19000488), *arxiv.org*, 2019. 10.4153/s0008414x19000488

[21] M. Kutrib and A. Malcher, [**One-dimensional pattern generation by cellular automata**](https://doi.org/10.1007/s11047-022-09887-1), 2022. 10.1007/s11047-022-09887-1

[22] J. Allouche and J. Shallit, [**Additive Properties of the Evil and Odious Numbers and Similar Sequences**](https://doi.org/10.48550/arxiv.2112.13627), 2021. 10.48550/arxiv.2112.13627

[23] J. Allouche, N. Rampersad, and J. Shallit, [**Periodicity, repetitions, and orbits of an automatic sequence**](https://doi.org/10.48550/arxiv.0808.1657), 2008. 10.48550/arxiv.0808.1657

[24] N. Rampersad and J. Shallit, [**Rudin-Shapiro Sums Via Automata Theory and Logic**](https://doi.org/10.48550/arxiv.2302.00405), 2023. 10.48550/arxiv.2302.00405

[25] J. Shallit and A. Zavyalov, [**Transduction of Automatic Sequences and Applications**](https://doi.org/10.48550/arxiv.2303.15203), 2023. 10.48550/arxiv.2303.15203

[26] N. Ollinger and J. Shallit, [**The Repetition Threshold for Rote Sequences**](https://doi.org/10.48550/arxiv.2406.17867), 2024. 10.48550/arxiv.2406.17867

[27] J.-M. Couvreur, M. Delacourt, N. Ollinger, P. Popoli, J. Shallit, and M. Stipulanti, [**Effective Computation of Generalized Abelian Complexity for Pisot Type Substitutive Sequences**](https://doi.org/10.48550/arxiv.2504.13584), 2025. 10.48550/arxiv.2504.13584

[28] W. Bosma, R. Bruin, R. Fokkink, J. Grube, A. Reuijl, and T. Tromp, [**Using Walnut to solve problems from the OEIS**](https://doi.org/10.48550/arxiv.2503.04122), 2025. 10.48550/arxiv.2503.04122

[29] R. Burns, [**Synchronisation of running sums of automatic sequences**](https://doi.org/10.48550/arxiv.2405.17536), 2024. 10.48550/arxiv.2405.17536

[30] R. Oei, D. Ma, C. Schulz, and P. Hieronymi, [**Pecan: An Automated Theorem Prover for Automatic Sequences using Büchi Automata**](https://doi.org/10.48550/arxiv.2102.01727), 2021. 10.48550/arxiv.2102.01727

[31] F. Silváši and M. Tomášek, [**EXTENDING LEAN CELLULAR AUTOMATA FRAMEWORK – BOUNDARY CONDITIONS AND PROPERTIES OF CANONICAL FORMS**](https://doi.org/10.15546/aeei-2020-0005), 2020. 10.15546/aeei-2020-0005

[32] K. LAU, J. U. N. J. LUO, and H. U. I. RAO, [**Topological structure of fractal squares**](https://doi.org/10.1017/s0305004112000692), 2013. 10.1017/s0305004112000692

[33] D. Drozdov and A. Tetenov, [**On the classification of fractal square dendrites**](https://doi.org/10.48550/arxiv.2306.10842), 2023. 10.48550/arxiv.2306.10842

[34] J. Luo, H. Rao, and Y. Xiong, [**Every component of a fractal square is a Peano continuum**](https://doi.org/10.48550/arxiv.1803.09101), 2018. 10.48550/arxiv.1803.09101

[35] J.-C. Xiao, [**Fractal squares with finitely many connected components \***](https://doi.org/10.1088/1361-6544/abd611), 2021. 10.1088/1361-6544/abd611

[36] C. Bandt and D. Mekhontsev, [**New relatives of the Sierpinski gasket**](https://doi.org/10.48550/arxiv.1801.08325), 2018. 10.48550/arxiv.1801.08325

[37] Z. Liang, J. J. Miao, and H.-J. Ruan, [**Gap sequences and Topological properties of Bedford-McMullen sets**](https://doi.org/10.48550/arxiv.2003.08262), 2020. 10.48550/arxiv.2003.08262

[38] J. Luo and H. Rao, [**A Survey on the Topology of Fractal Squares**](https://openalex.org/W6979298828), 2025.

[39] G. R. Conner, C. Kent, J. Luo, and Y. Yang, [**A Classification of Fractal Squares**](https://openalex.org/W7119235723), 2026.

[40] W. C. Abram and J. C. Lagarias, [**Path sets in one-sided symbolic dynamics**](https://doi.org/10.1016/j.aam.2013.12.005), 2014. 10.1016/j.aam.2013.12.005

[41] W. C. Abram and J. C. Lagarias, [**Intersections of multiplicative translates of 3-adic Cantor sets**](https://doi.org/10.4171/jfg/11), 2015. 10.4171/jfg/11

[42] J. Gütschow, V. Nesme, and R. F. Werner, [**The fractal structure of cellular automata on abelian groups**](https://doi.org/10.46298/dmtcs.2759), *arxiv.org*, 2010. 10.46298/dmtcs.2759

[43] V. Nesme, [**Automaticity of spacetime diagrams generated by cellular automata on commutative monoids**](https://arxiv.org/abs/2207.13062), *arxiv.org*, 2022. 10.48550/arxiv.2207.13062

[44] D. Berenstein and B. Kent, [**Non-trivial Lyapunov spectrum from fractal quantum cellular automata**](https://doi.org/10.48550/arxiv.2107.12191), 2021. 10.48550/arxiv.2107.12191

[45] H. Akin, [**Some Ergodic Properties of Invertible Cellular Automata**](https://arxiv.org/abs/0902.3762), *arxiv.org*, 2009. 10.48550/arxiv.0902.3762

[46] H. Akın and C.-H. Chang, [**The Entropy and Reversibility of Cellular Automata on Cayley Tree**](https://doi.org/10.1142/s0218127420500613), 2020. 10.1142/s0218127420500613

[47] P. Tisseur, [**Density of periodic points, invariant measures and almost equicontinuous points of cellular automata**](https://doi.org/10.1016/j.aam.2008.08.001), 2009. 10.1016/j.aam.2008.08.001

[48] J. Henningsen and A. Straub, [**Generalized Lucas congruences and linear $p$-schemes**](https://doi.org/10.48550/arxiv.2111.08641), 2021. 10.48550/arxiv.2111.08641

[49] A. Straub, [**On congruence schemes for constant terms and their applications**](https://doi.org/10.48550/arxiv.2205.09902), *arxiv.org*, 2022. 10.48550/arxiv.2205.09902

[50] F. Beukers, [**$p$-Linear schemes for sequences modulo $p^r$**](https://arxiv.org/abs/2211.15240), *arxiv.org*, 2022. 10.48550/arxiv.2211.15240

[51] E. Charlier, A. Lacroix, and N. Rampersad, [**Multi-dimensional sets recognizable in all abstract numeration systems**](https://arxiv.org/abs/1010.5391), *arxiv.org*, 2010. 10.48550/arxiv.1010.5391

[52] S. Albayrak and J. Bell, [**Quantitative estimates for the size of an intersection of sparse automatic sets**](https://arxiv.org/abs/2304.09223), *arxiv.org*, 2023. 10.48550/arxiv.2304.09223

[53] J. Brusten, [**On the sets of real vectors recognized by finite automata in multiple bases**](https://openalex.org/W7062181407), 2011.

[54] P. C. Bell, I. Potapov, and P. Semukhin, [**On the mortality problem: From multiplicative matrix equations to linear recurrence sequences and beyond**](https://doi.org/10.1016/j.ic.2021.104736), 2021. 10.1016/j.ic.2021.104736

[55] P. C. Bell, [**Computational Problems in Matrix Semigroups**](https://doi.org/10.17638/03174483), 2007. 10.17638/03174483

[56] C. Heckman, [**The $2\times2$ Matrix Mortality Problem and Invertible Matrices**](https://doi.org/10.48550/arxiv.1912.09991), 2019. 10.48550/arxiv.1912.09991

[57] Ö. Salehi and A. C. C. Say, [**Extended finite automata and decision problems for matrix semigroups**](https://doi.org/10.48550/arxiv.1807.05516), 2018. 10.48550/arxiv.1807.05516

[58] A. Ryzhikov, [**On shortest products for nonnegative matrix mortality**](https://doi.org/10.48550/arxiv.2405.19622), 2024. 10.48550/arxiv.2405.19622

[59] A. N. Trahtman, [**Matrix approach to synchronizing automata**](https://doi.org/10.48550/arxiv.1904.07694), 2019. 10.48550/arxiv.1904.07694

[60] A. N. Trahtman, [**Row monomial matrices and Černy conjecture, short proof**](https://doi.org/10.48550/arxiv.2203.14822), 2022. 10.48550/arxiv.2203.14822

[61] E. Smirnov, [**Friezes and continued fractions**](https://doi.org/10.48550/arxiv.2508.17074), 2025. 10.48550/arxiv.2508.17074

[62] S. Ko and I. Potapov, [**Matrix Semigroup Freeness Problems in $\mathrm{SL}(2,\mathbb{Z})$**](https://doi.org/10.48550/arxiv.1610.09834), 2016. 10.48550/arxiv.1610.09834

[63] S. Gangloff and M. Sablik, [**Quantified block gluing, aperiodicity and entropy of multidimensional SFT**](https://doi.org/10.48550/arxiv.1706.01627), 2017. 10.48550/arxiv.1706.01627

[64] V. Salo, [**Avoshifts, Unishifts and Nondeterministic Cellular Automata**](https://doi.org/10.48550/arxiv.2504.11071), 2025. 10.48550/arxiv.2504.11071

[65] V. Salo and I. Törmä, [**A Three-Dimensional SFT with Sparse Columns**](https://doi.org/10.48550/arxiv.2512.10499), 2025. 10.48550/arxiv.2512.10499

[66] P. Béaur and J. Kari, [**Decidability in Group Shifts and Group Cellular Automata**](https://doi.org/10.4230/lipics.mfcs.2020.12), 2020. 10.4230/lipics.mfcs.2020.12

[67] P. Béaur and J. Kari, [**Effective Projections on Group Shifts to Decide Properties of Group Cellular Automata**](https://arxiv.org/abs/2301.11133), *arxiv.org*, 2023. 10.48550/arxiv.2301.11133

[68] A. Kaszanyitzky, [**The GraftalLace Cellular Automaton**](https://doi.org/10.48550/arxiv.1805.11532), 2018. 10.48550/arxiv.1805.11532

[69] X. Fan, [**Application of One-dimensional Cellular Automata in Designing Fractal Pattern**](https://openalex.org/W4391418947), 2014.

[70] N. P. Frank, S. B. G. Webster, and M. F. Whittaker, [**Fractal dual substitution tilings**](https://doi.org/10.4171/jfg/37), 2016. 10.4171/jfg/37

[71] M. F. Barnsley and A. Vince, [**Self-similar tilings of fractal blow-ups**](https://doi.org/10.1090/conm/731/14672), 2019. 10.1090/conm/731/14672

[72] L. Fiorot, R. Gilblas, and A. Tonolo, [**Modular binomials with an application to periodic sequences**](https://arxiv.org/abs/2307.02366), *arxiv.org*, 2023. 10.48550/arxiv.2307.02366

[73] A. Laugier and M. P. Saikia, [**Periodic Sequences modulo $m$**](https://doi.org/10.48550/arxiv.1209.2371), 2012. 10.48550/arxiv.1209.2371

[74] A. Lasjaunias, [**A short history of some recent research on continued fractions in function fields**](https://doi.org/10.48550/arxiv.1704.08959), 2017. 10.48550/arxiv.1704.08959

[75] B. Adamczewski and C. Faverjon, [**Mahler's method in several variables and finite automata**](https://doi.org/10.48550/arxiv.2012.08283), 2020. 10.48550/arxiv.2012.08283

[76] B. Adamczewski and C. Faverjon, [**Mahler's method in several variables I: The theory of regular singular systems**](https://doi.org/10.48550/arxiv.1809.04823), 2018. 10.48550/arxiv.1809.04823
