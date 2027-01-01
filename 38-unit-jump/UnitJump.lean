import RiseSound
import RiseChecksA
import RiseChecksB
open Reach Escape Page Ink MeasureTheory FloorBound Ladder Fast Six ReachBudget Mult R18
namespace UnitStep
noncomputable section
set_option maxHeartbeats 2400000
set_option maxRecDepth 20000

def dn (d : Digit) : ℕ := 2*d.1.toNat + d.2.toNat
theorem dnLt (d : Digit) : dn d < 4 := by rcases d with ⟨_|_,_|_⟩ <;> decide
def posE : List ℕ := (List.range 49).filter fun c => !posJ.contains c

theorem shrink : ∀ e f : Bool, tt (dn (e,f)) = posJ.map fun k => posJ.map fun c => (M e f k c).toNat % 64 := by decide +kernel
theorem nonneg : ∀ e f : Bool, ∀ k c : Fin 49, 0 ≤ M e f k.val c.val := by decide +kernel
theorem rest : ∀ c ∈ posE, c < 49 ∧ 6 ≤ pw c := by decide +kernel
theorem inJ : ∀ c ∈ posJ, c < 49 := by decide +kernel
theorem splitSum (g : ℕ → ℤ) : ∑ c ∈ Finset.range 49, g c = (posJ.map g).sum + (posE.map g).sum := by
  rw [show posE = [5,6,12,13,20,27,33,34,38,39,40,41,42,43,44,45,46,47,48] ++ [] by decide +kernel]
  simp only [posJ,Finset.sum_range_succ,Finset.sum_range_zero,List.map_cons,List.map_nil,List.sum_cons,List.sum_nil,List.append_nil]
  ring

def vec (n : ℕ → ℤ) : List ℤ := posJ.map n
theorem dotMap (l : List ℕ) (f : ℕ → ℕ) (n : ℕ → ℤ) : dot (l.map f) (l.map n) = (l.map fun c => (f c : ℤ) * n c).sum := by
  induction l with
  | nil => rfl
  | cons a l ih => simp [ih]

theorem rowDot (e f : Bool) {n : ℕ → ℤ} (h : ∀ c, c < 49 → (2:ℤ)^pw c ∣ n c) (k : ℕ) (hk : k < 49) :
    Cong 64 (row e f n k) (dot (posJ.map fun c => (M e f k c).toNat % 64) (vec n)) := by
  unfold vec; rw [dotMap,row,splitSum]
  have a : (64:ℤ) ∣ (posE.map fun c => M e f k c * n c).sum := by
    apply List.dvd_sum
    intro x hx
    obtain ⟨c,hc,rfl⟩ := List.mem_map.mp hx
    obtain ⟨b1,b2⟩ := rest c hc
    exact Dvd.dvd.mul_left ((by simpa using pow_dvd_pow (2:ℤ) b2 : (64:ℤ) ∣ 2^pw c).trans (h c b1)) _
  have b (l : List ℕ) (hl : ∀ c ∈ l, c < 49) : Cong 64 ((l.map fun c => M e f k c * n c).sum)
      ((l.map fun c => (((M e f k c).toNat % 64 : ℕ) : ℤ) * n c).sum) := by
    induction l with
    | nil => exact Cong.rfl' _ _
    | cons c l ih =>
      simp only [List.map_cons,List.sum_cons]
      refine Cong.ad ?_ (ih fun c hc => hl c (List.mem_cons_of_mem _ hc))
      have z := nonneg e f ⟨k,hk⟩ ⟨c,hl c (List.mem_cons_self ..)⟩
      have t := natmod (M e f k c).toNat (n c)
      rw [Int.toNat_of_nonneg z] at t
      exact t.sy
  have t := (b posJ inJ).ad (show Cong 64 ((posE.map fun c => M e f k c * n c).sum) 0 by unfold Cong; rw [sub_zero]; exact a)
  rwa [add_zero] at t

