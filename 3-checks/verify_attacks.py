"""Attacks on two arguments.  Needs numpy.  Run: python3 verify_attacks.py   (about a minute)

A. The strip step of conant_facets, Theorem 2, on random synthetic facets (not only facets that occur): a strip of L >= 3 columns or rows with
   period 2 may be lengthened by 2 without changing the set of new facets, except that those crossing it grow by 4.  L = 1, 2 are shown to fail.
B. The value 17/40 (conant_classification, Theorem 8) from seven numbers, an observation of Google's AI Co-Scientist, checked exactly.
C. Theorem 7 for all b = 2 mod 4, b >= 6: the matrices, and explicit digit words found by Co-Scientist (one word for all such b).
D. The finite part of the proof that odd residues of z are equally likely modulo every 2^r (conant_classification, Proposition 9).
"""
import random
from collections import Counter
from fractions import Fraction as Fr
import numpy as np
from verify_classification import system

def child(s, e, f):
    """six parities (P, R, XP, YP, YR, XYP) of a cell -> those of its child (e,f)"""
    P, R, XP, YP, YR, XYP = s; T = (R + XP + e * P) % 2; YT = (YR + XYP + e * YP) % 2
    return ((P + YT + f * T) % 2, T, (e * (P + YR + XYP + f * (R + XP)) + XYP + f * XP) % 2, (f * (P + YT) + YT) % 2, f * T % 2, (e * (f * (P + YR + XYP) + YR + XYP) + f * XYP + XYP) % 2)

