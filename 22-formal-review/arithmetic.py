"""Generate a common numbering by refinement, then solve the centered Poisson equations."""
from proof import check
import numpy as np
from sympy import Matrix,eye,ones,ilcm
import sys
a,u=check(3,9);b,v=check(9,9)
T=np.vstack((np.repeat(a,3,axis=1),81+b));c=u+v
for _ in range(6):
 D={};c=[D.setdefault((c[i],tuple(sorted(c[j] for j in r))),len(D)) for i,r in enumerate(T)]
assert len(D)==81 and set(c[:81])==set(c[81:])
marks=[u[c.index(i)] for i in range(81)]
assert all(marks[c[i+81]]==v[i] for i in range(81))
A=[[c[j] for j in a[c.index(i)]] for i in range(81)]
B=[[c[81+j] for j in b[c.index(i,81)-81]] for i in range(81)]
P=Matrix([[r.count(j) for j in range(81)] for r in A])/12
H=(eye(81)-P+ones(81)).inv()*(1514376*Matrix(marks)-256111*ones(81,1))
H=H-min(H)*ones(81,1)
scale=ilcm(*[i.q for i in H]);pot=list(map(int,H*scale))
print('multiplier',scale,'max',max(pot),'start',c[0],c[81])
assert all(12*(pot[i]+scale*256111)==sum(pot[j] for j in A[i])+12*scale*1514376*marks[i] for i in range(81))
assert all(sorted(A[i]*3)==sorted(B[i]) for i in range(81))
with open('Nine.lean','w') as f:
 def emit(t):print(t,file=f)
 emit('''import Init
namespace Nine
set_option maxRecDepth 8000
set_option maxHeartbeats 20000000
def ok (d : Nat) (r : List Nat) (p : Nat → Nat) (h m : Nat) : Bool :=
  r.length == d && r.all (· < 81) &&
  d * (h + 5 * 256111) == (r.map p).sum + d * 5 * 1514376 * m''')
 def fn(name,data,ty):
  emit('def '+name+' (i : Nat) : '+ty+' :=')
  def tree(l):
   if len(l)==1:return str(data[l[0]])
   n=len(l)//2
   return '(if i < '+str(l[n])+' then '+tree(l[:n])+' else '+tree(l[n:])+')'
  emit('  '+tree(list(range(81))))
 for name,data,ty in [('p',pot,'Nat'),('mark',marks,'Nat'),('a',A,'List Nat'),('b',B,'List Nat')]:fn(name,data,ty)
 emit('''def valid (i : Nat) : Bool :=
  ok 12 (a i) p (p i) (mark i) && ok 36 (b i) p (p i) (mark i) &&
  mark i ≤ 1 && p i ≤ 27610188
theorem certificate : (List.range 81).all valid = true := by decide +kernel
theorem rows (i : Nat) (hi : i < 81) :
    ok 12 (a i) p (p i) (mark i) = true ∧ ok 36 (b i) p (p i) (mark i) = true ∧
    mark i ≤ 1 ∧ p i ≤ 27610188 := by
  have h := List.all_eq_true.mp certificate i (List.mem_range.mpr hi)
  simp only [valid,Bool.and_eq_true,decide_eq_true_eq] at h
  exact ⟨h.1.1.1,h.1.1.2,h.1.2,h.2⟩
end Nine''')
