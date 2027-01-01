# Red-team brief: are these two results right?

You are a hostile referee. Find an error, a gap, or a counterexample in the statements and proofs below. Do not summarize and do not praise. If you think a step fails, give the smallest explicit b, m, cell and level where it fails. If you find nothing, say which step you trust least and why. Part B has had AI reviews that found both statements correct; the finished text of the theorem's proof has not been reviewed.

## The object

Fix integers b >= 2 and m >= 2. A starting picture ("doodle") is a finite grid of cells, column p from the left and row q from the top, with arbitrary colours in Z/m on the cell sides: h(p,q) is the colour of the top side of cell (p,q), v(p,q) that of its left side. Colour 0 means blank. The blank page is one cell with v = h = 1 (the frame).

One level cuts every cell into b x b. First add b-1 vertical rays inside every column, then b-1 horizontal rays inside every row. Rays start at the top or left edge. A ray's colour at any moment is the sum mod m of the colours of all lines it has crossed so far, frame included. Old lines keep their colours, so a piece of the top edge has the same colour at every level. (b = m = 2 is Conant's gasket: each crossing toggles the pen.)

A cell is a BUBBLE if every line added inside it at every later level has colour 0.

## Notation

- P(p,q) = sum of h(p,k) for k <= q. R(p,q) = sum of v(k,q) for k <= p.
- X and Y are strict prefix sums: (XF)(p,q) = sum of F(l,q) for l < p; (YF)(p,q) = sum of F(p,k) for k < q.
- B = b-1, and T_e = R + B*XP + e*P for 0 <= e < b. So T_1 - T_0 = P.

One level gives, at the child (bp+e, bq+f):

    R' = T_e,     P' = P + B*Y(T_e) + f*T_e.

A new vertical in the cell has colour P. A new horizontal has colour T_e. So a cell is a bubble exactly when P = 0 and T_e = 0 for all e, in it and in all its descendants.

## Lemma 1 (part used here)

Let F be a function of the row at level n, s in {0,1}, and G(bk+f) = C(f,s)*F(k) at level n+1. Then

    (Y^j G)(bq+f0) = sum over i = 0..j of c_i * (Y^i F)(q),

with integers c_i depending only on b, j, s, f0; and c_j = b^j when s = 0. The same holds for X and columns.

Proof. For j = 0, c_0 = C(f0,s). For j >= 1, (Y^j G)(y) = sum over x < y of C(y-x-1, j-1) G(x). The part from block q itself is a multiple of F(q). A block k < q at distance d = q-k >= 1 contributes g(d)F(k), where g(d) = sum over f < b of C(f,s) C(bd+f0-f-1, j-1). The upper argument is >= 0, so g is a polynomial in d of degree at most j-1. By Newton's formula it equals the sum of c_i C(d-1, i-1), i = 1..j, with c_i the (i-1)st difference of g at d = 1, an integer. For s = 0 the leading coefficient of g is b * b^(j-1)/(j-1)!, so c_j = b^j.

# Part A (one AI review so far, no error found)

**Theorem 2.** Suppose a prime L divides m but not b. Then a blank page never produces a bubble. If also L does not divide b-1, then in any doodle a cell is never a bubble if the piece of the top edge directly above it is nonzero mod L.

Proof. Work mod L.

Case L | b-1. Then R' = R + eP and P' = P + fR'. This map is invertible and (P,R) = (1,1) at the start, so (P,R) is never (0,0), and some new line in every cell is visible.

Case L does not divide b(b-1). Suppose cell C of level n0 is a bubble. Claim: for every j, Y^i P = 0 and Y^i T_e = 0 on C for all i <= j, all e, at every level n >= n0. For j = 0 this is the definition of a bubble. Given j, the claim at level n+1 says Y^j P' = 0 on C. Expand P' = (P + B*Y T_e) + f*T_e with Lemma 1. Every term is some Y^i P or Y^i T_e with i <= j at level n, hence 0, except B*b^j * Y^(j+1) T_e. Since B*b^j is invertible, Y^(j+1) T_e = 0 for all e. Subtract e = 0 from e = 1 to get Y^(j+1) P = 0.

At level n0 and C = (p,q): if q = 0 then h(p,0) = P(p,0) = 0. If q >= 1, take j = q: 0 = (Y^q P)(p,q) = P(p,0) = h(p,0). Both contradict the colour of the top edge. QED

**Corollary 3.** For L not dividing b(b-1), a cell in row q whose top edge piece is nonzero mod L has a line drawn inside it within the next q+1 levels, and this is best possible for every q.

Proof. If nothing is drawn for N levels, the induction runs up to j = N-1 at level n0, so N <= q. For sharpness take one column with v = 0 and P(k) = (-1)^k C(q-1,k), and the cell in row q.

# Part B (attack Theorem 7 first)

**Lemma 6.** Let b-1 be invertible mod M. If a cell of any doodle is a bubble mod M, then b^2 X^2Y^2P = 0 mod M at all cells at least two levels inside it.

