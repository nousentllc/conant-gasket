import OddCells
import ConantGasket.Exists

/-!
# Rows of sums

A row is a linear function of the sums of order less than `n` of a cell.  `act` pulls a row back along
one digit pair.  No matrix is written down: the entries are read off on unit states.
-/

open Finset Conant

namespace OddGasket
noncomputable section

variable {A B : Type} [CommRing A] [CommRing B] {n b : ℕ}

abbrev Row (n : ℕ) (A : Type) := Fin n → Fin n → A × A

/-- The value of a row at a state. -/
def eval (α : Row n A) (v : St A) : A :=
  ∑ a : Fin n, ∑ c : Fin n, ((α a c).1 * v.p a c + (α a c).2 * v.r a c)

def unitP (l i : ℕ) : St A := ⟨fun a c => if a = l ∧ c = i then 1 else 0, fun _ _ => 0⟩
def unitR (l i : ℕ) : St A := ⟨fun _ _ => 0, fun a c => if a = l ∧ c = i then 1 else 0⟩

theorem eval_lin (α : Row n A) (x : A) (u w : St A) :
    eval α (St.lin x u w) = x * eval α u + eval α w := by
  simp only [eval, St.lin, Finset.mul_sum, ← Finset.sum_add_distrib]
  exact Finset.sum_congr rfl fun a _ => Finset.sum_congr rfl fun c _ => by ring

theorem eval_low (α : Row n A) {m : ℕ} (h : n ≤ m + 1) {v : St A} (hv : St.Low m v) : eval α v = 0 := by
  refine Finset.sum_eq_zero fun a _ => Finset.sum_eq_zero fun c _ => ?_
  have := hv a (by omega) c (by omega)
  rw [this.1, this.2]; ring

theorem eval_unitP (α : Row n A) (l i : Fin n) : eval α (unitP l i) = (α l i).1 := by
  rw [eval, Finset.sum_eq_single l, Finset.sum_eq_single i]
  · simp [unitP]
  · intro c _ h; simp [unitP, Fin.val_inj, h]
  · simp
  · intro a _ h; exact Finset.sum_eq_zero fun c _ => by simp [unitP, Fin.val_inj, h]
  · simp

theorem eval_unitR (α : Row n A) (l i : Fin n) : eval α (unitR l i) = (α l i).2 := by
  rw [eval, Finset.sum_eq_single l, Finset.sum_eq_single i]
  · simp [unitR]
  · intro c _ h; simp [unitR, Fin.val_inj, h]
  · simp
  · intro a _ h; exact Finset.sum_eq_zero fun c _ => by simp [unitR, Fin.val_inj, h]
  · simp

/-- States as a module, to take finite sums. -/
abbrev V (A : Type) := ℕ → ℕ → A × A
def mk (x : V A) : St A := ⟨fun a c => (x a c).1, fun a c => (x a c).2⟩
def un (v : St A) : V A := fun a c => (v.p a c, v.r a c)
omit [CommRing A] in
theorem mk_un (v : St A) : mk (un v) = v := rfl

