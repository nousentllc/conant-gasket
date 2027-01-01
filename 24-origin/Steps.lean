import Formula
open Residue
namespace Cal
set_option maxHeartbeats 4000000
set_option maxRecDepth 4096
theorem check0 : ∀ i j : Fin 6,
    (signed (readV v0) i j - readV v1 i j) % 8 = 0 := by decide +kernel
theorem check1 : ∀ i j : Fin 6,
    (signed (readV v1) i j - readV v2 i j) % 8 = 0 := by decide +kernel
theorem check2 : ∀ i j : Fin 6,
    (signed (readV v2) i j - readV v3 i j) % 8 = 0 := by decide +kernel
theorem check3 : ∀ i j : Fin 6,
    (letter false true (readV v3) i j - readV v4 i j) % 8 = 0 := by decide +kernel
theorem check4 : ∀ i j : Fin 6,
    (letter false true (readV v4) i j - readV v5 i j) % 8 = 0 := by decide +kernel
theorem check5 : ∀ i j : Fin 6,
    (letter true true (readV v5) i j - readV v6 i j) % 8 = 0 := by decide +kernel
theorem check6 : ∀ i j : Fin 6,
    (letter false true (readV v6) i j - readV v7 i j) % 8 = 0 := by decide +kernel
theorem check7 : ∀ i j : Fin 6,
    (letter true true (readV v7) i j - readV v8 i j) % 8 = 0 := by decide +kernel
end Cal
