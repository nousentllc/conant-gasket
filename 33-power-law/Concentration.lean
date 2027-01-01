import Trials
open Reach Escape Page Ink MeasureTheory FloorBound Ladder Fast Six
namespace FixedTrial
noncomputable section
set_option maxHeartbeats 1800000

def q : ℝ := 1 - 1/131072
theorem qp : 0 ≤ q := by norm_num [q]

theorem geometricDrift {E F : Set Addr} {r : Address → ℕ} (h : Rank E F r)
    (u : Address) (e : Live E u) (f : Live F u) :
    (∑ w : Word 8, (2:ℝ)^r (u ++ List.ofFn w) * mass (u ++ List.ofFn w)) ≤
      q * 2^r u * mass u := by
  obtain ⟨_,le,w,lt⟩ := h.drop u e f
  let v := fun i : Word 8 => u ++ List.ofFn i
  have pr : (1/65536) * mass u ≤ mass (v w) := by
    rw [show (1/65536:ℝ) = chance 8 by norm_num [chance]]
    exact digitPrice u (List.ofFn w) 8 (by rw [List.length_ofFn])
  have aux : (∑ i : Word 8, ((2:ℝ)^r (v i)*mass (v i) +
      (if i = w then 2^r u/2 * mass (v w) else 0))) ≤ ∑ i : Word 8, (2:ℝ)^r u*mass (v i) := by
    apply Finset.sum_le_sum
    intro i _
    split
    · subst i
      rw [← add_mul]
      apply mul_le_mul_of_nonneg_right _ (positiveProb _)
      have a : (2:ℝ)^(r (v w)+1) ≤ 2^r u := pow_le_pow_right₀ (by norm_num) lt
      rw [pow_succ] at a
      linarith
    · rw [add_zero]
      exact mul_le_mul_of_nonneg_right (pow_le_pow_right₀ (by norm_num) (le i)) (positiveProb _)
  rw [Finset.sum_add_distrib,Finset.sum_ite_eq',ite_eq_left (Finset.mem_univ _),← Finset.mul_sum,
    show (∑ i : Word 8, mass (v i)) = mass u from (massSum u 8).symm] at aux
  unfold q
  change (∑ i : Word 8, (2:ℝ)^r (v i)*mass (v i)) ≤ _
  linarith only [aux,mul_le_mul_of_nonneg_left pr (by positivity : (0:ℝ) ≤ 2^r u)]

theorem tailBound {E F : Set Addr} {r : Address → ℕ} (h : Rank E F r)
    (me : MeasurableSet E) (mf : MeasurableSet F) (D : ℝ) (d : 0 ≤ D)
    (j : ℕ) (u : Address)
    (base : ∀ v : Address, v.length = u.length + 8*j → part E v ≤ D * mass v) :
    part E u + D * part F u - D * mass u ≤
      (q^j * D) * (2^r u * mass u) := by
  have pos : 0 ≤ mass u := positiveProb _
  have fs : part F u ≤ mass u := mono Set.inter_subset_right
  have c := mul_le_mul_of_nonneg_left fs d
  have avg : part E u ≤ D * mass u := by
    rw [refineSum E me u (8*j),massSum u (8*j),Finset.mul_sum]
    exact Finset.sum_le_sum fun i _ => base _ (by rw [List.length_append,List.length_ofFn])
  have hp := qp
  clear fs
  induction j generalizing u with
  | zero =>
    rw [pow_zero,one_mul,← mul_assoc,mul_comm D,mul_assoc]
    have a := mul_le_mul_of_nonneg_right (one_le_pow₀ (by norm_num : (1:ℝ) ≤ 2) (n:=r u))
      (mul_nonneg d pos)
    linarith only [a,c,avg]
  | succ j ih =>
    have nn : 0 ≤ (q^(j+1) * D) * (2^r u * mass u) := by positivity
    by_cases e : Live E u
    · by_cases f : Live F u
      · have children (w : Word 8) := ih (u ++ List.ofFn w)
          (fun v hv => base v (by simp only [List.length_append,List.length_ofFn] at hv; omega))
          (positiveProb _) (mul_le_mul_of_nonneg_left (mono Set.inter_subset_right) d)
          (by rw [refineSum E me _ (8*j),massSum _ (8*j),Finset.mul_sum]
              exact Finset.sum_le_sum fun i _ => base _ (by simp only [List.length_append,List.length_ofFn]; omega))
        have a := Finset.sum_le_sum (s:=Finset.univ) (fun w _ => children w)
        rw [Finset.sum_sub_distrib,Finset.sum_add_distrib,← Finset.mul_sum,← Finset.mul_sum,
          ← refineSum E me,← refineSum F mf,← massSum,← Finset.mul_sum] at a
        apply a.trans
        apply (mul_le_mul_of_nonneg_left (geometricDrift h u e f) (mul_nonneg (pow_nonneg hp j) d)).trans
        rw [pow_succ]; exact le_of_eq (by ring)
      · have zero : part F u = 0 := by simp [part,prob,Set.not_nonempty_iff_eq_empty.mp f]
        linarith only [zero,avg,nn,congrArg (D * ·) zero]
    · have zero : part E u = 0 := by simp [part,prob,Set.not_nonempty_iff_eq_empty.mp e]
      linarith only [zero,c,nn]
