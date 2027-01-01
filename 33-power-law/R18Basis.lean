import R18Block
open Reach Escape Page Ink MeasureTheory FloorBound Ladder Fast Six
namespace R18
noncomputable section
set_option maxHeartbeats 3000000
set_option maxRecDepth 4096
theorem basis0 (d : Digit) : ‖diff d (block 1)‖ ≤ dy 3 := by
  rcases d with ⟨_|_,_|_⟩
  · exact diffOf (link c1_0 (link c1_0 (link c1_0 (link c1_2 (link c4353_1 (link c19_1 (link c13090_3 (link c0_0 (link c0_2 (done 0)))))))))) (link c1_0 (link c1_0 (link c1_2 (link c4353_1 (link c19_1 (link c13090_3 (link c0_0 (link c0_2 (done 0)))))))))
  · exact diffOf (link c1_1 (link c3_0 (link c1_0 (link c1_2 (link c4353_1 (link c19_1 (link c13090_3 (link c0_0 (link c0_2 (done 0)))))))))) (link c1_0 (link c1_0 (link c1_2 (link c4353_1 (link c19_1 (link c13090_3 (link c0_0 (link c0_2 (done 0)))))))))
  · exact diffOf (link c1_2 (link c4353_0 (link c1_0 (link c1_2 (link c4353_1 (link c19_1 (link c13090_3 (link c0_0 (link c0_2 (done 0)))))))))) (link c1_0 (link c1_0 (link c1_2 (link c4353_1 (link c19_1 (link c13090_3 (link c0_0 (link c0_2 (done 0)))))))))
  · exact diffOf (link c1_3 (link c13058_0 (link c48_0 (link c4387_2 (link c4353_1 (link c19_1 (link c13090_3 (link c0_0 (link c0_2 (done 0)))))))))) (link c1_0 (link c1_0 (link c1_2 (link c4353_1 (link c19_1 (link c13090_3 (link c0_0 (link c0_2 (done 0)))))))))
theorem basis1 (d : Digit) : ‖diff d (block 2)‖ ≤ dy 3 := by
  rcases d with ⟨_|_,_|_⟩
  · exact diffOf (link c2_0 (link c0_0 (link c0_0 (link c0_2 (link c0_1 (link c0_1 (link c0_3 (link c0_0 (link c0_2 (done 0)))))))))) (link c2_0 (link c0_0 (link c0_2 (link c0_1 (link c0_1 (link c0_3 (link c0_0 (link c0_2 (done 0)))))))))
  · exact diffOf (link c2_1 (link c0_0 (link c0_0 (link c0_2 (link c0_1 (link c0_1 (link c0_3 (link c0_0 (link c0_2 (done 0)))))))))) (link c2_0 (link c0_0 (link c0_2 (link c0_1 (link c0_1 (link c0_3 (link c0_0 (link c0_2 (done 0)))))))))
  · exact diffOf (link c2_2 (link c3_0 (link c1_0 (link c1_2 (link c4353_1 (link c19_1 (link c13090_3 (link c0_0 (link c0_2 (done 0)))))))))) (link c2_0 (link c0_0 (link c0_2 (link c0_1 (link c0_1 (link c0_3 (link c0_0 (link c0_2 (done 0)))))))))
  · exact diffOf (link c2_3 (link c1_0 (link c1_0 (link c1_2 (link c4353_1 (link c19_1 (link c13090_3 (link c0_0 (link c0_2 (done 0)))))))))) (link c2_0 (link c0_0 (link c0_2 (link c0_1 (link c0_1 (link c0_3 (link c0_0 (link c0_2 (done 0)))))))))
