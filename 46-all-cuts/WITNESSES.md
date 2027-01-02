# Three jumps of size three

Gemini supplied all three digit paths. Starting with the blank page, the archived scaled operators reproduce them modulo 2^90. The entries in each trace start at level zero.

| b | Address | Cell | v trace |
|---|---|---|---|
| 6 | (1,4) (2,2) (4,2) (3,3) (1,1) | (1891,5707) | 0,0,0,0,0,3 |
| 10 | (0,6) (3,0) (9,5) | (39,605) | 0,0,0,3 |
| 14 | (4,10) (7,2) (5,1) | (887,1989) | 0,0,0,3 |

Read each coordinate in base b, most significant digit first. The printed b=6 cell (2401,5671) instead corresponds to (1,4) (5,2) (0,1) (4,3) (1,1). Its trace is all zero. The digit path is the valid witness.

The replay starts at indices 0 through 10 and discards one outer layer per digit. Each retained coefficient reads at most one index farther in either variable. All indices of maximum at least 6 start divisible by 8 by (T) and remain so. Indeed in the JJ term the transverse superdiagonal only reads an already high index, and all other entries in that direction are divisible by 8. The S term has the same divisibility. A positive split of the high index in the τ product incurs at least five twos from scaling. An unsplit index is covered by (T), the S bound, or the vanishing x-constant of τ. Thus the final retained square through index 5 suffices to test divisibility by 8. An entry of valuation exactly 3 supplies the matching upper bound.

These are computed witnesses with a hand justification of truncation. They refute J=2 and leave every fixed bound J≥3 open. The original brief's Job 3 is retired. No exhaustive depth count, frequency estimate, pen-rule closure count or proof of minimality is claimed here. Theorem 8.23(a,b) needs no jump bound. Part (c) remains conditional.
