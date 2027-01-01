set -eu
python3 profile.py 16 >profile.log
python3 cases.py 16 >cases.log
python3 core.py 16 >core.log
python3 replay.py 16 >replay.log
python3 series.py 16 >series.log
python3 base.py 16 >base.log
python3 longhist.py 16 >longhist.log
python3 independent.py 16 >independent.log
python3 bare.py 16 >bare.log
python3 check.py 16
