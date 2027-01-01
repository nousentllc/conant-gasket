import Closed
open Reach Escape Page Fast
namespace Jet
theorem heavy {R : ℕ} (hR : 26 ≤ R) {x : F} {a : Grid} (top : topAt R x a)
    (bad : ¬light R x ‖x a‖) : SignalAt R x :=
  fromJets hR top bad (matchAt hR ((norm_nonneg _).trans_lt (sharp bad)))
end Jet
