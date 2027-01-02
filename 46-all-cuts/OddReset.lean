import OddLift
namespace OddWalk
variable {X D : Type} [AddCommGroup X]

inductive Path (d : D → X →+ X) : ℕ → X → X → Prop
| nil (x : X) : Path d 0 x x
| step {n : ℕ} {x y : X} (i : D) (p : Path d n x y) : Path d (n+1) x (d i y)

variable {d : D → X →+ X} {n m : ℕ} {x y z : X}
theorem Path.join (p : Path d n x y) (r : Path d m y z) : Path d (n+m) x z := by
  induction r with
  | nil => exact p
  | step i _ ih => exact .step i (ih p)

theorem Path.scale (p : Path d n x y) (k : ℕ) : Path d n (k • x) (k • y) := by
  induction p with
  | nil => exact .nil _
  | step i _ ih => rw [← map_nsmul]; exact .step i ih

theorem Path.stay {G : X → Prop} (p : Path d n x y)
    (closed : ∀ i u, G u → G (d i u)) (hx : G x) : G y := by
  induction p with
  | nil => exact hx
  | step i _ ih => exact closed i _ (ih hx)

def Same (n : ℕ) (x y : X) := ∃ t, x = y + n • t
theorem Same.refl (x : X) : Same n x x := ⟨0,by simp⟩
theorem Same.sym (h : Same n x y) : Same n y x := by
  obtain ⟨t,rfl⟩ := h
  exact ⟨-t,by simp⟩
theorem Same.trans (h : Same n x y) (g : Same n y z) : Same n x z := by
  obtain ⟨t,rfl⟩ := h
  obtain ⟨s,rfl⟩ := g
  exact ⟨s+t,by rw [smul_add,add_assoc]⟩
theorem Same.map (h : Same n x y) (f : X →+ X) : Same n (f x) (f y) := by
  obtain ⟨t,rfl⟩ := h
  exact ⟨f t,by rw [map_add,map_nsmul]⟩
theorem Same.scale (h : Same n x y) (k : ℕ) : Same n (k • x) (k • y) := by
  obtain ⟨t,rfl⟩ := h
  exact ⟨k • t,by rw [smul_add,smul_comm k n]⟩

/-- The hypotheses on the settling block only involve differences divisible
    by two or eight.  s is the reference row and test reads an odd pivot. -/
structure Reset (F : X →+ X) (s : X) (G : X → Prop) : Prop where
  start : G s
  stays : ∀ x, G x → G (F x)
  rank : ∀ x, ∃ c : ℕ, Same 2 (F x) (c • F s)
  low : ∀ x, G x → Same 2 (F x) (F s)
  fixed8 : Same 8 (F (F s)) (F s)
  test : ∀ a b : ℕ, Same 8 (a • F s) (b • F s) → a ≡ b [MOD 8]

variable {F : X →+ X} {s : X} {G : X → Prop}