theorem rowsNear (e f : Bool) {n m : ℕ → ℤ} (h : ∀ c, c < 49 → (2:ℤ)^pw c ∣ n c) (s : ℤ)
    (r : ∀ k, k < 49 → (256:ℤ) ∣ s * m k - row e f n k) :
    Near 64 ((vec m).map (s*·)) ((tt (dn (e,f))).map fun a => dot a (vec n)) := by
  rw [shrink]
  unfold vec
  rw [List.map_map,List.map_map]
  have g (l : List ℕ) (hl : ∀ c ∈ l, c < 49) : Near 64 (l.map ((s*·) ∘ m))
      (l.map ((fun a => dot a (posJ.map n)) ∘ fun k => posJ.map fun c => (M e f k c).toNat % 64)) := by
    induction l with
    | nil => exact .nil
    | cons k l ih =>
      refine .cons ?_ (ih fun c hc => hl c (List.mem_cons_of_mem _ hc))
      have kk := hl k (List.mem_cons_self ..)
      exact Cong.tr (show Cong 64 _ _ from Dvd.dvd.trans (by norm_num) (r k kk)) (rowDot e f h k kk)
  exact g posJ inJ

theorem prof30 {n : ℕ → ℤ} (h : ∀ c, c < 49 → (2:ℤ)^pw c ∣ n c) : Prof30 (vec n) := by
  unfold Prof30 ws vec
  have g (l : List ℕ) (hl : ∀ c ∈ l, c < 49) :
      List.Forall₂ (fun (w : ℕ) (x : ℤ) => (w:ℤ) ∣ x) (l.map fun c => 2^pw c) (l.map n) := by
    induction l with
    | nil => exact .nil
    | cons k l ih =>
      refine .cons ?_ (ih fun c hc => hl c (List.mem_cons_of_mem _ hc))
      have := h k (hl k (List.mem_cons_self ..))
      push_cast; exact this
  exact g posJ inJ
theorem prof30dbl {v : List ℤ} (h : Prof30 v) : Prof30 (dbl v) := by
  unfold Prof30 at *
  generalize ws = W at h ⊢
  induction h with
  | nil => exact .nil
  | cons a h ih => exact .cons (Dvd.dvd.mul_left a 2) ih

/-! ### normalized states -/
def Z (u : Address) : F := ((2:K)^val u)⁻¹ • X u
theorem two0 (n : ℕ) : ((2:K)^n) ≠ 0 := pow_ne_zero _ (by norm_num)
theorem nrm (n : ℕ) : ‖((2:K)^n)‖ = dy n := by rw [norm_pow,normTwo]; rfl
theorem dyadd (a b : ℕ) : dy a * dy b = dy (a+b) := by unfold dy; rw [pow_add]
theorem atZ (u : Address) (k : Grid) : Z u k = ((2:K)^val u)⁻¹ * X u k := rfl
theorem backX (u : Address) (k : Grid) : X u k = (2:K)^val u * Z u k := by
  rw [atZ,← mul_assoc,mul_inv_cancel₀ (two0 _),one_mul]
theorem normZ (u : Address) (k : Grid) (t : ℕ) : ‖Z u k‖ ≤ dy t ↔ ‖X u k‖ ≤ dy (val u+t) := by
  rw [backX,norm_mul,nrm,← dyadd]
  exact (mul_le_mul_iff_of_pos_left (dypos _)).symm
theorem sizeZ (u : Address) : ‖Z u‖ ≤ 1 := by
  apply (bound _ _ zero_le_one).mpr
  intro k
  have := (normZ u k 0).mpr (by rw [Nat.add_zero,← value]; exact coord _ _)
  simpa [dy] using this
theorem fullZ (u : Address) : ¬ ‖Z u‖ ≤ dy 1 := by
  intro h
  have g : ‖X u‖ ≤ dy (val u+1) := (bound _ _ (dypos _).le).mpr fun k => (normZ u k 1).mp ((coord _ _).trans h)
  rw [value] at g
  exact (strictDy _).not_ge g
theorem moveZ (u : Address) (d : Digit) (k : Grid) :
    op d.1 d.2 (Z u) k = (2:K)^(val (u++[d]) - val u) * Z (u++[d]) k := by
  have a := valMono u [d]
  have e : op d.1 d.2 (Z u) k = ((2:K)^val u)⁻¹ * X (u++[d]) k := by
    rw [R18.move]; unfold Z; rw [map_smul]; rfl
  rw [e,backX (u++[d])]
  have s : (2:K)^val (u++[d]) = 2^val u * 2^(val (u++[d]) - val u) := by rw [← pow_add]; congr 1; omega
  rw [s]
  field_simp [two0]

def num (u : Address) : ℕ → ℤ := Classical.choose (tracked (Z u) (sizeZ u))
theorem numT (u : Address) : Tracks (Z u) (num u) := Classical.choose_spec (tracked (Z u) (sizeZ u))
abbrev V (u : Address) := vec (num u)

