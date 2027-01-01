import Prepend
open Reach Escape Mult Six MeasureTheory Filter
open scoped Topology ENNReal
namespace Page
noncomputable section

def level (x : F) (u : Address) (n t : ℕ) :=
  {w : Addr | dy n ≤ ‖walk x (pre w t)‖} ∩ cyl u
def hold (x : F) (u : Address) (n : ℕ) := ⋂ t, level x u n t
theorem down (x : F) (u : Address) (n : ℕ) : Antitone (level x u n) :=
  fun _ _ h w hw => ⟨le_trans hw.1 (less w x h),hw.2⟩
theorem up (x : F) (u : Address) : Monotone (hold x u) := by
  intro a b h w hw
  apply Set.mem_iInter.mpr
  intro t
  have V := Set.mem_iInter.mp hw t
  exact ⟨le_trans (pow_le_pow_of_le_one (by norm_num : (0:ℝ) ≤ 1/2) (by norm_num) h)
    V.1,V.2⟩
theorem cover (x : F) (u : Address) : ⋃ n, hold x u n = stays x ∩ cyl u := by
  ext w
  constructor
  · intro h
    obtain ⟨n,hn⟩ := Set.mem_iUnion.mp h
    exact ⟨⟨dy n,dypos n,fun t => (Set.mem_iInter.mp hn t).1⟩,(Set.mem_iInter.mp hn 0).2⟩
  · rintro ⟨⟨δ,hd,h⟩,hw⟩
    obtain ⟨n,hn⟩ := ((tendsto_pow_atTop_nhds_zero_of_lt_one
        (by norm_num : (0:ℝ) ≤ 1/2) (by norm_num)).eventually (gt_mem_nhds hd)).exists
    exact Set.mem_iUnion.mpr ⟨n,Set.mem_iInter.mpr fun t => ⟨le_trans (le_of_lt hn) (h t),hw⟩⟩

theorem cellList {t : ℕ} (v : Word t) : cyl (List.ofFn v) = cell t v := by
  ext w
  rw [cellEq,List.length_ofFn,pre]
  change List.ofFn _ = List.ofFn _ ↔ cut t w = v
  exact List.ofFn_injective.eq_iff

theorem pieces (x : F) (u : Address) (n t : ℕ) :
    ∃ S : Finset (Word (t+u.length)), level x u n t = ⋃ v ∈ S, cell _ v := by
  classical
  let m := t+u.length
  refine ⟨Finset.univ.filter (fun v => ∃ w ∈ level x u n t, cut m w = v),?_⟩
  ext w
  simp only [Set.mem_iUnion,Finset.mem_filter,Finset.mem_univ,true_and]
  constructor
  · exact fun h => ⟨cut m w,⟨w,h,rfl⟩,rfl⟩
  · rintro ⟨v,⟨z,hz,h⟩,hv⟩
    have short (k : ℕ) (hk : k ≤ m) : pre w k = pre z k := by
      have a : cut m w = cut m z := Eq.trans hv h.symm
      have b : cut k w = cut k z := funext fun i => congrFun a ⟨i.val,by omega⟩
      exact congrArg List.ofFn b
    refine ⟨?_,?_⟩
    · change dy n ≤ ‖walk x (pre w t)‖
      rw [short t (by unfold m; omega)]
      exact hz.1
    · rw [cellEq,short u.length (by unfold m;omega)]
      exact (cellEq _ _).mp hz.2

def pull (d : Digit) (E : Set Addr) := shift ⁻¹' E ∩ headIs d
theorem pullM (d : Digit) {E : Set Addr} (h : MeasurableSet E) :
    MeasurableSet (pull d E) :=
  (shiftM h).inter ((show Measurable (fun w : Addr => w 0) from measurable_pi_apply 0) (measurableSet_singleton d))

variable (μ : Measure Addr)
def ratio (d : Digit) (E : Set Addr) := 4 * (μ (pull d E)).toReal = (μ E).toReal

