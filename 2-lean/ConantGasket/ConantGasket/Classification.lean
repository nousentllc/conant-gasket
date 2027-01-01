import ConantGasket.TwoAdic

/-!
# The classification (Theorem 6.1)

Start from a blank page, cut every gap into `b ≥ 2` parts and use `m ≥ 1` colours.
1. If a prime of `m` does not divide `b`, there are no bubbles.
2. If every prime of `m` divides `b`, bubbles fill the page, unless `8 ∣ m` and `b ≡ 2 (mod 4)`;
   this holds from any doodle.
3. In the remaining case bubbles never cover more than the share `1 - b⁻⁸`.
-/

open Finset UniqueFactorizationMonoid

namespace Conant

theorem universal_mul {b m₁ m₂ : ℕ} (hb : 2 ≤ b) (hc : m₁.Coprime m₂) (h0 : m₁ * m₂ ≠ 0)
    (h₁ : ∃ ds, Universal b (ZMod m₁) ds) (h₂ : ∃ ds, Universal b (ZMod m₂) ds) :
    ∃ ds, Universal b (ZMod (m₁ * m₂)) ds := by
  obtain ⟨d₁, hd₁, u₁⟩ := h₁
  obtain ⟨d₂, hd₂, u₂⟩ := h₂
  have := NeZero.mk h0
  let φ₁ := ZMod.castHom (Nat.dvd_mul_right m₁ m₂) (ZMod m₁)
  let φ₂ := ZMod.castHom (Nat.dvd_mul_left m₂ m₁) (ZMod m₂)
  have sep : ∀ a : ZMod (m₁ * m₂), φ₁ a = 0 → φ₂ a = 0 → a = 0 := by
    intro a h1 h2
    rw [← ZMod.natCast_zmod_val a] at h1 h2 ⊢
    rw [map_natCast, ZMod.natCast_eq_zero_iff] at h1 h2
    exact (ZMod.natCast_eq_zero_iff _ _).2 (hc.mul_dvd_of_dvd_of_dvd h1 h2)
  refine ⟨d₁ ++ d₂, hd₁.append hd₂, fun s p q => ?_⟩
  have a₁ : Bubble b ((levels b s (d₁ ++ d₂).length).map φ₁) (goX b p (d₁ ++ d₂)) (goY b q (d₁ ++ d₂)) := by
    rw [List.length_append, levels_add, goX_append, goY_append, ← levels_map, ← levels_map]
    exact (u₁ _ p q).inside hb (inside_go d₂ hd₂ _ _)
  have a₂ : Bubble b ((levels b s (d₁ ++ d₂).length).map φ₂) (goX b p (d₁ ++ d₂)) (goY b q (d₁ ++ d₂)) := by
    rw [List.length_append, levels_add, goX_append, goY_append, ← levels_map]
    exact u₂ _ _ _
  intro n x y hin
  have b₁ := a₁ n x y hin
  have b₂ := a₂ n x y hin
  rw [levels_map] at b₁ b₂
  exact ⟨fun h => sep _ (b₁.1 h) (b₂.1 h), fun h => sep _ (b₁.2 h) (b₂.2 h)⟩

