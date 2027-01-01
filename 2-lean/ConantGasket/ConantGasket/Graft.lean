import ConantGasket.Fill

/-!
# Zero tally is exactly the bubble condition; cut and paste

* `bubble_iff_tally`: for Conant's pen, and from *any* doodle, a cell is a bubble if and only if its
  six sums vanish.  A nonzero tally draws a line within two levels (Theorem 3.1, converse).
* `cut_and_paste` (Theorem 7.1) and `same_inside`: the interior of a cell depends only on its tally.
-/

open Finset

namespace Conant

variable {A : Type*} [CommRing A]

/-! ### The converse of persistence -/

theorem T_tally {b : ℕ} (h0 : (b : A) = 0) (s : Pic A) (e p q : ℕ) :
    T b s e p q = (tally s p q).R - (tally s p q).XP + e * (tally s p q).P := by
  simp [T, tally, h0]; ring

/-- For Conant's pen a cell whose tally is not zero gets a new line inside it at one of the next two
levels, whatever the starting doodle. -/
theorem line_within_two (s : Pic (ZMod 2)) (p q : ℕ) (h : tally s p q ≠ Tally.zero _) :
    ∃ n ≤ 1, ∃ x y, Inside 2 n p q x y ∧
      ((levels 2 s n).P x y ≠ 0 ∨ ∃ e < 2, T 2 (levels 2 s n) e x y ≠ 0) := by
  have key : ∀ P R XP YP YR XYP : ZMod 2, (⟨P, R, XP, YP, YR, XYP⟩ : Tally (ZMod 2)) ≠ Tally.zero _ →
      (P ≠ 0 ∨ R - XP ≠ 0) ∨ ∃ e : Fin 2, ∃ f : Fin 2,
        let t := (⟨P, R, XP, YP, YR, XYP⟩ : Tally (ZMod 2)).child 1 ((e : ℕ) : ZMod 2) ((f : ℕ) : ZMod 2) 0 0
        t.P ≠ 0 ∨ t.R - t.XP ≠ 0 := by decide
  have two : ((2 : ℕ) : ZMod 2) = 0 := by decide
  have tri2 : tri (ZMod 2) 2 = 1 := by decide
  have tri' : ∀ e : Fin 2, tri (ZMod 2) (e : ℕ) = 0 := by decide
  rcases key _ _ _ _ _ _ h with h1 | ⟨e, f, h1⟩
  · refine ⟨0, by omega, p, q, inside_zero 2 p q, ?_⟩
    rcases h1 with h1 | h1
    · exact Or.inl h1
    · refine Or.inr ⟨0, by omega, ?_⟩
      rw [levels_zero, T_tally two]; simpa [tally] using h1
  · refine ⟨1, le_rfl, 2 * p + e, 2 * q + f, (inside_zero 2 p q).child e.2 f.2, ?_⟩
    have ht := tally_step two e.2 f.2 s p q
    rw [tri2, tri', tri'] at ht
    have e1 : levels 2 s 1 = step 2 s := rfl
    rw [e1]
    simp only at h1
    rcases h1 with h1 | h1
    · left; have := congrArg Tally.P ht; intro hz; apply h1
      exact this.symm.trans hz
    · right; refine ⟨0, by omega, ?_⟩
      rw [T_tally two, ht]; simpa [tally] using h1

/-- **Theorem 3.1.**  For Conant's pen, from any doodle, a cell stays empty for ever if and only if
its six sums are even. -/
theorem bubble_iff_tally (s : Pic (ZMod 2)) (p q : ℕ) :
    Bubble 2 s p q ↔ tally s p q = Tally.zero (ZMod 2) := by
  refine ⟨fun h => ?_, persistence le_rfl (by decide)⟩
  by_contra hne
  obtain ⟨n, -, x, y, hin, hxy⟩ := line_within_two s p q hne
  obtain ⟨h1, h2⟩ := (bubble_iff_quiet le_rfl s p q).1 h n x y hin
  rcases hxy with hP | ⟨e, he, hT⟩
  exacts [hP h1, hT (h2 e he)]

/-! ### Cut and paste -/

/-- `XYP`, as a function of the lattice points. -/
def corner (s : Pic A) (x y : ℕ) : A := ∑ l ∈ range x, ∑ k ∈ range y, s.P l k
/-- `YR`, as a function of the lattice points. -/
def cornerR (s : Pic A) (p y : ℕ) : A := ∑ k ∈ range y, s.R p k

