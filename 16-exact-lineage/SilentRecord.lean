import Link
namespace Atlas
open Gasket Gasket.Lineage
variable {c : Sample} {d i : Nat}

def dark (q : Types) (i : Nat) := ∀ w : List Nat, awake q (w.foldl (daughter q) i) = false
theorem quiet (p : witness c = true) (hi : i < c.types.width) : dark c.types i ↔ i = c.sink := by
  constructor
  · intro h
    by_cases e : i = c.sink
    · exact e
    let a := get 12 c.toRoot i
    have v := ((line p hi).2.2 e).2.1
    have b : awake c.types (flight c.types a 4 i) = false :=
      h [get 3 a 0,get 3 a 1,get 3 a 2,get 3 a 3]
    rw [v,(originOK p).2.1] at b
    contradiction
  · intro e w
    have r (k : Nat) : daughter c.types i k = i := by
      have a : daughter c.types i k = daughter c.types i (k%8) := by
        have t (j : Nat) (u : j < 3) : (k%8).testBit j = k.testBit j := by
          simpa only [decide_eq_true u,Bool.true_and] using (Nat.testBit_mod_two_pow k 3 j)
        unfold daughter
        rw [t 2 (by decide),t 1 (by decide),t 0 (by decide)]
      rw [a]
      exact ((line p hi).2.1 e).1 _ (member _ _ _ (Nat.mod_lt _ (by decide)))
    induction w with
    | nil => exact ((line p hi).2.1 e).2.1
    | cons k w ih => rw [List.foldl_cons,r]; exact ih

theorem observed (p : Coupled d c) (hi : i < c.graph.n) (h0 : tag c.graph i = 0) :
    awake c.types (label c.types i) = false ↔
    ∀ v : Vec 3, ∀ j : Fin 3, sub (net d) v (repr c.graph i).2 j.val j Settlement.nilv = false := by
  let k := fun a => edge c.graph i a
  have h (e : Bool) : k e < c.graph.n := (next p.v hi e).1
  have u := (localRow (d:=d) p.q hi).2.2.1
  have a (e : Bool) := (localRow (d:=d) p.q (h e)).2.2.1
  have b (e f : Bool) := (localRow (d:=d) p.q (next p.v (h e) f).1).2.2.1
  have r (e : Bool) : child c.types (label c.types i) e = label c.types (k e) :=
    (follows p hi e).symm
  have t (e f : Bool) : child c.types (label c.types (k e)) f = label c.types (edge c.graph (k e) f) :=
    (follows p (h e) f).symm
  have m (e : Bool) : repr c.graph (k e) = step d (repr c.graph i) e := (next p.v hi e).2
  have n (e f : Bool) := (next p.v (h e) f).2
  let y := (repr c.graph i).2
  let A := fun e => update (net d) 0 e y
  let B := fun e f => update (net d) 1 f (A e)
  have x : (repr c.graph i) = (0,y) := Prod.ext h0 rfl
  have u0 : (tint c.types (label c.types i)).2 = y 0 Settlement.nilv := by rw [u,x]; rfl
  have u1 (e) : (tint c.types (label c.types (k e))).2 = A e 1 Settlement.nilv := by rw [a,m,x]; rfl
  have u2 (e f) : (tint c.types (label c.types (edge c.graph (k e) f))).2 = B e f 2 Settlement.nilv := by
    rw [b,n,m,x]; rfl
  simp only [awake,r,t,u0,u1,u2,Bool.or_eq_false_iff]
  constructor
  · intro g v j
    rcases (show j = 0 ∨ j = 1 ∨ j = 2 by omega) with rfl|rfl|rfl
    · exact g.1.1.1.1.1.1
    · change A (v 0) 1 Settlement.nilv = false
      cases v 0
      · exact g.1.1.1.1.1.2
      · exact g.1.1.1.1.2
    · change B (v 0) (v 1) 2 Settlement.nilv = false
      cases v 0 <;> cases v 1
      · exact g.1.1.1.2
      · exact g.1.1.2
      · exact g.1.2
      · exact g.2
  · intro g
    exact ⟨⟨⟨⟨⟨⟨g (digits 0) 0,g (digits 0) 1⟩,g (digits 4) 1⟩,g (digits 0) 2⟩,
      g (digits 2) 2⟩,g (digits 4) 2⟩,g (digits 6) 2⟩

theorem digitOnto (v : Vec 3) : ∃ j : Nat, j < 8 ∧ digits j = v := by
  let j := 4*(v 0).toNat + 2*(v 1).toNat + (v 2).toNat
  refine ⟨j,?_,?_⟩
  · unfold j
    cases v 0 <;> cases v 1 <;> cases v 2 <;> decide
  · funext l
    unfold digits j
    rcases (show l = 0 ∨ l = 1 ∨ l = 2 by omega) with rfl|rfl|rfl <;>
      cases v 0 <;> cases v 1 <;> cases v 2 <;> decide

theorem sink (p : Coupled d c) (w : List Nat) :
    Network.silent (net d) 1 (Network.grid (net d) (w.map digits) (Grid.blank 3)) ↔
    walk c w 0 = c.sink := by
  obtain ⟨i,h,t,l,_⟩ := address p w
  have size : walk c w 0 < c.types.width := l ▸ (localRow (d:=d) p.q h).2.1.mpr t
  rw [← quiet p.ok size,permanence]
  have aux (z : List Nat) : awake c.types (z.foldl (daughter c.types) (walk c w 0)) = false ↔
      ∀ v : Vec 3, ∀ j : Fin 3, sub (net d) v (follow (net d) (z.map digits)
        (low (Network.grid (net d) (w.map digits) (Grid.blank 3)))) j.val j Settlement.nilv = false := by
    obtain ⟨k,r,s,b,u⟩ := address p (w++z)
    have a := observed p r s
    rw [b,u,path,List.map_append,follow,List.foldl_append,walk,List.foldl_append] at a
    rw [path]
    exact a
  constructor
  · exact fun v z => (aux z).mpr (v _)
  · intro e a
    have all (x : Settlement.Word 3) : ∃ z : List Nat, z.map digits = x := by
      induction x with
      | nil => exact ⟨[],rfl⟩
      | cons y x ih =>
        obtain ⟨k,_,rfl⟩ := digitOnto y
        obtain ⟨l,rfl⟩ := ih
        exact ⟨k::l,rfl⟩
    obtain ⟨z,rfl⟩ := all a
    exact (aux z).mp (e z)
end Atlas
