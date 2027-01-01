import RiseCertData
/-! The finite part of Uriel's R22, as a checker for explicit multipliers. The recursions are written with `List.rec`, which the kernel runs fast. -/
namespace UnitStep
set_option maxHeartbeats 8000000
set_option maxRecDepth 20000

def addm (a : List ℕ) : List ℕ → List ℕ :=
  List.rec (motive := fun _ => List ℕ → List ℕ) (fun b => b)
    (fun x as ih b => List.casesOn (motive := fun _ => List ℕ) b (x::as) (fun y bs => (x+y)%64 :: ih bs)) a
/-- `a + r * b` modulo 64 -/
def axpy (r : ℕ) (b : List ℕ) : List ℕ → List ℕ :=
  List.rec (motive := fun _ => List ℕ → List ℕ) (fun a => a)
    (fun y _ ih a => List.casesOn (motive := fun _ => List ℕ) a ((r*y)%64 :: ih []) (fun x as => (x+r*y)%64 :: ih as)) b
/-- row vector times matrix, modulo 64, skipping zeros -/
def rm (k : ℕ) (r : List ℕ) : List (List ℕ) → List ℕ :=
  List.rec (motive := fun _ => List (List ℕ) → List ℕ) (fun _ => [])
    (fun x _ ih A => List.casesOn (motive := fun _ => List ℕ) A [] (fun row as =>
      Nat.casesOn (motive := fun _ => List ℕ) x (ih as) (fun _ => axpy (k*x) row (ih as)))) r
def dotN (r : List ℕ) : List ℕ → ℕ :=
  List.rec (motive := fun _ => List ℕ → ℕ) (fun _ => 0)
    (fun x _ ih v => List.casesOn (motive := fun _ => ℕ) v 0 (fun y ys => x*y + ih ys)) r
def kills (u : List ℕ) : List ℕ → Bool :=
  List.rec (motive := fun _ => List ℕ → Bool) (fun _ => true)
    (fun x _ ih w => List.casesOn (motive := fun _ => Bool) w false (fun y ys => ((x*y)%64).beq 0 && ih ys)) u
def digs (n : ℕ) : ℕ → List ℕ :=
  Nat.rec (motive := fun _ => ℕ → List ℕ) (fun _ => []) (fun _ ih N => N%8 :: ih (N/8)) n

def at2 {α : Type} (l : List (List (List α))) (i j : ℕ) : List α := (l.getD i []).getD j []
def tt (d : ℕ) : List (List ℕ) := [t0,t1,t2,t3].getD d []
def tz (d : ℕ) : List (List ℕ) := posZ.map fun i => (tt d).getD i []
def hh (t u : ℕ) : List (List ℕ) := at2 hT t u
def hz (t u : ℕ) : List (List ℕ) := posZ.map fun i => (hh t u).getD i []
def gg (d t : ℕ) : List (List ℕ) := at2 gT d t
def ff (d t u : ℕ) : List (List ℕ) := (at2 fT d t).getD u []
def ws : List ℕ := posJ.map fun c => 2^pw c
def lab (y : ℕ) : List ℕ := labels.getD y []
def rr (N : ℕ) := digs 11 N
def ss (N : ℕ) := digs 11 (N/8589934592)
def ee (N : ℕ) := digs 11 (N/73786976294838206464)
def conK (a y : List ℕ) (N : ℕ) : ℕ := dotN (rr N) y + dotN (ss N) a

def entryTest (u t d : ℕ) (g : List ℕ) (N : ℕ) : Bool :=
  kills (addm (addm (rm 1 g (hh t u)) (rm 8 (rr N) (ff d t u))) (addm (rm 16 (ss N) (hz t u)) (rm 32 (ee N) (tz u)))) ws
def eL (u t : ℕ) : List (List ℕ) :=
  at2 [[e00,e01,e02,e03],[e10,e11,e12,e13],[e20,e21,e22,e23],[e30,e31,e32,e33]] u t
