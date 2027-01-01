import Mirror
open Finset
/-! # Corollary 5.5: five endless families of colour-symmetric strips -/
namespace Conant
namespace Trains
open Mirror

/-- Conant's gasket after `n` levels. -/
def page (n : ℕ) : Pic (ZMod 2) := levels 2 (blank (ZMod 2)) n

/-- Tallies of the page, read off the binary digits. -/
def tl : ℕ → ℕ → ℕ → Tally (ZMod 2)
  | 0, _, _ => ⟨1, 1, 0, 0, 0, 0⟩
  | n + 1, x, y => kid (x % 2) (y % 2) (tl n (x / 2) (y / 2))
/-- Colours of left sides. -/
def vl : ℕ → ℕ → ℕ → ZMod 2
  | 0, _, _ => 1
  | n + 1, x, y => if x % 2 = 0 then vl n (x / 2) (y / 2) else (tl n (x / 2) (y / 2)).P
/-- Colours of top sides. -/
def hl : ℕ → ℕ → ℕ → ZMod 2
  | 0, _, _ => 1
  | n + 1, x, y => if y % 2 = 0 then hl n (x / 2) (y / 2) else newH (x % 2) (tl n (x / 2) (y / 2))

theorem read (n : ℕ) : ∀ x < 2 ^ n, ∀ y < 2 ^ n,
    tally (page n) x y = tl n x y ∧ (page n).v x y = vl n x y ∧ (page n).h x y = hl n x y := by
  induction n with
  | zero =>
    intro x hx y hy
    obtain rfl : x = 0 := by simpa using hx
    obtain rfl : y = 0 := by simpa using hy
    exact ⟨tally_blank, by simp [page, blank, vl], by simp [page, blank, hl]⟩
  | succ n ih =>
    intro x hx y hy
    rw [pow_succ] at hx hy
    obtain ⟨t, v, h⟩ := ih (x / 2) (by omega) (y / 2) (by omega)
    have mx := Nat.mod_lt x (show 0 < 2 by norm_num)
    have my := Nat.mod_lt y (show 0 < 2 by norm_num)
    have e : page (n + 1) = step 2 (page n) := levels_succ _ _ _
    refine ⟨?_, ?_, ?_⟩
    · conv_lhs => rw [e, ← digits_eq 2 x, ← digits_eq 2 y]
      rw [kid_tally _ _ _ mx my, t]; rfl
    · conv_lhs => rw [e, ← digits_eq 2 x, ← digits_eq 2 y]
      rw [vl]; split_ifs with c
      · rw [c, Nat.add_zero, v_step_zero my, v]
      · rw [v_step_pos mx c my, ← t]; rfl
    · conv_lhs => rw [e, ← digits_eq 2 x, ← digits_eq 2 y]
      rw [hl]; split_ifs with c
      · rw [c, Nat.add_zero, h_step_zero mx, h]
      · rw [h_step_pos mx my c, newH_eq, t]

theorem tl_kid (n x y : ℕ) {e f : ℕ} (he : e < 2) (hf : f < 2) :
    tl (n + 1) (2 * x + e) (2 * y + f) = kid e f (tl n x y) := by
  rw [tl]; congr 1 <;> [skip; skip; congr 1] <;> omega

/-- The row that goes with row `y` of the strip of length `l`: itself, or turned over. -/
def row (flip : Bool) (r l y : ℕ) : ℕ := if flip then 2 * r + l - 1 - y else y

/-- Defect of the two cells left and right of a vertical axis. -/
def dV (flip : Bool) (n a r l y : ℕ) : Tally (ZMod 2) :=
  add (tl n (a - 1) y) (sig true flip (tl n a (row flip r l y)))
/-- Defect of the two cells above and below a horizontal axis. -/
def dH (n a x : ℕ) : Tally (ZMod 2) := add (tl n x (a - 1)) (sig false true (tl n x a))

