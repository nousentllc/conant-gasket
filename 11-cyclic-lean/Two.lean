import Synth

/-! Direct two-axis calculation in Raw.sweep. The calculation retains
all eighteen arbitrary input Booleans and normalizes only XOR identities.
Field name 0 denotes field 2, whose order (2,2) is the fixed corner. -/
namespace Gasket.Two
open Gasket Gasket.Settlement Gasket.SeedProof Gasket.SeedProof.Raw

structure Table where
  b000 : Bool
  b001 : Bool
  b002 : Bool
  b010 : Bool
  b011 : Bool
  b012 : Bool
  b020 : Bool
  b021 : Bool
  b022 : Bool
  b100 : Bool
  b101 : Bool
  b102 : Bool
  b110 : Bool
  b111 : Bool
  b112 : Bool
  b120 : Bool
  b121 : Bool
  b122 : Bool

def read (x : Table) : Space (Coord 2) := fun q =>
  match decide (q.1 = 0), q.2 0, q.2 1 with
  | true, .zero, .zero => x.b000
  | true, .zero, .one => x.b001
  | true, .zero, .two => x.b002
  | true, .one, .zero => x.b010
  | true, .one, .one => x.b011
  | true, .one, .two => x.b012
  | true, .two, .zero => x.b020
  | true, .two, .one => x.b021
  | true, .two, .two => x.b022
  | false, .zero, .zero => x.b100
  | false, .zero, .one => x.b101
  | false, .zero, .two => x.b102
  | false, .one, .zero => x.b110
  | false, .one, .one => x.b111
  | false, .one, .two => x.b112
  | false, .two, .zero => x.b120
  | false, .two, .one => x.b121
  | false, .two, .two => x.b122

def pair {A : Type} (x y : A) (i : Fin 2) : A := if i = 0 then x else y

theorem pair_ext {A : Type} (g : Fin 2 → A) : pair (g 0) (g 1) = g := by
  funext i
  revert i
  rw [Fin.forall_fin_two]
  exact ⟨rfl,rfl⟩

def tab (s : Space (Coord 2)) : Table :=
  ⟨s (0,pair .zero .zero), s (0,pair .zero .one), s (0,pair .zero .two),
   s (0,pair .one .zero), s (0,pair .one .one), s (0,pair .one .two),
   s (0,pair .two .zero), s (0,pair .two .one), s (0,pair .two .two),
   s (1,pair .zero .zero), s (1,pair .zero .one), s (1,pair .zero .two),
   s (1,pair .one .zero), s (1,pair .one .one), s (1,pair .one .two),
   s (1,pair .two .zero), s (1,pair .two .one), s (1,pair .two .two)⟩

theorem read_tab (s : Space (Coord 2)) : read (tab s) = s := by
  funext ⟨i,y⟩
  have h := pair_ext y
  have fi : i = 0 ∨ i = 1 := by omega
  rcases fi with rfl | rfl <;> cases ha : y 0 <;> cases hb : y 1 <;>
    simp only [ha,hb] at h <;> simp [read,tab,ha,hb,h]

def axis0 (d : Bool) (x : Table) : Table :=
  ⟨x.b000, x.b001, x.b002,
   (d && x.b000), (d && x.b001), (d && x.b002),
   x.b010, x.b011, x.b012,
   x.b100 ^^ ((d && x.b000) ^^ x.b010), x.b101 ^^ ((d && x.b001) ^^ x.b011), x.b102 ^^ ((d && x.b002) ^^ x.b012),
   (d && x.b100) ^^ (!d && x.b010), (d && x.b101) ^^ (!d && x.b011), (d && x.b102) ^^ (!d && x.b012),
   x.b110 ^^ ((d && x.b010) ^^ x.b020), x.b111 ^^ ((d && x.b011) ^^ x.b021), x.b112 ^^ ((d && x.b012) ^^ x.b022)⟩

theorem step0 (d : Bool) (x : Table) :
    Raw.axis 2 0 d (read x) = read (axis0 d x) := by
  funext ⟨i,y⟩
  have fi : i = 0 ∨ i = 1 := by omega
  rcases fi with rfl | rfl <;> cases ha : y 0 <;> cases hb : y 1 <;>
    simp [Raw.axis,read,axis0,copy,adv,stamp,inc,ha,hb]

def axis1 (d : Bool) (x : Table) : Table :=
  ⟨x.b000 ^^ ((d && x.b100) ^^ x.b101), (d && x.b000) ^^ (!d && x.b101), x.b001 ^^ ((d && x.b101) ^^ x.b102),
   x.b010 ^^ ((d && x.b110) ^^ x.b111), (d && x.b010) ^^ (!d && x.b111), x.b011 ^^ ((d && x.b111) ^^ x.b112),
   x.b020 ^^ ((d && x.b120) ^^ x.b121), (d && x.b020) ^^ (!d && x.b121), x.b021 ^^ ((d && x.b121) ^^ x.b122),
   x.b100, (d && x.b100), x.b101,
   x.b110, (d && x.b110), x.b111,
   x.b120, (d && x.b120), x.b121⟩

