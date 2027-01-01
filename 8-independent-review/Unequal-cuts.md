# Unequal cuts and prime-power colours

Use the pen, inclusive sums $P,R$ and strict sums $X,Y$ of *White blocks in the Conant gasket*, Sections 2 and 6. Let $a,b\ge2$ be the column and row bases. When do bubbles have full area?

## Full-measure criterion

Test each prime power $p^k$ exactly dividing the number of colours.

1. If either base is outside $\{0,1\}$ modulo $p$, or both are 1, the blank page has no bubbles.
2. If both are 0, the test passes unless $p=2$, both bases are 2 modulo 4 and $k\ge3$.
3. If the residues are 0 and 1, write $A$ for the divisible base, $B$ for the other and $t=v_p(B-1)$. The test passes exactly when
   $$ k\le t \quad\text{or}\quad (p=2,\ 4\mid A,\ B\equiv3\pmod4). $$

The blank page has full bubble measure precisely when every prime power passes. Whenever the test passes a fixed address forces a bubble in every cell of every doodle. In cases 2 and 3 the **first failed power** has strictly intermediate bubble measure on the blank page. A positive-area cylinder excludes bubbles also at higher powers. Positivity at every higher power or combination of exceptional factors is a separate question.

For instance, $(4,3)$ passes for every power of two, $(2,3)$ first fails at four colours, and $(2,5)$ first fails at eight. Reversing the bases preserves these thresholds but can change the measures.

## Proof

A half-step cuts columns, then exchanges axes. It sends
$$ (P,R)\longmapsto(R+(a-1)XP+eP,\ P). $$
The first output varies with the new digit $e$, the second repeats across the block. Two half-steps give a level. To switch orientation first take a single half-step. A forcing word in the new orientation applies to every resulting grid. An extra half-step aligns levels again. For a blank-page witness take digit zero at the preliminary split. The origin still has values one and all strict sums zero. These data determine its descendants. A bubble contains aligned subcells in either orientation.

Case 1 follows from Theorem 6.6 and reduction. For composites concatenate forcing words using persistence, and use reduction for failure. A forcing word occurs almost surely on independent uniform digits by considering disjoint blocks.

### Both bases divisible

The box $0\le i,j\le k+1$ of strict sums $X^iY^j$ on both fields closes modulo $p^k$. Modulo $p$, order $s$ in one coordinate needs at most $1+\lfloor s/r\rfloor$ in that coordinate, where $r$ is the power of $p$ in its base (Lemmas 2.2–2.3). Once a word kills a closed lower box modulo $p$, append zero pairs to clear higher orders wherever this bound is strictly smaller. Repeat the resulting word $k$ times to kill the entire box modulo $p^k$.

For odd $p$, the pairs $(0,1),(2,1),(0,0)$ kill the six tally entries as in Theorem 6.7 because both bases and their second binomials vanish modulo $p$. The remaining entries $XR,XYR$ of the order-one box vanish after another zero pair by transfer. Orders above one contract.

For $p=2$ use this table of words on the order-two box modulo two. Read the strings together. The first two columns are residues modulo four.

| $a$ | $b$ | Column digits | Row digits | Possible nonzero output |
|---|---|---|---|---|
| 0 | 0 | 010 | 010 | none |
| 0 | 2 | 00100 | 00100 | none |
| 2 | 0 | 000100 | 001000 | none |
| 2 | 2 | 000100100 | 010111100 | $z=X^2Y^2P$ only |

For a half-step with base $a$, digit $e$, put $c=\binom a2$. For orders 0,1,2 the transfer rows on a repeated field and a digit times a field are respectively
$$
 (1),\ (e,a),\ (\tbinom e2,c+ea,a^2),\qquad
 (e),\ (\tbinom e2,c),\ (\tbinom e3,\tbinom a3+ec,ac).
$$
Apply these to $R+(a-1)XP$, the digit term and the repeated $P$, then transpose. The omitted third-order term has factor $a^2$. The rows modulo two depend only on residues modulo four. When both bases are 2 modulo four the pure $z$ vector is fixed at every half-step, including larger digits.

In the last case the word still forces a bubble modulo four when repeated twice. After one copy the order-two box is even except possibly at $z$. This persists. In one level the order-one box receives terms from order two only with even coefficients, and from $z$ only with a multiple of $ab$ since both indices must be raised. Its halves evolve modulo two autonomously. The second copy kills these halves. They stay zero, which suffices.

From the blank page the pairs $10,01,11,00$ give pure $z$ modulo two. No descendant can be a bubble modulo eight. Indeed Lemma 8.1 gives $abz=0$ modulo eight sufficiently far inside any such bubble. To check the change of bases put $T_e=R+(a-1)XP+eP$. The first two elimination steps give eventual vanishing of $P,T_e,R,XP,YP,YT_e,YR,XYP$. Applying $X$ to the $P'$ rule and differencing the row digit gives $aXT_0=0$, then $aXYT_0=0$ and $XR=XYR=0$. Applying $Y$ gives $bY^2T_e=bY^2P=0$, hence $Y^2R=bXY^2P=0$. Applying $XY$ gives $abXY^2T_0=0$ since the lower terms vanish. Applying $XY^2$ to $R'$ gives $XY^2R=0$, leaving $ab(a-1)z=0$. Both $a-1,b-1$ are units. This contradicts odd $z$. For positivity at eight use $01,00,10,01,00,00$ to clear the order-two box modulo two from the blank page. Clear through order four, divide by two and apply the modulo-four forcing word to the divided states.

