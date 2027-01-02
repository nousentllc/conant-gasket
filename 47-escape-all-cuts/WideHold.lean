import WideLine

/-!
# Theorem 8.23(a): a fixed share of all continuations keeps the size

`hits q δ n x` counts the words of `n` digit pairs after which the state is larger than `δ`.
-/

open Reach CutNorm
open Six hiding pair digit
namespace Wide
noncomputable section
open Classical in
def live (q : ℕ) (δ : ℝ) (x : F) (w : Word) : ℝ := if δ < ‖walk q x w‖ then 1 else 0

/-- Sum over all words of `n` digit pairs below `b`. -/
def sumW (b : ℕ) : ℕ → (Word → ℝ) → ℝ
  | 0,φ => φ []
  | n+1,φ => ∑ e ∈ Finset.range b, ∑ f ∈ Finset.range b, sumW b n fun w => φ ((e,f)::w)

variable {b : ℕ}
theorem sumMono (n : ℕ) (φ ψ : Word → ℝ) (h : ∀ w, w.length = n → Below b w → φ w ≤ ψ w) : sumW b n φ ≤ sumW b n ψ := by
  induction n generalizing φ ψ with
  | zero => exact h [] rfl (by simp [Below])
  | succ n ih =>
    refine Finset.sum_le_sum fun e he => Finset.sum_le_sum fun f hf => ih _ _ fun w hw hb => h _ (by simp [hw]) ?_
    intro d hd
    rcases List.mem_cons.mp hd with rfl|hd
    · exact ⟨Finset.mem_range.mp he,Finset.mem_range.mp hf⟩
    · exact hb d hd
theorem sumMul (n : ℕ) (c : ℝ) (φ : Word → ℝ) : sumW b n (fun w => c*φ w) = c*sumW b n φ := by
  induction n generalizing φ with
  | zero => rfl
  | succ n ih => simp only [sumW,ih,Finset.mul_sum]
theorem sumConst (n : ℕ) (c : ℝ) : sumW b n (fun _ => c) = ((b:ℝ)^2)^n*c := by
  induction n with
  | zero => simp [sumW]
  | succ n ih =>
    simp only [sumW,ih,Finset.sum_const,Finset.card_range,nsmul_eq_mul]; ring
theorem sumSum {α : Type} (n : ℕ) (s : Finset α) (φ : α → Word → ℝ) :
    sumW b n (fun w => ∑ i ∈ s, φ i w) = ∑ i ∈ s, sumW b n (φ i) := by
  induction n generalizing φ with
  | zero => rfl
  | succ n ih =>
    simp only [sumW,ih]
    rw [Finset.sum_congr rfl fun e _ => Finset.sum_comm]
    exact Finset.sum_comm
theorem sumAppend (m n : ℕ) (φ : Word → ℝ) : sumW b (m+n) φ = sumW b m fun u => sumW b n fun v => φ (u++v) := by
  induction m generalizing φ with
  | zero => rw [Nat.zero_add]; rfl
  | succ m ih =>
    rw [Nat.succ_add]
    simp only [sumW,ih]; rfl
theorem sumSwap (m n : ℕ) (φ : Word → Word → ℝ) :
    sumW b m (fun u => sumW b n fun v => φ u v) = sumW b n fun v => sumW b m fun u => φ u v := by
  induction m generalizing φ with
  | zero => rfl
  | succ m ih => simp only [sumW,ih,sumSum]
theorem sumNonneg (n : ℕ) (φ : Word → ℝ) (h : ∀ w, 0 ≤ φ w) : 0 ≤ sumW b n φ := by
  have := sumMono (b:=b) n (fun _ => 0) φ fun w _ _ => h w
  rwa [sumConst,mul_zero] at this
