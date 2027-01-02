import OddEight

/-!
# Proposition 8.9: all odd multiples of a residue are equally likely

`A = ZMod (2^R)` with `R ≥ 3`, rows on the sums of order at most `R`, `R + 3` settling words.
The conditions of `OddWalk.cellLimit` are checked here, and the average is turned into a plain count.
-/

open Finset Conant OddGasket OddWalk Filter
open scoped Topology

namespace OddGasket
noncomputable section

/-! ### Reduction to a small modulus -/

section red
variable {R m : ℕ} (hm : m ∣ 2 ^ R)

abbrev red : ZMod (2 ^ R) →+* ZMod m := ZMod.castHom hm (ZMod m)

theorem red_zero {u : ZMod (2 ^ R)} (h : red hm u = 0) : ∃ t, u = m * t := by
  have : NeZero (2 ^ R) := ⟨by positivity⟩
  have e : u = ((u.val : ℕ) : ZMod (2 ^ R)) := (ZMod.natCast_zmod_val u).symm
  rw [e, map_natCast, ZMod.natCast_eq_zero_iff] at h
  obtain ⟨t, ht⟩ := h
  exact ⟨t, by rw [e, ht]; push_cast; rfl⟩

/-- Rows that agree at every state modulo `m` are the same modulo `m`. -/
theorem same_of {n : ℕ} {x y : Row n (ZMod (2 ^ R))} (h : ∀ w, red hm (eval x w) = red hm (eval y w)) :
    Same m x y := by
  have h1 : ∀ l i, ∃ t, (x l i).1 - (y l i).1 = m * t := fun l i =>
    red_zero hm (by rw [map_sub, sub_eq_zero, ← eval_unitP, ← eval_unitP]; exact h _)
  have h2 : ∀ l i, ∃ t, (x l i).2 - (y l i).2 = m * t := fun l i =>
    red_zero hm (by rw [map_sub, sub_eq_zero, ← eval_unitR, ← eval_unitR]; exact h _)
  choose t1 h1 using h1
  choose t2 h2 using h2
  refine ⟨fun l i => (t1 l i, t2 l i), ?_⟩
  funext l i
  refine Prod.ext ?_ ?_
  · show (x l i).1 = (y l i).1 + m • t1 l i
    rw [nsmul_eq_mul, ← h1]; ring
  · show (x l i).2 = (y l i).2 + m • t2 l i
    rw [nsmul_eq_mul, ← h2]; ring

theorem same_eval {n : ℕ} {x y : Row n (ZMod (2 ^ R))} (h : Same m x y) (w : St (ZMod (2 ^ R))) :
    red hm (eval x w) = red hm (eval y w) := by
  obtain ⟨t, rfl⟩ := h
  have add : ∀ α β : Row n (ZMod (2 ^ R)), eval (α + β) w = eval α w + eval β w := fun α β => by
    simp only [eval, Pi.add_apply, Prod.fst_add, Prod.snd_add, ← Finset.sum_add_distrib]
    exact Finset.sum_congr rfl fun a _ => Finset.sum_congr rfl fun c _ => by ring
  rw [add, map_add, OddTab.eval_nsmul, map_mul, map_natCast, ZMod.natCast_self, zero_mul, add_zero]
end red

/-! ### Modulo 2: settled or nothing -/

theorem kap_two0 {A : Type} [CommRing A] {b : ℕ} (h2 : 2 ∣ b) (hA : ((2 : ℕ) : A) = 0) (e : ℕ) {i j : ℕ} (h : j < 2 * i) :
    (kap b e i j : A) = 0 := by
  have h3 : Tr ((2 : ℕ) : ℤ) 2 (Qp b) := by
    intro j hj
    rw [coeff_Qp]
    interval_cases j
    · simp
    · simpa using (Int.natCast_dvd_natCast.2 h2)
  obtain ⟨y, hy⟩ := h3.kap e i j h
  rw [hy]; push_cast at hA ⊢; rw [hA, zero_mul]

