import Envelope
open Reach Escape Mult Six MeasureTheory Filter
namespace Page
noncomputable section

def weakCorner (n r : ℕ) (x : F) := ∃ i j, i ≤ n ∧ j ≤ n ∧
    envelope x (2^r*‖x (i,j)‖) ∧ 0 < ‖x (i,j)‖

theorem weakOfStrong (n r : ℕ) (x : F) (hx : qualifies n r x) : weakCorner n r x := by
  obtain ⟨i,j,hi,hj,h,pos⟩ := hx
  refine ⟨i,j,hi,hj,?_,pos⟩
  intro k
  have u := mul_le_mul_of_nonneg_left h (by positivity : (0:ℝ) ≤ 2^r)
  rw [mul_left_comm,dy,← mul_pow,show (2:ℝ)*(1/2)=1 by norm_num,one_pow,mul_one] at u
  exact ((coord x k).trans u).trans (le_mul_of_one_le_left (by positivity)
    (one_le_pow₀ (by norm_num)))

theorem weakWord (good : Good signal) (x : F) (n i j r : ℕ) (hi : i ≤ n) (hj : j ≤ n)
    (h : envelope x (2^r*‖x (i,j)‖)) (pos : 0 < ‖x (i,j)‖) (v : Address) :
    ∃ w : Address, (w.length = (n+1)+(n+r+2)+9 ∨ w.length = (n+1)+(n+r+2)+10) ∧
      ‖x (i,j)‖/16 < ‖walk (walk x w) v‖ := by
  obtain ⟨u,hu,hp⟩ := witness x n i j hi hj
  let y := walk x u
  have H : ‖mix y‖ * dy (n+r+2) ≤ ‖mix y (0,0)‖ := by
    have a := envWalk u x _ (by positivity) h
    rw [hu] at a
    have b : ‖mix y‖ ≤ 2^(n+r+2)*‖x (i,j)‖ := by
      apply (regularize y _ (by positivity) a).trans
      rw [pow_add _ (n+r),pow_add]
      exact le_of_eq (by ring)
    rw [low00]
    apply (mul_le_mul_of_nonneg_right b (dypos _).le).trans
    rw [mul_comm _ ‖x (i,j)‖,mul_assoc,dy,← mul_pow,show (2:ℝ)*(1/2)=1 by norm_num,one_pow,mul_one]
    exact hp
  have p : ‖x (i,j)‖ ≤ ‖mix y (0,0)‖ := by rw [low00]; exact hp
  obtain ⟨s,hs,hit⟩ := corner good (mix y) 0 0 0 (n+r+2) le_rfl le_rfl H (pos.trans_le p) v
  have a : ‖x (i,j)‖/16 < ‖post (s++v) (mix y)‖ := by
    rw [postWalk,Escape.join]
    exact lt_of_le_of_lt (by linarith) hit
  have one : ∃ d : Address, d.length=1 ∧ ‖x (i,j)‖/16 < ‖post (s++v) (walk y d)‖ := by
    by_contra! bad
    exact (not_lt_of_ge (mixQuiet (post (s++v)) _ 0 y bad [] rfl)) a
  obtain ⟨d,hd,Hd⟩ := one
  refine ⟨u++d++s,?_,?_⟩
  · simp only [List.length_append]; omega
  · rw [postWalk,Escape.join] at Hd
    rw [Escape.join,Escape.join]
    exact Hd
theorem weakCover (good : Good signal) (n r : ℕ) (x : F) (hx : weakCorner n r x) :
    (Set.univ : Set Addr) ⊆ ⋃ u ∈ pool ((n+1)+(n+r+2)+9), stays (walk x u) := by
  classical
  obtain ⟨i,j,hi,hj,h,pos⟩ := hx
  intro w _
  by_contra bad
  let S := pool ((n+1)+(n+r+2)+9)
  let δ := ‖x (i,j)‖/16
  have fail : ∀ u ∈ S, ∃ t, ‖walk (walk x u) (pre w t)‖ < δ := by
    intro u hu
    by_contra! no
    exact bad (Set.mem_iUnion₂.mpr ⟨u,hu,δ,by unfold δ; positivity,no⟩)
  choose! t ht using fail
  obtain ⟨N,hN⟩ := (S.image t).bddAbove
  obtain ⟨u,hu,hit⟩ := weakWord good x n i j r hi hj h pos (pre w N)
  have us : u ∈ S := Finset.mem_union.mpr (hu.imp (belongs _ _) (fun e => belongs _ _ (by omega)))
  have H : t u ≤ N := hN (Finset.mem_image.mpr ⟨u,us,rfl⟩)
  exact (not_lt_of_ge (less w (walk x u) H)) ((ht u us).trans hit)

variable {μ : Measure Addr}
theorem weakMass (good : Good signal) (fair : Fair μ)
    (n r : ℕ) (x : F) (hx : weakCorner n r x) :
    1/budget (n+1) (n+r+2) ≤ (μ (stays x)).toReal := by
  have H := (measure_mono (μ:=μ) (weakCover good n r x hx)).trans
    (measure_biUnion_finset_le _ _)
  have B := ENNReal.toReal_mono (ENNReal.sum_ne_top.mpr (fun _ _ => fair.fin _)) H
  rw [fair.one,ENNReal.toReal_one,ENNReal.toReal_sum (fun _ _ => fair.fin _)] at B
  rw [div_le_iff₀ (budgetPos (n+1) (n+r+2)),mul_comm,budget,Finset.sum_mul]
  apply B.trans
  apply Finset.sum_le_sum
  intro u _
  have D := ENNReal.toReal_mono (fair.fin _) (measure_mono (μ:=μ)
    (Set.inter_subset_left (s:=stays x) (t:=cyl u)))
  rw [fair.restart] at D
  have C := mul_le_mul_of_nonneg_left D (by positivity : (0:ℝ) ≤ 4^u.length)
  rwa [← mul_assoc,fair.mass,one_mul] at C

end
end Page