theorem basis2 (d : Digit) : ‖diff d (block 4)‖ ≤ dy 3 := by
  rcases d with ⟨_|_,_|_⟩
  · exact diffOf (link c4_0 (link c0_0 (link c0_0 (link c0_2 (link c0_1 (link c0_1 (link c0_3 (link c0_0 (link c0_2 (done 0)))))))))) (link c4_0 (link c0_0 (link c0_2 (link c0_1 (link c0_1 (link c0_3 (link c0_0 (link c0_2 (done 0)))))))))
  · exact diffOf (link c4_1 (link c0_0 (link c0_0 (link c0_2 (link c0_1 (link c0_1 (link c0_3 (link c0_0 (link c0_2 (done 0)))))))))) (link c4_0 (link c0_0 (link c0_2 (link c0_1 (link c0_1 (link c0_3 (link c0_0 (link c0_2 (done 0)))))))))
  · exact diffOf (link c4_2 (link c6_0 (link c0_0 (link c0_2 (link c0_1 (link c0_1 (link c0_3 (link c0_0 (link c0_2 (done 0)))))))))) (link c4_0 (link c0_0 (link c0_2 (link c0_1 (link c0_1 (link c0_3 (link c0_0 (link c0_2 (done 0)))))))))
  · exact diffOf (link c4_3 (link c6_0 (link c0_0 (link c0_2 (link c0_1 (link c0_1 (link c0_3 (link c0_0 (link c0_2 (done 0)))))))))) (link c4_0 (link c0_0 (link c0_2 (link c0_1 (link c0_1 (link c0_3 (link c0_0 (link c0_2 (done 0)))))))))
theorem basis3 (d : Digit) : ‖diff d (block 8)‖ ≤ dy 3 := by
  rcases d with ⟨_|_,_|_⟩
  · exact diffOf (link c8_0 (link c0_0 (link c0_0 (link c0_2 (link c0_1 (link c0_1 (link c0_3 (link c0_0 (link c0_2 (done 0)))))))))) (link c8_0 (link c0_0 (link c0_2 (link c0_1 (link c0_1 (link c0_3 (link c0_0 (link c0_2 (done 0)))))))))
  · exact diffOf (link c8_1 (link c0_0 (link c0_0 (link c0_2 (link c0_1 (link c0_1 (link c0_3 (link c0_0 (link c0_2 (done 0)))))))))) (link c8_0 (link c0_0 (link c0_2 (link c0_1 (link c0_1 (link c0_3 (link c0_0 (link c0_2 (done 0)))))))))
  · exact diffOf (link c8_2 (link c4_0 (link c0_0 (link c0_2 (link c0_1 (link c0_1 (link c0_3 (link c0_0 (link c0_2 (done 0)))))))))) (link c8_0 (link c0_0 (link c0_2 (link c0_1 (link c0_1 (link c0_3 (link c0_0 (link c0_2 (done 0)))))))))
  · exact diffOf (link c8_3 (link c4_0 (link c0_0 (link c0_2 (link c0_1 (link c0_1 (link c0_3 (link c0_0 (link c0_2 (done 0)))))))))) (link c8_0 (link c0_0 (link c0_2 (link c0_1 (link c0_1 (link c0_3 (link c0_0 (link c0_2 (done 0)))))))))
theorem basis4 (d : Digit) : ‖diff d (block 16)‖ ≤ dy 3 := by
  rcases d with ⟨_|_,_|_⟩
  · exact diffOf (link c16_0 (link c4368_0 (link c4368_0 (link c4368_2 (link c4368_1 (link c13105_1 (link c13107_3 (link c51_0 (link c4386_2 (done 0)))))))))) (link c16_0 (link c4368_0 (link c4368_2 (link c4368_1 (link c13105_1 (link c13107_3 (link c51_0 (link c4386_2 (done 0)))))))))
  · exact diffOf (link c16_1 (link c13089_0 (link c2_0 (link c0_2 (link c0_1 (link c0_1 (link c0_3 (link c0_0 (link c0_2 (done 0)))))))))) (link c16_0 (link c4368_0 (link c4368_2 (link c4368_1 (link c13105_1 (link c13107_3 (link c51_0 (link c4386_2 (done 0)))))))))
  · exact diffOf (link c16_2 (link c4368_0 (link c4368_0 (link c4368_2 (link c4368_1 (link c13105_1 (link c13107_3 (link c51_0 (link c4386_2 (done 0)))))))))) (link c16_0 (link c4368_0 (link c4368_2 (link c4368_1 (link c13105_1 (link c13107_3 (link c51_0 (link c4386_2 (done 0)))))))))
  · exact diffOf (link c16_3 (link c13105_0 (link c4370_0 (link c4368_2 (link c4368_1 (link c13105_1 (link c13107_3 (link c51_0 (link c4386_2 (done 0)))))))))) (link c16_0 (link c4368_0 (link c4368_2 (link c4368_1 (link c13105_1 (link c13107_3 (link c51_0 (link c4386_2 (done 0)))))))))
