import Mathlib

/-!
# The pen rule

A picture on a grid of cells is given by the colours of the left sides (`v p q`) and of the top
sides (`h p q`) of the cells; `p` is the column and `q` the row.  Colours live in any commutative
ring `A`: take `ZMod m` for a pen with `m` colours, `ℤ` for integer colours.

One level cuts every gap into `b` parts.  First new vertical rays come down from the top, then new
horizontal rays come in from the left.  The colour of a ray at any moment is the sum of the
colours of the lines it has crossed, frame included.  Old lines keep their colours.

`Pic.P_step` and `Pic.R_step` are Lemma 2.1 of the paper, derived here from the rule.
-/

open Finset

namespace Conant

variable {A : Type*} [CommRing A]

/-- A picture: colours of left sides and of top sides of the cells. -/
@[ext] structure Pic (A : Type*) where
  v : ℕ → ℕ → A
  h : ℕ → ℕ → A

/-- The blank page: one cell with a frame of colour `1`, drawn as the corner of a quadrant. -/
def blank (A : Type*) [CommRing A] : Pic A :=
  ⟨fun p _ => if p = 0 then 1 else 0, fun _ q => if q = 0 then 1 else 0⟩

namespace Pic

/-- `P p q`: sum of the horizontal colours met by a vertical ray that has come down column `p`
through the top side of row `q`. -/
def P (s : Pic A) (p q : ℕ) : A := ∑ k ∈ range (q + 1), s.h p k

/-- `R p q`: the same for a horizontal ray in row `q`. -/
def R (s : Pic A) (p q : ℕ) : A := ∑ k ∈ range (p + 1), s.v k q

end Pic

/-- Strict running sum over the columns to the left. -/
def X (F : ℕ → ℕ → A) (p q : ℕ) : A := ∑ l ∈ range p, F l q

/-- Strict running sum over the rows above. -/
def Y (F : ℕ → ℕ → A) (p q : ℕ) : A := ∑ k ∈ range q, F p k

/-- Verticals after the vertical stage: fine columns, old rows.  A new ray (at a column not
divisible by `b`) has crossed the horizontals of its old column down to row `q`. -/
def stageV (b : ℕ) (s : Pic A) (x q : ℕ) : A :=
  if x % b = 0 then s.v (x / b) q else ∑ k ∈ range (q + 1), s.h (x / b) k

/-- One level of the rule.  A new horizontal ray has crossed all verticals, old and new, from the
left edge up to its present column. -/
def step (b : ℕ) (s : Pic A) : Pic A where
  v x y := stageV b s x (y / b)
  h x y := if y % b = 0 then s.h (x / b) (y / b) else ∑ l ∈ range (x + 1), stageV b s l (y / b)

/-- The picture after `n` levels. -/
def levels (b : ℕ) (s : Pic A) (n : ℕ) : Pic A := (step b)^[n] s

@[simp] theorem levels_zero (b : ℕ) (s : Pic A) : levels b s 0 = s := rfl

theorem levels_succ (b : ℕ) (s : Pic A) (n : ℕ) : levels b s (n + 1) = step b (levels b s n) :=
  Function.iterate_succ_apply' _ _ _

theorem levels_add (b : ℕ) (s : Pic A) (n k : ℕ) :
    levels b s (n + k) = levels b (levels b s n) k := by
  unfold levels; rw [Nat.add_comm, Function.iterate_add_apply]

/-! ### Sums over blocks -/

/-- A sum over `b * p + e` terms, split into `p` blocks of `b` and a rest. -/
theorem sum_blocks (b p e : ℕ) (g : ℕ → A) :
    ∑ i ∈ range (b * p + e), g i
      = ∑ j ∈ range p, ∑ i ∈ range b, g (b * j + i) + ∑ i ∈ range e, g (b * p + i) := by
  rw [Finset.sum_range_add]
  congr 1
  induction p with
  | zero => simp
  | succ p ih => rw [Nat.mul_succ, Finset.sum_range_add, ih, Finset.sum_range_succ]

/-- The colour of the horizontals added below row `q`, over the fine column `b p + e`:
`T_e = R + (b-1) X P + e P`. -/
def T (b : ℕ) (s : Pic A) (e p q : ℕ) : A :=
  s.R p q + ((b : A) - 1) * X s.P p q + (e : A) * s.P p q

theorem stageV_zero {b : ℕ} (hb : 0 < b) (s : Pic A) (p q : ℕ) : stageV b s (b * p) q = s.v p q := by
  simp [stageV, Nat.mul_div_cancel_left _ hb]

