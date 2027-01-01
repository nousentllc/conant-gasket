import ConantGasket.NoBubble

/-!
# The tally: Lemma 2.4, persistence, forced bubbles, filling

Here `b = 0` in the ring of colours, that is, `m ∣ b`.  Six sums of a cell determine those of its
children.
-/

open Finset

namespace Conant

variable {A : Type*} [CommRing A]

/-- The six sums `(P, R, XP, YP, YR, XYP)` of a cell. -/
@[ext] structure Tally (A : Type*) where
  P : A
  R : A
  XP : A
  YP : A
  YR : A
  XYP : A
deriving DecidableEq

/-- The tally of a cell of a picture. -/
def tally (s : Pic A) (p q : ℕ) : Tally A :=
  ⟨s.P p q, s.R p q, X s.P p q, Y s.P p q, Y s.R p q, X (Y s.P) p q⟩

/-- The tally of the child with digits `(e, f)` when `b = 0`; `c` stands for `b (b-1) / 2`, and
`e2`, `f2` for `e (e-1) / 2`, `f (f-1) / 2`. -/
def Tally.child (c e f e2 f2 : A) (t : Tally A) : Tally A :=
  let T0 := t.R - t.XP
  let Te := T0 + e * t.P
  let YT0 := t.YR - t.XYP
  { P := t.P - (YT0 + e * t.YP) + f * Te
    R := Te
    XP := -(c * t.XYP) + f * (c * t.XP) + (e * t.P - (e * YT0 + e2 * t.YP) + f * (e * T0 + e2 * t.P))
    YP := c * (YT0 + e * t.YP) + (f * t.P - f * (YT0 + e * t.YP) + f2 * Te)
    YR := f * Te
    XYP := (c * c * t.XYP - c * f * t.XYP + f2 * (c * t.XP))
      + (c * (e * YT0 + e2 * t.YP) + (f * (e * t.P) - f * (e * YT0 + e2 * t.YP) + f2 * (e * T0 + e2 * t.P))) }

/-- `b (b-1) / 2` in the ring. -/
def tri (A : Type*) [CommRing A] (b : ℕ) : A := ((b * (b - 1) / 2 : ℕ) : A)

theorem sum_tri (b : ℕ) : ∑ i ∈ range b, (i : A) = tri A b := by
  rw [tri, ← Finset.sum_range_id, Nat.cast_sum]

theorem Y_T (b : ℕ) (s : Pic A) (e p q : ℕ) :
    Y (T b s e) p q = Y s.R p q + ((b : A) - 1) * X (Y s.P) p q + (e : A) * Y s.P p q := by
  simp only [Y, T, X, Finset.sum_add_distrib, ← Finset.mul_sum]
  rw [Finset.sum_comm]

