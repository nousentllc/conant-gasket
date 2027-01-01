import Tau
import Projection
open Six Reach ReachBudget Filter
open scoped Topology
namespace Mult
noncomputable section

theorem preserve (X : Series) (h : controlled X) : controlled (step X) := by
  intro x y
  simp only [step]
  split
  · rw [norm_zero]; positivity
  cases y with
  | zero => simpa [cost] using epsBound x
  | succ y =>
    rw [norm_neg]
    apply db
    intro j z hj
    apply (Padic.nonarchimedean _ _).trans
    apply max_le
    · apply db
      intro i p hip
      have A := together i p
      have B := together (j+1) z
      rw [hip] at A
      rw [show j+1+z=y+1 by omega] at B
      exact mb (mb (epsBound _) (epsBound _) le_rfl) (h p z) (by omega)
    · apply db
      intro p k hpk
      apply db
      intro s m hsm
      unfold corr
      split
      · rename_i hc
        have A := together (j+1) s
        have B := together p k
        have C := together (j+1+s) m
        rw [hpk] at B
        rw [show j+1+s+m = y+1 by omega] at C
        have U := shifted X h p (j+1+s) k m hc.1 (by omega)
        rw [hpk, show j+1+s+m = y+1 by omega] at U
        exact mb (epsBound _) (mb (h _ _) U le_rfl) (by omega)
      · rw [mul_zero, norm_zero]; positivity

theorem majorant : controlled coeff := by
  have h (n : ℕ) : controlled (iter step n) := by
    induction n with
    | zero => intro i j; simp [iter]
    | succ n ih => exact preserve _ ih
  intro i j
  exact h (j+1) i j

def sc (p : Grid) : K := coeff p * 2^wt p
theorem decays (p : Grid) : ‖sc p‖ ≤ dy ((p.1-3)+(p.2-3)) := by
  rcases p with ⟨i,j⟩
  rw [sc,norm_mul,norm_pow,normTwo]
  have hm := mul_le_mul_of_nonneg_right (majorant i j)
    (by positivity : (0:ℝ) ≤ (1/2)^wt (i,j))
  apply hm.trans
  have w : wt (i,j) = (cost i+cost j) + ((i-3)+(j-3)) := by
    change tri i + tri j = _
    have := balance i
    have := balance j
    omega
  rw [w, pow_add (1/2:ℝ), ← mul_assoc, ← mul_pow, show (2:ℝ)*(1/2)=1 by norm_num, one_pow, one_mul]
  exact le_rfl

theorem goesZero : Tendsto sc (cocompact Grid) (𝓝 0) := by
  apply Metric.tendsto_nhds.mpr
  intro ε he
  obtain ⟨n, hn⟩ := (tendsto_pow_atTop_nhds_zero_of_lt_one
    (by norm_num : (0:ℝ) ≤ 1/2) (by norm_num)).eventually (gt_mem_nhds he) |>.exists
  rw [cocompact_eq_cofinite, eventually_cofinite]
  apply ((Set.finite_Iic (n+3)).prod (Set.finite_Iic (n+3))).subset
  intro p hp
  change ¬ dist (sc p) 0 < ε at hp
  rw [dist_zero_right] at hp
  have l : p.1-3+(p.2-3) < n := by
    by_contra! hh
    exact hp (lt_of_le_of_lt ((decays p).trans
      (pow_le_pow_of_le_one (by norm_num) (by norm_num) hh)) hn)
  exact ⟨show p.1 ≤ n+3 by omega, show p.2 ≤ n+3 by omega⟩

def tau : F := ⟨⟨sc,continuous_of_discreteTopology⟩,goesZero⟩
theorem unit : ‖tau‖ ≤ 1 :=
  (bound _ _ zero_le_one).mpr fun p => (decays p).trans (pow_le_one₀ (by norm_num) (by norm_num))
theorem divX (n : ℕ) : tau (0,n) = 0 := by
  change coeff (0,n) * _ = _
  rw [noX, zero_mul]
theorem rawEq (p : Grid) : raw tau p = coeff p := by
  change coeff p * 2^wt p / 2^wt p = _
  exact mul_div_cancel_right₀ _ (by positivity)
theorem concrete (e f : Bool) (x : F) : ‖T tau unit e f x‖ ≤ ‖x‖ :=
  transfer tau unit e f x
theorem boundary (row e f : Bool) (x : F) (n k r : ℕ) (hn : 2*r+5 ≤ n) :
    ‖slice row (T tau unit e f x) n k - action (along row e f) (slice row x (n+1)) k‖
      ≤ dy r * ‖x‖ := by
  apply projected tau unit divX row e f x n k r (r+3) _ (by omega)
  intro p hp
  unfold rad at hp
  exact (decays p).trans (pow_le_pow_of_le_one (by norm_num) (by norm_num) (by omega))
end
end Mult
