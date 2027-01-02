import OddGasket

/-!
# Proposition 8.9 in plain words: counting cells

For `b = 2 mod 4`, any doodle, any number of colours `2^r` and any cell, the share of the cells
`n` levels inside with `X²Y²P = c` converges for every residue `c`, and the limit is the same for
`c` and for every odd multiple of `c`.
-/

open Finset Conant OddGasket OddWalk Filter
open scoped Topology

namespace OddGasket

theorem sum_block (f : ℕ → ℝ) (b m : ℕ) :
    ∑ i ∈ range (b * m), f i = ∑ e ∈ range b, ∑ i ∈ range m, f (m * e + i) := by
  induction b with
  | zero => simp
  | succ b ih =>
    rw [Nat.succ_mul, Finset.sum_range_add, ih, Finset.sum_range_succ]
    congr 1
    exact Finset.sum_congr rfl fun i _ => by rw [mul_comm]

/-- The average over the walk is the plain average over all cells `n` levels inside. -/
theorem cellMean_eq {A : Type} [CommRing A] {b : ℕ} (h : A → ℝ) (n : ℕ) :
    ∀ (pic : Pic A) (x y : ℕ), cellMean b h n pic x y =
      (∑ i ∈ range (b ^ n), ∑ j ∈ range (b ^ n),
        h ((st (levels b pic n) (b ^ n * x + i) (b ^ n * y + j)).p 2 2)) / ((b : ℝ) ^ n * (b : ℝ) ^ n) := by
  induction n with
  | zero => intro pic x y; simp [cellMean]
  | succ n ih =>
    intro pic x y
    let H : ℕ → ℕ → ℝ := fun i j => h ((st (levels b pic (n + 1)) i j).p 2 2)
    have e1 : ∀ e f : ℕ, cellMean b h n (step b pic) (b * x + e) (b * y + f)
        = (∑ i ∈ range (b ^ n), ∑ j ∈ range (b ^ n), H (b ^ n * (b * x + e) + i) (b ^ n * (b * y + f) + j))
          / ((b : ℝ) ^ n * (b : ℝ) ^ n) := fun e f => ih _ _ _
    have e2 : ∑ i ∈ range (b ^ (n + 1)), ∑ j ∈ range (b ^ (n + 1)), H (b ^ (n + 1) * x + i) (b ^ (n + 1) * y + j)
        = ∑ e ∈ range b, ∑ f ∈ range b, ∑ i ∈ range (b ^ n), ∑ j ∈ range (b ^ n),
            H (b ^ n * (b * x + e) + i) (b ^ n * (b * y + f) + j) := by
      rw [show range (b ^ (n + 1)) = range (b * b ^ n) by rw [pow_succ']]
      rw [sum_block]
      refine Finset.sum_congr rfl fun e _ => ?_
      refine (Finset.sum_congr rfl fun i _ => sum_block _ b (b ^ n)).trans ?_
      rw [Finset.sum_comm]
      refine Finset.sum_congr rfl fun f _ => Finset.sum_congr rfl fun i _ => Finset.sum_congr rfl fun j _ => ?_
      congr 1 <;> ring
    show (∑ i : OddWalk.Digits b, cellMean b h n (step b pic) (b * x + i.1.val) (b * y + i.2.val)) / _ = _
    simp only [e1]
    rw [Fintype.sum_prod_type]
    simp only [← Finset.sum_div]
    rw [Fin.sum_univ_eq_sum_range (fun e => ∑ f : Fin b, ∑ i ∈ range (b ^ n), ∑ j ∈ range (b ^ n),
      H (b ^ n * (b * x + e) + i) (b ^ n * (b * y + f.val) + j)) b]
    have e3 : ∀ e : ℕ, (∑ f : Fin b, ∑ i ∈ range (b ^ n), ∑ j ∈ range (b ^ n),
        H (b ^ n * (b * x + e) + i) (b ^ n * (b * y + f.val) + j)) = ∑ f ∈ range b, ∑ i ∈ range (b ^ n), ∑ j ∈ range (b ^ n),
        H (b ^ n * (b * x + e) + i) (b ^ n * (b * y + f) + j) := fun e =>
      Fin.sum_univ_eq_sum_range (fun f => ∑ i ∈ range (b ^ n), ∑ j ∈ range (b ^ n),
        H (b ^ n * (b * x + e) + i) (b ^ n * (b * y + f) + j)) b
    simp only [e3]
    show _ = (∑ i ∈ range (b ^ (n + 1)), ∑ j ∈ range (b ^ (n + 1)), H (b ^ (n + 1) * x + i) (b ^ (n + 1) * y + j)) / _
    rw [e2, div_div, Fintype.card_prod, Fintype.card_fin]
    congr 1
    push_cast; ring

/-- The cells `n` levels inside `(x, y)` with `X²Y²P = c`. -/
def cellsWith {r : ℕ} (b : ℕ) (pic : Pic (ZMod (2 ^ r))) (x y n : ℕ) (c : ZMod (2 ^ r)) : Finset (ℕ × ℕ) :=
  (range (b ^ n) ×ˢ range (b ^ n)).filter fun w =>
    (st (levels b pic n) (b ^ n * x + w.1) (b ^ n * y + w.2)).p 2 2 = c

/-- **Proposition 8.9.** All odd multiples of a residue are equally likely in the limit. -/
theorem oddResidues {b : ℕ} (hb : b % 4 = 2) (r : ℕ) (pic : Pic (ZMod (2 ^ r))) (x y : ℕ) :
    ∃ μ : ZMod (2 ^ r) → ℝ,
      (∀ c, Tendsto (fun n => ((cellsWith b pic x y n c).card : ℝ) / ((b : ℝ) ^ n * (b : ℝ) ^ n)) atTop (𝓝 (μ c)))
      ∧ ∀ k : ℕ, Odd k → ∀ c, μ (k * c) = μ c := by
  classical
  have : NeZero (2 ^ r) := ⟨by positivity⟩
  let φ : ZMod (2 ^ (r + 3)) →+* ZMod (2 ^ r) := ZMod.castHom (pow_dvd_pow 2 (by omega)) _
  let pic' : Pic (ZMod (2 ^ (r + 3))) := ⟨fun p q => ((pic.v p q).val : ℕ), fun p q => ((pic.h p q).val : ℕ)⟩
  have hp : pic'.map φ = pic := by
    ext p q
    · show φ ((pic.v p q).val : ℕ) = _; rw [map_natCast, ZMod.natCast_zmod_val]
    · show φ ((pic.h p q).val : ℕ) = _; rw [map_natCast, ZMod.natCast_zmod_val]
  let g : ZMod (2 ^ r) → ZMod (2 ^ (r + 3)) → ℝ := fun c z => if φ z = c then 1 else 0
  have hg : ∀ c z, 0 ≤ g c z ∧ g c z ≤ 1 := fun c z => by
    simp only [g]; split_ifs <;> norm_num
  choose μ hμ using fun c => meanLimit hb (show 3 ≤ r + 3 by omega) pic' x y (g c) (hg c)
  have count : ∀ c n, cellMean b (g c) n pic' x y = ((cellsWith b pic x y n c).card : ℝ) / ((b : ℝ) ^ n * (b : ℝ) ^ n) := by
    intro c n
    rw [cellMean_eq, cellsWith, Finset.card_filter, Nat.cast_sum, Finset.sum_product]
    congr 1
    refine Finset.sum_congr rfl fun i _ => Finset.sum_congr rfl fun j _ => ?_
    rw [← hp, levels_map, st_map]
    show (if φ ((st (levels b pic' n) (b ^ n * x + i) (b ^ n * y + j)).p 2 2) = c then (1 : ℝ) else 0) = _
    by_cases h : φ ((st (levels b pic' n) (b ^ n * x + i) (b ^ n * y + j)).p 2 2) = c
    · rw [ite_eq_left h, ite_eq_left (show ((st (levels b pic' n) (b ^ n * x + i) (b ^ n * y + j)).map φ).p 2 2 = c from h), Nat.cast_one]
    · rw [ite_eq_right h, ite_eq_right (show ¬((st (levels b pic' n) (b ^ n * x + i) (b ^ n * y + j)).map φ).p 2 2 = c from h), Nat.cast_zero]
  have lim : ∀ c, Tendsto (fun n => ((cellsWith b pic x y n c).card : ℝ) / ((b : ℝ) ^ n * (b : ℝ) ^ n)) atTop (𝓝 (μ c)) := by
    intro c
    have := hμ c 1 odd_one
    simp only [one_smul] at this
    exact this.congr (count c)
  refine ⟨μ, lim, fun k hk c => ?_⟩
  have hu : IsUnit ((k : ℕ) : ZMod (2 ^ r)) := by
    rw [ZMod.isUnit_iff_coprime]; exact (Nat.coprime_two_right.2 hk).pow_right r
  have h1 := hμ (k * c) k hk
  have same : ∀ z, g (k * c) (k • z) = g c z := fun z => by
    simp only [g, nsmul_eq_mul, map_mul, map_natCast, hu.mul_right_inj]
  simp only [same] at h1
  exact tendsto_nhds_unique (h1.congr (count c)) (lim c)

end OddGasket