/-- **Lemma 2.4.** -/
theorem tally_step {b e f : ℕ} (h0 : (b : A) = 0) (he : e < b) (hf : f < b) (s : Pic A) (p q : ℕ) :
    tally (step b s) (b * p + e) (b * q + f)
      = (tally s p q).child (tri A b) e f (tri A e) (tri A f) := by
  have hb : 0 < b := by omega
  have hP : ∀ p q e f, e < b → f < b → (step b s).P (b * p + e) (b * q + f)
      = s.P p q - (Y s.R p q - X (Y s.P) p q + e * Y s.P p q)
        + f * (s.R p q - X s.P p q + e * s.P p q) := by
    intro p q e f he hf
    rw [P_step he hf, Y_T, T, h0]; ring
  have cb : ∀ c : A, ∑ _i ∈ range b, c = 0 := by intro c; simp [h0]
  -- sums over one block of columns and over the start of a block
  have col : ∀ p q f n, n ≤ b → f < b → ∑ i ∈ range n, (step b s).P (b * p + i) (b * q + f)
      = n * s.P p q - (n * (Y s.R p q - X (Y s.P) p q) + tri A n * Y s.P p q)
        + f * (n * (s.R p q - X s.P p q) + tri A n * s.P p q) := by
    intro p q f n hn hf
    rw [Finset.sum_congr rfl fun i hi => hP p q i f ((Finset.mem_range.1 hi).trans_le hn) hf]
    simp only [Finset.sum_add_distrib, Finset.sum_sub_distrib, ← Finset.mul_sum, ← Finset.sum_mul,
      sum_tri, Finset.sum_const, Finset.card_range, nsmul_eq_mul]
    ring
  have hXP : ∀ q f, f < b → X (step b s).P (b * p + e) (b * q + f)
      = (-(tri A b * X (Y s.P) p q) + f * (tri A b * X s.P p q))
        + (e * s.P p q - (e * (Y s.R p q - X (Y s.P) p q) + tri A e * Y s.P p q)
          + f * (e * (s.R p q - X s.P p q) + tri A e * s.P p q)) := by
    intro q f hf
    rw [X, sum_blocks, col p q f e he.le hf]
    congr 1
    rw [Finset.sum_congr rfl fun j _ => col j q f b le_rfl hf]
    simp only [h0, zero_mul, zero_add, zero_sub, Finset.sum_add_distrib, Finset.sum_neg_distrib,
      ← Finset.mul_sum, X]
  have row : ∀ (a u v : A) n, ∑ i ∈ range n, (a - u + (i : A) * v) = n * a - n * u + tri A n * v := by
    intro a u v n
    simp only [Finset.sum_add_distrib, Finset.sum_sub_distrib, ← Finset.sum_mul, sum_tri,
      Finset.sum_const, Finset.card_range, nsmul_eq_mul]
  ext
  · exact hP p q e f he hf
  · change (step b s).R _ _ = _
    rw [R_step he hf, T, h0]; simp [tally, Tally.child]; ring
  · exact hXP q f hf
  · change Y (step b s).P _ _ = _
    rw [Y, sum_blocks,
      Finset.sum_congr rfl fun i hi => hP p q e i he ((Finset.mem_range.1 hi).trans hf), row,
      Finset.sum_congr rfl fun j _ => by
        rw [Finset.sum_congr rfl fun i hi => hP p j e i he (Finset.mem_range.1 hi), row]]
    simp only [h0, zero_mul, zero_add, sub_zero, ← Finset.mul_sum, Finset.sum_add_distrib,
      Finset.sum_sub_distrib, tally, Tally.child, Y, X]
    rw [Finset.sum_comm (s := range q) (t := range p)]
  · change Y (step b s).R _ _ = _
    rw [Y, sum_blocks,
      Finset.sum_congr rfl fun i hi => R_step he ((Finset.mem_range.1 hi).trans hf) s p q,
      Finset.sum_congr rfl fun j _ => by
        rw [Finset.sum_congr rfl fun i hi => R_step he (Finset.mem_range.1 hi) s p j, cb]]
    simp [T, h0, tally, Tally.child]; ring
  · have hswap : X (Y (step b s).P) (b * p + e) (b * q + f)
        = ∑ k ∈ range (b * q + f), X (step b s).P (b * p + e) k := by
      simp only [X, Y]; rw [Finset.sum_comm]
    change X (Y (step b s).P) _ _ = _
    have reorg : ∀ q i, i < b → X (step b s).P (b * p + e) (b * q + i)
        = (e * s.P p q - (e * (Y s.R p q - X (Y s.P) p q) + tri A e * Y s.P p q)) - tri A b * X (Y s.P) p q
          + (i : A) * (tri A b * X s.P p q + (e * (s.R p q - X s.P p q) + tri A e * s.P p q)) := by
      intro q i hi; rw [hXP q i hi]; ring
    rw [hswap, sum_blocks,
      Finset.sum_congr rfl fun i hi => reorg q i ((Finset.mem_range.1 hi).trans hf), row,
      Finset.sum_congr rfl fun j _ => by
        rw [Finset.sum_congr rfl fun i hi => reorg j i (Finset.mem_range.1 hi), row]]
    simp only [h0, zero_mul, zero_add, sub_zero, ← Finset.mul_sum, Finset.sum_add_distrib,
      Finset.sum_sub_distrib, tally, Tally.child]
    have e1 : ∑ j ∈ range q, X s.P p j = X (Y s.P) p q := by
      simp only [X, Y]; rw [Finset.sum_comm]
    have e2 : ∑ j ∈ range q, s.P p j = Y s.P p q := rfl
    have e3 : ∑ j ∈ range q, s.R p j = Y s.R p q := rfl
    simp only [e1, e2, e3]
    ring

end Conant
