import Trace
namespace Atlas
open Lineage
def machine (d : Nat) : Lineage.Machine (Nat × Gasket.Lineage.Corners 3) (Nat × Bool) where
  emit := fun s => (s.1,s.2 (Fin.ofNat 3 s.1) Gasket.Settlement.nilv)
  child := step d

structure Types where
  size : Nat
  width : Nat
  names : Nat
  reps : Nat
  colors : Nat
  l : Nat
  r : Nat
  sort : Sorter
  history : List Nat

def label (q : Types) := col q.names
def tint (q : Types) (a : Nat) := (get 3 q.colors a / 2, get 3 q.colors a % 2 == 1)
def localOK (g : Graph) (s : Bool) (q : Types) (i : Nat) :=
  let a := label q i
  decide (a < q.size) && ((decide (a < q.width)) == (tag g i == 0)) &&
  (tint q a == (tag g i, (values g i (Fin.ofNat 3 (tag g i))).testBit 0)) &&
  (Machine.both s (label q (edge g i false)) (label q (edge g i true)) ==
      (col q.l a,col q.r a))

-- Hash collisions cannot identify two types. Strictness is independently checked.
def mix (s : Bool) (c : Nat × Bool) (x y : Nat) :=
  let p := Machine.both s x y
  ((c.1*2+c.2.toNat)*8191 + p.1*65537 + p.2*131071 + p.1*p.2*17) % 4294967291

def column (a : Nat) := get 32 a
def historyOK (s : Bool) (q : Types) : List Nat → Bool
| [] => true
| a::l => every (fun i => column a i == mix s (tint q i)
    (column (l.headD 0) (col q.l i)) (column (l.headD 0) (col q.r i))) q.size &&
    historyOK s q l

def good (g : Graph) (s : Bool) (q : Types) :=
  every (localOK g s q) g.n &&
  every (fun i => decide (col q.reps i < g.n) && label q (col q.reps i) == i) q.size &&
  decide (q.width ≤ q.size) && historyOK s q q.history &&
  strict q.sort (column (q.history.headD 0)) q.size

variable {g : Graph} {d : Nat} {s : Bool} {q : Types}
theorem localRow (p : good g s q = true) {i : Nat} (h : i < g.n) :
    label q i < q.size ∧ (label q i < q.width ↔ tag g i = 0) ∧
    tint q (label q i) = (machine d).emit (repr g i) ∧
    Machine.both s (label q (edge g i false)) (label q (edge g i true)) =
      (col q.l (label q i),col q.r (label q i)) := by
  simp only [good,Bool.and_eq_true] at p
  have r := each p.1.1.1.1 i h
  simp only [localOK,Bool.and_eq_true,beq_iff_eq] at r
  exact ⟨of_decide_eq_true r.1.1.1,by simpa using (Bool.eq_iff_iff.mp r.1.1.2),r.1.2,r.2⟩

theorem mixEq (s : Bool) (c : Nat × Bool) {a b x y : Nat}
    (e : Machine.both s a b = (x,y)) (f : Nat → Nat) :
    mix s c (f a) (f b) = mix s c (f x) (f y) := by
  suffices Machine.both s (f a) (f b) = Machine.both s (f x) (f y) by unfold mix; rw [this]
  rw [Machine.pairLaw]
  cases s
  · simp [Machine.both] at e; simp [e]
  · simp [Machine.both] at e
    obtain ⟨rfl,rfl⟩ := e
    rcases Nat.le_total a b with h|h
    · left; simp [Nat.min_eq_left h,Nat.max_eq_right h]
    · right; simp [Nat.min_eq_right h,Nat.max_eq_left h]