theorem stageV_pos {b e : ℕ} (he : e < b) (h0 : e ≠ 0) (s : Pic A) (p q : ℕ) :
    stageV b s (b * p + e) q = s.P p q := by
  have hb : 0 < b := by omega
  simp [stageV, Nat.mod_eq_of_lt he, h0, Nat.mul_add_div hb, Nat.div_eq_of_lt he,
    Pic.P]

/-- Along one block a horizontal ray crosses the old line and `e` new ones. -/
theorem sum_stageV_block {b e : ℕ} (he : e < b) (s : Pic A) (p q : ℕ) :
    ∑ i ∈ range (e + 1), stageV b s (b * p + i) q = s.v p q + (e : A) * s.P p q := by
  induction e with
  | zero => simpa using stageV_zero he s p q
  | succ e ih =>
    rw [Finset.sum_range_succ, ih (by omega), stageV_pos he (by omega)]
    push_cast; ring

theorem sum_stageV {b e : ℕ} (he : e < b) (s : Pic A) (p q : ℕ) :
    ∑ l ∈ range (b * p + e + 1), stageV b s l q = T b s e p q := by
  have hb : 0 < b := by omega
  have hblock : ∀ j, ∑ i ∈ range b, stageV b s (b * j + i) q
      = s.v j q + ((b : A) - 1) * s.P j q := by
    intro j
    obtain ⟨c, rfl⟩ : ∃ c, b = c + 1 := ⟨b - 1, by omega⟩
    rw [sum_stageV_block (Nat.lt_succ_self c)]; push_cast; ring
  rw [Nat.add_assoc, sum_blocks, sum_stageV_block he]
  simp only [hblock, Finset.sum_add_distrib, ← Finset.mul_sum]
  simp only [T, Pic.R, X, Finset.sum_range_succ]
  ring

/-- **Lemma 2.1, first half**: `R' = T_e`. -/
theorem R_step {b e f : ℕ} (he : e < b) (hf : f < b) (s : Pic A) (p q : ℕ) :
    (step b s).R (b * p + e) (b * q + f) = T b s e p q := by
  have hb : 0 < b := by omega
  have : (b * q + f) / b = q := by rw [Nat.mul_add_div hb, Nat.div_eq_of_lt hf, Nat.add_zero]
  simp only [Pic.R, step, this]
  exact sum_stageV he s p q

theorem h_step_zero {b e : ℕ} (he : e < b) (s : Pic A) (p q : ℕ) :
    (step b s).h (b * p + e) (b * q) = s.h p q := by
  have hb : 0 < b := by omega
  simp [step, Nat.mul_div_cancel_left _ hb, Nat.mul_add_div hb, Nat.div_eq_of_lt he]

theorem h_step_pos {b e f : ℕ} (he : e < b) (hf : f < b) (h0 : f ≠ 0) (s : Pic A) (p q : ℕ) :
    (step b s).h (b * p + e) (b * q + f) = T b s e p q := by
  have hb : 0 < b := by omega
  have h1 : (b * q + f) / b = q := by rw [Nat.mul_add_div hb, Nat.div_eq_of_lt hf, Nat.add_zero]
  have h2 : (b * q + f) % b = f := by rw [Nat.mul_add_mod, Nat.mod_eq_of_lt hf]
  simp only [step, h1, h2, h0, ite_false]
  exact sum_stageV he s p q

theorem v_step_zero {b f : ℕ} (hf : f < b) (s : Pic A) (p q : ℕ) :
    (step b s).v (b * p) (b * q + f) = s.v p q := by
  have hb : 0 < b := by omega
  simp only [step, Nat.mul_add_div hb, Nat.div_eq_of_lt hf, Nat.add_zero]
  exact stageV_zero hb s p q

theorem v_step_pos {b e f : ℕ} (he : e < b) (h0 : e ≠ 0) (hf : f < b) (s : Pic A) (p q : ℕ) :
    (step b s).v (b * p + e) (b * q + f) = s.P p q := by
  have hb : 0 < b := by omega
  simp only [step, Nat.mul_add_div hb, Nat.div_eq_of_lt hf, Nat.add_zero]
  exact stageV_pos he h0 s p q

theorem sum_h_block {b e f : ℕ} (he : e < b) (hf : f < b) (s : Pic A) (p q : ℕ) :
    ∑ i ∈ range (f + 1), (step b s).h (b * p + e) (b * q + i) = s.h p q + (f : A) * T b s e p q := by
  induction f with
  | zero => simpa using h_step_zero he s p q
  | succ f ih =>
    rw [Finset.sum_range_succ, ih (by omega), h_step_pos he hf (by omega)]
    push_cast; ring