theorem low_grow {A : Type} [CommRing A] {b : ℕ} (h2 : 2 ∣ b) (hA : ((2 : ℕ) : A) = 0) {N : ℕ} (hN : 2 ≤ N) {v : St A} (h : St.Low N v)
    (e f : ℕ) : St.Low (N + 1) (v.child b e f) := by
  refine h.child' (fun e i j hi hj => kap_two0 h2 hA e (by omega)) (fun e i j hi hj => ?_) e f
  rw [jap, ite_eq_right (by omega)]; push_cast
  rw [kap_two0 h2 hA e (by omega), kap_two0 h2 hA e (by omega), sub_zero]

theorem low_grow_go {A : Type} [CommRing A] {b : ℕ} (h2 : 2 ∣ b) (hA : ((2 : ℕ) : A) = 0) (ds : List (ℕ × ℕ)) :
    ∀ {N : ℕ}, 2 ≤ N → ∀ {v : St A}, St.Low N v → St.Low (N + ds.length) (v.go b ds) := by
  induction ds with
  | nil => intro N _ v h; exact h
  | cons d ds ih =>
    intro N hN v h
    have := ih (by omega : 2 ≤ N + 1) (low_grow h2 hA hN h d.1 d.2)
    rw [List.length_cons, show N + (ds.length + 1) = N + 1 + ds.length by ring]; exact this

theorem low2_iff (w : St (ZMod 2)) : Conant.low w = Eight.zero2 ↔ St.Low 2 w := by
  constructor
  · intro h
    simp only [Conant.low, Eight.zero2, L.mk.injEq] at h
    intro a ha c hc
    interval_cases a <;> interval_cases c <;> tauto
  · intro h
    have g := fun a ha c hc => h a ha c hc
    simp only [Conant.low, Eight.zero2, L.mk.injEq]
    exact ⟨(g 0 (by decide) 0 (by decide)).1, (g 0 (by decide) 1 (by decide)).1, (g 0 (by decide) 2 (by decide)).1,
      (g 1 (by decide) 0 (by decide)).1, (g 1 (by decide) 1 (by decide)).1, (g 1 (by decide) 2 (by decide)).1,
      (g 2 (by decide) 0 (by decide)).1, (g 2 (by decide) 1 (by decide)).1, (g 2 (by decide) 2 (by decide)).1,
      (g 0 (by decide) 0 (by decide)).2, (g 0 (by decide) 1 (by decide)).2, (g 0 (by decide) 2 (by decide)).2,
      (g 1 (by decide) 0 (by decide)).2, (g 1 (by decide) 1 (by decide)).2, (g 1 (by decide) 2 (by decide)).2,
      (g 2 (by decide) 0 (by decide)).2, (g 2 (by decide) 1 (by decide)).2, (g 2 (by decide) 2 (by decide)).2⟩

/-- A settled cell is the unit state at `z`, up to orders above 2. -/
theorem settled_sub (w : St (ZMod 2)) (h : Conant.low w = Conant.settled) :
    St.Low 2 (St.lin (-1) (unitP 2 2) w) := by
  simp only [Conant.low, Conant.settled, L.mk.injEq] at h
  intro a ha c hc
  interval_cases a <;> interval_cases c <;> simp [St.lin, unitP, h]
  decide

theorem settled_unit : Conant.low (unitP 2 2 : St (ZMod 2)) = Conant.settled := by
  simp [Conant.low, unitP, Conant.settled]

/-! ### The conditions of `cellLimit` -/

section main
variable {b R : ℕ} (hb : b % 4 = 2) (hR : 3 ≤ R)

include hb in
theorem two_dvd : 2 ∣ b := by omega
theorem zero_pow_two : ((2 : ℕ) : ZMod (2 ^ R)) ^ R = 0 := by
  rw [← Nat.cast_pow]; exact ZMod.natCast_self _
include hR in
theorem d2 : 2 ∣ 2 ^ R := dvd_pow_self 2 (by omega)
include hR in
theorem d8 : 8 ∣ 2 ^ R := pow_dvd_pow 2 hR
theorem two_zero : ((2 : ℕ) : ZMod 2) = 0 := by decide

include hR in
theorem lt3 : 2 < R + 1 := by omega

