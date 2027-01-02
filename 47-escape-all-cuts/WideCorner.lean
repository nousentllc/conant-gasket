import CutLine

/-!
# The corner lemma for `b = 4q+2`

Some word of `n` digit pairs from `{0,1}²` brings any coefficient with indices at most `n` to the
constant term without loss. Adapted from `23-decay/Observe.lean` (`b = 2`).
-/

open Reach CutNorm
open Six hiding pair digit
namespace Wide
noncomputable section

abbrev T := CutNorm.T

theorem subB {a b : K} {c : ℝ} (ha : ‖a‖ ≤ c) (hb : ‖b‖ ≤ c) : ‖a-b‖ ≤ c := by
  rw [sub_eq_add_neg]
  exact (Padic.nonarchimedean _ _).trans (max_le ha (by simpa))
theorem addB {a b : K} {c : ℝ} (ha : ‖a‖ ≤ c) (hb : ‖b‖ ≤ c) : ‖a+b‖ ≤ c :=
  (Padic.nonarchimedean _ _).trans (max_le ha hb)
theorem uncancel {a c : K} {b : ℝ} (h : ‖a+c‖ ≤ b) (hc : ‖c‖ ≤ b) : ‖a‖ ≤ b := by
  simpa using subB h hc

/-! ### Entries -/
def jn (q e a k : ℕ) : ℕ := AllCuts.J q e (CutOps.ht q) (CutOps.et e) a k
def sn (q e a k : ℕ) : ℕ := AllCuts.S q e (CutOps.ht q) (CutOps.et e) a k
theorem jEnt (q e a k : ℕ) : (jRow q e).ent a k = (jn q e a k : K) := CutOps.matrixJ q e a k
theorem sEnt (q e a k : ℕ) : (sRow q e).ent a k = (sn q e a k : K) := CutOps.matrixS q e a k
theorem jUnit (q e a k : ℕ) : ‖(jRow q e).ent a k‖ ≤ 1 := (jRow q e).unit a k
theorem sUnit (q e a k : ℕ) : ‖(sRow q e).ent a k‖ ≤ 1 := (sRow q e).unit a k
theorem jStop (q e a k : ℕ) (h : a+1 < k) : (jRow q e).ent a k = 0 := by
  rw [jEnt,jn,AllCuts.band _ _ _ _ _ _ h,Nat.cast_zero]
theorem sStop (q e a k : ℕ) (h : a < k) : (sRow q e).ent a k = 0 := by
  rw [sEnt,sn,AllCuts.S,ite_eq_right (by omega),Nat.cast_zero]
theorem oddUnit {n : ℕ} (h : n % 2 = 1) : ‖(n:K)‖ = 1 :=
  Padic.norm_natCast_eq_one_iff.mpr (Nat.prime_two.coprime_iff_not_dvd.mpr (by omega))
theorem jTop (q e a : ℕ) : ‖(jRow q e).ent a (a+1)‖ = 1 := by
  rw [jEnt]; exact oddUnit (AllCuts.superOdd _ _ _ _ _)
theorem jFirst (q e : ℕ) : (jRow q e).ent 0 0 = (e : K) := by
  rw [jEnt]; simp [jn,AllCuts.J,AllCuts.raw,AllCuts.E,AllCuts.wt]
theorem jSecond (q e : ℕ) : (jRow q e).ent 0 1 = (4*q+1 : ℕ) := by
  rw [jEnt,jn,AllCuts.superdiag]; simp
theorem sFirst (q e : ℕ) : (sRow q e).ent 0 0 = 1 := by
  rw [sEnt]; simp [sn,AllCuts.S,AllCuts.powE,AllCuts.E,AllCuts.wt]

/-! ### One line read backwards -/
abbrev act := CutLine.action
theorem actB (q e : ℕ) (u : ℕ → K) (k : ℕ) (b : ℝ) (hb : 0 ≤ b) (h : ∀ i, i ≤ k+1 → ‖u i‖ ≤ b) :
    ‖act q e u k‖ ≤ b := CutLine.actionBound q e u k b hb h

