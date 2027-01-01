import Init
namespace Fold
abbrev Bits := List Bool
abbrev State := Bits × Bits
abbrev Z (n : Nat) : Bits := List.replicate n false
abbrev I (n : Nat) : Bits := List.replicate n true
def parity : Bits → Bool
| [] => false
| a :: r => a ^^ parity r
def out (s : State) := s.1.headD false ^^ parity s.2
def turn : State → State
| (a::x,b::y) => (x ++ [a ^^ (b ^^ parity y)], y ++ [a])
| s => s
def reset : State → State
| (a::x,b::y) => (x ++ [a ^^ (b ^^ parity y)], b :: Z y.length)
| s => s
inductive Reach (d : Nat) : State → Prop
| seed : Reach d (I d, Z d)
| left {s} : Reach d s → Reach d (reset s)
| right {s} : Reach d s → Reach d (turn s)

@[simp] theorem pZ (n : Nat) : parity (Z n) = false := by
  induction n with
  | zero => rfl
  | succ n ih => simp [Z,List.replicate_succ,parity] at *; exact ih

@[simp] theorem pApp (x y : Bits) : parity (x++y) = (parity x ^^ parity y) := by
  induction x <;> simp_all [parity]

def words : Nat → List Bits
| 0 => [[]]
| n+1 => (words n).flatMap fun x => [false::x,true::x]
theorem covers (x : Bits) : x ∈ words x.length := by
  induction x with
  | nil => simp [words]
  | cons a l ih =>
    simp only [List.length_cons,words,List.mem_flatMap]
    exact ⟨l,ih,by cases a <;> simp⟩

-- A finite, injective forward map takes a forward-closed set onto itself.
theorem backward {α : Type} (f : α → α) (ok R : α → Prop)
    (keep : ∀ a, ok a → ok (f a))
    (inj : ∀ a b, ok a → ok b → f a = f b → a = b)
    (pres : ∀ a, R a → R (f a)) (all : List α) (cover : ∀ a, ok a → a ∈ all)
    (s : α) (hs : ok s) (hr : R (f s)) : R s := by
  classical
  by_cases h : R s
  · exact h
  have many : ∀ k : Nat, ∃ l : List α, l.Nodup ∧ l.length = k ∧ ∀ a ∈ l, ok a ∧ R a := by
    intro k
    induction k with
    | zero => exact ⟨[],by simp⟩
    | succ k ih =>
      obtain ⟨l,nd,le,hL⟩ := ih
      refine ⟨f s :: l.map f, ?_, by simp [le], ?_⟩
      · apply List.nodup_cons.mpr
        constructor
        · intro hi
          obtain ⟨a,ha,e⟩ := List.mem_map.mp hi
          exact h ((inj a s (hL a ha).1 hs e) ▸ (hL a ha).2)
        · exact List.pairwise_map.mpr (nd.imp_of_mem (fun {a b} ha hb ne e => ne (inj a b (hL a ha).1 (hL b hb).1 e)))
      · intro a ha
        rcases List.mem_cons.mp ha with rfl|hm
        · exact ⟨keep _ hs,hr⟩
        obtain ⟨b,hb,rfl⟩ := List.mem_map.mp hm
        exact ⟨keep _ (hL b hb).1,pres _ (hL b hb).2⟩
  obtain ⟨l,nd,le,hL⟩ := many (all.length+1)
  have := nd.length_le_of_subset (l₂:=all) (fun {a} ha => cover a (hL a ha).1)
  omega

theorem prior {d : Nat} (x y : Bits) (hx : x.length = d+1) (hy : y.length = d+1)
    (h : Reach (d+1) (turn (x,y))) : Reach (d+1) (x,y) := by
  let ok := fun s : State => s.1.length = d+1 ∧ s.2.length = d+1
  let all := (words (d+1)).flatMap fun a => (words (d+1)).map fun b => (a,b)
  apply backward turn ok (Reach (d+1)) _ _ (fun _ => Reach.right) all _ _ ⟨hx,hy⟩ h
  · rintro ⟨_|⟨a,u⟩,_|⟨b,v⟩⟩ <;> simp [ok,turn] <;> grind
  · rintro ⟨_|⟨a,u⟩,_|⟨b,v⟩⟩ ⟨_|⟨c,w⟩,_|⟨e,z⟩⟩ h1 h2 eq <;> simp [ok] at h1 h2
    simp only [turn,Prod.mk.injEq] at eq
    obtain ⟨rfl,hb⟩ := List.append_inj eq.1 (h1.1.trans h2.1.symm)
    obtain ⟨rfl,ha⟩ := List.append_inj eq.2 (h1.2.trans h2.2.symm)
    simp only [List.cons.injEq] at ha hb
    have ac := ha.1
    subst c
    cases a <;> cases b <;> cases e <;> simp_all
  · rintro ⟨a,b⟩ ⟨ha,hb⟩
    have A := covers a
    have B := covers b
    change a.length = d+1 at ha
    change b.length = d+1 at hb
    rw [ha] at A
    rw [hb] at B
    exact List.mem_flatMap.mpr ⟨a,A,List.mem_map.mpr ⟨b,B,rfl⟩⟩

