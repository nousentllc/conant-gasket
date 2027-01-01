"""Second method, with Uriel's own target set and membership test: can a dangerous state W follow (rise by g, then flat h)?
Generators of the states after a rise: (lattice T_g diag(2^p) Z^n  meet  2Z^n)/2, by integer column elimination modulo 2."""
import sys, io, contextlib
with contextlib.redirect_stdout(io.StringIO()):
    from incoming import *
n=len(D); cap=[np.minimum(p,8)]
def after_rise(g):
    G=(A[g]*(1<<np.minimum(p,12))[None,:]).T.astype(np.int64)%M   # rows = generators
    G=G.copy(); free=list(range(n)); even=[]
    used=set()
    for j in range(n):
        t=next((i for i in range(n) if i not in used and G[i,j]%2),None)
        if t is None: continue
        used.add(t)
        for i in range(n):
            if i!=t and G[i,j]%2: G[i]=(G[i]-G[t])%M
    for i in range(n): even.append((2*G[i]%M) if i in used else G[i])
    E=np.array(even); assert (E%2==0).all(); return E//2
R_=[after_rise(g) for g in range(4)]
for d in range(4):
    T=A[d][np.ix_(I,I)]
    z=np.array([int(D[i]==(0,1) or (d>=2 and D[i]==(1,1))) for i in I])
    W=(H+z)[(((H+z)@T.T)%4==0).all(1)]; assert len(W)==16
    out={}
    for g in range(4):
        out[f'{g}+']=int(image(R_[g][:,I]%4,4)(W).sum())
        for h in range(4):
            X=(R_[g]@A[h].T)%M
            k=int(image(X[:,I]%4,4)(W).sum())
            if k: out[f'{g}+{h}']=k
    print('final digit',d,out)
