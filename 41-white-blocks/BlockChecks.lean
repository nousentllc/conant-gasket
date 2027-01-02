import BlockStates
/-! # The neighbourhoods are closed, and new white cells lie in rectangles with closed sides -/
set_option linter.all false
set_option linter.deprecated false
set_option maxRecDepth 100000
namespace Blocks
open Conant Finset Fate

/-- **The list of `1737` neighbourhoods is closed.** -/
theorem closedN : (TN.all fun k => TN.mem (enc 512 (wkid 0 0 (dec 512 9 k))) && (TN.mem (enc 512 (wkid 0 1 (dec 512 9 k)))
    && (TN.mem (enc 512 (wkid 1 0 (dec 512 9 k))) && TN.mem (enc 512 (wkid 1 1 (dec 512 9 k)))))) = true := by decide +kernel
theorem rootN : TN.mem (enc 512 [0,0,0,0,327,0,0,0,0]) = true := by decide +kernel

theorem has_win : ∀ n x y, x < 2 ^ n → y < 2 ^ n → TN.mem (enc 512 (win n x y)) = true := by
  intro n
  induction n with
  | zero => intro x y hx hy; obtain rfl : x = 0 := by omega
            obtain rfl : y = 0 := by omega
            exact rootN
  | succ n ih =>
    intro x y hx hy
    rw [pow_succ] at hx hy
    have i := T.of_all closedN (ih (x / 2) (y / 2) (by omega) (by omega))
    simp only [Bool.and_eq_true, dec_win] at i
    have he : x % 2 < 2 := Nat.mod_lt x (by norm_num)
    have hf : y % 2 < 2 := Nat.mod_lt y (by norm_num)
    rw [← digits_eq 2 x, ← digits_eq 2 y, win_succ n (x / 2) (y / 2) he hf]
    interval_cases x % 2 <;> interval_cases y % 2
    exacts [i.1, i.2.1, i.2.2.1, i.2.2.2]

/-- **The check**: in each neighbourhood with a centre that is not white, every white part of the centre is in such a rectangle. -/
theorem newborn : (TN.all fun k => Nat.blt ((dec 512 9 k).getD 4 0) 260 || ([(0,0),(0,1),(1,0),(1,1)].all fun d =>
    Nat.ble 260 (sub (dec 512 9 k) (d.1+2) (d.2+2)) || found (sub (dec 512 9 k)) d.1 d.2)) = true := by decide +kernel
end Blocks
