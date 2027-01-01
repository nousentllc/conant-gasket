import FateBlocks
/-! # Corollary 9.2: areas -/
set_option linter.all false
set_option linter.deprecated false
set_option maxRecDepth 100000
namespace Fate
open Conant Finset Exact Filter

theorem bubble82 {n x y : ℕ} (h : Bubble 2 (page8 n) x y) : Bubble 2 (page2 n) x y := by
  have := h.map Eight.φ
  rw [page8, ← levels_map, blank_map] at this; exact this

theorem sig8 (n x y : ℕ) : Eight.σ (page8 n) x y = low (st (page2 n) x y) := by
  rw [Eight.σ, page8, ← levels_map, blank_map]; rfl

theorem page8_add (N n : ℕ) : levels 2 (page8 N) n = page8 (N + n) := (levels_add _ _ _ _).symm
theorem page2_add (N n : ℕ) : levels 2 (page2 N) n = page2 (N + n) := (levels_add _ _ _ _).symm

/-- On a white cell of even kind the weight is full. -/
theorem white_even {n x y : ℕ} (h : White n x y) (he : Even (key n x y)) : Eight.white (Eight.σ (page8 n) x y) = 480 := by
  have := tendsto_nhds_unique (Eight.share_eight (page8 n) x y) (even_kind h he)
  rw [div_eq_one_iff_eq (by norm_num)] at this
  exact_mod_cast this

/-- Cells `n` levels inside the cell `(p,q)` of level `N` that are white, of even kind and of odd kind. -/
noncomputable def evens (N p q n : ℕ) : Finset (ℕ × ℕ) :=
  open Classical in (range (2 ^ n) ×ˢ range (2 ^ n)).filter fun z => White (N + n) (2 ^ n * p + z.1) (2 ^ n * q + z.2) ∧ Even (key (N + n) (2 ^ n * p + z.1) (2 ^ n * q + z.2))
noncomputable def odds (N p q n : ℕ) : Finset (ℕ × ℕ) :=
  open Classical in (range (2 ^ n) ×ˢ range (2 ^ n)).filter fun z => White (N + n) (2 ^ n * p + z.1) (2 ^ n * q + z.2) ∧ ¬ Even (key (N + n) (2 ^ n * p + z.1) (2 ^ n * q + z.2))

