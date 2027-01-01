import Matching
import Witness
namespace Atlas
open Lineage.Histogram
set_option maxRecDepth 8192
set_option maxHeartbeats 100000
theorem fitLt {a b : Data} {k : ℕ} {x y : ℝ}
    (hx : x = hist (counts a) (8^17)) (hy : y = hist (counts b) (8^17))
    (lt : Lineage.Entropy.higher (counts b) (counts a)) (t : cert b k = true) : x < y :=
  lt_of_eq_of_lt hx (lt_of_lt_of_eq (compareBits lt t) hy.symm)
theorem stage0 : vector 0 = v0 := by rfl
theorem table0 : entropy D1.spec false 0 = hist (counts ordered0) (8^17) ∧ entropy D1.spec true 0 = hist (counts free0) (8^17) := realTable (by decide) stage0 chart0
theorem stage1 : vector 1 = v1 := (congrArg transfer stage0).trans move1
theorem table1 : entropy D1.spec false 1 = hist (counts ordered1) (8^17) ∧ entropy D1.spec true 1 = hist (counts free1) (8^17) := realTable (by decide) stage1 chart1
theorem stage2 : vector 2 = v2 := (congrArg transfer stage1).trans move2
theorem table2 : entropy D1.spec false 2 = hist (counts ordered2) (8^17) ∧ entropy D1.spec true 2 = hist (counts free2) (8^17) := realTable (by decide) stage2 chart2
theorem stage3 : vector 3 = v3 := (congrArg transfer stage2).trans move3
theorem table3 : entropy D1.spec false 3 = hist (counts ordered3) (8^17) ∧ entropy D1.spec true 3 = hist (counts free3) (8^17) := realTable (by decide) stage3 chart3
theorem stage4 : vector 4 = v4 := (congrArg transfer stage3).trans move4
theorem table4 : entropy D1.spec false 4 = hist (counts ordered4) (8^17) ∧ entropy D1.spec true 4 = hist (counts free4) (8^17) := realTable (by decide) stage4 chart4
theorem stage5 : vector 5 = v5 := (congrArg transfer stage4).trans move5
theorem table5 : entropy D1.spec false 5 = hist (counts ordered5) (8^17) ∧ entropy D1.spec true 5 = hist (counts free5) (8^17) := realTable (by decide) stage5 chart5
theorem stage6 : vector 6 = v6 := (congrArg transfer stage5).trans move6
theorem table6 : entropy D1.spec false 6 = hist (counts ordered6) (8^17) ∧ entropy D1.spec true 6 = hist (counts free6) (8^17) := realTable (by decide) stage6 chart6
theorem stage7 : vector 7 = v7 := (congrArg transfer stage6).trans move7
theorem table7 : entropy D1.spec false 7 = hist (counts ordered7) (8^17) ∧ entropy D1.spec true 7 = hist (counts free7) (8^17) := realTable (by decide) stage7 chart7
theorem stage8 : vector 8 = v8 := (congrArg transfer stage7).trans move8
theorem table8 : entropy D1.spec false 8 = hist (counts ordered8) (8^17) ∧ entropy D1.spec true 8 = hist (counts free8) (8^17) := realTable (by decide) stage8 chart8
theorem stage9 : vector 9 = v9 := (congrArg transfer stage8).trans move9
theorem table9 : entropy D1.spec false 9 = hist (counts ordered9) (8^17) ∧ entropy D1.spec true 9 = hist (counts free9) (8^17) := realTable (by decide) stage9 chart9
theorem stage10 : vector 10 = v10 := (congrArg transfer stage9).trans move10
theorem table10 : entropy D1.spec false 10 = hist (counts ordered10) (8^17) ∧ entropy D1.spec true 10 = hist (counts free10) (8^17) := realTable (by decide) stage10 chart10
theorem stage11 : vector 11 = v11 := (congrArg transfer stage10).trans move11
theorem table11 : entropy D1.spec false 11 = hist (counts ordered11) (8^17) ∧ entropy D1.spec true 11 = hist (counts free11) (8^17) := realTable (by decide) stage11 chart11
theorem stage12 : vector 12 = v12 := (congrArg transfer stage11).trans move12
theorem table12 : entropy D1.spec false 12 = hist (counts ordered12) (8^17) ∧ entropy D1.spec true 12 = hist (counts free12) (8^17) := realTable (by decide) stage12 chart12
theorem stage13 : vector 13 = v13 := (congrArg transfer stage12).trans move13
theorem table13 : entropy D1.spec false 13 = hist (counts ordered13) (8^17) ∧ entropy D1.spec true 13 = hist (counts free13) (8^17) := realTable (by decide) stage13 chart13
theorem stage14 : vector 14 = v14 := (congrArg transfer stage13).trans move14
theorem table14 : entropy D1.spec false 14 = hist (counts ordered14) (8^17) ∧ entropy D1.spec true 14 = hist (counts free14) (8^17) := realTable (by decide) stage14 chart14
theorem stage15 : vector 15 = v15 := (congrArg transfer stage14).trans move15
theorem table15 : entropy D1.spec false 15 = hist (counts ordered15) (8^17) ∧ entropy D1.spec true 15 = hist (counts free15) (8^17) := realTable (by decide) stage15 chart15
theorem stage16 : vector 16 = v16 := (congrArg transfer stage15).trans move16
theorem table16 : entropy D1.spec false 16 = hist (counts ordered16) (8^17) ∧ entropy D1.spec true 16 = hist (counts free16) (8^17) := realTable (by decide) stage16 chart16
theorem stage17 : vector 17 = v17 := (congrArg transfer stage16).trans move17
theorem table17 : entropy D1.spec false 17 = hist (counts ordered17) (8^17) ∧ entropy D1.spec true 17 = hist (counts free17) (8^17) := realTable (by decide) stage17 chart17
theorem stage18 : vector 18 = v18 := (congrArg transfer stage17).trans move18
attribute [local irreducible] hist entropy Lineage.Histogram.counts Lineage.Histogram.cert Lineage.Entropy.higher
theorem ordered0lt : entropy D1.spec false 0 < entropy D1.spec false 1 :=
  fitLt table0.1 table1.1 ordered_step0 cert_ordered1
