import ConantGasket.Transfer
open Finset
/-! # The infinite page: all drawings of the blank page in one quadrant -/
namespace Conant
namespace Quad
variable {A : Type*} [CommRing A] {b : ℕ}

/-- Two drawings agree on the first `N` columns and rows. -/
def Agree (s s' : Pic A) (N : ℕ) : Prop := ∀ x < N, ∀ y < N, s.v x y = s'.v x y ∧ s.h x y = s'.h x y

theorem Agree.step {s s' : Pic A} {N : ℕ} (h : Agree s s' N) :
    Agree (step b s) (step b s') (b * N) := by
  have hV : ∀ x < b * N, ∀ q < N, stageV b s x q = stageV b s' x q := by
    intro x hx q hq
    have hx' : x / b < N := Nat.div_lt_of_lt_mul hx
    unfold stageV; split_ifs
    · exact (h _ hx' _ hq).1
    · exact Finset.sum_congr rfl fun k hk => (h _ hx' _ (by have := Finset.mem_range.1 hk; omega)).2
  intro x hx y hy
  have hx' : x / b < N := Nat.div_lt_of_lt_mul hx
  have hy' : y / b < N := Nat.div_lt_of_lt_mul hy
  refine ⟨hV x hx _ hy', ?_⟩
  simp only [Conant.step]; split_ifs
  · exact (h _ hx' _ hy').2
  · exact Finset.sum_congr rfl fun l hl => hV l (by have := Finset.mem_range.1 hl; omega) _ hy'

theorem Agree.levels {s s' : Pic A} (h : Agree s s' 1) (n : ℕ) :
    Agree (levels b s n) (levels b s' n) (b ^ n) := by
  induction n with
  | zero => exact h
  | succ n ih => rw [levels_succ, levels_succ, pow_succ']; exact ih.step

theorem next (b n : ℕ) :
    Agree (levels b (blank A) (n + 1)) (levels b (blank A) n) (b ^ n) := by
  rw [Nat.add_comm, levels_add]
  refine Agree.levels ?_ n
  intro x hx y hy
  obtain rfl : x = 0 := by omega
  obtain rfl : y = 0 := by omega
  rw [levels_succ, levels_zero]
  simp [Conant.step, stageV, blank]

theorem later (hb : 0 < b) (n k : ℕ) :
    Agree (levels b (blank A) (n + k)) (levels b (blank A) n) (b ^ n) := by
  induction k with
  | zero => intro x _ y _; exact ⟨rfl, rfl⟩
  | succ k ih =>
    intro x hx y hy
    have le : b ^ n ≤ b ^ (n + k) := Nat.pow_le_pow_right hb (by omega)
    have h1 := next (A := A) b (n + k) x (hx.trans_le le) y (hy.trans_le le)
    have h2 := ih x hx y hy
    exact ⟨h1.1.trans h2.1, h1.2.trans h2.2⟩

/-- **The infinite page.**  The drawing of level `n` is its corner of size `b^n` (`page_level`). -/
def page (b : ℕ) (A : Type*) [CommRing A] : Pic A :=
  ⟨fun x y => (levels b (blank A) (x + y)).v x y, fun x y => (levels b (blank A) (x + y)).h x y⟩

theorem small (hb : 2 ≤ b) (x y : ℕ) : x < b ^ (x + y) ∧ y < b ^ (x + y) :=
  ⟨(Nat.lt_pow_self (by omega)).trans_le (Nat.pow_le_pow_right (by omega) (by omega)),
    (Nat.lt_pow_self (by omega)).trans_le (Nat.pow_le_pow_right (by omega) (by omega))⟩

theorem page_level (hb : 2 ≤ b) (n : ℕ) : Agree (page b A) (levels b (blank A) n) (b ^ n) := by
  intro x hx y hy
  obtain ⟨h1, h2⟩ := small hb x y
  have a := later (A := A) (by omega : 0 < b) (x + y) n x h1 y h2
  have c := later (A := A) (by omega : 0 < b) n (x + y) x hx y hy
  rw [Nat.add_comm] at c
  exact ⟨a.1.symm.trans c.1, a.2.symm.trans c.2⟩

/-- The infinite page is its own next level. -/
theorem page_step (hb : 2 ≤ b) : step b (page b A) = page b A := by
  have key : ∀ x y, (step b (page b A)).v x y = (page b A).v x y ∧ (step b (page b A)).h x y = (page b A).h x y := by
    intro x y
    obtain ⟨h1, h2⟩ := small hb x y
    have a := (page_level (A := A) hb (x + y)).step (b := b) x (by nlinarith) y (by nlinarith)
    rw [← levels_succ] at a
    have c := page_level (A := A) hb (x + y + 1) x (h1.trans_le (Nat.pow_le_pow_right (by omega) (by omega))) y
      (h2.trans_le (Nat.pow_le_pow_right (by omega) (by omega)))
    exact ⟨a.1.trans c.1.symm, a.2.trans c.2.symm⟩
  ext x y
  · exact (key x y).1
  · exact (key x y).2
end Quad
end Conant
#print axioms Conant.Quad.page_step
