set -eu
python3 audit.py 16
python3 rebuild.py 16
python3 audit.py 16 --half
