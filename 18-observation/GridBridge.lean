import Reach
namespace Fold.Grid
open Fold
set_option maxHeartbeats 2000000
abbrev Field := Bits → Bool
abbrev Full := List Field

-- A mask bit selects the strict prefix on that axis. Only masks of length D
-- are read. The active axis moves from first to last at each cut.
def gate (e b : Bool) := !b || e
def copy (e : Bool) (f : Field) : Field := fun m =>
  gate e (m.getLast?.getD false) && f (false::m.dropLast)
def modify (e : Bool) (f g : Field) : Field := fun m =>
  let b := m.getLast?.getD false
  let u := m.dropLast
  copy e g m ^^ (if b then !e && f (true::u) else f (true::u) ^^ (e && f (false::u)))
def step (e : Bool) : Full → Full
| f::g::fs => modify e f g :: (fs.map (copy e) ++ [copy e f])
| t => t

def prod : Bits → Bits → Bool
| a::h,b::m => gate a b && prod h m
| _,_ => true

def wave : Bits → Bits → Bits → Bool
| a::h,b::y,c::m =>
    (b && gate (!a) c && prod (h.map Bool.not) m) ^^ (gate a c && wave h y m)
| _,_,_ => false

def front (a : Bool) (h y : Bits) : Field := fun m =>
  (a && prod h m) ^^ wave h y m

theorem prodLast (h m : Bits) (e c : Bool) (hm : m.length=h.length) :
    prod (h++[e]) (m++[c]) = (prod h m && gate e c) := by
  induction h generalizing m with
  | nil => cases m <;> simp_all [prod]
  | cons a h ih =>
    cases m with
    | nil => simp at hm
    | cons b m =>
      simp only [List.length_cons,Nat.succ.injEq] at hm
      simp only [List.cons_append,prod,ih m hm,Bool.and_assoc]

theorem waveZero (h m : Bits) : wave h (Z h.length) m = false := by
  induction h generalizing m with
  | nil => rfl
  | cons a h ih =>
    cases m <;> simp [wave,Z,List.replicate_succ] <;> exact fun _ => ih _

theorem waveLast (h y m : Bits) (e a c : Bool) (hy : y.length=h.length) (hm : m.length=h.length) :
    wave (h++[e]) (y++[a]) (m++[c]) = ((wave h y m ^^ (a && prod h m)) && gate (!e) c) := by
  induction h generalizing m y with
  | nil => cases y <;> cases m <;> simp_all [wave,prod]
  | cons b h ih =>
    cases y with
    | nil => simp at hy
    | cons d y =>
      cases m with
      | nil => simp at hm
      | cons r m =>
        simp only [List.length_cons,Nat.succ.injEq] at hm hy
        simp only [List.cons_append,wave,List.map_append,List.map_cons,List.map_nil,
          prodLast (h.map Bool.not) m (!e) c (by simp [hm]),ih y m hy hm,prod]
        simp only [Bool.and_assoc]
        generalize gate b r = B
        generalize wave h y m = Y
        generalize prod h m = P
        generalize gate (!e) c = E
        grind

theorem copyAt (f : Field) (e c : Bool) (m : Bits) :
    copy e f (m++[c]) = (gate e c && f (false::m)) := by simp [copy]

theorem edit (a b r d e c : Bool) (h y m : Bits) (f g : Field)
    (hy : y.length=h.length) (hm : m.length=h.length)
    (hf : ∀ t, f (t::m) = front a (r::h) (d::y) (t::m))
    (hg : g (false::m) = (b && prod h m)) :
    modify e f g (m++[c]) =
    front b (h++[e]) (if r ^^ e then y++[a] else d::Z y.length) (m++[c]) := by
  simp only [modify,copyAt,List.getLast?_concat,List.dropLast_concat,Option.getD_some,hg,hf,front,
    prodLast h m e c hm]
  by_cases z : (r ^^ e) = true
  · rw [ite_eq_left z,waveLast _ _ _ _ _ _ hy hm]
    simp only [prod,wave,gate]
    generalize prod h m = P
    generalize prod (h.map Bool.not) m = Q
    generalize wave h y m = W
    grind
  · rw [ite_eq_right z]
    -- Keep the reset column in suffix order.
    cases h with
    | nil =>
      cases y <;> cases m <;> simp_all [wave,prod,gate,Z] <;> grind
    | cons q h =>
      cases m with
      | nil => simp at hm
      | cons t m =>
        rw [hy,show (q::h).length=(h++[e]).length by simp]
        simp only [List.cons_append,wave,waveZero,Bool.and_false,Bool.xor_false,
          List.map_append,List.map_cons,List.map_nil,prod]
        simp only [List.length_cons,Nat.succ.injEq] at hm
        rw [prodLast _ m (!e) c (by simp [hm])]
        simp only [gate]
        grind

