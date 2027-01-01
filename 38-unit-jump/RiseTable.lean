import R18Rate
import TauValues
open Reach Escape Page Ink MeasureTheory FloorBound Ladder Fast Six ReachBudget Mult R18
namespace UnitStep
noncomputable section
set_option maxHeartbeats 1600000
set_option maxRecDepth 8192

/-- the table of divisibility: explicit up to radius 6, then `radius + 1` -/
def small : List (List ℕ) := [[0,0,0,2,4,6,7],[0,0,0,2,3,6,7],[0,0,0,1,3,4,7],[0,0,1,2,4,5,7],
  [2,2,3,4,5,6,7],[3,3,4,6,6,6,7],[7,7,7,7,7,7,7]]
def q (k : Grid) : ℕ := if rad k ≤ 6 then (small.getD k.1 []).getD k.2 0 else rad k + 1
def Prof (x : F) (v : ℕ) := ∀ k, ‖x k‖ ≤ dy (v + q k)

theorem qHigh (k : Grid) (h : 7 ≤ rad k) : q k = rad k + 1 := by
  unfold q; rw [ite_eq_right (by omega)]
theorem qSix (k : Grid) (h : rad k = 6) : q k = 7 := by
  have t : ∀ i j : Fin 7, max i.val j.val = 6 → (small.getD i.val []).getD j.val 0 = 7 := by decide
  unfold rad at h
  unfold q; rw [ite_eq_left (by unfold rad; omega)]
  exact t ⟨k.1,by omega⟩ ⟨k.2,by omega⟩ h
theorem qAxis (k : Grid) (i : ℕ) (h : i ≤ rad k) (hi : 6 ≤ i) : i+1 ≤ q k := by
  by_cases a : rad k = 6
  · rw [qSix k a]; omega
  · rw [qHigh k (by omega)]; omega

theorem triStep (a i : ℕ) (h : i < a) : tri i + (a-1) ≤ tri a := by
  induction a with
  | zero => omega
  | succ a ih =>
    rw [tri]
    by_cases e : i = a
    · subst e; omega
    · have := ih (by omega); omega
theorem triTwo (a i : ℕ) (h : i+2 ≤ a) : tri i + (2*a-3) ≤ tri a := by
  obtain ⟨b,rfl⟩ : ∃ b, a = b+1 := ⟨a-1,by omega⟩
  have := triStep b i (by omega)
  rw [tri]; omega

theorem jGain (e : Bool) (k i : ℕ) (hk : 1 ≤ k) : ‖j e k i‖ ≤ dy (tri k - tri i) := by
  unfold j
  split
  · rw [norm_zero]; exact (dypos _).le
  split
  · rename_i h; subst h
    rw [show tri k - tri (k+1) = 0 by rw [tri]; omega]; simp [dy]
  split
  · omega
  exact dec _ _ _ le_rfl
theorem pGain (e : Bool) (k i : ℕ) : ‖Reach.pull e k i‖ ≤ dy (tri k - tri i) := by
  unfold Reach.pull
  split
  · rw [norm_zero]; exact (dypos _).le
  exact dec _ _ _ le_rfl

/-- what one band contributes together with the input on the axis of the larger index -/
def Gains (A : Band) := ∀ a i, 6 ≤ a → i ≤ a+1 → ∃ g, ‖A.coeff a i‖ ≤ dy g ∧
  ∀ m, (6 ≤ i → i+1 ≤ m) → 3 ≤ g+m ∧ (7 ≤ a → a+2 ≤ g+m)
theorem gains {A : Band} (drop : ∀ k i r, r+2 ≤ k → i ≤ k → ‖A.coeff k i‖ ≤ dy r)
    (gain : ∀ k i, 1 ≤ k → ‖A.coeff k i‖ ≤ dy (tri k - tri i)) : Gains A := by
  intro a i ha hi
  by_cases h1 : i = a+1
  · exact ⟨0,by simpa [dy] using A.unit a i,fun m hm => by have := hm (by omega); omega⟩
  by_cases h2 : i = a
  · exact ⟨a-2,drop a i (a-2) (by omega) (by omega),fun m hm => by have := hm (by omega); omega⟩
  by_cases h3 : i+1 = a
  · refine ⟨_,gain a i (by omega),fun m hm => ?_⟩
    have := triStep a i (by omega)
    by_cases s : 6 ≤ i
    · have := hm s; omega
    · omega
  · refine ⟨_,gain a i (by omega),fun m hm => ?_⟩
    have := triTwo a i (by omega)
    omega
theorem gainsJ (e : Bool) : Gains (J e) := gains (fun k i r a b => jdec e k i r a b) (jGain e)
theorem gainsP (e : Bool) : Gains (P e) := gains (fun k i r a _ => pdec e k i r a) (fun k i _ => pGain e k i)

