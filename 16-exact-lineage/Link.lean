import Mono
namespace Atlas
open Gasket Gasket.Lineage
variable {c : Sample} {d i : Nat}

def digits (j : Nat) : Vec 3 := fun k => j.testBit (2-k.val)
def visit (c : Sample) (i j : Nat) := edge c.graph
    (edge c.graph (edge c.graph i (j.testBit 2)) (j.testBit 1)) (j.testBit 0)

structure Coupled (d : Nat) (c : Sample) : Prop where
  ok : witness c = true
  v : valid d c.graph = true
  q : good c.graph false c.types = true
  r : good c.graph true c.free = true

theorem forwardGrid : Coupled 1 D1.spec := ⟨D1.fit,D1.closed,D1.orderedOK,D1.freeOK⟩
theorem reverseGrid : Coupled 2 D2.spec := ⟨D2.fit,D2.closed,D2.orderedOK,D2.freeOK⟩

theorem follows (p : Coupled d c) (hi : i < c.graph.n) (e : Bool) :
    label c.types (edge c.graph i e) = child c.types (label c.types i) e := by
  have h := (localRow (d:=d) p.q hi).2.2.2
  cases e
  · exact congrArg Prod.fst h
  · exact congrArg Prod.snd h

theorem sweep (p : Coupled d c) (hi : i < c.graph.n) (h0 : tag c.graph i = 0) (j : Nat) :
    visit c i j < c.graph.n ∧ tag c.graph (visit c i j) = 0 ∧
    label c.types (visit c i j) = daughter c.types (label c.types i) j ∧
    (repr c.graph (visit c i j)).2 = sub (net d) (digits j) (repr c.graph i).2 3 := by
  have a := next p.v hi (j.testBit 2)
  have b := next p.v a.1 (j.testBit 1)
  have f := next p.v b.1 (j.testBit 0)
  refine ⟨f.1,?_,?_,?_⟩
  · change (repr c.graph (visit c i j)).1 = 0
    rw [visit,f.2,b.2,a.2,repr,h0]; simp [step]
  · rw [visit,follows p b.1,follows p a.1,follows p hi]; rfl
  · rw [visit,f.2,b.2,a.2,repr,h0]; rfl

def walk (c : Sample) (w : List Nat) (i : Nat) := w.foldl (daughter c.types) i

theorem address (p : Coupled d c) (w : List Nat) :
    ∃ i, i < c.graph.n ∧ tag c.graph i = 0 ∧
      label c.types i = walk c w 0 ∧
      (repr c.graph i).2 = low (Network.grid (net d) (w.map digits) (Grid.blank 3)) := by
  rw [path]
  suffices ∀ k, k < c.graph.n → tag c.graph k = 0 →
      ∃ i, i < c.graph.n ∧ tag c.graph i = 0 ∧
        label c.types i = walk c w (label c.types k) ∧
        (repr c.graph i).2 = follow (net d) (w.map digits) (repr c.graph k).2 by
    have e := origin p.v
    have h : tag c.graph 0 = 0 := congrArg Prod.fst e
    have t := this 0 (Nat.lt_of_lt_of_le (dimensions p.v).1 (dimensions p.v).2) h
    rw [(originOK p.ok).2.2,e] at t
    exact t
  induction w with
  | nil => exact fun k hk h => ⟨k,hk,h,rfl,rfl⟩
  | cons j w ih =>
    intro k hk h
    obtain ⟨a,b,e,u⟩ := sweep p hk h j
    have t := ih _ a b
    rw [e,u] at t
    exact t

theorem treeRecord (p : Coupled d c) (w z : List Nat) (b : Bool) :
    let cell := fun a : List Nat => (0,low (Network.grid (net d) (a.map digits) (Grid.blank 3)))
    (machine d).equivTree b (cell w) (cell z) ↔
      (if b then grouping c.graph c.types c.free (walk c w 0) else walk c w 0) =
      (if b then grouping c.graph c.types c.free (walk c z 0) else walk c z 0) := by
  obtain ⟨i,h,t,l,u⟩ := address p w
  obtain ⟨k,h',t',l',u'⟩ := address p z
  dsimp only
  rw [← u,← u',← l,← l',show (0,(repr c.graph i).2) = repr c.graph i from Prod.ext t.symm rfl,
    show (0,(repr c.graph k).2) = repr c.graph k from Prod.ext t'.symm rfl]
  cases b
  · exact classified p.v p.q h h'
  · rw [← tagProjection p.ok h t,← tagProjection p.ok h' t']
    exact classified p.v p.r h h'
end Atlas
