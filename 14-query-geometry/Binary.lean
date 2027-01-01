import Rank
namespace Gasket.Query
open Settlement
variable {n : Nat}

def dot (a x : Vec n) :=
  Bands.total (fun i : Fin n => fun _ : Unit => x i && a i.rev) ()

theorem formula (a : Vec n) (f : Vec n → Bool) (hf : additive f)
    (h : ∀ i : Fin n, f (unit i.rev) = a i) (x : Vec n) : f x = dot a x := by
  let F := fun y : Vec n => fun _ : Unit => f y
  have linF : Linear F := by intro u v; funext; exact hf u v
  have e (i : Fin n) : F (mask (x i) (unit i)) = fun _ : Unit => x i && a i.rev := by
    have u := h i.rev
    rw [Fin.rev_rev] at u
    rw [linF.scale]
    funext
    simp only [mask,F,u]
  have p := Bands.hom F linF (fun i : Fin n => mask (x i) (unit i))
  rw [Bands.units] at p
  simp only [e] at p
  exact congrFun p ()

theorem lower {k : Nat} (enc : Vec n → Vec k) (dec : Vec k → Vec n → Bool)
    (h : ∀ (a : Vec n), a ≠ nilv → ∀ x, dec (enc x) a = dot a x) : n ≤ k := by
  classical
  have eq (i : Fin n) (x : Vec n) : dot (unit i.rev) x = x i := by
    let f := fun v : Vec n => v i
    have r : ∀ j : Fin n, f (unit j.rev) = unit i.rev j := by
      intro j
      have t : i = j.rev ↔ j = i.rev :=
        ⟨fun e => by rw [e,Fin.rev_rev],fun e => by rw [e,Fin.rev_rev]⟩
      simp [f,unit,t]
    exact (formula _ f (by intro u v; rfl) r x).symm
  have inj : Function.Injective enc := by
    intro x y e
    funext i
    have nz : unit i.rev ≠ nilv := by
      intro t; have z := congrFun t i.rev; simp [unit,nilv] at z
    rw [← eq i x,← eq i y,← h _ nz,← h _ nz,e]
  have len (d : Nat) : (bitTable d).length = 2^d := by
    induction d with
    | zero => rfl
    | succ d ih => simp [bitTable,ih,Nat.pow_succ,Nat.mul_two]
  have nd : ((bitTable n).map enc).Nodup := by
    rw [List.nodup_iff_pairwise_ne,List.pairwise_map]
    exact List.Pairwise.imp (fun h e => h (inj e)) (bitTable_nodup n)
  have le := nd.length_le_of_subset (show (bitTable n).map enc ⊆ bitTable k from fun _ _ => in_bitTable _)
  rw [List.length_map,len,len] at le
  exact (Nat.pow_le_pow_iff_right (by decide : 1 < 2)).mp le
end Gasket.Query
