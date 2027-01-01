import ConantGasket.Graft
open Finset
/-! # Proposition 5.4 (b): when are the interiors of two cells mirror images for ever? -/
namespace Conant
namespace Mirror

/-- `σ_X` (first flag), `σ_Y` (second flag), and `σ_XY = σ_X σ_Y` (both). -/
def sig (dx dy : Bool) (t : Tally (ZMod 2)) : Tally (ZMod 2) :=
  let u : Tally (ZMod 2) := if dy then ⟨t.P, t.R, t.XP, t.YP + t.P, t.YR + t.R, t.XYP + t.XP⟩ else t
  if dx then ⟨u.P, u.R, u.XP + u.P, u.YP, u.YR, u.XYP + u.YP⟩ else u

/-- The matrix `M_{e,f}` of Conant's pen. -/
def kid (e f : ℕ) (t : Tally (ZMod 2)) : Tally (ZMod 2) := t.child 1 e f 0 0

def add (s t : Tally (ZMod 2)) : Tally (ZMod 2) :=
  ⟨s.P + t.P, s.R + t.R, s.XP + t.XP, s.YP + t.YP, s.YR + t.YR, s.XYP + t.XYP⟩

/-- A digit, turned over or not. -/
def turn (d : Bool) (e : ℕ) : ℕ := if d then 1 - e else e

theorem kid_tally (s : Pic (ZMod 2)) (p q : ℕ) {e f : ℕ} (he : e < 2) (hf : f < 2) :
    tally (step 2 s) (2 * p + e) (2 * q + f) = kid e f (tally s p q) := by
  have t2 : tri (ZMod 2) 2 = 1 := by decide
  have tz : ∀ z < 2, tri (ZMod 2) z = 0 := by decide
  rw [tally_step (by decide) he hf, t2, tz e he, tz f hf]; rfl

theorem add_kid (e f : ℕ) (s t : Tally (ZMod 2)) : kid e f (add s t) = add (kid e f s) (kid e f t) := by
  ext <;> simp [kid, add, Tally.child] <;> ring

theorem add_sig (dx dy : Bool) (s t : Tally (ZMod 2)) : sig dx dy (add s t) = add (sig dx dy s) (sig dx dy t) := by
  cases dx <;> cases dy <;> ext <;> simp [sig, add] <;> ring

theorem two_zero (x : ZMod 2) : x + x = 0 := by revert x; decide

/-- **Proposition 5.4 (a)** on tallies of pictures. -/
theorem sig_kid (dx dy : Bool) {e f : ℕ} (he : e < 2) (hf : f < 2) (t : Tally (ZMod 2)) :
    sig dx dy (kid e f t) = kid (turn dx e) (turn dy f) (sig dx dy t) := by
  obtain ⟨a, b, c, d, g, h⟩ := t
  interval_cases e <;> interval_cases f <;> revert dx dy a b c d g h <;> decide +kernel

/-- Position of the mirrored cell in a block of size `2 ^ n`. -/
def cell (d : Bool) (n i : ℕ) : ℕ := if d then 2 ^ n - 1 - i else i
/-- Position of the mirrored line in a block of size `2 ^ n`. -/
def line (d : Bool) (n i : ℕ) : ℕ := if d then 2 ^ n - i else i