theorem sumOne (n : ℕ) (φ : Word → ℝ) (h : ∀ w, 0 ≤ φ w) (w : Word) (hw : w.length = n) (hb : Below b w) :
    φ w ≤ sumW b n φ := by
  induction n generalizing φ w with
  | zero => rw [List.length_eq_zero_iff.mp hw]; exact le_rfl
  | succ n ih =>
    obtain ⟨d,w,rfl⟩ := List.exists_cons_of_length_eq_add_one hw
    have hd := hb d (by simp)
    refine (ih (fun u => φ (d::u)) (fun _ => h _) w (by simpa using hw) fun x hx => hb x (by simp [hx])).trans ?_
    refine le_trans ?_ (Finset.single_le_sum (f:=fun e => ∑ f ∈ Finset.range b, sumW b n fun w => φ ((e,f)::w))
      (fun e _ => Finset.sum_nonneg fun f _ => sumNonneg n _ fun _ => h _) (Finset.mem_range.mpr hd.1))
    exact Finset.single_le_sum (f:=fun f => sumW b n fun w => φ ((d.1,f)::w)) (fun f _ => sumNonneg n _ fun _ => h _)
      (Finset.mem_range.mpr hd.2)

def hits (q : ℕ) (δ : ℝ) (n : ℕ) (x : F) : ℝ := sumW (4*q+2) n (live q δ x)
/-- After any number of levels at least the share `c` of all words leaves the state above `δ`. -/
def Hold (q : ℕ) (δ c : ℝ) (x : F) := ∀ n, c*((((4*q+2 : ℕ):ℝ))^2)^n ≤ hits q δ n x

theorem live0 (q : ℕ) (δ : ℝ) (x : F) (w : Word) : 0 ≤ live q δ x w := by unfold live; split <;> norm_num
theorem live1 (q : ℕ) (δ : ℝ) (x : F) (w : Word) : live q δ x w ≤ 1 := by unfold live; split <;> norm_num
theorem liveLess (q : ℕ) (δ : ℝ) (x : F) (u v : Word) : live q δ x (u++v) ≤ live q δ x u := by
  unfold live
  by_cases h : δ < ‖walk q x (u++v)‖
  · rw [ite_eq_left h,ite_eq_left]
    rw [join] at h; exact h.trans_le (walkNorm q v _)
  · rw [ite_eq_right h]; split <;> norm_num

variable {q : ℕ} {δ c : ℝ} {x : F}
theorem Hold.now (h : Hold q δ c x) (hc : 0 < c) : δ < ‖x‖ ∧ c ≤ 1 := by
  have := h 0
  rw [pow_zero,mul_one] at this
  change c ≤ live q δ x [] at this
  constructor
  · by_contra no
    rw [live,ite_eq_right (by exact no)] at this; linarith
  · exact this.trans (live1 _ _ _ _)
theorem Hold.weaken {c' δ' : ℝ} (h : Hold q δ c x) (hc : c' ≤ c) (hd : δ' ≤ δ) : Hold q δ' c' x := by
  intro n
  refine (mul_le_mul_of_nonneg_right hc (by positivity)).trans ((h n).trans (sumMono n _ _ fun w _ _ => ?_))
  unfold live
  by_cases g : δ < ‖walk q x w‖
  · rw [ite_eq_left g,ite_eq_left (hd.trans_lt g)]
  · rw [ite_eq_right g]; split <;> norm_num

theorem holdPool (L : ℕ) (h : ∀ v : Word, ∃ w : Word, w.length = L ∧ Below (4*q+2) w ∧ δ < ‖walk q (walk q x w) v‖) :
    Hold q δ ((((4*q+2 : ℕ):ℝ)^2)^L)⁻¹ x := by
  intro n
  have pos : 0 < (((4*q+2 : ℕ):ℝ)^2)^L := by positivity
  have up : hits q δ (n+L) x ≤ (((4*q+2 : ℕ):ℝ)^2)^L * hits q δ n x := by
    rw [hits,sumAppend,hits,← sumMul]
    refine sumMono n _ _ fun u _ _ => ?_
    have := sumMono (b:=4*q+2) L (fun v => live q δ x (u++v)) (fun _ => live q δ x u) fun v _ _ => liveLess q δ x u v
    rwa [sumConst] at this
  have low : (((4*q+2 : ℕ):ℝ)^2)^n ≤ hits q δ (n+L) x := by
    rw [hits,Nat.add_comm n L,sumAppend,sumSwap]
    have := sumMono (b:=4*q+2) n (fun _ => 1) (fun v => sumW (4*q+2) L fun u => live q δ x (u++v)) fun v _ _ => by
      obtain ⟨w,hw,hb,g⟩ := h v
      refine le_trans ?_ (sumOne L _ (fun _ => live0 _ _ _ _) w hw hb)
      rw [live,join,ite_eq_left g]
    rwa [sumConst,mul_one] at this
  rw [inv_mul_le_iff₀ pos]
  exact low.trans up

