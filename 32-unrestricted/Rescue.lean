import JetClosure
open Reach Escape Six Page Fast MeasureTheory
namespace Rescue
noncomputable section

def last : Address := testWord ++ [(false,false)]

theorem kills (w : Address) : killing (w ++ last) := by
  intro r d
  cases r <;> cases d <;> simp [has,along,last,testWord]

def read22 : F →L[K] K :=
  LinearMap.mkContinuous (⟨⟨fun x : F => x (2,2),fun _ _ => rfl⟩,fun _ _ => rfl⟩ : F →ₗ[K] K)
    1 (fun x => by simpa using coord x (2,2))

def observe (w : Address) : F →L[K] F :=
  (read22.comp (post w)).smulRight (spike 1)

theorem reads (w : Address) (x : F) : ‖observe w x‖ = ‖walk x w (2,2)‖ := by
  change ‖post w x (2,2) • spike 1‖ = _
  have e : ‖spike 1‖ = 1 := by
    refine le_antisymm ((spikeNorm 1).trans (norm_one.le)) ?_
    simpa [spikeAt] using coord (spike 1) (1,1)
  rw [postWalk,norm_smul,e,mul_one]

theorem compare22 (x z : F) (c : K) :
    ‖x (2,2) - c * z (2,2)‖ ≤ ‖x - c • z‖ := coord (x - c • z) (2,2)

theorem finishSignal (s : F) (h : Good s) :
    ‖walk s [(false,false)] (2,2)‖ = 1/4 := by
  simp only [walk]
  exact (keep false false s h).2.1

theorem fromGood (z : F) (h : Good (walk z testWord)) :
    ‖walk z last (2,2)‖ = 1/4 := by
  rw [last,Escape.join]
  exact finishSignal _ h

theorem lastValue : ‖walk (power (spike 1) 3) last (2,2)‖ = 1/4 :=
  fromGood (power (spike 1) 3) Cal.good

theorem follows (x s : F) (c : K) (w : Address) (a : ℝ) (pa : 0 < a)
    (hc : ‖c‖ = a/2) (h : ‖x - c • s‖ ≤ a/16)
    (hs : ‖walk s w (2,2)‖ = 1/4) : a/16 < ‖observe w x‖ := by
  have b := (walkNorm w _).trans h
  rw [walkSub,walkScale] at b
  have d := (compare22 _ _ _).trans b
  have u : ‖c * walk s w (2,2)‖ = a/8 := by rw [norm_mul,hc,hs]; ring
  have t := protect _ _ _ d (by rw [u]; linarith)
  rw [reads,t,u]
  linarith

theorem detectLast (y : F) (r : ℕ) (h : ‖y‖ * dy r ≤ ‖y (0,0)‖)
    (p : 0 < ‖y (0,0)‖) :
    ‖y (0,0)‖ / 16 < ‖observe last (power (mix y-y) (r+4))‖ := by
  have a := isolateSix y r h
  rw [spikeScale,powerScale] at a
  exact follows _ (power (spike 1) 3) (2*y (0,0)) last _ p (by rw [norm_mul,normTwo]; ring) a lastValue

theorem forceLast (y : F) (r : ℕ) (h : ‖mix y‖ * dy r ≤ ‖y (0,0)‖)
    (p : 0 < ‖y (0,0)‖) :
    ∃ w : Address, w.length ≤ r+6 ∧ ‖y (0,0)‖ / 16 < ‖walk y (w++last) (2,2)‖ := by
  have z := detectLast (mix y) r (by rwa [low00]) (by rwa [low00])
  rw [low00] at z
  obtain ⟨w,hw,b⟩ := extract _ _ _ _ z
  have t : ∃ d : Address, d.length = 1 ∧ ‖y (0,0)‖/16 < ‖observe (w++last) (walk y d)‖ := by
    by_contra! bad
    have q := mixQuiet (observe (w++last)) _ 0 y bad [] rfl
    rw [reads,walk,Escape.join] at q
    rw [reads] at b
    exact (not_lt_of_ge q) b
  obtain ⟨d,hd,hit⟩ := t
  refine ⟨d++w,by rw [List.length_append]; omega,?_⟩
  rw [reads] at hit
  rwa [List.append_assoc,Escape.join]

end
end Rescue
