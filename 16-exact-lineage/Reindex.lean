import Push
import RealBits
open Real
noncomputable section
namespace Atlas
def binVector (s : Bool) (n : ℕ) := if s then collect (vector n) else vector n
def fullCount (s : Bool) (n j : ℕ) :=
  flow D1.spec (fun i => if readout D1.spec s i = j then (1:ℝ) else 0) n 0

theorem packCorrect (s : Bool) (n j : ℕ) (h : n ≤ 18) (hj : j < bins D1.spec s) :
    (amount (binVector s n) j : ℝ) = fullCount s n j := by
  let x i := digit j (readout D1.spec s i)
  have e : (fun i => (x i:ℝ)) = (fun i => if readout D1.spec s i = j then (1:ℝ) else 0) := by
    funext i; simp [x,digit]
  unfold fullCount
  rw [← e,← forwardDot n h]
  refine congrArg (Nat.cast : ℕ → ℝ) ?_
  cases s
  · have u : j < 367 := hj
    change amount (vector n) j = ∑ i ∈ Finset.range 367, amount (vector n) i * digit j i
    simp [digit,u]
  · let f := fun i => [grouping D1.g D1.ordered D1.free i]
    have u : ballot (vector n) f (fun _ => 1) < 2^56 := by
      have t := forwardDot n h (fun _ => 1)
      simp only [Nat.cast_one,totalFlow] at t
      have z : dot (vector n) (fun _ => 1) = 8^n := by exact_mod_cast t
      change dot (vector n) (fun _ => 1) < _
      rw [z]
      exact lt_of_le_of_lt (Nat.pow_le_pow_right (by decide) h) (by decide)
    change amount (combine D1.spec (vector n) f) j = _
    rw [combineDigit _ _ u]
    simp only [f,ballot,List.map_cons,List.map_nil,List.sum_cons,List.sum_nil,add_zero]
    rfl

theorem reorder (k : ℕ) (p : Sorter) (h : every (perm p k) k = true) (f : ℕ → ℝ) :
    (∑ j ∈ Finset.range k, f (col p.back j)) = ∑ j ∈ Finset.range k, f j := by
  have e (j : ℕ) (hj : j ∈ Finset.range k) :
      ((col p.ord j < k ∧ col p.back (col p.ord j) = j) ∧ col p.back j < k) ∧
        col p.ord (col p.back j) = j := by
    simpa only [perm,Bool.and_eq_true,decide_eq_true_eq,beq_iff_eq] using each h j (Finset.mem_range.mp hj)
  apply Finset.sum_bij (fun j _ => col p.back j)
  · exact fun i hi => Finset.mem_range.mpr (e i hi).1.2
  · intro a ha b hb eq
    exact (e a ha).2.symm.trans ((congrArg (col p.ord) eq).trans (e b hb).2)
  · exact fun i hi => ⟨_,Finset.mem_range.mpr (e i hi).1.1.1,(e i hi).1.1.2⟩
  · intros; rfl

def whole (s : Bool) (n : ℕ) :=
  (∑ j ∈ Finset.range (bins D1.spec s), negMulLog (fullCount s n j / 8^n)) / log 2

theorem trimZeros (l : List ℕ) (n : ℕ) (h : n ≤ 17) :
    hist ((l.filter (· > 0)).map (· * 8^(17-n))) (8^17) =
      (l.map (fun (i : ℕ) => negMulLog ((i:ℝ)/8^n))).sum / log 2 := by
  unfold hist
  congr 1
  induction l with
  | nil => simp
  | cons a l ih =>
    by_cases u : 0 < a
    · rw [List.filter_cons_of_pos (by simpa using u),List.map_cons,List.map_cons,List.sum_cons,
        List.map_cons,List.sum_cons,ih]
      congr 2
      rw [Nat.cast_mul,Nat.cast_pow,Nat.cast_ofNat]
      conv => lhs; rhs; rw [show 17 = (17-n)+n by omega,pow_add]
      field_simp
    · have z : a = 0 := by omega
      simp only [z,List.filter_cons,gt_iff_lt,lt_self_iff_false,decide_false,Bool.false_eq_true,
        ite_false,List.map_cons,List.sum_cons,Nat.cast_zero,zero_div,negMulLog_zero,zero_add,ih]

theorem readHist (s : Bool) (n : ℕ) (h : n ≤ 17) (p : Sorter)
    (a : every (perm p (bins D1.spec s)) (bins D1.spec s) = true) :
    hist (binsAt (binVector s n) (bins D1.spec s) n p) (8^17) = whole s n := by
  unfold binsAt whole
  rw [trimZeros _ _ h,List.map_map]
  let f := fun j => negMulLog ((amount (binVector s n) j : ℝ)/8^n)
  change (∑ j ∈ Finset.range (bins D1.spec s), f (col p.back j)) / _ = _
  rw [reorder _ _ a]
  congr 1
  exact Finset.sum_congr rfl (fun j hj => by
    dsimp only [f]; rw [packCorrect s n j (by omega) (Finset.mem_range.mp hj)])
end Atlas
