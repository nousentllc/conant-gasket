import ConantGasket.EightTables
import ConantGasket.Classification

/-!
# Eight colours: the bubbles cover exactly `17/40` of the page (Theorem 8.7)

`b = 2`, `m = 8`.  `white σ / 480` is the chance that `z = X²Y²P` is even in the long run, for a cell
whose `18` sums of order at most `2` are `σ` modulo `2`.  It is a weighted count over the `48` linear
functions `zs i`, which the four digit pairs permute on average, so it is harmonic.  A maximum
principle shows that it is `1` on every bubble.  Almost every cell ends in a bubble or in a settled
cell with odd `z`, where it is `0`.
-/

open Finset

namespace Conant

namespace Eight

/-- A linear function of the `18` sums modulo `2`. -/
def pair (z s : L (ZMod 2)) : ZMod 2 :=
  z.p00 * s.p00 + z.p01 * s.p01 + z.p02 * s.p02 + z.p10 * s.p10 + z.p11 * s.p11 + z.p12 * s.p12
  + z.p20 * s.p20 + z.p21 * s.p21 + z.p22 * s.p22 + z.r00 * s.r00 + z.r01 * s.r01 + z.r02 * s.r02
  + z.r10 * s.r10 + z.r11 * s.r11 + z.r12 * s.r12 + z.r20 * s.r20 + z.r21 * s.r21 + z.r22 * s.r22

/-- The child with digits `(e, f)`, `e, f < 2`, modulo `2`, for `b = 2`. -/
def kid (e f : ℕ) (s : L (ZMod 2)) : L (ZMod 2) := s.child 0 1 0 (e : ZMod 2) 0 0 (f : ZMod 2) 0 0

theorem check_tr : ∀ i, ∀ d : Fin 4, ∀ u ∈ (L.basis : List (L (ZMod 2))),
    pair (zs i) (kid (d.val / 2) (d.val % 2) u) = pair (zs (tr i d)) u := by decide +kernel

theorem check_wt : ∀ j, (∑ d : Fin 4, ∑ i : Fin 48, if tr i d = j then wt i else 0) = 4 * wt j := by
  decide +kernel

theorem check_sum : ∑ i, wt i = 480 := by decide +kernel

theorem pair_lin (z u w : L (ZMod 2)) (x : ZMod 2) :
    pair z (L.lin x u w) = x * pair z u + pair z w := by simp only [pair, L.lin]; ring

theorem pair_kid (i : Fin 48) (d : Fin 4) (s : L (ZMod 2)) :
    pair (zs i) (kid (d.val / 2) (d.val % 2) s) = pair (zs (tr i d)) s := by
  refine L.check 0 0 0 [] (fun s => pair (zs i) (kid (d.val / 2) (d.val % 2) s) = pair (zs (tr i d)) s)
    ?_ ?_ (check_tr i d) s
  · simp [pair, kid, L.child]
  · intro x u w hu hw
    simp only [kid] at hu hw ⊢
    rw [L.child_lin, pair_lin, pair_lin, hu, hw]

/-- `white s / 480` is the chance that `z` is even in the long run. -/
def white (s : L (ZMod 2)) : ℕ := ∑ i, if pair (zs i) s = 0 then wt i else 0

theorem white_le (s : L (ZMod 2)) : white s ≤ 480 := by
  rw [← check_sum]
  exact Finset.sum_le_sum fun i _ => by split_ifs <;> omega

/-- `white` is harmonic. -/
theorem white_avg (s : L (ZMod 2)) :
    ∑ e ∈ range 2, ∑ f ∈ range 2, white (kid e f s) = 4 * white s := by
  have h0 : ∑ d : Fin 4, white (kid (d.val / 2) (d.val % 2) s) = 4 * white s := by
    have h1 : ∀ (d : Fin 4) i, (if pair (zs i) (kid (d.val / 2) (d.val % 2) s) = 0 then wt i else 0)
        = ∑ j, if tr i d = j then (if pair (zs j) s = 0 then wt i else 0) else 0 := by
      intro d i; rw [pair_kid]; simp
    simp only [white, h1]
    have h2 : ∀ d : Fin 4,
        (∑ i, ∑ j, if tr i d = j then (if pair (zs j) s = 0 then wt i else 0) else 0)
        = ∑ j, if pair (zs j) s = 0 then (∑ i, if tr i d = j then wt i else 0) else 0 := by
      intro d
      rw [Finset.sum_comm]
      refine Finset.sum_congr rfl fun j _ => ?_
      split_ifs with h
      · rfl
      · simp
    simp only [h2]
    rw [Finset.sum_comm, Finset.mul_sum]
    refine Finset.sum_congr rfl fun j _ => ?_
    split_ifs with h
    · exact check_wt j
    · simp
  rw [← h0, Fin.sum_univ_four]
  simp [Finset.sum_range_succ, add_assoc]

