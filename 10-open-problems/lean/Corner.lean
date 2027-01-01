import Std

/-! Active tensor after silent fields clear. We only use inputs at length d.
The relation to the normalized grid and settling word is external. -/
namespace CyclicCorner
inductive Index where
  | lo | mid | hi
open Index
abbrev Tensor := List Index → Bool

def row (e : Bool) (i : Index) (a b c : Bool) : Bool :=
  match i with
  | lo => (e && a) ^^ b
  | mid => ((!e) && b) ^^ c
  | hi => c

theorem row_add (e : Bool) (i : Index) (a b c d f g : Bool) :
    row e i (a ^^ d) (b ^^ f) (c ^^ g) =
    (row e i a b c ^^ row e i d f g) := by
  cases i <;> cases e <;> cases a <;> cases b <;> cases c <;>
    cases d <;> cases f <;> cases g <;> rfl

def sweep : List Bool → Tensor → Tensor
  | [], t => t
  | e :: es, t => fun xs =>
    match xs with
    | [] => false
    | i :: tail => sweep es (fun u => row e i (t (lo :: u)) (t (mid :: u)) (t (hi :: u))) tail

theorem add (w : List Bool) (t u : Tensor) :
    sweep w (fun v => t v ^^ u v) = fun v => sweep w t v ^^ sweep w u v := by
  induction w generalizing t u with
  | nil => rfl
  | cons e es ih =>
    funext xs
    cases xs with
    | nil => rfl
    | cons i tail => simp only [sweep, row_add, ih]

theorem cancel (a b : Bool) : (a ^^ (a ^^ b)) = b := by cases a <;> cases b <;> rfl

/-- One zero sweep and one all-ones sweep read the highest mixed coordinate. -/
theorem readout (d : Nat) (t : Tensor) :
    sweep (List.replicate d true) (sweep (List.replicate d false) t)
      (List.replicate d lo) = t (List.replicate d hi) := by
  induction d generalizing t with
  | zero => rfl
  | succ n ih =>
    simp only [List.replicate_succ, sweep, row, Bool.true_and, Bool.false_and,
      Bool.not_false, Bool.false_xor]
    simp only [add, cancel]
    exact ih (fun u => t (hi :: u))

/-- Only low rows are prescribed. The `hi` row of `row` is a placeholder.
This permits arbitrary contributions from higher orders in all ignored rows. -/
def SameLow (n : Nat) (a b : Tensor) :=
  ∀ xs : List Index, xs.length = n → hi ∉ xs → a xs = b xs

theorem lowOutput (d : Nat) (a b : Tensor) (h : SameLow d a b) :
    sweep (List.replicate d true) a (List.replicate d lo) =
    sweep (List.replicate d true) b (List.replicate d lo) := by
  induction d generalizing a b with
  | zero => exact h [] rfl (by simp)
  | succ n ih =>
    simp only [List.replicate_succ, sweep, row, Bool.true_and]
    apply ih
    intro xs hx nohi
    dsimp only
    rw [h (lo :: xs) (by simp [hx]) (by simp [nohi]),
        h (mid :: xs) (by simp [hx]) (by simp [nohi])]

/-- Two actual transfers need only agree on low rows. No hypothesis about
high-row evolution, vanishing of higher inputs, or dimension bound. -/
theorem exposed (d : Nat) (a b c : Tensor)
    (zeroStep : SameLow d b (sweep (List.replicate d false) a))
    (oneStep : SameLow d c (sweep (List.replicate d true) b)) :
    c (List.replicate d lo) = a (List.replicate d hi) := by
  rw [oneStep _ (by simp) (by simp), lowOutput d _ _ zeroStep, readout]

end CyclicCorner
