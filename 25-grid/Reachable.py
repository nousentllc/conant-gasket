"""Binary states reached from the Conant blank. Breadth first closure and exact sample tests."""
import runpy
from collections import deque
from itertools import combinations, product
import numpy as np
if not __debug__: raise RuntimeError("Enable assertions")
api=runpy.run_path('R11-grid.py')
N=5
ops=[api['branch'](e,f,N) for e,f in product([0,1],repeat=2)]
# Support i <= 3, j <= 1 is invariant by the explicit columns of J, K and U.
keep=[N*i+j for i,j in product(range(4),range(2))]
for op in ops:
    assert not op[np.ix_([k for k in range(N*N) if k not in keep], keep)].any()
    assert not (op[:,keep] > 1).any()
x=np.zeros((N,N),dtype=np.uint8)
x[:4,0]=1
seen={x.tobytes():()}
q=deque([x.flatten()])
while q:
    s=q.popleft()
    for i,b in enumerate(ops):
        r=b@s%2
        if r.tobytes() not in seen:
            seen[r.tobytes()]=seen[s.tobytes()]+(i,)
            q.append(r)
S=np.array([np.frombuffer(k,dtype=np.uint8) for k in seen])
assert (S[:,2*N:2*N+2]==S[:,3*N:3*N+2]).all()
assert not S[:,[k for k in range(N*N) if k not in keep]].any()
rank=api['rank2'](S)
size=len(S)
print('states, span rank, last BFS layer',size,rank,max(map(len,seen.values())))
print('zero reached by',*[format(i,'02b') for i in seen[bytes(N*N)]])
assert size==35 and rank==6
for n in range(1,5):
    M=api['matrix'](n)
    D=S.reshape((-1,N,N))[:,:n+1,:n+1].reshape((size,-1))
    O=(M@D.T)%2
    full=O.reshape((-1,size))
    print('n, distinguishable states, image rank',n,len(np.unique(full.T,axis=0)),api['rank2'](full))
    if n==1:continue
    W=range(2**n)
    C=lambda i:format(i,'0%db'%n)
    for a,b in [(2,3),(3,2),(3,3)]:
        pair=None
        for i,j in product(combinations(W,a),combinations(W,b)):
            A=O[np.ix_(i,j)].reshape(-1,size)
            if api['rank2'](A)==rank:
                assert len(np.unique(A.T,axis=0))==size
                pair=(' '.join(map(C,i)),' '.join(map(C,j)))
                break
        print('dimensions',a,b,'first full pair',pair)
    if n==2:
        piv=[]
        for k in range(len(full)):
            if api['rank2'](full[piv+[k]])>len(piv):piv.append(k)
        assert len(piv)==rank
        print('six paired probes',[(C(k//4),C(k%4)) for k in piv])