theorem backward (q : ℕ) (s : ℕ → K) (n : ℕ) (b : ℝ) (hb : 0 ≤ b)
    (h : ∀ e ≤ 1, ∀ k ≤ n, ‖act q e s k‖ ≤ b) : ∀ j ≤ n+1, ‖s j‖ ≤ b := by
  have zero : ‖s 0‖ ≤ b := by
    have E := subB (h 1 le_rfl 0 (by omega)) (h 0 (by omega) 0 (by omega))
    simpa [act,CutLine.action,Finset.sum_range_succ,jFirst,jSecond] using E
  intro j hj
  induction j using Nat.strong_induction_on with
  | ind j ih =>
    cases j with
    | zero => exact zero
    | succ j =>
      have A := h 0 (by omega) j (by omega)
      rw [act,CutLine.action,Finset.sum_range_succ,add_comm] at A
      have B := uncancel A (sumBound _ _ _ hb fun k hk => by
        rw [norm_mul]
        have := Finset.mem_range.mp hk
        exact (mul_le_of_le_one_left (norm_nonneg _) (jUnit _ _ _ _)).trans (ih k (by omega) (by omega)))
      rwa [norm_mul,jTop,one_mul] at B

/-! ### The square -/
def rect (x : F) (i j : ℕ) (b : ℝ) := ∀ p q, p ≤ i → q ≤ j → ‖x (p,q)‖ ≤ b
def JJ (q e f : ℕ) : F →L[K] F := (pair (jRow q e) (jRow q f)).op
def SS (q e f : ℕ) : F →L[K] F := (pair (sRow q e) (sRow q f)).op
def JS (q e f : ℕ) : F →L[K] F := (pair (jRow q e) (sRow q f)).op
def C (q : ℕ) : F →L[K] F := (convolution (Cut.tau q) (Cut.unit q)).op
theorem split (q e f : ℕ) (x : F) : T q e f x = JJ q e f x + SS q e f x + C q (JS q e f x) := rfl

theorem rowExpand (q e f : ℕ) (x : F) (i j : ℕ) :
    JJ q e f x (i,j) = ∑ a ∈ Finset.range (i+2), (jRow q e).ent i a * act q f (fun k => x (a,k)) j :=
  CutLine.tensorAction true q e f x i j

theorem colZero (q : ℕ) (x : F) (k : ℕ) : C q x (0,k) = 0 := by
  change (convolution (Cut.tau q) (Cut.unit q)).run x (0,k) = 0
  simp [Kernel.run,convolution,convEntry,Cut.divX]

theorem readFirst (q f : ℕ) (x : F) (k : ℕ) :
    T q 1 f x (0,k) - T q 0 f x (0,k) = act q f (fun j => x (0,j)) k := by
  have pull0 (e : ℕ) : SS q e f x (0,k) = ∑ j ∈ Finset.range (k+2), (sRow q f).ent k j * x (0,j) := by
    change (pair (sRow q e) (sRow q f)).run x (0,k) = _
    simp only [Kernel.run,pair,Finset.sum_product]
    rw [Finset.sum_range_succ,Finset.sum_range_one,sStop q e 0 1 (by decide),sFirst]
    simp
  have eq (e : ℕ) : T q e f x (0,k) = JJ q e f x (0,k) + SS q e f x (0,k) + C q (JS q e f x) (0,k) := rfl
  rw [eq,eq,colZero,colZero,pull0,pull0,rowExpand,rowExpand]
  simp only [Finset.sum_range_succ,Finset.sum_range_zero,jFirst,jSecond]
  push_cast; ring

theorem tensorRect {m : Ink.Mat} (a : Rows m) (q f : ℕ) (x : F) (p r i j : ℕ)
    (b : ℝ) (hb : 0 ≤ b) (h : rect x i j b) (hq : r ≤ j) (ha : ∀ l, i < l → a.ent p l = 0) :
    ‖(pair a (sRow q f)).op x (p,r)‖ ≤ b := by
  change ‖(pair a (sRow q f)).run x (p,r)‖ ≤ _
  apply sumBound _ _ _ hb
  rintro ⟨l,m⟩ _
  change ‖a.ent p l * (sRow q f).ent r m * x (l,m)‖ ≤ b
  by_cases hl : i < l
  · rw [ha l hl,zero_mul,zero_mul,norm_zero]; exact hb
  by_cases hm : r < m
  · rw [sStop _ _ _ _ hm,mul_zero,zero_mul,norm_zero]; exact hb
  rw [norm_mul]
  exact (mul_le_of_le_one_left (norm_nonneg _) ((pair a (sRow q f)).unit (p,r) (l,m))).trans
    (h l m (by omega) (by omega))