theorem ordered1lt : entropy D1.spec false 1 < entropy D1.spec false 2 :=
  fitLt table1.1 table2.1 ordered_step1 cert_ordered2
theorem ordered2lt : entropy D1.spec false 2 < entropy D1.spec false 3 :=
  fitLt table2.1 table3.1 ordered_step2 cert_ordered3
theorem ordered3lt : entropy D1.spec false 3 < entropy D1.spec false 4 :=
  fitLt table3.1 table4.1 ordered_step3 cert_ordered4
theorem ordered4lt : entropy D1.spec false 4 < entropy D1.spec false 5 :=
  fitLt table4.1 table5.1 ordered_step4 cert_ordered5
theorem ordered5lt : entropy D1.spec false 5 < entropy D1.spec false 6 :=
  fitLt table5.1 table6.1 ordered_step5 cert_ordered6
theorem ordered6lt : entropy D1.spec false 7 < entropy D1.spec false 6 :=
  fitLt table7.1 table6.1 ordered_step6 cert_ordered6
theorem ordered7lt : entropy D1.spec false 8 < entropy D1.spec false 7 :=
  fitLt table8.1 table7.1 ordered_step7 cert_ordered7
theorem ordered8lt : entropy D1.spec false 9 < entropy D1.spec false 8 :=
  fitLt table9.1 table8.1 ordered_step8 cert_ordered8
theorem ordered9lt : entropy D1.spec false 10 < entropy D1.spec false 9 :=
  fitLt table10.1 table9.1 ordered_step9 cert_ordered9
theorem ordered10lt : entropy D1.spec false 11 < entropy D1.spec false 10 :=
  fitLt table11.1 table10.1 ordered_step10 cert_ordered10
theorem ordered11lt : entropy D1.spec false 12 < entropy D1.spec false 11 :=
  fitLt table12.1 table11.1 ordered_step11 cert_ordered11
theorem ordered12lt : entropy D1.spec false 13 < entropy D1.spec false 12 :=
  fitLt table13.1 table12.1 ordered_step12 cert_ordered12
theorem ordered13lt : entropy D1.spec false 14 < entropy D1.spec false 13 :=
  fitLt table14.1 table13.1 ordered_step13 cert_ordered13
theorem ordered14lt : entropy D1.spec false 15 < entropy D1.spec false 14 :=
  fitLt table15.1 table14.1 ordered_step14 cert_ordered14
theorem ordered15lt : entropy D1.spec false 16 < entropy D1.spec false 15 :=
  fitLt table16.1 table15.1 ordered_step15 cert_ordered15
theorem ordered16lt : entropy D1.spec false 17 < entropy D1.spec false 16 :=
  fitLt table17.1 table16.1 ordered_step16 cert_ordered16
theorem orderedRise (n : ℕ) (h : n < 6) : entropy D1.spec false n < entropy D1.spec false (n+1) := by
  by_cases h0 : n = 0
  · subst n; exact ordered0lt
  by_cases h1 : n = 1
  · subst n; exact ordered1lt
  by_cases h2 : n = 2
  · subst n; exact ordered2lt
  by_cases h3 : n = 3
  · subst n; exact ordered3lt
  by_cases h4 : n = 4
  · subst n; exact ordered4lt
  by_cases h5 : n = 5
  · subst n; exact ordered5lt
  omega
