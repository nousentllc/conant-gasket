import Axes
import RootMap
open Six Reach Ink PowerSeries
open Mult (Series)
namespace Formal
noncomputable section

theorem xEps : U = x * embed (ax (sq eps)) := by
  rw [uX,xA,embedX,embedX,embedX,← map_mul,sqEps]

theorem yEps : V = y * embed (ay (sq eps)) := by
  rw [vY,yA,embedY,embedY,embedY,← map_mul,sqEps]

theorem shifted : T = embed (ax (sq eps)) - embed (ax (sq eps))*embed (ay (sq eps))*T
    - embed (ay (sq eps))*(T-embed (ax (sq eps)))*tau := by
  rw [T,pullZero]
  exact shiftStar

theorem intertwine (e f : Bool) (r : Series) : Residual e f r :=
  residualOfRules embed faithful x y U V _ _ tau T regular xEps yEps shifted
    multiply e f r (pullRule e f r) (xLaw e f r) (yLaw e f r)

theorem substitution : Ink.Substitution := stepOfResidual fun e f _ => intertwine e f _

theorem origin : Ink.Origin := originOfStep substitution

theorem counts (u : Escape.Address) : Escape.walk Page.blank u (0,0) = (countP u : K) :=
  origin u

theorem events (k : ℕ) : Ink.B k = Page.ever (k+1) := eventExact origin k
end
end Formal
