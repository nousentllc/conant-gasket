set -eu
python3 certify.py 16 > cert.log
python3 exact.py 16 > exact.log
python3 flatdepth.py 16 > depth.log
python3 profile.py 32 > profile.log
c++ -std=c++17 -O3 probe.cpp -o probe
c++ -std=c++17 -O3 focus.cpp -o focus
./probe 30000 20270101 <operator32.txt >probe.log
./focus 30000 37021 <operator32.txt >focus.log
python3 replay.py 32 >replay.log
python3 checkfocus.py 32 >checkfocus.log
