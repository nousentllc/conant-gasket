import CutRoot
/- Parameterized adaptation of Mult.Tau and Mult.Multiplier (27-identity).
   The two-step cleared equation avoids the finite low-coefficient test. -/
open Six Reach ReachBudget Mult Filter
open scoped Topology
namespace Cut
noncomputable section
theorem epsBound (q n : ℕ) : ‖eps q n‖ ≤ (2:ℝ)^cost n :=
  (epsB q n).trans (pow_le_pow_right₀ (by norm_num) (epsCost n))

def sub (q : ℕ) (X : Series) (k m : ℕ) :=
  ∑ i ∈ Finset.range (k+1), ∑ j ∈ Finset.range (m+1), X (i,j) * powers (root q) i k * powers (root q) j m

-- τ = a - a b τ - b (τ - a) τ(sqrt x, sqrt y), with a=ε(x), b=ε(y).
-- The correction τ - a is supported in x-degree ≥ 2 and y-degree ≥ 1.
def corr (q : ℕ) (X : Series) (p s k m : ℕ) :=
  if 2 ≤ p ∧ 1 ≤ s then X (p,s) * (sub q) X k m else 0

def step (q : ℕ) (X : Series) (u : Grid) : K :=
  let x := u.1
  if x = 0 then 0 else
  match u.2 with
  | 0 => (eps q) x
  | y+1 =>
    -(D y fun j z =>
      (D x fun i p => (eps q) (j+1) * (eps q) i * X (p,z)) +
      (D x fun p k => D z fun s m => (eps q) (j+1) * (corr q) X p s k m))

theorem triangular (q : ℕ) : Triangular Prod.snd (step q) := by
  rintro ⟨x,y⟩ X Y h
  simp only [step]
  split
  · rfl
  cases y with
  | zero => rfl
  | succ y =>
    simp only
    congr 1
    apply dc
    intro j z hj
    congr 1
    · apply dc
      intro i p _
      rw [h (p,z) (show z < y+1 by omega)]
    · apply dc
      intro p k _
      apply dc
      intro s m hs
      unfold corr
      split
      · rw [h (p,s) (show s < y+1 by omega)]
        congr 2
        apply Finset.sum_congr rfl
        intro i _
        apply Finset.sum_congr rfl
        intro l hl
        have := Finset.mem_range.mp hl
        rw [h (i,l) (show l < y+1 by omega)]
      · rfl

def coeff (q : ℕ) : Series := fix Prod.snd (step q)
theorem fixed (q : ℕ) (p : Grid) : (coeff q) p = (step q) (coeff q) p := equation (triangular q) p

theorem unique (q : ℕ) (X : Series) (h : ∀ p, X p = (step q) X p) : X = (coeff q) := by
  funext p
  obtain ⟨x,y⟩ := p
  induction y using Nat.strong_induction_on generalizing x with
  | ind y ih =>
    rw [h, (fixed q)]
    apply (triangular q)
    intro w hq
    exact ih w.2 hq w.1

theorem noX (q : ℕ) (n : ℕ) : (coeff q) (0,n) = 0 := by rw [(fixed q)]; simp [step]
theorem axis (q : ℕ) (n : ℕ) : (coeff q) (n,0) = (eps q) n := by
  rw [(fixed q)]
  by_cases h : n=0
  · subst n; rw [(epsEq q)]; simp [step,epStep]
  · simp [step,h]

theorem linearX (q : ℕ) (y : ℕ) : (coeff q) (1,y+1) = 0 := by
  rw [(fixed q)]
  simp only [step, Nat.one_ne_zero, ↓reduceIte]
  have A : (eps q) 0 = 0 := by rw [(epsEq q)]; rfl
  simp [D,Finset.sum_range_succ,A,(noX q),corr]



theorem shifted (q : ℕ) (X : Series) (hx : controlled X) (p s k m : ℕ)
    (hp : 2 ≤ p) (hs : 2 ≤ s) :
    ‖(sub q) X k m‖ ≤ (2:ℝ)^(cost (p+k)+cost (s+m)-(cost p+cost s)) := by
  apply sumBound _ _ _ (by positivity)
  intro i hi
  apply sumBound _ _ _ (by positivity)
  intro j hj
  have hik := Finset.mem_range.mp hi
  have hjm := Finset.mem_range.mp hj
  by_cases a : i = 0 ∧ k ≠ 0
  · simp [a.1,powers,a.2]
  by_cases b : j = 0 ∧ m ≠ 0
  · simp [b.1,powers,b.2]
  have P := pay p i k hp (by omega) (by omega)
  have S := pay s j m hs (by omega) (by omega)
  exact mb (mb (hx i j) (boundP (root q) i k (fun l _ => rootB q l)) le_rfl) (boundP (root q) j m (fun l _ => rootB q l)) (by omega)
