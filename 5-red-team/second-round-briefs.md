# Wave 2: three attack threads

Each block is a complete prompt. Paste one per new Co-Scientist thread.

## Thread 1 - Break the facet inventory

```text
THREAD 1 - BREAK THE FACET INVENTORY

SETUP (self-contained; do not assume access to our files)
Fix b, m >= 2. The unit square is a grid of cells; column p is counted from the left, row q from the top. One LEVEL adds b-1 evenly spaced vertical rays in every gap, coming down from the top, then b-1 horizontal rays in every gap, coming in from the left. A ray's colour at any point is the sum mod m of the colours of the lines it has crossed so far, frame included. Old lines keep their colours. BLANK PAGE: one cell, frame colour 1. DOODLE: any colours in Z/m on the sides of a starting grid (left side v, top side h). A cell is a BUBBLE if every line drawn inside it at every later level has colour 0.
Running sums: P(p,q) = sum_{k<=q} h(p,k); R(p,q) = sum_{k<=p} v(k,q); X and Y are STRICT running sums over columns and rows. With T_e = R + (b-1)XP + eP, the child (bp+e, bq+f) has R' = T_e and P' = P + (b-1)Y T_e + f T_e. New verticals in a cell have colour P, new horizontals T_e. Conant's gasket is b = m = 2.

RULES OF ENGAGEMENT
Your job is to BREAK the claims below, not to confirm them. Write your own code from the definitions; first test it against direct drawing of segments at small levels. Use exact arithmetic. A counterexample must give b, m, the doodle, the cell's digit address, the level, and a direct-drawing check that does not use the running sums. If you cannot break a claim, say "not broken", state the exact range tested, and name the weakest logical step you could not verify. Keep measured, computer-exhaustive and proved apart. Included access only: no paid tools, outreach or uploads.

CLAIMS (b=m=2, blank page). G_n is the drawing at level n on [0,2^n]^2; a FACET is a region the drawn segments cut the square into; shapes are width x height; R_0,R_1,R_2,... = 1,2,3,5,9,... (R_k = 2^(k-1)+1 for k>=1). Upside down relative to the picture above if you follow McIlroy's coordinates.
F1. Every facet with both sides >= 3 has shape R_k x R_k, R_k x R_{k+1}, R_k x 2R_k, R_{k+1} x 2R_k, 2R_k x R_{k+2} or 2R_k x R_{k+1}. All other facets are 1xR_k, 1x2R_k, 2xR_k, R_kx1, 2R_kx1, R_kx2, 2x4 or 4x2. Every facet is a rectangle.
F2. For a facet F of size w x h with w,h >= 3, exactly one facet of G_{n+1} inside the double of F has size at least (2w-2) x (2h-2).
HOW WE PROVED IT (attack this). A facet is followed by the array of its cells' tallies (P,R,XP,YP,YR,XYP mod 2). Strips of >= 3 columns or rows with period <= 2 are shortened, two lines at a time, to 8 or 9 lines. A "type" is the shortened array plus side lengths (a shortened side kept as 2^i+1 or 2^i+2). The claim is that children's types depend only on the parent's type, and that the computer closes at 260 types, the last new ones at level 10, with no shortened side over 10.
If only one side was shortened and the other is >= 3, the exponent itself is also part of the type. That is a REPAIR: an earlier referee found 8 one-sided types whose child map was ill-defined without it. Test the repaired version.
ATTACKS WANTED
1. Independent facet census by flood fill or union-find on drawn segments, as far as memory allows (beyond n=15 if you can, e.g. by streaming rows). Report any shape outside F1.
2. Test the lemma the proof rests on: take real facets and artificial tally arrays with long strips, lengthen them by 2, 4, 6 lines, and compare the children's types. Find two arrays of one type with different children.
3. Recompute the set of types from scratch with a different shortening rule (threshold 12 or 14). Any new shape, or any failure to close, is a break.
4. Test F2 on every facet up to your largest level.
```

## Thread 2 - Break the fate law

