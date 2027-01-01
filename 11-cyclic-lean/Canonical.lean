import Pulses
import Bands

/-! Concrete quotient coordinates indexed by field and bit string. -/
namespace Gasket.Canonical
open Gasket.Settlement Gasket.Pulses

variable {n : Nat} {I : Type}

abbrev Coord (n : Nat) := Fin n × Vec n

scoped instance vecEq : DecidableEq (Vec n) :=
  fun x y => decidable_of_iff (∀ i, x i = y i) ⟨funext,fun e i => congrFun e i⟩

def atom (i : Fin n) (v : Vec n) (p : Coord n) : Bool := decide (p = (i,v))

def constants (x : Vec n) (p : Coord n) := if p.2 = nilv then x p.1 else false

def circ (n : Nat) := Bands.total (fun i : Fin n => atom i (Bands.upto i))

/-- At a copy output the overwritten input bit can have either value.
At an advance output the entire string is inherited from the predecessor. -/
def step (v : Visit n) (x : Space (Coord n)) (p : Coord n) : Bool :=
  (if p.2 v.dst = v.bit then
     x (p.1,write p.2 v.dst false) ^^ x (p.1,write p.2 v.dst true)
   else false) ^^
  (if p.1 = v.dst ∧ p.2 v.dst ≠ v.bit then x (v.src,p.2) else false)

theorem step_lin (v : Visit n) : Linear (step v) := by
  intro x y
  funext p
  by_cases b : p.2 v.dst = v.bit <;> by_cases i : p.1 = v.dst <;>
    simp [step,add,b,i,Bool.xor_comm,Bool.xor_left_comm]

theorem constants_lin (n : Nat) : Linear (@constants n) := by
  intro x y
  funext p
  by_cases e : p.2 = nilv <;> simp [constants,add,e]

theorem columns (i : Fin n) : atom i nilv = constants (unit i) := by
  funext ⟨j,v⟩
  by_cases e : v = nilv <;> simp [atom,constants,unit,e]

private theorem write_eq (x y : Vec n) (j : Fin n) (b c : Bool) (h : y j = b) :
    write y j c = x ↔ x j = c ∧ y = write x j b := by
  constructor
  · intro e
    subst x
    refine ⟨by simp [write],?_⟩
    funext k
    by_cases eq : k = j <;> simp [write,eq,h]
  · rintro ⟨u,rfl⟩
    funext k
    by_cases eq : k = j <;> simp [write,eq,u]

theorem step_atom (v : Visit n) (k : Fin n) (x : Vec n) :
    step v (atom k x) =
      add (atom k (write x v.dst v.bit))
        (if k = v.src ∧ x v.dst ≠ v.bit then atom v.dst x else nilv) := by
  funext ⟨i,y⟩
  have copy :
      (if y v.dst = v.bit then
        atom k x (i,write y v.dst false) ^^ atom k x (i,write y v.dst true)
       else false) = atom k (write x v.dst v.bit) (i,y) := by
    by_cases h : y v.dst = v.bit
    · rw [ite_eq_left h]
      cases hx : x v.dst <;>
        simp [atom,write_eq x y v.dst v.bit false h,write_eq x y v.dst v.bit true h,hx]
    · have ne : y ≠ write x v.dst v.bit := by
        intro eq
        subst y
        simp [write] at h
      simp [atom,h,ne]
  simp only [step,add,copy]
  by_cases e : y = x
  · subst y
    by_cases k' : k = v.src <;> by_cases f : x v.dst = v.bit <;>
      simp [atom,nilv,k',f,eq_comm]
  · split <;> split <;> simp [atom,nilv,e]

variable {M : Model n I (Coord n)}

def axis (C : M.C = constants) : Pulses.Axis M where
  atom := atom
  step := step
  lin := step_lin
  zero i := by rw [C]; exact columns i
  rule := step_atom

theorem circ_eval (i : Fin n) (x : Vec n) : circ n (i,x) = decide (x = Bands.upto i) := by
  let f := fun k (_ : Unit) => atom k (Bands.upto k) (i,x)
  have a := Bands.hom (fun s : Space (Coord n) => fun _ : Unit => s (i,x))
    (by intro u v; rfl) (fun k => atom k (Bands.upto k))
  have b := Bands.only f i (by intro k ne; funext; simp [f,atom,nilv,Ne.symm ne])
  exact (congrFun a ()).trans ((congrFun b ()).trans (by simp [f,atom]))

theorem upto_ne (i : Fin n) : Bands.upto i ≠ nilv := by
  intro e
  have h := congrFun e i
  simp [Bands.upto,nilv] at h

theorem independent (C : M.C = constants) (H : M.H = circ n) (hn : 0 < n) :
    ∀ x y b c, M.band x b = M.band y c → x = y ∧ b = c := by
  intro x y b c eq
  constructor
  · funext i
    have h := congrFun eq (i,nilv)
    simpa [Model.band,C,H,constants,mask,add,circ_eval,Ne.symm (upto_ne i)] using h
  · let i : Fin n := ⟨0,hn⟩
    have h := congrFun eq (i,Bands.upto i)
    simpa [Model.band,C,H,constants,mask,add,circ_eval,upto_ne i] using h

/-- Construct a support list. No distinctness assumption about the supplied
enumeration is needed since earlier repetitions are discarded. -/
private theorem support_list (s : Space (Coord n)) (u : List (Coord n)) :
    ∃ l : List (Coord n), ∀ p, Bands.sumL (fun q => atom q.1 q.2) l p =
      if p ∈ u then s p else false := by
  induction u with
  | nil => exact ⟨[],by intro p; simp [Bands.sumL,nilv]⟩
  | cons q u ih =>
    obtain ⟨l,h⟩ := ih
    by_cases he : q ∈ u
    · refine ⟨l,?_⟩
      intro p
      rw [h]
      by_cases e : p = q <;> simp [e,he]
    cases b : s q with
    | false =>
      refine ⟨l,?_⟩
      intro p
      rw [h]
      by_cases e : p = q <;> simp [e,b]
    | true =>
      refine ⟨q :: l,?_⟩
      intro p
      by_cases e : p = q <;> simp [Bands.sumL,add,h,atom,e,b,he]

theorem spans (s : Space (Coord n)) :
    ∃ l : List (Fin n × Vec n), s = Bands.sumL (fun p => atom p.1 p.2) l := by
  let u := (List.finRange n).flatMap (fun i => (bitTable n).map (fun v => (i,v)))
  obtain ⟨l,h⟩ := support_list s u
  refine ⟨l,?_⟩
  funext p
  have hp : p ∈ u := List.mem_flatMap.mpr ⟨p.1,by simp,
    List.mem_map.mpr ⟨p.2,in_bitTable p.2,rfl⟩⟩
  rw [h,ite_eq_left hp]

end Gasket.Canonical

