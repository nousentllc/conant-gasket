import Std

/-! Dual coefficient recurrence of the reduced Conant observation model.
    Indices are basis INPUT indices. The two words are in traversal order.
    All arithmetic is in F₂. No hypothesis on the 2-adic theorem is used. -/
namespace Grid
abbrev Seq := Nat → Bool
abbrev Mat := Nat → Seq
abbrev Word := List Bool
def J (e : Bool) (v : Seq) : Seq
  | 0 => e && v 0
  | 1 => v 0 ^^ ((!e) && v 1)
  | 2 => v 1 ^^ v 2
  | i+3 => v (i+2)
def U (e : Bool) (v : Seq) : Seq
  | 0 => v 0 ^^ (e && v 1)
  | _+1 => false
def H (v : Seq) := v 1 ^^ v 2 ^^ v 3
-- K = U + L J, with L sending basis 0 to 1 + 2 + 3.
def K (e : Bool) (v : Seq) : Seq
  | 0 => U e v 0 ^^ (e && H v)
  | 1 => H v
  | _+2 => false
def step (e f : Bool) (v : Mat) : Mat := fun i j =>
  J e (fun k => J f (v k) j) i ^^ K e (fun k => U f (v k) j) i
def start : Mat := fun i j => (i == 0) && (j == 0)
def obs : Word → Word → Mat
  | e::x, f::y => step e f (obs x y)
  | _, _ => start

def A (b : Bool) (v : Seq) : Seq
  | 0 => v 0 ^^ (b && v 1)
  | i+1 => v (i+1)
def X (b : Bool) (v : Mat) : Mat := fun i j => A b (fun k => v k j) i
def Y (b : Bool) (v : Mat) : Mat := fun i => A b (v i)
theorem Ax (b : Bool) (a c : Seq) (i : Nat) :
    A b (fun t => a t ^^ c t) i = (A b a i ^^ A b c i) := by
  cases i with
  | succ => rfl
  | zero =>
    simp only [A, Bool.and_xor_distrib_left, Bool.xor_assoc]
    rw [Bool.xor_left_comm (c 0)]
theorem JA (b : Bool) (v : Seq) : J b (A b v) = A b (J false v) := by
  funext i
  match i with
  | 0 | 1 | 2 | _+3 => cases b <;> simp [A,J]
theorem UA (b : Bool) (v : Seq) : U b (A b v) = A b (U false v) := by
  funext i
  cases i <;> cases b <;> simp [A,U]
theorem KA (b : Bool) (v : Seq) : K b (A b v) = A b (K false v) := by
  funext i
  match i with
  | 0 | 1 | _+2 => cases b <;> simp [A,K,U,H]
theorem Jadd (b : Bool) (a c : Seq) (j : Nat) :
    J b (fun t => a t ^^ c t) j = (J b a j ^^ J b c j) := by
  match j with
  | 0 | 1 | 2 | _+3 =>
    simp only [J, Bool.and_xor_distrib_left, Bool.xor_assoc]
    all_goals rw [Bool.xor_left_comm (c _)]
theorem Uadd (b : Bool) (a c : Seq) (j : Nat) :
    U b (fun t => a t ^^ c t) j = (U b a j ^^ U b c j) := by
  cases j <;> simp only [U, Bool.and_xor_distrib_left, Bool.xor_assoc, Bool.xor_false]
  rw [Bool.xor_left_comm (c _)]
theorem moveX (b f : Bool) (v : Mat) : step b f (X b v) = X b (step false f v) := by
  funext i j
  have h : (fun k => J f (X b v k) j) = A b (fun k => J f (v k) j) := by
    funext k
    cases k with
    | succ => rfl
    | zero => unfold X; cases b <;> simp [A,Jadd]
  have g : (fun k => U f (X b v k) j) = A b (fun k => U f (v k) j) := by
    funext k
    cases k with
    | succ => rfl
    | zero => unfold X; cases b <;> simp [A,Uadd]
  unfold step
  rw [h,g,JA,KA]
  exact (Ax b _ _ i).symm