/-- integers of one state and the next -/
theorem link30 (u : Address) (d : Digit) (p : Prof (Z u) 0) (k : ℕ) (hk : k < 49) :
    (256:ℤ) ∣ 2^(val (u++[d]) - val u) * num (u++[d]) k - row d.1 d.2 (num u) k := by
  have a := rowNear d.1 d.2 p (numT u) k hk
  rw [moveZ] at a
  have b := numT (u++[d]) k hk
  have i1 : ‖(2:K)^(val (u++[d]) - val u)‖ ≤ dy 0 := by rw [nrm]; exact down (Nat.zero_le _)
  have c := term (c:=8) i1 b (by omega)
  have s := subB a c
  have e : (2:K)^(val (u++[d]) - val u) * Z (u++[d]) (k/7,k%7) - (row d.1 d.2 (num u) k : K) -
      (2:K)^(val (u++[d]) - val u) * (Z (u++[d]) (k/7,k%7) - (num (u++[d]) k : K)) =
      ((2^(val (u++[d]) - val u) * num (u++[d]) k - row d.1 d.2 (num u) k : ℤ) : K) := by push_cast; ring
  rw [e] at s
  simpa using (normIff _ _).mp s

/-- `v` comes from a vector of the table in one level -/
def Pre (v : List ℤ) := ∃ z : List ℤ, ∃ u, u < 4 ∧ Prof30 z ∧ Near 64 (dbl v) ((tt u).map fun a => dot a z)
structure S (u : Address) : Prop where
  prof : Prof (Z u) 0
  pre : 1 ≤ u.length → Pre (V u)
  good : 2 ≤ u.length → Good (V u)

theorem flatNear {u : Address} {d : Digit} (p : Prof (Z u) 0) (h : val (u++[d]) = val u) :
    Near 64 (dbl (V (u++[d]))) ((tt (dn d)).map fun a => dot a (dbl (V u))) := by
  have r := rowsNear d.1 d.2 (profInt p (numT u)) 1 (m:=num (u++[d])) (fun k hk => by
    have := link30 u d p k hk
    rwa [h,Nat.sub_self,pow_zero] at this)
  rw [act_dbl]
  have g {a b : List ℤ} (q : Near 64 (a.map (1*·)) b) : Near 64 (dbl a) (dbl b) := by
    induction a generalizing b with
    | nil => cases q; exact .nil
    | cons x a ih => cases q with | cons c q => exact .cons (by simpa using c.mu 2) (ih q)
  exact g r
theorem riseNear {u : Address} {d : Digit} (p : Prof (Z u) 0) (h : val (u++[d]) = val u + 1) :
    Near 64 (dbl (V (u++[d]))) ((tt (dn d)).map fun a => dot a (V u)) :=
  rowsNear d.1 d.2 (profInt p (numT u)) 2 (m:=num (u++[d])) (fun k hk => by
    have := link30 u d p k hk
    rwa [show val (u++[d]) - val u = 1 by omega,pow_one] at this)

theorem oddPlaces : ∀ k : Fin 49, pw k.val = 0 → ∃ i ∈ posZ, posJ.getD i 0 = k.val ∧ i < 30 := by decide +kernel
theorem labZero : lab 0 = List.replicate 11 0 := by decide +kernel
/-- a normalized state has an odd coefficient, so its parity vector is not zero -/
theorem primitive {u : Address} (p : Prof (Z u) 0) : ¬ Par (V u) (lab 0) := by
  intro h
  apply fullZ u
  apply (bound _ _ (dypos _).le).mpr
  intro k
  have pk := p k
  rw [Nat.zero_add] at pk
  by_cases z : 1 ≤ q k
  · exact pk.trans (down z)
  have r : rad k ≤ 6 := by by_contra! r; rw [qHigh k (by omega)] at z; omega
  unfold rad at r
  have hc : 7*k.1+k.2 < 49 := by omega
  have ek : k = ((7*k.1+k.2)/7,(7*k.1+k.2)%7) := Prod.ext (by dsimp; omega) (by dsimp; omega)
  have w : pw (7*k.1+k.2) = 0 := by rw [← pwq _ hc,← ek]; omega
  obtain ⟨i,hi,e,i30⟩ := oddPlaces ⟨_,hc⟩ w
  have even : (2:ℤ) ∣ num u (7*k.1+k.2) := by
    unfold Par Lab pick at h
    rw [labZero] at h
    have g (l : List ℕ) (m : ℕ) (q : List.Forall₂ (fun (b : ℕ) (x : ℤ) => (2:ℤ) ∣ x - 1*b) (List.replicate m 0)
        (l.map fun i => (V u).getD i 0)) (i : ℕ) (hi : i ∈ l) : (2:ℤ) ∣ (V u).getD i 0 := by
      induction l generalizing m with
      | nil => cases hi
      | cons a l ih => cases m with
        | zero => cases q
        | succ m =>
          rw [List.replicate_succ] at q
          cases q with | cons c q =>
            rcases List.mem_cons.mp hi with rfl|hi
            · simpa using c
            · exact ih m q hi
    have t := g posZ 11 h i hi
    have len : i < posJ.length := by simpa [posJ] using i30
    unfold V vec at t
    rw [List.getD_eq_getElem?_getD,List.getElem?_map,List.getElem?_eq_getElem len] at t
    rw [List.getD_eq_getElem?_getD,List.getElem?_eq_getElem len] at e
    simp only [Option.map_some,Option.getD_some] at t e
    rwa [e] at t
  have t := numT u _ hc
  rw [← ek] at t
  have e2 : Z u k = (Z u k - (num u (7*k.1+k.2) : K)) + (num u (7*k.1+k.2) : K) := by ring
  rw [e2]
  exact (Padic.nonarchimedean _ _).trans (max_le (t.trans (down (by omega))) ((normIff _ _).mpr (by simpa using even)))

