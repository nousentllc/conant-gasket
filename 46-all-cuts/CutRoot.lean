import Identity

/- The coefficient model is the one used by 27-identity.  We invert the
   polynomial (1+z)^b-1 directly, avoiding fractional binomial coefficients. -/
open Six Reach ReachBudget Mult
namespace Cut
noncomputable section
def b (q : ℕ) := 4*q+2
def powers (t : ℕ → K) : ℕ → ℕ → K
  | 0,k => if k = 0 then 1 else 0
  | _i+1,0 => 0
  | i+1,k+1 => D k fun a c => t (a+1) * powers t i c

theorem localP (t u : ℕ → K) (i k : ℕ) (h : ∀ j ≤ k, t j = u j) :
    powers t i k = powers u i k := by
  induction i generalizing k with
  | zero => rfl
  | succ i ih =>
    cases k with
    | zero => rfl
    | succ k =>
      rw [powers,powers]
      apply dc
      intro a c hac
      rw [h (a+1) (by omega), ih c (fun j hj => h j (by omega))]

theorem pzero (t : ℕ → K) (i k : ℕ) (hk : k < i) : powers t i k = 0 := by
  induction i generalizing k with
  | zero => omega
  | succ i ih =>
    cases k with
    | zero => rfl
    | succ k =>
      rw [powers]; apply Finset.sum_eq_zero
      intro a _
      change t (a+1)*powers t i (k-a) = 0
      rw [ih (k-a) (by omega), mul_zero]

theorem boundP (t : ℕ → K) (i k : ℕ) (h : ∀ j ≤ k, ‖t j‖ ≤ (2:ℝ)^(2*j-1)) :
    ‖powers t i k‖ ≤ (2:ℝ)^(2*k-i) := by
  induction i generalizing k with
  | zero =>
    rw [powers]; split
    · simp_all
    · rw [norm_zero]; positivity
  | succ i ih =>
    cases k with
    | zero => rw [powers,norm_zero]; positivity
    | succ k =>
      rw [powers]; apply db
      intro a c hac
      by_cases hc : c < i
      · rw [pzero _ _ _ hc,mul_zero,norm_zero]; positivity
      exact mb (h (a+1) (by omega)) (ih c (fun j hj => h j (by omega))) (by omega)

/-- Coefficient of degree n+1 in H(z)-b, H(Z)=((1+Z)^b-1)/Z. -/
def tail (q : ℕ) (t : ℕ → K) (n : ℕ) :=
  ∑ i ∈ Finset.range (4*q+1), ((b q).choose (i+2) : K)*powers t (i+1) (n+1)

theorem tailB (q : ℕ) (t : ℕ → K) (n : ℕ)
    (h : ∀ j ≤ n+1, ‖t j‖ ≤ (2:ℝ)^(2*j-1)) : ‖tail q t n‖ ≤ (2:ℝ)^(2*n+1) := by
  apply sumBound _ _ _ (by positivity)
  intro i _
  have hn : ‖((b q).choose (i+2) : K)‖ ≤ (2:ℝ)^0 := by
    simpa using Padic.norm_int_le_one (p:=2) ((b q).choose (i+2))
  exact mb hn (boundP t _ _ h) (by omega)

def rtStep (q : ℕ) (t : ℕ → K) : ℕ → K
  | 0 => 0
  | 1 => 1/(b q : K)
  | n+2 => -(D n fun i j => t (i+1)*tail q t j)/(b q : K)
def root (q : ℕ) := fix id (rtStep q)
theorem rootEq (q n : ℕ) : root q n = rtStep q (root q) n := by
  apply equation (r:=id) (F:=rtStep q)
  intro a x y h
  simp only [id_eq] at h
  match a with
  | 0 | 1 => rfl
  | n+2 =>
    simp only [rtStep]; congr 2
    apply dc
    intro i j hij
    rw [h (i+1) (by omega)]
    congr 1
    apply Finset.sum_congr rfl
    intro l _
    rw [localP x y _ _ (fun k hk => h k (by omega))]

theorem normB (q : ℕ) : ‖(b q : K)‖ = 1/2 := by
  have h : ‖((2*q+1:ℕ):K)‖ = 1 :=
    Padic.norm_natCast_eq_one_iff.mpr (Nat.prime_two.coprime_iff_not_dvd.mpr (by omega))
  rw [show b q = 2*(2*q+1) by unfold b; omega,Nat.cast_mul,Nat.cast_ofNat,
      norm_mul,normTwo,h,mul_one]

theorem rootB (q n : ℕ) : ‖root q n‖ ≤ (2:ℝ)^(2*n-1) := by
  induction n using Nat.strong_induction_on with
  | ind n ih =>
    rw [rootEq]
    match n with
    | 0 => norm_num [rtStep]
    | 1 => norm_num [rtStep,norm_div,normB]
    | n+2 =>
      rw [rtStep,norm_div,norm_neg,normB,div_div_eq_mul_div,div_one,
        show 2*(n+2)-1 = (2*n+2)+1 by omega,pow_succ]
      apply mul_le_mul_of_nonneg_right _ (by norm_num)
      apply db
      intro i j hij
      exact mb (ih (i+1) (by omega)) (tailB q _ j (fun k hk => ih k (by omega))) (by omega)

def beta (q : ℕ) := 4*q+1
theorem normBeta (q : ℕ) : ‖(beta q : K)‖ = 1 :=
  Padic.norm_natCast_eq_one_iff.mpr (Nat.prime_two.coprime_iff_not_dvd.mpr
    (by unfold beta; omega))

def epStep (q : ℕ) (t : ℕ → K) : ℕ → K
  | 0 => 0
  | 1 => 1/(beta q : K)
  | n+2 => -(D n fun i j => t (i+1)*tail q (root q) j)/(beta q : K)
def eps (q : ℕ) := fix id (epStep q)
theorem epsEq (q n : ℕ) : eps q n = epStep q (eps q) n := by
  apply equation (r:=id) (F:=epStep q)
  intro a x y h
  simp only [id_eq] at h
  match a with
  | 0 | 1 => rfl
  | n+2 =>
    simp only [epStep]; congr 2
    apply dc
    intro i j hij
    rw [h (i+1) (by omega)]

theorem epsB (q n : ℕ) : ‖eps q n‖ ≤ (2:ℝ)^(2*n-3) := by
  induction n using Nat.strong_induction_on with
  | ind n ih =>
    rw [epsEq]
    match n with
    | 0 => norm_num [epStep]
    | 1 => norm_num [epStep,norm_div,normBeta]
    | n+2 =>
      rw [epStep,norm_div,norm_neg,normBeta,div_one]
      apply db
      intro i j hij
      exact mb (ih (i+1) (by omega)) (tailB q _ j (fun k _ => rootB q k)) (by omega)
end
end Cut
