import ConantGasket.Classification
import Mathlib.Algebra.Group.Commutator
import Mathlib.GroupTheory.Subgroup.Center
import Mathlib.GroupTheory.SpecificGroups.Quaternion
import Mathlib.GroupTheory.SpecificGroups.Dihedral
open Finset Filter MeasureTheory
open scoped Topology commutatorElement
/-! # Theorem 11.2: gaskets with labels in a group, and when two of them have the same white area -/
namespace Conant
namespace Twins

/-- A drawing with labels in a monoid. -/
structure GPic (M : Type*) where
  v : ℕ → ℕ → M
  h : ℕ → ℕ → M

section Rule
variable {M : Type*} [Monoid M]

/-- The ordered product of the first `n` labels, each new factor on the right. -/
def along (f : ℕ → M) (n : ℕ) : M := ((List.range n).map f).prod

/-- Verticals after the vertical stage.  A new ray has crossed the horizontals of its column. -/
def gstageV (b : ℕ) (s : GPic M) (x q : ℕ) : M :=
  if x % b = 0 then s.v (x / b) q else along (s.h (x / b)) (q + 1)

/-- One level: new verticals from the top, then new horizontals from the left. -/
def gstep (b : ℕ) (s : GPic M) : GPic M where
  v x y := gstageV b s x (y / b)
  h x y := if y % b = 0 then s.h (x / b) (y / b) else along (fun l => gstageV b s l (y / b)) (x + 1)

/-- The page after `n` levels. -/
def glevels (b : ℕ) (s : GPic M) (n : ℕ) : GPic M := (gstep b)^[n] s

/-- The blank page with label `h` on the top edge and `v` on the left edge. -/
def gblank (h v : M) : GPic M := ⟨fun p _ => if p = 0 then v else 1, fun _ q => if q = 0 then h else 1⟩

/-- No line strictly inside the cell ever gets a label other than `1`. -/
def White (b : ℕ) (s : GPic M) (p q : ℕ) : Prop :=
  ∀ n x y, Inside b n p q x y →
    (x % b ^ n ≠ 0 → (glevels b s n).v x y = 1) ∧ (y % b ^ n ≠ 0 → (glevels b s n).h x y = 1)

def GPic.map {N : Type*} [Monoid N] (φ : M →* N) (s : GPic M) : GPic N :=
  ⟨fun p q => φ (s.v p q), fun p q => φ (s.h p q)⟩

theorem map_along {N : Type*} [Monoid N] (φ : M →* N) (f : ℕ → M) (n : ℕ) :
    φ (along f n) = along (fun k => φ (f k)) n := by
  rw [along, along, map_list_prod, List.map_map]; rfl

theorem gstageV_map {N : Type*} [Monoid N] (φ : M →* N) (b : ℕ) (s : GPic M) (x q : ℕ) :
    gstageV b (s.map φ) x q = φ (gstageV b s x q) := by
  unfold gstageV; split_ifs
  · rfl
  · rw [map_along]; rfl

theorem gstep_map {N : Type*} [Monoid N] (φ : M →* N) (b : ℕ) (s : GPic M) :
    gstep b (s.map φ) = (gstep b s).map φ := by
  simp only [gstep, GPic.map, GPic.mk.injEq]
  constructor
  · funext x y; exact gstageV_map φ b s x _
  · funext x y; split_ifs
    · rfl
    · rw [map_along]; congr 1; funext l; exact gstageV_map φ b s l _

theorem glevels_succ (b : ℕ) (s : GPic M) (n : ℕ) : glevels b s (n + 1) = gstep b (glevels b s n) :=
  Function.iterate_succ_apply' _ _ _

theorem glevels_add (b : ℕ) (s : GPic M) (n k : ℕ) :
    glevels b s (n + k) = glevels b (glevels b s n) k := by
  unfold glevels; rw [Nat.add_comm, Function.iterate_add_apply]

theorem glevels_map {N : Type*} [Monoid N] (φ : M →* N) (b : ℕ) (s : GPic M) (n : ℕ) :
    glevels b (s.map φ) n = (glevels b s n).map φ := by
  induction n with
  | zero => rfl
  | succ n ih => rw [glevels_succ, glevels_succ, ih, gstep_map]

