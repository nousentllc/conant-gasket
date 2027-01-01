"""Compile a finite witness table for R11's reduced binary state dynamics."""
from pathlib import Path
from itertools import product
def step(s,e,f):
    a,b,c,d,p,q=s
    u=(e&a)^c
    v=((1-e)&c)^p
    w=(e&b)^d
    z=((1-e)&d)^q
    return ((f&u)^w^a,((1-f)&w)^(f&a),(f&v)^z^c,((1-f)&z)^(f&c),u,f&u)
seed=(1,0,1,0,1,0)
seen={seed:[]}
todo=[seed]
for s in todo:
    for e,f in product(range(2),repeat=2):
        t=step(s,e,f)
        if t not in seen:
            seen[t]=seen[s]+[(e,f)]
            todo.append(t)
print(len(todo),max(map(len,seen.values())))
def bits(s):return '('+','.join(['false','true'][x] for x in s)+')'
def tab(it):return '[\n  '+',\n  '.join(it)+']\n'
Path('Census.lean').write_text('''import Decoder
namespace Grid
set_option maxRecDepth 8192
set_option maxHeartbeats 6000000
def roster : List SixBits := '''+tab(map(bits,todo))+'''
def tours : List (List (Bool × Bool)) := '''+tab('['+','.join(map(bits,w))+']' for w in seen.values())+'''
theorem censusSize : roster.length = 35 ∧ roster.Nodup := by decide +kernel
theorem certifyTours : tours.map (evolve seed) = roster := by decide +kernel
theorem closed : ∀ s ∈ roster, ∀ e f : Bool, nextBits e f s ∈ roster := by
  decide +kernel
theorem complete (s : SixBits) (hs : s ∈ roster) (u : List (Bool × Bool)) :
    evolve s u ∈ roster := by
  induction u generalizing s with
  | nil => exact hs
  | cons d u ih =>
    rcases d with ⟨e,f⟩
    exact ih _ (closed _ hs e f)
theorem reachable (s : SixBits) : (∃ u, evolve seed u = s) ↔ s ∈ roster := by
  constructor
  · rintro ⟨u,rfl⟩
    exact complete seed (by decide +kernel) u
  · intro h
    rw [← certifyTours] at h
    obtain ⟨u,_,hu⟩ := List.mem_map.mp h
    exact ⟨u,hu⟩
theorem decodedRange (s : SixBits) :
    (∃ u, decode (readings u) = s) ↔ s ∈ roster := by
  simp only [recoverAfter,reachable]
end Grid
''')