/-- All sums even. -/
def zero2 : L (ZMod 2) := ⟨0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0⟩

theorem white_zero : white zero2 = 480 := by decide +kernel
theorem white_settled : white settled = 0 := by decide +kernel
theorem white_blank : white ⟨1,0,0,0,0,0,0,0,0,1,0,0,0,0,0,0,0,0⟩ = 204 := by decide +kernel

/-! ### Cells -/

/-- Reduction from eight to two colours. -/
def φ : ZMod 8 →+* ZMod 2 := ZMod.castHom (show 2 ∣ 8 by norm_num) (ZMod 2)

/-- The `18` sums of a cell modulo `2`. -/
noncomputable def σ (s : Pic (ZMod 8)) (p q : ℕ) : L (ZMod 2) := low (st (s.map φ) p q)

theorem two0 : ((2 : ℕ) : ZMod 2) ^ 3 - ((2 : ℕ) : ZMod 2) ^ 2 = 0 := by decide

theorem child_two {e f : ℕ} (he : e < 2) (hf : f < 2) (v : St (ZMod 2)) :
    low (v.child 2 e f) = kid e f (low v) := by
  rw [low_child_eq two0]
  interval_cases e <;> interval_cases f <;> rfl

theorem σ_step (s : Pic (ZMod 8)) (p q : ℕ) {e f : ℕ} (he : e < 2) (hf : f < 2) :
    σ (step 2 s) (2 * p + e) (2 * q + f) = kid e f (σ s p q) := by
  rw [σ, ← step_map, st_step he hf, child_two he hf]; rfl

