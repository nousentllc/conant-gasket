import Low
open Six Reach Mult
namespace Escape
noncomputable section
def box (x y : F) := ∀ i : Grid, i.1 ≤ 1 → i.2 ≤ 1 → x i = y i

theorem highSub (x y : F) (h : box x y) : High (x-y) := by
  intro i a b
  change x i - y i = 0
  rw [h i a b,sub_self]

theorem mixSub (x y : F) : mix (x-y) = mix x - mix y := by
  simp only [mix,map_sub]
  abel

theorem lowBox (x : F) (h : x (0,0) = 0) : box (mix x) x := by
  rintro ⟨i,j⟩ hi hj
  change i ≤ 1 at hi
  change j ≤ 1 at hj
  rcases (show i=0 ∨ i=1 by omega) with rfl|rfl <;>
    rcases (show j=0 ∨ j=1 by omega) with rfl|rfl <;>
    simp [low00,low01,low10,low11,h]

theorem same (x y : F) (h : box x y) : box (mix x) (mix y) := by
  intro i a b
  have u := lowBox (x-y) (highSub x y h (0,0) (by decide) (by decide)) i a b
  rw [mixSub, highSub x y h i a b] at u
  exact sub_eq_zero.mp (show mix x i - mix y i = 0 from u)

def power (x : F) : ℕ → F
  | 0 => x
  | n+1 => mix (power x n)

theorem filterBound (x y : F) (h : box x y) (n : ℕ) :
    box (power x n) (power y n) ∧
    ‖power x n - power y n‖ ≤ ‖x-y‖ * dy n := by
  induction n with
  | zero => exact ⟨h,by simp [power,dy]⟩
  | succ n ih =>
    refine ⟨same _ _ ih.1,?_⟩
    rw [power,power,← mixSub]
    apply (contracts _ (highSub _ _ ih.1)).trans
    have H := ih.2
    unfold dy at *
    rw [pow_succ]
    linarith

def spike (c : K) : F := ⟨⟨fun p => if p=(1,1) then c else 0, continuous_of_discreteTopology⟩,by
  apply Filter.EventuallyEq.tendsto
  rw [Filter.cocompact_eq_cofinite]
  filter_upwards [show ∀ᶠ k : Grid in Filter.cofinite, k ≠ (1,1) from
    Filter.eventually_cofinite.mpr (by simp)] with k hk
  simp [hk]⟩
theorem spikeAt (c : K) (p : Grid) : spike c p = if p=(1,1) then c else 0 := rfl

theorem isolate (x : F) : box (mix x-x) (spike (2*x (0,0))) := by
  rintro ⟨i,j⟩ hi hj
  change i ≤ 1 at hi
  change j ≤ 1 at hj
  change mix x (i,j) - x (i,j) = _
  rcases (show i=0 ∨ i=1 by omega) with rfl|rfl <;>
    rcases (show j=0 ∨ j=1 by omega) with rfl|rfl <;>
    simp [low00,low01,low10,low11,spikeAt]

theorem spikeNorm (c : K) : ‖spike c‖ ≤ ‖c‖ := by
  apply (bound _ _ (norm_nonneg _)).mpr
  intro p
  rw [spikeAt]
  split <;> simp

theorem subF {x y : F} {b : ℝ} (hx : ‖x‖ ≤ b) (hy : ‖y‖ ≤ b) : ‖x-y‖ ≤ b :=
  (bound _ _ ((norm_nonneg _).trans hx)).mpr fun i =>
    subB ((coord x i).trans hx) ((coord y i).trans hy)

theorem mixNorm (x : F) : ‖mix x‖ ≤ ‖x‖ :=
  addBound _ _ _ (subF (subF (concrete true true x) (concrete true false x))
    (concrete false true x)) (concrete false false x)

theorem powerNorm (x : F) (n : ℕ) : ‖power x n‖ ≤ ‖x‖ := by
  induction n with
  | zero => exact le_rfl
  | succ n ih => exact (mixNorm _).trans ih

theorem fixedLow (c : K) (n : ℕ) : box (power (spike c) n) (spike c) := by
  induction n with
  | zero => intro _ _ _; rfl
  | succ n ih =>
    have u := ih (0,0) (by decide) (by decide)
    rw [spikeAt] at u
    simp at u
    exact fun i a b => (lowBox _ u i a b).trans (ih i a b)

theorem firstApprox (x : F) (n : ℕ) :
    ‖power (mix x - x) n - power (spike (2*x (0,0))) n‖ ≤ ‖x‖ * dy n := by
  apply (filterBound _ _ (isolate x) n).2.trans
  apply mul_le_mul_of_nonneg_right _ (dypos _).le
  apply subF (subF (mixNorm x) le_rfl)
  apply (spikeNorm _).trans
  rw [norm_mul,normTwo]
  linarith [coord x (0,0),norm_nonneg (x (0,0))]

theorem secondApprox (c : K) (n : ℕ) :
    ‖power (spike c) (n+3) - power (spike c) 3‖ ≤ ‖c‖ * dy 3 := by
  have H := (filterBound _ _ (fixedLow c n) 3).2
  exact H.trans (mul_le_mul_of_nonneg_right
    (subF ((powerNorm _ _).trans (spikeNorm c)) (spikeNorm c)) (dypos _).le)

theorem isolateSix (x : F) (r : ℕ) (h : ‖x‖ * dy r ≤ ‖x (0,0)‖) :
    ‖power (mix x - x) (r+4) - power (spike (2*x (0,0))) 3‖ ≤ ‖x (0,0)‖/16 := by
  have A := firstApprox x (r+4)
  have B := secondApprox (2*x (0,0)) (r+1)
  rw [norm_mul,normTwo] at B
  unfold dy at A B h
  rw [pow_add] at A
  have U := addBound _ _ (‖x (0,0)‖/16)
    (A.trans (by linarith)) (B.trans (by linarith))
  rwa [sub_add_sub_cancel] at U
end
end Escape
