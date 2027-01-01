import FateSums
/-! # Theorem 9.1: what a white block decides -/
set_option linter.all false
set_option linter.deprecated false
namespace Fate
open Conant Finset Exact

/-- An integer doodle seen with `2^k` colours. -/
def col (k : ℕ) (s : Pic ℤ) : Pic (ZMod (2 ^ k)) := s.map (Int.castRingHom (ZMod (2 ^ k)))

/-- The cell contains no bubble for `2^k` colours, at any scale. -/
def NoWhite (k : ℕ) (s : Pic ℤ) (p q : ℕ) : Prop := NoBubbleInside 2 (col k s) p q

/-- Almost every point of the cell is in a bubble for `2^k` colours: the share of the bubbles `n` levels down tends to `1`. -/
def AllWhite (k : ℕ) (s : Pic ℤ) (p q : ℕ) : Prop := Filter.Tendsto (whiteShare 2 (col k s) p q) Filter.atTop (nhds 1)

theorem col_levels (k : ℕ) (s : Pic ℤ) (n : ℕ) : levels 2 (col k s) n = col k (levels 2 s n) := levels_map _ _ _ _
theorem col_st (k : ℕ) (s : Pic ℤ) (x y : ℕ) : st (col k s) x y = (st s x y).map (Int.castRingHom (ZMod (2 ^ k))) := st_map _ _ _ _

/-- The integer `c` of a cell. -/
def cz (s : Pic ℤ) (x y : ℕ) : ℤ := c (st s x y)

theorem c_map {A B : Type*} [CommRing A] [CommRing B] (φ : A →+* B) (v : St A) : c (v.map φ) = φ (c v) := by
  simp only [c, St.map, map_add, map_mul, map_ofNat]

/-- The law at a cell, modulo `2^j`. -/
def LawAt (j : ℕ) (s : Pic ℤ) (x y : ℕ) : Prop := Law (st (col j s) x y)

/-- The law at all cells inside `(p,q)`. -/
def LawIn (j : ℕ) (s : Pic ℤ) (p q : ℕ) : Prop := ∀ n x y, Inside 2 n p q x y → LawAt j (levels 2 s n) x y

