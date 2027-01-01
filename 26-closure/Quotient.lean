import Peak
import Origin
open Six Reach ReachBudget Mult Escape Page
namespace Bit
noncomputable section

theorem Qdiff (u v : S) {b : ℝ} (hb : 0 ≤ b) (k : ℕ)
    (h : ∀ i ≤ max k 1, ‖u i-v i‖ ≤ b) : ‖Q u k - Q v k‖ ≤ b := by
  unfold Q
  split
  · simpa using hb
  rw [add_sub_add_comm,← mul_sub]
  apply (Padic.nonarchimedean _ _).trans
  apply max_le (h _ (le_max_left _ _))
  rw [norm_mul,qfactor]
  exact (mul_le_of_le_one_left (norm_nonneg _) (show dy _ ≤ 1 from
    pow_le_one₀ (by norm_num) (by norm_num))).trans (h _ (le_max_right _ _))

theorem strip {M : ℝ} {u : S} (hu : supB u M) (i : ℕ) :
    ‖(u-Q u) i‖ ≤ dy (tri i)*M := by
  rw [Pi.sub_apply,Q]
  split
  · rename_i h
    have e : tri i = 0 := by interval_cases i <;> rfl
    simpa [e,dy] using hu i
  rw [sub_add_cancel_left, norm_neg,norm_mul,qfactor]
  exact mul_le_mul_of_nonneg_left (hu _) (dypos _).le

theorem weightedJ (e : Bool) (k i : ℕ) :
    ‖j e k i‖ * dy (tri i) ≤ dy (tri k) := by
  by_cases h : k ≤ i
  · exact (mul_le_of_le_one_left (dypos _).le (junit _ _ _)).trans
      (pow_le_pow_of_le_one (by norm_num) (by norm_num) (mono _ _ h))
  unfold j
  split
  · rw [norm_zero,zero_mul]; exact (dypos _).le
  split
  · omega
  split
  · omega
  have eq : dy (tri k) = dy (tri k-tri i) * dy (tri i) := by unfold dy; rw [← pow_add,Nat.sub_add_cancel (mono i k (by omega))]
  rw [eq]
  exact mul_le_mul_of_nonneg_right (dec _ _ _ (le_refl _)) (dypos _).le

set_option maxHeartbeats 2000000 in
theorem lowQuot (e : Bool) (u : S) (k : ℕ) (hk : k < 5) : A e u k = A e (Q u) k := by
  interval_cases k <;> cases e <;>
    norm_num [A,Q,action,Finset.sum_range_succ,j,tri,poly,Nat.choose] <;> ring

-- No infinite-series identity is needed. Above the four-jet the discarded
-- part contributes at most 2^(-tri k) times the input bound.
theorem approxQuot {M : ℝ} {u : S} (hu : supB u M) (e : Bool) (k : ℕ) :
    ‖A e u k - A e (Q u) k‖ ≤ dy 7 * M := by
  have hm := (norm_nonneg _).trans (hu 0)
  by_cases hk : k < 5
  · rw [lowQuot e u k hk,sub_self,norm_zero]; exact mul_nonneg (dypos _).le hm
  have small : dy (tri k)*M ≤ dy 7*M :=
    mul_le_mul_of_nonneg_right (pow_le_pow_of_le_one (by norm_num) (by norm_num)
      ((show 7 ≤ tri 5 by decide).trans (mono _ _ (by omega)))) hm
  rw [← Pi.sub_apply, actionSub,A,Q,ite_eq_right_of_eq_false _ _ (by simp; omega)]
  apply le_trans _ small
  apply (Padic.nonarchimedean _ _).trans
  apply max_le
  · apply sumBound _ _ _ (mul_nonneg (dypos _).le hm)
    intro i _
    rw [norm_mul]
    apply (mul_le_mul_of_nonneg_left (strip hu i) (norm_nonneg _)).trans
    rw [← mul_assoc]
    exact mul_le_mul_of_nonneg_right (weightedJ _ _ _) hm
  · rw [norm_mul,qfactor]
    apply mul_le_mul_of_nonneg_left _ (dypos _).le
    exact actionBound _ _ _ _ hm (fun i _ => (strip hu i).trans
      (mul_le_of_le_one_left hm (pow_le_one₀ (by norm_num) (by norm_num))))

theorem transition (row e f : Bool) (x : F) (n k : ℕ) (hn : 19 ≤ n) :
    ‖Q (slice row (op e f x) n) k -
      A (along row e f) (Q (slice row x (n+1))) k‖ ≤ dy 7 * ‖x‖ := by
  apply combine _ (A (along row e f) (slice row x (n+1)) k)
  · exact Qdiff _ _ (mul_nonneg (dypos _).le (norm_nonneg _)) _
      (fun i _ => boundary row e f x n i 7 hn)
  · exact approxQuot (fun i => coord x _) _ _
end
end Bit
