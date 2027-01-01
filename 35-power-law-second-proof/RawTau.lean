import Count
open Six Reach ReachBudget Mult
-- The quadratic bound for the unscaled coefficients of τ:
-- at (i,j), i ≥ 1, the denominator is at most 2^(2i+j-2+ij/2).
namespace Local
noncomputable section

def bet (i j : ℕ) := (4*i+2*j+i*j-4)/2

def steep (X : Series) :=
  (∀ j, X (0,j) = 0) ∧ ∀ i j, ‖X (i+1,j)‖ ≤ (2:ℝ)^bet (i+1) j

theorem epsZero : eps 0 = 0 := by rw [epsEq]; rfl
theorem epsE (n : ℕ) : ‖eps (n+1)‖ ≤ (2:ℝ)^(2*n) :=
  (epsB _).trans (pow_le_pow_right₀ (by norm_num) (by omega))

theorem subSteep (X : Series) (h : steep X) (k m : ℕ) :
    ‖sub X (k+1) m‖ ≤ (2:ℝ)^((6*k+4*m+2+(k+1)*m)/2) := by
  apply sumBound _ _ _ (by positivity)
  intro i hi
  apply sumBound _ _ _ (by positivity)
  intro j hj
  have hik := Finset.mem_range.mp hi
  have hjm := Finset.mem_range.mp hj
  cases i with
  | zero => rw [h.1,zero_mul,zero_mul,norm_zero]; positivity
  | succ i =>
    refine mb (mb (h.2 i j) (hbound (i+1) (k+1)) le_rfl) (hbound j m) ?_
    unfold bet
    have a : (i+1)*j ≤ (k+1)*m := Nat.mul_le_mul (by omega) (by omega)
    omega

theorem subZero (X : Series) (h : steep X) (m : ℕ) : sub X 0 m = 0 := by
  unfold sub
  rw [Finset.sum_range_one]
  exact Finset.sum_eq_zero fun j _ => by rw [h.1,zero_mul,zero_mul]

theorem first (i p j z : ℕ) :
    2*j+2*i+bet (p+1) z ≤ bet (i+p+2) (j+z+1) := by
  unfold bet
  have e : (i+p+2)*(j+z+1) = i*j+i*z+i+p*j+p*z+p+2*j+2*z+2 := by ring
  have f : (p+1)*z = p*z+z := by ring
  rw [e,f]
  omega

theorem second (p k j s m : ℕ) :
    2*j+(bet (p+2) (s+1)+(6*k+4*m+2+(k+1)*m)/2) ≤ bet (p+2+(k+1)) (j+(s+1)+m+1) := by
  unfold bet
  have e : (p+2+(k+1))*(j+(s+1)+m+1) =
      p*j+p*s+2*p+p*m+k*j+k*s+2*k+k*m+3*j+3*s+3*m+6 := by ring
  have f : (p+2)*(s+1) = p*s+p+2*s+2 := by ring
  have g : (k+1)*m = k*m+m := by ring
  rw [e,f,g]
  omega

theorem keepSteep (X : Series) (h : steep X) : steep (step X) := by
  refine ⟨fun j => by simp [step],?_⟩
  intro x y
  simp only [step,Nat.succ_ne_zero,↓reduceIte]
  cases y with
  | zero =>
    refine (epsE x).trans (pow_le_pow_right₀ (by norm_num) ?_)
    unfold bet; omega
  | succ y =>
    rw [norm_neg]
    apply db
    intro j z hj
    apply (Padic.nonarchimedean _ _).trans
    apply max_le
    · apply db
      intro i p hip
      cases i with
      | zero => rw [epsZero,mul_zero,zero_mul,norm_zero]; positivity
      | succ i =>
      cases p with
      | zero => rw [h.1,mul_zero,norm_zero]; positivity
      | succ p =>
        refine mb (mb (epsE j) (epsE i) le_rfl) (h.2 p z) ?_
        have a := first i p j z
        rwa [show i+p+2 = x+1 by omega,show j+z+1 = y+1 by omega] at a
    · apply db
      intro p k hpk
      apply db
      intro s m hsm
      unfold corr
      split
      · rename_i hc
        cases k with
        | zero => rw [subZero X h,mul_zero,mul_zero,norm_zero]; positivity
        | succ k =>
          obtain ⟨p,rfl⟩ : ∃ q, p = q+2 := ⟨p-2,by omega⟩
          obtain ⟨s,rfl⟩ : ∃ q, s = q+1 := ⟨s-1,by omega⟩
          refine mb (epsE j) (mb (h.2 (p+1) (s+1)) (subSteep X h k m) le_rfl) ?_
          have a := second p k j s m
          rwa [show p+2+(k+1) = x+1 by omega,show j+(s+1)+m+1 = y+1 by omega] at a
      · rw [mul_zero,norm_zero]; positivity

theorem rawTau : steep coeff := by
  have h (n : ℕ) : steep (iter step n) := by
    induction n with
    | zero => exact ⟨fun _ => rfl,fun _ _ => by simp only [iter,norm_zero]; positivity⟩
    | succ n ih => exact keepSteep _ ih
  exact ⟨noX,fun i j => (h (j+1)).2 i j⟩
end
end Local
#print axioms Local.rawTau
