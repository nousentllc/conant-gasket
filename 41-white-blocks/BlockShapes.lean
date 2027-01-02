import BlockRects
/-! # Theorem 4.3: the white blocks as open sets in the plane -/
set_option linter.all false
set_option linter.deprecated false
namespace Blocks
open Conant Finset Fate Set

/-- The left side of the cell in column `x` and row `y` after `n` levels; the page is the unit square, rows are counted from the top. -/
def sideV (n x y : ℕ) : Set (ℝ × ℝ) := {z | z.1 = x / 2 ^ n ∧ (y : ℝ) / 2 ^ n ≤ z.2 ∧ z.2 ≤ (y + 1) / 2 ^ n}
/-- The top side. -/
def sideH (n x y : ℕ) : Set (ℝ × ℝ) := {z | z.2 = y / 2 ^ n ∧ (x : ℝ) / 2 ^ n ≤ z.1 ∧ z.1 ≤ (x + 1) / 2 ^ n}
def frame : Set (ℝ × ℝ) := {z | (0 ≤ z.1 ∧ z.1 ≤ 1 ∧ 0 ≤ z.2 ∧ z.2 ≤ 1) ∧ (z.1 = 0 ∨ z.1 = 1 ∨ z.2 = 0 ∨ z.2 = 1)}

/-- Everything that is drawn with two colours from a blank page, at any level. -/
def drawn : Set (ℝ × ℝ) := frame ∪ {z | ∃ n x y, Inside 2 n 0 0 x y ∧ ((page2 n).v x y ≠ 0 ∧ z ∈ sideV n x y ∨ (page2 n).h x y ≠ 0 ∧ z ∈ sideH n x y)}
/-- **Conant's gasket**: the closure of everything that is drawn. -/
def K : Set (ℝ × ℝ) := closure drawn
def square : Set (ℝ × ℝ) := Set.Ioo 0 1 ×ˢ Set.Ioo 0 1
/-- A white block: a connected component of the complement of the gasket in the open square. -/
def IsBlock (U : Set (ℝ × ℝ)) : Prop := ∃ z ∈ square \ K, U = connectedComponentIn (square \ K) z

/-- The open rectangle made of `w × h` cells of level `n`, from the cell `(a,b)` on. -/
noncomputable def O (n a b w h : ℕ) : Set (ℝ × ℝ) := Set.Ioo ((a : ℝ) / 2 ^ n) ((a + w : ℕ) / 2 ^ n) ×ˢ Set.Ioo ((b : ℝ) / 2 ^ n) ((b + h : ℕ) / 2 ^ n)

/-! ### Scaling -/

theorem p2 (n : ℕ) : (0 : ℝ) < 2 ^ n := by positivity

/-- In the row `y` of level `m` at height `t` there is a row of level `m + k` at the same height. -/
theorem pick (k y : ℕ) {t : ℝ} (h1 : (y : ℝ) ≤ t) (h2 : t ≤ y + 1) : ∃ q : ℕ, q / 2 ^ k = y ∧ (q : ℝ) ≤ t * 2 ^ k ∧ t * 2 ^ k ≤ q + 1 := by
  have pk : 0 < 2 ^ k := by positivity
  have pk' := p2 k
  rcases lt_or_eq_of_le h2 with h3 | h3
  · have t0 : 0 ≤ t * 2 ^ k := mul_nonneg ((Nat.cast_nonneg y).trans h1) pk'.le
    refine ⟨⌊t * 2 ^ k⌋₊, Nat.div_eq_of_lt_le ?_ ?_, Nat.floor_le t0, (Nat.lt_floor_add_one _).le⟩
    · refine Nat.le_floor ?_; push_cast; exact mul_le_mul_of_nonneg_right h1 pk'.le
    · rw [Nat.floor_lt t0]; push_cast; exact mul_lt_mul_of_pos_right h3 pk'
  · have e : (((y + 1) * 2 ^ k - 1 : ℕ) : ℝ) = (y + 1) * 2 ^ k - 1 := by
      rw [Nat.cast_sub (Nat.mul_pos (Nat.succ_pos y) pk)]; push_cast; ring
    refine ⟨(y + 1) * 2 ^ k - 1, Nat.div_eq_of_lt_le ?_ ?_, ?_, ?_⟩
    · rw [Nat.add_mul, one_mul]; omega
    · have : 0 < (y + 1) * 2 ^ k := Nat.mul_pos (Nat.succ_pos y) pk
      omega
    · rw [e, h3]; linarith
    · rw [e, h3]; linarith

/-- A height between the rows `b` and `b + h` lies in one of them. -/
theorem row {b h : ℕ} (h0 : 0 < h) {t : ℝ} (h1 : (b : ℝ) ≤ t) (h2 : t ≤ (b + h : ℕ)) : ∃ y, b ≤ y ∧ y < b + h ∧ (y : ℝ) ≤ t ∧ t ≤ y + 1 := by
  have t0 : 0 ≤ t := (Nat.cast_nonneg b).trans h1
  rcases lt_or_eq_of_le h2 with h3 | h3
  · exact ⟨⌊t⌋₊, Nat.le_floor h1, (Nat.floor_lt t0).2 h3, Nat.floor_le t0, (Nat.lt_floor_add_one _).le⟩
  · refine ⟨b + h - 1, by omega, by omega, ?_⟩
    have e : ((b + h - 1 : ℕ) : ℝ) = (b + h : ℕ) - 1 := by rw [Nat.cast_sub (by omega)]; push_cast; ring
    rw [e, h3]; constructor <;> linarith

/-- `z` lies in the closed cell `(x,y)` of level `n`. -/
def In (n x y : ℕ) (z : ℝ × ℝ) : Prop := ((x : ℝ) ≤ z.1 * 2 ^ n ∧ z.1 * 2 ^ n ≤ x + 1) ∧ ((y : ℝ) ≤ z.2 * 2 ^ n ∧ z.2 * 2 ^ n ≤ y + 1)

