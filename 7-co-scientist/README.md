# Google AI Co-Scientist material

What Co-Scientist (Workbench, Gemini) produced for the Conant gasket project on 31 December 2026. It is AI output, kept unedited as a record. No person has reviewed it.

| Folder | What it is | Checked by us? |
|---|---|---|
| `threads/1-referee-classification.md` | Hostile review of the no-bubble theorem, Lemma 6 and Theorem 7. Contains its proof of Proposition 9, first for b = 2 and then for all b = 2 mod 4, and its account of why the share is not proved to tend to 0 | Yes, what we rely on: see `../5-red-team/review-rounds.md` |
| `threads/2-referee-facets.md` | Hostile review of the facet list. Contains the gap it found | Yes, same place |
| `threads/3-literature.md` | Literature search and comparison with McIlroy's list | The list comparison, yes. The rest, no |
| `threads/4-hypothesis-run.md` | Set-up of the hypothesis run | - |
| `threads/5-visualization.md` | How the pictures were made, and what it found by looking at them | What we rely on: see the last section of `../1-notes/conant_fate.pdf` |
| `threads/5-visualization-part-2.md` | The same thread from 2:50 to 3:42 AM: three more pages and three more figures | The page 13 data, yes: `../3-checks/compare_rectangle.py`. Entropy figures, yes |
| `threads/6-hypothesis-testing.md` | Its own audit of the 13 ideas of the hypothesis run, with programs | What we rely on: round 7 in `../5-red-team/review-rounds.md` |
| `threads/1-referee-classification-part-2.md`, `2-referee-facets-part-2.md`, `3-literature-part-2.md`, `5-visualization-part-3.md`, `6-hypothesis-testing-part-2.md` | The same threads from about 4 to 5:46 AM | What we rely on: round 8 in `../5-red-team/review-rounds.md` |
| `threads/7-attack-facets.md`, `8-attack-fate-law.md`, `9-attack-general-rules.md` and part 2 | Three attempts to break the results, from our briefs `../5-red-team/second-round-briefs.md` | The same |
| `project-files/second-round/lean-and-paper/` | Its own patched copy of the paper, its program `verify_extensions.py`, and its second Lean file as received. **The Lean file does not compile**; the repaired one is `../2-lean/ConantExtensions.lean` | Yes, what we rely on |
| `project-files/second-round/open-problems/`, `visualization/`, `literature/` | Report on open problems with exact fractions, the atlas picture with its data and report, the longer literature review | Partly. The atlas has two wrong dimensions, see round 8 |
| `project-files/cosci/run-1-final/` | **The finished hypothesis run** (7:22 AM): `report.html`, final `ranking.html`, `summary.md` and all ideas | No |
| `project-files/cosci/run-1-at-0530/` | The hypothesis run as it stood at 5:30 AM, still running | No |
| `project-files/synthesis-paper/` | Its own synthesis paper, version of 7:12 AM, with sources and pictures. `...-0704-draft.tex` is an earlier draft | No. It still lists the vanishing of the share as a conjecture; see Theorem 8.10 in `../0-paper/` |
| `project-files/conant_gasket_viz/` | Interactive pages and their data tables | No |
| `project-files/cosci/run-1/` | Hypothesis run: plan, knowledge base (2,295 sources), literature list, ranking page and the first 7 ideas, not yet scored | No |
| `project-files/logs/` | Literature index | No |

**The hypothesis run finished at 7:22 AM**; `cosci/run-1-final/` is its last state. The older folders are snapshots from while it was running (3:45 AM Eastern and earlier). `cosci/run-1/later-ideas/` holds the six ideas that came after the first export, and `ranking-3-45am.html` the ranking at that time. Two further rounds that were running then in the Visualization and Hypothesis Testing threads are not exported. The data tables behind pages 13 to 15 are embedded in the pages.

Things to know:

- The knowledge base says that its citations were still being checked.
- The pages and ideas were made from our first brief, before most of the results of 31 December. Some statements in them are out of date.
- In the threads, the code it ran and the output are complete. Its other tool steps (searches, file reads) appear by title only.
- Left out: `conant-gasket-package.zip`, an early copy of our own package. It credited the region count wrongly.
