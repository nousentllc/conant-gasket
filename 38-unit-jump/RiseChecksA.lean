import RiseCert
/-! Finite checks by the kernel: the product tables, the separators and the 144 step implications. -/
namespace UnitStep
set_option maxHeartbeats 8000000
set_option maxRecDepth 20000
theorem tablesGood : tablesOK = true := by decide +kernel
theorem sepRowsGood : ((List.range 4).all fun u => (List.range 4).all fun d => sepRows u d) = true := by decide +kernel
theorem bits00 : sepBits 0 0 = true := by decide +kernel
theorem bits01 : sepBits 0 1 = true := by decide +kernel
theorem bits02 : sepBits 0 2 = true := by decide +kernel
theorem bits03 : sepBits 0 3 = true := by decide +kernel
theorem bits10 : sepBits 1 0 = true := by decide +kernel
theorem bits11 : sepBits 1 1 = true := by decide +kernel
theorem bits12 : sepBits 1 2 = true := by decide +kernel
theorem bits13 : sepBits 1 3 = true := by decide +kernel
theorem bits20 : sepBits 2 0 = true := by decide +kernel
theorem bits21 : sepBits 2 1 = true := by decide +kernel
theorem bits22 : sepBits 2 2 = true := by decide +kernel
theorem bits23 : sepBits 2 3 = true := by decide +kernel
theorem bits30 : sepBits 3 0 = true := by decide +kernel
theorem bits31 : sepBits 3 1 = true := by decide +kernel
theorem bits32 : sepBits 3 2 = true := by decide +kernel
theorem bits33 : sepBits 3 3 = true := by decide +kernel
theorem sepBitsGood : ∀ u d : Fin 4, sepBits u.val d.val = true
  | 0, 0 => bits00
  | 0, 1 => bits01
  | 0, 2 => bits02
  | 0, 3 => bits03
  | 1, 0 => bits10
  | 1, 1 => bits11
  | 1, 2 => bits12
  | 1, 3 => bits13
  | 2, 0 => bits20
  | 2, 1 => bits21
  | 2, 2 => bits22
  | 2, 3 => bits23
  | 3, 0 => bits30
  | 3, 1 => bits31
  | 3, 2 => bits32
  | 3, 3 => bits33
theorem stepsGood : stepOK = true := by decide +kernel
end UnitStep
