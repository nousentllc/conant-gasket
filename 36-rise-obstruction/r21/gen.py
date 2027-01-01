from replay import *
f=open('R21Witness.lean','w')
def say(s):print(s,file=f)
say('''import Formula
namespace R21
set_option maxHeartbeats 16000000
set_option maxRecDepth 8192
def edge (f : Bool) (a b : Cal.Matrix) : Prop :=
  ∀ i j : Fin 6, (Cal.letter false f a i j - b i j) % 16 = 0
instance (f : Bool) (a b : Cal.Matrix) : Decidable (edge f a b) := by unfold edge; infer_instance
def level (a : Cal.Matrix) (s : ℕ) : Prop :=
  (∀ i j : Fin 6, a i j % (2^s) = 0) ∧ (∃ i j : Fin 6, a i j % (2^(s+1)) ≠ 0)
instance (a : Cal.Matrix) (s : ℕ) : Decidable (level a s) := by unfold level; infer_instance
''')
for tag,w in [('C','01'),('FC','001'),('RC','001')]:
 z=load(json.load(open('core.json'))[tag][w])
 for j,d in enumerate(w+'!'):
  name=tag+str(j)
  say(f'def {name} : ℕ → ℕ → ℤ')
  for i in np.flatnonzero(z%16):
   a,b=D[i];assert max(a,b)<6
   say(f'  | {a}, {b} => {z[i]%16}')
  say('  | _, _ => 0')
  if j:say(f'theorem step{name} : edge {str(w[j-1]=="1").lower()} {tag}{j-1} {name} := by decide +kernel')
  s=min(map(val,z))
  if s<4:say(f'theorem depth{name} : level {name} {s} := by decide +kernel')
  else:say(f'theorem zero{name} : ∀ i j : Fin 6, {name} i j = 0 := by decide +kernel')
  if d!='!':z=A[int(d)]@z%M
