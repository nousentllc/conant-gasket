import Route
import Follow
open MeasureTheory Filter
open scoped Topology
namespace Jet

theorem signals : ∃ R ≥ 22, Fast.Signals R :=
  Fast.jetReduction ⟨26,le_rfl,estimate le_rfl⟩

-- The address law of the cells that are ever ready for 2^k colours tends to 0.
theorem decay : Formal.Decay := Formal.viaSignal signals
end Jet
