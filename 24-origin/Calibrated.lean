import Transport
import Steps
import Reduction
open Reach Mult Six Escape Residue
namespace Cal
noncomputable section

theorem initial : Fit (spike 1) v0 := by
  apply complete
  · refine ⟨(spikeNorm 1).trans norm_one.le, ?_⟩
    intro k h
    rw [spikeAt,ite_eq_right (show k ≠ (1,1) by intro eq; subst k; simp [rad] at h),norm_zero]
    exact (dypos _).le
  intro i j hi hj
  have a (x : ℕ) (h : x < 6) : x=0 ∨ x=1 ∨ x=2 ∨ x=3 ∨ x=4 ∨ x=5 := by omega
  rcases a i hi with rfl|rfl|rfl|rfl|rfl|rfl <;>
    rcases a j hj with rfl|rfl|rfl|rfl|rfl|rfl <;>
      norm_num [Near,spikeAt,readV,v0,dy]

theorem three : Fit (power (spike 1) 3) v3 :=
  signedFit (signedFit (signedFit initial check0) check1) check2

theorem eight : Fit Escape.signal v8 := by
  have a := transferFit false true three (w:=v4) check3
  have b := transferFit false true a (w:=v5) check4
  have c := transferFit true true b (w:=v6) check5
  have d := transferFit false true c (w:=v7) check6
  exact transferFit true true d (w:=v8) check7

theorem calibration : Page.Calibration := by
  intro i j hi hj
  have h := eight.2 i j
  rw [readV,dite_eq_left (show i < 6 ∧ j < 6 from ⟨hi,hj⟩)] at h
  unfold Near at h
  rw [Int.cast_natCast] at h
  exact h.trans (by norm_num [dy])

theorem good : Good Escape.signal := Page.calibrated calibration
end
end Cal
