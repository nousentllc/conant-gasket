"""Independent test of the estimates in the paper (Lemma 8.17, Steps 1 to 3). Exact rational arithmetic, under a minute. Uses the series tau and the operators of verify_vanishing.py."""
import os
HERE=os.path.dirname(os.path.abspath(__file__))
import sys, random, itertools
from fractions import Fraction as F
from math import comb
sys.argv=['x']; src=open(os.path.join(HERE,'verify_vanishing.py')).read(); i=src.index('class Series'); j=src.index('def coef'); exec(src[:j])
N=13; S=Series(N); INF=10**9
d=lambda k:k*(k-1)//2
def V(P): return min((val(c)+d(a)+d(b) for (a,b),c in P.items()),default=INF)   # norm = 2^-V
tau=S.tau; print('tau: norm exponent',V(tau),'divisible by lambda',all(a>=1 for a,b in tau))
tail=[min((val(c)+d(a)+d(b) for (a,b),c in tau.items() if max(a,b)==R),default=INF) for R in range(N+1)]; print('tau scaled valuation by radius',tail)
L=lambda r:min(R for R in range(N+1) if all(t>=r for t in tail[R:]))
b=lambda i,j:{(i,j):F(1,2**(d(i)+d(j)))}
# 1. shell
w={(o,n):INF for o in 'CR' for n in range(2,N)}
for e,f in DIG:
    for a in range(N+1):
        for c in range(N+1):
            x=b(a,c); y=S.T(x,e,f); jx=S.Kx(x,e); jy=S.Ky(x,f)
            for n in range(2,N):
                for k in range(n+1):      # column slice y-index n: J_e in x, shift in y
                    lead=jx.get((k,n+1),0)*F(2**d(n+1),2**d(n)); w['C',n]=min(w['C',n],val(y.get((k,n),0)-lead)+d(k)+d(n))
                for k in range(n):
                    lead=jy.get((n+1,k),0)*F(2**d(n+1),2**d(n)); w['R',n]=min(w['R',n],val(y.get((n,k),0)-lead)+d(k)+d(n))
for o in 'CR': print('shell error exponent',o,[(n,w[o,n]) for n in range(2,N)])
for r in range(0,12):
    n0=L(r)+r+2
    for n in range(n0,N): assert w['C',n]>=r and w['R',n]>=r,(r,n)
print('shell estimate holds for every r with L(r)+r+2 <',N)
# 2. fast lines
K=lambda x,e,f: add((1,S.T(x,e,f)),(-1,S.Ky(S.Kx(x,e),f)))
hi=min(V(K(b(a,c),e,f))-(m-1) for e,f in DIG for m in range(1,N+1) for a in range(N+1) for c in range(N+1) for ok in [(c>=m or a>=m)] if ok); print('norm of K on normal index >= m: slack over 2^(1-m)',hi)
mx=INF
for e,f in DIG:
    for m in range(4,N-3):
        for k in range(N+1):
            xi={(k,0):F(1,2**d(k))}; io=add((1,S.mul({(0,0):F(1),(1,0):F(1)} if e else S.one,S.sq(xi,1,0))),(1,S.mul(S.ex,S.Kx(xi,e))))
            err=add((1,K(S.mul(xi,b(0,m)),e,f)),(-2**m,S.mul(io,b(0,m)))); mx=min(mx,V(err)-(2*m-3))
            xi={(0,k):F(1,2**d(k))}; io=S.mul({(0,0):F(1),(0,1):F(1)} if f else S.one,S.sq(xi,0,1))
            err=add((1,K(S.mul(xi,b(m,0)),e,f)),(-F(3,2)*2**m,S.mul(io,b(m,0)))); mx=min(mx,V(err)-(2*m-3))
print('forcing formula: slack over 8*2^(-2m)',mx); assert hi>=0 and mx>=0
t=INF
for l in range(5,N+1):
    for h in range(1,5):
        for ds in itertools.product((0,1),repeat=h):
            x=b(0,l)
            for f in ds: x=S.Ky(x,f)
            t=min(t,V(add((1,x),(-1,b(0,l-h))))-(l-h-2))
print('normal product b_l -> b_m + w: slack over 4*2^-m',t); assert t>=0
# 3. six words, own matrices from the operators; Q kills coefficients 0 and 1
def Q(u): a,c=u.get((0,0),0),u.get((1,0),0); r=add((1,u),(-(a+c),S.one),(c,S.xi)); assert (0,0) not in r and (1,0) not in r; return r
def src(row,e,al,be):
    et=add((al,S.one),(be,S.xi)); X={(0,0):F(1),(1,0):F(1)} if e else S.one; z=S.mul(X,S.sq(et,1,0))
    return add((F(3,2),z)) if row else add((1,z),(1,S.mul(S.ex,S.Kx(et,e))))
def run(row,wd,s,al,be):
    u=s
    for i,e in enumerate(wd):
        u=Q(add((1,S.Kx(u,e)),(F(1,2**i),src(row,e,al,be)))); al,be=(al+0 if e else 0),( -be if not e else 0)
        # J_1 1 = 1, J_0 1/x = -1/x
    return u
words=[(0,1),(0,0,1),(0,0,0,1),(1,0),(1,1,0),(1,1,1,0)]
obs=[((0,1),2),((0,1),3),((0,0,1),2),((0,0,0,1),2),((0,0,0,1),3),((1,0),2),((1,1,0),3),((1,1,1,0),2)]
def solve(A,B):
    n=len(A); M=[r[:]+c[:] for r,c in zip(A,B)]
    for c in range(n):
        p=next(i for i in range(c,n) if M[i][c]); M[c],M[p]=M[p],M[c]; v=M[c][c]; M[c]=[x/v for x in M[c]]
        for i in range(n):
            if i!=c and M[i][c]: g=M[i][c]; M[i]=[x-g*y for x,y in zip(M[i],M[c])]
    return [r[n:] for r in M]
for row in (0,1):
    cols=[]
    for t in range(8):
        s=b(t+2,0) if t<6 else {}; s=Q(s) if s else {}
        cols.append([run(row,wd,s,int(t==6),int(t==7)).get((k,0),F(0))*2**d(k) for wd,k in obs])
    A=[[F(cols[c][r]) for c in range(8)] for r in range(8)]; I=[[F(int(i==j)) for j in range(8)] for i in range(8)]; B=solve(A,I)
    print('row' if row else 'column','inverse of the 8x8 observation map: least valuation per unknown',[min(val(x) for x in r) for r in B])
    # sharpness and random attack on the bound with all six words
    worst=INF; rng=random.Random(3+row); best=0
    for trial in range(1500):
        s={(k,0):F(rng.choice([0,0,1,1,2,4,rng.randrange(64)]),2**d(k)) for k in range(2,N-3)}; al,be=rng.choice([0,0,1,2,rng.randrange(16)]),rng.choice([0,0,1,2,rng.randrange(16)]); s=clean(s)
        m0=min(V(s),val(al),val(be))
        if m0>=INF: continue
        got=min(V({k:v for k,v in run(row,wd,s,al,be).items() if k[0]<=N-5-0}) for wd in words); best=max(best,got-m0)
    s=add((1,b(2,0)),(1,b(3,0))); print('   random attack: worst loss exponent',best,'; witness b2+b3 loses',min(V({k:v for k,v in run(row,wd,s,0,0).items() if k[0]<=N-5}) for wd in words))