theorem tensorHigh {A B : Band} (ha : Gains A) (hb : Gains B) {x : F} {v : ℕ} (h : Prof x v)
    (k : Grid) (hk : 6 ≤ rad k) : ‖(tensor A B).op x k‖ ≤ dy (v+3) ∧
      (7 ≤ rad k → ‖(tensor A B).op x k‖ ≤ dy (v+(rad k+2))) := by
  have each (i : Grid) (hi : i ∈ (tensor A B).support k) :
      ‖(tensor A B).entry k i * x i‖ ≤ dy (v+3) ∧ (7 ≤ rad k → ‖(tensor A B).entry k i * x i‖ ≤ dy (v+(rad k+2))) := by
    have hi' := Finset.mem_product.mp hi
    simp only [Finset.mem_range] at hi'
    change ‖A.coeff k.1 i.1 * B.coeff k.2 i.2 * x i‖ ≤ _ ∧ (_ → ‖A.coeff k.1 i.1 * B.coeff k.2 i.2 * x i‖ ≤ _)
    rcases le_total k.1 k.2 with e|e
    · have r : rad k = k.2 := max_eq_right e
      rw [r] at hk ⊢
      obtain ⟨g,b,c⟩ := hb k.2 i.2 hk (by omega)
      have c := c (q i) (fun s => qAxis i i.2 (le_max_right _ _) s)
      have f : ‖A.coeff k.1 i.1 * B.coeff k.2 i.2‖ ≤ dy g := by
        rw [norm_mul]; exact (mul_le_of_le_one_left (norm_nonneg _) (A.unit _ _)).trans b
      exact ⟨term f (h i) (by omega),fun s => term f (h i) (by have := c.2 s; omega)⟩
    · have r : rad k = k.1 := max_eq_left e
      rw [r] at hk ⊢
      obtain ⟨g,b,c⟩ := ha k.1 i.1 hk (by omega)
      have c := c (q i) (fun s => qAxis i i.1 (le_max_left _ _) s)
      have f : ‖A.coeff k.1 i.1 * B.coeff k.2 i.2‖ ≤ dy g := by
        rw [norm_mul]; exact (mul_le_of_le_one_right (norm_nonneg _) (B.unit _ _)).trans b
      exact ⟨term f (h i) (by omega),fun s => term f (h i) (by have := c.2 s; omega)⟩
  exact ⟨sumBound _ _ _ (dypos _).le fun i hi => (each i hi).1,
    fun s => sumBound _ _ _ (dypos _).le fun i hi => (each i hi).2 s⟩

theorem tauNear : ∀ a b : Fin 12, (6 ≤ max a.val b.val → (2:ℤ)^3 ∣ Val.tauZ a.val b.val) ∧
    (7 ≤ max a.val b.val → (2:ℤ)^(max a.val b.val+2) ∣ Val.tauZ a.val b.val) := by decide +kernel
theorem tauFar (p : Grid) (h : 12 ≤ rad p) : ‖tau p‖ ≤ dy (rad p + 2) := by
  have e : tau p = coeff p * 2^wt p := rfl
  rw [e,norm_mul,norm_pow,normTwo]
  have c : price p.1 p.2 + (rad p+2) ≤ wt p := by
    have := quadRad p (by omega)
    nlinarith
  calc
    _ ≤ (2:ℝ)^price p.1 p.2 * ((1:ℝ)/2)^wt p := mul_le_mul_of_nonneg_right (rawTau p.1 p.2) (by positivity)
    _ ≤ (2:ℝ)^price p.1 p.2 * dy (price p.1 p.2 + (rad p+2)) := mul_le_mul_of_nonneg_left (down c) (by positivity)
    _ = dy (rad p+2) := by unfold dy; rw [pow_add,← mul_assoc,← mul_pow]; norm_num
theorem tauHigh (p : Grid) (h : 7 ≤ rad p) : ‖tau p‖ ≤ dy (rad p + 2) := by
  by_cases s : 12 ≤ rad p
  · exact tauFar p s
  unfold rad at *
  rw [show p = (p.1,p.2) from rfl,Val.tauIs p.1 p.2 (by omega) (by omega)]
  exact (normIff _ _).mpr ((tauNear ⟨p.1,by omega⟩ ⟨p.2,by omega⟩).2 h)
theorem tauSix (p : Grid) (h : 6 ≤ rad p) : ‖tau p‖ ≤ dy 3 := by
  by_cases s : 7 ≤ rad p
  · exact (tauHigh p s).trans (down (by omega))
  unfold rad at *
  rw [show p = (p.1,p.2) from rfl,Val.tauIs p.1 p.2 (by omega) (by omega)]
  exact (normIff _ _).mpr ((tauNear ⟨p.1,by omega⟩ ⟨p.2,by omega⟩).1 h)

theorem middle (a i : ℕ) (ha : 7 ≤ a) (h : 2 ≤ i) (hi : i+2 ≤ a) : a+2 ≤ i*(a-i) := by
  obtain ⟨b,rfl⟩ : ∃ b, a = i+b := ⟨a-i,by omega⟩
  rw [Nat.add_sub_cancel_left]
  have hb : 2 ≤ b := by omega
  obtain ⟨c,rfl⟩ : ∃ c, i = c+2 := ⟨i-2,by omega⟩
  obtain ⟨d,rfl⟩ : ∃ d, b = d+2 := ⟨b-2,by omega⟩
  nlinarith [Nat.zero_le (c*d)]

