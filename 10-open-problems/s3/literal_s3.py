"""Independent check of ordered S3 rays by literal permutation composition.
No affine representation or packaged group routines. Python 3.10+.
"""
from itertools import permutations
if not __debug__:
    raise RuntimeError("Use Python with assertions enabled.")

perms = list(permutations(range(3)))
ID = perms.index((0,1,2))
CYCLE = perms.index((1,2,0))
SWAP01 = perms.index((1,0,2))
SWAP12 = perms.index((0,2,1))
mult = [[perms.index(tuple(a[b[k]] for k in range(3))) for b in perms] for a in perms]


def half_step(h, v):
    """Vertical ray from top with right multiplication. Transpose for next pass."""
    products=[]
    refined=[]
    state=bytearray(len(h[0]))
    for old_h,old_v in zip(h,v):
        for i,b in enumerate(old_h):
            state[i]=mult[state[i]][b]
        products.append(bytes(state))
        row=bytearray(2*len(state))
        row[::2],row[1::2]=old_v,state
        refined.append(bytes(row))
    next_h=list(map(bytes,zip(*refined)))
    next_v=[col for col in map(bytes,zip(*h)) for _ in range(2)]
    return next_h,next_v,products


def test(top,left,expected):
    h=[bytes([top])]
    v=[bytes([left])]
    candidates={}
    for k in range(24):
        h,v,products=half_step(h,v)
        if k<16:
            continue
        if k%2:
            products=list(map(bytes,zip(*products)))
        for d in (8,9,10):
            if k<2*d:
                continue
            if k==2*d:
                candidates[d]=[(i,j) for j,row in enumerate(products) for i,t in enumerate(row) if t==ID]
                continue
            width=1<<((k+1)//2-d)
            height=1<<(k//2-d)
            candidates[d]=[(i,j) for i,j in candidates[d] if all(
                  products[q][i*width:(i+1)*width]==bytes(width)
                  for q in range(j*height,(j+1)*height))]
    counts=[len(candidates[d]) for d in (8,9,10)]
    assert counts==expected, (counts,expected)
    print('h,v (images)',perms[top],perms[left],'L9..11 counts',counts,
          'first L11 cells',candidates[10][:5],flush=True)


if __name__=='__main__':
    test(CYCLE,SWAP01,[0,0,372])
    test(SWAP01,CYCLE,[0,0,451])
    test(SWAP01,SWAP12,[0,0,375])


def sign_obstruction(top,left):
    """Find a genuine sign bubble where the untwisted formula misses a line."""
    def parity(g):
        a=perms[g]
        return sum(a[i]>a[j] for i in range(3) for j in range(i+1,3))%2
    # Each permutation translates 0 to its affine translation coordinate.
    a=lambda g:perms[g][0]
    h=[bytes([top])]
    v=[bytes([left])]
    for depth in range(9):
        h1,v1,P=half_step(h,v)
        hnew,vnew,Q=half_step(h1,v1)
        m=len(v)
        for j in range(m):
            R=ID
            XP=0
            YR=[ID]*j
            for i in range(m):
                R=mult[R][v[j][i]]
                for k in range(j):
                    YR[k]=mult[YR[k]][v[k][i]]
                if P[j][i]==R==ID and XP==0 and Q[2*i][j]!=ID:
                    bits=(sum(parity(g) for g in P[j][:i]),
                          sum(parity(P[k][i]) for k in range(j)),
                          sum(parity(g) for g in YR),
                          sum(parity(g) for k in range(j) for g in P[k][:i]))
                    if all(x%2==0 for x in bits):
                        assert parity(Q[2*i][j])==0
                        print('Sign obstruction:',perms[top],perms[left],
                              'depth',depth,'cell',(i,j),'actual T0',perms[Q[2*i][j]],flush=True)
                        return
                XP=(XP+a(P[j][i]))%3
        h,v=hnew,vnew
    raise AssertionError('No obstruction through depth 8')

if __name__=='__main__':
    sign_obstruction(CYCLE,SWAP01)
    sign_obstruction(SWAP01,CYCLE)
    sign_obstruction(SWAP01,SWAP12)
