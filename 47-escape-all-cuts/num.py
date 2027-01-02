from fractions import Fraction as Fr
from math import comb
import itertools,sys
N=12
def v2(x):
    if x==0: return 99
    n,d=x.numerator,x.denominator;v=0
    while n%2==0:n//=2;v+=1
    while d%2==0:d//=2;v-=1
    return v
def mod(x,M): return x.numerator*pow(x.denominator,-1,M)%M
def mul1(a,b):
    r=[Fr(0)]*N
    for i,x in enumerate(a):
        if x:
            for j in range(N-i): r[i+j]+=x*b[j]
    return r
def inv1(a):
    r=[Fr(0)]*N; r[0]=1/a[0]
    for n in range(1,N): r[n]=-sum(a[k]*r[n-k] for k in range(1,n+1))/a[0]
    return r
def binf(al,N=N+1):
    r=[Fr(1)]
    for k in range(1,N): r.append(r[-1]*(al-k+1)/k)
    return r
tri=[i*(i-1)//2 for i in range(40)]
def tau(b):
    rt=binf(Fr(1,b))            # (1+l)^(1/b)
    Z=[Fr(0)]+rt[1:N]           # x^{1/b}-1
    # kappa(x^{1/b}) = 1/Z - 1/l ; eps = 1/kappa = l*Z/(l-Z) 
    num=[Fr(0)]+Z[:-1]; den=[-c for c in Z]; den[1]+=1  # l*Z / (l-Z): divide by l
    numl=Z[:]; denl=[den[i+1] if i+1<N else Fr(0) for i in range(N)]
    # Z has one more order
    Zl=rt[1:N+1]; denl=[-c for c in Zl]; denl[0]+=1
    eps=mul1(Z,inv1(denl))
    Zp=[[Fr(1)]+[Fr(0)]*(N-1)]
    for k in range(1,N): Zp.append(mul1(Zp[-1],Z))
    t=[[Fr(0)]*N for _ in range(N)]
    def mul2(a,c):
        r=[[Fr(0)]*N for _ in range(N)]
        for i in range(N):
            for j in range(N):
                if a[i][j]:
                    x=a[i][j]
                    for k in range(N-i):
                        for l in range(N-j):
                            if c[k][l]: r[i+k][j+l]+=x*c[k][l]
        return r
    def rot(t): # t(y, x^{1/b}): coefficient of x^n y^m = sum_j t[m][j] Zp[j][n]
        return [[sum(t[m][j]*Zp[j][n] for j in range(n+1)) for m in range(N)] for n in range(N)]
    while True:
        r=rot(t)
        # tau = eps - eps*tau*rot(tau)
        p=mul2(t,r)
        new=[[ (eps[i] if j==0 else 0)-sum(eps[k]*p[i-k][j] for k in range(i+1)) for j in range(N)] for i in range(N)]
        if new==t: break
        t=new
    return [[t[i][j]*2**(tri[i]+tri[j]) for j in range(N)] for i in range(N)]
def mats(b,e,M,n=N):
    def pw(k):
        p=[Fr(comb(e,i)) for i in range(n+1)]
        G=[Fr(0)]+[Fr(comb(b,i)) for i in range(1,n+1)]
        for _ in range(k):
            p=[sum(p[i]*G[m-i] for i in range(m+1)) for m in range(n+1)]
        return p
    P=[pw(k) for k in range(n)]
    S=[[mod(P[k][a]*Fr(2)**(tri[a]-tri[k]),M) for k in range(n)] for a in range(n)]
    J=[[mod((P[k][a+1]-(P[k-1][a] if k else 0))*Fr(2)**(tri[a]-tri[k]),M) for k in range(n)] for a in range(n)]
    return S,J
