"""Independent right-product replay for all frame words through 14 half-steps.
The group operations are signed quaternion units and square symmetries.
Only the linear matrices under test come from verify_groups.py.
"""
import sys
sys.dont_write_bytecode = True
from verify_groups import B, M

if not __debug__:
    raise RuntimeError("This checker requires assertions.")


def quaternion(x, y):
    """Signed codes 1,i,j,k have absolute values 1,2,3,4."""
    a, b = abs(x), abs(y)
    sign = 1 if x*y > 0 else -1
    if a == 1 or b == 1:
        return sign*a*b
    if a == b:
        return -sign
    return sign*(9-a-b)*(1 if (a,b) in ((2,3),(3,4),(4,2)) else -1)


def dihedral(x, y):
    """(a,b) acts on square vertices by k -> a + (-1)^b k mod 4."""
    a, b = x
    c, d = y
    return ((a + (-1)**b*c) % 4, b ^ d)


def group(mult, identity, h, v, center):
    # The code for h^a v^b z^c is a + 2b + 4c.
    reps = [mult(mult(h if k&1 else identity, v if k&2 else identity),
                 center if k&4 else identity) for k in range(8)]
    assert len(set(reps)) == 8
    return [[reps.index(mult(a,b)) for b in reps] for a in reps]


def lin(A, x):
    return sum(1 << i for i, row in enumerate(A) if (row & x).bit_count() & 1)


def product_rows(mat, table):
    result = []
    for row in mat:
        accum = 0
        products = []
        for x in row:
            accum = table[accum][x]
            products.append(accum)
        result.append(products)
    return result


def strict(mat):
    result = []
    for row in mat:
        accum = 0
        out = []
        for x in row:
            out.append(accum)
            accum ^= x
        result.append(out)
    return result


def transpose(mat):
    return [list(r) for r in zip(*mat)]


def down(mat):
    return transpose(strict(transpose(mat)))


def pack(table, tally):
    # The central carry is recovered by physical multiplication in the group.
    return sum(((table[a & 3][b & 3] >> 2) << (6*i+j))
               for i,a in enumerate(tally) for j,b in enumerate(tally))


def direct(h, v, table):
    P = transpose(product_rows(transpose(h), table))
    R = product_rows(v, table)
    moments = [P, R, strict(P), down(P), down(R), down(strict(P))]
    carriers = [[pack(table, t) for t in zip(*row)] for row in zip(*moments)]
    C = [carriers, strict(carriers), down(carriers), down(strict(carriers))]
    def state(row, col):
        a = [z[row][col] for z in moments]
        lo, hi, middle = (sum(((x>>k)&1)<<i for i,x in enumerate(a)) for k in range(3))
        central = middle | sum(g[row][col] << (6+36*i) for i,g in enumerate(C))
        return lo, hi, central
    return P, [[state(i,j) for j in range(len(h[0]))] for i in range(len(h))]


def check(name, table, initial, depth):
    h, v = [[1]], [[2]]
    predicted = [[(1, 2, initial)]]
    total = 0
    for t in range(depth + 1):
        P, observed = direct(h, v, table)
        assert predicted == observed, (name, t)
        total += len(h)*len(h[0])
        if t == depth:
            break
        def advance(u, digit):
            i,j,c = u
            return lin(B[digit],i),lin(B[digit],j),lin(M[digit],c)
        # Interleave old vertical and new P edges, duplicate old horizontals,
        # then exchange axes and edge roles. No matrix drives these edges.
        v_new = [[z for pair in zip(old, new) for z in pair] for old,new in zip(v,P)]
        h_new = [[z for a in row for z in (a,a)] for row in h]
        h, v = transpose(v_new), transpose(h_new)
        predicted = transpose([[advance(u,e) for u in row for e in (0,1)] for row in predicted])
    assert total == 2**(depth+1)-1
    print(name, total, 'addresses matched on all 162 entries through half-step', depth, flush=True)


def physical():
    q = group(quaternion,1,2,3,-1)
    s, r, z, identity = (0,1), (1,0), (2,0), (0,0)
    sr = group(dihedral,identity,s,r,z)
    rs = group(dihedral,identity,r,s,z)
    # Carrier positions (0,0),(1,0),(1,1) have bit indices 6,12,13.
    check('Q8 h=i v=j', q, (1<<6)|(1<<12)|(1<<13), 14)
    check('D4 h=s v=r', sr, (1<<12)|(1<<13), 14)
    check('D4 h=r v=s', rs, (1<<6)|(1<<12), 14)


if __name__ == '__main__':
    physical()

# This second exact calculation works on the 150-bit lift directly, without
# quotienting the diagonal subspace. Solve a Poisson equation for each mean.
from fractions import Fraction

