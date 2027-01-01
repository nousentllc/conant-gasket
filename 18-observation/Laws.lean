import Reach
import Motif
namespace Fold
def ct : Bits → State → Int
| [], _ => 1
| b::w,s => if out s == b then ct w (reset s) + ct w (turn s) else 0
def EqLaw (s t : State) := ∀ w, ct w s = ct w t

theorem singlePulse (n j m : Nat) (h : j ≤ n) (x : Bits) :
    EqLaw (Z n ++ x, Z j ++ true :: Z m) (Z n ++ x, true :: Z (j+m)) := by
  induction j generalizing n m x with
  | zero => simp [Z,EqLaw]
  | succ j ih =>
    cases n with
    | zero => omega
    | succ n =>
      intro w
      cases w with
      | nil => rfl
      | cons a w =>
        have e := ih n (m+1) (by omega) (x++[true]) w
        rw [←zs m] at e
        rw [Nat.succ_add j m]
        simp only [ct,zc n,zc j,List.cons_append,out,reset,turn,List.headD_cons,parity,pApp,
          pZ,Bool.xor_false,Bool.false_xor,List.length_append,List.length_cons,zl,List.append_assoc] at *
        rw [e, zs]
        rw [Nat.add_succ j m]
        simp [zc,Int.add_comm]

-- Exposing a single initial pulse in the x or y register gives the same law.
def U (n : Nat) : State := (true::Z (n+3),Z (n+4))
def V (n : Nat) : State := (Z (n+4),true::Z (n+3))
def W (n : Nat) : State := (Z (n+4),Z (n+3)++[true])
theorem uv (n : Nat) : EqLaw (U n) (V n) := by
  intro w
  cases w with
  | nil => rfl
  | cons a w =>
    have e := singlePulse (n+3) (n+3) 0 (by omega) [true] w
    simp only [Nat.add_zero,show Z 0 = [] from rfl] at e
    simp only [U,V,ct,zc (n+3),out,List.headD_cons,reset,turn,parity,pZ,zl,
      Bool.xor_false,Bool.false_xor, zs, e,Int.add_comm]
theorem wv (n : Nat) : EqLaw (W n) (V n) := by
  have u := singlePulse (n+4) (n+3) 0 (by omega) []
  simpa [V,W,Z] using u
def aux (n : Nat) : State := (Z (n+4),Z (n+2)++[true,false])
theorem rowA (n : Nat) : out (A n) = false ∧ reset (A n) = R n ∧ turn (A n) = R n := by
  simp [A,R,out,turn,reset,parity,zc,show Z n ++ [false] = false :: Z n from (zs n).trans (zc n)]

theorem rowS (n : Nat) : out (S n) = false ∧ reset (S n) = S n ∧ turn (S n) = S n := by
  simp [S,out,turn,reset,parity,zc,show Z n ++ [false] = false :: Z n from (zs n).trans (zc n)]

theorem rowB (n : Nat) : out (B n) = false ∧ reset (B n) = S n ∧ turn (B n) = Dp n := by
  simp [B,S,Dp,out,turn,reset,parity,zc,show Z n ++ [false] = false :: Z n from (zs n).trans (zc n)]

theorem rowDp (n : Nat) : out (Dp n) = false ∧ reset (Dp n) = S n ∧ turn (Dp n) = H n := by
  simp [Dp,S,H,out,turn,reset,parity,zc,show Z n ++ [false] = false :: Z n from (zs n).trans (zc n)]

theorem rowE (n : Nat) : out (E n) = false ∧ reset (E n) = T n ∧ turn (E n) = J n := by
  simp [E,T,J,out,turn,reset,parity,zc,show Z n ++ [false] = false :: Z n from (zs n).trans (zc n)]

theorem rowC (n : Nat) : out (C n) = false ∧ reset (C n) = G n ∧ turn (C n) = C1 n := by
  simp [C,G,C1,out,turn,reset,parity,zc,show Z n ++ [false] = false :: Z n from (zs n).trans (zc n)]

theorem rowH (n : Nat) : out (H n) = false ∧ reset (H n) = V n ∧ turn (H n) = V n := by
  simp [H,V,out,turn,reset,parity,zc,show Z n ++ [false] = false :: Z n from (zs n).trans (zc n)]

theorem rowG (n : Nat) : out (G n) = false ∧ reset (G n) = V n ∧ turn (G n) = W n := by
  simp [G,V,W,out,turn,reset,parity,zc,show Z n ++ [false] = false :: Z n from (zs n).trans (zc n)]

theorem rowC1 (n : Nat) : out (C1 n) = false ∧ reset (C1 n) = S n ∧ turn (C1 n) = C2 n := by
  simp [C1,S,C2,out,turn,reset,parity,zc,show Z n ++ [false] = false :: Z n from (zs n).trans (zc n)]