/-- The colours of a drawing under a map to an additive group. -/
def GPic.colour {A : Type*} [CommRing A] (φ : M →* Multiplicative A) (s : GPic M) : Pic A :=
  ⟨fun p q => (φ (s.v p q)).toAdd, fun p q => (φ (s.h p q)).toAdd⟩

theorem colour_along {A : Type*} [CommRing A] (φ : M →* Multiplicative A) (f : ℕ → M) (n : ℕ) :
    (φ (along f n)).toAdd = ∑ k ∈ range n, (φ (f k)).toAdd := by
  induction n with
  | zero => simp [along]
  | succ n ih =>
    rw [Finset.sum_range_succ, ← ih]
    simp [along, List.range_succ]

theorem colour_step {A : Type*} [CommRing A] (φ : M →* Multiplicative A) (b : ℕ) (s : GPic M) :
    (gstep b s).colour φ = step b (s.colour φ) := by
  have hV : ∀ x q, (φ (gstageV b s x q)).toAdd = stageV b (s.colour φ) x q := by
    intro x q; unfold gstageV stageV; split_ifs
    · rfl
    · rw [colour_along]; rfl
  ext x y
  · exact hV x _
  · simp only [GPic.colour, gstep, step]
    split_ifs
    · rfl
    · rw [colour_along]; exact Finset.sum_congr rfl fun l _ => hV l _

theorem colour_levels {A : Type*} [CommRing A] (φ : M →* Multiplicative A) (b : ℕ) (s : GPic M) (n : ℕ) :
    (glevels b s n).colour φ = levels b (s.colour φ) n := by
  induction n with
  | zero => rfl
  | succ n ih => rw [glevels_succ, levels_succ, colour_step, ih]
end Rule

/-! ### Words -/

/-- Words in two letters: `false` is `h`, `true` is `v`. -/
abbrev Word := FreeMonoid Bool

/-- The value of a word in a group. -/
def value {G : Type*} [Monoid G] (h v : G) : Word →* G := FreeMonoid.lift fun c => if c then v else h

/-- How often the two letters occur, modulo `4`. -/
def count : Word →* Multiplicative (ZMod 4 × ZMod 4) :=
  FreeMonoid.lift fun c => Multiplicative.ofAdd (if c then (0, 1) else (1, 0))

/-- The gasket of words. -/
def words : GPic Word := gblank (FreeMonoid.of false) (FreeMonoid.of true)

theorem words_map {G : Type*} [Monoid G] (h v : G) : words.map (value h v) = gblank h v := by
  simp only [words, GPic.map, gblank, GPic.mk.injEq]
  constructor <;> funext p q <;> split_ifs <;> simp [value]

theorem glevels_words {G : Type*} [Monoid G] (h v : G) (b m : ℕ) :
    glevels b (gblank h v) m = (glevels b words m).map (value h v) := by rw [← words_map, glevels_map]

/-- One address is a bubble, in every cell of every doodle, for two sets of four colours at once. -/
theorem universal_pair : ∃ ds, Universal 2 (ZMod 4 × ZMod 4) ds := by
  obtain ⟨ds, hd, hu⟩ := exists_universal_all (b := 2) (m := 4) le_rfl (by norm_num)
    (fun ℓ h1 h2 => by
      have : ℓ ∣ 2 ^ 2 := by simpa using h2
      exact h1.dvd_of_dvd_pow this) (by norm_num)
  refine ⟨ds, hd, fun s p q n x y hin => ?_⟩
  have h1 := hu (s.map (RingHom.fst _ _)) p q n x y hin
  have h2 := hu (s.map (RingHom.snd _ _)) p q n x y hin
  rw [levels_map, levels_map] at h1 h2
  exact ⟨fun h => Prod.ext (h1.1 h) (h2.1 h), fun h => Prod.ext (h1.2 h) (h2.2 h)⟩

