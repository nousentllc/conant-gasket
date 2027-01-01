import Settlement

/-! Finite local pulse schedules in arbitrary dimension. -/
namespace Gasket.Pulses
open Gasket.Settlement

variable {n : Nat} {I L : Type}

structure Visit (n : Nat) where
  src : Fin n
  dst : Fin n
  bit : Bool

def write (x : Vec n) (j : Fin n) (b : Bool) : Vec n :=
  fun i => if i = j then b else x i

/-- The quotient rule on one basis term. Count terminal paths by field
modulo two. A copy writes the bit, an advance retains the old string. -/
def paths : List (Visit n) → Fin n → Vec n → Vec n
  | [], k, _ => unit k
  | v :: vs, k, x =>
    add (paths vs k (write x v.dst v.bit))
        (if k = v.src ∧ x v.dst ≠ v.bit then paths vs v.dst x else nilv)

/-- Pulses at 0,1. Include a further zero visit to both axes after their switches back. -/
def pair (a b c : Fin n) : List (Visit n) :=
  [⟨a,b,true⟩, ⟨b,c,true⟩, ⟨a,b,false⟩, ⟨b,c,false⟩,
   ⟨a,b,false⟩, ⟨b,c,false⟩]

/-- Pulses at 2−n,0,1. Include a further zero visit per axis after its switch back. -/
def triple (a b c d : Fin n) : List (Visit n) :=
  [⟨c,d,true⟩, ⟨a,b,true⟩, ⟨b,c,true⟩, ⟨c,d,false⟩, ⟨a,b,false⟩, ⟨b,c,false⟩,
   ⟨c,d,false⟩, ⟨a,b,false⟩, ⟨b,c,false⟩]

theorem pair_paths (a b c : Fin n) (ab : a ≠ b) (ac : a ≠ c) (bc : b ≠ c)
    (k : Fin n) : paths (pair a b c) k nilv = gate a c (unit k) := by
  funext i
  by_cases ka : k = a
  · subst k
    simp [pair, paths, write, add, nilv, unit, gate, ab, bc, ab.symm, ac.symm, bc.symm]
    <;> by_cases h : i = c <;> simp [h, ac.symm, bc.symm]
  by_cases kb : k = b
  · subst k
    simp [pair, paths, write, add, nilv, unit, gate, ab, bc, ab.symm, ac.symm, bc.symm]
  simp [pair, paths, write, add, nilv, unit, gate, ka, kb, Ne.symm ka]

def extra (a b c d : Fin n) (x : Vec n) : Vec n :=
  gate a c (gate b d (gate a d x))

theorem triple_paths (a b c d : Fin n)
    (ab : a ≠ b) (ac : a ≠ c) (ad : a ≠ d) (bc : b ≠ c) (bd : b ≠ d) (cd : c ≠ d)
    (k : Fin n) : paths (triple a b c d) k nilv = extra a b c d (unit k) := by
  funext i
  by_cases ka : k = a
  · subst k
    simp [triple, paths, write, add, nilv, unit, extra, gate, ab, ac, ad, bc, bd, cd,
      ab.symm, ac.symm, ad.symm, bc.symm, bd.symm, cd.symm]
    <;> by_cases h : i = c <;> by_cases g : i = d
    <;> simp [h, g, ac.symm, ad.symm, bc.symm, bd.symm, cd.symm, cd]
  by_cases kb : k = b
  · subst k
    simp [triple, paths, write, add, nilv, unit, extra, gate, ab, ad, bc, bd, cd,
      ab.symm, ac.symm, ad.symm, bc.symm, bd.symm, cd.symm]
    <;> by_cases h : i = c <;> by_cases g : i = d
    <;> simp [h, g, bc.symm, bd.symm, cd]
  by_cases kc : k = c
  · subst k
    simp [triple, paths, write, add, nilv, unit, extra, gate, ac, ad, bc, bd, cd,
      ac.symm, ad.symm, bc.symm, bd.symm, cd.symm]
  simp [triple, paths, write, add, nilv, unit, extra, gate, ka, kb, kc,
    Ne.symm ka, Ne.symm kb, ad, bd]

