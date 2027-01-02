import CutPrice
/- Unequal cuts, adapted from ConantGasket/Rule.lean at 902da03.
   The column radix is b and the row radix is d. -/
open Finset
open Conant hiding step levels levels_zero levels_succ R_step h_step_zero h_step_pos v_step_zero
  v_step_pos sum_h_block P_step Inside Bubble Quiet inside_zero bubble_iff_quiet
namespace Unequal
variable {A : Type*} [CommRing A]

def step (b d : ℕ) (s : Pic A) : Pic A where
  v x y := stageV b s x (y / d)
  h x y := if y % d = 0 then s.h (x / b) (y / d) else ∑ l ∈ range (x + 1), stageV b s l (y / d)

/-- The picture after `n` levels. -/
def levels (b d : ℕ) (s : Pic A) (n : ℕ) : Pic A := (step b d)^[n] s

@[simp] theorem levels_zero (b d : ℕ) (s : Pic A) : levels b d s 0 = s := rfl

theorem levels_succ (b d : ℕ) (s : Pic A) (n : ℕ) : levels b d s (n + 1) = step b d (levels b d s n) :=
  Function.iterate_succ_apply' _ _ _
theorem R_step {b d e f : ℕ} (he : e < b) (hf : f < d) (s : Pic A) (p q : ℕ) :
    (step b d s).R (b * p + e) (d * q + f) = T b s e p q := by
  have hd : 0 < d := by omega
  have : (d * q + f) / d = q := by rw [Nat.mul_add_div hd, Nat.div_eq_of_lt hf, Nat.add_zero]
  simp only [Pic.R, step, this]
  exact sum_stageV he s p q

theorem h_step_zero {b d e : ℕ} (hd : 0 < d) (he : e < b) (s : Pic A) (p q : ℕ) :
    (step b d s).h (b * p + e) (d * q) = s.h p q := by
  have hb : 0 < b := by omega
  simp [step, Nat.mul_div_cancel_left _ hd, Nat.mul_add_div hb, Nat.div_eq_of_lt he]

theorem h_step_pos {b d e f : ℕ} (he : e < b) (hf : f < d) (h0 : f ≠ 0) (s : Pic A) (p q : ℕ) :
    (step b d s).h (b * p + e) (d * q + f) = T b s e p q := by
  have hd : 0 < d := by omega
  have h1 : (d * q + f) / d = q := by rw [Nat.mul_add_div hd, Nat.div_eq_of_lt hf, Nat.add_zero]
  have h2 : (d * q + f) % d = f := by rw [Nat.mul_add_mod, Nat.mod_eq_of_lt hf]
  simp only [step, h1, h2, h0, ite_false]
  exact sum_stageV he s p q

theorem v_step_zero {b d f : ℕ} (hb : 0 < b) (hf : f < d) (s : Pic A) (p q : ℕ) :
    (step b d s).v (b * p) (d * q + f) = s.v p q := by
  have hd : 0 < d := by omega
  simp only [step, Nat.mul_add_div hd, Nat.div_eq_of_lt hf, Nat.add_zero]
  exact stageV_zero hb s p q

theorem v_step_pos {b d e f : ℕ} (he : e < b) (h0 : e ≠ 0) (hf : f < d) (s : Pic A) (p q : ℕ) :
    (step b d s).v (b * p + e) (d * q + f) = s.P p q := by
  have hd : 0 < d := by omega
  simp only [step, Nat.mul_add_div hd, Nat.div_eq_of_lt hf, Nat.add_zero]
  exact stageV_pos he h0 s p q

theorem sum_h_block {b d e f : ℕ} (he : e < b) (hf : f < d) (s : Pic A) (p q : ℕ) :
    ∑ i ∈ range (f + 1), (step b d s).h (b * p + e) (d * q + i) = s.h p q + (f : A) * T b s e p q := by
  induction f with
  | zero => simpa using h_step_zero (by omega) he s p q
  | succ f ih =>
    rw [Finset.sum_range_succ, ih (by omega), h_step_pos he hf (by omega)]
    push_cast; ring

/-- **Lemma 2.1, second half**: `P' = P + (d-1) Y T_e + f T_e`. -/
theorem P_step {b d e f : ℕ} (he : e < b) (hf : f < d) (s : Pic A) (p q : ℕ) :
    (step b d s).P (b * p + e) (d * q + f)
      = s.P p q + ((d : A) - 1) * Y (T b s e) p q + (f : A) * T b s e p q := by
  have hd : 0 < d := by omega
  have hblock : ∀ j, ∑ i ∈ range d, (step b d s).h (b * p + e) (d * j + i)
      = s.h p j + ((d : A) - 1) * T b s e p j := by
    intro j
    obtain ⟨c, rfl⟩ : ∃ c, d = c + 1 := ⟨d - 1, by omega⟩
    rw [sum_h_block he (Nat.lt_succ_self c)]; push_cast; ring
  simp only [Pic.P]
  rw [Nat.add_assoc, sum_blocks, sum_h_block he hf]
  simp only [hblock, Finset.sum_add_distrib, ← Finset.mul_sum]
  simp only [Y, Finset.sum_range_succ]
  ring

