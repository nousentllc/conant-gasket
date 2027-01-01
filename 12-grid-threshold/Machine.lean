import Sheet
import Cyclic
namespace Gasket.Machine
open Sheet Settlement SeedProof
variable {n : Nat}
abbrev Orders (n : Nat) := Fin n → Nat
abbrev State (n : Nat) := Fin n → Orders n → Nat
def putAt (y : Orders n) (j : Fin n) (r : Nat) : Orders n :=
  fun i => if i = j then r else y i
def axis (j : Fin n) (e : Bool) (x : State n) : State n := fun l y =>
  row false (y j) e (fun r => x l (putAt y j r)) +
    if inc n j.val = l.val then row true (y j) e (fun r => x j (putAt y j r)) else 0
def digit (d : Vec n) (j : Nat) := if h : j < n then d ⟨j,h⟩ else false
def segment (d : Vec n) : Nat → Nat → State n → State n
| 0, _, x => x
| k+1, j, x => if h : j < n then segment d k (j+1) (axis ⟨j,h⟩ (digit d j) x) else x
def sweep (d : Vec n) := segment d n 0
def play (w : Word n) (x : State n) := w.foldl (fun u d => sweep d u) x
def num : Raw.Order → Nat
| .zero => 0
| .one => 1
| .two => 2
def bit (r : Nat) : Bool := decide (r%2 = 1)
def read (x : State n) : Cyclic.Full n := fun p => bit (x p.1 (num ∘ p.2))

theorem bit_add (a b : Nat) : bit (a+b) = (bit a ^^ bit b) := by
  unfold bit
  rcases Nat.mod_two_eq_zero_or_one a with ha|ha <;>
    rcases Nat.mod_two_eq_zero_or_one b with hb|hb <;> rw [Nat.add_mod,ha,hb] <;> decide

theorem mod_row (b e : Bool) (j : Raw.Order) (x : Jet) :
    bit (row b (num j) e x) =
      (if b then Raw.adv else Raw.copy) e (fun o => bit (x (num o))) j := by
  cases j <;> cases b <;> cases e <;>
    simp [num,row,Raw.copy,Raw.adv,shift,bit_add,Bool.xor_comm,Bool.xor_left_comm]
    <;> simp [bit] <;> grind

theorem read_axis (j : Fin n) (e : Bool) (x : State n) :
    read (axis j e x) = Raw.axis n j.val e (read x) := by
  funext ⟨l,y⟩
  have eq (k : Fin n) :
      (fun o => bit (x k (putAt (num ∘ y) j (num o)))) =
      (fun o => read x (k,Raw.stamp y j o)) := by
    funext o
    have he : putAt (num ∘ y) j (num o) = num ∘ Raw.stamp y j o := by
      funext i; by_cases a : i = j <;> simp [putAt,Raw.stamp,a]
    rw [he]; rfl
  unfold read axis Raw.axis
  simp only [j.isLt,dite_true,Function.comp_apply,bit_add]
  by_cases h : inc n j.val = l.val <;>
    simp only [h,ite_true,ite_false,mod_row,eq,show bit 0 = false by rfl,read] <;> rfl

theorem read_segment (d : Vec n) (r j : Nat) (len : j+r ≤ n) (x : State n) :
    read (segment d r j x) = visitRun (Raw.axis n) (digit d) r j (read x) := by
  induction r generalizing j x with
  | zero => rfl
  | succ r ih =>
    rw [segment,dite_eq_left (by omega),ih _ (by omega),visitRun,read_axis]

theorem read_play (w : Word n) (x : State n) :
    read (play w x) = run Raw.sweep w (read x) := by
  induction w generalizing x with
  | nil => rfl
  | cons d w ih =>
    change read (play w (segment d n 0 x)) = run Raw.sweep w (Raw.sweep d (read x))
    rw [ih,read_segment _ _ _ (by omega)]; rfl

theorem settle (hn : 2 ≤ n) :
    ∃ w : Word n, ∀ x : State n, ∀ u : Word n,
      read (play (w ++ u) x) = nilv ∨ read (play (w ++ u) x) = Raw.corner n := by
  obtain ⟨w,_,_,_,_,_,im,persist,_,_⟩ := Cyclic.permanent hn
  refine ⟨w,fun x u => ?_⟩
  rw [read_play,persist]
  exact (im _).mp ⟨_,rfl⟩
end Gasket.Machine
