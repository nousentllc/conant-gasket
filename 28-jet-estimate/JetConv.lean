import JetIdeal
open Reach ReachBudget Six Escape Mult Fast
namespace Jet
noncomputable section
set_option maxHeartbeats 800000

theorem crossBound (k i : Grid) (t : ℕ) (h : t ≤ cross k i) :
    ‖convEntry tau k i‖ ≤ dy t := by
  rw [convEntry]
  split
  · rw [norm_mul,norm_pow,normTwo]
    exact (mul_le_of_le_one_left (by positivity) ((coord _ _).trans unit)).trans
      (pow_le_pow_of_le_one (by norm_num) (by norm_num) h)
  · rw [norm_zero]; exact (dypos _).le

theorem convDown (k i : Grid) (h : i.1+14 ≤ (k.1-i.1-3)+(k.2-i.2-3) ∨
    i.1+14 ≤ cross k i) :
    ‖convEntry tau k i‖ ≤ dy (i.1+14) := by
  rcases h with h|h
  · apply (convLe _ _ _).trans
    exact (decays (k-i)).trans (pow_le_pow_of_le_one (by norm_num) (by norm_num) h)
  · exact crossBound _ _ _ h

theorem crossArith (n i : ℕ) (hn : 22 ≤ n) (hi : i < n) (p : i ≠ 0) :
    21 ≤ i*(n-i) := by
  have t := Nat.zero_le ((i-1)*(n-i-1))
  have e : n-i-1+1=n-i := by omega
  have g : i-1+1=i := by omega
  have f : i*(n-i) = (i-1)*(n-i-1)+(i-1)+(n-i-1)+1 := by
    calc
      _ = (i-1+1)*(n-i-1+1) := by rw [e,g]
      _ = _ := by ring
  omega

def jp (e : Bool) (x : F) := (tensor (J e) (P e)).op x
def conv (e : Bool) (x : F) := (convolution tau unit).op (jp e x)

theorem off (e : Bool) {x : F} {B : ℝ} (p : 0 ≤ B) (env : envelope x B)
    (k i : Grid) (h : ‖convEntry tau k i‖ ≤ dy (i.1+14)) :
    ‖convEntry tau k i * jp e x i‖ ≤ dy 13 * B := by
  rw [norm_mul]
  apply (mul_le_mul h (scaledJP e e x B p env i) (norm_nonneg _) (dypos _).le).trans
  rw [show dy (i.1+14) = dy 14 * dy i.1 by unfold dy; rw [← pow_add,add_comm 14],
    mul_assoc,cancelWeight]
  norm_num [dy]; linarith

theorem edgeEq (q k j : ℕ) (hj : j ≤ k) :
    convEntry tau (k,q) (j,q) = edgeCoeff k j := by
  rw [convEntry,ite_eq_left (show (j,q) ≤ (k,q) from ⟨hj,le_rfl⟩)]
  change tau (k-j,q-q) * 2^(j*(k-j)+q*(q-q)) = _
  simp [edgeCoeff]

theorem edgeUnit (k j : ℕ) (hj : j ≤ k) : ‖edgeCoeff k j‖ ≤ 1 := by
  rw [← edgeEq 0 k j hj]
  exact (convLe _ _ _).trans ((coord _ _).trans unit)

