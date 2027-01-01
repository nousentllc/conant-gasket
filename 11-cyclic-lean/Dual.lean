import Canonical
import Seed

/-! Dual linear forms that extract the a,v coefficients of a raw tensor. -/
namespace Gasket.Dual
open Gasket.Settlement Gasket.SeedProof Gasket.High Gasket.High.Face
open Raw.Order
open scoped Gasket.Canonical
variable {n : Nat}

/-- The raw field label is the next eligible axis. -/
def wait (i : Fin n) : Fin n := ⟨inc n i.val, by unfold inc; split <;> omega⟩

/-- Apply the desired dual form on the first r axes, leaving the other
orders at y. For a read rows 0 xor 1. For v read row 1. -/
def read (u : Space (Raw.Coord n)) (p : Canonical.Coord n) :
    Nat → (Fin n → Raw.Order) → Bool
  | 0, y => u (wait p.1,y)
  | r+1, y =>
    if h : r < n then
      let j : Fin n := ⟨r,h⟩
      let oneRow := read u p r (Raw.stamp y j one)
      if p.2 j then oneRow else read u p r (Raw.stamp y j zero) ^^ oneRow
    else read u p r y

def project (u : Space (Raw.Coord n)) (p : Canonical.Coord n) : Bool :=
  read u p n (fun _ => zero)

theorem read_add (x y : Space (Raw.Coord n)) (p : Canonical.Coord n) (r : Nat)
    (z : Fin n → Raw.Order) :
    read (add x y) p r z = (read x p r z ^^ read y p r z) := by
  induction r generalizing z with
  | zero => rfl
  | succ r ih =>
    by_cases h : r < n
    · cases b : p.2 ⟨r,h⟩ <;> simp [read,h,b,ih,Bool.xor_comm,Bool.xor_left_comm]
    · simp [read,h,ih]

theorem linear : Linear (@project n) := by
  intro x y
  funext p
  exact read_add x y p _ _

def matchesBit (f : Face) (b : Bool) := f ≠ t ∧ b = decide (f = v)
instance (f : Face) (b : Bool) : Decidable (matchesBit f b) := by
  unfold matchesBit
  infer_instance

def test (x : Faces) (z : Vec n) (r : Nat) (y : Fin n → Raw.Order) (j : Fin n) : Bool :=
  if j.val < r then decide (matchesBit (x j.val) (z j)) else Raw.entry (x j.val) (y j)

def ok (i k : Fin n) (x : Faces) (z : Vec n) (r : Nat) (y : Fin n → Raw.Order) : Bool :=
  decide (k = i ∧ ∀ j, test x z r y j = true)

def other (i k : Fin n) (x : Faces) (z : Vec n) (j : Fin n) (y : Fin n → Raw.Order) : Bool :=
  decide (k = i ∧ ∀ a, a ≠ j → test x z j.val y a = true)

theorem before (i k : Fin n) (x : Faces) (z : Vec n) (j : Fin n) (y : Fin n → Raw.Order)
    (b : Raw.Order) :
    ok i k x z j.val (Raw.stamp y j b) =
      (other i k x z j y && Raw.entry (x j.val) b) := by
  apply Bool.eq_iff_iff.mpr
  simp only [ok,other,Bool.and_eq_true,decide_eq_true_eq]
  constructor
  · rintro ⟨h,g⟩
    refine ⟨⟨h,?_⟩,?_⟩
    · intro a ne
      simpa [test,Raw.stamp,ne] using g a
    · simpa [test,Raw.stamp] using g j
  · rintro ⟨⟨h,g⟩,f⟩
    refine ⟨h,?_⟩
    intro a
    by_cases eq : a = j
    · subst a; simp [test,Raw.stamp,f]
    · simpa [test,Raw.stamp,eq] using g a eq