/-- The part of a cell that is white of even kind, and the part that is white of odd kind, tend to `w/480` and `1 - w/480`. -/
theorem kinds_share {N p q : ℕ} (hin : Inside 2 N 0 0 p q) :
    Tendsto (fun n => ((evens N p q n).card : ℝ) / ((2 : ℝ) ^ n) ^ 2) atTop (nhds ((Eight.white (Eight.σ (page8 N) p q) : ℝ) / 480)) ∧
    Tendsto (fun n => ((odds N p q n).card : ℝ) / ((2 : ℝ) ^ n) ^ 2) atTop (nhds (1 - (Eight.white (Eight.σ (page8 N) p q) : ℝ) / 480)) := by
  classical
  have ins : ∀ n, ∀ z ∈ range (2 ^ n) ×ˢ range (2 ^ n), Inside 2 (N + n) 0 0 (2 ^ n * p + z.1) (2 ^ n * q + z.2) := by
    intro n z hz
    simp only [Finset.mem_product, Finset.mem_range] at hz
    exact hin.trans (inside_block hz.1 hz.2)
  have pos : ∀ n : ℕ, (0 : ℝ) < ((2 : ℝ) ^ n) ^ 2 := fun n => by positivity
  have h4 : ∀ n : ℕ, (4 : ℝ) ^ n = (2 ^ n) ^ 2 := fun n => by rw [← pow_mul, mul_comm, pow_mul]; norm_num
  -- bubbles for eight colours are even
  have lo : ∀ n, whiteShare 2 (page8 N) p q n ≤ ((evens N p q n).card : ℝ) / ((2 : ℝ) ^ n) ^ 2 := by
    intro n
    have hsub : range (2 ^ n) ×ˢ range (2 ^ n) ⊆ crossedCells 2 (page8 N) p q n ∪ evens N p q n := by
      intro z hz
      rw [Finset.mem_union]
      by_cases hB : Bubble 2 (levels 2 (page8 N) n) (2 ^ n * p + z.1) (2 ^ n * q + z.2)
      · right
        rw [page8_add] at hB
        have hW : White (N + n) (2 ^ n * p + z.1) (2 ^ n * q + z.2) := ⟨ins n z hz, bubble82 hB⟩
        refine Finset.mem_filter.2 ⟨hz, hW, ?_⟩
        by_contra ho
        exact odd_kind hW ho 0 _ _ (inside_zero 2 _ _) hB
      · left; exact Finset.mem_filter.2 ⟨hz, hB⟩
    have hc := (Finset.card_le_card hsub).trans (Finset.card_union_le _ _)
    rw [Finset.card_product, Finset.card_range] at hc
    have hc' : ((2 : ℝ) ^ n) ^ 2 ≤ (crossedCells 2 (page8 N) p q n).card + (evens N p q n).card := by rw [sq]; exact_mod_cast hc
    rw [whiteShare, Nat.cast_ofNat, one_sub_div (pos n).ne']
    exact div_le_div_of_nonneg_right (by linarith) (pos n).le
  have up : ∀ n, ((evens N p q n).card : ℝ) / ((2 : ℝ) ^ n) ^ 2 ≤ (Eight.white (Eight.σ (page8 N) p q) : ℝ) / 480 := by
    intro n
    have hs := Eight.white_sum (page8 N) p q n
    rw [← Finset.sum_product'] at hs
    have : (evens N p q n).card * 480 ≤ 4 ^ n * Eight.white (Eight.σ (page8 N) p q) := by
      rw [← hs, ← smul_eq_mul, ← Finset.sum_const]
      refine (Finset.sum_le_sum fun z hz => ?_).trans (Finset.sum_le_sum_of_subset (Finset.filter_subset _ _))
      have hz := (Finset.mem_filter.1 hz).2
      rw [page8_add, white_even hz.1 hz.2]
    have this' : ((evens N p q n).card : ℝ) * 480 ≤ 4 ^ n * Eight.white (Eight.σ (page8 N) p q) := by exact_mod_cast this
    rw [h4] at this'
    rw [div_le_div_iff₀ (pos n) (by norm_num)]; linarith
  have a : Tendsto (fun n => ((evens N p q n).card : ℝ) / ((2 : ℝ) ^ n) ^ 2) atTop (nhds ((Eight.white (Eight.σ (page8 N) p q) : ℝ) / 480)) :=
    tendsto_of_tendsto_of_tendsto_of_le_of_le (Eight.share_eight (page8 N) p q) tendsto_const_nhds lo up
  refine ⟨a, ?_⟩
  have w := share_tendsto_one (b := 2) (m := 2) le_rfl (by norm_num [Nat.squarefree_two]) (fun ℓ _ h => h) (page2 N) p q
  refine (w.sub a).congr fun n => ?_
  have hc : (crossedCells 2 (page2 N) p q n).card + ((evens N p q n).card + (odds N p q n).card) = 2 ^ n * 2 ^ n := by
    have h1 := Finset.card_filter_add_card_filter_not (s := range (2 ^ n) ×ˢ range (2 ^ n))
      fun z => Bubble 2 (levels 2 (page2 N) n) (2 ^ n * p + z.1) (2 ^ n * q + z.2)
    have h2 := Finset.card_filter_add_card_filter_not
      (s := (range (2 ^ n) ×ˢ range (2 ^ n)).filter fun z => Bubble 2 (levels 2 (page2 N) n) (2 ^ n * p + z.1) (2 ^ n * q + z.2))
      fun z => Even (key (N + n) (2 ^ n * p + z.1) (2 ^ n * q + z.2))
    rw [Finset.card_product, Finset.card_range] at h1
    have e1 : ((range (2 ^ n) ×ˢ range (2 ^ n)).filter fun z => Bubble 2 (levels 2 (page2 N) n) (2 ^ n * p + z.1) (2 ^ n * q + z.2)).filter
        (fun z => Even (key (N + n) (2 ^ n * p + z.1) (2 ^ n * q + z.2))) = evens N p q n := by
      ext z; rw [Finset.mem_filter, Finset.mem_filter, evens, Finset.mem_filter, White, page2_add]
      exact ⟨fun h => ⟨h.1.1, ⟨ins n z h.1.1, h.1.2⟩, h.2⟩, fun h => ⟨⟨h.1, h.2.1.2⟩, h.2.2⟩⟩
    have e2 : ((range (2 ^ n) ×ˢ range (2 ^ n)).filter fun z => Bubble 2 (levels 2 (page2 N) n) (2 ^ n * p + z.1) (2 ^ n * q + z.2)).filter
        (fun z => ¬ Even (key (N + n) (2 ^ n * p + z.1) (2 ^ n * q + z.2))) = odds N p q n := by
      ext z; rw [Finset.mem_filter, Finset.mem_filter, odds, Finset.mem_filter, White, page2_add]
      exact ⟨fun h => ⟨h.1.1, ⟨ins n z h.1.1, h.1.2⟩, h.2⟩, fun h => ⟨⟨h.1, h.2.1.2⟩, h.2.2⟩⟩
    rw [e1, e2] at h2
    have e3 : (crossedCells 2 (page2 N) p q n).card = ((range (2 ^ n) ×ˢ range (2 ^ n)).filter
        fun z => ¬ Bubble 2 (levels 2 (page2 N) n) (2 ^ n * p + z.1) (2 ^ n * q + z.2)).card := by
      rfl
    rw [e3]; omega
  have hc' : ((crossedCells 2 (page2 N) p q n).card : ℝ) + ((evens N p q n).card + (odds N p q n).card) = ((2 : ℝ) ^ n) ^ 2 := by
    rw [sq]; exact_mod_cast hc
  rw [whiteShare, Nat.cast_ofNat, one_sub_div (pos n).ne', ← sub_div]
  congr 1; linarith

/-- **Corollary 9.2, areas**: the white blocks of even kind cover `17/40` of the page, those of odd kind `23/40`. -/
theorem areas : Tendsto (fun n => ((evens 0 0 0 n).card : ℝ) / ((2 : ℝ) ^ n) ^ 2) atTop (nhds (17 / 40)) ∧
    Tendsto (fun n => ((odds 0 0 0 n).card : ℝ) / ((2 : ℝ) ^ n) ^ 2) atTop (nhds (23 / 40)) := by
  have h := kinds_share (N := 0) (p := 0) (q := 0) (inside_zero 2 0 0)
  have e : Eight.white (Eight.σ (page8 0) 0 0) = 204 := by
    rw [sig8]; exact (congrArg Eight.white (root (ZMod 2))).trans Eight.white_blank
  rw [e] at h
  constructor
  · convert h.1 using 2; norm_num
  · convert h.2 using 2; norm_num

/-! ### Cells that are not white -/

/-- The sums of order at most `2` from the list. -/
def toL : List (ZMod 2) → L (ZMod 2)
  | [a, b, c, d, e, f, g, h, i, j, k, l, m, n, o, p, q, r] => ⟨a, b, c, d, e, f, g, h, i, j, k, l, m, n, o, p, q, r⟩
  | _ => Eight.zero2

theorem closedA : (TA.all fun n => TA.mem (enc 2 (sA 0 0 (dec 2 18 n))) && (TA.mem (enc 2 (sA 0 1 (dec 2 18 n)))
    && (TA.mem (enc 2 (sA 1 0 (dec 2 18 n))) && TA.mem (enc 2 (sA 1 1 (dec 2 18 n)))))) = true := by decide +kernel
theorem rootA : TA.mem 513 = true := by decide +kernel
theorem hasA : ∀ n x y, Inside 2 n 0 0 x y → Has TA 2 18 (gA (st (page2 n) x y)) := by
  refine page_has ⟨513, rootA, ?_⟩ fun v h e he f hf => by
    rw [gA_child v e he f hf]
    exact Has.steps (by norm_num) (fun n e he f hf => sA_cast n e he f hf) (fun n e he f hf => by interval_cases e <;> interval_cases f <;> rfl) closedA h e he f hf
  have h := L.mk.inj (root (ZMod 2)); simp only [gA, h]; decide

/-- The weight of a state from the list. -/
def wA (n : ℕ) : ℕ := Eight.white (toL ((dec 2 18 n).map Nat.cast))
/-- White, or weight between one quarter and three quarters. -/
def chkA (n : ℕ) : Bool := match dec 2 18 n with
    | [p00, p01, _, p10, p11, _, _, _, _, r00, r01, _, _, _, _, _, _, _] => Nat.beq (p00 + p01 + p10 + p11 + r00 + r01) 0 ||
        (Nat.ble 120 (wA n) && Nat.ble (wA n) 360)
    | _ => false
set_option maxHeartbeats 0 in
theorem okA : TA.all chkA = true := by decide +kernel

/-- **Corollary 9.2, last claim**: a cell that is not white contains points of both kinds, each in proportion at least `1/4`. -/
theorem crossed_both {N p q : ℕ} (hin : Inside 2 N 0 0 p q) (h : ¬ White N p q) : ∃ t : ℝ, 1 / 4 ≤ t ∧ t ≤ 3 / 4 ∧
    Tendsto (fun n => ((evens N p q n).card : ℝ) / ((2 : ℝ) ^ n) ^ 2) atTop (nhds t) ∧
    Tendsto (fun n => ((odds N p q n).card : ℝ) / ((2 : ℝ) ^ n) ^ 2) atTop (nhds (1 - t)) := by
  obtain ⟨n, hn, e⟩ := hasA N p q hin
  have t := T.of_all okA hn
  have eL : Eight.σ (page8 N) p q = toL ((dec 2 18 n).map Nat.cast) := by rw [sig8, ← e]; rfl
  have k : 120 ≤ Eight.white (Eight.σ (page8 N) p q) ∧ Eight.white (Eight.σ (page8 N) p q) ≤ 360 := by
    rw [eL]
    change 120 ≤ wA n ∧ wA n ≤ 360
    simp only [chkA, dec, Bool.or_eq_true] at t
    have t' := t
    rcases t' with t' | t'
    · exfalso
      have t' := Nat.eq_of_beq_eq_true t'
      simp only [gA, dec, List.map_cons, List.cons.injEq] at e
      obtain ⟨p00, p01, -, p10, p11, -, -, -, -, r00, r01, -⟩ := e
      refine h ⟨hin, persistence le_rfl (by decide) ?_⟩
      have z : ∀ {a : ℕ} {x : ZMod 2}, x = ((a : ℕ) : ZMod 2) → a = 0 → x = 0 := fun h1 h2 => by rw [h1, h2]; rfl
      have c1 := z p00 (by omega); have c2 := z p01 (by omega); have c3 := z p10 (by omega)
      have c4 := z p11 (by omega); have c5 := z r00 (by omega); have c6 := z r01 (by omega)
      exact Tally.ext c1 c5 c3 c2 c6 c4
    · rw [Bool.and_eq_true] at t'
      exact ⟨Nat.le_of_ble_eq_true t'.1, Nat.le_of_ble_eq_true t'.2⟩
  have s := kinds_share hin
  have k1 : (120 : ℝ) ≤ Eight.white (Eight.σ (page8 N) p q) := by exact_mod_cast k.1
  have k2 : (Eight.white (Eight.σ (page8 N) p q) : ℝ) ≤ 360 := by exact_mod_cast k.2
  exact ⟨_, by linarith, by linarith, s.1, s.2⟩

/-- `B₁` and `B₂` are of the odd kind: with eight colours they contain no bubble. -/
theorem B1_odd : NoBubbleInside 2 (page8 3) 5 3 ∧ NoBubbleInside 2 (page8 3) 6 7 := by
  have hk : ∀ x y, (∃ a b : ℕ × ℕ, ∃ c : ℕ × ℕ, [a, b, c].all (fun d => d.1 < 2 ∧ d.2 < 2) ∧ goX 2 0 [a, b, c] = x ∧ goY 2 0 [a, b, c] = y ∧
      (let u := Eight.kid c.1 c.2 (Eight.kid b.1 b.2 (Eight.kid a.1 a.2 ⟨1,0,0,0,0,0,0,0,0,1,0,0,0,0,0,0,0,0⟩)); u.p22 + u.p12 + u.p21 = 1)) →
      Bubble 2 (page2 3) x y → NoBubbleInside 2 (page8 3) x y := by
    rintro x y ⟨a, b, c, hd, rfl, rfl, hu⟩ hB
    simp only [List.all_cons, List.all_nil, Bool.and_true, Bool.and_eq_true, decide_eq_true_eq] at hd
    obtain ⟨⟨a1, a2⟩, ⟨b1, b2⟩, c1, c2⟩ := hd
    have hdig : Digits 2 [a, b, c] := by
      intro d hd
      simp only [List.mem_cons, List.not_mem_nil, or_false] at hd
      rcases hd with rfl | rfl | rfl
      exacts [⟨a1, a2⟩, ⟨b1, b2⟩, ⟨c1, c2⟩]
    have hW : White 3 (goX 2 0 [a, b, c]) (goY 2 0 [a, b, c]) := ⟨inside_go [a, b, c] hdig 0 0, hB⟩
    refine odd_kind hW ?_
    have hs : low (st (page2 3) (goX 2 0 [a, b, c]) (goY 2 0 [a, b, c])) =
        Eight.kid c.1 c.2 (Eight.kid b.1 b.2 (Eight.kid a.1 a.2 ⟨1,0,0,0,0,0,0,0,0,1,0,0,0,0,0,0,0,0⟩)) := by
      have := st_go (b := 2) [a, b, c] hdig (blank (ZMod 2)) 0 0
      rw [page2, show (3 : ℕ) = [a, b, c].length from rfl, this]
      simp only [St.go, List.foldl_cons, List.foldl_nil]
      rw [Eight.child_two c1 c2, Eight.child_two b1 b2, Eight.child_two a1 a2, root]
    rw [← hs, st2] at hu
    have hu' : ((key 3 (goX 2 0 [a, b, c]) (goY 2 0 [a, b, c]) : ℤ) : ZMod 2) = 1 := by rw [key]; push_cast; exact hu
    rw [even_iff_two_dvd]
    intro hd
    have : ((key 3 (goX 2 0 [a, b, c]) (goY 2 0 [a, b, c]) : ℤ) : ZMod 2) = 0 := by rw [ZMod.intCast_zmod_eq_zero_iff_dvd]; exact_mod_cast hd
    rw [this] at hu'; exact absurd hu' (by decide)
  exact ⟨hk 5 3 ⟨(1, 0), (0, 1), (1, 1), by decide, by decide, by decide, by decide⟩ B1_bubble,
    hk 6 7 ⟨(1, 1), (1, 1), (0, 1), by decide, by decide, by decide, by decide⟩ B2_bubble⟩
end Fate
