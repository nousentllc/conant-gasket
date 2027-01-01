# Lit Review Thread

## USER (1:11AM, 12/31/26)

Locate published definitions and prior proofs of the Conant gasket theorem

## CO-SCIENTIST (1:12AM, 12/31/26)

*[Read literature-review workflow]*

*[Discovered available capabilities]*

*[Listed directory: ~/workspace]*

*[Got Project Summary]*

Locating published definitions, formal statements, and prior proofs of the Conant gasket theorem, along with related no-bubble or topological-gasket results in the mathematics literature.

## USER (1:12AM, 12/31/26)

Locate published definitions and prior proofs of the Conant gasket theorem
Literature Search arXiv Deep Review Literature Review

## CO-SCIENTIST (1:15AM, 12/31/26)

Initial literature searches returned no published definitions or proofs naming the Conant gasket theorem, surfacing only general fractal-gasket and abelian cellular-automaton studies.  [Liangyi Huang et al., 2021] [Johannes Gütschow et al., 2010] Broadening queries to author-attributed variants of Conant's gasket and checking the project materials for provenance leads and arXiv records.

*[Read literature-search-arxiv workflow]*

*[Ran unzip]*

*[Searched literature: "Conant's gasket"]*

*[Searched literature: "James Conant gasket"]*

*[Searched literature: "Conant fractal grid coloring"]*

*[Searched literature: "Conant gasket Bridges mathe..."]*

*[Ran mkdir]*

*[Searched literature: "Reasoning about the Conant ..."]*

*[Searched literature: "A328078 Conant gasket Sloane"]*

*[Searched literature: "Conant gasket Gathering for..."]*