/-- Case 1 for a number `m` of colours whose primes divide `b` and `b (b-1) / 2`. -/
theorem universal_of_primes {b m : ℕ} (hb : 3 ≤ b) (hm : m ≠ 0)
    (h : ∀ ℓ, ℓ.Prime → ℓ ∣ m → ℓ ∣ b ∧ ℓ ∣ b.choose 2) : ∃ ds, Universal b (ZMod m) ds := by
  have sub : ∀ k ≠ 0, (∀ ℓ, ℓ.Prime → ℓ ∣ m → ℓ ∣ k) → radical m ∣ k := fun k hk hd =>
    (Nat.radical_dvd_iff hk).2 fun ℓ hℓ => Nat.mem_primeFactors.2
      ⟨Nat.prime_of_mem_primeFactors hℓ,
        hd ℓ (Nat.prime_of_mem_primeFactors hℓ) (Nat.dvd_of_mem_primeFactors hℓ), hk⟩
  refine universal_of_nilpotent (n := radical m) (k := m) hb (sub b (by omega) fun ℓ h1 h2 => (h ℓ h1 h2).1)
    (sub _ (Nat.choose_pos (by omega)).ne' fun ℓ h1 h2 => (h ℓ h1 h2).2) ?_
  rw [← Nat.cast_pow, ZMod.natCast_eq_zero_iff]
  exact Nat.dvd_radical_pow_self hm

/-- An odd prime that divides `b` divides `b (b-1) / 2`. -/
theorem dvd_choose_of_odd {b ℓ : ℕ} (hℓ : ℓ.Prime) (h2 : ℓ ≠ 2) (h : ℓ ∣ b) : ℓ ∣ b.choose 2 := by
  have h1 : ℓ ∣ b.choose 2 * 2 := by
    have : b.choose 2 * 2 = b * (b - 1) := by
      have := Nat.choose_succ_right_eq b 1
      simpa using this
    rw [this]; exact h.mul_right _
  rcases hℓ.dvd_mul.1 h1 with h1 | h1
  · exact h1
  · exact absurd ((Nat.prime_dvd_prime_iff_eq hℓ Nat.prime_two).1 h1) h2

/-- **Theorem 6.8.**  Let every prime of `m` divide `b`, and exclude `8 ∣ m`, `b ≡ 2 (mod 4)`.  Then
some fixed address is a bubble in every cell of every doodle. -/
theorem exists_universal_all {b m : ℕ} (hb : 2 ≤ b) (hm : m ≠ 0) (hd : ∀ ℓ, ℓ.Prime → ℓ ∣ m → ℓ ∣ b)
    (hex : ¬ (8 ∣ m ∧ b % 4 = 2)) : ∃ ds, Universal b (ZMod m) ds := by
  by_cases h4 : b % 4 = 2
  · -- split off the power of two
    have h8 : ¬ 8 ∣ m := fun h => hex ⟨h, h4⟩
    obtain ⟨k, o, ho, rfl⟩ := Nat.exists_eq_two_pow_mul_odd hm
    have ho0 : o ≠ 0 := fun h => hm (by simp [h])
    have hk : k ≤ 2 := by
      by_contra hk
      exact h8 ((pow_dvd_pow 2 (show 3 ≤ k by omega)).trans (Nat.dvd_mul_right _ _))
    refine universal_mul hb ((Nat.coprime_two_left.2 ho).pow_left k) hm ?_ ?_
    · interval_cases k
      · exact exists_universal hb (by simp) (fun ℓ h1 h2 => absurd h1 (by
          rw [pow_zero, Nat.dvd_one] at h2; subst h2; exact Nat.not_prime_one))
      · refine exists_universal hb (by simpa using Nat.prime_two.squarefree) (fun ℓ h1 h2 => ?_)
        rw [pow_one, Nat.prime_dvd_prime_iff_eq h1 Nat.prime_two] at h2; subst h2; omega
      · exact ⟨four, universal_four h4⟩
    · by_cases hb2 : b = 2
      · -- then `o = 1`
        have : o = 1 := by
          by_contra h1
          obtain ⟨ℓ, h2, h3⟩ := Nat.exists_prime_and_dvd h1
          have h5 := hd ℓ h2 (h3.mul_left _)
          rw [hb2, Nat.prime_dvd_prime_iff_eq h2 Nat.prime_two] at h5
          subst h5
          exact (Nat.not_even_iff_odd.2 ho) (even_iff_two_dvd.2 h3)
        subst this
        exact exists_universal hb (by simp) (fun ℓ h1 h2 => absurd h1 (by
          rw [Nat.dvd_one] at h2; subst h2; exact Nat.not_prime_one))
      · refine universal_of_primes (by omega) ho0 fun ℓ h1 h2 => ?_
        have h3 := hd ℓ h1 (h2.mul_left _)
        refine ⟨h3, dvd_choose_of_odd h1 ?_ h3⟩
        rintro rfl
        exact (Nat.not_even_iff_odd.2 ho) (even_iff_two_dvd.2 h2)
  · refine universal_of_primes (by omega) hm fun ℓ h1 h2 => ?_
    have h3 := hd ℓ h1 h2
    refine ⟨h3, ?_⟩
    by_cases hℓ : ℓ = 2
    · subst hℓ
      obtain ⟨j, rfl⟩ : ∃ j, b = 4 * j := ⟨b / 4, by omega⟩
      have : (4 * j).choose 2 = 2 * (j * (4 * j - 1)) := by
        rw [Nat.choose_two_right, show 4 * j * (4 * j - 1) = 2 * (2 * (j * (4 * j - 1))) by ring]
        exact Nat.mul_div_cancel_left _ (by norm_num)
      rw [this]; exact Nat.dvd_mul_right _ _
    · exact dvd_choose_of_odd h1 hℓ h3

/-- **Bubbles fill the page**, from any doodle. -/
theorem fill_page {b m : ℕ} (hb : 2 ≤ b) (hm : m ≠ 0) (hd : ∀ ℓ, ℓ.Prime → ℓ ∣ m → ℓ ∣ b)
    (hex : ¬ (8 ∣ m ∧ b % 4 = 2)) (s : Pic (ZMod m)) (p q : ℕ) :
    Filter.Tendsto (whiteShare b s p q) Filter.atTop (nhds 1) := by
  obtain ⟨ds, hu⟩ := exists_universal_all hb hm hd hex
  have hu' : Universal b (ZMod m) (ds ++ [(0, 0)]) := by
    have h0 : Digits b [(0, 0)] := by simp [Digits]; omega
    refine ⟨hu.1.append h0, fun s p q => ?_⟩
    rw [List.length_append, levels_add, goX_append, goY_append]
    exact (hu.2 s p q).inside hb (inside_go _ h0 _ _)
  exact share_of_universal hb hu' (by simp) s p q

/-- **The exceptional case**: from level `4` on, bubbles cover at most `1 - b⁻⁸` of the page. -/
theorem share_le {b m : ℕ} (hb : b % 4 = 2) (hm : 8 ∣ m) (n : ℕ) :
    whiteShare b (blank (ZMod m)) 0 0 (4 + n) ≤ 1 - 1 / ((b : ℝ) ^ 4) ^ 2 := by
  classical
  have hb0 : 0 < b := by omega
  have hbn : 0 < b ^ n := pow_pos hb0 n
  have hd : Digits b dark := by simp [Digits, dark]; omega
  obtain ⟨i, hi, j, hj, hx, hy⟩ := (inside_go dark hd 0 0).eq_block hb0
  have hlen : dark.length = 4 := rfl
  rw [hlen, Nat.mul_zero, Nat.zero_add] at hx hy
  rw [hlen] at hi hj
  have hsub : (range (b ^ n) ×ˢ range (b ^ n)).image (fun w => (b ^ n * i + w.1, b ^ n * j + w.2))
      ⊆ crossedCells b (blank (ZMod m)) 0 0 (4 + n) := by
    intro z hz
    simp only [Finset.mem_image, Finset.mem_product, Finset.mem_range, Prod.exists] at hz
    obtain ⟨u, v, ⟨hu, hv⟩, rfl⟩ := hz
    have lt : ∀ i u, i < b ^ 4 → u < b ^ n → b ^ n * i + u < b ^ (4 + n) := by
      intro i u hi hu
      calc b ^ n * i + u < b ^ n * (i + 1) := by rw [Nat.mul_succ]; omega
        _ ≤ b ^ n * b ^ 4 := Nat.mul_le_mul_left _ hi
        _ = b ^ (4 + n) := by rw [pow_add]; ring
    simp only [crossedCells, bad, Finset.mem_filter, Finset.mem_product, Finset.mem_range]
    refine ⟨⟨lt i u hi hu, lt j v hj hv⟩, ?_⟩
    rw [Nat.mul_zero, Nat.zero_add, Nat.zero_add]
    refine never_white hb hm n _ _ ?_
    rw [hx, hy]; exact inside_block hu hv
  have hcard : b ^ n * b ^ n ≤ (crossedCells b (blank (ZMod m)) 0 0 (4 + n)).card := by
    refine le_trans (le_of_eq ?_) (Finset.card_le_card hsub)
    rw [Finset.card_image_of_injective, Finset.card_product, Finset.card_range]
    rintro ⟨a, a'⟩ ⟨c, c'⟩ h
    simp only [Prod.mk.injEq, Nat.add_left_cancel_iff] at h
    simp [h.1, h.2]
  have hbR : (0 : ℝ) < b := by exact_mod_cast hb0
  have h1 : ((b : ℝ) ^ n) ^ 2 ≤ (crossedCells b (blank (ZMod m)) 0 0 (4 + n)).card := by
    rw [sq]; exact_mod_cast hcard
  rw [whiteShare, sub_le_sub_iff_left, div_le_div_iff₀ (by positivity) (by positivity), one_mul]
  calc ((b : ℝ) ^ (4 + n)) ^ 2 = ((b : ℝ) ^ n) ^ 2 * ((b : ℝ) ^ 4) ^ 2 := by rw [pow_add]; ring
    _ ≤ _ := by gcongr

/-- So in the exceptional case bubbles do not fill the page. -/
theorem not_fill {b m : ℕ} (hb : b % 4 = 2) (hm : 8 ∣ m) :
    ¬ Filter.Tendsto (whiteShare b (blank (ZMod m)) 0 0) Filter.atTop (nhds 1) := by
  intro h
  have hbR : (0 : ℝ) < b := by have : 0 < b := by omega
                               exact_mod_cast this
  have h2 : (1 : ℝ) ≤ 1 - 1 / ((b : ℝ) ^ 4) ^ 2 := by
    refine le_of_tendsto (h.comp (Filter.tendsto_atTop_mono (fun n => Nat.le_add_left n 4)
      Filter.tendsto_id)) (Filter.Eventually.of_forall fun n => share_le hb hm n)
  have : (0 : ℝ) < 1 / ((b : ℝ) ^ 4) ^ 2 := by positivity
  linarith

/-- **Theorem 6.1 (classification)**, blank page, `b ≥ 2` parts per gap, `m ≥ 1` colours. -/
theorem classification {b m : ℕ} (hb : 2 ≤ b) (hm : m ≠ 0) :
    ((∃ ℓ, ℓ.Prime ∧ ℓ ∣ m ∧ ¬ ℓ ∣ b) →
      ∀ n x y, ¬ Bubble b (levels b (blank (ZMod m)) n) x y) ∧
    ((∀ ℓ, ℓ.Prime → ℓ ∣ m → ℓ ∣ b) →
      (Filter.Tendsto (whiteShare b (blank (ZMod m)) 0 0) Filter.atTop (nhds 1) ↔
        ¬ (8 ∣ m ∧ b % 4 = 2))) := by
  refine ⟨?_, fun hd => ⟨fun h hex => not_fill hex.2 hex.1 h, fun hex => fill_page hb hm hd hex _ _ _⟩⟩
  rintro ⟨ℓ, h1, h2, h3⟩ n x y
  exact no_bubble_of_prime hb h1 h2 h3 n x y

end Conant
