import BlockTables
import FateAreas
/-! # Cells as numbers, and the finite check behind Theorem 4.3 -/
set_option linter.all false
set_option linter.deprecated false
set_option maxRecDepth 100000
namespace Blocks
open Conant Finset Fate

section rule
variable {R : Type} [CommSemiring R]
/-- The colours of the left and the top side and the tally of a part of a cell. -/
def sC (e f : ℕ) : List R → List R
  | [v, h, a0, a1, a2, a3, a4, a5] => (if e = 0 then v else a0) :: (if f = 0 then h else a4 + a2 + (e : R) * a0) :: sT e f [a0, a1, a2, a3, a4, a5]
  | _ => []
end rule

/-- The same on numbers, looked up in a table. -/
def kid (e f s : ℕ) : ℕ := Nat.shiftRight (bif Nat.beq e 0 then bif Nat.beq f 0 then tab00 else tab01 else bif Nat.beq f 0 then tab10 else tab11) (8 * s) % 256
theorem tab_ok : ((List.range 256).all fun s => Nat.beq (kid 0 0 s) (enc 2 (sC 0 0 (dec 2 8 s))) && (Nat.beq (kid 0 1 s) (enc 2 (sC 0 1 (dec 2 8 s)))
    && (Nat.beq (kid 1 0 s) (enc 2 (sC 1 0 (dec 2 8 s))) && Nat.beq (kid 1 1 s) (enc 2 (sC 1 1 (dec 2 8 s)))))) = true := by decide +kernel
theorem kid_eq {e f s : ℕ} (he : e < 2) (hf : f < 2) (hs : s < 256) : kid e f s = enc 2 (sC e f (dec 2 8 s)) := by
  have h := List.all_eq_true.1 tab_ok s (List.mem_range.2 hs)
  simp only [Bool.and_eq_true] at h
  interval_cases e <;> interval_cases f
  exacts [Nat.eq_of_beq_eq_true h.1, Nat.eq_of_beq_eq_true h.2.1, Nat.eq_of_beq_eq_true h.2.2.1, Nat.eq_of_beq_eq_true h.2.2.2]
theorem kid_lt (e f s : ℕ) : kid e f s < 256 := Nat.mod_lt _ (by norm_num)

/-- The number of the cell `(x,y)` after `n` levels. -/
def state : ℕ → ℕ → ℕ → ℕ
  | 0, _, _ => 71
  | n + 1, x, y => kid (x % 2) (y % 2) (state n (x / 2) (y / 2))

theorem state_lt : ∀ n x y, state n x y < 256
  | 0, _, _ => by simp [state]
  | n + 1, x, y => kid_lt _ _ _

def gC (v h : ZMod 2) (w : St (ZMod 2)) : List (ZMod 2) := [v, h, w.p 0 0, w.p 0 1, w.p 1 0, w.p 1 1, w.r 0 0, w.r 0 1]

theorem sC_cast (n : ℕ) : ∀ e < 2, ∀ f < 2, sC e f ((dec 2 8 n).map (Nat.cast : ℕ → ZMod 2)) = (sC e f (dec 2 8 n)).map Nat.cast := by
  intro e he f hf
  interval_cases e <;> interval_cases f <;> simp [dec, sC, sT]

