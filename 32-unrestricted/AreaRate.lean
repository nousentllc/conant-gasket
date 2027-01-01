import Modulus
import FinitePen
import Area
open Reach Escape Page Ink MeasureTheory FloorBound
namespace Ladder
noncomputable section

theorem available (k : ℕ) : accessibleWithin k (states k) := shortcut k

-- Number of colours is 2^(k+1). This bound uses no measured area as input.
def modulus (r : ℕ) : ℕ := checkpoints states (scale*r)

theorem geometric (j k : ℕ) (h : checkpoints states j ≤ k) :
    (volume (Share.region k)).toReal ≤ (1 - (1 / (5*4^64))/2 : ℝ)^j := by
  rw [Share.areaLaw]
  exact later states available j k h

theorem areaRate (r k : ℕ) (h : modulus r ≤ k) :
    (volume (Share.region k)).toReal ≤ (1/2:ℝ)^r := by
  rw [Share.areaLaw]
  exact dyadic states available r k h

theorem closedRate (r k : ℕ) (h : modulus r ≤ k) :
    (volume (Share.closedRegion k)).toReal ≤ (1/2:ℝ)^r := by
  rw [Share.closedArea]
  exact areaRate r k h

theorem gridRate (r k : ℕ) (h : modulus r ≤ k) (t : ℕ) :
    ((Ink.squares k t).card : ℝ)/4^t ≤ (1/2:ℝ)^r := by
  rw [← Ink.bijection,← Ink.share]
  exact (mono (below k t)).trans (dyadic states available r k h)

-- A finite-depth certificate of how much area is still missing at one modulus.
theorem unresolved (k j : ℕ) :
    let D := states k
    (volume (Share.region k)).toReal - ((Ink.squares k (j*D)).card : ℝ)/4^(j*D) ≤
      (1 - 1/4^D)^j * (volume (Share.region k)).toReal := by
  dsimp only
  rw [Share.areaLaw,← Ink.bijection,← Ink.share]
  exact repeated (available k) j

-- The useful form when a finite layer is already known or independently certified.
theorem crossLevel (k t m : ℕ) (km : k ≤ m) (h : t+t*t+7 ≤ m) :
    (volume (Share.region m)).toReal +
      (1/(5*4^64)) * (((Ink.squares k t).card : ℝ)/4^t) ≤ (volume (Share.region k)).toReal := by
  rw [Share.areaLaw,Share.areaLaw,← Ink.bijection,← Ink.share]
  exact shrink k t m km (by unfold floorIndex; omega)
end
end Ladder