theorem orderedFall (n : ℕ) (h : 6 ≤ n) (u : n < 17) : entropy D1.spec false (n+1) < entropy D1.spec false n := by
  by_cases h6 : n = 6
  · subst n; exact ordered6lt
  by_cases h7 : n = 7
  · subst n; exact ordered7lt
  by_cases h8 : n = 8
  · subst n; exact ordered8lt
  by_cases h9 : n = 9
  · subst n; exact ordered9lt
  by_cases h10 : n = 10
  · subst n; exact ordered10lt
  by_cases h11 : n = 11
  · subst n; exact ordered11lt
  by_cases h12 : n = 12
  · subst n; exact ordered12lt
  by_cases h13 : n = 13
  · subst n; exact ordered13lt
  by_cases h14 : n = 14
  · subst n; exact ordered14lt
  by_cases h15 : n = 15
  · subst n; exact ordered15lt
  by_cases h16 : n = 16
  · subst n; exact ordered16lt
  omega
theorem free0lt : entropy D1.spec true 0 < entropy D1.spec true 1 :=
  fitLt table0.2 table1.2 free_step0 cert_free1
theorem free1lt : entropy D1.spec true 1 < entropy D1.spec true 2 :=
  fitLt table1.2 table2.2 free_step1 cert_free2
theorem free2lt : entropy D1.spec true 2 < entropy D1.spec true 3 :=
  fitLt table2.2 table3.2 free_step2 cert_free3
theorem free3lt : entropy D1.spec true 4 < entropy D1.spec true 3 :=
  fitLt table4.2 table3.2 free_step3 cert_free3
theorem free4lt : entropy D1.spec true 5 < entropy D1.spec true 4 :=
  fitLt table5.2 table4.2 free_step4 cert_free4
theorem free5lt : entropy D1.spec true 6 < entropy D1.spec true 5 :=
  fitLt table6.2 table5.2 free_step5 cert_free5
theorem free6lt : entropy D1.spec true 7 < entropy D1.spec true 6 :=
  fitLt table7.2 table6.2 free_step6 cert_free6
theorem free7lt : entropy D1.spec true 8 < entropy D1.spec true 7 :=
  fitLt table8.2 table7.2 free_step7 cert_free7
theorem free8lt : entropy D1.spec true 9 < entropy D1.spec true 8 :=
  fitLt table9.2 table8.2 free_step8 cert_free8
theorem free9lt : entropy D1.spec true 10 < entropy D1.spec true 9 :=
  fitLt table10.2 table9.2 free_step9 cert_free9
theorem free10lt : entropy D1.spec true 11 < entropy D1.spec true 10 :=
  fitLt table11.2 table10.2 free_step10 cert_free10
theorem free11lt : entropy D1.spec true 12 < entropy D1.spec true 11 :=
  fitLt table12.2 table11.2 free_step11 cert_free11
theorem free12lt : entropy D1.spec true 13 < entropy D1.spec true 12 :=
  fitLt table13.2 table12.2 free_step12 cert_free12
theorem free13lt : entropy D1.spec true 14 < entropy D1.spec true 13 :=
  fitLt table14.2 table13.2 free_step13 cert_free13
theorem free14lt : entropy D1.spec true 15 < entropy D1.spec true 14 :=
  fitLt table15.2 table14.2 free_step14 cert_free14
theorem free15lt : entropy D1.spec true 16 < entropy D1.spec true 15 :=
  fitLt table16.2 table15.2 free_step15 cert_free15
theorem free16lt : entropy D1.spec true 17 < entropy D1.spec true 16 :=
  fitLt table17.2 table16.2 free_step16 cert_free16
theorem freeRise (n : ℕ) (h : n < 3) : entropy D1.spec true n < entropy D1.spec true (n+1) := by
  by_cases h0 : n = 0
  · subst n; exact free0lt
  by_cases h1 : n = 1
  · subst n; exact free1lt
  by_cases h2 : n = 2
  · subst n; exact free2lt
  omega
theorem freeFall (n : ℕ) (h : 3 ≤ n) (u : n < 17) : entropy D1.spec true (n+1) < entropy D1.spec true n := by
  by_cases h3 : n = 3
  · subst n; exact free3lt
  by_cases h4 : n = 4
  · subst n; exact free4lt
  by_cases h5 : n = 5
  · subst n; exact free5lt
  by_cases h6 : n = 6
  · subst n; exact free6lt
  by_cases h7 : n = 7
  · subst n; exact free7lt
  by_cases h8 : n = 8
  · subst n; exact free8lt
  by_cases h9 : n = 9
  · subst n; exact free9lt
  by_cases h10 : n = 10
  · subst n; exact free10lt
  by_cases h11 : n = 11
  · subst n; exact free11lt
  by_cases h12 : n = 12
  · subst n; exact free12lt
  by_cases h13 : n = 13
  · subst n; exact free13lt
  by_cases h14 : n = 14
  · subst n; exact free14lt
  by_cases h15 : n = 15
  · subst n; exact free15lt
  by_cases h16 : n = 16
  · subst n; exact free16lt
  omega
end Atlas
