import Init
namespace Memory
variable {X Y : Type}
def total (xs : List X) (f : X → Int) := (xs.map f).sum
def applyLaw (xs : List X) (K : X → Y → Int) (p : X → Int) (y : Y) :=
  total xs (fun x => p x * K x y)
def Hidden (xs : List X) (K : X → Y → Int) (v : X → Int) :=
  ∀ y, applyLaw xs K v y = 0

theorem subLaw (xs : List X) (K : X → Y → Int) (p q : X → Int) (y : Y) :
    applyLaw xs K (fun x => p x - q x) y = applyLaw xs K p y - applyLaw xs K q y := by
  induction xs with
  | nil => simp [applyLaw,total]
  | cons a xs ih =>
    simp only [applyLaw,total,List.map_cons,List.sum_cons] at *
    grind

theorem blind (xs : List X) (K : X → Y → Int) (p q : X → Int) :
    (∀ y, applyLaw xs K p y = applyLaw xs K q y) ↔
    Hidden xs K (fun x => p x - q x) := by
  simp only [Hidden,subLaw,Int.sub_eq_zero]

def pos (v : X → Int) (x : X) := max (v x) 0
def neg (v : X → Int) (x : X) := max (-v x) 0

theorem split (v : X → Int) (x : X) :
    0 ≤ pos v x ∧ 0 ≤ neg v x ∧ (pos v x = 0 ∨ neg v x = 0) ∧
    pos v x - neg v x = v x := by unfold pos neg; omega

theorem equalSize (xs : List X) (v : X → Int) :
    total xs (pos v) - total xs (neg v) = total xs v := by
  induction xs with
  | nil => simp [total]
  | cons a xs ih =>
    simp only [total,List.map_cons,List.sum_cons] at *
    have := (split v a).2.2.2
    omega

theorem massLaw (xs : List X) (K : X → Y → Int) (v : X → Int) (b : Y)
    (m : Int) (constant : ∀ x, K x b = m) :
    applyLaw xs K v b = m * total xs v := by
  induction xs with
  | nil => simp [applyLaw,total]
  | cons a xs ih =>
    simp only [applyLaw,total,List.map_cons,List.sum_cons] at *
    rw [constant a,ih]
    grind

theorem hiddenBit (xs : List X) (K : X → Y → Int) (v : X → Int) (b : Y)
    (one : ∀ x, K x b = 1) (h : Hidden xs K v) (nz : ∃ i ∈ xs, v i ≠ 0) :
    total xs (pos v) = total xs (neg v) ∧ 0 < total xs (pos v) ∧
    (∀ x, pos v x = 0 ∨ neg v x = 0) ∧
    (∀ y, applyLaw xs K (pos v) y = applyLaw xs K (neg v) y) := by
  have t := h b
  rw [massLaw xs K v b 1 one,Int.one_mul] at t
  have eq := equalSize xs v
  have bound (l : List X) (a : X) (ha : a ∈ l) (f : X → Int) (hp : ∀ x, 0 ≤ f x) :
      f a ≤ total l f := by
    have non (l : List X) : 0 ≤ total l f := by
      induction l with
      | nil => simp [total]
      | cons i l ih =>
        simp only [total,List.map_cons,List.sum_cons] at *
        exact Int.add_nonneg (hp _) ih
    induction l with
    | nil => contradiction
    | cons i l ih =>
      simp only [total,List.map_cons,List.sum_cons] at *
      rcases List.mem_cons.mp ha with e|e
      · rw [e]; exact Int.le_add_of_nonneg_right (non l)
      · exact Int.le_trans (ih e) (Int.le_add_of_nonneg_left (hp i))
  obtain ⟨a,ha,ne⟩ := nz
  have p := bound xs a ha (pos v) (fun x => (split v x).1)
  have q := bound xs a ha (neg v) (fun x => (split v x).2.1)
  have u := split v a
  refine ⟨by omega,by omega,fun x => (split v x).2.2.1,?_⟩
  apply (blind _ _ _ _).2
  have e : (fun x => pos v x - neg v x) = v := funext fun x => (split v x).2.2.2
  rwa [e]

-- An integer readout after the channel preserves the hidden contrast.
theorem postprocess (xs : List X) (ys : List Y) (K : X → Y → Int) (v : X → Int)
    (h : Hidden xs K v) (f : Y → Int) :
    total ys (fun y => applyLaw xs K v y * f y) = 0 := by
  induction ys with
  | nil => rfl
  | cons a ys ih =>
    simp only [total,List.map_cons,List.sum_cons] at *
    rw [h a,ih,Int.zero_mul,Int.zero_add]

def mix (p q : Int) (H O : X → Y → Int) (x : X) (y : Y) :=
  p*H x y + q*O x y

theorem mixLaw (xs : List X) (H O : X → Y → Int) (p q : Int) (v : X → Int) (y : Y) :
    applyLaw xs (mix p q H O) v y = p*applyLaw xs H v y + q*applyLaw xs O v y := by
  induction xs with
  | nil => simp [applyLaw,total]
  | cons a xs ih =>
    simp only [applyLaw,total,List.map_cons,List.sum_cons,mix] at *
    grind

theorem twoLabels (xs : List X) (H O : X → Y → Int) (p q r s : Int)
    (det : p*s-q*r ≠ 0) (v : X → Int) :
    Hidden xs (mix p q H O) v ∧ Hidden xs (mix r s H O) v ↔
      Hidden xs H v ∧ Hidden xs O v := by
  constructor
  · rintro ⟨a,b⟩
    have t (y : Y) : applyLaw xs H v y = 0 ∧ applyLaw xs O v y = 0 := by
      have h := a y
      have k := b y
      rw [mixLaw] at h k
      have u : (p*s-q*r)*applyLaw xs H v y = 0 := by grind
      have w : (p*s-q*r)*applyLaw xs O v y = 0 := by grind
      exact ⟨(Int.mul_eq_zero.mp u).resolve_left det,(Int.mul_eq_zero.mp w).resolve_left det⟩
    exact ⟨fun y => (t y).1,fun y => (t y).2⟩
  · rintro ⟨a,b⟩
    constructor <;> intro y <;> rw [mixLaw,a y,b y] <;> simp
end Memory
