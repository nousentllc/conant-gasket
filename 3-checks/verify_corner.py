#!/usr/bin/env python3
"""Checks for the corner lemma and for Lemma onedim (Section 8 of the paper).

1. The finite check (F): for sigma = T11 T01 T11 T01 T01 D^3(lambda mu), every scaled
   coefficient is divisible by 4, the one at (2,2) is not divisible by 8, and all other
   ones with i,j >= 2 are divisible by 8.
2. The coefficient facts used in the proof of Lemma onedim.

Written by Claude from the formulas of the paper (the series tau and the operators T),
independently of Uriel's certificate.py. Needs numpy; a few seconds. Exits nonzero on failure.
"""
from fractions import Fraction as Q
from math import comb
import random, itertools, time
D=20                                   # coefficients kept: degrees 0..D-1 in each variable
def binom_half(k):
    r=Q(1)
    for i in range(k): r*=Q(1,2)-i; r/=i+1
    return r
sq=[binom_half(k) if k else Q(0) for k in range(D)]          # sqrt(1+l)-1
inv=[binom_half(0)]
def neg_half(k):
    r=Q(1)
    for i in range(k): r*=Q(-1,2)-i; r/=i+1
    return r
eps=[binom_half(k)-neg_half(k) for k in range(D)]            # sqrt x - 1/sqrt x
def mul1(a,b):
    return [sum(a[i]*b[n-i] for i in range(n+1)) for n in range(D)]
H=[[Q(1)]+[Q(0)]*(D-1)]
for p in range(1,D): H.append(mul1(H[-1],sq))                # H[p][k] = coeff of l^k in sq^p
def substitute(t):                                          # t(sqrt x -1, sqrt y -1)
    A=[[sum(t[p][q]*H[q][m] for q in range(m+1)) for m in range(D)] for p in range(D)]
    return [[sum(H[p][k]*A[p][m] for p in range(k+1)) for m in range(D)] for k in range(D)]
def mul2(a,b):
    r=[[Q(0)]*D for _ in range(D)]
    nz=[(i,j,v) for i,row in enumerate(a) for j,v in enumerate(row) if v]
    for i,j,v in nz:
        for k in range(D-i):
            bk=b[k]; ri=r[i+k]
            for l in range(D-j):
                if bk[l]: ri[j+l]+=v*bk[l]
    return r
def add(*ms): return [[sum(c) for c in zip(*rows)] for rows in zip(*ms)]
A=[[eps[i] if j==0 else Q(0) for j in range(D)] for i in range(D)]
B=[[eps[j] if i==0 else Q(0) for j in range(D)] for i in range(D)]
AB=mul2(A,B); mAB=[[-v for v in r] for r in AB]
tau=A
for it in range(2*D):
    diff=add(tau,[[-v for v in r] for r in A])
    t2=add(A, mul2(mAB,tau), [[-v for v in r] for r in mul2(mul2(B,diff),substitute(tau))])
    if t2==tau: break
    tau=t2
print('tau fixed after',it,'iterations',flush=True)
# check against the paper's equation tau = eps(x)/(1+eps(y)E), E = eps(x)/(1+eps(y)tau(sqrt))
def reciprocal_check():
    u=substitute(tau)
    one=[[Q(int(i==j==0)) for j in range(D)] for i in range(D)]
    # tau*(1+bu+ab) == a*(1+bu)
    bu=mul2(B,u)
    return mul2(tau,add(one,bu,AB))==mul2(A,add(one,bu))
assert reciprocal_check() and all(v==0 for v in tau[0])
print('tau satisfies equation (tau) and vanishes at x=1')
MOD=2**24
def red(z): 
    assert z.denominator & 1 or True
    return z
def val(z):
    if z==0: return 10**9
    n,d=z.numerator,z.denominator
    return (n&-n).bit_length()-1-((d&-d).bit_length()-1)
tri=lambda i:i*(i-1)//2
# Work in scaled coefficients c_ij * 2^(tri i + tri j), which are 2-adic integers; reduce mod 2^20.
M=2**20
def modred(z):
    n,d=z.numerator,z.denominator
    k=(d&-d).bit_length()-1; d>>=k
    assert n==0 or n%(2**k)==0, ('non-integral',z)
    return (n>>k)*pow(d,-1,M)%M
def Jcol(e,i):   # J_e applied to l^i, coefficients in l
    # ((1+l)^(1+e) (l(2+l))^i - (1+l)^(1-e)[i=0]) / (l(2+l))
    if i==0:
        num=[comb(1+e,k)-comb(1-e,k) for k in range(D+1)]
        q=num[1:]                                   # divide by l
        out=[];prev=Q(0)
        for n in range(D):                          # divide by (2+l)
            prev=(Q(q[n])-prev)/2; out.append(prev)
        return out
    p=[comb(1+e,k) for k in range(D)]
    base=[0]*D
    for r in range(i): 
        n=(i-1)+r
        if n<D: base[n]=comb(i-1,r)*2**(i-1-r)      # (l(2+l))^(i-1)
    return [sum(p[a]*base[n-a] for a in range(n+1)) for n in range(D)]
def Pcol(e,i):   # x^e * l^i(x^2) = (1+l)^e (2l+l^2)^i
    base=[0]*D
    for r in range(i+1):
        if i+r<D: base[i+r]=comb(i,r)*2**(i-r)
    return [sum(comb(e,a)*base[n-a] for a in range(n+1)) for n in range(D)]
