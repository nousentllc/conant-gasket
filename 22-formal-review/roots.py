import sys
from pathlib import Path
for m in sys.argv[1:]:
 ns=[]
 for line in Path(m+'.lean').read_text().splitlines():
  if line.startswith("namespace "):ns.append(line.split()[1])
  if line.startswith("end ") and ns and ns[-1]==line.split()[1]:ns.pop()
  if line.startswith("theorem "):print('.'.join(ns+[line.split()[1]]))
