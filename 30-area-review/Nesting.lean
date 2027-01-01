import Tiles
open MeasureTheory Filter Set Reach Escape Page Ink
open scoped ENNReal Topology
namespace Cutoff
noncomputable section

-- The level and both coordinates stay fixed when the modulus changes.
theorem nestedSquares {k l : ℕ} (kl : k ≤ l) (t : ℕ) :
    squares l t ⊆ squares k t := by
  classical
  intro g hg
  obtain ⟨b,whiteL⟩ := Finset.mem_filter.mp hg
  refine Finset.mem_filter.mpr ⟨b,?_⟩
  obtain ⟨x,y⟩ := Finset.mem_product.mp b
  have inside : Conant.Inside 2 t (loc []).1 (loc []).2 g.1 g.2 :=
    ⟨Nat.div_eq_of_lt (Finset.mem_range.mp x),Nat.div_eq_of_lt (Finset.mem_range.mp y)⟩
  obtain ⟨v,hl,he⟩ := suffix [] inside
  simp only [List.nil_append,Prod.mk.eta] at he
  subst t
  have w : white l v := by rw [white,he]; exact whiteL
  have w' : white k v := (whiteIff k v).mpr fun u =>
    dvd_trans (pow_dvd_pow (2:ℤ) (Nat.succ_le_succ kl)) ((whiteIff l v).mp w u)
  rw [white,he] at w'
  exact w'

-- Reuse this lemma with any fixed convention for assigning the cell edges.
theorem nestedUnion {α : Type} (s : ℕ → Grid → Set α) :
    Antitone (fun k => ⋃ t, ⋃ g ∈ squares k t, s t g) := by
  intro k l kl
  exact iUnion_mono fun t => iUnion_mono fun g =>
    iUnion_mono' fun h => ⟨nestedSquares kl t h,Subset.rfl⟩

theorem nullIntersection {α : Type} [MeasurableSpace α] {μ : Measure α}
    {s : ℕ → Set α} (lim : Tendsto (fun k => μ (s k)) atTop (𝓝 0)) :
    μ (⋂ k, s k) = 0 := by
  exact le_antisymm (ge_of_tendsto lim (Eventually.of_forall
    fun k => measure_mono (iInter_subset s k))) bot_le

theorem eventuallyOut {α : Type} [MeasurableSpace α] {μ : Measure α}
    {s : ℕ → Set α} (nested : Antitone s) (null : μ (⋂ k, s k) = 0) :
    ∀ᵐ z ∂μ, ∃ K : ℕ, ∀ k ≥ K, z ∉ s k := by
  apply ae_iff.mpr
  apply measure_mono_null _ null
  intro z h
  apply mem_iInter.mpr
  intro k
  by_contra hk
  exact h ⟨k,fun l hl hz => hk (nested hl hz)⟩
end
end Cutoff
