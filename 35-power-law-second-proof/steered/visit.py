import sys,numpy as np,pickle
src=open('/home/claude/conant-gasket-public/33-power-law/experiments/jumps.py').read().split("# Preserve exactly")[0]
sys.argv=['x','24']; exec(src); bits=24
idx={d:i for i,d in enumerate(D)}; res,core,rim=pickle.load(open('/tmp/labs/ker.pkl','rb'))
ci=[idx[d] for d in core]; ri=[idx[d] for d in rim]
print('N',N,len(D),flush=True)
g=np.random.default_rng(7)
def val(X):
    Y=X|M; low=Y&-Y; return np.log2(low.min(1)).astype(int)
dd=np.array([max(0,max(p)-3) for p in D])
def pot(X,v):
    u=np.log2((X|M)&-(X|M)).astype(int); u[X==0]=99; return np.maximum(0,(dd[None,:]-(u-v[:,None])).max(1))
Xs=np.repeat(x[None,:],40000,0); seen=[]; seenS={}; digs=[]
maxjump=0; W=[0,0,2,1,1,3,0,2]
pool=Xs; v=val(pool); rises={}
# breadth: random walk restarting from cells that just rose
for t in range(400):
    d=g.integers(0,4,len(pool)); Y=np.empty_like(pool)
    for k in range(4):
        I=np.flatnonzero(d==k)
        if len(I): Y[I]=(pool[I]@A[k].T)%M
    w=val(Y); jump=w-v; ok=w<=bits-3
    maxjump=max(maxjump,int(jump[ok].max()))
    for a in np.unique(w[ok&(jump>0)]): rises[int(a)]=rises.get(int(a),0)+int((ok&(jump>0)&(w==a)).sum())
    S=pot(Y[ok],w[ok]); 
    for a,b in zip(*np.unique(S,return_counts=True)): seenS[int(a)]=seenS.get(int(a),0)+int(b)
    nz=(Y[ok]>>w[ok][:,None])%4; seen.append(np.unique(nz[:,ci+ri],axis=0))
    # keep half the population freshly risen
    r=np.flatnonzero(ok&(jump>0)); keep=np.flatnonzero(ok)
    n=40000; a=g.choice(keep,n//2); b=g.choice(r,n//2) if len(r) else g.choice(keep,n//2)
    sel=np.concatenate([a,b]); pool=Y[sel]; v=w[sel]
    if t%50==49: pool=np.concatenate([pool[:30000],np.repeat(x[None,:],10000,0)]); v=val(pool); U=np.unique(np.concatenate(seen),axis=0); seen=[U]; print(t,len(U),'maxjump',maxjump,'S',seenS,flush=True)
U=np.unique(np.concatenate(seen),axis=0); np.save('/tmp/labs/U.npy',U)
print('rises',rises); C=U[:,:25]%2
def rref(M):
    M=M.copy().astype(np.int64)%2;r=0
    for c in range(M.shape[1]):
        p=np.flatnonzero(M[r:,c])
        if len(p)==0: continue
        M[[r,r+p[0]]]=M[[r+p[0],r]]; h=np.flatnonzero(M[:,c]); h=h[h!=r]; M[h]^=M[r]; r+=1
        if r==len(M):break
    return M[:r]
Cu=np.unique(C,axis=0); print('distinct cores mod 2',len(Cu),'linear rank',len(rref(Cu)),'of 25')
for k in range(4):
    K=res[k]; # test membership of cores in odd kernel space
    R=rref(K); piv=[int(np.flatnonzero(r)[0]) for r in R]
    Z=C.copy()
    for r,p in zip(R,piv): Z[Z[:,p]==1]^=R[r] if False else r.astype(Z.dtype)
    hit=(Z==0).all(1)&C.any(1)
    print('digit',k,'visited states mod 4 whose core mod 2 is dangerous:',hit.sum(),'distinct cores',len(np.unique(C[hit],axis=0)),'of',2**len(R)-1)
    core4=A[k][np.ix_(ci,ci+ri)]%4; out=(U[hit]@core4.T)%4
    print('    images mod 4 nonzero:',int(out.any(1).sum()),'; distinct images',len(np.unique(out,axis=0)),'rank of image/2',len(rref(np.unique(out//2,axis=0))) if len(out) else 0)
