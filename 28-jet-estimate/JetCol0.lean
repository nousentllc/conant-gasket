import JetIdeal
open Reach ReachBudget Six Escape Mult Fast
namespace Jet
noncomputable section
set_option maxHeartbeats 800000

theorem stepC02 (u : Line) (v : Vec) :
    Q (nextLine false false u v) 2 = advance false false (project u v) 0 := by
  norm_num [Q,nextLine,force,extra,edgeCoeff,axisScaled,eps0,eps1,eps2,eps3,eps4,eps5,eps6,
    action,band,P,pair,one,inv,tri,Finset.sum_range_succ,j,pull,poly,Nat.choose,
    advance,act,project,I,Fin.sum_univ_succ,digit,colStep0,vec]
  ring

theorem stepC03 (u : Line) (v : Vec) :
    Q (nextLine false false u v) 3 = advance false false (project u v) 1 := by
  norm_num [Q,nextLine,force,extra,edgeCoeff,axisScaled,eps0,eps1,eps2,eps3,eps4,eps5,eps6,
    action,band,P,pair,one,inv,tri,Finset.sum_range_succ,j,pull,poly,Nat.choose,
    advance,act,project,I,Fin.sum_univ_succ,digit,colStep0,vec]
  ring

theorem stepC04 (u : Line) (v : Vec) :
    Q (nextLine false false u v) 4 = advance false false (project u v) 2 := by
  norm_num [Q,nextLine,force,extra,edgeCoeff,axisScaled,eps0,eps1,eps2,eps3,eps4,eps5,eps6,
    action,band,P,pair,one,inv,tri,Finset.sum_range_succ,j,pull,poly,Nat.choose,
    advance,act,project,I,Fin.sum_univ_succ,digit,colStep0,vec]
  ring

theorem stepC05 (u : Line) (v : Vec) :
    Q (nextLine false false u v) 5 = advance false false (project u v) 3 := by
  norm_num [Q,nextLine,force,extra,edgeCoeff,axisScaled,eps0,eps1,eps2,eps3,eps4,eps5,eps6,
    action,band,P,pair,one,inv,tri,Finset.sum_range_succ,j,pull,poly,Nat.choose,
    advance,act,project,I,Fin.sum_univ_succ,digit,colStep0,vec]
  ring

theorem stepC06 (u : Line) (v : Vec) :
    Q (nextLine false false u v) 6 = advance false false (project u v) 4 := by
  norm_num [Q,nextLine,force,extra,edgeCoeff,axisScaled,eps0,eps1,eps2,eps3,eps4,eps5,eps6,
    action,band,P,pair,one,inv,tri,Finset.sum_range_succ,j,pull,poly,Nat.choose,
    advance,act,project,I,Fin.sum_univ_succ,digit,colStep0,vec]
  ring

end
end Jet
