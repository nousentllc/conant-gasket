import ConantGasket.Graft
open Finset
/-! # Corollary 7.2: blanking a pattern, and the two strokes that blank a page -/
namespace Conant
namespace Blanking
variable {A : Type*} [CommRing A]

/-- The cell `(p, q)` neither lies in `S` nor touches it. -/
def Away (S : Set (ℕ × ℕ)) (p q : ℕ) : Prop := ∀ p' q', (p', q') ∈ S → ¬ Touch p q p' q'

theorem h_of_tally {D D' : Pic A} {p q : ℕ} (h : tally D p q = tally D' p q)
    (h' : q = 0 ∨ tally D p (q - 1) = tally D' p (q - 1)) : D.h p q = D'.h p q := by
  have key : ∀ (s : Pic A) q, s.h p (q + 1) = (tally s p (q + 1)).P - (tally s p q).P := by
    intro s q; change _ = s.P p (q + 1) - s.P p q; simp [Pic.P, Finset.sum_range_succ]
  have key0 : ∀ s : Pic A, s.h p 0 = (tally s p 0).P := by intro s; simp [tally, Pic.P]
  cases q with
  | zero => rw [key0, key0, h]
  | succ q => rw [key, key, h, show tally D p q = _ from h'.resolve_left (by omega)]; rfl

theorem v_of_tally {D D' : Pic A} {p q : ℕ} (h : tally D p q = tally D' p q)
    (h' : p = 0 ∨ tally D (p - 1) q = tally D' (p - 1) q) : D.v p q = D'.v p q := by
  have key : ∀ (s : Pic A) p, s.v (p + 1) q = (tally s (p + 1) q).R - (tally s p q).R := by
    intro s p; change _ = s.R (p + 1) q - s.R p q; simp [Pic.R, Finset.sum_range_succ]
  have key0 : ∀ s : Pic A, s.v 0 q = (tally s 0 q).R := by intro s; simp [tally, Pic.R]
  cases p with
  | zero => rw [key0, key0, h]
  | succ p => rw [key, key, h, show tally D p q = _ from h'.resolve_left (by omega)]; rfl

/-- **Corollary 7.2.**  Let `m ∣ b`.  In any drawing any set `S` of cells can be made permanently white.  Only
lines on or inside the ring of cells around `S` change, and every cell outside the ring develops for ever as
before: its tally is unchanged, so `same_inside` applies. -/
theorem blanking {b : ℕ} (hb : 2 ≤ b) (h0 : (b : A) = 0) (D₁ : Pic A) (S : Set (ℕ × ℕ)) : ∃ D : Pic A,
    (∀ p q, (p, q) ∈ S → Bubble b D p q) ∧
    (∀ p q, Away S p q → tally D p q = tally D₁ p q) ∧
    (∀ p q, Away S p q → (q = 0 ∨ Away S p (q - 1)) → D.h p q = D₁.h p q) ∧
    (∀ p q, Away S p q → (p = 0 ∨ Away S (p - 1) q) → D.v p q = D₁.v p q) := by
  obtain ⟨D, h1, h2⟩ := cut_and_paste D₁ ⟨fun _ _ => 0, fun _ _ => 0⟩ S
  have hz : ∀ p q, tally (⟨fun _ _ => 0, fun _ _ => 0⟩ : Pic A) p q = Tally.zero A := by
    intro p q; simp [tally, Tally.zero, Pic.P, Pic.R, X, Y]
  exact ⟨D, fun p q h => persistence hb h0 ((h1 p q h).trans (hz p q)), h2,
    fun p q h h' => h_of_tally (h2 p q h) (h'.imp_right (h2 _ _)),
    fun p q h h' => v_of_tally (h2 p q h) (h'.imp_right (h2 _ _))⟩

