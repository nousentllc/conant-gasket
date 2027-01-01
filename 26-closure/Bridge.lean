import Count
import Return
import Encode
open Six Reach Escape Page MeasureTheory Filter
open scoped Topology
namespace Bit
noncomputable section

-- A single projected coefficient on one high line is enough.
def visible (r : Bool) (x : F) (t : ℕ) :=
  ∃ n k, 19 ≤ n ∧ n ≤ 22 ∧ k ≤ 22+t ∧ 0 < ‖x‖ ∧
    ‖x‖ ≤ 32*‖Q (slice r x (n+t)) k‖

theorem normalize {r : Bool} {x : F} {t : ℕ} (h : visible r x t) : PeakAt r x t := by
  obtain ⟨n,k,hn,hn',hk,hx,h⟩ := h
  let v := Q (slice r x (n+t))
  let I := Finset.range (22+t+1)
  have mem (i : ℕ) : i ∈ I ↔ i ≤ 22+t := by simp [I]
  obtain ⟨m,hm,top⟩ := Finset.exists_max_image I (fun i => ‖v i‖) ⟨k,(mem k).mpr hk⟩
  have size : ‖x‖ ≤ 32*‖v m‖ := h.trans
    (mul_le_mul_of_nonneg_left (top k ((mem k).mpr hk)) (by norm_num))
  have pos : 0 < ‖v m‖ := by linarith
  have ne := norm_pos_iff.mp pos
  let s : S := fun i => if i ≤ 22+t then v i / v m else 0
  refine ⟨n,m,v m,s,hn,hn',?_,(mem m).mp hm,?_,?_,?_,pos,size,?_⟩
  · by_contra! bad
    exact ne (by simp [v,Q,bad])
  · simp [normalized,s,v,Q]
  · intro i
    by_cases u : i ≤ 22+t
    · simp only [s,u,↓reduceIte,norm_div]
      exact (div_le_one pos).mpr (top i ((mem i).mpr u))
    · simp [s,u]
  · simp [s,(mem m).mp hm,ne]
  · intro i hi
    change ‖v i - v m * s i‖ ≤ _
    simp only [s,hi,↓reduceIte,mul_div_cancel₀ _ ne,sub_self,norm_zero]
    positivity

def clear (x : F) := ∃ (r : Bool) (p : Bits) (t : ℕ),
  2 ≤ p.length ∧ p.length ≤ 4 ∧
    ∀ b ∈ mixed p.length, visible r (walk x (sew r p b)) t

theorem clearHits {x : F} (h : clear x) : Hits 22 6 (7/256) law x := by
  obtain ⟨r,p,t,lo,hi,u⟩ := h
  exact windowHits ⟨r,p,t,lo,hi,fun b hb => normalize (u b hb)⟩

def Exposure := ∀ u a, topAt 22 (walk blank u) a →
    ¬light 22 (walk blank u) ‖walk blank u a‖ → clear (walk blank u)

theorem heavyOfExposure (ex : Exposure) : HeavyHits 22 6 (7/256) law :=
  fun u a top h => clearHits (ex u a top h)

theorem uniformDecay (h : Ink.Origin) (ex : Exposure) :
    Tendsto (law ∘ Ink.B) atTop (𝓝 0) :=
  Ink.bubbleDecay h _ _ _ (by norm_num : (0:ℝ) < 7/256) (heavyOfExposure ex)

-- Even a single 0..4 letter prefix is enough for the recurrence route.
def exposed (x : F) := ∃ (r : Bool) (w : Address) (t : ℕ),
  w.length ≤ 4 ∧ visible r (walk x w) t

