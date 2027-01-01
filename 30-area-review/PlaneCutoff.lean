import Area
import Nesting
open MeasureTheory Filter Set Reach Escape Page Ink
open scoped ENNReal Topology
namespace Cutoff
noncomputable section

-- Include every depth, every column and row inside the blank page.
theorem nested : Antitone Share.region := by
  intro k l kl
  rw [Share.regionLayers, Share.regionLayers]
  exact nestedUnion (fun t g => Share.square t g.1 g.2) kl

theorem closedLayers (k : ℕ) : Share.closedRegion k =
    ⋃ t, ⋃ g ∈ Ink.squares k t, Share.closedSquare t g.1 g.2 := by
  ext p
  simp only [Share.closedRegion,Ink.squares,Set.mem_iUnion,Set.mem_ofPred_eq,Finset.mem_filter,
    Finset.mem_product,Finset.mem_range]
  constructor
  · rintro ⟨t,x,y,hx,hy,b,h⟩
    exact ⟨t,(x,y),⟨⟨hx,hy⟩,b⟩,h⟩
  · rintro ⟨t,g,⟨⟨hx,hy⟩,b⟩,h⟩
    exact ⟨t,g.1,g.2,hx,hy,b,h⟩

theorem nestedClosed : Antitone Share.closedRegion := by
  intro k l kl
  rw [closedLayers,closedLayers]
  exact nestedUnion (fun t g => Share.closedSquare t g.1 g.2) kl

theorem measurable (k : ℕ) : MeasurableSet (Share.region k) := by
  rw [Share.regionLayers]
  exact MeasurableSet.iUnion fun t =>
    MeasurableSet.biUnion (squares k t).countable_toSet (fun g _ => Share.squareMeas t g.1 g.2)

theorem halfSub (k : ℕ) : Share.region k ⊆ Share.closedRegion k := by
  rintro z ⟨t,x,y,hx,hy,b,h⟩
  exact ⟨t,x,y,hx,hy,b,⟨h.1.1,h.1.2.le⟩,⟨h.2.1,h.2.2.le⟩⟩

-- One null set works simultaneously for every number of colours.
theorem simultaneous : ∀ᵐ z ∂(volume : Measure (ℝ × ℝ)), ∀ k : ℕ,
    z ∈ Share.region k ↔ z ∈ Share.closedRegion k := by
  apply ae_all_iff.mpr
  intro k
  apply eventuallyEqSet_iff.mp
  apply ae_eq_of_subset_of_measure_ge (halfSub k) (Share.closedArea k).le
    (measurable k).nullMeasurableSet
  rw [Share.closedArea]
  exact Share.finite k

theorem vanishBoth :
    Tendsto (fun k => volume (Share.closedRegion k)) atTop (𝓝 0) ∧
    volume (⋂ k, Share.closedRegion k) = 0 :=
  ⟨Share.vanishClosed,nullIntersection Share.vanishClosed⟩

theorem threshold :
    ∀ᵐ z ∂(volume : Measure (ℝ × ℝ)), ∃ K : ℕ, ∀ k ≥ K, z ∉ Share.closedRegion k :=
  eventuallyOut nestedClosed vanishBoth.2

-- Explicit quantifiers in the pen rule, including all cells incident to a boundary point.
theorem noLaterBubble :
    ∀ᵐ z ∂(volume : Measure (ℝ × ℝ)), ∃ K : ℕ, ∀ k ≥ K, ∀ t x y : ℕ,
      x < 2^t → y < 2^t → z ∈ Share.closedSquare t x y →
      ¬ Conant.Bubble 2 (Conant.levels 2 (Conant.blank (ZMod (2^(k+1)))) t) x y := by
  filter_upwards [threshold] with z hz
  obtain ⟨K,b⟩ := hz
  exact ⟨K,fun k hk t x y hx hy hz' h => b k hk ⟨t,x,y,hx,hy,h,hz'⟩⟩

theorem unitPage : volume (Share.square 0 0 0) = 1 := by
  rw [Share.squareArea]; norm_num

theorem realShare :
    Tendsto (fun k => (volume (Share.region k)).toReal /
      (volume (Share.square 0 0 0)).toReal) atTop (𝓝 0) := by
  simpa only [unitPage,ENNReal.toReal_one,div_one,Function.comp_def,ENNReal.toReal_zero] using
    (ENNReal.tendsto_toReal (by simp : (0:ℝ≥0∞) ≠ ⊤)).comp Share.vanish.1

-- The printed theorem indexes the number of colours by the positive exponent itself.
def bubbles (n : ℕ) : Set (ℝ × ℝ) :=
  {p | ∃ t x y : ℕ, x < 2^t ∧ y < 2^t ∧
    Conant.Bubble 2 (Conant.levels 2 (Conant.blank (ZMod (2^n))) t) x y ∧
    p ∈ Share.square t x y}

theorem theorem810 :
    volume (⋂ n : ℕ, ⋂ (_ : 1 ≤ n), bubbles n) = 0 ∧
    Tendsto (fun n => (volume (bubbles n)).toReal) atTop (𝓝 0) := by
  constructor
  · refine measure_mono_null ?_ Share.vanish.2
    intro p hp
    exact mem_iInter.mpr fun k => mem_iInter.mp (mem_iInter.mp hp (k+1)) (by omega)
  · rw [← Filter.tendsto_add_atTop_iff_nat 1]
    simpa only [bubbles,Share.region,unitPage,ENNReal.toReal_one,div_one] using realShare
end
end Cutoff