```text
THREAD 2 - BREAK THE FATE LAW

SETUP (self-contained; do not assume access to our files)
Fix b, m >= 2. The unit square is a grid of cells; column p is counted from the left, row q from the top. One LEVEL adds b-1 evenly spaced vertical rays in every gap, coming down from the top, then b-1 horizontal rays in every gap, coming in from the left. A ray's colour at any point is the sum mod m of the colours of the lines it has crossed so far, frame included. Old lines keep their colours. BLANK PAGE: one cell, frame colour 1. DOODLE: any colours in Z/m on the sides of a starting grid (left side v, top side h). A cell is a BUBBLE if every line drawn inside it at every later level has colour 0.
Running sums: P(p,q) = sum_{k<=q} h(p,k); R(p,q) = sum_{k<=p} v(k,q); X and Y are STRICT running sums over columns and rows. With T_e = R + (b-1)XP + eP, the child (bp+e, bq+f) has R' = T_e and P' = P + (b-1)Y T_e + f T_e. New verticals in a cell have colour P, new horizontals T_e. Conant's gasket is b = m = 2.

RULES OF ENGAGEMENT
Your job is to BREAK the claims below, not to confirm them. Write your own code from the definitions; first test it against direct drawing of segments at small levels. Use exact arithmetic. A counterexample must give b, m, the doodle, the cell's digit address, the level, and a direct-drawing check that does not use the running sums. If you cannot break a claim, say "not broken", state the exact range tested, and name the weakest logical step you could not verify. Keep measured, computer-exhaustive and proved apart. Included access only: no paid tools, outreach or uploads.

CLAIMS (b=2, pen with 2^j colours, j>=1, any doodle). Let C be a bubble for 2^j colours. There is D depending only on j so that every cell C' at least D levels inside C is one of: (a) contains no bubble for 2^(j+1) colours; (b) almost every point is in a bubble for 2^(j+1) colours but C' contains no bubble for 2^(j+2); (c) almost every point is in a bubble for 2^(j+2) colours. For j=1, (a) never occurs. Claimed smallest D for j = 1..8: 1,1,1,2,2,2,3,3. On the blank page D=0 for j=1,2.
Corollary: with 8 colours every white block of Conant's gasket is either in bubbles at almost every point or has no bubble; the first kind covers exactly 17/40 of the page. With z = X^2 Y^2 P, z even means white.
HOW WE PROVED IT (attack this). For j>=3: three levels inside C every sum X^a Y^c P, X^a Y^c R with a,c<=2 is divisible by 2^(j-2), shown by writing 4S as a combination, with odd denominators, of "P or T_0 at a descendant of C up to five levels down". The higher sums then become divisible by 2^(j-2) after boundedly many levels, reducing to j=2.
ATTACKS WANTED
1. Adversarial doodles: solve the linear equations mod 2^j for ALL states that are bubbles (module over Z/2^j, not random samples), then search their descendants for a cell of none of the three kinds, j = 3..10.
2. Verify or refute the divisibility step independently with Smith normal form over Z/2^k.
3. Recompute the minimal D for j = 1..10 and compare. Find a j where D exceeds any pattern you would predict.
4. Check the white-block corollary by direct drawing: find one connected white block of the 2-colour gasket with two different 8-colour fates.
5. Recompute 17/40 by a method that does not use the reversed random walk.
```

## Thread 3 - Break the general-(b,m) theorems at hostile parameters

```text
THREAD 3 - BREAK THE GENERAL-(B,M) THEOREMS AT HOSTILE PARAMETERS

SETUP (self-contained; do not assume access to our files)
Fix b, m >= 2. The unit square is a grid of cells; column p is counted from the left, row q from the top. One LEVEL adds b-1 evenly spaced vertical rays in every gap, coming down from the top, then b-1 horizontal rays in every gap, coming in from the left. A ray's colour at any point is the sum mod m of the colours of the lines it has crossed so far, frame included. Old lines keep their colours. BLANK PAGE: one cell, frame colour 1. DOODLE: any colours in Z/m on the sides of a starting grid (left side v, top side h). A cell is a BUBBLE if every line drawn inside it at every later level has colour 0.
Running sums: P(p,q) = sum_{k<=q} h(p,k); R(p,q) = sum_{k<=p} v(k,q); X and Y are STRICT running sums over columns and rows. With T_e = R + (b-1)XP + eP, the child (bp+e, bq+f) has R' = T_e and P' = P + (b-1)Y T_e + f T_e. New verticals in a cell have colour P, new horizontals T_e. Conant's gasket is b = m = 2.

RULES OF ENGAGEMENT
Your job is to BREAK the claims below, not to confirm them. Write your own code from the definitions; first test it against direct drawing of segments at small levels. Use exact arithmetic. A counterexample must give b, m, the doodle, the cell's digit address, the level, and a direct-drawing check that does not use the running sums. If you cannot break a claim, say "not broken", state the exact range tested, and name the weakest logical step you could not verify. Keep measured, computer-exhaustive and proved apart. Included access only: no paid tools, outreach or uploads.

CLAIMS
C1. Blank page: if some prime of m does not divide b, there are no bubbles. If every prime of m divides b, bubbles fill the page, EXCEPT when 8|m and b = 2 mod 4; there they never fill it.
C2. In the non-exceptional case above, one fixed digit address is a bubble in every cell of EVERY doodle.
C3. If m|b, b>=3 and b(b-1)/2 = 0 mod m, the descendant with digits (e,f) = (0,1),(2,1),(0,0) is a bubble in every cell of every doodle.
C4. Let l be prime, l not dividing b(b-1). U_k = span of the colours (mod l) of sides at depth <= k inside one original cell, as formal combinations of v, h, X^aY^cP, X^aY^cR treated as independent symbols. Then dim U_k = k^2+k+2 for all k.
C5. With unequal cuts (b1 parts across, b2 down): if a prime l|m does not divide b2(b2-1), a bubble forces the top edge above it to be 0 mod l; the same with b1 and the left edge.
ALSO UNSETTLED: in the exceptional case with 2^k colours, do bubbles exist for EVERY k? Find a k with none, or prove existence.
ATTACKS WANTED
1. Sweep hostile parameters by exact module computation: m with high prime powers (16, 27, 64, 81, 125), b sharing only some primes, b = 1 mod l, b = 0 mod l, large b, mixed m such as 72, 200, 432. Look especially for failures that start only at large exponent.
2. C4: compute dim U_k by Gaussian elimination from the definition, many (b,l), k as large as possible, without using any series or continued fraction.
3. Separately, on the actual blank page (not formal symbols): count the independent colour functions for k = 7 and beyond. A number below k^2+k+2 does not contradict C4 but settles an open question.
4. C1/C2: for each boundary case (4 exactly divides b or not; 4 exactly divides m) check the claimed address property over the whole module of states.
```