Proof. Call a sum null if it vanishes mod M on all cells deep enough inside the bubble. If F is null, so is what you get by writing F at child (e,f) in terms of the parent, for all e, f. With c = b(b-1)/2 and c' = C(e,2), Lemma 1 gives X(F) -> bXF + eF, X(eF) -> cXF + c'F, Y^2(F) -> b^2 Y^2F + c_1 YF + c_0 F, and the same for Y and f. "==" means equal up to integer multiples of sums already known to be null. X and Y commute, and P = T_1 - T_0. The rule holds on the whole page, so sums over outside columns do no harm.

1. P, T_e are null. R' = T_e, so R is null, then XP (from T_0 = R + B XP).
2. P' == B Y T_e, so YT_e and YP are null. YR' = bYT_e + fT_e, so YR is null, then XYP (from YT_0 = YR + B XYP).
3. XP' == Bb XYT_0 + f b XT_0 for all f, so bXT_0 and bXYT_0 are null. XR' == bXT_0 and XYR' == b^2 XYT_0 + f b XT_0, so XR and XYR are null.
4. YP' == Bb Y^2T_e, so bY^2T_e and bY^2P are null. Y^2R' == b^2 Y^2T_e, so Y^2R is null. bY^2T_0 = bY^2R + Bb XY^2P, so bXY^2P is null.
5. XYP' == Bb^2 XY^2T_0, so b^2 XY^2T_0 is null.
6. XY^2R' == b^3 XY^2T_0, so XY^2R is null. b^2 XY^2T_0 = b^2 XY^2R + Bb^2 X^2Y^2P, so b^2 X^2Y^2P is null. QED

**Theorem 7.** Let b = 2 mod 4, m = 2^k, k >= 3, z = X^2Y^2P. For any doodle, almost every point x of the page either lies in a bubble, and then z = 0 mod 2^(k-2) at all small cells around x, or lies in a cell that contains no bubble at any scale, and then z = 2^i mod 2^(i+1) at all small cells around x for some i < k-2.

Proof. Known facts for b = 2 mod 4. (a) Mod 2, the sums X^iY^jP, X^iY^jR with i, j <= 2 at a cell determine those at its children, and higher ones at the children depend only on lower ones at the cell. (b) Mod 2, z' = z + (other sums with i, j <= 2), and z enters none of the others. (c) A fixed finite address makes all the others even, from any state. (d) For m = 4 a fixed finite address is a bubble in every cell. (e) For m = 2^k the sums with i, j <= k+1 at a cell determine those at its children mod 2^k, so they form a closed system. (Those with i, j <= 2 alone do not, once k >= 4.) Call a cell settled if all sums with i, j <= 2 other than z are even; by (c) almost every x reaches a settled cell, and descendants of settled cells are settled with the same parity of z. If z is odd, b^2 z = 4 mod 8, so by Lemma 6 there is no bubble inside. If z is even, then by (a) the higher sums become even too, order by order, where order means max(i,j), within k-1 levels. So all sums with i,j <= k+1 equal 2s. (The wait is needed: for m = 16, one column with R = 0 and P = (1,14,1,0) has all sums with i,j <= 2 zero at the last cell, but Y^3P = 1.) Then s evolves by the same rule mod 2^(k-1) and z = 2 z(s). Repeat; (c) and (d) hold for arbitrary vectors of sums, not only those of pictures, and the digits still to come are independent of the past, so almost every x survives each round. If z(s) is odd in round i < k-2, the original b^2 z is 2^(i+2) times an odd number, not 0 mod 2^k, so Lemma 6 for the original picture excludes bubbles. Otherwise after k-2 rounds the sums are 2^(k-2) t with t evolving mod 4, and (d) applies. QED

**Proposition 9.** For b = 2 and every r, as the level grows the distribution of z mod 2^r at a random cell converges, and the limit is unchanged when z is multiplied by an odd number. (Proof in the note.)

**Consequence.** Let U be the walk u -> u M_d on row vectors mod 2, where M_d is the matrix of the rule for a uniformly random digit d and u starts at the coordinate z. For b = 2 it has 54 states, 48 of them recurrent, and its stationary law gives z even with probability 17/40. So from a blank page with b = 2, m = 8, bubbles cover 17/40 of the page. The same walk mod 4 and mod 8 gives 0.213879 (m = 16) and 0.106913 (m = 32); for m = 8 and b = 6, 10, 14 it gives 0.516445, 0.519686, 0.520610.

## Questions

1. In Theorem 7, is s really a legitimate state of the rule mod 2^(k-1), including the sums of order above 2? Can the wait fail?
2. Does "almost every point" hold at every round, with the same address in (c)?
3. Is reversing the order of the digits legitimate in the Consequence, and does the limit it computes equal the area of the bubbles?
4. Does the share for b = 2, m = 2^k tend to 0 as k grows? It roughly halves each time. This is open.
5. Is there a known theorem that gives any of this at once?
