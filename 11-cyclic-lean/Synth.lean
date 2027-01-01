import Seed

/-! Synthesis in the raw moment space without a dimension count.
One-axis order-one deltas are v + a. We expand the axes in order and
then the finite coordinate support. -/
namespace Gasket.Synth
open Gasket.SeedProof Gasket.SeedProof.Raw Gasket.Settlement Gasket.High Gasket.High.Face

variable {n : Nat}
abbrev Factors (n : Nat) := Fin n → Order → Bool

def column (k : Fin n) (g : Factors n) (q : Coord n) : Bool :=
  decide (k = q.1 ∧ ∀ i, g i (q.2 i) = true)

def outside (k j : Fin n) (g : Factors n) (q : Coord n) : Bool :=
  decide (k = q.1 ∧ ∀ i, i ≠ j → g i (q.2 i) = true)

theorem split_axis (k j : Fin n) (g f : Factors n) (q : Coord n)
    (agree : ∀ i, i ≠ j → g i = f i) :
    column k g q = (outside k j f q && g j (q.2 j)) := by
  apply Bool.eq_iff_iff.mpr
  simp only [column,outside,decide_eq_true_eq,Bool.and_eq_true]
  constructor
  · rintro ⟨h,all⟩
    exact ⟨⟨h,fun i ne => by rw [← agree i ne]; exact all i⟩,all j⟩
  · rintro ⟨⟨h,others⟩,atj⟩
    refine ⟨h,fun i => ?_⟩
    by_cases e : i = j
    · subst i; exact atj
    · rw [agree i e]; exact others i e

/-- The first r axes are raw deltas. The rest are a,v,t columns. -/
def mix (p : Fin n → Order) (r : Nat) (x : Faces) : Factors n :=
  fun i => if i.val < r then (fun d => decide (p i = d)) else entry (x i.val)

theorem initial (p : Fin n → Order) (x : Faces) (k : Fin n) :
    column k (mix p 0 x) = E (tensor n) n k.val x := by
  funext ⟨l,y⟩
  rw [Raw.val]
  simp [column,mix,Fin.val_inj]

theorem previous (k j : Fin n) (p : Fin n → Order) (x : Faces) (u : Face) (q : Coord n) :
    column k (mix p j.val (put x j.val u)) q =
      (outside k j (mix p j.val x) q && entry u (q.2 j)) := by
  rw [split_axis k j _ (mix p j.val x)]
  · simp [mix,put]
  · intro i ne; simp [mix,put,Fin.val_inj,ne]

theorem next (k j : Fin n) (p : Fin n → Order) (x : Faces) (q : Coord n) :
    column k (mix p (j.val+1) x) q =
      (outside k j (mix p j.val x) q && decide (p j = q.2 j)) := by
  rw [split_axis k j _ (mix p j.val x)]
  · simp [mix]
  · intro i ne
    have h : i.val < j.val+1 ↔ i.val < j.val := by omega
    simp [mix,h]

theorem mixed (P : Space (Coord n) → Prop)
    (additive : ∀ x y, P x → P y → P (add x y))
    (atom : ∀ k, k < n → ∀ x, P (E (tensor n) n k x))
    (k : Fin n) (p : Fin n → Order) (r : Nat) (hr : r ≤ n) (x : Faces) :
    P (column k (mix p r x)) := by
  induction r generalizing x with
  | zero => rw [initial]; exact atom _ k.isLt x
  | succ r ih =>
    let j : Fin n := ⟨r,hr⟩
    let face := fun u => column k (mix p j.val (put x j.val u))
    have holds (u : Face) : P (face u) := ih (by omega) _
    change P (column k (mix p (j.val+1) x))
    cases eq : p j with
    | zero =>
      have id : column k (mix p (j.val+1) x) = face a := by
        funext q
        unfold face
        rw [next,previous,eq]
        cases q.2 j <;> rfl
      rw [id]; exact holds a
    | one =>
      have id : column k (mix p (j.val+1) x) = add (face v) (face a) := by
        funext q
        unfold face add
        rw [next,previous,previous,eq]
        cases outside k j (mix p j.val x) q <;> cases q.2 j <;> rfl
      rw [id]; exact additive _ _ (holds v) (holds a)
    | two =>
      have id : column k (mix p (j.val+1) x) = face t := by
        funext q
        unfold face
        rw [next,previous,eq]
        cases q.2 j <;> rfl
      rw [id]; exact holds t

def allOrders : (n : Nat) → List (Fin n → Order)
  | 0 => [Fin.elim0]
  | n+1 => [Order.zero,Order.one,Order.two].flatMap (fun z =>
      (allOrders n).map (fun f => Fin.cases (motive:=fun _ => Order) z f))

theorem orders_mem (x : Fin n → Order) : x ∈ allOrders n := by
  induction n with
  | zero =>
    have eq : x = Fin.elim0 := funext fun i => Fin.elim0 i
    simp [allOrders,eq]
  | succ n ih =>
    rw [allOrders,List.mem_flatMap]
    refine ⟨x 0,by cases x 0 <;> simp,List.mem_map.mpr ⟨fun i => x i.succ,ih _,?_⟩⟩
    funext i
    cases i using Fin.cases <;> simp

def coords (n : Nat) : List (Coord n) :=
  (List.finRange n).flatMap (fun k => (allOrders n).map (fun p => (k,p)))

theorem coords_mem (q : Coord n) : q ∈ coords n :=
  List.mem_flatMap.mpr ⟨q.1,List.mem_finRange _,List.mem_map.mpr ⟨q.2,orders_mem _,rfl⟩⟩

theorem finite_span {A : Type} [DecidableEq A] (P : Space A → Prop)
    (zero : P nilv) (additive : ∀ x y, P x → P y → P (add x y))
    (point : ∀ i : A, P (fun j => decide (i = j)))
    (l : List A) (s : Space A) (supp : ∀ i, s i = true → i ∈ l) : P s := by
  induction l generalizing s with
  | nil =>
    have eq : s = nilv := by
      funext i
      have ne := supp i
      simp at ne
      exact ne
    rw [eq]; exact zero
  | cons i l ih =>
    cases h : s i with
    | false =>
      apply ih
      intro j e
      exact (List.mem_cons.mp (supp j e)).resolve_left (by rintro rfl; simp [h] at e)
    | true =>
      let s' : Space A := fun j => if i = j then false else s j
      have p : P s' := by
        apply ih
        intro j e
        by_cases ne : i = j
        · simp [s',ne] at e
        · exact (List.mem_cons.mp (supp j (by simpa [s',ne] using e))).resolve_left (Ne.symm ne)
      have eq : s = add (fun j => decide (i = j)) s' := by
        funext j
        by_cases e : i = j
        · subst j; simp [s',add,h]
        · simp [s',add,e]
      rw [eq]; exact additive _ _ (point i) p

theorem span {n : Nat} (P : Space (Coord n) → Prop) (zero : P nilv)
    (additive : ∀ x y, P x → P y → P (add x y))
    (atom : ∀ k, k < n → ∀ x, P (E (tensor n) n k x))
    (s : Space (Coord n)) : P s := by
  classical
  refine finite_span P zero additive ?_ (coords n) s (fun i _ => coords_mem i)
  rintro ⟨k,p⟩
  have eq : (fun q : Coord n => decide ((k,p) = q)) =
      column k (mix p n (fun _ => a)) := by
    funext ⟨l,y⟩
    simp [column,mix,funext_iff]
  rw [eq]
  exact mixed P additive atom k p _ (Nat.le_refl _) _

end Gasket.Synth