theorem step1 (d : Bool) (x : Table) :
    Raw.axis 2 1 d (read x) = read (axis1 d x) := by
  funext ⟨i,y⟩
  have fi : i = 0 ∨ i = 1 := by omega
  rcases fi with rfl | rfl <;> cases ha : y 0 <;> cases hb : y 1 <;>
    simp [Raw.axis,read,axis1,copy,adv,stamp,inc,ha,hb]

def frame : Table :=
  ⟨true, false, false,
   false, false, false,
   false, false, false,
   true, false, false,
   false, false, false,
   false, false, false⟩

def last (b : Bool) : Table :=
  ⟨false, false, false,
   false, false, false,
   false, false, b,
   false, false, false,
   false, false, false,
   false, false, false⟩

theorem frame_eq : read frame = Raw.constants allv := by
  funext ⟨i,y⟩
  have fi : i = 0 ∨ i = 1 := by omega
  rcases fi with rfl | rfl <;> cases ha : y 0 <;> cases hb : y 1 <;>
    simp [read,frame,ha,hb,Raw.constants,allv,Fin.forall_fin_two]

theorem end_false : read (last false) = nilv := by
  funext ⟨i,y⟩
  cases h : decide (i = 0) <;> cases ha : y 0 <;> cases hb : y 1 <;>
    simp only [read,last,nilv,h,ha,hb]

theorem end_true : read (last true) = Raw.corner 2 := by
  funext ⟨i,y⟩
  unfold Raw.corner
  rw [Raw.val]
  have fi : i = 0 ∨ i = 1 := by omega
  rcases fi with rfl | rfl <;> cases ha : y 0 <;> cases hb : y 1 <;>
    simp [read,last,ha,hb,entry,Fin.forall_fin_two]

def step (e : Vec 2) (x : Table) := axis1 (e 1) (axis0 (e 0) x)

theorem step_eq (e : Vec 2) (x : Table) :
    Raw.sweep e (read x) = read (step e x) := by
  change Raw.axis 2 1 (e 1) (Raw.axis 2 0 (e 0) (read x)) = _
  rw [step0,step1]
  rfl

def word : Word 2 :=
  [pair true false, pair true true, pair true false, pair false true,
   pair false false, pair true false, pair false false, pair false false]

def evaluate (w : Word 2) (x : Table) := w.foldl (fun y d => step d y) x

theorem evaluate_eq (w : Word 2) (x : Table) :
    run Raw.sweep w (read x) = read (evaluate w x) := by
  induction w generalizing x with
  | nil => rfl
  | cons e w ih =>
    change run Raw.sweep w (Raw.sweep e (read x)) = read (evaluate w (step e x))
    rw [step_eq,ih]

theorem twice (a b : Bool) : (a ^^ (a ^^ b)) = b := by
  rw [← Bool.xor_assoc,Bool.xor_self,Bool.false_xor]

def coefficient (x : Table) := x.b000 ^^ x.b001 ^^ x.b010 ^^ x.b012 ^^ x.b021 ^^ x.b022 ^^ x.b100 ^^ x.b101 ^^ x.b102 ^^ x.b111 ^^ x.b112

set_option maxHeartbeats 2000000 in
theorem reduce (x : Table) : evaluate word x = last (coefficient x) := by
  simp only [evaluate,word,List.foldl_cons,List.foldl_nil,step,pair,axis0,axis1,last,coefficient,
    show (1 : Fin 2) ≠ 0 by decide,ite_true,ite_false,
    Bool.not_false,Bool.not_true,Bool.true_and,Bool.false_and,Bool.false_xor,
    Bool.xor_assoc,Bool.xor_left_comm,Bool.xor_comm,Bool.xor_self,twice]

/-- The exact surviving coefficient of the eight-sweep word on any input. -/
theorem functional (s : Space (Coord 2)) :
    run Raw.sweep word s = read (last (coefficient (tab s))) := by
  conv => lhs; rw [← read_tab s]
  rw [evaluate_eq,reduce]

theorem fixed_corner (w : Word 2) : run Raw.sweep w (Raw.corner 2) = Raw.corner 2 := by
  induction w with
  | nil => rfl
  | cons e w ih =>
    change run Raw.sweep w (Raw.sweep e (Raw.corner 2)) = Raw.corner 2
    rw [Raw.fixes,ih]

theorem main : ∃ w : Word 2,
    (∀ s, run Raw.sweep w s = nilv ∨ run Raw.sweep w s = Raw.corner 2) ∧
    (∃ p, run Raw.sweep (p ++ w) (Raw.constants allv) = nilv) ∧
    ∃ p, run Raw.sweep (p ++ w) (Raw.constants allv) = Raw.corner 2 := by
  refine ⟨word,?_,⟨[pair false false],?_⟩,⟨[pair false true],?_⟩⟩
  · intro s
    rw [functional]
    cases coefficient (tab s)
    · exact .inl end_false
    · exact .inr end_true
  · rw [cat,← frame_eq,evaluate_eq,evaluate_eq,reduce]
    exact end_false
  · rw [cat,← frame_eq,evaluate_eq,evaluate_eq,reduce]
    exact end_true
end Gasket.Two