/-- A linear function that does not see orders `≥ n` is a row. -/
theorem expand (φ : St A → A) (lin : ∀ x u w, φ (St.lin x u w) = x * φ u + φ w)
    (low : ∀ w, (∀ a < n, ∀ c < n, w.p a c = 0 ∧ w.r a c = 0) → φ w = 0) (v : St A) :
    φ v = eval (fun l i : Fin n => (φ (unitP l i), φ (unitR l i))) v := by
  let z : St A := ⟨fun _ _ => 0, fun _ _ => 0⟩
  have hz : φ z = 0 := low z fun _ _ _ _ => ⟨rfl, rfl⟩
  have add : ∀ x y : V A, φ (mk (x + y)) = φ (mk x) + φ (mk y) := fun x y => by
    have := lin 1 (mk x) (mk y)
    rw [one_mul] at this
    rw [← this]; congr 1; ext <;> simp [mk, St.lin]
  let f : V A →ₗ[A] A :=
    { toFun := fun x => φ (mk x), map_add' := add
      map_smul' := fun c x => by
        have := lin c (mk x) z
        rw [hz, add_zero] at this
        show _ = c * _
        rw [← this]; congr 1; ext <;> simp [mk, St.lin, z] }
  let w : V A := ∑ l : Fin n, ∑ i : Fin n, (v.p l i • un (unitP l i) + v.r l i • un (unitR l i))
  have hw : φ (mk (un v - w)) = 0 := by
    refine low _ fun a ha c hc => ?_
    have key : w a c = (v.p a c, v.r a c) := by
      simp only [w, Finset.sum_apply]
      rw [Finset.sum_eq_single ⟨a, ha⟩, Finset.sum_eq_single ⟨c, hc⟩]
      · simp [un, unitP, unitR]
      · intro i _ h
        have : c ≠ i := fun e => h (Fin.ext e.symm)
        simp [un, unitP, unitR, this]
      · simp
      · intro l _ h
        have : a ≠ l := fun e => h (Fin.ext e.symm)
        exact Finset.sum_eq_zero fun i _ => by simp [un, unitP, unitR, this]
      · simp
    simp [mk, key, un]
  have e : f (un v) = f w := by
    have : f (un v - w) = 0 := hw
    rwa [map_sub, sub_eq_zero] at this
  show f (un v) = _
  rw [e]
  simp only [w, map_sum, map_add, map_smul, smul_eq_mul, eval]
  refine Finset.sum_congr rfl fun a _ => Finset.sum_congr rfl fun c _ => ?_
  show v.p a c * φ (unitP a c) + v.r a c * φ (unitR a c) = _
  ring

/-- A row pulled back along the digit pair `(e, f)`. -/
def act (b e f : ℕ) : Row n A →+ Row n A where
  toFun α := fun l i => (eval α ((unitP l i).child b e f), eval α ((unitR l i).child b e f))
  map_zero' := by funext l i; simp [eval]
  map_add' α β := by
    funext l i
    simp only [eval, Pi.add_apply, Prod.fst_add, Prod.snd_add, Prod.mk_add_mk, ← Finset.sum_add_distrib]
    congr 1 <;> exact Finset.sum_congr rfl fun a _ => Finset.sum_congr rfl fun c _ => by ring

/-- **Duality**: a row pulled back reads the child. -/
theorem eval_act {R : ℕ} (h2 : 2 ∣ b) (h0 : ((2 : ℕ) : A) ^ R = 0) (hn : R < n) (e f : ℕ)
    (α : Row n A) (v : St A) : eval (act b e f α) v = eval α (v.child b e f) := by
  refine (expand (fun v => eval α (v.child b e f)) (fun x u w => ?_) (fun w hw => ?_) v).symm
  · rw [St.child_lin, eval_lin]
  · have : St.Low (n - 1) w := fun a ha c hc => hw a (by omega) c (by omega)
    exact eval_low α (by omega) (this.child h2 h0 (by omega) e f)

/-- A row pulled back along an address. -/
def pull (b : ℕ) : List (ℕ × ℕ) → Row n A →+ Row n A
  | [] => AddMonoidHom.id _
  | d :: ds => (act b d.1 d.2).comp (pull b ds)

theorem eval_pull {R : ℕ} (h2 : 2 ∣ b) (h0 : ((2 : ℕ) : A) ^ R = 0) (hn : R < n) (ds : List (ℕ × ℕ))
    (α : Row n A) (v : St A) : eval (pull b ds α) v = eval α (v.go b ds) := by
  induction ds generalizing v with
  | nil => rfl
  | cons d ds ih =>
    show eval (act b d.1 d.2 (pull b ds α)) v = _
    rw [eval_act h2 h0 hn, ih]; rfl

