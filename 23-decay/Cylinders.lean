import Multiplier
import Vanish
open Six Reach Mult MeasureTheory Filter
open scoped Topology
namespace Page
noncomputable section

abbrev Digit := Bool × Bool
abbrev Addr := ℕ → Digit
abbrev Word (t : ℕ) := Fin t → Digit
def cut (t : ℕ) (w : Addr) : Word t := fun i => w i.val
def cell (t : ℕ) (v : Word t) := {w : Addr | cut t w = v}
def init (k : Grid) : K := if k = (0,0) then 1 else 0
def blank : F := (⟨⟨init,continuous_of_discreteTopology⟩,by
  apply Filter.EventuallyEq.tendsto
  rw [cocompact_eq_cofinite]
  filter_upwards [show ∀ᶠ k : Grid in cofinite, k ≠ (0,0) from
    eventually_cofinite.mpr (by simp)] with k hk
  simp [init,hk]⟩ : F) + tau

def orbit (w : Addr) : ℕ → F
  | 0 => blank
  | n+1 => T tau unit (w n).1 (w n).2 (orbit w n)
theorem localOrbit (t : ℕ) (w u : Addr) (h : cut t w = cut t u) :
    orbit w t = orbit u t := by
  induction t with
  | zero => rfl
  | succ t ih =>
    have a : w t = u t := congrFun h ⟨t,by omega⟩
    have b : cut t w = cut t u := funext fun i => congrFun h ⟨i.val,by omega⟩
    rw [orbit,orbit,a,ih b]

def hit (n t : ℕ) := {w : Addr | ‖orbit w t‖ ≤ dy n}
def ever (n : ℕ) := ⋃ t, hit n t
def lost := ⋂ n, ever n
theorem increasing (n : ℕ) : Monotone (hit n) := by
  apply monotone_nat_of_le_succ
  intro t w hw
  exact (concrete (w t).1 (w t).2 (orbit w t)).trans hw

theorem decreasing : Antitone ever := by
  intro a b hab w hw
  obtain ⟨t,ht⟩ := Set.mem_iUnion.mp hw
  refine Set.mem_iUnion.mpr ⟨t,?_⟩
  exact le_trans (show ‖orbit w t‖ ≤ dy b from ht)
    (pow_le_pow_of_le_one (by norm_num) (by norm_num) hab)

open Classical in
def selected (n t : ℕ) : Finset (Word t) :=
  Finset.univ.filter fun v => ∃ w ∈ hit n t, cut t w = v

theorem partition (n t : ℕ) :
    hit n t = ⋃ v ∈ selected n t, cell t v := by
  classical
  ext w
  simp only [Set.mem_iUnion,selected,Finset.mem_filter,Finset.mem_univ,true_and]
  constructor
  · intro h
    exact ⟨cut t w,⟨w,h,rfl⟩,rfl⟩
  · rintro ⟨v,⟨u,hu,he⟩,hv⟩
    change ‖orbit w t‖ ≤ _
    rw [localOrbit t w u (Eq.trans hv he.symm)]
    exact hu

variable (μ : Measure Addr)
theorem hm (t : ℕ) (v : Word t) : MeasurableSet (cell t v) :=
  (show Measurable (cut t) from Measurable.of_eval (fun i => measurable_pi_apply i.val)) (measurableSet_singleton v)
theorem measured (n : ℕ) : MeasurableSet (ever n) := by
  apply MeasurableSet.iUnion
  intro t
  rw [partition]
  exact MeasurableSet.biUnion (selected n t).countable_toSet (fun v _ => hm t v)

theorem decay (fin : ∀ D, μ D ≠ ⊤) (c : ℝ) (hc : 0 < c)
    (avoid : ∀ t v, c * (μ (cell t v)).toReal ≤ (μ (cell t v \ lost)).toReal) :
    μ lost = 0 ∧ Tendsto (μ ∘ ever) atTop (𝓝 0) := by
  have he : MeasurableSet lost := MeasurableSet.iInter (measured)
  apply Bubble.cylinderDecay μ ever (measured) decreasing fin hit increasing
    (fun _ => rfl) (1-c) (by linarith)
  intro n t
  change (μ (lost ∩ hit n t)).toReal ≤ _
  have hd : (↑(selected n t) : Set (Word t)).PairwiseDisjoint (cell t) := by
    intro a _ b _ h
    exact Set.disjoint_left.mpr fun _ ha hb => h (Eq.trans (Eq.symm ha) hb)
  rw [partition, Set.inter_iUnion]
  simp only [Set.inter_iUnion]
  have hd' : (↑(selected n t) : Set (Word t)).PairwiseDisjoint (fun v => lost ∩ cell t v) :=
    fun i hi j hj h => (hd hi hj h).mono Set.inter_subset_right Set.inter_subset_right
  rw [measure_biUnion_finset hd' (fun v _ => he.inter (hm t v)),
    measure_biUnion_finset hd (fun v _ => hm t v),ENNReal.toReal_sum (fun _ _ => fin _),
    ENNReal.toReal_sum (fun _ _ => fin _),Finset.mul_sum]
  apply Finset.sum_le_sum
  intro v _
  have eq := congrArg ENNReal.toReal (measure_inter_add_sdiff (μ:=μ) (cell t v) he)
  rw [ENNReal.toReal_add (fin _) (fin _), Set.inter_comm] at eq
  linarith [avoid t v]

theorem bubbleLimit (fin : ∀ D, μ D ≠ ⊤) (c : ℝ) (hc : 0 < c)
    (avoid : ∀ t v, c * (μ (cell t v)).toReal ≤ (μ (cell t v \ lost)).toReal)
    (B : ℕ → Set Addr) (ready : ∀ n, B n ≤ᵐ[μ] ever n) :
    Tendsto (μ ∘ B) atTop (𝓝 0) :=
  tendsto_of_tendsto_of_tendsto_of_le_of_le tendsto_const_nhds
    (decay μ fin c hc avoid).2 (fun _ => bot_le) (fun n => measure_mono_ae (ready n))

end
end Page