/-- The row that reads `z = X²Y²P`. -/
def ez : Row (R + 1) (ZMod (2 ^ R)) :=
  fun a c => if a = (⟨2, lt3 hR⟩ : Fin (R + 1)) ∧ c = (⟨2, lt3 hR⟩ : Fin (R + 1)) then (1, 0) else (0, 0)

theorem eval_ez (v : St (ZMod (2 ^ R))) : eval (ez hR) v = v.p 2 2 := by
  rw [eval, Finset.sum_eq_single ⟨2, lt3 hR⟩, Finset.sum_eq_single ⟨2, lt3 hR⟩]
  · simp [ez]
  · intro c _ h; simp [ez, h]
  · simp
  · intro a _ h; exact Finset.sum_eq_zero fun c _ => by simp [ez, h]
  · simp

/-- The state modulo 2 and modulo 8. -/
abbrev m2 (w : St (ZMod (2 ^ R))) : St (ZMod 2) := w.map (red (d2 hR))
abbrev m8 (w : St (ZMod (2 ^ R))) : St (ZMod 8) := w.map (red (d8 hR))

/-- Reading rows: nothing from orders above 2 modulo 2, and `z` with an odd coefficient. -/
def Good (α : Row (R + 1) (ZMod (2 ^ R))) : Prop :=
  (∀ w, St.Low 2 (m2 hR w) → red (d2 hR) (eval α w) = 0) ∧ red (d2 hR) (eval α (unitP 2 2)) = 1

theorem m2_lin (x : ZMod (2 ^ R)) (u w : St (ZMod (2 ^ R))) :
    m2 hR (St.lin x u w) = St.lin (red (d2 hR) x) (m2 hR u) (m2 hR w) := by
  ext <;> simp only [St.map, St.lin, map_add, map_mul]

theorem m2_unit : m2 hR (unitP 2 2) = unitP 2 2 := by
  ext a c <;> simp only [m2, St.map, unitP, map_zero]
  split_ifs
  · exact map_one _
  · exact map_zero _

theorem Good.one {α : Row (R + 1) (ZMod (2 ^ R))} (h : Good hR α) {w : St (ZMod (2 ^ R))}
    (hw : Conant.low (m2 hR w) = Conant.settled) : red (d2 hR) (eval α w) = 1 := by
  have := h.1 (St.lin (-1) (unitP 2 2) w) (by
    rw [m2_lin, m2_unit, map_neg, map_one]; exact settled_sub _ hw)
  rw [eval_lin, map_add, map_mul, h.2, map_neg, map_one, mul_one] at this
  linear_combination this

theorem good_ez : Good hR (ez hR) := by
  constructor
  · intro w hw; rw [eval_ez]; exact (hw 2 le_rfl 2 le_rfl).1
  · rw [eval_ez, show (unitP 2 2 : St (ZMod (2 ^ R))).p 2 2 = 1 from rfl, map_one]

theorem good_nsmul {α : Row (R + 1) (ZMod (2 ^ R))} (h : Good hR α) {k : ℕ} (hk : Odd k) : Good hR (k • α) := by
  constructor
  · intro w hw; rw [OddTab.eval_nsmul, map_mul, h.1 w hw, mul_zero]
  · rw [OddTab.eval_nsmul, map_mul, h.2, map_natCast, mul_one]
    obtain ⟨j, rfl⟩ := hk
    push_cast; rw [show (2 : ZMod 2) = 0 by decide]; ring

include hb in
theorem good_act {α : Row (R + 1) (ZMod (2 ^ R))} (h : Good hR α) (e f : ℕ) : Good hR (act b e f α) := by
  have E := eval_act (two_dvd hb) (zero_pow_two (R := R)) (Nat.lt_succ_self R) e f α
  constructor
  · intro w hw
    rw [E]; refine h.1 _ ?_
    rw [m2, ← St.child_map]
    exact hw.child (two_dvd hb) (k := 1) (by rw [pow_one]; exact two_zero) (by omega) e f
  · rw [E]; refine h.one hR ?_
    rw [m2, ← St.child_map]
    show Conant.low ((m2 hR (unitP 2 2)).go b [(e, f)]) = _
    rw [Conant.Exc.low_go2 hb]
    rw [m2_unit, settled_unit, Conant.Exc.settled_go]

