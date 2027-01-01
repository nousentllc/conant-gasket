import Memory
namespace Gasket.Query
open Settlement SeedProof Machine
variable {n : Nat}

def score (w : Word n) (x : Vec n) :=
  run Raw.sweep w (Raw.constants x)

theorem lin (w : Word n) : Linear (score w) := by
  intro a b
  unfold score
  rw [Raw.kLin n _ _,linRun Raw.sweep_lin _ _ _]

def witness (a : Vec n) (w : Word n) :=
  (∀ x, score w x = nilv ∨ score w x = Raw.corner n) ∧
  (∀ i, score w (unit i.rev) = mask (a i) (Raw.corner n))

def has (a : Vec n) := ∃ w, witness a w

theorem move {a : Vec n} (i j : Fin n)
    (g : ∃ v, ∀ x, score v x = Raw.constants (gate j.rev i.rev x)) :
    has a → has (gate i j a) := by
  rintro ⟨w,hw,ha⟩
  obtain ⟨v,hv⟩ := g
  have h (x : Vec n) : score (v ++ w) x = score w (gate j.rev i.rev x) := by
    unfold score at *
    rw [Settlement.cat,hv]
  refine ⟨v ++ w,fun x => by rw [h]; exact hw _,fun k => ?_⟩
  rw [h]
  by_cases e : k = j
  · subst k
    have eq : gate j.rev i.rev (unit j.rev) = add (unit j.rev) (unit i.rev) := by
      funext p; by_cases t : p = i.rev <;> simp [gate,t,add,unit]
    rw [eq,lin w _ _,ha,ha]
    funext p
    simp [mask,gate,add]
    cases a i <;> cases a j <;> cases Raw.corner n p <;> rfl
  · have eq : gate j.rev i.rev (unit k.rev) = unit k.rev := by
      have ne : j.rev ≠ k.rev := fun t => e (by simpa using congrArg Fin.rev t.symm)
      funext p; simp [gate,unit,ne]
    rw [eq,ha]; simp [gate,e]

theorem allMasks (hn : 3 ≤ n) (b : Vec n) (hb : b ≠ nilv) : has b := by
  obtain ⟨s,hs,_,q,hq⟩ := Cyclic.settlingReachability (n:=n) (by omega)
  let w := q ++ s
  have lim (x : Vec n) : score w x = nilv ∨ score w x = Raw.corner n := by
    unfold score w
    rw [Settlement.cat]
    exact hs _
  classical
  let a : Vec n := fun i => decide (score w (unit i.rev) = Raw.corner n)
  have ha (i : Fin n) : score w (unit i.rev) = mask (a i) (Raw.corner n) := by
    rcases lim (unit i.rev) with e|e
    · simp [a,e,Ne.symm (Raw.corner_ne n (by omega))]
    · simp [a,e]
  have nz : a ≠ nilv := by
    intro h
    have z (i : Fin n) : score w (unit i) = nilv := by
      simpa [h,nilv] using ha i.rev
    have f : score w allv = nilv := by
      rw [← Bands.units allv,Bands.hom _ (lin w)]
      unfold Bands.total
      induction List.finRange n with
      | nil => rfl
      | cons i l ih => simp only [Bands.sumL,allv,mask_yes,z,nil_add] at ih ⊢; exact ih
    exact Raw.corner_ne n (by omega) (hq.symm.trans f)
  have g := Cyclic.gates (Cyclic.canonical n) hn
  have rev (i j : Fin n) (d : Nat) (hd : d ≤ n) (e : j.val = (i.val+d)%n) :
      i.rev.val = (j.rev.val+d)%n := by
    simp only [Fin.val_rev]
    by_cases t : i.val+d < n
    · rw [Nat.mod_eq_of_lt t] at e
      rw [Nat.mod_eq_of_lt (by omega)]
      omega
    · rw [Nat.mod_eq_sub_mod (by omega),Nat.mod_eq_of_lt (by omega)] at e
      rw [Nat.mod_eq_sub_mod (by omega),Nat.mod_eq_of_lt (by omega)]
      omega
  let R := fun x y : Vec n => has x → has y
  have two : ∀ x i j, j.val = (i.val+2)%n → R x (gate i j x) :=
    fun _ i j e => move i j (g.two _ _ (rev i j 2 (by omega) e))
  have start : has a := ⟨w,lim,ha⟩
  by_cases odd : n%2=1
  · exact control_odd hn R (fun _ x => x) (fun _ _ _ f k => k ∘ f) two odd a b nz hb start
  have three : 4 ≤ n → ∀ x i j, j.val = (i.val+3)%n → R x (gate i j x) :=
    fun h _ i j e => move i j (g.three h (by omega) _ _ (rev i j 3 (by omega) e))
  exact control hn R (fun _ x => x) (fun _ _ _ f k => k ∘ f) two three a b nz hb start

def additive (f : Vec n → Bool) := ∀ x y, f (add x y) = (f x ^^ f y)