theorem concat (a : Bool) (m n : Nat) :
    List.replicate (m+n) a = List.replicate m a ++ List.replicate n a := by
  induction m with
  | zero => simp
  | succ m ih => rw [Nat.succ_add,List.replicate_succ,ih,List.replicate_succ];rfl

theorem rotate {d : Nat} (a b : Bits) (h : Reach (d+1) (a++b,Z (d+1))) :
    Reach (d+1) (b++a,Z (d+1)) := by
  induction a generalizing b with
  | nil => simpa using h
  | cons t a ih =>
    have u := h.left
    simp only [Z,List.replicate_succ,List.cons_append,reset,List.length_replicate,
      show parity (List.replicate d false) = false from pZ d,Bool.xor_false,List.append_assoc] at u
    have v := ih (b++[t]) u
    simpa using v

theorem shorten {d : Nat} (n m : Nat)
    (h : Reach (d+2) (I (n+1) ++ Z m, Z (d+2))) :
    Reach (d+2) (true :: Z (m+n), Z (d+2)) := by
  induction n generalizing m with
  | zero => simpa [I] using h
  | succ n ih =>
    rw [show I (n+1+1) = I n ++ [true,true] from concat true n 2, List.append_assoc] at h
    have v := (rotate (I n) ([true,true]++Z m) h).right.left
    have u : Reach (d+2) (Z m ++ I n ++ [true,false], Z (d+2)) := by
      simp only [turn,reset,Z,List.replicate_succ,List.cons_append,List.length_append,
        List.length_replicate,List.length_cons,List.length_nil,pApp,parity,
        show parity (List.replicate d false) = false from pZ d] at v ⊢
      simpa using v
    rw [List.append_assoc] at u
    have w := rotate (Z m) (I n ++ [true,false]) u
    have t : Reach (d+2) (I (n+1) ++ Z (m+1), Z (d+2)) := by
      rw [show I (n+1) = I n ++ [true] from List.replicate_succ',
        show Z (m+1) = false :: Z m from List.replicate_succ]
      simpa using w
    rw [show m+n.succ = m+1+n by omega]
    exact ih (m+1) t

theorem unit (d : Nat) : Reach (d+2) (true :: Z (d+1), Z (d+2)) := by
  have h := shorten (d:=d) (d+1) 0 (by simp; exact Reach.seed)
  simpa using h

