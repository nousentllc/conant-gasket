import CutEquation
import CutLink
open Six Reach Formal PowerSeries CutOps
open Mult (Series)
namespace CutShift
noncomputable section

theorem gNZ (q : ℕ) : G q ≠ 0 := by
  intro h
  have hh := congrArg (coeff 1) h
  rw [G,map_sub,binom,Nat.choose_one_right,coeff_one,map_zero] at hh
  simp only [one_ne_zero,↓reduceIte,sub_zero] at hh
  exact (show (Cut.b q : K) ≠ 0 by exact_mod_cast (show Cut.b q ≠ 0 by unfold Cut.b; omega)) hh

theorem undoRoot (q : ℕ) : substG q (Cut.Z q) = X := by
  have h := congrArg (substG q) (Cut.rootLaw q)
  rw [map_pow,map_add,map_one,map_add,map_one,subX,G,E,add_sub_cancel] at h
  have eq := geom_sum₂_mul (1+substG q (Cut.Z q)) (1+(X:W)) (Cut.b q)
  rw [h,sub_self] at eq
  rcases mul_eq_zero.mp eq with bad|ok
  · have c := congrArg constantCoeff bad
    simp [substG,constHom,Cut.z0] at c
    unfold Cut.b at c
    omega
  · exact add_left_cancel (sub_eq_zero.mp ok)

theorem undo (q : ℕ) (f : W) :
    substG q (hom (Cut.Z q) (Cut.z0 q) f) = f := by
  change subst (G q) (subst (Cut.Z q) f) = f
  rw [subst_comp_subst_apply (HasSubst.of_constantCoeff_zero (a:=Cut.Z q) (Cut.z0 q))
    (HasSubst.of_constantCoeff_zero (a:=G q) (g0 q)),show subst (G q) (Cut.Z q) = X from undoRoot q]
  change MvPowerSeries.subst (fun _ : Unit => (X:W)) f = f
  have eq : (fun _ : Unit => (X:W)) = MvPowerSeries.X := by funext i; cases i; rfl
  rw [eq,MvPowerSeries.subst_self]; rfl

def B (q : ℕ) := H q - 1
theorem epsPull (q : ℕ) : B q * substG q (Cut.A q) = G q := by
  have h := congrArg (substG q) (Cut.epsilonLaw q)
  rw [map_mul,map_sub,subX,undoRoot,map_mul,subX,undoRoot] at h
  apply X_mul_cancel
  rw [← mul_assoc,show X * B q = G q-X by rw [B,mul_sub,mul_one,mul_comm,shift],h,mul_comm]

theorem clearJ (q e : ℕ) (f : W) (h : constantCoeff f = 0) :
    G q * J q e f = B q * S q e f := by
  apply X_mul_cancel
  rw [← mul_assoc,jLaw,h,map_zero,zero_mul,sub_zero,S,B,← shift]
  ring

theorem onAxis (q e : ℕ) (f : W) :
    J q e (Cut.A q*f) = S q e f := by
  apply mul_left_cancel₀ (gNZ q)
  rw [clearJ q e _ (by simp [Cut.a0]),S,S,map_mul,← epsPull q]
  ring

def swing (q : ℕ) (s : Series) := Ymap (substG q) (Xmap (substG q) s)
theorem undoY (q : ℕ) (s : Series) :
    Ymap (substG q) (Ymap (hom (Cut.Z q) (Cut.z0 q)) s) = s := by
  apply Formal.rows
  intro i
  rw [runY,runY,undo]

theorem undoTwo (q : ℕ) (s : Series) :
    swing q (CutEq.rot q (CutEq.rot q s)) = s := by
  rw [swing,CutEq.rot,CutEq.rot,Xmap,invol,undoY,invol,undoY]

theorem swProd (q : ℕ) (s t : Series) :
    swing q (prod s t) = prod (swing q s) (swing q t) := by
  rw [swing,xProduct,yProduct]; rfl
theorem swAdd (q : ℕ) (s t : Series) : swing q (s+t) = swing q s + swing q t := by
  have eq (u v : Series) : Formal.flip (u+v) = Formal.flip u + Formal.flip v := rfl
  simp only [swing,Xmap,eq,yAdd]
theorem swSub (q : ℕ) (s t : Series) : swing q (s-t) = swing q s - swing q t := by
  rw [eq_sub_iff_add_eq,← swAdd,sub_add_cancel]
theorem swA (q : ℕ) : swing q (CutEq.a q) = ax (substG q (Cut.A q)) := by
  unfold swing Xmap CutEq.a
  rw [show Formal.flip (ax (Cut.A q)) = ay (Cut.A q) from rfl,ayAxis]
  exact axFixed (substG q) (fun c => subst_C c) _
theorem swD (q : ℕ) : swing q (CutEq.d q) = ay (substG q (Cut.A q)) := by
  unfold swing Xmap CutEq.d ay
  rw [invol,axFixed (substG q) (fun c => subst_C c)]
  exact ayAxis _ _

def U (q : ℕ) := embed (ax (G q))
def V (q : ℕ) := embed (ay (G q))
def x (q : ℕ) := embed (ax (B q))
def y (q : ℕ) := embed (ay (B q))
def t (q : ℕ) := embed (Cut.coeff q)
def T (q : ℕ) := embed (swing q (Cut.coeff q))
theorem reg (q : ℕ) : Function.Injective (fun z => U q * V q * z) := by
  have u : U q ≠ 0 := by
    intro h
    have hh := congrArg (fun w => coeff 0 (coeff 1 w)) h
    simp only [U,read,ax,↓reduceIte,map_zero] at hh
    rw [G,map_sub,binom,Nat.choose_one_right,coeff_one] at hh
    simp at hh
    unfold Cut.b at hh
    omega
  have v : V q ≠ 0 := by rw [V,embedY]; exact (map_ne_zero_iff _ C_injective).mpr (gNZ q)
  exact fun _ _ h => mul_left_cancel₀ (mul_ne_zero u v) h

theorem star (q : ℕ) :
    (x q*y q + x q*V q*t q + U q*V q)*T q = U q*(y q+V q*t q) := by
  apply Ink.clearStar _ _ _ _ (embed (ax (substG q (Cut.A q)))) (embed (ay (substG q (Cut.A q))))
  · rw [U,x,embedX,embedX,embedX,← map_mul,epsPull]
  · rw [V,y,embedY,embedY,embedY,← map_mul,epsPull]
  · have h := congrArg (fun s => embed (swing q s)) (CutEq.doubleLaw q)
    simp only [CutEq.two,CutEq.inner,swSub,swProd,swAdd,swA,swD,undoTwo,
      map_sub,map_add,product] at h
    unfold T t
    linear_combination h
end
end CutShift
