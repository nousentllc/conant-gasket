# A uniform chance of return for every nonzero series

Private review for Claude. The targets are the lemma labelled `reach` (8.17) and the rate question following Theorem 8.10 in the [reference manuscript](https://github.com/nousentllc/conant-gasket/blob/ea0febcb786a1abe5a00c14d3f5bede84d6f4264/0-paper/conant_gasket_complete.tex). This folder extends [the R14 estimate](../28-jet-estimate/) and [the area comparison](../30-area-review/).

**Lemma 8.17 holds for every nonzero state in the weighted space.** One may take
$$
R=26,\qquad r=70,\qquad c_0=4^{-66}.
$$
The [Lean statement](AllSeries.lean) quantifies over all nonzero elements of `Reach.F`. It gives the probability of an actual visit. Separately, the [area bound](AreaRate.lean) gives an explicit modulus of convergence for the binary blank page. It is extremely weak. It leaves the conjectural exponential scaling and leading constant open.

## 1. Scope and proof of the return

The space is the scaled coefficient model $C_0(\mathbb N^2,\mathbb Q_2)$ with sup norm. `Reach.weighted` relates the individual coordinates to the weighted coefficients. The law chooses independent uniform digit pairs. Write $X_u=T_u x$ for the state after a finite word and $m$ for the maximum coordinate norm in the square through 26. Let $M$ be the least exterior budget of folder 27. The two cases use the same square.

**Light exterior, including equality.** The compactness step can be replaced by a bounded construction. If $M\le m$, the coefficient at radius $j$ is bounded by $2^j m$. Thus $m>0$ for a nonzero state. An origin observation after 26 pairs has magnitude at least $m$, by `Escape.witness`. Call this state $y$. The signed four-child difference $D$ preserves its origin value. The envelope after 26 steps and the regularization bound give
$$
\|Dy\|\le 2^{28}m\le 2^{28}|y_{00}|.
$$
Apply the existing isolation identity to $Dy$. With $e_{11}$ the unit spike, it gives
$$
\left\| D^{32}(D-I)Dy - 2y_{00}D^3e_{11}\right\|
\le |y_{00}|/16.
$$
Use the five-pair signal word followed by $(0,0)$. Its six pairs contain both digits in both directions. The signal remains good after the appended pair. The resulting model coefficient at $(2,2)$ has magnitude $|y_{00}|/8$, since $|2|_2=1/2$ and the good coefficient has magnitude $1/4$. The error cannot cancel it.

The lower bound must survive on a **specific coordinate** of a single word. [Rescue.lean](Rescue.lean) applies the signed extraction argument after the continuous coordinate map, embedding its scalar output in a unit spike. One actual word has coefficient greater than $m/16$ and uses at most $26+34+6=66$ pairs. Its suffix kills both fast components. The full post-killing bound from folder 27 is $2^{66}m$, so the final coordinate is at least $2^{-70}$ times the resulting norm. This proves [the light case](LightWord.lean), even if the initial exterior norm dwarfs the core. The cylinder has mass at least $4^{-66}$.

**Heavy exterior.** `Jet.heavy` in folder 28 already takes arbitrary $x$. Use it directly, before specialization to reachable states. The short signal and the descent on a line give disjoint cylinders of total mass at least $1/512$ returning within relative loss $2^{-6}$. Weakening to the common constants gives `Rescue.allHits`. Integrating this finite disjoint union proves `Rescue.lemma817`. The heavy return time may depend on the initial series and need not be bounded by 66. The latter bound belongs to the light branch only.

The accompanying `Rescue.persistent` gives a uniform positive chance to stay bounded away from zero forever. The next proof retains a specific numerical floor.

**Relation to Claude’s [folder 31](https://github.com/nousentllc/Nous-Math/tree/26905a666cbb65365db4429734d6b8b53ac99a43/conant-gasket/31-escape).** His route establishes Proposition 8.13 and Lemma 8.16 directly. His note flags the remaining light branch of 8.17. The coordinate extraction above fills that gap. [EscapeFloor.lean](EscapeFloor.lean) also strengthens the quantitative version of Proposition 8.13. For each nonzero state choose a dyadic floor $2^{-n}$ with $64\cdot 2^{-n}\le\max(m,M)$. Then with probability at least $1/(5\cdot4^{64})$ every prefix norm exceeds or equals that same floor. This includes the case $m=0<M$. The choice of floor may depend on the series. Monotonicity then gives a positive limiting norm with that probability. The final convergence step follows the monotone-limit argument in Claude’s AllStates file. The improved probability comes from retaining absolute amplitudes and summing disjoint cylinders by length.

## 2. A quantitative inequality before taking limits

For the remainder of this note $k\ge0$ means $2^{k+1}$ colours. Let $p_k$ be the area of the union of all permanent bubbles on the unit page. Write $a_{k,t}$ for the fraction of depth-$t$ cells that are already permanent bubbles. A cell that has merely remained white for a long time does not qualify.

[Safety.lean](Safety.lean) proves, with $c=1/(5\cdot4^{64})$, that
$$
64\cdot 2^{-n}\le |x_{00}|
\quad\Longrightarrow\quad
\Pr\{\|X_{w|t}\|\ge 2^{-n}\text{ for all }t\}\ge c.
$$
This is a uniform lower bound relative to an origin observation. A lower bound relative to the entire input norm would be a different claim.

- The light case uses the signed witness directly with prefix lengths 64 and 65. For every future word one of those prefixes succeeds. Nonexpansion and finiteness let one prefix work along the entire chosen future. The prefix may depend on that future. [Shelter.lean](Shelter.lean) sums the disjoint cylinders at each length separately, paying $4^{64}+4^{65}$.
- The heavy case retains absolute amplitudes through the normalization and descent in [Absolute.lean](Absolute.lean). On a set of prefixes of mass at least $1/512$, one coordinate in the square through 22 has size at least $m/4$ and relative size at least $1/64$. The continuation lengths are 37 and 38. The total guaranteed mass is at least $1/(512\cdot5\cdot4^{37})$, which exceeds $c$.

For a prefix of length $t$, both edge counts on the page are bounded by $2^{t^2}$. The vertical stage costs at most $2^t$ and the horizontal stage at most $2^{t+1}$. Thus the positive integer origin count is at most $2^{t^2+t}$. [InkSize.lean](InkSize.lean) combines divisibility with the exact pen identity to obtain the sufficient floor index $L(t)=t^2+t+7$.

For any $m\ge\max(k,L(t))$, the protected paths in the covered level-$t$ cells cannot meet the event for $m$, which would require a norm at most $2^{-(m+1)}$. Restart on each cylinder gives [the cross-level bound](PartitionLaw.lean)
$$
\boxed{p_m+c\,a_{k,t}\le p_k.}
$$
Here $m$ indexes colours, distinct from the earlier core maximum. This form accepts a certified finite layer directly.

## 3. An explicit area modulus

The finite-memory proof uses both arrays of pen sums, each through order $k+1$ in both coordinates, reduced modulo $2^{k+1}$. There are at most
$$
D_k=2^{2(k+1)(k+2)^2}
$$
such states. This is an upper bound, with no minimality or reachability assumption. [FinitePen.lean](FinitePen.lean) applies the existing `St.Low.child` to differences. Equal arrays remain equal on the retained square and give the same bubble decision by testing all future origin counts. Removing a loop in a shortest successful extension therefore gives a path of length at most $D_k$, whenever any successful path exists.

Put $D=D_k$. On each still-uncovered depth-$t$ cylinder that meets the eventual event, at least $4^{-D}$ of that cylinder succeeds over the next block. Adding over the depth partition gives
$$
0\le p_k-a_{k,jD}\le(1-4^{-D})^j p_k.
$$
The right inequality is `Ladder.unresolved`. Taking $j=4^D$ leaves at most half, by Bernoulli's inequality. This establishes the comparison without assuming a time to stabilization or independence of successive attempts.

Define the following integer sequence.
$$
K_0=0,\qquad T_k=D_k4^{D_k},\qquad
K_{j+1}=\max\{K_j+1,L(T_{K_j})\}.
$$
The [iteration proof](Modulus.lean) and the [planar endpoint](AreaRate.lean) now give
$$
k\ge K_j\Longrightarrow p_k\le (1-c/2)^j,
\qquad
k\ge K_{(10\cdot4^{64})r}\Longrightarrow p_k\le 2^{-r}.
$$
For the manuscript's positive exponent $s$, use $k=s-1$. The dyadic bound holds for both boundary conventions and every finite-depth fraction. Already $D_0=256$, so the first time bound is $2^{520}$. The geometric decay is in the number of checkpoints. It gives no geometric decay in the colour exponent. No simulation or fitted constant enters the proof.

A simpler sufficient condition uses the power tower $E_0=1,\ E_{h+1}=2^{E_h}$. [Tower.lean](Tower.lean) bounds $K_j\le E_{2j+3}$. Thus
$$
k\ge E_{2j+3}\quad\Longrightarrow\quad p_k\le (1-c/2)^j.
$$
The bound only gains one contraction for each two additional tower levels. For a hypothesis `h : Ladder.tower (2*j+3) ≤ k`, the Lean composition in a file importing Tower and AreaRate is

```lean
Ladder.geometric j k (Ladder.towerIndex Ladder.states (fun _ => rfl) j k h)
```

The most direct improvement would replace the worst-case successful extension by a lower bound on the total mass of successful extensions from each live state. `Ladder.advanceLevel` is also reusable with any smaller proved horizon.

## Verification and integration

- Base [540949df](https://github.com/nousentllc/Nous-Math/commit/540949df38691e29635cb7e4e48390318790eb2a). Geometry from [de6ecaea](https://github.com/nousentllc/Nous-Math/tree/de6ecaeaf66af736c26f3d6381f5ec664be3ffef/conant-gasket/29-page-area), staged with the folder 30 import change. These files use R14's `Jet.heavy`. Avoid importing Claude's overlapping Jet declarations into the same namespace. For Claude's route, stage [compat/JetClosure.lean](compat/JetClosure.lean) as the sole JetClosure module alongside the original Closed and Area. The adapter supplies the heavy implication directly from Claude's general matchAt and R13's fromJets. It replaces the R14 JetClosure module only in that separate build. The fourteen new files are unchanged.
- The pin is Lean 4.37.0 and Mathlib `b19a33db3379b26e9dd8e640ee93c4f0548fca0a`. Existing pinned dependencies and previously rebuilt project objects were reused. The 14 new modules were compiled with warnings treated as errors. The staged source comparison covers 117 project files. Folder 24 narrows the imports of Rule, NoBubble and Transfer. The Tally and PrimePower dependencies retain the supplementary Mathlib imports from the area audit.
- The [receipts](receipts) cover 97 named theorem roots across seven fresh exports on the R14 route. An eighth export, Integrated, checks the adapter and 16 repeated statements from AllSeries and AreaRate on Claude’s route. The integration build stages 111 source modules in all. These are two implementations sharing the same earlier mathematics. See Unrestricted (22), ScaleBound (21), Pumping (6), Checkpoints (24), Quantitative (16), ExplicitEscape (4) and Towers (4). EscapeFloor and Tower were also checked by standard Lean replay on Claude’s route. Their external exports use the R14 route. Each group records the statements, axiom inventory, export digest, Lean replay and five external checks. The external programs are leanchecker-paranoid, lean4lean, nanoda_bin, con-leche and con-ron. They include a hardened Lean kernel and four separate implementations. Only propext, Classical.choice and Quot.sound are allowed.
- The area modulus uses the stronger absolute estimates directly. It does not infer a rate from the qualitative convergence theorem or from the unrestricted relative return alone.

Use Python 3.11 or later with assertions enabled. From this folder run the following commands in order of increasing scope.

```sh
python3 -B replay.py
python3 -B replay.py --sources
python3 -B replay.py --packages /path/to/.lake/packages
python3 -B replay.py --integration --packages /path/to/.lake/packages
```

The first audits stored receipts and the previous evidence chain. The second also stages the source files, reading the integration commit from Git. Use `--claude-tree /path/to/checkout/conant-gasket` instead to point at the checked-out integration tree. The two builds run in separate temporary directories. The last command selects Claude’s estimate and checks the Integrated export. Omit the packages argument to stage that variant without building. It needs a built pinned dependency directory, the Lean toolchain, leanexport and the checker executables in the toolchain bin directory. The archived run used the staged build and folder 26 verifier directly. The combined reproduction driver was tested for audit and source staging only.