def scaled(col,i):  # matrix entry in the basis b_i = 2^-tri(i) l^i
    return [modred(Q(col[k])*Q(2)**(tri(k)-tri(i))) for k in range(D)]
J=[[scaled(Jcol(e,i),i) for i in range(D)] for e in (0,1)]
P=[[scaled(Pcol(e,i),i) for i in range(D)] for e in (0,1)]
taus=[[modred(tau[i][j]*2**(tri(i)+tri(j))) for j in range(D)] for i in range(D)]
print('tau scaled coefficients are 2-integral; tau mod 2 vanishes beyond', max((max(i,j) for i in range(D) for j in range(D) if taus[i][j]%2),default=0))
import numpy as np
J=[np.array(J[e],dtype=np.int64).T for e in (0,1)]     # J[e][k,i]
P=[np.array(P[e],dtype=np.int64).T for e in (0,1)]
def mm(a,b): return (a@b)%M if a.shape[0] else a
def safe(a,b):   # modular product without overflow
    lo=b&0x3ff; hi=b>>10
    return (((a@hi)%M<<10)+(a@lo))%M
def safeR(a,b):  # same for a*b.T ordering
    return safe(a,b)
# multiplication by tau in scaled basis: b_p b_k = 2^(cross) b_(p+k)
conv=[]
for p in range(D):
    for q in range(D):
        if taus[p][q]: conv.append((p,q,taus[p][q]))
fx=lambda p:np.array([ pow(2,tri(k+p)-tri(k)-tri(p),M) for k in range(D-p)],dtype=np.int64)
F=[fx(p) for p in range(D)]
def times_tau(X):
    R=np.zeros((D,D),dtype=np.int64)
    for p,q,c in conv:
        block=X[:D-p,:D-q]*F[p][:,None]%M*F[q][None,:]%M*c%M
        R[p:,q:]=(R[p:,q:]+block)%M
    return R
def T(e,f,X):
    JX=safe(J[e],X)                                   # J in x
    t1=safe(J[f],JX.T).T                              # J in y
    t2=safe(P[f],safe(P[e],X).T).T                    # x^e y^f X(x^2,y^2)
    t3=times_tau(safe(P[f],JX.T).T)                   # tau y^f (J_e^x X)(x,y^2)
    return (t1+t2+t3)%M
def mix(X): return (T(1,1,X)-T(1,0,X)-T(0,1,X)+T(0,0,X))%M
def v2(a):
    a=int(a)
    return 99 if a==0 else (a&-a).bit_length()-1
def report(X,K):
    low=min(v2(X[i,j]) for i in range(K) for j in range(K))
    other=min(v2(X[i,j]) for i in range(2,K) for j in range(2,K) if (i,j)!=(2,2))
    return low,v2(X[2,2]),other
X=np.zeros((D,D),dtype=np.int64); X[1,1]=1
for _ in range(3): X=mix(X)
for e,f in [(0,1),(0,1),(1,1),(0,1),(1,1)]: X=T(e,f,X)
K=D-8
def good(Y,n):
    low,at,other=report(Y,n)
    return low>=2 and at==2 and other>=3
six=[[int(X[i,j])%8 for j in range(6)] for i in range(6)]
assert all(v%4==0 for row in six for v in row) and six[2][2]==4
assert all(six[i][j]==0 for i in range(2,6) for j in range(2,6) if (i,j)!=(2,2))
assert all(int(X[i,j])%8==0 for i in range(K) for j in range(K) if max(i,j)>=6)
print('(F) holds: the 36 coefficients of sigma modulo 8 are')
for row in six: print('    ',row)
assert good(X,K)
random.seed(1)
for t in range(400):
    Y=X
    for n in range(1,K-3):
        Y=T(random.randrange(2),random.randrange(2),Y)
        assert good(Y,K-n)
print('400 random continuations keep it')

# The facts about one variable. M[e][k][i] is the scaled entry of Q J_e, for i >= 2.
N=60
def jcoef(e,i,k):            # coefficient of lambda^k in J_e lambda^i, for i >= 1
    # (1+lambda)^(1+e) lambda^(i-1) (2+lambda)^(i-1)
    return sum(comb(1+e,a)*comb(i-1,k-a-(i-1))*2**(2*(i-1)-(k-a))
               for a in range(0,2+e) if 0<=k-a-(i-1)<=i-1)
def entry(e,k,i):            # scaled coefficient k of Q J_e b_i
    u=lambda kk: Q(jcoef(e,i,kk))*Q(2)**(tri(kk)-tri(i))
    return u(k)+(-1)**k*Q(2)**tri(k)*u(1)
size=lambda z: Q(0) if z==0 else Q(1,2**val(z)) if val(z)>=0 else Q(2**-val(z))
for e in (0,1):
    assert entry(e,2,2)==5+2*e and entry(e,2,3)==1
    assert all(entry(e,2,i)==0 for i in range(4,N))
    for k in range(3,N-2):
        bound=Q(1,2) if k==3 else Q(1,4)
        assert all(size(entry(e,k,i)-(i==k+1))<=bound for i in range(2,N))
assert entry(1,3,2)-entry(0,3,2)==12 and entry(1,3,3)-entry(0,3,3)==4
assert all(entry(1,3,i)==entry(0,3,i) for i in range(4,N))
print('the one-variable facts hold for k <',N-2)