def splitpos(A):
    W,H=2*len(A),2*len(A[0]); B=[[child(A[p//2][q//2],p%2,q%2) for q in range(H)] for p in range(W)]; seen=[[0]*H for _ in range(W)]; out=[]
    vw=lambda x,y:x%2 and A[x//2][y//2][0]; hw=lambda x,y:y%2 and (A[x//2][y//2][1]+A[x//2][y//2][2]+x%2*A[x//2][y//2][0])%2
    for x0 in range(W):
        for y0 in range(H):
            if seen[x0][y0]: continue
            x1,y1=x0,y0
            while x1+1<W and not vw(x1+1,y0): x1+=1
            while y1+1<H and not hw(x0,y1+1): y1+=1
            for p in range(x0,x1+1):
                for q in range(y0,y1+1):
                    assert not seen[p][q] and not(p>x0 and vw(p,q)) and not(q>y0 and hw(p,q)); seen[p][q]=1
            out.append((x0,x1+1,y0,y1+1,tuple(tuple(B[p][y0:y1+1]) for p in range(x0,x1+1))))
    return out
def build(al,y,r,rho,k,g0):
    """a general facet: P depends only on the column, R only on the row; everything else by running sums"""
    w,h=len(al),len(rho); A=[]
    for p in range(w):
        sa=sum(al[:p])%2; sy=sum(y[:p])%2; col=[]
        for q in range(h):
            g=(g0+sum(k[:q]))%2
            col.append((al[p],rho[q],(k[q]+sa)%2,(y[p]+q*al[p])%2,(r[p]+sum(rho[:q]))%2,(g+sy+q*sa)%2))
        A.append(tuple(col))
    return tuple(A)
rnd=random.Random(7); bits=lambda n:[rnd.randint(0,1) for _ in range(n)]
def flip(A): return tuple(zip(*A))
def remove(ch,a,L):
    """children of the long facet (strip = coarse columns a..a+L+1) -> what the lemma says they are in the facet with the strip shortened by 2"""
    lo,hi=2*a,2*(a+L+2); out=set(); wide=0; cross=0
    for x0,x1,y0,y1,B in ch:
        if x0<=lo and x1>=hi: cross+=1; c=lo+4; B=B[:c-x0]+B[c-x0+4:]; out.add((x0,x1-4,y0,y1,B)); continue
        inside=max(0,min(x1,hi)-max(x0,lo)); wide=max(wide,inside)
        for c in range(lo+1,hi-4):                                     # any cut strictly inside that misses this facet
            if x1<=c: out.add((x0,x1,y0,y1,B)); break
            if x0>=c+4: out.add((x0-4,x1-4,y0,y1,B)); break
        else: return None,wide,cross
    return out,wide,cross
def trial(L,axis):
    left,right,h=rnd.randint(0,3),rnd.randint(0,3),rnd.randint(1,7); ca,cy=rnd.choice([(0,0),(0,0),(0,1),(1,0),(1,1)]); r2=bits(2)
    mk=lambda n:(bits_l[0]+[ca]*n+bits_r[0],bits_l[1]+[cy]*n+bits_r[1],bits_l[2]+[r2[i%2] for i in range(n)]+bits_r[2])
    bits_l=[bits(left) for _ in range(3)]; bits_r=[bits(right) for _ in range(3)]; rho,k,g0=bits(h),bits(h),rnd.randint(0,1)
    if rnd.random()<.5: rho=[rho[0]]*h; k=[k[0]]*h
    A,Ap=build(*mk(L),rho,k,g0),build(*mk(L+2),rho,k,g0)
    if any(Ap[p]!=Ap[p+2] for p in range(left,left+L)): return 'notperiodic',0,0
    S=set(splitpos(A)); M,wide,cross=remove(splitpos(Ap),left,L)
    if M is None: return 'nocut',wide,cross
    # compare as sets of facets of the short one; translated copies may coincide
    return ('ok' if M==S else 'DIFFERENT'),wide,cross
def tr(ch): return [(y0,y1,x0,x1,tuple(zip(*B))) for x0,x1,y0,y1,B in ch]
def rowtrial(L):
    dn,up,w=rnd.randint(0,3),rnd.randint(0,3),rnd.randint(1,7); cr,ck=[rnd.randint(0,1) for _ in range(2)]; b1,b2,b3,b4=bits(dn),bits(up),bits(dn),bits(up); al,y,r,g0=bits(w),bits(w),bits(w),rnd.randint(0,1)
    if rnd.random()<.4: al=[0]*w
    mk=lambda n:(b1+[cr]*n+b2,b3+[ck]*n+b4)
    A,Ap=build(al,y,r,*mk(L),g0),build(al,y,r,*mk(L+2),g0); F=flip(Ap)
    if any(F[q]!=F[q+2] for q in range(dn,dn+L)): return 'notperiodic',0,0
    S=set(tr(splitpos(A))); M,wide,cross=remove(tr(splitpos(Ap)),dn,L)
    return ('nocut' if M is None else 'ok' if M==S else 'DIFFERENT'),wide,cross

for name,f in (("columns",lambda L:trial(L,0)),("rows",rowtrial)):
    for L in (1,2,3,4,8,9):
        c=Counter(f(L)[0] for _ in range(1500)); print("A ",name,"strip of",L,"->",L+2,":",dict(c)); assert (set(c)=={"ok"})==(L>=3)
Ms,leak=system(2,2,2); D=[Ms[k] for k in sorted(Ms)]; n=3; z=2*n+2
s0=np.zeros(18,int); s0[0]=1; s0[9]=1
# states without z, with the sign picked up by z on each step
def step(M,x): y=M@x%2; s=(-1)**int(y[z]); y[z]=0; return tuple(int(a) for a in y),s     # x has z=0; z'=z+others
order=[tuple(int(a) for a in s0)]; at={order[0]:0}; E=[]
i=0
while i<len(order):
    r=[]
    for M in D:
        t,s=step(M,np.array(order[i]))
        if t not in at: at[t]=len(order); order.append(t)
        r.append((at[t],s))
    E.append(r); i+=1
N=len(order); zero=at[tuple([0]*18)]; print("B  states apart from z:",N)
h=np.zeros(N); h[zero]=1
for _ in range(6000):
    g=np.array([sum(s*h[j] for j,s in r)/4 for r in E]); g[zero]=1; h=g
H=[Fr(float(v)).limit_denominator(1000) for v in h]
ok=all(H[k]==sum(s*H[j] for j,s in E[k])/4 for k in range(N)) and H[zero]==1; print("B  exact harmonic check:",ok,"| values of |h|:",dict(sorted(Counter(abs(v) for v in H).items())),"| blank page h =",H[0],"-> share",(1+H[0])/2)

assert ok and (1+H[0])/2==Fr(17,40) and set(abs(v) for v in H)=={Fr(0),Fr(1,10),Fr(3,20),Fr(1,5),Fr(1,4),Fr(1,2),Fr(1)}

# C ------------------------------------------------------------------------------------------------------------------------------------------
from itertools import product
from verify_classification import times
def ident(K): return [(t,i,j) for t in (0,1) for i in range(K+1) for j in range(K+1)]
L2=ident(2); iz=L2.index((0,2,2)); other=[k for k in range(18) if k!=iz]
base={d:M%2 for d,M in system(6,2,2)[0].items() if d[0]<4 and d[1]<4}
for b in (6,10,14,18,22):
    Ms,leak=system(b,2,2); assert leak==0 and all((M==base[d[0]%4,d[1]%4]).all() for d,M in Ms.items())
print("C  mod 2 the matrices for orders <= 2 are the same for b = 6, 10, 14, 18, 22 and depend only on the digits mod 4")
wc6=((0,0),(0,1),(0,3),(1,2),(0,0),(0,0)); wd=((0,1),(0,2),(1,1),(2,0),(0,0)); wc2=((1,0),(1,1),(1,0),(0,1),(0,0),(1,0),(0,0),(0,0))
def settles(b,w): X=times(system(b,2,2)[0],w,2); return not X[other].any() and X[iz,iz]==1
def bubble4(b,w):
    """after the word w, is every colour drawn later 0 mod 4, from every state?  Follows the module of all row functionals 'colour of a later line'."""
    Ms,leak=system(b,4,3); assert leak==0; X=times(Ms,w,4); n=len(X); at={k:i for i,k in enumerate(ident(3))}
    P=np.zeros(n,int); P[at[0,0,0]]=1; T=np.zeros(n,int); T[at[1,0,0]]=1; T[at[0,1,0]]=(b-1)%4
    span=[]; todo=[P,T]                                                 # echelon basis over Z/4: pivots 1 first, then 2
    def reduce_(v):
        v=v%4
        for q,c,lead in span:
            if lead==1: v=(v-v[c]*q)%4
            elif v[c]%4==2: v=(v-q)%4
        return v
    while todo:
        v=reduce_(todo.pop())
        if not v.any(): continue
        c=[k for k in range(n) if v[k]%2]; lead=1 if c else 2; c=c[0] if c else int(np.nonzero(v)[0][0])
        if lead==1 and v[c]==3: v=3*v%4
        old=[q for q,_,_ in span]; span.append((v,c,lead)); span.sort(key=lambda s:s[2]); todo+=[v@M%4 for M in Ms.values()]
        if lead==1: todo.append(2*v%4)
        if len(span)>4*n: raise RuntimeError
    return all(not (q@X%4).any() for q,_,_ in span), any(q[at[0,2,2]] for q,_,_ in span)
print("C  settling words: b=2",settles(2,wc2),"| b=6,10,14,18:",[settles(b,wc6) for b in (6,10,14,18)])
r4={(b,name):bubble4(b,w) for b,name,w in ((2,"settling word twice",wc2*2),(6,"settling word twice",wc6*2),(10,"settling word twice",wc6*2),(6,"10 digits",wd*2),(10,"10 digits",wd*2))}
print("C  bubble mod 4 from every state after the word; does z ever enter a colour mod 4:",r4)
assert all(settles(b,wc6) for b in (6,10,14,18)) and settles(2,wc2) and all(v==(True,False) for v in r4.values())
start=tuple(int(k==iz) for k in range(18)); seen={start}; todo=[start]
while todo:
    u=np.array(todo.pop())
    for M in base.values():
        t=tuple(int(a) for a in u@M%2)
        if t not in seen: seen.add(t); todo.append(t)
print("C  states of the walk mod 2 for b >= 6:",len(seen))
# D ------------------------------------------------------------------------------------------------------------------------------------------
Ms,leak=system(2,8,3); assert leak==0                                       # b = 2, orders <= 3 are closed mod 8
L3=ident(3); low=[k for k,(t,i,j) in enumerate(L3) if max(i,j)<=2]; z3=L3.index((0,2,2)); X=times(Ms,wc2,8)
assert all(not X[k].any() or k==z3 or not (X[k]%2).any() or k not in low for k in range(32))
Y=X
for _ in range(9): Y=Y@Y%8                                                  # the word 512 times
r=[k for k in range(32) if (Y[k]%2).any()][0]; c=[k for k in range(32) if Y[r,k]%2][0]; u=Y[r]*pow(int(Y[r,c]),-1,8)%8; v=Y[:,c].copy()
assert (Y==np.outer(v,u)%8).all() and int(u@v)%8==1 and (u%2)[z3]==1 and not (u%2)[[k for k in range(32) if k not in low]].any() and [k for k in low if v[k]%2]==[z3]
mu={w:int(u@times(Ms,w,8)@v)%8 for w in (((0,0),),((0,1),),((0,1),(0,1)),((1,0),))}
print("D  long repeats of the settling word have rank 1 mod 8; return factors:",mu); assert set(mu.values())=={1,3,5,7}
for r in range(1,7):                                                        # the closure used for every r, and the drop in order mod 2
    Mr,leak=system(2,2**r,max(r,2)); assert leak==0
for K in (4,6,8):
    M2,_=system(2,2,K); I=ident(K); assert all(max(I[q][1:])<max(I[p][1:]) for M in M2.values() for p,q in zip(*np.nonzero(M)) if max(I[p][1:])>2)
print("D  orders <= max(r,2) are closed mod 2^r for r <= 6; mod 2 every order above 2 drops: True")
# the same for b = 6, 10, 14, ... (Co-Scientist, third attack).  Entries mod 8 for fixed digits have period 32 in b, because C(b,k) mod 8 does for k <= 7.
dig=[(e,f) for e in range(4) for f in range(4)]
for b in range(6,38,4):
    Mb,leak=system(b,8,3,dig); Mc,_=system(b+32,8,3,dig); assert all((Mb[d]==Mc[d]).all() for d in dig)
    X=times(Mb,wc6,8); Y=X
    for _ in range(10): Y=Y@Y%8                                              # the word 1024 times: its eigenvalue has become 1
    r=[k for k in range(32) if (Y[k]%2).any()][0]; c=[k for k in range(32) if Y[r,k]%2][0]; u=Y[r]*pow(int(Y[r,c]),-1,8)%8; v=Y[:,c].copy()
    assert (Y==np.outer(v,u)%8).all() and int(u@v)%8==1 and (u%2)[z3]==1 and not (u%2)[[k for k in range(32) if k not in low]].any() and [k for k in low if v[k]%2]==[z3]
    lam=int(u@X@v)%8; four=((0,0),(0,1),(0,2),(0,3)) if b%8==6 else ((0,0),(0,1),(1,0),(1,1)); mu=[int(u@Mb[d]@v)%8 for d in four]; assert lam==5 and mu==[5,7,3,1]
print("D  b = 6, 10, ..., 34 (hence every b = 2 mod 4, b >= 6): rank 1, factor of the settling word 5, return factors 5, 7, 3, 1: True")
print("ALL CHECKS PASSED")
