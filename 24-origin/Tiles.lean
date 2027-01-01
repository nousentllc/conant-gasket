import Criterion
import Coverage
open Conant Reach Escape Page MeasureTheory Filter
open scoped Topology
namespace Ink
noncomputable section

theorem bitEq {i j : ℕ} {d e : Bool} (h : 2*i+d.toNat = 2*j+e.toNat) :
    i=j ∧ d=e := by
  cases d <;> cases e <;> simp_all <;> omega

theorem splitDigit {p q : Grid} {d e : Digit} (h : child p d = child q e) :
    p=q ∧ d=e := by
  obtain ⟨a,b⟩ := bitEq (congrArg Prod.fst h : 2*p.1+d.1.toNat = 2*q.1+e.1.toNat)
  obtain ⟨c,f⟩ := bitEq (congrArg Prod.snd h : 2*p.2+d.2.toNat = 2*q.2+e.2.toNat)
  exact ⟨Prod.ext a c,Prod.ext b f⟩

theorem addressEq (u v : Address) (h : u.length=v.length) (l : loc u=loc v) : u=v := by
  induction u using List.reverseRecOn generalizing v with
  | nil => simpa using h.symm
  | append_singleton u d ih =>
    cases v using List.reverseRecOn with
    | nil => simp at h
    | append_singleton v e =>
      rw [snoc,snoc] at l
      obtain ⟨a,b⟩ := splitDigit l
      rw [ih v (by simpa using h) a,b]

-- Count geometric cells directly, with no multiplicity from addresses.
open Classical in
def squares (k t : ℕ) : Finset Grid :=
  (Finset.range (2^t) ×ˢ Finset.range (2^t)).filter fun g =>
    Conant.Bubble 2 (levels 2 (Conant.blank (ZMod (2^(k+1)))) t) g.1 g.2

theorem bijection (k t : ℕ) : (tiles k t).card = (squares k t).card := by
  classical
  apply Finset.card_bij (fun v _ => loc (List.ofFn v))
  · intro v hv
    have a := descendant [] (List.ofFn v)
    simp only [List.nil_append,List.length_ofFn,Inside,show loc [] = (0,0) by rfl] at a
    have h := (Finset.mem_filter.mp hv).2
    simp only [white,sheet,List.length_ofFn] at h
    apply Finset.mem_filter.mpr
    refine ⟨Finset.mem_product.mpr ⟨Finset.mem_range.mpr ?_,Finset.mem_range.mpr ?_⟩,h⟩
    · exact (Nat.div_eq_zero_iff.mp a.1).resolve_left (by positivity)
    · exact (Nat.div_eq_zero_iff.mp a.2).resolve_left (by positivity)
  · intro v _ w _ h
    exact List.ofFn_injective (addressEq _ _ (by simp) h)
  · intro g hg
    obtain ⟨a,b⟩ := Finset.mem_filter.mp hg
    obtain ⟨x,y⟩ := Finset.mem_product.mp a
    have inside : Inside 2 t (loc []).1 (loc []).2 g.1 g.2 :=
      ⟨Nat.div_eq_of_lt (Finset.mem_range.mp x),Nat.div_eq_of_lt (Finset.mem_range.mp y)⟩
    obtain ⟨v,hl,he⟩ := suffix [] inside
    simp only [List.nil_append,Prod.mk.eta] at he
    subst t
    refine ⟨v.get,Finset.mem_filter.mpr ⟨Finset.mem_univ _,?_⟩,by rwa [List.ofFn_get]⟩
    rw [List.ofFn_get,white,he]
    exact b

theorem area (k : ℕ) :
    Tendsto (fun t => ((squares k t).card : ℝ)/4^t) atTop (𝓝 (law (B k)).toReal) := by
  simpa only [bijection] using bubbleShare k
end
end Ink
