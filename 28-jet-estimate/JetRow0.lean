import JetIdeal
open Reach ReachBudget Six Escape Mult Fast
namespace Jet
noncomputable section
set_option maxHeartbeats 800000

theorem stepR02 (u : Line) (v : Vec) :
    Q (nextLine true false u v) 2 = advance true false (project u v) 0 := by
  norm_num [Q,nextLine,force,extra,edgeCoeff,axisScaled,eps0,eps1,eps2,eps3,eps4,eps5,eps6,
    action,band,P,pair,one,inv,tri,Finset.sum_range_succ,j,pull,poly,Nat.choose,
    advance,act,project,I,Fin.sum_univ_succ,digit,rowStep0,vec]
  ring

theorem stepR03 (u : Line) (v : Vec) :
    Q (nextLine true false u v) 3 = advance true false (project u v) 1 := by
  norm_num [Q,nextLine,force,extra,edgeCoeff,axisScaled,eps0,eps1,eps2,eps3,eps4,eps5,eps6,
    action,band,P,pair,one,inv,tri,Finset.sum_range_succ,j,pull,poly,Nat.choose,
    advance,act,project,I,Fin.sum_univ_succ,digit,rowStep0,vec]
  ring

theorem stepR04 (u : Line) (v : Vec) :
    Q (nextLine true false u v) 4 = advance true false (project u v) 2 := by
  norm_num [Q,nextLine,force,extra,edgeCoeff,axisScaled,eps0,eps1,eps2,eps3,eps4,eps5,eps6,
    action,band,P,pair,one,inv,tri,Finset.sum_range_succ,j,pull,poly,Nat.choose,
    advance,act,project,I,Fin.sum_univ_succ,digit,rowStep0,vec]
  ring

theorem stepR05 (u : Line) (v : Vec) :
    Q (nextLine true false u v) 5 = advance true false (project u v) 3 := by
  norm_num [Q,nextLine,force,extra,edgeCoeff,axisScaled,eps0,eps1,eps2,eps3,eps4,eps5,eps6,
    action,band,P,pair,one,inv,tri,Finset.sum_range_succ,j,pull,poly,Nat.choose,
    advance,act,project,I,Fin.sum_univ_succ,digit,rowStep0,vec]
  ring

theorem stepR06 (u : Line) (v : Vec) :
    Q (nextLine true false u v) 6 = advance true false (project u v) 4 := by
  norm_num [Q,nextLine,force,extra,edgeCoeff,axisScaled,eps0,eps1,eps2,eps3,eps4,eps5,eps6,
    action,band,P,pair,one,inv,tri,Finset.sum_range_succ,j,pull,poly,Nat.choose,
    advance,act,project,I,Fin.sum_univ_succ,digit,rowStep0,vec]
  ring

end
end Jet
