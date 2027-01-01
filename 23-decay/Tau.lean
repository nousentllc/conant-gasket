import Growth
open Six Reach ReachBudget
namespace Mult
noncomputable section
abbrev Series := Grid → K
def sub (X : Series) (k m : ℕ) :=
  ∑ i ∈ Finset.range (k+1), ∑ j ∈ Finset.range (m+1), X (i,j) * H i k * H j m

-- τ = a - a b τ - b (τ - a) τ(sqrt x, sqrt y), with a=ε(x), b=ε(y).
-- The correction τ - a is supported in x-degree ≥ 2 and y-degree ≥ 1.
def corr (X : Series) (p s k m : ℕ) :=
  if 2 ≤ p ∧ 1 ≤ s then X (p,s) * sub X k m else 0

def step (X : Series) (u : Grid) : K :=
  let x := u.1
  if x = 0 then 0 else
  match u.2 with
  | 0 => eps x
  | y+1 =>
    -(D y fun j z =>
      (D x fun i p => eps (j+1) * eps i * X (p,z)) +
      (D x fun p k => D z fun s m => eps (j+1) * corr X p s k m))

theorem triangular : Triangular Prod.snd step := by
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

def coeff : Series := fix Prod.snd step
theorem fixed (p : Grid) : coeff p = step coeff p := equation triangular p

theorem unique (X : Series) (h : ∀ p, X p = step X p) : X = coeff := by
  funext p
  obtain ⟨x,y⟩ := p
  induction y using Nat.strong_induction_on generalizing x with
  | ind y ih =>
    rw [h, fixed]
    apply triangular
    intro q hq
    exact ih q.2 hq q.1

theorem noX (n : ℕ) : coeff (0,n) = 0 := by rw [fixed]; simp [step]
theorem axis (n : ℕ) : coeff (n,0) = eps n := by
  rw [fixed]
  by_cases h : n=0
  · subst n; rw [epsEq]; simp [step,epsStep]
  · simp [step,h]

theorem linearX (y : ℕ) : coeff (1,y+1) = 0 := by
  rw [fixed]
  simp only [step, Nat.one_ne_zero, ↓reduceIte]
  have A : eps 0 = 0 := by rw [epsEq]; rfl
  simp [D,Finset.sum_range_succ,A,noX,corr]

def controlled (X : Series) := ∀ i j, ‖X (i,j)‖ ≤ (2:ℝ)^(cost i+cost j)

theorem shifted (X : Series) (hx : controlled X) (p s k m : ℕ)
    (hp : 2 ≤ p) (hs : 2 ≤ s) :
    ‖sub X k m‖ ≤ (2:ℝ)^(cost (p+k)+cost (s+m)-(cost p+cost s)) := by
  apply sumBound _ _ _ (by positivity)
  intro i hi
  apply sumBound _ _ _ (by positivity)
  intro j hj
  have hik := Finset.mem_range.mp hi
  have hjm := Finset.mem_range.mp hj
  by_cases a : i = 0 ∧ k ≠ 0
  · simp [a.1,H,a.2]
  by_cases b : j = 0 ∧ m ≠ 0
  · simp [b.1,H,b.2]
  have P := pay p i k hp (by omega) (by omega)
  have S := pay s j m hs (by omega) (by omega)
  exact mb (mb (hx i j) (hbound i k) le_rfl) (hbound j m) (by omega)
end
end Mult
