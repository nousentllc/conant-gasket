import Formula
namespace R21
set_option maxHeartbeats 16000000
set_option maxRecDepth 8192
def edge (f : Bool) (a b : Cal.Matrix) : Prop :=
  ∀ i j : Fin 6, (Cal.letter false f a i j - b i j) % 16 = 0
instance (f : Bool) (a b : Cal.Matrix) : Decidable (edge f a b) := by unfold edge; infer_instance
def level (a : Cal.Matrix) (s : ℕ) : Prop :=
  (∀ i j : Fin 6, a i j % (2^s) = 0) ∧ (∃ i j : Fin 6, a i j % (2^(s+1)) ≠ 0)
instance (a : Cal.Matrix) (s : ℕ) : Decidable (level a s) := by unfold level; infer_instance

def C0 : ℕ → ℕ → ℤ
  | 0, 0 => 2
  | 0, 2 => 1
  | 1, 0 => 4
  | 1, 1 => 6
  | 2, 1 => 6
  | 3, 1 => 2
  | _, _ => 0
theorem depthC0 : level C0 0 := by decide +kernel
def C1 : ℕ → ℕ → ℤ
  | 0, 0 => 8
  | 0, 1 => 6
  | 0, 2 => 4
  | 1, 0 => 8
  | 1, 2 => 4
  | 2, 1 => 8
  | 2, 2 => 4
  | 2, 3 => 8
  | 3, 0 => 4
  | 3, 1 => 12
  | 3, 2 => 4
  | _, _ => 0
theorem stepC1 : edge false C0 C1 := by decide +kernel
theorem depthC1 : level C1 1 := by decide +kernel
def C2 : ℕ → ℕ → ℤ
  | 0, 1 => 8
  | 0, 2 => 8
  | 1, 0 => 8
  | 3, 0 => 8
  | 3, 1 => 8
  | _, _ => 0
theorem stepC2 : edge true C1 C2 := by decide +kernel
theorem depthC2 : level C2 3 := by decide +kernel
def FC0 : ℕ → ℕ → ℤ
  | 0, 0 => 7
  | 1, 1 => 7
  | 2, 1 => 5
  | 2, 2 => 4
  | 3, 1 => 1
  | _, _ => 0
theorem depthFC0 : level FC0 0 := by decide +kernel
def FC1 : ℕ → ℕ → ℤ
  | 0, 0 => 14
  | 0, 1 => 7
  | 1, 0 => 12
  | 1, 1 => 10
  | 1, 2 => 6
  | 2, 1 => 2
  | 2, 2 => 2
  | 3, 0 => 12
  | 3, 1 => 6
  | 3, 2 => 10
  | 4, 0 => 8
  | 4, 2 => 8
  | _, _ => 0
theorem stepFC1 : edge false FC0 FC1 := by decide +kernel
theorem depthFC1 : level FC1 0 := by decide +kernel
def FC2 : ℕ → ℕ → ℤ
  | 0, 0 => 8
  | 0, 1 => 14
  | 0, 3 => 8
  | 1, 2 => 12
  | 2, 1 => 8
  | 2, 2 => 4
  | 2, 3 => 8
  | 3, 0 => 12
  | 3, 1 => 4
  | 3, 2 => 4
  | _, _ => 0
theorem stepFC2 : edge false FC1 FC2 := by decide +kernel
theorem depthFC2 : level FC2 1 := by decide +kernel
def FC3 : ℕ → ℕ → ℤ
  | 0, 0 => 8
  | 1, 0 => 8
  | 1, 2 => 8
  | 2, 0 => 8
  | 2, 1 => 8
  | _, _ => 0
theorem stepFC3 : edge true FC2 FC3 := by decide +kernel
theorem depthFC3 : level FC3 3 := by decide +kernel
def RC0 : ℕ → ℕ → ℤ
  | 0, 0 => 14
  | 0, 2 => 1
  | 1, 1 => 14
  | 2, 1 => 10
  | 2, 2 => 8
  | 3, 1 => 2
  | _, _ => 0
theorem depthRC0 : level RC0 0 := by decide +kernel
def RC1 : ℕ → ℕ → ℤ
  | 0, 0 => 12
  | 0, 1 => 14
  | 0, 2 => 4
  | 1, 0 => 8
  | 1, 1 => 4
  | 1, 2 => 12
  | 2, 1 => 4
  | 2, 2 => 4
  | 3, 0 => 8
  | 3, 1 => 12
  | 3, 2 => 4
  | _, _ => 0
theorem stepRC1 : edge false RC0 RC1 := by decide +kernel
theorem depthRC1 : level RC1 1 := by decide +kernel
def RC2 : ℕ → ℕ → ℤ
  | 0, 1 => 12
  | 1, 2 => 8
  | 2, 2 => 8
  | 3, 0 => 8
  | 3, 1 => 8
  | 3, 2 => 8
  | _, _ => 0
theorem stepRC2 : edge false RC1 RC2 := by decide +kernel
theorem depthRC2 : level RC2 2 := by decide +kernel
def RC3 : ℕ → ℕ → ℤ
  | _, _ => 0
theorem stepRC3 : edge true RC2 RC3 := by decide +kernel
theorem zeroRC3 : ∀ i j : Fin 6, RC3 i j = 0 := by decide +kernel
