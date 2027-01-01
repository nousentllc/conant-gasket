import ConantGasket.Rule

/-!
# Theorem 6.2: no bubbles when a prime of `m` does not divide `b`

Colours in a field `K` in which `b ≠ 0`.  From a blank page no cell ever becomes a bubble.  If
moreover `b ≠ 1` in `K`, then for an arbitrary doodle a cell is not a bubble as soon as the piece of
the top edge above it is coloured.
-/

open Finset

namespace Conant

variable {A : Type*} [CommRing A]

/-- One-variable strict sum. -/
def S (F : ℕ → A) (q : ℕ) : A := ∑ k ∈ range q, F k

theorem S_iter_succ (F : ℕ → A) (j : ℕ) : S^[j + 1] F = S (S^[j] F) :=
  Function.iterate_succ_apply' _ _ _

theorem S_add (F G : ℕ → A) : S (F + G) = S F + S G := by
  funext q; simp [S, Finset.sum_add_distrib]

theorem S_smul (c : A) (F : ℕ → A) : S (c • F) = c • S F := by
  funext q; simp [S, Finset.mul_sum]

theorem S_iter_add (F G : ℕ → A) (j : ℕ) : S^[j] (F + G) = S^[j] F + S^[j] G := by
  induction j with
  | zero => rfl
  | succ j ih => rw [S_iter_succ, ih, S_add, ← S_iter_succ, ← S_iter_succ]

theorem S_iter_smul (c : A) (F : ℕ → A) (j : ℕ) : S^[j] (c • F) = c • S^[j] F := by
  induction j with
  | zero => rfl
  | succ j ih => rw [S_iter_succ, ih, S_smul, ← S_iter_succ]

/-- The function on fine rows that is `c f * F k` in row `b k + f`. -/
def fine (b : ℕ) (c : ℕ → A) (F : ℕ → A) (y : ℕ) : A := c (y % b) * F (y / b)