theorem moveY (b : Bool) (v : Mat) : step false b (Y b v) = Y b (step false false v) := by
  funext i j
  simp only [step,Y,JA,UA]
  cases j with
  | succ => rfl
  | zero =>
    cases b
    · simp [A,step]
    · match i with
      | 0 | 1 | 2 | _+3 =>
        simp only [step,A,J,K,H,U,Bool.true_and,Bool.false_and,Bool.false_xor,Bool.xor_false,Bool.not_false,Bool.xor_assoc,Bool.xor_left_comm,Bool.xor_comm]
abbrev C (n : Nat) (b : Bool) := List.replicate n b
def B (n : Nat) := obs (C n false) (C n false)
theorem Bnext (n : Nat) : B (n+1) = step false false (B n) := by
  simp [B,C,List.replicate_succ,obs]
theorem corners (n : Nat) (e f : Bool) :
    obs (C n e) (C n f) = X e (Y f (B n)) := by
  induction n with
  | zero =>
    funext i j
    cases i <;> cases j <;> simp [X,Y,B,C,obs,start,A]
  | succ n ih =>
    rw [Bnext, ← moveY, ← moveX, ← ih]
    simp [C,List.replicate_succ,obs]
theorem axes (n : Nat) :
    B n 0 0 = true ∧ (∀ i, B n (i+1) 0 = false) ∧ (∀ j, B n 0 (j+1) = false) := by
  induction n with
  | zero => simp [B,C,obs,start]
  | succ n ih =>
    rw [Bnext]
    refine ⟨?_,?_,?_⟩
    · simpa [step,J,K,U] using ih.1
    · intro i
      match i with
      | 0 | 1 | _+2 => simp [step,J,K,U,H,ih.2.1]
    · intro j
      simp [step,J,K,U]
theorem alt (n : Nat) : B (n+1) 1 1 = !(B n 1 1) := by
  rw [Bnext]
  simp [step,J,K,U,H,(axes n).1,(axes n).2.1,(axes n).2.2]
theorem triple (n : Nat) : H (fun i => B (n+1) i 1) = true := by
  simp only [H]
  rw [alt,Bnext]
  simp [step,J,K,(axes n).2.1]

-- Difference of the two x-constant observations, for arbitrary y of the
-- form g followed by m copies of f. The first bit is allowed to differ.
def diff (n : Nat) (y : Word) (i j : Nat) :=
  obs (C n false) y i j ^^ obs (C n true) y i j
theorem xdiff (v : Mat) (i j : Nat) :
    (X false v i j ^^ X true v i j) = if i = 0 then v 1 j else false := by
  cases i <;> simp [X,A]
theorem constDiff (n : Nat) (f : Bool) (i j : Nat) :
    diff n (C n f) i j = if i = 0 then Y f (B n) 1 j else false := by
  rw [diff,corners,corners,xdiff]
theorem flipDiff (m : Nat) (g f : Bool) (i j : Nat) :
    diff (m+1) (g :: C m f) i j =
      if i = 0 then step false g (Y f (B m)) 1 j else false := by
  have hx (e : Bool) : obs (C (m+1) e) (g :: C m f) =
      X e (step false g (Y f (B m))) := by
    rw [← moveX, ← corners]
    simp [C,List.replicate_succ,obs]
  rw [diff,hx,hx,xdiff]
theorem evenRows (n : Nat) (ha : B n 1 1 = false) (i j : Nat) :
    diff n (C n false) i j = diff n (C n true) i j := by
  rw [constDiff,constDiff]
  cases j <;> simp [Y,A,ha]
theorem oddRows (n : Nat) (ha : B (n+1) 1 1 = false) (f : Bool) (i j : Nat) :
    diff (n+2) (false :: C (n+1) f) i j =
    diff (n+2) (true :: C (n+1) f) i j := by
  rw [flipDiff,flipDiff]
  have ht := triple n
  simp only [H,ha,Bool.false_xor] at ht
  have ax := axes (n+1)
  match j with
  | 0 | 1 | 2 | _+3 =>
    cases f <;> simp [step,J,K,Y,A,U,H,ha,ax.1,ax.2.1,ax.2.2,ht]

def edge : Word → Seq
  | [] => fun i => i == 0
  | b::w => J b (edge w)

