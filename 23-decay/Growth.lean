import Radicals
open Six ReachBudget
namespace Mult
noncomputable section

def cost : ℕ → ℕ
  | 0 => 0
  | n+1 => cost n + if n < 3 then n else n-1
theorem balance (n : ℕ) : cost n + (n-3) = tri n := by
  induction n with
  | zero => rfl
  | succ n ih => rw [cost, tri]; split <;> omega
theorem epsCost (n : ℕ) : 2*n-3 ≤ cost n := by
  induction n with
  | zero => decide
  | succ n ih =>
    rw [cost]
    by_cases hn : n < 3
    · rcases (show n=0 ∨ n=1 ∨ n=2 by omega) with rfl|rfl|rfl <;> decide
    · split <;> omega
theorem together (a b : ℕ) : cost a + cost b ≤ cost (a+b) := by
  induction b with
  | zero => simp [cost]
  | succ b ih =>
    change cost a + cost (b+1) ≤ cost ((a+b)+1)
    rw [cost,cost]
    split <;> split <;> omega

theorem offset (a k : ℕ) (ha : 2 ≤ a) :
    cost a + tri k + k ≤ cost (a+k) := by
  induction k with
  | zero => simp [tri]
  | succ k ih =>
    change cost a + tri (k+1) + (k+1) ≤ cost ((a+k)+1)
    rw [tri,cost]
    split <;> omega

theorem pay (a i k : ℕ) (ha : 2 ≤ a) (hi : i ≤ k) (hp : i = 0 → k = 0) :
    cost a + (cost i + (2*k-i)) ≤ cost (a+k) := by
  have H := offset a k ha
  have B := balance i
  by_cases h : i=0
  · subst i; have e := hp rfl; subst k; simp [cost]
  have D : tri i + (k-i) ≤ tri k := by
    clear H B; induction k with
    | zero => omega
    | succ k ih =>
      by_cases hh : i = k+1
      · rw [hh]; simp
      · rw [tri]; specialize ih (by omega) (by omega); omega
  omega

theorem epsBound (n : ℕ) : ‖eps n‖ ≤ (2:ℝ)^cost n :=
  (epsB n).trans (pow_le_pow_right₀ (by norm_num) (epsCost n))

-- The coefficient of λ^k in (sqrt(1+λ)-1)^i.
def H : ℕ → ℕ → K
  | 0, k => if k = 0 then 1 else 0
  | i+1, k => D k fun a b => root a * H i b
theorem hzero (i k : ℕ) (hk : k < i) : H i k = 0 := by
  induction i generalizing k with
  | zero => omega
  | succ i ih =>
    rw [H]
    apply Finset.sum_eq_zero
    intro a ha
    change root a * H i (k-a) = 0
    have := Finset.mem_range.mp ha
    by_cases h : a=0
    · rw [h,rootEq]; simp [rtStep]
    · rw [ih (k-a) (by omega), mul_zero]
theorem hbound (i k : ℕ) : ‖H i k‖ ≤ (2:ℝ)^(2*k-i) := by
  induction i generalizing k with
  | zero =>
    rw [H]
    split
    · simp_all
    · rw [norm_zero]; positivity
  | succ i ih =>
    rw [H]
    apply db
    intro a b hab
    by_cases h : a = 0
    · rw [h,rootEq, show rtStep root 0 = 0 by rfl, zero_mul,norm_zero]; positivity
    by_cases h' : b < i
    · rw [hzero _ _ h',mul_zero,norm_zero]; positivity
    exact mb (rootB a) (ih b) (by omega)

end
end Mult
