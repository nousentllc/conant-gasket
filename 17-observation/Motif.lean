import Init
namespace Motif

-- P is the emission-zero prefix operator in a common integer scale.
-- t,r,d,s are the event values at T, R, D, S after the initial zero.
-- R=(T,T), D=(T,S), S=(S,S), so 2*d = r+s for every suffix.
-- The six full-word values below are four times the corresponding probabilities.
structure Law where
  a : Int
  s : Int
  b : Int
  c : Int
  d : Int
  e : Int
def plane (x : Law) :=
  4*x.b = x.a+3*x.s ∧ 4*x.c = 4*x.d+x.a-x.s ∧ 2*x.e = 2*x.d+x.a-x.s

def start (r s d t : Int) : Law := ⟨4*r,4*s,2*(s+d),2*(t+d),2*(t+s),2*(r+t)⟩
theorem branch (r s d t : Int) (h : 2*d = r+s) : plane (start r s d t) := by
  simp only [plane,start]
  omega

def prod (x y : Law) : Law :=
  ⟨x.a*y.a,x.s*y.s,x.b*y.b,x.c*y.c,x.d*y.d,x.e*y.e⟩
def mix (x : Law) := x.a + 3*x.s + 12*x.c - 4*x.b - 6*x.d - 6*x.e
theorem indistinguishable (x y : Law) (hx : plane x) (hy : plane y) :
    mix (prod x y) = 0 := by
  rcases x with ⟨a,s,b,c,d,e⟩
  rcases y with ⟨u,v,w,l,m,n⟩
  simp only [plane,mix,prod] at *
  obtain ⟨h1,h2,h3⟩ := hx
  obtain ⟨g1,g2,g3⟩ := hy
  have h : 16*(a*u+3*(s*v)+12*(c*l)-4*(b*w)-6*(d*m)-6*(e*n)) =
     16*(a*u+3*(s*v)-6*(d*m))+12*((4*c)*(4*l))-4*((4*b)*(4*w))-24*((2*e)*(2*n)) := by grind
  rw [h1,h2,h3,g1,g2,g3] at h
  have z : 16*(a*u+3*(s*v)-6*(d*m))+12*((4*d+a-s)*(4*m+u-v))-
    4*((a+3*s)*(u+3*v))-24*((2*d+a-s)*(2*m+u-v)) = 0 := by grind
  omega

-- x is the event 0001, y is 001. Each is scaled by 4.
def x : Law := ⟨4,0,1,1,0,2⟩
def y : Law := ⟨0,0,0,2,2,2⟩
def one : Law := ⟨1,1,1,1,1,1⟩
theorem cubic : mix (prod (prod x x) x) = 24 := by decide
def test (w f : Law) := w.a*f.a+w.s*f.s+w.b*f.b+w.c*f.c+w.d*f.d+w.e*f.e

theorem uniquePair (w : Law) (h0 : test w one = 0)
    (h1 : test w x = 0) (h2 : test w y = 0)
    (h3 : test w (prod x x) = 0) (h4 : test w (prod x y) = 0) :
    w.s = 3*w.a ∧ w.c = 12*w.a ∧ w.b = -4*w.a ∧ w.d = -6*w.a ∧ w.e = -6*w.a := by
  simp [test,x,y,one,prod] at *
  omega

theorem recover (w : Law) (h0 : test w one = 0)
    (h1 : test w x = 0) (h2 : test w y = 0)
    (h3 : test w (prod x x) = 0) (h4 : test w (prod x y) = 0)
    (h5 : test w (prod (prod x x) x) = 0) :
    w.a = 0 ∧ w.s = 0 ∧ w.b = 0 ∧ w.c = 0 ∧ w.d = 0 ∧ w.e = 0 := by
  have := uniquePair w h0 h1 h2 h3 h4
  simp [test,x,prod] at h5
  omega
end Motif
