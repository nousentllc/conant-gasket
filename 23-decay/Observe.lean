import Difference
open Reach Six Mult
namespace Escape
noncomputable section

def rect (x : F) (i j : ℕ) (b : ℝ) := ∀ p q, p ≤ i → q ≤ j → ‖x (p,q)‖ ≤ b
def lineX (x : F) (i j : ℕ) := x (i,j)

theorem uncancel {a c : K} {b : ℝ} (h : ‖a+c‖ ≤ b) (hc : ‖c‖ ≤ b) : ‖a‖ ≤ b := by
  simpa using subB h hc

theorem backward (s : ℕ → K) (n : ℕ) (b : ℝ) (hb : 0 ≤ b)
    (h : ∀ e k, k ≤ n → ‖action e s k‖ ≤ b) : ∀ j ≤ n+1, ‖s j‖ ≤ b := by
  have zero : ‖s 0‖ ≤ b := by
    have E := subB (h true 0 (by omega)) (h false 0 (by omega))
    simpa [action,Finset.sum_range_succ,j] using E
  intro j hj
  induction j using Nat.strong_induction_on with
  | ind j ih =>
    cases j with
    | zero => exact zero
    | succ j =>
      have A := h false j (by omega)
      rw [action,Finset.sum_range_succ,jshift,one_mul,add_comm] at A
      apply uncancel A
      apply sumBound _ _ _ hb
      intro k hk
      rw [norm_mul]
      have := Finset.mem_range.mp hk
      exact (mul_le_of_le_one_left (norm_nonneg _) (junit _ _ _)).trans
        (ih k (by omega) (by omega))

theorem rowExpand (e f : Bool) (x : F) (i j : ℕ) :
    (tensor (J e) (J f)).op x (i,j) =
    (∑ a ∈ Finset.range (i+2), Reach.j e i a * action f (lineX x a) j) :=
  tensorAction true e f x i j

theorem colZero (x : F) (k : ℕ) :
    (convolution tau unit).op x (0,k) = 0 := by
  rw [show (convolution tau unit).op x (0,k) = (convolution tau unit).run x (0,k) by rfl]
  simp [Kernel.run,convolution,convEntry,divX]

theorem readFirst (f : Bool) (x : F) (k : ℕ) :
    op true f x (0,k) - op false f x (0,k) = action f (lineX x 0) k := by
  have pull0 (e : Bool) : (tensor (P e) (P f)).op x (0,k) =
      ∑ j ∈ Finset.range (k+2), pull f k j * x (0,j) := by
    change (tensor (P e) (P f)).run x (0,k) = _
    simp only [Kernel.run,tensor,P,Finset.sum_product]
    have h0 : pull e 0 0 = 1 := by simp [pull,diagP]
    rw [Finset.sum_range_succ,Finset.sum_range_one,localP e 0 1 (by decide),h0]
    simp
  have eq (e : Bool) : op e f x (0,k) =
      (tensor (J e) (J f)).op x (0,k) + (tensor (P e) (P f)).op x (0,k) +
      (convolution tau unit).op ((tensor (J e) (P f)).op x) (0,k) := rfl
  rw [eq,eq,colZero,colZero,pull0,pull0,rowExpand,rowExpand]
  simp [Finset.sum_range_succ,Reach.j]

theorem tensorRect (a : Band) (f : Bool) (x : F) (p q i j : ℕ)
    (b : ℝ) (hb : 0 ≤ b) (h : rect x i j b) (hq : q ≤ j)
    (ha : ∀ l, i < l → a.coeff p l = 0) :
    ‖(tensor a (P f)).op x (p,q)‖ ≤ b := by
  change ‖(tensor a (P f)).run x (p,q)‖ ≤ _
  apply sumBound _ _ _ hb
  rintro ⟨l,m⟩ _
  change ‖a.coeff p l * pull f q m * x (l,m)‖ ≤ b
  by_cases hl : i < l
  · rw [ha l hl,zero_mul,zero_mul,norm_zero]; exact hb
  by_cases hm : q < m
  · rw [localP _ _ _ hm,mul_zero,zero_mul,norm_zero]; exact hb
  rw [norm_mul]
  exact (mul_le_of_le_one_left (norm_nonneg _) ((tensor a (P f)).unit (p,q) (l,m))).trans
    (h l m (by omega) (by omega))

theorem lowerTerms (x : F) (i j k : ℕ) (f : Bool) (b : ℝ) (hb : 0 ≤ b)
    (h : rect x i j b) (hk : k ≤ j) :
    ‖(convolution tau unit).op ((tensor (J false) (P f)).op x) (i,k)‖ ≤ b := by
  let y := (tensor (J false) (P f)).op x
  change ‖(convolution tau unit).run y (i,k)‖ ≤ _
  apply sumBound _ _ _ hb
  rintro ⟨p,q⟩ hpq
  simp only [convolution,Finset.mem_product,Finset.mem_range] at hpq
  change ‖convEntry tau (i,k) (p,q) * y (p,q)‖ ≤ b
  by_cases a : p=i
  · subst p
    have hu : ((i,k) : Grid) - (i,q) = (0,k-q) := Prod.ext (Nat.sub_self i) rfl
    have z : convEntry tau (i,k) (i,q) = 0 := by simp [convEntry,hu,divX]
    rw [z,zero_mul,norm_zero]; exact hb
  rw [norm_mul]
  apply (mul_le_of_le_one_left (norm_nonneg _) ((convolution tau unit).unit (i,k) (p,q))).trans
  exact tensorRect (J false) f x p q i j b hb h (by omega)
    (fun l hl => localJ _ _ _ (by omega))

