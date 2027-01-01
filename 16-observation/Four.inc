def p (s : Nat) : List Nat → Nat
  | [] => 1
  | b::w => if b = (gate s).1 then p (gate s).2.1 w + p (gate s).2.2 w else 0

theorem coord (w : List Nat) :
    4*p 77 w = p 44 w+p 44 w+p 81 w+p 103 w ∧
    4*p 91 w = p 44 w+p 44 w+p 103 w+p 103 w ∧
    4*p 112 w = p 81 w+p 103 w+p 103 w+p 103 w ∧
    4*p 122 w = p 81 w+p 81 w+p 44 w+p 44 w := by
  cases w with
  | nil => decide
  | cons a w =>
    cases w with
    | nil => simp only [p,gate]; split <;> omega
    | cons b w =>
      simp only [p,gate]
      split <;> try split
      all_goals omega

def left (v : Nat → Nat) := 12*v 77 + v 81 + 3*v 103
def right (v : Nat → Nat) := 6*v 91 + 4*v 112 + 6*v 122
theorem pairNull (x y : List Nat) :
    left (fun i => p i x * p i y) = right (fun i => p i x * p i y) := by
  obtain ⟨a,b,c,d⟩ := coord x
  obtain ⟨e,f,g,h⟩ := coord y
  have q : left (fun i => (4*p i x)*(4*p i y)) =
           right (fun i => (4*p i x)*(4*p i y)) := by
    simp only [left,right]
    rw [a,b,c,d,e,f,g,h]
    simp only [show ∀ n : Nat, 4*n = n+n+n+n by intro n; omega,
      Nat.add_mul, Nat.mul_add]
    omega
  have k (u v : Nat) : 4*u*(4*v) = 16*(u*v) := by
    rw [Nat.mul_mul_mul_comm]
  simp only [left,right,k] at q
  simp only [left,right]
  omega

def z : List Nat := [0,0,0,0,0,0,0,0,0]
theorem tripleGap :
    left (fun i => (p i z)^3) = right (fun i => (p i z)^3) + 100663296 := by decide
end Four
