#!/bin/bash
set -euo pipefail
cd "$(dirname "$0")"
src="$PWD"
temp=$(mktemp -d)
trap 'rm -rf "$temp"' EXIT
cp ./*.py project.cpp bounds.json "$temp/"
cd "$temp"
python3 -c 'import sys; sys.exit(0 if __debug__ else 1)'
"${CXX:-c++}" -std=c++17 -O3 project.cpp -o project
for d in 4 5 6 7; do
  python3 -c "import masks; masks.emit($d)" | ./project > "t$d"
done 2>project.log
diff -u "$src/project.log" project.log
echo 'Projected registers and ordered and unordered counts matched'
for job in folded peak 'top 7' routing geometry; do
  set -- $job
  task=$1
  shift
  python3 "$task.py" "$@" > "$task.log"
  diff -u "$src/$task.log" "$task.log"
  echo "$task matched"
done
for d in 4 5 6 7; do
  echo D"$d"
  python3 lower.py "$d"
done > lower.log
diff -u "$src/lower.log" lower.log
echo 'All independent modular lower bounds matched'
