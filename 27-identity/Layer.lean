import Modes
import Leakage
open Six Reach ReachBudget Escape Page Filter
open scoped Topology
namespace Fast
noncomputable section

theorem etaSmall (u : Line) {b : ℝ} (h0 : ‖u 0‖ ≤ b) (h1 : ‖u 1‖ ≤ b) (k : ℕ) :
    ‖eta u k‖ ≤ dy (tri k)*b := by
  have hb := (norm_nonneg _).trans h0
  apply subB
  · by_cases z : k=0
    · subst k
      simpa [one,tri,dy] using (Padic.nonarchimedean (u 0) (u 1)).trans (max_le h0 h1)
    · simp only [one,z,↓reduceIte,zero_mul,norm_zero]
      exact mul_nonneg (dypos _).le hb
  · rw [norm_mul, inv, qfactor]
    exact mul_le_mul_of_nonneg_left h1 (dypos _).le

theorem stripEta (u : Line) (k : ℕ) : u k - eta u k = Q u k := by
  by_cases h : k < 2
  · interval_cases k <;> norm_num [Q,eta,one,inv,tri]
  · simp [Q,h,eta,one,inv,show k ≠ 0 by omega]

def orient (r : Bool) (v : ℕ → ℕ → K) (p : Grid) :=
  if r then v p.1 p.2 else v p.2 p.1

def linePart (R : ℕ) (r : Bool) (x : F) (n k : ℕ) : K :=
  if R < n then eta (slice r x n) k else 0

theorem lineEst (R : ℕ) (r : Bool) (x : F) (n k : ℕ) {b : ℝ}
    (hb : 0 ≤ b) (h : ∀ i < 2, ‖slice r x n i‖ ≤ b) :
    ‖linePart R r x n k‖ ≤ dy (tri k)*b := by
  unfold linePart
  split
  · exact etaSmall _ (h _ (by decide)) (h _ (by decide)) _
  · rw [norm_zero]; exact mul_nonneg (dypos _).le hb

