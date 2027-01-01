from word import *
def digit(d):return '('+','.join(['false','true'][e] for e in D[d])+')'
def address(w):return '['+','.join(map(digit,w))+']'
paths={}
for i in range(16):
 for d in [[],[0],[1],[2],[3]]:
  m=1<<i
  for a in d+W:
   paths[m,a]=act(m,a);m=paths[m,a]
  assert m==run(1<<i,W)
with open('R18Cert.lean','w') as f:
 def emit(t):print(t,file=f)
 emit('''import Formula
namespace R18
set_option maxHeartbeats 4000000
set_option maxRecDepth 4096
def mask (m i j : ℕ) : ℤ := if i < 4 ∧ j < 4 then 4*((m / 2^(4*i+j))%2 : ℕ) else 0
def OK (m : ℕ) (d : Bool × Bool) (n : ℕ) :=
  ∀ i j : Fin 4, (Cal.letter d.1 d.2 (mask m) i j - mask n i j) % 8 = 0
instance (m : ℕ) (d : Bool × Bool) (n : ℕ) : Decidable (OK m d n) := by unfold OK; infer_instance''')
 for (m,d),n in paths.items():
  emit(f'theorem c{m}_{d} : OK {m} {digit(d)} {n} := by decide +kernel')
def chain(m,w):
 if not w:return f'(done {m})'
 return f'(link c{m}_{w[0]} {chain(paths[m,w[0]],w[1:])})'
with open('R18Basis.lean','w') as f:
 emit('''import R18Block
open Reach Escape Page Ink MeasureTheory FloorBound Ladder Fast Six
namespace R18
noncomputable section
set_option maxHeartbeats 3000000
set_option maxRecDepth 4096''')
 for i in range(16):
  m=1<<i
  emit(f'theorem basis{i} (d : Digit) : ‖diff d (block {m})‖ ≤ dy 3 := by')
  emit('  rcases d with ⟨_|_,_|_⟩')
  for d in range(4):
   emit(f'  · exact diffOf {chain(m,[d]+W)} {chain(m,W)}')
 emit('''theorem basis (i : Fin 16) (d : Digit) : ‖diff d (block (2^i.val))‖ ≤ dy 3 := by
  fin_cases i''')
 for i in range(16):emit(f'  · exact basis{i} d')
 emit('''theorem rowMask : ∀ (i j a b : Fin 4),
    mask (2^(4*i.val+j.val)) a.val b.val = if a.val=i.val ∧ b.val=j.val then 4 else 0 := by decide +kernel
#print axioms R18.basis''')
