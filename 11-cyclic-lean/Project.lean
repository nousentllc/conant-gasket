import Seed
import Pulses

/-! Compatibility of the concrete forward jet walk with the binary quotient.
The model parameter of Axis only supplies the typing of its data. No
assumption about the full or quotient sweep of that model is used. -/
namespace Gasket.Project
open Gasket Gasket.Settlement Gasket.SeedProof Gasket.Pulses Gasket.High
open Gasket.High.Face

variable {n : Nat} {I J L : Type} {M : Model n J L}

/-- Quotient coordinates on a basis tensor. -/
def bits (n : Nat) (x : Faces) : Vec n := fun i => decide (x i.val = v)
def image (R : Axis M) (i : Fin n) (x : Faces) : Space L :=
  if ∀ j : Fin n, x j.val ≠ t then R.atom i (bits n x) else nilv

theorem src (i j : Fin n) : inc n i.val = j.val ↔ i = Raw.pred j := by
  rw [← Fin.val_inj]
  unfold inc Raw.pred
  simp only
  split <;> split <;> omega

theorem kill (R : Axis M) (i j : Fin n) (x : Faces) :
    image R i (put x j.val t) = nilv := by
  unfold image
  rw [ite_eq_right (by intro h; exact h j (by simp [put]))]

theorem overwrite (R : Axis M) (i j : Fin n) (x : Faces) (d : Bool)
    (h : x j.val ≠ t) :
    image R i (put x j.val (if d then v else a)) =
      if ∀ k : Fin n, x k.val ≠ t then R.atom i (write (bits n x) j d) else nilv := by
  have iff : (∀ k : Fin n, put x j.val (if d then v else a) k.val ≠ t) ↔
      ∀ k : Fin n, x k.val ≠ t := by
    constructor
    · intro g k
      by_cases e : k = j
      · subst k; exact h
      · simpa [put,Fin.val_inj,e] using g k
    · intro g k
      by_cases e : k = j
      · subst k; cases d <;> simp [put]
      · simpa [put,Fin.val_inj,e] using g k
  have bit_eq : bits n (put x j.val (if d then v else a)) = write (bits n x) j d := by
    funext k
    by_cases e : k = j <;> cases d <;> simp [write,bits,put,e,Fin.val_inj]
  simp only [image,iff,bit_eq]

def visit (d : Nat → Bool) (j : Fin n) : Visit n := ⟨Raw.pred j,j,d j.val⟩

theorem axis (R : Axis M) (f : EndVal L)
    (proj : ∀ i : Fin n, ∀ x, f (inc n i.val) x = image R i x)
    (d : Nat → Bool) (j i : Fin n) (x : Faces) :
    walk n d f 1 j.val (inc n i.val) x = R.step (visit d j) (f (inc n i.val) x) := by
  cases hx : x j.val with
  | t =>
    have no : ¬∀ k : Fin n, x k.val ≠ t := fun g => g j hx
    simp [walk,hx,proj,image,no,(R.lin _).zero]
  | a =>
    simp only [walk,hx,proj,overwrite R i j x (d j.val) (by simp [hx])]
    by_cases ok : ∀ k : Fin n, x k.val ≠ t
    · simp [image,ok,R.rule,visit,src,show bits n x j = false by simp [bits,hx]]
    · simp [image,ok,(R.lin _).zero]
  | v =>
    simp only [walk,hx,proj,overwrite R i j x (d j.val) (by simp [hx]),kill,add_nil]
    by_cases ok : ∀ k : Fin n, x k.val ≠ t
    · cases he : d j.val <;> simp only [ite_true,Bool.false_eq_true,ite_false,kill] <;>
        simp [he,image,ok,R.rule,visit,src,show bits n x j = true by simp [bits,hx]]
    · cases d j.val <;> simp only [ite_true,Bool.false_eq_true,ite_false,kill] <;>
        simp [image,ok,(R.lin _).zero]

