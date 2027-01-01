import Landing
open Six Reach Escape Page MeasureTheory
namespace Bit
noncomputable section

def mixed (h : ℕ) : Finset Bits := paths h \ {List.replicate h false,List.replicate h true}

theorem mixLength {h : ℕ} {b : Bits} (hb : b ∈ mixed h) : b.length = h :=
  lengthPath (Finset.mem_sdiff.mp hb).1

theorem many (h : ℕ) : 2^h - 2 ≤ (mixed h).card := by
  have H := Finset.le_card_sdiff ({List.replicate h false,List.replicate h true} : Finset Bits)
    (paths h)
  rw [cardPaths] at H
  have W := Finset.card_insert_le (List.replicate h false)
    ({List.replicate h true} : Finset Bits)
  rw [Finset.card_singleton] at W
  exact le_trans (Nat.sub_le_sub_left W _) H

theorem sewLen (r : Bool) {a b : Bits} {h : ℕ} (ha : a.length = h) (hb : b.length = h) :
    (sew r a b).length = h := by cases r <;> simp [sew,ha,hb]

theorem recoverSew (r : Bool) {a b c d : Bits} {h : ℕ}
    (ha : a.length = h) (hb : b.length = h) (hc : c.length = h) (hd : d.length = h)
    (eq : sew r a b = sew r c d) : a=c ∧ b=d := by
  have H := congrArg List.unzip eq
  cases r
  · simp only [sew,Bool.false_eq_true,↓reduceIte,List.unzip_zip (ha.trans hb.symm),
      List.unzip_zip (hc.trans hd.symm),Prod.mk.injEq] at H
    exact H
  · simp only [sew,↓reduceIte,List.unzip_zip (hb.trans ha.symm),
      List.unzip_zip (hd.trans hc.symm),Prod.mk.injEq] at H
    exact H.symm

theorem uniformCyl {S : Finset Address} {n : ℕ} (len : ∀ w ∈ S, w.length=n)
    (q : ℝ) (mass : q*4^n ≤ S.card) (x : F)
    (qual : ∀ w ∈ S, qualifies 22 6 (walk x w)) : Hits 22 6 q law x := by
  refine ⟨S,?_,qual,?_⟩
  · intro a ha b hb ne
    apply Set.disjoint_left.mpr
    intro w wa wb
    have P (u : Address) (hu : u ∈ S) (hw : w ∈ cyl u) : pre w n = u := by
      rw [← len u hu,pre, show cut u.length w = u.get from hw,List.ofFn_get]
    exact ne ((P a ha wa).symm.trans (P b hb wb))
  apply le_of_mul_le_mul_right _ (by positivity : (0:ℝ)<4^n)
  rw [Finset.sum_mul]
  apply mass.trans
  have eq (w) (hw : w ∈ S) : (law (cyl w)).toReal * 4^n = 1 := by
    rw [← len w hw,mul_comm]; exact paired.mass _
  rw [Finset.sum_congr rfl eq]
  simp

theorem fraction (h t B : ℕ) (lo : 2 ≤ h) (hi : h ≤ 4)
    (count : (2^h - 2) * 2^t * 2^t ≤ 2*B) :
    (7:ℝ)/256 * 4^(h+t) ≤ B := by
  have H : (2^h - 2 : ℕ) * (2:ℝ)^t * 2^t ≤ 2*B := by exact_mod_cast count
  rw [pow_add,show (4:ℝ)^t = 2^t*2^t by rw [← mul_pow]; norm_num]
  have z : 0 ≤ (2:ℝ)^t * 2^t := by positivity
  interval_cases h <;> norm_num at H ⊢ <;> linarith

abbrev Triple := Σ _ : Bits, Bits × Bits
def stitch (r : Bool) (p : Bits) (v : Triple) :=
  sew r p v.1 ++ sew r v.2.1 v.2.2

def Window (x : F) := ∃ (r : Bool) (p : Bits) (t : ℕ),
  2 ≤ p.length ∧ p.length ≤ 4 ∧
    ∀ b ∈ mixed p.length, PeakAt r (walk x (sew r p b)) t

theorem windowHits {x : F} (h : Window x) : Hits 22 6 (7/256) law x := by
  classical
  obtain ⟨r,p,t,lo,hi,win⟩ := h
  choose! U sub cnt pass using fun b hb => half (win b hb)
  let T : Finset Triple := (mixed p.length).sigma fun b => U b ×ˢ paths t
  let W := T.image (stitch r p)
  have spec (v : Triple) (hv : v ∈ T) :
      v.1 ∈ mixed p.length ∧ v.2.1 ∈ U v.1 ∧ v.2.2 ∈ paths t := by
    simpa only [T,Finset.mem_sigma,Finset.mem_product] using hv
  have lens (v : Triple) (hv : v ∈ T) :
      v.1.length=p.length ∧ v.2.1.length=t ∧ v.2.2.length=t := by
    obtain ⟨ha,hb,hc⟩ := spec v hv
    exact ⟨mixLength ha,lengthPath (sub _ ha hb),lengthPath hc⟩
  have inj : Set.InjOn (stitch r p) (T : Set Triple) := by
    rintro ⟨a,b,c⟩ ha ⟨d,e,f⟩ hd eq
    obtain ⟨la,lb,lc⟩ := lens _ ha
    obtain ⟨ld,le,lf⟩ := lens _ hd
    have H := List.append_inj eq ((sewLen r rfl la).trans (sewLen r rfl ld).symm)
    have ad : a = d := (recoverSew r rfl la rfl ld H.1).2
    have be : b=e ∧ c=f := recoverSew r lb lc le lf H.2
    rw [ad,be.1,be.2]
  apply uniformCyl (S:=W) (n:=p.length+t) _ _ _ x
  · intro w hw
    obtain ⟨v,hv,rfl⟩ := Finset.mem_image.mp hw
    obtain ⟨ha,hb,hc⟩ := spec v hv
    rw [stitch,Escape.join]
    exact pass _ ha _ hb _ hc
  · intro w hw
    obtain ⟨v,hv,rfl⟩ := Finset.mem_image.mp hw
    obtain ⟨a,b,c⟩ := lens v hv
    rw [stitch,List.length_append,sewLen r rfl a,sewLen r b c]
  · apply fraction _ _ _ lo hi
    rw [Finset.card_image_iff.mpr inj]
    unfold T
    rw [Finset.card_sigma,Finset.mul_sum]
    apply le_trans (Nat.mul_le_mul_right _ (Nat.mul_le_mul_right _ (many p.length)))
    rw [Nat.mul_assoc,← smul_eq_mul,← Finset.sum_const]
    apply Finset.sum_le_sum
    intro b hb
    rw [Finset.card_product,cardPaths,← Nat.mul_assoc]
    exact Nat.mul_le_mul_right _ (cnt _ hb)
end
end Bit
