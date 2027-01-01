import Safety
import InkSize
open Reach Escape Page Ink MeasureTheory FloorBound
open scoped ENNReal
namespace Ladder
noncomputable section

def prob (S : Set Addr) := (law S).toReal

theorem mono {S T : Set Addr} (h : S ⊆ T) : prob S ≤ prob T :=
  ENNReal.toReal_mono (paired.fin _) (measure_mono h)

theorem positiveProb (S : Set Addr) : 0 ≤ prob S := ENNReal.toReal_nonneg

theorem decompose (S : Set Addr) (m : MeasurableSet S) (t : ℕ) :
    prob S = ∑ v : Word t, prob (S ∩ cyl (List.ofFn v)) := by
  have e : S = ⋃ v ∈ (Finset.univ : Finset (Word t)), S ∩ cell t v := by
    ext w
    simp only [Set.mem_iUnion,Set.mem_inter_iff,Finset.mem_univ,exists_true_left]
    exact ⟨fun h => ⟨cut t w,h,rfl⟩,fun ⟨_,h,_⟩ => h⟩
  have d : (↑(Finset.univ : Finset (Word t)) : Set (Word t)).PairwiseDisjoint
      (fun v => S ∩ cell t v) := by
    intro a _ b _ ne
    exact Set.disjoint_left.mpr fun _ ha hb => ne (Eq.trans (Eq.symm ha.2) hb.2)
  unfold prob
  conv => lhs; rw [e,measure_biUnion_finset d (fun v _ => m.inter (hm t v)),
    ENNReal.toReal_sum (fun _ _ => paired.fin _)]
  simp only [cellList]

theorem measCover (k t : ℕ) : MeasurableSet (covered k t) := by
  rw [tiled]
  exact MeasurableSet.biUnion (tiles k t).countable_toSet (fun v _ => hm _ _)

theorem below (k t : ℕ) : covered k t ⊆ B k := fun _ hw => ⟨t,hw⟩

theorem digitCell (u : Address) (k : ℕ) (h : white k u) : cyl u ⊆ covered k u.length := by
  intro w hw
  change white k (pre w u.length)
  rwa [(cellEq _ _).mp hw]

theorem noCover (u : Address) (k : ℕ) (h : ¬white k u) :
    covered k u.length ∩ cyl u = ∅ := by
  apply Set.eq_empty_of_forall_notMem
  intro w hw
  apply h
  rw [← (cellEq _ _).mp hw.2]
  exact hw.1

theorem shield (k : ℕ) : Disjoint (safe k Page.blank) (B k) := by
  rw [Formal.events]
  apply Set.disjoint_left.mpr
  intro w hw h
  obtain ⟨t,ht⟩ := Set.mem_iUnion.mp h
  change ‖orbit w t‖ ≤ dy (k+1) at ht
  rw [wordState] at ht
  have b := (hw t).trans ht
  unfold dy at b
  rw [pow_succ] at b
  have p := dypos k
  unfold dy at p
  linarith

theorem prefixSave (u : Address) (m : ℕ) (h : floorIndex u.length ≤ m) :
    saving * prob (cyl u) ≤ prob (safe m Page.blank ∩ cyl u) := by
  have p : 64 * dy m ≤ ‖walk Page.blank u (0,0)‖ :=
    (mul_le_mul_of_nonneg_left (pow_le_pow_of_le_one
      (by norm_num : (0:ℝ) ≤ 1/2) (by norm_num) h) (by norm_num)).trans (countFloor u)
  unfold prob
  rw [restartFloor,mul_comm]
  exact mul_le_mul_of_nonneg_left (save _ _ p) ENNReal.toReal_nonneg

theorem atTime (k t m : ℕ) (h : floorIndex t ≤ m) :
    saving * prob (covered k t) ≤ prob (safe m Page.blank ∩ covered k t) := by
  have hd : (↑(tiles k t) : Set (Word t)).PairwiseDisjoint (cell t) := by
    intro a _ b _ ne
    exact Set.disjoint_left.mpr fun _ ha hb => ne (Eq.trans (Eq.symm ha) hb)
  have ds : (↑(tiles k t) : Set (Word t)).PairwiseDisjoint (fun v => safe m Page.blank ∩ cell t v) :=
    fun i hi j hj ne => (hd hi hj ne).mono Set.inter_subset_right Set.inter_subset_right
  unfold prob
  rw [tiled,Set.inter_iUnion₂,measure_biUnion_finset ds
    (fun v _ => (FloorBound.measurable _ _).inter (hm t v)),
    measure_biUnion_finset hd (fun v _ => hm t v),ENNReal.toReal_sum (fun _ _ => paired.fin _),
    ENNReal.toReal_sum (fun _ _ => paired.fin _),Finset.mul_sum]
  apply Finset.sum_le_sum
  intro v _
  rw [← cellList]
  exact prefixSave _ _ (by simpa using h)

theorem shrink (k t m : ℕ) (km : k ≤ m) (h : floorIndex t ≤ m) :
    prob (B m) + saving * prob (covered k t) ≤ prob (B k) := by
  let S := safe m Page.blank ∩ covered k t
  have sub : B m ∪ S ⊆ B k := by
    apply Set.union_subset
    · rw [Formal.events,Formal.events]
      exact decreasing (Nat.succ_le_succ km)
    · exact Set.inter_subset_right.trans (below k t)
  have d : Disjoint (B m) S := (shield m).symm.mono_right Set.inter_subset_left
  refine (add_le_add_right (atTime k t m h) _).trans (le_trans ?_ (mono sub))
  unfold prob
  rw [measure_union d ((FloorBound.measurable _ _).inter (measCover _ _)),
    ENNReal.toReal_add (paired.fin _) (paired.fin _)]
end
end Ladder