/-- **The numbers describe the page.** -/
theorem state_spec : ∀ n x y, Inside 2 n 0 0 x y → gC ((page2 n).v x y) ((page2 n).h x y) (st (page2 n) x y) = (dec 2 8 (state n x y)).map Nat.cast := by
  intro n
  induction n with
  | zero =>
    intro x y hin; obtain ⟨rfl, rfl⟩ : x = 0 ∧ y = 0 := by simpa [Inside] using hin
    have h := L.mk.inj (root (ZMod 2)); simp only [gC, page2, levels_zero, h]; decide
  | succ n ih =>
    intro x y hin
    have he : x % 2 < 2 := Nat.mod_lt x (by norm_num)
    have hf : y % 2 < 2 := Nat.mod_lt y (by norm_num)
    have i := ih _ _ hin.parent
    have key : gC ((page2 (n + 1)).v x y) ((page2 (n + 1)).h x y) (st (page2 (n + 1)) x y) =
        sC (x % 2) (y % 2) (gC ((page2 n).v (x / 2) (y / 2)) ((page2 n).h (x / 2) (y / 2)) (st (page2 n) (x / 2) (y / 2))) := by
      have a := gT_child (st (page2 n) (x / 2) (y / 2)) _ he _ hf
      rw [← part n (x / 2) (y / 2) he hf, digits_eq, digits_eq] at a
      have hv : (page2 (n + 1)).v x y = if x % 2 = 0 then (page2 n).v (x / 2) (y / 2) else (st (page2 n) (x / 2) (y / 2)).p 0 0 := by
        rw [page2, levels_succ]; rfl
      have hh : (page2 (n + 1)).h x y = if y % 2 = 0 then (page2 n).h (x / 2) (y / 2) else
          (st (page2 n) (x / 2) (y / 2)).r 0 0 + (st (page2 n) (x / 2) (y / 2)).p 1 0 + ((x % 2 : ℕ) : ZMod 2) * (st (page2 n) (x / 2) (y / 2)).p 0 0 := by
        split_ifs with h0
        · have := h_step_zero he (page2 n) (x / 2) (y / 2)
          rw [digits_eq] at this
          conv_lhs => rw [page2, levels_succ, ← digits_eq 2 y, h0, add_zero]
          exact this
        · have := h_step_pos he hf h0 (page2 n) (x / 2) (y / 2)
          rw [digits_eq, digits_eq, T_st] at this
          rw [page2, levels_succ]
          refine this.trans ?_
          push_cast; ring
      rw [hv, hh]
      simp only [gC, sC]
      exact congrArg₂ List.cons rfl (congrArg₂ List.cons rfl a)
    rw [key, i, sC_cast _ _ he _ hf, state, kid_eq he hf (state_lt _ _ _)]
    have hl : (sC (x % 2) (y % 2) (dec 2 8 (state n (x / 2) (y / 2)))).length = 8 := by
      interval_cases x % 2 <;> interval_cases y % 2 <;> rfl
    have := dec_enc (m := 2) (by norm_num) (sC (x % 2) (y % 2) (dec 2 8 (state n (x / 2) (y / 2))))
    rw [hl] at this
    rw [this, List.map_map]
    exact List.map_congr_left fun a _ => (ZMod.natCast_mod a 2).symm

theorem cast_zero_iff {a : ℕ} : ((a % 2 : ℕ) : ZMod 2) = 0 ↔ a % 2 = 0 := by
  rw [ZMod.natCast_eq_zero_iff]; omega

theorem white_iff {n x y : ℕ} (hin : Inside 2 n 0 0 x y) : White n x y ↔ state n x y < 4 := by
  have h := state_spec n x y hin
  have hlt := state_lt n x y
  generalize state n x y = s at h hlt ⊢
  simp only [gC, dec, List.map_cons, List.cons.injEq] at h
  obtain ⟨-, -, p00, p01, p10, p11, r00, r01, -⟩ := h
  constructor
  · intro hw
    have z := hw.zero
    simp only [g2, List.cons.injEq] at z
    obtain ⟨z0, z1, z2, z3, z4, z5, -⟩ := z
    have a0 := cast_zero_iff.1 (p00.symm.trans z0); have a1 := cast_zero_iff.1 (p01.symm.trans z1)
    have a2 := cast_zero_iff.1 (p10.symm.trans z2); have a3 := cast_zero_iff.1 (p11.symm.trans z3)
    have a4 := cast_zero_iff.1 (r00.symm.trans z4); have a5 := cast_zero_iff.1 (r01.symm.trans z5)
    omega
  · intro hs
    refine ⟨hin, persistence le_rfl (by decide) ?_⟩
    have c1 := p00.trans (cast_zero_iff.2 (by omega)); have c2 := p01.trans (cast_zero_iff.2 (by omega))
    have c3 := p10.trans (cast_zero_iff.2 (by omega)); have c4 := p11.trans (cast_zero_iff.2 (by omega))
    have c5 := r00.trans (cast_zero_iff.2 (by omega)); have c6 := r01.trans (cast_zero_iff.2 (by omega))
    exact Tally.ext c1 c5 c3 c2 c6 c4

theorem v_iff {n x y : ℕ} (hin : Inside 2 n 0 0 x y) : (page2 n).v x y = 0 ↔ state n x y % 2 = 0 := by
  have h := state_spec n x y hin
  simp only [gC, dec, List.map_cons, List.cons.injEq] at h
  rw [h.1, cast_zero_iff]
theorem h_iff {n x y : ℕ} (hin : Inside 2 n 0 0 x y) : (page2 n).h x y = 0 ↔ state n x y / 2 % 2 = 0 := by
  have h := state_spec n x y hin
  simp only [gC, dec, List.map_cons, List.cons.injEq] at h
  rw [h.2.1, cast_zero_iff]

