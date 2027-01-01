import ConantGasket

/-! Which axioms does each main theorem use?  Run `lake env lean Audit.lean`.
Expected everywhere: `propext`, `Classical.choice`, `Quot.sound`, and nothing else. -/

open Conant
#print axioms Pic.map
#print axioms R_step
#print axioms P_step
#print axioms bubble_iff_quiet
#print axioms tally_step
#print axioms st_step
#print axioms pow_dvd_kap
#print axioms persistence
#print axioms bubble_iff_tally
#print axioms line_within_two
#print axioms B1_bubble
#print axioms B2_bubble
#print axioms conant_white_area
#print axioms no_bubble_of_prime
#print axioms no_bubble_int
#print axioms not_bubble_of_top
#print axioms forced_bubble
#print axioms exists_universal_all
#print axioms fill_page
#print axioms cut_and_paste
#print axioms same_inside
#print axioms bubble_z
#print axioms never_white
#print axioms share_le
#print axioms classification
#print axioms Eight.white_avg
#print axioms Eight.white_bubble
#print axioms Eight.share_eight
#print axioms Eight.seventeen_fortieths
#print axioms dichotomy
#print axioms almost_all
#print axioms exists_bubble
#print axioms bubble_iff_primes
