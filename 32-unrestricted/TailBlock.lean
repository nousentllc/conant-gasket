import PartitionLaw
open Reach Escape Page Ink MeasureTheory FloorBound
namespace Ladder
noncomputable section

def accessibleWithin (k D : ℕ) := ∀ u : Address, (∃ w : Address, white k (u++w)) →
    ∃ w : Address, w.length ≤ D ∧ white k (u++w)

def chance (D : ℕ) : ℝ := 1 / 4^D

theorem chanceRange (D : ℕ) : 0 < chance D ∧ chance D ≤ 1 :=
  ⟨by unfold chance; positivity,(div_le_iff₀ (by positivity : (0:ℝ) < 4^D)).mpr (by rw [one_mul]; exact one_le_pow₀ (by norm_num))⟩

theorem nestedCylinder (u v : Address) : cyl (u++v) ⊆ cyl u := by
  intro w h
  rw [cellEq] at h ⊢
  have l := nest w (show u.length ≤ (u++v).length by simp)
  rw [h] at l
  obtain ⟨s,hs⟩ := l
  have eq := congrArg (List.take u.length) hs
  simpa [List.take_append_of_le_length,show (pre w u.length).length = u.length by simp [pre]]
    using eq

theorem digitPrice (u v : Address) (D : ℕ) (h : v.length ≤ D) :
    chance D * prob (cyl u) ≤ prob (cyl (u++v)) := by
  have eq (s : Address) : prob (cyl s) = 1 / 4^s.length :=
    (eq_div_iff (by positivity)).mpr ((mul_comm _ _).trans (paired.mass s))
  rw [eq,eq,List.length_append,pow_add,mul_comm,chance,div_mul_div_comm,one_mul]
  exact one_div_le_one_div_of_le (by positivity)
    (mul_le_mul_of_nonneg_left (pow_le_pow_right₀ (by norm_num) h) (by positivity))

theorem hasNext (k : ℕ) (u : Address) (h : (B k ∩ cyl u).Nonempty) :
    ∃ v : Address, white k (u++v) := by
  obtain ⟨w,⟨t,ht⟩,hu⟩ := h
  have y := more k (le_max_left t u.length) (show w ∈ covered k t from ht)
  obtain ⟨v,e⟩ := nest w (le_max_right t u.length)
  rw [(cellEq u w).mp hu] at e
  refine ⟨v,?_⟩
  rw [e]
  exact y

theorem oneCell {k D : ℕ} (h : accessibleWithin k D) (u : Address) :
    (1-chance D)*prob (covered k u.length ∩ cyl u) + chance D * prob (B k ∩ cyl u)
      ≤ prob (covered k (u.length+D) ∩ cyl u) := by
  have c := (chanceRange D).1.le
  by_cases old : white k u
  · have g : cyl u ⊆ covered k u.length := digitCell u k old
    have f := g.trans (more k (Nat.le_add_right _ D))
    rw [Set.inter_eq_self_of_subset_right g,Set.inter_eq_self_of_subset_right f]
    have z := mul_le_mul_of_nonneg_left (mono (Set.inter_subset_right (s:=B k) (t:=cyl u))) c
    linarith
  rw [noCover u k old,show prob ∅ = 0 by simp [prob],mul_zero,zero_add]
  by_cases ne : (B k ∩ cyl u).Nonempty
  · obtain ⟨v,hv,a⟩ := h _ (hasNext k u ne)
    refine (mul_le_mul_of_nonneg_left (mono Set.inter_subset_right) c).trans
      ((digitPrice u v D hv).trans (mono ?_))
    exact Set.subset_inter ((digitCell _ _ a).trans (more k (by simp [hv]))) (nestedCylinder u v)
  rw [Set.not_nonempty_iff_eq_empty.mp ne,show prob ∅ = 0 by simp [prob],mul_zero]
  exact positiveProb _

theorem block {k D : ℕ} (h : accessibleWithin k D) (t : ℕ) :
    prob (B k) - prob (covered k (t+D)) ≤ (1-chance D)*(prob (B k)-prob (covered k t)) := by
  have q : (1-chance D)*prob (covered k t) + chance D*prob (B k)
       ≤ prob (covered k (t+D)) := by
    rw [decompose _ (measCover _ _) t,decompose _ (measurableB _) t,
      decompose _ (measCover k (t+D)) t,Finset.mul_sum,Finset.mul_sum,← Finset.sum_add_distrib]
    apply Finset.sum_le_sum
    intro v _
    simpa only [List.length_ofFn] using oneCell h (List.ofFn v)
  linarith

theorem repeated {k D : ℕ} (h : accessibleWithin k D) (j : ℕ) :
    prob (B k) - prob (covered k (j*D)) ≤ (1-chance D)^j * prob (B k) := by
  induction j with
  | zero => rw [pow_zero,one_mul]; exact sub_le_self _ (positiveProb _)
  | succ j ih =>
    rw [Nat.succ_mul,pow_succ',mul_assoc]
    exact (block h _).trans (mul_le_mul_of_nonneg_left ih (sub_nonneg.mpr (chanceRange D).2))

theorem halve (D : ℕ) : (1-chance D)^(4^D) ≤ 1/2 := by
  let m : ℕ := 4^D
  let p := chance D
  have hp : 0 ≤ p := (chanceRange D).1.le
  have q : 0 ≤ 1-p := sub_nonneg.mpr (chanceRange D).2
  have a : (1-p)^m * (1+p)^m ≤ 1 := by
    rw [← mul_pow]
    exact pow_le_one₀ (mul_nonneg q (by positivity)) (by nlinarith)
  have b : 2 ≤ (1+p)^m := by
    have f := one_add_mul_le_pow (show -2 ≤ p by linarith) m
    have eq : (m:ℝ)*p = 1 := by
      unfold m p chance
      push_cast
      field_simp
    linarith
  have e := (mul_le_mul_of_nonneg_left b (pow_nonneg q m)).trans a
  exact (le_div_iff₀ (by norm_num : (0:ℝ)<2)).mpr e
end
end Ladder
