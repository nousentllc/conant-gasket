import Cells
open Reach Escape Six Page Conant MeasureTheory Filter
open scoped Topology ENNReal
namespace Ink
noncomputable section
def covered (k t : ℕ) := {w : Addr | white k (pre w t)}
open Classical in
def tiles (k t : ℕ) : Finset (Word t) :=
  Finset.univ.filter fun v => white k (List.ofFn v)

theorem persists {k : ℕ} {u : Address} (h : white k u) (v : Address) :
    white k (u++v) := by
  have q := (bubble_iff_quiet (b:=2) (by decide) _ _ _).mp h
  unfold white
  rw [sheetAppend]
  exact (bubble_iff_quiet (by decide) _ _ _).mpr (q.inside (descendant u v))

theorem more (k : ℕ) : Monotone (covered k) := by
  intro s t h w hw
  change white k (pre w t)
  obtain ⟨v,hv⟩ := nest w h
  rw [← hv]
  exact persists hw v

theorem tiled (k t : ℕ) : covered k t = ⋃ v ∈ tiles k t, cell t v := by
  classical
  ext w
  simp only [Set.mem_iUnion,tiles,Finset.mem_filter,Finset.mem_univ,true_and]
  constructor
  · exact fun h => ⟨cut t w,h,rfl⟩
  · rintro ⟨v,h,hv⟩
    change cut t w = v at hv
    change white k (List.ofFn (cut t w))
    rwa [hv]

theorem totalSet (k : ℕ) : B k = ⋃ t, covered k t := by
  ext w
  simp only [B,Set.mem_iUnion,covered,Set.mem_ofPred_eq]

theorem measurableB (k : ℕ) : MeasurableSet (B k) := by
  rw [totalSet]
  apply MeasurableSet.iUnion
  intro t
  rw [tiled]
  exact MeasurableSet.biUnion (tiles k t).countable_toSet (fun v _ => hm t v)

theorem cellArea (t : ℕ) (v : Word t) : (law (cell t v)).toReal = 1 / 4^t := by
  have a := paired.mass (List.ofFn v)
  rw [cellList,List.length_ofFn,mul_comm] at a
  exact (eq_div_iff (by positivity)).mpr a

theorem share (k t : ℕ) :
    (law (covered k t)).toReal = ((tiles k t).card : ℝ)/4^t := by
  have hd : (↑(tiles k t) : Set (Word t)).PairwiseDisjoint (cell t) := by
    intro a _ b _ h
    exact Set.disjoint_left.mpr fun _ ha hb => h (Eq.trans (Eq.symm ha) hb)
  rw [tiled,measure_biUnion_finset hd (fun v _ => hm t v),
    ENNReal.toReal_sum (fun _ _ => paired.fin _)]
  simp only [cellArea,Finset.sum_const,nsmul_eq_mul,mul_one_div]

theorem bubbleShare (k : ℕ) :
    Tendsto (fun t => ((tiles k t).card : ℝ)/4^t) atTop (𝓝 (law (B k)).toReal) := by
  rw [totalSet]
  have a := tendsto_measure_iUnion_atTop (μ:=law) (more k)
  have b := (ENNReal.tendsto_toReal (paired.fin _)).comp a
  simpa only [Function.comp_def,share] using b
end
end Ink
