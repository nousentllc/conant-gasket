import OddCriterion
open Filter Conant
open scoped Topology
namespace OddWalk
noncomputable section
variable {D X : Type} [AddCommGroup X]

/-- Moving a uniform average through n steps of the row walk. -/
theorem commute [Fintype D] (d : D → X →+ X) (f : D → X → ℝ) (n : ℕ) :
    (avg d)^[n] (fun v => (∑ i, f i v) / Fintype.card D) =
      fun v => (∑ i, (avg d)^[n] (f i) v) / Fintype.card D := by
  induction n with
  | zero => rfl
  | succ n ih =>
    simp only [Function.iterate_succ_apply', ih]
    funext v
    simp only [avg, ← Finset.sum_div]
    rw [Finset.sum_comm]

abbrev Digits (b : ℕ) := Fin b × Fin b
variable {A : Type} [CommRing A] {b : ℕ}

/-- Sampling a descendant by independently choosing a uniform legal pair
    at each level. The terminal statistic is the actual X²Y²P. -/
def cellMean (b : ℕ) (h : A → ℝ) : ℕ → Pic A → ℕ → ℕ → ℝ
  | 0, pic, x, y => h ((st pic x y).p 2 2)
  | n+1, pic, x, y =>
    (∑ i : Digits b, cellMean b h n (step b pic) (b*x+i.1.val) (b*y+i.2.val)) /
      Fintype.card (Digits b)

variable {d : Digits b → X →+ X} {s : X} {G : X → Prop} {F : X →+ X}
variable {ev : St A → X →+ A}

/-- Duality for a row representation of the transfer on sums. -/
structure Dual (d : Digits b → X →+ X) (s : X) (ev : St A → X →+ A) : Prop where
  z : ∀ v, ev v s = v.p 2 2
  act : ∀ (i : Digits b) v u, ev v (d i u) = ev (v.child b i.1.val i.2.val) u

/-- Averaging over cells is the same as averaging in the opposite
    multiplication order on rows. No symmetry of a fixed word is assumed. -/
theorem Dual.reverse (a : Dual d s ev) (h : A → ℝ) (n : ℕ) (pic : Pic A) (x y : ℕ) :
    cellMean b h n pic x y =
      (avg d)^[n] (fun u => h (ev (st pic x y) u)) s := by
  induction n generalizing pic x y with
  | zero => simp [cellMean, a.z]
  | succ n ih =>
    rw [cellMean, Function.iterate_succ_apply]
    let f : Digits b → X → ℝ := fun i u => h (ev (st pic x y) (d i u))
    change _ = (avg d)^[n] (fun v => (∑ i, f i v) / Fintype.card (Digits b)) s
    rw [commute d f n]
    apply congrArg (fun t : ℝ => t / Fintype.card (Digits b))
    apply Finset.sum_congr rfl
    intro i _
    rw [ih, st_step i.1.isLt i.2.isLt]
    simp only [f, a.act]

/-- Conditional form of Proposition 8.9 for the actual cell statistic.
    The remaining inputs concern the representation and settling word. -/
theorem cellLimit [NeZero b] {n m l : ℕ} (a : Dual d s ev)
    (h : Reset F s G) (kill : ∀ t : X, (2^(n+1) : ℕ) • t = 0)
    (closed : ∀ i v, G v → G (d i v)) (p : ∀ v, Path d m v (F v))
    (tests : ∀ c ∈ ({1,3,7} : Finset ℕ), Test d F s l c)
    (odd : ∀ k : ℕ, Odd k → G (k • s))
    (pic : Pic A) (x y : ℕ) (g : A → ℝ) (hg : ∀ z, 0 ≤ g z ∧ g z ≤ 1) :
    ∃ c : ℝ, ∀ k : ℕ, Odd k →
      Tendsto (fun n => cellMean b (fun z => g (k • z)) n pic x y) atTop (𝓝 c) := by
  obtain ⟨c,hc⟩ := criterion h kill closed p tests odd
    (fun u => g (ev (st pic x y) u)) (fun _ _ => hg _)
  refine ⟨c,fun k hk => ?_⟩
  simp only [a.reverse]
  simpa only [map_nsmul] using hc k hk

end
end OddWalk
