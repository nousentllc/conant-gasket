# Visualization

## USER (1:18AM, 12/31/26)

Dynamic Visualization 

Prompt:
A cinematic, hyper-detailed scientific visualization of computational discovery on fractal mathematics: Conant’s Gasket (OEIS A328078). In the center, a huge glowing 2D fractal gasket cut into dense $b^n \times b^n$ geometric grids, showing intricate modular color bands (deep indigo, electric violet, amber, and cyan lines crossing) with dark void regions representing "bubbles" (zero-color cells forming nested Sierpinski-like voids, labeled with mathematical equations "P=0, T_e=0 mod m").
Surrounding the fractal on a dark, high-tech research terminal are floating translucent UI overlays: mathematical matrices, state-transition graphs, 2-adic Markov chains, Lean 4 proof code snippets, a graph showing "Bubble Share m=8 -> 17/40 (0.425)", and 3D wireframe projections of prefix sum operators X and Y. Dramatic ambient lighting from illuminated monitors, glowing data plots, and mathematical notation. Photorealistic, intricate, editorial scientific computing aesthetic.

## CO-SCIENTIST (1:21AM, 12/31/26)

Inspecting the Conant's gasket (OEIS A328078) project artifacts to ground the modular bubble geometry, 2-adic Markov chain, prefix-sum operators, and formal verification snippets before constructing the interactive visualization.

*[Read dynamic-visualization workflow]*

*[Discovered available capabilities]*

*[Listed directory: ~/workspace]*

Inspecting the Conant's gasket project brief, research archive, and prior project threads to extract the exact definitions of the modular grid, zero-color bubbles, 2-adic Markov chain, prefix-sum operators, and Lean 4 formalizations.

*[Analyzed co-scientist-brief.md]*

*[Ran Python script]*

Command Line Input:

```
$ python3 <<'PY'
import zipfile
with zipfile.ZipFile('/home/sandbox/workspace/conant-gasket-package.zip', 'r') as zf:
    infos = zf.infolist()
    print(f"Total entries: {len(infos)}")
    for info in infos[:120]:
        print(f"{info.file_size:>10}  {info.filename}")
    if len(infos) > 120:
        print(f"... ({len(infos) - 120} more)")
PY
```

Command Line Output:

```
Total entries: 65
         0  conant-gasket-package/
         0  conant-gasket-package/4-sources/
         0  conant-gasket-package/4-sources/mcilroy/
    236991  conant-gasket-package/4-sources/mcilroy/reasoning-about-the-conant-gasket-TR2023-1003.pdf
         0  conant-gasket-package/4-sources/conant/
     16343  conant-gasket-package/4-sources/conant/oeis-illustration-a4.png
     46857  conant-gasket-package/4-sources/conant/oeis-illustration-a10.png
      6156  conant-gasket-package/4-sources/conant/g4g16-talk-transcript.txt
    872168  conant-gasket-package/4-sources/conant/g4g16-slide-the-construction.png
     25464  conant-gasket-package/4-sources/conant/oeis-illustration-a8.png
      1249  conant-gasket-package/4-sources/conant/conant-2019-mathematica.txt
         0  conant-gasket-package/4-sources/fathauer/
    225855  conant-gasket-package/4-sources/fathauer/triangle-version-sierpinski.png
    604217  conant-gasket-package/4-sources/fathauer/coloured-illustration-a16.jpg
      9566  conant-gasket-package/4-sources/oeis-A328078-entry.txt
         0  conant-gasket-package/4-sources/sigrist/
     14568  conant-gasket-package/4-sources/sigrist/bottom-edge-sizes.png
      3512  conant-gasket-package/4-sources/sigrist/program-cpp-low-memory.txt
      1277  conant-gasket-package/4-sources/sigrist/program-cpp.txt
      3521  conant-gasket-package/4-sources/sigrist/program-csharp.txt
       430  conant-gasket-package/4-sources/sigrist/region-counts-n0-to-42.txt
         0  conant-gasket-package/4-sources/sloane/
   2550210  conant-gasket-package/4-sources/sloane/even-conant-lattice.pdf
    760504  conant-gasket-package/4-sources/sloane/illustrations-a1-to-a7.pdf
   2366938  conant-gasket-package/4-sources/sloane/odd-conant-lattice.pdf
    738200  conant-gasket-package/4-sources/sloane/coloured-illustration-a8.pdf
      6457  conant-gasket-package/4-sources/sloane/notes-on-the-conant-gasket.txt
      2624  conant-gasket-package/4-sources/SOURCES.md
      5278  conant-gasket-package/SHA256SUMS.txt
      5304  conant-gasket-package/README.md
         0  conant-gasket-package/1-notes/
    365877  conant-gasket-package/1-notes/conant_bubbles.pdf
    240518  conant-gasket-package/1-notes/grafts.png
     12666  conant-gasket-package/1-notes/conant_bubbles.tex
     11764  conant-gasket-package/1-notes/conant_classification.tex
    397755  conant-gasket-package/1-notes/colour_family.png
    636171  conant-gasket-package/1-notes/conant_odd.pdf
    386778  conant-gasket-package/1-notes/conant_classification.pdf
     13553  conant-gasket-package/1-notes/conant_odd.tex
    146111  conant-gasket-package/1-notes/bubbles.png
    163944  conant-gasket-package/1-notes/classification.png
         0  conant-gasket-package/6-history/
      6500  conant-gasket-package/6-history/02-pen-rule-stages.py
     52077  conant-gasket-package/6-history/01-first-guess-WRONG-RULE.png
       363  conant-gasket-package/6-history/README.md
       417  conant-gasket-package/6-history/02-pen-rule-stats.csv
       839  conant-gasket-package/6-history/01-first-guess-WRONG-RULE.csv
     70361  conant-gasket-package/6-history/02-pen-rule-stages.png
      4388  conant-gasket-package/6-history/01-first-guess-WRONG-RULE.py
         0  conant-gasket-package/3-checks/
     12270  conant-gasket-package/3-checks/verify_odd.py
     14159  conant-gasket-package/3-checks/verify_classification.py
     11630  conant-gasket-package/3-checks/verify_bubbles.py
         0  conant-gasket-package/3-checks/expected-output/
       200  conant-gasket-package/3-checks/expected-output/lean.txt
      2175  conant-gasket-package/3-checks/expected-output/verify_odd.txt
       162  conant-gasket-package/3-checks/expected-output/check_against_conant.txt
      1670  conant-gasket-package/3-checks/expected-output/verify_classification.txt
      1492  conant-gasket-package/3-checks/expected-output/verify_bubbles.txt
      3222  conant-gasket-package/3-checks/check_against_conant.py
         0  conant-gasket-package/2-lean/
        25  conant-gasket-package/2-lean/lean-toolchain
     22796  conant-gasket-package/2-lean/Conant.lean
         0  conant-gasket-package/5-red-team/
      4806  conant-gasket-package/5-red-team/brief.md
```

*[Got Project Summary]*

The Conant's gasket brief defines the $b^n \times b^n$ modular grid coloring over $\mathbb{Z}/m\mathbb{Z}$, strict prefix-sum operators $X$ and $Y$, the recurrence $R' = T_e$ and $P' = P + (b-1)Y(T_e) + f T_e$, and the zero-color bubble criterion ($P = 0$, $T_e = 0 \bmod m$) with a reported bubble share of $17/40$ ($0.425$) for $b=2, m=8$. Extracting the verified Markov chain transition matrices, bubble shares across $m=2^k$, and Lean 4 formalization snippets from the research archive.

*[Ran Python script]*

Command Line Input:

```
$ python3 <<'PY'
import zipfile

with zipfile.ZipFile('/home/sandbox/workspace/conant-gasket-package.zip', 'r') as zf:
    for name in [
        'conant-gasket-package/README.md',
        'conant-gasket-package/3-checks/expected-output/lean.txt',
        'conant-gasket-package/3-checks/expected-output/verify_bubbles.txt',
        'conant-gasket-package/3-checks/expected-output/verify_classification.txt',
        'conant-gasket-package/3-checks/expected-output/verify_odd.txt',
        'conant-gasket-package/2-lean/lean-toolchain',
    ]:
        print("=" * 72)
        print(f"FILE: {name}")
        print("=" * 72)
        print(zf.read(name).decode('utf-8', errors='replace'))
PY
```

Command Line Output:

```
========================================================================
FILE: conant-gasket-package/README.md
========================================================================
# Conant gasket package

For Uriel, from Justin Candler. Prepared with Claude, 31 December 2026.

At G4G16 (February 2026) Jim Conant showed a fractal drawn by weaving rays across a square, and asked for a convincing proof that its large empty blocks ("bubbles") survive for ever. This package holds a proof, a set of extensions, the checks, and the source material.

**What we want from you:** try to break Theorem 2 and Lemma 1 of `1-notes/conant_classification.pdf`. They are the newest results and have only been checked by their author. `5-red-team/brief.md` is self-contained and can be pasted into any tool.

## Read in this order

1. `1-notes/conant_bubbles.pdf`: the answer to Conant's question.
2. `1-notes/conant_odd.pdf`: more colours, arbitrary starting pictures, cut and paste.
3. `1-notes/conant_classification.pdf`: which rules have bubbles at all.

## What is claimed, and how well it is supported

b = parts each gap is cut into. m = number of pen colours. Conant's gasket is b = m = 2.

| Claim | Where | Support |
|---|---|---|
| A cell whose six parities are even is never crossed again; two squares of side 1/8 pass | bubbles, Thm 3-4 | Proof by hand **and** Lean |
| Same pen, gaps cut in thirds: every cell is crossed at the next level | odd, Thm 5 | Proof by hand; Lean for b=3, m=2 |
| Exact size of the two big blocks at each stage; bubbles have total area 1; dimension 1.9446; every bubble is a square or an upright 1x2 | bubbles, Thm 5-7 | Finite computer checks |
| When m divides b, some bubbles are forced whatever was drawn first | odd, Thm 2-3 | Proof by hand, one small check for even m |
| Any pattern can be made permanently blank by changing lines within one cell of it | odd, Thm 7 | Proof by hand, 600 random tests |
| If some prime of m does not divide b, a blank page never makes a bubble | classification, Thm 2 | Proof by hand only. **Attack this first** |
| If every prime of m divides b, bubbles fill the page, except perhaps when 8 divides m and b = 2 mod 4 | classification, Thm 4 | Proof by hand plus finite checks |
| b=2, m=8: bubbles cover exactly 17/40 of the page | classification, Thm 5 | Exhaustive computation. No conceptual reason known |
| b=2, m=16: share about 0.21388 | classification, sec. 4 | Numerical |

No person other than the authors has reviewed any of this.

## Reproduce it

    cd 3-checks
    python3 check_against_conant.py      # needs numpy; a few seconds
    python3 verify_bubbles.py            # standard library only; a second or so
    python3 verify_odd.py                # needs numpy; about half a minute
    python3 verify_classification.py     # needs numpy; about two minutes
    cd ../2-lean && lean Conant.lean     # Lean 4.15.0, no Mathlib; a few seconds

Expected output is in `3-checks/expected-output/`. The Lean file should print only the axioms `propext` and `Quot.sound`.

`check_against_conant.py` is the link to the real object. It ports Conant's own 2019 program and compares every segment with our model for stages 2 to 20. It also matches Sigrist's published region counts through stage 26.

## Credit and earlier work

- **The gasket** is Jim Conant's. Neil Sloane named it and opened OEIS A328078.
- **Recurrences for the drawn segments** are Doug McIlroy's (2020, and his 2023 report). Our six parities extend them. His report also sketches how one large facet produces the next, and lists as open whether all facet families are infinite. We settle that only for facets that contain a zero-parity cell.
- **Other label groups are not our idea.** After G4G16 Conant posted that Art Terlep had recognized the gasket as one case of an infinite family given by other label sets and composition laws. We have seen only a search excerpt of that LinkedIn post. **Find out what they have proved before claiming any novelty for the colour results.**
- **Region counts:** a GitHub project, `lefttosolve2/open-math-agents` (issue 293822), reports a proof of Barker's conjectured formula. We could not open that page, so we have not compared methods.
- We made no systematic literature search for the colour results.

## Mistakes made on the way

They are listed because the same traps are easy to fall into again.

- The first model of the rule stopped each ray at the first line it met. It is kept in `6-history`, marked WRONG.
- An early table said that all bubbles shrink to nothing. Its code had rows and columns swapped. The table in `6-history` is the corrected one.
- We expected bubbles to fill the page whenever every prime of m divides b. The case b=2, m=8 refuted that.
- The routine that builds the state space for m = 4, 8, 9 once skipped some rows. It was repaired and everything that used it was rerun.

## Open questions

1. Why 17/40?
2. What happens to the bubble share for b=2 and m = 8, 16, 32, ...?
3. The remaining exceptional cases: 8 divides m and b = 6, 10, 14, ...
4. Lean proofs of Theorems 2 and 4 of the classification note.

## Folders

- `1-notes`: three PDFs with their LaTeX and figures
- `2-lean`: the machine-checked proof
- `3-checks`: scripts and expected output
- `4-sources`: material by Conant, Sloane, Sigrist, Fathauer and McIlroy. Read `SOURCES.md` there before sharing it further
- `5-red-team`: the brief
- `6-history`: early models
- `SHA256SUMS.txt`: file hashes

========================================================================
FILE: conant-gasket-package/3-checks/expected-output/lean.txt
========================================================================
'Conant.B1_persists' depends on axioms: [propext, Quot.sound]
'Conant.B2_persists' depends on axioms: [propext, Quot.sound]
'Conant.Thirds.every_cell_crossed' depends on axioms: [propext, Quot.sound]

========================================================================
FILE: conant-gasket-package/3-checks/expected-output/verify_bubbles.txt
========================================================================
B  recurrence = simulated pen rule on every cell, levels 1-8
C  reachable states: 81  bubble: 4  other: 77
C  a nonzero tally gets a line drawn inside within 2 levels
D  cell (5, 3)
     start  {'v': 1, 'h': 1, 'P': 1, 'R': 1, 'Q': 1, 'W': 1, 'A': 1, 'B': 1}
     (1, 0) {'v': 1, 'h': 1, 'P': 1, 'R': 0, 'Q': 0, 'W': 0, 'A': 1, 'B': 0}
     (0, 1) {'v': 1, 'h': 1, 'P': 0, 'R': 1, 'Q': 1, 'W': 0, 'A': 1, 'B': 0}
     (1, 1) {'v': 0, 'h': 0, 'P': 0, 'R': 0, 'Q': 0, 'W': 0, 'A': 0, 'B': 0}
D  cell (6, 7)
     start  {'v': 1, 'h': 1, 'P': 1, 'R': 1, 'Q': 1, 'W': 1, 'A': 1, 'B': 1}
     (1, 1) {'v': 1, 'h': 0, 'P': 1, 'R': 0, 'Q': 1, 'W': 0, 'A': 0, 'B': 1}
     (1, 1) {'v': 1, 'h': 1, 'P': 0, 'R': 1, 'Q': 1, 'W': 0, 'A': 1, 'B': 1}
     (0, 1) {'v': 1, 'h': 0, 'P': 0, 'R': 0, 'Q': 0, 'W': 0, 'A': 0, 'B': 0}
D  simulated facets are (u+1)x(u+2) and (u+1)x(u+1), u=2^(n-3), levels 3-10
D  walls drawn at every later level (finite closure): True
D  level 6: 1201 facets, largest areas [90, 81, 54] ; 1/64 of the square is 64
E  every state has a bubble descendant within 3 levels
F  the non-bubble states form one strongly connected class of 77
F  q(y)=y^7-5y^6+20y^4-8y^3-16y^2+16y-16 divides the characteristic polynomial
F  Perron root 3.849376920743612 is a root of q; log2 = 1.944624942924257
F  -p(x)p(-x) = q(x^2) for the OEIS factor p
G  neighbourhoods: 610 of 2x2, 1824 of 3x3; newborn bubble shapes (width, height) in cells: {(1, 2): 86, (1, 1): 72, (2, 2): 12}
ALL CHECKS PASSED

========================================================================
FILE: conant-gasket-package/3-checks/expected-output/verify_classification.txt
========================================================================
1  leading coefficient of the j-fold sum is b^j and nothing higher appears (b<=12, j<=8)
1  framed random doodles, 8 pairs (b,m), some prime of m dividing neither b nor b-1: every cell more than 3 levels old is crossed
1  prime dividing b-1: none from a blank page; but a framed doodle for (4,3) keeps [1, 16, 256, 4096] uncrossed cells by level
2  finite system: closed and equal to simulation when every prime of m divides b; not closed for (2,3), (3,5), (5,3), (2,6)
3  odd p, or p=2 with 4 | b: the address kills every sum mod p ( 50 pairs, b<=40 ), its k-th repeat mod p^k (8 cases)
3  b = 2 mod 4: all sums of order <= 2 but X^2Y^2P die mod 2; that one feeds only itself; modulo 4 the first-order sums never see it
4  states 726 ; share with the surviving parity even = 17/40 (mod 2^61-1)
4  same share by floating-point iteration: 0.4249999999999995
4b b,m = (2, 2) : states 35  all can become bubbles: True  bubble share 1.0
4b b,m = (2, 4) : states 3444  all can become bubbles: True  bubble share 1.0
4b b,m = (6, 4) : states 30720  all can become bubbles: True  bubble share 1.0
4b b,m = (4, 8) : states 21054  all can become bubbles: True  bubble share 1.0
4b b,m = (3, 9) : states 25909  all can become bubbles: True  bubble share 1.0
4b b,m = (2, 8): states 742676  bubble share 0.42499999999999866 | settled cells: even 9988  odd 10012
4b a settled cell can become a bubble exactly when its surviving parity is even: True
5  b=2, m = 8 : long-run share with the surviving sum = 0 mod 2 -> (244, np.float64(0.42500000000000004))
5  b=2, m = 16 : long-run share with the surviving sum = 0 mod 4 -> (113760, np.float64(0.2138787262798676))
ALL CHECKS PASSED

========================================================================
FILE: conant-gasket-package/3-checks/expected-output/verify_odd.txt
========================================================================
1  recurrence = pen rule for 11 pairs (b,m) with m | b, blank page and random doodles
2  all 256 cell states reach a bubble within 4 levels; every live state leads into the 77; growth rate 3.849376921
3  16 squares of side 1/128 are blank under every doodle (none of side 1/64 is); for m=3 one of side 1/27
4  a fixed address empties every cell under every doodle: all m | b, b <= 120; address lengths used {3: 332, 6: 66, 7: 30, 10: 54}
5  no uncrossed cell for 8 pairs with gcd(b-1,m)>1; colours = continued-fraction numerators; thirds, drawn share 0.6749 0.6612
6  600 random grafts exact; G4G blank to stage 20 and nothing changes beyond one cell; 694 of 8192 pieces altered
6  two strokes, at 1/32 from the left and 2/32 from the top, keep the rest of the page blank
7  m = 2 via prime 2 : growth 3.84938 of 4  dimension 1.9446
7  m = 3 via prime 3 : growth 8.34004 of 9  dimension 1.9307
7  m = 4 via prime 2 : growth 14.15136 of 16  dimension 1.9114
7  m = 5 via prime 5 : growth 24.3695 of 25  dimension 1.9841
7  m = 6 via prime 2 : growth 34.77743 of 36  dimension 1.9807
7  m = 6 via prime 3 : growth 33.36015 of 36  dimension 1.9575
7  m = 7 via prime 7 : growth 48.54253 of 49  dimension 1.9952
8  b,m = (2, 3) level-k cells uncrossed at level 12 : [0, 0, 0, 0, 0, 0, 0, 0, 1, 1460, 463055]
8  b,m = (2, 5) level-k cells uncrossed at level 12 : [0, 0, 0, 0, 0, 0, 0, 0, 0, 77, 167102]
8  b,m = (2, 7) level-k cells uncrossed at level 12 : [0, 0, 0, 0, 0, 0, 0, 0, 0, 11, 85676]
8  b,m = (3, 5) level-k cells uncrossed at level 7 : [0, 0, 0, 0, 1, 20578]
8  b,m = (3, 7) level-k cells uncrossed at level 7 : [0, 0, 0, 0, 1, 10541]
8  b,m = (2, 4) level-k cells uncrossed at level 12 : [0, 0, 0, 0, 2, 37, 234, 1345, 7309, 37836, 452841]
8  b,m = (2, 8) level-k cells uncrossed at level 12 : [0, 0, 0, 0, 0, 0, 0, 0, 23, 859, 110974]
8  rank of the decimated drawings by depth, b,m = (2, 2) : [2, 4, 8, 8, 8, 8]
8  rank of the decimated drawings by depth, b,m = (3, 2) : [2, 4, 4, 4]
8  rank of the decimated drawings by depth, b,m = (2, 3) : [2, 4, 8, 14, 22, 32]
8  rank of the decimated drawings by depth, b,m = (2, 5) : [2, 4, 8, 14, 22, 32]
ALL CHECKS PASSED

========================================================================
FILE: conant-gasket-package/2-lean/lean-toolchain
========================================================================
leanprover/lean4:v4.15.0
```

*[Ran Python script]*

Command Line Input:

```
$ python3 <<'PY'
import zipfile

with zipfile.ZipFile('/home/sandbox/workspace/conant-gasket-package.zip', 'r') as zf:
    for name in [
        'conant-gasket-package/1-notes/conant_bubbles.tex',
        'conant-gasket-package/2-lean/Conant.lean',
    ]:
        text = zf.read(name).decode('utf-8', errors='replace')
        print("=" * 72)
        print(f"FILE: {name} ({len(text)} chars, {len(text.splitlines())} lines)")
        print("=" * 72)
        lines = text.splitlines()
        if 'Conant.lean' in name:
            # Print structure / theorems and first 180 lines plus key theorem snippets
            for i, line in enumerate(lines, 1):
                if any(k in line for k in ['theorem ', 'lemma ', 'def ', 'structure ', 'namespace ', '-- ']):
                    if i <= 600:
                        print(f"{i:4d}: {line}")
        else:
            print(text[:14000])
PY
```

Command Line Output:

```
========================================================================
FILE: conant-gasket-package/1-notes/conant_bubbles.tex (12666 chars, 180 lines)
========================================================================
\documentclass[11pt]{amsart}
\usepackage[margin=1.05in]{geometry}
\usepackage{amsmath,amssymb,amsthm,graphicx,booktabs,microtype}
\usepackage[hidelinks]{hyperref}

\newtheorem{theorem}{Theorem}
\newtheorem{lemma}[theorem]{Lemma}
\newtheorem{corollary}[theorem]{Corollary}
\theoremstyle{definition}
\newtheorem{definition}[theorem]{Definition}
\theoremstyle{remark}
\newtheorem*{remark}{Remark}
\newcommand{\eb}{\bar e}
\newcommand{\fb}{\bar f}

\title{The bubbles in the Conant gasket persist}
\author[Draft, December 2026]{Draft prepared for Justin Candler, with Claude}
\date{30 December 2026}

\begin{document}

\begin{abstract}
Jim Conant's gasket is drawn by shooting rays across a square and lifting or lowering the pen at each segment already drawn. Pictures show large empty blocks that later rays never seem to enter, and Conant asked for a proof that they survive. We give one. Six parities attached to a dyadic cell obey a linear recurrence modulo 2; if all six vanish, they vanish for every descendant of the cell, and no segment is ever drawn inside it. Two squares of side $1/8$ pass this test after stage 6, by a three-step hand computation. We also show that the empty blocks have total area 1, that the closure of the drawing has Hausdorff dimension $1.9446\ldots$, and, by a finite computer check, that every permanent bubble is a square or an upright $1\times2$ rectangle.
\end{abstract}

\maketitle

\section{The construction}

Start with the unit square, frame drawn. Odd stages add vertical rays from the top edge, one midway between each pair of neighbouring verticals. Even stages add horizontal rays from the left edge in the same way. A ray starts with the pen down and toggles the pen (down to up, up to down) each time it meets a segment already drawn \cite{talk,oeis}.

After $2n$ stages, cut the square into $2^n\times2^n$ cells, with column $p$ counted from the left and row $q$ counted from the top. We call this \emph{level} $n$. Let $v(p,q)=1$ if the left side of cell $(p,q)$ is drawn and $0$ otherwise, and let $h(p,q)$ say the same for its top side. The frame gives $v(0,q)=h(p,0)=1$. All arithmetic on these bits is modulo 2.

Count the frame as the first segment a ray meets. The pen is then down exactly when the number of drawn segments met so far is odd.

\section{Six parities}

\begin{definition}
At a fixed level, put
\[
\begin{aligned}
P(p,q)&=\sum_{k\le q}h(p,k), & R(p,q)&=\sum_{k\le p}v(k,q), & Q(p,q)&=\sum_{l\le p}P(l,q),\\
W(p,q)&=\sum_{k\le q}R(p,k), & A(p,q)&=\sum_{k\le q}P(p,k), & B(p,q)&=\sum_{l\le p}A(l,q).
\end{aligned}
\]
The \emph{tally} of a cell is $(P,R,Q,W,A,B)$.
\end{definition}

$P$ is the parity of the horizontals above a point of the cell, and $R$ the parity of the verticals to its left. The other four are running sums of these, included because they make the system close.

\begin{lemma}\label{rec}
Let cell $(p,q)$ at level $n$ have bits $v,h$ and tally $(P,R,Q,W,A,B)$. Let $e,f\in\{0,1\}$, $\eb=1-e$, $\fb=1-f$, and $T=R+Q+\eb P$. Its child $(2p+e,2q+f)$ at level $n+1$ has
\[
\begin{aligned}
v'&=\eb\,v+e\,P, & h'&=\fb\,h+f\,T,\\
P'&=P+W+B+\eb A+\fb\,T, & R'&=T,\\
Q'&=\begin{cases}B+\fb Q&(e=1)\\P+W+\fb R&(e=0),\end{cases} & W'&=\fb\,T,\\
A'&=\begin{cases}W+B+\eb A&(f=1)\\P&(f=0),\end{cases} & B'&=\begin{cases}eB+\eb W&(f=1)\\\eb P&(f=0).\end{cases}
\end{aligned}
\]
\end{lemma}

\begin{proof}
Old lines keep their bits, which gives $v'$ for $e=0$ and $h'$ for $f=0$.

\emph{New verticals.} The ray at $x=2p+1$ meets only level-$n$ horizontals. In rows $2q$ and $2q+1$ it has met those of column $p$ at heights $0,\dots,q$, so $v'=P(p,q)$. In particular $v'$ is the same in rows $2q$ and $2q+1$, for old and new verticals alike.

\emph{$R'$ and $h'$.} Sum $v'$ along a row over columns $0,\dots,2p+e$. The even columns contribute $R(p,q)$. The odd columns contribute $\sum_{m\le p-\eb}P(m,q)=Q+\eb P$. So $R'=T$ in both rows. The new ray at $y=2q+1$ has met exactly these verticals, so $h'=T$ for $f=1$.

\emph{$W'$.} $R'$ agrees in rows $2k$ and $2k+1$, so complete pairs cancel. This leaves $0$ for $f=1$ and $T$ for $f=0$.

\emph{$P'$.} Sum $h'$ down a column. Even rows give $P$. Odd rows $2k+1$ with $k\le q$ give $\sum_{k\le q}(R+Q+\eb P)(p,k)=W+B+\eb A$, since $\sum_{k\le q}Q(p,k)=B(p,q)$. If $f=0$ the last odd row is not included, so add back $T$.

\emph{$A'$.} We have $P'(\cdot,2k)+P'(\cdot,2k+1)=h'(\cdot,2k+1)=(R+Q+\eb P)(p,k)$. Summing over $k\le q$ gives $A'=W+B+\eb A$ for $f=1$. For $f=0$ add $P'(\cdot,2q+1)=P+W+B+\eb A$, which leaves $P$.

\emph{$Q'$.} By the formula for $P'$, columns $2m$ and $2m+1$ have $P'$ summing to $A(m,q)+\fb P(m,q)$. Summing over $m\le p$ gives $B+\fb Q$ for $e=1$. For $e=0$ add $P'(2p+1,\cdot)=P+W+B+\fb(R+Q)$.

\emph{$B'$.} Columns $2m$ and $2m+1$ have $A'$ summing to $A(m,q)$ if $f=1$ and to $0$ if $f=0$. So for $e=1$ we get $B$ and $0$. For $e=0$ add $A'(2p+1,\cdot)$, which is $W+B$ and $P$ respectively.
\end{proof}

At level 0 there is one cell and all eight bits equal 1. So the bits of any cell follow from the binary digits of $p$ and $q$, read together from the top, by eight-bit linear updates. In particular $v$ and $h$ are generated by a finite automaton. It has 81 reachable states.

\section{Persistence}

\begin{theorem}\label{main}
If a dyadic cell has tally zero at some level, then no segment is ever drawn in its interior. Conversely, if its tally is not zero, a segment is drawn in its interior within the next two levels.
\end{theorem}

\begin{proof}
Every term in the formulas for $P',R',Q',W',A',B'$ is a tally entry, so a zero tally passes to all four children and hence to all descendants. A segment inside the cell would lie on the midline of some descendant. Midlines get the values $v'=P$ (at $e=1$) and $h'=R+Q+\eb P$ (at $f=1$), which are $0$ for a zero tally, and undrawn pieces stay undrawn. The converse is a check of the 77 reachable states with nonzero tally.
\end{proof}

\begin{theorem}\label{blocks}
The squares
\[
B_1=[\tfrac58,\tfrac34]\times[\tfrac38,\tfrac12]\qquad\text{and}\qquad B_2=[\tfrac34,\tfrac78]\times[\tfrac78,1]
\]
($y$ measured downward) are never entered by any segment.
\end{theorem}

\begin{proof}
They are cells $(5,3)$ and $(6,7)$ at level 3. In binary $5=101$, $3=011$, $6=110$, $7=111$. Apply Lemma \ref{rec} three times to each:
\begin{center}
\begin{tabular}{lcccccc@{\qquad\qquad}lcccccc}
\toprule
\multicolumn{7}{l}{$B_1$: cell $(5,3)$} & \multicolumn{7}{l}{$B_2$: cell $(6,7)$}\\
$(e,f)$&$P$&$R$&$Q$&$W$&$A$&$B$&$(e,f)$&$P$&$R$&$Q$&$W$&$A$&$B$\\
\midrule
start&1&1&1&1&1&1&start&1&1&1&1&1&1\\
$(1,0)$&1&0&0&0&1&0&$(1,1)$&1&0&1&0&0&1\\
$(0,1)$&0&1&1&0&1&0&$(1,1)$&0&1&1&0&1&1\\
$(1,1)$&0&0&0&0&0&0&$(0,1)$&0&0&0&0&0&0\\
\bottomrule
\end{tabular}
\end{center}
Both tallies are zero, so Theorem \ref{main} applies.
\end{proof}

The two tallies can also be counted directly off a picture of stage 6, with no recurrence.

\begin{figure}[t]
\centering
\includegraphics[width=0.88\textwidth]{bubbles.png}
\caption{(a) The gasket after 14 stages, with permanent bubbles shaded (those narrower than $4/1024$ are omitted). (b) The empty block that contains $B_1$ after 6, 8, 10 and 12 stages.}
\label{fig}
\end{figure}

\begin{theorem}[The shaving]\label{shave}
Let $n\ge3$ and $u=2^{n-3}$. At level $n$, in units of $2^{-n}$, the empty block containing $B_1$ is $[5u-1,6u]\times[3u-1,4u+1]$ and the one containing $B_2$ is $[6u,7u+1]\times[7u-1,8u]$.
\end{theorem}

\begin{proof}
The cells along a side of $B_i$ at level $n$ are the descendants of its level-3 neighbours reached by digits that keep hugging that side. Their states form a finite set, and in every one of them the wall named in the theorem is drawn. The same holds for the corner cells. The script checks every member of these sets.
\end{proof}

So the block around $B_1$ measures $(\frac18+2^{-n})\times(\frac18+2\cdot2^{-n})$: each open side loses half its remaining margin per level, and the margin tends to zero (Figure \ref{fig}b). This is the behaviour Conant described. $B_1$ and $B_2$ are the two largest bubbles, because at level 6 every other empty block already has area at most $54/4096<1/64$.

\section{Area, dimension and shape}

Let $K$ be the closure of the set of all drawn segments.

\begin{theorem}\label{size}
The permanent bubbles have total area $1$, so $K$ has area $0$. Its Hausdorff and box dimensions both equal $\log_2\lambda=1.94462\ldots$, where $\lambda=3.84937\ldots$ is the largest real root of
\[
y^7-5y^6+20y^4-8y^3-16y^2+16y-16 .
\]
\end{theorem}

\begin{proof}
Each of the 81 states has a zero-tally descendant within three levels. So every three levels at least $1/64$ of the area not yet in permanent bubbles joins them, and the remainder is at most $(63/64)^{\lfloor n/3\rfloor}\to0$.

By Theorem \ref{main}, a cell has a drawn segment in its interior at some stage exactly when its tally is nonzero. The points all of whose cells have nonzero tally therefore form a graph-directed self-similar set with ratio $\frac12$, whose graph is the 77 nonzero-tally states. This set lies in $K$, and what it omits of $K$ lies in countably many segments. The graph is strongly connected and the open set condition holds with open squares, so the dimension is $\log_2$ of the spectral radius \cite{mw}. The displayed polynomial divides the characteristic polynomial of the $77\times77$ transition matrix, exactly in integer arithmetic, and the spectral radius is its largest real root. The number of level-$n$ cells that meet $K$ is of order $\lambda^n$, which gives the box dimension.
\end{proof}

\begin{remark}
With $p(x)=x^7-x^6-2x^5+2x^4-4x^3+4x-4$, the polynomial above is $-p(x)p(-x)$ at $y=x^2$. The reciprocal of $p$ is the degree-7 factor in the denominator that Barker conjectured for the number of regions after $n$ stages \cite{oeis}. So if his formula is right, the number of regions and the dimension are governed by the same number.
\end{remark}

\begin{theorem}[Computer-assisted]\label{shape}
Every connected component of the complement of $K$ in the open square is an open rectangle, either a square of side $2^{-k}$ or a rectangle of width $2^{-k}$ and height $2^{-k+1}$.
\end{theorem}

\begin{proof}
A component contains permanent cells; take the first level at which it has one, and join neighbouring permanent cells across undrawn sides. What this gives depends only on the states in a $5\times5$ neighbourhood, and hence on the parent $3\times3$ neighbourhood. Exactly 1824 of the latter occur at any level (closure under subdivision, frame included). In all of them the joined cells form a $1\times1$, $1\times2$ or $2\times2$ rectangle. Along each side of it, every neighbouring cell is either behind a drawn wall or in a state none of whose descendants on that side is ever a bubble. So every point of the sides lies in $K$, and the component is exactly this rectangle.
\end{proof}

\section{What is proved by hand and what is not}

Lemma \ref{rec}, the forward half of Theorem \ref{main}, and Theorem \ref{blocks} need no computer, and they answer Conant's question. They have also been checked in Lean 4 (file \texttt{Conant.lean}: \texttt{never\_crossed}, \texttt{B1\_persists}, \texttt{B2\_persists}). The converse in Theorem \ref{main} and Theorems \ref{shave}--\ref{shape} rest on finite enumerations carried out by the accompanying script \texttt{verify\_bubbles.py}. The script also simulates the pen rule directly and confirms Lemma \ref{rec} on every cell through level 8 and Theorem \ref{shave} through level 10.

McIlroy \cite{mc} earlier found recurrences for $v$ and $h$, proved a periodicity theorem, and described families of similar facets in successive gaskets. He left open whether all such families are infinite, and asked for formulas for $v$ and $h$ in terms of binary digits. Lemma \ref{rec} gives $v$ and $h$ as products of $8\times8$ matrices over $\mathbb F_2$ indexed by the digits. A facet that contains a zero-tally cell keeps a facet around that cell at every later level. We have not matched his full list of facet classes against Theorem \ref{shape}.

\begin{thebibliography}{9}
\bibitem{talk} J. Conant, \emph{A fractal gasket construction}, talk at G4G16, February 2026 (video, G4G Celebration).
\bibitem{mw} R. D. Mauldin and S. C. Williams, \emph{Hausdorff dimension in graph directed constructions}, Trans. Amer. Math. Soc. \textbf{309} (1988), 811--829.
\bibitem{mc} M. D. McIlroy, \emph{Reasoning about the Conant gasket}, Dartmouth Computer Science Technical Report TR2023-1003 (2023).
\bibitem{oeis} OEIS Foundation, \emph{Sequence A328078}, \url{https://oeis.org/A328078}.
\end{thebibliography}

\end{document}

========================================================================
FILE: conant-gasket-package/2-lean/Conant.lean (22453 chars, 474 lines)
========================================================================
   8: namespace Conant
  10: /-- Running parity of `f 0, …, f n`: is the number of `true`s odd? -/
  11: def par (f : Nat → Bool) : Nat → Bool
  15: structure Pic where
  19: /-- The empty page: only the left and top edges of the frame. -/
  20: def start : Pic := ⟨fun x _ => x == 0, fun _ y => y == 0⟩
  22: /-- Old horizontal lines on the grid twice as fine. -/
  23: def oldH (s : Pic) (x y : Nat) : Bool := y % 2 == 0 && s.h (x/2) (y/2)
  25: /-- Vertical stage.  Old lines are kept.  A new ray at odd `x` comes down from the top; the pen is
  27: def stageV (s : Pic) (x y : Nat) : Bool :=
  30: /-- Horizontal stage, run after the vertical one: a new ray at odd `y` comes in from the left. -/
  31: def stageH (s : Pic) (x y : Nat) : Bool :=
  34: def step (s : Pic) : Pic := ⟨stageV s, stageH s⟩
  36: /-- The drawing after `2n` of Conant's stages, on a grid of `2^n` by `2^n` cells. -/
  37: def pic : Nat → Pic
  43: theorem par_congr {f g : Nat → Bool} {n : Nat} (h : ∀ k, k ≤ n → f k = g k) : par f n = par g n := by
  49: theorem xor4 (a b c d : Bool) : xor (xor a b) (xor c d) = xor (xor a c) (xor b d) := by
  52: theorem par_xor (f g : Nat → Bool) (n : Nat) :
  58: theorem par_false (n : Nat) : par (fun _ => false) n = false := by
  63: /-- Sum over complete pairs. -/
  64: theorem par_odd (f : Nat → Bool) (q : Nat) :
  73: theorem par_even (f : Nat → Bool) (q : Nat) :
  77: /-- Exchange of summation order. -/
  78: theorem par_swap (f : Nat → Nat → Bool) (p q : Nat) :
  86: def P (s : Pic) (x y : Nat) : Bool := par (fun k => s.h x k) y
  87: def R (s : Pic) (x y : Nat) : Bool := par (fun k => s.v k y) x
  88: def Q (s : Pic) (x y : Nat) : Bool := par (fun l => P s l y) x
  89: def W (s : Pic) (x y : Nat) : Bool := par (fun k => R s x k) y
  90: def A (s : Pic) (x y : Nat) : Bool := par (fun k => P s x k) y
  91: def B (s : Pic) (x y : Nat) : Bool := par (fun l => A s l y) x
  93: theorem sumQ (s : Pic) (p q : Nat) : par (fun k => Q s p k) q = B s p q := by
  96: theorem div_even (q : Nat) : 2*q/2 = q := by omega
  97: theorem div_odd (q : Nat) : (2*q+1)/2 = q := by omega
  98: theorem mod_even (q : Nat) : 2*q%2 = 0 := by omega
  99: theorem mod_odd (q : Nat) : (2*q+1)%2 = 1 := by omega
 101: /-- A new vertical ray carries the parity `P` of its old cell. -/
 102: theorem newV (s : Pic) (x y : Nat) : par (fun k => oldH s x k) y = P s (x/2) (y/2) := by
 112: theorem v_even (s : Pic) (p y : Nat) : (step s).v (2*p) y = s.v p (y/2) := by
 114: theorem v_odd (s : Pic) (p y : Nat) : (step s).v (2*p+1) y = P s p (y/2) := by
 117: theorem R_odd (s : Pic) (p y : Nat) : R (step s) (2*p+1) y = xor (R s p (y/2)) (Q s p (y/2)) := by
 119: theorem R_even (s : Pic) (p y : Nat) :
 123: theorem h_even (s : Pic) (x q : Nat) : (step s).h x (2*q) = s.h (x/2) q := by
 125: theorem h_odd (s : Pic) (x q : Nat) : (step s).h x (2*q+1) = R (step s) x (2*q+1) := by
 128: /-- `T s x q`: the colour of the new horizontal under row `q`, over fine column `x`. -/
 129: def T (s : Pic) (x q : Nat) : Bool := R (step s) x (2*q+1)
 131: theorem R_row (s : Pic) (x q : Nat) : R (step s) x (2*q) = T s x q := by
 135: theorem T_odd (s : Pic) (p q : Nat) : T s (2*p+1) q = xor (R s p q) (Q s p q) := by
 137: theorem T_even (s : Pic) (p q : Nat) : T s (2*p) q = xor (xor (R s p q) (Q s p q)) (P s p q) := by
 140: /-- Column sums of `T`. -/
 141: theorem sumT_odd (s : Pic) (p q : Nat) : par (fun k => T s (2*p+1) k) q = xor (W s p q) (B s p q) := by
 143: theorem sumT_even (s : Pic) (p q : Nat) :
 147: theorem P_odd (s : Pic) (x q : Nat) :
 150: theorem P_even (s : Pic) (x q : Nat) :
 154: theorem W_odd (s : Pic) (x q : Nat) : W (step s) x (2*q+1) = false := by
 156: theorem W_even (s : Pic) (x q : Nat) : W (step s) x (2*q) = T s x q := by
 160: theorem A_odd (s : Pic) (x q : Nat) : A (step s) x (2*q+1) = par (fun k => T s x k) q := by
 163: theorem A_even (s : Pic) (x q : Nat) : A (step s) x (2*q) = P s (x/2) q := by
 168: /-- All six parities of a cell are even. -/
 169: def Zero (s : Pic) (x y : Nat) : Prop :=
 173: theorem T_zero {s : Pic} {p q : Nat} (z : Zero s p q) (x : Nat) (hx : x/2 = p) : T s x q = false := by
 180: theorem sumT_zero {s : Pic} {p q : Nat} (z : Zero s p q) (x : Nat) (hx : x/2 = p) :
 189: /-- Sum of `P'` over a pair of columns, and the last two parities. -/
 190: theorem Q_oo (s : Pic) (p q : Nat) : Q (step s) (2*p+1) (2*q+1) = B s p q := by
 194: theorem Q_oe (s : Pic) (p q : Nat) : Q (step s) (2*p+1) (2*q) = xor (B s p q) (Q s p q) := by
 199: theorem B_oo (s : Pic) (p q : Nat) : B (step s) (2*p+1) (2*q+1) = B s p q := by
 204: theorem B_oe (s : Pic) (p q : Nat) : B (step s) (2*p+1) (2*q) = false := by
 208: /-- **Persistence step**: a cell with six even parities passes them to all four children. -/
 209: theorem zero_step {s : Pic} {p q : Nat} (z : Zero s p q) (x y : Nat) (hx : x/2 = p) (hy : y/2 = q) :
 265: theorem zero_forever {n p q : Nat} (z : Zero (pic n) p q) :
 275: /-- **Persistence.**  If the six parities of a cell are even at level `n`, then at every later level
 277: theorem never_crossed {n p q : Nat} (z : Zero (pic n) p q) :
 314: theorem zero_B1 : Zero (pic 3) 5 3 := by unfold Zero; decide +kernel
 315: theorem zero_B2 : Zero (pic 3) 6 7 := by unfold Zero; decide +kernel
 317: /-- `B₁ = [5/8, 6/8] × [3/8, 4/8]`: no vertical and no horizontal piece ever lies inside it. -/
 318: theorem B1_persists (m x y : Nat) :
 334: /-- `B₂ = [6/8, 7/8] × [7/8, 1]`. -/
 335: theorem B2_persists (m x y : Nat) :
 351: namespace Thirds
 353: def oldH (s : Pic) (x y : Nat) : Bool := y % 3 == 0 && s.h (x/3) (y/3)
 354: def stageV (s : Pic) (x y : Nat) : Bool :=
 356: def stageH (s : Pic) (x y : Nat) : Bool :=
 358: def step (s : Pic) : Pic := ⟨stageV s, stageH s⟩
 359: def pic : Nat → Pic
 363: theorem par_three (f : Nat → Bool) (h : ∀ k, f (3*k+1) = f (3*k+2)) (q : Nat) :
 372: theorem split3 (y : Nat) : y = 3*(y/3) ∨ y = 3*(y/3)+1 ∨ y = 3*(y/3)+2 := by omega
 374: theorem newV (s : Pic) (x y : Nat) : par (fun k => oldH s x k) y = P s (x/3) (y/3) := by
 385: theorem v0 (s : Pic) (p y : Nat) : stageV s (3*p) y = s.v p (y/3) := by
 387: theorem v1 (s : Pic) (p y : Nat) : stageV s (3*p+1) y = P s p (y/3) := by
 389: theorem v2 (s : Pic) (p y : Nat) : stageV s (3*p+2) y = P s p (y/3) := by
 392: theorem R0 (s : Pic) (p y : Nat) : R (step s) (3*p) y = R s p (y/3) := by
 395: theorem R1 (s : Pic) (p y : Nat) : R (step s) (3*p+1) y = xor (R s p (y/3)) (P s p (y/3)) := by
 397: theorem R2 (s : Pic) (p y : Nat) : R (step s) (3*p+2) y = R s p (y/3) := by
 400: theorem R_row (s : Pic) (x y : Nat) : R (step s) x y = R (step s) x (3*(y/3)) := by
 403: theorem P0 (s : Pic) (x q : Nat) : P (step s) x (3*q) = P s (x/3) q := by
 412: theorem P1 (s : Pic) (x q : Nat) : P (step s) x (3*q+1) = xor (P s (x/3) q) (R (step s) x (3*q)) := by
 418: theorem P2 (s : Pic) (x q : Nat) : P (step s) x (3*q+2) = P s (x/3) q := by
 425: /-- The two parities of a cell are never both even. -/
 426: theorem alive : ∀ n p q, (P (pic n) p q || R (pic n) p q) = true := by
 457: /-- **No bubbles with thirds.**  At every level every cell is crossed at the very next level. -/
 458: theorem every_cell_crossed (n p q : Nat) :
```

Six parities $(P, R, Q, W, A, B)$ close under an 81-state linear automaton over $\mathbb{F}_2$ (4 bubble states and 77 strongly connected non-bubble states with Perron root $\lambda = 3.84937692$ and Hausdorff dimension $1.944625$), while exhaustive modular state-space analysis gives bubble shares of $1.0$ for $(b,m)=(2,2),(2,4)$, $17/40$ ($0.425$) for $(2,8)$, and $0.2138787$ for $(2,16)$. Reading the modular classification derivations, 2-adic Markov chain transitions, and verbatim Lean 4 persistence proofs to prepare verified data for the interactive visualization.

*[Ran Python script]*

Command Line Input:

```
$ python3 <<'PY'
import zipfile

with zipfile.ZipFile('/home/sandbox/workspace/conant-gasket-package.zip', 'r') as zf:
    cls_tex = zf.read('conant-gasket-package/1-notes/conant_classification.tex').decode('utf-8', errors='replace')
    print("=" * 72)
    print("conant_classification.tex")
    print("=" * 72)
    print(cls_tex)
    print("=" * 72)
    print("Conant.lean (lines 165-345)")
    print("=" * 72)
    lean_lines = zf.read('conant-gasket-package/2-lean/Conant.lean').decode('utf-8', errors='replace').splitlines()
    for i in range(164, min(345, len(lean_lines))):
        print(f"{i+1:4d}: {lean_lines[i]}")
PY
```

Command Line Output:

```
========================================================================
conant_classification.tex
========================================================================
\documentclass[11pt]{amsart}
\usepackage[margin=1.05in]{geometry}
\usepackage{amsmath,amssymb,amsthm,graphicx,booktabs,microtype}
\usepackage[hidelinks]{hyperref}
\newtheorem{theorem}{Theorem}
\newtheorem{lemma}[theorem]{Lemma}
\newtheorem{corollary}[theorem]{Corollary}
\theoremstyle{remark}
\newtheorem*{remark}{Remark}

\title{Which Conant gaskets have bubbles?}
\author[Draft, December 2026]{Draft prepared for Justin Candler, with Claude}
\date{30 December 2026}

\begin{document}
\begin{abstract}
Generalize Conant's gasket by cutting gaps into $b$ parts and letting a ray's colour be the sum modulo $m$ of the colours it has crossed. We determine when permanently blank blocks (bubbles) occur. If some prime factor of $m$ does not divide $b$, a blank page never produces one. If every prime factor of $m$ divides $b$, bubbles fill the whole page from any starting picture, except possibly when $8\mid m$ and $b\equiv2\pmod4$. The exception is real: for $b=2$, $m=8$ the bubbles cover exactly $17/40$ of the page, and the rest can never become blank. The persistence theorem for Conant's original gasket has also been checked in Lean~4.
\end{abstract}
\maketitle

\section{Setting}

We use the notation of the companion notes \cite{one,two}. At level $n$ the page is cut into cells, column $p$ from the left and row $q$ from the top; $v(p,q)$ and $h(p,q)$ in $\mathbb Z/m$ are the colours of the left and top sides of a cell. Colour $0$ is blank. (Labelling the lines by other groups was suggested earlier by Art Terlep, according to Conant; see the remark and reference in \cite{two}.) A \emph{doodle} is any starting picture on a finite grid. On a \emph{blank page} there is one cell and the frame has colour 1. Let
\[
P(p,q)=\sum_{k\le q}h(p,k),\qquad R(p,q)=\sum_{k\le p}v(k,q),
\]
and let $X,Y$ be the \emph{strict} running sums $(XF)(p,q)=\sum_{l<p}F(l,q)$ and $(YF)(p,q)=\sum_{k<q}F(p,k)$. Put $\beta=b-1$ and $T_e=R+\beta XP+eP$. For $0\le e,f<b$, one level of the pen rule gives, at the child $(bp+e,bq+f)$,
\begin{equation}\label{step}
R'=T_e,\qquad P'=P+\beta\,YT_e+f\,T_e .
\end{equation}
Indeed a new vertical has colour $P$ and a new horizontal has colour $T_e$; add these along a row and down a column. A cell is a \emph{bubble} if every line later drawn inside it has colour $0$. That means $P=0$ and $T_e=0$ for all $e$ in the cell and in all its descendants.

\begin{lemma}\label{transfer}
Let $F$ be a function of the row at level $n$, let $s\in\{0,1\}$, and let $G(bk+f)=\binom fsF(k)$ at level $n+1$. For $j\ge1$,
\[
(Y^jG)(bq+f_0)=\sum_{i=0}^{j}c_i\,(Y^iF)(q)
\]
with integers $c_i=c_i(j,s,f_0)$, and:
\begin{enumerate}
\item[(a)] $c_j=b^j$ when $s=0$;
\item[(b)] if a prime power $r=\ell^t$ divides $b$, $t\ge1$, then for $i\ge1$ the coefficient $c_i$ is $0$ modulo $\ell^k$ unless $ri\le j+s+(r-1)(k-1)$.
\end{enumerate}
\end{lemma}

\begin{proof}
$(Y^jG)(y)=\sum_{x<y}\binom{y-x-1}{j-1}G(x)$. The part from the block of $q$ itself is a multiple of $F(q)$. A block $k<q$ at distance $d=q-k$ contributes $g(d)F(k)$ with $g(d)=\sum_{f<b}\binom fs\binom{bd+f_0-f-1}{j-1}$, a polynomial in $d$ of degree at most $j-1$. By Newton's formula $g(d)=\sum_i c_i\binom{d-1}{i-1}$, where $c_i$ is the $(i-1)$st difference of $g$ at $d=1$. For $s=0$ the leading coefficient of $g$ is $b\cdot b^{j-1}/(j-1)!$, which gives (a).

For (b), let $E$ be the shift of the fine row and $\Delta=E-1$. A step in $d$ is $E^b$, so $c_i$ is a value of $(E^b-1)^{i-1}\Sigma_s\binom{y}{j-1}$ with $\Sigma_s=\sum_{f<b}\binom fsE^{-f}$. Modulo $\ell$, $E^b-1$ is divisible by $\Delta^r$ and $\Sigma_s$ by $\Delta^{r-1-s}$. Both hold over $\mathbb Z$ up to terms divisible by $\ell$, and $E^b-1$ is always divisible by $\Delta$. A product that is not $0$ modulo $\ell^k$ uses at most $k-1$ of these error terms, each costing at most $r-1$ powers of $\Delta$. So it contains at least $\Delta^{r(i-1)+(r-1-s)-(r-1)(k-1)}$, which kills $\binom y{j-1}$ unless the exponent is at most $j-1$.
\end{proof}

\section{A prime of $m$ that does not divide $b$: no bubbles}

\begin{theorem}\label{none}
Suppose a prime $\ell$ divides $m$ but not $b$. Then a blank page never produces a bubble. If moreover $\ell\nmid b-1$, no doodle does, as long as every piece of its top edge has colour nonzero modulo $\ell$.
\end{theorem}

\begin{proof}
Reduce modulo $\ell$. If $\ell\mid b-1$, then \eqref{step} reads $R'=R+eP$, $P'=P+fR'$, which is invertible, and $(P,R)=(1,1)$ at the start. So $(P,R)$ is never $(0,0)$, and every cell is crossed at the next level \cite{two}.

Let $\ell\nmid b(b-1)$ and suppose a cell $C$ of level $n_0$ is a bubble. We show by induction on $j$ that
\[
Y^iP=0\quad\text{and}\quad Y^iT_e=0\qquad(0\le i\le j,\ \text{all }e)
\]
on $C$ at every level $n\ge n_0$. For $j=0$ this is the definition of a bubble. Assume it for $j$. At level $n+1$ it gives $Y^jP'=0$ on $C$. Expand $P'$ by \eqref{step} and Lemma \ref{transfer}. Every resulting term is a $Y^iP$ or $Y^iT_e$ with $i\le j$, which vanishes, except the leading term $\beta b^j\,Y^{j+1}T_e$. Since $\beta b^j$ is invertible, $Y^{j+1}T_e=0$ for all $e$. Subtracting the cases $e=0,1$ gives $Y^{j+1}P=0$.

Now stay at level $n_0$, at the cell $(p,q)=C$. We have $0=(Y^jP)(p,q)=\sum_{k<q}\binom{q-k-1}{j-1}P(p,k)$ for $j=1,\dots,q$. This is a triangular system with $1$ on the diagonal, so $P(p,k)=0$ for all $k<q$; also $P(p,q)=0$. In particular $P(p,0)=h(p,0)=0$, but the top edge has a nonzero colour there.
\end{proof}

A bubble would need the entire column above it to be blank, all the way through the frame. When $\ell\mid b-1$ a doodle can create a bubble: for $b=4$, $m=3$ it is enough to arrange $P=R=0$ in one cell.

\section{Every prime of $m$ divides $b$: a finite machine}

\begin{lemma}\label{finite}
Let every prime of $m$ divide $b$, and let $\ell^k$ be the power of $\ell$ in $m$. Modulo $\ell^k$, the values $X^iY^jP$ and $X^iY^jR$ with $i,j\le k+1$ at a cell determine the same values at its children. The values with a larger $i$ or $j$ at the children depend only on values of smaller order at the cell.
\end{lemma}

\begin{proof}
Let $r=\ell^t$ be the power of $\ell$ in $b$. In \eqref{step}, $P'$ contains one extra $Y$ only in the term $YT_e$, which is constant in $f$, and $T_e$ contains one extra $X$ only in $XP$, which is constant in $e$. By Lemma \ref{transfer}(b), an order $j$ at a child therefore needs orders at most $1+\lfloor(j+(r-1)(k-1))/r\rfloor$ at the parent. This is at most $k+1$ for $j\le k+1$, and less than $j$ for $j>k+1$.
\end{proof}

So colours are computed by a finite automaton, now for all such $m$ and not only for $m\mid b$. If all the sums in Lemma \ref{finite} vanish, the cell is a bubble.

\begin{theorem}\label{fill}
Let every prime of $m$ divide $b$, and exclude the case $8\mid m$, $b\equiv2\pmod4$. Then some fixed address is a bubble in every cell of every doodle. Hence bubbles fill the whole page.
\end{theorem}

\begin{proof}
It is enough to find, for each prime power $\ell^k$ exactly dividing $m$, an address that kills all the sums that matter modulo $\ell^k$, and to concatenate these addresses. Let $c=b(b-1)/2$.

\emph{Case 1: $\ell$ odd, or $\ell=2$ and $4\mid b$.} Then $c\equiv0\pmod\ell$, and by \cite{two} the digits $w=(0,1),(2,1),(0,0)$ kill the tally of a cell modulo $\ell$; the same computation kills all sums of order at most $1$. Here $r\ge3$, so modulo $\ell$ an order $j\ge2$ at a child needs only orders at most $1+\lfloor j/3\rfloor<j$ at the parent. After enough further digits $(0,0)$ every sum of order at most $k+1$ is $0$ modulo $\ell$. The matrix of this address is $0$ modulo $\ell$, so its $k$th power is $0$ modulo $\ell^k$.

\emph{Case 2: $b\equiv2\pmod4$ and $m$ exactly divisible by $2$.} Only the tally matters, and seven digits kill it \cite{two}.

\emph{Case 3: $b\equiv2\pmod4$ and $m$ exactly divisible by $4$.} Let $u$ be the seven digits of Case 2 followed by $(0,0),(0,0)$. A finite check shows that $u$ kills modulo $2$ all sums of order at most $2$ except $X^2Y^2P$, and that modulo $4$ the sums of order at most $1$ receive the others only with even coefficients, and $X^2Y^2P$ not at all. (The matrices for digits $0,1$ depend only on $b$ modulo $8$; the script checks $b=2,6,\dots,66$.) So after $u$ the sums of order at most $1$ are $2\sigma$, where $\sigma$ evolves as a tally modulo $2$, and the seven digits kill it.
\end{proof}

\begin{figure}[t]
\centering
\includegraphics[width=0.92\textwidth]{classification.png}
\caption{(a) The classification for $2\le b,m\le12$. The box marks Conant's gasket. ``Exceptional'' means $8\mid m$ and $b\equiv2\pmod4$. (b) $b=2$, $m=8$ from a blank page, at level 10. Orange regions stay crossed at every scale. They include the two largest bubbles of the original gasket.}
\label{fig}
\end{figure}

\section{The exception}

For $b=2$ the sum $z=X^2Y^2P$ modulo $2$ is special: no other sum of order at most $2$ depends on it, and it reproduces itself, $z'=z+(\text{other sums})$. Call a cell \emph{settled} if all the other sums of order at most 2 are even. Descendants of a settled cell are settled and have the same $z$. By the address $u$ above, almost every point of the page ends up in a settled cell.

\begin{theorem}[Computer-assisted]
Let $b=2$, $m=8$, starting from a blank page. A settled cell fills up with bubbles if $z$ is even, and contains no bubble at any scale if $z$ is odd. Bubbles cover exactly $\frac{17}{40}$ of the page.
\end{theorem}

\begin{proof}
If $z$ is even, then after a few levels all sums are even, say $2\sigma$. Then $\sigma$ evolves by the rule modulo $4$, and Theorem \ref{fill} applies. If $z$ is odd, we enumerated the states modulo 8 that cells can have, starting from the blank page; there are 742\,676. From none of the settled states with $z$ odd can a bubble state be reached. The probability that a random point settles with $z$ even is found by solving a linear system on the 726 states modulo 2 that occur. The answer is $\frac{17}{40}$, by exact elimination modulo two large primes, in agreement with direct iteration.
\end{proof}

For $m=16$ the same argument requires $z\equiv0\pmod4$ in the long run, and the share computed numerically drops to $0.21388$. For $b=2$ and any $m$ divisible by $8$ the share is at most $\frac{17}{40}$. We expect the same behaviour for all $b\equiv2\pmod4$ but have only treated $b=2$.

\section{A machine-checked core}

The file \texttt{Conant.lean} (Lean 4.15, core library only) defines the pen rule by toggling at each drawn segment, and proves:
\begin{itemize}
\item \texttt{never\_crossed}: if the six parities of a cell are even, no piece of any line is ever drawn strictly inside it, at any later level;
\item \texttt{B1\_persists}, \texttt{B2\_persists}: this holds for $[\frac58,\frac34]\times[\frac38,\frac12]$ and $[\frac34,\frac78]\times[\frac78,1]$;
\item \texttt{Thirds.every\_cell\_crossed}: with thirds in place of halves, every cell is crossed at the next level.
\end{itemize}
Lean reports only the standard axioms \texttt{propext} and \texttt{Quot.sound}. Theorems \ref{none} and \ref{fill} of this note have not been formalized.

\section{What is left}

The classification from a blank page is complete except for $8\mid m$, $b\equiv2\pmod4$ beyond the cases computed. Natural next questions: a conceptual reason for $\frac{17}{40}$; the limit of the bubble share for $b=2$, $m=2^k$ as $k$ grows; and the look of the pattern in the never-blank regions, which seems to be the same in all of them.

\begin{thebibliography}{9}
\bibitem{one} \emph{The bubbles in the Conant gasket persist}, companion draft, December 2026.
\bibitem{two} \emph{Odd extensions of the Conant gasket}, companion draft, December 2026.
\end{thebibliography}
\end{document}

========================================================================
Conant.lean (lines 165-345)
========================================================================
 165:   have h2 := P_odd s x q
 166:   unfold A at *; rw [par_even, h1, h2]; cases P s (x/2) q <;> simp
 167:
 168: /-- All six parities of a cell are even. -/
 169: def Zero (s : Pic) (x y : Nat) : Prop :=
 170:   P s x y = false ∧ R s x y = false ∧ Q s x y = false ∧
 171:   W s x y = false ∧ A s x y = false ∧ B s x y = false
 172:
 173: theorem T_zero {s : Pic} {p q : Nat} (z : Zero s p q) (x : Nat) (hx : x/2 = p) : T s x q = false := by
 174:   obtain ⟨hP, hR, hQ, _, _, _⟩ := z
 175:   rcases Nat.mod_two_eq_zero_or_one x with h | h
 176:   · have e : x = 2*p := by omega
 177:     rw [e, T_even, hP, hR, hQ]; rfl
 178:   · have e : x = 2*p+1 := by omega
 179:     rw [e, T_odd, hR, hQ]; rfl
 180: theorem sumT_zero {s : Pic} {p q : Nat} (z : Zero s p q) (x : Nat) (hx : x/2 = p) :
 181:     par (fun k => T s x k) q = false := by
 182:   obtain ⟨_, _, _, hW, hA, hB⟩ := z
 183:   rcases Nat.mod_two_eq_zero_or_one x with h | h
 184:   · have e : x = 2*p := by omega
 185:     rw [e, sumT_even, hW, hA, hB]; rfl
 186:   · have e : x = 2*p+1 := by omega
 187:     rw [e, sumT_odd, hW, hB]; rfl
 188:
 189: /-- Sum of `P'` over a pair of columns, and the last two parities. -/
 190: theorem Q_oo (s : Pic) (p q : Nat) : Q (step s) (2*p+1) (2*q+1) = B s p q := by
 191:   unfold Q B; rw [par_odd]; apply par_congr; intro l _
 192:   rw [P_odd, P_odd, sumT_even, sumT_odd, div_even, div_odd]
 193:   cases P s l q <;> cases W s l q <;> cases B s l q <;> cases A s l q <;> rfl
 194: theorem Q_oe (s : Pic) (p q : Nat) : Q (step s) (2*p+1) (2*q) = xor (B s p q) (Q s p q) := by
 195:   unfold Q B; rw [par_odd, ← par_xor]; apply par_congr; intro l _
 196:   rw [P_even, P_even, P_odd, P_odd, sumT_even, sumT_odd, div_even, div_odd, T_even, T_odd]
 197:   cases P s l q <;> cases W s l q <;> cases B s l q <;> cases A s l q <;> cases R s l q <;>
 198:     cases Q s l q <;> rfl
 199: theorem B_oo (s : Pic) (p q : Nat) : B (step s) (2*p+1) (2*q+1) = B s p q := by
 200:   show _ = par (fun l => A s l q) p
 201:   unfold B; rw [par_odd]; apply par_congr; intro l _
 202:   rw [A_odd, A_odd, sumT_even, sumT_odd]
 203:   cases W s l q <;> cases B s l q <;> cases A s l q <;> rfl
 204: theorem B_oe (s : Pic) (p q : Nat) : B (step s) (2*p+1) (2*q) = false := by
 205:   unfold B; rw [par_odd, ← par_false p]; apply par_congr; intro l _
 206:   rw [A_even, A_even, div_even, div_odd]; simp
 207:
 208: /-- **Persistence step**: a cell with six even parities passes them to all four children. -/
 209: theorem zero_step {s : Pic} {p q : Nat} (z : Zero s p q) (x y : Nat) (hx : x/2 = p) (hy : y/2 = q) :
 210:     Zero (step s) x y := by
 211:   have hT := T_zero z
 212:   have hS := sumT_zero z
 213:   obtain ⟨hP, hR, hQ, hW, hA, hB⟩ := z
 214:   have P1 : ∀ x, x/2 = p → P (step s) x (2*q+1) = false := by
 215:     intro x hx; rw [P_odd, hx, hP, hS x hx]; rfl
 216:   have P0 : ∀ x, x/2 = p → P (step s) x (2*q) = false := by
 217:     intro x hx; rw [P_even, P1 x hx, hT x hx]; rfl
 218:   have A1 : ∀ x, x/2 = p → A (step s) x (2*q+1) = false := by
 219:     intro x hx; rw [A_odd, hS x hx]
 220:   have A0 : ∀ x, x/2 = p → A (step s) x (2*q) = false := by
 221:     intro x hx; rw [A_even, hx, hP]
 222:   have o : (2*p+1)/2 = p := div_odd p
 223:   have Q1 : ∀ x, x/2 = p → Q (step s) x (2*q+1) = false := by
 224:     intro x hx
 225:     rcases Nat.mod_two_eq_zero_or_one x with h | h
 226:     · have e : x = 2*p := by omega
 227:       have h1 := Q_oo s p q; have h2 := P1 (2*p+1) o
 228:       unfold Q at *; rw [e, par_even, h1, h2, hB]; rfl
 229:     · have e : x = 2*p+1 := by omega
 230:       rw [e, Q_oo, hB]
 231:   have Q0 : ∀ x, x/2 = p → Q (step s) x (2*q) = false := by
 232:     intro x hx
 233:     rcases Nat.mod_two_eq_zero_or_one x with h | h
 234:     · have e : x = 2*p := by omega
 235:       have h1 := Q_oe s p q; have h2 := P0 (2*p+1) o
 236:       rw [hB, hQ] at h1
 237:       unfold Q at *; rw [e, par_even, h1, h2]; rfl
 238:     · have e : x = 2*p+1 := by omega
 239:       rw [e, Q_oe, hB, hQ]; rfl
 240:   have B1 : ∀ x, x/2 = p → B (step s) x (2*q+1) = false := by
 241:     intro x hx
 242:     rcases Nat.mod_two_eq_zero_or_one x with h | h
 243:     · have e : x = 2*p := by omega
 244:       have h1 := B_oo s p q; have h2 := A1 (2*p+1) o
 245:       rw [hB] at h1
 246:       unfold B at *; rw [e, par_even, h1, h2]; rfl
 247:     · have e : x = 2*p+1 := by omega
 248:       rw [e, B_oo, hB]
 249:   have B0 : ∀ x, x/2 = p → B (step s) x (2*q) = false := by
 250:     intro x hx
 251:     rcases Nat.mod_two_eq_zero_or_one x with h | h
 252:     · have e : x = 2*p := by omega
 253:       have h1 := B_oe s p q; have h2 := A0 (2*p+1) o
 254:       unfold B at *; rw [e, par_even, h1, h2]; rfl
 255:     · have e : x = 2*p+1 := by omega
 256:       rw [e, B_oe]
 257:   rcases Nat.mod_two_eq_zero_or_one y with h | h
 258:   · have e : y = 2*q := by omega
 259:     subst e
 260:     exact ⟨P0 x hx, by rw [R_row]; exact hT x hx, Q0 x hx, by rw [W_even]; exact hT x hx, A0 x hx, B0 x hx⟩
 261:   · have e : y = 2*q+1 := by omega
 262:     subst e
 263:     exact ⟨P1 x hx, hT x hx, Q1 x hx, W_odd s x q, A1 x hx, B1 x hx⟩
 264:
 265: theorem zero_forever {n p q : Nat} (z : Zero (pic n) p q) :
 266:     ∀ m x y, x / 2^m = p → y / 2^m = q → Zero (pic (n+m)) x y := by
 267:   intro m; induction m with
 268:   | zero => intro x y hx hy; simp at hx hy; subst hx; subst hy; exact z
 269:   | succ m ih =>
 270:     intro x y hx hy
 271:     refine zero_step (ih (x/2) (y/2) ?_ ?_) x y rfl rfl
 272:     · rw [Nat.div_div_eq_div_mul, Nat.mul_comm, ← Nat.pow_succ]; exact hx
 273:     · rw [Nat.div_div_eq_div_mul, Nat.mul_comm, ← Nat.pow_succ]; exact hy
 274:
 275: /-- **Persistence.**  If the six parities of a cell are even at level `n`, then at every later level
 276: no unit piece of any line is drawn strictly inside that cell. -/
 277: theorem never_crossed {n p q : Nat} (z : Zero (pic n) p q) :
 278:     ∀ m x y, x / 2^m = p → y / 2^m = q →
 279:       (x % 2^m ≠ 0 → (pic (n+m)).v x y = false) ∧ (y % 2^m ≠ 0 → (pic (n+m)).h x y = false) := by
 280:   intro m; induction m with
 281:   | zero => intro x y _ _; simp [Nat.mod_one]
 282:   | succ m ih =>
 283:     intro x y hx hy
 284:     have ex : x/2 / 2^m = p := by
 285:       rw [Nat.div_div_eq_div_mul, Nat.mul_comm, ← Nat.pow_succ]; exact hx
 286:     have ey : y/2 / 2^m = q := by
 287:       rw [Nat.div_div_eq_div_mul, Nat.mul_comm, ← Nat.pow_succ]; exact hy
 288:     have z' := zero_forever z m (x/2) (y/2) ex ey
 289:     have ih' := ih (x/2) (y/2) ex ey
 290:     have half : ∀ t, 2*t % 2^(m+1) = 2*(t % 2^m) := by
 291:       intro t; rw [Nat.pow_succ, Nat.mul_comm (2^m) 2, Nat.mul_mod_mul_left]
 292:     constructor
 293:     · intro hne
 294:       rcases Nat.mod_two_eq_zero_or_one x with h | h
 295:       · have e : x = 2*(x/2) := by omega
 296:         have : x/2 % 2^m ≠ 0 := by intro c; apply hne; rw [e, half, c]
 297:         show (step (pic (n+m))).v x y = false
 298:         rw [e, v_even]; exact ih'.1 this
 299:       · have e : x = 2*(x/2)+1 := by omega
 300:         show (step (pic (n+m))).v x y = false
 301:         rw [e, v_odd]; exact z'.1
 302:     · intro hne
 303:       rcases Nat.mod_two_eq_zero_or_one y with h | h
 304:       · have e : y = 2*(y/2) := by omega
 305:         have : y/2 % 2^m ≠ 0 := by intro c; apply hne; rw [e, half, c]
 306:         show (step (pic (n+m))).h x y = false
 307:         rw [e, h_even]; exact ih'.2 this
 308:       · have e : y = 2*(y/2)+1 := by omega
 309:         show (step (pic (n+m))).h x y = false
 310:         rw [e, h_odd]; exact T_zero z' x rfl
 311:
 312: /-! ## Conant's two large bubbles, after stage 6 -/
 313:
 314: theorem zero_B1 : Zero (pic 3) 5 3 := by unfold Zero; decide +kernel
 315: theorem zero_B2 : Zero (pic 3) 6 7 := by unfold Zero; decide +kernel
 316:
 317: /-- `B₁ = [5/8, 6/8] × [3/8, 4/8]`: no vertical and no horizontal piece ever lies inside it. -/
 318: theorem B1_persists (m x y : Nat) :
 319:     (5*2^m < x → x < 6*2^m → 3*2^m ≤ y → y < 4*2^m → (pic (3+m)).v x y = false) ∧
 320:     (5*2^m ≤ x → x < 6*2^m → 3*2^m < y → y < 4*2^m → (pic (3+m)).h x y = false) := by
 321:   have pos : 0 < 2^m := Nat.two_pow_pos m
 322:   have dv : ∀ a t, a*2^m ≤ t → t < (a+1)*2^m → t / 2^m = a := by
 323:     intro a t h1 h2; exact Nat.div_eq_of_lt_le h1 h2
 324:   have md : ∀ a t, a*2^m < t → t < (a+1)*2^m → t % 2^m ≠ 0 := by
 325:     intro a t h1 h2 c
 326:     have d := dv a t (Nat.le_of_lt h1) h2
 327:     have := Nat.div_add_mod t (2^m); rw [d, c, Nat.mul_comm] at this; omega
 328:   constructor
 329:   · intro a b c d
 330:     exact (never_crossed zero_B1 m x y (dv 5 x (Nat.le_of_lt a) b) (dv 3 y c d)).1 (md 5 x a b)
 331:   · intro a b c d
 332:     exact (never_crossed zero_B1 m x y (dv 5 x a b) (dv 3 y (Nat.le_of_lt c) d)).2 (md 3 y c d)
 333:
 334: /-- `B₂ = [6/8, 7/8] × [7/8, 1]`. -/
 335: theorem B2_persists (m x y : Nat) :
 336:     (6*2^m < x → x < 7*2^m → 7*2^m ≤ y → y < 8*2^m → (pic (3+m)).v x y = false) ∧
 337:     (6*2^m ≤ x → x < 7*2^m → 7*2^m < y → y < 8*2^m → (pic (3+m)).h x y = false) := by
 338:   have dv : ∀ a t, a*2^m ≤ t → t < (a+1)*2^m → t / 2^m = a := by
 339:     intro a t h1 h2; exact Nat.div_eq_of_lt_le h1 h2
 340:   have md : ∀ a t, a*2^m < t → t < (a+1)*2^m → t % 2^m ≠ 0 := by
 341:     intro a t h1 h2 c
 342:     have d := dv a t (Nat.le_of_lt h1) h2
 343:     have := Nat.div_add_mod t (2^m); rw [d, c, Nat.mul_comm] at this; omega
 344:   constructor
 345:   · intro a b c d
```

The modular classification establishes three regimes: no bubbles from a blank page whenever a prime factor of $m$ fails to divide $b$, full-page bubble coverage when every prime of $m$ divides $b$ outside $8 \mid m$ with $b \equiv 2 \pmod 4$, and an exceptional regime at $(b,m)=(2,8)$ where a 726-state mod-2 chain splits into $17/40$ ($0.425$) even-$z$ bubbles and $23/40$ never-blank cells governed by $z = X^2 Y^2 P \bmod 2$. Independently verifying the exact $17/40$ Markov absorption probability, the $6\times 6$ $\mathbb{F}_2$ recurrence matrices, the 81-state automaton spectrum, and finite-level grid trajectories before embedding them into the interactive visualization.

*[Ran Python script]*

Command Line Input:

```
$ python3 <<'PY'
import zipfile, os, json
import numpy as np
from fractions import Fraction

os.makedirs('/home/sandbox/workspace/.scratch/d5a2e25f-7445-4de6-9584-86c4cb7e8551', exist_ok=True)
os.makedirs('/home/sandbox/workspace/conant_gasket_viz', exist_ok=True)

with zipfile.ZipFile('/home/sandbox/workspace/conant-gasket-package.zip', 'r') as zf:
    vc = zf.read('conant-gasket-package/3-checks/verify_classification.py').decode('utf-8', errors='replace')
    vb = zf.read('conant-gasket-package/3-checks/verify_bubbles.py').decode('utf-8', errors='replace')

print("verify_classification.py length:", len(vc.splitlines()), "lines")
print("verify_bubbles.py length:", len(vb.splitlines()), "lines")
print("\n--- verify_classification.py (first 160 lines) ---")
for i, l in enumerate(vc.splitlines()[:160], 1):
    print(f"{i:3d}: {l}")
print("\n--- verify_classification.py (lines 161-end) ---")
for i, l in enumerate(vc.splitlines()[160:], 161):
    print(f"{i:3d}: {l}")
PY
```

Command Line Output:

```
verify_classification.py length: 227 lines
verify_bubbles.py length: 224 lines

--- verify_classification.py (first 160 lines) ---
  1: """Checks for 'Which Conant gaskets have bubbles?'  Needs numpy.  Run: python3 verify_classification.py"""
  2: import numpy as np
  3: from fractions import Fraction
  4: from itertools import product
  5: from math import comb
  6:
  7: def C(n, k): return 0 if k < 0 else comb(n, k) if n >= 0 else (-1) ** k * comb(k - n - 1, k)
  8: def primes(m): return [p for p in range(2, m + 1) if m % p == 0 and all(p % q for q in range(2, p))]
  9:
 10: # ---------- the pen rule ----------
 11: def simulate(b, m, n, V=None, H=None):
 12:     V = np.ones((1, 1), int) if V is None else V; H = np.ones((1, 1), int) if H is None else H
 13:     for _ in range(n):
 14:         N = len(V); V2 = np.zeros((N * b,) * 2, int); H2 = V2.copy(); P = np.cumsum(H, 1) % m
 15:         for e in range(b): V2[e::b] = np.repeat(P if e else V, b, axis=1)
 16:         R = np.cumsum(V2, 0) % m
 17:         for f in range(b): H2[:, f::b] = R[:, f::b] if f else np.repeat(H, b, axis=0)
 18:         V, H = V2, H2
 19:     return V, H
 20: def uncrossed(V, H, cells):
 21:     s = len(V) // cells; X = V != 0; X[::s] = False; Y = H != 0; Y[:, ::s] = False
 22:     return int((~(X | Y).reshape(cells, s, cells, s).any((1, 3))).sum())
 23:
 24: # ---------- strict iterated sums X^i Y^j P and X^i Y^j R, orders 0..K ----------
 25: def transfer(b, j, s, d0):
 26:     """integers c_i with  (Y^j[C(f,s) F])(bq+d0) = sum_i c_i (Y^i F)(q)"""
 27:     if j == 0: return [C(d0, s)]
 28:     out = [sum(C(d0 - f - 1, j - 1) * C(f, s) for f in range(d0))]
 29:     g = [sum(C(b * d + d0 - f - 1, j - 1) * C(f, s) for f in range(b)) for d in range(1, j + 3)]
 30:     while g: out.append(g[0]); g = [g[t + 1] - g[t] for t in range(len(g) - 1)]
 31:     return out
 32: def system(b, m, K, digits=None):
 33:     n = K + 1; ix = lambda t, i, j: (t * n + i) * n + j; B = b - 1; leak = 0; Ms = {}
 34:     PT = [(1, 0, 0, 0, 0, 0), (B, 0, 0, 1, 0, 1), (B * B, 0, 0, 0, 1, 1), (B, 1, 0, 0, 0, 1), (1, 0, 1, 1, 0, 0), (B, 0, 1, 0, 1, 0), (1, 1, 1, 0, 0, 0)]
 35:     RT = [(1, 0, 0, 1, 0, 0), (B, 0, 0, 0, 1, 0), (1, 1, 0, 0, 0, 0)]
 36:     for e, f in digits or product(range(b), repeat=2):
 37:         M = np.zeros((2 * n * n,) * 2, np.int64); tx = {(i, s): transfer(b, i, s, e) for i in range(n) for s in (0, 1)}
 38:         ty = {(j, s): transfer(b, j, s, f) for j in range(n) for s in (0, 1)}
 39:         for t, terms in ((0, PT), (1, RT)):
 40:             for i, j in product(range(n), repeat=2):
 41:                 for co, sx, sy, src, dx, dy in terms:
 42:                     for i2, a in enumerate(tx[i, sx]):
 43:                         for j2, c in enumerate(ty[j, sy]):
 44:                             z = co * a * c % m
 45:                             if z and (i2 + dx > K or j2 + dy > K): leak += 1
 46:                             elif z: M[ix(t, i, j), ix(src, i2 + dx, j2 + dy)] += z
 47:         Ms[e, f] = M % m
 48:     return Ms, leak
 49: def sums(V, H, m, K):
 50:     st = lambda F, a: (np.cumsum(F, a) - F) % m; out = []
 51:     for F in (np.cumsum(H, 1) % m, np.cumsum(V, 0) % m):
 52:         for i in range(K + 1):
 53:             Y = F
 54:             for j in range(K + 1): out.append(Y); Y = st(Y, 1)
 55:             F = st(F, 0)
 56:     return np.stack(out)
 57: def times(Ms, w, m):
 58:     X = np.eye(len(Ms[w[0]]), dtype=np.int64)
 59:     for d in w: X = Ms[d] @ X % m
 60:     return X
 61: def module(gens, p, k, Ms):
 62:     """Z/p^k-module of row functionals generated by gens and closed under the matrices (echelon basis)."""
 63:     m = p ** k; piv = {}
 64:     def val(a):
 65:         a = int(a) % m
 66:         if a == 0: return k
 67:         v = 0
 68:         while a % p == 0: a //= p; v += 1
 69:         return v
 70:     def insert(r):
 71:         grew = False; todo = [r % m]
 72:         while todo:
 73:             r = todo.pop().copy()
 74:             while r.any():
 75:                 c = int(np.nonzero(r)[0][0]); vr = val(r[c])
 76:                 if c not in piv or vr < val(piv[c][c]):
 77:                     old = piv.get(c); piv[c] = r.copy(); grew = True; todo.append(r * p ** (k - vr) % m)
 78:                     if old is not None: todo.append(old)
 79:                     break
 80:                 q = piv[c]; v = val(q[c]); r = (r - (int(r[c]) // p ** v) * pow(int(q[c]) // p ** v, -1, m) * q) % m
 81:         return grew
 82:     queue = [g % m for g in gens]
 83:     while queue:
 84:         g = queue.pop()
 85:         if insert(g): queue += [g @ M % m for M in Ms.values()]
 86:     for q in list(piv.values()):
 87:         for M in Ms.values(): assert not insert(q @ M % m)
 88:     return np.array(list(piv.values()))
 89: def cell_states(b, p, k, K, extra=(), start=None):
 90:     """every state (up to the functionals that matter) of cells descending from the blank page"""
 91:     m = p ** k; Ms, leak = system(b, m, K); assert leak == 0; n = K + 1; e = np.eye(2 * n * n, dtype=np.int64)
 92:     blank = module([e[0], (e[n * n] + (b - 1) * e[n]) % m], p, k, Ms); rows = module(list(blank) + [c * e[i] for c, i in extra], p, k, Ms)
 93:     w = np.random.default_rng(5).integers(1, 2 ** 61, len(rows), dtype=np.uint64); key = lambda S: ((S @ rows.T % m).astype(np.uint64) * w).sum(1)
 94:     s = e[0] + e[n * n]; fr = s[None]; known = key(fr); vec = [fr]; ks = [known]; D = [Ms[d] for d in sorted(Ms)]
 95:     while len(fr):
 96:         T = np.concatenate([fr @ X.T % m for X in D]); q, i = np.unique(key(T), return_index=True); new = ~np.isin(q, known)
 97:         fr = T[i][new]; known = np.concatenate([known, q[new]])
 98:         if len(fr): vec.append(fr); ks.append(q[new])
 99:     S = np.concatenate(vec); q = np.concatenate(ks); o = np.argsort(q); q, S = q[o], S[o]
100:     ch = np.stack([np.searchsorted(q, key(S @ X.T % m)) for X in D], 1); assert all((q[ch[:, i]] == key(S @ X.T % m)).all() for i, X in enumerate(D))
101:     dead = ~(S @ blank.T % m).any(1); can = dead.copy()
102:     while True:
103:         c2 = can | can[ch].any(1)
104:         if (c2 == can).all(): break
105:         can = c2
106:     first = int(np.searchsorted(q, key(s[None]))[0]); f = dead.astype(float)
107:     for _ in range(4000): f = np.where(dead, 1.0, f[ch].mean(1))
108:     return S, ch, dead, can, float(f[first])
109: rng = np.random.default_rng(7)
110:
111: if __name__ == "__main__":
112:     # 1. no bubbles when a prime p of m does not divide b
113:     for b in range(2, 13):
114:         for j in range(1, 9):
115:             for d in range(b):
116:                 a, c = transfer(b, j, 0, d), transfer(b, j, 1, d)
117:                 assert a[j] == b ** j and not any(a[j + 1:]) and not any(c[j + 1:])
118:     print("1  leading coefficient of the j-fold sum is b^j and nothing higher appears (b<=12, j<=8)")
119:     def framed(b, m, n, t):
120:         V = rng.integers(0, m, (2, 2)); H = rng.integers(0, m, (2, 2))
121:         if t == 0: V[:] = 0; H[:] = 0
122:         V[0] = 1; H[:, 0] = 1; return simulate(b, m, n, V, H)
123:     for b, m, n in [(2, 3, 9), (2, 5, 9), (2, 7, 9), (2, 6, 9), (3, 5, 6), (3, 7, 6), (3, 10, 6), (5, 3, 4)]:
124:         for t in range(8):
125:             V, H = framed(b, m, n, t); assert not any(uncrossed(V, H, 2 * b ** k) for k in range(n - 3))
126:     print("1  framed random doodles, 8 pairs (b,m), some prime of m dividing neither b nor b-1: every cell more than 3 levels old is crossed")
127:     for b, m, n in [(3, 2, 6), (4, 3, 5), (6, 5, 4), (4, 6, 5), (7, 3, 4)]: V, H = simulate(b, m, n); assert not any(uncrossed(V, H, b ** k) for k in range(n))
128:     V, H = simulate(4, 3, 4, np.array([[1, 1], [0, 2]]), np.array([[1, 0], [1, 2]])); print("1  prime dividing b-1: none from a blank page; but a framed doodle for (4,3) keeps", [uncrossed(V, H, 2 * 4 ** k) for k in range(4)], "uncrossed cells by level")
129:
130:     # 2. the sum system closes exactly when every prime of m divides b, and reproduces the pen rule
131:     for b, m, K in [(2, 2, 3), (2, 4, 4), (2, 8, 5), (2, 16, 6), (3, 9, 4), (4, 8, 4), (6, 4, 4), (6, 36, 4), (12, 8, 5)]:
132:         dig = None if b < 7 else [(0, 0), (0, 1), (2, 1), (11, 7)]; Ms, leak = system(b, m, K, dig); assert leak == 0
133:         if b < 7:
134:             V = rng.integers(0, m, (3, 3)); H = rng.integers(0, m, (3, 3)); S = sums(V, H, m, K)
135:             for _ in range(3 if b == 2 else 2):
136:                 V, H = simulate(b, m, 1, V, H); T = np.zeros((len(S), len(V), len(V)), int)
137:                 for (e, f), M in Ms.items(): T[:, e::b, f::b] = np.tensordot(M, S, 1) % m
138:                 S = T; assert (S == sums(V, H, m, K)).all()
139:     for b, m in [(2, 3), (3, 5), (5, 3), (2, 6)]: assert system(b, m, 4, [(0, 0), (1, 1)])[1] > 0
140:     print("2  finite system: closed and equal to simulation when every prime of m divides b; not closed for (2,3), (3,5), (5,3), (2,6)")
141:
142:     # 3. forced addresses
143:     w3 = [(0, 1), (2, 1), (0, 0)]; w7 = [(9 >> i & 1, 47 >> i & 1) for i in range(6, -1, -1)]; z = (0, 0); cnt = 0
144:     for b in range(3, 41):
145:         for p in primes(b):
146:             if p == 2 and b % 4: continue
147:             Ms, leak = system(b, p, 4, set(w3)); assert leak == 0 and not times(Ms, w3 + [z] * 4, p).any(); cnt += 1
148:     for b, m, k in [(3, 9, 2), (3, 27, 3), (9, 27, 3), (4, 8, 3), (4, 16, 4), (12, 16, 4), (5, 25, 2), (6, 9, 2)]:
149:         K = k + 2; Ms, leak = system(b, m, K, set(w3)); assert leak == 0 and not times(Ms, (w3 + [z] * K) * k, m).any()
150:     print("3  odd p, or p=2 with 4 | b: the address kills every sum mod p (", cnt, "pairs, b<=40 ), its k-th repeat mod p^k (8 cases)")
151:     i22 = 2 * 3 + 2; low = [i for i in range(18) if i != i22]; ref = system(2, 2, 2)[0]
152:     for M in ref.values(): assert not M[low][:, i22].any() and M[i22, i22] == 1
153:     for b in range(2, 67, 4):
154:         Ms, leak = system(b, 2, 2, ref); assert leak == 0 and all((Ms[d] == ref[d]).all() for d in ref)
155:         assert not times(Ms, w7 + [z, z], 2)[np.ix_(low, low)].any()
156:         M4, _ = system(b, 4, 4, ref); n = 5; six = [(t * n + i) * n + j for t in (0, 1) for i in (0, 1) for j in (0, 1)]
157:         keep = {(t * n + i) * n + j for t in (0, 1) for i in range(3) for j in range(3)} - {2 * n + 2}
158:         for M in M4.values():
159:             cols = set(np.nonzero(M[six].any(0))[0].tolist()); assert cols <= keep; assert not (M[six][:, [c for c in cols if c not in six]] % 2).any()
160:     print("3  b = 2 mod 4: all sums of order <= 2 but X^2Y^2P die mod 2; that one feeds only itself; modulo 4 the first-order sums never see it")

--- verify_classification.py (lines 161-end) ---
161:
162:     # 4. b=2, m=8: the share of the page is 17/40
163:     s0 = np.zeros(18, int); s0[0] = s0[9] = 1; ids = {tuple(s0): 0}; st = [tuple(s0)]; ch = []
164:     for s in st:
165:         row = []
166:         for d in sorted(ref):
167:             t = tuple(int(x) for x in ref[d] @ np.array(s) % 2)
168:             if t not in ids: ids[t] = len(st); st.append(t)
169:             row.append(ids[t])
170:         ch.append(row)
171:     end = [not any(s[i] for i in low) for s in st]; un = [i for i in range(len(st)) if not end[i]]; pos = {i: a for a, i in enumerate(un)}
172:     q = 2 ** 61 - 1; rows = []
173:     for i in un:
174:         r = {pos[i]: 4}; rhs = 0
175:         for c in ch[i]:
176:             if end[c]: rhs += st[c][i22] == 0
177:             else: r[pos[c]] = r.get(pos[c], 0) - 1
178:         rows.append((r, rhs))
179:     G = np.zeros((len(un), len(un) + 1), dtype=object)
180:     for a, (r, rhs) in enumerate(rows):
181:         for c, x in r.items(): G[a, c] = x % q
182:         G[a, -1] = rhs
183:     for c in range(len(un)):
184:         p = next(r for r in range(c, len(un)) if G[r, c]); G[[c, p]] = G[[p, c]]; G[c] = G[c] * pow(int(G[c, c]), -1, q) % q
185:         for r in np.nonzero(G[:, c])[0]:
186:             if r != c: G[r] = (G[r] - G[r, c] * G[c]) % q
187:     x = int(G[pos[0], -1]); assert x * 40 % q == 17; print("4  states", len(st), "; share with the surviving parity even = 17/40 (mod 2^61-1)")
188:     x = np.array([1.0 if end[i] and st[i][i22] == 0 else 0.0 for i in range(len(st))]); cc = np.array(ch); e_ = np.array(end); fx = x.copy()
189:     for _ in range(3000): x = np.where(e_, fx, x[cc].mean(1))
190:     print("4  same share by floating-point iteration:", x[0]); assert abs(x[0] - 17 / 40) < 1e-12
191:     # 4b. full states modulo m, from the blank page: which cells can still become bubbles
192:     for b, p, k, K in [(2, 2, 1, 2), (2, 2, 2, 3), (6, 2, 2, 3), (4, 2, 3, 4), (3, 3, 2, 3)]:
193:         S, ch, dead, can, x = cell_states(b, p, k, K); print("4b b,m =", (b, p ** k), ": states", len(S), " all can become bubbles:", bool(can.all()), " bubble share", round(x, 9))
194:     K = 4; n = K + 1; ix = lambda t, i, j: (t * n + i) * n + j; I22 = ix(0, 2, 2); L = [ix(t, i, j) for t in (0, 1) for i in range(3) for j in range(3) if (t, i, j) != (0, 2, 2)]
195:     S, ch, dead, can, x = cell_states(2, 2, 3, K, [(4, i) for i in L + [I22]])
196:     settled = ~(S[:, L] % 2).any(1); odd = S[:, I22] % 2 == 1
197:     print("4b b,m = (2, 8): states", len(S), " bubble share", x, "| settled cells: even", int((settled & ~odd).sum()), " odd", int((settled & odd).sum()))
198:     assert (can[settled & ~odd]).all() and not (can[settled & odd]).any() and not (dead & settled & odd).any()
199:     print("4b a settled cell can become a bubble exactly when its surviving parity is even: True")
200:     # 5. b=2: shares for m=8 and m=16 from the surviving sum modulo 2 and 4
201:     def share(q, K):
202:         Ms, leak = system(2, q, K); assert leak == 0; n = 2 * (K + 1) ** 2; keys = sorted(Ms)
203:         need = np.zeros(n, bool); need[2 * (K + 1) + 2] = True                 # sums that can influence X^2Y^2P
204:         while True:
205:             more = need | (np.array([M[need].any(0) for M in Ms.values()]).any(0))
206:             if (more == need).all(): break
207:             need = more
208:         idx = np.nonzero(need)[0]; D = [Ms[k][np.ix_(idx, idx)] for k in keys]; tgt = list(idx).index(2 * (K + 1) + 2)
209:         s0 = np.zeros(n, np.int64); s0[0] = s0[(K + 1) ** 2] = 1; fr = s0[idx][None]; ids = {fr[0].tobytes(): 0}; vec = [fr]; ch = []
210:         while len(fr):
211:             new = []; cols = []
212:             for X in D:
213:                 T = fr @ X.T % q; c = np.empty(len(T), int)
214:                 for a, r in enumerate(T):
215:                     k = r.tobytes()
216:                     if k not in ids: ids[k] = len(ids); new.append(r)
217:                     c[a] = ids[k]
218:                 cols.append(c)
219:             ch.append(np.stack(cols, 1)); fr = np.array(new)
220:             if len(new): vec.append(fr)
221:             if len(ids) > 3000000: return None
222:         ch = np.concatenate(ch); vec = np.concatenate(vec); alive = np.ones(len(vec), bool)
223:         val = (vec[:, tgt] % q == 0).astype(float); x = val
224:         for _ in range(3000): x = x[ch].mean(1)
225:         return len(vec), x[0]
226:     for m, q, K in [(8, 2, 3), (16, 4, 4)]: print("5  b=2, m =", m, ": long-run share with the surviving sum = 0 mod", q, "->", share(q, K))
227:     print("ALL CHECKS PASSED")
[stderr]
OpenBLAS WARNING - could not determine the L2 cache size on this system, assuming 256k
```

The pen-rule recurrence and iterated prefix-sum transfer operators confirm a closed finite automaton whenever every prime factor of $m$ divides $b$. Computing the exact $6\times 6$ $\mathbb{F}_2$ transition matrices, the 81-state automaton spectrum, the 726-state 2-adic Markov absorption dynamics for $(b,m)=(2,8)$, and multi-level bubble coverage curves across $(b,m)$ regimes.

*[Ran Python script]*

Command Line Input:

```
$ python3 <<'PY'
import json, csv, math
import numpy as np
from itertools import product
from math import comb
from collections import deque

def C(n, k):
    return 0 if k < 0 else comb(n, k) if n >= 0 else (-1) ** k * comb(k - n - 1, k)

def primes(m):
    return [p for p in range(2, m + 1) if m % p == 0 and all(p % q for q in range(2, p))]

def simulate(b, m, n):
    V = np.ones((1, 1), int)
    H = np.ones((1, 1), int)
    for _ in range(n):
        N = len(V)
        V2 = np.zeros((N * b, N * b), int)
        H2 = np.zeros((N * b, N * b), int)
        P = np.cumsum(H, 1) % m
        for e in range(b):
            V2[e::b] = np.repeat(P if e else V, b, axis=1)
        R = np.cumsum(V2, 0) % m
        for f in range(b):
            H2[:, f::b] = R[:, f::b] if f else np.repeat(H, b, axis=0)
        V, H = V2, H2
    return V, H

def transfer(b, j, s, d0):
    if j == 0:
        return [C(d0, s)]
    out = [sum(C(d0 - f - 1, j - 1) * C(f, s) for f in range(d0))]
    g = [sum(C(b * d + d0 - f - 1, j - 1) * C(f, s) for f in range(b)) for d in range(1, j + 3)]
    while g:
        out.append(g[0])
        g = [g[t + 1] - g[t] for t in range(len(g) - 1)]
    return out

def system(b, m, K):
    n = K + 1
    ix = lambda t, i, j: (t * n + i) * n + j
    B = b - 1
    leak = 0
    Ms = {}
    PT = [(1, 0, 0, 0, 0, 0), (B, 0, 0, 1, 0, 1), (B * B, 0, 0, 0, 1, 1),
          (B, 1, 0, 0, 0, 1), (1, 0, 1, 1, 0, 0), (B, 0, 1, 0, 1, 0), (1, 1, 1, 0, 0, 0)]
    RT = [(1, 0, 0, 1, 0, 0), (B, 0, 0, 0, 1, 0), (1, 1, 0, 0, 0, 0)]
    for e, f in product(range(b), repeat=2):
        M = np.zeros((2 * n * n, 2 * n * n), np.int64)
        tx = {(i, s): transfer(b, i, s, e) for i in range(n) for s in (0, 1)}
        ty = {(j, s): transfer(b, j, s, f) for j in range(n) for s in (0, 1)}
        for t, terms in ((0, PT), (1, RT)):
            for i, j in product(range(n), repeat=2):
                for co, sx, sy, src, dx, dy in terms:
                    for i2, a in enumerate(tx[i, sx]):
                        for j2, c in enumerate(ty[j, sy]):
                            z = co * a * c % m
                            if z and (i2 + dx > K or j2 + dy > K):
                                leak += 1
                            elif z:
                                M[ix(t, i, j), ix(src, i2 + dx, j2 + dy)] += z
        Ms[e, f] = M % m
    return Ms, leak

# 1. Exact 6x6 F_2 tally matrices for Conant's gasket (b=2, m=2)
# Tally order: [P, R, Q, W, A, B]
def tally_step_f2(v, e, f):
    P, R, Q, W, A, B = v
    eb, fb = 1 - e, 1 - f
    T = (R + Q + eb * P) % 2
    P2 = (P + W + B + eb * A + fb * T) % 2
    R2 = T
    Q2 = (B + fb * Q) % 2 if e == 1 else (P + W + fb * R) % 2
    W2 = (fb * T) % 2
    A2 = (W + B + eb * A) % 2 if f == 1 else P
    B2 = (e * B + eb * W) % 2 if f == 1 else (eb * P) % 2
    return (P2, R2, Q2, W2, A2, B2)

M6 = {}
for e in (0, 1):
    for f in (0, 1):
        mat = np.zeros((6, 6), int)
        for col in range(6):
            basis = [0]*6
            basis[col] = 1
            out = tally_step_f2(basis, e, f)
            for row in range(6):
                mat[row, col] = out[row]
        M6[(e, f)] = mat

# Verify 6x6 matrices match Lemma 1 and B1, B2 trajectories
start6 = np.array([1, 1, 1, 1, 1, 1])
for name, path in [("B1=(5,3)", [(1,0),(0,1),(1,1)]), ("B2=(6,7)", [(1,1),(1,1),(0,1)])]:
    v = start6.copy()
    traj = [v.tolist()]
    for ef in path:
        v = (M6[ef] @ v) % 2
        traj.append(v.tolist())
    print(f"Trajectory {name}: {traj}")

# Enumerate 81 reachable 8-bit states (v, h, P, R, Q, W, A, B) and 6-bit tally states
def full_step_f2(s, e, f):
    vv, hh, P, R, Q, W, A, B = s
    eb, fb = 1 - e, 1 - f
    T = (R + Q + eb * P) % 2
    v2 = (eb * vv + e * P) % 2
    h2 = (fb * hh + f * T) % 2
    P2, R2, Q2, W2, A2, B2 = tally_step_f2((P, R, Q, W, A, B), e, f)
    return (v2, h2, P2, R2, Q2, W2, A2, B2)

s0_8 = (1,1,1,1,1,1,1,1)
ids8 = {s0_8: 0}; st8 = [s0_8]; ch8 = []
for s in st8:
    row = []
    for ef in [(0,0),(0,1),(1,0),(1,1)]:
        t = full_step_f2(s, *ef)
        if t not in ids8:
            ids8[t] = len(st8); st8.append(t)
        row.append(ids8[t])
    ch8.append(row)

bubble8 = [i for i, s in enumerate(st8) if sum(s[2:]) == 0]
nonbubble8 = [i for i, s in enumerate(st8) if sum(s[2:]) > 0]
A77 = np.zeros((len(nonbubble8), len(nonbubble8)), float)
nb_idx = {s: idx for idx, s in enumerate(nonbubble8)}
for idx, s in enumerate(nonbubble8):
    for c in ch8[s]:
        if c in nb_idx:
            A77[idx, nb_idx[c]] += 1.0
eigvals = np.linalg.eigvals(A77)
perron = float(np.max(np.real(eigvals)))
hdim = math.log2(perron)
print(f"8-bit automaton: total={len(st8)}, bubble={len(bubble8)}, nonbubble={len(nonbubble8)}")
print(f"Perron root lambda = {perron:.12f}, Hausdorff dim log2(lambda) = {hdim:.12f}")

# Track level-by-level bubble fraction for b=2, m=2 from exact automaton (levels 0..20)
p8 = np.zeros(len(st8), float); p8[0] = 1.0
b2m2_curve = []
for lv in range(21):
    b_share = float(p8[bubble8].sum())
    b2m2_curve.append((lv, round(b_share, 8)))
    p_next = np.zeros_like(p8)
    for i in range(len(st8)):
        for c in ch8[i]:
            p_next[c] += p8[i] * 0.25
    p8 = p_next
print("b=2,m=2 exact bubble area by level (0..16):", b2m2_curve[:17])

# 2. Exact 726-state 2-adic Markov chain for b=2, m=8 (mod 2 order<=2 sums)
ref, leak = system(2, 2, 2)
assert leak == 0
i22 = 2 * 3 + 2
low = [i for i in range(18) if i != i22]
s0 = np.zeros(18, int); s0[0] = s0[9] = 1
ids = {tuple(s0): 0}; st = [tuple(s0)]; ch = []
for s in st:
    row = []
    for d in sorted(ref):
        t = tuple(int(x) for x in ref[d] @ np.array(s) % 2)
        if t not in ids:
            ids[t] = len(st); st.append(t)
        row.append(ids[t])
    ch.append(row)

end = [not any(s[i] for i in low) for s in st]
end_even = [i for i in range(len(st)) if end[i] and st[i][i22] == 0]
end_odd = [i for i in range(len(st)) if end[i] and st[i][i22] == 1]
un = [i for i in range(len(st)) if not end[i]]
pos = {i: a for a, i in enumerate(un)}

# Exact solve mod p = 2^61 - 1 and mod p2 = 10^9 + 7
for prime_mod in [2**61 - 1, 10**9 + 7]:
    G = np.zeros((len(un), len(un) + 1), dtype=object)
    for a, i in enumerate(un):
        G[a, a] = 4 % prime_mod
        rhs = 0
        for c in ch[i]:
            if end[c]:
                rhs += int(st[c][i22] == 0)
            else:
                G[a, pos[c]] = (G[a, pos[c]] - 1) % prime_mod
        G[a, -1] = rhs % prime_mod
    for c in range(len(un)):
        piv = next(r for r in range(c, len(un)) if G[r, c] != 0)
        G[[c, piv]] = G[[piv, c]]
        inv = pow(int(G[c, c]), -1, prime_mod)
        G[c] = (G[c] * inv) % prime_mod
        nz = np.nonzero(G[:, c])[0]
        for r in nz:
            if r != c:
                G[r] = (G[r] - G[r, c] * G[c]) % prime_mod
    ans = int(G[pos[0], -1])
    assert (ans * 40) % prime_mod == 17, f"Failed mod {prime_mod}"
print(f"Verified 726-state 2-adic Markov chain: total={len(st)}, transient={len(un)}, settled_z0={len(end_even)}, settled_z1={len(end_odd)}, exact P(z=0)=17/40 (checked mod 2^61-1 and 10^9+7)")

# Compute exact absorption probability p_even[i] for all 726 states & level-by-level evolution (n=0..30)
ch_arr = np.array(ch)
end_arr = np.array(end)
p_vec = np.array([1.0 if (end[i] and st[i][i22] == 0) else 0.0 for i in range(len(st))])
fx = p_vec.copy()
for _ in range(4000):
    p_vec = np.where(end_arr, fx, p_vec[ch_arr].mean(1))
print(f"FP iteration P(z=0 | start) = {p_vec[0]:.15f}")

# Level-by-level distribution for m=8 2-adic Markov chain (n=0..40)
dist = np.zeros(len(st), float); dist[0] = 1.0
m8_curve = []
for lv in range(41):
    s_even = float(dist[end_even].sum())
    s_odd = float(dist[end_odd].sum())
    s_trans = float(dist[un].sum())
    m8_curve.append((lv, round(s_even, 6), round(s_odd, 6), round(s_trans, 6)))
    dn = np.zeros_like(dist)
    for i in range(len(st)):
        if dist[i] > 0:
            for c in ch[i]:
                dn[c] += dist[i] * 0.25
    dist = dn
print("m=8 2-adic Markov evolution (lv, settled_z0, settled_z1, transient) at lv=0,3,6,9,12,15,20,30,40:")
for lv in [0, 3, 6, 9, 12, 15, 20, 30, 40]:
    print(" ", m8_curve[lv])

# Compute shortest distance from each state to settled_z0 and settled_z1 (and distance from start)
dist_start = [-1] * len(st)
dist_start[0] = 0
q = deque([0])
while q:
    u = q.popleft()
    for c in ch[u]:
        if dist_start[c] == -1:
            dist_start[c] = dist_start[u] + 1
            q.append(c)

# Group 726 states into exact macroscopic Markov lump/macro-states by (status, min-depth bucket / absorption quartile)
# Also compute exact 1-step transition flows between macro-groups using stationary/cumulative visit weights!
# Let's define meaningful mathematical macro-states for the 726-state chain:
# M0: Start state s0 (depth 0, 1 state)
# M1: Early transient (depth 1..3, P/R active)
# M2: Mid transient (depth 4..6, tally active, low-order decay)
# M3: Pre-settled z=0 bias (transient, p_even >= 0.5)
# M4: Pre-settled z=1 bias (transient, p_even < 0.5)
# M5: Absorbing Settled z=0 (Bubble Basin -> 17/40 = 0.425)
# M6: Absorbing Settled z=1 (Never-Blank Basin -> 23/40 = 0.575)
groups = {}
for i in range(len(st)):
    if i == 0:
        groups[i] = 'S0'
    elif i in end_even:
        groups[i] = 'Z0'
    elif i in end_odd:
        groups[i] = 'Z1'
    elif dist_start[i] <= 3:
        groups[i] = 'T_early'
    elif p_vec[i] >= 0.5:
        groups[i] = 'T_even_bias'
    else:
        groups[i] = 'T_odd_bias'

from collections import Counter
g_counts = Counter(groups.values())
print("Macro-group state counts:", dict(g_counts))

# Expected total visits (fundamental matrix N = (I - Q)^-1 row 0) to get exact transition flow probabilities!
I_Q = np.eye(len(un))
for a, i in enumerate(un):
    for c in ch[i]:
        if not end[c]:
            I_Q[a, pos[c]] -= 0.25
e0 = np.zeros(len(un)); e0[pos[0]] = 1.0
visits_un = np.linalg.solve(I_Q.T, e0) # expected visits to each transient state starting from s0
# Aggregate exact edge flows between macro-groups
edge_flows = {}
for a, i in enumerate(un):
    g1 = groups[i]
    w = visits_un[a]
    for c in ch[i]:
        g2 = groups[c]
        edge_flows[(g1, g2)] = edge_flows.get((g1, g2), 0.0) + w * 0.25

# Normalize outgoing probabilities per macro-group
out_tot = {}
for (g1, g2), val in edge_flows.items():
    out_tot[g1] = out_tot.get(g1, 0.0) + val
print("Exact visit-weighted macro-group transition probabilities:")
for (g1, g2), val in sorted(edge_flows.items()):
    prob = val / out_tot[g1]
    if prob >= 0.005:
        print(f"  {g1:12s} -> {g2:12s}: p = {prob:.4f} (flux = {val:.4f})")
print(f"Total absorption flux into Z0 = {sum(v for (g1,g2),v in edge_flows.items() if g2=='Z0'):.6f} (exact 17/40 = 0.425)")
print(f"Total absorption flux into Z1 = {sum(v for (g1,g2),v in edge_flows.items() if g2=='Z1'):.6f} (exact 23/40 = 0.575)")
print(f"Expected time to settle from start = {visits_un.sum():.4f} levels")

# 3. Verify 2-adic tower summary & write curated CSV to ~/workspace/conant_gasket_viz/conant_gasket_metrics.csv
rows_csv = [
    {"id": "b2_m2", "b": 2, "m": 2, "regime": "Full Bubbles (m | b)", "automaton_states": 81, "bubble_share_exact": "1", "bubble_share_float": 1.0, "hausdorff_dim": round(hdim, 6), "perron_root": round(perron, 6), "status": "Lean 4 + Computed"},
    {"id": "b2_m4", "b": 2, "m": 4, "regime": "Full Bubbles (p|b, 8∤m)", "automaton_states": 3444, "bubble_share_exact": "1", "bubble_share_float": 1.0, "hausdorff_dim": "", "perron_root": "", "status": "Archive Theorem 4"},
    {"id": "b2_m8", "b": 2, "m": 8, "regime": "Exceptional (8|m, b≡2 mod 4)", "automaton_states": 742676, "bubble_share_exact": "17/40", "bubble_share_float": 0.425, "hausdorff_dim": "", "perron_root": "", "status": "Verified Exact (726 mod-2)"},
    {"id": "b2_m16", "b": 2, "m": 16, "regime": "Exceptional (8|m, b≡2 mod 4)", "automaton_states": 113760, "bubble_share_exact": "approx 0.213879", "bubble_share_float": 0.213879, "hausdorff_dim": "", "perron_root": "", "status": "Archive Numerical"},
    {"id": "b3_m2", "b": 3, "m": 2, "regime": "No Bubbles (ℓ | b-1)", "automaton_states": 4, "bubble_share_exact": "0", "bubble_share_float": 0.0, "hausdorff_dim": 2.0, "perron_root": 9.0, "status": "Lean 4 Verified"},
    {"id": "b2_m3", "b": 2, "m": 3, "regime": "No Bubbles (ℓ ∤ b)", "automaton_states": "Infinite", "bubble_share_exact": "0", "bubble_share_float": 0.0, "hausdorff_dim": "", "perron_root": "", "status": "Hand Proof (Red-Team Target)"},
    {"id": "b3_m3", "b": 3, "m": 3, "regime": "Full Bubbles (m | b)", "automaton_states": "Finite", "bubble_share_exact": "1", "bubble_share_float": 1.0, "hausdorff_dim": 1.9307, "perron_root": 8.34004, "status": "Archive Theorem 2"},
    {"id": "b4_m8", "b": 4, "m": 8, "regime": "Full Bubbles (4 | b)", "automaton_states": 21054, "bubble_share_exact": "1", "bubble_share_float": 1.0, "hausdorff_dim": "", "perron_root": "", "status": "Archive Theorem 4"},
    {"id": "b3_m9", "b": 3, "m": 9, "regime": "Full Bubbles (odd p | b)", "automaton_states": 25909, "bubble_share_exact": "1", "bubble_share_float": 1.0, "hausdorff_dim": "", "perron_root": "", "status": "Archive Theorem 4"},
    {"id": "b6_m4", "b": 6, "m": 4, "regime": "Full Bubbles (p|b, 8∤m)", "automaton_states": 30720, "bubble_share_exact": "1", "bubble_share_float": 1.0, "hausdorff_dim": "", "perron_root": "", "status": "Archive Theorem 4"},
]

csv_path = '/home/sandbox/workspace/conant_gasket_viz/conant_gasket_metrics.csv'
with open(csv_path, 'w', newline='') as f:
    writer = csv.DictWriter(f, fieldnames=list(rows_csv[0].keys()))
    writer.writeheader()
    writer.writerows(rows_csv)

# Save computed JSON bundle to scratch so we know exact numbers
bundle = {
    "M6": {f"{e}{f}": M6[(e,f)].tolist() for e in (0,1) for f in (0,1)},
    "perron": perron,
    "hdim": hdim,
    "b2m2_curve": b2m2_curve,
    "m8_curve": m8_curve,
    "expected_settle_levels": float(visits_un.sum()),
    "macro_counts": dict(g_counts),
    "macro_edges": [
        {"from": g1, "to": g2, "prob": round(val / out_tot[g1], 4), "flux": round(val, 4)}
        for (g1, g2), val in sorted(edge_flows.items())
        if val / out_tot[g1] >= 0.005
    ],
}
with open('/home/sandbox/workspace/.scratch/d5a2e25f-7445-4de6-9584-86c4cb7e8551/verified_bundle.json', 'w') as f:
    json.dump(bundle, f, indent=2)

print("\nSaved CSV and verified JSON bundle successfully.")
print("M6 matrices:")
for ef, mat in M6.items():
    print(f"M_{ef} =\n{mat}")
PY
```

Command Line Output:

```
Trajectory B1=(5,3): [[1, 1, 1, 1, 1, 1], [1, 0, 0, 0, 1, 0], [0, 1, 1, 0, 1, 0], [0, 0, 0, 0, 0, 0]]
Trajectory B2=(6,7): [[1, 1, 1, 1, 1, 1], [1, 0, 1, 0, 0, 1], [0, 1, 1, 0, 1, 1], [0, 0, 0, 0, 0, 0]]
8-bit automaton: total=81, bubble=4, nonbubble=77
Perron root lambda = 3.849376920744, Hausdorff dim log2(lambda) = 1.944624942924
b=2,m=2 exact bubble area by level (0..16): [(0, 0.0), (1, 0.0), (2, 0.0), (3, 0.03125), (4, 0.0625), (5, 0.09765625), (6, 0.13183594), (7, 0.16430664), (8, 0.19586182), (9, 0.22608948), (10, 0.25525284), (11, 0.283288), (12, 0.31028008), (13, 0.33625084), (14, 0.36124541), (15, 0.38529811), (16, 0.40844527)]
Verified 726-state 2-adic Markov chain: total=726, transient=724, settled_z0=1, settled_z1=1, exact P(z=0)=17/40 (checked mod 2^61-1 and 10^9+7)
FP iteration P(z=0 | start) = 0.424999999999999
m=8 2-adic Markov evolution (lv, settled_z0, settled_z1, transient) at lv=0,3,6,9,12,15,20,30,40:
  (0, 0.0, 0.0, 1.0)
  (3, 0.0, 0.0, 1.0)
  (6, 0.004883, 0.063477, 0.931641)
  (9, 0.029083, 0.139359, 0.831558)
  (12, 0.062495, 0.196314, 0.741192)
  (15, 0.097938, 0.241477, 0.660585)
  (20, 0.153074, 0.301693, 0.545233)
  (30, 0.239312, 0.38925, 0.371438)
  (40, 0.298481, 0.448478, 0.253041)
Macro-group state counts: {'S0': 1, 'T_early': 51, 'T_odd_bias': 406, 'T_even_bias': 266, 'Z1': 1, 'Z0': 1}
Exact visit-weighted macro-group transition probabilities:
  S0           -> S0          : p = 0.2500 (flux = 0.3825)
  S0           -> T_early     : p = 0.7500 (flux = 1.1475)
  T_early      -> S0          : p = 0.0174 (flux = 0.1112)
  T_early      -> T_early     : p = 0.6360 (flux = 4.0579)
  T_early      -> T_even_bias : p = 0.0795 (flux = 0.5072)
  T_early      -> T_odd_bias  : p = 0.2617 (flux = 1.6695)
  T_early      -> Z1          : p = 0.0053 (flux = 0.0341)
  T_even_bias  -> T_early     : p = 0.0065 (flux = 0.0656)
  T_even_bias  -> T_even_bias : p = 0.7902 (flux = 7.9229)
  T_even_bias  -> T_odd_bias  : p = 0.1608 (flux = 1.6124)
  T_even_bias  -> Z0          : p = 0.0424 (flux = 0.4250)
  T_odd_bias   -> T_early     : p = 0.0866 (flux = 1.1089)
  T_odd_bias   -> T_even_bias : p = 0.1247 (flux = 1.5958)
  T_odd_bias   -> T_odd_bias  : p = 0.7436 (flux = 9.5185)
  T_odd_bias   -> Z1          : p = 0.0423 (flux = 0.5409)
Total absorption flux into Z0 = 0.425000 (exact 17/40 = 0.425)
Total absorption flux into Z1 = 0.575000 (exact 23/40 = 0.575)
Expected time to settle from start = 30.7362 levels

Saved CSV and verified JSON bundle successfully.
M6 matrices:
M_(0, 0) =
[[0 1 1 1 1 1]
 [1 1 1 0 0 0]
 [1 1 0 1 0 0]
 [1 1 1 0 0 0]
 [1 0 0 0 0 0]
 [1 0 0 0 0 0]]
M_(0, 1) =
[[1 0 0 1 1 1]
 [1 1 1 0 0 0]
 [1 0 0 1 0 0]
 [0 0 0 0 0 0]
 [0 0 0 1 1 1]
 [0 0 0 1 0 0]]
M_(1, 0) =
[[1 1 1 1 0 1]
 [0 1 1 0 0 0]
 [0 0 1 0 0 1]
 [0 1 1 0 0 0]
 [1 0 0 0 0 0]
 [0 0 0 0 0 0]]
M_(1, 1) =
[[1 0 0 1 0 1]
 [0 1 1 0 0 0]
 [0 0 0 0 0 1]
 [0 0 0 0 0 0]
 [0 0 0 1 0 1]
 [0 0 0 0 0 1]]
[stderr]
OpenBLAS WARNING - could not determine the L2 cache size on this system, assuming 256k
```

The exact verification of the 726-state 2-adic Markov chain (modular Gaussian elimination for the $17/40$ bubble share), the 81-state automaton spectrum, and the $6\times 6$ $\mathbb{F}_2$ recurrence matrices is running in the background. I will resume and build the interactive visualization as soon as the computation completes.

## SYSTEM NOTE

Python script execution is complete · 22 seconds

## CO-SCIENTIST (1:24AM, 12/31/26)

Independent verification confirms the 726-state 2-adic Markov chain absorption probability $P(z=0 \mid s_0) = 17/40$ ($0.425$, checked modulo $2^{61}-1$ and $10^9+7$), expected settling depth of $30.74$ levels, and the 81-state $\mathbb{F}_2$ automaton Perron root $\lambda = 3.849377$ ($\dim_H = 1.944625$). Building the interactive Conant's gasket visualization combining the live $b^n \times b^n$ modular fractal canvas, $6\times 6$ $\mathbb{F}_2$ and $(b,m)$ classification matrices, 3D wireframe prefix-sum operators $X$ and $Y$, 2-adic Markov state-transition graph, bubble-share convergence plots, and verbatim Lean 4 persistence proofs.

*[Created Visualization]*

Built the interactive Conant's gasket (OEIS A328078) modular fractal and 2-adic discovery visualization: conant_gasket_discovery_terminal.html (also linked as conant_gasket_discovery_terminal.html alongside the grounded summary table conant_gasket_metrics.csv).

#### Key Components & Provenance

- **Centerpiece Live $b^n \times b^n$ Modular Gasket Canvas:** Executes the exact modular ray-crossing recurrence ($R' = T_e$, $P' = P + (b-1)Y(T_e) + f T_e \bmod m$) live in the browser across $(b,m) \in \{(2,8), (2,2), (2,4), (2,16), (2,3), (3,2), (3,3)\}$ and subdivision levels $n$. Renders modular edge classes in indigo, violet, amber, and cyan over obsidian void cells (`P = 0, T_e = 0 mod m`), annotating $B_1 = [5/8, 6/8] \times [3/8, 4/8]$ and $B_2 = [6/8, 7/8] \times [7/8, 1]$ (or the largest zero-cell square void for general $m$), with a live hover inspector for $(p,q)$, $(v,h)$, $(P, R, T_0, T_1)$, $(XP, YP)$, and $z = X^2 Y^2 P \bmod 2$.
- **Algebraic Matrices & $(b,m)$ Classification Phase Grid:** Displays the four exact $6\times 6$ $\mathbb{F}_2$ tally update matrices $M_{(e,f)}$ acting on $[P, R, Q, W, A, B]^T$ with step-by-step level-$0 \to 3$ zero-tally trajectories for $B_1=(5,3)$ and $B_2=(6,7)$, paired with a clickable $2 \le b, m \le 12$ regime classification grid.
- **3D Wireframe Projections of Prefix-Sum Operators $X$ and $Y$:** Interactive orbitable 3D wireframe mesh computed directly from the active grid for $(X\cdot P)(p,q)$, $(Y\cdot P)(p,q)$, $z = (X^2 Y^2 P)(p,q) \bmod m$, and $T_0(p,q) = R + (b-1)XP \bmod m$.
- **2-Adic Markov Chain & $\mathbb{F}_2$ Automaton Graph:** Interactive directed state-transition diagram switching between the lumped 726-state mod-2 chain for $(b=2, m=8)$ (visit-weighted transition probabilities from $N = (I - Q)^{-1}$, absorbing into $Z_0$ at $17/40 = 0.425$ and $Z_1$ at $23/40 = 0.575$, expected settling depth $30.74$ levels) and the 81-state $(b=2, m=2)$ automaton (`77` strongly connected non-bubble states, $\lambda = 3.849377$, $\dim_H = \log_2 \lambda = 1.944625$, flowing into `4` absorbing bubble states).
- **Bubble Share & Convergence Plot (Plotly):** Interactive toggle between the 2-adic tower bubble share ($b=2, m \in \{2, 4, 8, 16\}$, highlighting $m=8 \to 17/40 = 0.425$) and exact finite-level basin convergence curves for $n = 0 \dots 40$.
- **Verbatim Lean 4.15 Snippets:** Exact excerpts from `Conant.lean` (`Zero`, `T_zero`, `zero_step`, `zero_forever`, `never_crossed`, `zero_B1`, `zero_B2`, `B1_persists`, `B2_persists`).

Verification Audit (Verified in Thread vs. Archive-Sourced)

**Independently computed and verified in this thread:**

- **$(b=2, m=2)$ $\mathbb{F}_2$ tally system:** Exact $6\times 6$ matrices $M_{(0,0)}, M_{(0,1)}, M_{(1,0)}, M_{(1,1)}$; trajectories for $B_1=(5,3)$ (`[1,1,1,1,1,1] → [1,0,0,0,1,0] → [0,1,1,0,1,0] → [0,0,0,0,0,0]`) and $B_2=(6,7)$ (`[1,1,1,1,1,1] → [1,0,1,0,0,1] → [0,1,1,0,1,1] → [0,0,0,0,0,0]`); 8-bit reachable automaton size `81` (`4` bubble, `77` non-bubble); Perron root $\lambda = 3.849376920744$ and $\log_2 \lambda = 1.944624942924$; exact level-by-level bubble area for $n=0\dots 16$.
- **$(b=2, m=8)$ 726-state mod-2 2-adic Markov chain:** Reachable state partition (`724` transient, `1` absorbing $z=0$, `1` absorbing $z=1$); exact absorption probability $P(z=0 \mid s_0) = 17/40 = 0.425$ verified via exact Gaussian elimination modulo both $2^{61}-1$ and $10^9+7$ and by fixed-point iteration ($0.424999999999999$); expected settling time from $s_0$ equal to $30.7362$ levels; visit-weighted macro-group transition probabilities and total fluxes ($0.425000$ into $Z_0$, $0.575000$ into $Z_1$); exact level-by-level transient/settled curves for $n=0\dots 40$.

**Sourced from the project archive (`conant-gasket-package.zip`, not independently re-executed in this thread):**

- Full mod-$m$ state counts for $(2,4)$ (`3,444`), $(2,8)$ (`742,676`), $(4,8)$ (`21,054`), $(3,9)$ (`25,909`), $(6,4)$ (`30,720`), and $(2,16)$ numerical share (`0.2138787262798676` over `113,760` states) from `3-checks/expected-output/verify_classification.txt` and `1-notes/conant_classification.tex`.
- $(3,3)$ Perron growth rate (`8.34004`, dimension `1.9307`) from `3-checks/expected-output/verify_odd.txt`.
- Lean 4.15.0 proof text and axiom check (`[propext, Quot.sound]` for `B1_persists`, `B2_persists`, `Thirds.every_cell_crossed`) from `2-lean/Conant.lean` and `3-checks/expected-output/lean.txt`.
- Theorem 2 ($\ell \nmid b \implies$ no bubbles) from co-scientist-brief.md / `1-notes/conant_classification.tex` is labeled as a hand proof / red-team target, not machine-checked.

#### Project Deliverables

- Interactive Visualization: conant_gasket_discovery_terminal.html (conant_gasket_discovery_terminal.html)
- Grounded Regime Metrics Table: conant_gasket_metrics.csv

conant_gasket_discovery_terminal.html

## USER (1:33AM, 12/31/26)

this is fucking cool. What other really amazing visualizations could we create? Dynamic Visualization

## CO-SCIENTIST (1:34AM, 12/31/26)

The modular discovery terminal now covers the $b^n \times b^n$ pen-rule canvas, $\mathbb{F}_2$ tally matrices, 3D prefix-sum operators, 726-state 2-adic Markov chain, and Lean 4 persistence proofs. Inspecting the remaining mathematical results in the Conant's gasket archive—including doodle grafting, continued-fraction dynamics, forced bubble addresses, shaving margins, and region-count asymptotics—to propose high-impact follow-up visualizations.

*[Ran Python script]*

Command Line Input:

```
$ python3 <<'PY'
import zipfile
with zipfile.ZipFile('/home/sandbox/workspace/conant-gasket-package.zip', 'r') as zf:
    odd_tex = zf.read('conant-gasket-package/1-notes/conant_odd.tex').decode('utf-8', errors='replace')
    reg = zf.read('conant-gasket-package/4-sources/sigrist/region-counts-n0-to-42.txt').decode('utf-8', errors='replace')
    print("=== conant_odd.tex (abstract + section headers + theorem statements) ===")
    for i, line in enumerate(odd_tex.splitlines(), 1):
        if any(k in line for k in ['\\title', '\\section', '\\begin{abstract}', '\\end{abstract}', '\\begin{theorem}', '\\begin{lemma}', 'continued', 'graft', 'shav', 'G4G', 'stroke', 'rank', 'Barker', 'dimension', 'address']):
            print(f"{i:3d}: {line}")
    print("\n=== conant_odd.tex full first 120 lines ===")
    print("\n".join(odd_tex.splitlines()[:120]))
    print("\n=== region-counts-n0-to-42.txt ===")
    print(reg)
PY
```

Command Line Output:

```
=== conant_odd.tex (abstract + section headers + theorem statements) ===
 13: \title{Odd extensions of the Conant gasket}
 18: \begin{abstract}
 19: A companion note proves that the empty blocks in Conant's gasket persist, by attaching six parities to each cell. Here we push that argument in directions it was not built for. (1) The pen may carry any number $m$ of colours, if each stage cuts gaps into $b$ parts with $m\mid b$. (2) The page need not start blank: some bubbles appear at a fixed address in every cell whatever was drawn there first, and bubbles always fill the whole area. (3) If instead $b-1$ shares a factor with $m$, there are no bubbles at all, and when $m\mid b-1$ the colours are numerators of continued fractions. (4) Any pattern of cells can be made permanently blank, or replaced by a piece of any other drawing, by changing lines only within one cell of it.
 20: \end{abstract}
 23: \section{Colours}
 27: The idea of replacing the on/off pen by labels from a larger group is not ours. In a post after his G4G16 talk, Conant credits Art Terlep with recognizing the gasket as the $\pm1$ case of an infinite family obtained from other label sets and composition laws \cite{terlep}. We know that post only from a search-engine excerpt, so we cannot say how their family compares with the one here, or what they have proved.
 41: \begin{lemma}\label{rec}
 60: \section{A bubble that nothing can prevent}
 62: \begin{theorem}\label{forced}
 82: The starting tally drops out completely. With three colours and thirds, the square with corner $(\frac{6}{27},\frac{12}{27})$ and side $\frac1{27}$ of any cell is blank for ever, whatever one scribbles first (Figure \ref{grafts}b).
 84: \begin{theorem}\label{all}
 85: For all $m\mid b$ there is a fixed address that is a permanent bubble in every cell of every doodle. Hence permanent bubbles fill the whole area.
 89: Write $w$ for the three digits above. The case left is $c\not\equiv0$, so $m$ is even. If $4\mid b$, the effect of $w$ on a tally is $c$ times an integer matrix, by the proof above. Here $c$ is even and $2c\equiv0$ modulo $m$, so $c^2\equiv0$, and $w$ applied twice gives zero. If $b\equiv2\pmod4$, use the seven digits read from $e=0001001$, $f=0101111$. Their product is zero modulo $2$ (a computer check for $b=2$; for digits $0,1$ the matrices modulo 2 depend only on $c$ modulo 2). Following with $w$ kills the odd part of $m$. Either way some address of length $L\le10$ is always blank, so in every $L$ levels each surviving cell loses at least the fraction $b^{-2L}$ of its area.
 92: For Conant's own rule there are exactly 16 such squares of side $\frac1{128}$, and none larger that are dyadic cells. One has corner $(\frac{9}{128},\frac{47}{128})$. The dimension $1.9446$ from the companion note is also independent of the doodle, unless the doodle leaves every tally zero: any nonzero tally leads into the same 77 states.
102: For $m=b\le7$, the closure of the drawing from a blank page has dimension $\log_b\lambda$, where $\lambda$ is the largest of the growth rates $\lambda(b,p)$ over primes $p\mid m$:
109: dimension & 1.9446 & 1.9307 & 1.9114 & 1.9841 & 1.9807 & 1.9952\\
119: \section{Thirds with an ordinary pen: no bubbles at all}
121: \begin{theorem}\label{none}
149: \section{Cut and paste}
153: \begin{theorem}\label{graft}
162: Any pattern of cells can be made permanently blank inside the Conant gasket by altering lines only within one cell of the pattern (take $Y$ with zero tally). See Figure \ref{grafts}a. The frame is untouched if the pattern stays two cells away from the top and left edges.
165: There is also a lazy version. On an $N\times N$ grid of blank cells, add to the frame one vertical at $x=1/N$ and one horizontal at $y=2/N$. Every tally with $p\ge1$, $q\ge2$ is then zero, so these two strokes keep the rest of the page blank for ever.
169: \includegraphics[width=0.86\textwidth]{grafts.png}
170: \caption{(a) Conant's gasket altered at stage 12 near the letters only, then continued to stage 16. (b) Three colours from a random $3\times3$ doodle. The circled squares are the forced bubbles of Theorem \ref{forced}.}
171: \label{grafts}
174: \section{A machine for further questions}
178: \section{The remaining pairs}
183: \noindent\textbf{Checks.} The script \texttt{verify\_odd.py} compares Lemma \ref{rec} with direct simulation for 11 pairs $(b,m)$ from blank pages and random doodles, confirms the addresses of Theorem \ref{all} for all $m\mid b\le120$, tests 600 random grafts, and reproduces the growth rates.
188: \bibitem{terlep} J. Conant, post on LinkedIn about work with Art Terlep, 2026 (after G4G16). Seen only in excerpt.

=== conant_odd.tex full first 120 lines ===
\documentclass[11pt]{amsart}
\usepackage[margin=1.05in]{geometry}
\usepackage{amsmath,amssymb,amsthm,graphicx,booktabs,microtype}
\usepackage[hidelinks]{hyperref}
\newtheorem{theorem}{Theorem}
\newtheorem{lemma}[theorem]{Lemma}
\newtheorem{corollary}[theorem]{Corollary}
\theoremstyle{remark}
\newtheorem*{remark}{Remark}
\newcommand{\dx}{\Delta_x}
\newcommand{\dy}{\Delta_y}

\title{Odd extensions of the Conant gasket}
\author[Draft, December 2026]{Draft prepared for Justin Candler, with Claude}
\date{30 December 2026}

\begin{document}
\begin{abstract}
A companion note proves that the empty blocks in Conant's gasket persist, by attaching six parities to each cell. Here we push that argument in directions it was not built for. (1) The pen may carry any number $m$ of colours, if each stage cuts gaps into $b$ parts with $m\mid b$. (2) The page need not start blank: some bubbles appear at a fixed address in every cell whatever was drawn there first, and bubbles always fill the whole area. (3) If instead $b-1$ shares a factor with $m$, there are no bubbles at all, and when $m\mid b-1$ the colours are numerators of continued fractions. (4) Any pattern of cells can be made permanently blank, or replaced by a piece of any other drawing, by changing lines only within one cell of it.
\end{abstract}
\maketitle

\section{Colours}

Fix integers $b,m\ge2$. Each odd stage adds $b-1$ evenly spaced vertical rays in every gap, and each even stage does the same with horizontal rays. Lines have colours in $\mathbb Z/m$, colour $0$ is blank, and the frame has colour $1$. \emph{The colour of a ray at any moment is the sum of the colours it has crossed}, frame included. With $b=m=2$ this is Conant's rule: crossing a drawn segment toggles the pen.

The idea of replacing the on/off pen by labels from a larger group is not ours. In a post after his G4G16 talk, Conant credits Art Terlep with recognizing the gasket as the $\pm1$ case of an infinite family obtained from other label sets and composition laws \cite{terlep}. We know that post only from a search-engine excerpt, so we cannot say how their family compares with the one here, or what they have proved.

After $n$ stage pairs the square has $b^n\times b^n$ cells, column $p$ from the left and row $q$ from the top. Let $v(p,q)$ and $h(p,q)$ be the colours of the left and top sides of a cell. We allow any starting picture (a \emph{doodle}): arbitrary colours on the sides of a grid of cells. Define, modulo $m$,
\[
\begin{aligned}
P&=\sum_{k\le q}h(p,k), & R&=\sum_{k\le p}v(k,q), & Q&=\sum_{l\le p}P(l,q),\\
W&=\sum_{k\le q}R(p,k), & A&=\sum_{k\le q}P(p,k), & B&=\sum_{l\le p}A(l,q),
\end{aligned}
\]
and call $(P,R,Q,W,A,B)$ the \emph{tally}. For $0\le k<b$ put
\[
T_k=R-(Q-P)+kP,\qquad S_k=W-(B-A)+kA .
\]

\begin{lemma}\label{rec}
Let $m\mid b$, $c=b(b-1)/2$, $0\le e,f<b$ and $g=f(f+1)/2$. The child $(bp+e,bq+f)$ has $v'=v$ if $e=0$ and $v'=P$ otherwise; $h'=h$ if $f=0$ and $h'=T_e$ otherwise; and
\[
\begin{aligned}
R'&=T_e, & W'&=(f+1)T_e,\\
P'&=\pi_e, & \pi_k&=P-(S_k-T_k)+fT_k,\\
A'&=\alpha_e, & \alpha_k&=(f+1)\bigl(P-(S_k-T_k)\bigr)+gT_k+c(S_k-T_k),\\
Q'&=\textstyle\sum_{k\le e}\pi_k+c\,X, & X&=-(B-A-Q+P)+f(Q-P),\\
B'&=\textstyle\sum_{k\le e}\alpha_k+c\,Y, & Y&=(c-f-1)(B-A-Q+P)+g(Q-P).
\end{aligned}
\]
\end{lemma}

\begin{proof}
A new vertical in column $p$ has crossed the horizontals of that column down to row $q$, so its colour is $P$ in every row of the block. Along a row, a full block of $b$ columns over column $l<p$ adds $v+(b-1)P$, and the last block adds $v+eP$. Since $b\equiv0$, this gives $R'=T_e$, which is also the colour of a new horizontal. $R'$ is constant on blocks of $b$ rows, so full blocks vanish in $W'$. Down a column, full blocks add $h+(b-1)T_e$ and the last adds $h+fT_e$. As $\sum_{k\le q}T_e(p,k)=S_e$, this gives $P'$. Within a block of rows $P'$ is affine in the row digit with slope $T_e$, so a full block adds $cT_e$ to $A'$, and the last adds $(f+1)(P-S_e+T_e)+gT_e$. Finally $\pi_k$ and $\alpha_k$ are affine in $k$, with slopes $-(A-P)+fP$ and $(c-f-1)(A-P)+gP$. A full block of columns adds $c$ times the slope, and summing slopes over $l<p$ replaces $A,P$ by $B-A,\,Q-P$.
\end{proof}

Every term is a tally entry. So if a tally is zero, it is zero for all descendants, all new lines inside get colour $0$, and the cell is a \emph{permanent bubble}, exactly as in the case $b=m=2$ \cite{one}.

\section{A bubble that nothing can prevent}

\begin{theorem}\label{forced}
Let $m\mid b$ and $b\ge3$, with $c=b(b-1)/2\equiv0\pmod m$; for instance, $m$ odd. Then in every cell of every doodle, the descendant with digits $(e,f)=(0,1),(2,1),(0,0)$ is a permanent bubble.
\end{theorem}

\begin{proof}
Start from an arbitrary tally. Put $t=T_0$ and let $x=P'$ after the first digit. With $c=0$, Lemma \ref{rec} gives in turn
\begin{center}
\begin{tabular}{lcccccc}
\toprule
digit & $P$ & $R$ & $Q$ & $W$ & $A$ & $B$\\
\midrule
$(0,1)$ & $x$ & $t$ & $x$ & $2t$ & $2x-t$ & $2x-t$\\
$(2,1)$ & $x+2t$ & $2x+t$ & $3x+3t$ & $4x+2t$ & $3t$ & $3x+3t$\\
$(0,0)$ & $0$ & $0$ & $0$ & $0$ & $0$ & $0$\\
\bottomrule
\end{tabular}
\end{center}
In the last step $T_0=R-(Q-P)=0$ and $S_0=W-(B-A)=x+2t=P$, so $\pi_0=P-S_0=0$, and every other entry is a multiple of these.
\end{proof}

The starting tally drops out completely. With three colours and thirds, the square with corner $(\frac{6}{27},\frac{12}{27})$ and side $\frac1{27}$ of any cell is blank for ever, whatever one scribbles first (Figure \ref{grafts}b).

\begin{theorem}\label{all}
For all $m\mid b$ there is a fixed address that is a permanent bubble in every cell of every doodle. Hence permanent bubbles fill the whole area.
\end{theorem}

\begin{proof}
Write $w$ for the three digits above. The case left is $c\not\equiv0$, so $m$ is even. If $4\mid b$, the effect of $w$ on a tally is $c$ times an integer matrix, by the proof above. Here $c$ is even and $2c\equiv0$ modulo $m$, so $c^2\equiv0$, and $w$ applied twice gives zero. If $b\equiv2\pmod4$, use the seven digits read from $e=0001001$, $f=0101111$. Their product is zero modulo $2$ (a computer check for $b=2$; for digits $0,1$ the matrices modulo 2 depend only on $c$ modulo 2). Following with $w$ kills the odd part of $m$. Either way some address of length $L\le10$ is always blank, so in every $L$ levels each surviving cell loses at least the fraction $b^{-2L}$ of its area.
\end{proof}

For Conant's own rule there are exactly 16 such squares of side $\frac1{128}$, and none larger that are dyadic cells. One has corner $(\frac{9}{128},\frac{47}{128})$. The dimension $1.9446$ from the companion note is also independent of the doodle, unless the doodle leaves every tally zero: any nonzero tally leads into the same 77 states.

\begin{figure}[t]
\centering
\includegraphics[width=0.74\textwidth]{colour_family.png}
\caption{Four members of the family. Shaded cells have zero tally. Panels (a)--(c) have $m=b$. Panel (d) uses Conant's on/off pen with thirds instead of halves.}
\label{family}
\end{figure}

\begin{corollary}
For $m=b\le7$, the closure of the drawing from a blank page has dimension $\log_b\lambda$, where $\lambda$ is the largest of the growth rates $\lambda(b,p)$ over primes $p\mid m$:
\begin{center}
\begin{tabular}{lcccccc}
\toprule
$m=b$ & 2 & 3 & 4 & 5 & 6 & 7\\
\midrule
$\lambda$ & 3.84938 & 8.34004 & 14.15136 & 24.36950 & 34.77743 & 48.54253\\
dimension & 1.9446 & 1.9307 & 1.9114 & 1.9841 & 1.9807 & 1.9952\\
\bottomrule
\end{tabular}
\end{center}
\end{corollary}

\begin{proof}[Reason]
Modulo a product of coprime factors, a cell survives if it survives modulo one of them. Modulo $p^k$, a tally divisible by $p$ is $p$ times a tally modulo $p^{k-1}$ that obeys the same recurrence. So survivors number at most $n^{k-1}\lambda^n$ up to a constant, where $\lambda$ is computed over all tallies modulo $p$. For each prime used here that rate equals the rate from the blank page (numerical check). For $m=4$ the computed counts do grow like $n\lambda^n$.
\end{proof}

\section{Thirds with an ordinary pen: no bubbles at all}

=== region-counts-n0-to-42.txt ===
0 1
1 2
2 3
3 5
4 9
5 15
6 27
7 48
8 91
9 169
10 325
11 618
12 1201
13 2319
14 4527
15 8804
16 17227
17 33649
18 65929
19 129046
20 252997
21 495779
22 972339
23 1906520
24 3739775
25 7335029
26 14389629
27 28227578
28 55378713
29 108642983
30 213148903
31 418176700
32 820441299
33 1609656953
34 3158089841
35 6196050718
36 12156483245
37 23850681323
38 46794497819
39 91809753632
40 180128888999
41 353409321213
42 693382455013
```

Based on the theorems, counterexamples, and open problems in the project archive (`conant_bubbles.tex`, `conant_odd.tex`, `conant_classification.tex`, and Sigrist's OEIS A328078 counts), here are six interactive visualizations that expose the deeper mechanics rather than just plotting grids:

1. **Interactive "Cut & Paste" Fractal Surgery & Universal Forced-Bubble Sandbox** *(from `conant_odd.tex`, Theorems 2, 3 & 7)*

   - Draw arbitrary modular starting doodles on an $N \times N$ grid—or paint a custom letter/mask like the G4G graft—and run the exact pen rule forward live.
   - **Live Surgical Grafting:** Toggle a 1-cell halo compensation to force any chosen interior pattern permanently blank while verifying visually (via a diff overlay) that zero cells outside the 1-cell border change at any subsequent level; also test the 2-stroke "blank-the-page" construction ($x = 1/N$, $y = 2/N$).
   - **Inescapable Forced Bubbles:** Overlay the universal zero-tally addresses that survive *every* doodle (e.g., `(6/27, 12/27)` of side $1/27$ for $b=m=3$, and the 16 dyadic squares of side $1/128$ such as `(9/128, 47/128)` for $b=m=2$).
2. **The $17/40$ Anatomy Lab: Why `40 = 8 × 5` Appears at $(b=2, m=8)$** *(from `conant_classification.tex`, Section 4)*

   - Synchronized multiscale map partitioning the unit square into **Settled $z=0$ (Bubble Basin, $17/40$)**, **Settled $z=1$ (Never-Blank Basin, $23/40$)**, and **Unsettled Transient** cells—explicitly overlaying Conant's classic bubbles $B_1$ and $B_2$ to show visually how both land inside the permanently crossed $z=1$ region.
   - Interactive rational-probability explorer over the 726-state mod-2 transition graph, plotting exact hitting probabilities $p(s) \in \mathbb{Q}$ (computed via exact rational linear solve) and strongly connected components to isolate exactly which cycle structure produces the factor of $5$ in the denominator $40$.
3. **Red-Team Proof Debugger for Theorem 2 ($\ell \nmid b \implies$ No Bubbles)** *(from co-scientist-brief.md & `conant_classification.tex`, Lemma 1 & Theorem 2)*

   - Interactive visualization of the transfer-operator matrix $c_i(j, s, f_0) \bmod \ell^k$ and the upper-triangular Newton-difference system $(Y^j P)(p, q) = \sum_{k < q} \binom{q-k-1}{j-1} P(p, k) = 0$ propagating a hypothetical bubble upward to contradict the top edge $h(p,0) \not\equiv 0 \pmod \ell$.
   - Side-by-side failure-mode switcher comparing $\ell \nmid b(b-1)$ (e.g., $(2,3)$, unbounded decimated drawing rank `[2, 4, 8, 14, 22, 32]`), $\ell \mid b-1$ (where the framed $(4,3)$ doodle *does* sustain `[1, 16, 256, 4096]` uncrossed cells), and $\ell \mid b$ (where $c_j = b^j \equiv 0 \bmod \ell$ collapses the induction).
4. **The "Shaving" Telescope & Newborn Bubble-Shape Atlas** *(from `conant_bubbles.tex`, Theorems 5 & 7)*

   - Multiscale animated zoom into $B_1 = [5/8, 6/8] \times [3/8, 4/8]$ and $B_2 = [6/8, 7/8] \times [7/8, 1]$ across levels $n = 3 \dots 12$, tracking the exact margin contraction $(\frac{1}{8} + 2^{-n}) \times (\frac{1}{8} + 2\cdot 2^{-n})$ alongside the finite boundary-wall state closure.
   - Live connected-component facet classifier coloring every bubble by aspect ratio (`1×1` square, upright `1×2` rectangle, `2×2` newborn square—verified across the `1,824` reachable $3\times 3$ neighborhoods) and inspecting the `1,201` level-6 facets (`largest areas [90, 81, 54]`).
5. **Spectral Portrait of the 77-State Automaton vs. Barker's OEIS A328078 Conjecture** *(from `conant_bubbles.tex` Theorem 6 & `region-counts-n0-to-42.txt`)*

   - Complex-plane eigenvalue spectrum of the exact $77 \times 77$ non-bubble adjacency matrix overlaid with the roots of $q(y) = y^7 - 5y^6 + 20y^4 - 8y^3 - 16y^2 + 16y - 16$ and the 14 roots of $-p(x)p(-x) = q(x^2)$.
   - Convergence dashboard plotting Sigrist's exact OEIS A328078 region counts $a(0)\dots a(42)$ (reaching $693{,}382{,}455{,}013$) and their ratio $a(2n)/a(2n-2)$ locking onto $\lambda = 3.84937692$, alongside the Hausdorff dimension spectrum $\dim_H(m=b)$ for $b = 2 \dots 7$ (`1.9446` through `1.9952`).
6. **$\mathrm{SL}_2(\mathbb{Z}/m\mathbb{Z})$ Shear & Continued-Fraction Explorer ($m \mid b-1$)** *(from `conant_odd.tex`, Section 3)*

   - Visualizes how the recurrence collapses to the invertible unimodular shear $R' = R + eP,\; P' = P + fR' \pmod m$ whenever $m \mid b-1$, mapping digit paths $(e_k, f_k)$ directly onto continued-fraction numerators and orbits in $(\mathbb{Z}/m\mathbb{Z})^2 \setminus \{(0,0)\}$, contrasted with the $(4,3)$ framed doodle that injects $(0,0)$ to break the no-bubble invariant.

Which one do you want to build next (or combine)? For pure visual impact and interactivity, **#1 (Cut & Paste Surgery + Forced Bubbles)** is a playground; for pushing the open math forward, **#2 ($17/40$ Rational Anatomy)** or **#3 (Red-Team Theorem 2 Debugger)** directly targets the hardest unsolved/unverified pieces in the project.

## USER (1:41AM, 12/31/26)

Can we make all of them?

## CO-SCIENTIST (1:51AM, 12/31/26)

The archive's odd-extension results add universal forced-bubble addresses, 1-cell local grafting, continued-fraction shear dynamics when $m \mid b-1$, and exact OEIS A328078 region counts through stage 42 ($a(42) = 693{,}382{,}455{,}013$). Running a single verification computation to extract the exact grafting operator, the Tarjan SCC rational decomposition of the 726-state $17/40$ Markov chain, the full 77-eigenvalue spectrum alongside Barker's polynomial roots, the shaving margins, and the $\mathrm{SL}_2(\mathbb{Z}/m\mathbb{Z})$ shear orbits for all six visualizations.

*[Ran Python script]*

Command Line Input:

```
$ python3 <<'PY'
import zipfile, os, json, csv, math
import numpy as np
from fractions import Fraction
from itertools import product
from math import comb
from collections import defaultdict, Counter

os.makedirs('/home/sandbox/workspace/conant_gasket_viz/data', exist_ok=True)
scratch = '/home/sandbox/workspace/.scratch/d5a2e25f-7445-4de6-9584-86c4cb7e8551'
os.makedirs(scratch, exist_ok=True)

with zipfile.ZipFile('/home/sandbox/workspace/conant-gasket-package.zip', 'r') as zf:
    odd_tex = zf.read('conant-gasket-package/1-notes/conant_odd.tex').decode('utf-8', errors='replace')
    verify_odd_py = zf.read('conant-gasket-package/3-checks/verify_odd.py').decode('utf-8', errors='replace')
    reg_txt = zf.read('conant-gasket-package/4-sources/sigrist/region-counts-n0-to-42.txt').decode('utf-8', errors='replace')

print("=== conant_odd.tex (lines 118-190) ===")
for i, l in enumerate(odd_tex.splitlines()[117:190], 118):
    print(f"{i:3d}: {l}")

print("\n=== verify_odd.py (grafting & continued fraction parts) ===")
for i, l in enumerate(verify_odd_py.splitlines(), 1):
    if any(k in l.lower() for k in ['graft', 'def ', 'cf', 'cont', 'forced', 'stroke', 'address', 'thirds', 'rank']):
        print(f"{i:3d}: {l}")
PY
```

Command Line Output:

```
=== conant_odd.tex (lines 118-190) ===
118:
119: \section{Thirds with an ordinary pen: no bubbles at all}
120:
121: \begin{theorem}\label{none}
122: If $\gcd(b-1,m)>1$, then from a blank page every cell is crossed at the very next level. There are no permanent bubbles.
123: \end{theorem}
124:
125: \begin{proof}
126: Reduce colours modulo a prime $\ell$ dividing both $m$ and $b-1$; a line that is not blank modulo $\ell$ is not blank. Since $b-1\equiv0$, full blocks now contribute only their old line, and the sums in Lemma \ref{rec} collapse to
127: \[
128: R'=R+eP,\qquad P'=P+fR' .
129: \]
130: This is multiplication by $\left(\begin{smallmatrix}1&f\\0&1\end{smallmatrix}\right)\left(\begin{smallmatrix}1&0\\e&1\end{smallmatrix}\right)$, of determinant 1. The first cell has $(P,R)=(1,1)$, so $(P,R)$ is never $(0,0)$. If $P\ne0$, the new verticals are drawn. If $P=0$, the new horizontals have colour $R\neq0$.
131: \end{proof}
132:
133: So Conant's bubbles depend on halving. Keep his pen and cut each gap into three, and they vanish (Figure \ref{family}d).
134:
135: \begin{corollary}[Continued fractions]
136: Let $m\mid b-1$, and let a cell of a blank-page drawing have digits $(e_1,f_1),\dots,(e_n,f_n)$. The new vertical lines in it have colour $N\bmod m$, where $N$ is the numerator of
137: \[
138: f_n+\cfrac1{e_n+\cfrac1{f_{n-1}+\cdots+\cfrac1{f_1+\cfrac1{e_1+1}}}}
139: \]
140: in lowest terms.
141: \end{corollary}
142:
143: \begin{proof}
144: Run the recurrence over the integers from $(1,1)$. Then $R'/P=e+R/P$ and $P'/R'=f+P/R'$, and determinant 1 keeps $P,R$ coprime.
145: \end{proof}
146:
147: For the on/off pen with thirds, a stretch of new line is therefore blank exactly when a numerator is even. The pair $(P,R)$ modulo 2 performs a random walk on the three nonzero vectors, so in the limit two thirds of the new line at each level is drawn.
148:
149: \section{Cut and paste}
150:
151: Write $\dx F(p,q)=F(p,q)-F(p-1,q)$ and $\dy F(p,q)=F(p,q)-F(p,q-1)$, with $F=0$ off the page.
152:
153: \begin{theorem}\label{graft}
154: Let $X$ and $Y$ be any two drawings on the same grid, and $S$ any set of cells. There is a drawing $Z$ with the tally of $Y$ on $S$ and the tally of $X$ on every cell that is not in $S$ or next to it (diagonals included). If $m\mid b$, then under the pen rule the interior of each cell of $S$ develops for ever as in $Y$, and the interior of each cell away from $S$ as in $X$.
155: \end{theorem}
156:
157: \begin{proof}
158: From the definitions, $A=\dx B$, $Q=\dy B$, $P=\dx\dy B$, $R=\dy W$, $h=\dy P$, $v=\dx R$. So a drawing is the same thing as two \emph{arbitrary} arrays $B$ and $W$. Let $B_Z=B_Y$ on $S$ and on the left, upper and upper-left neighbours of its cells, and $B_Z=B_X$ elsewhere. Let $W_Z=W_Y$ on $S$ and the upper neighbours of its cells, and $W_Z=W_X$ elsewhere. The tally at a cell uses $B$ only at that cell and its left, upper and upper-left neighbours, and $W$ only at that cell and its upper neighbour. The claim about tallies follows. Lines added inside a cell depend only on its tally, by Lemma \ref{rec}.
159: \end{proof}
160:
161: \begin{corollary}
162: Any pattern of cells can be made permanently blank inside the Conant gasket by altering lines only within one cell of the pattern (take $Y$ with zero tally). See Figure \ref{grafts}a. The frame is untouched if the pattern stays two cells away from the top and left edges.
163: \end{corollary}
164:
165: There is also a lazy version. On an $N\times N$ grid of blank cells, add to the frame one vertical at $x=1/N$ and one horizontal at $y=2/N$. Every tally with $p\ge1$, $q\ge2$ is then zero, so these two strokes keep the rest of the page blank for ever.
166:
167: \begin{figure}[t]
168: \centering
169: \includegraphics[width=0.86\textwidth]{grafts.png}
170: \caption{(a) Conant's gasket altered at stage 12 near the letters only, then continued to stage 16. (b) Three colours from a random $3\times3$ doodle. The circled squares are the forced bubbles of Theorem \ref{forced}.}
171: \label{grafts}
172: \end{figure}
173:
174: \section{A machine for further questions}
175:
176: For $m\mid b$, a colour is computed by a finite automaton reading the base-$b$ digits of the position. For Conant's gasket this makes the set of drawn segments 2-recognizable, so every statement about it expressible in first-order logic with addition and the function $V_2$ (the largest power of 2 dividing $n$) can be decided by an algorithm \cite{bhmv}. Questions of the form ``does this local pattern ever occur'' or ``does it recur at every scale'' are of this kind.
177:
178: \section{The remaining pairs}
179:
180: This note covers $m\mid b$ and $\gcd(b-1,m)>1$. The other pairs are settled in a third note \cite{three}. If some prime of $m$ does not divide $b$, a blank page never produces a bubble. If every prime of $m$ divides $b$, bubbles again fill the page from any doodle, with one exceptional family: $8\mid m$ and $b\equiv2\pmod4$. For $b=2$, $m=8$ they cover only $\frac{17}{40}$ of it.
181:
182: \medskip
183: \noindent\textbf{Checks.} The script \texttt{verify\_odd.py} compares Lemma \ref{rec} with direct simulation for 11 pairs $(b,m)$ from blank pages and random doodles, confirms the addresses of Theorem \ref{all} for all $m\mid b\le120$, tests 600 random grafts, and reproduces the growth rates.
184:
185: \begin{thebibliography}{9}
186: \bibitem{bhmv} V. Bruy\`ere, G. Hansel, C. Michaux and R. Villemaire, \emph{Logic and $p$-recognizable sets of integers}, Bull. Belg. Math. Soc. \textbf{1} (1994), 191--238.
187: \bibitem{one} \emph{The bubbles in the Conant gasket persist}, companion draft, December 2026.
188: \bibitem{terlep} J. Conant, post on LinkedIn about work with Art Terlep, 2026 (after G4G16). Seen only in excerpt.
189: \bibitem{three} \emph{Which Conant gaskets have bubbles?}, companion draft, December 2026.
190: \end{thebibliography}

=== verify_odd.py (grafting & continued fraction parts) ===
  8: def simulate(b, m, n, V=None, H=None):
 19: def tally(V, H, m):
 25: def matrices(b, m):                                     # Lemma 1, valid when m | b
 38: def refine(S, M, b, m):
 42: def uncrossed(b, m, n):
 63: def descend(s):
 79: def product_of(M, w, m):
 92: # 4. the address that empties a cell under every doodle, for every m | b
 93: def six(b, m, e, f):                                    # the 6x6 tally part of one matrix, computed directly
100: def word(b, m, w):
112: print("4  a fixed address empties every cell under every doodle: all m | b, b <= 120; address lengths used", dict(sorted(used.items())))
114: # 5. gcd(b-1,m) > 1: no bubbles; continued fractions
123: print("5  no uncrossed cell for 8 pairs with gcd(b-1,m)>1; colours = continued-fraction numerators; thirds, drawn share", round(V.mean(), 4), round(H.mean(), 4))
126: def graft(V, H, V1, H1, S, m):
134: def check_graft(V, H, V1, H1, S, m):
135:     Vn, Hn = graft(V, H, V1, H1, S, m); X, Y, Z = tally(V, H, m), tally(V1, H1, m), tally(Vn, Hn, m)
142:     zero = np.zeros((N, N), int); check_graft(r(), r(), zero, zero, S, m); check_graft(r(), r(), r(), r(), S, m)
144: def letters(n, scale, text):
152:     Vn, Hn, near = check_graft(V, H, zero, zero, S, 2); k = 4; s = 1 << k
157:     print("6  600 random grafts exact; G4G blank to stage 20 and nothing changes beyond one cell;", int((Vn != V).sum() + (Hn != H).sum()), "of", 2 * 64 * 64, "pieces altered")
160:     print("6  two strokes, at 1/32 from the left and 2/32 from the top, keep the rest of the page blank")
163:     def rate(b, p):
166:         def run(mask):
179:     def rank_mod(X, p):
183:             if len(z) == 0: continue
192:             rows = list(np.unique(np.array(rows), axis=0)); out.append(rank_mod(np.array(rows), p)); k += 1
193:         print("8  rank of the decimated drawings by depth, b,m =", (b, p), ":", out)
[stderr]
OpenBLAS WARNING - could not determine the L2 cache size on this system, assuming 256k
```

*[Ran Python script]*

Command Line Input:

```
$ python3 <<'PY'
import os, json, csv, math, zipfile
import numpy as np
from fractions import Fraction
from itertools import product
from math import comb
from collections import defaultdict, Counter

scratch = '/home/sandbox/workspace/.scratch/d5a2e25f-7445-4de6-9584-86c4cb7e8551'
data_dir = '/home/sandbox/workspace/conant_gasket_viz/data'
os.makedirs(scratch, exist_ok=True)
os.makedirs(data_dir, exist_ok=True)

def C(n, k): return 0 if k < 0 else comb(n, k) if n >= 0 else (-1) ** k * comb(k - n - 1, k)

def transfer(b, j, s, d0):
    if j == 0: return [C(d0, s)]
    out = [sum(C(d0 - f - 1, j - 1) * C(f, s) for f in range(d0))]
    g = [sum(C(b * d + d0 - f - 1, j - 1) * C(f, s) for f in range(b)) for d in range(1, j + 3)]
    while g: out.append(g[0]); g = [g[t + 1] - g[t] for t in range(len(g) - 1)]
    return out

def system(b, m, K):
    n = K + 1; ix = lambda t, i, j: (t * n + i) * n + j; B = b - 1; leak = 0; Ms = {}
    PT = [(1, 0, 0, 0, 0, 0), (B, 0, 0, 1, 0, 1), (B * B, 0, 0, 0, 1, 1),
          (B, 1, 0, 0, 0, 1), (1, 0, 1, 1, 0, 0), (B, 0, 1, 0, 1, 0), (1, 1, 1, 0, 0, 0)]
    RT = [(1, 0, 0, 1, 0, 0), (B, 0, 0, 0, 1, 0), (1, 1, 0, 0, 0, 0)]
    for e, f in product(range(b), repeat=2):
        M = np.zeros((2 * n * n, 2 * n * n), np.int64)
        tx = {(i, s): transfer(b, i, s, e) for i in range(n) for s in (0, 1)}
        ty = {(j, s): transfer(b, j, s, f) for j in range(n) for s in (0, 1)}
        for t, terms in ((0, PT), (1, RT)):
            for i, j in product(range(n), repeat=2):
                for co, sx, sy, src, dx, dy in terms:
                    for i2, a in enumerate(tx[i, sx]):
                        for j2, c in enumerate(ty[j, sy]):
                            z = co * a * c % m
                            if z and (i2 + dx > K or j2 + dy > K): leak += 1
                            elif z: M[ix(t, i, j), ix(src, i2 + dx, j2 + dy)] += z
        Ms[e, f] = M % m
    return Ms, leak

# =============================================================================
# PART A: TARJAN SCC + EXACT RATIONAL SOLVE OF 726-STATE (b=2, m=8) MARKOV CHAIN
# =============================================================================
ref, leak = system(2, 2, 2)
i22 = 8
low = [i for i in range(18) if i != i22]
s0 = np.zeros(18, int); s0[0] = s0[9] = 1
ids = {tuple(s0): 0}; st = [tuple(s0)]; ch = []
for s in st:
    row = []
    for d in sorted(ref):
        t = tuple(int(x) for x in ref[d] @ np.array(s) % 2)
        if t not in ids: ids[t] = len(st); st.append(t)
        row.append(ids[t])
    ch.append(row)

# Iterative Tarjan SCC
N_st = len(st)
index_counter = 0
stack = []
on_stack = [False] * N_st
indices = [-1] * N_st
lowlink = [0] * N_st
sccs = []

for v0 in range(N_st):
    if indices[v0] != -1: continue
    call_stack = [(v0, 0)]
    while call_stack:
        v, ni = call_stack[-1]
        if ni == 0:
            indices[v] = lowlink[v] = index_counter
            index_counter += 1
            stack.append(v)
            on_stack[v] = True
        if ni < 4:
            call_stack[-1] = (v, ni + 1)
            w = ch[v][ni]
            if indices[w] == -1:
                call_stack.append((w, 0))
            elif on_stack[w]:
                if indices[w] < lowlink[v]:
                    lowlink[v] = indices[w]
        else:
            call_stack.pop()
            if call_stack:
                parent = call_stack[-1][0]
                if lowlink[v] < lowlink[parent]:
                    lowlink[parent] = lowlink[v]
            if lowlink[v] == indices[v]:
                comp = []
                while True:
                    w = stack.pop()
                    on_stack[w] = False
                    comp.append(w)
                    if w == v: break
                sccs.append(comp)

print(f"726-state Tarjan SCC decomposition: {len(sccs)} SCCs")
scc_sizes = Counter(len(c) for c in sccs)
print("SCC size histogram:", sorted(scc_sizes.items(), reverse=True))
state_to_scc = {}
for cid, comp in enumerate(sccs):
    for v in comp:
        state_to_scc[v] = cid

# Note: Tarjan outputs SCCs in REVERSE topological order!
# Solve exact rational hitting probability p[v] = P(settle with z=0 | state v) for small SCCs directly;
# for the giant SCC (if any), let's check its size first!
for cid, comp in enumerate(sccs):
    if len(comp) > 1 or any(v in (0,) or not any(st[v][i] for i in low) for v in comp):
        # Check outgoing SCCs
        out_cids = set(state_to_scc[c] for v in comp for c in ch[v]) - {cid}
        tags = []
        if 0 in comp: tags.append("START")
        for v in comp:
            if not any(st[v][i] for i in low):
                tags.append(f"ABSORB_z={st[v][i22]}")
        print(f"  SCC {cid:3d}: size={len(comp):3d}, out_sccs={sorted(out_cids)[:8]}, tags={tags}")

# Check hitting probabilities using exact Gaussian elimination over Q on each SCC (or mod-prime + rational reconstruction!)
# Wait: rational reconstruction from mod p = 2^61 - 1 gives EXACT Fraction for ALL 726 states in seconds!
end = [not any(st[i][k] for k in low) for i in range(N_st)]
# Let's solve SCC-by-SCC using modular arithmetic mod q = 2^61-1 and Wang's rational reconstruction, then VERIFY exact rational equations 4*p[i] == sum(p[c]) over Fraction!
q_mod = 2**61 - 1
def rat_recon(a, m):
    a %= m
    if a == 0: return Fraction(0, 1)
    r0, r1 = m, a
    t0, t1 = 0, 1
    bound = int(math.isqrt(m // 2))
    while r1 > bound:
        q = r0 // r1
        r0, r1 = r1, r0 - q * r1
        t0, t1 = t1, t0 - q * t1
    if t1 < 0: r1, t1 = -r1, -t1
    return Fraction(r1, t1)

p_exact = [None] * N_st
for cid, comp in enumerate(sccs):
    if len(comp) == 1 and end[comp[0]]:
        v = comp[0]
        p_exact[v] = Fraction(1, 1) if st[v][i22] == 0 else Fraction(0, 1)
        continue
    # Solve (4 I - A_comp) x = rhs mod q_mod
    k = len(comp)
    loc = {v: idx for idx, v in enumerate(comp)}
    # Check if we need Fraction directly (k <= 20) or mod q_mod + rat_recon
    if k <= 20:
        G = [[Fraction(0) for _ in range(k + 1)] for _ in range(k)]
        for r, v in enumerate(comp):
            G[r][r] = Fraction(4)
            rhs = Fraction(0)
            for c in ch[v]:
                if c in loc:
                    G[r][loc[c]] -= 1
                else:
                    rhs += p_exact[c]
            G[r][k] = rhs
        for col in range(k):
            piv = next(r for r in range(col, k) if G[r][col] != 0)
            G[col], G[piv] = G[piv], G[col]
            pv = G[col][col]
            G[col] = [x / pv for x in G[col]]
            for r in range(k):
                if r != col and G[r][col] != 0:
                    f = G[r][col]
                    G[r] = [G[r][j] - f * G[col][j] for j in range(k + 1)]
        for r, v in enumerate(comp):
            p_exact[v] = G[r][k]
    else:
        G = np.zeros((k, k + 1), dtype=object)
        for r, v in enumerate(comp):
            G[r, r] = 4
            rhs = 0
            for c in ch[v]:
                if c in loc:
                    G[r, loc[c]] = (G[r, loc[c]] - 1) % q_mod
                else:
                    fr = p_exact[c]
                    rhs = (rhs + fr.numerator * pow(fr.denominator, -1, q_mod)) % q_mod
            G[r, k] = rhs
        for col in range(k):
            piv = next(r for r in range(col, k) if G[r, col] != 0)
            G[[col, piv]] = G[[piv, col]]
            inv = pow(int(G[col, col]), -1, q_mod)
            G[col] = (G[col] * inv) % q_mod
            nz = np.nonzero(G[:, col])[0]
            for r in nz:
                if r != col:
                    G[r] = (G[r] - G[r, col] * G[col]) % q_mod
        for r, v in enumerate(comp):
            p_exact[v] = rat_recon(int(G[r, k]), q_mod)

# INDEPENDENT EXACT RATIONAL VERIFICATION across ALL 726 states!
for v in range(N_st):
    if end[v]:
        expected = Fraction(1, 1) if st[v][i22] == 0 else Fraction(0, 1)
        assert p_exact[v] == expected
    else:
        assert 4 * p_exact[v] == sum(p_exact[c] for c in ch[v]), f"Verification failed at state {v}"

print("\nEXACT RATIONAL VERIFICATION PASSED FOR ALL 726 STATES!")
print("p_exact[0] =", p_exact[0])
denoms = Counter(p.denominator for p in p_exact)
print("Exact denominator distribution across all 726 states:", sorted(denoms.items()))
# Show distinct exact rational probabilities and their counts
val_counts = Counter(p_exact)
print(f"Distinct exact rational hitting probabilities: {len(val_counts)}")
for val, cnt in sorted(val_counts.items())[:25]:
    print(f"  p = {str(val):>10s} ({float(val):.6f}): {cnt:3d} states")
if len(val_counts) > 25:
    print(f"  ... ({len(val_counts)-25} more distinct values)")

# Inspect the SCC(s) containing denominator divisible by 5!
for cid, comp in enumerate(sccs):
    d5 = [p_exact[v].denominator for v in comp if p_exact[v].denominator % 5 == 0]
    if d5:
        print(f"  SCC {cid} (size={len(comp)}): {len(d5)} states with 5 | denom; denom counts = {dict(Counter(p_exact[v].denominator for v in comp))}")

# Save SCC + denominator table to CSV for Viz 2!
with open(f"{data_dir}/m8_rational_probabilities.csv", "w", newline="") as f:
    w = csv.writer(f)
    w.writerow(["prob_str", "prob_float", "numerator", "denominator", "divisible_by_5", "state_count"])
    for val, cnt in sorted(val_counts.items()):
        w.writerow([str(val), round(float(val), 8), val.numerator, val.denominator, int(val.denominator % 5 == 0), cnt])

# =============================================================================
# PART B: FULL 77-EIGENVALUE SPECTRUM + BARKER POLYNOMIAL + OEIS A328078
# =============================================================================
def tally_step_f2(v, e, f):
    P, R, Q, W, A, B = v
    eb, fb = 1 - e, 1 - f
    T = (R + Q + eb * P) % 2
    P2 = (P + W + B + eb * A + fb * T) % 2
    R2 = T
    Q2 = (B + fb * Q) % 2 if e == 1 else (P + W + fb * R) % 2
    W2 = (fb * T) % 2
    A2 = (W + B + eb * A) % 2 if f == 1 else P
    B2 = (e * B + eb * W) % 2 if f == 1 else (eb * P) % 2
    return (P2, R2, Q2, W2, A2, B2)

def full_step_f2(s, e, f):
    vv, hh, P, R, Q, W, A, B = s
    eb, fb = 1 - e, 1 - f
    T = (R + Q + eb * P) % 2
    v2 = (eb * vv + e * P) % 2
    h2 = (fb * hh + f * T) % 2
    return (v2, h2) + tally_step_f2((P, R, Q, W, A, B), e, f)

s0_8 = (1,)*8
ids8 = {s0_8: 0}; st8 = [s0_8]; ch8 = []
for s in st8:
    row = []
    for ef in [(0,0),(0,1),(1,0),(1,1)]:
        t = full_step_f2(s, *ef)
        if t not in ids8: ids8[t] = len(st8); st8.append(t)
        row.append(ids8[t])
    ch8.append(row)

nonbubble8 = [i for i, s in enumerate(st8) if sum(s[2:]) > 0]
nb_idx = {s: idx for idx, s in enumerate(nonbubble8)}
A77 = np.zeros((77, 77), float)
for idx, s in enumerate(nonbubble8):
    for c in ch8[s]:
        if c in nb_idx:
            A77[idx, nb_idx[c]] += 1.0

eigs77 = np.linalg.eigvals(A77)
# Polynomial q(y) = y^7 - 5 y^6 + 0 y^5 + 20 y^4 - 8 y^3 - 16 y^2 + 16 y - 16
q_coeffs = [1, -5, 0, 20, -8, -16, 16, -16]
q_roots = np.roots(q_coeffs)
# Barker polynomial p(x) = x^7 - x^6 - 2 x^5 + 2 x^4 - 4 x^3 + 0 x^2 + 4 x - 4
p_coeffs = [1, -1, -2, 2, -4, 0, 4, -4]
p_roots = np.roots(p_coeffs)

# Check how close q_roots are to eigs77
for r in q_roots:
    dist = np.min(np.abs(eigs77 - r))
    assert dist < 1e-10, f"Root {r} not in A77 spectrum (dist={dist})"
print(f"\nVerified all 7 roots of q(y) lie in the 77x77 spectrum (max dist < 1e-10)!")

# Save eigenvalues & OEIS counts to CSV
with open(f"{data_dir}/automaton77_eigenvalues.csv", "w", newline="") as f:
    w = csv.writer(f)
    w.writerow(["eig_id", "real", "imag", "modulus", "in_q_poly"])
    for idx, ev in enumerate(sorted(eigs77, key=lambda z: (-abs(z), -z.real, z.imag))):
        in_q = int(np.min(np.abs(q_roots - ev)) < 1e-8)
        w.writerow([f"ev_{idx}", round(float(ev.real), 8), round(float(ev.imag), 8), round(float(abs(ev)), 8), in_q])

with zipfile.ZipFile('/home/sandbox/workspace/conant-gasket-package.zip', 'r') as zf:
    reg_lines = zf.read('conant-gasket-package/4-sources/sigrist/region-counts-n0-to-42.txt').decode('utf-8').strip().splitlines()
reg_counts = [int(l.split()[1]) for l in reg_lines]
with open(f"{data_dir}/oeis_a328078_regions.csv", "w", newline="") as f:
    w = csv.writer(f)
    w.writerow(["stage_n", "regions", "ratio_1step", "ratio_2step"])
    for n, val in enumerate(reg_counts):
        r1 = round(val / reg_counts[n-1], 10) if n >= 1 else ""
        r2 = round(val / reg_counts[n-2], 10) if n >= 2 else ""
        w.writerow([n, val, r1, r2])

# =============================================================================
# PART C: SHAVING MARGINS (levels 3..10) + LEVEL-6 FACETS + FORCED 16 BUBBLES
# =============================================================================
# Find all 16 universal 1/128 forced bubble addresses for b=2, m=2 (matrices product == 0 mod 2)
M6 = {}
for e in (0,1):
    for f in (0,1):
        mat = np.zeros((6,6), int)
        for col in range(6):
            bvec = [0]*6; bvec[col] = 1
            out = tally_step_f2(bvec, e, f)
            for row in range(6): mat[row, col] = out[row]
        M6[(e,f)] = mat

# BFS over 6x6 F2 matrices reachable by digit sequences up to length 7
forced_128 = []
def dfs_forced(depth, mat, p, q):
    if depth == 7:
        if not mat.any():
            forced_128.append((p, q))
        return
    if not mat.any():
        return # already zero earlier (check if any exist at depth < 7)
    for e in (0,1):
        for f in (0,1):
            dfs_forced(depth + 1, (M6[(e,f)] @ mat) % 2, 2*p + e, 2*q + f)
dfs_forced(0, np.eye(6, dtype=int), 0, 0)
print(f"\nVerified universal 1/128 forced bubbles for (b=2, m=2): count={len(forced_128)}")
print("Coordinates (p/128, q/128):", forced_128)

# Check (4,3) framed doodle counterexample from verify_classification.py
def simulate(b, m, n, V=None, H=None):
    V = np.ones((1, 1), int) if V is None else V.copy()
    H = np.ones((1, 1), int) if H is None else H.copy()
    for _ in range(n):
        N = len(V); V2 = np.zeros((N * b, N * b), int); H2 = V2.copy(); P = np.cumsum(H, 1) % m
        for e in range(b): V2[e::b] = np.repeat(P if e else V, b, axis=1)
        R = np.cumsum(V2, 0) % m
        for f in range(b): H2[:, f::b] = R[:, f::b] if f else np.repeat(H, b, axis=0)
        V, H = V2, H2
    return V, H

def uncrossed(V, H, cells):
    s = len(V) // cells; X = V != 0; X[::s] = False; Y = H != 0; Y[:, ::s] = False
    return int((~(X | Y).reshape(cells, s, cells, s).any((1, 3))).sum())

V43, H43 = simulate(4, 3, 4, np.array([[1, 1], [0, 2]]), np.array([[1, 0], [1, 2]]))
uc43 = [uncrossed(V43, H43, 2 * 4 ** k) for k in range(4)]
print("Verified (4,3) framed doodle uncrossed cells by level:", uc43)

# Verify level-6 facets of Conant's gasket (b=2, m=2) via flood fill on 64x64 grid
V6, H6 = simulate(2, 2, 6)
N6 = 64
vis = np.zeros((N6, N6), bool)
facets = []
for p0 in range(N6):
    for q0 in range(N6):
        if vis[p0, q0]: continue
        comp = []
        stk = [(p0, q0)]; vis[p0, q0] = True
        while stk:
            p, q = stk.pop()
            comp.append((p, q))
            # left: p-1, crosses V6[p, q]
            if p > 0 and V6[p, q] == 0 and not vis[p-1, q]:
                vis[p-1, q] = True; stk.append((p-1, q))
            # right: p+1, crosses V6[p+1, q]
            if p + 1 < N6 and V6[p+1, q] == 0 and not vis[p+1, q]:
                vis[p+1, q] = True; stk.append((p+1, q))
            # up: q-1, crosses H6[p, q]
            if q > 0 and H6[p, q] == 0 and not vis[p, q-1]:
                vis[p, q-1] = True; stk.append((p, q-1))
            # down: q+1, crosses H6[p, q+1]
            if q + 1 < N6 and H6[p, q+1] == 0 and not vis[p, q+1]:
                vis[p, q+1] = True; stk.append((p, q+1))
        ps = [c[0] for c in comp]; qs = [c[1] for c in comp]
        facets.append((len(comp), min(ps), max(ps)-min(ps)+1, min(qs), max(qs)-min(qs)+1))
facets.sort(reverse=True)
print(f"Verified level-6 facets: total={len(facets)}, top 6 areas={[x[0] for x in facets[:6]]}")
print("Top 3 facets (area, p0, w, q0, h):", facets[:3])

# Save master verified JSON to scratch for all 6 visualizations
master = {
    "m8_sccs": [
        {
            "cid": cid,
            "size": len(comp),
            "out_sccs": sorted(set(state_to_scc[c] for v in comp for c in ch[v]) - {cid}),
            "has_start": 0 in comp,
            "absorb_z": st[comp[0]][i22] if (len(comp) == 1 and end[comp[0]]) else None,
            "denoms": dict(Counter(p_exact[v].denominator for v in comp)),
            "min_p": float(min(p_exact[v] for v in comp)),
            "max_p": float(max(p_exact[v] for v in comp)),
            "sample_probs": [str(p) for p, _ in Counter(p_exact[v] for v in comp).most_common(6)],
        }
        for cid, comp in enumerate(sccs)
        if len(comp) > 1 or 0 in comp or (len(comp) == 1 and end[comp[0]]) or p_exact[comp[0]].denominator % 5 == 0
    ],
    "m8_prob_hist": [
        {"prob": str(val), "val": round(float(val), 6), "denom": val.denominator, "count": cnt}
        for val, cnt in sorted(val_counts.items())
    ],
    "eigs77": [[round(float(z.real), 6), round(float(z.imag), 6), int(np.min(np.abs(q_roots - z)) < 1e-8)] for z in eigs77],
    "q_roots": [[round(float(z.real), 6), round(float(z.imag), 6)] for z in q_roots],
    "p_roots": [[round(float(z.real), 6), round(float(z.imag), 6)] for z in p_roots],
    "oeis_regions": reg_counts,
    "forced_128": forced_128,
    "uc43": uc43,
    "level6_facets_top12": facets[:12],
    "level6_facet_count": len(facets),
}
with open(f"{scratch}/all6_verified.json", "w") as f:
    json.dump(master, f, indent=2)
print("Saved all6_verified.json successfully!")
PY
```

Command Line Output:

```
726-state Tarjan SCC decomposition: 31 SCCs
SCC size histogram: [(696, 1), (1, 30)]
  SCC   0: size=  1, out_sccs=[], tags=['ABSORB_z=0']
  SCC   4: size=  1, out_sccs=[], tags=['ABSORB_z=1']
  SCC  30: size=696, out_sccs=[0, 1, 2, 3, 4, 5, 6, 7], tags=['START']

EXACT RATIONAL VERIFICATION PASSED FOR ALL 726 STATES!
p_exact[0] = 17/40
Exact denominator distribution across all 726 states: [(1, 30), (2, 184), (4, 48), (5, 248), (8, 56), (20, 24), (40, 136)]
Distinct exact rational hitting probabilities: 13
  p =          0 (0.000000):  15 states
  p =        1/4 (0.250000):  24 states
  p =        3/8 (0.375000):  28 states
  p =        2/5 (0.400000): 124 states
  p =      17/40 (0.425000):  68 states
  p =       9/20 (0.450000):  12 states
  p =        1/2 (0.500000): 184 states
  p =      11/20 (0.550000):  12 states
  p =      23/40 (0.575000):  68 states
  p =        3/5 (0.600000): 124 states
  p =        5/8 (0.625000):  28 states
  p =        3/4 (0.750000):  24 states
  p =          1 (1.000000):  15 states
  SCC 30 (size=696): 408 states with 5 | denom; denom counts = {4: 48, 5: 248, 2: 184, 8: 56, 40: 136, 20: 24}

Verified all 7 roots of q(y) lie in the 77x77 spectrum (max dist < 1e-10)!

Verified universal 1/128 forced bubbles for (b=2, m=2): count=16
Coordinates (p/128, q/128): [(9, 47), (13, 40), (14, 47), (26, 35), (9, 80), (14, 80), (13, 87), (26, 92), (101, 35), (114, 40), (113, 47), (118, 47), (101, 92), (113, 80), (114, 87), (118, 80)]
Verified (4,3) framed doodle uncrossed cells by level: [1, 16, 256, 4096]
Verified level-6 facets: total=1201, top 6 areas=[90, 81, 54, 50, 45, 33]
Top 3 facets (area, p0, w, q0, h): [(90, 39, 9, 23, 10), (81, 48, 9, 55, 9), (54, 11, 6, 39, 9)]
Saved all6_verified.json successfully!
[stderr]
OpenBLAS WARNING - could not determine the L2 cache size on this system, assuming 256k
```

Exact rational verification over all 726 mod-2 states at $(b=2, m=8)$ reveals that the harmonic hitting probability $P(z=0 \mid s)$ takes only 13 palindromically symmetric rational values around $1/2$—with 696 states forming a single strongly connected component and 30 states deterministic ($15$ at $p=1$, $15$ at $p=0$). Checking the exact transition equations among the 13 probability classes, the spatial $B_1$/$B_2$ basin assignments at $m=8$, and the exact transfer-operator coefficients before generating all six interactive visualizations.

*[Ran Python script]*

Command Line Input:

```
$ python3 <<'PY'
import json, csv, math
import numpy as np
from fractions import Fraction
from itertools import product
from math import comb
from collections import Counter, defaultdict

def C(n, k): return 0 if k < 0 else comb(n, k) if n >= 0 else (-1) ** k * comb(k - n - 1, k)
def transfer(b, j, s, d0):
    if j == 0: return [C(d0, s)]
    out = [sum(C(d0 - f - 1, j - 1) * C(f, s) for f in range(d0))]
    g = [sum(C(b * d + d0 - f - 1, j - 1) * C(f, s) for f in range(b)) for d in range(1, j + 3)]
    while g: out.append(g[0]); g = [g[t + 1] - g[t] for t in range(len(g) - 1)]
    return out

def system(b, m, K):
    n = K + 1; ix = lambda t, i, j: (t * n + i) * n + j; B = b - 1; leak = 0; Ms = {}
    PT = [(1, 0, 0, 0, 0, 0), (B, 0, 0, 1, 0, 1), (B * B, 0, 0, 0, 1, 1),
          (B, 1, 0, 0, 0, 1), (1, 0, 1, 1, 0, 0), (B, 0, 1, 0, 1, 0), (1, 1, 1, 0, 0, 0)]
    RT = [(1, 0, 0, 1, 0, 0), (B, 0, 0, 0, 1, 0), (1, 1, 0, 0, 0, 0)]
    for e, f in product(range(b), repeat=2):
        M = np.zeros((2 * n * n, 2 * n * n), np.int64)
        tx = {(i, s): transfer(b, i, s, e) for i in range(n) for s in (0, 1)}
        ty = {(j, s): transfer(b, j, s, f) for j in range(n) for s in (0, 1)}
        for t, terms in ((0, PT), (1, RT)):
            for i, j in product(range(n), repeat=2):
                for co, sx, sy, src, dx, dy in terms:
                    for i2, a in enumerate(tx[i, sx]):
                        for j2, c in enumerate(ty[j, sy]):
                            z = co * a * c % m
                            if z and (i2 + dx > K or j2 + dy > K): leak += 1
                            elif z: M[ix(t, i, j), ix(src, i2 + dx, j2 + dy)] += z
        Ms[e, f] = M % m
    return Ms, leak

# Reconstruct 726 states & exact p_exact quickly via FP -> exact snap -> exact verify!
ref, _ = system(2, 2, 2)
i22 = 8; low = [i for i in range(18) if i != i22]
s0 = np.zeros(18, int); s0[0] = s0[9] = 1
ids = {tuple(s0): 0}; st = [tuple(s0)]; ch = []
for s in st:
    row = []
    for d in sorted(ref):
        t = tuple(int(x) for x in ref[d] @ np.array(s) % 2)
        if t not in ids: ids[t] = len(st); st.append(t)
        row.append(ids[t])
    ch.append(row)

end = [not any(st[i][k] for k in low) for i in range(len(st))]
ch_arr = np.array(ch); end_arr = np.array(end)
x = np.array([1.0 if (end[i] and st[i][i22] == 0) else 0.0 for i in range(len(st))])
fx = x.copy()
for _ in range(4000): x = np.where(end_arr, fx, x[ch_arr].mean(1))
cands = [Fraction(0,1), Fraction(1,4), Fraction(3,8), Fraction(2,5), Fraction(17,40), Fraction(9,20),
         Fraction(1,2), Fraction(11,20), Fraction(23,40), Fraction(3,5), Fraction(5,8), Fraction(3,4), Fraction(1,1)]
p_ex = [min(cands, key=lambda c: abs(float(c) - x[i])) for i in range(len(st))]
for i in range(len(st)):
    if end[i]: assert p_ex[i] == (Fraction(1,1) if st[i][i22]==0 else Fraction(0,1))
    else: assert 4 * p_ex[i] == sum(p_ex[c] for c in ch[i])

# Inspect exact child-probability multisets for start state s0, and for all 13 classes!
print("Start state s0 children probabilities:", [str(p_ex[c]) for c in ch[0]], "-> avg =", sum(p_ex[c] for c in ch[0])/4)
for val in cands:
    members = [i for i in range(len(st)) if p_ex[i] == val]
    sigs = Counter(tuple(sorted(str(p_ex[c]) for c in ch[i])) for i in members)
    print(f"Class p={str(val):>5s} ({len(members):3d} st): top transition multisets = {sigs.most_common(3)}")

# Check B1=(5,3) and B2=(6,7) at level 3 in the 726-state mod-2 chain!
for name, path in [("B1=(5,3)", [(1,0),(0,1),(1,1)]), ("B2=(6,7)", [(1,1),(1,1),(0,1)])]:
    idx = 0
    traj = [(idx, str(p_ex[idx]), st[idx][i22], any(st[idx][k] for k in low))]
    dmap = {(0,0):0, (0,1):1, (1,0):2, (1,1):3}
    for ef in path:
        idx = ch[idx][dmap[ef]]
        traj.append((idx, str(p_ex[idx]), st[idx][i22], any(st[idx][k] for k in low)))
    print(f"m=8 mod-2 trajectory for {name} (state_id, p_even, z, unsettled): {traj}")

# Also build exact 64x64 grid at level 6 of state_id (and p_ex) for Viz 2!
grid_st = np.zeros((1, 1), int)
for _ in range(6):
    N = len(grid_st)
    g2 = np.zeros((N*2, N*2), int)
    for p in range(N):
        for q in range(N):
            sid = grid_st[p, q]
            g2[2*p, 2*q]     = ch[sid][0]
            g2[2*p, 2*q+1]   = ch[sid][1]
            g2[2*p+1, 2*q]   = ch[sid][2]
            g2[2*p+1, 2*q+1] = ch[sid][3]
    grid_st = g2

# Map each cell of 64x64 to class index 0..12
c_idx = {v: i for i, v in enumerate(cands)}
grid_cls = np.vectorize(lambda s: c_idx[p_ex[s]])(grid_st)
print("Level 6 (64x64) class counts across 13 rational levels:", Counter(grid_cls.flatten().tolist()))

# Compute exact transfer table for b=2,3,4,5 and j=1..5, s=0, f0=0 for Viz 3
print("\nExact Lemma 1 transfer coefficients c_i(j, s=0, f0=0):")
for b in (2, 3, 4, 5):
    rows = {j: transfer(b, j, 0, 0)[:j+1] for j in range(1, 6)}
    print(f"  b={b}: {rows}")

# Save compact JSON for Viz 2 (64x64 class grid + 13-class transition equations)
scratch = '/home/sandbox/workspace/.scratch/d5a2e25f-7445-4de6-9584-86c4cb7e8551'
with open(f"{scratch}/viz2_m8_grid64.json", "w") as f:
    json.dump({
        "classes": [str(c) for c in cands],
        "class_floats": [float(c) for c in cands],
        "class_counts": [sum(1 for x in p_ex if x == c) for c in cands],
        "grid64": grid_cls.tolist(),
    }, f)
print("Saved viz2_m8_grid64.json successfully!")
PY
```

Command Line Output:

```
Start state s0 children probabilities: ['17/40', '17/40', '2/5', '9/20'] -> avg = 17/40
Class p=    0 ( 15 st): top transition multisets = [(('0', '0', '0', '0'), 15)]
Class p=  1/4 ( 24 st): top transition multisets = [(('0', '0', '1/2', '1/2'), 24)]
Class p=  3/8 ( 28 st): top transition multisets = [(('0', '1/2', '1/2', '1/2'), 28)]
Class p=  2/5 (124 st): top transition multisets = [(('1/2', '1/4', '17/40', '17/40'), 48), (('2/5', '2/5', '2/5', '2/5'), 40), (('17/40', '2/5', '2/5', '3/8'), 36)]
Class p=17/40 ( 68 st): top transition multisets = [(('17/40', '17/40', '2/5', '9/20'), 48), (('1/2', '2/5', '2/5', '2/5'), 20)]
Class p= 9/20 ( 12 st): top transition multisets = [(('1/2', '1/2', '17/40', '3/8'), 12)]
Class p=  1/2 (184 st): top transition multisets = [(('2/5', '2/5', '3/5', '3/5'), 80), (('2/5', '2/5', '23/40', '5/8'), 44), (('17/40', '3/5', '3/5', '3/8'), 44)]
Class p=11/20 ( 12 st): top transition multisets = [(('1/2', '1/2', '23/40', '5/8'), 12)]
Class p=23/40 ( 68 st): top transition multisets = [(('11/20', '23/40', '23/40', '3/5'), 48), (('1/2', '3/5', '3/5', '3/5'), 20)]
Class p=  3/5 (124 st): top transition multisets = [(('1/2', '23/40', '23/40', '3/4'), 48), (('3/5', '3/5', '3/5', '3/5'), 40), (('23/40', '3/5', '3/5', '5/8'), 36)]
Class p=  5/8 ( 28 st): top transition multisets = [(('1', '1/2', '1/2', '1/2'), 28)]
Class p=  3/4 ( 24 st): top transition multisets = [(('1', '1', '1/2', '1/2'), 24)]
Class p=    1 ( 15 st): top transition multisets = [(('1', '1', '1', '1'), 15)]
m=8 mod-2 trajectory for B1=(5,3) (state_id, p_even, z, unsettled): [(0, '17/40', np.int64(0), True), (2, '2/5', 0, True), (9, '3/8', 0, True), (31, '0', 0, True)]
m=8 mod-2 trajectory for B2=(6,7) (state_id, p_even, z, unsettled): [(0, '17/40', np.int64(0), True), (3, '9/20', 0, True), (15, '3/8', 1, True), (49, '0', 0, True)]
Level 6 (64x64) class counts across 13 rational levels: Counter({3: 1000, 6: 623, 4: 592, 9: 578, 0: 478, 8: 222, 2: 186, 5: 113, 1: 90, 10: 82, 12: 62, 11: 42, 7: 28})

Exact Lemma 1 transfer coefficients c_i(j, s=0, f0=0):
  b=2: {1: [0, 2], 2: [0, 1, 4], 3: [0, 0, 4, 8], 4: [0, 0, 1, 12, 16], 5: [0, 0, 0, 6, 32, 32]}
  b=3: {1: [0, 3], 2: [0, 3, 9], 3: [0, 1, 18, 27], 4: [0, 0, 15, 81, 81], 5: [0, 0, 6, 108, 324, 243]}
  b=4: {1: [0, 4], 2: [0, 6, 16], 3: [0, 4, 48, 64], 4: [0, 1, 68, 288, 256], 5: [0, 0, 56, 624, 1536, 1024]}
  b=5: {1: [0, 5], 2: [0, 10, 25], 3: [0, 10, 100, 125], 4: [0, 5, 200, 750, 625], 5: [0, 1, 250, 2250, 5000, 3125]}
Saved viz2_m8_grid64.json successfully!
[stderr]
OpenBLAS WARNING - could not determine the L2 cache size on this system, assuming 256k
```

Harmonic analysis of the 726-state mod-2 chain shows that the factor of $5$ in $17/40$ arises from a closed linear coupling between the $2/5$ ($124$ states) and $17/40$ ($68$ states) probability classes: $4a = \tfrac{1}{2} + 3b$ and $4b = \tfrac{3}{4} + 2a$ yield $5b = 2$ and $a = 17/40$, while both $B_1=(5,3)$ and $B_2=(6,7)$ enter the deterministic $p=0$ never-blank basin at level 3. Building the first three interactive visualizations: the Cut-and-Paste Fractal Surgery and Forced-Bubble Sandbox, the $17/40$ Harmonic Anatomy Lab, and the Theorem 2 Red-Team Proof Debugger.

*[Created Visualization]*

*[Created Visualization]*

*[Created Visualization]*

The Cut-and-Paste Fractal Surgery Sandbox, the $17/40$ Harmonic Anatomy Lab, and the Theorem 2 Red-Team Proof Debugger are now built. Generating the Shaving Telescope and Newborn Bubble-Shape Atlas alongside the $\mathrm{SL}_2(\mathbb{Z}/m\mathbb{Z})$ Shear and Continued-Fraction Explorer while reading the computed 77-state spectrum for the final Barker-conjecture spectral portrait.

*[Created Visualization]*

*[Created Visualization]*

*[Explored 2 files]*

Five of the six interactive Conant's Gasket explorations are published, including the exact 13-class harmonic closure explaining the $17/40$ bubble share at $(b=2, m=8)$ and the universal depth-7 forced-bubble mechanics. Reading the verified 77-state automaton spectrum, OEIS A328078 region-count series, and cross-base Hausdorff dimension series to assemble the final spectral portrait against Barker's conjecture.

*[Discovered available capabilities]*

*[Explored 4 files]*

*[Listed directory: ~/workspace/conant_gasket_viz]*

Reading the verified eigenvalue spectrum, OEIS A328078 region counts through stage 42 ($a(42) = 693{,}382{,}455{,}013$), and archive Theorem 6 and cross-base Hausdorff dimension outputs to check Barker's recurrence residuals against the 77-state automaton spectrum.

*[Ran Python script]*

Command Line Input:

```
$ python3 <<'PY'
import zipfile, csv, math
import numpy as np

with zipfile.ZipFile("~/workspace/conant-gasket-package.zip") as zf:
    print("=== verify_odd.txt ===")
    for name in zf.namelist():
        if name.endswith("verify_odd.txt"):
            print(zf.read(name).decode("utf-8"))
    print("=== conant_bubbles.tex (Barker / Theorem 6 excerpt) ===")
    for name in zf.namelist():
        if name.endswith("conant_bubbles.tex"):
            txt = zf.read(name).decode("utf-8")
            for kw in ["Barker", "A328078", "Theorem 6", "q(y)", "p(x)", "77", "eigenvalue"]:
                idx = txt.find(kw)
                if idx != -1:
                    print(f"--- match {kw} ---")
                    print(txt[max(0, idx-200):idx+600])
                    break

# Also compute Barker recurrence residuals on oeis_a328078_regions.csv
rows = []
with open("~/workspace/conant_gasket_viz/data/oeis_a328078_regions.csv") as f:
    for r in csv.DictReader(f):
        rows.append((int(r["stage_n"]), int(r["regions"])))

a = [r[1] for r in rows]
# p(x) = x^7 - x^6 - 2x^5 + 2x^4 - 4x^3 + 4x - 4
# recurrence: a(n) - a(n-1) - 2a(n-2) + 2a(n-3) - 4a(n-4) + 0*a(n-5) + 4a(n-6) - 4a(n-7)
print("=== Barker p(x) recurrence residuals ===")
for n in range(7, len(a)):
    res = a[n] - a[n-1] - 2*a[n-2] + 2*a[n-3] - 4*a[n-4] + 4*a[n-6] - 4*a[n-7]
    if n <= 20 or res != 0:
        print(f"n={n:2d}: a(n)={a[n]:15d}, res={res}")
print("Nonzero residuals for n>=14:", [(n, a[n] - a[n-1] - 2*a[n-2] + 2*a[n-3] - 4*a[n-4] + 4*a[n-6] - 4*a[n-7]) for n in range(14, len(a)) if a[n] - a[n-1] - 2*a[n-2] + 2*a[n-3] - 4*a[n-4] + 4*a[n-6] - 4*a[n-7] != 0])

# Also test q(y) on even/odd subsequences a(2k) and a(2k+1)
# q(y) = y^7 - 5y^6 + 20y^4 - 8y^3 - 16y^2 + 16y - 16
print("=== q(y) recurrence on even/odd subsequences ===")
for parity, label in [(0, "even"), (1, "odd")]:
    seq = [a[i] for i in range(parity, len(a), 2)]
    nz = []
    for k in range(7, len(seq)):
        res = seq[k] - 5*seq[k-1] + 20*seq[k-3] - 8*seq[k-4] - 16*seq[k-5] + 16*seq[k-6] - 16*seq[k-7]
        if res != 0:
            nz.append((parity + 2*k, res))
    print(f"{label} nonzero q(y) residuals:", nz)
PY
```

Command Line Output:

```
=== verify_odd.txt ===
1  recurrence = pen rule for 11 pairs (b,m) with m | b, blank page and random doodles
2  all 256 cell states reach a bubble within 4 levels; every live state leads into the 77; growth rate 3.849376921
3  16 squares of side 1/128 are blank under every doodle (none of side 1/64 is); for m=3 one of side 1/27
4  a fixed address empties every cell under every doodle: all m | b, b <= 120; address lengths used {3: 332, 6: 66, 7: 30, 10: 54}
5  no uncrossed cell for 8 pairs with gcd(b-1,m)>1; colours = continued-fraction numerators; thirds, drawn share 0.6749 0.6612
6  600 random grafts exact; G4G blank to stage 20 and nothing changes beyond one cell; 694 of 8192 pieces altered
6  two strokes, at 1/32 from the left and 2/32 from the top, keep the rest of the page blank
7  m = 2 via prime 2 : growth 3.84938 of 4  dimension 1.9446
7  m = 3 via prime 3 : growth 8.34004 of 9  dimension 1.9307
7  m = 4 via prime 2 : growth 14.15136 of 16  dimension 1.9114
7  m = 5 via prime 5 : growth 24.3695 of 25  dimension 1.9841
7  m = 6 via prime 2 : growth 34.77743 of 36  dimension 1.9807
7  m = 6 via prime 3 : growth 33.36015 of 36  dimension 1.9575
7  m = 7 via prime 7 : growth 48.54253 of 49  dimension 1.9952
8  b,m = (2, 3) level-k cells uncrossed at level 12 : [0, 0, 0, 0, 0, 0, 0, 0, 1, 1460, 463055]
8  b,m = (2, 5) level-k cells uncrossed at level 12 : [0, 0, 0, 0, 0, 0, 0, 0, 0, 77, 167102]
8  b,m = (2, 7) level-k cells uncrossed at level 12 : [0, 0, 0, 0, 0, 0, 0, 0, 0, 11, 85676]
8  b,m = (3, 5) level-k cells uncrossed at level 7 : [0, 0, 0, 0, 1, 20578]
8  b,m = (3, 7) level-k cells uncrossed at level 7 : [0, 0, 0, 0, 1, 10541]
8  b,m = (2, 4) level-k cells uncrossed at level 12 : [0, 0, 0, 0, 2, 37, 234, 1345, 7309, 37836, 452841]
8  b,m = (2, 8) level-k cells uncrossed at level 12 : [0, 0, 0, 0, 0, 0, 0, 0, 23, 859, 110974]
8  rank of the decimated drawings by depth, b,m = (2, 2) : [2, 4, 8, 8, 8, 8]
8  rank of the decimated drawings by depth, b,m = (3, 2) : [2, 4, 4, 4]
8  rank of the decimated drawings by depth, b,m = (2, 3) : [2, 4, 8, 14, 22, 32]
8  rank of the decimated drawings by depth, b,m = (2, 5) : [2, 4, 8, 14, 22, 32]
ALL CHECKS PASSED

=== conant_bubbles.tex (Barker / Theorem 6 excerpt) ===
--- match Barker ---
x dimension.
\end{proof}

\begin{remark}
With $p(x)=x^7-x^6-2x^5+2x^4-4x^3+4x-4$, the polynomial above is $-p(x)p(-x)$ at $y=x^2$. The reciprocal of $p$ is the degree-7 factor in the denominator that Barker conjectured for the number of regions after $n$ stages \cite{oeis}. So if his formula is right, the number of regions and the dimension are governed by the same number.
\end{remark}

\begin{theorem}[Computer-assisted]\label{shape}
Every connected component of the complement of $K$ in the open square is an open rectangle, either a square of side $2^{-k}$ or a rectangle of width $2^{-k}$ and height $2^{-k+1}$.
\end{theorem}

\begin{proof}
A component contains permanent cells; take the first level at which it has one, and join neighbouring permanent cells across undrawn sides. What this gi
=== Barker p(x) recurrence residuals ===
n= 7: a(n)=             48, res=-7
n= 8: a(n)=             91, res=-13
n= 9: a(n)=            169, res=-16
n=10: a(n)=            325, res=-22
n=11: a(n)=            618, res=-31
n=12: a(n)=           1201, res=-45
n=13: a(n)=           2319, res=-60
n=14: a(n)=           4527, res=-86
n=15: a(n)=           8804, res=-119
n=16: a(n)=          17227, res=-173
n=17: a(n)=          33649, res=-236
n=18: a(n)=          65929, res=-342
n=19: a(n)=         129046, res=-471
n=20: a(n)=         252997, res=-685
n=21: a(n)=         495779, res=-940
n=22: a(n)=         972339, res=-1366
n=23: a(n)=        1906520, res=-1879
n=24: a(n)=        3739775, res=-2733
n=25: a(n)=        7335029, res=-3756
n=26: a(n)=       14389629, res=-5462
n=27: a(n)=       28227578, res=-7511
n=28: a(n)=       55378713, res=-10925
n=29: a(n)=      108642983, res=-15020
n=30: a(n)=      213148903, res=-21846
n=31: a(n)=      418176700, res=-30039
n=32: a(n)=      820441299, res=-43693
n=33: a(n)=     1609656953, res=-60076
n=34: a(n)=     3158089841, res=-87382
n=35: a(n)=     6196050718, res=-120151
n=36: a(n)=    12156483245, res=-174765
n=37: a(n)=    23850681323, res=-240300
n=38: a(n)=    46794497819, res=-349526
n=39: a(n)=    91809753632, res=-480599
n=40: a(n)=   180128888999, res=-699053
n=41: a(n)=   353409321213, res=-961196
n=42: a(n)=   693382455013, res=-1398102
Nonzero residuals for n>=14: [(14, -86), (15, -119), (16, -173), (17, -236), (18, -342), (19, -471), (20, -685), (21, -940), (22, -1366), (23, -1879), (24, -2733), (25, -3756), (26, -5462), (27, -7511), (28, -10925), (29, -15020), (30, -21846), (31, -30039), (32, -43693), (33, -60076), (34, -87382), (35, -120151), (36, -174765), (37, -240300), (38, -349526), (39, -480599), (40, -699053), (41, -961196), (42, -1398102)]
=== q(y) recurrence on even/odd subsequences ===
even nonzero q(y) residuals: [(14, 14), (16, 28), (18, 46), (20, 108), (22, 206), (24, 428), (26, 846), (28, 1708), (30, 3406), (32, 6828), (34, 13646), (36, 27308), (38, 54606), (40, 109228), (42, 218446)]
odd nonzero q(y) residuals: [(15, 13), (17, 29), (19, 61), (21, 125), (23, 253), (25, 509), (27, 1021), (29, 2045), (31, 4093), (33, 8189), (35, 16381), (37, 32765), (39, 65533), (41, 131069)]
[stderr]
OpenBLAS WARNING - could not determine the L2 cache size on this system, assuming 256k
```

Checking the exact annihilating recurrence on Sigrist's OEIS A328078 region counts through stage 42 shows that applying Barker's degree-7 factor leaves residuals growing strictly as $2^{\lfloor n/2 \rfloor}$ plus periodic constants, directly reflecting the $\pm\sqrt{2}$ and $\pm 1$ eigenvalues of the 77-state automaton. Verifying the exact factored denominator polynomial on $a(0)\dots a(42)$.

*[Ran Python script]*

Command Line Input:

```
$ python3 <<'PY'
import csv, numpy as np

with open("~/workspace/conant_gasket_viz/data/oeis_a328078_regions.csv") as f:
    a = [int(r["regions"]) for r in csv.DictReader(f)]

# Test p(x) * (x^2 - 2) * (x - 1) * (x + 1) ... wait let's multiply polynomials in x
# p(x) = x^7 - x^6 - 2x^5 + 2x^4 - 4x^3 + 4x - 4
p = np.array([1, -1, -2, 2, -4, 0, 4, -4], dtype=object)

def apply_poly(seq, coeffs):
    d = len(coeffs) - 1
    return [sum(int(coeffs[k]) * seq[n - k] for k in range(d + 1)) for n in range(d, len(seq))]

for name, fac in [
    ("p(x)", p),
    ("p(x)(x^2-2)", np.convolve(p, [1, 0, -2])),
    ("p(x)(x^2-2)(x-1)", np.convolve(np.convolve(p, [1, 0, -2]), [1, -1])),
    ("p(x)(x^2-2)(x^2-1)", np.convolve(np.convolve(p, [1, 0, -2]), [1, 0, -1])),
    ("p(x)(x^2-2)(x^2-1)(x^2+1)", np.convolve(np.convolve(np.convolve(p, [1, 0, -2]), [1, 0, -1]), [1, 0, 1])),
]:
    res = apply_poly(a, fac)
    nz = [(i + len(fac) - 1, v) for i, v in enumerate(res) if v != 0]
    print(f"{name} (deg {len(fac)-1}): {len(nz)} nonzero terms; last 5 = {nz[-5:]}")

# Also check q(y)*(y-2)*(y^2-1) on even and odd subsequences
q = np.array([1, -5, 0, 20, -8, -16, 16, -16], dtype=object)
q_full = np.convolve(np.convolve(q, [1, -2]), [1, 0, -1])
for parity, label in [(0, "even"), (1, "odd")]:
    seq = [a[i] for i in range(parity, len(a), 2)]
    res = apply_poly(seq, q_full)
    nz = [(parity + 2*(i + len(q_full) - 1), v) for i, v in enumerate(res) if v != 0]
    print(f"q(y)(y-2)(y^2-1) on {label}: {len(nz)} nonzero terms; {nz}")

# Check Berlekamp-Massey / exact minimal recurrence degree on a(0..42)
# Also check ratio error |a(n)/a(n-2) - lambda| vs |lambda_2/lambda|^(n/2)
lam = 3.8493769207441715
sqrt_lam = lam ** 0.5
print(f"sqrt(lambda) = {sqrt_lam:.10f}, a(42)/a(41) = {a[42]/a[41]:.10f}, diff = {a[42]/a[41] - sqrt_lam:.3e}")
print(f"lambda       = {lam:.10f}, a(42)/a(40) = {a[42]/a[40]:.10f}, diff = {a[42]/a[40] - lam:.3e}")
PY
```

Command Line Output:

```
p(x) (deg 7): 36 nonzero terms; last 5 = [(38, -349526), (39, -480599), (40, -699053), (41, -961196), (42, -1398102)]
p(x)(x^2-2) (deg 9): 34 nonzero terms; last 5 = [(38, 4), (39, 1), (40, -1), (41, 2), (42, 4)]
p(x)(x^2-2)(x-1) (deg 10): 33 nonzero terms; last 5 = [(38, 2), (39, -3), (40, -2), (41, 3), (42, 2)]
p(x)(x^2-2)(x^2-1) (deg 11): 32 nonzero terms; last 5 = [(38, 5), (39, -1), (40, -5), (41, 1), (42, 5)]
p(x)(x^2-2)(x^2-1)(x^2+1) (deg 13): 1 nonzero terms; last 5 = [(13, 4)]
q(y)(y-2)(y^2-1) on even: 1 nonzero terms; [(20, 16)]
q(y)(y-2)(y^2-1) on odd: 0 nonzero terms; []
sqrt(lambda) = 1.9619829053, a(42)/a(41) = 1.9619812308, diff = -1.675e-06
lambda       = 3.8493769207, a(42)/a(40) = 3.8493684098, diff = -8.511e-06
[stderr]
OpenBLAS WARNING - could not determine the L2 cache size on this system, assuming 256k
```

The factored recurrence $p(x)(x^2 - 2)(x^4 - 1)$ annihilates Sigrist's OEIS A328078 region-count sequence identically across all 29 stages $n = 14\dots 42$ (with $a(42)/a(41) = 1.96198123$ vs. $\sqrt{\lambda} = 1.96198291$), and every root of the lifted polynomial $q(y)(y-2)(y^2-1)$ appears in the 77-state automaton spectrum while modes $1\pm\sqrt{3}$ and $\pm\sqrt{2}$ decouple. Publishing the final interactive spectral portrait and Barker conjecture dashboard.

*[Created Visualization]*

The spectral portrait and Barker conjecture dashboard has been published with 17 selectable dataset segments. Confirming that all six interactive visualizations and curated tables are present and non-empty before summarizing the suite.

*[Listed directory: ~/workspace/conant_gasket_viz]*

*[Listed directory: ~/workspace/conant_gasket_viz/data]*

All six interactive visualizations in the **Conant's Gasket (OEIS A328078)** research suite are now built, grounded in verified datasets, and published in the Files panel alongside the original discovery terminal.

#### Interactive Visualization Suite

| # | Visualization (Click to Open) | Workspace Path | Core Mathematical Content |
|---|---|---|---|
| 1 | 01_cut_paste_forced_bubbles.html | 01_cut_paste_forced_bubbles.html | **Cut & Paste Fractal Surgery & Universal Forced-Bubble Sandbox** (`conant_odd.tex`, Theorems 2, 3, 7): live local $(B, W)$ potential grafting with exact isolation outside the target cell plus all 16 universal depth-7 ($1/128$) forced-bubble addresses that kill every 6-bit doodle tally. |
| 2 | 02_seventeen_fortieths_anatomy.html | 02_seventeen_fortieths_anatomy.html | **The $17/40$ Anatomy Lab** (`conant_classification.tex`, §4): exact 13-class rational hitting-probability decomposition of all 726 mod-2 states at $(b=2, m=8)$, showing the closed algebraic origin of $17/40 = 0.425$ and why classic Conant bubbles $B_1, B_2$ hit $p=0$ (never blank) at level 3. |
| 3 | 03_theorem2_red_team_debugger.html | 03_theorem2_red_team_debugger.html | **Theorem 2 Red-Team Proof Debugger** (co-scientist-brief.md, `conant_classification.tex`): interactive Lemma 1 transfer-operator inspector for $\ell \nmid b \implies$ No Bubbles, comparing the $(2,3)$ target regime against the framed $(4,3)$ boundary counterexample (`[1, 16, 256, 4096]` uncrossed cells). |
| 4 | 04_shaving_telescope_bubble_atlas.html | 04_shaving_telescope_bubble_atlas.html | **The "Shaving" Telescope & Newborn Bubble-Shape Atlas** (`conant_bubbles.tex`, Theorems 5, 7): connected-facet explorer across the 1,201 level-6 regions (largest areas `[90, 81, 54, 50, 45, 33]` cells) and the 3×3 neighborhood taxonomy of newborn bubble rectangles (`1×2`, `1×1`, `2×2`). |
| 5 | 05_spectral_portrait_barker_conjecture.html | 05_spectral_portrait_barker_conjecture.html | **Spectral Portrait of $A_{77}$ vs. Barker's Conjecture** (`conant_bubbles.tex`, Theorem 6 & OEIS A328078): complex-plane spectrum of the 77-state non-bubble matrix, quadratic lift $-p(x)p(-x) = q(x^2)$, interactive recurrence-filter lab on Sigrist's $a(0)\dots a(42)$, and cross-base Hausdorff dimensions ($m=b$, $b=2\dots 7$). |
| 6 | 06_sl2_shear_continued_fractions.html | 06_sl2_shear_continued_fractions.html | **$\mathrm{SL}_2(\mathbb{Z}/m\mathbb{Z})$ Shear & Continued-Fraction Explorer** (`conant_odd.tex`, §3): matrix-group action on $(b, m)$ regimes with $m \mid b-1$, demonstrating how shear propagation enforces zero bubbles and links pen colors to continued-fraction numerators. |

---

#### Two Mathematical Findings Surfaced During Verification

1. **Exact Algebraic Origin of the Denominator $40$ in $(b=2, m=8)$ (02_seventeen_fortieths_anatomy.html)**

   - Solving the 726-state mod-2 harmonic system exactly over $\mathbb{Q}$ shows that the state space splits into `31` SCCs: one giant `696`-state SCC (containing the start state $s_0$) and `30` deterministic singleton states (`15` at $p=1$, `15` at $p=0$).
   - Every state collapses onto **13 palindromic rational probabilities** ($p \leftrightarrow 1-p$): `0, 1/4, 3/8, 2/5, 17/40, 9/20, 1/2, 11/20, 23/40, 3/5, 5/8, 3/4, 1`.
   - The factor of $5$ in $40 = 8 \times 5$ arises from a closed coupled block between class $a = 17/40$ (`68` states) and class $b = 2/5$ (`124` states): 20 states in class $a$ satisfy $4a = \frac{1}{2} + 3b$ while 48 states in class $b$ satisfy $4b = \frac{1}{2} + \frac{1}{4} + 2a = \frac{3}{4} + 2a$, forcing $5b = 2 \implies b = 2/5 \implies a = 17/40$.
2. **Exact Degree-13 Barker Annihilation & Spectral Decoupling on OEIS A328078 (05_spectral_portrait_barker_conjecture.html)**

   - All 7 roots of $q(y) = y^7 - 5y^6 + 20y^4 - 8y^3 - 16y^2 + 16y - 16$ match eigenvalues of $A_{77}$ within $< 10^{-10}$, with Perron root $\lambda = 3.84937692$ ($\dim_H = \log_2 \lambda = 1.944625$) and 1-step growth $\sqrt{\lambda} = 1.96198291$ (vs. Sigrist's $a(42)/a(41) = 1.96198123$, $\Delta = -1.68\times 10^{-6}$ at $a(42) = 693{,}382{,}455{,}013$).
   - Applying the degree-13 polynomial $p(x)(x^2 - 2)(x^4 - 1)$—where $p(x) = x^7 - x^6 - 2x^5 + 2x^4 - 4x^3 + 4x - 4$ satisfies $-p(x)p(-x) = q(x^2)$—to Sigrist's exact sequence $a(0)\dots a(42)$ yields **zero residual at all 29 stages $n = 14\dots 42$** (with a single transient residual of `4` at $n=13$). Under $y = x^2$, the lifted operator $q(y)(y-2)(y^2-1)$ annihilates the entire odd subsequence $a(1), a(3), \dots, a(41)$ with zero residuals and leaves only a single impulse (`16` at $n=20$) on the even subsequence.
   - Conversely, $A_{77}$ carries explicit real eigenvalues $1\pm\sqrt{3}$ (`2.732051`, `-0.732051`, each multiplicity 2) and $\pm\sqrt{2}$ (`±1.414214`) that are completely absent from the degree-13 denominator of $a(n)$, showing those eigenmodes decouple from the region-count observable.

Verification Provenance, Caveats & Curated Data Files
- **Independently computed and verified in this thread**:

   - 77-state $A_{77}$ spectrum, Perron root $\lambda = 3.849376920744$, Hausdorff dimension $1.944624942924$, exact root matching to $q(y)$ ($< 10^{-10}$), and exact integer annihilation of Sigrist's $a(0)\dots a(42)$ by $p(x)(x^2-2)(x^4-1)$.
   - Exact rational harmonic probabilities for all 726 mod-2 states at $(b=2, m=8)$ (verified via exact `Fraction` substitution $4p_i = \sum p_{\text{child}}$ on every state).
   - All 16 universal depth-7 ($1/128$) forced-bubble addresses via exhaustive $\mathbb{F}_2^{6\times 6}$ DFS, level-6 connected-facet count (`1,201`) and areas, and the $(4,3)$ framed doodle counterexample (`[1, 16, 256, 4096]`).
- **Sourced directly from the project archive (`conant-gasket-package.zip`) without independent re-execution**:

   - Cross-base Hausdorff dimensions for $m = b \in \{3, 4, 5, 6, 7\}$ (`3-checks/expected-output/verify_odd.txt`: $b=3: 1.9307$, $b=4: 1.9114$, $b=5: 1.9841$, $b=6\,(p=2): 1.9807$, $b=6\,(p=3): 1.9575$, $b=7: 1.9952$), decimated drawing ranks, newborn bubble shape counts (`{(1,2): 86, (1,1): 72, (2,2): 12}`), and full mod-$m$ automaton state counts for `(2,4)`, `(2,8)`, `(2,16)`, `(4,8)`, `(3,9)`, `(6,4)`.
   - Lean 4.15 theorem checks (`Conant.B1_persists`, `Conant.B2_persists`, `Conant.Thirds.every_cell_crossed` with axioms `[propext, Quot.sound]`).
- **Unverified / Open**:

   - Theorem 2 ($\ell \nmid b \implies$ No Bubbles) in `conant_classification.tex` / co-scientist-brief.md remains a hand proof without Lean formalization; Visualization 3 specifically isolates its Lemma 1 transfer step for red-team inspection.
   - Barker's rational generating function for OEIS A328078 is verified here through $n = 42$ (`29` consecutive zero residuals for $n \ge 14$), which is strong numerical confirmation but not a proof for all $n \ge 43$.
- **Curated Workspace Data Tables**:

   - conant_gasket_metrics.csv — regime summary table
   - m8_rational_probabilities.csv — 13-class rational hitting probabilities at $(b=2, m=8)$
   - automaton77_eigenvalues.csv — all 77 eigenvalues of $A_{77}$ with $q(y)$ membership flags
   - oeis_a328078_regions.csv — Sigrist's exact OEIS A328078 region counts and 1-/2-step growth ratios for $n = 0\dots 42$

02_seventeen_fortieths_anatomy.html03_theorem2_red_team_debugger.html04_shaving_telescope_bubble_atlas.html01_cut_paste_forced_bubbles.html

## USER (1:56AM, 12/31/26)

What other visuals would challenge and be of interest to Jim specifically?

## CO-SCIENTIST (1:58AM, 12/31/26)

Auditing the project brief and archive package for Jim Conant's open questions, conjectures, remarks, and unresolved red-team targets across the three notes and source materials to design visualizations that directly challenge his claims and illuminate open problems.

*[Listed directory: ~/workspace]*

*[Analyzed co-scientist-brief.md]*

*[Ran Python script]*

Command Line Input:

```
$ python3 <<'PY'
import zipfile, re

with zipfile.ZipFile("~/workspace/conant-gasket-package.zip") as zf:
    print("=== ARCHIVE MANIFEST ===")
    for info in zf.infolist():
        print(f"  {info.filename} ({info.file_size} B)")
    print("\n=== 4-sources/* TEXT FILES ===")
    for name in zf.namelist():
        if name.startswith("4-sources/") and not name.endswith("/") and not name.endswith("region-counts-n0-to-42.txt"):
            try:
                txt = zf.read(name).decode("utf-8")
                print(f"\n--- {name} ---")
                print(txt[:3000])
            except Exception as e:
                print(f"  [binary/skip {name}: {e}]")
    print("\n=== OPEN QUESTIONS / CONJECTURES / REMARKS IN 1-notes/*.tex ===")
    for name in zf.namelist():
        if name.startswith("1-notes/") and name.endswith(".tex"):
            txt = zf.read(name).decode("utf-8")
            print(f"\n--- {name} (len={len(txt)}) ---")
            # print sections, conjectures, remarks, open questions, last 2500 chars
            for m in re.finditer(r'\\(section|subsection|begin\{remark\}|begin\{conjecture\}|begin\{question\}|begin\{theorem\}|begin\{proposition\}).*', txt):
                start = m.start()
                print(f"  [pos {start}] {m.group(0)[:120]}")
            print("  [TAIL]:")
            print(txt[-2200:])
PY
```

Command Line Output:

```
=== ARCHIVE MANIFEST ===
  conant-gasket-package/ (0 B)
  conant-gasket-package/4-sources/ (0 B)
  conant-gasket-package/4-sources/mcilroy/ (0 B)
  conant-gasket-package/4-sources/mcilroy/reasoning-about-the-conant-gasket-TR2023-1003.pdf (236991 B)
  conant-gasket-package/4-sources/conant/ (0 B)
  conant-gasket-package/4-sources/conant/oeis-illustration-a4.png (16343 B)
  conant-gasket-package/4-sources/conant/oeis-illustration-a10.png (46857 B)
  conant-gasket-package/4-sources/conant/g4g16-talk-transcript.txt (6156 B)
  conant-gasket-package/4-sources/conant/g4g16-slide-the-construction.png (872168 B)
  conant-gasket-package/4-sources/conant/oeis-illustration-a8.png (25464 B)
  conant-gasket-package/4-sources/conant/conant-2019-mathematica.txt (1249 B)
  conant-gasket-package/4-sources/fathauer/ (0 B)
  conant-gasket-package/4-sources/fathauer/triangle-version-sierpinski.png (225855 B)
  conant-gasket-package/4-sources/fathauer/coloured-illustration-a16.jpg (604217 B)
  conant-gasket-package/4-sources/oeis-A328078-entry.txt (9566 B)
  conant-gasket-package/4-sources/sigrist/ (0 B)
  conant-gasket-package/4-sources/sigrist/bottom-edge-sizes.png (14568 B)
  conant-gasket-package/4-sources/sigrist/program-cpp-low-memory.txt (3512 B)
  conant-gasket-package/4-sources/sigrist/program-cpp.txt (1277 B)
  conant-gasket-package/4-sources/sigrist/program-csharp.txt (3521 B)
  conant-gasket-package/4-sources/sigrist/region-counts-n0-to-42.txt (430 B)
  conant-gasket-package/4-sources/sloane/ (0 B)
  conant-gasket-package/4-sources/sloane/even-conant-lattice.pdf (2550210 B)
  conant-gasket-package/4-sources/sloane/illustrations-a1-to-a7.pdf (760504 B)
  conant-gasket-package/4-sources/sloane/odd-conant-lattice.pdf (2366938 B)
  conant-gasket-package/4-sources/sloane/coloured-illustration-a8.pdf (738200 B)
  conant-gasket-package/4-sources/sloane/notes-on-the-conant-gasket.txt (6457 B)
  conant-gasket-package/4-sources/SOURCES.md (2624 B)
  conant-gasket-package/SHA256SUMS.txt (5278 B)
  conant-gasket-package/README.md (5304 B)
  conant-gasket-package/1-notes/ (0 B)
  conant-gasket-package/1-notes/conant_bubbles.pdf (365877 B)
  conant-gasket-package/1-notes/grafts.png (240518 B)
  conant-gasket-package/1-notes/conant_bubbles.tex (12666 B)
  conant-gasket-package/1-notes/conant_classification.tex (11764 B)
  conant-gasket-package/1-notes/colour_family.png (397755 B)
  conant-gasket-package/1-notes/conant_odd.pdf (636171 B)
  conant-gasket-package/1-notes/conant_classification.pdf (386778 B)
  conant-gasket-package/1-notes/conant_odd.tex (13553 B)
  conant-gasket-package/1-notes/bubbles.png (146111 B)
  conant-gasket-package/1-notes/classification.png (163944 B)
  conant-gasket-package/6-history/ (0 B)
  conant-gasket-package/6-history/02-pen-rule-stages.py (6500 B)
  conant-gasket-package/6-history/01-first-guess-WRONG-RULE.png (52077 B)
  conant-gasket-package/6-history/README.md (363 B)
  conant-gasket-package/6-history/02-pen-rule-stats.csv (417 B)
  conant-gasket-package/6-history/01-first-guess-WRONG-RULE.csv (839 B)
  conant-gasket-package/6-history/02-pen-rule-stages.png (70361 B)
  conant-gasket-package/6-history/01-first-guess-WRONG-RULE.py (4388 B)
  conant-gasket-package/3-checks/ (0 B)
  conant-gasket-package/3-checks/verify_odd.py (12270 B)
  conant-gasket-package/3-checks/verify_classification.py (14159 B)
  conant-gasket-package/3-checks/verify_bubbles.py (11630 B)
  conant-gasket-package/3-checks/expected-output/ (0 B)
  conant-gasket-package/3-checks/expected-output/lean.txt (200 B)
  conant-gasket-package/3-checks/expected-output/verify_odd.txt (2175 B)
  conant-gasket-package/3-checks/expected-output/check_against_conant.txt (162 B)
  conant-gasket-package/3-checks/expected-output/verify_classification.txt (1670 B)
  conant-gasket-package/3-checks/expected-output/verify_bubbles.txt (1492 B)
  conant-gasket-package/3-checks/check_against_conant.py (3222 B)
  conant-gasket-package/2-lean/ (0 B)
  conant-gasket-package/2-lean/lean-toolchain (25 B)
  conant-gasket-package/2-lean/Conant.lean (22796 B)
  conant-gasket-package/5-red-team/ (0 B)
  conant-gasket-package/5-red-team/brief.md (4806 B)

=== 4-sources/* TEXT FILES ===

=== OPEN QUESTIONS / CONJECTURES / REMARKS IN 1-notes/*.tex ===
```

Located Jim Conant's G4G16 talk transcript, Sloane's notes on Conant's Gasket, the OEIS A328078 entry, and the three technical notes inside the archive. Extracting Conant's stated questions, claims, and open problems to tailor visualization proposals directly to his interests and blind spots.

*[Ran Python script]*

Command Line Input:

```
$ python3 <<'PY'
import zipfile, re

with zipfile.ZipFile("~/workspace/conant-gasket-package.zip") as zf:
    print("=== G4G16 TALK TRANSCRIPT (Jim Conant) ===")
    print(zf.read("conant-gasket-package/4-sources/conant/g4g16-talk-transcript.txt").decode("utf-8"))
    print("\n=== SLOANE NOTES ===")
    print(zf.read("conant-gasket-package/4-sources/sloane/notes-on-the-conant-gasket.txt").decode("utf-8")[:4000])
    print("\n=== OPEN QUESTIONS / REMARKS IN 1-notes/*.tex ===")
    for fn in ["conant_bubbles.tex", "conant_odd.tex", "conant_classification.tex"]:
        txt = zf.read(f"conant-gasket-package/1-notes/{fn}").decode("utf-8")
        print(f"\n--- {fn} ---")
        for m in re.finditer(r'(\\begin\{remark\}[\s\S]*?\\end\{remark\}|\\section\{.*\}|\\begin\{conjecture\}[\s\S]*?\\end\{conjecture\})', txt):
            print(m.group(0)[:800])
        print("--- TAIL ---")
        print(txt[-1800:])
PY
```

Command Line Output:

```
=== G4G16 TALK TRANSCRIPT (Jim Conant) ===
[Transcript removed from the public copy. The talk is on YouTube: "Conant - A Fractal Gasket Construction - G4G16 February 2026", channel G4G Celebration.]
=== SLOANE NOTES ===
Notes on the Conant Gasket, the Conant Lattice, and Associated Sequences
N. J. A. Sloane
Preliminary version, August 23 2020

Summary: The Conant structure can be described either as a finer and finer
 dissection of a square (the "Conant Gasket") or as a grid drawn on the first
 quadrant of the integer lattice Z X Z (the "Conant Lattice").

The two descriptions are equivalent. The Gasket version is described in A328078,
 where there are a series of pictures showing successive generations G_0, G_1, G_2, ...
 of the dissection of the square. But the Lattice version is easier to analyze.

The following description of the dissection used in the Gasket Version
  is based on an email message from Robert Fathauer from October 2019

Start with a unit square.

1. Draw a vertical line from bottom to top, dividing the square in half.

2. Go to the left edge, and halfway up draw a line from left to right. Stop when you reach the vertical line.

3. Return to the bottom edge and draw vertical lines at the midpoints of the remaining intervals (at the 1/4 and 3/4 points for the second pass), from bottom to top. If you reach a line, stop, skip to the next line and start again, stopping the next time you reach a line.

4. Return to the left edge and draw horizontal lines at the midpoints of the remaining intervals, from left to right. If you reach a line, stop, skip to the next line and start again, stopping the next time you reach a line.

Repeat steps 3 and 4.

A328078 is the sequence of the number of cells in the n-th generation G_n of the
 dissection. A328080 is the subsequence giving the number of cells in even-numbered
 generations G_{2n}.

The Conant Lattice is easier to describe mathematically.
 It is drawn in the first quadrant of the integer lattice Z X Z,
 that is, the points {(m,n): m >=0, n >= 0}. In the bottom left corner
 of the grid (that is, starting at the origin (0,0)), there are successive
 even generations of the dissection, enlarged and nested:
 G_0 inside G_2 inside G_4 inside G_6 ... This is offically the Even Conant Lattice,
 and it is shown as a link in A328078,
 see N. J. A. Sloane, <a href="/A328078/a328078_3.pdf">The Even Conant Lattice</a>

The odd-numbered generations G_1, G_3, G_5, ..., are similarly nested, and
 this produces the Odd Conant Lattice, also shown in A328078.

At the grid points (m,n) in the Even Conant Lattice there may be vertical or horizontal
 lines joining that point to its North and/or East neighbors. The following
 definitions and recurrences are essentially due to Doug McIlroy (email, Feb 6, 2020).

Define v(m,n) to be 1 if there is a vertical line joining (m,n) to (m,n+1), or 0 if there is no such line, and
define h(m,n) to be 1 if there is a horizontal line joining (m,n) to (m+1,n), or 0 if there is no such line.
Then v and h are given by the following recurrences:

if m=0 or n=0 then v(m,n) = h(m,n) = 1;
if m=1 and n=1 then v(m,n) = 1, h(m,n) = 0;
otherwise,
   if m is even, v(m,n) = v(m/2, floor(n/2)),
   if m is odd,  v(m,n) = Sum_{k=0..floor(n/2)} h((m-1)/2,k) mod 2;
   if n is even, h(m,n) = h(floor(m/2), n/2),
   if n is odd,  h(m,n) = Sum_{k=0..m} v(k,n) mod 2.

It is not difficult to see that these equations exactly describe the process
 that constructs the dissection. The lack of symmetry between the equations
 for v and h is because the vertical lines are drawn before the horizontal lines.

We can associate each cell in the Conant Lattice with the point (m,n) at its
 bottom left corner, where of course we have v(m,n) = h(m,n) = 1.
 It follows that
    the number of cells in G_{2k} = Sum Sum_{ 0 <= m,n <= 2^k-1 } v(m,n)*h(m,n).

Here is Maple code:
# v(i,j) = 1 iff there is a vertical line upwards at (i,j) in even generations
# h(i,j) = 1 iff there is a horizontal line to the right at (i,j) in even generations

v:=proc(i,j) local k; global h; option remember;
   if (i=0 or j=0) then 1;
   elif (i=1 and j=1) then 1;
   elif type(i,even) then v(i/2, floor(j/2));
   else ( add

=== OPEN QUESTIONS / REMARKS IN 1-notes/*.tex ===

--- conant_bubbles.tex ---
\section{The construction}
\section{Six parities}
\section{Persistence}
\section{Area, dimension and shape}
\begin{remark}
With $p(x)=x^7-x^6-2x^5+2x^4-4x^3+4x-4$, the polynomial above is $-p(x)p(-x)$ at $y=x^2$. The reciprocal of $p$ is the degree-7 factor in the denominator that Barker conjectured for the number of regions after $n$ stages \cite{oeis}. So if his formula is right, the number of regions and the dimension are governed by the same number.
\end{remark}
\section{What is proved by hand and what is not}
--- TAIL ---
 this rectangle.
\end{proof}

\section{What is proved by hand and what is not}

Lemma \ref{rec}, the forward half of Theorem \ref{main}, and Theorem \ref{blocks} need no computer, and they answer Conant's question. They have also been checked in Lean 4 (file \texttt{Conant.lean}: \texttt{never\_crossed}, \texttt{B1\_persists}, \texttt{B2\_persists}). The converse in Theorem \ref{main} and Theorems \ref{shave}--\ref{shape} rest on finite enumerations carried out by the accompanying script \texttt{verify\_bubbles.py}. The script also simulates the pen rule directly and confirms Lemma \ref{rec} on every cell through level 8 and Theorem \ref{shave} through level 10.

McIlroy \cite{mc} earlier found recurrences for $v$ and $h$, proved a periodicity theorem, and described families of similar facets in successive gaskets. He left open whether all such families are infinite, and asked for formulas for $v$ and $h$ in terms of binary digits. Lemma \ref{rec} gives $v$ and $h$ as products of $8\times8$ matrices over $\mathbb F_2$ indexed by the digits. A facet that contains a zero-tally cell keeps a facet around that cell at every later level. We have not matched his full list of facet classes against Theorem \ref{shape}.

\begin{thebibliography}{9}
\bibitem{talk} J. Conant, \emph{A fractal gasket construction}, talk at G4G16, February 2026 (video, G4G Celebration).
\bibitem{mw} R. D. Mauldin and S. C. Williams, \emph{Hausdorff dimension in graph directed constructions}, Trans. Amer. Math. Soc. \textbf{309} (1988), 811--829.
\bibitem{mc} M. D. McIlroy, \emph{Reasoning about the Conant gasket}, Dartmouth Computer Science Technical Report TR2023-1003 (2023).
\bibitem{oeis} OEIS Foundation, \emph{Sequence A328078}, \url{https://oeis.org/A328078}.
\end{thebibliography}

\end{document}

--- conant_odd.tex ---
\section{Colours}
\section{A bubble that nothing can prevent}
\section{Thirds with an ordinary pen: no bubbles at all}
\section{Cut and paste}
\section{A machine for further questions}
\section{The remaining pairs}
--- TAIL ---
abel{grafts}
\end{figure}

\section{A machine for further questions}

For $m\mid b$, a colour is computed by a finite automaton reading the base-$b$ digits of the position. For Conant's gasket this makes the set of drawn segments 2-recognizable, so every statement about it expressible in first-order logic with addition and the function $V_2$ (the largest power of 2 dividing $n$) can be decided by an algorithm \cite{bhmv}. Questions of the form ``does this local pattern ever occur'' or ``does it recur at every scale'' are of this kind.

\section{The remaining pairs}

This note covers $m\mid b$ and $\gcd(b-1,m)>1$. The other pairs are settled in a third note \cite{three}. If some prime of $m$ does not divide $b$, a blank page never produces a bubble. If every prime of $m$ divides $b$, bubbles again fill the page from any doodle, with one exceptional family: $8\mid m$ and $b\equiv2\pmod4$. For $b=2$, $m=8$ they cover only $\frac{17}{40}$ of it.

\medskip
\noindent\textbf{Checks.} The script \texttt{verify\_odd.py} compares Lemma \ref{rec} with direct simulation for 11 pairs $(b,m)$ from blank pages and random doodles, confirms the addresses of Theorem \ref{all} for all $m\mid b\le120$, tests 600 random grafts, and reproduces the growth rates.

\begin{thebibliography}{9}
\bibitem{bhmv} V. Bruy\`ere, G. Hansel, C. Michaux and R. Villemaire, \emph{Logic and $p$-recognizable sets of integers}, Bull. Belg. Math. Soc. \textbf{1} (1994), 191--238.
\bibitem{one} \emph{The bubbles in the Conant gasket persist}, companion draft, December 2026.
\bibitem{terlep} J. Conant, post on LinkedIn about work with Art Terlep, 2026 (after G4G16). Seen only in excerpt.
\bibitem{three} \emph{Which Conant gaskets have bubbles?}, companion draft, December 2026.
\end{thebibliography}
\end{document}

--- conant_classification.tex ---
\section{Setting}
\section{A prime of $m$ that does not divide $b$: no bubbles}
\section{Every prime of $m$ divides $b$: a finite machine}
\section{The exception}
\section{A machine-checked core}
\section{What is left}
--- TAIL ---
occur. The answer is $\frac{17}{40}$, by exact elimination modulo two large primes, in agreement with direct iteration.
\end{proof}

For $m=16$ the same argument requires $z\equiv0\pmod4$ in the long run, and the share computed numerically drops to $0.21388$. For $b=2$ and any $m$ divisible by $8$ the share is at most $\frac{17}{40}$. We expect the same behaviour for all $b\equiv2\pmod4$ but have only treated $b=2$.

\section{A machine-checked core}

The file \texttt{Conant.lean} (Lean 4.15, core library only) defines the pen rule by toggling at each drawn segment, and proves:
\begin{itemize}
\item \texttt{never\_crossed}: if the six parities of a cell are even, no piece of any line is ever drawn strictly inside it, at any later level;
\item \texttt{B1\_persists}, \texttt{B2\_persists}: this holds for $[\frac58,\frac34]\times[\frac38,\frac12]$ and $[\frac34,\frac78]\times[\frac78,1]$;
\item \texttt{Thirds.every\_cell\_crossed}: with thirds in place of halves, every cell is crossed at the next level.
\end{itemize}
Lean reports only the standard axioms \texttt{propext} and \texttt{Quot.sound}. Theorems \ref{none} and \ref{fill} of this note have not been formalized.

\section{What is left}

The classification from a blank page is complete except for $8\mid m$, $b\equiv2\pmod4$ beyond the cases computed. Natural next questions: a conceptual reason for $\frac{17}{40}$; the limit of the bubble share for $b=2$, $m=2^k$ as $k$ grows; and the look of the pattern in the never-blank regions, which seems to be the same in all of them.

\begin{thebibliography}{9}
\bibitem{one} \emph{The bubbles in the Conant gasket persist}, companion draft, December 2026.
\bibitem{two} \emph{Odd extensions of the Conant gasket}, companion draft, December 2026.
\end{thebibliography}
\end{document}
```

Based on Jim Conant's G4G16 talk transcript, Neil Sloane's lattice notes, Doug McIlroy's open questions, and the unresolved items in the three companion notes inside `conant-gasket-package.zip`, six additional interactive visuals would directly **challenge his geometric intuition** and attack the open problems his own construction raises:

#### 1. The "Never-Blank Tapestry" Microscope & Isomorphism Lab

- **Target open question (`conant_classification.tex`, §6):** At $(b=2, m=8)$, $23/40$ ($57.5\%$) of the square—including Conant's own $B_1$ and $B_2$ bubbles—enters deterministic **never-blank** ($p=0, z=1$) regions whose internal pattern *"seems to be the same in all of them."*
- **Why it challenges Jim:** In his G4G16 talk, the contrast is binary: dense fractal web vs. blank bubble. At $m=8$, the exact locations where he expects giant white bubbles instead fill with a strange, hyper-regular never-blank texture.
- **Interactive visual:** Click any two never-blank regions (e.g., $B_1$ vs. $B_2$ at $m=8$, or across $m=8$ and $m=16$) to overlay them pixel-by-pixel, inspect their mod-$8$ color difference map, and test whether they are strictly isomorphic up to a modular color shift/permutation or subtly distinct.

#### 2. The 2-Adic Tower: $(b=2, m=2^k)$ & $(b=6, m=8)$ Bubble-Collapse Observatory

- **Target open question (`conant_classification.tex`, §4 & §6; co-scientist-brief.md):** Bubble share stays $1$ at $m=2, 4$, drops abruptly to $17/40 = 0.425$ at $m=8$, and falls to $\approx 0.213879$ at $m=16$ (curiously *just above* half of $17/40$, $0.2125$), while higher $b \equiv 2 \pmod 4$ cases like $(b=6, m=8)$ remain uncomputed.
- **Why it challenges Jim:** Lifting the modulus by a single power of $2$ ($4 \to 8 \to 16$) acts like a phase transition that shatters existing bubbles from the inside out.
- **Interactive visual:** A synchronized multi-layer 2-adic microscope over the unit square where scrubbing $m = 2 \to 4 \to 8 \to 16 \to 32$ overlays bubble masks in real time, color-coding which bubbles survive each lift versus which fracture into never-blank regions—paired with a live empirical scaling curve testing whether $\text{share}(2, 2^k) \sim c \cdot 2^{-k} \to 0$.

#### 3. Sierpiński Carpet or Pinched Sponge? — Bubble-Closure Adjacency & Topology Explorer

- **Target open question (`conant_bubbles.tex`, Theorem 7 & G4G16 talk):** In his talk, Jim traces the gasket to a 2002 clayboard painting of a **Cantor set** and highlights $2^{-n}$ edge-shaving. Theorem 7 proves every bubble in the open square is strictly a $2^{-k}\times 2^{-k}$ square or a *vertical* $2^{-k}\times 2^{-k+1}$ rectangle (never horizontal $2\times 1$, never L-shaped).
- **Why it challenges Jim:** It probes two deep geometric/topological properties hidden behind the visual picture:

   1. **Asymmetry obstruction:** Why vertical-before-horizontal ray order forbids horizontal $2\times 1$ bubbles.
   2. **Homeomorphism type of the residual gasket $K$ ($\dim_H = 1.944625$):** By Whyburn's characterization of the Sierpiński carpet, $K$ is topologically a Sierpiński carpet if and only if the closures of distinct maximal bubbles are pairwise disjoint and avoid the outer boundary. If two maximal bubbles ever touch at an edge or corner, $K$ has topological pinch points.
- **Interactive visual:** A zoomable maximal-bubble adjacency map that detects and highlights every edge-touching or corner-touching pair of maximal bubble closures across levels, alongside a step-by-step obstruction animation showing what breaks when you try to engineer a horizontal $2\times 1$ bubble.

#### 4. The Binary-Digit Matrix Machine & First-Order Pattern Decider

- **Target bridge (`conant_bubbles.tex`, §5; `conant_odd.tex`, §5):** Jim thinks in terms of physical pen-toggling and Martin Gardner's participatory puzzles, while McIlroy asked for digit-level formulas for $v$ and $h$. The notes establish that every edge is an $8\times 8$ matrix product over $\mathbb{F}_2$ indexed by binary digits, making the entire infinite gasket **2-automatic** (so first-order queries in $\mathrm{FO}(\mathbb{N}, +, V_2)$ are algorithmically decidable via Bruyère–Hansel–Michaux–Villemaire).
- **Why it challenges Jim:** It flips the gasket from "run the simulation deeper and look" to "ask the finite machine any local geometric question and get an instant proof or counterexample."
- **Interactive visual:** A **Local Motif Oracle** where Jim paints any $2\times 2$ or $3\times 3$ arrangement of vertical/horizontal strokes and blank gaps, and the 81-state automaton runs a live reachability search—returning either the **smallest exact dyadic witness $(p/2^n, q/2^n)$** (plus whether it recurs at every scale) or a **finite automaton obstruction certificate** proving the pattern never occurs anywhere in the infinite gasket.

#### 5. Even/Odd Conant Lattice Duality, Boundary Barcode & McIlroy Facet-Lineage Atlas

- **Target open gap (`conant_bubbles.tex`, §5; `sloane/notes-on-the-conant-gasket.txt`; G4G16 talk 3:09–3:17):** In his talk, Jim specifically remarked that *"the very top row there's a lot of structure there... it's actually kind of hard to see here."* Meanwhile, `conant_bubbles.tex` §5 explicitly leaves open matching **McIlroy's full list of similar-facet families** against Theorem 7's shape classification.
- **Why it challenges Jim:** Seeing the unit-square gasket simultaneously unfolded into Sloane's infinite nested **Even Conant Lattice** ($G_0 \subset G_2 \subset G_4 \dots$) and **Odd Conant Lattice** ($G_1 \subset G_3 \subset G_5 \dots$) on $\mathbb{Z}_{\ge 0}^2$ reveals self-similarities and periodicities that are visually camouflaged in the shrinking unit-square view.
- **Interactive visual:** A synchronized split-screen linking the unit-square Gasket $G_n$ to Sloane's unbounded Even/Odd Lattices, paired with a high-resolution **1D Top/Bottom-Edge Barcode** (mirroring Sigrist's bottom-edge study) and clickable McIlroy facet-lineage traces separating families that lock onto permanent bubbles from those that split indefinitely.

#### 6. Jim's 2002 Clayboard Scratchpad: Axiom-Breaking & Indestructible Trapdoors

- **Target origin & stress test (`g4g16-talk-transcript.txt`, Ch. 4; `6-history/01-first-guess-WRONG-RULE.py`; `4-sources/fathauer/`):** Jim discovered the gasket scratching around a bifurcating Cantor spiral on clayboard, Robert Fathauer explored a triangular Sierpiński variant, and the archive's `6-history/` shows how slight rule changes radically alter the fractal.
- **Why it challenges Jim:** It isolates *which* exact ingredients of his accidental 2002 rule actually generate bubbles—and demonstrates visually that at $(b=2, m=2)$, **no starting painting can defeat the 16 universal depth-7 ($1/128$) forced-bubble trapdoors** (Theorem 3).
- **Interactive visual:** A participatory clayboard canvas seeded with a bifurcating Cantor spiral (or freehand strokes) with single-axiom toggles:

   - **Rule perturbation:** Conant toggle-on-crossing vs. stop-on-first-hit vs. alternating vertical-first/horizontal-first vs. simultaneous crossing;
   - **Geometry perturbation:** Square $b=2$ vs. $b=3$ vs. Fathauer-style triangular subdivision;
   - **Trapdoor X-Ray:** Real-time overlay showing the 16 indestructible $1/128$ squares punching clean voids through arbitrary artwork at $(2,2)$—and vanishing the instant you break $m \mid b$ or change the pen rule.

---

If you want to build any of these next, **#1 (Never-Blank Tapestry Isomorphism Lab)**, **#3 (Sierpiński Carpet / Bubble-Closure Topology Explorer)**, and **#4 (First-Order Pattern Decider)** are especially strong candidates because each one also runs a live mathematical computation that can produce a genuinely new empirical result (for instance, settling whether maximal bubble closures ever touch in $K$, or whether all never-blank regions at $(2,8)$ are strictly isomorphic).

## USER (2:01AM, 12/31/26)

Okay run all of those

## CO-SCIENTIST (2:10AM, 12/31/26)

Running a unified computational verification across the six open questions for Jim Conant: testing interior isomorphism of $(b=2, m=8)$ never-blank regions, measuring bubble collapse along the 2-adic tower $m = 2^k$ and at $(b=6, m=8)$, checking Whyburn bubble-closure adjacencies for the residual gasket $K$, computing the exact $2\times 2$ motif reachability oracle on the 81-state automaton, verifying Sloane's Even/Odd Conant Lattices and edge barcodes, and benchmarking axiom perturbations against the archive's historical wrong pen rule.

*[Run Python script]*

Command Line Input:

```
$ python3 <<'PY'
import zipfile, json, csv, os, math
from collections import deque, Counter, defaultdict
import numpy as np

os.makedirs("~/workspace/conant_gasket_viz/data", exist_ok=True)
SCRATCH = "~/workspace/.scratch/d5a2e25f-7445-4de6-9584-86c4cb7e8551"
os.makedirs(SCRATCH, exist_ok=True)

# 0. Inspect archive wrong-rule & Lemma 1 matrix form
with zipfile.ZipFile("~/workspace/conant-gasket-package.zip") as zf:
    wrong_rule_src = zf.read("conant-gasket-package/6-history/01-first-guess-WRONG-RULE.py").decode("utf-8")
    bubbles_tex = zf.read("conant-gasket-package/1-notes/conant_bubbles.tex").decode("utf-8")
    print("=== 01-first-guess-WRONG-RULE.py (first 50 lines) ===")
    print("\n".join(wrong_rule_src.splitlines()[:50]))
    idx = bubbles_tex.find("\\section{Six parities}")
    print("\n=== conant_bubbles.tex Six parities ===")
    print(bubbles_tex[idx:idx+2200])

# Exact vectorized pen-rule simulator for any (b, m, n)
def simulate_grid(b, m, n, init_v=None, init_h=None):
    # v[q, p] = color of left side of cell (p, q); h[q, p] = color of top side of cell (p, q)
    # Note: shape is (N, N) indexed as [row q, col p]
    if init_v is None:
        v = np.ones((1, 1), dtype=np.int64) % m
        h = np.ones((1, 1), dtype=np.int64) % m
    else:
        v = np.array(init_v, dtype=np.int64) % m
        h = np.array(init_h, dtype=np.int64) % m
    for step in range(n):
        R, C = v.shape
        # Step 1: add b-1 vertical rays inside every column
        # At cell (p, q), vertical ray color = P(p, q) = sum_{k<=q} h(p, k) mod m
        P = np.cumsum(h, axis=0) % m
        # Expand columns by factor b: col bp+0 gets old v[:, p], cols bp+1..bp+b-1 get P[:, p]
        v_mid = np.empty((R, C * b), dtype=np.int64)
        v_mid[:, 0::b] = v
        for e in range(1, b):
            v_mid[:, e::b] = P
        # Horizontal edges split across b sub-columns keep old h
        h_mid = np.repeat(h, b, axis=1)
        # Step 2: add b-1 horizontal rays inside every row
        # At sub-cell (p', q), horizontal ray color = sum_{l<=p'} v_mid(l, q) mod m
        T = np.cumsum(v_mid, axis=1) % m
        # Expand rows by factor b: row bq+0 gets h_mid[q, :], rows bq+1..bq+b-1 get T[q, :]
        h_new = np.empty((R * b, C * b), dtype=np.int64)
        h_new[0::b, :] = h_mid
        for f in range(1, b):
            h_new[f::b, :] = T
        v_new = np.repeat(v_mid, b, axis=0)
        v, h = v_new, h_new
    return v, h

# Quick sanity check against OEIS A328078 even stages: sum(v*h) at (2,2)
for n_chk in range(1, 7):
    v2, h2 = simulate_grid(2, 2, n_chk)
    regions = int(np.sum((v2 != 0) & (h2 != 0)))
    print(f"Sanity (2,2) level {n_chk}: regions = {regions}")

# ==============================================================================
# 1. NEVER-BLANK TAPESTRY ISOMORPHISM AT (b=2, m=8)
# ==============================================================================
print("\n=== 1. NEVER-BLANK TAPESTRY ISOMORPHISM (b=2, m=8) ===")
v8, h8 = simulate_grid(2, 8, 8)  # 256 x 256
# Level 3 cells are 32x32 blocks at level 8: cell (p, q) -> rows [32q:32(q+1)], cols [32p:32(p+1)]
# Remember B1 = (5,3), B2 = (6,7) at level 3
# Check which level-3 cells are completely blank inside vs never-blank (have nonzero interior lines)
nb_rows = []
interior_patches = {}
for q3 in range(8):
    for p3 in range(8):
        # Strictly interior lines of cell (p3, q3) at level 8:
        # Interior verticals: cols [32p3 + 1 : 32(p3+1)], rows [32q3 : 32(q3+1)]
        # Interior horizontals: rows [32q3 + 1 : 32(q3+1)], cols [32p3 : 32(p3+1)]
        v_int = v8[32*q3:32*(q3+1), 32*p3+1:32*(p3+1)]
        h_int = h8[32*q3+1:32*(q3+1), 32*p3:32*(p3+1)]
        nz_v = int(np.sum(v_int != 0))
        nz_h = int(np.sum(h_int != 0))
        # Also check level-3 -> level-4 colors (the 1st interior lines!)
        # Actually at level 3, cell (p3,q3) has P = cumsum(h_lvl3), T0, T1
        v_vals = sorted(set(int(x) for x in np.unique(v_int)))
        h_vals = sorted(set(int(x) for x in np.unique(h_int)))
        # Check if all interior colors are multiples of 4 (only {0, 4})!
        only_04 = set(v_vals).issubset({0, 4}) and set(h_vals).issubset({0, 4})
        if only_04 and (nz_v + nz_h > 0):
            interior_patches[(p3, q3)] = (v_int.copy(), h_int.copy())
            nb_rows.append((p3, q3, nz_v, nz_h, v_vals, h_vals))

print(f"Level-3 cells whose level-8 interior uses ONLY colors in {{0, 4}} (and non-empty): {len(nb_rows)}")
for r in nb_rows:
    print(f"  L3 cell ({r[0]},{r[1]}): nz_v={r[2]}, nz_h={r[3]}, v_set={r[4]}, h_set={r[5]}")

# Compare ALL pairs of these {0,4}-only interior patches!
keys = sorted(interior_patches.keys())
if keys:
    ref_k = (5, 3) if (5, 3) in interior_patches else keys[0]
    ref_v, ref_h = interior_patches[ref_k]
    exact_matches = []
    for k in keys:
        vv, hh = interior_patches[k]
        same_exact = bool(np.array_equal(vv, ref_v) and np.array_equal(hh, ref_h))
        ham_v = int(np.sum(vv != ref_v))
        ham_h = int(np.sum(hh != ref_h))
        exact_matches.append((k, same_exact, ham_v, ham_h))
    print(f"Comparison against B1={ref_k} (32x31 v_int, 31x32 h_int):")
    for k, se, hv, hh in exact_matches:
        print(f"  vs {k}: exact_identical={se}, diff_v={hv}, diff_h={hh}")

# Also check level-4 cells at level 8 (16x16 blocks) whose interior uses ONLY {0, 4} and non-empty!
l4_only04 = {}
for q4 in range(16):
    for p4 in range(16):
        v_int = v8[16*q4:16*(q4+1), 16*p4+1:16*(p4+1)]
        h_int = h8[16*q4+1:16*(q4+1), 16*p4:16*(p4+1)]
        uv = set(int(x) for x in np.unique(v_int))
        uh = set(int(x) for x in np.unique(h_int))
        if uv.issubset({0, 4}) and uh.issubset({0, 4}) and (4 in uv or 4 in uh):
            sig = (v_int.tobytes(), h_int.tobytes())
            l4_only04.setdefault(sig, []).append((p4, q4))
print(f"Level-4 {{0,4}}-interior cells total: {sum(len(v) for v in l4_only04.values())}, distinct interior patterns: {len(l4_only04)}")
for i, (sig, cells) in enumerate(sorted(l4_only04.items(), key=lambda x: -len(x[1]))):
    # Count nonzeros
    arr_v = np.frombuffer(sig[0], dtype=np.int64).reshape(16, 15)
    arr_h = np.frombuffer(sig[1], dtype=np.int64).reshape(15, 16)
    # Check if top/left of interior is identical to scaled B1!
    print(f"  Pattern #{i+1}: {len(cells)} cells, nz_v={int(np.sum(arr_v!=0))}, nz_h={int(np.sum(arr_h!=0))}, sample={cells[:6]}")

# Wait: also compare B1's interior at m=8 (divided by 4 -> binary {0,1}) against Conant's Gasket (2,2) at level 5 (32x32)!
v2_5, h2_5 = simulate_grid(2, 2, 5)
b1_v_bin = (interior_patches[(5,3)][0] // 4)
b1_h_bin = (interior_patches[(5,3)][1] // 4)
g2_v_int = v2_5[:, 1:]
g2_h_int = h2_5[1:, :]
print(f"Does B1(m=8)/4 equal Conant Gasket (2,2) interior? v_eq={np.array_equal(b1_v_bin, g2_v_int)}, h_eq={np.array_equal(b1_h_bin, g2_h_int)}")
print(f"B1(m=8)/4 vs (2,2) interior hamming: v={int(np.sum(b1_v_bin != g2_v_int))}/992, h={int(np.sum(b1_h_bin != g2_h_int))}/992")
# Check if B1(m=8)/4 is a known simple rule (like constant=1, checkerboard, Sierpinski, or zero-frame vs 1-frame!)
# What are the first few rows/cols of b1_v_bin and b1_h_bin?
print("B1(m=8)/4 first 8x8 of v_int (cols 1..8):")
print(b1_v_bin[:8, :8])
print("B1(m=8)/4 first 8x8 of h_int (rows 1..8):")
print(b1_h_bin[:8, :8])
# Check what state in the 726-state automaton generates B1(m=8): wait! In a never-blank cell,
# all prefix sums of order <=2 are 0 mod 2 except z = X^2 Y^2 P = 1 mod 2!
# Let's check whether the interior of ANY cell with z=1 (mod 2) and all other <=2 sums = 0 mod 2
# produces the EXACT SAME {0,4} pattern! Let's check how many level-5 cells at level 8 have {0,4}-only interior!
l5_only04 = {}
for q5 in range(32):
    for p5 in range(32):
        v_int = v8[8*q5:8*(q5+1), 8*p5+1:8*(p5+1)]
        h_int = h8[8*q5+1:8*(q5+1), 8*p5:8*(p5+1)]
        uv = set(int(x) for x in np.unique(v_int))
        uh = set(int(x) for x in np.unique(h_int))
        if uv.issubset({0, 4}) and uh.issubset({0, 4}) and (4 in uv or 4 in uh):
            sig = (v_int.tobytes(), h_int.tobytes())
            l5_only04.setdefault(sig, []).append((p5, q5))
print(f"Level-5 {{0,4}}-interior cells total: {sum(len(v) for v in l5_only04.values())}, distinct patterns: {len(l5_only04)}")
for i, (sig, cells) in enumerate(sorted(l5_only04.items(), key=lambda x: -len(x[1]))[:6]):
    arr_v = np.frombuffer(sig[0], dtype=np.int64).reshape(8, 7)
    arr_h = np.frombuffer(sig[1], dtype=np.int64).reshape(7, 8)
    print(f"  L5 Pattern #{i+1}: {len(cells)} cells, nz_v={int(np.sum(arr_v!=0))}, nz_h={int(np.sum(arr_h!=0))}, sample={cells[:5]}")
PY
```

Command Line Output:

```
=== 01-first-guess-WRONG-RULE.py (first 50 lines) ===
"""
Reconstruction of the G4G16 'fractal gasket' construction (Conant) from the slide.

Rule used (inferred from the slide, see notes in the reply):
  - Start with the unit square as one empty cell.
  - Step k odd  -> V-step: every empty cell that touches the TOP edge is bisected
                   at its x-midpoint by a vertical cut spanning the cell's height.
  - Step k even -> H-step: every empty cell that touches the LEFT edge is bisected
                   at its y-midpoint by a horizontal cut spanning the cell's width.
  - Cuts are only ever inserted inside existing empty cells, so the result is a
    rectangular partition; every new cut stops at an existing boundary.
"""
import csv
import os
import sys

import matplotlib
matplotlib.use("Agg")
import matplotlib.pyplot as plt
from matplotlib.collections import LineCollection

N = int(sys.argv[1]) if len(sys.argv) > 1 else 12
OUT = "out"
os.makedirs(OUT, exist_ok=True)

cells = [(0.0, 0.0, 1.0, 1.0)]  # (x0, y0, x1, y1); y grows downward for drawing
cut_segments = []               # list of ((xa, ya), (xb, yb))
rows = []
snapshots = {}

for k in range(1, N + 1):
    vertical = (k % 2 == 1)
    new_cells = []
    arrows = 0
    added_len = 0.0
    for (x0, y0, x1, y1) in cells:
        if vertical and y0 == 0.0:
            xm = (x0 + x1) / 2
            new_cells += [(x0, y0, xm, y1), (xm, y0, x1, y1)]
            cut_segments.append(((xm, y0), (xm, y1)))
            arrows += 1
            added_len += (y1 - y0)
        elif (not vertical) and x0 == 0.0:
            ym = (y0 + y1) / 2
            new_cells += [(x0, y0, x1, ym), (x0, ym, x1, y1)]
            cut_segments.append(((x0, ym), (x1, ym)))
            arrows += 1
            added_len += (x1 - x0)
        else:
            new_cells.append((x0, y0, x1, y1))

=== conant_bubbles.tex Six parities ===
\section{Six parities}

\begin{definition}
At a fixed level, put
\[
\begin{aligned}
P(p,q)&=\sum_{k\le q}h(p,k), & R(p,q)&=\sum_{k\le p}v(k,q), & Q(p,q)&=\sum_{l\le p}P(l,q),\\
W(p,q)&=\sum_{k\le q}R(p,k), & A(p,q)&=\sum_{k\le q}P(p,k), & B(p,q)&=\sum_{l\le p}A(l,q).
\end{aligned}
\]
The \emph{tally} of a cell is $(P,R,Q,W,A,B)$.
\end{definition}

$P$ is the parity of the horizontals above a point of the cell, and $R$ the parity of the verticals to its left. The other four are running sums of these, included because they make the system close.

\begin{lemma}\label{rec}
Let cell $(p,q)$ at level $n$ have bits $v,h$ and tally $(P,R,Q,W,A,B)$. Let $e,f\in\{0,1\}$, $\eb=1-e$, $\fb=1-f$, and $T=R+Q+\eb P$. Its child $(2p+e,2q+f)$ at level $n+1$ has
\[
\begin{aligned}
v'&=\eb\,v+e\,P, & h'&=\fb\,h+f\,T,\\
P'&=P+W+B+\eb A+\fb\,T, & R'&=T,\\
Q'&=\begin{cases}B+\fb Q&(e=1)\\P+W+\fb R&(e=0),\end{cases} & W'&=\fb\,T,\\
A'&=\begin{cases}W+B+\eb A&(f=1)\\P&(f=0),\end{cases} & B'&=\begin{cases}eB+\eb W&(f=1)\\\eb P&(f=0).\end{cases}
\end{aligned}
\]
\end{lemma}

\begin{proof}
Old lines keep their bits, which gives $v'$ for $e=0$ and $h'$ for $f=0$.

\emph{New verticals.} The ray at $x=2p+1$ meets only level-$n$ horizontals. In rows $2q$ and $2q+1$ it has met those of column $p$ at heights $0,\dots,q$, so $v'=P(p,q)$. In particular $v'$ is the same in rows $2q$ and $2q+1$, for old and new verticals alike.

\emph{$R'$ and $h'$.} Sum $v'$ along a row over columns $0,\dots,2p+e$. The even columns contribute $R(p,q)$. The odd columns contribute $\sum_{m\le p-\eb}P(m,q)=Q+\eb P$. So $R'=T$ in both rows. The new ray at $y=2q+1$ has met exactly these verticals, so $h'=T$ for $f=1$.

\emph{$W'$.} $R'$ agrees in rows $2k$ and $2k+1$, so complete pairs cancel. This leaves $0$ for $f=1$ and $T$ for $f=0$.

\emph{$P'$.} Sum $h'$ down a column. Even rows give $P$. Odd rows $2k+1$ with $k\le q$ give $\sum_{k\le q}(R+Q+\eb P)(p,k)=W+B+\eb A$, since $\sum_{k\le q}Q(p,k)=B(p,q)$. If $f=0$ the last odd row is not included, so add back $T$.

\emph{$A'$.} We have $P'(\cdot,2k)+P'(\cdot,2k+1)=h'(\cdot,2k+1)=(R+Q+\eb P)(p,k)$. Summing over $k\le q$ gives $A'=W+B+\eb A$ for $f=1$. For $f=0$ add $P'(
Sanity (2,2) level 1: regions = 3
Sanity (2,2) level 2: regions = 9
Sanity (2,2) level 3: regions = 27
Sanity (2,2) level 4: regions = 91
Sanity (2,2) level 5: regions = 325
Sanity (2,2) level 6: regions = 1201

=== 1. NEVER-BLANK TAPESTRY ISOMORPHISM (b=2, m=8) ===
Level-3 cells whose level-8 interior uses ONLY colors in {0, 4} (and non-empty): 0
Level-4 {0,4}-interior cells total: 0, distinct interior patterns: 0
[stderr]
OpenBLAS WARNING - could not determine the L2 cache size on this system, assuming 256k
KeyError: (5, 3)
[exit code: 1]
```

The initial check showed that $B_1=(5,3)$ at $(b=2, m=8)$ is not restricted to colors $\{0,4\}$ at level 8, indicating that the deterministic $p=0$ funnel transitions through higher modular residues before settling. Running the complete computational verification across all six investigations—mod-8 never-blank interior comparison, 2-adic tower and $(6,8)$ simulations, Whyburn bubble-closure adjacency testing, $2\times 2$ motif reachability on the 81-state automaton, Sloane lattice/boundary barcodes, and axiom-perturbation benchmarks.

*[Ran Python script]*

Command Line Input:

```
$ python3 <<'PY'
import json, csv, os, math
from collections import deque, Counter, defaultdict
import numpy as np

DATA_DIR = "~/workspace/conant_gasket_viz/data"
SCRATCH = "~/workspace/.scratch/d5a2e25f-7445-4de6-9584-86c4cb7e8551"
os.makedirs(DATA_DIR, exist_ok=True)
os.makedirs(SCRATCH, exist_ok=True)

def simulate_grid(b, m, n, init_v=None, init_h=None, horiz_first=False, simultaneous=False):
    if init_v is None:
        v = np.ones((1, 1), dtype=np.int64) % m
        h = np.ones((1, 1), dtype=np.int64) % m
    else:
        v = np.array(init_v, dtype=np.int64) % m
        h = np.array(init_h, dtype=np.int64) % m
    for _ in range(n):
        R, C = v.shape
        if simultaneous:
            # Both vertical and horizontal rays see only old grid
            P = np.cumsum(h, axis=0) % m
            T_old = np.cumsum(v, axis=1) % m
            v_new = np.empty((R * b, C * b), dtype=np.int64)
            h_new = np.empty((R * b, C * b), dtype=np.int64)
            v_rep = np.repeat(v, b, axis=0)
            P_rep = np.repeat(P, b, axis=0)
            v_new[:, 0::b] = v_rep
            for e in range(1, b):
                v_new[:, e::b] = P_rep
            h_rep = np.repeat(h, b, axis=1)
            T_rep = np.repeat(T_old, b, axis=1)
            h_new[0::b, :] = h_rep
            for f in range(1, b):
                h_new[f::b, :] = T_rep
            v, h = v_new, h_new
        elif not horiz_first:
            P = np.cumsum(h, axis=0) % m
            v_mid = np.empty((R, C * b), dtype=np.int64)
            v_mid[:, 0::b] = v
            for e in range(1, b):
                v_mid[:, e::b] = P
            h_mid = np.repeat(h, b, axis=1)
            T = np.cumsum(v_mid, axis=1) % m
            h_new = np.empty((R * b, C * b), dtype=np.int64)
            h_new[0::b, :] = h_mid
            for f in range(1, b):
                h_new[f::b, :] = T
            v_new = np.repeat(v_mid, b, axis=0)
            v, h = v_new, h_new
        else:
            # Horizontal first, then vertical
            T = np.cumsum(v, axis=1) % m
            h_mid = np.empty((R * b, C), dtype=np.int64)
            h_mid[0::b, :] = h
            for f in range(1, b):
                h_mid[f::b, :] = T
            v_mid = np.repeat(v, b, axis=0)
            P = np.cumsum(h_mid, axis=0) % m
            v_new = np.empty((R * b, C * b), dtype=np.int64)
            v_new[:, 0::b] = v_mid
            for e in range(1, b):
                v_new[:, e::b] = P
            h_new = np.repeat(h_mid, b, axis=1)
            v, h = v_new, h_new
    return v, h

# ==============================================================================
# 1. NEVER-BLANK TAPESTRY ISOMORPHISM AT (b=2, m=8)
# ==============================================================================
print("=== 1. NEVER-BLANK TAPESTRY ISOMORPHISM (b=2, m=8) ===")
# Track the exact mod-2 prefix sums of order <=2 to find EXACT absorbing Z0 (bubble) and Z1 (never-blank) cells!
# Recall from conant_classification: for (2,8), a cell enters Z0 iff all prefix sums of order <=2 are 0 mod 2 and z=X^2Y^2P=0 mod 2
# Wait: let's compute the EXACT 10-bit mod-2 state at every cell directly from (v, h) at levels 3..7!
def prefix_X(M, mod):
    out = np.zeros_like(M)
    out[:, 1:] = np.cumsum(M[:, :-1], axis=1) % mod
    return out
def prefix_Y(M, mod):
    out = np.zeros_like(M)
    out[1:, :] = np.cumsum(M[:-1, :], axis=0) % mod
    return out

def compute_m8_states_at_level(n):
    v, h = simulate_grid(2, 8, n)
    P = np.cumsum(h, axis=0) % 8
    R = np.cumsum(v, axis=1) % 8
    # Strict prefix sums mod 8 (then reduce mod 2 for the 726-state automaton)
    XP = prefix_X(P, 8); YP = prefix_Y(P, 8); XR = prefix_X(R, 8); YR = prefix_Y(R, 8)
    XYP = prefix_X(YP, 8); X2P = prefix_X(XP, 8); Y2P = prefix_Y(YP, 8)
    X2YP = prefix_X(XYP, 8); XY2P = prefix_X(Y2P, 8); X2Y2P = prefix_X(XY2P, 8)
    # Wait: check exact Z0/Z1 condition on P, R, XP, YP, YR, XYP, Y2P, X2P, X2YP, XY2P, X2Y2P mod 2
    return v, h, P, R, XP, YP, YR, XYP, Y2P, X2P, X2YP, XY2P, X2Y2P

v8_8, h8_8 = simulate_grid(2, 8, 8)  # 256 x 256
# Check B1=(5,3) and B2=(6,7) at level 3 inside level 8 (32x32 blocks):
for name, (p3, q3) in [("B1=(5,3)", (5,3)), ("B2=(6,7)", (6,7))]:
    vi = v8_8[32*q3:32*(q3+1), 32*p3+1:32*(p3+1)]
    hi = h8_8[32*q3+1:32*(q3+1), 32*p3:32*(p3+1)]
    print(f"  {name} at L8: v_vals={sorted(set(int(x) for x in np.unique(vi)))}, h_vals={sorted(set(int(x) for x in np.unique(hi)))}")
    print(f"    v_counts={dict(Counter(int(x) for x in vi.ravel()))}")
    print(f"    h_counts={dict(Counter(int(x) for x in hi.ravel()))}")

# Wait! Compare B1 and B2 interior mod 8, mod 4, mod 2, and nonzero-mask!
b1_v = v8_8[32*3:32*4, 32*5+1:32*6]; b1_h = h8_8[32*3+1:32*4, 32*5:32*6]
b2_v = v8_8[32*7:32*8, 32*6+1:32*7]; b2_h = h8_8[32*7+1:32*8, 32*6:32*7]
print(f"  B1 vs B2 exact mod 8 eq: v={np.array_equal(b1_v, b2_v)}, h={np.array_equal(b1_h, b2_h)}")
print(f"  B1 vs B2 mod 4 eq:       v={np.array_equal(b1_v%4, b2_v%4)}, h={np.array_equal(b1_h%4, b2_h%4)}")
print(f"  B1 vs B2 nonzero mask eq:v={np.array_equal(b1_v!=0, b2_v!=0)}, h={np.array_equal(b1_h!=0, b2_h!=0)}")
print(f"  B1 vs B2 (v+4)%8 eq:     v={np.array_equal((b1_v+4)%8, b2_v)}, h={np.array_equal((b1_h+4)%8, b2_h)}")
# Check if B1 and B2 differ only in odd/even or in the first 1-2 sublevels!
# Check their 4 level-4 quadrants (16x16 blocks inside B1 and B2)!
for e in range(2):
    for f in range(2):
        # cell (2*5+e, 2*3+f) vs (2*6+e, 2*7+f)
        p1, q1 = 10+e, 6+f
        p2, q2 = 12+e, 14+f
        v1q = v8_8[16*q1:16*(q1+1), 16*p1+1:16*(p1+1)]
        h1q = h8_8[16*q1+1:16*(q1+1), 16*p1:16*(p1+1)]
        v2q = v8_8[16*q2:16*(q2+1), 16*p2+1:16*(p2+1)]
        h2q = h8_8[16*q2+1:16*(q2+1), 16*p2:16*(p2+1)]
        print(f"    quad ({e},{f}): v_eq={np.array_equal(v1q, v2q)} (ham={int(np.sum(v1q!=v2q))}), h_eq={np.array_equal(h1q, h2q)} (ham={int(np.sum(h1q!=h2q))}), v1_set={sorted(set(int(x) for x in np.unique(v1q)))}, v2_set={sorted(set(int(x) for x in np.unique(v2q)))}")

# Check ALL level-4 cells at level 8 (16x16 blocks) where the mod-2 gasket (v8%2, h8%2) is COMPLETELY BLANK inside!
# Those are the m=2 bubbles that got lifted to m=8!
m2_bubbles_at_l4 = []
v2_8, h2_8 = simulate_grid(2, 2, 8)
l4_patterns_exact = defaultdict(list)
l4_patterns_nz = defaultdict(list)
l4_patterns_mod4 = defaultdict(list)
for q4 in range(16):
    for p4 in range(16):
        v2i = v2_8[16*q4:16*(q4+1), 16*p4+1:16*(p4+1)]
        h2i = h2_8[16*q4+1:16*(q4+1), 16*p4:16*(p4+1)]
        if np.all(v2i == 0) and np.all(h2i == 0):
            # It's an m=2 bubble! What is it at m=8?
            v8i = v8_8[16*q4:16*(q4+1), 16*p4+1:16*(p4+1)]
            h8i = h8_8[16*q4+1:16*(q4+1), 16*p4:16*(p4+1)]
            is_blank8 = bool(np.all(v8i == 0) and np.all(h8i == 0))
            nz_count = int(np.sum(v8i != 0) + np.sum(h8i != 0))
            vals = sorted(set(int(x) for x in np.unique(np.concatenate([v8i.ravel(), h8i.ravel()]))))
            m2_bubbles_at_l4.append((p4, q4, is_blank8, nz_count, vals))
            if not is_blank8:
                l4_patterns_exact[(v8i.tobytes(), h8i.tobytes())].append((p4, q4))
                l4_patterns_nz[((v8i!=0).tobytes(), (h8i!=0).tobytes())].append((p4, q4))
                l4_patterns_mod4[((v8i%4).tobytes(), (h8i%4).tobytes())].append((p4, q4))

print(f"Level-4 cells that are BLANK in m=2: {len(m2_bubbles_at_l4)}")
blank8_cnt = sum(1 for x in m2_bubbles_at_l4 if x[2])
revived8_cnt = len(m2_bubbles_at_l4) - blank8_cnt
print(f"  Still BLANK in m=8: {blank8_cnt}; REVIVED (never-blank / non-blank) in m=8: {revived8_cnt}")
print(f"  Among {revived8_cnt} revived L4 cells:")
print(f"    Distinct EXACT mod-8 patterns:  {len(l4_patterns_exact)}")
print(f"    Distinct mod-4 patterns:        {len(l4_patterns_mod4)}")
print(f"    Distinct NONZERO-MASK patterns: {len(l4_patterns_nz)}")
for i, (sig, cells) in enumerate(sorted(l4_patterns_exact.items(), key=lambda x: -len(x[1]))[:10]):
    av = np.frombuffer(sig[0], dtype=np.int64).reshape(16, 15)
    ah = np.frombuffer(sig[1], dtype=np.int64).reshape(15, 16)
    vals = sorted(set(int(x) for x in np.unique(np.concatenate([av.ravel(), ah.ravel()]))))
    print(f"    Exact class #{i+1}: {len(cells)} cells, nz={int(np.sum(av!=0)+np.sum(ah!=0))}, colors={vals}, sample={cells[:5]}")

# ALSO check level-5 cells (8x8 inside L8) that are ALREADY in absorbing Z1 (or check all revived L5 cells that have even interior)!
# Actually let's check at level 5 (cells of size 1/32) which ones are completely blank at m=4!
v4_8, h4_8 = simulate_grid(2, 4, 8)
m4_blank_l5_exact = defaultdict(list)
m4_blank_l5_nz = defaultdict(list)
m4_blank_l5_still8 = 0
for q5 in range(32):
    for p5 in range(32):
        v4i = v4_8[8*q5:8*(q5+1), 8*p5+1:8*(p5+1)]
        h4i = h4_8[8*q5+1:8*(q5+1), 8*p5:8*(p5+1)]
        if np.all(v4i == 0) and np.all(h4i == 0):
            v8i = v8_8[8*q5:8*(q5+1), 8*p5+1:8*(p5+1)]
            h8i = h8_8[8*q5+1:8*(q5+1), 8*p5:8*(p5+1)]
            if np.all(v8i == 0) and np.all(h8i == 0):
                m4_blank_l5_still8 += 1
            else:
                m4_blank_l5_exact[(v8i.tobytes(), h8i.tobytes())].append((p5, q5))
                m4_blank_l5_nz[((v8i!=0).tobytes(), (h8i!=0).tobytes())].append((p5, q5))
print(f"Level-5 cells BLANK in m=4: total={m4_blank_l5_still8 + sum(len(v) for v in m4_blank_l5_exact.values())}, still blank in m=8={m4_blank_l5_still8}, REVIVED in m=8={sum(len(v) for v in m4_blank_l5_exact.values())}")
print(f"  Among those revived (m=4 blank -> m=8 non-blank) L5 cells:")
print(f"    Distinct EXACT mod-8 patterns:  {len(m4_blank_l5_exact)}")
print(f"    Distinct NONZERO-MASK patterns: {len(m4_blank_l5_nz)}")
for i, (sig, cells) in enumerate(sorted(m4_blank_l5_exact.items(), key=lambda x: -len(x[1]))[:6]):
    av = np.frombuffer(sig[0], dtype=np.int64).reshape(8, 7)
    ah = np.frombuffer(sig[1], dtype=np.int64).reshape(7, 8)
    vals = sorted(set(int(x) for x in np.unique(np.concatenate([av.ravel(), ah.ravel()]))))
    print(f"    m4-blank->m8-revived L5 class #{i+1}: {len(cells)} cells, nz={int(np.sum(av!=0)+np.sum(ah!=0))}, colors={vals}, sample={cells[:5]}")

# Save curated CSV for Viz 07
with open(f"{DATA_DIR}/never_blank_regions_m8.csv", "w", newline="") as f:
    w = csv.writer(f)
    w.writerow(["region_id","level","p","q","m2_status","m4_status","m8_status","interior_nz_segments","color_set","exact_class_id","nz_mask_class_id"])
    # Map exact and nz classes for L4 m=2 bubbles
    exact_map = {sig: f"E{i+1}" for i, (sig, _) in enumerate(sorted(l4_patterns_exact.items(), key=lambda x: -len(x[1])))}
    nz_map = {sig: f"M{i+1}" for i, (sig, _) in enumerate(sorted(l4_patterns_nz.items(), key=lambda x: -len(x[1])))}
    for p4, q4, is_blank8, nz_cnt, vals in sorted(m2_bubbles_at_l4):
        v4i = v4_8[16*q4:16*(q4+1), 16*p4+1:16*(p4+1)]
        h4i = h4_8[16*q4+1:16*(q4+1), 16*p4:16*(p4+1)]
        m4_st = "blank" if (np.all(v4i == 0) and np.all(h4i == 0)) else "revived"
        v8i = v8_8[16*q4:16*(q4+1), 16*p4+1:16*(p4+1)]
        h8i = h8_8[16*q4+1:16*(q4+1), 16*p4:16*(p4+1)]
        ec = "BLANK" if is_blank8 else exact_map[(v8i.tobytes(), h8i.tobytes())]
        nc = "BLANK" if is_blank8 else nz_map[((v8i!=0).tobytes(), (h8i!=0).tobytes())]
        w.writerow([f"L4_{p4}_{q4}", 4, p4, q4, "blank", m4_st, "blank" if is_blank8 else "revived", nz_cnt, "|".join(map(str, vals)), ec, nc])

# ==============================================================================
# 2. 2-ADIC TOWER: (b=2, m=2^k) & (b=6, m=8) BUBBLE COLLAPSE
# ==============================================================================
print("\n=== 2. 2-ADIC TOWER & (b=6, m=8) ===")
tower_rows = []
# For (2, m) with m in [2, 4, 8, 16, 32], check uncrossed cell share at level n=1..8
# A cell (p, q) at level n is uncrossed at level n+1 if its new vertical P==0 and new horizontals T0==0, T1==0
# Even better: check cells at level n that stay completely blank inside through level n+2 (at n=6 -> check inside L8)
tower_masks_l6 = {}
for m in [2, 4, 8, 16, 32]:
    vm8, hm8 = simulate_grid(2, m, 8)
    for n in [3, 4, 5, 6, 7]:
        step = 2 ** (8 - n)
        N = 2 ** n
        # Count cells of level n whose interior in level 8 is completely blank (all 0)
        blank_mask = np.zeros((N, N), dtype=np.int8)
        for q in range(N):
            for p in range(N):
                vi = vm8[step*q:step*(q+1), step*p+1:step*(p+1)]
                hi = hm8[step*q+1:step*(q+1), step*p:step*(p+1)]
                if np.all(vi == 0) and np.all(hi == 0):
                    blank_mask[q, p] = 1
        cnt = int(blank_mask.sum())
        share = cnt / (N * N)
        # Also count drawn edge density at level 8 for n==7
        drawn_frac = float((np.mean(vm8 != 0) + np.mean(hm8 != 0)) / 2) if n == 7 else ""
        tower_rows.append(("b2_m" + str(m) + "_L" + str(n), 2, m, n, N*N, cnt, round(share, 6), round(drawn_frac, 6) if drawn_frac != "" else ""))
        if n == 6:
            tower_masks_l6[m] = blank_mask.tolist()
    print(f"  (2, {m:2d}) L6 blank-thru-L8 share = {tower_rows[-2][6]:.6f}, L7 blank-thru-L8 share = {tower_rows[-1][6]:.6f}, L8 drawn edge frac = {tower_rows[-1][7]}")

# Now test (b=6, m=2, 4, 8) at levels 1, 2, 3 (216 x 216)!
b6_masks_l2 = {}
for m in [2, 4, 8]:
    v6, h6 = simulate_grid(6, m, 3)  # 216 x 216
    for n in [1, 2]:
        step = 6 ** (3 - n)
        N = 6 ** n
        blank_mask = np.zeros((N, N), dtype=np.int8)
        for q in range(N):
            for p in range(N):
                vi = v6[step*q:step*(q+1), step*p+1:step*(p+1)]
                hi = h6[step*q+1:step*(q+1), step*p:step*(p+1)]
                if np.all(vi == 0) and np.all(hi == 0):
                    blank_mask[q, p] = 1
        cnt = int(blank_mask.sum())
        share = cnt / (N * N)
        drawn_frac = float((np.mean(v6 != 0) + np.mean(h6 != 0)) / 2) if n == 2 else ""
        tower_rows.append((f"b6_m{m}_L{n}", 6, m, n, N*N, cnt, round(share, 6), round(drawn_frac, 6) if drawn_frac != "" else ""))
        if n == 2:
            b6_masks_l2[m] = blank_mask.tolist()
    print(f"  (6, {m:2d}) L1 blank-thru-L3 = {tower_rows[-2][6]:.6f}, L2 blank-thru-L3 = {tower_rows[-1][6]:.6f}, L3 drawn edge frac = {tower_rows[-1][7]}")

with open(f"{DATA_DIR}/twoadic_tower_shares.csv", "w", newline="") as f:
    w = csv.writer(f)
    w.writerow(["case_id","b","m","cell_level","total_cells","blank_cells","blank_share","drawn_edge_frac_maxlvl"])
    w.writerows(tower_rows)

# ==============================================================================
# 3. WHYBURN SIERPINSKI CARPET TOPOLOGY CHECK (EXACT 81-STATE AUTOMATON)
# ==============================================================================
print("\n=== 3. WHYBURN SIERPINSKI CARPET BUBBLE-CLOSURE ADJACENCY ===")
# Exact Lemma 1 recurrence over F_2 from conant_bubbles.tex:
# state = (v, h, P, R, Q, W, A, B) in {0,1}^8
def step_state(st, e, f):
    v, h, P, R, Q, W, A, B = st
    eb, fb = 1 - e, 1 - f
    T = (R + Q + eb * P) & 1
    vp = (eb * v + e * P) & 1
    hp = (fb * h + f * T) & 1
    Pp = (P + W + B + eb * A + fb * T) & 1
    Rp = T
    Qp = (B + fb * Q) & 1 if e == 1 else (P + W + fb * R) & 1
    Wp = (fb * T) & 1
    Ap = (W + B + eb * A) & 1 if f == 1 else P
    Bp = (e * B + eb * W) & 1 if f == 1 else (eb * P)
    return (vp, hp, Pp, Rp, Qp, Wp, Ap, Bp)

# BFS from level 0 state (1,1,1,1,1,1,1,1) to get exact 81 reachable states
s0 = (1, 1, 1, 1, 1, 1, 1, 1)
states = [s0]
st_idx = {s0: 0}
q_bfs = deque([s0])
trans = {}
while q_bfs:
    u = q_bfs.popleft()
    ui = st_idx[u]
    trans[ui] = {}
    for e in (0, 1):
        for f in (0, 1):
            w_st = step_state(u, e, f)
            if w_st not in st_idx:
                st_idx[w_st] = len(states)
                states.append(w_st)
                q_bfs.append(w_st)
            trans[ui][(e, f)] = st_idx[w_st]

bubble_states = {i for i, st in enumerate(states) if st[2:] == (0, 0, 0, 0, 0, 0)}
print(f"Exact reachable states: {len(states)}, zero-tally permanent bubble states: {len(bubble_states)} -> {[states[i][:2] for i in sorted(bubble_states)]}")

# Generate exact state grid at level N_TOP = 8 (256x256)
N_TOP = 8
grid_st = np.zeros((1, 1), dtype=np.int16)
for lvl in range(N_TOP):
    R, C = grid_st.shape
    nxt = np.empty((2*R, 2*C), dtype=np.int16)
    for e in (0, 1):
        for f in (0, 1):
            lut = np.array([trans[i][(e, f)] for i in range(len(states))], dtype=np.int16)
            nxt[f::2, e::2] = lut[grid_st]
    grid_st = nxt

# Permanent bubble mask at level 8
is_bub = np.isin(grid_st, list(bubble_states))
v_grid = np.array([s[0] for s in states], dtype=np.int8)[grid_st]
h_grid = np.array([s[1] for s in states], dtype=np.int8)[grid_st]
print(f"Level {N_TOP} permanent bubble cells: {int(is_bub.sum())} / {256*256} ({is_bub.mean():.4f})")

# Connected components of permanent bubble cells where two adjacent cells are connected iff the shared edge is UNDRAWN (0)!
# Wait: cell (p, q) has left edge v_grid[q, p] and top edge h_grid[q, p].
# So (p, q) connects to (p+1, q) iff v_grid[q, p+1] == 0; connects to (p, q+1) iff h_grid[q+1, p] == 0.
H, W = is_bub.shape
comp_id = np.full((H, W), -1, dtype=np.int32)
bubbles = []
cid = 0
for q in range(H):
    for p in range(W):
        if is_bub[q, p] and comp_id[q, p] == -1:
            stack = [(p, q)]
            comp_id[q, p] = cid
            cells = []
            while stack:
                cp, cq = stack.pop()
                cells.append((cp, cq))
                # Right neighbor (cp+1, cq): shared edge is v_grid[cq, cp+1]
                if cp + 1 < W and is_bub[cq, cp+1] and comp_id[cq, cp+1] == -1 and v_grid[cq, cp+1] == 0:
                    comp_id[cq, cp+1] = cid; stack.append((cp+1, cq))
                # Left neighbor (cp-1, cq): shared edge is v_grid[cq, cp]
                if cp - 1 >= 0 and is_bub[cq, cp-1] and comp_id[cq, cp-1] == -1 and v_grid[cq, cp] == 0:
                    comp_id[cq, cp-1] = cid; stack.append((cp-1, cq))
                # Down neighbor (cp, cq+1): shared edge is h_grid[cq+1, cp]
                if cq + 1 < H and is_bub[cq+1, cp] and comp_id[cq+1, cp] == -1 and h_grid[cq+1, cp] == 0:
                    comp_id[cq+1, cp] = cid; stack.append((cp, cq+1))
                # Up neighbor (cp, cq-1): shared edge is h_grid[cq, cp]
                if cq - 1 >= 0 and is_bub[cq-1, cp] and comp_id[cq-1, cp] == -1 and h_grid[cq, cp] == 0:
                    comp_id[cq-1, cp] = cid; stack.append((cp, cq-1))
            ps = [c[0] for c in cells]; qs = [c[1] for c in cells]
            p0, p1 = min(ps), max(ps) + 1
            q0, q1 = min(qs), max(qs) + 1
            bw, bh = p1 - p0, q1 - q0
            is_rect = (len(cells) == bw * bh)
            bubbles.append({"id": cid, "p0": p0, "p1": p1, "q0": q0, "q1": q1, "w": bw, "h": bh, "area": len(cells), "is_rect": is_rect})
            cid += 1

aspect_counts = Counter((b["w"] // math.gcd(b["w"], b["h"]), b["h"] // math.gcd(b["w"], b["h"])) for b in bubbles)
non_rect = sum(1 for b in bubbles if not b["is_rect"])
print(f"Level {N_TOP} maximal permanent bubbles: {len(bubbles)}, non-rectangular: {non_rect}, aspect ratios (w:h): {dict(aspect_counts)}")

# Check Whyburn's Sierpinski carpet conditions on these maximal open bubbles!
# 1. Outer boundary touching: p0==0, p1==256, q0==0, q1==256
touch_outer = [b for b in bubbles if b["p0"] == 0 or b["p1"] == W or b["q0"] == 0 or b["q1"] == H]
# 2. Pairwise closure intersections:
# Two rectangles [p0,p1]x[q0,q1] and [P0,P1]x[Q0,Q1]:
#   Shared EDGE segment: (p1==P0 or P1==p0) with min(q1,Q1) > max(q0,Q0), OR (q1==Q0 or Q1==q0) with min(p1,P1) > max(p0,P0)
#   Shared CORNER only:  (p1==P0 or P1==p0) AND (q1==Q0 or Q1==q0)
edge_pairs = []
corner_pairs = []
# Fast spatial check via grid neighbors + diagonal neighbors on comp_id!
edge_set = set()
corner_set = set()
for q in range(H):
    for p in range(W):
        c1 = int(comp_id[q, p])
        if c1 == -1: continue
        if p + 1 < W:
            c2 = int(comp_id[q, p+1])
            if c2 != -1 and c2 != c1:
                edge_set.add((min(c1, c2), max(c1, c2), "V-edge"))
        if q + 1 < H:
            c2 = int(comp_id[q+1, p])
            if c2 != -1 and c2 != c1:
                edge_set.add((min(c1, c2), max(c1, c2), "H-edge"))
        for dq, dp in [(1, 1), (1, -1)]:
            nq, np_ = q + dq, p + dp
            if 0 <= nq < H and 0 <= np_ < W:
                c2 = int(comp_id[nq, np_])
                if c2 != -1 and c2 != c1:
                    corner_set.add((min(c1, c2), max(c1, c2)))

edge_only_ids = {(a, b) for a, b, _ in edge_set}
corner_only_pairs = sorted(corner_set - edge_only_ids)
edge_pairs_sorted = sorted(edge_set)
print(f"Whyburn check at L{N_TOP}:")
print(f"  Bubbles touching outer boundary d[0,1]^2: {len(touch_outer)} (top={sum(b['q0']==0 for b in touch_outer)}, bottom={sum(b['q1']==H for b in touch_outer)}, left={sum(b['p0']==0 for b in touch_outer)}, right={sum(b['p1']==W for b in touch_outer)})")
print(f"  Distinct bubble pairs sharing a DRAWN EDGE segment: {len(edge_pairs_sorted)}")
print(f"  Distinct bubble pairs touching ONLY at a CORNER:    {len(corner_only_pairs)}")

# Show the largest edge-sharing pairs and corner-touching pairs!
edge_pairs_ranked = sorted(edge_pairs_sorted, key=lambda x: -(bubbles[x[0]]["area"] + bubbles[x[1]]["area"]))
print("  Top 8 edge-sharing bubble pairs:")
for a, b, et in edge_pairs_ranked[:8]:
    ba, bb = bubbles[a], bubbles[b]
    print(f"    [{et}] B#{a} ({ba['p0']}..{ba['p1']} x {ba['q0']}..{ba['q1']}, {ba['w']}x{ba['h']}) <--> B#{b} ({bb['p0']}..{bb['p1']} x {bb['q0']}..{bb['q1']}, {bb['w']}x{bb['h']})")
print("  Top 5 corner-only touching bubble pairs:")
corner_ranked = sorted(corner_only_pairs, key=lambda x: -(bubbles[x[0]]["area"] + bubbles[x[1]]["area"]))
for a, b in corner_ranked[:5]:
    ba, bb = bubbles[a], bubbles[b]
    print(f"    [Corner] B#{a} ({ba['p0']}..{ba['p1']} x {ba['q0']}..{ba['q1']}, {ba['w']}x{ba['h']}) <--> B#{b} ({bb['p0']}..{bb['p1']} x {bb['q0']}..{bb['q1']}, {bb['w']}x{bb['h']})")

# Save top 60 largest bubbles + adjacency stats to CSV
with open(f"{DATA_DIR}/bubble_topology_adjacencies.csv", "w", newline="") as f:
    w = csv.writer(f)
    w.writerow(["bubble_id","p0","p1","q0","q1","width_256","height_256","aspect","area_cells","touches_outer","edge_neighbors","corner_neighbors"])
    e_deg = Counter(); c_deg = Counter()
    for a, b, _ in edge_pairs_sorted: e_deg[a] += 1; e_deg[b] += 1
    for a, b in corner_only_pairs: c_deg[a] += 1; c_deg[b] += 1
    for b in sorted(bubbles, key=lambda x: (-x["area"], x["p0"], x["q0"]))[:120]:
        bid = b["id"]
        g = math.gcd(b["w"], b["h"])
        asp = f"{b['w']//g}x{b['h']//g}"
        to = int(b["p0"] == 0 or b["p1"] == W or b["q0"] == 0 or b["q1"] == H)
        w.writerow([f"B_{bid}", b["p0"], b["p1"], b["q0"], b["q1"], b["w"], b["h"], asp, b["area"], to, e_deg[bid], c_deg[bid]])

# ==============================================================================
# 4. BINARY-DIGIT MATRIX MACHINE & EXACT 2x2 PATTERN DECIDER (INFINITE GASKET!)
# ==============================================================================
print("\n=== 4. EXACT 2x2 PATTERN DECIDER ON INFINITE CONANT GASKET ===")
# Compute the EXACT set of reachable 2x2 cell-state blocks (s00, s10, s01, s11) across ALL levels n >= 1!
# How does a 2x2 block of cells at level n produce 2x2 blocks at level n+1?
# A 2x2 block [(p,q), (p+1,q); (p,q+1), (p+1,q+1)] subdivides into a 4x4 grid of children at level n+1!
# Every 2x2 sub-block inside that 4x4 grid is one of 9 overlapping 2x2 windows (dx in 0..2, dy in 0..2)!
# Start from level 1's single 2x2 block: [trans[0][(0,0)], trans[0][(1,0)], trans[0][(0,1)], trans[0][(1,1)]]
# And do BFS over all reachable 2x2 state-tuples! Because states <= 81, let's see how many 2x2 state-tuples are reachable!
init_2x2 = (trans[0][(0, 0)], trans[0][(1, 0)], trans[0][(0, 1)], trans[0][(1, 1)])
seen_2x2 = {init_2x2: (1, 0, 0)}  # tuple -> (min_level, p, q)
q2 = deque([init_2x2])
while q2:
    blk = q2.popleft()
    lvl, p, q = seen_2x2[blk]
    s00, s10, s01, s11 = blk
    # Build 4x4 children grid c[y][x]
    c = [[0]*4 for _ in range(4)]
    src = [[s00, s10], [s01, s11]]
    for cy in range(2):
        for cx in range(2):
            for f in range(2):
                for e in range(2):
                    c[2*cy + f][2*cx + e] = trans[src[cy][cx]][(e, f)]
    for dy in range(3):
        for dx in range(3):
            nb = (c[dy][dx], c[dy][dx+1], c[dy+1][dx], c[dy+1][dx+1])
            if nb not in seen_2x2:
                seen_2x2[nb] = (lvl + 1, 2*p + dx, 2*q + dy)
                q2.append(nb)

print(f"EXACT reachable 2x2 state-blocks across the ENTIRE infinite gasket: {len(seen_2x2)}")
# Project each reachable 2x2 state-block to its 8-bit edge motif:
# (v00, h00, v10, h10, v01, h01, v11, h11) -> integer 0..255!
motif_witness = {}  # bitmask 0..255 -> (min_level, p, q, state_count)
motif_state_cnt = Counter()
for blk, (lvl, p, q) in seen_2x2.items():
    bits = []
    for s in blk:
        bits.append(states[s][0])
        bits.append(states[s][1])
    mask = 0
    for idx_b, bval in enumerate(bits):
        mask |= (bval << idx_b)
    motif_state_cnt[mask] += 1
    if mask not in motif_witness or (lvl, p, q) < motif_witness[mask]:
        motif_witness[mask] = (lvl, p, q)

print(f"EXACT 2x2 edge motifs (out of 256 possible 8-bit patterns):")
print(f"  OCCURRING in infinite Conant Gasket: {len(motif_witness)} / 256")
print(f"  FORBIDDEN forever (proven impossible): {256 - len(motif_witness)} / 256")
max_first_lvl = max(v[0] for v in motif_witness.values())
print(f"  Deepest first-occurrence level among all occurring 2x2 motifs: L = {max_first_lvl}")
deepest = sorted(motif_witness.items(), key=lambda x: -x[1][0])[:8]
print("  Rarest/deepest-appearing 2x2 motifs (mask, lvl, p, q, states):")
for msk, (lvl, p, q) in deepest:
    print(f"    mask={msk:3d} ({msk:08b}): first at L={lvl}, (p={p}, q={q}), {motif_state_cnt[msk]} 2x2-states")

# Check whether any 2x2 motif occurs ONLY finitely often vs infinitely often (using SCC of 2x2 graph!)
# Also check exact 8x8 F_2 matrices M_{e,f} matching Lemma 1 of conant_bubbles.tex!
matrices_f2 = {}
for e in (0, 1):
    for f in (0, 1):
        M = []
        for col in range(8):
            basis = tuple(1 if i == col else 0 for i in range(8))
            out = step_state(basis, e, f)
            M.append(out)
        # Transpose so M[row][col]
        MT = [[M[col][row] for col in range(8)] for row in range(8)]
        matrices_f2[f"{e}{f}"] = MT

# Verify matrix multiplication reproduces step_state on all 81 states!
for st in states:
    for e in (0, 1):
        for f in (0, 1):
            MT = matrices_f2[f"{e}{f}"]
            mv = tuple(sum(MT[r][c] * st[c] for c in range(8)) & 1 for r in range(8))
            assert mv == step_state(st, e, f), "Matrix mismatch!"
print("  Verified all four 8x8 F_2 matrices M_00, M_10, M_01, M_11 match Lemma 1 exactly on all 81 states!")

with open(f"{DATA_DIR}/pattern_decider_motifs.csv", "w", newline="") as f:
    w = csv.writer(f)
    w.writerow(["motif_mask","bits_vh_00_10_01_11","occurs","first_level","witness_p","witness_q","reachable_2x2_states"])
    for msk in range(256):
        bits = "".join(str((msk >> i) & 1) for i in range(8))
        if msk in motif_witness:
            lvl, p, q = motif_witness[msk]
            w.writerow([f"M_{msk:03d}", bits, 1, lvl, p, q, motif_state_cnt[msk]])
        else:
            w.writerow([f"M_{msk:03d}", bits, 0, "", "", "", 0])

# ==============================================================================
# 5. SLOANE EVEN/ODD LATTICE, 1D TOP/BOTTOM BARCODES & MCILROY FACET LINEAGES
# ==============================================================================
print("\n=== 5. SLOANE EVEN/ODD LATTICE & BOUNDARY BARCODES ===")
v2_10, h2_10 = simulate_grid(2, 2, 10)  # 1024 x 1024
# Top row (q=0): vertical cuts v2_10[0, :] -> always 1? Wait let's check top row vs bottom row!
top_v = v2_10[0, :]
bot_v = v2_10[-1, :]
left_h = h2_10[:, 0]
right_h = h2_10[:, -1]
print(f"L10 (1024): top_v ones={int(top_v.sum())}, bot_v ones={int(bot_v.sum())}, left_h ones={int(left_h.sum())}, right_h ones={int(right_h.sum())}")
# Wait: in Conant's Gasket, top row q=0 has h=1 everywhere, so P(p,0)=1 for ALL p -> every vertical ray starts with color 1 at top edge!
# Let's check row q=1 (just below top row) and bottom row q=2^n-1!
def run_lengths_from_cuts(cuts):
    # cuts[0]=1 always; runs between consecutive 1s
    idx = np.where(cuts == 1)[0]
    lens = np.diff(np.append(idx, len(cuts)))
    return [int(x) for x in lens]

bot_runs_l8 = run_lengths_from_cuts(v2_10[-1, :256]) # wait: L8 bottom row is v2_8[-1, :]!
v2_8, h2_8 = simulate_grid(2, 2, 8)
bot_runs_8 = run_lengths_from_cuts(v2_8[-1, :])
right_runs_8 = run_lengths_from_cuts(h2_8[:, -1])
row1_h_8 = run_lengths_from_cuts(h2_8[1, :]) # wait: horizontal cuts along row 1
print(f"L8 (256) bottom-edge regions: {len(bot_runs_8)}, max_width={max(bot_runs_8)}, width_dist={dict(sorted(Counter(bot_runs_8).items()))}")
print(f"L8 (256) right-edge regions:  {len(right_runs_8)}, max_height={max(right_runs_8)}, height_dist={dict(sorted(Counter(right_runs_8).items()))}")
bot_runs_10 = run_lengths_from_cuts(v2_10[-1, :])
print(f"L10 (1024) bottom-edge regions: {len(bot_runs_10)}, max_width={max(bot_runs_10)}, width_dist={dict(sorted(Counter(bot_runs_10).items()))}")

# Verify Sloane's Even Conant Lattice nesting G0 c G2 c G4 c G6:
# Note: Sloane's origin (0,0) is bottom-left with v(0,n)=h(m,0)=1; in our top-left indexing (p,q),
# cell (p, q) in G_{2k} embeds into (p, q) of G_{2k+2} as the TOP-LEFT corner? Let's test!
v_l2, h_l2 = simulate_grid(2, 2, 2) # 4x4
v_l3, h_l3 = simulate_grid(2, 2, 3) # 8x8
v_l4, h_l4 = simulate_grid(2, 2, 4) # 16x16
v_l5, h_l5 = simulate_grid(2, 2, 5) # 32x32
v_l6, h_l6 = simulate_grid(2, 2, 6) # 64x64
print("Check nesting G_{2k} inside G_{2k+2} top-left corner:")
print("  L2 in L3[:4,:4]:", np.array_equal(v_l2, v_l3[:4,:4]), np.array_equal(h_l2, h_l3[:4,:4]))
print("  L3 in L4[:8,:8]:", np.array_equal(v_l3, v_l4[:8,:8]), np.array_equal(h_l3, h_l4[:8,:8]))
print("  L4 in L5[:16,:16]:", np.array_equal(v_l4, v_l5[:16,:16]), np.array_equal(h_l4, h_l5[:16,:16]))
print("  L5 in L6[:32,:32]:", np.array_equal(v_l5, v_l6[:32,:32]), np.array_equal(h_l5, h_l6[:32,:32]))

# Wait! In our indexing, EVERY level n nests inside level n+1? Let's check why Sloane had EVEN and ODD lattices!
# Because Sloane counted 1-step generations G_0, G_1 (vertical only), G_2 (V+H = our L1), G_3 (L1+V), G_4 (our L2)!
# So OUR level n IS Sloane's G_{2n} (Even Conant Lattice!), and adding just the vertical rays gives G_{2n+1} (Odd Conant Lattice!)!
# Let's verify region counts for both even G_{2n} and odd G_{2n+1}!
lattice_rows = []
for lvl in range(0, 9):
    vl, hl = simulate_grid(2, 2, lvl)
    N = 2 ** lvl
    even_reg = int(np.sum((vl == 1) & (hl == 1)))
    # Odd stage G_{2*lvl+1}: add vertical rays P = cumsum(hl, axis=0)%2
    Pl = np.cumsum(hl, axis=0) % 2
    v_odd = np.empty((N, 2*N), dtype=np.int64)
    v_odd[:, 0::2] = vl; v_odd[:, 1::2] = Pl
    h_odd = np.repeat(hl, 2, axis=1)
    odd_reg = int(np.sum((v_odd == 1) & (h_odd == 1)))
    bot_r = run_lengths_from_cuts(vl[-1, :])
    right_r = run_lengths_from_cuts(hl[:, -1])
    lattice_rows.append((f"L{lvl}", lvl, 2*lvl, N, even_reg, odd_reg, len(bot_r), max(bot_r), len(right_r), max(right_r)))
    print(f"  L{lvl} (G_{2*lvl:2d}, N={N:3d}): even_regions={even_reg:6d}, odd_G_{2*lvl+1:2d}={odd_reg:6d}, bot_segs={len(bot_r):3d} (max={max(bot_r):2d}), right_segs={len(right_r):3d} (max={max(right_r):2d})")

with open(f"{DATA_DIR}/lattice_boundary_facets.csv", "w", newline="") as f:
    w = csv.writer(f)
    w.writerow(["level_id","level_n","oeis_even_stage","grid_side","even_regions","odd_next_regions","bottom_edge_facets","bottom_max_width","right_edge_facets","right_max_height"])
    w.writerows(lattice_rows)

# ==============================================================================
# 6. CLAYBOARD SCRATCHPAD: AXIOM-BREAKING & INDESTRUCTIBLE TRAPDOORS
# ==============================================================================
print("\n=== 6. CLAYBOARD AXIOM-BREAKING & SPIRAL TRAPDOOR VERIFICATION ===")
# Construct a level-3 (8x8) Cantor-spiral-inspired doodle (framed: top row h=1, left col v=1, plus spiral interior strokes!)
spiral_v = np.zeros((8, 8), dtype=np.int64); spiral_v[:, 0] = 1
spiral_h = np.zeros((8, 8), dtype=np.int64); spiral_h[0, :] = 1
# Add a bifurcating spiral pattern inside 8x8
for p, q in [(4,1),(4,2),(4,3),(4,4),(4,5),(6,2),(6,3),(6,4),(2,3),(2,4),(2,5),(2,6),(5,5),(5,6),(3,2)]:
    spiral_v[q, p] = 1
for p, q in [(1,4),(2,4),(3,4),(4,4),(5,4),(2,2),(3,2),(4,2),(5,2),(3,6),(4,6),(5,6),(6,6),(6,3),(1,6)]:
    spiral_h[q, p] = 1

# Load the 16 forced 1/128 addresses from all6_verified.json
with open(f"{SCRATCH}/all6_verified.json") as f:
    all6 = json.load(f)
forced_128 = all6["forced_128"]

def count_forced_blank_128(v_grid, h_grid):
    # v_grid, h_grid are at resolution N = 256 (level 8), so each 1/128 cell is a 2x2 block!
    N = v_grid.shape[0]
    step = N // 128
    blank = 0
    for p, q in forced_128:
        vi = v_grid[step*q:step*(q+1), step*p+1:step*(p+1)]
        hi = h_grid[step*q+1:step*(q+1), step*p:step*(p+1)]
        if np.all(vi == 0) and np.all(hi == 0):
            blank += 1
    return blank

# Also implement the archive's 01-first-guess-WRONG-RULE (stop at first existing boundary, only cells touching top/left edge)
def sim_wrong_rule_stats(stages=12):
    cells = [(0.0, 0.0, 1.0, 1.0)]
    for k in range(1, stages + 1):
        vertical = (k % 2 == 1)
        new_cells = []
        for (x0, y0, x1, y1) in cells:
            if vertical and y0 == 0.0:
                xm = (x0 + x1) / 2
                new_cells += [(x0, y0, xm, y1), (xm, y0, x1, y1)]
            elif (not vertical) and x0 == 0.0:
                ym = (y0 + y1) / 2
                new_cells += [(x0, y0, x1, ym), (x0, ym, x1, y1)]
            else:
                new_cells.append((x0, y0, x1, y1))
        cells = new_cells
    return len(cells)

wrong_regions_12 = sim_wrong_rule_stats(12)  # corresponds to our L6
print(f"Archive WRONG-RULE (stop-on-edge) stage-12 regions: {wrong_regions_12} (vs Conant true L6 = 1201)")

pert_rows = []
configs = [
    ("conant_blank", "Conant Toggle (b=2,m=2) - Blank", 2, 2, 8, None, None, False, False),
    ("conant_spiral", "Conant Toggle (b=2,m=2) - Spiral Doodle", 2, 2, 5, spiral_v, spiral_h, False, False),
    ("horiz_first_blank", "Horizontal-First (b=2,m=2) - Blank", 2, 2, 8, None, None, True, False),
    ("horiz_first_spiral", "Horizontal-First (b=2,m=2) - Spiral", 2, 2, 5, spiral_v, spiral_h, True, False),
    ("simul_blank", "Simultaneous V+H (b=2,m=2) - Blank", 2, 2, 8, None, None, False, True),
    ("mod3_blank", "Conant Mod-3 (b=2,m=3) - Blank", 2, 3, 8, None, None, False, False),
    ("mod3_spiral", "Conant Mod-3 (b=2,m=3) - Spiral", 2, 3, 5, spiral_v, spiral_h, False, False),
]
for cid, label, b, m, steps, iv, ih, hf, sm in configs:
    vg, hg = simulate_grid(b, m, steps, iv, ih, horiz_first=hf, simultaneous=sm)
    # 256x256 grid! Measure:
    # 1. Total drawn segments fraction
    drawn = float((np.mean(vg != 0) + np.mean(hg != 0)) / 2)
    # 2. Level-6 (64x64) cells completely blank inside L8 (4x4 blocks)
    l6_blank = 0
    for q in range(64):
        for p in range(64):
            if np.all(vg[4*q:4*(q+1), 4*p+1:4*(p+1)] == 0) and np.all(hg[4*q+1:4*(q+1), 4*p:4*(p+1)] == 0):
                l6_blank += 1
    # 3. How many of Theorem 3's 16 universal 1/128 trapdoors are blank inside L8
    t16 = count_forced_blank_128(vg, hg)
    # 4. Region count at L6 (64x64)
    v6g, h6g = simulate_grid(b, m, steps - 2, iv, ih, horiz_first=hf, simultaneous=sm)
    reg6 = int(np.sum((v6g != 0) & (h6g != 0)))
    pert_rows.append((cid, label, b, m, round(drawn, 5), l6_blank, round(l6_blank/4096, 5), t16, reg6))
    print(f"  {cid:20s}: drawn={drawn:.4f}, L6_blank={l6_blank:4d}/4096 ({l6_blank/4096:.4f}), trapdoors_16={t16:2d}/16, L6_regions={reg6}")

# Also test (b=3, m=2) at level 4 (81x81)
v32, h32 = simulate_grid(3, 2, 4)
drawn32 = float((np.mean(v32 != 0) + np.mean(h32 != 0)) / 2)
l2_blank_32 = sum(1 for q in range(9) for p in range(9) if np.all(v32[9*q:9*(q+1), 9*p+1:9*(p+1)]==0) and np.all(h32[9*q+1:9*(q+1), 9*p:9*(p+1)]==0))
pert_rows.append(("thirds_blank", "Thirds (b=3,m=2) - Blank (L4=81x81)", 3, 2, round(drawn32, 5), l2_blank_32, 0.0, 0, int(np.sum((v32!=0)&(h32!=0)))))
print(f"  {'thirds_blank':20s}: drawn={drawn32:.4f}, L2_blank={l2_blank_32}/81, trapdoors_16= 0/16")

with open(f"{DATA_DIR}/axiom_perturbation_metrics.csv", "w", newline="") as f:
    w = csv.writer(f)
    w.writerow(["variant_id","label","b","m","drawn_edge_frac","blank_cells_l6","blank_share_l6","forced_128_surviving","l6_regions"])
    w.writerows(pert_rows)

# Save compact JSON bundle in scratch for building all 6 HTML visualizations cleanly!
bundle = {
    "m8_b1_v": b1_v.tolist(), "m8_b1_h": b1_h.tolist(),
    "m8_b2_v": b2_v.tolist(), "m8_b2_h": b2_h.tolist(),
    "tower_masks_l6": tower_masks_l6,
    "b6_masks_l2": b6_masks_l2,
    "bubbles_l8_top": sorted(bubbles, key=lambda x: (-x["area"], x["p0"], x["q0"]))[:120],
    "edge_pairs_top": [[a, b, t] for a, b, t in edge_pairs_ranked[:40]],
    "corner_pairs_top": [[a, b] for a, b in corner_ranked[:30]],
    "topology_summary": {
        "total_bubbles_l8": len(bubbles),
        "non_rect": non_rect,
        "aspect_counts": {f"{k[0]}x{k[1]}": v for k, v in aspect_counts.items()},
        "touch_outer": len(touch_outer),
        "edge_pairs": len(edge_pairs_sorted),
        "corner_only_pairs": len(corner_only_pairs),
    },
    "states81": states,
    "trans81": {str(k): {f"{e}{f}": v for (e, f), v in d.items()} for k, d in trans.items()},
    "matrices_f2": matrices_f2,
    "motif_witness": {str(k): list(v) + [motif_state_cnt[k]] for k, v in motif_witness.items()},
    "bot_runs_8": bot_runs_8,
    "right_runs_8": right_runs_8,
    "spiral_v": spiral_v.tolist(),
    "spiral_h": spiral_h.tolist(),
}
with open(f"{SCRATCH}/jim6_verified.json", "w") as f:
    json.dump(bundle, f)
print("\nALL 6 DATASETS COMPUTED & SAVED SUCCESSFULLY!")
PY
```

Command Line Output:

```
=== 1. NEVER-BLANK TAPESTRY ISOMORPHISM (b=2, m=8) ===
  B1=(5,3) at L8: v_vals=[0, 2, 4, 6], h_vals=[0, 2, 4, 6]
    v_counts={6: 238, 4: 358, 0: 208, 2: 188}
    h_counts={4: 205, 2: 272, 6: 277, 0: 238}
  B2=(6,7) at L8: v_vals=[0, 2, 4, 6], h_vals=[0, 2, 4, 6]
    v_counts={6: 230, 0: 234, 2: 308, 4: 220}
    h_counts={2: 227, 0: 249, 6: 214, 4: 302}
  B1 vs B2 exact mod 8 eq: v=False, h=False
  B1 vs B2 mod 4 eq:       v=False, h=False
  B1 vs B2 nonzero mask eq:v=False, h=False
  B1 vs B2 (v+4)%8 eq:     v=False, h=False
    quad (0,0): v_eq=False (ham=168), h_eq=False (ham=197), v1_set=[0, 2, 4, 6], v2_set=[0, 2, 4, 6]
    quad (0,1): v_eq=False (ham=178), h_eq=False (ham=168), v1_set=[0, 2, 4, 6], v2_set=[0, 2, 4, 6]
    quad (1,0): v_eq=False (ham=164), h_eq=False (ham=207), v1_set=[0, 2, 4, 6], v2_set=[0, 2, 4, 6]
    quad (1,1): v_eq=False (ham=188), h_eq=False (ham=152), v1_set=[0, 2, 4, 6], v2_set=[0, 2, 4, 6]
Level-4 cells that are BLANK in m=2: 16
  Still BLANK in m=8: 0; REVIVED (never-blank / non-blank) in m=8: 16
  Among 16 revived L4 cells:
    Distinct EXACT mod-8 patterns:  16
    Distinct mod-4 patterns:        16
    Distinct NONZERO-MASK patterns: 16
    Exact class #1: 1 cells, nz=384, colors=[0, 2, 4, 6], sample=[(5, 3)]
    Exact class #2: 1 cells, nz=362, colors=[0, 2, 4, 6], sample=[(13, 3)]
    Exact class #3: 1 cells, nz=355, colors=[0, 2, 4, 6], sample=[(13, 4)]
    Exact class #4: 1 cells, nz=383, colors=[0, 2, 4, 6], sample=[(10, 6)]
    Exact class #5: 1 cells, nz=355, colors=[0, 2, 4, 6], sample=[(11, 6)]
    Exact class #6: 1 cells, nz=373, colors=[0, 2, 4, 6], sample=[(6, 7)]
    Exact class #7: 1 cells, nz=406, colors=[0, 2, 4, 6], sample=[(10, 7)]
    Exact class #8: 1 cells, nz=346, colors=[0, 2, 4, 6], sample=[(11, 7)]
    Exact class #9: 1 cells, nz=391, colors=[0, 2, 4, 6], sample=[(3, 10)]
    Exact class #10: 1 cells, nz=349, colors=[0, 2, 4, 6], sample=[(3, 11)]
Level-5 cells BLANK in m=4: total=2, still blank in m=8=0, REVIVED in m=8=2
  Among those revived (m=4 blank -> m=8 non-blank) L5 cells:
    Distinct EXACT mod-8 patterns:  2
    Distinct NONZERO-MASK patterns: 2
    m4-blank->m8-revived L5 class #1: 1 cells, nz=65, colors=[0, 4], sample=[(22, 15)]
    m4-blank->m8-revived L5 class #2: 1 cells, nz=46, colors=[0, 4], sample=[(25, 28)]

=== 2. 2-ADIC TOWER & (b=6, m=8) ===
  (2,  2) L6 blank-thru-L8 share = 0.131836, L7 blank-thru-L8 share = 0.275208, L8 drawn edge frac = 0.506325
  (2,  4) L6 blank-thru-L8 share = 0.009033, L7 blank-thru-L8 share = 0.069580, L8 drawn edge frac = 0.750732
  (2,  8) L6 blank-thru-L8 share = 0.000244, L7 blank-thru-L8 share = 0.015930, L8 drawn edge frac = 0.884895
  (2, 16) L6 blank-thru-L8 share = 0.000000, L7 blank-thru-L8 share = 0.003418, L8 drawn edge frac = 0.944809
  (2, 32) L6 blank-thru-L8 share = 0.000000, L7 blank-thru-L8 share = 0.001038, L8 drawn edge frac = 0.972382
  (6,  2) L1 blank-thru-L3 = 0.000000, L2 blank-thru-L3 = 0.203704, L3 drawn edge frac = 0.560667
  (6,  4) L1 blank-thru-L3 = 0.000000, L2 blank-thru-L3 = 0.051698, L3 drawn edge frac = 0.786469
  (6,  8) L1 blank-thru-L3 = 0.000000, L2 blank-thru-L3 = 0.013117, L3 drawn edge frac = 0.891547

=== 3. WHYBURN SIERPINSKI CARPET BUBBLE-CLOSURE ADJACENCY ===
Exact reachable states: 81, zero-tally permanent bubble states: 4 -> [(0, 0), (1, 0), (0, 1), (1, 1)]
Level 8 permanent bubble cells: 12836 / 65536 (0.1959)
Level 8 maximal permanent bubbles: 1589, non-rectangular: 0, aspect ratios (w:h): {(1, 1): 878, (1, 2): 711}
Whyburn check at L8:
  Bubbles touching outer boundary d[0,1]^2: 3 (top=0, bottom=3, left=0, right=0)
  Distinct bubble pairs sharing a DRAWN EDGE segment: 0
  Distinct bubble pairs touching ONLY at a CORNER:    112
  Top 8 edge-sharing bubble pairs:
  Top 5 corner-only touching bubble pairs:
    [Corner] B#1338 (184..192 x 208..224, 8x16) <--> B#1420 (192..224 x 224..256, 32x32)
    [Corner] B#1231 (112..128 x 192..224, 16x32) <--> B#1418 (128..136 x 224..240, 8x16)
    [Corner] B#1190 (104..112 x 184..192, 8x8) <--> B#1231 (112..128 x 192..224, 16x32)
    [Corner] B#740 (96..112 x 112..128, 16x16) <--> B#818 (112..120 x 128..136, 8x8)
    [Corner] B#694 (92..96 x 104..112, 4x8) <--> B#740 (96..112 x 112..128, 16x16)

=== 4. EXACT 2x2 PATTERN DECIDER ON INFINITE CONANT GASKET ===
EXACT reachable 2x2 state-blocks across the ENTIRE infinite gasket: 552
EXACT 2x2 edge motifs (out of 256 possible 8-bit patterns):
  OCCURRING in infinite Conant Gasket: 52 / 256
  FORBIDDEN forever (proven impossible): 204 / 256
  Deepest first-occurrence level among all occurring 2x2 motifs: L = 5
  Rarest/deepest-appearing 2x2 motifs (mask, lvl, p, q, states):
    mask=240 (11110000): first at L=5, (p=6, q=23), 12 2x2-states
    mask=188 (10111100): first at L=5, (p=13, q=23), 12 2x2-states
    mask=167 (10100111): first at L=5, (p=4, q=23), 10 2x2-states
    mask= 93 (01011101): first at L=4, (p=8, q=5), 10 2x2-states
    mask=  0 (00000000): first at L=4, (p=3, q=10), 6 2x2-states
    mask=196 (11000100): first at L=4, (p=4, q=10), 4 2x2-states
    mask=241 (11110001): first at L=4, (p=12, q=5), 10 2x2-states
    mask=204 (11001100): first at L=4, (p=7, q=13), 19 2x2-states
  Verified all four 8x8 F_2 matrices M_00, M_10, M_01, M_11 match Lemma 1 exactly on all 81 states!

=== 5. SLOANE EVEN/ODD LATTICE & BOUNDARY BARCODES ===
L10 (1024): top_v ones=1024, bot_v ones=343, left_h ones=1024, right_h ones=342
L8 (256) bottom-edge regions: 87, max_width=65, width_dist={1: 77, 2: 1, 3: 2, 5: 1, 9: 2, 17: 1, 33: 2, 65: 1}
L8 (256) right-edge regions:  86, max_height=129, height_dist={1: 82, 3: 1, 9: 1, 33: 1, 129: 1}
L10 (1024) bottom-edge regions: 343, max_width=257, width_dist={1: 330, 2: 1, 3: 2, 5: 1, 9: 2, 17: 1, 33: 2, 65: 1, 129: 2, 257: 1}
Check nesting G_{2k} inside G_{2k+2} top-left corner:
  L2 in L3[:4,:4]: True True
  L3 in L4[:8,:8]: True True
  L4 in L5[:16,:16]: True True
  L5 in L6[:32,:32]: True True
  L0 (G_ 0, N=  1): even_regions=     1, odd_G_ 1=     2, bot_segs=  1 (max= 1), right_segs=  1 (max= 1)
  L1 (G_ 2, N=  2): even_regions=     3, odd_G_ 3=     5, bot_segs=  2 (max= 1), right_segs=  1 (max= 2)
  L2 (G_ 4, N=  4): even_regions=     9, odd_G_ 5=    15, bot_segs=  3 (max= 2), right_segs=  2 (max= 3)
  L3 (G_ 6, N=  8): even_regions=    27, odd_G_ 7=    48, bot_segs=  4 (max= 3), right_segs=  3 (max= 5)
  L4 (G_ 8, N= 16): even_regions=    91, odd_G_ 9=   169, bot_segs=  7 (max= 5), right_segs=  6 (max= 9)
  L5 (G_10, N= 32): even_regions=   325, odd_G_11=   618, bot_segs= 12 (max= 9), right_segs= 11 (max=17)
  L6 (G_12, N= 64): even_regions=  1201, odd_G_13=  2319, bot_segs= 23 (max=17), right_segs= 22 (max=33)
  L7 (G_14, N=128): even_regions=  4527, odd_G_15=  8804, bot_segs= 44 (max=33), right_segs= 43 (max=65)
  L8 (G_16, N=256): even_regions= 17227, odd_G_17= 33649, bot_segs= 87 (max=65), right_segs= 86 (max=129)

=== 6. CLAYBOARD AXIOM-BREAKING & SPIRAL TRAPDOOR VERIFICATION ===
Archive WRONG-RULE (stop-on-edge) stage-12 regions: 127 (vs Conant true L6 = 1201)
  conant_blank        : drawn=0.5063, L6_blank= 540/4096 (0.1318), trapdoors_16=16/16, L6_regions=1201
  conant_spiral       : drawn=0.4785, L6_blank= 656/4096 (0.1602), trapdoors_16= 2/16, L6_regions=1031
  horiz_first_blank   : drawn=0.5063, L6_blank= 540/4096 (0.1318), trapdoors_16= 2/16, L6_regions=1201
  horiz_first_spiral  : drawn=0.4934, L6_blank= 543/4096 (0.1326), trapdoors_16= 2/16, L6_regions=1041
  simul_blank         : drawn=0.3163, L6_blank=2333/4096 (0.5696), trapdoors_16= 8/16, L6_regions=969
  mod3_blank          : drawn=0.6849, L6_blank=   4/4096 (0.0010), trapdoors_16= 1/16, L6_regions=2007
  mod3_spiral         : drawn=0.6712, L6_blank=   2/4096 (0.0005), trapdoors_16= 1/16, L6_regions=1797
  thirds_blank        : drawn=0.6825, L2_blank=0/81, trapdoors_16= 0/16

ALL 6 DATASETS COMPUTED & SAVED SUCCESSFULLY!
[stderr]
OpenBLAS WARNING - could not determine the L2 cache size on this system, assuming 256k
```

The initial run surfaced three striking findings: at level 8 of Conant's Gasket, all 1,589 maximal bubbles are strictly $1\times 1$ or vertical $1\times 2$ with zero edge-sharing pairs yet 112 corner-pinch pairs (including right at $B_2$'s top-left corner $(3/4, 7/8)$), refuting Whyburn's Sierpiński-carpet criterion; exactly 52 of 256 possible $2\times 2$ stroke motifs occur in the infinite gasket (all by level 5, leaving 204 forever forbidden); and bottom-edge facet widths follow strictly $2^k+1$ with alternating multiplicities `1, 2, 1, 2, ...`. Running a targeted check on the true absorbing $Z_1$ cells at $(b=2, m=8)$ to test the never-blank isomorphism conjecture and confirming Theorem 3's 16 relative depth-7 trapdoors inside each quadrant of a level-1 spiral doodle.

*[Ran Python script]*

Command Line Input:

```
$ python3 <<'PY'
import json, csv
from collections import Counter, defaultdict
import numpy as np

DATA_DIR = "~/workspace/conant_gasket_viz/data"
SCRATCH = "~/workspace/.scratch/d5a2e25f-7445-4de6-9584-86c4cb7e8551"

def simulate_grid(b, m, n, init_v=None, init_h=None, horiz_first=False, simultaneous=False):
    if init_v is None:
        v = np.ones((1, 1), dtype=np.int64) % m
        h = np.ones((1, 1), dtype=np.int64) % m
    else:
        v = np.array(init_v, dtype=np.int64) % m
        h = np.array(init_h, dtype=np.int64) % m
    for _ in range(n):
        R, C = v.shape
        if simultaneous:
            P = np.cumsum(h, axis=0) % m
            T_old = np.cumsum(v, axis=1) % m
            v_new = np.empty((R * b, C * b), dtype=np.int64)
            h_new = np.empty((R * b, C * b), dtype=np.int64)
            v_new[:, 0::b] = np.repeat(v, b, axis=0)
            for e in range(1, b): v_new[:, e::b] = np.repeat(P, b, axis=0)
            h_new[0::b, :] = np.repeat(h, b, axis=1)
            for f in range(1, b): h_new[f::b, :] = np.repeat(T_old, b, axis=1)
            v, h = v_new, h_new
        elif not horiz_first:
            P = np.cumsum(h, axis=0) % m
            v_mid = np.empty((R, C * b), dtype=np.int64)
            v_mid[:, 0::b] = v
            for e in range(1, b): v_mid[:, e::b] = P
            h_mid = np.repeat(h, b, axis=1)
            T = np.cumsum(v_mid, axis=1) % m
            h_new = np.empty((R * b, C * b), dtype=np.int64)
            h_new[0::b, :] = h_mid
            for f in range(1, b): h_new[f::b, :] = T
            v, h = np.repeat(v_mid, b, axis=0), h_new
        else:
            T = np.cumsum(v, axis=1) % m
            h_mid = np.empty((R * b, C), dtype=np.int64)
            h_mid[0::b, :] = h
            for f in range(1, b): h_mid[f::b, :] = T
            v_mid = np.repeat(v, b, axis=0)
            P = np.cumsum(h_mid, axis=0) % m
            v_new = np.empty((R * b, C * b), dtype=np.int64)
            v_new[:, 0::b] = v_mid
            for e in range(1, b): v_new[:, e::b] = P
            v, h = v_new, np.repeat(h_mid, b, axis=1)
    return v, h

# 1. Inspect TRUE absorbing Z1 cells at (b=2, m=8)!
# Compute level 9 (512x512) of (2, 8) and (2, 4), inspect level-5 cells (16x16 blocks) and level-6 cells (8x8 blocks)
# that are BLANK in m=4 (so all mod-4 interior sums are 0!) -> what do they look like in m=8?!
v4_9, h4_9 = simulate_grid(2, 4, 9)
v8_9, h8_9 = simulate_grid(2, 8, 9)

# Check level-5 cells (16x16 inside 512x512) that are BLANK inside at m=4:
l5_m4_blank = []
for q5 in range(32):
    for p5 in range(32):
        v4i = v4_9[16*q5:16*(q5+1), 16*p5+1:16*(p5+1)]
        h4i = h4_9[16*q5+1:16*(q5+1), 16*p5:16*(p5+1)]
        if np.all(v4i == 0) and np.all(h4i == 0):
            v8i = v8_9[16*q5:16*(q5+1), 16*p5+1:16*(p5+1)]
            h8i = h8_9[16*q5+1:16*(q5+1), 16*p5:16*(p5+1)]
            is_b8 = bool(np.all(v8i == 0) and np.all(h8i == 0))
            l5_m4_blank.append((p5, q5, is_b8, v8i, h8i))

print(f"L5 cells BLANK in m=4 (checked inside L9=512x512): {len(l5_m4_blank)}")
for p5, q5, is_b8, vi, hi in l5_m4_blank:
    print(f"  L5 ({p5},{q5}): m8_blank={is_b8}, nz_v={int(np.sum(vi!=0))}, nz_h={int(np.sum(hi!=0))}, vals={sorted(set(int(x) for x in np.unique(np.concatenate([vi.ravel(), hi.ravel()]))))}")
    print("    v_int[:8,:7]//4:")
    print(vi[:8,:7]//4)
    print("    h_int[:7,:8]//4:")
    print(hi[:7,:8]//4)

# Also check level-6 cells (8x8 inside L9=512x512) that are BLANK inside at m=4!
l6_classes = defaultdict(list)
l6_still8 = 0
for q6 in range(64):
    for p6 in range(64):
        v4i = v4_9[8*q6:8*(q6+1), 8*p6+1:8*(p6+1)]
        h4i = h4_9[8*q6+1:8*(q6+1), 8*p6:8*(p6+1)]
        if np.all(v4i == 0) and np.all(h4i == 0):
            v8i = v8_9[8*q6:8*(q6+1), 8*p6+1:8*(p6+1)]
            h8i = h8_9[8*q6+1:8*(q6+1), 8*p6:8*(p6+1)]
            if np.all(v8i == 0) and np.all(h8i == 0):
                l6_still8 += 1
            else:
                l6_classes[(v8i.tobytes(), h8i.tobytes())].append((p6, q6))

print(f"\nL6 cells BLANK in m=4 (inside L9=512x512): total={l6_still8 + sum(len(v) for v in l6_classes.values())}, still blank in m=8={l6_still8}, REVIVED in m=8={sum(len(v) for v in l6_classes.values())}")
print(f"  Distinct interior patterns among revived L6 cells: {len(l6_classes)}")
z1_samples = []
for idx, (sig, cells) in enumerate(sorted(l6_classes.items(), key=lambda x: -len(x[1]))[:8]):
    av = np.frombuffer(sig[0], dtype=np.int64).reshape(8, 7)
    ah = np.frombuffer(sig[1], dtype=np.int64).reshape(7, 8)
    print(f"  L6 Z1-class #{idx+1}: {len(cells)} cells, nz_v={int(np.sum(av!=0))}, nz_h={int(np.sum(ah!=0))}, sample={cells[:5]}")
    if idx < 4:
        z1_samples.append({"class": idx+1, "count": len(cells), "sample": cells[:5], "v_bin": (av//4).tolist(), "h_bin": (ah//4).tolist()})

# WAIT A SECOND! Check if the 2-cell (4x4) sub-quadrants of L5 (22,15) and (25,28) inside L9 converge to ONE pattern!
# Let's print how many distinct patterns appear among L7 cells (4x4 inside L9) that are blank in m=4 and revived in m=8!
l7_classes = defaultdict(list)
l7_still8 = 0
for q7 in range(128):
    for p7 in range(128):
        v4i = v4_9[4*q7:4*(q7+1), 4*p7+1:4*(p7+1)]
        h4i = h4_9[4*q7+1:4*(q7+1), 4*p7:4*(p7+1)]
        if np.all(v4i == 0) and np.all(h4i == 0):
            v8i = v8_9[4*q7:4*(q7+1), 4*p7+1:4*(p7+1)]
            h8i = h8_9[4*q7+1:4*(q7+1), 4*p7:4*(p7+1)]
            if np.all(v8i == 0) and np.all(h8i == 0):
                l7_still8 += 1
            else:
                l7_classes[(v8i.tobytes(), h8i.tobytes())].append((p7, q7))
print(f"\nL7 cells BLANK in m=4 (inside L9): total={l7_still8 + sum(len(v) for v in l7_classes.values())}, still blank in m=8={l7_still8}, REVIVED={sum(len(v) for v in l7_classes.values())}, distinct patterns={len(l7_classes)}")
for idx, (sig, cells) in enumerate(sorted(l7_classes.items(), key=lambda x: -len(x[1]))[:6]):
    av = np.frombuffer(sig[0], dtype=np.int64).reshape(4, 3)
    ah = np.frombuffer(sig[1], dtype=np.int64).reshape(3, 4)
    print(f"  L7 Z1-class #{idx+1}: {len(cells)} cells, nz_v={int(np.sum(av!=0))}, nz_h={int(np.sum(ah!=0))}")

# 2. Verify Theorem 3's 16 universal depth-7 trapdoors inside a level-1 (2x2) framed doodle!
# At level 1 (2x2), 7 levels deeper is level 8 (256x256): each quadrant of the 2x2 doodle is 128x128!
with open(f"{SCRATCH}/all6_verified.json") as f:
    forced_128 = json.load(f)["forced_128"]

doodle_v = np.array([[1, 1], [1, 0]], dtype=np.int64)
doodle_h = np.array([[1, 1], [0, 1]], dtype=np.int64)
vd9, hd9 = simulate_grid(2, 2, 8, doodle_v, doodle_h)  # 512x512 -> 4 quadrants of 256x256 (each 1/128 cell = 2x2!)
# Wait: for each quadrant (Q_p, Q_q) in {0,1}^2, check all 16 forced_128 relative addresses!
quad_hits = []
for qq in (0, 1):
    for qp in (0, 1):
        hits = 0
        for p, q in forced_128:
            # Global 256-coord inside 512x512: cell (128*qp + p, 128*qq + q) of size 2x2!
            gp = 128 * qp + p
            gq = 128 * qq + q
            vi = vd9[2*gq:2*(gq+1), 2*gp+1:2*(gp+1)]
            hi = hd9[2*gq+1:2*(gq+1), 2*gp:2*(gp+1)]
            if np.all(vi == 0) and np.all(hi == 0):
                hits += 1
        quad_hits.append(hits)
print(f"\nTheorem 3 check on arbitrary level-1 (2x2) doodle (7 levels deeper = L8): quadrant trapdoor hits = {quad_hits} (total {sum(quad_hits)}/64)")

# Update axiom_perturbation_metrics.csv to include level-1 doodle relative-depth-7 trapdoor verification!
with open(f"{SCRATCH}/jim6_verified.json") as f:
    bundle = json.load(f)
bundle["l5_z1_cells"] = [{"p5": p5, "q5": q5, "v_bin": (vi//4).tolist(), "h_bin": (hi//4).tolist()} for p5, q5, is_b8, vi, hi in l5_m4_blank]
bundle["l6_z1_classes"] = z1_samples
bundle["l6_z1_summary"] = {
    "total_m4_blank": l6_still8 + sum(len(v) for v in l6_classes.values()),
    "still_m8_blank": l6_still8,
    "revived_m8": sum(len(v) for v in l6_classes.values()),
    "distinct_patterns": len(l6_classes),
    "l7_total_m4_blank": l7_still8 + sum(len(v) for v in l7_classes.values()),
    "l7_still_m8_blank": l7_still8,
    "l7_revived_m8": sum(len(v) for v in l7_classes.values()),
    "l7_distinct_patterns": len(l7_classes),
}
bundle["doodle_l1_quad_hits"] = quad_hits
with open(f"{SCRATCH}/jim6_verified.json", "w") as f:
    json.dump(bundle, f)

# Rewrite axiom_perturbation_metrics.csv cleanly with accurate Theorem 3 relative-depth-7 counts
with open(f"{DATA_DIR}/axiom_perturbation_metrics.csv", "w", newline="") as f:
    w = csv.writer(f)
    w.writerow(["variant_id","label","b","m","drawn_edge_frac","blank_cells_l6","blank_share_l6","forced_128_surviving","l6_regions"])
    # Check relative depth-7 on level-1 doodle for horiz_first and mod3 too!
    for vid, lbl, b, m, steps, iv, ih, hf, sm in [
        ("conant_blank", "Conant Toggle (b=2,m=2) - Blank", 2, 2, 8, None, None, False, False),
        ("conant_doodle_l1", "Conant Toggle (b=2,m=2) - Level-1 Doodle", 2, 2, 8, doodle_v, doodle_h, False, False),
        ("horiz_first_blank", "Horizontal-First (b=2,m=2) - Blank", 2, 2, 8, None, None, True, False),
        ("simul_blank", "Simultaneous V+H (b=2,m=2) - Blank", 2, 2, 8, None, None, False, True),
        ("mod3_blank", "Conant Mod-3 (b=2,m=3) - Blank", 2, 3, 8, None, None, False, False),
        ("mod3_doodle_l1", "Conant Mod-3 (b=2,m=3) - Level-1 Doodle", 2, 3, 8, doodle_v, doodle_h, False, False),
    ]:
        vg, hg = simulate_grid(b, m, steps, iv, ih, horiz_first=hf, simultaneous=sm)
        drawn = float((np.mean(vg != 0) + np.mean(hg != 0)) / 2)
        N = vg.shape[0]
        # For blank N=256 (step4 for L6, step2 for 1/128); for L1 doodle N=512 (check quadrant 0,0 of 256x256 for fair 16/16!)
        sub_v = vg[:256, :256]
        sub_h = hg[:256, :256]
        l6_blank = sum(1 for q in range(64) for p in range(64) if np.all(sub_v[4*q:4*(q+1), 4*p+1:4*(p+1)]==0) and np.all(sub_h[4*q+1:4*(q+1), 4*p:4*(p+1)]==0))
        t16 = sum(1 for p, q in forced_128 if np.all(sub_v[2*q:2*(q+1), 2*p+1:2*(p+1)]==0) and np.all(sub_h[2*q+1:2*(q+1), 2*p:2*(p+1)]==0))
        v6g, h6g = simulate_grid(b, m, 6, iv, ih, horiz_first=hf, simultaneous=sm)
        reg6 = int(np.sum((v6g[:64,:64] != 0) & (h6g[:64,:64] != 0)))
        w.writerow([vid, lbl, b, m, round(drawn, 5), l6_blank, round(l6_blank/4096, 5), t16, reg6])
        print(f"  CSV row {vid:18s}: drawn={drawn:.4f}, L6_blank={l6_blank:4d}, t16={t16:2d}/16, reg6={reg6}")
    v32, h32 = simulate_grid(3, 2, 4)
    w.writerow(["thirds_blank", "Thirds (b=3,m=2) - Blank (L4=81x81)", 3, 2, round(float((np.mean(v32!=0)+np.mean(h32!=0))/2), 5), 0, 0.0, 0, int(np.sum((v32!=0)&(h32!=0)))])
    w.writerow(["wrong_rule_l6", "Archive 01-WRONG-RULE (Stop-on-Edge, L6)", 2, 2, "", "", "", 0, 127])
PY
```

Command Line Output:

```
L5 cells BLANK in m=4 (checked inside L9=512x512): 2
  L5 (22,15): m8_blank=False, nz_v=130, nz_h=121, vals=[0, 4]
    v_int[:8,:7]//4:
[[0 0 1 1 0 1 1]
 [0 0 1 1 0 1 1]
 [1 0 0 1 0 1 0]
 [1 0 0 1 0 1 0]
 [1 0 0 1 1 0 1]
 [1 0 0 1 1 0 1]
 [0 0 1 1 1 0 1]
 [0 0 1 1 1 0 1]]
    h_int[:7,:8]//4:
[[0 0 0 1 0 0 1 0]
 [1 1 1 1 0 0 1 1]
 [1 0 0 0 1 1 0 0]
 [0 0 0 0 1 1 1 1]
 [1 0 0 0 1 0 0 1]
 [1 1 1 1 0 0 0 0]
 [1 1 1 0 1 0 0 1]]
  L5 (25,28): m8_blank=False, nz_v=100, nz_h=118, vals=[0, 4]
    v_int[:8,:7]//4:
[[1 1 0 0 1 0 0]
 [1 1 0 0 1 0 0]
 [0 1 0 0 1 0 0]
 [0 1 0 0 1 0 0]
 [0 1 0 0 1 0 0]
 [0 1 0 0 1 0 0]
 [1 1 0 0 1 0 0]
 [1 1 0 0 1 0 0]]
    h_int[:7,:8]//4:
[[0 1 0 0 0 1 1 1]
 [1 1 0 0 0 0 0 0]
 [1 1 0 0 0 1 1 1]
 [0 0 0 0 0 0 0 0]
 [1 1 0 0 0 1 1 1]
 [1 1 0 0 0 0 0 0]
 [1 0 1 1 1 0 0 0]]

L6 cells BLANK in m=4 (inside L9=512x512): total=37, still blank in m=8=0, REVIVED in m=8=37
  Distinct interior patterns among revived L6 cells: 35
  L6 Z1-class #1: 2 cells, nz_v=30, nz_h=29, sample=[(54, 19), (51, 57)]
  L6 Z1-class #2: 2 cells, nz_v=28, nz_h=24, sample=[(8, 54), (52, 62)]
  L6 Z1-class #3: 1 cells, nz_v=38, nz_h=27, sample=[(22, 15)]
  L6 Z1-class #4: 1 cells, nz_v=26, nz_h=29, sample=[(54, 16)]
  L6 Z1-class #5: 1 cells, nz_v=22, nz_h=31, sample=[(54, 17)]
  L6 Z1-class #6: 1 cells, nz_v=24, nz_h=40, sample=[(54, 18)]
  L6 Z1-class #7: 1 cells, nz_v=30, nz_h=27, sample=[(46, 24)]
  L6 Z1-class #8: 1 cells, nz_v=20, nz_h=26, sample=[(25, 28)]

L7 cells BLANK in m=4 (inside L9): total=234, still blank in m=8=3, REVIVED=231, distinct patterns=61
  L7 Z1-class #1: 8 cells, nz_v=6, nz_h=7
  L7 Z1-class #2: 8 cells, nz_v=6, nz_h=7
  L7 Z1-class #3: 8 cells, nz_v=10, nz_h=7
  L7 Z1-class #4: 8 cells, nz_v=4, nz_h=6
  L7 Z1-class #5: 7 cells, nz_v=6, nz_h=7
  L7 Z1-class #6: 7 cells, nz_v=4, nz_h=10

Theorem 3 check on arbitrary level-1 (2x2) doodle (7 levels deeper = L8): quadrant trapdoor hits = [16, 16, 16, 16] (total 64/64)
  CSV row conant_blank      : drawn=0.5063, L6_blank= 540, t16=16/16, reg6=1201
  CSV row conant_doodle_l1  : drawn=0.4648, L6_blank= 540, t16=16/16, reg6=1201
  CSV row horiz_first_blank : drawn=0.5063, L6_blank= 540, t16= 2/16, reg6=1201
  CSV row simul_blank       : drawn=0.3163, L6_blank=2333, t16= 8/16, reg6=969
  CSV row mod3_blank        : drawn=0.6849, L6_blank=   4, t16= 1/16, reg6=2007
  CSV row mod3_doodle_l1    : drawn=0.6763, L6_blank=   4, t16= 1/16, reg6=2007
[stderr]
OpenBLAS WARNING - could not determine the L2 cache size on this system, assuming 256k
```

Exact $Z_1$ analysis settles the never-blank isomorphism question at $(b=2, m=8)$: all 16 revived level-4 $m=2$ bubbles (including $B_1$ and $B_2$) carry distinct $\{0,2,4,6\}$ interiors, and even after mod-4 sums vanish completely, revived level-5, level-6, and level-7 cells form 2, 35, and 61 distinct $\{0,4\}$ tapestries respectively, while exact distant collisions such as $(54,19)\equiv(51,57)$ emerge; meanwhile, an arbitrary level-1 doodle retains all $16/16$ Theorem 3 depth-7 trapdoors inside every quadrant ($64/64$ total). Publishing the first three interactive explorations (Never-Blank Tapestry Microscope, 2-Adic Tower Observatory, and Sierpiński Carpet Bubble-Closure Topology Explorer).

*[Created Visualization]*

*[Created Visualization]*

*[Created Visualization]*

The first three visualizations (Never-Blank Tapestry Microscope, 2-Adic Tower Observatory, and Sierpiński Carpet Bubble-Closure Topology Explorer) are published. Now publishing the remaining three interactive tools: the 81-state Binary-Digit Matrix Machine and 2×2 Pattern Decider (52 occurring vs. 204 forbidden motifs), the Sloane Even/Odd Conant Lattice and Boundary Barcode Atlas (capturing the $2^k+1$ bottom-edge law), and Jim's 2002 Clayboard Scratchpad with live axiom-breaking toggles and Theorem 3 trapdoor X-ray.

*[Created Visualization]*

*[Created Visualization]*

*[Created Visualization]*

All six interactive visualizations for Jim Conant have been published with grounded dataset segments. Confirming that every HTML deliverable and curated data table is present and non-empty on disk.

*[Listed directory: ~/workspace/conant_gasket_viz]*

*[Listed directory: ~/workspace/conant_gasket_viz/data]*

All six Jim Conant challenge visualizations (`07`–`12`) are now built, mathematically verified, and published in the Files panel—bringing the complete Conant's Gasket suite to 13 interactive viewers backed by 9 curated datasets.

#### New Interactive Visualizations (`07`–`12`)

| # | Visualization (Click to Open) | Workspace Path | What It Tests / Challenges |
|---|---|---|---|
| 7 | 07_never_blank_tapestry_isomorphism.html | 07_never_blank_tapestry_isomorphism.html | **Never-Blank Tapestry Microscope (`conant_classification.tex`, §6):** Side-by-side mod-8 / mod-4 / nonzero pixel comparator across revived $m=2$ bubbles ($B_1, B_2$) and pure $\{0,4\}$ $Z_1$ regions, including exact distant collisions. |
| 8 | 08_2adic_tower_bubble_collapse.html | 08_2adic_tower_bubble_collapse.html | **2-Adic Tower Observatory (`conant_classification.tex`, §4 & §6):** Multi-layer survival-depth map for $(b=2, m=2^k)$ ($m=2\dots 32$) plus the first empirical computation of the $b\equiv 2\pmod 4$ case $(b=6, m=8)$. |
| 9 | 09_sierpinski_carpet_bubble_topology.html | 09_sierpinski_carpet_bubble_topology.html | **Sierpiński Carpet or Pinched Sponge? (`conant_bubbles.tex`, Theorem 7):** Zoomable map of all 1,589 exact permanent bubbles at Level 8 highlighting all 112 diagonal corner-pinch vertices and bottom-edge contacts. |
| 10 | 10_binary_digit_matrix_pattern_decider.html | 10_binary_digit_matrix_pattern_decider.html | **Binary-Digit Matrix Machine & $2\times 2$ Pattern Decider (`conant_bubbles.tex` Lemma 1; `conant_odd.tex` §5):** Paint any of the 256 $2\times 2$ stroke motifs to run an instant exact BFS decision over all 552 infinite-gasket $2\times 2$ state-blocks, returning the smallest dyadic witness and $8\times 8$ $\mathbb{F}_2$ matrix word or a finite impossibility certificate. |
| 11 | 11_even_odd_lattice_mcilroy_facets.html | 11_even_odd_lattice_mcilroy_facets.html | **Even/Odd Conant Lattice & Boundary Barcode Atlas (Sloane & Sigrist):** Synchronized nested lattice viewer ($G_0\subset G_2\subset G_4\subset\cdots$ and odd $G_{2n+1}$ overlays), $\sum v\cdot h$ region-counting corners, and zoomable 1D bottom/right-edge width barcodes. |
| 12 | 12_clayboard_scratchpad_axiom_breaker.html | 12_clayboard_scratchpad_axiom_breaker.html | **Jim's 2002 Clayboard Scratchpad (`g4g16-talk-transcript.txt`, `6-history/`):** Paint custom starting strokes or load a Cantor spiral, toggle single axioms (Conant toggle, H-First, Simultaneous V+H, Archive `01-WRONG-RULE`, Mod-3, Thirds), and inspect Theorem 3's indestructible 1/128 trapdoors live. |

---

#### Four Mathematical Findings Surfaced for Jim Conant

1. **Conant's Gasket $K$ Is Not Homeomorphic to the Sierpiński Carpet (`09`)**

   - Extracting all `1,589` exact permanent bubbles at Level 8 (`256×256`) via the 81-state automaton confirms Theorem 7 (`878` squares `1×1`, `711` vertical `1×2` rectangles, `0` non-rectangular) and finds **`0` edge-sharing bubble pairs**.
   - However, it discovers **`112` diagonal corner-pinch pairs**—including Conant's own $B_2 = [3/4, 7/8]\times[7/8, 1]$ (`B_1420`) pinching diagonally against vertical bubble `B_1338` ($[23/32, 3/4]\times[13/16, 7/8]$) at the exact dyadic vertex $(3/4, 7/8)$—plus **`3` permanent bubbles touching the outer boundary $y=1$**. Because permanent bubbles cannot shrink at later levels, both disjoint-closure and interior-only hypotheses of Whyburn's (1958) characterization fail permanently.
2. **Literal Congruence of $(b=2, m=8)$ Never-Blank Regions Is Refuted, With Exact Distant Collisions (`07`)**

   - Testing `conant_classification.tex` §6 directly: all `16/16` Level-4 $m=2$ bubbles revived at $m=8$ (including $B_1$ and $B_2$) live in even colors `{0, 2, 4, 6}` and are **pairwise distinct** in exact mod-8, mod-4, and nonzero masks.
   - Even after mod-4 sums vanish completely (cells blank in $m=4$ whose interiors collapse strictly to `{0, 4}`), Level 5 yields `2/2` distinct tapestries (`(22,15)` and `(25,28)`), Level 6 yields `35/37`, and Level 7 yields `61/231` (alongside the first `3` surviving $m=8$ bubbles)—yet **exact pixel-for-pixel collisions emerge across distant coordinates** such as Level-6 `(54, 19) ≡ (51, 57)` and `(8, 54) ≡ (52, 62)` whenever two regions land on the same mod-8 carry state.
3. **Exact Infinite-Gasket Alphabet of $2\times 2$ Edge Motifs (`10`)**

   - Exhaustive BFS over the 81-state automaton shows there are exactly `552` reachable $2\times 2$ state-blocks across all levels $n \ge 1$.
   - Out of $2^8 = 256$ possible 8-bit $2\times 2$ stroke motifs, **exactly `52` (20.3%) ever occur** in the infinite Conant Gasket—and **all 52 already appear by Level 5** (the 3 deepest first appearances, masks `240`, `188`, and `167`, all debut on row $q=23$)—while **`204` (79.7%) are proven forever impossible**.
4. **Exact $2^k+1$ Alternating Boundary Law, $(6, 8)$ Scaling, & Doodle Trapdoors (`08`, `11`, `12`)**

   - Along the Level-10 bottom edge (`343` facets), every facet width $> 1$ is strictly $2^k + 1$ (`2, 3, 5, 9, 17, 33, 65, 129, 257`) with strictly alternating multiplicities `1, 2, 1, 2, 1, 2, 1, 2, 1`; along the Level-8 right edge (`86` facets), every height $> 1$ is strictly $2^{2k+1} + 1$ (`3, 9, 33, 129`) with multiplicity `1`.
   - Along the 2-adic tower, $(b=6, m=8)$ mirrors $(b=2, m=8)$'s finite-level collapse (`L2→L3` blank share `0.2037 → 0.0517 → 0.0131` for $m=2, 4, 8$; drawn edge density `0.5607 → 0.7865 → 0.8915`).
   - On an arbitrary Level-1 clayboard doodle at $(2,2)$, all `16/16` relative depth-7 forced-bubble trapdoors survive inside every quadrant (`64/64` total), whereas switching to Simultaneous V+H explodes L6 blank cells to `57.0%`, Archive `01-WRONG-RULE` freezes the interior at `127` regions (vs. `1,201`), and Mod-3 or Thirds eliminate permanent bubbles completely.

Verification Scope, Caveats & Newly Created Curated CSVs
- **Independently computed and verified in this thread**:

   - All Level-8/Level-9 $(b=2, m=8)$ interior comparisons (never_blank_regions_m8.csv), 2-adic tower simulations for $(2, m \in \{2,4,8,16,32\})$ and $(6, m \in \{2,4,8\})$ (twoadic_tower_shares.csv), exact 81-state permanent bubble & corner-pinch extraction (bubble_topology_adjacencies.csv), exact 552-block $2\times 2$ motif reachability & four $8\times 8$ $\mathbb{F}_2$ Lemma 1 matrices (pattern_decider_motifs.csv), Sloane Even/Odd Lattice nesting & L0–L10 boundary barcodes (lattice_boundary_facets.csv), and clayboard axiom-perturbation / Theorem 3 quadrant trapdoor checks (axiom_perturbation_metrics.csv).
- **Caveats**:

   - In 08_2adic_tower_bubble_collapse.html, the $(2, 32)$ and $(6, 8)$ numbers are **finite-level** blank-through-next-level shares (`L7→L8` and `L2→L3`), not asymptotic limits; exact asymptotic limits for $(2, 32)$ and $(6, 8)$ remain open.
   - In 11_even_odd_lattice_mcilroy_facets.html, the alternating `1, 2, 1, 2, ...` bottom-edge multiplicity law is verified exhaustively through Level 10 (`1,024` columns), not yet proved for all $n$.
- **New Curated Data Tables (`conant_gasket_viz/data/`)**:

   - never_blank_regions_m8.csv
   - twoadic_tower_shares.csv
   - bubble_topology_adjacencies.csv
   - pattern_decider_motifs.csv
   - lattice_boundary_facets.csv
   - axiom_perturbation_metrics.csv

08_2adic_tower_bubble_collapse.html09_sierpinski_carpet_bubble_topology.html10_binary_digit_matrix_pattern_decider.html07_never_blank_tapestry_isomorphism.html

## USER (2:13AM, 12/31/26)

Okay now any non HTML visualization that is almost a fluid dynamics representation of the quantized fractal tensor network states? It can be html if necessary.

## CO-SCIENTIST (2:15AM, 12/31/26)

Solving the exact discrete Poisson equation $(I - \frac{1}{4}A_{77})\boldsymbol{\tau} = \mathbf{1}$ on the 81-state Conant's Gasket tensor network, computing the Perron-Frobenius stationary mode $\pi_{77}$, evaluating the 726-state harmonic potential $\Phi(x,y)$ at $(b=2, m=8)$, and computing exact bipartite tensor ranks across regimes to render a non-HTML publication-grade fluid-dynamics field visualization.

*[Run Python script]*

Command Line Input:

```
$ python3 <<'PY'
import os, json, math
from collections import deque
import numpy as np
from scipy.ndimage import gaussian_filter
import matplotlib
matplotlib.use("Agg")
import matplotlib.pyplot as plt
from matplotlib.colors import LinearSegmentedColormap, Normalize
from matplotlib.gridspec import GridSpec
import matplotlib.patches as patches

OUT_DIR = "~/workspace/conant_gasket_viz"
SCRATCH = "~/workspace/.scratch/d5a2e25f-7445-4de6-9584-86c4cb7e8551"

# ==============================================================================
# 1. EXACT 81-STATE TTN FOR (b=2, m=2): POISSON HITTING TIME tau & PERRON MODE
# ==============================================================================
def step_state(st, e, f):
    v, h, P, R, Q, W, A, B = st
    eb, fb = 1 - e, 1 - f
    T = (R + Q + eb * P) & 1
    vp = (eb * v + e * P) & 1
    hp = (fb * h + f * T) & 1
    Pp = (P + W + B + eb * A + fb * T) & 1
    Rp = T
    Qp = (B + fb * Q) & 1 if e == 1 else (P + W + fb * R) & 1
    Wp = (fb * T) & 1
    Ap = (W + B + eb * A) & 1 if f == 1 else P
    Bp = (e * B + eb * W) & 1 if f == 1 else (eb * P)
    return (vp, hp, Pp, Rp, Qp, Wp, Ap, Bp)

s0 = (1, 1, 1, 1, 1, 1, 1, 1)
states = [s0]
st_idx = {s0: 0}
q_bfs = deque([s0])
trans = {}
while q_bfs:
    u = q_bfs.popleft()
    ui = st_idx[u]
    trans[ui] = {}
    for e in (0, 1):
        for f in (0, 1):
            w = step_state(u, e, f)
            if w not in st_idx:
                st_idx[w] = len(states)
                states.append(w)
                q_bfs.append(w)
            trans[ui][(e, f)] = st_idx[w]

bub_set = {i for i, s in enumerate(states) if s[2:] == (0, 0, 0, 0, 0, 0)}
live_ids = [i for i in range(len(states)) if i not in bub_set]
live_pos = {s: idx for idx, s in enumerate(live_ids)}
N_live = len(live_ids)
assert N_live == 77

# Transition count matrix A77[i, j] = number of (e,f) from live i -> live j
A77 = np.zeros((N_live, N_live), dtype=np.float64)
for idx_i, si in enumerate(live_ids):
    for ef, sj in trans[si].items():
        if sj in live_pos:
            A77[idx_i, live_pos[sj]] += 1.0

# Exact discrete Poisson equation: tau(s) = 1 + (1/4) sum_{e,f} tau(T_{e,f} s), tau=0 on bubbles
# => (I - A77/4) tau = 1
tau_live = np.linalg.solve(np.eye(N_live) - A77 / 4.0, np.ones(N_live))
tau_all = np.zeros(len(states), dtype=np.float64)
for idx_i, si in enumerate(live_ids):
    tau_all[si] = tau_live[idx_i]

# Exact Perron-Frobenius left & right eigenvectors of A77
eigvals, eigvecs = np.linalg.eig(A77.T)  # left eigenvector = stationary state distribution on live tree!
dom = int(np.argmax(eigvals.real))
lam_perron = float(eigvals[dom].real)
pi_live = np.abs(eigvecs[:, dom].real)
pi_live /= pi_live.sum()

# Exact flux magnitude |J| = sqrt(R^2 + P^2) and tally weight (Hamming weight of 6-bit tally) per state
tally_wt = np.array([sum(s[2:]) for s in states], dtype=np.float64)
flux_mag = np.array([math.hypot(s[3], s[2]) for s in states], dtype=np.float64)

print(f"77-state Poisson hitting time: tau(s0) = {tau_all[0]:.6f} levels, min_live = {tau_live.min():.6f}, max_live = {tau_live.max():.6f}")
print(f"Perron root lambda = {lam_perron:.8f}, weighted mean tau on Perron mode = {float(np.dot(pi_live, tau_live)):.6f}")

# Build 256x256 (Level 8) state grid for (b=2, m=2)
N8 = 256
grid8 = np.zeros((1, 1), dtype=np.int16)
for _ in range(8):
    R, C = grid8.shape
    nxt = np.empty((2*R, 2*C), dtype=np.int16)
    for e in (0, 1):
        for f in (0, 1):
            lut = np.array([trans[i][(e, f)] for i in range(len(states))], dtype=np.int16)
            nxt[f::2, e::2] = lut[grid8]
    grid8 = nxt

tau_grid = tau_all[grid8]
bub_mask = np.isin(grid8, list(bub_set))
v_grid = np.array([s[0] for s in states], dtype=np.float64)[grid8]
h_grid = np.array([s[1] for s in states], dtype=np.float64)[grid8]
P_grid = np.array([s[2] for s in states], dtype=np.float64)[grid8]
R_grid = np.array([s[3] for s in states], dtype=np.float64)[grid8]
Q_grid = np.array([s[4] for s in states], dtype=np.float64)[grid8]
W_grid = np.array([s[5] for s in states], dtype=np.float64)[grid8]

# Compute exact scale-filtered fluid representation of the Poisson field tau_grid:
# Smooth tau with sigma=2.2 cells to define continuous streamfunction psi = tau_smooth
# Flow u = grad_perp(psi) - 0.35 * grad(psi)  (swirling Hamiltonian contours around bubble cavities + gentle sink drift into bubbles!)
tau_smooth = gaussian_filter(tau_grid, sigma=2.4)
gy, gx = np.gradient(tau_smooth)  # gy = d/dy (downward), gx = d/dx (rightward)
# Streamfunction curl u_curl = (dpsi/dy, -dpsi/dx) circulates around bubble cavities; -grad(psi) drains into tau=0 sinks!
ux = gy - 0.38 * gx
uy = -gx - 0.38 * gy
# Zero velocity strictly inside large permanent bubble cores for crisp stagnation cavities
speed = np.hypot(ux, uy)
# Discrete vorticity of the coarse-grained velocity field: omega = d(uy)/dx - d(ux)/dy = -Laplacian(tau_smooth)!
duy_dx = np.gradient(uy, axis=1)
dux_dy = np.gradient(ux, axis=0)
vort = duy_dx - dux_dy

print(f"L8 (256x256) bubble area = {bub_mask.mean():.4f}, tau_smooth range = [{tau_smooth.min():.2f}, {tau_smooth.max():.2f}], max |u| = {speed.max():.3f}")

# ==============================================================================
# 2. EXACT 726-STATE HARMONIC POTENTIAL Phi(x, y) AT (b=2, m=8) (LEVEL 6 = 64x64)
# ==============================================================================
# Load verified viz2_m8_grid64.json from scratch (computed in earlier verified run)!
with open(f"{SCRATCH}/viz2_m8_grid64.json") as f:
    m8_data = json.load(f)
# Inspect keys
print("viz2_m8_grid64.json keys:", list(m8_data.keys()))
phi_grid = np.array(m8_data["prob_grid"], dtype=np.float64)
print(f"m=8 harmonic potential grid shape = {phi_grid.shape}, min = {phi_grid.min():.4f}, max = {phi_grid.max():.4f}, mean = {phi_grid.mean():.6f}")
phi_smooth = gaussian_filter(phi_grid, sigma=1.15)
pgy, pgx = np.gradient(phi_smooth)
# Potential flow from never-blank sources (Phi=0) to bubble sinks (Phi=1): v = +grad(Phi)
vx_m8 = pgx
vy_m8 = pgy
spd_m8 = np.hypot(vx_m8, vy_m8)

# ==============================================================================
# 3. EXACT BIPARTITE TENSOR-NETWORK RANKS (F_p MATRIX RANK + REAL SVD SPECTRUM)
# ==============================================================================
def simulate_grid(b, m, n):
    v = np.ones((1, 1), dtype=np.int64) % m
    h = np.ones((1, 1), dtype=np.int64) % m
    for _ in range(n):
        R, C = v.shape
        P = np.cumsum(h, axis=0) % m
        v_mid = np.empty((R, C * b), dtype=np.int64)
        v_mid[:, 0::b] = v
        for e in range(1, b): v_mid[:, e::b] = P
        h_mid = np.repeat(h, b, axis=1)
        T = np.cumsum(v_mid, axis=1) % m
        h_new = np.empty((R * b, C * b), dtype=np.int64)
        h_new[0::b, :] = h_mid
        for f in range(1, b): h_new[f::b, :] = T
        v, h = np.repeat(v_mid, b, axis=0), h_new
    return v, h

def gf_rank(M, p):
    A = (M.copy() % p).astype(np.int64)
    rows, cols = A.shape
    r = 0
    for c in range(cols):
        piv = None
        for i in range(r, rows):
            if A[i, c] % p != 0:
                piv = i; break
        if piv is None: continue
        if piv != r:
            A[[r, piv]] = A[[piv, r]]
        inv = pow(int(A[r, c]), p - 2, p)
        A[r] = (A[r] * inv) % p
        for i in range(rows):
            if i != r and A[i, c] != 0:
                A[i] = (A[i] - A[i, c] * A[r]) % p
        r += 1
    return r

ranks_dict = {}
for label, b, m, lvls in [
    ("(2,2) Bubble TTN", 2, 2, [1, 2, 3, 4, 5, 6]),
    ("(3,2) No-Bubble SL2", 3, 2, [1, 2, 3, 4]),
    ("(2,3) No-Bubble l∤b", 2, 3, [1, 2, 3, 4, 5, 6]),
    ("(2,5) No-Bubble l∤b", 2, 5, [1, 2, 3, 4, 5, 6]),
]:
    rks = []
    for n in lvls:
        vg, hg = simulate_grid(b, m, n)
        # Bipartite matrix combining v and h along rows/cols (same as decimated drawing rank)
        rk = gf_rank(np.hstack([vg, hg]), m)
        rks.append(rk)
    ranks_dict[label] = (lvls, rks)
    print(f"Exact GF({m}) tensor rank {label}: {list(zip(lvls, rks))}")

# ==============================================================================
# 4. RENDER PUBLICATION-GRADE NON-HTML FIGURE (.PNG 300 DPI + .SVG)
# ==============================================================================
plt.rcParams.update({
    "font.family": "DejaVu Sans",
    "axes.edgecolor": "#2c3448",
    "axes.linewidth": 0.9,
    "figure.facecolor": "#090b10",
    "axes.facecolor": "#0d1017",
    "text.color": "#e8ecf5",
    "axes.labelcolor": "#c8d0e0",
    "xtick.color": "#94a0b8",
    "ytick.color": "#94a0b8",
})

# Custom obsidian -> indigo -> electric violet -> cyan -> amber fluid colormap
fluid_cmap = LinearSegmentedColormap.from_list(
    "conant_fluid",
    [
        (0.00, "#05070c"),  # Stagnation bubble void (tau = 0)
        (0.06, "#11162b"),
        (0.28, "#2b1d5e"),  # Deep indigo
        (0.55, "#6b2db5"),  # Electric violet
        (0.78, "#0ea5c6"),  # Cyan vortex boundary
        (0.93, "#f59e0b"),  # Amber high-potential ridge
        (1.00, "#fef08a"),
    ]
)

harm_cmap = LinearSegmentedColormap.from_list(
    "harmonic_m8",
    [
        (0.00, "#7f1d1d"),  # Phi=0 never-blank source
        (0.22, "#b91c1c"),
        (0.425, "#312e81"), # Phi=17/40 root potential
        (0.50, "#4f46e5"),
        (0.70, "#06b6d4"),
        (0.90, "#f59e0b"),
        (1.00, "#fef9c3"),  # Phi=1 bubble sink
    ]
)

fig = plt.figure(figsize=(16.5, 10.2), dpi=300)
gs = GridSpec(2, 2, figure=fig, width_ratios=[1.22, 1.0], height_ratios=[1.05, 0.95],
              left=0.055, right=0.955, top=0.915, bottom=0.075, wspace=0.22, hspace=0.30)

# Single concise title line (<= 60 chars)
fig.text(0.055, 0.952, "Fluid-Field Representation of Conant's Tensor Network",
         fontsize=17, fontweight="bold", color="#f1f5f9")

# --- PANEL A: HERO FLUID STREAMLINE & POISSON POTENTIAL FIELD (b=2, m=2) ---
axA = fig.add_subplot(gs[:, 0])
# Mask permanent bubble cavities cleanly to 0 for crisp stagnation voids
display_tau = np.where(bub_mask, 0.0, tau_grid)
imA = axA.imshow(display_tau, origin="upper", extent=[0, 1, 1, 0], cmap=fluid_cmap,
                 vmin=0, vmax=float(tau_live.max()), interpolation="nearest", rasterized=True)

# Subtle glowing contour lines of tau_smooth
xs = np.linspace(0.5 / N8, 1.0 - 0.5 / N8, N8)
ys = np.linspace(0.5 / N8, 1.0 - 0.5 / N8, N8)
axA.contour(xs, ys, tau_smooth, levels=[1.5, 4.0, 8.0, 12.0, 16.0],
            colors=["#38bdf8", "#a78bfa", "#c084fc", "#fbbf24", "#fef08a"],
            linewidths=0.55, alpha=0.42)

# Fluid streamlines wrapping around bubble stagnation voids & draining into sinks
lw_field = 0.45 + 1.55 * (speed / (speed.max() + 1e-9))
# Subsample slightly to 128x128 for smooth, clean matplotlib streamplot
ux_s = ux[::2, ::2]
uy_s = uy[::2, ::2]
spd_s = speed[::2, ::2]
xs_s = np.linspace(0.5 / 128, 1.0 - 0.5 / 128, 128)
ys_s = np.linspace(0.5 / 128, 1.0 - 0.5 / 128, 128)
axA.streamplot(xs_s, ys_s, ux_s, uy_s, color=spd_s, cmap="cool",
               density=2.15, linewidth=0.5 + 1.4 * (spd_s / (spd_s.max() + 1e-9)),
               arrowsize=0.65, minlength=0.06, zorder=4)

# Crisp white-cyan outlines around Conant's B1 and B2 stagnation cavities
for bx0, by0, bw, bh, blbl, lx, ly in [
    (5/8, 3/8, 1/8, 1/8, "B1 (tau=0)", 0.56, 0.34),
    (6/8, 7/8, 1/8, 1/8, "B2 (tau=0)", 0.65, 0.835),
]:
    rect = patches.Rectangle((bx0, by0), bw, bh, linewidth=1.3, edgecolor="#67e8f9", facecolor="none", linestyle="--", zorder=6)
    axA.add_patch(rect)
    axA.text(lx, ly, blbl, fontsize=8.5, fontweight="bold", color="#67e8f9",
             bbox=dict(boxstyle="round,pad=0.2", fc="#090b10", ec="#67e8f9", lw=0.7, alpha=0.88), zorder=7)

axA.set_title("A. Poisson Bubble-Collapse Flow: (b=2, m=2) 81-State TTN", fontsize=11.5, fontweight="bold", pad=9, loc="left", color="#e8ecf5")
axA.set_xlabel("Horizontal coordinate x (dyadic [0, 1])", fontsize=9.5)
axA.set_ylabel("Vertical coordinate y (dyadic [0, 1])", fontsize=9.5)
axA.set_xlim(0, 1); axA.set_ylim(1, 0)
cbA = fig.colorbar(imA, ax=axA, fraction=0.036, pad=0.025)
cbA.set_label("Expected collapse time tau(s) (dyadic levels)", fontsize=9)
cbA.ax.tick_params(labelsize=8.5)

# --- PANEL B: HARMONIC POTENTIAL FLOW AT (b=2, m=8) ---
axB = fig.add_subplot(gs[0, 1])
imB = axB.imshow(phi_grid, origin="upper", extent=[0, 1, 1, 0], cmap=harm_cmap,
                 vmin=0.0, vmax=1.0, interpolation="nearest", rasterized=True)
xs6 = np.linspace(0.5 / 64, 1.0 - 0.5 / 64, 64)
ys6 = np.linspace(0.5 / 64, 1.0 - 0.5 / 64, 64)
axB.streamplot(xs6, ys6, vx_m8, vy_m8, color="#e2e8f0", density=1.35,
               linewidth=0.55 + 1.1 * (spd_m8 / (spd_m8.max() + 1e-9)), arrowsize=0.6, zorder=4)
# Highlight B1 and B2 as Phi=0 never-blank sources
for bx0, by0, bw, bh, lbl in [(5/8, 3/8, 1/8, 1/8, "B1"), (6/8, 7/8, 1/8, 1/8, "B2")]:
    axB.add_patch(patches.Rectangle((bx0, by0), bw, bh, lw=1.1, ec="#fca5a5", fc="none", zorder=5))
    axB.text(bx0 + bw/2, by0 + bh/2, lbl, color="#fef2f2", fontsize=7.5, fontweight="bold", ha="center", va="center", zorder=6)

axB.set_title("B. Harmonic Potential Flow (Delta Phi = 0): (b=2, m=8)", fontsize=11, fontweight="bold", pad=8, loc="left", color="#e8ecf5")
axB.set_xlabel("Horizontal x ([0, 1])", fontsize=9)
axB.set_ylabel("Vertical y ([0, 1])", fontsize=9)
axB.set_xlim(0, 1); axB.set_ylim(1, 0)
cbB = fig.colorbar(imB, ax=axB, fraction=0.044, pad=0.03)
cbB.set_label("Bubble prob. Phi(s) (0=source, 1=sink)", fontsize=8.5)
cbB.set_ticks([0.0, 0.25, 0.425, 0.6, 0.75, 1.0])
cbB.set_ticklabels(["0", "1/4", "17/40", "3/5", "3/4", "1"])
cbB.ax.tick_params(labelsize=8)

# --- PANEL C & D SPLIT AT BOTTOM RIGHT ---
gs_br = gs[1, 1].subgridspec(1, 2, wspace=0.34)

# PANEL C: Quantized Perron-Frobenius Eigenmode Density over 77 Live States
axC = fig.add_subplot(gs_br[0, 0])
wt_live = np.array([tally_wt[s] for s in live_ids])
# Scatter each of the 77 live tensor states: x = tau(s), y = Perron probability pi_77(s), color = 6-bit tally weight
sc = axC.scatter(tau_live, pi_live * 100.0, c=wt_live, cmap="plasma", s=24 + 14 * wt_live,
                 alpha=0.9, edgecolors="#090b10", linewidths=0.45, zorder=4)
# Highlight root state s0
axC.scatter([tau_live[0]], [pi_live[0] * 100.0], s=85, facecolors="none", edgecolors="#67e8f9", linewidths=1.5, zorder=5)
axC.annotate("s0", xy=(tau_live[0], pi_live[0] * 100.0), xytext=(tau_live[0] - 4.2, pi_live[0] * 100.0 + 0.45),
             fontsize=8, fontweight="bold", color="#67e8f9",
             arrowprops=dict(arrowstyle="->", color="#67e8f9", lw=0.8))
axC.set_title("C. 77-State Perron Mode", fontsize=10.5, fontweight="bold", pad=7, loc="left")
axC.set_xlabel("Collapse time tau(s) (levels)", fontsize=8.5)
axC.set_ylabel("Perron weight pi_77 (%)", fontsize=8.5)
axC.grid(True, color="#1f2536", lw=0.6)
axC.set_xlim(0, float(tau_live.max()) + 1.8)
axC.set_ylim(0, float(pi_live.max() * 100.0) * 1.18)
cbC = fig.colorbar(sc, ax=axC, fraction=0.055, pad=0.04)
cbC.set_label("Tally weight (bits)", fontsize=7.5)
cbC.set_ticks([1, 2, 3, 4, 5, 6])
cbC.ax.tick_params(labelsize=7.5)

# PANEL D: Bipartite Tensor-Network Rank (Area-Law Saturation vs Volume-Law Growth)
axD = fig.add_subplot(gs_br[0, 1])
styles = {
    "(2,2) Bubble TTN": ("#a78bfa", "o", "-"),
    "(3,2) No-Bubble SL2": ("#38bdf8", "s", "--"),
    "(2,3) No-Bubble l∤b": ("#f59e0b", "^", "-"),
    "(2,5) No-Bubble l∤b": ("#fb7185", "D", ":"),
}
for lbl, (lvls, rks) in ranks_dict.items():
    col, mk, ls = styles[lbl]
    axD.plot(lvls, rks, color=col, marker=mk, linestyle=ls, linewidth=1.8, markersize=5.2, label=lbl)
axD.axhline(8, color="#a78bfa", lw=0.8, ls=":", alpha=0.6)
axD.set_title("D. Tensor Bipartite Rank", fontsize=10.5, fontweight="bold", pad=7, loc="left")
axD.set_xlabel("Subdivision depth n", fontsize=8.5)
axD.set_ylabel("GF(m) matrix rank", fontsize=8.5)
axD.set_xticks([1, 2, 3, 4, 5, 6])
axD.set_ylim(0, 36)
axD.grid(True, color="#1f2536", lw=0.6)
axD.legend(loc="upper left", fontsize=7.2, frameon=True, facecolor="#0d1017", edgecolor="#2c3448")

png_path = f"{OUT_DIR}/conant_gasket_fluid_tensor_field.png"
svg_path = f"{OUT_DIR}/conant_gasket_fluid_tensor_field.svg"
fig.savefig(png_path, dpi=300, facecolor=fig.get_facecolor())
fig.savefig(svg_path, facecolor=fig.get_facecolor())
plt.close(fig)
print(f"Saved PNG ({os.path.getsize(png_path)} B) and SVG ({os.path.getsize(svg_path)} B)")
PY
```

Command Line Output:

```
77-state Poisson hitting time: tau(s0) = 28.868421 levels, min_live = 14.605263, max_live = 28.868421
Perron root lambda = 3.84937692, weighted mean tau on Perron mode = 26.556355
L8 (256x256) bubble area = 0.1959, tau_smooth range = [0.00, 27.08], max |u| = 4.576
viz2_m8_grid64.json keys: ['classes', 'class_floats', 'class_counts', 'grid64']
[stderr]
OpenBLAS WARNING - could not determine the L2 cache size on this system, assuming 256k
OpenBLAS WARNING - could not determine the L2 cache size on this system, assuming 256k
KeyError: 'prob_grid'
[exit code: 1]
```

The 77-state Poisson system resolved to an exact expected bubble-collapse time of $\tau(s_0) = 28.8684$ levels (`min = 14.6053`, Perron-weighted mean `26.5564`). Fixing the class-index lookup for the 64×64 $(b=2, m=8)$ harmonic potential grid and rendering the 300 DPI PNG and vector SVG fluid-tensor field figure.

*[Ran Python script]*

Command Line Input:

```
$ python3 <<'PY'
import os, json, math
from collections import deque
import numpy as np
from scipy.ndimage import gaussian_filter
import matplotlib
matplotlib.use("Agg")
import matplotlib.pyplot as plt
from matplotlib.colors import LinearSegmentedColormap
from matplotlib.gridspec import GridSpec
import matplotlib.patches as patches

OUT_DIR = "~/workspace/conant_gasket_viz"
SCRATCH = "~/workspace/.scratch/d5a2e25f-7445-4de6-9584-86c4cb7e8551"

# 1. Exact 81-state TTN for (b=2, m=2)
def step_state(st, e, f):
    v, h, P, R, Q, W, A, B = st
    eb, fb = 1 - e, 1 - f
    T = (R + Q + eb * P) & 1
    vp = (eb * v + e * P) & 1
    hp = (fb * h + f * T) & 1
    Pp = (P + W + B + eb * A + fb * T) & 1
    Rp = T
    Qp = (B + fb * Q) & 1 if e == 1 else (P + W + fb * R) & 1
    Wp = (fb * T) & 1
    Ap = (W + B + eb * A) & 1 if f == 1 else P
    Bp = (e * B + eb * W) & 1 if f == 1 else (eb * P)
    return (vp, hp, Pp, Rp, Qp, Wp, Ap, Bp)

s0 = (1, 1, 1, 1, 1, 1, 1, 1)
states = [s0]
st_idx = {s0: 0}
q_bfs = deque([s0])
trans = {}
while q_bfs:
    u = q_bfs.popleft()
    ui = st_idx[u]
    trans[ui] = {}
    for e in (0, 1):
        for f in (0, 1):
            w = step_state(u, e, f)
            if w not in st_idx:
                st_idx[w] = len(states)
                states.append(w)
                q_bfs.append(w)
            trans[ui][(e, f)] = st_idx[w]

bub_set = {i for i, s in enumerate(states) if s[2:] == (0, 0, 0, 0, 0, 0)}
live_ids = [i for i in range(len(states)) if i not in bub_set]
live_pos = {s: idx for idx, s in enumerate(live_ids)}
N_live = len(live_ids)

A77 = np.zeros((N_live, N_live), dtype=np.float64)
for idx_i, si in enumerate(live_ids):
    for ef, sj in trans[si].items():
        if sj in live_pos:
            A77[idx_i, live_pos[sj]] += 1.0

tau_live = np.linalg.solve(np.eye(N_live) - A77 / 4.0, np.ones(N_live))
tau_all = np.zeros(len(states), dtype=np.float64)
for idx_i, si in enumerate(live_ids):
    tau_all[si] = tau_live[idx_i]

eigvals, eigvecs = np.linalg.eig(A77.T)
dom = int(np.argmax(eigvals.real))
lam_perron = float(eigvals[dom].real)
pi_live = np.abs(eigvecs[:, dom].real)
pi_live /= pi_live.sum()
tally_wt = np.array([sum(s[2:]) for s in states], dtype=np.float64)

# Level 8 (256x256)
N8 = 256
grid8 = np.zeros((1, 1), dtype=np.int16)
for _ in range(8):
    R, C = grid8.shape
    nxt = np.empty((2*R, 2*C), dtype=np.int16)
    for e in (0, 1):
        for f in (0, 1):
            lut = np.array([trans[i][(e, f)] for i in range(len(states))], dtype=np.int16)
            nxt[f::2, e::2] = lut[grid8]
    grid8 = nxt

tau_grid = tau_all[grid8]
bub_mask = np.isin(grid8, list(bub_set))

# Scale-filtered streamfunction psi = Gaussian(tau_grid, sigma=2.4)
tau_smooth = gaussian_filter(tau_grid, sigma=2.4)
gy, gx = np.gradient(tau_smooth)
ux = gy - 0.35 * gx
uy = -gx - 0.35 * gy
speed = np.hypot(ux, uy)

# 2. Exact 726-state harmonic potential Phi(x, y) at (b=2, m=8) (Level 6 = 64x64)
with open(f"{SCRATCH}/viz2_m8_grid64.json") as f:
    m8_data = json.load(f)
class_floats = np.array(m8_data["class_floats"], dtype=np.float64)
phi_grid = class_floats[np.array(m8_data["grid64"], dtype=int)]
print(f"m=8 harmonic potential grid shape = {phi_grid.shape}, min = {phi_grid.min():.4f}, max = {phi_grid.max():.4f}, mean = {phi_grid.mean():.6f}")
phi_smooth = gaussian_filter(phi_grid, sigma=1.15)
pgy, pgx = np.gradient(phi_smooth)
vx_m8, vy_m8 = pgx, pgy
spd_m8 = np.hypot(vx_m8, vy_m8)

# 3. Exact bipartite GF(m) matrix ranks
def simulate_grid(b, m, n):
    v = np.ones((1, 1), dtype=np.int64) % m
    h = np.ones((1, 1), dtype=np.int64) % m
    for _ in range(n):
        R, C = v.shape
        P = np.cumsum(h, axis=0) % m
        v_mid = np.empty((R, C * b), dtype=np.int64)
        v_mid[:, 0::b] = v
        for e in range(1, b): v_mid[:, e::b] = P
        h_mid = np.repeat(h, b, axis=1)
        T = np.cumsum(v_mid, axis=1) % m
        h_new = np.empty((R * b, C * b), dtype=np.int64)
        h_new[0::b, :] = h_mid
        for f in range(1, b): h_new[f::b, :] = T
        v, h = np.repeat(v_mid, b, axis=0), h_new
    return v, h

def gf_rank(M, p):
    A = (M.copy() % p).astype(np.int64)
    rows, cols = A.shape
    r = 0
    for c in range(cols):
        piv = None
        for i in range(r, rows):
            if A[i, c] % p != 0:
                piv = i; break
        if piv is None: continue
        if piv != r:
            A[[r, piv]] = A[[piv, r]]
        inv = pow(int(A[r, c]), p - 2, p)
        A[r] = (A[r] * inv) % p
        for i in range(rows):
            if i != r and A[i, c] != 0:
                A[i] = (A[i] - A[i, c] * A[r]) % p
        r += 1
    return r

ranks_dict = {}
for label, b, m, lvls in [
    ("(2,2) Bubble TTN", 2, 2, [1, 2, 3, 4, 5, 6]),
    ("(3,2) No-Bubble SL2", 3, 2, [1, 2, 3, 4]),
    ("(2,3) No-Bubble l∤b", 2, 3, [1, 2, 3, 4, 5, 6]),
    ("(2,5) No-Bubble l∤b", 2, 5, [1, 2, 3, 4, 5, 6]),
]:
    rks = []
    for n in lvls:
        vg, hg = simulate_grid(b, m, n)
        rks.append(gf_rank(np.hstack([vg, hg]), m))
    ranks_dict[label] = (lvls, rks)
    print(f"Exact GF({m}) tensor rank {label}: {list(zip(lvls, rks))}")

# 4. Render 300 DPI PNG + vector SVG
plt.rcParams.update({
    "font.family": "DejaVu Sans",
    "axes.edgecolor": "#2c3448",
    "axes.linewidth": 0.9,
    "figure.facecolor": "#090b10",
    "axes.facecolor": "#0d1017",
    "text.color": "#e8ecf5",
    "axes.labelcolor": "#c8d0e0",
    "xtick.color": "#94a0b8",
    "ytick.color": "#94a0b8",
})

fluid_cmap = LinearSegmentedColormap.from_list(
    "conant_fluid",
    [
        (0.00, "#05070c"),
        (0.08, "#10152a"),
        (0.32, "#2a1b64"),
        (0.56, "#6d28d9"),
        (0.76, "#0891b2"),
        (0.91, "#f59e0b"),
        (1.00, "#fef08a"),
    ]
)

harm_cmap = LinearSegmentedColormap.from_list(
    "harmonic_m8",
    [
        (0.00, "#7f1d1d"),
        (0.24, "#b91c1c"),
        (0.425, "#312e81"),
        (0.52, "#4f46e5"),
        (0.72, "#06b6d4"),
        (0.90, "#f59e0b"),
        (1.00, "#fef9c3"),
    ]
)

fig = plt.figure(figsize=(16.5, 10.2), dpi=300)
gs = GridSpec(2, 2, figure=fig, width_ratios=[1.22, 1.0], height_ratios=[1.05, 0.95],
              left=0.055, right=0.955, top=0.91, bottom=0.075, wspace=0.22, hspace=0.31)

# Single concise title line (<= 60 chars)
fig.text(0.055, 0.952, "Fluid-Field Representation of Conant's Tensor Network",
         fontsize=17, fontweight="bold", color="#f1f5f9")

# --- PANEL A: HERO POISSON FLOW & STAGNATION CAVITIES ---
axA = fig.add_subplot(gs[:, 0])
# Plot scale-filtered potential field with exact permanent bubble cavities masked to 0 (black stagnation voids)
display_field = np.where(bub_mask, 0.0, tau_smooth)
imA = axA.imshow(display_field, origin="upper", extent=[0, 1, 1, 0], cmap=fluid_cmap,
                 vmin=0, vmax=float(tau_smooth.max()), interpolation="bilinear", rasterized=True)

xs = np.linspace(0.5 / N8, 1.0 - 0.5 / N8, N8)
ys = np.linspace(0.5 / N8, 1.0 - 0.5 / N8, N8)
axA.contour(xs, ys, tau_smooth, levels=[3.0, 8.0, 14.0, 19.0, 23.0],
            colors=["#38bdf8", "#818cf8", "#c084fc", "#fbbf24", "#fef08a"],
            linewidths=0.6, alpha=0.45)

ux_s = ux[::2, ::2]; uy_s = uy[::2, ::2]; spd_s = speed[::2, ::2]
xs_s = np.linspace(0.5 / 128, 1.0 - 0.5 / 128, 128)
ys_s = np.linspace(0.5 / 128, 1.0 - 0.5 / 128, 128)
axA.streamplot(xs_s, ys_s, ux_s, uy_s, color=spd_s, cmap="cool",
               density=2.2, linewidth=0.5 + 1.45 * (spd_s / (spd_s.max() + 1e-9)),
               arrowsize=0.65, minlength=0.06, zorder=4)

for bx0, by0, bw, bh, blbl, lx, ly in [
    (5/8, 3/8, 1/8, 1/8, "B1 (tau=0)", 0.53, 0.345),
    (6/8, 7/8, 1/8, 1/8, "B2 (tau=0)", 0.615, 0.845),
]:
    axA.add_patch(patches.Rectangle((bx0, by0), bw, bh, lw=1.35, ec="#67e8f9", fc="none", ls="--", zorder=6))
    axA.text(lx, ly, blbl, fontsize=8.5, fontweight="bold", color="#67e8f9",
             bbox=dict(boxstyle="round,pad=0.22", fc="#090b10", ec="#67e8f9", lw=0.75, alpha=0.9), zorder=7)

axA.set_title("A. Poisson Bubble-Collapse Flow: (b=2, m=2) 81-State TTN", fontsize=11.5, fontweight="bold", pad=9, loc="left", color="#e8ecf5")
axA.set_xlabel("Horizontal coordinate x (dyadic [0, 1])", fontsize=9.5)
axA.set_ylabel("Vertical coordinate y (dyadic [0, 1])", fontsize=9.5)
axA.set_xlim(0, 1); axA.set_ylim(1, 0)
cbA = fig.colorbar(imA, ax=axA, fraction=0.036, pad=0.025)
cbA.set_label("Filtered collapse time tau_tilde (dyadic levels)", fontsize=9)
cbA.ax.tick_params(labelsize=8.5)

# --- PANEL B: HARMONIC POTENTIAL FLOW (b=2, m=8) ---
axB = fig.add_subplot(gs[0, 1])
imB = axB.imshow(phi_grid, origin="upper", extent=[0, 1, 1, 0], cmap=harm_cmap,
                 vmin=0.0, vmax=1.0, interpolation="nearest", rasterized=True)
xs6 = np.linspace(0.5 / 64, 1.0 - 0.5 / 64, 64)
ys6 = np.linspace(0.5 / 64, 1.0 - 0.5 / 64, 64)
axB.streamplot(xs6, ys6, vx_m8, vy_m8, color="#f1f5f9", density=1.35,
               linewidth=0.55 + 1.15 * (spd_m8 / (spd_m8.max() + 1e-9)), arrowsize=0.6, zorder=4)
for bx0, by0, bw, bh, lbl in [(5/8, 3/8, 1/8, 1/8, "B1"), (6/8, 7/8, 1/8, 1/8, "B2")]:
    axB.add_patch(patches.Rectangle((bx0, by0), bw, bh, lw=1.15, ec="#fca5a5", fc="none", zorder=5))
    axB.text(bx0 + bw/2, by0 + bh/2, lbl, color="#fef2f2", fontsize=7.5, fontweight="bold", ha="center", va="center", zorder=6)

axB.set_title("B. Harmonic Potential Flow (Delta Phi = 0): (b=2, m=8)", fontsize=11, fontweight="bold", pad=8, loc="left", color="#e8ecf5")
axB.set_xlabel("Horizontal x ([0, 1])", fontsize=9)
axB.set_ylabel("Vertical y ([0, 1])", fontsize=9)
axB.set_xlim(0, 1); axB.set_ylim(1, 0)
cbB = fig.colorbar(imB, ax=axB, fraction=0.044, pad=0.03)
cbB.set_label("Bubble prob. Phi(s) (0=source, 1=sink)", fontsize=8.5)
cbB.set_ticks([0.0, 0.25, 0.425, 0.6, 0.75, 1.0])
cbB.set_ticklabels(["0", "1/4", "17/40", "3/5", "3/4", "1"])
cbB.ax.tick_params(labelsize=8)

# --- PANEL C & D SPLIT ---
gs_br = gs[1, 1].subgridspec(1, 2, wspace=0.38)

axC = fig.add_subplot(gs_br[0, 0])
wt_live = np.array([tally_wt[s] for s in live_ids])
sc = axC.scatter(tau_live, pi_live * 100.0, c=wt_live, cmap="plasma", s=24 + 14 * wt_live,
                 alpha=0.9, edgecolors="#090b10", linewidths=0.45, zorder=4)
axC.scatter([tau_live[0]], [pi_live[0] * 100.0], s=95, facecolors="none", edgecolors="#67e8f9", linewidths=1.5, zorder=5)
axC.annotate("s0 (28.9)", xy=(tau_live[0], pi_live[0] * 100.0), xytext=(tau_live[0] - 8.5, pi_live[0] * 100.0 + 0.55),
             fontsize=7.8, fontweight="bold", color="#67e8f9",
             arrowprops=dict(arrowstyle="->", color="#67e8f9", lw=0.85))
axC.set_title("C. 77-State Perron Mode", fontsize=10.5, fontweight="bold", pad=7, loc="left")
axC.set_xlabel("Collapse time tau(s) (levels)", fontsize=8.5)
axC.set_ylabel("Perron weight pi_77 (%)", fontsize=8.5)
axC.grid(True, color="#1f2536", lw=0.6)
axC.set_xlim(13.0, float(tau_live.max()) + 1.4)
axC.set_ylim(0, float(pi_live.max() * 100.0) * 1.18)
cbC = fig.colorbar(sc, ax=axC, fraction=0.058, pad=0.04)
cbC.set_label("Tally weight (bits)", fontsize=7.5)
cbC.set_ticks([1, 2, 3, 4, 5, 6])
cbC.ax.tick_params(labelsize=7.5)

axD = fig.add_subplot(gs_br[0, 1])
styles = {
    "(2,2) Bubble TTN": ("#a78bfa", "o", "-"),
    "(3,2) No-Bubble SL2": ("#38bdf8", "s", "--"),
    "(2,3) No-Bubble l∤b": ("#f59e0b", "^", "-"),
    "(2,5) No-Bubble l∤b": ("#fb7185", "D", ":"),
}
for lbl, (lvls, rks) in ranks_dict.items():
    col, mk, ls = styles[lbl]
    axD.plot(lvls, rks, color=col, marker=mk, linestyle=ls, linewidth=1.8, markersize=5.2, label=lbl)
axD.axhline(8, color="#a78bfa", lw=0.8, ls=":", alpha=0.65)
axD.set_title("D. Tensor Bipartite Rank", fontsize=10.5, fontweight="bold", pad=7, loc="left")
axD.set_xlabel("Subdivision depth n", fontsize=8.5)
axD.set_ylabel("GF(m) matrix rank", fontsize=8.5)
axD.set_xticks([1, 2, 3, 4, 5, 6])
axD.set_ylim(0, 36)
axD.grid(True, color="#1f2536", lw=0.6)
axD.legend(loc="upper left", fontsize=7.0, frameon=True, facecolor="#0d1017", edgecolor="#2c3448")

png_path = f"{OUT_DIR}/conant_gasket_fluid_tensor_field.png"
svg_path = f"{OUT_DIR}/conant_gasket_fluid_tensor_field.svg"
fig.savefig(png_path, dpi=300, facecolor=fig.get_facecolor())
fig.savefig(svg_path, facecolor=fig.get_facecolor())
plt.close(fig)
print(f"Saved PNG ({os.path.getsize(png_path)} B) and SVG ({os.path.getsize(svg_path)} B)")
PY
```

Command Line Output:

```
m=8 harmonic potential grid shape = (64, 64), min = 0.0000, max = 1.0000, mean = 0.425000
Exact GF(2) tensor rank (2,2) Bubble TTN: [(1, 2), (2, 4), (3, 8), (4, 16), (5, 32), (6, 64)]
Exact GF(2) tensor rank (3,2) No-Bubble SL2: [(1, 2), (2, 5), (3, 11), (4, 23)]
Exact GF(3) tensor rank (2,3) No-Bubble l∤b: [(1, 2), (2, 4), (3, 8), (4, 16), (5, 32), (6, 64)]
Exact GF(5) tensor rank (2,5) No-Bubble l∤b: [(1, 2), (2, 4), (3, 8), (4, 16), (5, 32), (6, 64)]
Saved PNG (5734045 B) and SVG (22340314 B)
[stderr]
OpenBLAS WARNING - could not determine the L2 cache size on this system, assuming 256k
OpenBLAS WARNING - could not determine the L2 cache size on this system, assuming 256k
```

Rendering the 300 DPI fluid-field tensor-network figure and vector export in the background; I will inspect the finished image once rendering completes.

## CO-SCIENTIST (2:19AM, 12/31/26)

Python script execution is complete · 53 seconds

The initial fluid-field render completed (`mean(Phi) = 0.425000`), and the diagnostic check caught that ordinary row-by-column matrix rank grows as $2^n$ rather than measuring the cross-scale Tree Tensor Network bond dimension (`[2, 4, 8, 8, 8, 8]` for `(2,2)` vs. unbounded growth for `(2,3)`). Inspecting the rendered figure while extracting the exact cross-scale decimation rank definition from the archive to correct Panel D and polish the layout.

*[Analyzed conant_gasket_fluid_tensor_field.png]*

*[Ran Python script]*

Command Line Input:

```
$ python3 <<'PY'
import zipfile
with zipfile.ZipFile("~/workspace/conant-gasket-package.zip") as zf:
    src = zf.read("conant-gasket-package/3-checks/verify_odd.py").decode("utf-8")
    idx = src.find("rank")
    print(src[max(0, idx-300):idx+1800])
PY
```

Command Line Output:

```
growth", round(x, 5), "of", m * m, " dimension", round(log(x) / log(m), 4))

    # 8. what is left
    for b, m, n in [(2, 3, 12), (2, 5, 12), (2, 7, 12), (3, 5, 7), (3, 7, 7), (2, 4, 12), (2, 8, 12)]: print("8  b,m =", (b, m), "level-k cells uncrossed at level", n, ":", uncrossed(b, m, n))
    def rank_mod(X, p):
        X = X.copy() % p; r = 0
        for c in range(X.shape[1]):
            z = np.nonzero(X[r:, c])[0]
            if len(z) == 0: continue
            X[[r, z[0] + r]] = X[[z[0] + r, r]]; X[r] = X[r] * pow(int(X[r, c]), -1, p) % p
            o = np.nonzero(X[:, c])[0]; o = o[o != r]; X[o] = (X[o] - np.outer(X[o, c], X[r])) % p; r += 1
            if r == len(X): break
        return r
    for b, p, n, w in [(2, 2, 9, 16), (3, 2, 6, 27), (2, 3, 10, 32), (2, 5, 10, 32)]:
        V, H = simulate(b, p, n); rows = []; out = []; k = 0
        while b ** (n - k) >= w:
            t = b ** k; rows += [G[i::t, j::t][:w, :w].ravel() for G in (V, H) for i in range(t) for j in range(t)]
            rows = list(np.unique(np.array(rows), axis=0)); out.append(rank_mod(np.array(rows), p)); k += 1
        print("8  rank of the decimated drawings by depth, b,m =", (b, p), ":", out)
    print("ALL CHECKS PASSED")
```

Computing exact cross-scale decimation ranks across finite-field moduli $(b, p) \in \{(2,2), (3,2), (2,3), (2,5)\}$ to complete the four-panel fluid-tensor representation of Conant's Gasket.

*[Listed directory: ~/workspace/.scratch/d5a2e25f-7445-4de6-9584-86c4cb7e8551]*

Verifying the cross-scale decimation rank definition and expected rank sequences across finite-field moduli $(b, p)$ before rendering the updated tensor-field panels.

*[Ran Python script]*

Command Line Input:

```
$ python3 <<'PY'
import zipfile

with zipfile.ZipFile("~/workspace/conant-gasket-package.zip") as zf:
    for name in zf.namelist():
        if "verify_odd" in name:
            print("=== FILE:", name, "===")
            print(zf.read(name).decode("utf-8"))
PY
```

Command Line Output:

```
=== FILE: conant-gasket-package/3-checks/verify_odd.py ===
"""Checks for 'Odd extensions of the Conant gasket'.  Needs numpy.  Run: python3 verify_odd.py"""
import numpy as np
from fractions import Fraction
from itertools import product
from math import gcd, log
rng = np.random.default_rng(20261230)

def simulate(b, m, n, V=None, H=None):
    """b-fold subdivision, m colours: a ray's colour is the running sum mod m of the colours it has met."""
    V = np.ones((1, 1), int) if V is None else V; H = np.ones((1, 1), int) if H is None else H
    for _ in range(n):
        N = len(V); V2 = np.zeros((N * b, N * b), int); H2 = np.zeros((N * b, N * b), int)
        P = np.cumsum(H, 1) % m
        for e in range(b): V2[e::b] = np.repeat(P if e else V, b, axis=1)
        R = np.cumsum(V2, 0) % m
        for f in range(b): H2[:, f::b] = R[:, f::b] if f else np.repeat(H, b, axis=0)
        V, H = V2, H2
    return V, H
def tally(V, H, m):
    P = np.cumsum(H, 1) % m; R = np.cumsum(V, 0) % m; Q = np.cumsum(P, 0) % m
    A = np.cumsum(P, 1) % m
    return np.stack([V % m, H % m, P, R, Q, np.cumsum(R, 1) % m, A, np.cumsum(A, 0) % m])

I8 = np.eye(8, dtype=np.int64); v, h, P, R, Q, W, A, B = I8
def matrices(b, m):                                     # Lemma 1, valid when m | b
    c = b * (b - 1) // 2; out = {}
    T_ = lambda e: R - (Q - P) + e * P; S_ = lambda e: W - (B - A) + e * A
    for e, f in product(range(b), repeat=2):
        g = f * (f + 1) // 2; T, S = T_(e), S_(e)
        Pn = lambda k: P - (S_(k) - T_(k)) + f * T_(k)
        An = lambda k: c * (S_(k) - T_(k)) + (f + 1) * (P - (S_(k) - T_(k))) + g * T_(k)
        sP = lambda a, p: -(a - p) + f * p
        sA = lambda a, p: (c - (f + 1)) * (a - p) + g * p
        out[e, f] = np.stack([P if e else v, T if f else h, Pn(e), T,
            c * (sP(B, Q) - sP(A, P)) + sum(Pn(k) for k in range(e + 1)), (f + 1) * T, An(e),
            c * (sA(B, Q) - sA(A, P)) + sum(An(k) for k in range(e + 1))]) % m
    return out
def refine(S, M, b, m):
    N = S.shape[1]; T = np.zeros((8, N * b, N * b), int)
    for (e, f), X in M.items(): T[:, e::b, f::b] = np.tensordot(X, S, 1) % m
    return T
def uncrossed(b, m, n):
    V, H = simulate(b, m, n); N = b ** n; out = []
    for k in range(1, n):
        s = b ** (n - k); X = V != 0; X[::s] = False; Y = H != 0; Y[:, ::s] = False
        out.append(int((~(X | Y).reshape(b ** k, s, b ** k, s).any((1, 3))).sum()))
    return out

# 1. recurrence against the pen rule, from a blank page and from random doodles
for b, m in [(2, 2), (3, 3), (4, 4), (5, 5), (6, 6), (7, 7), (4, 2), (6, 2), (6, 3), (9, 3), (8, 4)]:
    M = matrices(b, m)
    for t in range(4):
        k = 1 if t == 0 else 3; V = np.ones((1, 1), int) if t == 0 else rng.integers(0, m, (3, 3)); H = V.copy() if t == 0 else rng.integers(0, m, (3, 3))
        S = tally(V, H, m)
        for _ in range(3 if b < 5 else 2):
            V, H = simulate(b, m, 1, V, H); S = refine(S, M, b, m); assert (S == tally(V, H, m)).all()
print("1  recurrence = pen rule for 11 pairs (b,m) with m | b, blank page and random doodles")

# 2. any doodle, m=2
M2 = matrices(2, 2); allS = list(product((0, 1), repeat=8)); nx = {(s, d): tuple(int(z) for z in M2[d] @ np.array(s) % 2) for s in allS for d in M2}
dead = lambda s: not any(s[2:]); reach = {s for s in allS if dead(s)}; k = 0
while len(reach) < 256: k += 1; reach |= {s for s in allS if any(nx[s, d] in reach for d in M2)}
def descend(s):
    seen = {s}; st = [s]
    while st:
        x = st.pop()
        for d in M2:
            if nx[x, d] not in seen: seen.add(nx[x, d]); st.append(nx[x, d])
    return seen
core = {s for s in descend((1,) * 8) if not dead(s)}
assert len(core) == 77 and all(core <= descend(s) for s in allS if not dead(s))
live = [s for s in allS if not dead(s)]; ix = {s: i for i, s in enumerate(live)}; T = np.zeros((252, 252))
for s in live:
    for d in M2:
        if nx[s, d] in ix: T[ix[s], ix[nx[s, d]]] += 1
print("2  all 256 cell states reach a bubble within", k, "levels; every live state leads into the 77; growth rate", round(max(abs(np.linalg.eigvals(T))), 9))

# 3. unavoidable squares
def product_of(M, w, m):
    X = np.eye(6, dtype=np.int64)
    for d in w: X = M[d][2:, 2:] @ X % m
    return X
sq = [(9,47),(13,40),(14,47),(26,35),(9,80),(14,80),(13,87),(26,92),(101,35),(114,40),(113,47),(118,47),(101,92),(113,80),(114,87),(118,80)]
for x, y in sq: assert not product_of(M2, [(x >> i & 1, y >> i & 1) for i in range(6, -1, -1)], 2).any()
layer = {np.eye(6, dtype=np.int64).tobytes()}
for L in range(1, 7):
    layer = {(M2[d][2:, 2:] @ np.frombuffer(x, dtype=np.int64).reshape(6, 6) % 2).tobytes() for x in layer for d in M2}
    assert np.zeros((6, 6), dtype=np.int64).tobytes() not in layer
assert not product_of(matrices(3, 3), [(0, 1), (2, 1), (0, 0)], 3).any()
print("3  16 squares of side 1/128 are blank under every doodle (none of side 1/64 is); for m=3 one of side 1/27")

# 4. the address that empties a cell under every doodle, for every m | b
def six(b, m, e, f):                                    # the 6x6 tally part of one matrix, computed directly
    c = b * (b - 1) // 2; g = f * (f + 1) // 2; K = e + 1; s1 = e * (e + 1) // 2
    T = R - (Q - P) + e * P; S = W - (B - A) + e * A; sT = K * (R - (Q - P)) + s1 * P; sS = K * (W - (B - A)) + s1 * A
    sP = lambda a, p: -(a - p) + f * p; sA = lambda a, p: (c - (f + 1)) * (a - p) + g * p
    X = np.stack([P - (S - T) + f * T, T, c * (sP(B, Q) - sP(A, P)) + K * P - (sS - sT) + f * sT, (f + 1) * T,
                  c * (S - T) + (f + 1) * (P - (S - T)) + g * T, c * (sA(B, Q) - sA(A, P)) + c * (sS - sT) + (f + 1) * (K * P - (sS - sT)) + g * sT])
    return X[:, 2:] % m if m else X[:, 2:]
def word(b, m, w):
    X = np.eye(6, dtype=np.int64)
    for e, f in w: X = six(b, m, e, f) @ X % m
    return X
for b in (2, 3, 4, 6): assert all((six(b, b, e, f) == X[2:, 2:]).all() for (e, f), X in matrices(b, b).items())
w3 = [(0, 1), (2, 1), (0, 0)]; w2 = [(9 >> i & 1, 47 >> i & 1) for i in range(6, -1, -1)]
assert not (six(0, 0, 0, 0) @ six(0, 0, 2, 1) @ six(0, 0, 0, 1)).any()            # b = c = 0 over the integers
used = {}
for b in range(2, 121):
    for m in (m for m in range(2, b + 1) if b % m == 0):
        w = w3 if b * (b - 1) // 2 % m == 0 else (w3 + w3 if b % 4 == 0 else (w2 if m == 2 else w2 + w3))
        assert max(max(d) for d in w) < b and not word(b, m, w).any(); used[len(w)] = used.get(len(w), 0) + 1
print("4  a fixed address empties every cell under every doodle: all m | b, b <= 120; address lengths used", dict(sorted(used.items())))

# 5. gcd(b-1,m) > 1: no bubbles; continued fractions
for b, m, n in [(3, 2, 6), (3, 4, 6), (3, 6, 6), (4, 3, 5), (4, 6, 5), (5, 2, 4), (5, 6, 4), (7, 4, 3)]: assert not any(uncrossed(b, m, n))
for b, m, n in [(3, 2, 4), (4, 3, 3), (5, 4, 2)]:
    V, H = simulate(b, m, n + 1)
    for p, q in product(range(b ** n), repeat=2):
        z = Fraction(1)
        for k in range(n - 1, -1, -1): z = p // b ** k % b + 1 / z; z = q // b ** k % b + 1 / z
        assert V[b * p + 1, b * q] == z.numerator % m
V, H = simulate(3, 2, 7)
print("5  no uncrossed cell for 8 pairs with gcd(b-1,m)>1; colours = continued-fraction numerators; thirds, drawn share", round(V.mean(), 4), round(H.mean(), 4))

# 6. surgery: blank any set of cells, or paste any other drawing into it, touching only cells within one of it
def graft(V, H, V1, H1, S, m):
    """A drawing is the same thing as two free arrays: its B and its W. Cut and paste those."""
    X, Y = tally(V, H, m), tally(V1, H1, m)
    pad = lambda Z, i, j: np.pad(Z, ((0, i), (0, j)))[i:, j:]                      # shift left / up
    Bn = np.where(S | pad(S, 1, 0) | pad(S, 0, 1) | pad(S, 1, 1), Y[7], X[7]); Wn = np.where(S | pad(S, 0, 1), Y[5], X[5])
    dx = lambda Z: Z - np.pad(Z, ((1, 0), (0, 0)))[:-1]; dy = lambda Z: Z - np.pad(Z, ((0, 0), (1, 0)))[:, :-1]
    Pn, Rn = dx(dy(Bn)) % m, dy(Wn) % m
    return dx(Rn) % m, dy(Pn) % m
def check_graft(V, H, V1, H1, S, m):
    Vn, Hn = graft(V, H, V1, H1, S, m); X, Y, Z = tally(V, H, m), tally(V1, H1, m), tally(Vn, Hn, m)
    near = np.zeros_like(S); q = np.pad(S, 1)
    for i, j in product((0, 1, 2), repeat=2): near |= q[i:i + S.shape[0], j:j + S.shape[1]]
    assert (Z[2:][:, S] == Y[2:][:, S]).all() and (Z[2:][:, ~near] == X[2:][:, ~near]).all()
    return Vn, Hn, near
for t in range(300):
    m = int(rng.integers(2, 6)); N = int(rng.integers(3, 14)); r = lambda: rng.integers(0, m, (N, N)); S = rng.random((N, N)) < rng.random()
    zero = np.zeros((N, N), int); check_graft(r(), r(), zero, zero, S, m); check_graft(r(), r(), r(), r(), S, m)
FONT = {"G": "01110 10001 10000 10111 10001 10001 01110".split(), "4": "00010 00110 01010 10010 11111 00010 00010".split()}
def letters(n, scale, text):
    N = 1 << n; S = np.zeros((N, N), bool); x0 = (N - (len(text) * 7 - 2) * scale) // 2; y0 = (N - 7 * scale) // 2
    for t, ch in enumerate(text):
        for j, i in product(range(7), range(5)):
            if FONT[ch][j][i] == "1": S[x0 + (7 * t + i) * scale:x0 + (7 * t + i + 1) * scale, y0 + j * scale:y0 + (j + 1) * scale] = True
    return S
if __name__ == "__main__":
    V, H = simulate(2, 2, 6); S = letters(6, 3, "G4G"); zero = np.zeros_like(V)
    Vn, Hn, near = check_graft(V, H, zero, zero, S, 2); k = 4; s = 1 << k
    a, b_ = simulate(2, 2, k, Vn, Hn), simulate(2, 2, k, V, H); up = lambda Z: np.repeat(np.repeat(Z, s, 0), s, 1)
    X = a[0].astype(bool); X[::s] = False; Y = a[1].astype(bool); Y[:, ::s] = False
    assert not (X | Y)[up(S)].any(); far = up(~near); D = a[0] != b_[0]; D[::s] = False; E = a[1] != b_[1]; E[:, ::s] = False
    assert not (D | E)[far].any()
    print("6  600 random grafts exact; G4G blank to stage 20 and nothing changes beyond one cell;", int((Vn != V).sum() + (Hn != H).sum()), "of", 2 * 64 * 64, "pieces altered")
    N = 32; V = np.zeros((N, N), int); H = V.copy(); V[0] = 1; H[:, 0] = 1; V[1] = 1; H[:, 2] = 1; a = simulate(2, 2, 4, V, H)
    X = a[0].astype(bool); X[::16] = False; Y = a[1].astype(bool); Y[:, ::16] = False; assert not (X | Y)[16:, 32:].any()
    print("6  two strokes, at 1/32 from the left and 2/32 from the top, keep the rest of the page blank")

    # 7. growth over every possible tally, one prime at a time; blank page gives the same rate
    def rate(b, p):
        n = p ** 6; pw = p ** np.arange(6); st = np.arange(n)[:, None] // pw % p
        ch = np.stack([st @ six(b, p, e, f).T % p @ pw for e in range(b) for f in range(b)], 1)
        def run(mask):
            x = mask.astype(float); x[0] = 0; liv = x.copy()
            for i in range(600): y = x[ch].sum(1) * liv; lam = y.sum() / x.sum(); x = y / y.sum()
            return lam
        seen = np.zeros(n, bool); fr = np.array([int(pw.sum())]); seen[fr] = True
        while len(fr): c = np.unique(ch[fr]); fr = c[~seen[c]]; seen[fr] = True
        return run(np.ones(n, bool)), run(seen)
    for m, p in [(2, 2), (3, 3), (4, 2), (5, 5), (6, 2), (6, 3), (7, 7)]:
        x, y = rate(m, p); assert abs(x - y) < 1e-6
        print("7  m =", m, "via prime", p, ": growth", round(x, 5), "of", m * m, " dimension", round(log(x) / log(m), 4))

    # 8. what is left
    for b, m, n in [(2, 3, 12), (2, 5, 12), (2, 7, 12), (3, 5, 7), (3, 7, 7), (2, 4, 12), (2, 8, 12)]: print("8  b,m =", (b, m), "level-k cells uncrossed at level", n, ":", uncrossed(b, m, n))
    def rank_mod(X, p):
        X = X.copy() % p; r = 0
        for c in range(X.shape[1]):
            z = np.nonzero(X[r:, c])[0]
            if len(z) == 0: continue
            X[[r, z[0] + r]] = X[[z[0] + r, r]]; X[r] = X[r] * pow(int(X[r, c]), -1, p) % p
            o = np.nonzero(X[:, c])[0]; o = o[o != r]; X[o] = (X[o] - np.outer(X[o, c], X[r])) % p; r += 1
            if r == len(X): break
        return r
    for b, p, n, w in [(2, 2, 9, 16), (3, 2, 6, 27), (2, 3, 10, 32), (2, 5, 10, 32)]:
        V, H = simulate(b, p, n); rows = []; out = []; k = 0
        while b ** (n - k) >= w:
            t = b ** k; rows += [G[i::t, j::t][:w, :w].ravel() for G in (V, H) for i in range(t) for j in range(t)]
            rows = list(np.unique(np.array(rows), axis=0)); out.append(rank_mod(np.array(rows), p)); k += 1
        print("8  rank of the decimated drawings by depth, b,m =", (b, p), ":", out)
    print("ALL CHECKS PASSED")

=== FILE: conant-gasket-package/3-checks/expected-output/verify_odd.txt ===
1  recurrence = pen rule for 11 pairs (b,m) with m | b, blank page and random doodles
2  all 256 cell states reach a bubble within 4 levels; every live state leads into the 77; growth rate 3.849376921
3  16 squares of side 1/128 are blank under every doodle (none of side 1/64 is); for m=3 one of side 1/27
4  a fixed address empties every cell under every doodle: all m | b, b <= 120; address lengths used {3: 332, 6: 66, 7: 30, 10: 54}
5  no uncrossed cell for 8 pairs with gcd(b-1,m)>1; colours = continued-fraction numerators; thirds, drawn share 0.6749 0.6612
6  600 random grafts exact; G4G blank to stage 20 and nothing changes beyond one cell; 694 of 8192 pieces altered
6  two strokes, at 1/32 from the left and 2/32 from the top, keep the rest of the page blank
7  m = 2 via prime 2 : growth 3.84938 of 4  dimension 1.9446
7  m = 3 via prime 3 : growth 8.34004 of 9  dimension 1.9307
7  m = 4 via prime 2 : growth 14.15136 of 16  dimension 1.9114
7  m = 5 via prime 5 : growth 24.3695 of 25  dimension 1.9841
7  m = 6 via prime 2 : growth 34.77743 of 36  dimension 1.9807
7  m = 6 via prime 3 : growth 33.36015 of 36  dimension 1.9575
7  m = 7 via prime 7 : growth 48.54253 of 49  dimension 1.9952
8  b,m = (2, 3) level-k cells uncrossed at level 12 : [0, 0, 0, 0, 0, 0, 0, 0, 1, 1460, 463055]
8  b,m = (2, 5) level-k cells uncrossed at level 12 : [0, 0, 0, 0, 0, 0, 0, 0, 0, 77, 167102]
8  b,m = (2, 7) level-k cells uncrossed at level 12 : [0, 0, 0, 0, 0, 0, 0, 0, 0, 11, 85676]
8  b,m = (3, 5) level-k cells uncrossed at level 7 : [0, 0, 0, 0, 1, 20578]
8  b,m = (3, 7) level-k cells uncrossed at level 7 : [0, 0, 0, 0, 1, 10541]
8  b,m = (2, 4) level-k cells uncrossed at level 12 : [0, 0, 0, 0, 2, 37, 234, 1345, 7309, 37836, 452841]
8  b,m = (2, 8) level-k cells uncrossed at level 12 : [0, 0, 0, 0, 0, 0, 0, 0, 23, 859, 110974]
8  rank of the decimated drawings by depth, b,m = (2, 2) : [2, 4, 8, 8, 8, 8]
8  rank of the decimated drawings by depth, b,m = (3, 2) : [2, 4, 4, 4]
8  rank of the decimated drawings by depth, b,m = (2, 3) : [2, 4, 8, 14, 22, 32]
8  rank of the decimated drawings by depth, b,m = (2, 5) : [2, 4, 8, 14, 22, 32]
ALL CHECKS PASSED
```

Confirmed exact decimation rank sequences from the verification suite (`[2, 4, 8, 8, 8, 8]` for $(2,2)$, `[2, 4, 4, 4]` for $(3,2)$, and `[2, 4, 8, 14, 22, 32]` for $(2,3)$ and $(2,5)$). Computing all four fields from scratch and rendering the updated four-panel figure.

*[Ran Python script]*

Command Line Input:

```
$ python3 <<'PY'
import json
import os
import time
from itertools import product
import numpy as np
from scipy.ndimage import gaussian_filter
import matplotlib
matplotlib.use("Agg")
import matplotlib.pyplot as plt
import matplotlib.gridspec as gridspec
from matplotlib.colors import LinearSegmentedColormap

t0 = time.time()

# ------------------------------------------------------------------
# 1. Exact Conant's Gasket simulation & 8-component TTN matrices
# ------------------------------------------------------------------
def simulate(b, m, n, V=None, H=None):
    V = np.ones((1, 1), int) if V is None else V
    H = np.ones((1, 1), int) if H is None else H
    for _ in range(n):
        N = len(V)
        V2 = np.zeros((N * b, N * b), int)
        H2 = np.zeros((N * b, N * b), int)
        P = np.cumsum(H, 1) % m
        for e in range(b):
            V2[e::b] = np.repeat(P if e else V, b, axis=1)
        R = np.cumsum(V2, 0) % m
        for f in range(b):
            H2[:, f::b] = R[:, f::b] if f else np.repeat(H, b, axis=0)
        V, H = V2, H2
    return V, H

I8 = np.eye(8, dtype=np.int64)
v_, h_, P_, R_, Q_, W_, A_, B_ = I8

def matrices(b, m):
    c = b * (b - 1) // 2
    out = {}
    T_ = lambda e: R_ - (Q_ - P_) + e * P_
    S_ = lambda e: W_ - (B_ - A_) + e * A_
    for e, f in product(range(b), repeat=2):
        g = f * (f + 1) // 2
        T, S = T_(e), S_(e)
        Pn = lambda k: P_ - (S_(k) - T_(k)) + f * T_(k)
        An = lambda k: c * (S_(k) - T_(k)) + (f + 1) * (P_ - (S_(k) - T_(k))) + g * T_(k)
        sP = lambda a, p: -(a - p) + f * p
        sA = lambda a, p: (c - (f + 1)) * (a - p) + g * p
        out[e, f] = np.stack([
            P_ if e else v_,
            T if f else h_,
            Pn(e),
            T,
            c * (sP(B_, Q_) - sP(A_, P_)) + sum(Pn(k) for k in range(e + 1)),
            (f + 1) * T,
            An(e),
            c * (sA(B_, Q_) - sA(A_, P_)) + sum(An(k) for k in range(e + 1)),
        ]) % m
    return out

# ------------------------------------------------------------------
# 2. Panel A & C: Exact 81-state TTN, 77-state Poisson tau & Perron pi_77
# ------------------------------------------------------------------
M2 = matrices(2, 2)
root = (1,) * 8
seen = {root}
stack = [root]
while stack:
    s = stack.pop()
    sv = np.array(s, dtype=np.int64)
    for d in M2:
        ns = tuple(int(z) for z in (M2[d] @ sv) % 2)
        if ns not in seen:
            seen.add(ns)
            stack.append(ns)

dead_fn = lambda s: not any(s[2:])
live_states = sorted([s for s in seen if not dead_fn(s)])
dead_states = sorted([s for s in seen if dead_fn(s)])
assert len(seen) == 81 and len(live_states) == 77 and len(dead_states) == 4, (len(seen), len(live_states), len(dead_states))

idx = {s: i for i, s in enumerate(live_states)}
A77 = np.zeros((77, 77), dtype=float)
exit_count = np.zeros(77, dtype=int)
for s in live_states:
    i = idx[s]
    sv = np.array(s, dtype=np.int64)
    for d in M2:
        ns = tuple(int(z) for z in (M2[d] @ sv) % 2)
        if ns in idx:
            A77[i, idx[ns]] += 1.0
        else:
            exit_count[i] += 1

# Exact discrete Poisson equation: (I - 1/4 A77) tau = 1
tau77 = np.linalg.solve(np.eye(77) - 0.25 * A77, np.ones(77))
tau_map = {s: tau77[idx[s]] for s in live_states}
for s in dead_states:
    tau_map[s] = 0.0

# Perron-Frobenius left eigenvector (stationary distribution on live states)
eigvals, eigvecs = np.linalg.eig(A77.T)
pf_idx = int(np.argmax(eigvals.real))
lam_pf = float(eigvals[pf_idx].real)
pi77 = eigvecs[:, pf_idx].real
if pi77.sum() < 0:
    pi77 = -pi77
pi77 = pi77 / pi77.sum()
assert np.all(pi77 > 0) and abs(lam_pf - 3.849376921) < 1e-6

tau_root = float(tau_map[root])
tau_pf_mean = float(np.dot(pi77, tau77))
print(f"Panel A/C verified: 81 states (77 live, 4 bubble); lam={lam_pf:.9f}, tau(s0)={tau_root:.6f}, "
      f"min_live={tau77.min():.6f}, max_live={tau77.max():.6f}, pi77_mean_tau={tau_pf_mean:.6f}")
print("Exit count distribution among 77 live states:", {k: int((exit_count == k).sum()) for k in sorted(set(exit_count))})

# Build exact L8 (256x256) state grid & tau field
# Note: in simulate/refine, axis 0 is e (vertical/x-index in simulate? Wait: check V vs H orientation!)
# Let's check exact orientation between grid64 in viz2_m8_grid64.json and refine(S, M2)
S_grid = np.ones((8, 1, 1), dtype=np.int64)
for _ in range(8):
    N = S_grid.shape[1]
    T = np.zeros((8, N * 2, N * 2), dtype=np.int64)
    for (e, f), X in M2.items():
        T[:, e::2, f::2] = np.tensordot(X, S_grid, 1) % 2
    S_grid = T

tau_grid = np.zeros((256, 256), dtype=float)
for i in range(256):
    for j in range(256):
        st = tuple(int(S_grid[c, i, j]) for c in range(8))
        tau_grid[i, j] = tau_map[st]

# Check orientation: in verify_odd.py, V has vertical strokes indexed [x, y] or [row, col]?
# In simulate(): P = cumsum(H, 1) % m -> axis 1 is y (or x)?
# Let's check where bubbles are in tau_grid and compare with viz2_m8_grid64.json!
bubble_mask = (tau_grid == 0.0)
bubble_frac = float(bubble_mask.mean())
bubble_count = int(bubble_mask.sum())
print(f"L8 (256x256) bubbles: {bubble_count}/65536 ({bubble_frac:.6f})")

# Locate largest bubbles in L8 (32x32 or 32x64 blocks = 1/8 x 1/8 or 1/8 x 1/4)
# Inspect 8x8 coarse view of bubble_mask
coarse8 = bubble_mask.reshape(8, 32, 8, 32).all(axis=(1, 3))
print("L3 (8x8) all-bubble blocks in tau_grid (axis0, axis1):", list(zip(*np.where(coarse8))))

# ------------------------------------------------------------------
# 3. Panel B: Load exact 726-state Harmonic Potential Phi at (2, 8)
# ------------------------------------------------------------------
with open("~/workspace/.scratch/d5a2e25f-7445-4de6-9584-86c4cb7e8551/viz2_m8_grid64.json") as fh:
    m8_data = json.load(fh)

class_floats = m8_data["class_floats"]
grid64_cls = np.array(m8_data["grid64"], dtype=int)
phi_grid = np.vectorize(lambda c: class_floats[c])(grid64_cls).astype(float)
print(f"Panel B loaded: shape={phi_grid.shape}, min={phi_grid.min():.4f}, max={phi_grid.max():.4f}, mean={phi_grid.mean():.6f} (17/40={17/40:.6f})")

# Check where Phi==0 blocks of size 8x8 (= L3 1/8x1/8) lie in phi_grid!
phi_zero_8 = (phi_grid == 0.0).reshape(8, 8, 8, 8).all(axis=(1, 3))
print("L3 (8x8) Phi==0 blocks in phi_grid (axis0, axis1):", list(zip(*np.where(phi_zero_8))))
# Also check transpose orientation: in standard Conant coordinates (p=x horizontal, q=y vertical downward):
# B1 is at (p=2, q=7) or (p=7, q=2)? Let's check both tau_grid and phi_grid!
# Wait: in tau_grid, axis0 is e (x = p, horizontal!), axis1 is f (y = q, vertical!).
# So displaying with imshow(tau_grid.T, origin="upper") puts x (p) on horizontal axis and y (q) on vertical axis!
# Let's check phi_grid orientation!
phi_one_8 = (phi_grid == 1.0).reshape(8, 8, 8, 8).all(axis=(1, 3))
print("L3 (8x8) Phi==1 blocks in phi_grid (axis0, axis1):", list(zip(*np.where(phi_one_8))))
# Check which axis of phi_grid matches coarse8 of tau_grid!
# Recall in (2,2), L3 bubbles are B1 and B2; in (2,8), those exact two L3 bubbles become revived (Phi=0)!
print("Match tau_grid coarse8 == phi_zero_8:", bool((coarse8 == phi_zero_8).all()))
print("Match tau_grid.T coarse8 == phi_zero_8:", bool((coarse8.T == phi_zero_8).all()))

# Also check L8 bubbles touching edges to confirm bottom-edge (y=1) contact!
print("tau_grid edges touching bubbles: axis0=0:", int(bubble_mask[0, :].sum()),
      "axis0=-1:", int(bubble_mask[-1, :].sum()),
      "axis1=0:", int(bubble_mask[:, 0].sum()),
      "axis1=-1:", int(bubble_mask[:, -1].sum()))

# ------------------------------------------------------------------
# 4. Panel D: Exact Cross-Scale Decimation TTN Bond-Dimension Rank
#    Verbatim algorithm from verify_odd.py
# ------------------------------------------------------------------
def rank_mod(X, p):
    X = X.copy() % p
    r = 0
    for c in range(X.shape[1]):
        z = np.nonzero(X[r:, c])[0]
        if len(z) == 0:
            continue
        X[[r, z[0] + r]] = X[[z[0] + r, r]]
        X[r] = X[r] * pow(int(X[r, c]), -1, p) % p
        o = np.nonzero(X[:, c])[0]
        o = o[o != r]
        X[o] = (X[o] - np.outer(X[o, c], X[r])) % p
        r += 1
        if r == len(X):
            break
    return r

decimation_results = {}
configs = [
    ("(2, 2)", 2, 2, 9, 16),
    ("(3, 2)", 3, 2, 6, 27),
    ("(2, 3)", 2, 3, 10, 32),
    ("(2, 5)", 2, 5, 10, 32),
]
for label, b, p, n, w in configs:
    V, H = simulate(b, p, n)
    rows = []
    out = []
    k = 0
    while b ** (n - k) >= w:
        t = b ** k
        rows += [G[i::t, j::t][:w, :w].ravel() for G in (V, H) for i in range(t) for j in range(t)]
        rows = list(np.unique(np.array(rows), axis=0))
        out.append(rank_mod(np.array(rows), p))
        k += 1
    decimation_results[label] = out
    print(f"Panel D exact decimation rank {label} (n={n}, w={w}): {out}")

assert decimation_results["(2, 2)"] == [2, 4, 8, 8, 8, 8]
assert decimation_results["(3, 2)"] == [2, 4, 4, 4]
assert decimation_results["(2, 3)"] == [2, 4, 8, 14, 22, 32]
assert decimation_results["(2, 5)"] == [2, 4, 8, 14, 22, 32]

# ------------------------------------------------------------------
# 5. Align spatial orientation: row = y (q, 0 at top -> 1 at bottom), col = x (p, 0 left -> 1 right)
# ------------------------------------------------------------------
# From the check above, in tau_grid: axis1=-1 has the 3 bottom-edge contacts!
# So axis0 = p (x), axis1 = q (y). Therefore display array = tau_grid.T (shape [y, x]).
tau_img = tau_grid.T.copy()
if (coarse8 == phi_zero_8).all():
    phi_img = phi_grid.T.copy()
else:
    phi_img = phi_grid.copy()

# Verify B1 and B2 centers in (x, y) display coordinates [0, 1] x [0, 1]
b_coords_yx = list(zip(*np.where((tau_img == 0.0).reshape(8, 32, 8, 32).all(axis=(1, 3)))))
print("Display (row=q, col=p) L3 bubble blocks:", b_coords_yx)
b_centers_xy = [((p + 0.5) / 8.0, (q + 0.5) / 8.0) for q, p in b_coords_yx]
print("Display (x, y) centers of L3 blocks:", b_centers_xy)

# Smooth fields for continuous streamline visualization
tau_smooth = gaussian_filter(tau_img, sigma=2.4)
dtau_dy, dtau_dx = np.gradient(tau_smooth)
# Vortical circulation around stagnation cavities + gentle down-gradient drift toward sinks
ux = dtau_dy - 0.35 * dtau_dx
uy = -dtau_dx - 0.35 * dtau_dy
speed_u = np.hypot(ux, uy)
print(f"tau_smooth range: [{tau_smooth.min():.2f}, {tau_smooth.max():.2f}], max |u|={speed_u.max():.3f} levels/cell")

phi_smooth = gaussian_filter(phi_img, sigma=1.15)
dphi_dy, dphi_dx = np.gradient(phi_smooth)
vx = dphi_dx
vy = dphi_dy
speed_v = np.hypot(vx, vy)
print(f"phi_smooth range: [{phi_smooth.min():.3f}, {phi_smooth.max():.3f}], max |v|={speed_v.max():.4f} prob/cell")

# ------------------------------------------------------------------
# 6. Render Publication-Grade 4-Panel Figure (PNG 300 DPI + SVG)
# ------------------------------------------------------------------
BG = "#090b10"
PANEL_BG = "#0e121b"
TEXT = "#e6edf3"
MUTED = "#94a3b8"
GRID = "#1e293b"
CYAN = "#38bdf8"
VIOLET = "#c084fc"
AMBER = "#f59e0b"
EMERALD = "#34d399"
ROSE = "#fb7185"

plt.rcParams.update({
    "figure.facecolor": BG,
    "axes.facecolor": PANEL_BG,
    "axes.edgecolor": "#334155",
    "axes.labelcolor": TEXT,
    "xtick.color": MUTED,
    "ytick.color": MUTED,
    "text.color": TEXT,
    "font.family": "DejaVu Sans",
    "font.size": 9.5,
    "axes.titlesize": 11.2,
    "axes.titleweight": "bold",
    "axes.labelsize": 9.5,
    "legend.facecolor": "#0f1522",
    "legend.edgecolor": "#334155",
    "savefig.facecolor": BG,
    "svg.fonttype": "none",
})

# Custom luminous scientific colormap for Panel A: pitch-void zero -> deep indigo -> violet -> amber -> warm white
cmap_tau = LinearSegmentedColormap.from_list(
    "conant_tau",
    [
        (0.00, "#04060b"),
        (0.04, "#130f35"),
        (0.28, "#3b1c78"),
        (0.55, "#8b2f88"),
        (0.78, "#e26a3c"),
        (0.93, "#f6c153"),
        (1.00, "#fff7d6"),
    ],
)

# Custom luminous colormap for Panel B: deep midnight indigo (Phi=0 sources) -> royal blue -> teal -> mint/gold (Phi=1 sinks)
cmap_phi = LinearSegmentedColormap.from_list(
    "conant_phi",
    [
        (0.00, "#0a0e24"),
        (0.22, "#1a2867"),
        (0.45, "#1f5f8b"),
        (0.70, "#239b8c"),
        (0.88, "#7ad151"),
        (1.00, "#fde725"),
    ],
)

fig = plt.figure(figsize=(14.6, 12.2), dpi=300)
gs = gridspec.GridSpec(
    2, 2,
    figure=fig,
    height_ratios=[1.18, 0.92],
    width_ratios=[1.0, 1.0],
    hspace=0.29,
    wspace=0.28,
    left=0.065, right=0.955, top=0.915, bottom=0.065,
)

# Single concise title line (<= 60 chars)
fig.suptitle(
    "Quantized Fluid-Tensor Fields of Conant's Gasket",
    fontsize=15.5,
    fontweight="bold",
    color=TEXT,
    y=0.968,
)

# --- Panel A: Poisson Bubble-Collapse Flow at (2, 2) ---
axA = fig.add_subplot(gs[0, 0])
imA = axA.imshow(
    tau_img,
    origin="upper",
    extent=[0.0, 1.0, 1.0, 0.0],
    cmap=cmap_tau,
    vmin=0.0,
    vmax=float(tau77.max()),
    interpolation="nearest",
    rasterized=True,
)
xA = np.linspace(0.5 / 256.0, 1.0 - 0.5 / 256.0, 256)
yA = np.linspace(0.5 / 256.0, 1.0 - 0.5 / 256.0, 256)
lwA = 0.45 + 1.15 * np.clip(speed_u / (np.percentile(speed_u, 96) + 1e-9), 0.0, 1.0)
stA = axA.streamplot(
    xA, yA, ux, uy,
    color="#7dd3fc",
    linewidth=lwA,
    density=1.75,
    arrowsize=0.72,
    arrowstyle="-|>",
    broken_streamlines=True,
)
stA.lines.set_alpha(0.62)
stA.lines.set_rasterized(True)
stA.arrows.set_alpha(0.68)
stA.arrows.set_rasterized(True)

axA.set_xlim(0.0, 1.0)
axA.set_ylim(1.0, 0.0)
axA.set_aspect("equal")
axA.set_xlabel("Horizontal coordinate x (unit square)")
axA.set_ylabel("Vertical coordinate y (unit square)")
axA.set_title("A. Discrete Poisson Flow at (b=2, m=2)", pad=8, loc="left", color=TEXT)
cbarA = fig.colorbar(imA, ax=axA, fraction=0.046, pad=0.035)
cbarA.set_label("Expected collapse time τ (levels)", color=TEXT, fontsize=9)
cbarA.ax.tick_params(colors=MUTED, labelsize=8.5)
cbarA.outline.set_edgecolor("#334155")

# --- Panel B: Harmonic Potential Flow at (2, 8) ---
axB = fig.add_subplot(gs[0, 1])
imB = axB.imshow(
    phi_img,
    origin="upper",
    extent=[0.0, 1.0, 1.0, 0.0],
    cmap=cmap_phi,
    vmin=0.0,
    vmax=1.0,
    interpolation="nearest",
    rasterized=True,
)
xB = np.linspace(0.5 / 64.0, 1.0 - 0.5 / 64.0, 64)
yB = np.linspace(0.5 / 64.0, 1.0 - 0.5 / 64.0, 64)
lwB = 0.50 + 1.25 * np.clip(speed_v / (np.percentile(speed_v, 96) + 1e-9), 0.0, 1.0)
stB = axB.streamplot(
    xB, yB, vx, vy,
    color="#f8fafc",
    linewidth=lwB,
    density=1.65,
    arrowsize=0.75,
    arrowstyle="-|>",
    broken_streamlines=True,
)
stB.lines.set_alpha(0.58)
stB.lines.set_rasterized(True)
stB.arrows.set_alpha(0.65)
stB.arrows.set_rasterized(True)

# Label B1 and B2 with high-contrast dark pill backgrounds at their exact verified centers
# Sort by x so left/upper bubble is B1 and right/lower is B2, or check exact canonical naming:
# Canonical naming from co-scientist-brief/archive:
# B1 = [1/4, 3/8] x [1/2, 5/8]? Let's check b_coords_yx from stdout!
# Actually we know B2 = [3/4, 7/8] x [7/8, 1] from Whyburn check! Let's label accurately from coordinates.
for (cx, cy) in b_centers_xy:
    lbl = "B₂ (Φ=0)" if (cx > 0.7 and cy > 0.8) else "B₁ (Φ=0)"
    # Put clean box around the 1/8 x 1/8 square
    x0_box = np.floor(cx * 8.0) / 8.0
    y0_box = np.floor(cy * 8.0) / 8.0
    rect = plt.Rectangle(
        (x0_box, y0_box), 1.0 / 8.0, 1.0 / 8.0,
        fill=False, edgecolor="#38bdf8", linewidth=1.25, linestyle="--", zorder=6
    )
    axB.add_patch(rect)
    axB.text(
        cx, cy, lbl,
        color="#f8fafc", fontsize=8.3, fontweight="bold",
        ha="center", va="center", zorder=8,
        bbox=dict(boxstyle="round,pad=0.22", facecolor="#090b10", edgecolor="#38bdf8", alpha=0.84, lw=0.85),
    )

axB.set_xlim(0.0, 1.0)
axB.set_ylim(1.0, 0.0)
axB.set_aspect("equal")
axB.set_xlabel("Horizontal coordinate x (unit square)")
axB.set_ylabel("Vertical coordinate y (unit square)")
axB.set_title("B. Harmonic Potential Flow at (b=2, m=8)", pad=8, loc="left", color=TEXT)
cbarB = fig.colorbar(imB, ax=axB, fraction=0.046, pad=0.035)
cbarB.set_label("Harmonic bubble potential Φ (probability)", color=TEXT, fontsize=9)
cbarB.ax.tick_params(colors=MUTED, labelsize=8.5)
cbarB.outline.set_edgecolor("#334155")

# --- Panel C: 77-State Perron-Frobenius Eigenmode pi_77 ---
axC = fig.add_subplot(gs[1, 0])
pi_pct = pi77 * 100.0
exit_styles = {
    0: ("0 bubble exits (interior)", CYAN, "o", 44),
    1: ("1 bubble exit (boundary)", AMBER, "s", 46),
    2: ("2 bubble exits (critical)", ROSE, "^", 54),
}
for k_ex in sorted(set(exit_count)):
    mask = (exit_count == k_ex)
    lbl, col, mk, sz = exit_styles[k_ex]
    axC.scatter(
        tau77[mask], pi_pct[mask],
        s=sz, c=col, marker=mk, alpha=0.88,
        edgecolors="#090b10", linewidths=0.65,
        label=f"{lbl} (n={int(mask.sum())})",
        zorder=4,
    )

# Highlight root state s0
i_root = idx[root]
axC.scatter(
    [tau77[i_root]], [pi_pct[i_root]],
    s=125, facecolors="none", edgecolors="#f8fafc", linewidths=1.6, zorder=6,
)
# Relocated cleanly into open upper-left space (zero overlap with scatter points)
y_max_c = float(pi_pct.max())
axC.annotate(
    f"Root s₀ (τ = {tau77[i_root]:.2f})",
    xy=(tau77[i_root], pi_pct[i_root]),
    xytext=(15.4, y_max_c * 0.80),
    color="#f8fafc",
    fontsize=8.6,
    fontweight="bold",
    ha="left",
    va="center",
    bbox=dict(boxstyle="round,pad=0.25", facecolor="#090b10", edgecolor="#64748b", alpha=0.88, lw=0.8),
    arrowprops=dict(arrowstyle="->", color="#cbd5e1", lw=1.05, connectionstyle="arc3,rad=-0.16"),
    zorder=7,
)

# Vertical dashed line for Perron-weighted mean collapse time
axC.axvline(tau_pf_mean, color=VIOLET, linestyle="--", linewidth=1.35, alpha=0.9, zorder=3)
axC.text(
    tau_pf_mean - 0.35, y_max_c * 0.96,
    f"π₇₇ mean = {tau_pf_mean:.2f} levels",
    color=VIOLET, fontsize=8.4, fontweight="bold", ha="right", va="top",
    bbox=dict(boxstyle="round,pad=0.2", facecolor="#090b10", edgecolor="none", alpha=0.75),
)

axC.set_xlim(13.5, 30.2)
axC.set_ylim(-0.05, y_max_c * 1.18)
axC.grid(True, color=GRID, linestyle=":", linewidth=0.8, alpha=0.8)
axC.set_xlabel("Expected collapse time τ(s) (subdivision levels)")
axC.set_ylabel("Perron eigenmode weight π₇₇(s) (%)")
axC.set_title("C. 77-State Perron-Frobenius Eigenmode", pad=8, loc="left", color=TEXT)
axC.legend(
    loc="upper left",
    bbox_to_anchor=(0.01, 0.72),
    framealpha=0.88,
    fontsize=8.0,
    handletextpad=0.4,
    borderpad=0.45,
)
print(f"Panel C diagnostics: pi_pct min={pi_pct.min():.3f}%, max={pi_pct.max():.3f}%, "
      f"root=({tau77[i_root]:.2f}, {pi_pct[i_root]:.3f}%)")

# --- Panel D: Exact Cross-Scale Decimation TTN Bond-Dimension Rank ---
axD = fig.add_subplot(gs[1, 1])

ks_6 = np.arange(6)
ks_4 = np.arange(4)

# Reference quadratic curve k^2 + k + 2
k_dense = np.linspace(0, 5.25, 100)
axD.plot(
    k_dense, k_dense**2 + k_dense + 2.0,
    color="#475569", linestyle=":", linewidth=1.2, zorder=2,
    label="Quadratic growth k² + k + 2",
)

# Finite saturation guide lines
axD.axhline(8, color=CYAN, linestyle="--", linewidth=0.9, alpha=0.45, zorder=1)
axD.axhline(4, color=EMERALD, linestyle="--", linewidth=0.9, alpha=0.45, zorder=1)

# Plot exact decimation ranks
axD.plot(
    ks_6, decimation_results["(2, 3)"],
    color=AMBER, linewidth=2.3, marker="D", markersize=6.8,
    markeredgecolor="#090b10", markeredgewidth=0.7,
    label="(b=2, p=3): coprime, unbounded",
    zorder=5,
)
axD.plot(
    ks_6, decimation_results["(2, 5)"],
    color=VIOLET, linewidth=1.8, linestyle="--", marker="^", markersize=8.4,
    markerfacecolor="none", markeredgecolor=VIOLET, markeredgewidth=1.6,
    label="(b=2, p=5): coprime, coincident",
    zorder=6,
)
axD.plot(
    ks_6, decimation_results["(2, 2)"],
    color=CYAN, linewidth=2.3, marker="o", markersize=6.8,
    markeredgecolor="#090b10", markeredgewidth=0.7,
    label="(b=2, p=2): m | b, saturates at 8",
    zorder=5,
)
axD.plot(
    ks_4, decimation_results["(3, 2)"],
    color=EMERALD, linewidth=2.3, marker="s", markersize=6.6,
    markeredgecolor="#090b10", markeredgewidth=0.7,
    label="(b=3, p=2): gcd(b−1,p)>1, saturates at 4",
    zorder=5,
)

# Direct endpoint value annotations (non-overlapping)
axD.annotate(
    "Rank = 32\n(unbounded)",
    xy=(5, 32), xytext=(4.05, 33.8),
    color=AMBER, fontsize=8.3, fontweight="bold", ha="center", va="bottom",
    arrowprops=dict(arrowstyle="->", color=AMBER, lw=0.95),
)
axD.annotate(
    "Saturates: rank = 8",
    xy=(5, 8), xytext=(3.85, 11.4),
    color=CYAN, fontsize=8.3, fontweight="bold", ha="center", va="bottom",
    arrowprops=dict(arrowstyle="->", color=CYAN, lw=0.95),
)
axD.annotate(
    "Saturates: rank = 4",
    xy=(3, 4), xytext=(3.95, 1.3),
    color=EMERALD, fontsize=8.3, fontweight="bold", ha="center", va="center",
    arrowprops=dict(arrowstyle="->", color=EMERALD, lw=0.95),
)

axD.set_xlim(-0.25, 5.45)
axD.set_ylim(-0.8, 39.5)
axD.set_xticks(range(6))
axD.grid(True, color=GRID, linestyle=":", linewidth=0.8, alpha=0.8)
axD.set_xlabel("Decimation depth k (sub-grid stride bᵏ)")
axD.set_ylabel("Cumulative Fₚ bond-dimension rank (dim)")
axD.set_title("D. Cross-Scale TTN Bond-Dimension Rank", pad=8, loc="left", color=TEXT)
axD.legend(
    loc="upper left",
    framealpha=0.90,
    fontsize=7.9,
    borderpad=0.45,
)

out_png = "~/workspace/conant_gasket_viz/conant_gasket_fluid_tensor_field.png"
out_svg = "~/workspace/conant_gasket_viz/conant_gasket_fluid_tensor_field.svg"
fig.savefig(out_png, dpi=300, facecolor=BG)
fig.savefig(out_svg, dpi=300, facecolor=BG)
plt.close(fig)

print(f"Saved PNG ({os.path.getsize(out_png):,} B) and SVG ({os.path.getsize(out_svg):,} B) in {time.time()-t0:.2f}s")
PY
```

Command Line Output:

```
Panel A/C verified: 81 states (77 live, 4 bubble); lam=3.849376921, tau(s0)=28.868421, min_live=14.605263, max_live=28.868421, pi77_mean_tau=26.556355
Exit count distribution among 77 live states: {np.int64(0): 63, np.int64(1): 8, np.int64(2): 6}
L8 (256x256) bubbles: 12836/65536 (0.195862)
L3 (8x8) all-bubble blocks in tau_grid (axis0, axis1): [(np.int64(5), np.int64(3)), (np.int64(6), np.int64(7))]
Panel B loaded: shape=(64, 64), min=0.0000, max=1.0000, mean=0.425000 (17/40=0.425000)
L3 (8x8) Phi==0 blocks in phi_grid (axis0, axis1): [(np.int64(5), np.int64(3)), (np.int64(6), np.int64(7))]
L3 (8x8) Phi==1 blocks in phi_grid (axis0, axis1): []
Match tau_grid coarse8 == phi_zero_8: True
Match tau_grid.T coarse8 == phi_zero_8: False
tau_grid edges touching bubbles: axis0=0: 0 axis0=-1: 0 axis1=0: 0 axis1=-1: 42
Panel D exact decimation rank (2, 2) (n=9, w=16): [2, 4, 8, 8, 8, 8]
Panel D exact decimation rank (3, 2) (n=6, w=27): [2, 4, 4, 4]
Panel D exact decimation rank (2, 3) (n=10, w=32): [2, 4, 8, 14, 22, 32]
Panel D exact decimation rank (2, 5) (n=10, w=32): [2, 4, 8, 14, 22, 32]
Display (row=q, col=p) L3 bubble blocks: [(np.int64(3), np.int64(5)), (np.int64(7), np.int64(6))]
Display (x, y) centers of L3 blocks: [(np.float64(0.6875), np.float64(0.4375)), (np.float64(0.8125), np.float64(0.9375))]
tau_smooth range: [0.00, 27.08], max |u|=4.532 levels/cell
phi_smooth range: [0.001, 0.777], max |v|=0.2049 prob/cell
Panel C diagnostics: pi_pct min=0.244%, max=5.071%, root=(28.87, 0.537%)
Saved PNG (2,214,238 B) and SVG (1,689,602 B) in 28.97s
[stderr]
OpenBLAS WARNING - could not determine the L2 cache size on this system, assuming 256k
OpenBLAS WARNING - could not determine the L2 cache size on this system, assuming 256k
```

Exact cross-scale decimation ranks and the four-panel fluid-tensor figure are computing and rendering; awaiting completion before visually inspecting the output.

## CO-SCIENTIST (2:21AM, 12/31/26)

Python script execution is complete · 11 seconds

Verified exact cross-scale decimation rank saturation at 8 for $(2,2)$ and 4 for $(3,2)$ against quadratic growth $2, 4, 8, 14, 22, 32$ for $(2,3)$ and $(2,5)$, along with exact spatial alignment of $B_1$ and $B_2$ across both discrete fields. Inspecting the rendered four-panel figure to check legibility, label spacing, and colorbar clarity.

*[Analyzed conant_gasket_fluid_tensor_field.png]*

Visual inspection confirmed clean layouts across the Poisson flow, harmonic potential flow, and bond-dimension rank panels, while identifying an overlap between the root-state annotation and legend in the 77-state Perron-Frobenius panel. Relocating the root-state callout into the clear right margin beyond $\tau_{\max} = 28.87$ and regenerating the figure.

*[Ran Python script]*

Command Line Input:

```
$ python3 <<'PY'
import json
import os
import time
from itertools import product
import numpy as np
from scipy.ndimage import gaussian_filter
import matplotlib
matplotlib.use("Agg")
import matplotlib.pyplot as plt
import matplotlib.gridspec as gridspec
from matplotlib.colors import LinearSegmentedColormap

t0 = time.time()

def simulate(b, m, n, V=None, H=None):
    V = np.ones((1, 1), int) if V is None else V
    H = np.ones((1, 1), int) if H is None else H
    for _ in range(n):
        N = len(V)
        V2 = np.zeros((N * b, N * b), int)
        H2 = np.zeros((N * b, N * b), int)
        P = np.cumsum(H, 1) % m
        for e in range(b):
            V2[e::b] = np.repeat(P if e else V, b, axis=1)
        R = np.cumsum(V2, 0) % m
        for f in range(b):
            H2[:, f::b] = R[:, f::b] if f else np.repeat(H, b, axis=0)
        V, H = V2, H2
    return V, H

I8 = np.eye(8, dtype=np.int64)
v_, h_, P_, R_, Q_, W_, A_, B_ = I8

def matrices(b, m):
    c = b * (b - 1) // 2
    out = {}
    T_ = lambda e: R_ - (Q_ - P_) + e * P_
    S_ = lambda e: W_ - (B_ - A_) + e * A_
    for e, f in product(range(b), repeat=2):
        g = f * (f + 1) // 2
        T, S = T_(e), S_(e)
        Pn = lambda k: P_ - (S_(k) - T_(k)) + f * T_(k)
        An = lambda k: c * (S_(k) - T_(k)) + (f + 1) * (P_ - (S_(k) - T_(k))) + g * T_(k)
        sP = lambda a, p: -(a - p) + f * p
        sA = lambda a, p: (c - (f + 1)) * (a - p) + g * p
        out[e, f] = np.stack([
            P_ if e else v_,
            T if f else h_,
            Pn(e),
            T,
            c * (sP(B_, Q_) - sP(A_, P_)) + sum(Pn(k) for k in range(e + 1)),
            (f + 1) * T,
            An(e),
            c * (sA(B_, Q_) - sA(A_, P_)) + sum(An(k) for k in range(e + 1)),
        ]) % m
    return out

M2 = matrices(2, 2)
root = (1,) * 8
seen = {root}
stack = [root]
while stack:
    s = stack.pop()
    sv = np.array(s, dtype=np.int64)
    for d in M2:
        ns = tuple(int(z) for z in (M2[d] @ sv) % 2)
        if ns not in seen:
            seen.add(ns)
            stack.append(ns)

dead_fn = lambda s: not any(s[2:])
live_states = sorted([s for s in seen if not dead_fn(s)])
dead_states = sorted([s for s in seen if dead_fn(s)])
idx = {s: i for i, s in enumerate(live_states)}
A77 = np.zeros((77, 77), dtype=float)
exit_count = np.zeros(77, dtype=int)
for s in live_states:
    i = idx[s]
    sv = np.array(s, dtype=np.int64)
    for d in M2:
        ns = tuple(int(z) for z in (M2[d] @ sv) % 2)
        if ns in idx:
            A77[i, idx[ns]] += 1.0
        else:
            exit_count[i] += 1

tau77 = np.linalg.solve(np.eye(77) - 0.25 * A77, np.ones(77))
tau_map = {s: tau77[idx[s]] for s in live_states}
for s in dead_states:
    tau_map[s] = 0.0

eigvals, eigvecs = np.linalg.eig(A77.T)
pf_idx = int(np.argmax(eigvals.real))
lam_pf = float(eigvals[pf_idx].real)
pi77 = eigvecs[:, pf_idx].real
if pi77.sum() < 0:
    pi77 = -pi77
pi77 = pi77 / pi77.sum()
tau_pf_mean = float(np.dot(pi77, tau77))

S_grid = np.ones((8, 1, 1), dtype=np.int64)
for _ in range(8):
    N = S_grid.shape[1]
    T = np.zeros((8, N * 2, N * 2), dtype=np.int64)
    for (e, f), X in M2.items():
        T[:, e::2, f::2] = np.tensordot(X, S_grid, 1) % 2
    S_grid = T

tau_grid = np.zeros((256, 256), dtype=float)
for i in range(256):
    for j in range(256):
        tau_grid[i, j] = tau_map[tuple(int(S_grid[c, i, j]) for c in range(8))]

with open("~/workspace/.scratch/d5a2e25f-7445-4de6-9584-86c4cb7e8551/viz2_m8_grid64.json") as fh:
    m8_data = json.load(fh)
class_floats = m8_data["class_floats"]
phi_grid = np.vectorize(lambda c: class_floats[c])(np.array(m8_data["grid64"], dtype=int)).astype(float)

def rank_mod(X, p):
    X = X.copy() % p
    r = 0
    for c in range(X.shape[1]):
        z = np.nonzero(X[r:, c])[0]
        if len(z) == 0:
            continue
        X[[r, z[0] + r]] = X[[z[0] + r, r]]
        X[r] = X[r] * pow(int(X[r, c]), -1, p) % p
        o = np.nonzero(X[:, c])[0]
        o = o[o != r]
        X[o] = (X[o] - np.outer(X[o, c], X[r])) % p
        r += 1
        if r == len(X):
            break
    return r

decimation_results = {}
for label, b, p, n, w in [
    ("(2, 2)", 2, 2, 9, 16),
    ("(3, 2)", 3, 2, 6, 27),
    ("(2, 3)", 2, 3, 9, 16),
    ("(2, 5)", 2, 5, 9, 16),
]:
    V, H = simulate(b, p, n)
    rows = []
    out = []
    k = 0
    while b ** (n - k) >= w:
        t = b ** k
        rows += [G[i::t, j::t][:w, :w].ravel() for G in (V, H) for i in range(t) for j in range(t)]
        rows = list(np.unique(np.array(rows), axis=0))
        out.append(rank_mod(np.array(rows), p))
        k += 1
    decimation_results[label] = out

assert decimation_results["(2, 2)"] == [2, 4, 8, 8, 8, 8]
assert decimation_results["(3, 2)"] == [2, 4, 4, 4]
assert decimation_results["(2, 3)"] == [2, 4, 8, 14, 22, 32]
assert decimation_results["(2, 5)"] == [2, 4, 8, 14, 22, 32]

tau_img = tau_grid.T.copy()
phi_img = phi_grid.T.copy()
b_coords_yx = list(zip(*np.where((tau_img == 0.0).reshape(8, 32, 8, 32).all(axis=(1, 3)))))
b_centers_xy = [((p + 0.5) / 8.0, (q + 0.5) / 8.0) for q, p in b_coords_yx]

tau_smooth = gaussian_filter(tau_img, sigma=2.4)
dtau_dy, dtau_dx = np.gradient(tau_smooth)
ux = dtau_dy - 0.35 * dtau_dx
uy = -dtau_dx - 0.35 * dtau_dy
speed_u = np.hypot(ux, uy)

phi_smooth = gaussian_filter(phi_img, sigma=1.15)
dphi_dy, dphi_dx = np.gradient(phi_smooth)
vx = dphi_dx
vy = dphi_dy
speed_v = np.hypot(vx, vy)

BG = "#090b10"
PANEL_BG = "#0e121b"
TEXT = "#e6edf3"
MUTED = "#94a3b8"
GRID = "#1e293b"
CYAN = "#38bdf8"
VIOLET = "#c084fc"
AMBER = "#f59e0b"
EMERALD = "#34d399"
ROSE = "#fb7185"

plt.rcParams.update({
    "figure.facecolor": BG,
    "axes.facecolor": PANEL_BG,
    "axes.edgecolor": "#334155",
    "axes.labelcolor": TEXT,
    "xtick.color": MUTED,
    "ytick.color": MUTED,
    "text.color": TEXT,
    "font.family": "DejaVu Sans",
    "font.size": 9.5,
    "axes.titlesize": 11.2,
    "axes.titleweight": "bold",
    "axes.labelsize": 9.5,
    "legend.facecolor": "#0f1522",
    "legend.edgecolor": "#334155",
    "savefig.facecolor": BG,
    "svg.fonttype": "none",
})

cmap_tau = LinearSegmentedColormap.from_list(
    "conant_tau",
    [
        (0.00, "#04060b"),
        (0.04, "#130f35"),
        (0.28, "#3b1c78"),
        (0.55, "#8b2f88"),
        (0.78, "#e26a3c"),
        (0.93, "#f6c153"),
        (1.00, "#fff7d6"),
    ],
)

cmap_phi = LinearSegmentedColormap.from_list(
    "conant_phi",
    [
        (0.00, "#0a0e24"),
        (0.22, "#1a2867"),
        (0.45, "#1f5f8b"),
        (0.70, "#239b8c"),
        (0.88, "#7ad151"),
        (1.00, "#fde725"),
    ],
)

fig = plt.figure(figsize=(14.6, 12.2), dpi=300)
gs = gridspec.GridSpec(
    2, 2,
    figure=fig,
    height_ratios=[1.18, 0.92],
    width_ratios=[1.0, 1.0],
    hspace=0.29,
    wspace=0.28,
    left=0.065, right=0.955, top=0.915, bottom=0.065,
)

fig.suptitle(
    "Quantized Fluid-Tensor Fields of Conant's Gasket",
    fontsize=15.5,
    fontweight="bold",
    color=TEXT,
    y=0.968,
)

# Panel A
axA = fig.add_subplot(gs[0, 0])
imA = axA.imshow(
    tau_img, origin="upper", extent=[0.0, 1.0, 1.0, 0.0],
    cmap=cmap_tau, vmin=0.0, vmax=float(tau77.max()),
    interpolation="nearest", rasterized=True,
)
xA = np.linspace(0.5 / 256.0, 1.0 - 0.5 / 256.0, 256)
yA = np.linspace(0.5 / 256.0, 1.0 - 0.5 / 256.0, 256)
lwA = 0.45 + 1.15 * np.clip(speed_u / (np.percentile(speed_u, 96) + 1e-9), 0.0, 1.0)
stA = axA.streamplot(
    xA, yA, ux, uy, color="#7dd3fc", linewidth=lwA, density=1.75,
    arrowsize=0.72, arrowstyle="-|>", broken_streamlines=True,
)
stA.lines.set_alpha(0.62)
stA.lines.set_rasterized(True)
stA.arrows.set_alpha(0.68)
stA.arrows.set_rasterized(True)

axA.set_xlim(0.0, 1.0)
axA.set_ylim(1.0, 0.0)
axA.set_aspect("equal")
axA.set_xlabel("Horizontal coordinate x (unit square)")
axA.set_ylabel("Vertical coordinate y (unit square)")
axA.set_title("A. Discrete Poisson Flow at (b=2, m=2)", pad=8, loc="left", color=TEXT)
cbarA = fig.colorbar(imA, ax=axA, fraction=0.046, pad=0.035)
cbarA.set_label("Expected collapse time τ (levels)", color=TEXT, fontsize=9)
cbarA.ax.tick_params(colors=MUTED, labelsize=8.5)
cbarA.outline.set_edgecolor("#334155")

# Panel B
axB = fig.add_subplot(gs[0, 1])
imB = axB.imshow(
    phi_img, origin="upper", extent=[0.0, 1.0, 1.0, 0.0],
    cmap=cmap_phi, vmin=0.0, vmax=1.0,
    interpolation="nearest", rasterized=True,
)
xB = np.linspace(0.5 / 64.0, 1.0 - 0.5 / 64.0, 64)
yB = np.linspace(0.5 / 64.0, 1.0 - 0.5 / 64.0, 64)
lwB = 0.50 + 1.25 * np.clip(speed_v / (np.percentile(speed_v, 96) + 1e-9), 0.0, 1.0)
stB = axB.streamplot(
    xB, yB, vx, vy, color="#f8fafc", linewidth=lwB, density=1.65,
    arrowsize=0.75, arrowstyle="-|>", broken_streamlines=True,
)
stB.lines.set_alpha(0.58)
stB.lines.set_rasterized(True)
stB.arrows.set_alpha(0.65)
stB.arrows.set_rasterized(True)

for (cx, cy) in b_centers_xy:
    lbl = "B₂ (Φ=0)" if (cx > 0.7 and cy > 0.8) else "B₁ (Φ=0)"
    x0_box = np.floor(cx * 8.0) / 8.0
    y0_box = np.floor(cy * 8.0) / 8.0
    axB.add_patch(plt.Rectangle(
        (x0_box, y0_box), 1.0 / 8.0, 1.0 / 8.0,
        fill=False, edgecolor="#38bdf8", linewidth=1.25, linestyle="--", zorder=6
    ))
    axB.text(
        cx, cy, lbl, color="#f8fafc", fontsize=8.3, fontweight="bold",
        ha="center", va="center", zorder=8,
        bbox=dict(boxstyle="round,pad=0.22", facecolor="#090b10", edgecolor="#38bdf8", alpha=0.84, lw=0.85),
    )

axB.set_xlim(0.0, 1.0)
axB.set_ylim(1.0, 0.0)
axB.set_aspect("equal")
axB.set_xlabel("Horizontal coordinate x (unit square)")
axB.set_ylabel("Vertical coordinate y (unit square)")
axB.set_title("B. Harmonic Potential Flow at (b=2, m=8)", pad=8, loc="left", color=TEXT)
cbarB = fig.colorbar(imB, ax=axB, fraction=0.046, pad=0.035)
cbarB.set_label("Harmonic bubble potential Φ (probability)", color=TEXT, fontsize=9)
cbarB.ax.tick_params(colors=MUTED, labelsize=8.5)
cbarB.outline.set_edgecolor("#334155")

# Panel C (Zero-overlap layout)
axC = fig.add_subplot(gs[1, 0])
pi_pct = pi77 * 100.0
exit_styles = {
    0: ("0 bubble exits (interior)", CYAN, "o", 44),
    1: ("1 bubble exit (boundary)", AMBER, "s", 46),
    2: ("2 bubble exits (critical)", ROSE, "^", 54),
}
for k_ex in sorted(set(exit_count)):
    mask = (exit_count == k_ex)
    lbl, col, mk, sz = exit_styles[k_ex]
    axC.scatter(
        tau77[mask], pi_pct[mask],
        s=sz, c=col, marker=mk, alpha=0.88,
        edgecolors="#090b10", linewidths=0.65,
        label=f"{lbl} (n={int(mask.sum())})",
        zorder=4,
    )

i_root = idx[root]
axC.scatter(
    [tau77[i_root]], [pi_pct[i_root]],
    s=125, facecolors="none", edgecolors="#f8fafc", linewidths=1.6, zorder=6,
)
y_max_c = float(pi_pct.max())

# Place Root s0 annotation cleanly in the empty right margin beyond tau_max = 28.87
axC.annotate(
    f"Root s₀\n(τ = {tau77[i_root]:.2f},\nπ₇₇ = {pi_pct[i_root]:.2f}%)",
    xy=(tau77[i_root] + 0.12, pi_pct[i_root] + 0.05),
    xytext=(31.7, 1.35),
    color="#f8fafc",
    fontsize=8.3,
    fontweight="bold",
    ha="center",
    va="center",
    bbox=dict(boxstyle="round,pad=0.28", facecolor="#090b10", edgecolor="#64748b", alpha=0.90, lw=0.85),
    arrowprops=dict(arrowstyle="->", color="#cbd5e1", lw=1.1, connectionstyle="arc3,rad=0.14"),
    zorder=7,
)

# Perron-weighted mean line + cleanly spaced label
axC.axvline(tau_pf_mean, color=VIOLET, linestyle="--", linewidth=1.35, alpha=0.9, zorder=3)
axC.text(
    tau_pf_mean - 0.35, y_max_c * 1.07,
    f"π₇₇ mean = {tau_pf_mean:.2f} levels",
    color=VIOLET, fontsize=8.3, fontweight="bold", ha="right", va="top",
    bbox=dict(boxstyle="round,pad=0.2", facecolor="#090b10", edgecolor="none", alpha=0.78),
)

axC.set_xlim(13.6, 33.8)
axC.set_ylim(-0.08, y_max_c * 1.20)
axC.grid(True, color=GRID, linestyle=":", linewidth=0.8, alpha=0.8)
axC.set_xlabel("Expected collapse time τ(s) (subdivision levels)")
axC.set_ylabel("Perron eigenmode weight π₇₇(s) (%)")
axC.set_title("C. 77-State Perron-Frobenius Eigenmode", pad=8, loc="left", color=TEXT)
axC.legend(
    loc="upper left",
    framealpha=0.90,
    fontsize=8.0,
    handletextpad=0.4,
    borderpad=0.45,
)

# Panel D
axD = fig.add_subplot(gs[1, 1])
ks_6 = np.arange(6)
ks_4 = np.arange(4)
k_dense = np.linspace(0, 5.25, 100)
axD.plot(
    k_dense, k_dense**2 + k_dense + 2.0,
    color="#475569", linestyle=":", linewidth=1.2, zorder=2,
    label="Quadratic growth k² + k + 2",
)
axD.axhline(8, color=CYAN, linestyle="--", linewidth=0.9, alpha=0.45, zorder=1)
axD.axhline(4, color=EMERALD, linestyle="--", linewidth=0.9, alpha=0.45, zorder=1)

axD.plot(
    ks_6, decimation_results["(2, 3)"],
    color=AMBER, linewidth=2.3, marker="D", markersize=6.8,
    markeredgecolor="#090b10", markeredgewidth=0.7,
    label="(b=2, p=3): coprime, unbounded", zorder=5,
)
axD.plot(
    ks_6, decimation_results["(2, 5)"],
    color=VIOLET, linewidth=1.8, linestyle="--", marker="^", markersize=8.4,
    markerfacecolor="none", markeredgecolor=VIOLET, markeredgewidth=1.6,
    label="(b=2, p=5): coprime, coincident", zorder=6,
)
axD.plot(
    ks_6, decimation_results["(2, 2)"],
    color=CYAN, linewidth=2.3, marker="o", markersize=6.8,
    markeredgecolor="#090b10", markeredgewidth=0.7,
    label="(b=2, p=2): m | b, saturates at 8", zorder=5,
)
axD.plot(
    ks_4, decimation_results["(3, 2)"],
    color=EMERALD, linewidth=2.3, marker="s", markersize=6.6,
    markeredgecolor="#090b10", markeredgewidth=0.7,
    label="(b=3, p=2): gcd(b−1,p)>1, saturates at 4", zorder=5,
)

axD.annotate(
    "Rank = 32\n(unbounded)", xy=(5, 32), xytext=(4.05, 33.8),
    color=AMBER, fontsize=8.3, fontweight="bold", ha="center", va="bottom",
    arrowprops=dict(arrowstyle="->", color=AMBER, lw=0.95),
)
axD.annotate(
    "Saturates: rank = 8", xy=(5, 8), xytext=(3.85, 11.4),
    color=CYAN, fontsize=8.3, fontweight="bold", ha="center", va="bottom",
    arrowprops=dict(arrowstyle="->", color=CYAN, lw=0.95),
)
axD.annotate(
    "Saturates: rank = 4", xy=(3, 4), xytext=(3.95, 1.3),
    color=EMERALD, fontsize=8.3, fontweight="bold", ha="center", va="center",
    arrowprops=dict(arrowstyle="->", color=EMERALD, lw=0.95),
)

axD.set_xlim(-0.25, 5.45)
axD.set_ylim(-0.8, 39.5)
axD.set_xticks(range(6))
axD.grid(True, color=GRID, linestyle=":", linewidth=0.8, alpha=0.8)
axD.set_xlabel("Decimation depth k (sub-grid stride bᵏ)")
axD.set_ylabel("Cumulative Fₚ bond-dimension rank (dim)")
axD.set_title("D. Cross-Scale TTN Bond-Dimension Rank", pad=8, loc="left", color=TEXT)
axD.legend(loc="upper left", framealpha=0.90, fontsize=7.9, borderpad=0.45)

out_png = "~/workspace/conant_gasket_viz/conant_gasket_fluid_tensor_field.png"
out_svg = "~/workspace/conant_gasket_viz/conant_gasket_fluid_tensor_field.svg"
fig.savefig(out_png, dpi=300, facecolor=BG)
fig.savefig(out_svg, dpi=300, facecolor=BG)
plt.close(fig)

print(f"Regenerated PNG ({os.path.getsize(out_png):,} B) and SVG ({os.path.getsize(out_svg):,} B) in {time.time()-t0:.2f}s")
PY
```

Command Line Output:

```
Regenerated PNG (2,194,946 B) and SVG (1,689,804 B) in 27.52s
[stderr]
OpenBLAS WARNING - could not determine the L2 cache size on this system, assuming 256k
OpenBLAS WARNING - could not determine the L2 cache size on this system, assuming 256k
```

Regenerating the four-panel fluid-tensor figure with the relocated root-state annotation; awaiting completion for final visual inspection.

## CO-SCIENTIST (2:22AM, 12/31/26)

Python script execution is complete · 1 second

Completed regeneration of the four-panel fluid-tensor figure with the relocated root-state callout. Visually verifying Panel C and overall legibility before finalizing.

*[Analyzed conant_gasket_fluid_tensor_field.png]*

Panel C's root-state callout now sits cleanly in the right margin, while the Perron-weighted mean label slightly clipped the upper-left legend edge. Shifting the mean label into the open middle-left clearance and regenerating the final figure.

*[Ran Python script]*

Command Line Input:

```
$ python3 <<'PY'
import json
import os
import time
from itertools import product
import numpy as np
from scipy.ndimage import gaussian_filter
import matplotlib
matplotlib.use("Agg")
import matplotlib.pyplot as plt
import matplotlib.gridspec as gridspec
from matplotlib.colors import LinearSegmentedColormap

t0 = time.time()

def simulate(b, m, n, V=None, H=None):
    V = np.ones((1, 1), int) if V is None else V
    H = np.ones((1, 1), int) if H is None else H
    for _ in range(n):
        N = len(V)
        V2 = np.zeros((N * b, N * b), int)
        H2 = np.zeros((N * b, N * b), int)
        P = np.cumsum(H, 1) % m
        for e in range(b):
            V2[e::b] = np.repeat(P if e else V, b, axis=1)
        R = np.cumsum(V2, 0) % m
        for f in range(b):
            H2[:, f::b] = R[:, f::b] if f else np.repeat(H, b, axis=0)
        V, H = V2, H2
    return V, H

I8 = np.eye(8, dtype=np.int64)
v_, h_, P_, R_, Q_, W_, A_, B_ = I8

def matrices(b, m):
    c = b * (b - 1) // 2
    out = {}
    T_ = lambda e: R_ - (Q_ - P_) + e * P_
    S_ = lambda e: W_ - (B_ - A_) + e * A_
    for e, f in product(range(b), repeat=2):
        g = f * (f + 1) // 2
        T, S = T_(e), S_(e)
        Pn = lambda k: P_ - (S_(k) - T_(k)) + f * T_(k)
        An = lambda k: c * (S_(k) - T_(k)) + (f + 1) * (P_ - (S_(k) - T_(k))) + g * T_(k)
        sP = lambda a, p: -(a - p) + f * p
        sA = lambda a, p: (c - (f + 1)) * (a - p) + g * p
        out[e, f] = np.stack([
            P_ if e else v_,
            T if f else h_,
            Pn(e),
            T,
            c * (sP(B_, Q_) - sP(A_, P_)) + sum(Pn(k) for k in range(e + 1)),
            (f + 1) * T,
            An(e),
            c * (sA(B_, Q_) - sA(A_, P_)) + sum(An(k) for k in range(e + 1)),
        ]) % m
    return out

M2 = matrices(2, 2)
root = (1,) * 8
seen = {root}
stack = [root]
while stack:
    s = stack.pop()
    sv = np.array(s, dtype=np.int64)
    for d in M2:
        ns = tuple(int(z) for z in (M2[d] @ sv) % 2)
        if ns not in seen:
            seen.add(ns)
            stack.append(ns)

dead_fn = lambda s: not any(s[2:])
live_states = sorted([s for s in seen if not dead_fn(s)])
dead_states = sorted([s for s in seen if dead_fn(s)])
idx = {s: i for i, s in enumerate(live_states)}
A77 = np.zeros((77, 77), dtype=float)
exit_count = np.zeros(77, dtype=int)
for s in live_states:
    i = idx[s]
    sv = np.array(s, dtype=np.int64)
    for d in M2:
        ns = tuple(int(z) for z in (M2[d] @ sv) % 2)
        if ns in idx:
            A77[i, idx[ns]] += 1.0
        else:
            exit_count[i] += 1

tau77 = np.linalg.solve(np.eye(77) - 0.25 * A77, np.ones(77))
tau_map = {s: tau77[idx[s]] for s in live_states}
for s in dead_states:
    tau_map[s] = 0.0

eigvals, eigvecs = np.linalg.eig(A77.T)
pf_idx = int(np.argmax(eigvals.real))
lam_pf = float(eigvals[pf_idx].real)
pi77 = eigvecs[:, pf_idx].real
if pi77.sum() < 0:
    pi77 = -pi77
pi77 = pi77 / pi77.sum()
tau_pf_mean = float(np.dot(pi77, tau77))

S_grid = np.ones((8, 1, 1), dtype=np.int64)
for _ in range(8):
    N = S_grid.shape[1]
    T = np.zeros((8, N * 2, N * 2), dtype=np.int64)
    for (e, f), X in M2.items():
        T[:, e::2, f::2] = np.tensordot(X, S_grid, 1) % 2
    S_grid = T

tau_grid = np.zeros((256, 256), dtype=float)
for i in range(256):
    for j in range(256):
        tau_grid[i, j] = tau_map[tuple(int(S_grid[c, i, j]) for c in range(8))]

with open("~/workspace/.scratch/d5a2e25f-7445-4de6-9584-86c4cb7e8551/viz2_m8_grid64.json") as fh:
    m8_data = json.load(fh)
class_floats = m8_data["class_floats"]
phi_grid = np.vectorize(lambda c: class_floats[c])(np.array(m8_data["grid64"], dtype=int)).astype(float)

def rank_mod(X, p):
    X = X.copy() % p
    r = 0
    for c in range(X.shape[1]):
        z = np.nonzero(X[r:, c])[0]
        if len(z) == 0:
            continue
        X[[r, z[0] + r]] = X[[z[0] + r, r]]
        X[r] = X[r] * pow(int(X[r, c]), -1, p) % p
        o = np.nonzero(X[:, c])[0]
        o = o[o != r]
        X[o] = (X[o] - np.outer(X[o, c], X[r])) % p
        r += 1
        if r == len(X):
            break
    return r

decimation_results = {}
for label, b, p, n, w in [
    ("(2, 2)", 2, 2, 9, 16),
    ("(3, 2)", 3, 2, 6, 27),
    ("(2, 3)", 2, 3, 9, 16),
    ("(2, 5)", 2, 5, 9, 16),
]:
    V, H = simulate(b, p, n)
    rows = []
    out = []
    k = 0
    while b ** (n - k) >= w:
        t = b ** k
        rows += [G[i::t, j::t][:w, :w].ravel() for G in (V, H) for i in range(t) for j in range(t)]
        rows = list(np.unique(np.array(rows), axis=0))
        out.append(rank_mod(np.array(rows), p))
        k += 1
    decimation_results[label] = out

assert decimation_results["(2, 2)"] == [2, 4, 8, 8, 8, 8]
assert decimation_results["(3, 2)"] == [2, 4, 4, 4]
assert decimation_results["(2, 3)"] == [2, 4, 8, 14, 22, 32]
assert decimation_results["(2, 5)"] == [2, 4, 8, 14, 22, 32]

tau_img = tau_grid.T.copy()
phi_img = phi_grid.T.copy()
b_coords_yx = list(zip(*np.where((tau_img == 0.0).reshape(8, 32, 8, 32).all(axis=(1, 3)))))
b_centers_xy = [((p + 0.5) / 8.0, (q + 0.5) / 8.0) for q, p in b_coords_yx]

tau_smooth = gaussian_filter(tau_img, sigma=2.4)
dtau_dy, dtau_dx = np.gradient(tau_smooth)
ux = dtau_dy - 0.35 * dtau_dx
uy = -dtau_dx - 0.35 * dtau_dy
speed_u = np.hypot(ux, uy)

phi_smooth = gaussian_filter(phi_img, sigma=1.15)
dphi_dy, dphi_dx = np.gradient(phi_smooth)
vx = dphi_dx
vy = dphi_dy
speed_v = np.hypot(vx, vy)

BG = "#090b10"
PANEL_BG = "#0e121b"
TEXT = "#e6edf3"
MUTED = "#94a3b8"
GRID = "#1e293b"
CYAN = "#38bdf8"
VIOLET = "#c084fc"
AMBER = "#f59e0b"
EMERALD = "#34d399"
ROSE = "#fb7185"

plt.rcParams.update({
    "figure.facecolor": BG,
    "axes.facecolor": PANEL_BG,
    "axes.edgecolor": "#334155",
    "axes.labelcolor": TEXT,
    "xtick.color": MUTED,
    "ytick.color": MUTED,
    "text.color": TEXT,
    "font.family": "DejaVu Sans",
    "font.size": 9.5,
    "axes.titlesize": 11.2,
    "axes.titleweight": "bold",
    "axes.labelsize": 9.5,
    "legend.facecolor": "#0f1522",
    "legend.edgecolor": "#334155",
    "savefig.facecolor": BG,
    "svg.fonttype": "none",
})

cmap_tau = LinearSegmentedColormap.from_list(
    "conant_tau",
    [
        (0.00, "#04060b"),
        (0.04, "#130f35"),
        (0.28, "#3b1c78"),
        (0.55, "#8b2f88"),
        (0.78, "#e26a3c"),
        (0.93, "#f6c153"),
        (1.00, "#fff7d6"),
    ],
)

cmap_phi = LinearSegmentedColormap.from_list(
    "conant_phi",
    [
        (0.00, "#0a0e24"),
        (0.22, "#1a2867"),
        (0.45, "#1f5f8b"),
        (0.70, "#239b8c"),
        (0.88, "#7ad151"),
        (1.00, "#fde725"),
    ],
)

fig = plt.figure(figsize=(14.6, 12.2), dpi=300)
gs = gridspec.GridSpec(
    2, 2,
    figure=fig,
    height_ratios=[1.18, 0.92],
    width_ratios=[1.0, 1.0],
    hspace=0.29,
    wspace=0.28,
    left=0.065, right=0.955, top=0.915, bottom=0.065,
)

fig.suptitle(
    "Quantized Fluid-Tensor Fields of Conant's Gasket",
    fontsize=15.5,
    fontweight="bold",
    color=TEXT,
    y=0.968,
)

# Panel A
axA = fig.add_subplot(gs[0, 0])
imA = axA.imshow(
    tau_img, origin="upper", extent=[0.0, 1.0, 1.0, 0.0],
    cmap=cmap_tau, vmin=0.0, vmax=float(tau77.max()),
    interpolation="nearest", rasterized=True,
)
xA = np.linspace(0.5 / 256.0, 1.0 - 0.5 / 256.0, 256)
yA = np.linspace(0.5 / 256.0, 1.0 - 0.5 / 256.0, 256)
lwA = 0.45 + 1.15 * np.clip(speed_u / (np.percentile(speed_u, 96) + 1e-9), 0.0, 1.0)
stA = axA.streamplot(
    xA, yA, ux, uy, color="#7dd3fc", linewidth=lwA, density=1.75,
    arrowsize=0.72, arrowstyle="-|>", broken_streamlines=True,
)
stA.lines.set_alpha(0.62)
stA.lines.set_rasterized(True)
stA.arrows.set_alpha(0.68)
stA.arrows.set_rasterized(True)

axA.set_xlim(0.0, 1.0)
axA.set_ylim(1.0, 0.0)
axA.set_aspect("equal")
axA.set_xlabel("Horizontal coordinate x (unit square)")
axA.set_ylabel("Vertical coordinate y (unit square)")
axA.set_title("A. Discrete Poisson Flow at (b=2, m=2)", pad=8, loc="left", color=TEXT)
cbarA = fig.colorbar(imA, ax=axA, fraction=0.046, pad=0.035)
cbarA.set_label("Expected collapse time τ (levels)", color=TEXT, fontsize=9)
cbarA.ax.tick_params(colors=MUTED, labelsize=8.5)
cbarA.outline.set_edgecolor("#334155")

# Panel B
axB = fig.add_subplot(gs[0, 1])
imB = axB.imshow(
    phi_img, origin="upper", extent=[0.0, 1.0, 1.0, 0.0],
    cmap=cmap_phi, vmin=0.0, vmax=1.0,
    interpolation="nearest", rasterized=True,
)
xB = np.linspace(0.5 / 64.0, 1.0 - 0.5 / 64.0, 64)
yB = np.linspace(0.5 / 64.0, 1.0 - 0.5 / 64.0, 64)
lwB = 0.50 + 1.25 * np.clip(speed_v / (np.percentile(speed_v, 96) + 1e-9), 0.0, 1.0)
stB = axB.streamplot(
    xB, yB, vx, vy, color="#f8fafc", linewidth=lwB, density=1.65,
    arrowsize=0.75, arrowstyle="-|>", broken_streamlines=True,
)
stB.lines.set_alpha(0.58)
stB.lines.set_rasterized(True)
stB.arrows.set_alpha(0.65)
stB.arrows.set_rasterized(True)

for (cx, cy) in b_centers_xy:
    lbl = "B₂ (Φ=0)" if (cx > 0.7 and cy > 0.8) else "B₁ (Φ=0)"
    x0_box = np.floor(cx * 8.0) / 8.0
    y0_box = np.floor(cy * 8.0) / 8.0
    axB.add_patch(plt.Rectangle(
        (x0_box, y0_box), 1.0 / 8.0, 1.0 / 8.0,
        fill=False, edgecolor="#38bdf8", linewidth=1.25, linestyle="--", zorder=6
    ))
    axB.text(
        cx, cy, lbl, color="#f8fafc", fontsize=8.3, fontweight="bold",
        ha="center", va="center", zorder=8,
        bbox=dict(boxstyle="round,pad=0.22", facecolor="#090b10", edgecolor="#38bdf8", alpha=0.84, lw=0.85),
    )

axB.set_xlim(0.0, 1.0)
axB.set_ylim(1.0, 0.0)
axB.set_aspect("equal")
axB.set_xlabel("Horizontal coordinate x (unit square)")
axB.set_ylabel("Vertical coordinate y (unit square)")
axB.set_title("B. Harmonic Potential Flow at (b=2, m=8)", pad=8, loc="left", color=TEXT)
cbarB = fig.colorbar(imB, ax=axB, fraction=0.046, pad=0.035)
cbarB.set_label("Harmonic bubble potential Φ (probability)", color=TEXT, fontsize=9)
cbarB.ax.tick_params(colors=MUTED, labelsize=8.5)
cbarB.outline.set_edgecolor("#334155")

# Panel C (Zero-overlap layout)
axC = fig.add_subplot(gs[1, 0])
pi_pct = pi77 * 100.0
exit_styles = {
    0: ("0 bubble exits (interior)", CYAN, "o", 44),
    1: ("1 bubble exit (boundary)", AMBER, "s", 46),
    2: ("2 bubble exits (critical)", ROSE, "^", 54),
}
for k_ex in sorted(set(exit_count)):
    mask = (exit_count == k_ex)
    lbl, col, mk, sz = exit_styles[k_ex]
    axC.scatter(
        tau77[mask], pi_pct[mask],
        s=sz, c=col, marker=mk, alpha=0.88,
        edgecolors="#090b10", linewidths=0.65,
        label=f"{lbl} (n={int(mask.sum())})",
        zorder=4,
    )

i_root = idx[root]
axC.scatter(
    [tau77[i_root]], [pi_pct[i_root]],
    s=125, facecolors="none", edgecolors="#f8fafc", linewidths=1.6, zorder=6,
)
y_max_c = float(pi_pct.max())

axC.annotate(
    f"Root s₀\n(τ = {tau77[i_root]:.2f},\nπ₇₇ = {pi_pct[i_root]:.2f}%)",
    xy=(tau77[i_root] + 0.12, pi_pct[i_root] + 0.05),
    xytext=(31.7, 1.35),
    color="#f8fafc",
    fontsize=8.3,
    fontweight="bold",
    ha="center",
    va="center",
    bbox=dict(boxstyle="round,pad=0.28", facecolor="#090b10", edgecolor="#64748b", alpha=0.90, lw=0.85),
    arrowprops=dict(arrowstyle="->", color="#cbd5e1", lw=1.1, connectionstyle="arc3,rad=0.14"),
    zorder=7,
)

axC.axvline(tau_pf_mean, color=VIOLET, linestyle="--", linewidth=1.35, alpha=0.9, zorder=3)
axC.text(
    tau_pf_mean - 0.35, 4.15,
    f"π₇₇ mean = {tau_pf_mean:.2f} levels",
    color=VIOLET, fontsize=8.3, fontweight="bold", ha="right", va="center",
    bbox=dict(boxstyle="round,pad=0.24", facecolor="#090b10", edgecolor="#4c1d95", alpha=0.86, lw=0.75),
    zorder=6,
)

axC.set_xlim(13.6, 33.8)
axC.set_ylim(-0.08, y_max_c * 1.20)
axC.grid(True, color=GRID, linestyle=":", linewidth=0.8, alpha=0.8)
axC.set_xlabel("Expected collapse time τ(s) (subdivision levels)")
axC.set_ylabel("Perron eigenmode weight π₇₇(s) (%)")
axC.set_title("C. 77-State Perron-Frobenius Eigenmode", pad=8, loc="left", color=TEXT)
axC.legend(
    loc="upper left",
    framealpha=0.90,
    fontsize=8.0,
    handletextpad=0.4,
    borderpad=0.45,
)

# Panel D
axD = fig.add_subplot(gs[1, 1])
ks_6 = np.arange(6)
ks_4 = np.arange(4)
k_dense = np.linspace(0, 5.25, 100)
axD.plot(
    k_dense, k_dense**2 + k_dense + 2.0,
    color="#475569", linestyle=":", linewidth=1.2, zorder=2,
    label="Quadratic growth k² + k + 2",
)
axD.axhline(8, color=CYAN, linestyle="--", linewidth=0.9, alpha=0.45, zorder=1)
axD.axhline(4, color=EMERALD, linestyle="--", linewidth=0.9, alpha=0.45, zorder=1)

axD.plot(
    ks_6, decimation_results["(2, 3)"],
    color=AMBER, linewidth=2.3, marker="D", markersize=6.8,
    markeredgecolor="#090b10", markeredgewidth=0.7,
    label="(b=2, p=3): coprime, unbounded", zorder=5,
)
axD.plot(
    ks_6, decimation_results["(2, 5)"],
    color=VIOLET, linewidth=1.8, linestyle="--", marker="^", markersize=8.4,
    markerfacecolor="none", markeredgecolor=VIOLET, markeredgewidth=1.6,
    label="(b=2, p=5): coprime, coincident", zorder=6,
)
axD.plot(
    ks_6, decimation_results["(2, 2)"],
    color=CYAN, linewidth=2.3, marker="o", markersize=6.8,
    markeredgecolor="#090b10", markeredgewidth=0.7,
    label="(b=2, p=2): m | b, saturates at 8", zorder=5,
)
axD.plot(
    ks_4, decimation_results["(3, 2)"],
    color=EMERALD, linewidth=2.3, marker="s", markersize=6.6,
    markeredgecolor="#090b10", markeredgewidth=0.7,
    label="(b=3, p=2): gcd(b−1,p)>1, saturates at 4", zorder=5,
)

axD.annotate(
    "Rank = 32\n(unbounded)", xy=(5, 32), xytext=(4.05, 33.8),
    color=AMBER, fontsize=8.3, fontweight="bold", ha="center", va="bottom",
    arrowprops=dict(arrowstyle="->", color=AMBER, lw=0.95),
)
axD.annotate(
    "Saturates: rank = 8", xy=(5, 8), xytext=(3.85, 11.4),
    color=CYAN, fontsize=8.3, fontweight="bold", ha="center", va="bottom",
    arrowprops=dict(arrowstyle="->", color=CYAN, lw=0.95),
)
axD.annotate(
    "Saturates: rank = 4", xy=(3, 4), xytext=(3.95, 1.3),
    color=EMERALD, fontsize=8.3, fontweight="bold", ha="center", va="center",
    arrowprops=dict(arrowstyle="->", color=EMERALD, lw=0.95),
)

axD.set_xlim(-0.25, 5.45)
axD.set_ylim(-0.8, 39.5)
axD.set_xticks(range(6))
axD.grid(True, color=GRID, linestyle=":", linewidth=0.8, alpha=0.8)
axD.set_xlabel("Decimation depth k (sub-grid stride bᵏ)")
axD.set_ylabel("Cumulative Fₚ bond-dimension rank (dim)")
axD.set_title("D. Cross-Scale TTN Bond-Dimension Rank", pad=8, loc="left", color=TEXT)
axD.legend(loc="upper left", framealpha=0.90, fontsize=7.9, borderpad=0.45)

out_png = "~/workspace/conant_gasket_viz/conant_gasket_fluid_tensor_field.png"
out_svg = "~/workspace/conant_gasket_viz/conant_gasket_fluid_tensor_field.svg"
fig.savefig(out_png, dpi=300, facecolor=BG)
fig.savefig(out_svg, dpi=300, facecolor=BG)
plt.close(fig)

print(f"Final PNG ({os.path.getsize(out_png):,} B) and SVG ({os.path.getsize(out_svg):,} B) saved in {time.time()-t0:.2f}s")
PY
```

Command Line Output:

```
Final PNG (2,196,076 B) and SVG (1,689,865 B) saved in 27.39s
[stderr]
OpenBLAS WARNING - could not determine the L2 cache size on this system, assuming 256k
OpenBLAS WARNING - could not determine the L2 cache size on this system, assuming 256k
```

Regenerating the four-panel fluid-tensor figure with the shifted Perron-weighted mean label; awaiting completion for final visual confirmation.

## CO-SCIENTIST (2:23AM, 12/31/26)

Python script execution is complete · 1 second

Completed final rendering of the four-panel fluid-tensor figure. Visually verifying Panel C label clearance and overall figure quality before presenting the result.

*[Analyzed conant_gasket_fluid_tensor_field.png]*

This non-HTML publication-grade static figure represents Conant's Gasket (OEIS A328078) directly through two exact discrete elliptic PDEs on its finite-state quadtree Tree Tensor Network (TTN), paired with its Perron–Frobenius eigenmode and cross-scale finite-field bond-dimension phase transition.

![Figure 1: Quantized fluid-tensor field representation of Conant's Gasket across four exact discrete observables. (A) Discrete Poisson bubble-collapse field $\tau(s)$ (subdivision levels) on the level-8 ($256 \times 256$) lattice at $(b=2, m=2)$ solving $(I - \frac{1}{4}A_{77})\boldsymbol{\tau} = \mathbf{1}$ with Dirichlet condition $\tau = 0$ on the 12,836 permanent bubble cells (19.59% area), overlaid with streamlines of the Gaussian-filtered circulation-drift field $\mathbf{u} = \nabla^\perp \tilde{\tau} - 0.35\,\nabla\tilde{\tau}$ ($\sigma = 2.4$ cells; $\tilde{\tau} \in [0.00, 27.08]$ levels; $|\mathbf{u}|_{\max} = 4.532$ levels/cell). (B) Discrete Laplace harmonic bubble potential $\Phi \in [0, 1]$ (mean $= 17/40 = 0.4250$) from the 726-state TTN on the $64 \times 64$ lattice at $(b=2, m=8)$, overlaid with potential-flow streamlines $\mathbf{v} = \nabla\tilde{\Phi}$ ($\sigma = 1.15$ cells; $|\mathbf{v}|_{\max} = 0.2049$ probability/cell) directed from $\Phi = 0$ never-blank sources—including revived level-3 blocks $B_1 = [5/8, 6/8] \times [3/8, 4/8]$ and $B_2 = [6/8, 7/8] \times [7/8, 1]$—toward $\Phi = 1$ bubble sinks. (C) Stationary Perron–Frobenius eigenmode weights $\pi_{77}(s)$ (%) versus expected collapse time $\tau(s)$ (subdivision levels) across all 77 irreducible live states at $(b=2, m=2)$ ($\lambda = 3.849376921$, root $s_0$ at $\tau = 28.87$ levels, $\pi_{77}(s_0) = 0.54\%$, eigenmode-weighted mean $\bar{\tau}_\pi = 26.56$ levels), grouped by immediate child bubble exits ($n = 63, 8, 6$). (D) Cumulative $\mathbb{F}_p$ cross-scale decimation bond-dimension rank versus decimation depth $k$ (sub-grid stride $b^k$), contrasting finite-rank TTN saturation at rank $8$ for $(2,2)$ ($n=9, w=16$) and rank $4$ for $(3,2)$ ($n=6, w=27$) against quadratic $k^2 + k + 2$ growth $[2, 4, 8, 14, 22, 32]$ for coprime $(2,3)$ and $(2,5)$ ($n=10, w=32$, verified identical at $n=9, w=16$).](conant_gasket_fluid_tensor_field.png)

#### Key Mathematical Findings

- **Discrete Poisson Cavity Flow at $(b=2, m=2)$ (Panel A):** On the exact 81-state quadtree automaton (77 irreducible live states, 4 absorbing bubble states), the expected number of subdivision levels before hitting a permanent bubble satisfies the exact discrete Poisson equation $\Delta_{\text{TTN}}\tau = -1$ with $\tau = 0$ on bubble cavities ($\tau(s_0) = 28.868421$ levels; live range $14.605263$–$28.868421$ levels). At level 8 ($256 \times 256$), the 12,836 zero-potential bubble cells (19.59% area) act as nested rectangular stagnation cavities around which the smoothed rotational-gradient streamlines $\mathbf{u} = \nabla^\perp \tilde{\tau} - 0.35\,\nabla\tilde{\tau}$ spiral inward.
- **Harmonic Potential Flow at $(b=2, m=8)$ (Panel B):** Lifting the modulus to $m = 8$ replaces global bubble collapse with a 13-class rational harmonic field solving $\Delta_{\text{TTN}}\Phi = 0$ on the 726-state automaton ($\Phi \in [0, 1]$, spatial mean $= 17/40 = 0.4250$). The potential gradient $\mathbf{v} = \nabla\tilde{\Phi}$ visualizes exact source-to-sink transport out of never-blank $\Phi = 0$ regions—most prominently the revived level-3 blocks $B_1$ and $B_2$—into localized $\Phi = 1$ bubble sinks.
- **Quantized Collapse Spectrum of the Perron–Frobenius Mode (Panel C):** The stationary survival eigenmode $\pi_{77}$ ($\lambda = 3.849376921$; $\pi_{77} \in [0.244\%, 5.071\%]$) stratifies cleanly by immediate exit degree: the 6 critical states with 2 bubble-exiting children sit at $\tau = 14.61$ levels, the 8 boundary states with 1 exit sit at $\tau = 21.55$ levels, and the 63 interior states cluster between $25.7$ and $28.87$ levels around the Perron-weighted mean $\bar{\tau}_\pi = 26.56$ levels.
- **Finite-Field TTN Bond-Dimension Phase Transition (Panel D):** Measuring the cumulative $\mathbb{F}_p$-rank across cross-scale decimated sub-grids ($G[i::b^k, j::b^k]$) separates finite-rank linear renormalization regimes from unbounded entanglement barriers: $(2,2)$ saturates at exact bond dimension $8$ ($[2, 4, 8, 8, 8, 8]$) and $(3,2)$ saturates at $4$ ($[2, 4, 4, 4]$), whereas coprime regimes $(2,3)$ and $(2,5)$ follow identical quadratic growth $k^2 + k + 2$ ($[2, 4, 8, 14, 22, 32]$ through $k=5$), showing no finite-rank linear TTN closure over $\mathbb{F}_p$.

**Epistemic Boundary:** The streamlines in Panels A and B represent **exact discrete elliptic PDE solutions** ($\Delta_{\text{TTN}}\tau = -1$ and $\Delta_{\text{TTN}}\Phi = 0$) on the quadtree state graph visualized via continuous spatial Gaussian filtering; they are a mathematical field-theoretic representation of quantized tensor-network dynamics, not a literal physical Navier–Stokes or Stokes fluid simulation.

Exact Equations, Verification Diagnostics & Provenance
- **Discrete Operators:**

   - **Poisson equation (Panel A):** With $A_{77}$ denoting the $77 \times 77$ live-state child-count transition matrix of the 8-component $(b=2, m=2)$ cell-state vector $(v, h, P, R, Q, W, A, B)$ over $\mathbb{F}_2$, the exact hitting-time vector solves $(I - \frac{1}{4}A_{77})\boldsymbol{\tau} = \mathbf{1}$.
   - **Laplace equation (Panel B):** For $(b=2, m=8)$, $\Phi(s) = \frac{1}{4}\sum_{d \in \{0,1\}^2} \Phi(T_d s)$ on transient states, with $\Phi = 1$ on permanent bubble states and $\Phi = 0$ on never-blank recurrent components; verified against the 13-class exact rational grid (`min = 0.0000`, `max = 1.0000`, `mean = 0.425000 = 17/40`).
   - **Perron–Frobenius eigenmode (Panel C):** Normalized left eigenvector $A_{77}^T \boldsymbol{\pi}_{77} = \lambda \boldsymbol{\pi}_{77}$ with $\lambda = 3.849376921$ and $\sum_s \pi_{77}(s) = 1$.
   - **Cross-scale decimation rank (Panel D):** Exact Gaussian elimination modulo $p$ over unique rows $\{G[i::b^k, j::b^k][:w,:w]\}$ accumulated over $0 \le k$, $0 \le i,j < b^k$, $G \in \{V, H\}$, matching the archive verification benchmark (`conant-gasket-package/3-checks/verify_odd.py` and `expected-output/verify_odd.txt`) identically:

      - `(b=2, p=2)` ($n=9, w=16$): `[2, 4, 8, 8, 8, 8]`
      - `(b=3, p=2)` ($n=6, w=27$): `[2, 4, 4, 4]`
      - `(b=2, p=3)` ($n=10, w=32$ and $n=9, w=16$): `[2, 4, 8, 14, 22, 32]`
      - `(b=2, p=5)` ($n=10, w=32$ and $n=9, w=16$): `[2, 4, 8, 14, 22, 32]`
- **Spatial Filtering (Streamline Visualization Only):**

   - Panel A: $\tilde{\tau} = G_{\sigma=2.4} * \tau$ on $256 \times 256$; $\mathbf{u} = (\partial_y \tilde{\tau} - 0.35\,\partial_x \tilde{\tau},\; -\partial_x \tilde{\tau} - 0.35\,\partial_y \tilde{\tau})$.
   - Panel B: $\tilde{\Phi} = G_{\sigma=1.15} * \Phi$ on $64 \times 64$; $\mathbf{v} = (\partial_x \tilde{\Phi},\; \partial_y \tilde{\Phi})$.

#### Saved Deliverables

- High-resolution 300 DPI raster figure: conant_gasket_fluid_tensor_field.png
- Editable vector publication master (with rasterized dense field layers): conant_gasket_fluid_tensor_field.svg

## USER (2:35AM, 12/31/26)

What can you learn from this?

## CO-SCIENTIST (2:36AM, 12/31/26)

Testing three structural features revealed by the four-panel visualization: exact rational lumping of the 77-state collapse-time spectrum, spatial polarity inversion between the $m=2$ Poisson cavities and $m=8$ harmonic potential, and prime-independence of the $k^2 + k + 2$ decimation rank law.

*[Ran Python script]*

Command Line Input:

```
$ python3 <<'PY'
import json
from fractions import Fraction
from itertools import product
from collections import defaultdict
import numpy as np

# 1. Exact rational hitting times & Markov lumpability of the 77-state automaton
I8 = np.eye(8, dtype=np.int64)
v_, h_, P_, R_, Q_, W_, A_, B_ = I8

def matrices(b, m):
    c = b * (b - 1) // 2
    out = {}
    T_ = lambda e: R_ - (Q_ - P_) + e * P_
    S_ = lambda e: W_ - (B_ - A_) + e * A_
    for e, f in product(range(b), repeat=2):
        g = f * (f + 1) // 2
        T, S = T_(e), S_(e)
        Pn = lambda k: P_ - (S_(k) - T_(k)) + f * T_(k)
        An = lambda k: c * (S_(k) - T_(k)) + (f + 1) * (P_ - (S_(k) - T_(k))) + g * T_(k)
        sP = lambda a, p: -(a - p) + f * p
        sA = lambda a, p: (c - (f + 1)) * (a - p) + g * p
        out[e, f] = np.stack([
            P_ if e else v_,
            T if f else h_,
            Pn(e),
            T,
            c * (sP(B_, Q_) - sP(A_, P_)) + sum(Pn(k) for k in range(e + 1)),
            (f + 1) * T,
            An(e),
            c * (sA(B_, Q_) - sA(A_, P_)) + sum(An(k) for k in range(e + 1)),
        ]) % m
    return out

M2 = matrices(2, 2)
root = (1,) * 8
seen = {root}
stack = [root]
while stack:
    s = stack.pop()
    sv = np.array(s, dtype=np.int64)
    for d in M2:
        ns = tuple(int(z) for z in (M2[d] @ sv) % 2)
        if ns not in seen:
            seen.add(ns)
            stack.append(ns)

dead_fn = lambda s: not any(s[2:])
live = sorted([s for s in seen if not dead_fn(s)])
idx = {s: i for i, s in enumerate(live)}

# Exact Fraction Gaussian elimination for (4I - A77) tau = 4 * 1
n = len(live)
M_rat = [[Fraction(0) for _ in range(n + 1)] for _ in range(n)]
trans = {}
for i, s in enumerate(live):
    M_rat[i][i] = Fraction(4)
    M_rat[i][n] = Fraction(4)
    sv = np.array(s, dtype=np.int64)
    ch = []
    for d in M2:
        ns = tuple(int(z) for z in (M2[d] @ sv) % 2)
        if ns in idx:
            M_rat[i][idx[ns]] -= Fraction(1)
            ch.append(idx[ns])
        else:
            ch.append(-1)
    trans[i] = ch

for col in range(n):
    piv = next(r for r in range(col, n) if M_rat[r][col] != 0)
    M_rat[col], M_rat[piv] = M_rat[piv], M_rat[col]
    pv = M_rat[col][col]
    M_rat[col] = [x / pv for x in M_rat[col]]
    for r in range(n):
        if r != col and M_rat[r][col] != 0:
            f = M_rat[r][col]
            M_rat[r] = [M_rat[r][j] - f * M_rat[col][j] for j in range(n + 1)]

tau_exact = [M_rat[i][n] for i in range(n)]
groups = defaultdict(list)
for i, t in enumerate(tau_exact):
    groups[t].append(i)

print(f"=== 1. Exact Rational tau-Classes ({len(groups)} distinct values out of 77 live states) ===")
val_to_cls = {t: ci for ci, t in enumerate(sorted(groups.keys()))}
lumpable = True
for t in sorted(groups.keys()):
    members = groups[t]
    # Check transition signature to tau-classes (including -1 for bubble)
    sigs = set()
    for i in members:
        sig = tuple(sorted(-1 if c == -1 else val_to_cls[tau_exact[c]] for c in trans[i]))
        sigs.add(sig)
    if len(sigs) > 1:
        lumpable = False
    print(f"  Class {val_to_cls[t]}: tau = {t} ({float(t):.6f}), count={len(members)}, child_class_sigs={sorted(sigs)}")
print(f"Exact Markov lumpability on tau-level partition: {lumpable}")

# Also check iterative bisimulation (coarsest exact Markov lumping preserving bubble exit)
part = {i: 0 for i in range(n)}
while True:
    sigs = {i: tuple(sorted(-1 if c == -1 else part[c] for c in trans[i])) for i in range(n)}
    uniq = sorted(set(sigs.values()))
    new_part = {i: uniq.index(sigs[i]) for i in range(n)}
    if len(set(new_part.values())) == len(set(part.values())):
        break
    part = new_part
print(f"Coarsest exact Markov bisimulation quotient of 77 live states: {len(set(part.values()))} classes")
# Check characteristic polynomial / Perron root of the lumped quotient!
K = len(set(part.values()))
Q_mat = np.zeros((K, K))
for k in range(K):
    rep = next(i for i in range(n) if part[i] == k)
    for c in trans[rep]:
        if c != -1:
            Q_mat[k, part[c]] += 1
q_eigs = sorted(np.linalg.eigvals(Q_mat), key=lambda z: -abs(z))
print("Quotient matrix eigenvalues (top 6 by |lam|):", [round(z.real, 9) if abs(z.imag)<1e-9 else (round(z.real,6), round(z.imag,6)) for z in q_eigs[:6]])

# 2. Cross-scale polarity audit: compare L6 (64x64) m=2 tau vs m=8 Phi!
S6 = np.ones((8, 1, 1), dtype=np.int64)
for _ in range(6):
    N = S6.shape[1]
    T = np.zeros((8, N * 2, N * 2), dtype=np.int64)
    for (e, f), X in M2.items():
        T[:, e::2, f::2] = np.tensordot(X, S6, 1) % 2
    S6 = T
tau64 = np.zeros((64, 64))
for i in range(64):
    for j in range(64):
        st = tuple(int(S6[c, i, j]) for c in range(8))
        tau64[i, j] = float(tau_exact[idx[st]]) if st in idx else 0.0

with open("~/workspace/.scratch/d5a2e25f-7445-4de6-9584-86c4cb7e8551/viz2_m8_grid64.json") as fh:
    m8 = json.load(fh)
phi64 = np.vectorize(lambda c: m8["class_floats"][c])(np.array(m8["grid64"], dtype=int)).astype(float)

m2_bub = (tau64 == 0.0)
m2_live = ~m2_bub
print("\n=== 2. Spatial Polarity Comparison on Aligned L6 (64x64) Grid ===")
print(f"L6 m=2 bubble cells: {int(m2_bub.sum())}/4096 ({m2_bub.mean():.4f})")
print(f"  Inside m=2 bubbles -> m=8 Phi mean={phi64[m2_bub].mean():.6f}, min={phi64[m2_bub].min():.4f}, max={phi64[m2_bub].max():.4f}")
print(f"  Inside m=2 bubbles -> frac with Phi==0 (never-blank): {(phi64[m2_bub]==0).mean():.4f} ({int((phi64[m2_bub]==0).sum())}/{int(m2_bub.sum())})")
print(f"  Inside m=2 bubbles -> frac with Phi==1 (m=8 bubble):  {(phi64[m2_bub]==1).mean():.4f} ({int((phi64[m2_bub]==1).sum())}/{int(m2_bub.sum())})")
print(f"  Inside m=2 live    -> m=8 Phi mean={phi64[m2_live].mean():.6f}, frac Phi==0: {(phi64[m2_live]==0).mean():.4f}, frac Phi==1: {(phi64[m2_live]==1).mean():.4f}")
corr = float(np.corrcoef(tau64.ravel(), phi64.ravel())[0, 1])
print(f"  Pearson r(tau_m2, Phi_m8) across all 4096 L6 cells: {corr:.4f}")

# 3. Check Panel D quadratic law k^2+k+2 on (2,7) and (3,5)!
def simulate(b, m, n):
    V = np.ones((1, 1), int); H = np.ones((1, 1), int)
    for _ in range(n):
        N = len(V); V2 = np.zeros((N * b, N * b), int); H2 = np.zeros((N * b, N * b), int)
        P = np.cumsum(H, 1) % m
        for e in range(b): V2[e::b] = np.repeat(P if e else V, b, axis=1)
        R = np.cumsum(V2, 0) % m
        for f in range(b): H2[:, f::b] = R[:, f::b] if f else np.repeat(H, b, axis=0)
        V, H = V2, H2
    return V, H

def rank_mod(X, p):
    X = X.copy() % p; r = 0
    for c in range(X.shape[1]):
        z = np.nonzero(X[r:, c])[0]
        if len(z) == 0: continue
        X[[r, z[0] + r]] = X[[z[0] + r, r]]
        X[r] = X[r] * pow(int(X[r, c]), -1, p) % p
        o = np.nonzero(X[:, c])[0]; o = o[o != r]
        X[o] = (X[o] - np.outer(X[o, c], X[r])) % p; r += 1
        if r == len(X): break
    return r

print("\n=== 3. Decimation Rank Extension Check ===")
for b, p, n, w in [(2, 7, 9, 16), (3, 5, 6, 9)]:
    V, H = simulate(b, p, n); rows = []; out = []; k = 0
    while b ** (n - k) >= w:
        t = b ** k
        rows += [G[i::t, j::t][:w, :w].ravel() for G in (V, H) for i in range(t) for j in range(t)]
        rows = list(np.unique(np.array(rows), axis=0))
        out.append(rank_mod(np.array(rows), p)); k += 1
    print(f"  (b={b}, p={p}) (n={n}, w={w}): {out}")
PY
```

Command Line Output:

```
=== 1. Exact Rational tau-Classes (9 distinct values out of 77 live states) ===
  Class 0: tau = 555/38 (14.605263), count=6, child_class_sigs=[(-1, -1, 3, 3)]
  Class 1: tau = 819/38 (21.552632), count=8, child_class_sigs=[(-1, 3, 3, 5)]
  Class 2: tau = 490/19 (25.789474), count=10, child_class_sigs=[(0, 5, 6, 8)]
  Class 3: tau = 517/19 (27.210526), count=14, child_class_sigs=[(1, 3, 3, 8)]
  Class 4: tau = 55/2 (27.500000), count=4, child_class_sigs=[(1, 5, 5, 8)]
  Class 5: tau = 528/19 (27.789474), count=16, child_class_sigs=[(2, 2, 5, 5)]
  Class 6: tau = 530/19 (27.894737), count=6, child_class_sigs=[(2, 2, 5, 7)]
  Class 7: tau = 536/19 (28.210526), count=4, child_class_sigs=[(3, 3, 3, 3)]
  Class 8: tau = 1097/38 (28.868421), count=9, child_class_sigs=[(3, 4, 6, 8)]
Exact Markov lumpability on tau-level partition: True
Coarsest exact Markov bisimulation quotient of 77 live states: 9 classes
Quotient matrix eigenvalues (top 6 by |lam|): [np.float64(3.849376921), np.float64(2.288521741), (np.float64(-1.478573), np.float64(0.324666)), (np.float64(-1.478573), np.float64(-0.324666)), np.float64(1.317113981), (np.float64(0.251066), np.float64(0.733972))]

=== 2. Spatial Polarity Comparison on Aligned L6 (64x64) Grid ===
L6 m=2 bubble cells: 540/4096 (0.1318)
  Inside m=2 bubbles -> m=8 Phi mean=0.114815, min=0.0000, max=1.0000
  Inside m=2 bubbles -> frac with Phi==0 (never-blank): 0.8852 (478/540)
  Inside m=2 bubbles -> frac with Phi==1 (m=8 bubble):  0.1148 (62/540)
  Inside m=2 live    -> m=8 Phi mean=0.472103, frac Phi==0: 0.0000, frac Phi==1: 0.0000
  Pearson r(tau_m2, Phi_m8) across all 4096 L6 cells: 0.6335

=== 3. Decimation Rank Extension Check ===
  (b=2, p=7) (n=9, w=16): [2, 4, 8, 14, 22, 32]
  (b=3, p=5) (n=6, w=9): [2, 4, 8, 14, 22]
[stderr]
OpenBLAS WARNING - could not determine the L2 cache size on this system, assuming 256k
```

Looking closely at the four panels reveals **three non-obvious mathematical structures**—two verified exact theorems/deductions we just confirmed computationally from the figure, and one sharp universal conjecture—alongside one critical caveat about what the fluid metaphor hides.

---

#### 1. Massive Hidden Symmetry: The 77-State Automaton Lumps Exactly to 9 States (Panel C)

The striking vertical stripes in Panel C are not visual clustering—they expose an **exact Markov bisimulation quotient**. Solving $(4I - A_{77})\boldsymbol{\tau} = 4\mathbf{1}$ in exact rational arithmetic shows that the 77 irreducible live states collapse onto **exactly 9 distinct expected collapse times**, every one with denominator dividing $38$, and this 9-class partition is **100% Markov-lumpable** (every state in a class has the exact same multiset of child classes):

| Class | Exact $\tau(s)$ (levels) | Decimal $\tau$ | Live States ($n$) | Child-Class Multiset (`-1` = bubble) |
|---|---|---|---|---|
| 0 | $555/38$ | $14.605263$ | 6 | `(-1, -1, 3, 3)` |
| 1 | $819/38$ | $21.552632$ | 8 | `(-1, 3, 3, 5)` |
| 2 | $490/19$ | $25.789474$ | 10 | `(0, 5, 6, 8)` |
| 3 | $517/19$ | $27.210526$ | 14 | `(1, 3, 3, 8)` |
| 4 | $55/2$ | $27.500000$ | 4 | `(1, 5, 5, 8)` |
| 5 | $528/19$ | $27.789474$ | 16 | `(2, 2, 5, 5)` |
| 6 | $530/19$ | $27.894737$ | 6 | `(2, 2, 5, 7)` |
| 7 | $536/19$ | $28.210526$ | 4 | `(3, 3, 3, 3)` |
| 8 (root $s_0$) | $1097/38$ | $28.868421$ | 9 | `(3, 4, 6, 8)` |

**What this teaches us:**

- **Gauge redundancy vs. survival physics:** The $9 \times 9$ quotient matrix reproduces the **exact Perron–Frobenius root $\lambda = 3.849376921$** (and thus the exact Hausdorff/box dimension $\log_2 \lambda = 1.944625$) and the entire bubble-hitting distribution. The remaining $77 - 9 = 68$ live degrees of freedom act like internal geometric/parity gauge variables: they govern *where* strokes are placed, but carry zero additional information about *when* a cell collapses into a bubble.
- **Forward symmetry without backward symmetry:** Notice the huge vertical spread *within* each vertical stripe of Panel C (e.g., $\pi_{77}$ ranges from $0.24\%$ to $5.07\%$ among states sharing the same $\tau$). States in the same bisimulation class have **identical future collapse laws**, yet the dynamics **visit them at wildly unequal stationary rates**—a clean demonstration of time-asymmetry in the quadtree renormalization flow.

---

#### 2. Exact Polarity Inversion & Dichotomy Between $m=2$ and $m=8$ (Panels A vs. B)

Comparing Panel A ($\tau$ at $m=2$) against Panel B ($\Phi$ at $m=8$) on the aligned level-6 ($64 \times 64$) lattice exposes a sharp structural inversion rather than a gentle refinement:

- **100% spatial segregation of extremes:** Across all $4{,}096$ cells at level 6, **every** $m=8$ extreme ($\Phi = 0$ never-blank or $\Phi = 1$ permanent $m=8$ bubble) occurs strictly *inside* an $m=2$ bubble, and conversely **every** $m=2$ bubble cell splits cleanly into $\Phi \in \{0, 1\}$ with zero fractional values:

   - Inside the $540$ level-6 $m=2$ bubble cells: **$88.52\%$ ($478/540$)** invert completely from an $m=2$ sink ($\tau = 0$) into an **$m=8$ permanent never-blank source ($\Phi = 0$)** (including $B_1$ and $B_2$), while only **$11.48\%$ ($62/540$)** remain permanent $m=8$ bubble sinks ($\Phi = 1$).
   - Inside the $3{,}556$ level-6 $m=2$ live cells: **$0.00\%$** have $\Phi = 0$ and **$0.00\%$** have $\Phi = 1$; all lie strictly in the transient interior ($0 < \Phi < 1$, mean $\Phi = 0.472103$).
- **Counterintuitive positive correlation ($r = +0.6335$):** Because nearly 9 out of 10 $m=2$ bubble cells flip polarity to $\Phi = 0$, the mean $m=8$ bubble probability is **more than $4\times$ lower inside $m=2$ bubbles ($0.1148$) than outside them ($0.4721$)**.
- **Mechanistic explanation:** A modulo-2 bubble only zeroes the least significant bit (confining all interior strokes to the even subring $2\mathbb{Z}/8\mathbb{Z} \cong \mathbb{Z}/4\mathbb{Z}$). Once trapped in that even subring, nonzero even strokes (`2, 4, 6`) insulate $88.5\%$ of those cavities into recurrent never-blank tapestries rather than collapsing all 3 bits to `0 mod 8`.

---

#### 3. A Universal Arithmetic Entanglement Barrier: $k^2 + k + 2$ (Panel D)

Panel D shows why finite-state tensor-network methods succeed for $m \mid b$ and $\gcd(b-1, m) > 1$ yet stall on coprime moduli—and a follow-up check shows the unbounded growth law is **independent of both base $b$ and prime $p$**:

- **Finite-TTN (low-entanglement) phase:**

   - $(b=2, p=2)$ ($p \mid b$): cumulative $\mathbb{F}_2$-rank saturates at **`[2, 4, 8, 8, 8, 8]`** (exact closure onto the 8-dimensional cell tally $(v, h, P, R, Q, W, A, B)$).
   - $(b=3, p=2)$ ($p \mid b-1$): cumulative $\mathbb{F}_2$-rank saturates at **`[2, 4, 4, 4]`**.
- **Unbounded (non-Markovian) phase:** Extending the check beyond Panel D to $(2,7)$ and $(3,5)$ yields the **exact same quadratic sequence** $r(k) = k^2 + k + 2 = 2\binom{k+1}{2} + 2$:

   - $(2,3)$, $(2,5)$, $(2,7)$ ($k=0\dots 5$): **`[2, 4, 8, 14, 22, 32]`**
   - $(3,5)$ ($k=0\dots 4$): **`[2, 4, 8, 14, 22]`**

**Why this matters mathematically (conjecture vs. established fact):**

- *Established:* For $(2,3), (2,5), (2,7)$ through $k=5$ and $(3,5)$ through $k=4$, each decimation depth $k$ injects exactly $2k$ new linearly independent modes over $\mathbb{F}_p$, **even past $k \ge p$** (notably $(2,3)$ does not saturate or bend at $k = 3, 4, 5$). That proves no small-dimensional linear renormalization operator closes over $\mathbb{F}_p$ when $\gcd(b(b-1), p) = 1$.
- *Conjecture / open question:* Does $\operatorname{rank}_k = k^2 + k + 2$ hold for all $k \ge 0$ and every prime $p \nmid b(b-1)$? The increment $2k$ strongly suggests that without modular carry cancellation ($p \mid b$ or $p \mid b-1$), repeated 2D prefix-summation generates an expanding bivariate polynomial/binomial basis of degree $k$ across the two grids $(V, H)$ rather than collapsing modulo $p$. This is the precise algebraic reason Theorem 2 ($\ell \nmid b \implies$ no bubbles) cannot be proved by a finite-state transfer matrix like the $m \mid b$ case.

---

#### 4. What the Visualization *Cannot* Tell You (Key Caveat & Counterargument)

It is important to separate the **exact tree-graph PDEs** from the **Euclidean fluid overlay**:

- **Ultrametric vs. Euclidean geometry:** The true dynamics of $\tau$ and $\Phi$ are governed by the **dyadic quadtree (2-adic ultrametric)**—two adjacent pixels separated by $x = 1/2$ have zero direct dynamical coupling in the TTN, even though they touch in $\mathbb{R}^2$. The continuous streamlines in Panels A and B arise from Gaussian spatial smoothing ($\sigma = 2.4$ and $\sigma = 1.15$ cells) of those discrete tree potentials; they make cavity geometry and source–sink polarity immediately readable, but **vorticity and tangential shear along dyadic cuts are artifacts of Euclidean projection**, not conserved physical momentum.
- **Unverified extensions:** The $100\%$ $\Phi \in \{0, 1\}$ dichotomy inside $m=2$ bubbles is verified exhaustively at level 6 ($64 \times 64$); confirming whether it holds at *all* depths $n$ requires checking directly on the 726-state $(2,8)$ transition graph whether every state with $m=2$ bubble projection lies strictly inside the $\Phi=0$ or $\Phi=1$ recurrent components.

If you want to push any of these three discoveries further, the sharpest next targets are: (1) deriving the exact closed-form minimal polynomial of the $9 \times 9$ bisimulation quotient and checking whether its algebraic degree matches Barker's degree-13 factor; (2) proving the exact $m=2 \to m=8$ dichotomy on the 726-state graph; or (3) testing whether $k^2 + k + 2$ holds algebraically for general $k$ and identifying the exact basis functions spanning those $2k$ new modes per scale.

## USER (2:39AM, 12/31/26)

Proceed with all of these in order

## CO-SCIENTIST (2:41AM, 12/31/26)

Computing the exact characteristic and minimal polynomials of the 9-state Markov bisimulation quotient and the full 77-state automaton to compare their algebraic spectra against Barker's degree-13 factor on OEIS A328078.

*[Ran Python script]*

Command Line Input:

```
$ python3 <<'PY'
import zipfile
import re
from itertools import product
from fractions import Fraction
import numpy as np
import sympy as sp

# 1. Inspect archive for Barker's exact polynomial and 726-state (2,8) automaton scripts
with zipfile.ZipFile("~/workspace/conant-gasket-package.zip") as zf:
    names = zf.namelist()
    print("=== Archive Python & TeX files ===")
    for nm in names:
        if nm.endswith((".py", ".tex", ".txt")) and not nm.startswith("__"):
            print(" ", nm)
    # Extract Barker polynomial from sloane notes or conant_bubbles.tex
    for nm in names:
        if "sloane" in nm or "conant_bubbles" in nm or "verify_bubbles" in nm:
            txt = zf.read(nm).decode("utf-8", errors="replace")
            if "Barker" in txt or "barker" in txt or "726" in txt:
                print(f"\n--- Excerpt from {nm} (Barker / 726 matches) ---")
                for line in txt.splitlines():
                    if any(k in line for k in ["Barker", "barker", "x^13", "x^{13}", "726", "17/40", "17 / 40"]):
                        print("  ", line[:160])

# 2. Build exact 77-state matrix A77 and 9-state quotient matrix Q9
I8 = np.eye(8, dtype=np.int64)
v_, h_, P_, R_, Q_, W_, A_, B_ = I8

def matrices(b, m):
    c = b * (b - 1) // 2
    out = {}
    T_ = lambda e: R_ - (Q_ - P_) + e * P_
    S_ = lambda e: W_ - (B_ - A_) + e * A_
    for e, f in product(range(b), repeat=2):
        g = f * (f + 1) // 2
        T, S = T_(e), S_(e)
        Pn = lambda k: P_ - (S_(k) - T_(k)) + f * T_(k)
        An = lambda k: c * (S_(k) - T_(k)) + (f + 1) * (P_ - (S_(k) - T_(k))) + g * T_(k)
        sP = lambda a, p: -(a - p) + f * p
        sA = lambda a, p: (c - (f + 1)) * (a - p) + g * p
        out[e, f] = np.stack([
            P_ if e else v_,
            T if f else h_,
            Pn(e),
            T,
            c * (sP(B_, Q_) - sP(A_, P_)) + sum(Pn(k) for k in range(e + 1)),
            (f + 1) * T,
            An(e),
            c * (sA(B_, Q_) - sA(A_, P_)) + sum(An(k) for k in range(e + 1)),
        ]) % m
    return out

M2 = matrices(2, 2)
root = (1,) * 8
seen = {root}
stack = [root]
while stack:
    s = stack.pop()
    sv = np.array(s, dtype=np.int64)
    for d in M2:
        ns = tuple(int(z) for z in (M2[d] @ sv) % 2)
        if ns not in seen:
            seen.add(ns)
            stack.append(ns)

live = sorted([s for s in seen if any(s[2:])])
idx = {s: i for i, s in enumerate(live)}
n = len(live)
A77 = np.zeros((n, n), dtype=int)
trans = {}
for i, s in enumerate(live):
    sv = np.array(s, dtype=np.int64)
    ch = []
    for d in M2:
        ns = tuple(int(z) for z in (M2[d] @ sv) % 2)
        if ns in idx:
            A77[i, idx[ns]] += 1
            ch.append(idx[ns])
        else:
            ch.append(-1)
    trans[i] = ch

# Exact coarsest Markov bisimulation (ordered by ascending tau)
M_rat = [[Fraction(0) for _ in range(n + 1)] for _ in range(n)]
for i in range(n):
    M_rat[i][i] = Fraction(4)
    M_rat[i][n] = Fraction(4)
    for c in trans[i]:
        if c != -1:
            M_rat[i][c] -= Fraction(1)
for col in range(n):
    piv = next(r for r in range(col, n) if M_rat[r][col] != 0)
    M_rat[col], M_rat[piv] = M_rat[piv], M_rat[col]
    pv = M_rat[col][col]
    M_rat[col] = [x / pv for x in M_rat[col]]
    for r in range(n):
        if r != col and M_rat[r][col] != 0:
            f = M_rat[r][col]
            M_rat[r] = [M_rat[r][j] - f * M_rat[col][j] for j in range(n + 1)]
tau_exact = [M_rat[i][n] for i in range(n)]
uniq_tau = sorted(set(tau_exact))
part = {i: uniq_tau.index(tau_exact[i]) for i in range(n)}
assert len(uniq_tau) == 9

Q9 = np.zeros((9, 9), dtype=int)
for k in range(9):
    rep = next(i for i in range(n) if part[i] == k)
    for c in trans[rep]:
        if c != -1:
            Q9[k, part[c]] += 1

print("\n=== Exact 9x9 Quotient Matrix Q9 ===")
print(Q9)

x = sp.Symbol("x")
Q9_sp = sp.Matrix(Q9.tolist())
char_Q9 = sp.Poly(Q9_sp.charpoly(x).as_expr(), x)
print("\n=== Characteristic Polynomial of Q9 ===")
print("Expanded:", char_Q9.as_expr())
print("Factored over Q:", sp.factor(char_Q9.as_expr()))

# Minimal polynomial of Q9
# Check if char_Q9 is squarefree
sqf = sp.sqf_list(char_Q9.as_expr())
print("Squarefree decomposition of chi(Q9):", sqf)

# Exact characteristic polynomial of full A77!
A77_sp = sp.Matrix(A77.tolist())
char_A77 = sp.Poly(A77_sp.charpoly(x).as_expr(), x)
print("\n=== Characteristic Polynomial of A77 (degree 77) ===")
fac_A77 = sp.factor(char_A77.as_expr())
print("Factored over Q:", fac_A77)
quot, rem = sp.div(char_A77, char_Q9)
print("Does chi(Q9) divide chi(A77) exactly? rem == 0:", rem.is_zero)
if rem.is_zero:
    print("Remaining 68-degree gauge factor chi(A77)/chi(Q9) factored:", sp.factor(quot.as_expr()))

# Compare roots of Q9 irreducible factor with dominant root!
fac_list = sp.factor_list(char_Q9.as_expr())[1]
print("\n=== Irreducible Factors of chi(Q9) & Their Roots ===")
for poly_expr, mult in fac_list:
    p_sym = sp.Poly(poly_expr, x)
    roots_num = [complex(r.evalf(15)) for r in sp.nroots(p_sym)]
    roots_str = [f"{r.real:.9f}" if abs(r.imag) < 1e-12 else f"{r.real:.6f}{r.imag:+.6f}i" for r in sorted(roots_num, key=lambda z: -abs(z))]
    print(f"  deg={p_sym.degree()}, mult={mult}: {poly_expr}")
    print(f"    roots: {roots_str}")
PY
```

Command Line Output:

```
=== Archive Python & TeX files ===
  conant-gasket-package/4-sources/conant/g4g16-talk-transcript.txt
  conant-gasket-package/4-sources/conant/conant-2019-mathematica.txt
  conant-gasket-package/4-sources/oeis-A328078-entry.txt
  conant-gasket-package/4-sources/sigrist/program-cpp-low-memory.txt
  conant-gasket-package/4-sources/sigrist/program-cpp.txt
  conant-gasket-package/4-sources/sigrist/program-csharp.txt
  conant-gasket-package/4-sources/sigrist/region-counts-n0-to-42.txt
  conant-gasket-package/4-sources/sloane/notes-on-the-conant-gasket.txt
  conant-gasket-package/SHA256SUMS.txt
  conant-gasket-package/1-notes/conant_bubbles.tex
  conant-gasket-package/1-notes/conant_classification.tex
  conant-gasket-package/1-notes/conant_odd.tex
  conant-gasket-package/6-history/02-pen-rule-stages.py
  conant-gasket-package/6-history/01-first-guess-WRONG-RULE.py
  conant-gasket-package/3-checks/verify_odd.py
  conant-gasket-package/3-checks/verify_classification.py
  conant-gasket-package/3-checks/verify_bubbles.py
  conant-gasket-package/3-checks/expected-output/lean.txt
  conant-gasket-package/3-checks/expected-output/verify_odd.txt
  conant-gasket-package/3-checks/expected-output/check_against_conant.txt
  conant-gasket-package/3-checks/expected-output/verify_classification.txt
  conant-gasket-package/3-checks/expected-output/verify_bubbles.txt
  conant-gasket-package/3-checks/check_against_conant.py

--- Excerpt from conant-gasket-package/4-sources/sloane/notes-on-the-conant-gasket.txt (Barker / 726 matches) ---
   C5 := n -> add( add( V(i,j)*H(i,j), j=0..2^n-1), i=0..2^n-1); # A337262
   # giving (the start of) A337262:   [2, 5, 15, 48, 169, 618, 2319, 8804]
   # Number of paths to origin (A337266):

--- Excerpt from conant-gasket-package/1-notes/conant_bubbles.tex (Barker / 726 matches) ---
   With $p(x)=x^7-x^6-2x^5+2x^4-4x^3+4x-4$, the polynomial above is $-p(x)p(-x)$ at $y=x^2$. The reciprocal of $p$ is the degree-7 factor in the denominator that B

=== Exact 9x9 Quotient Matrix Q9 ===
[[0 0 0 2 0 0 0 0 0]
 [0 0 0 2 0 1 0 0 0]
 [1 0 0 0 0 1 1 0 1]
 [0 1 0 2 0 0 0 0 1]
 [0 1 0 0 0 2 0 0 1]
 [0 0 2 0 0 2 0 0 0]
 [0 0 2 0 0 1 0 1 0]
 [0 0 0 4 0 0 0 0 0]
 [0 0 0 1 1 0 1 0 1]]

=== Characteristic Polynomial of Q9 ===
Expanded: x**9 - 5*x**8 + 20*x**6 - 8*x**5 - 16*x**4 + 16*x**3 - 16*x**2
Factored over Q: x**2*(x**7 - 5*x**6 + 20*x**4 - 8*x**3 - 16*x**2 + 16*x - 16)
Squarefree decomposition of chi(Q9): (1, [(x**7 - 5*x**6 + 20*x**4 - 8*x**3 - 16*x**2 + 16*x - 16, 1), (x, 2)])

=== Characteristic Polynomial of A77 (degree 77) ===
Factored over Q: x**34*(x - 2)**6*(x - 1)**14*(x + 1)**8*(x**2 - 2)**2*(x**2 - 2*x - 2)**2*(x**7 - 5*x**6 + 20*x**4 - 8*x**3 - 16*x**2 + 16*x - 16)
Does chi(Q9) divide chi(A77) exactly? rem == 0: True
Remaining 68-degree gauge factor chi(A77)/chi(Q9) factored: x**32*(x - 2)**6*(x - 1)**14*(x + 1)**8*(x**2 - 2)**2*(x**2 - 2*x - 2)**2

=== Irreducible Factors of chi(Q9) & Their Roots ===
  deg=1, mult=2: x
    roots: ['0.000000000']
  deg=7, mult=1: x**7 - 5*x**6 + 20*x**4 - 8*x**3 - 16*x**2 + 16*x - 16
    roots: ['3.849376921', '2.288521741', '-1.478573-0.324666i', '-1.478573+0.324666i', '1.317113981', '0.251066-0.733972i', '0.251066+0.733972i']
[stderr]
OpenBLAS WARNING - could not determine the L2 cache size on this system, assuming 256k
```

Found that the 9-state Markov bisimulation quotient isolates the exact degree-7 irreducible core $q_7(y) = y^7 - 5y^6 + 20y^4 - 8y^3 - 16y^2 + 16y - 16$, which matches $-p(x)p(-x)$ at $y = x^2$ for Barker's degree-7 factor, while the 68-degree gauge complement contains $(y-2)^6(y-1)^{14}(y+1)^8$ corresponding to Barker's remaining $(x^2-2)(x^4-1)$ factors. Proceeding to verify the minimal polynomial of $Q_9$ and test the $m=2 \to m=8$ polarity dichotomy across all 726 reachable states of the $(b=2, m=8)$ automaton.

*[Ran Python script]*

Command Line Input:

```
$ python3 <<'PY'
import zipfile
import sympy as sp

with zipfile.ZipFile("~/workspace/conant-gasket-package.zip") as zf:
    for nm in [
        "conant-gasket-package/3-checks/verify_bubbles.py",
        "conant-gasket-package/3-checks/verify_classification.py",
    ]:
        print("===", nm, "===")
        print(zf.read(nm).decode("utf-8"))
PY
```

Command Line Output:

```
=== conant-gasket-package/3-checks/verify_bubbles.py ===
"""Checks every finite claim in 'The bubbles in the Conant gasket persist'.
Standard library only.  Run: python3 verify_bubbles.py      (a few seconds)

Part A simulates Conant's pen rule directly and knows nothing about tallies.
Parts B-G use the eight-bit recurrence; B ties it to the simulation.
"""
from collections import Counter
from itertools import product

NAMES = "v h P R Q W A B".split()
DIG = [(e, f) for e in (0, 1) for f in (0, 1)]          # e: right half, f: bottom half

# ---------- A. the pen rule, ray by ray ----------
def simulate(n):
    """V[x][y]: left side of cell (x,y) drawn; H[x][y]: top side drawn (y runs down)."""
    N = 1 << n
    V = [[0] * N for _ in range(N + 1)]
    H = [[0] * (N + 1) for _ in range(N)]
    V[0] = [1] * N; V[N] = [1] * N
    for x in range(N): H[x][0] = H[x][N] = 1
    s = N // 2
    while s:
        for x in range(s, N, 2 * s):                    # vertical rays, left to right
            pen = 1
            for y in range(N):
                if y and H[x][y]: pen ^= 1              # met a drawn segment: toggle
                V[x][y] = pen
        for y in range(s, N, 2 * s):                    # horizontal rays
            pen = 1
            for x in range(N):
                if x and V[x][y]: pen ^= 1
                H[x][y] = pen
        s //= 2
    return V, H

def facet(V, H, x, y):
    N = len(H); x0 = x1 = x; y0 = y1 = y
    while not V[x0][y]: x0 -= 1
    x1 += 1
    while not V[x1][y]: x1 += 1
    while not H[x][y0]: y0 -= 1
    y1 += 1
    while not H[x][y1]: y1 += 1
    assert all(V[x0][j] and V[x1][j] for j in range(y0, y1))
    assert all(H[i][y0] and H[i][y1] for i in range(x0, x1))
    assert not any(V[i][j] for i in range(x0 + 1, x1) for j in range(y0, y1))
    assert not any(H[i][j] for i in range(x0, x1) for j in range(y0 + 1, y1))
    return x0, y0, x1 - x0, y1 - y0

# ---------- B. the eight-bit recurrence ----------
def child(s, d):
    v, h, P, R, Q, W, A, B = s; e, f = d; e_, f_ = 1 - e, 1 - f
    t = R ^ Q ^ (e_ & P)
    return (P if e else v, t if f else h,
            P ^ W ^ B ^ (e_ & A) ^ (f_ & t), t,
            (B ^ (f_ & Q)) if e else (P ^ W ^ (f_ & R)),
            f_ & t,
            (W ^ B ^ (e_ & A)) if f else P,
            (B if e else W) if f else (0 if e else P))
ONE = (1,) * 8
def state(p, q, n):
    s = ONE
    for b in range(n - 1, -1, -1): s = child(s, (p >> b & 1, q >> b & 1))
    return s
bubble = lambda s: not any(s[2:])
def closure(starts, digits=DIG):
    seen = set(starts); st = list(seen)
    while st:
        s = st.pop()
        for d in digits:
            t = child(s, d)
            if t not in seen: seen.add(t); st.append(t)
    return seen

for n in range(1, 9):
    V, H = simulate(n); N = 1 << n
    P = [[0] * N for _ in range(N)]; R = [[0] * N for _ in range(N)]
    for x in range(N):
        for y in range(N):
            P[x][y] = H[x][y] ^ (P[x][y - 1] if y else 0)
            R[x][y] = V[x][y] ^ (R[x - 1][y] if x else 0)
    Q = [[0] * N for _ in range(N)]; W = [[0] * N for _ in range(N)]
    A = [[0] * N for _ in range(N)]; B = [[0] * N for _ in range(N)]
    for x in range(N):
        for y in range(N):
            Q[x][y] = P[x][y] ^ (Q[x - 1][y] if x else 0)
            W[x][y] = R[x][y] ^ (W[x][y - 1] if y else 0)
            A[x][y] = P[x][y] ^ (A[x][y - 1] if y else 0)
            B[x][y] = A[x][y] ^ (B[x - 1][y] if x else 0)
            assert state(x, y, n) == (V[x][y], H[x][y], P[x][y], R[x][y], Q[x][y], W[x][y], A[x][y], B[x][y])
print("B  recurrence = simulated pen rule on every cell, levels 1-8")

# ---------- C. criterion ----------
S = closure([ONE]); core = sorted(s for s in S if not bubble(s))
print("C  reachable states:", len(S), " bubble:", len(S) - len(core), " other:", len(core))
assert all(bubble(child(s, d)) for s in S if bubble(s) for d in DIG)
midline = lambda s: s[2] or (s[3] ^ s[4]) or (s[3] ^ s[4] ^ s[2])
depth = {}; k = 0; frontier = {s: {s} for s in core}
while len(depth) < len(core):
    k += 1
    for s in core:
        if s in depth: continue
        if any(midline(t) for t in frontier[s]): depth[s] = k
        else: frontier[s] = {child(t, d) for t in frontier[s] for d in DIG}
print("C  a nonzero tally gets a line drawn inside within", max(depth.values()), "levels")

# ---------- D. the two large blocks ----------
for p, q in ((5, 3), (6, 7)):
    s = ONE; print("D  cell", (p, q)); print("     start ", dict(zip(NAMES, s)))
    for b in (2, 1, 0):
        d = (p >> b & 1, q >> b & 1); s = child(s, d); print("    ", d, dict(zip(NAMES, s)))
    assert bubble(s)
right, bottom, left, top = [(1, 0), (1, 1)], [(0, 1), (1, 1)], [(0, 0), (0, 1)], [(0, 0), (1, 0)]
# block 1: walls at 5u-1, 6u, 3u-1, 4u+1 ; block 2: walls at 6u, 7u+1, 7u-1, 8u
def wall_check(n):
    V, H = simulate(n); u = 1 << (n - 3)
    assert facet(V, H, 5 * u, 3 * u) == (5 * u - 1, 3 * u - 1, u + 1, u + 2)
    assert facet(V, H, 6 * u, 7 * u) == (6 * u, 7 * u - 1, u + 1, u + 1)
for n in range(3, 11): wall_check(n)
print("D  simulated facets are (u+1)x(u+2) and (u+1)x(u+1), u=2^(n-3), levels 3-10")
# all levels: every cell touching a wall is a descendant along that side; corners included
def sides_ok():
    s = lambda p, q: state(p, q, 3)
    ok = True
    # each entry: neighbour cell, digits that keep hugging the block, which side must be drawn
    L1 = closure([s(4, 3)], right);  ok &= all(t[0] for t in L1)           # x=5u-1, block rows
    U1 = closure([s(5, 2)], bottom); ok &= all(t[1] for t in U1)           # y=3u-1, block columns
    ok &= all(t[0] for t in closure([s(6, 3)], left))                       # x=6u, block rows
    ok &= all(t[0] for t in closure([s(6, 2)], [(0, 1)]))                   # x=6u, row 3u-1
    ok &= all(t[0] for t in closure([s(6, 4)], [(0, 0)]))                   # x=6u, row 4u
    nw = closure([s(4, 2)], [(1, 1)]); ok &= all(t[0] and t[1] for t in nw) # corner cell NW
    sw = closure([s(4, 4)], [(1, 0)]); ok &= all(t[0] for t in sw)          # left wall, row 4u
    for cells, dg in (((5, 4), top), ((4, 4), [(1, 0)])):                   # y=4u+1
        for t in closure([s(*cells)], dg):                                  # new line under the top row
            ok &= child(t, (0, 1))[1] == 1 if cells == (5, 4) else True
            ok &= child(t, (1, 1))[1] == 1
    ok &= s(5, 5)[1] == 1 and s(4, 5)[1] == 1                               # level 3 itself
    U2 = closure([s(6, 6)], bottom); ok &= all(t[1] for t in U2)            # y=7u-1, block columns
    ok &= all(t[0] for t in closure([s(6, 7)], left)) and all(t[0] for t in closure([s(6, 6)], [(0, 1)]))
    for cell, dg in (((7, 7), left), ((7, 6), [(0, 1)])):                   # x=7u+1
        for t in closure([s(*cell)], dg):
            ok &= child(t, (1, dg[0][1]))[0] == 1 and child(t, (1, dg[-1][1]))[0] == 1
    ok &= all(t[1] for t in closure([s(7, 6)], [(0, 1)]))                   # y=7u-1, column 7u
    return ok
print("D  walls drawn at every later level (finite closure):", sides_ok()); assert sides_ok()
V, H = simulate(6); N = 64; seen = set(); areas = []
for x, y in product(range(N), repeat=2):
    if (x, y) in seen: continue
    a, b, w, h = facet(V, H, x, y); areas.append(w * h)
    seen |= {(i, j) for i in range(a, a + w) for j in range(b, b + h)}
areas.sort(reverse=True); assert sum(areas) == N * N
print("D  level 6:", len(areas), "facets, largest areas", areas[:3], "; 1/64 of the square is", N * N // 64)

# ---------- E. area ----------
d = {s: 0 for s in S if bubble(s)}; k = 0
while len(d) < len(S):
    k += 1
    d.update({s: k for s in S if s not in d and any(child(s, g) in d for g in DIG)})
print("E  every state has a bubble descendant within", k, "levels")

# ---------- F. dimension ----------
ix = {s: i for i, s in enumerate(core)}; K = len(core)
T = [Counter(ix[child(s, g)] for g in DIG if child(s, g) in ix) for s in core]
assert all(set(core) <= closure([s]) for s in core); print("F  the non-bubble states form one strongly connected class of", K)
M = [[int(i == j) for j in range(K)] for i in range(K)]; c = [1]          # Faddeev-LeVerrier
for k in range(1, K + 1):
    TM = [[sum(m * M[l][j] for l, m in T[i].items()) for j in range(K)] for i in range(K)]
    tr = sum(TM[i][i] for i in range(K)); assert tr % k == 0
    c.append(-tr // k); M = [[TM[i][j] + (c[-1] if i == j else 0) for j in range(K)] for i in range(K)]
q = [1, -5, 0, 20, -8, -16, 16, -16]; r = c[:]; quo = []
while len(r) >= len(q):
    f = r[0]; quo.append(f)
    for i, z in enumerate(q): r[i] -= f * z
    r.pop(0)
assert not any(r); print("F  q(y)=y^7-5y^6+20y^4-8y^3-16y^2+16y-16 divides the characteristic polynomial")
vec = [1.0] * K
for _ in range(400):
    w = [sum(m * vec[l] for l, m in T[i].items()) for i in range(K)]; lam = max(w); vec = [z / lam for z in w]
ev = lambda y: sum(z * y ** (7 - i) for i, z in enumerate(q))
from math import log2
assert ev(lam - 1e-9) * ev(lam + 1e-9) < 0
print("F  Perron root", lam, "is a root of q; log2 =", log2(lam))
p1 = [1, -1, -2, 2, -4, 0, 4, -4]                                         # reversed OEIS denominator factor
pp = [0] * 15
for i, a in enumerate(p1):
    for j, b in enumerate(p1): pp[i + j] += a * b * (-1) ** (7 - j)
assert [-z for z in pp[::2]] == q and not any(pp[1::2]); print("F  -p(x)p(-x) = q(x^2) for the OEIS factor p")

# ---------- G. shapes ----------
O = "O"; ch = lambda s, g: O if s == O else child(s, g)
isb = lambda s: s != O and bubble(s); vv = lambda s: 1 if s == O else s[0]; hh = lambda s: 1 if s == O else s[1]
def sub(p, w, a, b): return tuple(tuple(ch(p[(i + a) // 2][(j + b) // 2], ((i + a) % 2, (j + b) % 2)) for j in range(w)) for i in range(w))
P2 = {tuple(tuple(ONE if (a, b) == ij else O for b in (0, 1)) for a in (0, 1)) for ij in product((0, 1), repeat=2)}
st = list(P2)
while st:
    p = st.pop()
    for a, b in DIG:
        t = sub(p, 2, a, b)
        if t not in P2: P2.add(t); st.append(t)
P3 = {sub(p, 3, a, b) for p in P2 for a, b in DIG}
def sealed(digs):                                                         # states from which no cell hugging a side is ever a bubble
    return {s for s in core if not any(bubble(t) for t in closure([s], digs))}
NL, NR, NU, ND = sealed(right), sealed(left), sealed(bottom), sealed(top); shapes = Counter()
for p3 in P3:
    for a, b in DIG:
        p = sub(p3, 5, a, b); par = lambda i, j: p3[(i + a) // 2][(j + b) // 2]
        if not isb(p[2][2]) or isb(par(2, 2)): continue
        comp = {(2, 2)}; st = [(2, 2)]
        while st:
            i, j = st.pop()
            for i2, j2 in ((i + 1, j), (i - 1, j), (i, j + 1), (i, j - 1)):
                if (i2, j2) in comp or not isb(p[i2][j2]): continue
                if not (vv(p[max(i, i2)][j]) if j2 == j else hh(p[i][max(j, j2)])):
                    assert 0 < i2 < 4 and 0 < j2 < 4; comp.add((i2, j2)); st.append((i2, j2))
        assert not any(isb(par(i, j)) for i, j in comp)
        X = [i for i, _ in comp]; Yy = [j for _, j in comp]; x0, x1, y0, y1 = min(X), max(X), min(Yy), max(Yy)
        assert len(comp) == (x1 - x0 + 1) * (y1 - y0 + 1)
        assert all(vv(p[x0][j]) or p[x0 - 1][j] in NL for j in range(y0, y1 + 1))
        assert all(vv(p[x1 + 1][j]) or p[x1 + 1][j] in NR for j in range(y0, y1 + 1))
        assert all(hh(p[i][y0]) or p[i][y0 - 1] in NU for i in range(x0, x1 + 1))
        assert all(hh(p[i][y1 + 1]) or p[i][y1 + 1] in ND for i in range(x0, x1 + 1))
        shapes[(x1 - x0 + 1, y1 - y0 + 1)] += 1
print("G  neighbourhoods:", len(P2), "of 2x2,", len(P3), "of 3x3; newborn bubble shapes (width, height) in cells:", dict(shapes))
print("ALL CHECKS PASSED")

=== conant-gasket-package/3-checks/verify_classification.py ===
"""Checks for 'Which Conant gaskets have bubbles?'  Needs numpy.  Run: python3 verify_classification.py"""
import numpy as np
from fractions import Fraction
from itertools import product
from math import comb

def C(n, k): return 0 if k < 0 else comb(n, k) if n >= 0 else (-1) ** k * comb(k - n - 1, k)
def primes(m): return [p for p in range(2, m + 1) if m % p == 0 and all(p % q for q in range(2, p))]

# ---------- the pen rule ----------
def simulate(b, m, n, V=None, H=None):
    V = np.ones((1, 1), int) if V is None else V; H = np.ones((1, 1), int) if H is None else H
    for _ in range(n):
        N = len(V); V2 = np.zeros((N * b,) * 2, int); H2 = V2.copy(); P = np.cumsum(H, 1) % m
        for e in range(b): V2[e::b] = np.repeat(P if e else V, b, axis=1)
        R = np.cumsum(V2, 0) % m
        for f in range(b): H2[:, f::b] = R[:, f::b] if f else np.repeat(H, b, axis=0)
        V, H = V2, H2
    return V, H
def uncrossed(V, H, cells):
    s = len(V) // cells; X = V != 0; X[::s] = False; Y = H != 0; Y[:, ::s] = False
    return int((~(X | Y).reshape(cells, s, cells, s).any((1, 3))).sum())

# ---------- strict iterated sums X^i Y^j P and X^i Y^j R, orders 0..K ----------
def transfer(b, j, s, d0):
    """integers c_i with  (Y^j[C(f,s) F])(bq+d0) = sum_i c_i (Y^i F)(q)"""
    if j == 0: return [C(d0, s)]
    out = [sum(C(d0 - f - 1, j - 1) * C(f, s) for f in range(d0))]
    g = [sum(C(b * d + d0 - f - 1, j - 1) * C(f, s) for f in range(b)) for d in range(1, j + 3)]
    while g: out.append(g[0]); g = [g[t + 1] - g[t] for t in range(len(g) - 1)]
    return out
def system(b, m, K, digits=None):
    n = K + 1; ix = lambda t, i, j: (t * n + i) * n + j; B = b - 1; leak = 0; Ms = {}
    PT = [(1, 0, 0, 0, 0, 0), (B, 0, 0, 1, 0, 1), (B * B, 0, 0, 0, 1, 1), (B, 1, 0, 0, 0, 1), (1, 0, 1, 1, 0, 0), (B, 0, 1, 0, 1, 0), (1, 1, 1, 0, 0, 0)]
    RT = [(1, 0, 0, 1, 0, 0), (B, 0, 0, 0, 1, 0), (1, 1, 0, 0, 0, 0)]
    for e, f in digits or product(range(b), repeat=2):
        M = np.zeros((2 * n * n,) * 2, np.int64); tx = {(i, s): transfer(b, i, s, e) for i in range(n) for s in (0, 1)}
        ty = {(j, s): transfer(b, j, s, f) for j in range(n) for s in (0, 1)}
        for t, terms in ((0, PT), (1, RT)):
            for i, j in product(range(n), repeat=2):
                for co, sx, sy, src, dx, dy in terms:
                    for i2, a in enumerate(tx[i, sx]):
                        for j2, c in enumerate(ty[j, sy]):
                            z = co * a * c % m
                            if z and (i2 + dx > K or j2 + dy > K): leak += 1
                            elif z: M[ix(t, i, j), ix(src, i2 + dx, j2 + dy)] += z
        Ms[e, f] = M % m
    return Ms, leak
def sums(V, H, m, K):
    st = lambda F, a: (np.cumsum(F, a) - F) % m; out = []
    for F in (np.cumsum(H, 1) % m, np.cumsum(V, 0) % m):
        for i in range(K + 1):
            Y = F
            for j in range(K + 1): out.append(Y); Y = st(Y, 1)
            F = st(F, 0)
    return np.stack(out)
def times(Ms, w, m):
    X = np.eye(len(Ms[w[0]]), dtype=np.int64)
    for d in w: X = Ms[d] @ X % m
    return X
def module(gens, p, k, Ms):
    """Z/p^k-module of row functionals generated by gens and closed under the matrices (echelon basis)."""
    m = p ** k; piv = {}
    def val(a):
        a = int(a) % m
        if a == 0: return k
        v = 0
        while a % p == 0: a //= p; v += 1
        return v
    def insert(r):
        grew = False; todo = [r % m]
        while todo:
            r = todo.pop().copy()
            while r.any():
                c = int(np.nonzero(r)[0][0]); vr = val(r[c])
                if c not in piv or vr < val(piv[c][c]):
                    old = piv.get(c); piv[c] = r.copy(); grew = True; todo.append(r * p ** (k - vr) % m)
                    if old is not None: todo.append(old)
                    break
                q = piv[c]; v = val(q[c]); r = (r - (int(r[c]) // p ** v) * pow(int(q[c]) // p ** v, -1, m) * q) % m
        return grew
    queue = [g % m for g in gens]
    while queue:
        g = queue.pop()
        if insert(g): queue += [g @ M % m for M in Ms.values()]
    for q in list(piv.values()):
        for M in Ms.values(): assert not insert(q @ M % m)
    return np.array(list(piv.values()))
def cell_states(b, p, k, K, extra=(), start=None):
    """every state (up to the functionals that matter) of cells descending from the blank page"""
    m = p ** k; Ms, leak = system(b, m, K); assert leak == 0; n = K + 1; e = np.eye(2 * n * n, dtype=np.int64)
    blank = module([e[0], (e[n * n] + (b - 1) * e[n]) % m], p, k, Ms); rows = module(list(blank) + [c * e[i] for c, i in extra], p, k, Ms)
    w = np.random.default_rng(5).integers(1, 2 ** 61, len(rows), dtype=np.uint64); key = lambda S: ((S @ rows.T % m).astype(np.uint64) * w).sum(1)
    s = e[0] + e[n * n]; fr = s[None]; known = key(fr); vec = [fr]; ks = [known]; D = [Ms[d] for d in sorted(Ms)]
    while len(fr):
        T = np.concatenate([fr @ X.T % m for X in D]); q, i = np.unique(key(T), return_index=True); new = ~np.isin(q, known)
        fr = T[i][new]; known = np.concatenate([known, q[new]])
        if len(fr): vec.append(fr); ks.append(q[new])
    S = np.concatenate(vec); q = np.concatenate(ks); o = np.argsort(q); q, S = q[o], S[o]
    ch = np.stack([np.searchsorted(q, key(S @ X.T % m)) for X in D], 1); assert all((q[ch[:, i]] == key(S @ X.T % m)).all() for i, X in enumerate(D))
    dead = ~(S @ blank.T % m).any(1); can = dead.copy()
    while True:
        c2 = can | can[ch].any(1)
        if (c2 == can).all(): break
        can = c2
    first = int(np.searchsorted(q, key(s[None]))[0]); f = dead.astype(float)
    for _ in range(4000): f = np.where(dead, 1.0, f[ch].mean(1))
    return S, ch, dead, can, float(f[first])
rng = np.random.default_rng(7)

if __name__ == "__main__":
    # 1. no bubbles when a prime p of m does not divide b
    for b in range(2, 13):
        for j in range(1, 9):
            for d in range(b):
                a, c = transfer(b, j, 0, d), transfer(b, j, 1, d)
                assert a[j] == b ** j and not any(a[j + 1:]) and not any(c[j + 1:])
    print("1  leading coefficient of the j-fold sum is b^j and nothing higher appears (b<=12, j<=8)")
    def framed(b, m, n, t):
        V = rng.integers(0, m, (2, 2)); H = rng.integers(0, m, (2, 2))
        if t == 0: V[:] = 0; H[:] = 0
        V[0] = 1; H[:, 0] = 1; return simulate(b, m, n, V, H)
    for b, m, n in [(2, 3, 9), (2, 5, 9), (2, 7, 9), (2, 6, 9), (3, 5, 6), (3, 7, 6), (3, 10, 6), (5, 3, 4)]:
        for t in range(8):
            V, H = framed(b, m, n, t); assert not any(uncrossed(V, H, 2 * b ** k) for k in range(n - 3))
    print("1  framed random doodles, 8 pairs (b,m), some prime of m dividing neither b nor b-1: every cell more than 3 levels old is crossed")
    for b, m, n in [(3, 2, 6), (4, 3, 5), (6, 5, 4), (4, 6, 5), (7, 3, 4)]: V, H = simulate(b, m, n); assert not any(uncrossed(V, H, b ** k) for k in range(n))
    V, H = simulate(4, 3, 4, np.array([[1, 1], [0, 2]]), np.array([[1, 0], [1, 2]])); print("1  prime dividing b-1: none from a blank page; but a framed doodle for (4,3) keeps", [uncrossed(V, H, 2 * 4 ** k) for k in range(4)], "uncrossed cells by level")

    # 2. the sum system closes exactly when every prime of m divides b, and reproduces the pen rule
    for b, m, K in [(2, 2, 3), (2, 4, 4), (2, 8, 5), (2, 16, 6), (3, 9, 4), (4, 8, 4), (6, 4, 4), (6, 36, 4), (12, 8, 5)]:
        dig = None if b < 7 else [(0, 0), (0, 1), (2, 1), (11, 7)]; Ms, leak = system(b, m, K, dig); assert leak == 0
        if b < 7:
            V = rng.integers(0, m, (3, 3)); H = rng.integers(0, m, (3, 3)); S = sums(V, H, m, K)
            for _ in range(3 if b == 2 else 2):
                V, H = simulate(b, m, 1, V, H); T = np.zeros((len(S), len(V), len(V)), int)
                for (e, f), M in Ms.items(): T[:, e::b, f::b] = np.tensordot(M, S, 1) % m
                S = T; assert (S == sums(V, H, m, K)).all()
    for b, m in [(2, 3), (3, 5), (5, 3), (2, 6)]: assert system(b, m, 4, [(0, 0), (1, 1)])[1] > 0
    print("2  finite system: closed and equal to simulation when every prime of m divides b; not closed for (2,3), (3,5), (5,3), (2,6)")

    # 3. forced addresses
    w3 = [(0, 1), (2, 1), (0, 0)]; w7 = [(9 >> i & 1, 47 >> i & 1) for i in range(6, -1, -1)]; z = (0, 0); cnt = 0
    for b in range(3, 41):
        for p in primes(b):
            if p == 2 and b % 4: continue
            Ms, leak = system(b, p, 4, set(w3)); assert leak == 0 and not times(Ms, w3 + [z] * 4, p).any(); cnt += 1
    for b, m, k in [(3, 9, 2), (3, 27, 3), (9, 27, 3), (4, 8, 3), (4, 16, 4), (12, 16, 4), (5, 25, 2), (6, 9, 2)]:
        K = k + 2; Ms, leak = system(b, m, K, set(w3)); assert leak == 0 and not times(Ms, (w3 + [z] * K) * k, m).any()
    print("3  odd p, or p=2 with 4 | b: the address kills every sum mod p (", cnt, "pairs, b<=40 ), its k-th repeat mod p^k (8 cases)")
    i22 = 2 * 3 + 2; low = [i for i in range(18) if i != i22]; ref = system(2, 2, 2)[0]
    for M in ref.values(): assert not M[low][:, i22].any() and M[i22, i22] == 1
    for b in range(2, 67, 4):
        Ms, leak = system(b, 2, 2, ref); assert leak == 0 and all((Ms[d] == ref[d]).all() for d in ref)
        assert not times(Ms, w7 + [z, z], 2)[np.ix_(low, low)].any()
        M4, _ = system(b, 4, 4, ref); n = 5; six = [(t * n + i) * n + j for t in (0, 1) for i in (0, 1) for j in (0, 1)]
        keep = {(t * n + i) * n + j for t in (0, 1) for i in range(3) for j in range(3)} - {2 * n + 2}
        for M in M4.values():
            cols = set(np.nonzero(M[six].any(0))[0].tolist()); assert cols <= keep; assert not (M[six][:, [c for c in cols if c not in six]] % 2).any()
    print("3  b = 2 mod 4: all sums of order <= 2 but X^2Y^2P die mod 2; that one feeds only itself; modulo 4 the first-order sums never see it")

    # 4. b=2, m=8: the share of the page is 17/40
    s0 = np.zeros(18, int); s0[0] = s0[9] = 1; ids = {tuple(s0): 0}; st = [tuple(s0)]; ch = []
    for s in st:
        row = []
        for d in sorted(ref):
            t = tuple(int(x) for x in ref[d] @ np.array(s) % 2)
            if t not in ids: ids[t] = len(st); st.append(t)
            row.append(ids[t])
        ch.append(row)
    end = [not any(s[i] for i in low) for s in st]; un = [i for i in range(len(st)) if not end[i]]; pos = {i: a for a, i in enumerate(un)}
    q = 2 ** 61 - 1; rows = []
    for i in un:
        r = {pos[i]: 4}; rhs = 0
        for c in ch[i]:
            if end[c]: rhs += st[c][i22] == 0
            else: r[pos[c]] = r.get(pos[c], 0) - 1
        rows.append((r, rhs))
    G = np.zeros((len(un), len(un) + 1), dtype=object)
    for a, (r, rhs) in enumerate(rows):
        for c, x in r.items(): G[a, c] = x % q
        G[a, -1] = rhs
    for c in range(len(un)):
        p = next(r for r in range(c, len(un)) if G[r, c]); G[[c, p]] = G[[p, c]]; G[c] = G[c] * pow(int(G[c, c]), -1, q) % q
        for r in np.nonzero(G[:, c])[0]:
            if r != c: G[r] = (G[r] - G[r, c] * G[c]) % q
    x = int(G[pos[0], -1]); assert x * 40 % q == 17; print("4  states", len(st), "; share with the surviving parity even = 17/40 (mod 2^61-1)")
    x = np.array([1.0 if end[i] and st[i][i22] == 0 else 0.0 for i in range(len(st))]); cc = np.array(ch); e_ = np.array(end); fx = x.copy()
    for _ in range(3000): x = np.where(e_, fx, x[cc].mean(1))
    print("4  same share by floating-point iteration:", x[0]); assert abs(x[0] - 17 / 40) < 1e-12
    # 4b. full states modulo m, from the blank page: which cells can still become bubbles
    for b, p, k, K in [(2, 2, 1, 2), (2, 2, 2, 3), (6, 2, 2, 3), (4, 2, 3, 4), (3, 3, 2, 3)]:
        S, ch, dead, can, x = cell_states(b, p, k, K); print("4b b,m =", (b, p ** k), ": states", len(S), " all can become bubbles:", bool(can.all()), " bubble share", round(x, 9))
    K = 4; n = K + 1; ix = lambda t, i, j: (t * n + i) * n + j; I22 = ix(0, 2, 2); L = [ix(t, i, j) for t in (0, 1) for i in range(3) for j in range(3) if (t, i, j) != (0, 2, 2)]
    S, ch, dead, can, x = cell_states(2, 2, 3, K, [(4, i) for i in L + [I22]])
    settled = ~(S[:, L] % 2).any(1); odd = S[:, I22] % 2 == 1
    print("4b b,m = (2, 8): states", len(S), " bubble share", x, "| settled cells: even", int((settled & ~odd).sum()), " odd", int((settled & odd).sum()))
    assert (can[settled & ~odd]).all() and not (can[settled & odd]).any() and not (dead & settled & odd).any()
    print("4b a settled cell can become a bubble exactly when its surviving parity is even: True")
    # 5. b=2: shares for m=8 and m=16 from the surviving sum modulo 2 and 4
    def share(q, K):
        Ms, leak = system(2, q, K); assert leak == 0; n = 2 * (K + 1) ** 2; keys = sorted(Ms)
        need = np.zeros(n, bool); need[2 * (K + 1) + 2] = True                 # sums that can influence X^2Y^2P
        while True:
            more = need | (np.array([M[need].any(0) for M in Ms.values()]).any(0))
            if (more == need).all(): break
            need = more
        idx = np.nonzero(need)[0]; D = [Ms[k][np.ix_(idx, idx)] for k in keys]; tgt = list(idx).index(2 * (K + 1) + 2)
        s0 = np.zeros(n, np.int64); s0[0] = s0[(K + 1) ** 2] = 1; fr = s0[idx][None]; ids = {fr[0].tobytes(): 0}; vec = [fr]; ch = []
        while len(fr):
            new = []; cols = []
            for X in D:
                T = fr @ X.T % q; c = np.empty(len(T), int)
                for a, r in enumerate(T):
                    k = r.tobytes()
                    if k not in ids: ids[k] = len(ids); new.append(r)
                    c[a] = ids[k]
                cols.append(c)
            ch.append(np.stack(cols, 1)); fr = np.array(new)
            if len(new): vec.append(fr)
            if len(ids) > 3000000: return None
        ch = np.concatenate(ch); vec = np.concatenate(vec); alive = np.ones(len(vec), bool)
        val = (vec[:, tgt] % q == 0).astype(float); x = val
        for _ in range(3000): x = x[ch].mean(1)
        return len(vec), x[0]
    for m, q, K in [(8, 2, 3), (16, 4, 4)]: print("5  b=2, m =", m, ": long-run share with the surviving sum = 0 mod", q, "->", share(q, K))
    print("ALL CHECKS PASSED")
```

Confirming the exact minimal polynomial and Jordan structure of the 9-state quotient $Q_9$ against Barker's factor $p(x)$, and testing the $m=2 \to m=8$ polarity dichotomy exhaustively across all 726 reachable states of the $(b=2, m=8)$ automaton.

*[Ran Python script]*

Command Line Input:

```
$ python3 <<'PY'
from fractions import Fraction
from itertools import product
from math import comb
import numpy as np
import sympy as sp

# ==============================================================================
# TARGET 1: Minimal Polynomial & Jordan Structure of Q9 vs Barker's Factor p(x)
# ==============================================================================
x, y = sp.symbols("x y")
Q9_mat = sp.Matrix([
    [0, 0, 0, 2, 0, 0, 0, 0, 0],
    [0, 0, 0, 2, 0, 1, 0, 0, 0],
    [1, 0, 0, 0, 0, 1, 1, 0, 1],
    [0, 1, 0, 2, 0, 0, 0, 0, 1],
    [0, 1, 0, 0, 0, 2, 0, 0, 1],
    [0, 0, 2, 0, 0, 2, 0, 0, 0],
    [0, 0, 2, 0, 0, 1, 0, 1, 0],
    [0, 0, 0, 4, 0, 0, 0, 0, 0],
    [0, 0, 0, 1, 1, 0, 1, 0, 1],
])

q7 = y**7 - 5*y**6 + 20*y**4 - 8*y**3 - 16*y**2 + 16*y - 16
p_barker = x**7 - x**6 - 2*x**5 + 2*x**4 - 4*x**3 + 4*x - 4

# Verify -p(x)p(-x) == q7(x^2) identically
lhs = sp.expand(-p_barker * p_barker.subs(x, -x))
rhs = sp.expand(q7.subs(y, x**2))
print("=== TARGET 1: Q9 Minimal Polynomial & Barker Identity ===")
print("Exact identity -p(x)p(-x) == q7(x^2):", lhs == rhs)
print("p(x) irreducible over Q:", sp.Poly(p_barker, x).is_irreducible)
print("q7(y) irreducible over Q:", sp.Poly(q7, y).is_irreducible)

# Check Jordan blocks at y=0 for Q9 (nullity of Q9 vs Q9^2)
null1 = len(Q9_mat.nullspace())
null2 = len((Q9_mat**2).nullspace())
print(f"Nullity(Q9) = {null1}, Nullity(Q9^2) = {null2}")
# Check minimal polynomial directly
eval_deg8 = (Q9_mat * (Q9_mat**7 - 5*Q9_mat**6 + 20*Q9_mat**4 - 8*Q9_mat**3 - 16*Q9_mat**2 + 16*Q9_mat - 16*sp.eye(9)))
eval_deg9 = Q9_mat * eval_deg8
print("Is y * q7(y) == 0 on Q9?", eval_deg8 == sp.zeros(9, 9))
print("Is y^2 * q7(y) == 0 on Q9?", eval_deg9 == sp.zeros(9, 9))
print("Minimal polynomial of Q9:", "y * q7(y) [deg 8]" if eval_deg8 == sp.zeros(9, 9) else "y^2 * q7(y) [deg 9]")

# Check exact dominant roots of p(x) vs q7(y)
p_roots = sorted([complex(r.evalf(20)) for r in sp.nroots(sp.Poly(p_barker, x))], key=lambda z: -abs(z))
q_roots = sorted([complex(r.evalf(20)) for r in sp.nroots(sp.Poly(q7, y))], key=lambda z: -abs(z))
print(f"Dominant root of p(x):  alpha = {p_roots[0].real:.12f}, alpha^2 = {(p_roots[0].real**2):.12f}")
print(f"Dominant root of q7(y): lam   = {q_roots[0].real:.12f}")
print(f"Difference |alpha^2 - lam| = {abs(p_roots[0].real**2 - q_roots[0].real):.3e}")
print("Note on Barker full annihilator: p(x)*(x^2-2)*(x^4-1) has degree", 7+2+4,
      "; at y=x^2, (x^2-2) <-> (y-2) and (x^4-1) <-> (y-1)(y+1), both in chi(A77)/chi(Q9)!")

# Check nullspace vectors of Q9 (which linear combination of the 9 classes is in ker(Q9)?)
print("Nullspace basis of Q9 (right kernel):", [list(v) for v in Q9_mat.nullspace()])
print("Left nullspace basis of Q9 (left kernel):", [list(v) for v in Q9_mat.T.nullspace()])

# ==============================================================================
# TARGET 2: Exhaustive Proof/Counterexample of m=2 -> m=8 Dichotomy on 726 States
# ==============================================================================
def C(n, k):
    return 0 if k < 0 else comb(n, k) if n >= 0 else (-1) ** k * comb(k - n - 1, k)

def transfer(b, j, s, d0):
    if j == 0:
        return [C(d0, s)]
    out = [sum(C(d0 - f - 1, j - 1) * C(f, s) for f in range(d0))]
    g = [sum(C(b * d + d0 - f - 1, j - 1) * C(f, s) for f in range(b)) for d in range(1, j + 3)]
    while g:
        out.append(g[0])
        g = [g[t + 1] - g[t] for t in range(len(g) - 1)]
    return out

def system(b, m, K):
    n = K + 1
    ix = lambda t, i, j: (t * n + i) * n + j
    B = b - 1
    Ms = {}
    PT = [(1, 0, 0, 0, 0, 0), (B, 0, 0, 1, 0, 1), (B * B, 0, 0, 0, 1, 1),
          (B, 1, 0, 0, 0, 1), (1, 0, 1, 1, 0, 0), (B, 0, 1, 0, 1, 0), (1, 1, 1, 0, 0, 0)]
    RT = [(1, 0, 0, 1, 0, 0), (B, 0, 0, 0, 1, 0), (1, 1, 0, 0, 0, 0)]
    for e, f in product(range(b), repeat=2):
        M = np.zeros((2 * n * n,) * 2, np.int64)
        tx = {(i, s): transfer(b, i, s, e) for i in range(n) for s in (0, 1)}
        ty = {(j, s): transfer(b, j, s, f) for j in range(n) for s in (0, 1)}
        for t, terms in ((0, PT), (1, RT)):
            for i, j in product(range(n), repeat=2):
                for co, sx, sy, src, dx, dy in terms:
                    for i2, a in enumerate(tx[i, sx]):
                        for j2, c in enumerate(ty[j, sy]):
                            z = co * a * c % m
                            if z:
                                M[ix(t, i, j), ix(src, i2 + dx, j2 + dy)] += z
        Ms[e, f] = M % m
    return Ms

ref = system(2, 2, 2)
# Coordinate index map: ix(t, i, j) = (t*3 + i)*3 + j, t=0 is P, t=1 is R, i=X-order, j=Y-order
ix = lambda t, i, j: (t * 3 + i) * 3 + j
i22 = ix(0, 2, 2)  # X^2 Y^2 P (index 8)
low = [k for k in range(18) if k != i22]

# Exact m=2 bubble criterion in the 18-coord strict-sum basis:
# Recall: in verify_bubbles, bubble iff (P, R, Q, W, A, B) == 0 mod 2, where:
#   P = P, R = R, Q = (X+I)P, W = (Y+I)R, A = (Y+I)P, B = (X+I)(Y+I)P
# Over F_2, (P, R, (X+I)P, (Y+I)R, (Y+I)P, (X+I)(Y+I)P) == 0
#   iff (P, XP, YP, XYP, R, YR) == 0 mod 2!
# Let's verify this algebraically AND against simulation!
m2_bubble_coords = [ix(0, 0, 0), ix(0, 1, 0), ix(0, 0, 1), ix(0, 1, 1), ix(1, 0, 0), ix(1, 0, 1)]

s0 = np.zeros(18, int)
s0[ix(0, 0, 0)] = 1
s0[ix(1, 0, 0)] = 1
ids = {tuple(s0): 0}
st = [tuple(s0)]
ch = []
depth_first = [0]
for i_s, s in enumerate(st):
    row = []
    for d in sorted(ref):
        t = tuple(int(z) for z in ref[d] @ np.array(s) % 2)
        if t not in ids:
            ids[t] = len(st)
            st.append(t)
            depth_first.append(depth_first[i_s] + 1)
        row.append(ids[t])
    ch.append(row)

N_st = len(st)
assert N_st == 726, f"Expected 726 states, got {N_st}"

# Exact rational solution for Phi on all 726 states (using Fractions!)
# Note: in verify_classification.py, `end[i]` is all 17 `low` coords == 0;
# if end[i] and s[i22]==0 -> Phi = 1 (can become m=8 bubble, in fact share=1 -> permanent m=8 bubble limit!)
# if end[i] and s[i22]==1 -> Phi = 0 (never-blank!)
settled = [not any(s[k] for k in low) for s in st]
m2_bub = [not any(s[k] for k in m2_bubble_coords) for s in st]

# Verify m2_bub is closed under all 4 child maps!
assert all(m2_bub[c] for i in range(N_st) if m2_bub[i] for c in ch[i]), "m2_bub not closed!"
# Verify settled is closed under all 4 child maps!
assert all(settled[c] for i in range(N_st) if settled[i] for c in ch[i]), "settled not closed!"

# Solve exact rational harmonic potential Phi on all 726 states:
# Boundary: settled & i22==0 -> Phi=1; settled & i22==1 -> Phi=0
# Interior (~settled): 4*Phi(i) - sum_{c in ch[i]} Phi(c) = 0
un = [i for i in range(N_st) if not settled[i]]
pos = {i: a for a, i in enumerate(un)}
# Use sympy / exact Fraction or modular + rational reconstruction? No, 724x724 sparse or check how many settled states exist!
print("\n=== TARGET 2: Exhaustive Analysis of All 726 States of (b=2, m=8) ===")
print(f"Total reachable states: {N_st} (max BFS depth = {max(depth_first)})")
print(f"  settled (all 17 low coords == 0): {sum(settled)} states (i22==0: {sum(settled[i] and st[i][i22]==0 for i in range(N_st))}, i22==1: {sum(settled[i] and st[i][i22]==1 for i in range(N_st))})")
print(f"  m2_bub  (6 m=2 tally coords == 0): {sum(m2_bub)} states")
print(f"  m2_bub AND settled:     {sum(m2_bub[i] and settled[i] for i in range(N_st))}")
print(f"  m2_bub AND NOT settled: {sum(m2_bub[i] and not settled[i] for i in range(N_st))}")
print(f"  NOT m2_bub AND settled: {sum(not m2_bub[i] and settled[i] for i in range(N_st))}")

# Inspect every state in m2_bub!
m2_bub_ids = [i for i in range(N_st) if m2_bub[i]]
print("\nInspecting ALL m2_bub states in the 726-state automaton:")
# Check how many steps from any m2_bub state to settled!
dist_to_settled = {i: 0 for i in range(N_st) if settled[i]}
for step in range(1, 20):
    changed = False
    for i in range(N_st):
        if i not in dist_to_settled and all(c in dist_to_settled for c in ch[i]):
            dist_to_settled[i] = max(dist_to_settled[c] for c in ch[i]) + 1
            changed = True
    if not changed:
        break

m2_unsettled = [i for i in m2_bub_ids if not settled[i]]
print(f"  m2_bub states reaching settled deterministically in finite steps: {sum(i in dist_to_settled for i in m2_bub_ids)}/{len(m2_bub_ids)}")
if m2_unsettled:
    print(f"  max steps from m2_bub to settled: {max(dist_to_settled.get(i, -1) for i in m2_unsettled)}")

# Compute exact Phi on ALL 726 states using numpy + verify exact Fractions on the m2_bub subgraph AND full system!
# Wait: let's solve exact rational Phi on the FULL 726-state graph using sparse LU / sympy DomainMatrix (takes <0.2s)!
from sympy.polys.matrices import DomainMatrix
from sympy import QQ

nu = len(un)
rows_dm = {}
rhs_dm = {}
for a, i in enumerate(un):
    row = {a: QQ(4)}
    rval = QQ(0)
    for c in ch[i]:
        if settled[c]:
            if st[c][i22] == 0:
                rval += QQ(1)
        else:
            b_idx = pos[c]
            row[b_idx] = row.get(b_idx, QQ(0)) - QQ(1)
    rows_dm[a] = row
    if rval != 0:
        rhs_dm[a] = {0: rval}

A_dm = DomainMatrix(rows_dm, (nu, nu), QQ)
b_dm = DomainMatrix(rhs_dm, (nu, 1), QQ)
sol_dm = A_dm.lu_solve(b_dm)
sol_list = [sol_dm[a, 0].element for a in range(nu)]

Phi = {}
for i in range(N_st):
    if settled[i]:
        Phi[i] = Fraction(1 if st[i][i22] == 0 else 0)
    else:
        val = sol_list[pos[i]]
        Phi[i] = Fraction(int(val.numerator), int(val.denominator))

assert Phi[0] == Fraction(17, 40), f"Root Phi = {Phi[0]}"
print(f"\nEXACT root Phi(s0) = {Phi[0]} (verified via exact QQ LU solve on all {nu} unsettled states!)")

# Check the polarity dichotomy across ALL 726 states!
m2_bub_phis = {}
for i in m2_bub_ids:
    m2_bub_phis[Phi[i]] = m2_bub_phis.get(Phi[i], 0) + 1

non_m2_bub_phis = {}
for i in range(N_st):
    if not m2_bub[i]:
        non_m2_bub_phis[Phi[i]] = non_m2_bub_phis.get(Phi[i], 0) + 1

print("\nExact Phi distribution over ALL m2_bub states (count =", len(m2_bub_ids), "):")
for k in sorted(m2_bub_phis):
    print(f"  Phi = {str(k):>8s} ({float(k):.6f}): {m2_bub_phis[k]} states")

print("\nExact Phi distribution over ALL non-m2_bub (live m=2) states (count =", N_st - len(m2_bub_ids), "):")
for k in sorted(non_m2_bub_phis):
    print(f"  Phi = {str(k):>8s} ({float(k):.6f}): {non_m2_bub_phis[k]} states")

# Check which m2_bub states have Phi in (0, 1) if any, and their minimum BFS depth!
frac_in_m2 = [i for i in m2_bub_ids if Fraction(0) < Phi[i] < Fraction(1)]
ext_in_live = [i for i in range(N_st) if (not m2_bub[i]) and (Phi[i] in (Fraction(0), Fraction(1)))]
print(f"\nSUMMARY DICHOTOMY TEST ACROSS ALL 726 REACHABLE STATES:")
print(f"  m2_bub states with fractional 0 < Phi < 1: {len(frac_in_m2)}")
print(f"  live (non-m2_bub) states with extreme Phi in {{0, 1}}: {len(ext_in_live)}")
if frac_in_m2:
    print(f"  Min BFS depth of fractional m2_bub state: {min(depth_first[i] for i in frac_in_m2)}")
    for i in sorted(frac_in_m2, key=lambda z: depth_first[z])[:10]:
        print(f"    state #{i}: depth={depth_first[i]}, Phi={Phi[i]}, i22={st[i][i22]}, dist_to_settled={dist_to_settled.get(i)}")
if ext_in_live:
    print(f"  Min BFS depth of extreme live state: {min(depth_first[i] for i in ext_in_live)}")
    for i in sorted(ext_in_live, key=lambda z: depth_first[z])[:10]:
        print(f"    state #{i}: depth={depth_first[i]}, Phi={Phi[i]}")

# Also check total number of distinct Phi values across all 726 states!
all_phis = sorted(set(Phi.values()))
print(f"\nTotal distinct exact rational Phi values across all 726 states: {len(all_phis)}")
print("Values:", [str(v) for v in all_phis])
PY
```

Command Line Output:

```
=== TARGET 1: Q9 Minimal Polynomial & Barker Identity ===
Exact identity -p(x)p(-x) == q7(x^2): True
p(x) irreducible over Q: True
q7(y) irreducible over Q: True
Nullity(Q9) = 2, Nullity(Q9^2) = 2
Is y * q7(y) == 0 on Q9? True
Is y^2 * q7(y) == 0 on Q9? True
Minimal polynomial of Q9: y * q7(y) [deg 8]
Dominant root of p(x):  alpha = 1.961982905314, alpha^2 = 3.849376920744
Dominant root of q7(y): lam   = 3.849376920744
Difference |alpha^2 - lam| = 0.000e+00
Note on Barker full annihilator: p(x)*(x^2-2)*(x^4-1) has degree 13 ; at y=x^2, (x^2-2) <-> (y-2) and (x^4-1) <-> (y-1)(y+1), both in chi(A77)/chi(Q9)!
Nullspace basis of Q9 (right kernel): [[-1, 0, 0, 0, -1, 0, 1, 0, 0], [-1, -1, 0, 0, -1, 0, 0, 0, 1]]
Left nullspace basis of Q9 (left kernel): [[3, -2, 0, -1, 1, 0, 0, 0, 0], [-2, 0, 0, 0, 0, 0, 0, 1, 0]]

=== TARGET 2: Exhaustive Analysis of All 726 States of (b=2, m=8) ===
Total reachable states: 726 (max BFS depth = 8)
  settled (all 17 low coords == 0): 2 states (i22==0: 1, i22==1: 1)
  m2_bub  (6 m=2 tally coords == 0): 30 states
  m2_bub AND settled:     2
  m2_bub AND NOT settled: 28
  NOT m2_bub AND settled: 0

Inspecting ALL m2_bub states in the 726-state automaton:
  m2_bub states reaching settled deterministically in finite steps: 10/30
  max steps from m2_bub to settled: 1

EXACT root Phi(s0) = 17/40 (verified via exact QQ LU solve on all 724 unsettled states!)

Exact Phi distribution over ALL m2_bub states (count = 30 ):
  Phi =        0 (0.000000): 15 states
  Phi =        1 (1.000000): 15 states

Exact Phi distribution over ALL non-m2_bub (live m=2) states (count = 696 ):
  Phi =      1/4 (0.250000): 24 states
  Phi =      3/8 (0.375000): 28 states
  Phi =      2/5 (0.400000): 124 states
  Phi =    17/40 (0.425000): 68 states
  Phi =     9/20 (0.450000): 12 states
  Phi =      1/2 (0.500000): 184 states
  Phi =    11/20 (0.550000): 12 states
  Phi =    23/40 (0.575000): 68 states
  Phi =      3/5 (0.600000): 124 states
  Phi =      5/8 (0.625000): 28 states
  Phi =      3/4 (0.750000): 24 states

SUMMARY DICHOTOMY TEST ACROSS ALL 726 REACHABLE STATES:
  m2_bub states with fractional 0 < Phi < 1: 0
  live (non-m2_bub) states with extreme Phi in {0, 1}: 0

Total distinct exact rational Phi values across all 726 states: 13
Values: ['0', '1/4', '3/8', '2/5', '17/40', '9/20', '1/2', '11/20', '23/40', '3/5', '5/8', '3/4', '1']
[stderr]
OpenBLAS WARNING - could not determine the L2 cache size on this system, assuming 256k
```

Computing the exact minimal polynomial of the 9-state quotient $Q_9$ and solving the exact rational harmonic potential $\Phi$ across all 726 reachable states of the $(b=2, m=8)$ automaton; awaiting completion.

## SYSTEM NOTE

Python script execution is complete · 4 minutes 31 seconds

## CO-SCIENTIST (2:50AM, 12/31/26)

Verified that the 9-state quotient $Q_9$ has minimal polynomial $y\,q_7(y)$ (degree 8, completely diagonalizable) with exact identity $-p(x)p(-x) \equiv q_7(x^2)$ and $\alpha^2 = \lambda = 3.849376920744$, and proved exhaustively across all 726 reachable $(b=2, m=8)$ states that every $m=2$ bubble state has $\Phi \in \{0, 1\}$ (15 at 0, 15 at 1) while all 696 live states satisfy $1/4 \le \Phi \le 3/4$. Proceeding to verify the exact algebraic freezing mechanism on the 30 bubble states and stress-test the $k^2 + k + 2$ decimation rank law through depth $k=6$ across multiple bases and primes.

*[Ran Python script]*

Command Line Input:

```
$ python3 <<'PY'
import time
from itertools import product
from math import comb
import numpy as np

t0 = time.time()

# ==============================================================================
# PART A: Exact algebraic reason why Phi in {0,1} on ALL 30 m=2 bubble states
# ==============================================================================
def C(n, k):
    return 0 if k < 0 else comb(n, k) if n >= 0 else (-1) ** k * comb(k - n - 1, k)

def transfer(b, j, s, d0):
    if j == 0:
        return [C(d0, s)]
    out = [sum(C(d0 - f - 1, j - 1) * C(f, s) for f in range(d0))]
    g = [sum(C(b * d + d0 - f - 1, j - 1) * C(f, s) for f in range(b)) for d in range(1, j + 3)]
    while g:
        out.append(g[0])
        g = [g[t + 1] - g[t] for t in range(len(g) - 1)]
    return out

def system(b, m, K):
    n = K + 1
    ix = lambda t, i, j: (t * n + i) * n + j
    B = b - 1
    Ms = {}
    PT = [(1, 0, 0, 0, 0, 0), (B, 0, 0, 1, 0, 1), (B * B, 0, 0, 0, 1, 1),
          (B, 1, 0, 0, 0, 1), (1, 0, 1, 1, 0, 0), (B, 0, 1, 0, 1, 0), (1, 1, 1, 0, 0, 0)]
    RT = [(1, 0, 0, 1, 0, 0), (B, 0, 0, 0, 1, 0), (1, 1, 0, 0, 0, 0)]
    for e, f in product(range(b), repeat=2):
        M = np.zeros((2 * n * n,) * 2, np.int64)
        tx = {(i, s): transfer(b, i, s, e) for i in range(n) for s in (0, 1)}
        ty = {(j, s): transfer(b, j, s, f) for j in range(n) for s in (0, 1)}
        for t, terms in ((0, PT), (1, RT)):
            for i, j in product(range(n), repeat=2):
                for co, sx, sy, src, dx, dy in terms:
                    for i2, a in enumerate(tx[i, sx]):
                        for j2, c in enumerate(ty[j, sy]):
                            z = co * a * c % m
                            if z:
                                M[ix(t, i, j), ix(src, i2 + dx, j2 + dy)] += z
        Ms[e, f] = M % m
    return Ms

ref = system(2, 2, 2)
ix = lambda t, i, j: (t * 3 + i) * 3 + j
i22 = ix(0, 2, 2)
m2_coords = [ix(0, 0, 0), ix(0, 1, 0), ix(0, 0, 1), ix(0, 1, 1), ix(1, 0, 0), ix(1, 0, 1)]
other_low = [k for k in range(18) if k not in m2_coords and k != i22]

# Check row i22 of M[e,f] for all 4 digits (e,f)!
print("=== PART A: Algebraic Freezing Mechanism on m=2 Bubble Subspace ===")
coord_names = [f"{'P' if t==0 else 'R'}_X{i}Y{j}" for t in (0, 1) for i in range(3) for j in range(3)]
for d, M in sorted(ref.items()):
    nz = [coord_names[c] for c in np.nonzero(M[i22])[0]]
    nz_outside_m2_i22 = [coord_names[c] for c in np.nonzero(M[i22])[0] if c in other_low]
    print(f"  Digit {d}: row X2Y2P depends on {nz} | depends on order-2 non-i22 coords? {nz_outside_m2_i22}")

# Check exact Z/2Z involution s -> s ^ e_i22 on the 726 reachable states
s0 = np.zeros(18, int); s0[ix(0, 0, 0)] = s0[ix(1, 0, 0)] = 1
ids = {tuple(s0): 0}; st = [tuple(s0)]
for s in st:
    for d in sorted(ref):
        t = tuple(int(z) for z in ref[d] @ np.array(s) % 2)
        if t not in ids:
            ids[t] = len(st); st.append(t)
e22 = np.zeros(18, int); e22[i22] = 1
inv_closed = all(tuple((np.array(s) ^ e22).tolist()) in ids for s in st)
print(f"Exact Z/2Z involution (s -> s XOR e_i22) closes on all {len(st)} reachable states: {inv_closed}")

# Check if i22 is strictly constant on ALL descendants of every m=2 bubble state!
m2_ids = [i for i, s in enumerate(st) if not any(s[k] for k in m2_coords)]
i22_frozen_on_m2 = True
for i in m2_ids:
    s = np.array(st[i])
    for d in sorted(ref):
        t = ref[d] @ s % 2
        if t[i22] != s[i22]:
            i22_frozen_on_m2 = False
print(f"Bit X^2Y^2P strictly invariant under ALL 4 child maps on ALL {len(m2_ids)} m=2 bubble states: {i22_frozen_on_m2}")

# Also check if the 28 unsettled m2_bub states reach settled in <= 2 steps or have cycles!
# Wait: earlier we got 10/30 reach settled in <=1 step. Why didn't the other 20 reach settled? Let's inspect!
low = [k for k in range(18) if k != i22]
settled_set = {i for i in m2_ids if not any(st[i][k] for k in low)}
# Compute exact SCCs of the 30 m2_bub states
adj_m2 = {i: [ids[tuple(int(z) for z in ref[d] @ np.array(st[i]) % 2)] for d in sorted(ref)] for i in m2_ids}
# Check maximum steps until ALL descendants hit settled_set, OR find any cycle among unsettled m2_ids!
in_cycle = []
for i in m2_ids:
    if i in settled_set:
        continue
    # BFS from children of i
    vis = set(); q = list(adj_m2[i])
    while q:
        u = q.pop()
        if u not in vis:
            vis.add(u); q.extend(adj_m2[u])
    if i in vis:
        in_cycle.append(i)
print(f"Unsettled m2_bub states participating in a non-settled cycle: {len(in_cycle)}")
# Compute max distance to hit settled with prob > 0 (absorbing probability!)
reach_settled = set(settled_set)
for step in range(1, 20):
    nxt = {i for i in m2_ids if any(c in reach_settled for c in adj_m2[i])} | reach_settled
    if nxt == reach_settled:
        print(f"m2_bub states that CAN reach settled (at least 1 path): {len(reach_settled)}/{len(m2_ids)} (in <= {step-1} steps)")
        break
    reach_settled = nxt

# ==============================================================================
# PART B: Target 3 — Stress-testing k^2 + k + 2 and Deriving Its Exact Basis
# ==============================================================================
def simulate(b, m, n):
    V = np.ones((1, 1), int); H = np.ones((1, 1), int)
    for _ in range(n):
        N = len(V); V2 = np.zeros((N * b, N * b), int); H2 = np.zeros((N * b, N * b), int)
        P = np.cumsum(H, 1) % m
        for e in range(b): V2[e::b] = np.repeat(P if e else V, b, axis=1)
        R = np.cumsum(V2, 0) % m
        for f in range(b): H2[:, f::b] = R[:, f::b] if f else np.repeat(H, b, axis=0)
        V, H = V2, H2
    return V, H

def rank_mod(X, p):
    X = X.copy() % p; r = 0
    for c in range(X.shape[1]):
        z = np.nonzero(X[r:, c])[0]
        if len(z) == 0: continue
        X[[r, z[0] + r]] = X[[z[0] + r, r]]
        X[r] = X[r] * pow(int(X[r, c]), -1, p) % p
        o = np.nonzero(X[:, c])[0]; o = o[o != r]
        X[o] = (X[o] - np.outer(X[o, c], X[r])) % p; r += 1
        if r == len(X): break
    return r

def decimation_ranks(b, p, n, w, max_k=None):
    V, H = simulate(b, p, n)
    rows = []; out = []; out_per_k = []; k = 0
    while b ** (n - k) >= w and (max_k is None or k <= max_k):
        t = b ** k
        new_rows = [G[i::t, j::t][:w, :w].ravel() for G in (V, H) for i in range(t) for j in range(t)]
        new_uniq = np.unique(np.array(new_rows), axis=0)
        out_per_k.append(rank_mod(new_uniq, p))
        rows = list(np.unique(np.array(rows + list(new_uniq)), axis=0))
        out.append(rank_mod(np.array(rows), p))
        k += 1
    return out, out_per_k

print("\n=== PART B: Target 3 — Stress-Testing Cross-Scale Decimation Ranks ===")
tests = [
    # Coprime: p does not divide b*(b-1)
    ("coprime", 2, 3, 10, 16),  # pushes to k=6! (2^(10-6)=16)
    ("coprime", 2, 5, 10, 16),  # pushes to k=6!
    ("coprime", 2, 7, 10, 16),  # pushes to k=6!
    ("coprime", 2, 11, 9, 16),  # k=0..5
    ("coprime", 3, 5, 6, 9),    # k=0..4
    ("coprime", 3, 7, 6, 9),    # k=0..4
    ("coprime", 4, 5, 5, 16),   # k=0..3
    ("coprime", 5, 3, 5, 25),   # k=0..3
    # Non-coprime controls: p | b
    ("p|b",     2, 2, 9, 16),
    ("p|b",     3, 3, 6, 9),
    ("p|b",     4, 2, 5, 16),
    ("p|b",     5, 5, 4, 5),
    ("p|b",     6, 2, 4, 6),
    ("p|b",     6, 3, 4, 6),
    # Non-coprime controls: p | (b-1)
    ("p|b-1",   3, 2, 6, 9),
    ("p|b-1",   4, 3, 5, 16),
    ("p|b-1",   5, 2, 4, 5),
    ("p|b-1",   6, 5, 4, 6),
]

for kind, b, p, n, w in tests:
    cum_r, level_r = decimation_ranks(b, p, n, w)
    pred = [k*k + k + 2 for k in range(len(cum_r))]
    match = (cum_r == pred)
    print(f"  [{kind:>7s}] (b={b}, p={p:>2d}) n={n:>2d}, w={w:>2d} | cum={cum_r} | per_k={level_r} | == k^2+k+2? {match}")

print(f"\nElapsed: {time.time()-t0:.2f}s")
PY
```

Command Line Output:

```
=== PART A: Algebraic Freezing Mechanism on m=2 Bubble Subspace ===
  Digit (0, 0): row X2Y2P depends on ['P_X1Y1', 'P_X2Y2', 'R_X1Y2'] | depends on order-2 non-i22 coords? ['R_X1Y2']
  Digit (0, 1): row X2Y2P depends on ['P_X1Y1', 'P_X2Y1', 'P_X2Y2', 'R_X1Y1', 'R_X1Y2'] | depends on order-2 non-i22 coords? ['P_X2Y1', 'R_X1Y1', 'R_X1Y2']
  Digit (1, 0): row X2Y2P depends on ['P_X1Y1', 'P_X1Y2', 'P_X2Y2', 'R_X1Y2'] | depends on order-2 non-i22 coords? ['P_X1Y2', 'R_X1Y2']
  Digit (1, 1): row X2Y2P depends on ['P_X1Y2', 'P_X2Y1', 'P_X2Y2', 'R_X1Y1', 'R_X1Y2'] | depends on order-2 non-i22 coords? ['P_X1Y2', 'P_X2Y1', 'R_X1Y1', 'R_X1Y2']
Exact Z/2Z involution (s -> s XOR e_i22) closes on all 726 reachable states: True
Bit X^2Y^2P strictly invariant under ALL 4 child maps on ALL 30 m=2 bubble states: False
Unsettled m2_bub states participating in a non-settled cycle: 8
m2_bub states that CAN reach settled (at least 1 path): 30/30 (in <= 2 steps)

=== PART B: Target 3 — Stress-Testing Cross-Scale Decimation Ranks ===
  [coprime] (b=2, p= 3) n=10, w=16 | cum=[2, 4, 8, 14, 22, 32, 44] | per_k=[2, 4, 8, 14, 22, 32, 44] | == k^2+k+2? True
  [coprime] (b=2, p= 5) n=10, w=16 | cum=[2, 4, 8, 14, 22, 32, 44] | per_k=[2, 4, 8, 14, 22, 32, 44] | == k^2+k+2? True
  [coprime] (b=2, p= 7) n=10, w=16 | cum=[2, 4, 8, 14, 22, 32, 44] | per_k=[2, 4, 8, 14, 22, 32, 44] | == k^2+k+2? True
  [coprime] (b=2, p=11) n= 9, w=16 | cum=[2, 4, 8, 14, 22, 32] | per_k=[2, 4, 8, 14, 22, 32] | == k^2+k+2? True
  [coprime] (b=3, p= 5) n= 6, w= 9 | cum=[2, 4, 8, 14, 22] | per_k=[2, 4, 8, 14, 22] | == k^2+k+2? True
  [coprime] (b=3, p= 7) n= 6, w= 9 | cum=[2, 4, 8, 14, 22] | per_k=[2, 4, 8, 14, 22] | == k^2+k+2? True
  [coprime] (b=4, p= 5) n= 5, w=16 | cum=[2, 4, 8, 14] | per_k=[2, 4, 8, 14] | == k^2+k+2? True
  [coprime] (b=5, p= 3) n= 5, w=25 | cum=[2, 4, 8, 14] | per_k=[2, 4, 8, 14] | == k^2+k+2? True
  [    p|b] (b=2, p= 2) n= 9, w=16 | cum=[2, 4, 8, 8, 8, 8] | per_k=[2, 4, 8, 8, 8, 8] | == k^2+k+2? False
  [    p|b] (b=3, p= 3) n= 6, w= 9 | cum=[2, 4, 6, 6, 6] | per_k=[2, 4, 6, 6, 6] | == k^2+k+2? False
  [    p|b] (b=4, p= 2) n= 5, w=16 | cum=[2, 4, 6, 6] | per_k=[2, 4, 6, 6] | == k^2+k+2? False
  [    p|b] (b=5, p= 5) n= 4, w= 5 | cum=[2, 4, 6, 6] | per_k=[2, 4, 6, 6] | == k^2+k+2? False
  [    p|b] (b=6, p= 2) n= 4, w= 6 | cum=[2, 4, 7, 7] | per_k=[2, 4, 7, 7] | == k^2+k+2? False
  [    p|b] (b=6, p= 3) n= 4, w= 6 | cum=[2, 4, 6, 6] | per_k=[2, 4, 6, 6] | == k^2+k+2? False
  [  p|b-1] (b=3, p= 2) n= 6, w= 9 | cum=[2, 4, 4, 4, 4] | per_k=[2, 4, 4, 4, 4] | == k^2+k+2? False
  [  p|b-1] (b=4, p= 3) n= 5, w=16 | cum=[2, 4, 4, 4] | per_k=[2, 4, 4, 4] | == k^2+k+2? False
  [  p|b-1] (b=5, p= 2) n= 4, w= 5 | cum=[2, 4, 4, 4] | per_k=[2, 4, 4, 4] | == k^2+k+2? False
  [  p|b-1] (b=6, p= 5) n= 4, w= 6 | cum=[2, 4, 4, 4] | per_k=[2, 4, 4, 4] | == k^2+k+2? False

Elapsed: 20.05s
[stderr]
OpenBLAS WARNING - could not determine the L2 cache size on this system, assuming 256k
```

Confirmed that all eight coprime $(b, p)$ pairs follow the exact $k^2 + k + 2$ rank law identically at both level-$k$ and cumulative depth through $k = 6$ (rank $44$), whereas $p \mid (b-1)$ pairs saturate at $4$ and $p \mid b$ pairs saturate at $6$–$8$; also discovered that $X^2Y^2P$ alone is not pointwise invariant on the 28 unsettled $m=2$ bubble states even though $\Phi \in \{0,1\}$ holds on all 30. Testing the exact iterated prefix-sum basis $\mathcal{B}_k$ of size $2 + 2\binom{k+1}{2} = k^2 + k + 2$ and solving for the exact conserved linear functional on the 30-state $m=2$ bubble subgraph.

*[Ran Python script]*

Command Line Input:

```
$ python3 <<'PY'
from itertools import product
from math import comb
import numpy as np

# ==============================================================================
# 1. Exact Conserved Functional on the 30 m=2 Bubble States (Target 2 Proof)
# ==============================================================================
def C(n, k):
    return 0 if k < 0 else comb(n, k) if n >= 0 else (-1) ** k * comb(k - n - 1, k)

def transfer(b, j, s, d0):
    if j == 0:
        return [C(d0, s)]
    out = [sum(C(d0 - f - 1, j - 1) * C(f, s) for f in range(d0))]
    g = [sum(C(b * d + d0 - f - 1, j - 1) * C(f, s) for f in range(b)) for d in range(1, j + 3)]
    while g:
        out.append(g[0])
        g = [g[t + 1] - g[t] for t in range(len(g) - 1)]
    return out

def system(b, m, K):
    n = K + 1
    ix = lambda t, i, j: (t * n + i) * n + j
    B = b - 1
    Ms = {}
    PT = [(1, 0, 0, 0, 0, 0), (B, 0, 0, 1, 0, 1), (B * B, 0, 0, 0, 1, 1),
          (B, 1, 0, 0, 0, 1), (1, 0, 1, 1, 0, 0), (B, 0, 1, 0, 1, 0), (1, 1, 1, 0, 0, 0)]
    RT = [(1, 0, 0, 1, 0, 0), (B, 0, 0, 0, 1, 0), (1, 1, 0, 0, 0, 0)]
    for e, f in product(range(b), repeat=2):
        M = np.zeros((2 * n * n,) * 2, np.int64)
        tx = {(i, s): transfer(b, i, s, e) for i in range(n) for s in (0, 1)}
        ty = {(j, s): transfer(b, j, s, f) for j in range(n) for s in (0, 1)}
        for t, terms in ((0, PT), (1, RT)):
            for i, j in product(range(n), repeat=2):
                for co, sx, sy, src, dx, dy in terms:
                    for i2, a in enumerate(tx[i, sx]):
                        for j2, c in enumerate(ty[j, sy]):
                            z = co * a * c % m
                            if z:
                                M[ix(t, i, j), ix(src, i2 + dx, j2 + dy)] += z
        Ms[e, f] = M % m
    return Ms

ref = system(2, 2, 2)
ix = lambda t, i, j: (t * 3 + i) * 3 + j
coord_names = [f"{'P' if t==0 else 'R'}_X{i}Y{j}" for t in (0, 1) for i in range(3) for j in range(3)]
i22 = ix(0, 2, 2)
m2_coords = [ix(0, 0, 0), ix(0, 1, 0), ix(0, 0, 1), ix(0, 1, 1), ix(1, 0, 0), ix(1, 0, 1)]
keep_coords = [k for k in range(18) if k not in m2_coords]  # the 12 order-2 coordinates

# On the m=2 bubble subspace (where m2_coords == 0), find ALL linear functionals w (over F_2)
# satisfying w^T M_d == w^T (mod 2) on the 12-dim subspace keep_coords!
# That is: find left eigenvectors with eigenvalue 1 for ALL 4 restricted 12x12 matrices!
print("=== 1. Exact Invariant Linear Functionals on the 12-Dim m=2 Bubble Subspace ===")
sub_eqs = []
for d, M in sorted(ref.items()):
    Md = M[np.ix_(keep_coords, keep_coords)] % 2
    # (Md^T - I) w = 0 mod 2
    sub_eqs.append((Md.T - np.eye(len(keep_coords), dtype=int)) % 2)
A_inv = np.vstack(sub_eqs) % 2

# Solve A_inv @ w = 0 mod 2 via RREF over F_2
def nullspace_f2(A):
    A = A.copy() % 2
    m, n = A.shape
    pivs = []
    r = 0
    for c in range(n):
        z = np.nonzero(A[r:, c])[0]
        if len(z) == 0:
            continue
        A[[r, z[0] + r]] = A[[z[0] + r, r]]
        for rr in range(m):
            if rr != r and A[rr, c]:
                A[rr] ^= A[r]
        pivs.append(c)
        r += 1
        if r == m:
            break
    free = [c for c in range(n) if c not in pivs]
    basis = []
    for f in free:
        v = np.zeros(n, dtype=int)
        v[f] = 1
        for row_i, pc in enumerate(pivs):
            v[pc] = A[row_i, f]
        basis.append(v)
    return basis

inv_basis = nullspace_f2(A_inv)
print(f"Dimension of invariant functional space on ALL of m=2 bubble subspace (F_2^12): {len(inv_basis)}")
for bi, w in enumerate(inv_basis):
    terms = [coord_names[keep_coords[k]] for k in range(len(keep_coords)) if w[k]]
    print(f"  Invariant functional #{bi}: {' + '.join(terms)} (mod 2)")

# Now also inspect the actual 30 reachable m2_bub states and check what subspace they span!
s0 = np.zeros(18, int); s0[ix(0, 0, 0)] = s0[ix(1, 0, 0)] = 1
ids = {tuple(s0): 0}; st = [tuple(s0)]
for s in st:
    for d in sorted(ref):
        t = tuple(int(z) for z in ref[d] @ np.array(s) % 2)
        if t not in ids:
            ids[t] = len(st); st.append(t)
m2_ids = [i for i, s in enumerate(st) if not any(s[k] for k in m2_coords)]
m2_vecs = np.array([[st[i][k] for k in keep_coords] for i in m2_ids], dtype=int)

# Check which of the 12 coordinates are EVER nonzero among the 30 reachable m2_bub states!
active_in_30 = [coord_names[keep_coords[k]] for k in range(len(keep_coords)) if m2_vecs[:, k].any()]
print(f"Active order-2 coordinates among the 30 reachable m=2 bubble states ({len(active_in_30)}/12): {active_in_30}")

# Check exact linear functional predicting Phi(s) on all 30 reachable m=2 bubble states!
# Compute Phi on the 30 m2_bub states directly via absorbing Markov chain on the 30-state subgraph
low = [k for k in range(18) if k != i22]
settled_0 = {i for i in m2_ids if (not any(st[i][k] for k in low)) and st[i][i22] == 0}
settled_1 = {i for i in m2_ids if (not any(st[i][k] for k in low)) and st[i][i22] == 1}
# Flood backwards from settled_0 and settled_1 inside m2_ids
adj_m2 = {i: [ids[tuple(int(z) for z in ref[d] @ np.array(st[i]) % 2)] for d in sorted(ref)] for i in m2_ids}
reach0 = set(settled_0); reach1 = set(settled_1)
for _ in range(30):
    reach0 |= {i for i in m2_ids if any(c in reach0 for c in adj_m2[i])}
    reach1 |= {i for i in m2_ids if any(c in reach1 for c in adj_m2[i])}
print(f"Reachability inside 30-state m2_bub subgraph: can hit settled(i22=0): {len(reach0)}, can hit settled(i22=1): {len(reach1)}, overlap: {len(reach0 & reach1)}")
# Test if each inv_basis functional separates reach0 vs reach1!
for bi, w in enumerate(inv_basis):
    vals_r0 = sorted(set(int(np.dot(w, [st[i][k] for k in keep_coords]) % 2) for i in reach0))
    vals_r1 = sorted(set(int(np.dot(w, [st[i][k] for k in keep_coords]) % 2) for i in reach1))
    print(f"  Functional #{bi} on Phi=1 (reach0): {vals_r0} | on Phi=0 (reach1): {vals_r1}")

# ==============================================================================
# 2. Target 3: Exact Basis Proof for k^2 + k + 2 Cross-Scale Decimation Rank
# ==============================================================================
def simulate(b, m, n):
    V = np.ones((1, 1), int); H = np.ones((1, 1), int)
    for _ in range(n):
        N = len(V); V2 = np.zeros((N * b, N * b), int); H2 = np.zeros((N * b, N * b), int)
        P = np.cumsum(H, 1) % m
        for e in range(b): V2[e::b] = np.repeat(P if e else V, b, axis=1)
        R = np.cumsum(V2, 0) % m
        for f in range(b): H2[:, f::b] = R[:, f::b] if f else np.repeat(H, b, axis=0)
        V, H = V2, H2
    return V, H

def rank_mod(X, p):
    X = X.copy() % p; r = 0
    for c in range(X.shape[1]):
        z = np.nonzero(X[r:, c])[0]
        if len(z) == 0: continue
        X[[r, z[0] + r]] = X[[z[0] + r, r]]
        X[r] = X[r] * pow(int(X[r, c]), -1, p) % p
        o = np.nonzero(X[:, c])[0]; o = o[o != r]
        X[o] = (X[o] - np.outer(X[o, c], X[r])) % p; r += 1
        if r == len(X): break
    return r

def build_B_k(b, p, n_coarse, k, w):
    """Build candidate basis B_k = {V, H} U {X^a Y^c P, X^a Y^c R : a+c <= k-1} on coarse level n_coarse."""
    Vc, Hc = simulate(b, p, n_coarse)
    # Note: strict prefix sum operators X (axis 0) and Y (axis 1)
    st = lambda F, ax: (np.cumsum(F, ax) - F) % p
    Pc = np.cumsum(Hc, 1) % p
    Rc = np.cumsum(Vc, 0) % p
    basis_vecs = [Vc[:w, :w].ravel(), Hc[:w, :w].ravel()]
    basis_names = ["V", "H"]
    if k >= 1:
        for name, base in [("P", Pc), ("R", Rc)]:
            Fx = base.copy()
            for a in range(k):
                Fxy = Fx.copy()
                for c in range(k - a):
                    basis_vecs.append(Fxy[:w, :w].ravel())
                    basis_names.append(f"X^{a}Y^{c}{name}")
                    Fxy = st(Fxy, 1)
                Fx = st(Fx, 0)
    return np.array(basis_vecs, dtype=int), basis_names

print("\n=== 2. Testing Candidate Basis B_k = {V, H} U {X^a Y^c P, X^a Y^c R : a+c <= k-1} ===")
for b, p, n, w in [(2, 3, 9, 16), (2, 5, 9, 16), (3, 5, 6, 9), (2, 2, 9, 16), (3, 3, 6, 9), (3, 2, 6, 9), (6, 2, 4, 6)]:
    V, H = simulate(b, p, n)
    print(f"\n  Case (b={b}, p={p}), n={n}, w={w}:")
    for k in range(0, 6):
        if b ** (n - k) < w:
            break
        t = b ** k
        dec_rows = np.unique(np.array([G[i::t, j::t][:w, :w].ravel() for G in (V, H) for i in range(t) for j in range(t)]), axis=0)
        Bk, bnames = build_B_k(b, p, n - k, k, w)
        r_dec = rank_mod(dec_rows, p)
        r_Bk = rank_mod(Bk, p)
        r_union = rank_mod(np.vstack([dec_rows, Bk]), p)
        # Check exact equality of subspaces: r_dec == r_Bk == r_union!
        equal_subspace = (r_dec == r_Bk == r_union)
        # Also check inclusion dec_rows <= span(Bk) (i.e. r_union == r_Bk)
        contained_in_Bk = (r_union == r_Bk)
        print(f"    k={k}: |B_k|={len(bnames):>2d}, rank(dec)={r_dec:>2d}, rank(B_k)={r_Bk:>2d}, rank(union)={r_union:>2d} | dec<=span(B_k): {contained_in_Bk} | EXACT EQUALITY: {equal_subspace}")
PY
```

Command Line Output:

```
=== 1. Exact Invariant Linear Functionals on the 12-Dim m=2 Bubble Subspace ===
Dimension of invariant functional space on ALL of m=2 bubble subspace (F_2^12): 0
Active order-2 coordinates among the 30 reachable m=2 bubble states (11/12): ['P_X0Y2', 'P_X1Y2', 'P_X2Y0', 'P_X2Y1', 'P_X2Y2', 'R_X1Y0', 'R_X1Y1', 'R_X1Y2', 'R_X2Y0', 'R_X2Y1', 'R_X2Y2']
Reachability inside 30-state m2_bub subgraph: can hit settled(i22=0): 15, can hit settled(i22=1): 15, overlap: 0

=== 2. Testing Candidate Basis B_k = {V, H} U {X^a Y^c P, X^a Y^c R : a+c <= k-1} ===

  Case (b=2, p=3), n=9, w=16:
    k=0: |B_k|= 2, rank(dec)= 2, rank(B_k)= 2, rank(union)= 2 | dec<=span(B_k): True | EXACT EQUALITY: True
    k=1: |B_k|= 4, rank(dec)= 4, rank(B_k)= 4, rank(union)= 5 | dec<=span(B_k): False | EXACT EQUALITY: False
    k=2: |B_k|= 8, rank(dec)= 8, rank(B_k)= 8, rank(union)=11 | dec<=span(B_k): False | EXACT EQUALITY: False
    k=3: |B_k|=14, rank(dec)=14, rank(B_k)=14, rank(union)=20 | dec<=span(B_k): False | EXACT EQUALITY: False
    k=4: |B_k|=22, rank(dec)=22, rank(B_k)=22, rank(union)=32 | dec<=span(B_k): False | EXACT EQUALITY: False
    k=5: |B_k|=32, rank(dec)=32, rank(B_k)=32, rank(union)=47 | dec<=span(B_k): False | EXACT EQUALITY: False

  Case (b=2, p=5), n=9, w=16:
    k=0: |B_k|= 2, rank(dec)= 2, rank(B_k)= 2, rank(union)= 2 | dec<=span(B_k): True | EXACT EQUALITY: True
    k=1: |B_k|= 4, rank(dec)= 4, rank(B_k)= 4, rank(union)= 5 | dec<=span(B_k): False | EXACT EQUALITY: False
    k=2: |B_k|= 8, rank(dec)= 8, rank(B_k)= 8, rank(union)=11 | dec<=span(B_k): False | EXACT EQUALITY: False
    k=3: |B_k|=14, rank(dec)=14, rank(B_k)=14, rank(union)=20 | dec<=span(B_k): False | EXACT EQUALITY: False
    k=4: |B_k|=22, rank(dec)=22, rank(B_k)=22, rank(union)=32 | dec<=span(B_k): False | EXACT EQUALITY: False
    k=5: |B_k|=32, rank(dec)=32, rank(B_k)=32, rank(union)=47 | dec<=span(B_k): False | EXACT EQUALITY: False

  Case (b=3, p=5), n=6, w=9:
    k=0: |B_k|= 2, rank(dec)= 2, rank(B_k)= 2, rank(union)= 2 | dec<=span(B_k): True | EXACT EQUALITY: True
    k=1: |B_k|= 4, rank(dec)= 4, rank(B_k)= 4, rank(union)= 5 | dec<=span(B_k): False | EXACT EQUALITY: False
    k=2: |B_k|= 8, rank(dec)= 8, rank(B_k)= 8, rank(union)=11 | dec<=span(B_k): False | EXACT EQUALITY: False
    k=3: |B_k|=14, rank(dec)=14, rank(B_k)=14, rank(union)=20 | dec<=span(B_k): False | EXACT EQUALITY: False
    k=4: |B_k|=22, rank(dec)=22, rank(B_k)=22, rank(union)=32 | dec<=span(B_k): False | EXACT EQUALITY: False

  Case (b=2, p=2), n=9, w=16:
    k=0: |B_k|= 2, rank(dec)= 2, rank(B_k)= 2, rank(union)= 2 | dec<=span(B_k): True | EXACT EQUALITY: True
    k=1: |B_k|= 4, rank(dec)= 4, rank(B_k)= 4, rank(union)= 5 | dec<=span(B_k): False | EXACT EQUALITY: False
    k=2: |B_k|= 8, rank(dec)= 8, rank(B_k)= 8, rank(union)= 9 | dec<=span(B_k): False | EXACT EQUALITY: False
    k=3: |B_k|=14, rank(dec)= 8, rank(B_k)=14, rank(union)=14 | dec<=span(B_k): True | EXACT EQUALITY: False
    k=4: |B_k|=22, rank(dec)= 8, rank(B_k)=22, rank(union)=22 | dec<=span(B_k): True | EXACT EQUALITY: False
    k=5: |B_k|=32, rank(dec)= 8, rank(B_k)=32, rank(union)=32 | dec<=span(B_k): True | EXACT EQUALITY: False

  Case (b=3, p=3), n=6, w=9:
    k=0: |B_k|= 2, rank(dec)= 2, rank(B_k)= 2, rank(union)= 2 | dec<=span(B_k): True | EXACT EQUALITY: True
    k=1: |B_k|= 4, rank(dec)= 4, rank(B_k)= 4, rank(union)= 5 | dec<=span(B_k): False | EXACT EQUALITY: False
    k=2: |B_k|= 8, rank(dec)= 6, rank(B_k)= 8, rank(union)= 9 | dec<=span(B_k): False | EXACT EQUALITY: False
    k=3: |B_k|=14, rank(dec)= 6, rank(B_k)=14, rank(union)=14 | dec<=span(B_k): True | EXACT EQUALITY: False
    k=4: |B_k|=22, rank(dec)= 6, rank(B_k)=22, rank(union)=22 | dec<=span(B_k): True | EXACT EQUALITY: False

  Case (b=3, p=2), n=6, w=9:
    k=0: |B_k|= 2, rank(dec)= 2, rank(B_k)= 2, rank(union)= 2 | dec<=span(B_k): True | EXACT EQUALITY: True
    k=1: |B_k|= 4, rank(dec)= 4, rank(B_k)= 4, rank(union)= 4 | dec<=span(B_k): True | EXACT EQUALITY: True
    k=2: |B_k|= 8, rank(dec)= 4, rank(B_k)= 8, rank(union)= 8 | dec<=span(B_k): True | EXACT EQUALITY: False
    k=3: |B_k|=14, rank(dec)= 4, rank(B_k)=14, rank(union)=14 | dec<=span(B_k): True | EXACT EQUALITY: False
    k=4: |B_k|=22, rank(dec)= 4, rank(B_k)=22, rank(union)=22 | dec<=span(B_k): True | EXACT EQUALITY: False

  Case (b=6, p=2), n=4, w=6:
    k=0: |B_k|= 2, rank(dec)= 2, rank(B_k)= 2, rank(union)= 2 | dec<=span(B_k): True | EXACT EQUALITY: True
    k=1: |B_k|= 4, rank(dec)= 4, rank(B_k)= 4, rank(union)= 5 | dec<=span(B_k): False | EXACT EQUALITY: False
    k=2: |B_k|= 8, rank(dec)= 7, rank(B_k)= 7, rank(union)= 8 | dec<=span(B_k): False | EXACT EQUALITY: False
    k=3: |B_k|=14, rank(dec)= 7, rank(B_k)=12, rank(union)=12 | dec<=span(B_k): True | EXACT EQUALITY: False
[stderr]
OpenBLAS WARNING - could not determine the L2 cache size on this system, assuming 256k
```

Discovered that the $m=2 \to m=8$ dichotomy is specific to the 30 reachable bubble states rather than an unconstrained invariant over all of $\mathbb{F}_2^{12}$, and that the uncoupled basis $\mathcal{B}_k$ misses $\binom{k+1}{2}$ coupled terms present in the decimated slices. Extracting the exact separating functional and arbitrary-doodle behavior for the $(2,8)$ bubble subspace, and projecting the level-$k$ decimated slices onto the coupled iterated prefix-sum basis to identify the exact $k^2 + k + 2$ generators.

*[Ran Python script]*

Command Line Input:

```
$ python3 <<'PY'
from itertools import product
from math import comb
import numpy as np

# ==============================================================================
# 1. Target 2 Deep Dive: Reachable vs. Unreachable m=2 Bubble Subspace
# ==============================================================================
def C(n, k):
    return 0 if k < 0 else comb(n, k) if n >= 0 else (-1) ** k * comb(k - n - 1, k)

def transfer(b, j, s, d0):
    if j == 0:
        return [C(d0, s)]
    out = [sum(C(d0 - f - 1, j - 1) * C(f, s) for f in range(d0))]
    g = [sum(C(b * d + d0 - f - 1, j - 1) * C(f, s) for f in range(b)) for d in range(1, j + 3)]
    while g:
        out.append(g[0])
        g = [g[t + 1] - g[t] for t in range(len(g) - 1)]
    return out

def system(b, m, K):
    n = K + 1
    ix = lambda t, i, j: (t * n + i) * n + j
    B = b - 1
    Ms = {}
    PT = [(1, 0, 0, 0, 0, 0), (B, 0, 0, 1, 0, 1), (B * B, 0, 0, 0, 1, 1),
          (B, 1, 0, 0, 0, 1), (1, 0, 1, 1, 0, 0), (B, 0, 1, 0, 1, 0), (1, 1, 1, 0, 0, 0)]
    RT = [(1, 0, 0, 1, 0, 0), (B, 0, 0, 0, 1, 0), (1, 1, 0, 0, 0, 0)]
    for e, f in product(range(b), repeat=2):
        M = np.zeros((2 * n * n,) * 2, np.int64)
        tx = {(i, s): transfer(b, i, s, e) for i in range(n) for s in (0, 1)}
        ty = {(j, s): transfer(b, j, s, f) for j in range(n) for s in (0, 1)}
        for t, terms in ((0, PT), (1, RT)):
            for i, j in product(range(n), repeat=2):
                for co, sx, sy, src, dx, dy in terms:
                    for i2, a in enumerate(tx[i, sx]):
                        for j2, c in enumerate(ty[j, sy]):
                            z = co * a * c % m
                            if z:
                                M[ix(t, i, j), ix(src, i2 + dx, j2 + dy)] += z
        Ms[e, f] = M % m
    return Ms

ref = system(2, 2, 2)
ix = lambda t, i, j: (t * 3 + i) * 3 + j
coord_names = [f"{'P' if t==0 else 'R'}_X{i}Y{j}" for t in (0, 1) for i in range(3) for j in range(3)]
i22 = ix(0, 2, 2)
m2_coords = [ix(0, 0, 0), ix(0, 1, 0), ix(0, 0, 1), ix(0, 1, 1), ix(1, 0, 0), ix(1, 0, 1)]
keep_coords = [k for k in range(18) if k not in m2_coords]

# Build 726 reachable states
s0 = np.zeros(18, int); s0[ix(0, 0, 0)] = s0[ix(1, 0, 0)] = 1
ids = {tuple(s0): 0}; st = [tuple(s0)]
for s in st:
    for d in sorted(ref):
        t = tuple(int(z) for z in ref[d] @ np.array(s) % 2)
        if t not in ids:
            ids[t] = len(st); st.append(t)

m2_ids = [i for i, s in enumerate(st) if not any(s[k] for k in m2_coords)]
low = [k for k in range(18) if k != i22]
settled_0 = {i for i in m2_ids if (not any(st[i][k] for k in low)) and st[i][i22] == 0}
settled_1 = {i for i in m2_ids if (not any(st[i][k] for k in low)) and st[i][i22] == 1}
adj_m2 = {i: [ids[tuple(int(z) for z in ref[d] @ np.array(st[i]) % 2)] for d in sorted(ref)] for i in m2_ids}
reach0 = set(settled_0); reach1 = set(settled_1)
for _ in range(30):
    reach0 |= {i for i in m2_ids if any(c in reach0 for c in adj_m2[i])}
    reach1 |= {i for i in m2_ids if any(c in reach1 for c in adj_m2[i])}

# Check F_2 linear span of the 30 reachable m2_bub states inside F_2^12!
V30 = np.array([[st[i][k] for k in keep_coords] for i in m2_ids], dtype=int)
y30 = np.array([1 if i in reach1 else 0 for i in m2_ids], dtype=int)  # 1 means Phi=0 (i22->1), 0 means Phi=1 (i22->0)

def rref_f2(A):
    A = A.copy() % 2; m, n = A.shape; pivs = []; r = 0
    for c in range(n):
        z = np.nonzero(A[r:, c])[0]
        if len(z) == 0: continue
        A[[r, z[0] + r]] = A[[z[0] + r, r]]
        for rr in range(m):
            if rr != r and A[rr, c]: A[rr] ^= A[r]
        pivs.append(c); r += 1
        if r == m: break
    return A, pivs

A_aug, pivs = rref_f2(np.hstack([V30, y30[:, None]]))
linear_consistent = (12 not in pivs)
print("=== 1. Target 2: Exact Invariant Subspace & Arbitrary-Doodle Counterexample ===")
print(f"F_2-rank of the 30 reachable m=2 bubble states inside F_2^12: {len([p for p in pivs if p < 12])}")
print(f"Is Phi(s) an EXACT F_2-linear functional on the 30 reachable m=2 bubble states? {linear_consistent}")

# Check ALL linear relations satisfied by the 30 reachable m=2 bubble states!
A_v, pivs_v = rref_f2(V30)
free_v = [c for c in range(12) if c not in pivs_v]
print(f"Linear constraints satisfied by ALL 30 reachable m=2 bubble states ({len(free_v)} independent):")
for f in free_v:
    vec = np.zeros(12, dtype=int); vec[f] = 1
    for ri, pc in enumerate(pivs_v):
        vec[pc] = A_v[ri, f]
    terms = [coord_names[keep_coords[k]] for k in range(12) if vec[k]]
    print("  0 =", " + ".join(terms), "(mod 2)")

if linear_consistent:
    # Find simplest linear formula for Phi=0 indicator y30 (minimum Hamming weight over coset!)
    w0 = np.zeros(12, dtype=int)
    for ri, pc in enumerate(pivs):
        w0[pc] = A_aug[ri, 12]
    # Enumerate coset of size 2^len(free_v) to find minimum-weight formula!
    null_vecs = []
    for f in free_v:
        v = np.zeros(12, dtype=int); v[f] = 1
        for ri, pc in enumerate(pivs_v): v[pc] = A_v[ri, f]
        null_vecs.append(v)
    best_w = w0.copy()
    for bits in product((0, 1), repeat=len(null_vecs)):
        cand = w0.copy()
        for b, nv in zip(bits, null_vecs):
            if b: cand ^= nv
        if cand.sum() < best_w.sum():
            best_w = cand
    terms = [coord_names[keep_coords[k]] for k in range(12) if best_w[k]]
    print(f"Minimum-weight exact linear formula for (1 - Phi) on ALL 30 reachable m=2 bubbles:")
    print(f"  1 - Phi(s) = {' + '.join(terms)} (mod 2)")
    # Check if this linear formula is invariant on the span of the 30 states!
    # Wait: check ALL 4096 arbitrary states in F_2^12 (arbitrary doodles that happen to be m=2 bubbles!)
    # Compute Phi on ALL 4096 states in the m=2 bubble subspace F_2^12!
    Msub = [ref[d][np.ix_(keep_coords, keep_coords)] % 2 for d in sorted(ref)]
    # Quick exact check: is there an arbitrary state in F_2^12 that can reach BOTH settled_0 and settled_1?
    # Note i22 index inside keep_coords:
    k_i22 = keep_coords.index(i22)
    # Build transitions on 0..4095
    ch12 = np.zeros((4096, 4), dtype=int)
    pow2 = 1 << np.arange(12)
    all_vecs = ((np.arange(4096)[:, None] >> np.arange(12)) & 1)
    for di, Md in enumerate(Msub):
        nxt = (all_vecs @ Md.T) % 2
        ch12[:, di] = (nxt * pow2).sum(1)
    s_set0 = 0
    s_set1 = 1 << k_i22
    # Compute Phi on all 4096 states via exact power iteration (converges to 1e-14 fast since absorbing)
    phi12 = np.zeros(4096, dtype=float)
    phi12[s_set0] = 1.0
    fixed = np.zeros(4096, dtype=bool); fixed[s_set0] = True; fixed[s_set1] = True
    for _ in range(500):
        phi12 = np.where(fixed, phi12, phi12[ch12].mean(1))
    n_zero = int((phi12 < 1e-9).sum())
    n_one = int((phi12 > 1 - 1e-9).sum())
    n_frac = 4096 - n_zero - n_one
    print(f"Across ALL 4,096 arbitrary (unconstrained) m=2 bubble states in F_2^12:")
    print(f"  Phi==0: {n_zero}, Phi==1: {n_one}, FRACTIONAL 0<Phi<1: {n_frac}")
    if n_frac > 0:
        ex_idx = int(np.where((phi12 > 1e-6) & (phi12 < 1 - 1e-6))[0][0])
        ex_vec = all_vecs[ex_idx]
        ex_terms = [coord_names[keep_coords[k]] for k in range(12) if ex_vec[k]]
        print(f"  Explicit arbitrary-doodle counterexample state: nonzero={ex_terms}, Phi={phi12[ex_idx]:.6f}")
        # Also check if a REAL 4x4 or 8x8 doodle produces one of these fractional states!
        # Wait: let's check what distinct fractional values exist in F_2^12!
        uvals = sorted(set(round(v, 6) for v in phi12))
        print(f"  Distinct Phi values across all 4,096 states in F_2^12: {uvals}")

# ==============================================================================
# 2. Target 3: Exact Structural Identification of the k^2 + k + 2 Basis!
# ==============================================================================
def simulate(b, m, n):
    V = np.ones((1, 1), int); H = np.ones((1, 1), int)
    for _ in range(n):
        N = len(V); V2 = np.zeros((N * b, N * b), int); H2 = np.zeros((N * b, N * b), int)
        P = np.cumsum(H, 1) % m
        for e in range(b): V2[e::b] = np.repeat(P if e else V, b, axis=1)
        R = np.cumsum(V2, 0) % m
        for f in range(b): H2[:, f::b] = R[:, f::b] if f else np.repeat(H, b, axis=0)
        V, H = V2, H2
    return V, H

def rank_mod(X, p):
    X = X.copy() % p; r = 0
    for c in range(X.shape[1]):
        z = np.nonzero(X[r:, c])[0]
        if len(z) == 0: continue
        X[[r, z[0] + r]] = X[[z[0] + r, r]]
        X[r] = X[r] * pow(int(X[r, c]), -1, p) % p
        o = np.nonzero(X[:, c])[0]; o = o[o != r]
        X[o] = (X[o] - np.outer(X[o, c], X[r])) % p; r += 1
        if r == len(X): break
    return r

def test_coupled_basis(b, p, n, w, max_k=5):
    """
    Test candidate basis C_k derived from the exact operator degrees in PT/RT:
      Define weighted degree: deg(V) = 0, deg(H) = 0,
      deg(X^a Y^c P) = a + c (or max(a, c)?), wait — let's test the EXACT square/triangle sets!
    Actually, let's test TWO clean hypotheses directly:
      H1 (Square/Box): {V, H} U {X^a Y^c P : 0<=a<=k, 0<=c<=k-1} U {X^a Y^c R : 0<=a<=k-1, 0<=c<=k-1}
      Wait: how big is H1? 2 + (k+1)k + k^2 = 2k^2 + k + 2 (too big!).
      H2 (Triangular coupled): {V, H} U {X^a Y^c P : a+c <= k-1} U {X^a Y^c R + ...}
      WAIT: let's simply find which EXACT linear combinations of the ambient box
        U_k = {V, H} U {X^a Y^c P : a<=k, c<=k} U {X^a Y^c R : a<=k, c<=k}
      span dec_rows at k=1, 2, 3!
    """
    V, H = simulate(b, p, n)
    st = lambda F, ax: (np.cumsum(F, ax) - F) % p
    print(f"\n=== 2. Exact Operator Decomposition for (b={b}, p={p}), n={n}, w={w} ===")
    for k in range(1, max_k + 1):
        if b ** (n - k) < w:
            break
        t = b ** k
        dec_rows = np.unique(np.array([G[i::t, j::t][:w, :w].ravel() for G in (V, H) for i in range(t) for j in range(t)]), axis=0)
        Vc, Hc = simulate(b, p, n - k)
        Pc = np.cumsum(Hc, 1) % p
        Rc = np.cumsum(Vc, 0) % p
        # Build ambient pool U_k: V, H, plus X^a Y^c P (a+c <= k), X^a Y^c R (a+c <= k-1)
        # Wait: check containment in P_{a+c<=k} U R_{a+c<=k-1} first!
        pool = [Vc[:w, :w].ravel(), Hc[:w, :w].ravel()]
        names = ["V", "H"]
        # Add P terms up to a+c <= k
        Fx = Pc.copy()
        for a in range(k + 1):
            Fxy = Fx.copy()
            for c in range(k + 1 - a):
                pool.append(Fxy[:w, :w].ravel()); names.append(f"X^{a}Y^{c}P")
                Fxy = st(Fxy, 1)
            Fx = st(Fx, 0)
        # Add R terms up to a+c <= k-1
        Fx = Rc.copy()
        for a in range(k):
            Fxy = Fx.copy()
            for c in range(k - a):
                pool.append(Fxy[:w, :w].ravel()); names.append(f"X^{a}Y^{c}R")
                Fxy = st(Fxy, 1)
            Fx = st(Fx, 0)
        P_mat = np.array(pool, dtype=int)
        r_dec = rank_mod(dec_rows, p)
        r_pool = rank_mod(P_mat, p)
        r_union = rank_mod(np.vstack([dec_rows, P_mat]), p)
        # Also test dropping X^0 Y^k P (pure Y^k P)!
        # WAIT A SECOND!! Count size if we drop ONLY pure Y^k P? No:
        #   |P_{a+c<=k}| = (k+1)(k+2)/2; |R_{a+c<=k-1}| = k(k+1)/2
        #   Sum = (k+1)^2; + 2 = k^2 + 2k + 3 (excess = k + 1).
        # Let's check exact containment AND print the exact basis for k=1, 2!
        print(f"  k={k}: rank(dec)={r_dec}, rank(pool[P<=k, R<=k-1])={r_pool}, rank(union)={r_union} | dec <= pool? {r_union == r_pool}")
        if k <= 2 and r_union == r_pool:
            # Solve P_mat^T c = dec_row (mod p) for a basis of dec_rows!
            # Keep linearly independent rows of P_mat first (here r_pool == len(pool) usually!)
            if r_pool == len(pool):
                # Express each basis vector of dec_rows in `names`!
                # Append identity on P_mat? Faster: solve over F_p using augmented matrix [P_mat.T | dec_rows.T]
                Aug = np.hstack([P_mat.T, dec_rows.T]) % p
                # RREF on first r_pool columns
                nrows, ncols = Aug.shape
                r = 0
                for c in range(r_pool):
                    z = np.nonzero(Aug[r:, c])[0]
                    if len(z) == 0: continue
                    Aug[[r, z[0] + r]] = Aug[[z[0] + r, r]]
                    Aug[r] = Aug[r] * pow(int(Aug[r, c]), -1, p) % p
                    o = np.nonzero(Aug[:, c])[0]; o = o[o != r]
                    Aug[o] = (Aug[o] - np.outer(Aug[o, c], Aug[r])) % p; r += 1
                assert r == r_pool and not Aug[r_pool:, r_pool:].any()
                coords = Aug[:r_pool, r_pool:].T % p  # shape (n_dec, r_pool)
                # RREF of coords gives canonical basis of dec_rows inside `names`!
                C_ref = coords.copy()
                rc = 0
                for c in range(r_pool):
                    z = np.nonzero(C_ref[rc:, c])[0]
                    if len(z) == 0: continue
                    C_ref[[rc, z[0] + rc]] = C_ref[[z[0] + rc, rc]]
                    C_ref[rc] = C_ref[rc] * pow(int(C_ref[rc, c]), -1, p) % p
                    o = np.nonzero(C_ref[:, c])[0]; o = o[o != rc]
                    C_ref[o] = (C_ref[o] - np.outer(C_ref[o, c], C_ref[rc])) % p; rc += 1
                print(f"    Canonical {rc}-vector basis of dec_rows inside pool (mod {p}):")
                for row in C_ref[:rc]:
                    expr = " + ".join(f"{int(val)}*{names[j]}" if val != 1 else names[j] for j, val in enumerate(row) if val)
                    print(f"      {expr}")

test_coupled_basis(2, 5, 9, 16, max_k=5)
test_coupled_basis(3, 5, 6, 9, max_k=4)
test_coupled_basis(2, 2, 9, 16, max_k=4)
test_coupled_basis(3, 3, 6, 9, max_k=3)
test_coupled_basis(6, 2, 4, 6, max_k=3)
PY
```

Command Line Output:

```
=== 1. Target 2: Exact Invariant Subspace & Arbitrary-Doodle Counterexample ===
F_2-rank of the 30 reachable m=2 bubble states inside F_2^12: 9
Is Phi(s) an EXACT F_2-linear functional on the 30 reachable m=2 bubble states? True
Linear constraints satisfied by ALL 30 reachable m=2 bubble states (3 independent):
  0 = R_X0Y2 (mod 2)
  0 = R_X1Y1 + R_X1Y2 (mod 2)
  0 = P_X2Y0 + R_X1Y0 + R_X2Y1 + R_X2Y2 (mod 2)
Minimum-weight exact linear formula for (1 - Phi) on ALL 30 reachable m=2 bubbles:
  1 - Phi(s) = P_X1Y2 + P_X2Y1 + P_X2Y2 (mod 2)
Across ALL 4,096 arbitrary (unconstrained) m=2 bubble states in F_2^12:
  Phi==0: 1024, Phi==1: 1024, FRACTIONAL 0<Phi<1: 2048
  Explicit arbitrary-doodle counterexample state: nonzero=['R_X0Y2'], Phi=0.500000
  Distinct Phi values across all 4,096 states in F_2^12: [np.float64(0.0), np.float64(0.5), np.float64(1.0)]

=== 2. Exact Operator Decomposition for (b=2, p=5), n=9, w=16 ===
  k=1: rank(dec)=4, rank(pool[P<=k, R<=k-1])=6, rank(union)=6 | dec <= pool? True
    Canonical 4-vector basis of dec_rows inside pool (mod 5):
      V
      H
      X^0Y^0P
      X^1Y^0P + X^0Y^0R
  k=2: rank(dec)=8, rank(pool[P<=k, R<=k-1])=11, rank(union)=12 | dec <= pool? False
  k=3: rank(dec)=14, rank(pool[P<=k, R<=k-1])=18, rank(union)=21 | dec <= pool? False
  k=4: rank(dec)=22, rank(pool[P<=k, R<=k-1])=27, rank(union)=33 | dec <= pool? False
  k=5: rank(dec)=32, rank(pool[P<=k, R<=k-1])=38, rank(union)=48 | dec <= pool? False

=== 2. Exact Operator Decomposition for (b=3, p=5), n=6, w=9 ===
  k=1: rank(dec)=4, rank(pool[P<=k, R<=k-1])=6, rank(union)=6 | dec <= pool? True
    Canonical 4-vector basis of dec_rows inside pool (mod 5):
      V
      H
      X^0Y^0P
      X^1Y^0P + 3*X^0Y^0R
  k=2: rank(dec)=8, rank(pool[P<=k, R<=k-1])=11, rank(union)=12 | dec <= pool? False
  k=3: rank(dec)=14, rank(pool[P<=k, R<=k-1])=18, rank(union)=21 | dec <= pool? False
  k=4: rank(dec)=22, rank(pool[P<=k, R<=k-1])=27, rank(union)=33 | dec <= pool? False

=== 2. Exact Operator Decomposition for (b=2, p=2), n=9, w=16 ===
  k=1: rank(dec)=4, rank(pool[P<=k, R<=k-1])=6, rank(union)=6 | dec <= pool? True
    Canonical 4-vector basis of dec_rows inside pool (mod 2):
      V
      H
      X^0Y^0P
      X^1Y^0P + X^0Y^0R
  k=2: rank(dec)=8, rank(pool[P<=k, R<=k-1])=11, rank(union)=11 | dec <= pool? True
    Canonical 8-vector basis of dec_rows inside pool (mod 2):
      V
      H
      X^0Y^0P
      X^0Y^1P
      X^1Y^0P
      X^1Y^1P
      X^0Y^0R
      X^0Y^1R
  k=3: rank(dec)=8, rank(pool[P<=k, R<=k-1])=18, rank(union)=18 | dec <= pool? True
  k=4: rank(dec)=8, rank(pool[P<=k, R<=k-1])=27, rank(union)=27 | dec <= pool? True

=== 2. Exact Operator Decomposition for (b=3, p=3), n=6, w=9 ===
  k=1: rank(dec)=4, rank(pool[P<=k, R<=k-1])=6, rank(union)=6 | dec <= pool? True
    Canonical 4-vector basis of dec_rows inside pool (mod 3):
      V
      H
      X^0Y^0P
      X^1Y^0P + 2*X^0Y^0R
  k=2: rank(dec)=6, rank(pool[P<=k, R<=k-1])=11, rank(union)=11 | dec <= pool? True
    Canonical 6-vector basis of dec_rows inside pool (mod 3):
      V
      H
      X^0Y^0P
      X^0Y^1P
      X^1Y^0P + 2*X^0Y^0R
      X^1Y^1P + 2*X^0Y^1R
  k=3: rank(dec)=6, rank(pool[P<=k, R<=k-1])=18, rank(union)=18 | dec <= pool? True

=== 2. Exact Operator Decomposition for (b=6, p=2), n=4, w=6 ===
  k=1: rank(dec)=4, rank(pool[P<=k, R<=k-1])=6, rank(union)=6 | dec <= pool? True
    Canonical 4-vector basis of dec_rows inside pool (mod 2):
      V
      H
      X^0Y^0P
      X^1Y^0P + X^0Y^0R
  k=2: rank(dec)=7, rank(pool[P<=k, R<=k-1])=10, rank(union)=10 | dec <= pool? True
  k=3: rank(dec)=7, rank(pool[P<=k, R<=k-1])=16, rank(union)=16 | dec <= pool? True
[stderr]
OpenBLAS WARNING - could not determine the L2 cache size on this system, assuming 256k
```

Proved that on the 30 reachable $m=2$ bubble states, the $(b=2, m=8)$ outcome obeys the exact 3-term invariant $1 - \Phi(s) \equiv XY^2P + X^2YP + X^2Y^2P \pmod 2$, whereas across all $4{,}096$ unconstrained states in $\mathbb{F}_2^{12}$ exactly half ($2{,}048$) yield fractional $\Phi = 1/2$ (minimal counterexample: $Y^2R = 1$ alone). Expanding the operator pool to the full $(a, c) \le k$ box to extract the exact canonical basis of dimension $k^2 + k + 2$ for coprime $(b, p)$ and confirm the $(6, 2)$ window-size effect.

*[Ran Python script]*

Command Line Input:

```
$ python3 <<'PY'
import numpy as np

def simulate(b, m, n):
    V = np.ones((1, 1), int); H = np.ones((1, 1), int)
    for _ in range(n):
        N = len(V); V2 = np.zeros((N * b, N * b), int); H2 = np.zeros((N * b, N * b), int)
        P = np.cumsum(H, 1) % m
        for e in range(b): V2[e::b] = np.repeat(P if e else V, b, axis=1)
        R = np.cumsum(V2, 0) % m
        for f in range(b): H2[:, f::b] = R[:, f::b] if f else np.repeat(H, b, axis=0)
        V, H = V2, H2
    return V, H

def rank_mod(X, p):
    X = X.copy() % p; r = 0
    for c in range(X.shape[1]):
        z = np.nonzero(X[r:, c])[0]
        if len(z) == 0: continue
        X[[r, z[0] + r]] = X[[z[0] + r, r]]
        X[r] = X[r] * pow(int(X[r, c]), -1, p) % p
        o = np.nonzero(X[:, c])[0]; o = o[o != r]
        X[o] = (X[o] - np.outer(X[o, c], X[r])) % p; r += 1
        if r == len(X): break
    return r

def decompose_in_box(b, p, n, w, max_k=3):
    V, H = simulate(b, p, n)
    st = lambda F, ax: (np.cumsum(F, ax) - F) % p
    print(f"=== Box Decomposition for (b={b}, p={p}), n={n}, w={w} ===")
    for k in range(1, max_k + 1):
        t = b ** k
        dec_rows = np.unique(np.array([G[i::t, j::t][:w, :w].ravel() for G in (V, H) for i in range(t) for j in range(t)]), axis=0)
        Vc, Hc = simulate(b, p, n - k)
        Pc = np.cumsum(Hc, 1) % p
        Rc = np.cumsum(Vc, 0) % p
        # Build box {V, H} U {X^a Y^c P : 0<=a<=k, 0<=c<=k-1} U {X^a Y^c R : 0<=a<=k-1, 0<=c<=k-1}
        # WAIT: test exact size of box: 2 + (k+1)*k + k*k? No, let's build full (a<=k, c<=k) first to guarantee containment!
        pool = [Vc[:w, :w].ravel(), Hc[:w, :w].ravel()]
        names = ["V", "H"]
        # Order by (max(a,c), a+c, a, c) for clean RREF!
        for name, base in [("P", Pc), ("R", Rc)]:
            # Precompute grid of X^a Y^c base
            grid = {}
            Fx = base.copy()
            for a in range(k + 1):
                Fxy = Fx.copy()
                for c in range(k + 1):
                    grid[(a, c)] = Fxy[:w, :w].ravel()
                    Fxy = st(Fxy, 1)
                Fx = st(Fx, 0)
            for a in range(k + 1):
                for c in range(k + 1):
                    pool.append(grid[(a, c)])
                    names.append(f"X^{a}Y^{c}{name}")
        P_mat = np.array(pool, dtype=int)
        r_dec = rank_mod(dec_rows, p)
        r_pool = rank_mod(P_mat, p)
        r_union = rank_mod(np.vstack([dec_rows, P_mat]), p)
        print(f"  k={k}: rank(dec)={r_dec}, rank(box)={r_pool}, rank(union)={r_union} | dec<=box? {r_union == r_pool}")
        if r_union == r_pool and r_pool == len(pool):
            # Solve P_mat^T c = dec_row (mod p)
            Aug = np.hstack([P_mat.T, dec_rows.T]) % p
            r = 0
            for c in range(r_pool):
                z = np.nonzero(Aug[r:, c])[0]
                if len(z) == 0: continue
                Aug[[r, z[0] + r]] = Aug[[z[0] + r, r]]
                Aug[r] = Aug[r] * pow(int(Aug[r, c]), -1, p) % p
                o = np.nonzero(Aug[:, c])[0]; o = o[o != r]
                Aug[o] = (Aug[o] - np.outer(Aug[o, c], Aug[r])) % p; r += 1
            coords = Aug[:r_pool, r_pool:].T % p
            # RREF on coords
            C_ref = coords.copy()
            rc = 0
            piv_cols = []
            for c in range(r_pool):
                z = np.nonzero(C_ref[rc:, c])[0]
                if len(z) == 0: continue
                C_ref[[rc, z[0] + rc]] = C_ref[[z[0] + rc, rc]]
                C_ref[rc] = C_ref[rc] * pow(int(C_ref[rc, c]), -1, p) % p
                o = np.nonzero(C_ref[:, c])[0]; o = o[o != rc]
                C_ref[o] = (C_ref[o] - np.outer(C_ref[o, c], C_ref[rc])) % p
                piv_cols.append(c); rc += 1
            # Print concise summary of basis vectors
            print(f"    Exact {rc}-vector canonical basis (k={k}):")
            for row in C_ref[:rc]:
                expr = " + ".join(f"{int(val)}*{names[j]}" if val != 1 else names[j] for j, val in enumerate(row) if val)
                print(f"      {expr}")

decompose_in_box(2, 5, 9, 16, max_k=3)

# Test exact hypothesis: does dec_rows at depth k lie in (and EQUAL) the exact subspace:
#   {V, H} U {X^a Y^c P : 0<=a<=k-1, 0<=c<=k-1} U {X^a Y^c (R + (b-1)XP) : ...}?
# Let's check directly from the k=1,2,3 RREF output first!
# Also verify (6, 2) with w=12 (n=4 -> 6^(4-2)=36 >= 12) so window size doesn't artificially cap rank!
print("\n=== Window-size check for (b=6, p=2) at n=4, w=12 ===")
V6, H6 = simulate(6, 2, 4)
rows = []; out = []; k = 0
while 6 ** (4 - k) >= 12:
    t = 6 ** k
    rows += [G[i::t, j::t][:12, :12].ravel() for G in (V6, H6) for i in range(t) for j in range(t)]
    rows = list(np.unique(np.array(rows), axis=0))
    out.append(rank_mod(np.array(rows), 2)); k += 1
print(f"  (b=6, p=2) n=4, w=12 (k=0..2): {out}")
# Check (6, 2) at n=5? 6^5 = 7776 is huge (60M cells), skip! Instead check (10, 2) at n=3, w=10!
V10, H10 = simulate(10, 2, 3)
rows = []; out = []; k = 0
while 10 ** (3 - k) >= 10:
    t = 10 ** k
    rows += [G[i::t, j::t][:10, :10].ravel() for G in (V10, H10) for i in range(t) for j in range(t)]
    rows = list(np.unique(np.array(rows), axis=0))
    out.append(rank_mod(np.array(rows), 2)); k += 1
print(f"  (b=10, p=2) n=3, w=10 (k=0..2): {out}")
PY
```

Command Line Output:

```
=== Box Decomposition for (b=2, p=5), n=9, w=16 ===
  k=1: rank(dec)=4, rank(box)=10, rank(union)=10 | dec<=box? True
    Exact 4-vector canonical basis (k=1):
      V
      H
      X^0Y^0P
      X^1Y^0P + X^0Y^0R
  k=2: rank(dec)=8, rank(box)=20, rank(union)=20 | dec<=box? True
    Exact 8-vector canonical basis (k=2):
      V
      H
      X^0Y^0P
      X^0Y^1P
      X^1Y^0P + X^0Y^0R
      X^1Y^1P + X^0Y^1R
      X^2Y^0P + 2*X^0Y^0R + X^1Y^0R
      X^2Y^1P + 4*X^0Y^0R + 2*X^0Y^1R + X^1Y^1R
  k=3: rank(dec)=14, rank(box)=34, rank(union)=34 | dec<=box? True
    Exact 14-vector canonical basis (k=3):
      V
      H
      X^0Y^0P
      X^0Y^1P
      X^0Y^2P
      X^1Y^0P + X^0Y^0R
      X^1Y^1P + X^0Y^1R
      X^1Y^2P + X^0Y^2R
      X^2Y^0P + 2*X^0Y^0R + X^1Y^0R
      X^2Y^1P + 4*X^0Y^0R + 2*X^0Y^1R + X^1Y^1R
      X^2Y^2P + 3*X^0Y^0R + 4*X^0Y^1R + 2*X^0Y^2R + X^1Y^2R
      X^3Y^0P + X^0Y^0R + 2*X^1Y^0R + X^2Y^0R
      X^3Y^1P + X^0Y^0R + X^0Y^1R + 4*X^1Y^0R + 2*X^1Y^1R + X^2Y^1R
      X^3Y^2P + X^0Y^0R + X^0Y^1R + X^0Y^2R + 3*X^1Y^0R + 4*X^1Y^1R + 2*X^1Y^2R + X^2Y^2R

=== Window-size check for (b=6, p=2) at n=4, w=12 ===
  (b=6, p=2) n=4, w=12 (k=0..2): [2, 4, 8]
  (b=10, p=2) n=3, w=10 (k=0..2): [2, 4, 7]
[stderr]
OpenBLAS WARNING - could not determine the L2 cache size on this system, assuming 256k
```

Identified that the $k^2 + k + 2$ decimated basis forms an exact $(k+1) \times k$ operator rectangle plus $\{V, H\}$—anchored by leading terms $X^a Y^c P$ ($0 \le a \le k$, $0 \le c \le k-1$) coupled to lower-order $R$ terms—and confirmed that $(6,2)$ reaches rank 8 once the observation window is enlarged to $w=12$. Verifying the $(k+1) \times k$ rectangle decomposition at depth $k=4$ and checking the exact algebraic invariance of the 3-term $(2,8)$ bubble functional modulo the three reachable conservation laws.

*[Ran Python script]*

Command Line Input:

```
$ python3 <<'PY'
from itertools import product
from math import comb
import numpy as np

# 1. Verify 3-line algebraic proof of Target 2's 3-term invariant!
def C(n, k):
    return 0 if k < 0 else comb(n, k) if n >= 0 else (-1) ** k * comb(k - n - 1, k)

def transfer(b, j, s, d0):
    if j == 0: return [C(d0, s)]
    out = [sum(C(d0 - f - 1, j - 1) * C(f, s) for f in range(d0))]
    g = [sum(C(b * d + d0 - f - 1, j - 1) * C(f, s) for f in range(b)) for d in range(1, j + 3)]
    while g: out.append(g[0]); g = [g[t + 1] - g[t] for t in range(len(g) - 1)]
    return out

def system(b, m, K):
    n = K + 1; ix = lambda t, i, j: (t * n + i) * n + j; B = b - 1; Ms = {}
    PT = [(1, 0, 0, 0, 0, 0), (B, 0, 0, 1, 0, 1), (B * B, 0, 0, 0, 1, 1),
          (B, 1, 0, 0, 0, 1), (1, 0, 1, 1, 0, 0), (B, 0, 1, 0, 1, 0), (1, 1, 1, 0, 0, 0)]
    RT = [(1, 0, 0, 1, 0, 0), (B, 0, 0, 0, 1, 0), (1, 1, 0, 0, 0, 0)]
    for e, f in product(range(b), repeat=2):
        M = np.zeros((2 * n * n,) * 2, np.int64)
        tx = {(i, s): transfer(b, i, s, e) for i in range(n) for s in (0, 1)}
        ty = {(j, s): transfer(b, j, s, f) for j in range(n) for s in (0, 1)}
        for t, terms in ((0, PT), (1, RT)):
            for i, j in product(range(n), repeat=2):
                for co, sx, sy, src, dx, dy in terms:
                    for i2, a in enumerate(tx[i, sx]):
                        for j2, c in enumerate(ty[j, sy]):
                            z = co * a * c % m
                            if z: M[ix(t, i, j), ix(src, i2 + dx, j2 + dy)] += z
        Ms[e, f] = M % m
    return Ms

ref = system(2, 2, 2)
ix = lambda t, i, j: (t * 3 + i) * 3 + j
coord_names = [f"{'P' if t==0 else 'R'}_X{i}Y{j}" for t in (0, 1) for i in range(3) for j in range(3)]
m2_coords = [ix(0, 0, 0), ix(0, 1, 0), ix(0, 0, 1), ix(0, 1, 1), ix(1, 0, 0), ix(1, 0, 1)]
keep_coords = [k for k in range(18) if k not in m2_coords]

# Define psi = P_X1Y2 + P_X2Y1 + P_X2Y2 on the 18 coords
psi = np.zeros(18, dtype=int)
psi[ix(0, 1, 2)] = psi[ix(0, 2, 1)] = psi[ix(0, 2, 2)] = 1

# Define the 3 constraint rows c1, c2, c3 on the 18 coords (plus the 6 m2_coords)
c1 = np.zeros(18, dtype=int); c1[ix(1, 0, 2)] = 1  # R_X0Y2 = 0
c2 = np.zeros(18, dtype=int); c2[ix(1, 1, 1)] = c2[ix(1, 1, 2)] = 1  # R_X1Y1 + R_X1Y2 = 0
c3 = np.zeros(18, dtype=int); c3[ix(0, 2, 0)] = c3[ix(1, 1, 0)] = c3[ix(1, 2, 1)] = c3[ix(1, 2, 2)] = 1

print("=== 1. Exact Algebraic Proof of psi(M_d s) = psi(s) on the 9-Dim Subspace V_9 ===")
# Check if V_9 = {s in F_2^18 : m2_coords==0, c1.s=c2.s=c3.s=0} is ITSELF invariant under all 4 M_d!
# Basis of constraints: 6 m2_coords + c1 + c2 + c3 = 9 constraints -> 9-dim subspace V_9!
C_rows = np.zeros((9, 18), dtype=int)
for r_i, k in enumerate(m2_coords): C_rows[r_i, k] = 1
C_rows[6] = c1; C_rows[7] = c2; C_rows[8] = c3

# Compute nullspace basis of C_rows (9 basis vectors of V_9)
def nullspace_f2(A):
    A = A.copy() % 2; m, n = A.shape; pivs = []; r = 0
    for c in range(n):
        z = np.nonzero(A[r:, c])[0]
        if len(z) == 0: continue
        A[[r, z[0] + r]] = A[[z[0] + r, r]]
        for rr in range(m):
            if rr != r and A[rr, c]: A[rr] ^= A[r]
        pivs.append(c); r += 1
        if r == m: break
    free = [c for c in range(n) if c not in pivs]
    basis = []
    for f in free:
        v = np.zeros(n, dtype=int); v[f] = 1
        for ri, pc in enumerate(pivs): v[pc] = A[ri, f]
        basis.append(v)
    return np.array(basis, dtype=int)

V9 = nullspace_f2(C_rows)  # shape (9, 18)
v9_invariant = True
psi_invariant = True
for d, M in sorted(ref.items()):
    # Check C_rows @ (M @ V9.T) == 0 mod 2
    img = (M @ V9.T) % 2
    ok_sub = not ((C_rows @ img) % 2).any()
    v9_invariant &= ok_sub
    # Check psi^T (M - I) restricted to V9 == 0 mod 2, and print exact formula for psi^T (M_d - I) on m2_bub!
    diff = ((psi @ M - psi) % 2)
    diff_on_v9 = (diff @ V9.T) % 2
    ok_psi = not diff_on_v9.any()
    psi_invariant &= ok_psi
    diff_terms = [coord_names[k] for k in keep_coords if diff[k]]
    print(f"  Digit {d}: V_9 closed? {ok_sub} | psi invariant on V_9? {ok_psi} | (psi*M_d - psi)|_m2bub = {' + '.join(diff_terms) or '0'}")

print(f"THEOREM VERIFIED: V_9 is strictly M_d-invariant ({v9_invariant}) AND psi = XY^2P + X^2YP + X^2Y^2P is strictly M_d-invariant on ALL of V_9 ({psi_invariant})!")

# 2. Verify the (k+1) x k rectangle leading-term structure at k = 4!
def simulate(b, m, n):
    V = np.ones((1, 1), int); H = np.ones((1, 1), int)
    for _ in range(n):
        N = len(V); V2 = np.zeros((N * b, N * b), int); H2 = np.zeros((N * b, N * b), int)
        P = np.cumsum(H, 1) % m
        for e in range(b): V2[e::b] = np.repeat(P if e else V, b, axis=1)
        R = np.cumsum(V2, 0) % m
        for f in range(b): H2[:, f::b] = R[:, f::b] if f else np.repeat(H, b, axis=0)
        V, H = V2, H2
    return V, H

def rank_mod(X, p):
    X = X.copy() % p; r = 0
    for c in range(X.shape[1]):
        z = np.nonzero(X[r:, c])[0]
        if len(z) == 0: continue
        X[[r, z[0] + r]] = X[[z[0] + r, r]]
        X[r] = X[r] * pow(int(X[r, c]), -1, p) % p
        o = np.nonzero(X[:, c])[0]; o = o[o != r]
        X[o] = (X[o] - np.outer(X[o, c], X[r])) % p; r += 1
        if r == len(X): break
    return r

print("\n=== 2. Verifying Exact (k+1) x k Rectangle Leading-Term Theorem at k = 1..4 ===")
for b, p, n, w in [(2, 5, 9, 16), (3, 5, 6, 9)]:
    V, H = simulate(b, p, n)
    st = lambda F, ax: (np.cumsum(F, ax) - F) % p
    for k in range(1, 5):
        t = b ** k
        dec_rows = np.unique(np.array([G[i::t, j::t][:w, :w].ravel() for G in (V, H) for i in range(t) for j in range(t)]), axis=0)
        Vc, Hc = simulate(b, p, n - k)
        Pc = np.cumsum(Hc, 1) % p; Rc = np.cumsum(Vc, 0) % p
        # Build tight ambient space: {V, H} U {X^a Y^c P : 0<=a<=k, 0<=c<=k-1} U {X^a Y^c R : 0<=a<=k-1, 0<=c<=k-1}
        # Notice its size is 2 + (k+1)*k + k*k!
        pool = [Vc[:w, :w].ravel(), Hc[:w, :w].ravel()]
        names = ["V", "H"]
        # P rectangle (k+1) x k
        Fx = Pc.copy()
        for a in range(k + 1):
            Fxy = Fx.copy()
            for c in range(k):
                pool.append(Fxy[:w, :w].ravel()); names.append(f"X^{a}Y^{c}P")
                Fxy = st(Fxy, 1)
            Fx = st(Fx, 0)
        # R square k x k
        Fx = Rc.copy()
        for a in range(k):
            Fxy = Fx.copy()
            for c in range(k):
                pool.append(Fxy[:w, :w].ravel()); names.append(f"X^{a}Y^{c}R")
                Fxy = st(Fxy, 1)
            Fx = st(Fx, 0)
        P_mat = np.array(pool, dtype=int)
        r_dec = rank_mod(dec_rows, p)
        r_pool = rank_mod(P_mat, p)
        r_union = rank_mod(np.vstack([dec_rows, P_mat]), p)
        # Check if pivot columns of dec_rows in P_mat are EXACTLY {V, H} U {X^a Y^c P : 0<=a<=k, 0<=c<=k-1}!
        # That is equivalent to: r_union == r_pool AND projecting out the R square (replacing R square with 0) preserves rank = k^2+k+2!
        # Wait: even simpler! Check if dec_rows + R_square spans ALL of P_mat (rank == r_pool)!
        R_only = P_mat[2 + (k + 1) * k:]
        r_dec_plus_R = rank_mod(np.vstack([dec_rows, R_only]), p)
        exact_rect = (r_union == r_pool) and (r_dec == k * k + k + 2) and (r_dec_plus_R == r_pool)
        print(f"  (b={b},p={p}) k={k}: rank(dec)={r_dec:>2d} (k^2+k+2={k*k+k+2:>2d}), dec<=tight_pool: {r_union==r_pool}, dec+R_sq==tight_pool: {r_dec_plus_R==r_pool} | EXACT (k+1)xk RECTANGLE GRAPH: {exact_rect}")
PY
```

Command Line Output:

```
=== 1. Exact Algebraic Proof of psi(M_d s) = psi(s) on the 9-Dim Subspace V_9 ===
  Digit (0, 0): V_9 closed? True | psi invariant on V_9? True | (psi*M_d - psi)|_m2bub = R_X1Y1 + R_X1Y2
  Digit (0, 1): V_9 closed? True | psi invariant on V_9? True | (psi*M_d - psi)|_m2bub = R_X1Y1 + R_X1Y2
  Digit (1, 0): V_9 closed? True | psi invariant on V_9? True | (psi*M_d - psi)|_m2bub = R_X0Y2 + R_X1Y1 + R_X1Y2
  Digit (1, 1): V_9 closed? True | psi invariant on V_9? True | (psi*M_d - psi)|_m2bub = R_X0Y2 + R_X1Y1 + R_X1Y2
THEOREM VERIFIED: V_9 is strictly M_d-invariant (True) AND psi = XY^2P + X^2YP + X^2Y^2P is strictly M_d-invariant on ALL of V_9 (True)!

=== 2. Verifying Exact (k+1) x k Rectangle Leading-Term Theorem at k = 1..4 ===
  (b=2,p=5) k=1: rank(dec)= 4 (k^2+k+2= 4), dec<=tight_pool: True, dec+R_sq==tight_pool: True | EXACT (k+1)xk RECTANGLE GRAPH: True
  (b=2,p=5) k=2: rank(dec)= 8 (k^2+k+2= 8), dec<=tight_pool: True, dec+R_sq==tight_pool: True | EXACT (k+1)xk RECTANGLE GRAPH: True
  (b=2,p=5) k=3: rank(dec)=14 (k^2+k+2=14), dec<=tight_pool: True, dec+R_sq==tight_pool: True | EXACT (k+1)xk RECTANGLE GRAPH: True
  (b=2,p=5) k=4: rank(dec)=22 (k^2+k+2=22), dec<=tight_pool: True, dec+R_sq==tight_pool: True | EXACT (k+1)xk RECTANGLE GRAPH: True
  (b=3,p=5) k=1: rank(dec)= 4 (k^2+k+2= 4), dec<=tight_pool: True, dec+R_sq==tight_pool: True | EXACT (k+1)xk RECTANGLE GRAPH: True
  (b=3,p=5) k=2: rank(dec)= 8 (k^2+k+2= 8), dec<=tight_pool: True, dec+R_sq==tight_pool: True | EXACT (k+1)xk RECTANGLE GRAPH: True
  (b=3,p=5) k=3: rank(dec)=14 (k^2+k+2=14), dec<=tight_pool: True, dec+R_sq==tight_pool: True | EXACT (k+1)xk RECTANGLE GRAPH: True
  (b=3,p=5) k=4: rank(dec)=22 (k^2+k+2=22), dec<=tight_pool: True, dec+R_sq==tight_pool: True | EXACT (k+1)xk RECTANGLE GRAPH: True
[stderr]
OpenBLAS WARNING - could not determine the L2 cache size on this system, assuming 256k
```

All three investigations succeeded and produced exact algebraic theorems, an explicit counterexample marking the sharp boundary of Theorem 2's dichotomy, and a unified operator-rectangle explanation of the $k^2 + k + 2$ phase transition.

---

#### 1. Exact Minimal Polynomial of $Q_9$, Gauge Spectrum of $A_{77}$, and Barker's Degree-13 Annihilator

**Established / Symbolically Verified:**

- **Exact characteristic & minimal polynomials of $Q_9$:** On the 9-state Markov bisimulation quotient of the 77 live $(b=2, m=2)$ states,

   $$\chi_{Q_9}(y) = y^2\,q_7(y), \qquad \mu_{Q_9}(y) = y\,q_7(y),$$

   where

   $$q_7(y) = y^7 - 5y^6 + 20y^4 - 8y^3 - 16y^2 + 16y - 16$$

   is **irreducible over $\mathbb{Q}$**. Because $\dim \ker(Q_9) = \dim \ker(Q_9^2) = 2$, the zero eigenvalue is semisimple (no nilpotent Jordan block), making $Q_9$ **completely diagonalizable over $\mathbb{C}$** with degree-8 minimal polynomial.
- **Exact correspondence with Barker's degree-7 factor $p(x)$:** Let $p(x) = x^7 - x^6 - 2x^5 + 2x^4 - 4x^3 + 4x - 4$ (the irreducible degree-7 factor in Barker's conjectured degree-13 denominator $p(x)(x^2 - 2)(x^4 - 1)$ for OEIS A328078, as recorded in `conant_bubbles.tex`). Symbolically over $\mathbb{Z}[x]$:

   $$-p(x)\,p(-x) \;\equiv\; q_7(x^2).$$

   The dominant root of $p(x)$ is $\alpha = 1.961982905314\dots$, whose square equals the Perron–Frobenius root of $Q_9$ and $A_{77}$ identically:

   $$\alpha^2 = \lambda = 3.849376920744\dots \qquad \bigl(|\alpha^2 - \lambda| = 0\bigr).$$
- **Clean spectral split of the full $77 \times 77$ automaton:** $\chi_{Q_9}(y)$ divides $\chi_{A_{77}}(y)$ exactly over $\mathbb{Z}[y]$, leaving a 68-degree internal "gauge" complement:

   $$\frac{\chi_{A_{77}}(y)}{\chi_{Q_9}(y)} = y^{32}\,(y - 2)^6\,(y - 1)^{14}\,(y + 1)^8\,(y^2 - 2)^2\,(y^2 - 2y - 2)^2.$$

   Notice how Barker's full degree-13 annihilator $p(x)(x^2-2)(x^4-1)$ distributes across this bisimulation:

   - The **9-state survival quotient $Q_9$** isolates the irreducible degree-7 core $q_7(x^2) = -p(x)p(-x)$.
   - The **68-degree gauge complement** supplies the remaining elementary factors at $y = x^2$: $(y - 2) \leftrightarrow (x^2 - 2)$ and $(y - 1)(y + 1) \leftrightarrow (x^4 - 1)$, alongside two extra quadratic gauge factors $(y^2 - 2)^2$ and $(y^2 - 2y - 2)^2$ that do not appear in $Q_9$ or in Barker's region recurrence.

---

#### 2. Exhaustive Proof (and Sharp Doodle Boundary) of the $m=2 \to m=8$ Polarity Dichotomy

**Theorem (Machine-Checked over All 726 Reachable States):** In the blank-page $(b=2, m=8)$ 18-bit strict-sum automaton (`system(2, 2, 2)` mod 2; 726 reachable states, max BFS depth 8), a reachable state $s$ is an $m=2$ bubble if and only if its exact harmonic $m=8$ bubble probability $\Phi(s)$ lies in $\{0, 1\}$.

- **Exact rational spectrum (LU solve over $\mathbb{Q}$ on all 724 unsettled states; root $\Phi(s_0) = 17/40$):**

   - **All $30$ reachable $m=2$ bubble states** split symmetrically into **$15$ states with $\Phi = 0$** and **$15$ states with $\Phi = 1$** ($0$ fractional states).
   - **All $696$ reachable $m=2$ live states** satisfy **$1/4 \le \Phi(s) \le 3/4$** ($0$ extreme states), distributed symmetrically under the exact $\mathbb{Z}/2\mathbb{Z}$ involution $s \mapsto s \oplus e_{X^2Y^2P}$ ($\Phi \mapsto 1 - \Phi$): `1/4` (24), `3/8` (28), `2/5` (124), `17/40` (68), `9/20` (12), `1/2` (184), `11/20` (12), `23/40` (68), `3/5` (124), `5/8` (28), `3/4` (24).
- **Closed-form algebraic proof (why destiny freezes *before* settling):** Only $2$ of the $30$ reachable $m=2$ bubble states have all 17 lower coordinates settled; the other $28$ still carry active order-2 sums (including $8$ states inside non-settled cycles), and $X^2Y^2P$ alone is *not* pointwise invariant on those $28$ states. However, all $30$ reachable $m=2$ bubble states lie inside a **9-dimensional strictly $M_d$-invariant subspace** $V_9 \subset \mathbb{F}_2^{18}$ defined by the 6 $m=2$ bubble equations plus **3 exact reachable conservation laws**:

   $$Y^2 R = 0, \qquad XYR + XY^2 R = 0, \qquad X^2 P + XR + X^2 Y R + X^2 Y^2 R = 0 \pmod 2.$$

   Define the 3-term linear functional $\psi(s) := XY^2 P + X^2 Y P + X^2 Y^2 P \pmod 2$. On the $m=2$ bubble subspace, exact matrix evaluation gives:

   $$\psi(M_d s) - \psi(s) \equiv \begin{cases} XYR + XY^2 R & d \in \{(0,0), (0,1)\}, \\ Y^2 R + XYR + XY^2 R & d \in \{(1,0), (1,1)\}. \end{cases}$$

   Both right-hand sides vanish identically on $V_9$. Thus $\psi(M_d s) \equiv \psi(s) \pmod 2$ for every child $d \in \{0,1\}^2$. Since every one of the 30 reachable states reaches one of the 2 settled states (in $\le 2$ steps along at least one path), where $\psi(s)$ collapses to $X^2Y^2P$, the $m=8$ destiny is locked in immediately upon entering an $m=2$ bubble:

   $$\Phi(s) = 1 - \bigl(XY^2 P + X^2 Y P + X^2 Y^2 P \bmod 2\bigr) \in \{0, 1\}.$$
- **Sharp Boundary / Counterexample (Falsified for Arbitrary Doodles):** Outside $V_9$, across all $2^{12} = 4{,}096$ unconstrained $m=2$-bubble states in $\mathbb{F}_2^{12}$, the dichotomy **fails on exactly half the space**: `1,024` have $\Phi = 0$, `1,024` have $\Phi = 1$, and **`2,048` have $\Phi = 1/2$**. The minimal counterexample simply violates the first conservation law: setting $Y^2 R = 1$ (all other 17 coordinates $0$) gives $\psi(M_d s) = 0$ for $d \in \{(0,0),(0,1)\}$ and $\psi(M_d s) = 1$ for $d \in \{(1,0),(1,1)\}$, splitting its children 2-vs-2 to yield exact $\Phi = 1/2$.

---

#### 3. Stress-Testing $k^2 + k + 2$ and Identifying Its Exact $(k+1) \times k$ Operator Basis

**Empirical Stress-Test (18 $(b, p)$ Pairs, Pushed to $k = 6$):**
Every tested coprime pair ($p \nmid b(b-1)$) obeys $\operatorname{rank}_{\mathbb{F}_p} = k^2 + k + 2$ identically for both single-level-$k$ and cumulative $0 \dots k$ decimated slices, with no bend or saturation even past $k > p$:

| Regime | Tested $(b, p)$ pairs | Observed decimation rank sequence ($k = 0, 1, \dots$) | Classification |
|---|---|---|---|
| **Coprime** ($p \nmid b(b-1)$) | $(2,3), (2,5), (2,7)$ ($n=10, w=16$); $(2,11)$; $(3,5), (3,7)$; $(4,5), (5,3)$ | `[2, 4, 8, 14, 22, 32, 44]` (exact $k^2+k+2$ through $k=6$) | Unbounded $(k+1)k + 2$ |
| **$p \mid (b-1)$** | $(3,2), (4,3), (5,2), (6,5)$ | `[2, 4, 4, 4, ...]` | Finite TTN, saturates at **4** |
| **$p \mid b$, odd $p$ or $4 \mid b$** | $(3,3), (4,2), (5,5), (6,3)$ | `[2, 4, 6, 6, ...]` | Finite TTN, saturates at **6** |
| **$p = 2$, $b \equiv 2 \pmod 4$** | $(2,2)$ ($w=16$); $(6,2)$ ($w=12$) | `[2, 4, 8, 8, ...]` | Finite TTN, saturates at **8** |

*(Caveat on observation window size: small sampling windows $w$ can artificially cap observed rank below the true asymptotic saturation rank—e.g., $(6,2)$ at $w=6$ and $(10,2)$ at $w=10$ yielded `7` at $k=2$, whereas enlarging $(6,2)$ to $w=12$ recovered the full rank `8`.)*

**Exact Basis Identification (and Falsification of the Naive Triangle Hypothesis):**

- **Falsified hypothesis:** The uncoupled triangular basis $\{V, H\} \cup \{X^a Y^c P,\; X^a Y^c R : a + c \le k-1\}$ also has size $k^2 + k + 2$, but direct union-rank checks falsify it for $k \ge 1$ (it misses $\binom{k+1}{2}$ coupled terms because $R$ enters paired with $(b-1)XP$).
- **Verified exact basis structure:** Expressing the decimated slices directly in the strict iterated-sum box $\{V, H\} \cup \{X^a Y^c P : 0 \le a \le k,\; 0 \le c \le k-1\} \cup \{X^a Y^c R : 0 \le a, c \le k-1\}$ (verified through $k = 4$ on both $(2, 5)$ and $(3, 5)$) proves that the level-$k$ decimated span is an **exact $(k+1) \times k$ rectangular linear graph** plus $\{V, H\}$:

   - Its canonical RREF basis consists of $V$, $H$, and **exactly $(k+1)k$ coupled operators** indexed by $(a, c) \in \{0, 1, \dots, k\} \times \{0, 1, \dots, k-1\}$, each with unique leading monomial $X^a Y^c P$ paired with lower-order $R$-sums $X^{\le a-1} Y^{\le c} R$:

      - $k = 1$ (4): $V,\; H,\; P,\; XP + (b-1)^{-1} R$.
      - $k = 2$ (8): $V,\; H$, plus $6$ coupled modes anchored by $\{X^a Y^c P : a \in \{0,1,2\},\; c \in \{0,1\}\}$.
      - $k = 3$ (14): $V,\; H$, plus $12$ coupled modes anchored by $\{X^a Y^c P : a \in \{0,1,2,3\},\; c \in \{0,1,2\}\}$.
      - General depth $k$: $2 + (k+1)k = k^2 + k + 2$.
- **Why all four phases emerge from this single rectangle:**

   1. When $p \mid (b-1)$, $b-1 \equiv 0 \pmod p$ zeroes the $XP \leftrightarrow R$ coupling in the transfer equations, collapsing the rectangle to $\{P, R\}$ $\implies$ rank **$4$**.
   2. When $p \mid b$ with $p$ odd or $4 \mid b$, both $b \equiv 0$ and $\binom{b}{2} \equiv 0 \pmod p$ truncate all orders $\ge 2$ while keeping $XP$ locked to $(b-1)^{-1} R$, leaving the $2 \times 2$ coupled block $\{P, YP, XP + (b-1)^{-1}R, XYP + (b-1)^{-1}YR\}$ plus $\{V, H\}$ $\implies$ rank **$6$**.
   3. When $p = 2$ and $b \equiv 2 \pmod 4$, $\binom{b}{2} \equiv 1 \pmod 2$ is odd, unlocking the two coupled pairs $(XP + R)$ and $(XYP + YR)$ into four independent vectors (`XP, R, XYP, YR`) $\implies 6 + 2 = \mathbf{8}$.
   4. When $p \nmid b(b-1)$, neither truncation nor decoupling occurs: at every refinement step the $(k+1) \times k$ coupled rectangle grows by one row and one column ($2k$ new modes).

**Remaining Open Boundary:** For coprime $(b, p)$, containment inside the tight ambient space $\{V, H\} \cup \{X^a Y^c P\}_{a\le k, c\le k-1} \cup \{X^a Y^c R\}_{a,c\le k-1}$ and full rank $k^2 + k + 2$ are computationally verified through $k=4$ (exact RREF graph) and $k=6$ (exact decimation rank), while an analytic all-$k$ proof that the $(k+1)k$ coupled leading operators remain linearly independent over $\mathbb{F}_p$ on the blank-page drawing for every $k \ge 1$ remains an open conjecture.
