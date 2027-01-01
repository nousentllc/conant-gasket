"""Step A: on S<=1, which residues mod 4 of the scaled state can rise by 2 or more?"""
import sys,io,contextlib,re
import numpy as np
from itertools import product
src=open('/home/claude/conant-gasket-public/33-power-law/experiments/jumps.py').read()
src=src.split("# Preserve exactly")[0]
sys.argv=['x','12']; exec(src)     # A[d] scaled operator mod 2^12, D index list, x = start, N
import pickle; pickle.dump((A,x,D,N,M),open('/tmp/labs/op12.pkl','wb'))
idx={d:i for i,d in enumerate(D)}
core=[d for d in D if max(d)<=4]; rim=[d for d in D if max(d)==5]
ci=[idx[d] for d in core]; ri=[idx[d] for d in rim]; print('N',N,len(core),len(rim))
# sanity of drift: outputs with max>=5 vanish mod 4 on the module, inputs max>=6 are 0 mod 4
d3=lambda p:max(0,max(p)-3)
allow=np.array([1<<max(0,d3(p)-1) for p in D])   # coefficient divisible by this
for k in range(4):
    B=(A[k]*allow[None,:])%4
    out=[i for i,p in enumerate(D) if max(p)>=5]; assert not B[out].any(), 'outer outputs'
    far=[i for i,p in enumerate(D) if max(p)>=6]; assert not B[:,far].any()
# kernel over Z/4 of 25 x 36 maps: count solutions by Smith-like elimination over Z/4
def kernel(B):
    """generators of {u in (Z/4)^n: B u=0 mod 4} by column reduction"""
    B=B.copy()%4; n=B.shape[1]; U=np.eye(n,dtype=np.int64); gens=[]; cols=list(range(n)); 
    act=[(B[:,j].copy(),U[:,j].copy()) for j in range(n)]
    for r in range(B.shape[0]):
        odd=[i for i,(b,u) in enumerate(act) if b[r]&1]
        piv=odd[0] if odd else next((i for i,(b,u) in enumerate(act) if b[r]==2),None)
        if piv is None: continue
        pb,pu=act.pop(piv); inv=pb[r] if pb[r]&1 else 1
        new=[]
        for b,u in act:
            f=(b[r]*inv)%4 if pb[r]&1 else (b[r]//2)
            new.append(((b-f*pb)%4,(u-f*pu)%4))
        act=new
        if not pb[r]&1: act.append(((2*pb)%4,(2*pu)%4))
    assert all(not b.any() for b,u in act); return np.array([u for b,u in act if u.any()])
def rk2(M):
    M=M.copy()%2; r=0
    for c in range(M.shape[1]):
        p=next((i for i in range(r,len(M)) if M[i,c]),None)
        if p is None: continue
        M[[r,p]]=M[[p,r]]
        for i in range(len(M)):
            if i!=r and M[i,c]: M[i]^=M[r]
        r+=1
    return r,M[:r]
res={}
for k in range(4):
    B=np.concatenate([A[k][np.ix_(ci,ci)],2*A[k][np.ix_(ci,ri)]],1)%4
    # rim variable is a bit: treat as Z/4 var times 2 -> ok
    K=kernel(B); r,bas=rk2(K[:,:25])
    res[k]=bas; print('digit',k,'kernel generators',len(K),'dimension of odd part (core mod 2)',r)
pickle.dump((res,core,rim),open('/tmp/labs/ker.pkl','wb'))
