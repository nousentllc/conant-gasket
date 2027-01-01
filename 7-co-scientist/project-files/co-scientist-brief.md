# Red-team brief: is this theorem right?

You are a hostile referee. Find an error, a gap, or a counterexample in the statement and proof below. Do not summarize and do not praise. If you think a step fails, give the smallest explicit b, m, p, cell and level where it fails. If you find nothing, say which step you trust least and why.

## The object

Fix integers b >= 2 and m >= 2. At level n the unit square is cut into b^n x b^n cells, column p from the left and row q from the top. h(p,q) in Z/m is the colour of the top side of cell (p,q), and v(p,q) the colour of its left side. Colour 0 means blank. At level 0 there is one cell, and v = h = 1 (the frame).

To pass from level n to n+1, first add b-1 vertical rays inside every column, then b-1 horizontal rays inside every row. Rays start at the top or left edge. A ray's colour at any moment is the sum mod m of the colours of all lines it has crossed so far, frame included. Old lines keep their colours. (b = m = 2 is Conant's gasket: each crossing toggles the pen.)

A cell is a BUBBLE if every line added inside it at every later level has colour 0.

## Notation

- P(p,q) = sum of h(p,k) for k <= q. R(p,q) = sum of v(k,q) for k <= p.
- X and Y are strict prefix sums: (XF)(p,q) = sum of F(l,q) for l < p; (YF)(p,q) = sum of F(p,k) for k < q.
- B = b-1, and T_e = R + B*XP + e*P for 0 <= e < b.

One level gives, at the child (bp+e, bq+f):

    R' = T_e,     P' = P + B*Y(T_e) + f*T_e.

A new vertical in the cell has colour P. A new horizontal has colour T_e. So a cell is a bubble exactly when P = 0 and T_e = 0 for all e, in it and in all its descendants.

## Lemma (part used here)

Let F be a function of the row at level n, s in {0,1}, and G(bk+f) = C(f,s)*F(k) at level n+1. For j >= 1,

    (Y^j G)(bq+f0) = sum over i = 0..j of c_i * (Y^i F)(q),

with integers c_i depending only on b, j, s, f0; and c_j = b^j when s = 0.

Proof. (Y^j G)(y) = sum over x < y of C(y-x-1, j-1) G(x). The part from block q itself is a multiple of F(q). A block k < q at distance d = q-k contributes g(d)F(k), where g(d) = sum over f < b of C(f,s) C(bd+f0-f-1, j-1). This is a polynomial in d of degree at most j-1. Expand it in the basis C(d-1, i-1), i = 1..j. For s = 0 its leading coefficient is b * b^(j-1)/(j-1)!, so c_j = b^j.

## Theorem

Suppose a prime L divides m but not b. Then a blank page (one framed cell) never produces a bubble. If also L does not divide b-1, then no starting picture does, provided every piece of its top edge has colour nonzero mod L.

Proof. Work mod L.

Case L | b-1. Then R' = R + eP and P' = P + fR'. This map is invertible and (P,R) = (1,1) at the start, so (P,R) is never (0,0). If P is nonzero the new verticals are visible. If P = 0 the new horizontals have colour R, which is nonzero.

Case L does not divide b(b-1). Suppose cell C of level n0 is a bubble. Claim: for every j, Y^i P = 0 and Y^i T_e = 0 on C for all i <= j, all e, at every level n >= n0. For j = 0 this is the definition of a bubble. Given j, the claim at level n+1 says Y^j P' = 0 on C. Expand P' = (P + B*Y T_e) + f*T_e with the Lemma. Every term is some Y^i P or Y^i T_e with i <= j, hence 0, except B*b^j * Y^(j+1) T_e. Since B*b^j is invertible, Y^(j+1) T_e = 0 for all e. Subtract e = 0 from e = 1 to get Y^(j+1) P = 0.

At level n0 and C = (p,q) we now have, for j = 1..q, 0 = sum over k < q of C(q-k-1, j-1) P(p,k). This system is triangular with 1 on the diagonal, so P(p,k) = 0 for all k < q, and P(p,q) = 0 too. Hence h(p,0) = P(p,0) = 0, contradicting the colour of the top edge. QED

## Questions

1. Is the recurrence for P' right, including the last partial block and the order in which verticals and horizontals are added?
2. Is the claim legitimately available at level n+1 for every cell of C when the induction step uses it at level n? Is there any circularity?
3. Does the Lemma apply to Y(T_e), which is a prefix sum along the rows of level n, and is the e-dependence handled correctly?
4. Is anything special about q = 0, or about cells touching the left edge?
5. Is there a known theorem that gives this at once, for example about automatic sequences, linear cellular automata over finite fields, or iterated prefix sums mod p?

## Second problem

For b = 2, m = 8, an exhaustive computation says that bubbles cover exactly 17/40 of the page. Cell fates are decided by the parity of X^2 Y^2 P once all other prefix sums of order at most 2 are even. For m = 16 the share is about 0.2138787. Explain 17/40, or find the shares for m = 2^k.

## Already checked by computer

For (b,m) = (2,3), (2,5), (2,7), (2,6), (3,5), (3,7), (3,10), (5,3), framed random starting pictures leave no cell uncrossed that is more than 3 levels old. The Lemma's coefficients were checked for b <= 12 and j <= 8. Treat this as evidence only.