theorem Reset.good (h : Reset F s G) (n : ℕ) : G (F^[n] s) := by
  induction n with
  | zero => exact h.start
  | succ n ih => rw [Function.iterate_succ_apply']; exact h.stays _ ih

theorem Reset.liftRank (h : Reset F s G) (hx : G x) (n : ℕ) :
    ∃ c : ℕ, Odd c ∧ Same (2^(n+1)) (F^[n+1] x) (c • F^[n+1] s) := by
  induction n with
  | zero => exact ⟨1,by decide,by simpa using h.low x hx⟩
  | succ n ih =>
    obtain ⟨c,hc,t,ht⟩ := ih
    obtain ⟨k,hk⟩ := h.rank t
    have hu := hk.trans ((h.low _ (h.good (n+1))).sym.scale k)
    obtain ⟨v,hv⟩ := hu
    refine ⟨c+2^(n+1)*k,hc.add_even ⟨2^n*k,by ring⟩,v,?_⟩
    rw [Function.iterate_succ_apply' F (n+1) x,ht,map_add,map_nsmul,map_nsmul,hv,
      Function.iterate_succ_apply' F (n+1) s,smul_add,add_smul,add_assoc,
      pow_succ 2 (n+1),mul_smul,mul_smul]

theorem Reset.modEight (h : Reset F s G) (n : ℕ) :
    Same 8 (F^[n+1] s) (F s) := by
  induction n with
  | zero => exact Same.refl _
  | succ n ih =>
    rw [Function.iterate_succ_apply']
    exact (ih.map F).trans h.fixed8

theorem Reset.repeat (h : Reset F s G) {c : ℕ} (a : Same 8 (F x) (c • F s)) (n : ℕ) :
    Same 8 (F^[n+1] x) (c • F s) := by
  induction n with
  | zero => exact a
  | succ n ih =>
    rw [Function.iterate_succ_apply']
    have u := ih.map F
    rw [map_nsmul] at u
    exact u.trans (h.fixed8.scale c)

theorem resetPath (p : ∀ y, Path d m y (F y)) (n : ℕ) (u : X) :
    Path d (n*m) u (F^[n] u) := by
  induction n with
  | zero => rw [zero_mul]; exact .nil _
  | succ n ih =>
    rw [Nat.succ_mul,Function.iterate_succ_apply']
    exact ih.join (p _)

theorem Reset.collapse (h : Reset F s G) (kill : ∀ t : X, (2^(n+1) : ℕ) • t = 0)
    (hx : G x) : ∃ c : ℕ, Odd c ∧ F^[n+1] x = c • F^[n+1] s := by
  obtain ⟨c,hc,t,ht⟩ := h.liftRank hx n
  exact ⟨c,hc,by rw [ht,kill,add_zero]⟩

def Returns (d : D → X →+ X) (u : X) (l c : ℕ) := Path d l u (c • u)
theorem concat {u : X} {l k a b : ℕ} (p : Returns d u l a) (t : Returns d u k b) :
    Returns d u (l+k) (a*b) := by
  unfold Returns at *
  rw [mul_smul]
  exact p.join (t.scale a)

/-- B is a digit word.  Only its action on the mod-eight settled row is needed. -/
theorem Reset.returnFactor (h : Reset F s G) (kill : ∀ t : X, (2^(n+1) : ℕ) • t = 0)
    (closed : ∀ i u, G u → G (d i u)) (p : ∀ y, Path d m y (F y))
    {l c : ℕ} (B : X →+ X) (word : ∀ y, Path d l y (B y))
    (cert : Same 8 (F (B (F s))) (c • F s)) :
    ∃ a, Returns d (F^[n+1] s) (l+(n+1)*m) a ∧ a ≡ c [MOD 8] := by
  have w := word (F^[n+1] s)
  obtain ⟨a,_,ha⟩ := h.collapse kill (w.stay closed (h.good _))
  refine ⟨a,?_,?_⟩
  · unfold Returns
    rw [← ha]
    exact w.join (resetPath p _ _)
  · have u := h.repeat ((((h.modEight n).map B).map F).trans cert) n
    rw [ha] at u
    exact h.test _ _ (((h.modEight n).sym.scale a).trans u)

theorem smulMod {a b m : ℕ} (kill : ∀ t : X, m • t = 0) (eq : a ≡ b [MOD m]) :
    a • x = b • x := by
  have reduce (c : ℕ) : (c%m) • x = c • x := by
    calc
      _ = (c%m) • x + m • ((c/m) • x) := by rw [kill,add_zero]
      _ = _ := by rw [← mul_smul,← add_smul,Nat.mod_add_div]
  rw [← reduce a,← reduce b,show a%m=b%m from eq]

theorem Reset.common (h : Reset F s G) (kill : ∀ t : X, (2^(n+1) : ℕ) • t = 0)
    (p : ∀ y, Path d m y (F y)) {l : ℕ}
    (base : OddLift.Covers (Returns d (F^[n+1] s)) l 8)
    (hx : G x) : Path d ((n+1)*m + l*3^(n+1)) x (F^[n+1] s) := by
  obtain ⟨a,ha,he⟩ := h.collapse kill hx
  have ht : 1 < 2^(n+1) := by exact one_lt_pow₀ (by decide) (by omega)
  obtain ⟨t,_,ht'⟩ := Nat.exists_mul_mod_eq_one_of_coprime
    ((Nat.coprime_two_right.mpr ha).pow_right _) ht
  have ec : a*t ≡ 1 [MOD 2^(n+1)] := by
    show a*t % _ = 1 % _
    rw [ht',Nat.mod_eq_of_lt ht]
  have ot : Odd t := by
    have u := ec.of_dvd (show 2 ∣ 2^(n+1) by rw [pow_succ]; exact dvd_mul_left _ _)
    rw [Nat.odd_iff]; change a*t%2 = 1%2 at u
    rw [Nat.mul_mod,Nat.odd_iff.mp ha,one_mul,Nat.mod_mod] at u
    exact u
  obtain ⟨b,hb,eb⟩ := OddLift.complete (fun u v => concat u v) base (n+1) t ot
  have w := resetPath p (n+1) x
  rw [he] at w
  have v := w.join (Path.scale hb a)
  rw [← mul_smul,smulMod kill ((eb.mul_left a).trans ec),one_smul] at v
  exact v
end OddWalk