theorem after_axis (i k : Fin n) (x : Faces) (z : Vec n) (j : Fin n)
    (y : Fin n → Raw.Order) :
    ok i k x z (j.val+1) y =
      (other i k x z j y && decide (matchesBit (x j.val) (z j))) := by
  have same (a : Fin n) (ne : a ≠ j) : test x z (j.val+1) y a = test x z j.val y a := by
    have h : a.val < j.val+1 ↔ a.val < j.val := by omega
    simp [test,h]
  apply Bool.eq_iff_iff.mpr
  simp only [ok,other,Bool.and_eq_true,decide_eq_true_eq]
  constructor
  · rintro ⟨h,g⟩
    exact ⟨⟨h,fun a ne => by rw [← same a ne]; exact g a⟩,by simpa [test] using g j⟩
  · rintro ⟨⟨h,g⟩,f⟩
    refine ⟨h,?_⟩
    intro a
    by_cases eq : a = j
    · subst a; simp [test,f]
    · rw [same a eq]; exact g a eq

theorem wait_inj (i k : Fin n) : inc n i.val = inc n k.val ↔ k = i := by
  rw [← Fin.val_inj]
  unfold inc
  split <;> split <;> omega

theorem read_atom (i k : Fin n) (x : Faces) (z : Vec n) (r : Nat) (hr : r ≤ n)
    (y : Fin n → Raw.Order) :
    read (E (Raw.tensor n) n (inc n i.val) x) (k,z) r y = ok i k x z r y := by
  induction r generalizing y with
  | zero =>
    rw [read,Raw.val]
    simp [wait,ok,test,wait_inj]
  | succ r ih =>
    let j : Fin n := ⟨r,hr⟩
    have base (b : Raw.Order) :=
      (ih (by omega) (Raw.stamp y j b)).trans (before i k x z j y b)
    have goal := after_axis i k x z j y
    rw [goal,read]
    have hr' : r < n := hr
    simp only [hr',dite_true]
    change (if z j then read _ (k,z) r (Raw.stamp y j one)
      else read _ (k,z) r (Raw.stamp y j zero) ^^ read _ (k,z) r (Raw.stamp y j one)) = _
    rw [base,base]
    cases other i k x z j y <;> cases x j.val <;> cases z j <;> decide

theorem proj (i : Fin n) (x : Faces) :
    project (E (Raw.tensor n) n (inc n i.val) x) =
      if ∀ j : Fin n, x j.val ≠ t then
        Canonical.atom i (fun j => decide (x j.val = v)) else nilv := by
  funext ⟨k,z⟩
  unfold project
  rw [read_atom i k x z n (by omega)]
  have eq : (∀ j, test x z n (fun _ => zero) j = true) ↔
      (∀ j : Fin n, x j.val ≠ t) ∧ z = fun j => decide (x j.val = v) := by
    simp only [test,Fin.isLt,ite_true,decide_eq_true_eq,matchesBit]
    exact ⟨fun h => ⟨fun j => (h j).1,funext fun j => (h j).2⟩,
      fun ⟨h,e⟩ j => ⟨h j,congrFun e j⟩⟩
  split <;> rename_i h <;> simp [ok,eq,h,Canonical.atom,nilv]

theorem project_unit (i : Fin n) :
    project (Raw.constants (unit i)) = Canonical.constants (unit i) := by
  have eq : (fun j : Fin n => decide (inc n j.val = inc n i.val)) = unit i := by
    funext j
    simp [unit,wait_inj,eq_comm]
  have h := proj i (fun _ => a)
  rw [Raw.const,eq] at h
  simpa [nilv] using h.trans (by
    rw [ite_eq_left (by simp)]
    exact Canonical.columns i : _ = Canonical.constants (unit i))

theorem project_constants (x : Vec n) :
    project (Raw.constants x) = Canonical.constants x := by
  rw [← Bands.units x,Bands.hom _ (Raw.kLin _),Bands.hom _ linear,
    Bands.hom _ (Canonical.constants_lin _)]
  apply congrArg Bands.total
  funext i
  rw [(Raw.kLin n).scale,linear.scale,project_unit,(Canonical.constants_lin n).scale]

end Gasket.Dual
