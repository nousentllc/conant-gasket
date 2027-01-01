import Invariant
open Six Reach Mult
namespace Escape
noncomputable section

abbrev Address := List (Bool × Bool)
def post : Address → F →L[K] F
  | [] => ContinuousLinearMap.id K F
  | d::w => (post w).comp (op d.1 d.2)
theorem postWalk (w : Address) (x : F) : post w x = walk x w := by
  induction w generalizing x with
  | nil => rfl
  | cons d w ih => exact ih (op d.1 d.2 x)
theorem join (u v : Address) (x : F) : walk x (u++v) = walk (walk x u) v := by
  induction u generalizing x with
  | nil => rfl
  | cons d w ih => exact ih (op d.1 d.2 x)

theorem future (good : Good signal) (x : F) (r : ℕ) (h : ‖x‖ * dy r ≤ ‖x (0,0)‖)
    (hp : 0 < ‖x (0,0)‖) (v : Address) :
    ‖x (0,0)‖/16 < ‖post (testWord++v) (power (mix x-x) (r+4))‖ := by
  let c := 2*x (0,0)
  let y := walk (power (mix x-x) (r+4)) testWord
  have U := isolateSix x r h
  rw [spikeScale,powerScale] at U
  have A := (walkNorm testWord _).trans U
  rw [walkSub,walkScale] at A
  have B := (walkNorm v (y - c • signal)).trans A
  rw [walkSub,walkScale] at B
  rw [postWalk,join]
  have val : ‖c • walk signal v‖ = ‖x (0,0)‖/8 := by
    rw [norm_smul, persists signal good,show c = 2*x (0,0) by rfl,norm_mul,normTwo]
    ring
  by_contra! bad
  have H : ‖walk y v‖ ≤ ‖x (0,0)‖/16 := bad
  have u := subF H B
  rw [sub_sub_cancel,val] at u
  linarith

-- The digit choice is allowed to depend on v. The range of possible lengths is fixed.
theorem corner (good : Good signal) (x : F) (n i j r : ℕ) (hi : i ≤ n) (hj : j ≤ n)
    (h : ‖x‖ * dy r ≤ ‖x (i,j)‖) (pos : 0 < ‖x (i,j)‖) (v : Address) :
    ∃ w : Address, (w.length = n+r+9 ∨ w.length = n+r+10) ∧
      ‖x (i,j)‖/16 < ‖walk (walk x w) v‖ := by
  obtain ⟨u,hu,hp⟩ := witness x n i j hi hj
  have ha := future good (walk x u) r
    ((mul_le_mul_of_nonneg_right (walkNorm u x) (dypos _).le).trans (h.trans hp))
    (pos.trans_le hp) v
  obtain ⟨w,hw,hb⟩ := extract _ _ _ _ ha
  refine ⟨u++w++testWord,?_,?_⟩
  · simp only [List.length_append,show testWord.length=5 by rfl]
    omega
  · rw [postWalk,join] at hb
    rw [join,join]
    exact lt_of_le_of_lt (by linarith) hb
end
end Escape
