import Reduction
import Mathlib.Probability.ProductMeasure
open Reach Escape Mult MeasureTheory Filter
open scoped Topology ENNReal
namespace Page
noncomputable section
def letter : Measure Digit := (4:ℝ≥0∞)⁻¹ • Measure.count
instance probLetter : IsProbabilityMeasure letter := by
  constructor
  have h : Fintype.card Digit = 4 := by decide
  rw [letter, smul_apply, smul_eq_mul, ← Finset.coe_univ,
    Measure.count_apply_finset, Finset.card_univ, h]
  norm_num
  exact ENNReal.inv_mul_cancel (by norm_num) (by norm_num)

def law : Measure Addr := Measure.infinitePi (fun _ : ℕ => letter)
instance probLaw : IsProbabilityMeasure law := by unfold law; infer_instance

theorem paired : Fair law := by
  apply massFair (by simp)
  intro u
  let t : ℕ → Set Digit := fun i => {u[i]?.getD (false,false)}
  have he : cyl u = Set.pi (↑(Finset.range u.length) : Set ℕ) t := by
    ext w
    change (cut u.length w = u.get) ↔ ∀ i ∈ (↑(Finset.range u.length) : Set ℕ), w i ∈ t i
    constructor
    · intro h i hi
      have hl := Finset.mem_range.mp hi
      simpa [t,List.getElem?_eq_getElem hl,cut] using congrFun h ⟨i,hl⟩
    · intro h
      funext i
      simpa [t,cut,List.getElem?_eq_getElem i.isLt] using h i.val (Finset.mem_range.mpr i.isLt)
  have hletter (i : ℕ) : letter (t i) = (4:ℝ≥0∞)⁻¹ := by simp [letter,t]
  rw [he,law,Measure.infinitePi_pi _ (t:=t) (fun i _ => measurableSet_singleton _)]
  simp only [hletter, Finset.prod_const, Finset.card_range, ENNReal.toReal_pow,
    ENNReal.toReal_inv,← mul_pow]
  norm_num

theorem dyadicDecay (c : Calibration) (R r : ℕ) (ρ : ℝ) (hp : 0 < ρ)
    (pen : PenWitness) (fast : HeavyHits R r ρ law)
    (B : ℕ → Set Addr) (ready : ∀ k, B k ≤ᵐ[law] reachesReady k) :
    Tendsto (law ∘ B) atTop (𝓝 0) :=
  conclusion c paired R r ρ hp pen fast B ready
end
end Page