theorem profNext {u : Address} {d : Digit} (p : Prof (Z u) 0) (h : val (u++[d]) ≤ val u + 1) : Prof (Z (u++[d])) 0 := by
  have a := valMono u [d]
  have y : ‖op d.1 d.2 (Z u)‖ ≤ dy (val (u++[d]) - val u) := by
    apply (bound _ _ (dypos _).le).mpr
    intro k
    rw [moveZ]
    have z : ‖Z (u++[d]) k‖ ≤ dy 0 := by simpa [dy] using (coord _ k).trans (sizeZ (u++[d]))
    exact term (nrm _).le z (by omega)
  have r := profStep d.1 d.2 p (show val (u++[d]) - val u ≤ 1 by omega) y
  intro k
  have t := r k
  rw [moveZ,norm_mul,nrm,← dyadd] at t
  rw [Nat.zero_add]
  exact (mul_le_mul_iff_of_pos_left (dypos _)).mp t

theorem sepGood (u d : ℕ) (hu : u < 4) (hd : d < 4) : sepRows u d = true ∧ sepBits u d = true := by
  have a := sepRowsGood
  simp only [List.all_eq_true,List.mem_range] at a
  exact ⟨a u hu d hd,sepBitsGood ⟨u,hu⟩ ⟨d,hd⟩⟩

/-- **No jump by 2 from the third level on.** -/
theorem jumpLate {u : Address} (s : S u) (h : 2 ≤ u.length) (d : Digit) : val (u++[d]) ≤ val u + 1 := by
  by_contra! j
  have hh : Half (dn d) (V u) (lab 0) := by
    have r := rowsNear d.1 d.2 (profInt s.prof (numT u)) 4 (m:=fun k => 2^(val (u++[d]) - val u - 2) * num (u++[d]) k)
      (fun k hk => by
        have t := link30 u d s.prof k hk
        rwa [show (2:ℤ)^(val (u++[d]) - val u) = 4 * 2^(val (u++[d]) - val u - 2) by
          rw [show (4:ℤ) = 2^2 by norm_num,← pow_add]; congr 1; omega,mul_assoc] at t)
    have t := pick_near r posZ
    unfold Half Lab tz
    rw [pick_row,labZero]
    have g (l : List ℕ) (m : ℕ) (hm : l.length = m) (A B : List ℤ) (q : Near 64 (l.map fun i => (A.map (4*·)).getD i 0) (l.map fun i => B.getD i 0)) :
        List.Forall₂ (fun (b : ℕ) (x : ℤ) => (4:ℤ) ∣ x - 2*b) (List.replicate m 0) (l.map fun i => B.getD i 0) := by
      induction l generalizing m with
      | nil => subst hm; exact .nil
      | cons a l ih =>
        subst hm
        rw [List.length_cons,List.replicate_succ]
        cases q with | cons c q =>
          refine .cons ?_ (ih _ rfl q)
          have f : (4:ℤ) ∣ (A.map (4*·)).getD a 0 := by
            simp only [List.getD_eq_getElem?_getD,List.getElem?_map]
            cases A[a]? <;> simp
          have c' : (4:ℤ) ∣ (A.map (4*·)).getD a 0 - B.getD a 0 := Dvd.dvd.trans (by norm_num) c
          have := dvd_sub f c'
          simpa using this
    exact g posZ 11 (by decide +kernel) _ _ t
  obtain ⟨z,c,hc,pz,nz⟩ := s.pre (by omega)
  obtain ⟨r1,r2⟩ := sepGood c (dn d) hc (dnLt d)
  obtain ⟨a,ha,pa⟩ := before (tablesOf tablesGood) hc (dnLt d) r1 r2 pz nz (by omega : 0 < 9) hh
  cases a with
  | zero => exact primitive s.prof pa
  | succ a =>
    obtain ⟨rows,hr,_⟩ := s.good h a (dn d) 0 (by omega) (dnLt d) (by omega) pa hh
    rw [noZero ⟨a+1,ha⟩ ⟨dn d,dnLt d⟩] at hr
    cases hr

