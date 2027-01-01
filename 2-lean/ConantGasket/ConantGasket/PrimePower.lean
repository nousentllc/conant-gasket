import ConantGasket.Transfer
import ConantGasket.Graft

/-!
# Theorem 6.8, first case: any number `m` of colours whose primes divide `b` and `b (b-1) / 2`

`St` is a module over the ring of colours and `St.child` is linear, for arbitrary (not only drawn)
collections of sums.  Let `n` divide `b` and `b (b-1) / 2`.  The three digit pairs
`(0,1), (2,1), (0,0)` kill all sums of order at most `1` modulo `n`, further digits `(0,0)` kill the
higher orders, and iterating this `k` times kills everything that matters modulo `n ^ k`.
-/

open Finset

namespace Conant

variable {A : Type*} [CommRing A]

namespace St

/-- Reduce along a ring homomorphism. -/
def map {B : Type*} [CommRing B] (φ : A →+* B) (v : St A) : St B :=
  ⟨fun a c => φ (v.p a c), fun a c => φ (v.r a c)⟩

theorem child_map {B : Type*} [CommRing B] (φ : A →+* B) (b e f : ℕ) (v : St A) :
    (v.map φ).child b e f = (v.child b e f).map φ := by
  ext a c <;> simp [child, map, t]

/-- `x • u + w`. -/
def lin (x : A) (u w : St A) : St A :=
  ⟨fun a c => x * u.p a c + w.p a c, fun a c => x * u.r a c + w.r a c⟩

theorem t_lin (b e : ℕ) (x : A) (u w : St A) (a c : ℕ) :
    (lin x u w).t b e a c = x * u.t b e a c + w.t b e a c := by
  simp only [t, lin, Finset.mul_sum, ← Finset.sum_add_distrib]
  exact Finset.sum_congr rfl fun i _ => by ring

theorem child_lin (b e f : ℕ) (x : A) (u w : St A) :
    (lin x u w).child b e f = lin x (u.child b e f) (w.child b e f) := by
  ext a c
  · simp only [child, t_lin]
    simp only [lin, Finset.mul_sum, ← Finset.sum_add_distrib]
    refine Finset.sum_congr rfl fun i _ => ?_
    simp only [mul_add, Finset.sum_add_distrib, Finset.mul_sum]
    have : ∀ l, (kap b f i c : A) * ((kap b e l a : A) * (x * u.p l i))
        = x * ((kap b f i c : A) * ((kap b e l a : A) * u.p l i)) := fun l => by ring
    simp only [this]; ring
  · simp only [child, t_lin]
    simp only [lin, Finset.mul_sum, ← Finset.sum_add_distrib]
    exact Finset.sum_congr rfl fun i _ => by ring

/-- The state carried along an address. -/
noncomputable def go (b : ℕ) (ds : List (ℕ × ℕ)) (v : St A) : St A :=
  ds.foldl (fun v d => v.child b d.1 d.2) v

theorem go_append (b : ℕ) (d₁ d₂ : List (ℕ × ℕ)) (v : St A) :
    v.go b (d₁ ++ d₂) = (v.go b d₁).go b d₂ := List.foldl_append ..

theorem go_lin (b : ℕ) (ds : List (ℕ × ℕ)) (x : A) (u w : St A) :
    (lin x u w).go b ds = lin x (u.go b ds) (w.go b ds) := by
  induction ds generalizing u w with
  | nil => rfl
  | cons d ds ih => simp only [go, List.foldl_cons, child_lin]; exact ih _ _

theorem go_map {B : Type*} [CommRing B] (φ : A →+* B) (b : ℕ) (ds : List (ℕ × ℕ)) (v : St A) :
    (v.map φ).go b ds = (v.go b ds).map φ := by
  induction ds generalizing v with
  | nil => rfl
  | cons d ds ih => simp only [go, List.foldl_cons, child_map]; exact ih _

