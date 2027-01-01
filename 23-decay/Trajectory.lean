import Blocks
open Six Reach ReachBudget
namespace Line
noncomputable section
set_option linter.unusedSimpArgs false
structure State where
  s : ℕ → K
  a : K
  b : K

def nextS (r e : Bool) (u : State) : State :=
  ⟨advance r e u.s u.a u.b, (update e u.a u.b).1, (update e u.a u.b).2⟩
def nextF (r e : Bool) (x : I → K) (i : I) := act (digit r e) x i / 2
def agree (n : ℕ) (u : State) (x : I → K) :=
  u.a=x 6 ∧ u.b=x 7 ∧ ∀ i < n+2, u.s i = truncate x i

theorem rowEq (r e : Bool) (x : I → K) (i : ℕ) (hi : i < 5) :
    act (digit r e) x ⟨i,by omega⟩ = 2 * advance r e (truncate x) (x 6) (x 7) (i+2) := by
  rcases (show i=0 ∨ i=1 ∨ i=2 ∨ i=3 ∨ i=4 by omega) with rfl|rfl|rfl|rfl|rfl <;>
    cases r <;> cases e
  · exact check000 x
  · exact check010 x
  · exact check100 x
  · exact check110 x
  · exact check001 x
  · exact check011 x
  · exact check101 x
  · exact check111 x
  · exact check002 x
  · exact check012 x
  · exact check102 x
  · exact check112 x
  · exact check003 x
  · exact check013 x
  · exact check103 x
  · exact check113 x
  · exact check004 x
  · exact check014 x
  · exact check104 x
  · exact check114 x

theorem ab (r e : Bool) (x : I → K) :
    update e (x 6) (x 7) = (nextF r e x 6,nextF r e x 7) := by
  cases r <;> cases e <;>
    norm_num [update,nextF,act,I,Fin.sum_univ_succ,digit,colStep0,rowStep0,colStep1,rowStep1,vec]

theorem advanceEq (r e : Bool) (s t : ℕ → K) (a b : K) (i : ℕ)
    (h : ∀ k < i+2, s k = t k) :
    advance r e s a b i = advance r e t a b i := by
  have H (j : ℕ) (hj : j ≤ i) : action e s j = action e t j := by
    apply Finset.sum_congr rfl
    intro k hk
    have := Finset.mem_range.mp hk
    simp only [h k (by omega)]
  unfold advance Q
  split
  · rfl
  · rw [H i le_rfl,H 1 (by omega)]

theorem follow (r e : Bool) (n : ℕ) (hn : n < 6) (u : State) (x : I → K)
    (h : agree (n+1) u x) : agree n (nextS r e u) (nextF r e x) := by
  rcases h with ⟨ha,hb,hs⟩
  simp only [agree,nextS,ha,hb,ab r e x,true_and]
  intro i hi
  by_cases h : i < 2
  · simp [advance,Q,force,truncate,h]
  obtain ⟨k,rfl⟩ : ∃ k, i=k+2 := ⟨i-2, by omega⟩
  rw [advanceEq r e u.s (truncate x) _ _ _ (fun j hj => hs j (by omega))]
  have H : truncate (nextF r e x) (k+2) = nextF r e x ⟨k,by omega⟩ := by
    simp [truncate,show k<6 by omega]
  rw [H,nextF,rowEq r e x k (by omega)]
  ring

def pack (u : State) (j : I) :=
  if j.val < 6 then u.s (j.val+2) else if j.val = 6 then u.a else u.b

theorem start (u : State) (hz : ∀ i < 2, u.s i = 0) : agree 6 u (pack u) := by
  refine ⟨rfl,rfl,?_⟩
  intro i hi
  by_cases h : i<2
  · simp [truncate,h,hz i h]
  simp [truncate,pack,h,show i-2<6 by omega,show i-2+2=i by omega]

def advanceN {α : Type} (g : α → α) (u : α) : ℕ → α
  | 0 => u
  | n+1 => g (advanceN g u n)

theorem many (r e : Bool) (u : State) (hz : ∀ i < 2, u.s i = 0) (n : ℕ) (hn : n ≤ 6) :
    agree (6-n) (advanceN (nextS r e) u n) (advanceN (nextF r e) (pack u) n) := by
  induction n with
  | zero => exact start u hz
  | succ n ih =>
    apply follow r e _ (by omega)
    rw [show 6-(n+1)+1=6-n by omega]
    exact ih (by omega)

theorem repeated (r e : Bool) (x : I → K) (n : ℕ) :
    advanceN (nextF r e) x n = fun i => advanceN (act (digit r e)) x n i / 2^n := by
  induction n with
  | zero => simp [advanceN]
  | succ n ih =>
    funext i
    rw [advanceN,ih,nextF,advanceN,pow_succ]
    simp only [act, div_eq_mul_inv, ← mul_assoc, ← Finset.sum_mul]
    ring

def result (r e : Bool) (n : ℕ) (u : State) :=
  nextS r (!e) (advanceN (nextS r e) u n)

theorem observe (r : Bool) (u : State) (hz : ∀ i < 2, u.s i = 0) (i : I) :
    (result r (first i) (count i) u).s ((slot i).val+2) = observed r (pack u) i := by
  have hn : count i ≤ 3 := by fin_cases i <;> decide
  have hk : (slot i).val < 2 := by fin_cases i <;> decide
  have H := many r (first i) u hz (count i) (by omega)
  rw [show 6-count i = (5-count i)+1 by omega] at H
  have E := (follow r (!first i) _ (by omega) _ _ H).2.2 ((slot i).val+2) (by omega)
  unfold result
  rw [E,show ∀ x, truncate x ((slot i).val+2) = x (slot i) by
    intro x; simp [truncate,show (slot i).val<6 by omega]]
  change advanceN (nextF r (!first i)) _ 1 (slot i) = _
  rw [advanceN,advanceN,repeated]
  unfold nextF
  simp only [act, div_eq_mul_inv, ← mul_assoc, ← Finset.sum_mul]
  unfold observed word
  dsimp only
  have hn' : count i = 1 ∨ count i = 2 ∨ count i = 3 := by fin_cases i <;> decide
  rcases hn' with h|h|h <;> rw [h] <;> simp only [advanceN,act,pow_succ] <;> ring
end
end Line
