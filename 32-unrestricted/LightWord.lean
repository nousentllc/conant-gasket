import Rescue
open Reach Escape Six Page Fast MeasureTheory
namespace Rescue
noncomputable section

theorem live {R : ℕ} {x : F} {a : Grid} (t : topAt R x a)
    (l : light R x ‖x a‖) (ne : x ≠ 0) : 0 < ‖x a‖ := by
  by_contra! hn
  have zero := le_antisymm hn (norm_nonneg _)
  apply ne
  apply ZeroAtInftyContinuousMap.ext
  intro k
  have h := coreEnvelope R x a t l k
  rw [zero,mul_zero] at h
  exact norm_le_zero_iff.mp h

theorem lightWord {x : F} {a : Grid} (t : topAt 26 x a)
    (l : light 26 x ‖x a‖) (ne : x ≠ 0) :
    ∃ w : Address, killing w ∧ w.length ≤ 66 ∧
      ‖x a‖ / 16 < ‖walk x w (2,2)‖ ∧ ‖walk x w‖ ≤ 2^66 * ‖x a‖ := by
  obtain ⟨u,hu,hp⟩ := witness x 26 a.1 a.2 ((le_max_left _ _).trans t.1)
    ((le_max_right _ _).trans t.1)
  have p := live t l ne
  have e := envWalk u x _ p.le (coreEnvelope 26 x a t l)
  rw [hu] at e
  have reg := regularize _ _ (by positivity) e
  have q : ‖mix (walk x u)‖ * dy 28 ≤ ‖walk x u (0,0)‖ := by
    apply le_trans _ hp
    apply (mul_le_mul_of_nonneg_right reg (dypos 28).le).trans
    norm_num [dy]
    linarith
  obtain ⟨v,hv,V⟩ := forceLast _ _ q (p.trans_le hp)
  let w := u++v++last
  have k : killing w := kills _
  have len : w.length ≤ 66 := by
    simp only [w,List.length_append,show last.length = 6 by rfl]
    omega
  refine ⟨w,k,len,?_,(afterKill (by decide) p.le l t.2 w k).trans (raiseEnv _ 66 len _ p.le)⟩
  rw [show w = u++(v++last) by simp [w],Escape.join]
  exact lt_of_le_of_lt (by linarith) V

theorem relative {A B M : ℝ} (h : A ≤ 2^66*M) (p : M/16 < B) :
    A * dy 70 ≤ B := by
  unfold dy
  norm_num
  linarith

theorem lightQualifies {x : F} {a : Grid} (t : topAt 26 x a)
    (l : light 26 x ‖x a‖) (ne : x ≠ 0) :
    ∃ w : Address, w.length ≤ 66 ∧ qualifies 26 70 (walk x w) := by
  obtain ⟨w,_,len,hit,size⟩ := lightWord t l ne
  have p := live t l ne
  refine ⟨w,len,2,2,by decide,by decide,?_,lt_trans (div_pos p (by norm_num)) hit⟩
  exact relative size hit
end
end Rescue
