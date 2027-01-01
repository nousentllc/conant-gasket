set -euo pipefail
source env.sh "$1"
lean --version | grep -F 'version 4.37.0,'
python3 pins.py "$cache"
for t in lean leanchecker leanexport leanchecker-paranoid lean4lean nanoda_bin con-leche con-ron; do
  echo "$t $(shasum -a 256 "$(lean --print-prefix)/bin/$t"|cut -d' ' -f1)"
done
node certificate.js | cmp - Six.lean
node verify.js
