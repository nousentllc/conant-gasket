import EscapeTest
import Defect
import Tiles
open Six Reach Escape Page MeasureTheory Filter
open scoped Topology
namespace Bit
noncomputable section

-- Apply countable recurrence to the light alternative as well. No origin
-- identity is needed when the zero state is explicitly allowed.
def soft (R : ℕ) (x : F) := x ≠ 0 ∧ ∃ a, topAt R x a ∧ light R x ‖x a‖
def softSoon (R N : ℕ) (x : F) := ∃ u : Address, u.length ≤ N ∧ soft R (walk x u)

theorem softBound (R N : ℕ) (x : F) (h : softSoon R N x) :
    (1/budget (R+1) (R+2))/4^N ≤ (law (stays x)).toReal := by
  obtain ⟨u,hu,ne,a,ha,l⟩ := h
  apply prefixMass hu
  exact weakMass Cal.good paired R 0 _ (coreWeak R _ _ ha l ne)

theorem hardOnly : ∀ᵐ w ∂law, w ∈ lost → ∀ R N, ∃ b, ∀ t ≥ b,
    ¬softSoon R N (orbit w t) := by
  have z := recurrentNull paired (fun p : ℕ × ℕ => softSoon p.1 p.2)
    (fun p => (1/budget (p.1+1) (p.1+2))/4^p.2)
    (fun p => div_pos (one_div_pos.mpr (budgetPos _ _)) (by positivity))
    (fun _ _ => softBound _ _ _)
  filter_upwards [measure_eq_zero_iff_ae_notMem.mp z] with w hw
  intro h R N
  by_contra! bad
  exact hw ⟨h,(R,N),bad⟩

-- If Origin holds, every descendant of a finite prefix is nonzero.
theorem hardTrees (idn : Ink.Origin) :
    ∀ᵐ w ∂law, w ∈ lost → ∀ R N : ℕ, ∃ b : ℕ, ∀ t ≥ b,
      ∀ u : Address, u.length ≤ N →
      let x := walk (orbit w t) u
      x ≠ 0 ∧ thin x ∧ ∀ a, topAt R x a → ¬light R x ‖x a‖ := by
  filter_upwards [hardOnly,obstruction] with w hw ht
  intro l R N
  obtain ⟨i,hi⟩ := hw l R N
  obtain ⟨j,hj⟩ := ht l N
  refine ⟨max i j,?_⟩
  intro t hb u hu
  have ne : walk (orbit w t) u ≠ 0 := by
    rw [wordState,← Escape.join]
    exact Ink.nonzero idn _
  exact ⟨ne,hj t (by omega) u hu,fun a ha h => hi t (by omega) ⟨u,hu,ne,a,ha,h⟩⟩

def NoHardTrees := ∃ R N : ℕ, ∀ v : Address, ∃ u : Address, u.length ≤ N ∧
  let x := walk (walk blank v) u
  ¬thin x ∨ soft R x

theorem hardDecay (h : Ink.Origin) (net : NoHardTrees) :
    Tendsto (law ∘ Ink.B) atTop (𝓝 0) := by
  obtain ⟨R,N,exitTree⟩ := net
  apply recurrentDecay h
  filter_upwards [hardTrees h] with w hw
  intro l
  obtain ⟨b,hb⟩ := hw l R N
  obtain ⟨u,hu,out⟩ := exitTree (pre w b)
  have p := hb b le_rfl u hu
  rw [wordState] at p
  rcases out with bad|⟨_,a,ha,l'⟩
  · exact (bad p.2.1).elim
  · exact (p.2.2 a ha l').elim

theorem endpoints (h : Ink.Origin) (net : Exposure ∨ NoHardTrees) :
    law (⋂ k, Ink.B k) = 0 ∧ Tendsto (law ∘ Ink.B) atTop (𝓝 0) ∧
    ∀ k, Tendsto (fun t => ((Ink.squares k t).card : ℝ)/4^t) atTop
      (𝓝 (law (Ink.B k)).toReal) := by
  have lim := net.elim (uniformDecay h) (hardDecay h)
  refine ⟨?_,lim,Ink.area⟩
  exact le_antisymm (ge_of_tendsto lim (Eventually.of_forall
    fun k => measure_mono (Set.iInter_subset Ink.B k))) bot_le

theorem viaSeries (idn : Ink.Trajectory) (net : Exposure ∨ NoHardTrees) :
    law (⋂ k, Ink.B k) = 0 ∧ Tendsto (law ∘ Ink.B) atTop (𝓝 0) :=
  ⟨(endpoints (Ink.originOfTrajectory idn) net).1,
    (endpoints (Ink.originOfTrajectory idn) net).2.1⟩
end
end Bit
