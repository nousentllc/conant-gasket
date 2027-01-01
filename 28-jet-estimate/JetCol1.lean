import JetIdeal
open Reach ReachBudget Six Escape Mult Fast
namespace Jet
noncomputable section
set_option maxHeartbeats 800000

theorem stepC12 (u : Line) (v : Vec) :
    Q (nextLine false true u v) 2 = advance false true (project u v) 0 := by
  norm_num [Q,nextLine,force,extra,edgeCoeff,axisScaled,eps0,eps1,eps2,eps3,eps4,eps5,eps6,
    action,band,P,pair,one,inv,tri,Finset.sum_range_succ,j,pull,poly,Nat.choose,
    advance,act,project,I,Fin.sum_univ_succ,digit,colStep1,vec]
  ring

theorem stepC13 (u : Line) (v : Vec) :
    Q (nextLine false true u v) 3 = advance false true (project u v) 1 := by
  norm_num [Q,nextLine,force,extra,edgeCoeff,axisScaled,eps0,eps1,eps2,eps3,eps4,eps5,eps6,
    action,band,P,pair,one,inv,tri,Finset.sum_range_succ,j,pull,poly,Nat.choose,
    advance,act,project,I,Fin.sum_univ_succ,digit,colStep1,vec]
  ring

theorem stepC14 (u : Line) (v : Vec) :
    Q (nextLine false true u v) 4 = advance false true (project u v) 2 := by
  norm_num [Q,nextLine,force,extra,edgeCoeff,axisScaled,eps0,eps1,eps2,eps3,eps4,eps5,eps6,
    action,band,P,pair,one,inv,tri,Finset.sum_range_succ,j,pull,poly,Nat.choose,
    advance,act,project,I,Fin.sum_univ_succ,digit,colStep1,vec]
  ring

theorem stepC15 (u : Line) (v : Vec) :
    Q (nextLine false true u v) 5 = advance false true (project u v) 3 := by
  norm_num [Q,nextLine,force,extra,edgeCoeff,axisScaled,eps0,eps1,eps2,eps3,eps4,eps5,eps6,
    action,band,P,pair,one,inv,tri,Finset.sum_range_succ,j,pull,poly,Nat.choose,
    advance,act,project,I,Fin.sum_univ_succ,digit,colStep1,vec]
  ring

theorem stepC16 (u : Line) (v : Vec) :
    Q (nextLine false true u v) 6 = advance false true (project u v) 4 := by
  norm_num [Q,nextLine,force,extra,edgeCoeff,axisScaled,eps0,eps1,eps2,eps3,eps4,eps5,eps6,
    action,band,P,pair,one,inv,tri,Finset.sum_range_succ,j,pull,poly,Nat.choose,
    advance,act,project,I,Fin.sum_univ_succ,digit,colStep1,vec]
  ring

end
end Jet