theorem lowerTerms (q : ℕ) (x : F) (i j k f : ℕ) (b : ℝ) (hb : 0 ≤ b)
    (h : rect x i j b) (hk : k ≤ j) : ‖C q (JS q 0 f x) (i,k)‖ ≤ b := by
  let y := JS q 0 f x
  change ‖(convolution (Cut.tau q) (Cut.unit q)).run y (i,k)‖ ≤ _
  apply sumBound _ _ _ hb
  rintro ⟨p,r⟩ hpq
  simp only [convolution,Finset.mem_product,Finset.mem_range] at hpq
  change ‖convEntry (Cut.tau q) (i,k) (p,r) * y (p,r)‖ ≤ b
  by_cases a : p=i
  · subst p
    have hu : ((i,k) : Grid) - (i,r) = (0,k-r) := Prod.ext (Nat.sub_self i) rfl
    have z : convEntry (Cut.tau q) (i,k) (i,r) = 0 := by simp [convEntry,hu,Cut.divX]
    rw [z,zero_mul,norm_zero]; exact hb
  rw [norm_mul]
  apply (mul_le_of_le_one_left (norm_nonneg _) ((convolution (Cut.tau q) (Cut.unit q)).unit (i,k) (p,r))).trans
  exact tensorRect (jRow q 0) q f x p r i j b hb h (by omega) (fun l hl => jStop _ _ _ _ (by omega))

theorem rowRead (q : ℕ) (x : F) (i n : ℕ) (b : ℝ) (hb : 0 ≤ b) (h : rect x i (n+1) b)
    (ho : ∀ e ≤ 1, ∀ f ≤ 1, rect (T q e f x) n n b) (hi : i ≤ n) : rect x (i+1) (n+1) b := by
  intro p r hp hr
  by_cases l : p ≤ i
  · exact h p r l hr
  have : p = i+1 := by omega
  subst p
  apply backward q (fun k => x (i+1,k)) n b hb _ r hr
  intro f hf k hk
  have H := ho 0 (by omega) f hf i k hi hk
  rw [split] at H
  change ‖JJ q 0 f x (i,k) + SS q 0 f x (i,k) + C q (JS q 0 f x) (i,k)‖ ≤ b at H
  have A := uncancel (uncancel H (lowerTerms q x i _ k f b hb h (by omega)))
    (tensorRect (sRow q 0) q f x i k i _ b hb h (by omega) (fun _ ht => sStop _ _ _ _ ht))
  rw [rowExpand,Finset.sum_range_succ,add_comm] at A
  have B := uncancel A (sumBound _ _ _ hb fun a ha => by
    have := Finset.mem_range.mp ha
    rw [norm_mul]
    exact (mul_le_of_le_one_left (norm_nonneg _) (jUnit _ _ _ _)).trans
      (actB _ _ _ _ _ hb (fun j hj => h a j (by omega) (by omega))))
  rwa [norm_mul,jTop,one_mul] at B

theorem square (q : ℕ) (x : F) (n : ℕ) (b : ℝ) (hb : 0 ≤ b)
    (ho : ∀ e ≤ 1, ∀ f ≤ 1, rect (T q e f x) n n b) : rect x (n+1) (n+1) b := by
  have H : ∀ i ≤ n+1, rect x i (n+1) b := by
    intro i hi
    induction i with
    | zero =>
      intro p r hp hr
      have : p=0 := by omega
      subst p
      exact backward q (fun k => x (0,k)) n b hb (fun f hf k hk => by
        rw [← readFirst]
        exact subB (ho 1 le_rfl f hf 0 k (by omega) hk) (ho 0 (by omega) f hf 0 k (by omega) hk)) _ hr
    | succ i ih => exact rowRead q _ _ _ _ hb (ih (by omega)) ho (by omega)
  exact H _ le_rfl

/-! ### Words -/
abbrev Word := List (ℕ × ℕ)
def walk (q : ℕ) (x : F) : Word → F
  | [] => x
  | d::w => walk q (T q d.1 d.2 x) w