/-- The settling block: `R + 3` copies of one word. -/
def F (b R : ℕ) : Row (R + 1) (ZMod (2 ^ R)) →+ Row (R + 1) (ZMod (2 ^ R)) := pull b (OddTab.rep (R + 3))

include hb in
theorem eval_F (α : Row (R + 1) (ZMod (2 ^ R))) (w : St (ZMod (2 ^ R))) :
    eval (F b R α) w = eval α (w.go b (OddTab.rep (R + 3))) :=
  eval_pull (two_dvd hb) zero_pow_two (Nat.lt_succ_self R) _ α w

include hb in
/-- One settling word settles or empties a cell modulo 2. -/
theorem word_two (w : St (ZMod 2)) : St.Low 2 (w.go b OddTab.W) ∨ Conant.low (w.go b OddTab.W) = Conant.settled := by
  rw [← low2_iff, Conant.Exc.low_go2 hb]; exact Eight.settle_all _

include hb in
theorem low_keep {w : St (ZMod 2)} (h : St.Low 2 w) (ds : List (ℕ × ℕ)) : St.Low 2 (w.go b ds) :=
  h.go (two_dvd hb) (k := 1) (by rw [pow_one]; exact two_zero) (by omega) ds

include hb in
theorem settled_keep {w : St (ZMod 2)} (h : Conant.low w = Conant.settled) (ds : List (ℕ × ℕ)) :
    Conant.low (w.go b ds) = Conant.settled := by
  rw [Conant.Exc.low_go2 hb, h, Conant.Exc.settled_go]

include hb in
theorem good_pull {α : Row (R + 1) (ZMod (2 ^ R))} (h : Good hR α) (ds : List (ℕ × ℕ)) : Good hR (pull b ds α) := by
  induction ds with
  | nil => exact h
  | cons d ds ih => rw [OddTab.pull_cons]; exact good_act hb hR ih _ _

include hb in
/-- `b` in the form of the tables. -/
theorem form : b = 4 * (b / 4) + 2 := by omega

include hb in
theorem F8 (w : St (ZMod (2 ^ R))) (T : ℕ) :
    red (d8 hR) ((w.go b (OddTab.rep (T + 3))).p 2 2) = eval (OddTab.ρ (b / 4)) (m8 hR w) := by
  rw [← OddTab.z_rep T, ← form hb, St.go_map]; rfl

theorem pivot : ∀ q < 8, OddTab.lit OddTab.r3 q 0 2 2 % 2 = 1 := by decide +kernel
theorem cancel8 : ∀ x y u : ZMod 8, u.val % 2 = 1 → x * u = y * u → x = y := by decide +kernel