/-- All sums of order at most `N` vanish. -/
def Low (N : ℕ) (v : St A) : Prop := ∀ a ≤ N, ∀ c ≤ N, v.p a c = 0 ∧ v.r a c = 0

/-- If the coefficients that lead from orders above `N` to orders at most `N'` vanish, a cell with
`Low N` has children with `Low N'`. -/
theorem Low.child' {N N' b : ℕ} {v : St A} (h : Low N v)
    (hk : ∀ e i j, N < i → j ≤ N' → (kap b e i j : A) = 0)
    (hj : ∀ e i j, N < i → j ≤ N' → (jap b e i j : A) = 0) (e f : ℕ) : Low N' (v.child b e f) := by
  have ht : ∀ a ≤ N', ∀ c ≤ N, v.t b e a c = 0 := by
    intro a ha c hc
    refine Finset.sum_eq_zero fun i _ => ?_
    by_cases hi : i ≤ N
    · simp [(h i hi c hc).1, (h i hi c hc).2]
    · rw [hk e i a (by omega) ha, hj e i a (by omega) ha]; ring
  intro a ha c hc
  constructor
  · change (∑ i ∈ range (c + 2), _ : A) = 0
    refine Finset.sum_eq_zero fun i _ => ?_
    by_cases hi : i ≤ N
    · rw [ht a ha i hi, Finset.sum_eq_zero (s := range (a + 2))]
      · ring
      intro l _
      by_cases hl : l ≤ N
      · simp [(h l hl i hi).1]
      · rw [hk e l a (by omega) ha]; ring
    · rw [hk f i c (by omega) hc, hj f i c (by omega) hc]; ring
  · change (∑ i ∈ range (c + 2), _ : A) = 0
    refine Finset.sum_eq_zero fun i _ => ?_
    by_cases hi : i ≤ N
    · rw [ht a ha i hi]; ring
    · rw [hk f i c (by omega) hc]; ring

/-- **Lemma 2.3**: modulo `n ^ k`, `n ∣ b`, the sums of order at most `N` are closed if `N ≥ k`. -/
theorem Low.child {n k N b : ℕ} (hn : n ∣ b) (h0 : (n : A) ^ k = 0) (hN : k ≤ N) {v : St A}
    (h : Low N v) (e f : ℕ) : Low N (v.child b e f) := by
  have z : ∀ (w : ℕ) (x : ℤ), k ≤ w → (n : ℤ) ^ w ∣ x → (x : A) = 0 := by
    rintro w x hw ⟨y, rfl⟩
    obtain ⟨d, rfl⟩ := Nat.exists_eq_add_of_le hw
    push_cast; rw [pow_add, h0]; ring
  have hk : ∀ e i j, N < i → j ≤ N + 1 → (kap b e i j : A) = 0 := fun e i j hi hj =>
    z _ _ (by omega) (pow_dvd_kap hn e i j)
  refine h.child' (fun e i j hi hj => hk e i j hi (by omega)) (fun e i j hi hj => ?_) e f
  have h2 : (kap b e (i - 1) j : A) = 0 := z _ _ (by omega) (pow_dvd_kap hn e (i - 1) j)
  rw [jap]; push_cast
  rw [hk e i (j + 1) hi (by omega)]
  split_ifs <;> simp [h2]

theorem Low.go {n k N b : ℕ} (hn : n ∣ b) (h0 : (n : A) ^ k = 0) (hN : k ≤ N) {v : St A}
    (h : Low N v) (ds : List (ℕ × ℕ)) : Low N (v.go b ds) := by
  induction ds generalizing v with
  | nil => exact h
  | cons d ds ih => exact ih (h.child hn h0 hN d.1 d.2)

end St

/-! ### Small coefficients -/

theorem kap_zero_left (b e j : ℕ) : kap b e 0 j = e.choose j := by
  rw [kap, pow_zero, mul_one, Polynomial.coeff_one_add_X_pow]

theorem kap_one (b e j : ℕ) : kap b e 1 j = (e + b).choose j - e.choose j := by
  have : ((1 + Polynomial.X) ^ e * Qp b ^ 1 : Polynomial ℤ)
      = (1 + Polynomial.X) ^ (e + b) - (1 + Polynomial.X) ^ e := by rw [Qp]; ring
  rw [kap, this, Polynomial.coeff_sub, Polynomial.coeff_one_add_X_pow, Polynomial.coeff_one_add_X_pow]

theorem kap_two (b e j : ℕ) :
    kap b e 2 j = (e + 2 * b).choose j - 2 * (e + b).choose j + e.choose j := by
  have : ((1 + Polynomial.X) ^ e * Qp b ^ 2 : Polynomial ℤ)
      = (1 + Polynomial.X) ^ (e + 2 * b) - Polynomial.C 2 * (1 + Polynomial.X) ^ (e + b)
        + (1 + Polynomial.X) ^ e := by rw [Qp]; simp; ring
  rw [kap, this, Polynomial.coeff_add, Polynomial.coeff_sub, Polynomial.coeff_C_mul,
    Polynomial.coeff_one_add_X_pow, Polynomial.coeff_one_add_X_pow, Polynomial.coeff_one_add_X_pow]

/-! ### Low orders when `b = b (b-1) / 2 = 0` in the ring -/

/-- If `n` divides `b` and `b (b-1) / 2`, an order `j` needs modulo `n` only orders `i ≤ j / 3`. -/
theorem kap_mod {n b : ℕ} (h1 : n ∣ b) (h2 : n ∣ b.choose 2) (hA : (n : A) = 0) (e : ℕ) {i j : ℕ}
    (h : j < 3 * i) : (kap b e i j : A) = 0 := by
  have h3 : Tr (n : ℤ) 3 (Qp b) := by
    intro j hj
    rw [coeff_Qp]
    interval_cases j
    · simp
    · simpa using (Int.natCast_dvd_natCast.2 h1)
    · simpa using (Int.natCast_dvd_natCast.2 h2)
  obtain ⟨y, hy⟩ := h3.kap e i j h
  rw [hy]; push_cast; rw [hA, zero_mul]

namespace St

variable {n b : ℕ}

theorem Low.up {N : ℕ} (h1 : n ∣ b) (h2 : n ∣ b.choose 2) (hA : (n : A) = 0) (hN : 1 ≤ N) {v : St A}
    (h : Low N v) (e f : ℕ) : Low (N + 1) (v.child b e f) := by
  refine h.child' (fun e i j hi hj => kap_mod h1 h2 hA e (by omega)) (fun e i j hi hj => ?_) e f
  rw [jap, ite_eq_right (by omega)]; push_cast
  rw [kap_mod h1 h2 hA e (by omega), kap_mod h1 h2 hA e (by omega), sub_zero]

/-- The eight sums of order at most `1`, one level down. -/
theorem low_child (h1 : n ∣ b) (h2 : n ∣ b.choose 2) (hA : (n : A) = 0) (e f : ℕ) (v : St A) :
    let t0 := fun c => v.r 0 c + e * v.p 0 c - v.p 1 c
    let t1 := fun c => e * v.r 0 c + (e.choose 2 : ℕ) * v.p 0 c - e * v.p 1 c
    let w := v.child b e f
    w.r 0 0 = t0 0 ∧ w.r 0 1 = f * t0 0 ∧ w.r 1 0 = t1 0 ∧ w.r 1 1 = f * t1 0 ∧
    w.p 0 0 = v.p 0 0 + f * t0 0 - t0 1 ∧ w.p 0 1 = f * v.p 0 0 + (f.choose 2 : ℕ) * t0 0 - f * t0 1 ∧
    w.p 1 0 = e * v.p 0 0 + f * t1 0 - t1 1 ∧
    w.p 1 1 = f * (e * v.p 0 0) + (f.choose 2 : ℕ) * t1 0 - f * t1 1 := by
  have b0 : (b : A) = 0 := by obtain ⟨y, rfl⟩ := h1; push_cast; rw [hA, zero_mul]
  have K : ∀ e i j, j < 3 * i → (kap b e i j : A) = 0 := fun e i j h => kap_mod h1 h2 hA e h
  have k0 : ∀ e j, (kap b e 0 j : A) = (e.choose j : ℕ) := fun e j => by rw [kap_zero_left]; push_cast; rfl
  have J0 : ∀ e j, (jap b e 0 j : A) = (e.choose (j + 1) : ℕ) := fun e j => by
    rw [jap, ite_eq_left rfl, sub_zero, k0]
  have J1 : ∀ e j, j ≤ 1 → (jap b e 1 j : A) = - (e.choose j : ℕ) := fun e j hj => by
    rw [jap, ite_eq_right one_ne_zero]; push_cast; rw [K _ _ _ (by omega), k0, zero_sub]
  have J2 : ∀ e j, j ≤ 1 → (jap b e 2 j : A) = 0 := fun e j hj => by
    rw [jap, ite_eq_right two_ne_zero]; push_cast; rw [K _ _ _ (by omega), K _ _ _ (by omega), sub_zero]
  have k1 : ∀ e j, j ≤ 1 → (kap b e 1 j : A) = 0 := fun e j hj => K _ _ _ (by omega)
  have k2 : ∀ e j, j ≤ 1 → (kap b e 2 j : A) = 0 := fun e j hj => K _ _ _ (by omega)
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_⟩ <;>
    simp [child, t, Finset.sum_range_succ, k0, J0, J1, J2, k1, k2] <;> ring

/-- `(0,1), (2,1), (0,0)` kill every sum of order at most `1`. -/
theorem low_one (h1 : n ∣ b) (h2 : n ∣ b.choose 2) (hA : (n : A) = 0) (v : St A) :
    Low 1 (v.go b [(0, 1), (2, 1), (0, 0)]) := by
  obtain ⟨a1, a2, a3, a4, a5, a6, a7, a8⟩ := low_child h1 h2 hA 0 1 v
  obtain ⟨b1, b2, b3, b4, b5, b6, b7, b8⟩ := low_child h1 h2 hA 2 1 (v.child b 0 1)
  obtain ⟨c1, c2, c3, c4, c5, c6, c7, c8⟩ := low_child h1 h2 hA 0 0 ((v.child b 0 1).child b 2 1)
  dsimp only at a1 a2 a3 a4 a5 a6 a7 a8 b1 b2 b3 b4 b5 b6 b7 b8 c1 c2 c3 c4 c5 c6 c7 c8
  simp only [a1, a2, a5, a6, a7, a8] at b1 b2 b3 b4 b5 b6 b7 b8
  simp only [b1, b2, b5, b6, b7, b8] at c1 c2 c3 c4 c5 c6 c7 c8
  have e12 : Nat.choose 1 2 = 0 := rfl
  have e02 : Nat.choose 0 2 = 0 := rfl
  have e22 : Nat.choose 2 2 = 1 := rfl
  intro a ha c hc
  change (((v.child b 0 1).child b 2 1).child b 0 0).p a c = 0
    ∧ (((v.child b 0 1).child b 2 1).child b 0 0).r a c = 0
  interval_cases a <;> interval_cases c <;>
    simp only [c1, c2, c3, c4, c5, c6, c7, c8, e12, e02, e22] <;> push_cast <;> constructor <;> ring

/-- The address that kills all orders up to `N + 1` modulo `n`. -/
def word (N : ℕ) : List (ℕ × ℕ) := [(0, 1), (2, 1), (0, 0)] ++ List.replicate N (0, 0)

theorem low_word (h1 : n ∣ b) (h2 : n ∣ b.choose 2) (hA : (n : A) = 0) (v : St A) (N : ℕ) :
    Low (N + 1) (v.go b (word N)) := by
  induction N with
  | zero => simpa [word] using low_one h1 h2 hA v
  | succ N ih =>
    have : word (N + 1) = word N ++ [(0, 0)] := by
      simp [word, List.replicate_succ']
    rw [this, go_append]
    exact ih.up h1 h2 hA (by omega) 0 0

/-- If `ψ y = 0` only for multiples `y` of `x`, the low entries that vanish under `ψ` can be divided. -/
theorem Low.divide_hom {B : Type*} [CommRing B] (ψ : A →+* B) {N : ℕ} (x : A)
    (key : ∀ y, ψ y = 0 → ∃ z, y = x * z) {v : St A} (h : Low N (v.map ψ)) :
    ∃ u w : St A, v = lin x u w ∧ Low N w := by
  classical
  choose! g hg using key
  let u : St A := ⟨fun a c => if a ≤ N ∧ c ≤ N then g (v.p a c) else 0,
    fun a c => if a ≤ N ∧ c ≤ N then g (v.r a c) else 0⟩
  refine ⟨u, ⟨fun a c => v.p a c - x * u.p a c, fun a c => v.r a c - x * u.r a c⟩, ?_, ?_⟩
  · ext a c <;> simp [lin]
  · intro a ha c hc
    have := h a ha c hc
    simp only [u, ha, hc, and_self, ite_true]
    exact ⟨sub_eq_zero.2 (hg _ this.1), sub_eq_zero.2 (hg _ this.2)⟩

/-- Entries that vanish modulo `x` are multiples of `x`. -/
theorem Low.divide {N : ℕ} (x : A) {v : St A} (h : Low N (v.map (Ideal.Quotient.mk (Ideal.span {x})))) :
    ∃ u w : St A, v = lin x u w ∧ Low N w :=
  h.divide_hom _ x fun y hy => by
    rw [Ideal.Quotient.eq_zero_iff_mem, Ideal.mem_span_singleton] at hy; exact hy

/-- After `i` copies of the word every sum of order at most `N` is a multiple of `n ^ i`. -/
theorem low_iterate (h1 : n ∣ b) (h2 : n ∣ b.choose 2) {k N : ℕ} (h0 : (n : A) ^ k = 0) (hN : k ≤ N)
    (v : St A) (i : ℕ) : ∃ u w : St A,
      v.go b ((List.replicate i (word N)).flatten) = lin ((n : A) ^ i) u w ∧ Low N w := by
  induction i with
  | zero => exact ⟨v, ⟨fun _ _ => 0, fun _ _ => 0⟩, by ext <;> simp [lin, go], fun _ _ _ _ => ⟨rfl, rfl⟩⟩
  | succ i ih =>
    obtain ⟨u, w, h, hw⟩ := ih
    have hq : ((n : ℕ) : A ⧸ Ideal.span {(n : A)}) = 0 := by
      rw [← map_natCast (Ideal.Quotient.mk (Ideal.span {(n : A)})), Ideal.Quotient.eq_zero_iff_mem]
      exact Ideal.mem_span_singleton_self _
    have hlow : Low N ((u.go b (word N)).map (Ideal.Quotient.mk (Ideal.span {(n : A)}))) := by
      rw [← go_map]
      exact fun a ha c hc => low_word h1 h2 hq _ N a (by omega) c (by omega)
    obtain ⟨u', w', hu, hw'⟩ := hlow.divide
    refine ⟨u', lin ((n : A) ^ i) w' (w.go b (word N)), ?_, ?_⟩
    · rw [List.replicate_succ', List.flatten_append, go_append, h, List.flatten_singleton, go_lin, hu]
      ext a c <;> simp only [lin] <;> ring
    · intro a ha c hc
      have h3 := hw.go h1 h0 hN (word N) a ha c hc
      have h4 := hw' a ha c hc
      simp [lin, h3.1, h3.2, h4.1, h4.2]

/-- **All sums that matter die** after `k` copies of the word. -/
theorem low_all (h1 : n ∣ b) (h2 : n ∣ b.choose 2) {k N : ℕ} (h0 : (n : A) ^ k = 0) (hN : k ≤ N)
    (v : St A) : Low N (v.go b ((List.replicate k (word N)).flatten)) := by
  obtain ⟨u, w, h, hw⟩ := low_iterate h1 h2 h0 hN v k
  rw [h, h0]
  intro a ha c hc
  simpa [lin] using hw a ha c hc

end St

/-! ### Back to pictures -/

theorem st_go {b : ℕ} (ds : List (ℕ × ℕ)) (hd : Digits b ds) (s : Pic A) (p q : ℕ) :
    st (levels b s ds.length) (goX b p ds) (goY b q ds) = (st s p q).go b ds := by
  induction ds generalizing s p q with
  | nil => rfl
  | cons d ds ih =>
    have h := ih (fun x hx => hd x (by simp [hx])) (step b s) (b * p + d.1) (b * q + d.2)
    rw [st_step (hd d (by simp)).1 (hd d (by simp)).2] at h
    rw [List.length_cons, Nat.add_comm, levels_add]
    exact h

theorem T_st (b : ℕ) (s : Pic A) (e p q : ℕ) :
    T b s e p q = (st s p q).r 0 0 + ((b : A) - 1) * (st s p q).p 1 0 + e * (st s p q).p 0 0 := rfl

/-- If the sums of order at most `N` vanish in a cell, `N ≥ k` and `N ≥ 1`, the cell is a bubble. -/
theorem bubble_of_low {n k N b : ℕ} (hb : 2 ≤ b) (hn : n ∣ b) (h0 : (n : A) ^ k = 0) (hN : k ≤ N)
    (h1 : 1 ≤ N) {s : Pic A} {p q : ℕ} (h : St.Low N (st s p q)) : Bubble b s p q := by
  refine (bubble_iff_quiet hb s p q).2 (quiet_of_invariant (fun s p q => St.Low N (st s p q)) ?_ ?_
    (by omega) h)
  · intro s p q h
    have h00 := h 0 (by omega) 0 (by omega)
    have h10 := h 1 h1 0 (by omega)
    refine ⟨h00.1, fun e _ => ?_⟩
    rw [T_st, h00.1, h00.2, h10.1]; ring
  · intro s p q e f he hf h
    rw [st_step he hf]; exact h.child hn h0 hN e f

/-- **Theorem 6.8, Case 1.**  Let `n` divide `b` and `b (b-1) / 2`, let `n` be nilpotent in the ring of
colours, and `b ≥ 3`.  Then a fixed address is a bubble in every cell of every doodle. -/
theorem universal_of_nilpotent {n k b : ℕ} (hb : 3 ≤ b) (h1 : n ∣ b) (h2 : n ∣ b.choose 2)
    (h0 : (n : A) ^ k = 0) : ∃ ds, Universal b A ds := by
  let ds := (List.replicate k (St.word (k + 1))).flatten
  have hw : ∀ N, Digits b (St.word N) := by
    intro N d hd
    simp only [St.word, List.mem_append, List.mem_cons, List.mem_replicate, List.not_mem_nil,
      or_false] at hd
    rcases hd with (rfl | rfl | rfl) | ⟨_, rfl⟩ <;> constructor <;> simp <;> omega
  have hd : Digits b ds := by
    intro d hd
    obtain ⟨l, hl, hdl⟩ := List.mem_flatten.1 hd
    obtain ⟨_, rfl⟩ := List.mem_replicate.1 hl
    exact hw _ d hdl
  refine ⟨ds, hd, fun s p q => bubble_of_low (by omega) h1 h0 (Nat.le_succ k) (by omega) ?_⟩
  rw [st_go ds hd]
  exact St.low_all h1 h2 h0 (Nat.le_succ k) _

end Conant
