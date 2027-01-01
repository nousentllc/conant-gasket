import Laws
namespace Fold

def value (h : Nat) (s : State) : Int := (2:Int)^h + ct (Z h) s - ct (Z (h+1)) s

theorem now (h : Nat) (s : State) (e : out s = true) :
    value (h+1) s = (2:Int)^(h+1) := by simp [value,zc,ct,e]

theorem add (h : Nat) (s : State) (e : out s = false) :
    value (h+1) s = value h (reset s) + value h (turn s) := by
  unfold value
  rw [zc (h+1),zc h,ct,ct,Int.pow_succ]
  simp only [e, beq_self_eq_true, ↓reduceIte]
  omega

theorem start (s : State) : value 0 s = if out s then 2 else 0 := by
  cases h : out s <;> simp [value,Z,ct,h]
theorem positive (h : Nat) (s : State) : 0 ≤ value h s := by
  induction h generalizing s with
  | zero => rw [start];split <;> decide
  | succ h ih =>
    cases e : out s with
    | true => rw [now h s e]; exact Int.le_of_lt (Int.pow_pos (by decide))
    | false => rw [add h s e]; exact Int.add_nonneg (ih _) (ih _)

theorem quiet (h : Nat) (s : State) (v : value (h+1) s = 0) :
    out s = false ∧ value h (reset s) = 0 ∧ value h (turn s) = 0 := by
  cases e : out s with
  | true => rw [now h s e] at v; exact absurd v (Int.pow_ne_zero (by decide))
  | false =>
    rw [add h s e] at v
    have l := positive h (reset s)
    have r := positive h (turn s)
    exact ⟨rfl, by omega, by omega⟩

theorem nextBit (a b : Bool) (x y : Bits) (e : out (a::x,b::y) = false) :
    reset (a::x,b::y) = (x++[false],b::Z y.length) ∧
    turn (a::x,b::y) = (x++[false],y++[a]) ∧
    out (x++[false], b::Z y.length) = out (x++[false], y++[a]) := by
  simp only [out,List.headD_cons,parity] at e
  simp only [reset,turn,e,out,parity,pZ,pApp]
  cases a <;> cases b <;> cases q : parity y <;> simp_all

theorem one (s : State) (e : out s = false) :
    value 1 s = if out (reset s) then 4 else 0 := by
  rw [add 0 s e,start,start]
  have h : out (reset s) = out (turn s) := by
    rcases s with ⟨_|⟨a,x⟩, _|⟨b,y⟩⟩
    all_goals first | rfl | skip
    obtain ⟨l,r,t⟩ := nextBit a b x y e
    rwa [l,r]
  rw [← h]
  split <;> decide

theorem four (h : Nat) (s : State) :
    value (h+2) s = 0 ∨ 4 ≤ value (h+2) s := by
  cases e : out s with
  | true =>
    rw [now (h+1) s e, Int.pow_succ,Int.pow_succ]
    have : 0 < (2:Int)^h := Int.pow_pos (by decide)
    omega
  | false =>
    rw [add (h+1) s e]
    induction h generalizing s with
    | zero =>
      have t : out (reset s) = out (turn s) := by
        rcases s with ⟨_|⟨a,x⟩, _|⟨b,y⟩⟩
        all_goals first | rfl | skip
        obtain ⟨l,r,t⟩ := nextBit a b x y e
        rwa [l,r]
      cases u : out (turn s) with
      | true => rw [now 0 _ (t.trans u),now 0 _ u];decide
      | false =>
        rw [one _ (t.trans u),one _ u]
        split <;> split <;> decide
    | succ h ih =>
      have step (q : State) : value (h+2) q = 0 ∨ 4 ≤ value (h+2) q := by
        cases f : out q with
        | true =>
          rw [now (h+1) q f,Int.pow_succ,Int.pow_succ]
          have : 0 < (2:Int)^h := Int.pow_pos (by decide)
          omega
        | false => rw [add _ _ f]; exact ih q f
      have m := step (reset s)
      have n := step (turn s)
      simp only [show h+2 = h+1+1 from rfl] at m n; omega

theorem zeroHead (h : Nat) (s : State) (v : value h s = 0) : out s = false := by
  cases h with
  | zero => rw [start] at v;split at v <;> simp_all
  | succ h => exact (quiet h s v).1

theorem traceReset (u tail : Bits) (b : Bool) (m : Nat)
    (v : value u.length (u++false::tail,b::Z m) = 0) : b = false ∧ u = Z u.length := by
  induction u generalizing tail with
  | nil =>
    have w := zeroHead _ _ v
    simp [out,parity] at w
    exact ⟨w,rfl⟩
  | cons a u ih =>
    obtain ⟨e,r,_⟩ := quiet u.length (a::(u++false::tail),b::Z m) v
    rw [(nextBit a b _ _ e).1,zl,List.append_assoc,List.cons_append] at r
    obtain ⟨p,q⟩ := ih _ r
    simp [out,parity,p] at e
    exact ⟨p,by rw [List.length_cons,zc,e]; exact congrArg (List.cons false) q⟩

theorem traceTurn (u tail : Bits) (m : Nat) (a : Bool) (h : u.length ≤ m+1)
    (v : value u.length (a::Z m,u++tail) = 0) : u = Z u.length := by
  induction u generalizing a tail with
  | nil => rfl
  | cons b u ih =>
    obtain ⟨e,l,r⟩ := quiet u.length (a::Z m,b::(u++tail)) v
    obtain ⟨p,q,_⟩ := nextBit a b _ _ e
    rw [p,zs,zc] at l
    have t := zeroHead _ _ l
    simp [out,parity] at t
    rw [q,zs,zc,List.append_assoc] at r
    rw [List.length_cons,zc,t]
    exact congrArg (List.cons false) (ih _ _ (by simp at h;omega) r)

