import JetCol0
import JetCol1
import JetRow0
import JetRow1
open Reach ReachBudget Six Escape Mult Fast
namespace Jet
noncomputable section
set_option maxHeartbeats 800000

theorem step (r e : Bool) (u : Line) (v : Vec) (i : I) (h : i.val ≤ 4) :
    Q (nextLine r e u v) (i.val+2) = advance r e (project u v) i := by
  fin_cases i <;> simp at h <;> cases r <;> cases e
  · exact stepC02 u v
  · exact stepC12 u v
  · exact stepR02 u v
  · exact stepR12 u v
  · exact stepC03 u v
  · exact stepC13 u v
  · exact stepR03 u v
  · exact stepR13 u v
  · exact stepC04 u v
  · exact stepC14 u v
  · exact stepR04 u v
  · exact stepR14 u v
  · exact stepC05 u v
  · exact stepC15 u v
  · exact stepR05 u v
  · exact stepR15 u v
  · exact stepC06 u v
  · exact stepC16 u v
  · exact stepR06 u v
  · exact stepR16 u v

theorem triangle : ∀ (r e : Bool) (i j : I), i.val ≤ 4 → j.val < 6 →
    i.val + 1 < j.val → digit r e i j = 0 := by decide +kernel

def fits (a : ℕ) (u : Line) (v : Vec) :=
  ∀ i : I, i.val+2+a ≤ 7 → Q u (i.val+2) = v i

theorem fitsNext {a : ℕ} {u : Line} {v : Vec} (h : fits a u v) (r e : Bool) :
    fits (a+1) (nextLine r e u v) (advance r e v) := by
  intro i hi
  rw [step _ _ _ _ _ (by omega),advance,advance,act,act]
  congr 1
  apply Finset.sum_congr rfl
  intro j _
  rw [project]
  split
  · rename_i hj
    by_cases hj' : j.val+2+a ≤ 7
    · rw [h j hj']
    · rw [triangle r e i j (by omega) hj (by omega),Int.cast_zero,zero_mul,zero_mul]
  · rfl
end
end Jet