RESET='00010011010111000000010011010111'
QROOT=(1<<6)|(1<<12)|(1<<13)


def ins(basis, value):
    while value:
        bit=value & -value
        if bit not in basis:
            basis[bit]=value
            return True
        value ^= basis[bit]
    return False


def multiply(v, A):
    acc=0
    while v:
        i=v.bit_length()-1
        acc ^= A[i]
        v ^= 1<<i
    return acc


def close(seed, maps, adjoint=False):
    base={}
    frontier=list(seed)
    for v in frontier:
        if ins(base,v):
            frontier.extend(multiply(v,m) if adjoint else lin(m,v) for m in maps)
    return list(base.values())


def reset(v, maps):
    for d in RESET:
        v=lin(maps[int(d)],v)
    return v


def poisson(edges, values):
    # 2*h_i - h_left - h_right + 2*mean = 2*value_i, h_0 fixed to zero.
    n=len(edges)
    eq=[]
    use=[set() for _ in range(n)]
    for i,(a,b) in enumerate(edges):
        terms={n:Fraction(2),n+1:Fraction(2*values[i])}
        for variable,d in ((i,2),(a,-1),(b,-1)):
            if variable:
                terms[variable]=terms.get(variable,Fraction(0))+d
        row={j:c for j,c in terms.items() if c}
        for j in row:
            if j<n:use[j].add(i)
        eq.append(row)
    remaining=set(range(1,n))
    stack=[]
    while remaining:
        i=min(remaining,key=lambda j:len(use[j])*len(eq[j]))
        remaining.remove(i)
        row=eq[i]
        pivot=row.pop(i)
        short={j:v/pivot for j,v in row.items()}
        stack.append((i,short))
        for j in short:
            if j<n:use[j].discard(i)
        for k in use[i]-{i}:
            t=eq[k];q=t.pop(i)
            for j,v in short.items():
                w=t.get(j,0)-q*v
                if w:
                    t[j]=w
                    if j<n:use[j].add(k)
                else:
                    t.pop(j,None)
                    if j<n:use[j].discard(k)
    mean=eq[0].get(n+1,Fraction(0))/eq[0][n]
    x=[Fraction(0)]*n+[mean,Fraction(-1)]
    for i,row in reversed(stack):
        x[i]=-sum(v*x[k] for k,v in row.items())
    assert x[0]==0
    for i,(a,b) in enumerate(edges):
        assert 2*x[i]-x[a]-x[b]+2*mean == 2*values[i]
    return mean


def no_return(observables,v):
    todo=[v]
    seen=set()
    for u in todo:
        key=lin(observables,u)
        assert key
        if key not in seen:
            seen.add(key)
            todo.extend(lin(m,u) for m in M)
    return len(seen)


def mean_from_lift(reachable_rows, character):
    # Two raw row functionals are interchangeable iff they agree on the
    # entire forward-invariant span of the initial vector.
    todo=[character]
    index={lin(reachable_rows,character):0}
    edges=[];values=[]
    for c in todo:
        nbr=[]
        values.append(1-2*((c & QROOT).bit_count()%2))
        for m in M:
            a=multiply(c,m)
            key=lin(reachable_rows,a)
            if key not in index:
                index[key]=len(todo);todo.append(a)
            nbr.append(index[key])
        edges.append(nbr)
    return len(edges),poisson(edges,values)


def independent_area():
    assert all(reset(1<<j,B)==0 for j in range(6))
    # Joint span for all three group frames. Verify equality directly.
    diagonal=close([1<<6,1<<13],M)
    V=close([QROOT,1<<6,1<<13],M)
    O=close([1],M,adjoint=True)
    assert len(O)==67
    for v in diagonal:
        assert lin(O,reset(v,M))==0
    post=[reset(v,M) for v in V]
    b={};images=[]
    for v in post:
        if ins(b,lin(O,v)):images.append(v)
    assert len(images)==3
    print('Nonzero reset image orbit sizes:',[no_return(O,multiply(i,images)) for i in range(1,8)])
    b={};characters=[]
    for a in O:
        if ins(b,lin(post,a)):
            for digit in reversed(RESET):
                a=multiply(a,M[int(digit)])
            characters.append(a)
    assert len(characters)==3
    means=[]
    for i in range(1,8):
        size,mu=mean_from_lift(V,multiply(i,characters))
        means.append(mu)
        print('Poisson check',i,'states',size,'mean',mu,flush=True)
    result=(1+sum(means))/8
    print('Independent exact common area',result)
    assert result==Fraction(69586331268731788381513466415969427427903,
                            880075062527324828342307837540551259130800)


if __name__ == '__main__':
    independent_area()

