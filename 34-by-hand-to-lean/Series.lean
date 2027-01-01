import Rational
import Quadrant
open Finset
/-! # The generating series of the infinite page -/
namespace Blank
open Conant hiding X
open PowerSeries
variable {F : Type*} [Field F] {b : ℕ}

/-- `∑ f(p,q) x^p y^q` as a power series in `y` over power series in `x`. -/
noncomputable def ser (f : ℕ → ℕ → F) : F⟦X⟧⟦X⟧ := PowerSeries.mk fun q => PowerSeries.mk fun p => f p q

theorem ser_coeff (f : ℕ → ℕ → F) (p q : ℕ) : coeff p (coeff q (ser f)) = f p q := by simp [ser]
theorem ser_ext {u v : F⟦X⟧⟦X⟧} (h : ∀ p q, coeff p (coeff q u) = coeff p (coeff q v)) : u = v := by
  ext q p; exact h p q
theorem ser_add (f g : ℕ → ℕ → F) : ser (fun p q => f p q + g p q) = ser f + ser g := ser_ext fun p q => by simp [ser]
theorem ser_smul (c : F) (f : ℕ → ℕ → F) : ser (fun p q => c * f p q) = C (C c) * ser f := ser_ext fun p q => by simp [ser]

/-- `t ↦ t^b` in one variable. -/
noncomputable def exS (R : Type*) [CommRing R] (hb : b ≠ 0) : R⟦X⟧ →+* R⟦X⟧ := ((expand b hb : R⟦X⟧ →ₐ[R] R⟦X⟧) : R⟦X⟧ →+* R⟦X⟧)
theorem exS_apply {R : Type*} [CommRing R] (hb : b ≠ 0) (f : R⟦X⟧) : exS R hb f = expand b hb f := rfl
theorem exS_X (R : Type*) [CommRing R] (hb : b ≠ 0) : exS R hb X = X ^ b := expand_X b hb
theorem exS_C {R : Type*} [CommRing R] (hb : b ≠ 0) (r : R) : exS R hb (C r) = C r := expand_C b hb r

/-- `x ↦ x^b`, `y ↦ y^b`. -/
noncomputable def upS (F : Type*) [Field F] (hb : b ≠ 0) : F⟦X⟧⟦X⟧ →+* F⟦X⟧⟦X⟧ :=
  (exS F⟦X⟧ hb).comp (PowerSeries.map (exS F hb))

