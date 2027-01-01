set -eu
source env.sh "$1"
shift
for m in "$@"; do
 echo "Building $m"
 lean -j2 -DwarningAsError=true -o "$m.olean" "$m.lean"
done