theorem zeroOnly (d : Nat) (s : State) (x : s.1.length=d+1) (y : s.2.length=d+1)
    (v : value (d+1) s = 0) : s = (Z (d+1),Z (d+1)) := by
  rcases s with ⟨_|⟨a,u⟩, _|⟨b,t⟩⟩ <;> simp at x y
  obtain ⟨e,l,r⟩ := quiet d (a::u,b::t) v
  rw [(nextBit a b _ _ e).1,← x] at l
  have p := (traceReset u [] b t.length l).2
  rw [x] at p
  rw [p] at v e
  have q := traceTurn (b::t) [] d a (by simp [y]) (by simpa [y])
  rw [List.length_cons,y] at q
  rw [q] at e
  simp [out] at e
  rw [p,q,e,zc d]

theorem small (s : State) : value 1 s ≤ 4 := by
  cases e : out s with
  | true => rw [now 0 s e];decide
  | false => rw [one s e];split <;> decide

theorem duo (c : Bool) (k : Nat) (y : Bits) (s : State)
    (t : out s = out (c::Z (k+1),false::y)) :
    value 1 s + value 1 (c::Z (k+1),false::y) ≤ 4 := by
  cases e : out (c::Z (k+1),false::y) with
  | true => rw [now 0 _ (t.trans e), now 0 _ e];decide
  | false =>
    have v := (nextBit c false (Z (k+1)) y e).1
    rw [one _ e,v,zs,zc (k+1)]
    simpa [out,parity] using small s

theorem afterReset (u : Bits) (k : Nat) (b : Bool) (w : Bits) (h : 2 ≤ u.length) :
    value u.length (u++Z k,b::(Z (u.length-1) ++ w)) ≤ (2:Int)^u.length := by
  induction u generalizing k b w with
  | nil => simp at h
  | cons a u ih =>
    cases u with
    | nil => simp at h
    | cons c u =>
      let s : State := (a::c::(u++Z k), b::(Z (u.length+1) ++ w))
      change value (u.length+1+1) s ≤ (2:Int)^(u.length+1+1)
      cases e : out s with
      | true => rw [now _ _ e];exact Int.le_refl _
      | false =>
        rw [add _ _ e]
        unfold s at e ⊢
        obtain ⟨l,r,t⟩ := nextBit _ _ _ _ e
        rw [l,r,List.cons_append,List.append_assoc,zs,List.length_append,zl,zc u.length,
            List.cons_append,List.cons_append,List.append_assoc]
        cases u with
        | nil =>
          simp only [List.length_nil,Z,List.replicate_zero,List.nil_append] at t ⊢
          apply duo c k (w++[a])
          simpa [zs,zc,Z,Nat.add_comm 1] using t
        | cons d u =>
          have p := ih (k+1) b (Z (1+w.length)) (by simp)
          have q := ih (k+1) false (w++[a]) (by simp)
          simp only [List.length_cons,Nat.add_sub_cancel,List.cons_append,za] at p q ⊢
          rw [← Nat.add_assoc] at p
          rw [Int.pow_succ _ (u.length+1+1)]
          omega

theorem cap (u : Bits) (k : Nat) (y : Bits) (h : 2 ≤ u.length) (g : u.length ≤ y.length) :
    value u.length (u++Z k,y) ≤ (2:Int)^u.length+4 := by
  induction u generalizing y k with
  | nil => simp at h
  | cons a u ih =>
    cases y with
    | nil => simp at g
    | cons b y =>
      simp only [List.length_cons] at g h ⊢
      cases e : out (a::(u++Z k),b::y) with
      | true => rw [List.cons_append,now _ _ e];omega
      | false =>
        rw [List.cons_append,add _ _ e]
        by_cases m : u.length = 1
        · rw [m]
          have p := small (reset (a::(u++Z k),b::y))
          have q := small (turn (a::(u++Z k),b::y))
          omega
        obtain ⟨l,r,_⟩ := nextBit _ _ _ _ e
        rw [l,r,List.append_assoc,zs,Int.pow_succ]
        have p := afterReset u (k+1) b (Z (y.length-(u.length-1))) (by omega)
        rw [za,show u.length-1+(y.length-(u.length-1)) = y.length by omega] at p
        have q := ih (k+1) (y++[a]) (by omega) (by simp;omega)
        omega

theorem scoreBounds (d : Nat) (s : State) (x : s.1.length=d+2) (y : s.2.length=d+2)
    (ne : s ≠ (Z (d+2),Z (d+2))) :
    4 ≤ value (d+2) s ∧ value (d+2) s ≤ (2:Int)^(d+2)+4 := by
  have p := cap s.1 0 s.2 (by omega) (by omega)
  simp only [x,show Z 0 = [] from rfl,List.append_nil] at p
  exact ⟨(four d s).resolve_left (fun v => ne (zeroOnly (d+1) s x y v)),p⟩

theorem scoreSilent (n h : Nat) : value h (S n) = 0 := by
  induction h with
  | zero => rw [start,(rowS n).1];rfl
  | succ h ih => rw [add _ _ (rowS n).1,(rowS n).2.1,(rowS n).2.2,ih];rfl
end Fold
