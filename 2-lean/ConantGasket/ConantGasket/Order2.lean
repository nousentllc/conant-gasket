import ConantGasket.PrimePower

/-!
# The sums of order at most `2`, written out; Lemma 8.1

`t0 … cp2` write the law of motion `St.child` out for the orders `0, 1, 2`, for every `b` and every
ring of colours.  `bubble_z` is Lemma 8.1: deep inside a bubble `b² X²Y²P = 0`.
-/

open Finset

namespace Conant

variable {A : Type*} [CommRing A]

theorem kap_rec (b e i j : ℕ) : kap b e (i + 1) j
    = ∑ x ∈ HasAntidiagonal.antidiagonal j, kap b e i x.1 * (Qp b).coeff x.2 := by
  rw [kap, pow_succ, ← mul_assoc, Polynomial.coeff_mul]; rfl

section values
variable (b e : ℕ)

theorem k00 : kap b e 0 0 = 1 := by rw [kap_zero_left]; simp
theorem k01 : kap b e 0 1 = e := by rw [kap_zero_left]; simp
theorem k02 : kap b e 0 2 = e.choose 2 := kap_zero_left b e 2
theorem k03 : kap b e 0 3 = e.choose 3 := kap_zero_left b e 3
theorem k11 : kap b e 1 1 = b := by
  rw [kap_rec]; simp [Finset.Nat.antidiagonal_succ, coeff_Qp, k00]
theorem k12 : kap b e 1 2 = b.choose 2 + b * e := by
  rw [kap_rec]; simp [Finset.Nat.antidiagonal_succ, coeff_Qp, k00, k01]; ring
theorem k13 : kap b e 1 3 = b.choose 3 + b.choose 2 * e + b * e.choose 2 := by
  rw [kap_rec]; simp [Finset.Nat.antidiagonal_succ, coeff_Qp, k00, k01, k02]; ring
theorem k22 : kap b e 2 2 = b ^ 2 := by
  rw [kap_rec]; simp [Finset.Nat.antidiagonal_succ, coeff_Qp, k11, kap_eq_zero]; ring
theorem k23 : kap b e 2 3 = 2 * b * b.choose 2 + b ^ 2 * e := by
  rw [kap_rec]; simp [Finset.Nat.antidiagonal_succ, coeff_Qp, k11, k12, kap_eq_zero]; ring
theorem k33 : kap b e 3 3 = b ^ 3 := by
  rw [kap_rec]; simp [Finset.Nat.antidiagonal_succ, coeff_Qp, k22, kap_eq_zero]; ring

theorem j00 : jap b e 0 0 = e := by simp [jap, k01]
theorem j01 : jap b e 0 1 = e.choose 2 := by simp [jap, k02]
theorem j02 : jap b e 0 2 = e.choose 3 := by simp [jap, k03]
theorem j10 : jap b e 1 0 = b - 1 := by simp [jap, k11, k00]
theorem j11 : jap b e 1 1 = b.choose 2 + b * e - e := by simp [jap, k12, k01]
theorem j12 : jap b e 1 2 = b.choose 3 + b.choose 2 * e + b * e.choose 2 - e.choose 2 := by
  simp [jap, k13, k02]
theorem j21 : jap b e 2 1 = b ^ 2 - b := by simp [jap, k22, k11]
theorem j22 : jap b e 2 2 = 2 * b * b.choose 2 + b ^ 2 * e - (b.choose 2 + b * e) := by
  simp [jap, k23, k12]
theorem j32 : jap b e 3 2 = b ^ 3 - b ^ 2 := by simp [jap, k33, k22]
end values

namespace St
variable (b e f : ℕ) (v : St A)

/-- The refined sums `X^a Y^i P`, with `X` already on the fine grid. -/
noncomputable def u (b e : ℕ) (v : St A) (a i : ℕ) : A := ∑ l ∈ range (a + 2), (kap b e l a : A) * v.p l i