theorem inside_iff {n x y : ℕ} : Inside 2 n 0 0 x y ↔ x < 2 ^ n ∧ y < 2 ^ n := by
  have : 0 < 2 ^ n := by positivity
  simp [Inside, Nat.div_eq_zero_iff]

/-! ### States that never lead to a white cell along a side -/

/-- `t` is closed under the two parts at a side and has no white state. -/
def shut (t : T) (a b c d : ℕ) : Bool := t.all fun s => Nat.ble 4 s && (t.mem (kid a b s) && t.mem (kid c d s))
theorem shutR : shut neverR 1 0 1 1 = true := by decide +kernel
theorem shutL : shut neverL 0 0 0 1 = true := by decide +kernel
theorem shutB : shut neverB 0 1 1 1 = true := by decide +kernel
theorem shutT : shut neverT 0 0 1 0 = true := by decide +kernel
theorem shut_ge {t : T} {a b c d s : ℕ} (h : shut t a b c d = true) (hs : t.mem s = true) : 4 ≤ s := by
  have := T.of_all h hs; simp only [Bool.and_eq_true] at this; exact Nat.le_of_ble_eq_true this.1
theorem shut_kid {t : T} {a b c d s : ℕ} (h : shut t a b c d = true) (hs : t.mem s = true) : t.mem (kid a b s) = true ∧ t.mem (kid c d s) = true := by
  have := T.of_all h hs; simp only [Bool.and_eq_true] at this; exact this.2

/-! ### Neighbourhoods -/

/-- The cell with shifted coordinates `(A-2, B-2)`, raised by `256`, or `0` outside the page. -/
def opt (n A B : ℕ) : ℕ := if 2 ≤ A ∧ A < 2 ^ n + 2 ∧ 2 ≤ B ∧ B < 2 ^ n + 2 then 256 + state n (A - 2) (B - 2) else 0
def kopt (e f c : ℕ) : ℕ := bif Nat.beq c 0 then 0 else 256 + kid e f (c - 256)

