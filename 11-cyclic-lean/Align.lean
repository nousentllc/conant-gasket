import Pulses
import Seed

/-! Alignment of elementary visits with words of complete cyclic sweeps. -/
namespace Gasket.Align
open Gasket.Settlement Gasket.Pulses

variable {n : Nat} {I L : Type} {M : Model n I L} {enc : High.State → Space I}

def event (e : Vec n) (j : Fin n) : Visit n := ⟨SeedProof.Raw.pred j, j, e j⟩
def sweep (e : Vec n) : List (Visit n) := (List.finRange n).map (event e)

def Compatible (R : Axis M) : Prop := ∀ e x, M.qstep e x = act R (sweep e) x

def visits : Word n → List (Visit n)
  | [] => []
  | e :: w => sweep e ++ visits w

theorem act_append (R : Axis M) (u v : List (Visit n)) (x : Space L) :
    act R (u ++ v) x = act R v (act R u x) := by
  induction u generalizing x with
  | nil => rfl
  | cons a u ih => simp only [List.cons_append,act,ih]

theorem run_eq {R : Axis M} (Q : Compatible R) (w : Word n) (x : Space L) :
    run M.qstep w x = act R (visits w) x := by
  induction w generalizing x with
  | nil => rfl
  | cons e w ih =>
    change run M.qstep w (M.qstep e x) = _
    rw [visits,act_append,ih,Q e x]

@[simp] theorem sweep_length (e : Vec n) : (sweep e).length = n := by simp [sweep]
theorem get_sweep (e : Vec n) (i : Nat) (h : i < (sweep e).length) :
    (sweep e)[i] = event e ⟨i,by simpa using h⟩ := by
  simp only [sweep,List.getElem_map,List.getElem_finRange]
  rfl

def lead (s : Fin n) (e : Vec n) := (sweep e).take s.val
def trail (s : Fin n) (e : Vec n) := (sweep e).drop s.val
def rot (s : Fin n) (e : Vec n) := trail s e ++ lead s e

@[simp] theorem lead_length (s : Fin n) (e : Vec n) : (lead s e).length = s.val := by
  simp [lead,Nat.min_eq_left (Nat.le_of_lt s.isLt)]
@[simp] theorem trail_length (s : Fin n) (e : Vec n) : (trail s e).length = n-s.val := by
  simp [trail]
@[simp] theorem rot_length (s : Fin n) (e : Vec n) : (rot s e).length = n := by
  simp [rot,Nat.sub_add_cancel (Nat.le_of_lt s.isLt)]

theorem hop_val (s : Fin n) {i : Nat} (hi : i < n) :
    (hop s i).val = if s.val+i<n then s.val+i else s.val+i-n := by
  change (s.val+i)%n = _
  split
  · exact Nat.mod_eq_of_lt (by omega)
  · rw [Nat.mod_eq_sub_mod (by omega),Nat.mod_eq_of_lt (by omega)]

theorem get_rot (s : Fin n) (e : Vec n) (i : Nat) (h : i < (rot s e).length) :
    (rot s e)[i] = event e (hop s i) := by
  have hi : i < n := by simpa using h
  unfold rot at h ⊢
  by_cases p : i < (trail s e).length
  · rw [List.getElem_append_left p]
    unfold trail at p ⊢
    rw [List.getElem_drop,get_sweep]
    apply congrArg (event e)
    apply Fin.ext
    rw [hop_val s hi,ite_eq_left (by simp only [List.length_drop,sweep_length] at p; omega)]
  · rw [List.getElem_append_right (Nat.le_of_not_lt p)]
    unfold lead
    rw [List.getElem_take,get_sweep]
    apply congrArg (event e)
    apply Fin.ext
    simp only [trail_length] at p ⊢
    rw [hop_val s hi,ite_eq_right (by omega)]
    omega

def late (s : Fin n) (p : Vec n) : Vec n := fun j => if j.val < s.val then false else p j
def early (s : Fin n) (p : Vec n) : Vec n := fun j => if j.val < s.val then p j else false