theorem pull_path (d₀ : ∀ _ : OddWalk.Digits b, Row n A →+ Row n A)
    (hd : ∀ i, d₀ i = act b i.1.val i.2.val) (ds : List (ℕ × ℕ)) (h : Conant.Digits b ds) (α : Row n A) :
    OddWalk.Path d₀ ds.length α (pull b ds α) := by
  induction ds with
  | nil => exact .nil _
  | cons d ds ih =>
    have h1 := h d (by simp)
    have := OddWalk.Path.step (d := d₀) (⟨d.1, h1.1⟩, ⟨d.2, h1.2⟩) (ih fun x hx => h x (by simp [hx]))
    rw [hd] at this
    exact this

/-! ### The entries -/

theorem child_unitP (b e f l i a c : ℕ) : ((unitP l i : St A).child b e f).p a c
      = (kap b f i c : A) * kap b e l a + (jap b f i c : A) * jap b e l a ∧
    ((unitP l i : St A).child b e f).r a c = (kap b f i c : A) * jap b e l a := by
  have hk : ∀ i', ∑ l' ∈ range (a + 2), (kap b e l' a : A) * (if l' = l ∧ i' = i then 1 else 0)
      = if i' = i then (kap b e l a : A) else 0 := by
    intro i'
    by_cases h : i' = i
    · by_cases h2 : l < a + 2
      · simp [h, h2]
      · simp [h, h2, kap_eq_zero b e (show a < l by omega)]
    · simp [h]
  have ht : ∀ i', (unitP l i : St A).t b e a i' = if i' = i then (jap b e l a : A) else 0 := by
    intro i'
    by_cases h : i' = i
    · by_cases h2 : l < a + 2
      · simp [St.t, unitP, h, h2]
      · simp [St.t, unitP, h, h2, jap_eq_zero b e (show a + 1 < l by omega)]
    · simp [St.t, unitP, h]
  constructor
  · show ∑ i' ∈ range (c + 2), _ = _
    simp only [ht]
    have : ∀ i', ∑ l' ∈ range (a + 2), (kap b e l' a : A) * (unitP l i : St A).p l' i' = if i' = i then (kap b e l a : A) else 0 := hk
    simp only [this]
    by_cases h2 : i < c + 2
    · simp [Finset.sum_add_distrib, h2]
    · simp [Finset.sum_add_distrib, h2, kap_eq_zero b f (show c < i by omega), jap_eq_zero b f (show c + 1 < i by omega)]
  · show ∑ i' ∈ range (c + 2), _ = _
    simp only [ht]
    by_cases h2 : i < c + 2
    · simp [h2]
    · simp [h2, kap_eq_zero b f (show c < i by omega)]

theorem child_unitR (b e f l i a c : ℕ) : ((unitR l i : St A).child b e f).p a c
      = (jap b f i c : A) * kap b e l a ∧
    ((unitR l i : St A).child b e f).r a c = (kap b f i c : A) * kap b e l a := by
  have ht : ∀ i', (unitR l i : St A).t b e a i' = if i' = i then (kap b e l a : A) else 0 := by
    intro i'
    by_cases h : i' = i
    · by_cases h2 : l < a + 2
      · simp [St.t, unitR, h, h2]
      · simp [St.t, unitR, h, h2, kap_eq_zero b e (show a < l by omega)]
    · simp [St.t, unitR, h]
  constructor
  · show ∑ i' ∈ range (c + 2), _ = _
    simp only [ht]
    by_cases h2 : i < c + 2
    · simp [unitR, h2]
    · simp [unitR, h2, jap_eq_zero b f (show c + 1 < i by omega)]
  · show ∑ i' ∈ range (c + 2), _ = _
    simp only [ht]
    by_cases h2 : i < c + 2
    · simp [h2]
    · simp [h2, kap_eq_zero b f (show c < i by omega)]

end
end OddGasket
