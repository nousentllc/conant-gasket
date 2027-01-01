import AllSeries
open Reach Escape Six Page Fast MeasureTheory Bit
open scoped ENNReal
namespace FloorBound
noncomputable section

-- Carry an absolute floor through the R12 line descent.
def large (x : F) (b : ℝ) := ∃ i j : ℕ, i ≤ 22 ∧ j ≤ 22 ∧
    ‖x‖ * dy 6 ≤ ‖x (i,j)‖ ∧ 0 < ‖x (i,j)‖ ∧ b ≤ ‖x (i,j)‖

theorem reachFloor {r : Bool} {n : ℕ} {x : F} {s : S} {c : K}
    (hn : n ≤ 22) (hc : 0 < ‖c‖) (size : ‖x‖ ≤ 32*‖c‖)
    (h : near r x n 0 c s) (i : ℕ) (hi : i ≤ 22) (hit : (1:ℝ)/2 ≤ ‖s i‖) :
    large x (‖c‖/2) := by
  have big : ‖c‖/2 ≤ ‖c*s i‖ := by rw [norm_mul]; nlinarith
  have H := protect _ _ _ (h i hi) (by linarith)
  let v := slice r x n
  have B : ‖c‖/2 ≤ max ‖v i‖ ‖v 1‖ := by
    have u : ‖Q v i‖ ≤ max ‖v i‖ ‖v 1‖ := by
      unfold Q
      split
      · rw [norm_zero]; positivity
      apply (Padic.nonarchimedean _ _).trans
      rw [norm_mul,qfactor]
      exact max_le_max le_rfl (mul_le_of_le_one_left (norm_nonneg _)
        (pow_le_one₀ (by norm_num) (by norm_num)))
    exact big.trans (H ▸ u)
  have go (k : ℕ) (hk : k ≤ 22) (low : ‖c‖/2 ≤ ‖v k‖) : large x (‖c‖/2) := by
    have val : ‖x‖ * dy 6 ≤ ‖v k‖ := by norm_num [dy]; linarith
    have positive : 0 < ‖v k‖ := by linarith
    cases r
    · exact ⟨k,n,hk,hn,val,positive,low⟩
    · exact ⟨n,k,hn,hk,val,positive,low⟩
  exact (le_max_iff.mp B).elim (go i hi) (go 1 (by decide))

def amplitude (b : ℝ) (r : Bool) (x : F) (t : ℕ) :=
  ∃ (n m : ℕ) (c : K) (s : S), 19 ≤ n ∧ n ≤ 22 ∧ 2 ≤ m ∧ m ≤ 22+t ∧
    normalized s ∧ supB s 1 ∧ ‖s m‖ = 1 ∧ 0 < ‖c‖ ∧ ‖x‖ ≤ 32*‖c‖ ∧
    near r x (n+t) t c s ∧ b ≤ ‖c‖/2

theorem manyLarge {B : ℝ} {r : Bool} {x : F} {t : ℕ} (H : amplitude B r x t) :
    ∃ U : Finset Bits, U ⊆ paths t ∧ 2^t ≤ 2*U.card ∧
      ∀ a ∈ U, ∀ b ∈ paths t, large (walk x (sew r a b)) B := by
  classical
  obtain ⟨n,m,c,s,hn,hn',hm,fit,hz,hs,hm',hc,size,h,q⟩ := H
  refine ⟨goodAt 22 s t, Finset.filter_subset _ _,
    localized (by decide) s hz hs m hm hm' t fit,?_⟩
  intro a ha b hb
  obtain ⟨pa,i,hi,hit⟩ := Finset.mem_filter.mp ha
  have ea := lengthPath pa
  have eb := (lengthPath hb).trans ea.symm
  have tr := track r n hn a b eb x s c size (by rwa [ea])
  obtain ⟨j,k,jh,kh,bnd,p,val⟩ := reachFloor hn' hc ((walkNorm _ x).trans size) tr i hi hit
  exact ⟨j,k,jh,kh,bnd,p,q.trans val⟩

theorem scaled {B : ℝ} {r : Bool} {x : F} {t : ℕ} (h : ∃ n k, 19 ≤ n ∧ n ≤ 22 ∧ k ≤ 22+t ∧ 0 < ‖x‖ ∧
    ‖x‖ ≤ 32*‖Q (slice r x (n+t)) k‖ ∧ B ≤ ‖Q (slice r x (n+t)) k‖/2) :
    amplitude B r x t := by
  obtain ⟨n,k,hn,hn',hk,hx,h,F⟩ := h
  let v := Q (slice r x (n+t))
  let I := Finset.range (22+t+1)
  have mem (i : ℕ) : i ∈ I ↔ i ≤ 22+t := by simp [I]
  obtain ⟨m,hm,top⟩ := Finset.exists_max_image I (fun i => ‖v i‖) ⟨k,(mem k).mpr hk⟩
  have size : ‖x‖ ≤ 32*‖v m‖ := h.trans
    (mul_le_mul_of_nonneg_left (top k ((mem k).mpr hk)) (by norm_num))
  have pos : 0 < ‖v m‖ := by linarith
  have ne := norm_pos_iff.mp pos
  let s : S := fun i => if i ≤ 22+t then v i / v m else 0
  refine ⟨n,m,v m,s,hn,hn',?_,(mem m).mp hm,?_,?_,?_,pos,size,?_,F.trans (div_le_div_of_nonneg_right (top k ((mem k).mpr hk)) (by norm_num))⟩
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

def targets (x : F) (B : ℝ) :=
  ∃ S : Finset Address, (↑S : Set Address).PairwiseDisjoint cyl ∧
    (∀ u ∈ S, large (walk x u) B) ∧ (1:ℝ)/512 ≤ ∑ u ∈ S, (law (cyl u)).toReal

theorem weightedCyl {B : ℝ} {S : Finset Address} {n : ℕ} (len : ∀ w ∈ S, w.length=n)
    (mass : (1:ℝ)/512*4^n ≤ S.card) (x : F)
    (qual : ∀ w ∈ S, large (walk x w) B) : targets x B := by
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

theorem largeHits {x : F} {B : ℝ}
    (h : ∃ (r : Bool) (w : Address) (t : ℕ), w.length ≤ 4 ∧ amplitude B r (walk x w) t) :
    targets x B := by
  obtain ⟨r,w,t,hw,hv⟩ := h
  obtain ⟨U,sub,cnt,pass⟩ := manyLarge hv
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
  apply weightedCyl (S:=T.image f) (n:=w.length+t) _ _ x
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

theorem heavyTarget {x : F} {a : Grid} (t : topAt 26 x a)
    (bad : ¬light 26 x ‖x a‖) : targets x (‖x a‖/4) := by
  obtain ⟨w,hw,len,r,l,k,hl,hk,h⟩ := Jet.heavy le_rfl t bad
  have strong := sharp bad
  have p := (norm_nonneg _).trans_lt strong
  have upper := shortBound (by decide) p.le (least 26 x).2
    (fun i hi => (t.2 i hi).trans strong.le) w hw len
  have q : ‖Q (slice r (walk x w) l) k‖ ≤ ‖walk x w‖ :=
    qBound _ _ (fun _ => coord _ _) k
  apply largeHits
  refine ⟨r,w,l-22,len,scaled ⟨22,k,by decide,le_rfl,by omega,by linarith,?_⟩⟩
  rw [Nat.add_sub_of_le hl]
  constructor <;> linarith
end
end FloorBound