theorem basis5 (d : Digit) : ‖diff d (block 32)‖ ≤ dy 3 := by
  rcases d with ⟨_|_,_|_⟩
  · exact diffOf (link c32_0 (link c51_0 (link c4386_0 (link c51_2 (link c17_1 (link c13090_1 (link c17_3 (link c51_0 (link c4386_2 (done 0)))))))))) (link c32_0 (link c51_0 (link c4386_2 (link c0_1 (link c0_1 (link c0_3 (link c0_0 (link c0_2 (done 0)))))))))
  · exact diffOf (link c32_1 (link c17_0 (link c4369_0 (link c4369_2 (link c17_1 (link c13090_1 (link c17_3 (link c51_0 (link c4386_2 (done 0)))))))))) (link c32_0 (link c51_0 (link c4386_2 (link c0_1 (link c0_1 (link c0_3 (link c0_0 (link c0_2 (done 0)))))))))
  · exact diffOf (link c32_2 (link c3_0 (link c1_0 (link c1_2 (link c4353_1 (link c19_1 (link c13090_3 (link c0_0 (link c0_2 (done 0)))))))))) (link c32_0 (link c51_0 (link c4386_2 (link c0_1 (link c0_1 (link c0_3 (link c0_0 (link c0_2 (done 0)))))))))
  · exact diffOf (link c32_3 (link c1_0 (link c1_0 (link c1_2 (link c4353_1 (link c19_1 (link c13090_3 (link c0_0 (link c0_2 (done 0)))))))))) (link c32_0 (link c51_0 (link c4386_2 (link c0_1 (link c0_1 (link c0_3 (link c0_0 (link c0_2 (done 0)))))))))
theorem basis6 (d : Digit) : ‖diff d (block 64)‖ ≤ dy 3 := by
  rcases d with ⟨_|_,_|_⟩
  · exact diffOf (link c64_0 (link c102_0 (link c85_0 (link c4471_2 (link c17_1 (link c13090_1 (link c17_3 (link c51_0 (link c4386_2 (done 0)))))))))) (link c64_0 (link c102_0 (link c85_2 (link c17_1 (link c13090_1 (link c17_3 (link c51_0 (link c4386_2 (done 0)))))))))
  · exact diffOf (link c64_1 (link c102_0 (link c85_0 (link c4471_2 (link c17_1 (link c13090_1 (link c17_3 (link c51_0 (link c4386_2 (done 0)))))))))) (link c64_0 (link c102_0 (link c85_2 (link c17_1 (link c13090_1 (link c17_3 (link c51_0 (link c4386_2 (done 0)))))))))
  · exact diffOf (link c64_2 (link c6_0 (link c0_0 (link c0_2 (link c0_1 (link c0_1 (link c0_3 (link c0_0 (link c0_2 (done 0)))))))))) (link c64_0 (link c102_0 (link c85_2 (link c17_1 (link c13090_1 (link c17_3 (link c51_0 (link c4386_2 (done 0)))))))))
  · exact diffOf (link c64_3 (link c6_0 (link c0_0 (link c0_2 (link c0_1 (link c0_1 (link c0_3 (link c0_0 (link c0_2 (done 0)))))))))) (link c64_0 (link c102_0 (link c85_2 (link c17_1 (link c13090_1 (link c17_3 (link c51_0 (link c4386_2 (done 0)))))))))
