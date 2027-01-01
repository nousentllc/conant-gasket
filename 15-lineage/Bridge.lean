import Physical
namespace Gasket.Lineage
open Machine Network Settlement Sheet
variable {n : Nat}
abbrev Corners (n : Nat) := Fin n → Vec n → Bool

def low (s : Grid.Cell n) : Corners n := fun l y =>
  bit (Grid.observe s l (fun i => (y i).toNat))

def replace (y : Vec n) (j : Fin n) (b : Bool) : Vec n :=
  fun i => if i=j then b else y i

def update (g : Graph n) (j : Fin n) (e : Bool) (s : Corners n) : Corners n :=
  fun l y =>
    let z := replace y j false
    let v := replace y j true
    let copy := if y j then e && s l z else s l z
    let delta := if y j then (!e && s j v) else ((e && s j z) ^^ s j v)
    copy ^^ (bit (g j l) && delta)

theorem productBit (x y : Nat) : bit (x*y) = (bit x && bit y) := by
  unfold bit
  rcases Nat.mod_two_eq_zero_or_one x with a|a <;>
    rcases Nat.mod_two_eq_zero_or_one y with b|b <;> rw [Nat.mul_mod,a,b] <;> decide

theorem lowRow (b e r : Bool) (f : Jet) :
    bit (row b r.toNat e f) =
    if b then (if r then (!e && bit (f 1)) else ((e && bit (f 0)) ^^ bit (f 1)))
    else if r then e && bit (f 0) else bit (f 0) := by
  cases b <;> cases e <;> cases r <;>
    simp [row,shift,bit_add,Bool.xor_comm,Bool.xor_left_comm] <;> simp [bit] <;> grind

theorem physicalCut (g : Graph n) (j : Fin n) (e : Bool) (s : Grid.Cell n) :
    low (visitG g j e s) = update g j e (low s) := by
  funext l y
  have ht (b : Bool) : putAt (fun i => (y i).toNat) j b.toNat =
      (fun i => (replace y j b i).toNat) := by
    funext i; by_cases t : i=j <;> simp [putAt,replace,t]
  unfold low
  rw [exactStep,step,bit_add,productBit]
  simp only [lowRow,ite_true,Bool.false_eq_true,ite_false,
    show putAt (fun i => (y i).toNat) j 0 = _ from ht false,
    show putAt (fun i => (y i).toNat) j 1 = _ from ht true]
  rfl

def sub (g : Graph n) (d : Vec n) (s : Corners n) : Nat → Corners n
| 0 => s
| k+1 => if h : k<n then update g ⟨k,h⟩ (d ⟨k,h⟩) (sub g d s k) else s

def follow (g : Graph n) (w : Word n) (s : Corners n) :=
  w.foldl (fun x d => sub g d x n) s

theorem sweepPrefix (g : Graph n) (d : Vec n) (s : Grid.Cell n) (k : Nat) :
    low (prefixG g d s k) = sub g d (low s) k := by
  induction k with
  | zero => rfl
  | succ k ih => rw [prefixG,sub]; split <;> simp [physicalCut,ih]

theorem path (g : Graph n) (w : Word n) (s : Grid.Cell n) :
    low (grid g w s) = follow g w (low s) := by
  induction w generalizing s with
  | nil => rfl
  | cons d w ih =>
    change low (grid g w (prefixG g d s n)) = follow g w (sub g d (low s) n)
    rw [ih,sweepPrefix]

theorem start (l : Fin n) (y : Vec n) :
    low (Grid.blank n) l y = decide (∀ i, y i = false) := by
  simp [low,Grid.framed,frame,bit]
  split <;> simp_all

theorem readColor (g : Graph n) (w : Word n) (s : Grid.Cell n) (d : Vec n) (j : Fin n) :
    bit (Grid.color (prefixG g d (grid g w s) j.val) j) =
      sub g d (follow g w (low s)) j.val j nilv := by
  rw [← path,← sweepPrefix]
  exact congrArg bit (Grid.trivial_row _ _ _).symm

theorem permanence (g : Graph n) (s : Grid.Cell n) :
    Network.silent g 1 s ↔
    ∀ w d j, sub g d (follow g w (low s)) j.val j nilv = false := by
  have eq (x : Nat) : 2^1 ∣ x ↔ bit x = false := by
    rw [Nat.dvd_iff_mod_eq_zero]
    simp [bit]
  simp only [Network.silent,eq,readColor]
end Gasket.Lineage
