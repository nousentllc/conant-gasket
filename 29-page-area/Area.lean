import Closed
import Mathlib.Algebra.Order.Floor.Semifield
open Conant MeasureTheory Filter
open scoped Topology ENNReal
namespace Share
noncomputable section

-- The cell in column x and row y after t levels, on the unit page.
def square (t x y : ℕ) : Set (ℝ × ℝ) :=
  Set.Ico (x/2^t : ℝ) ((x+1)/2^t) ×ˢ Set.Ico (y/2^t : ℝ) ((y+1)/2^t)

-- All points of the blank page that lie in a bubble for 2^(k+1) colours.
def region (k : ℕ) : Set (ℝ × ℝ) :=
  {p | ∃ t x y : ℕ, x < 2^t ∧ y < 2^t ∧
    Bubble 2 (levels 2 (Conant.blank (ZMod (2^(k+1)))) t) x y ∧ p ∈ square t x y}

theorem side {t x : ℕ} {a : ℝ} :
    a ∈ Set.Ico (x/2^t : ℝ) ((x+1)/2^t) ↔ 0 ≤ a ∧ ⌊a*2^t⌋₊ = x := by
  have p : (0:ℝ) < 2^t := by positivity
  rw [Set.mem_Ico,div_le_iff₀ p,lt_div_iff₀ p]
  constructor
  · rintro ⟨h,g⟩
    have q : 0 ≤ a*2^t := (Nat.cast_nonneg x).trans h
    exact ⟨nonneg_of_mul_nonneg_left q p,(Nat.floor_eq_iff q).mpr ⟨h,g⟩⟩
  · rintro ⟨h,g⟩
    exact (Nat.floor_eq_iff (by positivity)).mp g

theorem inSquare {t x y : ℕ} {p : ℝ × ℝ} : p ∈ square t x y ↔
    (0 ≤ p.1 ∧ ⌊p.1*2^t⌋₊ = x) ∧ (0 ≤ p.2 ∧ ⌊p.2*2^t⌋₊ = y) := by
  rw [square,Set.mem_prod,side,side]

theorem refine (a : ℝ) (t s : ℕ) : ⌊a*2^(t+s)⌋₊ / 2^s = ⌊a*2^t⌋₊ := by
  have e : a*2^t = a*2^(t+s) / ((2^s : ℕ) : ℝ) := by
    rw [pow_add]; push_cast; field_simp
  rw [e,Nat.floor_div_natCast]

def layer (k t : ℕ) := ⋃ g ∈ Ink.squares k t, square t g.1 g.2

theorem regionLayers (k : ℕ) : region k = ⋃ t, layer k t := by
  ext p
  simp only [region,layer,Ink.squares,Set.mem_iUnion,Set.mem_ofPred_eq,Finset.mem_filter,
    Finset.mem_product,Finset.mem_range]
  constructor
  · rintro ⟨t,x,y,hx,hy,b,h⟩
    exact ⟨t,(x,y),⟨⟨hx,hy⟩,b⟩,h⟩
  · rintro ⟨t,g,⟨⟨hx,hy⟩,b⟩,h⟩
    exact ⟨t,g.1,g.2,hx,hy,b,h⟩

theorem grows (k : ℕ) : Monotone (layer k) := by
  intro t u h p hp
  obtain ⟨s,rfl⟩ := Nat.exists_eq_add_of_le h
  simp only [layer,Ink.squares,Set.mem_iUnion,Finset.mem_filter,Finset.mem_product,
    Finset.mem_range] at hp ⊢
  obtain ⟨g,⟨⟨hx,hy⟩,b⟩,hg⟩ := hp
  obtain ⟨⟨a,ax⟩,c,cy⟩ := inSquare.mp hg
  have ix := (refine p.1 t s).trans ax
  have iy := (refine p.2 t s).trans cy
  refine ⟨(⌊p.1*2^(t+s)⌋₊,⌊p.2*2^(t+s)⌋₊),⟨⟨?_,?_⟩,?_⟩,
    inSquare.mpr ⟨⟨a,rfl⟩,c,rfl⟩⟩
  · change ⌊p.1*2^(t+s)⌋₊ < 2^(t+s)
    rw [show (2:ℕ)^(t+s) = 2^t*2^s from pow_add 2 t s]
    exact (Nat.div_lt_iff_lt_mul (Nat.two_pow_pos s)).mp (by rwa [ix])
  · change ⌊p.2*2^(t+s)⌋₊ < 2^(t+s)
    rw [show (2:ℕ)^(t+s) = 2^t*2^s from pow_add 2 t s]
    exact (Nat.div_lt_iff_lt_mul (Nat.two_pow_pos s)).mp (by rwa [iy])
  · rw [levels_add]
    exact (bubble_iff_quiet (by decide) _ _ _).mpr
      (((bubble_iff_quiet (b:=2) (by decide) _ _ _).mp b).inside ⟨ix,iy⟩)

theorem squareArea (t x y : ℕ) : volume (square t x y) = ENNReal.ofReal (1/4^t) := by
  have e (z : ℕ) : ((z:ℝ)+1)/2^t - z/2^t = 1/2^t := by rw [← sub_div]; ring
  rw [square,Measure.volume_eq_prod,Measure.prod_prod,Real.volume_Ico,Real.volume_Ico,e,e,
    ← ENNReal.ofReal_mul (by positivity)]
  congr 1
  rw [div_mul_div_comm,one_mul,← mul_pow]
  norm_num

theorem squareMeas (t x y : ℕ) : MeasurableSet (square t x y) :=
  measurableSet_Ico.prod measurableSet_Ico

