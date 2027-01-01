import RawTau
import Corner
open Six Reach ReachBudget Mult
-- Step 1: reading outwards, or away from the inner square, costs powers of 2.
namespace Local
noncomputable section
def out (g : Grid) := rad g - 3

theorem spreadOut (b q : ℕ) (h : 1 ≤ b) (hb : b < q) : q-1 ≤ b*(q-b) := by
  obtain ⟨b,rfl⟩ : ∃ a, b = a+1 := ⟨b-1,by omega⟩
  obtain ⟨d,rfl⟩ : ∃ d, q = b+1+(d+1) := ⟨q-b-2,by omega⟩
  rw [show b+1+(d+1)-(b+1) = d+1 by omega,show (b+1)*(d+1) = b*d+b+d+1 by ring]
  omega

-- A coefficient that is small enough for the cost of its way.
theorem payWay {a : K} {z b : ℝ} {t g h : ℕ} (ha : ‖a‖ ≤ dy t)
    (w : g ≤ h+t) (hz : 0 ≤ z) (q : z*2^h ≤ b) : ‖a‖*z*2^g ≤ b := by
  have p : dy t * 2^g ≤ 2^h := by
    unfold dy
    have e : ((1:ℝ)/2)^t * 2^t = 1 := by rw [← mul_pow]; norm_num
    calc ((1:ℝ)/2)^t*2^g ≤ (1/2)^t*2^(h+t) :=
          mul_le_mul_of_nonneg_left (pow_le_pow_right₀ (by norm_num) w) (by positivity)
      _ = 2^h := by rw [pow_add,mul_left_comm,e,mul_one]
  calc ‖a‖*z*2^g ≤ dy t*z*2^g := by gcongr
    _ = z*(dy t*2^g) := by ring
    _ ≤ z*2^h := mul_le_mul_of_nonneg_left p hz
    _ ≤ b := q

theorem small {a : K} {g : ℕ} {b : ℝ} : ‖a‖*2^g ≤ b ↔ ‖a‖ ≤ b/2^g :=
  (le_div_iff₀ (by positivity)).symm

theorem one0 {a : K} (h : ‖a‖ ≤ 1) : ‖a‖ ≤ dy 0 := by simpa [dy] using h

variable {x : F} {b : ℝ}
def near (x : F) (b : ℝ) := ∀ h, ‖x h‖ * 2^(out h-1) ≤ b

theorem nearPos (H : near x b) : 0 ≤ b := (by positivity : (0:ℝ) ≤ _).trans (H (0,0))
theorem nearLe (H : near x b) (h : Grid) : ‖x h‖ ≤ b :=
  (le_mul_of_one_le_right (norm_nonneg _) (one_le_pow₀ (by norm_num))).trans (H h)

theorem shiftPart (H : near x b) (e f : Bool) (g : Grid) :
    ‖(tensor (J e) (J f)).op x g‖ * 2^out g ≤ b := by
  rw [small]
  change ‖(tensor (J e) (J f)).run x g‖ ≤ _
  apply sumBound _ _ _ (div_nonneg (nearPos H) (by positivity))
  rintro ⟨i,l⟩ m
  simp only [tensor,Finset.mem_product,Finset.mem_range] at m
  rw [← small]
  change ‖j e g.1 i * j f g.2 l * x (i,l)‖ * _ ≤ _
  rw [norm_mul]
  have u : ‖j e g.1 i * j f g.2 l‖ ≤ 1 := (tensor (J e) (J f)).unit g (i,l)
  have L : ‖j e g.1 i * j f g.2 l‖ ≤ ‖j e g.1 i‖ := by
    rw [norm_mul]; exact mul_le_of_le_one_right (norm_nonneg _) (junit _ _ _)
  have R : ‖j e g.1 i * j f g.2 l‖ ≤ ‖j f g.2 l‖ := by
    rw [norm_mul]; exact mul_le_of_le_one_left (norm_nonneg _) (junit _ _ _)
  by_cases d : out g ≤ out (i,l)-1
  · exact payWay (one0 u) (by omega) (norm_nonneg _) (H _)
  unfold out rad at d
  by_cases c : g.2 ≤ g.1
  · refine payWay (t:=g.1-2) (L.trans (jdec e g.1 i _ ?_ ?_)) ?_ (norm_nonneg _) (H _)
    all_goals first | omega | (simp only [out,rad]; omega)
  · refine payWay (t:=g.2-2) (R.trans (jdec f g.2 l _ ?_ ?_)) ?_ (norm_nonneg _) (H _)
    all_goals first | omega | (simp only [out,rad]; omega)