/-- The interiors of the cells `(p, q)` of `s` and `(p', q')` of `s'` are mirror images at every later
level: left-right (`dx`), top-bottom (`dy`) or both (half turn). -/
def Same (dx dy : Bool) (s s' : Pic (ZMod 2)) (p q p' q' : ℕ) : Prop :=
  ∀ n, ∀ i < 2 ^ n, ∀ j < 2 ^ n,
    (i ≠ 0 → (levels 2 s n).v (2 ^ n * p + i) (2 ^ n * q + j)
      = (levels 2 s' n).v (2 ^ n * p' + line dx n i) (2 ^ n * q' + cell dy n j)) ∧
    (j ≠ 0 → (levels 2 s n).h (2 ^ n * p + i) (2 ^ n * q + j)
      = (levels 2 s' n).h (2 ^ n * p' + cell dx n i) (2 ^ n * q' + line dy n j))

theorem cell_lt {d : Bool} {n i : ℕ} (h : i < 2 ^ n) : cell d n i < 2 ^ n := by unfold cell; split <;> omega

theorem cell_succ (d : Bool) {n i e : ℕ} (h : i < 2 ^ n) (he : e < 2) :
    cell d (n + 1) (2 * i + e) = 2 * cell d n i + turn d e := by
  unfold cell turn; rw [pow_succ]; split <;> omega

theorem line_odd (d : Bool) {n i : ℕ} (h : i < 2 ^ n) :
    line d (n + 1) (2 * i + 1) = 2 * cell d n i + 1 := by
  unfold cell line; rw [pow_succ]; split <;> omega

theorem line_even (d : Bool) {n i : ℕ} (h : i < 2 ^ n) : line d (n + 1) (2 * i + 0) = 2 * line d n i + 0 := by
  unfold line; rw [pow_succ]; split <;> omega

theorem shape (n p i e : ℕ) : 2 ^ (n + 1) * p + (2 * i + e) = 2 * (2 ^ n * p + i) + e := by rw [pow_succ]; ring

theorem turn_lt (d : Bool) {e : ℕ} (he : e < 2) : turn d e < 2 := by unfold turn; split <;> omega

/-- The tally gives the next lines: `T_e` in the half `e`. -/
def newH (e : ℕ) (t : Tally (ZMod 2)) : ZMod 2 := t.R - t.XP + e * t.P

theorem newH_eq (s : Pic (ZMod 2)) (e p q : ℕ) : T 2 s e p q = newH e (tally s p q) := by
  rw [T_tally (by decide)]; rfl

theorem sig_P (dx dy : Bool) (t : Tally (ZMod 2)) : (sig dx dy t).P = t.P := by cases dx <;> cases dy <;> rfl

theorem sig_H (dx dy : Bool) {e : ℕ} (he : e < 2) (t : Tally (ZMod 2)) :
    newH (turn dx e) (sig dx dy t) = newH e t := by
  obtain ⟨a, b, c, d, g, h⟩ := t
  interval_cases e <;> revert dx dy a b c d g h <;> decide +kernel

theorem tallies (dx dy : Bool) {s s' : Pic (ZMod 2)} {p q p' q' : ℕ}
    (h : tally s' p' q' = sig dx dy (tally s p q)) (n : ℕ) : ∀ i < 2 ^ n, ∀ j < 2 ^ n,
      tally (levels 2 s' n) (2 ^ n * p' + cell dx n i) (2 ^ n * q' + cell dy n j)
        = sig dx dy (tally (levels 2 s n) (2 ^ n * p + i) (2 ^ n * q + j)) := by
  induction n with
  | zero =>
    intro i hi j hj
    obtain rfl : i = 0 := by simpa using hi
    obtain rfl : j = 0 := by simpa using hj
    simpa [cell] using h
  | succ n ih =>
    intro i hi j hj
    have hi' : i / 2 < 2 ^ n := by rw [pow_succ] at hi; omega
    have hj' : j / 2 < 2 ^ n := by rw [pow_succ] at hj; omega
    have hx := Nat.mod_lt i (show 0 < 2 by norm_num)
    have hy := Nat.mod_lt j (show 0 < 2 by norm_num)
    rw [← Nat.div_add_mod i 2, ← Nat.div_add_mod j 2, cell_succ dx hi' hx, cell_succ dy hj' hy,
      shape, shape, shape, shape, levels_succ, levels_succ, kid_tally _ _ _ hx hy,
      kid_tally _ _ _ (turn_lt dx hx) (turn_lt dy hy), ih _ hi' _ hj', sig_kid dx dy hx hy]

/-- Silent cells of the algebra: if `P`, `T_0`, `T_1` vanish here and at the children, all is `0`. -/
theorem silent : ∀ t : Tally (ZMod 2), t.P = 0 → newH 0 t = 0 →
    (∀ e < 2, ∀ f < 2, (kid e f t).P = 0 ∧ newH 0 (kid e f t) = 0) → t = Tally.zero _ := by
  rintro ⟨a, b, c, d, g, h⟩
  revert a b c d g h; decide +kernel

theorem add_zero_iff (s t : Tally (ZMod 2)) (h : add s t = Tally.zero _) : s = t := by
  have two : ∀ x y : ZMod 2, x + y = 0 → x = y := by decide
  simp only [add, Tally.zero, Tally.mk.injEq] at h
  obtain ⟨h1, h2, h3, h4, h5, h6⟩ := h
  exact Tally.ext (two _ _ h1) (two _ _ h2) (two _ _ h3) (two _ _ h4) (two _ _ h5) (two _ _ h6)

/-- **Proposition 5.4 (b).**  The interiors are mirror images for ever if and only if the tallies correspond. -/
theorem same_iff (dx dy : Bool) (s s' : Pic (ZMod 2)) (p q p' q' : ℕ) :
    Same dx dy s s' p q p' q' ↔ tally s' p' q' = sig dx dy (tally s p q) := by
  constructor
  · intro h
    -- the next lines agree in every descendant
    have hP : ∀ n, ∀ i < 2 ^ n, ∀ j < 2 ^ n,
        (levels 2 s n).P (2 ^ n * p + i) (2 ^ n * q + j)
          = (levels 2 s' n).P (2 ^ n * p' + cell dx n i) (2 ^ n * q' + cell dy n j) := by
      intro n i hi j hj
      have k := (h (n + 1) (2 * i + 1) (by rw [pow_succ]; omega) (2 * j + 0) (by rw [pow_succ]; omega)).1 (by omega)
      rw [line_odd dx hi, cell_succ dy hj (by norm_num), shape, shape, shape, shape, levels_succ, levels_succ,
        v_step_pos (by norm_num) (by norm_num) (by norm_num),
        v_step_pos (by norm_num) (by norm_num) (turn_lt dy (by norm_num))] at k
      exact k
    have hH : ∀ n, ∀ i < 2 ^ n, ∀ j < 2 ^ n, ∀ e < 2,
        T 2 (levels 2 s n) e (2 ^ n * p + i) (2 ^ n * q + j)
          = T 2 (levels 2 s' n) (turn dx e) (2 ^ n * p' + cell dx n i) (2 ^ n * q' + cell dy n j) := by
      intro n i hi j hj e he
      have k := (h (n + 1) (2 * i + e) (by rw [pow_succ]; omega) (2 * j + 1) (by rw [pow_succ]; omega)).2 (by omega)
      rw [line_odd dy hj, cell_succ dx hi he, shape, shape, shape, shape, levels_succ, levels_succ,
        h_step_pos he (by norm_num) (by norm_num),
        h_step_pos (turn_lt dx he) (by norm_num) (by norm_num)] at k
      exact k
    let D := add (tally s' p' q') (sig dx dy (tally s p q))
    have z1 : ∀ x y : ZMod 2, x = y → y + x = 0 := by decide
    have z2 : ∀ (e : ℕ) (a b : Tally (ZMod 2)), newH e (add a b) = newH e a + newH e b := by
      intro e a b; simp only [newH, add]; ring
    refine add_zero_iff _ _ (silent D ?_ ?_ ?_)
    · have := hP 0 0 (by norm_num) 0 (by norm_num)
      change (tally s' p' q').P + (sig dx dy (tally s p q)).P = 0
      rw [sig_P]
      exact z1 _ _ (by simpa [cell, tally] using this)
    · rcases Bool.eq_false_or_eq_true dx with hd | hd
      · have := hH 0 0 (by norm_num) 0 (by norm_num) 1 (by norm_num)
        rw [newH_eq, newH_eq] at this
        have e := sig_H dx dy (show 1 < 2 by norm_num) (tally s p q)
        rw [hd] at e this
        change newH 0 (add _ _) = 0
        rw [z2, hd, show newH 0 (sig true dy (tally s p q)) = _ from e]
        exact z1 _ _ (by simpa [cell, turn] using this)
      · have := hH 0 0 (by norm_num) 0 (by norm_num) 0 (by norm_num)
        rw [newH_eq, newH_eq] at this
        have e := sig_H dx dy (show 0 < 2 by norm_num) (tally s p q)
        rw [hd] at e this
        change newH 0 (add _ _) = 0
        rw [z2, hd, show newH 0 (sig false dy (tally s p q)) = _ from e]
        exact z1 _ _ (by simpa [cell, turn] using this)
    · intro e he f hf
      -- write the digits as turned digits
      obtain ⟨e', he', rfl⟩ : ∃ e' < 2, e = turn dx e' := ⟨turn dx e, turn_lt dx he, by
        unfold turn; split <;> omega⟩
      obtain ⟨f', hf', rfl⟩ : ∃ f' < 2, f = turn dy f' := ⟨turn dy f, turn_lt dy hf, by
        unfold turn; split <;> omega⟩
      have k : kid (turn dx e') (turn dy f') D
          = add (tally (levels 2 s' 1) (2 ^ 1 * p' + cell dx 1 e') (2 ^ 1 * q' + cell dy 1 f'))
            (sig dx dy (tally (levels 2 s 1) (2 ^ 1 * p + e') (2 ^ 1 * q + f'))) := by
        have c1 : ∀ d g, g < 2 → cell d 1 g = turn d g := by
          intro d g hg; unfold cell turn; norm_num
        rw [c1 _ _ he', c1 _ _ hf', pow_one, levels_succ, levels_succ, levels_zero, levels_zero,
          kid_tally _ _ _ he' hf', kid_tally _ _ _ (turn_lt dx he') (turn_lt dy hf'), add_kid, sig_kid dx dy he' hf']
      rw [k]
      constructor
      · have := hP 1 e' (by simpa using he') f' (by simpa using hf')
        change (tally _ _ _).P + (sig dx dy _).P = 0
        rw [sig_P]; exact z1 _ _ this
      · rw [z2]
        rcases Bool.eq_false_or_eq_true dx with hd | hd
        · have t := hH 1 e' (by simpa using he') f' (by simpa using hf') 1 (by norm_num)
          rw [newH_eq, newH_eq] at t
          have g := sig_H dx dy (show 1 < 2 by norm_num) (tally (levels 2 s 1) (2 ^ 1 * p + e') (2 ^ 1 * q + f'))
          subst hd
          change newH 0 (sig true dy _) = _ at g
          rw [g]; exact z1 _ _ t
        · have t := hH 1 e' (by simpa using he') f' (by simpa using hf') 0 (by norm_num)
          rw [newH_eq, newH_eq] at t
          have g := sig_H dx dy (show 0 < 2 by norm_num) (tally (levels 2 s 1) (2 ^ 1 * p + e') (2 ^ 1 * q + f'))
          subst hd
          change newH 0 (sig false dy _) = _ at g
          rw [g]; exact z1 _ _ t
  · intro h n
    have ht := tallies dx dy h
    induction n with
    | zero => intro i hi j hj; simp at hi hj; simp [hi, hj]
    | succ n ih =>
      intro i hi j hj
      have hi' : i / 2 < 2 ^ n := by rw [pow_succ] at hi; omega
      have hj' : j / 2 < 2 ^ n := by rw [pow_succ] at hj; omega
      have hx := Nat.mod_lt i (show 0 < 2 by norm_num)
      have hy := Nat.mod_lt j (show 0 < 2 by norm_num)
      have t := ht n _ hi' _ hj'
      constructor
      · intro h0
        rcases Nat.mod_two_eq_zero_or_one i with c | c
        · have hi0 : i / 2 ≠ 0 := by omega
          rw [← Nat.div_add_mod i 2, ← Nat.div_add_mod j 2, c, cell_succ dy hj' hy, line_even dx hi',
            shape, shape, shape, shape, levels_succ, levels_succ, Nat.add_zero, Nat.add_zero,
            v_step_zero hy, v_step_zero (turn_lt dy hy)]
          exact (ih _ hi' _ hj').1 hi0
        · rw [← Nat.div_add_mod i 2, ← Nat.div_add_mod j 2, c, cell_succ dy hj' hy, line_odd dx hi',
            shape, shape, shape, shape, levels_succ, levels_succ,
            v_step_pos (by norm_num) (by norm_num) hy, v_step_pos (by norm_num) (by norm_num) (turn_lt dy hy)]
          have := congrArg Tally.P t
          rw [sig_P] at this; exact this.symm
      · intro h0
        rcases Nat.mod_two_eq_zero_or_one j with c | c
        · have hj0 : j / 2 ≠ 0 := by omega
          rw [← Nat.div_add_mod i 2, ← Nat.div_add_mod j 2, c, cell_succ dx hi' hx, line_even dy hj',
            shape, shape, shape, shape, levels_succ, levels_succ, Nat.add_zero, Nat.add_zero,
            h_step_zero hx, h_step_zero (turn_lt dx hx)]
          exact (ih _ hi' _ hj').2 hj0
        · rw [← Nat.div_add_mod i 2, ← Nat.div_add_mod j 2, c, cell_succ dx hi' hx, line_odd dy hj',
            shape, shape, shape, shape, levels_succ, levels_succ,
            h_step_pos hx (by norm_num) (by norm_num), h_step_pos (turn_lt dx hx) (by norm_num) (by norm_num),
            newH_eq, newH_eq, t, sig_H dx dy hx]
end Mirror
end Conant
#print axioms Conant.Mirror.same_iff
