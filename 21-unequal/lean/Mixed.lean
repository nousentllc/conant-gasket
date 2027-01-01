import Init
namespace Mixed

-- The binary triple (P,H,L), also used for (U,V,W) when the base is zero.
structure Triple where
  p : Bool
  h : Bool
  l : Bool
  deriving DecidableEq

-- e and a are e mod 2 and choose(e,2) mod 2.
def step (c g e a : Bool) (x : Triple) : Triple :=
  let z := (e && x.h) ^^ (a && x.p) ^^ (c && x.l)
  ⟨x.p ^^ (g && (x.h ^^ (e && x.p))), x.h ^^ (g && z), (e && x.p) ^^ (g && z)⟩

def zero : Triple := ⟨false,false,false⟩
def reset (c : Bool) := step c false false false
def one (c : Bool) := step c true true false

theorem three (x : Triple) :
    reset false (one false (one false x)) = zero := by
  obtain ⟨p,h,l⟩ := x
  cases p <;> cases h <;> cases l <;> rfl

theorem positiveOrder (x : Triple) :
    step false true false false (one false (one false x)) = zero := by
  obtain ⟨p,h,l⟩ := x
  cases p <;> cases h <;> cases l <;> rfl

theorem five (x : Triple) :
    reset true (one true (reset true (one true (reset true x)))) = zero := by
  obtain ⟨p,h,l⟩ := x
  cases p <;> cases h <;> cases l <;> rfl

def undo (e a : Bool) (y : Triple) : Triple :=
  let s := y.h ^^ y.l
  let u := y.p ^^ s
  let v := s ^^ (e && u)
  ⟨u,v,v ^^ y.h ^^ (e && v) ^^ (a && u)⟩

theorem recover (e a : Bool) (x : Triple) :
    undo e a (step true true e a x) = x := by
  obtain ⟨p,h,l⟩ := x
  cases e <;> cases a <;> cases p <;> cases h <;> cases l <;> rfl

def run (w : List (Bool × Bool)) (x : Triple) :=
  w.foldl (fun y d => step true true d.1 d.2 y) x

theorem persistent (w : List (Bool × Bool)) (x : Triple) (hx : x ≠ zero) :
    run w x ≠ zero := by
  induction w generalizing x with
  | nil => exact hx
  | cons d w ih =>
    apply ih (step true true d.1 d.2 x)
    intro h
    apply hx
    rw [← recover d.1 d.2 x, h]
    obtain ⟨e,a⟩ := d
    cases e <;> cases a <;> rfl

def dark (x : Triple) : Prop := x.p = false ∧ x.h = false

theorem visible (w : List (Bool × Bool)) (x : Triple) (hx : x ≠ zero) (e a : Bool) :
    ¬ (dark (run w x) ∧ dark (step true true e a (run w x))) := by
  have nz := persistent w x hx
  generalize run w x = y at *
  obtain ⟨p,h,l⟩ := y
  rintro ⟨⟨rfl,rfl⟩,_,hl⟩
  cases l
  · exact nz rfl
  · cases e <;> cases a <;> contradiction

theorem conserved (c e a : Bool) (x : Triple) :
    (step c false e a x).p = x.p ∧ (step c false e a x).h = x.h := by
  obtain ⟨p,h,l⟩ := x
  cases p <;> cases h <;> exact ⟨rfl,rfl⟩

-- f,b encode f mod 2 and choose(f,2) mod 2.
def full (c g e a f b : Bool) (x : Triple × Triple) : Triple × Triple :=
  let y := step c g e a x.2
  let t := x.1.h ^^ (e && x.1.p)
  let z := (e && x.1.h) ^^ (a && x.1.p) ^^ (c && x.1.l)
  (step c f e a x.1,
    ⟨y.p ^^ (f && x.1.p) ^^ (b && t), y.h ^^ (f && x.1.h) ^^ (b && z),
      y.l ^^ (f && e && x.1.p) ^^ (b && z)⟩)

def witness (c g : Bool) :=
  let start := (Triple.mk true true false, zero)
  let first := full c g true false (!c) false start
  let second := full c g (!c) false true false first
  full c g false false false false second

theorem entry (c g : Bool) (regime : g = true → c = true) :
    witness c g = (zero, ⟨c && !g,true,false⟩) := by
  cases c <;> cases g <;> first | rfl | exact absurd (regime rfl) (by decide)

theorem tailStep (c g e a f b : Bool) (x : Triple) :
    full c g e a f b (zero,x) = (zero,step c g e a x) := by
  simp [full,step,zero]
end Mixed