theorem rowC2 (n : Nat) : out (C2 n) = false ∧ reset (C2 n) = V n ∧ turn (C2 n) = aux n := by
  simp [C2,V,aux,out,turn,reset,parity,zc,show Z n ++ [false] = false :: Z n from (zs n).trans (zc n)]

theorem rowR (n : Nat) : out (R n) = false ∧ reset (R n) = T n ∧ turn (R n) = T n := by
  simp [R,T,out,turn,reset,parity,zc,show Z n ++ [false] = false :: Z n from (zs n).trans (zc n)]

theorem rowT (n : Nat) : out (T n) = false ∧ reset (T n) = U n ∧ turn (T n) = U n := by
  simp [T,U,out,turn,reset,parity,zc,show Z n ++ [false] = false :: Z n from (zs n).trans (zc n)]

theorem rowJ (n : Nat) : out (J n) = false ∧ reset (J n) = G n ∧ turn (J n) = G n := by
  simp [J,G,out,turn,reset,parity,zc,show Z n ++ [false] = false :: Z n from (zs n).trans (zc n)]

theorem av (n : Nat) : EqLaw (aux n) (V n) := by
  have u := singlePulse (n+4) (n+2) 1 (by omega) []
  simpa [aux,V,Z] using u

theorem expose {i j k : State} (h : out i = false ∧ reset i = j ∧ turn i = k)
    (b : Bool) (w : Bits) : ct (b::w) i = if b then 0 else ct w j + ct w k := by
  cases b <;> simp [ct,h]

theorem aliases (n : Nat) (w : Bits) :
    ct w (G n) = ct w (T n) ∧ ct w (H n) = ct w (T n) ∧ ct w (C2 n) = ct w (T n) := by
  cases w with
  | nil => exact ⟨rfl,rfl,rfl⟩
  | cons b w =>
    rw [expose (rowG n),expose (rowT n),expose (rowH n),expose (rowC2 n),uv n w,wv n w,av n w]
    exact ⟨rfl,rfl,rfl⟩

theorem aliases2 (n : Nat) (w : Bits) :
    ct w (J n) = ct w (R n) ∧ ct w (C1 n) = ct w (Dp n) ∧
    2*ct w (Dp n) = ct w (R n)+ct w (S n) := by
  cases w with
  | nil => simp [ct]
  | cons b w =>
    obtain ⟨h1,h2,h3⟩ := aliases n w
    rw [expose (rowJ n),expose (rowR n),expose (rowC1 n),expose (rowDp n),expose (rowS n),h1,h2,h3]
    cases b <;> simp <;> omega

def column (n : Nat) (w : Bits) : Motif.Law :=
  ⟨ct w (A n),ct w (S n),ct w (B n),ct w (C n),ct w (Dp n),ct w (E n)⟩
theorem allColumns (n : Nat) (w : Bits) : Motif.plane (column n w) := by
  cases w with
  | nil => simp [column, Motif.plane,ct]
  | cons b w =>
    obtain ⟨e1,e2,e3⟩ := aliases2 n w
    obtain ⟨h1,h2,_⟩ := aliases n w
    simp only [Motif.plane,column]
    rw [expose (rowA n),expose (rowS n),expose (rowB n),expose (rowC n),expose (rowDp n),
      expose (rowE n),h1,h2,e1,e2]
    cases b <;> simp <;> omega

theorem allPairs (n : Nat) (u v : Bits) :
    Motif.mix (Motif.prod (column n u) (column n v)) = 0 :=
  Motif.indistinguishable _ _ (allColumns n u) (allColumns n v)

theorem stepColumn (n : Nat) (w : Bits) :
    column n (false::w) =
     ⟨2*ct w (R n), 2*ct w (S n), ct w (S n)+ct w (Dp n),
      ct w (T n)+ct w (Dp n),ct w (S n)+ct w (T n),ct w (T n)+ct w (R n)⟩ := by
  obtain ⟨h1,h2,_⟩ := aliases n w
  obtain ⟨e1,e2,_⟩ := aliases2 n w
  unfold column
  rw [expose (rowA n),expose (rowS n),expose (rowB n),expose (rowC n),expose (rowDp n),
      expose (rowE n),h1,h2,e1,e2]
  simp [Int.two_mul]

def e3 : Bits := [false,false,true]
def e4 : Bits := [false,false,false,true]
theorem oU (n : Nat) : out (U n) = true := by simp [out,U,pZ]
theorem basic (n : Nat) :
    ct [true] (S n) = 0 ∧ ct [true] (T n) = 0 ∧ ct [true] (R n) = 0 ∧
    ct [true] (U n) = 2 ∧ ct [true] (Dp n) = 0 := by
  rw [expose (rowS n),expose (rowT n),expose (rowR n),expose (rowDp n)]
  simp [ct,oU]