/-- The tally in terms of `corner` and `cornerR`. -/
theorem tally_corner (s : Pic A) (p q : ℕ) : tally s p q =
    ⟨corner s (p + 1) (q + 1) - corner s p (q + 1) - corner s (p + 1) q + corner s p q,
     cornerR s p (q + 1) - cornerR s p q, corner s p (q + 1) - corner s p q,
     corner s (p + 1) q - corner s p q, cornerR s p q, corner s p q⟩ := by
  ext <;> simp only [tally, corner, cornerR, X, Y, Finset.sum_range_succ, Finset.sum_add_distrib] <;> ring

/-- Any two arrays that vanish on the edges come from a picture. -/
theorem exists_pic (a r : ℕ → ℕ → A) (h1 : ∀ y, a 0 y = 0) (h2 : ∀ x, a x 0 = 0)
    (h3 : ∀ p, r p 0 = 0) : ∃ s : Pic A, corner s = a ∧ cornerR s = r := by
  let P : ℕ → ℕ → A := fun p q => a (p + 1) (q + 1) - a p (q + 1) - a (p + 1) q + a p q
  let R : ℕ → ℕ → A := fun p q => r p (q + 1) - r p q
  let d : (ℕ → A) → ℕ → A := fun F k => if k = 0 then F 0 else F k - F (k - 1)
  have hd : ∀ (F : ℕ → A) n, ∑ k ∈ range (n + 1), d F k = F n := by
    intro F n
    induction n with
    | zero => simp [d]
    | succ n ih => rw [Finset.sum_range_succ, ih]; simp [d]
  let s : Pic A := ⟨fun p q => d (fun k => R k q) p, fun p q => d (P p) q⟩
  have hP : ∀ p q, s.P p q = P p q := fun p q => hd (P p) q
  have hR : ∀ p q, s.R p q = R p q := fun p q => hd (fun k => R k q) p
  refine ⟨s, ?_, ?_⟩
  · funext x y
    have inner : ∀ l, ∑ k ∈ range y, P l k = a (l + 1) y - a l y := by
      intro l
      have := Finset.sum_range_sub (fun k => a (l + 1) k - a l k) y
      rw [h2, h2] at this
      rw [← sub_zero (a (l + 1) y - a l y), ← sub_self (0 : A), ← this]
      exact Finset.sum_congr rfl fun k _ => by simp only [P]; ring
    simp only [corner, hP, inner]
    rw [Finset.sum_range_sub (fun l => a l y), h1, sub_zero]
  · funext p y
    simp only [cornerR, hR, R]
    rw [Finset.sum_range_sub (fun k => r p k), h3, sub_zero]

/-- Two cells touch if they are equal or neighbours, diagonals included. -/
def Touch (p q p' q' : ℕ) : Prop := p ≤ p' + 1 ∧ p' ≤ p + 1 ∧ q ≤ q' + 1 ∧ q' ≤ q + 1

/-- **Cut and paste (Theorem 7.1).**  For any two pictures and any set `S` of cells there is a picture
with the tallies of `D₂` on `S` and those of `D₁` on every cell that neither is in `S` nor touches it. -/
theorem cut_and_paste (D₁ D₂ : Pic A) (S : Set (ℕ × ℕ)) : ∃ D : Pic A,
    (∀ p q, (p, q) ∈ S → tally D p q = tally D₂ p q) ∧
    (∀ p q, (∀ p' q', (p', q') ∈ S → ¬ Touch p q p' q') → tally D p q = tally D₁ p q) := by
  classical
  let near : ℕ → ℕ → Prop := fun x y => ∃ p q, (p, q) ∈ S ∧ (x = p ∨ x = p + 1) ∧ (y = q ∨ y = q + 1)
  let nearR : ℕ → ℕ → Prop := fun x y => ∃ q, (x, q) ∈ S ∧ (y = q ∨ y = q + 1)
  obtain ⟨D, ha, hr⟩ := exists_pic
    (fun x y => if near x y then corner D₂ x y else corner D₁ x y)
    (fun x y => if nearR x y then cornerR D₂ x y else cornerR D₁ x y)
    (fun y => by simp [corner]) (fun x => by simp [corner]) (fun p => by simp [cornerR])
  refine ⟨D, fun p q hS => ?_, fun p q hS => ?_⟩
  · have n1 : near p q := ⟨p, q, hS, Or.inl rfl, Or.inl rfl⟩
    have n2 : near (p + 1) q := ⟨p, q, hS, Or.inr rfl, Or.inl rfl⟩
    have n3 : near p (q + 1) := ⟨p, q, hS, Or.inl rfl, Or.inr rfl⟩
    have n4 : near (p + 1) (q + 1) := ⟨p, q, hS, Or.inr rfl, Or.inr rfl⟩
    have r1 : nearR p q := ⟨q, hS, Or.inl rfl⟩
    have r2 : nearR p (q + 1) := ⟨q, hS, Or.inr rfl⟩
    rw [tally_corner, tally_corner, ha, hr]
    simp only [n1, n2, n3, n4, r1, r2, ite_true]
  · have far : ∀ i j, i ≤ 1 → j ≤ 1 → ¬ near (p + i) (q + j) := by
      rintro i j hi hj ⟨p', q', h, h1, h2⟩
      exact hS p' q' h ⟨by omega, by omega, by omega, by omega⟩
    have farR : ∀ j, j ≤ 1 → ¬ nearR p (q + j) := by
      rintro j hj ⟨q', h, h2⟩
      exact hS p q' h ⟨by omega, by omega, by omega, by omega⟩
    have n1 := far 0 0 (by omega) (by omega)
    have n2 := far 1 0 (by omega) (by omega)
    have n3 := far 0 1 (by omega) (by omega)
    have n4 := far 1 1 (by omega) (by omega)
    have r1 := farR 0 (by omega)
    have r2 := farR 1 (by omega)
    simp only [Nat.add_zero] at n1 n2 n3 r1
    rw [tally_corner, tally_corner, ha, hr]
    simp only [n1, n2, n3, n4, r1, r2, ite_false]

