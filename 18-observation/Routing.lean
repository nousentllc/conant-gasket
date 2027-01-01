import Laws
namespace Fold
-- a units same, b units opposite. Orientation is uniformly random.
def test (a b x y u v : Int) : Int :=
  a*(x*u+y*v)+b*(x*v+y*u)
def mixRoute (a b : Int) (q : State → Int) (n : Nat) :=
  a*q (A n) + 3*a*q (S n) + (4*a+8*b)*q (C n)
  - 4*a*q (B n) - (2*a+4*b)*q (Dp n) - (2*a+4*b)*q (E n)

theorem mass (a b : Int) (ha : 0 ≤ a) (hb : 0 ≤ b) :
    a+3*a+(4*a+8*b) = 8*(a+b) ∧
    4*a+(2*a+4*b)+(2*a+4*b) = 8*(a+b) ∧
    3*a ≥ 0 ∧ 4*a+8*b ≥ 0 ∧ 4*a ≥ 0 ∧ 2*a+4*b ≥ 0 := by omega

def route (a b : Int) (u v : Bits) (i : State) :=
  test a b (ct u (reset i)) (ct u (turn i)) (ct v (reset i)) (ct v (turn i))

set_option maxHeartbeats 1000000 in
theorem hidden (n : Nat) (a b : Int) (u v : Bits) :
    mixRoute a b (route a b u v) n = 0 := by
  obtain ⟨u1,u2,u3⟩ := aliases2 n u
  obtain ⟨v1,v2,v3⟩ := aliases2 n v
  obtain ⟨u4,u5,_⟩ := aliases n u
  obtain ⟨v4,v5,_⟩ := aliases n v
  have ru : ct u (R n) = 2*ct u (Dp n) - ct u (S n) := by omega
  have rv : ct v (R n) = 2*ct v (Dp n) - ct v (S n) := by omega
  simp only [mixRoute,route,(rowA n).2.1,(rowA n).2.2,(rowS n).2.1,(rowS n).2.2,
    (rowB n).2.1,(rowB n).2.2,(rowC n).2.1,(rowC n).2.2,(rowDp n).2.1,(rowDp n).2.2,
    (rowE n).2.1,(rowE n).2.2,u1,u2,u4,u5,v1,v2,v4,v5,ru,rv,test]
  grind

theorem otherDesign (n : Nat) (a b c d : Int) :
    mixRoute a b (route c d e3 e3) n = 128*(a*d-b*c) := by
  obtain ⟨hs,ht,hr,hd⟩ := three n
  obtain ⟨h1,h2,_⟩ := aliases2 n e3
  obtain ⟨h3,h4,_⟩ := aliases n e3
  simp only [mixRoute,route,(rowA n).2.1,(rowA n).2.2,(rowS n).2.1,(rowS n).2.2,
    (rowB n).2.1,(rowB n).2.2,(rowC n).2.1,(rowC n).2.2,(rowDp n).2.1,(rowDp n).2.2,
    (rowE n).2.1,(rowE n).2.2,h1,h2,h3,h4,hs,ht,hr,hd,test]
  grind

theorem twoDesigns (a b c d x y : Int) (det : a*d-b*c ≠ 0) :
    (a*x+b*y = 0 ∧ c*x+d*y = 0) ↔ x = 0 ∧ y = 0 := by
  constructor
  · rintro ⟨p,q⟩
    have u : (a*d-b*c)*x = d*(a*x+b*y)-b*(c*x+d*y) := by grind
    have v : (a*d-b*c)*y = a*(c*x+d*y)-c*(a*x+b*y) := by grind
    rw [p,q] at u v
    simp at u v
    exact ⟨(Int.mul_eq_zero.mp u).resolve_left det,(Int.mul_eq_zero.mp v).resolve_left det⟩
  · rintro ⟨rfl,rfl⟩
    simp

theorem sameEndpoint (n : Nat) (u v : Bits) :
    2 * route 1 0 u v (Dp n) = route 1 0 u v (R n) + route 1 0 u v (S n) := by
  simp only [route,test,(rowDp n).2.1,(rowDp n).2.2,(rowR n).2.1,(rowR n).2.2,
    (rowS n).2.1,(rowS n).2.2,(aliases n u).2.1,(aliases n v).2.1]
  grind

theorem reachR (n : Nat) : Reach (n+4) (R n) ∧ ¬Silent (R n) := by
  constructor
  · have h := (reachA n).left
    rw [(rowA n).2.1] at h
    exact h
  · intro h
    have e := h e3 (by decide)
    have v := (three n).2.2.1
    omega
end Fold
