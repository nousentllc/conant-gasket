import Volume
namespace Gasket.Grid
open Sheet Machine SeedProof Settlement
variable {n : Nat}
abbrev Field (n : Nat) := Orders n → Nat
abbrev Op := Jet → Jet
def linear (A : Op) := (∀ f g, A (plus f g) = plus (A f) (A g)) ∧
    A (fun _ => 0) = fun _ => 0
def line (i : Fin n) (q : Orders n) (f : Field n) : Jet := fun r => f (putAt q i r)
def act (i : Fin n) (A : Op) (f : Field n) : Field n := fun q => A (line i q f) (q i)
def mom (i : Fin n) (j : Nat) (f : Field n) := act i (fun u => moment u j) f
def addF (f g : Field n) : Field n := fun q => f q + g q
theorem X_zero (r : Nat) : X (fun _ => 0) r = 0 := by
  induction r with
  | zero => rfl
  | succ r ih => rw [X,ih]
theorem mlin (j : Nat) : linear (fun f => moment f j) := by
  refine ⟨fun f g => moment_add f g j,?_⟩
  induction j with
  | zero => rfl
  | succ j ih => change X (moment (fun _ => 0) j) = _; dsimp only at ih; rw [ih]; exact funext X_zero
theorem clin (b : Bool) : linear (child b) := by
  constructor
  · intro f g; funext i
    unfold child
    cases b <;> by_cases h : i%2=1 <;> simp [plus,h,X_add] <;> omega
  · funext i; simp [child,X_zero]

theorem changeLine (i : Fin n) (q : Orders n) (f : Field n) (a : Nat) :
    line i (putAt q i a) f = line i q f := by
  funext r
  apply congrArg f
  funext k; by_cases h : k=i <;> simp [putAt,h]

theorem commute (i j : Fin n) (ne : i ≠ j) (A : Op) (ha : linear A)
    (f : Field n) (r : Nat) : mom i r (act j A f) = act j A (mom i r f) := by
  funext q
  have swap (u v : Nat) : putAt (putAt q i u) j v = putAt (putAt q j v) i u := by
    funext a; unfold putAt; grind
  let F := fun u v => f (putAt (putAt q i u) j v)
  have a (k t : Nat) :
      moment (fun u => A (F u) (q j)) k t =
        A (fun v => moment (fun u => F u v) k t) (q j) := by
    induction k generalizing t with
    | zero => rfl
    | succ k ih =>
      induction t with
      | zero =>
        change 0 = A (fun _ => 0) _
        rw [ha.2]
      | succ t it =>
        have e : (fun v => moment (fun u => F u v) (k+1) (t+1)) =
            plus (fun v => moment (fun u => F u v) (k+1) t)
              (fun v => moment (fun u => F u v) k t) := rfl
        rw [e,ha.1]
        exact congrArg (fun z => z + moment (fun u => A (F u) (q j)) k t) it |>.trans
          (congrArg (fun z => A (fun v => moment (fun u => F u v) (k+1) t) (q j) + z) (ih t))
  have h (u : Nat) : putAt q i u j = q j := by simp [putAt,Ne.symm ne]
  have g (u : Nat) : putAt q j u i = q i := by simp [putAt,ne]
  have z : line i q (act j A f) = fun u => A (F u) (q j) := by funext u; unfold line act; rw [h]; rfl
  have v : line j q (mom i r f) = fun v => moment (fun u => F u v) r (q i) := by
    funext v; simp only [line,mom,act,g,F,swap]; rfl
  change moment (line i q (act j A f)) r (q i) = A (line j q (mom i r f)) (q j)
  rw [z,v,a]

def multi (y : Orders n) : List (Fin n) → Field n → Field n
| [], f => f
| i :: l, f => mom i (y i) (multi y l f)

theorem plus_multi (y : Orders n) (l : List (Fin n)) (f g : Field n) :
    multi y l (addF f g) = addF (multi y l f) (multi y l g) := by
  induction l with
  | nil => rfl
  | cons i l ih =>
    rw [multi,ih,multi,multi]
    funext q
    exact congrFun (moment_add (line i q (multi y l f)) (line i q (multi y l g)) (y i)) (q i)