theorem rowRead (x : F) (i n : ℕ) (b : ℝ) (hb : 0 ≤ b)
    (h : rect x i (n+1) b)
    (ho : ∀ e f, rect (op e f x) n n b) (hi : i ≤ n) :
    rect x (i+1) (n+1) b := by
  intro p q hp hq
  by_cases l : p ≤ i
  · exact h p q l hq
  have : p = i+1 := by omega
  subst p
  apply backward (lineX x (i+1)) n b hb _ q hq
  intro f k hk
  have H := ho false f i k hi hk
  change ‖(tensor (J false) (J f)).op x (i,k) + (tensor (P false) (P f)).op x (i,k) +
      (convolution tau unit).op ((tensor (J false) (P f)).op x) (i,k)‖ ≤ b at H
  have A := uncancel (uncancel H (lowerTerms x i _ k f b hb h (by omega)))
    (tensorRect (P false) f x i k i _ b hb h (by omega) (fun _ ht => localP _ _ _ ht))
  rw [rowExpand,Finset.sum_range_succ,jshift,one_mul,add_comm] at A
  apply uncancel A
  apply sumBound _ _ _ hb
  intro a ha
  have := Finset.mem_range.mp ha
  rw [norm_mul]
  exact (mul_le_of_le_one_left (norm_nonneg _) (junit _ _ _)).trans
    (actionBound _ _ _ _ hb (fun j hj => h a j (by omega) (by omega)))

theorem square (x : F) (n : ℕ) (b : ℝ) (hb : 0 ≤ b)
    (ho : ∀ e f, rect (op e f x) n n b) : rect x (n+1) (n+1) b := by
  have H : ∀ i ≤ n+1, rect x i (n+1) b := by
    intro i hi
    induction i with
    | zero =>
      intro p q hp hq
      have : p=0 := by omega
      subst p
      exact backward (lineX x 0) n b hb (fun f k hk => by
        rw [← readFirst]
        exact subB (ho true f 0 k (by omega) hk) (ho false f 0 k (by omega) hk)) _ hq
    | succ i ih => exact rowRead _ _ _ _ hb (ih (by omega)) ho (by omega)
  exact H _ le_rfl
end
end Escape

namespace Escape
open Reach
noncomputable section

def walk (x : F) : List (Bool × Bool) → F
  | [] => x
  | d::w => walk (op d.1 d.2 x) w

theorem detect (x : F) (n : ℕ) (b : ℝ) (hb : 0 ≤ b)
    (h : ∀ w, List.length w = n → ‖walk x w (0,0)‖ ≤ b) :
    rect x n n b := by
  induction n generalizing x with
  | zero =>
    intro p q hp hq
    rw [show p=0 by omega,show q=0 by omega]
    exact h [] rfl
  | succ n ih =>
    apply square _ _ _ hb
    intro e f
    exact ih _ (fun w hw => h ((e,f)::w) (by simp [hw]))

theorem witness (x : F) (n i j : ℕ) (hi : i ≤ n) (hj : j ≤ n) :
    ∃ w, List.length w = n ∧ ‖x (i,j)‖ ≤ ‖walk x w (0,0)‖ := by
  induction n generalizing x i j with
  | zero =>
    rw [show i=0 by omega,show j=0 by omega]
    exact ⟨[],rfl,le_rfl⟩
  | succ n ih =>
    classical
    let boxN := (Finset.univ : Finset (Bool × Bool)) ×ˢ Finset.range (n+1) ×ˢ Finset.range (n+1)
    have hn : boxN.Nonempty := ⟨((true,true),0,0),by simp [boxN]⟩
    let score := fun u : (Bool × Bool) × ℕ × ℕ => ‖op u.1.1 u.1.2 x u.2‖
    obtain ⟨⟨⟨e,f⟩,p,q⟩,hm,hmx⟩ := Finset.exists_max_image boxN score hn
    simp only [boxN,Finset.mem_product,Finset.mem_range] at hm
    obtain ⟨w,hw,hw'⟩ := ih (op e f x) p q (by omega) (by omega)
    refine ⟨(e,f)::w,by simp [hw],?_⟩
    exact le_trans (square x n _ (norm_nonneg _) (fun a b r s hr hs =>
      hmx ((a,b),r,s) (by simp [boxN];omega)) i j hi hj) hw'
end
end Escape
