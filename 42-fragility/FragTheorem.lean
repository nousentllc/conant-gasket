import FragPage
/-! # Proposition 8.22 -/
set_option linter.all false
set_option linter.deprecated false
namespace Frag
open Conant Finset Fate Filter Topology Polynomial

/-- The cell `(x,y)` of level `n` is white with eight colours. -/
def Bub (n x y : ℕ) : Prop := Bubble 2 (page8 n) x y
/-- In how many of their `n` binary digits `x` and `x'` differ. -/
def dig (n x x' : ℕ) : ℕ := ((range n).filter fun k => x / 2 ^ k % 2 ≠ x' / 2 ^ k % 2).card

open Classical in
/-- Two points: the first is uniform, the second has each of the `2n` digits flipped with probability `ε`.  The probability that after `n` levels exactly one
of them lies in a cell that is white with eight colours. -/
noncomputable def D (n : ℕ) (ε : ℝ) : ℝ := G n fun x y => G n fun x' y' =>
  (1 / 4) ^ n * (ε ^ (dig n x x' + dig n y y') * (1 - ε) ^ (2 * n - (dig n x x' + dig n y y'))) * if (Bub n x y ↔ Bub n x' y') then 0 else 1

/-- Flip the digit of `x` at `2^m`. -/
def flip : ℕ → ℕ → ℕ
  | 0, x => 2 * (x / 2) + (x + 1) % 2
  | m + 1, x => 2 * flip m (x / 2) + x % 2
open Classical in
/-- The share of the cells of level `n` at which a flip of the digit number `i` changes the outcome.  The digits `2k` and `2k+1` are those of the column and the row
of level `k + 1`. -/
noncomputable def flipShare (n i : ℕ) : ℝ := (1 / 4) ^ n * G n fun x y =>
  if (Bub n x y ↔ if i % 2 = 0 then Bub n (flip (n - 1 - i / 2) x) y else Bub n x (flip (n - 1 - i / 2) y)) then 0 else 1