theorem cross (s : Fin n) (p q : Vec n) :
    sweep (fun j => if j.val < s.val then p j else q j) = lead s p ++ trail s q := by
  apply List.ext_getElem (by simp)
  intro i hi hj
  rw [get_sweep]
  by_cases h : i < (lead s p).length
  · rw [List.getElem_append_left h]
    unfold lead at h ⊢
    rw [List.getElem_take,get_sweep]
    simp only [List.length_take,sweep_length,Nat.min_eq_left (Nat.le_of_lt s.isLt)] at h
    simp only [event,ite_eq_left h]
  · rw [List.getElem_append_right (Nat.le_of_not_lt h)]
    unfold trail
    rw [List.getElem_drop,get_sweep]
    simp only [lead_length] at h ⊢
    have eq : (⟨s.val + (i - s.val),by simp at hi; omega⟩ : Fin n) =
        (⟨i,by simpa using hi⟩ : Fin n) := by apply Fin.ext; simp; omega
    simp only [eq,event,ite_eq_right h]

theorem decomp (s : Fin n) (p : Vec n) :
    visits ([late s p,early s p] ++ SeedProof.threeZeros) =
      lead s nilv ++ (rot s p ++ (rot s nilv ++ (rot s nilv ++
        (trail s nilv ++ sweep nilv)))) := by
  have left : sweep (late s p) = lead s nilv ++ trail s p := cross s nilv p
  have right : sweep (early s p) = lead s p ++ trail s nilv := cross s p nilv
  have z : sweep (nilv : Vec n) = lead s nilv ++ trail s nilv :=
    (List.take_append_drop s.val _).symm
  simp only [SeedProof.threeZeros,List.cons_append,List.nil_append,visits,List.append_nil,
    left,right,rot,z,List.append_assoc]

theorem zero_sweep (v : Visit n) (h : v ∈ sweep nilv) : v.bit = false := by
  obtain ⟨i,_,rfl⟩ := List.mem_map.mp h
  rfl

def support (p : Vec n) := fun j => p j = true

theorem build (H : SeedProof.Rules M enc) {R : Axis M} (Q : Compatible R)
    (s h : Fin n) (p : Vec n) (off : p h = false) (vs : List (Visit n))
    (fire : ∀ rest, Expands (support p) [] rest →
      Expands (support p) vs (rot s p ++ (rot s nilv ++ (rot s nilv ++ rest)))) :
    Padded M vs := by
  let w : Word n := [late s p,early s p]
  have spare : ∀ e ∈ w, e h = false := by
    simp [w,late,early,off]
  let tail := trail s (nilv : Vec n) ++ sweep nilv
  have z : Expands (support p) [] tail := by
    apply Expands.done
    intro v hv
    apply zero_sweep v
    rcases List.mem_append.mp hv with hv|hv
    · exact List.mem_of_mem_drop hv
    · exact hv
  refine ⟨w ++ SeedProof.threeZeros,R,support p,lead s nilv,_,?_,fire tail z,?_,
    SeedProof.padded_basis H h w spare⟩
  · intro v hv
    exact zero_sweep v (List.mem_of_mem_take hv)
  intro k
  unfold w tail
  rw [run_eq Q,decomp,act_append,R.zero]

@[simp] theorem hop_zero (s : Fin n) : hop s 0 = s := by
  apply Fin.ext
  simp [hop,Nat.mod_eq_of_lt s.isLt]

theorem hop_add (s : Fin n) (i j : Nat) : hop (hop s i) j = hop s (i+j) := by
  apply Fin.ext
  simp [hop,Nat.mod_add_mod,Nat.add_assoc]

theorem hop_ne (s : Fin n) {i j : Nat} (hi : i < n) (hj : j < n) (ne : i ≠ j) :
    hop s i ≠ hop s j := by
  intro e
  have eq := congrArg Fin.val e
  rw [hop_val s hi,hop_val s hj] at eq
  split at eq <;> split at eq <;> omega