theorem basis7 (d : Digit) : ‖diff d (block 128)‖ ≤ dy 3 := by
  rcases d with ⟨_|_,_|_⟩
  · exact diffOf (link c128_0 (link c68_0 (link c102_0 (link c85_2 (link c17_1 (link c13090_1 (link c17_3 (link c51_0 (link c4386_2 (done 0)))))))))) (link c128_0 (link c68_0 (link c102_2 (link c0_1 (link c0_1 (link c0_3 (link c0_0 (link c0_2 (done 0)))))))))
  · exact diffOf (link c128_1 (link c68_0 (link c102_0 (link c85_2 (link c17_1 (link c13090_1 (link c17_3 (link c51_0 (link c4386_2 (done 0)))))))))) (link c128_0 (link c68_0 (link c102_2 (link c0_1 (link c0_1 (link c0_3 (link c0_0 (link c0_2 (done 0)))))))))
  · exact diffOf (link c128_2 (link c4_0 (link c0_0 (link c0_2 (link c0_1 (link c0_1 (link c0_3 (link c0_0 (link c0_2 (done 0)))))))))) (link c128_0 (link c68_0 (link c102_2 (link c0_1 (link c0_1 (link c0_3 (link c0_0 (link c0_2 (done 0)))))))))
  · exact diffOf (link c128_3 (link c4_0 (link c0_0 (link c0_2 (link c0_1 (link c0_1 (link c0_3 (link c0_0 (link c0_2 (done 0)))))))))) (link c128_0 (link c68_0 (link c102_2 (link c0_1 (link c0_1 (link c0_3 (link c0_0 (link c0_2 (done 0)))))))))
theorem basis8 (d : Digit) : ‖diff d (block 256)‖ ≤ dy 3 := by
  rcases d with ⟨_|_,_|_⟩
  · exact diffOf (link c256_0 (link c0_0 (link c0_0 (link c0_2 (link c0_1 (link c0_1 (link c0_3 (link c0_0 (link c0_2 (done 0)))))))))) (link c256_0 (link c0_0 (link c0_2 (link c0_1 (link c0_1 (link c0_3 (link c0_0 (link c0_2 (done 0)))))))))
  · exact diffOf (link c256_1 (link c272_0 (link c4368_0 (link c4368_2 (link c4368_1 (link c13105_1 (link c13107_3 (link c51_0 (link c4386_2 (done 0)))))))))) (link c256_0 (link c0_0 (link c0_2 (link c0_1 (link c0_1 (link c0_3 (link c0_0 (link c0_2 (done 0)))))))))
  · exact diffOf (link c256_2 (link c0_0 (link c0_0 (link c0_2 (link c0_1 (link c0_1 (link c0_3 (link c0_0 (link c0_2 (done 0)))))))))) (link c256_0 (link c0_0 (link c0_2 (link c0_1 (link c0_1 (link c0_3 (link c0_0 (link c0_2 (done 0)))))))))
  · exact diffOf (link c256_3 (link c272_0 (link c4368_0 (link c4368_2 (link c4368_1 (link c13105_1 (link c13107_3 (link c51_0 (link c4386_2 (done 0)))))))))) (link c256_0 (link c0_0 (link c0_2 (link c0_1 (link c0_1 (link c0_3 (link c0_0 (link c0_2 (done 0)))))))))
theorem basis9 (d : Digit) : ‖diff d (block 512)‖ ≤ dy 3 := by
  rcases d with ⟨_|_,_|_⟩
  · exact diffOf (link c512_0 (link c816_0 (link c4627_0 (link c4641_2 (link c4658_1 (link c13088_1 (link c17_3 (link c51_0 (link c4386_2 (done 0)))))))))) (link c512_0 (link c816_0 (link c4627_2 (link c802_1 (link c17_1 (link c13090_3 (link c0_0 (link c0_2 (done 0)))))))))
  · exact diffOf (link c512_1 (link c272_0 (link c4368_0 (link c4368_2 (link c4368_1 (link c13105_1 (link c13107_3 (link c51_0 (link c4386_2 (done 0)))))))))) (link c512_0 (link c816_0 (link c4627_2 (link c802_1 (link c17_1 (link c13090_3 (link c0_0 (link c0_2 (done 0)))))))))
  · exact diffOf (link c512_2 (link c816_0 (link c4627_0 (link c4641_2 (link c4658_1 (link c13088_1 (link c17_3 (link c51_0 (link c4386_2 (done 0)))))))))) (link c512_0 (link c816_0 (link c4627_2 (link c802_1 (link c17_1 (link c13090_3 (link c0_0 (link c0_2 (done 0)))))))))
  · exact diffOf (link c512_3 (link c272_0 (link c4368_0 (link c4368_2 (link c4368_1 (link c13105_1 (link c13107_3 (link c51_0 (link c4386_2 (done 0)))))))))) (link c512_0 (link c816_0 (link c4627_2 (link c802_1 (link c17_1 (link c13090_3 (link c0_0 (link c0_2 (done 0)))))))))
