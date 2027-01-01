import Pairing
open Six Reach
namespace Bit
noncomputable section

def pass (s : S) := ∃ i, (1:ℝ)/2 ≤ ‖s i‖
open Classical in
def count (s : S) : ℕ → ℕ
  | 0 => if pass s then 1 else 0
  | n+1 => count (A false s) n + count (A true s) n

theorem terminal (s : S) (i : ℕ) (h : (1:ℝ)/2 ≤ ‖s i‖) : count s 0 = 1 := by
  simp [count,show pass s from ⟨i,h⟩]

theorem both (a b : S) (h : lead (a-b)) (n : ℕ) : 2^n ≤ count a n + count b n := by
  induction n generalizing a b with
  | zero =>
    have H : (1:ℝ)/2 ≤ max ‖a 2‖ ‖b 2‖ := by
      rw [← h.2.1,Pi.sub_apply,sub_eq_add_neg]
      exact (Padic.nonarchimedean _ _).trans (by rw [norm_neg])
    rcases le_max_iff.mp H with u|u
    · rw [terminal _ _ u]; omega
    · rw [terminal _ _ u]; omega
  | succ n ih =>
    have U (e : Bool) := ih (A e a) (A e b) (by rw [actionSub]; exact preserve _ h e)
    rw [count,count,pow_succ]
    have := U true
    have := U false
    omega

theorem fromTwo (s : S) (hz : normalized s) (h : supB s 1) (hu : ‖s 2‖=1) (n : ℕ) :
    2^n ≤ 2*count s n := by
  cases n with
  | zero => rw [terminal s 2 (by rw [hu];norm_num)]; decide
  | succ n =>
    rw [count,pow_succ]
    have := both _ _ (difference s hz h hu) n
    omega

theorem oneDimension (s : S) (hz : normalized s) (h : supB s 1)
    (m : ℕ) (hm : 2 ≤ m) (hu : ‖s m‖=1) (n : ℕ) : 2^n ≤ 2*count s n := by
  induction n generalizing s m with
  | zero => rw [terminal s m (by rw [hu]; norm_num)]; decide
  | succ n ih =>
    by_cases u : ‖s 2‖=1
    · exact fromTwo s hz h u _
    have next (e : Bool) : 2^n ≤ 2*count (A e s) n := by
      by_cases hi : m=3
      · subst m
        apply fromTwo _ (normA _ _) (nonexp _ _ h _)
        rw [second s hz,add_comm]
        have z : ‖s 2‖ < 1 := lt_of_le_of_ne (h 2) u
        exact (protect _ _ ‖s 2‖ (by rw [add_sub_cancel_left,norm_mul,odd,one_mul])
          (by rwa [hu])).trans hu
      have hh : 4 ≤ m := by
        by_contra! bad
        have : m=2 := by omega
        exact u (this ▸ hu)
      apply ih _ (normA _ _) (nonexp _ _ h _) (m-1) (by omega)
      have p := qShift e s 1 (by norm_num) h (m-1) (by omega)
      rw [Nat.sub_add_cancel (by omega : 1 ≤ m)] at p
      exact (protect _ _ _ p (by rw [hu]; norm_num)).trans hu
    rw [count,pow_succ]
    have := next true
    have := next false
    omega

end
end Bit
