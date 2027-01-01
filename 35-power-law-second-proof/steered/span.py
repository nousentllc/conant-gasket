import numpy as np,pickle
A,x,D,N,M=pickle.load(open('/tmp/labs/op12.pkl','rb')); res,core,rim=pickle.load(open('/tmp/labs/ker.pkl','rb')); idx={d:i for i,d in enumerate(D)}
ci=[idx[d] for d in core+rim]
U=np.load('/tmp/labs/U.npy').astype(np.int64); print(U.shape)
def span4(V):   # Howell-like basis over Z/4
    odd=[];  rows=[v for v in V]
    V=np.unique(V%4,axis=0); B=[]
    for c in range(V.shape[1]):
        o=np.flatnonzero(V[:,c]&1)
        if len(o):
            p=V[o[0]].copy(); p=p*(p[c])%4     # make entry 1
            V=(V-np.outer(V[:,c],p))%4; B.append((c,1,p)); V=np.unique(V,axis=0)
            continue
        o=np.flatnonzero(V[:,c]==2)
        if len(o):
            p=V[o[0]].copy(); V=(V-np.outer(V[:,c]//2,p))%4; V=np.concatenate([V,[2*p%4]]); B.append((c,2,p)); V=np.unique(V,axis=0)
    return B
g=np.random.default_rng(1)
B=span4(U[g.choice(len(U),20000,replace=False)]); 
def red(V,B):
    V=V.copy()%4
    for c,k,p in B: V=(V-np.outer(V[:,c]//k if k==2 else V[:,c],p))%4
    return V
print('all in span:',not red(U,B).any(),'generators odd',sum(k==1 for _,k,_ in B),'even-pivot',sum(k==2 for _,k,_ in B),'size 2^',sum(2 if k==1 else 1 for _,k,_ in B))
G=np.array([p for _,_,p in B])
# F2 rank of odd part
def rk(M):
    M=M.copy()%2;r=0
    for c in range(M.shape[1]):
        p=np.flatnonzero(M[r:,c])
        if len(p)==0: continue
        M[[r,r+p[0]]]=M[[r+p[0],r]];h=np.flatnonzero(M[:,c]);h=h[h!=r];M[h]^=M[r];r+=1
        if r==len(M):break
    return r,M[:r]
print('rank mod 2',rk(G)[0])
R=rk(G)[1]; print('coordinates used mod 2:',[ (core+rim)[c] for c in range(R.shape[1]) if R[:,c].any()])
# dual relations mod 2 on the 4x4 square
# intersection with danger kernel: solve for coefficient vectors y in (Z/4)^g with A_d(G^T y)=0 mod 4, look for G^T y odd
def kernel(B):
    act=[(B[:,j].copy()%4,np.eye(B.shape[1],dtype=np.int64)[:,j]) for j in range(B.shape[1])]
    for r in range(B.shape[0]):
        odd=[i for i,(b,u) in enumerate(act) if b[r]&1]; piv=odd[0] if odd else next((i for i,(b,u) in enumerate(act) if b[r]==2),None)
        if piv is None: continue
        pb,pu=act.pop(piv); new=[]
        for b,u in act:
            f=(b[r]*pb[r])%4 if pb[r]&1 else b[r]//2; new.append(((b-f*pb)%4,(u-f*pu)%4))
        act=new
        if not pb[r]&1: act.append((2*pb%4,2*pu%4))
    return np.array([u for b,u in act if u.any()])
for k in range(4):
    Ad=A[k][np.ix_(ci[:25],ci)]%4; C=(Ad@G.T)%4; K=kernel(C); W=(K@G)%4; r,b=rk(W); print('digit',k,'odd danger vectors left in the span: dimension',r)
    im=(Ad@G.T)%4
    # does T map span into span (core coords; rim needs full) 
    print('   T maps span mod 2 into span mod 2:', rk(np.concatenate([R[:,:25],((A[k][np.ix_(ci[:25],ci)]@R.T)%2).T]))[0]==rk(R[:,:25])[0])
print('-----')
Cv=np.unique(U[:,:25]%2,axis=0); S={tuple(r) for r in Cv}
allk=[]
for k in range(4):
    Ad=A[k][np.ix_(ci[:25],ci)]%4; K=kernel((Ad@G.T)%4); W=(K@G)%4; r,b=rk(W[:,:25]); 
    cl=[tuple(b[0]),tuple(b[1]),tuple((b[0]+b[1])%2)]
    for c in cl:
        hit=(U[:,:25]%2==np.array(c)).all(1)
        im=(U[hit]@Ad.T)%4
        print(k,'class',[core[i] for i in range(25) if c[i]],'visited',c in S,'states',hit.sum(),'images zero',int((~im.any(1)).sum()),'distinct images',len(np.unique(im,axis=0)))
        allk.append(c)
print('distinct danger classes over the four digits',len(set(allk)))
# saturation of cores mod 2
h=len(U)//2; print('cores mod 2',len(Cv),'from a random half',len(np.unique(U[g.permutation(len(U))[:h],:25]%2,axis=0)))