/-- `(x, y)` is a cell inside `(p, q)`, `n` levels further down. -/
def Inside (b d n p q x y : ℕ) : Prop := x / b ^ n = p ∧ y / d ^ n = q

/-- A cell is a **bubble** if no line drawn strictly inside it, at any later level, has a colour
different from `0`.  This is the geometric definition: it speaks about lines, not about sums. -/
def Bubble (b d : ℕ) (s : Pic A) (p q : ℕ) : Prop :=
  ∀ n x y, Inside b d n p q x y →
    (x % b ^ n ≠ 0 → (levels b d s n).v x y = 0) ∧ (y % d ^ n ≠ 0 → (levels b d s n).h x y = 0)

/-- The algebraic form: `P` and all `T_e` vanish in the cell and in all its descendants. -/
def Quiet (b d : ℕ) (s : Pic A) (p q : ℕ) : Prop :=
  ∀ n x y, Inside b d n p q x y →
    (levels b d s n).P x y = 0 ∧ ∀ e < b, T b (levels b d s n) e x y = 0

theorem inside_zero (b d p q : ℕ) : Inside b d 0 p q p q := by simp [Inside]

theorem Inside.child {b d n p q x y e f : ℕ} (he : e < b) (hf : f < d) (h : Inside b d n p q x y) :
    Inside b d (n + 1) p q (b * x + e) (d * y + f) := by
  have hb : 0 < b := by omega
  have hd : 0 < d := by omega
  obtain ⟨h1, h2⟩ := h
  constructor
  · rw [pow_succ', ← Nat.div_div_eq_div_mul, Nat.mul_add_div hb, Nat.div_eq_of_lt he, Nat.add_zero, h1]
  · rw [pow_succ', ← Nat.div_div_eq_div_mul, Nat.mul_add_div hd, Nat.div_eq_of_lt hf, Nat.add_zero, h2]

theorem Inside.parent {b d n p q x y : ℕ} (h : Inside b d (n + 1) p q x y) :
    Inside b d n p q (x / b) (y / d) := by
  obtain ⟨h1, h2⟩ := h
  rw [pow_succ', ← Nat.div_div_eq_div_mul] at h1 h2
  exact ⟨h1, h2⟩

/-- The two descriptions of a bubble agree. -/
theorem bubble_iff_quiet {b d : ℕ} (hb : 2 ≤ b) (hd : 2 ≤ d) (s : Pic A) (p q : ℕ) :
    Bubble b d s p q ↔ Quiet b d s p q := by
  have hb0 : 0 < b := by omega
  have hd0 : 0 < d := by omega
  constructor
  · intro hB n x y hin
    have key := fun e f (he : e < b) (hf : f < d) => hB (n + 1) _ _ (hin.child he hf)
    rw [levels_succ] at key
    have hmod : ∀ {b : ℕ} (z e : ℕ), e < b → e ≠ 0 → (b * z + e) % b ^ (n + 1) ≠ 0 := by
      intro b z e he h0 hz
      have : (b * z + e) % b = 0 := by
        have hd : b ∣ b ^ (n + 1) := dvd_pow_self b (by omega)
        exact Nat.mod_eq_zero_of_dvd (hd.trans (Nat.dvd_of_mod_eq_zero hz))
      rw [Nat.mul_add_mod, Nat.mod_eq_of_lt he] at this
      exact h0 this
    refine ⟨?_, fun e he => ?_⟩
    · have := (key 1 0 (by omega) hd0).1 (hmod _ _ (by omega) (by omega))
      rwa [v_step_pos (by omega) (by omega) hd0] at this
    · have := (key e 1 he (by omega)).2 (hmod _ _ (by omega) (by omega))
      rwa [h_step_pos he (by omega) (by omega)] at this
  · intro hQ n
    induction n with
    | zero => intro x y _; simp [Nat.mod_one]
    | succ n ih =>
      intro x y hin
      have hpar := hin.parent
      obtain ⟨hP, hT⟩ := hQ n _ _ hpar
      have hx := Nat.mod_lt x hb0
      have hy := Nat.mod_lt y hd0
      have ih' := ih _ _ hpar
      have hdvd : ∀ {b : ℕ} (z : ℕ), z % b = 0 → z % b ^ (n + 1) ≠ 0 → (z / b) % b ^ n ≠ 0 := by
        intro b z h0 hne h
        apply hne
        rw [pow_succ', Nat.mod_mul, h0, h]; simp
      rw [levels_succ]
      constructor
      · intro hne
        by_cases h0 : x % b = 0
        · have := ih'.1 (hdvd x h0 hne)
          rw [← digits_eq b x, ← digits_eq d y, h0, Nat.add_zero, v_step_zero hb0 hy]; exact this
        · rw [← digits_eq b x, ← digits_eq d y, v_step_pos hx h0 hy]; exact hP
      · intro hne
        by_cases h0 : y % d = 0
        · have := ih'.2 (hdvd y h0 hne)
          rw [← digits_eq b x, ← digits_eq d y, h0, Nat.add_zero, h_step_zero hd0 hx]; exact this
        · rw [← digits_eq b x, ← digits_eq d y, h_step_pos hx hy h0]; exact hT _ hx
end Unequal
