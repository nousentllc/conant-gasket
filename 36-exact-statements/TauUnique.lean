import R19Details
import Identity
import ConantGasket.Order2
open Conant hiding X
open Reach hiding V
open Six Ink Formal PowerSeries
open Mult (Series)
/-! # Lemma 8.11 as printed: `τ` is the only solution of (star), the child rule for every cell, and `φ = 0` -/
set_option linter.all false
set_option linter.deprecated false
set_option maxHeartbeats 1600000
namespace TauU
noncomputable section
open Sprint (Below lowProd raiseProd lowHalf halfMap)

/-- The field in which (star) is written. -/
abbrev Fr := FractionRing A
/-- A series in `λ = x-1`, `μ = y-1` as an element of that field. -/
def em (s : Series) : Fr := algebraMap A Fr (embed s)
def xx : Fr := algebraMap A Fr x
def yy : Fr := algebraMap A Fr y

/-- **Equation (star)** of Lemma 8.11.  `swing t` is `t(x², y²)`. -/
def Star (t : Series) : Prop := 1 / em (swing t) = xx / (xx ^ 2 - 1) + 1 / (yy / (yy ^ 2 - 1) + em t)

theorem inj : Function.Injective (algebraMap A Fr) := IsFractionRing.injective A Fr

theorem c0 : (constantCoeff (R := W)) x = 1 ∧ (constantCoeff (R := W)) y = 1 + X ∧ (constantCoeff (R := W)) U = 0 := by
  refine ⟨by simp [x], by simp [y], by simp [U, x]⟩

/-- Cleared of denominators. -/
theorem star_iff (t : Series) : Star t ↔ U * (y + V * embed t) = embed (swing t) * (x * y + x * V * embed t + U * V) := by
  have uv := regular
  have hU : U ≠ 0 := by rintro h; have := @uv 0 1 (by simp [h]); exact zero_ne_one this
  have hV : V ≠ 0 := by rintro h; have := @uv 0 1 (by simp [h]); exact zero_ne_one this
  have eV : constantCoeff (constantCoeff V) = 0 := by simp [V, y]
  have h1 : y + V * embed t ≠ 0 := by
    intro h
    have := congrArg (fun a => constantCoeff (constantCoeff a)) h
    simp [y, V] at this
  have h2 : x * y + x * V * embed t + U * V ≠ 0 := by
    intro h
    have := congrArg (fun a => constantCoeff (constantCoeff a)) h
    simp [x, y, V, U] at this
  have nz : ∀ {a : A}, a ≠ 0 → algebraMap A Fr a ≠ 0 := fun h h' => h (inj (by rw [h', map_zero]))
  have fU : xx ^ 2 - 1 ≠ 0 := by have := nz hU; rwa [U, map_sub, map_pow, map_one] at this
  have fV : yy ^ 2 - 1 ≠ 0 := by have := nz hV; rwa [V, map_sub, map_pow, map_one] at this
  have f1 : yy + (yy ^ 2 - 1) * em t ≠ 0 := by have := nz h1; rwa [V, map_add, map_mul, map_sub, map_pow, map_one] at this
  have f2 : xx * yy + xx * (yy ^ 2 - 1) * em t + (xx ^ 2 - 1) * (yy ^ 2 - 1) ≠ 0 := by
    have := nz h2; rwa [U, V, map_add, map_add, map_mul, map_mul, map_mul, map_mul, map_sub, map_sub, map_pow, map_pow, map_one] at this
  have rhs : xx / (xx ^ 2 - 1) + 1 / (yy / (yy ^ 2 - 1) + em t)
      = (xx * yy + xx * (yy ^ 2 - 1) * em t + (xx ^ 2 - 1) * (yy ^ 2 - 1)) / ((xx ^ 2 - 1) * (yy + (yy ^ 2 - 1) * em t)) := by
    have : yy / (yy ^ 2 - 1) + em t = (yy + (yy ^ 2 - 1) * em t) / (yy ^ 2 - 1) := by field_simp
    rw [this, one_div_div]; field_simp
  have poly : (U * (y + V * embed t) = embed (swing t) * (x * y + x * V * embed t + U * V)) ↔
      (xx ^ 2 - 1) * (yy + (yy ^ 2 - 1) * em t) = em (swing t) * (xx * yy + xx * (yy ^ 2 - 1) * em t + (xx ^ 2 - 1) * (yy ^ 2 - 1)) := by
    rw [← inj.eq_iff]
    simp only [U, V, map_add, map_mul, map_sub, map_pow, map_one]; rfl
  rw [Star, rhs, poly]
  by_cases z : em (swing t) = 0
  · rw [z, div_zero, zero_mul]
    constructor
    · intro h; exact absurd h.symm (div_ne_zero f2 (mul_ne_zero fU f1))
    · intro h; exact absurd h (mul_ne_zero fU f1)
  · rw [div_eq_div_iff z (mul_ne_zero fU f1), one_mul, mul_comm (em _)]