### One divisible base

Take $A$ first. Write $c=\binom A2$, $d=\binom B2$ modulo $p$. Set $L=XP$, $T=R-L+eP$, $u=\binom e2$, $g=\binom f2$, $D=e(R-L)+uP+cL$. The triple modulo $p$ follows
$$ F_{e,f}:(P,R,L)\mapsto(P+fT,T,eP+fD). $$
For $c=0$ a killing word is $(1,1),(1,p-1),(0,0)$. For $c=1$ use $00,11,00,11,00$.

When $k\le t$ the term $(B-1)YT_e$ is absent modulo $p^k$. Only column sums matter. Kill the triple modulo $p$, then append zeros. At the first zero pair $X^2P$ vanishes by transfer of a repeated field, then $X^2R$ vanishes at the second. Also $XR$ clears since its new value is $D$. Higher orders contract. Repeat to lift.

At arbitrary $k$ truncate both fields to column orders through $k+1$ and row orders $0,\ldots,k-1$. Every increase of row order in a pullback costs a factor $B-1$. Paths leaving the row range from order zero vanish modulo $p^k$, and column overflow vanishes by the transfer lemma. This gives exact outputs of row order zero for every word. Modulo $p$ the matrices are triangular by row order. At each positive row order $j$ the diagonal action is the same column action with $f$ replaced by $d$, since the leading transfer coefficients for repeated and digit-weighted fields are $B^j$ and $B^{j-1}\binom B2$.

If $p=2,c=0,d=1$, twice choosing $e=2$ on these diagonal blocks kills $(P,R-L)$, since both outputs equal $P+R-L$ on the first application. One further $e=0$ kills the triple. The remaining $XR$ clears and higher column orders contract since $4\mid A$. Concatenate the word for the zero block with this word, each extended by enough zeros. Its matrix modulo two is strictly triangular by row order. Its $k$th power kills every block modulo two. Repeat that power $k$ times to kill the truncated matrix modulo $2^k$.

### The first failure in the mixed case

It remains to treat $k=t+1$ when $d=0$ or $c=d=1$. Add $(U,V,W)=(YP,YR,XYP)$ modulo $p$. For $Z=V-W+eU$ and $E=e(V-W)+uU+cW$ the extra outputs by transfer are
$$ (U+fP+gT+dZ,\ Z+fT,\ eU+feP+gD+dE). $$
Inside a bubble modulo $p^{t+1}$, vanishing of $P',P,T_e$ forces $(B-1)YT_e=0$ at every descendant, hence $U=V-W=0$ modulo $p$ by choosing $e=0,1$.

Once the first triple vanishes, the second evolves by $F_{e,d}$. If $d=0$, a nonzero $U$ persists. If $c=d=1$ this map is invertible at every digit (recover $U$ from the first two outputs, then $V-W$, then $W$). A nonzero triple satisfying $U=V-W=0$ has $W\ne0$ and breaks the equality at the next step. Either obstruction excludes all bubbles throughout the cylinder.

For odd $p$, from the blank state $(1,1,0,0,0,0)$ use
$$ (0,p-1),(1,1),(0,0),(0,h),(1,1),(1,p-1),(0,0). $$
The first three choices give $(1,0,0,0,0,0)$ and the final state is $(0,0,0,h+1,0,0)$ modulo $p$. Take $h=0$ for exclusion or $h=p-1$ to clear the six entries. For $p=2$ use the following table. The left word gives a vanishing first triple and $U=1$. The right word clears all six entries.

| $(c,d)$ | Exclusion | Clearing |
|---|---|---|
| $(0,0)$ | 11 01 11 00 | 01 11 11 00 |
| $(1,0)$ | 10 01 00 | 10 11 01 00 |
| $(1,1)$ | 10 01 10 | 11 01 10 01 01 00 00 |

To finish the clearing argument we need row orders zero and one only, since $2t\ge t+1$. In these two layers both triples stay zero modulo $p$. If $d=0$, append zero pairs to clear both layers through column order two. Indeed the base layer clears as above and then the other layer has effective digit zero, with its lower-layer inputs gone through that order. If $c=d=1$, the right word already clears the entire two-layer box through column order two by the displayed transfer rows. In either case the box is closed modulo $p$ and higher column orders contract. Clear both layers through column order $k+1$. From then on all row-order-one contributions to row order zero carry both $B-1$ and a further factor $p$, so they vanish modulo $p^k$. Apply the column-only killing word with zeros and repetition as before. This gives a bubble of positive area. This finishes the proof.

[cuts.js](cuts.js) checks the binary words and sample odd primes. The all-prime conclusions also use the transfer and elimination arguments above.
