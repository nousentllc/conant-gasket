"""Regenerate the three coefficient-identity modules. Run in an empty directory.
Fraction arithmetic supplies proposed values. The Lean proofs derive them
from Mult.fixed, Mult.rootEq and Mult.epsEq with no evaluator axiom.
"""
import sys
from fractions import Fraction as F
from math import comb
from itertools import product

def compute(N):
    I=range(N)
    cells=list(product(I,I))
    d=lambda i:i*(i-1)//2
    a=[F(0)]*N
    t=a.copy()
    a[1]=1
    t[1]=F(1,2)
    for n in range(2,N):
        t[n]=-sum(t[i]*t[n-i] for i in range(1,n))/2
        a[n]=-sum(a[i]*t[n-i] for i in range(1,n))
    H=[[int(k==0) for k in I]]
    for n in I[1:]:
        H.append([sum(t[i]*H[-1][k-i] for i in range(1,k+1)) for k in I])
    C=[[F(0)]*N for _ in I]
    for y in I:
        for x in I:
            if y==0:
                C[x][0]=a[x]
                continue
            for j in range(1,y+1):
                z=y-j
                C[x][y]-=a[j]*sum(a[i]*C[x-i][z] for i in range(1,x+1))
                for p in range(2,x+1):
                    for s in range(1,z+1):
                        k,m=x-p,z-s
                        sub=sum(C[u][v]*H[u][k]*H[v][m] for u in range(k+1) for v in range(m+1))
                        C[x][y]-=a[j]*C[p][s]*sub
    return a,t,C,H

a,t,C,H=compute(6)
sys.stdout=open('Digits.lean','w')
def q(v):return str(v) if v>=0 else '('+str(v)+')'
def eq(name,lhs,rhs,proof):
 print(f'theorem {name} : {lhs} = {q(rhs)} := by\n  {proof}\n')
print('''import Multiplier
open Six Reach ReachBudget Mult
namespace Cal
noncomputable section
set_option maxHeartbeats 1500000
set_option linter.unusedSimpArgs false
''')
def nm(lst):
 return 'norm_num [D,Finset.sum_range_succ,'+', '.join(lst)+']'
for kind,arr,p in [('root',t,'r'),('eps',a,'e')]:
 for i,v in enumerate(arr):
  eq(p+str(i),kind+' '+str(i),v,'rw ['+kind+'Eq]\n  '+nm([("rt" if p=="r" else kind)+"Step"]+['r'+str(n) for n in range(i)]+['e'+str(n) for n in range(i) if p=='e']))
for i in range(5):
 for j in range(5):
  eq(f'h{i}{j}',f'H {i} {j}',H[i][j],('exact hzero _ _ (by decide)' if i>j else ('rw [H]\n  '+nm(['r'+str(n) for n in range(j+1)]+[f'h{i-1}{n}' for n in range(j+1) if i>0]))))
print('end\nend Cal')
sys.stdout=open('Coeffs.lean','w')
print('''import Digits
open Six Reach ReachBudget Mult
namespace Cal
noncomputable section
set_option maxHeartbeats 3000000
set_option maxRecDepth 2500
set_option linter.unusedSimpArgs false''')
E=[f'e{i}' for i in range(6)]
for j in range(6):
 for i in range(6):
  name=f'c{i}{j}'
  if i==0: proof='exact noX _'
  elif j==0: proof='rw [axis,e'+str(i)+']'
  elif i==1:proof='exact linearX '+str(j-1)
  else:
   rules=['step','corr']+E+[f'c{p}{v}' for p in range(i+1) for v in range(j)]+[f'b{p}{v}' for p in range(i-1) for v in range(j-1)]
   proof='rw [fixed]\n  '+nm(rules)
  eq(name,f'coeff ({i},{j})',C[i][j],proof)
 if j<=3:
  for i in range(4):
   val=sum(C[u][v]*H[u][i]*H[v][j] for u in range(i+1) for v in range(j+1))
   rules=['Mult.sub']+[f'c{p}{v}' for p in range(i+1) for v in range(j+1)]+sorted(set(f'h{p}{v}' for v in [i,j] for p in range(v+1)))
   eq(f'b{i}{j}',f'Mult.sub coeff {i} {j}',val,nm(rules))
print('end\nend Cal')
sys.stdout=open('TauSquare.lean','w')
print('''import Coeffs
import Mathlib.Tactic.FinCases
open Six Reach ReachBudget Mult
namespace Cal
noncomputable section
def table : ℕ → ℕ → ℤ''')
for i in range(1,6):
 for j in range(6):
  v=C[i][j]*2**(comb(i,2)+comb(j,2))
  assert int(v)==v
  if v:print(f'  | {i}, {j} => {int(v)}')
print('''  | _, _ => 0

theorem tauEntry (i j : ℕ) (hi : i < 6) (hj : j < 6) :
    tau (i,j) = (table i j : K) := by
  change coeff (i,j) * 2 ^ (tri i + tri j) = _
  have a (x : ℕ) (h : x < 6) : x=0 ∨ x=1 ∨ x=2 ∨ x=3 ∨ x=4 ∨ x=5 := by omega
  rcases a i hi with rfl|rfl|rfl|rfl|rfl|rfl <;>
    rcases a j hj with rfl|rfl|rfl|rfl|rfl|rfl <;>
    norm_num [table,tri,'''+', '.join(f'c{i}{j}' for i in range(6) for j in range(6))+''']
end
end Cal''')