/-! ### the first two levels are flat -/
def seedN (c : ℕ) : ℤ := (if c = 0 then 1 else 0) + Val.tauZ (c/7) (c%7)
theorem seedTracks : Tracks Page.blank seedN := by
  intro c hc
  have e : Page.blank (c/7,c%7) = (seedN c : K) := by
    change Page.init _ + tau (c/7,c%7) = _
    rw [Val.tauIs _ _ (by omega) (by omega)]
    unfold Page.init seedN
    by_cases z : c = 0
    · subst z; simp
    · rw [ite_eq_right (by intro h; have a := congrArg Prod.fst h; have b := congrArg Prod.snd h; dsimp at a b; omega),
        ite_eq_right z]; push_cast; ring
  rw [e,sub_self,norm_zero]; exact (dypos _).le
def w1 : Bool → Bool → ℕ | false,false => 0 | false,true => 1 | true,false => 0 | true,true => 0
def w2 : Bool → Bool → Bool → Bool → ℕ
  | false,false,false,false => 0
  | false,false,false,true => 1
  | false,false,true,false => 0
  | false,false,true,true => 0
  | false,true,false,false => 0
  | false,true,false,true => 7
  | false,true,true,false => 8
  | false,true,true,true => 0
  | true,false,false,false => 0
  | true,false,false,true => 1
  | true,false,true,false => 0
  | true,false,true,true => 0
  | true,true,false,false => 1
  | true,true,false,true => 1
  | true,true,true,false => 0
  | true,true,true,true => 1
theorem odd1 : ∀ e f : Bool, w1 e f < 49 ∧ row e f seedN (w1 e f) % 2 = 1 := by decide +kernel
theorem odd2 : ∀ a b e f : Bool, w2 a b e f < 49 ∧ row e f (row a b seedN) (w2 a b e f) % 2 = 1 := by decide +kernel

theorem valZero {u : Address} {n : ℕ → ℤ} (t : Tracks (X u) n) (k : ℕ) (hk : k < 49) (o : n k % 2 = 1) : val u = 0 := by
  by_contra z
  have a : ‖X u (k/7,k%7)‖ ≤ dy 1 := ((coord _ _).trans (value u).le).trans (down (by omega))
  have b := subB a ((t k hk).trans (down (by omega : 1 ≤ 8)))
  rw [sub_sub_cancel] at b
  have := (normIff _ _).mp b
  omega
theorem profTrack (e f : Bool) {x : F} {n : ℕ → ℤ} (p : Prof x 0) (t : Tracks x n) : Tracks (op e f x) (row e f n) :=
  fun k hk => rowNear e f p t k hk
theorem first (d : Digit) : Tracks (X [d]) (row d.1 d.2 seedN) ∧ val [d] = 0 := by
  have t : Tracks (X [d]) (row d.1 d.2 seedN) := profTrack d.1 d.2 seed seedTracks
  exact ⟨t,valZero t _ (odd1 d.1 d.2).1 (odd1 d.1 d.2).2⟩
theorem zOfZero {u : Address} (h : val u = 0) : Z u = X u := by unfold Z; rw [h,pow_zero,inv_one,one_smul]
theorem S0 : S [] := ⟨by rw [zOfZero initialVal]; exact seed,fun h => by simp at h,fun h => by simp at h⟩
theorem second (c d : Digit) : val ([c]++[d]) = 0 := by
  have p : Prof (X [c]) 0 := by
    have := profNext (u:=[]) (d:=c) S0.prof (by rw [List.nil_append,(first c).2]; omega)
    rwa [List.nil_append,zOfZero (first c).2] at this
  have t : Tracks (X ([c]++[d])) (row d.1 d.2 (row c.1 c.2 seedN)) := by
    rw [R18.move]; exact profTrack d.1 d.2 p (first c).1
  exact valZero t _ (odd2 c.1 c.2 d.1 d.2).1 (odd2 c.1 c.2 d.1 d.2).2

