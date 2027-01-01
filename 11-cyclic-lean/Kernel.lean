import Seed
import Lift
import Synth

/-!
# The kernel of the binary quotient

Choose the a,v tensor representative of each quotient coordinate, and
extend this choice linearly. On any raw generator the difference between
the identity and this lift of the projection is either zero or the same
generator, now known to contain t. The raw spanning theorem extends
the decomposition to every vector.
-/
namespace Gasket.Kernel
open Gasket Gasket.High Gasket.High.Face Gasket.Settlement Gasket.SeedProof
open Gasket.SeedProof.Raw

variable {n : Nat} {I J : Type}

private theorem swap (x y z w : Space I) :
    add (add x y) (add z w) = add (add x z) (add y w) := by
  funext i
  simp [add,Bool.xor_comm,Bool.xor_left_comm]

private theorem assoc (x y z : Space I) : add x (add y z) = add (add x y) z := by
  funext i
  simp [add]

private theorem join (enc : State → Space I) (xs ys : List State) :
    xorList enc (xs ++ ys) = add (xorList enc xs) (xorList enc ys) := by
  induction xs with
  | nil => simp [xorList]
  | cons s xs ih => simp only [List.cons_append,xorList,ih,assoc]

section
variable [DecidableEq I]

/-- Linear extension on a finite coordinate cover. Taking each index at
its last occurrence avoids any need for a non-repetition hypothesis. -/
def extend (f : I → Space J) : List I → Space I → Space J
  | [], _ => nilv
  | i :: is, x => if i ∈ is then extend f is x
      else add (mask (x i) (f i)) (extend f is x)

theorem extend_lin (f : I → Space J) (xs : List I) : Linear (extend f xs) := by
  induction xs with
  | nil => intro x y; simp [extend]
  | cons i is ih =>
    intro x y
    by_cases hi : i ∈ is
    · simpa [extend,hi] using ih x y
    have eq : mask (add x y i) (f i) = add (mask (x i) (f i)) (mask (y i) (f i)) := by
      change mask (x i ^^ y i) _ = _
      cases x i <;> cases y i <;> simp
    simp only [extend,hi,ite_false,eq,ih x y]
    exact swap _ _ _ _

theorem extend_delta (f : I → Space J) (xs : List I) (i : I) :
    extend f xs (fun p => decide (p = i)) = if i ∈ xs then f i else nilv := by
  induction xs with
  | nil => simp [extend]
  | cons a as ih =>
    by_cases e : a = i
    · subst a; by_cases hi : i ∈ as <;> simp [extend,hi,ih]
    · by_cases ha : a ∈ as <;> simp [extend,ha,ih,e,Ne.symm e]

end

abbrev Low (n : Nat) := Fin n × Vec n

/-- A decidable equality for the quotient index when none is in scope. -/
def lowEq (n : Nat) : DecidableEq (Low n) := by
  letI : DecidableEq (Vec n) :=
    fun x y => decidable_of_iff (∀ i, x i = y i) ⟨funext,fun e i => congrFun e i⟩
  exact inferInstanceAs (DecidableEq (Fin n × Vec n))

def cover (n : Nat) : List (Low n) :=
  (List.finRange n).flatMap (fun i => (bitTable n).map (fun x => (i,x)))

theorem complete (p : Low n) : p ∈ cover n := by
  exact List.mem_flatMap.mpr ⟨p.1,List.mem_finRange _,List.mem_map.mpr ⟨p.2,in_bitTable _,rfl⟩⟩

def representative (p : Low n) : Space (Coord n) :=
  E (tensor n) n (inc n p.1.val)
    (fun j => if hj : j < n then if p.2 ⟨j,hj⟩ then v else a else a)

theorem rep_eq (i : Fin n) (x : Faces) (ok : ∀ j : Fin n, x j.val ≠ t) :
    representative (i,fun j : Fin n => decide (x j.val = v)) =
    E (tensor n) n (inc n i.val) x := by
  unfold representative E pack
  congr 2
  apply List.map_congr_left
  intro j hj
  have lt := List.mem_range.mp hj
  have ne : x j ≠ t := ok ⟨j,lt⟩
  cases h : x j <;> simp_all

variable [DecidableEq (Low n)]
def sectionMap (n : Nat) [DecidableEq (Low n)] : Space (Low n) → Space (Coord n) :=
  extend representative (cover n)

theorem section_lin : Linear (sectionMap n) := extend_lin _ _

theorem section_tensor (i : Fin n) (x : Faces) (ok : ∀ j : Fin n, x j.val ≠ t) :
    sectionMap n (fun p => decide (p = (i,fun j : Fin n => decide (x j.val = v)))) =
    E (tensor n) n (inc n i.val) x := by
  rw [sectionMap,extend_delta,ite_eq_left (complete _),rep_eq i x ok]

