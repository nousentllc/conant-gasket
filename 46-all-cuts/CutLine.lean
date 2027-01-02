import CutPrice
/- One level only. Generalizes the kernel estimates from 23-decay/Shell
   and Projection to b = 4q+2, including the odd leading coefficient. -/
open Reach CutNorm
open Six hiding pair digit
namespace CutLine
noncomputable section

theorem small {a n r : ℕ} (hd : 2^n ∣ a) (h : r ≤ n) : ‖(a:K)‖ ≤ dy r := by
  obtain ⟨t,rfl⟩ := hd
  rw [Nat.mul_comm,Nat.cast_mul,Nat.cast_pow,Nat.cast_ofNat]
  exact Reach.dec _ _ _ h

theorem jDecay (q e k i r : ℕ) (hk : r+2 ≤ k) (hi : i ≤ k) :
    ‖(jRow q e).ent k i‖ ≤ dy r := by
  change ‖CutOps.matrix _ _ _‖ ≤ _
  rw [CutOps.matrixJ]
  rcases hi.eq_or_lt with h|h
  · subst i; exact small (AllCuts.diagonal _ _ _ _ _) (by omega)
  · exact small (AllCuts.lower _ _ _ _ _ _ h) (by omega)

theorem sDecay (q e k i r : ℕ) (hk : r+2 ≤ k) :
    ‖(sRow q e).ent k i‖ ≤ dy r := by
  by_cases hr : r = 0
  · subst r; simpa [dy] using (sRow q e).unit k i
  change ‖CutOps.matrix _ _ _‖ ≤ _
  rw [CutOps.matrixS]
  by_cases hi : i ≤ k
  · exact small (AllCuts.substitution _ _ _ _ k i (by omega) hi) (by omega)
  · rw [AllCuts.S,ite_eq_right hi,Nat.cast_zero,norm_zero]
    exact (dypos _).le

def u (q n : ℕ) : K := ((4*q+1 : ℕ) : K) * ((2*q+1 : ℕ) : K)^n

theorem lead (q e n : ℕ) : (jRow q e).ent n (n+1) = u q n := by
  change CutOps.matrix (CutOps.J q e) n (n+1) = _
  rw [CutOps.matrixJ,AllCuts.superdiag,Nat.cast_mul,Nat.cast_pow]; rfl

theorem ssSmall (q e f : ℕ) (x : F) (k : Grid) (r : ℕ) (hk : r+2 ≤ rad k) :
    ‖(pair (sRow q e) (sRow q f)).op x k‖ ≤ dy r * ‖x‖ := by
  apply smallKernel
  intro i
  apply productSmall ((sRow q e).unit k.1 i.1) ((sRow q f).unit k.2 i.2)
  rcases le_max_iff.mp hk with he|hf
  · exact Or.inl (sDecay q _ _ _ _ he)
  · exact Or.inr (sDecay q _ _ _ _ hf)

theorem jsSmall (q e f : ℕ) (x : F) (k : Grid) (r : ℕ) (hk : r+2 ≤ k.2) :
    ‖(pair (jRow q e) (sRow q f)).op x k‖ ≤ dy r * ‖x‖ := by
  apply smallKernel
  intro i
  exact productSmall ((jRow q e).unit k.1 i.1) ((sRow q f).unit k.2 i.2) (Or.inr (sDecay q _ _ _ _ hk))

theorem mixSmall (τ : F) (ht : ‖τ‖ ≤ 1) (hz : ∀ y, τ (0,y) = 0)
    (q e f : ℕ) (x : F) (k : Grid) (r L : ℕ) (h : tail τ L r)
    (hk : L+r+2 ≤ rad k) :
    ‖(convolution τ ht).op ((pair (jRow q e) (sRow q f)).op x) k‖ ≤ dy r * ‖x‖ := by
  let y := (pair (jRow q e) (sRow q f)).op x
  change ‖(convolution τ ht).run y k‖ ≤ _
  apply sumBound _ _ _ (mul_nonneg (dypos r).le (norm_nonneg _))
  intro i _
  change ‖convEntry τ k i * y i‖ ≤ _
  rw [norm_mul]
  by_cases hi : r+2 ≤ i.2
  · exact (mul_le_of_le_one_left (norm_nonneg _) ((convolution τ ht).unit k i)).trans
      (jsSmall q e f x i r hi)
  have hy : ‖y i‖ ≤ ‖x‖ := (coord y i).trans ((pair (jRow q e) (sRow q f)).contraction x)
  suffices hc : ‖convEntry τ k i‖ ≤ dy r from
    mul_le_mul hc hy (norm_nonneg _) (dypos r).le
  by_cases hd : L ≤ rad (k-i)
  · exact (convLe _ _ _).trans (h _ hd)
  change ¬ L ≤ max (k.1-i.1) (k.2-i.2) at hd
  unfold rad at hk
  unfold convEntry
  split
  · by_cases hx : k.1-i.1 = 0
    · have hu : k-i = (0,k.2-i.2) := Prod.ext hx rfl
      rw [hu, hz, zero_mul, norm_zero]
      exact (dypos _).le
    have hr : r ≤ i.1 := by omega
    have hh : r ≤ cross k i := le_trans (hr.trans (Nat.le_mul_of_pos_right _ (by omega :
      0 < k.1-i.1))) (Nat.le_add_right _ _)
    rw [norm_mul, norm_pow, normTwo]
    exact (mul_le_of_le_one_left (by positivity) ((coord τ _).trans ht)).trans
      (pow_le_pow_of_le_one (by norm_num) (by norm_num) hh)
  · rw [norm_zero]; exact (dypos _).le
