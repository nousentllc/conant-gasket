import Origin
open MeasureTheory Filter Six Reach Escape
open scoped Topology
namespace Page
noncomputable section

-- A class can be arbitrary. Only its value on the finite-prefix state is tested.
variable (C : F → Prop)
def gate (n t : ℕ) := {w : Addr | w ∈ hit n t ∧ C (orbit w t)}
def firstGate (n t : ℕ) := {w : Addr | w ∈ gate C n t ∧ ∀ s < t, w ∉ gate C n s}
def gates (n : ℕ) := ⋃ t, firstGate C n t

theorem allGates (n : ℕ) : gates C n = ⋃ t, gate C n t := by
  classical
  ext w
  simp only [gates,Set.mem_iUnion]
  exact ⟨fun ⟨t,h⟩ => ⟨t,h.1⟩, fun h => ⟨Nat.find h,Nat.find_spec h,
    fun _ hs => Nat.find_min h hs⟩⟩

open Classical in
def chosen (n t : ℕ) : Finset (Word t) :=
  Finset.univ.filter fun v => ∃ w ∈ firstGate C n t, cut t w = v

theorem splitGate (n t : ℕ) :
    firstGate C n t = ⋃ v ∈ chosen C n t, cell t v := by
  classical
  ext w
  simp only [Set.mem_iUnion,chosen,Finset.mem_filter,Finset.mem_univ,true_and]
  constructor
  · exact fun h => ⟨_,⟨w,h,rfl⟩,rfl⟩
  rintro ⟨v,⟨u,hu,he⟩,hv⟩
  have eq : cut t w = cut t u := Eq.trans hv he.symm
  have eq' (s : ℕ) (hs : s ≤ t) : w ∈ gate C n s ↔ u ∈ gate C n s := by
    have hh : cut s w = cut s u := funext fun i => congrFun eq ⟨i.val,by omega⟩
    simp only [gate, hit, Set.mem_ofPred_eq, localOrbit s w u hh]
  exact ⟨(eq' _ le_rfl).mpr hu.1,fun s h hx => hu.2 _ h ((eq' _ h.le).mp hx)⟩

theorem firstMeas (n t : ℕ) : MeasurableSet (firstGate C n t) := by
  rw [splitGate]
  exact MeasurableSet.biUnion (chosen C n t).countable_toSet (fun v _ => hm t v)

theorem firstDis (n : ℕ) (s : Finset ℕ) :
    (s : Set ℕ).PairwiseDisjoint (firstGate C n) := by
  intro i _ j _ ne
  apply Set.disjoint_left.mpr
  intro w hi hj
  rcases ne.lt_or_gt with h|h
  · exact hj.2 i h hi.1
  · exact hi.2 j h hj.1

theorem subseqNull {μ : Measure Addr} (fair : Fair μ)
    (c : ℝ) (hc : 0 < c)
    (save : ∀ u, C (walk blank u) → c ≤ (μ (stays (walk blank u))).toReal) :
    μ (⋂ n, gates C n) = 0 := by
  classical
  let E := ⋂ n, gates C n
  have mg (n) : MeasurableSet (gates C n) := MeasurableSet.iUnion (firstMeas C n)
  have me : MeasurableSet E := MeasurableSet.iInter mg
  have sub : E ⊆ lost := by
    apply Set.iInter_mono
    intro n
    rw [allGates]
    exact Set.iUnion_mono fun t _ h => h.1
  have dec : Antitone (gates C) := by
    intro i j h
    rw [allGates,allGates]
    exact Set.iUnion_mono fun t _ hx => ⟨le_trans (show _ ≤ dy j from hx.1)
      (pow_le_pow_of_le_one (by norm_num) (by norm_num) h),hx.2⟩
  let A (n t : ℕ) := ⋃ i ∈ Finset.range t, firstGate C n i
  have inc (n) : Monotone (A n) :=
    fun _ _ h => Set.biUnion_subset_biUnion_left (Finset.range_mono h)
  have cover (n) : (⋃ t, A n t) = gates C n := by
    apply Set.Subset.antisymm
    · exact Set.iUnion_subset fun _ => Set.iUnion₂_subset fun i _ =>
        Set.subset_iUnion (firstGate C n) i
    · exact Set.iUnion_subset fun i => Set.subset_iUnion_of_subset (i+1)
        (Set.subset_iUnion₂_of_subset i (Finset.mem_range.mpr (Nat.lt_succ_self i)) Set.Subset.rfl)
  refine (Bubble.cylinderDecay μ _ mg dec fair.fin A inc cover (1-c) (by linarith) ?_).1
  intro n t
  apply Bubble.prefixUnion μ E me _ _ (firstDis C n (Finset.range t))
    (fun i _ => firstMeas C n i) fair.fin
  intro i _
  have hd : (↑(chosen C n i) : Set (Word i)).PairwiseDisjoint (cell i) := by
    intro a _ b _ h
    exact Set.disjoint_left.mpr fun _ ha hb => h (Eq.trans (Eq.symm ha) hb)
  rw [splitGate, Set.inter_iUnion]
  simp only [Set.inter_iUnion]
  have hd' : (↑(chosen C n i) : Set (Word i)).PairwiseDisjoint (fun v => E ∩ cell i v) :=
    fun _ ha _ hb h => (hd ha hb h).mono Set.inter_subset_right Set.inter_subset_right
  rw [measure_biUnion_finset hd' (fun v _ => me.inter (hm i v)),
    measure_biUnion_finset hd (fun v _ => hm i v),ENNReal.toReal_sum (fun _ _ => fair.fin _),
    ENNReal.toReal_sum (fun _ _ => fair.fin _),Finset.mul_sum]
  apply Finset.sum_le_sum
  intro v hv
  obtain ⟨w,hw,rfl⟩ := (Finset.mem_filter.mp hv).2
  have h : C (orbit w i) := hw.1.2
  rw [wordState] at h
  rw [← cellList]
  have sm : stays blank ∩ cyl (pre w i) ⊆ cyl (pre w i) \ E :=
    fun _ hx => ⟨hx.2, fun hE => staysOutside hx.1 (sub hE)⟩
  have U := ENNReal.toReal_mono (fair.fin _) (measure_mono (μ:=μ) sm)
  rw [fair.restart] at U
  have V := (mul_le_mul_of_nonneg_left (save _ h) ENNReal.toReal_nonneg).trans U
  have eq := congrArg ENNReal.toReal (measure_inter_add_sdiff (μ:=μ) (cyl (pre w i)) me)
  rw [ENNReal.toReal_add (fair.fin _) (fair.fin _), Set.inter_comm] at eq
  change (μ (E ∩ cyl (pre w i))).toReal ≤ (1-c) * (μ (cyl (pre w i))).toReal
  linarith


