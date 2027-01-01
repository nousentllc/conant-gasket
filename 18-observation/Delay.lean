import Laws
namespace Fold
def delay (w : Bits) (s : State) : Int :=
  match w with
  | [] => 1
  | b::l => if b then 0 else 2 * ct l s

-- Positions k and k+1 in y hold the two adjacent pulses.
def double (k m : Nat) : State := (Z (k+m+2),Z k ++ true::true::Z m)
def late (k m : Nat) : State := (Z (k+1) ++ true::Z m,Z (k+m+2))
def both (k m : Nat) : State := ((late k m).1,(double k m).2)
def wrap (n : Nat) : State := (true::Z (n+3),Z (n+3) ++ [true])
theorem stepDouble (k m : Nat) :
    out (double (k+1) m) = false ∧
    reset (double (k+1) m) = (Z (k+m+3),Z (k+m+3)) ∧
    turn (double (k+1) m) = double k (m+1) := by
  simp only [double,zc k,List.cons_append,show k+1+m+2=k+m+3 by omega,
    show k+(m+1)+2=k+m+3 by omega,zc (k+m+2),out,parity,pApp,pZ,
    List.headD_cons,reset,turn,List.length_append,zl,List.length_cons,
    List.append_assoc,List.cons_append]
  simp [zs,zc]
  rw [show k + (m + 1 + 1) = k+m+2 by omega,zc,zc]
theorem stepLate (k m : Nat) :
    out (late (k+1) m) = false ∧ reset (late (k+1) m) = late k (m+1) ∧
    turn (late (k+1) m) = late k (m+1) := by
  simp only [late,zc (k+1),List.cons_append,show k+1+m+2=k+m+3 by omega,
    show k+(m+1)+2=k+m+3 by omega,zc (k+m+2),out,parity,pZ,
    List.headD_cons,reset,turn,zl,List.append_assoc,List.cons_append]
  simp [zs,zc]
theorem stepBoth (k m : Nat) :
    out (both (k+1) m) = false ∧ reset (both (k+1) m) = late k (m+1) ∧
    turn (both (k+1) m) = both k (m+1) := by
  simp only [both,late,double,zc (k+1),zc k,List.cons_append,show k+1+m+2=k+m+3 by omega,
    show k+(m+1)+2=k+m+3 by omega,zc (k+m+2),out,parity,pApp,pZ,
    List.headD_cons,reset,turn,List.length_append,zl,List.length_cons,
    List.append_assoc,List.cons_append]
  simp [zs,zc]
  rw [show k + (m + 1 + 1) = k+m+2 by omega,zc,zc]
theorem stepWrap (n : Nat) :
    out (wrap n) = false ∧ reset (wrap n) = S n ∧ turn (wrap n) = double (n+2) 0 := by
  simp only [wrap,S,double,zc (n+2),List.cons_append,out,parity,pApp,pZ,
    List.headD_cons,reset,turn,List.length_append,zl,List.length_cons,
    List.append_assoc,List.cons_append]
  simp [zs,zc]

theorem reachDelays (n k m : Nat) (h : k+m=n+2) :
    Reach (n+4) (double k m) ∧ Reach (n+4) (both k m) ∧ Reach (n+4) (late k m) := by
  induction k generalizing m with
  | zero =>
    have e : m = n+2 := by omega
    subst m
    have a := (reachE n).right
    rw [te] at a
    have b := ((reachSix n).2.2.2.2.1).right
    rw [td] at b
    have c := ((reachA n).left).left
    rw [(rowA n).2.1,(rowR n).2.1] at c
    simpa [both,double,late,H,J,T,Z] using And.intro b (And.intro a c)
  | succ k ih =>
    obtain ⟨a,b,c⟩ := ih (m+1) (by omega)
    refine ⟨?_,?_,?_⟩
    · apply prev (d:=n+3) _ (by simp [double] <;> omega) (by simp [double] <;> omega)
      rwa [(stepDouble k m).2.2]
    · apply prev (d:=n+3) _ (by simp [both,late] <;> omega) (by simp [both,double] <;> omega)
      rwa [(stepBoth k m).2.2]
    · apply prev (d:=n+3) _ (by simp [late] <;> omega) (by simp [late] <;> omega)
      rwa [(stepLate k m).2.2]

theorem reachWrap (n : Nat) : Reach (n+4) (wrap n) := by
  apply prev (d:=n+3) _ (by simp [wrap]) (by simp [wrap])
  rw [(stepWrap n).2.2]
  exact (reachDelays n (n+2) 0 rfl).1

theorem delayLaws (n k m : Nat) (h : k+m=n+2) (w : Bits) :
    (2:Int)^k*(ct w (double k m)-ct w (S n)) = ct w (late k m)-ct w (S n) ∧
    (2:Int)^k*(ct w (both k m)-ct w (late k m)) = delay w (late k m)-ct w (late k m) := by
  induction k generalizing m w with
  | zero =>
    have e : m = n+2 := by omega
    subst m
    have q : double 0 (n+2) = H n := by simp [double,H,Z]
    have t : late 0 (n+2) = T n := by simp [late,T,Z]
    have u : both 0 (n+2) = J n := by simp [both,late,double,J,Z]
    have v : delay w (T n) = ct w (R n) := by
      cases w with
      | nil => rfl
      | cons b l => rw [expose (rowR n)]; simp [delay,Int.two_mul]
    rw [q,t,u,(aliases n w).2.1,(aliases2 n w).1,v]
    simp
  | succ k ih =>
    have e : (Z (k+m+3),Z (k+m+3)) = S n := by unfold S; rw [show k+m+3=n+4 by omega]
    cases w with
    | nil => simp [delay,ct]
    | cons b w =>
      obtain ⟨r,t⟩ := ih (m+1) (by omega) w
      have v : ct w (late (k+1) m) = delay w (late k (m+1)) := by
        cases w with
        | nil => rfl
        | cons a l => rw [expose (stepLate k m)]; simp [delay,Int.two_mul]
      rw [expose (stepDouble k m),expose (stepLate k m),expose (stepBoth k m),
          expose (rowS n), e, delay,v,Int.pow_succ]
      cases b <;> simp <;> grind

theorem singleGap (n : Nat) (w : Bits) :
    let a := (2:Int)^(n+2)
    a * ct w (S n) + ct w (both (n+2) 0) =
      2 * ct w (wrap n) + (a-1)*ct w (double (n+2) 0) := by
  obtain ⟨r,t⟩ := delayLaws n (n+2) 0 rfl w
  have y : (2:Int)^(n+2)*(2*ct w (wrap n)-2*ct w (S n)) =
      delay w (late (n+2) 0) - ct w (S n) := by
    cases w with
    | nil => simp [ct,delay]
    | cons b w =>
      have u := (delayLaws n (n+2) 0 rfl w).1
      rw [expose (stepWrap n),expose (rowS n),delay]
      cases b <;> simp <;> grind
  have h : (2:Int)^(n+2) ≠ 0 := by exact Int.pow_ne_zero (by decide)
  dsimp
  apply Int.eq_of_mul_eq_mul_left h
  grind
end Fold