/-- The two groups agree on words in which both letters occur a multiple of `4` times. -/
def Agree {G G' : Type*} [Monoid G] [Monoid G'] (h v : G) (h' v' : G') : Prop :=
  ∀ w : Word, count w = 1 → (value h v w = 1 ↔ value h' v' w = 1)

/-- Inside a cell where both counts stay divisible by `4` the two gaskets have the same white cells. -/
theorem white_iff {G G' : Type*} [Monoid G] [Monoid G'] {h v : G} {h' v' : G'} (ha : Agree h v h' v')
    {n p q : ℕ} (hB : Bubble 2 (levels 2 (words.colour count) n) p q) {k x y : ℕ} (hin : Inside 2 k p q x y) :
    White 2 (glevels 2 (gblank h v) (n + k)) x y ↔ White 2 (glevels 2 (gblank h' v') (n + k)) x y := by
  have hB' := hB.inside le_rfl hin
  rw [← levels_add] at hB'
  have key : ∀ j x' y', Inside 2 j x y x' y' →
      (x' % 2 ^ j ≠ 0 → count ((glevels 2 words (n + k + j)).v x' y') = 1) ∧
      (y' % 2 ^ j ≠ 0 → count ((glevels 2 words (n + k + j)).h x' y') = 1) := by
    intro j x' y' hj
    obtain ⟨a, b⟩ := hB' j x' y' hj
    rw [← levels_add, ← colour_levels] at a b
    exact ⟨fun h => a h, fun h => b h⟩
  constructor
  · intro hW j x' y' hj
    obtain ⟨a, b⟩ := hW j x' y' hj
    obtain ⟨c, d⟩ := key j x' y' hj
    rw [← glevels_add, glevels_words] at a b
    rw [← glevels_add, glevels_words]
    exact ⟨fun h => (ha _ (c h)).1 (a h), fun h => (ha _ (d h)).1 (b h)⟩
  · intro hW j x' y' hj
    obtain ⟨a, b⟩ := hW j x' y' hj
    obtain ⟨c, d⟩ := key j x' y' hj
    rw [← glevels_add, glevels_words] at a b
    rw [← glevels_add, glevels_words]
    exact ⟨fun h => (ha _ (c h)).2 (a h), fun h => (ha _ (d h)).2 (b h)⟩

/-! ### Areas -/

/-- The cell `(x, y)` of level `t` as a square in the page `[0,1) × [0,1)`. -/
noncomputable def square (t x y : ℕ) : Set (ℝ × ℝ) := Set.Ico (x / 2 ^ t : ℝ) ((x + 1) / 2 ^ t) ×ˢ Set.Ico (y / 2 ^ t : ℝ) ((y + 1) / 2 ^ t)

/-- All points that lie in a white block of the gasket with frame `(h, v)`. -/
def white {G : Type*} [Monoid G] (h v : G) : Set (ℝ × ℝ) :=
  {z | ∃ t x y : ℕ, x < 2 ^ t ∧ y < 2 ^ t ∧ White 2 (glevels 2 (gblank h v) t) x y ∧ z ∈ square t x y}

theorem side {t x : ℕ} {a : ℝ} : a ∈ Set.Ico (x / 2 ^ t : ℝ) ((x + 1) / 2 ^ t) ↔ 0 ≤ a ∧ ⌊a * 2 ^ t⌋₊ = x := by
  have p : (0 : ℝ) < 2 ^ t := by positivity
  rw [Set.mem_Ico, div_le_iff₀ p, lt_div_iff₀ p]
  constructor
  · rintro ⟨h, g⟩
    have q : 0 ≤ a * 2 ^ t := (Nat.cast_nonneg x).trans h
    exact ⟨nonneg_of_mul_nonneg_left q p, (Nat.floor_eq_iff q).mpr ⟨h, g⟩⟩
  · rintro ⟨h, g⟩
    exact (Nat.floor_eq_iff (by positivity)).mp g

theorem mem_square {t x y : ℕ} {z : ℝ × ℝ} : z ∈ square t x y ↔
    (0 ≤ z.1 ∧ ⌊z.1 * 2 ^ t⌋₊ = x) ∧ (0 ≤ z.2 ∧ ⌊z.2 * 2 ^ t⌋₊ = y) := by
  rw [square, Set.mem_prod, side, side]

theorem coarse (a : ℝ) (t s : ℕ) : ⌊a * 2 ^ (t + s)⌋₊ / 2 ^ s = ⌊a * 2 ^ t⌋₊ := by
  have e : a * 2 ^ t = a * 2 ^ (t + s) / ((2 ^ s : ℕ) : ℝ) := by rw [pow_add]; push_cast; field_simp
  rw [e, Nat.floor_div_natCast]

theorem area_square (t x y : ℕ) : volume (square t x y) = ENNReal.ofReal (1 / 4 ^ t) := by
  have e (z : ℕ) : ((z : ℝ) + 1) / 2 ^ t - z / 2 ^ t = 1 / 2 ^ t := by rw [← sub_div]; ring
  rw [square, Measure.volume_eq_prod, Measure.prod_prod, Real.volume_Ico, Real.volume_Ico, e, e,
    ← ENNReal.ofReal_mul (by positivity)]
  congr 1
  rw [div_mul_div_comm, one_mul, ← mul_pow]
  norm_num

theorem white_page {G : Type*} [Monoid G] {h v : G} {z : ℝ × ℝ} (hz : z ∈ white h v) :
    0 ≤ z.1 ∧ z.1 < 1 ∧ 0 ≤ z.2 ∧ z.2 < 1 := by
  obtain ⟨t, x, y, hx, hy, -, ⟨a1, a2⟩, a3, a4⟩ := hz
  have p : (0 : ℝ) < 2 ^ t := by positivity
  have hx' : (x : ℝ) + 1 ≤ 2 ^ t := by exact_mod_cast hx
  have hy' : (y : ℝ) + 1 ≤ 2 ^ t := by exact_mod_cast hy
  exact ⟨(by positivity : (0 : ℝ) ≤ x / 2 ^ t).trans a1, a2.trans_le ((div_le_one p).2 hx'),
    (by positivity : (0 : ℝ) ≤ y / 2 ^ t).trans a3, a4.trans_le ((div_le_one p).2 hy')⟩

theorem White.inside {M : Type*} [Monoid M] {b n p q x y : ℕ} {s : GPic M} (h : White b s p q)
    (hin : Inside b n p q x y) : White b (glevels b s n) x y := by
  intro k x' y' hk
  rw [← glevels_add]
  obtain ⟨a, c⟩ := h (n + k) x' y' (hin.trans hk)
  have hd : b ^ k ∣ b ^ (n + k) := pow_dvd_pow b (Nat.le_add_left _ _)
  exact ⟨fun h0 => a fun h1 => h0 (Nat.mod_eq_zero_of_dvd (hd.trans (Nat.dvd_of_mod_eq_zero h1))),
    fun h0 => c fun h1 => h0 (Nat.mod_eq_zero_of_dvd (hd.trans (Nat.dvd_of_mod_eq_zero h1)))⟩

/-- A point in a good cell is white for both gaskets or for none. -/
theorem good_point {G G' : Type*} [Monoid G] [Monoid G'] {h v : G} {h' v' : G'} (ha : Agree h v h' v')
    {n p q : ℕ} (hB : Bubble 2 (levels 2 (words.colour count) n) p q)
    {z : ℝ × ℝ} (hz : z ∈ square n p q) (hw : z ∈ white h v) : z ∈ white h' v' := by
  obtain ⟨t, x, y, hx, hy, hW, hxy⟩ := hw
  obtain ⟨⟨a1, a2⟩, a3, a4⟩ := mem_square.1 hxy
  obtain ⟨⟨-, b2⟩, -, b4⟩ := mem_square.1 hz
  -- pass to the finer of the two levels
  let X := ⌊z.1 * 2 ^ (n + t)⌋₊
  let Y := ⌊z.2 * 2 ^ (n + t)⌋₊
  have i1 : Inside 2 t p q X Y := ⟨(coarse _ _ _).trans b2, (coarse _ _ _).trans b4⟩
  have i2 : Inside 2 n x y X Y := by
    have e : ∀ a : ℝ, a * 2 ^ (n + t) = a * 2 ^ (t + n) := fun a => by rw [Nat.add_comm]
    exact ⟨by change ⌊z.1 * 2 ^ (n + t)⌋₊ / _ = _; rw [e]; exact (coarse _ _ _).trans a2,
      by change ⌊z.2 * 2 ^ (n + t)⌋₊ / _ = _; rw [e]; exact (coarse _ _ _).trans a4⟩
  have w := hW.inside i2
  rw [← glevels_add, Nat.add_comm] at w
  refine ⟨n + t, X, Y, ?_, ?_, (white_iff ha hB i1).1 w, mem_square.2 ⟨⟨a1, rfl⟩, a3, rfl⟩⟩
  · rw [Nat.add_comm, pow_add]; exact (Nat.div_lt_iff_lt_mul (by positivity)).1 (by rw [i2.1]; exact hx)
  · rw [Nat.add_comm, pow_add]; exact (Nat.div_lt_iff_lt_mul (by positivity)).1 (by rw [i2.2]; exact hy)

/-- **Theorem 11.2, first part.**  If the two groups agree on the words in which both letters occur a multiple
of `4` times, the white blocks of the two gaskets contain the same points up to a set of area `0`. -/
theorem twins {G G' : Type*} [Monoid G] [Monoid G'] {h v : G} {h' v' : G'} (ha : Agree h v h' v') :
    volume (symmDiff (white h v) (white h' v')) = 0 := by
  have ha' : Agree h' v' h v := fun w hw => (ha w hw).symm
  let s := words.colour count
  obtain ⟨ds, hu⟩ := universal_pair
  have h0 : Digits 2 [(0, 0)] := by simp [Digits]
  have hu' : Reaches 2 (Bubble 2 : Pic (ZMod 4 × ZMod 4) → ℕ → ℕ → Prop) (ds ++ [(0, 0)]) := by
    refine ⟨hu.1.append h0, fun s p q => ?_⟩
    rw [List.length_append, levels_add, goX_append, goY_append]
    exact (hu.2 s p q).inside le_rfl (inside_go _ h0 _ _)
  have lim := bad_tendsto le_rfl (inherited_bubble le_rfl) hu' (by simp) s 0 0
  have bound : ∀ n, volume (symmDiff (white h v) (white h' v'))
      ≤ ENNReal.ofReal (((bad 2 (Bubble 2) s 0 0 n).card : ℝ) / (((2 : ℕ) : ℝ) ^ n) ^ 2) := by
    intro n
    have sub : symmDiff (white h v) (white h' v') ⊆ ⋃ g ∈ bad 2 (Bubble 2) s 0 0 n, square n g.1 g.2 := by
      intro z hz
      have hpage : 0 ≤ z.1 ∧ z.1 < 1 ∧ 0 ≤ z.2 ∧ z.2 < 1 := by
        rcases hz with ⟨a, -⟩ | ⟨a, -⟩
        · exact white_page a
        · exact white_page a
      have p : (0 : ℝ) < 2 ^ n := by positivity
      have hlt : ∀ a : ℝ, 0 ≤ a → a < 1 → ⌊a * 2 ^ n⌋₊ < 2 ^ n := by
        intro a a0 a1
        rw [Nat.floor_lt (by positivity)]; push_cast; nlinarith
      have hsq : z ∈ square n ⌊z.1 * 2 ^ n⌋₊ ⌊z.2 * 2 ^ n⌋₊ := mem_square.2 ⟨⟨hpage.1, rfl⟩, hpage.2.2.1, rfl⟩
      simp only [Set.mem_iUnion]
      refine ⟨(⌊z.1 * 2 ^ n⌋₊, ⌊z.2 * 2 ^ n⌋₊), ?_, hsq⟩
      unfold bad
      classical
      rw [Finset.mem_filter]
      refine ⟨Finset.mem_product.2 ⟨Finset.mem_range.2 (hlt _ hpage.1 hpage.2.1),
        Finset.mem_range.2 (hlt _ hpage.2.2.1 hpage.2.2.2)⟩, fun hB => ?_⟩
      rw [Nat.mul_zero, Nat.zero_add, Nat.zero_add] at hB
      rcases hz with ⟨a, b⟩ | ⟨a, b⟩
      · exact b (good_point ha hB hsq a)
      · exact b (good_point ha' hB hsq a)
    refine (measure_mono sub).trans ((measure_biUnion_finset_le _ _).trans ?_)
    rw [Finset.sum_congr rfl fun g _ => area_square n g.1 g.2, Finset.sum_const, nsmul_eq_mul,
      ← ENNReal.ofReal_natCast, ← ENNReal.ofReal_mul (by positivity)]
    refine ENNReal.ofReal_le_ofReal (le_of_eq ?_)
    rw [mul_one_div, ← pow_mul, Nat.mul_comm, pow_mul]; norm_num
  have t := ENNReal.tendsto_ofReal lim
  rw [ENNReal.ofReal_zero] at t
  exact le_antisymm (ge_of_tendsto' t bound) bot_le

/-! ### Central commutators of order two -/

/-- Number of exchanges that sort a word, and the numbers of letters `h` and `v`. -/
def sort (w : Word) : ℕ × ℕ × ℕ :=
  (FreeMonoid.toList w).foldl (fun t c => if c then (t.1, t.2.1 + 1, t.2.2) else (t.1 + 1, t.2.1, t.2.2 + t.2.1)) (0, 0, 0)

theorem sort_snoc (w : Word) (c : Bool) : sort (w * FreeMonoid.of c) =
    if c then ((sort w).1, (sort w).2.1 + 1, (sort w).2.2)
    else ((sort w).1 + 1, (sort w).2.1, (sort w).2.2 + (sort w).2.1) := by
  simp [sort, List.foldl_append]

/-- Induction on words from the right. -/
theorem word_induction {P : Word → Prop} (h1 : P 1) (h2 : ∀ w c, P w → P (w * FreeMonoid.of c)) (w : Word) : P w := by
  have : ∀ l : List Bool, P (FreeMonoid.ofList l) := by
    intro l
    induction l using List.reverseRecOn with
    | nil => exact h1
    | append_singleton l c ih => exact h2 _ c ih
  exact this (FreeMonoid.toList w)

theorem count_sort (w : Word) : count w = Multiplicative.ofAdd (((sort w).1 : ZMod 4), ((sort w).2.1 : ZMod 4)) := by
  induction w using word_induction with
  | h1 => simp [sort]; rfl
  | h2 w c ih =>
    rw [map_mul, ih, sort_snoc]
    cases c <;> simp [count, ← ofAdd_add]

theorem value_sort {G : Type*} [Group G] (h v : G) (hc : ⁅h, v⁆ ∈ Subgroup.center G) (h2 : ⁅h, v⁆ ^ 2 = 1) (w : Word) :
    value h v w = h ^ (sort w).1 * v ^ (sort w).2.1 * ⁅h, v⁆ ^ (sort w).2.2 := by
  set c := ⁅h, v⁆ with hcd
  have comm : ∀ g, c * g = g * c := fun g => ((Subgroup.mem_center_iff.1 hc) g).symm
  have cinv : c⁻¹ = c := inv_eq_of_mul_eq_one_left (by rw [← pow_two]; exact h2)
  have swap : v * h = h * v * c := by
    have : c * (v * h) = h * v := by rw [hcd, commutatorElement_def]; group
    rw [← comm, ← this, ← mul_assoc, ← pow_two, h2, one_mul]
  have swaps : ∀ y : ℕ, v ^ y * h = h * v ^ y * c ^ y := by
    intro y
    induction y with
    | zero => simp
    | succ y ih =>
      have cy : c ^ y * v = v * c ^ y := (Commute.pow_left (comm v) y).eq
      rw [pow_succ, mul_assoc, swap, ← mul_assoc, ← mul_assoc, ih, pow_succ]
      simp only [mul_assoc]; rw [← mul_assoc (c ^ y) v, cy]; simp only [mul_assoc]
  induction w using word_induction with
  | h1 => simp [sort]
  | h2 w l ih =>
    have cy : ∀ (g : G) (i : ℕ), c ^ i * g = g * c ^ i := fun g i => (Commute.pow_left (comm g) i).eq
    rw [map_mul, ih, sort_snoc]
    cases l
    · simp only [Bool.false_eq_true, ↓reduceIte, value, FreeMonoid.lift_eval_of]
      rw [mul_assoc, cy, ← mul_assoc, mul_assoc (h ^ _), swaps, pow_succ, pow_add, cy (c ^ _)]
      simp only [mul_assoc]
    · simp only [↓reduceIte, value, FreeMonoid.lift_eval_of]
      rw [mul_assoc, cy, pow_succ]; simp only [mul_assoc]

/-- The condition of the second part of Theorem 11.2. -/
structure Nice {G : Type*} [Group G] (h v : G) : Prop where
  h4 : h ^ 4 = 1
  v4 : v ^ 4 = 1
  central : ⁅h, v⁆ ∈ Subgroup.center G
  order : orderOf ⁅h, v⁆ = 2

theorem Nice.value_iff {G : Type*} [Group G] {h v : G} (n : Nice h v) (w : Word) (hw : count w = 1) :
    value h v w = 1 ↔ 2 ∣ (sort w).2.2 := by
  rw [count_sort] at hw
  have hw' : (((sort w).1 : ZMod 4), ((sort w).2.1 : ZMod 4)) = (0, 0) := hw
  obtain ⟨a, b⟩ := Prod.mk.inj hw'
  obtain ⟨i, hi⟩ := (ZMod.natCast_eq_zero_iff _ _).1 a
  obtain ⟨j, hj⟩ := (ZMod.natCast_eq_zero_iff _ _).1 b
  rw [value_sort h v n.central (by rw [← n.order, pow_orderOf_eq_one]), hi, hj, pow_mul, pow_mul, n.h4, n.v4,
    one_pow, one_pow, one_mul, one_mul, ← n.order, orderOf_dvd_iff_pow_eq_one]

/-- **Theorem 11.2, second part.**  All groups with `h⁴ = v⁴ = 1` and a central commutator of order `2` have
gaskets with the same white points, up to area `0`. -/
theorem twins_central {G G' : Type*} [Group G] [Group G'] {h v : G} {h' v' : G'} (n : Nice h v) (n' : Nice h' v') :
    volume (symmDiff (white h v) (white h' v')) = 0 :=
  twins fun w hw => (n.value_iff w hw).trans (n'.value_iff w hw).symm

/-- The quaternion group with frame `(i, j)`. -/
theorem nice_quaternion : Nice (QuaternionGroup.a 1 : QuaternionGroup 2) (QuaternionGroup.xa 0) where
  h4 := by decide
  v4 := by decide
  central := by rw [Subgroup.mem_center_iff]; decide
  order := orderOf_eq_prime (by decide) (by decide)

/-- The dihedral group of order `8` with frame `(s, r)`. -/
theorem nice_dihedral : Nice (DihedralGroup.sr 0 : DihedralGroup 4) (DihedralGroup.r 1) where
  h4 := by decide
  v4 := by decide
  central := by rw [Subgroup.mem_center_iff]; decide
  order := orderOf_eq_prime (by decide) (by decide)

/-- The same with frame `(r, s)`. -/
theorem nice_dihedral' : Nice (DihedralGroup.r 1 : DihedralGroup 4) (DihedralGroup.sr 0) where
  h4 := by decide
  v4 := by decide
  central := by rw [Subgroup.mem_center_iff]; decide
  order := orderOf_eq_prime (by decide) (by decide)

/-- The quaternion and the dihedral gasket agree up to area `0`. -/
theorem quaternion_dihedral :
    volume (symmDiff (white (QuaternionGroup.a 1 : QuaternionGroup 2) (QuaternionGroup.xa 0))
      (white (DihedralGroup.sr 0 : DihedralGroup 4) (DihedralGroup.r 1))) = 0 :=
  twins_central nice_quaternion nice_dihedral
end Twins
end Conant
#print axioms Conant.Twins.twins
#print axioms Conant.Twins.quaternion_dihedral