theorem high (x y : Word) (i j : Nat) (h : x.length < i ∨ y.length < j) :
    obs x y i j = false := by
  induction x generalizing i j y with
  | nil =>
    simp only [List.length_nil] at h
    simp [obs,start]
    omega
  | cons e x ih =>
    cases y with
    | nil =>
      simp only [List.length_nil] at h
      simp [obs,start]
      omega
    | cons f y =>
      simp only [List.length_cons] at h
      rw [obs]
      rcases h with hx|hy
      · have z (k) (hk : x.length < k) : obs x y k = fun _ => false :=
          funext (fun l => ih y k l (Or.inl hk))
        match i with
        | 0 | 1 => omega
        | 2 =>
          simp [step,J,K,z 1 (by omega),z 2 (by omega)]
        | m+3 =>
          match j with
          | 0 | 1 | 2 | _+3 => simp [step,J,K,z (m+2) (by omega)]
      · have z (k) : J f (obs x y k) j = false := by
          match j with
          | 0 | 1 => omega
          | 2 => simp [J,ih y k 1 (Or.inr (by omega)),ih y k 2 (Or.inr (by omega))]
          | m+3 => simp [J,ih y k (m+2) (Or.inr (by omega))]
        obtain _|j := j
        · omega
        match i with
        | 0 | 1 | 2 | _+3 => simp [step,K,U,H,J.eq_1,J.eq_2,J.eq_3,J.eq_4,z]

theorem edgeX (x y : Word) (len : x.length = y.length) (i : Nat) :
    obs x y i y.length = edge x i := by
  induction x generalizing y i with
  | nil =>
    cases y <;> simp_all [obs,start,edge]
  | cons e x ih =>
    cases y with
    | nil => simp at len
    | cons f y =>
      have l := Nat.succ.inj len
      have z (k) : J f (obs x y k) (y.length+1) = edge x k := by
        have h : obs x y k (y.length+1) = false := high x y _ _ (by omega)
        rw [← ih y l k]
        generalize y.length = m at *
        match m with
        | 0 | 1 | _+2 => simp [J,h]
      rw [obs,edge,List.length_cons]
      have zz : (fun k => J f (obs x y k) (y.length+1)) = edge x := funext z
      simp only [step,zz]
      match i with
      | 0 | 1 | _+2 => simp [K,U,H]