def recurrent (w : Addr) (D : F → Prop) := ∀ b : ℕ, ∃ t ≥ b, D (orbit w t)

theorem recurrentNull {ι : Type} [Countable ι] {μ : Measure Addr} (fair : Fair μ)
    (D : ι → F → Prop) (c : ι → ℝ) (hc : ∀ i, 0 < c i)
    (save : ∀ i u, D i (walk blank u) → c i ≤ (μ (stays (walk blank u))).toReal) :
    μ {w | w ∈ lost ∧ ∃ i, recurrent w (D i)} = 0 := by
  have Z : μ (⋃ i, ⋂ n, gates (D i) n) = 0 :=
    measure_iUnion_null fun i => subseqNull (D i) fair _ (hc i) (save i)
  apply measure_mono_null _ Z
  rintro w ⟨hw,i,hi⟩
  apply Set.mem_iUnion.mpr
  refine ⟨i,Set.mem_iInter.mpr (fun n => ?_)⟩
  obtain ⟨b,hb⟩ := Set.mem_iUnion.mp (Set.mem_iInter.mp hw n)
  obtain ⟨t,ht,hd⟩ := hi b
  rw [allGates]
  exact Set.mem_iUnion.mpr ⟨t,increasing n ht hb,hd⟩

-- Almost every lost path eventually misses each fixed size and relative threshold.
theorem drift : ∀ᵐ w ∂law, w ∈ lost → ∀ R r, ∃ b, ∀ t ≥ b,
    ¬ qualifies R r (orbit w t) := by
  have Z := recurrentNull paired (fun p : ℕ × ℕ => qualifies p.1 p.2)
    (fun p => 1 / budget p.1 p.2) (fun p => one_div_pos.mpr (budgetPos _ _))
    (fun _ _ h => cornerMass Cal.good paired _ _ _ h)
  filter_upwards [measure_eq_zero_iff_ae_notMem.mp Z] with w hw
  intro h R r
  by_contra! bad
  exact hw ⟨h,(R,r),bad⟩

theorem decayOfReturns {ι : Type} [Countable ι] (D : ι → F → Prop) (c : ι → ℝ)
    (hc : ∀ i, 0 < c i)
    (save : ∀ i u, D i (walk blank u) → c i ≤ (law (stays (walk blank u))).toReal)
    (back : ∀ᵐ w ∂law, w ∈ lost → ∃ i, recurrent w (D i)) :
    Tendsto (law ∘ ever) atTop (𝓝 0) := by
  have Z := recurrentNull paired D c hc save
  have z : law lost = 0 := by
    apply measure_eq_zero_iff_ae_notMem.mpr
    filter_upwards [back,measure_eq_zero_iff_ae_notMem.mp Z] with w h hw
    exact fun u => hw ⟨u,h u⟩
  have l := tendsto_measure_iInter_atTop (μ := law)
    (fun n => (measured n).nullMeasurableSet) decreasing ⟨0,paired.fin _⟩
  rw [show law (⋂ n, ever n) = 0 from z] at l
  exact l
end
end Page