theorem jump {u : Address} (s : S u) (d : Digit) : val (u++[d]) ≤ val u + 1 := by
  match u with
  | [] => rw [List.nil_append,(first d).2]; omega
  | [c] => rw [second c d]; omega
  | a::b::u => exact jumpLate s (by simp) d

theorem next {u : Address} (s : S u) (d : Digit) : S (u++[d]) := by
  have j := jump s d
  have a := valMono u [d]
  have T := tablesOf tablesGood
  have pv : Prof30 (V u) := prof30 (profInt s.prof (numT u))
  by_cases h : val (u++[d]) = val u
  · have n := flatNear s.prof h
    refine ⟨profNext s.prof j,fun _ => ⟨_,_,dnLt d,prof30dbl pv,n⟩,fun l => ?_⟩
    obtain ⟨z,c,hc,pz,nz⟩ := s.pre (by simp at l; omega)
    exact entryGood T hc (dnLt d) (entriesGood ⟨c,hc⟩ ⟨dn d,dnLt d⟩) pz nz n
  · have h : val (u++[d]) = val u + 1 := by omega
    have n := riseNear s.prof h
    have l : 2 ≤ u.length := by
      by_contra! l
      match u with
      | [] => rw [List.nil_append,(first d).2] at h; omega
      | [c] => rw [second c d] at h; omega
      | a::b::u => simp at l
    refine ⟨profNext s.prof j,fun _ => ⟨_,_,dnLt d,pv,n⟩,fun _ => ?_⟩
    obtain ⟨z,c,hc,pz,nz⟩ := s.pre (by omega)
    refine stepGood T stepsGood (dnLt d) pv n (s.good l) fun b hb pb => ?_
    have hh : Half (dn d) (V u) (lab (b+1)) := by
      unfold Half tz
      rw [pick_row]
      have t := pick_near n.sy posZ
      change Near 64 _ (pick (dbl (V (u++[d])))) at t
      rw [pick_dbl] at t
      unfold Par at pb
      have g {l : List ℕ} {A B : List ℤ} (x : Lab 2 1 l A) (y : Near 64 B (dbl A)) : Lab 4 2 l B := by
        induction x generalizing B with
        | nil => cases y; exact .nil
        | cons x h ih => cases y with | cons c y =>
            refine .cons ?_ (ih y)
            unfold Cong at c
            dsimp only at c ⊢
            omega
      exact g pb t
    obtain ⟨r1,r2⟩ := sepGood c (dn d) hc (dnLt d)
    obtain ⟨a,ha,pa⟩ := before T hc (dnLt d) r1 r2 pz nz (by omega : b+1 < 9) hh
    cases a with
    | zero => exact absurd pa (primitive s.prof)
    | succ a => exact ⟨a,by omega,pa,hh⟩

theorem all (u : Address) : S u := by
  induction u using List.reverseRecOn with
  | nil => exact S0
  | append_singleton u d ih => exact next ih d

/-- **Theorem 8.21(a).** On the blank page with b = 2 the power of 2 never rises by more than 1 in one level. -/
theorem unitJump : R18.UnitJump := fun u d => jump (all u) d
/-- **Theorem 8.21(b).** The share of the bubbles for 2^k colours decays exponentially, with no assumption. -/
theorem decay (k j : ℕ) (h : R18.stride*j+6 ≤ k) : (volume (Share.region k)).toReal ≤ factor^j :=
  R18.unitExponential unitJump k j h
/-- Part (b) as printed: for `2^K` colours, `Share.region (K-1)` is the union of the bubbles. -/
theorem printed (K : ℕ) (h : 7 ≤ K) :
    (volume (Share.region (K-1))).toReal ≤ (1 - 1/(10*4^64) : ℝ)^((K-7)/178257920) := by
  have s : R18.stride = 178257920 := by decide
  have f : factor = (1 - 1/(10*4^64) : ℝ) := by norm_num [factor,saving]
  have r := decay (K-1) ((K-7)/178257920) (by
    rw [s]; have := Nat.mul_div_le (K-7) 178257920; omega)
  rwa [f] at r
#print axioms UnitStep.unitJump
#print axioms UnitStep.decay
#print axioms UnitStep.printed
end
end UnitStep
