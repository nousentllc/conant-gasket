import Bridge
import Exchange
namespace Atlas
open Gasket Gasket.Lineage Gasket.Settlement
abbrev Row := Fin 3 → Nat
def ix (v : Vec 3) := (v 0).toNat + 2*(v 1).toNat + 4*(v 2).toNat
def unpack (r : Row) : Corners 3 := fun l v => (r l).testBit (ix v)
def mask (j : Fin 3) := if j.val == 0 then 85 else if j.val == 1 then 51 else 15
def copy (j : Fin 3) (e : Bool) (x : Nat) :=
  let a := x &&& mask j
  if e then a ||| (a <<< (2^j.val)) else a
def route (j : Fin 3) (e : Bool) (x : Nat) :=
  let a := x &&& mask j
  let b := (x >>> (2^j.val)) &&& mask j
  if e then a ^^^ b else b ||| (b <<< (2^j.val))
def net (d : Nat) : Gasket.Network.Graph 3 := fun j l => if (j.val+d)%3 == l.val then 1 else 0
def change (d : Nat) (j : Fin 3) (e : Bool) (r : Row) : Row := fun l =>
  copy j e (r l) ^^^ (if (j.val+d)%3 == l.val then route j e (r j) else 0)
theorem indexes (j : Fin 3) (y : Vec 3) :
    let m := ix y
    let t := 2^j.val
    ((mask j).testBit m = !y j) ∧
    (¬ y j = true → ix (replace y j false) = m ∧ ix (replace y j true) = t+m) ∧
    (y j = true → m ≥ t ∧ (mask j).testBit (m-t) = true ∧
      ix (replace y j false) = m-t ∧ ix (replace y j true) = m) ∧
    ((m ≥ t ∧ (mask j).testBit (m-t) = true) → y j = true) := by
  have h : j = 0 ∨ j = 1 ∨ j = 2 := by omega
  rcases h with rfl|rfl|rfl <;>
    cases a : y 0 <;> cases b : y 1 <;> cases c : y 2 <;>
    simp only [ix,replace,show (0 : Fin 3) ≠ 1 by decide,show (0 : Fin 3) ≠ 2 by decide,
      show (1 : Fin 3) ≠ 0 by decide,show (1 : Fin 3) ≠ 2 by decide,
      show (2 : Fin 3) ≠ 0 by decide,show (2 : Fin 3) ≠ 1 by decide,
      ite_true, ite_false,a,b,c] <;> decide

theorem decoder (d : Nat) (j : Fin 3) (e : Bool) (r : Row) :
    unpack (change d j e r) = update (net d) j e (unpack r) := by
  funext l y
  have ⟨a,b,c,f⟩ := indexes j y
  have eq (x : Nat) :
      (copy j e x).testBit (ix y) =
        (if y j then e && x.testBit (ix (replace y j false)) else x.testBit (ix (replace y j false))) ∧
      (route j e x).testBit (ix y) =
        (if y j then !e && x.testBit (ix (replace y j true)) else
        ((e && x.testBit (ix (replace y j false))) ^^ x.testBit (ix (replace y j true)))) := by
    cases h : y j
    · obtain ⟨u,v⟩ := b (by simp [h])
      have t : ¬ (ix y ≥ 2^j.val ∧ (mask j).testBit (ix y-2^j.val) = true) :=
        fun p => Bool.noConfusion (h.symm.trans (f p))
      cases e <;> simp [copy,route,Nat.testBit_or,Nat.testBit_and,Nat.testBit_shiftLeft,
        Nat.testBit_shiftRight,Nat.testBit_xor,a,h,u,v] <;> exact fun i _ k => False.elim (t ⟨i,k⟩)
    · obtain ⟨le,t,u,v⟩ := c h
      cases e <;> simp [copy,route,Nat.testBit_or,Nat.testBit_and,Nat.testBit_shiftLeft,
        Nat.testBit_shiftRight,Nat.testBit_xor,a,h,u,v,le,t,Nat.add_sub_of_le le]
  unfold unpack change update
  rw [Nat.testBit_xor,(eq _).1]
  by_cases hit : (j.val+d)%3 == l.val
  · rw [ite_eq_left hit,(eq _).2,net,ite_eq_left hit]
    simp [Gasket.Machine.bit]
  · rw [ite_eq_right hit,net,ite_eq_right hit]
    simp [Gasket.Machine.bit]
end Atlas