/-- Lift the low part and express the remaining vector as an XOR of
generators with a second-order factor. -/
theorem decompose
    (P : Space (Coord n) → Space (Low n)) (lin : Linear P)
    (proj : ∀ i : Fin n, ∀ x, P (E (tensor n) n (inc n i.val) x) =
      if ∀ j : Fin n, x j.val ≠ t then
        (fun p => decide (p = (i,fun j : Fin n => decide (x j.val = v)))) else nilv)
    (s : Space (Coord n)) :
    ∃ xs, (∀ a ∈ xs, Mixed n a) ∧
      s = add (sectionMap n (P s)) (xorList (tensor n) xs) := by
  refine Synth.span (fun z => ∃ xs, (∀ a ∈ xs, Mixed n a) ∧
      z = add (sectionMap n (P z)) (xorList (tensor n) xs)) ?_ ?_ ?_ s
  · exact ⟨[],by simp,by simp [lin.zero,section_lin.zero,xorList]⟩
  · rintro x y ⟨xs,hx,ex⟩ ⟨ys,hy,ey⟩
    refine ⟨xs ++ ys,?_,?_⟩
    · intro z hz
      exact (List.mem_append.mp hz).elim (hx z) (hy z)
    · rw [lin x y,section_lin _ _,join,swap]
      rw [← ex,← ey]
  · intro k hk x
    let i := pred (⟨k,hk⟩ : Fin n)
    have eq : inc n i.val = k := by
      unfold inc i pred
      simp only
      split <;> split <;> omega
    have pr := proj i x
    rw [eq] at pr
    by_cases ok : ∀ j : Fin n, x j.val ≠ t
    · refine ⟨[],by simp,?_⟩
      rw [pr,ite_eq_left ok,section_tensor i x ok,eq,xorList,add_nil]
    · have witness : ∃ j : Fin n, x j.val = t := by
        apply Classical.byContradiction
        intro no
        exact ok (fun j e => no ⟨j,e⟩)
      obtain ⟨j,hj⟩ := witness
      refine ⟨[pack n k x],?_,?_⟩
      · intro z hz
        have e : z = pack n k x := by simpa using hz
        subst z
        refine ⟨List.mem_map.mpr ⟨j.val,List.mem_range.mpr j.isLt,hj⟩,by simp [pack],hk⟩
      · rw [pr,ite_eq_right ok,section_lin.zero,xorList,xorList,add_nil,nil_add]
        rfl

theorem kernel
    (P : Space (Coord n) → Space (Low n)) (lin : Linear P)
    (proj : ∀ i : Fin n, ∀ x, P (E (tensor n) n (inc n i.val) x) =
      if ∀ j : Fin n, x j.val ≠ t then
        (fun p => decide (p = (i,fun j : Fin n => decide (x j.val = v)))) else nilv)
    (s : Space (Coord n)) (zero : P s = nilv) :
    ∃ xs, (∀ a ∈ xs, Mixed n a) ∧ s = xorList (tensor n) xs := by
  obtain ⟨xs,hx,e⟩ := decompose P lin proj s
  rw [zero,section_lin.zero,nil_add] at e
  exact ⟨xs,hx,e⟩

/-- Each quotient vector is the projection of its chosen lift. -/
theorem project_section
    (P : Space (Coord n) → Space (Low n)) (lin : Linear P)
    (proj : ∀ i : Fin n, ∀ x, P (E (tensor n) n (inc n i.val) x) =
      if ∀ j : Fin n, x j.val ≠ t then
        (fun p => decide (p = (i,fun j : Fin n => decide (x j.val = v)))) else nilv)
    (q : Space (Low n)) : P (sectionMap n q) = q := by
  refine Synth.finite_span (fun y => P (sectionMap n y) = y)
    (by rw [section_lin.zero,lin.zero]) ?_ ?_ (cover n) q (fun p _ => complete p)
  · intro u v hu hv
    rw [section_lin _ _,lin _ _,hu,hv]
  · rintro ⟨i,b⟩
    let x : Faces := fun j => if hj : j < n then if b ⟨j,hj⟩ then v else a else a
    have ok : ∀ j : Fin n, x j.val ≠ t := by
      intro j; cases h : b j <;> simp [x,j.isLt,h]
    have bits : (fun j : Fin n => decide (x j.val = v)) = b := by
      funext j; cases h : b j <;> simp [x,j.isLt,h]
    have lift := section_tensor i x ok
    rw [bits] at lift
    have flip : (fun p : Low n => decide ((i,b) = p)) =
        (fun p : Low n => decide (p = (i,b))) := by
      funext p; simp [eq_comm]
    rw [flip,lift,proj,ite_eq_left ok,bits]

/-- Conversely every XOR of mixed generators lies in the kernel. -/
theorem kernel_iff
    (P : Space (Coord n) → Space (Low n)) (lin : Linear P)
    (proj : ∀ i : Fin n, ∀ x, P (E (tensor n) n (inc n i.val) x) =
      if ∀ j : Fin n, x j.val ≠ t then
        (fun p => decide (p = (i,fun j : Fin n => decide (x j.val = v)))) else nilv)
    (s : Space (Coord n)) :
    P s = nilv ↔ ∃ xs, (∀ a ∈ xs, Mixed n a) ∧ s = xorList (tensor n) xs := by
  refine ⟨kernel P lin proj s,?_⟩
  rintro ⟨xs,hx,rfl⟩
  induction xs with
  | nil => exact lin.zero
  | cons a xs ih =>
    obtain ⟨ma,rest⟩ := List.forall_mem_cons.mp hx
    rw [xorList,lin _ _,ih rest,add_nil]
    let x : Faces := fun i => a.axes[i]?.getD t
    let i := pred (⟨a.wait,ma.2.2⟩ : Fin n)
    have e : inc n i.val = a.wait := by
      have hk := ma.2.2
      unfold inc i pred
      simp only
      split <;> split <;> omega
    have rep : pack n (inc n i.val) x = a := by
      have eq : (List.range n).map x = a.axes := by
        apply List.ext_getElem
        · simp [ma.2.1]
        · intro j _ hj
          simp [x,hj]
      unfold pack
      rw [eq,e]
    have ht := ma.1
    rw [← rep] at ht
    simp [pack] at ht
    obtain ⟨j,lt,tj⟩ := ht
    rw [← rep]
    change P (E (tensor n) n (inc n i.val) x) = nilv
    rw [proj,ite_eq_right (by intro no; exact no ⟨j,lt⟩ tj)]

end Gasket.Kernel