-- The ith field only needs masks with the first i bits cleared.
inductive Rest : Nat → Bits → Bits → Full → Prop
| nil (p) : Rest p [] [] []
| cons {p : Nat} {a b : Bool} {h x : Bits} {f : Field} {fs : Full}
    (head : ∀ m : Bits, m.length = (a::h).length →
      f (Z p ++ m) = (b && prod (a::h) m))
    (tail : Rest (p+1) h x fs) : Rest p (a::h) (b::x) (f::fs)

theorem pushRest (e o : Bool) (src : Field) {p : Nat} {h x : Bits} {fs : Full}
    (r : Rest (p+1) h x fs) (a : src (Z (p+1+h.length)) = o) :
    Rest p (h++[e]) (x++[o]) (fs.map (copy e) ++ [copy e src]) := by
  induction h generalizing p x fs with
  | nil =>
    cases r
    apply Rest.cons _ (Rest.nil _)
    intro m hm
    obtain ⟨c,rfl⟩ := List.length_eq_one_iff.mp hm
    rw [copyAt,show false::Z p = Z (p+1+[].length) by simp [Z,List.replicate_succ],a]
    simp [prod,Bool.and_comm]
  | cons b h ih =>
    cases r with
    | cons head tail =>
      simp only [List.cons_append,List.map_cons]
      apply Rest.cons _ (ih tail (by simpa [Nat.add_assoc,Nat.add_comm,Nat.add_left_comm] using a))
      intro m hm
      rcases List.eq_nil_or_concat m with rfl | ⟨l,c,rfl⟩
      · simp at hm
      · rw [List.concat_eq_append] at hm ⊢
        have eq : l.length = (b::h).length := by simpa using hm
        rw [← List.append_assoc,copyAt,show false::(Z p++l) = Z (p+1)++l by simp [Z,List.replicate_succ],
            head l eq,← List.cons_append,prodLast _ _ _ _ eq]
        simp only [Bool.and_left_comm,Bool.and_comm]

theorem p0 (h : Bits) : prod h (Z h.length) = true := by
  induction h with
  | nil => rfl
  | cons a h ih =>
    rw [List.length_cons,show Z (h.length+1)=false::Z h.length by simp [Z,List.replicate_succ]]
    simp [prod,gate,ih]

theorem w0 (h y : Bits) (hy : y.length=h.length) : wave h y (Z h.length) = parity y := by
  induction h generalizing y with
  | nil => cases y <;> simp_all [wave,parity]
  | cons a h ih =>
    cases y with
    | nil => simp at hy
    | cons b y =>
      have l : y.length=h.length := by simpa using hy
      have t := p0 (h.map Bool.not)
      rw [List.length_map] at t
      rw [List.length_cons,show Z (h.length+1)=false::Z h.length by simp [Z,List.replicate_succ]]
      simp [wave,gate,parity,t,ih y l]

def read (D : Nat) (fs : Full) := (fs.headD (fun _ => false)) (Z D)
def child (e : Bool) (s : State) := if e then turn s else reset s

inductive Rel (D : Nat) : Full → State → Bool → Prop
| mk {a r : Bool} {h x y : Bits} {f : Field} {fs : Full}
    (len : (r::h).length = D) (yy : y.length = D)
    (top : ∀ m : Bits, m.length=D → f m = front a (r::h) y m)
    (tail : Rest 1 h x fs) : Rel D (f::fs) (a::x,y) r

theorem reads {D fs s r} (h : Rel D fs s r) : read D fs = out s := by
  cases h with
  | @mk a r h x y f fs len yy top tail =>
    rw [← len] at yy ⊢
    rw [← len] at top
    change f _ = _
    rw [top _ (by simp [Z]),front,w0 _ _ yy,p0]
    simp [out]

theorem advance {D fs s r} (hd : 2 ≤ D) (h : Rel D fs s r) (e : Bool) :
    ∃ r', Rel D (step e fs) (child (r ^^ e) s) r' := by
  have z := reads h
  cases h with
  | @mk a r h x y f fs len yy top tail =>
    cases y with
    | nil => simp at yy; omega
    | cons d y =>
      cases tail with
      | nil => simp at len; omega
      | @cons p q b l bs g gs head rest =>
        have a0 : f (Z D) = (a ^^ (d ^^ parity y)) := by simpa [read,out,parity] using z
        have t := pushRest e (a ^^ (d ^^ parity y)) f (p:=1) rest (by
          rw [show 1+1+l.length=D by simp only [List.length_cons] at len; omega,a0])
        have eq : child (r ^^ e) (a::b::bs,d::y) =
            (b::(bs++[a ^^ (d ^^ parity y)]), if r ^^ e then y++[a] else d::Z y.length) := by
          unfold child; split <;> rfl
        rw [eq,step]
        refine ⟨q,Rel.mk (h:=l++[e]) ?_ ?_ ?_ t⟩
        · simp_all only [List.length_cons,List.length_append,List.length_nil]
        · split <;> simp [Z] <;> simp_all only [List.length_cons] <;> omega
        intro m hm
        rcases List.eq_nil_or_concat m with rfl | ⟨u,c,rfl⟩
        · simp at hm; omega
        · rw [List.concat_eq_append] at hm ⊢
          simp only [List.length_append,List.length_nil,List.length_cons] at hm len yy
          exact edit a b r d e c (q::l) y u f g (by simp; omega) (by simp; omega)
            (fun b => top _ (by simp; omega)) (head u (by simp; omega))