theorem push (y : Orders n) (l : List (Fin n)) (j : Fin n) (no : j ∉ l)
    (A : Op) (ha : linear A) (f : Field n) :
    multi y l (act j A f) = act j A (multi y l f) := by
  induction l with
  | nil => rfl
  | cons i l ih =>
    simp at no
    rw [multi,ih no.2,commute i j (Ne.symm no.1) A ha,multi]

theorem focus (y : Orders n) (a b : List (Fin n)) (j : Fin n) (no : j ∉ a)
    (f : Field n) : multi y (a ++ j::b) f = mom j (y j) (multi y (a++b) f) := by
  induction a with
  | nil => rfl
  | cons i l ih =>
    simp at no
    rw [List.cons_append,multi,ih no.2,List.cons_append,multi]
    exact commute i j (Ne.symm no.1) _ (mlin _) _ _

theorem ignore (y : Orders n) (j : Fin n) (a : Nat) (l : List (Fin n)) (no : j ∉ l)
    (f : Field n) : multi (putAt y j a) l f = multi y l f := by
  induction l with
  | nil => rfl
  | cons i l ih =>
    simp at no
    rw [multi,ih no.2,multi,show putAt y j a i = y i by simp [putAt,Ne.symm no.1]]

def jet (q : Orders n) (f : Field n) (y : Orders n) := multi y (List.finRange n) f q

theorem transport (j : Fin n) (b e : Bool) (f : Field n) (q y : Orders n) :
    jet (putAt q j (2*q j + e.toNat)) (act j (child b) f) y =
    row b (y j) e (fun t => jet q f (putAt y j t)) := by
  obtain ⟨a,c,h⟩ := List.append_of_mem (List.mem_finRange j)
  have nd := List.nodup_finRange n
  rw [h,List.nodup_append] at nd
  have left : j ∉ a := fun r => nd.2.2 j r j (by simp) rfl
  have no : j ∉ a ++ c := by simp [left,(List.nodup_cons.mp nd.2.1).1]
  unfold jet
  rw [h,focus _ _ _ _ left,push _ _ _ no _ (clin b)]
  let g := multi y (a++c) f
  have input (t : Nat) :
      multi (putAt y j t) (a ++ j::c) f q = atCell (line j q g) (q j) t := by
    rw [focus _ _ _ _ left,ignore _ _ _ _ no,putAt_self]; rfl
  have out : line j q (act j (child b) g) = child b (line j q g) := by
    funext u
    change child b (line j (putAt q j u) g) (putAt q j u j) = _
    rw [changeLine,putAt_self]
  simp only [input]
  change moment (line j (putAt q j (2*q j + e.toNat)) (act j (child b) g)) (y j)
      (putAt q j (2*q j + e.toNat) j) = _
  rw [changeLine,putAt_self,out]
  cases e
  · exact (double b _ _ _).1
  · exact (double b _ _ _).2

abbrev Board (n : Nat) := Fin n → Field n
abbrev Cell (n : Nat) := Board n × Orders n
def observe (s : Cell n) : State n := fun l => jet s.2 (s.1 l)
def visit (j : Fin n) (e : Bool) (s : Cell n) : Cell n :=
  (fun l => if inc n j.val = l.val then
    addF (act j (child false) (s.1 l)) (act j (child true) (s.1 j))
    else act j (child false) (s.1 l),putAt s.2 j (2*s.2 j + e.toNat))

theorem exact_visit (j : Fin n) (e : Bool) (s : Cell n) :
    observe (visit j e s) = axis j e (observe s) := by
  funext l y
  simp only [observe,visit,axis]
  split
  · have a (q : Orders n) (f g : Field n) :
        jet q (addF f g) y = jet q f y + jet q g y := by
      unfold jet; rw [plus_multi]; rfl
    rw [a,transport,transport]
  · rw [transport,Nat.add_zero]

def prefixAt (d : Vec n) (s : Cell n) : Nat → Cell n
| 0 => s
| j+1 => if h : j < n then visit ⟨j,h⟩ (d ⟨j,h⟩) (prefixAt d s j) else s
def runGrid (w : Word n) (s : Cell n) :=
  w.foldl (fun t d => prefixAt d t n) s