theorem experiment (hn : 3 ≤ n) (a : Vec n) (ha : a ≠ nilv) :
    ∃ (v : Word n) (f : Vec n → Bool), additive f ∧ (∀ i : Fin n, f (unit i.rev) = a i) ∧
    ∀ (x : Vec n) (s : State n), read s = Raw.constants x →
      ∀ u, (¬bubble (n+1) (play (v ++ u) s) ↔ f x = true) := by
  classical
  obtain ⟨w,lim,hw⟩ := allMasks hn _ ha
  obtain ⟨r,hr⟩ := even_force (n:=n) (by omega)
  let f := fun x => decide (score w x = Raw.corner n)
  have nz := Raw.corner_ne n (by omega)
  have eq (x) : score w x = mask (f x) (Raw.corner n) := by
    rcases lim x with h|h <;> simp [f,h,Ne.symm nz]
  have inj {b c : Bool} (h : mask b (Raw.corner n) = mask c (Raw.corner n)) : b = c := by
    cases b <;> cases c <;> simp_all only [mask_no,mask_yes,Ne.symm nz] <;> contradiction
  refine ⟨w ++ r,f,?_,fun i => inj ((eq _).symm.trans (hw i)),?_⟩
  · intro x y
    apply inj
    rw [← eq,lin w _ _,eq x,eq y]
    cases f x <;> cases f y <;> simp
  · intro x s hs u
    have t : read (play w s) = mask (f x) (Raw.corner n) := by
      rw [read_play,hs]; exact eq x
    rw [Machine.cat,Machine.cat]
    cases h : f x
    · rw [h,mask_no] at t
      exact iff_of_false (not_not_intro (hereditary (silent (hr _ t)) _)) (by decide)
    · rw [h,mask_yes] at t
      exact iff_of_true (excludes (by omega) _ (corner_keep _ (corner_keep _ t _) _)) rfl

theorem pad (s : State n) (x : Vec n) (hx : read s = Raw.constants x) (v : Word n)
    (L : Nat) (le : v.length ≤ L) :
    ∃ p : Word n, (p ++ v).length = L ∧ read (play p s) = Raw.constants x := by
  refine ⟨List.replicate (L-v.length) nilv,by simp; omega,?_⟩
  rw [read_play,hx,Cyclic.pad]

theorem maxLen (v : Vec n → Word n) : ∃ L, ∀ a, (v a).length ≤ L := by
  refine ⟨((bitTable n).map fun a => (v a).length).sum,fun a => ?_⟩
  have h := in_bitTable a
  generalize bitTable n = xs at *
  induction xs with
  | nil => contradiction
  | cons b l ih =>
    simp only [List.map_cons,List.sum_cons]
    rcases List.mem_cons.mp h with rfl|e
    · omega
    · have := ih e; omega

theorem table (hn : 3 ≤ n) :
    ∃ (H Q : Vec n → Word n) (T : Vec n → Vec n → Bool) (l k : Nat),
      (∀ x, (H x).length = l) ∧ ∀ a, a ≠ nilv →
        (Q a).length = k ∧ additive (T a) ∧ (∀ i : Fin n, T a (unit i.rev) = a i) ∧
        ∀ x u, (¬bubble (n+1) (play (H x ++ Q a ++ u) (frame n)) ↔ T a x = true) := by
  classical
  let p (x : Vec n) := Classical.choose (Predict.accessible hn x)
  obtain ⟨l,hl⟩ := maxLen p
  let H (x : Vec n) := List.replicate (l-(p x).length) nilv ++ p x
  have first (x : Vec n) : read (play (H x) (frame n)) = Raw.constants x := by
    unfold H
    rw [read_play,Settlement.cat,initial,Cyclic.pad,← initial,← read_play]
    exact Classical.choose_spec (Predict.accessible hn x)
  let v (a : Vec n) := if h : a ≠ nilv then Classical.choose (experiment hn a h) else []
  let T (a : Vec n) := if h : a ≠ nilv then
    Classical.choose (Classical.choose_spec (experiment hn a h)) else nilv
  obtain ⟨k,hk⟩ := maxLen v
  let Q (a : Vec n) := List.replicate (k-(v a).length) nilv ++ v a
  refine ⟨H,Q,T,l,k,fun x => by simp [H]; have := hl x; omega,fun a ha => ?_⟩
  have z := Classical.choose_spec (Classical.choose_spec (experiment hn a ha))
  have spec : additive (T a) ∧ (∀ i : Fin n, T a (unit i.rev) = a i) ∧
      ∀ x s, read s = Raw.constants x → ∀ u, (¬bubble (n+1) (play (v a ++ u) s) ↔ T a x = true) := by
    simpa only [T,v,dite_eq_left ha] using z
  refine ⟨by simp [Q]; have := hk a; omega,spec.1,spec.2.1,fun x u => ?_⟩
  unfold Q
  rw [List.append_assoc (H x) _ u,List.append_assoc _ (v a) u,Machine.cat (H x),Machine.cat _ (v a ++ u)]
  apply spec.2.2
  rw [read_play,first,Cyclic.pad]
end Gasket.Query
