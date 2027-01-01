import ConantGasket.Exists
open Finset
/-! # Corollary 8.6: every doubling of the colours loses area -/
namespace Conant
namespace Doubling
open Exc
variable {b k : ℕ}

/-- Every residue `2 ^ t` modulo `2 ^ (t+1)` is a value of `f`. -/
theorem exists_half {α : ℕ → ℤ} (h1 : ¬ 2 ∣ α 1) (h23 : ∀ j, j = 2 ∨ j = 3 → 4 ∣ α j)
    (h4 : ∀ j, (2 : ℤ) ^ (j.choose 2 - 2) ∣ α j) (t : ℕ) :
    ∃ p, (2 : ℤ) ^ (t + 1) ∣ ∑ j ∈ range (p + 1), (p.choose j : ℤ) * α j - 2 ^ t := by
  have ext : ∀ p N, p + 1 ≤ N → ∑ j ∈ range N, (p.choose j : ℤ) * α j
      = ∑ j ∈ range (p + 1), (p.choose j : ℤ) * α j := by
    intro p N h
    refine (Finset.sum_subset (Finset.range_mono h) fun j _ hj => ?_).symm
    rw [Nat.choose_eq_zero_of_lt (by simpa using hj)]; simp
  obtain ⟨p, hp⟩ := exists_zero h1 h23 h4 (t + 1)
  refine ⟨p + 2 ^ t, ?_⟩
  have h5 := shift h1 h23 h4 (p + 2 ^ t + 2) p t (Nat.le_add_left _ _)
  rw [ext (p + 2 ^ t) _ (by linarith), ext p _ (by linarith [Nat.zero_le (2 ^ t)])] at h5
  have h6 := dvd_add h5 hp
  exact h6.trans (dvd_of_eq (by ring))