theorem join (q : ℕ) (u v : Word) (x : F) : walk q x (u++v) = walk q (walk q x u) v := by
  induction u generalizing x with
  | nil => rfl
  | cons d w ih => exact ih (T q d.1 d.2 x)
theorem walkNorm (q : ℕ) (w : Word) (x : F) : ‖walk q x w‖ ≤ ‖x‖ := by
  induction w generalizing x with
  | nil => exact le_rfl
  | cons d w ih => exact (ih _).trans (concrete _ _ _ _)
def post (q : ℕ) : Word → F →L[K] F
  | [] => ContinuousLinearMap.id K F
  | d::w => (post q w).comp (T q d.1 d.2)
theorem postWalk (q : ℕ) (w : Word) (x : F) : post q w x = walk q x w := by
  induction w generalizing x with
  | nil => rfl
  | cons d w ih => exact ih (T q d.1 d.2 x)

/-- Words with all digits below `m`. -/
def Below (m : ℕ) (w : Word) := ∀ d ∈ w, d.1 < m ∧ d.2 < m

theorem witness (q : ℕ) (x : F) (n i j : ℕ) (hi : i ≤ n) (hj : j ≤ n) :
    ∃ w, w.length = n ∧ Below 2 w ∧ ‖x (i,j)‖ ≤ ‖walk q x w (0,0)‖ := by
  by_contra! bad
  have key : ∀ (n : ℕ) (x : F) (b : ℝ), 0 ≤ b → (∀ w, w.length = n → Below 2 w → ‖walk q x w (0,0)‖ ≤ b) →
      rect x n n b := by
    intro n
    induction n with
    | zero =>
      intro x b _ h p r hp hr
      rw [show p=0 by omega,show r=0 by omega]
      exact h [] rfl (by simp [Below])
    | succ n ih =>
      intro x b hb h
      apply square q _ _ _ hb
      intro e he f hf
      exact ih _ b hb fun w hw hd => h ((e,f)::w) (by simp [hw]) (by
        intro d hm
        rcases List.mem_cons.mp hm with rfl | hm
        · exact ⟨by simp only; omega,by simp only; omega⟩
        · exact hd d hm)
  have pos : 0 < ‖x (i,j)‖ := by
    obtain ⟨w,hw,hd⟩ : ∃ w : Word, w.length = n ∧ Below 2 w :=
      ⟨List.replicate n (0,0),by simp,by intro d hd; rw [List.eq_of_mem_replicate hd]; decide⟩
    exact (norm_nonneg _).trans_lt (bad w hw hd)
  -- finitely many words: take the largest value below ‖x (i,j)‖
  let box : Finset Word := (Finset.univ : Finset (Fin n → Fin 2 × Fin 2)).image
    fun g => List.ofFn fun k => ((g k).1.val,(g k).2.val)
  have mem : ∀ w : Word, w.length = n → Below 2 w → w ∈ box := by
    intro w hw hd
    subst hw
    refine Finset.mem_image.mpr ⟨fun k => (⟨(w.get k).1,(hd _ (List.get_mem _ _)).1⟩,
      ⟨(w.get k).2,(hd _ (List.get_mem _ _)).2⟩),Finset.mem_univ _,?_⟩
    exact List.ofFn_get w
  have len : ∀ w ∈ box, w.length = n ∧ Below 2 w := by
    intro w hw
    obtain ⟨g,_,rfl⟩ := Finset.mem_image.mp hw
    refine ⟨by simp,?_⟩
    intro d hd
    obtain ⟨k,rfl⟩ := List.mem_ofFn.mp hd
    exact ⟨(g k).1.isLt,(g k).2.isLt⟩
  have ne : box.Nonempty := ⟨_,mem (List.replicate n (0,0)) (by simp)
    (by intro d hd; rw [List.eq_of_mem_replicate hd]; decide)⟩
  obtain ⟨w,hw,top⟩ := Finset.exists_max_image box (fun w => ‖walk q x w (0,0)‖) ne
  have := key n x _ (norm_nonneg (walk q x w (0,0))) (fun u hu hd => top u (mem u hu hd)) i j hi hj
  exact (this.trans_lt (bad w (len w hw).1 (len w hw).2)).false
end
end Wide
