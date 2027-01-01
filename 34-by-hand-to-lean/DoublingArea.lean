import Doubling
open Finset Filter
open scoped Topology
namespace Conant
namespace Doubling
variable {A : Type*} [CommRing A] {b k : ℕ}

theorem mem_crossed (s : Pic A) (n : ℕ) (z : ℕ × ℕ) : z ∈ crossedCells b s 0 0 n ↔
    (z.1 < b ^ n ∧ z.2 < b ^ n) ∧ ¬ Bubble b (levels b s n) z.1 z.2 := by
  simp [crossedCells, bad, Finset.mem_filter, Finset.mem_product]

/-- Each crossed cell has at most `b²` crossed children, and other cells have none. -/
theorem crossed_succ (hb : 2 ≤ b) (s : Pic A) (n : ℕ) :
    (crossedCells b s 0 0 (n + 1)).card ≤ (crossedCells b s 0 0 n).card * b ^ 2 := by
  have hb0 : 0 < b := by omega
  have h : (crossedCells b s 0 0 (n + 1)).card ≤
      (crossedCells b s 0 0 n ×ˢ (range b ×ˢ range b)).card := by
    refine Finset.card_le_card_of_injOn (fun z => ((z.1 / b, z.2 / b), (z.1 % b, z.2 % b))) ?_ ?_
    · intro z hz
      have hz := (mem_crossed s _ z).1 hz
      refine Finset.mem_coe.2 (Finset.mem_product.2 ⟨(mem_crossed s _ _).2 ⟨⟨?_, ?_⟩, fun hB => hz.2 ?_⟩, ?_⟩)
      · exact Nat.div_lt_of_lt_mul (by rw [← pow_succ']; exact hz.1.1)
      · exact Nat.div_lt_of_lt_mul (by rw [← pow_succ']; exact hz.1.2)
      · have := inherited_bubble hb _ _ _ _ _ (Nat.mod_lt z.1 hb0) (Nat.mod_lt z.2 hb0) hB
        rwa [← levels_succ, digits_eq, digits_eq] at this
      · simp [Nat.mod_lt _ hb0]
    · intro z _ w _ e
      simp only [Prod.mk.injEq] at e
      obtain ⟨⟨e1, e2⟩, e3, e4⟩ := e
      exact Prod.ext (by rw [← digits_eq b z.1, e1, e3, digits_eq]) (by rw [← digits_eq b z.2, e2, e4, digits_eq])
  rw [Finset.card_product, Finset.card_product, Finset.card_range] at h
  rw [pow_two]; exact h

theorem share_mono (hb : 2 ≤ b) (s : Pic A) : Monotone (whiteShare b s 0 0) := by
  refine monotone_nat_of_le_succ fun n => ?_
  have hp : (0 : ℝ) < b := by exact_mod_cast (by omega : 0 < b)
  unfold whiteShare
  have h : ((crossedCells b s 0 0 (n + 1)).card : ℝ) ≤ (crossedCells b s 0 0 n).card * (b : ℝ) ^ 2 := by
    exact_mod_cast crossed_succ hb s n
  have : ((crossedCells b s 0 0 (n + 1)).card : ℝ) / ((b : ℝ) ^ (n + 1)) ^ 2 ≤
      (crossedCells b s 0 0 n).card / ((b : ℝ) ^ n) ^ 2 := by
    rw [div_le_div_iff₀ (by positivity) (by positivity)]
    calc _ ≤ ((crossedCells b s 0 0 n).card * (b : ℝ) ^ 2) * ((b : ℝ) ^ n) ^ 2 := by gcongr
      _ = _ := by ring
  linarith

/-- The area covered by bubbles has a limit, on every page. -/
theorem share_limit (hb : 2 ≤ b) (s : Pic A) : ∃ l, Tendsto (whiteShare b s 0 0) atTop (𝓝 l) := by
  refine ⟨_, tendsto_atTop_ciSup (share_mono hb s) ⟨1, ?_⟩⟩
  rintro _ ⟨n, rfl⟩
  unfold whiteShare
  have : 0 ≤ ((crossedCells b s 0 0 n).card : ℝ) / ((b : ℝ) ^ n) ^ 2 := by positivity
  linarith

/-- The gap between the two shares is at least the area of the cell from `exists_strict`. -/
theorem share_gap (hb : b % 4 = 2) (hk : 2 ≤ k) : ∃ ε : ℝ, 0 < ε ∧ ∃ N, ∀ n ≥ N,
    whiteShare b (blank (ZMod (2 ^ (k + 1)))) 0 0 n + ε ≤ whiteShare b (blank (ZMod (2 ^ k))) 0 0 n := by
  classical
  obtain ⟨N, x, y, hx, hy, hB, hN⟩ := exists_strict hb hk
  have hb0 : 0 < b := by omega
  have hp : (0 : ℝ) < b := by exact_mod_cast hb0
  refine ⟨1 / ((b : ℝ) ^ N) ^ 2, by positivity, N, fun n hn => ?_⟩
  obtain ⟨m, rfl⟩ := Nat.exists_eq_add_of_le hn
  set C := crossedCells b (blank (ZMod (2 ^ k))) 0 0 (N + m)
  set C' := crossedCells b (blank (ZMod (2 ^ (k + 1)))) 0 0 (N + m)
  let g : ℕ × ℕ → ℕ × ℕ := fun z => (b ^ m * x + z.1, b ^ m * y + z.2)
  set D := (range (b ^ m) ×ˢ range (b ^ m)).image g
  have sub : C ⊆ C' := by
    intro z hz
    have hz := (mem_crossed _ _ z).1 hz
    refine (mem_crossed _ _ z).2 ⟨hz.1, fun h => hz.2 ?_⟩
    have := h.map (half k)
    rwa [← levels_map, blank_map] at this
  have inD : ∀ z ∈ D, Inside b m x y z.1 z.2 ∧ z.1 < b ^ (N + m) ∧ z.2 < b ^ (N + m) := by
    intro z hz
    obtain ⟨w, hw, rfl⟩ := Finset.mem_image.1 hz
    simp only [Finset.mem_product, Finset.mem_range] at hw
    have hI := inside_block (b := b) (p := x) (q := y) hw.1 hw.2
    refine ⟨hI, ?_, ?_⟩
    · rw [pow_add]; exact (Nat.div_lt_iff_lt_mul (pow_pos hb0 _)).1 (by rw [hI.1]; exact hx)
    · rw [pow_add]; exact (Nat.div_lt_iff_lt_mul (pow_pos hb0 _)).1 (by rw [hI.2]; exact hy)
  have disj : Disjoint C D := by
    rw [Finset.disjoint_left]
    intro z hz hD
    have hz := (mem_crossed _ _ z).1 hz
    have := hB.inside (by omega) (inD z hD).1
    rw [← levels_add] at this
    exact hz.2 this
  have subD : D ⊆ C' := by
    intro z hD
    obtain ⟨hI, h1, h2⟩ := inD z hD
    refine (mem_crossed _ _ z).2 ⟨⟨h1, h2⟩, ?_⟩
    have := hN m _ _ hI
    rwa [← levels_add] at this
  have cardD : D.card = b ^ m * b ^ m := by
    rw [Finset.card_image_of_injective, Finset.card_product, Finset.card_range]
    intro z w e
    simp only [g, Prod.mk.injEq] at e
    exact Prod.ext (by omega) (by omega)
  have key : C.card + b ^ m * b ^ m ≤ C'.card := by
    rw [← cardD, ← Finset.card_union_of_disjoint disj]
    exact Finset.card_le_card (Finset.union_subset sub subD)
  have key' : (C.card : ℝ) + (b : ℝ) ^ m * (b : ℝ) ^ m ≤ C'.card := by exact_mod_cast key
  have e : 1 / ((b : ℝ) ^ N) ^ 2 = ((b : ℝ) ^ m * (b : ℝ) ^ m) / ((b : ℝ) ^ (N + m)) ^ 2 := by
    rw [pow_add]; field_simp
  unfold whiteShare
  rw [e]
  have := div_le_div_of_nonneg_right key' (by positivity : (0 : ℝ) ≤ ((b : ℝ) ^ (N + m)) ^ 2)
  rw [add_div] at this
  linarith

/-- **Corollary 8.6, areas.**  Bubbles for `2 ^ (k+1)` colours cover strictly less of the page than
those for `2 ^ k` colours, `k ≥ 2`. -/
theorem area_strict (hb : b % 4 = 2) (hk : 2 ≤ k) : ∃ l l' : ℝ,
    Tendsto (whiteShare b (blank (ZMod (2 ^ k))) 0 0) atTop (𝓝 l) ∧
    Tendsto (whiteShare b (blank (ZMod (2 ^ (k + 1)))) 0 0) atTop (𝓝 l') ∧ l' < l := by
  obtain ⟨l, hl⟩ := share_limit (b := b) (by omega) (blank (ZMod (2 ^ k)))
  obtain ⟨l', hl'⟩ := share_limit (b := b) (by omega) (blank (ZMod (2 ^ (k + 1))))
  obtain ⟨ε, h0, N, h⟩ := share_gap hb hk
  have := le_of_tendsto_of_tendsto (hl'.add_const ε) hl (eventually_atTop.2 ⟨N, h⟩)
  exact ⟨l, l', hl, hl', by linarith⟩
end Doubling
end Conant
#print axioms Conant.Doubling.area_strict
