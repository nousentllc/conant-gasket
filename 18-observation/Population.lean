import Delay
import Score
namespace Fold
def silentCount (n : Nat) (xs : List State) : Int :=
  (xs.map (fun s => if s = S n then (1:Int) else 0)).sum
def readings (xs : List State) (w : Bits) : Int := (xs.map (ct w)).sum
def totalValue (n : Nat) (xs : List State) : Int := (xs.map (value (n+4))).sum

theorem observed (n : Nat) (xs : List State) :
    totalValue n xs = (2:Int)^(n+4)*xs.length + readings xs (Z (n+4)) - readings xs (Z (n+5)) := by
  induction xs with
  | nil => simp [totalValue,readings]
  | cons a xs ih =>
    simp only [totalValue,readings,List.map_cons,List.sum_cons,List.length_cons,Int.natCast_add,
      Int.natCast_one,value] at *
    grind

theorem rangeTotal (n : Nat) (xs : List State)
    (ok : ∀ s ∈ xs, s.1.length = n+4 ∧ s.2.length = n+4) :
    let r := (xs.length:Int) - silentCount n xs
    4*r ≤ totalValue n xs ∧ totalValue n xs ≤ ((2:Int)^(n+4)+4)*r := by
  induction xs with
  | nil => simp [silentCount,totalValue]
  | cons s xs ih =>
    specialize ih (fun t h => ok t (List.mem_cons_of_mem _ h))
    obtain ⟨x,y⟩ := ok s (by simp)
    simp only [totalValue,silentCount,List.map_cons,List.sum_cons,List.length_cons,
      Int.natCast_add,Int.natCast_one] at *
    by_cases e : s = S n
    · rw [ite_eq_left e,e,scoreSilent]
      grind
    · rw [ite_eq_right e]
      have r := scoreBounds (n+2) s x y e
      grind

theorem singleUpper (n : Nat) (p q : List State)
    (op : ∀ s ∈ p, s.1.length = n+4 ∧ s.2.length = n+4)
    (oq : ∀ s ∈ q, s.1.length = n+4 ∧ s.2.length = n+4)
    (sz : p.length = q.length) (laws : ∀ w, readings p w = readings q w) :
    ((2:Int)^(n+2)+1)*(silentCount n p - silentCount n q) ≤
      (2:Int)^(n+2)*p.length := by
  have same : totalValue n p = totalValue n q := by
    rw [observed,observed,sz,laws,laws]
  have pmax := (rangeTotal n p op).2
  have qmin := (rangeTotal n q oq).1
  have nonneg : 0 ≤ silentCount n q := by
    clear oq sz laws same qmin
    induction q with
    | nil => simp [silentCount]
    | cons s t ih =>
      simp only [silentCount,List.map_cons,List.sum_cons] at *
      split <;> omega
  have a : 0 < (2:Int)^(n+2) := Int.pow_pos (by decide)
  have z := Int.mul_nonneg (Int.le_of_lt a) nonneg
  rw [show (2:Int)^(n+4) = (2:Int)^(n+2)*2*2 by rw [Int.pow_succ,Int.pow_succ]] at pmax
  rw [sz] at pmax ⊢
  grind
end Fold
