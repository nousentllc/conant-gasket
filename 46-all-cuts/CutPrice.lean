import CutCells
/- Generalizes the price argument of 33-power-law/R18Tau.lean at 902da03
   from the square root to the inverse root for arbitrary Cut.b q. -/
open Reach Six ReachBudget Mult
namespace Cut
noncomputable section
def price (x y : ℕ) := 2*x+y-2+x*y/2

theorem mainCost (d i p z : ℕ) (hi : 1 ≤ i) (hp : 1 ≤ p) :
    2*d-3+(2*i-3)+price p z ≤ price (i+p) (d+z) := by
  have h : 2*d + p*z ≤ (i+p)*(d+z) := by
    rw [Nat.mul_add]
    exact Nat.add_le_add (Nat.mul_le_mul_right _ (by omega)) (Nat.mul_le_mul_right _ (by omega))
  unfold price
  omega

theorem corrCost (d p s k m i j : ℕ) (hd : 1 ≤ d) (hp : 2 ≤ p) (hs : 1 ≤ s)
    (hi : 1 ≤ i) (ik : i ≤ k) (jm : j ≤ m) :
    2*d-3 + (price p s + (price i j + (2*k-i) + (2*m-j))) ≤ price (p+k) (d+s+m) := by
  have h : p*s + i*j + 2*d + 2*k + 2*m ≤ (p+k)*(d+s+m) := by
    have a := Nat.mul_le_mul_right d hp
    have b := Nat.mul_le_mul_right m hp
    have c := Nat.mul_le_mul_left k (show 2 ≤ d+s by omega)
    have t := Nat.mul_le_mul ik jm
    rw [Nat.add_mul,Nat.mul_add p,Nat.mul_add p,Nat.mul_add k]
    omega
  unfold price
  omega

theorem rawTau (q x y : ℕ) : ‖coeff q (x,y)‖ ≤ (2:ℝ)^price x y := by
  induction y using Nat.strong_induction_on generalizing x with
  | ind y ih =>
    by_cases hx : x=0
    · rw [hx,noX,norm_zero]; positivity
    cases y with
    | zero =>
      rw [axis]
      exact (epsB q x).trans (pow_le_pow_right₀ (by norm_num) (by unfold price; omega))
    | succ y =>
      rw [fixed]
      simp only [step,hx,↓reduceIte,norm_neg]
      apply db
      intro r z hr
      apply (Padic.nonarchimedean _ _).trans
      apply max_le
      · apply db
        intro i p hip
        by_cases a : i=0
        · rw [a,show eps q 0=0 by rw [epsEq]; rfl,mul_zero,zero_mul,norm_zero]; positivity
        by_cases b : p=0
        · rw [b,noX,mul_zero,norm_zero]; positivity
        have h := mainCost (r+1) i p z (by omega) (by omega)
        rw [hip,show r+1+z=y+1 by omega] at h
        exact mb (mb (epsB q _) (epsB q _) le_rfl) (ih z (by omega) p) h
      · apply db
        intro p k hpk
        apply db
        intro s m hsm
        unfold corr
        split
        · rename_i hc
          let b := price x (y+1) - (2*(r+1)-3 + price p s)
          have lo : 2*(r+1)-3 + price p s ≤ price x (y+1) := by
            have t := Nat.mul_le_mul (show p ≤ x by omega) (show s ≤ y+1 by omega)
            have a := Nat.mul_le_mul_right (r+1) hc.1
            have f : p*s+2*(r+1) ≤ x*(y+1) := by
              apply le_trans _ (Nat.mul_le_mul (show p ≤ x by omega) (show s+(r+1) ≤ y+1 by omega))
              rw [Nat.mul_add p s]; omega
            unfold price; omega
          have u : ‖sub q (coeff q) k m‖ ≤ (2:ℝ)^b := by
            apply sumBound _ _ _ (by positivity)
            intro i hi
            apply sumBound _ _ _ (by positivity)
            intro j hj
            by_cases a : i=0
            · rw [a,noX,zero_mul,zero_mul,norm_zero]; positivity
            have ik := Finset.mem_range.mp hi
            have jm := Finset.mem_range.mp hj
            have h := corrCost (r+1) p s k m i j (by omega) hc.1 hc.2 (by omega) (by omega) (by omega)
            rw [hpk,show r+1+s+m=y+1 by omega] at h
            exact mb (mb (ih j (by omega) i) (boundP (root q) i k (fun l _ => rootB q l)) le_rfl) (boundP (root q) j m (fun l _ => rootB q l)) (by unfold b; omega)
          exact mb (epsB q _) (mb (ih s (by omega) p) u le_rfl) (by unfold b; omega)
        · rw [mul_zero,norm_zero]; positivity

/-- Explicit form for the unscaled coefficients, with integer floor. -/
theorem denominator (q p s : ℕ)  :
    ‖raw (tau q) (p,s)‖ ≤ (2:ℝ)^(2*p+s-2+p*s/2) := by
  rw [rawEq]
  exact rawTau q p s
end
end Cut