/-! ### Weights -/
noncomputable def wt (n : ℕ) (ε : ℝ) (x x' : ℕ) : ℝ := ε ^ dig n x x' * (1 - ε) ^ (n - dig n x x')
theorem dig_le (n x x' : ℕ) : dig n x x' ≤ n := (Finset.card_filter_le _ _).trans (by rw [Finset.card_range])
theorem dig_succ (n x x' : ℕ) (e e' : Fin 2) : dig (n + 1) (2 * x + e) (2 * x' + e') = dig n x x' + if e = e' then 0 else 1 := by
  have h : ∀ (x : ℕ) (e : Fin 2) k, (2 * x + e) / 2 ^ (k + 1) % 2 = x / 2 ^ k % 2 := fun x e k => by
    rw [pow_succ', ← Nat.div_div_eq_div_mul, show (2 * x + e.val) / 2 = x by have := e.2; omega]
  simp only [dig, Finset.card_filter]
  rw [Finset.sum_range_succ']
  simp only [h, pow_zero, Nat.div_one]
  congr 1
  have a : (2 * x + e.val) % 2 = e := by have := e.2; omega
  have b : (2 * x' + e'.val) % 2 = e' := by have := e'.2; omega
  rw [a, b]
  by_cases c : e = e'
  · simp [c]
  · rw [if_neg c, if_pos fun h => c (Fin.ext h)]
theorem wt_succ (n : ℕ) (ε : ℝ) (x x' : ℕ) (e e' : Fin 2) : wt (n + 1) ε (2 * x + e) (2 * x' + e') = wt n ε x x' * om ε e e' := by
  have l := dig_le n x x'
  rw [wt, wt, dig_succ, om]
  split_ifs with h
  · rw [add_zero, show n + 1 - dig n x x' = n - dig n x x' + 1 by omega, pow_succ]; ring
  · rw [show n + 1 - (dig n x x' + 1) = n - dig n x x' by omega, pow_succ]; ring
theorem wt_nonneg {ε : ℝ} (h0 : 0 ≤ ε) (h1 : ε ≤ 1) (n x x' : ℕ) : 0 ≤ wt n ε x x' := mul_nonneg (pow_nonneg h0 _) (pow_nonneg (by linarith) _)

/-- The average of `φ` over the pairs of cells. -/
noncomputable def E (n : ℕ) (ε : ℝ) (φ : ℕ → ℕ → ℕ → ℕ → ℝ) : ℝ := G n fun x y => G n fun x' y' => (1 / 4) ^ n * (wt n ε x x' * wt n ε y y') * φ x y x' y'

theorem cls_part (n x y : ℕ) (d : Dg) : cls (n + 1) (2 * x + d.1) (2 * y + d.2) = C (cls n x y) d := by
  have h1 := d.1.2; have h2 := d.2.2
  rw [cls, show (2 * x + d.1.val) / 2 = x by omega, show (2 * y + d.2.val) / 2 = y by omega]
  congr 1
  exact Prod.ext (Fin.ext (show (2 * x + d.1.val) % 2 = d.1 by omega)) (Fin.ext (show (2 * y + d.2.val) % 2 = d.2 by omega))

theorem E_cls (ε : ℝ) (n : ℕ) : ∀ φ : Fin N × Fin N → ℝ, E n ε (fun x y x' y' => φ (cls n x y, cls n x' y')) = (M C ε)^[n] φ (rt, rt) := by
  induction n with
  | zero => intro φ; simp [E, G, wt, dig, cls]
  | succ n ih =>
    intro φ
    rw [Function.iterate_succ_apply, ← ih, E, E, G_succ]
    refine G_congr n fun x _ y _ => ?_
    rw [Finset.sum_congr rfl fun d _ => G_succ n _, ← G_sum]
    refine G_congr n fun x' _ y' _ => ?_
    rw [M, Finset.mul_sum]
    refine Finset.sum_congr rfl fun d _ => ?_
    rw [Finset.mul_sum]
    refine Finset.sum_congr rfl fun d' _ => ?_
    rw [cls_part, cls_part, wt_succ, wt_succ, pow_succ]; ring

theorem dig_comm (n x x' : ℕ) : dig n x x' = dig n x' x := by simp only [dig, ne_comm]
/-- Each of the two points alone is uniform. -/
theorem wt_sum (ε : ℝ) (n : ℕ) : ∀ x, ∑ x' ∈ range (2 ^ n), wt n ε x x' = 1 := by
  induction n with
  | zero => intro x; simp [wt, dig]
  | succ n ih =>
    intro x
    obtain ⟨u, e, rfl⟩ : ∃ u, ∃ e : Fin 2, x = 2 * u + e := ⟨x / 2, dg x, (Nat.div_add_mod x 2).symm⟩
    rw [split]; simp only [wt_succ, ← Finset.mul_sum, om_sum, mul_one]; exact ih u
theorem G_prod (n : ℕ) (f g : ℕ → ℝ) : G n (fun x y => f x * g y) = (∑ x ∈ range (2 ^ n), f x) * ∑ y ∈ range (2 ^ n), g y := by
  rw [G, Finset.sum_mul_sum]
theorem G_comm (n : ℕ) (F : ℕ → ℕ → ℕ → ℕ → ℝ) : G n (fun x y => G n fun x' y' => F x y x' y') = G n fun x' y' => G n fun x y => F x y x' y' := by
  have e : ∀ F : ℕ → ℕ → ℝ, G n F = ∑ z ∈ range (2 ^ n) ×ˢ range (2 ^ n), F z.1 z.2 := fun F => by rw [G, Finset.sum_product]
  rw [e, e, Finset.sum_congr rfl fun z _ => e _, Finset.sum_comm]
  exact Finset.sum_congr rfl fun z _ => (e fun x y => F x y z.1 z.2).symm
theorem E_fst (ε : ℝ) (n : ℕ) (f : ℕ → ℕ → ℝ) : E n ε (fun x y _ _ => f x y) = (1 / 4) ^ n * G n f := by
  rw [E, ← G_mul]
  refine G_congr n fun x _ y _ => ?_
  have : (G n fun x' y' => (1 / 4) ^ n * (wt n ε x x' * wt n ε y y') * f x y) = (1 / 4) ^ n * f x y * G n fun x' y' => wt n ε x x' * wt n ε y y' := by
    rw [← G_mul]; exact G_congr n fun _ _ _ _ => by ring
  rw [this, G_prod, wt_sum, wt_sum]; ring
theorem E_snd (ε : ℝ) (n : ℕ) (f : ℕ → ℕ → ℝ) : E n ε (fun _ _ x' y' => f x' y') = (1 / 4) ^ n * G n f := by
  rw [← E_fst ε n f, E, E, G_comm]
  exact G_congr n fun x _ y _ => G_congr n fun x' _ y' _ => by simp only [wt, dig_comm n x' x, dig_comm n y' y]
theorem E_mono {ε : ℝ} (h0 : 0 ≤ ε) (h1 : ε ≤ 1) (n : ℕ) {φ ψ : ℕ → ℕ → ℕ → ℕ → ℝ}
    (h : ∀ x < 2 ^ n, ∀ y < 2 ^ n, ∀ x' < 2 ^ n, ∀ y' < 2 ^ n, φ x y x' y' ≤ ψ x y x' y') : E n ε φ ≤ E n ε ψ :=
  G_mono n fun x hx y hy => G_mono n fun x' hx' y' hy' => mul_le_mul_of_nonneg_left (h x hx y hy x' hx' y' hy')
    (mul_nonneg (by positivity) (mul_nonneg (wt_nonneg h0 h1 _ _ _) (wt_nonneg h0 h1 _ _ _)))
theorem E_lin (ε : ℝ) (n : ℕ) (k : ℝ) (φ ψ : ℕ → ℕ → ℕ → ℕ → ℝ) : E n ε (fun x y x' y' => φ x y x' y' + k * ψ x y x' y') = E n ε φ + k * E n ε ψ := by
  rw [E, E, E, ← G_mul, ← G_add]
  refine G_congr n fun x _ y _ => ?_
  rw [← G_mul, ← G_add]
  exact G_congr n fun x' _ y' _ => by ring

/-! ### White with eight colours, and the class -/

open Classical in
/-- Cells of even kind that are not yet white with eight colours. -/
noncomputable def late (n x y : ℕ) : ℝ := if (cls n x y).val = 0 ∧ ¬ Bub n x y then 1 else 0
theorem bub_cls {n x y : ℕ} (hin : Inside 2 n 0 0 x y) (h : Bub n x y) : (cls n x y).val = 0 := by
  have hw : White n x y := ⟨hin, bubble82 h⟩
  refine (cls_zero hin).2 ⟨hw, ?_⟩
  by_contra ho
  exact odd_kind hw ho 0 _ _ (inside_zero 2 _ _) h

open Classical in
theorem late_lim : Tendsto (fun n => (1 / 4) ^ n * G n (late n)) atTop (𝓝 0) := by
  have a := areas.1.sub Eight.seventeen_fortieths
  rw [sub_self] at a
  refine a.congr fun n => ?_
  have pos : (0 : ℝ) < (2 ^ n) ^ 2 := by positivity
  have h4 : (1 / 4 : ℝ) ^ n = 1 / (2 ^ n) ^ 2 := by rw [one_div, inv_pow, ← pow_mul, mul_comm, pow_mul]; norm_num
  have i : ∀ z ∈ range (2 ^ n) ×ˢ range (2 ^ n), Inside 2 n 0 0 z.1 z.2 := fun z hz => by
    simp only [Finset.mem_product, Finset.mem_range] at hz
    have := inside_block (b := 2) (n := n) (p := 0) (q := 0) hz.1 hz.2
    simpa using this
  have e1 : ((evens 0 0 0 n).card : ℝ) = ∑ z ∈ range (2 ^ n) ×ˢ range (2 ^ n), if (cls n z.1 z.2).val = 0 then 1 else 0 := by
    rw [evens, Finset.card_filter]; push_cast
    refine Finset.sum_congr rfl fun z hz => ?_
    have := cls_zero (i z hz)
    simp only [Nat.zero_add, Nat.mul_zero]
    by_cases h : (cls n z.1 z.2).val = 0
    · rw [if_pos h, if_pos (this.1 h)]
    · rw [if_neg h, if_neg fun h' => h (this.2 h')]
  have e2 : ((crossedCells 2 (blank (ZMod 8)) 0 0 n).card : ℝ) = ∑ z ∈ range (2 ^ n) ×ˢ range (2 ^ n), if Bub n z.1 z.2 then 0 else 1 := by
    rw [crossedCells, bad, Finset.card_filter]; push_cast
    refine Finset.sum_congr rfl fun z hz => ?_
    simp only [Nat.zero_add, Nat.mul_zero]
    by_cases h : Bub n z.1 z.2
    · rw [if_pos h]; exact if_neg (not_not.2 h)
    · rw [if_neg h]; exact if_pos h
  have e3 : G n (late n) = ∑ z ∈ range (2 ^ n) ×ˢ range (2 ^ n), late n z.1 z.2 := by rw [G, Finset.sum_product]
  have e4 : ((2 : ℝ) ^ n) ^ 2 = ∑ z ∈ range (2 ^ n) ×ˢ range (2 ^ n), 1 := by
    rw [Finset.sum_const, Finset.card_product, Finset.card_range, nsmul_eq_mul, mul_one, sq]; push_cast; ring
  have key : G n (late n) = (evens 0 0 0 n).card - ((2 ^ n) ^ 2 - (crossedCells 2 (blank (ZMod 8)) 0 0 n).card) := by
    rw [e1, e2, e3, e4, ← Finset.sum_sub_distrib, ← Finset.sum_sub_distrib]
    refine Finset.sum_congr rfl fun z hz => ?_
    have := bub_cls (i z hz)
    by_cases h : Bub n z.1 z.2
    · simp [late, h, this h]
    · by_cases h' : (cls n z.1 z.2).val = 0 <;> simp [late, h, h']
  rw [whiteShare, h4, key, Nat.cast_ofNat]; field_simp

open Classical in
/-- The outcome and the class differ only at late cells. -/
theorem out_cls {n x y x' y' : ℕ} (h : Inside 2 n 0 0 x y) (h' : Inside 2 n 0 0 x' y') :
    |(if (Bub n x y ↔ Bub n x' y') then (0 : ℝ) else 1) - Φ (cls n x y, cls n x' y')| ≤ late n x y + late n x' y' := by
  have a := bub_cls h; have b := bub_cls h'
  simp only [Φ, late]
  by_cases p : Bub n x y <;> by_cases q : Bub n x' y' <;> by_cases r : (cls n x y).val = 0 <;> by_cases s : (cls n x' y').val = 0 <;>
    simp_all

theorem D_eq (n : ℕ) (ε : ℝ) : D n ε = E n ε fun x y x' y' => open Classical in if (Bub n x y ↔ Bub n x' y') then 0 else 1 := by
  refine G_congr n fun x _ y _ => G_congr n fun x' _ y' _ => ?_
  have h1 := dig_le n x x'; have h2 := dig_le n y y'
  congr 2
  rw [wt, wt, show 2 * n - (dig n x x' + dig n y y') = (n - dig n x x') + (n - dig n y y') by omega, pow_add, pow_add]; ring

/-- **The limit.** -/
theorem D_lim {ε : ℝ} (h0 : 0 ≤ ε) (h1 : ε ≤ 1) : Tendsto (fun n => D n ε) atTop (𝓝 (F ε)) := by
  have a : Tendsto (fun n => (M C ε)^[n] Φ (rt, rt)) atTop (𝓝 (F ε)) := Fx_lim ok_S settled h0 h1 _
  have b : Tendsto (fun n => D n ε - (M C ε)^[n] Φ (rt, rt)) atTop (𝓝 0) := by
    have l : Tendsto (fun n => 2 * ((1 / 4) ^ n * G n (late n))) atTop (𝓝 0) := by simpa using late_lim.const_mul 2
    refine squeeze_zero_norm (fun n => ?_) l
    have e := E_lin ε n (-1) (fun x y x' y' => open Classical in if (Bub n x y ↔ Bub n x' y') then (0 : ℝ) else 1) (fun x y x' y' => Φ (cls n x y, cls n x' y'))
    rw [← D_eq, E_cls] at e
    have e' : D n ε - (M C ε)^[n] Φ (rt, rt) = D n ε + -1 * (M C ε)^[n] Φ (rt, rt) := by ring
    have s : E n ε (fun x y x' y' => late n x y + 1 * late n x' y') = 2 * ((1 / 4) ^ n * G n (late n)) := by
      rw [E_lin ε n 1 (fun x y _ _ => late n x y) (fun _ _ x' y' => late n x' y'), E_fst, E_snd]; ring
    have inn : ∀ {x y}, x < 2 ^ n → y < 2 ^ n → Inside 2 n 0 0 x y := fun hx hy => by simp [Inside, Nat.div_eq_of_lt hx, Nat.div_eq_of_lt hy]
    rw [Real.norm_eq_abs, e', ← e, ← s, abs_le]
    constructor
    · have := E_mono h0 h1 n (φ := fun x y x' y' => 0 + -1 * (late n x y + 1 * late n x' y'))
        (ψ := fun x y x' y' => (open Classical in if (Bub n x y ↔ Bub n x' y') then (0 : ℝ) else 1) + -1 * Φ (cls n x y, cls n x' y'))
        fun x hx y hy x' hx' y' hy' => by have := (abs_le.1 (out_cls (inn hx hy) (inn hx' hy'))).1; linarith
      rw [E_lin ε n (-1) (fun _ _ _ _ => 0)] at this
      have z : E n ε (fun _ _ _ _ => 0) = 0 := by rw [E_fst ε n (fun _ _ => 0)]; simp [G]
      rw [z] at this; linarith
    · exact E_mono h0 h1 n fun x hx y hy x' hx' y' hy' => by have := (abs_le.1 (out_cls (inn hx hy) (inn hx' hy'))).2; linarith
  have := b.add a
  rw [zero_add] at this
  exact this.congr fun n => by ring

/-- **Proposition 8.22(a), with the derivative.**  For two points whose digits differ independently with probability `ε`, the probability that exactly one of them
lies in a bubble for eight colours is a rational function of `ε` in `[0,1]`.  It is `0`, `391/800` and `11/20` at `0`, `1/2` and `1`, and its derivative at `0` is `5903/240`. -/
theorem fragile_a : ∃ P Q : ℝ[X], (∀ ε ∈ Set.Icc (0 : ℝ) 1, Q.eval ε ≠ 0 ∧ Tendsto (fun n => D n ε) atTop (𝓝 (P.eval ε / Q.eval ε))) ∧
    P.eval 0 / Q.eval 0 = 0 ∧ P.eval (1 / 2) / Q.eval (1 / 2) = 391 / 800 ∧ P.eval 1 / Q.eval 1 = 11 / 20 ∧
    HasDerivAt (fun ε => P.eval ε / Q.eval ε) (5903 / 240) 0 :=
  ⟨Pp C S Φ (rt, rt), Qp C S, fun ε h => ⟨Q_ne ok_S settled h.1 h.2, D_lim h.1 h.2⟩, F_zero, F_half, F_one, F_deriv⟩

/-! ### Single flips -/

theorem flip_lt : ∀ m n x, m < n → x < 2 ^ n → flip m x < 2 ^ n := by
  intro m
  induction m with
  | zero => intro n x hm hx; obtain ⟨n, rfl⟩ : ∃ k, n = k + 1 := ⟨n - 1, by omega⟩
            rw [pow_succ] at hx ⊢; rw [flip]; omega
  | succ m ih => intro n x hm hx; obtain ⟨n, rfl⟩ : ∃ k, n = k + 1 := ⟨n - 1, by omega⟩
                 rw [pow_succ] at hx ⊢; have := ih n (x / 2) (by omega) (by omega); rw [flip]; omega
theorem flip_flip : ∀ m x, flip m (flip m x) = x := by
  intro m
  induction m with
  | zero => intro x; simp only [flip]; omega
  | succ m ih => intro x; rw [flip, show flip (m + 1) x = 2 * flip m (x / 2) + x % 2 from rfl,
      show (2 * flip m (x / 2) + x % 2) / 2 = flip m (x / 2) by omega, ih]; omega
theorem flip_sum (n m : ℕ) (hm : m < n) (f : ℕ → ℝ) : ∑ x ∈ range (2 ^ n), f (flip m x) = ∑ x ∈ range (2 ^ n), f x :=
  Finset.sum_nbij' (flip m) (flip m) (fun x hx => Finset.mem_range.2 (flip_lt m n x hm (Finset.mem_range.1 hx)))
    (fun x hx => Finset.mem_range.2 (flip_lt m n x hm (Finset.mem_range.1 hx))) (fun x _ => flip_flip m x) (fun x _ => flip_flip m x) fun _ _ => rfl

/-- The flipped cell. -/
def fc (i m x y : ℕ) : ℕ × ℕ := if i = 0 then (flip m x, y) else (x, flip m y)
theorem fc_lt {i m n x y : ℕ} (hm : m < n) (hx : x < 2 ^ n) (hy : y < 2 ^ n) : (fc i m x y).1 < 2 ^ n ∧ (fc i m x y).2 < 2 ^ n := by
  rw [fc]; split_ifs
  exacts [⟨flip_lt _ _ _ hm hx, hy⟩, ⟨hx, flip_lt _ _ _ hm hy⟩]
theorem fc_sum (i : ℕ) {n m : ℕ} (hm : m < n) (f : ℕ → ℕ → ℝ) : G n (fun x y => f (fc i m x y).1 (fc i m x y).2) = G n f := by
  simp only [G, fc]
  split_ifs
  · exact flip_sum n m hm fun x => ∑ y ∈ range (2 ^ n), f x y
  · exact Finset.sum_congr rfl fun x _ => flip_sum n m hm (f x)

theorem single (k : ℕ) : ∀ ψ : Fin N → ℝ, (1 / 4) ^ k * G k (fun x y => ψ (cls k x y)) = (B C)^[k] ψ rt := by
  induction k with
  | zero => intro ψ; simp [G, cls]
  | succ k ih =>
    intro ψ
    rw [Function.iterate_succ_apply, ← ih, G_succ, pow_succ, mul_assoc, ← G_mul]
    congr 1
    refine G_congr k fun x _ y _ => ?_
    simp only [cls_part, B, Finset.mul_sum]; exact Finset.sum_congr rfl fun _ _ => by ring

theorem flip_cls (i : Fin 2) (k m : ℕ) : ∀ φ : Fin N × Fin N → ℝ, (1 / 4) ^ (k + 1 + m) * G (k + 1 + m) (fun x y => φ (cls (k + 1 + m) x y,
    cls (k + 1 + m) (fc i m x y).1 (fc i m x y).2)) = (B C)^[k] (cost C ((M C 0)^[m] φ) i) rt := by
  induction m with
  | zero =>
    intro φ
    rw [← single, add_zero, G_succ, pow_succ, mul_assoc, ← G_mul]
    congr 1
    refine G_congr k fun x _ y _ => ?_
    rw [cost, Finset.mul_sum]
    refine Finset.sum_congr rfl fun d _ => ?_
    have h1 := d.1.2; have h2 := d.2.2
    have f : ∀ (u : ℕ) (e : Fin 2), flip 0 (2 * u + e) = 2 * u + (e + 1 : Fin 2) := fun u e => by
      fin_cases e <;> simp [flip] <;> omega
    have e : cls (k + 1) (fc i 0 (2 * x + d.1) (2 * y + d.2)).1 (fc i 0 (2 * x + d.1) (2 * y + d.2)).2 = C (cls k x y) (fl d i) := by
      by_cases hi : i = 0
      · subst hi; rw [fc, if_pos (by rfl), fl, if_pos rfl, f]; exact cls_part k x y (d.1 + 1, d.2)
      · have hi' : (i : ℕ) ≠ 0 := fun h => hi (Fin.ext h)
        rw [fc, if_neg hi', fl, if_neg hi, f]; exact cls_part k x y (d.1, d.2 + 1)
    rw [e, cls_part, Function.iterate_zero, id]; ring
  | succ m ih =>
    intro φ
    rw [Function.iterate_succ_apply, ← ih, show k + 1 + (m + 1) = (k + 1 + m) + 1 by ring, G_succ, pow_succ, mul_assoc, ← G_mul]
    congr 1
    refine G_congr _ fun x _ y _ => ?_
    rw [M_zero, Finset.mul_sum]
    refine Finset.sum_congr rfl fun d _ => ?_
    have h1 := d.1.2; have h2 := d.2.2
    have f : ∀ (u : ℕ) (e : Fin 2), flip (m + 1) (2 * u + e) = 2 * flip m u + e := fun u e => by
      have := e.2; rw [flip, show (2 * u + e.val) / 2 = u by omega, show (2 * u + e.val) % 2 = e by omega]
    have e : cls (k + 1 + m + 1) (fc i (m + 1) (2 * x + d.1) (2 * y + d.2)).1 (fc i (m + 1) (2 * x + d.1) (2 * y + d.2)).2
        = C (cls (k + 1 + m) (fc i m x y).1 (fc i m x y).2) d := by
      rw [← cls_part, fc, fc]; split_ifs <;> simp only [f]
    rw [e, cls_part]; ring

theorem B_lim {ψ : ℕ → Fin N → ℝ} {χ : Fin N → ℝ} (h : ∀ a, Tendsto (fun m => ψ m a) atTop (𝓝 (χ a))) (k : ℕ) : ∀ a, Tendsto (fun m => (B C)^[k] (ψ m) a) atTop (𝓝 ((B C)^[k] χ a)) := by
  induction k with
  | zero => exact h
  | succ k ih =>
    intro a
    simp only [Function.iterate_succ_apply', B]
    exact tendsto_finsetSum _ fun d _ => (ih _).div_const 4

theorem flip_lim (i : ℕ) : Tendsto (fun n => flipShare n i) atTop (𝓝 (infl C gR rt i)) := by
  let c : Fin 2 := if i % 2 = 0 then 0 else 1
  let k := i / 2
  have cc : ∀ m x y, fc c m x y = if i % 2 = 0 then (flip m x, y) else (x, flip m y) := by
    intro m x y; by_cases h : i % 2 = 0 <;> simp [fc, c, h]
  rw [← tendsto_add_atTop_iff_nat (k + 1)]
  have a : Tendsto (fun m => (B C)^[k] (cost C ((M C 0)^[m] Φ) c) rt) atTop (𝓝 (infl C gR rt i)) := by
    refine B_lim (fun a => ?_) k rt
    refine tendsto_finsetSum _ fun d _ => Tendsto.div_const ?_ 4
    have := Fx_lim (C := C) (S := S) (Φ := Φ) ok_S settled le_rfl zero_le_one (C a d, C a (fl d c))
    rwa [Fx_gR] at this
  have b : Tendsto (fun m => flipShare (m + (k + 1)) i - (B C)^[k] (cost C ((M C 0)^[m] Φ) c) rt) atTop (𝓝 0) := by
    have l : Tendsto (fun m => 2 * ((1 / 4) ^ (m + (k + 1)) * G (m + (k + 1)) (late (m + (k + 1))))) atTop (𝓝 0) := by
      have := (late_lim.const_mul 2); rw [mul_zero] at this
      exact (tendsto_add_atTop_iff_nat (k + 1)).2 this
    refine squeeze_zero_norm (fun m => ?_) l
    rw [← flip_cls, show k + 1 + m = m + (k + 1) by ring]
    have hm : m < m + (k + 1) := by omega
    generalize hn : m + (k + 1) = n at hm ⊢
    have e : flipShare n i = (1 / 4) ^ n * G n (fun x y => open Classical in if (Bub n x y ↔ Bub n (fc c m x y).1 (fc c m x y).2) then 0 else 1) := by
      rw [flipShare, show n - 1 - i / 2 = m by simp only [k] at hn; omega]
      congr 1
      refine G_congr n fun x _ y _ => ?_
      rw [cc]
      classical
      refine if_congr ?_ rfl rfl
      by_cases hi : i % 2 = 0
      · rw [if_pos hi, if_pos hi]
      · rw [if_neg hi, if_neg hi]
    have inn : ∀ {x y}, x < 2 ^ n → y < 2 ^ n → Inside 2 n 0 0 x y := fun hx hy => by simp [Inside, Nat.div_eq_of_lt hx, Nat.div_eq_of_lt hy]
    have s : G n (fun x y => late n x y + late n (fc c m x y).1 (fc c m x y).2) = 2 * G n (late n) := by rw [G_add, fc_sum c hm (late n)]; ring
    have p : (0 : ℝ) < (1 / 4) ^ n := by positivity
    rw [Real.norm_eq_abs, e, ← mul_sub, abs_mul, abs_of_pos p, show 2 * ((1 / 4 : ℝ) ^ n * G n (late n)) = (1 / 4) ^ n * (2 * G n (late n)) by ring, ← s]
    refine mul_le_mul_of_nonneg_left ?_ p.le
    simp only [G, ← Finset.sum_sub_distrib]
    refine (Finset.abs_sum_le_sum_abs _ _).trans (Finset.sum_le_sum fun x hx => (Finset.abs_sum_le_sum_abs _ _).trans (Finset.sum_le_sum fun y hy => ?_))
    have f := fc_lt (i := c) hm (Finset.mem_range.1 hx) (Finset.mem_range.1 hy)
    exact out_cls (inn (Finset.mem_range.1 hx) (Finset.mem_range.1 hy)) (inn f.1 f.2)
  have := b.add a
  rw [zero_add] at this
  exact this.congr fun n => by ring

/-- **Proposition 8.22(b).**  For each binary digit the share of the points whose outcome changes when this digit alone is flipped has a limit.  The limits add up
to `5903/240`, and the first six are `11/30, 13/30, 7/16, 13/30, 13/30, 11/24`. -/
theorem fragile_b : ∃ J : ℕ → ℝ, (∀ i, Tendsto (fun n => flipShare n i) atTop (𝓝 (J i))) ∧ HasSum J (5903 / 240) ∧
    J 0 = 11 / 30 ∧ J 1 = 13 / 30 ∧ J 2 = 7 / 16 ∧ J 3 = 13 / 30 ∧ J 4 = 13 / 30 ∧ J 5 = 11 / 24 :=
  ⟨infl C gR rt, flip_lim, infl_total, first_six⟩
end Frag