def digit (row : Bool) (e f : ℕ) := if row then f else e
def action (q e : ℕ) (v : ℕ → K) (k : ℕ) : K :=
  ∑ i ∈ Finset.range (k+2), (jRow q e).ent k i * v i

theorem tensorAction (row : Bool) (q e f : ℕ) (x : F) (n k : ℕ) :
    slice row ((pair (jRow q e) (jRow q f)).op x) n k =
    ∑ a ∈ Finset.range (n+2), (jRow q (digit row f e)).ent n a *
      action q (digit row e f) (slice row x a) k := by
  change (pair (jRow q e) (jRow q f)).run x (point row n k) = _
  cases row
  · simp only [Kernel.run, pair, point, slice, Bool.false_eq_true,
      ↓reduceIte, Finset.sum_product_right, action, Finset.mul_sum, mul_assoc]
    apply Finset.sum_congr rfl
    intro a _
    apply Finset.sum_congr rfl
    intro i _
    exact mul_left_comm _ _ _
  · simp only [Kernel.run, pair, point, slice, ↓reduceIte,
      Finset.sum_product, action, Finset.mul_sum, mul_assoc]
    rfl

theorem actionBound (q e : ℕ) (u : ℕ → K) (k : ℕ) (b : ℝ)
    (hb : 0 ≤ b) (h : ∀ i, i ≤ k+1 → ‖u i‖ ≤ b) : ‖action q e u k‖ ≤ b := by
  apply sumBound _ _ _ hb
  intro i hi
  rw [norm_mul]
  exact (mul_le_of_le_one_left (norm_nonneg _) ((jRow q e).unit _ _)).trans
    (h i (Nat.le_of_lt_succ (Finset.mem_range.mp hi)))

theorem leading (row : Bool) (q e f : ℕ) (x : F) (n k r : ℕ) (hn : r+2 ≤ n) :
    ‖slice row ((pair (jRow q e) (jRow q f)).op x) n k -
      u q n * action q (digit row e f) (slice row x (n+1)) k‖ ≤ dy r * ‖x‖ := by
  rw [tensorAction, Finset.sum_range_succ, lead, add_sub_cancel_right]
  apply sumBound _ _ _ (mul_nonneg (dypos _).le (norm_nonneg _))
  intro i hi
  rw [norm_mul]
  exact mul_le_mul (jDecay q _ _ _ _ hn (Nat.le_of_lt_succ (Finset.mem_range.mp hi)))
    (actionBound q _ _ _ _ (norm_nonneg _) (fun _ _ => coord x _)) (norm_nonneg _) (dypos _).le


/-- The projection estimate before cutting off the along-line index. -/
theorem projected (row : Bool) (q e f : ℕ) (x : F) (n k r : ℕ) (hn : 2*r+5 ≤ n) :
    ‖slice row (CutNorm.T q e f x) n k -
      u q n * action q (digit row e f) (slice row x (n+1)) k‖ ≤ dy r * ‖x‖ := by
  have h : tail (Cut.tau q) (r+3) r := by
    rintro ⟨i,j⟩ h
    apply (Cut.boundT q i j).trans
    apply pow_le_pow_of_le_one (by norm_num) (by norm_num)
    change r+3 ≤ max i j at h
    omega
  have hk : n ≤ rad (point row n k) := by cases row <;> simp [rad,point]
  let A := (pair (jRow q e) (jRow q f)).op x
  let B := (pair (sRow q e) (sRow q f)).op x
  let C := (convolution (Cut.tau q) (Cut.unit q)).op ((pair (jRow q e) (sRow q f)).op x)
  change ‖slice row A n k + B (point row n k) + C (point row n k) - _‖ ≤ _
  rw [add_sub_right_comm, add_sub_right_comm]
  apply (Padic.nonarchimedean _ _).trans
  apply max_le _ (mixSmall _ _ (Cut.divX q) q e f x _ r _ h (by omega))
  exact (Padic.nonarchimedean _ _).trans (max_le (leading row q e f x n k r (by omega))
    (ssSmall q e f x _ r (by omega)))

def line (row : Bool) (x : F) (n i : ℕ) :=
  if i+row.toNat ≤ n then slice row x n i else 0

/-- Equation (L), exactly with the row (< n) and column (≤ n) cutoffs. -/
theorem shellL (row : Bool) (q e f : ℕ) (x : F) (hx : ‖x‖ ≤ 1)
    (n k : ℕ) (hn : 11 ≤ n) (hk : edge row n k) :
    ‖line row (CutNorm.T q e f x) n k -
      u q n * action q (digit row e f) (line row x (n+1)) k‖ ≤ dy 3 := by
  have h : action q (digit row e f) (line row x (n+1)) k =
      action q (digit row e f) (slice row x (n+1)) k := by
    apply Finset.sum_congr rfl
    intro i hi
    have hi' := Finset.mem_range.mp hi
    unfold edge at hk
    rw [line,ite_eq_left (by omega)]
  unfold edge at hk
  rw [h,line,ite_eq_left hk]
  exact (projected row q e f x n k 3 (by omega)).trans
    (mul_le_of_le_one_right (dypos _).le hx)
end
end CutLine