theorem two (n : Nat) :
    ct [false,true] (S n) = 0 ∧ ct [false,true] (T n) = 4 ∧ ct [false,true] (R n) = 0 ∧
    ct [false,true] (Dp n) = 0 := by
  obtain ⟨a,b,c,d,_⟩ := basic n
  rw [expose (rowS n),expose (rowT n),expose (rowR n),expose (rowDp n),(aliases n [true]).2.1]
  simp [a,b,d]

theorem events (n : Nat) :
    column n e3 = ⟨0,0,0,4,4,4⟩ ∧ column n e4 = ⟨16,0,4,4,0,8⟩ := by
  obtain ⟨a,b,c,d⟩ := two n
  have z : ct [false,true] (U n) = 0 := by simp [ct,oU]
  unfold e3 e4
  rw [stepColumn,stepColumn,expose (rowR n) false [false,true],
    expose (rowS n) false [false,true],expose (rowT n) false [false,true],
    expose (rowDp n) false [false,true],(aliases n [false,true]).2.1]
  simp [a,b,c,d,z]

theorem triple (n : Nat) :
    let x := column n e4
    Motif.mix (Motif.prod (Motif.prod x x) x) = 1536 := by
  rw [(events n).2]
  decide

def oppositeBoth (s : State) : Int :=
  if out s then 0 else ct [false,true] (reset s) * ct [false,true] (turn s)

theorem routedShort (n : Nat) :
    let r := oppositeBoth
    Motif.mix ⟨r (A n),r (S n),r (B n),r (C n),r (Dp n),r (E n)⟩ = 0 := by
  obtain ⟨a,b,c,d⟩ := two n
  obtain ⟨e1,e2,_⟩ := aliases2 n [false,true]
  obtain ⟨h1,h2,_⟩ := aliases n [false,true]
  simp only [oppositeBoth,Motif.mix,(rowA n).1,(rowA n).2.1,(rowA n).2.2,
    (rowS n).1,(rowS n).2.1,(rowS n).2.2,(rowB n).1,(rowB n).2.1,(rowB n).2.2,
    (rowC n).1,(rowC n).2.1,(rowC n).2.2,(rowDp n).1,(rowDp n).2.1,(rowDp n).2.2,
    (rowE n).1,(rowE n).2.1,(rowE n).2.2,h1,h2,e1,e2,a,b,c,d]
  decide

theorem three (n : Nat) :
    ct e3 (S n) = 0 ∧ ct e3 (T n) = 0 ∧ ct e3 (R n) = 8 ∧ ct e3 (Dp n) = 4 := by
  obtain ⟨a,b,_,_⟩ := two n
  have z : ct [false,true] (U n) = 0 := by simp [ct,oU]
  unfold e3
  rw [expose (rowS n),expose (rowT n),expose (rowR n),expose (rowDp n),(aliases n [false,true]).2.1]
  simp [a,b,z]

def routedScore (s : State) : Int :=
  if out s then 0 else ct e3 (reset s) * ct e3 (turn s)
theorem routed (n : Nat) :
    let r := routedScore
    (⟨r (A n),r (S n),r (B n),r (C n),r (Dp n),r (E n)⟩ : Motif.Law) = ⟨64,0,0,0,0,0⟩ := by
  obtain ⟨a,b,c,d⟩ := three n
  obtain ⟨e1,e2,_⟩ := aliases2 n e3
  obtain ⟨h1,h2,_⟩ := aliases n e3
  simp only [routedScore,(rowA n).1,(rowA n).2.1,(rowA n).2.2,
    (rowS n).1,(rowS n).2.1,(rowS n).2.2,(rowB n).1,(rowB n).2.1,(rowB n).2.2,
    (rowC n).1,(rowC n).2.1,(rowC n).2.2,(rowDp n).1,(rowDp n).2.1,(rowDp n).2.2,
    (rowE n).1,(rowE n).2.1,(rowE n).2.2,h1,h2,e1,e2,a,b,c,d]
  rfl

def Silent (s : State) : Prop := ∀ w, true ∈ w → ct w s = 0

theorem silentExactly (n : Nat) :
    Silent (S n) ∧ ¬Silent (A n) ∧ ¬Silent (B n) ∧
    ¬Silent (C n) ∧ ¬Silent (Dp n) ∧ ¬Silent (E n) := by
  constructor
  · intro w hw
    induction w with
    | nil => contradiction
    | cons a l ih =>
      rw [expose (rowS n)]
      cases a with
      | true => rfl
      | false => simp [ih (by simpa using hw)]
  · have h := events n
    simp only [column,Motif.Law.mk.injEq] at h
    refine ⟨fun a => ?_, fun b => ?_, fun c => ?_, fun d => ?_,fun e => ?_⟩
    · have := a e4 (by decide)
      omega
    · have := b e4 (by decide)
      omega
    · have := c e4 (by decide)
      omega
    · have := d e3 (by decide)
      omega
    · have := e e3 (by decide)
      omega
end Fold