theorem swing_inj : Function.Injective swing := by
  have sub1 : constantCoeff (Formal.sq X) = 0 := by rw [sqX]; exact q0
  -- `sq` is injective: compare orders
  have key : ∀ f : W, Formal.sq f = 0 → f = 0 := by
    intro f h
    have hs : sr (Formal.sq f) = f := by
      change subst rt (subst q f) = f
      rw [subst_comp_subst_apply (HasSubst.of_constantCoeff_zero (a := q) q0) (HasSubst.of_constantCoeff_zero (a := rt) rt0)]
      have : subst rt q = (X : W) := by
        have e : subst rt q = sr q := rfl
        have e1 : sr X = rt := subst_X (HasSubst.of_constantCoeff_zero (a := rt) rt0)
        rw [e, q, map_sub, map_pow, map_add, map_one, e1, sqrtLaw]; ring
      rw [this]
      change MvPowerSeries.subst (fun _ : Unit => (X : W)) f = f
      have eq : (fun _ : Unit => (X : W)) = MvPowerSeries.X := by funext i; cases i; rfl
      rw [eq, MvPowerSeries.subst_self]; rfl
    rw [← hs, h, map_zero]
  have iq : Function.Injective Formal.sq := (injective_iff_map_eq_zero Formal.sq).2 key
  have iY : Function.Injective (Ymap Formal.sq) := by
    intro a b h
    apply Formal.rows; intro i; apply iq
    exact (runY Formal.sq a i).symm.trans ((by rw [h] : row (Ymap Formal.sq a) i = row (Ymap Formal.sq b) i).trans (runY Formal.sq b i))
  intro a b h
  have h1 := iY h
  have h2 : Formal.flip a = Formal.flip b := iY (by rw [← invol (Ymap Formal.sq (Formal.flip a)), ← invol (Ymap Formal.sq (Formal.flip b))]; exact congrArg Formal.flip h1)
  rw [← invol a, h2, invol]

theorem regXY {a b : A} (h : x * y * a = x * y * b) : a = b := by
  have hx : x ≠ 0 := by intro h; have := congrArg (fun a => constantCoeff (constantCoeff a)) h; simp [x] at this
  have hy : y ≠ 0 := by intro h; have := congrArg (fun a => constantCoeff (constantCoeff a)) h; simp [y] at this
  exact mul_left_cancel₀ (mul_ne_zero hx hy) h

/-- (star) in the form of a recursion for the coefficients. -/
theorem star_fixed (t : Series) : Star t ↔ t = ax eps - prod (ay eps) (prod (ax eps) t + prod (t - ax eps) (subRoot t)) := by
  have a : swing (ax eps) = ax (Formal.sq eps) := sx _
  have b : swing (ay eps) = ay (Formal.sq eps) := sy _
  rw [star_iff, ← swing_inj.eq_iff, ← faithful.eq_iff, swingSub, swingProd, swingAdd, swingProd, swingProd, swingSub, returnRoot, a, b,
    map_sub, product, map_add, product, product, map_sub, xEps, yEps]
  constructor
  · intro h; apply regXY; linear_combination -h
  · intro h; linear_combination (-(x * y)) * h

theorem low_subRoot {s : Series} {n : ℕ} (h : Below s n) : Below (subRoot s) n := by
  rw [← Sprint.halfTwice]; exact lowHalf (lowHalf h)

theorem subRootSub (a b : Series) : subRoot (a - b) = subRoot a - subRoot b := by
  simp only [← Sprint.halfTwice, Sprint.halfMinus]