def same (x y : ℕ × ℕ × ℕ) : Bool := x.1.beq y.1 && (x.2.1.beq y.2.1 && x.2.2.beq y.2.2)
def rule (a d y : ℕ) : Option (List (List ℕ × ℕ)) := (rules.find? fun p => same p.1 (a,d,y)).map (·.2)
def entryFalse (u t a d y N : ℕ) : Bool := entryTest u t d [] N && ((conK (lab a) (lab y) N)%2).beq 1
def entryGoal (u t a d y : ℕ) (rows : List (List ℕ × ℕ)) (cell : List ℕ) : Bool :=
  cell.length.beq rows.length && (rows.zip cell).all fun p =>
    entryTest u t d p.1.1 p.2 && ((32*conK (lab a) (lab y) p.2)%64).beq ((2*p.1.2)%64)
def entryCell (u t a d y : ℕ) (cell : List ℕ) : Bool :=
  entryFalse u t a d y (cell.getD 0 0) || (rule a d y).elim false fun rows => entryGoal u t a d y rows cell
def entryOK (u t : ℕ) : Bool := (List.range 8).all fun a => (List.range 4).all fun d => (List.range 9).all fun y =>
  entryCell u t (a+1) d y ((eL u t).getD ((a*4+d)*9+y) [])

def stepTest (d0 d : ℕ) (L : List (List ℕ)) (g : List ℕ) (N : ℕ) (l : List ℕ) : Bool :=
  kills (addm (addm (rm 1 g (tt d0)) (rm 8 (rr N) (gg d d0)))
    (addm (rm 16 (ss N) (tz d0)) (addm (rm 32 (ee N) unitZ) (rm 2 l L)))) ws
def stepK (a b y N : ℕ) : ℕ := 32*(conK (lab b) (lab y) N + dotN (ee N) (lab a))
def stepFalse (a d0 b d y : ℕ) (R : List (List ℕ × ℕ)) (p : ℕ × List ℕ) : Bool :=
  stepTest d0 d (R.map (·.1)) [] p.1 p.2 && !(((stepK a b y p.1)%64).beq ((2*dotN p.2 (R.map (·.2)))%64))
def stepGoal (a d0 b d y : ℕ) (R rows : List (List ℕ × ℕ)) (cell : List (ℕ × List ℕ)) : Bool :=
  cell.length.beq rows.length && (rows.zip cell).all fun p =>
    stepTest d0 d (R.map (·.1)) p.1.1 p.2.1 p.2.2 &&
      ((stepK a b y p.2.1)%64).beq ((2*p.1.2 + 2*dotN p.2.2 (R.map (·.2)))%64)
def stepCell (a d0 b d y : ℕ) (R : List (List ℕ × ℕ)) (cell : List (ℕ × List ℕ)) : Bool :=
  stepFalse a d0 b d y R (cell.getD 0 (0,[])) || (rule b d y).elim false fun rows => stepGoal a d0 b d y R rows cell
def stepOne (p : ((ℕ × ℕ × ℕ) × List (List ℕ × ℕ)) × List (List (ℕ × List ℕ))) : Bool :=
  (List.range 4).all fun d => (List.range 9).all fun y =>
    stepCell p.1.1.1 p.1.1.2.1 p.1.1.2.2 d y p.1.2 (p.2.getD (d*9+y) [])
def stepOK : Bool := (rules.zip stepL).all stepOne && rules.length.beq stepL.length

def allBits (n : ℕ) : (List ℕ → Bool) → Bool :=
  Nat.rec (motive := fun _ => (List ℕ → Bool) → Bool) (fun p => p [])
    (fun _ ih p => ih (fun l => p (0::l)) && ih (fun l => p (1::l))) n
def sepOf (u d : ℕ) : List ℕ := at2 sep u d
def sepRows (u d : ℕ) : Bool := (sepOf u d).all fun N => kills (addm (rm 8 (rr N) (gg d u)) (rm 16 (ss N) (tz u))) ws
def sepBits (u d : ℕ) : Bool := (List.range 9).all fun y => allBits 11 fun a =>
  ((sepOf u d).any fun N => ((conK a (lab y) N)%2).beq 1) || labels.contains a
def tablesOK : Bool := (List.range 4).all fun d => (List.range 4).all fun t =>
  decide (hh d t = (tt d).map fun r => rm 1 r (tt t)) && decide (gg d t = (tz d).map fun r => rm 1 r (tt t)) &&
  (List.range 4).all fun u => decide (ff d t u = (gg d t).map fun r => rm 1 r (tt u))
end UnitStep