include hb in
theorem reset : Reset (F b R) (ez hR) (Good hR) where
  start := good_ez hR
  stays := fun x hx => good_pull hb hR hx _
  rank := by
    intro x
    let u : St (ZMod (2 ^ R)) := (unitP 2 2).go b (OddTab.rep (R + 2))
    refine ⟨(red (d2 hR) (eval x u)).val, same_of (d2 hR) fun w => ?_⟩
    rw [OddTab.eval_nsmul, map_mul, map_natCast, ZMod.natCast_zmod_val, eval_F hb, eval_F hb, OddTab.rep_succ,
      St.go_append]
    have hw := word_two hb (m2 hR w)
    rw [St.go_map] at hw
    rcases hw with hw | hw
    · have g := low_grow_go (two_dvd hb) two_zero (OddTab.rep (R + 2)) le_rfl hw
      rw [St.go_map] at g
      have len : R ≤ 2 + (OddTab.rep (R + 2)).length := by
        have : (OddTab.rep (R + 2)).length = (R + 2) * 8 := by simp [OddTab.rep, OddTab.W, Eight.settle]
        omega
      have z : ∀ α : Row (R + 1) (ZMod (2 ^ R)), red (d2 hR) (eval α ((w.go b OddTab.W).go b (OddTab.rep (R + 2)))) = 0 := by
        intro α
        rw [eval, map_sum]
        refine Finset.sum_eq_zero fun a _ => ?_
        rw [map_sum]
        refine Finset.sum_eq_zero fun c _ => ?_
        have h := g a (by omega) c (by omega)
        rw [map_add, map_mul, map_mul]
        have h1 : red (d2 hR) (((w.go b OddTab.W).go b (OddTab.rep (R + 2))).p a c) = 0 := h.1
        have h2 : red (d2 hR) (((w.go b OddTab.W).go b (OddTab.rep (R + 2))).r a c) = 0 := h.2
        rw [h1, h2]; ring
      rw [z, z, mul_zero]
    · have e1 : red (d2 hR) (eval (ez hR) ((w.go b OddTab.W).go b (OddTab.rep (R + 2)))) = 1 := by
        refine (good_ez hR).one hR ?_
        rw [m2, ← St.go_map]; exact settled_keep hb hw _
      rw [e1, mul_one]
      let t := St.lin (-1) (unitP 2 2) (w.go b OddTab.W)
      have ht : St.Low 2 (m2 hR t) := by
        rw [m2_lin, m2_unit, map_neg, map_one]; exact settled_sub _ hw
      have hs : w.go b OddTab.W = St.lin 1 (unitP 2 2) t := by ext <;> simp [t, St.lin]
      rw [hs, St.go_lin, eval_lin, map_add, one_mul]
      have g := low_grow_go (two_dvd hb) two_zero (OddTab.rep (R + 2)) le_rfl ht
      rw [St.go_map] at g
      have len : R ≤ 2 + (OddTab.rep (R + 2)).length := by
        have : (OddTab.rep (R + 2)).length = (R + 2) * 8 := by simp [OddTab.rep, OddTab.W, Eight.settle]
        omega
      have z : red (d2 hR) (eval x (t.go b (OddTab.rep (R + 2)))) = 0 := by
        rw [eval, map_sum]
        refine Finset.sum_eq_zero fun a _ => ?_
        rw [map_sum]
        refine Finset.sum_eq_zero fun c _ => ?_
        have h := g a (by omega) c (by omega)
        rw [map_add, map_mul, map_mul]
        have h1 : red (d2 hR) ((t.go b (OddTab.rep (R + 2))).p a c) = 0 := h.1
        have h2 : red (d2 hR) ((t.go b (OddTab.rep (R + 2))).r a c) = 0 := h.2
        rw [h1, h2]; ring
      rw [z, add_zero]
  low := by
    intro x hx
    refine same_of (d2 hR) fun w => ?_
    rw [eval_F hb, eval_F hb, OddTab.rep_succ', St.go_append]
    have hw := word_two hb (m2 hR (w.go b (OddTab.rep (R + 2))))
    rw [St.go_map] at hw
    rcases hw with hw | hw
    · rw [hx.1 _ hw, (good_ez hR).1 _ hw]
    · rw [hx.one hR hw, (good_ez hR).one hR hw]
  fixed8 := by
    refine same_of (d8 hR) fun w => ?_
    rw [eval_F hb, eval_F hb, eval_F hb, eval_ez, eval_ez, ← St.go_append, ← OddTab.rep_add,
      show R + 3 + (R + 3) = (R + 3 + R) + 3 by ring, F8 hb hR, F8 hb hR]
  test := by
    intro x y h
    have h := same_eval (d8 hR) h (unitP 2 2)
    rw [OddTab.eval_nsmul, OddTab.eval_nsmul, map_mul, map_mul, map_natCast, map_natCast, eval_F hb, eval_ez, F8 hb hR] at h
    have hu : m8 hR (unitP 2 2) = unitP 2 2 := by
      ext a c <;> simp only [m8, St.map, unitP, map_zero]
      split_ifs
      · exact map_one _
      · exact map_zero _
    have hp := eval_unitP (OddTab.ρ (b / 4)) 2 2
    rw [hu, show eval (OddTab.ρ (b / 4)) (unitP 2 2) = _ from hp] at h
    refine (ZMod.natCast_eq_natCast_iff _ _ _).1 (cancel8 _ _ _ ?_ h)
    have := pivot (b / 4 % 8) (Nat.mod_lt _ (by decide))
    show ((OddTab.lit OddTab.r3 (b / 4 % 8) 0 2 2 : ℕ) : ZMod 8).val % 2 = 1
    rw [ZMod.val_natCast]; omega

/-- The transfer on rows. -/
def dr (b R : ℕ) : OddWalk.Digits b → Row (R + 1) (ZMod (2 ^ R)) →+ Row (R + 1) (ZMod (2 ^ R)) :=
  fun i => act b i.1.val i.2.val

include hb in
theorem rep_digits (T : ℕ) : Conant.Digits b (OddTab.rep T) := by
  intro d hd
  simp only [OddTab.rep, List.mem_flatten, List.mem_replicate] at hd
  obtain ⟨l, ⟨_, rfl⟩, h⟩ := hd
  have := OddTab.W_bits d h
  constructor <;> omega

include hb hR in
theorem testOf {A B : List (List ℕ)} {e f m : ℕ} (he : e < 2) (hf : f < 2)
    (ht : ∀ q < 8, OddTab.testOK A B e f m q = true) : Test (dr b R) (F b R) (ez hR) 1 m := by
  refine ⟨act b e f, fun v => ?_, same_of (d8 hR) fun w => ?_⟩
  · exact OddWalk.Path.step (d := dr b R) (⟨e, by omega⟩, ⟨f, by omega⟩) (.nil v)
  · rw [eval_F hb, eval_act (two_dvd hb) zero_pow_two (Nat.lt_succ_self R), eval_F hb, eval_ez,
      OddTab.eval_nsmul, eval_F hb, eval_ez, map_mul, map_natCast]
    have := OddTab.z_test (q := b / 4) he hf ht R R (m8 hR w)
    rw [← form hb, St.go_map, St.child_map, St.go_map] at this
    exact this

def evr (R : ℕ) (v : St (ZMod (2 ^ R))) : Row (R + 1) (ZMod (2 ^ R)) →+ ZMod (2 ^ R) where
  toFun α := eval α v
  map_zero' := by simp [eval]
  map_add' α β := by
    simp only [eval, Pi.add_apply, Prod.fst_add, Prod.snd_add, ← Finset.sum_add_distrib]
    exact Finset.sum_congr rfl fun a _ => Finset.sum_congr rfl fun c _ => by ring

include hb in
theorem dual : Dual (dr b R) (ez hR) (evr R) where
  z := eval_ez hR
  act := fun _ v u => eval_act (two_dvd hb) zero_pow_two (Nat.lt_succ_self R) _ _ u v

include hb hR in
/-- The average of any function of `z` converges, and does not see an odd factor. -/
theorem meanLimit (pic : Pic (ZMod (2 ^ R))) (x y : ℕ) (g : ZMod (2 ^ R) → ℝ) (hg : ∀ z, 0 ≤ g z ∧ g z ≤ 1) :
    ∃ c : ℝ, ∀ k : ℕ, Odd k → Tendsto (fun n => cellMean b (fun z => g (k • z)) n pic x y) atTop (𝓝 c) := by
  have : NeZero b := ⟨by omega⟩
  refine cellLimit (n := R - 1) (dual hb hR) (reset hb hR) (fun t => ?_)
    (fun i v hv => good_act hb hR hv _ _)
    (fun v => pull_path (dr b R) (fun _ => rfl) _ (rep_digits hb _) v) (l := 1) ?_
    (fun k hk => good_nsmul hR (good_ez hR) hk) pic x y g hg
  · rw [show R - 1 + 1 = R by omega]
    have z : ((2 ^ R : ℕ) : ZMod (2 ^ R)) = 0 := ZMod.natCast_self _
    funext l i
    refine Prod.ext ?_ ?_
    · show (2 ^ R) • (t l i).1 = 0
      rw [nsmul_eq_mul, z, zero_mul]
    · show (2 ^ R) • (t l i).2 = 0
      rw [nsmul_eq_mul, z, zero_mul]
  · intro c hc
    simp only [Finset.mem_insert, Finset.mem_singleton] at hc
    rcases hc with rfl | rfl | rfl
    · exact testOf hb hR (by decide) (by decide) OddTab.test1
    · exact testOf hb hR (by decide) (by decide) OddTab.test3
    · exact testOf hb hR (by decide) (by decide) OddTab.test7
end main
end
end OddGasket