/-- One variable: a function that depends on the digit and on the quotient. -/
theorem split_series {R : Type*} [CommRing R] (hb : b ≠ 0) (c k : ℕ → R) :
    (PowerSeries.mk fun n => c (n % b) * k (n / b)) = (∑ e ∈ range b, C (c e) * X ^ e) * exS R hb (PowerSeries.mk k) := by
  have hb0 : 0 < b := Nat.pos_of_ne_zero hb
  ext n
  simp only [exS_apply]
  rw [coeff_mk, Finset.sum_mul, map_sum, Finset.sum_eq_single (n % b)]
  · rw [mul_assoc, coeff_C_mul, coeff_X_pow_mul', ite_eq_left (Nat.mod_le _ _), coeff_expand, ite_eq_left (Nat.dvd_sub_mod n),
      coeff_mk]
    have q : (n - n % b) / b = n / b := by
      rw [show n - n % b = b * (n / b) by have := Nat.div_add_mod n b; omega, Nat.mul_div_cancel_left _ hb0]
    rw [q]
  · intro e he hne
    have he := Finset.mem_range.1 he
    rw [mul_assoc, coeff_C_mul, coeff_X_pow_mul']
    split_ifs with hle
    · rw [coeff_expand, ite_eq_right, mul_zero]
      intro hd
      apply hne
      have := (Nat.modEq_iff_dvd' hle).2 hd
      rw [Nat.ModEq, Nat.mod_eq_of_lt he] at this; exact this
    · rw [mul_zero]
  · intro h; exact absurd (Finset.mem_range.2 (Nat.mod_lt _ hb0)) h

/-- Two variables. -/
theorem split_ser (hb : b ≠ 0) (c d : ℕ → F) (k : ℕ → ℕ → F) :
    ser (fun x y => c (x % b) * d (y % b) * k (x / b) (y / b))
      = C (∑ e ∈ range b, C (c e) * X ^ e) * (∑ f ∈ range b, C (C (d f)) * X ^ f) * upS F hb (ser k) := by
  have h1 : ∀ y, (PowerSeries.mk fun x => c (x % b) * d (y % b) * k (x / b) (y / b))
      = (∑ e ∈ range b, C (c e) * X ^ e) * (C (d (y % b)) * exS F hb (PowerSeries.mk fun p => k p (y / b))) := by
    intro y
    have := split_series (R := F) hb c (fun p => d (y % b) * k p (y / b))
    have e2 : (PowerSeries.mk fun p => d (y % b) * k p (y / b)) = C (d (y % b)) * PowerSeries.mk fun p => k p (y / b) := by
      ext p; simp
    rw [e2, map_mul, exS_C] at this
    rw [← this]; ext x; simp [mul_assoc]
  have h2 := split_series (R := F⟦X⟧) hb (fun f => C (d f)) (fun q => exS F hb (PowerSeries.mk fun p => k p q))
  have h3 : upS F hb (ser k) = exS F⟦X⟧ hb (PowerSeries.mk fun q => exS F hb (PowerSeries.mk fun p => k p q)) := by
    change exS F⟦X⟧ hb (PowerSeries.map (exS F hb) (ser k)) = _
    congr 1
  rw [h3, mul_assoc, ← h2]
  ext y : 1
  rw [ser, coeff_mk, h1, coeff_C_mul, coeff_mk]

/-! ### Running sums -/

theorem one_X (k : ℕ → ℕ → F) : C (1 - X) * ser (Conant.X k) = C X * ser k := by
  refine ser_ext fun p q => ?_
  rw [coeff_C_mul, coeff_C_mul, sub_mul, one_mul, map_sub, ser_coeff]
  cases p with
  | zero => simp [Conant.X]
  | succ p => rw [coeff_succ_X_mul, coeff_succ_X_mul, ser_coeff, ser_coeff, Conant.X, Finset.sum_range_succ]; simp [Conant.X]

theorem one_Y (k : ℕ → ℕ → F) : (1 - X) * ser (Y k) = X * ser k := by
  refine ser_ext fun p q => ?_
  rw [sub_mul, one_mul, map_sub, map_sub, ser_coeff]
  cases q with
  | zero => simp [Y]
  | succ q => rw [coeff_succ_X_mul, coeff_succ_X_mul, ser_coeff, ser_coeff, Y, Finset.sum_range_succ]; simp [Y]

theorem h_series (s : Pic F) : ser s.h = (1 - X) * ser s.P := by
  refine ser_ext fun p q => ?_
  rw [sub_mul, one_mul, map_sub, map_sub, ser_coeff, ser_coeff]
  cases q with
  | zero => simp [Pic.P]
  | succ q => rw [coeff_succ_X_mul, ser_coeff, Pic.P, Finset.sum_range_succ]; simp [Pic.P]

theorem v_series (s : Pic F) : ser s.v = C (1 - X) * ser s.R := by
  refine ser_ext fun p q => ?_
  rw [coeff_C_mul, sub_mul, one_mul, map_sub, ser_coeff, ser_coeff]
  cases p with
  | zero => simp [Pic.R]
  | succ p => rw [coeff_succ_X_mul, ser_coeff, Pic.R, Finset.sum_range_succ]; simp [Pic.R]

/-! ### The functional equations -/

/-- A function of the row digit and the coarse row. -/
theorem split_y (hb : b ≠ 0) (d : ℕ → F) (k : ℕ → ℕ → F) :
    ser (fun x y => d (y % b) * k x (y / b)) = (∑ f ∈ range b, C (C (d f)) * X ^ f) * exS F⟦X⟧ hb (ser k) := by
  have h := split_series (R := F⟦X⟧) hb (fun f => C (d f)) (fun q => PowerSeries.mk fun p => k p q)
  rw [ser, ser, ← h]
  ext y : 1
  rw [coeff_mk, coeff_mk]; ext x; simp

/-- `1 + t + ⋯ + t^(b-1)`. -/
noncomputable def sg (R : Type*) [CommRing R] (b : ℕ) : R⟦X⟧ := ∑ i ∈ range b, X ^ i
/-- `t + ⋯ + t^(b-1)` and `1 - t^b`. -/
noncomputable def eS (R : Type*) [CommRing R] (b : ℕ) : R⟦X⟧ := sg R b - 1
noncomputable def sS (R : Type*) [CommRing R] (b : ℕ) : R⟦X⟧ := 1 - X ^ b

theorem digit_sum (R : Type*) [CommRing R] (b : ℕ) :
    ((b : R⟦X⟧) - 1) * sg R b * X ^ b + (∑ e ∈ range b, (e : R⟦X⟧) * X ^ e) * sS R b = sg R b * eS R b := by
  have g : sg R b * (1 - X) = sS R b := by
    have := geom_sum_mul (X : R⟦X⟧) b
    unfold sg sS; linear_combination -this
  have h : (∑ e ∈ range b, (e : R⟦X⟧) * X ^ e) * (1 - X) = eS R b - ((b : R⟦X⟧) - 1) * X ^ b := by
    clear g
    unfold eS sg
    induction b with
    | zero => simp
    | succ b ih => rw [Finset.sum_range_succ, Finset.sum_range_succ, add_mul, ih]; push_cast; ring
  linear_combination (sg R b) * h - (∑ e ∈ range b, (e : R⟦X⟧) * X ^ e) * g

section Page
variable (F)
/-- The series of `P` and `R` on the infinite page modulo `ℓ`. -/
noncomputable def serP (b : ℕ) : F⟦X⟧⟦X⟧ := ser (Quad.page b F).P
noncomputable def serR (b : ℕ) : F⟦X⟧⟦X⟧ := ser (Quad.page b F).R

theorem page_R (hb : 2 ≤ b) (x y : ℕ) : (Quad.page b F).R x y = T b (Quad.page b F) (x % b) (x / b) (y / b) := by
  have h := R_step (Nat.mod_lt x (by omega : 0 < b)) (Nat.mod_lt y (by omega : 0 < b)) (Quad.page b F) (x / b) (y / b)
  rwa [Quad.page_step hb, digits_eq, digits_eq] at h

theorem page_P (hb : 2 ≤ b) (x y : ℕ) : (Quad.page b F).P x y = (Quad.page b F).P (x / b) (y / b)
    + ((b : F) - 1) * Y (T b (Quad.page b F) (x % b)) (x / b) (y / b) + ((y % b : ℕ) : F) * T b (Quad.page b F) (x % b) (x / b) (y / b) := by
  have h := P_step (Nat.mod_lt x (by omega : 0 < b)) (Nat.mod_lt y (by omega : 0 < b)) (Quad.page b F) (x / b) (y / b)
  rwa [Quad.page_step hb, digits_eq, digits_eq] at h

theorem ones (R : Type*) [CommRing R] (b : ℕ) : (∑ e ∈ range b, C (1 : R) * X ^ e) = sg R b := by simp [sg]
theorem nats (R : Type*) [CommRing R] (b : ℕ) :
    (∑ e ∈ range b, C ((e : ℕ) : R) * X ^ e) = ∑ e ∈ range b, (e : R⟦X⟧) * X ^ e := by simp

theorem eqR (hb : 2 ≤ b) (h0 : b ≠ 0) : C (sS F b) * serR F b
    = C (sg F b) * sg F⟦X⟧ b * (C (sS F b) * upS F h0 (serR F b) + C (eS F b) * upS F h0 (serP F b)) := by
  set W := Quad.page b F
  have e1 : serR F b = ser (fun x y => 1 * 1 * (fun p q => W.R p q + ((b : F) - 1) * Conant.X W.P p q) (x / b) (y / b))
      + ser (fun x y => ((x % b : ℕ) : F) * 1 * W.P (x / b) (y / b)) := by
    rw [← ser_add]; unfold serR; congr 1; funext x y
    rw [page_R F hb, T]; ring
  have u1 : C (sS F b) * upS F h0 (ser (Conant.X W.P)) = C (X ^ b) * upS F h0 (serP F b) := by
    have := congrArg (upS F h0) (one_X W.P)
    rw [map_mul, map_mul] at this
    have c1 : upS F h0 (C (1 - X)) = C (sS F b) := by
      change exS F⟦X⟧ h0 (PowerSeries.map (exS F h0) (C (1 - X))) = _
      rw [PowerSeries.map_C, exS_C, map_sub, map_one, exS_X]; rfl
    have c2 : upS F h0 (C X) = C (X ^ b) := by
      change exS F⟦X⟧ h0 (PowerSeries.map (exS F h0) (C X)) = _
      rw [PowerSeries.map_C, exS_C, exS_X]
    rw [c1, c2] at this; exact this
  have u2 : upS F h0 (ser fun p q => W.R p q + ((b : F) - 1) * Conant.X W.P p q)
      = upS F h0 (serR F b) + ((b : F⟦X⟧⟦X⟧) - 1) * upS F h0 (ser (Conant.X W.P)) := by
    rw [ser_add, ser_smul, map_add, map_mul]
    have : (C (C ((b : F) - 1)) : F⟦X⟧⟦X⟧) = (b : F⟦X⟧⟦X⟧) - 1 := by simp
    rw [this, map_sub, map_natCast, map_one]; rfl
  have s1 := split_ser h0 (fun _ => (1 : F)) (fun _ => 1) (fun p q => W.R p q + ((b : F) - 1) * Conant.X W.P p q)
  have s2 := split_ser h0 (fun e => ((e : ℕ) : F)) (fun _ => 1) W.P
  have o1 : (∑ f ∈ range b, C (C (1 : F)) * X ^ f : F⟦X⟧⟦X⟧) = sg F⟦X⟧ b := by rw [map_one]; exact ones _ b
  rw [ones, o1, u2] at s1
  rw [nats, o1] at s2
  have d := congrArg (C : F⟦X⟧ → F⟦X⟧⟦X⟧) (digit_sum F b)
  simp only [map_add, map_mul, map_sub, map_one, map_natCast] at d
  conv_lhs => rw [e1, s1, s2]
  change _ = C (sg F b) * sg F⟦X⟧ b * (_ + C (eS F b) * upS F h0 (ser W.P))
  change _ = C (X ^ b) * upS F h0 (ser W.P) at u1
  linear_combination (C (sg F b) * sg F⟦X⟧ b * ((b : F⟦X⟧⟦X⟧) - 1)) * u1 + (sg F⟦X⟧ b * upS F h0 (ser W.P)) * d

theorem eqP (hb : 2 ≤ b) (h0 : b ≠ 0) : sS F⟦X⟧ b * serP F b
    = sS F⟦X⟧ b * (C (sg F b) * sg F⟦X⟧ b * upS F h0 (serP F b)) + eS F⟦X⟧ b * serR F b := by
  set W := Quad.page b F
  let t : ℕ → ℕ → F := fun x q => T b W (x % b) (x / b) q
  have e1 : serP F b = ser (fun x y => 1 * 1 * W.P (x / b) (y / b))
      + (ser (fun x y => ((b : F) - 1) * (fun p q => Y t p q) x (y / b)) + ser (fun x y => ((y % b : ℕ) : F) * t x (y / b))) := by
    rw [← ser_add, ← ser_add]; unfold serP; congr 1; funext x y
    rw [page_P F hb]
    have : Y (T b W (x % b)) (x / b) (y / b) = Y t x (y / b) := rfl
    rw [this]; ring
  have e2 : serR F b = sg F⟦X⟧ b * exS F⟦X⟧ h0 (ser t) := by
    have := split_y h0 (fun _ => (1 : F)) t
    rw [map_one, ones] at this
    rw [← this]; unfold serR; congr 1; funext x y
    rw [page_R F hb]; simp [t, W]
  have s1 := split_ser h0 (fun _ => (1 : F)) (fun _ => 1) W.P
  have o1 : (∑ f ∈ range b, C (C (1 : F)) * X ^ f : F⟦X⟧⟦X⟧) = sg F⟦X⟧ b := by rw [map_one]; exact ones _ b
  rw [ones, o1] at s1
  have s2 := split_y h0 (fun _ => (b : F) - 1) (fun p q => Y t p q)
  have o2 : (∑ f ∈ range b, C (C ((b : F) - 1)) * X ^ f : F⟦X⟧⟦X⟧) = ((b : F⟦X⟧⟦X⟧) - 1) * sg F⟦X⟧ b := by
    rw [← Finset.mul_sum]; simp [sg]
  rw [o2] at s2
  have s3 := split_y h0 (fun f => ((f : ℕ) : F)) t
  have o3 : (∑ f ∈ range b, C (C ((f : ℕ) : F)) * X ^ f : F⟦X⟧⟦X⟧) = ∑ e ∈ range b, (e : F⟦X⟧⟦X⟧) * X ^ e := by simp
  rw [o3] at s3
  have u1 : sS F⟦X⟧ b * exS F⟦X⟧ h0 (ser (Y t)) = X ^ b * exS F⟦X⟧ h0 (ser t) := by
    have := congrArg (exS F⟦X⟧ h0) (one_Y t)
    rw [map_mul, map_mul, map_sub, map_one, exS_X] at this; exact this
  have d := digit_sum F⟦X⟧ b
  conv_lhs => rw [e1, s1, s2, s3]
  conv_rhs => rw [e2]
  change _ = sS F⟦X⟧ b * (_ * upS F h0 (ser W.P)) + _
  change sS F⟦X⟧ b * exS F⟦X⟧ h0 (ser fun p q => Y t p q) = _ at u1
  generalize exS F⟦X⟧ h0 (ser fun p q => Y t p q) = v1 at *
  generalize exS F⟦X⟧ h0 (ser t) = v2 at *
  generalize upS F h0 (ser W.P) = v3 at *
  generalize (∑ e ∈ range b, (e : F⟦X⟧⟦X⟧) * X ^ e) = v4 at *
  generalize sS F⟦X⟧ b = v5 at *
  generalize eS F⟦X⟧ b = v6 at *
  generalize sg F⟦X⟧ b = v7 at *
  generalize C (sg F b) = v8 at *
  linear_combination (((b : F⟦X⟧⟦X⟧) - 1) * v7) * u1 + v2 * d

theorem serR_ne : serR F b ≠ 0 := by
  intro h
  have := congrArg (fun u => coeff 0 (coeff 0 u)) h
  simp only [serR, ser_coeff, map_zero] at this
  simp [Pic.R, Quad.page, blank] at this
end Page

/-! ### Polynomial relations -/

noncomputable def io (F : Type*) [Field F] : Polynomial F →+* F⟦X⟧ := Polynomial.coeToPowerSeries.ringHom
/-- Polynomials in `x` and `y` as power series. -/
noncomputable def iota (F : Type*) [Field F] : Polynomial (Polynomial F) →+* F⟦X⟧⟦X⟧ :=
  Polynomial.coeToPowerSeries.ringHom.comp (Polynomial.mapRingHom (io F))

theorem iota_coeff (A : Polynomial (Polynomial F)) (p q : ℕ) : coeff p (coeff q (iota F A)) = (A.coeff q).coeff p := by
  change coeff p (coeff q ((Polynomial.map (io F) A : Polynomial F⟦X⟧) : F⟦X⟧⟦X⟧)) = _
  rw [Polynomial.coeff_coe, Polynomial.coeff_map]; exact Polynomial.coeff_coe _ _

theorem iota_inj : Function.Injective (iota F) := by
  intro A B h
  ext q p
  rw [← iota_coeff, h, iota_coeff]

theorem iota_up (hb : b ≠ 0) (A : Polynomial (Polynomial F)) : iota F (up b A) = upS F hb (iota F A) := by
  have hb0 : 0 < b := Nat.pos_of_ne_zero hb
  refine ser_ext fun p q => ?_
  rw [iota_coeff]
  change ((Polynomial.expand (Polynomial F) b (A.map (Polynomial.expand F b).toRingHom)).coeff q).coeff p
    = coeff p (coeff q (expand b hb (PowerSeries.map (exS F hb) (iota F A))))
  rw [Polynomial.coeff_expand hb0, coeff_expand]
  split_ifs
  · rw [Polynomial.coeff_map, coeff_map, exS_apply, coeff_expand]
    change (Polynomial.expand F b _).coeff p = _
    rw [Polynomial.coeff_expand hb0]
    split_ifs
    · rw [iota_coeff]
    · rfl
  · simp

theorem iota_x (p : Polynomial F) : iota F (Polynomial.C p) = C (io F p) := by
  change ((Polynomial.map (io F) (Polynomial.C p) : Polynomial F⟦X⟧) : F⟦X⟧⟦X⟧) = _
  rw [Polynomial.map_C, Polynomial.coe_C]

theorem io_X : io F Polynomial.X = X := Polynomial.coe_X
theorem iota_y : iota F Polynomial.X = X := by
  change ((Polynomial.map (io F) Polynomial.X : Polynomial F⟦X⟧) : F⟦X⟧⟦X⟧) = _
  rw [Polynomial.map_X, Polynomial.coe_X]

/-- **No rational relation between `𝒫` and `ℛ`.** -/
theorem no_series_relation (hb : 2 ≤ b) (h0 : (b : F) ≠ 0) (h1 : (b : F) ≠ 1) (A B : Polynomial (Polynomial F))
    (e : iota F A * serP F b + iota F B * serR F b = 0) : A = 0 ∧ B = 0 := by
  have hb' : b ≠ 0 := by omega
  refine no_relation hb h0 h1 A B (iota_inj ?_)
  have t1 : io F (ss F b) = sS F b := by simp [ss, sS, io_X]
  have t2 : io F (ee F b) = eS F b := by simp [ee, eS, sg, io_X]
  have t3 : iota F (ss (Polynomial F) b) = sS F⟦X⟧ b := by simp [ss, sS, iota_y]
  have t4 : iota F (ee (Polynomial F) b) = eS F⟦X⟧ b := by simp [ee, eS, sg, iota_y]
  simp only [map_mul, map_sub, map_add, iota_x, iota_up hb', t1, t2, t3, t4]
  have e' := congrArg (upS F hb') e
  rw [map_add, map_mul, map_mul, map_zero] at e'
  have r := eqR F hb hb'
  have p := eqP F hb hb'
  apply mul_left_cancel₀ (serR_ne F (b := b))
  generalize upS F hb' (iota F A) = Ab at *
  generalize upS F hb' (iota F B) = Bb at *
  generalize upS F hb' (serP F b) = Pb at *
  generalize upS F hb' (serR F b) = Rb at *
  generalize iota F A = a at *
  generalize iota F B = c at *
  generalize serP F b = P at *
  generalize serR F b = R at *
  generalize C (sS F b) = sx at *
  generalize C (eS F b) = ex at *
  generalize sS F⟦X⟧ b = sy at *
  generalize eS F⟦X⟧ b = ey at *
  generalize C (sg F b) * sg F⟦X⟧ b = u at *
  have k : (sx * Ab - ex * Bb) * (sy * P - ey * R) + sx * sy * Bb * R = 0 := by
    linear_combination (u * sx * sy) * e' + (sx * Ab - ex * Bb) * p + (sy * Bb) * r
  linear_combination (sx * Ab - ex * Bb) * sy * e - a * k
end Blank
#print axioms Blank.no_series_relation