theorem convHigh {w : F} {v : ℕ} (all : ‖w‖ ≤ dy v)
    (six : ∀ i, 6 ≤ rad i → ‖w i‖ ≤ dy (v+3)) (high : ∀ i, 7 ≤ rad i → ‖w i‖ ≤ dy (v+(rad i+2)))
    (k : Grid) (hk : 7 ≤ rad k) : ‖(convolution tau Mult.unit).op w k‖ ≤ dy (v+(rad k+2)) := by
  change ‖(convolution tau Mult.unit).run w k‖ ≤ _
  apply sumBound _ _ _ (dypos _).le
  intro i _
  change ‖convEntry tau k i * w i‖ ≤ _
  rw [convEntry]
  split
  swap
  · rw [zero_mul,norm_zero]; exact (dypos _).le
  rename_i hi
  have b : ‖(2:K)^cross k i‖ ≤ dy (cross k i) := by rw [norm_pow,normTwo]; exact le_rfl
  have w0 : ‖w i‖ ≤ dy v := (coord w i).trans all
  have t0 : ‖tau (k-i)‖ ≤ dy 0 := by simpa [dy] using (coord tau (k-i)).trans Mult.unit
  -- the same argument on either axis
  have key (a s : ℕ) (hr : rad k = a) (hs : s ≤ a) (c : s*(a-s) ≤ cross k i) (ri : s ≤ rad i)
      (rt : a-s ≤ rad (k-i)) (ria : s = a → rad i = a) (rta : s = 0 → rad (k-i) = a) :
      ‖tau (k-i) * 2^cross k i * w i‖ ≤ dy (v+(a+2)) := by
    rw [hr] at hk
    by_cases h0 : s = 0
    · have t := tauHigh (k-i) (by rw [rta h0]; exact hk)
      rw [rta h0] at t
      exact term (term (c:=a+2) t b (by omega)) w0 (by omega)
    by_cases h1 : s = a
    · have t := high i (by rw [ria h1]; exact hk)
      rw [ria h1] at t
      exact term (term (c:=0) t0 b (by omega)) t (by omega)
    by_cases h2 : s = 1
    · subst h2
      exact term (term (c:=a+2) (tauSix (k-i) (by omega)) b (by omega)) w0 (by omega)
    by_cases h3 : s+1 = a
    · have z : a - s = 1 := by omega
      rw [z,Nat.mul_one] at c
      exact term (term (c:=a-1) t0 b (by omega)) (six i (by omega)) (by omega)
    · have := middle a s hk (by omega) (by omega)
      exact term (term (c:=a+2) t0 b (by omega)) w0 (by omega)
  have i1 : i.1 ≤ k.1 := hi.1
  have i2 : i.2 ≤ k.2 := hi.2
  rcases le_total k.1 k.2 with e|e
  · have r : rad k = k.2 := max_eq_right e
    rw [r]
    exact key k.2 i.2 r i2 (by unfold cross; omega) (le_max_right _ _)
      (by change _ ≤ max (k.1-i.1) (k.2-i.2); omega) (by intro h; unfold rad; omega)
      (by intro h; change max (k.1-i.1) (k.2-i.2) = _; omega)
  · have r : rad k = k.1 := max_eq_left e
    rw [r]
    exact key k.1 i.1 r i1 (by unfold cross; omega) (le_max_left _ _)
      (by change _ ≤ max (k.1-i.1) (k.2-i.2); omega) (by intro h; unfold rad; omega)
      (by intro h; change max (k.1-i.1) (k.2-i.2) = _; omega)

/-- **The infinite tail.** From radius 7 on one level gains one power of 2 more than the table asks for. -/
theorem opHigh (e f : Bool) {x : F} {v : ℕ} (h : Prof x v) (k : Grid) (hk : 7 ≤ rad k) :
    ‖op e f x k‖ ≤ dy (v+(rad k+2)) := by
  have a := (tensorHigh (gainsJ e) (gainsJ f) h k (by omega)).2 hk
  have b := (tensorHigh (gainsP e) (gainsP f) h k (by omega)).2 hk
  have n : ‖x‖ ≤ dy v := (bound _ _ (dypos _).le).mpr fun i => (h i).trans (down (by omega))
  have c := convHigh (((tensor (J e) (P f)).contraction x).trans n)
    (fun i hi => (tensorHigh (gainsJ e) (gainsP f) h i hi).1)
    (fun i hi => (tensorHigh (gainsJ e) (gainsP f) h i (by omega)).2 hi) k hk
  exact (Padic.nonarchimedean _ _).trans (max_le ((Padic.nonarchimedean _ _).trans (max_le a b)) c)
#print axioms UnitStep.opHigh
end
end UnitStep