/-- The closed class `{101000, 101101}`. -/
def classV (t : Tally (ZMod 2)) : Prop := t = ⟨1,0,1,0,0,0⟩ ∨ t = ⟨1,0,1,1,0,1⟩
/-- The closed class `{010010}`. -/
def classR (t : Tally (ZMod 2)) : Prop := t = ⟨0,1,0,0,1,0⟩
/-- The closed class `{100100, 111111}`. -/
def classP (t : Tally (ZMod 2)) : Prop := t = ⟨1,0,0,1,0,0⟩ ∨ t = ⟨1,1,1,1,1,1⟩
instance : DecidablePred classV := fun _ => inferInstanceAs (Decidable (_ ∨ _))
instance : DecidablePred classR := fun _ => inferInstanceAs (Decidable (_ = _))
instance : DecidablePred classP := fun _ => inferInstanceAs (Decidable (_ ∨ _))

theorem closedV : ∀ t, classV t → ∀ f < 2, classV (kid 1 f t) := by rintro t (rfl | rfl) <;> decide
theorem closedR : ∀ t, classR t → ∀ e < 2, classR (kid e 1 t) := by rintro t rfl; decide
theorem closedP : ∀ t, classP t → ∀ e < 2, classP (kid e 1 t) := by rintro t (rfl | rfl) <;> decide

theorem sig_right (flip : Bool) {f : ℕ} (hf : f < 2) (t : Tally (ZMod 2)) :
    sig true flip (kid 0 (turn flip f) t) = kid 1 f (sig true flip t) := by
  obtain ⟨a, b, c, d, g, h⟩ := t
  interval_cases f <;> revert flip a b c d g h <;> decide +kernel
theorem sig_down {e f : ℕ} (he : e < 2) (hf : f < 2) (t : Tally (ZMod 2)) :
    sig false true (kid e (1 - f) t) = kid e f (sig false true t) := by
  obtain ⟨a, b, c, d, g, h⟩ := t
  interval_cases e <;> interval_cases f <;> revert a b c d g h <;> decide +kernel

theorem newH_add (e : ℕ) (a b : Tally (ZMod 2)) : newH e (add a b) = newH e a + newH e b := by
  simp only [newH, add]; ring
theorem opp (x y : ZMod 2) (h : x + y = 0) : x = y := by revert x y; decide

/-- At a vertical axis `a 2^t`, in the rows `r 2^t ≤ y < (r + l) 2^t` of the page after `n + t` levels: the
horizontals agree at the axis, and of the verticals at distance `2^k ≤ 2^t` left and right exactly one is
drawn.  With `flip` the right side is read upside down, so the symmetry is a half turn. -/
def VTrain (flip : Bool) (n a r l t : ℕ) : Prop := ∀ y, r * 2 ^ t ≤ y → y < (r + l) * 2 ^ t →
  classV (dV flip (n + t) (a * 2 ^ t) (r * 2 ^ t) (l * 2 ^ t) y) ∧
  (y ≠ r * 2 ^ t → hl (n + t) (a * 2 ^ t - 1) y
    = hl (n + t) (a * 2 ^ t) (if flip then 2 * (r * 2 ^ t) + l * 2 ^ t - y else y)) ∧
  ∀ k ≤ t, vl (n + t) (a * 2 ^ t - 2 ^ k) y
    + vl (n + t) (a * 2 ^ t + 2 ^ k) (row flip (r * 2 ^ t) (l * 2 ^ t) y) = 1