/-- **Lines added inside a cell depend only on its tally** (`b = 0` in the ring of colours). -/
theorem same_inside {b : ℕ} (hb : 2 ≤ b) (h0 : (b : A) = 0) {s s' : Pic A} {p q p' q' : ℕ}
    (h : tally s p q = tally s' p' q') (n : ℕ) : ∀ i < b ^ n, ∀ j < b ^ n,
      tally (levels b s n) (b ^ n * p + i) (b ^ n * q + j)
        = tally (levels b s' n) (b ^ n * p' + i) (b ^ n * q' + j) ∧
      (i ≠ 0 → (levels b s n).v (b ^ n * p + i) (b ^ n * q + j)
        = (levels b s' n).v (b ^ n * p' + i) (b ^ n * q' + j)) ∧
      (j ≠ 0 → (levels b s n).h (b ^ n * p + i) (b ^ n * q + j)
        = (levels b s' n).h (b ^ n * p' + i) (b ^ n * q' + j)) := by
  have hb0 : 0 < b := by omega
  induction n with
  | zero =>
    intro i hi j hj
    obtain rfl : i = 0 := by simpa using hi
    obtain rfl : j = 0 := by simpa using hj
    simpa using h
  | succ n ih =>
    intro i hi j hj
    have hi' : i / b < b ^ n := Nat.div_lt_of_lt_mul (by rwa [← pow_succ'])
    have hj' : j / b < b ^ n := Nat.div_lt_of_lt_mul (by rwa [← pow_succ'])
    obtain ⟨t, hv, hh⟩ := ih _ hi' _ hj'
    have ex : ∀ p i, b ^ (n + 1) * p + i = b * (b ^ n * p + i / b) + i % b := by
      intro p i
      conv_lhs => rw [← Nat.div_add_mod i b]
      rw [pow_succ']; ring
    have mi := Nat.mod_lt i hb0
    have mj := Nat.mod_lt j hb0
    rw [levels_succ, levels_succ, ex p, ex q, ex p', ex q']
    refine ⟨?_, fun hi0 => ?_, fun hj0 => ?_⟩
    · rw [tally_step h0 mi mj, tally_step h0 mi mj, t]
    · by_cases hm : i % b = 0
      · rw [hm, Nat.add_zero, Nat.add_zero, v_step_zero mj, v_step_zero mj]
        exact hv fun h => hi0 (by rw [← Nat.div_add_mod i b, h, hm, Nat.mul_zero])
      · rw [v_step_pos mi hm mj, v_step_pos mi hm mj]
        exact congrArg Tally.P t
    · by_cases hm : j % b = 0
      · rw [hm, Nat.add_zero, Nat.add_zero, h_step_zero mi, h_step_zero mi]
        exact hh fun h => hj0 (by rw [← Nat.div_add_mod j b, h, hm, Nat.mul_zero])
      · rw [h_step_pos mi mj hm, h_step_pos mi mj hm, T_tally h0, T_tally h0, t]

end Conant