theorem basis10 (d : Digit) : ‖diff d (block 1024)‖ ≤ dy 3 := by
  rcases d with ⟨_|_,_|_⟩
  · exact diffOf (link c1024_0 (link c1632_0 (link c1285_0 (link c1633_2 (link c5204_1 (link c13351_1 (link c1650_3 (link c13383_0 (link c1287_2 (done 5988)))))))))) (link c1024_0 (link c1632_0 (link c1285_2 (link c5991_1 (link c1812_1 (link c13633_3 (link c13428_0 (link c5157_2 (done 5988)))))))))
  · exact diffOf (link c1024_1 (link c1632_0 (link c1285_0 (link c1633_2 (link c5204_1 (link c13351_1 (link c1650_3 (link c13383_0 (link c1287_2 (done 5988)))))))))) (link c1024_0 (link c1632_0 (link c1285_2 (link c5991_1 (link c1812_1 (link c13633_3 (link c13428_0 (link c5157_2 (done 5988)))))))))
  · exact diffOf (link c1024_2 (link c1632_0 (link c1285_0 (link c1633_2 (link c5204_1 (link c13351_1 (link c1650_3 (link c13383_0 (link c1287_2 (done 5988)))))))))) (link c1024_0 (link c1632_0 (link c1285_2 (link c5991_1 (link c1812_1 (link c13633_3 (link c13428_0 (link c5157_2 (done 5988)))))))))
  · exact diffOf (link c1024_3 (link c1632_0 (link c1285_0 (link c1633_2 (link c5204_1 (link c13351_1 (link c1650_3 (link c13383_0 (link c1287_2 (done 5988)))))))))) (link c1024_0 (link c1632_0 (link c1285_2 (link c5991_1 (link c1812_1 (link c13633_3 (link c13428_0 (link c5157_2 (done 5988)))))))))
theorem basis11 (d : Digit) : ‖diff d (block 2048)‖ ≤ dy 3 := by
  rcases d with ⟨_|_,_|_⟩
  · exact diffOf (link c2048_0 (link c1088_0 (link c1542_0 (link c1360_2 (link c6006_1 (link c13366_1 (link c13648_3 (link c13383_0 (link c1287_2 (done 5988)))))))))) (link c2048_0 (link c1088_0 (link c1542_2 (link c1365_1 (link c13364_1 (link c13648_3 (link c13383_0 (link c1287_2 (done 5988)))))))))
  · exact diffOf (link c2048_1 (link c1088_0 (link c1542_0 (link c1360_2 (link c6006_1 (link c13366_1 (link c13648_3 (link c13383_0 (link c1287_2 (done 5988)))))))))) (link c2048_0 (link c1088_0 (link c1542_2 (link c1365_1 (link c13364_1 (link c13648_3 (link c13383_0 (link c1287_2 (done 5988)))))))))
  · exact diffOf (link c2048_2 (link c1088_0 (link c1542_0 (link c1360_2 (link c6006_1 (link c13366_1 (link c13648_3 (link c13383_0 (link c1287_2 (done 5988)))))))))) (link c2048_0 (link c1088_0 (link c1542_2 (link c1365_1 (link c13364_1 (link c13648_3 (link c13383_0 (link c1287_2 (done 5988)))))))))
  · exact diffOf (link c2048_3 (link c1088_0 (link c1542_0 (link c1360_2 (link c6006_1 (link c13366_1 (link c13648_3 (link c13383_0 (link c1287_2 (done 5988)))))))))) (link c2048_0 (link c1088_0 (link c1542_2 (link c1365_1 (link c13364_1 (link c13648_3 (link c13383_0 (link c1287_2 (done 5988)))))))))
