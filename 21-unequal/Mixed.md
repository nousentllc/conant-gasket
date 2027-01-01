# Mixed prime powers on a blank page

Write b for the cut divisible by the prime p, and d for the cut congruent to 1 modulo p. Both are at least two. Take s=v_p(b), r=v_p(d−1). Digits are zero based. Area means the probability under uniform independent addresses of eventually entering a cylinder silent under every continuation. The following proof addresses full versus strictly subunit area. It gives neither a count of all invariants nor a positive lower bound for subunit shares.

| Regime | Full area | Strictly below one |
|---|---|---|
| I. p odd or r≥2 | k≤r | k≥r+1 |
| II. p=2, r=s=1 | k=1 | k≥2 |
| III. p=2, r=1, s≥2 | all k | never |

The modulus is p^k. The result holds in either order. We start with b then d. See the last paragraph for the change of phase.

## Finite truncation

X,Y denote strict prefix sums in the two directions. For a horizontal digit e, before interchanging axes the two arrays become T_e=R+(b−1)XP+eP and P. A vertical cut applies the same prescription with axes exchanged. Thus at the completed level R'=T_e and P'=P+(d−1)YT_e+fT_e, with the horizontal choice fixed when summing vertically.

Use all coordinates X^a Y^c of P,R of weight below k. At the initial phase assign weights (a−1)₊+c and a+c respectively. After the first cut and transpose assign both a+(c−1)₊. Keep precision p^(k−weight).

For clarity, the pullback of output (a,c) through a transposed cut of size B and digit e takes Y^a and sums over old subdigits j. For each j, use X^i with coefficient w_i. For i=0 this is the current block, hence the indicator j=e for c=0 and otherwise the coefficient of t^(c−1) in (1+t)^(e−j−1) if j<e and zero otherwise. For 1≤i≤c it is

$$
[t^{c-1}](1+t)^{B+e-j-1}((1+t)^B-1)^{i-1}.
$$

Indeed a block l≥1 places back has exponent Bl+e−j−1. Expand the last l−1 whole blocks by the binomial theorem to obtain the X^i coefficients. Apply these weights to the two arrays above. In the b cut the only possible overweight term is i=c≥1, where w_c=b^(c−1) times the constant term, **so for i=c it costs c−1 powers, not c**. To check precision carefully one must sum over j first. The R and XP contributions have total b^c. The P contribution with j has total binom(b,2)b^(c−1) and needs no extra power because its horizontal weight is one less. For output from the copied P the sum is again b^c. In the d cut i≤c suffices except for the extra X on the term with factor d−1, which pays for it. Thus every source weight minus target weight is at most the valuation of its coefficient. This proves closure. At k≤r we can instead omit all positive Y orders at the initial phase, directly from the full-level formula for P',R' and its X prefixes.

## Killing at full area

Work first modulo p on the retained ordinary coordinates. Missing entries can be set to zero since each omitted contribution vanishes at the required precision. Sort by increasing c. No higher c feeds down since d−1 vanishes. At fixed c the diagonal action on P,R is the horizontal refinement followed by P'=P+g T_e, R'=T_e. Here g=f at c=0 and g=binom(d,2) mod p at c>0, by summing w_c against 1 and j and using d≡1. This also describes all X prefixes of these arrays.

Set H=R−XP, L=XP, C=binom(b,2) mod p. Suppress the fixed Y order. The first three coordinates transform by

$$
T=H+eP,\quad Z=eH+\binom e2 P+C L,\qquad
(P',H',L')=(P+gT,H-gZ,eP+gZ).
$$

Here Z is the horizontal prefix of T after refinement, obtained by adding previous whole blocks and the current e entries. All terms of grade a for X^a P and grade a+1 for X^a R above grade one depend only on smaller grades with one possible exception. Indeed w_i for i≥1 requires p^s(i−1)≤a−1 by Frobenius, and w_a vanishes for a≥2. For X^a P the only remaining same-grade terms come from i=a−1. For a≥3 their summed coefficient vanishes since the sum over j contributes a factor of order p^s−1 in t (sum the geometric progression), giving minimum degree p^s(a−1)−1>a−1. At a=2 the diagonal block on (X²P,XR) has first row gC(−1,1) and second row zero. No higher grade enters the triple.

At c=0 and C=0 the chronological word (1,1),(1,p−1),(0,0) kills the triple. The first step clears H, the second clears P and the last clears L. In regime III the same word kills every c>0 diagonal triple since g=1 throughout and two applications with e=1 clear P,H in characteristic two. The last e=0 clears L. At C=1 in characteristic two with c=0 use (0,0),(1,1),(0,0),(1,1),(0,0). Each (0,0) clears L, and the intervening steps send (P,H,0) to a triple starting with (H,0). The grade-two exception is killed by the zero f. These are all the diagonal blocks needed for k≤r or regime III.

Consequently the word matrix is strictly block triangular modulo p. With D retained initial coordinates its Dth power vanishes modulo p. Use fixed integer representatives for the truncated full-level matrix. Its Dkth power vanishes modulo p^k and is valid at every coordinate's required precision by closure. Disjoint trials of that finite repeated word succeed almost surely. This proves full area. A single three-digit block need not erase the whole truncation.

## Persistent obstruction

For k=r+1 it suffices to track the triple above and (U,V,W)=Y(P,H,L) modulo p. Put g=binom(d,2), S=V+eU, B=eV+binom(e,2)U+CW. In the base triple use f in place of g. Summing complete vertical blocks and then the first f entries gives

$$
(U',V',W')=(U+gS+fP+\binom f2T,\ V-gB+fH-\binom f2 Z,\ eU+gB+feP+\binom f2Z).
$$

Start from (1,1,0,0,0,0). When C=0 and g=0, the word (1,1),(1,p−1),(0,0) leaves zero base and tail (1,1,0) for odd p and (0,1,0) for p=2. When C=1 the word (1,0),(0,1),(0,0) leaves zero base and tail (1,1,0) if g=0 or (0,1,0) if g=1. These formulas follow by substitution.

The base stays zero. For g=0 the pair U,V stays fixed. For C=g=1 the tail map is invertible for every e. Recover S from V'+W'=S, then U=U'−S, V=S−eU, and W from B=V−V'. A nonzero tail with U=V=0 gives nonzero V' on the next step.

Permanent silence would imply P and every T_e vanish modulo p^(r+1). Hence every next P' vanishes only if V+eU=0 modulo p for all e, forcing U=V=0, also at every later level. This contradicts the persistent tail. The entire witness cylinder is excluded, giving area at most 1−(bd)^(-3). Higher precision preserves exclusion by reduction.

For reversed order take one initial d cut. Full-area erasure applies to any resulting array. For exclusion choose its zero digit, which gives the blank seed at the corner with all strict prefixes zero. The excluded probability bound acquires a factor 1/d. This explains why order can affect the share while preserving its classification.

The companion mixed.py verifies the six-coordinate identities against independent prefix expansion on all basis vectors and digit pairs for seven examples. The universal argument above is mathematical, without Lean certification.