theorem depth (v : valid d g = true) (p : good g s q = true)
    (l : List Nat) (a : historyOK s q l = true) {i k : Nat} (hi : i < g.n) (hk : k < g.n)
    (e : (machine d).view s l.length (repr g i) (repr g k)) :
    column (l.headD 0) (label q i) = column (l.headD 0) (label q k) := by
  induction l generalizing i k with
  | nil => simp [column,get]
  | cons b l ih =>
    rw [historyOK,Bool.and_eq_true] at a
    have recode (u : Nat) (h : u < g.n) :
        column b (label q u) = mix s ((machine d).emit (repr g u))
        (column (l.headD 0) (label q (edge g u false)))
        (column (l.headD 0) (label q (edge g u true))) := by
      obtain ⟨r,_,t,z⟩ := localRow (d:=d) p h
      rw [mixEq s _ z,← t]
      exact beq_iff_eq.mp (each a.1 _ r)
    rw [List.headD_cons,recode i hi,recode k hk]
    obtain ⟨t,b,u,m⟩ := e
    have pair (z : Bool) := ih a.2 (next v hi z).1 (next v hk (z ^^ b)).1
      (by rw [(next v hi z).2,(next v hk (z ^^ b)).2]; exact m z)
    rw [t]
    unfold mix
    have j := pair true
    have k' := pair false
    cases b
    · simp only [Bool.xor_false] at j k'
      rw [j,k']
    · have h := u rfl
      subst s
      rw [j,k']
      simp [Machine.both,Nat.min_comm,Nat.max_comm]

theorem classified (v : valid d g = true) (p : good g s q = true)
    {i k : Nat} (hi : i < g.n) (hk : k < g.n) :
    (machine d).equivTree s (repr g i) (repr g k) ↔ label q i = label q k := by
  constructor
  · intro e
    have a := p
    simp only [good,Bool.and_eq_true] at a
    exact unique a.2 (localRow (d:=d) p hi).1 (localRow (d:=d) p hk).1
      (depth v p _ a.1.2 hi hk ((machine d).allDepths e _))
  · intro e
    let R := fun x y => ∃ a b, a < g.n ∧ b < g.n ∧ x = repr g a ∧ y = repr g b ∧ label q a = label q b
    refine ⟨R,⟨i,k,hi,hk,rfl,rfl,e⟩,?_⟩
    rintro _ _ ⟨a,b,ha,hb,rfl,rfl,eq⟩
    obtain ⟨_,_,u,j⟩ := localRow (d:=d) p ha
    obtain ⟨_,_,w,l⟩ := localRow (d:=d) p hb
    rw [eq] at u j
    refine ⟨u.symm.trans w,?_⟩
    have lift (x y : Bool) (t : label q (edge g a x) = label q (edge g b y)) :
        R ((machine d).child (repr g a) x) ((machine d).child (repr g b) y) :=
      ⟨_,_,(next v ha x).1,(next v hb y).1,(next v ha x).2.symm,(next v hb y).2.symm,t⟩
    rcases (Machine.pairLaw _ _ _ _ _).mp (j.trans l.symm) with t|t
    · exact ⟨false,by simp,fun z => by cases z; exact lift _ _ t.1; exact lift _ _ t.2⟩
    · exact ⟨true,fun _ => t.1,fun z => by cases z; exact lift _ _ t.2.1; exact lift _ _ t.2.2⟩

theorem realized (_v : valid d g = true) (p : good g s q = true) (a : Nat) :
    a < q.width ↔ ∃ i, i < g.n ∧ tag g i = 0 ∧ label q i = a := by
  constructor
  · intro h
    have t := p
    simp only [good,Bool.and_eq_true,decide_eq_true_eq] at t
    have r := each t.1.1.1.2 _ (Nat.lt_of_lt_of_le h t.1.1.2)
    simp only [Bool.and_eq_true,decide_eq_true_eq,beq_iff_eq] at r
    exact ⟨_,r.1,(localRow (d:=d) p r.1).2.1.mp (r.2.symm ▸ h),r.2⟩
  · rintro ⟨i,hi,z,rfl⟩
    exact (localRow (d:=d) p hi).2.1.mpr z
end Atlas
