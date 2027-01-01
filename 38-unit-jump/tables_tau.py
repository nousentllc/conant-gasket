"""Writes TauData.lean: exact values of the seed series. Lean proves them again."""
from fractions import Fraction as F
N=12; E=110
root=[F(0),F(1,2)]
for n in range(N): root.append(-sum(root[i+1]*root[n-i+1] for i in range(n+1))/2)
eps=[F(0),F(1)]
for n in range(N): eps.append(-sum(eps[i+1]*root[n-i+1] for i in range(n+1)))
H=[[F(int(k==0)) for k in range(N)]]
for i in range(1,N): H.append([sum(root[a]*H[-1][k-a] for a in range(k+1)) for k in range(N)])
X={};G={}
for s in range(2*N-1):
    for a in range(N):
        b=s-a
        if not 0<=b<N: continue
        v=eps[a] if b==0 else F(0)
        for i in range(1,a+1):
            for q in range(a-i+1):
                for r in range(b+1): v-=eps[i]*X[q,r]*G[a-i-q,b-r]
        X[a,b]=v
    for a in range(N):
        b=s-a
        if 0<=b<N: G[a,b]=sum(X[b,l]*H[l][a] for l in range(a+1))
def z(f): f=f*2**E; assert f.denominator==1,f; return f.numerator
L=lambda l:'['+','.join(map(str,l))+']'
LL=lambda m:'['+',\n  '.join(L(r) for r in m)+']'
tri=lambda n:n*(n-1)//2
def exact(f): assert f.denominator==1; return f.numerator
TZ=[[exact(X[a,b]*2**(tri(a)+tri(b))) for b in range(N)] for a in range(N)]
if __name__=='__main__':
    open('TauData.lean','w').write(f'''import Formula
/-! Integer tables, all multiplied by 2^110, for the square-root series, for eps, for the powers H and for tau. They are proved in TauValues.lean. -/
namespace Val
def E : ℕ := {E}
def rootL : List ℤ := {L(z(x) for x in root[:N])}
def epsL : List ℤ := {L(z(x) for x in eps[:N])}
def hL : List (List ℤ) := {LL([[z(x) for x in r] for r in H])}
def coeffL : List (List ℤ) := {LL([[z(X[a,b]) for b in range(N)] for a in range(N)])}
def halfL : List (List ℤ) := {LL([[z(G[a,b]) for b in range(N)] for a in range(N)])}
/-- tau in scaled coordinates, exactly -/
def tauL : List (List ℤ) := {LL(TZ)}
def rootZ (n : ℕ) : ℤ := rootL.getD n 0
def epsZ (n : ℕ) : ℤ := epsL.getD n 0
def hZ (i k : ℕ) : ℤ := (hL.getD i []).getD k 0
def coeffZ (i k : ℕ) : ℤ := (coeffL.getD i []).getD k 0
def halfZ (i k : ℕ) : ℤ := (halfL.getD i []).getD k 0
def tauZ (i k : ℕ) : ℤ := (tauL.getD i []).getD k 0
end Val
''')
