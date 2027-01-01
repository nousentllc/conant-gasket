import RiseCert
/-! Finite checks by the kernel: the entry implications, one theorem for each pair of digits. -/
namespace UnitStep
set_option maxHeartbeats 8000000
set_option maxRecDepth 20000
theorem entry00 : entryOK 0 0 = true := by decide +kernel
theorem entry01 : entryOK 0 1 = true := by decide +kernel
theorem entry02 : entryOK 0 2 = true := by decide +kernel
theorem entry03 : entryOK 0 3 = true := by decide +kernel
theorem entry10 : entryOK 1 0 = true := by decide +kernel
theorem entry11 : entryOK 1 1 = true := by decide +kernel
theorem entry12 : entryOK 1 2 = true := by decide +kernel
theorem entry13 : entryOK 1 3 = true := by decide +kernel
theorem entry20 : entryOK 2 0 = true := by decide +kernel
theorem entry21 : entryOK 2 1 = true := by decide +kernel
theorem entry22 : entryOK 2 2 = true := by decide +kernel
theorem entry23 : entryOK 2 3 = true := by decide +kernel
theorem entry30 : entryOK 3 0 = true := by decide +kernel
theorem entry31 : entryOK 3 1 = true := by decide +kernel
theorem entry32 : entryOK 3 2 = true := by decide +kernel
theorem entry33 : entryOK 3 3 = true := by decide +kernel
theorem entriesGood : ∀ u t : Fin 4, entryOK u.val t.val = true
  | 0, 0 => entry00
  | 0, 1 => entry01
  | 0, 2 => entry02
  | 0, 3 => entry03
  | 1, 0 => entry10
  | 1, 1 => entry11
  | 1, 2 => entry12
  | 1, 3 => entry13
  | 2, 0 => entry20
  | 2, 1 => entry21
  | 2, 2 => entry22
  | 2, 3 => entry23
  | 3, 0 => entry30
  | 3, 1 => entry31
  | 3, 2 => entry32
  | 3, 3 => entry33
end UnitStep
