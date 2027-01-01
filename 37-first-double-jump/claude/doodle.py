"""Exact, from the pen rule: a doodle with integer colours, one level, digit (0,0); valuation of phi before and after."""
from fractions import Fraction as F
from math import comb
N=14; w=lambda a:a*(a-1)//2
def choose(q,n):
    t=F(1)
    for j in range(n): t=t*(q-j)/(j+1)
    return t
# tau from (star) by its own recursion tau = eps(x) - eps(x) tau half(tau), half(s)(x,y)=s(y,sqrt x); coefficients in lam, mu
eps=[F(0)]+[choose(F(-1,2),a-1) for a in range(1,N)]
H=[[sum((-1)**(i-b)*comb(i,b)*choose(F(b,2),k) for b in range(i+1)) for k in range(N)] for i in range(N)]
mul=lambda f,g:[[sum(f[i][j]*g[a-i][c-j] for i in range(a+1) for j in range(c+1)) for c in range(N)] for a in range(N)]
Z=lambda:[[F(0)]*N for _ in range(N)]
ex=Z()
for a in range(N): ex[a][0]=eps[a]
M=8  # indices used below
N=M; tau=[r[:M] for r in ex[:M]]
for _ in range(2*M):
    half=[[sum(tau[c][l]*H[l][a] for l in range(a+1)) for c in range(M)] for a in range(M)]
    t=mul([r[:M] for r in ex[:M]],mul(tau,half)); tau=[[ex[a][c]-t[a][c] for c in range(M)] for a in range(M)]
def v2(q):
    if q==0: return 10**6
    n,d=abs(q.numerator),q.denominator; return (n&-n).bit_length()-(d&-d).bit_length()
def val(P,R):  # min valuation of scaled coefficients of P + tau R
    t=mul(tau,R); best=(10**6,)
    for a in range(M):
        for c in range(M): best=min(best,(v2(F(P[a][c]+t[a][c])*2**(w(a)+w(c))),(a,c)))
    return best
# the doodle: choose the horizontal sides so that the sums at cell (L,L) are as wanted, v chosen so that R=0
L=6; want={(0,1):8,(1,2):8,(2,2):4,(3,2):1}
def S(f):  # strict running sums of a list
    o=[0]
    for x in f[:-1]: o.append(o[-1]+x)
    return o
def it(f,n):
    for _ in range(n): f=S(f)
    return f
# (X^a g)(L) for g = unit at l is C(L-l-1,a-1), a>=1: triangular, so solve exactly with integers
import itertools
U=[[it([int(l==k) for k in range(L+1)],a)[L] for l in range(L+1)] for a in range(L+1)]
def solve(rhs):
    m=[[F(x) for x in U[a]]+[F(rhs[a])] for a in range(L+1)]; n=L+1
    for i in range(n):
        k=next(r for r in range(i,n) if m[r][i]!=0); m[i],m[k]=m[k],m[i]; m[i]=[x/m[i][i] for x in m[i]]
        for r in range(n):
            if r!=i: m[r]=[x-m[r][i]*y for x,y in zip(m[r],m[i])]
    return [r[n] for r in m]
basis=[solve([int(a==k) for k in range(L+1)]) for a in range(L+1)]; assert all(x.denominator==1 for b in basis for x in b)
Pm=[[int(sum(t*basis[a][p]*basis[c][q] for (a,c),t in want.items())) for q in range(L+1)] for p in range(L+1)]
h=[[Pm[p][q]-(Pm[p][q-1] if q else 0) for q in range(L+1)] for p in range(L+1)]; v=[[0]*(L+1) for _ in range(L+1)]
def draw(v,h,b=2):
    n=len(v); V=[[0]*n for _ in range(b*n)]; nv=[[0]*(b*n) for _ in range(b*n)]; nh=[[0]*(b*n) for _ in range(b*n)]
    for x in range(b*n):
        acc=0
        for q in range(n):
            acc+=h[x//b][q]; V[x][q]=v[x//b][q] if x%b==0 else acc
        for y in range(b*n): nv[x][y]=V[x][y//b]
    for y in range(b*n):
        acc=0
        for x in range(b*n):
            acc+=V[x][y//b]; nh[x][y]=h[x//b][y//b] if y%b==0 else acc
    return nv,nh
def sums(v,h,p,q):
    n=len(v); P=[S_(h[x]) for x in range(n)]; R=[[sum(v[k][y] for k in range(x+1)) for y in range(n)] for x in range(n)]
    def all_(G):
        cols=[[it(G[x],c)[q] for x in range(n)] for c in range(M)]
        return [[it(cols[c],a)[p] for c in range(M)] for a in range(M)]
    return all_(P),all_(R)
def S_(f):
    o=[];t=0
    for x in f: t+=x;o.append(t)
    return o
P,R=sums(v,h,L,L); print('nonzero sums',{(a,c):P[a][c] for a in range(M) for c in range(M) if P[a][c]},'R zero',not any(map(any,R)))
print('v before',val(P,R)); nv,nh=draw(v,h)
for e,f in itertools.product((0,1),repeat=2):
    P1,R1=sums(nv,nh,2*L+e,2*L+f); print('child',(e,f),'v after',val(P1,R1))
b=[[1 if x==0 else 0 for y in range(3)] for x in range(3)]; g=[[1 if y==0 else 0 for y in range(3)] for x in range(3)]
print('blank page v',val(*sums(b,g,0,0)))