/-- The average of `white` over the cells `n` levels down is its value at the cell. -/
theorem white_sum (s : Pic (ZMod 8)) (p q n : ℕ) :
    ∑ i ∈ range (2 ^ n), ∑ j ∈ range (2 ^ n), white (σ (levels 2 s n) (2 ^ n * p + i) (2 ^ n * q + j))
      = 4 ^ n * white (σ s p q) := by
  induction n with
  | zero => simp
  | succ n ih =>
    have split : ∀ F : ℕ → ℕ, ∑ i ∈ range (2 ^ (n + 1)), F i
        = ∑ i ∈ range (2 ^ n), ∑ e ∈ range 2, F (2 * i + e) := by
      intro F
      rw [pow_succ']
      generalize 2 ^ n = m
      induction m with
      | zero => simp
      | succ m ihm =>
        rw [Nat.mul_succ, Finset.sum_range_succ, Finset.sum_range_succ, ihm, Finset.sum_range_succ _ m]
        simp [Finset.sum_range_succ, add_assoc]
    have ex : ∀ p i e, 2 ^ (n + 1) * p + (2 * i + e) = 2 * (2 ^ n * p + i) + e := by
      intro p i e; rw [pow_succ']; ring
    rw [split]
    have h1 : ∀ i ∈ range (2 ^ n), ∑ e ∈ range 2, ∑ j ∈ range (2 ^ (n + 1)),
        white (σ (levels 2 s (n + 1)) (2 ^ (n + 1) * p + (2 * i + e)) (2 ^ (n + 1) * q + j))
        = ∑ j ∈ range (2 ^ n), 4 * white (σ (levels 2 s n) (2 ^ n * p + i) (2 ^ n * q + j)) := by
      intro i _
      simp only [split]
      rw [Finset.sum_comm]
      refine Finset.sum_congr rfl fun j _ => ?_
      rw [← white_avg]
      refine Finset.sum_congr rfl fun e he => Finset.sum_congr rfl fun f hf => ?_
      rw [ex, ex, levels_succ, σ_step _ _ _ (Finset.mem_range.1 he) (Finset.mem_range.1 hf)]
    rw [Finset.sum_congr rfl h1]
    simp only [← Finset.mul_sum]
    rw [ih, pow_succ]; ring

/-- A settled cell with odd `z` is not a bubble. -/
theorem not_bubble_of_settled {s : Pic (ZMod 8)} {p q : ℕ} (h : σ s p q = settled) :
    ¬ Bubble 2 s p q := by
  intro hB
  have hu : IsUnit (((2 : ℕ) : ZMod 8) - 1) := ⟨⟨1, 1, by decide, by decide⟩, by decide⟩
  obtain ⟨d, hd⟩ := bubble_z le_rfl hu hB
  have hi : Inside 2 d p q (2 ^ d * p) (2 ^ d * q) := by
    have : 0 < 2 ^ d := by positivity
    exact ⟨Nat.mul_div_cancel_left _ this, Nat.mul_div_cancel_left _ this⟩
  have hz : ((2 : ℕ) : ZMod 8) ^ 2 * (st (levels 2 s d) (2 ^ d * p) (2 ^ d * q)).p 2 2 = 0 :=
    hd d le_rfl _ _ hi
  have hodd : σ (levels 2 s d) (2 ^ d * p) (2 ^ d * q) = settled := by
    refine Inherited.inside (Q := fun s p q => σ s p q = settled) (by norm_num) ?_ h d _ _ hi
    intro s p q e f he hf h
    rw [σ_step s p q he hf, h]; exact settled_child _ _ _ _ _ _
  rw [σ, st_map] at hodd
  have h1 : φ ((st (levels 2 s d) (2 ^ d * p) (2 ^ d * q)).p 2 2) = 1 := congrArg L.p22 hodd
  generalize (st (levels 2 s d) (2 ^ d * p) (2 ^ d * q)).p 2 2 = z at hz h1
  revert z; decide

/-- The address that settles every cell. -/
def settle : List (ℕ × ℕ) := [(1,0),(1,1),(1,0),(0,1),(0,0),(1,0),(0,0),(0,0)]

theorem settle_check : ∀ u ∈ (L.basis : List (L (ZMod 2))),
    (u.go 0 1 0 settle = zero2 ∨ u.go 0 1 0 settle = settled) := by decide +kernel

theorem settle_all (v : L (ZMod 2)) : v.go 0 1 0 settle = zero2 ∨ v.go 0 1 0 settle = settled := by
  refine L.check 0 1 0 settle (fun w => w = zero2 ∨ w = settled) (Or.inl rfl) ?_ settle_check v
  rintro x u w (rfl | rfl) (rfl | rfl) <;> revert x <;> decide

theorem σ_settle (s : Pic (ZMod 8)) (p q : ℕ) :
    let c := σ (levels 2 s 8) (goX 2 p settle) (goY 2 q settle); c = zero2 ∨ c = settled := by
  have hd : Digits 2 settle := by simp [Digits, settle]
  have h : st (levels 2 (s.map φ) 8) (goX 2 p settle) (goY 2 q settle) = (st (s.map φ) p q).go 2 settle :=
    st_go settle hd (s.map φ) p q
  simp only [σ]
  rw [← levels_map, h, low_go two0]
  exact settle_all _

/-- **Maximum principle**: `white` is `480` on every bubble. -/
theorem white_bubble : ∀ {s : Pic (ZMod 8)} {p q : ℕ}, Bubble 2 s p q → white (σ s p q) = 480 := by
  have key : ∀ G : ℕ, ∀ (s : Pic (ZMod 8)) (p q : ℕ), Bubble 2 s p q → 480 - white (σ s p q) ≤ 480 - G := by
    intro G
    induction G with
    | zero => intro s p q _; omega
    | succ G ih =>
      intro s p q hB
      by_cases hG : 480 ≤ G
      · have := ih s p q hB; omega
      -- the average over the cells `8` levels down
      have hsum := white_sum s p q 8
      have hd : Digits 2 settle := by simp [Digits, settle]
      obtain ⟨i, hi, j, hj, hx, hy⟩ := (inside_go settle hd p q).eq_block (by norm_num)
      rw [show settle.length = 8 from rfl] at hi hj hx hy
      have hcell : ∀ a ∈ range (2 ^ 8), ∀ c ∈ range (2 ^ 8),
          G ≤ white (σ (levels 2 s 8) (2 ^ 8 * p + a) (2 ^ 8 * q + c)) := by
        intro a ha c hc
        have := ih _ _ _ (hB.inside le_rfl
          (inside_block (Finset.mem_range.1 ha) (Finset.mem_range.1 hc)))
        have h2 := white_le (σ (levels 2 s 8) (2 ^ 8 * p + a) (2 ^ 8 * q + c))
        omega
      have hstar : white (σ (levels 2 s 8) (2 ^ 8 * p + i) (2 ^ 8 * q + j)) = 480 := by
        rw [← hx, ← hy]
        rcases σ_settle s p q with h | h
        · rw [h, white_zero]
        · exact absurd (hB.inside le_rfl (inside_go settle hd p q)) (not_bubble_of_settled h)
      have hlt : ∑ a ∈ range (2 ^ 8), ∑ c ∈ range (2 ^ 8), G
          < ∑ a ∈ range (2 ^ 8), ∑ c ∈ range (2 ^ 8),
            white (σ (levels 2 s 8) (2 ^ 8 * p + a) (2 ^ 8 * q + c)) := by
        refine Finset.sum_lt_sum (fun a ha => Finset.sum_le_sum fun c hc => hcell a ha c hc)
          ⟨i, Finset.mem_range.2 hi, Finset.sum_lt_sum (fun c hc => hcell i (Finset.mem_range.2 hi) c hc)
            ⟨j, Finset.mem_range.2 hj, by rw [hstar]; omega⟩⟩
      rw [hsum] at hlt
      simp only [Finset.sum_const, Finset.card_range, smul_eq_mul] at hlt
      have : G < white (σ s p q) := by norm_num at hlt; omega
      omega
  intro s p q h
  have h1 := key 480 s p q h
  have h2 := white_le (σ s p q)
  omega

/-! ### A settled cell with even `z` contains bubbles -/

/-- Reduction from eight to four colours. -/
def ψ : ZMod 8 →+* ZMod 4 := ZMod.castHom (show 4 ∣ 8 by norm_num) (ZMod 4)

theorem kap_even (e : ℕ) {i j : ℕ} (h : j < 2 * i) : (kap 2 e i j : ZMod 2) = 0 := by
  have h1 := pow_dvd_kap (dvd_refl 2) e i j
  obtain ⟨y, hy⟩ := (pow_dvd_pow ((2 : ℕ) : ℤ) (show 1 ≤ 2 * i - j by omega)).trans h1
  rw [hy]; push_cast; rw [show (2 : ZMod 2) = 0 from rfl]; ring

/-- The sums are twice a collection that is dead for four colours, up to sums of order above `3`. -/
def Dead (s : Pic (ZMod 8)) (p q : ℕ) : Prop :=
  ∃ u w : St (ZMod 8), st s p q = St.lin 2 u w ∧ St.Low 3 w ∧ Good (low (u.map ψ))

theorem three4 : ((2 : ℕ) : ZMod 4) ^ 3 - ((2 : ℕ) : ZMod 4) ^ 2 = 0 := by decide

theorem dead_bubble {s : Pic (ZMod 8)} {p q : ℕ} (h : Dead s p q) : Bubble 2 s p q := by
  refine (bubble_iff_quiet le_rfl s p q).2 (quiet_of_invariant Dead ?_ ?_ (by norm_num) h)
  · rintro s p q ⟨u, w, h, hw, ⟨g1, -, g3, -, g5, -⟩, -⟩
    have two : ∀ y : ZMod 8, ψ y = 0 → 2 * y = 0 := by decide
    have h1 : (st s p q).p 0 0 = 0 := by
      rw [h]; change 2 * u.p 0 0 + w.p 0 0 = 0
      rw [two _ g1, (hw 0 (by norm_num) 0 (by norm_num)).1, add_zero]
    have h2 : (st s p q).p 1 0 = 0 := by
      rw [h]; change 2 * u.p 1 0 + w.p 1 0 = 0
      rw [two _ g3, (hw 1 (by norm_num) 0 (by norm_num)).1, add_zero]
    have h3 : (st s p q).r 0 0 = 0 := by
      rw [h]; change 2 * u.r 0 0 + w.r 0 0 = 0
      rw [two _ g5, (hw 0 (by norm_num) 0 (by norm_num)).2, add_zero]
    exact ⟨h1, fun e _ => by rw [T_st, h1, h2, h3]; ring⟩
  · rintro s p q e f he hf ⟨u, w, h, hw, g⟩
    refine ⟨u.child 2 e f, w.child 2 e f, by rw [st_step he hf, h, St.child_lin],
      hw.child (n := 2) (k := 3) (dvd_refl 2) (by decide) le_rfl e f, ?_⟩
    rw [← St.child_map, low_child_eq three4]
    exact g.child (by decide) _ _ _ _ _ _ _ _

/-- The address that turns a settled cell with even `z` into a bubble. -/
def close : List (ℕ × ℕ) := (0, 0) :: four

theorem bubble_of_even {s : Pic (ZMod 8)} {p q : ℕ} (h : σ s p q = zero2) :
    Bubble 2 (levels 2 s close.length) (goX 2 p close) (goY 2 q close) := by
  have hd : Digits 2 close := by simp [Digits, close, four]
  have hlow : St.Low 2 ((st s p q).map φ) := by
    rw [← st_map]
    have h' : low (st (s.map φ) p q) = zero2 := h
    generalize st (s.map φ) p q = v at h' ⊢
    simp only [low, zero2, L.mk.injEq] at h'
    obtain ⟨h1, h2, h3, h4, h5, h6, h7, h8, h9, h10, h11, h12, h13, h14, h15, h16, h17, h18⟩ := h'
    intro a ha c hc
    interval_cases a <;> interval_cases c
    exacts [⟨h1, h10⟩, ⟨h2, h11⟩, ⟨h3, h12⟩, ⟨h4, h13⟩, ⟨h5, h14⟩, ⟨h6, h15⟩, ⟨h7, h16⟩, ⟨h8, h17⟩,
      ⟨h9, h18⟩]
  have h3 : St.Low 3 (((st s p q).child 2 0 0).map φ) := by
    rw [← St.child_map]
    refine hlow.child' (fun e i j hi hj => kap_even e (by omega)) (fun e i j hi hj => ?_) 0 0
    rw [jap, ite_eq_right (by omega)]; push_cast
    rw [kap_even e (by omega), kap_even e (by omega), sub_zero]
  obtain ⟨u, w, hv, hw⟩ := h3.divide_hom φ 2 (by decide)
  have g3 : Good (low ((u.go 2 four).map ψ)) := by
    rw [← St.go_map, low_go three4]
    exact L.check _ _ _ four Good (by decide) (fun x u w => Good.lin x) (four_check 1 (Or.inl rfl)) _
  have g2 : St.Low 3 (w.go 2 four) :=
    hw.go (n := 2) (k := 3) (dvd_refl 2) (by decide) le_rfl four
  refine dead_bubble ⟨u.go 2 four, w.go 2 four, ?_, g2, g3⟩
  · have hc : (st s p q).go 2 close = ((st s p q).child 2 0 0).go 2 four := by
      simp only [close, St.go, List.foldl_cons]
    rw [st_go close hd, hc, hv, St.go_lin]

/-! ### The share -/

/-- The two final states: a bubble, or settled with odd `z`. -/
def Final (s : Pic (ZMod 8)) (p q : ℕ) : Prop := Bubble 2 s p q ∨ σ s p q = settled

theorem final_inherited : Inherited 2 Final := by
  rintro s p q e f he hf (h | h)
  · exact Or.inl (inherited_bubble le_rfl s p q e f he hf h)
  · right; rw [σ_step s p q he hf, h]; exact settled_child _ _ _ _ _ _

theorem final_reached : Reaches 2 Final (settle ++ close) := by
  have hd : Digits 2 close := by simp [Digits, close, four]
  refine ⟨Digits.append (by simp [Digits, settle]) hd, fun s p q => ?_⟩
  rw [List.length_append, levels_add, goX_append, goY_append]
  rcases σ_settle s p q with h | h
  · exact Or.inl (bubble_of_even h)
  · exact final_inherited.inside (by norm_num) (Or.inr h) _ _ _ (inside_go close hd _ _)

/-- **The share of the bubbles with eight colours, in any cell of any doodle.** -/
theorem share_eight (s : Pic (ZMod 8)) (p q : ℕ) :
    Filter.Tendsto (whiteShare 2 s p q) Filter.atTop (nhds ((white (σ s p q) : ℝ) / 480)) := by
  classical
  have hbad := bad_tendsto le_rfl final_inherited final_reached (by simp [settle]) s p q
  have key : ∀ n, 480 * ((2 ^ n) ^ 2 - (crossedCells 2 s p q n).card : ℝ) ≤ 4 ^ n * white (σ s p q) ∧
      (4 ^ n * white (σ s p q) : ℝ)
        ≤ 480 * ((2 ^ n) ^ 2 - (crossedCells 2 s p q n).card) + 480 * (bad 2 Final s p q n).card := by
    intro n
    let S := range (2 ^ n) ×ˢ range (2 ^ n)
    let B : ℕ × ℕ → Prop := fun z => Bubble 2 (levels 2 s n) (2 ^ n * p + z.1) (2 ^ n * q + z.2)
    let F : ℕ × ℕ → Prop := fun z => Final (levels 2 s n) (2 ^ n * p + z.1) (2 ^ n * q + z.2)
    let g : ℕ × ℕ → ℕ := fun z => white (σ (levels 2 s n) (2 ^ n * p + z.1) (2 ^ n * q + z.2))
    have hs : ∑ z ∈ S, g z = 4 ^ n * white (σ s p q) := by
      rw [← white_sum s p q n, Finset.sum_product]
    have hc : (S.filter B).card + (crossedCells 2 s p q n).card = 2 ^ n * 2 ^ n := by
      have := Finset.card_filter_add_card_filter_not (s := S) B
      rw [Finset.card_product, Finset.card_range] at this
      convert this using 2
      simp only [crossedCells, bad, S, B]
    have lo : ∑ z ∈ S, (if B z then 480 else 0) ≤ ∑ z ∈ S, g z := by
      refine Finset.sum_le_sum fun z _ => ?_
      split_ifs with h
      · exact (white_bubble h).ge
      · exact Nat.zero_le _
    have up : ∑ z ∈ S, g z ≤ ∑ z ∈ S, ((if B z then 480 else 0) + if ¬ F z then 480 else 0) := by
      refine Finset.sum_le_sum fun z _ => ?_
      by_cases hB : B z
      · simp only [hB, ite_true]; exact (white_le _).trans (Nat.le_add_right _ _)
      · by_cases hF : F z
        · have h0 : g z = 0 := by
            rcases hF with h | h
            · exact absurd h hB
            · change white (σ _ _ _) = 0; rw [h, white_settled]
          rw [h0]; exact Nat.zero_le _
        · simp only [hB, hF, ite_false, not_false_eq_true, ite_true, zero_add]; exact white_le _
    rw [Finset.sum_add_distrib] at up
    have e1 : ∑ z ∈ S, (if B z then 480 else 0) = 480 * (S.filter B).card := by
      rw [← Finset.sum_filter]; simp [mul_comm]
    have e2 : ∑ z ∈ S, (if ¬ F z then 480 else 0) = 480 * (bad 2 Final s p q n).card := by
      rw [← Finset.sum_filter, Finset.sum_const, smul_eq_mul, mul_comm]
      congr 2
    rw [e1, hs] at lo
    rw [e1, e2, hs] at up
    have hcR : ((S.filter B).card : ℝ) = (2 ^ n) ^ 2 - (crossedCells 2 s p q n).card := by
      have : ((S.filter B).card : ℝ) + (crossedCells 2 s p q n).card = 2 ^ n * 2 ^ n := by
        exact_mod_cast hc
      rw [sq]; linarith
    rw [← hcR]
    exact ⟨by exact_mod_cast lo, by exact_mod_cast up⟩
  have h4 : ∀ n : ℕ, (4 : ℝ) ^ n = (2 ^ n) ^ 2 := fun n => by rw [← pow_mul, mul_comm, pow_mul]; norm_num
  refine tendsto_of_tendsto_of_tendsto_of_le_of_le (g := fun n =>
      (white (σ s p q) : ℝ) / 480 - ((bad 2 Final s p q n).card : ℝ) / ((2 : ℕ) ^ n : ℝ) ^ 2)
    (h := fun _ => (white (σ s p q) : ℝ) / 480) ?_ tendsto_const_nhds (fun n => ?_) (fun n => ?_)
  · have := hbad.const_sub ((white (σ s p q) : ℝ) / 480)
    rw [sub_zero] at this
    exact this
  · obtain ⟨-, h⟩ := key n
    have hpos : (0 : ℝ) < (2 ^ n) ^ 2 := by positivity
    rw [h4] at h
    simp only [whiteShare, Nat.cast_ofNat]
    rw [div_sub_div _ _ (by norm_num) hpos.ne', one_sub_div hpos.ne', div_le_div_iff₀ (by positivity) hpos]
    nlinarith
  · obtain ⟨h, -⟩ := key n
    have hpos : (0 : ℝ) < (2 ^ n) ^ 2 := by positivity
    rw [h4] at h
    simp only [whiteShare, Nat.cast_ofNat]
    rw [one_sub_div hpos.ne', div_le_div_iff₀ hpos (by norm_num)]
    linarith

/-- **Theorem 8.7.**  With eight colours the bubbles cover exactly `17/40` of the page. -/
theorem seventeen_fortieths :
    Filter.Tendsto (whiteShare 2 (blank (ZMod 8)) 0 0) Filter.atTop (nhds (17 / 40)) := by
  have h := share_eight (blank (ZMod 8)) 0 0
  rw [σ, blank_map, low_blank, white_blank] at h
  convert h using 2
  norm_num

end Eight

end Conant
