import ConantGasket.Exists
open Finset
/-! # Corollary 6.3: the sharp waiting time `q + 1`, and Corollary 6.4: continued fractions -/
namespace Conant
namespace Waiting
variable {A : Type*} [CommRing A] {b : ℕ}

/-- No line is drawn strictly inside the cell during the next `N` levels. -/
def Empty (b : ℕ) (s : Pic A) (p q N : ℕ) : Prop :=
  ∀ n ≤ N, ∀ x y, Inside b n p q x y →
    (x % b ^ n ≠ 0 → (levels b s n).v x y = 0) ∧ (y % b ^ n ≠ 0 → (levels b s n).h x y = 0)

/-- The algebraic form. -/
def Still (b : ℕ) (s : Pic A) (p q N : ℕ) : Prop :=
  ∀ n < N, ∀ x y, Inside b n p q x y →
    (levels b s n).P x y = 0 ∧ ∀ e < b, T b (levels b s n) e x y = 0

theorem empty_iff (hb : 2 ≤ b) (s : Pic A) (p q N : ℕ) : Empty b s p q N ↔ Still b s p q N := by
  have hb0 : 0 < b := by omega
  constructor
  · intro hB n hn x y hin
    have key := fun e f (he : e < b) (hf : f < b) => hB (n + 1) (by omega) _ _ (hin.child he hf)
    rw [levels_succ] at key
    have hmod : ∀ z e, e < b → e ≠ 0 → (b * z + e) % b ^ (n + 1) ≠ 0 := by
      intro z e he h0 hz
      have : (b * z + e) % b = 0 :=
        Nat.mod_eq_zero_of_dvd ((dvd_pow_self b (by omega)).trans (Nat.dvd_of_mod_eq_zero hz))
      rw [Nat.mul_add_mod, Nat.mod_eq_of_lt he] at this
      exact h0 this
    refine ⟨?_, fun e he => ?_⟩
    · have := (key 1 0 (by omega) hb0).1 (hmod _ _ (by omega) (by omega))
      rwa [v_step_pos (by omega) (by omega) hb0] at this
    · have := (key e 1 he (by omega)).2 (hmod _ _ (by omega) (by omega))
      rwa [h_step_pos he (by omega) (by omega)] at this
  · intro hQ n
    induction n with
    | zero => intro _ x y _; simp [Nat.mod_one]
    | succ n ih =>
      intro hn x y hin
      have hpar := hin.parent
      obtain ⟨hP, hT⟩ := hQ n (by omega) _ _ hpar
      have hx := Nat.mod_lt x hb0
      have hy := Nat.mod_lt y hb0
      have ih' := ih (by omega) _ _ hpar
      have hdvd : ∀ z, z % b = 0 → z % b ^ (n + 1) ≠ 0 → (z / b) % b ^ n ≠ 0 := by
        intro z h0 hne h
        apply hne
        rw [pow_succ', Nat.mod_mul, h0, h]; simp
      rw [levels_succ]
      constructor
      · intro hne
        by_cases h0 : x % b = 0
        · have := ih'.1 (hdvd x h0 hne)
          rw [← digits_eq b x, ← digits_eq b y, h0, Nat.add_zero, v_step_zero hy]; exact this
        · rw [← digits_eq b x, ← digits_eq b y, v_step_pos hx h0 hy]; exact hP
      · intro hne
        by_cases h0 : y % b = 0
        · have := ih'.2 (hdvd y h0 hne)
          rw [← digits_eq b x, ← digits_eq b y, h0, Nat.add_zero, h_step_zero hx]; exact this
        · rw [← digits_eq b x, ← digits_eq b y, h_step_pos hx hy h0]; exact hT _ hx

theorem Still.child {s : Pic A} {p q N : ℕ} (h : Still b s p q (N + 1)) {e f : ℕ} (he : e < b) (hf : f < b) :
    Still b (step b s) (b * p + e) (b * q + f) N := by
  intro n hn x y hin
  have h1 : Inside b 1 p q (b * p + e) (b * q + f) := (inside_zero b p q).child he hf
  have := h (1 + n) (by omega) x y (h1.trans hin)
  rwa [levels_add] at this

/-- `j + 1` silent levels make the row sums of order up to `j` vanish. -/
theorem Still.sums {K : Type*} [Field K] (hb : 2 ≤ b) (h0 : (b : K) ≠ 0) (h1 : (b : K) - 1 ≠ 0)
    (j : ℕ) : ∀ {s : Pic K} {p q : ℕ}, Still b s p q (j + 1) →
      ∀ i ≤ j, S^[i] (s.P p) q = 0 ∧ ∀ e < b, S^[i] (T b s e p) q = 0 := by
  induction j with
  | zero =>
    intro s p q h i hi
    obtain rfl : i = 0 := by omega
    exact h 0 (by omega) p q (inside_zero b p q)
  | succ j ih =>
    intro s p q h
    have here := ih (fun n hn => h n (by omega))
    have hT : ∀ e < b, S^[j + 1] (T b s e p) q = 0 := by
      intro e he
      have hch : Still b (step b s) (b * p + e) (b * q + 0) (j + 1) := h.child he (by omega)
      have key := (ih hch j le_rfl).1
      rw [P_step_fine he, S_iter_add, S_iter_add, S_iter_smul] at key
      obtain ⟨d, hd, H⟩ := S_iter_fine (by omega : 0 < b) (fun _ => (1 : K)) j
      obtain ⟨d', -, H'⟩ := S_iter_fine (by omega : 0 < b) (fun f => (f : K)) j
      simp only [Pi.add_apply, Pi.smul_apply, smul_eq_mul] at key
      rw [H _ _ _ (by omega), H _ _ _ (by omega), H' _ _ _ (by omega)] at key
      rw [Finset.sum_eq_zero (fun i hi => by
          rw [(here i (by have := Finset.mem_range.1 hi; omega)).1, mul_zero]),
        Finset.sum_eq_zero (s := range (j + 1)) (f := fun i => d' i 0 * _) (fun i hi => by
          rw [(here i (by have := Finset.mem_range.1 hi; omega)).2 e he, mul_zero]),
        Finset.sum_range_succ, Finset.sum_eq_zero (fun i hi => by
          rw [← Function.iterate_succ_apply, (here (i + 1) (by have := Finset.mem_range.1 hi; omega)).2 e he,
            mul_zero]), ← Function.iterate_succ_apply, zero_add, zero_add, add_zero, hd] at key
      have hne : (if j = 0 then (1 : K) else (∑ i ∈ range b, (1 : K)) * (b : K) ^ (j - 1)) ≠ 0 := by
        split_ifs
        · exact one_ne_zero
        · simp [h0]
      rcases mul_eq_zero.1 key with h | h
      · exact absurd h h1
      · exact (mul_eq_zero.1 h).resolve_left hne
    intro i hi
    rcases Nat.lt_or_ge i (j + 1) with h' | h'
    · exact here i (by omega)
    · obtain rfl : i = j + 1 := by omega
      refine ⟨?_, hT⟩
      have e : s.P p = T b s 1 p + (-1 : K) • T b s 0 p := by
        funext k; simp [T]; ring
      rw [e, S_iter_add, S_iter_smul, Pi.add_apply, Pi.smul_apply, hT 1 (by omega), hT 0 (by omega)]
      simp

theorem S_low (F : ℕ → A) (j : ℕ) : ∀ k ≤ j, S^[j] F k = if k = j then F 0 else 0 := by
  induction j with
  | zero => intro k hk; simp [show k = 0 by omega]
  | succ j ih =>
    intro k hk
    rw [S_iter_succ, S, Finset.sum_congr rfl fun l hl => ih l (by have := Finset.mem_range.1 hl; omega)]
    rw [Finset.sum_ite_eq']
    simp only [Finset.mem_range]
    exact if_congr (by omega) rfl rfl

/-- The upper bound over a field. -/
theorem line_field {K : Type*} [Field K] (hb : 2 ≤ b) (h0 : (b : K) ≠ 0) (h1 : (b : K) - 1 ≠ 0)
    (s : Pic K) (p q : ℕ) (htop : s.h p 0 ≠ 0) : ¬ Empty b s p q (q + 1) := by
  rw [empty_iff hb]
  intro h
  have := (Still.sums hb h0 h1 q h q le_rfl).1
  rw [S_low _ _ _ le_rfl, ite_eq_left rfl] at this
  exact htop (by simpa [Pic.P] using this)

/-- **Corollary 6.3, first part.**  Let the prime `ℓ` divide `m` but not `b (b-1)`, and let the top edge
above the cell `(p, q)` be nonzero modulo `ℓ`.  Then a line is drawn inside the cell within `q + 1` levels. -/
theorem line_within {m ℓ : ℕ} (hb : 2 ≤ b) (hℓ : ℓ.Prime) (hm : ℓ ∣ m) (hn : ¬ ℓ ∣ b * (b - 1))
    (s : Pic (ZMod m)) (p q : ℕ) (htop : ZMod.castHom hm (ZMod ℓ) (s.h p 0) ≠ 0) :
    ∃ n ≤ q + 1, ∃ x y, Inside b n p q x y ∧
      (x % b ^ n ≠ 0 ∧ (levels b s n).v x y ≠ 0 ∨ y % b ^ n ≠ 0 ∧ (levels b s n).h x y ≠ 0) := by
  have := Fact.mk hℓ
  by_contra! hc
  have h0 : (b : ZMod ℓ) ≠ 0 := by
    rw [Ne, ZMod.natCast_eq_zero_iff]; exact fun h => hn (h.mul_right _)
  have h1 : (b : ZMod ℓ) - 1 ≠ 0 := by
    have e : ((b - 1 : ℕ) : ZMod ℓ) = (b : ZMod ℓ) - 1 := by rw [Nat.cast_sub (by omega), Nat.cast_one]
    rw [← e, Ne, ZMod.natCast_eq_zero_iff]; exact fun h => hn (h.mul_left _)
  refine line_field hb h0 h1 (s.map (ZMod.castHom hm (ZMod ℓ))) p q htop ?_
  intro n hN x y hin
  obtain ⟨h1, h2⟩ := hc n hN x y hin
  rw [levels_map]
  exact ⟨fun h => by simp [Pic.map, h1 h], fun h => by simp [Pic.map, h2 h]⟩

/-! ### Sharpness -/

/-- `(-1)^(n-c) * (m-c).choose (n-c)`, the `c`-th running sum of the alternating binomials of `m`. -/
def alt (A : Type*) [CommRing A] (m c n : ℕ) : A := if n < c then 0 else (-1) ^ (n - c) * ((m - c).choose (n - c) : A)

theorem alt_step (m c n : ℕ) (hc : c < m) : alt A m (c + 1) (n + 1) = alt A m (c + 1) n + alt A m c n := by
  unfold alt
  rcases Nat.lt_trichotomy n c with h | rfl | h
  · simp [h, show n < c + 1 by omega]
  · simp
  · obtain ⟨i, rfl⟩ : ∃ i, n = c + i + 1 := ⟨n - c - 1, by omega⟩
    obtain ⟨l, rfl⟩ : ∃ l, m = c + l + 1 := ⟨m - c - 1, by omega⟩
    rw [ite_eq_right (by omega), ite_eq_right (by omega), ite_eq_right (by omega),
      show c + i + 1 + 1 - (c + 1) = i + 1 by omega, show c + i + 1 - (c + 1) = i by omega,
      show c + i + 1 - c = i + 1 by omega, show c + l + 1 - (c + 1) = l by omega,
      show c + l + 1 - c = l + 1 by omega, Nat.choose_succ_succ]
    push_cast; ring

theorem alt_sum (m : ℕ) : ∀ c ≤ m, S^[c] (alt A m 0) = alt A m c := by
  intro c
  induction c with
  | zero => intro _; rfl
  | succ c ih =>
    intro hc
    rw [S_iter_succ, ih (by omega)]
    funext n
    induction n with
    | zero => simp [S, alt]
    | succ n hn => rw [S, Finset.sum_range_succ, alt_step _ _ _ (by omega), ← hn]; rfl

/-- One column with no colour on the left, and alternating binomials as `P`. -/
def doodle (A : Type*) [CommRing A] (m : ℕ) : Pic A :=
  ⟨fun _ _ => 0, fun _ k => if k = 0 then 1 else alt A m 0 k - alt A m 0 (k - 1)⟩

theorem doodle_P (m p : ℕ) : (doodle A m).P p = alt A m 0 := by
  funext q
  induction q with
  | zero => simp [Pic.P, doodle, alt]
  | succ q ih =>
    rw [Pic.P, Finset.sum_range_succ, show ∑ k ∈ range (q + 1), (doodle A m).h p k = alt A m 0 q from ih]
    simp [doodle]

/-- All sums with fewer than `j` row sums vanish. -/
def Row (j : ℕ) (v : St A) : Prop := ∀ a, ∀ i < j, v.p a i = 0 ∧ v.r a i = 0

theorem Row.child {j : ℕ} {v : St A} (h : Row (j + 1) v) (e f : ℕ) : Row j (v.child b e f) := by
  have ht : ∀ a, ∀ i < j + 1, v.t b e a i = 0 := by
    intro a i hi
    exact Finset.sum_eq_zero fun l _ => by rw [(h l i hi).1, (h l i hi).2, mul_zero, mul_zero, add_zero]
  intro a c hc
  have hu : ∀ i < j + 1, ∑ l ∈ range (a + 2), (kap b e l a : A) * v.p l i = 0 := fun i hi =>
    Finset.sum_eq_zero fun l _ => by rw [(h l i hi).1, mul_zero]
  constructor
  · change ∑ i ∈ range (c + 2), ((kap b f i c : A) * ∑ l ∈ range (a + 2), (kap b e l a : A) * v.p l i
      + (jap b f i c : A) * v.t b e a i) = 0
    refine Finset.sum_eq_zero fun i hi => ?_
    have hi := Finset.mem_range.1 hi
    rw [ht a i (by omega), mul_zero, add_zero, hu i (by omega), mul_zero]
  · change ∑ i ∈ range (c + 2), (kap b f i c : A) * v.t b e a i = 0
    refine Finset.sum_eq_zero fun i hi => ?_
    rw [ht a i (by have := Finset.mem_range.1 hi; omega), mul_zero]

theorem doodle_row (m : ℕ) : Row (m + 1) (st (doodle A m) 0 (m + 1)) := by
  have h0 : ∀ (F : ℕ → A) a, S^[a + 1] F 0 = 0 := fun F a => by rw [S_iter_succ]; simp [S]
  have hR : (doodle A m).R = fun _ _ => 0 := by funext p q; simp [Pic.R, doodle]
  intro a i hi
  constructor
  · cases a with
    | succ a => exact h0 _ a
    | zero =>
      change S^[i] ((doodle A m).P 0) (m + 1) = 0
      rw [doodle_P, alt_sum m i (by omega), alt, ite_eq_right (by omega), Nat.choose_eq_zero_of_lt (by omega)]
      simp
  · change S^[a] (fun l => S^[i] ((doodle A m).R l) (m + 1)) 0 = 0
    simp only [hR, Exc.S_zero]

theorem row_still (hb : 2 ≤ b) : ∀ (N : ℕ) (s : Pic A) (p q : ℕ), Row N (st s p q) → Still b s p q N := by
  intro N s p q h n
  have key : ∀ n ≤ N, ∀ x y, Inside b n p q x y → Row (N - n) (st (levels b s n) x y) := by
    intro n
    induction n with
    | zero =>
      intro _ x y hin
      obtain ⟨rfl, rfl⟩ : x = p ∧ y = q := by simpa [Inside] using hin
      exact h
    | succ n ih =>
      intro hn x y hin
      have h1 := ih (by omega) _ _ hin.parent
      rw [levels_succ, ← digits_eq b x, ← digits_eq b y,
        st_step (Nat.mod_lt _ (by omega)) (Nat.mod_lt _ (by omega))]
      rw [show N - n = (N - (n + 1)) + 1 by omega] at h1
      exact h1.child _ _
  intro hn x y hin
  have h1 := key n (by omega) x y hin
  have h2 := (h1 0 0 (by omega)).1
  refine ⟨h2, fun e _ => ?_⟩
  rw [T_st, h2, (h1 0 0 (by omega)).2, (h1 1 0 (by omega)).1]; ring

/-- **Corollary 6.3, second part.**  For every row `q`, every `b` and every ring of colours there is a doodle
with top edge `1` whose cell in row `q` gets no line during `q` levels. -/
theorem sharp (A : Type*) [CommRing A] (hb : 2 ≤ b) (q : ℕ) :
    ∃ s : Pic A, s.h 0 0 = 1 ∧ Empty b s 0 q q := by
  cases q with
  | zero =>
    refine ⟨doodle A 0, by simp [doodle], ?_⟩
    rw [empty_iff hb]; intro n hn; omega
  | succ m =>
    exact ⟨doodle A m, by simp [doodle], (empty_iff hb _ _ _ _).2 (row_still hb _ _ _ _ (doodle_row m))⟩

/-! ### Corollary 6.4 -/

/-- The value of `f_n + 1/(e_n + 1/(f_{n-1} + ... + 1/(f_1 + 1/(e_1 + 1))))`. -/
def fraction (ds : List (ℕ × ℕ)) : ℚ := ds.foldl (fun z d => d.2 + 1 / (d.1 + 1 / z)) 1

/-- `P` and `R` over the integers. -/
def pair (ds : List (ℕ × ℕ)) : ℕ × ℕ := ds.foldl (fun z d => (z.1 + d.2 * (z.2 + d.1 * z.1), z.2 + d.1 * z.1)) (1, 1)

theorem pair_spec (ds : List (ℕ × ℕ)) : 0 < (pair ds).1 ∧ 0 < (pair ds).2 ∧
    (pair ds).1.Coprime (pair ds).2 ∧ fraction ds = (pair ds).1 / (pair ds).2 := by
  induction ds using List.reverseRecOn with
  | nil => simp [pair, fraction]
  | append_singleton ds d ih =>
    obtain ⟨h1, h2, h3, h4⟩ := ih
    have e : pair (ds ++ [d]) = ((pair ds).1 + d.2 * ((pair ds).2 + d.1 * (pair ds).1),
        (pair ds).2 + d.1 * (pair ds).1) := by simp [pair, List.foldl_append]
    have e' : fraction (ds ++ [d]) = d.2 + 1 / (d.1 + 1 / fraction ds) := by simp [fraction, List.foldl_append]
    rw [e, e', h4]
    generalize (pair ds).1 = P at *
    generalize (pair ds).2 = R at *
    refine ⟨by positivity, by positivity, ?_, ?_⟩
    · rw [Nat.coprime_add_mul_right_left]
      exact (Nat.coprime_add_mul_right_right P R d.1).2 h3
    · have p1 : (0 : ℚ) < P := by exact_mod_cast h1
      have p2 : (0 : ℚ) < R := by exact_mod_cast h2
      have p3 : (0 : ℚ) < R + d.1 * P := by positivity
      push_cast
      field_simp
      ring

theorem fraction_num (ds : List (ℕ × ℕ)) : (fraction ds).num = (pair ds).1 := by
  obtain ⟨-, h2, h3, h4⟩ := pair_spec ds
  rw [h4]
  exact Rat.num_div_eq_of_coprime (by exact_mod_cast h2) (by simpa using h3)

theorem pair_blank (h1 : (b : A) = 1) (ds : List (ℕ × ℕ)) (hd : Digits b ds) :
    (levels b (blank A) ds.length).P (goX b 0 ds) (goY b 0 ds) = (pair ds).1 ∧
    (levels b (blank A) ds.length).R (goX b 0 ds) (goY b 0 ds) = (pair ds).2 := by
  induction ds using List.reverseRecOn with
  | nil => simp [pair, goX, goY, blank, Pic.P, Pic.R]
  | append_singleton ds d ih =>
    obtain ⟨hP, hR⟩ := ih fun z hz => hd z (by simp [hz])
    obtain ⟨he, hf⟩ := hd d (by simp)
    have e : pair (ds ++ [d]) = ((pair ds).1 + d.2 * ((pair ds).2 + d.1 * (pair ds).1),
        (pair ds).2 + d.1 * (pair ds).1) := by simp [pair, List.foldl_append]
    rw [List.length_append, List.length_singleton, levels_succ, goX_append, goY_append, e]
    change (step b _).P (b * _ + d.1) (b * _ + d.2) = _ ∧ (step b _).R (b * _ + d.1) (b * _ + d.2) = _
    rw [P_step he hf, R_step he hf, T, hP, hR, h1]
    push_cast
    exact ⟨by ring, by ring⟩

/-- **Corollary 6.4.**  Let `m ∣ b - 1`.  In the cell of the blank page with digits `ds` the next vertical
lines have as colour the numerator of the continued fraction `fraction ds`. -/
theorem continued_fraction {m : ℕ} (hb : 2 ≤ b) (hm : m ∣ b - 1) (ds : List (ℕ × ℕ)) (hd : Digits b ds)
    (e f : ℕ) (h0 : 0 < e) (he : e < b) (hf : f < b) :
    (levels b (blank (ZMod m)) (ds.length + 1)).v (b * goX b 0 ds + e) (b * goY b 0 ds + f)
      = ((fraction ds).num : ZMod m) := by
  have h1 : (b : ZMod m) = 1 := by
    have := (ZMod.natCast_eq_zero_iff (b - 1) m).2 hm
    rw [Nat.cast_sub (by omega), Nat.cast_one] at this
    linear_combination this
  rw [levels_succ, v_step_pos he (by omega) hf, (pair_blank h1 ds hd).1, fraction_num]
  simp
end Waiting
end Conant
#print axioms Conant.Waiting.line_within
#print axioms Conant.Waiting.sharp
#print axioms Conant.Waiting.continued_fraction