theorem vtrain (flip : Bool) {n a r l : ℕ} (ha : 0 < a) (h0 : VTrain flip n a r l 0) :
    ∀ t, VTrain flip n a r l t := by
  intro t
  induction t with
  | zero => exact h0
  | succ t ih =>
    unfold VTrain at ih
    intro y h1 h2
    set w := 2 ^ t with hw
    have hw0 : 0 < w := by positivity
    have e2 : 2 ^ (t + 1) = 2 * w := by rw [pow_succ]; ring
    have ea : a * 2 ^ (t + 1) = 2 * (a * w) := by rw [e2]; ring
    have er : r * 2 ^ (t + 1) = 2 * (r * w) := by rw [e2]; ring
    have el : l * 2 ^ (t + 1) = 2 * (l * w) := by rw [e2]; ring
    have erl : (r + l) * 2 ^ (t + 1) = 2 * (r * w) + 2 * (l * w) := by rw [e2]; ring
    have erl' : (r + l) * w = r * w + l * w := by ring
    have haw : 0 < a * w := Nat.mul_pos ha hw0
    have hdist : ∀ k ≤ t, 2 ^ k ≤ a * w := fun k hk =>
      (Nat.pow_le_pow_right (by norm_num) hk).trans (Nat.le_mul_of_pos_left _ ha)
    rw [er] at h1
    rw [erl] at h2
    obtain ⟨c1, c2, c3⟩ := ih (y / 2) (by omega) (by rw [erl']; omega)
    rw [ea, er, el, ← Nat.add_assoc]
    generalize a * w = α at *
    generalize r * w = ρ at *
    generalize l * w = ν at *
    have my := Nat.mod_lt y (show 0 < 2 by norm_num)
    have hr : row flip (2 * ρ) (2 * ν) y = 2 * row flip ρ ν (y / 2) + turn flip (y % 2) := by
      unfold row turn; split <;> omega
    have hP := fun (c : classV (dV flip (n + t) α ρ ν (y / 2))) =>
      (show (dV flip (n + t) α ρ ν (y / 2)).P = 1 by rcases c with c | c <;> rw [c])
    refine ⟨?_, ?_, ?_⟩
    · have k : dV flip (n + t + 1) (2 * α) (2 * ρ) (2 * ν) y = kid 1 (y % 2) (dV flip (n + t) α ρ ν (y / 2)) := by
        unfold dV
        rw [hr, add_kid, show 2 * α - 1 = 2 * (α - 1) + 1 by omega]
        conv_lhs => rw [← digits_eq 2 y, ← Nat.add_zero (2 * α)]
        rw [show (2 * (y / 2) + y % 2) / 2 = y / 2 by omega, show (2 * (y / 2) + y % 2) % 2 = y % 2 by omega,
          tl_kid _ _ _ (by norm_num) my, tl_kid _ _ _ (by norm_num) (turn_lt flip my)]
        rw [sig_right flip my]
      rw [k]; exact closedV _ c1 _ my
    · intro hne
      rw [hl, hl]
      rcases Nat.mod_two_eq_zero_or_one y with c | c
      · rw [ite_eq_left c, ite_eq_left (by split <;> omega), show (2 * α - 1) / 2 = α - 1 by omega,
          show 2 * α / 2 = α by omega, c2 (by omega)]
        congr 1; split <;> omega
      · rw [ite_eq_right (by omega), ite_eq_right (by split <;> omega), show (2 * α - 1) / 2 = α - 1 by omega,
          show 2 * α / 2 = α by omega, show (2 * α - 1) % 2 = 1 by omega, show 2 * α % 2 = 0 by omega]
        have t1 : newH 1 (dV flip (n + t) α ρ ν (y / 2)) = 0 := by rcases c1 with c | c <;> rw [c] <;> decide
        rw [dV, newH_add] at t1
        have g := sig_H true flip (show 0 < 2 by norm_num) (tl (n + t) α (row flip ρ ν (y / 2)))
        rw [show newH 1 (sig true flip _) = _ from g] at t1
        rw [opp _ _ t1]
        congr 2; unfold row; split <;> omega
    · intro k hk
      rw [vl, vl]
      cases k with
      | zero =>
        rw [pow_zero, ite_eq_right (by omega), ite_eq_right (by omega), show (2 * α - 1) / 2 = α - 1 by omega,
          show (2 * α + 1) / 2 = α by omega, hr]
        have := hP c1
        change _ + (sig true flip _).P = 1 at this
        rw [sig_P] at this
        rw [← this]; congr 3; have := turn_lt flip my; omega
      | succ k =>
        have := hdist k (by omega)
        have d := c3 k (by omega)
        rw [pow_succ, ite_eq_left (by omega), ite_eq_left (by omega), show (2 * α - 2 ^ k * 2) / 2 = α - 2 ^ k by omega,
          show (2 * α + 2 ^ k * 2) / 2 = α + 2 ^ k by omega, hr]
        rw [← d]; congr 2; have := turn_lt flip my; omega

/-- At a horizontal axis `a 2^t`, in the columns `r 2^t ≤ x < (r + l) 2^t`: the verticals agree at the axis,
and of the horizontals at distance `2^k ≤ 2^t` above and below exactly one is drawn. -/
def HTrain (n a r l t : ℕ) : Prop := ∀ x, r * 2 ^ t ≤ x → x < (r + l) * 2 ^ t →
  classR (dH (n + t) (a * 2 ^ t) x) ∧
  (x ≠ r * 2 ^ t → vl (n + t) x (a * 2 ^ t - 1) = vl (n + t) x (a * 2 ^ t)) ∧
  ∀ k ≤ t, hl (n + t) x (a * 2 ^ t - 2 ^ k) + hl (n + t) x (a * 2 ^ t + 2 ^ k) = 1

/-- The other kind: exactly one of the two verticals that meet the axis is drawn, and the horizontals at
distance `1` agree in even columns and differ in odd ones. -/
def PTrain (n a r l t : ℕ) : Prop := ∀ x, r * 2 ^ t ≤ x → x < (r + l) * 2 ^ t →
  classP (dH (n + t) (a * 2 ^ t) x) ∧
  (x ≠ r * 2 ^ t → vl (n + t) x (a * 2 ^ t - 1) + vl (n + t) x (a * 2 ^ t) = 1) ∧
  hl (n + t) x (a * 2 ^ t - 1) + hl (n + t) x (a * 2 ^ t + 1) = (x % 2 : ℕ)

theorem dH_kid (n α x : ℕ) (h : 0 < α) : dH (n + 1) (2 * α) x = kid (x % 2) 1 (dH n α (x / 2)) := by
  have mx := Nat.mod_lt x (show 0 < 2 by norm_num)
  unfold dH
  rw [add_kid, show 2 * α - 1 = 2 * (α - 1) + 1 by omega]
  conv_lhs => rw [← digits_eq 2 x, ← Nat.add_zero (2 * α)]
  rw [tl_kid _ _ _ mx (by norm_num), tl_kid _ _ _ mx (by norm_num)]
  rw [show sig false true (kid (x % 2) 0 _) = _ from sig_down mx (show 1 < 2 by norm_num) _]

theorem dH_P (n a x : ℕ) : (dH n a x).P = (tl n x (a - 1)).P + (tl n x a).P := by
  change _ + (sig false true _).P = _; rw [sig_P]
theorem dH_H (n a x : ℕ) {e : ℕ} (he : e < 2) :
    newH e (dH n a x) = newH e (tl n x (a - 1)) + newH e (tl n x a) := by
  rw [dH, newH_add, show newH e (sig false true _) = _ from sig_H false true he _]

theorem htrain {n a r l : ℕ} (ha : 0 < a) (h0 : HTrain n a r l 0) : ∀ t, HTrain n a r l t := by
  intro t
  induction t with
  | zero => exact h0
  | succ t ih =>
    unfold HTrain at ih
    intro x h1 h2
    set w := 2 ^ t with hw
    have hw0 : 0 < w := by positivity
    have e2 : 2 ^ (t + 1) = 2 * w := by rw [pow_succ]; ring
    have ea : a * 2 ^ (t + 1) = 2 * (a * w) := by rw [e2]; ring
    have er : r * 2 ^ (t + 1) = 2 * (r * w) := by rw [e2]; ring
    have erl : (r + l) * 2 ^ (t + 1) = 2 * (r * w) + 2 * (l * w) := by rw [e2]; ring
    have erl' : (r + l) * w = r * w + l * w := by ring
    have haw : 0 < a * w := Nat.mul_pos ha hw0
    have hdist : ∀ k ≤ t, 2 ^ k ≤ a * w := fun k hk =>
      (Nat.pow_le_pow_right (by norm_num) hk).trans (Nat.le_mul_of_pos_left _ ha)
    rw [er] at h1
    rw [erl] at h2
    obtain ⟨c1, c2, c3⟩ := ih (x / 2) (by omega) (by rw [erl']; omega)
    rw [ea, er, ← Nat.add_assoc]
    generalize a * w = α at *
    generalize r * w = ρ at *
    have mx := Nat.mod_lt x (show 0 < 2 by norm_num)
    refine ⟨by rw [dH_kid _ _ _ haw]; exact closedR _ c1 _ mx, fun hne => ?_, fun k hk => ?_⟩
    · rw [vl, vl, show (2 * α - 1) / 2 = α - 1 by omega, show 2 * α / 2 = α by omega]
      rcases Nat.mod_two_eq_zero_or_one x with c | c
      · rw [ite_eq_left c, ite_eq_left c, c2 (by omega)]
      · rw [ite_eq_right (by omega), ite_eq_right (by omega)]
        refine opp _ _ ?_
        rw [← dH_P, show dH _ _ _ = _ from c1]
    · rw [hl, hl]
      cases k with
      | zero =>
        rw [pow_zero, ite_eq_right (by omega), ite_eq_right (by omega), show (2 * α - 1) / 2 = α - 1 by omega,
          show (2 * α + 1) / 2 = α by omega, ← dH_H _ _ _ mx, show dH _ _ _ = _ from c1]
        generalize x % 2 = e at mx; interval_cases e <;> decide
      | succ k =>
        have := hdist k (by omega)
        have d := c3 k (by omega)
        rw [pow_succ, ite_eq_left (by omega), ite_eq_left (by omega), show (2 * α - 2 ^ k * 2) / 2 = α - 2 ^ k by omega,
          show (2 * α + 2 ^ k * 2) / 2 = α + 2 ^ k by omega]
        exact d

theorem ptrain {n a r l : ℕ} (ha : 0 < a) (h0 : PTrain n a r l 0) : ∀ t, PTrain n a r l t := by
  intro t
  induction t with
  | zero => exact h0
  | succ t ih =>
    unfold PTrain at ih
    intro x h1 h2
    set w := 2 ^ t with hw
    have hw0 : 0 < w := by positivity
    have e2 : 2 ^ (t + 1) = 2 * w := by rw [pow_succ]; ring
    have ea : a * 2 ^ (t + 1) = 2 * (a * w) := by rw [e2]; ring
    have er : r * 2 ^ (t + 1) = 2 * (r * w) := by rw [e2]; ring
    have erl : (r + l) * 2 ^ (t + 1) = 2 * (r * w) + 2 * (l * w) := by rw [e2]; ring
    have erl' : (r + l) * w = r * w + l * w := by ring
    have haw : 0 < a * w := Nat.mul_pos ha hw0
    rw [er] at h1
    rw [erl] at h2
    obtain ⟨c1, c2, c3⟩ := ih (x / 2) (by omega) (by rw [erl']; omega)
    rw [ea, er, ← Nat.add_assoc]
    generalize a * w = α at *
    generalize r * w = ρ at *
    have mx := Nat.mod_lt x (show 0 < 2 by norm_num)
    refine ⟨by rw [dH_kid _ _ _ haw]; exact closedP _ c1 _ mx, fun hne => ?_, ?_⟩
    · rw [vl, vl, show (2 * α - 1) / 2 = α - 1 by omega, show 2 * α / 2 = α by omega]
      rcases Nat.mod_two_eq_zero_or_one x with c | c
      · rw [ite_eq_left c, ite_eq_left c, c2 (by omega)]
      · rw [ite_eq_right (by omega), ite_eq_right (by omega), ← dH_P]
        rcases c1 with c | c <;> rw [c]
    · rw [hl, hl, ite_eq_right (by omega), ite_eq_right (by omega), show (2 * α - 1) / 2 = α - 1 by omega,
        show (2 * α + 1) / 2 = α by omega, ← dH_H _ _ _ mx]
      generalize x % 2 = e at mx
      rcases c1 with c | c <;> rw [c] <;> interval_cases e <;> decide

/-- McIlroy's train: column `6 * 2^t`, rows `0` to `8 * 2^t`, a half turn. -/
theorem train1 (t : ℕ) : VTrain true 3 6 0 8 t := by
  refine vtrain true (by norm_num) ?_ t
  intro y _ h2; norm_num at h2
  interval_cases y <;> decide +kernel
/-- Column `8 * 2^t`, rows `16 * 2^t` to `32 * 2^t`, a mirror. -/
theorem train2 (t : ℕ) : VTrain false 5 8 16 16 t := by
  refine vtrain false (by norm_num) ?_ t
  intro y h1 h2; norm_num at h1 h2
  interval_cases y <;> decide +kernel
/-- Column `12 * 2^t`, rows `32 * 2^t` to `48 * 2^t`, a mirror. -/
theorem train3 (t : ℕ) : VTrain false 6 12 32 16 t := by
  refine vtrain false (by norm_num) ?_ t
  intro y h1 h2; norm_num at h1 h2
  interval_cases y <;> decide +kernel
/-- Row `16 * 2^t`, columns `16 * 2^t` to `32 * 2^t`, a mirror. -/
theorem train4 (t : ℕ) : HTrain 5 16 16 16 t := by
  refine htrain (by norm_num) ?_ t
  intro x h1 h2; norm_num at h1 h2
  interval_cases x <;> decide +kernel
/-- Row `8 * 2^t`, columns `0` to `8 * 2^t`, a mirror. -/
theorem train5 (t : ℕ) : PTrain 4 8 0 8 t := by
  refine ptrain (by norm_num) ?_ t
  intro x _ h2; norm_num at h2
  interval_cases x <;> decide +kernel

/-- **Corollary 5.5** for the drawing itself (`page n` is Conant's gasket after `n` levels). -/
theorem trains (t : ℕ) :
    -- column `6 * 2^t`, half turn
    (∀ y, 0 < y → y < 8 * 2 ^ t →
      (page (3 + t)).h (6 * 2 ^ t - 1) y = (page (3 + t)).h (6 * 2 ^ t) (8 * 2 ^ t - y)) ∧
    (∀ k ≤ t, ∀ y < 8 * 2 ^ t,
      (page (3 + t)).v (6 * 2 ^ t - 2 ^ k) y + (page (3 + t)).v (6 * 2 ^ t + 2 ^ k) (8 * 2 ^ t - 1 - y) = 1) ∧
    -- column `8 * 2^t`, mirror
    (∀ y, 16 * 2 ^ t < y → y < 32 * 2 ^ t →
      (page (5 + t)).h (8 * 2 ^ t - 1) y = (page (5 + t)).h (8 * 2 ^ t) y) ∧
    (∀ k ≤ t, ∀ y, 16 * 2 ^ t ≤ y → y < 32 * 2 ^ t →
      (page (5 + t)).v (8 * 2 ^ t - 2 ^ k) y + (page (5 + t)).v (8 * 2 ^ t + 2 ^ k) y = 1) ∧
    -- column `12 * 2^t`, mirror
    (∀ y, 32 * 2 ^ t < y → y < 48 * 2 ^ t →
      (page (6 + t)).h (12 * 2 ^ t - 1) y = (page (6 + t)).h (12 * 2 ^ t) y) ∧
    (∀ k ≤ t, ∀ y, 32 * 2 ^ t ≤ y → y < 48 * 2 ^ t →
      (page (6 + t)).v (12 * 2 ^ t - 2 ^ k) y + (page (6 + t)).v (12 * 2 ^ t + 2 ^ k) y = 1) ∧
    -- row `16 * 2^t`, mirror
    (∀ x, 16 * 2 ^ t < x → x < 32 * 2 ^ t →
      (page (5 + t)).v x (16 * 2 ^ t - 1) = (page (5 + t)).v x (16 * 2 ^ t)) ∧
    (∀ k ≤ t, ∀ x, 16 * 2 ^ t ≤ x → x < 32 * 2 ^ t →
      (page (5 + t)).h x (16 * 2 ^ t - 2 ^ k) + (page (5 + t)).h x (16 * 2 ^ t + 2 ^ k) = 1) ∧
    -- row `8 * 2^t`, mirror
    (∀ x, 0 < x → x < 8 * 2 ^ t →
      (page (4 + t)).v x (8 * 2 ^ t - 1) + (page (4 + t)).v x (8 * 2 ^ t) = 1) ∧
    (∀ x < 8 * 2 ^ t,
      (page (4 + t)).h x (8 * 2 ^ t - 1) + (page (4 + t)).h x (8 * 2 ^ t + 1) = (x % 2 : ℕ)) := by
  have hw : 0 < 2 ^ t := by positivity
  have hk : ∀ k ≤ t, 2 ^ k ≤ 2 ^ t := fun k h => Nat.pow_le_pow_right (by norm_num) h
  have H : ∀ n x y, x < 2 ^ n * 2 ^ t → y < 2 ^ n * 2 ^ t → (page (n + t)).h x y = hl (n + t) x y :=
    fun n x y hx hy => (read _ x (by rwa [pow_add]) y (by rwa [pow_add])).2.2
  have V : ∀ n x y, x < 2 ^ n * 2 ^ t → y < 2 ^ n * 2 ^ t → (page (n + t)).v x y = vl (n + t) x y :=
    fun n x y hx hy => (read _ x (by rwa [pow_add]) y (by rwa [pow_add])).2.1
  have t1 := train1 t
  have t2 := train2 t
  have t3 := train3 t
  have t4 := train4 t
  have t5 := train5 t
  unfold VTrain at t1 t2 t3
  unfold HTrain at t4
  unfold PTrain at t5
  generalize 2 ^ t = w at *
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_⟩
  · intro y h1 h2
    rw [H 3 _ _ (by omega) (by omega), H 3 _ _ (by omega) (by omega), (t1 y (by omega) (by omega)).2.1 (by omega)]
    congr 1; simp
  · intro k h y h1
    have := hk k h
    rw [V 3 _ _ (Nat.sub_lt_of_lt (by omega)) (by omega), V 3 _ _ (by omega) (by omega), ← (t1 y (by omega) (by omega)).2.2 k h]
    congr 2; simp [row]
  · intro y h1 h2
    rw [H 5 _ _ (by omega) (by omega), H 5 _ _ (by omega) (by omega), (t2 y (by omega) (by omega)).2.1 (by omega)]
    rfl
  · intro k h y h1 h2
    have := hk k h
    rw [V 5 _ _ (Nat.sub_lt_of_lt (by omega)) (by omega), V 5 _ _ (by omega) (by omega), ← (t2 y (by omega) (by omega)).2.2 k h]
    rfl
  · intro y h1 h2
    rw [H 6 _ _ (by omega) (by omega), H 6 _ _ (by omega) (by omega), (t3 y (by omega) (by omega)).2.1 (by omega)]
    rfl
  · intro k h y h1 h2
    have := hk k h
    rw [V 6 _ _ (Nat.sub_lt_of_lt (by omega)) (by omega), V 6 _ _ (by omega) (by omega), ← (t3 y (by omega) (by omega)).2.2 k h]
    rfl
  · intro x h1 h2
    rw [V 5 _ _ (by omega) (by omega), V 5 _ _ (by omega) (by omega), (t4 x (by omega) (by omega)).2.1 (by omega)]
  · intro k h x h1 h2
    have := hk k h
    rw [H 5 _ _ (by omega) (Nat.sub_lt_of_lt (by omega)), H 5 _ _ (by omega) (by omega), ← (t4 x (by omega) (by omega)).2.2 k h]
  · intro x h1 h2
    rw [V 4 _ _ (by omega) (by omega), V 4 _ _ (by omega) (by omega), (t5 x (by omega) (by omega)).2.1 (by omega)]
  · intro x h1
    rw [H 4 _ _ (by omega) (by omega), H 4 _ _ (by omega) (by omega), (t5 x (by omega) (by omega)).2.2]
end Trains
end Conant
#print axioms Conant.Trains.trains
