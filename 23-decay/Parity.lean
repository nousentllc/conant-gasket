import Low
open Six Reach Mult
namespace Escape
noncomputable section

-- Improved tail in the second variable. A product with two positive
-- first degrees earns one extra power of 2 beyond the cost bound.
theorem gap (a b : ℕ) (ha : 0 < a) (hb : 0 < b) :
    cost a + cost b + 1 ≤ cost (a+b) := by
  induction b with
  | zero => omega
  | succ b ih =>
    by_cases h : b=0
    · subst b
      simp [cost]; split <;> omega
    specialize ih (by omega)
    change cost a + cost (b+1) + 1 ≤ cost ((a+b)+1)
    rw [cost,cost]
    split <;> split <;> omega

theorem extra (x y : ℕ) : ‖coeff (x,y+1)‖ * 2 ≤ (2:ℝ)^(cost x+cost (y+1)) := by
  by_cases hx : x=0
  · subst x; rw [noX,norm_zero,zero_mul]; positivity
  by_cases hx' : x=1
  · subst x; rw [linearX,norm_zero,zero_mul]; positivity
  have pos : 0 < cost x := by have := epsCost x; omega
  rw [fixed]
  simp only [step,hx,↓reduceIte,norm_neg]
  rw [show cost x+cost (y+1) = (cost x+cost (y+1)-1)+1 by omega,pow_succ]
  apply mul_le_mul_of_nonneg_right _ (by norm_num)
  apply db
  intro j z hj
  apply (Padic.nonarchimedean _ _).trans
  apply max_le
  · apply db
    intro i p hip
    by_cases ai : i=0
    · rw [ai,show eps 0=0 by rw [epsEq]; rfl,mul_zero,zero_mul,norm_zero]; positivity
    by_cases ap : p=0
    · rw [ap,noX,mul_zero,norm_zero]; positivity
    have A := gap i p (by omega) (by omega)
    have B := together (j+1) z
    rw [hip] at A
    rw [show j+1+z=y+1 by omega] at B
    exact mb (mb (epsBound _) (epsBound _) le_rfl) (majorant p z) (by omega)
  · apply db
    intro p k hpk
    apply db
    intro s m hsm
    unfold corr
    split
    · rename_i hc
      have A := gap (j+1) s (by omega) hc.2
      have B := together p k
      have C := together (j+1+s) m
      rw [hpk] at B
      rw [show j+1+s+m = y+1 by omega] at C
      have U := shifted coeff majorant p (j+1+s) k m hc.1 (by omega)
      rw [hpk, show j+1+s+m = y+1 by omega] at U
      exact mb (epsBound _) (mb (majorant _ _) U le_rfl) (by omega)
    · rw [mul_zero,norm_zero]; positivity

theorem tauY (p : Grid) (h : 0 < p.2) : ‖tau p‖ ≤ 1/2 := by
  rcases p with ⟨x,_|y⟩
  · exact absurd h (Nat.lt_irrefl _)
  change ‖coeff (x,y+1) * 2^wt (x,y+1)‖ ≤ _
  rw [norm_mul,norm_pow,normTwo,one_div,inv_pow,← div_eq_mul_inv]
  apply (div_le_iff₀ (by positivity)).mpr
  have A : cost x+cost (y+1) ≤ wt (x,y+1) := by
    change _ ≤ ReachBudget.tri x + ReachBudget.tri (y+1)
    have := balance x
    have := balance (y+1)
    omega
  have B := (extra x y).trans (pow_le_pow_right₀ (by norm_num) A)
  linarith

theorem pHigh (e : Bool) (k i : ℕ) (hk : 2 ≤ k) : ‖pull e k i‖ ≤ 1/2 := by
  by_cases k3 : 3 ≤ k
  · simpa [dy] using pdec e k i 1 k3
  have ke : k=2 := by omega
  subst k
  by_cases hi : i>2
  · rw [localP _ _ _ hi,norm_zero]; norm_num
  have two (n : ℕ) : ‖(n:K) * 2‖ ≤ 1/2 := by simpa [dy] using dec n 1 1 le_rfl
  rcases (show i=0 ∨ i=1 ∨ i=2 by omega) with rfl|rfl|rfl <;>
    cases e <;> norm_num [pull,poly,Nat.choose,Finset.sum_range_succ,ReachBudget.tri,normTwo]
  all_goals have a := two 2; have b := two 3; norm_num at a b; assumption

theorem jHigh (e : Bool) (k i : ℕ) (hk : 2 ≤ k) (hi : i ≤ 2) (ne : k ≠ 2 ∨ i ≠ 2) :
    ‖j e k i‖ ≤ 1/2 := by
  by_cases k3 : 3 ≤ k
  · simpa [dy] using jdec e k i 1 k3 (by omega)
  have ke : k=2 := by omega
  subst k
  rcases (show i=0 ∨ i=1 by omega) with rfl|rfl <;>
    cases e <;> norm_num [j,poly,Nat.choose,Finset.sum_range_succ,ReachBudget.tri,normTwo]
theorem jOdd (e : Bool) : ‖j e 2 2‖ = 1 := by
  have a : ‖((3:ℕ):K)‖ = 1 := Padic.norm_natCast_eq_one_iff.mpr (by decide)
  have b : ‖((5:ℕ):K)‖ = 1 := Padic.norm_natCast_eq_one_iff.mpr (by decide)
  norm_num at a b
  cases e <;> norm_num [j,poly,Nat.choose,Finset.sum_range_succ,a,b]
end
end Escape
