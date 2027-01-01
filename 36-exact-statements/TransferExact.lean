import ConantGasket
open Finset
/-! # Lemmas 2.2 and 2.3 as printed -/
set_option linter.all false
set_option linter.deprecated false
namespace Exact
open Conant hiding X
open Polynomial
variable {A : Type*} [CommRing A] {b : ℕ}

/-- The integers `c_i(j,s,f)` of Lemma 2.2, `s ∈ {0,1}`. -/
noncomputable def cc (b f s i j : ℕ) : ℤ :=
  if s = 0 then kap b f i j else kap b f i (j + 1) - if i = 0 then 0 else (b : ℤ) * kap b f (i - 1) j

/-- **Lemma 2.2, the formula.**  `G(bk+f) = C(f,s) F(k)`; the sums run to `i = j`. -/
theorem sums {f s : ℕ} (hf : f < b) (hs : s ≤ 1) (F : ℕ → A) (j q : ℕ) :
    S^[j] (fun y => (((y % b).choose s : ℕ) : A) * F (y / b)) (b * q + f) = ∑ i ∈ range (j + 1), (cc b f s i j : A) * S^[i] F q := by
  rcases Nat.le_one_iff_eq_zero_or_eq_one.1 hs with rfl | rfl
  · simp only [Nat.choose_zero_right, Nat.cast_one, one_mul, cc, if_true]
    exact S_iter_ext hf F j q
  · have h1 := S_iter_dig hf F j q
    have h2 := S_iter_ext hf (S F) j q
    have e : (fun y => (((y % b).choose 1 : ℕ) : A) * F (y / b))
        = fun y => (((b : A) - 1) * S F (y / b) + ((y % b : ℕ) : A) * F (y / b)) + (-((b : A) - 1)) * Conant.ext b (S F) y := by
      funext y; rw [Nat.choose_one_right]; simp only [Conant.ext]; ring
    rw [e, S_iter_add', S_iter_mul, h1, h2]
    have top : cc b f 1 (j + 1) j = 0 := by
      have k : ∀ i, kap b f i i = (b : ℤ) ^ i := by
        intro i
        have hX : (X : ℤ[X]) ∣ Qp b := by rw [X_dvd_iff, coeff_Qp]; simp
        obtain ⟨r, hr⟩ := hX
        have r0 : r.coeff 0 = b := by
          have := congrArg (fun p => p.coeff 1) hr
          simp only [coeff_X_mul, coeff_Qp] at this; simpa using this.symm
        rw [kap, hr, mul_pow, show ((1 + X : ℤ[X]) ^ f * (X ^ i * r ^ i)) = X ^ i * ((1 + X) ^ f * r ^ i) by ring,
          coeff_X_pow_mul', if_pos le_rfl, Nat.sub_self, mul_coeff_zero, coeff_zero_eq_eval_zero, coeff_zero_eq_eval_zero]
        rw [eval_pow, eval_pow, ← coeff_zero_eq_eval_zero r, r0]; simp
      simp only [cc, one_ne_zero, if_false, Nat.succ_ne_zero, Nat.add_sub_cancel, k]; ring
    have h3 : ∑ i ∈ range (j + 1), (cc b f 1 i j : A) * S^[i] F q = ∑ i ∈ range (j + 2), (cc b f 1 i j : A) * S^[i] F q := by
      rw [Finset.sum_range_succ _ (j + 1), top]; simp
    rw [h3, Finset.sum_range_succ' (fun i => (cc b f 1 i j : A) * S^[i] F q) (j + 1), Finset.sum_range_succ' _ (j + 1), Finset.mul_sum,
      add_right_comm, ← Finset.sum_add_distrib]
    congr 1
    · refine Finset.sum_congr rfl fun i _ => ?_
      simp only [cc, jap, one_ne_zero, if_false, Nat.succ_ne_zero, Nat.add_sub_cancel, Int.cast_sub, Int.cast_mul, Int.cast_natCast]
      rw [← Function.iterate_succ_apply S i F]; ring

theorem coeff_low (b i : ℕ) : ∃ r : ℤ[X], Qp b ^ i = X ^ i * r ^ i ∧ r.coeff 0 = b ∧ r.coeff 1 = b.choose 2 := by
  have hX : (X : ℤ[X]) ∣ Qp b := by rw [X_dvd_iff, coeff_Qp]; simp
  obtain ⟨r, hr⟩ := hX
  refine ⟨r, by rw [hr, mul_pow], ?_, ?_⟩
  · have := congrArg (fun p => p.coeff 1) hr
    simp only [coeff_X_mul, coeff_Qp] at this; simpa using this.symm
  · have := congrArg (fun p => p.coeff 2) hr
    simp only [coeff_X_mul, coeff_Qp] at this; simpa using this.symm

theorem kap_diag (b f i : ℕ) : kap b f i i = (b : ℤ) ^ i := by
  obtain ⟨r, hr, r0, -⟩ := coeff_low b i
  rw [kap, hr, show ((1 + X : ℤ[X]) ^ f * (X ^ i * r ^ i)) = X ^ i * ((1 + X) ^ f * r ^ i) by ring,
    coeff_X_pow_mul', if_pos le_rfl, Nat.sub_self, mul_coeff_zero, coeff_zero_eq_eval_zero, coeff_zero_eq_eval_zero, eval_pow, eval_pow,
    ← coeff_zero_eq_eval_zero r, r0]; simp

theorem pow_coeff_one (r : ℤ[X]) (i : ℕ) : (r ^ i).coeff 1 = i * r.coeff 0 ^ (i - 1) * r.coeff 1 := by
  induction i with
  | zero => simp [coeff_one]
  | succ i ih =>
    rw [pow_succ, mul_coeff_one, ih, show (r ^ i).coeff 0 = r.coeff 0 ^ i by
      rw [coeff_zero_eq_eval_zero, eval_pow, ← coeff_zero_eq_eval_zero]]
    rcases i with _ | i
    · simp
    · simp only [Nat.add_sub_cancel]; push_cast; ring

theorem kap_next (b f i : ℕ) : kap b f i (i + 1) = f * (b : ℤ) ^ i + i * (b : ℤ) ^ (i - 1) * b.choose 2 := by
  obtain ⟨r, hr, r0, r1⟩ := coeff_low b i
  rw [kap, hr, show ((1 + X : ℤ[X]) ^ f * (X ^ i * r ^ i)) = X ^ i * ((1 + X) ^ f * r ^ i) by ring,
    coeff_X_pow_mul', if_pos (by omega), Nat.add_sub_cancel_left, mul_coeff_one, pow_coeff_one, r0, r1]
  have e0 : ((1 + X : ℤ[X]) ^ f).coeff 0 = 1 := by rw [coeff_one_add_X_pow]; simp
  have e1 : ((1 + X : ℤ[X]) ^ f).coeff 1 = f := by rw [coeff_one_add_X_pow]; simp
  have e2 : (r ^ i).coeff 0 = (b : ℤ) ^ i := by rw [coeff_zero_eq_eval_zero, eval_pow, ← coeff_zero_eq_eval_zero, r0]
  rw [e0, e1, e2]; ring

/-- **Lemma 2.2(a).** -/
theorem leading (b f j : ℕ) (hj : 1 ≤ j) : cc b f 0 j j = (b : ℤ) ^ j ∧ cc b f 1 j j = b.choose 2 * (b : ℤ) ^ (j - 1) := by
  refine ⟨by rw [cc, if_pos rfl, kap_diag], ?_⟩
  obtain ⟨j, rfl⟩ : ∃ i, j = i + 1 := ⟨j - 1, by omega⟩
  rw [cc, if_neg one_ne_zero, if_neg (by omega), kap_next, Nat.add_sub_cancel, kap_next]
  rcases j with _ | j
  · simp; ring
  · simp only [Nat.add_sub_cancel]; push_cast; ring

/-- For `j = 0` the coefficient is `C(f,s)`. -/
theorem zero_order (b f s : ℕ) (hs : s ≤ 1) : cc b f s 0 0 = f.choose s := by
  rcases Nat.le_one_iff_eq_zero_or_eq_one.1 hs with rfl | rfl <;> simp [cc, kap_zero_left]

/-- The coefficient of `X^j` is divisible by `l^⌈(w-j)/q⌉`. -/
def Ob (l : ℤ) (q w : ℕ) (P : ℤ[X]) : Prop := ∀ j, l ^ ((w - j + q - 1) / q) ∣ P.coeff j

theorem Ob.mul {l : ℤ} {q w w' : ℕ} (hq : 1 ≤ q) {P P' : ℤ[X]} (h : Ob l q w P) (h' : Ob l q w' P') : Ob l q (w + w') (P * P') := by
  intro j
  rw [coeff_mul]
  refine Finset.dvd_sum fun x hx => ?_
  have hx := HasAntidiagonal.mem_antidiagonal.1 hx
  refine (pow_dvd_pow l ?_).trans ((pow_add l _ _).symm ▸ mul_dvd_mul (h x.1) (h' x.2))
  have e : (w + w' - j + q - 1) / q ≤ ((w - x.1) + (w' - x.2) + q - 1) / q := Nat.div_le_div_right (by omega)
  refine e.trans ?_
  generalize w - x.1 = u
  generalize w' - x.2 = v
  have h1 := Nat.div_add_mod (u + q - 1) q
  have h2 := Nat.div_add_mod (v + q - 1) q
  have h3 := Nat.mod_lt (u + q - 1) (show 0 < q by omega)
  have h4 := Nat.mod_lt (v + q - 1) (show 0 < q by omega)
  rw [← Nat.lt_succ_iff, Nat.div_lt_iff_lt_mul (by omega)]
  have : ((u + q - 1) / q + (v + q - 1) / q).succ * q = q * ((u + q - 1) / q) + q * ((v + q - 1) / q) + q := by
    rw [Nat.succ_mul, Nat.add_mul]; ring
  rw [this]; omega

theorem Ob.pow {l : ℤ} {q w : ℕ} (hq : 1 ≤ q) {P : ℤ[X]} (h : Ob l q w P) (i : ℕ) : Ob l q (w * i) (P ^ i) := by
  induction i with
  | zero => intro j; simp [Nat.div_eq_of_lt (show q - 1 < q by omega)]
  | succ i ih => rw [pow_succ, Nat.mul_succ]; exact ih.mul hq h


theorem dvd_choose {l t j : ℕ} (hl : l.Prime) (hb : l ^ t ∣ b) (h0 : 0 < j) (h : j < l ^ t) : l ∣ b.choose j := by
  by_contra hn
  have co : (l ^ t).Coprime (b.choose j) := ((hl.coprime_iff_not_dvd).2 hn).pow_left t
  obtain ⟨j, rfl⟩ : ∃ i, j = i + 1 := ⟨j - 1, by omega⟩
  rcases Nat.eq_zero_or_pos b with rfl | hb0
  · exact hn (by simp)
  obtain ⟨b, rfl⟩ : ∃ i, b = i + 1 := ⟨b - 1, by omega⟩
  have e := Nat.add_one_mul_choose_eq b j
  have : l ^ t ∣ (j + 1) := co.dvd_of_dvd_mul_left (by rw [← e]; exact hb.mul_right _)
  exact absurd (Nat.le_of_dvd (by omega) this) (by omega)

theorem ob_Qp {l t : ℕ} (hl : l.Prime) (ht : 1 ≤ t) (hb : l ^ t ∣ b) : Ob l (l ^ t - 1) (l ^ t) (Qp b) := by
  have h2 : 2 ≤ l ^ t := hl.two_le.trans (Nat.le_self_pow (by omega) l)
  intro j
  rcases Nat.eq_zero_or_pos j with rfl | hj
  · rw [coeff_Qp]; simp
  rcases Nat.lt_or_ge j (l ^ t) with h | h
  · have e : (l ^ t - j + (l ^ t - 1) - 1) / (l ^ t - 1) = 1 := by
      generalize l ^ t = r at *
      exact Nat.div_eq_of_lt_le (by omega) (by omega)
    rw [e, pow_one, coeff_Qp, if_neg (by omega)]
    exact_mod_cast dvd_choose hl hb hj h
  · rw [Nat.div_eq_of_lt (by omega)]; simp

theorem ob_kap {l t : ℕ} (hl : l.Prime) (ht : 1 ≤ t) (hb : l ^ t ∣ b) (f i J : ℕ) :
    (l : ℤ) ^ ((l ^ t * i - J + (l ^ t - 1) - 1) / (l ^ t - 1)) ∣ kap b f i J := by
  have h2 : 2 ≤ l ^ t := hl.two_le.trans (Nat.le_self_pow (by omega) l)
  have h0 : Ob l (l ^ t - 1) 0 ((1 + X : ℤ[X]) ^ f) := by
    intro j; rw [Nat.zero_sub, Nat.div_eq_of_lt (by omega)]; simp
  have := h0.mul (by omega) ((ob_Qp hl ht hb).pow (by omega) i) J
  rwa [zero_add] at this

/-- **Lemma 2.2(b).**  If `r = ℓ^t ∣ b`, `t ≥ 1`, then for `i ≥ 1` the coefficient `c_i` is `0` modulo `ℓ^k` unless
`r i ≤ j + s + (r-1)(k-1)`. -/
theorem vanish {l t k : ℕ} (hl : l.Prime) (ht : 1 ≤ t) (hb : l ^ t ∣ b) (hk : 1 ≤ k) {f s i j : ℕ} (hs : s ≤ 1) (hi : 1 ≤ i)
    (h : j + s + (l ^ t - 1) * (k - 1) < l ^ t * i) : (cc b f s i j : ZMod (l ^ k)) = 0 := by
  have h2 : 2 ≤ l ^ t := hl.two_le.trans (Nat.le_self_pow (by omega) l)
  have up : ∀ q u n : ℕ, 1 ≤ q → q * n < u → n + 1 ≤ (u + q - 1) / q := by
    intro q u n hq hu
    rw [Nat.le_div_iff_mul_le (by omega)]
    have : (n + 1) * q = q * n + q := by ring
    omega
  rw [ZMod.intCast_zmod_eq_zero_iff_dvd]
  push_cast
  obtain ⟨k, rfl⟩ : ∃ i, k = i + 1 := ⟨k - 1, by omega⟩
  rw [Nat.add_sub_cancel] at h
  have main : ∀ J, J + (l ^ t - 1) * k < l ^ t * i → (l : ℤ) ^ (k + 1) ∣ kap b f i J := fun J hJ =>
    (pow_dvd_pow _ (up _ _ _ (by omega) (by omega))).trans (ob_kap hl ht hb f i J)
  rcases Nat.le_one_iff_eq_zero_or_eq_one.1 hs with rfl | rfl
  · rw [cc, if_pos rfl]; exact main j (by omega)
  · rw [cc, if_neg one_ne_zero, if_neg (by omega)]
    refine dvd_sub (main (j + 1) (by omega)) ?_
    obtain ⟨i, rfl⟩ : ∃ x, i = x + 1 := ⟨i - 1, by omega⟩
    rw [Nat.add_sub_cancel, pow_succ']
    have lb : (l : ℤ) ∣ b := by exact_mod_cast (dvd_pow_self l (by omega)).trans hb
    refine mul_dvd_mul lb ?_
    rcases k with _ | k
    · simp
    refine (pow_dvd_pow _ (up _ _ _ (by omega) ?_)).trans (ob_kap hl ht hb f i j)
    have e1 : l ^ t * (i + 1) = l ^ t * i + l ^ t := by ring
    have e2 : (l ^ t - 1) * (k + 1) = (l ^ t - 1) * k + (l ^ t - 1) := by ring
    omega

/-! ### Lemma 2.3 -/

/-- Two cells have the same sums of order at most `N`. -/
def Same (N : ℕ) (v w : St A) : Prop := ∀ a ≤ N, ∀ c ≤ N, v.p a c = w.p a c ∧ v.r a c = w.r a c

theorem Same.iff_low {N : ℕ} {v w : St A} : Same N v w ↔ St.Low N (St.lin (-1) w v) := by
  simp only [Same, St.Low, St.lin]
  refine forall₄_congr fun a _ c _ => and_congr ?_ ?_ <;>
    exact ⟨fun h => by rw [h]; ring, fun h => by linear_combination h⟩

theorem small {l k : ℕ} (hb : l ∣ b) {N J : ℕ} (h : ∀ i j, N < i → j ≤ J → k + 2 + j ≤ 2 * i) :
    (∀ e i j, N < i → j ≤ J → (kap b e i j : ZMod (l ^ k)) = 0) ∧ ∀ e i j, N < i → j ≤ J → (jap b e i j : ZMod (l ^ k)) = 0 := by
  have z : ∀ e i j, k + j ≤ 2 * i → (kap b e i j : ZMod (l ^ k)) = 0 := by
    intro e i j hij
    rw [ZMod.intCast_zmod_eq_zero_iff_dvd]; push_cast
    exact (pow_dvd_pow _ (by omega)).trans (pow_dvd_kap hb e i j)
  refine ⟨fun e i j hi hj => z e i j (by have := h i j hi hj; omega), fun e i j hi hj => ?_⟩
  have := h i j hi hj
  rw [jap]; push_cast
  rw [z e i (j + 1) (by omega)]
  split_ifs
  · simp
  · rw [z e (i - 1) j (by omega), sub_zero]

/-- **Lemma 2.3, first part.**  Modulo `ℓ^k`, `ℓ ∣ b`, the sums of order at most `k+1` at a cell determine the same sums at
its children.  The law `St.child` is linear (`St.child_lin`). -/
theorem finite {l k : ℕ} (hb : l ∣ b) {v w : St (ZMod (l ^ k))} (h : Same (k + 1) v w) (e f : ℕ) :
    Same (k + 1) (v.child b e f) (w.child b e f) := by
  rw [Same.iff_low] at h ⊢
  rw [← St.child_lin]
  obtain ⟨h1, h2⟩ := small (k := k) hb (N := k + 1) (J := k + 1) (by omega)
  exact h.child' h1 h2 e f

/-- **Lemma 2.3, second part.**  A sum of order `J > k+1` at a child depends only on the sums of order below `J` at the cell. -/
theorem finite_up {l k J : ℕ} (hb : l ∣ b) (hJ : k + 1 < J) {v w : St (ZMod (l ^ k))} (h : Same (J - 1) v w) (e f : ℕ) :
    Same J (v.child b e f) (w.child b e f) := by
  rw [Same.iff_low] at h ⊢
  rw [← St.child_lin]
  obtain ⟨h1, h2⟩ := small (k := k) hb (N := J - 1) (J := J) (by omega)
  exact h.child' h1 h2 e f

/-- The same on a picture. -/
theorem finite_page {l k : ℕ} (hb : l ∣ b) (s s' : Pic (ZMod (l ^ k))) {p q p' q' : ℕ} (h : Same (k + 1) (st s p q) (st s' p' q'))
    {e f : ℕ} (he : e < b) (hf : f < b) :
    Same (k + 1) (st (step b s) (b * p + e) (b * q + f)) (st (step b s') (b * p' + e) (b * q' + f)) := by
  rw [st_step he hf, st_step he hf]; exact finite hb h e f
end Exact
