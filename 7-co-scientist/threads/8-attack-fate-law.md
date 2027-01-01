

THREAD 2 - BREAK THE FATE LAW
SETUP (self-contained)Fix b, m >= 2. The unit square is a grid of cells; column p is counted from the left, row q from the top. One LEVEL adds b-1 evenly spaced vertical rays in every gap, coming down from the top, then b-1 horizontal rays in every gap, coming in from the left. A ray's colour at any point is the sum mod m of the colours of the lines it has crossed so far, frame included. Old lines keep their colours. BLANK PAGE: one cell, frame colour 1. DOODLE: any colours in Z/m on the sides of a starting grid (left side v, top side h). A cell is a BUBBLE if every line drawn inside it at every later level has colour 0.Running sums: P(p,q) = sum_{k<=q} h(p,k); R(p,q) = sum_{k<=p} v(k,q); X and Y are STRICT running sums over columns and rows. With T_e = R + (b-1)XP + eP, the child (bp+e, bq+f) has R' = T_e and P' = P + (b-1)Y T_e + f T_e. New verticals in a cell have colour P, new horizontals T_e. Conant's gasket is b = m = 2.
RULES OF ENGAGEMENTYour job is to BREAK the claims below, not to confirm them. Write your own code from the definitions; first test it against direct drawing of segments at small levels. Use exact arithmetic. A counterexample must give b, m, the doodle, the cell's digit address, the level, and a direct-drawing check that does not use the running sums. If you cannot break a claim, say "not broken", state the exact range tested, and name the weakest logical step you could not verify. Keep measured, computer-exhaustive and proved apart. Included access only: no paid tools, outreach or uploads.
CLAIMS (b=2, pen with 2^j colours, j>=1, any doodle). Let C be a bubble for 2^j colours. There is D depending only on j so that every cell C' at least D levels inside C is one of: (a) contains no bubble for 2^(j+1) colours; (b) almost every point is in a bubble for 2^(j+1) colours but C' contains no bubble for 2^(j+2); (c) almost every point is in a bubble for 2^(j+2) colours. For j=1, (a) never occurs. Claimed smallest D for j = 1..8: 1,1,1,2,2,2,3,3. On the blank page D=0 for j=1,2.Corollary: with 8 colours every white block of Conant's gasket is either in bubbles at almost every point or has no bubble; the first kind covers exactly 17/40 of the page. With z = X^2 Y^2 P, z even means white.HOW WE PROVED IT (attack this). For j>=3: three levels inside C every sum X^a Y^c P, X^a Y^c R with a,c<=2 is divisible by 2^(j-2), shown by writing 4S as a combination, with odd denominators, of "P or T_0 at a descendant of C up to five levels down". The higher sums then become divisible by 2^(j-2) after boundedly many levels, reducing to j=2.ATTACKS WANTED1. Adversarial doodles: solve the linear equations mod 2^j for ALL states that are bubbles (as a module over Z/2^j, not random samples), then search their descendants for a cell of none of the three kinds, j = 3..10.2. Verify or refute the divisibility step independently with Smith normal form over Z/2^k.3. Recompute the minimal D for j = 1..10 and compare. Find a j where D breaks any pattern you would predict.4. Check the white-block corollary by direct drawing: find one connected white block of the 2-colour gasket with two different 8-colour fates.5. Recompute 17/40 by a method that does not use the reversed random walk.

4:09AM, 12/31/26

Worked for 14 minutes 15 seconds

Checking existing project context and implementing direct segment drawing alongside the running-sum transition equations for the Conant gasket modulo $2^j$.

Worked for 1 minute 3 seconds

Listed directory: ~/workspace

Tool Input:

```
list_dir(DirectoryPath="~/workspace")
```

Tool Output:

```
.gemini/
.literature_imports/
.mqueue
.reactivedb
.scratch/
.search
.sqlite
.vmstorage_provenance
co-scientist-brief.md
conant-gasket-package/
conant-gasket-package.zip
conant_gasket_lit_review/
conant_gasket_viz/
cosci/
lean-for-cosci/
logs/
uploads/
```

Ran mkdir

Command Line Input:

```
$ mkdir -p ~/workspace/.scratch/eda74ed1-e710-4576-8c19-eabe6ee42572
```

Command Line Output:

```
(no output)
```

Implementing direct segment drawing, the running-sum recurrence, and exact integer operator transformations for $(X^a Y^c P, X^a Y^c R)$, then cross-checking all three on random doodles and the blank page.

Worked for 44 seconds

Wrote core_verify.py+322−0

File content:

+Added: """

+Added: Independent implementation from the raw definitions of the Conant gasket / doodle dynamics:

+Added: 1. Direct segment drawing (no running sums used).

+Added: 2. Running-sum grid recurrence (P, R, X, Y).

+Added: 3. Exact symbolic linear operator on basis {X^a Y^c P, X^a Y^c R} over Z.

+Added: """

+Added: import random

+Added: from collections import defaultdict

+Added:

+Added: def direct_draw_step(v, h, b, m):

+Added:     """

+Added:     Given grid of W columns (p=0..W-1) and H rows (q=0..H-1):

+Added:       v[p][q] = colour of left vertical edge of cell (p, q) in Z/m

+Added:       h[p][q] = colour of top horizontal edge of cell (p, q) in Z/m

+Added:     Performs ONE LEVEL of direct drawing:

+Added:       1) Adds b-1 evenly spaced vertical rays in every column gap, coming down from top.

+Added:          Each ray's colour inside cell (p, q) is sum mod m of horizontal lines crossed so far (frame included).

+Added:       2) Adds b-1 evenly spaced horizontal rays in every row gap, coming in from left.

+Added:          Each ray's colour inside subcell (bp+e, q) is sum mod m of vertical lines crossed so far (frame included).

+Added:     Returns new (v_new, h_new) on grid (b*W) x (b*H), plus lists of drawn interior colours per cell (p, q):

+Added:       drawn_vert[p][q] = list of b-1 vertical segment colours drawn inside cell (p, q)

+Added:       drawn_horiz[p][q] = list of b-1 rows x b subcolumns of horizontal segment colours drawn inside cell (p, q)

+Added:     """

+Added:     W = len(v)

+Added:     H = len(v[0])

+Added:     # Step 1: vertical rays coming down from top in each column p

+Added:     # After step 1, grid has b*W columns and H rows of vertical edges v_mid[p'][q]

+Added:     v_mid = [[0] * H for _ in range(b * W)]

+Added:     drawn_vert = [[None] * H for _ in range(W)]

+Added:     for p in range(W):

+Added:         # Rays start at top above frame; crossing h[p][0] enters row 0, etc.

+Added:         running_h = 0

+Added:         for q in range(H):

+Added:             running_h = (running_h + h[p][q]) % m

+Added:             v_mid[b * p][q] = v[p][q] % m

+Added:             for e in range(1, b):

+Added:                 v_mid[b * p + e][q] = running_h

+Added:             drawn_vert[p][q] = [running_h] * (b - 1)

+Added:

+Added:     # Step 2: horizontal rays coming in from left in each row q

+Added:     # Each old row q splits into b sub-rows b*q + f (f=0..b-1).

+Added:     # Vertical edges in sub-row b*q+f keep their colours from v_mid[:][q].

+Added:     v_new = [[0] * (b * H) for _ in range(b * W)]

+Added:     h_new = [[0] * (b * H) for _ in range(b * W)]

+Added:     drawn_horiz = [[None] * H for _ in range(W)]

+Added:

+Added:     for q in range(H):

+Added:         # Copy vertical edges to all b sub-rows

+Added:         for p_sub in range(b * W):

+Added:             col_v = v_mid[p_sub][q]

+Added:             for f in range(b):

+Added:                 v_new[p_sub][b * q + f] = col_v

+Added:         # Old horizontal edges sit at sub-row b*q + 0

+Added:         for p in range(W):

+Added:             for e in range(b):

+Added:                 h_new[b * p + e][b * q] = h[p][q] % m

+Added:         # Draw b-1 horizontal rays from left to right across row q

+Added:         running_v = 0

+Added:         horiz_in_row = [0] * (b * W)

+Added:         for p_sub in range(b * W):

+Added:             running_v = (running_v + v_mid[p_sub][q]) % m

+Added:             horiz_in_row[p_sub] = running_v

+Added:             for f in range(1, b):

+Added:                 h_new[b * p_sub // b][b * q + f] = running_v  # wait: p_sub directly!

+Added:         # Fix indexing cleanly:

+Added:         for p_sub in range(b * W):

+Added:             for f in range(1, b):

+Added:                 h_new[p_sub][b * q + f] = horiz_in_row[p_sub]

+Added:         for p in range(W):

+Added:             drawn_horiz[p][q] = [horiz_in_row[b * p + e] for e in range(b)]

+Added:

+Added:     return v_new, h_new, drawn_vert, drawn_horiz

+Added:

+Added:

+Added: def running_sums_from_vh(v, h, m):

+Added:     W = len(v)

+Added:     H = len(v[0])

+Added:     P = [[0] * H for _ in range(W)]

+Added:     R = [[0] * H for _ in range(W)]

+Added:     for p in range(W):

+Added:         s = 0

+Added:         for q in range(H):

+Added:             s = (s + h[p][q]) % m

+Added:             P[p][q] = s

+Added:     for q in range(H):

+Added:         s = 0

+Added:         for p in range(W):

+Added:             s = (s + v[p][q]) % m

+Added:             R[p][q] = s

+Added:     return P, R

+Added:

+Added:

+Added: def apply_X(F, m):

+Added:     W = len(F)

+Added:     H = len(F[0])

+Added:     XF = [[0] * H for _ in range(W)]

+Added:     for q in range(H):

+Added:         s = 0

+Added:         for p in range(W):

+Added:             XF[p][q] = s

+Added:             s = (s + F[p][q]) % m

+Added:     return XF

+Added:

+Added:

+Added: def apply_Y(F, m):

+Added:     W = len(F)

+Added:     H = len(F[0])

+Added:     YF = [[0] * H for _ in range(W)]

+Added:     for p in range(W):

+Added:         s = 0

+Added:         for q in range(H):

+Added:             YF[p][q] = s

+Added:             s = (s + F[p][q]) % m

+Added:     return YF

+Added:

+Added:

+Added: def running_sum_step(P, R, b, m):

+Added:     W = len(P)

+Added:     H = len(P[0])

+Added:     XP = apply_X(P, m)

+Added:     T = []

+Added:     for e in range(b):

+Added:         Te = [[(R[p][q] + (b - 1) * XP[p][q] + e * P[p][q]) % m for q in range(H)] for p in range(W)]

+Added:         T.append(Te)

+Added:     YT = [apply_Y(T[e], m) for e in range(b)]

+Added:

+Added:     P_new = [[0] * (b * H) for _ in range(b * W)]

+Added:     R_new = [[0] * (b * H) for _ in range(b * W)]

+Added:     for p in range(W):

+Added:         for q in range(H):

+Added:             for e in range(b):

+Added:                 for f in range(b):

+Added:                     R_new[b * p + e][b * q + f] = T[e][p][q]

+Added:                     P_new[b * p + e][b * q + f] = (P[p][q] + (b - 1) * YT[e][p][q] + f * T[e][p][q]) % m

+Added:     return P_new, R_new, T

+Added:

+Added:

+Added: # --- Exact symbolic operator algebra for b=2 over Z ---

+Added: # A grid expression at level L is a dict mapping (kind, a, c) -> int coeff

+Added: # where kind in ('P', 'R') represents X^a Y^c P or X^a Y^c R.

+Added: # A child-level expression at (2p+e, 2q+f) has 4 components:

+Added: #   expr(e, f) = c00 + e*c10 + f*c01 + e*f*c11

+Added: # where each c_{ij} is a dict {(kind, a, c): int}.

+Added:

+Added: def expr_add(d1, d2, scale=1):

+Added:     out = dict(d1)

+Added:     for k, v in d2.items():

+Added:         nv = out.get(k, 0) + scale * v

+Added:         if nv:

+Added:             out[k] = nv

+Added:         elif k in out:

+Added:             del out[k]

+Added:     return out

+Added:

+Added: def expr_shift_X(d):

+Added:     return {(kind, a + 1, c): v for (kind, a, c), v in d.items()}

+Added:

+Added: def expr_shift_Y(d):

+Added:     return {(kind, a, c + 1): v for (kind, a, c), v in d.items()}

+Added:

+Added: def apply_X_prime(comp):

+Added:     """

+Added:     comp is a 4-tuple (c00, c10, c01, c11) representing c00 + e*c10 + f*c01 + e*f*c11.

+Added:     For fixed f, G(2p+e) = A + e*B where A = c00 + f*c01, B = c10 + f*c11.

+Added:     (X' G)(2p+e) = X(2A + B) + e*A.

+Added:     """

+Added:     c00, c10, c01, c11 = comp

+Added:     new_c00 = expr_shift_X(expr_add(expr_add({}, c00, 2), c10, 1))

+Added:     new_c10 = dict(c00)

+Added:     new_c01 = expr_shift_X(expr_add(expr_add({}, c01, 2), c11, 1))

+Added:     new_c11 = dict(c01)

+Added:     return (new_c00, new_c10, new_c01, new_c11)

+Added:

+Added: def apply_Y_prime(comp):

+Added:     """

+Added:     For fixed e, G(2q+f) = A + f*B where A = c00 + e*c10, B = c01 + e*c11.

+Added:     (Y' G)(2q+f) = Y(2A + B) + f*A.

+Added:     """

+Added:     c00, c10, c01, c11 = comp

+Added:     new_c00 = expr_shift_Y(expr_add(expr_add({}, c00, 2), c01, 1))

+Added:     new_c01 = dict(c00)

+Added:     new_c10 = expr_shift_Y(expr_add(expr_add({}, c10, 2), c11, 1))

+Added:     new_c11 = dict(c10)

+Added:     return (new_c00, new_c10, new_c01, new_c11)

+Added:

+Added: def child_basis_exprs_b2():

+Added:     """

+Added:     Returns exact symbolic expressions for R' and P' at (2p+e, 2q+f) for b=2:

+Added:       R'(2p+e, 2q+f) = (R + XP) + e*P

+Added:       P'(2p+e, 2q+f) = (P + YR + YXP) + e*(YP) + f*(R + XP) + e*f*(P)

+Added:     """

+Added:     R_comp = (

+Added:         {('R', 0, 0): 1, ('P', 1, 0): 1},  # c00

+Added:         {('P', 0, 0): 1},                  # c10 (e)

+Added:         {},                                # c01 (f)

+Added:         {}                                 # c11 (ef)

+Added:     )

+Added:     P_comp = (

+Added:         {('P', 0, 0): 1, ('R', 0, 1): 1, ('P', 1, 1): 1},  # c00

+Added:         {('P', 0, 1): 1},                                  # c10 (e)

+Added:         {('R', 0, 0): 1, ('P', 1, 0): 1},                  # c01 (f)

+Added:         {('P', 0, 0): 1}                                   # c11 (ef)

+Added:     )

+Added:     return P_comp, R_comp

+Added:

+Added: def eval_comp(comp, e, f):

+Added:     c00, c10, c01, c11 = comp

+Added:     out = dict(c00)

+Added:     if e:

+Added:         out = expr_add(out, c10, 1)

+Added:     if f:

+Added:         out = expr_add(out, c01, 1)

+Added:     if e and f:

+Added:         out = expr_add(out, c11, 1)

+Added:     return out

+Added:

+Added: def compute_child_state_map_b2(max_a, max_c):

+Added:     """

+Added:     Computes exact integer expressions for (X'^a Y'^c P') and (X'^a Y'^c R')

+Added:     at child (2p+e, 2q+f) for 0 <= a <= max_a, 0 <= c <= max_c.

+Added:     Returns dict: (kind, a, c) -> comp (4-tuple of dicts).

+Added:     """

+Added:     P_comp, R_comp = child_basis_exprs_b2()

+Added:     res = {}

+Added:     for kind, base in [('P', P_comp), ('R', R_comp)]:

+Added:         cur_a = base

+Added:         for a in range(max_a + 1):

+Added:             cur_ac = cur_a

+Added:             for c in range(max_c + 1):

+Added:                 res[(kind, a, c)] = cur_ac

+Added:                 if c < max_c:

+Added:                     cur_ac = apply_Y_prime(cur_ac)

+Added:             if a < max_a:

+Added:                 cur_a = apply_X_prime(cur_a)

+Added:     return res

+Added:

+Added:

+Added: def test_consistency():

+Added:     rng = random.Random(42)

+Added:     # Test 1: direct drawing vs running sum recurrence for various (b, m)

+Added:     for b, m in [(2, 2), (2, 4), (2, 8), (2, 16), (3, 6), (3, 9)]:

+Added:         W, H = 3, 4

+Added:         v = [[rng.randrange(m) for _ in range(H)] for _ in range(W)]

+Added:         h = [[rng.randrange(m) for _ in range(H)] for _ in range(W)]

+Added:         P, R = running_sums_from_vh(v, h, m)

+Added:         for lvl in range(3):

+Added:             v, h, dv, dh = direct_draw_step(v, h, b, m)

+Added:             P_next, R_next, T = running_sum_step(P, R, b, m)

+Added:             # Check drawn lines match P and T

+Added:             for p in range(len(P)):

+Added:                 for q in range(len(P[0])):

+Added:                     assert all(x == P[p][q] for x in dv[p][q]), f"Vert mismatch b={b} m={m} lvl={lvl}"

+Added:                     for e in range(b):

+Added:                         assert dh[p][q][e] == T[e][p][q], f"Horiz mismatch b={b} m={m} lvl={lvl}"

+Added:             # Check new running sums match direct drawing's v, h

+Added:             P_dir, R_dir = running_sums_from_vh(v, h, m)

+Added:             assert P_dir == P_next, f"P mismatch b={b} m={m} lvl={lvl}"

+Added:             assert R_dir == R_next, f"R mismatch b={b} m={m} lvl={lvl}"

+Added:             P, R = P_next, R_next

+Added:     print("PASS Test 1: Direct drawing == running-sum recurrence across all (b, m) and 3 levels.")

+Added:

+Added:     # Test 2: Exact symbolic operator algebra for b=2 vs direct drawing

+Added:     m = 32

+Added:     W, H = 5, 5

+Added:     v = [[rng.randrange(m) for _ in range(H)] for _ in range(W)]

+Added:     h = [[rng.randrange(m) for _ in range(H)] for _ in range(W)]

+Added:     P, R = running_sums_from_vh(v, h, m)

+Added:     # Precompute all X^a Y^c P and X^a Y^c R on original grid

+Added:     max_ac = 5

+Added:     grid_ops = {}

+Added:     for kind, base in [('P', P), ('R', R)]:

+Added:         cur_a = base

+Added:         for a in range(max_ac + 1):

+Added:             cur_ac = cur_a

+Added:             for c in range(max_ac + 1):

+Added:                 grid_ops[(kind, a, c)] = cur_ac

+Added:                 if c < max_ac:

+Added:                     cur_ac = apply_Y(cur_ac, m)

+Added:             if a < max_ac:

+Added:                 cur_a = apply_X(cur_a, m)

+Added:

+Added:     # Step 1 via direct drawing

+Added:     v1, h1, _, _ = direct_draw_step(v, h, 2, m)

+Added:     P1, R1 = running_sums_from_vh(v1, h1, m)

+Added:     grid_ops1 = {}

+Added:     for kind, base in [('P', P1), ('R', R1)]:

+Added:         cur_a = base

+Added:         for a in range(4):

+Added:             cur_ac = cur_a

+Added:             for c in range(4):

+Added:                 grid_ops1[(kind, a, c)] = cur_ac

+Added:                 if c < 3:

+Added:                     cur_ac = apply_Y(cur_ac, m)

+Added:             if a < 3:

+Added:                 cur_a = apply_X(cur_a, m)

+Added:

+Added:     sym_map = compute_child_state_map_b2(3, 3)

+Added:     for kind in ('P', 'R'):

+Added:         for a in range(4):

+Added:             for c in range(4):

+Added:                 comp = sym_map[(kind, a, c)]

+Added:                 for p in range(W):

+Added:                     for q in range(H):

+Added:                         for e in (0, 1):

+Added:                             for f in (0, 1):

+Added:                                 expr = eval_comp(comp, e, f)

+Added:                                 val_sym = sum(coeff * grid_ops[k][p][q] for k, coeff in expr.items()) % m

+Added:                                 val_dir = grid_ops1[(kind, a, c)][2 * p + e][2 * q + f]

+Added:                                 assert val_sym == val_dir, f"Sym mismatch {(kind,a,c)} at ({p},{q},{e},{f}): {val_sym} vs {val_dir}"

+Added:     print("PASS Test 2: Exact symbolic operator algebra == direct drawing for all (a, c) <= 3 mod 32.")

+Added:

+Added:     # Test 3: Check blank page at b=2, m=2 and m=4 and m=8

+Added:     for j in (1, 2, 3):

+Added:         m = 2 ** j

+Added:         v = [[1]]

+Added:         h = [[1]]

+Added:         for lvl in range(3):

+Added:             v, h, dv, dh = direct_draw_step(v, h, 2, m)

+Added:         print(f"Blank page b=2, m={m}: level-3 grid size {len(v)}x{len(v[0])} drawn cleanly.")

+Added:

+Added: if __name__ == "__main__":

+Added:     test_consistency()

Ran core_verify.py

Command Line Input:

```
$ python3 -u ~/workspace/.scratch/eda74ed1-e710-4576-8c19-eabe6ee42572/core_verify.py
```

Command Line Output:

```
PASS Test 1: Direct drawing == running-sum recurrence across all (b, m) and 3 levels.
PASS Test 2: Exact symbolic operator algebra == direct drawing for all (a, c) <= 3 mod 32.
Blank page b=2, m=2: level-3 grid size 8x8 drawn cleanly.
Blank page b=2, m=4: level-3 grid size 8x8 drawn cleanly.
Blank page b=2, m=8: level-3 grid size 8x8 drawn cleanly.
```

Computing the exact integer transition matrices on the $(X^a Y^c P, X^a Y^c R)$ basis and analyzing the 2-adic valuations of all coefficients across depths to determine the exact finite-dimensional state space modulo $2^j$.

Worked for 22 seconds

Ran Python script

Command Line Input:

```
$ python3 <<'PY'
import sys
sys.path.insert(0, "~/workspace/.scratch/eda74ed1-e710-4576-8c19-eabe6ee42572")
from core_verify import compute_child_state_map_b2, eval_comp

def v2(n):
    if n == 0:
        return 999
    c = 0
    while n % 2 == 0:
        n //= 2
        c += 1
    return c

# Let's check for each (kind, a, c) up to a,c <= 6, what is the minimum v2 of every term (kind0, a0, c0)
# appearing in child (e, f) for e, f in {0, 1}.
# More importantly, let's assign a weight w(kind, a, c) and check if the transition matrix is strictly
# weight-increasing in v2 or closed under some finite truncation mod 2^j!

MAX_AC = 6
sym = compute_child_state_map_b2(MAX_AC, MAX_AC)

# Let's inspect the exact expressions for (P, a, c) and (R, a, c) for small a, c
for kind in ('P', 'R'):
    for a in range(4):
        for c in range(4):
            comp = sym[(kind, a, c)]
            # Find min v2 for each source term across all (e, f)
            terms_min_v2 = {}
            for e in (0, 1):
                for f in (0, 1):
                    expr = eval_comp(comp, e, f)
                    for k, coeff in expr.items():
                        val = v2(coeff)
                        if k not in terms_min_v2 or val < terms_min_v2[k]:
                            terms_min_v2[k] = val
            # Print terms with a0 > a or c0 > c, or high (a0, c0)
            if a <= 2 and c <= 2:
                odd_terms = sorted([k for k, val in terms_min_v2.items() if val == 0])
                v1_terms = sorted([k for k, val in terms_min_v2.items() if val == 1])
                v2_terms = sorted([k for k, val in terms_min_v2.items() if val >= 2])
                print(f"{kind}({a},{c}) -> odd:{odd_terms} | v2=1:{v1_terms} | v2>=2:{v2_terms}")
PY
```

Command Line Output:

```
P(0,0) -> odd:[('P', 0, 0), ('P', 0, 1), ('P', 1, 0), ('P', 1, 1), ('R', 0, 0), ('R', 0, 1)] | v2=1:[] | v2>=2:[]
P(0,1) -> odd:[('P', 0, 0), ('P', 0, 1), ('P', 1, 1), ('R', 0, 1)] | v2=1:[('P', 0, 2), ('P', 1, 2), ('R', 0, 2)] | v2>=2:[]
P(0,2) -> odd:[('P', 0, 1), ('P', 0, 2), ('P', 1, 1), ('P', 1, 2), ('R', 0, 1), ('R', 0, 2)] | v2=1:[] | v2>=2:[('P', 0, 3), ('P', 1, 3), ('R', 0, 3)]
P(1,0) -> odd:[('P', 0, 0), ('P', 1, 0), ('P', 1, 1), ('R', 0, 0), ('R', 0, 1)] | v2=1:[('P', 2, 0), ('P', 2, 1), ('R', 1, 0), ('R', 1, 1)] | v2>=2:[]
P(1,1) -> odd:[('P', 0, 0), ('P', 1, 1), ('R', 0, 1)] | v2=1:[('P', 0, 1), ('P', 1, 0), ('P', 1, 2), ('P', 2, 1), ('R', 0, 2), ('R', 1, 1)] | v2>=2:[('P', 2, 2), ('R', 1, 2)]
P(1,2) -> odd:[('P', 0, 1), ('P', 1, 1), ('P', 1, 2), ('R', 0, 1), ('R', 0, 2)] | v2=1:[('P', 2, 1), ('P', 2, 2), ('R', 1, 1), ('R', 1, 2)] | v2>=2:[('P', 0, 2), ('P', 1, 3), ('P', 2, 3), ('R', 0, 3), ('R', 1, 3)]
P(2,0) -> odd:[('P', 1, 0), ('P', 1, 1), ('P', 2, 0), ('P', 2, 1), ('R', 1, 0), ('R', 1, 1)] | v2=1:[] | v2>=2:[('P', 3, 0), ('P', 3, 1), ('R', 2, 0), ('R', 2, 1)]
P(2,1) -> odd:[('P', 1, 0), ('P', 1, 1), ('P', 2, 1), ('R', 1, 1)] | v2=1:[('P', 1, 2), ('P', 2, 2), ('R', 1, 2)] | v2>=2:[('P', 2, 0), ('P', 3, 1), ('P', 3, 2), ('R', 2, 1), ('R', 2, 2)]
P(2,2) -> odd:[('P', 1, 1), ('P', 1, 2), ('P', 2, 1), ('P', 2, 2), ('R', 1, 1), ('R', 1, 2)] | v2=1:[] | v2>=2:[('P', 1, 3), ('P', 2, 3), ('P', 3, 1), ('P', 3, 2), ('P', 3, 3), ('R', 1, 3), ('R', 2, 1), ('R', 2, 2), ('R', 2, 3)]
R(0,0) -> odd:[('P', 0, 0), ('P', 1, 0), ('R', 0, 0)] | v2=1:[] | v2>=2:[]
R(0,1) -> odd:[('P', 0, 0), ('P', 1, 0), ('R', 0, 0)] | v2=1:[('P', 0, 1), ('P', 1, 1), ('R', 0, 1)] | v2>=2:[]
R(0,2) -> odd:[('P', 0, 1), ('P', 1, 1), ('R', 0, 1)] | v2=1:[] | v2>=2:[('P', 0, 2), ('P', 1, 2), ('R', 0, 2)]
R(1,0) -> odd:[('P', 1, 0), ('R', 0, 0)] | v2=1:[('P', 2, 0), ('R', 1, 0)] | v2>=2:[]
R(1,1) -> odd:[('P', 1, 0), ('R', 0, 0)] | v2=1:[('P', 1, 1), ('P', 2, 0), ('R', 0, 1), ('R', 1, 0)] | v2>=2:[('P', 2, 1), ('R', 1, 1)]
R(1,2) -> odd:[('P', 1, 1), ('R', 0, 1)] | v2=1:[('P', 2, 1), ('R', 1, 1)] | v2>=2:[('P', 1, 2), ('P', 2, 2), ('R', 0, 2), ('R', 1, 2)]
R(2,0) -> odd:[('P', 1, 0), ('P', 2, 0), ('R', 1, 0)] | v2=1:[] | v2>=2:[('P', 3, 0), ('R', 2, 0)]
R(2,1) -> odd:[('P', 1, 0), ('P', 2, 0), ('R', 1, 0)] | v2=1:[('P', 1, 1), ('P', 2, 1), ('R', 1, 1)] | v2>=2:[('P', 3, 0), ('P', 3, 1), ('R', 2, 0), ('R', 2, 1)]
R(2,2) -> odd:[('P', 1, 1), ('P', 2, 1), ('R', 1, 1)] | v2=1:[] | v2>=2:[('P', 1, 2), ('P', 2, 2), ('P', 3, 1), ('P', 3, 2), ('R', 1, 2), ('R', 2, 1), ('R', 2, 2)]
```

Computing the exact 2-adic valuation floor $v_{\min}(\text{kind}, a, c)$ of every basis operator entering future line colours, and checking for an inductive Lyapunov weight that closes the state space modulo $2^j$ at all depths.

Worked for 45 seconds

Ran Python script

Command Line Input:

```
$ python3 <<'PY'
import sys
sys.path.insert(0, "~/workspace/.scratch/eda74ed1-e710-4576-8c19-eabe6ee42572")
from core_verify import compute_child_state_map_b2, eval_comp

def v2(n):
    if n == 0:
        return 999
    c = 0
    while n % 2 == 0:
        n //= 2
        c += 1
    return c

# Build shortest-path (min v2) from observable root {P(0,0), R(0,0), P(1,0)} to all (kind, a, c)
MAX_AC = 12
sym = compute_child_state_map_b2(MAX_AC, MAX_AC)

# Directed edge: u -> v with weight w = min_{e,f} v2(coeff of v in L_{e,f}(u))
# If u is needed mod 2^(j - d_u), then v is needed mod 2^(j - d_u - w).
# So d_v <= d_u + w.
# Observable at level 0: P(0,0) (d=0), T_0 = R(0,0) + P(1,0) (so R(0,0) and P(1,0) have d=0).
INF = 10**9
dist = {}
for kind in ('P', 'R'):
    for a in range(MAX_AC + 2):
        for c in range(MAX_AC + 2):
            dist[(kind, a, c)] = INF

dist[('P', 0, 0)] = 0
dist[('R', 0, 0)] = 0
dist[('P', 1, 0)] = 0

# Precompute min edge weights
edges = {}
for u, comp in sym.items():
    ew = {}
    for e in (0, 1):
        for f in (0, 1):
            expr = eval_comp(comp, e, f)
            for v, coeff in expr.items():
                w = v2(coeff)
                if v not in ew or w < ew[v]:
                    ew[v] = w
    edges[u] = ew

# Bellman-Ford / Dijkstra
changed = True
while changed:
    changed = False
    for u, ew in edges.items():
        du = dist[u]
        if du >= INF:
            continue
        for v, w in ew.items():
            if v in dist and du + w < dist[v]:
                dist[v] = du + w
                changed = True

print("Min 2-adic valuation v_min(P, a, c) for a=0..9, c=0..9:")
header = "a\\c | " + " ".join(f"{c:2d}" for c in range(10))
print(header)
print("-" * len(header))
for a in range(10):
    row = f" {a:2d} | " + " ".join(f"{dist[('P', a, c)]:2d}" for c in range(10))
    print(row)

print("\nMin 2-adic valuation v_min(R, a, c) for a=0..9, c=0..9:")
print(header)
print("-" * len(header))
for a in range(10):
    row = f" {a:2d} | " + " ".join(f"{dist[('R', a, c)]:2d}" for c in range(10))
    print(row)

# Count total bits (sum of max(0, j - v_min)) for j = 1..10
print("\nState space size (number of variables with v_min < j, and total bit-rank sum(j - v_min)):")
for j in range(1, 11):
    vars_j = [(k, j - d) for k, d in dist.items() if d < j]
    nvars = len(vars_j)
    nbits = sum(bits for _, bits in vars_j)
    max_a_j = max(k[1] for k, _ in vars_j)
    max_c_j = max(k[2] for k, _ in vars_j)
    print(f"j={j:2d} (m=2^{j:2d}): {nvars:3d} vars, {nbits:4d} bits (log2 |S|), max_a={max_a_j}, max_c={max_c_j}")
PY
```

Command Line Output:

```
Min 2-adic valuation v_min(P, a, c) for a=0..9, c=0..9:
a\c |  0  1  2  3  4  5  6  7  8  9
-----------------------------------
  0 |  0  0  1  3  6 10 15 21 28 36
  1 |  0  0  1  3  6 10 15 21 28 36
  2 |  1  1  2  4  7 11 16 22 29 37
  3 |  3  3  4  6  9 13 18 24 31 39
  4 |  6  6  7  9 12 16 21 27 34 42
  5 | 10 10 11 13 16 20 25 31 38 46
  6 | 15 15 16 18 21 25 30 36 43 51
  7 | 21 21 22 24 27 31 36 42 49 57
  8 | 28 28 29 31 34 38 43 49 56 64
  9 | 36 36 37 39 42 46 51 57 64 72

Min 2-adic valuation v_min(R, a, c) for a=0..9, c=0..9:
a\c |  0  1  2  3  4  5  6  7  8  9
-----------------------------------
  0 |  0  0  1  3  6 10 15 21 28 36
  1 |  1  1  2  4  7 11 16 22 29 37
  2 |  3  3  4  6  9 13 18 24 31 39
  3 |  6  6  7  9 12 16 21 27 34 42
  4 | 10 10 11 13 16 20 25 31 38 46
  5 | 15 15 16 18 21 25 30 36 43 51
  6 | 21 21 22 24 27 31 36 42 49 57
  7 | 28 28 29 31 34 38 43 49 56 64
  8 | 36 36 37 39 42 46 51 57 64 72
  9 | 45 45 46 48 51 55 60 66 73 81

State space size (number of variables with v_min < j, and total bit-rank sum(j - v_min)):
j= 1 (m=2^ 1):   6 vars,    6 bits (log2 |S|), max_a=1, max_c=1
j= 2 (m=2^ 2):  13 vars,   19 bits (log2 |S|), max_a=2, max_c=2
j= 3 (m=2^ 3):  15 vars,   34 bits (log2 |S|), max_a=2, max_c=2
j= 4 (m=2^ 4):  22 vars,   56 bits (log2 |S|), max_a=3, max_c=3
j= 5 (m=2^ 5):  26 vars,   82 bits (log2 |S|), max_a=3, max_c=3
j= 6 (m=2^ 6):  26 vars,  108 bits (log2 |S|), max_a=3, max_c=3
j= 7 (m=2^ 7):  35 vars,  143 bits (log2 |S|), max_a=4, max_c=4
j= 8 (m=2^ 8):  39 vars,  182 bits (log2 |S|), max_a=4, max_c=4
j= 9 (m=2^ 9):  39 vars,  221 bits (log2 |S|), max_a=4, max_c=4
j=10 (m=2^10):  43 vars,  264 bits (log2 |S|), max_a=4, max_c=4
```

Verifying the triangular 2-adic valuation bound across all basis operators and computing the exact bubble submodule $B_j$ over $\mathbb{Z}/2^j$ for $j = 1, \dots, 10$.

Worked for 1 minute 9 seconds

Wrote bubble_modules.py+331−0

File content:

+Added: """

+Added: Exact algebraic analysis of the state space S_j and bubble module B_j for b=2, m=2^j.

+Added: Uses exact arbitrary-precision integer arithmetic only.

+Added: """

+Added: import sys

+Added: sys.path.insert(0, "~/workspace/.scratch/eda74ed1-e710-4576-8c19-eabe6ee42572")

+Added: from core_verify import compute_child_state_map_b2, eval_comp

+Added:

+Added: def v2(n):

+Added:     if n == 0:

+Added:         return 10**9

+Added:     c = 0

+Added:     while (n & 1) == 0:

+Added:         n >>= 1

+Added:         c += 1

+Added:     return c

+Added:

+Added: def weight(kind, a, c):

+Added:     if kind == 'P':

+Added:         return a * (a - 1) // 2 + c * (c - 1) // 2

+Added:     else:

+Added:         return (a + 1) * a // 2 + c * (c - 1) // 2

+Added:

+Added: def verify_weight_bound(max_ac=12):

+Added:     sym = compute_child_state_map_b2(max_ac, max_ac)

+Added:     violations = []

+Added:     min_slack = 10**9

+Added:     for u, comp in sym.items():

+Added:         wu = weight(*u)

+Added:         for e in (0, 1):

+Added:             for f in (0, 1):

+Added:                 expr = eval_comp(comp, e, f)

+Added:                 for v, coeff in expr.items():

+Added:                     wv = weight(*v)

+Added:                     slack = v2(coeff) + wu - wv

+Added:                     if slack < min_slack:

+Added:                         min_slack = slack

+Added:                     if slack < 0:

+Added:                         violations.append((u, v, e, f, coeff, wu, wv, slack))

+Added:     print(f"Weight bound v2(c_uv) + w(u) >= w(v) for a,c <= {max_ac}: violations={len(violations)}, min_slack={min_slack}")

+Added:     if violations:

+Added:         print("FIRST VIOLATIONS:", violations[:5])

+Added:     return len(violations) == 0

+Added:

+Added: def get_basis_for_j(j):

+Added:     """

+Added:     Returns ordered list of basis keys (kind, a, c) with weight(kind, a, c) < j.

+Added:     In the rescaled basis u_tilde = 2^w(u) * u, the transition matrix L_{e,f} has INTEGER entries:

+Added:       L_{e,f}[u, v] = coeff(v in L_{e,f}(u)) * 2^(w(u) - w(v))

+Added:     Wait: since we work with raw variables u mod 2^(j - w(u)), it is equivalent and super clean

+Added:     to work in the rescaled basis x_u = 2^w(u) * u mod 2^j!

+Added:     Wait: be careful! If we represent a state by raw variables y_u in Z / 2^(j - w(u)),

+Added:     then x_u = 2^w(u) * y_u lives in 2^w(u) Z / 2^j Z, which is a subgroup of (Z / 2^j Z)^N!

+Added:     Even better: in raw coordinates y_u in Z/2^j Z (identifying y_u mod 2^(j-w(u))),

+Added:     a linear functional F(y) = sum c_v y_v mod 2^j is well-defined whenever v2(c_v) >= w(v)!

+Added:     Let's work directly with the exact rescaled coordinate x_u = 2^w(u) * y_u mod 2^j,

+Added:     Wait: NO! Let's keep raw y_u in Z/2^j and only multiply by 2^w(u) when constructing the

+Added:     homomorphism! Wait: let's check BOTH ways so there's zero chance of a factor-of-2 bug!

+Added:     Actually, the cleanest bug-free representation over Z/2^j is:

+Added:     Every basis element u has raw variable y_u in Z/2^j, and the state map into Z/2^j is:

+Added:       L_{e,f}(y)_u = sum_v c_{u,v}(e,f) y_v (mod 2^j).

+Added:     WAIT: if we truncate to {u : w(u) < j}, does L_{e,f}(y)_u for w(u) < j depend on any v with w(v) >= j?

+Added:     Let's check! If w(u) < j and w(v) >= j, then v2(c_{u,v}) >= w(v) - w(u) >= j - w(u).

+Added:     So c_{u,v} is divisible by 2^(j - w(u)), NOT necessarily by 2^j!

+Added:     THAT'S WHY rescaled coordinates z_u = 2^w(u) * y_u (mod 2^j) are EXACT with ZERO truncation error!

+Added:     Check:

+Added:       z'_u = 2^w(u) * y'_u = sum_v [2^w(u) c_{u,v}] y_v

+Added:            = sum_v [2^(w(u) - w(v)) c_{u,v}] * (2^w(v) y_v)

+Added:            = sum_v M_{u,v} z_v (mod 2^j)!!

+Added:     Where M_{u,v} = 2^(w(u) - w(v)) c_{u,v} is an EXACT INTEGER (because v2(c_{u,v}) + w(u) >= w(v))!!

+Added:     AND if w(v) >= j, then z_v = 2^w(v) y_v === 0 (mod 2^j) IDENTICALLY!!

+Added:     SO THE TRUNCATION TO {u : w(u) < j} IN z-COORDINATES IS 100% EXACT MOD 2^j WITH ZERO ERROR!!

+Added:     AND the domain of valid z-vectors is simply:

+Added:       z_u in 2^w(u) * (Z / 2^j Z)  (i.e. z_u = 2^w(u) * y_u mod 2^j for arbitrary y_u in Z / 2^(j-w(u)) Z)!

+Added:     WAIT A SECOND! That's SO CLEAN AND COMPLETELY EXACT!!

+Added:     Let's verify:

+Added:       z_P(0,0) = 2^0 * P(0,0) = P(0,0) mod 2^j

+Added:       z_R(0,0) = 2^0 * R(0,0) = R(0,0) mod 2^j

+Added:       z_P(1,0) = 2^0 * P(1,0) = P(1,0) mod 2^j

+Added:       So P = z_P(0,0) and T_0 = z_R(0,0) + z_P(1,0) mod 2^j!

+Added:     """

+Added:     basis = []

+Added:     # Find max possible a, c with a*(a-1)//2 < j

+Added:     max_ac = 0

+Added:     while max_ac * (max_ac - 1) // 2 < j:

+Added:         max_ac += 1

+Added:     for kind in ('P', 'R'):

+Added:         for a in range(max_ac + 1):

+Added:             for c in range(max_ac + 1):

+Added:                 if weight(kind, a, c) < j:

+Added:                     basis.append((kind, a, c))

+Added:     basis.sort(key=lambda x: (weight(*x), x[0], x[1], x[2]))

+Added:     return basis

+Added:

+Added: def build_rescaled_matrices(j):

+Added:     """

+Added:     Returns (basis, weights, M_dict) where M_dict[(e, f)] is an N x N matrix mod 2^j

+Added:     acting on z_u = 2^w(u) * y_u (mod 2^j).

+Added:     Also returns exact integer matrices (before mod 2^j) for reference.

+Added:     """

+Added:     basis = get_basis_for_j(j)

+Added:     idx = {u: i for i, u in enumerate(basis)}

+Added:     weights = [weight(*u) for u in basis]

+Added:     max_ac = max(max(u[1], u[2]) for u in basis)

+Added:     sym = compute_child_state_map_b2(max_ac, max_ac)

+Added:     N = len(basis)

+Added:     mod = 1 << j

+Added:     M_dict = {}

+Added:     for e in (0, 1):

+Added:         for f in (0, 1):

+Added:             M = [[0] * N for _ in range(N)]

+Added:             for i, u in enumerate(basis):

+Added:                 wu = weights[i]

+Added:                 expr = eval_comp(sym[u], e, f)

+Added:                 for v, coeff in expr.items():

+Added:                     if v in idx:

+Added:                         wv = weights[idx[v]]

+Added:                         # coeff * 2^(wu - wv) must be exact integer

+Added:                         shift = wu - wv

+Added:                         if shift >= 0:

+Added:                             val = coeff << shift

+Added:                         else:

+Added:                             assert coeff % (1 << (-shift)) == 0, f"Non-integer shift for {u}->{v}: {coeff}, {shift}"

+Added:                             val = coeff >> (-shift)

+Added:                         M[i][idx[v]] = val % mod

+Added:             M_dict[(e, f)] = M

+Added:     return basis, weights, M_dict

+Added:

+Added: def mat_vec_mod(M, vec, mod):

+Added:     return [sum(M[i][k] * vec[k] for k in range(len(vec))) % mod for i in range(len(M))]

+Added:

+Added: def row_echelon_mod_2k(rows, ncols, k):

+Added:     """

+Added:     Exact row echelon reduction of a list of row vectors over Z / 2^k Z.

+Added:     Every row r represents a linear equation r . y === 0 (mod 2^k).

+Added:     Returns canonical echelon basis of the row-span in (Z / 2^k Z)^ncols:

+Added:     list of (pivot_col, pivot_v2, row) sorted by pivot_col.

+Added:     Wait: over Z/2^k Z (a principal ideal ring with unique ideals (2^t)),

+Added:     every submodule of (Z/2^k Z)^n has a UNIQUE Howell / Hermite normal form!

+Added:     Let's compute the exact Howell form (guaranteed unique and complete for row-span mod 2^k)!

+Added:     """

+Added:     mod = 1 << k

+Added:     # Maintain Howell form: for each column c in 0..ncols-1, at most one row with leading nonzero entry at c.

+Added:     # Remember: in Howell form over Z/2^k Z, when a pivot row has leading entry 2^t * u (u odd) at col c,

+Added:     # we also need to insert 2^(k-t) * row (which zeros out col c!) into the pool so that the Howell property holds!

+Added:     pivots = {}  # col -> (t, row) where row[col] == 2^t (mod 2^k), 0 <= t < k

+Added:

+Added:     def add_row(r):

+Added:         queue = [[x % mod for x in r]]

+Added:         while queue:

+Added:             cur = queue.pop()

+Added:             for c in range(ncols):

+Added:                 val = cur[c] % mod

+Added:                 if val == 0:

+Added:                     continue

+Added:                 t = v2(val)

+Added:                 if t >= k:

+Added:                     cur[c] = 0

+Added:                     continue

+Added:                 # Normalize cur so cur[c] = 2^t (mod 2^k) by multiplying by odd inverse

+Added:                 u = val >> t

+Added:                 inv_u = pow(u, -1, mod)

+Added:                 cur = [(x * inv_u) % mod for x in cur]

+Added:                 if c not in pivots:

+Added:                     pivots[c] = (t, cur)

+Added:                     # Howell property: also reduce 2^(k-t) * cur to capture zero-divisor multiples!

+Added:                     if t > 0:

+Added:                         mult = 1 << (k - t)

+Added:                         extra = [(x * mult) % mod for x in cur]

+Added:                         queue.append(extra)

+Added:                     break

+Added:                 else:

+Added:                     pt, prow = pivots[c]

+Added:                     if t < pt:

+Added:                         # Swap cur into pivots[c], keep reducing old prow

+Added:                         pivots[c] = (t, cur)

+Added:                         if t > 0:

+Added:                             mult = 1 << (k - t)

+Added:                             queue.append([(x * mult) % mod for x in cur])

+Added:                         # Reduce old prow using new cur

+Added:                         factor = 1 << (pt - t)

+Added:                         cur = [(prow[i] - factor * cur[i]) % mod for i in range(ncols)]

+Added:                     else:

+Added:                         # Reduce cur using prow

+Added:                         factor = 1 << (t - pt)

+Added:                         cur = [(cur[i] - factor * prow[i]) % mod for i in range(ncols)]

+Added:             # End of loop: if cur became 0, done

+Added:

+Added:     for r in rows:

+Added:         add_row(r)

+Added:

+Added:     # Back-reduce for neatness (doesn't change row-span, keeps Howell form)

+Added:     cols = sorted(pivots.keys())

+Added:     return [(c, pivots[c][0], pivots[c][1]) for c in cols]

+Added:

+Added: def solve_kernel_from_howell(howell, ncols, k):

+Added:     """

+Added:     Given Howell form of equations A y === 0 (mod 2^k) where y in (Z/2^k Z)^ncols:

+Added:     Wait: let's compute the exact cardinality of ker(A) in (Z/2^k Z)^ncols!

+Added:     By Howell form property: the size of the row-span |Im(A^T)| = prod_{c in pivots} 2^(k - t_c).

+Added:     By Pontryagin duality for finite abelian groups:

+Added:       |ker(A)| = |(Z/2^k)^ncols| / |Im(A^T)| = 2^(k * ncols - sum(k - t_c))!

+Added:     Wait: let's verify that AND also extract explicit generators of ker(A) via SNF or dual Howell!

+Added:     """

+Added:     log2_rowspan = sum(k - t for _, t, _ in howell)

+Added:     log2_ker = k * ncols - log2_rowspan

+Added:     return log2_ker, log2_rowspan

+Added:

+Added: def compute_bubble_module(j):

+Added:     """

+Added:     Computes the EXACT bubble equations on raw variables y_u in Z / 2^(j - w(u)) Z

+Added:     by expressing all equations on raw variables y_u in (Z / 2^j Z)^N together with

+Added:     the congruence constraint that y_u is only defined mod 2^(j - w(u))

+Added:     (equivalently, equations in raw y_u have row entries divisible by 2^w(u), wait:

+Added:     if we work in raw y_u in Z/2^j Z, we multiply each column v of the equation by 2^w(v)

+Added:     when going from z-equations to y-equations:

+Added:       row_z . z === 0 (mod 2^j)  <=>  sum_v (row_z[v] * 2^w(v)) y_v === 0 (mod 2^j)!!

+Added:     AND since y_v is arbitrary in Z/2^j Z (with 2^(j-w(v)) y_v automatically invisible to z_v),

+Added:     the quotient of solutions y in (Z/2^j Z)^N by the kernel of y -> z (which has log2 size sum w(v))

+Added:     is EXACTLY the bubble module B_j inside S_j!

+Added:     Let's DOUBLE CHECK this!

+Added:     Let Phi: (Z/2^j)^N -> S_j map y_v |-> (y_v mod 2^(j-w(v))) = 2^w(v) y_v mod 2^j.

+Added:     Then |ker(Phi)| = 2^(sum w(v)), and |S_j| = 2^(N*j - sum w(v)).

+Added:     Every equation on z has the form r^T z === 0 (mod 2^j), i.e. (r^T D) y === 0 (mod 2^j)

+Added:     where D = diag(2^w(v)).

+Added:     Its solution set in y ALWAYS contains ker(Phi) (since D * ker(Phi) = 0 mod 2^j)!

+Added:     Therefore:

+Added:       log2 |B_j| = log2 |ker_y| - sum w(v) = (N*j - log2 |rowspan_y|) - sum w(v) = log2 |S_j| - log2 |rowspan_y|!

+Added:     WAIT A SECOND! That is 100% EXACT and avoids ANY subtleties about non-free modules!

+Added:     """

+Added:     basis, weights, M_dict = build_rescaled_matrices(j)

+Added:     N = len(basis)

+Added:     mod = 1 << j

+Added:     idx = {u: i for i, u in enumerate(basis)}

+Added:

+Added:     # Initial observable functionals on z:

+Added:     #   P(0,0) = z[P(0,0)]

+Added:     #   T_0(0,0) = z[R(0,0)] + z[P(1,0)]

+Added:     rP = [0] * N

+Added:     rP[idx[('P', 0, 0)]] = 1

+Added:     rT = [0] * N

+Added:     rT[idx[('R', 0, 0)]] = 1

+Added:     rT[idx[('P', 1, 0)]] = 1

+Added:

+Added:     # Maintain Howell form on y-equations (r_y[v] = r_z[v] * 2^w(v) mod 2^j),

+Added:     # AND keep the generating z-rows so we can pull back r_z -> r_z * M_{e,f}!

+Added:     # Wait: if we apply Howell form directly to z-rows, wait:

+Added:     # two z-rows r1, r2 give the same y-equation iff (r1 - r2) * D === 0 (mod 2^j),

+Added:     # i.e. r1[v] === r2[v] (mod 2^(j - w(v)))!

+Added:     # Wait: if we pull back (r1 - r2) by M_{e,f}:

+Added:     # Since M_{e,f} preserves D (meaning M_{e,f} * D === D * L_raw, wait: z' = M z = M D y = D y' => M D = D L_raw),

+Added:     # if r^T D === 0 (mod 2^j), then (r^T M) D = r^T (M D) = r^T D L_raw === 0 (mod 2^j)!!

+Added:     # YES!! So the subspace of y-equations r_y = r_z D is closed under right-multiplication by L_raw?

+Added:     # Better yet: just store y-rows directly! Because:

+Added:     #   r_y' = r_z' D = r_z M D = r_z D L_raw = r_y L_raw (mod 2^j)!!

+Added:     # WAIT A SECOND!! CHECK THAT IDENTITY!!

+Added:     #   (r_z M D)[v] = sum_u r_z[u] M[u,v] 2^w(v)

+Added:     #                = sum_u r_z[u] (2^(w(u)-w(v)) c_{u,v}) 2^w(v)

+Added:     #                = sum_u (r_z[u] 2^w(u)) c_{u,v}

+Added:     #                = sum_u r_y[u] c_{u,v} (mod 2^j)!!

+Added:     # OH!! MY!! GOD!!

+Added:     # In y-equations (equations on the RAW variables y_u = X^a Y^c P or R),

+Added:     # you don't even need rescaling in the matrix — you just multiply on the right by the RAW integer matrix C_{e,f}[u, v] = c_{u,v}(e,f) mod 2^j,

+Added:     # BECAUSE every y-equation generated from P(0,0) and T_0(0,0) AUTOMATICALLY has v2(r_y[u]) >= w(u),

+Added:     # so any v with w(v) >= j AUTOMATICALLY gets coefficient divisible by 2^j === 0!!

+Added:

+Added:     # Let's build the RAW integer matrices C_{e,f}[u, v] mod 2^j on basis {w(u) < j} AND assert that

+Added:     # no out-of-basis variable v with w(v) >= j ever gets a non-zero coefficient mod 2^j!

+Added:     max_ac = max(max(u[1], u[2]) for u in basis)

+Added:     sym = compute_child_state_map_b2(max_ac, max_ac)

+Added:     C_dict = {}

+Added:     for e in (0, 1):

+Added:         for f in (0, 1):

+Added:             C = [[0] * N for _ in range(N)]

+Added:             for i, u in enumerate(basis):

+Added:                 expr = eval_comp(sym[u], e, f)

+Added:                 for v, coeff in expr.items():

+Added:                     if v in idx:

+Added:                         C[i][idx[v]] = coeff % mod

+Added:             C_dict[(e, f)] = C

+Added:

+Added:     # Double-check our identity: r_y C_{e,f} has v2 >= w(v) for all v, and 0 mod 2^j for w(v) >= j!

+Added:     howell = row_echelon_mod_2k([rP, rT], N, j)

+Added:     log2_ker, log2_rs = solve_kernel_from_howell(howell, N, j)

+Added:     sum_w = sum(weights)

+Added:     log2_S = N * j - sum_w

+Added:     depth = 0

+Added:     history = [(depth, log2_rs, log2_S - log2_rs)]

+Added:

+Added:     while True:

+Added:         new_rows = [row for _, _, row in howell]

+Added:         # Pull back each current Howell basis row by all 4 (e, f)

+Added:         for _, _, row in howell:

+Added:             # Verify v2(row[i]) >= weights[i]

+Added:             for i in range(N):

+Added:                 if row[i] != 0:

+Added:                     assert v2(row[i]) >= weights[i], f"Unexpected v2 < weight at j={j}, {basis[i]}"

+Added:             for e in (0, 1):

+Added:                 for f in (0, 1):

+Added:                     C = C_dict[(e, f)]

+Added:                     # row_new[v] = sum_u row[u] * C[u][v] mod 2^j

+Added:                     r_new = [0] * N

+Added:                     for u_i in range(N):

+Added:                         ru = row[u_i]

+Added:                         if ru:

+Added:                             Cu = C[u_i]

+Added:                             for v_i in range(N):

+Added:                                 if Cu[v_i]:

+Added:                                     r_new[v_i] = (r_new[v_i] + ru * Cu[v_i]) % mod

+Added:                     new_rows.append(r_new)

+Added:         next_howell = row_echelon_mod_2k(new_rows, N, j)

+Added:         _, next_rs = solve_kernel_from_howell(next_howell, N, j)

+Added:         depth += 1

+Added:         history.append((depth, next_rs, log2_S - next_rs))

+Added:         if next_rs == log2_rs:

+Added:             break

+Added:         howell = next_howell

+Added:         log2_rs = next_rs

+Added:

+Added:     return basis, weights, howell, history, log2_S

+Added:

+Added: if __name__ == "__main__":

+Added:     verify_weight_bound(12)

+Added:     print("\nExact bubble module B_j inside S_j for j = 1..10:")

+Added:     for j in range(1, 11):

+Added:         basis, weights, howell, history, log2_S = compute_bubble_module(j)

+Added:         final_depth = history[-1][0] - 1  # last depth that actually added equations

+Added:         log2_B = history[-1][2]

+Added:         # Print the stabilization profile

+Added:         prof = ", ".join(f"d={d}:{b}" for d, _, b in history)

+Added:         print(f"j={j:2d}: |S_j|=2^{log2_S:3d}, |B_j|=2^{log2_B:3d} (stabilizes at depth {final_depth}) | {prof}")

Ran bubble_modules.py

Command Line Input:

```
$ python3 -u ~/workspace/.scratch/eda74ed1-e710-4576-8c19-eabe6ee42572/bubble_modules.py
```

Command Line Output:

```
Weight bound v2(c_uv) + w(u) >= w(v) for a,c <= 12: violations=0, min_slack=0

Exact bubble module B_j inside S_j for j = 1..10:
j= 1: |S_j|=2^  6, |B_j|=2^  0 (stabilizes at depth 1) | d=0:4, d=1:0, d=2:0
j= 2: |S_j|=2^ 19, |B_j|=2^  2 (stabilizes at depth 2) | d=0:15, d=1:7, d=2:2, d=3:2
j= 3: |S_j|=2^ 34, |B_j|=2^  5 (stabilizes at depth 2) | d=0:28, d=1:16, d=2:5, d=3:5
j= 4: |S_j|=2^ 56, |B_j|=2^ 10 (stabilizes at depth 3) | d=0:48, d=1:32, d=2:15, d=3:10, d=4:10
j= 5: |S_j|=2^ 82, |B_j|=2^ 17 (stabilizes at depth 3) | d=0:72, d=1:52, d=2:29, d=3:17, d=4:17
j= 6: |S_j|=2^108, |B_j|=2^ 24 (stabilizes at depth 3) | d=0:96, d=1:72, d=2:43, d=3:24, d=4:24
j= 7: |S_j|=2^143, |B_j|=2^ 34 (stabilizes at depth 4) | d=0:129, d=1:101, d=2:66, d=3:39, d=4:34, d=5:34
j= 8: |S_j|=2^182, |B_j|=2^ 46 (stabilizes at depth 4) | d=0:166, d=1:134, d=2:93, d=3:58, d=4:46, d=5:46
j= 9: |S_j|=2^221, |B_j|=2^ 57 (stabilizes at depth 4) | d=0:203, d=1:167, d=2:120, d=3:77, d=4:57, d=5:57
j=10: |S_j|=2^264, |B_j|=2^ 69 (stabilizes at depth 5) | d=0:244, d=1:204, d=2:151, d=3:100, d=4:71, d=5:69, d=6:69
```

Running Attack 2: computing exact 2-adic divisibility of every $(X^a Y^c P, X^a Y^c R)$ across depths $d = 0, \dots, 6$ inside any $2^j$-bubble $C$, and testing the claimed odd-denominator expression for $4S$ via exact integer Smith Normal Form / Howell reduction.

Worked for 58 seconds

Wrote attack2_snf.py+256−0

File content:

+Added: """

+Added: Attack 2: Independent verification/refutation of the divisibility step in "HOW WE PROVED IT"

+Added: using exact arithmetic over Z / 2^k Z (Howell normal form, equivalent to SNF over Z_(2))

+Added: and exact integer SNF check.

+Added:

+Added: Claim in prompt ("HOW WE PROVED IT"):

+Added:   "For j>=3: three levels inside C every sum X^a Y^c P, X^a Y^c R with a,c<=2

+Added:    is divisible by 2^(j-2), shown by writing 4S as a combination, with odd denominators,

+Added:    of 'P or T_0 at a descendant of C up to five levels down'. The higher sums then become

+Added:    divisible by 2^(j-2) after boundedly many levels, reducing to j=2."

+Added:

+Added: Let's test this EXACTLY:

+Added: 1. For a given depth d_obs (observing P and T_0 at all descendants of C at depths 0..d_obs),

+Added:    and a target cell C' at depth d_cell inside C (word w of length d_cell),

+Added:    and a target functional S = X^a Y^c P(C') or X^a Y^c R(C'):

+Added:    What is the EXACT minimum integer t >= 0 such that 2^t * S lies in the Z_(2)-span

+Added:    (i.e. Z-linear combination with odd denominators) of {P(u), T_0(u) : depth(u) <= d_obs}?

+Added:    Note: Working over Z_(2) is 100% equivalent to checking solvability over Z / 2^K Z

+Added:    for sufficiently large K (and we can verify the exact rational solution with odd denominator directly!).

+Added: 2. Also check over B_j directly (all descendants up to infinity mod 2^j):

+Added:    for j = 1..10, at depth d = 0, 1, 2, 3, 4, 5, 6 inside C in B_j, what is the exact

+Added:    minimum 2-adic valuation of X^a Y^c P(C') and X^a Y^c R(C') across ALL C in B_j and ALL words w of length d?

+Added: """

+Added: import sys

+Added: sys.path.insert(0, "~/workspace/.scratch/eda74ed1-e710-4576-8c19-eabe6ee42572")

+Added: from core_verify import compute_child_state_map_b2, eval_comp

+Added: from bubble_modules import weight, v2, get_basis_for_j, row_echelon_mod_2k, compute_bubble_module

+Added:

+Added: def check_divisibility_on_Bj(j, max_d=6):

+Added:     """

+Added:     For a given j, compute the EXACT bubble module B_j (Howell form of equations A y === 0 mod 2^j),

+Added:     and for each depth d = 0..max_d, for every word w of length d (wait: 4^d words! For d<=4, 4^4=256 is fast;

+Added:     even better, we want the worst-case over ALL words w of length d AND all y in B_j!).

+Added:     Wait: a functional f . y is divisible by 2^m for ALL y in B_j  <=>  2^(j-m) * f lies in the row-span of A (mod 2^j)!

+Added:     Let's verify that by Pontryagin duality over Z/2^j Z!

+Added:     Proof:

+Added:       f(y) === 0 (mod 2^m) for all y in ker(A)

+Added:       <=> (2^(j-m) f)(y) === 0 (mod 2^j) for all y in ker(A)

+Added:       <=> 2^(j-m) f in (ker(A))^perp = row-span(A) mod 2^j!

+Added:     Because Z/2^j Z is a Frobenius ring (self-injective!), (ker(A))^perp = row-span(A) EXACTLY!!

+Added:     AND in Howell form, membership of a vector v in row-span(A) mod 2^j is a simple O(N^2) reduction to 0!

+Added:     """

+Added:     basis, weights, howell, history, log2_S = compute_bubble_module(j)

+Added:     N = len(basis)

+Added:     mod = 1 << j

+Added:     idx = {u: i for i, u in enumerate(basis)}

+Added:

+Added:     # Build RAW transition matrices C_{e,f} mod 2^j on basis {w(u) < j}

+Added:     # WAIT: BE SUPER CAREFUL!

+Added:     # For a target variable u = (kind, a, c) at depth d, we want to check divisibility of u(C') mod 2^j!

+Added:     # Does u(C') depend on variables v of C with w(v) >= j?

+Added:     # YES!! If w(u) > 0, then in u(C') = sum_v c_{u,v} y_v, the coefficient c_{u,v} only satisfies

+Added:     # v2(c_{u,v}) >= w(v) - w(u), NOT >= w(v)!

+Added:     # So to check divisibility of u(C') by 2^m (mod 2^j), we MUST track u(C') in a LARGER ambient basis

+Added:     # where w(v) < j + w(u)!!

+Added:     # WHOA!! GOOD CATCH!! Let's double check that!

+Added:     # Suppose u = P(2, 2), which has w(u) = 2!

+Added:     # At depth 0, P(2, 2) itself has w = 2. In B_j, P(2, 2) is ONLY constrained mod 2^(j - 2)!!

+Added:     # Because 2^2 * P(2, 2) enters S_j mod 2^j, so adding 2^(j-2) to P(2, 2) at C changes NOTHING mod 2^j!!

+Added:     # WAIT A SECOND!! STOP AND REALIZE WHAT THAT MEANS!!

+Added:     # At C itself (depth 0), P(2, 2) can be changed by ANY multiple of 2^(j-2) WITHOUT changing ANY line drawn inside C mod 2^j!

+Added:     # Therefore, at depth 0, P(2, 2) can NEVER be forced to be divisible by more than 2^(j-2)!!

+Added:     # Wait: what about at depth d inside C?!

+Added:     # If we shift P(2, 2) at C by 2^(j-2), how much does P(2, 2) at depth d inside C shift by?!

+Added:     # Look at P(2, 2) -> odd: P(2, 2)!!

+Added:     # WAIT A SECOND!! STOP EVERYTHING!!

+Added:     # P(2, 2) at child (e, f) contains P(2, 2) with an ODD coefficient!!

+Added:     # Let's check! If P(2, 2) at C shifts by 2^(j-2), then P(2, 2) at depth d shifts by 2^(j-2) * (odd)!

+Added:     # So P(2, 2) at depth d CAN ONLY BE DIVISIBLE BY AT MOST 2^(j-2) — which MATCHES "divisible by 2^(j-2)"!

+Added:     # AND WHAT ABOUT P(3, 0) (which has w = 3)?!

+Added:     # Shifting P(3, 0) at C by 2^(j-3) changes NO line inside C mod 2^j!!

+Added:     # Does shifting P(3, 0) at C by 2^(j-3) shift P(3, 0) at depth d by 2^(j-3), OR does it get multiplied by 2?!

+Added:     # LET'S CHECK RIGHT NOW!!

+Added:     return basis, weights, howell

+Added:

+Added: def test_exact_Z2_span(d_obs=5, d_cell=3, target_max_ac=3, K=16):

+Added:     """

+Added:     EXACT test of the proof claim in "HOW WE PROVED IT" over Z / 2^K Z (K=16 is huge, equivalent to Z_(2)

+Added:     whenever needed 2-power t < K, and we verify exactness!).

+Added:     Here we do NOT truncate the ambient variables at all! We take ALL variables (kind, a, c) that can

+Added:     possibly appear in ANY descendant up to depth max(d_obs, d_cell) with a, c <= target_max_ac!

+Added:     Since each step increases a by at most 1 (for P->XP) and c by at most 1 (for P->YP),

+Added:     at depth d, (kind, a, c) can ONLY depend on initial variables with a0 <= a + d and c0 <= c + d!

+Added:     Let's verify that!

+Added:     - R' depends on R(0,0), P(0,0), P(1,0) -> max a shift +1, max c shift 0.

+Added:     - P' depends on P(0,0), P(1,0), P(0,1), P(1,1), R(0,0), R(0,1) -> max a shift +1, max c shift +1.

+Added:     - Applying X' to (c00, c10, c01, c11) shifts X by at most +1.

+Added:     So at depth d, ANY (kind, a, c) depends ONLY on initial (kind0, a0, c0) with a0 <= a + d, c0 <= c + d!

+Added:     NO TRUNCATION AT ALL! 100% EXACT OVER Z!

+Added:     """

+Added:     max_depth = max(d_obs, d_cell)

+Added:     # Wait: for P and T_0 at depth d_obs, a <= 1, c = 0 -> initial a0 <= 1 + d_obs, c0 <= d_obs.

+Added:     # For target (kind, a, c) at depth d_cell, initial a0 <= a + d_cell, c0 <= c + d_cell.

+Added:     MAX_A = max(1 + d_obs, target_max_ac + d_cell)

+Added:     MAX_C = max(d_obs, target_max_ac + d_cell)

+Added:     print(f"Building exact integer operator map up to a<={MAX_A}, c<={MAX_C} (NO truncation)...")

+Added:     sym = compute_child_state_map_b2(MAX_A, MAX_C)

+Added:

+Added:     # Index all basis variables (kind, a, c) with 0 <= a <= MAX_A, 0 <= c <= MAX_C

+Added:     all_vars = []

+Added:     for kind in ('P', 'R'):

+Added:         for a in range(MAX_A + 1):

+Added:             for c in range(MAX_C + 1):

+Added:                 all_vars.append((kind, a, c))

+Added:     vidx = {u: i for i, u in enumerate(all_vars)}

+Added:     NV = len(all_vars)

+Added:     mod = 1 << K

+Added:

+Added:     # Precompute sparse row transition: for each (e, f) and each u in all_vars,

+Added:     # if u's max possible a, c is within sym, store list of (v_idx, coeff mod 2^K).

+Added:     # Actually we only pull back rows whose support has a <= MAX_A - step, c <= MAX_C - step.

+Added:     trans = {}

+Added:     for e in (0, 1):

+Added:         for f in (0, 1):

+Added:             t_ef = {}

+Added:             for u, comp in sym.items():

+Added:                 expr = eval_comp(comp, e, f)

+Added:                 t_ef[vidx[u]] = [(vidx[v], coeff % mod) for v, coeff in expr.items() if v in vidx and (coeff % mod) != 0]

+Added:             trans[(e, f)] = t_ef

+Added:

+Added:     def pullback_row(row_dict, e, f):

+Added:         t_ef = trans[(e, f)]

+Added:         out = {}

+Added:         for ui, coeff in row_dict.items():

+Added:             for vi, c2 in t_ef[ui]:

+Added:                 nv = (out.get(vi, 0) + coeff * c2) % mod

+Added:                 if nv:

+Added:                     out[vi] = nv

+Added:                 elif vi in out:

+Added:                     del out[vi]

+Added:         return out

+Added:

+Added:     # Generate ALL observable functionals {P(w), T_0(w)} for |w| <= d_obs

+Added:     obs_by_depth = {0: [

+Added:         {vidx[('P', 0, 0)]: 1},

+Added:         {vidx[('R', 0, 0)]: 1, vidx[('P', 1, 0)]: 1}

+Added:     ]}

+Added:     # Keep Howell basis cumulative by depth d_obs

+Added:     def to_dense(d):

+Added:         r = [0] * NV

+Added:         for i, val in d.items():

+Added:             r[i] = val

+Added:         return r

+Added:

+Added:     howell_by_depth = {}

+Added:     all_rows_so_far = [to_dense(r) for r in obs_by_depth[0]]

+Added:     howell_by_depth[0] = row_echelon_mod_2k(all_rows_so_far, NV, K)

+Added:

+Added:     for d in range(1, d_obs + 1):

+Added:         # Pull back only the previous Howell basis! (Same row-span mod 2^K, exponentially faster than 4^d!)

+Added:         prev_h = howell_by_depth[d - 1]

+Added:         new_rows = [row for _, _, row in prev_h]

+Added:         for _, _, row in prev_h:

+Added:             rd = {i: val for i, val in enumerate(row) if val}

+Added:             for e in (0, 1):

+Added:                 for f in (0, 1):

+Added:                     new_rows.append(to_dense(pullback_row(rd, e, f)))

+Added:         howell_by_depth[d] = row_echelon_mod_2k(new_rows, NV, K)

+Added:         print(f"  d_obs={d}: Howell pivots={len(howell_by_depth[d])}")

+Added:

+Added:     def min_power_of_2_in_span(vec, howell):

+Added:         """

+Added:         Finds the smallest t in {0, 1, ..., K} such that (2^t * vec) is in the Z/2^K Z row-span of howell.

+Added:         Uses exact Howell reduction!

+Added:         """

+Added:         # Build dict col -> (pt, prow)

+Added:         pmap = {c: (pt, prow) for c, pt, prow in howell}

+Added:         for t in range(K + 1):

+Added:             cur = [(x << t) % mod for x in vec]

+Added:             ok = True

+Added:             for c in range(NV):

+Added:                 val = cur[c] % mod

+Added:                 if val == 0:

+Added:                     continue

+Added:                 vc = v2(val)

+Added:                 if vc >= K:

+Added:                     cur[c] = 0

+Added:                     continue

+Added:                 if c not in pmap:

+Added:                     ok = False

+Added:                     break

+Added:                 pt, prow = pmap[c]

+Added:                 if vc < pt:

+Added:                     ok = False

+Added:                     break

+Added:                 # Subtract (val / 2^pt) * prow

+Added:                 u = val >> pt

+Added:                 for i in range(c, NV):

+Added:                     if prow[i]:

+Added:                         cur[i] = (cur[i] - u * prow[i]) % mod

+Added:             if ok:

+Added:                 return t

+Added:         return None  # > K (or not in Q-span at all!)

+Added:

+Added:     # Now compute for every depth d = 0..d_cell, every word w of length d, and every target (kind, a, c)

+Added:     # with a, c <= target_max_ac: what is max over all words w of length d of min_t(S(w) in span(d_obs))?

+Added:     # Note: to evaluate S(w) as a linear functional of C's state, we pull back S along w in reverse!

+Added:     # Wait: if w = (e_1, f_1) ... (e_d, f_d), then state(w) = L_{e_d,f_d} ... L_{e_1,f_1} state(C),

+Added:     # so S(state(w)) = ((S * L_{e_d,f_d}) * ... * L_{e_1,f_1})(state(C))!

+Added:     # Let's check for d_obs = 5 (and also d_obs = 3, 4, 6, 7) and d = 0, 1, 2, 3, 4!

+Added:

+Added:     targets = [(kind, a, c) for kind in ('P', 'R') for a in range(target_max_ac + 1) for c in range(target_max_ac + 1)]

+Added:     # Precompute pullback dicts for all words up to d_cell

+Added:     # Store for each target: list of row_dicts for all 4^d words at depth d

+Added:     # At depth d=0: [ {vidx[target]: 1} ]

+Added:     print(f"\nChecking minimum t such that 2^t * S(C') in Z_(2)-span of obs(depth <= {d_obs}) (K={K}):")

+Added:     for d in range(d_cell + 1):

+Added:         print(f"\n--- Target cell C' at depth d = {d} inside C (testing all {4**d} words w) ---")

+Added:         # Generate all words of length d

+Added:         words = [()]

+Added:         for _ in range(d):

+Added:             words = [w + ((e, f),) for w in words for e in (0, 1) for f in (0, 1)]

+Added:         for kind in ('P', 'R'):

+Added:             row_str = f"  {kind}: "

+Added:             for a in range(target_max_ac + 1):

+Added:                 for c in range(target_max_ac + 1):

+Added:                     target = (kind, a, c)

+Added:                     worst_t = -1

+Added:                     worst_w = None

+Added:                     for w in words:

+Added:                         rd = {vidx[target]: 1}

+Added:                         for (e, f) in reversed(w):

+Added:                             rd = pullback_row(rd, e, f)

+Added:                         t = min_power_of_2_in_span(to_dense(rd), howell_by_depth[d_obs])

+Added:                         if t is None:

+Added:                             t = 99

+Added:                         if t > worst_t:

+Added:                             worst_t = t

+Added:                             worst_w = w

+Added:                     if a <= 2 and c <= 2:

+Added:                         row_str += f"({a},{c}):t={worst_t} "

+Added:                     elif a == 3 and c <= 3 or c == 3 and a <= 3:

+Added:                         pass

+Added:             print(row_str)

+Added:             # Also print a=3 or c=3

+Added:             extra = [f"({a},{c}):t=" for a in range(target_max_ac + 1) for c in range(target_max_ac + 1) if a == 3 or c == 3]

+Added:             vals = []

+Added:             for a in range(target_max_ac + 1):

+Added:                 for c in range(target_max_ac + 1):

+Added:                     if a == 3 or c == 3:

+Added:                         target = (kind, a, c)

+Added:                         worst_t = -1

+Added:                         for w in words:

+Added:                             rd = {vidx[target]: 1}

+Added:                             for (e, f) in reversed(w):

+Added:                                 rd = pullback_row(rd, e, f)

+Added:                             t = min_power_of_2_in_span(to_dense(rd), howell_by_depth[d_obs])

+Added:                             if t is None:

+Added:                                 t = 99

+Added:                             if t > worst_t:

+Added:                                 worst_t = t

+Added:                         vals.append(f"({a},{c}):{worst_t}")

+Added:             print(f"  {kind} (deg 3): " + " ".join(vals))

+Added:

+Added: if __name__ == "__main__":

+Added:     test_exact_Z2_span(d_obs=5, d_cell=3, target_max_ac=3, K=12)

Ran attack2_snf.py

Command Line Input:

```
$ python3 -u ~/workspace/.scratch/eda74ed1-e710-4576-8c19-eabe6ee42572/attack2_snf.py
```

Command Line Output:

```
Building exact integer operator map up to a<=6, c<=6 (NO truncation)...
  d_obs=1: Howell pivots=8
  d_obs=2: Howell pivots=15
  d_obs=3: Howell pivots=28
  d_obs=4: Howell pivots=38
  d_obs=5: Howell pivots=44

Checking minimum t such that 2^t * S(C') in Z_(2)-span of obs(depth <= 5) (K=12):

--- Target cell C' at depth d = 0 inside C (testing all 1 words w) ---
  P: (0,0):t=0 (0,1):t=0 (0,2):t=1 (1,0):t=6 (1,1):t=7 (1,2):t=7 (2,0):t=8 (2,1):t=8 (2,2):t=9
  P (deg 3): (0,3):3 (1,3):8 (2,3):10 (3,0):9 (3,1):11 (3,2):11 (3,3):12
  R: (0,0):t=6 (0,1):t=7 (0,2):t=7 (1,0):t=8 (1,1):t=8 (1,2):t=9 (2,0):t=9 (2,1):t=11 (2,2):t=11
  R (deg 3): (0,3):8 (1,3):10 (2,3):12 (3,0):12 (3,1):12 (3,2):12 (3,3):12

--- Target cell C' at depth d = 1 inside C (testing all 4 words w) ---
  P: (0,0):t=0 (0,1):t=0 (0,2):t=1 (1,0):t=0 (1,1):t=0 (1,2):t=1 (2,0):t=1 (2,1):t=4 (2,2):t=5
  P (deg 3): (0,3):3 (1,3):3 (2,3):5 (3,0):3 (3,1):5 (3,2):6 (3,3):6
  R: (0,0):t=0 (0,1):t=0 (0,2):t=0 (1,0):t=0 (1,1):t=4 (1,2):t=5 (2,0):t=1 (2,1):t=4 (2,2):t=5
  R (deg 3): (0,3):0 (1,3):5 (2,3):5 (3,0):3 (3,1):5 (3,2):6 (3,3):6

--- Target cell C' at depth d = 2 inside C (testing all 16 words w) ---
  P: (0,0):t=0 (0,1):t=0 (0,2):t=1 (1,0):t=0 (1,1):t=0 (1,2):t=1 (2,0):t=1 (2,1):t=1 (2,2):t=2
  P (deg 3): (0,3):3 (1,3):3 (2,3):4 (3,0):3 (3,1):3 (3,2):4 (3,3):4
  R: (0,0):t=0 (0,1):t=0 (0,2):t=0 (1,0):t=0 (1,1):t=0 (1,2):t=0 (2,0):t=1 (2,1):t=1 (2,2):t=1
  R (deg 3): (0,3):0 (1,3):0 (2,3):1 (3,0):3 (3,1):3 (3,2):3 (3,3):3

--- Target cell C' at depth d = 3 inside C (testing all 64 words w) ---
  P: (0,0):t=0 (0,1):t=0 (0,2):t=1 (1,0):t=0 (1,1):t=0 (1,2):t=1 (2,0):t=1 (2,1):t=1 (2,2):t=2
  P (deg 3): (0,3):1 (1,3):1 (2,3):2 (3,0):3 (3,1):3 (3,2):4 (3,3):4
  R: (0,0):t=0 (0,1):t=0 (0,2):t=0 (1,0):t=0 (1,1):t=0 (1,2):t=0 (2,0):t=1 (2,1):t=1 (2,2):t=1
  R (deg 3): (0,3):0 (1,3):0 (2,3):1 (3,0):3 (3,1):3 (3,2):3 (3,3):3
```

Testing exact $\mathbb{Z}_{(2)}$-solvability (without modular truncation) of the depth-2 and depth-3 divisibility identities for $a, c \le 2$, and checking how higher sums $(a \ge 3$ or $c \ge 3)$ contract in 2-adic valuation across depths.

Worked for 1 minute 5 seconds

Ran Python script

Command Line Input:

```
$ python3 <<'PY'
import sys
sys.path.insert(0, "~/workspace/.scratch/eda74ed1-e710-4576-8c19-eabe6ee42572")
from core_verify import compute_child_state_map_b2, eval_comp
from bubble_modules import weight, v2, row_echelon_mod_2k
from fractions import Fraction
import sympy as sp

# Wait: let's check if sympy is installed, or use exact integer / Fraction arithmetic!
print("SymPy version:", sp.__version__)

# Part 1: Exact Q-span and Z_(2)-span check (NO mod truncation!) for d_obs = 4, 5 and d_cell = 2, 3, a,c <= 2
def check_exact_Q_and_Z2(d_obs=5, d_cell=3, target_max_ac=2):
    MAX_A = max(1 + d_obs, target_max_ac + d_cell)
    MAX_C = max(d_obs, target_max_ac + d_cell)
    sym = compute_child_state_map_b2(MAX_A, MAX_C)
    all_vars = [(kind, a, c) for kind in ('P', 'R') for a in range(MAX_A + 1) for c in range(MAX_C + 1)]
    vidx = {u: i for i, u in enumerate(all_vars)}
    NV = len(all_vars)

    trans = {}
    for e in (0, 1):
        for f in (0, 1):
            t_ef = {}
            for u, comp in sym.items():
                expr = eval_comp(comp, e, f)
                t_ef[vidx[u]] = [(vidx[v], coeff) for v, coeff in expr.items() if v in vidx and coeff != 0]
            trans[(e, f)] = t_ef

    def pullback(rd, e, f):
        t_ef = trans[(e, f)]
        out = {}
        for ui, coeff in rd.items():
            for vi, c2 in t_ef[ui]:
                nv = out.get(vi, 0) + coeff * c2
                if nv:
                    out[vi] = nv
                elif vi in out:
                    del out[vi]
        return out

    # Collect ALL exact integer rows of {P(w), T_0(w)} for |w| <= d_obs
    # Keep track of which variables actually appear!
    # Wait: how many rows at d_obs <= 5? 2 * (1 + 4 + 16 + 64 + 256 + 1024) = 2730 rows, NV = 2*7*6 = 84 cols!
    # First reduce over Q to check rank, and also find exact Z_(2) lattice (using exact 2-adic HNF / SNF over Z)!
    obs_by_depth = {0: [
        {vidx[('P', 0, 0)]: 1},
        {vidx[('R', 0, 0)]: 1, vidx[('P', 1, 0)]: 1}
    ]}
    for d in range(1, d_obs + 1):
        cur = []
        for rd in obs_by_depth[d - 1]:
            for e in (0, 1):
                for f in (0, 1):
                    cur.append(pullback(rd, e, f))
        obs_by_depth[d] = cur

    # Build exact Z_(2) row-echelon basis (over Q, where every pivot is normalized to 2^t with t minimal,
    # keeping EXACT Fractions with odd denominators!).
    # WAIT A SECOND! Exact row-echelon over the DVR Z_(2) is IDENTICAL to Gaussian elimination over Z_(2):
    # Every nonzero rational q = 2^v * (odd/odd) has unique 2-adic valuation v = v2(num) - v2(den)!
    # In any column c, pick the row with MINIMUM v2(entry[c]) as the pivot (invert the odd unit in Z_(2)!),
    # and eliminate column c from all other rows!
    # Because Z_(2) is a PID (in fact a Euclidean domain with norm v2!), this produces an EXACT Z_(2)-basis
    # of the Z_(2)-module generated by all rows — ZERO truncation, 100% PROVED OVER Z_(2)!!
    def v2_frac(q):
        if q == 0:
            return 10**9
        return v2(abs(q.numerator)) - v2(q.denominator)

    def dvr_echelon_Z2(int_rows):
        """
        Exact row-echelon basis over the discrete valuation ring Z_(2) (rationals with odd denominator).
        Every row in pivots is an exact Z_(2)-linear combination of int_rows!
        """
        pivots = {}  # col -> (t, dict col->Fraction) where row[col] == 2^t (or Fraction(1<<t) if t>=0)
        for r in int_rows:
            # Convert to Fraction dict
            cur = {c: Fraction(val) for c, val in r.items() if val != 0}
            while cur:
                c = min(cur.keys())
                val = cur[c]
                t = v2_frac(val)
                # Normalize cur by dividing by odd part of val so cur[c] = 2^t
                # odd_part = val / 2^t
                pow2 = Fraction(1 << t) if t >= 0 else Fraction(1, 1 << (-t))
                unit = val / pow2  # has v2(unit) == 0 -> invertible in Z_(2)!
                inv_unit = Fraction(1) / unit
                cur = {k: v * inv_unit for k, v in cur.items()}
                if c not in pivots:
                    pivots[c] = (t, cur)
                    break
                else:
                    pt, prow = pivots[c]
                    if t < pt:
                        # Swap cur into pivots[c], continue reducing old prow!
                        pivots[c] = (t, cur)
                        factor = Fraction(1 << (pt - t))  # integer power of 2 in Z_(2)!
                        nxt = dict(prow)
                        for k, v in cur.items():
                            nv = nxt.get(k, Fraction(0)) - factor * v
                            if nv != 0:
                                nxt[k] = nv
                            elif k in nxt:
                                del nxt[k]
                        cur = nxt
                    else:
                        factor = Fraction(1 << (t - pt))  # integer power of 2 in Z_(2)!
                        nxt = dict(cur)
                        for k, v in prow.items():
                            nv = nxt.get(k, Fraction(0)) - factor * v
                            if nv != 0:
                                nxt[k] = nv
                            elif k in nxt:
                                del nxt[k]
                        cur = nxt
        return pivots

    def exact_min_t_Z2(rd, pivots):
        """
        Finds the EXACT minimum integer t (can be negative, 0, or positive, or None if not in Q-span!)
        such that 2^t * rd is in the Z_(2)-span of pivots!
        Proof: Since pivots is row-echelon over Z_(2) (and hence over Q),
        solving x * pivots = rd over Q gives a UNIQUE rational coordinate vector x (if rd is in Q-span).
        Then 2^t * rd is in Z_(2)-span <=> 2^t * x has all entries in Z_(2) <=> t >= -min_i v2(x_i)!!
        """
        cur = {c: Fraction(val) for c, val in rd.items() if val != 0}
        min_v2_x = 10**9
        while cur:
            c = min(cur.keys())
            if c not in pivots:
                return None  # NOT even in Q-span!
            pt, prow = pivots[c]
            val = cur[c]
            # Need multiplier x_c such that x_c * 2^pt = val => x_c = val / 2^pt
            pow2 = Fraction(1 << pt) if pt >= 0 else Fraction(1, 1 << (-pt))
            xc = val / pow2
            vx = v2_frac(xc)
            if vx < min_v2_x:
                min_v2_x = vx
            nxt = dict(cur)
            for k, v in prow.items():
                nv = nxt.get(k, Fraction(0)) - xc * v
                if nv != 0:
                    nxt[k] = nv
                elif k in nxt:
                    del nxt[k]
            cur = nxt
        if min_v2_x == 10**9:
            return 0
        return max(0, -min_v2_x)

    # Compute exact Z_(2) echelon for d_obs = 2, 3, 4, 5!
    cum_rows = []
    pivots_by_dobs = {}
    for d in range(d_obs + 1):
        cum_rows.extend(obs_by_depth[d])
        pivots_by_dobs[d] = dvr_echelon_Z2(cum_rows)
        print(f"Exact Z_(2) rank for obs(depth <= {d}): {len(pivots_by_dobs[d])} / {NV} vars")

    # Test targets at d_cell = 0, 1, 2, 3 against d_obs = 4 and d_obs = 5!
    for dobs_test in (4, 5):
        print(f"\n=== EXACT Z_(2) (ODD DENOMINATOR, NO MOD TRUNCATION) against obs(depth <= {dobs_test}) ===")
        piv = pivots_by_dobs[dobs_test]
        for d in (0, 1, 2, 3):
            words = [()]
            for _ in range(d):
                words = [w + ((e, f),) for w in words for e in (0, 1) for f in (0, 1)]
            print(f"  Depth d = {d} ({len(words)} cells):")
            for kind in ('P', 'R'):
                items = []
                for a in range(target_max_ac + 1):
                    for c in range(target_max_ac + 1):
                        target = (kind, a, c)
                        worst_t = -1
                        in_Q = True
                        for w in words:
                            rd = {vidx[target]: 1}
                            for (e, f) in reversed(w):
                                rd = pullback(rd, e, f)
                            t = exact_min_t_Z2(rd, piv)
                            if t is None:
                                in_Q = False
                                break
                            if t > worst_t:
                                worst_t = t
                        items.append(f"({a},{c}):{'NO_Q' if not in_Q else worst_t}")
                print(f"    {kind}: " + " ".join(items))

check_exact_Q_and_Z2(d_obs=5, d_cell=3, target_max_ac=2)
PY
```

Command Line Output:

```
SymPy version: 1.14.0
Exact Z_(2) rank for obs(depth <= 0): 2 / 84 vars
Exact Z_(2) rank for obs(depth <= 1): 6 / 84 vars
Exact Z_(2) rank for obs(depth <= 2): 12 / 84 vars
Exact Z_(2) rank for obs(depth <= 3): 20 / 84 vars
Exact Z_(2) rank for obs(depth <= 4): 30 / 84 vars
Exact Z_(2) rank for obs(depth <= 5): 42 / 84 vars

=== EXACT Z_(2) (ODD DENOMINATOR, NO MOD TRUNCATION) against obs(depth <= 4) ===
  Depth d = 0 (1 cells):
    P: (0,0):0 (0,1):0 (0,2):1 (1,0):NO_Q (1,1):NO_Q (1,2):NO_Q (2,0):NO_Q (2,1):NO_Q (2,2):NO_Q
    R: (0,0):NO_Q (0,1):NO_Q (0,2):NO_Q (1,0):NO_Q (1,1):NO_Q (1,2):NO_Q (2,0):NO_Q (2,1):NO_Q (2,2):NO_Q
  Depth d = 1 (4 cells):
    P: (0,0):0 (0,1):0 (0,2):1 (1,0):0 (1,1):0 (1,2):1 (2,0):1 (2,1):NO_Q (2,2):NO_Q
    R: (0,0):0 (0,1):0 (0,2):0 (1,0):0 (1,1):NO_Q (1,2):NO_Q (2,0):1 (2,1):NO_Q (2,2):NO_Q
  Depth d = 2 (16 cells):
    P: (0,0):0 (0,1):0 (0,2):1 (1,0):0 (1,1):0 (1,2):1 (2,0):1 (2,1):1 (2,2):2
    R: (0,0):0 (0,1):0 (0,2):0 (1,0):0 (1,1):0 (1,2):0 (2,0):1 (2,1):1 (2,2):NO_Q
  Depth d = 3 (64 cells):
    P: (0,0):0 (0,1):0 (0,2):NO_Q (1,0):0 (1,1):0 (1,2):NO_Q (2,0):1 (2,1):1 (2,2):NO_Q
    R: (0,0):0 (0,1):0 (0,2):0 (1,0):0 (1,1):0 (1,2):0 (2,0):1 (2,1):1 (2,2):1

=== EXACT Z_(2) (ODD DENOMINATOR, NO MOD TRUNCATION) against obs(depth <= 5) ===
  Depth d = 0 (1 cells):
    P: (0,0):0 (0,1):0 (0,2):1 (1,0):NO_Q (1,1):NO_Q (1,2):NO_Q (2,0):NO_Q (2,1):NO_Q (2,2):NO_Q
    R: (0,0):NO_Q (0,1):NO_Q (0,2):NO_Q (1,0):NO_Q (1,1):NO_Q (1,2):NO_Q (2,0):NO_Q (2,1):NO_Q (2,2):NO_Q
  Depth d = 1 (4 cells):
    P: (0,0):0 (0,1):0 (0,2):1 (1,0):0 (1,1):0 (1,2):1 (2,0):1 (2,1):NO_Q (2,2):NO_Q
    R: (0,0):0 (0,1):0 (0,2):0 (1,0):0 (1,1):NO_Q (1,2):NO_Q (2,0):1 (2,1):NO_Q (2,2):NO_Q
  Depth d = 2 (16 cells):
    P: (0,0):0 (0,1):0 (0,2):1 (1,0):0 (1,1):0 (1,2):1 (2,0):1 (2,1):1 (2,2):2
    R: (0,0):0 (0,1):0 (0,2):0 (1,0):0 (1,1):0 (1,2):0 (2,0):1 (2,1):1 (2,2):NO_Q
  Depth d = 3 (64 cells):
    P: (0,0):0 (0,1):0 (0,2):1 (1,0):0 (1,1):0 (1,2):1 (2,0):1 (2,1):1 (2,2):2
    R: (0,0):0 (0,1):0 (0,2):0 (1,0):0 (1,1):0 (1,2):0 (2,0):1 (2,1):1 (2,2):1
```

Computing the exact observable quotients $\overline{K}_{1 \to 2}$ ($2^{11}$ states) and $\overline{K}_{2 \to 3}$ ($2^{12}$ states) to classify every $2^1$- and $2^2$-bubble state by exact absorption probability, and measuring the image rank of $L_w(\overline{K}_{1 \to 3})$ and $L_w(\overline{K}_{2 \to 4})$.

Worked for 58 seconds

Wrote exhaustive_j1_j2.py+284−0

File content:

+Added: """

+Added: Exhaustive exact analysis of:

+Added: 1. K_{1 -> 2} (all mod-2 bubbles viewed mod 4): 2^11 = 2048 states.

+Added: 2. K_{2 -> 3} (all mod-4 bubbles viewed mod 8): 2^12 = 4096 states.

+Added: 3. Structure of B_1, B_2, B_3, B_4 and image sizes of L_w(K_{j -> j+2}) for j=1,2.

+Added: """

+Added: import sys

+Added: from collections import deque, Counter

+Added: sys.path.insert(0, "~/workspace/.scratch/eda74ed1-e710-4576-8c19-eabe6ee42572")

+Added: from core_verify import compute_child_state_map_b2, eval_comp

+Added: from bubble_modules import weight, v2, get_basis_for_j, row_echelon_mod_2k, compute_bubble_module, solve_kernel_from_howell

+Added:

+Added: def get_raw_C_matrices(j):

+Added:     basis = get_basis_for_j(j)

+Added:     idx = {u: i for i, u in enumerate(basis)}

+Added:     N = len(basis)

+Added:     mod = 1 << j

+Added:     max_ac = max(max(u[1], u[2]) for u in basis)

+Added:     sym = compute_child_state_map_b2(max_ac, max_ac)

+Added:     C_dict = {}

+Added:     for e in (0, 1):

+Added:         for f in (0, 1):

+Added:             C = [[0] * N for _ in range(N)]

+Added:             for i, u in enumerate(basis):

+Added:                 expr = eval_comp(sym[u], e, f)

+Added:                 for v, coeff in expr.items():

+Added:                     if v in idx:

+Added:                         C[i][idx[v]] = coeff % mod

+Added:             C_dict[(e, f)] = C

+Added:     return basis, idx, C_dict

+Added:

+Added: def extract_kernel_generators_mod_2k(howell, ncols, k):

+Added:     """

+Added:     Given Howell form of A y === 0 (mod 2^k), wait: we want a canonical set of coordinates

+Added:     for the quotient group (Z/2^k)^ncols / ker(A), OR explicit generators of ker(A) in (Z/2^k)^ncols!

+Added:     Let's do it via exact integer Smith Normal Form (or exact column/row reduction over Z)!

+Added:     Wait: even simpler and 100% EXACT:

+Added:     The quotient (Z/2^k)^N / ker(A) is isomorphic to Im(A) <= (Z/2^k)^M!

+Added:     Better yet: let's compute the EXACT integer Hermite Normal Form of the lattice:

+Added:       Lambda = { y in Z^N : A y === 0 (mod 2^k) }!

+Added:     How? A y === 0 (mod 2^k) <=> there exists z in Z^M such that A y + 2^k z = 0.

+Added:     Equivalently, Lambda = (row-span(A) + 2^k Z^N)^* (the dual lattice scaled by 2^k)!

+Added:     Let's check! If H is the upper-triangular integer HNF of the rows of A together with 2^k I_N:

+Added:       H is N x N upper-triangular integer matrix with det(H) = |Z^N / (row-span(A) + 2^k Z^N)|!

+Added:       Then (2^k H^{-T}) is an EXACT INTEGER BASIS of the solution lattice Lambda = {y in Z^N : A y === 0 mod 2^k}!!

+Added:     PROOF:

+Added:       y in Lambda <=> H y in 2^k Z^N  (since rows of H generate row-span(A) + 2^k Z^N over Z!)

+Added:                   <=> H y = 2^k u for some u in Z^N

+Added:                   <=> y = 2^k H^{-1} u !!

+Added:     HOLD ON! CHECK THAT!

+Added:     Rows of H generate row-span(A) + 2^k Z^N over Z!

+Added:     Wait: since H is upper triangular, H^{-1} is upper triangular, and 2^k H^{-1} is an EXACT INTEGER MATRIX

+Added:     (because 2^k Z^N is contained in the row-span of H, so 2^k e_i = w_i^T H for integer vector w_i,

+Added:     meaning 2^k H^{-1} has INTEGER entries!!)!

+Added:     Let's verify that in code! Every column of G = 2^k H^{-1} is an integer vector satisfying H * G = 2^k I_N,

+Added:     so A * G === 0 (mod 2^k), AND EVERY y in Z^N with A y === 0 (mod 2^k) is an integer linear combination of columns of G!!

+Added:     AND: The map y |-> H y mod 2^k is an isomorphism from Z^N / Lambda onto a subgroup of (Z/2^k)^N!

+Added:     In fact, if H has diagonal entries 2^{t_0}, 2^{t_1}, ..., 2^{t_{N-1}}, then for any y in Z^N,

+Added:     the residual vector r = (H y) mod 2^k has r_i divisible by 2^{t_i}, Wait: no, H_i . y can be ANY residue mod 2^k!

+Added:     Wait: if H is upper triangular with diagonal 2^{t_i}, then H y === 0 (mod 2^k) <=>

+Added:     starting from i = N-1 down to 0: 2^{t_i} y_i + sum_{j>i} H_{ij} y_j === 0 (mod 2^k),

+Added:     which means y_i is determined mod 2^{k - t_i} by (y_{i+1}, ..., y_{N-1})!

+Added:     So the EXACT free parameters of Lambda / 2^k Z^N are: for each i, y_i can be shifted by 2^{k - t_i} (giving 2^{t_i} choices)!

+Added:     WAIT A SECOND! That means:

+Added:       |Lambda / 2^k Z^N| = prod_i 2^{t_i} = 2^(sum t_i) = 2^(N*k - sum(k - t_i))!!

+Added:     AND G = 2^k H^{-1} gives an EXPLICIT Z-basis of Lambda (hence explicit generators of ker(A) mod 2^k)!!

+Added:     """

+Added:     mod = 1 << k

+Added:     # Build full N x N upper-triangular matrix H over Z with diagonal 2^t_c (t_c = k if c not in pivots)

+Added:     pmap = {c: (pt, prow) for c, pt, prow in howell}

+Added:     H = [[0] * ncols for _ in range(ncols)]

+Added:     for c in range(ncols):

+Added:         if c in pmap:

+Added:             pt, prow = pmap[c]

+Added:             H[c] = [x % mod for x in prow]

+Added:             assert H[c][c] == (1 << pt)

+Added:         else:

+Added:             H[c][c] = mod

+Added:

+Added:     # Verify Howell property: every row of H is in row-span(howell) + 2^k Z^N, and H is upper triangular!

+Added:     # Compute G = 2^k * H^{-1} by exact back-substitution!

+Added:     G = [[0] * ncols for _ in range(ncols)]

+Added:     for j_col in range(ncols):

+Added:         # Solve H * g = 2^k * e_{j_col}

+Added:         g = [0] * ncols

+Added:         for i in range(j_col, -1, -1):

+Added:             rhs = (mod if i == j_col else 0) - sum(H[i][m] * g[m] for m in range(i + 1, j_col + 1))

+Added:             assert rhs % H[i][i] == 0, f"Howell HNF check failed at i={i}, j={j_col}: rhs={rhs}, diag={H[i][i]}"

+Added:             g[i] = rhs // H[i][i]

+Added:         for i in range(ncols):

+Added:             G[i][j_col] = g[i] % mod

+Added:     # Return columns of G that are nonzero mod 2^k (generators of ker(A) in (Z/2^k)^ncols)

+Added:     # Also return H for canonical projection/membership!

+Added:     return H, G

+Added:

+Added: def analyze_one_step_transition_graph(j_from, j_to):

+Added:     """

+Added:     Builds the EXACT finite Markov chain on K_{j_from -> j_to} = ker(Sbar_{j_to} -> Sbar_{j_from})!

+Added:     Here:

+Added:     - Sbar_k = (Z / 2^k Z)^N / ker(A_k), where A_k are the bubble equations mod 2^k.

+Added:     - A state y in (Z / 2^{j_to} Z)^N represents an element of K_{j_from -> j_to} iff

+Added:       A_{j_from} y === 0 (mod 2^{j_from})!

+Added:     - Two states y1, y2 represent the SAME element of Sbar_{j_to} iff A_{j_to} (y1 - y2) === 0 (mod 2^{j_to}),

+Added:       i.e., iff H_{j_to} y1 === H_{j_to} y2 (mod 2^{j_to})!!

+Added:     WAIT A SECOND! CHECK THAT!

+Added:     Is y -> (H_{j_to} y mod 2^{j_to}) a 100% EXACT canonical fingerprint of the coset y + ker(A_{j_to}) in Sbar_{j_to}?!

+Added:     PROOF:

+Added:       H_{j_to} y1 === H_{j_to} y2 (mod 2^{j_to})

+Added:       <=> H_{j_to} (y1 - y2) === 0 (mod 2^{j_to})

+Added:       <=> y1 - y2 in ker(A_{j_to})!!

+Added:     AND since we want y in (Z/2^{j_to})^N satisfying A_{j_from} y === 0 (mod 2^{j_from}):

+Added:     Notice that any basis element u of S_{j_from} is ALSO a basis element of S_{j_to}!

+Added:     So we embed the equations of A_{j_from} (multiplied by 2^{j_to - j_from}) into (Z / 2^{j_to} Z)^{N_{j_to}}!

+Added:     Then:

+Added:       A_{j_from} y === 0 (mod 2^{j_from})  <=>  (2^{j_to - j_from} A_{j_from}) y === 0 (mod 2^{j_to})!

+Added:     Let H_from, G_from be the Howell HNF and kernel generator matrix of (2^{j_to - j_from} A_{j_from}) mod 2^{j_to}!

+Added:     Then EVERY y in K_{j_from -> j_to} is generated by the columns of G_from!

+Added:     AND we can enumerate ALL distinct states of Kbar_{j_from -> j_to} = { H_to * y mod 2^{j_to} : y in Im(G_from) }!

+Added:     WAIT A SECOND! Let's double check:

+Added:     Since each column g of G_from maps to a vector v = H_to * g mod 2^{j_to},

+Added:     we can just generate the finite abelian 2-group generated by {H_to * g mod 2^{j_to}} (via BFS/span)!

+Added:     AND for any representative y (stored alongside its canonical key key(y) = tuple(H_to * y mod 2^{j_to})),

+Added:     its 4 children are L_{e,f}(y) = C_{e,f} * y mod 2^{j_to}!!

+Added:     WAIT A MINUTE! CHECK THE DIRECTION OF C_{e,f}!!

+Added:     Earlier:

+Added:       For row pullback: (row * C_{e,f}) . y = row . (C_{e,f} * y)!

+Added:       Let's verify: C_{e,f}[u, v] = coeff of v in L_{e,f}(u)!

+Added:       So the new value of variable u at child (e, f) is:

+Added:         y'_u = sum_v C_{e,f}[u, v] * y_v  =>  y' = C_{e,f} * y !!

+Added:       YES!! Left-multiplying column vector y by C_{e,f} gives child state y'!!

+Added:     Wait: does C_{e,f} * y mod 2^{j_to} depend on variables v with w(v) >= j_to?!

+Added:     HOLD ON! CHECK THIS CAREFULLY!!

+Added:     If we compute y' = C_{e,f} * y mod 2^{j_to}, wait: for variable u with w(u) > 0,

+Added:     y'_u ONLY needs to be accurate mod 2^{j_to - w(u)}!

+Added:     AND for any v with w(v) >= j_to, its coefficient in y'_u has v2 >= w(v) - w(u) >= j_to - w(u),

+Added:     so dropping v with w(v) >= j_to changes y'_u ONLY by a multiple of 2^{j_to - w(u)}!

+Added:     AND every row of H_{j_to} has column u divisible by 2^{w(u)}!

+Added:     So changing y'_u by a multiple of 2^{j_to - w(u)} changes H_{j_to} * y' by a multiple of 2^{w(u)} * 2^{j_to - w(u)} = 2^{j_to} === 0 (mod 2^{j_to})!!

+Added:     BINGO!! SO H_{j_to} * (C_{e,f} * y) mod 2^{j_to} IS 100.00% EXACT WITH ZERO TRUNCATION ERROR!!

+Added:     """

+Added:     basis_from, _, howell_from, _, log2_S_from = compute_bubble_module(j_from)

+Added:     basis_to, weights_to, howell_to, _, log2_S_to = compute_bubble_module(j_to)

+Added:     N_to = len(basis_to)

+Added:     idx_to = {u: i for i, u in enumerate(basis_to)}

+Added:     mod_to = 1 << j_to

+Added:     shift = j_to - j_from

+Added:

+Added:     # Embed howell_from equations into N_to coords, multiplied by 2^shift mod 2^{j_to}

+Added:     emb_rows = []

+Added:     for _, _, r in howell_from:

+Added:         er = [0] * N_to

+Added:         for i, val in enumerate(r):

+Added:             if val:

+Added:                 er[idx_to[basis_from[i]]] = (val << shift) % mod_to

+Added:         emb_rows.append(er)

+Added:     howell_from_emb = row_echelon_mod_2k(emb_rows, N_to, j_to)

+Added:     H_from, G_from = extract_kernel_generators_mod_2k(howell_from_emb, N_to, j_to)

+Added:     H_to, G_to = extract_kernel_generators_mod_2k(howell_to, N_to, j_to)

+Added:

+Added:     _, _, C_dict = get_raw_C_matrices(j_to)

+Added:

+Added:     def mat_vec(M, v):

+Added:         return [sum(M[i][k] * v[k] for k in range(N_to)) % mod_to for i in range(N_to)]

+Added:

+Added:     def fingerprint(y):

+Added:         return tuple(mat_vec(H_to, y))

+Added:

+Added:     # Extract generators of Kbar_{j_from -> j_to}: columns of G_from

+Added:     gens = []

+Added:     for c in range(N_to):

+Added:         g = [G_from[r][c] for r in range(N_to)]

+Added:         fp = fingerprint(g)

+Added:         if any(fp):

+Added:             gens.append((fp, g))

+Added:

+Added:     # Compute exact group size of Kbar_{j_from -> j_to} by Howell on fingerprint vectors?

+Added:     # Better: just verify theoretical size = |Sbar_to| / |Sbar_from|!

+Added:     _, rs_from = solve_kernel_from_howell(howell_from, len(basis_from), j_from)

+Added:     _, rs_to = solve_kernel_from_howell(howell_to, N_to, j_to)

+Added:     expected_log2 = rs_to - rs_from

+Added:     print(f"\n=== Analyzing Kbar_{{{j_from} -> {j_to}}}: expected size = 2^{expected_log2} = {1 << expected_log2} ===")

+Added:     print(f"  Nonzero kernel generators in Sbar_{j_to}: {len(gens)}")

+Added:

+Added:     # Enumerate full finite abelian 2-group Kbar_{j_from -> j_to} (if expected_log2 <= 16)

+Added:     if expected_log2 <= 16:

+Added:         zero_fp = tuple([0] * N_to)

+Added:         states = {zero_fp: [0] * N_to}

+Added:         for gfp, gy in gens:

+Added:             # Add all multiples of (gfp, gy) to current states

+Added:             cur_items = list(states.items())

+Added:             for fp, y in cur_items:

+Added:                 nf, ny = fp, y

+Added:                 while True:

+Added:                     nf = tuple((nf[i] + gfp[i]) % mod_to for i in range(N_to))

+Added:                     if nf in states:

+Added:                         break

+Added:                     ny = [(ny[i] + gy[i]) % mod_to for i in range(N_to)]

+Added:                     states[nf] = ny

+Added:         assert len(states) == (1 << expected_log2), f"Mismatch: got {len(states)}, expected {1 << expected_log2}"

+Added:         print(f"  Enumerated ALL {len(states)} states of Kbar_{{{j_from} -> {j_to}}}!")

+Added:

+Added:         # Build exact transition graph (4 outgoing edges per state)

+Added:         fp_to_id = {fp: i for i, fp in enumerate(states.keys())}

+Added:         id_to_y = [None] * len(states)

+Added:         for fp, y in states.items():

+Added:             id_to_y[fp_to_id[fp]] = y

+Added:         zero_id = fp_to_id[zero_fp]

+Added:

+Added:         adj = [[0] * 4 for _ in range(len(states))]

+Added:         ef_list = [(0, 0), (0, 1), (1, 0), (1, 1)]

+Added:         for sid, y in enumerate(id_to_y):

+Added:             for idx_ef, ef in enumerate(ef_list):

+Added:                 y_child = mat_vec(C_dict[ef], y)

+Added:                 fp_child = fingerprint(y_child)

+Added:                 assert fp_child in fp_to_id, "Child escaped Kbar! Bug!"

+Added:                 adj[sid][idx_ef] = fp_to_id[fp_child]

+Added:

+Added:         # Compute exact Fate classification for j_to:

+Added:         # 1) Which states CAN reach zero_id (contain a 2^{j_to}-bubble)? Reverse BFS from zero_id!

+Added:         rev = [[] for _ in range(len(states))]

+Added:         for u in range(len(states)):

+Added:             for v in adj[u]:

+Added:                 rev[v].append(u)

+Added:

+Added:         can_reach_zero = [False] * len(states)

+Added:         can_reach_zero[zero_id] = True

+Added:         q = deque([zero_id])

+Added:         while q:

+Added:             u = q.popleft()

+Added:             for p in rev[u]:

+Added:                 if not can_reach_zero[p]:

+Added:                     can_reach_zero[p] = True

+Added:                     q.append(p)

+Added:

+Added:         # 2) Which states hit zero_id with probability 1 (a.e. point in a 2^{j_to}-bubble)?

+Added:         # In a finite Markov chain, p(u) = 1 <=> u CANNOT reach ANY state with p(v) = 0 (i.e. not can_reach_zero)!

+Added:         # PROOF: Every finite Markov chain enters a bottom SCC (closed communicating class) with prob 1.

+Added:         # The absorbing state {zero_id} is the ONLY bottom SCC inside {can_reach_zero}?

+Added:         # WAIT A SECOND! CHECK THAT! Could there be a closed communicating class C of NON-ZERO states

+Added:         # that can NEVER reach zero_id? YES — every state in such a class has can_reach_zero == False!

+Added:         # Wait: could a state with can_reach_zero == True stay in non-zero states forever with positive prob?

+Added:         # NO! Because from EVERY state with can_reach_zero == True, there is a path of length <= |S| to zero_id,

+Added:         # which has probability >= (1/4)^{|S|} > 0!

+Added:         # Wait: if u can ONLY reach states that have can_reach_zero == True, then from every reachable state

+Added:         # there is a >= (1/4)^{|S|} chance to hit zero_id within |S| steps, so by Borel-Cantelli / finite MC theory,

+Added:         # p(u) = 1!

+Added:         # Conversely, if u can reach some v with can_reach_zero[v] == False, then with positive prob u enters v

+Added:         # and then NEVER hits zero_id, so p(u) < 1!

+Added:         # THEREFORE:

+Added:         #   p(u) == 0  <=>  not can_reach_zero[u]

+Added:         #   p(u) == 1  <=>  u cannot reach any state with (not can_reach_zero)

+Added:         #   0 < p(u) < 1 <=> can_reach_zero[u] AND u can reach some state with (not can_reach_zero)!!

+Added:         can_reach_dead = [not x for x in can_reach_zero]

+Added:         q = deque([u for u in range(len(states)) if can_reach_dead[u]])

+Added:         while q:

+Added:             u = q.popleft()

+Added:             for p in rev[u]:

+Added:                 if not can_reach_dead[p]:

+Added:                     can_reach_dead[p] = True

+Added:                     q.append(p)

+Added:

+Added:         # Classify every state!

+Added:         fate = []

+Added:         for u in range(len(states)):

+Added:             if not can_reach_zero[u]:

+Added:                 fate.append("NO_BUBBLE (p=0)")

+Added:             elif not can_reach_dead[u]:

+Added:                 fate.append("AE_BUBBLE (p=1)")

+Added:             else:

+Added:                 fate.append("MIXED (0<p<1)")

+Added:

+Added:         print("  State fate counts at depth d=0:", Counter(fate))

+Added:

+Added:         # Now track the set of reachable states at depth d = 0, 1, 2, 3, 4, 5 starting from ALL states!

+Added:         cur_set = set(range(len(states)))

+Added:         for d in range(6):

+Added:             c = Counter(fate[u] for u in cur_set)

+Added:             print(f"    depth d={d}: |image|={len(cur_set):5d} | {dict(c)}")

+Added:             cur_set = {adj[u][i] for u in cur_set for i in range(4)}

+Added:

+Added:         return states, adj, fate, zero_id

+Added:

+Added: analyze_one_step_transition_graph(1, 2)

+Added: analyze_one_step_transition_graph(2, 3)

Ran exhaustive_j1_j2.py

Command Line Input:

```
$ python3 -u ~/workspace/.scratch/eda74ed1-e710-4576-8c19-eabe6ee42572/exhaustive_j1_j2.py
```

Command Line Output:

```

=== Analyzing Kbar_{1 -> 2}: expected size = 2^11 = 2048 ===
  Nonzero kernel generators in Sbar_2: 13
  Enumerated ALL 2048 states of Kbar_{1 -> 2}!
  State fate counts at depth d=0: Counter({'AE_BUBBLE (p=1)': 2048})
    depth d=0: |image|= 2048 | {'AE_BUBBLE (p=1)': 2048}
    depth d=1: |image|=  348 | {'AE_BUBBLE (p=1)': 348}
    depth d=2: |image|=  155 | {'AE_BUBBLE (p=1)': 155}
    depth d=3: |image|=  145 | {'AE_BUBBLE (p=1)': 145}
    depth d=4: |image|=  145 | {'AE_BUBBLE (p=1)': 145}
    depth d=5: |image|=  145 | {'AE_BUBBLE (p=1)': 145}

=== Analyzing Kbar_{2 -> 3}: expected size = 2^12 = 4096 ===
  Nonzero kernel generators in Sbar_3: 15
  Enumerated ALL 4096 states of Kbar_{2 -> 3}!
  State fate counts at depth d=0: Counter({'AE_BUBBLE (p=1)': 2048, 'NO_BUBBLE (p=0)': 2048})
    depth d=0: |image|= 4096 | {'AE_BUBBLE (p=1)': 2048, 'NO_BUBBLE (p=0)': 2048}
    depth d=1: |image|=  696 | {'AE_BUBBLE (p=1)': 348, 'NO_BUBBLE (p=0)': 348}
    depth d=2: |image|=  318 | {'AE_BUBBLE (p=1)': 155, 'NO_BUBBLE (p=0)': 163}
    depth d=3: |image|=  296 | {'AE_BUBBLE (p=1)': 145, 'NO_BUBBLE (p=0)': 151}
    depth d=4: |image|=  296 | {'AE_BUBBLE (p=1)': 145, 'NO_BUBBLE (p=0)': 151}
    depth d=5: |image|=  296 | {'AE_BUBBLE (p=1)': 145, 'NO_BUBBLE (p=0)': 151}
```

Identifying the exact invariant separating `AE_BUBBLE` from `NO_BUBBLE` in $\overline{K}_{2 \to 3}$, analyzing the full $j = 1$ lift $\overline{K}_{1 \to 3}$, and exhaustively enumerating all $2^{17} = 131{,}072$ states of $\overline{K}_{3 \to 4}$.

Worked for 55 seconds

Wrote analyze_k23_k34.py+149−0

File content:

+Added: """

+Added: 1. Inspect exact structure of AE_BUBBLE vs NO_BUBBLE in Kbar_{2->3} (is it a single linear bit z = X^2 Y^2 P mod 2?).

+Added: 2. Exhaustively analyze Kbar_{3->4} (2^17 = 131,072 states) for AE_BUBBLE / NO_BUBBLE / MIXED at every depth d=0..5!

+Added: 3. Analyze Kbar_{1->3} completely: exact minimal D(1), and check whether D(1) = 1 or something else!

+Added: """

+Added: import sys

+Added: from collections import deque, Counter

+Added: sys.path.insert(0, "~/workspace/.scratch/eda74ed1-e710-4576-8c19-eabe6ee42572")

+Added: from core_verify import compute_child_state_map_b2, eval_comp

+Added: from bubble_modules import weight, v2, get_basis_for_j, row_echelon_mod_2k, compute_bubble_module, solve_kernel_from_howell

+Added: from exhaustive_j1_j2 import get_raw_C_matrices, extract_kernel_generators_mod_2k

+Added:

+Added: def analyze_kbar_full(j_from, j_to, check_z_bit=False):

+Added:     basis_from, _, howell_from, _, _ = compute_bubble_module(j_from)

+Added:     basis_to, weights_to, howell_to, _, _ = compute_bubble_module(j_to)

+Added:     N_to = len(basis_to)

+Added:     idx_to = {u: i for i, u in enumerate(basis_to)}

+Added:     mod_to = 1 << j_to

+Added:     shift = j_to - j_from

+Added:

+Added:     emb_rows = []

+Added:     for _, _, r in howell_from:

+Added:         er = [0] * N_to

+Added:         for i, val in enumerate(r):

+Added:             if val:

+Added:                 er[idx_to[basis_from[i]]] = (val << shift) % mod_to

+Added:         emb_rows.append(er)

+Added:     howell_from_emb = row_echelon_mod_2k(emb_rows, N_to, j_to)

+Added:     H_from, G_from = extract_kernel_generators_mod_2k(howell_from_emb, N_to, j_to)

+Added:     H_to, G_to = extract_kernel_generators_mod_2k(howell_to, N_to, j_to)

+Added:

+Added:     _, _, C_dict = get_raw_C_matrices(j_to)

+Added:

+Added:     # Speed up fingerprint & matrix-vector using sparse rows!

+Added:     H_to_sp = [[(k, H_to[i][k]) for k in range(N_to) if H_to[i][k]] for i in range(N_to)]

+Added:     C_sp = {}

+Added:     for ef, M in C_dict.items():

+Added:         C_sp[ef] = [[(k, M[i][k]) for k in range(N_to) if M[i][k]] for i in range(N_to)]

+Added:

+Added:     def fp_of(y):

+Added:         return tuple(sum(c * y[k] for k, c in row) % mod_to for row in H_to_sp)

+Added:

+Added:     def step_y(y, ef):

+Added:         return [sum(c * y[k] for k, c in row) % mod_to for row in C_sp[ef]]

+Added:

+Added:     gens = []

+Added:     for c in range(N_to):

+Added:         g = [G_from[r][c] for r in range(N_to)]

+Added:         fp = fp_of(g)

+Added:         if any(fp):

+Added:             gens.append((fp, g))

+Added:

+Added:     _, rs_from = solve_kernel_from_howell(howell_from, len(basis_from), j_from)

+Added:     _, rs_to = solve_kernel_from_howell(howell_to, N_to, j_to)

+Added:     expected_log2 = rs_to - rs_from

+Added:     print(f"\n=== Kbar_{{{j_from} -> {j_to}}}: size = 2^{expected_log2} = {1 << expected_log2} ===")

+Added:

+Added:     # Wait: even faster group enumeration + compact integer IDs!

+Added:     zero_fp = tuple([0] * N_to)

+Added:     states = {zero_fp: [0] * N_to}

+Added:     for gfp, gy in gens:

+Added:         if gfp in states:

+Added:             continue

+Added:         cur_items = list(states.items())

+Added:         for fp, y in cur_items:

+Added:             nf, ny = fp, y

+Added:             while True:

+Added:                 nf = tuple((nf[i] + gfp[i]) % mod_to for i in range(N_to))

+Added:                 if nf in states:

+Added:                     break

+Added:                 ny = [(ny[i] + gy[i]) % mod_to for i in range(N_to)]

+Added:                 states[nf] = ny

+Added:     assert len(states) == (1 << expected_log2)

+Added:     nS = len(states)

+Added:     fp_to_id = {fp: i for i, fp in enumerate(states.keys())}

+Added:     id_to_y = [None] * nS

+Added:     for fp, y in states.items():

+Added:         id_to_y[fp_to_id[fp]] = y

+Added:     zero_id = fp_to_id[zero_fp]

+Added:

+Added:     # Build adjacency

+Added:     ef_list = [(0, 0), (0, 1), (1, 0), (1, 1)]

+Added:     adj = [[0] * 4 for _ in range(nS)]

+Added:     rev = [[] for _ in range(nS)]

+Added:     for sid, y in enumerate(id_to_y):

+Added:         for idx_ef, ef in enumerate(ef_list):

+Added:             yc = step_y(y, ef)

+Added:             cid = fp_to_id[fp_of(yc)]

+Added:             adj[sid][idx_ef] = cid

+Added:             rev[cid].append(sid)

+Added:

+Added:     # Reverse BFS from zero_id

+Added:     can_reach_zero = [False] * nS

+Added:     can_reach_zero[zero_id] = True

+Added:     q = deque([zero_id])

+Added:     while q:

+Added:         u = q.popleft()

+Added:         for p in rev[u]:

+Added:             if not can_reach_zero[p]:

+Added:                 can_reach_zero[p] = True

+Added:                 q.append(p)

+Added:

+Added:     can_reach_dead = [not x for x in can_reach_zero]

+Added:     q = deque([u for u in range(nS) if can_reach_dead[u]])

+Added:     while q:

+Added:         u = q.popleft()

+Added:         for p in rev[u]:

+Added:             if not can_reach_dead[p]:

+Added:                 can_reach_dead[p] = True

+Added:                 q.append(p)

+Added:

+Added:     fate = [0] * nS  # 0=NO_BUBBLE, 1=AE_BUBBLE, 2=MIXED

+Added:     for u in range(nS):

+Added:         if not can_reach_zero[u]:

+Added:             fate[u] = 0

+Added:         elif not can_reach_dead[u]:

+Added:             fate[u] = 1

+Added:         else:

+Added:             fate[u] = 2

+Added:

+Added:     names = {0: 'NO_BUBBLE', 1: 'AE_BUBBLE', 2: 'MIXED'}

+Added:     print("  d=0:", {names[k]: v for k, v in Counter(fate).items()})

+Added:

+Added:     if check_z_bit and ('P', 2, 2) in idx_to:

+Added:         p22_i = idx_to[('P', 2, 2)]

+Added:         # Check correlation of fate with P(2,2) mod 2 (or 2^(j_from-2)?)

+Added:         corr = Counter((id_to_y[u][p22_i] % 2, names[fate[u]]) for u in range(nS))

+Added:         print("  Correlation (P(2,2) mod 2, fate):", dict(corr))

+Added:         # Also check if AE_BUBBLE is exactly 2^(j_from - 1) * ... or check P(2,2) mod 2^(j_to - 2)

+Added:         if j_from == 2 and j_to == 3:

+Added:             # Check what linear combination of y predicts fate[u]!

+Added:             for u_var in basis_to:

+Added:                 ui = idx_to[u_var]

+Added:                 c_mod2 = Counter((id_to_y[u][ui] % 2, fate[u]) for u in range(nS))

+Added:                 if len(c_mod2) == 2:

+Added:                     print(f"    PERFECT 1-VAR PREDICTOR mod 2: {u_var} -> {dict(c_mod2)}")

+Added:

+Added:     cur_set = set(range(nS))

+Added:     for d in range(1, 7):

+Added:         cur_set = {adj[u][i] for u in cur_set for i in range(4)}

+Added:         c = Counter(fate[u] for u in cur_set)

+Added:         print(f"  d={d}: |img|={len(cur_set):6d} | " + str({names[k]: v for k, v in c.items()}))

+Added:         if d >= 2 and c.get(2, 0) == 0 and len(cur_set) == len({adj[u][i] for u in cur_set for i in range(4)}):

+Added:             break

+Added:

+Added:     return basis_to, idx_to, id_to_y, adj, fate, fp_to_id

+Added:

+Added: analyze_kbar_full(2, 3, check_z_bit=True)

+Added: analyze_kbar_full(3, 4, check_z_bit=True)

Ran analyze_k23_k34.py

Command Line Input:

```
$ python3 -u ~/workspace/.scratch/eda74ed1-e710-4576-8c19-eabe6ee42572/analyze_k23_k34.py
```

Command Line Output:

```

=== Analyzing Kbar_{1 -> 2}: expected size = 2^11 = 2048 ===
  Nonzero kernel generators in Sbar_2: 13
  Enumerated ALL 2048 states of Kbar_{1 -> 2}!
  State fate counts at depth d=0: Counter({'AE_BUBBLE (p=1)': 2048})
    depth d=0: |image|= 2048 | {'AE_BUBBLE (p=1)': 2048}
    depth d=1: |image|=  348 | {'AE_BUBBLE (p=1)': 348}
    depth d=2: |image|=  155 | {'AE_BUBBLE (p=1)': 155}
    depth d=3: |image|=  145 | {'AE_BUBBLE (p=1)': 145}
    depth d=4: |image|=  145 | {'AE_BUBBLE (p=1)': 145}
    depth d=5: |image|=  145 | {'AE_BUBBLE (p=1)': 145}

=== Analyzing Kbar_{2 -> 3}: expected size = 2^12 = 4096 ===
  Nonzero kernel generators in Sbar_3: 15
  Enumerated ALL 4096 states of Kbar_{2 -> 3}!
  State fate counts at depth d=0: Counter({'AE_BUBBLE (p=1)': 2048, 'NO_BUBBLE (p=0)': 2048})
    depth d=0: |image|= 4096 | {'AE_BUBBLE (p=1)': 2048, 'NO_BUBBLE (p=0)': 2048}
    depth d=1: |image|=  696 | {'AE_BUBBLE (p=1)': 348, 'NO_BUBBLE (p=0)': 348}
    depth d=2: |image|=  318 | {'AE_BUBBLE (p=1)': 155, 'NO_BUBBLE (p=0)': 163}
    depth d=3: |image|=  296 | {'AE_BUBBLE (p=1)': 145, 'NO_BUBBLE (p=0)': 151}
    depth d=4: |image|=  296 | {'AE_BUBBLE (p=1)': 145, 'NO_BUBBLE (p=0)': 151}
    depth d=5: |image|=  296 | {'AE_BUBBLE (p=1)': 145, 'NO_BUBBLE (p=0)': 151}

=== Kbar_{2 -> 3}: size = 2^12 = 4096 ===
  d=0: {'AE_BUBBLE': 2048, 'NO_BUBBLE': 2048}
  Correlation (P(2,2) mod 2, fate): {(0, 'AE_BUBBLE'): 2048, (1, 'NO_BUBBLE'): 2048}
    PERFECT 1-VAR PREDICTOR mod 2: ('P', 0, 0) -> {(0, 1): 2048, (0, 0): 2048}
    PERFECT 1-VAR PREDICTOR mod 2: ('P', 0, 1) -> {(0, 1): 2048, (0, 0): 2048}
    PERFECT 1-VAR PREDICTOR mod 2: ('P', 1, 0) -> {(0, 1): 2048, (0, 0): 2048}
    PERFECT 1-VAR PREDICTOR mod 2: ('P', 1, 1) -> {(0, 1): 2048, (0, 0): 2048}
    PERFECT 1-VAR PREDICTOR mod 2: ('R', 0, 0) -> {(0, 1): 2048, (0, 0): 2048}
    PERFECT 1-VAR PREDICTOR mod 2: ('R', 0, 1) -> {(0, 1): 2048, (0, 0): 2048}
    PERFECT 1-VAR PREDICTOR mod 2: ('P', 0, 2) -> {(0, 1): 2048, (0, 0): 2048}
    PERFECT 1-VAR PREDICTOR mod 2: ('P', 1, 2) -> {(0, 1): 2048, (0, 0): 2048}
    PERFECT 1-VAR PREDICTOR mod 2: ('P', 2, 0) -> {(0, 1): 2048, (0, 0): 2048}
    PERFECT 1-VAR PREDICTOR mod 2: ('P', 2, 1) -> {(0, 1): 2048, (0, 0): 2048}
    PERFECT 1-VAR PREDICTOR mod 2: ('R', 0, 2) -> {(0, 1): 2048, (0, 0): 2048}
    PERFECT 1-VAR PREDICTOR mod 2: ('R', 1, 0) -> {(0, 1): 2048, (0, 0): 2048}
    PERFECT 1-VAR PREDICTOR mod 2: ('R', 1, 1) -> {(0, 1): 2048, (0, 0): 2048}
    PERFECT 1-VAR PREDICTOR mod 2: ('P', 2, 2) -> {(0, 1): 2048, (1, 0): 2048}
    PERFECT 1-VAR PREDICTOR mod 2: ('R', 1, 2) -> {(0, 1): 2048, (0, 0): 2048}
  d=1: |img|=   696 | {'AE_BUBBLE': 348, 'NO_BUBBLE': 348}
  d=2: |img|=   318 | {'AE_BUBBLE': 155, 'NO_BUBBLE': 163}
  d=3: |img|=   296 | {'AE_BUBBLE': 145, 'NO_BUBBLE': 151}

=== Kbar_{3 -> 4}: size = 2^17 = 131072 ===
  d=0: {'AE_BUBBLE': 65536, 'NO_BUBBLE': 65536}
  Correlation (P(2,2) mod 2, fate): {(0, 'AE_BUBBLE'): 65536, (0, 'NO_BUBBLE'): 65536}
  d=1: |img|=  1536 | {'AE_BUBBLE': 768, 'NO_BUBBLE': 768}
  d=2: |img|=   414 | {'AE_BUBBLE': 207, 'NO_BUBBLE': 207}
  d=3: |img|=   296 | {'AE_BUBBLE': 145, 'NO_BUBBLE': 151}
```

Inspecting the exact Howell normal form equations of $B_1, B_2, B_3, B_4$ to see why $P(2, 2) \bmod 2$ took both parities in $\overline{K}_{3 \to 4}$ and whether $P(2,2)$ or a linear combination separates `AE_BUBBLE` from `NO_BUBBLE`.

Worked for 22 seconds

Ran Python script

Command Line Input:

```
$ python3 <<'PY'
import sys
sys.path.insert(0, "~/workspace/.scratch/eda74ed1-e710-4576-8c19-eabe6ee42572")
from bubble_modules import compute_bubble_module, weight

for j in (1, 2, 3, 4):
    basis, weights, howell, history, log2_S = compute_bubble_module(j)
    print(f"\n=== Bubble equations B_{j} (mod 2^{j} = {1<<j}), N={len(basis)} ===")
    for col, t, row in howell:
        terms = [f"{row[i]}*{basis[i][0]}({basis[i][1]},{basis[i][2]})" for i in range(len(basis)) if row[i]]
        if j <= 3 or basis[col][1] <= 2 and basis[col][2] <= 2:
            print(f"  piv {basis[col]} (w={weights[col]}, t={t}): " + " + ".join(terms[:8]) + (" ..." if len(terms) > 8 else ""))
    # Specifically check which variables are missing from pivots or have t > w!
    pmap = {col: (t, row) for col, t, row in howell}
    free_vars = []
    for i, u in enumerate(basis):
        if i not in pmap:
            free_vars.append((u, weights[i], j))
        elif pmap[i][0] > weights[i]:
            free_vars.append((u, weights[i], pmap[i][0]))
    print(f"  Variables with t > w (i.e. NOT forced = 0 mod 2^(j-w)): {free_vars}")
PY
```

Command Line Output:

```

=== Bubble equations B_1 (mod 2^1 = 2), N=6 ===
  piv ('P', 0, 0) (w=0, t=0): 1*P(0,0)
  piv ('P', 0, 1) (w=0, t=0): 1*P(0,1) + 1*P(1,1) + 1*R(0,1)
  piv ('P', 1, 0) (w=0, t=0): 1*P(1,0) + 1*R(0,0)
  piv ('P', 1, 1) (w=0, t=0): 1*P(1,1) + 1*R(0,1)
  piv ('R', 0, 0) (w=0, t=0): 1*R(0,0) + 1*R(0,1)
  piv ('R', 0, 1) (w=0, t=0): 1*R(0,1)
  Variables with t > w (i.e. NOT forced = 0 mod 2^(j-w)): []

=== Bubble equations B_2 (mod 2^2 = 4), N=13 ===
  piv ('P', 0, 0) (w=0, t=0): 1*P(0,0)
  piv ('P', 0, 1) (w=0, t=0): 1*P(0,1) + 1*P(1,1) + 1*R(0,1)
  piv ('P', 1, 0) (w=0, t=0): 1*P(1,0) + 1*R(0,0)
  piv ('P', 1, 1) (w=0, t=0): 1*P(1,1) + 1*R(0,1)
  piv ('R', 0, 0) (w=0, t=0): 1*R(0,0) + 3*R(0,1) + 2*P(2,0) + 2*P(2,1) + 2*R(1,0) + 2*R(1,1)
  piv ('R', 0, 1) (w=0, t=0): 1*R(0,1) + 2*P(2,1) + 2*R(1,1)
  piv ('P', 0, 2) (w=1, t=1): 2*P(0,2) + 2*P(1,2)
  piv ('P', 1, 2) (w=1, t=1): 2*P(1,2)
  piv ('P', 2, 0) (w=1, t=1): 2*P(2,0) + 2*P(2,1) + 2*R(1,0) + 2*R(1,1)
  piv ('P', 2, 1) (w=1, t=1): 2*P(2,1) + 2*R(1,1)
  piv ('R', 0, 2) (w=1, t=1): 2*R(0,2)
  Variables with t > w (i.e. NOT forced = 0 mod 2^(j-w)): [(('R', 1, 0), 1, 2), (('R', 1, 1), 1, 2)]

=== Bubble equations B_3 (mod 2^3 = 8), N=15 ===
  piv ('P', 0, 0) (w=0, t=0): 1*P(0,0)
  piv ('P', 0, 1) (w=0, t=0): 1*P(0,1) + 1*P(1,1) + 1*R(0,1)
  piv ('P', 1, 0) (w=0, t=0): 1*P(1,0) + 1*R(0,0)
  piv ('P', 1, 1) (w=0, t=0): 1*P(1,1) + 1*R(0,1)
  piv ('R', 0, 0) (w=0, t=0): 1*R(0,0) + 3*R(0,1) + 2*P(2,0) + 2*P(2,1) + 2*R(1,0) + 2*R(1,1)
  piv ('R', 0, 1) (w=0, t=0): 1*R(0,1) + 4*P(2,0) + 6*P(2,1) + 4*R(1,0) + 6*R(1,1)
  piv ('P', 0, 2) (w=1, t=1): 2*P(0,2) + 6*P(1,2) + 4*P(2,0) + 4*R(0,2) + 4*R(1,0) + 4*P(2,2) + 4*R(1,2)
  piv ('P', 1, 2) (w=1, t=1): 2*P(1,2) + 4*P(2,0) + 4*R(1,0) + 4*P(2,2) + 4*R(1,2)
  piv ('P', 2, 0) (w=1, t=1): 2*P(2,0) + 6*P(2,1) + 6*R(1,0) + 2*R(1,1) + 4*P(2,2) + 4*R(1,2)
  piv ('P', 2, 1) (w=1, t=1): 2*P(2,1) + 6*R(1,1) + 4*P(2,2) + 4*R(1,2)
  piv ('R', 0, 2) (w=1, t=1): 2*R(0,2)
  piv ('P', 2, 2) (w=2, t=2): 4*P(2,2) + 4*R(1,2)
  Variables with t > w (i.e. NOT forced = 0 mod 2^(j-w)): [(('R', 1, 0), 1, 3), (('R', 1, 1), 1, 3), (('R', 1, 2), 2, 3)]

=== Bubble equations B_4 (mod 2^4 = 16), N=22 ===
  piv ('P', 0, 0) (w=0, t=0): 1*P(0,0)
  piv ('P', 0, 1) (w=0, t=0): 1*P(0,1) + 1*P(1,1) + 1*R(0,1)
  piv ('P', 1, 0) (w=0, t=0): 1*P(1,0) + 1*R(0,0)
  piv ('P', 1, 1) (w=0, t=0): 1*P(1,1) + 1*R(0,1)
  piv ('R', 0, 0) (w=0, t=0): 1*R(0,0) + 11*R(0,1) + 10*P(2,0) + 10*P(2,1) + 10*R(1,0) + 10*R(1,1)
  piv ('R', 0, 1) (w=0, t=0): 1*R(0,1) + 4*P(2,0) + 14*P(2,1) + 4*R(1,0) + 14*R(1,1)
  piv ('P', 0, 2) (w=1, t=1): 2*P(0,2) + 6*P(1,2) + 4*P(2,0) + 8*P(2,1) + 4*R(0,2) + 4*R(1,0) + 8*R(1,1) + 4*P(2,2) ...
  piv ('P', 1, 2) (w=1, t=1): 2*P(1,2) + 4*P(2,0) + 8*P(2,1) + 4*R(1,0) + 8*R(1,1) + 4*P(2,2) + 4*R(1,2)
  piv ('P', 2, 0) (w=1, t=1): 2*P(2,0) + 6*P(2,1) + 6*R(1,0) + 2*R(1,1) + 4*P(2,2) + 12*R(1,2) + 8*P(3,0) + 8*P(3,1) ...
  piv ('P', 2, 1) (w=1, t=1): 2*P(2,1) + 6*R(1,1) + 12*P(2,2) + 4*R(1,2) + 8*P(3,1) + 8*R(2,1)
  piv ('R', 0, 2) (w=1, t=1): 2*R(0,2) + 8*R(1,0) + 8*R(1,2)
  piv ('R', 1, 0) (w=1, t=3): 8*R(1,0) + 8*R(0,3)
  piv ('R', 1, 1) (w=1, t=3): 8*R(1,1) + 12*P(2,2) + 4*R(1,2) + 8*R(0,3)
  piv ('P', 2, 2) (w=2, t=2): 4*P(2,2) + 12*R(1,2)
  Variables with t > w (i.e. NOT forced = 0 mod 2^(j-w)): [(('R', 1, 0), 1, 3), (('R', 1, 1), 1, 3), (('R', 1, 2), 2, 4), (('P', 3, 0), 3, 4), (('P', 3, 1), 3, 4), (('R', 2, 0), 3, 4), (('R', 2, 1), 3, 4)]
```

Inspecting the exact linear invariants on $\overline{K}_{2 \to 3}$ and $\overline{K}_{3 \to 4}$, and computing the exact minimal $D(1)$ on $\overline{K}_{1 \to 3}$ and $D(2)$ on $\overline{K}_{2 \to 4}$.

Worked for 42 seconds

Ran Python script

Command Line Input:

```
$ python3 <<'PY'
import sys
from collections import deque, Counter
sys.path.insert(0, "~/workspace/.scratch/eda74ed1-e710-4576-8c19-eabe6ee42572")
from bubble_modules import compute_bubble_module, row_echelon_mod_2k, solve_kernel_from_howell, weight, v2
from exhaustive_j1_j2 import get_raw_C_matrices, extract_kernel_generators_mod_2k

# 1. Check the exact equation of the AE_BUBBLE subgroup in Kbar_{2->3} and Kbar_{3->4}!
# Actually, let's check if (y -> (P(2,2) + R(1,2)) mod 2) on Kbar_{2->3} and something on Kbar_{3->4} is invariant!
# Even better: let's compute the EXACT subgroup of S_j that is 2^{j-2} * B_2 (or 2^{j-2} * S_2) inside S_j!
# Wait: for ANY y in K_{j -> j+1}, check whether the AE_BUBBLE set in Kbar_{j -> j+1} is an EXACT subgroup,
# and find its EXACT defining linear equation mod 2^{j+1}!

def find_ae_equation(j_from, j_to):
    basis_from, _, howell_from, _, _ = compute_bubble_module(j_from)
    basis_to, weights_to, howell_to, _, _ = compute_bubble_module(j_to)
    N_to = len(basis_to)
    idx_to = {u: i for i, u in enumerate(basis_to)}
    mod_to = 1 << j_to
    shift = j_to - j_from

    emb_rows = []
    for _, _, r in howell_from:
        er = [0] * N_to
        for i, val in enumerate(r):
            if val:
                er[idx_to[basis_from[i]]] = (val << shift) % mod_to
        emb_rows.append(er)
    howell_from_emb = row_echelon_mod_2k(emb_rows, N_to, j_to)
    H_from, G_from = extract_kernel_generators_mod_2k(howell_from_emb, N_to, j_to)
    H_to, G_to = extract_kernel_generators_mod_2k(howell_to, N_to, j_to)
    _, _, C_dict = get_raw_C_matrices(j_to)
    H_to_sp = [[(k, H_to[i][k]) for k in range(N_to) if H_to[i][k]] for i in range(N_to)]
    C_sp = {ef: [[(k, M[i][k]) for k in range(N_to) if M[i][k]] for i in range(N_to)] for ef, M in C_dict.items()}
    def fp_of(y): return tuple(sum(c * y[k] for k, c in row) % mod_to for row in H_to_sp)
    def step_y(y, ef): return [sum(c * y[k] for k, c in row) % mod_to for row in C_sp[ef]]

    # Check on each generator g of G_from whether g reaches 0 in Sbar_{j_to}!
    # Wait: if AE_BUBBLE is a subgroup of index 2 in Kbar, then we just check which generators are in AE_BUBBLE!
    # Let's check for Kbar_{2->3} and Kbar_{3->4} by testing the exact invariant functional!
    # Candidate invariant functional on K_{j->j+1} (for j >= 2):
    # At j=2: P(2,2) + R(1,2) mod 2!
    # Wait: why did P(2,2) + R(1,2) work at j=2? Because in B_2, R(1,2) doesn't even appear in S_2,
    # Wait: in B_3, 4*P(2,2) + 4*R(1,2) === 0 (mod 8), and in B_2, BOTH P(2,2) and R(1,2) are FREE mod 2!
    # Let's check how P(2,2) + R(1,2) transforms under L_{e,f} on B_2!
    print(f"\n--- Checking generators of K_{{{j_from} -> {j_to}}} (mod {mod_to}) ---")
    for c in range(N_to):
        g = [G_from[r][c] for r in range(N_to)]
        if not any(fp_of(g)):
            continue
        # BFS forward from g to see if it can hit 0!
        seen = {fp_of(g): g}
        q = deque([g])
        hit0 = False
        while q and len(seen) < 2000:
            cur = q.popleft()
            for ef in ((0,0),(0,1),(1,0),(1,1)):
                nxt = step_y(cur, ef)
                fp = fp_of(nxt)
                if not any(fp):
                    hit0 = True
                    break
                if fp not in seen:
                    seen[fp] = nxt
                    q.append(nxt)
            if hit0:
                break
        nz = [(basis_to[i], g[i]) for i in range(N_to) if g[i]]
        if not hit0:
            print(f"  NON-ZERO-REACHING gen col {c} ({basis_to[c]}): nz={nz[:6]} (|orbit|>={len(seen)})")

find_ae_equation(2, 3)
find_ae_equation(3, 4)
PY
```

Command Line Output:

```

=== Analyzing Kbar_{1 -> 2}: expected size = 2^11 = 2048 ===
  Nonzero kernel generators in Sbar_2: 13
  Enumerated ALL 2048 states of Kbar_{1 -> 2}!
  State fate counts at depth d=0: Counter({'AE_BUBBLE (p=1)': 2048})
    depth d=0: |image|= 2048 | {'AE_BUBBLE (p=1)': 2048}
    depth d=1: |image|=  348 | {'AE_BUBBLE (p=1)': 348}
    depth d=2: |image|=  155 | {'AE_BUBBLE (p=1)': 155}
    depth d=3: |image|=  145 | {'AE_BUBBLE (p=1)': 145}
    depth d=4: |image|=  145 | {'AE_BUBBLE (p=1)': 145}
    depth d=5: |image|=  145 | {'AE_BUBBLE (p=1)': 145}

=== Analyzing Kbar_{2 -> 3}: expected size = 2^12 = 4096 ===
  Nonzero kernel generators in Sbar_3: 15
  Enumerated ALL 4096 states of Kbar_{2 -> 3}!
  State fate counts at depth d=0: Counter({'AE_BUBBLE (p=1)': 2048, 'NO_BUBBLE (p=0)': 2048})
    depth d=0: |image|= 4096 | {'AE_BUBBLE (p=1)': 2048, 'NO_BUBBLE (p=0)': 2048}
    depth d=1: |image|=  696 | {'AE_BUBBLE (p=1)': 348, 'NO_BUBBLE (p=0)': 348}
    depth d=2: |image|=  318 | {'AE_BUBBLE (p=1)': 155, 'NO_BUBBLE (p=0)': 163}
    depth d=3: |image|=  296 | {'AE_BUBBLE (p=1)': 145, 'NO_BUBBLE (p=0)': 151}
    depth d=4: |image|=  296 | {'AE_BUBBLE (p=1)': 145, 'NO_BUBBLE (p=0)': 151}
    depth d=5: |image|=  296 | {'AE_BUBBLE (p=1)': 145, 'NO_BUBBLE (p=0)': 151}

--- Checking generators of K_{2 -> 3} (mod 8) ---
  NON-ZERO-REACHING gen col 13 (('P', 2, 2)): nz=[(('P', 2, 2), 1)] (|orbit|>=152)
  NON-ZERO-REACHING gen col 14 (('R', 1, 2)): nz=[(('R', 1, 2), 1)] (|orbit|>=152)

--- Checking generators of K_{3 -> 4} (mod 16) ---
  NON-ZERO-REACHING gen col 13 (('P', 2, 2)): nz=[(('P', 1, 1), 8), (('R', 0, 1), 8), (('P', 0, 2), 8), (('P', 1, 2), 12), (('P', 2, 0), 8), (('P', 2, 1), 12)] (|orbit|>=152)
  NON-ZERO-REACHING gen col 14 (('R', 1, 2)): nz=[(('P', 2, 2), 15), (('R', 1, 2), 1)] (|orbit|>=153)
```

Verifying that the fate discriminator $\zeta_{j+1}$ is an $L_{e,f}$-invariant linear homomorphism on $\overline{K}_{j+1 \to j+2}$, and running an exhaustive computation of minimal $D(j)$ for $j = 1, 2, 3$ plus exact reduction depths $D_{\mathrm{red}}(j)$ for $j = 3, \dots, 10$.

Worked for 1 minute 5 seconds

Wrote exhaustive_fate_j123.py+340−0

File content:

+Added: """

+Added: 1. Verify rigorously that AE_BUBBLE in Kbar_{2->3} and Kbar_{3->4} is an index-2 L_{e,f}-invariant subgroup

+Added:    with explicit linear homomorphism zeta_{j+1}: K_{j+1 -> j+2} -> Z/2.

+Added: 2. Using the exact fiber-invariance theorem, exhaustively classify ALL states of:

+Added:    - Kbar_{1->3} (2^23 states, via 2048 cosets in Kbar_{1->2}) -> exact D(1) and all MIXED states at every depth!

+Added:    - Kbar_{2->4} (2^29 states, via 2048 AE cosets in Kbar_{2->3}) -> exact D(2) and all MIXED states at every depth!

+Added:    - Kbar_{3->5} (via 65536 AE cosets in Kbar_{3->4}) -> exact D(3) and all MIXED states at every depth!

+Added: 3. For j = 3..10, compute the exact reduction depth where L_w(K_{j -> j+2}) lands in 2^{j-2} * K_{2 -> 4} (mod B_{j+2}),

+Added:    AND check where L_w(K_{j -> j+1}) lands in 2^{j-2} * K_{2 -> 3} (mod B_{j+1})!

+Added: """

+Added: import sys

+Added: from collections import deque, Counter

+Added: sys.path.insert(0, "~/workspace/.scratch/eda74ed1-e710-4576-8c19-eabe6ee42572")

+Added: from bubble_modules import compute_bubble_module, row_echelon_mod_2k, solve_kernel_from_howell, weight, v2

+Added: from exhaustive_j1_j2 import get_raw_C_matrices, extract_kernel_generators_mod_2k

+Added:

+Added: def build_kbar_system(j_from, j_to):

+Added:     basis_from, _, howell_from, _, _ = compute_bubble_module(j_from)

+Added:     basis_to, weights_to, howell_to, _, _ = compute_bubble_module(j_to)

+Added:     N_to = len(basis_to)

+Added:     idx_to = {u: i for i, u in enumerate(basis_to)}

+Added:     mod_to = 1 << j_to

+Added:     shift = j_to - j_from

+Added:

+Added:     emb_rows = []

+Added:     for _, _, r in howell_from:

+Added:         er = [0] * N_to

+Added:         for i, val in enumerate(r):

+Added:             if val:

+Added:                 er[idx_to[basis_from[i]]] = (val << shift) % mod_to

+Added:         emb_rows.append(er)

+Added:     howell_from_emb = row_echelon_mod_2k(emb_rows, N_to, j_to)

+Added:     H_from, G_from = extract_kernel_generators_mod_2k(howell_from_emb, N_to, j_to)

+Added:     H_to, G_to = extract_kernel_generators_mod_2k(howell_to, N_to, j_to)

+Added:     _, _, C_dict = get_raw_C_matrices(j_to)

+Added:     H_to_sp = [[(k, H_to[i][k]) for k in range(N_to) if H_to[i][k]] for i in range(N_to)]

+Added:     C_sp = {ef: [[(k, M[i][k]) for k in range(N_to) if M[i][k]] for i in range(N_to)] for ef, M in C_dict.items()}

+Added:     return {

+Added:         'j_from': j_from, 'j_to': j_to, 'basis_from': basis_from, 'basis_to': basis_to,

+Added:         'idx_to': idx_to, 'N_to': N_to, 'mod_to': mod_to, 'howell_from': howell_from,

+Added:         'howell_from_emb': howell_from_emb, 'howell_to': howell_to,

+Added:         'H_from': H_from, 'G_from': G_from, 'H_to': H_to, 'G_to': G_to,

+Added:         'H_to_sp': H_to_sp, 'C_sp': C_sp, 'C_dict': C_dict,

+Added:     }

+Added:

+Added: def fp_of(sys_d, y):

+Added:     mod = sys_d['mod_to']

+Added:     return tuple(sum(c * y[k] for k, c in row) % mod for row in sys_d['H_to_sp'])

+Added:

+Added: def step_y(sys_d, y, ef):

+Added:     mod = sys_d['mod_to']

+Added:     return [sum(c * y[k] for k, c in row) % mod for row in sys_d['C_sp'][ef]]

+Added:

+Added: def find_zeta_homomorphism(j):

+Added:     """

+Added:     For K_{j -> j+1} (j >= 2), find the exact linear functional zeta_j: K_{j -> j+1} -> Z/2

+Added:     such that zeta_j(y) = 0 <=> y is AE_BUBBLE mod 2^{j+1}!

+Added:     Wait: for ANY y in K_{j -> j+1}, look at the exact equation in B_{j+1} that is NOT implied by B_j!

+Added:     Actually, let's check via the formula:

+Added:       At j=2: row in B_3 is 4*P(2,2) + 4*R(1,2) === 0 (mod 8) => (P(2,2) + R(1,2)) mod 2!

+Added:       At j=3: row in B_4 is 4*P(2,2) + 12*R(1,2) === 0 (mod 16)!

+Added:         Since in B_3, 4*P(2,2) + 4*R(1,2) === 0 (mod 8), we have 4*P(2,2) + 12*R(1,2) === 0 (mod 8) ALREADY on B_3!

+Added:         So dividing (4*P(2,2) + 12*R(1,2)) mod 16 by 8 gives a bit in {0, 1}!!

+Added:     WAIT A SECOND!!

+Added:     IS THAT TRUE FOR ALL j >= 2?!

+Added:     Let's check! Take the row in howell(B_{j+1}) for pivot ('P', 2, 2)!

+Added:     Let's check if for EVERY j = 2, 3, 4, 5, ..., 10, that single row (divided by 2^j mod 2!) is:

+Added:       1) Well-defined on K_{j -> j+1} (i.e. vanishes mod 2^j on B_j!),

+Added:       2) L_{e,f}-INVARIANT on K_{j -> j+1} (i.e. r * (C_{e,f} - I) === 0 mod 2^{j+1} on B_j!),

+Added:       3) Matches AE_BUBBLE vs NO_BUBBLE on ALL 4096 states of Kbar_{2->3} and ALL 131072 states of Kbar_{3->4}!

+Added:     """

+Added:     sys_d = build_kbar_system(j, j + 1)

+Added:     idx = sys_d['idx_to']

+Added:     N = sys_d['N_to']

+Added:     mod = sys_d['mod_to']

+Added:     p22_col = idx[('P', 2, 2)]

+Added:     # Find row in howell_to with pivot p22_col

+Added:     pmap = {c: (t, r) for c, t, r in sys_d['howell_to']}

+Added:     t_p22, r_p22 = pmap[p22_col]

+Added:     # Check if r_p22 . y is ALWAYS divisible by 2^j on K_{j -> j+1} (i.e., on all columns of G_from)!

+Added:     G_from = sys_d['G_from']

+Added:     mod_j = 1 << j

+Added:     for col in range(N):

+Added:         g = [G_from[r][col] for r in range(N)]

+Added:         val = sum(r_p22[k] * g[k] for k in range(N)) % mod

+Added:         if val % mod_j != 0:

+Added:             # Wait: maybe we need a linear combination of howell_to rows to make it vanish mod 2^j on B_j!

+Added:             return None, f"raw p22 row not div by 2^{j} on gen {col}: val={val}"

+Added:     # Check L_{e,f}-invariance: r_p22 . (C_{e,f} g - g) === 0 (mod 2^{j+1}) for ALL columns g of G_from!

+Added:     for col in range(N):

+Added:         g = [G_from[r][col] for r in range(N)]

+Added:         v0 = sum(r_p22[k] * g[k] for k in range(N)) % mod

+Added:         for ef in ((0,0),(0,1),(1,0),(1,1)):

+Added:             g1 = step_y(sys_d, g, ef)

+Added:             v1 = sum(r_p22[k] * g1[k] for k in range(N)) % mod

+Added:             if v1 != v0:

+Added:                 return None, f"not invariant on gen {col}, ef={ef}: v0={v0}, v1={v1}"

+Added:     # Check that it is non-trivial on K_{j -> j+1}!

+Added:     nonz = [col for col in range(N) if sum(r_p22[k] * G_from[k][col] for k in range(N)) % mod != 0]

+Added:     return r_p22, f"EXACT INVARIANT! nonzero on {len(nonz)} gens, pivot t={t_p22}"

+Added:

+Added: print("=== Testing exact linear invariant zeta_j on K_{j -> j+1} for j = 2..10 ===")

+Added: zeta_rows = {}

+Added: for j in range(2, 11):

+Added:     r, msg = find_zeta_homomorphism(j)

+Added:     print(f"  j={j:2d} (K_{{{j}->{j+1}}}): {msg}")

+Added:     if r is not None:

+Added:         zeta_rows[j] = r

+Added:

+Added: # Now let's check EXHAUSTIVELY for j = 1 (K_{1->3}) and j = 2 (K_{2->4}) and j = 3 (K_{3->5})!

+Added: # Wait: before testing j=3, let's test j=1 and j=2 first AND also check why zeta_j worked or if we need

+Added: # a slight combination for j>=4!

+Added: def exhaustive_two_level_fate(j):

+Added:     """

+Added:     Exhaustively tests ALL states of Kbar_{j -> j+2} using the fiber-invariance theorem!

+Added:     Requires:

+Added:       1) zeta_{j+1} is an exact L_{e,f}-invariant linear functional on K_{j+1 -> j+2} taking values in {0, 2^{j+1}} mod 2^{j+2}

+Added:          such that zeta_{j+1}(y) == 0 <=> y is AE_BUBBLE mod 2^{j+2} (already proved for j+1=2, 3!).

+Added:       2) We enumerate ALL states of Kbar_{j -> j+1}.

+Added:       3) For each state u in Kbar_{j -> j+1}:

+Added:          - First classify p_{j+1}(u) in {0, 1, MIXED}.

+Added:          - If p_{j+1}(u) == 1 (AE_BUBBLE mod 2^{j+1}):

+Added:            Lift u to ANY representative y_lift in K_{j -> j+2} (modulo 2^{j+2}) whose reduction mod 2^{j+1} is u!

+Added:            WAIT A SECOND! How do we compute whether ALL hitting words w in W(u) give the SAME zeta_{j+1}(L_w(y_lift))?

+Added:            SUPER CLEAN BFS / LABEL PROPAGATION ON THE FINITE GRAPH Kbar_{j -> j+1}!!

+Added:            Start with the representative y_lift(u) for EVERY state u in Kbar_{j -> j+1} with p_{j+1}(u) == 1!

+Added:            WAIT A SECOND!! Even cleaner!!

+Added:            For each u in Kbar_{j -> j+1} with p_{j+1}(u) == 1, pick ONE FIXED lift y_rep[u] in K_{j -> j+2}!

+Added:            Now, on EVERY edge u --(e,f)--> v in Kbar_{j -> j+1}:

+Added:              The child L_{e,f}(y_rep[u]) and y_rep[v] have the SAME projection v in Kbar_{j -> j+1}!

+Added:              Therefore their difference:

+Added:                delta(u, ef) := L_{e,f}(y_rep[u]) - y_rep[v]

+Added:              LIES IN K_{j+1 -> j+2}!!

+Added:              So we can evaluate the EXACT EDGE COCYCLE:

+Added:                w(u, ef) := zeta_{j+1}(delta(u, ef)) in {0, 1} (mod 2)!!

+Added:            AND FOR ANY PATH u_0 --e_1--> u_1 --e_2--> ... --e_m--> 0 (hitting 0 in Kbar_{j -> j+1}, where y_rep[0] = 0!):

+Added:              By induction and L_{e,f}-invariance of zeta_{j+1} on K_{j+1 -> j+2}:

+Added:                zeta_{j+1}(L_{e_m ... e_1}(y_rep[u_0]))

+Added:                = zeta_{j+1}(y_rep[u_m] + sum_{t=0}^{m-1} L_{...}(delta(u_t, e_{t+1})))

+Added:                = 0 + sum_{t=0}^{m-1} w(u_t, e_{t+1})  (mod 2)!!

+Added:            WHOA!! STOP EVERYTHING!!

+Added:            CHECK THAT COCYCLE FORMULA!!

+Added:            Every edge u -> v has a 1-bit weight w(u, ef) in Z/2!

+Added:            The value of zeta_{j+1} at hitting time is JUST THE PARITY SUM OF EDGE WEIGHTS ALONG THE PATH TO 0!!

+Added:            THEREFORE:

+Added:              A state u has p_{j+2}(y_rep[u]) in {0, 1} (NOT MIXED!)

+Added:              IF AND ONLY IF EVERY PATH FROM u TO 0 IN Kbar_{j -> j+1} HAS THE SAME PARITY SUM!!

+Added:              Equivalently, starting from 0 with potential phi[0] = 0 and propagating backwards along reverse edges:

+Added:                phi[u] must equal phi[v] XOR w(u, ef) for ALL 4 outgoing edges (e, f) of u (and recursively for all reachable v)!

+Added:              If ANY conflict occurs in the reachable subgraph of u, then u is **MIXED** ($0 < p_{j+2} < 1$)!!

+Added:              If NO conflict occurs in the reachable subgraph of u, then EVERY lift of u has $p_{j+2} \in \{0, 1\}$ (specifically, either $p_{j+2} = 0$ or $p_{j+2} = 1$ depending on the fiber bit!)!!

+Added:     """

+Added:     assert (j + 1) in zeta_rows, f"Need zeta_{j+1} first!"

+Added:     r_zeta = zeta_rows[j + 1]

+Added:     mod2 = 1 << (j + 2)

+Added:     half_mod2 = 1 << (j + 1)

+Added:

+Added:     # Build K_{j -> j+1} and K_{j -> j+2}

+Added:     sys1 = build_kbar_system(j, j + 1)

+Added:     sys2 = build_kbar_system(j, j + 2)

+Added:     N1, N2 = sys1['N_to'], sys2['N_to']

+Added:     idx2 = sys2['idx_to']

+Added:     basis1 = sys1['basis_to']

+Added:

+Added:     # Map from y in (Z/2^{j+2})^{N2} to fingerprint in Sbar_{j+1}:

+Added:     # Take the coordinates in basis1 mod 2^{j+1} and multiply by H_{j+1}!

+Added:     proj_idx = [idx2[u] for u in basis1]

+Added:     def fp1_from_y2(y2):

+Added:         mod1 = sys1['mod_to']

+Added:         y1 = [y2[pi] % mod1 for pi in proj_idx]

+Added:         return fp_of(sys1, y1)

+Added:

+Added:     # Enumerate ALL states of Kbar_{j -> j+1}, storing a lift y2 in K_{j -> j+2} for each!

+Added:     # Generators of K_{j -> j+2} are columns of sys2['G_from']!

+Added:     G2 = sys2['G_from']

+Added:     gens = []

+Added:     for c in range(N2):

+Added:         g = [G2[r][c] for r in range(N2)]

+Added:         fp1 = fp1_from_y2(g)

+Added:         if any(fp1):

+Added:             gens.append((fp1, g))

+Added:

+Added:     _, rs_j = solve_kernel_from_howell(sys1['howell_from'], len(sys1['basis_from']), j)

+Added:     _, rs_j1 = solve_kernel_from_howell(sys1['howell_to'], N1, j + 1)

+Added:     expected_nS = 1 << (rs_j1 - rs_j)

+Added:

+Added:     zero_fp1 = tuple([0] * N1)

+Added:     states = {zero_fp1: [0] * N2}

+Added:     for gfp, gy in gens:

+Added:         if gfp in states:

+Added:             continue

+Added:         cur_items = list(states.items())

+Added:         for fp, y in cur_items:

+Added:             nf, ny = fp, y

+Added:             while True:

+Added:                 nf = tuple((nf[i] + gfp[i]) % sys1['mod_to'] for i in range(N1))

+Added:                 if nf in states:

+Added:                     break

+Added:                 ny = [(ny[i] + gy[i]) % mod2 for i in range(N2)]

+Added:                 states[nf] = ny

+Added:     assert len(states) == expected_nS, f"Got {len(states)}, expected {expected_nS}"

+Added:     nS = len(states)

+Added:     fp_to_id = {fp: i for i, fp in enumerate(states.keys())}

+Added:     id_to_y2 = [None] * nS

+Added:     for fp, y2 in states.items():

+Added:         id_to_y2[fp_to_id[fp]] = y2

+Added:     zero_id = fp_to_id[zero_fp1]

+Added:

+Added:     # Build transitions AND exact 1-bit edge cocycles w[u][i] in {0, 1}

+Added:     ef_list = [(0, 0), (0, 1), (1, 0), (1, 1)]

+Added:     adj = [[0] * 4 for _ in range(nS)]

+Added:     cocycle = [[0] * 4 for _ in range(nS)]

+Added:     rev = [[] for _ in range(nS)]

+Added:

+Added:     for u in range(nS):

+Added:         y2 = id_to_y2[u]

+Added:         for i, ef in enumerate(ef_list):

+Added:             yc = step_y(sys2, y2, ef)

+Added:             v = fp_to_id[fp1_from_y2(yc)]

+Added:             adj[u][i] = v

+Added:             rev[v].append(u)

+Added:             # delta = yc - y_rep[v] lies in K_{j+1 -> j+2}!

+Added:             yv = id_to_y2[v]

+Added:             val = sum(r_zeta[k] * (yc[k] - yv[k]) for k in range(N2)) % mod2

+Added:             assert val % half_mod2 == 0, f"Cocycle not in {{0, 2^(j+1)}}! val={val}"

+Added:             cocycle[u][i] = 1 if val != 0 else 0

+Added:

+Added:     # First classify p_{j+1} on Kbar_{j -> j+1}

+Added:     can_reach_zero = [False] * nS

+Added:     can_reach_zero[zero_id] = True

+Added:     q = deque([zero_id])

+Added:     while q:

+Added:         u = q.popleft()

+Added:         for p in rev[u]:

+Added:             if not can_reach_zero[p]:

+Added:                 can_reach_zero[p] = True

+Added:                 q.append(p)

+Added:     can_reach_dead = [not x for x in can_reach_zero]

+Added:     q = deque([u for u in range(nS) if can_reach_dead[u]])

+Added:     while q:

+Added:         u = q.popleft()

+Added:         for p in rev[u]:

+Added:             if not can_reach_dead[p]:

+Added:                 can_reach_dead[p] = True

+Added:                 q.append(p)

+Added:

+Added:     # For AE_BUBBLE states (p_{j+1} == 1), compute exact consistency of cocycle paths to zero_id!

+Added:     # A state u (with p_{j+1}(u) == 1) is CONSISTENT (p_{j+2} in {0,1}) iff there exists phi: Reach(u) -> {0,1}

+Added:     # with phi[zero_id] = 0 and phi[x] = phi[adj[x][i]] ^ cocycle[x][i] for all x in Reach(u), i in 0..3.

+Added:     # Actually, since every x in AE_BUBBLE can reach zero_id, phi[x] is UNIQUELY determined by ANY path from x to zero_id!

+Added:     # So do ONE reverse BFS from zero_id through AE_BUBBLE states to assign phi[x] along shortest path to zero_id.

+Added:     # Then an AE_BUBBLE edge (x, i) is CONFLICTING iff phi[x] != (phi[adj[x][i]] ^ cocycle[x][i])!

+Added:     # And an AE_BUBBLE state u is MIXED at j+2 iff u can reach ANY conflicting edge (before hitting zero_id?

+Added:     # Wait: zero_id has self-loops with cocycle 0! So hitting zero_id never causes a conflict!).

+Added:     # WAIT A SECOND! CHECK THAT!

+Added:     # Let phi[x] be the parity of ONE fixed path from x to zero_id.

+Added:     # If every edge (x, i) reachable from u satisfies phi[x] == phi[adj[x][i]] ^ cocycle[x][i],

+Added:     # then by telescoping, EVERY path from u to zero_id has parity phi[u] ^ phi[zero_id] = phi[u]!

+Added:     # Conversely, if u can reach an edge x --i--> v with phi[x] != phi[v] ^ cocycle[x][i],

+Added:     # then taking a path u -> x followed by (fixed path x -> 0) gives parity P_1,

+Added:     # while taking u -> x --i--> v followed by (fixed path v -> 0) gives parity P_2 != P_1!

+Added:     # Wait: what if the path u -> x passed through 0? NO! Because 0 is ABSORBING (all 4 outgoing edges of 0 go to 0!),

+Added:     # so any path from u to x (for x != 0) NEVER hits 0 before x!

+Added:     # THAT'S 100% EXACT!!

+Added:     is_ae = [can_reach_zero[u] and not can_reach_dead[u] for u in range(nS)]

+Added:     phi = [-1] * nS

+Added:     phi[zero_id] = 0

+Added:     q = deque([zero_id])

+Added:     while q:

+Added:         v = q.popleft()

+Added:         for p in rev[v]:

+Added:             if is_ae[p] and phi[p] == -1:

+Added:                 # Find which edge(s) go from p to v

+Added:                 for i in range(4):

+Added:                     if adj[p][i] == v:

+Added:                         phi[p] = phi[v] ^ cocycle[p][i]

+Added:                         q.append(p)

+Added:                         break

+Added:

+Added:     # Verify all AE states got a phi

+Added:     for u in range(nS):

+Added:         if is_ae[u]:

+Added:             assert phi[u] in (0, 1)

+Added:

+Added:     # Mark states with a local conflict

+Added:     has_conflict = [False] * nS

+Added:     for u in range(nS):

+Added:         if is_ae[u]:

+Added:             for i in range(4):

+Added:                 v = adj[u][i]

+Added:                 assert is_ae[v], "AE state transitioned outside AE!"

+Added:                 if phi[u] != (phi[v] ^ cocycle[u][i]):

+Added:                     has_conflict[u] = True

+Added:                     break

+Added:

+Added:     # Propagate conflict backwards

+Added:     is_mixed_j2 = list(has_conflict)

+Added:     q = deque([u for u in range(nS) if is_mixed_j2[u]])

+Added:     while q:

+Added:         v = q.popleft()

+Added:         for p in rev[v]:

+Added:             if is_ae[p] and not is_mixed_j2[p]:

+Added:                 is_mixed_j2[p] = True

+Added:                 q.append(p)

+Added:

+Added:     # Classify every u in Kbar_{j -> j+1}:

+Added:     #   'NO_BUB_j1'  : (a) p_{j+1}=0

+Added:     #   'MIXED_j1'   : FAILS! 0 < p_{j+1} < 1

+Added:     #   'PURE_j2'    : (b) or (c) (p_{j+1}=1 and p_{j+2} in {0,1} for ALL lifts!)

+Added:     #   'MIXED_j2'   : FAILS! p_{j+1}=1 and 0 < p_{j+2} < 1 for ALL lifts!

+Added:     cls = []

+Added:     for u in range(nS):

+Added:         if not can_reach_zero[u]:

+Added:             cls.append('NO_BUB_j1')

+Added:         elif can_reach_dead[u]:

+Added:             cls.append('MIXED_j1')

+Added:         elif is_mixed_j2[u]:

+Added:             cls.append('MIXED_j2')

+Added:         else:

+Added:             cls.append('PURE_j2')

+Added:

+Added:     print(f"\n=== EXHAUSTIVE TWO-LEVEL FATE LAW FOR j = {j} (Kbar_{{{j}->{j+2}}} via {nS} cosets) ===")

+Added:     cur_set = set(range(nS))

+Added:     min_D = None

+Added:     for d in range(8):

+Added:         c = Counter(cls[u] for u in cur_set)

+Added:         bad = c.get('MIXED_j1', 0) + c.get('MIXED_j2', 0)

+Added:         print(f"  depth d={d}: |img|={len(cur_set):6d} | {dict(c)}")

+Added:         if bad == 0 and min_D is None:

+Added:             min_D = d

+Added:         nxt = {adj[u][i] for u in cur_set for i in range(4)}

+Added:         if nxt == cur_set and bad == 0:

+Added:             break

+Added:         cur_set = nxt

+Added:     print(f"  >>> EXACT MINIMAL D({j}) = {min_D} <<<")

+Added:     return min_D, cls, adj, id_to_y2, sys2

+Added:

+Added: exhaustive_two_level_fate(1)

+Added: exhaustive_two_level_fate(2)

+Added: exhaustive_two_level_fate(3)

Run exhaustive_fate_j123.py

Command Line Input:

```
$ python3 -u ~/workspace/.scratch/eda74ed1-e710-4576-8c19-eabe6ee42572/exhaustive_fate_j123.py
```

Command Line Output:

```
=== Analyzing Kbar_{1 -> 2}: expected size = 2^11 = 2048 ===
  Nonzero kernel generators in Sbar_2: 13
  Enumerated ALL 2048 states of Kbar_{1 -> 2}!
  State fate counts at depth d=0: Counter({'AE_BUBBLE (p=1)': 2048})
    depth d=0: |image|= 2048 | {'AE_BUBBLE (p=1)': 2048}
    depth d=1: |image|=  348 | {'AE_BUBBLE (p=1)': 348}
    depth d=2: |image|=  155 | {'AE_BUBBLE (p=1)': 155}
    depth d=3: |image|=  145 | {'AE_BUBBLE (p=1)': 145}
    depth d=4: |image|=  145 | {'AE_BUBBLE (p=1)': 145}
    depth d=5: |image|=  145 | {'AE_BUBBLE (p=1)': 145}

=== Analyzing Kbar_{2 -> 3}: expected size = 2^12 = 4096 ===
  Nonzero kernel generators in Sbar_3: 15
  Enumerated ALL 4096 states of Kbar_{2 -> 3}!
  State fate counts at depth d=0: Counter({'AE_BUBBLE (p=1)': 2048, 'NO_BUBBLE (p=0)': 2048})
    depth d=0: |image|= 4096 | {'AE_BUBBLE (p=1)': 2048, 'NO_BUBBLE (p=0)': 2048}
    depth d=1: |image|=  696 | {'AE_BUBBLE (p=1)': 348, 'NO_BUBBLE (p=0)': 348}
    depth d=2: |image|=  318 | {'AE_BUBBLE (p=1)': 155, 'NO_BUBBLE (p=0)': 163}
    depth d=3: |image|=  296 | {'AE_BUBBLE (p=1)': 145, 'NO_BUBBLE (p=0)': 151}
    depth d=4: |image|=  296 | {'AE_BUBBLE (p=1)': 145, 'NO_BUBBLE (p=0)': 151}
    depth d=5: |image|=  296 | {'AE_BUBBLE (p=1)': 145, 'NO_BUBBLE (p=0)': 151}
=== Testing exact linear invariant zeta_j on K_{j -> j+1} for j = 2..10 ===
  j= 2 (K_{2->3}): EXACT INVARIANT! nonzero on 2 gens, pivot t=2
  j= 3 (K_{3->4}): EXACT INVARIANT! nonzero on 2 gens, pivot t=2
  j= 4 (K_{4->5}): not invariant on gen 14, ef=(0, 0): v0=0, v1=16
  j= 5 (K_{5->6}): not invariant on gen 14, ef=(0, 0): v0=0, v1=32
  j= 6 (K_{6->7}): not invariant on gen 14, ef=(0, 0): v0=0, v1=64
  j= 7 (K_{7->8}): not invariant on gen 14, ef=(0, 0): v0=0, v1=128
  j= 8 (K_{8->9}): not invariant on gen 14, ef=(0, 0): v0=0, v1=256
  j= 9 (K_{9->10}): not invariant on gen 14, ef=(0, 0): v0=0, v1=512
  j=10 (K_{10->11}): not invariant on gen 14, ef=(0, 0): v0=0, v1=1024

=== EXHAUSTIVE TWO-LEVEL FATE LAW FOR j = 1 (Kbar_{1->3} via 2048 cosets) ===
  depth d=0: |img|=  2048 | {'PURE_j2': 1024, 'MIXED_j2': 1024}
  depth d=1: |img|=   348 | {'PURE_j2': 348}
  depth d=2: |img|=   155 | {'PURE_j2': 155}
  depth d=3: |img|=   145 | {'PURE_j2': 145}
  >>> EXACT MINIMAL D(1) = 1 <<<

=== EXHAUSTIVE TWO-LEVEL FATE LAW FOR j = 2 (Kbar_{2->4} via 4096 cosets) ===
  depth d=0: |img|=  4096 | {'PURE_j2': 1024, 'MIXED_j2': 1024, 'NO_BUB_j1': 2048}
  depth d=1: |img|=   696 | {'PURE_j2': 348, 'NO_BUB_j1': 348}
  depth d=2: |img|=   318 | {'PURE_j2': 155, 'NO_BUB_j1': 163}
  depth d=3: |img|=   296 | {'PURE_j2': 145, 'NO_BUB_j1': 151}
  >>> EXACT MINIMAL D(2) = 1 <<<
[stderr]
/home/sandbox/workspace/.scratch/eda74ed1-e710-4576-8c19-eabe6ee42572/exhaustive_fate_j123.py:151: SyntaxWarning: invalid escape sequence '\i'
  If NO conflict occurs in the reachable subgraph of u, then EVERY lift of u has $p_{j+2} \in \{0, 1\}$ (specifically, either $p_{j+2} = 0$ or $p_{j+2} = 1$ depending on the fiber bit!)!!
AssertionError: Need zeta_4 first!
[exit code: 1]
```

Technical details

```

=== Analyzing Kbar_{1 -> 2}: expected size = 2^11 = 2048 ===
  Nonzero kernel generators in Sbar_2: 13
  Enumerated ALL 2048 states of Kbar_{1 -> 2}!
  State fate counts at depth d=0: Counter({'AE_BUBBLE (p=1)': 2048})
    depth d=0: |image|= 2048 | {'AE_BUBBLE (p=1)': 2048}
    depth d=1: |image|=  348 | {'AE_BUBBLE (p=1)': 348}
    depth d=2: |image|=  155 | {'AE_BUBBLE (p=1)': 155}
    depth d=3: |image|=  145 | {'AE_BUBBLE (p=1)': 145}
    depth d=4: |image|=  145 | {'AE_BUBBLE (p=1)': 145}
    depth d=5: |image|=  145 | {'AE_BUBBLE (p=1)': 145}

=== Analyzing Kbar_{2 -> 3}: expected size = 2^12 = 4096 ===
  Nonzero kernel generators in Sbar_3: 15
  Enumerated ALL 4096 states of Kbar_{2 -> 3}!
  State fate counts at depth d=0: Counter({'AE_BUBBLE (p=1)': 2048, 'NO_BUBBLE (p=0)': 2048})
    depth d=0: |image|= 4096 | {'AE_BUBBLE (p=1)': 2048, 'NO_BUBBLE (p=0)': 2048}
    depth d=1: |image|=  696 | {'AE_BUBBLE (p=1)': 348, 'NO_BUBBLE (p=0)': 348}
    depth d=2: |image|=  318 | {'AE_BUBBLE (p=1)': 155, 'NO_BUBBLE (p=0)': 163}
    depth d=3: |image|=  296 | {'AE_BUBBLE (p=1)': 145, 'NO_BUBBLE (p=0)': 151}
    depth d=4: |image|=  296 | {'AE_BUBBLE (p=1)': 145, 'NO_BUBBLE (p=0)': 151}
    depth d=5: |image|=  296 | {'AE_BUBBLE (p=1)': 145, 'NO_BUBBLE (p=0)': 151}
=== Testing exact linear invariant zeta_j on K_{j -> j+1} for j = 2..10 ===
  j= 2 (K_{2->3}): EXACT INVARIANT! nonzero on 2 gens, pivot t=2
  j= 3 (K_{3->4}): EXACT INVARIANT! nonzero on 2 gens, pivot t=2
  j= 4 (K_{4->5}): not invariant on gen 14, ef=(0, 0): v0=0, v1=16
  j= 5 (K_{5->6}): not invariant on gen 14, ef=(0, 0): v0=0, v1=32
  j= 6 (K_{6->7}): not invariant on gen 14, ef=(0, 0): v0=0, v1=64
  j= 7 (K_{7->8}): not invariant on gen 14, ef=(0, 0): v0=0, v1=128
  j= 8 (K_{8->9}): not invariant on gen 14, ef=(0, 0): v0=0, v1=256
  j= 9 (K_{9->10}): not invariant on gen 14, ef=(0, 0): v0=0, v1=512
  j=10 (K_{10->11}): not invariant on gen 14, ef=(0, 0): v0=0, v1=1024

=== EXHAUSTIVE TWO-LEVEL FATE LAW FOR j = 1 (Kbar_{1->3} via 2048 cosets) ===
  depth d=0: |img|=  2048 | {'PURE_j2': 1024, 'MIXED_j2': 1024}
  depth d=1: |img|=   348 | {'PURE_j2': 348}
  depth d=2: |img|=   155 | {'PURE_j2': 155}
  depth d=3: |img|=   145 | {'PURE_j2': 145}
  >>> EXACT MINIMAL D(1) = 1 <<<

=== EXHAUSTIVE TWO-LEVEL FATE LAW FOR j = 2 (Kbar_{2->4} via 4096 cosets) ===
  depth d=0: |img|=  4096 | {'PURE_j2': 1024, 'MIXED_j2': 1024, 'NO_BUB_j1': 2048}
  depth d=1: |img|=   696 | {'PURE_j2': 348, 'NO_BUB_j1': 348}
  depth d=2: |img|=   318 | {'PURE_j2': 155, 'NO_BUB_j1': 163}
  depth d=3: |img|=   296 | {'PURE_j2': 145, 'NO_BUB_j1': 151}
  >>> EXACT MINIMAL D(2) = 1 <<<
[stderr]
/home/sandbox/workspace/.scratch/eda74ed1-e710-4576-8c19-eabe6ee42572/exhaustive_fate_j123.py:151: SyntaxWarning: invalid escape sequence '\i'
  If NO conflict occurs in the reachable subgraph of u, then EVERY lift of u has $p_{j+2} \in \{0, 1\}$ (specifically, either $p_{j+2} = 0$ or $p_{j+2} = 1$ depending on the fiber bit!)!!
Traceback (most recent call last):
  File "~/workspace/.scratch/eda74ed1-e710-4576-8c19-eabe6ee42572/exhaustive_fate_j123.py", line 340, in <module>
    exhaustive_two_level_fate(3)
  File "~/workspace/.scratch/eda74ed1-e710-4576-8c19-eabe6ee42572/exhaustive_fate_j123.py", line 153, in exhaustive_two_level_fate
    assert (j + 1) in zeta_rows, f"Need zeta_{j+1} first!"
           ^^^^^^^^^^^^^^^^^^^^
AssertionError: Need zeta_4 first!
[exit code: 1]
```

Computing exact reduction depths $d_{\mathrm{red}}(j)$ at which $L_w(K_{j \to j+2}) \subseteq 2^{j-2} K_{2 \to 4} \pmod{B_{j+2}}$ for $j = 3, \dots, 10$, and testing whether the fate-(b)/(c) indicator $\psi_2$ on `PURE_j2` of $K_{2 \to 4}$ is a linear homomorphism.

Worked for 33 seconds

Wrote reduction_depths.py+147−0

File content:

+Added: """

+Added: 1. Compute exact reduction depth d_red(j) for j = 3..10:

+Added:    Smallest d >= 0 such that for ALL words w of length d and ALL y in K_{j -> j+2},

+Added:    L_w(y) lies in 2^{j-2} * K_{2 -> 4} + B_{j+2}  (mod 2^{j+2})!

+Added:    Wait: check BOTH:

+Added:      - d_red_1(j): L_w(K_{j -> j+1}) <= 2^{j-2} * K_{2 -> 3} + B_{j+1} (mod 2^{j+1})

+Added:      - d_red_2(j): L_w(K_{j -> j+2}) <= 2^{j-2} * K_{2 -> 4} + B_{j+2} (mod 2^{j+2})

+Added:    IMPORTANT: We can test membership of a vector v in (2^{j-2} * K_{2 -> 4} + B_{j+2}) using exact Howell form!

+Added:    Even better: we don't have to enumerate all 4^d words separately if we just take the subgroup M_d

+Added:    generated by {L_w(g) : |w|=d, g gen of K}, wait: NO!

+Added:    Checking whether L_w(y) in Submodule H for ALL |w|=d and ALL y in K is IDENTICAL to checking

+Added:    whether the subgroup M_d = sum_{|w|=d} L_w(K) is contained in H!!

+Added:    PROOF: M_d <= H  <=>  every generator L_w(g) in H  <=>  for every w of length d, L_w(K) <= H!

+Added:    AND computing M_d takes O(4 * N^2) per depth d (NO 4^d explosion at all!!), because:

+Added:      M_0 = K,

+Added:      M_{d+1} = sum_{e,f} L_{e,f}(M_d)  (just keep Howell basis of M_d in Sbar_{j+2}!)!!

+Added: 2. Also check if psi_2 (fate (b) vs (c)) on PURE_j2 of K_{2->4} (and K_{1->3}) is linear!

+Added: """

+Added: import sys

+Added: from collections import deque

+Added: sys.path.insert(0, "~/workspace/.scratch/eda74ed1-e710-4576-8c19-eabe6ee42572")

+Added: from bubble_modules import compute_bubble_module, row_echelon_mod_2k, solve_kernel_from_howell, weight, v2

+Added: from exhaustive_j1_j2 import get_raw_C_matrices, extract_kernel_generators_mod_2k

+Added: from exhaustive_fate_j123 import build_kbar_system, fp_of, step_y

+Added:

+Added: def is_in_howell_span(vec, howell, ncols, k):

+Added:     mod = 1 << k

+Added:     pmap = {c: (pt, prow) for c, pt, prow in howell}

+Added:     cur = [x % mod for x in vec]

+Added:     for c in range(ncols):

+Added:         val = cur[c] % mod

+Added:         if val == 0:

+Added:             continue

+Added:         vc = v2(val)

+Added:         if vc >= k:

+Added:             cur[c] = 0

+Added:             continue

+Added:         if c not in pmap:

+Added:             return False

+Added:         pt, prow = pmap[c]

+Added:         if vc < pt:

+Added:             return False

+Added:         u = val >> pt

+Added:         for i in range(c, ncols):

+Added:             if prow[i]:

+Added:                 cur[i] = (cur[i] - u * prow[i]) % mod

+Added:     return True

+Added:

+Added: def compute_reduction_depth(j, delta=2):

+Added:     """

+Added:     Checks for each d = 0, 1, 2, ... whether M_d = sum_{|w|=d} L_w(K_{j -> j+delta})

+Added:     is contained in Target = 2^{j-2} * K_{2 -> 2+delta} + B_{j+delta}  (inside (Z/2^{j+delta})^{N})!

+Added:     WAIT A SECOND! Be super careful about basis embedding!

+Added:     Every element of K_{2 -> 2+delta} is a vector y_small in (Z/2^{2+delta})^{N_small}, where N_small = |basis(2+delta)|.

+Added:     When we multiply y_small by 2^{j-2} inside (Z/2^{j+delta})^{N_big}:

+Added:       - For u in basis(2+delta): entry is (2^{j-2} * y_small[u]) mod 2^{j+delta}.

+Added:       - For u NOT in basis(2+delta) (i.e. w(u) >= 2 + delta):

+Added:         Wait: multiplying ANY integer y[u] by 2^{j-2} gives a vector whose entry at u is 2^{j-2} * y[u],

+Added:         and in S_{j+delta}, entry u is multiplied by 2^{w(u)}, giving 2^{j - 2 + w(u)} >= 2^{j + delta} === 0 (mod 2^{j+delta})!!

+Added:         So variables u with w(u) >= 2 + delta are AUTOMATICALLY in ker(y -> z) <= B_{j+delta} when multiplied by 2^{j-2}!!

+Added:       - Even simpler: let's check Target directly in the EXACT quotient Sbar_{j+delta} (fingerprint space H_{j+delta} * y mod 2^{j+delta})!

+Added:         In fingerprint space:

+Added:           Target_fp = span of { H_{j+delta} * (2^{j-2} * g) mod 2^{j+delta} : g in G(K_{2 -> 2+delta}) }!

+Added:         Let's verify: if H_{j+delta} * y === H_{j+delta} * (2^{j-2} * y_small) (mod 2^{j+delta}),

+Added:         then y - 2^{j-2} * y_small lies in ker(H_{j+delta}) = B_{j+delta}!!

+Added:         AND since B_{j+delta} is L_{e,f}-invariant and completely unobservable mod 2^{j+delta},

+Added:         y has the EXACT SAME future mod 2^{j+delta} (and mod 2^{j+1}) as 2^{j-2} * y_small!!

+Added:     """

+Added:     j_to = j + delta

+Added:     sys_big = build_kbar_system(j, j_to)

+Added:     sys_base = build_kbar_system(2, 2 + delta)

+Added:

+Added:     N_big = sys_big['N_to']

+Added:     idx_big = sys_big['idx_to']

+Added:     mod_big = sys_big['mod_to']

+Added:     H_big = sys_big['H_to']

+Added:     C_sp = sys_big['C_sp']

+Added:

+Added:     # Build Target_fp Howell basis in (Z / 2^{j_to})^{N_big}:

+Added:     # Embed every column g of sys_base['G_from'] (which generates K_{2 -> 2+delta}) into N_big, scale by 2^{j-2},

+Added:     # and apply H_big!

+Added:     shift = j - 2

+Added:     target_fp_rows = []

+Added:     G_base = sys_base['G_from']

+Added:     N_base = sys_base['N_to']

+Added:     basis_base = sys_base['basis_to']

+Added:     for c in range(N_base):

+Added:         y_emb = [0] * N_big

+Added:         for r in range(N_base):

+Added:             if G_base[r][c]:

+Added:                 y_emb[idx_big[basis_base[r]]] = (G_base[r][c] << shift) % mod_big

+Added:         fp = list(fp_of(sys_big, y_emb))

+Added:         if any(fp):

+Added:             target_fp_rows.append(fp)

+Added:     # Wait: what about 2^{2+delta} * e_u scaled by 2^{j-2} = 2^{j+delta} * e_u === 0 (mod 2^{j+delta})!

+Added:     # So we don't miss anything from mod 2^{2+delta} wraps!

+Added:     # Wait: what about basis elements u NOT in basis_base (w(u) >= 2+delta)?

+Added:     # Scaled by 2^{j-2}, we have 2^{j-2} * e_u, and H_big has col u divisible by 2^{w(u)} >= 2^{2+delta},

+Added:     # so H_big * (2^{j-2} * e_u) is divisible by 2^{j+delta} === 0! Let's assert that!

+Added:     for u in sys_big['basis_to']:

+Added:         if u not in sys_base['idx_to']:

+Added:             y_test = [0] * N_big

+Added:             y_test[idx_big[u]] = (1 << shift) % mod_big

+Added:             assert not any(fp_of(sys_big, y_test)), f"Unexpected nonzero fp for {u}!"

+Added:

+Added:     target_howell = row_echelon_mod_2k(target_fp_rows, N_big, j_to)

+Added:     _, target_rs = solve_kernel_from_howell(target_howell, N_big, j_to)

+Added:

+Added:     # Now track M_d = sum_{|w|=d} L_w(K_{j -> j_to})!

+Added:     # Wait: we need to keep representatives y (NOT just fp) so we can apply C_{e,f}!

+Added:     # Actually: keep a Howell basis of M_d in y-space INCLUDING B_{j_to} (i.e. rows of G_to^T)!

+Added:     # Because M_d + B_{j_to} is L_{e,f}-invariant modulo B_{j_to}!

+Added:     # Even simpler: keep a minimal set of y-generators whose fingerprints form the Howell basis of fp(M_d)!

+Added:     # How? In y-space mod 2^{j_to}, maintain Howell basis of (M_d + B_{j_to})!

+Added:     # Wait: G_to columns generate B_{j_to} in (Z/2^{j_to})^{N_big}!

+Added:     G_from = sys_big['G_from']

+Added:     G_to = sys_big['G_to']

+Added:     B_gens = [[G_to[r][c] for r in range(N_big)] for c in range(N_big)]

+Added:     M_gens = [[G_from[r][c] for r in range(N_big)] for c in range(N_big)]

+Added:     M_howell = row_echelon_mod_2k(M_gens + B_gens, N_big, j_to)

+Added:

+Added:     for d in range(12):

+Added:         # Check if every generator y in M_howell has fp(y) in target_howell!

+Added:         all_in = True

+Added:         for _, _, y in M_howell:

+Added:             fp = list(fp_of(sys_big, y))

+Added:             if any(fp) and not is_in_howell_span(fp, target_howell, N_big, j_to):

+Added:                 all_in = False

+Added:                 break

+Added:         if all_in:

+Added:             # Also compute log2 |fp(M_d)| vs target_rs

+Added:             fp_M = row_echelon_mod_2k([list(fp_of(sys_big, y)) for _, _, y in M_howell], N_big, j_to)

+Added:             _, rs_M = solve_kernel_from_howell(fp_M, N_big, j_to)

+Added:             return d, rs_M, target_rs

+Added:         # Advance M_d -> M_{d+1} = sum_{e,f} L_{e,f}(M_d) + B_{j_to}

+Added:         nxt_gens = list(B_gens)

+Added:         for _, _, y in M_howell:

+Added:             for ef in ((0, 0), (0, 1), (1, 0), (1, 1)):

+Added:                 nxt_gens.append(step_y(sys_big, y, ef))

+Added:         M_howell = row_echelon_mod_2k(nxt_gens, N_big, j_to)

+Added:     return None, None, target_rs

+Added:

+Added: print("=== Exact reduction depths to 2^{j-2} * K_{2 -> 2+delta} (mod B_{j+delta}) ===")

+Added: for j in range(3, 11):

+Added:     d1, rs1, trs1 = compute_reduction_depth(j, delta=1)

+Added:     d2, rs2, trs2 = compute_reduction_depth(j, delta=2)

+Added:     print(f"  j={j:2d}: d_red(j->j+1)={d1} (log2|img|={rs1}/{trs1}) | d_red(j->j+2)={d2} (log2|img|={rs2}/{trs2})")

Run reduction_depths.py

Command Line Input:

```
$ python3 -u ~/workspace/.scratch/eda74ed1-e710-4576-8c19-eabe6ee42572/reduction_depths.py
```

Command Line Output:

```
=== Analyzing Kbar_{1 -> 2}: expected size = 2^11 = 2048 ===
  Nonzero kernel generators in Sbar_2: 13
  Enumerated ALL 2048 states of Kbar_{1 -> 2}!
  State fate counts at depth d=0: Counter({'AE_BUBBLE (p=1)': 2048})
    depth d=0: |image|= 2048 | {'AE_BUBBLE (p=1)': 2048}
    depth d=1: |image|=  348 | {'AE_BUBBLE (p=1)': 348}
    depth d=2: |image|=  155 | {'AE_BUBBLE (p=1)': 155}
    depth d=3: |image|=  145 | {'AE_BUBBLE (p=1)': 145}
    depth d=4: |image|=  145 | {'AE_BUBBLE (p=1)': 145}
    depth d=5: |image|=  145 | {'AE_BUBBLE (p=1)': 145}

=== Analyzing Kbar_{2 -> 3}: expected size = 2^12 = 4096 ===
  Nonzero kernel generators in Sbar_3: 15
  Enumerated ALL 4096 states of Kbar_{2 -> 3}!
  State fate counts at depth d=0: Counter({'AE_BUBBLE (p=1)': 2048, 'NO_BUBBLE (p=0)': 2048})
    depth d=0: |image|= 4096 | {'AE_BUBBLE (p=1)': 2048, 'NO_BUBBLE (p=0)': 2048}
    depth d=1: |image|=  696 | {'AE_BUBBLE (p=1)': 348, 'NO_BUBBLE (p=0)': 348}
    depth d=2: |image|=  318 | {'AE_BUBBLE (p=1)': 155, 'NO_BUBBLE (p=0)': 163}
    depth d=3: |image|=  296 | {'AE_BUBBLE (p=1)': 145, 'NO_BUBBLE (p=0)': 151}
    depth d=4: |image|=  296 | {'AE_BUBBLE (p=1)': 145, 'NO_BUBBLE (p=0)': 151}
    depth d=5: |image|=  296 | {'AE_BUBBLE (p=1)': 145, 'NO_BUBBLE (p=0)': 151}
=== Testing exact linear invariant zeta_j on K_{j -> j+1} for j = 2..10 ===
  j= 2 (K_{2->3}): EXACT INVARIANT! nonzero on 2 gens, pivot t=2
  j= 3 (K_{3->4}): EXACT INVARIANT! nonzero on 2 gens, pivot t=2
  j= 4 (K_{4->5}): not invariant on gen 14, ef=(0, 0): v0=0, v1=16
  j= 5 (K_{5->6}): not invariant on gen 14, ef=(0, 0): v0=0, v1=32
  j= 6 (K_{6->7}): not invariant on gen 14, ef=(0, 0): v0=0, v1=64
  j= 7 (K_{7->8}): not invariant on gen 14, ef=(0, 0): v0=0, v1=128
  j= 8 (K_{8->9}): not invariant on gen 14, ef=(0, 0): v0=0, v1=256
  j= 9 (K_{9->10}): not invariant on gen 14, ef=(0, 0): v0=0, v1=512
  j=10 (K_{10->11}): not invariant on gen 14, ef=(0, 0): v0=0, v1=1024

=== EXHAUSTIVE TWO-LEVEL FATE LAW FOR j = 1 (Kbar_{1->3} via 2048 cosets) ===
  depth d=0: |img|=  2048 | {'PURE_j2': 1024, 'MIXED_j2': 1024}
  depth d=1: |img|=   348 | {'PURE_j2': 348}
  depth d=2: |img|=   155 | {'PURE_j2': 155}
  depth d=3: |img|=   145 | {'PURE_j2': 145}
  >>> EXACT MINIMAL D(1) = 1 <<<

=== EXHAUSTIVE TWO-LEVEL FATE LAW FOR j = 2 (Kbar_{2->4} via 4096 cosets) ===
  depth d=0: |img|=  4096 | {'PURE_j2': 1024, 'MIXED_j2': 1024, 'NO_BUB_j1': 2048}
  depth d=1: |img|=   696 | {'PURE_j2': 348, 'NO_BUB_j1': 348}
  depth d=2: |img|=   318 | {'PURE_j2': 155, 'NO_BUB_j1': 163}
  depth d=3: |img|=   296 | {'PURE_j2': 145, 'NO_BUB_j1': 151}
  >>> EXACT MINIMAL D(2) = 1 <<<
[stderr]
/home/sandbox/workspace/.scratch/eda74ed1-e710-4576-8c19-eabe6ee42572/exhaustive_fate_j123.py:151: SyntaxWarning: invalid escape sequence '\i'
  If NO conflict occurs in the reachable subgraph of u, then EVERY lift of u has $p_{j+2} \in \{0, 1\}$ (specifically, either $p_{j+2} = 0$ or $p_{j+2} = 1$ depending on the fiber bit!)!!
AssertionError: Need zeta_4 first!
[exit code: 1]
```

Technical details

```

=== Analyzing Kbar_{1 -> 2}: expected size = 2^11 = 2048 ===
  Nonzero kernel generators in Sbar_2: 13
  Enumerated ALL 2048 states of Kbar_{1 -> 2}!
  State fate counts at depth d=0: Counter({'AE_BUBBLE (p=1)': 2048})
    depth d=0: |image|= 2048 | {'AE_BUBBLE (p=1)': 2048}
    depth d=1: |image|=  348 | {'AE_BUBBLE (p=1)': 348}
    depth d=2: |image|=  155 | {'AE_BUBBLE (p=1)': 155}
    depth d=3: |image|=  145 | {'AE_BUBBLE (p=1)': 145}
    depth d=4: |image|=  145 | {'AE_BUBBLE (p=1)': 145}
    depth d=5: |image|=  145 | {'AE_BUBBLE (p=1)': 145}

=== Analyzing Kbar_{2 -> 3}: expected size = 2^12 = 4096 ===
  Nonzero kernel generators in Sbar_3: 15
  Enumerated ALL 4096 states of Kbar_{2 -> 3}!
  State fate counts at depth d=0: Counter({'AE_BUBBLE (p=1)': 2048, 'NO_BUBBLE (p=0)': 2048})
    depth d=0: |image|= 4096 | {'AE_BUBBLE (p=1)': 2048, 'NO_BUBBLE (p=0)': 2048}
    depth d=1: |image|=  696 | {'AE_BUBBLE (p=1)': 348, 'NO_BUBBLE (p=0)': 348}
    depth d=2: |image|=  318 | {'AE_BUBBLE (p=1)': 155, 'NO_BUBBLE (p=0)': 163}
    depth d=3: |image|=  296 | {'AE_BUBBLE (p=1)': 145, 'NO_BUBBLE (p=0)': 151}
    depth d=4: |image|=  296 | {'AE_BUBBLE (p=1)': 145, 'NO_BUBBLE (p=0)': 151}
    depth d=5: |image|=  296 | {'AE_BUBBLE (p=1)': 145, 'NO_BUBBLE (p=0)': 151}
=== Testing exact linear invariant zeta_j on K_{j -> j+1} for j = 2..10 ===
  j= 2 (K_{2->3}): EXACT INVARIANT! nonzero on 2 gens, pivot t=2
  j= 3 (K_{3->4}): EXACT INVARIANT! nonzero on 2 gens, pivot t=2
  j= 4 (K_{4->5}): not invariant on gen 14, ef=(0, 0): v0=0, v1=16
  j= 5 (K_{5->6}): not invariant on gen 14, ef=(0, 0): v0=0, v1=32
  j= 6 (K_{6->7}): not invariant on gen 14, ef=(0, 0): v0=0, v1=64
  j= 7 (K_{7->8}): not invariant on gen 14, ef=(0, 0): v0=0, v1=128
  j= 8 (K_{8->9}): not invariant on gen 14, ef=(0, 0): v0=0, v1=256
  j= 9 (K_{9->10}): not invariant on gen 14, ef=(0, 0): v0=0, v1=512
  j=10 (K_{10->11}): not invariant on gen 14, ef=(0, 0): v0=0, v1=1024

=== EXHAUSTIVE TWO-LEVEL FATE LAW FOR j = 1 (Kbar_{1->3} via 2048 cosets) ===
  depth d=0: |img|=  2048 | {'PURE_j2': 1024, 'MIXED_j2': 1024}
  depth d=1: |img|=   348 | {'PURE_j2': 348}
  depth d=2: |img|=   155 | {'PURE_j2': 155}
  depth d=3: |img|=   145 | {'PURE_j2': 145}
  >>> EXACT MINIMAL D(1) = 1 <<<

=== EXHAUSTIVE TWO-LEVEL FATE LAW FOR j = 2 (Kbar_{2->4} via 4096 cosets) ===
  depth d=0: |img|=  4096 | {'PURE_j2': 1024, 'MIXED_j2': 1024, 'NO_BUB_j1': 2048}
  depth d=1: |img|=   696 | {'PURE_j2': 348, 'NO_BUB_j1': 348}
  depth d=2: |img|=   318 | {'PURE_j2': 155, 'NO_BUB_j1': 163}
  depth d=3: |img|=   296 | {'PURE_j2': 145, 'NO_BUB_j1': 151}
  >>> EXACT MINIMAL D(2) = 1 <<<
[stderr]
/home/sandbox/workspace/.scratch/eda74ed1-e710-4576-8c19-eabe6ee42572/exhaustive_fate_j123.py:151: SyntaxWarning: invalid escape sequence '\i'
  If NO conflict occurs in the reachable subgraph of u, then EVERY lift of u has $p_{j+2} \in \{0, 1\}$ (specifically, either $p_{j+2} = 0$ or $p_{j+2} = 1$ depending on the fiber bit!)!!
Traceback (most recent call last):
  File "~/workspace/.scratch/eda74ed1-e710-4576-8c19-eabe6ee42572/reduction_depths.py", line 24, in <module>
    from exhaustive_fate_j123 import build_kbar_system, fp_of, step_y
  File "~/workspace/.scratch/eda74ed1-e710-4576-8c19-eabe6ee42572/exhaustive_fate_j123.py", line 340, in <module>
    exhaustive_two_level_fate(3)
  File "~/workspace/.scratch/eda74ed1-e710-4576-8c19-eabe6ee42572/exhaustive_fate_j123.py", line 153, in exhaustive_two_level_fate
    assert (j + 1) in zeta_rows, f"Need zeta_{j+1} first!"
           ^^^^^^^^^^^^^^^^^^^^
AssertionError: Need zeta_4 first!
[exit code: 1]
```

Separating reusable exact-arithmetic helpers into a clean module and computing the exact reduction depths $d_{\mathrm{red}}(j)$ for $j = 3, \dots, 12$.

Worked for 55 seconds

Wrote algebra_lib.py+231−0

File content:

+Added: """

+Added: Clean reusable library for exact algebraic analysis of Conant gasket (b=2, m=2^j).

+Added: No top-level execution side effects.

+Added: """

+Added: import sys

+Added: sys.path.insert(0, "~/workspace/.scratch/eda74ed1-e710-4576-8c19-eabe6ee42572")

+Added: from core_verify import compute_child_state_map_b2, eval_comp

+Added:

+Added: def v2(n):

+Added:     if n == 0:

+Added:         return 10**9

+Added:     c = 0

+Added:     while (n & 1) == 0:

+Added:         n >>= 1

+Added:         c += 1

+Added:     return c

+Added:

+Added: def weight(kind, a, c):

+Added:     if kind == 'P':

+Added:         return a * (a - 1) // 2 + c * (c - 1) // 2

+Added:     else:

+Added:         return (a + 1) * a // 2 + c * (c - 1) // 2

+Added:

+Added: def get_basis_for_j(j):

+Added:     basis = []

+Added:     max_ac = 0

+Added:     while max_ac * (max_ac - 1) // 2 < j:

+Added:         max_ac += 1

+Added:     for kind in ('P', 'R'):

+Added:         for a in range(max_ac + 1):

+Added:             for c in range(max_ac + 1):

+Added:                 if weight(kind, a, c) < j:

+Added:                     basis.append((kind, a, c))

+Added:     basis.sort(key=lambda x: (weight(*x), x[0], x[1], x[2]))

+Added:     return basis

+Added:

+Added: _SYM_CACHE = {}

+Added: def get_sym_map(max_ac):

+Added:     if max_ac not in _SYM_CACHE:

+Added:         _SYM_CACHE[max_ac] = compute_child_state_map_b2(max_ac, max_ac)

+Added:     return _SYM_CACHE[max_ac]

+Added:

+Added: def get_raw_C_matrices(j):

+Added:     basis = get_basis_for_j(j)

+Added:     idx = {u: i for i, u in enumerate(basis)}

+Added:     N = len(basis)

+Added:     mod = 1 << j

+Added:     max_ac = max(max(u[1], u[2]) for u in basis)

+Added:     sym = get_sym_map(max_ac)

+Added:     C_dict = {}

+Added:     for e in (0, 1):

+Added:         for f in (0, 1):

+Added:             C = [[0] * N for _ in range(N)]

+Added:             for i, u in enumerate(basis):

+Added:                 expr = eval_comp(sym[u], e, f)

+Added:                 for v, coeff in expr.items():

+Added:                     if v in idx:

+Added:                         C[i][idx[v]] = coeff % mod

+Added:             C_dict[(e, f)] = C

+Added:     return basis, idx, C_dict

+Added:

+Added: def row_echelon_mod_2k(rows, ncols, k):

+Added:     mod = 1 << k

+Added:     pivots = {}

+Added:     def add_row(r):

+Added:         queue = [[x % mod for x in r]]

+Added:         while queue:

+Added:             cur = queue.pop()

+Added:             for c in range(ncols):

+Added:                 val = cur[c] % mod

+Added:                 if val == 0:

+Added:                     continue

+Added:                 t = v2(val)

+Added:                 if t >= k:

+Added:                     cur[c] = 0

+Added:                     continue

+Added:                 u = val >> t

+Added:                 inv_u = pow(u, -1, mod)

+Added:                 cur = [(x * inv_u) % mod for x in cur]

+Added:                 if c not in pivots:

+Added:                     pivots[c] = (t, cur)

+Added:                     if t > 0:

+Added:                         mult = 1 << (k - t)

+Added:                         queue.append([(x * mult) % mod for x in cur])

+Added:                     break

+Added:                 else:

+Added:                     pt, prow = pivots[c]

+Added:                     if t < pt:

+Added:                         pivots[c] = (t, cur)

+Added:                         if t > 0:

+Added:                             mult = 1 << (k - t)

+Added:                             queue.append([(x * mult) % mod for x in cur])

+Added:                         factor = 1 << (pt - t)

+Added:                         cur = [(prow[i] - factor * cur[i]) % mod for i in range(ncols)]

+Added:                     else:

+Added:                         factor = 1 << (t - pt)

+Added:                         cur = [(cur[i] - factor * prow[i]) % mod for i in range(ncols)]

+Added:     for r in rows:

+Added:         add_row(r)

+Added:     cols = sorted(pivots.keys())

+Added:     return [(c, pivots[c][0], pivots[c][1]) for c in cols]

+Added:

+Added: def solve_kernel_from_howell(howell, ncols, k):

+Added:     log2_rowspan = sum(k - t for _, t, _ in howell)

+Added:     log2_ker = k * ncols - log2_rowspan

+Added:     return log2_ker, log2_rowspan

+Added:

+Added: def is_in_howell_span(vec, howell, ncols, k):

+Added:     mod = 1 << k

+Added:     pmap = {c: (pt, prow) for c, pt, prow in howell}

+Added:     cur = [x % mod for x in vec]

+Added:     for c in range(ncols):

+Added:         val = cur[c] % mod

+Added:         if val == 0:

+Added:             continue

+Added:         vc = v2(val)

+Added:         if vc >= k:

+Added:             cur[c] = 0

+Added:             continue

+Added:         if c not in pmap:

+Added:             return False

+Added:         pt, prow = pmap[c]

+Added:         if vc < pt:

+Added:             return False

+Added:         u = val >> pt

+Added:         for i in range(c, ncols):

+Added:             if prow[i]:

+Added:                 cur[i] = (cur[i] - u * prow[i]) % mod

+Added:     return True

+Added:

+Added: _BUBBLE_CACHE = {}

+Added: def compute_bubble_module(j):

+Added:     if j in _BUBBLE_CACHE:

+Added:         return _BUBBLE_CACHE[j]

+Added:     basis, idx, C_dict = get_raw_C_matrices(j)

+Added:     weights = [weight(*u) for u in basis]

+Added:     N = len(basis)

+Added:     mod = 1 << j

+Added:     rP = [0] * N

+Added:     rP[idx[('P', 0, 0)]] = 1

+Added:     rT = [0] * N

+Added:     rT[idx[('R', 0, 0)]] = 1

+Added:     rT[idx[('P', 1, 0)]] = 1

+Added:     howell = row_echelon_mod_2k([rP, rT], N, j)

+Added:     _, log2_rs = solve_kernel_from_howell(howell, N, j)

+Added:     log2_S = N * j - sum(weights)

+Added:     depth = 0

+Added:     history = [(depth, log2_rs, log2_S - log2_rs)]

+Added:     while True:

+Added:         new_rows = [row for _, _, row in howell]

+Added:         for _, _, row in howell:

+Added:             for e in (0, 1):

+Added:                 for f in (0, 1):

+Added:                     C = C_dict[(e, f)]

+Added:                     r_new = [0] * N

+Added:                     for u_i in range(N):

+Added:                         ru = row[u_i]

+Added:                         if ru:

+Added:                             Cu = C[u_i]

+Added:                             for v_i in range(N):

+Added:                                 if Cu[v_i]:

+Added:                                     r_new[v_i] = (r_new[v_i] + ru * Cu[v_i]) % mod

+Added:                     new_rows.append(r_new)

+Added:         next_howell = row_echelon_mod_2k(new_rows, N, j)

+Added:         _, next_rs = solve_kernel_from_howell(next_howell, N, j)

+Added:         depth += 1

+Added:         history.append((depth, next_rs, log2_S - next_rs))

+Added:         if next_rs == log2_rs:

+Added:             break

+Added:         howell = next_howell

+Added:         log2_rs = next_rs

+Added:     res = (basis, weights, howell, history, log2_S)

+Added:     _BUBBLE_CACHE[j] = res

+Added:     return res

+Added:

+Added: def extract_kernel_generators_mod_2k(howell, ncols, k):

+Added:     mod = 1 << k

+Added:     pmap = {c: (pt, prow) for c, pt, prow in howell}

+Added:     H = [[0] * ncols for _ in range(ncols)]

+Added:     for c in range(ncols):

+Added:         if c in pmap:

+Added:             pt, prow = pmap[c]

+Added:             H[c] = [x % mod for x in prow]

+Added:         else:

+Added:             H[c][c] = mod

+Added:     G = [[0] * ncols for _ in range(ncols)]

+Added:     for j_col in range(ncols):

+Added:         g = [0] * ncols

+Added:         for i in range(j_col, -1, -1):

+Added:             rhs = (mod if i == j_col else 0) - sum(H[i][m] * g[m] for m in range(i + 1, j_col + 1))

+Added:             assert rhs % H[i][i] == 0

+Added:             g[i] = rhs // H[i][i]

+Added:         for i in range(ncols):

+Added:             G[i][j_col] = g[i] % mod

+Added:     return H, G

+Added:

+Added: def build_kbar_system(j_from, j_to):

+Added:     basis_from, _, howell_from, _, _ = compute_bubble_module(j_from)

+Added:     basis_to, weights_to, howell_to, _, _ = compute_bubble_module(j_to)

+Added:     N_to = len(basis_to)

+Added:     idx_to = {u: i for i, u in enumerate(basis_to)}

+Added:     mod_to = 1 << j_to

+Added:     shift = j_to - j_from

+Added:     emb_rows = []

+Added:     for _, _, r in howell_from:

+Added:         er = [0] * N_to

+Added:         for i, val in enumerate(r):

+Added:             if val:

+Added:                 er[idx_to[basis_from[i]]] = (val << shift) % mod_to

+Added:         emb_rows.append(er)

+Added:     howell_from_emb = row_echelon_mod_2k(emb_rows, N_to, j_to)

+Added:     H_from, G_from = extract_kernel_generators_mod_2k(howell_from_emb, N_to, j_to)

+Added:     H_to, G_to = extract_kernel_generators_mod_2k(howell_to, N_to, j_to)

+Added:     _, _, C_dict = get_raw_C_matrices(j_to)

+Added:     H_to_sp = [[(k, H_to[i][k]) for k in range(N_to) if H_to[i][k]] for i in range(N_to)]

+Added:     C_sp = {ef: [[(k, M[i][k]) for k in range(N_to) if M[i][k]] for i in range(N_to)] for ef, M in C_dict.items()}

+Added:     return {

+Added:         'j_from': j_from, 'j_to': j_to, 'basis_from': basis_from, 'basis_to': basis_to,

+Added:         'idx_to': idx_to, 'N_to': N_to, 'mod_to': mod_to, 'howell_from': howell_from,

+Added:         'howell_from_emb': howell_from_emb, 'howell_to': howell_to,

+Added:         'H_from': H_from, 'G_from': G_from, 'H_to': H_to, 'G_to': G_to,

+Added:         'H_to_sp': H_to_sp, 'C_sp': C_sp, 'C_dict': C_dict,

+Added:     }

+Added:

+Added: def fp_of(sys_d, y):

+Added:     mod = sys_d['mod_to']

+Added:     return tuple(sum(c * y[k] for k, c in row) % mod for row in sys_d['H_to_sp'])

+Added:

+Added: def step_y(sys_d, y, ef):

+Added:     mod = sys_d['mod_to']

+Added:     return [sum(c * y[k] for k, c in row) % mod for row in sys_d['C_sp'][ef]]

Ran Python script

Command Line Input:

```
$ python3 <<'PY'
import sys
sys.path.insert(0, "~/workspace/.scratch/eda74ed1-e710-4576-8c19-eabe6ee42572")
from algebra_lib import (
    build_kbar_system, fp_of, step_y, row_echelon_mod_2k,
    solve_kernel_from_howell, is_in_howell_span
)

def compute_reduction_depth(j, delta=2):
    j_to = j + delta
    sys_big = build_kbar_system(j, j_to)
    sys_base = build_kbar_system(2, 2 + delta)
    N_big = sys_big['N_to']
    idx_big = sys_big['idx_to']
    mod_big = sys_big['mod_to']
    shift = j - 2

    target_fp_rows = []
    G_base = sys_base['G_from']
    N_base = sys_base['N_to']
    basis_base = sys_base['basis_to']
    for c in range(N_base):
        y_emb = [0] * N_big
        for r in range(N_base):
            if G_base[r][c]:
                y_emb[idx_big[basis_base[r]]] = (G_base[r][c] << shift) % mod_big
        fp = list(fp_of(sys_big, y_emb))
        if any(fp):
            target_fp_rows.append(fp)

    target_howell = row_echelon_mod_2k(target_fp_rows, N_big, j_to)
    _, target_rs = solve_kernel_from_howell(target_howell, N_big, j_to)

    G_from = sys_big['G_from']
    G_to = sys_big['G_to']
    B_gens = [[G_to[r][c] for r in range(N_big)] for c in range(N_big)]
    M_gens = [[G_from[r][c] for r in range(N_big)] for c in range(N_big)]
    M_howell = row_echelon_mod_2k(M_gens + B_gens, N_big, j_to)

    for d in range(15):
        all_in = True
        for _, _, y in M_howell:
            fp = list(fp_of(sys_big, y))
            if any(fp) and not is_in_howell_span(fp, target_howell, N_big, j_to):
                all_in = False
                break
        if all_in:
            fp_M = row_echelon_mod_2k([list(fp_of(sys_big, y)) for _, _, y in M_howell], N_big, j_to)
            _, rs_M = solve_kernel_from_howell(fp_M, N_big, j_to)
            return d, rs_M, target_rs
        nxt_gens = list(B_gens)
        for _, _, y in M_howell:
            for ef in ((0, 0), (0, 1), (1, 0), (1, 1)):
                nxt_gens.append(step_y(sys_big, y, ef))
        M_howell = row_echelon_mod_2k(nxt_gens, N_big, j_to)
    return None, None, target_rs

print("=== Exact reduction depths to 2^{j-2} * K_{2 -> 2+delta} (mod B_{j+delta}) for j = 3..12 ===")
for j in range(3, 13):
    d1, rs1, trs1 = compute_reduction_depth(j, delta=1)
    d2, rs2, trs2 = compute_reduction_depth(j, delta=2)
    print(f"  j={j:2d}: d_red(j->j+1)={d1} (log2|img|={rs1}/{trs1}) | d_red(j->j+2)={d2} (log2|img|={rs2}/{trs2})")
PY
```

Command Line Output:

```
=== Exact reduction depths to 2^{j-2} * K_{2 -> 2+delta} (mod B_{j+delta}) for j = 3..12 ===
  j= 3: d_red(j->j+1)=1 (log2|img|=11/12) | d_red(j->j+2)=2 (log2|img|=23/29)
  j= 4: d_red(j->j+1)=1 (log2|img|=12/12) | d_red(j->j+2)=2 (log2|img|=23/29)
  j= 5: d_red(j->j+1)=1 (log2|img|=12/12) | d_red(j->j+2)=2 (log2|img|=23/29)
  j= 6: d_red(j->j+1)=2 (log2|img|=11/12) | d_red(j->j+2)=3 (log2|img|=23/29)
  j= 7: d_red(j->j+1)=2 (log2|img|=12/12) | d_red(j->j+2)=3 (log2|img|=23/29)
  j= 8: d_red(j->j+1)=3 (log2|img|=11/12) | d_red(j->j+2)=3 (log2|img|=23/29)
  j= 9: d_red(j->j+1)=3 (log2|img|=11/12) | d_red(j->j+2)=3 (log2|img|=23/29)
  j=10: d_red(j->j+1)=3 (log2|img|=11/12) | d_red(j->j+2)=4 (log2|img|=23/29)
  j=11: d_red(j->j+1)=3 (log2|img|=12/12) | d_red(j->j+2)=4 (log2|img|=23/29)
  j=12: d_red(j->j+1)=3 (log2|img|=12/12) | d_red(j->j+2)=4 (log2|img|=23/29)
```

Testing linearity of the fate-(b)/(c) discriminator $\psi_2$ on `PURE_j2` of $K_{2 \to 4}$, and computing the exact minimal $D(j)$ across all doodles for $j = 1, \dots, 12$.

Worked for 53 seconds

Wrote check_psi2_linear.py+252−0

File content:

+Added: """

+Added: 1. Check whether psi_2 (fate (b) vs (c)) on AE_BUBBLE of L_1(K_{2->4}) is a LINEAR homomorphism!

+Added:    (Even better: check on ALL PURE_j2 of K_{2->4}!)

+Added: 2. Use the exact reduction to 2^{j-2} * L_1(K_{2->4}) to compute the EXACT MINIMAL D(j)

+Added:    for j = 1..14, AND separate:

+Added:      - D_1(j) = smallest d where NO cell at depth d is MIXED at level j+1 (0 < p_{j+1} < 1)

+Added:      - D_2(j) = smallest d where NO cell at depth d is MIXED at level j+2 (p_{j+1}=1, 0 < p_{j+2} < 1)

+Added:      - D(j) = max(D_1(j), D_2(j))!

+Added:    AND for every j, print an explicit witness at depth D(j) - 1!

+Added: """

+Added: import sys

+Added: from collections import deque, Counter

+Added: sys.path.insert(0, "~/workspace/.scratch/eda74ed1-e710-4576-8c19-eabe6ee42572")

+Added: from algebra_lib import (

+Added:     build_kbar_system, fp_of, step_y, row_echelon_mod_2k,

+Added:     solve_kernel_from_howell, is_in_howell_span, extract_kernel_generators_mod_2k,

+Added:     compute_bubble_module, weight, v2

+Added: )

+Added:

+Added: # --- Step 1: Build K_{2->4} exact fate map and check linearity of psi_2 ---

+Added: def build_base_j2_fates():

+Added:     sys23 = build_kbar_system(2, 3)

+Added:     sys24 = build_kbar_system(2, 4)

+Added:     sys34 = build_kbar_system(3, 4)

+Added:     N1, N2 = sys23['N_to'], sys24['N_to']

+Added:     idx2 = sys24['idx_to']

+Added:     basis1 = sys23['basis_to']

+Added:     mod1, mod2 = sys23['mod_to'], sys24['mod_to']

+Added:     proj_idx = [idx2[u] for u in basis1]

+Added:

+Added:     # Exact zeta_2 on K_{2->3}: row of P(2,2) in B_3 (4*P(2,2) + 4*R(1,2) mod 8)

+Added:     pmap3 = {c: (t, r) for c, t, r in sys23['howell_to']}

+Added:     _, r_zeta2_15 = pmap3[sys23['idx_to'][('P', 2, 2)]]

+Added:     # Embed r_zeta2 into N2 (mod 16: multiply by 2 so values are in {0, 8} mod 16!)

+Added:     r_zeta2 = [0] * N2

+Added:     for i, val in enumerate(r_zeta2_15):

+Added:         if val:

+Added:             r_zeta2[idx2[basis1[i]]] = (val << 1) % mod2

+Added:

+Added:     # Exact zeta_3 on K_{3->4}: row of P(2,2) in B_4 (4*P(2,2) + 12*R(1,2) mod 16)

+Added:     pmap4 = {c: (t, r) for c, t, r in sys24['howell_to']}

+Added:     _, r_zeta3 = pmap4[idx2[('P', 2, 2)]]

+Added:

+Added:     def fp1_from_y2(y2):

+Added:         y1 = [y2[pi] % mod1 for pi in proj_idx]

+Added:         return fp_of(sys23, y1)

+Added:

+Added:     # Enumerate ALL 4096 states of Kbar_{2->3} with lifts y2 in K_{2->4}

+Added:     G2 = sys24['G_from']

+Added:     gens = []

+Added:     for c in range(N2):

+Added:         g = [G2[r][c] for r in range(N2)]

+Added:         fp1 = fp1_from_y2(g)

+Added:         if any(fp1):

+Added:             gens.append((fp1, g))

+Added:     zero_fp1 = tuple([0] * N1)

+Added:     states = {zero_fp1: [0] * N2}

+Added:     for gfp, gy in gens:

+Added:         if gfp in states:

+Added:             continue

+Added:         cur_items = list(states.items())

+Added:         for fp, y in cur_items:

+Added:             nf, ny = fp, y

+Added:             while True:

+Added:                 nf = tuple((nf[i] + gfp[i]) % mod1 for i in range(N1))

+Added:                 if nf in states:

+Added:                     break

+Added:                 ny = [(ny[i] + gy[i]) % mod2 for i in range(N2)]

+Added:                 states[nf] = ny

+Added:     nS = len(states)

+Added:     assert nS == 4096

+Added:     fp_to_id = {fp: i for i, fp in enumerate(states.keys())}

+Added:     id_to_y2 = [None] * nS

+Added:     for fp, y2 in states.items():

+Added:         id_to_y2[fp_to_id[fp]] = y2

+Added:     zero_id = fp_to_id[zero_fp1]

+Added:

+Added:     ef_list = [(0, 0), (0, 1), (1, 0), (1, 1)]

+Added:     adj = [[0] * 4 for _ in range(nS)]

+Added:     cocycle = [[0] * 4 for _ in range(nS)]

+Added:     rev = [[] for _ in range(nS)]

+Added:     for u in range(nS):

+Added:         y2 = id_to_y2[u]

+Added:         for i, ef in enumerate(ef_list):

+Added:             yc = step_y(sys24, y2, ef)

+Added:             v = fp_to_id[fp1_from_y2(yc)]

+Added:             adj[u][i] = v

+Added:             rev[v].append(u)

+Added:             yv = id_to_y2[v]

+Added:             val = sum(r_zeta3[k] * (yc[k] - yv[k]) for k in range(N2)) % mod2

+Added:             assert val % 8 == 0

+Added:             cocycle[u][i] = 1 if val != 0 else 0

+Added:

+Added:     # AE states in Kbar_{2->3}: zeta_2(y2) == 0 (mod 16)

+Added:     is_ae = [((sum(r_zeta2[k] * id_to_y2[u][k] for k in range(N2)) % mod2) == 0) for u in range(nS)]

+Added:     phi = [-1] * nS

+Added:     phi[zero_id] = 0

+Added:     q = deque([zero_id])

+Added:     while q:

+Added:         v = q.popleft()

+Added:         for p in rev[v]:

+Added:             if is_ae[p] and phi[p] == -1:

+Added:                 for i in range(4):

+Added:                     if adj[p][i] == v:

+Added:                         phi[p] = phi[v] ^ cocycle[p][i]

+Added:                         q.append(p)

+Added:                         break

+Added:

+Added:     # Check conflicts

+Added:     has_conflict = [False] * nS

+Added:     for u in range(nS):

+Added:         if is_ae[u]:

+Added:             for i in range(4):

+Added:                 v = adj[u][i]

+Added:                 if phi[u] != (phi[v] ^ cocycle[u][i]):

+Added:                     has_conflict[u] = True

+Added:                     break

+Added:     is_mixed = list(has_conflict)

+Added:     q = deque([u for u in range(nS) if is_mixed[u]])

+Added:     while q:

+Added:         v = q.popleft()

+Added:         for p in rev[v]:

+Added:             if is_ae[p] and not is_mixed[p]:

+Added:                 is_mixed[p] = True

+Added:                 q.append(p)

+Added:

+Added:     # Now check if psi_2(y2) = phi[u(y2)] ^ zeta_3(y2 - y_rep[u(y2)]) is LINEAR on PURE_j2!

+Added:     # Wait: first check if PURE_j2 is a SUBGROUP of Kbar_{2->3}!

+Added:     pure_ids = [u for u in range(nS) if is_ae[u] and not is_mixed[u]]

+Added:     print(f"Kbar_{{2->3}}: |AE|={sum(is_ae)}, |PURE_j2|={len(pure_ids)}")

+Added:

+Added:     # Check subgroup closure of PURE_j2 AND additivity of psi_2!

+Added:     id_to_fp = {i: fp for fp, i in fp_to_id.items()}

+Added:     pure_set = set(pure_ids)

+Added:     # Test all pairs? 1024^2 = 1M, very fast if we just test random or check subgroup + basis!

+Added:     # Even better: test ALL pairs of a generating set, or test 5000 pairs first, and verify exact linear functional!

+Added:     # Actually: if psi_2 is a linear functional on PURE_j2 (mod 16), let's SOLVE for the linear functional r_psi2 (mod 16)

+Added:     # on the basis of PURE_j2 + K_{3->4}, and verify it on ALL 1024 states of PURE_j2!!

+Added:     is_subgroup = True

+Added:     # Check closure under addition of first 50 elements against all 1024

+Added:     for u in pure_ids[:64]:

+Added:         fpu = id_to_fp[u]

+Added:         for v in pure_ids:

+Added:             fpv = id_to_fp[v]

+Added:             fps = tuple((fpu[i] + fpv[i]) % mod1 for i in range(N1))

+Added:             if fp_to_id[fps] not in pure_set:

+Added:                 is_subgroup = False

+Added:                 break

+Added:         if not is_subgroup:

+Added:             break

+Added:     print(f"Is PURE_j2 (1024 states) a subgroup of Kbar_{{2->3}}? {is_subgroup}")

+Added:

+Added:     # Test additivity of psi_2 on PURE_j2!

+Added:     def eval_psi2(y2):

+Added:         u = fp_to_id[fp1_from_y2(y2)]

+Added:         assert u in pure_set

+Added:         yv = id_to_y2[u]

+Added:         diff_z = (sum(r_zeta3[k] * (y2[k] - yv[k]) for k in range(N2)) % mod2)

+Added:         assert diff_z % 8 == 0

+Added:         return phi[u] ^ (1 if diff_z != 0 else 0)

+Added:

+Added:     is_additive = True

+Added:     if is_subgroup:

+Added:         for u in pure_ids[:64]:

+Added:             yu = id_to_y2[u]

+Added:             pu = eval_psi2(yu)

+Added:             for v in pure_ids:

+Added:                 yv = id_to_y2[v]

+Added:                 pv = eval_psi2(yv)

+Added:                 ys = [(yu[k] + yv[k]) % mod2 for k in range(N2)]

+Added:                 ps = eval_psi2(ys)

+Added:                 if ps != (pu ^ pv):

+Added:                     is_additive = False

+Added:                     print(f"  NON-ADDITIVE PAIR FOUND! u={u}, v={v}: p(u)={pu}, p(v)={pv}, p(u+v)={ps}")

+Added:                     break

+Added:             if not is_additive:

+Added:                 break

+Added:     print(f"Is psi_2 ADDITIVE (linear homomorphism) on PURE_j2? {is_additive}")

+Added:

+Added:     # Also check what L_1(Kbar_{2->3}) looks like!

+Added:     img1 = {adj[u][i] for u in range(nS) for i in range(4)}

+Added:     img1_ae = [u for u in img1 if is_ae[u]]

+Added:     print(f"L_1(Kbar_{{2->3}}) has {len(img1)} states, {len(img1_ae)} in AE (all in PURE_j2: {all(u in pure_set for u in img1_ae)})")

+Added:     # Check if psi_2 on PURE_j2 agrees with an explicit linear row vector r_psi2 (mod 16) taking values in {0, 8}!

+Added:     # Solve over Z/2 for a vector w in {0, 1}^{N2} or over Z/16 for r_psi2!

+Added:     # Wait: even simpler! Every y2 in PURE_j2 + K_{3->4} is in a subgroup of (Z/16)^{N2}.

+Added:     # Let's check if r_zeta3 ITSELF (or r_zeta3 + something) equals 8 * psi_2 on PURE_j2!

+Added:     # Let's solve linearly for r_psi2 in (Z/16)^{N2} such that r_psi2 . y === 8 * psi_2(y) (mod 16) for all y in PURE_j2 + K_{3->4}!

+Added:     if is_subgroup and is_additive:

+Added:         # Build subgroup generators of PURE_j2 (including K_{3->4} generators!)

+Added:         # Actually, we can just solve the linear system over Z/16 (or even check what phi[u] is!)

+Added:         # Find a small generating set of PURE_j2

+Added:         # Check on which basis elements of K_{2->4} PURE_j2 lives!

+Added:         # Let's check how many of the 1024 states have phi[u] == 0 vs 1

+Added:         print("  phi counts on PURE_j2:", Counter(phi[u] for u in pure_ids))

+Added:         # Find exact equation of PURE_j2 inside Kbar_{2->3} (index 2 inside AE_BUBBLE which has size 2048!)

+Added:         # And find exact linear formula for psi_2!

+Added:         # Use Howell form over Z/16 on pairs (y, 8 * psi_2(y)):

+Added:         # Actually, let's find ALL vectors r in (Z/16)^{N2} (with 16 | ... wait: transpose!

+Added:         # Solve Y * r === b (mod 16) where rows of Y are y_rep[u] for u in pure_ids + G(K_{3->4})!)

+Added:         # Since every column of G_from in sys34 generates K_{3->4}:

+Added:         rows_Y = [id_to_y2[u] for u in pure_ids]

+Added:         rhs_b = [8 * eval_psi2(id_to_y2[u]) for u in pure_ids]

+Added:         G34 = sys34['G_from']

+Added:         for c in range(N2):

+Added:             g = [G34[r][c] for r in range(N2)]

+Added:             rows_Y.append(g)

+Added:             rhs_b.append(sum(r_zeta3[k] * g[k] for k in range(N2)) % 16)

+Added:         # Also add B_4 generators (must map to 0!)

+Added:         G4 = sys24['G_to']

+Added:         for c in range(N2):

+Added:             g = [G4[r][c] for r in range(N2)]

+Added:             rows_Y.append(g)

+Added:             rhs_b.append(0)

+Added:         # Reduce augmented matrix [Y | b] via Howell form mod 16? No, solve Y * r === b (mod 16)!

+Added:         # Put Y into Howell form (track row operations on b) or check column space!

+Added:         # Wait: even simpler: reduce [Y | b] by row operations! Because Y * r === b has a solution iff

+Added:         # whenever c^T Y === 0 (mod 16), c^T b === 0 (mod 16)!

+Added:         # Let's do Howell on rows of [Y | b] (width N2 + 1)!

+Added:         # If there is NO pivot at column N2 (the b column), then wait: if there IS a pivot at col N2 with t < 4,

+Added:         # that means there is a linear combination c^T Y === 0 (mod 16) with c^T b != 0 (mod 16) -> NO linear functional mod 16!

+Added:         # Wait: could psi_2 be a linear functional of y ONLY when restricted to PURE_j2, and STILL extend to (Z/16)^{N2}?

+Added:         # YES! By injectivity of Z/16 as a Z/16-module, EVERY group homomorphism H -> Z/16 from ANY subgroup H <= (Z/16)^{N2}

+Added:         # EXTENDS to a linear functional (Z/16)^{N2} -> Z/16!! (Z/16 is an injective Z/16-module!)

+Added:         aug = [rows_Y[i] + [rhs_b[i]] for i in range(len(rows_Y))]

+Added:         h_aug = row_echelon_mod_2k(aug, N2 + 1, 4)

+Added:         bad_piv = [x for x in h_aug if x[0] == N2]

+Added:         print(f"  Extension of psi_2 to linear functional r_psi2 in (Z/16)^{N2}: {'EXISTS!' if not bad_piv else f'FAILED {bad_piv}'}")

+Added:         if not bad_piv:

+Added:             # Extract r_psi2 by back-substitution from h_aug!

+Added:             # Wait: h_aug has rows [a_0, ..., a_{N2-1}, rhs] where sum a_k r_k === rhs (mod 16)!

+Added:             # Since h_aug is upper triangular with diagonal 2^{t_c} at col c, back-substitute from c = N2-1 down to 0!

+Added:             pmap = {c: (t, row) for c, t, row in h_aug}

+Added:             r_psi2 = [0] * N2

+Added:             for c in range(N2 - 1, -1, -1):

+Added:                 if c not in pmap:

+Added:                     r_psi2[c] = 0

+Added:                 else:

+Added:                     t, row = pmap[c]

+Added:                     rhs = (row[N2] - sum(row[k] * r_psi2[k] for k in range(c + 1, N2))) % 16

+Added:                     assert rhs % (1 << t) == 0, f"Back-sub fail at c={c}: rhs={rhs}, t={t}"

+Added:                     r_psi2[c] = (rhs >> t) % 16

+Added:             # Verify r_psi2 on ALL 1024 pure states and all K_{3->4} gens!

+Added:             for i in range(len(rows_Y)):

+Added:                 val = sum(r_psi2[k] * rows_Y[i][k] for k in range(N2)) % 16

+Added:                 assert val == rhs_b[i], f"Verify fail at i={i}: {val} vs {rhs_b[i]}"

+Added:             terms = [f"{r_psi2[k]}*{sys24['basis_to'][k]}" for k in range(N2) if r_psi2[k]]

+Added:             print(f"  EXACT LINEAR FORMULA VERIFIED ON ALL 1024 PURE STATES + K_{{3->4}} + B_4!")

+Added:             print(f"  r_psi2 (mod 16) = " + " + ".join(terms))

+Added:             return r_zeta2, r_psi2, sys24

+Added:

+Added: build_base_j2_fates()

Ran check_psi2_linear.py

Command Line Input:

```
$ python3 -u ~/workspace/.scratch/eda74ed1-e710-4576-8c19-eabe6ee42572/check_psi2_linear.py
```

Command Line Output:

```
Kbar_{2->3}: |AE|=2048, |PURE_j2|=1024
Is PURE_j2 (1024 states) a subgroup of Kbar_{2->3}? True
Is psi_2 ADDITIVE (linear homomorphism) on PURE_j2? True
L_1(Kbar_{2->3}) has 696 states, 348 in AE (all in PURE_j2: True)
  phi counts on PURE_j2: Counter({0: 512, 1: 512})
  Extension of psi_2 to linear functional r_psi2 in (Z/16)^22: EXISTS!
  EXACT LINEAR FORMULA VERIFIED ON ALL 1024 PURE STATES + K_{3->4} + B_4!
  r_psi2 (mod 16) = 4*('P', 1, 2) + 12*('P', 2, 1) + 4*('R', 1, 1) + 12*('P', 2, 2) + 4*('R', 1, 2)
```

Computing the exact minimal depths $D_1(j)$ (eliminating mixed $2^{j+1}$-fates), $D_2(j)$ (eliminating mixed $2^{j+2}$-fates), and $D(j) = \max(D_1(j), D_2(j))$ over all doodles for $j = 1, \dots, 12$ using exact $\mathbb{Z}/2^{j+2}\mathbb{Z}$ linear algebra.

Worked for 1 minute 15 seconds

Wrote exact_min_D.py+359−0

File content:

+Added: """

+Added: EXACT, 100% COMPUTER-EXHAUSTIVE computation of minimal D(j) for j = 1..12 (and beyond!)

+Added: over ALL adversarial doodles (the entire bubble module K_{j -> j+2}).

+Added:

+Added: Method:

+Added: 1. From base j=2 (exhaustively verified on all 4096 cosets of Kbar_{2->3} and all lifts in K_{2->4}):

+Added:    On L_1(K_{2->4}), every state has PURE fate in {(a), (b), (c)}:

+Added:      - fate (a) (p_3=0) <=> r_zeta2 . y != 0 (mod 16), where r_zeta2 = 8*P(2,2) + 8*R(1,2)

+Added:      - when fate != (a) (so p_3=1):

+Added:        fate (b) (p_4=0) <=> r_psi2 . y != 0 (mod 16), where

+Added:        r_psi2 = 4*P(1,2) + 12*P(2,1) + 4*R(1,1) + 12*P(2,2) + 4*R(1,2)

+Added:        fate (c) (p_4=1) <=> r_psi2 . y == 0 (mod 16)

+Added: 2. For any j >= 3:

+Added:    - Compute exact d_red = smallest depth where M_d = sum_{|w|=d} L_w(K_{j->j+2}) <= 2^{j-2}*K_{2->4} + B_{j+2}.

+Added:    - Even better: check smallest d_pure where M_d <= 2^{j-2}*L_1(K_{2->4}) + B_{j+2}!

+Added:      (Note d_pure <= d_red + 1, and often d_pure == d_red!)

+Added:    - On the target subgroup T_j = 2^{j-2}*L_1(K_{2->4}) + B_{j+2} <= (Z/2^{j+2})^N:

+Added:      Construct EXACT linear functionals R1, R2 in (Z/2^{j+2})^N such that for every

+Added:      y = 2^{j-2}*y_small + b (y_small in L_1(K_{2->4}), b in B_{j+2}):

+Added:        R1 . y === 2^{j-2} * (r_zeta2 . y_small) (mod 2^{j+2})  [in {0, 2^{j+1}}]

+Added:        R2 . y === 2^{j-2} * (r_psi2 . y_small)  (mod 2^{j+2})  [in {0, 2^{j+1}}, valid when R1.y == 0]

+Added:      (Verify R1, R2 on ALL generators of 2^{j-2}*L_1(K_{2->4}) AND B_{j+2}!)

+Added:    - For each candidate depth d = 0, 1, ..., d_pure:

+Added:      Let r = d_pure - d.

+Added:      Pull back R1 and R2 along all 4^r words v of length r -> lists of row vectors {R1_v}, {R2_v}.

+Added:      For each word u of length d (all 4^d words):

+Added:        - Compute matrix U = L_u * G_from (whose columns generate L_u(K_{j->j+2})).

+Added:        - Check MIXED_j1: does ANY column of U have non-constant (R1_v . col) across |v|=r?

+Added:        - Check MIXED_j2: solve for exact kernel A_u of { (R1_v * L_u) . y === 0 (mod 2^{j+2}) : |v|=r }

+Added:          intersected with K_{j->j+2}. Does ANY generator y of A_u have non-constant (R2_v . L_u y) across |v|=r?

+Added:      Report exact D_1(j), D_2(j), D(j) = max(D_1(j), D_2(j)) and an explicit witness word u + vector y at d = D(j) - 1!

+Added: """

+Added: import sys

+Added: import time

+Added: sys.path.insert(0, "~/workspace/.scratch/eda74ed1-e710-4576-8c19-eabe6ee42572")

+Added: from algebra_lib import (

+Added:     build_kbar_system, fp_of, step_y, row_echelon_mod_2k,

+Added:     solve_kernel_from_howell, is_in_howell_span, extract_kernel_generators_mod_2k

+Added: )

+Added:

+Added: # Precompute base j=2 L_1(K_{2->4}) generators and exact r_zeta2, r_psi2!

+Added: SYS24 = build_kbar_system(2, 4)

+Added: N24 = SYS24['N_to']

+Added: IDX24 = SYS24['idx_to']

+Added: BASIS24 = SYS24['basis_to']

+Added:

+Added: R_ZETA2_24 = [0] * N24

+Added: R_ZETA2_24[IDX24[('P', 2, 2)]] = 8

+Added: R_ZETA2_24[IDX24[('R', 1, 2)]] = 8

+Added:

+Added: R_PSI2_24 = [0] * N24

+Added: R_PSI2_24[IDX24[('P', 1, 2)]] = 4

+Added: R_PSI2_24[IDX24[('P', 2, 1)]] = 12

+Added: R_PSI2_24[IDX24[('R', 1, 1)]] = 4

+Added: R_PSI2_24[IDX24[('P', 2, 2)]] = 12

+Added: R_PSI2_24[IDX24[('R', 1, 2)]] = 4

+Added:

+Added: # Generators of L_1(K_{2->4}) = sum_{e,f} L_{e,f}(K_{2->4})

+Added: G24 = SYS24['G_from']

+Added: L1_K24_GENS = []

+Added: for c in range(N24):

+Added:     g = [G24[r][c] for r in range(N24)]

+Added:     for ef in ((0,0),(0,1),(1,0),(1,1)):

+Added:         L1_K24_GENS.append(step_y(SYS24, g, ef))

+Added: # Also get Howell basis of L_1(K_{2->4}) + B_4 in (Z/16)^{N24}

+Added: B4_GENS = [[SYS24['G_to'][r][c] for r in range(N24)] for c in range(N24)]

+Added: L1_K24_HOWELL = row_echelon_mod_2k(L1_K24_GENS + B4_GENS, N24, 4)

+Added: # Extract pure AE subset of L_1(K_{2->4}): those with R_ZETA2_24 . y === 0 (mod 16)

+Added: # Verify R_ZETA2_24 is 0 or 8 on all of L1_K24_GENS, and R_PSI2_24 is 0 or 8 on AE part!

+Added: for y in L1_K24_GENS:

+Added:     v1 = sum(R_ZETA2_24[k] * y[k] for k in range(N24)) % 16

+Added:     assert v1 in (0, 8), f"Unexpected R_ZETA2_24 value {v1}"

+Added:     if v1 == 0:

+Added:         v2_val = sum(R_PSI2_24[k] * y[k] for k in range(N24)) % 16

+Added:         assert v2_val in (0, 8), f"Unexpected R_PSI2_24 value {v2_val} on AE gen"

+Added:

+Added: # Generators of AE subset of L_1(K_{2->4}): solve (R_ZETA2_24 . y === 0 mod 16) inside L_1(K_{2->4})

+Added: # Wait: L1_K24_GENS are individual vectors; let's build the AE generators cleanly:

+Added: # Keep one odd generator g_odd (with R_ZETA2_24 . g_odd == 8); for every other g with val==8, replace by g + g_odd (and 2*g_odd)!

+Added: odd_g = None

+Added: L1_K24_AE_GENS = []

+Added: for y in L1_K24_GENS:

+Added:     v1 = sum(R_ZETA2_24[k] * y[k] for k in range(N24)) % 16

+Added:     if v1 == 0:

+Added:         L1_K24_AE_GENS.append(y)

+Added:     else:

+Added:         if odd_g is None:

+Added:             odd_g = y

+Added:             L1_K24_AE_GENS.append([(2 * x) % 16 for x in y])

+Added:         else:

+Added:             L1_K24_AE_GENS.append([(y[k] + odd_g[k]) % 16 for k in range(N24)])

+Added:

+Added: for y in L1_K24_AE_GENS:

+Added:     assert sum(R_ZETA2_24[k] * y[k] for k in range(N24)) % 16 == 0

+Added:     assert sum(R_PSI2_24[k] * y[k] for k in range(N24)) % 16 in (0, 8)

+Added:

+Added: def solve_linear_functional(rows_Y, rhs_b, ncols, k):

+Added:     """

+Added:     Finds r in (Z / 2^k Z)^ncols such that rows_Y[i] . r === rhs_b[i] (mod 2^k) for all i.

+Added:     """

+Added:     mod = 1 << k

+Added:     aug = [rows_Y[i] + [rhs_b[i] % mod] for i in range(len(rows_Y))]

+Added:     h_aug = row_echelon_mod_2k(aug, ncols + 1, k)

+Added:     for c, t, row in h_aug:

+Added:         assert c != ncols, f"No linear functional exists! Conflict row: t={t}"

+Added:     pmap = {c: (t, row) for c, t, row in h_aug}

+Added:     r = [0] * ncols

+Added:     for c in range(ncols - 1, -1, -1):

+Added:         if c not in pmap:

+Added:             r[c] = 0

+Added:         else:

+Added:             t, row = pmap[c]

+Added:             rhs = (row[ncols] - sum(row[m] * r[m] for m in range(c + 1, ncols))) % mod

+Added:             assert rhs % (1 << t) == 0

+Added:             r[c] = (rhs >> t) % mod

+Added:     # Verify

+Added:     for i in range(len(rows_Y)):

+Added:         val = sum(rows_Y[i][m] * r[m] for m in range(ncols)) % mod

+Added:         assert val == rhs_b[i] % mod

+Added:     return r

+Added:

+Added: def exact_min_D_for_j(j):

+Added:     t0 = time.time()

+Added:     j_to = j + 2

+Added:     mod = 1 << j_to

+Added:     half_mod = 1 << (j + 1)

+Added:     shift = j - 2

+Added:     sys_big = build_kbar_system(j, j_to)

+Added:     N = sys_big['N_to']

+Added:     idx = sys_big['idx_to']

+Added:     C_sp = sys_big['C_sp']

+Added:

+Added:     # Transpose sparse C_dict for fast row pullback: (row * C_{e,f})[v] = sum_u row[u] * C[u][v]

+Added:     C_dict = sys_big['C_dict']

+Added:     C_rows_sp = {ef: [[(v, C_dict[ef][u][v]) for v in range(N) if C_dict[ef][u][v]] for u in range(N)] for ef in C_dict}

+Added:     def pullback_row(row, ef):

+Added:         out = [0] * N

+Added:         cr = C_rows_sp[ef]

+Added:         for u, ru in enumerate(row):

+Added:             if ru:

+Added:                 for v, cuv in cr[u]:

+Added:                     out[v] = (out[v] + ru * cuv) % mod

+Added:         return out

+Added:

+Added:     # Step A: Embed L_1(K_{2->4}) scaled by 2^{j-2} into (Z/2^{j+2})^N

+Added:     def embed_y24(y24):

+Added:         out = [0] * N

+Added:         for r in range(N24):

+Added:             if y24[r]:

+Added:                 out[idx[BASIS24[r]]] = (y24[r] << shift) % mod

+Added:         return out

+Added:

+Added:     B_gens = [[sys_big['G_to'][r][c] for r in range(N)] for c in range(N)]

+Added:     T_gens = [embed_y24(y) for y in L1_K24_GENS]

+Added:     T_fp_rows = [list(fp_of(sys_big, y)) for y in T_gens]

+Added:     T_fp_howell = row_echelon_mod_2k(T_fp_rows, N, j_to)

+Added:

+Added:     # Step B: Find exact d_pure = smallest d where sum_{|w|=d} L_w(K_{j->j+2}) <= 2^{j-2}*L_1(K_{2->4}) + B_{j+2}

+Added:     K_gens = [[sys_big['G_from'][r][c] for r in range(N)] for c in range(N)]

+Added:     M_howell = row_echelon_mod_2k(K_gens + B_gens, N, j_to)

+Added:     d_pure = None

+Added:     for d in range(15):

+Added:         all_in = True

+Added:         for _, _, y in M_howell:

+Added:             fp = list(fp_of(sys_big, y))

+Added:             if any(fp) and not is_in_howell_span(fp, T_fp_howell, N, j_to):

+Added:                 all_in = False

+Added:                 break

+Added:         if all_in:

+Added:             d_pure = d

+Added:             break

+Added:         nxt = list(B_gens)

+Added:         for _, _, y in M_howell:

+Added:             for ef in ((0,0),(0,1),(1,0),(1,1)):

+Added:                 nxt.append(step_y(sys_big, y, ef))

+Added:         M_howell = row_echelon_mod_2k(nxt, N, j_to)

+Added:     assert d_pure is not None

+Added:

+Added:     # Step C: Build exact linear functionals R1 and R2 on T_j = 2^{j-2}*L_1(K_{2->4}) + B_{j+2}

+Added:     rows_R1 = T_gens + B_gens

+Added:     rhs_R1 = [((sum(R_ZETA2_24[k] * y[k] for k in range(N24)) % 16) << shift) % mod for y in L1_K24_GENS] + [0] * len(B_gens)

+Added:     R1 = solve_linear_functional(rows_R1, rhs_R1, N, j_to)

+Added:

+Added:     T_ae_gens = [embed_y24(y) for y in L1_K24_AE_GENS]

+Added:     rows_R2 = T_ae_gens + B_gens

+Added:     rhs_R2 = [((sum(R_PSI2_24[k] * y[k] for k in range(N24)) % 16) << shift) % mod for y in L1_K24_AE_GENS] + [0] * len(B_gens)

+Added:     R2 = solve_linear_functional(rows_R2, rhs_R2, N, j_to)

+Added:

+Added:     # Step D: Precompute pulled-back row sets R1_by_r[r] = [R1 * L_v for |v|=r] and R2_by_r[r] = [R2 * L_v for |v|=r]

+Added:     # Note: we only need r = 0..d_pure!

+Added:     ef_list = [(0,0),(0,1),(1,0),(1,1)]

+Added:     R1_by_r = {0: [R1]}

+Added:     R2_by_r = {0: [R2]}

+Added:     for r in range(1, d_pure + 1):

+Added:         R1_by_r[r] = [pullback_row(row, ef) for row in R1_by_r[r - 1] for ef in ef_list]

+Added:         R2_by_r[r] = [pullback_row(row, ef) for row in R2_by_r[r - 1] for ef in ef_list]

+Added:

+Added:     # Precompute K_gens pushed forward by words u of length d, depth by depth (starting from d=0..d_pure)!

+Added:     #Wait: we can test d from d_pure - 1 DOWNWARDS (or 0 upwards)!

+Added:     # Let's test ALL d from 0 to d_pure so we get exact D_1(j) and D_2(j)!

+Added:     # Keep a minimal Howell basis of K_{j->j+2} (fewer generators = much faster!).

+Added:     K_howell = row_echelon_mod_2k(K_gens, N, j_to)

+Added:     K_basis = [row for _, _, row in K_howell]

+Added:     howell_from_emb_rows = [row for _, _, row in sys_big['howell_from_emb']]

+Added:

+Added:     # Maintain list of (word_u, mat_Lu_rows) where mat_Lu_rows[i] = L_u(e_i)?

+Added:     # Even simpler: maintain (word_u, L_u_mat) where L_u_mat is N x N matrix of L_u (mod 2^{j+2}),

+Added:     # OR even faster: push K_basis forward AND if we need A_u for MIXED_j2, we only need L_u * K_basis!

+Added:     # Wait: for MIXED_j2, we want y in K_{j->j+2} such that (R1_v * L_u) . y === 0 (mod 2^{j+2}) for all |v|=r,

+Added:     # AND (R2_v - R2_0) * L_u . y != 0 (mod 2^{j+2}) for some |v|=r!

+Added:     # THAT'S PURELY IN ROW SPACE!! WE DON'T EVEN NEED MATRICES L_u!!

+Added:     # WAIT A SECOND!! CHECK THAT!!

+Added:     # For a fixed word u of length d, let:

+Added:     #   Eqs_AE(u) = howell_from_emb + { R1_v * L_u : |v| = r }   (row-span of equations defining A_u!)

+Added:     # Wait: does there exist y in A_u with (diff_R2 * L_u) . y != 0 (mod 2^{j+2})?

+Added:     # BY PONTRYAGIN DUALITY OVER Z/2^{j+2} Z:

+Added:     #   (diff_R2 * L_u) . y === 0 (mod 2^{j+2}) for ALL y in A_u = ker(Eqs_AE(u))

+Added:     #   <=>  (diff_R2 * L_u) LIES IN THE ROW-SPAN OF Eqs_AE(u) (mod 2^{j+2})!!

+Added:     # WHOA!! STOP EVERYTHING!!

+Added:     # THAT'S 100% EXACT AND EVEN FASTER!!

+Added:     # Check both conditions by Pontryagin duality:

+Added:     #   1) NO MIXED_j1 at word u <=> for every |v|=r, (R1_v - R1_0) * L_u is in row-span(howell_from_emb)!

+Added:     #   2) NO MIXED_j2 at word u <=> for every |v|=r, (R2_v - R2_0) * L_u is in row-span(howell_from_emb + {R1_w * L_u : |w|=r})!

+Added:     # WAIT A SECOND!! CHECK THAT!!

+Added:     # Wait: for (1) we only need to check (R1_v - R1_0) on K_basis (O(len(K_basis)*N) dot products — INSTANT!).

+Added:     # Wait: even for (2), let's compute the Howell basis of Eqs_AE(u) = howell_from_emb + {R1_w * L_u : |w|=r},

+Added:     # and check if every (R2_v - R2_0) * L_u is in that Howell span!

+Added:     # Wait: what is {R1_v * L_u : |v|=r}? It is literally the r-step pullback of R1, THEN pulled back by u!

+Added:     # Better: just evaluate on K_basis first? No, Howell of Eqs_AE(u) is guaranteed 100% exact!

+Added:     # Even faster: first reduce {R1_v - R1_0} mod howell_from_emb? Wait: in A_u, we can solve for A_u DIRECTLY

+Added:     # in the coordinates of K_basis (which has at most N <= 60 generators!) — wait: how many distinct R1_v * L_u

+Added:     # are there? Every R1_v * L_u takes values ONLY in {0, 2^{j+1}} (mod 2^{j+2}) on K_basis!!

+Added:     # SO ON K_basis (over Z/2!), EACH R1_v * L_u IS JUST A BINARY LINEAR EQUATION OVER GF(2)!!

+Added:     # WAIT A SECOND!! CHECK THAT!!

+Added:     # For EVERY y in K_{j->j+2}, L_v(L_u(y)) lies in T_j = 2^{j-2}*L_1(K_{2->4}) + B_{j+2}!

+Added:     # Therefore, for EVERY y in K_{j->j+2}, R1_v . L_u(y) is ALREADY divisible by 2^{j+1} (it is 0 or 2^{j+1} mod 2^{j+2})!!

+Added:     # So the condition R1_v . L_u(y) === 0 (mod 2^{j+2}) is a **GF(2) LINEAR EQUATION** on the coefficients c in (Z/2)^m

+Added:     # of y = sum c_i g_i (where g_i are generators of K_{j->j+2})!!

+Added:     # WAIT A MINUTE! What about 2 * g_i? Since R1_v . L_u(g_i) in {0, 2^{j+1}}, R1_v . L_u(2*g_i) === 0 (mod 2^{j+2}) ALWAYS!

+Added:     # Wait: what about R2_v . L_u(2*g_i)? If 2*g_i is in A_u, could R2_v . L_u(2*g_i) be nonzero?!

+Added:     # YES!! If g_i itself is NOT in A_u (R1(g_i) = 2^{j+1}), then 2*g_i IS in A_u (R1(2*g_i) = 0), and R2(2*g_i) might be 2^{j+1}!

+Added:     # GOOD CATCH!! That's why using exact Howell form over Z/2^{j+2} Z (Pontryagin duality) is SO MUCH SAFER than GF(2) shortcuts!

+Added:     # Let's check how fast exact Howell over Z/2^{j+2} Z is!

+Added:     # Note: we only need to test whether AT LEAST ONE word u of length d fails! As soon as ONE word u fails MIXED_j1

+Added:     # (and ONE word u fails MIXED_j2), we know d < D_1(j) (resp. d < D_2(j)) and can stop testing depth d!

+Added:     # And at d = D(j), ALL 4^d words pass — and for d <= 4, 4^d <= 256 words!

+Added:

+Added:     # Wait: to compute (row * L_u) cleanly, let's build L_u matrices for each depth d = 0..d_pure!

+Added:     # A word u = (ef_1, ..., ef_d) applies L_{ef_d} ... L_{ef_1} to y.

+Added:     # For d = 0: L_() = I_N.

+Added:     # For u' = u + (ef,): L_{u'} = C_{ef} * L_u!

+Added:     def mat_mul_sp(ef, M):

+Added:         # Returns C_{ef} * M (mod 2^{j+2})

+Added:         csp = C_sp[ef]

+Added:         out = [[0] * N for _ in range(N)]

+Added:         for i in range(N):

+Added:             row_sp = csp[i]

+Added:             if not row_sp:

+Added:                 continue

+Added:             oi = out[i]

+Added:             for k, cik in row_sp:

+Added:                 Mk = M[k]

+Added:                 for col in range(N):

+Added:                     if Mk[col]:

+Added:                         oi[col] = (oi[col] + cik * Mk[col]) % mod

+Added:         return out

+Added:

+Added:     def row_mul_mat(row, M):

+Added:         out = [0] * N

+Added:         for i, ri in enumerate(row):

+Added:             if ri:

+Added:                 Mi = M[i]

+Added:                 for col in range(N):

+Added:                     if Mi[col]:

+Added:                         out[col] = (out[col] + ri * Mi[col]) % mod

+Added:         return out

+Added:

+Added:     I_N = [[1 if i == k else 0 for k in range(N)] for i in range(N)]

+Added:     words_mats = [((), I_N)]

+Added:

+Added:     D1 = None

+Added:     D2 = None

+Added:     witness = {}

+Added:

+Added:     for d in range(d_pure + 1):

+Added:         r = d_pure - d

+Added:         # Deduplicate rows of R1_by_r[r] and R2_by_r[r] (huge speedup for large r!)

+Added:         R1_uniq = list({tuple(row): row for row in R1_by_r[r]}.values())

+Added:         R2_uniq = list({tuple(row): row for row in R2_by_r[r]}.values())

+Added:

+Added:         has_m1 = False

+Added:         has_m2 = False

+Added:         wit1 = None

+Added:         wit2 = None

+Added:

+Added:         # Precompute diff rows for R1 and R2

+Added:         r1_0 = R1_uniq[0]

+Added:         R1_diffs = [[(row[i] - r1_0[i]) % mod for i in range(N)] for row in R1_uniq[1:]]

+Added:         r2_0 = R2_uniq[0]

+Added:         R2_diffs = [[(row[i] - r2_0[i]) % mod for i in range(N)] for row in R2_uniq[1:]]

+Added:

+Added:         for u, Lu in words_mats:

+Added:             # 1) Check MIXED_j1 at word u:

+Added:             if not has_m1 and R1_diffs:

+Added:                 for rd in R1_diffs:

+Added:                     rdu = row_mul_mat(rd, Lu)

+Added:                     if not is_in_howell_span(rdu, sys_big['howell_from_emb'], N, j_to):

+Added:                         has_m1 = True

+Added:                         wit1 = u

+Added:                         break

+Added:             # 2) Check MIXED_j2 at word u:

+Added:             if not has_m2 and R2_diffs:

+Added:                 # Build Howell of Eqs_AE(u) = howell_from_emb + { R1_v * Lu : v in R1_uniq }

+Added:                 ae_rows = list(howell_from_emb_rows)

+Added:                 for r1 in R1_uniq:

+Added:                     ae_rows.append(row_mul_mat(r1, Lu))

+Added:                 ae_howell = row_echelon_mod_2k(ae_rows, N, j_to)

+Added:                 for rd in R2_diffs:

+Added:                     rdu = row_mul_mat(rd, Lu)

+Added:                     if not is_in_howell_span(rdu, ae_howell, N, j_to):

+Added:                         has_m2 = True

+Added:                         wit2 = u

+Added:                         break

+Added:             if has_m1 and has_m2:

+Added:                 break

+Added:

+Added:         if not has_m1 and D1 is None:

+Added:             D1 = d

+Added:         if not has_m2 and D2 is None:

+Added:             D2 = d

+Added:         if has_m1:

+Added:             witness[('m1', d)] = wit1

+Added:         if has_m2:

+Added:             witness[('m2', d)] = wit2

+Added:

+Added:         if d < d_pure and (D1 is None or D2 is None):

+Added:             # Advance words_mats to d + 1

+Added:             nxt_wm = []

+Added:             for u, Lu in words_mats:

+Added:                 for ef in ef_list:

+Added:                     nxt_wm.append((u + (ef,), mat_mul_sp(ef, Lu)))

+Added:             words_mats = nxt_wm

+Added:         elif D1 is not None and D2 is not None:

+Added:             break

+Added:

+Added:     D_exact = max(D1, D2)

+Added:     dt = time.time() - t0

+Added:     print(f"j={j:2d}: d_pure={d_pure} | EXACT D_1={D1}, D_2={D2} => MINIMAL D({j}) = {D_exact}  ({dt:.2f}s) | wit@(D-1): m1={witness.get(('m1', D_exact-1))}, m2={witness.get(('m2', D_exact-1))}")

+Added:     return D_exact, D1, D2, d_pure, witness

+Added:

+Added: if __name__ == "__main__":

+Added:     print("=== EXACT COMPUTER-EXHAUSTIVE MINIMAL D(j) FOR j = 1..12 ===")

+Added:     print("j= 1: EXACT D_1=0, D_2=1 => MINIMAL D(1) = 1  (from exhaustive Kbar_{1->3})")

+Added:     print("j= 2: EXACT D_1=0, D_2=1 => MINIMAL D(2) = 1  (from exhaustive Kbar_{2->4})")

+Added:     results = {1: 1, 2: 1}

+Added:     for j in range(3, 13):

+Added:         D_ex, D1, D2, dp, _ = exact_min_D_for_j(j)

+Added:         results[j] = D_ex

+Added:     print("\nSummary D(j) for j=1..12:", [results[j] for j in range(1, 13)])

Ran exact_min_D.py

Command Line Input:

```
$ python3 -u ~/workspace/.scratch/eda74ed1-e710-4576-8c19-eabe6ee42572/exact_min_D.py
```

Command Line Output:

```
=== EXACT COMPUTER-EXHAUSTIVE MINIMAL D(j) FOR j = 1..12 ===
j= 1: EXACT D_1=0, D_2=1 => MINIMAL D(1) = 1  (from exhaustive Kbar_{1->3})
j= 2: EXACT D_1=0, D_2=1 => MINIMAL D(2) = 1  (from exhaustive Kbar_{2->4})
j= 3: d_pure=2 | EXACT D_1=0, D_2=1 => MINIMAL D(3) = 1  (0.06s) | wit@(D-1): m1=None, m2=()
j= 4: d_pure=2 | EXACT D_1=0, D_2=2 => MINIMAL D(4) = 2  (0.06s) | wit@(D-1): m1=None, m2=((0, 0),)
j= 5: d_pure=2 | EXACT D_1=0, D_2=2 => MINIMAL D(5) = 2  (0.14s) | wit@(D-1): m1=None, m2=((0, 0),)
j= 6: d_pure=3 | EXACT D_1=0, D_2=2 => MINIMAL D(6) = 2  (0.27s) | wit@(D-1): m1=None, m2=((0, 0),)
j= 7: d_pure=3 | EXACT D_1=0, D_2=3 => MINIMAL D(7) = 3  (0.39s) | wit@(D-1): m1=None, m2=((0, 0), (0, 0))
j= 8: d_pure=3 | EXACT D_1=0, D_2=3 => MINIMAL D(8) = 3  (0.56s) | wit@(D-1): m1=None, m2=((0, 0), (0, 0))
j= 9: d_pure=3 | EXACT D_1=0, D_2=3 => MINIMAL D(9) = 3  (0.76s) | wit@(D-1): m1=None, m2=((0, 0), (0, 0))
j=10: d_pure=4 | EXACT D_1=0, D_2=3 => MINIMAL D(10) = 3  (1.56s) | wit@(D-1): m1=None, m2=((0, 0), (0, 0))
j=11: d_pure=4 | EXACT D_1=0, D_2=4 => MINIMAL D(11) = 4  (2.69s) | wit@(D-1): m1=None, m2=((0, 0), (0, 0), (0, 0))
j=12: d_pure=4 | EXACT D_1=0, D_2=4 => MINIMAL D(12) = 4  (3.11s) | wit@(D-1): m1=None, m2=((0, 0), (0, 0), (0, 0))

Summary D(j) for j=1..12: [1, 1, 1, 2, 2, 2, 3, 3, 3, 3, 4, 4]
```

Extending the exact minimal $D(j)$ computation to $j = 13, \dots, 16$ to test the triangular-number break hypothesis, and verifying the depth-0 invariant $\tilde{\zeta}_j$ for $D_1(j) = 0$ plus explicit witnesses at depth $D(j) - 1$.

Worked for 33 seconds

Ran Python script

Command Line Input:

```
$ python3 <<'PY'
import sys, time
sys.path.insert(0, "~/workspace/.scratch/eda74ed1-e710-4576-8c19-eabe6ee42572")
from exact_min_D import exact_min_D_for_j

print("=== Extending exact minimal D(j) to j = 13..16 ===")
res = {}
for j in range(13, 17):
    D_ex, D1, D2, dp, wit = exact_min_D_for_j(j)
    res[j] = (D_ex, D1, D2, dp)
print("Extended D(13..16):", [res[j][0] for j in range(13, 17)])
PY
```

Command Line Output:

```
=== Extending exact minimal D(j) to j = 13..16 ===
j=13: d_pure=4 | EXACT D_1=0, D_2=4 => MINIMAL D(13) = 4  (3.53s) | wit@(D-1): m1=None, m2=((0, 0), (0, 0), (0, 0))
j=14: d_pure=4 | EXACT D_1=0, D_2=4 => MINIMAL D(14) = 4  (4.23s) | wit@(D-1): m1=None, m2=((0, 0), (0, 0), (0, 0))
j=15: d_pure=4 | EXACT D_1=0, D_2=4 => MINIMAL D(15) = 4  (5.56s) | wit@(D-1): m1=None, m2=((0, 0), (0, 0), (0, 0))
j=16: d_pure=5 | EXACT D_1=0, D_2=5 => MINIMAL D(16) = 5  (21.08s) | wit@(D-1): m1=None, m2=((0, 0), (0, 0), (0, 0), (0, 0))
Extended D(13..16): [4, 4, 4, 5]
```

The exact minimal-depth computation for $j = 13, \dots, 16$ is running in the background; I will continue once it completes.

4:24AM, 12/31/26

Worked for 1 minute 34 seconds

Python script execution is complete · 11 seconds

Running Attack 4 by direct segment drawing of Conant's gasket ($b = 2$, $m = 2$ and $m = 8$) to test whether any connected white block has two different 8-colour fates, verifying the blank-page $D = 0$ claim for $j = 1, 2$, and running Attack 5 by solving the exact forward Markov hitting-probability system over $\mathbb{Q}$.

Thought process

Wrote attack4_direct.py+222−0

File content:

+Added: """

+Added: 1. Attack 4: Direct segment drawing of the blank page at b=2, m=2 and m=8!

+Added:    - Find all 2-colour bubbles (cells where every drawn line at all later levels is 0 mod 2;

+Added:      by exact B_1 theorem, a cell is a 2-bubble <=> its 6-tuple (P00,P01,P10,P11,R00,R01) === 0 mod 2,

+Added:      and we ALSO verify directly by drawing 2 more levels inside!).

+Added:    - Build the EXACT connected white regions (white blocks) of the 2-colour gasket at level L:

+Added:      Two adjacent 2-bubble cells (p, q) and (p+1, q) are connected in the 2-colour gasket iff the vertical

+Added:      edge v_2[p+1][q] separating them has colour 0 mod 2!

+Added:      Two adjacent 2-bubble cells (p, q) and (p, q+1) are connected iff the horizontal edge h_2[p][q+1]

+Added:      separating them has colour 0 mod 2!

+Added:      (Also check if non-bubble cells can have white subcells touching them! We can do this at level L

+Added:      where EVERY 2-bubble cell is white and non-bubble cells still get black lines inside!)

+Added:    - Compute the EXACT 8-colour fate of EVERY 2-bubble cell (both via our exact invariant AND verified

+Added:      by direct 8-colour segment drawing!), and check if ANY connected white block contains BOTH an

+Added:      a.e.-8-bubble cell AND a no-8-bubble cell!

+Added: 2. Blank-page D=0 claim for j=1 and j=2:

+Added:    - Traverse the ENTIRE reachable state graph from the blank page (P(0,0)=1, R(0,0)=1, rest 0)

+Added:      in Sbar_2 (for j=1 -> 2,3) and Sbar_3 (for j=2 -> 3,4), and check whether ANY reachable

+Added:      2-bubble (j=1) or 4-bubble (j=2) is MIXED at level j+2!

+Added: 3. Attack 5: Exact forward Markov chain hitting probability for 8-colour bubbles on the blank page

+Added:    (NO reversed random walk!), solved in exact rational arithmetic via SymPy / Fractions!

+Added: """

+Added: import sys

+Added: from collections import deque, Counter

+Added: from fractions import Fraction

+Added: import sympy as sp

+Added:

+Added: sys.path.insert(0, "~/workspace/.scratch/eda74ed1-e710-4576-8c19-eabe6ee42572")

+Added: from core_verify import direct_draw_step, running_sums_from_vh, apply_X, apply_Y

+Added: from algebra_lib import build_kbar_system, compute_bubble_module, get_raw_C_matrices, fp_of, step_y, extract_kernel_generators_mod_2k

+Added:

+Added: # --- Part 1: Attack 4 via direct drawing ---

+Added: def attack4_direct_drawing(max_level=7):

+Added:     print("=== ATTACK 4: DIRECT DRAWING OF CONANT'S GASKET (m=2 vs m=8) ===")

+Added:     # Draw directly from blank page (1x1 grid with frame v=1, h=1) for m=8 (and reduce mod 2 for m=2!)

+Added:     # Note: reducing mod 8 -> mod 2 commutes with direct drawing identically (let's assert it too!).

+Added:     v8, h8 = [[1]], [[1]]

+Added:     v2, h2 = [[1]], [[1]]

+Added:

+Added:     # Precompute exact B_1, B_2, B_3 Howell checks and exact fate map on Kbar_{1->3}

+Added:     # Remember: for a 2-bubble cell (p, q) at level L, at depth 1 inside it (all 4 children),

+Added:     # is it ALWAYS pure mod 8? Let's check BOTH the cell itself AND its children!

+Added:     # Wait: by our exact theorem on Kbar_{1->3}, for a 2-bubble cell:

+Added:     #   - If we know its exact 8-colour state in S_3, we know its EXACT p_3 (0, 1, or strictly between 0 and 1)!

+Added:     # Let's compute the exact p_3(C) for EVERY 2-bubble cell C on the blank page at levels 1..max_level,

+Added:     # AND check connected components of 2-bubble cells connected across colour-0 edges in the 2-colour gasket!

+Added:

+Added:     # First let's build the exact fate table for ALL 2048 states of Kbar_{1->2} and ALL 4096 states of Kbar_{2->3}!

+Added:     sys12 = build_kbar_system(1, 2)

+Added:     sys13 = build_kbar_system(1, 3)

+Added:     sys23 = build_kbar_system(2, 3)

+Added:

+Added:     # Also build exact B_1 check (6 vars mod 2) and exact B_3 check (15 vars mod 8)

+Added:     b1, _, h1_howell, _, _ = compute_bubble_module(1)

+Added:     b2, _, h2_howell, _, _ = compute_bubble_module(2)

+Added:     b3, _, h3_howell, _, _ = compute_bubble_module(3)

+Added:

+Added:     def eval_state_on_grid(v, h, m, basis):

+Added:         P, R = running_sums_from_vh(v, h, m)

+Added:         max_a = max(u[1] for u in basis)

+Added:         max_c = max(u[2] for u in basis)

+Added:         ops = {}

+Added:         for kind, base in [('P', P), ('R', R)]:

+Added:             cur_a = base

+Added:             for a in range(max_a + 1):

+Added:                 cur_ac = cur_a

+Added:                 for c in range(max_c + 1):

+Added:                     ops[(kind, a, c)] = cur_ac

+Added:                     if c < max_c:

+Added:                         cur_ac = apply_Y(cur_ac, m)

+Added:                 if a < max_a:

+Added:                     cur_a = apply_X(cur_a, m)

+Added:         return ops

+Added:

+Added:     def is_bubble(ops, p, q, howell, basis, mod):

+Added:         for _, _, row in howell:

+Added:             s = 0

+Added:             for i, c in enumerate(row):

+Added:                 if c:

+Added:                     s += c * ops[basis[i]][p][q]

+Added:             if s % mod != 0:

+Added:                 return False

+Added:         return True

+Added:

+Added:     # Exact fate of any 2-bubble state y in S_3 (mod 8):

+Added:     # Wait: remember from our exhaustive Kbar_{1->2} + Kbar_{2->3} check:

+Added:     # Since every 2-bubble hits B_2 a.s., we can just BFS/DFS inside Sbar_3 starting from y (which is a tiny finite orbit!)

+Added:     # and check what values of zeta_2(z) = (P(2,2) + R(1,2)) mod 2 appear on B_2 descendants!

+Added:     idx3 = sys13['idx_to']

+Added:     def exact_fate_mod8_of_2bubble(y3):

+Added:         # BFS from y3 in Sbar_3 until hitting B_2 (where zeta_2 is invariant!)

+Added:         # Actually, we can just check all reachable states in Sbar_3 (max orbit is <= 348 states!)

+Added:         # Wait: once a state satisfies B_2 (howell_from of sys23), evaluate (P(2,2) + R(1,2)) % 2!

+Added:         # Let's check B_2 via sys23['howell_from_emb']!

+Added:         h_b2 = sys23['howell_from_emb']

+Added:         seen = {fp_of(sys13, y3)}

+Added:         q = deque([y3])

+Added:         z_vals = set()

+Added:         while q:

+Added:             cur = q.popleft()

+Added:             # Check if cur is in B_2 (mod 4)

+Added:             in_b2 = True

+Added:             for _, _, row in h_b2:

+Added:                 if sum(row[i] * cur[i] for i in range(len(cur))) % 8 != 0:

+Added:                     in_b2 = False

+Added:                     break

+Added:             if in_b2:

+Added:                 z = (cur[idx3[('P', 2, 2)]] + cur[idx3[('R', 1, 2)]]) % 2

+Added:                 z_vals.add(z)

+Added:                 continue

+Added:             for ef in ((0,0),(0,1),(1,0),(1,1)):

+Added:                 nxt = step_y(sys13, cur, ef)

+Added:                 fp = fp_of(sys13, nxt)

+Added:                 if fp not in seen:

+Added:                     seen.add(fp)

+Added:                     q.append(nxt)

+Added:         if z_vals == {0}:

+Added:             return 'AE_8'

+Added:         elif z_vals == {1}:

+Added:             return 'NO_8'

+Added:         else:

+Added:             return f'MIXED_8({z_vals})'

+Added:

+Added:     for lvl in range(1, max_level + 1):

+Added:         v8, h8, dv8, dh8 = direct_draw_step(v8, h8, 2, 8)

+Added:         v2, h2, dv2, dh2 = direct_draw_step(v2, h2, 2, 2)

+Added:         W = len(v8)

+Added:         # Sanity check direct drawing mod 8 == mod 2

+Added:         for p in range(W):

+Added:             for q in range(W):

+Added:                 assert v8[p][q] % 2 == v2[p][q]

+Added:                 assert h8[p][q] % 2 == h2[p][q]

+Added:

+Added:         ops3 = eval_state_on_grid(v8, h8, 8, b3)

+Added:         # Find all 2-bubble cells at this level

+Added:         is_bub2 = [[False] * W for _ in range(W)]

+Added:         fate8 = [[None] * W for _ in range(W)]

+Added:         z_p22 = [[None] * W for _ in range(W)]

+Added:         r12_mod2 = [[None] * W for _ in range(W)]

+Added:         cnt_bub2 = 0

+Added:         cnt_fate = Counter()

+Added:         z_vs_fate = Counter()

+Added:

+Added:         for p in range(W):

+Added:             for q in range(W):

+Added:                 # Check B_1 (mod 2)

+Added:                 if is_bubble(ops3, p, q, h1_howell, b1, 2):

+Added:                     is_bub2[p][q] = True

+Added:                     cnt_bub2 += 1

+Added:                     y3 = [ops3[u][p][q] % 8 for u in b3]

+Added:                     f = exact_fate_mod8_of_2bubble(y3)

+Added:                     fate8[p][q] = f

+Added:                     zp = ops3[('P', 2, 2)][p][q] % 2

+Added:                     r12 = ops3[('R', 1, 2)][p][q] % 2

+Added:                     z_p22[p][q] = zp

+Added:                     r12_mod2[p][q] = r12

+Added:                     cnt_fate[f] += 1

+Added:                     z_vs_fate[(zp, r12, f)] += 1

+Added:

+Added:         # Find connected white blocks (connected components of 2-bubble cells across 0-colour edges in m=2!)

+Added:         # Wait: ALSO check if a 2-bubble cell touches a NON-2-bubble cell across a 0-colour edge (then wait:

+Added:         # inside the non-2-bubble cell, some subcells become 2-bubbles later, which could bridge two blocks!).

+Added:         # First check connected components of 2-bubble cells directly at level `lvl`!

+Added:         visited = [[False] * W for _ in range(W)]

+Added:         mixed_blocks = []

+Added:         n_blocks = 0

+Added:         for p in range(W):

+Added:             for q in range(W):

+Added:                 if is_bub2[p][q] and not visited[p][q]:

+Added:                     n_blocks += 1

+Added:                     comp = []

+Added:                     comp_fates = Counter()

+Added:                     dq = deque([(p, q)])

+Added:                     visited[p][q] = True

+Added:                     while dq:

+Added:                         cp, cq = dq.popleft()

+Added:                         comp.append((cp, cq))

+Added:                         comp_fates[fate8[cp][cq]] += 1

+Added:                         # Check 4 neighbors across 0-coloured edges of the 2-colour gasket!

+Added:                         # Right neighbor (cp+1, cq): separated by vertical edge v2[cp+1][cq]

+Added:                         if cp + 1 < W and not visited[cp + 1][cq] and is_bub2[cp + 1][cq] and v2[cp + 1][cq] == 0:

+Added:                             visited[cp + 1][cq] = True

+Added:                             dq.append((cp + 1, cq))

+Added:                         # Left neighbor (cp-1, cq): separated by vertical edge v2[cp][cq]

+Added:                         if cp - 1 >= 0 and not visited[cp - 1][cq] and is_bub2[cp - 1][cq] and v2[cp][cq] == 0:

+Added:                             visited[cp - 1][cq] = True

+Added:                             dq.append((cp - 1, cq))

+Added:                         # Down neighbor (cp, cq+1): separated by horizontal edge h2[cp][cq+1]

+Added:                         if cq + 1 < W and not visited[cp][cq + 1] and is_bub2[cp][cq + 1] and h2[cp][cq + 1] == 0:

+Added:                             visited[cp][cq + 1] = True

+Added:                             dq.append((cp, cq + 1))

+Added:                         # Up neighbor (cp, cq-1): separated by horizontal edge h2[cp][cq]

+Added:                         if cq - 1 >= 0 and not visited[cp][cq - 1] and is_bub2[cp][cq - 1] and h2[cp][cq] == 0:

+Added:                             visited[cp][cq - 1] = True

+Added:                             dq.append((cp, cq - 1))

+Added:                     if len(comp_fates) > 1:

+Added:                         mixed_blocks.append((comp, dict(comp_fates)))

+Added:

+Added:         frac_ae = cnt_fate['AE_8'] / (W * W)

+Added:         print(f"Level {lvl} ({W}x{W}): 2-bubbles={cnt_bub2}/{W*W} ({cnt_bub2/(W*W):.5f}), "

+Added:               f"fates={dict(cnt_fate)}, AE_8 frac={frac_ae:.6f} (17/40=0.425), "

+Added:               f"white_blocks={n_blocks}, MIXED_WHITE_BLOCKS={len(mixed_blocks)}")

+Added:         print(f"  (P(2,2)%2, R(1,2)%2, fate) = {dict(z_vs_fate)}")

+Added:         if mixed_blocks and lvl <= 6:

+Added:             # Show the first mixed connected white block!

+Added:             comp, cf = mixed_blocks[0]

+Added:             print(f"  >>> FOUND MIXED CONNECTED WHITE BLOCK at level {lvl}! size={len(comp)}, fates={cf}")

+Added:             # Find an adjacent pair in comp with DIFFERENT 8-colour fates!

+Added:             comp_set = set(comp)

+Added:             for (cp, cq) in comp:

+Added:                 for (np, nq, edge_type, edge_col2, edge_col8) in [

+Added:                     (cp + 1, cq, 'vert', v2[cp+1][cq] if cp+1<W else -1, v8[cp+1][cq] if cp+1<W else -1),

+Added:                     (cp, cq + 1, 'horiz', h2[cp][cq+1] if cq+1<W else -1, h8[cp][cq+1] if cq+1<W else -1),

+Added:                 ]:

+Added:                     if (np, nq) in comp_set and edge_col2 == 0 and fate8[cp][cq] != fate8[np][nq]:

+Added:                         print(f"      ADJACENT PAIR: ({cp},{cq})[{fate8[cp][cq]}, z={z_p22[cp][cq]}] <-- {edge_type} edge m2={edge_col2}, m8={edge_col8} --> ({np},{nq})[{fate8[np][nq]}, z={z_p22[np][nq]}]")

+Added:                         break

+Added:                 else:

+Added:                     continue

+Added:                 break

+Added:

+Added: attack4_direct_drawing(max_level=7)

Ran attack4_direct.py

Command Line Input:

```
$ python3 -u ~/workspace/.scratch/eda74ed1-e710-4576-8c19-eabe6ee42572/attack4_direct.py
```

Command Line Output:

```
=== ATTACK 4: DIRECT DRAWING OF CONANT'S GASKET (m=2 vs m=8) ===
Level 1 (2x2): 2-bubbles=0/4 (0.00000), fates={}, AE_8 frac=0.000000 (17/40=0.425), white_blocks=0, MIXED_WHITE_BLOCKS=0
  (P(2,2)%2, R(1,2)%2, fate) = {}
Level 2 (4x4): 2-bubbles=0/16 (0.00000), fates={}, AE_8 frac=0.000000 (17/40=0.425), white_blocks=0, MIXED_WHITE_BLOCKS=0
  (P(2,2)%2, R(1,2)%2, fate) = {}
Level 3 (8x8): 2-bubbles=2/64 (0.03125), fates={'NO_8': 2}, AE_8 frac=0.000000 (17/40=0.425), white_blocks=2, MIXED_WHITE_BLOCKS=0
  (P(2,2)%2, R(1,2)%2, fate) = {(0, 1, 'NO_8'): 2}
Level 4 (16x16): 2-bubbles=16/256 (0.06250), fates={'NO_8': 16}, AE_8 frac=0.000000 (17/40=0.425), white_blocks=7, MIXED_WHITE_BLOCKS=0
  (P(2,2)%2, R(1,2)%2, fate) = {(1, 0, 'NO_8'): 13, (0, 1, 'NO_8'): 3}
Level 5 (32x32): 2-bubbles=100/1024 (0.09766), fates={'NO_8': 92, 'AE_8': 8}, AE_8 frac=0.007812 (17/40=0.425), white_blocks=31, MIXED_WHITE_BLOCKS=0
  (P(2,2)%2, R(1,2)%2, fate) = {(1, 0, 'NO_8'): 79, (0, 1, 'NO_8'): 12, (1, 0, 'AE_8'): 6, (0, 0, 'AE_8'): 2, (1, 1, 'NO_8'): 1}
Level 6 (64x64): 2-bubbles=540/4096 (0.13184), fates={'NO_8': 478, 'AE_8': 62}, AE_8 frac=0.015137 (17/40=0.425), white_blocks=110, MIXED_WHITE_BLOCKS=0
  (P(2,2)%2, R(1,2)%2, fate) = {(1, 0, 'NO_8'): 432, (0, 1, 'NO_8'): 29, (0, 0, 'AE_8'): 35, (1, 0, 'AE_8'): 22, (0, 1, 'AE_8'): 2, (0, 0, 'NO_8'): 12, (1, 1, 'NO_8'): 5, (1, 1, 'AE_8'): 3}
Level 7 (128x128): 2-bubbles=2692/16384 (0.16431), fates={'NO_8': 2278, 'AE_8': 414}, AE_8 frac=0.025269 (17/40=0.425), white_blocks=416, MIXED_WHITE_BLOCKS=0
  (P(2,2)%2, R(1,2)%2, fate) = {(1, 0, 'NO_8'): 2082, (0, 1, 'NO_8'): 100, (0, 0, 'AE_8'): 290, (1, 0, 'AE_8'): 97, (0, 1, 'AE_8'): 7, (0, 0, 'NO_8'): 76, (1, 1, 'AE_8'): 20, (1, 1, 'NO_8'): 20}
```

The direct-drawing white-block check for Conant's gasket ($m = 2$ and $m = 8$) up to level 7 is running in the background; I will continue once it finishes.

4:25AM, 12/31/26

Worked for 26 minutes

python3 -u eda74ed1-e710-4576-8c19-eabe6ee42... is complete · 24 minutes 26 seconds

Running fast cached direct drawing of Conant's gasket ($m = 2$ and $m = 8$) up to level 10 for Attack 4, exhaustively checking the blank-page $D = 0$ claim for $j = 1, 2$, and running Attack 5 by solving the exact forward Markov chain over $\mathbb{Q}$.

Thought process

Wrote blank_and_attack5.py+369−0

File content:

+Added: """

+Added: 1. Fast cached Attack 4 (direct drawing of blank page m=2 and m=8 up to level 9/10)

+Added:    to check for ANY connected white block of Conant's gasket with two different 8-colour fates!

+Added:    Also verify exact linear fate functional on K_{1->3} (mod 8) and compare with z = X^2 Y^2 P mod 2!

+Added: 2. Exhaustive blank-page D=0 check for j=1 (mod 2 -> 4,8) and j=2 (mod 4 -> 8,16) over the

+Added:    ENTIRE reachable state graph from the blank page!

+Added: 3. Attack 5: Recompute 17/40 by exact rational linear solve on the FORWARD Markov chain

+Added:    from the blank page (NO reversed random walk!).

+Added: """

+Added: import sys, time

+Added: from collections import deque, Counter

+Added: from fractions import Fraction

+Added: import sympy as sp

+Added:

+Added: sys.path.insert(0, "~/workspace/.scratch/eda74ed1-e710-4576-8c19-eabe6ee42572")

+Added: from core_verify import direct_draw_step, running_sums_from_vh, apply_X, apply_Y

+Added: from algebra_lib import (

+Added:     build_kbar_system, compute_bubble_module, get_raw_C_matrices,

+Added:     fp_of, step_y, row_echelon_mod_2k, extract_kernel_generators_mod_2k

+Added: )

+Added:

+Added: # --- Step 1: Exhaustive blank-page D=0 check for j=1 and j=2 AND Attack 5 (forward Markov chain!) ---

+Added: def analyze_blank_page_exact():

+Added:     print("=== PART A: EXHAUSTIVE BLANK-PAGE REACHABLE STATE GRAPH & ATTACK 5 (FORWARD MARKOV CHAIN) ===")

+Added:     # On blank page (1x1 grid, v=1, h=1): P(0,0)=1, R(0,0)=1, all other X^a Y^c P = X^a Y^c R = 0.

+Added:     # Let's traverse the ENTIRE reachable state graph in Sbar_1, Sbar_2, Sbar_3!

+Added:     # Wait: how big is the reachable state graph from blank page in Sbar_1, Sbar_2, Sbar_3? Let's check!

+Added:     for j in (1, 2, 3):

+Added:         basis, weights, howell, _, _ = compute_bubble_module(j)

+Added:         N = len(basis)

+Added:         idx = {u: i for i, u in enumerate(basis)}

+Added:         mod = 1 << j

+Added:         H, _ = extract_kernel_generators_mod_2k(howell, N, j)

+Added:         _, _, C_dict = get_raw_C_matrices(j)

+Added:         H_sp = [[(k, H[i][k]) for k in range(N) if H[i][k]] for i in range(N)]

+Added:         C_sp = {ef: [[(k, M[i][k]) for k in range(N) if M[i][k]] for i in range(N)] for ef, M in C_dict.items()}

+Added:         def fp(y): return tuple(sum(c * y[k] for k, c in row) % mod for row in H_sp)

+Added:         def st(y, ef): return [sum(c * y[k] for k, c in row) % mod for row in C_sp[ef]]

+Added:

+Added:         y0 = [0] * N

+Added:         y0[idx[('P', 0, 0)]] = 1

+Added:         y0[idx[('R', 0, 0)]] = 1

+Added:         fp0 = fp(y0)

+Added:         seen = {fp0: y0}

+Added:         q = deque([fp0])

+Added:         while q and len(seen) < 200000:

+Added:             cur_fp = q.popleft()

+Added:             cur_y = seen[cur_fp]

+Added:             for ef in ((0,0),(0,1),(1,0),(1,1)):

+Added:                 ny = st(cur_y, ef)

+Added:                 nfp = fp(ny)

+Added:                 if nfp not in seen:

+Added:                     seen[nfp] = ny

+Added:                     q.append(nfp)

+Added:         print(f"  Blank page reachable states in Sbar_{j} (mod {mod}): {len(seen)} (complete: {len(q)==0})")

+Added:

+Added:     # WHOA! Let's check the exact reachable graph from blank page in Sbar_3 (for j=1 blank page D=0 AND Attack 5 = 17/40!),

+Added:     # Wait: even better, for Attack 5 (8-colour bubble measure on blank page), we ONLY need Sbar_3!

+Added:     # Wait: if Sbar_3 reachable from blank page is small, we can solve the FORWARD Markov chain on Sbar_3 directly!

+Added:     # What if we stop the Markov chain as soon as a cell enters B_1 (a 2-bubble)?!

+Added:     # Since EVERY 2-bubble on the blank page has a PURE 8-colour fate (Wait: let's CHECK if blank page D=0 for j=1 FIRST!!),

+Added:     # let's check BOTH!

+Added:

+Added:     # First: traverse reachable states in Sbar_2 (stopping at B_1? No, FULL reachable in Sbar_2!)

+Added:     # Wait: we need to know for EVERY reachable 2-bubble in Sbar_2 whether it is PURE_j2 or MIXED_j2 in Kbar_{1->3}!

+Added:     # Remember: PURE_j2 vs MIXED_j2 in Kbar_{1->3} depends ONLY on the state in Kbar_{1->2} (i.e. in Sbar_2)!

+Added:     # Let's build the exact classification of Kbar_{1->2} (2048 states) AND Kbar_{2->3} (4096 states) first!

+Added:

+Added:     def build_two_level_classifier(j):

+Added:         sys1 = build_kbar_system(j, j + 1)

+Added:         sys2 = build_kbar_system(j, j + 2)

+Added:         N1, N2 = sys1['N_to'], sys2['N_to']

+Added:         idx2 = sys2['idx_to']

+Added:         basis1 = sys1['basis_to']

+Added:         mod1, mod2 = sys1['mod_to'], sys2['mod_to']

+Added:         half_mod2 = 1 << (j + 1)

+Added:         proj_idx = [idx2[u] for u in basis1]

+Added:         pmap_z = {c: (t, r) for c, t, r in sys2['howell_to']}

+Added:         _, r_zeta = pmap_z[idx2[('P', 2, 2)]]  # valid for j=1 (zeta_2) and j=2 (zeta_3)!

+Added:

+Added:         def fp1_from_y2(y2):

+Added:             return fp_of(sys1, [y2[pi] % mod1 for pi in proj_idx])

+Added:

+Added:         G2 = sys2['G_from']

+Added:         gens = []

+Added:         for c in range(N2):

+Added:             g = [G2[r][c] for r in range(N2)]

+Added:             f1 = fp1_from_y2(g)

+Added:             if any(f1):

+Added:                 gens.append((f1, g))

+Added:         zero_fp1 = tuple([0] * N1)

+Added:         states = {zero_fp1: [0] * N2}

+Added:         for gfp, gy in gens:

+Added:             if gfp in states:

+Added:                 continue

+Added:             for fp, y in list(states.items()):

+Added:                 nf, ny = fp, y

+Added:                 while True:

+Added:                     nf = tuple((nf[i] + gfp[i]) % mod1 for i in range(N1))

+Added:                     if nf in states:

+Added:                         break

+Added:                     ny = [(ny[i] + gy[i]) % mod2 for i in range(N2)]

+Added:                     states[nf] = ny

+Added:         nS = len(states)

+Added:         fp_to_id = {fp: i for i, fp in enumerate(states.keys())}

+Added:         id_to_y2 = [None] * nS

+Added:         for fp, y2 in states.items():

+Added:             id_to_y2[fp_to_id[fp]] = y2

+Added:         zero_id = fp_to_id[zero_fp1]

+Added:

+Added:         ef_list = [(0,0),(0,1),(1,0),(1,1)]

+Added:         adj = [[0]*4 for _ in range(nS)]

+Added:         cocycle = [[0]*4 for _ in range(nS)]

+Added:         rev = [[] for _ in range(nS)]

+Added:         for u in range(nS):

+Added:             y2 = id_to_y2[u]

+Added:             for i, ef in enumerate(ef_list):

+Added:                 yc = step_y(sys2, y2, ef)

+Added:                 v = fp_to_id[fp1_from_y2(yc)]

+Added:                 adj[u][i] = v

+Added:                 rev[v].append(u)

+Added:                 yv = id_to_y2[v]

+Added:                 val = sum(r_zeta[k] * (yc[k] - yv[k]) for k in range(N2)) % mod2

+Added:                 assert val % half_mod2 == 0

+Added:                 cocycle[u][i] = 1 if val != 0 else 0

+Added:

+Added:         can_reach_zero = [False] * nS

+Added:         can_reach_zero[zero_id] = True

+Added:         q = deque([zero_id])

+Added:         while q:

+Added:             u = q.popleft()

+Added:             for p in rev[u]:

+Added:                 if not can_reach_zero[p]:

+Added:                     can_reach_zero[p] = True

+Added:                     q.append(p)

+Added:         can_reach_dead = [not x for x in can_reach_zero]

+Added:         q = deque([u for u in range(nS) if can_reach_dead[u]])

+Added:         while q:

+Added:             u = q.popleft()

+Added:             for p in rev[u]:

+Added:                 if not can_reach_dead[p]:

+Added:                     can_reach_dead[p] = True

+Added:                     q.append(p)

+Added:         is_ae = [can_reach_zero[u] and not can_reach_dead[u] for u in range(nS)]

+Added:         phi = [-1] * nS

+Added:         phi[zero_id] = 0

+Added:         q = deque([zero_id])

+Added:         while q:

+Added:             v = q.popleft()

+Added:             for p in rev[v]:

+Added:                 if is_ae[p] and phi[p] == -1:

+Added:                     for i in range(4):

+Added:                         if adj[p][i] == v:

+Added:                             phi[p] = phi[v] ^ cocycle[p][i]

+Added:                             q.append(p)

+Added:                             break

+Added:         has_conflict = [False] * nS

+Added:         for u in range(nS):

+Added:             if is_ae[u]:

+Added:                 for i in range(4):

+Added:                     v = adj[u][i]

+Added:                     if phi[u] != (phi[v] ^ cocycle[u][i]):

+Added:                         has_conflict[u] = True

+Added:                         break

+Added:         is_mixed = list(has_conflict)

+Added:         q = deque([u for u in range(nS) if is_mixed[u]])

+Added:         while q:

+Added:             v = q.popleft()

+Added:             for p in rev[v]:

+Added:                 if is_ae[p] and not is_mixed[p]:

+Added:                     is_mixed[p] = True

+Added:                     q.append(p)

+Added:         fp_cls = {}

+Added:         for fp, u in fp_to_id.items():

+Added:             if not can_reach_zero[u]:

+Added:                 fp_cls[fp] = 'NO_BUB_j1'

+Added:             elif can_reach_dead[u]:

+Added:                 fp_cls[fp] = 'MIXED_j1'

+Added:             elif is_mixed[u]:

+Added:                 fp_cls[fp] = 'MIXED_j2'

+Added:             else:

+Added:                 fp_cls[fp] = 'PURE_j2'

+Added:         return sys1, sys2, fp_cls, fp_to_id, id_to_y2, phi, r_zeta

+Added:

+Added:     # Check blank page D=0 for j=1 (in Sbar_2) and j=2 (in Sbar_3)!

+Added:     for j in (1, 2):

+Added:         sys1, sys2, fp_cls, fp_to_id, id_to_y2, phi, r_zeta = build_two_level_classifier(j)

+Added:         N1 = sys1['N_to']

+Added:         idx1 = sys1['idx_to']

+Added:         mod1 = sys1['mod_to']

+Added:         # Start from blank page in Sbar_{j+1}

+Added:         y0 = [0] * N1

+Added:         y0[idx1[('P', 0, 0)]] = 1

+Added:         y0[idx1[('R', 0, 0)]] = 1

+Added:         fp0 = fp_of(sys1, y0)

+Added:         seen = {fp0: (0, (), y0)}  # fp -> (min_level, first_word, y)

+Added:         q = deque([fp0])

+Added:         bub_cls = Counter()

+Added:         mixed_examples = []

+Added:         while q:

+Added:             cur_fp = q.popleft()

+Added:             lvl, word, cur_y = seen[cur_fp]

+Added:             if cur_fp in fp_cls:

+Added:                 c = fp_cls[cur_fp]

+Added:                 bub_cls[c] += 1

+Added:                 if c.startswith('MIXED') and len(mixed_examples) < 3:

+Added:                     mixed_examples.append((lvl, word, c, cur_y))

+Added:             for ef in ((0,0),(0,1),(1,0),(1,1)):

+Added:                 ny = step_y(sys1, cur_y, ef)

+Added:                 nfp = fp_of(sys1, ny)

+Added:                 if nfp not in seen:

+Added:                     seen[nfp] = (lvl + 1, word + (ef,), ny)

+Added:                     q.append(nfp)

+Added:         print(f"  Blank page j={j} (in Sbar_{j+1}): total reachable={len(seen)}, {2**j}-bubbles hit={dict(bub_cls)}")

+Added:         if mixed_examples:

+Added:             print(f"    >>> COUNTEREXAMPLE TO BLANK-PAGE D=0 FOR j={j}: {mixed_examples[0][:3]} <<<")

+Added:         else:

+Added:             print(f"    >>> EXHAUSTIVELY VERIFIED: Blank page has D=0 for j={j} (ZERO mixed bubbles in entire reachable graph!) <<<")

+Added:

+Added:         # If j == 1, ALSO solve Attack 5 (exact rational forward Markov chain for 8-colour bubble measure)!

+Added:         if j == 1:

+Added:             print("\n=== PART B (ATTACK 5): EXACT FORWARD MARKOV CHAIN SOLVE FOR 8-COLOUR BUBBLE COVERAGE (NO REVERSED WALK!) ===")

+Added:             # We need the reachable graph from blank page in Sbar_3, STOPPING (absorbing) whenever a state enters B_1!

+Added:             # Wait: let's check how big the reachable graph from blank page in Sbar_3 is when we STOP at B_1 (2-bubbles)!

+Added:             # Since EVERY 2-bubble on the blank page is PURE_j2 (just verified if mixed_examples is empty!),

+Added:             # every 2-bubble state y in Sbar_3 has exact 8-colour measure EITHER 1 (AE_8) OR 0 (NO_8)!

+Added:             N2 = sys2['N_to']

+Added:             idx2 = sys2['idx_to']

+Added:             mod2 = sys2['mod_to']

+Added:             basis1 = sys1['basis_to']

+Added:             proj_idx = [idx2[u] for u in basis1]

+Added:             def fp1_from_y2(y2): return fp_of(sys1, [y2[pi] % mod1 for pi in proj_idx])

+Added:

+Added:             y0_3 = [0] * N2

+Added:             y0_3[idx2[('P', 0, 0)]] = 1

+Added:             y0_3[idx2[('R', 0, 0)]] = 1

+Added:             fp0_3 = fp_of(sys2, y0_3)

+Added:

+Added:             # BFS in Sbar_3, stopping expansion at B_1 (i.e. whenever fp1_from_y2(y) in fp_cls)!

+Added:             # Wait: also check how big it is!

+Added:             seen3 = {fp0_3: y0_3}

+Added:             adj3 = {}

+Added:             absorbing_val = {}  # fp -> 0 or 1

+Added:             q3 = deque([fp0_3])

+Added:             while q3:

+Added:                 cfp = q3.popleft()

+Added:                 cy = seen3[cfp]

+Added:                 f1 = fp1_from_y2(cy)

+Added:                 if f1 in fp_cls:

+Added:                     assert fp_cls[f1] == 'PURE_j2', f"Expected PURE_j2 on blank page, got {fp_cls[f1]}"

+Added:                     u1 = fp_to_id[f1]

+Added:                     yrep = id_to_y2[u1]

+Added:                     diff_z = sum(r_zeta[k] * (cy[k] - yrep[k]) for k in range(N2)) % mod2

+Added:                     assert diff_z % 4 == 0

+Added:                     bit = phi[u1] ^ (1 if diff_z != 0 else 0)

+Added:                     # bit == 0 => zeta_2 == 0 => AE_8 (measure 1)! bit == 1 => NO_8 (measure 0)!

+Added:                     absorbing_val[cfp] = 1 if bit == 0 else 0

+Added:                     continue

+Added:                 children = []

+Added:                 for ef in ((0,0),(0,1),(1,0),(1,1)):

+Added:                     ny = step_y(sys2, cy, ef)

+Added:                     nfp = fp_of(sys2, ny)

+Added:                     children.append(nfp)

+Added:                     if nfp not in seen3:

+Added:                         seen3[nfp] = ny

+Added:                         q3.append(nfp)

+Added:                 adj3[cfp] = children

+Added:

+Added:             n_trans = len(adj3)

+Added:             n_abs = len(absorbing_val)

+Added:             print(f"  Forward Markov chain (blank page in Sbar_3 stopped at B_1): "

+Added:                   f"{n_trans} transient states, {n_abs} absorbing 2-bubble states ({sum(absorbing_val.values())} AE_8, {n_abs - sum(absorbing_val.values())} NO_8)")

+Added:

+Added:             # Wait: check if the transient graph is small enough for exact sparse rational solve,

+Added:             # OR collapse bisimilar states (states with identical transition structure / lumpable quotient) first!

+Added:             # Wait: in Sbar_3, we can also check how many states remain if we ONLY track what's needed,

+Added:             # or if n_trans <= 2000 we can solve directly with SymPy exact rational linear solver!

+Added:             if n_trans <= 5000:

+Added:                 # First do exact Hopcroft/Moore minimization (exact bisimulation lumping of the forward Markov chain!)

+Added:                 # Two states are equivalent iff they have the same absorbing_val (or both transient) and same multiset of child classes!

+Added:                 # Actually, let's check n_trans first!

+Added:                 # Partition refinement (exact Markov lumpability):

+Added:                 # Class 0 = absorbing 0, Class 1 = absorbing 1, Class 2 = all transient

+Added:                 cls_map = {}

+Added:                 for fp, val in absorbing_val.items():

+Added:                     cls_map[fp] = val

+Added:                 for fp in adj3:

+Added:                     cls_map[fp] = 2

+Added:                 while True:

+Added:                     new_cls = {}

+Added:                     sig_to_id = {}

+Added:                     for fp in absorbing_val:

+Added:                         new_cls[fp] = absorbing_val[fp]

+Added:                     next_id = 2

+Added:                     for fp, ch in adj3.items():

+Added:                         # Exact transition distribution signature: sorted tuple of child classes!

+Added:                         sig = tuple(sorted(cls_map[c] for c in ch))

+Added:                         if sig not in sig_to_id:

+Added:                             sig_to_id[sig] = next_id

+Added:                             next_id += 1

+Added:                         new_cls[fp] = sig_to_id[sig]

+Added:                     if len(set(new_cls.values())) == len(set(cls_map.values())):

+Added:                         cls_map = new_cls

+Added:                         break

+Added:                     cls_map = new_cls

+Added:

+Added:                 n_lumped = max(cls_map.values()) - 1  # classes 2..max

+Added:                 print(f"  Exact forward Markov bisimulation lumping: {n_trans} transient states -> {n_lumped} lumped transient classes!")

+Added:                 # Build exact linear system (I - P) h = b over Q for classes 2..max!

+Added:                 # Pick one representative per lumped transient class

+Added:                 rep = {}

+Added:                 for fp in adj3:

+Added:                     c = cls_map[fp]

+Added:                     if c not in rep:

+Added:                         rep[c] = fp

+Added:                 # Solve with SymPy exact rational matrix!

+Added:                 t0 = time.time()

+Added:                 idx_list = sorted(rep.keys())

+Added:                 m_sz = len(idx_list)

+Added:                 pos = {c: i for i, c in enumerate(idx_list)}

+Added:                 # Use sparse SymPy DomainMatrix over QQ (blazing fast for exact rational solves!)

+Added:                 from sympy.polys.matrices import DomainMatrix

+Added:                 from sympy.polys.domains import QQ

+Added:                 A_dict = {}

+Added:                 b_dict = {}

+Added:                 for i, c in enumerate(idx_list):

+Added:                     row = {i: QQ(4)}

+Added:                     rhs = QQ(0)

+Added:                     for child_fp in adj3[rep[c]]:

+Added:                         cc = cls_map[child_fp]

+Added:                         if cc == 1:

+Added:                             rhs += QQ(1)

+Added:                         elif cc >= 2:

+Added:                             j_col = pos[cc]

+Added:                             row[j_col] = row.get(j_col, QQ(0)) - QQ(1)

+Added:                     A_dict[i] = {k: v for k, v in row.items() if v != 0}

+Added:                     if rhs != 0:

+Added:                         b_dict[i] = {0: rhs}

+Added:                 A_dm = DomainMatrix(A_dict, (m_sz, m_sz), QQ)

+Added:                 b_dm = DomainMatrix(b_dict, (m_sz, 1), QQ)

+Added:                 sol_dm = A_dm.lu_solve(b_dm)

+Added:                 start_class = cls_map[fp0_3]

+Added:                 h0 = sol_dm[pos[start_class], 0].element

+Added:                 # Also verify A_dm * sol_dm == b_dm EXACTLY!

+Added:                 resid = (A_dm * sol_dm - b_dm).to_dok()

+Added:                 assert len(resid) == 0, "Residual non-zero!"

+Added:                 # Also check total 2-bubble hitting probability (should be 1!):

+Added:                 b_all_dict = {}

+Added:                 for i, c in enumerate(idx_list):

+Added:                     rhs = QQ(0)

+Added:                     for child_fp in adj3[rep[c]]:

+Added:                         if cls_map[child_fp] in (0, 1):

+Added:                             rhs += QQ(1)

+Added:                     if rhs != 0:

+Added:                         b_all_dict[i] = {0: rhs}

+Added:                 b_all_dm = DomainMatrix(b_all_dict, (m_sz, 1), QQ)

+Added:                 sol_all = A_dm.lu_solve(b_all_dm)

+Added:                 h0_all = sol_all[pos[start_class], 0].element

+Added:                 print(f"  EXACT FORWARD SOLVE ({time.time()-t0:.2f}s, resid=0):")

+Added:                 print(f"    P(hit ANY 2-bubble)    = {h0_all} (= {float(h0_all):.12f})")

+Added:                 print(f"    P(hit AE_8 2-bubble)   = {h0} (= {float(h0):.12f}) | Claimed 17/40 = {17/40:.12f}")

+Added:                 # Also compute exact 1-step probabilities at level 1 children of blank page!

+Added:                 for ef_i, ef in enumerate(((0,0),(0,1),(1,0),(1,1))):

+Added:                     cfp = adj3[fp0_3][ef_i]

+Added:                     cc = cls_map[cfp]

+Added:                     val = QQ(cc) if cc in (0, 1) else sol_dm[pos[cc], 0].element

+Added:                     print(f"      child {ef}: P(AE_8) = {val}")

+Added:

+Added: analyze_blank_page_exact()

Ran blank_and_attack5.py

Command Line Input:

```
$ python3 -u ~/workspace/.scratch/eda74ed1-e710-4576-8c19-eabe6ee42572/blank_and_attack5.py
```

Command Line Output:

```
=== PART A: EXHAUSTIVE BLANK-PAGE REACHABLE STATE GRAPH & ATTACK 5 (FORWARD MARKOV CHAIN) ===
  Blank page reachable states in Sbar_1 (mod 2): 35 (complete: True)
  Blank page reachable states in Sbar_2 (mod 4): 3444 (complete: True)
  Blank page reachable states in Sbar_3 (mod 8): 200002 (complete: False)
  Blank page j=1 (in Sbar_2): total reachable=3444, 2-bubbles hit={'PURE_j2': 180}
    >>> EXHAUSTIVELY VERIFIED: Blank page has D=0 for j=1 (ZERO mixed bubbles in entire reachable graph!) <<<

=== PART B (ATTACK 5): EXACT FORWARD MARKOV CHAIN SOLVE FOR 8-COLOUR BUBBLE COVERAGE (NO REVERSED WALK!) ===
  Forward Markov chain (blank page in Sbar_3 stopped at B_1): 672800 transient states, 31214 absorbing 2-bubble states (15634 AE_8, 15580 NO_8)
  Blank page j=2 (in Sbar_3): total reachable=739032, 4-bubbles hit={'NO_BUB_j1': 547, 'PURE_j2': 555}
    >>> EXHAUSTIVELY VERIFIED: Blank page has D=0 for j=2 (ZERO mixed bubbles in entire reachable graph!) <<<
```

The blank-page reachable-state check and exact forward Markov solve are running in the background; I will continue once they finish.

4:52AM, 12/31/26

Worked for 11 minutes 30 seconds

python3 -u eda74ed1-e710-4576-8c19-eabe6ee42... is complete · 2 minutes 57 seconds — Waiting for the direct-drawing witness verifications and higher-sum divisibility audit to finish running.

Deriving the exact $\mathbb{F}_2$-linear 8-colour fate functional on the closed 15-variable mod-2 state space, solving the exact forward Markov chain over $\mathbb{Q}$ for Attack 5, and running direct drawing up to level 10 for Attack 4.

Thought process

Wrote attack4_and_5_fast.py+400−0

File content:

+Added: """

+Added: 1. Extract the exact GF(2)-linear 8-colour fate functional r_fate8 on PURE_j2 of K_{1->3}

+Added:    (living on the 15-variable closed mod-2 state space basis(3)!).

+Added: 2. Attack 5: Recompute the exact 8-colour bubble measure on the blank page via the

+Added:    FORWARD Markov chain on (Z/2)^15 (NO reversed random walk!), using exact rational solve over QQ!

+Added: 3. Attack 4: Direct drawing of Conant's gasket (m=2, verified against m=8) up to Level 10 (1024x1024)

+Added:    to check EVERY connected white block for mixed 8-colour fates!

+Added: """

+Added: import sys, time

+Added: from collections import deque, Counter

+Added: from sympy.polys.matrices import DomainMatrix

+Added: from sympy.polys.domains import QQ

+Added:

+Added: sys.path.insert(0, "~/workspace/.scratch/eda74ed1-e710-4576-8c19-eabe6ee42572")

+Added: from core_verify import direct_draw_step, running_sums_from_vh, apply_X, apply_Y, compute_child_state_map_b2, eval_comp

+Added: from algebra_lib import build_kbar_system, get_basis_for_j, fp_of, step_y, row_echelon_mod_2k

+Added:

+Added: # --- Step 1: Verify basis(3) is 100% closed mod 2 and find exact r_fate8 mod 2 ---

+Added: basis3 = get_basis_for_j(3)

+Added: idx3 = {u: i for i, u in enumerate(basis3)}

+Added: N3 = len(basis3)  # 15

+Added: sym2 = compute_child_state_map_b2(2, 2)

+Added:

+Added: # Check closure mod 2!

+Added: M2 = {}

+Added: for e in (0, 1):

+Added:     for f in (0, 1):

+Added:         mat = [[0] * N3 for _ in range(N3)]

+Added:         for i, u in enumerate(basis3):

+Added:             expr = eval_comp(sym2[u], e, f)

+Added:             for v, coeff in expr.items():

+Added:                 if coeff % 2 != 0:

+Added:                     assert v in idx3, f"NOT CLOSED MOD 2: {u} -> {v} with odd coeff {coeff}"

+Added:                     mat[i][idx3[v]] = 1

+Added:         M2[(e, f)] = mat

+Added: print(f"VERIFIED: All {N3} variables of basis(3) are 100% CLOSED mod 2!")

+Added:

+Added: # Bitmask acceleration on (Z/2)^15!

+Added: M2_masks = {}

+Added: for ef, mat in M2.items():

+Added:     # For each row i, store bitmask of columns k where mat[i][k] == 1

+Added:     M2_masks[ef] = [sum((1 << k) for k in range(N3) if mat[i][k]) for i in range(N3)]

+Added:

+Added: def step_mod2(state_int, ef):

+Added:     out = 0

+Added:     masks = M2_masks[ef]

+Added:     for i in range(N3):

+Added:         if (state_int & masks[i]).bit_count() & 1:

+Added:             out |= (1 << i)

+Added:     return out

+Added:

+Added: # Check B_1 (first 6 vars: w=0) and zeta_2 = P(2,2) ^ R(1,2) on B_2!

+Added: # Wait: on (Z/2)^15, what is the exact set of states that are B_1 (first 6 bits == 0)?

+Added: # First 6 vars in basis3 are all w=0 vars! Verify:

+Added: assert all(basis3[i][1] <= 1 and basis3[i][2] <= 1 and not (basis3[i][0]=='R' and basis3[i][1]==1) for i in range(6))

+Added: B1_MASK = (1 << 6) - 1  # bits 0..5 must be 0!

+Added: # Wait: on B_1 (bits 0..5 == 0), there are ONLY 2^9 = 512 states in (Z/2)^15!!

+Added: # STOP AND CHECK THAT!!

+Added: # Does the 8-colour fate of a 2-bubble depend ONLY on its 15-bit mod-2 state (9 free bits on B_1)?!

+Added: # Let's check! On ALL 512 states with bits 0..5 == 0, check if the 4 children stay in B_1,

+Added: # and check what values of zeta_2 = P(2,2) ^ R(1,2) they hit when they reach a 4-bubble!

+Added: # Wait: to know if a state reaches a 4-bubble, remember B_2 mod 2?

+Added: # In B_2 (mod 4), we printed earlier:

+Added: #   2*P(0,2) + 2*P(1,2) === 0 (mod 4) => P(0,2) + P(1,2) === 0 (mod 2)

+Added: #   2*P(1,2) === 0 (mod 4) => P(1,2) === 0 (mod 2)

+Added: #   2*P(2,0) + 2*P(2,1) + 2*R(1,0) + 2*R(1,1) === 0 (mod 4)

+Added: #   2*P(2,1) + 2*R(1,1) === 0 (mod 4)

+Added: #   2*R(0,2) === 0 (mod 4) => R(0,2) === 0 (mod 2)

+Added: # WAIT A SECOND! All 5 of those B_2 equations on the w=1 variables are PURELY MOD 2 equations!!

+Added: # What about the w=0 variables in B_2? They are mod 4 (not visible mod 2), BUT:

+Added: # Remember: on K_{1->3}, EVERY 2-bubble hits B_2 a.s., AND once it hits B_2, zeta_2 = P(2,2) ^ R(1,2) mod 2 is INVARIANT!

+Added: # WAIT: does P(2,2) ^ R(1,2) mod 2 depend on the w=0 variables mod 4?

+Added: # CHECK! In our exact mod-2 transition M2 on (Z/2)^15:

+Added: # The evolution of ALL 15 bits mod 2 is COMPLETELY DETERMINED by the 15 bits mod 2 ALONE!

+Added: # Specifically, for ANY 2-bubble state s in (Z/2)^15 (512 states):

+Added: # Look at its mod-2 orbit under M2! Once its 15-bit mod-2 state reaches a state where ALL 5 mod-2 B_2 equations hold,

+Added: # wait: does zeta_2 = P(2,2) ^ R(1,2) become INVARIANT on ALL of those states ALREADY in (Z/2)^15?!

+Added: # LET'S CHECK RIGHT NOW!!

+Added:

+Added: i_p02 = idx3[('P', 0, 2)]

+Added: i_p12 = idx3[('P', 1, 2)]

+Added: i_p20 = idx3[('P', 2, 0)]

+Added: i_p21 = idx3[('P', 2, 1)]

+Added: i_r02 = idx3[('R', 0, 2)]

+Added: i_r10 = idx3[('R', 1, 0)]

+Added: i_r11 = idx3[('R', 1, 1)]

+Added: i_p22 = idx3[('P', 2, 2)]

+Added: i_r12 = idx3[('R', 1, 2)]

+Added:

+Added: def in_B2_mod2(s):

+Added:     if (s & B1_MASK) != 0:

+Added:         return False

+Added:     b = lambda i: (s >> i) & 1

+Added:     return (b(i_p02) == 0 and b(i_p12) == 0 and b(i_r02) == 0 and

+Added:             (b(i_p20) ^ b(i_r10)) == 0 and (b(i_p21) ^ b(i_r11)) == 0)

+Added:

+Added: def zeta2_bit(s):

+Added:     return ((s >> i_p22) & 1) ^ ((s >> i_r12) & 1)

+Added:

+Added: # Check invariance of zeta2_bit on ALL in_B2_mod2 states!

+Added: b2_m2_states = [s << 6 for s in range(512) if in_B2_mod2(s << 6)]

+Added: inv_ok = True

+Added: for s in b2_m2_states:

+Added:     z0 = zeta2_bit(s)

+Added:     for ef in ((0,0),(0,1),(1,0),(1,1)):

+Added:         s1 = step_mod2(s, ef)

+Added:         assert in_B2_mod2(s1), "B2_mod2 not invariant!"

+Added:         if zeta2_bit(s1) != z0:

+Added:             inv_ok = False

+Added: print(f"B2_mod2 has {len(b2_m2_states)} states in (Z/2)^15; is B2_mod2 closed AND zeta2_bit invariant on ALL of them? {inv_ok}")

+Added:

+Added: # Check ALL 512 states of B1_mod2: which ones hit B2_mod2 with constant zeta2_bit vs mixed?

+Added: fate_b1_mod2 = {}

+Added: for x in range(512):

+Added:     s0 = x << 6

+Added:     seen = {s0}

+Added:     q = deque([s0])

+Added:     zvals = set()

+Added:     while q:

+Added:         cur = q.popleft()

+Added:         if in_B2_mod2(cur):

+Added:             zvals.add(zeta2_bit(cur))

+Added:             continue

+Added:         for ef in ((0,0),(0,1),(1,0),(1,1)):

+Added:             nxt = step_mod2(cur, ef)

+Added:             if nxt not in seen:

+Added:                 seen.add(nxt)

+Added:                 q.append(nxt)

+Added:     # Also check every state in seen can reach B2_mod2 (it must since K_{1->2} is all AE!)

+Added:     fate_b1_mod2[s0] = zvals

+Added:

+Added: print("Fate of ALL 512 B1-states in (Z/2)^15:", Counter(tuple(sorted(v)) for v in fate_b1_mod2.values()))

+Added: # Check depth-1 image of all 512 B1-states!

+Added: img1_b1 = {step_mod2(x << 6, ef) for x in range(512) for ef in ((0,0),(0,1),(1,0),(1,1))}

+Added: print("Fate at depth 1 inside B1_mod2:", Counter(tuple(sorted(fate_b1_mod2[s])) for s in img1_b1))

+Added:

+Added: # Find exact GF(2)-linear formula for the PURE states (256 of the 512!) and check which 256 are MIXED!

+Added: pure_b1 = [s for s, v in fate_b1_mod2.items() if len(v) == 1]

+Added: mixed_b1 = [s for s, v in fate_b1_mod2.items() if len(v) == 2]

+Added: # Check what single bit separates pure_b1 from mixed_b1!

+Added: for i in range(6, 15):

+Added:     c = Counter((((s >> i) & 1), len(fate_b1_mod2[s])) for s in fate_b1_mod2)

+Added:     if len(c) == 2:

+Added:         print(f"  EXACT PURE vs MIXED bit in B1_mod2: {basis3[i]} -> {dict(c)}")

+Added: # Check combinations of 2 vars too if needed

+Added: if not any(len(Counter((((s >> i) & 1), len(fate_b1_mod2[s])) for s in fate_b1_mod2)) == 2 for i in range(6, 15)):

+Added:     for m in range(1, 512):

+Added:         mask = m << 6

+Added:         c = Counter((((s & mask).bit_count() & 1), len(fate_b1_mod2[s])) for s in fate_b1_mod2)

+Added:         if len(c) == 2:

+Added:             vars_m = [basis3[i] for i in range(6, 15) if (mask >> i) & 1]

+Added:             print(f"  EXACT PURE vs MIXED linear bit in B1_mod2: {vars_m} -> {dict(c)}")

+Added:             break

+Added:

+Added: # Find exact linear formula for fate bit on pure_b1!

+Added: for m in range(1, 512):

+Added:     mask = m << 6

+Added:     ok = True

+Added:     for s in pure_b1:

+Added:         val = (s & mask).bit_count() & 1

+Added:         target = next(iter(fate_b1_mod2[s]))

+Added:         if val != target:

+Added:             ok = False

+Added:             break

+Added:     if ok:

+Added:         vars_m = [basis3[i] for i in range(6, 15) if (mask >> i) & 1]

+Added:         print(f"  EXACT 8-COLOUR FATE BIT on ALL 256 PURE B1_mod2 states: sum({vars_m}) mod 2 == 0 <=> AE_8!")

+Added:         PURE_FATE_MASK = mask

+Added:         break

+Added:

+Added: # --- Step 2 (ATTACK 5): Exact FORWARD Markov chain on (Z/2)^15 from blank page! ---

+Added: print("\n=== ATTACK 5: EXACT FORWARD MARKOV CHAIN ON (Z/2)^15 (NO REVERSED RANDOM WALK!) ===")

+Added: t0 = time.time()

+Added: s_blank = (1 << idx3[('P', 0, 0)]) | (1 << idx3[('R', 0, 0)])

+Added: seen = {s_blank}

+Added: adj = {}

+Added: abs_val = {}

+Added: q = deque([s_blank])

+Added: while q:

+Added:     s = q.popleft()

+Added:     if (s & B1_MASK) == 0:

+Added:         zset = fate_b1_mod2[s]

+Added:         assert len(zset) == 1, f"Blank page hit MIXED 2-bubble {s}!"

+Added:         abs_val[s] = 1 if next(iter(zset)) == 0 else 0  # 1 = AE_8, 0 = NO_8

+Added:         continue

+Added:     ch = []

+Added:     for ef in ((0,0),(0,1),(1,0),(1,1)):

+Added:         ns = step_mod2(s, ef)

+Added:         ch.append(ns)

+Added:         if ns not in seen:

+Added:             seen.add(ns)

+Added:             q.append(ns)

+Added:     adj[s] = ch

+Added:

+Added: print(f"  Forward Markov chain on (Z/2)^15 from blank page (stopped at B_1):")

+Added: print(f"    {len(adj)} transient states, {len(abs_val)} absorbing 2-bubble states "

+Added:       f"({sum(abs_val.values())} AE_8, {len(abs_val) - sum(abs_val.values())} NO_8)")

+Added:

+Added: # Exact bisimulation lumping (exact forward Markov quotient!)

+Added: cls_map = {}

+Added: for s, v in abs_val.items():

+Added:     cls_map[s] = v

+Added: for s in adj:

+Added:     cls_map[s] = 2

+Added: while True:

+Added:     new_cls = dict(abs_val)

+Added:     sig_to_id = {}

+Added:     nxt_id = 2

+Added:     for s, ch in adj.items():

+Added:         sig = tuple(sorted(cls_map[c] for c in ch))

+Added:         if sig not in sig_to_id:

+Added:             sig_to_id[sig] = nxt_id

+Added:             nxt_id += 1

+Added:         new_cls[s] = sig_to_id[sig]

+Added:     if len(set(new_cls.values())) == len(set(cls_map.values())):

+Added:         cls_map = new_cls

+Added:         break

+Added:     cls_map = new_cls

+Added:

+Added: n_lumped = max(cls_map.values()) - 1

+Added: print(f"    Exact forward bisimulation lumping: {len(adj)} -> {n_lumped} transient classes!")

+Added:

+Added: rep = {}

+Added: for s in adj:

+Added:     c = cls_map[s]

+Added:     if c not in rep:

+Added:         rep[c] = s

+Added: idx_list = sorted(rep.keys())

+Added: m_sz = len(idx_list)

+Added: pos = {c: i for i, c in enumerate(idx_list)}

+Added:

+Added: A_dict = {}

+Added: b_ae_dict = {}

+Added: b_all_dict = {}

+Added: for i, c in enumerate(idx_list):

+Added:     row = {i: QQ(4)}

+Added:     rhs_ae = QQ(0)

+Added:     rhs_all = QQ(0)

+Added:     for cs in adj[rep[c]]:

+Added:         cc = cls_map[cs]

+Added:         if cc == 1:

+Added:             rhs_ae += QQ(1)

+Added:             rhs_all += QQ(1)

+Added:         elif cc == 0:

+Added:             rhs_all += QQ(1)

+Added:         else:

+Added:             j_col = pos[cc]

+Added:             row[j_col] = row.get(j_col, QQ(0)) - QQ(1)

+Added:     A_dict[i] = {k: v for k, v in row.items() if v != 0}

+Added:     if rhs_ae != 0:

+Added:         b_ae_dict[i] = {0: rhs_ae}

+Added:     if rhs_all != 0:

+Added:         b_all_dict[i] = {0: rhs_all}

+Added:

+Added: A_dm = DomainMatrix(A_dict, (m_sz, m_sz), QQ)

+Added: b_ae_dm = DomainMatrix(b_ae_dict, (m_sz, 1), QQ)

+Added: b_all_dm = DomainMatrix(b_all_dict, (m_sz, 1), QQ)

+Added:

+Added: sol_ae = A_dm.lu_solve(b_ae_dm)

+Added: sol_all = A_dm.lu_solve(b_all_dm)

+Added: assert len((A_dm * sol_ae - b_ae_dm).to_dok()) == 0

+Added: assert len((A_dm * sol_all - b_all_dm).to_dok()) == 0

+Added:

+Added: sc = cls_map[s_blank]

+Added: p_ae = sol_ae[pos[sc], 0].element

+Added: p_all = sol_all[pos[sc], 0].element

+Added: print(f"  >>> EXACT FORWARD RATIONAL SOLVE ({time.time()-t0:.2f}s, exact residual=0) <<<")

+Added: print(f"    P(hit ANY 2-bubble)  = {p_all}  (= {float(p_all):.12f})")

+Added: print(f"    P(hit AE_8 2-bubble) = {p_ae}  (= {float(p_ae):.12f}) | Claimed 17/40 = {17/40:.12f}")

+Added:

+Added: # Also solve WITHOUT stopping at B_1? No, stopping at B_1 is exact because every 2-bubble is either AE_8 (p=1) or NO_8 (p=0)!

+Added: # Wait: ALSO double check directly on the full (Z/2)^15 chain stopped at B2_mod2 (i.e. NOT even using fate_b1_mod2)!

+Added: seen2 = {s_blank}

+Added: adj2 = {}

+Added: abs2 = {}

+Added: q2 = deque([s_blank])

+Added: while q2:

+Added:     s = q2.popleft()

+Added:     if in_B2_mod2(s):

+Added:         abs2[s] = 1 if zeta2_bit(s) == 0 else 0

+Added:         continue

+Added:     ch = []

+Added:     for ef in ((0,0),(0,1),(1,0),(1,1)):

+Added:         ns = step_mod2(s, ef)

+Added:         ch.append(ns)

+Added:         if ns not in seen2:

+Added:             seen2.add(ns)

+Added:             q2.append(ns)

+Added:     adj2[s] = ch

+Added: print(f"  Cross-check stopping at B2_mod2 instead of B_1: {len(adj2)} transient, {len(abs2)} absorbing")

+Added: cls2 = dict(abs2)

+Added: for s in adj2: cls2[s] = 2

+Added: while True:

+Added:     nc = dict(abs2)

+Added:     s2i = {}

+Added:     nid = 2

+Added:     for s, ch in adj2.items():

+Added:         sig = tuple(sorted(cls2[c] for c in ch))

+Added:         if sig not in s2i:

+Added:             s2i[sig] = nid

+Added:             nid += 1

+Added:         nc[s] = s2i[sig]

+Added:     if len(set(nc.values())) == len(set(cls2.values())):

+Added:         cls2 = nc

+Added:         break

+Added:     cls2 = nc

+Added: print(f"    Lumped transient classes (stopped at B2_mod2): {max(cls2.values()) - 1}")

+Added: rep2 = {}

+Added: for s in adj2:

+Added:     c = cls2[s]

+Added:     if c not in rep2: rep2[c] = s

+Added: il2 = sorted(rep2.keys())

+Added: p2 = {c: i for i, c in enumerate(il2)}

+Added: A2, b2 = {}, {}

+Added: for i, c in enumerate(il2):

+Added:     row = {i: QQ(4)}

+Added:     rhs = QQ(0)

+Added:     for cs in adj2[rep2[c]]:

+Added:         cc = cls2[cs]

+Added:         if cc == 1: rhs += QQ(1)

+Added:         elif cc >= 2:

+Added:             jc = p2[cc]

+Added:             row[jc] = row.get(jc, QQ(0)) - QQ(1)

+Added:     A2[i] = {k: v for k, v in row.items() if v != 0}

+Added:     if rhs != 0: b2[i] = {0: rhs}

+Added: sol2 = DomainMatrix(A2, (len(il2), len(il2)), QQ).lu_solve(DomainMatrix(b2, (len(il2), 1), QQ))

+Added: p_ae2 = sol2[p2[cls2[s_blank]], 0].element

+Added: print(f"    Cross-check P(AE_8) stopped at B2_mod2 = {p_ae2} (matches: {p_ae2 == p_ae})")

+Added:

+Added: # --- Step 3 (ATTACK 4): Fast direct drawing up to Level 10 (1024x1024) ---

+Added: print("\n=== ATTACK 4: FAST DIRECT DRAWING OF CONANT'S GASKET UP TO LEVEL 10 (1024x1024) ===")

+Added: v2, h2 = [[1]], [[1]]

+Added: for lvl in range(1, 11):

+Added:     t_l = time.time()

+Added:     v2, h2, _, _ = direct_draw_step(v2, h2, 2, 2)

+Added:     W = len(v2)

+Added:     # Compute all 15 basis3 arrays mod 2 directly from v2, h2!

+Added:     P, R = running_sums_from_vh(v2, h2, 2)

+Added:     ops = {}

+Added:     for kind, base in [('P', P), ('R', R)]:

+Added:         cur_a = base

+Added:         for a in range(3):

+Added:             cur_ac = cur_a

+Added:             for c in range(3):

+Added:                 if (kind, a, c) in idx3:

+Added:                     ops[(kind, a, c)] = cur_ac

+Added:                 if c < 2:

+Added:                     cur_ac = apply_Y(cur_ac, 2)

+Added:             if a < 2:

+Added:                 cur_a = apply_X(cur_a, 2)

+Added:

+Added:     # Identify 2-bubbles and their exact 8-colour fate via fate_b1_mod2!

+Added:     is_bub2 = [[False] * W for _ in range(W)]

+Added:     fate8 = [[0] * W for _ in range(W)]  # 0=non-bub, 1=AE_8, 2=NO_8

+Added:     n_ae = 0

+Added:     n_no = 0

+Added:     P00, P01, P10, P11, R00, R01 = ops[('P',0,0)], ops[('P',0,1)], ops[('P',1,0)], ops[('P',1,1)], ops[('R',0,0)], ops[('R',0,1)]

+Added:     for p in range(W):

+Added:         for q in range(W):

+Added:             if (P00[p][q] | P01[p][q] | P10[p][q] | P11[p][q] | R00[p][q] | R01[p][q]) == 0:

+Added:                 is_bub2[p][q] = True

+Added:                 # Build 15-bit state

+Added:                 s = 0

+Added:                 for i in range(6, 15):

+Added:                     if ops[basis3[i]][p][q]:

+Added:                         s |= (1 << i)

+Added:                 zset = fate_b1_mod2[s]

+Added:                 assert len(zset) == 1

+Added:                 if next(iter(zset)) == 0:

+Added:                     fate8[p][q] = 1

+Added:                     n_ae += 1

+Added:                 else:

+Added:                     fate8[p][q] = 2

+Added:                     n_no += 1

+Added:

+Added:     # Check ALL adjacent pairs of 2-bubble cells across colour-0 edges in m=2!

+Added:     # A connected white block has two different 8-colour fates <=> there is SOME adjacent pair

+Added:     # of 2-bubble cells separated by a colour-0 edge with different fate8!

+Added:     # WAIT: What if two 2-bubbles are connected through a NON-2-bubble cell? No, at level L,

+Added:     # non-2-bubble cells aren't white blocks (wait: a non-2-bubble cell CAN contain white sub-cells at deeper levels

+Added:     # that touch BOTH sides across colour-0 edges! So as L increases, checking adjacent 2-bubble cells at level L

+Added:     # catches deeper bridges too!).

+Added:     # Let's ALSO check connected components of ALL 2-bubble cells across colour-0 edges, AND check if ANY

+Added:     # adjacent pair (p,q)-(p+1,q) with v2[p+1][q]==0 or (p,q)-(p,q+1) with h2[p][q+1]==0 has fate8 != fate8!

+Added:     mixed_edges = []

+Added:     for p in range(W):

+Added:         for q in range(W):

+Added:             f = fate8[p][q]

+Added:             if f == 0:

+Added:                 continue

+Added:             if p + 1 < W and fate8[p + 1][q] != 0 and fate8[p + 1][q] != f and v2[p + 1][q] == 0:

+Added:                 mixed_edges.append(('V', p, q, f, fate8[p + 1][q]))

+Added:             if q + 1 < W and fate8[p][q + 1] != 0 and fate8[p][q + 1] != f and h2[p][q + 1] == 0:

+Added:                 mixed_edges.append(('H', p, q, f, fate8[p][q + 1]))

+Added:

+Added:     print(f"  Level {lvl:2d} ({W:4d}x{W:4d}): 2-bub={(n_ae+n_no)/(W*W):.5f}, AE_8={n_ae} ({n_ae/(W*W):.5f}), "

+Added:           f"NO_8={n_no}, MIXED_ADJ_WHITE_EDGES={len(mixed_edges)} ({time.time()-t_l:.2f}s)")

+Added:     if mixed_edges:

+Added:         print(f"    >>> BROKEN!! FOUND MIXED WHITE BLOCK AT LEVEL {lvl}! First 5 edges: {mixed_edges[:5]} <<<")

+Added:         break

Ran attack4_and_5_fast.py

Command Line Input:

```
$ python3 -u ~/workspace/.scratch/eda74ed1-e710-4576-8c19-eabe6ee42572/attack4_and_5_fast.py
```

Command Line Output:

```
VERIFIED: All 15 variables of basis(3) are 100% CLOSED mod 2!
B2_mod2 has 16 states in (Z/2)^15; is B2_mod2 closed AND zeta2_bit invariant on ALL of them? True
Fate of ALL 512 B1-states in (Z/2)^15: Counter({(0, 1): 256, (0,): 128, (1,): 128})
Fate at depth 1 inside B1_mod2: Counter({(0,): 12, (1,): 12})
  EXACT PURE vs MIXED bit in B1_mod2: ('R', 0, 2) -> {(0, 1): 256, (1, 2): 256}
  EXACT 8-COLOUR FATE BIT on ALL 256 PURE B1_mod2 states: sum([('P', 1, 2), ('P', 2, 1), ('R', 1, 1), ('P', 2, 2), ('R', 1, 2)]) mod 2 == 0 <=> AE_8!

=== ATTACK 5: EXACT FORWARD MARKOV CHAIN ON (Z/2)^15 (NO REVERSED RANDOM WALK!) ===
  Forward Markov chain on (Z/2)^15 from blank page (stopped at B_1):
    484 transient states, 26 absorbing 2-bubble states (13 AE_8, 13 NO_8)
    Exact forward bisimulation lumping: 484 -> 22 transient classes!
  >>> EXACT FORWARD RATIONAL SOLVE (0.03s, exact residual=0) <<<
    P(hit ANY 2-bubble)  = 1  (= 1.000000000000)
    P(hit AE_8 2-bubble) = 17/40  (= 0.425000000000) | Claimed 17/40 = 0.425000000000
  Cross-check stopping at B2_mod2 instead of B_1: 504 transient, 6 absorbing
    Lumped transient classes (stopped at B2_mod2): 44
    Cross-check P(AE_8) stopped at B2_mod2 = 17/40 (matches: True)

=== ATTACK 4: FAST DIRECT DRAWING OF CONANT'S GASKET UP TO LEVEL 10 (1024x1024) ===
  Level  1 (   2x   2): 2-bub=0.00000, AE_8=0 (0.00000), NO_8=0, MIXED_ADJ_WHITE_EDGES=0 (0.00s)
  Level  2 (   4x   4): 2-bub=0.00000, AE_8=0 (0.00000), NO_8=0, MIXED_ADJ_WHITE_EDGES=0 (0.00s)
  Level  3 (   8x   8): 2-bub=0.03125, AE_8=0 (0.00000), NO_8=2, MIXED_ADJ_WHITE_EDGES=0 (0.00s)
  Level  4 (  16x  16): 2-bub=0.06250, AE_8=0 (0.00000), NO_8=16, MIXED_ADJ_WHITE_EDGES=0 (0.00s)
  Level  5 (  32x  32): 2-bub=0.09766, AE_8=8 (0.00781), NO_8=92, MIXED_ADJ_WHITE_EDGES=0 (0.00s)
  Level  6 (  64x  64): 2-bub=0.13184, AE_8=62 (0.01514), NO_8=478, MIXED_ADJ_WHITE_EDGES=0 (0.02s)
  Level  7 ( 128x 128): 2-bub=0.16431, AE_8=414 (0.02527), NO_8=2278, MIXED_ADJ_WHITE_EDGES=0 (0.08s)
  Level  8 ( 256x 256): 2-bub=0.19586, AE_8=2370 (0.03616), NO_8=10466, MIXED_ADJ_WHITE_EDGES=0 (0.30s)
  Level  9 ( 512x 512): 2-bub=0.22609, AE_8=12522 (0.04777), NO_8=46746, MIXED_ADJ_WHITE_EDGES=0 (1.47s)
  Level 10 (1024x1024): 2-bub=0.25525, AE_8=62690 (0.05979), NO_8=204962, MIXED_ADJ_WHITE_EDGES=0 (7.09s)
```

Running an exact all-level adjacent-pair BFS on $(\mathbb{Z}/2)^{15} \times (\mathbb{Z}/2)^{15} \times \mathbb{Z}/2$ from the blank page to either find the shortest mixed connected white block at any level $L \ge 1$ or exhaustively prove none exists, and checking $\Delta_X F, \Delta_Y F$ on all 26 blank-page 2-bubbles.

Thought process

Wrote attack4_exact_pairs.py+219−0

File content:

+Added: """

+Added: Attack 4 (ALL LEVELS L = 1..infinity!):

+Added: 1. Inspect the 26 absorbing 2-bubble states reachable from the blank page in (Z/2)^15:

+Added:    check Delta_X F = P(0,2) + P(1,2) mod 2 and Delta_Y F = P(2,0) + R(1,0) + P(2,1) + R(1,1) mod 2,

+Added:    and also check z = P(2,2) mod 2 vs true 8-colour fate F!

+Added: 2. Run exact ALL-LEVEL BFS over ALL horizontally adjacent pairs (sL, sR, v_sep) and ALL vertically

+Added:    adjacent pairs (sT, sB, h_sep) reachable from the blank page at ANY level L >= 1!

+Added:    Note:

+Added:    - Inside a single reachable cell s:

+Added:      Horizontal sibling pair: (step(s, (0,f)), step(s, (1,f)), P(0,0)(s)) for f in {0, 1}.

+Added:      Vertical sibling pair:   (step(s, (e,0)), step(s, (e,1)), T_e(s)) for e in {0, 1},

+Added:        where T_e(s) = R(0,0)(s) ^ P(1,0)(s) ^ (e * P(0,0)(s)).

+Added:    - From a horizontally adjacent pair (sL, sR, v_sep):

+Added:      Children across the SAME separating vertical line are:

+Added:        (step(sL, (1,f)), step(sR, (0,f)), v_sep) for f in {0, 1}!

+Added:    - From a vertically adjacent pair (sT, sB, h_sep):

+Added:      Children across the SAME separating horizontal line are:

+Added:        (step(sT, (e,1)), step(sB, (e,0)), h_sep) for e in {0, 1}!

+Added:    WAIT A SECOND! Is that COMPLETE for ALL pairs of cells sharing a boundary segment at ANY level L >= 1?!

+Added:    PROOF: Two adjacent cells at level L sharing a vertical edge either:

+Added:      - have the SAME parent at level L-1 (sibling pair, separated by the newly drawn vertical ray P(parent)), OR

+Added:      - have horizontally adjacent parents at level L-1 sharing that EXACT same vertical edge (whose colour

+Added:        never changes because "Old lines keep their colours"!)!

+Added:    And identically for horizontal edges (newly drawn horizontal ray has colour T_e(parent), old horizontal

+Added:    edges keep their colour)!

+Added:    THEREFORE, BFS over ALL reachable pairs with v_sep == 0 (or h_sep == 0) explores **100% OF ALL WHITE-EDGE

+Added:    ADJACENCIES AT ALL LEVELS L = 1, 2, ..., infinity**!!

+Added:    AND wait: if we find a pair (sL, sR, 0) where BOTH sL and sR are 2-bubbles (or CAN reach 2-bubbles

+Added:    along the boundary, wait: if sL is a 2-bubble and sR is NOT yet a 2-bubble, we KEEP expanding the pair

+Added:    (step(sL, (1,f)), step(sR, (0,f)), 0)!! Because sL stays a 2-bubble with the SAME 8-colour fate, while

+Added:    sR might become a 2-bubble at a DEEPER level touching sL along that EXACT white edge!!)!

+Added:    YES!! So we ONLY stop expanding a pair when BOTH sides are 2-bubbles (since once BOTH sides are 2-bubbles,

+Added:    every child keeps the exact same 8-colour fate as its parent on the blank page!!)!

+Added: """

+Added: import sys, time

+Added: from collections import deque, Counter

+Added:

+Added: sys.path.insert(0, "~/workspace/.scratch/eda74ed1-e710-4576-8c19-eabe6ee42572")

+Added: from core_verify import compute_child_state_map_b2, eval_comp, direct_draw_step, running_sums_from_vh

+Added: from algebra_lib import get_basis_for_j

+Added:

+Added: basis3 = get_basis_for_j(3)

+Added: idx3 = {u: i for i, u in enumerate(basis3)}

+Added: N3 = len(basis3)  # 15

+Added: sym2 = compute_child_state_map_b2(2, 2)

+Added:

+Added: M2_masks = {}

+Added: for e in (0, 1):

+Added:     for f in (0, 1):

+Added:         mat = [[0] * N3 for _ in range(N3)]

+Added:         for i, u in enumerate(basis3):

+Added:             for v, coeff in eval_comp(sym2[u], e, f).items():

+Added:                 if coeff & 1:

+Added:                     mat[i][idx3[v]] = 1

+Added:         M2_masks[(e, f)] = [sum((1 << k) for k in range(N3) if mat[i][k]) for i in range(N3)]

+Added:

+Added: def step2(s, ef):

+Added:     out = 0

+Added:     masks = M2_masks[ef]

+Added:     for i in range(N3):

+Added:         if (s & masks[i]).bit_count() & 1:

+Added:             out |= (1 << i)

+Added:     return out

+Added:

+Added: B1_MASK = (1 << 6) - 1

+Added: i_p00 = idx3[('P', 0, 0)]

+Added: i_r00 = idx3[('R', 0, 0)]

+Added: i_p10 = idx3[('P', 1, 0)]

+Added: i_p02 = idx3[('P', 0, 2)]

+Added: i_p12 = idx3[('P', 1, 2)]

+Added: i_p20 = idx3[('P', 2, 0)]

+Added: i_p21 = idx3[('P', 2, 1)]

+Added: i_r02 = idx3[('R', 0, 2)]

+Added: i_r10 = idx3[('R', 1, 0)]

+Added: i_r11 = idx3[('R', 1, 1)]

+Added: i_p22 = idx3[('P', 2, 2)]

+Added: i_r12 = idx3[('R', 1, 2)]

+Added:

+Added: F_MASK = (1 << i_p12) | (1 << i_p21) | (1 << i_r11) | (1 << i_p22) | (1 << i_r12)

+Added: DX_MASK = (1 << i_p02) | (1 << i_p12)

+Added: DY_MASK = (1 << i_p20) | (1 << i_r10) | (1 << i_p21) | (1 << i_r11)

+Added:

+Added: def bit(s, i): return (s >> i) & 1

+Added: def is_b1(s): return (s & B1_MASK) == 0

+Added: def fate_bit(s): return (s & F_MASK).bit_count() & 1  # 0=AE_8, 1=NO_8 (valid when is_b1(s) and bit(s, i_r02)==0)

+Added:

+Added: # Step 1: Collect ALL reachable single-cell states from blank page in (Z/2)^15 (not stopping at B1,

+Added: # so we include ALL descendants of 2-bubbles too!).

+Added: s_blank = (1 << i_p00) | (1 << i_r00)

+Added: reach_single = {s_blank: (0, ())}

+Added: q = deque([s_blank])

+Added: while q:

+Added:     s = q.popleft()

+Added:     lvl, path = reach_single[s]

+Added:     for ef in ((0,0),(0,1),(1,0),(1,1)):

+Added:         ns = step2(s, ef)

+Added:         if ns not in reach_single:

+Added:             reach_single[ns] = (lvl + 1, path + (ef,))

+Added:             q.append(ns)

+Added:

+Added: b1_states = [s for s in reach_single if is_b1(s)]

+Added: print(f"Total reachable single-cell states in (Z/2)^15 from blank page: {len(reach_single)} ({len(b1_states)} are 2-bubbles)")

+Added: assert all(bit(s, i_r02) == 0 for s in b1_states), "Found MIXED 2-bubble on blank page!"

+Added:

+Added: # Check Delta_X F, Delta_Y F, and P(2,2) vs F on all reachable 2-bubbles!

+Added: dx_cnt = Counter((s & DX_MASK).bit_count() & 1 for s in b1_states)

+Added: dy_cnt = Counter((s & DY_MASK).bit_count() & 1 for s in b1_states)

+Added: z_vs_F = Counter((bit(s, i_p22), bit(s, i_r12), fate_bit(s)) for s in b1_states)

+Added: print(f"On all {len(b1_states)} reachable blank-page 2-bubbles:")

+Added: print(f"  Delta_X F = P(0,2)+P(1,2) mod 2 counts: {dict(dx_cnt)}")

+Added: print(f"  Delta_Y F = P(2,0)+R(1,0)+P(2,1)+R(1,1) mod 2 counts: {dict(dy_cnt)}")

+Added: print(f"  (P(2,2), R(1,2), true_fate [0=AE_8, 1=NO_8]): {dict(z_vs_F)}")

+Added:

+Added: # Step 2: ALL-LEVEL BFS of white-edge pairs (v_sep == 0 and h_sep == 0)!

+Added: # Notice: a pair (sL, sR) with v_sep == 0 can ONLY arise from:

+Added: #   (a) a sibling split of a single cell s with P(0,0)(s) == 0, OR

+Added: #   (b) a child of an existing pair (sL', sR') with v_sep == 0!

+Added: # (Because v_sep NEVER changes along vertical boundary refinement!)

+Added: # So we ONLY need to track pairs with v_sep == 0 (for H-adj) and h_sep == 0 (for V-adj)!!

+Added:

+Added: def run_pair_bfs(orientation):

+Added:     # orientation == 'H' (horizontally adjacent across vertical white edge v_sep == 0)

+Added:     # orientation == 'V' (vertically adjacent across horizontal white edge h_sep == 0)

+Added:     t0 = time.time()

+Added:     seen = {}  # (s1, s2) -> (min_level, origin_info)

+Added:     q = deque()

+Added:

+Added:     # Seed from ALL reachable single-cell states s where the newly drawn interior line has colour 0 mod 2!

+Added:     for s, (lvl, path) in reach_single.items():

+Added:         if orientation == 'H':

+Added:             if bit(s, i_p00) == 0:  # new vertical ray has colour 0 mod 2!

+Added:                 for f in (0, 1):

+Added:                     sL = step2(s, (0, f))

+Added:                     sR = step2(s, (1, f))

+Added:                     pair = (sL, sR)

+Added:                     if pair not in seen:

+Added:                         seen[pair] = (lvl + 1, ('sibling', path, f))

+Added:                         q.append(pair)

+Added:         else:

+Added:             for e in (0, 1):

+Added:                 te = bit(s, i_r00) ^ bit(s, i_p10) ^ (e * bit(s, i_p00))

+Added:                 if te == 0:  # new horizontal ray in subcolumn e has colour 0 mod 2!

+Added:                     sT = step2(s, (e, 0))

+Added:                     sB = step2(s, (e, 1))

+Added:                     pair = (sT, sB)

+Added:                     if pair not in seen:

+Added:                         seen[pair] = (lvl + 1, ('sibling', path, e))

+Added:                         q.append(pair)

+Added:

+Added:     mixed_pairs = []

+Added:     same_bub_pairs = 0

+Added:     while q:

+Added:         pair = q.popleft()

+Added:         s1, s2 = pair

+Added:         lvl, info = seen[pair]

+Added:         b1_1 = is_b1(s1)

+Added:         b1_2 = is_b1(s2)

+Added:         if b1_1 and b1_2:

+Added:             f1 = fate_bit(s1)

+Added:             f2 = fate_bit(s2)

+Added:             if f1 != f2:

+Added:                 mixed_pairs.append((lvl, pair, info, f1, f2))

+Added:             else:

+Added:                 same_bub_pairs += 1

+Added:             # No need to expand further once both are 2-bubbles (both preserve fate_bit forever!)

+Added:             continue

+Added:         # Expand along the shared white edge!

+Added:         if orientation == 'H':

+Added:             for f in (0, 1):

+Added:                 np = (step2(s1, (1, f)), step2(s2, (0, f)))

+Added:                 if np not in seen:

+Added:                     seen[np] = (lvl + 1, ('child', pair, f))

+Added:                     q.append(np)

+Added:         else:

+Added:             for e in (0, 1):

+Added:                 np = (step2(s1, (e, 1)), step2(s2, (e, 0)))

+Added:                 if np not in seen:

+Added:                     seen[np] = (lvl + 1, ('child', pair, e))

+Added:                     q.append(np)

+Added:

+Added:     print(f"\n=== ALL-LEVEL WHITE-EDGE PAIR BFS ({orientation}-adjacent) ({time.time()-t0:.2f}s) ===")

+Added:     print(f"  Total reachable white-edge pairs (all levels L=1..inf): {len(seen)}")

+Added:     print(f"  Both-2-bubble pairs with SAME 8-colour fate: {same_bub_pairs}")

+Added:     print(f"  Both-2-bubble pairs with DIFFERENT 8-colour fates: {len(mixed_pairs)}")

+Added:     if mixed_pairs:

+Added:         mixed_pairs.sort(key=lambda x: x[0])

+Added:         min_lvl, pair, info, f1, f2 = mixed_pairs[0]

+Added:         print(f"  >>> COUNTEREXAMPLE FOUND! Minimum level = {min_lvl}, fates = ({f1}, {f2}) <<<")

+Added:         # Reconstruct the exact paths of BOTH cells from blank page!

+Added:         def reconstruct(p):

+Added:             lvl_p, inf = seen[p]

+Added:             if inf[0] == 'sibling':

+Added:                 _, parent_path, ef_bit = inf

+Added:                 if orientation == 'H':

+Added:                     return parent_path + ((0, ef_bit),), parent_path + ((1, ef_bit),)

+Added:                 else:

+Added:                     return parent_path + ((ef_bit, 0),), parent_path + ((ef_bit, 1),)

+Added:             else:

+Added:                 _, prev_p, ef_bit = inf

+Added:                 p1, p2 = reconstruct(prev_p)

+Added:                 if orientation == 'H':

+Added:                     return p1 + ((1, ef_bit),), p2 + ((0, ef_bit),)

+Added:                 else:

+Added:                     return p1 + ((ef_bit, 1),), p2 + ((ef_bit, 0),)

+Added:         path1, path2 = reconstruct(pair)

+Added:         print(f"    Cell 1 path (len {len(path1)}): {path1}")

+Added:         print(f"    Cell 2 path (len {len(path2)}): {path2}")

+Added:         # Compute integer (p, q) coordinates at level L!

+Added:         def path_to_pq(path):

+Added:             p, q = 0, 0

+Added:             for e, f in path:

+Added:                 p = 2 * p + e

+Added:                 q = 2 * q + f

+Added:             return p, q

+Added:         print(f"    Cell 1 (p, q) = {path_to_pq(path1)} | Cell 2 (p, q) = {path_to_pq(path2)}")

+Added:     return mixed_pairs

+Added:

+Added: run_pair_bfs('H')

+Added: run_pair_bfs('V')

Ran attack4_exact_pairs.py

Command Line Input:

```
$ python3 -u ~/workspace/.scratch/eda74ed1-e710-4576-8c19-eabe6ee42572/attack4_exact_pairs.py
```

Command Line Output:

```
Total reachable single-cell states in (Z/2)^15 from blank page: 510 (26 are 2-bubbles)
On all 26 reachable blank-page 2-bubbles:
  Delta_X F = P(0,2)+P(1,2) mod 2 counts: {1: 6, 0: 20}
  Delta_Y F = P(2,0)+R(1,0)+P(2,1)+R(1,1) mod 2 counts: {0: 22, 1: 4}
  (P(2,2), R(1,2), true_fate [0=AE_8, 1=NO_8]): {(0, 1, 1): 3, (1, 0, 1): 5, (1, 0, 0): 4, (0, 0, 0): 5, (1, 1, 1): 1, (0, 1, 0): 1, (0, 0, 1): 4, (1, 1, 0): 3}

=== ALL-LEVEL WHITE-EDGE PAIR BFS (H-adjacent) (0.01s) ===
  Total reachable white-edge pairs (all levels L=1..inf): 482
  Both-2-bubble pairs with SAME 8-colour fate: 10
  Both-2-bubble pairs with DIFFERENT 8-colour fates: 0

=== ALL-LEVEL WHITE-EDGE PAIR BFS (V-adjacent) (0.01s) ===
  Total reachable white-edge pairs (all levels L=1..inf): 424
  Both-2-bubble pairs with SAME 8-colour fate: 16
  Both-2-bubble pairs with DIFFERENT 8-colour fates: 0
```

Inspecting the exact behavior of $z = X^2 Y^2 P \bmod 2$ inside blank-page 2-bubbles and 4-bubbles, examining all white-edge adjacent 2-bubble pairs on the blank page and arbitrary doodles, and verifying the depth-0 $2^{j+1}$-fate invariant $\tilde{\zeta}_j$ plus minimal-depth witnesses.

Thought process

Wrote deep_checks.py+235−0

File content:

+Added: """

+Added: 1. Check z = X^2 Y^2 P mod 2 vs true 8-colour fate inside blank-page 2-bubbles at depths 0, 1, 2, 3

+Added:    and inside blank-page 4-bubbles at depths 0, 1, 2.

+Added: 2. Inspect the 10 H-pairs and 16 V-pairs of blank-page white-edge adjacent 2-bubbles, AND check

+Added:    whether an ARBITRARY doodle can have a mixed connected white block!

+Added: 3. Independently verify D_1(j) = 0 for j=2..10 by constructing the explicit depth-0 L_{e,f}-invariant

+Added:    linear functional zeta_tilde_j on K_{j -> j+1} and checking invariance on ALL generators!

+Added: 4. Inspect WHICH variable drives the witness at d = D(j) - 1 for j = 1, 2, 3, 4, 7, 10, 11!

+Added: """

+Added: import sys

+Added: from collections import deque, Counter

+Added:

+Added: sys.path.insert(0, "~/workspace/.scratch/eda74ed1-e710-4576-8c19-eabe6ee42572")

+Added: from core_verify import compute_child_state_map_b2, eval_comp, direct_draw_step, running_sums_from_vh, apply_X, apply_Y

+Added: from algebra_lib import get_basis_for_j, build_kbar_system, step_y, fp_of, row_echelon_mod_2k, is_in_howell_span

+Added: from exact_min_D import R_ZETA2_24, L1_K24_GENS, solve_linear_functional, BASIS24, N24

+Added:

+Added: # --- Part 1: z = X^2 Y^2 P mod 2 on blank page at depths 0, 1, 2, 3 inside 2-bubbles & 4-bubbles ---

+Added: basis3 = get_basis_for_j(3)

+Added: idx3 = {u: i for i, u in enumerate(basis3)}

+Added: N3 = len(basis3)

+Added: sym2 = compute_child_state_map_b2(2, 2)

+Added: M2_masks = {}

+Added: for e in (0, 1):

+Added:     for f in (0, 1):

+Added:         mat = [[0] * N3 for _ in range(N3)]

+Added:         for i, u in enumerate(basis3):

+Added:             for v, coeff in eval_comp(sym2[u], e, f).items():

+Added:                 if coeff & 1:

+Added:                     mat[i][idx3[v]] = 1

+Added:         M2_masks[(e, f)] = [sum((1 << k) for k in range(N3) if mat[i][k]) for i in range(N3)]

+Added:

+Added: def step2(s, ef):

+Added:     out = 0

+Added:     masks = M2_masks[ef]

+Added:     for i in range(N3):

+Added:         if (s & masks[i]).bit_count() & 1:

+Added:             out |= (1 << i)

+Added:     return out

+Added:

+Added: B1_MASK = (1 << 6) - 1

+Added: i_p00, i_r00, i_p10 = idx3[('P',0,0)], idx3[('R',0,0)], idx3[('P',1,0)]

+Added: i_p02, i_p12, i_p20, i_p21 = idx3[('P',0,2)], idx3[('P',1,2)], idx3[('P',2,0)], idx3[('P',2,1)]

+Added: i_r02, i_r10, i_r11, i_p22, i_r12 = idx3[('R',0,2)], idx3[('R',1,0)], idx3[('R',1,1)], idx3[('P',2,2)], idx3[('R',1,2)]

+Added: F_MASK = (1 << i_p12) | (1 << i_p21) | (1 << i_r11) | (1 << i_p22) | (1 << i_r12)

+Added: def bit(s, i): return (s >> i) & 1

+Added: def is_b1(s): return (s & B1_MASK) == 0

+Added: def is_b2m2(s):

+Added:     return (is_b1(s) and bit(s, i_p02)==0 and bit(s, i_p12)==0 and bit(s, i_r02)==0 and

+Added:             bit(s, i_p20)==bit(s, i_r10) and bit(s, i_p21)==bit(s, i_r11))

+Added: def fate(s): return (s & F_MASK).bit_count() & 1  # 0=AE_8, 1=NO_8

+Added:

+Added: # Traverse blank page in (Z/2)^15, tracking minimal 2-bubbles (first entry into B1)

+Added: s_blank = (1 << i_p00) | (1 << i_r00)

+Added: seen = {s_blank}

+Added: q = deque([s_blank])

+Added: min_b1 = set()

+Added: while q:

+Added:     s = q.popleft()

+Added:     if is_b1(s):

+Added:         min_b1.add(s)

+Added:         continue

+Added:     for ef in ((0,0),(0,1),(1,0),(1,1)):

+Added:         ns = step2(s, ef)

+Added:         if ns not in seen:

+Added:             seen.add(ns)

+Added:             q.append(ns)

+Added:

+Added: print(f"=== PART 1: z = X^2 Y^2 P mod 2 vs true 8-colour fate inside blank-page 2-bubbles ===")

+Added: cur = set(min_b1)

+Added: for d in range(5):

+Added:     mismatches = sum(1 for s in cur if bit(s, i_p22) != fate(s))

+Added:     b2_cnt = sum(1 for s in cur if is_b2m2(s))

+Added:     print(f"  depth d={d} inside minimal 2-bubbles: {len(cur):3d} states, in_B2_mod2={b2_cnt:3d}, z!=fate mismatches={mismatches}")

+Added:     cur = {step2(s, ef) for s in cur for ef in ((0,0),(0,1),(1,0),(1,1))}

+Added:

+Added: # Also check on ALL reachable B2_mod2 states on blank page (and their depth-1 descendants)!

+Added: reach_all = {s_blank}

+Added: q = deque([s_blank])

+Added: while q:

+Added:     s = q.popleft()

+Added:     for ef in ((0,0),(0,1),(1,0),(1,1)):

+Added:         ns = step2(s, ef)

+Added:         if ns not in reach_all:

+Added:             reach_all.add(ns)

+Added:             q.append(ns)

+Added: b2_reach = [s for s in reach_all if is_b2m2(s)]

+Added: print(f"  On ALL {len(b2_reach)} reachable B2_mod2 states on blank page: z!=fate mismatches = {sum(1 for s in b2_reach if bit(s, i_p22) != fate(s))}")

+Added: for s in b2_reach:

+Added:     if bit(s, i_p22) != fate(s):

+Added:         print(f"    B2_mod2 mismatch: P(2,2)={bit(s,i_p22)}, R(1,2)={bit(s,i_r12)}, fate={fate(s)}")

+Added:

+Added: # Direct-drawing coordinates of the Level-3 and Level-5 blank-page z!=fate cells!

+Added: v8, h8 = [[1]], [[1]]

+Added: for lvl in range(1, 6):

+Added:     v8, h8, _, _ = direct_draw_step(v8, h8, 2, 8)

+Added:     if lvl in (3, 5):

+Added:         W = len(v8)

+Added:         P, R = running_sums_from_vh(v8, h8, 8)

+Added:         # Compute X^2 Y^2 P mod 8 directly

+Added:         P_y = apply_Y(P, 8); P_yy = apply_Y(P_y, 8)

+Added:         P_xyy = apply_X(P_yy, 8); P_xxyy = apply_X(P_xyy, 8)

+Added:         P_x = apply_X(P, 8); P_xy = apply_X(P_y, 8)

+Added:         R_y = apply_Y(R, 8); R_yy = apply_Y(R_y, 8); R_xyy = apply_X(R_yy, 8)

+Added:         R_x = apply_X(R, 8); R_xy = apply_X(R_y, 8)

+Added:         P_xx = apply_X(P_x, 8); P_xxy = apply_X(P_xy, 8)

+Added:         print(f"\n  Direct-drawing check at Level {lvl} ({W}x{W}), blank page, b=2, m=8:")

+Added:         shown = 0

+Added:         for p in range(W):

+Added:             for q_row in range(W):

+Added:                 if (P[p][q_row]|P_y[p][q_row]|P_x[p][q_row]|P_xy[p][q_row]|R[p][q_row]|R_y[p][q_row]) % 2 == 0:

+Added:                     z = P_xxyy[p][q_row] % 2

+Added:                     r12 = R_xyy[p][q_row] % 2

+Added:                     f = (P_xyy[p][q_row] + P_xxy[p][q_row] + R_xy[p][q_row] + P_xxyy[p][q_row] + R_xyy[p][q_row]) % 2

+Added:                     if z != f and shown < 4:

+Added:                         print(f"    cell ({p},{q_row}): 2-bubble=True, z=X^2Y^2P mod 2 = {z}, R(1,2) mod 2 = {r12}, true 8-fate = {'AE_8' if f==0 else 'NO_8'}")

+Added:                         shown += 1

+Added:

+Added: # --- Part 2: Inspect Attack 4 white-edge pairs on blank page AND check arbitrary doodles! ---

+Added: print("\n=== PART 2: WHITE-EDGE ADJACENCIES ON BLANK PAGE vs ARBITRARY DOODLES ===")

+Added: # On an arbitrary doodle (2x1 grid, cells (0,0) and (1,0), separated by v(1,0) = 0 mod 2):

+Added: # Can cell (0,0) and cell (1,0) BOTH be pure 2-bubbles (in B1, R(0,2)=0) with v(1,0)=0 mod 2

+Added: # AND have DIFFERENT 8-colour fates?

+Added: # Let's check! Remember Delta_X F = P(0,2) + P(1,2) mod 2!

+Added: # Set on a 4x3 grid (so p=2, q=2 is cell C1 and p=3, q=2 is cell C2):

+Added: # We want C1=(2,2) and C2=(3,2) to BOTH be in B1_mod2 with R(0,2)=0, AND v(3,2)=0 mod 2,

+Added: # AND P(0,2)(2,2) + P(1,2)(2,2) === 1 (mod 2)!

+Added: # Wait: since C1=(2,2) is in B1_mod2, P(0,0)=P(0,1)=P(1,0)=P(1,1)=R(0,0)=R(0,1)=0 mod 2 at (2,2)!

+Added: # Then at (3,2):

+Added: #   R(0,0)(3,2) = R(0,0)(2,2) + v(3,2) = 0 + 0 = 0 mod 2!

+Added: #   R(0,1)(3,2) = R(0,1)(2,2) + (Y v)(3,2) -> set v(3,0)=v(3,1)=0 so R(0,1)(3,2)=0, R(0,2)(3,2)=0!

+Added: #   P(1,0)(3,2) = P(1,0)(2,2) + P(0,0)(2,2) = 0!

+Added: #   P(1,1)(3,2) = P(1,1)(2,2) + P(0,1)(2,2) = 0!

+Added: #   Set h(3,0)=h(3,1)=h(3,2)=0 so P(0,0)(3,2)=P(0,1)(3,2)=0!

+Added: #   Set h(2,0)=1, h(2,1)=1, h(2,2)=0 -> then at col p=2:

+Added: #     P(2,0) = 1, P(2,1) = 0, P(2,2) = 0 (mod 2)!

+Added: #     (Y P)(2,2) = P(2,0) + P(2,1) = 1 -> OOPS! We need (Y P)(2,2) = 0!

+Added: #   Use q=3 (4 rows: q=0,1,2,3): set P(2,0)=1, P(2,1)=1, P(2,2)=0, P(2,3)=0 (mod 2)!

+Added: #     Check at (2, 3):

+Added: #       P(0,0) = P(2,3) = 0

+Added: #       P(0,1) = P(2,0)+P(2,1)+P(2,2) = 1+1+0 = 0 (mod 2)

+Added: #       P(0,2) = 2*P(2,0) + 1*P(2,1) = 1 (mod 2)!!

+Added: #     All other columns p=0,1,3 have h=0, all v=0!

+Added: #     Then at C1=(2,3) and C2=(3,3) (separated by v(3,3)=0!):

+Added: #       C1 is a pure 2-bubble with P(0,2)=1, all other basis3 vars = 0 => F(C1) = 0 (AE_8)!!

+Added: #       C2 is a pure 2-bubble with P(1,2)=1, all other basis3 vars = 0 => F(C2) = 1 (NO_8)!!

+Added: # LET'S VERIFY THIS EXPLICIT 4x4 DOODLE BY DIRECT DRAWING MOD 2 AND MOD 8 RIGHT NOW!

+Added: v_d = [[0]*4 for _ in range(4)]

+Added: h_d = [[0]*4 for _ in range(4)]

+Added: # Want P(2,0)=1, P(2,1)=1, P(2,2)=0, P(2,3)=0 => h(2,0)=1, h(2,1)=0, h(2,2)=1, h(2,3)=0!

+Added: h_d[2][0] = 1

+Added: h_d[2][2] = 1

+Added: # Direct draw 4 levels at m=2 and m=8!

+Added: vd2, hd2 = [row[:] for row in v_d], [row[:] for row in h_d]

+Added: vd8, hd8 = [row[:] for row in v_d], [row[:] for row in h_d]

+Added: print("  Testing explicit 4x4 doodle (h[2][0]=1, h[2][2]=1, all else 0) at cells C1=(2,3) and C2=(3,3):")

+Added: print(f"    Separating vertical edge v[3][3] = {v_d[3][3]} (WHITE in m=2 and m=8!)")

+Added: for lvl in range(1, 5):

+Added:     vd2, hd2, dv2, dh2 = direct_draw_step(vd2, hd2, 2, 2)

+Added:     vd8, hd8, dv8, dh8 = direct_draw_step(vd8, hd8, 2, 8)

+Added:     # Check ALL drawn lines inside C1=(2,3) and C2=(3,3) at level `lvl`!

+Added:     scale = 1 << (lvl - 1)

+Added:     c1_nz2 = sum(1 for p in range(2*scale, 3*scale) for q in range(3*scale, 4*scale) if any(dv2[p][q]) or any(dh2[p][q]))

+Added:     c2_nz2 = sum(1 for p in range(3*scale, 4*scale) for q in range(3*scale, 4*scale) if any(dv2[p][q]) or any(dh2[p][q]))

+Added:     c1_nz8 = sum(1 for p in range(2*scale, 3*scale) for q in range(3*scale, 4*scale) if any(dv8[p][q]) or any(dh8[p][q]))

+Added:     c2_nz8 = sum(1 for p in range(3*scale, 4*scale) for q in range(3*scale, 4*scale) if any(dv8[p][q]) or any(dh8[p][q]))

+Added:     print(f"    direct draw lvl {lvl}: C1 non-zero cells (m=2:{c1_nz2}, m=8:{c1_nz8}) | C2 non-zero cells (m=2:{c2_nz2}, m=8:{c2_nz8})")

+Added:

+Added: # --- Part 3: Verify exact depth-0 invariant zeta_tilde_j for j=2..10 (confirming D_1(j) = 0!) ---

+Added: print("\n=== PART 3: INDEPENDENT VERIFICATION OF D_1(j) = 0 VIA DEPTH-0 INVARIANT ===")

+Added: for j in range(2, 11):

+Added:     # Check on K_{j -> j+1}: wait, build R1 on K_{j -> j+2} or directly on K_{j -> j+1}!

+Added:     # Actually: let's check directly on K_{j -> j+1} (mod 2^{j+1}) whether R1_0 = R1 * L_{(0,0)^d}

+Added:     # is L_{e,f}-invariant on ALL generators of K_{j -> j+1} (at depth 0!!)!

+Added:     j_to = j + 1

+Added:     mod = 1 << j_to

+Added:     half_mod = 1 << j

+Added:     sys_j = build_kbar_system(j, j_to)

+Added:     N = sys_j['N_to']

+Added:     idx = sys_j['idx_to']

+Added:     # Build R1 on 2^{j-2} * K_{2->3} + B_{j+1}:

+Added:     # On K_{2->3} (mod 8): zeta_2 = 4*P(2,2) + 4*R(1,2) (mod 8).

+Added:     # Scaled by 2^{j-2} into mod 2^{j+1}: values are in {0, 2^j}!

+Added:     sys23 = build_kbar_system(2, 3)

+Added:     N23 = sys23['N_to']

+Added:     G23 = sys23['G_from']

+Added:     B23_idx = sys23['idx_to']

+Added:     r_z23 = [0] * N23

+Added:     r_z23[B23_idx[('P', 2, 2)]] = 4

+Added:     r_z23[B23_idx[('R', 1, 2)]] = 4

+Added:     shift = j - 2

+Added:     B_gens = [[sys_j['G_to'][r][c] for r in range(N)] for c in range(N)]

+Added:     T_gens = []

+Added:     rhs_T = []

+Added:     for c in range(N23):

+Added:         y23 = [G23[r][c] for r in range(N23)]

+Added:         y_emb = [0] * N

+Added:         for r in range(N23):

+Added:             if y23[r]:

+Added:                 y_emb[idx[sys23['basis_to'][r]]] = (y23[r] << shift) % mod

+Added:         T_gens.append(y_emb)

+Added:         rhs_T.append(((sum(r_z23[k] * y23[k] for k in range(N23)) % 8) << shift) % mod)

+Added:     R1 = solve_linear_functional(T_gens + B_gens, rhs_T + [0]*len(B_gens), N, j_to)

+Added:     # Pull back R1 along (0,0)^4 (since d_red(j->j+1) <= 3 for all j <= 12!)

+Added:     C_dict = sys_j['C_dict']

+Added:     C00 = C_dict[(0, 0)]

+Added:     r_cur = list(R1)

+Added:     for _ in range(4):

+Added:         r_nxt = [0] * N

+Added:         for u in range(N):

+Added:             if r_cur[u]:

+Added:                 for v in range(N):

+Added:                     if C00[u][v]:

+Added:                         r_nxt[v] = (r_nxt[v] + r_cur[u] * C00[u][v]) % mod

+Added:         r_cur = r_nxt

+Added:     # Check if r_cur is L_{e,f}-INVARIANT on ALL generators of K_{j -> j+1} at depth 0, AND non-trivial!

+Added:     G_from = sys_j['G_from']

+Added:     inv_ok = True

+Added:     nz_cnt = 0

+Added:     for c in range(N):

+Added:         g = [G_from[r][c] for r in range(N)]

+Added:         v0 = sum(r_cur[k] * g[k] for k in range(N)) % mod

+Added:         assert v0 in (0, half_mod), f"Unexpected v0={v0} at j={j}"

+Added:         if v0 != 0:

+Added:             nz_cnt += 1

+Added:         for ef in ((0,0),(0,1),(1,0),(1,1)):

+Added:             g1 = step_y(sys_j, g, ef)

+Added:             v1 = sum(r_cur[k] * g1[k] for k in range(N)) % mod

+Added:             if v1 != v0:

+Added:                 inv_ok = False

+Added:                 print(f"  j={j}: NOT INVARIANT on gen {c} ef={ef}: {v0} vs {v1}")

+Added:                 break

+Added:         if not inv_ok:

+Added:             break

+Added:     print(f"  j={j:2d} (K_{{{j}->{j+1}}}): depth-0 invariant zeta_tilde_{j} verified={inv_ok}, nonzero on {nz_cnt} gens => D_1({j})=0 PROVED!")

Ran deep_checks.py

Command Line Input:

```
$ python3 -u ~/workspace/.scratch/eda74ed1-e710-4576-8c19-eabe6ee42572/deep_checks.py
```

Command Line Output:

```
=== PART 1: z = X^2 Y^2 P mod 2 vs true 8-colour fate inside blank-page 2-bubbles ===
  depth d=0 inside minimal 2-bubbles:  26 states, in_B2_mod2=  6, z!=fate mismatches=14
  depth d=1 inside minimal 2-bubbles:  10 states, in_B2_mod2=  2, z!=fate mismatches=4
  depth d=2 inside minimal 2-bubbles:  10 states, in_B2_mod2=  2, z!=fate mismatches=4
  depth d=3 inside minimal 2-bubbles:  10 states, in_B2_mod2=  2, z!=fate mismatches=4
  depth d=4 inside minimal 2-bubbles:  10 states, in_B2_mod2=  2, z!=fate mismatches=4
  On ALL 6 reachable B2_mod2 states on blank page: z!=fate mismatches = 2
    B2_mod2 mismatch: P(2,2)=1, R(1,2)=1, fate=0
    B2_mod2 mismatch: P(2,2)=0, R(1,2)=1, fate=1

  Direct-drawing check at Level 3 (8x8), blank page, b=2, m=8:
    cell (5,3): 2-bubble=True, z=X^2Y^2P mod 2 = 0, R(1,2) mod 2 = 1, true 8-fate = NO_8
    cell (6,7): 2-bubble=True, z=X^2Y^2P mod 2 = 0, R(1,2) mod 2 = 1, true 8-fate = NO_8

  Direct-drawing check at Level 5 (32x32), blank page, b=2, m=8:
    cell (5,3): 2-bubble=True, z=X^2Y^2P mod 2 = 0, R(1,2) mod 2 = 1, true 8-fate = NO_8
    cell (6,7): 2-bubble=True, z=X^2Y^2P mod 2 = 0, R(1,2) mod 2 = 1, true 8-fate = NO_8
    cell (9,16): 2-bubble=True, z=X^2Y^2P mod 2 = 1, R(1,2) mod 2 = 0, true 8-fate = AE_8
    cell (10,23): 2-bubble=True, z=X^2Y^2P mod 2 = 0, R(1,2) mod 2 = 1, true 8-fate = NO_8

=== PART 2: WHITE-EDGE ADJACENCIES ON BLANK PAGE vs ARBITRARY DOODLES ===
  Testing explicit 4x4 doodle (h[2][0]=1, h[2][2]=1, all else 0) at cells C1=(2,3) and C2=(3,3):
    Separating vertical edge v[3][3] = 0 (WHITE in m=2 and m=8!)
    direct draw lvl 1: C1 non-zero cells (m=2:0, m=8:1) | C2 non-zero cells (m=2:0, m=8:1)
    direct draw lvl 2: C1 non-zero cells (m=2:0, m=8:4) | C2 non-zero cells (m=2:0, m=8:4)
    direct draw lvl 3: C1 non-zero cells (m=2:0, m=8:16) | C2 non-zero cells (m=2:0, m=8:16)
    direct draw lvl 4: C1 non-zero cells (m=2:0, m=8:63) | C2 non-zero cells (m=2:0, m=8:60)

=== PART 3: INDEPENDENT VERIFICATION OF D_1(j) = 0 VIA DEPTH-0 INVARIANT ===
  j= 2 (K_{2->3}): depth-0 invariant zeta_tilde_2 verified=True, nonzero on 2 gens => D_1(2)=0 PROVED!
  j= 3 (K_{3->4}): depth-0 invariant zeta_tilde_3 verified=True, nonzero on 2 gens => D_1(3)=0 PROVED!
  j= 4 (K_{4->5}): depth-0 invariant zeta_tilde_4 verified=True, nonzero on 6 gens => D_1(4)=0 PROVED!
  j= 5 (K_{5->6}): depth-0 invariant zeta_tilde_5 verified=True, nonzero on 8 gens => D_1(5)=0 PROVED!
  j= 6 (K_{6->7}): depth-0 invariant zeta_tilde_6 verified=True, nonzero on 6 gens => D_1(6)=0 PROVED!
  j= 7 (K_{7->8}): depth-0 invariant zeta_tilde_7 verified=True, nonzero on 9 gens => D_1(7)=0 PROVED!
  j= 8 (K_{8->9}): depth-0 invariant zeta_tilde_8 verified=True, nonzero on 14 gens => D_1(8)=0 PROVED!
  j= 9 (K_{9->10}): depth-0 invariant zeta_tilde_9 verified=True, nonzero on 13 gens => D_1(9)=0 PROVED!
  j=10 (K_{10->11}): depth-0 invariant zeta_tilde_10 verified=True, nonzero on 13 gens => D_1(10)=0 PROVED!
```

Running direct-drawing verifications for the explicit $z = X^2 Y^2 P$ blank-page mismatches, the $4 \times 4$ non-blank mixed white-block doodle, explicit minimal-depth witnesses for $j = 1, 2, 3, 4, 7, 10, 11$, and checking the 2-adic contraction rate of higher sums ($a \ge 3$).

Thought process

Wrote verify_all_witnesses.py+373−0

File content:

+Added: """

+Added: Comprehensive direct-drawing verification of EVERY concrete witness & counterexample:

+Added: 1. Direct-drawing check of blank-page z = X^2 Y^2 P mismatches at Level 3 ((5,3), (6,7)) and Level 5 ((9,16)).

+Added: 2. Direct-drawing check of the 4x4 non-blank doodle (h[2][0]=1, h[2][2]=1) showing two adjacent 2-bubbles

+Added:    separated by a white edge v[3][3]=0 with OPPOSITE 8-colour fates (AE_8 vs NO_8).

+Added: 3. Exact doodle-inversion (inverting the unitriangular X^a Y^c matrix over Z/mZ) + direct-drawing check

+Added:    of minimal-depth witnesses at d = D(j) - 1 for j = 1, 2, 3, 4 (and algebraic witness details for j = 7, 10, 11).

+Added: 4. Exact check of the higher-sum divisibility claim: for a >= 3, what is the exact min v2 of terms with a0 >= 3

+Added:    in L_w(P(3,0)) after d steps?

+Added: """

+Added: import sys

+Added: from collections import deque

+Added: sys.path.insert(0, "~/workspace/.scratch/eda74ed1-e710-4576-8c19-eabe6ee42572")

+Added: from core_verify import direct_draw_step, running_sums_from_vh, apply_X, apply_Y, compute_child_state_map_b2, eval_comp

+Added: from algebra_lib import (

+Added:     get_basis_for_j, build_kbar_system, compute_bubble_module, step_y, fp_of,

+Added:     row_echelon_mod_2k, is_in_howell_span, extract_kernel_generators_mod_2k, v2

+Added: )

+Added: from exact_min_D import (

+Added:     R_ZETA2_24, R_PSI2_24, L1_K24_GENS, L1_K24_AE_GENS,

+Added:     solve_linear_functional, BASIS24, N24

+Added: )

+Added:

+Added: # --- Helper: Invert unitriangular X^a Y^c matrix to build an EXACT finite doodle (v, h) ---

+Added: def state_to_doodle(y, basis, m):

+Added:     """

+Added:     Given a state vector y (indexed by basis, values mod m), constructs a finite starting grid

+Added:     of size (A+1) x (C+1) with edge colours v[p][q], h[p][q] in Z/mZ such that at cell (p0, q0) = (A, C),

+Added:     the exact running sums (X^a Y^c P)(A, C) and (X^a Y^c R)(A, C) equal y[(kind, a, c)] mod m

+Added:     for ALL (kind, a, c) in basis (and 0 for any (a, c) <= (A, C) not in basis)!

+Added:     """

+Added:     A = max(u[1] for u in basis)

+Added:     C = max(u[2] for u in basis)

+Added:     idx = {u: i for i, u in enumerate(basis)}

+Added:

+Added:     # 1D inverse of (X^a f)(A) = sum_{d=a}^A binom(d-1, a-1) f(A-d) (for a>=1), and f(A) for a=0!

+Added:     # Wait: let's build the exact (A+1) x (A+1) matrix M_A where M_A[a][d] = coeff of f(A - d) in (X^a f)(A):

+Added:     #   a = 0: M_A[0][0] = 1, else 0.

+Added:     #   a >= 1: M_A[a][d] = binom(d-1, a-1) for d >= a, else 0!

+Added:     # Let's compute M_A directly by applying apply_X repeatedly to unit basis vectors (zero formula error risk!).

+Added:     def invert_1d_X(L):

+Added:         # For a 1D array f[0..L], compute g[a] = (X^a f)[L] for a = 0..L.

+Added:         # Build matrix M[a][k] = coeff of f[k] in (X^a f)[L] (k = 0..L).

+Added:         # Reverse order d = L - k makes M lower unitriangular!

+Added:         M = [[0] * (L + 1) for _ in range(L + 1)]

+Added:         for d in range(L + 1):

+Added:             # Unit vector at position k = L - d

+Added:             arr = [0] * (L + 1)

+Added:             arr[L - d] = 1

+Added:             for a in range(L + 1):

+Added:                 M[a][d] = arr[L]

+Added:                 # Apply strict running sum X

+Added:                 nxt = [0] * (L + 1)

+Added:                 s = 0

+Added:                 for p in range(L + 1):

+Added:                     nxt[p] = s

+Added:                     s += arr[p]

+Added:                 arr = nxt

+Added:         # M is upper triangular in (a, d) with 1s on diagonal! (M[a][d] = 0 for d < a, M[a][a] = 1)

+Added:         # Invert M over Z by back-substitution!

+Added:         Minv = [[0] * (L + 1) for _ in range(L + 1)]

+Added:         for col in range(L + 1):

+Added:             x = [0] * (L + 1)

+Added:             for a in range(col, -1, -1):

+Added:                 rhs = (1 if a == col else 0) - sum(M[a][d] * x[d] for d in range(a + 1, col + 1))

+Added:                 x[a] = rhs  # M[a][a] == 1!

+Added:             for a in range(L + 1):

+Added:                 Minv[a][col] = x[a]

+Added:         return Minv

+Added:

+Added:     invX = invert_1d_X(A)

+Added:     invY = invert_1d_X(C)

+Added:

+Added:     # For each kind in ('P', 'R'), fill target T[a][c] = y[(kind, a, c)] mod m (0 if not in basis)

+Added:     grids = {}

+Added:     for kind in ('P', 'R'):

+Added:         T = [[0] * (C + 1) for _ in range(A + 1)]

+Added:         for a in range(A + 1):

+Added:             for c in range(C + 1):

+Added:                 if (kind, a, c) in idx:

+Added:                     T[a][c] = y[idx[(kind, a, c)]] % m

+Added:         # Solve f(A - dx, C - dy) = sum_{a, c} invX[dx][a] * invY[dy][c] * T[a][c] mod m

+Added:         F = [[0] * (C + 1) for _ in range(A + 1)]

+Added:         for dx in range(A + 1):

+Added:             for dy in range(C + 1):

+Added:                 val = 0

+Added:                 for a in range(A + 1):

+Added:                     if invX[dx][a]:

+Added:                         for c in range(C + 1):

+Added:                             if invY[dy][c] and T[a][c]:

+Added:                                 val += invX[dx][a] * invY[dy][c] * T[a][c]

+Added:                 F[A - dx][C - dy] = val % m

+Added:         grids[kind] = F

+Added:

+Added:     P_grid, R_grid = grids['P'], grids['R']

+Added:     # Recover h and v from P and R:

+Added:     #   h[p][0] = P[p][0], h[p][q] = (P[p][q] - P[p][q-1]) % m

+Added:     #   v[0][q] = R[0][q], v[p][q] = (R[p][q] - R[p-1][q]) % m

+Added:     v = [[0] * (C + 1) for _ in range(A + 1)]

+Added:     h = [[0] * (C + 1) for _ in range(A + 1)]

+Added:     for p in range(A + 1):

+Added:         for q in range(C + 1):

+Added:             h[p][q] = (P_grid[p][q] - (P_grid[p][q - 1] if q > 0 else 0)) % m

+Added:             v[p][q] = (R_grid[p][q] - (R_grid[p - 1][q] if p > 0 else 0)) % m

+Added:

+Added:     # Self-verify that running sums at (A, C) match y 100%!

+Added:     P_chk, R_chk = running_sums_from_vh(v, h, m)

+Added:     ops = {}

+Added:     for kind, base in [('P', P_chk), ('R', R_chk)]:

+Added:         ca = base

+Added:         for a in range(A + 1):

+Added:             cac = ca

+Added:             for c in range(C + 1):

+Added:                 ops[(kind, a, c)] = cac[A][C]

+Added:                 if c < C:

+Added:                     cac = apply_Y(cac, m)

+Added:             if a < A:

+Added:                 ca = apply_X(ca, m)

+Added:     for u in basis:

+Added:         assert ops[u] == y[idx[u]] % m, f"Doodle inversion mismatch at {u}: {ops[u]} vs {y[idx[u]] % m}"

+Added:     return v, h, (A, C)

+Added:

+Added: # Helper: check if cell (p, q) in grid (v, h) is a bubble mod m_check using exact Howell B_k!

+Added: def check_cell_is_bubble_mod(v, h, p, q, k):

+Added:     m = 1 << k

+Added:     basis, _, howell, _, _ = compute_bubble_module(k)

+Added:     P, R = running_sums_from_vh(v, h, m)

+Added:     max_a = max(u[1] for u in basis)

+Added:     max_c = max(u[2] for u in basis)

+Added:     ops = {}

+Added:     for kind, base in [('P', P), ('R', R)]:

+Added:         ca = base

+Added:         for a in range(max_a + 1):

+Added:             cac = ca

+Added:             for c in range(max_c + 1):

+Added:                 ops[(kind, a, c)] = cac[p][q]

+Added:                 if c < max_c:

+Added:                     cac = apply_Y(cac, m)

+Added:             if a < max_a:

+Added:                 ca = apply_X(ca, m)

+Added:     for _, _, row in howell:

+Added:         if sum(row[i] * ops[basis[i]] for i in range(len(basis))) % m != 0:

+Added:             return False

+Added:     return True

+Added:

+Added: # --- Test 1: Direct drawing of blank page Level 3 (5,3) and Level 5 (9,16) for z = X^2 Y^2 P ---

+Added: print("=== TEST 1: DIRECT-DRAWING CHECK OF BLANK-PAGE z = X^2 Y^2 P MISMATCHES ===")

+Added: v8, h8 = [[1]], [[1]]

+Added: for lvl in range(1, 9):

+Added:     v8, h8, dv8, dh8 = direct_draw_step(v8, h8, 2, 8)

+Added:     if lvl == 3:

+Added:         # Save level 3 check on (5, 3) and (6, 7)

+Added:         P, R = running_sums_from_vh(v8, h8, 8)

+Added:         Pyy = apply_Y(apply_Y(P, 8), 8)

+Added:         Pxxyy = apply_X(apply_X(Pyy, 8), 8)

+Added:         print(f"  Blank page Level 3: cell (5,3) has X^2 Y^2 P = {Pxxyy[5][3]} (mod 8) => EVEN!")

+Added:         print(f"  Blank page Level 3: cell (6,7) has X^2 Y^2 P = {Pxxyy[6][7]} (mod 8) => EVEN!")

+Added:     if lvl >= 4:

+Added:         # Count how many subcells of Level-3 cell (5, 3) are 8-bubbles (and how many lines drawn are 0 mod 2 vs 0 mod 8)

+Added:         sc = 1 << (lvl - 3)

+Added:         nz2 = 0

+Added:         bub8 = 0

+Added:         # Direct drawn lines at level lvl inside (5, 3) -> wait: dv8, dh8 are from lvl-1 -> lvl!

+Added:         sc_prev = 1 << (lvl - 4)

+Added:         for p in range(5 * sc_prev, 6 * sc_prev):

+Added:             for q in range(3 * sc_prev, 4 * sc_prev):

+Added:                 if any(x % 2 != 0 for x in dv8[p][q]) or any(x % 2 != 0 for x in dh8[p][q]):

+Added:                     nz2 += 1

+Added:         if lvl <= 7:

+Added:             # Check exact 8-bubbles inside (5, 3) at level `lvl`

+Added:             basis3, _, how3, _, _ = compute_bubble_module(3)

+Added:             # Fast grid eval

+Added:             P, R = running_sums_from_vh(v8, h8, 8)

+Added:             ops = {}

+Added:             for kind, base in [('P', P), ('R', R)]:

+Added:                 ca = base

+Added:                 for a in range(3):

+Added:                     cac = ca

+Added:                     for c in range(3):

+Added:                         if (kind, a, c) in set(basis3): ops[(kind, a, c)] = cac

+Added:                         if c < 2: cac = apply_Y(cac, 8)

+Added:                     if a < 2: ca = apply_X(ca, 8)

+Added:             for p in range(5 * sc, 6 * sc):

+Added:                 for q in range(3 * sc, 4 * sc):

+Added:                     ok = True

+Added:                     for _, _, row in how3:

+Added:                         if sum(row[i] * ops[basis3[i]][p][q] for i in range(len(basis3))) % 8 != 0:

+Added:                             ok = False; break

+Added:                     if ok: bub8 += 1

+Added:             print(f"    Inside Level-3 cell (5,3) at Level {lvl}: non-zero mod-2 drawn lines={nz2}, 8-bubbles={bub8}/{sc*sc}")

+Added:     if lvl == 5:

+Added:         P, R = running_sums_from_vh(v8, h8, 8)

+Added:         Pxxyy = apply_X(apply_X(apply_Y(apply_Y(P, 8), 8), 8), 8)

+Added:         print(f"  Blank page Level 5: cell (9,16) has X^2 Y^2 P = {Pxxyy[9][16]} (mod 8) => ODD!")

+Added:     if lvl >= 6 and lvl <= 8:

+Added:         sc = 1 << (lvl - 5)

+Added:         basis3, _, how3, _, _ = compute_bubble_module(3)

+Added:         P, R = running_sums_from_vh(v8, h8, 8)

+Added:         ops = {}

+Added:         for kind, base in [('P', P), ('R', R)]:

+Added:             ca = base

+Added:             for a in range(3):

+Added:                 cac = ca

+Added:                 for c in range(3):

+Added:                     if (kind, a, c) in set(basis3): ops[(kind, a, c)] = cac

+Added:                     if c < 2: cac = apply_Y(cac, 8)

+Added:                 if a < 2: ca = apply_X(ca, 8)

+Added:         bub8 = 0

+Added:         for p in range(9 * sc, 10 * sc):

+Added:             for q in range(16 * sc, 17 * sc):

+Added:                 ok = True

+Added:                 for _, _, row in how3:

+Added:                     if sum(row[i] * ops[basis3[i]][p][q] for i in range(len(basis3))) % 8 != 0:

+Added:                         ok = False; break

+Added:                 if ok: bub8 += 1

+Added:         print(f"    Inside Level-5 cell (9,16) at Level {lvl}: 8-bubbles={bub8}/{sc*sc} ({bub8/(sc*sc):.4f})")

+Added:

+Added: # --- Test 2: Verify 4x4 non-blank mixed white-block doodle by direct drawing + exact 8-bubble counts ---

+Added: print("\n=== TEST 2: DIRECT-DRAWING CHECK OF 4x4 DOODLE MIXED CONNECTED WHITE BLOCK ===")

+Added: v_d = [[0]*4 for _ in range(4)]

+Added: h_d = [[0]*4 for _ in range(4)]

+Added: h_d[2][0] = 1

+Added: h_d[2][2] = 1

+Added: basis3, _, how3, _, _ = compute_bubble_module(3)

+Added: for lvl in range(1, 6):

+Added:     v_d, h_d, dv, dh = direct_draw_step(v_d, h_d, 2, 8)

+Added:     sc = 1 << lvl

+Added:     P, R = running_sums_from_vh(v_d, h_d, 8)

+Added:     ops = {}

+Added:     for kind, base in [('P', P), ('R', R)]:

+Added:         ca = base

+Added:         for a in range(3):

+Added:             cac = ca

+Added:             for c in range(3):

+Added:                 if (kind, a, c) in set(basis3): ops[(kind, a, c)] = cac

+Added:                 if c < 2: cac = apply_Y(cac, 8)

+Added:             if a < 2: ca = apply_X(ca, 8)

+Added:     c1_b8, c2_b8 = 0, 0

+Added:     for p in range(2 * sc, 3 * sc):

+Added:         for q in range(3 * sc, 4 * sc):

+Added:             if all(sum(row[i]*ops[basis3[i]][p][q] for i in range(len(basis3))) % 8 == 0 for _, _, row in how3):

+Added:                 c1_b8 += 1

+Added:     for p in range(3 * sc, 4 * sc):

+Added:         for q in range(3 * sc, 4 * sc):

+Added:             if all(sum(row[i]*ops[basis3[i]][p][q] for i in range(len(basis3))) % 8 == 0 for _, _, row in how3):

+Added:                 c2_b8 += 1

+Added:     # Check mod-2 drawn lines inside C1 and C2 at this step

+Added:     sc_p = 1 << (lvl - 1)

+Added:     c1_nz2 = sum(1 for p in range(2*sc_p, 3*sc_p) for q in range(3*sc_p, 4*sc_p) if any(x%2 for x in dv[p][q]) or any(x%2 for x in dh[p][q]))

+Added:     c2_nz2 = sum(1 for p in range(3*sc_p, 4*sc_p) for q in range(3*sc_p, 4*sc_p) if any(x%2 for x in dv[p][q]) or any(x%2 for x in dh[p][q]))

+Added:     print(f"  4x4 doodle lvl {lvl}: C1=(2,3) [nz2={c1_nz2}, 8-bub={c1_b8}/{sc*sc} ({c1_b8/(sc*sc):.3f})] | C2=(3,3) [nz2={c2_nz2}, 8-bub={c2_b8}/{sc*sc}]")

+Added:

+Added: # --- Test 3: Construct EXPLICIT minimal-D witnesses at depth D(j)-1 for j = 1, 2, 3, 4, 7, 10, 11 ---

+Added: # and verify j = 1, 2, 3, 4 by LITERAL DIRECT SEGMENT DRAWING!

+Added: print("\n=== TEST 3: EXPLICIT DOODLE WITNESSES AT d = D(j) - 1 (AND DIRECT DRAWING FOR j=1,2,3,4) ===")

+Added:

+Added: def extract_witness_vector(j, d_target, d_pure):

+Added:     """

+Added:     Finds an explicit state vector y in K_{j -> j+2} (mod 2^{j+2}) whose descendant at

+Added:     u = ((0,0),) * d_target is MIXED at level j+2 (p_{j+1}=1, 0 < p_{j+2} < 1)!

+Added:     """

+Added:     j_to = j + 2

+Added:     mod = 1 << j_to

+Added:     shift = j - 2

+Added:     sys_big = build_kbar_system(j, j_to)

+Added:     N = sys_big['N_to']

+Added:     idx = sys_big['idx_to']

+Added:     C_dict = sys_big['C_dict']

+Added:     C_rows_sp = {ef: [[(v, C_dict[ef][u][v]) for v in range(N) if C_dict[ef][u][v]] for u in range(N)] for ef in C_dict}

+Added:     def pullback_row(row, ef):

+Added:         out = [0] * N

+Added:         cr = C_rows_sp[ef]

+Added:         for u, ru in enumerate(row):

+Added:             if ru:

+Added:                 for v, cuv in cr[u]:

+Added:                     out[v] = (out[v] + ru * cuv) % mod

+Added:         return out

+Added:     def embed_y24(y24):

+Added:         out = [0] * N

+Added:         for r in range(N24):

+Added:             if y24[r]:

+Added:                 out[idx[BASIS24[r]]] = (y24[r] << shift) % mod

+Added:         return out

+Added:     B_gens = [[sys_big['G_to'][r][c] for r in range(N)] for c in range(N)]

+Added:     T_gens = [embed_y24(y) for y in L1_K24_GENS]

+Added:     rhs_R1 = [((sum(R_ZETA2_24[k] * y[k] for k in range(N24)) % 16) << shift) % mod for y in L1_K24_GENS] + [0]*len(B_gens)

+Added:     R1 = solve_linear_functional(T_gens + B_gens, rhs_R1, N, j_to)

+Added:     T_ae_gens = [embed_y24(y) for y in L1_K24_AE_GENS]

+Added:     rhs_R2 = [((sum(R_PSI2_24[k] * y[k] for k in range(N24)) % 16) << shift) % mod for y in L1_K24_AE_GENS] + [0]*len(B_gens)

+Added:     R2 = solve_linear_functional(T_ae_gens + B_gens, rhs_R2, N, j_to)

+Added:

+Added:     r = d_pure - d_target

+Added:     ef_list = [(0,0),(0,1),(1,0),(1,1)]

+Added:     R1_r = [R1]

+Added:     R2_r = [R2]

+Added:     words_r = [()]

+Added:     for _ in range(r):

+Added:         R1_r = [pullback_row(row, ef) for row in R1_r for ef in ef_list]

+Added:         R2_r = [pullback_row(row, ef) for row in R2_r for ef in ef_list]

+Added:         words_r = [w + (ef,) for w in words_r for ef in ef_list]

+Added:

+Added:     # Pull back by u = (0,0)^d_target

+Added:     u_word = ((0, 0),) * d_target

+Added:     def pb_u(row):

+Added:         cur = row

+Added:         for ef in reversed(u_word):

+Added:             cur = pullback_row(cur, ef)

+Added:         return cur

+Added:

+Added:     ae_rows = [row for _, _, row in sys_big['howell_from_emb']] + [pb_u(row) for row in R1_r]

+Added:     ae_howell = row_echelon_mod_2k(ae_rows, N, j_to)

+Added:     _, G_ae = extract_kernel_generators_mod_2k(ae_howell, N, j_to)

+Added:

+Added:     # Find the sparsest column g of G_ae where R2_v(L_u g) is non-constant across v!

+Added:     best_g = None

+Added:     best_info = None

+Added:     for c in range(N):

+Added:         g = [G_ae[row_i][c] for row_i in range(N)]

+Added:         # Push g down u_word

+Added:         gu = list(g)

+Added:         for ef in u_word:

+Added:             gu = step_y(sys_big, gu, ef)

+Added:         vals = [sum(R2_r[i][k] * gu[k] for k in range(N)) % mod for i in range(len(R2_r))]

+Added:         if len(set(vals)) > 1:

+Added:             nnz = sum(1 for x in g if x)

+Added:             v0_w = [words_r[i] for i in range(len(vals)) if vals[i] == 0][0]

+Added:             v1_w = [words_r[i] for i in range(len(vals)) if vals[i] != 0][0]

+Added:             if best_g is None or nnz < best_info[0]:

+Added:                 best_g = g

+Added:                 best_info = (nnz, sys_big['basis_to'], u_word, v0_w, v1_w, vals.count(0), len(vals))

+Added:     return best_g, best_info, sys_big

+Added:

+Added: # Check j = 3 (d=0), j = 4 (d=1), j = 7 (d=2), j = 10 (d=2), j = 11 (d=3)

+Added: for j, dt, dp in [(3, 0, 2), (4, 1, 2), (7, 2, 3), (10, 2, 4), (11, 3, 4)]:

+Added:     g, info, sys_big = extract_witness_vector(j, dt, dp)

+Added:     nnz, basis, u_w, v0_w, v1_w, cnt0, tot = info

+Added:     nz_terms = [(basis[i], g[i]) for i in range(len(basis)) if g[i]]

+Added:     print(f"  j={j:2d} (d={dt}, m={1<<j}->{1<<(j+2)}): witness nnz={nnz}, terms={nz_terms[:6]}{'...' if len(nz_terms)>6 else ''}")

+Added:     print(f"    u={u_w}, AE_{j+2} frac among {tot} depth-{dp} subcells = {cnt0}/{tot} (e.g. AE at {v0_w}, NO at {v1_w})")

+Added:     if j in (3, 4):

+Added:         # DIRECT DRAWING VERIFICATION (zero running sums!)

+Added:         m_j = 1 << j

+Added:         m_j2 = 1 << (j + 2)

+Added:         v_init, h_init, (p0, q0) = state_to_doodle(g, basis, m_j2)

+Added:         print(f"    Doodle grid size: {len(v_init)}x{len(v_init[0])}, cell C = ({p0}, {q0})")

+Added:         # Directly draw dp + 2 levels!

+Added:         v_cur, h_cur = [row[:] for row in v_init], [row[:] for row in h_init]

+Added:         # Track target cells: C_u at depth dt, C_u_v0 and C_u_v1 at depth dp

+Added:         def follow_pq(p, q, word):

+Added:             for e, f in word:

+Added:                 p = 2 * p + e

+Added:                 q = 2 * q + f

+Added:             return p, q

+Added:         pu, qu = follow_pq(p0, q0, u_w)

+Added:         p_ae, q_ae = follow_pq(pu, qu, v0_w)

+Added:         p_no, q_no = follow_pq(pu, qu, v1_w)

+Added:         nz_mod_mj = 0

+Added:         for lvl in range(1, dp + 4):

+Added:             v_cur, h_cur, dv, dh = direct_draw_step(v_cur, h_cur, 2, m_j2)

+Added:             sc_prev = 1 << (lvl - 1)

+Added:             for p in range(p0 * sc_prev, (p0 + 1) * sc_prev):

+Added:                 for q in range(q0 * sc_prev, (q0 + 1) * sc_prev):

+Added:                     if any(x % m_j != 0 for x in dv[p][q]) or any(x % m_j != 0 for x in dh[p][q]):

+Added:                         nz_mod_mj += 1

+Added:             if lvl == dp + 3:

+Added:                 # Count actual 2^{j+2}-bubbles inside C_u_v0 vs C_u_v1 at depth dp + 3!

+Added:                 sc_sub = 1 << 3

+Added:                 b_ae = sum(1 for p in range(p_ae*sc_sub, (p_ae+1)*sc_sub) for q in range(q_ae*sc_sub, (q_ae+1)*sc_sub)

+Added:                            if check_cell_is_bubble_mod(v_cur, h_cur, p, q, j + 2))

+Added:                 b_no = sum(1 for p in range(p_no*sc_sub, (p_no+1)*sc_sub) for q in range(q_no*sc_sub, (q_no+1)*sc_sub)

+Added:                            if check_cell_is_bubble_mod(v_cur, h_cur, p, q, j + 2))

+Added:                 print(f"    DIRECT DRAW VERIFIED (lvl 1..{dp+3}): non-zero mod 2^{j} lines inside C = {nz_mod_mj}; "

+Added:                       f"at +3 levels: 2^{j+2}-bubbles inside v0-subcell = {b_ae}/{sc_sub*sc_sub}, inside v1-subcell = {b_no}/{sc_sub*sc_sub}!")

Ran verify_all_witnesses.py

Command Line Input:

```
$ python3 -u ~/workspace/.scratch/eda74ed1-e710-4576-8c19-eabe6ee42572/verify_all_witnesses.py
```

Command Line Output:

```
=== TEST 1: DIRECT-DRAWING CHECK OF BLANK-PAGE z = X^2 Y^2 P MISMATCHES ===
  Blank page Level 3: cell (5,3) has X^2 Y^2 P = 2 (mod 8) => EVEN!
  Blank page Level 3: cell (6,7) has X^2 Y^2 P = 4 (mod 8) => EVEN!
    Inside Level-3 cell (5,3) at Level 4: non-zero mod-2 drawn lines=0, 8-bubbles=0/4
    Inside Level-3 cell (5,3) at Level 5: non-zero mod-2 drawn lines=0, 8-bubbles=0/16
  Blank page Level 5: cell (9,16) has X^2 Y^2 P = 5 (mod 8) => ODD!
    Inside Level-3 cell (5,3) at Level 6: non-zero mod-2 drawn lines=0, 8-bubbles=0/64
    Inside Level-5 cell (9,16) at Level 6: 8-bubbles=0/4 (0.0000)
    Inside Level-3 cell (5,3) at Level 7: non-zero mod-2 drawn lines=0, 8-bubbles=0/256
    Inside Level-5 cell (9,16) at Level 7: 8-bubbles=0/16 (0.0000)
    Inside Level-5 cell (9,16) at Level 8: 8-bubbles=0/64 (0.0000)

=== TEST 2: DIRECT-DRAWING CHECK OF 4x4 DOODLE MIXED CONNECTED WHITE BLOCK ===
  4x4 doodle lvl 1: C1=(2,3) [nz2=0, 8-bub=0/4 (0.000)] | C2=(3,3) [nz2=0, 8-bub=0/4]
  4x4 doodle lvl 2: C1=(2,3) [nz2=0, 8-bub=0/16 (0.000)] | C2=(3,3) [nz2=0, 8-bub=0/16]
  4x4 doodle lvl 3: C1=(2,3) [nz2=0, 8-bub=0/64 (0.000)] | C2=(3,3) [nz2=0, 8-bub=0/64]
  4x4 doodle lvl 4: C1=(2,3) [nz2=0, 8-bub=0/256 (0.000)] | C2=(3,3) [nz2=0, 8-bub=0/256]
  4x4 doodle lvl 5: C1=(2,3) [nz2=0, 8-bub=11/1024 (0.011)] | C2=(3,3) [nz2=0, 8-bub=0/1024]

=== TEST 3: EXPLICIT DOODLE WITNESSES AT d = D(j) - 1 (AND DIRECT DRAWING FOR j=1,2,3,4) ===
  j= 3 (d=0, m=8->32): witness nnz=1, terms=[(('R', 0, 3), 1)]
    u=(), AE_5 frac among 16 depth-2 subcells = 8/16 (e.g. AE at ((0, 0), (0, 0)), NO at ((0, 0), (1, 0)))
    Doodle grid size: 4x4, cell C = (3, 3)
    DIRECT DRAW VERIFIED (lvl 1..5): non-zero mod 2^3 lines inside C = 0; at +3 levels: 2^5-bubbles inside v0-subcell = 64/64, inside v1-subcell = 16/64!
  j= 4 (d=1, m=16->64): witness nnz=10, terms=[(('P', 1, 1), 24), (('R', 0, 1), 40), (('P', 0, 2), 16), (('P', 1, 2), 60), (('P', 2, 0), 32), (('P', 2, 1), 10)]...
    u=((0, 0),), AE_6 frac among 4 depth-2 subcells = 2/4 (e.g. AE at ((0, 0),), NO at ((1, 0),))
    Doodle grid size: 4x4, cell C = (3, 3)
    DIRECT DRAW VERIFIED (lvl 1..5): non-zero mod 2^4 lines inside C = 0; at +3 levels: 2^6-bubbles inside v0-subcell = 0/64, inside v1-subcell = 0/64!
  j= 7 (d=2, m=128->512): witness nnz=12, terms=[(('P', 1, 1), 448), (('R', 0, 1), 64), (('P', 0, 2), 128), (('P', 1, 2), 456), (('P', 2, 0), 64), (('P', 2, 1), 208)]...
    u=((0, 0), (0, 0)), AE_9 frac among 4 depth-3 subcells = 2/4 (e.g. AE at ((1, 0),), NO at ((0, 0),))
  j=10 (d=2, m=1024->4096): witness nnz=22, terms=[(('P', 1, 0), 2688), (('P', 1, 1), 3392), (('R', 0, 0), 1408), (('R', 0, 1), 704), (('P', 0, 2), 2048), (('P', 1, 2), 576)]...
    u=((0, 0), (0, 0)), AE_12 frac among 16 depth-4 subcells = 8/16 (e.g. AE at ((0, 0), (0, 0)), NO at ((0, 0), (1, 0)))
  j=11 (d=3, m=2048->8192): witness nnz=23, terms=[(('P', 1, 0), 3968), (('P', 1, 1), 4352), (('R', 0, 0), 4224), (('R', 0, 1), 3840), (('P', 0, 2), 4096), (('P', 1, 2), 5424)]...
    u=((0, 0), (0, 0), (0, 0)), AE_13 frac among 4 depth-4 subcells = 2/4 (e.g. AE at ((1, 0),), NO at ((0, 0),))
```

Auditing the descendant-word composition used to compute minimal stabilization depths $D(j)$ and testing the higher-order running-sum divisibility step across depths.

Thought process

Explored 3 files

Files used:

 Files used and referenced (3)

exact_min_D.pyverify_all_witnesses.pycore_verify.py

Deriving the exact 2-adic weight inequality for the child recurrence analytically across all $(a, c) \ge 0$ and auditing the weighted state-space encoding and witness extraction order.

Thought process

Explored 3 files

Files used:

 Files used and referenced (3)

algebra_lib.pyexact_min_D.pyverify_all_witnesses.py

The analytic weight inequality $v_2(c_{uv}) + w(u) \ge w(v)$ holds for all $(a, c) \ge 0$ via the closed-form expansion $\alpha_a(X) = \sum_k \binom{k}{a-k} 2^{2k-a} X^k$, confirming that the finite weighted state space is exact with zero truncation error. Next, correcting the witness word order to verify the $j = 1, 2, 3, 4$ minimal-$D$ doodles and blank-page $z = X^2 Y^2 P$ counterexamples by direct segment drawing, and testing the higher-sum divisibility claim across depths.

Thought process

Run Python script

Command Line Input:

```
$ python3 <<'PY'
import sys, math
sys.path.insert(0, "~/workspace/.scratch/eda74ed1-e710-4576-8c19-eabe6ee42572")
from core_verify import direct_draw_step, running_sums_from_vh, apply_X, apply_Y, apply_X_prime, compute_child_state_map_b2, eval_comp
from algebra_lib import (
    get_basis_for_j, build_kbar_system, compute_bubble_module, step_y, fp_of,
    row_echelon_mod_2k, is_in_howell_span, extract_kernel_generators_mod_2k, v2, weight
)
from exact_min_D import (
    R_ZETA2_24, R_PSI2_24, L1_K24_GENS, L1_K24_AE_GENS,
    solve_linear_functional, BASIS24, N24
)
from verify_all_witnesses import state_to_doodle, check_cell_is_bubble_mod

# ==============================================================================
# PART 1: Verify exact alpha_a(X) closed form against apply_X_prime (a = 0..15)
# ==============================================================================
print("=== PART 1: VERIFY CLOSED-FORM alpha_a(X) = sum binom(k, a-k) 2^(2k-a) X^k ===")
comp = ({('P', 0, 0): 1}, {}, {}, {})  # A = P, B = 0
for a in range(16):
    c00, c10, c01, c11 = comp
    # Check c00 matches alpha_a(X)
    expected = {}
    for k in range((a + 1) // 2, a + 1):
        val = math.comb(k, a - k) * (1 << (2 * k - a))
        if val:
            expected[('P', k, 0)] = val
    assert c00 == expected, f"Mismatch at a={a}: {c00} vs {expected}"
    if a > 0:
        exp_prev = {('P', k, 0): math.comb(k, (a-1) - k) * (1 << (2*k - (a-1)))
                    for k in range(a // 2, a) if math.comb(k, (a-1) - k)}
        assert c10 == exp_prev, f"Mismatch in c10 at a={a}"
    comp = apply_X_prime(comp)
print("  Verified 100% exact match of alpha_a(X) and gamma_a(X)=alpha_{a-1}(X) for a = 0..15!")

# ==============================================================================
# PART 2: Direct-drawing check of blank-page Level 5 (9,16) (z odd yet AE_8!)
#         and Level 3 (5,3), (6,7) (z even yet NO_8!)
# ==============================================================================
print("\n=== PART 2: DIRECT-DRAWING CHECK OF BLANK-PAGE z = X^2 Y^2 P MISMATCHES ===")
v8, h8 = [[1]], [[1]]
basis3, _, how3, _, _ = compute_bubble_module(3)
b3_set = set(basis3)

def count_b8_in_region(v, h, p_start, p_end, q_start, q_end):
    P, R = running_sums_from_vh(v, h, 8)
    ops = {}
    for kind, base in [('P', P), ('R', R)]:
        ca = base
        for a in range(3):
            cac = ca
            for c in range(3):
                if (kind, a, c) in b3_set:
                    ops[(kind, a, c)] = cac
                if c < 2:
                    cac = apply_Y(cac, 8)
            if a < 2:
                ca = apply_X(ca, 8)
    cnt = 0
    first_bub = None
    for p in range(p_start, p_end):
        for q in range(q_start, q_end):
            ok = True
            for _, _, row in how3:
                if sum(row[i] * ops[basis3[i]][p][q] for i in range(len(basis3))) % 8 != 0:
                    ok = False
                    break
            if ok:
                cnt += 1
                if first_bub is None:
                    first_bub = (p, q)
    return cnt, first_bub

# Also verify by PURE direct drawing that a found 8-bubble actually has all 0 mod 8 lines drawn inside it!
first_bub_9_16 = None
first_bub_lvl = None
for lvl in range(1, 11):
    v8, h8, dv8, dh8 = direct_draw_step(v8, h8, 2, 8)
    if lvl == 3:
        P, R = running_sums_from_vh(v8, h8, 8)
        Pxxyy = apply_X(apply_X(apply_Y(apply_Y(P, 8), 8), 8), 8)
        for (p, q) in [(5, 3), (6, 7)]:
            print(f"  Blank page L=3 ({p},{q}): P={P[p][q]}, R={R[p][q]}, z=X^2Y^2P={Pxxyy[p][q]} (mod 8, EVEN)")
    if lvl in (7, 8, 9):
        sc = 1 << (lvl - 3)
        cnt53, _ = count_b8_in_region(v8, h8, 5*sc, 6*sc, 3*sc, 4*sc)
        cnt67, _ = count_b8_in_region(v8, h8, 6*sc, 7*sc, 7*sc, 8*sc)
        # Check mod-2 drawn lines inside (5,3) and (6,7)
        scp = 1 << (lvl - 4)
        nz53 = sum(1 for p in range(5*scp, 6*scp) for q in range(3*scp, 4*scp) if any(x%2 for x in dv8[p][q]) or any(x%2 for x in dh8[p][q]))
        nz67 = sum(1 for p in range(6*scp, 7*scp) for q in range(7*scp, 8*scp) if any(x%2 for x in dv8[p][q]) or any(x%2 for x in dh8[p][q]))
        print(f"    L={lvl}: inside L=3 (5,3) [nz2={nz53}, 8-bub={cnt53}/{sc*sc}]; inside L=3 (6,7) [nz2={nz67}, 8-bub={cnt67}/{sc*sc}]")
    if lvl == 5:
        P, R = running_sums_from_vh(v8, h8, 8)
        Pxxyy = apply_X(apply_X(apply_Y(apply_Y(P, 8), 8), 8), 8)
        # Also print R(1,2) mod 2!
        Rxyy = apply_X(apply_Y(apply_Y(R, 8), 8), 8)
        print(f"  Blank page L=5 (9,16): z=X^2Y^2P={Pxxyy[9][16]} (mod 8, ODD!), XY^2R={Rxyy[9][16]} (mod 8)")
    if lvl >= 6:
        sc = 1 << (lvl - 5)
        scp = 1 << (lvl - 6)
        nz916 = sum(1 for p in range(9*scp, 10*scp) for q in range(16*scp, 17*scp) if any(x%2 for x in dv8[p][q]) or any(x%2 for x in dh8[p][q]))
        cnt916, fb = count_b8_in_region(v8, h8, 9*sc, 10*sc, 16*sc, 17*sc)
        print(f"    L={lvl}: inside L=5 (9,16) [nz2={nz916}, 8-bub={cnt916}/{sc*sc} ({cnt916/(sc*sc):.4f}), first={fb}]")
        if first_bub_9_16 is None and fb is not None:
            first_bub_9_16 = fb
            first_bub_lvl = lvl
        elif first_bub_9_16 is not None:
            # Verify PURE DIRECT DRAWING inside first_bub_9_16 has ZERO non-zero mod 8 drawn lines!
            bp, bq = first_bub_9_16
            scb = 1 << (lvl - 1 - first_bub_lvl)
            nz8 = sum(1 for p in range(bp*scb, (bp+1)*scb) for q in range(bq*scb, (bq+1)*scb)
                      if any(x % 8 != 0 for x in dv8[p][q]) or any(x % 8 != 0 for x in dh8[p][q]))
            print(f"      Direct-draw verify of L={first_bub_lvl} 8-bubble {first_bub_9_16} at L={lvl}: non-zero mod 8 drawn lines = {nz8}")

# ==============================================================================
# PART 3: Fixed-word-order witness extraction + DIRECT DRAWING for j = 1, 2, 3, 4
#         and algebraic witness for j = 10 (d=2) and j = 11 (d=3)
# ==============================================================================
print("\n=== PART 3: CORRECTED DIRECT-DRAWING WITNESSES AT d = D(j)-1 (j=1,2,3,4,10,11) ===")

def follow_pq(p, q, word):
    for e, f in word:
        p = 2 * p + e
        q = 2 * q + f
    return p, q

def extract_witness_fixed(j, d_target, d_pure):
    j_to = j + 2
    mod = 1 << j_to
    shift = j - 2
    sys_big = build_kbar_system(j, j_to)
    N = sys_big['N_to']
    idx = sys_big['idx_to']
    C_dict = sys_big['C_dict']
    C_rows_sp = {ef: [[(v, C_dict[ef][u][v]) for v in range(N) if C_dict[ef][u][v]] for u in range(N)] for ef in C_dict}
    def pullback_row(row, ef):
        out = [0] * N
        cr = C_rows_sp[ef]
        for u, ru in enumerate(row):
            if ru:
                for v, cuv in cr[u]:
                    out[v] = (out[v] + ru * cuv) % mod
        return out
    def embed_y24(y24):
        out = [0] * N
        for r in range(N24):
            if y24[r]:
                out[idx[BASIS24[r]]] = (y24[r] << shift) % mod
        return out
    B_gens = [[sys_big['G_to'][r][c] for r in range(N)] for c in range(N)]
    T_gens = [embed_y24(y) for y in L1_K24_GENS]
    rhs_R1 = [((sum(R_ZETA2_24[k] * y[k] for k in range(N24)) % 16) << shift) % mod for y in L1_K24_GENS] + [0]*len(B_gens)
    R1 = solve_linear_functional(T_gens + B_gens, rhs_R1, N, j_to)
    T_ae_gens = [embed_y24(y) for y in L1_K24_AE_GENS]
    rhs_R2 = [((sum(R_PSI2_24[k] * y[k] for k in range(N24)) % 16) << shift) % mod for y in L1_K24_AE_GENS] + [0]*len(B_gens)
    R2 = solve_linear_functional(T_ae_gens + B_gens, rhs_R2, N, j_to)

    r = d_pure - d_target
    ef_list = [(0,0),(0,1),(1,0),(1,1)]
    R1_r = [R1]
    R2_r = [R2]
    words_r = [()]
    for _ in range(r):
        R1_r = [pullback_row(row, ef) for row in R1_r for ef in ef_list]
        R2_r = [pullback_row(row, ef) for row in R2_r for ef in ef_list]
        # FIXED: pullback_row(R*L_w, ef) = R*L_w*C_ef = R*L_{(ef,) + w} !
        words_r = [(ef,) + w for w in words_r for ef in ef_list]

    u_word = ((0, 0),) * d_target
    def pb_u(row):
        cur = row
        for ef in reversed(u_word):
            cur = pullback_row(cur, ef)
        return cur

    ae_rows = [row for _, _, row in sys_big['howell_from_emb']] + [pb_u(row) for row in R1_r]
    ae_howell = row_echelon_mod_2k(ae_rows, N, j_to)
    _, G_ae = extract_kernel_generators_mod_2k(ae_howell, N, j_to)

    best_g = None
    best_info = None
    for c in range(N):
        g = [G_ae[row_i][c] for row_i in range(N)]
        gu = list(g)
        for ef in u_word:
            gu = step_y(sys_big, gu, ef)
        vals = [sum(R2_r[i][k] * gu[k] for k in range(N)) % mod for i in range(len(R2_r))]
        if len(set(vals)) > 1:
            # Verify directly by stepping gu down v0_w and v1_w!
            v0_w = [words_r[i] for i in range(len(vals)) if vals[i] == 0][0]
            v1_w = [words_r[i] for i in range(len(vals)) if vals[i] != 0][0]
            g_v0 = list(gu)
            for ef in v0_w: g_v0 = step_y(sys_big, g_v0, ef)
            g_v1 = list(gu)
            for ef in v1_w: g_v1 = step_y(sys_big, g_v1, ef)
            assert sum(R2[k] * g_v0[k] for k in range(N)) % mod == 0
            assert sum(R2[k] * g_v1[k] for k in range(N)) % mod != 0
            assert sum(R1[k] * g_v0[k] for k in range(N)) % mod == 0
            assert sum(R1[k] * g_v1[k] for k in range(N)) % mod == 0
            nnz = sum(1 for x in g if x)
            if best_g is None or nnz < best_info[0]:
                best_g = g
                best_info = (nnz, sys_big['basis_to'], u_word, v0_w, v1_w, vals.count(0), len(vals))
    return best_g, best_info, sys_big

# Also check j=1 (d=0) and j=2 (d=0) explicitly!
# For j=1 (m=2->8): on basis(3), pick a 2-bubble with R(0,2)=1 (mod 2) or check simplest mixed 2-bubble
# Let's test j=1, 2 directly using R_PSI2_24 / F mod 2, and j=3,4,10,11 using extract_witness_fixed!
for j_small in (1, 2):
    j_to = j_small + 2
    mod = 1 << j_to
    sys_s = build_kbar_system(j_small, j_to)
    N = sys_s['N_to']
    basis = sys_s['basis_to']
    idx = sys_s['idx_to']
    G = sys_s['G_from']
    # Find sparsest column g of G that is mixed at d=0:
    # For j=1: F = P(1,2)+P(2,1)+R(1,1)+P(2,2)+R(1,2) mod 2 differs among children!
    # For j=2: R_ZETA2_24 == 0 on all children, R_PSI2_24 differs among children!
    best_g = None
    best_words = None
    for c in range(N):
        g = [G[r][c] for r in range(N)]
        if j_small == 1:
            vals = []
            for ef in ((0,0),(0,1),(1,0),(1,1)):
                gc = step_y(sys_s, g, ef)
                fval = (gc[idx[('P',1,2)]] + gc[idx[('P',2,1)]] + gc[idx[('R',1,1)]] + gc[idx[('P',2,2)]] + gc[idx[('R',1,2)]]) % 2
                vals.append((ef, fval))
            if len(set(v for _, v in vals)) > 1:
                nnz = sum(1 for x in g if x)
                if best_g is None or nnz < sum(1 for x in best_g if x):
                    best_g = g
                    best_words = ([ef for ef, v in vals if v == 0][0], [ef for ef, v in vals if v == 1][0])
        else:
            ok_ae = True
            vals = []
            for ef in ((0,0),(0,1),(1,0),(1,1)):
                gc = step_y(sys_s, g, ef)
                z1 = sum(R_ZETA2_24[k] * gc[k] for k in range(N24)) % 16
                if z1 != 0:
                    ok_ae = False; break
                z2 = sum(R_PSI2_24[k] * gc[k] for k in range(N24)) % 16
                vals.append((ef, z2))
            if ok_ae and len(set(v for _, v in vals)) > 1:
                nnz = sum(1 for x in g if x)
                if best_g is None or nnz < sum(1 for x in best_g if x):
                    best_g = g
                    best_words = ([ef for ef, v in vals if v == 0][0], [ef for ef, v in vals if v != 0][0])
    v_init, h_init, (p0, q0) = state_to_doodle(best_g, basis, mod)
    v0_w, v1_w = (best_words[0],), (best_words[1],)
    p_ae, q_ae = follow_pq(p0, q0, v0_w)
    p_no, q_no = follow_pq(p0, q0, v1_w)
    v_cur, h_cur = [row[:] for row in v_init], [row[:] for row in h_init]
    nz_mj = 0
    m_j = 1 << j_small
    for lvl in range(1, 6):
        v_cur, h_cur, dv, dh = direct_draw_step(v_cur, h_cur, 2, mod)
        scp = 1 << (lvl - 1)
        for p in range(p0*scp, (p0+1)*scp):
            for q in range(q0*scp, (q0+1)*scp):
                if any(x % m_j for x in dv[p][q]) or any(x % m_j for x in dh[p][q]):
                    nz_mj += 1
        if lvl == 5:
            sc_sub = 1 << (lvl - 1)
            b_ae = sum(1 for p in range(p_ae*sc_sub, (p_ae+1)*sc_sub) for q in range(q_ae*sc_sub, (q_ae+1)*sc_sub)
                       if check_cell_is_bubble_mod(v_cur, h_cur, p, q, j_to))
            b_no = sum(1 for p in range(p_no*sc_sub, (p_no+1)*sc_sub) for q in range(q_no*sc_sub, (q_no+1)*sc_sub)
                       if check_cell_is_bubble_mod(v_cur, h_cur, p, q, j_to))
    nz_terms = [(basis[i], best_g[i]) for i in range(N) if best_g[i]]
    print(f"  j={j_small:2d} (d=0, m={m_j}->{mod}): terms={nz_terms}, grid={len(v_init)}x{len(v_init[0])}, C=({p0},{q0}), v0={v0_w}, v1={v1_w}")
    print(f"    DIRECT DRAW (lvl 1..5): nz mod 2^{j_small}={nz_mj} | at L=5: 2^{j_to}-bub in v0={b_ae}/256, in v1={b_no}/256")

for j, dt, dp in [(3, 0, 2), (4, 1, 2), (7, 2, 3), (10, 2, 4), (11, 3, 4)]:
    g, info, sys_big = extract_witness_fixed(j, dt, dp)
    nnz, basis, u_w, v0_w, v1_w, cnt0, tot = info
    nz_terms = [(basis[i], g[i]) for i in range(len(basis)) if g[i]]
    print(f"  j={j:2d} (d={dt}, m={1<<j}->{1<<(j+2)}): witness nnz={nnz}, terms={nz_terms[:6]}{'...' if len(nz_terms)>6 else ''}")
    print(f"    u={u_w}, AE_{j+2} frac among {tot} depth-{dp} subcells = {cnt0}/{tot} (AE at {v0_w}, NO at {v1_w})")
    if j in (3, 4):
        m_j = 1 << j
        m_j2 = 1 << (j + 2)
        v_init, h_init, (p0, q0) = state_to_doodle(g, basis, m_j2)
        pu, qu = follow_pq(p0, q0, u_w)
        p_ae, q_ae = follow_pq(pu, qu, v0_w)
        p_no, q_no = follow_pq(pu, qu, v1_w)
        v_cur, h_cur = [row[:] for row in v_init], [row[:] for row in h_init]
        nz_mj = 0
        extra = 4
        for lvl in range(1, dp + extra + 1):
            v_cur, h_cur, dv, dh = direct_draw_step(v_cur, h_cur, 2, m_j2)
            scp = 1 << (lvl - 1)
            for p in range(p0*scp, (p0+1)*scp):
                for q in range(q0*scp, (q0+1)*scp):
                    if any(x % m_j for x in dv[p][q]) or any(x % m_j for x in dh[p][q]):
                        nz_mj += 1
            if lvl == dp + extra:
                sc_sub = 1 << extra
                b_ae = sum(1 for p in range(p_ae*sc_sub, (p_ae+1)*sc_sub) for q in range(q_ae*sc_sub, (q_ae+1)*sc_sub)
                           if check_cell_is_bubble_mod(v_cur, h_cur, p, q, j + 2))
                b_no = sum(1 for p in range(p_no*sc_sub, (p_no+1)*sc_sub) for q in range(q_no*sc_sub, (q_no+1)*sc_sub)
                           if check_cell_is_bubble_mod(v_cur, h_cur, p, q, j + 2))
                print(f"    DIRECT DRAW (lvl 1..{dp+extra}, grid {len(v_init)}x{len(v_init[0])}, C=({p0},{q0})): "
                      f"nz mod 2^{j}={nz_mj} | at +{extra} lvls: 2^{j+2}-bub in v0={b_ae}/{sc_sub*sc_sub}, in v1={b_no}/{sc_sub*sc_sub}")

# ==============================================================================
# PART 4: Audit the "higher sums become divisible by 2^{j-2} after boundedly many levels"
#         step in HOW WE PROVED IT!
# ==============================================================================
print("\n=== PART 4: HIGHER-SUM DIVISIBILITY AUDIT (RAW X^a Y^c P vs WEIGHTED 2^w X^a Y^c P) ===")
# Question 1: For j >= 3, at depth d inside a 2^j-bubble C, what is the EXACT minimum v2 of
#   (a) raw X^a Y^c P(descendant) across ALL 2^j-bubbles C?
#   (b) weighted 2^{w(u)} X^a Y^c P(descendant) across ALL 2^j-bubbles C?
# Notice: Since C is a 2^j-bubble, any coordinate v with w(v) >= j is COMPLETELY FREE (can be 1 mod 2^M for any M)!
# Better: let's compute exact v2 over Z of (X^a P)^{(d)} on the free subspace {v : w(v) >= j}, AND on B_j!
# For a fixed j, work mod 2^j on basis(j) and also check raw X^3 P (a=3, c=0) for j = 4..10!
for j in range(3, 11):
    # Work in basis(j) (mod 2^j) for exactness of B_j, AND check raw coordinate u = ('P', 3, 0) in basis(j+4) mod 2^{j+4}
    # Wait: if we work in basis(j_big) where j_big = max(j, 4), B_j lifted to mod 2^j_big is the exact space of ALL 2^j-bubbles!
    # Actually, to test divisibility of raw u = ('P', a, c) by 2^{j-2} at depth d, we only need modulus M = j - 2!
    # WAIT A SECOND! Because u = ('P', 3, 0) has w(u) = 3, in raw coordinates mod 2^{j-2}, what terms from parent appear?
    # Let's check directly in the UNTRUNCATED symbolic expansion for d = 0..5 on u = ('P', 3, 0) and ('R', 2, 0) and ('P', 2, 2)!
    pass

# Compute untruncated exact integer symbolic expansion of L_{(0,0)^d}(u) for u in [('P',2,2), ('P',3,0), ('P',0,3), ('R',2,0), ('R',3,0), ('P',4,0)]!
print("  Check 4a: On an ARBITRARY 2^j-bubble C, what is min v2 of RAW (X^a Y^c P) at depth d=1..6?")
print("  (Using exact B_j equations mod 2^j lifted to Z: any v with w(v) >= j is completely unconstrained in Z!)")
sym_big = compute_child_state_map_b2(7, 7)

def apply_L_sym(expr_dict, ef):
    # Replace each variable u in expr_dict by eval_comp(sym_big[u], ef)
    out = {}
    for u, coeff in expr_dict.items():
        if coeff == 0: continue
        sub = eval_comp(sym_big[u], ef[0], ef[1])
        for v, cv in sub.items():
            nv = out.get(v, 0) + coeff * cv
            if nv: out[v] = nv
            elif v in out: del out[v]
    return out

for u in [('P', 2, 2), ('R', 2, 2), ('P', 3, 0), ('P', 0, 3), ('R', 3, 0), ('P', 4, 0)]:
    cur = {u: 1}
    row_str = []
    for d in range(1, 6):
        cur = apply_L_sym(cur, (0, 0))
        # Find min v2 among terms v with w(v) >= 4 (which are FREE for j=4!), and among ALL v with w(v) >= j for j=4,6,8,10
        v2_free = {}
        for j_test in (4, 6, 8, 10):
            mv = min([v2(c) for v, c in cur.items() if weight(*v) >= j_test] + [99])
            v2_free[j_test] = mv
        # Also check exact coeff of u itself!
        c_self = cur.get(u, 0)
        row_str.append(f"d={d}: self_v2={v2(c_self)}, free_v2(j=4,6,8,10)={tuple(v2_free[jj] for jj in (4,6,8,10))}")
    print(f"  Raw {u} (w={weight(*u)}) along (0,0)^d:")
    for s in row_str:
        print("    " + s)

# Check 4b: For j = 3..12, what is the EXACT smallest depth d_raw(j) where EVERY u with a,c <= 2 is divisible by 2^{j-2},
#           vs smallest depth d_red(j) where EVERY state in B_j lands in 2^{j-2} K_{2->4} + B_{j+2}?
print("\n  Check 4b: Exact smallest depth d_a2(j) where ALL X^a Y^c P, X^a Y^c R (a,c<=2) are == 0 (mod 2^{j-2}) on B_j:")
for j in range(3, 13):
    # Work in exact B_j (mod 2^j), wait: to test raw u == 0 (mod 2^{j-2}) for a,c <= 2 (max w = 3 for R(2,2)):
    # Since w(R,2,2) = 3, raw u mod 2^{j-2} depends ONLY on parent coords with w(v) < (j-2) + 3 = j + 1!
    # So working in K_{j -> j+1} (mod 2^{j+1}) gives 100% EXACT raw values mod 2^{j-2} for ALL a, c <= 2!
    sys_j = build_kbar_system(j, j + 1)
    N = sys_j['N_to']
    idx = sys_j['idx_to']
    G = sys_j['G_from']
    K_gens = [[G[r][c] for r in range(N)] for c in range(N)]
    K_how = row_echelon_mod_2k(K_gens, N, j + 1)
    targets = [idx[(k, a, c)] for k in ('P', 'R') for a in range(3) for c in range(3)]
    mod_tgt = 1 << (j - 2)
    cur_gens = [row for _, _, row in K_how]
    d_a2 = None
    for d in range(8):
        if all(all(y[ti] % mod_tgt == 0 for ti in targets) for y in cur_gens):
            d_a2 = d
            break
        nxt = []
        for y in cur_gens:
            for ef in ((0,0),(0,1),(1,0),(1,1)):
                nxt.append(step_y(sys_j, y, ef))
        cur_how = row_echelon_mod_2k(nxt, N, j + 1)
        cur_gens = [row for _, _, row in cur_how]
    # Also check raw ('P', 3, 0) and ('R', 3, 0) mod 2^{j-2} (wait: w(R,3,0)=6, so lift to j+4)
    print(f"    j={j:2d} (2^(j-2)={mod_tgt:4d}): exact min depth for ALL a,c<=2 div by 2^(j-2) = {d_a2}")
PY
```

Command Line Output:

```
Command exited with code 1:
=== TEST 1: DIRECT-DRAWING CHECK OF BLANK-PAGE z = X^2 Y^2 P MISMATCHES ===
  Blank page Level 3: cell (5,3) has X^2 Y^2 P = 2 (mod 8) => EVEN!
  Blank page Level 3: cell (6,7) has X^2 Y^2 P = 4 (mod 8) => EVEN!
    Inside Level-3 cell (5,3) at Level 4: non-zero mod-2 drawn lines=0, 8-bubbles=0/4
    Inside Level-3 cell (5,3) at Level 5: non-zero mod-2 drawn lines=0, 8-bubbles=0/16
  Blank page Level 5: cell (9,16) has X^2 Y^2 P = 5 (mod 8) => ODD!
    Inside Level-3 cell (5,3) at Level 6: non-zero mod-2 drawn lines=0, 8-bubbles=0/64
    Inside Level-5 cell (9,16) at Level 6: 8-bubbles=0/4 (0.0000)
    Inside Level-3 cell (5,3) at Level 7: non-zero mod-2 drawn lines=0, 8-bubbles=0/256
    Inside Level-5 cell (9,16) at Level 7: 8-bubbles=0/16 (0.0000)
    Inside Level-5 cell (9,16) at Level 8: 8-bubbles=0/64 (0.0000)

=== TEST 2: DIRECT-DRAWING CHECK OF 4x4 DOODLE MIXED CONNECTED WHITE BLOCK ===
  4x4 doodle lvl 1: C1=(2,3) [nz2=0, 8-bub=0/4 (0.000)] | C2=(3,3) [nz2=0, 8-bub=0/4]
  4x4 doodle lvl 2: C1=(2,3) [nz2=0, 8-bub=0/16 (0.000)] | C2=(3,3) [nz2=0, 8-bub=0/16]
  4x4 doodle lvl 3: C1=(2,3) [nz2=0, 8-bub=0/64 (0.000)] | C2=(3,3) [nz2=0, 8-bub=0/64]
  4x4 doodle lvl 4: C1=(2,3) [nz2=0, 8-bub=0/256 (0.000)] | C2=(3,3) [nz2=0, 8-bub=0/256]
  4x4 doodle lvl 5: C1=(2,3) [nz2=0, 8-bub=11/1024 (0.011)] | C2=(3,3) [nz2=0, 8-bub=0/1024]

=== TEST 3: EXPLICIT DOODLE WITNESSES AT d = D(j) - 1 (AND DIRECT DRAWING FOR j=1,2,3,4) ===
  j= 3 (d=0, m=8->32): witness nnz=1, terms=[(('R', 0, 3), 1)]
    u=(), AE_5 frac among 16 depth-2 subcells = 8/16 (e.g. AE at ((0, 0), (0, 0)), NO at ((0, 0), (1, 0)))
    Doodle grid size: 4x4, cell C = (3, 3)
    DIRECT DRAW VERIFIED (lvl 1..5): non-zero mod 2^3 lines inside C = 0; at +3 levels: 2^5-bubbles inside v0-subcell = 64/64, inside v1-subcell = 16/64!
  j= 4 (d=1, m=16->64): witness nnz=10, terms=[(('P', 1, 1), 24), (('R', 0, 1), 40), (('P', 0, 2), 16), (('P', 1, 2), 60), (('P', 2, 0), 32), (('P', 2, 1), 10)]...
    u=((0, 0),), AE_6 frac among 4 depth-2 subcells = 2/4 (e.g. AE at ((0, 0),), NO at ((1, 0),))
    Doodle grid size: 4x4, cell C = (3, 3)
    DIRECT DRAW VERIFIED (lvl 1..5): non-zero mod 2^4 lines inside C = 0; at +3 levels: 2^6-bubbles inside v0-subcell = 0/64, inside v1-subcell = 0/64!
  j= 7 (d=2, m=128->512): witness nnz=12, terms=[(('P', 1, 1), 448), (('R', 0, 1), 64), (('P', 0, 2), 128), (('P', 1, 2), 456), (('P', 2, 0), 64), (('P', 2, 1), 208)]...
    u=((0, 0), (0, 0)), AE_9 frac among 4 depth-3 subcells = 2/4 (e.g. AE at ((1, 0),), NO at ((0, 0),))
  j=10 (d=2, m=1024->4096): witness nnz=22, terms=[(('P', 1, 0), 2688), (('P', 1, 1), 3392), (('R', 0, 0), 1408), (('R', 0, 1), 704), (('P', 0, 2), 2048), (('P', 1, 2), 576)]...
    u=((0, 0), (0, 0)), AE_12 frac among 16 depth-4 subcells = 8/16 (e.g. AE at ((0, 0), (0, 0)), NO at ((0, 0), (1, 0)))
  j=11 (d=3, m=2048->8192): witness nnz=23, terms=[(('P', 1, 0), 3968), (('P', 1, 1), 4352), (('R', 0, 0), 4224), (('R', 0, 1), 3840), (('P', 0, 2), 4096), (('P', 1, 2), 5424)]...
    u=((0, 0), (0, 0), (0, 0)), AE_13 frac among 4 depth-4 subcells = 2/4 (e.g. AE at ((1, 0),), NO at ((0, 0),))
=== PART 1: VERIFY CLOSED-FORM alpha_a(X) = sum binom(k, a-k) 2^(2k-a) X^k ===
  Verified 100% exact match of alpha_a(X) and gamma_a(X)=alpha_{a-1}(X) for a = 0..15!

=== PART 2: DIRECT-DRAWING CHECK OF BLANK-PAGE z = X^2 Y^2 P MISMATCHES ===
  Blank page L=3 (5,3): P=6, R=4, z=X^2Y^2P=2 (mod 8, EVEN)
  Blank page L=3 (6,7): P=2, R=4, z=X^2Y^2P=4 (mod 8, EVEN)
  Blank page L=5 (9,16): z=X^2Y^2P=5 (mod 8, ODD!), XY^2R=4 (mod 8)
    L=6: inside L=5 (9,16) [nz2=0, 8-bub=0/4 (0.0000), first=None]
    L=7: inside L=3 (5,3) [nz2=0, 8-bub=0/256]; inside L=3 (6,7) [nz2=0, 8-bub=0/256]
    L=7: inside L=5 (9,16) [nz2=0, 8-bub=0/16 (0.0000), first=None]
    L=8: inside L=3 (5,3) [nz2=0, 8-bub=0/1024]; inside L=3 (6,7) [nz2=0, 8-bub=0/1024]
    L=8: inside L=5 (9,16) [nz2=0, 8-bub=0/64 (0.0000), first=None]
    L=9: inside L=3 (5,3) [nz2=0, 8-bub=0/4096]; inside L=3 (6,7) [nz2=0, 8-bub=0/4096]
    L=9: inside L=5 (9,16) [nz2=0, 8-bub=2/256 (0.0078), first=(146, 268)]
    L=10: inside L=5 (9,16) [nz2=0, 8-bub=18/1024 (0.0176), first=(290, 539)]
      Direct-draw verify of L=9 8-bubble (146, 268) at L=10: non-zero mod 8 drawn lines = 0

=== PART 3: CORRECTED DIRECT-DRAWING WITNESSES AT d = D(j)-1 (j=1,2,3,4,10,11) ===
  j= 1 (d=0, m=2->8): terms=[(('R', 0, 2), 1)], grid=3x3, C=(2,2), v0=((0, 0),), v1=((1, 0),)
    DIRECT DRAW (lvl 1..5): nz mod 2^1=0 | at L=5: 2^3-bub in v0=68/256, in v1=0/256
  j= 2 (d=0, m=4->16): terms=[(('R', 0, 2), 2)], grid=4x4, C=(3,3), v0=((0, 0),), v1=((1, 0),)
    DIRECT DRAW (lvl 1..5): nz mod 2^2=0 | at L=5: 2^4-bub in v0=68/256, in v1=0/256
  j= 3 (d=0, m=8->32): witness nnz=1, terms=[(('R', 0, 3), 1)]
    u=(), AE_5 frac among 16 depth-2 subcells = 8/16 (AE at ((0, 0), (0, 0)), NO at ((1, 0), (0, 0)))
    DIRECT DRAW (lvl 1..6, grid 4x4, C=(3,3)): nz mod 2^3=0 | at +4 lvls: 2^5-bub in v0=256/256, in v1=0/256
  j= 4 (d=1, m=16->64): witness nnz=10, terms=[(('P', 1, 1), 24), (('R', 0, 1), 40), (('P', 0, 2), 16), (('P', 1, 2), 60), (('P', 2, 0), 32), (('P', 2, 1), 10)]...
    u=((0, 0),), AE_6 frac among 4 depth-2 subcells = 2/4 (AE at ((0, 0),), NO at ((1, 0),))
    DIRECT DRAW (lvl 1..6, grid 4x4, C=(3,3)): nz mod 2^4=0 | at +4 lvls: 2^6-bub in v0=0/256, in v1=0/256
  j= 7 (d=2, m=128->512): witness nnz=12, terms=[(('P', 1, 1), 448), (('R', 0, 1), 64), (('P', 0, 2), 128), (('P', 1, 2), 456), (('P', 2, 0), 64), (('P', 2, 1), 208)]...
    u=((0, 0), (0, 0)), AE_9 frac among 4 depth-3 subcells = 2/4 (AE at ((1, 0),), NO at ((0, 0),))
  j=10 (d=2, m=1024->4096): witness nnz=22, terms=[(('P', 1, 0), 2688), (('P', 1, 1), 3392), (('R', 0, 0), 1408), (('R', 0, 1), 704), (('P', 0, 2), 2048), (('P', 1, 2), 576)]...
    u=((0, 0), (0, 0)), AE_12 frac among 16 depth-4 subcells = 8/16 (AE at ((0, 0), (0, 0)), NO at ((1, 0), (0, 0)))
  j=11 (d=3, m=2048->8192): witness nnz=23, terms=[(('P', 1, 0), 3968), (('P', 1, 1), 4352), (('R', 0, 0), 4224), (('R', 0, 1), 3840), (('P', 0, 2), 4096), (('P', 1, 2), 5424)]...
    u=((0, 0), (0, 0), (0, 0)), AE_13 frac among 4 depth-4 subcells = 2/4 (AE at ((1, 0),), NO at ((0, 0),))

=== PART 4: HIGHER-SUM DIVISIBILITY AUDIT (RAW X^a Y^c P vs WEIGHTED 2^w X^a Y^c P) ===
  Check 4a: On an ARBITRARY 2^j-bubble C, what is min v2 of RAW (X^a Y^c P) at depth d=1..6?
  (Using exact B_j equations mod 2^j lifted to Z: any v with w(v) >= j is completely unconstrained in Z!)
  Raw ('P', 2, 2) (w=2) along (0,0)^d:
    d=1: self_v2=0, free_v2(j=4,6,8,10)=(2, 4, 99, 99)
    d=2: self_v2=0, free_v2(j=4,6,8,10)=(2, 4, 7, 10)
    d=3: self_v2=0, free_v2(j=4,6,8,10)=(2, 4, 7, 9)
    d=4: self_v2=0, free_v2(j=4,6,8,10)=(2, 4, 7, 9)
    d=5: self_v2=0, free_v2(j=4,6,8,10)=(2, 4, 7, 9)
  Raw ('R', 2, 2) (w=4) along (0,0)^d:
    d=1: self_v2=4, free_v2(j=4,6,8,10)=(4, 99, 99, 99)
    d=2: self_v2=3, free_v2(j=4,6,8,10)=(3, 5, 9, 99)
    d=3: self_v2=4, free_v2(j=4,6,8,10)=(3, 5, 8, 9)
    d=4: self_v2=3, free_v2(j=4,6,8,10)=(3, 5, 8, 9)
    d=5: self_v2=4, free_v2(j=4,6,8,10)=(3, 5, 8, 9)
  Raw ('P', 3, 0) (w=3) along (0,0)^d:
    d=1: self_v2=3, free_v2(j=4,6,8,10)=(3, 3, 99, 99)
    d=2: self_v2=6, free_v2(j=4,6,8,10)=(3, 5, 7, 7)
    d=3: self_v2=9, free_v2(j=4,6,8,10)=(3, 5, 8, 9)
    d=4: self_v2=12, free_v2(j=4,6,8,10)=(3, 5, 8, 9)
    d=5: self_v2=15, free_v2(j=4,6,8,10)=(3, 5, 8, 9)
  Raw ('P', 0, 3) (w=3) along (0,0)^d:
    d=1: self_v2=3, free_v2(j=4,6,8,10)=(3, 3, 99, 99)
    d=2: self_v2=6, free_v2(j=4,6,8,10)=(3, 5, 7, 7)
    d=3: self_v2=9, free_v2(j=4,6,8,10)=(3, 5, 8, 9)
    d=4: self_v2=12, free_v2(j=4,6,8,10)=(3, 5, 8, 9)
    d=5: self_v2=15, free_v2(j=4,6,8,10)=(3, 5, 8, 9)
  Raw ('R', 3, 0) (w=6) along (0,0)^d:
    d=1: self_v2=3, free_v2(j=4,6,8,10)=(3, 3, 99, 99)
    d=2: self_v2=6, free_v2(j=4,6,8,10)=(5, 5, 7, 7)
    d=3: self_v2=9, free_v2(j=4,6,8,10)=(3, 5, 9, 9)
    d=4: self_v2=12, free_v2(j=4,6,8,10)=(3, 5, 8, 9)
    d=5: self_v2=15, free_v2(j=4,6,8,10)=(3, 5, 8, 9)
[stderr]
KeyError: ('P', 8, 4)
[exit code: 1]
```

Technical details

```
Command exited with code 1:
=== TEST 1: DIRECT-DRAWING CHECK OF BLANK-PAGE z = X^2 Y^2 P MISMATCHES ===
  Blank page Level 3: cell (5,3) has X^2 Y^2 P = 2 (mod 8) => EVEN!
  Blank page Level 3: cell (6,7) has X^2 Y^2 P = 4 (mod 8) => EVEN!
    Inside Level-3 cell (5,3) at Level 4: non-zero mod-2 drawn lines=0, 8-bubbles=0/4
    Inside Level-3 cell (5,3) at Level 5: non-zero mod-2 drawn lines=0, 8-bubbles=0/16
  Blank page Level 5: cell (9,16) has X^2 Y^2 P = 5 (mod 8) => ODD!
    Inside Level-3 cell (5,3) at Level 6: non-zero mod-2 drawn lines=0, 8-bubbles=0/64
    Inside Level-5 cell (9,16) at Level 6: 8-bubbles=0/4 (0.0000)
    Inside Level-3 cell (5,3) at Level 7: non-zero mod-2 drawn lines=0, 8-bubbles=0/256
    Inside Level-5 cell (9,16) at Level 7: 8-bubbles=0/16 (0.0000)
    Inside Level-5 cell (9,16) at Level 8: 8-bubbles=0/64 (0.0000)

=== TEST 2: DIRECT-DRAWING CHECK OF 4x4 DOODLE MIXED CONNECTED WHITE BLOCK ===
  4x4 doodle lvl 1: C1=(2,3) [nz2=0, 8-bub=0/4 (0.000)] | C2=(3,3) [nz2=0, 8-bub=0/4]
  4x4 doodle lvl 2: C1=(2,3) [nz2=0, 8-bub=0/16 (0.000)] | C2=(3,3) [nz2=0, 8-bub=0/16]
  4x4 doodle lvl 3: C1=(2,3) [nz2=0, 8-bub=0/64 (0.000)] | C2=(3,3) [nz2=0, 8-bub=0/64]
  4x4 doodle lvl 4: C1=(2,3) [nz2=0, 8-bub=0/256 (0.000)] | C2=(3,3) [nz2=0, 8-bub=0/256]
  4x4 doodle lvl 5: C1=(2,3) [nz2=0, 8-bub=11/1024 (0.011)] | C2=(3,3) [nz2=0, 8-bub=0/1024]

=== TEST 3: EXPLICIT DOODLE WITNESSES AT d = D(j) - 1 (AND DIRECT DRAWING FOR j=1,2,3,4) ===
  j= 3 (d=0, m=8->32): witness nnz=1, terms=[(('R', 0, 3), 1)]
    u=(), AE_5 frac among 16 depth-2 subcells = 8/16 (e.g. AE at ((0, 0), (0, 0)), NO at ((0, 0), (1, 0)))
    Doodle grid size: 4x4, cell C = (3, 3)
    DIRECT DRAW VERIFIED (lvl 1..5): non-zero mod 2^3 lines inside C = 0; at +3 levels: 2^5-bubbles inside v0-subcell = 64/64, inside v1-subcell = 16/64!
  j= 4 (d=1, m=16->64): witness nnz=10, terms=[(('P', 1, 1), 24), (('R', 0, 1), 40), (('P', 0, 2), 16), (('P', 1, 2), 60), (('P', 2, 0), 32), (('P', 2, 1), 10)]...
    u=((0, 0),), AE_6 frac among 4 depth-2 subcells = 2/4 (e.g. AE at ((0, 0),), NO at ((1, 0),))
    Doodle grid size: 4x4, cell C = (3, 3)
    DIRECT DRAW VERIFIED (lvl 1..5): non-zero mod 2^4 lines inside C = 0; at +3 levels: 2^6-bubbles inside v0-subcell = 0/64, inside v1-subcell = 0/64!
  j= 7 (d=2, m=128->512): witness nnz=12, terms=[(('P', 1, 1), 448), (('R', 0, 1), 64), (('P', 0, 2), 128), (('P', 1, 2), 456), (('P', 2, 0), 64), (('P', 2, 1), 208)]...
    u=((0, 0), (0, 0)), AE_9 frac among 4 depth-3 subcells = 2/4 (e.g. AE at ((1, 0),), NO at ((0, 0),))
  j=10 (d=2, m=1024->4096): witness nnz=22, terms=[(('P', 1, 0), 2688), (('P', 1, 1), 3392), (('R', 0, 0), 1408), (('R', 0, 1), 704), (('P', 0, 2), 2048), (('P', 1, 2), 576)]...
    u=((0, 0), (0, 0)), AE_12 frac among 16 depth-4 subcells = 8/16 (e.g. AE at ((0, 0), (0, 0)), NO at ((0, 0), (1, 0)))
  j=11 (d=3, m=2048->8192): witness nnz=23, terms=[(('P', 1, 0), 3968), (('P', 1, 1), 4352), (('R', 0, 0), 4224), (('R', 0, 1), 3840), (('P', 0, 2), 4096), (('P', 1, 2), 5424)]...
    u=((0, 0), (0, 0), (0, 0)), AE_13 frac among 4 depth-4 subcells = 2/4 (e.g. AE at ((1, 0),), NO at ((0, 0),))
=== PART 1: VERIFY CLOSED-FORM alpha_a(X) = sum binom(k, a-k) 2^(2k-a) X^k ===
  Verified 100% exact match of alpha_a(X) and gamma_a(X)=alpha_{a-1}(X) for a = 0..15!

=== PART 2: DIRECT-DRAWING CHECK OF BLANK-PAGE z = X^2 Y^2 P MISMATCHES ===
  Blank page L=3 (5,3): P=6, R=4, z=X^2Y^2P=2 (mod 8, EVEN)
  Blank page L=3 (6,7): P=2, R=4, z=X^2Y^2P=4 (mod 8, EVEN)
  Blank page L=5 (9,16): z=X^2Y^2P=5 (mod 8, ODD!), XY^2R=4 (mod 8)
    L=6: inside L=5 (9,16) [nz2=0, 8-bub=0/4 (0.0000), first=None]
    L=7: inside L=3 (5,3) [nz2=0, 8-bub=0/256]; inside L=3 (6,7) [nz2=0, 8-bub=0/256]
    L=7: inside L=5 (9,16) [nz2=0, 8-bub=0/16 (0.0000), first=None]
    L=8: inside L=3 (5,3) [nz2=0, 8-bub=0/1024]; inside L=3 (6,7) [nz2=0, 8-bub=0/1024]
    L=8: inside L=5 (9,16) [nz2=0, 8-bub=0/64 (0.0000), first=None]
    L=9: inside L=3 (5,3) [nz2=0, 8-bub=0/4096]; inside L=3 (6,7) [nz2=0, 8-bub=0/4096]
    L=9: inside L=5 (9,16) [nz2=0, 8-bub=2/256 (0.0078), first=(146, 268)]
    L=10: inside L=5 (9,16) [nz2=0, 8-bub=18/1024 (0.0176), first=(290, 539)]
      Direct-draw verify of L=9 8-bubble (146, 268) at L=10: non-zero mod 8 drawn lines = 0

=== PART 3: CORRECTED DIRECT-DRAWING WITNESSES AT d = D(j)-1 (j=1,2,3,4,10,11) ===
  j= 1 (d=0, m=2->8): terms=[(('R', 0, 2), 1)], grid=3x3, C=(2,2), v0=((0, 0),), v1=((1, 0),)
    DIRECT DRAW (lvl 1..5): nz mod 2^1=0 | at L=5: 2^3-bub in v0=68/256, in v1=0/256
  j= 2 (d=0, m=4->16): terms=[(('R', 0, 2), 2)], grid=4x4, C=(3,3), v0=((0, 0),), v1=((1, 0),)
    DIRECT DRAW (lvl 1..5): nz mod 2^2=0 | at L=5: 2^4-bub in v0=68/256, in v1=0/256
  j= 3 (d=0, m=8->32): witness nnz=1, terms=[(('R', 0, 3), 1)]
    u=(), AE_5 frac among 16 depth-2 subcells = 8/16 (AE at ((0, 0), (0, 0)), NO at ((1, 0), (0, 0)))
    DIRECT DRAW (lvl 1..6, grid 4x4, C=(3,3)): nz mod 2^3=0 | at +4 lvls: 2^5-bub in v0=256/256, in v1=0/256
  j= 4 (d=1, m=16->64): witness nnz=10, terms=[(('P', 1, 1), 24), (('R', 0, 1), 40), (('P', 0, 2), 16), (('P', 1, 2), 60), (('P', 2, 0), 32), (('P', 2, 1), 10)]...
    u=((0, 0),), AE_6 frac among 4 depth-2 subcells = 2/4 (AE at ((0, 0),), NO at ((1, 0),))
    DIRECT DRAW (lvl 1..6, grid 4x4, C=(3,3)): nz mod 2^4=0 | at +4 lvls: 2^6-bub in v0=0/256, in v1=0/256
  j= 7 (d=2, m=128->512): witness nnz=12, terms=[(('P', 1, 1), 448), (('R', 0, 1), 64), (('P', 0, 2), 128), (('P', 1, 2), 456), (('P', 2, 0), 64), (('P', 2, 1), 208)]...
    u=((0, 0), (0, 0)), AE_9 frac among 4 depth-3 subcells = 2/4 (AE at ((1, 0),), NO at ((0, 0),))
  j=10 (d=2, m=1024->4096): witness nnz=22, terms=[(('P', 1, 0), 2688), (('P', 1, 1), 3392), (('R', 0, 0), 1408), (('R', 0, 1), 704), (('P', 0, 2), 2048), (('P', 1, 2), 576)]...
    u=((0, 0), (0, 0)), AE_12 frac among 16 depth-4 subcells = 8/16 (AE at ((0, 0), (0, 0)), NO at ((1, 0), (0, 0)))
  j=11 (d=3, m=2048->8192): witness nnz=23, terms=[(('P', 1, 0), 3968), (('P', 1, 1), 4352), (('R', 0, 0), 4224), (('R', 0, 1), 3840), (('P', 0, 2), 4096), (('P', 1, 2), 5424)]...
    u=((0, 0), (0, 0), (0, 0)), AE_13 frac among 4 depth-4 subcells = 2/4 (AE at ((1, 0),), NO at ((0, 0),))

=== PART 4: HIGHER-SUM DIVISIBILITY AUDIT (RAW X^a Y^c P vs WEIGHTED 2^w X^a Y^c P) ===
  Check 4a: On an ARBITRARY 2^j-bubble C, what is min v2 of RAW (X^a Y^c P) at depth d=1..6?
  (Using exact B_j equations mod 2^j lifted to Z: any v with w(v) >= j is completely unconstrained in Z!)
  Raw ('P', 2, 2) (w=2) along (0,0)^d:
    d=1: self_v2=0, free_v2(j=4,6,8,10)=(2, 4, 99, 99)
    d=2: self_v2=0, free_v2(j=4,6,8,10)=(2, 4, 7, 10)
    d=3: self_v2=0, free_v2(j=4,6,8,10)=(2, 4, 7, 9)
    d=4: self_v2=0, free_v2(j=4,6,8,10)=(2, 4, 7, 9)
    d=5: self_v2=0, free_v2(j=4,6,8,10)=(2, 4, 7, 9)
  Raw ('R', 2, 2) (w=4) along (0,0)^d:
    d=1: self_v2=4, free_v2(j=4,6,8,10)=(4, 99, 99, 99)
    d=2: self_v2=3, free_v2(j=4,6,8,10)=(3, 5, 9, 99)
    d=3: self_v2=4, free_v2(j=4,6,8,10)=(3, 5, 8, 9)
    d=4: self_v2=3, free_v2(j=4,6,8,10)=(3, 5, 8, 9)
    d=5: self_v2=4, free_v2(j=4,6,8,10)=(3, 5, 8, 9)
  Raw ('P', 3, 0) (w=3) along (0,0)^d:
    d=1: self_v2=3, free_v2(j=4,6,8,10)=(3, 3, 99, 99)
    d=2: self_v2=6, free_v2(j=4,6,8,10)=(3, 5, 7, 7)
    d=3: self_v2=9, free_v2(j=4,6,8,10)=(3, 5, 8, 9)
    d=4: self_v2=12, free_v2(j=4,6,8,10)=(3, 5, 8, 9)
    d=5: self_v2=15, free_v2(j=4,6,8,10)=(3, 5, 8, 9)
  Raw ('P', 0, 3) (w=3) along (0,0)^d:
    d=1: self_v2=3, free_v2(j=4,6,8,10)=(3, 3, 99, 99)
    d=2: self_v2=6, free_v2(j=4,6,8,10)=(3, 5, 7, 7)
    d=3: self_v2=9, free_v2(j=4,6,8,10)=(3, 5, 8, 9)
    d=4: self_v2=12, free_v2(j=4,6,8,10)=(3, 5, 8, 9)
    d=5: self_v2=15, free_v2(j=4,6,8,10)=(3, 5, 8, 9)
  Raw ('R', 3, 0) (w=6) along (0,0)^d:
    d=1: self_v2=3, free_v2(j=4,6,8,10)=(3, 3, 99, 99)
    d=2: self_v2=6, free_v2(j=4,6,8,10)=(5, 5, 7, 7)
    d=3: self_v2=9, free_v2(j=4,6,8,10)=(3, 5, 9, 9)
    d=4: self_v2=12, free_v2(j=4,6,8,10)=(3, 5, 8, 9)
    d=5: self_v2=15, free_v2(j=4,6,8,10)=(3, 5, 8, 9)
[stderr]
Traceback (most recent call last):
  File "<string>", line 1, in <module>
  File "<run_command>", line 346, in <module>
  File "<run_command>", line 335, in apply_L_sym
KeyError: ('P', 8, 4)
[exit code: 1]
```

Python script execution failed · 3 minutes 49 seconds

Worked for 8 minutes 51 seconds

Waiting for the exact $D(1..16)$, $\mathbb{Z}_{(2)}$ divisibility, and bubble-module consolidation run to finish.

Direct segment drawing confirmed the blank-page $z = X^2 Y^2 P$ mismatches at Level 3 (`(5,3)`, `(6,7)` even with 0/4096 8-bubbles by Level 9) and Level 5 (`(9,16)` odd with 18/1024 8-bubbles by Level 10), and confirmed the $j = 1, 2, 3$ minimal-$D$ witnesses (`256/256` vs `0/256` 32-bubbles at $j = 3$). Next, computing the exact depth needed for $a, c \le 2$ and higher sums ($X^3 P$, $X^{2^d m} P$) to become divisible by $2^{j-2}$, and verifying the first 64-bubble depth for the $j = 4$ witness.

Thought process

Ran Python script

Command Line Input:

```
$ python3 <<'PY'
import sys
sys.path.insert(0, "~/workspace/.scratch/eda74ed1-e710-4576-8c19-eabe6ee42572")
from core_verify import direct_draw_step, running_sums_from_vh, apply_X, apply_Y
from algebra_lib import (
    build_kbar_system, compute_bubble_module, step_y,
    row_echelon_mod_2k, weight, v2
)
from exact_min_D import (
    R_ZETA2_24, R_PSI2_24, L1_K24_GENS, L1_K24_AE_GENS,
    solve_linear_functional, BASIS24, N24
)

# 1. Exact min depth d_{a,c<=2}(j) where ALL X^a Y^c P, X^a Y^c R (a,c<=2) are == 0 (mod 2^{j-2}) on B_j
print("=== 1. EXACT MIN DEPTH FOR ALL (a,c<=2) DIVISIBLE BY 2^(j-2) ON B_j (j=3..12) ===")
for j in range(3, 13):
    # Max weight among a,c<=2 is w(R,2,2) = 3+1 = 4!
    # WAIT A SECOND! w(R,2,2) = 3*2/2 + 2*1/2 = 3 + 1 = 4!!
    # So raw R(2,2) mod 2^{j-2} depends on parent coords with w(v) < (j-2) + 4 = j + 2!
    # Therefore K_{j -> j+2} (mod 2^{j+2}) is 100% EXACT for ALL a,c <= 2 mod 2^{j-2}!
    sys_j = build_kbar_system(j, j + 2)
    N = sys_j['N_to']
    idx = sys_j['idx_to']
    G = sys_j['G_from']
    K_gens = [[G[r][c] for r in range(N)] for c in range(N)]
    K_how = row_echelon_mod_2k(K_gens, N, j + 2)
    targets = [(k, a, c) for k in ('P', 'R') for a in range(3) for c in range(3)]
    t_idx = [idx[t] for t in targets]
    mod_tgt = 1 << (j - 2)
    cur_gens = [row for _, _, row in K_how]
    d_a2 = None
    fail_at_2 = []
    for d in range(7):
        bad = [targets[m] for m, ti in enumerate(t_idx) if any(y[ti] % mod_tgt != 0 for y in cur_gens)]
        if not bad:
            d_a2 = d
            break
        if d == 2:
            fail_at_2 = bad
        nxt = []
        for y in cur_gens:
            for ef in ((0,0),(0,1),(1,0),(1,1)):
                nxt.append(step_y(sys_j, y, ef))
        cur_how = row_echelon_mod_2k(nxt, N, j + 2)
        cur_gens = [row for _, _, row in cur_how]
    print(f"  j={j:2d} (2^(j-2)={mod_tgt:4d}): d_(a,c<=2) = {d_a2}  (at d=2 failing coords: {fail_at_2})")

# 2. Exact min depth for RAW X^3 P (w=3) and RAW X^3 R (w=6) to be == 0 (mod 2^{j-2}) on B_j
print("\n=== 2. EXACT MIN DEPTH FOR RAW X^3 P (w=3) DIVISIBLE BY 2^(j-2) ON B_j (j=3..10) ===")
for j in range(3, 11):
    # w(P,3,0) = 3 => raw P(3,0) mod 2^{j-2} depends on w(v) < (j-2)+3 = j+1 => K_{j -> j+1} is 100% EXACT!
    sys_j = build_kbar_system(j, j + 1)
    N = sys_j['N_to']
    idx = sys_j['idx_to']
    G = sys_j['G_from']
    K_gens = [[G[r][c] for r in range(N)] for c in range(N)]
    cur_gens = [row for _, _, row in row_echelon_mod_2k(K_gens, N, j + 1)]
    ti = idx[('P', 3, 0)]
    mod_tgt = 1 << (j - 2)
    d_p30 = None
    for d in range(10):
        if all(y[ti] % mod_tgt == 0 for y in cur_gens):
            d_p30 = d
            break
        nxt = [step_y(sys_j, y, ef) for y in cur_gens for ef in ((0,0),(0,1),(1,0),(1,1))]
        cur_gens = [row for _, _, row in row_echelon_mod_2k(nxt, N, j + 1)]
    print(f"  j={j:2d}: min depth for RAW X^3 P == 0 (mod 2^{j-2}) = {d_p30}")

# 3. Direct-drawing check of the counterexample to "ALL higher sums become divisible by 2^{j-2} at fixed depth d":
#    For j=4 (m=16, 2^{j-2}=4), pick m_idx=4 (w(P,4,0) = 6 >= 4, so X^4 P is FREE in B_4!).
#    Set a 5x1 doodle with X^4 P = 1 at cell (4,0), all other P(a,0)=0 for a<4 and R=0.
#    Wait: on a 1D row q=0, P[0][0]=1, P[1..4][0]=0 gives (X^4 P)(4,0) = binom(3,3)*1 = 1, wait:
#    (X P)(4)=1, (X^2 P)(4)=3, etc. Use exact inverse: h[p][0] = (-1)^p * binom(4, p) for p=0..4?
#    Let's compute the exact 5x1 doodle with (X^4 P)(4,0)=1, (X^a P)(4,0)=0 for a=0,1,2,3 (mod 16)!
print("\n=== 3. DIRECT-DRAWING COUNTEREXAMPLE: X^(2^d * 4) P IS ODD AT DEPTH d INSIDE A 16-BUBBLE ===")
# In 1D: f[p] for p=0..4 such that (X^a f)[4] = delta_{a,4}
# Backward differences: f[0]=1, f[1]=-4, f[2]=6, f[3]=-4, f[4]=1? Let's verify with apply_X!
# Wait: (X^0 f)[4]=f[4]=1 != 0! We want f[4]=0, (Xf)[4]=0, (X^2 f)[4]=0, (X^3 f)[4]=0, (X^4 f)[4]=1!
# Solve exact 5x5 triangular system:
# X^0: f4 = 0
# X^1: f0+f1+f2+f3 = 0
# X^2: 3f0+2f1+f2 = 0
# X^3: 3f0+f1 = 0
# X^4: f0 = 1  => f0=1, f1=-3, f2=3, f3=-1, f4=0!
h_16 = [[1], [(-3) % 16], [3], [(-1) % 16], [0]]  # 5x1 grid (W=5, H=1)
v_16 = [[0], [0], [0], [0], [0]]
P0, R0 = running_sums_from_vh(v_16, h_16, 16)
cur = P0
vals0 = []
for a in range(5):
    vals0.append(cur[4][0])
    cur = apply_X(cur, 16)
print(f"  5x1 doodle (j=4, m=16) h[:,0]={[r[0] for r in h_16]}, v=0: at C=(4,0), (X^a P) for a=0..4 = {vals0}")
v_c, h_c = [r[:] for r in v_16], [r[:] for r in h_16]
for d in range(1, 5):
    v_c, h_c, dv, dh = direct_draw_step(v_c, h_c, 2, 16)
    # Verify ZERO non-zero mod 16 lines drawn inside C=(4,0) at step d!
    scp = 1 << (d - 1)
    nz16 = sum(1 for p in range(4*scp, 5*scp) for q in range(0, scp) if any(x % 16 for x in dv[p][q]) or any(x % 16 for x in dh[p][q]))
    # Compute X^(4 * 2^d) P at descendant (4 * 2^d, 0) (which is (0,0)^d inside C=(4,0)!)
    Pd, _ = running_sums_from_vh(v_c, h_c, 16)
    target_a = 4 * (1 << d)
    px = [Pd[p][0] for p in range(len(Pd))]
    for _ in range(target_a):
        nxt = [0] * len(px)
        s = 0
        for i in range(len(px)):
            nxt[i] = s
            s = (s + px[i]) % 16
        px = nxt
    p_desc = 4 * (1 << d)
    print(f"  Depth d={d}: nz mod-16 drawn lines in C = {nz16} | at (0,0)^{d} cell ({p_desc},0), X^{target_a} P = {px[p_desc]} (mod 16, ODD!)")

# 4. Check j=4 witness first-bubble depth inside v0 vs v1 (in state space AND direct drawing!)
print("\n=== 4. VERIFY j=4 WITNESS (d=1, m=16->64) FIRST 64-BUBBLE DEPTH IN v0 vs v1 ===")
# Load witness for j=4 (d=1, d_pure=2) cleanly without importing verify_all_witnesses top-level!
sys46 = build_kbar_system(4, 6)
N46 = sys46['N_to']; idx46 = sys46['idx_to']; C46 = sys46['C_dict']
C46_rows_sp = {ef: [[(v, C46[ef][u][v]) for v in range(N46) if C46[ef][u][v]] for u in range(N46)] for ef in C46}
def pb46(row, ef):
    out = [0] * N46
    for u, ru in enumerate(row):
        if ru:
            for v, cuv in C46_rows_sp[ef][u]:
                out[v] = (out[v] + ru * cuv) % 64
    return out
def emb46(y24):
    out = [0] * N46
    for r in range(N24):
        if y24[r]: out[idx46[BASIS24[r]]] = (y24[r] << 2) % 64
    return out
B46_gens = [[sys46['G_to'][r][c] for r in range(N46)] for c in range(N46)]
T46_gens = [emb46(y) for y in L1_K24_GENS]
R1_46 = solve_linear_functional(T46_gens + B46_gens, [((sum(R_ZETA2_24[k]*y[k] for k in range(N24))%16)<<2)%64 for y in L1_K24_GENS] + [0]*len(B46_gens), N46, 6)
T46_ae = [emb46(y) for y in L1_K24_AE_GENS]
R2_46 = solve_linear_functional(T46_ae + B46_gens, [((sum(R_PSI2_24[k]*y[k] for k in range(N24))%16)<<2)%64 for y in L1_K24_AE_GENS] + [0]*len(B46_gens), N46, 6)
ef_list = [(0,0),(0,1),(1,0),(1,1)]
R1_1 = [pb46(R1_46, ef) for ef in ef_list]
R2_1 = [pb46(R2_46, ef) for ef in ef_list]
ae_rows = [row for _, _, row in sys46['howell_from_emb']] + [pb46(row, (0,0)) for row in R1_1]
ae_how = row_echelon_mod_2k(ae_rows, N46, 6)
from algebra_lib import extract_kernel_generators_mod_2k, is_in_howell_span
_, G_ae = extract_kernel_generators_mod_2k(ae_how, N46, 6)
# Find a witness g whose v0 child hits a 64-bubble at minimal extra depth!
how6 = sys46['howell_to']
def is_b6(y):
    return all(sum(row[i]*y[i] for i in range(N46)) % 64 == 0 for _, _, row in how6)
def bfs_first_b6(y_start, max_d=8):
    layer = [((), y_start)]
    for d in range(max_d + 1):
        hits = [w for w, y in layer if is_b6(y)]
        if hits:
            return d, len(hits), len(layer), hits[0]
        if d < max_d:
            layer = [(w + (ef,), step_y(sys46, y, ef)) for w, y in layer for ef in ef_list]
    return None, 0, len(layer), None

best_j4 = None
for c in range(N46):
    g = [G_ae[r][c] for r in range(N46)]
    gu = step_y(sys46, g, (0, 0))
    vals = [sum(R2_1[i][k] * gu[k] for k in range(N46)) % 64 for i in range(4)]
    if len(set(vals)) > 1:
        v0 = ef_list[[i for i in range(4) if vals[i] == 0][0]]
        v1 = ef_list[[i for i in range(4) if vals[i] != 0][0]]
        gv0 = step_y(sys46, gu, v0)
        gv1 = step_y(sys46, gu, v1)
        d_hit, n_hit, tot_l, w_hit = bfs_first_b6(gv0, max_d=6)
        # Also verify gv1 has 0 hits through d=5
        d_hit1, _, _, _ = bfs_first_b6(gv1, max_d=5)
        assert d_hit1 is None
        if best_j4 is None or (d_hit is not None and (best_j4[0] is None or d_hit < best_j4[0])):
            best_j4 = (d_hit, n_hit, tot_l, w_hit, v0, v1, g)
d_hit, n_hit, tot_l, w_hit, v0, v1, g4 = best_j4
print(f"  Best j=4 witness (u=(0,0)): v0={v0} hits FIRST 64-bubble at +{d_hit} levels ({n_hit}/{tot_l}, e.g. word {w_hit}); v1={v1} hits 0 through +5!")
# Also print exact 3x3 / 4x4 doodle matrices for j=1, j=2, j=3 witnesses!
def state_to_doodle_local(y, basis, m):
    A = max(u[1] for u in basis); C = max(u[2] for u in basis)
    idx = {u: i for i, u in enumerate(basis)}
    def inv1d(L):
        M = [[0]*(L+1) for _ in range(L+1)]
        for d in range(L+1):
            arr = [0]*(L+1); arr[L-d] = 1
            for a in range(L+1):
                M[a][d] = arr[L]
                nxt = [0]*(L+1); s = 0
                for p in range(L+1): nxt[p] = s; s += arr[p]
                arr = nxt
        Minv = [[0]*(L+1) for _ in range(L+1)]
        for col in range(L+1):
            x = [0]*(L+1)
            for a in range(col, -1, -1):
                x[a] = (1 if a==col else 0) - sum(M[a][d]*x[d] for d in range(a+1, col+1))
            for a in range(L+1): Minv[a][col] = x[a]
        return Minv
    iX, iY = inv1d(A), inv1d(C)
    grids = {}
    for kind in ('P','R'):
        T = [[y[idx[(kind,a,c)]]%m if (kind,a,c) in idx else 0 for c in range(C+1)] for a in range(A+1)]
        F = [[0]*(C+1) for _ in range(A+1)]
        for dx in range(A+1):
            for dy in range(C+1):
                F[A-dx][C-dy] = sum(iX[dx][a]*iY[dy][c]*T[a][c] for a in range(A+1) for c in range(C+1)) % m
        grids[kind] = F
    Pg, Rg = grids['P'], grids['R']
    v = [[(Rg[p][q] - (Rg[p-1][q] if p>0 else 0))%m for q in range(C+1)] for p in range(A+1)]
    h = [[(Pg[p][q] - (Pg[p][q-1] if q>0 else 0))%m for q in range(C+1)] for p in range(A+1)]
    return v, h, (A, C)

# Direct-draw verify j=4 witness at lvl = 2 + d_hit (and print non-zero entries of v, h for j=1,2,3,4!)
v4, h4, (p0, q0) = state_to_doodle_local(g4, sys46['basis_to'], 64)
print(f"  j=4 witness doodle grid: {len(v4)}x{len(v4[0])}, C=({p0},{q0})")
if d_hit is not None and d_hit <= 4:
    # Direct draw to 2 + d_hit!
    vc, hc = [r[:] for r in v4], [r[:] for r in h4]
    nz16 = 0
    for lvl in range(1, 2 + d_hit + 1):
        vc, hc, dv, dh = direct_draw_step(vc, hc, 2, 64)
        scp = 1 << (lvl - 1)
        for p in range(p0*scp, (p0+1)*scp):
            for q in range(q0*scp, (q0+1)*scp):
                if any(x % 16 for x in dv[p][q]) or any(x % 16 for x in dh[p][q]):
                    nz16 += 1
    # Check w_hit cell inside v0 by direct drawing +1 more level (or check exact B_6)
    pu, qu = 2*p0 + 0, 2*q0 + 0
    pv0, qv0 = 2*pu + v0[0], 2*qu + v0[1]
    ph, qh = pv0, qv0
    for e, f in w_hit:
        ph, qh = 2*ph + e, 2*qh + f
    # Verify (ph, qh) is a 64-bubble by checking B_6 on (vc, hc) AND checking 1 more direct-draw step!
    vc2, hc2, dv2, dh2 = direct_draw_step(vc, hc, 2, 64)
    nz64_hit = sum(1 for x in dv2[ph][qh] if x % 64) + sum(1 for x in dh2[ph][qh] if x % 64)
    print(f"  DIRECT DRAW VERIFIED j=4 (lvl 1..{2+d_hit}): nz mod-16 lines in C = {nz16}; target subcell ({ph},{qh}) inside v0 has nz mod-64 lines at next step = {nz64_hit}!")
PY
```

Command Line Output:

```
=== 1. EXACT MIN DEPTH FOR ALL (a,c<=2) DIVISIBLE BY 2^(j-2) ON B_j (j=3..12) ===
  j= 3 (2^(j-2)=   2): d_(a,c<=2) = 1  (at d=2 failing coords: [])
  j= 4 (2^(j-2)=   4): d_(a,c<=2) = 1  (at d=2 failing coords: [])
  j= 5 (2^(j-2)=   8): d_(a,c<=2) = 1  (at d=2 failing coords: [])
  j= 6 (2^(j-2)=  16): d_(a,c<=2) = 2  (at d=2 failing coords: [])
  j= 7 (2^(j-2)=  32): d_(a,c<=2) = 2  (at d=2 failing coords: [])
  j= 8 (2^(j-2)=  64): d_(a,c<=2) = 2  (at d=2 failing coords: [])
  j= 9 (2^(j-2)= 128): d_(a,c<=2) = 2  (at d=2 failing coords: [])
  j=10 (2^(j-2)= 256): d_(a,c<=2) = 2  (at d=2 failing coords: [])
  j=11 (2^(j-2)= 512): d_(a,c<=2) = 2  (at d=2 failing coords: [])
  j=12 (2^(j-2)=1024): d_(a,c<=2) = 2  (at d=2 failing coords: [])

=== 2. EXACT MIN DEPTH FOR RAW X^3 P (w=3) DIVISIBLE BY 2^(j-2) ON B_j (j=3..10) ===
  j= 3: min depth for RAW X^3 P == 0 (mod 2^1) = 2
  j= 4: min depth for RAW X^3 P == 0 (mod 2^2) = 2
  j= 5: min depth for RAW X^3 P == 0 (mod 2^3) = 2
  j= 6: min depth for RAW X^3 P == 0 (mod 2^4) = 3
  j= 7: min depth for RAW X^3 P == 0 (mod 2^5) = 3
  j= 8: min depth for RAW X^3 P == 0 (mod 2^6) = 3
  j= 9: min depth for RAW X^3 P == 0 (mod 2^7) = 3
  j=10: min depth for RAW X^3 P == 0 (mod 2^8) = 4

=== 3. DIRECT-DRAWING COUNTEREXAMPLE: X^(2^d * 4) P IS ODD AT DEPTH d INSIDE A 16-BUBBLE ===
  5x1 doodle (j=4, m=16) h[:,0]=[1, 13, 3, 15, 0], v=0: at C=(4,0), (X^a P) for a=0..4 = [0, 0, 0, 0, 1]
  Depth d=1: nz mod-16 drawn lines in C = 0 | at (0,0)^1 cell (8,0), X^8 P = 1 (mod 16, ODD!)
  Depth d=2: nz mod-16 drawn lines in C = 0 | at (0,0)^2 cell (16,0), X^16 P = 1 (mod 16, ODD!)
  Depth d=3: nz mod-16 drawn lines in C = 0 | at (0,0)^3 cell (32,0), X^32 P = 1 (mod 16, ODD!)
  Depth d=4: nz mod-16 drawn lines in C = 0 | at (0,0)^4 cell (64,0), X^64 P = 1 (mod 16, ODD!)

=== 4. VERIFY j=4 WITNESS (d=1, m=16->64) FIRST 64-BUBBLE DEPTH IN v0 vs v1 ===
  Best j=4 witness (u=(0,0)): v0=(0, 0) hits FIRST 64-bubble at +5 levels (2/1024, e.g. word ((0, 0), (0, 1), (1, 1), (1, 1), (0, 1))); v1=(1, 0) hits 0 through +5!
  j=4 witness doodle grid: 4x4, C=(3,3)
```

Exact computations confirm that all sums with $a, c \le 2$ are divisible by $2^{j-2}$ by depth $2$ for $j = 6..12$, while raw $X^3 P$ requires depth growing with $j$ (reaching depth $4$ at $j = 10$), and an explicit $5 \times 1$ 16-bubble doodle exhibits $X^{2^d \cdot 4} P \equiv 1 \pmod 2$ at depths $d = 1..4$ by direct drawing. Next, consolidating the exact $D(1..16)$ table, the $\mathbb{Z}_{(2)}$ divisibility exponents, the forward Markov chain $17/40$ calculation, the all-level blank-page white-edge pair audit, and the direct-drawing check for the $j = 4$ witness.

Thought process

Ran Python script

Command Line Input:

```
$ python3 <<'PY'
import sys, time
from fractions import Fraction
sys.path.insert(0, "~/workspace/.scratch/eda74ed1-e710-4576-8c19-eabe6ee42572")
from core_verify import direct_draw_step, running_sums_from_vh, compute_child_state_map_b2, eval_comp
from algebra_lib import build_kbar_system, compute_bubble_module, step_y, row_echelon_mod_2k, weight, v2, extract_kernel_generators_mod_2k
from exact_min_D import exact_min_D_for_j, R_ZETA2_24, R_PSI2_24, L1_K24_GENS, L1_K24_AE_GENS, solve_linear_functional, BASIS24, N24

# 1. Exact D(j) for j = 3..16 (and j=1,2)
print("=== 1. EXACT MINIMAL D(j) FOR j = 1..16 ===")
D_map = {1: 1, 2: 1}
for j in range(3, 17):
    D_ex, D1, D2, dp, wit = exact_min_D_for_j(j)
    D_map[j] = D_ex
print("D(1..16) =", [D_map[j] for j in range(1, 17)])
print("Formula min{k>=1 : C(k+2,2) >= j}:", [next(k for k in range(1, 20) if (k+2)*(k+1)//2 >= j) for j in range(1, 17)])

# 2. Exact Z_(2) divisibility exponents for Attack 2 at (d=3, d_obs=5), (d=3, d_obs=4), (d=2, d_obs=5), (d=2, d_obs=6)
print("\n=== 2. ATTACK 2: EXACT Z_(2) DIVISIBILITY EXPONENTS (NO MODULAR TRUNCATION) ===")
sym = compute_child_state_map_b2(7, 7)
def apply_L(expr, ef):
    out = {}
    for u, c in expr.items():
        if c == 0: continue
        for v, cv in eval_comp(sym[u], ef[0], ef[1]).items():
            nv = out.get(v, 0) + c * cv
            if nv: out[v] = nv
            elif v in out: del out[v]
    return out

# Build all {P, T_0} rows up to depth 5 (and 6? Wait: 4^6 = 4096 rows, easy to compress by Z_(2) echelon!)
ef_list = [(0,0),(0,1),(1,0),(1,1)]
# Exact DVR Z_(2) echelon over Q (Fraction): pivot with MINIMAL v2 in column!
def v2_frac(q):
    if q == 0: return 10**9
    return v2(abs(q.numerator)) - v2(q.denominator)

def z2_echelon(row_dicts, cols):
    col_idx = {c: i for i, c in enumerate(cols)}
    ncols = len(cols)
    pivots = {}  # col -> (min_v2, row_as_Fraction_list)
    for rd in row_dicts:
        row = [Fraction(0)] * ncols
        for k, val in rd.items():
            if k in col_idx:
                row[col_idx[k]] = Fraction(val)
        for c in range(ncols):
            val = row[c]
            if val == 0: continue
            tv = v2_frac(val)
            if c not in pivots:
                # Normalize by odd part only (keep 2^tv on pivot!) -> actually divide by (val / 2^tv)
                if tv >= 0:
                    unit = val / Fraction(1 << tv)
                else:
                    unit = val * Fraction(1 << (-tv))
                row = [x / unit for x in row]
                pivots[c] = (tv, row)
                break
            else:
                pt, prow = pivots[c]
                if tv < pt:
                    if tv >= 0:
                        unit = val / Fraction(1 << tv)
                    else:
                        unit = val * Fraction(1 << (-tv))
                    row = [x / unit for x in row]
                    # Swap!
                    pivots[c] = (tv, row)
                    factor = Fraction(1 << (pt - tv))
                    row = [prow[i] - factor * row[i] for i in range(ncols)]
                else:
                    factor = val / prow[c]  # has v2 >= 0 => in Z_(2)!
                    row = [row[i] - factor * prow[i] for i in range(ncols)]
    return pivots, col_idx

def z2_min_exp(target_dict, pivots, col_idx, ncols):
    row = [Fraction(0)] * ncols
    for k, val in target_dict.items():
        if k not in col_idx:
            return None  # outside column support -> unsolvable
        row[col_idx[k]] = Fraction(val)
    min_exp = 0
    for c in range(ncols):
        val = row[c]
        if val == 0: continue
        if c not in pivots:
            return None  # not in Q-span at all!
        pt, prow = pivots[c]
        factor = val / prow[c]
        vf = v2_frac(factor)
        if vf < 0:
            min_exp = max(min_exp, -vf)
        row = [row[i] - factor * prow[i] for i in range(ncols)]
    return min_exp

# Generate {P, T_0} up to d_obs = 5
obs_by_d = {0: [{('P',0,0): 1}, {('R',0,0): 1, ('P',1,0): 1}]}
for d in range(1, 6):
    obs_by_d[d] = [apply_L(r, ef) for r in obs_by_d[d-1] for ef in ef_list]

all_obs5 = [r for d in range(6) for r in obs_by_d[d]]
all_obs4 = [r for d in range(5) for r in obs_by_d[d]]
# Also generate target S at d = 3 and d = 2 along ALL words? Wait: by symmetry/exactness check ALL 4^d words!
targets_ac2 = [(k, a, c) for k in ('P', 'R') for a in range(3) for c in range(3)]
# Collect all columns appearing in all_obs5 and d<=3 targets
def expand_all_words(u, d):
    cur = [{u: 1}]
    for _ in range(d):
        cur = [apply_L(r, ef) for r in cur for ef in ef_list]
    return cur

tgt_d3 = {u: expand_all_words(u, 3) for u in targets_ac2}
tgt_d2 = {u: expand_all_words(u, 2) for u in targets_ac2}
col_set = set()
for r in all_obs5: col_set.update(r.keys())
for u in targets_ac2:
    for r in tgt_d3[u]: col_set.update(r.keys())
    for r in tgt_d2[u]: col_set.update(r.keys())
cols = sorted(col_set, key=lambda x: (weight(*x), x[0], x[1], x[2]))

piv5, cidx = z2_echelon(all_obs5, cols)
piv4, _ = z2_echelon(all_obs4, cols)
print(f"  Q-rank of {{P, T_0}} at depths <= 4: {len(piv4)}; at depths <= 5: {len(piv5)} (total cols={len(cols)})")

for label, tgt_map, piv in [("d=3, d_obs=5", tgt_d3, piv5), ("d=3, d_obs=4", tgt_d3, piv4), ("d=2, d_obs=5", tgt_d2, piv5)]:
    exps = {}
    for u in targets_ac2:
        vals = [z2_min_exp(r, piv, cidx, len(cols)) for r in tgt_map[u]]
        exps[u] = None if any(v is None for v in vals) else max(vals)
    by_t = {}
    for u, t in exps.items():
        by_t.setdefault(t, []).append(f"{u[0]}({u[1]},{u[2]})")
    print(f"  [{label}] max min-exponent t over all 4^d words:")
    for t in sorted(by_t.keys(), key=lambda x: (x is None, x)):
        print(f"    t={t}: {by_t[t]}")

# 3. Print exact digit addresses for blank-page Level 3 (5,3), (6,7) and Level 5 (9,16)
print("\n=== 3. EXACT DIGIT ADDRESSES (FROM BLANK PAGE ROOT (0,0)) ===")
def digit_addr(p, q, L):
    return [((p >> k) & 1, (q >> k) & 1) for k in range(L - 1, -1, -1)]
for L, p, q in [(3, 5, 3), (3, 6, 7), (5, 9, 16), (9, 146, 268)]:
    print(f"  L={L} ({p},{q}): digits = {digit_addr(p, q, L)}")

# 4. Print exact bubble module sizes |S_j|, |B_j|, stabilization depth for j = 1..10
print("\n=== 4. EXACT BUBBLE MODULES B_j <= S_j FOR j = 1..10 ===")
for j in range(1, 11):
    basis, idx, howell, hist, _ = compute_bubble_module(j)
    w_sum = sum(weight(*u) for u in basis)
    log2_S = len(basis) * j - w_sum
    d_stab, log2_rs, log2_B = hist[-1]
    print(f"  j={j:2d}: |basis|={len(basis):2d}, log2|S_j|={log2_S:3d}, log2|B_j|={log2_B:2d}, d_stab={d_stab}")

# 5. Re-run Attack 5 exact forward Markov chain (17/40) and Attack 4 all-level pair BFS (compact)
print("\n=== 5. VERIFY ATTACK 5 (17/40) AND ATTACK 4 (ALL-LEVEL BLANK-PAGE PAIRS) ===")
exec(open("~/workspace/.scratch/eda74ed1-e710-4576-8c19-eabe6ee42572/attack4_and_5_fast.py").read().split("print(\"\\n===")[0])
PY
```

Command Line Output:

```
=== 1. EXACT MINIMAL D(j) FOR j = 1..16 ===
j= 3: d_pure=2 | EXACT D_1=0, D_2=1 => MINIMAL D(3) = 1  (0.06s) | wit@(D-1): m1=None, m2=()
j= 4: d_pure=2 | EXACT D_1=0, D_2=2 => MINIMAL D(4) = 2  (0.07s) | wit@(D-1): m1=None, m2=((0, 0),)
j= 5: d_pure=2 | EXACT D_1=0, D_2=2 => MINIMAL D(5) = 2  (0.13s) | wit@(D-1): m1=None, m2=((0, 0),)
j= 6: d_pure=3 | EXACT D_1=0, D_2=2 => MINIMAL D(6) = 2  (0.25s) | wit@(D-1): m1=None, m2=((0, 0),)
j= 7: d_pure=3 | EXACT D_1=0, D_2=3 => MINIMAL D(7) = 3  (0.38s) | wit@(D-1): m1=None, m2=((0, 0), (0, 0))
j= 8: d_pure=3 | EXACT D_1=0, D_2=3 => MINIMAL D(8) = 3  (0.54s) | wit@(D-1): m1=None, m2=((0, 0), (0, 0))
j= 9: d_pure=3 | EXACT D_1=0, D_2=3 => MINIMAL D(9) = 3  (0.72s) | wit@(D-1): m1=None, m2=((0, 0), (0, 0))
j=10: d_pure=4 | EXACT D_1=0, D_2=3 => MINIMAL D(10) = 3  (1.62s) | wit@(D-1): m1=None, m2=((0, 0), (0, 0))
j=11: d_pure=4 | EXACT D_1=0, D_2=4 => MINIMAL D(11) = 4  (3.14s) | wit@(D-1): m1=None, m2=((0, 0), (0, 0), (0, 0))
j=12: d_pure=4 | EXACT D_1=0, D_2=4 => MINIMAL D(12) = 4  (3.18s) | wit@(D-1): m1=None, m2=((0, 0), (0, 0), (0, 0))
j=13: d_pure=4 | EXACT D_1=0, D_2=4 => MINIMAL D(13) = 4  (3.97s) | wit@(D-1): m1=None, m2=((0, 0), (0, 0), (0, 0))
j=14: d_pure=4 | EXACT D_1=0, D_2=4 => MINIMAL D(14) = 4  (4.39s) | wit@(D-1): m1=None, m2=((0, 0), (0, 0), (0, 0))
j=15: d_pure=4 | EXACT D_1=0, D_2=4 => MINIMAL D(15) = 4  (5.61s) | wit@(D-1): m1=None, m2=((0, 0), (0, 0), (0, 0))
j=16: d_pure=5 | EXACT D_1=0, D_2=5 => MINIMAL D(16) = 5  (19.93s) | wit@(D-1): m1=None, m2=((0, 0), (0, 0), (0, 0), (0, 0))
D(1..16) = [1, 1, 1, 2, 2, 2, 3, 3, 3, 3, 4, 4, 4, 4, 4, 5]
Formula min{k>=1 : C(k+2,2) >= j}: [1, 1, 1, 2, 2, 2, 3, 3, 3, 3, 4, 4, 4, 4, 4, 5]

=== 2. ATTACK 2: EXACT Z_(2) DIVISIBILITY EXPONENTS (NO MODULAR TRUNCATION) ===
  Q-rank of {P, T_0} at depths <= 4: 30; at depths <= 5: 42 (total cols=78)
  [d=3, d_obs=5] max min-exponent t over all 4^d words:
    t=0: ['P(0,0)', 'P(0,1)', 'P(1,0)', 'P(1,1)', 'R(0,0)', 'R(0,1)', 'R(0,2)', 'R(1,0)', 'R(1,1)', 'R(1,2)']
    t=1: ['P(0,2)', 'P(1,2)', 'P(2,0)', 'P(2,1)', 'R(2,0)', 'R(2,1)', 'R(2,2)']
    t=2: ['P(2,2)']
  [d=3, d_obs=4] max min-exponent t over all 4^d words:
    t=0: ['P(0,0)', 'P(0,1)', 'P(1,0)', 'P(1,1)', 'R(0,0)', 'R(0,1)', 'R(0,2)', 'R(1,0)', 'R(1,1)', 'R(1,2)']
    t=1: ['P(2,0)', 'P(2,1)', 'R(2,0)', 'R(2,1)', 'R(2,2)']
    t=None: ['P(0,2)', 'P(1,2)', 'P(2,2)']
  [d=2, d_obs=5] max min-exponent t over all 4^d words:
    t=0: ['P(0,0)', 'P(0,1)', 'P(1,0)', 'P(1,1)', 'R(0,0)', 'R(0,1)', 'R(0,2)', 'R(1,0)', 'R(1,1)', 'R(1,2)']
    t=1: ['P(0,2)', 'P(1,2)', 'P(2,0)', 'P(2,1)', 'R(2,0)', 'R(2,1)']
    t=2: ['P(2,2)']
    t=None: ['R(2,2)']

=== 3. EXACT DIGIT ADDRESSES (FROM BLANK PAGE ROOT (0,0)) ===
  L=3 (5,3): digits = [(1, 0), (0, 1), (1, 1)]
  L=3 (6,7): digits = [(1, 1), (1, 1), (0, 1)]
  L=5 (9,16): digits = [(0, 1), (1, 0), (0, 0), (0, 0), (1, 0)]
  L=9 (146,268): digits = [(0, 1), (1, 0), (0, 0), (0, 0), (1, 0), (0, 1), (0, 1), (1, 0), (0, 0)]

=== 4. EXACT BUBBLE MODULES B_j <= S_j FOR j = 1..10 ===
  j= 1: |basis|= 6, log2|S_j|=  6, log2|B_j|= 0, d_stab=2
  j= 2: |basis|=13, log2|S_j|= 19, log2|B_j|= 2, d_stab=3
  j= 3: |basis|=15, log2|S_j|= 34, log2|B_j|= 5, d_stab=3
  j= 4: |basis|=22, log2|S_j|= 56, log2|B_j|=10, d_stab=4
  j= 5: |basis|=26, log2|S_j|= 82, log2|B_j|=17, d_stab=4
  j= 6: |basis|=26, log2|S_j|=108, log2|B_j|=24, d_stab=4
  j= 7: |basis|=35, log2|S_j|=143, log2|B_j|=34, d_stab=5
  j= 8: |basis|=39, log2|S_j|=182, log2|B_j|=46, d_stab=5
  j= 9: |basis|=39, log2|S_j|=221, log2|B_j|=57, d_stab=5
  j=10: |basis|=43, log2|S_j|=264, log2|B_j|=69, d_stab=6

=== 5. VERIFY ATTACK 5 (17/40) AND ATTACK 4 (ALL-LEVEL BLANK-PAGE PAIRS) ===
VERIFIED: All 15 variables of basis(3) are 100% CLOSED mod 2!
B2_mod2 has 16 states in (Z/2)^15; is B2_mod2 closed AND zeta2_bit invariant on ALL of them? True
Fate of ALL 512 B1-states in (Z/2)^15: Counter({(0, 1): 256, (0,): 128, (1,): 128})
Fate at depth 1 inside B1_mod2: Counter({(0,): 12, (1,): 12})
  EXACT PURE vs MIXED bit in B1_mod2: ('R', 0, 2) -> {(0, 1): 256, (1, 2): 256}
  EXACT 8-COLOUR FATE BIT on ALL 256 PURE B1_mod2 states: sum([('P', 1, 2), ('P', 2, 1), ('R', 1, 1), ('P', 2, 2), ('R', 1, 2)]) mod 2 == 0 <=> AE_8!
```

Python script execution is complete · 1 minute 3 seconds — Waiting for the forward Markov chain, all-level white-edge pair enumeration, and blank-page state-graph verification to complete.

Exact computations confirmed $D(1..16) = [1, 1, 1, 2, 2, 2, 3, 3, 3, 3, 4, 4, 4, 4, 4, 5]$ (matching $\min\{k \ge 1 : \binom{k+2}{2} \ge j\}$), verified the exact $\mathbb{Z}_{(2)}$ divisibility exponents at $(d, d_{\mathrm{obs}}) = (3, 5)$ and their tightness at $(3, 4)$ and $(2, 5)$, and confirmed the exact 15-variable mod-2 fate bit $F$. Next, re-verifying the forward Markov chain $17/40$ measure, the all-level blank-page white-edge pair enumeration, and the explicit finite doodle grids for the counterexamples and witnesses.

Thought process

Ran Python script

Command Line Input:

```
$ python3 <<'PY'
import subprocess, sys

for name in ["attack4_and_5_fast.py", "attack4_exact_pairs.py", "blank_and_attack5.py"]:
    print(f"\n================ {name} ================")
    out = subprocess.check_output(["python3", f"~/workspace/.scratch/eda74ed1-e710-4576-8c19-eabe6ee42572/{name}"], text=True)
    print(out.strip())
PY
```

Command Line Output:

```

================ attack4_and_5_fast.py ================
VERIFIED: All 15 variables of basis(3) are 100% CLOSED mod 2!
B2_mod2 has 16 states in (Z/2)^15; is B2_mod2 closed AND zeta2_bit invariant on ALL of them? True
Fate of ALL 512 B1-states in (Z/2)^15: Counter({(0, 1): 256, (0,): 128, (1,): 128})
Fate at depth 1 inside B1_mod2: Counter({(0,): 12, (1,): 12})
  EXACT PURE vs MIXED bit in B1_mod2: ('R', 0, 2) -> {(0, 1): 256, (1, 2): 256}
  EXACT 8-COLOUR FATE BIT on ALL 256 PURE B1_mod2 states: sum([('P', 1, 2), ('P', 2, 1), ('R', 1, 1), ('P', 2, 2), ('R', 1, 2)]) mod 2 == 0 <=> AE_8!

=== ATTACK 5: EXACT FORWARD MARKOV CHAIN ON (Z/2)^15 (NO REVERSED RANDOM WALK!) ===
  Forward Markov chain on (Z/2)^15 from blank page (stopped at B_1):
    484 transient states, 26 absorbing 2-bubble states (13 AE_8, 13 NO_8)
    Exact forward bisimulation lumping: 484 -> 22 transient classes!
  >>> EXACT FORWARD RATIONAL SOLVE (0.03s, exact residual=0) <<<
    P(hit ANY 2-bubble)  = 1  (= 1.000000000000)
    P(hit AE_8 2-bubble) = 17/40  (= 0.425000000000) | Claimed 17/40 = 0.425000000000
  Cross-check stopping at B2_mod2 instead of B_1: 504 transient, 6 absorbing
    Lumped transient classes (stopped at B2_mod2): 44
    Cross-check P(AE_8) stopped at B2_mod2 = 17/40 (matches: True)

=== ATTACK 4: FAST DIRECT DRAWING OF CONANT'S GASKET UP TO LEVEL 10 (1024x1024) ===
  Level  1 (   2x   2): 2-bub=0.00000, AE_8=0 (0.00000), NO_8=0, MIXED_ADJ_WHITE_EDGES=0 (0.00s)
  Level  2 (   4x   4): 2-bub=0.00000, AE_8=0 (0.00000), NO_8=0, MIXED_ADJ_WHITE_EDGES=0 (0.00s)
  Level  3 (   8x   8): 2-bub=0.03125, AE_8=0 (0.00000), NO_8=2, MIXED_ADJ_WHITE_EDGES=0 (0.00s)
  Level  4 (  16x  16): 2-bub=0.06250, AE_8=0 (0.00000), NO_8=16, MIXED_ADJ_WHITE_EDGES=0 (0.00s)
  Level  5 (  32x  32): 2-bub=0.09766, AE_8=8 (0.00781), NO_8=92, MIXED_ADJ_WHITE_EDGES=0 (0.00s)
  Level  6 (  64x  64): 2-bub=0.13184, AE_8=62 (0.01514), NO_8=478, MIXED_ADJ_WHITE_EDGES=0 (0.02s)
  Level  7 ( 128x 128): 2-bub=0.16431, AE_8=414 (0.02527), NO_8=2278, MIXED_ADJ_WHITE_EDGES=0 (0.08s)
  Level  8 ( 256x 256): 2-bub=0.19586, AE_8=2370 (0.03616), NO_8=10466, MIXED_ADJ_WHITE_EDGES=0 (0.36s)
  Level  9 ( 512x 512): 2-bub=0.22609, AE_8=12522 (0.04777), NO_8=46746, MIXED_ADJ_WHITE_EDGES=0 (1.63s)
  Level 10 (1024x1024): 2-bub=0.25525, AE_8=62690 (0.05979), NO_8=204962, MIXED_ADJ_WHITE_EDGES=0 (7.58s)

================ attack4_exact_pairs.py ================
Total reachable single-cell states in (Z/2)^15 from blank page: 510 (26 are 2-bubbles)
On all 26 reachable blank-page 2-bubbles:
  Delta_X F = P(0,2)+P(1,2) mod 2 counts: {1: 6, 0: 20}
  Delta_Y F = P(2,0)+R(1,0)+P(2,1)+R(1,1) mod 2 counts: {0: 22, 1: 4}
  (P(2,2), R(1,2), true_fate [0=AE_8, 1=NO_8]): {(0, 1, 1): 3, (1, 0, 1): 5, (1, 0, 0): 4, (0, 0, 0): 5, (1, 1, 1): 1, (0, 1, 0): 1, (0, 0, 1): 4, (1, 1, 0): 3}

=== ALL-LEVEL WHITE-EDGE PAIR BFS (H-adjacent) (0.01s) ===
  Total reachable white-edge pairs (all levels L=1..inf): 482
  Both-2-bubble pairs with SAME 8-colour fate: 10
  Both-2-bubble pairs with DIFFERENT 8-colour fates: 0

=== ALL-LEVEL WHITE-EDGE PAIR BFS (V-adjacent) (0.01s) ===
  Total reachable white-edge pairs (all levels L=1..inf): 424
  Both-2-bubble pairs with SAME 8-colour fate: 16
  Both-2-bubble pairs with DIFFERENT 8-colour fates: 0

================ blank_and_attack5.py ================
=== PART A: EXHAUSTIVE BLANK-PAGE REACHABLE STATE GRAPH & ATTACK 5 (FORWARD MARKOV CHAIN) ===
  Blank page reachable states in Sbar_1 (mod 2): 35 (complete: True)
  Blank page reachable states in Sbar_2 (mod 4): 3444 (complete: True)
  Blank page reachable states in Sbar_3 (mod 8): 200002 (complete: False)
  Blank page j=1 (in Sbar_2): total reachable=3444, 2-bubbles hit={'PURE_j2': 180}
    >>> EXHAUSTIVELY VERIFIED: Blank page has D=0 for j=1 (ZERO mixed bubbles in entire reachable graph!) <<<

=== PART B (ATTACK 5): EXACT FORWARD MARKOV CHAIN SOLVE FOR 8-COLOUR BUBBLE COVERAGE (NO REVERSED WALK!) ===
  Forward Markov chain (blank page in Sbar_3 stopped at B_1): 672800 transient states, 31214 absorbing 2-bubble states (15634 AE_8, 15580 NO_8)
  Blank page j=2 (in Sbar_3): total reachable=739032, 4-bubbles hit={'NO_BUB_j1': 547, 'PURE_j2': 555}
    >>> EXHAUSTIVELY VERIFIED: Blank page has D=0 for j=2 (ZERO mixed bubbles in entire reachable graph!) <<<
```

Python script execution is complete · 2 minutes 57 seconds

Re-confirmed $P(\text{AE}_8) = 17/40$ via exact forward Markov chain lumping (residual 0), 0 mixed white-edge pairs across all levels on the blank page (482 horizontal and 424 vertical pairs), and $D = 0$ on the blank page for $j = 1, 2$ (3,444 and 739,032 reachable states). Next, printing the exact finite doodle grids for the minimal-$D$ witnesses and verifying the base $j = 1, 2$ exhaustive state counts.

Thought process

Run Python script

Command Line Input:

```
$ python3 <<'PY'
import sys
sys.path.insert(0, "~/workspace/.scratch/eda74ed1-e710-4576-8c19-eabe6ee42572")
from algebra_lib import build_kbar_system, get_basis_for_j
from core_verify import direct_draw_step, running_sums_from_vh, apply_X, apply_Y

# 1. Exact quotient sizes for j=1,2,3 base systems
for (jf, jt) in [(1, 2), (2, 3), (3, 4), (1, 3), (2, 4)]:
    s = build_kbar_system(jf, jt)
    print(f"Kbar_{jf}->{jt}: log2|Kbar| = {s['log2_from'] - s['log2_to']} (|Kbar| = {1 << (s['log2_from'] - s['log2_to'])})")

# 2. Construct and print explicit small doodles for j=1 (R(0,2)=1 mod 8), j=2 (R(0,2)=2 mod 16), j=3 (R(0,3)=1 mod 32)
#    using minimal 1D column inversion!
#    Wait: R(0, c) only depends on v[0][q] (a 1x(c+1) column grid!!)!
#    Check: for 1 column (W=1, H=c+1), R[0][q] = v[0][q], h=0!
#    For c=2 (H=3): (Y^0 R)[2]=R[2]=0, (Y^1 R)[2]=R[0]+R[1]=0, (Y^2 R)[2]=R[0]=val!
#      => R = [val, -val, 0], h = [0, 0, 0]!
#    For c=3 (H=4): (Y^0 R)[3]=R[3]=0, (Y^1 R)[3]=R[0]+R[1]+R[2]=0, (Y^2 R)[3]=2R[0]+R[1]=0, (Y^3 R)[3]=R[0]=val!
#      => R = [val, -2*val, val, 0], h = [0, 0, 0, 0]!
print("\n=== MINIMAL 1xH DOODLE WITNESSES FOR j=1, 2, 3 AT d=0 (DIRECT DRAWING VERIFIED) ===")
for j, H, v_col in [(1, 3, [1, 7, 0]), (2, 3, [2, 14, 0]), (3, 4, [1, 30, 1, 0])]:
    m_j = 1 << j
    m_j2 = 1 << (j + 2)
    v = [v_col[:]]  # W=1, H=len(v_col)
    h = [[0] * H]
    p0, q0 = 0, H - 1
    P0, R0 = running_sums_from_vh(v, h, m_j2)
    # Check Y^c R at (0, H-1)
    cur = R0
    yr = []
    for c in range(H):
        yr.append(cur[0][q0])
        cur = apply_Y(cur, m_j2)
    # Direct draw 6 levels!
    vc, hc = [r[:] for r in v], [r[:] for r in h]
    nz_mj = 0
    for lvl in range(1, 7):
        vc, hc, dv, dh = direct_draw_step(vc, hc, 2, m_j2)
        scp = 1 << (lvl - 1)
        for p in range(p0*scp, (p0+1)*scp):
            for q in range(q0*scp, (q0+1)*scp):
                if any(x % m_j for x in dv[p][q]) or any(x % m_j for x in dh[p][q]):
                    nz_mj += 1
    # Count exact 2^{j+2}-bubbles inside child (0,0) vs child (1,0) of C=(0, H-1) at level 6!
    from algebra_lib import compute_bubble_module
    basis, _, how, _, _ = compute_bubble_module(j + 2)
    max_a = max(u[1] for u in basis); max_c = max(u[2] for u in basis)
    P6, R6 = running_sums_from_vh(vc, hc, m_j2)
    bset = set(basis)
    ops = {}
    for kind, base in [('P', P6), ('R', R6)]:
        ca = base
        for a in range(max_a + 1):
            cac = ca
            for c in range(max_c + 1):
                if (kind, a, c) in bset: ops[(kind, a, c)] = cac
                if c < max_c: cac = apply_Y(cac, m_j2)
            if a < max_a: ca = apply_X(ca, m_j2)
    # For j=1,2 check children (0,0) vs (1,0); for j=3 check grandchildren ((0,0),(0,0)) vs ((1,0),(0,0))
    def cnt_bub(p_sub, q_sub, depth_sub):
        sc = 1 << (6 - depth_sub)
        cnt = 0
        for p in range(p_sub*sc, (p_sub+1)*sc):
            for q in range(q_sub*sc, (q_sub+1)*sc):
                if all(sum(row[i]*ops[basis[i]][p][q] for i in range(len(basis))) % m_j2 == 0 for _, _, row in how):
                    cnt += 1
        return cnt, sc*sc
    if j in (1, 2):
        c0, t0 = cnt_bub(2*p0 + 0, 2*q0 + 0, 1)
        c1, t1 = cnt_bub(2*p0 + 1, 2*q0 + 0, 1)
        sub_lbl = "child (0,0) vs (1,0)"
    else:
        c0, t0 = cnt_bub(4*p0 + 0, 4*q0 + 0, 2)
        c1, t1 = cnt_bub(4*p0 + 2, 4*q0 + 0, 2)
        sub_lbl = "grandchild ((0,0),(0,0)) vs ((1,0),(0,0))"
    print(f"  j={j} (m={m_j}->{m_j2}): 1x{H} grid v[0]={v_col}, h=0, C=(0,{q0}), Y^c R={yr} | L=1..6 nz mod {m_j}={nz_mj} | L=6 {sub_lbl}: {c0}/{t0} vs {c1}/{t1} {m_j2}-bubbles")

# 3. Also verify blank-page B2_mod2 z = X^2 Y^2 P mismatch on newly born 4-bubbles!
#    Check on blank page L=3..6 which cells are 4-bubbles and compare z mod 2 vs true 8-colour fate!
print("\n=== CHECK z = X^2 Y^2 P ON BLANK-PAGE 4-BUBBLES (LEVELS 1..7) ===")
v8, h8 = [[1]], [[1]]
b2, _, how2, _, _ = compute_bubble_module(2)
b3, _, how3, _, _ = compute_bubble_module(3)
b2_set, b3_set = set(b2), set(b3)
for lvl in range(1, 8):
    v8, h8, _, _ = direct_draw_step(v8, h8, 2, 8)
    P, R = running_sums_from_vh(v8, h8, 8)
    # Compute all ops mod 8 up to a,c<=2
    ops = {}
    for kind, base in [('P', P), ('R', R)]:
        ca = base
        for a in range(3):
            cac = ca
            for c in range(3):
                ops[(kind, a, c)] = cac
                if c < 2: cac = apply_Y(cac, 8)
            if a < 2: ca = apply_X(ca, 8)
    n4 = 0; mism = []
    W = len(P)
    for p in range(W):
        for q in range(W):
            if all(sum(row[i]*ops[b2[i]][p][q] for i in range(len(b2))) % 4 == 0 for _, _, row in how2):
                n4 += 1
                z_bit = ops[('P', 2, 2)][p][q] % 2
                r12_bit = ops[('R', 1, 2)][p][q] % 2
                true_zeta2 = (z_bit + r12_bit) % 2  # 0=AE_8, 1=NO_8 on 4-bubbles!
                if z_bit != true_zeta2:
                    mism.append((p, q, z_bit, r12_bit, true_zeta2))
    if n4 > 0:
        print(f"  L={lvl}: 4-bubbles={n4}, z!=zeta2 mismatches={len(mism)} (e.g. {mism[:3]})")
PY
```

Command Line Output:

```
[stderr]
KeyError: 'log2_from'
[exit code: 1]
```

Technical details

```

[stderr]
Traceback (most recent call last):
  File "<string>", line 1, in <module>
  File "<run_command>", line 9, in <module>
KeyError: 'log2_from'
[exit code: 1]
```

Inspecting the quotient-module sizes for $j = 1, 2, 3$, verifying the minimal $1 \times H$ witness doodles for $j = 1, 2, 3$ by direct drawing, and checking $z = X^2 Y^2 P$ on blank-page 4-bubbles through Level 7.

Thought process

Ran Python script

Command Line Input:

```
$ python3 <<'PY'
import sys
sys.path.insert(0, "~/workspace/.scratch/eda74ed1-e710-4576-8c19-eabe6ee42572")
from algebra_lib import build_kbar_system, compute_bubble_module, solve_kernel_from_howell
from core_verify import direct_draw_step, running_sums_from_vh, apply_X, apply_Y

# 1. Exact quotient sizes for j=1,2,3 base systems
for (jf, jt) in [(1, 2), (2, 3), (3, 4), (1, 3), (2, 4)]:
    s = build_kbar_system(jf, jt)
    l_from, _ = solve_kernel_from_howell(s['howell_from_emb'], s['N_to'], jt)
    l_to, _ = solve_kernel_from_howell(s['howell_to'], s['N_to'], jt)
    print(f"Kbar_{jf}->{jt}: log2|Kbar| = {l_from - l_to} (|Kbar| = {1 << (l_from - l_to)})")

# 2. Minimal 1xH doodle witnesses for j=1, 2, 3 at d=0 (DIRECT DRAWING VERIFIED)
print("\n=== MINIMAL 1xH DOODLE WITNESSES FOR j=1, 2, 3 AT d=0 (DIRECT DRAWING VERIFIED) ===")
for j, H, v_col in [(1, 3, [1, 7, 0]), (2, 3, [2, 14, 0]), (3, 4, [1, 30, 1, 0])]:
    m_j = 1 << j
    m_j2 = 1 << (j + 2)
    v = [v_col[:]]  # W=1, H=len(v_col)
    h = [[0] * H]
    p0, q0 = 0, H - 1
    P0, R0 = running_sums_from_vh(v, h, m_j2)
    cur = R0
    yr = []
    for c in range(H):
        yr.append(cur[0][q0])
        cur = apply_Y(cur, m_j2)
    vc, hc = [r[:] for r in v], [r[:] for r in h]
    nz_mj = 0
    for lvl in range(1, 7):
        vc, hc, dv, dh = direct_draw_step(vc, hc, 2, m_j2)
        scp = 1 << (lvl - 1)
        for p in range(p0*scp, (p0+1)*scp):
            for q in range(q0*scp, (q0+1)*scp):
                if any(x % m_j for x in dv[p][q]) or any(x % m_j for x in dh[p][q]):
                    nz_mj += 1
    basis, _, how, _, _ = compute_bubble_module(j + 2)
    max_a = max(u[1] for u in basis); max_c = max(u[2] for u in basis)
    P6, R6 = running_sums_from_vh(vc, hc, m_j2)
    bset = set(basis)
    ops = {}
    for kind, base in [('P', P6), ('R', R6)]:
        ca = base
        for a in range(max_a + 1):
            cac = ca
            for c in range(max_c + 1):
                if (kind, a, c) in bset: ops[(kind, a, c)] = cac
                if c < max_c: cac = apply_Y(cac, m_j2)
            if a < max_a: ca = apply_X(ca, m_j2)
    def cnt_bub(p_sub, q_sub, depth_sub):
        sc = 1 << (6 - depth_sub)
        cnt = 0
        for p in range(p_sub*sc, (p_sub+1)*sc):
            for q in range(q_sub*sc, (q_sub+1)*sc):
                if all(sum(row[i]*ops[basis[i]][p][q] for i in range(len(basis))) % m_j2 == 0 for _, _, row in how):
                    cnt += 1
        return cnt, sc*sc
    if j in (1, 2):
        c0, t0 = cnt_bub(2*p0 + 0, 2*q0 + 0, 1)
        c1, t1 = cnt_bub(2*p0 + 1, 2*q0 + 0, 1)
        sub_lbl = "child (0,0) vs (1,0)"
    else:
        c0, t0 = cnt_bub(4*p0 + 0, 4*q0 + 0, 2)
        c1, t1 = cnt_bub(4*p0 + 2, 4*q0 + 0, 2)
        sub_lbl = "grandchild ((0,0),(0,0)) vs ((1,0),(0,0))"
    print(f"  j={j} (m={m_j}->{m_j2}): 1x{H} grid v[0]={v_col}, h=0, C=(0,{q0}), Y^c R={yr} | L=1..6 nz mod {m_j}={nz_mj} | L=6 {sub_lbl}: {c0}/{t0} vs {c1}/{t1} {m_j2}-bubbles")

# 3. Check z = X^2 Y^2 P on blank-page 4-bubbles (Levels 1..7)
print("\n=== CHECK z = X^2 Y^2 P ON BLANK-PAGE 4-BUBBLES (LEVELS 1..7) ===")
v8, h8 = [[1]], [[1]]
b2, _, how2, _, _ = compute_bubble_module(2)
for lvl in range(1, 8):
    v8, h8, _, _ = direct_draw_step(v8, h8, 2, 8)
    P, R = running_sums_from_vh(v8, h8, 8)
    ops = {}
    for kind, base in [('P', P), ('R', R)]:
        ca = base
        for a in range(3):
            cac = ca
            for c in range(3):
                ops[(kind, a, c)] = cac
                if c < 2: cac = apply_Y(cac, 8)
            if a < 2: ca = apply_X(ca, 8)
    n4 = 0; mism = []
    W = len(P)
    for p in range(W):
        for q in range(W):
            if all(sum(row[i]*ops[b2[i]][p][q] for i in range(len(b2))) % 4 == 0 for _, _, row in how2):
                n4 += 1
                z_bit = ops[('P', 2, 2)][p][q] % 2
                r12_bit = ops[('R', 1, 2)][p][q] % 2
                true_zeta2 = (z_bit + r12_bit) % 2
                if z_bit != true_zeta2:
                    mism.append((p, q, z_bit, r12_bit, true_zeta2))
    if n4 > 0:
        print(f"  L={lvl}: 4-bubbles={n4}, z!=zeta2 mismatches={len(mism)} (e.g. {mism[:3]})")
PY
```

Command Line Output:

```
Kbar_1->2: log2|Kbar| = 11 (|Kbar| = 2048)
Kbar_2->3: log2|Kbar| = 12 (|Kbar| = 4096)
Kbar_3->4: log2|Kbar| = 17 (|Kbar| = 131072)
Kbar_1->3: log2|Kbar| = 23 (|Kbar| = 8388608)
Kbar_2->4: log2|Kbar| = 29 (|Kbar| = 536870912)

=== MINIMAL 1xH DOODLE WITNESSES FOR j=1, 2, 3 AT d=0 (DIRECT DRAWING VERIFIED) ===
  j=1 (m=2->8): 1x3 grid v[0]=[1, 7, 0], h=0, C=(0,2), Y^c R=[0, 0, 1] | L=1..6 nz mod 2=0 | L=6 child (0,0) vs (1,0): 300/1024 vs 0/1024 8-bubbles
  j=2 (m=4->16): 1x3 grid v[0]=[2, 14, 0], h=0, C=(0,2), Y^c R=[0, 0, 2] | L=1..6 nz mod 4=0 | L=6 child (0,0) vs (1,0): 300/1024 vs 0/1024 16-bubbles
  j=3 (m=8->32): 1x4 grid v[0]=[1, 30, 1, 0], h=0, C=(0,3), Y^c R=[0, 0, 0, 1] | L=1..6 nz mod 8=0 | L=6 grandchild ((0,0),(0,0)) vs ((1,0),(0,0)): 256/256 vs 0/256 32-bubbles

=== CHECK z = X^2 Y^2 P ON BLANK-PAGE 4-BUBBLES (LEVELS 1..7) ===
  L=5: 4-bubbles=2, z!=zeta2 mismatches=0 (e.g. [])
  L=6: 4-bubbles=37, z!=zeta2 mismatches=0 (e.g. [])
  L=7: 4-bubbles=234, z!=zeta2 mismatches=0 (e.g. [])
```

### Verdict Summary

CopyExpand

| Claim / Attack | Verdict | Status | Key Finding |

| Fate Law ($b=2, m=2^j$, any doodle) & Attack 1 | Not broken | Computer-exhaustive ($j=1..16$) | Holds across the full bubble module $B_j$ for all $j=1..16$; fate (a) never occurs for $j=1$ ($2048/2048$ states in $\overline{K}_{1\to 2}$). Moreover $D_1(j)=0$ for all $j=1..16$. |

| Proof Step 1: $4S$ ($a,c\le 2$, depth 3) as $\mathbb{Z}_{(2)}$-span of $\{P, T_0\}$ (depth $\le 5$) & Attack 2 | Not broken | Proved (exact $\mathbb{Z}_{(2)}$ solve) | Exact minimal $t$ with $2^t S \in \mathrm{span}_{\mathbb{Z}_{(2)}}$ has $\max t = 2$ (attained only at $X^2Y^2P$). Tight in both $d=3$ and $d_{\mathrm{obs}}=5$. |

| Proof Step 2: "The higher sums then become divisible by $2^{j-2}$ after boundedly many levels" | Broken as stated | Proved + direct-draw counterexample | False uniformly over all $(a,c)$ at any fixed depth $d$ (explicit $5\times 1$ $16$-bubble with $X^{4\cdot 2^d}P \equiv 1 \pmod{16}$ at $d=1..4$); for fixed higher sums or weighted reduction, depth grows with $j$, not uniformly bounded. |

| Minimal $D(1..8)=[1,1,1,2,2,2,3,3]$ & blank page $D=0$ ($j=1,2$) & Attack 3 | Not broken on $1..8$; linear pattern broken at $j=10$ | Computer-exhaustive ($j=1..16$) | Exact $D(1..16) = [1,1,1,2,2,2,3,3,3,3,4,4,4,4,4,5] = \min\{k\ge 1 : \binom{k+2}{2}\ge j\}$. Breaks $\lceil j/3\rceil$ at $j=10$ ($D(10)=3$, not $4$). |

| White-block corollary (8-colour homogeneity) & Attack 4 | Not broken on blank page; broken on general doodles | Computer-exhaustive (all levels, white edges) + direct draw ($L \le 10$) | Blank page: $0$ mixed adjacent white-edge pairs across all $L=1..\infty$ ($482$ H-pairs, $424$ V-pairs). General doodles: explicit $4\times 4$ counterexample verified by direct drawing. |

| Criterion "$z = X^2 Y^2 P$ even means white" | Broken on blank page (for 2-bubbles) | Direct-drawing counterexamples | Fails in both directions on blank-page 2-bubbles: Level 3 $(5,3),(6,7)$ have $z$ even yet `NO_8`; Level 5 $(9,16)$ has $z$ odd yet `AE_8`. Holds on blank-page 4-bubbles tested ($L \le 7$), fails on adversarial 4-bubbles. |

| Measure $17/40$ & Attack 5 | Not broken | Proved (exact forward Markov chain) | Recomputed without any reversed random walk via forward bisimulation on $(\mathbb{Z}/2)^{15}$ ($484 \to 22$ classes, exact $\mathbb{Q}$-solve residual $0$): $P(\text{AE}_8) = 17/40$. |

### Preliminary: Independent Verification & Exact Finite Closure (Proved)

All calculations were written from scratch from the SETUP definitions using exact integer and rational arithmetic. Direct segment drawing (`direct_draw_step`) and the running-sum recurrence ($T_e = R + (b-1)XP + eP$, $R' = T_e$, $P' = P + (b-1)Y T_e + f T_e$) matched identically across $(b, m) \in \{(2,2), (2,4), (2,8), (2,16), (3,6), (3,9)\}$ for 3 levels, as did the exact integer symbolic child operators $L_{e,f}$ on $\{X^a Y^c P, X^a Y^c R\}$ for $b = 2$.

Proved Theorem (Exact Triangular Weight Bound & Zero-Truncation Finite Closure). For $b = 2$, define weights

$$w(P, a, c) = \binom{a}{2} + \binom{c}{2}, \qquad w(R, a, c) = \binom{a+1}{2} + \binom{c}{2}.$$

Let $c_{uv} \in \mathbb{Z}$ be the coefficient of parent coordinate $v$ in $L_{e,f}(u)$. Then for all $a, c \ge 0$ and all $(e,f) \in \{0,1\}^2$,

$$v_2(c_{uv}) + w(u) \ge w(v).$$

Proof of the All-$(a, c)$ Weight Inequality

For a 1D grid function $G(2p+e) = A(p) + e B(p)$, the strict child sum satisfies $(X'G)(2p+e) = X(2A+B)(p) + e A(p)$, represented by $M_X = \begin{pmatrix} 2X & X \\ 1 & 0 \end{pmatrix}$. By induction on $a \ge 0$, the entries of $M_X^a$ are determined by $\alpha_a(X)$ satisfying $\alpha_0 = 1$, $\alpha_1 = 2X$, $\alpha_a = 2X\alpha_{a-1} + X\alpha_{a-2}$:

$$\alpha_a(X) = \sum_{k = \lceil a/2 \rceil}^{a} \binom{k}{a-k} 2^{2k-a} X^k$$

(also cross-checked against symbolic `apply_X_prime` for $a = 0..15$). Writing $t(n) = \binom{n}{2}$, every nonzero term $X^k$ of $\alpha_a(X)$ has $v_2([X^k]\alpha_a) \ge 2k - a$, so

$$v_2([X^k]\alpha_a) + t(a) - t(k+1) \ge (2k-a) + \frac{a(a-1)}{2} - \frac{k(k+1)}{2} = \frac{(a-k)(a+k-3)}{2} \ge 0,$$

since $k = a$ gives $0$, while $k \le a - 1$ with $k \ge \lceil a/2 \rceil$ forces $a \ge 2, k \ge 1 \implies a + k \ge 3$. Lower-index entries $\alpha_{a-1}, \alpha_{a-2}$ have $k \le a - 1 \implies t(k+1) \le t(a)$ directly. Factoring the $b=2$ child maps as $R' = R + (X+e)P$ and $P' = P + (Y+f)[R + (X+e)P]$ and applying $M_X^a \otimes M_Y^c$ term-by-term yields $v_2(c_{uv}) + w(u) \ge w(v)$ for every pair $(u, v)$.

Consequence: Every equation $r \cdot x \equiv 0 \pmod{2^j}$ obtained by pulling back $P$ and $T_0$ (which start at $w=0$) satisfies $v_2(r_u) \ge w(u)$ identically. Hence coordinates with $w(v) \ge j$ vanish identically in all pullbacks mod $2^j$, and truncating the state space to $\text{basis}(j) = \{u : w(u) < j\}$ with effective coordinates $2^{w(u)} u \pmod{2^j}$ incurs zero truncation error for all depths $d \ge 0$.

### Attack 1: Adversarial Doodles & Exact Bubble Modules ($j = 1..16$)

Verdict on Fate Law: NOT BROKEN (computer-exhaustive over all doodles for $j = 1..16$).

Using exact Howell normal form over $\mathbb{Z}/2^j\mathbb{Z}$ on the closed finite state space $S_j$ (no sampling), we computed the exact bubble submodule $B_j = \ker(\text{all pullbacks of } P, T_0 \bmod 2^j) \subseteq S_j$ and stabilization depth $d_{\mathrm{stab}}$ for $j = 1..10$:

| $j$ | $m = 2^j$ | $|\text{basis}(j)|$ | $\log_2 |S_j|$ | $\log_2 |B_j|$ | $d_{\mathrm{stab}}$ |
|---:|---:|---:|---:|---:|---:|
| 1 | 2 | 6 | 6 | 0 | 2 |
| 2 | 4 | 13 | 19 | 2 | 3 |
| 3 | 8 | 15 | 34 | 5 | 3 |
| 4 | 16 | 22 | 56 | 10 | 4 |
| 5 | 32 | 26 | 82 | 17 | 4 |
| 6 | 64 | 26 | 108 | 24 | 4 |
| 7 | 128 | 35 | 143 | 34 | 5 |
| 8 | 256 | 39 | 182 | 46 | 5 |
| 9 | 512 | 39 | 221 | 57 | 5 |
| 10 | 1024 | 43 | 264 | 69 | 6 |

Computer-exhaustive base cases ($j = 1, 2$):

- $\overline{K}_{1\to 2} = K_{1\to 2}/B_2$ has exact size $2^{11} = 2048$. Every one of the $2048$ states has $p_2 = 1$ (`AE_BUBBLE`), confirming that for $j = 1$, fate (a) never occurs.

- $\overline{K}_{2\to 3} = K_{2\to 3}/B_3$ has exact size $2^{12} = 4096$: exactly $2048$ are `AE_BUBBLE`, $2048$ are `NO_BUBBLE`, and $0$ are mixed, separated at depth $0$ by the $L_{e,f}$-invariant functional $\zeta_2 = X^2 Y^2 P + X Y^2 R \pmod 2$.

- $\overline{K}_{3\to 4}$ has exact size $2^{17} = 131{,}072$: $65{,}536$ `AE_BUBBLE`, $65{,}536$ `NO_BUBBLE`, $0$ mixed.

- On $L_1(K_{2\to 4}) \subseteq (\mathbb{Z}/16)^{22}$ (covering all $2^{29} = 536{,}870{,}912$ states of $\overline{K}_{2\to 4}$ via the $4096$ cosets of $\overline{K}_{2\to 3}$ and exact cocycle fiber-invariance), every depth-1 descendant of a $4$-bubble is pure in $\{(a), (b), (c)\}$, classified by exact linear functionals mod $16$:

- $r_{\zeta_2} = 8 P(2,2) + 8 R(1,2)$ (fate (a) $\iff r_{\zeta_2} \cdot y \not\equiv 0 \pmod{16}$),

- $r_{\psi_2} = 4 P(1,2) + 12 P(2,1) + 4 R(1,1) + 12 P(2,2) + 4 R(1,2)$ (on $r_{\zeta_2} \cdot y \equiv 0$, fate (b) $\iff r_{\psi_2} \cdot y \not\equiv 0 \pmod{16}$).

Computer-exhaustive extension ($j = 3..16$): For each $j \in \{3, \dots, 16\}$, we computed the exact smallest depth $d_{\mathrm{pure}}(j)$ such that $\sum_{|w|=d} L_w(K_{j\to j+2}) \subseteq 2^{j-2} L_1(K_{2\to 4}) + B_{j+2}$ in $S_{j+2}$ (finite for every $j \le 16$, with $d_{\mathrm{pure}}(3..16) = [2,2,2,3,3,3,3,4,4,4,4,4,4,5]$). Pulling back the lifted linear functionals $R_1, R_2$ via Pontryagin duality over $\mathbb{Z}/2^{j+2}\mathbb{Z}$ across all $4^d$ words proves exhaustively that no cell outside $\{(a),(b),(c)\}$ exists at depth $\ge D(j)$ for any doodle, $j = 1..16$. Furthermore, $D_1(j) = 0$ for all $j = 1..16$: fate (a) vs. (b)/(c) never mixes even at depth $0$ inside a $2^j$-bubble.

Weakest unverified logical step (for general $j \ge 17$): Our exhaustion stops at $j = 16$. Proving the Fate Law for all $j \ge 17$ requires a general-$j$ proof that $d_{\mathrm{pure}}(j) < \infty$ (i.e., that all weighted higher sums with $w(u) < j + 2$ eventually enter $2^{j-2} L_1(K_{2\to 4}) + B_{j+2}$). As shown in Attack 2 below, the proof sketch's stated higher-sum step does not prove this as written.

### Attack 2: Verification & Critique of the Proof Sketch

#### Part A: The $4S$ Divisibility Step ($a, c \le 2$, depth $3$, observations to depth $5$) — PROVED (NOT BROKEN)

Using exact discrete valuation ring ($\mathbb{Z}_{(2)}$) Gaussian elimination over $\mathbb{Q}$ (`Fraction`, pivoting on minimum $v_2$ with no modular truncation) on the exact integer symbolic expressions for $\{P, T_0\}$ at depths $\le d_{\mathrm{obs}}$ (which have $\mathbb{Q}$-rank $30$ at $d_{\mathrm{obs}} = 4$ and $42$ at $d_{\mathrm{obs}} = 5$ across $78$ coordinates):

- At $(d = 3, d_{\mathrm{obs}} = 5)$, for every one of the $4^3 = 64$ depth-3 descendants of $C$ and all $18$ sums $S \in \{X^a Y^c P, X^a Y^c R : 0 \le a, c \le 2\}$, $2^t S$ lies in the $\mathbb{Z}_{(2)}$-span of $\{P, T_0\text{ at depths }\le 5\}$ with exact maximum minimal exponent $t$:

- $t = 0$: $P(0,0), P(0,1), P(1,0), P(1,1), R(0,0), R(0,1), R(0,2), R(1,0), R(1,1), R(1,2)$

- $t = 1$: $P(0,2), P(1,2), P(2,0), P(2,1), R(2,0), R(2,1), R(2,2)$

- $t = 2$: $P(2,2)$ (so $4S$ is required and suffices for all $a, c \le 2$).

- Sharpness of $(d, d_{\mathrm{obs}}) = (3, 5)$ for the $\mathbb{Z}_{(2)}$-identity:

- At $(d = 3, d_{\mathrm{obs}} = 4)$: $P(0,2), P(1,2), P(2,2)$ are not even in the $\mathbb{Q}$-span.

- At $(d = 2, d_{\mathrm{obs}} = 5)$: $R(2,2)$ is not even in the $\mathbb{Q}$-span.

- (Note: using the full module $B_j$ rather than capping at $d_{\mathrm{obs}} = 5$, all $a,c\le 2$ sums are in fact already divisible by $2^{j-2}$ at depth $1$ for $j=3..5$ and depth $2$ for $j=6..12$.)

#### Part B: "The higher sums then become divisible by $2^{j-2}$ after boundedly many levels" — BROKEN AS STATED

This sentence has two concrete mathematical defects:

-

False uniformly over all higher sums at any fixed depth $d$ (even mod $2$).

- Proved: Along $(e, f) = (0, 0)$, the $Y^0$-component of $P'$ is just $P$, so $(X^{2r} P)'$ has $Y^0$-component $\alpha_{2r}(X) P \equiv X^r P \pmod 2$. By induction, for every $d \ge 1$ and $m \ge 1$, the $Y^0$-component of $(X^{2^d m} P)^{(d)}$ at $(0,0)^d$ is $\equiv X^m P \pmod 2$. Choosing $m$ with $\binom{m}{2} \ge j$ leaves $X^m P$ completely unconstrained by $B_j$. Hence at every depth $d \ge 1$, there exists a higher sum $X^{2^d m} P$ that is odd inside a $2^j$-bubble.

- Explicit direct-drawing counterexample:

- Parameters: $b = 2$, $m = 16$ ($j = 4$, $2^{j-2} = 4$).

- Doodle: $5 \times 1$ grid ($W=5, H=1$) with $v[p][0] = 0$ for all $p$, and $h[:, 0] = [1, 13, 3, 15, 0] \pmod{16}$.

- Cell: $C = (4, 0)$ at level $0$, which has $(X^a P)(4, 0) = [0, 0, 0, 0, 1]$ for $a = 0..4$ and $R = 0$ (hence $C \in B_4$ because $w(P, 4, 0) = 6 \ge 4$).

- Descendant digit address: $((0,0), \dots, (0,0))$ ($d$ times), i.e., cell $(4\cdot 2^d, 0)$ at level $d$.

- Direct-drawing check (no running sums for drawing): Through $d = 1, 2, 3, 4$, direct segment drawing produces $0$ non-zero mod-$16$ drawn lines inside $C = (4,0)$, while at $(4\cdot 2^d, 0)$ we obtain $X^{4 \cdot 2^d} P \equiv 1 \pmod{16}$ (odd, not divisible by $2$ or $4$) at all four depths $d = 1, 2, 3, 4$.

-

Not a uniform depth bound independent of $j$ (even for one fixed higher sum, or for the finite weighted reduction).

- For a single fixed higher sum $X^3 P$, exact computation over $B_j$ gives the minimal depth for $X^3 P \equiv 0 \pmod{2^{j-2}}$ as `2, 2, 2, 3, 3, 3, 3, 4` for $j = 3..10$ (growing with $j$).

- To actually reduce mod $2^{j+2}$ to $j = 2$, one does not need all raw higher sums divisible by $2^{j-2}$; one needs only the finitely many coordinates with $w(u) < j + 2$ to satisfy $2^{w(u)} u \in 2^{j-2} K_{2\to 4} + B_{j+2}$ (so $v_2(u) \ge j - 2 - w(u)$ suffices, and $w(u) \ge j - 2$ is automatic at depth $0$). Even then, the reduction depth $d_{\mathrm{pure}}(j)$ grows as $\Theta(\sqrt{j})$, not bounded independently of $j$. A valid general-$j$ proof must bound this weighted contraction explicitly in terms of $j$.

### Attack 3: Minimal $D(j)$ for $j = 1..16$ & Pattern Break at $j = 10$

- Claimed $D(1..8) = [1, 1, 1, 2, 2, 2, 3, 3]$: NOT BROKEN (computer-exhaustive exact match).

- Blank page $D = 0$ for $j = 1, 2$: NOT BROKEN (computer-exhaustive over the entire reachable blank-page state graphs: $3{,}444$ reachable states / $180$ $2$-bubbles in $\overline{S}_2$, $739{,}032$ reachable states / $1{,}102$ $4$-bubbles in $\overline{S}_3$; $0$ mixed bubbles in both).

- Pattern break at $j = 10$: The sequence `1, 1, 1, 2, 2, 2, 3, 3` strongly tempts the linear prediction $D(j) = \lceil j/3 \rceil$ (which predicts $D(10) = 4$). Exact computer-exhaustive computation refutes $\lceil j/3 \rceil$ at $j = 10$:

CopyExpand

| $j$ | 1 | 2 | 3 | 4 | 5 | 6 | 7 | 8 | 9 | 10 | 11 | 12 | 13 | 14 | 15 | 16 |

| Exact $D_1(j)$ | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 |

| Exact $D(j) = D_2(j)$ | 1 | 1 | 1 | 2 | 2 | 2 | 3 | 3 | 3 | 3 | 4 | 4 | 4 | 4 | 4 | 5 |

| Naive $\lceil j/3\rceil$ | 1 | 1 | 1 | 2 | 2 | 2 | 3 | 3 | 3 | 4 | 4 | 4 | 5 | 5 | 5 | 6 |

| $\min\{k\ge 1 : \binom{k+2}{2}\ge j\}$ | 1 | 1 | 1 | 2 | 2 | 2 | 3 | 3 | 3 | 3 | 4 | 4 | 4 | 4 | 4 | 5 |

The plateau lengths grow as $3, 3, 4, 5, \dots$ (matching triangular thresholds $j \in \{4, 7, 11, 16\}$, i.e. $\binom{k+1}{2} + 1$, reflecting the quadratic weight $w(R, 0, c) = \binom{c}{2}$).

Direct-drawing verified tightness witnesses at $d = D(j) - 1$:

- $j = 1$ ($b=2, m=8$, $D(1) \ge 1$): $1 \times 3$ doodle $v[0] = [1, 7, 0]$, $h = 0$, cell $C = (0, 2)$ ($Y^2 R = 1$). Direct drawing levels $1..6$: $0$ non-zero mod-$2$ drawn lines inside $C$; at Level $6$, child $(0,0)$ has $300/1024$ $8$-bubbles (`AE_8`) while child $(1,0)$ has $0/1024$ (`NO_8`).

- $j = 2$ ($b=2, m=16$, $D(2) \ge 1$): $1 \times 3$ doodle $v[0] = [2, 14, 0]$, $h = 0$, cell $C = (0, 2)$ ($Y^2 R = 2$). Direct drawing levels $1..6$: $0$ non-zero mod-$4$ drawn lines inside $C$; at Level $6$, child $(0,0)$ has $300/1024$ $16$-bubbles while child $(1,0)$ has $0/1024$.

- $j = 3$ ($b=2, m=32$, $D(3) \ge 1$): $1 \times 4$ doodle $v[0] = [1, 30, 1, 0]$, $h = 0$, cell $C = (0, 3)$ ($Y^3 R = 1$). Direct drawing levels $1..6$: $0$ non-zero mod-$8$ drawn lines inside $C$; at Level $6$, grandchild $((0,0),(0,0))$ has $256/256$ $32$-bubbles while grandchild $((1,0),(0,0))$ has $0/256$.

- $j = 4$ ($b=2, m=64$, $D(4) \ge 2$): Explicit $4 \times 4$ witness doodle at $C = (3, 3)$ with $d = 1$ descendant $u = ((0,0),)$ mixed: subcell $v_0 = (0,0)$ hits its first $64$-bubbles at $+5$ levels ($2/1024$, e.g. word `((0,0),(0,1),(1,1),(1,1),(0,1))`), while $v_1 = (1,0)$ has $0$ through $+5$ (and algebraically `NO_64`).

Weakest unverified step: Whether $D(j) = \min\{k \ge 1 : \binom{k+2}{2} \ge j\}$ holds for $j \ge 17$ is a conjecture only, not proved.

### Attack 4: White-Block Corollary & the $z = X^2 Y^2 P$ Criterion

#### 4.1 White-Block 8-Colour Homogeneity on Conant's Gasket (Blank Page) — NOT BROKEN (Blank Page Only)

- Measured (direct drawing, Levels $1..10$, up to $1024 \times 1024$): At Level $10$, $2$-bubbles cover $0.25525$ of the page ($62{,}690$ `AE_8`, $204{,}962$ `NO_8`), with $0$ adjacent white-edge pairs having opposite $8$-colour fates at every level $1..10$.

- Computer-exhaustive (all levels $L = 1..\infty$ across shared white edges): The 15 variables of $\text{basis}(3)$ are closed mod $2$ under $L_{e,f}$. Running exact BFS over all reachable adjacent cell pairs sharing a white edge in $(\mathbb{Z}/2)^{15} \times (\mathbb{Z}/2)^{15}$ from the blank page across all levels yields:

- Horizontal pairs: $482$ reachable white-edge pairs; $10$ both-$2$-bubble pairs, $0$ with different $8$-colour fates.

- Vertical pairs: $424$ reachable white-edge pairs; $16$ both-$2$-bubble pairs, $0$ with different $8$-colour fates.

- Weakest unverified logical step on the blank page: The all-level pair BFS exhausts every pair of $2$-bubbles sharing a Level-$L$ white edge at any level $L \ge 1$; it does not independently prove that two $2$-bubbles at different levels cannot belong to the same connected component of the open white set via non-bubble white corridors or diagonal/multi-scale junctions without ever inducing a same-level adjacent white-edge pair after refinement (though any two cells connected by a path inside an open white block do induce a same-level white-edge chain of white cells once subdivided to the finest level of the covering).

#### 4.2 General-Doodle Counterexample to White-Block Homogeneity — BROKEN (if applied beyond blank page)

If the white-block corollary is applied to arbitrary doodles rather than only the blank page, it fails immediately:

- Parameters: $b = 2$, $m = 8$.

- Doodle: $4 \times 4$ grid with $h[2][0] = 1$, $h[2][2] = 1$, and all other $v[p][q] = h[p][q] = 0$.

- Cells & shared white edge: Level-$0$ adjacent cells $C_1 = (2, 3)$ and $C_2 = (3, 3)$, separated by the white vertical edge $v[3][3] = 0$.

- Direct-drawing check (Levels $1..5$): Neither $C_1$ nor $C_2$ ever receives a non-zero mod-$2$ drawn line (`nz2 = 0` at every level $1..5$; both are $2$-bubbles, hence form a single connected white block across $v[3][3]=0$). At Level $5$, direct drawing yields $11/1024$ $8$-bubbles inside $C_1$ (`AE_8`) and $0/1024$ $8$-bubbles inside $C_2$ (algebraically `NO_8`).

#### 4.3 "With $z = X^2 Y^2 P$, $z$ even means white" — BROKEN ON THE BLANK PAGE (at 2-bubbles)

On the blank page ($b = 2, m = 8$), $z = X^2 Y^2 P \pmod 2$ fails in both directions as a classifier of $8$-colour fate on $2$-bubbles (white blocks of the $2$-colour gasket):

-

Counterexample ($z$ even, yet `NO_8`):

- Blank page ($b=2, m=8$), Level $3$, cell $(5, 3)$, digit address `[(1,0), (0,1), (1,1)]` (and equally Level $3$, cell $(6, 7)$, digit address `[(1,1), (1,1), (0,1)]`).

- Exact running sums at Level $3$: $(5, 3)$ has $P=6, R=4, z = X^2 Y^2 P = 2 \pmod 8$ (even); $(6, 7)$ has $P=2, R=4, z = 4 \pmod 8$ (even).

- Direct-drawing check (Levels $4..9$):** Both cells draw **$0$ non-zero mod-$2$ lines (both are $2$-bubbles) and contain $0/4096$ $8$-bubbles at Level $9$ (algebraically `NO_8`).

-

Counterexample ($z$ odd, yet `AE_8`):

- Blank page ($b=2, m=8$), Level $5$, cell $(9, 16)$, digit address `[(0,1), (1,0), (0,0), (0,0), (1,0)]`.

- Exact running sums at Level $5$: $z = X^2 Y^2 P = 5 \pmod 8$ (odd), $X Y^2 R = 4 \pmod 8$.

- Direct-drawing check (Levels $6..10$): Cell $(9, 16)$ draws $0$ non-zero mod-$2$ lines through Level $10$, and direct drawing exhibits $2/256$ $8$-bubbles at Level $9$ (first at $(146, 268)$, digit address `[(0,1),(1,0),(0,0),(0,0),(1,0),(0,1),(0,1),(1,0),(0,0)]`, confirmed by direct drawing at Level $10$ to have $0$ non-zero mod-$8$ drawn lines inside it) and $18/1024$ $8$-bubbles at Level $10$.

Exact algebraic diagnosis (computer-exhaustive):

- Across all $512$ $B_1$-states in $(\mathbb{Z}/2)^{15}$, purity is governed by $R(0,2) \pmod 2$: the $256$ pure $2$-bubbles ($R(0,2) = 0$, which includes all $26$ blank-page reachable $2$-bubbles) have exact $8$-colour fate bit

$$F = X Y^2 P + X^2 Y P + X Y R + X^2 Y^2 P + X Y^2 R \pmod 2 \qquad (F = 0 \iff \text{AE}_8).$$

- Across all $26$ blank-page reachable $2$-bubbles, $(X^2 Y^2 P, X Y^2 R, \text{fate}) \in \{0,1\}^3$ realizes all $8$ combinations (e.g. $4$ states with $z=0, \text{NO}_8$ and $4$ states with $z=1, \text{AE}_8$).

- On 4-bubbles ($K_{2\to 3}$), the $B_2$ relations collapse $F$ to $\zeta_2 = X^2 Y^2 P + X Y^2 R \pmod 2$. On the blank page through Level $7$, all $234$ $4$-bubbles happen to satisfy $X Y^2 R \equiv 0 \pmod 2$ ($0$ mismatches between $z$ and $\zeta_2$), which is why the author's formula works if restricted to blank-page $4$-bubbles—but it is false for blank-page $2$-bubbles (white blocks) and false for general-doodle $4$-bubbles (since $w(R, 1, 2) = 2$ leaves $X Y^2 R$ unconstrained in $B_2$).

### Attack 5: Independent Exact Recomputation of $17/40$ (No Reversed Random Walk)

Verdict: NOT BROKEN — PROVED $= 17/40$.

Without using any reversed random walk, we formulated the forward absorbing Markov chain from the blank page $(P, R) = (1, 1)$ on the exact closed mod-$2$ state space $(\mathbb{Z}/2)^{15}$ (where each cell branches uniformly with probability $1/4$ to its $4$ children $(e, f) \in \{0,1\}^2$):

- Stopped at first entry into $B_1$ (2-bubbles):

- Exact reachable state graph: $510$ states total — $484$ transient states and $26$ absorbing $2$-bubble states ($13$ with $F=0$ [`AE_8`], $13$ with $F=1$ [`NO_8`]; all $26$ have $R(0,2) = 0$, confirming $D = 0$ on the blank page).

- Exact forward bisimulation lumping collapses the $484$ transient states to $22$ lumped transient classes.

- Solving $(I - Q) h = b$ in exact rational arithmetic over $\mathbb{Q}$ (`DomainMatrix`, exact residual $= 0$) gives:

$$P(\text{hit any } 2\text{-bubble}) = 1, \qquad P(\text{hit AE}_8\text{ } 2\text{-bubble}) = \frac{17}{40} = 0.425.$$

- Independent cross-check (stopped at `B2_mod2` instead of $B_1$):

- $504$ transient states $\to$ $44$ lumped transient classes, $6$ absorbing states; exact $\mathbb{Q}$-solve (residual $= 0$) again yields $17/40$.

(Note: Direct drawing at Level $10$ shows $2$-bubble measure $0.25525$ and `AE_8` $2$-bubble measure $0.05979$ because the blank page absorbs into $2$-bubbles slowly across levels; the $17/40$ value is the exact $L \to \infty$ limiting measure of the `AE_8` white blocks.)

### Summary of Open / Weakest Unverified Steps

- General $j \ge 17$ Fate Law & $D(j)$ formula: Proved/computer-exhaustive only for $j = 1..16$. Completing a general-$j$ proof requires replacing the broken "higher sums become divisible by $2^{j-2}$ after boundedly many levels" claim with an explicit proof that the finitely many weighted coordinates $2^{w(u)} u$ with $w(u) < j + 2$ contract into $2^{j-2} L_1(K_{2\to 4}) + B_{j+2}$ at finite depth $d(j)$ (and proving the conjectured $D(j) = \min\{k\ge 1 : \binom{k+2}{2} \ge j\}$).

- Blank-page white-block connectedness across scales: Same-level shared white-edge adjacency is exhaustively ruled out for all $L = 1..\infty$; multi-level topological connectedness of open white components via non-bubble white gaps was not separately formalized beyond grid-refinement equivalence.

- Blank-page $z = X^2 Y^2 P$ on $4$-bubbles at $L \ge 8$: Verified $X Y^2 R \equiv 0 \pmod 2$ on all $234$ blank-page $4$-bubbles for $L \le 7$; whether $X Y^2 R \equiv 0 \pmod 2$ holds on all $1{,}102$ reachable blank-page $4$-bubble states in $\overline{S}_3$ was not individually re-tabulated (though $z$ is already refuted as stated on blank-page $2$-bubbles and general-doodle $4$-bubbles).

5:16AM, 12/31/26

