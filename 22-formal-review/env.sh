set -eu
cache=$(cd "$1" && pwd)
export LEAN_PATH="$PWD"
for d in "$cache"/*/.lake/build/lib/lean; do export LEAN_PATH="$LEAN_PATH:$d"; done
export PATH="$(lean --print-prefix)/bin:$PATH"
export LEAN_NUM_THREADS=2
