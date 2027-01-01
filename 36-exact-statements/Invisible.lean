import Symbols
open Finset
/-! # Lemma 10.2: pictures that stay invisible

There are power series `λ = x l` and `μ = y m` with the two equations (13) of the text, written without roots and without poles:
`σ_x` and `σ_y` put `s^b` for `s = 1 + x` and `t^b` for `t = 1 + y`.  If `P̂ = λ R̂`, then `P = T_e = 0` and the same holds at every child. -/
set_option linter.all false
set_option linter.deprecated false
namespace Count
open Conant hiding X
open PowerSeries

section One
variable {R : Type*} [CommRing R] {b : ℕ}

theorem kap0' (b e : ℕ) {i j : ℕ} (h : j < i) : (kap b e i j : R) = 0 := by rw [kap_eq_zero b e h]; simp

/-- `1 + s + ⋯ + s^(b-1)`, so that `s^b - 1 = x g`. -/
noncomputable def gg (R : Type*) [CommRing R] (b : ℕ) : R⟦X⟧ := ∑ i ∈ range b, (1 + X) ^ i
theorem gg_eq (b : ℕ) : (1 + X : R⟦X⟧) ^ b - 1 = X * gg R b := by
  have := mul_geom_sum (1 + X : R⟦X⟧) b
  rw [← this, gg]; ring
theorem gg_zero (b : ℕ) : constantCoeff (gg R b) = b := by simp [gg]

theorem hasq (b : ℕ) : HasSubst (X * gg R b) := HasSubst.of_constantCoeff_zero' (by simp)
/-- Put `s^b` for `s = 1 + x`. -/
noncomputable def sub (R : Type*) [CommRing R] (b : ℕ) : R⟦X⟧ →+* R⟦X⟧ := (substAlgHom (R := R) (hasq (R := R) b) : R⟦X⟧ →ₐ[R] R⟦X⟧).toRingHom
theorem sub_X (b : ℕ) : sub R b X = X * gg R b := by
  change substAlgHom (hasq b) X = _
  rw [coe_substAlgHom]; exact subst_X (hasq b)
theorem sub_C (b : ℕ) (r : R) : sub R b (C r) = C r := by
  change substAlgHom (hasq b) (algebraMap R R⟦X⟧ r) = _
  rw [AlgHom.commutes]; rfl

theorem kap_series (b e i n : ℕ) : coeff n ((1 + X : R⟦X⟧) ^ e * (X * gg R b) ^ i) = (kap b e i n : R) := by
  have : ((1 + X : R⟦X⟧) ^ e * (X * gg R b) ^ i)
      = ((Polynomial.map (Int.castRingHom R) ((1 + Polynomial.X) ^ e * Qp b ^ i) : Polynomial R) : R⟦X⟧) := by
    rw [← gg_eq]; simp [Qp]
  rw [this, Polynomial.coeff_coe, Polynomial.coeff_map]; rfl

