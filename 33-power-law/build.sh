set -eu
source ./env
export LEAN_NUM_THREADS=1
for m in Trials Concentration Scale R17Bridge Power R18Tau R18Cut R18State R18Drift R18Cert R18Block R18Basis R18Escape R18Rate R19Cross R19Half R19Lock R19Details R19Stop R19Explicit; do
 echo "$m"
 lean -j1 -s32768 -o "$m.olean" "$m.lean"
done
