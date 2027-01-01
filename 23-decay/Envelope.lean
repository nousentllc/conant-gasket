import Restart
open Reach Six Mult
namespace Escape
noncomputable section

-- Allow the norm to grow by a factor of two per shell. A single signed
-- difference regularizes this much weaker bound, uniformly in the radius.
def envelope (x : F) (b : ℝ) := ∀ k, ‖x k‖ ≤ 2^(rad k)*b

theorem raiseEnv (a b : ℕ) (h : a ≤ b) (c : ℝ) (hc : 0 ≤ c) :
    (2:ℝ)^a*c ≤ 2^b*c :=
  mul_le_mul_of_nonneg_right (pow_le_pow_right₀ (by norm_num) h) hc

theorem envTensor (A B : Band) (x : F) (b : ℝ) (hb : 0 ≤ b) (h : envelope x b) :
    envelope ((tensor A B).op x) (2*b) := by
  intro k
  change ‖(tensor A B).run x k‖ ≤ _
  apply sumBound _ _ _ (by positivity)
  intro i hi
  have hh : i.1 ∈ Finset.range (k.1+2) ∧ i.2 ∈ Finset.range (k.2+2) :=
    Finset.mem_product.mp hi
  simp only [Finset.mem_range] at hh
  rw [norm_mul,← mul_assoc,← pow_succ]
  exact (mul_le_of_le_one_left (norm_nonneg _) ((tensor A B).unit _ _)).trans
    ((h i).trans (raiseEnv _ _ (by unfold rad; omega) b hb))

theorem envConv (x : F) (b : ℝ) (hb : 0 ≤ b) (h : envelope x b) :
    envelope ((convolution tau unit).op x) b := by
  intro k
  change ‖(convolution tau unit).run x k‖ ≤ _
  apply sumBound _ _ _ (by positivity)
  intro i hi
  have hh : i.1 ∈ Finset.range (k.1+1) ∧ i.2 ∈ Finset.range (k.2+1) :=
    Finset.mem_product.mp hi
  simp only [Finset.mem_range] at hh
  rw [norm_mul]
  exact (mul_le_of_le_one_left (norm_nonneg _) ((convolution tau unit).unit _ _)).trans
    ((h i).trans (raiseEnv _ _ (by unfold rad; omega) b hb))

theorem envAdd {x y : F} {b : ℝ} (a : envelope x b) (c : envelope y b) :
    envelope (x+y) b := fun k => (Padic.nonarchimedean (x k) (y k)).trans (max_le (a k) (c k))
theorem envOp (e f : Bool) (x : F) (b : ℝ) (hb : 0 ≤ b) (h : envelope x b) :
    envelope (op e f x) (2*b) :=
  envAdd (envAdd (envTensor (J e) (J f) _ _ hb h) (envTensor (P e) (P f) _ _ hb h))
    (envConv _ _ (by positivity) (envTensor (J e) (P f) _ _ hb h))
theorem envWalk (u : Address) (x : F) (b : ℝ) (hb : 0 ≤ b) (h : envelope x b) :
    envelope (walk x u) (2^u.length*b) := by
  induction u generalizing x b with
  | nil => simpa [walk]
  | cons d u ih =>
    rw [walk,List.length_cons,pow_succ,mul_assoc]
    exact ih _ _ (by positivity) (envOp d.1 d.2 _ _ hb h)

def smooth (A : Band) := ∀ k i, ‖A.coeff k i‖ ≤ dy (i-2)
theorem smoothJ : smooth (delta J) := by
  intro k i
  by_cases hi : i ≤ 2
  · rw [Nat.sub_eq_zero_of_le hi]; exact (delta J).unit _ _ |>.trans (by simp [dy])
  change ‖j true k i - j false k i‖ ≤ _
  rcases lt_trichotomy i (k+1) with a|a|a
  · exact subB (jdec _ _ _ _ (by omega) (by omega)) (jdec _ _ _ _ (by omega) (by omega))
  · rw [a,jshift,jshift,sub_self,norm_zero]; exact (dypos _).le
  · rw [localJ _ _ _ a,localJ _ _ _ a,sub_self,norm_zero]; exact (dypos _).le

theorem smoothP : smooth (delta P) := by
  intro k i
  by_cases hi : i ≤ 2
  · rw [Nat.sub_eq_zero_of_le hi]; exact (delta P).unit _ _ |>.trans (by simp [dy])
  change ‖pull true k i - pull false k i‖ ≤ _
  by_cases a : k < i
  · rw [localP _ _ _ a,localP _ _ _ a,sub_self,norm_zero]; exact (dypos _).le
  · exact subB (pdec _ _ _ _ (by omega)) (pdec _ _ _ _ (by omega))

theorem regTensor (A B : Band) (ha : smooth A) (hc : smooth B)
    (x : F) (b : ℝ) (hb : 0 ≤ b) (h : envelope x b) :
    ‖(tensor A B).op x‖ ≤ 2^2*b := by
  apply (bound _ _ (by positivity)).mpr
  intro k
  change ‖(tensor A B).run x k‖ ≤ _
  apply sumBound _ _ _ (by positivity)
  intro i _
  have u : ‖(tensor A B).entry k i‖ ≤ dy (rad i-2) := by
    change ‖A.coeff k.1 i.1 * B.coeff k.2 i.2‖ ≤ _
    rw [norm_mul,rad]
    rcases le_total i.1 i.2 with l|l
    · rw [max_eq_right l]
      exact (mul_le_of_le_one_left (norm_nonneg _) (A.unit _ _)).trans (hc _ _)
    · rw [max_eq_left l]
      exact (mul_le_of_le_one_right (norm_nonneg _) (B.unit _ _)).trans (ha _ _)
  rw [norm_mul]
  apply (mul_le_mul u ((h i).trans (raiseEnv _ ((rad i-2)+2) (by omega) b hb))
    (norm_nonneg _) (dypos _).le).trans
  rw [dy,pow_add,mul_assoc,← mul_assoc,← mul_pow]
  norm_num

theorem regularize (x : F) (b : ℝ) (hb : 0 ≤ b) (h : envelope x b) :
    ‖mix x‖ ≤ 2^2*b := by
  rw [formula]
  exact addBound _ _ _ (addBound _ _ _ (regTensor _ _ smoothJ smoothJ _ _ hb h)
    (regTensor _ _ smoothP smoothP _ _ hb h))
    (((convolution tau unit).contraction _).trans (regTensor _ _ smoothJ smoothP _ _ hb h))

end
end Escape
