import Defect
open Reach Six Mult Page
namespace Ink
noncomputable section

-- X=x²-1 and Y=y²-1 in the intended realization. Use only multiplication.
theorem clearStar {A : Type} [CommRing A] (x y X Y a b t T : A)
    (ha : X = x*a) (hb : Y = y*b)
    (eq : T = a - a*b*T - b*(T-a)*t) :
    (x*y + x*Y*t + X*Y)*T = X*(y+Y*t) := by
  rw [ha,hb]
  linear_combination x*y*eq

theorem clearAction {A : Type} [CommRing A] (x y X Y t T p q u v w : A)
    (reg : Function.Injective (fun z => X*Y*z))
    (star : (x*y + x*Y*t + X*Y)*T = X*(y+Y*t))
    (pull : u=T*p) (jx : X*v=x*u) (jy : Y*(w-q)=y*(v-p)) :
    w+u+t*v = q+t*p := by
  apply reg
  change X*Y*(w+u+t*v) = X*Y*(q+t*p)
  linear_combination X*jy + (y+Y*t)*jx + (x*y+x*Y*t+X*Y)*pull + p*star

-- The hypotheses are primitive series rules. In particular no equality
-- of the full transfer operators is assumed here.
theorem residualOfRules {A : Type} [CommRing A] (E : Series →+ A)
    (inj : Function.Injective E) (x y X Y a b t T : A)
    (reg : Function.Injective (fun z => X*Y*z))
    (ha : X = x*a) (hb : Y = y*b)
    (eq : T = a - a*b*T - b*(T-a)*t)
    (mul : ∀ s, E (mulTau s) = t * E s)
    (e f : Bool) (r : Series)
    (pull : E (two (PP e) (PP f) (mulTau r)) = T*E (two (PP e) (PP f) r))
    (jx : X * E (two (JJ e) (PP f) (mulTau r)) = x * E (two (PP e) (PP f) (mulTau r)))
    (jy : Y * (E (two (JJ e) (JJ f) (mulTau r)) - E (two (PP e) (JJ f) r)) =
      y * (E (two (JJ e) (PP f) (mulTau r)) - E (two (PP e) (PP f) r))) :
    Residual e f r := by
  unfold Residual advance
  apply inj
  simp only [map_add,mul]
  exact clearAction _ _ _ _ _ _ _ _ _ _ _ reg (clearStar _ _ _ _ _ _ _ _ ha hb eq)
    pull jx jy
end
end Ink