/-- **Lemma 2.2 (a)**, existence form: iterated sums over fine rows are combinations of iterated
sums over old rows; the leading coefficient is `(∑ c) * b ^ (j - 1)`. -/
theorem S_iter_fine {b : ℕ} (hb : 0 < b) (c : ℕ → A) (j : ℕ) :
    ∃ d : ℕ → ℕ → A, (∀ f, d j f = if j = 0 then c f else (∑ i ∈ range b, c i) * (b : A) ^ (j - 1)) ∧
      ∀ F : ℕ → A, ∀ q f, f < b →
        S^[j] (fine b c F) (b * q + f) = ∑ i ∈ range (j + 1), d i f * S^[i] F q := by
  induction j with
  | zero =>
    refine ⟨fun _ => c, by simp, fun F q f hf => ?_⟩
    simp [fine, Nat.mod_eq_of_lt hf, Nat.mul_add_div hb, Nat.div_eq_of_lt hf]
  | succ j ih =>
    obtain ⟨d, hd, H⟩ := ih
    refine ⟨fun i f => (if i = 0 then 0 else ∑ g ∈ range b, d (i - 1) g)
      + (if i = j + 1 then 0 else ∑ g ∈ range f, d i g), fun f => ?_, fun F q f hf => ?_⟩
    · simp only [Nat.succ_ne_zero, ite_false, ite_true, add_zero, Nat.add_sub_cancel, hd]
      by_cases hj : j = 0
      · subst hj; simp
      · obtain ⟨i, rfl⟩ : ∃ i, j = i + 1 := ⟨j - 1, by omega⟩
        simp [pow_succ]; ring
    · rw [S_iter_succ, S, sum_blocks]
      have h1 : ∀ k, ∑ i ∈ range b, S^[j] (fine b c F) (b * k + i)
          = ∑ i ∈ range (j + 1), (∑ g ∈ range b, d i g) * S^[i] F k := by
        intro k
        rw [Finset.sum_congr rfl (fun g hg => H F k g (Finset.mem_range.1 hg)), Finset.sum_comm]
        simp [Finset.sum_mul]
      have h2 : ∑ i ∈ range f, S^[j] (fine b c F) (b * q + i)
          = ∑ i ∈ range (j + 1), (∑ g ∈ range f, d i g) * S^[i] F q := by
        rw [Finset.sum_congr rfl (fun g hg => H F q g ((Finset.mem_range.1 hg).trans hf)),
          Finset.sum_comm]
        simp [Finset.sum_mul]
      simp only [h1, h2]
      rw [Finset.sum_comm]
      simp only [← Finset.mul_sum, add_mul, Finset.sum_add_distrib]
      congr 1
      · rw [Finset.sum_range_succ' _ (j + 1)]
        simp [S_iter_succ, S]
      · rw [Finset.sum_range_succ _ (j + 1)]
        simp only [ite_true, zero_mul, add_zero]
        refine Finset.sum_congr rfl fun i hi => ?_
        rw [if_neg (by have := Finset.mem_range.1 hi; omega)]

/-- If all iterated strict sums of `F` vanish at `q`, then `F` vanishes up to `q`. -/
theorem zero_of_sums {F : ℕ → A} : ∀ {q : ℕ}, (∀ j, S^[j] F q = 0) → ∀ k ≤ q, F k = 0 := by
  intro q
  induction q with
  | zero => intro h k hk; obtain rfl : k = 0 := by omega
            exact h 0
  | succ q ih =>
    intro h k hk
    have big : ∀ j, q < j → S^[j] F q = 0 := by
      have : ∀ q j, q < j → S^[j] F q = 0 := by
        intro q
        induction q with
        | zero =>
          intro j hj; obtain ⟨i, rfl⟩ : ∃ i, j = i + 1 := ⟨j - 1, by omega⟩
          simp [S_iter_succ, S]
        | succ q ih' =>
          intro j hj; obtain ⟨i, rfl⟩ : ∃ i, j = i + 1 := ⟨j - 1, by omega⟩
          have e : S^[i + 1] F (q + 1) = S^[i + 1] F q + S^[i] F q := by
            simp [S_iter_succ, S, Finset.sum_range_succ]
          rw [e, ih' _ (by omega), ih' _ (by omega), add_zero]
      exact this q
    have down : ∀ n j, q < j + n → S^[j] F q = 0 := by
      intro n
      induction n with
      | zero => intro j hj; exact big j (by omega)
      | succ n ih' =>
        intro j hj
        have e : S^[j + 1] F (q + 1) = S^[j + 1] F q + S^[j] F q := by
          simp [S_iter_succ, S, Finset.sum_range_succ]
        rw [h (j + 1), ih' (j + 1) (by omega), zero_add] at e
        exact e.symm
    rcases Nat.lt_or_ge k (q + 1) with hk' | hk'
    · exact ih (fun j => down (q + 1) j (by omega)) k (by omega)
    · have : k = q + 1 := by omega
      subst this; exact h 0

/-- Column `p` of `P'` in terms of functions on the old rows. -/
theorem P_step_fine {b e : ℕ} (he : e < b) (s : Pic A) (p : ℕ) :
    (step b s).P (b * p + e) = fine b (fun _ => 1) (s.P p)
      + (((b : A) - 1) • fine b (fun _ => 1) (S (T b s e p)) + fine b (fun f => (f : A)) (T b s e p)) := by
  have hb : 0 < b := by omega
  funext y
  have hy := Nat.mod_lt y hb
  conv_lhs => rw [← digits_eq b y, P_step he hy]
  simp [fine, Y, S]; ring

/-- In a quiet cell all iterated row sums of `P` and `T_e` vanish. -/
theorem Quiet.sums {K : Type*} [Field K] {b : ℕ} (hb : 2 ≤ b) (h0 : (b : K) ≠ 0) (h1 : (b : K) - 1 ≠ 0)
    (j : ℕ) : ∀ {s : Pic K} {p q : ℕ}, Quiet b s p q →
      ∀ i ≤ j, S^[i] (s.P p) q = 0 ∧ ∀ e < b, S^[i] (T b s e p) q = 0 := by
  induction j with
  | zero =>
    intro s p q h i hi
    obtain rfl : i = 0 := by omega
    exact h 0 p q (inside_zero b p q)
  | succ j ih =>
    intro s p q h
    have here := ih h
    have hT : ∀ e < b, S^[j + 1] (T b s e p) q = 0 := by
      intro e he
      have hch : Quiet b (step b s) (b * p + e) (b * q + 0) :=
        h.inside ((inside_zero b p q).child he (by omega))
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

/-- **Theorem 6.2, second part.**  Colours in a field where `b ≠ 0, 1`; arbitrary doodle.  A cell
whose piece of the top edge is coloured is never a bubble. -/
theorem not_bubble_of_top {K : Type*} [Field K] {b : ℕ} (hb : 2 ≤ b) (h0 : (b : K) ≠ 0)
    (h1 : (b : K) - 1 ≠ 0) (s : Pic K) (p q : ℕ) (htop : s.h p 0 ≠ 0) : ¬ Bubble b s p q := by
  rw [bubble_iff_quiet hb]
  intro h
  have := zero_of_sums (F := s.P p) (q := q) (fun j => ((Quiet.sums hb h0 h1 j h) j le_rfl).1) 0 (by omega)
  exact htop (by simpa [Pic.P] using this)

theorem blank_top (b : ℕ) (hb : 0 < b) (n x : ℕ) : (levels b (blank A) n).h x 0 = 1 := by
  induction n generalizing x with
  | zero => simp [blank]
  | succ n ih => rw [levels_succ]; simp [step, ih]

/-- When `b = 1` in the ring, `R' = R + e P` and `P' = P + f R'`: nothing is ever lost. -/
theorem alive_of_one {K : Type*} [Field K] {b : ℕ} (hb : 0 < b) (h1 : (b : K) = 1) (n x y : ℕ) :
    ¬ ((levels b (blank K) n).P x y = 0 ∧ (levels b (blank K) n).R x y = 0) := by
  induction n generalizing x y with
  | zero =>
    rintro ⟨h, -⟩
    simp [blank, Pic.P] at h
  | succ n ih =>
    rintro ⟨hP, hR⟩
    have hx := Nat.mod_lt x hb
    have hy := Nat.mod_lt y hb
    rw [levels_succ, ← digits_eq b x, ← digits_eq b y] at hP hR
    rw [R_step hx hy] at hR
    rw [P_step hx hy, hR, h1] at hP
    have hP' : (levels b (blank K) n).P (x / b) (y / b) = 0 := by simpa using hP
    refine ih _ _ ⟨hP', ?_⟩
    simpa [T, h1, hP'] using hR

/-- **Theorem 6.2.**  Colours in a field in which `b ≠ 0`.  A blank page never produces a bubble. -/
theorem no_bubble_blank {K : Type*} [Field K] {b : ℕ} (hb : 2 ≤ b) (h0 : (b : K) ≠ 0) (n p q : ℕ) :
    ¬ Bubble b (levels b (blank K) n) p q := by
  by_cases h1 : (b : K) = 1
  · rw [bubble_iff_quiet hb]
    intro h
    obtain ⟨hP, hT⟩ := h 0 p q (inside_zero b p q)
    refine alive_of_one (by omega) h1 n p q ⟨hP, ?_⟩
    simpa [T, h1] using hT 0 (by omega)
  · refine not_bubble_of_top hb h0 (sub_ne_zero.2 h1) _ p q ?_
    rw [blank_top b (by omega)]; exact one_ne_zero

/-- **Theorem 6.2 for `m` colours**: if some prime `ℓ` divides `m` but not `b`, a blank page never
produces a bubble. -/
theorem no_bubble_of_prime {b m ℓ : ℕ} (hb : 2 ≤ b) (hℓ : ℓ.Prime) (hm : ℓ ∣ m) (hn : ¬ ℓ ∣ b)
    (n p q : ℕ) : ¬ Bubble b (levels b (blank (ZMod m)) n) p q := by
  have := Fact.mk hℓ
  intro h
  have := h.map (ZMod.castHom hm (ZMod ℓ))
  rw [← levels_map, blank_map] at this
  exact no_bubble_blank hb (by rwa [Ne, ZMod.natCast_eq_zero_iff]) n p q this

/-- With integer colours no cell of the blank page is ever a bubble. -/
theorem no_bubble_int {b : ℕ} (hb : 2 ≤ b) (n p q : ℕ) :
    ¬ Bubble b (levels b (blank ℤ) n) p q := by
  intro h
  have := h.map (Int.castRingHom ℚ)
  rw [← levels_map, blank_map] at this
  exact no_bubble_blank hb (by positivity) n p q this

end Conant