theorem index_list (n : Nat) : (List.finRange n).map Fin.val = List.range' 0 n := by
  rw [← List.range_eq_range']
  apply List.ext_getElem
  · simp
  · intros; simp

theorem segment (R : Axis M) (f : EndVal L)
    (proj : ∀ i : Fin n, ∀ x, f (inc n i.val) x = image R i x)
    (d : Nat → Bool) (js : List (Fin n)) (j r : Nat)
    (order : js.map Fin.val = List.range' j r) (i : Fin n) (x : Faces) :
    walk n d f r j (inc n i.val) x = act R (js.map (visit d)) (f (inc n i.val) x) := by
  induction js generalizing j r i x with
  | nil =>
    cases r with
    | zero => rfl
    | succ r => simp [List.range'_succ] at order
  | cons a as ih =>
    cases r with
    | zero => simp at order
    | succ r =>
      simp only [List.map_cons,List.range'_succ,List.cons.injEq] at order
      obtain ⟨rfl,rest⟩ := order
      rw [List.map_cons,act,← axis R f proj d a i x,linear_walk (g:=act R (as.map (visit d))) (act_lin R _)]
      have sub (k : Fin n) (y : Faces) := ih _ _ rest k y
      cases hx : x a.val <;> simp only [walk,hx,sub]

theorem map_walk (P : Space I → Space L) (lin : Linear P) (d : Nat → Bool)
    (f : EndVal I) (r j k : Nat) (x : Faces) :
    P (walk n d f r j k x) = walk n d (fun l y => P (f l y)) r j k x := by
  induction r generalizing j k x with
  | zero => rfl
  | succ r ih =>
    cases hx : x j <;> simp only [walk,hx,lin _ _,apply_ite P,lin.zero,ih]

/-- Arbitrary linear projection agreeing with the bit rule on each basis
tensor. The full and low operators need no prior compatibility assumption. -/
theorem walk_act (R : Axis M) (P : Space I → Space L) (lin : Linear P)
    (enc : State → Space I)
    (proj : ∀ i : Fin n, ∀ x, P (E enc n (inc n i.val) x) =
      if ∀ j : Fin n, x j.val ≠ t then R.atom i (fun j => decide (x j.val = v)) else nilv)
    (d : Nat → Bool) (i : Fin n) (x : Faces) :
    P (walk n d (E enc n) n 0 (inc n i.val) x) =
      act R ((List.finRange n).map (fun j => ⟨Raw.pred j,j,d j.val⟩))
        (P (E enc n (inc n i.val) x)) := by
  rw [map_walk P lin]
  exact segment R (fun k y => P (E enc n k y)) proj d _ _ _ (index_list n) i x


/-- The coordinate walk needs no full model, including no factor axiom. -/
theorem raw_forward (d : Nat → Bool) (r j : Nat) (len : j+r ≤ n)
    (k : Nat) (x : Faces) :
    visitRun (Raw.axis n) d r j (E (Raw.tensor n) n k x) =
      walk n d (E (Raw.tensor n) n) r j k x := by
  induction r generalizing j k x with
  | zero => rfl
  | succ r ih =>
    rw [visitRun,Raw.axis_tensor j (by omega),
      linear_walk (Raw.linear_run d r (j+1) (by omega))]
    cases hx : x j <;> simp only [walk,hx,ih (j+1) (by omega)]

theorem raw_act (R : Axis M) (P : Space (Raw.Coord n) → Space L) (lin : Linear P)
    (proj : ∀ i : Fin n, ∀ x, P (E (Raw.tensor n) n (inc n i.val) x) =
      if ∀ j : Fin n, x j.val ≠ t then R.atom i (fun j => decide (x j.val = v)) else nilv)
    (e : Vec n) (i : Fin n) (x : Faces) :
    P (Raw.sweep e (E (Raw.tensor n) n (inc n i.val) x)) =
      act R ((List.finRange n).map (fun j => ⟨Raw.pred j,j,e j⟩))
        (P (E (Raw.tensor n) n (inc n i.val) x)) := by
  unfold Raw.sweep
  rw [raw_forward _ _ _ (by omega),walk_act R P lin (Raw.tensor n) proj]
  simp

end Gasket.Project