theorem basis12 (d : Digit) : ‖diff d (block 4096)‖ ≤ dy 3 := by
  rcases d with ⟨_|_,_|_⟩
  · exact diffOf (link c4096_0 (link c0_0 (link c0_0 (link c0_2 (link c0_1 (link c0_1 (link c0_3 (link c0_0 (link c0_2 (done 0)))))))))) (link c4096_0 (link c0_0 (link c0_2 (link c0_1 (link c0_1 (link c0_3 (link c0_0 (link c0_2 (done 0)))))))))
  · exact diffOf (link c4096_1 (link c256_0 (link c0_0 (link c0_2 (link c0_1 (link c0_1 (link c0_3 (link c0_0 (link c0_2 (done 0)))))))))) (link c4096_0 (link c0_0 (link c0_2 (link c0_1 (link c0_1 (link c0_3 (link c0_0 (link c0_2 (done 0)))))))))
  · exact diffOf (link c4096_2 (link c0_0 (link c0_0 (link c0_2 (link c0_1 (link c0_1 (link c0_3 (link c0_0 (link c0_2 (done 0)))))))))) (link c4096_0 (link c0_0 (link c0_2 (link c0_1 (link c0_1 (link c0_3 (link c0_0 (link c0_2 (done 0)))))))))
  · exact diffOf (link c4096_3 (link c256_0 (link c0_0 (link c0_2 (link c0_1 (link c0_1 (link c0_3 (link c0_0 (link c0_2 (done 0)))))))))) (link c4096_0 (link c0_0 (link c0_2 (link c0_1 (link c0_1 (link c0_3 (link c0_0 (link c0_2 (done 0)))))))))
theorem basis13 (d : Digit) : ‖diff d (block 8192)‖ ≤ dy 3 := by
  rcases d with ⟨_|_,_|_⟩
  · exact diffOf (link c8192_0 (link c768_0 (link c816_0 (link c4627_2 (link c802_1 (link c17_1 (link c13090_3 (link c0_0 (link c0_2 (done 0)))))))))) (link c8192_0 (link c768_0 (link c816_2 (link c4643_1 (link c2_1 (link c0_3 (link c0_0 (link c0_2 (done 0)))))))))
  · exact diffOf (link c8192_1 (link c256_0 (link c0_0 (link c0_2 (link c0_1 (link c0_1 (link c0_3 (link c0_0 (link c0_2 (done 0)))))))))) (link c8192_0 (link c768_0 (link c816_2 (link c4643_1 (link c2_1 (link c0_3 (link c0_0 (link c0_2 (done 0)))))))))
  · exact diffOf (link c8192_2 (link c768_0 (link c816_0 (link c4627_2 (link c802_1 (link c17_1 (link c13090_3 (link c0_0 (link c0_2 (done 0)))))))))) (link c8192_0 (link c768_0 (link c816_2 (link c4643_1 (link c2_1 (link c0_3 (link c0_0 (link c0_2 (done 0)))))))))
  · exact diffOf (link c8192_3 (link c256_0 (link c0_0 (link c0_2 (link c0_1 (link c0_1 (link c0_3 (link c0_0 (link c0_2 (done 0)))))))))) (link c8192_0 (link c768_0 (link c816_2 (link c4643_1 (link c2_1 (link c0_3 (link c0_0 (link c0_2 (done 0)))))))))
