import FateRules
import TwoLevels
/-! # Theorem 9.1 for every doodle and every number of colours `2^j` -/
set_option linter.all false
set_option linter.deprecated false
namespace Fate
open Conant Finset Exact
open Conant.St (Low lin)

/-! ### The relations inside a bubble, in any ring of colours -/
section relations
variable {A : Type*} [CommRing A] {s : Pic A} {p q : ℕ}

theorem at_q0 (h : Bubble 2 s p q) : At 2 s p q 0 Q0 := by
  intro n _ x y hin
  obtain ⟨h1, h2⟩ := (bubble_iff_quiet le_rfl s p q).1 h n x y hin
  have := h2 0 (by norm_num)
  rw [T_st] at this
  exact ⟨h1, by push_cast at this; linear_combination this⟩
theorem at_k0 (h : Bubble 2 s p q) : At 2 s p q 0 K0 := by
  have a : At 2 s p q 0 K0a := ((at_q0 h).and (at_q0 h).child).mono fun v ⟨h1, h2⟩ => k0a h1 h2
  exact (a.and a.child).mono fun v ⟨h1, h2⟩ => k0 h1 h2
theorem at_k1 (h : Bubble 2 s p q) : At 2 s p q 1 K1 :=
  ((at_k0 h).later.and ((at_k0 h).down (Q' := fun v => v.r 0 0 = 0 ∧ v.r 1 0 = 0 ∧ v.r 0 1 = 0 ∧ v.r 0 2 = 0)
    (by norm_num) fun v hv => down1 hv)).mono
    fun v ⟨h0, h1, h2, h3, h4⟩ => k1 h0 h1 h2 h3 h4
theorem at_k2 (h : Bubble 2 s p q) : At 2 s p q 2 K2 :=
  ((at_k1 h).later.and ((at_k1 h).down (Q' := fun v => v.r 1 1 = 0 ∧ v.r 1 2 = 0) (by norm_num) fun v hv => down2 hv)).mono
    fun v ⟨h0, h1, h2⟩ => k2 h0 h1 h2
/-- **Three levels inside a bubble, four times every sum of order at most `2` is zero**, whatever the number of colours. -/
theorem at_four (h : Bubble 2 s p q) : At 2 s p q 3 (Four 2) := by
  refine ((at_k2 h).later.and (((at_k2 h).and (at_k2 h).child).down
    (Q' := fun v => 2 * v.r 2 0 = 0 ∧ 2 * v.r 2 1 = 0 ∧ 2 * v.r 2 2 = 0) (by norm_num) fun v ⟨a, b⟩ => down3 a b)).mono ?_
  rintro v ⟨⟨p00, r00, p10, r10, p01, r01, p11, r02, p02, p12, p20, r11, r12, p21, p22⟩, r20, r21, r22⟩ a ha i hi
  interval_cases a <;> interval_cases i <;> constructor <;>
    first
    | linear_combination 4 * p00 | linear_combination 4 * r00 | linear_combination 4 * p01 | linear_combination 4 * r01
    | linear_combination 2 * p02 | linear_combination 4 * r02 | linear_combination 4 * p10 | linear_combination 4 * r10
    | linear_combination 4 * p11 | linear_combination 4 * r11 | linear_combination 2 * p12 | linear_combination 4 * r12
    | linear_combination 2 * p20 | linear_combination 2 * r20 | linear_combination 2 * p21 | linear_combination 2 * r21
    | linear_combination p22 | linear_combination 2 * r22
end relations

/-! ### Sums of higher order -/
section higher
variable {j : ℕ}

theorem low_up {m : ℕ} (hm : 2 ≤ m) {v : St (ZMod 2)} (h : Low m v) (e f : ℕ) : Low (m + 1) (v.child 2 e f) := by
  refine h.child' (fun e i l hi hl => Eight.kap_even e (by omega)) (fun e i l hi hl => ?_) e f
  rw [jap]; push_cast
  rw [Eight.kap_even e (show l + 1 < 2 * i by omega)]
  split_ifs
  · simp
  · rw [Eight.kap_even e (show l < 2 * (i - 1) by omega), sub_zero]

/-- The sums are `2^i u` up to orders above `j`, and modulo `2` the sums `u` of order at most `m` vanish. -/
def Ev (hj : 1 ≤ j) (i m : ℕ) (v : St (ZMod (2 ^ j))) : Prop :=
  ∃ u w, v = lin (2 ^ i) u w ∧ Low j w ∧ Low m (u.map (Exc.to2 hj))

theorem Ev.child {hj : 1 ≤ j} {i m : ℕ} (hm : 2 ≤ m) {v : St (ZMod (2 ^ j))} (h : Ev hj i m v) (e f : ℕ) :
    Ev hj i (m + 1) (v.child 2 e f) := by
  obtain ⟨u, w, rfl, hw, hu⟩ := h
  refine ⟨_, _, St.child_lin _ _ _ _ _ _, hw.child (n := 2) (dvd_refl 2) Exc.two_pow_zero le_rfl e f, ?_⟩
  rw [← St.child_map]; exact low_up hm hu e f

theorem to2_zero (hj : 1 ≤ j) (y : ZMod (2 ^ j)) : Exc.to2 hj y = 0 ↔ ∃ z, y = 2 * z := by
  have := NeZero.mk (pow_ne_zero j two_ne_zero)
  constructor
  · intro h
    rw [← ZMod.natCast_zmod_val y] at h ⊢
    rw [map_natCast, ZMod.natCast_eq_zero_iff] at h
    obtain ⟨z, hz⟩ := h
    exact ⟨z, by rw [hz]; push_cast; ring⟩
  · rintro ⟨z, rfl⟩
    rw [map_mul, map_ofNat, show (2 : ZMod 2) = 0 from rfl, zero_mul]

theorem two_pow_mul_zero {i : ℕ} (hi : i < j) (y : ZMod (2 ^ j)) (h : 2 ^ i * y = 0) : ∃ z, y = 2 * z := by
  have := NeZero.mk (pow_ne_zero j two_ne_zero)
  rw [← to2_zero (by omega : 1 ≤ j)]
  rw [← ZMod.natCast_zmod_val y] at h ⊢
  rw [map_natCast, ZMod.natCast_eq_zero_iff]
  have h' : ((2 ^ i * y.val : ℕ) : ZMod (2 ^ j)) = 0 := by push_cast at h ⊢; exact h
  rw [ZMod.natCast_eq_zero_iff] at h'
  have : 2 ^ i * 2 ∣ 2 ^ i * y.val := by rw [← pow_succ]; exact (pow_dvd_pow 2 (by omega)).trans h'
  exact Nat.dvd_of_mul_dvd_mul_left (by positivity) this

/-- All sums up to order `j` are multiples of `2^i`. -/
def Mul (i : ℕ) (v : St (ZMod (2 ^ j))) : Prop := ∃ u w, v = lin (2 ^ i) u w ∧ Low j w

theorem Ev.mul {hj : 1 ≤ j} {i : ℕ} {v : St (ZMod (2 ^ j))} (h : Ev hj i j v) : Mul (i + 1) v := by
  obtain ⟨u, w, rfl, hw, hu⟩ := h
  obtain ⟨u', w', rfl, hw'⟩ := St.Low.divide_hom _ 2 (fun y hy => (to2_zero hj y).1 hy) hu
  refine ⟨u', lin (2 ^ i) w' w, ?_, fun a ha c hc => ?_⟩
  · ext a c <;> simp only [lin] <;> ring
  · obtain ⟨h1, h2⟩ := hw a ha c hc
    obtain ⟨h3, h4⟩ := hw' a ha c hc
    exact ⟨by simp only [lin]; rw [h1, h3]; ring, by simp only [lin]; rw [h2, h4]; ring⟩

theorem Mul.ev {hj : 2 ≤ j} {i : ℕ} (hi : i + 2 < j) {v : St (ZMod (2 ^ j))} (h : Mul i v) (h4 : Four 2 v) : Ev (by omega : 1 ≤ j) i 2 v := by
  obtain ⟨u, w, rfl, hw⟩ := h
  refine ⟨u, w, rfl, hw, fun a ha c hc => ?_⟩
  obtain ⟨h1, h2⟩ := hw a (by omega) c (by omega)
  obtain ⟨h3, h5⟩ := h4 a ha c hc
  simp only [lin, h1, h2, add_zero] at h3 h5
  exact ⟨(to2_zero _ _).2 (two_pow_mul_zero hi _ (by rw [pow_add]; linear_combination h3)),
    (to2_zero _ _).2 (two_pow_mul_zero hi _ (by rw [pow_add]; linear_combination h5))⟩

/-- **`3 + (j-2)^2` levels inside a bubble for `2^j` colours, four times every sum of order at most `j` is zero.** -/
theorem at_four_all (hj : 2 ≤ j) {s : Pic (ZMod (2 ^ j))} {p q : ℕ} (h : Bubble 2 s p q) :
    At 2 s p q (3 + (j - 2) * (j - 2)) (Four j) := by
  have up : ∀ {d m i : ℕ}, 2 ≤ m → At 2 s p q d (Ev (by omega : 1 ≤ j) i m) → ∀ t, At 2 s p q (d + t) (Ev (by omega : 1 ≤ j) i (m + t)) := by
    intro d m i hm h0 t
    induction t with
    | zero => exact h0
    | succ t ih => exact ih.down (by norm_num) fun v hv e _ f _ => hv.child (by omega) e f
  have main : ∀ i ≤ j - 2, At 2 s p q (3 + i * (j - 2)) (Mul i) := by
    intro i
    induction i with
    | zero => exact fun _ n _ x y _ => ⟨st (levels 2 s n) x y, ⟨fun _ _ => 0, fun _ _ => 0⟩, by ext <;> simp [lin], fun _ _ _ _ => ⟨rfl, rfl⟩⟩
    | succ i ih =>
      intro hi
      have f4 : At 2 s p q (3 + i * (j - 2)) (Four 2) := fun n hn x y hin => at_four h n (by omega) x y hin
      have a := up le_rfl (((ih (by omega)).and f4).mono fun v ⟨h1, h2⟩ => h1.ev (hj := hj) (by omega) h2) (j - 2)
      rw [show 2 + (j - 2) = j by omega, show 3 + i * (j - 2) + (j - 2) = 3 + (i + 1) * (j - 2) by ring] at a
      exact a.mono fun v hv => hv.mul
  refine (main (j - 2) le_rfl).mono ?_
  rintro v ⟨u, w, rfl, hw⟩ a ha c hc
  obtain ⟨h1, h2⟩ := hw a ha c hc
  have z : (4 : ZMod (2 ^ j)) * 2 ^ (j - 2) = 0 := by
    have := Exc.two_pow_zero (k := j)
    push_cast at this
    rw [← this, show (4 : ZMod (2 ^ j)) = 2 ^ 2 by norm_num, ← pow_add]; congr 1; omega
  exact ⟨by simp only [lin]; rw [h1]; linear_combination u.p a c * z, by simp only [lin]; rw [h2]; linear_combination u.r a c * z⟩

/-- The depth used here. -/
def depth (j : ℕ) : ℕ := if j ≤ 2 then 1 else 3 + (j - 2) * (j - 2)

/-- **The law holds at all cells `depth j` levels inside a bubble for `2^j` colours.** -/
theorem at_law (hj : 1 ≤ j) {s : Pic (ZMod (2 ^ j))} {p q : ℕ} (h : Bubble 2 s p q) : At 2 s p q (depth j) Law := by
  rw [depth]
  split_ifs with hj2
  · have z : (4 : ZMod (2 ^ j)) = 0 := by interval_cases j <;> decide
    exact (at_k1 h).mono fun v hv => law1 hv fun a _ c _ => by simp [z]
  · have a : At 2 s p q (3 + (j - 2) * (j - 2)) K1 := fun n hn x y hin => at_k1 h n (by omega) x y hin
    exact (a.and (at_four_all (by omega) h)).mono fun v ⟨h1, h4⟩ => law1 h1 fun a ha c hc => h4 a (by omega) c (by omega)
end higher
end Fate