/-- All branches end with bit i cleared. -/
def Clean : List (Visit n) → Fin n → Vec n → Fin n → Prop
  | [], _, x, i => x i = false
  | v :: vs, k, x, i =>
      Clean vs k (write x v.dst v.bit) i ∧
      (k = v.src ∧ x v.dst ≠ v.bit → Clean vs v.dst x i)

theorem pair_clean (a b c : Fin n) (ab : a ≠ b) (ac : a ≠ c) (bc : b ≠ c)
    (k i : Fin n) : Clean (pair a b c) k nilv i := by
  by_cases ib : i = b <;> by_cases ic : i = c <;>
    simp [pair,Clean,write,nilv,bc,ab.symm,ac.symm,bc.symm,ib,ic]

theorem triple_clean (a b c d : Fin n)
    (ab : a ≠ b) (ac : a ≠ c) (ad : a ≠ d) (bc : b ≠ c) (bd : b ≠ d) (cd : c ≠ d)
    (k i : Fin n) : Clean (triple a b c d) k nilv i := by
  by_cases ib : i = b <;> by_cases ic : i = c <;> by_cases id : i = d <;>
    simp [triple,Clean,write,nilv,bc,bd,cd,
      ab.symm,ac.symm,ad.symm,bc.symm,bd.symm,cd.symm,ib,ic,id]

/-- A linear axis action on quotient basis states. -/
structure Axis (M : Model n I L) where
  atom : Fin n → Vec n → Space L
  step : Visit n → Space L → Space L
  lin : ∀ v, Linear (step v)
  zero : ∀ k, atom k nilv = M.C (unit k)
  rule : ∀ v k x, step v (atom k x) =
    add (atom k (write x v.dst v.bit))
        (if k = v.src ∧ x v.dst ≠ v.bit then atom v.dst x else nilv)

variable {M : Model n I L}

def act (R : Axis M) : List (Visit n) → Space L → Space L
  | [], s => s
  | v :: vs, s => act R vs (R.step v s)

theorem act_lin (R : Axis M) (vs) : Linear (act R vs) := by
  induction vs with
  | nil => intro x y; rfl
  | cons v vs ih => intro x y; simp only [act,R.lin v x y,ih _ _]

/-- Active visits stay in S. Between them, visits outside S with zero
digit may be inserted. Any zero visits are allowed after the last reset. -/
inductive Expands (S : Fin n → Prop) : List (Visit n) → List (Visit n) → Prop where
  | done {tail} (z : ∀ v ∈ tail, v.bit = false) : Expands S [] tail
  | active {vs full} (v : Visit n) (inS : S v.dst) (e : Expands S vs full) :
      Expands S (v :: vs) (v :: full)
  | silent {vs full} (v : Visit n) (outS : ¬ S v.dst) (z : v.bit = false)
      (e : Expands S vs full) : Expands S vs (v :: full)

theorem act_zero (R : Axis M) (vs : List (Visit n)) (k : Fin n)
    (z : ∀ v ∈ vs, v.bit = false) : act R vs (R.atom k nilv) = R.atom k nilv := by
  induction vs with
  | nil => rfl
  | cons v vs ih =>
    have w : write (nilv : Vec n) v.dst v.bit = nilv := by
      funext i; simp [write,nilv,z v (by simp)]
    rw [act,R.rule,w,ite_eq_right (by simp [nilv,z v (by simp)]), add_nil]
    exact ih (fun u hu => z u (by simp [hu]))

