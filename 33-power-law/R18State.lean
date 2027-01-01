import R18Cut
open Reach Escape Page Ink MeasureTheory FloorBound Ladder Fast Six ReachBudget Mult
namespace R18
noncomputable section
set_option maxHeartbeats 1600000
abbrev X (u : Address) := walk Page.blank u

theorem down {n m : ℕ} (h : n ≤ m) : dy m ≤ dy n :=
  pow_le_pow_of_le_one (by norm_num) (by norm_num) h

theorem penBound (u : Address) (k : Grid) (t : ℕ)
    (h : price k.1 k.2 + t ≤ wt k) : ‖X u k‖ ≤ dy t := by
  have r : records (X u) (pArr (sums u)) (rArr (sums u)) := allRecords Formal.substitution u
  rw [r]
  apply (Padic.nonarchimedean _ _).trans
  apply max_le
  · exact divScaled t _ _ (by rw [Nat.sub_eq_zero_of_le (by omega : t ≤ wt k),pow_zero]; exact one_dvd _)
  apply sumBound _ _ _ (dypos _).le
  intro i hi
  have hi' : i ≤ k := by
    obtain ⟨a,b⟩ := Finset.mem_product.mp hi
    exact ⟨Nat.le_of_lt_succ (Finset.mem_range.mp a),Nat.le_of_lt_succ (Finset.mem_range.mp b)⟩
  let m := price (k-i).1 (k-i).2
  have ml : m ≤ price k.1 k.2 := priceMono _ _ _ _ (Nat.sub_le _ _) (Nat.sub_le _ _)
  have eq : tau (k-i) = coeff (k-i) * 2^wt (k-i) := rfl
  rw [convEntry,ite_eq_left hi',eq,Page.scaled]
  simp only [norm_mul,norm_pow,normTwo]
  let z := rArr (sums u) i
  have q : ‖coeff (k-i)‖ * ‖(z:K)‖ ≤ (2:ℝ)^m :=
    (mul_le_of_le_one_right (norm_nonneg _) (Padic.norm_int_le_one _)).trans (rawTau _ _)
  calc
    _ = ‖coeff (k-i)‖ * ‖(z:K)‖ * dy (wt k) := by
      unfold dy
      rw [← splitWt k i hi',pow_add,pow_add]
      unfold z
      ring
    _ ≤ (2:ℝ)^m * dy (m+t) := mul_le_mul q (down (by omega)) (dypos _).le (by positivity)
    _ = dy t := by unfold dy; rw [pow_add,← mul_assoc,← mul_pow]; norm_num

def Tail (x : F) (v s : ℕ) := ∀ k, ‖x k‖ ≤ dy (v + (rad k - 3 - s))
theorem widthBound (u : Address) (v : ℕ) (e : ‖X u‖ = dy v)
    (d : v ≤ (u.length+1)*(u.length+1)+(u.length+1)) :
    Tail (X u) v (6*(u.length+1)) := by
  intro k
  by_cases h : 6*(u.length+1)+3 ≤ rad k
  · exact penBound u k _ (cutoff k _ _ (by omega) d h)
  rw [show rad k-3-6*(u.length+1)=0 by omega,Nat.add_zero]
  exact (coord _ _).trans e.le

theorem tighten (a : K) (n : ℕ) (h : ‖a‖ < dy n) : ‖a‖ ≤ dy (n+1) := by
  have e (i : ℕ) : dy i = (↑(2:ℕ):ℝ)^(-(i:ℤ)) := by
    simp [dy,zpow_neg,inv_pow]
  rw [e] at h ⊢
  rw [show -((↑(n+1:ℕ)):ℤ) = -(n:ℤ)-1 by omega]
  exact (Padic.norm_lt_pow_iff_norm_le_pow_sub_one _ _).mp h

theorem strictDy (n : ℕ) : dy (n+1) < dy n := by
  have p := dypos n
  unfold dy at *
  rw [pow_succ]; linarith

theorem depthTest (u : Address) : ¬ ‖X u‖ ≤ dy (u.length + u.length*u.length + 1) := by
  intro h
  have t := (coord (X u) (0,0)).trans h
  rw [X,Formal.counts,normIff] at t
  have a := (Int.le_of_dvd (show 0 < countP u by have := Ink.positive u; omega) t).trans (countBound u)
  rw [pow_succ] at a
  have e : (0:ℤ) < 2^(u.length+u.length*u.length) := by positivity
  linarith

theorem existsVal (u : Address) : ∃ n : ℕ, ¬ ‖X u‖ ≤ dy (n+1) :=
  ⟨_,depthTest u⟩
open Classical in
def val (u : Address) := Nat.find (existsVal u)
theorem depth (u : Address) : val u ≤ (u.length+1)^2+(u.length+1) := by
  classical
  exact (Nat.find_min' (existsVal u) (depthTest u)).trans (by nlinarith)
theorem value (u : Address) : ‖X u‖ = dy (val u) := by
  classical
  have a : ¬ ‖X u‖ ≤ dy (val u+1) := Nat.find_spec (existsVal u)
  apply le_antisymm
  · by_cases b : val u = 0
    · rw [b,dy,pow_zero]
      exact (walkNorm u Page.blank).trans (by
        apply (bound _ _ (by norm_num)).mpr
        intro k
        change ‖Page.init k + tau k‖ ≤ _
        apply (Padic.nonarchimedean _ _).trans
        refine max_le ?_ ((coord tau k).trans Mult.unit)
        unfold Page.init
        split <;> simp)
    · have h : ¬ ¬ ‖X u‖ ≤ dy (val u-1+1) :=
        Nat.find_min (existsVal u) (show val u-1 < val u by omega)
      rwa [Nat.sub_add_cancel (by omega : 1 ≤ val u),not_not] at h
  · by_contra! h
    exact a ((bound _ _ (dypos _).le).mpr fun i => tighten _ _ ((coord _ _).trans_lt h))

theorem width (u : Address) : Tail (X u) (val u) (6*(u.length+1)) :=
  widthBound _ _ (value u) (by simpa [pow_two] using depth u)

theorem peak (u : Address) : ∃ i, ‖X u i‖ = dy (val u) ∧ rad i ≤ 6*(u.length+1)+3 := by
  have h : ¬ ∀ i, ‖X u i‖ ≤ dy (val u+1) := fun b =>
    (strictDy _).not_ge ((value u).symm.le.trans ((bound _ _ (dypos _).le).mpr b))
  obtain ⟨i,b⟩ := not_forall.mp h
  exact ⟨i,le_antisymm ((coord _ _).trans (value u).le) (le_of_not_gt (fun a => b (tighten _ _ a))),
    by by_contra! g; exact b ((width u i).trans (down (by omega)))⟩

theorem shell (x : F) (a : Grid) (t : topAt 26 x a) (i : Grid) :
    ‖x i‖ ≤ 2^(rad i)*max ‖x a‖ (cap 26 x) := by
  rcases i with ⟨i,j⟩
  by_cases b : rad (i,j) ≤ 26
  · exact (t.2 _ b).trans ((le_max_left _ _).trans
      (le_mul_of_one_le_left (le_max_of_le_left (norm_nonneg _)) (one_le_pow₀ (by norm_num))))
  apply le_trans _ (mul_le_mul_of_nonneg_left (le_max_right _ _) (by positivity))
  have l := (least 26 x).2
  have p := (least 26 x).1
  change ¬max i j ≤ 26 at b
  rcases le_or_gt i j with h|h
  · have c := l false j (by omega)
    rw [rad,max_eq_right (show (i,j).1 ≤ (i,j).2 from h)]
    exact edgeBound (slice false x j) j i _ p c.1 (c.2 i (by simpa [edge]))
  · have c := l true i (by omega)
    rw [rad,max_eq_left (show (i,j).2 ≤ (i,j).1 from h.le)]
    exact edgeBound (slice true x i) i j _ p c.1 (c.2 j (by simp [edge]; omega))

theorem budget (u : Address) : ∃ a, topAt 26 (X u) a ∧
    64 * dy (val u + 15*(u.length+1)) ≤ max ‖X u a‖ (cap 26 (X u)) := by
  obtain ⟨a,t⟩ := chooseTop 26 (X u)
  refine ⟨a,t,?_⟩
  obtain ⟨i,e,h⟩ := peak u
  have z := shell (X u) a t i
  rw [e] at z
  apply le_of_mul_le_mul_left _ (show (0:ℝ)<2^rad i by positivity)
  apply le_trans _ z
  apply le_trans (mul_le_mul_of_nonneg_left (mul_le_mul_of_nonneg_left
    (down (show val u + (rad i + 6) ≤ val u + 15*(u.length+1) by omega)) (by norm_num : (0:ℝ) ≤ 64))
    (by positivity : (0:ℝ) ≤ 2^rad i))
  unfold dy
  rw [pow_add,pow_add,one_div,inv_pow]
  simp only [inv_pow]
  exact le_of_eq (by field_simp; ring)