theorem hitsStep (q : ℕ) (δ : ℝ) (n : ℕ) (x : F) : hits q δ (n+1) x =
    ∑ e ∈ Finset.range (4*q+2), ∑ f ∈ Finset.range (4*q+2), hits q δ n (T q e f x) := rfl

theorem holdAll (hc : 0 < c) (h : ∀ e < 4*q+2, ∀ f < 4*q+2, Hold q δ c (T q e f x)) : Hold q δ c x := by
  intro n
  cases n with
  | zero =>
    have g := (h 0 (by omega) 0 (by omega)).now hc
    rw [pow_zero,mul_one]
    change c ≤ live q δ x []
    rw [live,ite_eq_left (show δ < ‖walk q x []‖ from g.1.trans_le (concrete _ _ _ _))]; exact g.2
  | succ n =>
    rw [hitsStep]
    have := Finset.sum_le_sum fun e (he : e ∈ Finset.range (4*q+2)) => Finset.sum_le_sum fun f (hf : f ∈ Finset.range (4*q+2)) =>
      h e (Finset.mem_range.mp he) f (Finset.mem_range.mp hf) n
    refine le_trans (le_of_eq ?_) this
    simp only [Finset.sum_const,Finset.card_range,nsmul_eq_mul]; ring

/-- One digit along the line is prescribed, the other is free. -/
theorem holdLine (row : Bool) (d : ℕ) (hd : d < 4*q+2) (hc : 0 < c)
    (h : ∀ o < 4*q+2, Hold q δ c (T q (if row then o else d) (if row then d else o) x)) : Hold q δ (c/((4*q+2 : ℕ):ℝ)) x := by
  have b1 : (1:ℝ) ≤ ((4*q+2 : ℕ):ℝ) := by exact_mod_cast (by omega : 1 ≤ 4*q+2)
  have b0 : (0:ℝ) < ((4*q+2 : ℕ):ℝ) := by linarith
  have nn : ∀ n e f, 0 ≤ hits q δ n (T q e f x) := fun n e f => sumNonneg n _ fun _ => live0 _ _ _ _
  intro n
  cases n with
  | zero =>
    have g := (h 0 (by omega)).now hc
    rw [pow_zero,mul_one]
    change _ ≤ live q δ x []
    rw [live,ite_eq_left (show δ < ‖walk q x []‖ from g.1.trans_le (concrete _ _ _ _))]
    exact (div_le_self hc.le b1).trans g.2
  | succ n =>
    rw [hitsStep]
    have key : ∑ o ∈ Finset.range (4*q+2), hits q δ n (T q (if row then o else d) (if row then d else o) x) ≤
        ∑ e ∈ Finset.range (4*q+2), ∑ f ∈ Finset.range (4*q+2), hits q δ n (T q e f x) := by
      cases row
      · exact Finset.single_le_sum (f:=fun e => ∑ f ∈ Finset.range (4*q+2), hits q δ n (T q e f x))
          (fun e _ => Finset.sum_nonneg fun f _ => nn n e f) (Finset.mem_range.mpr hd)
      · exact Finset.sum_le_sum fun o _ => Finset.single_le_sum (f:=fun f => hits q δ n (T q o f x))
          (fun f _ => nn n o f) (Finset.mem_range.mpr hd)
    refine le_trans (le_of_eq ?_) ((Finset.sum_le_sum fun o ho => h o (Finset.mem_range.mp ho) n).trans key)
    simp only [Finset.sum_const,Finset.card_range,nsmul_eq_mul]
    field_simp
    ring
end
end Wide
