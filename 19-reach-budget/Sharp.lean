import Words
open Six
namespace Reach
noncomputable section
def witness (i : ℕ) : K := if i=2 ∨ i=3 then 1 else 0
theorem witnessUnit : supB witness 1 := by
  intro i
  unfold witness
  split <;> simp

theorem second (e : Bool) : Q (action e witness) 2 = if e then 8 else 6 := by
  cases e <;> norm_num [Q, action, Finset.sum_range_succ, j, witness, poly, ReachBudget.tri,
    Nat.choose]

theorem firstLoss (e : Bool) : supB (Q (action e witness)) (1/2) := by
  intro i
  by_cases hi : 3 ≤ i
  · have h := qShift e witness 1 (by norm_num) witnessUnit i hi
    have z : witness (i+1) = 0 := by simp [witness, show i+1 ≠ 2 by omega, show i+1 ≠ 3 by omega]
    simpa [z] using h
  by_cases h : i < 2
  · simp [Q, h]
  have : i = 2 := by omega
  subst i
  rw [second]
  have a (n : ℕ) : ‖(n:K) * 2‖ ≤ 1/2 := by
    simpa [dy] using dec n 1 1 le_rfl
  cases e
  · convert a 3 using 1
    norm_num
  · convert a 4 using 1
    norm_num

def unforced (s : ℕ → K) : List Bool → ℕ → K
  | [] => s
  | e::w => unforced (Q (action e s)) w

theorem noGain (w : List Bool) (s : ℕ → K) (h : supB s (1/2)) :
    supB (unforced s w) (1/2) := by
  induction w generalizing s with
  | nil => exact h
  | cons e w ih =>
    apply ih
    exact qBound _ _ (fun k => actionBound _ _ k _ (by norm_num) (fun j _ => h j))

theorem sharp (e : Bool) (w : List Bool) :
    ‖witness 2‖ = 1 ∧ supB (unforced witness (e::w)) (1/2) :=
  ⟨by simp [witness], noGain w _ (firstLoss e)⟩
end
end Reach
