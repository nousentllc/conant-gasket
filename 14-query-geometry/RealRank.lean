import Rank
import Mathlib
namespace Gasket.Query
open Settlement Machine
noncomputable section
set_option maxHeartbeats 1500000
variable {n : ℕ}
abbrev Col (n : ℕ) := {a : Vec n // a ≠ nilv}
def bitR (b : Bool) : ℝ := if b then 1 else 0
def tableR (T : Vec n → Vec n → Bool) : Matrix (Vec n) (Col n) ℝ :=
  Matrix.of fun x a => bitR (T a.val x)
def flipBy (u : Vec n) : Equiv.Perm (Vec n) where
  toFun x := Settlement.add x u
  invFun x := Settlement.add x u
  left_inv x := by funext i; simp [Settlement.add]
  right_inv x := by funext i; simp [Settlement.add]

theorem balanced {f : Vec n → Bool} (a : additive f) (u : Vec n) (h : f u = true) :
    (∑ x, bitR (f x)) = (2:ℝ)^n/2 := by
  have eq := Equiv.sum_comp (flipBy u) (fun x => bitR (f x))
  have e (x : Vec n) : bitR (f (flipBy u x)) = 1 - bitR (f x) := by
    change bitR (f (Settlement.add x u)) = _
    rw [a,h]
    cases f x <;> norm_num [bitR]
  simp only [e,Finset.sum_sub_distrib,Finset.sum_const,Finset.card_univ,nsmul_eq_mul,mul_one] at eq
  have c : Fintype.card (Vec n) = 2^n := by simp [Vec]
  rw [c] at eq
  push_cast at eq
  linarith

def Valid (T : Vec n → Vec n → Bool) :=
  ∀ a : Col n, additive (T a.val) ∧ ∀ i, T a.val (unit i.rev) = a.val i

variable {T : Vec n → Vec n → Bool}
theorem ones (h : Valid T) (a : Col n) :
    ∑ x, tableR T x a = (2:ℝ)^n/2 := by
  have z := Function.ne_iff.mp a.property
  obtain ⟨i,hi⟩ := z
  apply balanced (h a).1 (unit i.rev)
  rw [(h a).2]
  exact Bool.eq_true_of_not_eq_false hi

theorem pair (h : Valid T) (a b : Col n) (ne : a ≠ b) :
    (∑ x, tableR T x a * tableR T x b) = (2:ℝ)^n/4 := by
  obtain ⟨i,hi⟩ := Function.ne_iff.mp (show a.val ≠ b.val from fun e => ne (Subtype.ext e))
  let f := fun x => T a.val x ^^ T b.val x
  have ad : additive f := by
    intro x y
    unfold f
    rw [(h a).1,(h b).1]
    generalize T a.val x = p; generalize T a.val y = q
    generalize T b.val x = r; generalize T b.val y = s
    cases p <;> cases q <;> cases r <;> cases s <;> decide
  have z := balanced ad (unit i.rev) (by
    unfold f; rw [(h a).2,(h b).2]
    revert hi; cases a.val i <;> cases b.val i <;> decide)
  have e (x : Vec n) : bitR (f x) =
      tableR T x a + tableR T x b - 2*(tableR T x a * tableR T x b) := by
    simp only [f,tableR,Matrix.of_apply]
    cases T a.val x <;> cases T b.val x <;> norm_num [bitR]
  simp_rw [e] at z
  rw [Finset.sum_sub_distrib,Finset.sum_add_distrib,← Finset.mul_sum,ones h,ones h] at z
  linarith

def allOnes (n : ℕ) : Matrix (Col n) (Col n) ℝ := Matrix.of fun _ _ => 1
theorem gram (h : Valid T) :
    (tableR T).transpose * tableR T = ((2:ℝ)^n/4) • (1 + allOnes n) := by
  ext a b
  simp only [Matrix.mul_apply,Matrix.transpose_apply,Matrix.smul_apply,Matrix.add_apply,
    Matrix.one_apply,allOnes,Matrix.of_apply,smul_eq_mul]
  by_cases e : a=b
  · subst b
    have f (x : Vec n) : tableR T x a * tableR T x a = tableR T x a := by
      simp [tableR,bitR]
    simp_rw [f]
    rw [ones h ]; simp; ring
  rw [pair h a b e,ite_eq_right e]; ring

theorem exactRank (h : Valid T) : (tableR T).rank = 2^n-1 := by
  let L : Matrix (Col n) (Vec n) ℝ := Matrix.of fun a x => (2/(2:ℝ)^n)*(2*tableR T x a - 1)
  have left : L * tableR T = 1 := by
    ext a b
    rw [Matrix.mul_apply,Matrix.one_apply]
    simp only [L,Matrix.of_apply,mul_assoc,sub_mul,one_mul]
    rw [← Finset.mul_sum,Finset.sum_sub_distrib,← Finset.mul_sum,ones h]
    have g := congrArg (fun M : Matrix (Col n) (Col n) ℝ => M a b) (gram h)
    simp only [Matrix.mul_apply,Matrix.transpose_apply,Matrix.smul_apply,Matrix.add_apply,
      Matrix.one_apply,allOnes,Matrix.of_apply,smul_eq_mul] at g
    rw [g]; split <;> field_simp <;> ring
  have c : Fintype.card (Col n) = 2^n-1 := by
    unfold Col
    rw [Fintype.card_subtype_compl (fun a : Vec n => a = nilv)]
    simp [Vec]
  rw [← c]
  apply le_antisymm (Matrix.rank_le_card_width _)
  have z := Matrix.rank_mul_le_right L (tableR T)
  rwa [left,Matrix.rank_one] at z

theorem cor42b (hn : 3 ≤ n) : ∃ (H Q : Vec n → Word n) (T : Vec n → Vec n → Bool),
    Valid T ∧ (tableR T).rank = 2^n-1 ∧ ∀ (a : Col n) x u,
      (¬bubble (n+1) (play (H x ++ Q a.val ++ u) (frame n)) ↔ T a.val x = true) := by
  obtain ⟨H,Q,F,l,k,_,h⟩ := table hn
  have v : Valid F := fun a => ⟨(h a.val a.property).2.1,(h a.val a.property).2.2.1⟩
  exact ⟨H,Q,F,v,exactRank v,fun a => (h a.val a.property).2.2.2⟩
#print axioms Gasket.Query.cor42b
