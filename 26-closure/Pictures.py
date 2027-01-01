"""Exhaustive check of the pen automaton against the literal picture recursion."""
import numpy as np
from Direct import make
_,mods,seed,ops=make()
v=h=np.ones((1,1),dtype=np.uint8)
state=seed.reshape(1,1,-1)
rows=np.eye(len(mods),dtype=np.uint8)[:1]
for _ in range(3):
    rows=np.concatenate([rows@A%4 for A in ops])
for depth in range(1,13):
    n=len(h)
    a=np.empty((2*n,n),dtype=np.uint8)
    a[0::2]=v
    a[1::2]=np.cumsum(h,axis=1,dtype=np.uint8)%4
    v=np.repeat(a,2,axis=1)
    next_h=np.empty_like(v)
    next_h[:,0::2]=np.repeat(h,2,axis=0)
    next_h[:,1::2]=np.cumsum(a,axis=0,dtype=np.uint8)%4
    h=next_h
    P=np.cumsum(h,axis=1,dtype=np.uint8)%4
    if depth<=9:
        nxt=np.empty((2*n,2*n,len(mods)),dtype=np.uint8)
        for i,A in enumerate(ops):nxt[i//2::2,i%2::2,:]=state@A.T%mods
        state=nxt
        assert np.array_equal(P,state[:,:,0])
    else:
        # Use all suffixes, including all 64 depth-three probes.
        d=depth-9
        for j in range(4**d):
            row=np.eye(len(mods),dtype=np.uint8)[0]
            x=y=0
            for u in range(d):
                z=(j>>(2*u))%4
                x+=(z//2)<<u
                y+=(z%2)<<u
                row=row@ops[z]%4
            if d==3:assert np.array_equal(rows[j],row)
            assert np.array_equal(P[x::2**d,y::2**d],state@row%4)
    print('depth',depth,'matched',P.size,'cells')
print('matched through depth 12',sum(4**i for i in range(1,13)))