def blank (D : Nat) : Field := prod (Z D)
def initial (D : Nat) := List.replicate D (blank D)

theorem clearPrefix (p n : Nat) (m : Bits) :
    blank (p+n) (Z p ++ m) = prod (Z n) m := by
  induction p with
  | zero => simp [blank,Z]
  | succ p ih =>
    rw [Nat.succ_add]
    simpa [blank,Z,List.replicate_succ,prod,gate] using ih

theorem initRest (p n : Nat) :
    Rest p (Z n) (I n) (List.replicate n (blank (p+n))) := by
  induction n generalizing p with
  | zero => exact Rest.nil p
  | succ n ih =>
    rw [show Z (n+1) = false::Z n by simp [Z,List.replicate_succ],
      show I (n+1) = true::I n by simp [I,List.replicate_succ],List.replicate_succ]
    apply Rest.cons
    · intro m _
      rw [clearPrefix,Bool.true_and]
      simp [Z,List.replicate_succ]
    · rw [show p+(n+1)=p+1+n by omega]; exact ih _

theorem start (D : Nat) (hd : 2 ≤ D) : Rel D (initial D) (I D,Z D) false := by
  cases D with
  | zero => omega
  | succ n =>
    unfold initial
    rw [List.replicate_succ,show I (n+1) = true::I n by simp [I,List.replicate_succ]]
    refine Rel.mk (h:=Z n) (by simp [Z]) (by simp [Z]) ?_ ?_
    · intro m _
      have t := waveZero (false::Z n) m
      simp only [List.length_cons,Z,List.length_replicate] at t
      simp [front,blank,Z,List.replicate_succ] at t ⊢
      rw [t,Bool.xor_false]
    · rw [Nat.add_comm]; exact initRest 1 n

inductive Seen (D : Nat) : Full → Prop
| seed : Seen D (initial D)
| next {g} (e : Bool) : Seen D g → Seen D (step e g)

def Same (D : Nat) : Nat → Full → State → Prop
| 0,_,_ => True
| n+1,g,s => read D g = out s ∧ ∃ r : Bool, ∀ e, Same D n (step e g) (child (r ^^ e) s)

theorem matchTree {D g s r} (hd : 2 ≤ D) (h : Rel D g s r) (n : Nat) : Same D n g s := by
  induction n generalizing g s r with
  | zero => trivial
  | succ n ih =>
    refine ⟨reads h,r,fun e => ?_⟩
    obtain ⟨_,t⟩ := advance hd h e
    exact ih t

theorem forward {D g} (hd : 2 ≤ D) (h : Seen D g) : ∃ s r, Reach D s ∧ Rel D g s r := by
  induction h with
  | seed => exact ⟨_,_,.seed,start D hd⟩
  | next e _ ih =>
    obtain ⟨s,r,b,t⟩ := ih
    obtain ⟨q,m⟩ := advance hd t e
    refine ⟨_,_,?_,m⟩
    unfold child; split
    · exact .right b
    · exact .left b

theorem backward {D s} (hd : 2 ≤ D) (h : Reach D s) : ∃ g r, Seen D g ∧ Rel D g s r := by
  induction h with
  | seed => exact ⟨_,_,.seed,start D hd⟩
  | left _ ih =>
    obtain ⟨g,r,b,t⟩ := ih
    obtain ⟨q,m⟩ := advance hd t r
    exact ⟨_,q,.next r b,by simpa [child] using m⟩
  | right _ ih =>
    obtain ⟨g,r,b,t⟩ := ih
    obtain ⟨q,m⟩ := advance hd t (!r)
    exact ⟨_,q,.next (!r) b,by cases r <;> simpa [child] using m⟩

theorem theorem63 (D : Nat) (hd : 4 ≤ D) :
    (∀ g, Seen D g → ∃ s, Reach D s ∧ ∀ n, Same D n g s) ∧
    (∀ s, Reach D s → ∃ g, Seen D g ∧ ∀ n, Same D n g s) := by
  have b : 2 ≤ D := by omega
  constructor
  · intro g h
    obtain ⟨s,r,t,u⟩ := forward b h
    exact ⟨s,t,matchTree b u⟩
  · intro s h
    obtain ⟨g,r,t,u⟩ := backward b h
    exact ⟨g,t,matchTree b u⟩
#print axioms Fold.Grid.theorem63