theorem cast_dvd {j i : ℕ} (hi : i ≤ j) {a b : ℤ} (h : (a : ZMod (2 ^ j)) = b ∨ (a : ZMod (2 ^ j)) = -b) : (2 : ℤ) ^ i ∣ a ↔ (2 : ℤ) ^ i ∣ b := by
  have hp : (2 : ℤ) ^ i ∣ 2 ^ j := pow_dvd_pow 2 hi
  rcases h with h | h
  · have h' : ((a - b : ℤ) : ZMod (2 ^ j)) = 0 := by push_cast; rw [h, sub_self]
    rw [ZMod.intCast_zmod_eq_zero_iff_dvd] at h'
    push_cast at h'
    exact (dvd_iff_dvd_of_dvd_sub (hp.trans h'))
  · have h' : ((a + b : ℤ) : ZMod (2 ^ j)) = 0 := by push_cast; rw [h, neg_add_cancel]
    rw [ZMod.intCast_zmod_eq_zero_iff_dvd] at h'
    push_cast at h'
    exact (dvd_add_right_iff_dvd (hp.trans h'))
where
  dvd_add_right_iff_dvd {d a b : ℤ} (h : d ∣ a + b) : d ∣ a ↔ d ∣ b :=
    ⟨fun ha => (Int.dvd_add_right ha).1 h, fun hb => (Int.dvd_add_left hb).1 h⟩

/-- The power of `2` in `c`, counted up to `2^j`, is the same at the four parts. -/
theorem LawAt.child {j i : ℕ} (hi : i ≤ j) {s : Pic ℤ} {x y : ℕ} (h : LawAt j s x y) {e f : ℕ} (he : e < 2) (hf : f < 2) :
    (2 : ℤ) ^ i ∣ cz (step 2 s) (2 * x + e) (2 * y + f) ↔ (2 : ℤ) ^ i ∣ cz s x y := by
  refine cast_dvd hi ?_
  have e1 : ((cz s x y : ℤ) : ZMod (2 ^ j)) = c (st (col j s) x y) := by rw [col_st, c_map]; rfl
  have e2 : ((cz (step 2 s) (2 * x + e) (2 * y + f) : ℤ) : ZMod (2 ^ j)) = c ((st (col j s) x y).child 2 e f) := by
    rw [← st_step he hf, show step 2 (col j s) = col j (step 2 s) from step_map _ _ _, col_st, c_map]; rfl
  rw [e1, e2]
  obtain ⟨h00, h01, h10, h11, -⟩ := h
  interval_cases e <;> interval_cases f <;> simp [h00, h01, h10, h11]

theorem LawAt.z {j i : ℕ} (hi : i ≤ j) {s : Pic ℤ} {x y : ℕ} (h : LawAt j s x y) :
    (2 : ℤ) ^ i ∣ (st (step 2 s) (2 * x + 1) (2 * y + 1)).p 2 2 ↔ (2 : ℤ) ^ i ∣ cz s x y := by
  refine cast_dvd hi (Or.inl ?_)
  have e1 : ((cz s x y : ℤ) : ZMod (2 ^ j)) = c (st (col j s) x y) := by rw [col_st, c_map]; rfl
  rw [e1, ← h.z11, ← st_step (by norm_num) (by norm_num), show step 2 (col j s) = col j (step 2 s) from step_map _ _ _, col_st]; rfl

theorem LawIn.const {j i : ℕ} (hi : i ≤ j) {s : Pic ℤ} {p q : ℕ} (h : LawIn j s p q) :
    ∀ n x y, Inside 2 n p q x y → ((2 : ℤ) ^ i ∣ cz (levels 2 s n) x y ↔ (2 : ℤ) ^ i ∣ cz s p q) := by
  intro n
  induction n with
  | zero => intro x y hin; obtain ⟨rfl, rfl⟩ : x = p ∧ y = q := by simpa [Inside] using hin
            rfl
  | succ n ih =>
    intro x y hin
    have := (h n _ _ hin.parent).child hi (Nat.mod_lt x (by norm_num : 0 < 2)) (Nat.mod_lt y (by norm_num : 0 < 2))
    rw [digits_eq, digits_eq, ← levels_succ] at this
    rw [this]; exact ih _ _ hin.parent

/-- Every cell inside has, one level further in, a cell whose `z` has the same power of `2` as `c`. -/
theorem LawIn.z {j i : ℕ} (hi : i ≤ j) {s : Pic ℤ} {p q : ℕ} (h : LawIn j s p q) {n x y : ℕ} (hin : Inside 2 n p q x y) :
    Inside 2 (n + 1) p q (2 * x + 1) (2 * y + 1) ∧
      ((2 : ℤ) ^ i ∣ (st (levels 2 s (n + 1)) (2 * x + 1) (2 * y + 1)).p 2 2 ↔ (2 : ℤ) ^ i ∣ cz s p q) := by
  refine ⟨hin.child (by norm_num) (by norm_num), ?_⟩
  rw [levels_succ, (h n x y hin).z hi, h.const hi n x y hin]

/-! ### The two conclusions -/

theorem cast_cast {k i : ℕ} (hd : 2 ^ i ∣ 2 ^ k) (a : ℤ) : ZMod.castHom hd (ZMod (2 ^ i)) ((Int.castRingHom (ZMod (2 ^ k))) a) = (a : ZMod (2 ^ i)) := by
  simp

theorem LawIn.noWhite {j k : ℕ} (hk : 2 ≤ k) (hj : k ≤ j + 2) {s : Pic ℤ} {p q : ℕ} (h : LawIn j s p q)
    (hc : ¬ (2 : ℤ) ^ (k - 2) ∣ cz s p q) : NoWhite k s p q := by
  intro n x y hin hB
  have in2 : Inside 2 (n + 2) p q (2 * (2 * x + 0) + 0) (2 * (2 * y + 0) + 0) :=
    (hin.child (by norm_num) (by norm_num)).child (by norm_num) (by norm_num)
  obtain ⟨-, hz⟩ := h.z (i := k - 2) (by omega) in2
  refine hc (hz.1 ?_)
  have in3 : Inside 2 3 x y (2 * (2 * (2 * x + 0) + 0) + 1) (2 * (2 * (2 * y + 0) + 0) + 1) :=
    (((inside_zero 2 x y).child (by norm_num) (by norm_num)).child (by norm_num) (by norm_num)).child (by norm_num) (by norm_num)
  have r := bubble_residue (b := 2) (by norm_num) hk hB 3 (by norm_num) _ _ in3
  rw [← levels_add, col_levels, col_st] at r
  have r' : (((st (levels 2 s (n + 3)) (2 * (2 * (2 * x + 0) + 0) + 1) (2 * (2 * (2 * y + 0) + 0) + 1)).p 2 2 : ℤ) : ZMod (2 ^ (k - 2))) = 0 := by
    rw [← cast_cast (pow_dvd_pow 2 (Nat.sub_le k 2))]; exact r
  rw [ZMod.intCast_zmod_eq_zero_iff_dvd] at r'
  exact_mod_cast r'

theorem allWhite_two (s : Pic ℤ) (p q : ℕ) {k : ℕ} (hk : k ≤ 2) : AllWhite k s p q := by
  have h2 := share_of_universal (b := 2) le_rfl (universal_four (b := 2) (by norm_num)) (by simp [four])
    (s.map (Int.castRingHom (ZMod 4))) p q
  refine tendsto_of_tendsto_of_tendsto_of_le_of_le h2 tendsto_const_nhds (fun n => ?_) (fun n => ?_)
  · simp only [whiteShare]
    refine sub_le_sub_left (div_le_div_of_nonneg_right (Nat.cast_le.2 (Finset.card_le_card fun z hz => ?_)) (by positivity)) 1
    simp only [crossedCells, bad, Finset.mem_filter] at hz ⊢
    refine ⟨hz.1, fun hB => hz.2 ?_⟩
    have := hB.map (ZMod.castHom (show 2 ^ k ∣ 4 from pow_dvd_pow 2 hk) (ZMod (2 ^ k)))
    rw [col_levels]
    rw [levels_map] at this
    convert this using 1
    simp only [col, Pic.map]; congr 1 <;> ext <;> simp
  · simp only [whiteShare]; have : (0 : ℝ) ≤ (crossedCells 2 (col k s) p q n).card / ((2 : ℕ) ^ n : ℝ) ^ 2 := by positivity
    linarith

theorem LawIn.allWhite {j k : ℕ} (hk : 3 ≤ k) (hj : k ≤ j + 2) {s : Pic ℤ} {p q : ℕ} (h : LawIn j s p q)
    (hc : (2 : ℤ) ^ (k - 2) ∣ cz s p q) : AllWhite k s p q := by
  have key : ∀ m (hm : m = 2 ^ k * 1), Filter.Tendsto (whiteShare 2 (s.map (Int.castRingHom (ZMod m))) p q) Filter.atTop (nhds 1) := by
    rintro _ rfl
    have t := theorem82_area (b := 2) (k := k) (o := 1) (by norm_num) hk odd_one
      (fun ℓ h1 h2 => by rw [mul_one] at h2; exact h1.dvd_of_dvd_pow h2) (s.map (Int.castRingHom (ZMod (2 ^ k * 1)))) p q
    have t' := t.const_sub 1
    rw [sub_zero] at t'
    refine tendsto_of_tendsto_of_tendsto_of_le_of_le t' tendsto_const_nhds (fun n => ?_) (fun n => ?_)
    · simp only [whiteShare]
      refine sub_le_sub_left (div_le_div_of_nonneg_right (Nat.cast_le.2 (Finset.card_le_card fun z hz => ?_)) (by positivity)) 1
      simp only [crossedCells, bad, Finset.mem_filter, Finset.mem_product, Finset.mem_range] at hz ⊢
      refine ⟨hz.1, ?_⟩
      rintro (h1 | ⟨-, i, hi, hz'⟩)
      · exact hz.2 h1.1
      · obtain ⟨in1, hv⟩ := h.z (i := i + 1) (by omega) (inside_block (p := p) (q := q) hz.1.1 hz.1.2)
        have r := hz' 1 _ _ ((inside_zero 2 _ _).child (e := 1) (f := 1) (by norm_num) (by norm_num))
        rw [← levels_add, levels_map, st_map] at r
        have hd : (2 : ℤ) ^ (i + 1) ∣ (st (levels 2 s (n + 1)) (2 * (2 ^ n * p + z.1) + 1) (2 * (2 ^ n * q + z.2) + 1)).p 2 2 :=
          hv.2 ((pow_dvd_pow 2 (by omega)).trans hc)
        have hd' : (((st (levels 2 s (n + 1)) (2 * (2 ^ n * p + z.1) + 1) (2 * (2 ^ n * q + z.2) + 1)).p 2 2 : ℤ) : ZMod (2 ^ (i + 1))) = 0 := by
          rw [ZMod.intCast_zmod_eq_zero_iff_dvd]; exact_mod_cast hd
        have r' : (((st (levels 2 s (n + 1)) (2 * (2 ^ n * p + z.1) + 1) (2 * (2 ^ n * q + z.2) + 1)).p 2 2 : ℤ) : ZMod (2 ^ (i + 1))) = 2 ^ i := by
          rw [← r]; simp [St.map]
        rw [hd'] at r'
        have : ((2 ^ i : ℕ) : ZMod (2 ^ (i + 1))) = 0 := by push_cast; exact r'.symm
        rw [ZMod.natCast_eq_zero_iff] at this
        have := Nat.le_of_dvd (by positivity) this
        rw [pow_succ] at this
        have := Nat.pos_of_ne_zero (pow_ne_zero i two_ne_zero)
        omega
    · simp only [whiteShare]
      have : (0 : ℝ) ≤ (crossedCells 2 (s.map (Int.castRingHom (ZMod (2 ^ k * 1)))) p q n).card / ((2 : ℕ) ^ n : ℝ) ^ 2 := by positivity
      linarith
  exact key (2 ^ k) (mul_one _).symm

/-! ### The theorem -/

/-- The three kinds of cells. -/
def Kind (j : ℕ) (s : Pic ℤ) (p q : ℕ) : Prop :=
  NoWhite (j + 1) s p q ∨ (AllWhite (j + 1) s p q ∧ NoWhite (j + 2) s p q) ∨ AllWhite (j + 2) s p q

theorem LawIn.kind {j : ℕ} (hj : 1 ≤ j) {s : Pic ℤ} {p q : ℕ} (h : LawIn j s p q) : Kind j s p q := by
  by_cases h2 : (2 : ℤ) ^ j ∣ cz s p q
  · exact Or.inr (Or.inr (h.allWhite (by omega) le_rfl h2))
  have no := h.noWhite (k := j + 2) (by omega) le_rfl h2
  rcases Nat.eq_or_lt_of_le hj with rfl | hj2
  · exact Or.inr (Or.inl ⟨allWhite_two s p q le_rfl, no⟩)
  by_cases h1 : (2 : ℤ) ^ (j - 1) ∣ cz s p q
  · exact Or.inr (Or.inl ⟨h.allWhite (k := j + 1) (by omega) (by omega) h1, no⟩)
  · exact Or.inl (h.noWhite (k := j + 1) (by omega) (by omega) h1)

theorem lawIn {j : ℕ} (hj : 1 ≤ j) {s : Pic ℤ} {p q : ℕ} (h : Bubble 2 (col j s) p q) {n x y : ℕ} (hn : depth j ≤ n)
    (hin : Inside 2 n p q x y) : LawIn j (levels 2 s n) x y := by
  intro n' x' y' hin'
  have := at_law hj h (n + n') (by omega) x' y' (hin.trans hin')
  rwa [col_levels, levels_add] at this

/-- **Theorem 9.1.**  Start from any doodle.  Every cell at least `depth j` levels inside a bubble for `2^j` colours either contains no bubble
for `2^(j+1)` colours, or almost all of it is in bubbles for `2^(j+1)` colours and it contains none for `2^(j+2)`, or almost all of it is in
bubbles for `2^(j+2)` colours.  `depth` depends only on `j`. -/
theorem fate {j : ℕ} (hj : 1 ≤ j) (s : Pic ℤ) {p q : ℕ} (h : Bubble 2 (col j s) p q) :
    ∀ n ≥ depth j, ∀ x y, Inside 2 n p q x y → Kind j (levels 2 s n) x y :=
  fun n hn x y hin => (lawIn hj h hn hin).kind hj

/-- For `j = 1` the first kind never occurs. -/
theorem fate_one (s : Pic ℤ) (p q : ℕ) : ¬ NoWhite 2 s p q := by
  intro h
  have hd : Digits 2 four := by simp [Digits, four]
  have := (universal_four (b := 2) (by norm_num)).2 (col 2 s) p q
  exact h _ _ _ (inside_go four hd p q) this

/-- The three kinds exclude each other. -/
theorem not_both_kinds {k : ℕ} {s : Pic ℤ} {p q : ℕ} (h : AllWhite k s p q) : ¬ NoWhite k s p q := by
  classical
  intro h'
  have z : ∀ n, whiteShare 2 (col k s) p q n = 0 := by
    intro n
    have : (crossedCells 2 (col k s) p q n) = range (2 ^ n) ×ˢ range (2 ^ n) := by
      ext z
      simp only [crossedCells, bad, Finset.mem_filter, Finset.mem_product, Finset.mem_range, and_iff_left_iff_imp]
      exact fun hz => h' n _ _ (inside_block hz.1 hz.2)
    rw [whiteShare, this, Finset.card_product, Finset.card_range]
    have : (2 : ℝ) ^ n ≠ 0 := by positivity
    push_cast; field_simp; ring
  have := tendsto_nhds_unique h ((tendsto_const_nhds (x := (0 : ℝ))).congr fun n => (z n).symm)
  norm_num at this

theorem AllWhite.mono {k l : ℕ} (hkl : k ≤ l) {s : Pic ℤ} {p q : ℕ} (h : AllWhite l s p q) : AllWhite k s p q := by
  refine tendsto_of_tendsto_of_tendsto_of_le_of_le h tendsto_const_nhds (fun n => ?_) (fun n => ?_)
  · simp only [whiteShare]
    refine sub_le_sub_left (div_le_div_of_nonneg_right (Nat.cast_le.2 (Finset.card_le_card fun z hz => ?_)) (by positivity)) 1
    simp only [crossedCells, bad, Finset.mem_filter] at hz ⊢
    refine ⟨hz.1, fun hB => hz.2 ?_⟩
    have := hB.map (ZMod.castHom (pow_dvd_pow 2 hkl) (ZMod (2 ^ k)))
    rw [col_levels] at this ⊢
    convert this using 1
    simp only [col, Pic.map]; congr 1 <;> ext <;> simp
  · simp only [whiteShare]; have : (0 : ℝ) ≤ (crossedCells 2 (col k s) p q n).card / ((2 : ℕ) ^ n : ℝ) ^ 2 := by positivity
    linarith
end Fate
