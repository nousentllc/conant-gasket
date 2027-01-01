import Formula
import Truncate
open Six Reach ReachBudget Mult Escape
namespace Cal
noncomputable section

theorem totalEq (f : ℕ → ℤ) (n : ℕ) :
    total f n = ∑ i ∈ Finset.range n, f i := by
  induction n with
  | zero => simp [total]
  | succ n ih => rw [total,ih,Finset.sum_range_succ]

theorem polyEq (e i k : ℕ) : polyI e i k = ↑(poly e i k) := by
  rw [polyI,totalEq,poly,Nat.cast_sum]
  apply Finset.sum_congr rfl
  intro a _
  split <;> simp

theorem jEq (e : Bool) (k i : ℕ) : j e k i = (ji e k i : K) := by
  simp only [ji,j,polyEq,apply_ite (Int.cast : ℤ → K)]
  split_ifs <;> simp

theorem pEq (e : Bool) (k i : ℕ) : pull e k i = (pi e k i : K) := by
  unfold pi pull
  split <;> simp [polyEq]

def Near (a : K) (z : ℤ) : Prop := ‖a - (z:K)‖ ≤ dy 3
theorem add {a b : K} {u v : ℤ} (ha : Near a u) (hb : Near b v) :
    Near (a+b) (u+v) := by
  unfold Near
  rw [Int.cast_add,add_sub_add_comm]
  exact (Padic.nonarchimedean _ _).trans (max_le ha hb)
theorem minus {a b : K} {u v : ℤ} (ha : Near a u) (hb : Near b v) :
    Near (a-b) (u-v) := by
  unfold Near
  rw [Int.cast_sub,sub_sub_sub_comm]
  exact subB ha hb
theorem smulI (r : ℤ) {a : K} {u : ℤ} (h : Near a u) : Near (↑r*a) (r*u) := by
  unfold Near
  rw [Int.cast_mul,← mul_sub,norm_mul]
  exact (mul_le_of_le_one_left (norm_nonneg _) (Padic.norm_int_le_one (p:=2) r)).trans h

theorem residue {a : K} {u v : ℤ} (h : Near a u) (hz : (u-v)%8 = 0) : Near a v := by
  apply combine a (u:K) (v:K) _ h
  obtain ⟨m,hm⟩ := Int.dvd_of_emod_eq_zero hz
  rw [← Int.cast_sub,hm,Int.cast_mul,Int.cast_ofNat,show (8:K)=2^3 by norm_num,
    norm_mul,norm_pow,normTwo]
  exact mul_le_of_le_one_right (by norm_num) (Padic.norm_int_le_one (p:=2) m)

theorem nearSum (n : ℕ) (f : ℕ → K) (g : ℕ → ℤ)
    (h : ∀ i < n, Near (f i) (g i)) :
    Near (∑ i ∈ Finset.range n, f i) (total g n) := by
  unfold Near
  rw [totalEq,Int.cast_sum,← Finset.sum_sub_distrib]
  exact sumBound _ _ _ (dypos _).le (fun i hi => h i (Finset.mem_range.mp hi))

def Tracks (x : F) (m : Matrix) : Prop := ∀ i j, Near (x (i,j)) (m i j)
def Fit (x : F) (v : Residue.V) := closed8 x ∧ Tracks x (readV v)
theorem complete (x : F) (v : Residue.V) (hx : closed8 x)
    (h : ∀ i j, i < 6 → j < 6 → Near (x (i,j)) (readV v i j)) :
    Fit x v := by
  refine ⟨hx,?_⟩
  intro i j
  by_cases inSq : i < 6 ∧ j < 6
  · exact h i j inSq.1 inSq.2
  · simp only [Near,readV,dite_eq_right inSq,Int.cast_zero,sub_zero]
    exact hx.2 (i,j) (by simp [rad]; omega)
end
end Cal