theorem unionRatio (d : Digit) (fin : ∀ E, μ E ≠ ⊤)
    (h : ∀ u, ratio μ d (cyl u)) {t : ℕ} (S : Finset (Word t)) :
    ratio μ d (⋃ v ∈ S, cell t v) := by
  have hd : (↑S : Set (Word t)).PairwiseDisjoint (cell t) := by
    intro a _ b _ ne
    exact Set.disjoint_left.mpr fun _ ha hb => ne (Eq.trans (Eq.symm ha) hb)
  have pd : (↑S : Set (Word t)).PairwiseDisjoint (fun v => pull d (cell t v)) := by
    intro a ha b hb ne
    exact Set.disjoint_left.mpr fun _ hw hw' =>
      (Set.disjoint_left.mp (hd ha hb ne)) hw.1 hw'.1
  have eq : pull d (⋃ v ∈ S, cell t v) = ⋃ v ∈ S, pull d (cell t v) := by
    simp only [pull,Set.preimage_iUnion,Set.iUnion_inter]
  rw [ratio,eq,measure_biUnion_finset pd (fun v _ => pullM d (hm t v)),
    measure_biUnion_finset hd (fun v _ => hm t v),ENNReal.toReal_sum (fun _ _ => fin _),
    ENNReal.toReal_sum (fun _ _ => fin _),Finset.mul_sum]
  apply Finset.sum_congr rfl
  intro v _
  rw [← cellList]
  exact h _
end
end Page

namespace Page
open MeasureTheory Filter
open scoped Topology ENNReal
noncomputable section

variable {μ : Measure Addr}
theorem ratioLim (d : Digit) (A : ℕ → Set Addr) (B : Set Addr)
    (fin : ∀ E, μ E ≠ ⊤)
    (l : Tendsto (μ ∘ A) atTop (𝓝 (μ B)))
    (r : Tendsto (μ ∘ (pull d ∘ A)) atTop (𝓝 (μ (pull d B))))
    (h : ∀ t, ratio μ d (A t)) : ratio μ d B := by
  have L := (ENNReal.tendsto_toReal (fin B)).comp l
  have R := (ENNReal.tendsto_toReal (fin (pull d B))).comp r
  exact tendsto_nhds_unique ((tendsto_const_nhds.mul R).congr'
    (Eventually.of_forall h) : Tendsto (fun t => (μ (A t)).toReal) atTop
      (𝓝 (4 * (μ (pull d B)).toReal))) L

theorem massFair (one : μ Set.univ = 1)
    (mass : ∀ u, (4:ℝ)^List.length u * (μ (cyl u)).toReal = 1) : Fair μ := by
  have fin (E : Set Addr) : μ E ≠ ⊤ :=
    ne_of_lt (lt_of_le_of_lt ((measure_mono (Set.subset_univ E)).trans one.le) (by simp))
  have step (d : Digit) (u : Address) : ratio μ d (cyl u) := by
    rw [ratio,pull,← consCell]
    apply mul_left_cancel₀ (by positivity : (4:ℝ)^u.length ≠ 0)
    rw [← mul_assoc,← pow_succ,← List.length_cons (a:=d),mass,mass]
  refine fairFromPieces μ one step ?_
  intro d x u
  have H (n : ℕ) : ratio μ d (hold x u n) := by
    have m (t : ℕ) : MeasurableSet (level x u n t) := by
      obtain ⟨S,h⟩ := pieces x u n t
      rw [h]
      exact MeasurableSet.biUnion S.countable_toSet (fun v _ => hm _ _)
    apply ratioLim d (level x u n) _ fin
    · exact tendsto_measure_iInter_atTop (fun t => (m t).nullMeasurableSet)
        (down x u n) ⟨0,fin _⟩
    · have mon : Antitone (pull d ∘ level x u n) :=
        fun _ _ h _ hh => ⟨down x u n h hh.1,hh.2⟩
      have eq : pull d (hold x u n) = ⋂ t, pull d (level x u n t) := by
        ext w
        simp only [hold,pull,Set.mem_inter_iff,Set.mem_preimage,Set.mem_iInter]
        exact ⟨fun h t => ⟨h.1 t,h.2⟩,fun h => ⟨fun t => (h t).1,(h 0).2⟩⟩
      rw [eq]
      exact tendsto_measure_iInter_atTop (fun t => (pullM d (m t)).nullMeasurableSet)
        mon ⟨0,fin _⟩
    · intro t
      obtain ⟨S,h⟩ := pieces x u n t
      rw [h]
      exact unionRatio μ d fin (step d) S
  change ratio μ d (stays x ∩ cyl u)
  rw [← cover]
  apply ratioLim d (hold x u) _ fin (tendsto_measure_iUnion_atTop (up x u)) _ H
  have mm : Monotone (pull d ∘ hold x u) :=
    fun _ _ h _ hh => ⟨up x u h hh.1,hh.2⟩
  have eq : pull d (⋃ n, hold x u n) = ⋃ n, pull d (hold x u n) := by
    simp only [pull,Set.preimage_iUnion,Set.iUnion_inter]
  rw [eq]
  exact tendsto_measure_iUnion_atTop mm
end
end Page