theorem act_eval (R : Axis M) {vs full} {S : Fin n → Prop}
    (exp : Expands S vs full) (k : Fin n) (x : Vec n)
    (supp : ∀ j, ¬ S j → x j = false)
    (clean : ∀ i, Clean vs k x i) : act R full (R.atom k x) = M.C (paths vs k x) := by
  induction exp generalizing k x with
  | done z =>
    have z' : x = nilv := funext clean
    rw [z',act_zero R _ _ z,R.zero,paths]
  | @active vs full v inS _ ih =>
    have sw : ∀ j, ¬ S j → write x v.dst v.bit j = false := by
      intro j no
      have ne : j ≠ v.dst := by intro e; subst j; contradiction
      simp [write,ne,supp j no]
    rw [act,R.rule,act_lin R full _ _,paths,M.linC _ _,ih _ _ sw (fun i => (clean i).1)]
    split
    · next h => rw [ih _ _ supp (fun i => (clean i).2 h)]
    · rw [(act_lin R full).zero,M.linC.zero]
  | silent v no z _ ih =>
    have w : write x v.dst v.bit = x := by
      funext i
      by_cases e : i = v.dst
      · subst i; simp [write,z,supp v.dst no]
      · simp [write,e]
    rw [act,R.rule,w,ite_eq_right (by simp [z,supp v.dst no]),add_nil]
    exact ih k x supp clean

private theorem lin_ext {A B : Vec n → Space I} (ha : Linear A) (hb : Linear B)
    (basis : ∀ k, A (unit k) = B (unit k)) (x : Vec n) : A x = B x := by
  let pref (k : Nat) : Vec n := fun i => if i.val < k then x i else false
  have aux (k : Nat) (hk : k ≤ n) : A (pref k) = B (pref k) := by
    induction k with
    | zero =>
      have z : pref 0 = nilv := by funext i; simp [pref,nilv]
      rw [z,ha.zero,hb.zero]
    | succ k ih =>
      let i : Fin n := ⟨k, hk⟩
      have step : pref (k+1) = add (pref k) (mask (x i) (unit i)) := by
        funext j
        by_cases e : j = i
        · subst j; simp [pref,i,add,mask,unit]
        · have ne : j.val ≠ k := fun eq => e (Fin.ext eq)
          have ht : j.val < k+1 ↔ j.val < k := by omega
          simp [pref,add,mask,unit,e,ht]
      rw [step, ha _ _, hb _ _, ih (by omega), ha.scale, hb.scale, basis]
  have full : pref n = x := by funext i; simp [pref]
  simpa only [full] using aux n (by omega)

theorem gate_lin (i j : Fin n) : Linear (gate i j) := by
  intro x y
  funext k
  by_cases h : k = j
  · subst k
    simp only [gate,add,↓reduceIte]
    cases x j <;> cases x i <;> cases y j <;> cases y i <;> rfl
  · simp [gate,add,h]

/-- The active visits are abstracted from a whole-sweep word. Equality on
the quotient and return to pure constants are separate requirements. -/
def Padded (M : Model n I L) (vs : List (Visit n)) : Prop :=
  ∃ (w : Word n) (R : Axis M) (S : Fin n → Prop) (pre full : List (Visit n)),
    (∀ v ∈ pre, v.bit = false) ∧ Expands S vs full ∧
    (∀ k, run M.qstep w (M.C (unit k)) = act R full (act R pre (R.atom k nilv))) ∧
    (∀ k, ∃ y, run M.step w (M.K (unit k)) = M.K y)

theorem implement {M : Model n I L}
    (inj : ∀ x y, M.C x = M.C y → x = y)
    {vs} (h : Padded M vs) {g : Vec n → Vec n} (lin : Linear g)
    (bits : ∀ k i, Clean vs k nilv i) (ev : ∀ k, paths vs k nilv = g (unit k)) :
    ∃ w, ∀ x, run M.step w (M.K x) = M.K (g x) := by
  obtain ⟨w,R,S,pre,full,zpre,exp,quot,clean⟩ := h
  refine ⟨w,lin_ext (A := fun x => run M.step w (M.K x)) (B := fun x => M.K (g x)) ?_ ?_ ?_⟩
  · intro x y; dsimp only; rw [M.kLin _ _, (linRun M.stepLin w) _ _]
  · intro x y; dsimp only; rw [lin _ _, M.kLin _ _]
  intro k
  obtain ⟨y,hy⟩ := clean k
  have eq : M.C y = M.C (g (unit k)) := by
    calc
      M.C y = M.project (run M.step w (M.K (unit k))) := congrArg M.project hy.symm
      _ = run M.qstep w (M.C (unit k)) := M.factors w _
      _ = act R full (R.atom k nilv) := by rw [quot k, act_zero R pre k zpre]
      _ = M.C (paths vs k nilv) := act_eval R exp k nilv (by intros; rfl) (bits k)
      _ = M.C (g (unit k)) := by rw [ev]
  rw [hy, inj _ _ eq]

def hop (a : Fin n) (r : Nat) : Fin n :=
  ⟨(a.val+r)%n,Nat.mod_lt _ (by have := a.isLt; omega)⟩

private theorem hop_ne (a : Fin n) (r s : Nat) (hrs : r < s) (hs : s < n) :
    hop a r ≠ hop a s := by
  have step : ∀ k < n, (a.val+k)%n = if a.val+k<n then a.val+k else a.val+k-n := by
    intro k hk
    split
    · exact Nat.mod_eq_of_lt (by omega)
    · rw [Nat.mod_eq_sub_mod (by omega), Nat.mod_eq_of_lt (by omega)]
  intro e
  have eq := congrArg Fin.val e
  change (a.val+r)%n = (a.val+s)%n at eq
  rw [step r (by omega), step s hs] at eq
  split at eq <;> split at eq <;> omega

private theorem start_ne (a : Fin n) (s : Nat) (hs : 0 < s) (h : s < n) :
    a ≠ hop a s := by
  have z : hop a 0 = a := by apply Fin.ext; simp [hop, Nat.mod_eq_of_lt a.isLt]
  simpa only [z] using hop_ne a 0 s hs h

structure LocalLaws (M : Model n I L) : Prop where
  two : ∀ a, Padded M (pair a (hop a 1) (hop a 2))
  three : 4 ≤ n → n % 2 = 0 → ∀ a, Padded M (triple a (hop a 1) (hop a 2) (hop a 3))

theorem gates {M : Model n I L} (hn : 3 ≤ n) (low : LowLaws M) (h : LocalLaws M) :
    Gates M := by
  have inj : ∀ x y, M.C x = M.C y → x = y := by
    intro x y e
    exact (low.unique x y false false (by simp [Model.band,e])).1
  have two (a c : Fin n) (eq : c.val = (a.val+2)%n) :
      ∃ w, ∀ x, run M.step w (M.K x) = M.K (gate a c x) := by
    have hc : c = hop a 2 := Fin.ext eq
    subst c
    exact implement inj (h.two a) (gate_lin _ _) (pair_clean _ _ _
      (start_ne a 1 (by omega) (by omega)) (start_ne a 2 (by omega) (by omega))
      (hop_ne a 1 2 (by omega) (by omega))) (pair_paths _ _ _
      (start_ne a 1 (by omega) (by omega)) (start_ne a 2 (by omega) (by omega))
      (hop_ne a 1 2 (by omega) (by omega)))
  refine ⟨two,?_⟩
  intro h4 he a j ej
  have hj : j = hop a 3 := Fin.ext ej
  subst j
  let b := hop a 1
  let c := hop a 2
  let d := hop a 3
  have ac : a ≠ c := start_ne a 2 (by omega) (by omega)
  have bd : b ≠ d := hop_ne a 1 3 (by omega) (by omega)
  have lin : Linear (extra a b c d) := by
    intro x y
    unfold extra
    rw [gate_lin a d _ _, gate_lin b d _ _, gate_lin a c _ _]
  obtain ⟨w,hw⟩ := implement inj (h.three h4 he a) lin (triple_clean a b c d
    (start_ne a 1 (by omega) (by omega)) ac (start_ne a 3 (by omega) (by omega))
    (hop_ne a 1 2 (by omega) (by omega)) bd (hop_ne a 2 3 (by omega) (by omega))) (triple_paths a b c d
    (start_ne a 1 (by omega) (by omega)) ac (start_ne a 3 (by omega) (by omega))
    (hop_ne a 1 2 (by omega) (by omega)) bd (hop_ne a 2 3 (by omega) (by omega)))
  obtain ⟨u,hu⟩ := two a c rfl
  obtain ⟨v,hv⟩ := two b d (by
    change (a.val+3)%n = ((a.val+1)%n+2)%n
    rw [Nat.mod_add_mod, Nat.add_assoc])
  refine ⟨w ++ u ++ v, ?_⟩
  intro x
  rw [cat,cat,hw,hu,hv]
  unfold extra
  rw [gate_twice a c ac,gate_twice b d bd]

end Gasket.Pulses

