import Modulus
namespace Ladder

-- E h is a binary tower with h exponential operations, starting from 1.
def tower : ℕ → ℕ
  | 0 => 1
  | h+1 => 2^(tower h)

def bits (k : ℕ) := ((k+1)*2)*((k+2)^2)

theorem bitFloor (k : ℕ) : k+1 ≤ bits k := by
  unfold bits
  have h : 1 ≤ (k+2)^2 := Nat.one_le_pow _ _ (by omega)
  exact le_trans (by omega : k+1 ≤ (k+1)*2) (Nat.le_mul_of_pos_right _ h)

theorem upperBits (k d : ℕ) (hd : d = 2^bits k) :
    let m := max (k+1) (floorIndex (waitSteps d))
    bits m + 5 ≤ 2^(2^(bits k+5)) := by
  let t := waitSteps d
  let m := max (k+1) (floorIndex t)
  have kd : k+1 < d := (bitFloor k).trans_lt (by rw [hd]; exact Nat.lt_two_pow_self)
  have pd : 1 ≤ d := by omega
  have td : d ≤ t := Nat.le_mul_of_pos_left _ (by positivity)
  have four : 4 ≤ t := le_trans (Nat.pow_le_pow_right (by decide : 0 < 4) pd)
    (Nat.le_mul_of_pos_right _ pd)
  have up : t ≤ 2^(3*d) := by
    change 4^d*d ≤ _
    rw [show 3*d = 2*d+d by omega,pow_add,pow_mul]
    exact Nat.mul_le_mul_left _ (show d < 2^d from Nat.lt_two_pow_self).le
  have bound : m+2 ≤ 2^(8*d) := by
    have hm : m+2 ≤ 4*t^2 := by
      unfold m floorIndex
      rw [max_eq_right (by nlinarith : k+1 ≤ t+t*t+1+6)]
      nlinarith
    refine hm.trans ((Nat.mul_le_mul_left 4 (Nat.pow_le_pow_left up 2)).trans ?_)
    rw [← pow_mul,show 4 = (2:ℕ)^2 by decide,← pow_add]
    exact Nat.pow_le_pow_right (by decide) (by omega)
  have q : bits m + 5 ≤ 4*(m+2)^3 := by
    unfold bits
    nlinarith [Nat.zero_le (m^3)]
  refine q.trans ((Nat.mul_le_mul_left 4 (Nat.pow_le_pow_left bound 3)).trans ?_)
  rw [← pow_mul,show 4 = (2:ℕ)^2 by decide,← pow_add,pow_add 2 (bits k),← hd]
  exact Nat.pow_le_pow_right (by decide) (by omega)

theorem towerCheck (d : ℕ → ℕ) (hd : ∀ k, d k = ((2^(k+1))^2)^((k+2)^2)) (j : ℕ) :
    bits (checkpoints d j) + 5 ≤ tower (2*j+3) := by
  induction j with
  | zero => rw [checkpoints]; decide
  | succ j ih =>
    let k := checkpoints d j
    have h : d k = 2^bits k := by rw [hd,bits,pow_mul 2 ((k+1)*2),pow_mul 2 (k+1)]
    rw [checkpoints,show 2*(j+1)+3 = 2*j+3+1+1 by omega,tower,tower]
    exact (upperBits k _ h).trans (Nat.pow_le_pow_right (by decide)
      (Nat.pow_le_pow_right (by decide) ih))

theorem towerIndex (d : ℕ → ℕ) (hd : ∀ k, d k = ((2^(k+1))^2)^((k+2)^2)) (j k : ℕ)
    (h : tower (2*j+3) ≤ k) : checkpoints d j ≤ k := by
  have a := towerCheck d hd j
  have b := bitFloor (checkpoints d j)
  omega
end Ladder