theorem mem_sideV {n x y : ℕ} {z : ℝ × ℝ} : z ∈ sideV n x y ↔ z.1 * 2 ^ n = x ∧ (y : ℝ) ≤ z.2 * 2 ^ n ∧ z.2 * 2 ^ n ≤ y + 1 := by
  rw [sideV, Set.mem_setOf_eq, eq_div_iff (p2 n).ne', div_le_iff₀ (p2 n), le_div_iff₀ (p2 n)]
theorem mem_sideH {n x y : ℕ} {z : ℝ × ℝ} : z ∈ sideH n x y ↔ z.2 * 2 ^ n = y ∧ (x : ℝ) ≤ z.1 * 2 ^ n ∧ z.1 * 2 ^ n ≤ x + 1 := by
  rw [sideH, Set.mem_setOf_eq, eq_div_iff (p2 n).ne', div_le_iff₀ (p2 n), le_div_iff₀ (p2 n)]
theorem mem_O {n a b w h : ℕ} {z : ℝ × ℝ} : z ∈ O n a b w h ↔
    ((a : ℝ) < z.1 * 2 ^ n ∧ z.1 * 2 ^ n < (a + w : ℕ)) ∧ ((b : ℝ) < z.2 * 2 ^ n ∧ z.2 * 2 ^ n < (b + h : ℕ)) := by
  rw [O, Set.mem_prod, Set.mem_Ioo, Set.mem_Ioo, div_lt_iff₀ (p2 n), lt_div_iff₀ (p2 n), div_lt_iff₀ (p2 n), lt_div_iff₀ (p2 n)]

theorem sub_K : drawn ⊆ K := subset_closure
theorem lineV {n x y : ℕ} (hin : Inside 2 n 0 0 x y) (hv : (page2 n).v x y ≠ 0) {z : ℝ × ℝ} (h1 : z.1 * 2 ^ n = x) (h2 : (y : ℝ) ≤ z.2 * 2 ^ n)
    (h3 : z.2 * 2 ^ n ≤ y + 1) : z ∈ drawn := Or.inr ⟨n, x, y, hin, Or.inl ⟨hv, mem_sideV.2 ⟨h1, h2, h3⟩⟩⟩
theorem lineH {n x y : ℕ} (hin : Inside 2 n 0 0 x y) (hv : (page2 n).h x y ≠ 0) {z : ℝ × ℝ} (h1 : z.2 * 2 ^ n = y) (h2 : (x : ℝ) ≤ z.1 * 2 ^ n)
    (h3 : z.1 * 2 ^ n ≤ x + 1) : z ∈ drawn := Or.inr ⟨n, x, y, hin, Or.inr ⟨hv, mem_sideH.2 ⟨h1, h2, h3⟩⟩⟩

/-! ### Points of the gasket -/

/-- A cell that is not white contains something drawn. -/
theorem drawn_in {n x y : ℕ} (hin : Inside 2 n 0 0 x y) (h : ¬ White n x y) : ∃ z ∈ drawn, In n x y z := by
  have h' : ¬ Bubble 2 (page2 n) x y := fun hB => h ⟨hin, hB⟩
  simp only [Bubble, not_forall] at h'
  obtain ⟨k, x', y', hi, hk⟩ := h'
  rw [page2_add] at hk
  have i2 : Inside 2 (n + k) 0 0 x' y' := hin.trans hi
  obtain ⟨rfl, rfl⟩ := hi
  have pk : 0 < 2 ^ k := by positivity
  let z : ℝ × ℝ := (x' / 2 ^ (n + k), y' / 2 ^ (n + k))
  have z1 : z.1 * 2 ^ (n + k) = x' := div_mul_cancel₀ _ (p2 _).ne'
  have z2 : z.2 * 2 ^ (n + k) = y' := div_mul_cancel₀ _ (p2 _).ne'
  refine ⟨z, ?_, ?_⟩
  · by_cases hv : (page2 (n + k)).v x' y' = 0
    · have hh : (page2 (n + k)).h x' y' ≠ 0 := fun hh => hk ⟨fun _ => hv, fun _ => hh⟩
      exact lineH i2 hh z2 (by rw [z1]) (by rw [z1]; linarith)
    · exact lineV i2 hv z1 (by rw [z2]) (by rw [z2]; linarith)
  · have b : ∀ (u : ℕ) (r : ℝ), r * 2 ^ (n + k) = u → ((u / 2 ^ k : ℕ) : ℝ) ≤ r * 2 ^ n ∧ r * 2 ^ n ≤ (u / 2 ^ k : ℕ) + 1 := by
      intro u r hr
      have e : r * 2 ^ n * 2 ^ k = u := by rw [← hr, pow_add]; ring
      have a1 : u / 2 ^ k * 2 ^ k ≤ u := Nat.div_mul_le_self _ _
      have a2 : u < (u / 2 ^ k + 1) * 2 ^ k := by rw [add_mul, one_mul]; exact Nat.lt_div_mul_add pk
      have a1' : ((u / 2 ^ k : ℕ) : ℝ) * 2 ^ k ≤ u := by exact_mod_cast a1
      have a2' : (u : ℝ) < (((u / 2 ^ k : ℕ) : ℝ) + 1) * 2 ^ k := by exact_mod_cast a2
      rw [← e] at a1' a2'
      exact ⟨le_of_mul_le_mul_right a1' (p2 k), (lt_of_mul_lt_mul_right a2' (p2 k).le).le⟩
    exact ⟨b _ _ z1, b _ _ z2⟩

/-- A point that lies in cells that are not white at all later levels belongs to the gasket. -/
theorem mem_K {z : ℝ × ℝ} (n : ℕ) (H : ∀ k, ∃ x y, Inside 2 (n + k) 0 0 x y ∧ ¬ White (n + k) x y ∧ In (n + k) x y z) : z ∈ K := by
  refine Metric.mem_closure_iff.2 fun ε hε => ?_
  obtain ⟨k, hk⟩ := exists_pow_lt_of_lt_one hε (show (1 / 2 : ℝ) < 1 by norm_num)
  obtain ⟨x, y, hi, hw, ⟨h1, h2⟩, h3, h4⟩ := H k
  obtain ⟨u, hu, ⟨g1, g2⟩, g3, g4⟩ := drawn_in hi hw
  refine ⟨u, hu, ?_⟩
  have small : ∀ r s c : ℝ, c ≤ r * 2 ^ (n + k) → r * 2 ^ (n + k) ≤ c + 1 → c ≤ s * 2 ^ (n + k) → s * 2 ^ (n + k) ≤ c + 1 → |r - s| < ε := by
    intro r s c a1 a2 a3 a4
    have : |r - s| * 2 ^ (n + k) ≤ 1 := by
      have e : |r - s| * 2 ^ (n + k) = |(r - s) * 2 ^ (n + k)| := by rw [abs_mul, abs_of_pos (p2 (n + k))]
      rw [e, sub_mul, abs_le]; constructor <;> linarith
    have b1 : (1 : ℝ) ≤ 2 ^ n := one_le_pow₀ (by norm_num)
    have b2 : |r - s| * 2 ^ k ≤ 1 := by
      refine le_trans ?_ this
      refine mul_le_mul_of_nonneg_left ?_ (abs_nonneg _)
      rw [pow_add]; nlinarith [p2 k]
    have b3 : |r - s| ≤ (1 / 2) ^ k := by rw [one_div, inv_pow, ← one_div, le_div_iff₀ (p2 k)]; exact b2
    exact b3.trans_lt hk
  rw [Prod.dist_eq, max_lt_iff]
  exact ⟨small _ _ _ h1 h2 g1 g2, small _ _ _ h3 h4 g3 g4⟩

/-- **A point off the gasket lies in a white cell.** -/
theorem off_K {z : ℝ × ℝ} (hz : z ∈ square) (h : z ∉ K) : ∃ n x y, White n x y ∧ In n x y z := by
  by_contra hc
  simp only [not_exists, not_and] at hc
  refine h (mem_K 0 fun k => ?_)
  obtain ⟨⟨h1, h2⟩, h3, h4⟩ := hz
  have f : ∀ r : ℝ, 0 < r → r < 1 → ⌊r * 2 ^ (0 + k)⌋₊ < 2 ^ (0 + k) ∧ ((⌊r * 2 ^ (0 + k)⌋₊ : ℕ) : ℝ) ≤ r * 2 ^ (0 + k) ∧ r * 2 ^ (0 + k) ≤ (⌊r * 2 ^ (0 + k)⌋₊ : ℕ) + 1 := by
    intro r r0 r1
    have t0 : 0 ≤ r * 2 ^ (0 + k) := mul_nonneg r0.le (p2 _).le
    refine ⟨(Nat.floor_lt t0).2 ?_, Nat.floor_le t0, (Nat.lt_floor_add_one _).le⟩
    push_cast; nlinarith [p2 (0 + k)]
  have a := f _ h1 h2; have b := f _ h3 h4
  have i : In (0 + k) ⌊z.1 * 2 ^ (0 + k)⌋₊ ⌊z.2 * 2 ^ (0 + k)⌋₊ z := ⟨a.2, b.2⟩
  exact ⟨_, _, inside_iff.2 ⟨a.1, b.1⟩, fun hw => hc _ _ _ hw i, i⟩

/-! ### The sides of a rectangle belong to the gasket -/
section sides
variable {n a b w h : ℕ} (r : Rect n a b w h)
include r

theorem Rect.le : a + w ≤ 2 ^ n ∧ b + h ≤ 2 ^ n := by
  have := white_in (r.white (a + w - 1) (b + h - 1) (by have := r.w0; omega) (by have := r.w0; omega) (by have := r.h0; omega) (by have := r.h0; omega))
  omega

theorem side_left {z : ℝ × ℝ} (h1 : z.1 * 2 ^ n = a) (h2 : (b : ℝ) ≤ z.2 * 2 ^ n) (h3 : z.2 * 2 ^ n ≤ (b + h : ℕ)) : z ∈ K := by
  obtain ⟨y, y1, y2, y3, y4⟩ := row r.h0 h2 h3
  have l := r.le; have w0 := r.w0
  rcases r.left y y1 y2 with hv | ⟨ha, hn⟩
  · exact sub_K (lineV (inside_iff.2 ⟨by omega, by omega⟩) hv h1 y3 y4)
  · refine mem_K n fun k => ?_
    obtain ⟨q, q1, q2, q3⟩ := pick k y y3 y4
    have hm := never_later shutR hn k (2 ^ k * (a - 1) + (2 ^ k - 1)) q (last_div _ _) q1 fun i hi => by rw [last_digits hi]; simpa using bit _
    have hin : Inside 2 (n + k) 0 0 (2 ^ k * (a - 1) + (2 ^ k - 1)) q :=
      (inside_iff.2 (show a - 1 < 2 ^ n ∧ y < 2 ^ n by omega)).trans ⟨last_div _ _, q1⟩
    have pk : 0 < 2 ^ k := by positivity
    have e : ((2 ^ k * (a - 1) + (2 ^ k - 1) : ℕ) : ℝ) + 1 = 2 ^ k * a := by
      obtain ⟨u, rfl⟩ : ∃ u, a = u + 1 := ⟨a - 1, by omega⟩
      have : 2 ^ k * (u + 1 - 1) + (2 ^ k - 1) + 1 = 2 ^ k * (u + 1) := by rw [Nat.add_sub_cancel, Nat.mul_succ]; omega
      exact_mod_cast this
    have z1 : z.1 * 2 ^ (n + k) = 2 ^ k * a := by rw [pow_add, ← mul_assoc, h1]; ring
    refine ⟨_, q, hin, fun hw => ?_, ⟨by rw [z1]; linarith, by rw [z1]; linarith⟩, by rw [pow_add, ← mul_assoc]; exact q2, by rw [pow_add, ← mul_assoc]; exact q3⟩
    have := (white_iff hin).1 hw; have := shut_ge shutR hm; omega

theorem side_right {z : ℝ × ℝ} (h1 : z.1 * 2 ^ n = (a + w : ℕ)) (h2 : (b : ℝ) ≤ z.2 * 2 ^ n) (h3 : z.2 * 2 ^ n ≤ (b + h : ℕ)) : z ∈ K := by
  obtain ⟨y, y1, y2, y3, y4⟩ := row r.h0 h2 h3
  have l := r.le; have w0 := r.w0
  by_cases hp : a + w = 2 ^ n
  · refine sub_K (Or.inl ?_)
    have e : z.1 = 1 := by
      have : z.1 * 2 ^ n = 1 * 2 ^ n := by rw [h1, hp]; push_cast; ring
      exact mul_right_cancel₀ (p2 n).ne' this
    have c1 : 0 ≤ z.2 := nonneg_of_mul_nonneg_left ((Nat.cast_nonneg b).trans h2) (p2 n)
    have c2 : z.2 ≤ 1 := by
      have : z.2 * 2 ^ n ≤ 1 * 2 ^ n := h3.trans (by rw [one_mul]; exact_mod_cast l.2)
      exact le_of_mul_le_mul_right this (p2 n)
    exact ⟨⟨by rw [e]; norm_num, by rw [e], c1, c2⟩, Or.inr (Or.inl e)⟩
  rcases r.right y y1 y2 with hv | hv | hn
  · exact absurd hv hp
  · exact sub_K (lineV (inside_iff.2 ⟨by omega, by omega⟩) hv h1 y3 y4)
  · refine mem_K n fun k => ?_
    obtain ⟨q, q1, q2, q3⟩ := pick k y y3 y4
    have hm := never_later shutL hn k (2 ^ k * (a + w)) q (first_div _ _) q1 fun i hi => by rw [first_digits hi]; simpa using bit _
    have hin : Inside 2 (n + k) 0 0 (2 ^ k * (a + w)) q := (inside_iff.2 (show a + w < 2 ^ n ∧ y < 2 ^ n by omega)).trans ⟨first_div _ _, q1⟩
    have z1 : z.1 * 2 ^ (n + k) = ((2 ^ k * (a + w) : ℕ) : ℝ) := by rw [pow_add, ← mul_assoc, h1]; push_cast; ring
    refine ⟨_, q, hin, fun hw => ?_, ⟨by rw [z1], by rw [z1]; linarith⟩, by rw [pow_add, ← mul_assoc]; exact q2, by rw [pow_add, ← mul_assoc]; exact q3⟩
    have := (white_iff hin).1 hw; have := shut_ge shutL hm; omega

theorem side_top {z : ℝ × ℝ} (h1 : z.2 * 2 ^ n = b) (h2 : (a : ℝ) ≤ z.1 * 2 ^ n) (h3 : z.1 * 2 ^ n ≤ (a + w : ℕ)) : z ∈ K := by
  obtain ⟨y, y1, y2, y3, y4⟩ := row r.w0 h2 h3
  have l := r.le; have w0 := r.h0
  rcases r.top y y1 y2 with hv | ⟨ha, hn⟩
  · exact sub_K (lineH (inside_iff.2 ⟨by omega, by omega⟩) hv h1 y3 y4)
  · refine mem_K n fun k => ?_
    obtain ⟨q, q1, q2, q3⟩ := pick k y y3 y4
    have hm := never_later shutB hn k q (2 ^ k * (b - 1) + (2 ^ k - 1)) q1 (last_div _ _) fun i hi => by rw [last_digits hi]; simpa using bit _
    have hin : Inside 2 (n + k) 0 0 q (2 ^ k * (b - 1) + (2 ^ k - 1)) :=
      (inside_iff.2 (show y < 2 ^ n ∧ b - 1 < 2 ^ n by omega)).trans ⟨q1, last_div _ _⟩
    have pk : 0 < 2 ^ k := by positivity
    have e : ((2 ^ k * (b - 1) + (2 ^ k - 1) : ℕ) : ℝ) + 1 = 2 ^ k * b := by
      obtain ⟨u, rfl⟩ : ∃ u, b = u + 1 := ⟨b - 1, by omega⟩
      have : 2 ^ k * (u + 1 - 1) + (2 ^ k - 1) + 1 = 2 ^ k * (u + 1) := by rw [Nat.add_sub_cancel, Nat.mul_succ]; omega
      exact_mod_cast this
    have z1 : z.2 * 2 ^ (n + k) = 2 ^ k * b := by rw [pow_add, ← mul_assoc, h1]; ring
    refine ⟨q, _, hin, fun hw => ?_, ⟨by rw [pow_add, ← mul_assoc]; exact q2, by rw [pow_add, ← mul_assoc]; exact q3⟩, by rw [z1]; linarith, by rw [z1]; linarith⟩
    have := (white_iff hin).1 hw; have := shut_ge shutB hm; omega

theorem side_bottom {z : ℝ × ℝ} (h1 : z.2 * 2 ^ n = (b + h : ℕ)) (h2 : (a : ℝ) ≤ z.1 * 2 ^ n) (h3 : z.1 * 2 ^ n ≤ (a + w : ℕ)) : z ∈ K := by
  obtain ⟨y, y1, y2, y3, y4⟩ := row r.w0 h2 h3
  have l := r.le; have w0 := r.h0
  by_cases hp : b + h = 2 ^ n
  · refine sub_K (Or.inl ?_)
    have e : z.2 = 1 := by
      have : z.2 * 2 ^ n = 1 * 2 ^ n := by rw [h1, hp]; push_cast; ring
      exact mul_right_cancel₀ (p2 n).ne' this
    have c1 : 0 ≤ z.1 := nonneg_of_mul_nonneg_left ((Nat.cast_nonneg a).trans h2) (p2 n)
    have c2 : z.1 ≤ 1 := by
      have : z.1 * 2 ^ n ≤ 1 * 2 ^ n := h3.trans (by rw [one_mul]; exact_mod_cast l.1)
      exact le_of_mul_le_mul_right this (p2 n)
    exact ⟨⟨c1, c2, by rw [e]; norm_num, by rw [e]⟩, Or.inr (Or.inr (Or.inr e))⟩
  rcases r.bottom y y1 y2 with hv | hv | hn
  · exact absurd hv hp
  · exact sub_K (lineH (inside_iff.2 ⟨by omega, by omega⟩) hv h1 y3 y4)
  · refine mem_K n fun k => ?_
    obtain ⟨q, q1, q2, q3⟩ := pick k y y3 y4
    have hm := never_later shutT hn k q (2 ^ k * (b + h)) q1 (first_div _ _) fun i hi => by rw [first_digits hi]; simpa using bit _
    have hin : Inside 2 (n + k) 0 0 q (2 ^ k * (b + h)) := (inside_iff.2 (show y < 2 ^ n ∧ b + h < 2 ^ n by omega)).trans ⟨q1, first_div _ _⟩
    have z1 : z.2 * 2 ^ (n + k) = ((2 ^ k * (b + h) : ℕ) : ℝ) := by rw [pow_add, ← mul_assoc, h1]; push_cast; ring
    refine ⟨q, _, hin, fun hw => ?_, ⟨by rw [pow_add, ← mul_assoc]; exact q2, by rw [pow_add, ← mul_assoc]; exact q3⟩, by rw [z1], by rw [z1]; linarith⟩
    have := (white_iff hin).1 hw; have := shut_ge shutT hm; omega

/-! ### Nothing is drawn inside -/

theorem O_square : O n a b w h ⊆ square := by
  intro z hz
  obtain ⟨⟨h1, h2⟩, h3, h4⟩ := mem_O.1 hz
  have l := r.le
  have l1 : ((a + w : ℕ) : ℝ) ≤ 2 ^ n := by exact_mod_cast l.1
  have l2 : ((b + h : ℕ) : ℝ) ≤ 2 ^ n := by exact_mod_cast l.2
  have a0 := Nat.cast_nonneg (α := ℝ) a; have b0 := Nat.cast_nonneg (α := ℝ) b
  have p := p2 n
  exact ⟨⟨by by_contra hc; nlinarith, by by_contra hc; nlinarith⟩, by by_contra hc; nlinarith, by by_contra hc; nlinarith⟩

theorem O_drawn : Disjoint (O n a b w h) drawn := by
  rw [Set.disjoint_left]
  rintro z hz (hf | ⟨m, x, y, hin, hl⟩)
  · obtain ⟨⟨h1, h2⟩, h3, h4⟩ := O_square r hz
    rcases hf.2 with e | e | e | e <;> linarith
  obtain ⟨⟨h1, h2⟩, h3, h4⟩ := mem_O.1 hz
  have hx := inside_iff.1 hin
  -- the cell `(X,q)` of level `n + m` at the point, for a line with the coordinates `X = 2^n x`
  have cmp : ∀ (t : ℝ) (q c d : ℕ), (c : ℝ) < t * 2 ^ n → t * 2 ^ n < (d : ℕ) → (q : ℝ) ≤ t * 2 ^ m * 2 ^ n → t * 2 ^ m * 2 ^ n ≤ q + 1 → c ≤ q / 2 ^ m ∧ q / 2 ^ m < d := by
    intro t q c d a1 a2 a3 a4
    have e : t * 2 ^ m * 2 ^ n = t * 2 ^ n * 2 ^ m := by ring
    rw [e] at a3 a4
    have b1 : (c : ℝ) * 2 ^ m < q + 1 := (mul_lt_mul_of_pos_right a1 (p2 m)).trans_le a4
    have b2 : (q : ℝ) < d * 2 ^ m := a3.trans_lt (mul_lt_mul_of_pos_right a2 (p2 m))
    have b1' : c * 2 ^ m < q + 1 := by exact_mod_cast b1
    have b2' : q < d * 2 ^ m := by exact_mod_cast b2
    exact ⟨(Nat.le_div_iff_mul_le (by positivity)).2 (by omega), (Nat.div_lt_iff_lt_mul (by positivity)).2 b2'⟩
  have cmp' : ∀ (t : ℝ) (q c d : ℕ), (c : ℝ) < t * 2 ^ n → t * 2 ^ n < (d : ℕ) → (q : ℝ) = t * 2 ^ m * 2 ^ n → c * 2 ^ m < q ∧ q < d * 2 ^ m := by
    intro t q c d a1 a2 a3
    have e : t * 2 ^ m * 2 ^ n = t * 2 ^ n * 2 ^ m := by ring
    rw [e] at a3
    have b1 : (c : ℝ) * 2 ^ m < q := by rw [a3]; exact mul_lt_mul_of_pos_right a1 (p2 m)
    have b2 : (q : ℝ) < d * 2 ^ m := by rw [a3]; exact mul_lt_mul_of_pos_right a2 (p2 m)
    exact ⟨by exact_mod_cast b1, by exact_mod_cast b2⟩
  have pm : 0 < 2 ^ m := by positivity
  rcases hl with ⟨hv, hs⟩ | ⟨hv, hs⟩
  · obtain ⟨s1, s2, s3⟩ := mem_sideV.1 hs
    obtain ⟨q, q1, q2, q3⟩ := pick n y s2 s3
    have cq := cmp _ q b (b + h) h3 h4 q2 q3
    have cx := cmp' z.1 (2 ^ n * x) a (a + w) h1 h2 (by rw [s1]; push_cast; ring)
    have hvM : (page2 (m + n)).v (2 ^ n * x) q ≠ 0 := by rw [v_later, q1]; exact hv
    have xl : a ≤ 2 ^ n * x / 2 ^ m ∧ 2 ^ n * x / 2 ^ m < a + w := ⟨(Nat.le_div_iff_mul_le pm).2 cx.1.le, (Nat.div_lt_iff_lt_mul pm).2 cx.2⟩
    have hw := r.white _ _ xl.1 xl.2 cq.1 cq.2
    rw [add_comm m n] at hvM
    by_cases h0 : 2 ^ n * x % 2 ^ m = 0
    · obtain ⟨X, hX⟩ := Nat.dvd_of_mod_eq_zero h0
      rw [hX, v_later] at hvM
      rw [hX] at cx
      refine hvM (r.iv X _ ?_ ?_ cq.1 cq.2)
      · exact lt_of_mul_lt_mul_left (by rw [mul_comm (2 ^ m) a]; exact cx.1) (Nat.zero_le (2 ^ m))
      · exact lt_of_mul_lt_mul_left (by rw [mul_comm (2 ^ m) (a + w)]; exact cx.2) (Nat.zero_le (2 ^ m))
    · exact hvM ((white_inner hw).1 h0)
  · obtain ⟨s1, s2, s3⟩ := mem_sideH.1 hs
    obtain ⟨q, q1, q2, q3⟩ := pick n x s2 s3
    have cq := cmp _ q a (a + w) h1 h2 q2 q3
    have cx := cmp' z.2 (2 ^ n * y) b (b + h) h3 h4 (by rw [s1]; push_cast; ring)
    have hvM : (page2 (m + n)).h q (2 ^ n * y) ≠ 0 := by rw [h_later, q1]; exact hv
    have xl : b ≤ 2 ^ n * y / 2 ^ m ∧ 2 ^ n * y / 2 ^ m < b + h := ⟨(Nat.le_div_iff_mul_le pm).2 cx.1.le, (Nat.div_lt_iff_lt_mul pm).2 cx.2⟩
    have hw := r.white _ _ cq.1 cq.2 xl.1 xl.2
    rw [add_comm m n] at hvM
    by_cases h0 : 2 ^ n * y % 2 ^ m = 0
    · obtain ⟨X, hX⟩ := Nat.dvd_of_mod_eq_zero h0
      rw [hX, h_later] at hvM
      rw [hX] at cx
      refine hvM (r.ih _ X cq.1 cq.2 ?_ ?_)
      · exact lt_of_mul_lt_mul_left (by rw [mul_comm (2 ^ m) b]; exact cx.1) (Nat.zero_le (2 ^ m))
      · exact lt_of_mul_lt_mul_left (by rw [mul_comm (2 ^ m) (b + h)]; exact cx.2) (Nat.zero_le (2 ^ m))
    · exact hvM ((white_inner hw).2 h0)

theorem O_open : IsOpen (O n a b w h) := isOpen_Ioo.prod isOpen_Ioo
theorem O_K : Disjoint (O n a b w h) K := (O_drawn r).closure_right (O_open r)

theorem O_closure : closure (O n a b w h) = Set.Icc ((a : ℝ) / 2 ^ n) ((a + w : ℕ) / 2 ^ n) ×ˢ Set.Icc ((b : ℝ) / 2 ^ n) ((b + h : ℕ) / 2 ^ n) := by
  have w0 := r.w0; have h0 := r.h0
  rw [O, closure_prod_eq, closure_Ioo, closure_Ioo]
  · exact (div_lt_div_of_pos_right (by exact_mod_cast (by omega : b < b + h)) (p2 n)).ne
  · exact (div_lt_div_of_pos_right (by exact_mod_cast (by omega : a < a + w)) (p2 n)).ne
theorem mem_closure_O {z : ℝ × ℝ} : z ∈ closure (O n a b w h) ↔
    ((a : ℝ) ≤ z.1 * 2 ^ n ∧ z.1 * 2 ^ n ≤ (a + w : ℕ)) ∧ ((b : ℝ) ≤ z.2 * 2 ^ n ∧ z.2 * 2 ^ n ≤ (b + h : ℕ)) := by
  rw [O_closure r, Set.mem_prod, Set.mem_Icc, Set.mem_Icc, div_le_iff₀ (p2 n), le_div_iff₀ (p2 n), div_le_iff₀ (p2 n), le_div_iff₀ (p2 n)]

/-- **The boundary of the rectangle belongs to the gasket.** -/
theorem border {z : ℝ × ℝ} (hz : z ∈ closure (O n a b w h)) (hn : z ∉ O n a b w h) : z ∈ K := by
  obtain ⟨⟨h1, h2⟩, h3, h4⟩ := (mem_closure_O r).1 hz
  rcases eq_or_lt_of_le h1 with e1 | e1
  · exact side_left r e1.symm h3 h4
  rcases eq_or_lt_of_le h2 with e2 | e2
  · exact side_right r e2 h3 h4
  rcases eq_or_lt_of_le h3 with e3 | e3
  · exact side_top r e3.symm h1 h2
  rcases eq_or_lt_of_le h4 with e4 | e4
  · exact side_bottom r e4 h1 h2
  exact absurd (mem_O.2 ⟨⟨e1, e2⟩, e3, e4⟩) hn

/-- **The rectangle is a component of the complement.** -/
theorem component {z : ℝ × ℝ} (hz : z ∈ O n a b w h) : connectedComponentIn (square \ K) z = O n a b w h := by
  have sub : O n a b w h ⊆ square \ K := fun u hu => ⟨O_square r hu, Set.disjoint_left.1 (O_K r) hu⟩
  have cv : IsPreconnected (O n a b w h) := ((convex_Ioo _ _).prod (convex_Ioo _ _)).isPreconnected
  refine Set.Subset.antisymm ?_ (cv.subset_connectedComponentIn hz sub)
  have pc := isPreconnected_connectedComponentIn (F := square \ K) (x := z)
  refine pc.subset_left_of_subset_union (O_open r) isClosed_closure.isOpen_compl
    (Set.disjoint_left.2 fun u h1 h2 => h2 (subset_closure h1)) (fun u hu => ?_) ⟨z, mem_connectedComponentIn (sub hz), hz⟩
  by_cases h1 : u ∈ O n a b w h
  · exact Or.inl h1
  · exact Or.inr fun h2 => (connectedComponentIn_subset _ _ hu).2 (border r h2 h1)

theorem isBlock : IsBlock (O n a b w h) := by
  have w0 := r.w0; have h0 := r.h0
  have hz : (((a : ℝ) + 1 / 2) / 2 ^ n, ((b : ℝ) + 1 / 2) / 2 ^ n) ∈ O n a b w h := by
    have w1 : (1 : ℝ) ≤ w := by exact_mod_cast w0
    have h1 : (1 : ℝ) ≤ h := by exact_mod_cast h0
    rw [mem_O]; simp only [div_mul_cancel₀ _ (p2 n).ne']; push_cast
    exact ⟨⟨by linarith, by linarith⟩, by linarith, by linarith⟩
  exact ⟨_, ⟨O_square r hz, Set.disjoint_left.1 (O_K r) hz⟩, (component r hz).symm⟩
end sides

/-- **Theorem 4.3, shapes.**  Every white block is an open rectangle of `1 × 1`, `1 × 2` or `2 × 2` cells of some level: a square, or a rectangle
twice as high as it is wide. -/
theorem shapes {U : Set (ℝ × ℝ)} (hU : IsBlock U) : ∃ n a b w h, Shape w h ∧ Rect n a b w h ∧ U = O n a b w h := by
  obtain ⟨z, hz, rfl⟩ := hU
  obtain ⟨N, x, y, hw, ⟨i1, i2⟩, i3, i4⟩ := off_K hz.1 hz.2
  obtain ⟨k, n, a, b, w, h, rfl, hs, r, h1, h2, h3, h4⟩ := exists_rect N x y hw
  refine ⟨n, a, b, w, h, hs, r, component r ?_⟩
  by_contra hn
  refine hz.2 (border r ((mem_closure_O r).2 ?_) hn)
  have pk : 0 < 2 ^ k := by positivity
  have f : ∀ (t : ℝ) (u c d : ℕ), (u : ℝ) ≤ t * 2 ^ (n + k) → t * 2 ^ (n + k) ≤ u + 1 → c ≤ u / 2 ^ k → u / 2 ^ k < d → (c : ℝ) ≤ t * 2 ^ n ∧ t * 2 ^ n ≤ (d : ℕ) := by
    intro t u c d a1 a2 a3 a4
    have e : t * 2 ^ (n + k) = t * 2 ^ n * 2 ^ k := by rw [pow_add]; ring
    rw [e] at a1 a2
    have b1 : ((c * 2 ^ k : ℕ) : ℝ) ≤ u := by exact_mod_cast (Nat.le_div_iff_mul_le pk).1 a3
    have b2 : (u : ℝ) + 1 ≤ ((d * 2 ^ k : ℕ) : ℝ) := by exact_mod_cast (Nat.div_lt_iff_lt_mul pk).1 a4
    push_cast at b1 b2
    exact ⟨le_of_mul_le_mul_right (b1.trans a1) (p2 k), le_of_mul_le_mul_right (a2.trans b2) (p2 k)⟩
  exact ⟨f _ _ _ _ i1 i2 h1 h2, f _ _ _ _ i3 i4 h3 h4⟩

/-! ### Contacts -/

/-- **Theorem 4.3, contacts.**  The closures of two different white blocks have at most one point in common; so they never share a piece of an edge. -/
theorem contacts {U V : Set (ℝ × ℝ)} (hU : IsBlock U) (hV : IsBlock V) (hne : U ≠ V) : (closure U ∩ closure V).Subsingleton := by
  obtain ⟨n, a, b, w, h, -, r, rfl⟩ := shapes hU
  obtain ⟨m, c, d, w', h', -, r', rfl⟩ := shapes hV
  have dis : Disjoint (O n a b w h) (O m c d w' h') := Set.disjoint_left.2 fun z h1 h2 => hne ((component r h1).symm.trans (component r' h2))
  have w0 := r.w0; have h0 := r.h0; have w0' := r'.w0; have h0' := r'.h0
  have pn := p2 n; have pm := p2 m
  have P : 0 < (2 : ℝ) ^ n * 2 ^ m := mul_pos pn pm
  -- corners in units of level `n + m`
  have key : ∀ x y : ℕ, 2 ^ m * a ≤ x → x < 2 ^ m * (a + w) → 2 ^ n * c ≤ x → x < 2 ^ n * (c + w') → 2 ^ m * b ≤ y → y < 2 ^ m * (b + h) →
      2 ^ n * d ≤ y → y < 2 ^ n * (d + h') → False := by
    intro x y a1 a2 a3 a4 a5 a6 a7 a8
    have up : ∀ u v : ℕ, u < v → (u : ℝ) + 1 ≤ v := fun u v huv => by exact_mod_cast huv
    have a1' : ((2 ^ m * a : ℕ) : ℝ) ≤ x := by exact_mod_cast a1
    have a3' : ((2 ^ n * c : ℕ) : ℝ) ≤ x := by exact_mod_cast a3
    have a5' : ((2 ^ m * b : ℕ) : ℝ) ≤ y := by exact_mod_cast a5
    have a7' : ((2 ^ n * d : ℕ) : ℝ) ≤ y := by exact_mod_cast a7
    have a2' := up _ _ a2; have a4' := up _ _ a4; have a6' := up _ _ a6; have a8' := up _ _ a8
    push_cast at a1' a2' a3' a4' a5' a6' a7' a8'
    let z : ℝ × ℝ := ((x + 1 / 2) / (2 ^ n * 2 ^ m), (y + 1 / 2) / (2 ^ n * 2 ^ m))
    have z1 : z.1 * 2 ^ n * 2 ^ m = x + 1 / 2 := by rw [mul_assoc]; exact div_mul_cancel₀ _ P.ne'
    have z2 : z.2 * 2 ^ n * 2 ^ m = y + 1 / 2 := by rw [mul_assoc]; exact div_mul_cancel₀ _ P.ne'
    have z3 : z.1 * 2 ^ m * 2 ^ n = x + 1 / 2 := by rw [← z1]; ring
    have z4 : z.2 * 2 ^ m * 2 ^ n = y + 1 / 2 := by rw [← z2]; ring
    have l1 : ∀ {s t : ℝ}, s * 2 ^ m < t * 2 ^ m → s < t := fun h => lt_of_mul_lt_mul_right h pm.le
    have l2 : ∀ {s t : ℝ}, s * 2 ^ n < t * 2 ^ n → s < t := fun h => lt_of_mul_lt_mul_right h pn.le
    refine (Set.disjoint_left.1 dis : ∀ ⦃u⦄, u ∈ O n a b w h → u ∉ O m c d w' h') (show z ∈ _ from mem_O.2 ?_) (mem_O.2 ?_) <;> push_cast
    · exact ⟨⟨l1 (by rw [z1]; linarith), l1 (by rw [z1]; linarith)⟩, l1 (by rw [z2]; linarith), l1 (by rw [z2]; linarith)⟩
    · exact ⟨⟨l2 (by rw [z3]; linarith), l2 (by rw [z3]; linarith)⟩, l2 (by rw [z4]; linarith), l2 (by rw [z4]; linarith)⟩
  have pmN : 0 < 2 ^ m := by positivity
  have pnN : 0 < 2 ^ n := by positivity
  have dv : ∀ {u p q k : ℕ}, 0 < 2 ^ k → 2 ^ k * p ≤ u → u < 2 ^ k * q → p ≤ u / 2 ^ k ∧ u / 2 ^ k < q := fun hk h1 h2 =>
    ⟨(Nat.le_div_iff_mul_le hk).2 (by rw [mul_comm]; exact h1), (Nat.div_lt_iff_lt_mul hk).2 (by rw [mul_comm]; exact h2)⟩
  rintro p ⟨p1, p2'⟩ q ⟨q1, q2⟩
  obtain ⟨⟨a1, a2⟩, a3, a4⟩ := (mem_closure_O r).1 p1
  obtain ⟨⟨b1, b2⟩, b3, b4⟩ := (mem_closure_O r').1 p2'
  obtain ⟨⟨c1, c2⟩, c3, c4⟩ := (mem_closure_O r).1 q1
  obtain ⟨⟨d1, d2⟩, d3, d4⟩ := (mem_closure_O r').1 q2
  have sc : ∀ {t : ℝ} {u v i j : ℕ}, (u : ℝ) ≤ t * 2 ^ i → t * 2 ^ j ≤ (v : ℕ) → 2 ^ j * u ≤ 2 ^ i * v := by
    intro t u v i j h1 h2
    have g1 := mul_le_mul_of_nonneg_right h1 (p2 j).le
    have g2 := mul_le_mul_of_nonneg_right h2 (p2 i).le
    have : ((2 ^ j * u : ℕ) : ℝ) ≤ ((2 ^ i * v : ℕ) : ℝ) := by push_cast; nlinarith
    exact_mod_cast this
  -- equality of a coordinate if the intervals only touch
  have eqc : ∀ {s t : ℝ} {u v i j : ℕ}, 2 ^ j * u = 2 ^ i * v → (u : ℝ) ≤ s * 2 ^ i → s * 2 ^ j ≤ (v : ℕ) → (u : ℝ) ≤ t * 2 ^ i → t * 2 ^ j ≤ (v : ℕ) → s = t := by
    intro s t u v i j e h1 h2 h3 h4
    have e' : (2 : ℝ) ^ j * u = 2 ^ i * v := by exact_mod_cast e
    have Q : 0 < (2 : ℝ) ^ i * 2 ^ j := mul_pos (p2 i) (p2 j)
    have f : ∀ {x : ℝ}, (u : ℝ) ≤ x * 2 ^ i → x * 2 ^ j ≤ (v : ℕ) → x * (2 ^ i * 2 ^ j) = 2 ^ j * u := by
      intro x k1 k2
      have g1 := mul_le_mul_of_nonneg_right k1 (p2 j).le
      have g2 := mul_le_mul_of_nonneg_right k2 (p2 i).le
      refine le_antisymm ?_ ?_ <;> nlinarith
    exact mul_right_cancel₀ Q.ne' ((f h1 h2).trans (f h3 h4).symm)
  have X1 := sc a1 b2; have X2 := sc b1 a2; have Y1 := sc a3 b4; have Y2 := sc b3 a4
  have g1 : 2 ^ m * a < 2 ^ m * (a + w) := Nat.mul_lt_mul_of_pos_left (by omega) pmN
  have g2 : 2 ^ n * c < 2 ^ n * (c + w') := Nat.mul_lt_mul_of_pos_left (by omega) pnN
  have g3 : 2 ^ m * b < 2 ^ m * (b + h) := Nat.mul_lt_mul_of_pos_left (by omega) pmN
  have g4 : 2 ^ n * d < 2 ^ n * (d + h') := Nat.mul_lt_mul_of_pos_left (by omega) pnN
  by_cases hY : 2 ^ m * b < 2 ^ n * (d + h') ∧ 2 ^ n * d < 2 ^ m * (b + h)
  · -- the rows overlap, so the columns only touch, and then the two share a piece of a side
    exfalso
    obtain ⟨Y, y1, y2, y3, y4⟩ : ∃ Y, 2 ^ m * b ≤ Y ∧ Y < 2 ^ m * (b + h) ∧ 2 ^ n * d ≤ Y ∧ Y < 2 ^ n * (d + h') := by
      rcases le_total (2 ^ m * b) (2 ^ n * d) with hl | hl
      · exact ⟨2 ^ n * d, hl, hY.2, le_rfl, g4⟩
      · exact ⟨2 ^ m * b, le_rfl, g3, hl, hY.1⟩
    have e1 := dv pmN y1 y2; have e2 := dv pnN y3 y4
    rcases Nat.lt_or_ge (2 ^ m * a) (2 ^ n * (c + w')) with k1 | k1
    · rcases Nat.lt_or_ge (2 ^ n * c) (2 ^ m * (a + w)) with k2 | k2
      · rcases le_total (2 ^ m * a) (2 ^ n * c) with hl | hl
        · exact key (2 ^ n * c) Y hl k2 le_rfl g2 y1 y2 y3 y4
        · exact key (2 ^ m * a) Y le_rfl g1 hl k1 y1 y2 y3 y4
      · exact no_side_v r r' (le_antisymm k2 X2) e1.1 e1.2 e2.1 e2.2
    · exact no_side_v r' r (le_antisymm k1 X1) e2.1 e2.2 e1.1 e1.2
  · have py : p.2 = q.2 := by
      rcases not_and_or.1 hY with hY | hY
      · exact eqc (le_antisymm Y1 (not_lt.1 hY)) a3 b4 c3 d4
      · exact eqc (le_antisymm Y2 (not_lt.1 hY)) b3 a4 d3 c4
    refine Prod.ext ?_ py
    by_cases hX : 2 ^ m * a < 2 ^ n * (c + w') ∧ 2 ^ n * c < 2 ^ m * (a + w)
    · exfalso
      obtain ⟨X, x1, x2, x3, x4⟩ : ∃ X, 2 ^ m * a ≤ X ∧ X < 2 ^ m * (a + w) ∧ 2 ^ n * c ≤ X ∧ X < 2 ^ n * (c + w') := by
        rcases le_total (2 ^ m * a) (2 ^ n * c) with hl | hl
        · exact ⟨2 ^ n * c, hl, hX.2, le_rfl, g2⟩
        · exact ⟨2 ^ m * a, le_rfl, g1, hl, hX.1⟩
      have e1 := dv pmN x1 x2; have e2 := dv pnN x3 x4
      rcases not_and_or.1 hY with hY | hY
      · exact no_side_h r' r (le_antisymm (not_lt.1 hY) Y1) e2.1 e2.2 e1.1 e1.2
      · exact no_side_h r r' (le_antisymm (not_lt.1 hY) Y2) e1.1 e1.2 e2.1 e2.2
    · rcases not_and_or.1 hX with hX | hX
      · exact eqc (le_antisymm X1 (not_lt.1 hX)) a1 b2 c1 d2
      · exact eqc (le_antisymm X2 (not_lt.1 hX)) b1 a2 d1 c2

/-- **Theorem 4.3, the example.**  `B₂ = (6/8,7/8) × (7/8,1)` and `(23/32,3/4) × (13/16,7/8)` are white blocks, and they meet in the corner `(3/4,7/8)`. -/
theorem corner : IsBlock (Set.Ioo (3/4) (7/8) ×ˢ Set.Ioo (7/8) 1) ∧ IsBlock (Set.Ioo (23/32) (3/4) ×ˢ Set.Ioo (13/16) (7/8)) ∧
    closure (Set.Ioo (3/4 : ℝ) (7/8) ×ˢ Set.Ioo (7/8 : ℝ) 1) ∩ closure (Set.Ioo (23/32 : ℝ) (3/4) ×ˢ Set.Ioo (13/16 : ℝ) (7/8)) = {((3/4 : ℝ), (7/8 : ℝ))} := by
  have e1 : O 3 6 7 1 1 = Set.Ioo (3/4) (7/8) ×ˢ Set.Ioo (7/8) 1 := by rw [O]; norm_num
  have e2 : O 5 23 26 1 2 = Set.Ioo (23/32) (3/4) ×ˢ Set.Ioo (13/16) (7/8) := by rw [O]; norm_num
  refine ⟨e1 ▸ isBlock rect_B2, e2 ▸ isBlock rect_C, ?_⟩
  rw [closure_prod_eq, closure_prod_eq, closure_Ioo (by norm_num), closure_Ioo (by norm_num), closure_Ioo (by norm_num), closure_Ioo (by norm_num)]
  ext z
  simp only [Set.mem_inter_iff, Set.mem_prod, Set.mem_Icc, Set.mem_singleton_iff, Prod.ext_iff]
  constructor
  · rintro ⟨⟨⟨h1, h2⟩, h3, h4⟩, ⟨h5, h6⟩, h7, h8⟩; exact ⟨by linarith, by linarith⟩
  · rintro ⟨h1, h2⟩; rw [h1, h2]; norm_num
end Blocks