theorem unique {t t' : Series} (h : Star t) (h' : Star t') : t = t' := by
  rw [star_fixed] at h h'
  have eq : t - t' = 0 - prod (ay eps) (prod (ax eps) (t - t') + prod (subRoot t) (t - t') + prod (t' - ax eps) (subRoot (t - t'))) := by
    apply faithful
    have g := congrArg embed h
    have g' := congrArg embed h'
    simp only [map_add, map_sub, product, map_zero, subRootSub] at g g' ⊢
    linear_combination g - g'
  have z : ay eps (0, 0) = 0 := by simp [ay, ax, Formal.flip, coeff_zero_eq_constantCoeff, eps0]
  have add : ∀ {a b : Series} {n}, Below a n → Below b n → Below (a + b) n := by
    intro a b n ha hb p hp; rw [Pi.add_apply, ha p hp, hb p hp, add_zero]
  have t (n : ℕ) : Below (t - t') n := by
    induction n with
    | zero => intro p hp; omega
    | succ n ih =>
      intro p hp
      rw [eq, Pi.sub_apply, raiseProd (add (add (lowProd ih _) (lowProd ih _)) (lowProd (low_subRoot ih) _)) z p hp, Pi.zero_apply, sub_zero]
  apply sub_eq_zero.1
  funext p
  exact t (p.1 + p.2 + 1) p (by omega)

/-- **Lemma 8.11, first sentence.**  There is exactly one power series `τ`, divisible by `λ`, that satisfies (star). -/
theorem exactly_one : ∃! t : Series, (∀ k, t (0, k) = 0) ∧ Star t := by
  refine ⟨Mult.coeff, ⟨Mult.noX, (star_fixed _).2 ?_⟩, fun t h => unique h.2 ((star_fixed _).2 ?_)⟩ <;>
  · conv_lhs => rw [fixedSeries]
    rw [factor]

/-- The series `φ = P + τ R` of a cell, for any doodle. -/
def phi (s : St ℤ) : Series := liftPen (pArr s) + mulTau (liftPen (rArr s))

/-- `J_e`, as defined in the text: `(x² - 1) J_e F = x^(1+e) F(x²) - x^(1-e) F(1)`. -/
theorem J_def (e : Bool) (f : W) : q * lin (JJ e) f = (1 + X) ^ (1 + e.toNat) * Formal.sq f - (1 + X) ^ (1 - e.toNat) * C (constantCoeff f) := by
  have cst : ∀ c : K, lin (JJ e) (C c) = C ((e.toNat : K) * c) := by
    intro c
    apply PowerSeries.ext; intro n
    rw [lin, coeff_mk, Finset.sum_eq_single 0, coeff_zero_eq_constantCoeff, constantCoeff_C, coeff_C]
    · have j0 : jap 2 e.toNat 0 n = e.toNat.choose (n + 1) := by simp [jap, kap_zero_left]
      rw [JJ, j0]
      rcases n with _ | n
      · simp
      · rw [if_neg (by omega), Nat.choose_eq_zero_of_lt (by have : e.toNat ≤ 1 := Bool.toNat_le e; omega)]; simp
    · intro i _ hi; rw [coeff_C, if_neg hi, mul_zero]
    · intro h; exact absurd (Finset.mem_range.2 (by omega)) h
  have h0 : constantCoeff (f - C (constantCoeff f)) = 0 := by simp
  have h := clearJ e _ h0
  rw [linSub, linSub, cst, linPull, linPull, show Formal.sq (C (constantCoeff f)) = C (constantCoeff f) from subst_C _] at h
  cases e
  · simp only [Bool.toNat_false, Nat.cast_zero, zero_mul, map_zero, sub_zero, pow_zero, one_mul, add_zero, pow_one] at h ⊢
    linear_combination h
  · simp only [Bool.toNat_true, Nat.cast_one, one_mul, pow_one, Nat.sub_self, pow_zero, q] at h ⊢
    linear_combination h

/-- `J_e^x` and `J_f^y`. -/
def Jx (e : Bool) : Series → Series := Xmap (lin (JJ e))
def Jy (f : Bool) : Series → Series := Ymap (lin (JJ f))

/-- **Lemma 8.11, the child rule**, for every cell of every doodle. -/
theorem child_rule (s : St ℤ) (e f : Bool) : embed (phi (s.child 2 e.toNat f.toNat))
    = embed (Jy f (Jx e (phi s))) + x ^ e.toNat * y ^ f.toNat * embed (swing (phi s))
      + Formal.tau * y ^ f.toNat * embed (Ymap Formal.sq (Jx e (phi s))) := by
  have step : phi (s.child 2 e.toNat f.toNat) = advance e f (phi s) := by
    have r := intertwine e f (liftPen (rArr s))
    unfold Residual at r
    rw [phi, phi, childP, childR, tauAdd, advanceAdd, r]
    simp only [advance]; abel
  have p1 : embed (ay ((1 + X) ^ f.toNat)) = y ^ f.toNat := by rw [embedY, map_pow]; rfl
  have p2 : embed (ax ((1 + X) ^ e.toNat)) = x ^ e.toNat := by rw [embedX, map_pow, map_add, map_one, map_X]; rfl
  rw [step, advance, map_add, map_add, multiply, rect, rect, rect, yLin, xLin, yLin, yProduct, axFixed Formal.sq (fun c => subst_C c),
    product, product, product, p1, p2]
  change embed (Jy f (Jx e (phi s))) + y ^ f.toNat * (x ^ e.toNat * embed (swing (phi s)))
    + Formal.tau * (y ^ f.toNat * embed (Ymap Formal.sq (Jx e (phi s)))) = _
  ring

/-- The colour `P` is `φ(1,1)`, the constant coefficient in `λ, μ`. -/
theorem colour (s : St ℤ) : phi s (0, 0) = (s.p 0 0 : K) := by
  have z : Mult.coeff (0, 0) = 0 := Mult.noX 0
  have z' : Mult.coeff 0 = 0 := z
  simp [phi, liftPen, mulTau, box, z', pArr]

/-- **Lemma 8.11, last sentence.**  If `φ = 0`, all later colours in the cell are `0`, as integers; in particular it is a bubble. -/
theorem zero_quiet (s : Pic ℤ) {p q : ℕ} (h : phi (st s p q) = 0) : Quiet 2 s p q ∧ Bubble 2 s p q := by
  have ch : ∀ (v : St ℤ) (e f : Bool), phi v = 0 → phi (v.child 2 e.toNat f.toNat) = 0 := by
    intro v e f hv
    apply faithful
    have z : ∀ a b : Ink.Mat, two a b (0 : Series) = 0 := by intro a b; funext k; simp [two]
    have step : phi (v.child 2 e.toNat f.toNat) = advance e f (phi v) := by
      have r := intertwine e f (liftPen (rArr v))
      unfold Residual at r
      rw [phi, phi, childP, childR, tauAdd, advanceAdd, r]
      simp only [advance]; abel
    rw [step, hv, advance, z, z, z]
    congr 1
    funext k; simp [mulTau]
  have lift : ∀ e < 2, ∃ e' : Bool, e'.toNat = e := by
    intro e he; interval_cases e
    · exact ⟨false, rfl⟩
    · exact ⟨true, rfl⟩
  have p0 : ∀ v : St ℤ, phi v = 0 → v.p 0 0 = 0 := by
    intro v hv
    have := colour v
    rw [hv, Pi.zero_apply] at this
    exact_mod_cast this.symm
  have Qt : Quiet 2 s p q := by
    refine quiet_of_invariant (fun s p q => phi (st s p q) = 0) ?_ ?_ (by norm_num) h
    · intro s p q h
      refine ⟨p0 _ h, fun e he => ?_⟩
      obtain ⟨e', rfl⟩ := lift e he
      have a := p0 _ (ch _ e' false h)
      have b := p0 _ (ch _ e' true h)
      rw [St.cp0, St.t0, St.t0] at a b
      rw [T_st]
      simp only [Bool.toNat_false, Bool.toNat_true] at a b
      push_cast at a b ⊢
      linear_combination b - a
    · intro s p q e f he hf h
      obtain ⟨e', rfl⟩ := lift e he
      obtain ⟨f', rfl⟩ := lift f hf
      rw [st_step he hf]; exact ch _ e' f' h
  exact ⟨Qt, (bubble_iff_quiet le_rfl s p q).2 Qt⟩
end
end TauU