theorem exposedHits {x : F} (h : exposed x) : Hits 22 6 (1/512) law x := by
  obtain ⟨r,w,t,hw,hv⟩ := h
  obtain ⟨U,sub,cnt,pass⟩ := half (normalize hv)
  let T := U ×ˢ paths t
  let f := fun ab : Bits × Bits => w ++ sew r ab.1 ab.2
  have spec (v : Bits × Bits) (h : v ∈ T) : v.1.length=t ∧ v.2.length=t := by
    obtain ⟨a,b⟩ := Finset.mem_product.mp h
    exact ⟨lengthPath (sub a),lengthPath b⟩
  have inj : Set.InjOn f (T : Set (Bits × Bits)) := by
    intro v hv u hu eq
    have e := recoverSew r (spec _ hv).1 (spec _ hv).2 (spec _ hu).1 (spec _ hu).2
      (List.append_cancel_left eq)
    exact Prod.ext e.1 e.2
  apply uniformCyl (S:=T.image f) (n:=w.length+t) _ _ _ x
  · intro v h
    obtain ⟨u,hu,rfl⟩ := Finset.mem_image.mp h
    obtain ⟨a,b⟩ := Finset.mem_product.mp hu
    rw [show f u = w ++ _ from rfl, Escape.join]
    exact pass _ a _ b
  · intro v h
    obtain ⟨u,hu,rfl⟩ := Finset.mem_image.mp h
    exact (List.length_append).trans (congrArg (w.length + ·)
      (sewLen r (spec _ hu).1 (spec _ hu).2))
  · rw [Finset.card_image_iff.mpr inj]
    unfold T
    rw [Finset.card_product,cardPaths,pow_add, Nat.cast_mul,Nat.cast_pow,Nat.cast_ofNat,
      show (4:ℝ)^t = 2^t*2^t by rw [← mul_pow]; norm_num]
    have H : (2:ℝ)^t ≤ 2*U.card := by exact_mod_cast cnt
    have W : (4:ℝ)^w.length ≤ 256 := (pow_le_pow_right₀ (by norm_num) hw).trans (by norm_num)
    have h2 : 0 ≤ (2:ℝ)^t := by positivity
    linarith [mul_le_mul_of_nonneg_right H h2,
      mul_le_mul_of_nonneg_right W (mul_nonneg h2 h2)]

theorem singleNull {c : ℝ} (hc : 0 < c)
    (save : ∀ u, exposed (walk blank u) → c ≤ (law (stays (walk blank u))).toReal) :
    law {w | w ∈ lost ∧ recurrent w exposed} = 0 := by
  have H := recurrentNull paired (fun _ : Unit => exposed)
    (fun _ => c) (fun _ => hc) (fun _ => save)
  simpa using H

theorem recurrentExclusion (n r : ℕ) (q : ℝ) (hq : 0 < q)
    (hits : ∀ x, exposed x → Hits n r q law x) :
    law {w | w ∈ lost ∧ recurrent w exposed} = 0 :=
  singleNull (c:=q * (1/budget n r)) (mul_pos hq (one_div_pos.mpr (budgetPos n r)))
    (fun _ h => restart Cal.good paired n r q _ (hits _ h))

theorem noReturns :
    law {w | w ∈ lost ∧ recurrent w exposed} = 0 :=
  recurrentExclusion 22 6 (1/512) (by norm_num) (fun _ => exposedHits)

theorem recurrentDecay (h : Ink.Origin)
    (back : ∀ᵐ w ∂law, w ∈ lost → recurrent w exposed) :
    Tendsto (law ∘ Ink.B) atTop (𝓝 0) := by
  have z : law lost = 0 := by
    apply measure_eq_zero_iff_ae_notMem.mpr
    filter_upwards [back,measure_eq_zero_iff_ae_notMem.mp noReturns] with w u v
    exact fun hw => v ⟨hw,u hw⟩
  have lim := tendsto_measure_iInter_atTop (μ := law)
    (fun n => (measured n).nullMeasurableSet) decreasing ⟨0,paired.fin _⟩
  rw [show law (⋂ n, ever n) = 0 from z] at lim
  exact tendsto_of_tendsto_of_tendsto_of_le_of_le tendsto_const_nhds lim
    (fun _ => bot_le) (fun k => measure_mono ((Ink.everyPoint h k).trans
      (decreasing (Nat.le_succ k))))
end
end Bit
