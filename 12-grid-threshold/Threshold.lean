import Expose
namespace Gasket.Machine
open Sheet Settlement SeedProof
variable {n : Nat}

theorem readout (hn : 2 ≤ n) (x : State n) (p : layer 0 n x)
    (r : ready x) (q : bubble (n+1) x) : 2 ∣ x ⟨0,by omega⟩ (fun _ => 2) := by
  let i : Fin n := ⟨0,by omega⟩
  have z := zeros hn x p (q [] nilv) r n (by omega)
  have c : cur hn n (by omega) = i := by apply Fin.ext; simp [cur,i]
  simp only [Nat.sub_self,Nat.pow_zero,Nat.one_mul,val,c,done] at z
  have o := ones hn (sweep nilv x) (invariant _ _ _ p) (q [nilv] allv)
    (warm x _ p (q [] nilv)) n (by omega) (origin n) (by simp [origin]) (by simp [origin])
  have aux (f : Data n) : pool n f (origin n) % M n = pool n f (fun _ => 2) % M n := by
    have a (j : Nat) (hj : j ≤ n) (y u : Orders n)
        (h : ∀ k : Fin n, j ≤ k.val → y k = u k) : pool j f y = pool j f u := by
      induction j generalizing y u with
      | zero => rw [show y=u by funext k; exact h k (by omega)]
      | succ j ih =>
        simp only [pool,show j<n by omega,dite_true]
        congr 1 <;> apply ih (by omega) <;> intro k hk <;> unfold putAt <;>
          split <;> first | rfl | apply h; grind
    rw [a n (by omega) (origin n) (fun _ => 2) (by intros; omega)]
  simp only [val,c,done] at o
  have d : M n ∣ sweep allv (sweep nilv x) i (origin n) := q [nilv,allv] nilv i
  have u := o.trans ((aux _).trans z)
  rw [Nat.mod_eq_zero_of_dvd d] at u
  have a := Nat.dvd_of_mod_eq_zero u.symm
  unfold M at a
  rw [Nat.pow_succ] at a
  exact Nat.dvd_of_mul_dvd_mul_left (Nat.two_pow_pos _) a

theorem corner_keep (x : State n) (odd : read x = Raw.corner n) (w : Word n) :
    read (play w x) = Raw.corner n := by rw [read_play,odd,Cyclic.preserves]

theorem excludes (hn : 2 ≤ n) (x : State n) (odd : read x = Raw.corner n) :
    ¬bubble (n+1) x := by
  intro b
  obtain ⟨w,hw⟩ := force hn
  let s := play w x
  let y := sweep nilv s
  have a := readout hn y (invariant _ _ _ (hw x))
    (warm s _ (hw x) (b w nilv)) (hereditary (hereditary b w) [nilv])
  have e : read y = Raw.corner n := corner_keep s (corner_keep x odd w) [nilv]
  have d := congrFun e ((⟨0,by omega⟩ : Fin n),fun _ => Raw.Order.two)
  rw [Cyclic.corner_coordinate] at d
  simp [read,bit,Function.comp_def,num,Nat.mod_eq_zero_of_dvd a] at d

def frame (n : Nat) : State n := fun _ y => if ∀ i, y i = 0 then 1 else 0

theorem initial (n : Nat) : read (frame n) = Raw.constants allv := by
  funext ⟨l,y⟩
  have a (i : Fin n) : num (y i) = 0 ↔ y i = .zero := by cases y i <;> decide
  simp only [read,frame,Function.comp_apply,a,Raw.constants,allv,Bool.true_and]
  split <;> rename_i h <;> simp [bit,h]

theorem threshold (hn : 2 ≤ n) :
    (∃ w : Word n, ∀ x : State n, bubble n (play w x)) ∧
    (∃ a b : Word n, a.length = b.length ∧
      (∀ u, bubble (n+1) (play (a ++ u) (frame n))) ∧
      (∀ u, ¬ bubble (n+1) (play (b ++ u) (frame n)))) := by
  obtain ⟨v,hv⟩ := force hn
  obtain ⟨w,p,q,len,_,_,_,_,hp,hq⟩ := Cyclic.permanent hn
  obtain ⟨r,hr⟩ := even_force hn
  refine ⟨⟨v,fun x => silent (hv x)⟩,p ++ w ++ r,q ++ w ++ r,by simp [len],?_,?_⟩
  · intro u
    rw [cat,cat]
    apply hereditary
    apply silent
    apply hr
    rw [read_play,initial]
    simpa using hp []
  · intro u
    apply excludes hn
    rw [read_play,initial,List.append_assoc (q ++ w)]
    exact hq _
end Gasket.Machine