theorem split (f : R⟦X⟧) (n : ℕ) : ∃ g, f = (∑ i ∈ range n, C (coeff i f) * X ^ i) + X ^ n * g := by
  refine ⟨PowerSeries.mk fun i => coeff (i + n) f, ?_⟩
  ext j
  rw [map_add, map_sum, coeff_X_pow_mul']
  simp only [coeff_C_mul, coeff_X_pow, mul_ite, mul_one, mul_zero]
  rw [Finset.sum_ite_eq]
  by_cases h : n ≤ j
  · rw [if_neg (by simp; omega), if_pos h, coeff_mk, zero_add, Nat.sub_add_cancel h]
  · rw [if_pos (by simp; omega), if_neg h, add_zero]

/-- Lemma 2.2 as a statement about series. -/
theorem lemA (e n : ℕ) (f : R⟦X⟧) :
    ∑ i ∈ range (n + 2), (kap b e i n : R) * coeff i f = coeff n ((1 + X) ^ e * sub R b f) := by
  obtain ⟨g, hg⟩ := split f (n + 2)
  conv_rhs => rw [hg, (sub R b).map_add]
  have z : coeff n ((1 + X) ^ e * (sub R b (X ^ (n + 2) * g))) = 0 := by
    rw [(sub R b).map_mul, (sub R b).map_pow, sub_X, mul_pow]
    rw [show (1 + X : R⟦X⟧) ^ e * (X ^ (n + 2) * gg R b ^ (n + 2) * sub R b g) = X ^ (n + 2) * ((1 + X) ^ e * gg R b ^ (n + 2) * sub R b g) by ring]
    rw [coeff_X_pow_mul', if_neg (by omega)]
  rw [mul_add, map_add, z, add_zero, map_sum, Finset.mul_sum, map_sum]
  refine Finset.sum_congr rfl fun i _ => ?_
  rw [(sub R b).map_mul, (sub R b).map_pow, sub_X, sub_C, ← mul_assoc, mul_comm ((1 + X : R⟦X⟧) ^ e), mul_assoc, coeff_C_mul, kap_series, mul_comm]

theorem lemB (e n : ℕ) (f : R⟦X⟧) :
    ∑ i ∈ range (n + 2), (jap b e i n : R) * coeff i (X * f) = coeff n ((1 + X) ^ e * ((gg R b - 1) * sub R b f)) := by
  have h1 : ∑ i ∈ range (n + 2), (kap b e i (n + 1) : R) * coeff i (X * f) = coeff n ((1 + X) ^ e * (gg R b * sub R b f)) := by
    have := lemA (b := b) e (n + 1) (X * f)
    rw [Finset.sum_range_succ, kap0' b e (show n + 1 < n + 2 by omega), zero_mul, add_zero] at this
    rw [this, (sub R b).map_mul, sub_X, show (1 + X : R⟦X⟧) ^ e * (X * gg R b * sub R b f) = X * ((1 + X) ^ e * (gg R b * sub R b f)) by ring, coeff_succ_X_mul]
  have h2 : ∑ i ∈ range (n + 2), (if i = 0 then (0:R) else (kap b e (i - 1) n : R)) * coeff i (X * f) = coeff n ((1 + X) ^ e * sub R b f) := by
    rw [← lemA (b := b) e n f, Finset.sum_range_succ', Finset.sum_range_succ _ (n + 1), kap0' b e (show n < n + 1 by omega)]
    simp [coeff_succ_X_mul]
  rw [sub_mul, one_mul, mul_sub, map_sub, ← h1, ← h2, ← Finset.sum_sub_distrib]
  refine Finset.sum_congr rfl fun i _ => ?_
  rw [jap]; push_cast; split_ifs <;> simp [sub_mul]

/-! ### `sub` is bijective if `b` is a unit -/
theorem coeff_sub (n : ℕ) (f : R⟦X⟧) : coeff n (sub R b f) = ∑ i ∈ range n, (kap b 0 i n : R) * coeff i f + (b : R) ^ n * coeff n f := by
  have := lemA (b := b) 0 n f
  rw [pow_zero, one_mul] at this
  rw [← this, Finset.sum_range_succ, Finset.sum_range_succ, kap0' b 0 (show n < n + 1 by omega), zero_mul, add_zero]
  congr 2
  have h := kap_series (R := R) b 0 n n
  rw [← h, pow_zero, one_mul, mul_pow, coeff_X_pow_mul', if_pos le_rfl, Nat.sub_self]
  rw [coeff_zero_eq_constantCoeff_apply, map_pow, gg_zero]

theorem sub_dvd (hu : IsUnit (b : R)) (n : ℕ) (f : R⟦X⟧) (h : X ^ n ∣ sub R b f) : X ^ n ∣ f := by
  rw [X_pow_dvd_iff] at h ⊢
  intro m
  induction m using Nat.strong_induction_on with
  | _ m ih =>
    intro hm
    have := h m hm
    rw [coeff_sub, Finset.sum_eq_zero fun i hi => by
      rw [ih i (Finset.mem_range.1 hi) (by have := Finset.mem_range.1 hi; omega), mul_zero], zero_add] at this
    exact ((hu.pow m).mul_right_eq_zero).1 this

noncomputable def inv (b : ℕ) (u : R) (h : ℕ → R) : ℕ → R
  | n => u ^ n * (h n - ∑ i : Fin n, (kap b 0 i n : R) * inv b u h i)

theorem sub_surj (hu : IsUnit (b : R)) (h : R⟦X⟧) : ∃ f, sub R b f = h := by
  obtain ⟨u, hu⟩ := hu.exists_left_inv
  refine ⟨PowerSeries.mk (inv b u fun n => coeff n h), ?_⟩
  ext n
  rw [coeff_sub]
  simp only [coeff_mk]
  conv_lhs => rw [inv]
  rw [← Fin.sum_univ_eq_sum_range (fun i => (kap b 0 i n : R) * inv b u (fun n => coeff n h) i) n]
  have : (b : R) ^ n * u ^ n = 1 := by rw [← mul_pow, mul_comm, hu, one_pow]
  linear_combination (coeff n h - ∑ i : Fin n, (kap b 0 i n : R) * inv b u (fun n => coeff n h) i) * this
end One

/-! ### A contraction has a fixed point -/
theorem fixed {R : Type*} [CommRing R] (Φ : R⟦X⟧ → R⟦X⟧) (h : ∀ n f g, X ^ n ∣ f - g → X ^ (n + 1) ∣ Φ f - Φ g) : ∃ f, Φ f = f := by
  have step : ∀ n k, (X : R⟦X⟧) ^ n ∣ Φ^[n + k] 0 - Φ^[n] 0 := by
    intro n
    induction n with
    | zero => intro k; simp
    | succ n ih =>
      intro k
      have := h n _ _ (ih k)
      rwa [← Function.iterate_succ_apply' Φ, ← Function.iterate_succ_apply' Φ, show (n + k).succ = n + 1 + k by omega] at this
  let f : R⟦X⟧ := PowerSeries.mk fun n => coeff n (Φ^[n + 1] 0)
  have hf : ∀ n, (X : R⟦X⟧) ^ n ∣ f - Φ^[n] 0 := by
    intro n
    rw [X_pow_dvd_iff]; intro m hm
    have := (X_pow_dvd_iff.1 (step (m + 1) (n - (m + 1)))) m (by omega)
    rw [show m + 1 + (n - (m + 1)) = n by omega, map_sub, sub_eq_zero] at this
    rw [map_sub, sub_eq_zero, this]; simp [f]
  refine ⟨f, ?_⟩
  rw [← sub_eq_zero]
  ext n
  have h1 := h _ _ _ (hf n)
  rw [← Function.iterate_succ_apply' Φ] at h1
  have h2 := dvd_sub h1 (hf (n + 1))
  have := X_pow_dvd_iff.1 h2 n (by omega)
  rw [map_zero]; rw [← this]; congr 1; ring

/-! ### The two series -/
section Two
variable {F : Type*} [Field F] {b : ℕ}

theorem unit_cast (h0 : (b : F) ≠ 0) : IsUnit ((b : F⟦X⟧)) := by
  rw [isUnit_iff_constantCoeff]; simpa using h0
theorem sub_inj (h0 : (b : F) ≠ 0) (f : F⟦X⟧) (h : sub F b f = 0) : f = 0 := by
  ext n
  have := sub_dvd (isUnit_iff_ne_zero.2 h0) (n + 1) f (by rw [h]; exact dvd_zero _)
  rw [map_zero]; exact X_pow_dvd_iff.1 this n (by omega)

/-- `σ_y`. -/
noncomputable def sy (F : Type*) [Field F] (b : ℕ) : F⟦X⟧⟦X⟧ →+* F⟦X⟧⟦X⟧ := PowerSeries.map (sub F b)
theorem sy_dvd (h0 : (b : F) ≠ 0) (n : ℕ) (f : F⟦X⟧⟦X⟧) (h : X ^ n ∣ sy F b f) : X ^ n ∣ f := by
  rw [X_pow_dvd_iff] at h ⊢
  intro m hm; exact sub_inj h0 _ (by have := h m hm; rwa [sy, coeff_map] at this)
theorem sy_surj (h0 : (b : F) ≠ 0) (h : F⟦X⟧⟦X⟧) : ∃ f, sy F b f = h := by
  choose g hg using fun n => sub_surj (b := b) (isUnit_iff_ne_zero.2 h0) (coeff n h)
  exact ⟨PowerSeries.mk g, by ext n : 1; rw [sy, coeff_map, coeff_mk, hg]⟩

/-- The denominators in (13). -/
noncomputable def dx (F : Type*) [Field F] (b : ℕ) (m : F⟦X⟧⟦X⟧) : F⟦X⟧⟦X⟧ := X * C X * gg F⟦X⟧ b * m - (gg F⟦X⟧ b - 1)
noncomputable def dy (F : Type*) [Field F] (b : ℕ) (l : F⟦X⟧⟦X⟧) : F⟦X⟧⟦X⟧ := X * C X * C (gg F b) * l - (C (gg F b) - 1)

theorem dx_unit (h1 : (b : F) ≠ 1) (m : F⟦X⟧⟦X⟧) : IsUnit (dx F b m) := by
  rw [isUnit_iff_constantCoeff]
  have : constantCoeff (dx F b m) = -((b : F⟦X⟧) - 1) := by simp [dx, gg_zero]
  rw [this, isUnit_iff_constantCoeff]
  simpa [sub_eq_zero] using fun h => h1 h.symm
theorem dy_unit (h1 : (b : F) ≠ 1) (l : F⟦X⟧⟦X⟧) : IsUnit (dy F b l) := by
  rw [isUnit_iff_constantCoeff]
  have : constantCoeff (dy F b l) = -(gg F b - 1) := by simp [dy]
  rw [this, isUnit_iff_constantCoeff]
  simpa [sub_eq_zero, gg_zero] using fun h => h1 h.symm

theorem quot_dvd {R : Type*} [CommRing R] {p q u v w : R} (hu : p * u = 1) (hv : q * v = 1) (h : w ∣ u - v) : w ∣ p - q := by
  have : p - q = -(p * q) * (u - v) := by linear_combination q * hu - p * hv
  rw [this]; exact h.mul_left _

/-- **The solution of (13).** -/
theorem exists_lm (h0 : (b : F) ≠ 0) (h1 : (b : F) ≠ 1) :
    ∃ l m : F⟦X⟧⟦X⟧, sub F⟦X⟧ b l * dx F b m = 1 ∧ sy F b m * dy F b l = 1 := by
  have a1 : ∀ m, ∃ l, sub F⟦X⟧ b l * dx F b m = 1 := by
    intro m
    obtain ⟨u, hu⟩ := (dx_unit h1 m).exists_left_inv
    obtain ⟨l, hl⟩ := sub_surj (b := b) (unit_cast h0) u
    exact ⟨l, by rw [hl, hu]⟩
  have a2 : ∀ l, ∃ m, sy F b m * dy F b l = 1 := by
    intro l
    obtain ⟨u, hu⟩ := (dy_unit h1 l).exists_left_inv
    obtain ⟨m, hm⟩ := sy_surj (b := b) h0 u
    exact ⟨m, by rw [hm, hu]⟩
  choose L hL using a1
  choose K hK using a2
  obtain ⟨l, hl⟩ := fixed (fun l => L (K l)) (by
    intro n f g h
    have e1 : X ^ n ∣ K f - K g := by
      apply sy_dvd h0
      rw [map_sub]
      refine quot_dvd (hK f) (hK g) ?_
      rw [show dy F b f - dy F b g = X * C X * C (gg F b) * (f - g) by simp only [dy]; ring]
      exact h.mul_left _
    apply sub_dvd (unit_cast h0)
    rw [map_sub]
    refine quot_dvd (hL _) (hL _) ?_
    rw [show dx F b (K f) - dx F b (K g) = X * (K f - K g) * (C X * gg F⟦X⟧ b) by simp only [dx]; ring, pow_succ']
    exact (mul_dvd_mul_left _ e1).mul_right _)
  exact ⟨l, K l, by have := hL (K l); rwa [show L (K l) = l from hl] at this, hK l⟩

/-! ### Invisible pictures -/

noncomputable def gen (f : ℕ → ℕ → F) : F⟦X⟧⟦X⟧ := PowerSeries.mk fun a => PowerSeries.mk fun c => f a c
theorem gen_coeff (f : ℕ → ℕ → F) (a c : ℕ) : coeff c (coeff a (gen f)) = f a c := by simp [gen]
theorem gen_row (f : ℕ → ℕ → F) (a : ℕ) : coeff a (gen f) = PowerSeries.mk (f a) := by simp [gen]
theorem int_mul (z : ℤ) (f : F⟦X⟧) (c : ℕ) : coeff c ((z : F⟦X⟧) * f) = (z : F) * coeff c f := by
  rw [← map_intCast (C (R := F)) z, coeff_C_mul]

theorem gen_t (v : St F) (P1 : F⟦X⟧⟦X⟧) (h : gen v.p = X * P1) (e : ℕ) :
    gen (v.t b e) = (1 + X) ^ e * (sub F⟦X⟧ b (gen v.r) + (gg F⟦X⟧ b - 1) * sub F⟦X⟧ b P1) := by
  ext a c
  rw [gen_coeff, mul_add, map_add, ← lemA, ← lemB, ← h, map_add, map_sum, map_sum, St.t, Finset.sum_add_distrib]
  simp only [int_mul, gen_coeff]

theorem gen_r (v : St F) (e f : ℕ) : gen (v.child b e f).r = C ((1 + X) ^ f) * sy F b (gen (v.t b e)) := by
  ext a c
  rw [gen_coeff, coeff_C_mul, sy, coeff_map, ← lemA]
  simp only [gen_coeff, St.child]

theorem gen_p (v : St F) (T1 : F⟦X⟧⟦X⟧) (e f : ℕ) (h : gen (v.t b e) = C X * T1) : gen (v.child b e f).p
    = C ((1 + X) ^ f) * (sy F b ((1 + X) ^ e * sub F⟦X⟧ b (gen v.p)) + C (gg F b - 1) * sy F b T1) := by
  ext a c
  rw [gen_coeff, coeff_C_mul, map_add, coeff_C_mul, sy, coeff_map, coeff_map, mul_add, map_add, ← lemA, ← lemB, ← coeff_C_mul, ← h]
  simp only [gen_coeff, St.child, Finset.sum_add_distrib]
  congr 1
  refine Finset.sum_congr rfl fun i _ => ?_
  rw [← lemA, map_sum]
  simp only [int_mul, gen_coeff]

/-- `P̂ = λ R̂` with `λ = x l`. -/
def Hidden (l : F⟦X⟧⟦X⟧) (v : St F) : Prop := gen v.p = X * l * gen v.r

theorem Hidden.t {l m : F⟦X⟧⟦X⟧} (e1 : sub F⟦X⟧ b l * dx F b m = 1) {v : St F} (h : Hidden l v) (e : ℕ) :
    gen (v.t b e) = C X * (m * ((1 + X) ^ e * sub F⟦X⟧ b (gen v.p))) := by
  rw [gen_t v (l * gen v.r) (by rw [h]; ring), h]
  simp only [(sub F⟦X⟧ b).map_mul, sub_X]
  simp only [dx] at e1
  linear_combination (-(1 + X) ^ e * sub F⟦X⟧ b (gen v.r)) * e1

/-- **Lemma 10.2.** -/
theorem Hidden.child {l m : F⟦X⟧⟦X⟧} (e1 : sub F⟦X⟧ b l * dx F b m = 1) (e2 : sy F b m * dy F b l = 1) {v : St F}
    (h : Hidden l v) (e f : ℕ) : Hidden l (v.child b e f) := by
  have ht := h.t e1 e
  have s1 : sy F b (C X) = C (X * gg F b) := by rw [sy, map_C, sub_X]
  rw [Hidden, gen_r, gen_p v _ e f ht, ht]
  simp only [(sy F b).map_mul, s1]
  simp only [dy] at e2
  simp only [map_mul, map_sub, map_one] at e2 ⊢
  linear_combination (-C ((1 + X) ^ f) * (sy F b ((1 + X) ^ e) * sy F b (sub F⟦X⟧ b (gen v.p)))) * e2

theorem Hidden.zero {l m : F⟦X⟧⟦X⟧} (e1 : sub F⟦X⟧ b l * dx F b m = 1) {v : St F} (h : Hidden l v) :
    v.p 0 0 = 0 ∧ ∀ e, v.t b e 0 0 = 0 := by
  constructor
  · rw [← gen_coeff v.p, h]; simp
  · intro e; rw [← gen_coeff (v.t b e), h.t e1 e]; simp
end Two
end Count
