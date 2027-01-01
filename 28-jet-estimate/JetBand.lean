import JetWindow
open Reach ReachBudget Six Escape Mult Fast
namespace Jet
noncomputable section
set_option maxHeartbeats 800000

def band (A : Band) (u : Line) (k : ℕ) :=
  ∑ i ∈ Finset.range (k+2), A.coeff k i * u i

def scaled (r : Bool) (x : F) (q : ℕ) : Line := fun k => 2^q * slice r x q k

theorem nearby {a b c d : K} {m : ℝ} (h : ‖a-b‖ ≤ m) (g : ‖c-d‖ ≤ m) :
    ‖a+c-(b+d)‖ ≤ m := by
  rw [add_sub_add_comm]
  exact (Padic.nonarchimedean _ _).trans (max_le h g)

theorem bdiff (A : Band) {u v : Line} {k : ℕ} {b : ℝ} (hb : 0 ≤ b)
    (h : ∀ i, i ≤ k+1 → ‖u i-v i‖ ≤ b) : ‖band A u k - band A v k‖ ≤ b := by
  rw [band,band,← Finset.sum_sub_distrib]
  apply sumBound _ _ _ hb
  intro i hi
  rw [← mul_sub,norm_mul]
  exact (mul_le_of_le_one_left (norm_nonneg _) (A.unit _ _)).trans
    (h i (Nat.le_of_lt_succ (Finset.mem_range.mp hi)))

theorem bsize (A : Band) {x : F} {B : ℝ} (p : 0 ≤ B) (env : envelope x B)
    (r : Bool) {n i k : ℕ} (hi : i ≤ n) (hk : k+1 ≤ n) :
    ‖band A (slice r x i) k‖ ≤ 2^n*B := by
  apply sumBound _ _ _ (by positivity)
  intro j hj
  have hj' := Finset.mem_range.mp hj
  rw [norm_mul]
  apply (mul_le_of_le_one_left (norm_nonneg _) (A.unit _ _)).trans
  exact (env _).trans (raiseEnv _ _ (by cases r <;> simp [rad,point] <;> omega) _ p)

def tens (r : Bool) (A N : Band) (x : F) :=
  if r then (tensor N A).op x else (tensor A N).op x

theorem expand (r : Bool) (A N : Band) (x : F) (n k : ℕ) :
    slice r (tens r A N x) n k =
    ∑ i ∈ Finset.range (n+2), N.coeff n i * band A (slice r x i) k := by
  cases r
  · change (tensor A N).run x (k,n) = _
    simp only [Kernel.run,tensor,point,slice,Bool.false_eq_true,↓reduceIte,
      Finset.sum_product_right,band,Finset.mul_sum,mul_assoc,mul_left_comm]
  · change (tensor N A).run x (n,k) = _
    simp only [Kernel.run,tensor,point,slice,↓reduceIte,Finset.sum_product,band,
      Finset.mul_sum,mul_assoc]

theorem lowPull (e : Bool) (q i : ℕ) (hq : 23 ≤ q) (hi : i < q) :
    ‖pull e q i‖ ≤ dy (13+q) := by
  rw [pull]
  split
  · rw [norm_zero]; exact (dypos _).le
  rcases Nat.eq_or_lt_of_le (show i+1 ≤ q by omega) with h|h
  · subst q
    obtain ⟨n,rfl⟩ : ∃ n, i=n+1 := ⟨i-1,by omega⟩
    have t : poly e.toNat (n+1) (n+1+1) =
        (n+1)*2^n + e.toNat*2^(n+1) := by
      cases e <;> simp [poly,Finset.sum_range_succ,Nat.choose_one_right,
        show n+1+1-(n+1) = 1 by omega]
    rw [t,show tri (n+1+1)-tri (n+1) = n+1 by rw [tri]; omega]
    push_cast
    rw [add_mul,mul_assoc,mul_assoc (↑e.toNat : K),← pow_add,← pow_add]
    apply (Padic.nonarchimedean _ _).trans
    apply max_le
    · simpa only [Nat.cast_add,Nat.cast_one] using dec (n+1) (n+(n+1)) (13+(n+1+1)) (by omega)
    · exact dec e.toNat ((n+1)+(n+1)) (13+(n+1+1)) (by omega)
  · have t := mono i (q-2) (by omega)
    have a : tri q = tri (q-2) + (q-2) + (q-1) := by
      obtain ⟨n,rfl⟩ : ∃ n, q=n+2 := ⟨q-2,by omega⟩
      simp [tri]
    exact dec _ _ _ (by omega)

theorem pLead (r e : Bool) (A : Band) {x : F} {B : ℝ} (p : 0 ≤ B) (env : envelope x B)
    (q k : ℕ) (hq : 23 ≤ q) (hk : k ≤ 6) :
    ‖slice r (tens r A (P e) x) q k - band A (scaled r x q) k‖ ≤ dy 13*B := by
  have t : pull e q q = 2^q := by
    simp [pull,show ¬2*q+1 < q by omega,diagP]
  have v : band A (scaled r x q) k = 2^q * band A (slice r x q) k := by
    simp only [band,scaled,Finset.mul_sum,mul_left_comm]
  rw [expand,Finset.sum_range_succ,Finset.sum_range_succ,v]
  simp only [P,localP e q (q+1) (by omega),zero_mul,add_zero,t,add_sub_cancel_right]
  apply sumBound _ _ _ (mul_nonneg (dypos _).le p)
  intro i hi
  rw [norm_mul]
  have f := Finset.mem_range.mp hi
  apply (mul_le_mul (lowPull e q i hq f) (bsize A p env r (n:=q) (by omega) (by omega))
    (norm_nonneg _) (dypos _).le).trans
  rw [show dy (13+q) = dy 13 * dy q by unfold dy; rw [pow_add],mul_assoc,cancelWeight]

theorem jLead (r e : Bool) (A : Band) {x : F} {B : ℝ} (p : 0 ≤ B) (env : envelope x B)
    (n k : ℕ) (hn : 22 ≤ n) (hk : k ≤ 6) :
    ‖2^n*slice r (tens r A (J e) x) n k - band A (scaled r x (n+1)) k / 2‖ ≤ dy 20*B := by
  have v : band A (scaled r x (n+1)) k / 2 = 2^n * band A (slice r x (n+1)) k := by
    have t : band A (scaled r x (n+1)) k = 2^(n+1) * band A (slice r x (n+1)) k := by
      simp only [band,scaled,Finset.mul_sum,mul_left_comm]
    rw [t,pow_succ]; ring
  rw [expand,Finset.sum_range_succ,v,← mul_sub]
  simp only [J,jshift,one_mul,add_sub_cancel_right]
  rw [norm_mul,norm_pow,normTwo]
  change dy n * _ ≤ _
  have b : dy n * (dy 20 * (2^n*B)) = dy 20 * B := by rw [mul_left_comm,cancelWeight]
  apply le_trans _ b.le
  apply mul_le_mul_of_nonneg_left _ (dypos _).le
  apply sumBound _ _ _ (mul_nonneg (dypos _).le (by positivity))
  intro i hi
  rw [norm_mul]
  have f := Finset.mem_range.mp hi
  exact mul_le_mul (jdec _ _ _ _ hn (by omega)) (bsize A p env r (by omega) (by omega))
    (norm_nonneg _) (dypos _).le
end
end Jet