theorem pullPart (H : near x b) (e f : Bool) (g : Grid) :
    ‖(tensor (P e) (P f)).op x g‖ * 2^out g ≤ b := by
  rw [small]
  change ‖(tensor (P e) (P f)).run x g‖ ≤ _
  apply sumBound _ _ _ (div_nonneg (nearPos H) (by positivity))
  rintro ⟨i,l⟩ _
  rw [← small]
  change ‖pull e g.1 i * pull f g.2 l * x (i,l)‖ * _ ≤ _
  rw [norm_mul]
  have u : ‖pull e g.1 i * pull f g.2 l‖ ≤ 1 := (tensor (P e) (P f)).unit g (i,l)
  have L : ‖pull e g.1 i * pull f g.2 l‖ ≤ ‖pull e g.1 i‖ := by
    rw [norm_mul]; exact mul_le_of_le_one_right (norm_nonneg _) (punit _ _ _)
  have R : ‖pull e g.1 i * pull f g.2 l‖ ≤ ‖pull f g.2 l‖ := by
    rw [norm_mul]; exact mul_le_of_le_one_left (norm_nonneg _) (punit _ _ _)
  by_cases d : out g = 0
  · exact payWay (one0 u) (by omega) (norm_nonneg _) (H _)
  unfold out rad at d
  by_cases c : g.2 ≤ g.1
  · refine payWay (t:=g.1-2) (L.trans (pdec e g.1 i _ ?_)) ?_ (norm_nonneg _) (H _)
    all_goals first | omega | (simp only [out,rad]; omega)
  · refine payWay (t:=g.2-2) (R.trans (pdec f g.2 l _ ?_)) ?_ (norm_nonneg _) (H _)
    all_goals first | omega | (simp only [out,rad]; omega)

-- The second factor of the product: its second index has already been pulled.
theorem inner (H : near x b) (e f : Bool) (g : Grid) :
    ‖(tensor (J e) (P f)).op x g‖ * 2^(g.2-2) ≤ b := by
  rw [small]
  change ‖(tensor (J e) (P f)).run x g‖ ≤ _
  apply sumBound _ _ _ (div_nonneg (nearPos H) (by positivity))
  rintro ⟨i,l⟩ _
  rw [← small]
  change ‖j e g.1 i * pull f g.2 l * x (i,l)‖ * _ ≤ _
  rw [norm_mul]
  have u : ‖j e g.1 i * pull f g.2 l‖ ≤ 1 := (tensor (J e) (P f)).unit g (i,l)
  have R : ‖j e g.1 i * pull f g.2 l‖ ≤ ‖pull f g.2 l‖ := by
    rw [norm_mul]; exact mul_le_of_le_one_left (norm_nonneg _) (junit _ _ _)
  by_cases d : g.2 < 2
  · exact payWay (one0 u) (by omega) (norm_nonneg _) (H _)
  · exact payWay (t:=g.2-2) (R.trans (pdec f g.2 l _ (by omega))) (by omega) (norm_nonneg _) (H _)

theorem tauEntry (g h : Grid) (l : h ≤ g) :
    ‖convEntry tau g h‖ ≤ dy (cross g h + ((g.1-h.1-3)+(g.2-h.2-3))) := by
  rw [convEntry,ite_eq_left l,norm_mul,norm_pow,normTwo,mul_comm,dy,pow_add]
  exact mul_le_mul_of_nonneg_left (decays (g-h)) (by positivity)

theorem productPart (H : near x b) (e f : Bool) (g : Grid) :
    ‖(convolution tau unit).op ((tensor (J e) (P f)).op x) g‖ * 2^out g ≤ b := by
  let y := (tensor (J e) (P f)).op x
  rw [small]
  change ‖(convolution tau unit).run y g‖ ≤ _
  apply sumBound _ _ _ (div_nonneg (nearPos H) (by positivity))
  rintro ⟨i,l⟩ m
  simp only [convolution,Finset.mem_product,Finset.mem_range] at m
  rw [← small]
  change ‖convEntry tau g (i,l) * y (i,l)‖ * _ ≤ _
  have le : ((i,l):Grid) ≤ g := ⟨by simp; omega,by simp; omega⟩
  by_cases hi : i = g.1
  · subst i
    have z : convEntry tau g (g.1,l) = 0 := by
      rw [convEntry,ite_eq_left le,show g-(g.1,l) = (0,g.2-l) from Prod.ext (Nat.sub_self _) rfl,divX,zero_mul]
    rw [z,zero_mul,norm_zero,zero_mul]
    exact nearPos H
  rw [norm_mul]
  refine payWay (h:=l-2) (tauEntry g _ le) ?_ (norm_nonneg _) (inner H e f (i,l))
  unfold cross
  simp only [out,rad]
  have a : i = 0 ∨ g.1-1 ≤ i*(g.1-i) := by
    rcases Nat.eq_zero_or_pos i with h|h
    · exact Or.inl h
    · exact Or.inr (spreadOut _ _ h (by omega))
  have c : l = 0 ∨ l = g.2 ∨ g.2-1 ≤ l*(g.2-l) := by
    rcases Nat.eq_zero_or_pos l with h|h
    · exact Or.inl h
    · by_cases k : l = g.2
      · exact Or.inr (Or.inl k)
      · exact Or.inr (Or.inr (spreadOut _ _ h (by omega)))
  generalize i*(g.1-i) = A at *
  generalize l*(g.2-l) = B at *
  omega

theorem drift (H : near x b) (e f : Bool) (g : Grid) :
    ‖T tau unit e f x g‖ * 2^out g ≤ b := by
  have A := small.mp (shiftPart H e f g)
  have B := small.mp (pullPart H e f g)
  have C := small.mp (productPart H e f g)
  rw [small]
  change ‖(tensor (J e) (J f)).op x g + (tensor (P e) (P f)).op x g +
    (convolution tau unit).op ((tensor (J e) (P f)).op x) g‖ ≤ _
  exact (Padic.nonarchimedean _ _).trans (max_le
    ((Padic.nonarchimedean _ _).trans (max_le A B)) C)
end
end Local
#print axioms Local.drift