/-- The frame is untouched if the pattern stays two cells away from the top and left edges. -/
theorem blanking_frame {b : ℕ} (hb : 2 ≤ b) (h0 : (b : A) = 0) (D₁ : Pic A) (S : Set (ℕ × ℕ))
    (hS : ∀ p q, (p, q) ∈ S → 2 ≤ p ∧ 2 ≤ q) : ∃ D : Pic A,
    (∀ p q, (p, q) ∈ S → Bubble b D p q) ∧ (∀ p q, Away S p q → tally D p q = tally D₁ p q) ∧
    (∀ p, D.h p 0 = D₁.h p 0) ∧ (∀ q, D.v 0 q = D₁.v 0 q) := by
  obtain ⟨D, h1, h2, h3, h4⟩ := blanking hb h0 D₁ S
  refine ⟨D, h1, h2, fun p => h3 p 0 ?_ (Or.inl rfl), fun q => h4 0 q ?_ (Or.inl rfl)⟩
  · intro p' q' h t; have := hS _ _ h; unfold Touch at t; omega
  · intro p' q' h t; have := hS _ _ h; unfold Touch at t; omega

/-- A page of blank cells with its frame, one more vertical at `x = 1/N` and one more horizontal at
`y = 2/N`, in units of cells. -/
def strokes : Pic (ZMod 2) :=
  ⟨fun p _ => if p = 0 ∨ p = 1 then 1 else 0, fun _ q => if q = 0 ∨ q = 2 then 1 else 0⟩

theorem strokes_R (p q : ℕ) (hp : 1 ≤ p) : strokes.R p q = 0 := by
  obtain ⟨p, rfl⟩ := Nat.exists_eq_add_of_le hp
  rw [Pic.R, show 1 + p + 1 = 2 + p by omega, Finset.sum_range_add,
    Finset.sum_eq_zero (s := range p) fun i _ => by simp [strokes]; omega]
  simp [strokes]; decide

theorem strokes_P (p q : ℕ) (hq : 2 ≤ q) : strokes.P p q = 0 := by
  obtain ⟨q, rfl⟩ := Nat.exists_eq_add_of_le hq
  rw [Pic.P, show 2 + q + 1 = 3 + q by omega, Finset.sum_range_add,
    Finset.sum_eq_zero (s := range q) fun i _ => by simp [strokes]; omega]
  simp [strokes]; decide

theorem strokes_YP (p q : ℕ) (hq : 2 ≤ q) : Y strokes.P p q = 0 := by
  obtain ⟨q, rfl⟩ := Nat.exists_eq_add_of_le hq
  rw [Y, Finset.sum_range_add, Finset.sum_eq_zero (s := range q) fun i _ => strokes_P p (2 + i) (by omega)]
  rw [add_zero, Finset.sum_range_succ, Finset.sum_range_one]
  have e0 : strokes.P p 0 = 1 := by rw [Pic.P, Finset.sum_range_one]; rfl
  have e1 : strokes.P p 1 = 1 := by rw [Pic.P, Finset.sum_range_succ, Finset.sum_range_one]; simp [strokes]
  rw [e0, e1]; decide

/-- **The two strokes.**  Every cell with `p ≥ 1`, `q ≥ 2` stays white for ever. -/
theorem two_strokes (p q : ℕ) (hp : 1 ≤ p) (hq : 2 ≤ q) : Bubble 2 strokes p q := by
  refine persistence le_rfl (by decide) ?_
  ext
  · exact strokes_P p q hq
  · exact strokes_R p q hp
  · change ∑ l ∈ range p, strokes.P l q = 0
    exact Finset.sum_eq_zero fun l _ => strokes_P l q hq
  · exact strokes_YP p q hq
  · change ∑ k ∈ range q, strokes.R p k = 0
    exact Finset.sum_eq_zero fun k _ => strokes_R p k hp
  · change ∑ l ∈ range p, Y strokes.P l q = 0
    exact Finset.sum_eq_zero fun l _ => strokes_YP l q hq
end Blanking
end Conant
#print axioms Conant.Blanking.blanking_frame
#print axioms Conant.Blanking.two_strokes
