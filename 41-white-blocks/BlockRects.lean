import BlockChecks
/-! # Every white cell lies in a rectangle of white cells with closed sides -/
set_option linter.all false
set_option linter.deprecated false
namespace Blocks
open Conant Finset Fate

/-! ### Lines and cells at later levels -/

theorem v_later (n k X y : ℕ) : (page2 (n + k)).v (2 ^ k * X) y = (page2 n).v X (y / 2 ^ k) := by
  induction k generalizing y with
  | zero => simp
  | succ k ih =>
    have h := v_step_zero (b := 2) (f := y % 2) (Nat.mod_lt y (by norm_num)) (page2 (n + k)) (2 ^ k * X) (y / 2)
    rw [digits_eq] at h
    rw [show n + (k + 1) = (n + k) + 1 by ring, page2, levels_succ, show 2 ^ (k + 1) * X = 2 * (2 ^ k * X) by ring]
    refine h.trans ?_
    rw [ih, Nat.div_div_eq_div_mul, pow_succ']
theorem h_later (n k x Y : ℕ) : (page2 (n + k)).h x (2 ^ k * Y) = (page2 n).h (x / 2 ^ k) Y := by
  induction k generalizing x with
  | zero => simp
  | succ k ih =>
    have h := h_step_zero (b := 2) (e := x % 2) (Nat.mod_lt x (by norm_num)) (page2 (n + k)) (x / 2) (2 ^ k * Y)
    rw [digits_eq] at h
    rw [show n + (k + 1) = (n + k) + 1 by ring, page2, levels_succ, show 2 ^ (k + 1) * Y = 2 * (2 ^ k * Y) by ring]
    refine h.trans ?_
    rw [ih, Nat.div_div_eq_div_mul, pow_succ']

theorem white_in {n x y : ℕ} (h : White n x y) : x < 2 ^ n ∧ y < 2 ^ n := inside_iff.1 h.1

theorem white_later {n k x y : ℕ} (h : White n (x / 2 ^ k) (y / 2 ^ k)) : White (n + k) x y := by
  refine ⟨h.1.trans ⟨rfl, rfl⟩, ?_⟩
  have := h.2.inside le_rfl (n := k) (x := x) (y := y) ⟨rfl, rfl⟩
  rwa [page2_add] at this

theorem white_inner {n k x y : ℕ} (h : White n (x / 2 ^ k) (y / 2 ^ k)) :
    (x % 2 ^ k ≠ 0 → (page2 (n + k)).v x y = 0) ∧ (y % 2 ^ k ≠ 0 → (page2 (n + k)).h x y = 0) := by
  have := h.2 k x y ⟨rfl, rfl⟩
  rwa [page2_add] at this

theorem never_later {t : T} {a b c d : ℕ} (h : shut t a b c d = true) {n X Y : ℕ} (hs : t.mem (state n X Y) = true) :
    ∀ k x y, x / 2 ^ k = X → y / 2 ^ k = Y → (∀ i < k, (x / 2 ^ i % 2 = a ∧ y / 2 ^ i % 2 = b) ∨ (x / 2 ^ i % 2 = c ∧ y / 2 ^ i % 2 = d)) →
      t.mem (state (n + k) x y) = true := by
  intro k
  induction k with
  | zero => intro x y hx hy _; simp at hx hy; rw [hx, hy]; exact hs
  | succ k ih =>
    intro x y hx hy hd
    have i := ih (x / 2) (y / 2) (by rw [Nat.div_div_eq_div_mul, ← pow_succ', hx]) (by rw [Nat.div_div_eq_div_mul, ← pow_succ', hy])
      fun i hi => by
        have := hd (i + 1) (by omega)
        rwa [pow_succ', ← Nat.div_div_eq_div_mul, ← Nat.div_div_eq_div_mul] at this
    have s := shut_kid h i
    have d0 := hd 0 (by omega)
    simp only [pow_zero, Nat.div_one] at d0
    rw [show n + (k + 1) = (n + k) + 1 by ring, state]
    rcases d0 with ⟨d1, d2⟩ | ⟨d1, d2⟩ <;> rw [d1, d2]
    exacts [s.1, s.2]

theorem last_digits {k X i : ℕ} (hi : i < k) : (2 ^ k * X + (2 ^ k - 1)) / 2 ^ i % 2 = 1 := by
  obtain ⟨m, rfl⟩ : ∃ m, k = i + 1 + m := ⟨k - (i + 1), by omega⟩
  have h1 : 0 < 2 ^ i := by positivity
  have h2 : 0 < 2 ^ m := by positivity
  have e : 2 ^ (i + 1 + m) * X + (2 ^ (i + 1 + m) - 1) = 2 ^ i * (2 * (2 ^ m * X + (2 ^ m - 1)) + 1) + (2 ^ i - 1) := by
    obtain ⟨u, hu⟩ : ∃ u, 2 ^ i = u + 1 := ⟨2 ^ i - 1, by omega⟩
    obtain ⟨w, hw⟩ : ∃ w, 2 ^ m = w + 1 := ⟨2 ^ m - 1, by omega⟩
    rw [show 2 ^ (i + 1 + m) = 2 ^ i * 2 * 2 ^ m by ring, hu, hw]
    simp only [Nat.add_sub_cancel]
    have : (u + 1) * 2 * (w + 1) - 1 = (u + 1) * 2 * w + (2 * u + 1) := by
      have : (u + 1) * 2 * (w + 1) = (u + 1) * 2 * w + (2 * u + 1) + 1 := by ring
      omega
    rw [this]; ring
  rw [e, Nat.mul_add_div h1, Nat.div_eq_of_lt (by omega)]; omega
theorem first_digits {k X i : ℕ} (hi : i < k) : 2 ^ k * X / 2 ^ i % 2 = 0 := by
  obtain ⟨m, rfl⟩ : ∃ m, k = i + 1 + m := ⟨k - (i + 1), by omega⟩
  rw [show 2 ^ (i + 1 + m) * X = 2 ^ i * (2 * (2 ^ m * X)) by ring, Nat.mul_div_cancel_left _ (by positivity)]; omega
theorem last_div (k X : ℕ) : (2 ^ k * X + (2 ^ k - 1)) / 2 ^ k = X := by
  have h : 0 < 2 ^ k := by positivity
  rw [Nat.mul_add_div h, Nat.div_eq_of_lt (by omega), add_zero]
theorem first_div (k X : ℕ) : 2 ^ k * X / 2 ^ k = X := Nat.mul_div_cancel_left _ (by positivity)
theorem bit (z : ℕ) : z % 2 = 0 ∨ z % 2 = 1 := by omega

/-! ### Rectangles -/

/-- The `w × h` cells from `(a,b)` on at level `n` are white, no side between them is drawn, and every outer side is the edge of the page,
drawn, or next to a cell that never leads to a white cell along it. -/
structure Rect (n a b w h : ℕ) : Prop where
  w0 : 0 < w
  h0 : 0 < h
  white : ∀ x y, a ≤ x → x < a + w → b ≤ y → y < b + h → White n x y
  iv : ∀ x y, a < x → x < a + w → b ≤ y → y < b + h → (page2 n).v x y = 0
  ih : ∀ x y, a ≤ x → x < a + w → b < y → y < b + h → (page2 n).h x y = 0
  left : ∀ y, b ≤ y → y < b + h → (page2 n).v a y ≠ 0 ∨ (1 ≤ a ∧ neverR.mem (state n (a - 1) y) = true)
  right : ∀ y, b ≤ y → y < b + h → a + w = 2 ^ n ∨ (page2 n).v (a + w) y ≠ 0 ∨ neverL.mem (state n (a + w) y) = true
  top : ∀ x, a ≤ x → x < a + w → (page2 n).h x b ≠ 0 ∨ (1 ≤ b ∧ neverB.mem (state n x (b - 1)) = true)
  bottom : ∀ x, a ≤ x → x < a + w → b + h = 2 ^ n ∨ (page2 n).h x (b + h) ≠ 0 ∨ neverT.mem (state n x (b + h)) = true

/-- The same in terms of `o`. -/
def Good (o : ℕ → ℕ → ℕ) (X Y w h : ℕ) : Prop :=
  (∀ i < w, ∀ j < h, 256 ≤ o (X+1+i) (Y+1+j) ∧ o (X+1+i) (Y+1+j) < 260 ∧ (i = 0 ∨ o (X+1+i) (Y+1+j) % 2 = 0) ∧ (j = 0 ∨ o (X+1+i) (Y+1+j) / 2 % 2 = 0)) ∧
  (∀ j < h, (o (X+1) (Y+1+j) % 2 = 1 ∨ neverR.mem (o X (Y+1+j) - 256) = true) ∧
    (o (X+1+w) (Y+1+j) = 0 ∨ o (X+1+w) (Y+1+j) % 2 = 1 ∨ neverL.mem (o (X+1+w) (Y+1+j) - 256) = true)) ∧
  (∀ i < w, (o (X+1+i) (Y+1) / 2 % 2 = 1 ∨ neverB.mem (o (X+1+i) Y - 256) = true) ∧
    (o (X+1+i) (Y+1+h) = 0 ∨ o (X+1+i) (Y+1+h) / 2 % 2 = 1 ∨ neverT.mem (o (X+1+i) (Y+1+h) - 256) = true))

theorem beq_iff (a b : ℕ) : Nat.beq a b = true ↔ a = b := ⟨Nat.eq_of_beq_eq_true, fun h => by rw [h]; exact Nat.beq_refl b⟩
theorem ble_iff (a b : ℕ) : Nat.ble a b = true ↔ a ≤ b := ⟨Nat.le_of_ble_eq_true, Nat.ble_eq_true_of_le⟩

theorem good_iff {o : ℕ → ℕ → ℕ} {X Y w h : ℕ} (g : good o X Y w h = true) : Good o X Y w h := by
  simp only [good, Bool.and_eq_true, Bool.or_eq_true, List.all_eq_true, List.mem_range, beq_iff, ble_iff, Nat.blt] at g
  obtain ⟨g1, g2, g3⟩ := g
  refine ⟨fun i hi j hj => ?_, g2, g3⟩
  obtain ⟨⟨a, b⟩, c, d⟩ := g1 i hi j hj
  exact ⟨a, by omega, c, d⟩

theorem Good.shift {o o' : ℕ → ℕ → ℕ} {u v X Y w h : ℕ} (e : ∀ I J, I < 6 → J < 6 → o' (u + I) (v + J) = o I J) (hx : X + 1 + w < 6) (hy : Y + 1 + h < 6)
    (g : Good o X Y w h) : Good o' (u + X) (v + Y) w h := by
  obtain ⟨g1, g2, g3⟩ := g
  refine ⟨fun i hi j hj => ?_, fun j hj => ?_, fun i hi => ?_⟩
  · have := g1 i hi j hj
    rwa [← e _ _ (by omega) (by omega), ← add_assoc, ← add_assoc, ← add_assoc, ← add_assoc] at this
  · have := g2 j hj
    rw [← e (X+1) (Y+1+j) (by omega) (by omega), ← e X (Y+1+j) (by omega) (by omega), ← e (X+1+w) (Y+1+j) (by omega) (by omega)] at this
    simpa only [add_assoc] using this
  · have := g3 i hi
    rw [← e (X+1+i) (Y+1) (by omega) (by omega), ← e (X+1+i) Y (by omega) (by omega), ← e (X+1+i) (Y+1+h) (by omega) (by omega)] at this
    simpa only [add_assoc] using this

theorem opt_in {n x y : ℕ} (hx : x < 2 ^ n) (hy : y < 2 ^ n) : opt n (x + 2) (y + 2) = 256 + state n x y := by
  rw [opt, if_pos (by omega)]; rfl
theorem opt_ne {n A B : ℕ} (h : 256 ≤ opt n A B) : 2 ≤ A ∧ A < 2 ^ n + 2 ∧ 2 ≤ B ∧ B < 2 ^ n + 2 := by
  by_contra h'; rw [opt, if_neg h'] at h; omega
theorem not_mem_zero : neverR.mem 0 = false ∧ neverL.mem 0 = false ∧ neverB.mem 0 = false ∧ neverT.mem 0 = false := by decide +kernel

theorem Good.rect {n X Y w h : ℕ} (w0 : 0 < w) (h0 : 0 < h) (g : Good (opt n) X Y w h) : ∃ a b, X = a + 1 ∧ Y = b + 1 ∧ Rect n a b w h := by
  obtain ⟨g1, g2, g3⟩ := g
  have c := opt_ne (g1 0 w0 0 h0).1
  have c' := opt_ne (g1 (w-1) (by omega) (h-1) (by omega)).1
  obtain ⟨a, rfl⟩ : ∃ a, X = a + 1 := ⟨X - 1, by omega⟩
  obtain ⟨b, rfl⟩ : ∃ b, Y = b + 1 := ⟨Y - 1, by omega⟩
  have inn : ∀ i < w, ∀ j < h, a + i < 2 ^ n ∧ b + j < 2 ^ n := fun i hi j hj => by omega
  have o1 : ∀ i < w, ∀ j < h, opt n (a+1+1+i) (b+1+1+j) = 256 + state n (a+i) (b+j) := fun i hi j hj => by
    rw [show a+1+1+i = a+i+2 by ring, show b+1+1+j = b+j+2 by ring, opt_in (inn i hi j hj).1 (inn i hi j hj).2]
  have vv : ∀ {x y}, x < 2 ^ n → y < 2 ^ n → state n x y % 2 = 1 → (page2 n).v x y ≠ 0 := fun hx hy h1 h2 => by
    have := (v_iff (inside_iff.2 ⟨hx, hy⟩)).1 h2; omega
  have hh : ∀ {x y}, x < 2 ^ n → y < 2 ^ n → state n x y / 2 % 2 = 1 → (page2 n).h x y ≠ 0 := fun hx hy h1 h2 => by
    have := (h_iff (inside_iff.2 ⟨hx, hy⟩)).1 h2; omega
  refine ⟨a, b, rfl, rfl, w0, h0, ?_, ?_, ?_, ?_, ?_, ?_, ?_⟩
  · intro x y h1 h2 h3 h4
    obtain ⟨i, rfl⟩ := Nat.exists_eq_add_of_le h1; obtain ⟨j, rfl⟩ := Nat.exists_eq_add_of_le h3
    have := g1 i (by omega) j (by omega)
    rw [o1 i (by omega) j (by omega)] at this
    exact (white_iff (inside_iff.2 (inn i (by omega) j (by omega)))).2 (by omega)
  · intro x y h1 h2 h3 h4
    obtain ⟨i, rfl⟩ := Nat.exists_eq_add_of_le h1.le; obtain ⟨j, rfl⟩ := Nat.exists_eq_add_of_le h3
    have := g1 i (by omega) j (by omega)
    rw [o1 i (by omega) j (by omega)] at this
    exact (v_iff (inside_iff.2 (inn i (by omega) j (by omega)))).2 (by omega)
  · intro x y h1 h2 h3 h4
    obtain ⟨i, rfl⟩ := Nat.exists_eq_add_of_le h1; obtain ⟨j, rfl⟩ := Nat.exists_eq_add_of_le h3.le
    have := g1 i (by omega) j (by omega)
    rw [o1 i (by omega) j (by omega)] at this
    exact (h_iff (inside_iff.2 (inn i (by omega) j (by omega)))).2 (by omega)
  · intro y h1 h2
    obtain ⟨j, rfl⟩ := Nat.exists_eq_add_of_le h1
    have hj : j < h := by omega
    have i0 := inn 0 w0 j hj
    have o0 := o1 0 w0 j hj
    simp only [add_zero] at o0 i0
    rcases (g2 j hj).1 with h3 | h3
    · left; rw [o0] at h3; exact vv i0.1 i0.2 (by omega)
    · right
      rcases Nat.eq_zero_or_pos a with rfl | ha
      · rw [opt, if_neg (by omega), Nat.zero_sub, not_mem_zero.1] at h3; cases h3
      · refine ⟨ha, ?_⟩
        rw [show a + 1 = (a - 1) + 2 by omega, show b+1+1+j = b+j+2 by ring, opt_in (by omega) i0.2, Nat.add_sub_cancel_left] at h3; exact h3
  · intro y h1 h2
    obtain ⟨j, rfl⟩ := Nat.exists_eq_add_of_le h1
    have hj : j < h := by omega
    have i0 := inn (w-1) (by omega) j hj
    rcases Nat.eq_or_lt_of_le (show a + w ≤ 2 ^ n by omega) with h5 | h5
    · exact Or.inl h5
    have h3 := (g2 j hj).2
    rw [show a+1+1+w = a+w+2 by ring, show b+1+1+j = b+j+2 by ring, opt_in h5 i0.2, Nat.add_sub_cancel_left] at h3
    rcases h3 with h3 | h3 | h3
    · omega
    · exact Or.inr (Or.inl (vv h5 i0.2 (by omega)))
    · exact Or.inr (Or.inr h3)
  · intro x h1 h2
    obtain ⟨i, rfl⟩ := Nat.exists_eq_add_of_le h1
    have hi : i < w := by omega
    have i0 := inn i hi 0 h0
    have o0 := o1 i hi 0 h0
    simp only [add_zero] at o0 i0
    rcases (g3 i hi).1 with h3 | h3
    · left; rw [o0] at h3; exact hh i0.1 i0.2 (by omega)
    · right
      rcases Nat.eq_zero_or_pos b with rfl | hb
      · rw [opt, if_neg (by omega), Nat.zero_sub, not_mem_zero.2.2.1] at h3; cases h3
      · refine ⟨hb, ?_⟩
        rw [show b + 1 = (b - 1) + 2 by omega, show a+1+1+i = a+i+2 by ring, opt_in i0.1 (by omega), Nat.add_sub_cancel_left] at h3; exact h3
  · intro x h1 h2
    obtain ⟨i, rfl⟩ := Nat.exists_eq_add_of_le h1
    have hi : i < w := by omega
    have i0 := inn i hi (h-1) (by omega)
    rcases Nat.eq_or_lt_of_le (show b + h ≤ 2 ^ n by omega) with h5 | h5
    · exact Or.inl h5
    have h3 := (g3 i hi).2
    rw [show b+1+1+h = b+h+2 by ring, show a+1+1+i = a+i+2 by ring, opt_in i0.1 h5, Nat.add_sub_cancel_left] at h3
    rcases h3 with h3 | h3 | h3
    · omega
    · exact Or.inr (Or.inl (hh i0.1 h5 (by omega)))
    · exact Or.inr (Or.inr h3)

/-- The three shapes. -/
def Shape (w h : ℕ) : Prop := (w = 1 ∧ h = 1) ∨ (w = 1 ∧ h = 2) ∨ (w = 2 ∧ h = 2)

/-- **Every white cell lies in a rectangle of one of the three shapes, at its own level or an earlier one.** -/
theorem exists_rect : ∀ n x y, White n x y → ∃ k m a b w h, n = m + k ∧ Shape w h ∧ Rect m a b w h ∧
    a ≤ x / 2 ^ k ∧ x / 2 ^ k < a + w ∧ b ≤ y / 2 ^ k ∧ y / 2 ^ k < b + h := by
  intro n
  induction n with
  | zero =>
    intro x y h
    have hx := white_in h
    obtain rfl : x = 0 := by omega
    obtain rfl : y = 0 := by omega
    have := (white_iff h.1).1 h; simp [state] at this
  | succ n ih =>
    intro x y h
    have hi := white_in h
    rw [pow_succ] at hi
    have hi2 : x / 2 < 2 ^ n ∧ y / 2 < 2 ^ n := by omega
    by_cases hp : White n (x / 2) (y / 2)
    · obtain ⟨k, m, a, b, w, h', rfl, hs, hr, h1, h2, h3, h4⟩ := ih _ _ hp
      rw [Nat.div_div_eq_div_mul, ← pow_succ'] at h1 h2 h3 h4
      exact ⟨k + 1, m, a, b, w, h', by ring, hs, hr, h1, h2, h3, h4⟩
    have c := T.of_all newborn (has_win n (x / 2) (y / 2) hi2.1 hi2.2)
    rw [dec_win, Bool.or_eq_true] at c
    have hpn : ¬ state n (x / 2) (y / 2) < 4 := fun h' => hp ((white_iff (inside_iff.2 hi2)).2 h')
    rcases c with c | c
    · have c : opt n (x / 2 + 2) (y / 2 + 2) + 1 ≤ 260 := Nat.le_of_ble_eq_true c
      rw [opt_in hi2.1 hi2.2] at c; omega
    have he : x % 2 < 2 := Nat.mod_lt x (by norm_num)
    have hf : y % 2 < 2 := Nat.mod_lt y (by norm_num)
    have hm : (x % 2, y % 2) ∈ [(0,0),(0,1),(1,0),(1,1)] := by
      interval_cases x % 2 <;> interval_cases y % 2 <;> simp
    have c := List.all_eq_true.1 c _ hm
    rw [Bool.or_eq_true] at c
    have e := fun I J (hI : I < 6) (hJ : J < 6) => sub_win n (x / 2) (y / 2) I J hI hJ
    rcases c with c | c
    · have c : 260 ≤ sub (win n (x / 2) (y / 2)) (x % 2 + 2) (y % 2 + 2) := Nat.le_of_ble_eq_true c
      rw [← e _ _ (by omega) (by omega), ← add_assoc, ← add_assoc, digits_eq, digits_eq, opt_in (by omega) (by omega)] at c
      have := (white_iff h.1).1 h; omega
    have fin : ∀ X Y w h', Shape w h' → X ≤ x % 2 + 1 → x % 2 + 1 < X + w → Y ≤ y % 2 + 1 → y % 2 + 1 < Y + h' → good (sub (win n (x / 2) (y / 2))) X Y w h' = true →
        ∃ k m a b w h, n + 1 = m + k ∧ Shape w h ∧ Rect m a b w h ∧ a ≤ x / 2 ^ k ∧ x / 2 ^ k < a + w ∧ b ≤ y / 2 ^ k ∧ y / 2 ^ k < b + h := by
      intro X Y w h' hs h1 h2 h3 h4 g
      have b : 0 < w ∧ 0 < h' ∧ w ≤ 2 ∧ h' ≤ 2 := by rcases hs with ⟨rfl, rfl⟩ | ⟨rfl, rfl⟩ | ⟨rfl, rfl⟩ <;> norm_num
      obtain ⟨a, b', ha, hb, r⟩ := ((good_iff g).shift e (by omega) (by omega)).rect b.1 b.2.1
      refine ⟨0, n + 1, a, b', w, h', rfl, hs, r, ?_⟩
      rw [pow_zero, Nat.div_one, Nat.div_one]; omega
    have s1 : Shape 1 1 := Or.inl ⟨rfl, rfl⟩
    have s2 : Shape 1 2 := Or.inr (Or.inl ⟨rfl, rfl⟩)
    have s3 : Shape 2 2 := Or.inr (Or.inr ⟨rfl, rfl⟩)
    simp only [found, Bool.or_eq_true] at c
    rcases c with c | (c | c) | c | c | c | c
    · exact fin _ _ _ _ s1 le_rfl (by omega) le_rfl (by omega) c
    · exact fin _ _ _ _ s2 le_rfl (by omega) le_rfl (by omega) c
    · exact fin _ _ _ _ s2 le_rfl (by omega) (by omega) (by omega) c
    · exact fin _ _ _ _ s3 le_rfl (by omega) le_rfl (by omega) c
    · exact fin _ _ _ _ s3 le_rfl (by omega) (by omega) (by omega) c
    · exact fin _ _ _ _ s3 (by omega) (by omega) le_rfl (by omega) c
    · exact fin _ _ _ _ s3 (by omega) (by omega) (by omega) (by omega) c

/-- Two such rectangles are never separated by a common piece of a vertical side: here the left neighbour is the rectangle with the side. -/
theorem no_side_v {n a b w h m c d w' h' Y : ℕ} (r : Rect n a b w h) (r' : Rect m c d w' h') (e : 2 ^ m * (a + w) = 2 ^ n * c)
    (h1 : b ≤ Y / 2 ^ m) (h2 : Y / 2 ^ m < b + h) (h3 : d ≤ Y / 2 ^ n) (h4 : Y / 2 ^ n < d + h') : False := by
  have pm : 0 < 2 ^ m := by positivity
  have pn : 0 < 2 ^ n := by positivity
  have w0 := r.w0
  -- the cells left and right of the side at level `n + m`
  have wr : White (n + m) (2 ^ m * (a + w)) Y := by
    have := white_later (n := m) (k := n) (x := 2 ^ n * c) (y := Y) (by rw [first_div]; exact r'.white _ _ le_rfl (by have := r'.w0; omega) h3 h4)
    rwa [← e, add_comm m n] at this
  have wl : White (n + m) (2 ^ m * (a + w - 1) + (2 ^ m - 1)) Y := white_later (by rw [last_div]; exact r.white _ _ (by omega) (by omega) h1 h2)
  have e1 : 2 ^ m * (a + w - 1) + (2 ^ m - 1) + 1 = 2 ^ m * (a + w) := by
    obtain ⟨u, hu⟩ : ∃ u, a + w = u + 1 := ⟨a + w - 1, by omega⟩
    rw [hu, Nat.add_sub_cancel, Nat.mul_succ]; omega
  have s := (side_white wl).1 (by rw [e1]; exact wr)
  rw [e1, v_later] at s
  rcases r.right _ h1 h2 with h5 | h5 | h5
  · have := (white_in wr).1; rw [h5, pow_add, mul_comm] at this; omega
  · exact h5 s
  · have := never_later shutL h5 m (2 ^ m * (a + w)) Y (first_div _ _) rfl fun i hi => by rw [first_digits hi]; simpa using bit _
    have := shut_ge shutL this
    have := (white_iff wr.1).1 wr; omega

/-- The same for horizontal sides. -/
theorem no_side_h {n a b w h m c d w' h' X : ℕ} (r : Rect n a b w h) (r' : Rect m c d w' h') (e : 2 ^ m * (b + h) = 2 ^ n * d)
    (h1 : a ≤ X / 2 ^ m) (h2 : X / 2 ^ m < a + w) (h3 : c ≤ X / 2 ^ n) (h4 : X / 2 ^ n < c + w') : False := by
  have pm : 0 < 2 ^ m := by positivity
  have pn : 0 < 2 ^ n := by positivity
  have h0 := r.h0
  have wr : White (n + m) X (2 ^ m * (b + h)) := by
    have := white_later (n := m) (k := n) (x := X) (y := 2 ^ n * d) (by rw [first_div]; exact r'.white _ _ h3 h4 le_rfl (by have := r'.h0; omega))
    rwa [← e, add_comm m n] at this
  have wl : White (n + m) X (2 ^ m * (b + h - 1) + (2 ^ m - 1)) := white_later (by rw [last_div]; exact r.white _ _ h1 h2 (by omega) (by omega))
  have e1 : 2 ^ m * (b + h - 1) + (2 ^ m - 1) + 1 = 2 ^ m * (b + h) := by
    obtain ⟨u, hu⟩ : ∃ u, b + h = u + 1 := ⟨b + h - 1, by omega⟩
    rw [hu, Nat.add_sub_cancel, Nat.mul_succ]; omega
  have s := (side_white wl).2 (by rw [e1]; exact wr)
  rw [e1, h_later] at s
  rcases r.bottom _ h1 h2 with h5 | h5 | h5
  · have := (white_in wr).2; rw [h5, pow_add, mul_comm] at this; omega
  · exact h5 s
  · have := never_later shutT h5 m X (2 ^ m * (b + h)) rfl (first_div _ _) fun i hi => by rw [first_digits hi]; simpa using bit _
    have := shut_ge shutT this
    have := (white_iff wr.1).1 wr; omega

/-- `B₂`, and the block `[23/32,3/4] × [13/16,7/8]`. -/
theorem rect_B2 : Rect 3 6 7 1 1 := by
  obtain ⟨a, b, h1, h2, r⟩ := (good_iff (show good (opt 3) 7 8 1 1 = true by decide +kernel)).rect one_pos one_pos
  obtain rfl : a = 6 := by omega
  obtain rfl : b = 7 := by omega
  exact r
theorem rect_C : Rect 5 23 26 1 2 := by
  obtain ⟨a, b, h1, h2, r⟩ := (good_iff (show good (opt 5) 24 27 1 2 = true by decide +kernel)).rect one_pos two_pos
  obtain rfl : a = 23 := by omega
  obtain rfl : b = 26 := by omega
  exact r
end Blocks