theorem layerArea (k t : ℕ) :
    (volume (layer k t)).toReal = ((Ink.squares k t).card : ℝ)/4^t := by
  have d : (↑(Ink.squares k t) : Set (ℕ × ℕ)).PairwiseDisjoint
      (fun g => square t g.1 g.2) := by
    intro a _ b _ h
    refine Set.disjoint_left.mpr fun p ha hb => h ?_
    obtain ⟨⟨_,u⟩,_,v⟩ := inSquare.mp ha
    obtain ⟨⟨_,w⟩,_,z⟩ := inSquare.mp hb
    exact Prod.ext (u.symm.trans w) (v.symm.trans z)
  rw [layer,measure_biUnion_finset d (fun g _ => squareMeas _ _ _)]
  simp only [squareArea]
  rw [Finset.sum_const,nsmul_eq_mul,ENNReal.toReal_mul,ENNReal.toReal_natCast,
    ENNReal.toReal_ofReal (by positivity),mul_one_div]

theorem onPage (k : ℕ) : region k ⊆ square 0 0 0 := by
  rintro p ⟨t,x,y,hx,hy,_,h⟩
  obtain ⟨⟨a,ax⟩,c,cy⟩ := inSquare.mp h
  have u := refine p.1 0 t
  have v := refine p.2 0 t
  rw [Nat.zero_add] at u v
  exact inSquare.mpr ⟨⟨a,by rw [← u,ax]; exact Nat.div_eq_of_lt hx⟩,
    c,by rw [← v,cy]; exact Nat.div_eq_of_lt hy⟩

theorem finite (k : ℕ) : volume (region k) ≠ ∞ := by
  apply ne_top_of_le_ne_top _ (measure_mono (onPage k))
  rw [squareArea]
  exact ENNReal.ofReal_ne_top

-- Area on the page equals the probability under independent fair digits.
theorem areaLaw (k : ℕ) : volume (region k) = Page.law (Ink.B k) := by
  have lim : Tendsto (fun t => (volume (layer k t)).toReal) atTop
      (𝓝 (volume (region k)).toReal) := by
    have a := tendsto_measure_iUnion_atTop (μ:=volume) (grows k)
    rw [← regionLayers] at a
    exact (ENNReal.tendsto_toReal (finite k)).comp a
  simp only [layerArea] at lim
  exact (ENNReal.toReal_eq_toReal_iff' (finite k) (measure_ne_top _ _)).mp
    (tendsto_nhds_unique lim (Ink.area k))

-- Theorem 8.10 of the paper. The share covered by bubbles tends to 0, and
-- almost no point lies in bubbles for every power of two.
theorem vanish : Tendsto (fun k => volume (region k)) atTop (𝓝 0) ∧
    volume (⋂ k, region k) = 0 := by
  have t : Tendsto (fun k => volume (region k)) atTop (𝓝 0) := by
    simpa only [areaLaw,Function.comp_def] using Jet.decay.2
  exact ⟨t,le_antisymm (ge_of_tendsto t (Eventually.of_forall
    fun k => measure_mono (Set.iInter_subset region k))) bot_le⟩

-- The boundary lines have area 0, so closed cells give the same share.
def closedSquare (t x y : ℕ) : Set (ℝ × ℝ) :=
  Set.Icc (x/2^t : ℝ) ((x+1)/2^t) ×ˢ Set.Icc (y/2^t : ℝ) ((y+1)/2^t)
def closedRegion (k : ℕ) : Set (ℝ × ℝ) :=
  {p | ∃ t x y : ℕ, x < 2^t ∧ y < 2^t ∧
    Bubble 2 (levels 2 (Conant.blank (ZMod (2^(k+1)))) t) x y ∧ p ∈ closedSquare t x y}

def grid : Set (ℝ × ℝ) :=
  ⋃ n : ℕ × ℕ, ({(n.1/2^n.2 : ℝ)} ×ˢ Set.univ) ∪ (Set.univ ×ˢ {(n.1/2^n.2 : ℝ)})
theorem gridNull : volume grid = 0 := by
  apply measure_iUnion_null
  intro n
  apply measure_union_null <;>
    rw [Measure.volume_eq_prod,Measure.prod_prod,Real.volume_singleton] <;> simp

theorem closedArea (k : ℕ) : volume (closedRegion k) = volume (region k) := by
  apply le_antisymm
  · have sub : closedRegion k ⊆ region k ∪ grid := by
      rintro p ⟨t,x,y,hx,hy,b,h⟩
      by_cases u : p.1 = ((x+1 : ℕ):ℝ)/2^t
      · exact Or.inr (Set.mem_iUnion.mpr ⟨(x+1,t),Or.inl ⟨u,trivial⟩⟩)
      by_cases v : p.2 = ((y+1 : ℕ):ℝ)/2^t
      · exact Or.inr (Set.mem_iUnion.mpr ⟨(y+1,t),Or.inr ⟨trivial,v⟩⟩)
      push_cast at u v
      exact Or.inl ⟨t,x,y,hx,hy,b,⟨h.1.1,lt_of_le_of_ne h.1.2 u⟩,
        ⟨h.2.1,lt_of_le_of_ne h.2.2 v⟩⟩
    exact (measure_mono sub).trans ((measure_union_le _ _).trans (by rw [gridNull,add_zero]))
  · apply measure_mono
    rintro p ⟨t,x,y,hx,hy,b,h⟩
    exact ⟨t,x,y,hx,hy,b,⟨h.1.1,h.1.2.le⟩,⟨h.2.1,h.2.2.le⟩⟩

theorem vanishClosed : Tendsto (fun k => volume (closedRegion k)) atTop (𝓝 0) := by
  simpa only [closedArea] using vanish.1
end
end Share
