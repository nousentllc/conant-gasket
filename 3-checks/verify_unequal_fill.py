"""Unequal cuts continued, and growth rates with four colours.  Needs numpy, scipy, sympy.  Run: python3 verify_unequal_fill.py   (under a minute)

1. For a prime number l of colours: if both cuts are 0 or 1 modulo l and not both 1, some fixed address is a bubble in every cell of every doodle.
2. Cuts (2,3) and (3,2) with four colours: exact share of the page covered by bubbles.
3. For b = 2 and b = 4, four colours give the same dimension as two.
"""
import itertools, numpy as np
from collections import defaultdict, deque
from fractions import Fraction as Fr
from verify_classification import transfer
import scipy.sparse as ss, scipy.sparse.linalg as sl
from scipy.sparse.csgraph import connected_components
memo={}
def tr(b,i,s,e):
    if (b,i,s,e) not in memo: memo[b,i,s,e]=transfer(b,i,s,e)
    return memo[b,i,s,e]
def row(b1,b2,g,e,f,m):
    t,i,j=g; B,C=b1-1,b2-1; out=defaultdict(int)
    T={0:[(1,0,0,0,0,0),(C,0,0,1,0,1),(B*C,0,0,0,1,1),(C,1,0,0,0,1),(1,0,1,1,0,0),(B,0,1,0,1,0),(1,1,1,0,0,0)],1:[(1,0,0,1,0,0),(B,0,0,0,1,0),(1,1,0,0,0,0)]}[t]
    for co,sx,sy,t2,dx,dy in T:
        for i2,x in enumerate(tr(b1,i,sx,e)):
            for j2,w in enumerate(tr(b2,j,sy,f)):
                c=co*x*w
                if c%m: out[t2,i2+dx,j2+dy]+=c
    return {k:v%m for k,v in out.items() if v%m}
def v2(c):
    k=0
    while c%2==0: c//=2; k+=1
    return k
def closed(b1,b2,m,lim=60):
    if m!=4:
        need={(0,0,0):1,(1,0,0):1}
        if (b1-1)%m: need[0,1,0]=1
    else:
        need={(0,0,0):2,(1,0,0):2}
        if (b1-1)%4: need[0,1,0]=2-v2((b1-1)%4)
    digs=list(itertools.product(range(b1),range(b2))); todo=list(need); 
    while todo:
        g=todo.pop(); 
        for d in digs:
            for h,c in row(b1,b2,g,*d,m).items():
                k=need[g]-(v2(c) if m==4 else 0)
                if k>need.get(h,0): need[h]=k; todo.append(h)
        if len(need)>lim: return None
    G=sorted(need,key=lambda g:([(0,0,0),(1,0,0),(0,1,0)].index(g) if g in [(0,0,0),(1,0,0),(0,1,0)] else 3,g)); at={g:n for n,g in enumerate(G)}; Ms={}
    for d in digs:
        M=np.zeros((len(G),)*2,int)
        for g in G:
            for h,c in row(b1,b2,g,*d,m).items():
                if h in at: M[at[g],at[h]]=c
        Ms[d]=M
    closed.mod=np.array([2**need[g] if m==4 else m for g in G]); return G,Ms
def killword(Ms,m,maxl=12):
    n=len(next(iter(Ms.values()))); I=np.eye(n,dtype=int); seen={I.tobytes()}; q=deque([(I,())])
    while q:
        X,w=q.popleft()
        if not X.any(): return w
        if len(w)>=maxl or len(seen)>300000: continue
        for d,M in Ms.items():
            Y=M@X%m
            if Y.tobytes() not in seen: seen.add(Y.tobytes()); q.append((Y,w+(d,)))
    return None
def blank(G): 
    s=np.zeros(len(G),int); s[0]=s[1]=1; return s
def share(b1,b2,m,s0=(1,1)):
    G,Ms=closed(b1,b2,m); s=np.zeros(len(G),int); s[0],s[1]=s0; L=[s]; ix={tuple(s):0}; ch=[]
    i=0
    while i<len(L):
        r=[]
        for M in Ms.values():
            t=M@L[i]%closed.mod; k=tuple(t)
            if k not in ix: ix[k]=len(L); L.append(t)
            r.append(ix[k])
        ch.append(r); i+=1
    X=np.array(L); C=np.array(ch); xp=X[:,G.index((0,1,0))] if (0,1,0) in G else 0; ok=(X[:,0]==0)&((X[:,1]+(b1-1)*xp)%m==0)
    while True:
        k=ok&ok[C].all(1)
        if (k==ok).all(): break
        ok=k
    can=ok.copy()
    while True:
        k=can|can[C].any(1)
        if (k==can).all(): break
        can=k
    lab=np.where(ok,1,np.where(~can,0,2))
    while True:
        _,new=np.unique(np.concatenate([lab[:,None],np.sort(lab[C],1)],1),axis=0,return_inverse=True); new=new.ravel()
        if new.max()==lab.max(): break
        lab=new
    # exact solve mod primes + rational reconstruction via fractions
    _,first=np.unique(lab,return_index=True); K=C[first]; kid=lab[K]; n=len(first); typ=np.where(ok[first],1,np.where(~can[first],0,2)); tr_=[i for i in range(n) if typ[i]==2]; pos={c:i for i,c in enumerate(tr_)}; d=K.shape[1]
    # sparse fraction elimination
    rows=[]
    for c in tr_:
        r=defaultdict(Fr); r[pos[c]]+=d; b=Fr(0)
        for k in kid[c]:
            if typ[k]==1: b+=1
            elif typ[k]==2: r[pos[k]]-=1
        rows.append((dict((k,v) for k,v in r.items() if v),b))
    import sympy
    from sympy.polys.matrices import DomainMatrix
    from sympy import QQ
    A=DomainMatrix([[QQ(rows[i][0].get(j,Fr(0)).numerator,rows[i][0].get(j,Fr(0)).denominator) for j in range(len(tr_))] for i in range(len(tr_))],(len(tr_),)*2,QQ); bb=DomainMatrix([[QQ(r[1].numerator)] for r in rows],(len(tr_),1),QQ)
    x=A.lu_solve(bb); v=x.to_Matrix()[pos[lab[0]],0] if typ[lab[0]]==2 else typ[lab[0]]
    return G,len(L),len(tr_),int(ok.sum()),v