theorem t0 (c : ℕ) : v.t b e 0 c = v.r 0 c + e * v.p 0 c + (b - 1) * v.p 1 c := by
  simp [t, Finset.sum_range_succ, k00, j00, j10, kap_eq_zero]
theorem t1 (c : ℕ) : v.t b e 1 c = e * v.r 0 c + b * v.r 1 c + (e.choose 2 : ℕ) * v.p 0 c
    + ((b.choose 2 : ℕ) + b * e - e) * v.p 1 c + (b ^ 2 - b) * v.p 2 c := by
  simp [t, Finset.sum_range_succ, k01, k11, j01, j11, j21, kap_eq_zero]; ring
theorem t2 (c : ℕ) : v.t b e 2 c = (e.choose 2 : ℕ) * v.r 0 c + ((b.choose 2 : ℕ) + b * e) * v.r 1 c
    + b ^ 2 * v.r 2 c + (e.choose 3 : ℕ) * v.p 0 c
    + ((b.choose 3 : ℕ) + (b.choose 2 : ℕ) * e + b * (e.choose 2 : ℕ) - (e.choose 2 : ℕ)) * v.p 1 c
    + (2 * b * (b.choose 2 : ℕ) + b ^ 2 * e - ((b.choose 2 : ℕ) + b * e)) * v.p 2 c
    + (b ^ 3 - b ^ 2) * v.p 3 c := by
  simp [t, Finset.sum_range_succ, k02, k12, k22, j02, j12, j22, j32, kap_eq_zero]; ring
theorem u0 (i : ℕ) : v.u b e 0 i = v.p 0 i := by simp [u, Finset.sum_range_succ, k00, kap_eq_zero]
theorem u1 (i : ℕ) : v.u b e 1 i = e * v.p 0 i + b * v.p 1 i := by
  simp [u, Finset.sum_range_succ, k01, k11, kap_eq_zero]
theorem u2 (i : ℕ) : v.u b e 2 i = (e.choose 2 : ℕ) * v.p 0 i + ((b.choose 2 : ℕ) + b * e) * v.p 1 i
    + b ^ 2 * v.p 2 i := by
  simp [u, Finset.sum_range_succ, k02, k12, k22, kap_eq_zero]
theorem cr0 (a : ℕ) : (v.child b e f).r a 0 = v.t b e a 0 := by
  simp [child, Finset.sum_range_succ, k00, kap_eq_zero]
theorem cr1 (a : ℕ) : (v.child b e f).r a 1 = f * v.t b e a 0 + b * v.t b e a 1 := by
  simp [child, Finset.sum_range_succ, k01, k11, kap_eq_zero]
theorem cr2 (a : ℕ) : (v.child b e f).r a 2 = (f.choose 2 : ℕ) * v.t b e a 0
    + ((b.choose 2 : ℕ) + b * f) * v.t b e a 1 + b ^ 2 * v.t b e a 2 := by
  simp [child, Finset.sum_range_succ, k02, k12, k22, kap_eq_zero]
theorem cp (a c : ℕ) : (v.child b e f).p a c = ∑ i ∈ range (c + 2),
    ((kap b f i c : A) * v.u b e a i + (jap b f i c : A) * v.t b e a i) := rfl
theorem cp0 (a : ℕ) : (v.child b e f).p a 0 = v.u b e a 0 + f * v.t b e a 0 + (b - 1) * v.t b e a 1 := by
  simp [cp, Finset.sum_range_succ, k00, j00, j10, kap_eq_zero]
theorem cp1 (a : ℕ) : (v.child b e f).p a 1 = f * v.u b e a 0 + b * v.u b e a 1
    + (f.choose 2 : ℕ) * v.t b e a 0 + ((b.choose 2 : ℕ) + b * f - f) * v.t b e a 1
    + (b ^ 2 - b) * v.t b e a 2 := by
  simp [cp, Finset.sum_range_succ, k01, k11, j01, j11, j21, kap_eq_zero]; ring
