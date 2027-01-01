import Mathlib
open Polynomial Finset
/-! # The algebra behind Theorem 10.3: equation (15) has no rational solution

`A, B` are polynomials in `y` over `F[x]`.  `up` puts `x^b, y^b` for `x, y`. -/
namespace Blank
variable {F : Type*} [Field F] {b : ℕ}

/-- `t + t² + ⋯ + t^(b-1)`. -/
noncomputable def ee (R : Type*) [CommRing R] (b : ℕ) : R[X] := ∑ i ∈ range b, X ^ i - 1
/-- `1 - t^b`. -/
noncomputable def ss (R : Type*) [CommRing R] (b : ℕ) : R[X] := 1 - X ^ b

theorem ee_map {R S : Type*} [CommRing R] [CommRing S] (f : R →+* S) : (ee R b).map f = ee S b := by
  simp [ee, Polynomial.map_sum]
theorem ss_map {R S : Type*} [CommRing R] [CommRing S] (f : R →+* S) : (ss R b).map f = ss S b := by simp [ss]

/-- `(1 - t^b) g(t^b) = (t + ⋯ + t^(b-1)) h(t^b)` forces `h = 0`: compare the powers `t^(bm+1)`. -/
theorem no_const (hb : 2 ≤ b) (g h : F[X]) (e : ss F b * expand F b g = ee F b * expand F b h) : h = 0 := by
  have hb0 : 0 < b := by omega
  ext m
  have l : ss F b * expand F b g = expand F b ((1 - X) * g) := by simp [ss]
  rw [l] at e
  have c := congrArg (fun p => p.coeff (b * m + 1)) e
  have nd : ¬ b ∣ b * m + 1 := by
    intro hd; have := (Nat.dvd_add_right (dvd_mul_right b m)).1 hd
    have := Nat.le_of_dvd (by norm_num) this; omega
  rw [coeff_expand hb0, ite_eq_right nd, ee, sub_mul, one_mul, coeff_sub, coeff_expand hb0, ite_eq_right nd, sub_zero,
    Finset.sum_mul, finsetSum_coeff, Finset.sum_eq_single 1] at c
  · rw [pow_one, coeff_X_mul, coeff_expand_mul' hb0] at c
    rw [← c, coeff_zero]
  · intro i hi h1
    have hi := Finset.mem_range.1 hi
    rw [coeff_X_pow_mul']
    split_ifs with hle
    · rw [coeff_expand hb0, ite_eq_right]
      intro hd
      rcases Nat.eq_zero_or_pos i with z | z
      · rw [z] at hd; exact nd (by simpa using hd)
      · have h2 : b * m + 1 - i = b * m - (i - 1) := by omega
        rw [h2] at hd
        have h3 : i - 1 ≤ b * m := by omega
        have h4 := (Nat.dvd_sub_iff_right h3 (dvd_mul_right b m)).1 hd
        have := Nat.le_of_dvd (by omega) h4
        omega
    · rfl
  · intro h1; exact absurd (Finset.mem_range.2 (by omega)) h1

/-! ### Over the field of fractions of `F[x]` -/

abbrev K (F : Type*) [Field F] := FractionRing F[X]

theorem expand_inj' (hb0 : 0 < b) :
    Function.Injective ((algebraMap F[X] (K F)).comp (expand F b).toRingHom) :=
  (IsFractionRing.injective F[X] (K F)).comp (expand_injective hb0)

/-- `x ↦ x^b` on fractions. -/
noncomputable def phi (hb0 : 0 < b) : K F →+* K F := IsFractionRing.lift (expand_inj' (F := F) hb0)

theorem phi_coe (hb0 : 0 < b) (p : F[X]) : phi hb0 (algebraMap F[X] (K F) p) = algebraMap F[X] (K F) (expand F b p) :=
  IsFractionRing.lift_algebraMap _ p

/-- `x ↦ x^b`, `y ↦ y^b` on polynomials in `y` over `F(x)`. -/
noncomputable def upK (hb0 : 0 < b) : (K F)[X] →+* (K F)[X] :=
  (expand (K F) b).toRingHom.comp (mapRingHom (phi hb0))

theorem upK_eval (hb0 : 0 < b) (A : (K F)[X]) : (upK hb0 A).eval 1 = phi hb0 (A.eval 1) := by
  change eval 1 (expand (K F) b (A.map (phi hb0))) = _
  rw [expand_eval, one_pow, ← Polynomial.eval_map_apply]
  simp

noncomputable def sx (F : Type*) [Field F] (b : ℕ) : K F := algebraMap F[X] (K F) (ss F b)
noncomputable def ex (F : Type*) [Field F] (b : ℕ) : K F := algebraMap F[X] (K F) (ee F b)

theorem value (hb : 2 ≤ b) (hb0 : 0 < b) (u v : K F) (h : sx F b * phi hb0 u = ex F b * phi hb0 v) : v = 0 := by
  obtain ⟨p, q, hq, rfl⟩ := IsFractionRing.div_surjective (A := F[X]) u
  obtain ⟨p', q', hq', rfl⟩ := IsFractionRing.div_surjective (A := F[X]) v
  have inj := IsFractionRing.injective F[X] (K F)
  have n1 : algebraMap F[X] (K F) (expand F b q) ≠ 0 := by
    rw [Ne, map_eq_zero_iff _ inj, expand_eq_zero hb0]; exact nonZeroDivisors.ne_zero hq
  have n2 : algebraMap F[X] (K F) (expand F b q') ≠ 0 := by
    rw [Ne, map_eq_zero_iff _ inj, expand_eq_zero hb0]; exact nonZeroDivisors.ne_zero hq'
  rw [map_div₀, map_div₀, phi_coe, phi_coe, phi_coe, phi_coe, sx, ex] at h
  field_simp at h
  have h' : ss F b * expand F b (p * q') = ee F b * expand F b (p' * q) := by
    apply inj
    simp only [map_mul]
    linear_combination h
  have := no_const hb _ _ h'
  rcases mul_eq_zero.1 this with z | z
  · rw [z, map_zero, zero_div]
  · exact absurd z (nonZeroDivisors.ne_zero hq)

theorem ss_one (R : Type*) [CommRing R] : (ss R b).eval 1 = 0 := by simp [ss]
theorem ee_one (R : Type*) [CommRing R] : (ee R b).eval 1 = b - 1 := by simp [ee, eval_finsetSum]
theorem ss_deg {R : Type*} [CommRing R] : (ss R b).natDegree ≤ b :=
  (natDegree_sub_le _ _).trans (by simpa using natDegree_X_pow_le b)
theorem ee_deg {R : Type*} [CommRing R] : (ee R b).natDegree ≤ b := by
  refine (natDegree_sub_le _ _).trans (max_le ?_ (by simp))
  exact natDegree_sum_le_of_forall_le _ _ fun i hi => (natDegree_X_pow_le i).trans (Finset.mem_range.1 hi).le

/-- The heart of the matter: a fraction in lowest terms does not solve the equation. -/
theorem no_coprime (hb : 2 ≤ b) (hb0 : 0 < b) (h0 : (b : F) ≠ 0) (h1 : (b : F) ≠ 1) {A B : (K F)[X]} (hc : IsCoprime A B)
    (hA : A ≠ 0) (hB : B ≠ 0)
    (e : (C (sx F b) * upK hb0 A - C (ex F b) * upK hb0 B) * (ss (K F) b * B + ee (K F) b * A)
      = C (sx F b) * ss (K F) b * upK hb0 B * A) : False := by
  have inj := IsFractionRing.injective F[X] (K F)
  have bK : (b : K F) ≠ 0 := by
    have : algebraMap F[X] (K F) (C (b : F)) ≠ 0 := by
      rw [Ne, map_eq_zero_iff _ inj, C_eq_zero]; exact h0
    simpa using this
  have bK1 : (b : K F) - 1 ≠ 0 := by
    have : algebraMap F[X] (K F) (C ((b : F) - 1)) ≠ 0 := by
      rw [Ne, map_eq_zero_iff _ inj, C_eq_zero, sub_eq_zero]; exact h1
    simpa using this
  have sx0 : sx F b ≠ 0 := by
    rw [sx, Ne, map_eq_zero_iff _ inj]; intro h
    have := congrArg (fun p => p.coeff 0) h
    simp [ss, hb0.ne] at this
  have ex0 : ex F b ≠ 0 := by
    intro h
    have := value (F := F) hb hb0 0 1 (by rw [h]; simp)
    exact one_ne_zero this
  set EA := upK hb0 A with hEA
  set EB := upK hb0 B with hEB
  set Q := C (sx F b) * EA - C (ex F b) * EB with hQ
  set N := ss (K F) b * B + ee (K F) b * A with hN
  have cE : IsCoprime EA EB := hc.map (upK hb0)
  have cQ : IsCoprime Q EB := by
    have u : IsUnit (C (sx F b) : (K F)[X]) := isUnit_C.2 (isUnit_iff_ne_zero.2 sx0)
    have h1 : IsCoprime (C (sx F b) * EA) EB := (isCoprime_mul_unit_left_left u _ _).2 cE
    have := h1.add_mul_right_left (-C (ex F b))
    rwa [show C (sx F b) * EA + -C (ex F b) * EB = Q by rw [hQ]; ring] at this
  -- values at `y = 1`
  have q1 : Q.eval 1 = sx F b * phi hb0 (A.eval 1) - ex F b * phi hb0 (B.eval 1) := by
    rw [hQ, eval_sub, eval_mul, eval_mul, eval_C, eval_C, hEA, hEB, upK_eval, upK_eval]
  have A1 : A.eval 1 = 0 := by
    by_contra hne
    have := congrArg (eval 1) e
    rw [eval_mul, hN, eval_add, eval_mul, eval_mul, ss_one, ee_one, zero_mul, zero_add, eval_mul, eval_mul, eval_mul,
      ss_one, mul_zero, zero_mul, zero_mul] at this
    have q0 := (mul_eq_zero.1 this).resolve_right (mul_ne_zero bK1 hne)
    rw [q1, sub_eq_zero] at q0
    have z := value hb hb0 _ _ q0
    rw [z, map_zero, mul_zero] at q0
    exact hne ((map_eq_zero _).1 ((mul_eq_zero.1 q0).resolve_left sx0))
  have B1 : B.eval 1 ≠ 0 := by
    intro h
    obtain ⟨u, v, huv⟩ := hc
    have := congrArg (eval 1) huv
    simp [A1, h] at this
  have Q1 : Q.eval 1 ≠ 0 := by
    rw [q1, A1, map_zero, mul_zero, zero_sub, neg_ne_zero]
    exact mul_ne_zero ex0 ((_root_.map_ne_zero _).2 B1)
  have Q0 : Q ≠ 0 := fun h => Q1 (by rw [h, eval_zero])
  -- the common factor
  obtain ⟨W, hW⟩ : Q ∣ C (sx F b) * ss (K F) b * A := by
    refine cQ.dvd_of_dvd_mul_left ⟨N, ?_⟩
    rw [e]; ring
  have hN' : N = EB * W := by
    apply mul_left_cancel₀ Q0
    rw [e]; linear_combination EB * hW
  have hs0 : ss (K F) b ≠ 0 := by
    intro h; have := congrArg (fun p => p.coeff 0) h; simp [ss, hb0.ne] at this
  have W0 : W ≠ 0 := by
    intro h; rw [h, mul_zero] at hW
    exact mul_ne_zero (mul_ne_zero (C_ne_zero.2 sx0) hs0) hA hW
  have dA : (X - C 1) ∣ A := dvd_iff_isRoot.2 A1
  have ds : (X - C 1) ∣ ss (K F) b := dvd_iff_isRoot.2 (ss_one _)
  have cX : IsCoprime ((X - C 1) ^ 2) Q := by
    refine IsCoprime.pow_left ?_
    exact (irreducible_X_sub_C (1 : K F)).coprime_iff_not_dvd.2 fun h => Q1 (dvd_iff_isRoot.1 h)
  have dW : (X - C 1) ^ 2 ∣ W := by
    refine cX.dvd_of_dvd_mul_left ?_
    rw [← hW, pow_two]
    exact mul_dvd_mul (ds.mul_left _) dA
  have degW : 2 ≤ W.natDegree := by
    have := natDegree_le_of_dvd dW W0
    rwa [natDegree_pow, natDegree_X_sub_C, mul_one] at this
  have phinj : Function.Injective (phi (F := F) hb0) := (phi hb0).injective
  have degE : ∀ P : (K F)[X], (upK hb0 P).natDegree = P.natDegree * b := by
    intro P
    change (expand (K F) b (P.map (phi hb0))).natDegree = _
    rw [natDegree_expand, natDegree_map_eq_of_injective phinj]
  have EB0 : EB ≠ 0 := by
    intro h; apply hB
    have h' : expand (K F) b (B.map (phi hb0)) = 0 := h
    rwa [expand_eq_zero hb0, Polynomial.map_eq_zero] at h'
  rcases Nat.lt_or_ge B.natDegree A.natDegree with h | h
  · have dQ : A.natDegree * b ≤ Q.natDegree := by
      refine le_natDegree_of_ne_zero ?_
      have z : EB.coeff (A.natDegree * b) = 0 := by
        refine coeff_eq_zero_of_natDegree_lt ?_
        rw [hEB, degE]; exact Nat.mul_lt_mul_of_pos_right h hb0
      have y : EA.coeff (A.natDegree * b) = phi hb0 A.leadingCoeff := by
        change (expand (K F) b (A.map (phi hb0))).coeff _ = _
        rw [coeff_expand_mul hb0, coeff_map]; rfl
      rw [hQ, coeff_sub, coeff_C_mul, coeff_C_mul, z, y, mul_zero, sub_zero]
      exact mul_ne_zero sx0 ((_root_.map_ne_zero _).2 (leadingCoeff_ne_zero.2 hA))
    have d := congrArg natDegree hW
    rw [natDegree_mul Q0 W0] at d
    have d' : (C (sx F b) * ss (K F) b * A).natDegree ≤ b + A.natDegree := by
      refine natDegree_mul_le.trans (Nat.add_le_add_right ?_ _)
      exact (natDegree_C_mul_le _ _).trans ss_deg
    have : 1 ≤ A.natDegree := by omega
    nlinarith
  · have d := congrArg natDegree hN'
    rw [natDegree_mul EB0 W0, hEB, degE] at d
    have d' : N.natDegree ≤ b + B.natDegree := by
      refine (natDegree_add_le _ _).trans (max_le ?_ ?_)
      · exact natDegree_mul_le.trans (Nat.add_le_add_right ss_deg _)
      · exact natDegree_mul_le.trans (Nat.add_le_add ee_deg h)
    have hB0 : B.natDegree = 0 := by
      by_contra hne
      have : 1 ≤ B.natDegree := by omega
      nlinarith
    have hA0 : A.natDegree = 0 := by omega
    have := natDegree_le_of_dvd dA hA
    rw [natDegree_X_sub_C] at this; omega

/-! ### Back to polynomials -/

/-- `x ↦ x^b`, `y ↦ y^b` on `F[x][y]`. -/
noncomputable def up (b : ℕ) : F[X][X] →+* F[X][X] :=
  (expand F[X] b).toRingHom.comp (mapRingHom (expand F b).toRingHom)

noncomputable def inc (F : Type*) [Field F] : F[X][X] →+* (K F)[X] := mapRingHom (algebraMap F[X] (K F))

theorem inc_inj : Function.Injective (inc F) := map_injective _ (IsFractionRing.injective F[X] (K F))

theorem inc_up (hb0 : 0 < b) (A : F[X][X]) : inc F (up b A) = upK hb0 (inc F A) := by
  change (expand F[X] b (A.map (expand F b).toRingHom)).map _ = expand (K F) b ((A.map _).map _)
  rw [map_expand, Polynomial.map_map, Polynomial.map_map]
  congr 2
  exact RingHom.ext fun p => (phi_coe hb0 p).symm

/-- The equation for a relation `A 𝒫 + B ℛ = 0` has only the trivial solution. -/
theorem no_relation (hb : 2 ≤ b) (h0 : (b : F) ≠ 0) (h1 : (b : F) ≠ 1) (A B : F[X][X])
    (e : (C (ss F b) * up b A - C (ee F b) * up b B) * (ss F[X] b * B + ee F[X] b * A)
      = C (ss F b) * ss F[X] b * up b B * A) : A = 0 ∧ B = 0 := by
  classical
  have hb0 : 0 < b := by omega
  have e' := congrArg (inc F) e
  have iC : ∀ p, inc F (C p) = C (algebraMap F[X] (K F) p) := fun p => by simp [inc]
  have is : inc F (ss F[X] b) = ss (K F) b := ss_map _
  have ie : inc F (ee F[X] b) = ee (K F) b := ee_map _
  simp only [map_mul, map_sub, map_add, iC, inc_up hb0, is, ie] at e'
  change (C (sx F b) * _ - C (ex F b) * _) * _ = C (sx F b) * _ * _ * _ at e'
  have hup : ∀ P : (K F)[X], upK hb0 P = 0 → P = 0 := by
    intro P h
    have h' : expand (K F) b (P.map (phi hb0)) = 0 := h
    rwa [expand_eq_zero hb0, Polynomial.map_eq_zero] at h'
  by_contra hne
  set a := inc F A
  set c := inc F B
  have hne' : ¬ (a = 0 ∧ c = 0) := fun h => hne
    ⟨inc_inj (by rw [map_zero]; exact h.1), inc_inj (by rw [map_zero]; exact h.2)⟩
  have inj := IsFractionRing.injective F[X] (K F)
  have sx0 : sx F b ≠ 0 := by
    rw [sx, Ne, map_eq_zero_iff _ inj]; intro h
    have := congrArg (fun p => p.coeff 0) h
    simp [ss, hb0.ne] at this
  have ex0 : ex F b ≠ 0 := by
    intro h
    exact one_ne_zero (value (F := F) hb hb0 0 1 (by rw [h]; simp))
  have s0 : ss (K F) b ≠ 0 := by
    intro h; have := congrArg (fun p => p.coeff 0) h; simp [ss, hb0.ne] at this
  have e0 : ee (K F) b ≠ 0 := by
    intro h
    have := congrArg (eval 1) h
    rw [ee_one, eval_zero] at this
    have : algebraMap F[X] (K F) (C ((b : F) - 1)) = 0 := by simpa using this
    rw [map_eq_zero_iff _ inj, C_eq_zero, sub_eq_zero] at this
    exact h1 this
  have ha : a ≠ 0 := by
    intro h
    have hc : c ≠ 0 := fun h' => hne' ⟨h, h'⟩
    rw [h, map_zero, mul_zero, zero_sub, mul_zero, mul_zero, add_zero] at e'
    rcases mul_eq_zero.1 e' with z | z
    · exact hc (hup _ ((mul_eq_zero.1 (neg_eq_zero.1 z)).resolve_left (C_ne_zero.2 ex0)))
    · exact hc ((mul_eq_zero.1 z).resolve_left s0)
  have hc : c ≠ 0 := by
    intro h
    rw [h, map_zero, mul_zero, sub_zero, mul_zero, zero_add, mul_zero, zero_mul] at e'
    rcases mul_eq_zero.1 e' with z | z
    · exact ha (hup _ ((mul_eq_zero.1 z).resolve_left (C_ne_zero.2 sx0)))
    · exact ha ((mul_eq_zero.1 z).resolve_left e0)
  let g := EuclideanDomain.gcd a c
  have g0 : g ≠ 0 := fun h => ha (EuclideanDomain.gcd_eq_zero_iff.1 h).1
  obtain ⟨a', ha'⟩ := EuclideanDomain.gcd_dvd_left a c
  obtain ⟨c', hc'⟩ := EuclideanDomain.gcd_dvd_right a c
  change a = g * a' at ha'
  change c = g * c' at hc'
  have co : IsCoprime a' c' := by
    have bez := EuclideanDomain.gcd_eq_gcd_ab a c
    change g = _ at bez
    refine ⟨EuclideanDomain.gcdA a c, EuclideanDomain.gcdB a c, mul_left_cancel₀ g0 ?_⟩
    rw [mul_one]
    conv_rhs => rw [bez]
    conv_rhs => rw [ha', hc']
    have q1 : ∀ x y : (K F)[X], x = g * a' → y = g * c' → g * (EuclideanDomain.gcdA a c * a' + EuclideanDomain.gcdB a c * c')
        = x * EuclideanDomain.gcdA a c + y * EuclideanDomain.gcdB a c := by
      rintro x y rfl rfl; ring
    rw [← ha', ← hc']; exact q1 a c ha' hc'
  have G0 : upK hb0 g ≠ 0 := fun h => g0 (hup _ h)
  refine no_coprime hb hb0 h0 h1 co (fun h => ha (by rw [ha', h, mul_zero])) (fun h => hc (by rw [hc', h, mul_zero])) ?_
  apply mul_left_cancel₀ (mul_ne_zero G0 g0)
  have key : ∀ x y : (K F)[X], x = g * a' → y = g * c' →
      (C (sx F b) * upK hb0 x - C (ex F b) * upK hb0 y) * (ss (K F) b * y + ee (K F) b * x)
        = C (sx F b) * ss (K F) b * upK hb0 y * x →
      upK hb0 g * g * ((C (sx F b) * upK hb0 a' - C (ex F b) * upK hb0 c') * (ss (K F) b * c' + ee (K F) b * a'))
        = upK hb0 g * g * (C (sx F b) * ss (K F) b * upK hb0 c' * a') := by
    rintro x y rfl rfl h
    rw [map_mul, map_mul] at h
    linear_combination h
  exact key a c ha' hc' e'
end Blank
#print axioms Blank.no_relation
