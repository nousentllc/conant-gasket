import Envelope
open Reach ReachBudget Six Escape Mult
namespace Fast
noncomputable section

def pureStep (e f : Bool) := (tensor (J e) (J f)).op
def leak (e f : Bool) (x : F) := (tensor (P e) (P f)).op x +
    (convolution tau unit).op ((tensor (J e) (P f)).op x)

theorem exactSplit (e f : Bool) (x h : F) :
    op e f x - pureStep e f h = op e f (x-h) + leak e f h :=
  separate tau unit e f x h

theorem pullGain (e : Bool) (k i : ℕ) : ‖pull e k i‖ ≤ dy i := by
  rcases lt_trichotomy k i with h|h|h
  · rw [localP e k i h,norm_zero]; exact (dypos i).le
  · subst k
    simp only [pull,show ¬2*i+1 < i by omega,↓reduceIte,diagP,Nat.sub_self,pow_zero,mul_one]
    push_cast
    rw [norm_pow,normTwo]
    exact le_rfl
  · rw [pull]
    split
    · rw [norm_zero]; exact (dypos i).le
    · apply dec
      have v := mono (i+1) k h
      rw [tri] at v
      omega

theorem cancelWeight (i : ℕ) (b : ℝ) : dy i * (2^i*b) = b := by
  rw [dy,← mul_assoc,← mul_pow]
  norm_num

theorem scaledPP (e f : Bool) (h : F) (b : ℝ) (hb : 0 ≤ b) (env : envelope h b) :
    ‖(tensor (P e) (P f)).op h‖ ≤ b := by
  apply (bound _ _ hb).mpr
  intro k
  change ‖(tensor (P e) (P f)).run h k‖ ≤ b
  apply sumBound _ _ _ hb
  intro i _
  have gain : ‖(tensor (P e) (P f)).entry k i‖ ≤ dy (rad i) := by
    apply productSmall ((P e).unit _ _) ((P f).unit _ _)
    unfold rad
    rcases le_total i.1 i.2 with h|h
    · rw [max_eq_right h]; exact Or.inr (pullGain _ _ _)
    · rw [max_eq_left h]; exact Or.inl (pullGain _ _ _)
  rw [norm_mul]
  exact (mul_le_mul gain (env i) (norm_nonneg _) (dypos _).le).trans (cancelWeight _ _).le

-- The J ⊗ P part can retain the first coordinate's weight. Convolution
-- removes that weight because tau vanishes on the vertical axis.
theorem scaledJP (e f : Bool) (h : F) (b : ℝ) (hb : 0 ≤ b) (env : envelope h b)
    (k : Grid) : ‖(tensor (J e) (P f)).op h k‖ ≤ 2^k.1*(2*b) := by
  change ‖(tensor (J e) (P f)).run h k‖ ≤ _
  apply sumBound _ _ _ (by positivity)
  intro i hi
  have ii : i.1 < k.1+2 := Finset.mem_range.mp (Finset.mem_product.mp hi).1
  rw [norm_mul,← mul_assoc,← pow_succ]
  by_cases u : rad i ≤ k.1+1
  · exact (mul_le_of_le_one_left (norm_nonneg _) ((tensor (J e) (P f)).unit k i)).trans
      ((env i).trans (raiseEnv _ _ u b hb))
  have g : ‖(tensor (J e) (P f)).entry k i‖ ≤ dy (rad i) := by
    apply productSmall ((J e).unit _ _) ((P f).unit _ _)
    rw [rad,max_eq_right (by unfold rad at u; omega : i.1 ≤ i.2)]
    exact Or.inr (pullGain _ _ _)
  exact (mul_le_mul g (env i) (norm_nonneg _) (dypos _).le).trans
    ((cancelWeight _ _).le.trans (le_mul_of_one_le_left hb (one_le_pow₀ (by norm_num))))

theorem convGain (k i : Grid) : ‖convEntry tau k i‖ ≤ dy i.1 := by
  rw [convEntry]
  split
  · rename_i le
    rcases lt_or_eq_of_le le.1 with h|h
    · rw [norm_mul,norm_pow,normTwo]
      apply (mul_le_of_le_one_left (by positivity) ((coord _ _).trans unit)).trans
      apply pow_le_pow_of_le_one (by norm_num) (by norm_num)
      have t := Nat.mul_le_mul_left i.1 (show 1 ≤ k.1-i.1 by omega)
      unfold cross
      omega
    · have z : tau (k-i) = 0 := by
        change tau (k.1-i.1,k.2-i.2) = 0
        rw [h,Nat.sub_self,divX]
      rw [z,zero_mul,norm_zero]; exact (dypos _).le
  · rw [norm_zero]; exact (dypos _).le

theorem leakBound (e f : Bool) (h : F) (b : ℝ) (hb : 0 ≤ b) (env : envelope h b) :
    ‖leak e f h‖ ≤ 2*b := by
  apply addBound _ _ _ ((scaledPP e f h b hb env).trans (by linarith))
  apply (bound _ _ (by positivity)).mpr
  intro k
  change ‖(convolution tau unit).run _ k‖ ≤ _
  apply sumBound _ _ _ (by positivity)
  intro i _
  rw [norm_mul]
  exact (mul_le_mul (convGain k i) (scaledJP e f h b hb env i)
    (norm_nonneg _) (dypos _).le).trans (cancelWeight _ _).le

def pureWalk (x : F) : Address → F
  | [] => x
  | d::w => pureWalk (pureStep d.1 d.2 x) w

theorem propagation (w : Address) (x h : F) (b : ℝ) (hb : 0 ≤ b)
    (env : envelope h b) (seed : ‖x-h‖ ≤ b) :
    ‖walk x w - pureWalk h w‖ ≤ 2^w.length*b := by
  induction w generalizing x h b with
  | nil => simpa [walk,pureWalk] using seed
  | cons d w ih =>
    rw [walk,pureWalk,List.length_cons,pow_succ,mul_assoc]
    apply ih _ _ _ (by positivity) (envTensor _ _ _ _ hb env)
    rw [op,separate tau unit]
    exact addBound _ _ _ ((concrete _ _ _).trans (seed.trans (by linarith)))
      (leakBound _ _ _ _ hb env)
end
end Fast