theorem edgeY (x y : Word) (len : x.length = y.length) (j : Nat) :
    obs x y x.length j = edge y j := by
  induction x generalizing y j with
  | nil =>
    cases y <;> simp_all [obs,start,edge]
  | cons e x ih =>
    cases y with
    | nil => simp at len
    | cons f y =>
      have l := Nat.succ.inj len
      have z (k) (hk : x.length < k) : obs x y k = fun _ => false :=
        funext (fun t => high x y k t (Or.inl hk))
      have z1 := z (x.length+1) (by omega)
      have z2 := z (x.length+2) (by omega)
      have z3 := z (x.length+3) (by omega)
      have p : obs x y x.length = edge y := funext (ih y l)
      rw [obs,edge,List.length_cons]
      have empty : J f (fun _ => false) j = false := by
        match j with
        | 0 | 1 | 2 | _+3 => simp [J]
      have empty' : U f (fun _ => false) j = false := by cases j <;> simp [U]
      generalize x.length = m at *
      match m with
      | 0 | 1 | _+2 => simp [step,J.eq_1,J.eq_2,J.eq_3,J.eq_4,K,H,z1,z2,z3,p,empty,empty']

theorem edgeOne (w : Word) : edge w 0 = true ↔ w = C w.length true := by
  induction w with
  | nil => simp [edge,C]
  | cons e w ih =>
    simp [edge,J,C,List.replicate_succ,ih,C]
theorem edgeZero (w : Word) :
    (edge w 0 ^^ edge w 1) = true ↔ w = C w.length false := by
  induction w with
  | nil => simp [edge,C]
  | cons e w ih =>
    cases e <;> simp [edge,J,C,List.replicate_succ,ih,C]
theorem edgeConst (w : Word) (t : edge w 1 = true) :
    ∃ b, w = C w.length b := by
  cases h : edge w 0 with
  | false => exact ⟨false, (edgeZero w).mp (by simp [h,t])⟩
  | true => exact ⟨true, (edgeOne w).mp h⟩
theorem edgeFlip (w : Word) (n : Nat) (h : w.length = n+2)
    (t : (edge w 1 ^^ (edge w 2 ^^ edge w 3)) = true) :
    ∃ b, w = (!b) :: C (n+1) b := by
  cases w with
  | nil => simp at h
  | cons e w =>
    have l : w.length = n+1 := Nat.succ.inj h
    simp [edge,J] at t
    cases e with
    | false =>
      have a := (edgeOne w).mp (by simpa using t)
      exact ⟨true,by rw [l] at a; rw [a]; rfl⟩
    | true =>
      have a := (edgeZero w).mp (by simpa using t)
      exact ⟨false,by rw [l] at a; rw [a]; rfl⟩

-- A support is a finite sum of distinct input basis vectors over F₂.
abbrev Cell := Nat × Nat
def output (x y : Word) : List Cell → Bool
  | [] => false
  | (i,j)::s => obs x y i j ^^ output x y s
def inside (n : Nat) (s : List Cell) :=
  ∀ p ∈ s, p.1 ≤ n ∧ p.2 ≤ n
def lost (n : Nat) (E F : Word → Prop) :=
  ∃ s : List Cell, s.Nodup ∧ s ≠ [] ∧ s.length ≤ 3 ∧ inside n s ∧
    ∀ x y, E x → F y → output x y s = false
def redundant (n : Nat) (E F : Word → Prop) :=
  E (C n false) ∧ E (C n true) ∧
  ∃ v w, F v ∧ F w ∧ v ≠ w ∧ ∀ i j, diff n v i j = diff n w i j

theorem mustX {n : Nat} (hn : 2 ≤ n) (E F : Word → Prop)
    (ex : ∀ x, E x → x.length = n) (fy : ∀ y, F y → y.length = n)
    (h : ¬ lost n E F) (b : Bool) : E (C n b) := by
  apply Classical.byContradiction
  intro no
  apply h
  cases b
  · refine ⟨[(0,n),(1,n)],by simp,by simp,by simp,by simp [inside];omega,?_⟩
    intro x y ax ay
    have a := ex x ax
    have b := fy y ay
    have z : (edge x 0 ^^ edge x 1) ≠ true := by
      intro t
      have eq := (edgeZero x).mp t
      rw [a] at eq
      exact no (eq ▸ ax)
    have r (i) : obs x y i n = edge x i := b ▸ edgeX x y (a.trans b.symm) i
    simpa [output,r] using z
  · refine ⟨[(0,n)],by simp,by simp,by simp,by simp [inside],?_⟩
    intro x y ax ay
    have a := ex x ax
    have b := fy y ay
    have z : edge x 0 ≠ true := by
      intro t
      have eq := (edgeOne x).mp t
      rw [a] at eq
      exact no (eq ▸ ax)
    have r (i) : obs x y i n = edge x i := b ▸ edgeX x y (a.trans b.symm) i
    simpa [output,r] using z

theorem mustY {n : Nat} (hn : 2 ≤ n) (E F : Word → Prop)
    (ex : ∀ x, E x → x.length = n) (fy : ∀ y, F y → y.length = n)
    (h : ¬ lost n E F) (b : Bool) : F (C n b) := by
  apply Classical.byContradiction
  intro no
  apply h
  cases b
  · refine ⟨[(n,0),(n,1)],by simp,by simp,by simp,by simp [inside];omega,?_⟩
    intro x y ax ay
    have a := ex x ax
    have b := fy y ay
    have z : (edge y 0 ^^ edge y 1) ≠ true := by
      intro t
      have eq := (edgeZero y).mp t
      rw [b] at eq
      exact no (eq ▸ ay)
    have r (i) : obs x y n i = edge y i := a ▸ edgeY x y (a.trans b.symm) i
    simpa [output,r] using z
  · refine ⟨[(n,0)],by simp,by simp,by simp,by simp [inside],?_⟩
    intro x y ax ay
    have a := ex x ax
    have b := fy y ay
    have z : edge y 0 ≠ true := by
      intro t
      have eq := (edgeOne y).mp t
      rw [b] at eq
      exact no (eq ▸ ay)
    have r (i) : obs x y n i = edge y i := a ▸ edgeY x y (a.trans b.symm) i
    simpa [output,r] using z

theorem mustFlip (n : Nat) (hn : 3 ≤ n+2) (E F : Word → Prop)
    (ex : ∀ x, E x → x.length = n+2) (fy : ∀ y, F y → y.length = n+2)
    (h : ¬ lost (n+2) E F) : ∃ b, F ((!b) :: C (n+1) b) := by
  apply Classical.byContradiction
  intro no
  apply h
  refine ⟨[(n+2,1),(n+2,2),(n+2,3)],by simp,by simp,by simp,by simp [inside];omega,?_⟩
  intro x y ax ay
  have a := ex x ax
  have b := fy y ay
  have z : (edge y 1 ^^ (edge y 2 ^^ edge y 3)) ≠ true := by
    intro t
    obtain ⟨c,eq⟩ := edgeFlip y n b t
    exact no ⟨c,eq ▸ ay⟩
  have r (i) : obs x y (n+2) i = edge y i := a ▸ edgeY x y (a.trans b.symm) i
  simpa [output,r] using z

theorem obstruction (n : Nat) (hn : 2 ≤ n) (E F : Word → Prop)
    (ex : ∀ x, E x → x.length = n) (fy : ∀ y, F y → y.length = n) :
    lost n E F ∨ redundant n E F := by
  by_cases h : lost n E F
  · exact Or.inl h
  have hx := mustX hn E F ex fy h
  have hy := mustY hn E F ex fy h
  refine Or.inr ⟨hx false,hx true,?_⟩
  obtain ⟨k,rfl⟩ : ∃ k, n = k+2 := ⟨n-2,by omega⟩
  cases a : B (k+1) 1 1 with
  | true =>
    have p : B (k+2) 1 1 = false := by rw [alt,a];rfl
    exact ⟨_,_,hy false,hy true,by simp [C,List.replicate_succ],evenRows _ p⟩
  | false =>
    have hk : 3 ≤ k+2 := by
      cases k with
      | zero => exact absurd a (by decide)
      | succ => omega
    obtain ⟨b,hb⟩ := mustFlip k hk E F ex fy h
    have z := hy b
    rw [show C (k+2) b = b :: C (k+1) b from List.replicate_succ] at z
    refine ⟨false :: C (k+1) b,true :: C (k+1) b,?_,?_,by simp,oddRows k a b⟩
    · cases b <;> assumption
    · cases b <;> assumption

def separates (n : Nat) (E F : Word → Prop) :=
  ∀ s, inside n s → s.Nodup → (∀ x y, E x → F y → output x y s = false) → s = []
def realizes (n : Nat) (E F : Word → Prop) :=
  ∀ g : Word → Word → Bool, ∃ s, inside n s ∧ s.Nodup ∧
    ∀ x y, E x → F y → output x y s = g x y

theorem diffSum (n : Nat) (v w : Word) (h : ∀ i j, diff n v i j = diff n w i j)
    (s : List Cell) :
    (output (C n false) v s ^^ output (C n true) v s) =
    (output (C n false) w s ^^ output (C n true) w s) := by
  induction s with
  | nil => rfl
  | cons p s ih =>
    obtain ⟨i,j⟩ := p
    have swap (a b c d : Bool) : (a ^^ b ^^ (c ^^ d)) = (a ^^ c ^^ (b ^^ d)) := by
      simp only [Bool.xor_assoc,Bool.xor_left_comm]
    simp only [output]
    rw [swap,ih,swap (obs (C n false) w i j)]
    exact congrArg (fun t => t ^^ (output (C n false) w s ^^ output (C n true) w s)) (h i j)

theorem noBijection (n : Nat) (hn : 2 ≤ n) (E F : Word → Prop)
    (ex : ∀ x, E x → x.length = n) (fy : ∀ y, F y → y.length = n) :
    ¬ (separates n E F ∧ realizes n E F) := by
  rintro ⟨inj,sur⟩
  rcases obstruction n hn E F ex fy with ⟨s,nd,ne,_,box,z⟩ | ⟨a,b,v,w,c,d,ne,rel⟩
  · exact ne (inj s box nd z)
  · obtain ⟨s,_,_,out⟩ := sur (fun x y => (x == C n false) && (y == v))
    have h := diffSum n v w rel s
    rw [out _ _ a c,out _ _ b c,out _ _ a d,out _ _ b d] at h
    have nc : C n true ≠ C n false := by
      cases n with
      | zero => omega
      | succ => simp [C,List.replicate_succ]
    rw [show (C n true == C n false) = false by exact beq_eq_false_iff_ne.mpr nc,
        show (w == v) = false by exact beq_eq_false_iff_ne.mpr (Ne.symm ne)] at h
    simp at h
end Grid
