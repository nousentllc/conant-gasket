# Can v rise by 2 in one level on the blank page?

If not, the white share falls exponentially (`R18.unitExponential`). Evidence by Claude, 1 January 2027. None of this is a proof.
Later the same day Uriel found one: `v` never rises by more than 1 (`37-first-double-jump`, Theorem 8.21 of the paper).

- **Which states could do it** (`kernel4.py`, exact). If S <= 1, a double rise depends on 36 coordinates modulo 4. For each digit the states that would jump, read modulo 2, form a space of dimension 9.
- **Where the blank page goes** (`visit.py`, `span.py`, sampled: 16 million states). S was always 0, and modulo 2 the states span 11 of 25 dimensions. Inside that span three dangerous classes per digit remain. The page does reach them.
- **Steered search** (`operator60.py`, `steer.cpp`, `seed11.log`). Exact modulo 2^60, steered towards those classes, v up to 56: 49,989,788 moves, 261,074 visits to dangerous states, no double rise.
- **A pattern without a proof.** In the sampled states whose only odd coordinates are (0,1), or only (0,2), (or the same with (1,1), (1,2)), the coefficient (3,2) was always 2 modulo 4. No relation of low degree that explains it was found.

The idea of the finite kernel came from a reviewer's note that Justin Candler passed on. `kernel4.py`, `visit.py` and `span.py` hold absolute paths of the machine they ran on. To repeat the search:

    python3 operator60.py 60      # writes op.txt
    g++ -O3 -march=native -o steer steer.cpp && ./steer op.txt 11 540
