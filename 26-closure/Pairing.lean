import Protected
import Difference
open Six Reach ReachBudget
namespace Bit
noncomputable section
abbrev S := ℕ → K
def A (e : Bool) (s : S) := Q (action e s)
def normalized (s : S) := s 0 = 0 ∧ s 1 = 0
theorem normA (s : S) (e : Bool) : normalized (A e s) := by
  simp [normalized,A,Q]

theorem nonexp (s : S) (M : ℝ) (hs : supB s M) (e : Bool) :
    supB (A e s) M :=
  qBound _ _ (fun _ => actionBound _ _ _ _ ((norm_nonneg _).trans (hs 0)) (fun j _ => hs j))

theorem second (s : S) (h : normalized s) (e : Bool) :
    A e s 2 = (if e then 7 else 5)*s 2 + s 3 := by
  cases e <;> norm_num [A,Q,action,Finset.sum_range_succ,j,tri,poly,Nat.choose,h.1,h.2] <;> ring

theorem odd (e : Bool) : ‖(if e then (7:K) else 5)‖ = 1 := by
  have a : ‖((5:ℕ):K)‖ = 1 := Padic.norm_natCast_eq_one_iff.mpr (by decide)
  have b : ‖((7:ℕ):K)‖ = 1 := Padic.norm_natCast_eq_one_iff.mpr (by decide)
  cases e
  · simpa using a
  · simpa using b

theorem actionSub (e : Bool) (s t : S) : A e s - A e t = A e (s-t) := by
  have H (k : ℕ) : action e (s-t) k = action e s k - action e t k := by
    simp [action,mul_sub,Finset.sum_sub_distrib]
  funext k
  rw [Pi.sub_apply]
  simp only [A,Q,H]
  split <;> ring

def lead (s : S) := normalized s ∧ ‖s 2‖ = 1/2 ∧ ∀ k ≥ 3, ‖s k‖ ≤ 1/4

theorem difference (s : S) (hz : normalized s) (h : supB s 1) (hu : ‖s 2‖=1) :
    lead (A true s - A false s) := by
  refine ⟨⟨by simp [(normA s true).1,(normA s false).1],
    by simp [(normA s true).2,(normA s false).2]⟩,?_,?_⟩
  · rw [Pi.sub_apply,second s hz,second s hz]
    simp only [↓reduceIte,Bool.false_eq_true]
    rw [show (7:K)*s 2+s 3-(5*s 2+s 3)=2*s 2 by ring,norm_mul,normTwo,hu,mul_one]
  intro k hk
  rw [Pi.sub_apply]
  by_cases z : k=3
  · subst k
    have L : A true s 3 - A false s 3 = 12*s 2 + 4*s 3 := by
      norm_num [A,Q,action,Finset.sum_range_succ,j,tri,poly,Nat.choose,hz.1,hz.2]
      ring
    rw [L]
    have c (i : ℕ) (n : ℕ) : ‖((n:K)*2^2)*s i‖ ≤ 1/4 := by
      rw [norm_mul]
      apply (mul_le_of_le_one_right (norm_nonneg _) (h _)).trans

      exact (dec n 2 2 le_rfl).trans (by norm_num [dy])
    apply (Padic.nonarchimedean _ _).trans
    exact max_le (by convert c 2 3 using 1; norm_num) (by convert c 3 1 using 1; norm_num)
  have low (e : Bool) : ‖A e s k - s (k+1)‖ ≤ 1/4 := by
    unfold A Q
    simp only [show ¬k<2 by omega, ↓reduceIte]
    rw [add_sub_right_comm]
    apply (Padic.nonarchimedean _ _).trans
    apply max_le
    · unfold action
      rw [Finset.sum_range_succ,jshift,one_mul,add_sub_cancel_right]
      apply sumBound _ _ _ (by norm_num)
      intro i hi
      rw [norm_mul]
      apply (mul_le_of_le_one_right (norm_nonneg _) (h _)).trans
      exact (jdec e k i 2 (by omega) (Nat.le_of_lt_succ (Finset.mem_range.mp hi))).trans
        (by norm_num [dy])
    · rw [norm_mul,qfactor]
      apply (mul_le_of_le_one_right (dypos _).le (actionBound e s 1 1 (by norm_num)
        (fun i _ => h i))).trans
      have m : 2 ≤ tri k := (show 2 ≤ tri 3 by decide).trans (mono _ _ hk)
      exact (pow_le_pow_of_le_one (by norm_num : (0:ℝ) ≤ 1/2) (by norm_num) m).trans (by norm_num)
  simpa using Escape.subB (low true) (low false)

theorem preserve (s : S) (h : lead s) (e : Bool) : lead (A e s) := by
  have H : supB s (1/2) := by
    intro i
    rcases (show i=0 ∨ i=1 ∨ i=2 ∨ i≥3 by omega) with rfl|rfl|rfl|hi
    · rw [h.1.1,norm_zero]; norm_num
    · rw [h.1.2,norm_zero]; norm_num
    · exact h.2.1.le
    · exact (h.2.2 i hi).trans (by norm_num)
  refine ⟨normA _ _,?_,?_⟩
  · rw [second s h.1]
    have val : ‖(if e then (7:K) else 5)*s 2‖ = 1/2 := by rw [norm_mul,odd,h.2.1,one_mul]
    exact (protect _ _ (1/4) (by rw [add_sub_cancel_left]; exact h.2.2 3 le_rfl)
      (by rw [val]; norm_num)).trans val
  · intro k hk
    have E : ‖A e s k - s (k+1)‖ ≤ 1/4 :=
      (qShift e s (1/2) (by norm_num) H k hk).trans (by norm_num)
    simpa using (Padic.nonarchimedean (A e s k - s (k+1)) (s (k+1))).trans
      (max_le E (h.2.2 _ (by omega)))

theorem pair (s : S) (hz : normalized s) (h : supB s 1) (hu : ‖s 2‖=1)
    (w : List Bool) :
    (1:ℝ)/2 ≤ ‖unforced (A true s) w 2‖ ∨ (1:ℝ)/2 ≤ ‖unforced (A false s) w 2‖ := by
  have G : ∀ a b, lead (a-b) → lead (unforced a w - unforced b w) := by
    induction w with
    | nil => exact fun _ _ u => u
    | cons e w ih =>
      intro a b ab
      apply ih (A e a) (A e b)
      rw [actionSub]
      exact preserve _ ab e
  have E := (G _ _ (difference s hz h hu)).2.1
  rw [Pi.sub_apply,sub_eq_add_neg] at E
  apply le_max_iff.mp
  rw [← E]
  exact (Padic.nonarchimedean _ _).trans (by rw [norm_neg])
end
end Bit