theorem basis14 (d : Digit) : ‖diff d (block 16384)‖ ≤ dy 3 := by
  rcases d with ⟨_|_,_|_⟩
  · exact diffOf (link c16384_0 (link c1536_0 (link c1360_0 (link c5910_2 (link c5189_1 (link c1797_1 (link c1635_3 (link c13428_0 (link c5157_2 (done 5988)))))))))) (link c16384_0 (link c1536_0 (link c1360_2 (link c6006_1 (link c13366_1 (link c13648_3 (link c13383_0 (link c1287_2 (done 5988)))))))))
  · exact diffOf (link c16384_1 (link c1536_0 (link c1360_0 (link c5910_2 (link c5189_1 (link c1797_1 (link c1635_3 (link c13428_0 (link c5157_2 (done 5988)))))))))) (link c16384_0 (link c1536_0 (link c1360_2 (link c6006_1 (link c13366_1 (link c13648_3 (link c13383_0 (link c1287_2 (done 5988)))))))))
  · exact diffOf (link c16384_2 (link c1536_0 (link c1360_0 (link c5910_2 (link c5189_1 (link c1797_1 (link c1635_3 (link c13428_0 (link c5157_2 (done 5988)))))))))) (link c16384_0 (link c1536_0 (link c1360_2 (link c6006_1 (link c13366_1 (link c13648_3 (link c13383_0 (link c1287_2 (done 5988)))))))))
  · exact diffOf (link c16384_3 (link c1536_0 (link c1360_0 (link c5910_2 (link c5189_1 (link c1797_1 (link c1635_3 (link c13428_0 (link c5157_2 (done 5988)))))))))) (link c16384_0 (link c1536_0 (link c1360_2 (link c6006_1 (link c13366_1 (link c13648_3 (link c13383_0 (link c1287_2 (done 5988)))))))))
theorem basis15 (d : Digit) : ‖diff d (block 32768)‖ ≤ dy 3 := by
  rcases d with ⟨_|_,_|_⟩
  · exact diffOf (link c32768_0 (link c1024_0 (link c1632_0 (link c1285_2 (link c5991_1 (link c1812_1 (link c13633_3 (link c13428_0 (link c5157_2 (done 5988)))))))))) (link c32768_0 (link c1024_0 (link c1632_2 (link c1365_1 (link c13364_1 (link c13648_3 (link c13383_0 (link c1287_2 (done 5988)))))))))
  · exact diffOf (link c32768_1 (link c1024_0 (link c1632_0 (link c1285_2 (link c5991_1 (link c1812_1 (link c13633_3 (link c13428_0 (link c5157_2 (done 5988)))))))))) (link c32768_0 (link c1024_0 (link c1632_2 (link c1365_1 (link c13364_1 (link c13648_3 (link c13383_0 (link c1287_2 (done 5988)))))))))
  · exact diffOf (link c32768_2 (link c1024_0 (link c1632_0 (link c1285_2 (link c5991_1 (link c1812_1 (link c13633_3 (link c13428_0 (link c5157_2 (done 5988)))))))))) (link c32768_0 (link c1024_0 (link c1632_2 (link c1365_1 (link c13364_1 (link c13648_3 (link c13383_0 (link c1287_2 (done 5988)))))))))
  · exact diffOf (link c32768_3 (link c1024_0 (link c1632_0 (link c1285_2 (link c5991_1 (link c1812_1 (link c13633_3 (link c13428_0 (link c5157_2 (done 5988)))))))))) (link c32768_0 (link c1024_0 (link c1632_2 (link c1365_1 (link c13364_1 (link c13648_3 (link c13383_0 (link c1287_2 (done 5988)))))))))
theorem basis (i : Fin 16) (d : Digit) : ‖diff d (block (2^i.val))‖ ≤ dy 3 := by
  fin_cases i
  · exact basis0 d
  · exact basis1 d
  · exact basis2 d
  · exact basis3 d
  · exact basis4 d
  · exact basis5 d
  · exact basis6 d
  · exact basis7 d
  · exact basis8 d
  · exact basis9 d
  · exact basis10 d
  · exact basis11 d
  · exact basis12 d
  · exact basis13 d
  · exact basis14 d
  · exact basis15 d
theorem rowMask : ∀ (i j a b : Fin 4),
    mask (2^(4*i.val+j.val)) a.val b.val = if a.val=i.val ∧ b.val=j.val then 4 else 0 := by decide +kernel
#print axioms R18.basis
