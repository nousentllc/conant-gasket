import Origin
open Reach Escape Six Page Conant
namespace Ink
noncomputable section

-- The two child rows f=0 and f=1 recover the missing horizontal term.
theorem onlyP {A : Type*} [CommRing A] {b : ℕ} (hb : 2 ≤ b) (s : Pic A)
    (p q : ℕ) : Conant.Bubble b s p q ↔
      ∀ n x y, Inside b n p q x y → (levels b s n).P x y = 0 := by
  rw [bubble_iff_quiet hb]
  constructor
  · exact fun h n x y a => (h n x y a).1
  intro h n x y a
  refine ⟨h n x y a,?_⟩
  intro e he
  have lo := h _ _ _ (Inside.child he (show 0 < b by omega) a)
  have hi := h _ _ _ (Inside.child he (show 1 < b by omega) a)
  rw [levels_succ,P_step he (show 0 < b by omega),Nat.cast_zero,zero_mul,add_zero] at lo
  rw [levels_succ,P_step he (show 1 < b by omega),Nat.cast_one,one_mul,lo,zero_add] at hi
  exact hi

theorem suffix (u : Address) {n x y : ℕ}
    (h : Inside 2 n (loc u).1 (loc u).2 x y) :
    ∃ v : Address, v.length = n ∧ loc (u++v) = (x,y) := by
  induction n generalizing x y with
  | zero =>
    obtain ⟨hx,hy⟩ := h
    simp only [pow_zero,Nat.div_one] at hx hy
    exact ⟨[],rfl,by rw [List.append_nil,hx,hy]⟩
  | succ n ih =>
    obtain ⟨v,hv,hw⟩ := ih h.parent
    have b (i : ℕ) : ∃ a : Bool, a.toNat = i % 2 := by
      rcases (show i%2=0 ∨ i%2=1 by omega) with e|e
      · exact ⟨false,e.symm⟩
      · exact ⟨true,e.symm⟩
    obtain ⟨e,he⟩ := b x
    obtain ⟨f,hf⟩ := b y
    refine ⟨v++[(e,f)],by simp [hv],?_⟩
    rw [← List.append_assoc,snoc,hw]
    simp only [child,he,hf,digits_eq]

theorem whiteIff (k : ℕ) (u : Address) :
    white k u ↔ ∀ v, (2:ℤ)^(k+1) ∣ countP (u++v) := by
  constructor
  · exact fun h v => divisible k u v h
  intro h
  apply (onlyP (b:=2) (by decide) _ _ _).mpr
  intro n x y hin
  obtain ⟨v,hv,hw⟩ := suffix u hin
  have z := (ZMod.intCast_zmod_eq_zero_iff_dvd (countP (u++v)) (2^(k+1))).mpr
    (by simpa using h v)
  rw [castCount,sheetAppend,hv,hw] at z
  exact z

theorem normIff (z : ℤ) (n : ℕ) : ‖(z:K)‖ ≤ dy n ↔ (2:ℤ)^n ∣ z := by
  simpa [dy,zpow_neg,inv_pow] using Padic.norm_int_le_pow_iff_dvd (p:=2) z n

theorem whiteExact (o : Origin) (k : ℕ) (u : Address) :
    white k u ↔ ‖walk Page.blank u‖ ≤ dy (k+1) := by
  rw [whiteIff,subtree _ _ (dypos _).le]
  apply forall_congr'
  intro v
  rw [← Escape.join,o,normIff]

theorem eventExact (o : Origin) (k : ℕ) : B k = ever (k+1) := by
  ext w
  simp only [B, Set.mem_ofPred_eq,ever,Set.mem_iUnion,hit,wordState,whiteExact o]
end
end Ink