theorem cp2 (a : ℕ) : (v.child b e f).p a 2 = (f.choose 2 : ℕ) * v.u b e a 0
    + ((b.choose 2 : ℕ) + b * f) * v.u b e a 1 + b ^ 2 * v.u b e a 2 + (f.choose 3 : ℕ) * v.t b e a 0
    + ((b.choose 3 : ℕ) + (b.choose 2 : ℕ) * f + b * (f.choose 2 : ℕ) - (f.choose 2 : ℕ)) * v.t b e a 1
    + (2 * b * (b.choose 2 : ℕ) + b ^ 2 * f - ((b.choose 2 : ℕ) + b * f)) * v.t b e a 2
    + (b ^ 3 - b ^ 2) * v.t b e a 3 := by
  simp [cp, Finset.sum_range_succ, k02, k12, k22, j02, j12, j22, j32, kap_eq_zero]; ring

end St

/-! ### Lemma 8.1 -/

/-- `Q` holds for the sums of all cells deep enough inside `(p, q)`. -/
def Deep (b : ℕ) (s : Pic A) (p q : ℕ) (Q : St A → Prop) : Prop :=
  ∃ d, ∀ n ≥ d, ∀ x y, Inside b n p q x y → Q (st (levels b s n) x y)

namespace Deep
variable {b : ℕ} {s : Pic A} {p q : ℕ} {Q Q' : St A → Prop}

theorem mono (h : Deep b s p q Q) (hQ : ∀ v, Q v → Q' v) : Deep b s p q Q' :=
  h.imp fun _ hd n hn x y hin => hQ _ (hd n hn x y hin)

theorem and (h : Deep b s p q Q) (h' : Deep b s p q Q') : Deep b s p q fun v => Q v ∧ Q' v := by
  obtain ⟨d, hd⟩ := h; obtain ⟨d', hd'⟩ := h'
  exact ⟨max d d', fun n hn x y hin => ⟨hd n (le_trans (le_max_left _ _) hn) x y hin,
    hd' n (le_trans (le_max_right _ _) hn) x y hin⟩⟩

/-- What holds deep inside holds at the children of the cells deep inside. -/
theorem child (h : Deep b s p q Q) : Deep b s p q fun v => ∀ e < b, ∀ f < b, Q (v.child b e f) := by
  obtain ⟨d, hd⟩ := h
  refine ⟨d, fun n hn x y hin e he f hf => ?_⟩
  have := hd (n + 1) (by omega) _ _ (hin.child he hf)
  rwa [levels_succ, st_step he hf] at this

/-- What follows for all children holds deep inside. -/
theorem down (hb : 0 < b) (h : Deep b s p q Q)
    (hQ : ∀ v, Q v → ∀ e < b, ∀ f < b, Q' (v.child b e f)) : Deep b s p q Q' := by
  obtain ⟨d, hd⟩ := h
  refine ⟨d + 1, fun n hn x y hin => ?_⟩
  obtain ⟨n, rfl⟩ : ∃ k, n = k + 1 := ⟨n - 1, by omega⟩
  have := hQ _ (hd n (by omega) _ _ hin.parent) _ (Nat.mod_lt x hb) _ (Nat.mod_lt y hb)
  rwa [← st_step (Nat.mod_lt x hb) (Nat.mod_lt y hb), digits_eq, digits_eq, ← levels_succ] at this
end Deep

/-- **Lemma 8.1.**  Let `b - 1` be a unit in the ring of colours.  Deep inside a bubble of any doodle
`b² X²Y²P = 0`. -/
theorem bubble_z {b : ℕ} (hb : 2 ≤ b) (hu : IsUnit ((b : A) - 1)) {s : Pic A} {p q : ℕ}
    (h : Bubble b s p q) : Deep b s p q fun v => (b : A) ^ 2 * v.p 2 2 = 0 := by
  have hb0 : 0 < b := by omega
  have h01 : (0 : ℕ) < b ∧ 1 < b := ⟨by omega, by omega⟩
  have cancel : ∀ x : A, ((b : A) - 1) * x = 0 → x = 0 := fun x hx => (hu.mul_right_eq_zero).1 hx
  have H0 : Deep b s p q fun v => v.p 0 0 = 0 ∧ v.r 0 0 + ((b : A) - 1) * v.p 1 0 = 0 := by
    refine ⟨0, fun n _ x y hin => ?_⟩
    obtain ⟨h1, h2⟩ := (bubble_iff_quiet hb s p q).1 h n x y hin
    have := h2 0 hb0
    rw [T_st] at this
    exact ⟨h1, by simpa using this⟩
  -- step 1
  have H1 : Deep b s p q fun v => v.p 0 0 = 0 ∧ v.r 0 0 = 0 ∧ v.p 1 0 = 0 := by
    have a : Deep b s p q fun v => v.r 0 0 = 0 := H0.down hb0 fun v ⟨h1, h2⟩ e _ f _ => by
      rw [St.cr0, St.t0, h1]; linear_combination h2
    exact (H0.and a).mono fun v ⟨⟨h1, h2⟩, h3⟩ => ⟨h1, h3, cancel _ (by linear_combination h2 - h3)⟩
  -- step 2
  have H2a : Deep b s p q fun v => v.p 0 1 = 0 ∧ v.r 0 1 + ((b : A) - 1) * v.p 1 1 = 0 := by
    refine (H1.and H1.child).mono fun v ⟨⟨h1, h2, h3⟩, hc⟩ => ?_
    have a := (hc 0 h01.1 0 h01.1).1
    have a' := (hc 1 h01.2 0 h01.1).1
    rw [St.cp0, St.u0, St.t0, St.t0, h1] at a a'
    push_cast at a a'
    have c := cancel _ (by linear_combination a : ((b : A) - 1) * (v.r 0 1 + (b - 1) * v.p 1 1) = 0)
    have c' := cancel _ (by linear_combination a' :
      ((b : A) - 1) * (v.r 0 1 + v.p 0 1 + (b - 1) * v.p 1 1) = 0)
    exact ⟨by linear_combination c' - c, c⟩
  have H2 : Deep b s p q fun v => v.p 0 1 = 0 ∧ v.r 0 1 = 0 ∧ v.p 1 1 = 0 := by
    have a : Deep b s p q fun v => v.r 0 1 = 0 := (H1.and H2a).down hb0
      fun v ⟨⟨h1, h2, h3⟩, h4, h5⟩ e _ f _ => by
        rw [St.cr1, St.t0, St.t0, h1, h2, h3, h4]; linear_combination (b : A) * h5
    exact (H2a.and a).mono fun v ⟨⟨h1, h2⟩, h3⟩ => ⟨h1, h3, cancel _ (by linear_combination h2 - h3)⟩
  -- step 3
  have H3a : Deep b s p q fun v => (b : A) * (v.r 1 0 + (b - 1) * v.p 2 0) = 0
      ∧ (b : A) * (v.r 1 1 + (b - 1) * v.p 2 1) = 0 := by
    refine ((H1.and H2).and H1.child).mono fun v ⟨⟨⟨h1, h2, h3⟩, h4, h5, h6⟩, hc⟩ => ?_
    have a := (hc 0 h01.1 0 h01.1).2.2
    have a' := (hc 0 h01.1 1 h01.2).2.2
    rw [St.cp0, St.u1, St.t1, St.t1, h1, h2, h3, h4, h5, h6] at a a'
    push_cast at a a'
    have c := cancel _ (by linear_combination a :
      ((b : A) - 1) * ((b : A) * (v.r 1 1 + (b - 1) * v.p 2 1)) = 0)
    exact ⟨by linear_combination a' - a, c⟩
  have H3 : Deep b s p q fun v => v.r 1 0 = 0 ∧ v.r 1 1 = 0 := ((H1.and H2).and H3a).down hb0
    fun v ⟨⟨⟨h1, h2, h3⟩, h4, h5, h6⟩, h7, h8⟩ e _ f _ => by
      rw [St.cr0, St.cr1, St.t1, St.t1, h1, h2, h3, h4, h5, h6]
      exact ⟨by linear_combination h7, by linear_combination (f : A) * h7 + (b : A) * h8⟩
  -- step 4
  have H4a : Deep b s p q fun v => (b : A) * v.p 0 2 = 0 ∧ (b : A) * (v.r 0 2 + (b - 1) * v.p 1 2) = 0 := by
    refine ((H1.and H2).and H2.child).mono fun v ⟨⟨⟨h1, h2, h3⟩, h4, h5, h6⟩, hc⟩ => ?_
    have a := (hc 0 h01.1 0 h01.1).1
    have a' := (hc 1 h01.2 0 h01.1).1
    rw [St.cp1, St.u0, St.u0, St.t0, St.t0, St.t0, h1, h2, h3, h4, h5, h6] at a a'
    push_cast at a a'
    have c := cancel _ (by linear_combination a :
      ((b : A) - 1) * ((b : A) * (v.r 0 2 + (b - 1) * v.p 1 2)) = 0)
    have c' := cancel _ (by linear_combination a' :
      ((b : A) - 1) * ((b : A) * (v.r 0 2 + v.p 0 2 + (b - 1) * v.p 1 2)) = 0)
    exact ⟨by linear_combination c' - c, c⟩
  have H4 : Deep b s p q fun v => (b : A) * v.p 0 2 = 0 ∧ v.r 0 2 = 0 ∧ (b : A) * v.p 1 2 = 0 := by
    have a : Deep b s p q fun v => v.r 0 2 = 0 := ((H1.and H2).and H4a).down hb0
      fun v ⟨⟨⟨h1, h2, h3⟩, h4, h5, h6⟩, h7, h8⟩ e _ f _ => by
        rw [St.cr2, St.t0, St.t0, St.t0, h1, h2, h3, h4, h5, h6]
        linear_combination (b : A) * h8 + (b : A) * e * h7
    exact (H4a.and a).mono fun v ⟨⟨h1, h2⟩, h3⟩ =>
      ⟨h1, h3, cancel _ (by linear_combination h2 - (b : A) * h3)⟩
  -- step 5
  have H5a : Deep b s p q fun v => (b : A) ^ 2 * (v.r 1 2 + (b - 1) * v.p 2 2) = 0 := by
    refine (((H1.and H2).and (H3a.and H4)).and H2.child).mono
      fun v ⟨⟨⟨⟨h1, h2, h3⟩, h4, h5, h6⟩, ⟨h7, h8⟩, h9, h10, h11⟩, hc⟩ => ?_
    have a := (hc 0 h01.1 0 h01.1).2.2
    rw [St.cp1, St.u1, St.u1, St.t1, St.t1, St.t1, h1, h2, h3, h4, h5, h6, h10,
      show Nat.choose 0 2 = 0 from rfl] at a
    push_cast at a
    refine cancel _ ?_
    linear_combination a - ((b.choose 2 : ℕ) : A) * h8 - ((b : A) - 1) * (b.choose 2 : ℕ) * h11
  have H5 : Deep b s p q fun v => v.r 1 2 = 0 := (((H1.and H2).and (H3a.and H4)).and H5a).down hb0
    fun v ⟨⟨⟨⟨h1, h2, h3⟩, h4, h5, h6⟩, ⟨h7, h8⟩, h9, h10, h11⟩, h12⟩ e _ f _ => by
      rw [St.cr2, St.t1, St.t1, St.t1, h1, h2, h3, h4, h5, h6, h10]
      linear_combination ((f.choose 2 : ℕ) : A) * h7 + ((b.choose 2 : ℕ) + (b : A) * f) * h8
        + (b : A) * h12 + (b : A) * (e.choose 2 : ℕ) * h9
        + (b : A) * ((b.choose 2 : ℕ) + (b : A) * e - e) * h11
  exact (H5a.and H5).mono fun v ⟨h1, h2⟩ => cancel _ (by linear_combination h1 - (b : A) ^ 2 * h2)

end Conant
