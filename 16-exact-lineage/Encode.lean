import GridCounts
import Census
noncomputable section
namespace Atlas
def digit (j i : ℕ) : ℕ := if i=j then 1 else 0

structure Measure (A : (ℕ → ℕ) → ℕ) : Prop where
  add : ∀ f g, A (fun i => f i + g i) = A f + A g
  mul : ∀ a f, A (fun i => a*f i) = a * A f
  le : ∀ f g, (∀ i, f i ≤ g i) → A f ≤ A g

theorem splitDigit (j i : ℕ) :
    radix i = (if i < j then radix i else 0) + radix j * (digit j i +
      2^56 * (if j < i then radix (i-(j+1)) else 0)) := by
  rcases lt_trichotomy i j with a|a|a
  · simp [digit,a,a.ne,not_lt_of_ge a.le]
  · subst i; simp [digit]
  · simp only [digit,ite_eq_right (not_lt_of_ge a.le),ite_eq_right a.ne',ite_eq_left a,zero_add,
      radix,← pow_add]
    congr 1; omega

theorem decode {A : (ℕ → ℕ) → ℕ} (m : Measure A) (h : A (fun _ => 1) < 2^56) (j : ℕ) :
    amount (A radix) j = A (digit j) := by
  let l (i : ℕ) := if i < j then radix i else 0
  let r (i : ℕ) := if j < i then radix (i-(j+1)) else 0
  have low : A l < radix j := by
    cases j with
    | zero =>
      have t : l = fun _ => 0*1 := by funext; simp [l]
      rw [t,m.mul]; simp [radix]
    | succ j =>
      have u := m.le l (fun _ => radix j * 1) (by
        intro i
        dsimp [l]
        split
        · rw [mul_one]; exact Nat.pow_le_pow_right (by decide) (by omega)
        · exact Nat.zero_le _)
      rw [m.mul] at u
      exact lt_of_le_of_lt u (by
        rw [radix,radix,Nat.mul_succ,pow_add]
        exact Nat.mul_lt_mul_of_pos_left h (by positivity))
  have z : A (digit j) < 2^56 :=
    lt_of_le_of_lt (m.le _ _ (fun i => by simp [digit]; split <;> decide)) h
  have eq : A radix = A l + radix j * (A (digit j) + 2^56*A r) := by
    conv => lhs; rw [show radix = fun i => l i + radix j * (digit j i + 2^56*r i) from funext (splitDigit j)]
    rw [m.add,m.mul,m.add,m.mul]
  rw [amount,get,Nat.and_two_pow_sub_one_eq_mod,Nat.shiftRight_eq_div_pow,eq]
  change (A l + radix j * _)/radix j % _ = _
  rw [Nat.add_mul_div_left _ _ (show 0 < radix j by unfold radix; positivity),Nat.div_eq_of_lt low,
    zero_add,Nat.add_mul_mod_self_left,Nat.mod_eq_of_lt z]

def ballot (v : ℕ) (f : ℕ → List ℕ) (x : ℕ → ℕ) :=
  ((List.range 367).map (fun i => amount v i * ((f i).map x).sum)).sum

theorem ballotMeasure (v : ℕ) (f : ℕ → List ℕ) : Measure (ballot v f) := by
  constructor
  · intro x y
    unfold ballot
    induction List.range 367 with
    | nil => simp
    | cons a l ih =>
      have h : ((f a).map (fun i => x i + y i)).sum = ((f a).map x).sum + ((f a).map y).sum := by
        induction f a with
        | nil => simp
        | cons b k t => simp only [List.map_cons,List.sum_cons,t]; omega
      simp only [List.map_cons,List.sum_cons,h,ih,mul_add]; omega
  · intro k x
    unfold ballot
    induction List.range 367 with
    | nil => simp
    | cons a l ih =>
      have h : ((f a).map (fun i => k * x i)).sum = k * ((f a).map x).sum := by
        induction f a with
        | nil => simp
        | cons b z t => simp only [List.map_cons,List.sum_cons,t,mul_add]
      simp only [List.map_cons,List.sum_cons,h,ih]; ring
  · intro x y h
    exact List.sum_le_sum fun _ _ => Nat.mul_le_mul_left _ (List.sum_le_sum fun i _ => h i)
end Atlas