theorem colConv (e : Bool) {x : F} {B : ℝ} (p : 0 ≤ B) (env : envelope x B)
    (q k : ℕ) (hq : 23 ≤ q) (hk : k ≤ 6) :
    ‖conv e x (k,q) - extra false e (scaled false x q) k‖ ≤ dy 13 * B := by
  change ‖(convolution tau unit).run (jp e x) (k,q) - _‖ ≤ _
  simp only [Kernel.run,convolution,Finset.sum_product_right,extra,Bool.false_eq_true,↓reduceIte]
  rw [Finset.sum_range_succ,add_sub_assoc]
  have pos := mul_nonneg (dypos 13).le p
  apply (Padic.nonarchimedean _ _).trans
  apply max_le
  · apply sumBound _ _ _ pos
    intro i hi
    apply sumBound _ _ _ pos
    intro j hj
    have hi' := Finset.mem_range.mp hi
    have hj' := Finset.mem_range.mp hj
    apply off e p env
    apply convDown
    by_cases z : i=0
    · left; simp only; omega
    · right; have := crossArith q i (by omega) hi' z
      unfold cross; simp only; omega
  · rw [← Finset.sum_sub_distrib]
    apply sumBound _ _ _ pos
    intro j hj
    have hj' := Nat.le_of_lt_succ (Finset.mem_range.mp hj)
    rw [edgeEq q k j hj',← mul_sub,norm_mul]
    apply (mul_le_of_le_one_left (norm_nonneg _) (edgeUnit k j hj')).trans
    exact pLead false e (J e) p env q j hq (by omega)

theorem lastAxis (n k j : ℕ) (hj : j ≤ k) :
    convEntry tau (n+1,k) (n,j) = if j=k then 2^n else 0 := by
  rw [convEntry,ite_eq_left (show (n,j) ≤ (n+1,k) from ⟨by simp,hj⟩)]
  change tau (n+1-n,k-j) * 2^(n*(n+1-n)+j*(k-j)) = _
  rw [show n+1-n=1 by omega]
  split
  · subst j
    simp [axisScaled,eps1,tri]
  · obtain ⟨a,ha⟩ : ∃ a, k-j = a+1 := ⟨k-j-1,by omega⟩
    rw [ha]
    change sc (1,a+1)*_ = _
    rw [sc,linearX,zero_mul,zero_mul]

theorem rowConv (e : Bool) {x : F} {B : ℝ} (p : 0 ≤ B) (env : envelope x B)
    (n k : ℕ) (hn : 22 ≤ n) (hk : k ≤ 6) :
    ‖conv e x (n+1,k) - extra true e (scaled true x (n+1)) k‖ ≤ dy 13 * B := by
  change ‖(convolution tau unit).run (jp e x) (n+1,k) - _‖ ≤ _
  simp only [Kernel.run,convolution,Finset.sum_product,extra,↓reduceIte]
  rw [Finset.sum_range_succ,Finset.sum_range_succ]
  have z (j : ℕ) : convEntry tau (n+1,k) (n+1,j) = 0 := by
    rw [convEntry]
    split
    · change tau (n+1-(n+1),k-j)*_ = _
      rw [Nat.sub_self,divX,zero_mul]
    · rfl
  simp only [z,zero_mul,Finset.sum_const_zero,add_zero]
  rw [add_sub_assoc]
  have pos := mul_nonneg (dypos 13).le p
  apply (Padic.nonarchimedean _ _).trans
  apply max_le
  · apply sumBound _ _ _ pos
    intro i hi
    apply sumBound _ _ _ pos
    intro j _
    have hi' := Finset.mem_range.mp hi
    apply off e p env
    apply convDown
    by_cases a : i=0
    · left; simp only; omega
    · right; have := crossArith n i hn hi' a
      simp only [cross,show n+1-i=n-i+1 by omega,Nat.mul_add,Nat.mul_one]
      omega
  · rw [Finset.sum_eq_single k]
    · rw [lastAxis n k k le_rfl,ite_eq_left rfl]
      apply (jLead true e (P e) p env n k hn hk).trans
      exact mul_le_mul_of_nonneg_right (by norm_num [dy]) p
    · intro j hj h
      rw [lastAxis n k j (Nat.le_of_lt_succ (Finset.mem_range.mp hj)),ite_eq_right h,zero_mul]
    · simp

theorem localForce (r e : Bool) {x : F} {B : ℝ} (p : 0 ≤ B) (env : envelope x B)
    (q k : ℕ) (hq : 23 ≤ q) (hk : k ≤ 6) :
    ‖slice r (leak e e x) q k - force r e (scaled r x q) k‖ ≤ dy 13*B := by
  have b := pLead r e (P e) p env q k hq hk
  cases r
  · exact nearby b (colConv e p env q k hq hk)
  · obtain ⟨n,rfl⟩ : ∃ n, q=n+1 := ⟨q-1,by omega⟩
    exact nearby b (rowConv e p env n k (by omega) hk)
end
end Jet