/-- **Lemma 2.1, second half**: `P' = P + (b-1) Y T_e + f T_e`. -/
theorem P_step {b e f : ℕ} (he : e < b) (hf : f < b) (s : Pic A) (p q : ℕ) :
    (step b s).P (b * p + e) (b * q + f)
      = s.P p q + ((b : A) - 1) * Y (T b s e) p q + (f : A) * T b s e p q := by
  have hb : 0 < b := by omega
  have hblock : ∀ j, ∑ i ∈ range b, (step b s).h (b * p + e) (b * j + i)
      = s.h p j + ((b : A) - 1) * T b s e p j := by
    intro j
    obtain ⟨c, rfl⟩ : ∃ c, b = c + 1 := ⟨b - 1, by omega⟩
    rw [sum_h_block he (Nat.lt_succ_self c)]; push_cast; ring
  simp only [Pic.P]
  rw [Nat.add_assoc, sum_blocks, sum_h_block he hf]
  simp only [hblock, Finset.sum_add_distrib, ← Finset.mul_sum]
  simp only [Y, Finset.sum_range_succ]
  ring

/-! ### Bubbles -/

/-- `(x, y)` is a cell inside `(p, q)`, `n` levels further down. -/
def Inside (b n p q x y : ℕ) : Prop := x / b ^ n = p ∧ y / b ^ n = q

/-- A cell is a **bubble** if no line drawn strictly inside it, at any later level, has a colour
different from `0`.  This is the geometric definition: it speaks about lines, not about sums. -/
def Bubble (b : ℕ) (s : Pic A) (p q : ℕ) : Prop :=
  ∀ n x y, Inside b n p q x y →
    (x % b ^ n ≠ 0 → (levels b s n).v x y = 0) ∧ (y % b ^ n ≠ 0 → (levels b s n).h x y = 0)

/-- The algebraic form: `P` and all `T_e` vanish in the cell and in all its descendants. -/
def Quiet (b : ℕ) (s : Pic A) (p q : ℕ) : Prop :=
  ∀ n x y, Inside b n p q x y →
    (levels b s n).P x y = 0 ∧ ∀ e < b, T b (levels b s n) e x y = 0

theorem inside_zero (b p q : ℕ) : Inside b 0 p q p q := by simp [Inside]

