import Strip
namespace Gasket.Inverse
open Machine Settlement Grid Sheet

theorem firstPulse : observe (strip (pulse 0) 0) = frame 3 := by
  funext l y
  rw [stripJet,frame]
  have eq : (∀ i, y i = 0) ↔ y 0 = 0 ∧ y 1 = 0 ∧ y 2 = 0 := by
    refine ⟨fun p => ⟨p _,p _,p _⟩,fun h i => ?_⟩
    have e : i=0 ∨ i=1 ∨ i=2 := by omega
    rcases e with rfl|rfl|rfl <;> simp [h]
  simp only [eq]
  cases z : y 0 with
  | zero => simp [moment,pulse]
  | succ k => simp [moment,X]

theorem cellTest (f : Jet) (r : Nat) (v : Word 3) :
    silentCell 4 (runGrid v (strip f r)) ↔
      ∀ w d j, signal f r (v ++ w) d j = 0 := by
  have cat (w : Word 3) : runGrid (v ++ w) (strip f r) =
      runGrid w (runGrid v (strip f r)) := List.foldl_append
  simp only [silentCell,signal,cat,Nat.dvd_iff_mod_eq_zero,show 2^4 = 16 by rfl]

theorem region :
    ∃ w : Word 3, ∀ u : Word 3,
      silentCell 4 (runGrid (w ++ u) (strip (lineSeed A 12) 12)) ∧
      ¬silentCell 4 (runGrid (w ++ u) (strip (lineSeed B 12) 12)) := by
  obtain ⟨_,_,b,_,_,hb⟩ := threshold (n:=3) (by decide)
  refine ⟨b,fun u => ⟨?_,?_⟩⟩
  · rw [cellTest]
    intro v d j
    exact (localize A ⟨0,b ++ u ++ v,d,j⟩ 3).trans rfl
  · intro h
    apply hb u
    rw [← firstPulse,← exact_grid,← silence_iff,cellTest]
    intro v d j
    exact (localize B ⟨0,b ++ u ++ v,d,j⟩ 3).symm.trans
      ((cellTest _ _ _).mp h v d j)

def first : Probe := ⟨0,[],nilv,0⟩
def tripleCount (s : Nat → Bool) :=
  ((List.range 12).filter fun i => sample s first i == 1 &&
    sample s first (i+1) == 1 && sample s first (i+4) == 1).length

theorem tripleTest : tripleCount A = 1 ∧ tripleCount B = 0 := by
  have h (s : Nat → Bool) (per : ∀ i, s (i%12) = s i) :
      tripleCount s = triples s := by
    have e (i : Nat) : (sample s first i == 1) = s i := by
      rw [localize,per]; cases s i <;> rfl
    simp only [tripleCount,e,triples]
  rw [h A (by simp [A]),h B (by simp [B])]
  exact decks.2
end Gasket.Inverse