Broader literature queries returned no journal articles matching Conant's gasket, while project records identify key references including M. Douglas McIlroy's Dartmouth technical report, N. J. A. Sloane's notes, OEIS sequence A328078, and a Gathering 4 Gardner presentation. Searching arXiv and literature indices for McIlroy, Sloane, and A328078 while inspecting the primary reference materials in the project archive.

 Agent would like to pull from Literature Search arXiv that has specific terms and licenses. You can view it [here](https://arxiv.org/help/license) . Please make sure you understand the license when using this.

Allow (This conversation)

## CO-SCIENTIST (1:25AM, 12/31/26)

*[Executed command]*

Searches across arXiv and indexed mathematical literature returned zero publications on Conant's gasket, sequence A328078, or M. Douglas McIlroy's 16-page report. Examining the archived OEIS A328078 record, N. J. A. Sloane's notes, Conant's Gathering 4 Gardner transcript, and McIlroy's technical report to extract published definitions and prior proofs, while preparing a targeted check for additional unindexed reports or preprints.

*[Explored 5 files]*

*[Read pdf-reader workflow]*

*[Discovered available capabilities]*

Archived records trace the Conant gasket to Jim Conant's 2019 Bridges posting and 2026 Gathering 4 Gardner talk, N. J. A. Sloane's OEIS A328078 entry and 2020 lattice formulation, and M. Douglas McIlroy's 2023 Dartmouth technical report TR2023-1003, with unverified leads to Art Terlep's generalization and a region-count proof. Extracting formal definitions and proofs from McIlroy's report, checking arXiv for the companion OEIS sequence identifiers, and searching external repositories for any published papers, proceedings, or recent proofs.

*[Ran mkdir]*

*[Searched Google: ""Conant gasket" OR "Conant'..."]*

*[Explored 2 files]*

M. Douglas McIlroy's 2023 Dartmouth report TR2023-1003 notes no known peer-reviewed literature on the Conant gasket and develops an algebraic mod-2 recurrence alongside proofs of Sloane's transpose-and-stretch conjecture and a slabwise periodicity theorem, while arXiv searches across companion OEIS sequences A328079–A337780 and author queries returned zero matching preprints.  [Dartmouth] Reading the remainder of McIlroy's report to inventory all proved theorems and open conjectures, and checking OEIS, Gathering 4 Gardner abstracts, and mathematical repositories for Art Terlep's generalization and any recent proofs.

*[Ran sed]*

*[Explored 3 files]*

*[Searched Google: ""Art Terlep" Conant OR gask..."]*

M. Douglas McIlroy's full TR2023-1003 report proves Sloane's transpose-and-stretch identities, a functional square-root operator factorization, slabwise periodicity of periods $2^{n+1}$ and $2^{n+2}$, and the A330569 ruler-tick heights, while leaving open a region-count formula, binary-digit formulas for segments, and infinitude of facet families;  [Dartmouth] external forum and repository searches returned no additional proofs. Checking companion OEIS sequences for post-2023 updates, probing for Art Terlep's 2026 generalization and the reported GitHub region-count proof, and grounding the referenced general theorems on $p$-automatic sets and graph-directed constructions.

*[Searched Google: "site:oeis.org "A328080" OR ..."]*

*[Searched literature: "Bruyere Hansel Michaux Vill..."]*

*[Searched literature: "Mauldin Williams graph dire..."]*

*[Searched literature: "multidimensional k-automati..."]*

Re-verifying the primary Conant gasket records (Conant, Fathauer, Sloane, and McIlroy) alongside adjacent published results on linear cellular automata over finite fields, $p$-automatic sequences, and graph-directed fractal dimension.

*[Discovered available capabilities]*

*[Searched literature: "Rowland Yassawi characteriz..."]*

*[Searched literature: "Gutschow Nesme Werner fract..."]*

*[Searched literature: "Byszewski Cornelissen multi..."]*

*[Searched literature: "Abram Lagarias p-adic path ..."]*

*[Searched literature: "Bruyere Hansel Michaux Vill..."]*

*[Explored 4 files]*

*[Ran Python script]*

Command Line Input:

```
$ python3 <<'PY'
import json, os, subprocess, glob

scratch = "~/workspace/.scratch/219a88b9-2cba-4889-a1c6-d81f88be0b89"
pdf_src = os.path.join(scratch, "pkg/conant-gasket-package/4-sources/mcilroy/reasoning-about-the-conant-gasket-TR2023-1003.pdf")
txt_dst = os.path.join(scratch, "mcilroy_full.txt")

if not os.path.exists(txt_dst):
    subprocess.run(["pdftotext", "-layout", pdf_src, txt_dst], check=True)

with open(txt_dst) as f:
    lines = f.readlines()
print(f"McIlroy text lines: {len(lines)}")

# Check arXiv JSON summaries
for p in sorted(glob.glob(os.path.join(scratch, "arxiv_*.json"))):
    with open(p) as f:
        data = json.load(f)
    if isinstance(data, dict):
        res = data.get("results", data.get("papers", []))
        q = data.get("query", os.path.basename(p))
        print(f"{os.path.basename(p)}: query={q!r}, count={len(res)}")
        if len(res) > 0:
            for r in res[:5]:
                print("   ", r.get("id", r.get("arxiv_id")), r.get("authors", [])[:2], r.get("title", "")[:60])
    elif isinstance(data, list):
        print(f"{os.path.basename(p)}: list count={len(data)}")
PY
```

Command Line Output:

```
McIlroy text lines: 733
arxiv_authors.json: query='arxiv_authors.json', count=15
    1701.02607v3 ['C. McIlroy', 'C. Barbieri'] Doubly magic nuclei from Lattice QCD forces at $M_{PS}=$469
    1711.04698v1 ['Carlo Barbieri', 'Francesco Raimondi'] Recent Applications of Self-Consistent Green's Function Theo
    1703.09295v1 ['Claire McIlroy', 'Peter Olmsted'] Disentanglement Effects on the Welding Behaviour of Polymer
    1611.01522v2 ['Claire McIlroy', 'Peter D. Olmsted'] Deformation of an Amorphous Polymer during the Fused-Filamen
    2503.23483v1 ['Katrina Brown', 'Reid McIlroy'] Order Independence With Finetuning
arxiv_oeis.json: query='arxiv_oeis.json', count=0
arxiv_q1.json: query='arxiv_q1.json', count=0
arxiv_q2.json: query='arxiv_q2.json', count=0
arxiv_q3.json: query='arxiv_q3.json', count=0
arxiv_q4.json: query='arxiv_q4.json', count=0
```

Checking McIlroy's technical report text, Conant's G4G16 transcript, local unpublished drafts, and public web indexes for grey-literature records and unverified leads.

*[Explored 4 files]*

*[Searched Google: ""Reasoning about the Conant..."]*

#### Verdict  [dictionary.cambridge.org]

**Verified (within searched databases):** No peer-reviewed journal publication and no arXiv preprint exists on the Conant gasket or on any theorem called "the Conant gasket theorem." An arXiv search was executed across `"Conant gasket"`, `"Conant's gasket"`, `A328078`, companion OEIS identifiers (`A328079`–`A337780`), `McIlroy`, and `Terlep` queries and returned **0** matching preprints (the 15 `au:McIlroy` records returned are by unrelated authors).  [OEIS] Project literature tracking currently lists 0 works in *Added to project* and 5 works in *Needs review*, none of which is a peer-reviewed Conant gasket paper.

**Sourced:** The sole substantial public mathematical exposition with formal proofs is M. Douglas McIlroy's unrefereed institutional technical report, *Reasoning about the Conant Gasket* (Dartmouth College Computer Science Technical Report TR2023-1003, 2023)  [Dartmouth], which explicitly states on p.  [Dartmouth] 1: *"I am not aware of any pertinent peer-reviewed literature."* All other located public works are grey literature (OEIS entries, preliminary notes, conference talks, and code).

**Unverified / Blocking novelty claims:** Three grey-literature items referenced in the project archive (conant-gasket-package.zip) could not be retrieved: Jim Conant's October 5, 2019 Facebook post, Jim Conant's 2026 LinkedIn post describing Art Terlep's generalization, and GitHub issue [https://github.com/lefttosolve2/open-math-agents/issues/293822](https://github.com/lefttosolve2/open-math-agents/issues/293822) (reported there as a region-count proof). Because these three items were not read, absolute novelty of the $(b,m)$ generalization or region-count results cannot be certified.

---

#### 1. Disambiguation of "the Conant Gasket Theorem"

No public work uses the phrase *"the Conant gasket theorem."* Across the grey literature and the unpublished local drafts (co-scientist-brief.md and conant-gasket-package.zip), four distinct statements appear:  [OEIS]

| Claim / Theorem Cluster | Scope | Primary Origin | Proof Status |
|---|---|---|---|
| **1. Structural properties** (transpose-and-stretch, slabwise periodicity, ruler ticks) | $b=m=2$  [Dartmouth] | Conjectured by Sloane & Fathauer/Sigrist (OEIS A328078, 2019)  [OEIS]; proved by McIlroy (2023, TR2023-1003)  [Dartmouth] | **Sourced & Verified** (with minor proof defects detailed in §3)  [Dartmouth] |
| **2. Region-count recurrence & g.f.** (OEIS A328078 / A328080) | $b=m=2$  [OEIS] | Conjectured by Colin Barker (Oct 15, 2019); checked to 40 terms by Sloane (Sep 8, 2020)  [OEIS] | **Conjectural** in OEIS & McIlroy (2023); claimed GitHub proof (`open-math-agents` #293822) is **Unverified**  [Dartmouth] |
| **3. Bubble persistence** (existence of permanently uncrossed dyadic squares, area $1$, Hausdorff dimension $\log_2 \lambda$) | $b=m=2$ | Posed as an open problem by Jim Conant (G4G16 talk, Feb 2026)  [YouTube] | **No published proof**; proved only in unpublished local draft (`conant_bubbles.tex`, Dec 30, 2026) & Lean 4.15 file inside conant-gasket-package.zip |
| **4. $(b,m)$ No-bubble theorem** ($\ell \mid m,\ \ell \nmid b \implies$ no bubbles from blank page; $\ell \nmid b(b-1) \implies$ none from any nonzero-mod-$\ell$ top-edge doodle) | General $b \ge 2$, $m \ge 2$ | Unpublished local drafts (co-scientist-brief.md; `conant_classification.tex`, Theorem 2, Dec 30, 2026) | **No published proof located**; Terlep's 2026 generalization is **Unverified** |

---

#### 2. Published and Archived Definitions

##### Definition A — Geometric "Basket-Weave" Dissection ($b=m=2$)

- **Sourced** from OEIS Foundation (2019/2023, Sequence A328078, [https://oeis.org/A328078](https://oeis.org/A328078), based on Robert Fathauer's Oct 2019 email relaying Jim Conant's Oct 5, 2019 Facebook post; named *"Conant Gasket"* by N. J. A. Sloane on Oct 29, 2019)  [OEIS], N. J. A. Sloane (Aug 23, 2020, *Notes on the Conant Gasket, the Conant Lattice, and Associated Sequences*, [https://oeis.org/A328078/a328078_2.txt](https://oeis.org/A328078/a328078_2.txt), archived in conant-gasket-package.zip), and Jim Conant (Feb 2026, *A Fractal Gasket Construction*, G4G16 talk, YouTube [https://www.youtube.com/watch?v=vzsd8LW6y9Q](https://www.youtube.com/watch?v=vzsd8LW6y9Q), published Oct 14, 2026)  [YouTube]:  [OEIS]

   1. Start with a unit square.  [OEIS]
   2. Draw a vertical bisector from bottom to top.  [OEIS]
   3. Draw a horizontal bisector from left to right, stopping at the vertical line.  [OEIS]
   4. Draw vertical rays from the bottom edge at midpoints of remaining intervals ($1/4, 3/4, \dots$), starting pen-down and toggling pen off/on at each existing perpendicular segment.  [OEIS]
   5. Draw horizontal rays from the left edge at midpoints of remaining intervals, starting pen-down and toggling at each existing perpendicular segment.  [OEIS] Repeat steps 4–5.
- **Verified orientation discrepancy:** OEIS A328078, Conant's Oct 12, 2019 Mathematica implementation in A328078, Sloane (2020), and McIlroy (2023) place the origin $(0,0)$ at the **bottom-left** and shoot verticals bottom-to-top.  [OEIS] Conant's Feb 2026 G4G16 talk (*"two new rays shooting down"*) and the local drafts (co-scientist-brief.md, `conant_bubbles.tex`, `conant_classification.tex`) place $(0,0)$ at the **top-left** with $y$ increasing downward. Under the reflection $y \mapsto 1-y$, the two definitions are strictly isomorphic (**Verified**).

##### Definition B — Algebraic Mod-2 Lattice Recurrence ($b=m=2$)

- **Sourced** from M. Douglas McIlroy (email to Sloane, Feb 6, 2020, reproduced in Sloane, Aug 23, 2020; formalized in McIlroy, 2023, TR2023-1003, Sec. 1, eqs. (1)–(9), [https://digitalcommons.dartmouth.edu/cs_tr/385/](https://digitalcommons.dartmouth.edu/cs_tr/385/))  [Dartmouth] [Dartmouth]:  [Dartmouth]
   On $\mathbb{Z}_{\ge 0}^2$ (even generations $G_n$ magnified by $2^n$ and nested at the origin to form the limit $G = \bigcup_{n \ge 0} G_n$), with `/` denoting integer floor division and sums taken modulo $2$, define $v(i,j), h(i,j) \in \{0,1\}$ as indicator functions for the unit vertical segment $(i,j)\to(i,j+1)$ and horizontal segment $(i,j)\to(i+1,j)$, with initial condition $v(0,0) = h(0,0) = 1$:  [Dartmouth]

   $$v(i,j) = \begin{cases} v(i/2, j/2) & (i\text{ even}), \\ \sum_{k=0}^{j/2} h(i, 2k) \pmod 2 & (i\text{ odd}), \end{cases} \qquad h(i,j) = \begin{cases} h(i/2, j/2) & (j\text{ even}), \\ \sum_{k=0}^{i} v(k, j) \pmod 2 & (j\text{ odd}). \end{cases}$$

   McIlroy rewrites the odd cases inductively (eqs. (5)–(9)) as $v(i,j) = v(i, j-2) + h(i/2, j/2)$ ($i$ odd) and $h(i,j) = h(i-1, j) + v(i,j)$ ($j$ odd) with $v(i,-2)=v(i,-1)=h(-1,j)=0$.
- **Verified equivalence with Sloane (2020):** Sloane's Aug 23, 2020 notes replace $h(i, 2k)$ with $h((i-1)/2, k)$ for odd $i$ and state explicit base cases $i=0 \text{ or } j=0 \implies v=h=1$ and $(1,1) \implies (v,h)=(1,0)$. Because $h(2r+1, 2k) = h(r, k)$ by McIlroy's eq. (3), the two definitions generate the exact same binary arrays on $\mathbb{Z}_{\ge 0}^2$. Sloane (2020) also defines the *Odd Conant Lattice* $(V,H)$ for odd generations $G_{2k+1}$, and McIlroy (2023, Sec. 3.1) factors the step operator as $C = M;W_v;W_h = (T;S_v;W_h)^2 = Q^2$ so that Conant's $k$-th generation is $(Q^k; T^k)(G_0)$.  [Dartmouth]

##### Definition C — Multi-Colour / Multi-Subdivision $(b,m)$ Generalization

- **Verified absent** from OEIS A328078, Sloane (2020), and McIlroy (2023).  [OEIS]
- **Unverified lead:** `conant_classification.tex` (p. 1) and `SOURCES.md` in conant-gasket-package.zip note that Art Terlep suggested labelling lines by other groups in 2026 (reported in an inaccessible LinkedIn post by Jim Conant). Neither Terlep's exact definition nor any theorem by Terlep was retrieved.

---

#### 3. Line-by-Line Referee Audit of Prior Proofs in McIlroy (2023, TR2023-1003)  [Dartmouth]

All page, equation, and line references below are verified directly against the complete text of M. Douglas McIlroy (2023), *Reasoning about the Conant Gasket*, TR2023-1003 ([https://digitalcommons.dartmouth.edu/cgi/viewcontent.cgi?article=1392&context=cs_tr](https://digitalcommons.dartmouth.edu/cgi/viewcontent.cgi?article=1392&context=cs_tr)).  [Dartmouth] [Dartmouth]

1. **Section 1 (Well-definedness of $G$ and eqs. (1)–(9)):**

   - **Verified correct:** Given $v(0,0)=h(0,0)=1$, eqs. (1)–(4) uniquely determine $v(i,j)$ and $h(i,j)$ on $\mathbb{Z}_{\ge 0}^2$ by strong induction on $i+j$.
   - *Minor typo (p. 2):* A horizontal segment between $(i,j)$ and $(i+1,j)$ is said to *"encounter vertical $j+1$"* (should be vertical $i+1$).  [Dartmouth]
2. **Section 2 (Boundary lines, pairing, outer edges of $G_n$, $v(i,2)$; eqs. (10)–(19)):**

   - **Verified correct** for all formulas: $v(0,j)=h(i,0)=v(i,0)=h(0,j)=v(i,1)=1$; $v(i,2j)=v(i,2j+1)$;  [Dartmouth] $h(2i,2j)=h(2i+1,2j)$;  [Dartmouth] $h(i,2^n)=\operatorname{bit}(n,i)+1$;  [Dartmouth] $v(2^n,j)=\operatorname{bit}(n+1,j)+1$;  [Dartmouth] and $v(i,2)=0 \iff i \equiv 1 \pmod 4$.
   - *Minor citation typos (p. 5):* In the derivation of (17), the first equality cites `(1)` instead of `(3)`. In (18), the step $h(1,2k)=h(0,k)$ uses `(3)` without citing it.
3. **Section 3 (Transpose-and-Stretch; eqs. (20)–(21), proving Sloane's Oct 14, 2019 OEIS conjecture):**  [OEIS]

   - Statements: $v(i,j)=h(j,2i)$ (20) and $h(i,j)=v(j,2i)=v(j,2i+1)$ (21).
   - **Verified correct, with two minor omissions/typos:**

      - *Base cases (p. 5):* Cites only (10)–(11) for $i=0$ or $j=0$; (12)–(13) are also required (e.g., $v(i,0)=1=h(0,2i)$).
      - *Upper-limit typo (p. 6):* In the odd-$i'$ reduction of (20), the first sum $\sum_{k=0}^{j'} h(i',2k)$ prints upper limit $j'$ instead of $j'/2$.
      - *Unstated intra-level dependency in the omitted proof of (21):* McIlroy writes *"(21) may be proved similarly by case analysis on $j'$."* For odd $j'$, $h(i',j') = \sum_{k=0}^{i'} v(k,j')$ and $v(j',2i') = \sum_{k=0}^{i'} h(j',2k)$; the $k=i'$ summand requires (20) at the *same* point $(i',j')$, not strictly smaller $(i,j)$. The induction remains non-circular **provided** (20) is proved first at $(i',j')$ and then used to establish (21) at $(i',j')$.
4. **Section 4 (Periodicity Theorem & Corollary; eqs. (24)–(28)):**

   - Statement: In slab $S_n = \{(i,j): 0 \le j \le 2^n\}$, $v(i,j)$ and $h(i,j)$ have exact horizontal period $2^{n+1}$ in $i$  [Dartmouth];  [Dartmouth] by Section 3, a vertical slab of width $2^n$ has exact vertical period $2^{n+2}$ in $j$.
   - **Core theorem is Verified TRUE and the mutual-induction architecture is sound**, using blocks $B_n = [0, 2^{n+1}-1] \times (2^{n-1}, 2^n]$. Table 1 ($B_2$: $v(i,3)$ sum $6$, odd-$i$ sum $2$; $v(i,4)$ sum $5$, odd-$i$ sum $2$) was independently verified against eqs. (1)–(19).  [Dartmouth]
   - **Four written defects / gaps found in Section 4:**

      1. *Wrong upper sum limit in eq. (28) (p. 9):* The Horizontal-bar lemma states $\sum_{i=0}^{2^n - 1} h(i,j) = 0$ on $B_n$, whereas $B_n$ has width $2^{n+1}$ (McIlroy's own proof five lines below sums $i=0$ to $2^{n+1}-1$).
      2. *Index mismatch in the odd-vertical induction step (p. 9):* The displayed proof for $B_{n+1}$ (which has $2^{n+1}$ odd verticals) writes upper limit $2^n - 1$ instead of $2^{n+1}-1$ (an off-by-one shift in $n$ matching the error in eq. (28)). Fixing the upper index to $2^{n+1}-1$ makes the step valid for even $j \in (2^n, 2^{n+1}]$ because $j/2 \in B_n$.  [Dartmouth]
      3. *Overly narrow case in the even-$j$ horizontal-bar step (p. 9):* The text states *"Doubling of even horizontal $j$ in $B_n$ to make horizontal $2j$ produces an even number of pairs..."*.  [Dartmouth] This omits even horizontals $2j \in B_{n+1}$ arising from **odd** $j \in B_n$ (e.g., $j=6 \in B_3$ from $j=3 \in B_2$).  [Dartmouth] The argument works cleanly once "even horizontal $j$" is replaced by "any horizontal $j$ in $B_n$" via the full Horizontal-bar lemma on $B_n$.
      4. *Missing base case for the Horizontal-bar lemma on $B_2$ ($j=4$):* Table 1 tabulates only $v(i,j)$ (despite its caption mentioning $h(i,j)$).  [Dartmouth] The odd row $j=3$ follows from $v(i,3)$ in Table 1 via eq. (4), while the even row $j=4$ requires checking $h(i,4) = \operatorname{bit}(2,i)+1$ (from eq. (17)), which has 4 bars (2 even-odd pairs) on $0 \le i < 8$.  [Dartmouth]

      - *Minor prose defect (p. 8):* Vertical-bar lemma reads *"where $n > 1$ is even"* (missing comma after $n > 1$; the parity claim applies to the bar counts, not to $n$).
5. **Section 5 (Ruler Ticks along bottom edge, proving Fathauer–Sigrist/Sloane conjecture for OEIS A330569):**

   - Statement: Tick height preceding odd vertical is $1$;  [Dartmouth] preceding positive even vertical $2i$ is $2^{v_2(i)} + 1$.  [Dartmouth]
   - **Theorem is Verified TRUE, but the written proof has two unstated steps (pp. 9–10):**

      1. *Even-horizontal gaps are unproved in Section 4:* Page 10 asserts *"In Section [4] it was shown that the final segment on every horizontal in block $B_n$ is a gap."* Section 4 proved $h(2^{n+1}-1, j) = 0$ only for **odd** $j$ (via eq. (6), which holds only for odd $j$). For even $j = 2^a u$ ($u$ odd, $1 \le j \le 2^n$), one must additionally apply eq.  [Dartmouth] (3) $a$ times to get $h(2^{n+1}-1, 2^a u) = h(2^{n+1-a}-1, u) = 0$.
      2. *Translating the top cap to general $2i = (2t+1)2^{n+1}$:* The cap $h(2^{n+1}-1, 2^n+1) = 1$ lies at height $2^n + 1$, which is outside $S_n$ (period $2^{n+1}$) and inside $S_{n+1}$ (period $2^{n+2}$).  [Dartmouth] Translating it to every odd multiple $(2t+1)2^{n+1}$ requires $S_{n+1}$ periodicity together with the congruence $(2t+1)2^{n+1} - 1 \equiv 2^{n+1} - 1 \pmod{2^{n+2}}$;  [Dartmouth] McIlroy omits this step (as well as the trivial check for odd verticals $2m+1$ from (11), (12), (17)).  [Dartmouth]
6. **Sections 6–8 (Empirical Observations and Explicitly Open Problems):**

   - **Section 6 (Facet shapes & families):** **Unproved / Empirical only** (surveyed exhaustively through $G_{15}$ to 9 shape classes in eq. (29)). McIlroy explicitly leaves completeness of the shape classes and whether all facet families are infinite as open problems in Section 8. In particular, **McIlroy does not prove bubble persistence** (nor does he state a finite-state automaton or binary-digit closed form for $v, h$, which he lists as an open desideratum in Section 8).
   - **Section 7–7.1 (Symmetry & color-symmetry trains):** Infinite vertical-axis symmetry for Train 1 is sketched via ruler-tick synchronization; McIlroy explicitly states he does not know why the remaining symmetry trains preserve parity (p. 13). In Section 7.1, the base central symmetry eq. (30), $h(6\cdot 2^m - 1, j) = h(6\cdot 2^m, 2^{m+3}-j)$, is asserted without proof.

---

#### 4. Adjacent Published Theorems (Does Known Theory Yield the No-Bubble Theorem Directly?)

To evaluate Question 5 of co-scientist-brief.md, published literature on automatic sequences, linear cellular automata over finite fields/abelian groups, and graph-directed fractals was examined:  [Jakub Byszewski & Gunther Cornelissen, 2022]

- **Linear cellular automata & $p$-automaticity:**

   - Gütschow, J., Nesme, V., & Werner, R. F. (2010), *The fractal structure of cellular automata on abelian groups*, [https://doi.org/10.46298/dmtcs.2759](https://doi.org/10.46298/dmtcs.2759)  [Johannes Gütschow et al., 2010]: proves that every 1D linear CA over a finite abelian group decomposes into prime-power components $\mathbb{Z}_{p^k}^d$ whose spacetime diagrams converge to self-similar matrix substitution patterns at scales $p^{mn}$.  [Johannes Gütschow et al., 2010]
   - Rowland, E., & Yassawi, R. (2014), *A characterization of $p$-automatic sequences as columns of linear cellular automata*, [https://doi.org/10.1016/j.aam.2014.10.002](https://doi.org/10.1016/j.aam.2014.10.002)  [Eric Rowland & Reem Yassawi, 2014], and Rowland, E., & Yassawi, R. (2019), *Automaticity and Invariant Measures of Linear Cellular Automata*, [https://doi.org/10.4153/s0008414x19000488](https://doi.org/10.4153/s0008414x19000488)  [Eric Rowland & Reem Yassawi, 2019]: prove that spacetime diagrams of 1D linear CAs over $\mathbb{F}_p$ with $(-p)$-automatic initial data are $[-p,p]$-automatic (finite $[p,p]$-kernel, algebraic generating function) and give decidability for horizontal $M$-power-freeness.  [Eric Rowland & Reem Yassawi, 2014]
   - Byszewski, J., & Cornelissen, G. (2022), *Multiband linear cellular automata and endomorphisms of algebraic vector groups*, [https://doi.org/10.48550/arxiv.2211.02866](https://doi.org/10.48550/arxiv.2211.02866) (arXiv:2211.02866)  [Jakub Byszewski & Gunther Cornelissen, 2022]: identifies 1D multiband linear CAs over $\mathbb{F}_p^r$ with endomorphisms of $\mathbb{G}_a^r$ over $\mathbb{F}_p[\phi]$ and proves nilpotency equivalences.  [Jakub Byszewski & Gunther Cornelissen, 2022]
- **First-order decidability & $p$-adic / graph-directed fractals:**  [William C. Abram & Jeffrey C. Lagarias, 2014]

   - Bruyère, V., Hansel, G., Michaux, C., & Villemaire, R. (1994) (*Sourced secondarily* via Finkel & Leroux, 2005, [https://doi.org/10.1016/j.ipl.2005.04.004](https://doi.org/10.1016/j.ipl.2005.04.004)  [Alain Finkel & Jérôme Leroux, 2005], and Ollinger & Shallit, 2024, [https://doi.org/10.48550/arxiv.2406.17867](https://doi.org/10.48550/arxiv.2406.17867), arXiv:2406.17867  [Nicolas Ollinger & Jeffrey Shallit, 2024]; primary 1994 full text not directly retrieved): equates $r$-recognizable sets of integer vectors with first-order definability in $\langle \mathbb{N}, +, \le, V_r \rangle$.
   - Mauldin, R. D., & Williams, S. C. (1988) (*Sourced secondarily* via Abram, W. C., & Lagarias, J. C., 2014, *$p$-adic path set fractals and arithmetic*, [https://doi.org/10.4171/jfg/2](https://doi.org/10.4171/jfg/2)  [William C. Abram & Jeffrey C. Lagarias, 2014]; primary 1988 full text not directly retrieved): establishes Hausdorff dimension of graph-directed self-similar constructions via spectral radius, linked by Abram & Lagarias to $p$-adic finite-automaton path sets with contraction ratio $1/p$.  [William C. Abram & Jeffrey C. Lagarias, 2014]
   - Also retrieved from arXiv-backed index: Mathonet, P., Rigo, M., Stipulanti, M., & Zénaïdi, N. (2022), *On digital sequences associated with Pascal's triangle*, [https://doi.org/10.48550/arxiv.2201.06636](https://doi.org/10.48550/arxiv.2201.06636) (arXiv:2201.06636)  [Pierre Mathonet et al., 2022] (base-$p$ automaticity of Nim-sum/Pascal digital arrays).  [Pierre Mathonet et al., 2022]

**Verified mathematical assessment of coverage:** None of these published theorems directly yields the $(b,m)$ no-bubble theorem:

1. **Characteristic-to-base alignment:** The published CA automaticity and matrix-substitution results  [Eric Rowland & Reem Yassawi, 2014] [Eric Rowland & Reem Yassawi, 2019] [Johannes Gütschow et al., 2010] require the scaling base to share the prime characteristic $p$ of the coefficient field/group. That matches the *finite-automaton regime* where every prime $\ell \mid m$ divides $b$ (including $b=m=2$), **not** the cross-base regime $\ell \mid m,\ \ell \nmid b$ of the no-bubble theorem.
2. **Non-local 2D prefix-sum coupling:** Each Conant subdivision step couples both spatial axes through unbounded prefix sums ($X$ and $Y$), not a finite-radius 1D local CA rule. The no-bubble mechanism in co-scientist-brief.md exploits precisely the non-vanishing of the leading binomial-difference coefficient $b^j \not\equiv 0 \pmod{\ell}$ under base-$b$ aggregation of iterated prefix sums $Y^j$, forcing a triangular system back to the top boundary $q=0$—a phenomenon outside the scope of same-base $p$-automatic CA theorems.

---

#### 5. Complete Inventory of Unverified / Unretrieved Leads

To preserve strict epistemic accounting, the following external items referenced in OEIS A328078 or conant-gasket-package.zip (`4-sources/SOURCES.md`) were **not retrieved** and remain **unverified**:  [OEIS]

- **Jim Conant (Oct 5, 2019):** Original post in the *"Bridges - Art and Mathematics"* Facebook group ([https://www.facebook.com/groups/20666497429/](https://www.facebook.com/groups/20666497429/)) — inaccessible (also noted inaccessible by Sloane in OEIS A328078 and McIlroy in TR2023-1003).  [Dartmouth]
- **Art Terlep / Jim Conant (2026):** LinkedIn post describing Terlep's group-labelling generalization — 0 web hits; content and any proved claims unknown.  [Dartmouth]
- **GitHub `lefttosolve2/open-math-agents` issue #293822** ([https://github.com/lefttosolve2/open-math-agents/issues/293822](https://github.com/lefttosolve2/open-math-agents/issues/293822)): Listed in `SOURCES.md` as reporting a region-count proof ("not read") — 0 web hits; validity and scope unknown.
- **Audio/interactive grey literature not directly inspected:** N. J. A. Sloane's Sep 10, 2020 Rutgers Experimental Math Seminar video ([https://vimeo.com/457349959](https://vimeo.com/457349959)), Christian Lawson-Perfect's interactive page ([https://conant-gasket.think.somethingorotherwhatever.com/](https://conant-gasket.think.somethingorotherwhatever.com/)), and the May 2025 NodeBox forum thread ([https://forum.nodebox.net/t/8997016862/conant-gasket](https://forum.nodebox.net/t/8997016862/conant-gasket)).

## USER (2:10AM, 12/31/26)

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
- conant-facets/conant_facets.pdf

## CO-SCIENTIST (2:16AM, 12/31/26)

Checking the workspace archive, public records for the newly cited Conant gasket projects (Open Math Agents, Eppie, Prizmic, and OEIS A328081), and testing McIlroy's nine facet-shape classes directly against the Conant lattice recurrence.

*[Listed directory: ~/workspace]*

*[Discovered available capabilities]*

*[Searched Google: ""A328081" site:oeis.org"]*

*[Ran Python script]*

Command Line Input:

```
$ python3 <<'PY'
import numpy as np

# Implement McIlroy TR2023-1003 Program 1 (eqs. 1-9) exactly up to N=10 (1024x1024)
# Using vectorized recurrence level by level for speed and verifying against Program 1 for N=7
def build_conant_program1(M):
    # M = 2^N, computes i in [0..M], j in [0..M]
    v = np.zeros((M+1, M+1), dtype=np.uint8)
    h = np.zeros((M+1, M+1), dtype=np.uint8)
    v[0, 0] = 1
    h[0, 0] = 1
    for i in range(M+1):
        for j in range(M+1):
            if (i & 1) == 0:
                v[i, j] = v[i >> 1, j >> 1]
            else:
                v_prev = v[i, j - 2] if j >= 2 else 0
                v[i, j] = v_prev ^ h[i >> 1, j >> 1]
            if (j & 1) == 0:
                h[i, j] = h[i >> 1, j >> 1]
            else:
                h_prev = h[i - 1, j] if i >= 1 else 0
                h[i, j] = h_prev ^ v[i, j]
    return v, h

def build_conant_fast(N):
    # Iterative magnification C = M; W_v; W_h matching McIlroy eqs (1)-(4)
    # Start at G_0: size 1, coords 0..1
    v = np.zeros((2, 2), dtype=np.uint8)
    h = np.zeros((2, 2), dtype=np.uint8)
    v[0, 0] = 1; h[0, 0] = 1
    # Actually let's use eqs (1)-(4) directly from G_n (0..2^n-1) to G_{n+1} (0..2^{n+1}-1)
    v = np.array([[1]], dtype=np.uint8)
    h = np.array([[1]], dtype=np.uint8)
    for step in range(N):
        sz = v.shape[0]
        nsz = sz * 2
        nv = np.zeros((nsz, nsz), dtype=np.uint8)
        nh = np.zeros((nsz, nsz), dtype=np.uint8)
        # (1) even i: nv[2i, 2j] = nv[2i, 2j+1] = v[i, j]
        nv[0::2, 0::2] = v
        nv[0::2, 1::2] = v
        # (3) even j: nh[2i, 2j] = nh[2i+1, 2j] = h[i, j]
        nh[0::2, 0::2] = h
        nh[1::2, 0::2] = h
        # (2) odd i: nv[2i+1, 2j] = nv[2i+1, 2j+1] = sum_{k=0..j} h[i, k] mod 2
        ch = (np.cumsum(h, axis=1) & 1).astype(np.uint8)
        nv[1::2, 0::2] = ch
        nv[1::2, 1::2] = ch
        # (4) odd j: nh[i, 2j+1] = sum_{k=0..i} nv[k, 2j+1] mod 2
        nh[:, 1::2] = (np.cumsum(nv[:, 1::2], axis=0) & 1).astype(np.uint8)
        v, h = nv, nh
    return v, h

# Cross-check fast vs exact Program 1 at N=7 (128x128)
v1, h1 = build_conant_program1(128)
v2, h2 = build_conant_fast(7)
assert np.array_equal(v1[:128, :128], v2), "v mismatch!"
assert np.array_equal(h1[:128, :128], h2), "h mismatch!"
print("Cross-check fast vs Program 1 at N=7: EXACT MATCH")

# Now compute G_10 (1024x1024) and enumerate ALL rectangular facets inside G_n for n=1..10
v, h = build_conant_fast(10)
# Wait: in G_n (coords 0..2^n), a facet has bottom-left corner (i, j) with 0 <= i, j < 2^n
# where v[i, j] == 1 and h[i, j] == 1.
# Its width w is the smallest w >= 1 such that i+w == 2^n OR v[i+w, j] == 1.
# Its height ht is the smallest ht >= 1 such that j+ht == 2^n OR h[i, j+ht] == 1.
# Let's also verify every facet has no interior bars and matches A328080!

a328080_expected = {0:1, 1:3, 2:9, 3:27, 4:91, 5:325, 6:1201, 7:4527, 8:17227, 9:65929, 10:252997}

# McIlroy eq. (29) shape classes: R_0=1, R_k = 2^{k-1}+1 for k>=1
R = [1] + [2**(k-1) + 1 for k in range(1, 15)]
mcilroy_shapes = set()
for k in range(13):
    Rk = R[k]
    mcilroy_shapes.add((1, Rk))
    mcilroy_shapes.add((2, Rk))
    mcilroy_shapes.add((Rk, 1))
    mcilroy_shapes.add((Rk, 2))
    mcilroy_shapes.add((Rk, Rk))
    mcilroy_shapes.add((Rk, 2*Rk))
    if k + 1 < len(R):
        mcilroy_shapes.add((R[k+1], 2*Rk))
        mcilroy_shapes.add((Rk, R[k+1]))
    if k + 2 < len(R):
        mcilroy_shapes.add((2*Rk, R[k+2]))

for n in range(1, 11):
    M = 1 << n
    vn = v[:M, :M]
    hn = h[:M, :M]
    corners = (vn == 1) & (hn == 1)
    n_facets = int(corners.sum())
    assert n_facets == a328080_expected[n], f"Count mismatch at n={n}: {n_facets} vs {a328080_expected[n]}"

    # Compute distance to next vertical bar along x (width) and next horizontal bar along y (height)
    # Using backward pass
    w_arr = np.zeros((M, M), dtype=np.int32)
    h_arr = np.zeros((M, M), dtype=np.int32)
    # width: for each i from M-1 down to 0: dist to next i' > i with vn[i', j] == 1 (or M)
    next_v = np.full(M, M, dtype=np.int32)
    for i in range(M-1, -1, -1):
        w_arr[i, :] = next_v - i
        next_v = np.where(vn[i, :] == 1, i, next_v)
    next_h = np.full(M, M, dtype=np.int32)
    for j in range(M-1, -1, -1):
        h_arr[:, j] = next_h - j
        next_h = np.where(hn[:, j] == 1, j, next_h)

    ci, cj = np.where(corners)
    ws = w_arr[ci, cj]
    hs = h_arr[ci, cj]
    # Check total area = M*M!
    area = int(np.sum(ws * hs))
    assert area == M * M, f"Area mismatch at n={n}: {area} vs {M*M}"

    shapes = set(zip(ws.tolist(), hs.tolist()))
    non_mcilroy = sorted(shapes - mcilroy_shapes)
    if non_mcilroy:
        # Print first witness coordinate for each non-McIlroy shape
        witnesses = []
        for (sw, sh) in non_mcilroy:
            idx = np.where((ws == sw) & (hs == sh))[0]
            witnesses.append(f"{sw}x{sh} (count={len(idx)}, first at ({ci[idx[0]]},{cj[idx[0]]}))")
        print(f"G_{n} (facets={n_facets}): NON-MCILROY SHAPES: " + ", ".join(witnesses))
    else:
        print(f"G_{n} (facets={n_facets}): all {len(shapes)} shapes in McIlroy eq. (29)")
PY
```

Command Line Output:

```
[Sandbox Resumed Notice]
The sandbox VM was resumed from its last committed disk snapshot after being idle or moved. Files on disk from that snapshot are preserved, but any detached background processes (such as `nohup` or `setsid` jobs) or in-memory state from before the VM was suspended are no longer running.

Cross-check fast vs Program 1 at N=7: EXACT MATCH
G_1 (facets=3): all 2 shapes in McIlroy eq. (29)
G_2 (facets=9): all 4 shapes in McIlroy eq. (29)
G_3 (facets=27): all 9 shapes in McIlroy eq. (29)
G_4 (facets=91): NON-MCILROY SHAPES: 1x4 (count=2, first at (11,10))
G_5 (facets=325): NON-MCILROY SHAPES: 1x4 (count=6, first at (11,10)), 1x6 (count=1, first at (24,15)), 4x1 (count=4, first at (2,24)), 4x2 (count=1, first at (10,22)), 4x3 (count=1, first at (2,25))
G_6 (facets=1201): NON-MCILROY SHAPES: 1x4 (count=31, first at (9,42)), 1x6 (count=5, first at (24,15)), 1x10 (count=1, first at (48,31)), 4x1 (count=30, first at (2,24)), 4x2 (count=1, first at (10,22)), 4x3 (count=7, first at (2,25)), 6x1 (count=4, first at (5,50)), 6x5 (count=1, first at (5,51))
G_7 (facets=4527): NON-MCILROY SHAPES: 1x4 (count=117, first at (9,42)), 1x6 (count=27, first at (19,85)), 1x10 (count=5, first at (48,31)), 1x18 (count=1, first at (96,63)), 4x1 (count=138, first at (2,24)), 4x2 (count=6, first at (10,22)), 4x3 (count=32, first at (2,25)), 6x1 (count=30, first at (5,50)), 6x5 (count=7, first at (5,51)), 10x1 (count=4, first at (11,102)), 10x9 (count=1, first at (11,103))
G_8 (facets=17227): NON-MCILROY SHAPES: 1x4 (count=468, first at (9,42)), 1x6 (count=107, first at (19,85)), 1x10 (count=27, first at (39,171)), 1x18 (count=5, first at (96,63)), 1x34 (count=1, first at (192,127)), 4x1 (count=554, first at (2,24)), 4x2 (count=18, first at (10,22)), 4x3 (count=122, first at (2,25)), 6x1 (count=138, first at (5,50)), 6x5 (count=32, first at (5,51)), 10x1 (count=30, first at (11,102)), 10x9 (count=7, first at (11,103)), 18x1 (count=4, first at (23,206)), 18x17 (count=1, first at (23,207))
G_9 (facets=65929): NON-MCILROY SHAPES: 1x4 (count=1810, first at (9,42)), 1x6 (count=427, first at (19,85)), 1x10 (count=107, first at (39,171)), 1x18 (count=27, first at (79,343)), 1x34 (count=5, first at (192,127)), 1x66 (count=1, first at (384,255)), 4x1 (count=2226, first at (2,24)), 4x2 (count=79, first at (10,22)), 4x3 (count=483, first at (2,25)), 6x1 (count=554, first at (5,50)), 6x5 (count=122, first at (5,51)), 10x1 (count=138, first at (11,102)), 10x9 (count=32, first at (11,103)), 18x1 (count=30, first at (23,206)), 18x17 (count=7, first at (23,207)), 34x1 (count=4, first at (47,414)), 34x33 (count=1, first at (47,415))
G_10 (facets=252997): NON-MCILROY SHAPES: 1x4 (count=7025, first at (9,42)), 1x6 (count=1659, first at (19,85)), 1x10 (count=427, first at (39,171)), 1x18 (count=107, first at (79,343)), 1x34 (count=27, first at (159,687)), 1x66 (count=5, first at (384,255)), 1x130 (count=1, first at (768,511)), 4x1 (count=8666, first at (2,24)), 4x2 (count=291, first at (10,22)), 4x3 (count=1845, first at (2,25)), 6x1 (count=2226, first at (5,50)), 6x5 (count=483, first at (5,51)), 10x1 (count=554, first at (11,102)), 10x9 (count=122, first at (11,103)), 18x1 (count=138, first at (23,206)), 18x17 (count=32, first at (23,207)), 34x1 (count=30, first at (47,414)), 34x33 (count=7, first at (47,415)), 66x1 (count=4, first at (95,830)), 66x65 (count=1, first at (95,831))
[stderr]
OpenBLAS WARNING - could not determine the L2 cache size on this system, assuming 256k
```

Inspecting the updated project literature index, checking the archive contents in the workspace, and verifying the exact boundary and interior bars of every facet in $G_1$ through $G_{10}$ that falls outside McIlroy's nine shape classes.

*[Read literature index]*

*[Ran Python script]*

Command Line Input:

```
$ python3 <<'PY'
import zipfile, numpy as np

# 1. Check contents of conant-gasket-package.zip in workspace
with zipfile.ZipFile("~/workspace/conant-gasket-package.zip") as zf:
    names = sorted(zf.namelist())
    print(f"ZIP entries ({len(names)}):")
    for nm in names:
        if any(k in nm.lower() for k in ["facet", "oma", "open-math", "readme", "sources", "notes/", "lean", "verify"]):
            info = zf.getinfo(nm)
            print(f"  {nm} ({info.file_size} bytes, {info.date_time})")

# 2. Exact facet verification for G_1..G_10 (checking ALL 4 walls and interior = 0!)
def build_conant_fast(N):
    v = np.array([[1]], dtype=np.uint8)
    h = np.array([[1]], dtype=np.uint8)
    for _ in range(N):
        sz = v.shape[0]
        nsz = sz * 2
        nv = np.zeros((nsz, nsz), dtype=np.uint8)
        nh = np.zeros((nsz, nsz), dtype=np.uint8)
        nv[0::2, 0::2] = v
        nv[0::2, 1::2] = v
        nh[0::2, 0::2] = h
        nh[1::2, 0::2] = h
        ch = (np.cumsum(h, axis=1) & 1).astype(np.uint8)
        nv[1::2, 0::2] = ch
        nv[1::2, 1::2] = ch
        nh[:, 1::2] = (np.cumsum(nv[:, 1::2], axis=0) & 1).astype(np.uint8)
        v, h = nv, nh
    return v, h

v, h = build_conant_fast(10)

def check_facet(vn, hn, i0, j0, w, ht, M):
    # Left wall: vn[i0, j0:j0+ht] all 1
    assert np.all(vn[i0, j0:j0+ht] == 1), f"Left wall broken at ({i0},{j0}) {w}x{ht}"
    # Right wall: either i0+w == M or vn[i0+w, j0:j0+ht] all 1
    if i0 + w < M:
        assert np.all(vn[i0+w, j0:j0+ht] == 1), f"Right wall broken at ({i0},{j0}) {w}x{ht}"
    # Bottom wall: hn[i0:i0+w, j0] all 1
    assert np.all(hn[i0:i0+w, j0] == 1), f"Bottom wall broken at ({i0},{j0}) {w}x{ht}"
    # Top wall: either j0+ht == M or hn[i0:i0+w, j0+ht] all 1
    if j0 + ht < M:
        assert np.all(hn[i0:i0+w, j0+ht] == 1), f"Top wall broken at ({i0},{j0}) {w}x{ht}"
    # No interior verticals: vn[i0+1:i0+w, j0:j0+ht] all 0
    if w > 1:
        assert np.all(vn[i0+1:i0+w, j0:j0+ht] == 0), f"Interior vert at ({i0},{j0}) {w}x{ht}"
    # No interior horizontals: hn[i0:i0+w, j0+1:j0+ht] all 0
    if ht > 1:
        assert np.all(hn[i0:i0+w, j0+1:j0+ht] == 0), f"Interior horiz at ({i0},{j0}) {w}x{ht}"

# Verify EVERY facet in G_1..G_7 and print ALL shapes occurring in G_1..G_10
R = [1] + [2**(k-1) + 1 for k in range(1, 15)]
mcilroy_shapes = set()
for k in range(13):
    Rk = R[k]
    mcilroy_shapes.add((1, Rk))
    mcilroy_shapes.add((2, Rk))
    mcilroy_shapes.add((Rk, 1))
    mcilroy_shapes.add((Rk, 2))
    mcilroy_shapes.add((Rk, Rk))
    mcilroy_shapes.add((Rk, 2*Rk))
    if k + 1 < len(R):
        mcilroy_shapes.add((R[k+1], 2*Rk))
        mcilroy_shapes.add((Rk, R[k+1]))
    if k + 2 < len(R):
        mcilroy_shapes.add((2*Rk, R[k+2]))

# Wait: also check ALL shapes in G_10 classified by (w, h) in terms of R_k and 2*R_k
for n in [4, 5, 6, 7, 10]:
    M = 1 << n
    vn = v[:M, :M]
    hn = h[:M, :M]
    corners = (vn == 1) & (hn == 1)
    next_v = np.full(M, M, dtype=np.int32)
    w_arr = np.zeros((M, M), dtype=np.int32)
    for i in range(M-1, -1, -1):
        w_arr[i, :] = next_v - i
        next_v = np.where(vn[i, :] == 1, i, next_v)
    next_h = np.full(M, M, dtype=np.int32)
    h_arr = np.zeros((M, M), dtype=np.int32)
    for j in range(M-1, -1, -1):
        h_arr[:, j] = next_h - j
        next_h = np.where(hn[:, j] == 1, j, next_h)
    ci, cj = np.where(corners)
    ws = w_arr[ci, cj]
    hs = h_arr[ci, cj]
    if n <= 7:
        for i0, j0, w, ht in zip(ci, cj, ws, hs):
            check_facet(vn, hn, int(i0), int(j0), int(w), int(ht), M)
        print(f"G_{n}: ALL {len(ci)} facets rigorously verified (4 solid walls, 0 interior bars)")
    if n == 5:
        # Print exact witness details for non-McIlroy facets in G_5
        print("G_5 non-McIlroy facet details:")
        for i0, j0, w, ht in zip(ci, cj, ws, hs):
            if (int(w), int(ht)) not in mcilroy_shapes:
                print(f"  ({i0},{j0}) size {w}x{ht}, touches_outer={i0+w==M or j0+ht==M}")
    if n == 10:
        # Categorize ALL shapes in G_10
        all_shapes = sorted(set(zip(ws.tolist(), hs.tolist())))
        non_m = sorted(set(all_shapes) - mcilroy_shapes)
        print(f"\nG_10 total distinct shapes: {len(all_shapes)}, non-McIlroy: {len(non_m)}")
        print("Non-McIlroy shapes in G_10:", non_m)
        # Check which of the 4 families cover non_m:
        # 1 x 2R_k, 2R_k x 1, 2R_k x R_{k+1}, 2R_k x 2?
        extra = set()
        for k in range(1, 12):
            extra.add((1, 2*R[k]))
            extra.add((2*R[k], 1))
            extra.add((2*R[k], R[k+1]))
        leftover = sorted(set(non_m) - extra)
        print("Leftover after adding {1 x 2R_k, 2R_k x 1, 2R_k x R_{k+1}}:", leftover)
        # Also check if 2 x 2R_k or 2R_k x 2 occur in G_10:
        for (sw, sh) in all_shapes:
            if (sw == 2 or sh == 2) and (sw, sh) not in mcilroy_shapes:
                print(f"  width/height-2 non-McIlroy in G_10: {sw}x{sh}")
PY
```

Command Line Output:

```
ZIP entries (65):
  conant-gasket-package/1-notes/ (0 bytes, (2026, 12, 31, 0, 32, 22))
  conant-gasket-package/1-notes/bubbles.png (146111 bytes, (2026, 12, 31, 0, 32, 22))
  conant-gasket-package/1-notes/classification.png (163944 bytes, (2026, 12, 31, 0, 32, 22))
  conant-gasket-package/1-notes/colour_family.png (397755 bytes, (2026, 12, 31, 0, 32, 20))
  conant-gasket-package/1-notes/conant_bubbles.pdf (365877 bytes, (2026, 12, 31, 0, 32, 22))
  conant-gasket-package/1-notes/conant_bubbles.tex (12666 bytes, (2026, 12, 31, 0, 32, 22))
  conant-gasket-package/1-notes/conant_classification.pdf (386778 bytes, (2026, 12, 31, 0, 32, 22))
  conant-gasket-package/1-notes/conant_classification.tex (11764 bytes, (2026, 12, 31, 0, 32, 22))
  conant-gasket-package/1-notes/conant_odd.pdf (636171 bytes, (2026, 12, 31, 0, 32, 20))
  conant-gasket-package/1-notes/conant_odd.tex (13553 bytes, (2026, 12, 31, 0, 32, 20))
  conant-gasket-package/1-notes/grafts.png (240518 bytes, (2026, 12, 31, 0, 32, 20))
  conant-gasket-package/2-lean/ (0 bytes, (2026, 12, 31, 0, 32, 22))
  conant-gasket-package/2-lean/Conant.lean (22796 bytes, (2026, 12, 31, 0, 32, 22))
  conant-gasket-package/2-lean/lean-toolchain (25 bytes, (2026, 12, 31, 0, 32, 22))
  conant-gasket-package/3-checks/expected-output/lean.txt (200 bytes, (2026, 12, 31, 0, 36, 42))
  conant-gasket-package/3-checks/expected-output/verify_bubbles.txt (1492 bytes, (2026, 12, 31, 0, 33, 56))
  conant-gasket-package/3-checks/expected-output/verify_classification.txt (1670 bytes, (2026, 12, 31, 0, 36, 34))
  conant-gasket-package/3-checks/expected-output/verify_odd.txt (2175 bytes, (2026, 12, 31, 0, 34, 20))
  conant-gasket-package/3-checks/verify_bubbles.py (11630 bytes, (2026, 12, 31, 0, 32, 22))
  conant-gasket-package/3-checks/verify_classification.py (14159 bytes, (2026, 12, 31, 0, 32, 22))
  conant-gasket-package/3-checks/verify_odd.py (12270 bytes, (2026, 12, 31, 0, 32, 20))
  conant-gasket-package/4-sources/ (0 bytes, (2026, 12, 31, 0, 33, 52))
  conant-gasket-package/4-sources/SOURCES.md (2624 bytes, (2026, 12, 31, 0, 33, 52))
  conant-gasket-package/4-sources/conant/ (0 bytes, (2026, 12, 31, 0, 32, 24))
  conant-gasket-package/4-sources/conant/conant-2019-mathematica.txt (1249 bytes, (2026, 12, 31, 0, 32, 24))
  conant-gasket-package/4-sources/conant/g4g16-slide-the-construction.png (872168 bytes, (2026, 12, 31, 0, 32, 24))
  conant-gasket-package/4-sources/conant/g4g16-talk-transcript.txt (6156 bytes, (2026, 12, 31, 0, 32, 22))
  conant-gasket-package/4-sources/conant/oeis-illustration-a10.png (46857 bytes, (2026, 12, 31, 0, 32, 22))
  conant-gasket-package/4-sources/conant/oeis-illustration-a4.png (16343 bytes, (2026, 12, 31, 0, 32, 22))
  conant-gasket-package/4-sources/conant/oeis-illustration-a8.png (25464 bytes, (2026, 12, 31, 0, 32, 22))
  conant-gasket-package/4-sources/fathauer/ (0 bytes, (2026, 12, 31, 0, 32, 24))
  conant-gasket-package/4-sources/fathauer/coloured-illustration-a16.jpg (604217 bytes, (2026, 12, 31, 0, 32, 24))
  conant-gasket-package/4-sources/fathauer/triangle-version-sierpinski.png (225855 bytes, (2026, 12, 31, 0, 32, 24))
  conant-gasket-package/4-sources/mcilroy/ (0 bytes, (2026, 12, 31, 0, 32, 24))
  conant-gasket-package/4-sources/mcilroy/reasoning-about-the-conant-gasket-TR2023-1003.pdf (236991 bytes, (2026, 12, 31, 0, 32, 24))
  conant-gasket-package/4-sources/oeis-A328078-entry.txt (9566 bytes, (2026, 12, 31, 0, 32, 24))
  conant-gasket-package/4-sources/sigrist/ (0 bytes, (2026, 12, 31, 0, 32, 24))
  conant-gasket-package/4-sources/sigrist/bottom-edge-sizes.png (14568 bytes, (2026, 12, 31, 0, 32, 24))
  conant-gasket-package/4-sources/sigrist/program-cpp-low-memory.txt (3512 bytes, (2026, 12, 31, 0, 32, 24))
  conant-gasket-package/4-sources/sigrist/program-cpp.txt (1277 bytes, (2026, 12, 31, 0, 32, 24))
  conant-gasket-package/4-sources/sigrist/program-csharp.txt (3521 bytes, (2026, 12, 31, 0, 32, 24))
  conant-gasket-package/4-sources/sigrist/region-counts-n0-to-42.txt (430 bytes, (2026, 12, 31, 0, 32, 24))
  conant-gasket-package/4-sources/sloane/ (0 bytes, (2026, 12, 31, 0, 32, 24))
  conant-gasket-package/4-sources/sloane/coloured-illustration-a8.pdf (738200 bytes, (2026, 12, 31, 0, 32, 24))
  conant-gasket-package/4-sources/sloane/even-conant-lattice.pdf (2550210 bytes, (2026, 12, 31, 0, 32, 24))
  conant-gasket-package/4-sources/sloane/illustrations-a1-to-a7.pdf (760504 bytes, (2026, 12, 31, 0, 32, 24))
  conant-gasket-package/4-sources/sloane/notes-on-the-conant-gasket.txt (6457 bytes, (2026, 12, 31, 0, 32, 24))
  conant-gasket-package/4-sources/sloane/odd-conant-lattice.pdf (2366938 bytes, (2026, 12, 31, 0, 32, 24))
  conant-gasket-package/6-history/README.md (363 bytes, (2026, 12, 31, 0, 36, 54))
  conant-gasket-package/README.md (5304 bytes, (2026, 12, 31, 0, 33, 52))
G_4: ALL 91 facets rigorously verified (4 solid walls, 0 interior bars)
G_5: ALL 325 facets rigorously verified (4 solid walls, 0 interior bars)
G_5 non-McIlroy facet details:
  (2,24) size 4x1, touches_outer=False
  (2,25) size 4x3, touches_outer=False
  (5,18) size 4x1, touches_outer=False
  (7,24) size 4x1, touches_outer=False
  (7,25) size 4x1, touches_outer=False
  (10,22) size 4x2, touches_outer=False
  (11,10) size 1x4, touches_outer=False
  (12,7) size 1x4, touches_outer=False
  (21,22) size 1x4, touches_outer=False
  (24,15) size 1x6, touches_outer=False
  (27,13) size 1x4, touches_outer=False
  (28,15) size 1x4, touches_outer=False
  (29,6) size 1x4, touches_outer=False
G_6: ALL 1201 facets rigorously verified (4 solid walls, 0 interior bars)
G_7: ALL 4527 facets rigorously verified (4 solid walls, 0 interior bars)

G_10 total distinct shapes: 88, non-McIlroy: 20
Non-McIlroy shapes in G_10: [(1, 4), (1, 6), (1, 10), (1, 18), (1, 34), (1, 66), (1, 130), (4, 1), (4, 2), (4, 3), (6, 1), (6, 5), (10, 1), (10, 9), (18, 1), (18, 17), (34, 1), (34, 33), (66, 1), (66, 65)]
Leftover after adding {1 x 2R_k, 2R_k x 1, 2R_k x R_{k+1}}: [(4, 2)]
  width/height-2 non-McIlroy in G_10: 4x2
[stderr]
OpenBLAS WARNING - could not determine the L2 cache size on this system, assuming 256k
```

Checking the complete shape inventory of $G_1$ through $G_{11}$ against each of McIlroy's nine classes in equation (29) and tracking how the omitted shapes ($4\times 3$, $4\times 2$, $1\times 2R_k$, $2R_k\times 1$) evolve under magnification.

*[Ran Python script]*

Command Line Input:

```
$ python3 <<'PY'
import numpy as np
from collections import Counter

def build_conant_fast(N):
    v = np.array([[1]], dtype=np.uint8)
    h = np.array([[1]], dtype=np.uint8)
    for _ in range(N):
        sz = v.shape[0]
        nsz = sz * 2
        nv = np.zeros((nsz, nsz), dtype=np.uint8)
        nh = np.zeros((nsz, nsz), dtype=np.uint8)
        nv[0::2, 0::2] = v
        nv[0::2, 1::2] = v
        nh[0::2, 0::2] = h
        nh[1::2, 0::2] = h
        ch = (np.cumsum(h, axis=1) & 1).astype(np.uint8)
        nv[1::2, 0::2] = ch
        nv[1::2, 1::2] = ch
        nh[:, 1::2] = (np.cumsum(nv[:, 1::2], axis=0) & 1).astype(np.uint8)
        v, h = nv, nh
    return v, h

v, h = build_conant_fast(11)

def get_facets(v, h, n):
    M = 1 << n
    vn = v[:M, :M]
    hn = h[:M, :M]
    corners = (vn == 1) & (hn == 1)
    next_v = np.full(M, M, dtype=np.int32)
    w_arr = np.zeros((M, M), dtype=np.int32)
    for i in range(M-1, -1, -1):
        w_arr[i, :] = next_v - i
        next_v = np.where(vn[i, :] == 1, i, next_v)
    next_h = np.full(M, M, dtype=np.int32)
    h_arr = np.zeros((M, M), dtype=np.int32)
    for j in range(M-1, -1, -1):
        h_arr[:, j] = next_h - j
        next_h = np.where(hn[:, j] == 1, j, next_h)
    ci, cj = np.where(corners)
    ws = w_arr[ci, cj]
    hs = h_arr[ci, cj]
    return ci, cj, ws, hs

# 1. Verify McIlroy's Figure 2 landmarks in G_5:
ci5, cj5, ws5, hs5 = get_facets(v, h, 5)
# Find largest facet in G_5 by area
areas5 = ws5 * hs5
top5 = np.argsort(-areas5)[:5]
print("Largest facets in G_5:")
for idx in top5:
    print(f"  pos=({ci5[idx]},{cj5[idx]}) size={ws5[idx]}x{hs5[idx]} area={areas5[idx]}")
# Find facet containing (6.5, 2) and (13, 4) and (26, 8)
for (px, py) in [(6.5, 2), (13, 4), (26, 8), (3, 4), (6, 8)]:
    matches = [(int(ci5[k]), int(cj5[k]), int(ws5[k]), int(hs5[k]))
               for k in range(len(ci5))
               if ci5[k] <= px < ci5[k]+ws5[k] and cj5[k] <= py < cj5[k]+hs5[k]]
    print(f"  point ({px},{py}) in G_5 -> facet {matches}")

# 2. Check ALL 9 of McIlroy's classes in G_11 (2048x2048) AND all observed shapes in G_11!
ci11, cj11, ws11, hs11 = get_facets(v, h, 11)
counts11 = Counter(zip(ws11.tolist(), hs11.tolist()))
R = [1] + [2**(k-1) + 1 for k in range(1, 15)]

print("\nCheck each of McIlroy's 9 classes in G_11 (for k=0..9):")
classes_mcilroy = [
    ("1 x R_k",       lambda k: (1, R[k])),
    ("2 x R_k",       lambda k: (2, R[k])),
    ("R_k x 1",       lambda k: (R[k], 1)),
    ("R_k x 2",       lambda k: (R[k], 2)),
    ("R_k x R_k",     lambda k: (R[k], R[k])),
    ("R_k x 2R_k",    lambda k: (R[k], 2*R[k])),
    ("R_{k+1} x 2R_k",lambda k: (R[k+1], 2*R[k])),
    ("R_k x R_{k+1}", lambda k: (R[k], R[k+1])),
    ("2R_k x R_{k+2}",lambda k: (2*R[k], R[k+2])),
]
for name, fn in classes_mcilroy:
    found = [(k, fn(k), counts11[fn(k)]) for k in range(10) if counts11[fn(k)] > 0]
    print(f"  {name:15s}: {found}")

print("\nCheck candidate MISSING classes in G_11 (for k=0..9):")
classes_extra = [
    ("1 x 2R_k",      lambda k: (1, 2*R[k])),
    ("2R_k x 1",      lambda k: (2*R[k], 1)),
    ("2R_k x 2",      lambda k: (2*R[k], 2)),
    ("2 x 2R_k",      lambda k: (2, 2*R[k])),
    ("2R_k x R_{k+1}",lambda k: (2*R[k], R[k+1])),
    ("2R_k x R_k",    lambda k: (2*R[k], R[k])),
]
for name, fn in classes_extra:
    found = [(k, fn(k), counts11[fn(k)]) for k in range(10) if counts11[fn(k)] > 0]
    print(f"  {name:15s}: {found}")

# Check ALL shapes in G_11 with w>=3 and h>=3 vs w<=2 or h<=2
mcilroy_set = {fn(k) for _, fn in classes_mcilroy for k in range(11)}
obs11 = set(counts11.keys())
missing11 = sorted(obs11 - mcilroy_set)
print(f"\nG_11 total distinct shapes: {len(obs11)}")
print("Shapes in G_11 NOT in McIlroy eq. (29) with w>=3 and h>=3:")
print(" ", [s for s in missing11 if s[0] >= 3 and s[1] >= 3])
print("Shapes in G_11 NOT in McIlroy eq. (29) with min(w,h)<=2:")
print(" ", [s for s in missing11 if min(s[0], s[1]) <= 2])

# 3. Track evolution of 4x2 at (10,22) in G_5 and 4x3 at (2,25) in G_5 into G_6 and G_7
for name, (x0, y0, w0, h0) in [("4x3", (2,25,4,3)), ("4x2", (10,22,4,2)), ("1x4", (11,10,1,4)), ("4x1", (2,24,4,1))]:
    print(f"\nEvolution of {name} at ({x0},{y0}) in G_5 -> inside [{2*x0},{2*(x0+w0)}]x[{2*y0},{2*(y0+h0)}] in G_6:")
    ci6, cj6, ws6, hs6 = get_facets(v, h, 6)
    sub = [(int(ci6[k]), int(cj6[k]), int(ws6[k]), int(hs6[k]))
           for k in range(len(ci6))
           if 2*x0 <= ci6[k] < 2*(x0+w0) and 2*y0 <= cj6[k] < 2*(y0+h0)]
    print("  G_6 facets inside doubled box:", sub)
PY
```

Command Line Output:

```
Largest facets in G_5:
  pos=(19,11) size=5x6 area=30
  pos=(24,27) size=5x5 area=25
  pos=(5,19) size=4x5 area=20
  pos=(25,5) size=3x6 area=18
  pos=(31,0) size=1x17 area=17
  point (6.5,2) in G_5 -> facet [(6, 1, 1, 2)]
  point (13,4) in G_5 -> facet [(12, 2, 2, 4)]
  point (26,8) in G_5 -> facet [(25, 5, 3, 6)]
  point (3,4) in G_5 -> facet [(1, 4, 3, 2)]
  point (6,8) in G_5 -> facet [(5, 8, 2, 3)]

Check each of McIlroy's 9 classes in G_11 (for k=0..9):
  1 x R_k        : [(0, (1, 1), 202180), (1, (1, 2), 168600), (2, (1, 3), 118415), (3, (1, 5), 7615), (4, (1, 9), 2005), (5, (1, 17), 519), (6, (1, 33), 141), (7, (1, 65), 35), (8, (1, 129), 11), (9, (1, 257), 5)]
  2 x R_k        : [(0, (2, 1), 113347), (1, (2, 2), 47910), (2, (2, 3), 25031), (3, (2, 5), 1144), (4, (2, 9), 291), (5, (2, 17), 79), (6, (2, 33), 18), (7, (2, 65), 6), (8, (2, 129), 1), (9, (2, 257), 1)]
  R_k x 1        : [(0, (1, 1), 202180), (1, (2, 1), 113347), (2, (3, 1), 109008), (3, (5, 1), 14361), (4, (9, 1), 3776), (5, (17, 1), 993), (6, (33, 1), 264), (7, (65, 1), 73), (8, (129, 1), 22), (9, (257, 1), 9)]
  R_k x 2        : [(0, (1, 2), 168600), (1, (2, 2), 47910), (2, (3, 2), 23339), (3, (5, 2), 582), (4, (9, 2), 151), (5, (17, 2), 41), (6, (33, 2), 10), (7, (65, 2), 4), (8, (129, 2), 1), (9, (257, 2), 1)]
  R_k x R_k      : [(0, (1, 1), 202180), (1, (2, 2), 47910), (2, (3, 3), 10518), (3, (5, 5), 1328), (4, (9, 9), 333), (5, (17, 17), 95), (6, (33, 33), 20), (7, (65, 65), 10), (8, (129, 129), 1), (9, (257, 257), 1)]
  R_k x 2R_k     : [(0, (1, 2), 168600), (1, (2, 4), 13988), (2, (3, 6), 3640), (3, (5, 10), 941), (4, (9, 18), 249), (5, (17, 34), 62), (6, (33, 66), 18), (7, (65, 130), 3), (8, (129, 258), 1)]
  R_{k+1} x 2R_k : [(0, (2, 2), 47910), (1, (3, 4), 2798), (2, (5, 6), 722), (3, (9, 10), 189), (4, (17, 18), 49), (5, (33, 34), 12), (6, (65, 66), 4), (7, (129, 130), 1), (8, (257, 258), 1)]
  R_k x R_{k+1}  : [(0, (1, 2), 168600), (1, (2, 3), 25031), (2, (3, 5), 2600), (3, (5, 9), 667), (4, (9, 17), 179), (5, (17, 33), 46), (6, (33, 65), 14), (7, (65, 129), 5), (8, (129, 257), 1)]
  2R_k x R_{k+2} : [(0, (2, 3), 25031), (1, (4, 5), 1434), (2, (6, 9), 363), (3, (10, 17), 101), (4, (18, 33), 22), (5, (34, 65), 8), (6, (66, 129), 1), (7, (130, 257), 1)]

Check candidate MISSING classes in G_11 (for k=0..9):
  1 x 2R_k       : [(0, (1, 2), 168600), (1, (1, 4), 27119), (2, (1, 6), 6443), (3, (1, 10), 1659), (4, (1, 18), 427), (5, (1, 34), 107), (6, (1, 66), 27), (7, (1, 130), 5), (8, (1, 258), 1)]
  2R_k x 1       : [(0, (2, 1), 113347), (1, (4, 1), 33738), (2, (6, 1), 8666), (3, (10, 1), 2226), (4, (18, 1), 554), (5, (34, 1), 138), (6, (66, 1), 30), (7, (130, 1), 4)]
  2R_k x 2       : [(0, (2, 2), 47910), (1, (4, 2), 1144)]
  2 x 2R_k       : [(0, (2, 2), 47910), (1, (2, 4), 13988)]
  2R_k x R_{k+1} : [(0, (2, 2), 47910), (1, (4, 3), 7142), (2, (6, 5), 1845), (3, (10, 9), 483), (4, (18, 17), 122), (5, (34, 33), 32), (6, (66, 65), 7), (7, (130, 129), 1)]
  2R_k x R_k     : [(0, (2, 1), 113347), (1, (4, 2), 1144)]

G_11 total distinct shapes: 100
Shapes in G_11 NOT in McIlroy eq. (29) with w>=3 and h>=3:
  [(4, 3), (6, 5), (10, 9), (18, 17), (34, 33), (66, 65), (130, 129)]
Shapes in G_11 NOT in McIlroy eq. (29) with min(w,h)<=2:
  [(1, 4), (1, 6), (1, 10), (1, 18), (1, 34), (1, 66), (1, 130), (1, 258), (1, 1025), (4, 1), (4, 2), (6, 1), (10, 1), (18, 1), (34, 1), (66, 1), (130, 1)]

Evolution of 4x3 at (2,25) in G_5 -> inside [4,12]x[50,56] in G_6:
  G_6 facets inside doubled box: [(4, 50, 1, 3), (4, 53, 1, 2), (4, 55, 1, 1), (5, 50, 6, 1), (5, 51, 6, 5), (11, 50, 1, 3), (11, 53, 1, 2), (11, 55, 1, 1)]

Evolution of 4x2 at (10,22) in G_5 -> inside [20,28]x[44,48] in G_6:
  G_6 facets inside doubled box: [(20, 44, 3, 1), (20, 45, 3, 3), (23, 44, 2, 3), (23, 47, 2, 1), (25, 44, 3, 1), (25, 45, 3, 3)]

Evolution of 1x4 at (11,10) in G_5 -> inside [22,24]x[20,28] in G_6:
  G_6 facets inside doubled box: [(22, 20, 2, 3), (22, 23, 2, 2), (22, 25, 2, 3)]

Evolution of 4x1 at (2,24) in G_5 -> inside [4,12]x[48,50] in G_6:
  G_6 facets inside doubled box: [(4, 48, 3, 1), (4, 49, 3, 1), (7, 48, 2, 2), (9, 48, 3, 1), (9, 49, 3, 1)]
[stderr]
OpenBLAS WARNING - could not determine the L2 cache size on this system, assuming 256k
```

#### Status of Updated Files & Verification Boundaries

- **Workspace state (Verified):** The workspace still holds only the earlier conant-gasket-package.zip (65 entries: `conant_bubbles`, `conant_odd`, `conant_classification`, `Conant.lean`, and archived OEIS/Sloane/McIlroy files). Neither the updated package nor `conant_facets.pdf` (referenced at `/mnt/user-data/outputs/...` from your other session) is present here yet, so Theorem 2's strip-shortening step cannot be refereed until you upload it.
- **External repositories (Partially Verified / Unverified):**

   - `lefttosolve2/open-math-agents` is confirmed via public web search as an active Lean 4 problem registry launched November 26, 2026 (Apache-2.0, 5,000+ forks).  [GitHub] [GitHub] [disruptive.observer] However, neither issue #293822 nor its A328078 Lean files were retrieved here, so your/Claude's summary of their December 9 and December 12 proofs is **unverified by me**.
   - **Eppie's gasket notes**, **Prizmic's proof repository**, and the full text of **OEIS A328081** returned no retrievable content in web search and remain **unverified by me**.
   - **Art Terlep's 2026 label/group generalization** remains **unverified**.  [palomar-registry.org]

---

#### Independent Verification of McIlroy's Shape List (Eq. 29) — Critical Referee Catch

I implemented McIlroy's exact recurrence (TR2023-1003, Program 1 / eqs. (1)–(9)), cross-checked it against literal Program 1 at $N=7$ (exact match) and OEIS A328080 through $G_{10}$ (`1, 3, 9, 27, 91, 325, 1201, 4527, 17227, 65929, 252997`), verified all four walls and empty interiors of every facet through $G_7$, and audited all distinct facet shapes in $G_1$–$G_{11}$ against McIlroy's nine classes in eq.  [OEIS] (29) ($R_0 = 1$, $R_k = 2^{k-1}+1$ for $k \ge 1$, horizontal dimension first).

**1. McIlroy's eq. (29) is Verified FALSE — already at $G_4$ and $G_5$, not only on $2R_k \times R_{k+1}$:**

All nine of McIlroy's listed classes do occur in $G_{11}$ (including $2R_k \times R_{k+2}$: $2\times 3, 4\times 5, \dots, 130\times 257$). However, **four** distinct shape sets occur strictly in the interior of $G_n$ and are **absent** from McIlroy's eq. (29):

| Omitted shape / family | First appearance in $G_n$ (bottom-left $(i,j)$, McIlroy coords) | Strictly interior? | Observed instances in $G_{11}$ (count) |
|---|---|---|---|
| **$2R_k \times R_{k+1}$** ($k \ge 1$) | $4\times 3$ in **$G_5$** at $(2,25)$ | Yes | $4\times 3$ (7,142), $6\times 5$ (1,845), $10\times 9$ (483), $18\times 17$ (122), $34\times 33$ (32), $66\times 65$ (7), $130\times 129$ (1) |
| **$1 \times 2R_k$** ($k \ge 1$) | $1\times 4$ in **$G_4$** at $(11,10)$ | Yes | $1\times 4$ (27,119), $1\times 6$ (6,443), $1\times 10$ (1,659), $1\times 18$ (427), $1\times 34$ (107), $1\times 66$ (27), $1\times 130$ (5), $1\times 258$ (1) |
| **$2R_k \times 1$** ($k \ge 1$) | $4\times 1$ in **$G_5$** at $(2,24)$ | Yes | $4\times 1$ (33,738), $6\times 1$ (8,666), $10\times 1$ (2,226), $18\times 1$ (554), $34\times 1$ (138), $66\times 1$ (30), $130\times 1$ (4) |
| **$4 \times 2$** (isolated) | $4\times 2$ in **$G_5$** at $(10,22)$ | Yes | $4\times 2$ (1,144); no $6\times 2$, $10\times 2$, or $6\times 3$ appears in $G_{11}$ |

**2. Direct check on your summary's completeness claim (Referee warning):**

- If `conant_facets.pdf` corrects McIlroy's list **only** by adding $2R_k \times R_{k+1}$ ($4\times 3, 6\times 5, 10\times 9, \dots$) and claims completeness over *all* facets of $G$, **that claim is FALSE**, refuted by the explicit interior counterexamples $1\times 4$ at $(11,10)$ in $G_4$, $4\times 1$ at $(2,24)$ in $G_5$, and $4\times 2$ at $(10,22)$ in $G_5$.
- If `conant_facets.pdf` already includes $1 \times 2R_k$, $2R_k \times 1$, and $4\times 2$ (or restricts eq. (29)'s correction to blocks with both sides $\ge 3$), then **no other shape** occurs anywhere in $G_1$–$G_{11}$ (**Verified** through $G_{11}$; completeness for all $n$ remains **unverified** until Theorem 2 is inspected).
- **Verified behaviour at the $\min(w,h) = 2$ vs. $3$ boundary:**

   - The $4\times 3$ facet at $(2,25)$ in $G_5$ maps inside $[4,12]\times[50,56]$ in $G_6$ to a $6\times 5$ facet at $(5,51)$ flanked by a $6\times 1$ strip at $(5,50)$ and vertical ladder segments $(4,50)$–$(4,55)$ and $(11,50)$–$(11,55)$, confirming McIlroy's Section 6.1 family-growth mechanism for $2R_k \times R_{k+1}$.
   - By contrast, the $4\times 2$ facet at $(10,22)$ in $G_5$ splits inside $[20,28]\times[44,48]$ in $G_6$ into two $3\times 3$ blocks (`(20,45)`, `(25,45)`), one $2\times 3$ (`(23,44)`), two $3\times 1$ strips, and one $2\times 1$ strip—it does **not** seed a family. Likewise $1\times 4$ at $(11,10)$ splits into `2x3, 2x2, 2x3`, and $4\times 1$ at $(2,24)$ splits into `3x1, 2x2, 3x1`. This independently explains why any "starts an infinite family" theorem requires $\min(w,h) \ge 3$.

---

#### Referee Warning on Crediting Open Math Agents Before Local Verification

Before removing the *"if"* on Barker's formula in `conant_bubbles.tex` based on an uncompiled read of `lefttosolve2/open-math-agents`:

1. **You have not compiled their Lean files** (as your note explicitly states). Reading text for absence of `sorry` and extra axioms does **not** establish that the file type-checks cleanly or avoids `#print axioms`-visible loopholes or non-standard imports.
2. **Formalization-fidelity risk (Sourced):** Reporting on `lefttosolve2/open-math-agents` explicitly flags that automated Lean submissions have outpaced human verification of whether the formalized statement faithfully matches the original OEIS definition rather than a subtly altered recurrence.  [GitHub] [disruptive.observer]
3. **Required gate before citing Barker's formula as proved:** Compile their exact commit locally with Lean, run `#print axioms` on the main theorem, and check line-by-line that their Lean definition of the region count is provably equivalent to Conant's dissection / McIlroy's eqs. (1)–(4) (not merely equivalent to the 81-state automaton itself).

Upload the updated `conant-gasket-package.zip` and `conant_facets.pdf` when ready and I will red-team Theorem 2's strip-shortening step and audit the Open Math Agents Lean files directly.