theorem Inside.child {b n p q x y e f : ℕ} (he : e < b) (hf : f < b) (h : Inside b n p q x y) :
    Inside b (n + 1) p q (b * x + e) (b * y + f) := by
  have hb : 0 < b := by omega
  obtain ⟨h1, h2⟩ := h
  constructor
  · rw [pow_succ', ← Nat.div_div_eq_div_mul, Nat.mul_add_div hb, Nat.div_eq_of_lt he, Nat.add_zero, h1]
  · rw [pow_succ', ← Nat.div_div_eq_div_mul, Nat.mul_add_div hb, Nat.div_eq_of_lt hf, Nat.add_zero, h2]

theorem Inside.parent {b n p q x y : ℕ} (h : Inside b (n + 1) p q x y) :
    Inside b n p q (x / b) (y / b) := by
  obtain ⟨h1, h2⟩ := h
  rw [pow_succ', ← Nat.div_div_eq_div_mul] at h1 h2
  exact ⟨h1, h2⟩

theorem Inside.trans {b n k p q x y x' y' : ℕ} (h : Inside b n p q x y) (h' : Inside b k x y x' y') :
    Inside b (n + k) p q x' y' := by
  obtain ⟨h1, h2⟩ := h
  obtain ⟨h3, h4⟩ := h'
  constructor
  · rw [Nat.add_comm, pow_add, ← Nat.div_div_eq_div_mul, h3, h1]
  · rw [Nat.add_comm, pow_add, ← Nat.div_div_eq_div_mul, h4, h2]

theorem digits_eq (b x : ℕ) : b * (x / b) + x % b = x := Nat.div_add_mod x b

/-- The two descriptions of a bubble agree. -/
theorem bubble_iff_quiet {b : ℕ} (hb : 2 ≤ b) (s : Pic A) (p q : ℕ) :
    Bubble b s p q ↔ Quiet b s p q := by
  have hb0 : 0 < b := by omega
  constructor
  · intro hB n x y hin
    have key := fun e f (he : e < b) (hf : f < b) => hB (n + 1) _ _ (hin.child he hf)
    rw [levels_succ] at key
    have hmod : ∀ z e, e < b → e ≠ 0 → (b * z + e) % b ^ (n + 1) ≠ 0 := by
      intro z e he h0 hz
      have : (b * z + e) % b = 0 := by
        have hd : b ∣ b ^ (n + 1) := dvd_pow_self b (by omega)
        exact Nat.mod_eq_zero_of_dvd (hd.trans (Nat.dvd_of_mod_eq_zero hz))
      rw [Nat.mul_add_mod, Nat.mod_eq_of_lt he] at this
      exact h0 this
    refine ⟨?_, fun e he => ?_⟩
    · have := (key 1 0 (by omega) hb0).1 (hmod _ _ (by omega) (by omega))
      rwa [v_step_pos (by omega) (by omega) hb0] at this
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
      have hy := Nat.mod_lt y hb0
      have ih' := ih _ _ hpar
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

/-- Every cell inside a quiet cell is quiet, in the later picture. -/
theorem Quiet.inside {b n p q x y : ℕ} {s : Pic A} (h : Quiet b s p q) (hin : Inside b n p q x y) :
    Quiet b (levels b s n) x y := by
  intro k x' y' hin'
  have := h (n + k) x' y' (hin.trans hin')
  rwa [levels_add] at this

/-- An invariant that forces `P = T_e = 0` and passes to children gives a bubble. -/
theorem quiet_of_invariant {b : ℕ} (I : Pic A → ℕ → ℕ → Prop)
    (h0 : ∀ s p q, I s p q → s.P p q = 0 ∧ ∀ e < b, T b s e p q = 0)
    (h1 : ∀ s p q e f, e < b → f < b → I s p q → I (step b s) (b * p + e) (b * q + f))
    (hb : 0 < b) {s : Pic A} {p q : ℕ} (h : I s p q) : Quiet b s p q := by
  have : ∀ n x y, Inside b n p q x y → I (levels b s n) x y := by
    intro n
    induction n with
    | zero => rintro x y ⟨rfl, rfl⟩; simpa using h
    | succ n ih =>
      intro x y hin
      rw [levels_succ, ← digits_eq b x, ← digits_eq b y]
      exact h1 _ _ _ _ _ (Nat.mod_lt _ hb) (Nat.mod_lt _ hb) (ih _ _ hin.parent)
  exact fun n x y hin => h0 _ _ _ (this n x y hin)

/-! ### Changing the ring of colours -/

/-- Reduce all colours along a ring homomorphism. -/
def Pic.map {B : Type*} [CommRing B] (φ : A →+* B) (s : Pic A) : Pic B :=
  ⟨fun p q => φ (s.v p q), fun p q => φ (s.h p q)⟩

theorem step_map {B : Type*} [CommRing B] (φ : A →+* B) (b : ℕ) (s : Pic A) :
    step b (s.map φ) = (step b s).map φ := by
  have hV : ∀ x q, stageV b (s.map φ) x q = φ (stageV b s x q) := by
    intro x q; unfold stageV; split_ifs <;> simp [Pic.map]
  ext x y
  · exact hV x (y / b)
  · change (if y % b = 0 then φ (s.h (x / b) (y / b))
      else ∑ l ∈ range (x + 1), stageV b (s.map φ) l (y / b)) = φ ((step b s).h x y)
    simp only [hV, step]; split_ifs <;> simp

theorem levels_map {B : Type*} [CommRing B] (φ : A →+* B) (b : ℕ) (s : Pic A) (n : ℕ) :
    levels b (s.map φ) n = (levels b s n).map φ := by
  induction n with
  | zero => rfl
  | succ n ih => rw [levels_succ, levels_succ, ih, step_map]

theorem Bubble.map {B : Type*} [CommRing B] (φ : A →+* B) {b : ℕ} {s : Pic A} {p q : ℕ}
    (h : Bubble b s p q) : Bubble b (s.map φ) p q := by
  intro n x y hin
  obtain ⟨h1, h2⟩ := h n x y hin
  rw [levels_map]
  exact ⟨fun hx => by simp [Pic.map, h1 hx], fun hy => by simp [Pic.map, h2 hy]⟩

theorem blank_map {B : Type*} [CommRing B] (φ : A →+* B) : (blank A).map φ = blank B := by
  ext p q <;> simp only [Pic.map, blank] <;> split_ifs <;> simp

end Conant