theorem preserve (q : ℕ) (X : Series) (h : controlled X) : controlled ((step q) X) := by
  intro x y
  simp only [step]
  split
  · rw [norm_zero]; positivity
  cases y with
  | zero => simpa [cost] using (epsBound q) x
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
      exact mb (mb ((epsBound q) _) ((epsBound q) _) le_rfl) (h p z) (by omega)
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
        have U := (shifted q) X h p (j+1+s) k m hc.1 (by omega)
        rw [hpk, show j+1+s+m = y+1 by omega] at U
        exact mb ((epsBound q) _) (mb (h _ _) U le_rfl) (by omega)
      · rw [mul_zero, norm_zero]; positivity

theorem majorant (q : ℕ) : controlled (coeff q) := by
  have h (n : ℕ) : controlled (iter (step q) n) := by
    induction n with
    | zero => intro i j; simp [iter]
    | succ n ih => exact (preserve q) _ ih
  intro i j
  exact h (j+1) i j

def sc (q : ℕ) (p : Grid) : K := (coeff q) p * 2^wt p
theorem decays (q : ℕ) (p : Grid) : ‖(sc q) p‖ ≤ dy ((p.1-3)+(p.2-3)) := by
  rcases p with ⟨i,j⟩
  rw [sc,norm_mul,norm_pow,normTwo]
  have hm := mul_le_mul_of_nonneg_right ((majorant q) i j)
    (by positivity : (0:ℝ) ≤ (1/2)^wt (i,j))
  apply hm.trans
  have w : wt (i,j) = (cost i+cost j) + ((i-3)+(j-3)) := by
    change tri i + tri j = _
    have := balance i
    have := balance j
    omega
  rw [w, pow_add (1/2:ℝ), ← mul_assoc, ← mul_pow, show (2:ℝ)*(1/2)=1 by norm_num, one_pow, one_mul]
  exact le_rfl

theorem goesZero (q : ℕ) : Tendsto (sc q) (cocompact Grid) (𝓝 0) := by
  apply Metric.tendsto_nhds.mpr
  intro ε he
  obtain ⟨n, hn⟩ := (tendsto_pow_atTop_nhds_zero_of_lt_one
    (by norm_num : (0:ℝ) ≤ 1/2) (by norm_num)).eventually (gt_mem_nhds he) |>.exists
  rw [cocompact_eq_cofinite, eventually_cofinite]
  apply ((Set.finite_Iic (n+3)).prod (Set.finite_Iic (n+3))).subset
  intro p hp
  change ¬ dist ((sc q) p) 0 < ε at hp
  rw [dist_zero_right] at hp
  have l : p.1-3+(p.2-3) < n := by
    by_contra! hh
    exact hp (lt_of_le_of_lt (((decays q) p).trans
      (pow_le_pow_of_le_one (by norm_num) (by norm_num) hh)) hn)
  exact ⟨show p.1 ≤ n+3 by omega, show p.2 ≤ n+3 by omega⟩

def tau (q : ℕ) : F := ⟨⟨(sc q),continuous_of_discreteTopology⟩,(goesZero q)⟩
theorem unit (q : ℕ) : ‖(tau q)‖ ≤ 1 :=
  (bound _ _ zero_le_one).mpr fun p => ((decays q) p).trans (pow_le_one₀ (by norm_num) (by norm_num))
theorem divX (q : ℕ) (n : ℕ) : (tau q) (0,n) = 0 := by
  change (coeff q) (0,n) * _ = _
  rw [noX, zero_mul]
theorem rawEq (q : ℕ) (p : Grid) : raw (tau q) p = (coeff q) p := by
  change (coeff q) p * 2^wt p / 2^wt p = _
  exact mul_div_cancel_right₀ _ (by positivity)

theorem boundT (q i j : ℕ) : ‖tau q (i,j)‖ ≤ dy (max i j - 3) := by
  apply (decays q (i,j)).trans
  apply pow_le_pow_of_le_one (by norm_num) (by norm_num)
  simp only
  omega
end
end Cut
