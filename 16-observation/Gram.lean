import Init
namespace Gram
-- Post-prefix rows (x,y,z,y). Each transition matrix is scaled by 16.
abbrev R := Int × Int × Int
def A (a : Int) : R := (a,a,a+1)
def B (a : Int) : R := (a,a-1,a+1)
def C (a : Int) : R := (a,a,a)
def scale (d : Int) (v : R) : R := (d*v.1,d*v.2.1,d*v.2.2)
def u0 : R → R | (x,y,z) => (16*y,16*y,-2*x+17*y+z)
def u1 : R → R | (_,_,z) => C (16*z)
def u2 : R → R | (x,y,z) => (16*y,8*x+12*y-4*z,-8*x+20*y+4*z)
def u3 : R → R | (x,y,z) => C (64*x-32*y-16*z)

theorem orbitA (a : Int) :
    u0 (A a) = A (16*a) ∧ u1 (A a) = C (16*(a+1)) ∧
    u2 (A a) = scale 4 (B (4*a)) ∧ u3 (A a) = C (16*(a-1)) := by
  simp [u0,u1,u2,u3,A,B,C,scale]; omega

theorem orbitB (a : Int) :
    u0 (B a) = C (16*(a-1)) ∧ u1 (B a) = C (16*(a+1)) ∧
    u2 (B a) = C (16*(a-1)) ∧ u3 (B a) = C (16*(a+1)) := by
  simp [u0,u1,u2,u3,B,C]; omega

theorem orbitC (a : Int) :
    u0 (C a) = C (16*a) ∧ u1 (C a) = C (16*a) ∧
    u2 (C a) = C (16*a) ∧ u3 (C a) = C (16*a) := by
  simp [u0,u1,u2,u3,C]; omega

theorem conserved (v : R) :
    (u0 v).1 + (u1 v).1 + (u2 v).1 + (u3 v).1 = 64*v.1 := by
  rcases v with ⟨x,y,z⟩
  simp [u0,u1,u2,u3,C]; omega
end Gram