theorem opt_succ (n A B : ℕ) : opt (n + 1) A B = kopt (A % 2) (B % 2) (opt n (A / 2 + 1) (B / 2 + 1)) := by
  have hp : 2 ^ (n + 1) = 2 * 2 ^ n := by ring
  by_cases h : 2 ≤ A ∧ A < 2 ^ (n + 1) + 2 ∧ 2 ≤ B ∧ B < 2 ^ (n + 1) + 2
  · have h' : 2 ≤ A / 2 + 1 ∧ A / 2 + 1 < 2 ^ n + 2 ∧ 2 ≤ B / 2 + 1 ∧ B / 2 + 1 < 2 ^ n + 2 := by omega
    rw [opt, opt, if_pos h, if_pos h', kopt]
    have : Nat.beq (256 + state n (A / 2 + 1 - 2) (B / 2 + 1 - 2)) 0 = false := by
      cases hb : Nat.beq (256 + state n (A / 2 + 1 - 2) (B / 2 + 1 - 2)) 0 with
      | false => rfl
      | true => have := Nat.eq_of_beq_eq_true hb; omega
    rw [this, cond_false, Nat.add_sub_cancel_left, state, show (A - 2) % 2 = A % 2 by omega, show (B - 2) % 2 = B % 2 by omega,
      show (A - 2) / 2 = A / 2 + 1 - 2 by omega, show (B - 2) / 2 = B / 2 + 1 - 2 by omega]
  · have h' : ¬ (2 ≤ A / 2 + 1 ∧ A / 2 + 1 < 2 ^ n + 2 ∧ 2 ≤ B / 2 + 1 ∧ B / 2 + 1 < 2 ^ n + 2) := by omega
    rw [opt, opt, if_neg h, if_neg h']; rfl

/-- The nine cells around `(x,y)`. -/
def win (n x y : ℕ) : List ℕ := [opt n (x+1) (y+1), opt n (x+1) (y+2), opt n (x+1) (y+3), opt n (x+2) (y+1), opt n (x+2) (y+2), opt n (x+2) (y+3),
  opt n (x+3) (y+1), opt n (x+3) (y+2), opt n (x+3) (y+3)]
/-- The `6 × 6` parts of nine cells. -/
def sub (l : List ℕ) (I J : ℕ) : ℕ := kopt (I % 2) (J % 2) (l.getD (3 * (I / 2) + J / 2) 0)
def wkid (e f : ℕ) (l : List ℕ) : List ℕ := [sub l (e+1) (f+1), sub l (e+1) (f+2), sub l (e+1) (f+3), sub l (e+2) (f+1), sub l (e+2) (f+2), sub l (e+2) (f+3),
  sub l (e+3) (f+1), sub l (e+3) (f+2), sub l (e+3) (f+3)]

theorem sub_win (n x y I J : ℕ) (hI : I < 6) (hJ : J < 6) : opt (n + 1) (2 * x + I) (2 * y + J) = sub (win n x y) I J := by
  rw [opt_succ, sub, show (2 * x + I) % 2 = I % 2 by omega, show (2 * y + J) % 2 = J % 2 by omega,
    show (2 * x + I) / 2 + 1 = x + I / 2 + 1 by omega, show (2 * y + J) / 2 + 1 = y + J / 2 + 1 by omega]
  have a : I / 2 < 3 := by omega
  have b : J / 2 < 3 := by omega
  congr 1
  interval_cases I / 2 <;> interval_cases J / 2 <;> rfl

theorem win_succ (n x y : ℕ) {e f : ℕ} (he : e < 2) (hf : f < 2) : win (n + 1) (2 * x + e) (2 * y + f) = wkid e f (win n x y) := by
  simp only [win, wkid, add_assoc]
  rw [sub_win _ _ _ _ _ (by omega) (by omega), sub_win _ _ _ _ _ (by omega) (by omega), sub_win _ _ _ _ _ (by omega) (by omega),
    sub_win _ _ _ _ _ (by omega) (by omega), sub_win _ _ _ _ _ (by omega) (by omega), sub_win _ _ _ _ _ (by omega) (by omega),
    sub_win _ _ _ _ _ (by omega) (by omega), sub_win _ _ _ _ _ (by omega) (by omega), sub_win _ _ _ _ _ (by omega) (by omega)]
  rfl

theorem opt_lt (n A B : ℕ) : opt n A B < 512 := by rw [opt]; split_ifs; have := state_lt n (A - 2) (B - 2); omega; norm_num
theorem dec_win (n x y : ℕ) : dec 512 9 (enc 512 (win n x y)) = win n x y := by
  have := dec_enc (m := 512) (by norm_num) (win n x y)
  rw [show (win n x y).length = 9 from rfl] at this
  rw [this, win]; simp only [List.map_cons, List.map_nil, Nat.mod_eq_of_lt (opt_lt _ _ _)]

/-! ### Rectangles of white cells with closed sides -/

/-- `o` gives the cells by shifted coordinates.  The cells `(X+1+i, Y+1+j)`, `i < w`, `j < h`, are white, the sides between them are not drawn, and
each outer side is the edge of the page, drawn, or next to a cell that never leads to a white cell along it. -/
def good (o : ℕ → ℕ → ℕ) (X Y w h : ℕ) : Bool :=
  (List.range w).all (fun i => (List.range h).all fun j =>
    (Nat.ble 256 (o (X+1+i) (Y+1+j)) && Nat.blt (o (X+1+i) (Y+1+j)) 260) &&
    ((Nat.beq i 0 || Nat.beq (o (X+1+i) (Y+1+j) % 2) 0) && (Nat.beq j 0 || Nat.beq (o (X+1+i) (Y+1+j) / 2 % 2) 0))) &&
  ((List.range h).all (fun j => (Nat.beq (o (X+1) (Y+1+j) % 2) 1 || neverR.mem (o X (Y+1+j) - 256)) &&
      (Nat.beq (o (X+1+w) (Y+1+j)) 0 || (Nat.beq (o (X+1+w) (Y+1+j) % 2) 1 || neverL.mem (o (X+1+w) (Y+1+j) - 256)))) &&
   (List.range w).all (fun i => (Nat.beq (o (X+1+i) (Y+1) / 2 % 2) 1 || neverB.mem (o (X+1+i) Y - 256)) &&
      (Nat.beq (o (X+1+i) (Y+1+h)) 0 || (Nat.beq (o (X+1+i) (Y+1+h) / 2 % 2) 1 || neverT.mem (o (X+1+i) (Y+1+h) - 256)))))

/-- A white part of a cell that is not white lies in such a rectangle; `a,b` place the part in it. -/
def found (o : ℕ → ℕ → ℕ) (e f : ℕ) : Bool :=
  (good o (e+1) (f+1) 1 1 || ((good o (e+1) (f+1) 1 2 || good o (e+1) f 1 2) ||
    (good o (e+1) (f+1) 2 2 || (good o (e+1) f 2 2 || (good o e (f+1) 2 2 || good o e f 2 2)))))

end Blocks