theorem pred_next (s : Fin n) : SeedProof.Raw.pred (hop s 1) = s := by
  apply Fin.ext
  have hp := s.isLt
  unfold SeedProof.Raw.pred
  simp only
  by_cases hn : 1 < n
  · rw [hop_val s hn]; split <;> split <;> omega
  · split <;> omega

theorem end_rot {s : Fin n} {p : Vec n} {t : Bool} {vs rest : List (Visit n)}
    (e : Expands (support p) vs rest) :
    Expands (support p) vs ((rot s (mask t p)).drop n ++ rest) := by
  simpa only [List.drop_eq_nil_of_le (show (rot s (mask t p)).length ≤ n by simp),
    List.nil_append] using e

theorem fire_one {s : Fin n} {p : Vec n} {t : Bool} {vs rest : List (Visit n)}
    {i : Nat} (hi : i < n) {u v : Fin n} (dst : hop s i = v) (src : hop u 1 = v)
    (on : p v = true)
    (e : Expands (support p) vs ((rot s (mask t p)).drop (i+1) ++ rest)) :
    Expands (support p) (⟨u,v,t⟩ :: vs) ((rot s (mask t p)).drop i ++ rest) := by
  have event_eq : event (mask t p) (hop s i) = ⟨u,v,t⟩ := by
    rw [dst]
    have pred : SeedProof.Raw.pred v = u := by rw [← src,pred_next]
    simp [event,pred,mask,on]
  rw [List.drop_eq_getElem_cons (by simpa using hi : i < (rot s (mask t p)).length),
    get_rot,event_eq,List.cons_append]
  exact Expands.active _ on e

theorem skip {s : Fin n} {p : Vec n} {t : Bool} {vs rest : List (Visit n)}
    {i j : Nat} (le : i ≤ j) (hi : j ≤ n)
    (off : ∀ k, i ≤ k → k < j → p (hop s k) = false)
    (e : Expands (support p) vs ((rot s (mask t p)).drop j ++ rest)) :
    Expands (support p) vs ((rot s (mask t p)).drop i ++ rest) := by
  induction le with
  | refl => exact e
  | @step j le ih =>
    apply ih (by omega) (fun k lo up => off k lo (by omega))
    have h : j < (rot s (mask t p)).length := by simp; omega
    rw [List.drop_eq_getElem_cons h,get_rot,List.cons_append]
    have o := off j le (by omega)
    exact Expands.silent _ (by simp [event,support,o]) (by simp [event,mask,o]) e

def two (b c : Fin n) : Vec n := fun j => decide (j = b ∨ j = c)
def three (b c d : Fin n) : Vec n := fun j => decide (j = b ∨ j = c ∨ j = d)

theorem pair_cycle (hn : 3 ≤ n) (a b c : Fin n) (ab : hop a 1 = b) (bc : hop b 1 = c)
    (t : Bool) {vs rest : List (Visit n)} (e : Expands (support (two b c)) vs rest) :
    Expands (support (two b c)) (⟨a,b,t⟩ :: ⟨b,c,t⟩ :: vs)
      (rot b (mask t (two b c)) ++ rest) := by
  rw [← @List.drop_zero _ (rot b _)]
  apply fire_one (by omega) (hop_zero b) ab (by simp [two])
  apply fire_one (by omega) bc bc (by simp [two])
  refine skip (j:=n) (by omega) (by omega) ?_ (end_rot e)
  intro k lo up
  have nb : hop b k ≠ b := by
    simpa only [hop_zero] using hop_ne b up (show 0 < n by omega) (by omega)
  have nc : hop b k ≠ c := by rw [← bc]; exact hop_ne b up (by omega) (by omega)
  simp [two,nb,nc]

