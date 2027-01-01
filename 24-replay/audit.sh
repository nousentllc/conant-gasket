set -e
source env.sh
M="$(cat decaymods) Vanish Protected"
leanchecker $M && echo "leanchecker (module replay) exit 0"
{ for m in $M; do echo "import $m"; done; while read -r r; do echo "#print axioms $r"; done < decay.roots; } > Axioms.lean
lean -DwarningAsError=true Axioms.lean > axioms.txt
echo "axioms seen:"; grep -o 'depends on axioms: \[.*\]' axioms.txt | sed 's/.*\[//; s/\]//' | tr ',' '\n' | sed 's/^ //' | sort | uniq -c
echo "no-axiom theorems: $(grep -c 'does not depend' axioms.txt)"
leanexport $M -- $(cat decay.roots) > decay.jsonl
H=$(sha256sum decay.jsonl | cut -d' ' -f1); ls -la decay.jsonl
python3 kernels.py decay.jsonl $H $(cat decay.roots) > kernels.log 2>&1
echo "kernels exit $?"
