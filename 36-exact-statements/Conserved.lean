import TwoLevels
open Finset
/-! # Theorem 8.5: the conserved parity `Φ_K`.  `T = K - 1` throughout. -/
set_option linter.all false
set_option linter.deprecated false
namespace Phi
open Conant hiding X
open Conant.Exc (tri_mono tri_succ dvd_kap dvd_jap Ready)
variable {b : ℕ}

abbrev tri (a : ℕ) : ℕ := a.choose 2
/-- weight of `X^a Y^c P` -/
abbrev wp (a c : ℕ) : ℕ := tri a + tri c
/-- weight of `X^a Y^c R` -/
abbrev wr (a c : ℕ) : ℕ := tri (a + 1) + tri c

theorem tri_lt {a c : ℕ} (h : a < c) (h1 : 1 ≤ a) : tri a < tri c := by
  have := tri_mono (show a + 1 ≤ c by omega); have := tri_succ a; simp only [tri] at *; omega
theorem tri_ge (n : ℕ) : n ≤ tri n + 1 := by
  induction n with
  | zero => simp
  | succ n ih => have := tri_succ n; rcases n with _ | n <;> simp only [tri] at * <;> omega
theorem tri0 : tri 0 = 0 := rfl
theorem tri1 : tri 1 = 0 := rfl
theorem tri2 : tri 2 = 1 := rfl

/-! ### The scaled coefficients in one direction, modulo two -/

def kk (e a l : ℕ) : ZMod 2 := if l = 0 then (if a = 0 then 1 else if a = 1 then (e : ZMod 2) else 0) else 0
def kr (e a l : ℕ) : ZMod 2 := if l = a then 1 else if l + 1 = a then (if a = 1 then (e : ZMod 2) else if a = 2 then 1 else 0) else 0
def jj (e a l : ℕ) : ZMod 2 := if l = a + 1 then 1 else if l = a then (if a = 0 then (e : ZMod 2) else if a = 1 then 1 + e else if a = 2 then 1 else 0)
  else if a = 1 ∧ l = 0 then ((e.choose 2 : ℕ) : ZMod 2) else 0

theorem even_of {x : ℤ} (h : 2 ∣ x) : (x : ZMod 2) = 0 := (ZMod.intCast_zmod_eq_zero_iff_dvd x 2).2 (by exact_mod_cast h)

theorem even_pow {n : ℕ} (x : ℤ) (h : 1 ≤ n) : ((2 ^ n * x : ℤ) : ZMod 2) = 0 :=
  even_of ((dvd_pow_self 2 (by omega)).mul_right x)

