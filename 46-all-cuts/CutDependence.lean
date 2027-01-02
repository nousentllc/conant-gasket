import Precision
open Six Reach ReachBudget Mult Precision
namespace Cut
noncomputable section
variable {q r j : ℕ}

theorem invNear {x y : K} {a : ℕ} (hx : ‖x‖ = dy a) (hy : ‖y‖ = dy a)
    (h : ‖x-y‖ ≤ dy (j+a)) : Near j a x⁻¹ y⁻¹ := by
  have nx : x ≠ 0 := norm_pos_iff.mp (hx.symm ▸ dypos a : 0 < ‖x‖)
  have ny : y ≠ 0 := norm_pos_iff.mp (hy.symm ▸ dypos a : 0 < ‖y‖)
  have e : (dy a)⁻¹ = (2:ℝ)^a := by simp [dy]
  refine ⟨by rw [norm_inv,hx,e],by rw [norm_inv,hy,e],?_⟩
  rw [show x⁻¹-y⁻¹ = (y-x)*x⁻¹*y⁻¹ by field_simp, norm_mul,norm_mul,norm_inv,norm_inv,hx,hy,e,
    norm_sub_rev]
  apply mul_le_mul_of_nonneg_right _ (by positivity)
  apply (mul_le_mul_of_nonneg_right h (by positivity : (0:ℝ) ≤ 2^a)).trans
  rw [← e,show dy (j+a) = dy j * dy a by unfold dy; rw [pow_add],mul_assoc,
    mul_inv_cancel₀ (dypos a).ne',mul_one]

theorem powersNear (t u : ℕ → K) (i k : ℕ)
    (h : ∀ a ≤ k, Near j (2*a-1) (t a) (u a)) :
    Near j (2*k-i) (powers t i k) (powers u i k) := by
  induction i generalizing k with
  | zero =>
    rw [powers,powers]
    split
    · exact Near.one.weaken (by omega)
    · exact Near.zero
  | succ i ih =>
    cases k with
    | zero => exact Near.zero
    | succ k =>
      rw [powers,powers]
      apply nearD
      intro a c hac
      by_cases hc : c < i
      · rw [pzero _ _ _ hc,pzero _ _ _ hc,mul_zero,mul_zero]; exact Near.zero
      exact (h (a+1) (by omega)).mul (ih c (fun l hl => h l (by omega))) (by omega)

theorem extendTail (q n N : ℕ) (h : 4*q+1 ≤ N) (t : ℕ → K) :
    tail q t n = ∑ i ∈ Finset.range N, ((b q).choose (i+2) : K)*powers t (i+1) (n+1) := by
  apply Finset.sum_subset (Finset.range_mono h)
  intro i _ hi
  simp only [Finset.mem_range] at hi
  rw [Nat.choose_eq_zero_of_lt (show b q < i+2 by unfold b; omega),Nat.cast_zero,zero_mul]

theorem tailNear (hb : b q ≡ b r [MOD 2^(j+1)]) (t u : ℕ → K) (n : ℕ)
    (h : ∀ a ≤ n+1, Near j (2*a-1) (t a) (u a)) :
    Near j (2*n+1) (tail q t n) (tail r u n) := by
  rw [extendTail q n (4*q+4*r+1) (by omega),extendTail r n (4*q+4*r+1) (by omega)]
  apply nearSum
  intro i _
  by_cases hi : n < i
  · rw [pzero t (i+1) _ (by omega),pzero u (i+1) _ (by omega),mul_zero,mul_zero]
    exact Near.zero
  exact (chooseNear hb i).mul (powersNear t u (i+1) (n+1) h) (by omega)

theorem rootNear (hb : b q ≡ b r [MOD 2^(j+1)]) (n : ℕ) :
    Near j (2*n-1) (root q n) (root r n) := by
  have inv := invNear (j:=j) (a:=1) (by simpa [dy] using normB q : ‖(b q:K)‖ = dy 1)
    (by simpa [dy] using normB r) (distNat hb)
  induction n using Nat.strong_induction_on with
  | ind n ih =>
    rw [rootEq q,rootEq r]
    match n with
    | 0 => exact Near.zero
    | 1 => simpa only [rtStep,one_div] using inv
    | n+2 =>
      rw [rtStep,rtStep,div_eq_mul_inv,div_eq_mul_inv]
      apply Near.mul (m:=2*n+2) _ inv (by omega)
      apply Near.neg
      apply nearD
      intro i l hil
      exact (ih (i+1) (by omega)).mul
        (tailNear hb _ _ l (fun a ha => ih a (by omega))) (by omega)

theorem epsNear (hb : b q ≡ b r [MOD 2^(j+1)]) (n : ℕ) :
    Near j (cost n) (eps q n) (eps r n) := by
  have hd : ‖(beta q:K)-(beta r:K)‖ ≤ dy (j+0) := by
    rw [show (beta q:K)-(beta r:K) = (b q:K)-(b r:K) by
      simp only [show b q = beta q + 1 from rfl,show b r = beta r+1 from rfl,Nat.cast_add]; ring]
    exact (distNat hb).trans (pow_le_pow_of_le_one (by norm_num) (by norm_num) (by omega))
  have inv := invNear (j:=j) (a:=0) (by simpa [dy] using normBeta q : ‖(beta q:K)‖ = dy 0)
    (by simpa [dy] using normBeta r) hd
  apply Near.weaken _ (epsCost n)
  induction n using Nat.strong_induction_on with
  | ind n ih =>
    rw [epsEq q,epsEq r]
    match n with
    | 0 => exact Near.zero
    | 1 => simpa only [epStep,one_div] using inv
    | n+2 =>
      rw [epStep,epStep,div_eq_mul_inv,div_eq_mul_inv]
      apply Near.mul (m:=2*n+1) _ inv (by omega)
      apply Near.neg
      apply nearD
      intro i l hil
      exact (ih (i+1) (by omega)).mul
        (tailNear hb _ _ l (fun a _ => rootNear hb a)) (by omega)

def Track (j : ℕ) (U V : Series) := ∀ a c, Near j (cost a+cost c) (U (a,c)) (V (a,c))
theorem subNear (hb : b q ≡ b r [MOD 2^(j+1)]) {U V : Series} (h : Track j U V)
    (p s k m : ℕ) (hp : 2 ≤ p) (hs : 2 ≤ s) :
    Near j (cost (p+k)+cost (s+m)-(cost p+cost s)) (sub q U k m) (sub r V k m) := by
  apply nearSum
  intro i hi
  apply nearSum
  intro l hl
  have hik := Finset.mem_range.mp hi
  have hlm := Finset.mem_range.mp hl
  by_cases a : i = 0 ∧ k ≠ 0
  · simp only [a.1,powers,a.2,↓reduceIte,mul_zero,zero_mul]; exact Near.zero
  by_cases b : l = 0 ∧ m ≠ 0
  · simp only [b.1,powers,b.2,↓reduceIte,mul_zero]; exact Near.zero
  have P := pay p i k hp (by omega) (by omega)
  have S := pay s l m hs (by omega) (by omega)
  have bnd (u v : ℕ) := powersNear (root q) (root r) u v (fun a _ => rootNear hb a)
  exact ((h i l).mul (bnd i k) le_rfl).mul (bnd l m) (by omega)

theorem stepNear (hb : b q ≡ b r [MOD 2^(j+1)]) {U V : Series} (h : Track j U V) :
    Track j (step q U) (step r V) := by
  intro x y
  simp only [step]
  split
  · exact Near.zero
  cases y with
  | zero => simpa [cost] using epsNear hb x
  | succ y =>
    apply Near.neg
    apply nearD
    intro l z hl
    apply Near.add
    · apply nearD
      intro i p hip
      have A := together i p
      have B := together (l+1) z
      rw [hip] at A
      rw [show l+1+z=y+1 by omega] at B
      exact ((epsNear hb _).mul (epsNear hb _) le_rfl).mul (h p z) (by omega)
    · apply nearD
      intro p k hpk
      apply nearD
      intro s m hsm
      unfold corr
      split
      · rename_i hc
        have A := together (l+1) s
        have B := together p k
        have C := together (l+1+s) m
        rw [hpk] at B
        rw [show l+1+s+m = y+1 by omega] at C
        have H := subNear hb h p (l+1+s) k m hc.1 (by omega)
        rw [hpk, show l+1+s+m = y+1 by omega] at H
        exact (epsNear hb _).mul ((h _ _).mul H le_rfl) (by omega)
      · rw [mul_zero,mul_zero]; exact Near.zero

theorem dependence (hb : b q ≡ b r [MOD 2^(j+1)]) (p : Grid) :
    ‖sc q p - sc r p‖ ≤ dy j := by
  have h (n : ℕ) : Track j (iter (step q) n) (iter (step r) n) := by
    induction n with
    | zero => intro i l; exact Near.zero
    | succ n ih => exact stepNear hb ih
  rcases p with ⟨i,l⟩
  have u : Near j (cost i+cost l) (coeff q (i,l)) (coeff r (i,l)) := h (l+1) i l
  have a := balance i
  have c := balance l
  have d := (u.weaken (show cost i+cost l ≤ wt (i,l) by unfold wt; simp only; omega)).diff
  rw [sc,sc,← sub_mul,norm_mul,norm_pow,normTwo]
  apply (mul_le_mul_of_nonneg_right d (by positivity : (0:ℝ) ≤ (1/2)^wt (i,l))).trans
  rw [mul_assoc,← mul_pow,show (2:ℝ)*(1/2)=1 by norm_num,one_pow,mul_one]
end
end Cut
