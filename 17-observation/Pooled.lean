import Init
namespace Pooled
abbrev Seq := Nat → Int
def tail (a : Seq) : Seq := fun i => a (i+1)
def series (a c : Seq) : Nat → Int → Int
  | 0, _ => 0
  | k+1, x => c 0 + (x-a 0)*series (tail a) (tail c) k x

-- Ordinary Horner polynomials with k coefficient slots.
def poly : Nat → (Int → Int) → Prop
  | 0, f => ∀ x, f x = 0
  | k+1, f => ∃ b g, poly k g ∧ ∀ x, f x = b+x*g x

theorem raiseDeg (k : Nat) (b a : Int) (f : Int → Int) (h : poly k f) :
    poly (k+1) (fun x => b+(x-a)*f x) := by
  induction k generalizing b f with
  | zero =>
    simp only [poly] at *
    exact ⟨b,fun _ => 0,fun _ => rfl,by intro x; simp [h]⟩
  | succ k ih =>
    obtain ⟨u,g,hg,hf⟩ := h
    refine ⟨b-a*u,_,ih u g hg,?_⟩
    intro x
    dsimp only
    rw [hf]
    grind

theorem rebase (k : Nat) (a : Int) (f : Int → Int) (h : poly (k+1) f) :
    ∃ b g, poly k g ∧ ∀ x, f x = b+(x-a)*g x := by
  induction k generalizing f with
  | zero =>
    obtain ⟨u,g,hg,hf⟩ := h
    simp only [poly] at hg
    exact ⟨u, g, hg, by intro x; rw [hf,hg];simp⟩
  | succ k ih =>
    obtain ⟨u,g,hg,hf⟩ := h
    obtain ⟨v,t,ht,hv⟩ := ih g hg
    refine ⟨u+a*v,fun x => v+x*t x,⟨v,t,ht,fun _ => rfl⟩,?_⟩
    intro x
    rw [hf,hv]
    grind

theorem coordinates (k : Nat) (a : Seq) (f : Int → Int) :
    poly k f ↔ ∃ c, ∀ x, f x = series a c k x := by
  induction k generalizing a f with
  | zero => simp [poly,series]
  | succ k ih =>
    constructor
    · intro h
      obtain ⟨b,g,hg,hf⟩ := rebase k (a 0) f h
      obtain ⟨c,hc⟩ := (ih (tail a) g).mp hg
      refine ⟨fun | 0 => b | i+1 => c i,?_⟩
      intro x
      rw [hf,hc]
      rfl
    · rintro ⟨c,hc⟩
      rw [show f = series a c (k+1) from funext hc]
      exact raiseDeg k (c 0) (a 0) _ ((ih (tail a) _).mpr ⟨tail c,fun _ => rfl⟩)

def distinct (a : Seq) := ∀ i j, i < j → a i ≠ a j

theorem triangular (k m : Nat) (a c d : Seq) (ha : distinct a) :
    (∀ i, i < m → series a c k (a i) = series a d k (a i)) ↔
    (∀ j, j < min k m → c j = d j) := by
  induction k generalizing m a c d with
  | zero => simp [series]
  | succ k ih =>
    cases m with
    | zero => simp
    | succ m =>
      have ht : distinct (tail a) := fun i j h => ha (i+1) (j+1) (by omega)
      have z := ih m (tail a) (tail c) (tail d) ht
      have nz (i : Nat) : a (i+1)-a 0 ≠ 0 := by
        have := ha 0 (i+1) (by omega)
        omega
      constructor
      · intro h
        have h0 : c 0 = d 0 := by simpa [series] using h 0 (by omega)
        have h1 := z.mp (by
          intro i hi
          have t := h (i+1) (by omega)
          simp only [series,h0,Int.add_right_inj] at t
          exact (Int.mul_eq_mul_left_iff (nz i)).mp t)
        intro j hj
        cases j with
        | zero => exact h0
        | succ j => exact h1 j (by omega)
      · intro h i hi
        have h0 := h 0 (by omega)
        cases i with
        | zero => simp [series,h0]
        | succ i =>
          have h1 := z.mpr (fun j hj => h (j+1) (by omega)) i (by omega)
          simp only [tail] at h1
          simp only [series,h0,h1]

