set -eu
cd "$(dirname "$0")"
bash lean/verify.sh
python3 proof.py
c++ -std=c++17 -O3 dual.cpp -o dual
for b in 3 9; do ./dual < "$b.in"; done
python3 geometry.py
python3 mixed.py
python3 exact.py