def core(b,m):
    G,Ms=closed(b,b,m); mod=closed.mod if m==4 else np.array([m]*len(G)); s=np.zeros(len(G),int); s[0]=s[1]=1; L=[s]; ix={tuple(s):0}; ch=[]; i=0
    while i<len(L):
        r=[]
        for M in Ms.values():
            t=M@L[i]%mod; k=tuple(t)
            if k not in ix: ix[k]=len(L); L.append(t)
            r.append(ix[k])
        ch.append(r); i+=1
    X=np.array(L); C=np.array(ch); xp=X[:,G.index((0,1,0))] if (0,1,0) in G else 0; ok=(X[:,0]%m==0)&((X[:,1]+(b-1)*xp)%m==0)
    while True:
        k=ok&ok[C].all(1)
        if (k==ok).all(): break
        ok=k
    idx=np.nonzero(~ok)[0]; pos=-np.ones(len(X),int); pos[idx]=range(len(idx)); r=[];c=[]
    for a,i in enumerate(idx):
        for j in C[i]:
            if pos[j]>=0: r.append(a); c.append(pos[j])
    A=ss.csr_matrix((np.ones(len(r)),(r,c)),shape=(len(idx),)*2); k,l=connected_components(A,directed=True,connection='strong'); out=[]
    for q in range(k):
        I=np.nonzero(l==q)[0]; B=A[I][:,I]
        if B.nnz==0: continue
        rho=max(abs(np.linalg.eigvals(B.toarray()))) if len(I)<1500 else abs(sl.eigs(B,k=1)[0][0]); out.append((round(float(rho),9),len(I)))
    v=np.ones(len(idx)); rat={}
    for n in range(1,1001):
        w=A@v; g=w.sum()/v.sum(); v=w/w.sum()
        if n in (300,500,1000): rat[n]=round(float(g),6)
    return len(X),len(idx),sorted(out,reverse=True)[:4],rat

if __name__ == "__main__":
    # 1. a prime number l of colours, b1 parts across, b2 down, both 0 or 1 mod l, not both 1: one address is blank for ever in every doodle
    def product_(Ms, w, l):
        X = np.eye(len(next(iter(Ms.values()))), dtype=int)
        for d in w: X = Ms[d] @ X % l
        return X
    n = 0
    for l in (2, 3, 5, 7):
        for b1, b2 in itertools.product(range(2, 16), repeat=2):
            if b1 * (b1 - 1) % l or b2 * (b2 - 1) % l or (b1 % l, b2 % l) == (1, 1): continue
            G, Ms = closed(b1, b2, l); two = lambda b: l == 2 and b % 4 == 2
            if b1 % l == b2 % l == 0:
                w = ((0,1), (2,1), (0,0)) if l > 2 else {(1,1): ((0,0),(0,1),(0,0),(1,1),(0,1),(0,1),(1,1)), (1,0): ((0,0),(0,0),(0,1),(1,0),(0,0)), (0,1): ((0,0),(0,0),(1,1),(0,0),(0,0)), (0,0): ((0,0),(1,1),(0,0))}[two(b1), two(b2)]; size = 6
            elif b1 % l == 0: w = ((0,0),(1,1),(0,0),(1,1),(0,0)) if two(b1) else ((1,1), (1,l-1), (0,0)); size = 3
            else: w = ((0,0),(0,1),(1,0),(0,1),(1,0),(0,0)) if two(b2) else ((0,1), (1,1), (l-1,0)); size = 4
            assert len(G) == size and not product_(Ms, w, l).any(), (l, b1, b2); n += 1
    print("1  prime number of colours, both cuts 0 or 1 mod l, not both 1:", n, "cases (l <= 7, cuts <= 15): the stated address kills every state")
    # 2. four colours
    for a, want in (((2, 3), "133393/1158626"), ((3, 2), "150893/1158626")):
        G, states, transient, nb, v = share(*a, 4); print("2  cuts", a, "with 4 colours, blank page:", states, "states,", transient, "unsettled classes; bubbles cover exactly", v, "=", round(float(v), 10)); assert str(v) == want
    # 3. growth rates with 4 colours equal those with 2
    for b in (2, 4):
        two_, four = core(b, 2), core(b, 4); print("3  b =", b, "| growth rates of the crossed classes, (rate, size): 2 colours", two_[2][:2], "| 4 colours", four[2][:2], "| ratio of successive counts at level 300, 500, 1000:", four[3]); assert abs(four[2][0][0] - two_[2][0][0]) < 1e-8
    print("ALL CHECKS PASSED")