theorem vanishing (R : ℕ) (r : Bool) (x : F) :
    Tendsto (orient r (linePart R r x)) (cocompact Grid) (𝓝 0) := by
  apply Metric.tendsto_nhds.mpr
  intro ε he
  have z := tendsto_pow_atTop_nhds_zero_of_lt_one
    (by norm_num : (0:ℝ) ≤ 1/2) (by norm_num)
  obtain ⟨a,ha⟩ := (z.eventually (gt_mem_nhds he)).exists
  have z' := z.mul_const ‖x‖
  rw [zero_mul] at z'
  obtain ⟨b,hb⟩ := (z'.eventually (gt_mem_nhds he)).exists
  obtain ⟨L,hL⟩ := cutoff x a
  let N := L+b+5
  have small (n k : ℕ) (h : N ≤ max n k) : ‖linePart R r x n k‖ < ε := by
    by_cases l : L ≤ n
    · have est := lineEst R r x n k (dypos a).le (fun i _ =>
        hL (point r n i) (by cases r <;> simp [rad,point] <;> omega))
      exact lt_of_le_of_lt (est.trans (mul_le_of_le_one_left (dypos a).le
        (pow_le_one₀ (by norm_num) (by norm_num)))) ha
    have g : b ≤ tri k := by
      have := gain k (by unfold N at h; omega)
      omega
    exact lt_of_le_of_lt ((lineEst R r x n k (norm_nonneg x) (fun i _ => coord _ _)).trans
      (mul_le_mul_of_nonneg_right (pow_le_pow_of_le_one (by norm_num) (by norm_num) g)
        (norm_nonneg _))) hb
  rw [cocompact_eq_cofinite,eventually_cofinite]
  apply ((Set.finite_Iic N).prod (Set.finite_Iic N)).subset
  intro p hp
  change ¬dist (orient r (linePart R r x) p) 0 < ε at hp
  rw [dist_zero_right] at hp
  have h : max p.1 p.2 < N := by
    by_contra! bad
    apply hp
    cases r
    · exact small _ _ (by rw [max_comm]; exact bad)
    · exact small _ _ bad
  exact ⟨(le_max_left _ _).trans h.le,(le_max_right _ _).trans h.le⟩

def layer (R : ℕ) (r : Bool) (x : F) : F :=
  ⟨⟨orient r (linePart R r x),continuous_of_discreteTopology⟩,vanishing R r x⟩

def initial (R : ℕ) (x : F) := layer R true x + layer R false x

theorem onLine (R : ℕ) (r : Bool) (x : F) (n k : ℕ) :
    slice r (layer R r x) n k = linePart R r x n k := by cases r <;> rfl

theorem both (R : ℕ) (r : Bool) (x : F) (n k : ℕ) :
    slice r (initial R x) n k = linePart R r x n k + linePart R (!r) x k n := by
  cases r
  · rw [add_comm]; rfl
  · rfl

theorem envLine {R : ℕ} {x : F} {M : ℝ} (p : 0 ≤ M) (l : light R x M)
    (r : Bool) (n k : ℕ) :
    ‖linePart R r x n k‖ ≤ dy (tri k)*(2^n*M) := by
  by_cases u : R < n
  · exact lineEst _ _ _ _ _ (by positivity) (l r n u).1
  simp only [linePart,u,↓reduceIte,norm_zero]
  exact mul_nonneg (dypos _).le (by positivity)

theorem envInitial {R : ℕ} {x : F} {M : ℝ} (p : 0 ≤ M) (l : light R x M) :
    envelope (initial R x) M := by
  have est (r : Bool) (n k j : ℕ) (h : n ≤ j) : ‖linePart R r x n k‖ ≤ 2^j*M :=
    (envLine p l _ _ _).trans ((mul_le_of_le_one_left (by positivity)
      (pow_le_one₀ (by norm_num) (by norm_num))).trans (raiseEnv _ _ h _ p))
  rintro ⟨i,j⟩
  change ‖slice true (initial R x) i j‖ ≤ 2^(max i j)*M
  rw [both]
  exact (Padic.nonarchimedean _ _).trans
    (max_le (est _ _ _ _ (le_max_left _ _)) (est _ _ _ _ (le_max_right _ _)))

-- On the assigned edge the only discrepancy comes from a perpendicular
-- line whose index is at least R+1. This includes the column diagonal.
theorem crossTail {R : ℕ} {x : F} {M : ℝ} (hR : 5 ≤ R) (p : 0 ≤ M)
    (l : light R x M) (r : Bool) (n k : ℕ) (hn : R < n) (hk : edge r n k) :
    ‖slice r (x-initial R x) n k - Q (slice r x n) k‖ ≤ dy R*M := by
  change ‖slice r x n k - slice r (initial R x) n k - _‖ ≤ _
  rw [both, linePart,ite_eq_left hn,← stripEta,← sub_sub,sub_right_comm,sub_self,
    zero_sub,norm_neg]
  apply (envLine p l _ _ _).trans
  have ht : R+k ≤ tri n := by
    have := gain n (by omega)
    unfold edge at hk
    omega
  apply (mul_le_mul_of_nonneg_right (show dy (tri n) ≤ dy (R+k) from
    pow_le_pow_of_le_one (by norm_num) (by norm_num) ht) (by positivity : 0 ≤ (2:ℝ)^k*M)).trans
  rw [dy,pow_add,mul_assoc]
  exact le_of_eq (congrArg (fun a => dy R * a) (cancelWeight k M))

theorem residualNorm {R : ℕ} {x : F} {M : ℝ} (hR : 5 ≤ R) (p : 0 ≤ M)
    (l : light R x M) (core : ∀ i, rad i ≤ R → ‖x i‖ ≤ M) :
    ‖x-initial R x‖ ≤ M := by
  have est (r : Bool) (n k : ℕ) (hn : R < n) (hk : edge r n k) :
      ‖slice r (x-initial R x) n k‖ ≤ M := by
    have c := (crossTail hR p l r n k hn hk).trans
      (mul_le_of_le_one_left p (pow_le_one₀ (by norm_num) (by norm_num)))
    simpa using (Padic.nonarchimedean _ _).trans (max_le c ((l r n hn).2 k hk))
  apply (bound _ _ p).mpr
  rintro ⟨i,j⟩
  by_cases hi : max i j ≤ R
  · change ‖x (i,j) - slice true (initial R x) i j‖ ≤ M
    rw [both]
    simpa [linePart,show ¬ R < i by omega, show ¬ R < j by omega] using
      core (i,j) hi
  rcases le_total i j with h|h
  · exact est false j i (by omega) (by simp [edge,h])
  · have g : j < i ∨ i=j := by omega
    rcases g with a|a
    · exact est true i j (by omega) (by simp [edge];omega)
    · subst i; exact est false j j (by omega) (by simp [edge])
end
end Fast