theorem down {m n : ℕ} (x : ℤ) (h : m ≤ n) : (2 : ℤ) ^ n * x = 2 ^ m * (2 ^ (n - m) * x) := by
  rw [← mul_assoc, ← pow_add, Nat.add_sub_cancel' h]

theorem kap_d (b e i : ℕ) : kap b e i i = (b : ℤ) ^ i := by
  have hX : (Polynomial.X : Polynomial ℤ) ∣ Qp b := by rw [Polynomial.X_dvd_iff, coeff_Qp]; simp
  obtain ⟨r, hr⟩ := hX
  have r0 : r.coeff 0 = b := by
    have := congrArg (fun p => p.coeff 1) hr
    simp only [Polynomial.coeff_X_mul, coeff_Qp] at this; simpa using this.symm
  rw [kap, hr, mul_pow, show ((1 + Polynomial.X : Polynomial ℤ) ^ e * (Polynomial.X ^ i * r ^ i)) = Polynomial.X ^ i * ((1 + Polynomial.X) ^ e * r ^ i) by ring,
    Polynomial.coeff_X_pow_mul', if_pos le_rfl, Nat.sub_self, Polynomial.mul_coeff_zero, Polynomial.coeff_zero_eq_eval_zero, Polynomial.coeff_zero_eq_eval_zero]
  rw [Polynomial.eval_pow, Polynomial.eval_pow, ← Polynomial.coeff_zero_eq_eval_zero r, r0]; simp

section one
variable (hb : b % 4 = 2)
include hb

theorem halves : ∃ h : ℤ, (b : ℤ) = 2 * h ∧ (h : ZMod 2) = 1 ∧ ((b.choose 2 : ℕ) : ZMod 2) = 1 := by
  obtain ⟨c, rfl⟩ : ∃ c, b = 2 * c := ⟨b / 2, by omega⟩
  refine ⟨c, by push_cast; ring, ?_, (binom_mod_two hb).2.1⟩
  have : Odd c := Nat.odd_iff.2 (by omega)
  simpa using (ZMod.natCast_eq_one_iff_odd).2 this

theorem ex_kk (e a l : ℕ) : ∃ x : ℤ, 2 ^ tri a * kap b e l a = 2 ^ tri l * x ∧ (x : ZMod 2) = kk e a l := by
  have h2 : 2 ∣ b := by omega
  rcases Nat.lt_or_ge a l with h | h
  · exact ⟨0, by rw [kap_eq_zero b e h]; ring, by simp [kk, show l ≠ 0 by omega]⟩
  refine ⟨2 ^ (tri a - tri l) * kap b e l a, down _ (tri_mono h), ?_⟩
  rcases Nat.eq_or_lt_of_le h with rfl | h'
  · rcases Nat.eq_zero_or_pos l with rfl | h0
    · simp [kk, show kap b e 0 0 = 1 from k00 b e]
    · rw [kk, if_neg (by omega), Nat.sub_self, pow_zero, one_mul]
      refine even_of ((dvd_pow_self 2 (by omega)).trans (dvd_kap h2 e l l))
  · rcases Nat.lt_or_ge a 2 with h3 | h3
    · obtain rfl : a = 1 := by omega
      obtain rfl : l = 0 := by omega
      simp [kk, show kap b e 0 1 = e from k01 b e]
    · rw [even_pow _ (by rcases Nat.eq_zero_or_pos l with rfl | h0
                         · have := tri_mono h3; simp only [tri0, tri2, tri] at *; omega
                         · have := tri_lt h' h0; omega)]
      simp only [kk]; split_ifs <;> first | rfl | omega

theorem ex_kr (e a l : ℕ) : ∃ x : ℤ, 2 ^ tri a * kap b e l a = 2 ^ tri (l + 1) * x ∧ (x : ZMod 2) = kr e a l := by
  have h2 : 2 ∣ b := by omega
  obtain ⟨h, e1, e2, e3⟩ := halves hb
  rcases Nat.lt_trichotomy a l with h3 | rfl | h3
  · exact ⟨0, by rw [kap_eq_zero b e h3]; ring, by simp [kr, show l ≠ a by omega, show l + 1 ≠ a by omega]⟩
  · refine ⟨h ^ a, ?_, by simp [kr, e2]⟩
    rw [kap_d, e1, show tri (a + 1) = tri a + a from tri_succ a, pow_add]; ring
  · refine ⟨2 ^ (tri a - tri (l + 1)) * kap b e l a, down _ (tri_mono h3), ?_⟩
    rcases Nat.eq_or_lt_of_le (show l + 1 ≤ a from h3) with rfl | h4
    · rw [Nat.sub_self, pow_zero, one_mul, kr, if_neg (by omega), if_pos rfl]
      rcases l with _ | _ | l
      · simp [show kap b e 0 1 = e from k01 b e]
      · rw [show kap b e (0 + 1) (0 + 1 + 1) = b.choose 2 + b * e from k12 b e]; push_cast
        rw [e3, show ((b : ℕ) : ZMod 2) = 0 from (ZMod.natCast_eq_zero_iff _ _).2 h2]; simp
      · rw [if_neg (by omega), if_neg (by omega)]
        exact even_of ((dvd_pow_self 2 (by omega)).trans (dvd_kap h2 e _ _))
    · rw [even_pow _ (by have := tri_lt h4 (by omega); omega), kr, if_neg (by omega), if_neg (by omega)]

theorem ex_jj (e a l : ℕ) : ∃ x : ℤ, 2 ^ tri a * jap b e l a = 2 ^ tri l * x ∧ (x : ZMod 2) = jj e a l := by
  have h2 : 2 ∣ b := by omega
  have b0 : ((b : ℕ) : ZMod 2) = 0 := (ZMod.natCast_eq_zero_iff _ _).2 h2
  obtain ⟨h, e1, e2, e3⟩ := halves hb
  rcases Nat.lt_trichotomy (a + 1) l with h3 | rfl | h3
  · refine ⟨0, ?_, by simp [jj, show l ≠ a + 1 by omega, show l ≠ a by omega, show l ≠ 0 by omega]⟩
    rw [jap, if_neg (by omega), kap_eq_zero b e h3, kap_eq_zero b e (by omega)]; ring
  · refine ⟨h ^ a * (b - 1), ?_, ?_⟩
    · rw [jap, if_neg (by omega), Nat.add_sub_cancel, kap_d, kap_d, show tri (a + 1) = tri a + a from tri_succ a, pow_add, pow_succ, e1]; ring
    · push_cast; rw [e2, b0]; simp [jj]
  · have h3 : l ≤ a := by omega
    refine ⟨2 ^ (tri a - tri l) * jap b e l a, down _ (tri_mono h3), ?_⟩
    rcases Nat.eq_or_lt_of_le h3 with rfl | h4
    · rw [Nat.sub_self, pow_zero, one_mul, jj, if_neg (by omega), if_pos rfl]
      rcases l with _ | _ | _ | l
      · simp [j00]
      · rw [show jap b e (0 + 1) (0 + 1) = b.choose 2 + b * e - e from j11 b e]; push_cast
        rw [e3, b0]; simp
        generalize (e : ZMod 2) = z; revert z; decide
      · rw [show jap b e (0 + 1 + 1) (0 + 1 + 1) = 2 * b * b.choose 2 + b ^ 2 * e - (b.choose 2 + b * e) from j22 b e]; push_cast
        rw [e3, b0]; simp
      · rw [if_neg (by omega), if_neg (by omega), if_neg (by omega)]
        exact even_of ((dvd_pow_self 2 (by omega)).trans (dvd_jap h2 e _ _))
    · rcases Nat.lt_or_ge a 2 with h5 | h5
      · obtain rfl : a = 1 := by omega
        obtain rfl : l = 0 := by omega
        simp [jj, j01]
      · rw [even_pow _ (by rcases Nat.eq_zero_or_pos l with rfl | h0
                           · have := tri_mono h5; simp only [tri0, tri2, tri] at *; omega
                           · have := tri_lt h4 h0; omega)]
        rw [jj, if_neg (by omega), if_neg (by omega), if_neg (by omega)]
end one

/-! ### Scaled states -/

/-- `x` holds the sums of `v` divided by `2^(T - weight)`. -/
def Sc (T : ℕ) (v x : St ℤ) : Prop := ∀ a c, 2 ^ wp a c * v.p a c = 2 ^ T * x.p a c ∧ 2 ^ wr a c * v.r a c = 2 ^ T * x.r a c

theorem ex_sc {T w : ℕ} {n : ℤ} (h : (2 : ℤ) ^ (T - w) ∣ n) : ∃ m, 2 ^ w * n = 2 ^ T * m := by
  rcases Nat.le_total w T with h1 | h1
  · obtain ⟨m, rfl⟩ := h
    exact ⟨m, by rw [← mul_assoc, ← pow_add, Nat.add_sub_cancel' h1]⟩
  · exact ⟨2 ^ (w - T) * n, down n h1⟩

theorem ready_iff {T : ℕ} {v : St ℤ} : Ready T v ↔ ∃ x, Sc T v x := by
  constructor
  · intro h
    choose f hf using fun a c => ex_sc (h a c).1
    choose g hg using fun a c => ex_sc (h a c).2
    exact ⟨⟨f, g⟩, fun a c => ⟨hf a c, hg a c⟩⟩
  · rintro ⟨x, h⟩ a c
    have key : ∀ (w : ℕ) (n m : ℤ), 2 ^ w * n = 2 ^ T * m → (2 : ℤ) ^ (T - w) ∣ n := by
      intro w n m e
      rcases Nat.le_total w T with h1 | h1
      · refine ⟨m, ?_⟩
        rw [down m h1] at e
        exact mul_left_cancel₀ (by positivity) e
      · rw [Nat.sub_eq_zero_of_le h1]; simp
    exact ⟨key _ _ _ (h a c).1, key _ _ _ (h a c).2⟩

theorem Sc.small {T : ℕ} {v x : St ℤ} (h : Sc T v x) {a c : ℕ} : (wp a c ≤ T → v.p a c = 2 ^ (T - wp a c) * x.p a c) ∧
    (wr a c ≤ T → v.r a c = 2 ^ (T - wr a c) * x.r a c) := by
  constructor <;> intro hw
  · have e := (h a c).1; rw [down (x.p a c) hw] at e; exact mul_left_cancel₀ (by positivity) e
  · have e := (h a c).2; rw [down (x.r a c) hw] at e; exact mul_left_cancel₀ (by positivity) e

theorem Sc.large {T : ℕ} {v x : St ℤ} (h : Sc T v x) {a c : ℕ} : (T < wp a c → (x.p a c : ZMod 2) = 0) ∧ (T < wr a c → (x.r a c : ZMod 2) = 0) := by
  constructor <;> intro hw
  · have e := (h a c).1; rw [down (v.p a c) hw.le] at e
    rw [← mul_left_cancel₀ (by positivity) e]; exact even_pow _ (by omega)
  · have e := (h a c).2; rw [down (v.r a c) hw.le] at e
    rw [← mul_left_cancel₀ (by positivity) e]; exact even_pow _ (by omega)

/-- Reduction modulo two. -/
abbrev two (x : St ℤ) : St (ZMod 2) := x.map (Int.castRingHom (ZMod 2))

def pt (e : ℕ) (x : St (ZMod 2)) (a i : ℕ) : ZMod 2 := ∑ l ∈ range (a + 2), (kr e a l * x.r l i + jj e a l * x.p l i)
/-- The action of the digits `(e,f)` on the parities. -/
def pch (e f : ℕ) (x : St (ZMod 2)) : St (ZMod 2) where
  p a c := ∑ i ∈ range (c + 2), (kk f c i * ∑ l ∈ range (a + 2), kk e a l * x.p l i + jj f c i * pt e x a i)
  r a c := if a = 0 then ∑ i ∈ range (c + 2), kk f c i * pt e x 0 i else 0

theorem sc_child (hb : b % 4 = 2) {T : ℕ} {v x : St ℤ} (h : Sc T v x) (e f : ℕ) : ∃ x', Sc T (v.child b e f) x' ∧ two x' = pch e f (two x) := by
  choose K hK hK2 using ex_kk hb
  choose R hR hR2 using ex_kr hb
  choose J hJ hJ2 using ex_jj hb
  let t : ℕ → ℕ → ℤ := fun a i => ∑ l ∈ range (a + 2), (R e a l * x.r l i + J e a l * x.p l i)
  have ht : ∀ a i, 2 ^ (tri a + tri i) * v.t b e a i = 2 ^ T * t a i := by
    intro a i
    rw [St.t, Finset.mul_sum, Finset.mul_sum]
    refine Finset.sum_congr rfl fun l _ => ?_
    have h1 := (h l i).1; have h2 := (h l i).2
    have k1 := hR e a l; have k2 := hJ e a l
    simp only [wp, wr, pow_add, Int.cast_id] at h1 h2 ⊢
    linear_combination (2 ^ tri i * v.r l i) * k1 + R e a l * h2 + (2 ^ tri i * v.p l i) * k2 + J e a l * h1
  refine ⟨⟨fun a c => ∑ i ∈ range (c + 2), (K f c i * ∑ l ∈ range (a + 2), K e a l * x.p l i + J f c i * t a i),
    fun a c => 2 ^ a * ∑ i ∈ range (c + 2), K f c i * t a i⟩, ?_, ?_⟩
  · intro a c
    constructor
    · simp only [St.child]
      rw [Finset.mul_sum, Finset.mul_sum]
      refine Finset.sum_congr rfl fun i _ => ?_
      have u : 2 ^ (tri a + tri i) * (∑ l ∈ range (a + 2), ((kap b e l a : ℤ) : ℤ) * v.p l i) = 2 ^ T * ∑ l ∈ range (a + 2), K e a l * x.p l i := by
        rw [Finset.mul_sum, Finset.mul_sum]
        refine Finset.sum_congr rfl fun l _ => ?_
        have h1 := (h l i).1; have k1 := hK e a l
        simp only [wp, pow_add, Int.cast_id] at h1 ⊢
        linear_combination (2 ^ tri i * v.p l i) * k1 + K e a l * h1
      have k1 := hK f c i; have k2 := hJ f c i; have h3 := ht a i
      simp only [wp, pow_add, Int.cast_id] at u h3 ⊢
      linear_combination (2 ^ tri a * ∑ l ∈ range (a + 2), kap b e l a * v.p l i) * k1 + K f c i * u + (2 ^ tri a * v.t b e a i) * k2 + J f c i * h3
    · simp only [St.child]
      rw [Finset.mul_sum, Finset.mul_sum, Finset.mul_sum]
      refine Finset.sum_congr rfl fun i _ => ?_
      have k1 := hK f c i; have h3 := ht a i
      simp only [wr, show tri (a + 1) = tri a + a from tri_succ a, pow_add, Int.cast_id] at h3 ⊢
      linear_combination (2 ^ tri a * 2 ^ a * v.t b e a i) * k1 + 2 ^ a * K f c i * h3
  · have tt : ∀ a i, ((t a i : ℤ) : ZMod 2) = pt e (two x) a i := by
      intro a i
      simp only [t, pt, Int.cast_sum, Int.cast_add, Int.cast_mul, hR2, hJ2]; rfl
    ext a c
    · change ((∑ i ∈ range (c + 2), _ : ℤ) : ZMod 2) = _
      simp only [pch, Int.cast_sum, Int.cast_add, Int.cast_mul, hK2, hJ2, tt]; rfl
    · change ((2 ^ a * ∑ i ∈ range (c + 2), _ : ℤ) : ZMod 2) = _
      rcases a with _ | a
      · simp only [pch, pow_zero, one_mul, if_true, Int.cast_sum, Int.cast_mul, hK2, tt]
      · rw [even_pow _ (by omega)]; simp [pch]

/-! ### The sum `Φ` -/

/-- `X^a Y^c P + X^(a-1) Y^c R` -/
def S2 (x : St (ZMod 2)) (a c : ℕ) : ZMod 2 := x.p a c + x.r (a - 1) c

theorem kk0 (e : ℕ) {a : ℕ} (h : 2 ≤ a) (l : ℕ) : kk e a l = 0 := by simp only [kk]; split_ifs <;> first | rfl | omega

theorem pt_eq (e : ℕ) (x : St (ZMod 2)) {a : ℕ} (h : 2 ≤ a) (i : ℕ) : pt e x a i = if a = 2 then S2 x 2 i + S2 x 3 i else S2 x (a + 1) i := by
  rw [pt]
  rcases Nat.eq_or_lt_of_le h with rfl | h
  · simp [Finset.sum_range_succ, kr, jj, S2]; ring
  · rw [if_neg (by omega), Finset.sum_range_succ, Finset.sum_range_succ, Finset.sum_eq_zero]
    · simp only [S2, Nat.add_sub_cancel, kr, jj]
      simp [show a ≠ 0 by omega, show a ≠ 1 by omega, show a ≠ 2 by omega, show a + 1 + 1 ≠ a by omega]; ring
    · intro l hl
      have := Finset.mem_range.1 hl
      have e1 : kr e a l = 0 := by simp only [kr]; split_ifs <;> first | rfl | omega
      have e2 : jj e a l = 0 := by simp only [jj]; split_ifs <;> first | rfl | omega
      rw [e1, e2]; ring

theorem S2_child (e f : ℕ) (x : St (ZMod 2)) {a c : ℕ} (ha : 2 ≤ a) (hc : 2 ≤ c) : S2 (pch e f x) a c
    = if c = 2 then pt e x a 2 + pt e x a 3 else pt e x a (c + 1) := by
  have h1 : (pch e f x).r (a - 1) c = 0 := by simp [pch, show a - 1 ≠ 0 by omega]
  rw [S2, h1, add_zero]
  simp only [pch, kk0 f hc, zero_mul, zero_add]
  rcases Nat.eq_or_lt_of_le hc with rfl | h
  · simp [Finset.sum_range_succ, jj]
  · rw [if_neg (by omega), Finset.sum_range_succ, Finset.sum_eq_zero]
    · simp [jj]
    · intro i hi
      have := Finset.mem_range.1 hi
      have e2 : jj f c i = 0 := by simp only [jj]; split_ifs <;> first | rfl | omega
      rw [e2, zero_mul]

/-- `Φ` with all sums of indices below `N`. -/
def Ph (N : ℕ) (x : St (ZMod 2)) : ZMod 2 := ∑ a ∈ Ico 2 N, ∑ c ∈ Ico 2 N, S2 x a c

theorem shift (g : ℕ → ZMod 2) : ∀ N, 3 ≤ N → ∑ a ∈ Ico 2 N, (if a = 2 then g 2 + g 3 else g (a + 1)) = ∑ a ∈ Ico 2 (N + 1), g a := by
  intro N h
  induction N, h using Nat.le_induction with
  | base => simp [Finset.sum_Ico_succ_top]
  | succ n h ih => rw [Finset.sum_Ico_succ_top (by omega), ih, if_neg (by omega), ← Finset.sum_Ico_succ_top (by omega)]

theorem Ph_child (e f : ℕ) (x : St (ZMod 2)) {N : ℕ} (hN : 3 ≤ N) : Ph N (pch e f x) = Ph (N + 1) x := by
  have h1 : Ph N (pch e f x) = ∑ a ∈ Ico 2 N, ∑ c ∈ Ico 2 (N + 1), pt e x a c := by
    refine Finset.sum_congr rfl fun a ha => ?_
    rw [← shift _ N hN]
    exact Finset.sum_congr rfl fun c hc => S2_child e f x (Finset.mem_Ico.1 ha).1 (Finset.mem_Ico.1 hc).1
  rw [h1, Ph, Finset.sum_comm, Finset.sum_comm (s := Ico 2 (N + 1)) (t := Ico 2 (N + 1))]
  refine Finset.sum_congr rfl fun c _ => ?_
  rw [← shift _ N hN]
  exact Finset.sum_congr rfl fun a ha => pt_eq e x (Finset.mem_Ico.1 ha).1 c

theorem Ph_more {T : ℕ} {v x : St ℤ} (h : Sc T v x) {N : ℕ} (hN : T + 2 ≤ N) : Ph N (two x) = Ph (T + 2) (two x) := by
  induction N, hN using Nat.le_induction with
  | base => rfl
  | succ n hn ih =>
    have z : ∀ a c, 2 ≤ a → (n ≤ a ∨ n ≤ c) → S2 (two x) a c = 0 := by
      intro a c ha hac
      have e1 := tri_ge a; have e2 := tri_ge c
      have h1 := (h.large (a := a) (c := c)).1 (by rw [wp]; omega)
      have h2 := (h.large (a := a - 1) (c := c)).2 (by rw [wr, Nat.sub_add_cancel (by omega)]; omega)
      change ((x.p a c : ℤ) : ZMod 2) + ((x.r (a - 1) c : ℤ) : ZMod 2) = 0
      rw [h1, h2, add_zero]
    rw [← ih, Ph, Finset.sum_Ico_succ_top (by omega), Finset.sum_eq_zero (s := Ico 2 (n + 1)) fun c _ => z n c (by omega) (Or.inl le_rfl), add_zero]
    refine Finset.sum_congr rfl fun a ha => ?_
    rw [Finset.sum_Ico_succ_top (by omega), z a n (Finset.mem_Ico.1 ha).1 (Or.inr le_rfl), add_zero]

/-- `g̃`, the parity of `g / 2^(T - weight)`. -/
def tp (T : ℕ) (v : St ℤ) (a c : ℕ) : ZMod 2 := ((v.p a c / 2 ^ (T - wp a c) : ℤ) : ZMod 2)
def tr (T : ℕ) (v : St ℤ) (a c : ℕ) : ZMod 2 := ((v.r a c / 2 ^ (T - wr a c) : ℤ) : ZMod 2)

theorem Sc.tilde {T : ℕ} {v x : St ℤ} (h : Sc T v x) {a c : ℕ} : (wp a c ≤ T → tp T v a c = (two x).p a c) ∧ (wr a c ≤ T → tr T v a c = (two x).r a c) := by
  constructor <;> intro hw
  · rw [tp, h.small.1 hw, Int.mul_ediv_cancel_left _ (by positivity)]; rfl
  · rw [tr, h.small.2 hw, Int.mul_ediv_cancel_left _ (by positivity)]; rfl

/-- **`Φ_K`** as printed, `K = T + 1`. -/
def PhiK (T : ℕ) (v : St ℤ) : ZMod 2 := ∑ a ∈ Ico 2 (T + 2), ∑ c ∈ Ico 2 (T + 2), if wp a c ≤ T then tp T v a c + tr T v (a - 1) c else 0

theorem Sc.phi {T : ℕ} {v x : St ℤ} (h : Sc T v x) : PhiK T v = Ph (T + 2) (two x) := by
  refine Finset.sum_congr rfl fun a ha => Finset.sum_congr rfl fun c _ => ?_
  have ha := (Finset.mem_Ico.1 ha).1
  have e : wr (a - 1) c = wp a c := by rw [wr, wp, Nat.sub_add_cancel (by omega)]
  split_ifs with hw
  · rw [h.tilde.1 hw, h.tilde.2 (by rw [e]; exact hw)]; rfl
  · have h1 := (h.large (a := a) (c := c)).1 (by omega)
    have h2 := (h.large (a := a - 1) (c := c)).2 (by rw [e]; omega)
    change _ = ((x.p a c : ℤ) : ZMod 2) + ((x.r (a - 1) c : ℤ) : ZMod 2)
    rw [h1, h2, add_zero]

/-- **Theorem 8.5(a), first sentence.** -/
theorem conserved (hb : b % 4 = 2) {T : ℕ} (hT : 1 ≤ T) {v : St ℤ} (h : Ready T v) (e f : ℕ) :
    Ready T (v.child b e f) ∧ PhiK T (v.child b e f) = PhiK T v := by
  refine ⟨Exc.Ready.child (by omega) h e f, ?_⟩
  obtain ⟨x, hx⟩ := ready_iff.1 h
  obtain ⟨x', hx', e1⟩ := sc_child hb hx e f
  rw [hx'.phi, hx.phi, e1, Ph_child e f _ (by omega), Ph_more hx (by omega)]

/-! ### No other conserved function -/

theorem sum3 (g : ℕ → ZMod 2) {N : ℕ} (hN : 3 ≤ N) (h : ∀ c, 3 ≤ c → g c = 0) : ∑ c ∈ range N, g c = g 0 + g 1 + g 2 := by
  obtain ⟨n, rfl⟩ : ∃ n, N = 3 + n := ⟨N - 3, by omega⟩
  rw [Finset.sum_range_add, Finset.sum_eq_zero (s := range n) fun i _ => h _ (by omega)]
  simp [Finset.sum_range_succ]

/-- sums over the rows, for one column of the three matrices -/
theorem col_kk (e : ℕ) (g : ℕ → ZMod 2) {N : ℕ} (hN : 3 ≤ N) (i : ℕ) :
    ∑ c ∈ range N, g c * kk e c i = if i = 0 then g 0 + e * g 1 else 0 := by
  rw [sum3 _ hN fun c hc => by rw [kk0 e (by omega), mul_zero]]
  simp only [kk]; split_ifs <;> simp_all; ring

theorem col_kr (e : ℕ) (g : ℕ → ZMod 2) {N : ℕ} (hN : 3 ≤ N) {i : ℕ} (hi : i < N) :
    ∑ c ∈ range N, g c * kr e c i = if i = 0 then g 0 + e * g 1 else if i = 1 then g 1 + g 2 else g i := by
  rcases i with _ | _ | i
  · rw [sum3 _ hN fun c hc => by simp [kr, show (0 : ℕ) ≠ c by omega, show 0 + 1 ≠ c by omega]]
    simp [kr]; ring
  · rw [sum3 _ hN fun c hc => by simp [kr, show 0 + 1 ≠ c by omega, show 0 + 1 + 1 ≠ c by omega]]
    simp [kr]
  · rw [Finset.sum_eq_single (i + 1 + 1)]
    · simp [kr]
    · intro c _ hc
      have : kr e c (i + 1 + 1) = 0 := by simp only [kr]; split_ifs <;> first | rfl | omega
      rw [this, mul_zero]
    · intro h; exact absurd (Finset.mem_range.2 hi) h

theorem col_jj (e : ℕ) (g : ℕ → ZMod 2) {N : ℕ} (hN : 3 ≤ N) {i : ℕ} (hi : i ≤ N) :
    ∑ c ∈ range N, g c * jj e c i = if i = 0 then e * g 0 + (e.choose 2 : ℕ) * g 1 else if i = 1 then g 0 + (1 + e) * g 1
      else if i = 2 then g 1 + g 2 else g (i - 1) := by
  rcases i with _ | _ | _ | i
  · rw [sum3 _ hN fun c hc => by simp [jj, show (0 : ℕ) ≠ c by omega, show c ≠ 1 by omega]]
    simp [jj]; ring
  · rw [sum3 _ hN fun c hc => by simp [jj, show c ≠ 0 by omega, show 1 ≠ c by omega]]
    simp [jj]; ring
  · rw [sum3 _ hN fun c hc => by simp [jj, show 1 ≠ c by omega, show c ≠ 1 by omega, show 2 ≠ c by omega]]
    simp [jj]
  · rw [Finset.sum_eq_single (i + 1 + 1)]
    · simp [jj]
    · intro c _ hc
      have : jj e c (i + 1 + 1 + 1) = 0 := by
        by_cases h3 : i + 1 + 1 + 1 = c
        · subst h3; simp [jj]
        · rw [jj, if_neg (by omega), if_neg h3, if_neg (by omega)]
      rw [this, mul_zero]
    · intro h; exact absurd (Finset.mem_range.2 (show i + 1 + 1 < N by omega)) h

/-- A linear function of the parities, with coefficients `cp`, `cr`. -/
def Fn (N : ℕ) (cp cr : ℕ → ℕ → ZMod 2) (x : St (ZMod 2)) : ZMod 2 :=
  ∑ a ∈ range N, ∑ c ∈ range N, (cp a c * x.p a c + cr a c * x.r a c)

def uP (l i : ℕ) : St (ZMod 2) := ⟨fun a c => if a = l ∧ c = i then 1 else 0, fun _ _ => 0⟩
def uR (l i : ℕ) : St (ZMod 2) := ⟨fun _ _ => 0, fun a c => if a = l ∧ c = i then 1 else 0⟩

theorem Fn_uP {N l i : ℕ} (hl : l < N) (hi : i < N) (cp cr : ℕ → ℕ → ZMod 2) : Fn N cp cr (uP l i) = cp l i := by
  simp only [Fn, uP, mul_zero, add_zero]
  rw [Finset.sum_eq_single l, Finset.sum_eq_single i]
  · simp
  · intro c _ hc; simp [hc]
  · intro h; exact absurd (Finset.mem_range.2 hi) h
  · intro a _ ha; exact Finset.sum_eq_zero fun c _ => by simp [ha]
  · intro h; exact absurd (Finset.mem_range.2 hl) h
theorem Fn_uR {N l i : ℕ} (hl : l < N) (hi : i < N) (cp cr : ℕ → ℕ → ZMod 2) : Fn N cp cr (uR l i) = cr l i := by
  simp only [Fn, uR, mul_zero, zero_add]
  rw [Finset.sum_eq_single l, Finset.sum_eq_single i]
  · simp
  · intro c _ hc; simp [hc]
  · intro h; exact absurd (Finset.mem_range.2 hi) h
  · intro a _ ha; exact Finset.sum_eq_zero fun c _ => by simp [ha]
  · intro h; exact absurd (Finset.mem_range.2 hl) h

theorem kr_out (e a l : ℕ) (h : a + 2 ≤ l) : kr e a l = 0 := by simp only [kr]; split_ifs <;> first | rfl | omega
theorem jj_out (e a l : ℕ) (h : a + 2 ≤ l) : jj e a l = 0 := by simp only [jj]; split_ifs <;> first | rfl | omega
theorem kk_out (e a l : ℕ) (h : a + 2 ≤ l) : kk e a l = 0 := by simp only [kk]; split_ifs <;> first | rfl | omega

theorem pick (m : ℕ) (M g : ℕ → ZMod 2) (l : ℕ) (h : m ≤ l → M l = 0) : ∑ j ∈ range m, M j * (if j = l then g j else 0) = M l * g l := by
  by_cases hl : l < m
  · rw [Finset.sum_eq_single l]
    · simp
    · intro j _ hj; simp [hj]
    · intro h'; exact absurd (Finset.mem_range.2 hl) h'
  · rw [h (by omega), zero_mul]
    refine Finset.sum_eq_zero fun j hj => ?_
    have := Finset.mem_range.1 hj
    simp [show j ≠ l by omega]

theorem pt_uR (e l i a i' : ℕ) : pt e (uR l i) a i' = if i' = i then kr e a l else 0 := by
  by_cases h : i' = i
  · subst h
    have := pick (a + 2) (kr e a) (fun _ => 1) l (fun h => kr_out e a l h)
    simpa [pt, uR] using this
  · simp [pt, uR, h]
theorem pt_uP (e l i a i' : ℕ) : pt e (uP l i) a i' = if i' = i then jj e a l else 0 := by
  by_cases h : i' = i
  · subst h
    have := pick (a + 2) (jj e a) (fun _ => 1) l (fun h => jj_out e a l h)
    simpa [pt, uP] using this
  · simp [pt, uP, h]

theorem ch_uR (e f l i a c : ℕ) : (pch e f (uR l i)).p a c = jj f c i * kr e a l ∧
    (pch e f (uR l i)).r a c = if a = 0 then kk f c i * kr e 0 l else 0 := by
  constructor
  · have := pick (c + 2) (jj f c) (fun _ => kr e a l) i (fun h => jj_out f c i h)
    simp only [pch, pt_uR]
    rw [← this]
    exact Finset.sum_congr rfl fun j _ => by simp [uR]
  · simp only [pch, pt_uR]
    rw [pick (c + 2) (kk f c) (fun _ => kr e 0 l) i (fun h => kk_out f c i h)]
theorem ch_uP (e f l i a c : ℕ) : (pch e f (uP l i)).p a c = kk f c i * kk e a l + jj f c i * jj e a l ∧
    (pch e f (uP l i)).r a c = if a = 0 then kk f c i * jj e 0 l else 0 := by
  constructor
  · have h1 := pick (c + 2) (jj f c) (fun _ => jj e a l) i (fun h => jj_out f c i h)
    have h2 := pick (c + 2) (kk f c) (fun _ => kk e a l) i (fun h => kk_out f c i h)
    simp only [pch, pt_uP]
    rw [← h1, ← h2, ← Finset.sum_add_distrib]
    refine Finset.sum_congr rfl fun j _ => ?_
    congr 1
    by_cases h : j = i
    · subst h
      have := pick (a + 2) (kk e a) (fun _ => 1) l (fun h => kk_out e a l h)
      simp only [mul_one] at this
      rw [if_pos rfl, ← this]
      congr 1
      exact Finset.sum_congr rfl fun m _ => by simp [uP]
    · simp [uP, h]
  · simp only [pch, pt_uP]
    rw [pick (c + 2) (kk f c) (fun _ => jj e 0 l) i (fun h => kk_out f c i h)]

/-- the function applied to row `a` of `T_e` -/
def Aa (N : ℕ) (cp cr : ℕ → ℕ → ZMod 2) (f a i : ℕ) : ZMod 2 :=
  (∑ c ∈ range N, cp a c * jj f c i) + if a = 0 then ∑ c ∈ range N, cr 0 c * kk f c i else 0

theorem only0 {N : ℕ} (hN : 0 < N) (g : ℕ → ZMod 2) : ∑ a ∈ range N, (if a = 0 then g a else 0) = g 0 := by
  rw [Finset.sum_ite_eq' (range N) 0 g, if_pos (Finset.mem_range.2 hN)]

theorem Fn_child_uR {N : ℕ} (hN : 0 < N) (cp cr : ℕ → ℕ → ZMod 2) (e f l i : ℕ) :
    Fn N cp cr (pch e f (uR l i)) = ∑ a ∈ range N, Aa N cp cr f a i * kr e a l := by
  simp only [Fn, (ch_uR e f l i _ _).1, (ch_uR e f l i _ _).2, Aa]
  refine Finset.sum_congr rfl fun a _ => ?_
  rw [Finset.sum_add_distrib, add_mul, Finset.sum_mul]
  congr 1
  · exact Finset.sum_congr rfl fun c _ => by ring
  · by_cases h : a = 0
    · subst h; simp only [if_true]; rw [Finset.sum_mul]; exact Finset.sum_congr rfl fun c _ => by ring
    · simp [h]

theorem Fn_child_uP {N : ℕ} (hN : 0 < N) (cp cr : ℕ → ℕ → ZMod 2) (e f l i : ℕ) :
    Fn N cp cr (pch e f (uP l i)) = ∑ a ∈ range N, ((∑ c ∈ range N, cp a c * kk f c i) * kk e a l + Aa N cp cr f a i * jj e a l) := by
  simp only [Fn, (ch_uP e f l i _ _).1, (ch_uP e f l i _ _).2, Aa]
  refine Finset.sum_congr rfl fun a _ => ?_
  rw [Finset.sum_add_distrib, add_mul, ← add_assoc]
  congr 1
  · rw [Finset.sum_mul, Finset.sum_mul, ← Finset.sum_add_distrib]; exact Finset.sum_congr rfl fun c _ => by ring
  · by_cases h : a = 0
    · subst h; simp only [if_true]; rw [Finset.sum_mul]; exact Finset.sum_congr rfl fun c _ => by ring
    · simp [h]

theorem two0 (x : ZMod 2) : x + x = 0 := by revert x; decide

/-- The linear algebra: a function of the parities of weight at most `T` that the digits `0, 1` conserve is a multiple of `Φ`. -/
theorem only {T : ℕ} (hT : 2 ≤ T) (cp cr : ℕ → ℕ → ZMod 2) (zp : ∀ a c, T < wp a c → cp a c = 0) (zr : ∀ a c, T < wr a c → cr a c = 0)
    (hP : ∀ l i, wp l i ≤ T → ∀ e < 2, ∀ f < 2, Fn (T + 2) cp cr (pch e f (uP l i)) = cp l i)
    (hR : ∀ l i, wr l i ≤ T → ∀ e < 2, ∀ f < 2, Fn (T + 2) cp cr (pch e f (uR l i)) = cr l i) :
    (∀ a c, wp a c ≤ T → cp a c = if 2 ≤ a ∧ 2 ≤ c then cp 2 2 else 0) ∧
    (∀ a c, wr a c ≤ T → cr a c = if 1 ≤ a ∧ 2 ≤ c then cp 2 2 else 0) := by
  set N := T + 2 with hNd
  have hN : 3 ≤ N := by omega
  have ix : ∀ {i}, tri i ≤ T → i < N := by intro i h; have := tri_ge i; omega
  -- `Aa` written out for `f = 0, 1`
  have A : ∀ f : ℕ, f < 2 → ∀ a i, tri i ≤ T → Aa N cp cr f a i = (if i = 0 then f * cp a 0 else if i = 1 then cp a 0 + (1 + f) * cp a 1
      else if i = 2 then cp a 1 + cp a 2 else cp a (i - 1)) + if a = 0 then (if i = 0 then cr 0 0 + f * cr 0 1 else 0) else 0 := by
    intro f hf a i hi
    rw [Aa, col_jj f _ hN (ix hi).le, col_kk f _ hN]
    rw [show f.choose 2 = 0 from Nat.choose_eq_zero_of_lt hf]; simp
  have R : ∀ l i, wr l i ≤ T → ∀ e : ℕ, e < 2 → ∀ f : ℕ, f < 2 → cr l i = if l = 0 then Aa N cp cr f 0 i + e * Aa N cp cr f 1 i
      else if l = 1 then Aa N cp cr f 1 i + Aa N cp cr f 2 i else Aa N cp cr f l i := by
    intro l i h e he f hf
    rw [← hR l i h e he f hf, Fn_child_uR (by omega), col_kr e (fun a => Aa N cp cr f a i) hN]
    have := tri_ge (l + 1); simp only [wr] at h; omega
  have P : ∀ l i, wp l i ≤ T → ∀ e : ℕ, e < 2 → ∀ f : ℕ, f < 2 → cp l i = (if l = 0 then (∑ c ∈ range N, cp 0 c * kk f c i) + e * ∑ c ∈ range N, cp 1 c * kk f c i else 0)
      + if l = 0 then e * Aa N cp cr f 0 i else if l = 1 then Aa N cp cr f 0 i + (1 + e) * Aa N cp cr f 1 i
        else if l = 2 then Aa N cp cr f 1 i + Aa N cp cr f 2 i else Aa N cp cr f (l - 1) i := by
    intro l i h e he f hf
    rw [← hP l i h e he f hf, Fn_child_uP (by omega), Finset.sum_add_distrib, col_kk e (fun a => ∑ c ∈ range N, cp a c * kk f c i) hN,
      col_jj e (fun a => Aa N cp cr f a i) hN]
    · rw [show e.choose 2 = 0 from Nat.choose_eq_zero_of_lt he]; simp
    · simp only [wp] at h; exact (ix (by omega)).le
  have w0 : ∀ i, wr 0 i = tri i := fun i => by simp [wr, tri]
  have w0' : ∀ i, wp 0 i = tri i := fun i => by simp [wp, tri]
  have w1' : ∀ i, wp 1 i = tri i := fun i => by simp [wp, tri]
  have t0 : tri 0 ≤ T := by simp [tri]
  have t1 : tri 1 ≤ T := by simp [tri]
  have t2 : tri 2 ≤ T := by simp [tri]; omega
  -- row 1 of `T_e` gives nothing
  have A1 : ∀ i, tri i ≤ T → ∀ f : ℕ, f < 2 → Aa N cp cr f 1 i = 0 := by
    intro i hi f hf
    have h0 := R 0 i (by rw [w0]; exact hi) 0 (by omega) f hf
    have h1 := R 0 i (by rw [w0]; exact hi) 1 (by omega) f hf
    simp only [if_true] at h0 h1
    push_cast at h0 h1
    linear_combination h0 - h1
  have B : ∀ f a i, (∑ c ∈ range N, cp a c * kk f c i) = if i = 0 then cp a 0 + f * cp a 1 else 0 := fun f a i => col_kk f _ hN i
  have p10 : cp 1 0 = 0 := by have := A1 0 t0 1 (by omega); rw [A 1 (by omega) 1 0 t0] at this; simpa using this
  have p11 : cp 1 1 = 0 := by have := A1 1 t1 0 (by omega); rw [A 0 (by omega) 1 1 t1] at this; simpa [p10] using this
  have cp0 : ∀ i, 1 ≤ i → tri i ≤ T → cp 0 i = 0 := by
    intro i h hi
    have := P 0 i (by rw [w0']; exact hi) 0 (by omega) 0 (by omega)
    rw [B, B] at this; simpa [show i ≠ 0 by omega] using this
  have A0 : ∀ i, 1 ≤ i → tri i ≤ T → ∀ f < 2, Aa N cp cr f 0 i = 0 := by
    intro i h hi f hf
    have := P 0 i (by rw [w0']; exact hi) 1 (by omega) f hf
    rw [B, B, cp0 i h hi] at this; simpa [show i ≠ 0 by omega] using this.symm
  have p00 : cp 0 0 = 0 := by
    have := A0 1 le_rfl t1 0 (by omega); rw [A 0 (by omega) 0 1 t1] at this; simpa [cp0 1 le_rfl t1] using this
  have A00 : ∀ f : ℕ, f < 2 → cr 0 0 + f * cr 0 1 = 0 := by
    intro f hf
    have := P 0 0 (by rw [w0']; exact t0) 1 (by omega) f hf
    rw [B, B, A f hf 0 0 t0] at this; simp [p00, p10, p11, cp0 1 le_rfl t1] at this; exact this.symm
  have cP0 : ∀ i, cp 0 i = 0 := by
    intro i
    by_cases hi : tri i ≤ T
    · rcases Nat.eq_zero_or_pos i with rfl | h
      · exact p00
      · exact cp0 i h hi
    · exact zp 0 i (by rw [w0']; omega)
  have r00 : cr 0 0 = 0 := by simpa using A00 0 (by omega)
  have r01 : cr 0 1 = 0 := by simpa [r00] using A00 1 (by omega)
  have A0' : ∀ i, tri i ≤ T → ∀ f < 2, Aa N cp cr f 0 i = 0 := by
    intro i hi f hf
    rw [A f hf 0 i hi]; simp [cP0, r00, r01]
  have cP1 : ∀ i, cp 1 i = 0 := by
    intro i
    by_cases hi : tri i ≤ T
    · have := P 1 i (by rw [w1']; exact hi) 1 (by omega) 0 (by omega)
      rw [A0' i hi 0 (by omega), A1 i hi 0 (by omega)] at this; simpa using this
    · exact zp 1 i (by rw [w1']; omega)
  have cR0 : ∀ i, cr 0 i = 0 := by
    intro i
    by_cases hi : tri i ≤ T
    · have := R 0 i (by rw [w0]; exact hi) 0 (by omega) 0 (by omega)
      rw [A0' i hi 0 (by omega)] at this; simpa using this
    · exact zr 0 i (by rw [w0]; omega)
  -- from one row to the next
  have next : ∀ l, 2 ≤ l → (∀ i, tri l + tri i ≤ T → cp l i = if 2 ≤ i then cp 2 2 else 0) →
      ∀ i, tri l + tri i ≤ T → ∃ f < 2, Aa N cp cr f l i = if 2 ≤ i then cp 2 2 else 0 := by
    intro l hl h i hi
    have hi' : tri i ≤ T := by omega
    rcases i with _ | _ | _ | i
    · exact ⟨0, by omega, by rw [A 0 (by omega) l 0 hi']; simp [show l ≠ 0 by omega]⟩
    · refine ⟨1, by omega, ?_⟩
      rw [A 1 (by omega) l 1 hi']
      have h0 := h 0 (by simpa [tri] using hi)
      simp [show l ≠ 0 by omega, h0]; left; decide
    · refine ⟨0, by omega, ?_⟩
      rw [A 0 (by omega) l 2 hi']
      have h1 := h 1 (by simp [tri] at hi ⊢; omega)
      have h2 := h 2 hi
      simp [show l ≠ 0 by omega, h1, h2]
    · refine ⟨0, by omega, ?_⟩
      rw [A 0 (by omega) l _ hi']
      have h2 := h (i + 2) (by
        have : tri (i + 2) ≤ tri (i + 1 + 1 + 1) := tri_mono (by omega)
        simp only [tri] at *; omega)
      simp [show l ≠ 0 by omega, h2]
  have row2 : ∀ i, tri 2 + tri i ≤ T → cp 2 i = if 2 ≤ i then cp 2 2 else 0 := by
    intro i
    induction i with
    | zero =>
      intro hi
      have := P 2 0 hi 0 (by omega) 0 (by omega)
      rw [A1 0 t0 0 (by omega), A 0 (by omega) 2 0 t0] at this; simpa using this
    | succ i ih =>
      intro hi
      have hi1 : tri (i + 1) ≤ T := by omega
      rcases i with _ | _ | i
      · have := P 2 1 hi 0 (by omega) 1 (by omega)
        rw [A1 1 t1 1 (by omega), A 1 (by omega) 2 1 t1, ih (by simpa [tri] using hi)] at this
        have d : (1 : ZMod 2) + 1 = 0 := by decide
        simpa [d] using this
      · simp
      · have := P 2 (i + 2 + 1) hi 0 (by omega) 0 (by omega)
        rw [A1 _ hi1 0 (by omega), A 0 (by omega) 2 _ hi1] at this
        have h2 := ih (by
          have : tri (i + 1 + 1) ≤ tri (i + 1 + 1 + 1) := tri_mono (by omega)
          simp only [tri] at *; omega)
        simp at this h2 ⊢; rw [this, h2]
  have rows : ∀ l, 2 ≤ l → ∀ i, tri l + tri i ≤ T → cp l i = if 2 ≤ i then cp 2 2 else 0 := by
    intro l hl
    induction l, hl using Nat.le_induction with
    | base => exact row2
    | succ l hl ih =>
      intro i hi
      have m := tri_mono (show l ≤ l + 1 by omega)
      obtain ⟨f, hf, h⟩ := next l hl ih i (by simp only [tri] at *; omega)
      have := P (l + 1) i hi 0 (by omega) f hf
      rw [Nat.add_sub_cancel, h] at this
      simpa [show l ≠ 0 by omega, show l ≠ 1 by omega] using this
  constructor
  · intro a c h
    rcases a with _ | _ | a
    · simp [cP0]
    · simp [cP1]
    · rw [rows (a + 2) (by omega) c h]; simp
  · intro a c h
    rcases a with _ | a
    · simp [cR0]
    · have m := tri_mono (show a + 1 ≤ a + 1 + 1 by omega)
      have hc : tri c ≤ T := by simp only [wr] at h; omega
      rcases a with _ | a
      · obtain ⟨f, hf, h2⟩ := next 2 le_rfl row2 c h
        have := R 1 c h 0 (by omega) f hf
        rw [A1 c hc f hf, h2] at this; simpa using this
      · have h' : tri (a + 1 + 1) + tri c ≤ T := by simp only [wr, tri] at *; omega
        obtain ⟨f, hf, h2⟩ := next (a + 1 + 1) (by omega) (rows _ (by omega)) c h'
        have := R (a + 1 + 1) c h 0 (by omega) f hf
        rw [h2] at this; simpa using this

/-- A linear function of the parities `g̃` of the sums of weight at most `T = K - 1`. -/
def Lin (T : ℕ) (cp cr : ℕ → ℕ → ZMod 2) (v : St ℤ) : ZMod 2 :=
  ∑ a ∈ range (T + 2), ∑ c ∈ range (T + 2), ((if wp a c ≤ T then cp a c * tp T v a c else 0) + if wr a c ≤ T then cr a c * tr T v a c else 0)

theorem Sc.lin {T : ℕ} {v x : St ℤ} (h : Sc T v x) (cp cr : ℕ → ℕ → ZMod 2) : Lin T cp cr v
    = Fn (T + 2) (fun a c => if wp a c ≤ T then cp a c else 0) (fun a c => if wr a c ≤ T then cr a c else 0) (two x) := by
  refine Finset.sum_congr rfl fun a _ => Finset.sum_congr rfl fun c _ => ?_
  congr 1 <;> split_ifs with hw
  · simp only [if_pos hw, h.tilde.1 hw]
  · simp only [if_neg hw, zero_mul]
  · simp only [if_pos hw, h.tilde.2 hw]
  · simp only [if_neg hw, zero_mul]

/-- **Theorem 8.5(a), second sentence.**  `K = T + 1 ≥ 3`.  If a linear function of the parities of the sums of weight below `K`
is conserved by all digits on all `K`-ready states, it is `0` or `Φ_K`: its coefficients are `λ` on the sums of `Φ_K` and `0` on the others. -/
theorem uniqueness (hb : b % 4 = 2) {T : ℕ} (hT : 2 ≤ T) (cp cr : ℕ → ℕ → ZMod 2)
    (h : ∀ v, Ready T v → ∀ e < b, ∀ f < b, Lin T cp cr (v.child b e f) = Lin T cp cr v) :
    ∃ t : ZMod 2, (∀ a c, wp a c ≤ T → cp a c = if 2 ≤ a ∧ 2 ≤ c then t else 0) ∧ (∀ a c, wr a c ≤ T → cr a c = if 1 ≤ a ∧ 2 ≤ c then t else 0) := by
  let cp' : ℕ → ℕ → ZMod 2 := fun a c => if wp a c ≤ T then cp a c else 0
  let cr' : ℕ → ℕ → ZMod 2 := fun a c => if wr a c ≤ T then cr a c else 0
  have ix : ∀ {i}, tri i ≤ T → i < T + 2 := by intro i h; have := tri_ge i; omega
  have move : ∀ v x : St ℤ, Sc T v x → ∀ e < 2, ∀ f < 2, Fn (T + 2) cp' cr' (pch e f (two x)) = Fn (T + 2) cp' cr' (two x) := by
    intro v x hx e he f hf
    obtain ⟨x', hx', e1⟩ := sc_child hb hx e f
    have := h v (ready_iff.2 ⟨x, hx⟩) e (by omega) f (by omega)
    rwa [hx'.lin, hx.lin, e1] at this
  have key := only hT cp' cr' (fun a c h => if_neg (by omega)) (fun a c h => if_neg (by omega)) ?_ ?_
  · refine ⟨cp' 2 2, fun a c h => ?_, fun a c h => ?_⟩
    · have := key.1 a c h; simpa only [cp', if_pos h] using this
    · have := key.2 a c h; simpa only [cr', if_pos h] using this
  · intro l i hw e he f hf
    let v : St ℤ := ⟨fun a c => if a = l ∧ c = i then 2 ^ (T - wp l i) else 0, fun _ _ => 0⟩
    let x : St ℤ := ⟨fun a c => if a = l ∧ c = i then 1 else 0, fun _ _ => 0⟩
    have hx : Sc T v x := by
      intro a c
      refine ⟨?_, by simp [v, x]⟩
      by_cases h : a = l ∧ c = i
      · obtain ⟨rfl, rfl⟩ := h; simp only [v, x, and_self, if_true]; rw [← pow_add, Nat.add_sub_cancel' hw, mul_one]
      · simp [v, x, h]
    have e2 : two x = uP l i := by ext a c <;> simp [x, uP, St.map, two]
    have := move v x hx e he f hf
    rw [e2, Fn_uP] at this
    · exact this
    · exact ix (by simp only [wp] at hw; omega)
    · exact ix (by simp only [wp] at hw; omega)
  · intro l i hw e he f hf
    let v : St ℤ := ⟨fun _ _ => 0, fun a c => if a = l ∧ c = i then 2 ^ (T - wr l i) else 0⟩
    let x : St ℤ := ⟨fun _ _ => 0, fun a c => if a = l ∧ c = i then 1 else 0⟩
    have hx : Sc T v x := by
      intro a c
      refine ⟨by simp [v, x], ?_⟩
      by_cases h : a = l ∧ c = i
      · obtain ⟨rfl, rfl⟩ := h; simp only [v, x, and_self, if_true]; rw [← pow_add, Nat.add_sub_cancel' hw, mul_one]
      · simp [v, x, h]
    have e2 : two x = uR l i := by ext a c <;> simp [x, uR, St.map, two]
    have := move v x hx e he f hf
    rw [e2, Fn_uR] at this
    · exact this
    · have := ix (i := l + 1) (by simp only [wr] at hw; omega); omega
    · exact ix (by simp only [wr] at hw; omega)

/-! ### Parts (b) and (c): what `Φ_K` means for bubbles.  Colours are integers; `s.map (red n)` is the picture modulo `n`. -/

/-- colours modulo `n` -/
abbrev red (n : ℕ) : ℤ →+* ZMod n := Int.castRingHom (ZMod n)

/-- A doodle with colours modulo `n` is the reduction of one with integer colours. -/
theorem lift_doodle {n : ℕ} (s : Pic (ZMod n)) : ∃ s' : Pic ℤ, s'.map (red n) = s := by
  choose f hf using ZMod.intCast_surjective (n := n)
  exact ⟨⟨fun p q => f (s.v p q), fun p q => f (s.h p q)⟩, by ext p q <;> simp [Pic.map, hf]⟩

/-- `K`-ready cells, `K = T + 1`. -/
def RCell (T : ℕ) (s : Pic ℤ) (p q : ℕ) : Prop := Ready T (st s p q)

theorem rcell_inherited (hb : b % 4 = 2) (T : ℕ) : Inherited b (RCell T) := by
  intro s p q e f he hf h
  rw [RCell, st_step he hf]; exact Exc.Ready.child (by omega) h e f

/-- **Theorem 8.5(a) on the page**: all descendants of a `K`-ready cell are `K`-ready and have the same `Φ_K`. -/
theorem part_a (hb : b % 4 = 2) {T : ℕ} (hT : 1 ≤ T) {s : Pic ℤ} {p q : ℕ} (h : RCell T s p q) :
    ∀ n x y, Inside b n p q x y → RCell T (levels b s n) x y ∧ PhiK T (st (levels b s n) x y) = PhiK T (st s p q) := by
  refine (show Inherited b (fun (s' : Pic ℤ) p' q' => RCell T s' p' q' ∧ PhiK T (st s' p' q') = PhiK T (st s p q)) from ?_).inside (by omega) ⟨h, rfl⟩
  intro s' p' q' e f he hf ⟨h1, h2⟩
  have := conserved hb hT h1 e f
  rw [RCell, st_step he hf]
  exact ⟨this.1, this.2.trans h2⟩

/-- **Theorem 8.5(b), first sentence**: a `K`-ready cell is a bubble for `2^(K-1)` colours. -/
theorem ready_bubble (hb : b % 4 = 2) {T : ℕ} {s : Pic ℤ} {p q : ℕ} (h : RCell T s p q) : Bubble b (s.map (red (2 ^ T))) p q := by
  have z : ∀ x : ℤ, (2 : ℤ) ^ T ∣ x → red (2 ^ T) x = 0 := fun x hx => by
    rw [eq_intCast]; exact (ZMod.intCast_zmod_eq_zero_iff_dvd _ _).2 (by exact_mod_cast hx)
  have hb2 : 2 ≤ b := by omega
  refine (bubble_iff_quiet hb2 _ p q).2 (fun n x y hin => ?_)
  have hr := (rcell_inherited hb T).inside (by omega) h n x y hin
  have h1 := (hr 0 0).1; have h2 := (hr 1 0).1; have h3 := (hr 0 0).2
  simp only [show Nat.choose 0 2 = 0 from rfl, show Nat.choose 1 2 = 0 from rfl, show Nat.choose (0 + 1) 2 = 0 from rfl, add_zero, Nat.sub_zero] at h1 h2 h3
  rw [levels_map]
  have e1 : ((levels b s n).map (red (2 ^ T))).P x y = red (2 ^ T) ((st (levels b s n) x y).p 0 0) :=
    congrArg (fun v : St _ => v.p 0 0) (st_map (red (2 ^ T)) (levels b s n) x y)
  refine ⟨by rw [e1, z _ h1], fun e _ => ?_⟩
  rw [T_st, st_map]
  change red (2 ^ T) _ + _ * red (2 ^ T) _ + _ * red (2 ^ T) _ = 0
  rw [z _ h1, z _ h2, z _ h3]; ring

/-- After `n` levels the sums of `Φ` with an index above `M - n` have vanished; in the end only `z` is left. -/
theorem shrink (e f : ℕ) {x : St (ZMod 2)} {M : ℕ} (hM : 3 ≤ M) (h : ∀ a c, 2 ≤ a → 2 ≤ c → (M + 1 ≤ a ∨ M + 1 ≤ c) → S2 x a c = 0) :
    ∀ a c, 2 ≤ a → 2 ≤ c → (M ≤ a ∨ M ≤ c) → S2 (pch e f x) a c = 0 := by
  intro a c ha hc hac
  have pz : ∀ i, 2 ≤ i → (M ≤ a ∨ M + 1 ≤ i) → pt e x a i = 0 := by
    intro i hi h'
    rw [pt_eq e x ha]
    split_ifs with h2
    · rw [h 2 i le_rfl hi (by omega), h 3 i (by omega) hi (by omega), add_zero]
    · exact h _ _ (by omega) hi (by omega)
  rw [S2_child e f x ha hc]
  split_ifs with h2
  · rw [pz 2 le_rfl (by omega), pz 3 (by omega) (by omega), add_zero]
  · exact pz _ (by omega) (by omega)

/-- From `T` levels on, `Φ_K` is the parity of `z / 2^(K-3)`. -/
theorem final (hb : b % 4 = 2) {T : ℕ} (hT : 2 ≤ T) {s : Pic ℤ} {p q : ℕ} (h : RCell T s p q) {n : ℕ} (hn : T ≤ n) {x y : ℕ} (hin : Inside b n p q x y) :
    ∃ m : ℤ, (st (levels b s n) x y).p 2 2 = 2 ^ (T - 2) * m ∧ (m : ZMod 2) = PhiK T (st s p q) := by
  have hb0 : 0 < b := by omega
  have key : ∀ n x y, Inside b n p q x y → ∃ u : St ℤ, Sc T (st (levels b s n) x y) u ∧
      ∀ a c, 2 ≤ a → 2 ≤ c → (max 3 (T + 2 - n) ≤ a ∨ max 3 (T + 2 - n) ≤ c) → S2 (two u) a c = 0 := by
    intro n
    induction n with
    | zero =>
      intro x y hin
      obtain ⟨u, hu⟩ := ready_iff.1 ((rcell_inherited hb T).inside hb0 h 0 x y hin)
      refine ⟨u, hu, fun a c ha hc hac => ?_⟩
      have e1 := tri_ge a; have e2 := tri_ge c
      have h1 := (hu.large (a := a) (c := c)).1 (by rw [wp]; omega)
      have h2 := (hu.large (a := a - 1) (c := c)).2 (by rw [wr, Nat.sub_add_cancel (by omega)]; omega)
      change ((u.p a c : ℤ) : ZMod 2) + ((u.r (a - 1) c : ℤ) : ZMod 2) = 0
      rw [h1, h2, add_zero]
    | succ n ih =>
      intro x y hin
      obtain ⟨u, hu, hz⟩ := ih _ _ hin.parent
      obtain ⟨u', hu', e1⟩ := sc_child hb hu (x % b) (y % b)
      refine ⟨u', ?_, ?_⟩
      · rw [levels_succ, ← digits_eq b x, ← digits_eq b y, st_step (Nat.mod_lt _ hb0) (Nat.mod_lt _ hb0)]; exact hu'
      · rw [e1]
        exact shrink _ _ (le_max_left _ _) fun a c ha hc hac => hz a c ha hc (by omega)
  obtain ⟨u, hu, hz⟩ := key n x y hin
  refine ⟨u.p 2 2, hu.small.1 (show tri 2 + tri 2 ≤ T by simp [tri]; exact hT), ?_⟩
  rw [← (part_a hb (by omega) h n x y hin).2, hu.phi, Ph, Finset.sum_eq_single 2, Finset.sum_eq_single 2]
  · have hr : (two u).r 1 2 = 0 := ?_
    · change _ = (two u).p 2 2 + (two u).r 1 2; rw [hr, add_zero]; rfl
    · obtain ⟨n, rfl⟩ : ∃ m, n = m + 1 := ⟨n - 1, by omega⟩
      obtain ⟨w, hw⟩ := ready_iff.1 ((rcell_inherited hb T).inside hb0 h n _ _ hin.parent)
      obtain ⟨u', hu', e1⟩ := sc_child hb hw (x % b) (y % b)
      have same : u = u' := by
        rw [levels_succ, ← digits_eq b x, ← digits_eq b y, st_step (Nat.mod_lt _ hb0) (Nat.mod_lt _ hb0)] at hu
        have c2 : (2 : ℤ) ^ T ≠ 0 := by positivity
        ext a c
        · exact mul_left_cancel₀ c2 ((hu a c).1.symm.trans (hu' a c).1)
        · exact mul_left_cancel₀ c2 ((hu a c).2.symm.trans (hu' a c).2)
      rw [same, e1]; simp [pch]
  · intro c hc hc2
    have := (Finset.mem_Ico.1 hc).1
    exact hz 2 c le_rfl this (by omega)
  · intro h'; exact absurd (Finset.mem_Ico.2 ⟨le_rfl, by omega⟩) h'
  · intro a ha ha2
    have h3 := (Finset.mem_Ico.1 ha).1
    exact Finset.sum_eq_zero fun c hc => hz a c h3 (Finset.mem_Ico.1 hc).1 (by omega)
  · intro h'; exact absurd (Finset.mem_Ico.2 ⟨le_rfl, by omega⟩) h'

theorem z_iff {T : ℕ} (hT : 2 ≤ T) {y m : ℤ} (h : y = 2 ^ (T - 2) * m) :
    ((y : ℤ) : ZMod (2 ^ (T + 1 - 2))) = 0 ↔ (m : ZMod 2) = 0 := by
  rw [ZMod.intCast_zmod_eq_zero_iff_dvd, ZMod.intCast_zmod_eq_zero_iff_dvd, h, show T + 1 - 2 = (T - 2) + 1 by omega]
  push_cast
  rw [pow_succ]
  exact mul_dvd_mul_iff_left (by positivity)

/-- **Theorem 8.5(b), last sentence**: if `Φ_K = 1`, a `K`-ready cell contains no bubble for `2^K` colours. -/
theorem phi_one (hb : b % 4 = 2) {T : ℕ} (hT : 2 ≤ T) {s : Pic ℤ} {p q : ℕ} (h : RCell T s p q) (h1 : PhiK T (st s p q) = 1) :
    NoBubbleInside b (s.map (red (2 ^ (T + 1)))) p q := by
  intro n x y hin hB
  have hb0 : 0 < b := by omega
  set d := T + 2
  have hi : Inside b d x y (b ^ d * x) (b ^ d * y) := by
    have : 0 < b ^ d := pow_pos hb0 d
    exact ⟨Nat.mul_div_cancel_left _ this, Nat.mul_div_cancel_left _ this⟩
  have hz := Exact.bubble_residue hb (show 2 ≤ T + 1 by omega) hB d (by omega) _ _ hi
  obtain ⟨m, e1, e2⟩ := final hb hT h (show T ≤ n + d by omega) (hin.trans hi)
  rw [← levels_add, levels_map, st_map] at hz
  change ZMod.castHom _ _ (red _ _) = 0 at hz
  rw [eq_intCast, map_intCast, z_iff hT e1, e2, h1] at hz
  exact absurd hz (by decide)

theorem tendsto_of_le {f g : ℕ → ℝ} (N : ℕ) (h0 : ∀ n, 0 ≤ f n) (h : ∀ n ≥ N, f n ≤ g n) (hg : Filter.Tendsto g Filter.atTop (nhds 0)) :
    Filter.Tendsto f Filter.atTop (nhds 0) :=
  squeeze_zero' (Filter.Eventually.of_forall h0) (Filter.eventually_atTop.2 ⟨N, h⟩) hg

theorem inside_offset (hb : 0 < b) (n p q : ℕ) {i j : ℕ} (hi : i < b ^ n) (hj : j < b ^ n) : Inside b n p q (b ^ n * p + i) (b ^ n * q + j) := by
  have : 0 < b ^ n := pow_pos hb n
  constructor
  · rw [Nat.mul_add_div this, Nat.div_eq_of_lt hi, add_zero]
  · rw [Nat.mul_add_div this, Nat.div_eq_of_lt hj, add_zero]

/-- **Theorem 8.5(b), middle sentence**: if `Φ_K = 0`, almost every point of a `K`-ready cell is in a bubble for `2^K` colours: the
cells `n` levels inside it that are not bubbles cover a share that tends to `0`. -/
theorem phi_zero (hb : b % 4 = 2) {T : ℕ} (hT : 2 ≤ T) {s : Pic ℤ} {p q : ℕ} (h : RCell T s p q) (h0 : PhiK T (st s p q) = 0) :
    Filter.Tendsto (fun n => ((bad b (Bubble b) (s.map (red (2 ^ (T + 1)))) p q n).card : ℝ) / ((b : ℝ) ^ n) ^ 2) Filter.atTop (nhds 0) := by
  have gen : ∀ m (hm : m = 2 ^ (T + 1) * 1), Filter.Tendsto (fun n => ((bad b (fun (s : Pic (ZMod m)) p q =>
      Exact.CaseI b (T + 1) (Dvd.intro _ hm.symm) s p q ∨ Exact.CaseII b (T + 1) (Dvd.intro _ hm.symm) s p q) (s.map (red m)) p q n).card : ℝ) / ((b : ℝ) ^ n) ^ 2)
      Filter.atTop (nhds 0) := by
    rintro m rfl
    exact Exact.theorem82_area hb (by omega) odd_one (fun ℓ h1 h2 => by
      rw [mul_one] at h2
      rw [(Nat.prime_dvd_prime_iff_eq h1 Nat.prime_two).1 (h1.dvd_of_dvd_pow h2)]; omega) _ p q
  refine tendsto_of_le T (fun n => by positivity) (fun n hn => ?_) (gen (2 ^ (T + 1)) (mul_one _).symm)
  refine div_le_div_of_nonneg_right ?_ (by positivity)
  refine Nat.cast_le.2 (Finset.card_le_card fun z hz => ?_)
  simp only [bad, Finset.mem_filter, Finset.mem_product, Finset.mem_range] at hz ⊢
  refine ⟨hz.1, fun hc => ?_⟩
  rcases hc with hc | ⟨-, i, hi, hc⟩
  · exact hz.2 hc.1
  · obtain ⟨m, e1, e2⟩ := final hb hT h hn (inside_offset (by omega) n p q hz.1.1 hz.1.2)
    have h3 := hc 0 _ _ (inside_zero b _ _)
    rw [levels_zero, levels_map, st_map] at h3
    change ZMod.castHom _ _ (red _ _) = _ at h3
    rw [eq_intCast, map_intCast] at h3
    have h4 := (z_iff hT e1).2 (e2.trans h0)
    rw [ZMod.intCast_zmod_eq_zero_iff_dvd] at h4
    have h5 := (ZMod.intCast_zmod_eq_zero_iff_dvd _ (2 ^ (i + 1))).2
      ((show ((2 ^ (i + 1) : ℕ) : ℤ) ∣ ((2 ^ (T + 1 - 2) : ℕ) : ℤ) from Int.natCast_dvd_natCast.2 (pow_dvd_pow 2 (by omega))).trans h4)
    rw [h5] at h3
    have h6 : ((2 ^ i : ℕ) : ZMod (2 ^ (i + 1))) = 0 := by push_cast; exact h3.symm
    rw [ZMod.natCast_eq_zero_iff] at h6
    exact absurd (Nat.le_of_dvd (by positivity) h6) (by rw [pow_succ]; have : 0 < 2 ^ i := by positivity
                                                        omega)

/-- **Theorem 8.5(c)**: almost every point of every bubble for `2^(K-1)` colours is in a `K`-ready cell. -/
theorem part_c (hb : b % 4 = 2) {T : ℕ} (hT : 2 ≤ T) {s : Pic ℤ} {p q : ℕ} (h : Bubble b (s.map (red (2 ^ T))) p q) :
    Filter.Tendsto (fun n => ((bad b (RCell T) s p q n).card : ℝ) / ((b : ℝ) ^ n) ^ 2) Filter.atTop (nhds 0) := by
  have hb2 : 2 ≤ b := by omega
  obtain ⟨r, rfl⟩ : ∃ r, T = r + 2 := ⟨T - 2, by omega⟩
  have hk : 2 ≤ r + 2 := hT
  let Q : Pic ℤ → ℕ → ℕ → Prop := fun s p q => Exc.Locked (by omega : 1 ≤ r + 2) r (st (s.map (red (2 ^ (r + 2)))) p q) ∨ RCell (r + 2) s p q
  have hI : Inherited b Q := by
    rintro s p q e f he hf (h | h)
    · left
      change Exc.Locked _ r (st ((step b s).map _) _ _)
      rw [← step_map, st_step he hf]; exact Exc.locked_child hb _ e f h
    · exact Or.inr (rcell_inherited hb _ s p q e f he hf h)
  -- a state that is dead for four colours after division by `2^(K-3)` is `K`-ready
  have four : ∀ y : ZMod (2 ^ (r + 2)), Exc.to4 hk y = 0 → 2 ^ r * y = 0 := by
    intro y hy
    have := NeZero.mk (pow_ne_zero (r + 2) two_ne_zero)
    rw [← ZMod.natCast_zmod_val y] at hy ⊢
    rw [map_natCast, ZMod.natCast_eq_zero_iff] at hy
    obtain ⟨c, hc⟩ := hy
    rw [hc]
    have : ((2 ^ r * (4 * c) : ℕ) : ZMod (2 ^ (r + 2))) = 0 := by
      rw [ZMod.natCast_eq_zero_iff, pow_add]; exact ⟨c, by ring⟩
    push_cast at this ⊢; exact this
  have dead : ∀ v : St ℤ, Exc.Dead hk r (v.map (red (2 ^ (r + 2)))) → Ready (r + 2) v := by
    rintro v ⟨u, w, hv, hw, ⟨g1, g2, g3, g4, g5, g6⟩, k1, k2, k3, k4, k5, k6, k7, -⟩
    have vp : ∀ a ≤ r + 2, ∀ c ≤ r + 2, ((v.p a c : ℤ) : ZMod (2 ^ (r + 2))) = 2 ^ r * u.p a c := by
      intro a ha c hc
      have := congrArg (fun v : St _ => v.p a c) hv
      change ((v.p a c : ℤ) : ZMod _) = 2 ^ r * u.p a c + w.p a c at this
      rw [this, (hw a ha c hc).1, add_zero]
    have vr : ∀ a ≤ r + 2, ∀ c ≤ r + 2, ((v.r a c : ℤ) : ZMod (2 ^ (r + 2))) = 2 ^ r * u.r a c := by
      intro a ha c hc
      have := congrArg (fun v : St _ => v.r a c) hv
      change ((v.r a c : ℤ) : ZMod _) = 2 ^ r * u.r a c + w.r a c at this
      rw [this, (hw a ha c hc).2, add_zero]
    have down0 : ∀ (n : ℤ) (y : ZMod (2 ^ (r + 2))), (n : ZMod (2 ^ (r + 2))) = 2 ^ r * y → Exc.to4 hk y = 0 → (2 : ℤ) ^ (r + 2) ∣ n := by
      intro n y h1 h2
      rw [four y h2, ZMod.intCast_zmod_eq_zero_iff_dvd] at h1; exact_mod_cast h1
    have down1 : ∀ (n : ℤ) (y : ZMod (2 ^ (r + 2))), (n : ZMod (2 ^ (r + 2))) = 2 ^ r * y → 2 * Exc.to4 hk y = 0 → (2 : ℤ) ^ (r + 1) ∣ n := by
      intro n y h1 h2
      have h3 := four (2 * y) (by rw [map_mul, map_ofNat]; exact h2)
      have h4 : ((2 * n : ℤ) : ZMod (2 ^ (r + 2))) = 0 := by push_cast; rw [h1]; linear_combination h3
      rw [ZMod.intCast_zmod_eq_zero_iff_dvd] at h4
      push_cast at h4
      rw [show (2 : ℤ) ^ (r + 2) = 2 * 2 ^ (r + 1) by ring] at h4
      exact (mul_dvd_mul_iff_left (by norm_num)).1 h4
    have down2 : ∀ (n : ℤ) (y : ZMod (2 ^ (r + 2))), (n : ZMod (2 ^ (r + 2))) = 2 ^ r * y → (2 : ℤ) ^ r ∣ n := by
      intro n y h1
      have := NeZero.mk (pow_ne_zero (r + 2) two_ne_zero)
      rw [← ZMod.natCast_zmod_val y] at h1
      have h2 : ((n - 2 ^ r * (y.val : ℤ) : ℤ) : ZMod (2 ^ (r + 2))) = 0 := by push_cast; rw [h1]; ring
      rw [ZMod.intCast_zmod_eq_zero_iff_dvd] at h2
      push_cast at h2
      have h3 := ((pow_dvd_pow (2 : ℤ) (show r ≤ r + 2 by omega)).trans h2)
      have := dvd_add h3 (Dvd.intro (y.val : ℤ) rfl : (2 : ℤ) ^ r ∣ 2 ^ r * (y.val : ℤ))
      simpa using this
    have big : ∀ {w' : ℕ} {n : ℤ}, r + 2 ≤ w' → (2 : ℤ) ^ (r + 2 - w') ∣ n := by
      intro w' n h; rw [Nat.sub_eq_zero_of_le h, pow_zero]; exact one_dvd _
    have t1' : tri 1 = 0 := rfl
    have hc2 : tri 2 = 1 := rfl
    have hc3 : tri 3 = 3 := rfl
    have two_le : ∀ {a}, 3 ≤ a → a ≤ tri a := by
      intro a ha
      induction a, ha using Nat.le_induction with
      | base => decide
      | succ n hn ih => have := tri_succ n; simp only [tri] at *; omega
    intro a c
    constructor
    · by_cases hw2 : r + 2 ≤ tri a + tri c
      · exact big hw2
      have ha : a ≤ r + 2 := by rcases Nat.lt_or_ge a 3 with h | h; · omega
                                · have := two_le h; omega
      have hc : c ≤ r + 2 := by rcases Nat.lt_or_ge c 3 with h | h; · omega
                                · have := two_le h; omega
      have e := vp a ha c hc
      change (2 : ℤ) ^ (r + 2 - (tri a + tri c)) ∣ _
      by_cases h2 : 2 ≤ tri a + tri c
      · exact (pow_dvd_pow 2 (by omega)).trans (down2 _ _ e)
      have ha3 : a < 3 := by by_contra h; have := two_le (show 3 ≤ a by omega); omega
      have hc3 : c < 3 := by by_contra h; have := two_le (show 3 ≤ c by omega); omega
      interval_cases a <;> interval_cases c
      · exact down0 _ _ e g1
      · exact down0 _ _ e g2
      · exact down1 _ _ e k1
      · exact down0 _ _ e g3
      · exact down0 _ _ e g4
      · exact down1 _ _ e k2
      · exact down1 _ _ e k3
      · exact down1 _ _ e k4
      · exact absurd (show 2 ≤ tri 2 + tri 2 by decide) h2
    · by_cases hw2 : r + 2 ≤ tri (a + 1) + tri c
      · exact big hw2
      have ha : a ≤ r + 2 := by rcases Nat.lt_or_ge (a + 1) 3 with h | h; · omega
                                · have := two_le h; omega
      have hc : c ≤ r + 2 := by rcases Nat.lt_or_ge c 3 with h | h; · omega
                                · have := two_le h; omega
      have e := vr a ha c hc
      change (2 : ℤ) ^ (r + 2 - (tri (a + 1) + tri c)) ∣ _
      by_cases h2 : 2 ≤ tri (a + 1) + tri c
      · exact (pow_dvd_pow 2 (by omega)).trans (down2 _ _ e)
      have ha3 : a < 2 := by by_contra h; have := two_le (show 3 ≤ a + 1 by omega); omega
      have hc3 : c < 3 := by by_contra h; have := two_le (show 3 ≤ c by omega); omega
      interval_cases a <;> interval_cases c
      · exact down0 _ _ e g5
      · exact down0 _ _ e g6
      · exact down1 _ _ e k5
      · exact down1 _ _ e k6
      · exact down1 _ _ e k7
      · exact absurd (show 2 ≤ tri (1 + 1) + tri 2 by decide) h2
  have hu : Reaches b Q (Exc.path (r + 2) r ++ [(0, 0)]) := by
    have hd := Exc.digits_path (k := r + 2) (r := r) hb
    have h0 : Digits b [(0, 0)] := by simp [Digits]; omega
    refine ⟨hd.append h0, fun s p q => ?_⟩
    rw [List.length_append, levels_add, goX_append, goY_append]
    refine hI.inside (by omega) ?_ _ _ _ (inside_go _ h0 _ _)
    have h := Exc.path_final hb (r := r) hk (st (s.map (red (2 ^ (r + 2)))) p q)
    rw [← st_go _ hd, levels_map] at h
    rcases h with h | h
    · exact Or.inl h
    · exact Or.inr (dead _ (by rw [st_map] at h; exact h))
  have lim := bad_tendsto hb2 hI hu (by simp) s p q
  refine tendsto_of_le 0 (fun n => by positivity) (fun n _ => ?_) lim
  refine div_le_div_of_nonneg_right ?_ (by positivity)
  refine Nat.cast_le.2 (Finset.card_le_card fun z hz => ?_)
  simp only [bad, Finset.mem_filter, Finset.mem_product, Finset.mem_range] at hz ⊢
  refine ⟨hz.1, fun hc => ?_⟩
  rcases hc with hc | hc
  · have h1 := Exc.locked_never hb _ rfl hc
    have h2 := h.inside hb2 (inside_offset (by omega) n p q hz.1.1 hz.1.2)
    rw [levels_map] at h2
    exact h1 0 _ _ (inside_zero b _ _) h2
  · exact hz.2 hc
end Phi