-- Move one pulse through n leading zero slots.
theorem pulse {d : Nat} (n m : Nat) (x : Bits) (h :
    Reach d (Z n ++ x, Z n ++ true :: Z m)) :
    Reach d (x ++ I n, true :: Z (m+n)) := by
  induction n generalizing x m with
  | zero => simpa [I,Z] using h
  | succ n ih =>
    have u := h.right
    have v : Reach d (Z n ++ (x++[true]), Z n ++ true :: Z (m+1)) := by
      rw [show Z (m+1) = Z m ++ [false] from List.replicate_succ']
      simp only [show Z (n+1) = false :: Z n from List.replicate_succ, turn, List.cons_append,
        pApp,parity,pZ,List.append_assoc] at u
      simpa using u
    rw [show I (n+1) = true :: I n from List.replicate_succ,
        show m+n.succ = m+1+n by omega]
    simpa using ih (m+1) (x++[true]) v

theorem returnPulse {d : Nat} (n m : Nat) (x : Bits)
    (hx : n+x.length = d+1) (hy : n+m=d)
    (h : Reach (d+1) (x ++ I n, true :: Z (m+n))) :
    Reach (d+1) (Z n ++ x, Z n ++ true :: Z m) := by
  induction n generalizing x m with
  | zero => simpa [I,Z] using h
  | succ n ih =>
    apply prior _ _ (by simp [Z] <;> omega) (by simp [Z] <;> omega)
    have u := ih (m+1) (x++[true]) (by simp;omega) (by omega) (by
      rw [show m+1+n = m+n.succ by omega]
      simpa [I,List.replicate_succ] using h)
    rw [show Z (m+1) = Z m ++ [false] from List.replicate_succ'] at u
    simp only [show Z (n+1) = false :: Z n from List.replicate_succ, turn, List.cons_append,
      pApp,parity,pZ,List.append_assoc]
    simpa using u

theorem cross (d : Nat) : Reach (d+2) (I (d+2), true :: Z (d+1)) := by
  have t := (unit d).right
  have u : Reach (d+2) (Z (d+1) ++ [true],Z (d+1) ++ true :: Z 0) := by
    simp only [show Z (d+2) = false :: Z (d+1) from List.replicate_succ,turn,pZ] at t
    simpa using t
  have w := pulse (d+1) 0 [true] u
  simpa [I,List.replicate_succ] using w

theorem crossFlip {d : Nat} (n : Nat) (x : Bits) (h :
    Reach (d+1) (I n ++ x, true :: Z d)) :
    Reach (d+1) (x ++ Z n, true :: Z d) := by
  induction n generalizing x with
  | zero => simpa [I,Z] using h
  | succ n ih =>
    have t := h.left
    simp only [show I (n+1) = true :: I n from List.replicate_succ,
      List.cons_append,reset,pZ,List.append_assoc,Z,List.length_replicate] at t
    rw [show Z (n+1) = false :: Z n from List.replicate_succ]
    simpa using ih (x++[false]) (by simpa [Z] using t)

theorem charged (d : Nat) : Reach (d+2) (Z (d+2), true :: Z (d+1)) := by
  simpa using crossFlip (d:=d+1) (d+2) [] (by simpa using cross d)

theorem fill {d : Nat} (n : Nat) (x : Bits) (h :
    Reach (d+1) (Z n ++ x, true :: Z d)) :
    Reach (d+1) (x ++ I n, true :: Z d) := by
  induction n generalizing x with
  | zero => simpa [I,Z] using h
  | succ n ih =>
    have t := h.left
    simp only [show Z (n+1) = false :: Z n from List.replicate_succ,
      List.cons_append,reset,pZ,List.append_assoc,Z,List.length_replicate] at t
    rw [show I (n+1) = true :: I n from List.replicate_succ]
    simpa using ih (x++[true]) (by simpa [Z] using t)

-- d = n+4 throughout the motif.
def A (n : Nat) : State := (false::false::false::true::Z n,Z (n+4))
def B (n : Nat) : State := (Z (n+4),false::false::true::true::Z n)
def C (n : Nat) : State := (false::true::Z (n+2),true::false::true::Z (n+1))
def E (n : Nat) : State := (false::false::true::Z (n+1),false::true::true::Z (n+1))
def S (n : Nat) : State := (Z (n+4),Z (n+4))
def Dp (n : Nat) : State := (Z (n+4),false::true::true::Z (n+1))
def T (n : Nat) : State := (false::true::Z (n+2),Z (n+4))
def R (n : Nat) : State := (false::false::true::Z (n+1),Z (n+4))

theorem reachA (n : Nat) : Reach (n+4) (A n) := by
  have h := rotate (d:=n+3) (true::Z n) [false,false,false] (by
    have u := unit (n+2)
    rw [show Z (n+3) = Z n ++ [false,false,false] from concat false n 3] at u
    exact u)
  exact h

theorem zs (n : Nat) : Z n ++ [false] = Z (n+1) := List.replicate_succ'.symm
theorem zc (n : Nat) : Z (n+1) = false :: Z n := List.replicate_succ
theorem zl (n : Nat) : (Z n).length = n := List.length_replicate
theorem il (n : Nat) : (I n).length = n := List.length_replicate
theorem za (n m : Nat) : Z n ++ Z m = Z (n+m) := (concat false n m).symm
def H (n : Nat) : State := (Z (n+4),true::true::Z (n+2))
def G (n : Nat) : State := (true :: Z (n+3),true :: Z (n+3))
def J (n : Nat) : State := (false::true::Z (n+2),true::true::Z (n+2))

@[simp] theorem tb (n : Nat) : turn (B n) = Dp n := by
  simp [turn,B,Dp,zc,parity,show Z n ++ [false] = false :: Z n from (zs n).trans (zc n)]
@[simp] theorem td (n : Nat) : turn (Dp n) = H n := by
  simp [turn,H,Dp,zc,parity,show Z n ++ [false] = false :: Z n from (zs n).trans (zc n)]
@[simp] theorem th (n : Nat) : turn (H n) = (Z (n+4),true::Z (n+3)) := by
  simp [turn,H,zc,parity,show Z n ++ [false] = false :: Z n from (zs n).trans (zc n)]
@[simp] theorem te (n : Nat) : turn (E n) = J n := by
  simp [turn,E,J,zc,parity,show Z n ++ [false] = false :: Z n from (zs n).trans (zc n)]
@[simp] theorem tj (n : Nat) : turn (J n) = G n := by
  simp [turn,J,G,zc,parity,show Z n ++ [false] = false :: Z n from (zs n).trans (zc n)]
theorem prev {d : Nat} (s : State) (hx : s.1.length = d+1) (hy : s.2.length = d+1)
    (h : Reach (d+1) (turn s)) : Reach (d+1) s := prior s.1 s.2 hx hy h

theorem reachB (n : Nat) : Reach (n+4) (B n) := by
  apply prev (d:=n+3) _ (by simp [B]) (by simp [B])
  rw [tb]
  apply prev (d:=n+3) _ (by simp [Dp]) (by simp [Dp] <;> omega)
  rw [td]
  apply prev (d:=n+3) _ (by simp [H]) (by simp [H] <;> omega)
  rw [th]
  exact charged (n+2)

theorem reachE (n : Nat) : Reach (n+4) (E n) := by
  apply prev (d:=n+3) _ (by simp [E] <;> omega) (by simp [E] <;> omega)
  rw [te]
  apply prev (d:=n+3) _ (by simp [J] <;> omega) (by simp [J] <;> omega)
  rw [tj]
  exact crossFlip (d:=n+3) (n+3) [true] (by
    rw [show I (n+3) ++ [true] = I (n+4) from List.replicate_succ'.symm]
    exact cross (n+2))

def C1 (n : Nat) : State := (true::Z (n+3),false::true::Z (n+2))
def C2 (n : Nat) : State := (Z (n+4),true::(Z (n+2) ++ [true]))
def C3 (n : Nat) : State := (Z (n+4),Z (n+2) ++ [true,false])
@[simp] theorem tc (n : Nat) : turn (C n) = C1 n := by
  simp [turn,C,C1,zc,parity,show Z n ++ [false] = false :: Z n from (zs n).trans (zc n)]
@[simp] theorem tc1 (n : Nat) : turn (C1 n) = C2 n := by
  simp [turn,C1,C2,zc,parity,show Z n ++ [false] = false :: Z n from (zs n).trans (zc n)]
@[simp] theorem tc2 (n : Nat) : turn (C2 n) = C3 n := by
  simp [turn,C2,C3,zc,parity,show Z n ++ [false] = false :: Z n from (zs n).trans (zc n)]

theorem reachC (n : Nat) : Reach (n+4) (C n) := by
  apply prev (d:=n+3) _ (by simp [C] <;> omega) (by simp [C] <;> omega)
  rw [tc]
  apply prev (d:=n+3) _ (by simp [C1] <;> omega) (by simp [C1] <;> omega)
  rw [tc1]
  apply prev (d:=n+3) _ (by simp [C2]) (by simp [C2] <;> omega)
  rw [tc2]
  have u := fill (d:=n+3) (n+2) (Z 2) (by rw [za];exact charged (n+2))
  have v := returnPulse (d:=n+3) (n+2) 1 (Z 2) (by simp) rfl (by
    rw [show 1+(n+2) = n+3 by omega]
    exact u)
  rw [za] at v
  exact v

theorem reachSix (n : Nat) :
  Reach (n+4) (A n) ∧ Reach (n+4) (S n) ∧ Reach (n+4) (B n) ∧
  Reach (n+4) (C n) ∧ Reach (n+4) (Dp n) ∧ Reach (n+4) (E n) := by
  have d := (reachB n).right
  rw [tb] at d
  refine ⟨reachA n,?_,reachB n,reachC n,d,reachE n⟩
  have t := d.left
  have h : reset (Dp n) = S n := by
    simp [reset,Dp,S,zc,parity,show Z n ++ [false] = false :: Z n from (zs n).trans (zc n)]
  rwa [h] at t
end Fold
