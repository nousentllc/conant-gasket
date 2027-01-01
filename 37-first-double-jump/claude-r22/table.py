
"""R22, second check, part 1. Claude's own operator, from the Lean text (Mult.step, Mult.coeff, Reach.j, Reach.pull, Reach.convEntry, Reach.T). Exact dyadic rationals; no code of Uriel's except for the final comparison. Then the divisibility table of R22, tested from scratch."""
from fractions import Fraction as F
from math import comb
import numpy as np
N=19; G=[(a,c) for a in range(N) for c in range(N)]
root=[F(0),F(1,2)]
for n in range(N): root.append(-sum(root[i+1]*root[n-i+1] for i in range(n+1))/2)
eps=[F(0),F(1)]
for n in range(N): eps.append(-sum(eps[i+1]*root[n-i+1] for i in range(n+1)))
# H i k = coefficient of x^k in (sqrt(1+x)-1)^i
Hh=[[F(int(k==0)) for k in range(N)]]
for i in range(1,N): Hh.append([sum(Hh[-1][a]*root[k-a] for a in range(k+1)) for k in range(N)])
X=[[F(0)]*N for _ in range(N)]; S=[[F(0)]*N for _ in range(N)]; W=[[F(0)]*N for _ in range(N)]   # coeff, sub coeff, corr convolution
def sub(k,m): return sum(X[i][j]*Hh[i][k]*Hh[j][m] for i in range(k+1) if 1 for j in range(m+1) if X[i][j] and Hh[i][k] and Hh[j][m])
for y in range(N):
    for x in range(1,N):
        if y==0: X[x][0]=eps[x]; continue
        v=F(0)
        for j in range(y):                       # D (y-1) over (j,z), z=y-1-j
            z=y-1-j
            v+=eps[j+1]*(sum(eps[i]*X[x-i][z] for i in range(x+1))+W[x][z])
        X[x][y]=-v
    for k in range(N): S[k][y]=sub(k,y)
    for x in range(N):                           # W[x][y] = sum_{p+k=x, s+m=y, p>=2, s>=1} X[p][s] S[k][m]
        W[x][y]=sum(X[p][s]*S[x-p][y-s] for p in range(2,x+1) for s in range(1,y+1) if X[p][s])
tri=lambda n:n*(n-1)//2
def z(f): f=F(f); assert f.denominator==1,f; return f.numerator
tau={(a,c):z(X[a][c]*2**(tri(a)+tri(c))) for a,c in G}
Q=lambda r:-((-(3*r*r-26*r+7))//8)
INF=10**6
val=lambda n:(n&-n).bit_length()-1 if n else INF
assert all(val(tau[g])>=Q(max(g)) for g in G if max(g)); print('tau integral and has the quadratic gain up to radius',N-1,flush=True)
def poly(e,i,k): return sum(comb(e,a)*comb(i,k-i-a)*2**max(0,i-(k-i-a)) for a in range(e+1) if i+a<=k)
def j(e,k,i): return 0 if 2*i<k else 1 if i==k+1 else e if i==0 else poly(1+e,i-1,k)*2**max(0,tri(k)-tri(i))
def pull(e,k,i): return 0 if 2*i+1<k else poly(e,i,k)*2**max(0,tri(k)-tri(i))
M=1<<130
def mat(f,e): return np.array([[f(e,k,i) for i in range(N)] for k in range(N)],dtype=object)
conv=np.array([[tau[k[0]-i[0],k[1]-i[1]]*2**(i[0]*(k[0]-i[0])+i[1]*(k[1]-i[1])) if i[0]<=k[0] and i[1]<=k[1] else 0 for i in G] for k in G],dtype=object)
T=[]
for e in range(2):
    for f in range(2): T.append(np.kron(mat(j,e),mat(j,f))+np.kron(mat(pull,e),mat(pull,f))+conv.dot(np.kron(mat(j,e),mat(pull,f)))); print('matrix done',flush=True)
x0=[tau[g]+int(g==(0,0)) for g in G]
def q(a,c):
    r=max(a,c)
    if r<6:return [[0,0,0,2,4,6],[0,0,0,2,3,6],[0,0,0,1,3,4],[0,0,1,2,4,5],[2,2,3,4,5,6],[3,3,4,6,6,6]][a][c]
    return r+1 if r<12 else Q(r)-1
qv=[q(*g) for g in G]
assert all(val(x)>=w for x,w in zip(x0,qv)); print('seed satisfies the table')
L=[i for i,w in enumerate(qv) if w==0]; par=[[b>>i&1 for i in range(11)] for b in range(2048)]
for d in range(4):
    K=[b for b in par if all(sum(int(T[d][o,i])*b[t] for t,i in enumerate(L))%2==0 for o in L)]
    slack={}
    for o,g in enumerate(G):
        r=max(g)
        if r>N-2: continue
        ent=[val(int(T[d][o,i]))+qv[i] for i in range(len(G))]
        if r>=12:
            slack[r]=min(slack.get(r,INF),min(ent)-Q(r)); assert min(ent)>=Q(r),(d,g)
        elif qv[o]:
            w=qv[o]; assert min(ent)>=w
            assert all(val(int(T[d][o,i]))+qv[i]>w for i in range(len(G)) if qv[i])
            assert all(sum((int(T[d][o,i])>>w)*b[t] for t,i in enumerate(L))%2==0 for b in K)
    print('digit',d,'table preserved by flats and rises, radius <= 11 exactly, 12..%d by valuation; spare factor by radius'%(N-2),slack,'| even parities',len(K),flush=True)
z0=[x%2 for x in x0]; 
for a in range(4):
    y=[sum(int(T[a][o,i])*z0[i] for i in range(len(G)) if z0[i])%2 for o in range(len(G))]; assert any(y)
    for b in range(4): assert any(sum(int(T[b][o,i])*y[i] for i in range(len(G)) if y[i])%2 for o in range(len(G)))
print('first two steps are flat for all 16 pairs of digits')

# input for closure.cpp: the table and the four matrices modulo 65536, radius at most 12
I13=[G.index((a,c)) for a in range(13) for c in range(13)]
T13=[(t[np.ix_(I13,I13)]%65536).astype(int) for t in T]
with open('operator.txt','w') as f:
    print(169,file=f); print(*[qv[i] for i in I13],file=f)
    for t in T13:
        for r in t: print(*r,file=f)
import os,sys
U='../uriel-r22/jumps.py'
if os.path.exists(U):        # comparison only; nothing above uses it
    import runpy,tempfile,io,contextlib
    sys.argv=['x','16']; here=os.getcwd(); p_=os.path.abspath(U)
    with tempfile.TemporaryDirectory() as d, contextlib.redirect_stdout(io.StringIO()):
        os.chdir(d); g=runpy.run_path(p_); os.chdir(here)
    print("Uriel's four matrices are the same, entry by entry, modulo 65536:",all(np.array_equal(g['A'][d],T13[d]) for d in range(4)),4*169*169)
