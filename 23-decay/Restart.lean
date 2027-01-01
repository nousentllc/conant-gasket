import Uniform
open Reach Escape Mult Six MeasureTheory Filter
open scoped Topology
namespace Page
noncomputable section

theorem wordState (w : Addr) (t : ℕ) : orbit w t = walk blank (pre w t) := by
  induction t with
  | zero => simp [orbit,pre,walk]
  | succ t ih =>
    have E : pre w (t+1) = pre w t ++ [(w t)] := by
      rw [pre,List.ofFn_succ']
      simp [List.concat_eq_append,pre,cut]
      rfl
    rw [E,Escape.join,orbit,ih]; rfl

theorem staysOutside : stays blank ⊆ lostᶜ := by
  rintro w ⟨δ,hd,h⟩ hL
  obtain ⟨n,hn⟩ := ((tendsto_pow_atTop_nhds_zero_of_lt_one
    (by norm_num : (0:ℝ) ≤ 1/2) (by norm_num)).eventually (gt_mem_nhds hd)).exists
  obtain ⟨t,ht⟩ := Set.mem_iUnion.mp (Set.mem_iInter.mp hL n)
  change ‖orbit w t‖ ≤ dy n at ht
  rw [wordState] at ht
  exact (not_lt_of_ge ((h t).trans ht)) hn

theorem staysM (x : F) : MeasurableSet (stays x) := by
  have E : stays x =
      ⋃ n : ℕ, ⋂ t : ℕ, {w : Addr | dy n ≤ ‖walk x (pre w t)‖} := by
    ext w
    simp only [Set.mem_iUnion,Set.mem_iInter,Set.mem_ofPred_eq]
    constructor
    · rintro ⟨δ,hd,h⟩
      obtain ⟨n,hn⟩ := ((tendsto_pow_atTop_nhds_zero_of_lt_one
        (by norm_num : (0:ℝ) ≤ 1/2) (by norm_num)).eventually (gt_mem_nhds hd)).exists
      exact ⟨n,fun t => le_trans (le_of_lt hn) (h t)⟩
    · rintro ⟨n,h⟩
      exact ⟨dy n,dypos n,h⟩
  rw [E]
  apply MeasurableSet.iUnion
  intro n
  apply MeasurableSet.iInter
  intro t
  have eu : {w : Addr | dy n ≤ ‖walk x (pre w t)‖} =
      ⋃ v : Word t, ⋃ (_ : dy n ≤ ‖walk x (List.ofFn v)‖), cell t v := by
    ext w
    simp only [Set.mem_iUnion,cell,Set.mem_ofPred_eq]
    constructor
    · exact fun h => ⟨cut t w,h,rfl⟩
    · rintro ⟨v,h,rfl⟩
      exact h
  rw [eu]
  exact MeasurableSet.iUnion fun v => MeasurableSet.iUnion fun _ => hm t v

-- A finite antichain of first hits. Different words may have different lengths.
def Hits (n r : ℕ) (ρ : ℝ) (μ : Measure Addr) (x : F) : Prop :=
  ∃ S : Finset Address, (↑S : Set Address).PairwiseDisjoint cyl ∧
    (∀ u ∈ S, qualifies n r (walk x u)) ∧ ρ ≤ ∑ u ∈ S, (μ (cyl u)).toReal

theorem restart {μ : Measure Addr} (good : Good signal) (fair : Fair μ)
    (n r : ℕ) (ρ : ℝ) (x : F) (h : Hits n r ρ μ x) :
    ρ * (1/budget n r) ≤ (μ (stays x)).toReal := by
  obtain ⟨S,hd,hq,mass⟩ := h
  have ds : (↑S : Set Address).PairwiseDisjoint (fun u => stays x ∩ cyl u) :=
    fun i hi j hj ne => (hd hi hj ne).mono Set.inter_subset_right Set.inter_subset_right
  have sub : (⋃ u ∈ S, stays x ∩ cyl u) ⊆ stays x := by
    rw [← Set.inter_iUnion₂]
    exact Set.inter_subset_left
  have H := ENNReal.toReal_mono (fair.fin _) (measure_mono (μ:=μ) sub)
  rw [measure_biUnion_finset ds (fun v _ => (staysM x).inter (cylM v)),
    ENNReal.toReal_sum (fun _ _ => fair.fin _)] at H
  apply le_trans _ H
  have B := budgetPos n r
  apply (mul_le_mul_of_nonneg_right mass (by positivity : (0:ℝ) ≤ 1 / budget n r)).trans
  rw [Finset.sum_mul]
  apply Finset.sum_le_sum
  intro u hu
  rw [fair.restart]
  exact mul_le_mul_of_nonneg_left (cornerMass good fair n r _ (hq u hu)) ENNReal.toReal_nonneg

theorem fromHits {μ : Measure Addr} (good : Good signal) (fair : Fair μ)
    (n r : ℕ) (ρ : ℝ) (hp : 0 < ρ)
    (hits : ∀ u, Hits n r ρ μ (walk blank u))
    (B : ℕ → Set Addr) (ready : ∀ k, B k ≤ᵐ[μ] ever k) :
    Tendsto (μ ∘ B) atTop (𝓝 0) := by
  have H := budgetPos n r
  apply bubbleLimit μ fair.fin (ρ*(1/budget n r)) (by positivity) _ B ready
  intro t v
  let u := List.ofFn v
  have e : cyl u = cell t v := by
    ext w
    change cut _ w = _ ↔ cut _ w = _
    constructor
    · intro h
      funext i
      have hu : i.val < u.length := by simp [u]
      have a := congrFun h ⟨i.val,hu⟩
      change w i.val = v i
      simpa [cut,u] using a
    · intro h
      funext i
      have hu : i.val < t := by have := i.isLt; simpa [u] using this
      have a := congrFun h ⟨i.val,hu⟩
      simpa [u,cut] using a
  rw [← e,mul_comm]
  have sub : stays blank ∩ cyl u ⊆ cyl u \ lost :=
    fun _ hw => ⟨hw.2, staysOutside hw.1⟩
  have U := ENNReal.toReal_mono (fair.fin _) (measure_mono (μ:=μ) sub)
  rw [fair.restart] at U
  exact (mul_le_mul_of_nonneg_left (restart good fair n r ρ _ (hits u))
    ENNReal.toReal_nonneg).trans U
end
end Page
