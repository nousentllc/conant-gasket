import Decoder
namespace Grid
set_option maxRecDepth 8192
set_option maxHeartbeats 6000000
def roster : List SixBits := [
  (true,false,true,false,true,false),
  (false,true,true,true,true,true),
  (true,false,true,false,false,false),
  (true,true,false,true,false,false),
  (true,true,true,false,true,false),
  (false,false,true,true,true,true),
  (false,false,false,true,true,false),
  (true,false,true,true,true,true),
  (false,true,false,true,true,true),
  (true,true,true,true,false,false),
  (false,true,true,true,false,false),
  (false,true,true,false,false,false),
  (true,false,false,false,true,false),
  (false,true,false,false,true,true),
  (false,true,false,true,false,false),
  (true,true,false,true,true,false),
  (true,false,false,false,false,false),
  (true,true,false,false,false,false),
  (false,true,true,false,true,false),
  (true,true,true,true,true,true),
  (false,false,true,true,false,false),
  (false,false,false,false,false,false),
  (false,true,false,true,true,false),
  (false,false,true,false,true,false),
  (true,false,false,true,true,true),
  (true,true,true,false,false,false),
  (false,true,true,false,true,true),
  (false,true,false,false,false,false),
  (false,true,false,false,true,false),
  (true,true,false,false,true,true),
  (false,false,false,true,true,true),
  (true,false,false,true,false,false),
  (false,false,true,false,false,false),
  (false,true,true,true,true,false),
  (true,false,true,true,false,false)]

def tours : List (List (Bool × Bool)) := [
  [],
  [(false,true)],
  [(true,false)],
  [(true,true)],
  [(false,true),(false,false)],
  [(false,true),(false,true)],
  [(false,true),(true,false)],
  [(false,true),(true,true)],
  [(true,false),(false,true)],
  [(true,false),(true,true)],
  [(true,true),(false,false)],
  [(true,true),(false,true)],
  [(true,true),(true,false)],
  [(true,true),(true,true)],
  [(false,true),(false,false),(true,true)],
  [(false,true),(false,true),(true,false)],
  [(false,true),(true,false),(false,true)],
  [(false,true),(true,false),(true,false)],
  [(false,true),(true,true),(false,false)],
  [(false,true),(true,true),(false,true)],
  [(true,false),(false,true),(true,false)],
  [(true,false),(false,true),(true,true)],
  [(true,false),(true,true),(false,false)],
  [(true,true),(false,false),(true,false)],
  [(true,true),(false,true),(false,true)],
  [(true,true),(true,false),(false,true)],
  [(true,true),(true,false),(true,true)],
  [(false,true),(false,true),(true,false),(false,true)],
  [(false,true),(true,false),(true,false),(true,false)],
  [(false,true),(true,false),(true,false),(true,true)],
  [(false,true),(true,true),(false,false),(true,true)],
  [(false,true),(true,true),(false,true),(true,false)],
  [(true,false),(true,true),(false,false),(true,true)],
  [(true,true),(false,true),(false,true),(true,false)],
  [(false,true),(true,false),(true,false),(true,true),(false,false)]]

theorem censusSize : roster.length = 35 ∧ roster.Nodup := by decide +kernel
theorem certifyTours : tours.map (evolve seed) = roster := by decide +kernel
theorem closed : ∀ s ∈ roster, ∀ e f : Bool, nextBits e f s ∈ roster := by
  decide +kernel
theorem complete (s : SixBits) (hs : s ∈ roster) (u : List (Bool × Bool)) :
    evolve s u ∈ roster := by
  induction u generalizing s with
  | nil => exact hs
  | cons d u ih =>
    rcases d with ⟨e,f⟩
    exact ih _ (closed _ hs e f)
theorem reachable (s : SixBits) : (∃ u, evolve seed u = s) ↔ s ∈ roster := by
  constructor
  · rintro ⟨u,rfl⟩
    exact complete seed (by decide +kernel) u
  · intro h
    rw [← certifyTours] at h
    obtain ⟨u,_,hu⟩ := List.mem_map.mp h
    exact ⟨u,hu⟩
theorem decodedRange (s : SixBits) :
    (∃ u, decode (readings u) = s) ↔ s ∈ roster := by
  simp only [recoverAfter,reachable]
end Grid
