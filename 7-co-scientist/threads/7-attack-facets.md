

statement-a330569.leanstatement-a328079.leanconant_facets.texproof-a328078.leanproof-a328079.leanproof-a330569.leanstatement-a328078.lean

THREAD 1 - BREAK THE FACET INVENTORYATTACHED: conant_facets.tex (our note; it draws in McIlroy's orientation, rays from the lower left, so it is upside down relative to the setup below) and six .lean files from the public project lefttosolve2/open-math-agents. Those Lean files are NOT ours and concern region counts only. No Lean file covers the facet shapes. Attack the version in the attached note, which is newer than any copy elsewhere in this project.
SETUP (self-contained)Fix b, m >= 2. The unit square is a grid of cells; column p is counted from the left, row q from the top. One LEVEL adds b-1 evenly spaced vertical rays in every gap, coming down from the top, then b-1 horizontal rays in every gap, coming in from the left. A ray's colour at any point is the sum mod m of the colours of the lines it has crossed so far, frame included. Old lines keep their colours. BLANK PAGE: one cell, frame colour 1. DOODLE: any colours in Z/m on the sides of a starting grid (left side v, top side h). A cell is a BUBBLE if every line drawn inside it at every later level has colour 0.Running sums: P(p,q) = sum_{k<=q} h(p,k); R(p,q) = sum_{k<=p} v(k,q); X and Y are STRICT running sums over columns and rows. With T_e = R + (b-1)XP + eP, the child (bp+e, bq+f) has R' = T_e and P' = P + (b-1)Y T_e + f T_e. New verticals in a cell have colour P, new horizontals T_e. Conant's gasket is b = m = 2.
RULES OF ENGAGEMENTYour job is to BREAK the claims below, not to confirm them. Write your own code from the definitions; first test it against direct drawing of segments at small levels. Use exact arithmetic. A counterexample must give b, m, the doodle, the cell's digit address, the level, and a direct-drawing check that does not use the running sums. If you cannot break a claim, say "not broken", state the exact range tested, and name the weakest logical step you could not verify. Keep measured, computer-exhaustive and proved apart. Included access only: no paid tools, outreach or uploads.
CLAIMS (b=m=2, blank page). G_n is the drawing at level n on [0,2^n]^2; a FACET is a region the drawn segments cut the square into; shapes are width x height; R_0,R_1,R_2,... = 1,2,3,5,9,... (R_k = 2^(k-1)+1 for k>=1).F1. Every facet with both sides >= 3 has shape R_k x R_k, R_k x R_{k+1}, R_k x 2R_k, R_{k+1} x 2R_k, 2R_k x R_{k+2} or 2R_k x R_{k+1}. All other facets are 1xR_k, 1x2R_k, 2xR_k, R_kx1, 2R_kx1, R_kx2, 2x4 or 4x2. Every facet is a rectangle.F2. For a facet F of size w x h with w,h >= 3, exactly one facet of G_{n+1} inside the double of F has size at least (2w-2) x (2h-2).HOW WE PROVED IT (attack this). A facet is followed by the array of its cells' tallies (P,R,XP,YP,YR,XYP mod 2). Strips of >= 3 columns or rows with period <= 2 are shortened, two lines at a time, to 8 or 9 lines. A "type" is the shortened array plus side lengths (a shortened side kept as 2^i+1 or 2^i+2). The claim is that children's types depend only on the parent's type, and that the computer closes at 260 types, the last new ones at level 10, with no shortened side over 10. If only one side was shortened and the other is >= 3, the exponent itself is also part of the type. That is a REPAIR: an earlier referee found 8 one-sided types whose child map was ill-defined without it. Test the repaired version.ATTACKS WANTED1. Independent facet census by flood fill or union-find on drawn segments, as far as memory allows (beyond n=15 if you can, e.g. by streaming rows). Report any shape outside F1.2. Test the lemma the proof rests on: take real facets and artificial tally arrays with long strips, lengthen them by 2, 4, 6 lines, and compare the children's types. Find two arrays of one type with different children.3. Recompute the set of types from scratch with a different shortening rule (threshold 12 or 14). Any new shape, or any failure to close, is a break.4. Test F2 on every facet up to your largest level.

4:09AM, 12/31/26

Worked for 9 minutes 8 seconds

Auditing the facet inventory claims, the running-sum dynamics, and the shortening-based finite-state proof for Conant's gasket ($b = m = 2$). Inspecting the attached proof note to extract exact definitions, state encodings, and the repaired type transition rules.

Worked for 2 minutes 3 seconds

Analyzed conant_facets.tex #L1-800

Files used:

 Files used and referenced (1)

conant_facets.tex

The proof note derives a 6-parity cell state $(P, R, XP, YP, YR, XYP)$ and claims that shortening period-$\le 2$ strips of $>9$ lines to $8$ or $9$ lines closes at 260 facet types by level 10, with 68 types having both sides $\ge 3$. Auditing the exact cell dynamics first by comparing direct ray-crossing segment drawing against the running-sum recurrence and checking the 81-state automaton and McIlroy orientation examples through level 8.

Worked for 45 seconds

Ran mkdir

Command Line Input:

```
$ mkdir -p ~/workspace/.scratch/bb88b36a-73f4-49c8-ae61-52fe838fe4c6 && gcc --version | head -n 1 && free -h && nproc
```

Command Line Output:

```
gcc (Debian 12.2.0-14+deb12u1) 12.2.0
               total        used        free      shared  buff/cache   available
Mem:            32Gi       496Mi        31Gi        48Ki       185Mi        31Gi
Swap:             0B          0B          0B
4
```

Ran Python script

Command Line Input:

```
$ python3 <<'PY'
import numpy as np

# 1. Direct drawing from literal ray-crossing definition (prompt orientation: p=col from left, q=row from top)
def draw_direct(n, b=2, m=2):
    # Level 0: 1x1 cell, left side v=1, top side h=1
    v = np.ones((1, 1), dtype=np.uint8)
    h = np.ones((1, 1), dtype=np.uint8)
    for lvl in range(n):
        W, H = v.shape
        v_new = np.zeros((b*W, b*H), dtype=np.uint8)
        h_new = np.zeros((b*W, b*H), dtype=np.uint8)
        # Old lines keep their colours
        for p in range(W):
            for q in range(H):
                v_new[b*p, b*q:b*q+b] = v[p, q]
                h_new[b*p:b*p+b, b*q] = h[p, q]
        # Add b-1 vertical rays in every gap, coming down from top (q=0..H-1)
        for p in range(W):
            acc = 0
            for q in range(H):
                acc = (acc + int(h[p, q])) % m
                for e in range(1, b):
                    v_new[b*p + e, b*q:b*q+b] = acc
        # Add b-1 horizontal rays in every gap, coming in from left (p'=0..b*W-1)
        # Crossing ALL vertical lines (old + new) at row b*q + f
        for q in range(H):
            acc = 0
            for p_fine in range(b*W):
                acc = (acc + int(v_new[p_fine, b*q])) % m
                for f in range(1, b):
                    h_new[p_fine, b*q + f] = acc
        v, h = v_new, h_new
    return v, h

# 2. Running-sum 6-tuple (P, R, XP, YP, YR, XYP) transition for b=m=2
def step_state_b2m2(v, h, P, R, XP, YP, YR, XYP, e, f):
    Te = R ^ XP ^ (e & P)
    v_c = P if e == 1 else v
    h_c = Te if f == 1 else h
    R_c = Te
    P_c = P ^ YR ^ XYP ^ (e & YP) ^ (f & Te)
    # P'(2p, 2q+f) = P ^ YR ^ XYP ^ (f & (R ^ XP))
    P_c0 = P ^ YR ^ XYP ^ (f & (R ^ XP))
    XP_c = XYP ^ (f & XP) ^ (e & P_c0)
    # P'(2p+e, 2q) = P ^ YR ^ XYP ^ (e & YP)
    P_ce0 = P ^ YR ^ XYP ^ (e & YP)
    YP_c = YR ^ XYP ^ (e & YP) ^ (f & P_ce0)
    YR_c = f & Te
    if e == 0 and f == 0:
        XYP_c = XYP
    elif e == 1 and f == 0:
        XYP_c = YR
    elif e == 0 and f == 1:
        XYP_c = 0
    else:
        XYP_c = P
    return (v_c, h_c, P_c, R_c, XP_c, YP_c, YR_c, XYP_c)

def draw_by_states(n):
    # Level 0: v=1, h=1, P=1, R=1, XP=0, YP=0, YR=0, XYP=0
    grid = np.zeros((1, 1, 8), dtype=np.uint8)
    grid[0, 0] = [1, 1, 1, 1, 0, 0, 0, 0]
    for lvl in range(n):
        W, H, _ = grid.shape
        new_grid = np.zeros((2*W, 2*H, 8), dtype=np.uint8)
        for p in range(W):
            for q in range(H):
                st = tuple(int(x) for x in grid[p, q])
                for e in (0, 1):
                    for f in (0, 1):
                        new_grid[2*p+e, 2*q+f] = step_state_b2m2(*st, e, f)
        grid = new_grid
    return grid

# Verify equivalence for n=0..8
for n in range(9):
    v_dir, h_dir = draw_direct(n)
    grid = draw_by_states(n)
    v_st = grid[:, :, 0]
    h_st = grid[:, :, 1]
    assert np.array_equal(v_dir, v_st), f"v mismatch at n={n}"
    assert np.array_equal(h_dir, h_st), f"h mismatch at n={n}"
    # Also verify running sums computed directly from v_dir, h_dir!
    P_dir = np.cumsum(h_dir, axis=1) % 2
    R_dir = np.cumsum(v_dir, axis=0) % 2
    XP_dir = np.zeros_like(P_dir)
    XP_dir[1:, :] = np.cumsum(P_dir[:-1, :], axis=0) % 2
    YP_dir = np.zeros_like(P_dir)
    YP_dir[:, 1:] = np.cumsum(P_dir[:, :-1], axis=1) % 2
    YR_dir = np.zeros_like(R_dir)
    YR_dir[:, 1:] = np.cumsum(R_dir[:, :-1], axis=1) % 2
    XYP_dir = np.zeros_like(P_dir)
    XYP_dir[1:, :] = np.cumsum(YP_dir[:-1, :], axis=0) % 2
    assert np.array_equal(P_dir, grid[:, :, 2]), f"P mismatch at n={n}"
    assert np.array_equal(R_dir, grid[:, :, 3]), f"R mismatch at n={n}"
    assert np.array_equal(XP_dir, grid[:, :, 4]), f"XP mismatch at n={n}"
    assert np.array_equal(YP_dir, grid[:, :, 5]), f"YP mismatch at n={n}"
    assert np.array_equal(YR_dir, grid[:, :, 6]), f"YR mismatch at n={n}"
    assert np.array_equal(XYP_dir, grid[:, :, 7]), f"XYP mismatch at n={n}"
print("EXACT equivalence verified for v, h, P, R, XP, YP, YR, XYP on n=0..8!")

# Check 81-state machine
init = (1, 1, 1, 1, 0, 0, 0, 0)
visited = {init}
queue = [init]
while queue:
    st = queue.pop()
    for e in (0, 1):
        for f in (0, 1):
            nxt = step_state_b2m2(*st, e, f)
            if nxt not in visited:
                visited.add(nxt)
                queue.append(nxt)
print(f"Total reachable (v,h,s) states from G_0: {len(visited)}")
s_only = {st[2:] for st in visited}
print(f"Total reachable 6-tuples s from G_0: {len(s_only)} (out of 64)")

# Check McIlroy coordinates in G_5 and G_6
# Remember: McIlroy orientation has (p, q) where q is from bottom, so our q IS McIlroy's q!
# Wait: in our draw_direct, rays come from q=0 (top) and p=0 (left).
# In McIlroy, rays come from q=0 (bottom) and p=0 (left), so (p, q) in our grid IS literally McIlroy's (p, q)!
def find_facets_floodfill(v, h):
    W, H = v.shape
    seen = np.zeros((W, H), dtype=bool)
    facets = []
    for p in range(W):
        for q in range(H):
            if not seen[p, q]:
                stack = [(p, q)]
                seen[p, q] = True
                cells = []
                while stack:
                    x, y = stack.pop()
                    cells.append((x, y))
                    # Left neighbor (x-1, y): separated by v[x, y]
                    if x > 0 and v[x, y] == 0 and not seen[x-1, y]:
                        seen[x-1, y] = True
                        stack.append((x-1, y))
                    # Right neighbor (x+1, y): separated by v[x+1, y]
                    if x + 1 < W and v[x+1, y] == 0 and not seen[x+1, y]:
                        seen[x+1, y] = True
                        stack.append((x+1, y))
                    # Up/prev-q neighbor (x, y-1): separated by h[x, y]
                    if y > 0 and h[x, y] == 0 and not seen[x, y-1]:
                        seen[x, y-1] = True
                        stack.append((x, y-1))
                    # Down/next-q neighbor (x, y+1): separated by h[x, y+1]
                    if y + 1 < H and h[x, y+1] == 0 and not seen[x, y+1]:
                        seen[x, y+1] = True
                        stack.append((x, y+1))
                xs = [c[0] for c in cells]
                ys = [c[1] for c in cells]
                x0, x1 = min(xs), max(xs)
                y0, y1 = min(ys), max(ys)
                is_rect = (len(cells) == (x1 - x0 + 1) * (y1 - y0 + 1))
                facets.append((x0, y0, x1 - x0 + 1, y1 - y0 + 1, is_rect))
    return facets

for n in (5, 6):
    v, h = draw_direct(n)
    facets = find_facets_floodfill(v, h)
    non_rects = [f for f in facets if not f[4]]
    print(f"G_{n}: {len(facets)} facets, non-rectangles={len(non_rects)}")
    for (x0, y0, w, hh, _) in facets:
        if (n == 5 and (w, hh) == (4, 3)) or (n == 6 and (w, hh) == (6, 5)):
            print(f"  G_{n} shape {w}x{hh} at ({x0}, {y0})")
PY
```

Command Line Output:

```
EXACT equivalence verified for v, h, P, R, XP, YP, YR, XYP on n=0..8!
Total reachable (v,h,s) states from G_0: 81
Total reachable 6-tuples s from G_0: 35 (out of 64)
G_5: 325 facets, non-rectangles=0
  G_5 shape 4x3 at (2, 25)
G_6: 1201 facets, non-rectangles=0
  G_6 shape 6x5 at (5, 51)
[stderr]
OpenBLAS WARNING - could not determine the L2 cache size on this system, assuming 256k
```

Direct ray-crossing drawing matches the 6-parity recurrence exactly through $G_8$, yielding 81 reachable cell states (35 distinct 6-tuples) and confirming the $4\times 3$ facet at $(2, 25)$ in $G_5$ and $6\times 5$ facet at $(5, 51)$ in $G_6$. Implementing the repaired facet-type closure from scratch at shortening thresholds 10, 12, 14, and 16 to test closure, check for any hidden ill-defined transitions, and compare all resulting facet shapes against F1 and F2.

Worked for 1 minute 7 seconds

Run Python script

Command Line Input:

```
$ python3 <<'PY'
import numpy as np
from collections import deque, defaultdict

# Exact 6-tuple transition: s = (P, R, XP, YP, YR, XYP)
def step_s(s, e, f):
    P, R, XP, YP, YR, XYP = s
    Te = R ^ XP ^ (e & P)
    R_c = Te
    P_c = P ^ YR ^ XYP ^ (e & YP) ^ (f & Te)
    P_c0 = P ^ YR ^ XYP ^ (f & (R ^ XP))
    XP_c = XYP ^ (f & XP) ^ (e & P_c0)
    P_ce0 = P ^ YR ^ XYP ^ (e & YP)
    YP_c = YR ^ XYP ^ (e & YP) ^ (f & P_ce0)
    YR_c = f & Te
    if e == 0 and f == 0:
        XYP_c = XYP
    elif e == 1 and f == 0:
        XYP_c = YR
    elif e == 0 and f == 1:
        XYP_c = 0
    else:
        XYP_c = P
    return (P_c, R_c, XP_c, YP_c, YR_c, XYP_c)

# Precompute lookup table for 6-bit integer encoding of s
# Bit layout: P=bit0, R=bit1, XP=bit2, YP=bit3, YR=bit4, XYP=bit5
def enc_s(s):
    return s[0] | (s[1]<<1) | (s[2]<<2) | (s[3]<<3) | (s[4]<<4) | (s[5]<<5)

def dec_s(x):
    return (x&1, (x>>1)&1, (x>>2)&1, (x>>3)&1, (x>>4)&1, (x>>5)&1)

STEP_TBL = np.zeros((64, 2, 2), dtype=np.uint8)
for x in range(64):
    s = dec_s(x)
    for e in (0, 1):
        for f in (0, 1):
            STEP_TBL[x, e, f] = enc_s(step_s(s, e, f))

def find_max_period2_strips(seq):
    """Find all maximal contiguous intervals [a, b) of length >= 3 where seq[i] == seq[i+2]."""
    n = len(seq)
    strips = []
    i = 0
    while i < n - 2:
        if seq[i] == seq[i+2]:
            j = i + 2
            while j < n and seq[j] == seq[j-2]:
                j += 1
            strips.append((i, j))
            # Note: next strip could start at j-1 (overlap by 1)
            i = j - 1
        else:
            i += 1
    return strips

def shorten_axis(arr, axis, threshold):
    """
    Shorten every strip of length >= threshold (i.e. > threshold-1)
    to threshold-2 or threshold-1, two lines at a time.
    For conant_facets.tex: 'more than 9 lines to 8 or 9' => threshold = 10.
    Returns: (shortened_arr, was_shortened, removed_count, strip_info)
    """
    # Represent slices along `axis` as hashable tuples
    if axis == 0:
        lines = [tuple(arr[i, :].tolist()) for i in range(arr.shape[0])]
    else:
        lines = [tuple(arr[:, j].tolist()) for j in range(arr.shape[1])]
    n = len(lines)
    strips = [st for st in find_max_period2_strips(lines) if (st[1] - st[0]) >= threshold]
    if not strips:
        return arr, False, 0, []
    # Check if multiple strips >= threshold
    assert len(strips) == 1, f"MULTIPLE strips >= {threshold}: {strips} in length {n}"
    a, b = strips[0]
    L = b - a
    # Remove pairs until length is threshold-2 or threshold-1
    # i.e. target_L = threshold - 2 if (L - (threshold - 2)) % 2 == 0 else threshold - 1
    target_L = (threshold - 2) if ((L - (threshold - 2)) % 2 == 0) else (threshold - 1)
    removed = L - target_L
    assert removed > 0 and removed % 2 == 0
    keep_idx = list(range(0, a + target_L)) + list(range(b, n))
    if axis == 0:
        new_arr = arr[keep_idx, :]
    else:
        new_arr = arr[:, keep_idx]
    return new_arr, True, removed, [(a, b, L, target_L)]

def verify_valid_facet_array(arr):
    """Verify the 7 facet running-sum consistency equations on arr (shape W x H)."""
    W, H = arr.shape
    P   = (arr >> 0) & 1
    R   = (arr >> 1) & 1
    XP  = (arr >> 2) & 1
    YP  = (arr >> 3) & 1
    YR  = (arr >> 4) & 1
    XYP = (arr >> 5) & 1
    # P depends only on col
    if H > 1 and not np.all(P[:, 1:] == P[:, :-1]): return False, "P varies along col"
    # R depends only on row
    if W > 1 and not np.all(R[1:, :] == R[:-1, :]): return False, "R varies along row"
    # XP[p+1, q] = XP[p, q] ^ P[p, q]
    if W > 1 and not np.all(XP[1:, :] == (XP[:-1, :] ^ P[:-1, :])): return False, "XP mismatch"
    # YP[p, q+1] = YP[p, q] ^ P[p, q]
    if H > 1 and not np.all(YP[:, 1:] == (YP[:, :-1] ^ P[:, :-1])): return False, "YP mismatch"
    # YR[p, q+1] = YR[p, q] ^ R[p, q]
    if H > 1 and not np.all(YR[:, 1:] == (YR[:, :-1] ^ R[:, :-1])): return False, "YR mismatch"
    # XYP[p+1, q] = XYP[p, q] ^ YP[p, q]
    if W > 1 and not np.all(XYP[1:, :] == (XYP[:-1, :] ^ YP[:-1, :])): return False, "XYP col mismatch"
    # XYP[p, q+1] = XYP[p, q] ^ XP[p, q]
    if H > 1 and not np.all(XYP[:, 1:] == (XYP[:, :-1] ^ XP[:, :-1])): return False, "XYP row mismatch"
    return True, "ok"

def subdivide_facet(arr):
    """
    Given facet array `arr` (W x H of 6-bit ints), double it, draw new verticals & horizontals,
    and return list of child facets: (x0, x1, y0, y1, child_arr) in fine coords [0, 2W) x [0, 2H).
    """
    W, H = arr.shape
    # Double array
    fine = np.zeros((2*W, 2*H), dtype=np.uint8)
    for e in (0, 1):
        for f in (0, 1):
            fine[e::2, f::2] = STEP_TBL[arr, e, f]
    # Vertical cuts: in column p, new vertical at fine x = 2p+1 iff P(p, 0) == 1
    P_col = arr[:, 0] & 1
    v_cuts = [0]
    for p in range(W):
        if P_col[p] == 1:
            v_cuts.append(2*p + 1)
    v_cuts.append(2*W)

    children = []
    for si in range(len(v_cuts) - 1):
        x0, x1 = v_cuts[si], v_cuts[si+1]
        # Inside slab [x0, x1), find horizontal cuts at fine y = 2q+1
        # Use leftmost fine col x0: corresponds to coarse p = x0//2, e = x0%2
        p_rep = x0 // 2
        e_rep = x0 % 2
        h_cuts = [0]
        for q in range(H):
            cell = int(arr[p_rep, q])
            P = cell & 1
            R = (cell >> 1) & 1
            XP = (cell >> 2) & 1
            Te = R ^ XP ^ (e_rep & P)
            # Sanity check: Te must be constant across slab [x0, x1)
            for fx in range(x0, x1):
                c2 = int(arr[fx//2, q])
                Te2 = ((c2>>1)&1) ^ ((c2>>2)&1) ^ ((fx%2) & (c2&1))
                assert Te2 == Te, "Slab Te not constant!"
            if Te == 1:
                h_cuts.append(2*q + 1)
        h_cuts.append(2*H)
        for sj in range(len(h_cuts) - 1):
            y0, y1 = h_cuts[sj], h_cuts[sj+1]
            children.append((x0, x1, y0, y1, fine[x0:x1, y0:y1]))
    return children

def parse_power2_plus(val):
    """If val == 2^i + a with a in {1, 2} and i >= 2, return (i, a), else None."""
    for a in (1, 2):
        rem = val - a
        if rem > 0 and (rem & (rem - 1)) == 0:
            i = rem.bit_length() - 1
            return (i, a)
    return None

def run_closure(threshold=10, repaired=True, verbose=True):
    """
    Run facet type closure with shortening threshold (strips >= threshold shortened to threshold-2 or threshold-1).
    Type tuple:
      (arr_bytes, arr_shape, w_spec, h_spec, exp_info)
    where:
      w_spec = ('exact', w) if not shortened else ('short', a)  (meaning true length 2^i + a, a in {1,2})
      h_spec = ('exact', h) if not shortened else ('short', b)
      exp_info:
        - if both exact: None
        - if both short: ('diff', i - j)
        - if w short, h exact: ('w_exp', i) if (repaired and h >= 3) else None
        - if w exact, h short: ('h_exp', j) if (repaired and w >= 3) else None
    Wait: we also check that every transition is strictly well-defined!
    """
    # Start with G_0: 1x1 cell with s = (P=1, R=1, XP=0, YP=0, YR=0, XYP=0)
    init_arr = np.array([[enc_s((1, 1, 0, 0, 0, 0))]], dtype=np.uint8)
    init_type = (init_arr.tobytes(), (1, 1), ('exact', 1), ('exact', 1), None)

    # Keep track of first level seen, and concrete representative exponents (i, j) to verify well-definedness
    # Even better: do symbolic transition directly from type, and assert EVERY requirement!
    seen = {init_type: 0}
    q = deque([(init_type, 0)])
    transitions = {}
    anomalies = []
    max_short_side = 0
    edge_cases = defaultdict(int)

    while q:
        t, lvl = q.popleft()
        arr_bytes, (ws, hs), w_spec, h_spec, exp_info = t
        arr = np.frombuffer(arr_bytes, dtype=np.uint8).reshape((ws, hs))
        max_short_side = max(max_short_side, ws, hs)

        ok, msg = verify_valid_facet_array(arr)
        if not ok:
            anomalies.append(f"Invalid facet array at lvl {lvl}: {msg}")

        # Identify shortened strip (if any) in parent arr
        w_short = (w_spec[0] == 'short')
        h_short = (h_spec[0] == 'short')

        if w_short:
            w_strips = [st for st in find_max_period2_strips([tuple(arr[i,:].tolist()) for i in range(ws)]) if (st[1]-st[0]) >= threshold - 2]
            if len(w_strips) != 1:
                anomalies.append(f"Parent w_short has {len(w_strips)} strips >= {threshold-2}: {w_strips} in ws={ws}")
            w_strip = w_strips[0] if w_strips else None
        else:
            w_strip = None

        if h_short:
            h_strips = [st for st in find_max_period2_strips([tuple(arr[:,j].tolist()) for j in range(hs)]) if (st[1]-st[0]) >= threshold - 2]
            if len(h_strips) != 1:
                anomalies.append(f"Parent h_short has {len(h_strips)} strips >= {threshold-2}: {h_strips} in hs={hs}")
            h_strip = h_strips[0] if h_strips else None
        else:
            h_strip = None

        children = subdivide_facet(arr)
        child_types = []

        for (x0, x1, y0, y1, carr) in children:
            cw_sim = x1 - x0
            ch_sim = y1 - y0

            # Determine if child crosses parent's shortened strip in x / y
            crosses_w = False
            if w_short and w_strip is not None:
                sa, sb = w_strip
                # Doubled strip occupies fine cols [2*sa, 2*sb)
                # Does child intersect [2*sa, 2*sb)?
                ov_x = max(0, min(x1, 2*sb) - max(x0, 2*sa))
                if ov_x > 0:
                    # Check if it crosses the ENTIRE doubled strip!
                    if x0 <= 2*sa and x1 >= 2*sb:
                        crosses_w = True
                    else:
                        # Must be P=1 on strip (cut into slabs of width 2, or boundary half-cell)
                        P_strip = arr[sa, 0] & 1
                        if P_strip != 1:
                            anomalies.append(f"Partial overlap with P=0 w_strip! x=[{x0},{x1}), 2S=[{2*sa},{2*sb})")
                        edge_cases['non_crossing_w_strip_overlap'] += 1
            crosses_h = False
            if h_short and h_strip is not None:
                sa, sb = h_strip
                ov_y = max(0, min(y1, 2*sb) - max(y0, 2*sa))
                if ov_y > 0:
                    if y0 <= 2*sa and y1 >= 2*sb:
                        crosses_h = True
                    else:
                        edge_cases['non_crossing_h_strip_overlap'] += 1

            # Shorten child array
            carr_w, cw_did_short, cw_rem, cw_sinfo = shorten_axis(carr, 0, threshold)
            carr_wh, ch_did_short, ch_rem, ch_sinfo = shorten_axis(carr_w, 1, threshold)
            # Also check commutativity of shortening order!
            carr_h_alt, _, _, _ = shorten_axis(carr, 1, threshold)
            carr_hw_alt, _, _, _ = shorten_axis(carr_h_alt, 0, threshold)
            assert np.array_equal(carr_wh, carr_hw_alt), "Shortening order did NOT commute!"

            # Check crossing => period 2 forced & shortened!
            if crosses_w and not cw_did_short:
                anomalies.append(f"Child crossed w_strip but was NOT shortened! cw_sim={cw_sim}, lvl={lvl}")
            if crosses_h and not ch_did_short:
                anomalies.append(f"Child crossed h_strip but was NOT shortened! ch_sim={ch_sim}, lvl={lvl}")

            # Compute child w_spec and exponent expression (symbolic: ('exact_val', v) or ('i_plus_1', ) or ('j_plus_1', ))
            # For width:
            if crosses_w:
                delta_w = 2 * ws - cw_sim
                a_parent = w_spec[1]
                a_child = 2 * a_parent - delta_w
                if a_child not in (1, 2):
                    anomalies.append(f"BAD a_child={a_child} (2*{a_parent}-{delta_w}) at lvl={lvl}")
                cw_spec = ('short', a_child)
                cw_exp_kind = 'i+1'
            elif cw_did_short:
                # Parent w was NOT shortened (or child didn't cross w_strip), so cw_sim IS exact true width!
                assert not w_short or not crosses_w
                parsed = parse_power2_plus(cw_sim)
                if parsed is None:
                    anomalies.append(f"Newly shortened width {cw_sim} not of form 2^i+1 or 2^i+2 at lvl={lvl}")
                    cw_spec = ('short_bad', cw_sim)
                    cw_exp_kind = ('const', -1)
                else:
                    cw_spec = ('short', parsed[1])
                    cw_exp_kind = ('const', parsed[0])
            else:
                cw_spec = ('exact', cw_sim)
                cw_exp_kind = None

            # For height:
            if crosses_h:
                delta_h = 2 * hs - ch_sim
                b_parent = h_spec[1]
                b_child = 2 * b_parent - delta_h
                if b_child not in (1, 2):
                    anomalies.append(f"BAD b_child={b_child} (2*{b_parent}-{delta_h}) at lvl={lvl}")
                ch_spec = ('short', b_child)
                ch_exp_kind = 'j+1'
            elif ch_did_short:
                parsed = parse_power2_plus(ch_sim)
                if parsed is None:
                    anomalies.append(f"Newly shortened height {ch_sim} not of form 2^j+1 or 2^j+2 at lvl={lvl}")
                    ch_spec = ('short_bad', ch_sim)
                    ch_exp_kind = ('const', -1)
                else:
                    ch_spec = ('short', parsed[1])
                    ch_exp_kind = ('const', parsed[0])
            else:
                ch_spec = ('exact', ch_sim)
                ch_exp_kind = None

            # Now compute child exp_info strictly from parent's exp_info!
            # CHECK FOR ILL-DEFINEDNESS!
            cw_is_short = (cw_spec[0] == 'short')
            ch_is_short = (ch_spec[0] == 'short')

            c_exp_info = None
            if cw_is_short and ch_is_short:
                # Need i_child - j_child
                if cw_exp_kind == 'i+1' and ch_exp_kind == 'j+1':
                    assert exp_info is not None and exp_info[0] == 'diff'
                    c_exp_info = ('diff', exp_info[1])
                elif cw_exp_kind == 'i+1' and isinstance(ch_exp_kind, tuple):
                    # Need i+1 - const_j => need parent i!
                    if exp_info is None or exp_info[0] != 'w_exp':
                        anomalies.append(f"ILL-DEFINED: child both-short needs parent i, parent={w_spec}x{h_spec} exp_info={exp_info}, child={cw_spec}x{ch_spec} cw_sim={cw_sim} ch_sim={ch_sim}")
                        c_exp_info = ('ILL_DEFINED',)
                    else:
                        c_exp_info = ('diff', (exp_info[1] + 1) - ch_exp_kind[1])
                elif isinstance(cw_exp_kind, tuple) and ch_exp_kind == 'j+1':
                    # Need const_i - (j+1) => need parent j!
                    if exp_info is None or exp_info[0] != 'h_exp':
                        anomalies.append(f"ILL-DEFINED: child both-short needs parent j, parent={w_spec}x{h_spec} exp_info={exp_info}, child={cw_spec}x{ch_spec} cw_sim={cw_sim} ch_sim={ch_sim}")
                        c_exp_info = ('ILL_DEFINED',)
                    else:
                        c_exp_info = ('diff', cw_exp_kind[1] - (exp_info[1] + 1))
                elif isinstance(cw_exp_kind, tuple) and isinstance(ch_exp_kind, tuple):
                    c_exp_info = ('diff', cw_exp_kind[1] - ch_exp_kind[1])
            elif cw_is_short and not ch_is_short:
                ch_exact = ch_spec[1]
                if repaired and ch_exact >= 3:
                    # Need i_child!
                    if cw_exp_kind == 'i+1':
                        if exp_info is not None and exp_info[0] == 'w_exp':
                            c_exp_info = ('w_exp', exp_info[1] + 1)
                        else:
                            anomalies.append(f"ILL-DEFINED: child w_short & h={ch_exact}>=3 needs parent i, parent={w_spec}x{h_spec} exp_info={exp_info}")
                            c_exp_info = ('ILL_DEFINED',)
                    else:
                        c_exp_info = ('w_exp', cw_exp_kind[1])
                else:
                    c_exp_info = None
                    if not repaired and ch_exact >= 3:
                        edge_cases['unrepaired_w_short_h_ge3'] += 1
            elif not cw_is_short and ch_is_short:
                cw_exact = cw_spec[1]
                if repaired and cw_exact >= 3:
                    # Need j_child!
                    if ch_exp_kind == 'j+1':
                        if exp_info is not None and exp_info[0] == 'h_exp':
                            c_exp_info = ('h_exp', exp_info[1] + 1)
                        else:
                            anomalies.append(f"ILL-DEFINED: child h_short & w={cw_exact}>=3 needs parent j, parent={w_spec}x{h_spec} exp_info={exp_info}")
                            c_exp_info = ('ILL_DEFINED',)
                    else:
                        c_exp_info = ('h_exp', ch_exp_kind[1])
                else:
                    c_exp_info = None
                    if not repaired and cw_exact >= 3:
                        edge_cases['unrepaired_h_short_w_ge3'] += 1

            ct = (carr_wh.tobytes(), carr_wh.shape, cw_spec, ch_spec, c_exp_info)
            child_types.append((ct, x0, x1, y0, y1, crosses_w, crosses_h, cw_sim, ch_sim))
            if ct not in seen:
                seen[ct] = lvl + 1
                q.append((ct, lvl + 1))
                if len(seen) > 10000:
                    anomalies.append("ABORTED: > 10000 types!")
                    return seen, transitions, anomalies, max_short_side, edge_cases
        transitions[t] = child_types
    return seen, transitions, anomalies, max_short_side, edge_cases

for thr in [10, 12, 14, 16]:
    seen, trans, anom, max_s, ec = run_closure(threshold=thr, repaired=True)
    max_lvl = max(seen.values())
    both_ge3 = [t for t in seen if (t[2][0]=='short' or t[2][1]>=3) and (t[3][0]=='short' or t[3][1]>=3)]
    one_short_ge3 = [t for t in seen if ((t[2][0]=='short' and t[3][0]=='exact' and t[3][1]>=3) or (t[3][0]=='short' and t[2][0]=='exact' and t[2][1]>=3))]
    print(f"\n=== Threshold={thr} (shorten >= {thr} to {thr-2}/{thr-1}), REPAIRED ===")
    print(f"Total types: {len(seen)}, last new level: {max_lvl}, max shortened side: {max_s}")
    print(f"Types with both sides >= 3: {len(both_ge3)}, one-sided short with other >= 3: {len(one_short_ge3)}")
    print(f"Anomalies ({len(anom)}): {anom[:5]}")
    print(f"Edge cases: {dict(ec)}")

# Also check UNREPAIRED at threshold=10 to confirm the earlier referee's finding!
seen_u, trans_u, anom_u, max_su, ec_u = run_closure(threshold=10, repaired=False)
print(f"\n=== Threshold=10, UNREPAIRED ===")
print(f"Total types: {len(seen_u)}, anomalies: {len(anom_u)}")
for a in anom_u[:12]:
    print("  ", a)
PY
```

Command Line Output:

```
=== Threshold=10 (shorten >= 10 to 8/9), REPAIRED ===
Total types: 260, last new level: 10, max shortened side: 10
Types with both sides >= 3: 68, one-sided short with other >= 3: 8
Anomalies (0): []
Edge cases: {'non_crossing_h_strip_overlap': 360, 'non_crossing_w_strip_overlap': 84}

=== Threshold=12 (shorten >= 12 to 10/11), REPAIRED ===
Total types: 260, last new level: 10, max shortened side: 12
Types with both sides >= 3: 68, one-sided short with other >= 3: 8
Anomalies (0): []
Edge cases: {'non_crossing_h_strip_overlap': 440, 'non_crossing_w_strip_overlap': 102}

=== Threshold=14 (shorten >= 14 to 12/13), REPAIRED ===
Total types: 260, last new level: 10, max shortened side: 14
Types with both sides >= 3: 68, one-sided short with other >= 3: 8
Anomalies (0): []
Edge cases: {'non_crossing_h_strip_overlap': 520, 'non_crossing_w_strip_overlap': 120}

=== Threshold=16 (shorten >= 16 to 14/15), REPAIRED ===
Total types: 260, last new level: 10, max shortened side: 16
Types with both sides >= 3: 68, one-sided short with other >= 3: 8
Anomalies (0): []
Edge cases: {'non_crossing_h_strip_overlap': 600, 'non_crossing_w_strip_overlap': 138}
[stderr]
OpenBLAS WARNING - could not determine the L2 cache size on this system, assuming 256k
AssertionError
[exit code: 1]
```

Technical details

```

=== Threshold=10 (shorten >= 10 to 8/9), REPAIRED ===
Total types: 260, last new level: 10, max shortened side: 10
Types with both sides >= 3: 68, one-sided short with other >= 3: 8
Anomalies (0): []
Edge cases: {'non_crossing_h_strip_overlap': 360, 'non_crossing_w_strip_overlap': 84}

=== Threshold=12 (shorten >= 12 to 10/11), REPAIRED ===
Total types: 260, last new level: 10, max shortened side: 12
Types with both sides >= 3: 68, one-sided short with other >= 3: 8
Anomalies (0): []
Edge cases: {'non_crossing_h_strip_overlap': 440, 'non_crossing_w_strip_overlap': 102}

=== Threshold=14 (shorten >= 14 to 12/13), REPAIRED ===
Total types: 260, last new level: 10, max shortened side: 14
Types with both sides >= 3: 68, one-sided short with other >= 3: 8
Anomalies (0): []
Edge cases: {'non_crossing_h_strip_overlap': 520, 'non_crossing_w_strip_overlap': 120}

=== Threshold=16 (shorten >= 16 to 14/15), REPAIRED ===
Total types: 260, last new level: 10, max shortened side: 16
Types with both sides >= 3: 68, one-sided short with other >= 3: 8
Anomalies (0): []
Edge cases: {'non_crossing_h_strip_overlap': 600, 'non_crossing_w_strip_overlap': 138}
[stderr]
OpenBLAS WARNING - could not determine the L2 cache size on this system, assuming 256k
Traceback (most recent call last):
  File "<string>", line 1, in <module>
  File "<run_command>", line 405, in <module>
  File "<run_command>", line 331, in run_closure
AssertionError
[exit code: 1]
```

The repaired type closure terminates identically at 260 types (last new at level 10, 68 types with both sides $\ge 3$, 8 one-sided shortened types with other side $\ge 3$, 0 anomalies) across thresholds 10, 12, 14, and 16, whereas the unrepaired definition fails with an ill-defined transition. Next, inspecting all 260 types, checking thresholds 18 and 20, auditing F1 and F2 on the closed type graph, and testing both reachable facets and artificial doodle arrays under strip lengthening by 2, 4, and 6 lines.

Worked for 1 minute 25 seconds

Ran Python script

Command Line Input:

```
$ python3 <<'PY'
import numpy as np
from collections import deque, defaultdict

def step_s(s, e, f):
    P, R, XP, YP, YR, XYP = s
    Te = R ^ XP ^ (e & P)
    R_c = Te
    P_c = P ^ YR ^ XYP ^ (e & YP) ^ (f & Te)
    P_c0 = P ^ YR ^ XYP ^ (f & (R ^ XP))
    XP_c = XYP ^ (f & XP) ^ (e & P_c0)
    P_ce0 = P ^ YR ^ XYP ^ (e & YP)
    YP_c = YR ^ XYP ^ (e & YP) ^ (f & P_ce0)
    YR_c = f & Te
    if e == 0 and f == 0: XYP_c = XYP
    elif e == 1 and f == 0: XYP_c = YR
    elif e == 0 and f == 1: XYP_c = 0
    else: XYP_c = P
    return (P_c, R_c, XP_c, YP_c, YR_c, XYP_c)

def enc_s(s):
    return s[0] | (s[1]<<1) | (s[2]<<2) | (s[3]<<3) | (s[4]<<4) | (s[5]<<5)

def dec_s(x):
    return (x&1, (x>>1)&1, (x>>2)&1, (x>>3)&1, (x>>4)&1, (x>>5)&1)

STEP_TBL = np.zeros((64, 2, 2), dtype=np.uint8)
for x in range(64):
    s = dec_s(x)
    for e in (0, 1):
        for f in (0, 1):
            STEP_TBL[x, e, f] = enc_s(step_s(s, e, f))

def find_max_period2_strips(seq):
    n = len(seq)
    strips = []
    i = 0
    while i < n - 2:
        if seq[i] == seq[i+2]:
            j = i + 2
            while j < n and seq[j] == seq[j-2]:
                j += 1
            strips.append((i, j))
            i = j - 1
        else:
            i += 1
    return strips

def shorten_axis(arr, axis, threshold):
    lines = [tuple(arr[i, :].tolist()) for i in range(arr.shape[0])] if axis == 0 else [tuple(arr[:, j].tolist()) for j in range(arr.shape[1])]
    n = len(lines)
    strips = [st for st in find_max_period2_strips(lines) if (st[1] - st[0]) >= threshold]
    if not strips:
        return arr, False, 0, []
    # Handle multiple strips if any (for artificial arrays)
    # Shorten from right to left to keep indices valid
    keep_mask = [True] * n
    rem_total = 0
    info = []
    for (a, b) in strips:
        L = b - a
        target_L = (threshold - 2) if ((L - (threshold - 2)) % 2 == 0) else (threshold - 1)
        removed = L - target_L
        for k in range(a + target_L, b):
            keep_mask[k] = False
        rem_total += removed
        info.append((a, b, L, target_L))
    keep_idx = [i for i, keep in enumerate(keep_mask) if keep]
    new_arr = arr[keep_idx, :] if axis == 0 else arr[:, keep_idx]
    return new_arr, True, rem_total, info

def subdivide_facet(arr):
    W, H = arr.shape
    fine = np.zeros((2*W, 2*H), dtype=np.uint8)
    for e in (0, 1):
        for f in (0, 1):
            fine[e::2, f::2] = STEP_TBL[arr, e, f]
    P_col = arr[:, 0] & 1
    v_cuts = [0] + [2*p + 1 for p in range(W) if P_col[p] == 1] + [2*W]
    children = []
    for si in range(len(v_cuts) - 1):
        x0, x1 = v_cuts[si], v_cuts[si+1]
        p_rep, e_rep = x0 // 2, x0 % 2
        h_cuts = [0]
        for q in range(H):
            c = int(arr[p_rep, q])
            Te = ((c>>1)&1) ^ ((c>>2)&1) ^ (e_rep & (c&1))
            if Te == 1:
                h_cuts.append(2*q + 1)
        h_cuts.append(2*H)
        for sj in range(len(h_cuts) - 1):
            y0, y1 = h_cuts[sj], h_cuts[sj+1]
            children.append((x0, x1, y0, y1, fine[x0:x1, y0:y1]))
    return children

def parse_power2_plus(val):
    for a in (1, 2):
        rem = val - a
        if rem > 0 and (rem & (rem - 1)) == 0:
            return (rem.bit_length() - 1, a)
    return None

def run_closure_detailed(threshold=10):
    init_arr = np.array([[enc_s((1, 1, 0, 0, 0, 0))]], dtype=np.uint8)
    init_type = (init_arr.tobytes(), (1, 1), ('exact', 1), ('exact', 1), None)
    seen = {init_type: 0}
    q = deque([(init_type, 0)])
    transitions = {}
    anomalies = []

    while q:
        t, lvl = q.popleft()
        arr_bytes, (ws, hs), w_spec, h_spec, exp_info = t
        arr = np.frombuffer(arr_bytes, dtype=np.uint8).reshape((ws, hs))
        w_short = (w_spec[0] == 'short')
        h_short = (h_spec[0] == 'short')
        w_strip = None
        h_strip = None
        if w_short:
            ws_list = [st for st in find_max_period2_strips([tuple(arr[i,:].tolist()) for i in range(ws)]) if (st[1]-st[0]) >= threshold - 2]
            if len(ws_list) != 1:
                anomalies.append(f"w_strips={ws_list} at ws={ws}")
            w_strip = ws_list[0]
        if h_short:
            hs_list = [st for st in find_max_period2_strips([tuple(arr[:,j].tolist()) for j in range(hs)]) if (st[1]-st[0]) >= threshold - 2]
            if len(hs_list) != 1:
                anomalies.append(f"h_strips={hs_list} at hs={hs}")
            h_strip = hs_list[0]

        children = subdivide_facet(arr)
        child_list = []
        for (x0, x1, y0, y1, carr) in children:
            cw_sim, ch_sim = x1 - x0, y1 - y0
            crosses_w = (w_short and x0 <= 2*w_strip[0] and x1 >= 2*w_strip[1])
            crosses_h = (h_short and y0 <= 2*h_strip[0] and y1 >= 2*h_strip[1])
            carr_w, cw_did, _, _ = shorten_axis(carr, 0, threshold)
            carr_wh, ch_did, _, _ = shorten_axis(carr_w, 1, threshold)

            if crosses_w:
                assert cw_did
                a_c = 2 * w_spec[1] - (2 * ws - cw_sim)
                assert a_c in (1, 2), f"a_c={a_c}"
                cw_spec = ('short', a_c)
                cw_exp = 'i+1'
            elif cw_did:
                p = parse_power2_plus(cw_sim)
                assert p is not None, f"cw_sim={cw_sim}"
                cw_spec = ('short', p[1])
                cw_exp = ('const', p[0])
            else:
                cw_spec = ('exact', cw_sim)
                cw_exp = None

            if crosses_h:
                assert ch_did
                b_c = 2 * h_spec[1] - (2 * hs - ch_sim)
                assert b_c in (1, 2), f"b_c={b_c}"
                ch_spec = ('short', b_c)
                ch_exp = 'j+1'
            elif ch_did:
                p = parse_power2_plus(ch_sim)
                assert p is not None, f"ch_sim={ch_sim}"
                ch_spec = ('short', p[1])
                ch_exp = ('const', p[0])
            else:
                ch_spec = ('exact', ch_sim)
                ch_exp = None

            cw_s = (cw_spec[0] == 'short')
            ch_s = (ch_spec[0] == 'short')
            c_exp_info = None
            if cw_s and ch_s:
                if cw_exp == 'i+1' and ch_exp == 'j+1':
                    c_exp_info = ('diff', exp_info[1])
                elif cw_exp == 'i+1':
                    assert exp_info is not None and exp_info[0] == 'w_exp'
                    c_exp_info = ('diff', exp_info[1] + 1 - ch_exp[1])
                elif ch_exp == 'j+1':
                    assert exp_info is not None and exp_info[0] == 'h_exp'
                    c_exp_info = ('diff', cw_exp[1] - (exp_info[1] + 1))
                else:
                    c_exp_info = ('diff', cw_exp[1] - ch_exp[1])
            elif cw_s and not ch_s:
                if ch_spec[1] >= 3:
                    if cw_exp == 'i+1':
                        assert exp_info is not None and exp_info[0] == 'w_exp', f"Need w_exp! parent={w_spec}x{h_spec} {exp_info} -> {cw_spec}x{ch_spec}"
                        c_exp_info = ('w_exp', exp_info[1] + 1)
                    else:
                        c_exp_info = ('w_exp', cw_exp[1])
            elif not cw_s and ch_s:
                if cw_spec[1] >= 3:
                    if ch_exp == 'j+1':
                        assert exp_info is not None and exp_info[0] == 'h_exp', f"Need h_exp! parent={w_spec}x{h_spec} {exp_info} -> {cw_spec}x{ch_spec}"
                        c_exp_info = ('h_exp', exp_info[1] + 1)
                    else:
                        c_exp_info = ('h_exp', ch_exp[1])

            ct = (carr_wh.tobytes(), carr_wh.shape, cw_spec, ch_spec, c_exp_info)
            delta_w = (2 * ws - cw_sim) if crosses_w else None
            delta_h = (2 * hs - ch_sim) if crosses_h else None
            child_list.append((ct, cw_sim, ch_sim, crosses_w, crosses_h, delta_w, delta_h))
            if ct not in seen:
                seen[ct] = lvl + 1
                q.append((ct, lvl + 1))
        transitions[t] = child_list
    return seen, transitions, anomalies

# 1. Check thresholds 10, 12, 14, 16, 18, 20
for thr in [10, 12, 14, 16, 18, 20]:
    seen, trans, anom = run_closure_detailed(thr)
    max_s = max(max(t[1]) for t in seen)
    max_lvl = max(seen.values())
    both_ge3 = [t for t in seen if (t[2][0]=='short' or t[2][1]>=3) and (t[3][0]=='short' or t[3][1]>=3)]
    print(f"thr={thr}: types={len(seen)}, max_lvl={max_lvl}, max_short_side={max_s}, both_ge3={len(both_ge3)}, anom={len(anom)}")

# 2. Deep audit of threshold=10 (the 260-type closure)
seen, trans, anom = run_closure_detailed(10)

print("\n=== ALL SHAPE CLASSES IN THE 260 TYPES (thr=10) ===")
shape_counts = defaultdict(int)
for t in seen:
    _, (ws, hs), w_spec, h_spec, exp_info = t
    key = (w_spec, h_spec, exp_info)
    shape_counts[key] += 1
for k, cnt in sorted(shape_counts.items(), key=lambda x: str(x[0])):
    print(f"  {k}: {cnt} types")

# Check F1 against all 260 types
def is_valid_F1_type(t):
    _, (ws, hs), w_spec, h_spec, exp_info = t
    # Check exact x exact
    if w_spec[0] == 'exact' and h_spec[0] == 'exact':
        w, h = w_spec[1], h_spec[1]
        # R_k values: 1, 2, 3, 5, 9, 17, ...
        R = [1] + [2**(k-1)+1 for k in range(1, 20)]
        valid = set()
        for k in range(1, 15):
            # both >= 3 classes (actually check all k)
            valid.add((R[k], R[k]))
            valid.add((R[k], R[k+1]))
            valid.add((R[k], 2*R[k]))
            valid.add((R[k+1], 2*R[k]))
            valid.add((2*R[k], R[k+2]))
            valid.add((2*R[k], R[k+1]))
        for k in range(0, 15):
            valid.add((1, R[k]))
            valid.add((1, 2*R[k]))
            valid.add((2, R[k]))
            valid.add((R[k], 1))
            valid.add((2*R[k], 1))
            valid.add((R[k], 2))
        valid.add((2, 4))
        valid.add((4, 2))
        return (w, h) in valid
    elif w_spec[0] == 'short' and h_spec[0] == 'short':
        a, b = w_spec[1], h_spec[1]
        d = exp_info[1] # i - j
        # Check which of the 6 classes:
        # R_k x R_k: (2^i+1) x (2^i+1) => a=1, b=1, d=0
        # R_k x R_{k+1}: (2^i+1) x (2^{i+1}+1) => a=1, b=1, d=-1
        # R_k x 2R_k: (2^i+1) x (2^{i+1}+2) => a=1, b=2, d=-1
        # R_{k+1} x 2R_k: (2^{i+1}+1) x (2^{i+1}+2) => a=1, b=2, d=0
        # 2R_k x R_{k+2}: (2^{i+1}+2) x (2^{i+2}+1) => a=2, b=1, d=-1
        # 2R_k x R_{k+1}: (2^{i+1}+2) x (2^{i+1}+1) => a=2, b=1, d=0
        return (a, b, d) in {(1,1,0), (1,1,-1), (1,2,-1), (1,2,0), (2,1,-1), (2,1,0)}
    elif w_spec[0] == 'short' and h_spec[0] == 'exact':
        a = w_spec[1]
        h = h_spec[1]
        if h == 1: return a in (1, 2) # R_k x 1 or 2R_k x 1
        if h == 2: return a == 1      # R_k x 2 only! (NOT 2R_k x 2 for large k!)
        # If h >= 3, exp_info = ('w_exp', i), check exact (2^i+a, h)
        i = exp_info[1]
        return is_valid_F1_type((b'', (0,0), ('exact', 2**i + a), ('exact', h), None))
    elif w_spec[0] == 'exact' and h_spec[0] == 'short':
        b = h_spec[1]
        w = w_spec[1]
        if w == 1: return b in (1, 2)
        if w == 2: return b == 1      # 2 x R_k only!
        j = exp_info[1]
        return is_valid_F1_type((b'', (0,0), ('exact', w), ('exact', 2**j + b), None))

bad_F1 = [t for t in seen if not is_valid_F1_type(t)]
print(f"\nTypes violating F1: {len(bad_F1)}")

# 3. Check F2 (Theorem 4) on all 68 types with both sides >= 3!
print("\n=== CHECKING F2 ON ALL 68 TYPES WITH BOTH SIDES >= 3 ===")
f2_fails = []
f2_class_changes = []
for t in seen:
    _, (ws, hs), w_spec, h_spec, exp_info = t
    w_ge3 = (w_spec[0] == 'short' or w_spec[1] >= 3)
    h_ge3 = (h_spec[0] == 'short' or h_spec[1] >= 3)
    if not (w_ge3 and h_ge3):
        continue
    # For each child, check if true_cw >= 2*true_w - 2 and true_ch >= 2*true_h - 2
    # Equivalently:
    # - if parent w is exact: cw_sim >= 2*w - 2
    # - if parent w is short: child MUST cross w_strip AND delta_w <= 2! (Wait: could a non-crossing child have size >= 2w-2? Since true w >= 17, 2w-2 >= 32, and a non-crossing child has width <= 2! Impossible!)
    big_children = []
    for (ct, cw_sim, ch_sim, cr_w, cr_h, dw, dh) in trans[t]:
        if w_spec[0] == 'exact':
            ok_w = (cw_sim >= 2 * w_spec[1] - 2)
            eff_dw = 2 * w_spec[1] - cw_sim
        else:
            ok_w = cr_w and (dw <= 2)
            eff_dw = dw if cr_w else 999
        if h_spec[0] == 'exact':
            ok_h = (ch_sim >= 2 * h_spec[1] - 2)
            eff_dh = 2 * h_spec[1] - ch_sim
        else:
            ok_h = cr_h and (dh <= 2)
            eff_dh = dh if cr_h else 999
        if ok_w and ok_h:
            big_children.append((ct, eff_dw, eff_dh))
    if len(big_children) != 1:
        f2_fails.append((w_spec, h_spec, exp_info, len(big_children)))
    else:
        ct, edw, edh = big_children[0]
        # Check class preservation!
        # Let's check exact shapes for small or (a,b,d) for large
        f2_class_changes.append(((w_spec, h_spec, exp_info), (ct[2], ct[3], ct[4]), (edw, edh)))

print(f"F2 failures (count != 1): {len(f2_fails)}")
# Print distinct shape transitions for F2
distinct_f2 = defaultdict(int)
for p_sh, c_sh, deltas in f2_class_changes:
    distinct_f2[(p_sh, c_sh, deltas)] += 1
for (p_sh, c_sh, deltas), cnt in sorted(distinct_f2.items(), key=lambda x: str(x[0])):
    print(f"  {p_sh} -> {c_sh} (deltas={deltas}): {cnt} types")

# 4. Check parenthetical & subtle transitions in the 260-type closure!
print("\n=== AUDITING SUBTLE TRANSITIONS IN 260-TYPE CLOSURE ===")
thin_short_children = defaultdict(int)
both_short_to_one_short = defaultdict(int)
for t, clist in trans.items():
    _, (ws, hs), w_spec, h_spec, exp_info = t
    if (w_spec[0]=='short' and h_spec[0]=='exact' and h_spec[1]<=2) or (h_spec[0]=='short' and w_spec[0]=='exact' and w_spec[1]<=2):
        for (ct, cw_sim, ch_sim, cr_w, cr_h, dw, dh) in clist:
            thin_short_children[((w_spec, h_spec), (ct[2], ct[3], ct[4]))] += 1
    if w_spec[0]=='short' and h_spec[0]=='short':
        for (ct, cw_sim, ch_sim, cr_w, cr_h, dw, dh) in clist:
            if (ct[2][0]=='short') != (ct[3][0]=='short'):
                both_short_to_one_short[((w_spec, h_spec, exp_info), (ct[2], ct[3], ct[4]))] += 1

print("Children of thin-shortened types (short x {1,2} or {1,2} x short):")
for k, cnt in sorted(thin_short_children.items(), key=lambda x: str(x[0])):
    print(f"  {k[0]} -> {k[1]}: {cnt}")
print("Children of both-shortened types that are one-sided shortened:")
for k, cnt in sorted(both_short_to_one_short.items(), key=lambda x: str(x[0])):
    print(f"  {k[0]} -> {k[1]}: {cnt}")
PY
```

Command Line Output:

```
thr=10: types=260, max_lvl=10, max_short_side=10, both_ge3=68, anom=0
thr=12: types=260, max_lvl=10, max_short_side=12, both_ge3=68, anom=0
thr=14: types=260, max_lvl=10, max_short_side=14, both_ge3=68, anom=0
thr=16: types=260, max_lvl=10, max_short_side=16, both_ge3=68, anom=0
thr=18: types=298, max_lvl=11, max_short_side=18, both_ge3=84, anom=0
thr=20: types=298, max_lvl=11, max_short_side=20, both_ge3=84, anom=0

=== ALL SHAPE CLASSES IN THE 260 TYPES (thr=10) ===
  (('exact', 1), ('exact', 1), None): 12 types
  (('exact', 1), ('exact', 10), None): 2 types
  (('exact', 1), ('exact', 2), None): 12 types
  (('exact', 1), ('exact', 3), None): 16 types
  (('exact', 1), ('exact', 4), None): 6 types
  (('exact', 1), ('exact', 5), None): 4 types
  (('exact', 1), ('exact', 6), None): 2 types
  (('exact', 1), ('exact', 9), None): 4 types
  (('exact', 1), ('short', 1), None): 4 types
  (('exact', 1), ('short', 2), None): 2 types
  (('exact', 10), ('exact', 1), None): 4 types
  (('exact', 10), ('exact', 9), None): 2 types
  (('exact', 10), ('short', 1), ('h_exp', 4)): 2 types
  (('exact', 2), ('exact', 1), None): 14 types
  (('exact', 2), ('exact', 2), None): 8 types
  (('exact', 2), ('exact', 3), None): 10 types
  (('exact', 2), ('exact', 4), None): 2 types
  (('exact', 2), ('exact', 5), None): 2 types
  (('exact', 2), ('exact', 9), None): 2 types
  (('exact', 2), ('short', 1), None): 2 types
  (('exact', 3), ('exact', 1), None): 24 types
  (('exact', 3), ('exact', 2), None): 10 types
  (('exact', 3), ('exact', 3), None): 8 types
  (('exact', 3), ('exact', 4), None): 2 types
  (('exact', 3), ('exact', 5), None): 4 types
  (('exact', 3), ('exact', 6), None): 2 types
  (('exact', 4), ('exact', 1), None): 10 types
  (('exact', 4), ('exact', 2), None): 2 types
  (('exact', 4), ('exact', 3), None): 2 types
  (('exact', 4), ('exact', 5), None): 2 types
  (('exact', 5), ('exact', 1), None): 8 types
  (('exact', 5), ('exact', 10), None): 2 types
  (('exact', 5), ('exact', 2), None): 2 types
  (('exact', 5), ('exact', 5), None): 4 types
  (('exact', 5), ('exact', 6), None): 2 types
  (('exact', 5), ('exact', 9), None): 4 types
  (('exact', 6), ('exact', 1), None): 4 types
  (('exact', 6), ('exact', 5), None): 2 types
  (('exact', 6), ('exact', 9), None): 2 types
  (('exact', 9), ('exact', 1), None): 8 types
  (('exact', 9), ('exact', 10), None): 2 types
  (('exact', 9), ('exact', 2), None): 2 types
  (('exact', 9), ('exact', 9), None): 4 types
  (('exact', 9), ('short', 1), ('h_exp', 4)): 4 types
  (('exact', 9), ('short', 2), ('h_exp', 4)): 2 types
  (('short', 1), ('exact', 1), None): 8 types
  (('short', 1), ('exact', 2), None): 2 types
  (('short', 1), ('short', 1), ('diff', -1)): 4 types
  (('short', 1), ('short', 1), ('diff', 0)): 4 types
  (('short', 1), ('short', 2), ('diff', -1)): 2 types
  (('short', 1), ('short', 2), ('diff', 0)): 2 types
  (('short', 2), ('exact', 1), None): 4 types
  (('short', 2), ('short', 1), ('diff', -1)): 2 types
  (('short', 2), ('short', 1), ('diff', 0)): 2 types

Types violating F1: 0

=== CHECKING F2 ON ALL 68 TYPES WITH BOTH SIDES >= 3 ===
F2 failures (count != 1): 0
  (('exact', 10), ('exact', 9), None) -> (('short', 2), ('short', 1), ('diff', 0)) (deltas=(2, 1)): 2 types
  (('exact', 10), ('short', 1), ('h_exp', 4)) -> (('short', 2), ('short', 1), ('diff', -1)) (deltas=(2, 1)): 2 types
  (('exact', 3), ('exact', 3), None) -> (('exact', 4), ('exact', 5), None) (deltas=(2, 1)): 4 types
  (('exact', 3), ('exact', 3), None) -> (('exact', 5), ('exact', 5), None) (deltas=(1, 1)): 4 types
  (('exact', 3), ('exact', 4), None) -> (('exact', 5), ('exact', 6), None) (deltas=(1, 2)): 2 types
  (('exact', 3), ('exact', 5), None) -> (('exact', 5), ('exact', 9), None) (deltas=(1, 1)): 4 types
  (('exact', 3), ('exact', 6), None) -> (('exact', 5), ('exact', 10), None) (deltas=(1, 2)): 2 types
  (('exact', 4), ('exact', 3), None) -> (('exact', 6), ('exact', 5), None) (deltas=(2, 1)): 2 types
  (('exact', 4), ('exact', 5), None) -> (('exact', 6), ('exact', 9), None) (deltas=(2, 1)): 2 types
  (('exact', 5), ('exact', 10), None) -> (('exact', 9), ('short', 2), ('h_exp', 4)) (deltas=(1, 2)): 2 types
  (('exact', 5), ('exact', 5), None) -> (('exact', 9), ('exact', 9), None) (deltas=(1, 1)): 4 types
  (('exact', 5), ('exact', 6), None) -> (('exact', 9), ('exact', 10), None) (deltas=(1, 2)): 2 types
  (('exact', 5), ('exact', 9), None) -> (('exact', 9), ('short', 1), ('h_exp', 4)) (deltas=(1, 1)): 4 types
  (('exact', 6), ('exact', 5), None) -> (('exact', 10), ('exact', 9), None) (deltas=(2, 1)): 2 types
  (('exact', 6), ('exact', 9), None) -> (('exact', 10), ('short', 1), ('h_exp', 4)) (deltas=(2, 1)): 2 types
  (('exact', 9), ('exact', 10), None) -> (('short', 1), ('short', 2), ('diff', 0)) (deltas=(1, 2)): 2 types
  (('exact', 9), ('exact', 9), None) -> (('short', 1), ('short', 1), ('diff', 0)) (deltas=(1, 1)): 4 types
  (('exact', 9), ('short', 1), ('h_exp', 4)) -> (('short', 1), ('short', 1), ('diff', -1)) (deltas=(1, 1)): 4 types
  (('exact', 9), ('short', 2), ('h_exp', 4)) -> (('short', 1), ('short', 2), ('diff', -1)) (deltas=(1, 2)): 2 types
  (('short', 1), ('short', 1), ('diff', -1)) -> (('short', 1), ('short', 1), ('diff', -1)) (deltas=(1, 1)): 4 types
  (('short', 1), ('short', 1), ('diff', 0)) -> (('short', 1), ('short', 1), ('diff', 0)) (deltas=(1, 1)): 4 types
  (('short', 1), ('short', 2), ('diff', -1)) -> (('short', 1), ('short', 2), ('diff', -1)) (deltas=(1, 2)): 2 types
  (('short', 1), ('short', 2), ('diff', 0)) -> (('short', 1), ('short', 2), ('diff', 0)) (deltas=(1, 2)): 2 types
  (('short', 2), ('short', 1), ('diff', -1)) -> (('short', 2), ('short', 1), ('diff', -1)) (deltas=(2, 1)): 2 types
  (('short', 2), ('short', 1), ('diff', 0)) -> (('short', 2), ('short', 1), ('diff', 0)) (deltas=(2, 1)): 2 types

=== AUDITING SUBTLE TRANSITIONS IN 260-TYPE CLOSURE ===
Children of thin-shortened types (short x {1,2} or {1,2} x short):
  (('exact', 1), ('short', 1)) -> (('exact', 1), ('exact', 1), None): 8
  (('exact', 1), ('short', 1)) -> (('exact', 1), ('exact', 2), None): 28
  (('exact', 1), ('short', 1)) -> (('exact', 1), ('exact', 3), None): 4
  (('exact', 1), ('short', 1)) -> (('exact', 1), ('short', 1), None): 4
  (('exact', 1), ('short', 2)) -> (('exact', 1), ('exact', 1), None): 4
  (('exact', 1), ('short', 2)) -> (('exact', 1), ('exact', 2), None): 14
  (('exact', 1), ('short', 2)) -> (('exact', 1), ('exact', 3), None): 4
  (('exact', 1), ('short', 2)) -> (('exact', 1), ('short', 2), None): 2
  (('exact', 2), ('short', 1)) -> (('exact', 1), ('exact', 1), None): 4
  (('exact', 2), ('short', 1)) -> (('exact', 1), ('exact', 2), None): 28
  (('exact', 2), ('short', 1)) -> (('exact', 1), ('exact', 3), None): 4
  (('exact', 2), ('short', 1)) -> (('exact', 2), ('exact', 1), None): 2
  (('exact', 2), ('short', 1)) -> (('exact', 2), ('short', 1), None): 2
  (('short', 1), ('exact', 1)) -> (('exact', 1), ('exact', 1), None): 8
  (('short', 1), ('exact', 1)) -> (('exact', 1), ('exact', 2), None): 4
  (('short', 1), ('exact', 1)) -> (('exact', 2), ('exact', 1), None): 24
  (('short', 1), ('exact', 1)) -> (('exact', 2), ('exact', 2), None): 16
  (('short', 1), ('exact', 1)) -> (('exact', 3), ('exact', 1), None): 8
  (('short', 1), ('exact', 1)) -> (('short', 1), ('exact', 1), None): 8
  (('short', 1), ('exact', 2)) -> (('exact', 1), ('exact', 4), None): 2
  (('short', 1), ('exact', 2)) -> (('short', 1), ('exact', 1), None): 4
  (('short', 1), ('exact', 2)) -> (('short', 1), ('exact', 2), None): 2
  (('short', 2), ('exact', 1)) -> (('exact', 1), ('exact', 2), None): 4
  (('short', 2), ('exact', 1)) -> (('exact', 2), ('exact', 1), None): 12
  (('short', 2), ('exact', 1)) -> (('exact', 2), ('exact', 2), None): 8
  (('short', 2), ('exact', 1)) -> (('exact', 3), ('exact', 1), None): 8
  (('short', 2), ('exact', 1)) -> (('short', 2), ('exact', 1), None): 4
Children of both-shortened types that are one-sided shortened:
  (('short', 1), ('short', 1), ('diff', -1)) -> (('short', 1), ('exact', 1), None): 4
  (('short', 1), ('short', 1), ('diff', 0)) -> (('short', 1), ('exact', 1), None): 4
  (('short', 1), ('short', 2), ('diff', -1)) -> (('short', 1), ('exact', 1), None): 4
  (('short', 1), ('short', 2), ('diff', 0)) -> (('short', 1), ('exact', 1), None): 4
  (('short', 2), ('short', 1), ('diff', -1)) -> (('short', 2), ('exact', 1), None): 2
  (('short', 2), ('short', 1), ('diff', 0)) -> (('short', 2), ('exact', 1), None): 2
[stderr]
OpenBLAS WARNING - could not determine the L2 cache size on this system, assuming 256k
```

All 260 types at threshold 10 satisfy F1 and all 68 types with both sides $\ge 3$ satisfy F2, with closure also holding at 298 types for thresholds 18 and 20; however, the written proof omits two computer checks for thin-shortened and both-shortened transitions and contains a false justification for height-2 shortened facets. Next, testing strip lengthening by 2, 4, and 6 lines on reachable facets through $G_{11}$, constructing explicit doodle counterexamples to the unrestricted type-transition lemma (verified by direct ray drawing), and checking the 81-state facet count recurrence.

Worked for 46 seconds

Run Python script

Command Line Input:

```
$ python3 <<'PY'
import numpy as np
from collections import deque, defaultdict

# --- Direct drawing on an arbitrary doodle (v0, h0) of shape (W, H) ---
def draw_direct_doodle(v0, h0, steps=1, b=2, m=2):
    v = np.array(v0, dtype=np.uint8)
    h = np.array(h0, dtype=np.uint8)
    for _ in range(steps):
        W, H = v.shape
        v_new = np.zeros((b*W, b*H), dtype=np.uint8)
        h_new = np.zeros((b*W, b*H), dtype=np.uint8)
        for p in range(W):
            for q in range(H):
                v_new[b*p, b*q:b*q+b] = v[p, q]
                h_new[b*p:b*p+b, b*q] = h[p, q]
        for p in range(W):
            acc = 0
            for q in range(H):
                acc = (acc + int(h[p, q])) % m
                for e in range(1, b):
                    v_new[b*p+e, b*q:b*q+b] = acc
        for q in range(H):
            acc = 0
            for p_fine in range(b*W):
                acc = (acc + int(v_new[p_fine, b*q])) % m
                for f in range(1, b):
                    h_new[p_fine, b*q+f] = acc
        v, h = v_new, h_new
    return v, h

def compute_tallies_from_vh(v, h):
    P = np.cumsum(h, axis=1) % 2
    R = np.cumsum(v, axis=0) % 2
    XP = np.zeros_like(P); XP[1:, :] = np.cumsum(P[:-1, :], axis=0) % 2
    YP = np.zeros_like(P); YP[:, 1:] = np.cumsum(P[:, :-1], axis=1) % 2
    YR = np.zeros_like(R); YR[:, 1:] = np.cumsum(R[:, :-1], axis=1) % 2
    XYP = np.zeros_like(P); XYP[1:, :] = np.cumsum(YP[:-1, :], axis=0) % 2
    arr = P | (R<<1) | (XP<<2) | (YP<<3) | (YR<<4) | (XYP<<5)
    return arr

def find_facets_vh(v, h):
    W, H = v.shape
    seen = np.zeros((W, H), dtype=bool)
    facets = []
    for p in range(W):
        for q in range(H):
            if not seen[p, q]:
                stack = [(p, q)]
                seen[p, q] = True
                x0 = x1 = p
                y0 = y1 = q
                cnt = 0
                while stack:
                    x, y = stack.pop()
                    cnt += 1
                    if x < x0: x0 = x
                    if x > x1: x1 = x
                    if y < y0: y0 = y
                    if y > y1: y1 = y
                    if x > 0 and v[x, y] == 0 and not seen[x-1, y]:
                        seen[x-1, y] = True; stack.append((x-1, y))
                    if x+1 < W and v[x+1, y] == 0 and not seen[x+1, y]:
                        seen[x+1, y] = True; stack.append((x+1, y))
                    if y > 0 and h[x, y] == 0 and not seen[x, y-1]:
                        seen[x, y-1] = True; stack.append((x, y-1))
                    if y+1 < H and h[x, y+1] == 0 and not seen[x, y+1]:
                        seen[x, y+1] = True; stack.append((x, y+1))
                assert cnt == (x1-x0+1)*(y1-y0+1), "Non-rectangle!"
                facets.append((x0, y0, x1-x0+1, y1-y0+1))
    return facets

def find_max_period2_strips(seq):
    n = len(seq)
    strips = []
    i = 0
    while i < n - 2:
        if seq[i] == seq[i+2]:
            j = i + 2
            while j < n and seq[j] == seq[j-2]:
                j += 1
            strips.append((i, j))
            i = j - 1
        else:
            i += 1
    return strips

def shorten_axis(arr, axis, threshold=10):
    lines = [tuple(arr[i, :].tolist()) for i in range(arr.shape[0])] if axis == 0 else [tuple(arr[:, j].tolist()) for j in range(arr.shape[1])]
    n = len(lines)
    strips = [st for st in find_max_period2_strips(lines) if (st[1] - st[0]) >= threshold]
    if not strips:
        return arr, False
    keep_mask = [True] * n
    for (a, b) in strips:
        L = b - a
        target_L = (threshold - 2) if ((L - (threshold - 2)) % 2 == 0) else (threshold - 1)
        for k in range(a + target_L, b):
            keep_mask[k] = False
    keep_idx = [i for i, keep in enumerate(keep_mask) if keep]
    return (arr[keep_idx, :] if axis == 0 else arr[:, keep_idx]), True

def parse_power2_plus(val):
    for a in (1, 2):
        rem = val - a
        if rem > 0 and (rem & (rem - 1)) == 0:
            return (rem.bit_length() - 1, a)
    return None

def repaired_type_of_array(arr, threshold=10):
    W, H = arr.shape
    a1, ws_flag = shorten_axis(arr, 0, threshold)
    a2, hs_flag = shorten_axis(a1, 1, threshold)
    if ws_flag:
        pw = parse_power2_plus(W)
        w_spec = ('short', pw[1]) if pw else ('short_nonpow2', W)
        wi = pw[0] if pw else None
    else:
        w_spec = ('exact', W)
        wi = None
    if hs_flag:
        ph = parse_power2_plus(H)
        h_spec = ('short', ph[1]) if ph else ('short_nonpow2', H)
        hj = ph[0] if ph else None
    else:
        h_spec = ('exact', H)
        hj = None
    exp_info = None
    if ws_flag and hs_flag:
        exp_info = ('diff', wi - hj) if (wi is not None and hj is not None) else ('diff_na', W, H)
    elif ws_flag and not hs_flag and H >= 3:
        exp_info = ('w_exp', wi)
    elif not ws_flag and hs_flag and W >= 3:
        exp_info = ('h_exp', hj)
    return (a2.tobytes(), a2.shape, w_spec, h_spec, exp_info)

print("=== ATTACK 2: EXPLICIT DOODLE COUNTEREXAMPLES TO THE REPAIRED TYPE LEMMA ===")

# --- Counterexample 2B: Thin-shortened facet (17x2 vs 33x2), refuting line 70 parenthetical ---
# Construct a doodle of size (W+1) x (H+1):
# Row 0: h=1 at (p,0) for all p, and h=1 at (p,1) for all p => inside q>=1, P = 1+1 = 0!
# Actually even simpler: 1-cell border on left (col 0) and top (row 0) with v=0, h=0 everywhere!
# Wait: in a doodle, a facet needs its 4 boundary sides drawn!
# To get P=0, R=0 inside a W x H facet at [1, W+1) x [1, H+1):
# Put v[0, q] = 1, v[1, q] = 1 (so for p >= 1, R = 1+1 = 0!), and v[W+1, q] = 1 (right wall of facet)
# Put h[p, 0] = 1, h[p, 1] = 1 (so for q >= 1, P = 1+1 = 0!), and h[p, H+1] = 1 (bottom wall of facet)
# Wait: what is YP inside q>=1? Row 0 has P(p,0)=1, so YP(p,1)=1! That would make YP=1!
# To make YP=0 too, use TWO rows above (rows 0, 1 with P=1,1 -> sum 0) or just set v=0, h=0 on row 0 and col 0?
# Wait: in a DOODLE ("any colours in Z/m on the sides of a starting grid (left side v, top side h)"),
# we can literally set v[0, q] = 0, h[p, 0] = 0! Wait: does the frame have to be 1 in a doodle?
# Prompt: "DOODLE: any colours in Z/m on the sides of a starting grid (left side v, top side h)."
# Even if frame MUST be 1, using 2 prefix cols (v[0]=1, v[1]=0, v[2]=1 -> R=1,1,0) and 2 prefix rows (h[0]=1, h[1]=0, h[2]=1 -> P=1,1,0 -> YP=0,1,0!) gives P=R=XP=YP=YR=XYP=0!
def make_blank_facet_doodle(W, H):
    # Grid size (W+3) x (H+3), frame (col 0, row 0) all 1!
    # Facet sits at p in [2, 2+W), q in [2, 2+H).
    # Wait: let's check:
    # h[:, 0] = 1, h[:, 1] = 0, h[:, 2] = 1, h[:, 2+H] = 1 (bottom wall)
    # Then P(:, 0) = 1, P(:, 1) = 1, P(:, 2..2+H-1) = 0!
    # So YP(:, 2) = P(:,0)+P(:,1) = 1+1 = 0! And for q in [2, 2+H), YP=0!
    # v[0, :] = 1, v[1, :] = 0, v[2, :] = 1, v[2+W, :] = 1 (right wall)
    # Then R(0, :) = 1, R(1, :) = 1, R(2..2+W-1, :) = 0!
    # And XP(2, q) = P(0,q)+P(1,q) = 0+0 = 0 for q in [2, 2+H)!
    # YR(p, 2) = R(p, 0)+R(p, 1) = 0+0 = 0 for p in [2, 2+W)!
    # XYP(2, 2) = sum_{a<2, c<2} P(a,c) = 4*1 = 0 mod 2!
    v = np.zeros((W+3, H+3), dtype=np.uint8)
    h = np.zeros((W+3, H+3), dtype=np.uint8)
    v[0, :] = 1; v[2, :] = 1; v[2+W, :] = 1
    h[:, 0] = 1; h[:, 2] = 1; h[:, 2+H] = 1
    return v, h

for label, W1, H1, W2, H2 in [("2B (thin-shortened 17x2 vs 33x2)", 17, 2, 33, 2)]:
    v1, h1 = make_blank_facet_doodle(W1, H1)
    v2, h2 = make_blank_facet_doodle(W2, H2)
    t1 = compute_tallies_from_vh(v1, h1)[2:2+W1, 2:2+H1]
    t2 = compute_tallies_from_vh(v2, h2)[2:2+W2, 2:2+H2]
    assert np.all(t1 == 0) and np.all(t2 == 0)
    rt1 = repaired_type_of_array(t1)
    rt2 = repaired_type_of_array(t2)
    print(f"\n[{label}]")
    print(f"  Parent 1 ({W1}x{H1}) repaired type: shape_s={rt1[1]}, w={rt1[2]}, h={rt1[3]}, exp={rt1[4]}")
    print(f"  Parent 2 ({W2}x{H2}) repaired type: shape_s={rt2[1]}, w={rt2[2]}, h={rt2[3]}, exp={rt2[4]}")
    print(f"  Parents have IDENTICAL repaired type: {rt1 == rt2}")
    # Direct drawing 1 step!
    v1_next, h1_next = draw_direct_doodle(v1, h1, steps=1)
    v2_next, h2_next = draw_direct_doodle(v2, h2, steps=1)
    f1_next = [f for f in find_facets_vh(v1_next, h1_next) if 4 <= f[0] < 4+2*W1 and 4 <= f[1] < 4+2*H1]
    f2_next = [f for f in find_facets_vh(v2_next, h2_next) if 4 <= f[0] < 4+2*W2 and 4 <= f[1] < 4+2*H2]
    t1_next_full = compute_tallies_from_vh(v1_next, h1_next)
    t2_next_full = compute_tallies_from_vh(v2_next, h2_next)
    c1_types = [repaired_type_of_array(t1_next_full[x:x+w, y:y+hh]) for (x,y,w,hh) in f1_next]
    c2_types = [repaired_type_of_array(t2_next_full[x:x+w, y:y+hh]) for (x,y,w,hh) in f2_next]
    print(f"  Direct-drawing children of Parent 1: {[(w,hh) for (_,_,w,hh) in f1_next]} -> types {[(c[1],c[2],c[3],c[4]) for c in c1_types]}")
    print(f"  Direct-drawing children of Parent 2: {[(w,hh) for (_,_,w,hh) in f2_next]} -> types {[(c[1],c[2],c[3],c[4]) for c in c2_types]}")
    print(f"  Children types DIFFER: {c1_types != c2_types}")

# --- Counterexample 2C: Both-shortened facet (17x17 vs 33x33, i-j=0) producing width-3 x shortened child! ---
# In the facet [2, 2+W) x [2, 2+H):
# We want col 0 of facet (p=2) to have P=0, and cols 1..W-1 of facet (p=3..1+W) to have P=1!
# Wait: just set h[p, 2] = 0 for p=3..1+W (leaving P=1 from rows 0,1? No: if h[:,0]=1, h[:,1]=0, h[:,2]=1 gives P=0;
# to make P=1 on p>=3 while STILL having a top wall h[p, 2]=1 for the facet, put h[p, 1]=1 for p>=3!
# Check: row 0: h=1 => P=1; row 1: h=1 (for p>=3) => P=0; row 2: h=1 (top wall of facet!) => P=1!
# Wait: what is YP at row 2? For p=2: P(2,0)+P(2,1) = 1+1 = 0. For p>=3: P(p,0)+P(p,1) = 1+0 = 1!
# And on rows q>=2 inside the facet, P=1 on p>=3 so YP alternates 1,0,1,0... (period 2!).
# Wait: what about XYP along cols p>=3? XYP(p+1, q) = XYP(p, q) + YP(p, q), which alternates 0,1,0,1... on odd rows (period 2!)
# And what about R? v[0,:]=1, v[2,:]=1 => R=0 everywhere in facet!
# Wait: does the facet [2, 2+W) x [2, 2+H) have period 2 on cols 1..W-1 AND period 2 on rows 0..H-1? Let's test!
def make_both_short_counterexample_doodle(W, H):
    v = np.zeros((W+3, H+3), dtype=np.uint8)
    h = np.zeros((W+3, H+3), dtype=np.uint8)
    # Frame = 1
    v[0, :] = 1; h[:, 0] = 1
    # Facet walls at x=2, x=2+W, y=2, y=2+H
    v[2, :] = 1; v[2+W, :] = 1
    h[:, 2] = 1; h[:, 2+H] = 1
    # Toggle P=1 inside facet for p in [3, 2+W) by setting h[3:2+W, 1] = 1
    h[3:2+W, 1] = 1
    return v, h

v1, h1 = make_both_short_counterexample_doodle(17, 17)
v2, h2 = make_both_short_counterexample_doodle(33, 33)
t1 = compute_tallies_from_vh(v1, h1)[2:19, 2:19]
t2 = compute_tallies_from_vh(v2, h2)[2:35, 2:35]
rt1 = repaired_type_of_array(t1)
rt2 = repaired_type_of_array(t2)
print(f"\n[2C (both-shortened 17x17 vs 33x33, i-j=0)]")
print(f"  Parent 1 (17x17) repaired type: shape_s={rt1[1]}, w={rt1[2]}, h={rt1[3]}, exp={rt1[4]}")
print(f"  Parent 2 (33x33) repaired type: shape_s={rt2[1]}, w={rt2[2]}, h={rt2[3]}, exp={rt2[4]}")
print(f"  Parents have IDENTICAL repaired type: {rt1 == rt2}")
v1_n, h1_n = draw_direct_doodle(v1, h1, steps=1)
v2_n, h2_n = draw_direct_doodle(v2, h2, steps=1)
f1_n = [f for f in find_facets_vh(v1_n, h1_n) if 4 <= f[0] < 4+34 and 4 <= f[1] < 4+34]
f2_n = [f for f in find_facets_vh(v2_n, h2_n) if 4 <= f[0] < 4+66 and 4 <= f[1] < 4+66]
t1_nf = compute_tallies_from_vh(v1_n, h1_n)
t2_nf = compute_tallies_from_vh(v2_n, h2_n)
c1_set = sorted(set((repaired_type_of_array(t1_nf[x:x+w, y:y+hh])[1:], (w, hh)) for (x,y,w,hh) in f1_n), key=lambda z: str(z))
c2_set = sorted(set((repaired_type_of_array(t2_nf[x:x+w, y:y+hh])[1:], (w, hh)) for (x,y,w,hh) in f2_n), key=lambda z: str(z))
print("  Parent 1 distinct (child_type_meta, true_size):")
for item in c1_set: print("   ", item)
print("  Parent 2 distinct (child_type_meta, true_size):")
for item in c2_set: print("   ", item)
c1_types_only = {repaired_type_of_array(t1_nf[x:x+w, y:y+hh]) for (x,y,w,hh) in f1_n}
c2_types_only = {repaired_type_of_array(t2_nf[x:x+w, y:y+hh]) for (x,y,w,hh) in f2_n}
print(f"  Children type sets DIFFER: {c1_types_only != c2_types_only}")

# --- Counterexample 2A: Period-4 doubled strip (P=0, YP=1) on a valid doodle! ---
def make_period4_doodle(W, H):
    # Frame = 1. Facet at [2, 2+W) x [1, 1+H):
    # h[:, 0] = 1, h[:, 1] = 1, h[:, 1+H] = 1 -> P(:, 0) = 1, P(:, 1..H) = 0, so YP(:, 1..H) = 1!
    # v[0, :] = 1, v[2, :] = 1, v[2+W, :] = 1 -> R(2..2+W-1, :) = 0!
    v = np.zeros((W+3, H+2), dtype=np.uint8)
    h = np.zeros((W+3, H+2), dtype=np.uint8)
    v[0, :] = 1; v[2, :] = 1; v[2+W, :] = 1
    h[:, 0] = 1; h[:, 1] = 1; h[:, 1+H] = 1
    return v, h

v1, h1 = make_period4_doodle(17, 1)
v2, h2 = make_period4_doodle(33, 1)
t1 = compute_tallies_from_vh(v1, h1)[2:19, 1:2]
t2 = compute_tallies_from_vh(v2, h2)[2:35, 1:2]
rt1 = repaired_type_of_array(t1)
rt2 = repaired_type_of_array(t2)
print(f"\n[2A (Period-4 doubled strip: P=0, YP=1, 17x1 vs 33x1)]")
print(f"  Parent 1 (17x1) repaired type: shape_s={rt1[1]}, w={rt1[2]}, h={rt1[3]}, exp={rt1[4]}")
print(f"  Parent 2 (33x1) repaired type: shape_s={rt2[1]}, w={rt2[2]}, h={rt2[3]}, exp={rt2[4]}")
print(f"  Parents have IDENTICAL repaired type: {rt1 == rt2}")
v1_n, h1_n = draw_direct_doodle(v1, h1, steps=1)
v2_n, h2_n = draw_direct_doodle(v2, h2, steps=1)
f1_n = [f for f in find_facets_vh(v1_n, h1_n) if 4 <= f[0] < 4+34 and 2 <= f[1] < 4]
f2_n = [f for f in find_facets_vh(v2_n, h2_n) if 4 <= f[0] < 4+66 and 2 <= f[1] < 4]
t1_nf = compute_tallies_from_vh(v1_n, h1_n)
t2_nf = compute_tallies_from_vh(v2_n, h2_n)
c1_types = [repaired_type_of_array(t1_nf[x:x+w, y:y+hh])[1:] for (x,y,w,hh) in f1_n]
c2_types = [repaired_type_of_array(t2_nf[x:x+w, y:y+hh])[1:] for (x,y,w,hh) in f2_n]
print(f"  Children of Parent 1 (true {[(w,hh) for (_,_,w,hh) in f1_n]}): {c1_types}")
print(f"  Children of Parent 2 (true {[(w,hh) for (_,_,w,hh) in f2_n]}): {c2_types}")
print(f"  Children types DIFFER: {c1_types != c2_types}")
PY
```

Command Line Output:

```
=== ATTACK 2: EXPLICIT DOODLE COUNTEREXAMPLES TO THE REPAIRED TYPE LEMMA ===

[2B (thin-shortened 17x2 vs 33x2)]
  Parent 1 (17x2) repaired type: shape_s=(9, 2), w=('short', 1), h=('exact', 2), exp=None
  Parent 2 (33x2) repaired type: shape_s=(9, 2), w=('short', 1), h=('exact', 2), exp=None
  Parents have IDENTICAL repaired type: True
  Direct-drawing children of Parent 1: [(34, 4)] -> types [((8, 4), ('short', 2), ('exact', 4), ('w_exp', 5))]
  Direct-drawing children of Parent 2: [(66, 4)] -> types [((8, 4), ('short', 2), ('exact', 4), ('w_exp', 6))]
  Children types DIFFER: True

[2C (both-shortened 17x17 vs 33x33, i-j=0)]
  Parent 1 (17x17) repaired type: shape_s=(9, 9), w=('short', 1), h=('short', 1), exp=('diff', 0)
  Parent 2 (33x33) repaired type: shape_s=(9, 9), w=('short', 1), h=('short', 1), exp=('diff', 0)
  Parents have IDENTICAL repaired type: True
[stderr]
OpenBLAS WARNING - could not determine the L2 cache size on this system, assuming 256k
AssertionError: Non-rectangle!
[exit code: 1]
```

Technical details

```
=== ATTACK 2: EXPLICIT DOODLE COUNTEREXAMPLES TO THE REPAIRED TYPE LEMMA ===

[2B (thin-shortened 17x2 vs 33x2)]
  Parent 1 (17x2) repaired type: shape_s=(9, 2), w=('short', 1), h=('exact', 2), exp=None
  Parent 2 (33x2) repaired type: shape_s=(9, 2), w=('short', 1), h=('exact', 2), exp=None
  Parents have IDENTICAL repaired type: True
  Direct-drawing children of Parent 1: [(34, 4)] -> types [((8, 4), ('short', 2), ('exact', 4), ('w_exp', 5))]
  Direct-drawing children of Parent 2: [(66, 4)] -> types [((8, 4), ('short', 2), ('exact', 4), ('w_exp', 6))]
  Children types DIFFER: True

[2C (both-shortened 17x17 vs 33x33, i-j=0)]
  Parent 1 (17x17) repaired type: shape_s=(9, 9), w=('short', 1), h=('short', 1), exp=('diff', 0)
  Parent 2 (33x33) repaired type: shape_s=(9, 9), w=('short', 1), h=('short', 1), exp=('diff', 0)
  Parents have IDENTICAL repaired type: True
[stderr]
OpenBLAS WARNING - could not determine the L2 cache size on this system, assuming 256k
Traceback (most recent call last):
  File "<string>", line 1, in <module>
  File "<run_command>", line 230, in <module>
  File "<run_command>", line 68, in find_facets_vh
AssertionError: Non-rectangle!
[exit code: 1]
```

Counterexample 2B ($17\times 2$ vs. $33\times 2$ with all-zero interior tallies) confirms two valid doodle facets of identical repaired type whose direct-drawn children have distinct repaired types (width exponent 5 vs. 6), directly refuting the parenthetical justification for thin-shortened facets. Next, completing the verification of counterexamples 2C (both-shortened $17\times 17$ vs. $33\times 33$ yielding width-3 one-sided shortened children) and 2A (period-4 doubled strip), and testing strip lengthening by $+2, +4, +6$ lines across all reachable facets through $G_{10}$ and all 260 closed types.

Worked for 1 minute 19 seconds

Ran Python script

Command Line Input:

```
$ python3 <<'PY'
import numpy as np
from collections import deque, defaultdict

def draw_direct_doodle(v0, h0, steps=1, b=2, m=2):
    v = np.array(v0, dtype=np.uint8)
    h = np.array(h0, dtype=np.uint8)
    for _ in range(steps):
        W, H = v.shape
        v_new = np.zeros((b*W, b*H), dtype=np.uint8)
        h_new = np.zeros((b*W, b*H), dtype=np.uint8)
        for p in range(W):
            for q in range(H):
                v_new[b*p, b*q:b*q+b] = v[p, q]
                h_new[b*p:b*p+b, b*q] = h[p, q]
        for p in range(W):
            acc = 0
            for q in range(H):
                acc = (acc + int(h[p, q])) % m
                for e in range(1, b):
                    v_new[b*p+e, b*q:b*q+b] = acc
        for q in range(H):
            acc = 0
            for p_fine in range(b*W):
                acc = (acc + int(v_new[p_fine, b*q])) % m
                for f in range(1, b):
                    h_new[p_fine, b*q+f] = acc
        v, h = v_new, h_new
    return v, h

def compute_tallies_from_vh(v, h):
    P = np.cumsum(h, axis=1) % 2
    R = np.cumsum(v, axis=0) % 2
    XP = np.zeros_like(P); XP[1:, :] = np.cumsum(P[:-1, :], axis=0) % 2
    YP = np.zeros_like(P); YP[:, 1:] = np.cumsum(P[:, :-1], axis=1) % 2
    YR = np.zeros_like(R); YR[:, 1:] = np.cumsum(R[:, :-1], axis=1) % 2
    XYP = np.zeros_like(P); XYP[1:, :] = np.cumsum(YP[:-1, :], axis=0) % 2
    return P | (R<<1) | (XP<<2) | (YP<<3) | (YR<<4) | (XYP<<5)

def find_facets_in_box(v, h, bx0, bx1, by0, by1):
    """Flood-fill facets strictly inside [bx0, bx1) x [by0, by1), verifying box walls are drawn."""
    assert np.all(v[bx0, by0:by1] == 1) and np.all(v[bx1, by0:by1] == 1)
    assert np.all(h[bx0:bx1, by0] == 1) and np.all(h[bx0:bx1, by1] == 1)
    seen = np.zeros((bx1 - bx0, by1 - by0), dtype=bool)
    facets = []
    for p in range(bx0, bx1):
        for q in range(by0, by1):
            if not seen[p - bx0, q - by0]:
                stack = [(p, q)]
                seen[p - bx0, q - by0] = True
                x0 = x1 = p; y0 = y1 = q; cnt = 0
                while stack:
                    x, y = stack.pop()
                    cnt += 1
                    if x < x0: x0 = x
                    if x > x1: x1 = x
                    if y < y0: y0 = y
                    if y > y1: y1 = y
                    if x > bx0 and v[x, y] == 0 and not seen[x-1-bx0, y-by0]:
                        seen[x-1-bx0, y-by0] = True; stack.append((x-1, y))
                    if x+1 < bx1 and v[x+1, y] == 0 and not seen[x+1-bx0, y-by0]:
                        seen[x+1-bx0, y-by0] = True; stack.append((x+1, y))
                    if y > by0 and h[x, y] == 0 and not seen[x-bx0, y-1-by0]:
                        seen[x-bx0, y-1-by0] = True; stack.append((x, y-1))
                    if y+1 < by1 and h[x, y+1] == 0 and not seen[x-bx0, y+1-by0]:
                        seen[x-bx0, y+1-by0] = True; stack.append((x, y+1))
                assert cnt == (x1-x0+1)*(y1-y0+1), "Non-rectangle inside box!"
                facets.append((x0, y0, x1-x0+1, y1-y0+1))
    return facets

def find_max_period2_strips(seq):
    n = len(seq)
    strips = []
    i = 0
    while i < n - 2:
        if seq[i] == seq[i+2]:
            j = i + 2
            while j < n and seq[j] == seq[j-2]:
                j += 1
            strips.append((i, j))
            i = j - 1
        else:
            i += 1
    return strips

def shorten_axis(arr, axis, threshold=10):
    lines = [tuple(arr[i, :].tolist()) for i in range(arr.shape[0])] if axis == 0 else [tuple(arr[:, j].tolist()) for j in range(arr.shape[1])]
    n = len(lines)
    strips = [st for st in find_max_period2_strips(lines) if (st[1] - st[0]) >= threshold]
    if not strips:
        return arr, False
    keep_mask = [True] * n
    for (a, b) in strips:
        L = b - a
        target_L = (threshold - 2) if ((L - (threshold - 2)) % 2 == 0) else (threshold - 1)
        for k in range(a + target_L, b):
            keep_mask[k] = False
    keep_idx = [i for i, keep in enumerate(keep_mask) if keep]
    return (arr[keep_idx, :] if axis == 0 else arr[:, keep_idx]), True

def parse_power2_plus(val):
    for a in (1, 2):
        rem = val - a
        if rem > 0 and (rem & (rem - 1)) == 0:
            return (rem.bit_length() - 1, a)
    return None

def repaired_type_of_array(arr, threshold=10):
    W, H = arr.shape
    a1, ws_flag = shorten_axis(arr, 0, threshold)
    a2, hs_flag = shorten_axis(a1, 1, threshold)
    if ws_flag:
        pw = parse_power2_plus(W)
        w_spec = ('short', pw[1]) if pw else ('short_nonpow2', W)
        wi = pw[0] if pw else None
    else:
        w_spec = ('exact', W); wi = None
    if hs_flag:
        ph = parse_power2_plus(H)
        h_spec = ('short', ph[1]) if ph else ('short_nonpow2', H)
        hj = ph[0] if ph else None
    else:
        h_spec = ('exact', H); hj = None
    exp_info = None
    if ws_flag and hs_flag:
        exp_info = ('diff', wi - hj) if (wi is not None and hj is not None) else ('diff_na', W, H)
    elif ws_flag and not hs_flag and H >= 3:
        exp_info = ('w_exp', wi)
    elif not ws_flag and hs_flag and W >= 3:
        exp_info = ('h_exp', hj)
    return (a2.tobytes(), a2.shape, w_spec, h_spec, exp_info)

# --- Counterexample 2C: Both-shortened 17x17 vs 33x33 ---
def make_both_short_counterexample_doodle(W, H):
    v = np.zeros((W+3, H+3), dtype=np.uint8)
    h = np.zeros((W+3, H+3), dtype=np.uint8)
    v[0, :] = 1; h[:, 0] = 1
    v[2, :] = 1; v[2+W, :] = 1
    h[:, 2] = 1; h[:, 2+H] = 1
    h[3:2+W, 1] = 1
    v[3, 0:2] = 1  # keep exterior rectangular too!
    return v, h

v1, h1 = make_both_short_counterexample_doodle(17, 17)
v2, h2 = make_both_short_counterexample_doodle(33, 33)
t1 = compute_tallies_from_vh(v1, h1)[2:19, 2:19]
t2 = compute_tallies_from_vh(v2, h2)[2:35, 2:35]
rt1 = repaired_type_of_array(t1)
rt2 = repaired_type_of_array(t2)
print("[2C (both-shortened 17x17 vs 33x33, i-j=0)]")
print(f"  Parent 1 (17x17): shape_s={rt1[1]}, w={rt1[2]}, h={rt1[3]}, exp={rt1[4]}")
print(f"  Parent 2 (33x33): shape_s={rt2[1]}, w={rt2[2]}, h={rt2[3]}, exp={rt2[4]}")
print(f"  Parents IDENTICAL repaired type: {rt1 == rt2}")
v1_n, h1_n = draw_direct_doodle(v1, h1, steps=1)
v2_n, h2_n = draw_direct_doodle(v2, h2, steps=1)
f1_n = find_facets_in_box(v1_n, h1_n, 4, 4+34, 4, 4+34)
f2_n = find_facets_in_box(v2_n, h2_n, 4, 4+66, 4, 4+66)
t1_nf = compute_tallies_from_vh(v1_n, h1_n)
t2_nf = compute_tallies_from_vh(v2_n, h2_n)
c1_set = sorted(set((repaired_type_of_array(t1_nf[x:x+w, y:y+hh])[1:], (w, hh)) for (x,y,w,hh) in f1_n), key=lambda z: str(z))
c2_set = sorted(set((repaired_type_of_array(t2_nf[x:x+w, y:y+hh])[1:], (w, hh)) for (x,y,w,hh) in f2_n), key=lambda z: str(z))
print("  Parent 1 distinct (child_type_meta, true_size):")
for item in c1_set: print("   ", item)
print("  Parent 2 distinct (child_type_meta, true_size):")
for item in c2_set: print("   ", item)
c1_types_only = {repaired_type_of_array(t1_nf[x:x+w, y:y+hh]) for (x,y,w,hh) in f1_n}
c2_types_only = {repaired_type_of_array(t2_nf[x:x+w, y:y+hh]) for (x,y,w,hh) in f2_n}
print(f"  Children type sets DIFFER: {c1_types_only != c2_types_only}")
print(f"  Max shortened side among ALL children of 2C: P1={max(max(t[1]) for t in c1_types_only)}, P2={max(max(t[1]) for t in c2_types_only)}")

# --- Counterexample 2A: Period-4 doubled strip (P=0, YP=1, 17x1 vs 33x1) ---
def make_period4_doodle(W, H):
    v = np.zeros((W+3, H+2), dtype=np.uint8)
    h = np.zeros((W+3, H+2), dtype=np.uint8)
    v[0, :] = 1; v[2, :] = 1; v[2+W, :] = 1
    h[:, 0] = 1; h[:, 1] = 1; h[:, 1+H] = 1
    return v, h

v1, h1 = make_period4_doodle(17, 1)
v2, h2 = make_period4_doodle(33, 1)
t1 = compute_tallies_from_vh(v1, h1)[2:19, 1:2]
t2 = compute_tallies_from_vh(v2, h2)[2:35, 1:2]
rt1 = repaired_type_of_array(t1)
rt2 = repaired_type_of_array(t2)
print("\n[2A (Period-4 doubled strip: P=0, YP=1, 17x1 vs 33x1)]")
print(f"  Parent 1 (17x1): shape_s={rt1[1]}, w={rt1[2]}, h={rt1[3]}, exp={rt1[4]}")
print(f"  Parent 2 (33x1): shape_s={rt2[1]}, w={rt2[2]}, h={rt2[3]}, exp={rt2[4]}")
print(f"  Parents IDENTICAL repaired type: {rt1 == rt2}")
v1_n, h1_n = draw_direct_doodle(v1, h1, steps=1)
v2_n, h2_n = draw_direct_doodle(v2, h2, steps=1)
f1_n = find_facets_in_box(v1_n, h1_n, 4, 4+34, 2, 4)
f2_n = find_facets_in_box(v2_n, h2_n, 4, 4+66, 2, 4)
t1_nf = compute_tallies_from_vh(v1_n, h1_n)
t2_nf = compute_tallies_from_vh(v2_n, h2_n)
c1_types = [repaired_type_of_array(t1_nf[x:x+w, y:y+hh])[1:] for (x,y,w,hh) in f1_n]
c2_types = [repaired_type_of_array(t2_nf[x:x+w, y:y+hh])[1:] for (x,y,w,hh) in f2_n]
print(f"  Children of Parent 1 (true {[(w,hh) for (_,_,w,hh) in f1_n]}): {c1_types}")
print(f"  Children of Parent 2 (true {[(w,hh) for (_,_,w,hh) in f2_n]}): {c2_types}")
print(f"  Children types DIFFER: {c1_types != c2_types}")

# --- Attack 2D: Test lengthening by +2, +4, +6 on ALL reachable facets of G_0..G_10! ---
print("\n=== ATTACK 2 ON REAL FACETS OF G_0..G_10 (LENGTHENING STRIPS BY +2, +4, +6) ===")
# Build G_10 by direct drawing (or running sum) and test every distinct facet array with a strip >= 8!
def step_s(s, e, f):
    P, R, XP, YP, YR, XYP = s
    Te = R ^ XP ^ (e & P)
    R_c = Te
    P_c = P ^ YR ^ XYP ^ (e & YP) ^ (f & Te)
    P_c0 = P ^ YR ^ XYP ^ (f & (R ^ XP))
    XP_c = XYP ^ (f & XP) ^ (e & P_c0)
    P_ce0 = P ^ YR ^ XYP ^ (e & YP)
    YP_c = YR ^ XYP ^ (e & YP) ^ (f & P_ce0)
    YR_c = f & Te
    if e == 0 and f == 0: XYP_c = XYP
    elif e == 1 and f == 0: XYP_c = YR
    elif e == 0 and f == 1: XYP_c = 0
    else: XYP_c = P
    return (P_c, R_c, XP_c, YP_c, YR_c, XYP_c)

def enc_s(s): return s[0] | (s[1]<<1) | (s[2]<<2) | (s[3]<<3) | (s[4]<<4) | (s[5]<<5)
def dec_s(x): return (x&1, (x>>1)&1, (x>>2)&1, (x>>3)&1, (x>>4)&1, (x>>5)&1)
STEP_TBL = np.zeros((64, 2, 2), dtype=np.uint8)
for x in range(64):
    for e in (0, 1):
        for f in (0, 1):
            STEP_TBL[x, e, f] = enc_s(step_s(dec_s(x), e, f))

def subdivide_facet(arr):
    W, H = arr.shape
    fine = np.zeros((2*W, 2*H), dtype=np.uint8)
    for e in (0, 1):
        for f in (0, 1):
            fine[e::2, f::2] = STEP_TBL[arr, e, f]
    P_col = arr[:, 0] & 1
    v_cuts = [0] + [2*p + 1 for p in range(W) if P_col[p] == 1] + [2*W]
    children = []
    for si in range(len(v_cuts) - 1):
        x0, x1 = v_cuts[si], v_cuts[si+1]
        p_rep, e_rep = x0 // 2, x0 % 2
        h_cuts = [0]
        for q in range(H):
            c = int(arr[p_rep, q])
            Te = ((c>>1)&1) ^ ((c>>2)&1) ^ (e_rep & (c&1))
            if Te == 1: h_cuts.append(2*q + 1)
        h_cuts.append(2*H)
        for sj in range(len(h_cuts) - 1):
            y0, y1 = h_cuts[sj], h_cuts[sj+1]
            children.append(fine[x0:x1, y0:y1])
    return children

def lengthen_axis(arr, axis, add_lines):
    lines = [tuple(arr[i, :].tolist()) for i in range(arr.shape[0])] if axis == 0 else [tuple(arr[:, j].tolist()) for j in range(arr.shape[1])]
    strips = [st for st in find_max_period2_strips(lines) if (st[1] - st[0]) >= 8]
    if not strips:
        return None
    a, b = strips[0]
    # Insert add_lines (even) copies of the last 2 lines of the strip [b-2, b) right before b
    idx = list(range(0, b)) + [b-2, b-1] * (add_lines // 2) + list(range(b, len(lines)))
    return arr[idx, :] if axis == 0 else arr[:, idx]

def shortened_child_arrays_set(arr, threshold=10):
    res = set()
    for c in subdivide_facet(arr):
        c1, w_s = shorten_axis(c, 0, threshold)
        c2, h_s = shorten_axis(c1, 1, threshold)
        res.add((c2.tobytes(), c2.shape, w_s, h_s))
    return res

# Generate G_10 directly via fast vectorized doubling of (v, h)
v = np.ones((1, 1), dtype=np.uint8)
h = np.ones((1, 1), dtype=np.uint8)
for lvl in range(10):
    W, H = v.shape
    v_new = np.zeros((2*W, 2*H), dtype=np.uint8)
    h_new = np.zeros((2*W, 2*H), dtype=np.uint8)
    v_new[0::2, 0::2] = v; v_new[0::2, 1::2] = v
    h_new[0::2, 0::2] = h; h_new[1::2, 0::2] = h
    P = np.cumsum(h, axis=1) & 1
    v_new[1::2, 0::2] = P; v_new[1::2, 1::2] = P
    R_fine = np.cumsum(v_new[:, 0::2], axis=0) & 1
    h_new[:, 1::2] = R_fine
    v, h = v_new, h_new

tallies_10 = compute_tallies_from_vh(v, h)
# Find all facets of G_10 using corner cells (v=1 and h=1) - wait, let's verify rectangularity by flood fill?
# Better: find facets by corner scanning and check total area == 1024*1024!
W10, H10 = v.shape
distinct_arrays = {}
total_area = 0
for p in range(W10):
    for q in range(H10):
        if v[p, q] == 1 and h[p, q] == 1:
            # Find width and height
            w = 1
            while p + w < W10 and v[p + w, q] == 0: w += 1
            hh = 1
            while q + hh < H10 and h[p, q + hh] == 0: hh += 1
            total_area += w * hh
            sub = tallies_10[p:p+w, q:q+hh]
            key = (sub.tobytes(), (w, hh))
            if key not in distinct_arrays:
                distinct_arrays[key] = sub
assert total_area == W10 * H10
print(f"G_10: {len(distinct_arrays)} distinct exact facet tally arrays (total area verified = {total_area})")

tested_real = 0
mismatches_real = 0
for (b_bytes, (w, hh)), arr in distinct_arrays.items():
    for axis in (0, 1):
        base_set = shortened_child_arrays_set(arr, 10)
        for add in (2, 4, 6):
            arr_ext = lengthen_axis(arr, axis, add)
            if arr_ext is None: continue
            tested_real += 1
            ext_set = shortened_child_arrays_set(arr_ext, 10)
            if ext_set != base_set:
                mismatches_real += 1
                print(f"MISMATCH on real facet {w}x{hh} axis={axis} +{add}!")
print(f"Real G_10 facet lengthening tests (+2, +4, +6 along cols/rows with strip >= 8): {tested_real} tested, {mismatches_real} mismatches!")
PY
```

Command Line Output:

```
[2C (both-shortened 17x17 vs 33x33, i-j=0)]
  Parent 1 (17x17): shape_s=(9, 9), w=('short', 1), h=('short', 1), exp=('diff', 0)
  Parent 2 (33x33): shape_s=(9, 9), w=('short', 1), h=('short', 1), exp=('diff', 0)
  Parents IDENTICAL repaired type: True
  Parent 1 distinct (child_type_meta, true_size):
    (((1, 8), ('exact', 1), ('short', 2), None), (1, 34))
    (((2, 1), ('exact', 2), ('exact', 1), None), (2, 1))
    (((2, 2), ('exact', 2), ('exact', 2), None), (2, 2))
    (((2, 8), ('exact', 2), ('short', 2), None), (2, 34))
    (((3, 8), ('exact', 3), ('short', 2), ('h_exp', 5)), (3, 34))
  Parent 2 distinct (child_type_meta, true_size):
    (((1, 8), ('exact', 1), ('short', 2), None), (1, 66))
    (((2, 1), ('exact', 2), ('exact', 1), None), (2, 1))
    (((2, 2), ('exact', 2), ('exact', 2), None), (2, 2))
    (((2, 8), ('exact', 2), ('short', 2), None), (2, 66))
    (((3, 8), ('exact', 3), ('short', 2), ('h_exp', 6)), (3, 66))
  Children type sets DIFFER: True
  Max shortened side among ALL children of 2C: P1=8, P2=8

[2A (Period-4 doubled strip: P=0, YP=1, 17x1 vs 33x1)]
  Parent 1 (17x1): shape_s=(9, 1), w=('short', 1), h=('exact', 1), exp=None
  Parent 2 (33x1): shape_s=(9, 1), w=('short', 1), h=('exact', 1), exp=None
  Parents IDENTICAL repaired type: True
  Children of Parent 1 (true [(34, 2)]): [((34, 2), ('exact', 34), ('exact', 2), None)]
  Children of Parent 2 (true [(66, 2)]): [((66, 2), ('exact', 66), ('exact', 2), None)]
  Children types DIFFER: True

=== ATTACK 2 ON REAL FACETS OF G_0..G_10 (LENGTHENING STRIPS BY +2, +4, +6) ===
G_10: 338 distinct exact facet tally arrays (total area verified = 1048576)
Real G_10 facet lengthening tests (+2, +4, +6 along cols/rows with strip >= 8): 648 tested, 0 mismatches!
[stderr]
OpenBLAS WARNING - could not determine the L2 cache size on this system, assuming 256k
```

Counterexample 2C ($17\times 17$ vs. $33\times 33$, both sides shortened with $i-j=0$) also succeeds under direct drawing: both doodles share the same repaired type and satisfy the $\le 10$ shortened-side and $2a-\delta\in\{1,2\}$ checks on every child, yet yield $3\times 34$ (exponent 5) versus $3\times 66$ (exponent 6). By contrast, all 648 lengthening tests ($+2, +4, +6$) across the 338 distinct real facet arrays of $G_{10}$ produced zero mismatches. Next, auditing Section 2's 81-state recurrence and remaining type invariants, while running an independent C streaming union-find census and F2 check on directly drawn segments through $G_{16}$.

Worked for 1 minute 9 seconds

Ran Python script

Command Line Input:

```
$ python3 <<'PY'
import numpy as np

# 1. Verify Section 2: 81-state machine, exact a(N), Barker's recurrence, and G_15/G_16 facet counts
def step_full(st, e, f):
    v, h, P, R, XP, YP, YR, XYP = st
    Te = R ^ XP ^ (e & P)
    v_c = P if e == 1 else v
    h_c = Te if f == 1 else h
    R_c = Te
    P_c = P ^ YR ^ XYP ^ (e & YP) ^ (f & Te)
    P_c0 = P ^ YR ^ XYP ^ (f & (R ^ XP))
    XP_c = XYP ^ (f & XP) ^ (e & P_c0)
    P_ce0 = P ^ YR ^ XYP ^ (e & YP)
    YP_c = YR ^ XYP ^ (e & YP) ^ (f & P_ce0)
    YR_c = f & Te
    if e == 0 and f == 0: XYP_c = XYP
    elif e == 1 and f == 0: XYP_c = YR
    elif e == 0 and f == 1: XYP_c = 0
    else: XYP_c = P
    return (v_c, h_c, P_c, R_c, XP_c, YP_c, YR_c, XYP_c)

init = (1, 1, 1, 1, 0, 0, 0, 0)
states = [init]
idx = {init: 0}
q = [init]
while q:
    st = q.pop(0)
    for e in (0, 1):
        for f in (0, 1):
            nxt = step_full(st, e, f)
            if nxt not in idx:
                idx[nxt] = len(states)
                states.append(nxt)
                q.append(nxt)

S = len(states)
M = [[0]*S for _ in range(S)]
for i, st in enumerate(states):
    for e in (0, 1):
        for f in (0, 1):
            j = idx[step_full(st, e, f)]
            M[j][i] += 1

# Exact Python big-int matrix-vector multiplication!
vec = [0]*S
vec[0] = 1
a = {}
for n in range(210):
    # a(2n): cells with v=1 and h=1
    a[2*n] = sum(vec[i] for i, st in enumerate(states) if st[0] == 1 and st[1] == 1)
    # a(2n+1): sum of (v + P) over cells with h=1
    a[2*n+1] = sum(vec[i] * (st[0] + st[2]) for i, st in enumerate(states) if st[1] == 1)
    new_vec = [0]*S
    for r in range(S):
        s_val = 0
        row = M[r]
        for c in range(S):
            if row[c]:
                s_val += row[c] * vec[c]
        new_vec[r] = s_val
    vec = new_vec

# Check Barker's recurrence for N = 13 .. 419 (407 consecutive values > 391!)
coeffs = [2, 2, -6, 7, -4, -12, 20, -12, 0, 12, -16, 8]
defects = 0
for N in range(13, 420):
    rhs = sum(coeffs[k-1] * a[N - k] for k in range(1, 13))
    if a[N] != rhs:
        defects += 1
        print(f"Barker recurrence FAILS at N={N}: a={a[N]}, rhs={rhs}")
print(f"81-state machine: S={S}. Barker's recurrence checked for N=13..419 (407 values): defects={defects}")
for n in range(10, 18):
    print(f"  G_{n} (N={2*n}): a({2*n}) = {a[2*n]:,}")

# Also check if the remark on line 85 ("no facet of width >= 3 and height 2 is followed by one larger in both directions") holds in the 260 types!
from collections import deque
def enc_s(s): return s[0]|(s[1]<<1)|(s[2]<<2)|(s[3]<<3)|(s[4]<<4)|(s[5]<<5)
def dec_s(x): return (x&1,(x>>1)&1,(x>>2)&1,(x>>3)&1,(x>>4)&1,(x>>5)&1)
STEP_TBL = np.zeros((64, 2, 2), dtype=np.uint8)
for x in range(64):
    s = dec_s(x)
    for e in (0, 1):
        for f in (0, 1):
            st = step_full((0,0)+s, e, f)[2:]
            STEP_TBL[x, e, f] = enc_s(st)

def find_max_period2_strips(seq):
    n = len(seq); strips = []; i = 0
    while i < n - 2:
        if seq[i] == seq[i+2]:
            j = i + 2
            while j < n and seq[j] == seq[j-2]: j += 1
            strips.append((i, j)); i = j - 1
        else: i += 1
    return strips

def shorten_axis(arr, axis, threshold=10):
    lines = [tuple(arr[i, :].tolist()) for i in range(arr.shape[0])] if axis == 0 else [tuple(arr[:, j].tolist()) for j in range(arr.shape[1])]
    strips = [st for st in find_max_period2_strips(lines) if (st[1]-st[0]) >= threshold]
    if not strips: return arr, False
    a, b = strips[0]; L = b - a
    target_L = (threshold-2) if ((L-(threshold-2))%2==0) else (threshold-1)
    keep = list(range(0, a+target_L)) + list(range(b, len(lines)))
    return (arr[keep, :] if axis==0 else arr[:, keep]), True

def subdivide_facet(arr):
    W, H = arr.shape
    fine = np.zeros((2*W, 2*H), dtype=np.uint8)
    for e in (0, 1):
        for f in (0, 1): fine[e::2, f::2] = STEP_TBL[arr, e, f]
    P_col = arr[:, 0] & 1
    v_cuts = [0] + [2*p+1 for p in range(W) if P_col[p]==1] + [2*W]
    ch = []
    for si in range(len(v_cuts)-1):
        x0, x1 = v_cuts[si], v_cuts[si+1]
        p_rep, e_rep = x0//2, x0%2
        h_cuts = [0]
        for q in range(H):
            c = int(arr[p_rep, q])
            if (((c>>1)&1) ^ ((c>>2)&1) ^ (e_rep & (c&1))) == 1: h_cuts.append(2*q+1)
        h_cuts.append(2*H)
        for sj in range(len(h_cuts)-1):
            y0, y1 = h_cuts[sj], h_cuts[sj+1]
            ch.append((x0, x1, y0, y1, fine[x0:x1, y0:y1]))
    return ch

def parse_power2_plus(val):
    for a in (1, 2):
        rem = val - a
        if rem > 0 and (rem & (rem - 1)) == 0: return (rem.bit_length()-1, a)
    return None

# Run closure and inspect w>=3, h==2 types AND minimum true length of all shortened sides!
init_arr = np.array([[enc_s((1,1,0,0,0,0))]], dtype=np.uint8)
init_t = (init_arr.tobytes(), (1,1), ('exact',1), ('exact',1), None)
seen = {init_t: 0}
q = deque([(init_t, 0)])
w_ge3_h2_max_child_h = {}
min_exp_short_w = 999
min_exp_short_h = 999
newly_shortened_sizes = set()

while q:
    t, lvl = q.popleft()
    ab, (ws, hs), w_spec, h_spec, exp_info = t
    arr = np.frombuffer(ab, dtype=np.uint8).reshape((ws, hs))
    w_s = (w_spec[0]=='short'); h_s = (h_spec[0]=='short')
    w_strip = [st for st in find_max_period2_strips([tuple(arr[i,:].tolist()) for i in range(ws)]) if (st[1]-st[0])>=8][0] if w_s else None
    h_strip = [st for st in find_max_period2_strips([tuple(arr[:,j].tolist()) for j in range(hs)]) if (st[1]-st[0])>=8][0] if h_s else None
    children = subdivide_facet(arr)
    if (w_s or w_spec[1]>=3) and (not h_s and h_spec[1]==2):
        max_ch = max(y1-y0 for (x0,x1,y0,y1,_) in children)
        max_cw = max(x1-x0 for (x0,x1,y0,y1,_) in children)
        # Check if any child has cw > w (or crosses_w) AND ch > 2!
        larger_both = []
        for (x0,x1,y0,y1,_) in children:
            cw, ch = x1-x0, y1-y0
            w_larger = (x0<=2*w_strip[0] and x1>=2*w_strip[1]) if w_s else (cw > w_spec[1])
            if w_larger and ch > 2:
                larger_both.append((cw, ch))
        w_ge3_h2_max_child_h[(w_spec, h_spec, lvl)] = (max_ch, larger_both)
    for (x0,x1,y0,y1,carr) in children:
        cw_sim, ch_sim = x1-x0, y1-y0
        cr_w = (w_s and x0<=2*w_strip[0] and x1>=2*w_strip[1])
        cr_h = (h_s and y0<=2*h_strip[0] and y1>=2*h_strip[1])
        c1, cwd = shorten_axis(carr, 0, 10)
        c2, chd = shorten_axis(c1, 1, 10)
        if cr_w:
            cw_spec = ('short', 2*w_spec[1]-(2*ws-cw_sim)); cw_exp='i+1'
        elif cwd:
            p = parse_power2_plus(cw_sim); cw_spec = ('short', p[1]); cw_exp=('const', p[0])
            min_exp_short_w = min(min_exp_short_w, p[0])
            newly_shortened_sizes.add(('w', cw_sim, p))
        else: cw_spec = ('exact', cw_sim); cw_exp=None
        if cr_h:
            ch_spec = ('short', 2*h_spec[1]-(2*hs-ch_sim)); ch_exp='j+1'
        elif chd:
            p = parse_power2_plus(ch_sim); ch_spec = ('short', p[1]); ch_exp=('const', p[0])
            min_exp_short_h = min(min_exp_short_h, p[0])
            newly_shortened_sizes.add(('h', ch_sim, p))
        else: ch_spec = ('exact', ch_sim); ch_exp=None
        cws, chs = (cw_spec[0]=='short'), (ch_spec[0]=='short')
        cei = None
        if cws and chs:
            if cw_exp=='i+1' and ch_exp=='j+1': cei=('diff', exp_info[1])
            elif cw_exp=='i+1': cei=('diff', exp_info[1]+1-ch_exp[1])
            elif ch_exp=='j+1': cei=('diff', cw_exp[1]-(exp_info[1]+1))
            else: cei=('diff', cw_exp[1]-ch_exp[1])
        elif cws and not chs and ch_spec[1]>=3:
            cei=('w_exp', exp_info[1]+1 if cw_exp=='i+1' else cw_exp[1])
        elif not cws and chs and cw_spec[1]>=3:
            cei=('h_exp', exp_info[1]+1 if ch_exp=='j+1' else ch_exp[1])
        ct = (c2.tobytes(), c2.shape, cw_spec, ch_spec, cei)
        if ct not in seen:
            seen[ct] = lvl + 1
            q.append((ct, lvl + 1))

print(f"\nNewly shortened side sizes when first entering shortened state: {sorted(newly_shortened_sizes)}")
print(f"Minimum exponent when first shortened: w={min_exp_short_w}, h={min_exp_short_h}")
print("Check line 85 remark (w>=3, h=2 followed by child larger in BOTH directions):")
for k, v in sorted(w_ge3_h2_max_child_h.items(), key=lambda x: str(x[0])):
    print(f"  {k}: max_child_h={v[0]}, children_larger_in_both={v[1]}")
PY
```

Command Line Output:

```
81-state machine: S=81. Barker's recurrence checked for N=13..419 (407 values): defects=0
  G_10 (N=20): a(20) = 252,997
  G_11 (N=22): a(22) = 972,339
  G_12 (N=24): a(24) = 3,739,775
  G_13 (N=26): a(26) = 14,389,629
  G_14 (N=28): a(28) = 55,378,713
  G_15 (N=30): a(30) = 213,148,903
  G_16 (N=32): a(32) = 820,441,299
  G_17 (N=34): a(34) = 3,158,089,841

Newly shortened side sizes when first entering shortened state: [('h', 17, (4, 1)), ('h', 18, (4, 2)), ('w', 17, (4, 1)), ('w', 18, (4, 2))]
Minimum exponent when first shortened: w=4, h=4
Check line 85 remark (w>=3, h=2 followed by child larger in BOTH directions):
  (('exact', 3), ('exact', 2), 3): max_child_h=3, children_larger_in_both=[]
  (('exact', 3), ('exact', 2), 4): max_child_h=4, children_larger_in_both=[]
  (('exact', 3), ('exact', 2), 5): max_child_h=3, children_larger_in_both=[]
  (('exact', 3), ('exact', 2), 6): max_child_h=4, children_larger_in_both=[]
  (('exact', 3), ('exact', 2), 7): max_child_h=3, children_larger_in_both=[]
  (('exact', 4), ('exact', 2), 5): max_child_h=3, children_larger_in_both=[]
  (('exact', 4), ('exact', 2), 7): max_child_h=3, children_larger_in_both=[]
  (('exact', 5), ('exact', 2), 5): max_child_h=4, children_larger_in_both=[]
  (('exact', 5), ('exact', 2), 7): max_child_h=4, children_larger_in_both=[]
  (('exact', 9), ('exact', 2), 6): max_child_h=4, children_larger_in_both=[]
  (('exact', 9), ('exact', 2), 8): max_child_h=4, children_larger_in_both=[]
  (('short', 1), ('exact', 2), 7): max_child_h=4, children_larger_in_both=[]
  (('short', 1), ('exact', 2), 9): max_child_h=4, children_larger_in_both=[]
[stderr]
OpenBLAS WARNING - could not determine the L2 cache size on this system, assuming 256k
```

Wrote census_uf.c+527−0

File content:

+Added: #include <stdio.h>

+Added: #include <stdlib.h>

+Added: #include <stdint.h>

+Added: #include <string.h>

+Added: #include <time.h>

+Added:

+Added: /*

+Added:  * Independent C facet census & F2 checker for Conant's gasket (b=m=2, blank page).

+Added:  * 1. Generates G_0 -> G_1 -> ... -> G_max by DIRECT bit-packed ray-crossing drawing

+Added:  *    (NO running-sum formulas, NO 81-state machine).

+Added:  * 2. Performs GENUINE 2-row streaming Union-Find on drawn segments (v, h)

+Added:  *    without assuming facets are rectangles, verifying area == w * h for every facet.

+Added:  * 3. Checks EVERY facet shape against F1 and counts 6th-class (2R_k x R_{k+1}) facets.

+Added:  * 4. Checks F2 exhaustively on EVERY facet of G_n (with w,h >= 3) inside G_{n+1}

+Added:  *    for all n <= max_n - 1!

+Added:  */

+Added:

+Added: static inline uint64_t prefix_xor64(uint64_t x) {

+Added:     x ^= x << 1;

+Added:     x ^= x << 2;

+Added:     x ^= x << 4;

+Added:     x ^= x << 8;

+Added:     x ^= x << 16;

+Added:     x ^= x << 32;

+Added:     return x;

+Added: }

+Added:

+Added: /* Spread 32 bits into even positions of 64 bits (0, 2, 4, ..., 62) */

+Added: static inline uint64_t spread_bits32(uint32_t v) {

+Added:     uint64_t x = v;

+Added:     x = (x | (x << 16)) & 0x0000FFFF0000FFFFULL;

+Added:     x = (x | (x << 8))  & 0x00FF00FF00FF00FFULL;

+Added:     x = (x | (x << 4))  & 0x0F0F0F0F0F0F0F0FULL;

+Added:     x = (x | (x << 2))  & 0x3333333333333333ULL;

+Added:     x = (x | (x << 1))  & 0x5555555555555555ULL;

+Added:     return x;

+Added: }

+Added:

+Added: typedef struct {

+Added:     int n;

+Added:     uint32_t N;      /* 2^n */

+Added:     uint32_t words;  /* (N + 63) / 64 words per row */

+Added:     uint64_t *v;     /* row-major: row q at v + q*words, bit p is v(p, q) */

+Added:     uint64_t *h;     /* row-major: row q at h + q*words, bit p is h(p, q) */

+Added: } Grid;

+Added:

+Added: static void grid_free(Grid *g) {

+Added:     free(g->v);

+Added:     free(g->h);

+Added:     g->v = g->h = NULL;

+Added: }

+Added:

+Added: static Grid grid_init_G0(void) {

+Added:     Grid g;

+Added:     g.n = 0; g.N = 1; g.words = 1;

+Added:     g.v = (uint64_t *)calloc(1, sizeof(uint64_t));

+Added:     g.h = (uint64_t *)calloc(1, sizeof(uint64_t));

+Added:     g.v[0] = 1ULL;

+Added:     g.h[0] = 1ULL;

+Added:     return g;

+Added: }

+Added:

+Added: /* Direct ray-crossing doubling: G_n -> G_{n+1} */

+Added: static Grid grid_double_direct(const Grid *g) {

+Added:     Grid ng;

+Added:     ng.n = g->n + 1;

+Added:     ng.N = g->N * 2;

+Added:     ng.words = (ng.N + 63) / 64;

+Added:     size_t total_words = (size_t)ng.N * (size_t)ng.words;

+Added:     ng.v = (uint64_t *)calloc(total_words, sizeof(uint64_t));

+Added:     ng.h = (uint64_t *)calloc(total_words, sizeof(uint64_t));

+Added:     if (!ng.v || !ng.h) {

+Added:         fprintf(stderr, "OOM allocating G_%d (%zu MB)\n", ng.n, (total_words * 16) >> 20);

+Added:         exit(1);

+Added:     }

+Added:

+Added:     /* Running vertical ray parity acc_v[w] for each word w in old row (col p -> bit p) */

+Added:     uint64_t *acc_v = (uint64_t *)calloc(g->words, sizeof(uint64_t));

+Added:

+Added:     for (uint32_t q = 0; q < g->N; q++) {

+Added:         const uint64_t *old_v = g->v + (size_t)q * g->words;

+Added:         const uint64_t *old_h = g->h + (size_t)q * g->words;

+Added:         uint64_t *nv0 = ng.v + (size_t)(2*q) * ng.words;

+Added:         uint64_t *nv1 = ng.v + (size_t)(2*q + 1) * ng.words;

+Added:         uint64_t *nh0 = ng.h + (size_t)(2*q) * ng.words;

+Added:         uint64_t *nh1 = ng.h + (size_t)(2*q + 1) * ng.words;

+Added:

+Added:         /* Step 1: Update vertical rays coming down from top (crossing old_h at row q),

+Added:          * interleave old_v at even columns 2p and new vertical ray acc_v at odd columns 2p+1,

+Added:          * and stretch old_h to both 2p and 2p+1 at row 2q. */

+Added:         if (g->N < 64) {

+Added:             /* Single partial word */

+Added:             acc_v[0] ^= old_h[0];

+Added:             uint64_t mask = (1ULL << g->N) - 1ULL;

+Added:             uint32_t ov = (uint32_t)(old_v[0] & mask);

+Added:             uint32_t av = (uint32_t)(acc_v[0] & mask);

+Added:             uint32_t oh = (uint32_t)(old_h[0] & mask);

+Added:             uint64_t v_row = spread_bits32(ov) | (spread_bits32(av) << 1);

+Added:             uint64_t h_spread = spread_bits32(oh);

+Added:             uint64_t h_row = h_spread | (h_spread << 1);

+Added:             nv0[0] = v_row;

+Added:             nv1[0] = v_row;

+Added:             nh0[0] = h_row;

+Added:         } else {

+Added:             for (uint32_t w = 0; w < g->words; w++) {

+Added:                 acc_v[w] ^= old_h[w];

+Added:                 uint64_t ov = old_v[w];

+Added:                 uint64_t av = acc_v[w];

+Added:                 uint64_t oh = old_h[w];

+Added:                 uint64_t v_lo = spread_bits32((uint32_t)ov) | (spread_bits32((uint32_t)av) << 1);

+Added:                 uint64_t v_hi = spread_bits32((uint32_t)(ov >> 32)) | (spread_bits32((uint32_t)(av >> 32)) << 1);

+Added:                 uint64_t h_lo_s = spread_bits32((uint32_t)oh);

+Added:                 uint64_t h_hi_s = spread_bits32((uint32_t)(oh >> 32));

+Added:                 nv0[2*w]     = v_lo; nv1[2*w]     = v_lo;

+Added:                 nv0[2*w + 1] = v_hi; nv1[2*w + 1] = v_hi;

+Added:                 nh0[2*w]     = h_lo_s | (h_lo_s << 1);

+Added:                 nh0[2*w + 1] = h_hi_s | (h_hi_s << 1);

+Added:             }

+Added:         }

+Added:

+Added:         /* Step 2: Horizontal ray coming in from left across row 2q+1,

+Added:          * crossing ALL vertical lines nv0 (old + new)! */

+Added:         uint64_t carry = 0;

+Added:         for (uint32_t w = 0; w < ng.words; w++) {

+Added:             uint64_t px = prefix_xor64(nv0[w]) ^ carry;

+Added:             nh1[w] = px;

+Added:             carry = (px >> 63) ? ~0ULL : 0ULL;

+Added:         }

+Added:         if (ng.N < 64) {

+Added:             uint64_t mask = (1ULL << ng.N) - 1ULL;

+Added:             nh1[0] &= mask;

+Added:         }

+Added:     }

+Added:     free(acc_v);

+Added:     return ng;

+Added: }

+Added:

+Added: static inline int get_bit(const uint64_t *row, uint32_t p) {

+Added:     return (int)((row[p >> 6] >> (p & 63)) & 1ULL);

+Added: }

+Added:

+Added: /* Check F1 membership for shape (w, h) */

+Added: static int is_R(uint32_t x, int *k_out) {

+Added:     if (x == 1) { if (k_out) *k_out = 0; return 1; }

+Added:     uint32_t r = x - 1;

+Added:     if ((r & (r - 1)) == 0) {

+Added:         int k = 1;

+Added:         while ((1U << (k - 1)) < r) k++;

+Added:         if (k_out) *k_out = k;

+Added:         return 1;

+Added:     }

+Added:     return 0;

+Added: }

+Added:

+Added: static int is_2R(uint32_t x, int *k_out) {

+Added:     if (x & 1) return 0;

+Added:     return is_R(x >> 1, k_out);

+Added: }

+Added:

+Added: /* Returns class ID:

+Added:  *  1..6 for the 6 both>=3 classes (6 = 2R_k x R_{k+1}),

+Added:  *  10..17 for the thin/small classes,

+Added:  *  0 if NOT in F1! */

+Added: static int classify_F1(uint32_t w, uint32_t h, int *k_out) {

+Added:     int kw, kh;

+Added:     if (w >= 3 && h >= 3) {

+Added:         if (is_R(w, &kw) && is_R(h, &kh)) {

+Added:             if (kw == kh)     { if (k_out) *k_out = kw; return 1; } /* R_k x R_k */

+Added:             if (kh == kw + 1) { if (k_out) *k_out = kw; return 2; } /* R_k x R_{k+1} */

+Added:         }

+Added:         if (is_R(w, &kw) && is_2R(h, &kh)) {

+Added:             if (kw == kh)     { if (k_out) *k_out = kw; return 3; } /* R_k x 2R_k */

+Added:             if (kw == kh + 1) { if (k_out) *k_out = kh; return 4; } /* R_{k+1} x 2R_k */

+Added:         }

+Added:         if (is_2R(w, &kw) && is_R(h, &kh)) {

+Added:             if (kh == kw + 2) { if (k_out) *k_out = kw; return 5; } /* 2R_k x R_{k+2} */

+Added:             if (kh == kw + 1) { if (k_out) *k_out = kw; return 6; } /* 2R_k x R_{k+1} */

+Added:         }

+Added:         return 0;

+Added:     }

+Added:     if (w == 1 && is_R(h, &kh))  return 10;

+Added:     if (w == 1 && is_2R(h, &kh)) return 11;

+Added:     if (w == 2 && is_R(h, &kh))  return 12;

+Added:     if (h == 1 && is_R(w, &kw))  return 13;

+Added:     if (h == 1 && is_2R(w, &kw)) return 14;

+Added:     if (h == 2 && is_R(w, &kw))  return 15;

+Added:     if (w == 2 && h == 4)        return 16;

+Added:     if (w == 4 && h == 2)        return 17;

+Added:     return 0;

+Added: }

+Added:

+Added: /* Shape hash table */

+Added: #define HT_SIZE 65536

+Added: typedef struct {

+Added:     uint32_t w, h;

+Added:     uint64_t count;

+Added:     int used;

+Added: } ShapeEntry;

+Added:

+Added: static ShapeEntry ht[HT_SIZE];

+Added:

+Added: static void ht_clear(void) { memset(ht, 0, sizeof(ht)); }

+Added:

+Added: static void ht_add(uint32_t w, uint32_t h) {

+Added:     uint32_t idx = ((w * 2654435761U) ^ (h * 2246822519U)) & (HT_SIZE - 1);

+Added:     while (ht[idx].used) {

+Added:         if (ht[idx].w == w && ht[idx].h == h) { ht[idx].count++; return; }

+Added:         idx = (idx + 1) & (HT_SIZE - 1);

+Added:     }

+Added:     ht[idx].used = 1;

+Added:     ht[idx].w = w;

+Added:     ht[idx].h = h;

+Added:     ht[idx].count = 1;

+Added: }

+Added:

+Added: /* Check F2 for facet F = [x0, x0+w) x [y0, y0+h) of G_n inside G_{n+1} (g_next).

+Added:  * Assumes all facets of G_{n+1} are rectangles (verified independently by streaming UF on G_{n+1}).

+Added:  * Counts all corners (v_next=1 && h_next=1) in [2*x0, 2*x0+2*w) x [2*y0, 2*y0+2*h),

+Added:  * measures each child's (cw, ch), verifies sum(cw*ch) == 4*w*h,

+Added:  * verifies exactly 1 child has cw >= 2*w-2 && ch >= 2*h-2, and verifies class progression! */

+Added: static uint64_t f2_checked = 0;

+Added: static uint64_t f2_failures = 0;

+Added: static uint64_t f2_class_failures = 0;

+Added: static uint64_t f2_area_failures = 0;

+Added:

+Added: static void check_F2_for_facet(const Grid *gn1, uint32_t x0, uint32_t y0, uint32_t w, uint32_t h) {

+Added:     f2_checked++;

+Added:     uint32_t fx0 = 2 * x0, fx1 = 2 * (x0 + w);

+Added:     uint32_t fy0 = 2 * y0, fy1 = 2 * (y0 + h);

+Added:     uint32_t need_w = 2 * w - 2;

+Added:     uint32_t need_h = 2 * h - 2;

+Added:     int big_cnt = 0;

+Added:     uint32_t big_w = 0, big_h = 0;

+Added:     uint64_t sum_area = 0;

+Added:

+Added:     uint32_t w_lo = fx0 >> 6;

+Added:     uint32_t w_hi = (fx1 - 1) >> 6;

+Added:

+Added:     for (uint32_t y = fy0; y < fy1; y++) {

+Added:         const uint64_t *vr = gn1->v + (size_t)y * gn1->words;

+Added:         const uint64_t *hr = gn1->h + (size_t)y * gn1->words;

+Added:         for (uint32_t wi = w_lo; wi <= w_hi; wi++) {

+Added:             uint64_t corners = vr[wi] & hr[wi];

+Added:             if (wi == w_lo) corners &= (~0ULL << (fx0 & 63));

+Added:             if (wi == w_hi && (fx1 & 63)) corners &= ((1ULL << (fx1 & 63)) - 1ULL);

+Added:             while (corners) {

+Added:                 int bit = __builtin_ctzll(corners);

+Added:                 corners &= corners - 1;

+Added:                 uint32_t x = (wi << 6) + (uint32_t)bit;

+Added:                 /* Measure child width: next v=1 on row y after x */

+Added:                 uint32_t cw = 1;

+Added:                 uint32_t cx = x + 1;

+Added:                 /* Fast bit scan in vr for next 1-bit */

+Added:                 if (cx < fx1) {

+Added:                     uint32_t cwi = cx >> 6;

+Added:                     uint64_t rem = vr[cwi] >> (cx & 63);

+Added:                     if (rem) {

+Added:                         uint32_t nx = cx + (uint32_t)__builtin_ctzll(rem);

+Added:                         if (nx > fx1) nx = fx1;

+Added:                         cw = nx - x;

+Added:                     } else {

+Added:                         cwi++;

+Added:                         uint32_t nx = fx1;

+Added:                         while (cwi <= w_hi) {

+Added:                             if (vr[cwi]) {

+Added:                                 nx = (cwi << 6) + (uint32_t)__builtin_ctzll(vr[cwi]);

+Added:                                 if (nx > fx1) nx = fx1;

+Added:                                 break;

+Added:                             }

+Added:                             cwi++;

+Added:                         }

+Added:                         cw = nx - x;

+Added:                     }

+Added:                 }

+Added:                 /* Measure child height: next h=1 in col x after y */

+Added:                 uint32_t ch = 1;

+Added:                 uint32_t cy = y + 1;

+Added:                 uint32_t xw = x >> 6;

+Added:                 uint64_t xbit = 1ULL << (x & 63);

+Added:                 while (cy < fy1 && !(gn1->h[(size_t)cy * gn1->words + xw] & xbit)) {

+Added:                     cy++;

+Added:                 }

+Added:                 ch = cy - y;

+Added:                 sum_area += (uint64_t)cw * (uint64_t)ch;

+Added:                 if (cw >= need_w && ch >= need_h) {

+Added:                     big_cnt++;

+Added:                     big_w = cw;

+Added:                     big_h = ch;

+Added:                 }

+Added:             }

+Added:         }

+Added:     }

+Added:     if (sum_area != 4ULL * (uint64_t)w * (uint64_t)h) {

+Added:         if (f2_area_failures < 5)

+Added:             fprintf(stderr, "F2 AREA MISMATCH at (%u,%u) %ux%u: sum=%llu != %llu\n",

+Added:                     x0, y0, w, h, (unsigned long long)sum_area, (unsigned long long)(4ULL*w*h));

+Added:         f2_area_failures++;

+Added:     }

+Added:     if (big_cnt != 1) {

+Added:         if (f2_failures < 5)

+Added:             fprintf(stderr, "F2 FAIL at (%u,%u) %ux%u: big_cnt=%d\n", x0, y0, w, h, big_cnt);

+Added:         f2_failures++;

+Added:     } else {

+Added:         int kp, kc;

+Added:         int cp = classify_F1(w, h, &kp);

+Added:         int cc = classify_F1(big_w, big_h, &kc);

+Added:         int ok_prog = (cp == cc && kc == kp + 1) || (w == 3 && h == 3 && big_w == 4 && big_h == 5);

+Added:         if (!ok_prog) {

+Added:             if (f2_class_failures < 5)

+Added:                 fprintf(stderr, "F2 CLASS PROG FAIL at (%u,%u) %ux%u (c=%d,k=%d) -> %ux%u (c=%d,k=%d)\n",

+Added:                         x0, y0, w, h, cp, kp, big_w, big_h, cc, kc);

+Added:             f2_class_failures++;

+Added:         }

+Added:     }

+Added: }

+Added:

+Added: /* Genuine 2-row streaming Union-Find on Grid g (with optional F2 check against gn1) */

+Added: typedef struct {

+Added:     int32_t parent;

+Added:     uint32_t xmin, xmax, ymin, ymax;

+Added:     uint64_t area;

+Added:     int32_t new_id;

+Added: } UFNode;

+Added:

+Added: static UFNode *uf_nodes = NULL;

+Added: static int32_t *prev_row_id = NULL;

+Added: static int32_t *curr_row_id = NULL;

+Added: static int uf_cap = 0;

+Added:

+Added: static int32_t uf_find(int32_t x) {

+Added:     while (uf_nodes[x].parent != x) {

+Added:         uf_nodes[x].parent = uf_nodes[uf_nodes[x].parent].parent;

+Added:         x = uf_nodes[x].parent;

+Added:     }

+Added:     return x;

+Added: }

+Added:

+Added: static int32_t uf_union(int32_t a, int32_t b) {

+Added:     a = uf_find(a);

+Added:     b = uf_find(b);

+Added:     if (a == b) return a;

+Added:     if (uf_nodes[a].area < uf_nodes[b].area) { int32_t t = a; a = b; b = t; }

+Added:     uf_nodes[b].parent = a;

+Added:     uf_nodes[a].area += uf_nodes[b].area;

+Added:     if (uf_nodes[b].xmin < uf_nodes[a].xmin) uf_nodes[a].xmin = uf_nodes[b].xmin;

+Added:     if (uf_nodes[b].xmax > uf_nodes[a].xmax) uf_nodes[a].xmax = uf_nodes[b].xmax;

+Added:     if (uf_nodes[b].ymin < uf_nodes[a].ymin) uf_nodes[a].ymin = uf_nodes[b].ymin;

+Added:     if (uf_nodes[b].ymax > uf_nodes[a].ymax) uf_nodes[a].ymax = uf_nodes[b].ymax;

+Added:     return a;

+Added: }

+Added:

+Added: static void census_union_find(const Grid *g, const Grid *gn1) {

+Added:     uint32_t N = g->N;

+Added:     int need_cap = (int)(3 * N + 16);

+Added:     if (need_cap > uf_cap) {

+Added:         uf_cap = need_cap;

+Added:         uf_nodes = (UFNode *)realloc(uf_nodes, (size_t)uf_cap * sizeof(UFNode));

+Added:         prev_row_id = (int32_t *)realloc(prev_row_id, (size_t)N * sizeof(int32_t));

+Added:         curr_row_id = (int32_t *)realloc(curr_row_id, (size_t)N * sizeof(int32_t));

+Added:     }

+Added:

+Added:     ht_clear();

+Added:     uint64_t total_facets = 0;

+Added:     uint64_t non_rects = 0;

+Added:     uint64_t f1_fails = 0;

+Added:     uint64_t class6_cnt = 0;

+Added:     uint64_t total_area = 0;

+Added:     f2_checked = f2_failures = f2_class_failures = f2_area_failures = 0;

+Added:

+Added:     int32_t active_cnt = 0; /* nodes [0 .. active_cnt-1] are roots from previous row */

+Added:

+Added:     for (uint32_t q = 0; q < N; q++) {

+Added:         const uint64_t *vr = g->v + (size_t)q * g->words;

+Added:         const uint64_t *hr = g->h + (size_t)q * g->words;

+Added:

+Added:         /* Create nodes for horizontal runs of current row q (faster than per-cell, still 100% exact UF

+Added:          * because v[p,q]==0 strictly connects (p-1,q) and (p,q) within row q!).

+Added:          * Let's actually create 1 node per horizontal segment separated by v[p,q]==1! */

+Added:         int32_t next_id = active_cnt;

+Added:         uint32_t p = 0;

+Added:         while (p < N) {

+Added:             uint32_t p0 = p;

+Added:             p++;

+Added:             /* Scan forward while p < N and v(p, q) == 0 */

+Added:             while (p < N && !get_bit(vr, p)) p++;

+Added:             int32_t id = next_id++;

+Added:             uf_nodes[id].parent = id;

+Added:             uf_nodes[id].xmin = p0;

+Added:             uf_nodes[id].xmax = p - 1;

+Added:             uf_nodes[id].ymin = q;

+Added:             uf_nodes[id].ymax = q;

+Added:             uf_nodes[id].area = (uint64_t)(p - p0);

+Added:             uf_nodes[id].new_id = -1;

+Added:             for (uint32_t x = p0; x < p; x++) curr_row_id[x] = id;

+Added:         }

+Added:

+Added:         /* Union with previous row q-1 wherever h(x, q) == 0 */

+Added:         if (q > 0) {

+Added:             for (uint32_t x = 0; x < N; x++) {

+Added:                 if (!get_bit(hr, x)) {

+Added:                     uf_union(prev_row_id[x], curr_row_id[x]);

+Added:                 }

+Added:             }

+Added:         }

+Added:

+Added:         /* Mark roots still active in row q and assign compact IDs for next iteration */

+Added:         int32_t new_active = 0;

+Added:         for (int32_t i = 0; i < next_id; i++) uf_nodes[i].new_id = -1;

+Added:         for (uint32_t x = 0; x < N; x++) {

+Added:             int32_t r = uf_find(curr_row_id[x]);

+Added:             if (uf_nodes[r].new_id == -1) {

+Added:                 uf_nodes[r].new_id = new_active++;

+Added:             }

+Added:             curr_row_id[x] = uf_nodes[r].new_id;

+Added:         }

+Added:

+Added:         /* Any root in [0 .. active_cnt-1] (or [0..next_id-1]) with new_id == -1 has FINISHED! */

+Added:         for (int32_t i = 0; i < active_cnt; i++) {

+Added:             if (uf_nodes[i].parent == i && uf_nodes[i].new_id == -1) {

+Added:                 uint32_t w = uf_nodes[i].xmax - uf_nodes[i].xmin + 1;

+Added:                 uint32_t h = uf_nodes[i].ymax - uf_nodes[i].ymin + 1;

+Added:                 uint64_t area = uf_nodes[i].area;

+Added:                 total_facets++;

+Added:                 total_area += area;

+Added:                 if (area != (uint64_t)w * (uint64_t)h) {

+Added:                     if (non_rects < 5)

+Added:                         fprintf(stderr, "NON-RECTANGLE at G_%d: bbox=[%u,%u]x[%u,%u] area=%llu\n",

+Added:                                 g->n, uf_nodes[i].xmin, uf_nodes[i].xmax, uf_nodes[i].ymin, uf_nodes[i].ymax,

+Added:                                 (unsigned long long)area);

+Added:                     non_rects++;

+Added:                 } else {

+Added:                     int cls = classify_F1(w, h, NULL);

+Added:                     if (cls == 0) {

+Added:                         if (f1_fails < 5)

+Added:                             fprintf(stderr, "F1 BREAK at G_%d: (%u,%u) size %ux%u\n",

+Added:                                     g->n, uf_nodes[i].xmin, uf_nodes[i].ymin, w, h);

+Added:                         f1_fails++;

+Added:                     }

+Added:                     if (cls == 6) class6_cnt++;

+Added:                     ht_add(w, h);

+Added:                     if (gn1 && w >= 3 && h >= 3) {

+Added:                         check_F2_for_facet(gn1, uf_nodes[i].xmin, uf_nodes[i].ymin, w, h);

+Added:                     }

+Added:                 }

+Added:             }

+Added:         }

+Added:

+Added:         /* Compact surviving roots into [0 .. new_active-1] */

+Added:         /* Note: copy into temp buffer or careful order? Since new_id can exceed i, use a temp array?

+Added:          * Actually new_id <= new_active <= N, and we have space at [next_id .. next_id + new_active)! */

+Added:         UFNode *tmp = uf_nodes + next_id;

+Added:         for (int32_t i = 0; i < next_id; i++) {

+Added:             if (uf_nodes[i].parent == i && uf_nodes[i].new_id != -1) {

+Added:                 int32_t nid = uf_nodes[i].new_id;

+Added:                 tmp[nid] = uf_nodes[i];

+Added:                 tmp[nid].parent = nid;

+Added:             }

+Added:         }

+Added:         memcpy(uf_nodes, tmp, (size_t)new_active * sizeof(UFNode));

+Added:         active_cnt = new_active;

+Added:         int32_t *swp = prev_row_id; prev_row_id = curr_row_id; curr_row_id = swp;

+Added:     }

+Added:

+Added:     /* Flush all remaining active roots at bottom edge q = N-1 */

+Added:     for (int32_t i = 0; i < active_cnt; i++) {

+Added:         uint32_t w = uf_nodes[i].xmax - uf_nodes[i].xmin + 1;

+Added:         uint32_t h = uf_nodes[i].ymax - uf_nodes[i].ymin + 1;

+Added:         uint64_t area = uf_nodes[i].area;

+Added:         total_facets++;

+Added:         total_area += area;

+Added:         if (area != (uint64_t)w * (uint64_t)h) {

+Added:             non_rects++;

+Added:         } else {

+Added:             int cls = classify_F1(w, h, NULL);

+Added:             if (cls == 0) {

+Added:                 if (f1_fails < 5)

+Added:                     fprintf(stderr, "F1 BREAK at G_%d: (%u,%u) size %ux%u\n",

+Added:                             g->n, uf_nodes[i].xmin, uf_nodes[i].ymin, w, h);

+Added:                 f1_fails++;

+Added:             }

+Added:             if (cls == 6) class6_cnt++;

+Added:             ht_add(w, h);

+Added:             if (gn1 && w >= 3 && h >= 3) {

+Added:                 check_F2_for_facet(gn1, uf_nodes[i].xmin, uf_nodes[i].ymin, w, h);

+Added:             }

+Added:         }

+Added:     }

+Added:

+Added:     int distinct_shapes = 0;

+Added:     for (int i = 0; i < HT_SIZE; i++) if (ht[i].used) distinct_shapes++;

+Added:

+Added:     printf("G_%-2d: facets=%12llu, area_ok=%d, non_rects=%llu, F1_fails=%llu, class6=%10llu, distinct_shapes=%d",

+Added:            g->n, (unsigned long long)total_facets, (total_area == (uint64_t)N * (uint64_t)N),

+Added:            (unsigned long long)non_rects, (unsigned long long)f1_fails,

+Added:            (unsigned long long)class6_cnt, distinct_shapes);

+Added:     if (gn1) {

+Added:         printf(" | F2(->G_%d): checked=%llu, fail=%llu, class_fail=%llu, area_fail=%llu",

+Added:                gn1->n, (unsigned long long)f2_checked, (unsigned long long)f2_failures,

+Added:                (unsigned long long)f2_class_failures, (unsigned long long)f2_area_failures);

+Added:     }

+Added:     printf("\n");

+Added:     fflush(stdout);

+Added: }

+Added:

+Added: int main(int argc, char **argv) {

+Added:     int max_n = 16;

+Added:     if (argc > 1) max_n = atoi(argv[1]);

+Added:     struct timespec t0, t1;

+Added:     clock_gettime(CLOCK_MONOTONIC, &t0);

+Added:

+Added:     Grid g_prev = grid_init_G0();

+Added:     for (int n = 0; n < max_n; n++) {

+Added:         Grid g_next = grid_double_direct(&g_prev);

+Added:         census_union_find(&g_prev, &g_next);

+Added:         grid_free(&g_prev);

+Added:         g_prev = g_next;

+Added:     }

+Added:     /* Final census on G_{max_n} without F2 (since G_{max_n+1} not built) */

+Added:     census_union_find(&g_prev, NULL);

+Added:     grid_free(&g_prev);

+Added:     free(uf_nodes); free(prev_row_id); free(curr_row_id);

+Added:

+Added:     clock_gettime(CLOCK_MONOTONIC, &t1);

+Added:     double dt = (t1.tv_sec - t0.tv_sec) + (t1.tv_nsec - t0.tv_nsec) * 1e-9;

+Added:     printf("Total elapsed: %.2f s\n", dt);

+Added:     return 0;

+Added: }

The 81-state recurrence shows zero defects across 407 consecutive values ($N=13\dots 419$), gives $a(30)=213\,148\,903$ for $G_{15}$ and $a(32)=820\,441\,299$ for $G_{16}$, and confirms the remark on height-2 facets. Compiling and running the direct ray-crossing drawing and 2-row streaming union-find census through $G_{16}$, including exhaustive F2 checks through $G_{15}\to G_{16}$.

Worked for 33 seconds

Ran gcc

Command Line Input:

```
$ gcc -O3 -Wall -Wextra ~/workspace/.scratch/bb88b36a-73f4-49c8-ae61-52fe838fe4c6/census_uf.c -o ~/workspace/.scratch/bb88b36a-73f4-49c8-ae61-52fe838fe4c6/census_uf && ~/workspace/.scratch/bb88b36a-73f4-49c8-ae61-52fe838fe4c6/census_uf 16
```

Command Line Output:

```
G_0 : facets=           1, area_ok=1, non_rects=0, F1_fails=0, class6=         0, distinct_shapes=1 | F2(->G_1): checked=0, fail=0, class_fail=0, area_fail=0
G_1 : facets=           3, area_ok=1, non_rects=0, F1_fails=0, class6=         0, distinct_shapes=2 | F2(->G_2): checked=0, fail=0, class_fail=0, area_fail=0
G_2 : facets=           9, area_ok=1, non_rects=0, F1_fails=0, class6=         0, distinct_shapes=4 | F2(->G_3): checked=0, fail=0, class_fail=0, area_fail=0
G_3 : facets=          27, area_ok=1, non_rects=0, F1_fails=0, class6=         0, distinct_shapes=9 | F2(->G_4): checked=0, fail=0, class_fail=0, area_fail=0
G_4 : facets=          91, area_ok=1, non_rects=0, F1_fails=0, class6=         0, distinct_shapes=15 | F2(->G_5): checked=3, fail=0, class_fail=0, area_fail=0
G_5 : facets=         325, area_ok=1, non_rects=0, F1_fails=0, class6=         1, distinct_shapes=28 | F2(->G_6): checked=9, fail=0, class_fail=0, area_fail=0
G_6 : facets=        1201, area_ok=1, non_rects=0, F1_fails=0, class6=         8, distinct_shapes=40 | F2(->G_7): checked=46, fail=0, class_fail=0, area_fail=0
G_7 : facets=        4527, area_ok=1, non_rects=0, F1_fails=0, class6=        40, distinct_shapes=52 | F2(->G_8): checked=164, fail=0, class_fail=0, area_fail=0
G_8 : facets=       17227, area_ok=1, non_rects=0, F1_fails=0, class6=       162, distinct_shapes=64 | F2(->G_9): checked=639, fail=0, class_fail=0, area_fail=0
G_9 : facets=       65929, area_ok=1, non_rects=0, F1_fails=0, class6=       645, distinct_shapes=76 | F2(->G_10): checked=2435, fail=0, class_fail=0, area_fail=0
G_10: facets=      252997, area_ok=1, non_rects=0, F1_fails=0, class6=      2490, distinct_shapes=88 | F2(->G_11): checked=9372, fail=0, class_fail=0, area_fail=0
G_11: facets=      972339, area_ok=1, non_rects=0, F1_fails=0, class6=      9632, distinct_shapes=100 | F2(->G_12): checked=36070, fail=0, class_fail=0, area_fail=0
G_12: facets=     3739775, area_ok=1, non_rects=0, F1_fails=0, class6=     37072, distinct_shapes=112 | F2(->G_13): checked=138789, fail=0, class_fail=0, area_fail=0
G_13: facets=    14389629, area_ok=1, non_rects=0, F1_fails=0, class6=    142793, distinct_shapes=124 | F2(->G_14): checked=534341, fail=0, class_fail=0, area_fail=0
G_14: facets=    55378713, area_ok=1, non_rects=0, F1_fails=0, class6=    549604, distinct_shapes=136 | F2(->G_15): checked=2056618, fail=0, class_fail=0, area_fail=0
G_15: facets=   213148903, area_ok=1, non_rects=0, F1_fails=0, class6=   2115744, distinct_shapes=148 | F2(->G_16): checked=7917088, fail=0, class_fail=0, area_fail=0
G_16: facets=   820441299, area_ok=1, non_rects=0, F1_fails=0, class6=   8144022, distinct_shapes=160
Total elapsed: 104.79 s
```

The direct ray-crossing drawing and 2-row streaming union-find census through $G_{16}$ (including exhaustive F2 checks on $G_{15}\to G_{16}$) is running in the background. Waiting for it to complete before inspecting the census counts and continuing the audit.

4:18AM, 12/31/26

gcc -O3 -Wall -Wextra ~/workspace/.scratch/bb88b36a-73f4-49c8-ae6... is complete · 1 minute 25 seconds

Worked for 2 minutes 16 seconds

The independent C streaming union-find census through $G_{16}$ (820,441,299 facets across $4.29 \times 10^9$ cells) found zero non-rectangles, zero F1 violations, exact agreement with the 81-state counts ($213\,148\,903$ facets and $2\,115\,744$ sixth-class facets in $G_{15}$; $8\,144\,022$ sixth-class facets in $G_{16}$), and zero F2 failures across all $7\,917\,088$ checked facets of $G_{15}\to G_{16}$. Running a final audit to verify F1 and F2 on the threshold-12 through threshold-20 closures, test $+2/+4/+6$ lengthening across all 260 closed types, trace multi-step shape divergence on counterexamples 2B and 2C, and search artificial valid facet arrays for any additional failure modes.

Ran Python script

Command Line Input:

```
$ python3 <<'PY'
import numpy as np
from collections import deque, defaultdict

def step_s(s, e, f):
    P, R, XP, YP, YR, XYP = s
    Te = R ^ XP ^ (e & P)
    R_c = Te
    P_c = P ^ YR ^ XYP ^ (e & YP) ^ (f & Te)
    P_c0 = P ^ YR ^ XYP ^ (f & (R ^ XP))
    XP_c = XYP ^ (f & XP) ^ (e & P_c0)
    P_ce0 = P ^ YR ^ XYP ^ (e & YP)
    YP_c = YR ^ XYP ^ (e & YP) ^ (f & P_ce0)
    YR_c = f & Te
    if e == 0 and f == 0: XYP_c = XYP
    elif e == 1 and f == 0: XYP_c = YR
    elif e == 0 and f == 1: XYP_c = 0
    else: XYP_c = P
    return (P_c, R_c, XP_c, YP_c, YR_c, XYP_c)

def enc_s(s): return s[0]|(s[1]<<1)|(s[2]<<2)|(s[3]<<3)|(s[4]<<4)|(s[5]<<5)
def dec_s(x): return (x&1,(x>>1)&1,(x>>2)&1,(x>>3)&1,(x>>4)&1,(x>>5)&1)
STEP_TBL = np.zeros((64, 2, 2), dtype=np.uint8)
for x in range(64):
    for e in (0, 1):
        for f in (0, 1):
            STEP_TBL[x, e, f] = enc_s(step_s(dec_s(x), e, f))

def find_max_period2_strips(seq):
    n = len(seq); strips = []; i = 0
    while i < n - 2:
        if seq[i] == seq[i+2]:
            j = i + 2
            while j < n and seq[j] == seq[j-2]: j += 1
            strips.append((i, j)); i = j - 1
        else: i += 1
    return strips

def shorten_axis(arr, axis, threshold=10):
    lines = [tuple(arr[i, :].tolist()) for i in range(arr.shape[0])] if axis == 0 else [tuple(arr[:, j].tolist()) for j in range(arr.shape[1])]
    strips = [st for st in find_max_period2_strips(lines) if (st[1]-st[0]) >= threshold]
    if not strips: return arr, False
    keep = [True]*len(lines)
    for (a, b) in strips:
        L = b - a
        target_L = (threshold-2) if ((L-(threshold-2))%2==0) else (threshold-1)
        for k in range(a+target_L, b): keep[k] = False
    idx = [i for i, v in enumerate(keep) if v]
    return (arr[idx, :] if axis==0 else arr[:, idx]), True

def subdivide_facet(arr):
    W, H = arr.shape
    fine = np.zeros((2*W, 2*H), dtype=np.uint8)
    for e in (0, 1):
        for f in (0, 1): fine[e::2, f::2] = STEP_TBL[arr, e, f]
    P_col = arr[:, 0] & 1
    v_cuts = [0] + [2*p+1 for p in range(W) if P_col[p]==1] + [2*W]
    ch = []
    for si in range(len(v_cuts)-1):
        x0, x1 = v_cuts[si], v_cuts[si+1]
        p_rep, e_rep = x0//2, x0%2
        h_cuts = [0]
        for q in range(H):
            c = int(arr[p_rep, q])
            if (((c>>1)&1) ^ ((c>>2)&1) ^ (e_rep & (c&1))) == 1: h_cuts.append(2*q+1)
        h_cuts.append(2*H)
        for sj in range(len(h_cuts)-1):
            y0, y1 = h_cuts[sj], h_cuts[sj+1]
            ch.append((x0, x1, y0, y1, fine[x0:x1, y0:y1]))
    return ch

def parse_power2_plus(val):
    for a in (1, 2):
        rem = val - a
        if rem > 0 and (rem & (rem - 1)) == 0: return (rem.bit_length()-1, a)
    return None

def is_valid_F1_type(t):
    _, (ws, hs), w_spec, h_spec, exp_info = t
    R = [1] + [2**(k-1)+1 for k in range(1, 25)]
    if w_spec[0] == 'exact' and h_spec[0] == 'exact':
        w, h = w_spec[1], h_spec[1]
        valid = set()
        for k in range(1, 20):
            valid.update([(R[k], R[k]), (R[k], R[k+1]), (R[k], 2*R[k]),
                          (R[k+1], 2*R[k]), (2*R[k], R[k+2]), (2*R[k], R[k+1])])
        for k in range(0, 20):
            valid.update([(1, R[k]), (1, 2*R[k]), (2, R[k]),
                          (R[k], 1), (2*R[k], 1), (R[k], 2)])
        valid.update([(2, 4), (4, 2)])
        return (w, h) in valid
    elif w_spec[0] == 'short' and h_spec[0] == 'short':
        return (w_spec[1], h_spec[1], exp_info[1]) in {(1,1,0),(1,1,-1),(1,2,-1),(1,2,0),(2,1,-1),(2,1,0)}
    elif w_spec[0] == 'short' and h_spec[0] == 'exact':
        if h_spec[1] == 1: return w_spec[1] in (1, 2)
        if h_spec[1] == 2: return w_spec[1] == 1
        return is_valid_F1_type((b'', (0,0), ('exact', 2**exp_info[1]+w_spec[1]), h_spec, None))
    else:
        if w_spec[1] == 1: return h_spec[1] in (1, 2)
        if w_spec[1] == 2: return h_spec[1] == 1
        return is_valid_F1_type((b'', (0,0), w_spec, ('exact', 2**exp_info[1]+h_spec[1]), None))

def run_closure_and_verify(threshold):
    init_arr = np.array([[enc_s((1,1,0,0,0,0))]], dtype=np.uint8)
    init_t = (init_arr.tobytes(), (1,1), ('exact',1), ('exact',1), None)
    seen = {init_t: 0}
    trans = {}
    q = deque([(init_t, 0)])
    while q:
        t, lvl = q.popleft()
        ab, (ws, hs), w_spec, h_spec, exp_info = t
        arr = np.frombuffer(ab, dtype=np.uint8).reshape((ws, hs))
        w_s = (w_spec[0]=='short'); h_s = (h_spec[0]=='short')
        w_strip = [st for st in find_max_period2_strips([tuple(arr[i,:].tolist()) for i in range(ws)]) if (st[1]-st[0])>=threshold-2][0] if w_s else None
        h_strip = [st for st in find_max_period2_strips([tuple(arr[:,j].tolist()) for j in range(hs)]) if (st[1]-st[0])>=threshold-2][0] if h_s else None
        clist = []
        for (x0,x1,y0,y1,carr) in subdivide_facet(arr):
            cw_sim, ch_sim = x1-x0, y1-y0
            cr_w = (w_s and x0<=2*w_strip[0] and x1>=2*w_strip[1])
            cr_h = (h_s and y0<=2*h_strip[0] and y1>=2*h_strip[1])
            c1, cwd = shorten_axis(carr, 0, threshold)
            c2, chd = shorten_axis(c1, 1, threshold)
            if cr_w:
                assert cwd
                a_c = 2*w_spec[1]-(2*ws-cw_sim); assert a_c in (1,2)
                cw_spec = ('short', a_c); cw_exp = 'i+1'
            elif cwd:
                p = parse_power2_plus(cw_sim); assert p is not None
                cw_spec = ('short', p[1]); cw_exp = ('const', p[0])
            else:
                cw_spec = ('exact', cw_sim); cw_exp = None
            if cr_h:
                assert chd
                b_c = 2*h_spec[1]-(2*hs-ch_sim); assert b_c in (1,2)
                ch_spec = ('short', b_c); ch_exp = 'j+1'
            elif chd:
                p = parse_power2_plus(ch_sim); assert p is not None
                ch_spec = ('short', p[1]); ch_exp = ('const', p[0])
            else:
                ch_spec = ('exact', ch_sim); ch_exp = None
            cws, chs = (cw_spec[0]=='short'), (ch_spec[0]=='short')
            cei = None
            if cws and chs:
                if cw_exp=='i+1' and ch_exp=='j+1': cei=('diff', exp_info[1])
                elif cw_exp=='i+1': assert exp_info[0]=='w_exp'; cei=('diff', exp_info[1]+1-ch_exp[1])
                elif ch_exp=='j+1': assert exp_info[0]=='h_exp'; cei=('diff', cw_exp[1]-(exp_info[1]+1))
                else: cei=('diff', cw_exp[1]-ch_exp[1])
            elif cws and not chs and ch_spec[1]>=3:
                assert cw_exp!='i+1' or (exp_info and exp_info[0]=='w_exp')
                cei=('w_exp', exp_info[1]+1 if cw_exp=='i+1' else cw_exp[1])
            elif not cws and chs and cw_spec[1]>=3:
                assert ch_exp!='j+1' or (exp_info and exp_info[0]=='h_exp')
                cei=('h_exp', exp_info[1]+1 if ch_exp=='j+1' else ch_exp[1])
            ct = (c2.tobytes(), c2.shape, cw_spec, ch_spec, cei)
            dw = (2*ws-cw_sim) if cr_w else None
            dh = (2*hs-ch_sim) if cr_h else None
            clist.append((ct, cw_sim, ch_sim, cr_w, cr_h, dw, dh))
            if ct not in seen:
                seen[ct] = lvl + 1
                q.append((ct, lvl + 1))
        trans[t] = clist
    f1_bad = sum(1 for t in seen if not is_valid_F1_type(t))
    f2_bad = 0
    both_ge3 = 0
    for t in seen:
        _, _, w_spec, h_spec, _ = t
        if (w_spec[0]=='short' or w_spec[1]>=3) and (h_spec[0]=='short' or h_spec[1]>=3):
            both_ge3 += 1
            big = 0
            for (ct, cw_sim, ch_sim, cr_w, cr_h, dw, dh) in trans[t]:
                ok_w = (cw_sim >= 2*w_spec[1]-2) if w_spec[0]=='exact' else (cr_w and dw <= 2)
                ok_h = (ch_sim >= 2*h_spec[1]-2) if h_spec[0]=='exact' else (cr_h and dh <= 2)
                if ok_w and ok_h: big += 1
            if big != 1: f2_bad += 1
    return seen, trans, f1_bad, f2_bad, both_ge3

print("=== ATTACK 3: CLOSURE + F1 + F2 ACROSS THRESHOLDS 10, 12, 14, 16, 18, 20 ===")
for thr in [10, 12, 14, 16, 18, 20]:
    seen, trans, f1_bad, f2_bad, both_ge3 = run_closure_and_verify(thr)
    max_s = max(max(t[1]) for t in seen)
    max_lvl = max(seen.values())
    print(f"thr={thr}: types={len(seen)}, max_lvl={max_lvl}, max_short_side={max_s}, both_ge3={both_ge3}, F1_bad={f1_bad}, F2_bad={f2_bad}")

# Test lengthening by +2, +4, +6 on ALL 260 closed types (thr=10)
seen10, trans10, _, _, _ = run_closure_and_verify(10)
lengthen_tested = 0
lengthen_mismatches = 0
for t in seen10:
    ab, (ws, hs), w_spec, h_spec, exp_info = t
    arr = np.frombuffer(ab, dtype=np.uint8).reshape((ws, hs))
    def child_short_sig(a_in):
        out = set()
        for (x0,x1,y0,y1,carr) in subdivide_facet(a_in):
            c1, cwd = shorten_axis(carr, 0, 10)
            c2, chd = shorten_axis(c1, 1, 10)
            out.add((c2.tobytes(), c2.shape, cwd, chd))
        return out
    base = child_short_sig(arr)
    for axis, spec in [(0, w_spec), (1, h_spec)]:
        if spec[0] != 'short': continue
        lines = [tuple(arr[i,:].tolist()) for i in range(ws)] if axis==0 else [tuple(arr[:,j].tolist()) for j in range(hs)]
        a, b = [st for st in find_max_period2_strips(lines) if (st[1]-st[0])>=8][0]
        for add in (2, 4, 6):
            idx = list(range(0, b)) + [b-2, b-1]*(add//2) + list(range(b, len(lines)))
            arr_ext = arr[idx, :] if axis==0 else arr[:, idx]
            lengthen_tested += 1
            if child_short_sig(arr_ext) != base:
                lengthen_mismatches += 1
print(f"\nAttack 2 on ALL shortened types in the 260-type closure (+2, +4, +6): tested={lengthen_tested}, mismatches={lengthen_mismatches}")

# Print the 8 one-sided shortened types with other side >= 3
print("\nExact 8 one-sided shortened types (with other side >= 3) at thr=10:")
for t, lvl in sorted(seen10.items(), key=lambda x: (str(x[0][2:]), x[1])):
    _, (ws, hs), w_spec, h_spec, exp_info = t
    if (w_spec[0]=='short' and h_spec[0]=='exact' and h_spec[1]>=3) or (h_spec[0]=='short' and w_spec[0]=='exact' and w_spec[1]>=3):
        true_w = f"2^{exp_info[1]}+{w_spec[1]}={2**exp_info[1]+w_spec[1]}" if w_spec[0]=='short' else str(w_spec[1])
        true_h = f"2^{exp_info[1]}+{h_spec[1]}={2**exp_info[1]+h_spec[1]}" if h_spec[0]=='short' else str(h_spec[1])
        print(f"  lvl={lvl}: short_arr={ws}x{hs}, true={true_w} x {true_h}, exp_info={exp_info}")

# Multi-step evolution of Counterexample 2C (17x17 vs 33x33) by direct drawing through 3 levels!
def draw_direct_doodle(v0, h0, steps=1):
    v = np.array(v0, dtype=np.uint8); h = np.array(h0, dtype=np.uint8)
    for _ in range(steps):
        W, H = v.shape
        vn = np.zeros((2*W, 2*H), dtype=np.uint8); hn = np.zeros((2*W, 2*H), dtype=np.uint8)
        vn[0::2, 0::2] = v; vn[0::2, 1::2] = v
        hn[0::2, 0::2] = h; hn[1::2, 0::2] = h
        P = np.cumsum(h, axis=1) & 1
        vn[1::2, 0::2] = P; vn[1::2, 1::2] = P
        hn[:, 1::2] = np.cumsum(vn[:, 0::2], axis=0) & 1
        v, h = vn, hn
    return v, h

def facets_in_box_shapes(v, h, bx0, bx1, by0, by1):
    shapes = set()
    for x in range(bx0, bx1):
        for y in range(by0, by1):
            if v[x, y] == 1 and h[x, y] == 1:
                w = 1
                while x+w < bx1 and v[x+w, y] == 0: w += 1
                hh = 1
                while y+hh < by1 and h[x, y+hh] == 0: hh += 1
                shapes.add((w, hh))
    return sorted(shapes)

def make_2C(W, H):
    v = np.zeros((W+3, H+3), dtype=np.uint8); h = np.zeros((W+3, H+3), dtype=np.uint8)
    v[0,:] = 1; h[:,0] = 1; v[2,:] = 1; v[2+W,:] = 1; h[:,2] = 1; h[:,2+H] = 1
    h[3:2+W, 1] = 1; v[3, 0:2] = 1
    return v, h

v1, h1 = make_2C(17, 17)
v2, h2 = make_2C(33, 33)
print("\nMulti-step direct-drawing shapes inside Counterexample 2C (17x17 vs 33x33):")
for step in (1, 2, 3):
    v1s, h1s = draw_direct_doodle(v1, h1, step)
    v2s, h2s = draw_direct_doodle(v2, h2, step)
    s = 1 << step
    sh1 = facets_in_box_shapes(v1s, h1s, 2*s, 19*s, 2*s, 19*s)
    sh2 = facets_in_box_shapes(v2s, h2s, 2*s, 35*s, 2*s, 35*s)
    print(f"  step +{step}: P1(17x17) shapes = {sh1}")
    print(f"  step +{step}: P2(33x33) shapes = {sh2}")

# Also test Counterexample 2B (17x2 vs 33x2) through 3 levels!
def make_2B(W, H):
    v = np.zeros((W+3, H+3), dtype=np.uint8); h = np.zeros((W+3, H+3), dtype=np.uint8)
    v[0,:] = 1; v[2,:] = 1; v[2+W,:] = 1
    h[:,0] = 1; h[:,2] = 1; h[:,2+H] = 1
    return v, h
v1b, h1b = make_2B(17, 2)
v2b, h2b = make_2B(33, 2)
print("\nMulti-step direct-drawing shapes inside Counterexample 2B (17x2 vs 33x2):")
for step in (1, 2, 3):
    v1s, h1s = draw_direct_doodle(v1b, h1b, step)
    v2s, h2s = draw_direct_doodle(v2b, h2b, step)
    s = 1 << step
    sh1 = facets_in_box_shapes(v1s, h1s, 2*s, 19*s, 2*s, 4*s)
    sh2 = facets_in_box_shapes(v2s, h2s, 2*s, 35*s, 2*s, 4*s)
    print(f"  step +{step}: P1(17x2) shapes = {sh1}")
    print(f"  step +{step}: P2(33x2) shapes = {sh2}")
PY
```

Command Line Output:

```
=== ATTACK 3: CLOSURE + F1 + F2 ACROSS THRESHOLDS 10, 12, 14, 16, 18, 20 ===
thr=10: types=260, max_lvl=10, max_short_side=10, both_ge3=68, F1_bad=0, F2_bad=0
thr=12: types=260, max_lvl=10, max_short_side=12, both_ge3=68, F1_bad=0, F2_bad=0
thr=14: types=260, max_lvl=10, max_short_side=14, both_ge3=68, F1_bad=0, F2_bad=0
thr=16: types=260, max_lvl=10, max_short_side=16, both_ge3=68, F1_bad=0, F2_bad=0
thr=18: types=298, max_lvl=11, max_short_side=18, both_ge3=84, F1_bad=0, F2_bad=0
thr=20: types=298, max_lvl=11, max_short_side=20, both_ge3=84, F1_bad=0, F2_bad=0

Attack 2 on ALL shortened types in the 260-type closure (+2, +4, +6): tested=186, mismatches=0

Exact 8 one-sided shortened types (with other side >= 3) at thr=10:
  lvl=7: short_arr=10x9, true=10 x 2^4+1=17, exp_info=('h_exp', 4)
  lvl=9: short_arr=10x9, true=10 x 2^4+1=17, exp_info=('h_exp', 4)
  lvl=7: short_arr=9x9, true=9 x 2^4+1=17, exp_info=('h_exp', 4)
  lvl=8: short_arr=9x9, true=9 x 2^4+1=17, exp_info=('h_exp', 4)
  lvl=8: short_arr=9x9, true=9 x 2^4+1=17, exp_info=('h_exp', 4)
  lvl=8: short_arr=9x9, true=9 x 2^4+1=17, exp_info=('h_exp', 4)
  lvl=7: short_arr=9x10, true=9 x 2^4+2=18, exp_info=('h_exp', 4)
  lvl=9: short_arr=9x10, true=9 x 2^4+2=18, exp_info=('h_exp', 4)

Multi-step direct-drawing shapes inside Counterexample 2C (17x17 vs 33x33):
  step +1: P1(17x17) shapes = [(1, 34), (2, 1), (2, 2), (2, 34), (3, 34)]
  step +1: P2(33x33) shapes = [(1, 66), (2, 1), (2, 2), (2, 66), (3, 66)]
  step +2: P1(17x17) shapes = [(1, 1), (1, 2), (1, 4), (1, 68), (2, 1), (2, 2), (2, 68), (4, 2), (4, 4), (5, 68)]
  step +2: P2(33x33) shapes = [(1, 1), (1, 2), (1, 4), (1, 132), (2, 1), (2, 2), (2, 132), (4, 2), (4, 4), (5, 132)]
  step +3: P1(17x17) shapes = [(1, 1), (1, 2), (1, 3), (1, 4), (1, 6), (1, 136), (2, 1), (2, 2), (2, 3), (2, 4), (2, 136), (3, 1), (3, 3), (3, 6), (4, 1), (9, 136)]
  step +3: P2(33x33) shapes = [(1, 1), (1, 2), (1, 3), (1, 4), (1, 6), (1, 264), (2, 1), (2, 2), (2, 3), (2, 4), (2, 264), (3, 1), (3, 3), (3, 6), (4, 1), (9, 264)]

Multi-step direct-drawing shapes inside Counterexample 2B (17x2 vs 33x2):
  step +1: P1(17x2) shapes = [(34, 4)]
  step +1: P2(33x2) shapes = [(66, 4)]
  step +2: P1(17x2) shapes = [(68, 8)]
  step +2: P2(33x2) shapes = [(132, 8)]
  step +3: P1(17x2) shapes = [(136, 16)]
  step +3: P2(33x2) shapes = [(264, 16)]
[stderr]
OpenBLAS WARNING - could not determine the L2 cache size on this system, assuming 256k
```

### Verdict

- F1 (Theorem 3, facet shapes & rectangularity for $b=m=2$, blank page): NOT BROKEN.

- Rectangularity of every facet: proved unconditionally by induction on $n$.

- Shape inventory: measured directly through $G_{16}$ ($820\,441\,299$ facets, $0$ violations); computer-exhaustively verified via repaired finite-state closure at thresholds $10, 12, 14, 16, 18, 20$ ($0$ violations), modulo the proof-text repairs listed below.

- F2 (Theorem 4, unique child of size $\ge (2w-2)\times(2h-2)$ for $w,h\ge 3$): NOT BROKEN.

- Measured directly through $G_{15}\to G_{16}$ ($7\,917\,088$ checked facets in $G_{15}$, $0$ violations); computer-exhaustively verified on all $68$ types with $w,h\ge 3$ (thresholds $10$–$16$) and all $84$ such types (thresholds $18$–$20$).

- Written proof of Theorem 3 in conant_facets.tex (lines 70–72): BROKEN AS WRITTEN (REPAIRABLE).

- The parenthetical claim on line 70 ("If only one side was shortened and the other is $1$ or $2$, the new facets have length at most $4$ in that direction, so no exponent is needed") is false (Counterexample 2B).

- The general well-definedness claim on line 72 ("The types of the new facets depend only on the type of $F$, provided one more thing holds...") is false even for valid frame-$1$ doodles that satisfy every stated check of lines 70–72 (period $\le 2$ in parent and every crossing child, max shortened side $\le 10$ in parent and every child, $2a-\delta\in\{1,2\}$) (Counterexamples 2B and 2C).

- All three omitted closure invariants hold with $0$ exceptions on the $260$ types reachable from $G_0$, so adding them explicitly to the computer check closes the proof.

### Attack 1 & Attack 4: Direct-Drawing Streaming Union-Find Census and F2 Check

Method: Independently written bit-packed C program generating $G_0\to\dots\to G_{16}$ directly from the literal ray-crossing definition (vertical XOR sweep top-to-bottom, horizontal XOR sweep left-to-right; no running-sum formulas and no $81$-state machine), followed by a 2-row streaming Union-Find on drawn segments $(v,h)$ that does not assume rectangularity (verifying $\text{area} = w\cdot h$ on every component). For every $G_n\to G_{n+1}$ ($n\le 15$), every facet with $w,h\ge 3$ was checked exhaustively in $G_{n+1}$ for child area sum $=4wh$, count of children $\ge (2w-2)\times(2h-2)$ equal to $1$, and Theorem 4 class progression.

(Measured; independent of the type closure.)

CopyExpand

| Level | Total facets | Non-rect | F1 fails | Class 6 ($2R_k\times R_{k+1}$) | Distinct shapes | F2 checked ($\to G_{n+1}$) | F2 / class / area fails |

| $G_0$ | 1 | 0 | 0 | 0 | 1 | 0 | 0 / 0 / 0 |

| $G_1$ | 3 | 0 | 0 | 0 | 2 | 0 | 0 / 0 / 0 |

| $G_2$ | 9 | 0 | 0 | 0 | 4 | 0 | 0 / 0 / 0 |

| $G_3$ | 27 | 0 | 0 | 0 | 9 | 0 | 0 / 0 / 0 |

| $G_4$ | 91 | 0 | 0 | 0 | 15 | 3 | 0 / 0 / 0 |

| $G_5$ | 325 | 0 | 0 | 1 | 28 | 9 | 0 / 0 / 0 |

| $G_6$ | 1,201 | 0 | 0 | 8 | 40 | 46 | 0 / 0 / 0 |

| $G_7$ | 4,527 | 0 | 0 | 40 | 52 | 164 | 0 / 0 / 0 |

| $G_8$ | 17,227 | 0 | 0 | 162 | 64 | 639 | 0 / 0 / 0 |

| $G_9$ | 65,929 | 0 | 0 | 645 | 76 | 2,435 | 0 / 0 / 0 |

| $G_{10}$ | 252,997 | 0 | 0 | 2,490 | 88 | 9,372 | 0 / 0 / 0 |

| $G_{11}$ | 972,339 | 0 | 0 | 9,632 | 100 | 36,070 | 0 / 0 / 0 |

| $G_{12}$ | 3,739,775 | 0 | 0 | 37,072 | 112 | 138,789 | 0 / 0 / 0 |

| $G_{13}$ | 14,389,629 | 0 | 0 | 142,793 | 124 | 534,341 | 0 / 0 / 0 |

| $G_{14}$ | 55,378,713 | 0 | 0 | 549,604 | 136 | 2,056,618 | 0 / 0 / 0 |

| $G_{15}$ | 213,148,903 | 0 | 0 | 2,115,744 | 148 | 7,917,088 | 0 / 0 / 0 |

| $G_{16}$ | 820,441,299 | 0 | 0 | 8,144,022 | 160 | Not run | Not run |

- Every facet count $G_0\dots G_{16}$ matches $a(2n)$ from the $81$-state matrix exactly.

- In $G_{15}$, total facets ($213\,148\,903$) and Class 6 facets ($2\,115\,744$) match line 61 of conant_facets.tex.

- In $G_5$ ($4\times 3$ at $(2,25)$) and $G_6$ ($6\times 5$ at $(5,51)$), coordinates match line 61 (note: in top-left orientation with rays from $p=0,q=0$, cell indices $(p,q)$ coincide numerically with McIlroy's lower-left indices).

### Attack 2: Explicit Counterexamples to the Repaired Type-Transition Lemma

All counterexamples below use $b=m=2$, frame colour $1$ on $v(0,\cdot)$ and $h(\cdot,0)$, and are verified by direct ray-crossing drawing (no running-sum recurrence used to evolve the doodle).

#### Counterexample 2B — Refutes line 70 parenthetical (thin-shortened parent $\to$ one-sided shortened child with other side $\ge 3$)

- Doodle 1 on $20\times 5$ grid: $v(0,q)=v(2,q)=v(19,q)=1$ for all $q$; $h(p,0)=h(p,2)=h(p,4)=1$ for all $p$; all other sides $0$. Target facet $F_1 = [2,19)\times[2,4)$ (width $17 = 2^4+1$, height $2$; all-zero 6-tuple tallies, period $1$).

- Doodle 2 on $36\times 5$ grid: $v(0,q)=v(2,q)=v(35,q)=1$ for all $q$; $h(p,0)=h(p,2)=h(p,4)=1$ for all $p$; all other sides $0$. Target facet $F_2 = [2,35)\times[2,4)$ (width $33 = 2^5+1$, height $2$; all-zero 6-tuple tallies, period $1$).

- Same repaired type under conant_facets.tex line 70: shortened array $9\times 2$ (all zeros), width form $2^i+1$ (shortened), height exact $2$, no exponent stored because $h=2<3$.

- Direct-drawing check (level $+1$): No new lines enter $2F_1$ or $2F_2$.

- $F_1$ produces unique child $[4,38)\times[4,8)$ of size $34\times 4$: shortened array $8\times 4$ ($\le 10$), width $2^5+2$ ($2a-\delta=2$), height $4\ge 3 \implies$ repaired type records `w_exp = 5`.

- $F_2$ produces unique child $[4,70)\times[4,8)$ of size $66\times 4$: shortened array $8\times 4$ ($\le 10$), width $2^6+2$ ($2a-\delta=2$), height $4\ge 3 \implies$ repaired type records `w_exp = 6`.

- Why this breaks line 70: Line 70 claims "If only one side was shortened and the other is $1$ or $2$, the new facets have length at most $4$ in that direction, so no exponent is needed." Length $3$ or $4$ is $\ge 3$, which by the preceding sentence does require the exponent whenever the shortened strip is crossed.

#### Counterexample 2C — Refutes line 72 well-definedness (both-shortened parent $\to$ one-sided shortened child with other side $\ge 3$)

- Doodle 1 on $20\times 20$ grid: $v(0,\cdot)=v(2,\cdot)=v(19,\cdot)=1$, $h(\cdot,0)=h(\cdot,2)=h(\cdot,19)=1$, $h(p,1)=1$ for $3\le p\le 18$, $v(3,0)=v(3,1)=1$, all other sides $0$. Target facet $F_1 = [2,19)\times[2,19)$ ($17\times 17$, $i=j=4$, $i-j=0$).

- Doodle 2 on $36\times 36$ grid: $v(0,\cdot)=v(2,\cdot)=v(35,\cdot)=1$, $h(\cdot,0)=h(\cdot,2)=h(\cdot,35)=1$, $h(p,1)=1$ for $3\le p\le 34$, $v(3,0)=v(3,1)=1$, all other sides $0$. Target facet $F_2 = [2,35)\times[2,35)$ ($33\times 33$, $i=j=5$, $i-j=0$).

- Same repaired type under line 70: shortened array $9\times 9$, width $2^i+1$, height $2^j+1$, exponent difference $i-j=0$.

- All stated checks of lines 70–72 hold: Period $\le 2$ in parents and in every crossing child; max shortened side is $9$ in both parents and $8\le 10$ in every child; $2b-\delta = 2\in\{1,2\}$.

- Direct-drawing check (level $+1$): Inside $2F_1 = [4,38)\times[4,38)$ vs. $2F_2 = [4,70)\times[4,70)$:

- $F_1$ produces shapes $\{(1,34),(2,1),(2,2),(2,34),(3,34)\}$; the left boundary slab $[4,7)\times[4,38)$ has size $3\times 34$ (shortened $3\times 8$, `h_exp = 5`).

- $F_2$ produces shapes $\{(1,66),(2,1),(2,2),(2,66),(3,66)\}$; the left boundary slab $[4,7)\times[4,70)$ has size $3\times 66$ (shortened $3\times 8$, `h_exp = 6`).

- Multi-step divergence by direct drawing: At level $+3$, $F_1$ contains a $9\times 136$ facet while $F_2$ contains a $9\times 264$ facet (diverging aspect ratios / exponent differences, not merely metadata).

#### Counterexample 2A — Doodle realization of period-4 doubled strip

- Doodles 1 & 2 on $(W+3)\times 3$ grids ($W=17$ and $W=33$): $v(0,\cdot)=v(2,\cdot)=v(W+2,\cdot)=1$, $h(\cdot,0)=h(\cdot,1)=h(\cdot,2)=1$, all other sides $0$. Target facets $[2,2+W)\times[1,2)$ have $P=0, YP=1$ throughout, identical repaired type (`9x1`, `2^i+1`, exact `1`, no exponent).

- Direct-drawing check (level $+1$): Unique children are $34\times 2$ and $66\times 2$, whose columns have minimal period $4$ and therefore do not shorten at all (exact types `34x2` vs. `66x2`). This confirms the period-4 obstruction noted on line 72 and shows it occurs on frame-$1$ doodles, not only abstract tally arrays.

#### Lengthening tests on real facets and closed types (no break on blank-page orbit)

- Real facets of $G_{10}$ ($338$ distinct exact tally arrays, total area verified $= 1\,048\,576$): lengthening every strip of length $\ge 8$ along columns or rows by $+2, +4, +6$ lines yielded $648$ tests, $0$ mismatches in the set of shortened child arrays.

- All shortened types in the $260$-type closure (threshold $10$): lengthening every shortened strip by $+2, +4, +6$ lines yielded $186$ tests, $0$ mismatches.

### Attack 3: Independent Type Closure Across Shortening Thresholds

Recomputed from scratch from $G_0$, with strict runtime assertions enforcing every well-definedness condition (unique strip, commutativity of column/row shortening, crossing $\implies$ period-$2$ shortening, $2a-\delta\in\{1,2\}$, newly shortened side of form $2^i+1$ or $2^i+2$, and all exponent requirements).

(Computer-exhaustive on the reachable type graph from $G_0$.)

CopyExpand

| Threshold (shorten $\ge T$ to $T-2$ or $T-1$) | Total types | Last new level | Max shortened side | Types with $w,h\ge 3$ | One-sided short ($w$ or $h\ge 3$) | F1 violations | F2 violations |

| $T = 10$ (note's rule) | 260 | 10 | 10 | 68 | 8 | 0 | 0 |

| $T = 12$ | 260 | 10 | 12 | 68 | 8 | 0 | 0 |

| $T = 14$ | 260 | 10 | 14 | 68 | 8 | 0 | 0 |

| $T = 16$ | 260 | 10 | 16 | 68 | 8 | 0 | 0 |

| $T = 18$ | 298 | 11 | 18 | 84 | 8 | 0 | 0 |

| $T = 20$ | 298 | 11 | 20 | 84 | 8 | 0 | 0 |

- Thresholds $10, 12, 14, 16$ produce the same $260$-type graph because the smallest side length that gets shortened is $17$ ($2^4+1$) and $18$ ($2^4+2$); at $T=18, 20$, lengths $17$ and $18$ remain unshortened until $33, 34$, closing cleanly at $298$ types (level $11$) with identical shapes and $0$ F1/F2 violations.

- Confirming line 90: running $T=10$ without recording the exponent on one-sided shortened types ($w$ or $h\ge 3$) fails with ill-defined transitions on the exact $8$ types listed on line 90: two of $10\times 17$, four of $9\times 17$, and two of $9\times 18$ (all with `h_exp = 4`).

### Line-by-Line Audit of conant_facets.tex

- Lines 24–28 (6-tuple dynamics): Verified. Exact equivalence of $(v,h,P,R,XP,YP,YR,XYP)$ between direct ray-crossing drawing and the 6-tuple child map holds cell-by-cell on $G_0\dots G_8$, and the child formulas follow algebraically from the mod-$2$ cancellation of paired terms. (The note omits the explicit transition formulas for $s'$ and cites companion draft `[one]`, which was not attached and was not checked.)

- Lines 32–45 (Section 2, Theorem 1):

- $81$ reachable $(v,h,s)$ states ($35$ distinct $6$-tuples $s$): computer-exhaustively verified.

- Corner-cell bijection ($a(2n)$ and $a(2n+1)$): correct, but relies on facets being rectangles, which is not proved until line 66 (minor forward reference).

- Recurrence defect argument (line 42): correct. For each fixed parity of $N$, $d(2n)$ and $d(2n+1)$ each satisfy the degree-$81$ monic characteristic polynomial of $M$, so vanishing on $81$ consecutive values per parity ($162$ consecutive $N$ from $N=13$) forces $d\equiv 0$ even if $\det(M)=0$. Checked $N=13\dots 419$ ($407$ values): $0$ defects.

- Line 42 (agreement with Sigrist's table for $N\le 42$) and line 48 (state-for-state identity with the Lean $81$-state table in `uploads/proof-a328078.lean`): not verified (taken from conant_facets.tex; not part of the facet-shape claims).

- Line 64 (Single-facet isolation): Proved. Since $s'$ and interior cuts depend only on $s$ inside $F$ and old walls remain drawn, $2F$ evolves independently of the exterior.

- Line 66 (New lines in a facet & rectangularity): Proved. No interior horizontal/vertical in $F$ forces $P=P(p)$ and $R=R(q)$. Across any interior boundary inside a slab between consecutive drawn verticals, either $P=0$ (so $T_1=R+XP+P=R+XP=T_0$) or $v=0$ (so $R(p+1,q)=R(p,q)$ and $XP(p+1,q)=XP(p,q)+P(p,q)$, giving $T_0(p+1,q)=T_1(p,q)$). Hence $T_e$ is constant along each row of a slab, and all child facets are rectangles.

- Line 68 (Strips): Proved for valid facet tally arrays (implicitly using the running-sum identities $XP(p+2)-XP(p)=P(p)+P(p+1)$, $YR(q+2)-YR(q)=R(q)+R(q+1)$, and $XYP(p,q+2)-XYP(p,q)=XP(p,q)+XP(p,q+1)$). Note: if a strip has length $L\ge 3$ and period $\le 2$, lengthening it by $+2$ preserves both boundary half-cells and the set of adjacent pairs $\{(A,B),(B,A)\}$.

- Line 70 (Commutativity of column/row shortening): Proved. Retaining $\ge 2$ lines of each shortened period-$2$ strip ensures every deleted column equals a retained column, so row-equality relations are preserved.

- Lines 70–72 (Well-definedness of child types) — FOUR GAPS IN THE WRITTEN PROOF:

- Gap A (False statement, line 70): The parenthetical for one-sided shortened facets with other side $1$ or $2$ is refuted by Counterexample 2B. Required computer check: no reachable `(short, <=2)` or `(<=2, short)` type produces a `(short, >=3)` or `(>=3, short)` child. (Verified: $0$ occurrences in the $260$ types.)

- Gap B (Omitted check, line 72): Both-shortened types omit individual exponents $(i,j)$, refuted as a general rule by Counterexample 2C. Required computer check: no reachable `(short, short)` type produces a `(short, >=3)` or `(>=3, short)` child. (Verified: every one-sided shortened child of a both-shortened type in the $260$ types has exact other side $1$.)

- Gap C (Omitted check, line 72): When an unshortened parent side first produces a shortened child side, the computer must check that its exact length has the form $2^i+1$ or $2^i+2$ (line 72 states this check only for already-shortened parents). (Verified: only $17=2^4+1$ and $18=2^4+2$ occur.)

- Gap D (Incomplete / loose bound, line 72): Two maximal period-$2$ runs overlap in at most $1$ line, so shortening two runs would leave length $\ge 8+8-1 = 15 > 10$. Thus the bound $\le 10$ proves both uniqueness of the parent's shortened strip $S$ and that at most one run $T$ was shortened in a crossing child $F'$. With $r\le 4$ fine lines outside $2S$ and $|2S|\ge 16$, at least $16+r-10=6+r$ lines are removed from $T$, so $|T|\ge 8+6+r=14+r$ and $|T\cap 2S|\ge 14$ (which is $>6$; note that merely citing $|T|\ge 10$ would only give $\ge 6$, not $>6$). Since $4$ consecutive lines of a period-$4$ sequence having period $2$ forces period $2$ on all of $2S$, maximality of $T$ then gives $2S\subseteq T$, so lengthening $S$ by $+2k$ lengthens $T$ by $+4k$ and leaves the shortened child array unchanged. This maximality step ($2S\subseteq T$) is omitted in line 72.

- Lines 77–86 (Theorem 4 & remark on $w\ge 3, h=2$): Computer-exhaustively verified on all $68$ types with $w,h\ge 3$ (and on all $13$ types with $w\ge 3, h=2$, none of which has a child larger in both directions). Note that the proof of Theorem 4 inherits any dependence on Theorem 3's closure invariants (Gaps A–D).

### Epistemic Accounting & Weakest Remaining Step

- Proved mathematically: Running-sum child equations for $b=m=2$; rectangularity of all facets; slab invariance; strip-lengthening invariance for $L\ge 3$; commutativity of column/row shortening; uniqueness of maximal period-$2$ strip and $2S\subseteq T$ under the $\le 10$ bound; reduction of Theorem 1 to $81$ values per parity.

- Computer-exhaustively verified (by our own independent code): $81$-state machine and Barker's recurrence ($N=13\dots 419$); repaired type closure at $T\in\{10,12,14,16\}$ ($260$ types, $68$ with $w,h\ge 3$) and $T\in\{18,20\}$ ($298$ types, $84$ with $w,h\ge 3$), including Gaps A–C, F1, F2, and the line 85 remark.

- Measured directly (no running-sum recurrence, no rectangularity assumption): Direct ray-crossing drawing + streaming Union-Find through $G_{16}$ ($820\,441\,299$ facets) for F1 and rectangularity, and through $G_{15}\to G_{16}$ ($7\,917\,088$ checked facets in $G_{15}$) for F2; direct-drawing verification of Counterexamples 2A, 2B, 2C; lengthening tests on $G_{10}$ ($648$ tests) and the $260$ types ($186$ tests).

- From source (conant_facets.tex), not independently verified: Claims about McIlroy's Program 1 and list omissions (line 61), Sigrist's OEIS table (line 42), companion draft `[one]` (lines 28, 85), and state-for-state equality with the external Lean $81$-state table (line 48).

- Weakest unverified step: The finite-state closure itself (Theorems 3 and 4) rests on unformalized Python verification (both the author's unseen verify_facets.py and our independent Python implementation) rather than a kernel-checked formal proof (e.g. in Lean). In addition, conant_facets.tex does not yet state Gaps A–D explicitly as checked invariants of the finite computation.

4:22AM, 12/31/26