theorem triple_cycle (hn : 4 ≤ n) (a b c d : Fin n) (ab : hop a 1 = b)
    (bc : hop b 1 = c) (cd : hop c 1 = d)
    (t : Bool) {vs rest : List (Visit n)} (e : Expands (support (three b c d)) vs rest) :
    Expands (support (three b c d)) (⟨c,d,t⟩ :: ⟨a,b,t⟩ :: ⟨b,c,t⟩ :: vs)
      (rot d (mask t (three b c d)) ++ rest) := by
  have db : hop d (n-2) = b := by
    rw [← cd,← bc,hop_add,hop_add,show 1+(1+(n-2)) = n by omega]
    apply Fin.ext
    simp [hop,Nat.add_mod_right,Nat.mod_eq_of_lt b.isLt]
  have dc : hop d (n-1) = c := by
    rw [show n-1 = n-2+1 by omega,← hop_add,db,bc]
  rw [← @List.drop_zero _ (rot d _)]
  apply fire_one (by omega) (hop_zero d) cd (by simp [three])
  refine skip (j:=n-2) (by omega) (by omega) ?_ ?_
  · intro k lo up
    have nb : hop d k ≠ b := by rw [← db]; exact hop_ne d (by omega) (by omega) (by omega)
    have nc : hop d k ≠ c := by rw [← dc]; exact hop_ne d (by omega) (by omega) (by omega)
    have nd : hop d k ≠ d := by
      simpa only [hop_zero] using hop_ne d (show k < n by omega) (show 0 < n by omega) (by omega)
    simp [three,nb,nc,nd]
  apply fire_one (by omega) db ab (by simp [three])
  rw [show n-2+1 = n-1 by omega]
  apply fire_one (by omega) dc bc (by simp [three])
  rw [show n-1+1 = n by omega]
  exact end_rot e

theorem not_self (a : Fin n) {r : Nat} (lo : 0 < r) (hi : r < n) : a ≠ hop a r := by
  simpa only [hop_zero] using hop_ne a (show 0 < n by omega) hi (by omega)

theorem pair_padded (hn : 3 ≤ n) (H : SeedProof.Rules M enc) {R : Axis M} (Q : Compatible R)
    (a : Fin n) : Padded M (pair a (hop a 1) (hop a 2)) := by
  let b := hop a 1
  let c := hop a 2
  have bc : hop b 1 = c := hop_add a 1 1
  have ab : a ≠ b := not_self a (by omega) (by omega)
  have ac : a ≠ c := not_self a (by omega) (by omega)
  apply build H Q b a (two b c) (by simp [two,ab,ac])
  intro rest e
  have step := fun t => @pair_cycle n hn a b c rfl bc t
  simpa only [pair,mask_no,mask_yes,b,c] using step true (step false (step false e))

theorem triple_padded (hn : 4 ≤ n) (H : SeedProof.Rules M enc) {R : Axis M} (Q : Compatible R)
    (a : Fin n) : Padded M (triple a (hop a 1) (hop a 2) (hop a 3)) := by
  let b := hop a 1
  let c := hop a 2
  let d := hop a 3
  have bc : hop b 1 = c := hop_add a 1 1
  have cd : hop c 1 = d := hop_add a 2 1
  have ab : a ≠ b := not_self a (by omega) (by omega)
  have ac : a ≠ c := not_self a (by omega) (by omega)
  have ad : a ≠ d := not_self a (by omega) (by omega)
  apply build H Q d a (three b c d) (by simp [three,ab,ac,ad])
  intro rest e
  have step := fun t => @triple_cycle n hn a b c d rfl bc cd t
  simpa only [triple,mask_no,mask_yes,b,c,d] using step true (step false (step false e))

theorem laws (hn : 3 ≤ n) (H : SeedProof.Rules M enc) {R : Axis M} (Q : Compatible R) :
    Pulses.LocalLaws M :=
  ⟨pair_padded hn H Q, fun h4 _ => triple_padded h4 H Q⟩

theorem gates (hn : 3 ≤ n) (H : SeedProof.Rules M enc) {R : Axis M} (Q : Compatible R)
    (low : LowLaws M) : Gates M :=
  Pulses.gates hn low (laws hn H Q)

end Gasket.Align