def nodes (b : Nat) : Seq := fun i => Int.ofNat (b * 16^i)
theorem separated {b : Nat} (hb : b > 0) : distinct (nodes b) := by
  intro i j hij
  have h := Nat.mul_lt_mul_of_pos_left (Nat.pow_lt_pow_right (by decide : 1 < 16) hij) hb
  exact fun e => (Nat.ne_of_lt h) (Int.ofNat_inj.mp e)

def axis (b k : Nat) (c : Seq) (i : Nat) :=
  nodes b i * series (nodes b) c k (nodes b i)
theorem axisExact (b k m : Nat) (hb : b > 0) (c d : Seq) :
    (∀ i, i < m → axis b k c i = axis b k d i) ↔
    (∀ i, i < min k m → c i = d i) := by
  rw [← triangular k m (nodes b) c d (separated hb)]
  have nz (i : Nat) : nodes b i ≠ 0 := by
    have h := Nat.mul_pos hb (Nat.pow_pos (n:=i) (by decide : 0 < 16))
    exact fun e => Nat.ne_of_gt h (Int.ofNat_inj.mp e)
  simp only [axis, Int.mul_eq_mul_left_iff (nz _)]

-- With coordinates multiplied by 16^H, A has nodes 16^i and B has nodes 4*16^i.
structure Coeff where
  origin : Int
  a : Seq
  b : Seq

def agree (H k : Nat) (p q : Coeff) :=
  p.origin = q.origin ∧
  (∀ i, i < H → p.origin + axis 1 k p.a i = q.origin + axis 1 k q.a i) ∧
  (∀ i, i < H-1 → p.origin + axis 4 k p.b i = q.origin + axis 4 k q.b i)

theorem pooledCoordinates (H k : Nat) (p q : Coeff) :
    agree H k p q ↔
    p.origin = q.origin ∧
    (∀ i, i < min k H → p.a i = q.a i) ∧
    (∀ i, i < min k (H-1) → p.b i = q.b i) := by
  rw [←axisExact 1 k H (by decide),←axisExact 4 k (H-1) (by decide)]
  unfold agree
  constructor <;> rintro ⟨h,ha,hb⟩ <;> simp_all

-- Agreement of polynomial evaluations is precisely equality of the free coordinates.
abbrev Slots (H k : Nat) := Int × (Fin (min k H) → Int) × (Fin (min k (H-1)) → Int)
def project (H k : Nat) (p : Coeff) : Slots H k :=
  (p.origin, fun i => p.a i.val, fun i => p.b i.val)
theorem exactSlots (H k : Nat) (p q : Coeff) :
    agree H k p q ↔ project H k p = project H k q := by
  rw [pooledCoordinates]
  simp only [project, Prod.mk.injEq]
  constructor
  · rintro ⟨h,ha,hb⟩
    exact ⟨h,funext fun i => ha _ i.isLt,funext fun i => hb _ i.isLt⟩
  · rintro ⟨h,ha,hb⟩
    exact ⟨h,fun i l => congrFun ha ⟨i,l⟩, fun i l => congrFun hb ⟨i,l⟩⟩

theorem allSlots (H k : Nat) (x : Slots H k) :
    ∃ p, project H k p = x := by
  refine ⟨⟨x.1,fun i => if h : i < min k H then x.2.1 ⟨i,h⟩ else 0,
     fun i => if h : i < min k (H-1) then x.2.2 ⟨i,h⟩ else 0⟩,?_⟩
  simp [project]

theorem threshold (H k : Nat) (h : 0 < H) :
    1 + min k H + min k (H-1) = 2*H ↔ H ≤ k := by omega
end Pooled

namespace Pooled
theorem linear (a c d : Seq) (u v : Int) (k : Nat) (x : Int) :
    series a (fun i => u*c i + v*d i) k x =
    u*series a c k x + v*series a d k x := by
  induction k generalizing a c d with
  | zero => simp [series]
  | succ k ih =>
    simp only [series]
    have h := ih (tail a) (tail c) (tail d)
    change series (tail a) (tail (fun i => u*c i + v*d i)) k x = _ at h
    rw [h]
    grind
end Pooled