/-- The top row of the blank page as a combination of units. -/
theorem top_comb (hb0 : 0 < b) (p : ℕ) (hpb : p < b ^ p) :
    st (levels b (blank (ZMod (2 ^ k))) p) p 0
      = (comb (fun j => (p.choose j : ℤ)) (p + 1)).map (Int.castRingHom (ZMod (2 ^ k))) := by
  ext a c
  · rw [(top_st hb0 p p hpb a c).1]
    simp only [St.map, (comb_apply _ _ a c).1]
    by_cases hc : c = 0
    · by_cases ha : a < p + 1
      · simp [hc, ha]
      · simp [hc, ha, Nat.choose_eq_zero_of_lt (show p < a by omega)]
    · simp [hc]
  · rw [(top_st hb0 p p hpb a c).2]
    simp only [St.map, (comb_apply _ _ a c).2]
    by_cases hc : c = 0
    · by_cases ha : a < p + 1
      · by_cases ha' : a + 1 < p + 1
        · simp [hc, ha, ha']
        · simp only [hc, ha, ha']; simp [Nat.choose_eq_zero_of_lt (show p < a + 1 by omega)]
      · simp only [hc, ha, show ¬ a + 1 < p + 1 by omega]
        simp [Nat.choose_eq_zero_of_lt (show p < a by omega), Nat.choose_eq_zero_of_lt (show p < a + 1 by omega)]
    · simp [hc]

/-- In `2 ^ k` colours, `2 ^ i` times an odd number is not `Z` when `2 ^ (i+1) ∣ Z`, `i < k`. -/
theorem odd_level (hk : 1 ≤ k) {i : ℕ} (hi : i < k) (y : ZMod (2 ^ k)) (hy : to2 hk y = 1) (Z : ℤ)
    (hZ : (2 ^ i : ZMod (2 ^ k)) * y = (Z : ZMod (2 ^ k))) : ¬ (2 : ℤ) ^ (i + 1) ∣ Z := by
  intro hp
  have := NeZero.mk (pow_ne_zero k two_ne_zero)
  rw [← ZMod.natCast_zmod_val y] at hZ hy
  rw [map_natCast] at hy
  have hodd : ¬ 2 ∣ y.val := by
    intro h; rw [(ZMod.natCast_eq_zero_iff _ _).2 h] at hy; exact absurd hy (by decide)
  have h5 : (((2 ^ i * y.val : ℤ) - Z : ℤ) : ZMod (2 ^ k)) = 0 := by
    push_cast; rw [hZ, sub_self]
  have h6 : (2 : ℤ) ^ k ∣ (2 ^ i * y.val : ℤ) - Z := by
    have := (ZMod.intCast_zmod_eq_zero_iff_dvd _ (2 ^ k)).1 h5; exact_mod_cast this
  have h7 : (2 : ℤ) ^ (i + 1) ∣ 2 ^ i * y.val := by
    have := dvd_add ((pow_dvd_pow 2 (show i + 1 ≤ k by omega)).trans h6) hp
    simpa using this
  rw [pow_succ] at h7
  exact hodd (by exact_mod_cast Int.dvd_of_mul_dvd_mul_left (by positivity) h7)

/-- Divisibility passes through `2 ^ k` colours. -/
theorem dvd_of_level {i : ℕ} (hi : i ≤ k) (y : ZMod (2 ^ k)) (Z : ℤ)
    (hZ : (2 ^ i : ZMod (2 ^ k)) * y = (Z : ZMod (2 ^ k))) : (2 : ℤ) ^ i ∣ Z := by
  have := NeZero.mk (pow_ne_zero k two_ne_zero)
  rw [← ZMod.natCast_zmod_val y] at hZ
  have h5 : ((Z - (2 ^ i * y.val : ℤ) : ℤ) : ZMod (2 ^ k)) = 0 := by
    push_cast; rw [hZ, sub_self]
  have h6 : (2 : ℤ) ^ k ∣ Z - (2 ^ i * y.val : ℤ) := by
    have := (ZMod.intCast_zmod_eq_zero_iff_dvd _ (2 ^ k)).1 h5; exact_mod_cast this
  have := dvd_add ((pow_dvd_pow 2 hi).trans h6) (dvd_mul_right ((2 : ℤ) ^ i) (y.val : ℤ))
  simpa using this

/-- Fewer colours: from `2 ^ (k+1)` to `2 ^ k`. -/
def half (k : ℕ) : ZMod (2 ^ (k + 1)) →+* ZMod (2 ^ k) :=
  ZMod.castHom (pow_dvd_pow 2 (Nat.le_succ k)) _

/-- **Corollary 8.6, cells.**  A cell of the blank page is a bubble for `2 ^ k` colours and contains no
bubble for `2 ^ (k+1)` colours at any scale.  Here `k ≥ 2`. -/
theorem exists_strict (hb : b % 4 = 2) (hk : 2 ≤ k) :
    ∃ n x y, x < b ^ n ∧ y < b ^ n ∧ Bubble b (levels b (blank (ZMod (2 ^ k))) n) x y ∧
      NoBubbleInside b (levels b (blank (ZMod (2 ^ (k + 1)))) n) x y := by
  obtain ⟨t, rfl⟩ : ∃ t, k = t + 2 := ⟨k - 2, by omega⟩
  set K := t + 2 + 1 with hK
  have hb0 : 0 < b := by omega
  have h2b : 2 ∣ b := by omega
  have hk1 : 1 ≤ K := by omega
  have hk2 : 2 ≤ K := by omega
  set ds := start ++ path K (t + 1) with hds
  obtain ⟨p, hp⟩ := exists_half (zend_one hb (path K (t + 1)))
    (fun j hj => zend_two_three hb (path K (t + 1)) hj)
    (fun j => zend_unit_dvd h2b (start ++ path K (t + 1)) j) t
  rw [← zend_comb b ds (fun j => (p.choose j : ℤ))] at hp
  have hpb : p < b ^ p := Nat.lt_pow_self (by omega)
  have htop := top_comb (k := K) hb0 p hpb
  have hdig : Digits b ds := by
    refine Digits.append ?_ (digits_path hb)
    intro d hd
    have := (by decide : ∀ d ∈ start, d.1 < 2 ∧ d.2 < 2) d hd
    omega
  have hfour : Digits b four := by
    intro d hd
    have := (by decide : ∀ d ∈ four, d.1 < 2 ∧ d.2 < 2) d hd
    omega
  have hall := hdig.append hfour
  have hst := st_go ds hdig (levels b (blank (ZMod (2 ^ K))) p) p 0
  have hst' := st_go (ds ++ four) hall (levels b (blank (ZMod (2 ^ K))) p) p 0
  have hin := inside_go (ds ++ four) hall p 0
  have hz : ((st (levels b (blank (ZMod (2 ^ K))) p) p 0).go b ds).p 2 2
      = ((zend b ds (comb (fun j => (p.choose j : ℤ)) (p + 1)) : ℤ) : ZMod (2 ^ K)) := by
    rw [htop, St.go_map]; rfl
  generalize zend b ds (comb (fun j => (p.choose j : ℤ)) (p + 1)) = Z at hz hp
  have hZ0 : ¬ (2 : ℤ) ^ (t + 1) ∣ Z := by
    intro h
    have h1 := dvd_sub h hp
    rw [sub_sub_cancel, pow_succ] at h1
    have := Int.le_of_dvd (by positivity) h1
    nlinarith [pow_pos (show (0 : ℤ) < 2 by norm_num) t]
  have hZ1 : (2 : ℤ) ^ t ∣ Z := by
    have := dvd_add ((pow_dvd_pow (2 : ℤ) (Nat.le_succ t)).trans hp) (dvd_refl ((2 : ℤ) ^ t))
    simpa using this
  refine ⟨p + (ds ++ four).length, goX b p (ds ++ four), goY b 0 (ds ++ four), ?_, ?_, ?_⟩
  · rw [pow_add]; exact (Nat.div_lt_iff_lt_mul (pow_pos hb0 _)).1 (by rw [hin.1]; exact hpb)
  · rw [pow_add]; exact (Nat.div_lt_iff_lt_mul (pow_pos hb0 _)).1 (by rw [hin.2]; exact pow_pos hb0 _)
  have hL : Locked hk1 (t + 1) ((st (levels b (blank (ZMod (2 ^ K))) p) p 0).go b ds) := by
    rw [hds, St.go_append] at hz ⊢
    rcases path_final hb (r := t + 1) hk2 ((st (levels b (blank (ZMod (2 ^ K))) p) p 0).go b start) with h | h
    · exact h
    · exfalso
      obtain ⟨u, w, he, hw, -⟩ := h
      rw [he] at hz
      change 2 ^ (t + 1) * u.p 2 2 + w.p 2 2 = _ at hz
      rw [(hw 2 (by omega) 2 (by omega)).1, add_zero] at hz
      exact hZ0 (dvd_of_level (by omega) _ _ hz)
  have hL' := locked_go hb hk1 four hL
  rw [← St.go_append] at hL'
  constructor
  · obtain ⟨i, hi, u, w, he, hw, hs⟩ := hL
    have hit : i = t := by
      rw [he] at hz
      change 2 ^ i * u.p 2 2 + w.p 2 2 = _ at hz
      rw [(hw 2 (by omega) 2 (by omega)).1, add_zero] at hz
      have h22 : to2 hk1 (u.p 2 2) = 1 := congrArg L.p22 hs
      have h7 := odd_level hk1 (by omega) _ h22 _ hz
      by_contra hne
      exact h7 ((pow_dvd_pow 2 (by omega)).trans hZ1)
    subst hit
    rw [← blank_map (half (i + 2)), levels_map, levels_add]
    refine dead_bubble hb (k := i + 2) (r := i) (by omega) rfl ?_
    rw [st_map, hst', St.go_append, he, St.go_lin]
    obtain ⟨e1, e2, e3⟩ := binom_mod_four hb
    refine ⟨(u.go b four).map (half (i + 2)), (w.go b four).map (half (i + 2)), ?_, ?_, ?_⟩
    · ext a c <;> simp only [St.map, St.lin, map_add, map_mul, map_pow, map_ofNat]
    · intro a ha c hc
      have h5 := hw.go (n := 2) (k := K) h2b two_pow_zero le_rfl four a (by omega) c (by omega)
      simp [St.map, h5.1, h5.2]
    · rw [← St.go_map, ← St.go_map, low_go (by rw [e1]; decide), e1, e3]
      exact L.check _ _ _ four Good (by decide) (fun x u w => Good.lin x) (four_check _ e2) _
  · rw [levels_add]
    exact locked_never hb hk1 (by omega) (by rw [hst']; exact hL')
end Doubling
end Conant
#print axioms Conant.Doubling.exists_strict
