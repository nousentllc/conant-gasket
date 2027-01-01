import Odd
import Volume
namespace Gasket.Odd
open Machine Settlement Cylinders Classical SeedProof
variable {n : Nat}
theorem sync (hn : 2 ≤ n) :
    ∃ w : Word n, ∀ (c b : Coeff n) (x y : State n), read x = read y →
      ∀ a u v : Word n, quietW c (n+1) (act c (a ++ w ++ u) x) ↔
        quietW b (n+1) (act b (a ++ w ++ v) y) := by
  obtain ⟨w,hw⟩ := block hn
  refine ⟨w,fun c b x y e a u v => ?_⟩
  rw [List.append_assoc,List.append_assoc a w v,catW,catW b,hw,hw,
    read_play,read_play,parity,parity,read_play,read_play,e]

noncomputable def errors (c b : Coeff n) (r : Nat) (x y : State n) :=
  ((words n r).filter fun w => decide (¬(quietW c (n+1) (act c w x) ↔
    quietW b (n+1) (act b w y)))).length

theorem bound (hn : 2 ≤ n) :
    ∃ L : Nat, ∀ (c b : Coeff n) (k r : Nat) (x y : State n), read x = read y →
      errors c b (L*k+r) x y ≤ ((2^n)^L-1)^k * (2^n)^r := by
  obtain ⟨a,ha⟩ := sync hn
  refine ⟨a.length,fun c b k r => ?_⟩
  induction k with
  | zero =>
    intro x y _
    rw [Nat.mul_zero,Nat.zero_add,Nat.pow_zero,Nat.one_mul,← card]
    exact List.length_filter_le _ _
  | succ k ih =>
    intro x y e
    let f := fun w : Word n => errors c b (a.length*k+r) (act c w x) (act b w y)
    have part : errors c b (a.length*(k+1)+r) x y = ((words n a.length).map f).sum := by
      rw [Nat.mul_succ,Nat.add_comm _ a.length,Nat.add_assoc]
      simp only [errors,blocks n a.length (a.length*k+r),List.filter_flatMap,
        List.length_flatMap,List.filter_map,List.length_map,Function.comp_def,catW,f]
    obtain ⟨ys,ly,sy,_⟩ := partial_sum f _ ((complete a _).mpr rfl)
    have z : f a = 0 := by
      unfold f errors
      rw [List.filter_eq_nil_iff.mpr (by
        intro u _
        rw [← catW,← catW]
        simp [show quietW c (n+1) (act c (a ++ u) x) ↔ quietW b (n+1) (act b (a ++ u) y)
          from ha c b x y e [] u u])]
      rfl
    have aux := sum_bound f ys (m:=((2^n)^a.length-1)^k * (2^n)^r)
      (fun w => ih _ _ (by rw [parity,parity,read_play,read_play,e]))
    rw [card] at ly
    rw [show ys.length = (2^n)^a.length-1 by omega] at aux
    rw [part,sy,z,Nat.zero_add,Nat.pow_succ,Nat.mul_comm _ ((2^n)^a.length-1),Nat.mul_assoc]
    exact aux

theorem both (c : Coeff n) (hn : 2 ≤ n) :
    ∃ a b : Word n, a.length = b.length ∧
      (∀ u, quietW c (n+1) (act c (a ++ u) (frame n))) ∧
      (∀ u, ¬quietW c (n+1) (act c (b ++ u) (frame n))) := by
  obtain ⟨w,hw⟩ := block hn
  obtain ⟨s,p,q,len,_,_,_,_,hp,hq⟩ := Cyclic.permanent hn
  refine ⟨p ++ s ++ w,q ++ s ++ w,by simp [len],?_,?_⟩
  · intro u
    rw [List.append_assoc (p ++ s),catW,hw,read_play,parity,read_play,initial,← Settlement.cat]
    exact hp _
  · intro u
    rw [List.append_assoc (q ++ s),catW,hw,read_play,parity,read_play,initial,← Settlement.cat,hq]
    exact Raw.corner_ne _ (by omega)
end Gasket.Odd