theorem exact_prefix (d : Vec n) (s : Cell n) (j : Nat) :
    observe (prefixAt d s j) = before d (observe s) j := by
  induction j with
  | zero => rfl
  | succ j ih => rw [prefixAt,before]; split <;> simp [exact_visit,ih]

theorem exact_grid (w : Word n) (s : Cell n) :
    observe (runGrid w s) = Machine.play w (observe s) := by
  induction w generalizing s with
  | nil => rfl
  | cons d w ih =>
    change observe (runGrid w (prefixAt d s n)) = Machine.play w (Machine.sweep d (observe s))
    rw [ih,exact_prefix,done]

theorem self (q : Orders n) (i : Fin n) : putAt q i (q i) = q := by
  funext k; by_cases e : k=i <;> simp [putAt,e]

theorem trivial_row (f : Field n) (q : Orders n) (l : List (Fin n)) :
    multi (origin n) l f q = f q := by
  induction l with
  | nil => rfl
  | cons i l ih =>
    change multi (origin n) l f (putAt q i (q i)) = _
    rw [self,ih]

def blank (n : Nat) : Cell n := (fun _ _ => 1,origin n)
theorem framed (n : Nat) : observe (blank n) = frame n := by
  funext l y
  have aux (xs : List (Fin n)) :
      multi y xs (fun _ => 1) (origin n) =
        if ∀ i ∈ xs, y i = 0 then 1 else 0 := by
    classical
    induction xs with
    | nil => simp [multi]
    | cons i xs ih =>
      rw [multi]
      cases e : y i with
      | zero =>
        change multi y xs (fun _ => 1) (putAt (origin n) i (origin n i)) = _
        rw [self,ih]; simp [e]
      | succ a =>
        rw [ite_eq_right (by intro h; have := h i (by simp); omega)]
        rfl
  simpa [observe,blank,jet,frame] using aux (List.finRange n)

/-- At the next cut the inserted colour is the predecessor value before the visit. -/
def color (s : Cell n) (j : Fin n) := s.1 j s.2
def silentCell (h : Nat) (s : Cell n) :=
  ∀ (w : Word n) (d : Vec n) (j : Fin n),
    2^h ∣ color (prefixAt d (runGrid w s) j.val) j

theorem silence_iff (h : Nat) (s : Cell n) :
    silentCell h s ↔ Machine.bubble h (observe s) := by
  have val (t : Cell n) (j : Fin n) : color t j = observe t j (origin n) :=
    (trivial_row _ _ _).symm
  simp only [silentCell,val,exact_prefix,exact_grid,Machine.bubble,Machine.quiet]

open Classical
noncomputable def countGrid (h n r : Nat) (b : Bool) :=
  ((Cylinders.words n r).filter fun w =>
    decide ((silentCell h (runGrid w (blank n))) ↔ b = true)).length

theorem measure (h n r : Nat) :
    countGrid h n r true = number r (frame n) (bubble h) ∧
    countGrid h n r false = number r (frame n) (miss h) := by
  simp [countGrid,number,silence_iff,exact_grid,framed,miss]
  apply congrArg List.length
  apply congrArg (fun p => List.filter p (Cylinders.words n r))
  funext w
  apply Bool.eq_iff_iff.mpr
  change _ ↔ decide (miss h (play w (frame n))) = true
  rw [decide_eq_true_iff]
  by_cases h1 : bubble h (play w (frame n)) <;> simp [miss,h1]

theorem critical (hn : 2 ≤ n) (h : Nat) :
    (∀ m : Nat, ∃ N : Nat, ∀ j ≥ N,
      m * countGrid h n j false ≤ (2^n)^j) ↔ h ≤ n := by
  simp only [(measure h n _).2]
  exact full_iff hn h

theorem coexistence (hn : 2 ≤ n) :
    ∃ l : Nat, ∀ k, (2^n)^k ≤ countGrid (n+1) n (l+k) true ∧
                    (2^n)^k ≤ countGrid (n+1) n (l+k) false := by
  simp only [(measure (n+1) n _).1,(measure (n+1) n _).2]
  exact positive hn
end Gasket.Grid
