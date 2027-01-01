from pathlib import Path
import re
seen=set()
for g in 'Restored New Extensions Bound Bridge PilotRun Mixed'.split():
 p=Path('.')
 if g=='PilotRun' and Path('archive').exists(): p=Path('archive')
 if g=='Mixed':
  log=Path('recheck.log').read_text()
  names=Path('../21-unequal/lean/roots' if Path('../21-unequal').exists() else '../review7/lean/roots').read_text().split()
 else:
  log=(p/(g+'.log')).read_text()
  names=(p/(g+'.roots')).read_text().split()
 assert not seen.intersection(names) and len(names)==len(set(names))
 seen.update(names)
 assert str(len(names))+' theorem roots with proofs.' in log
 for n in names:
  assert "'"+n+"' " in log
 for t in ['leanchecker-paranoid','lean4lean','nanoda_bin','con-leche','con-ron']:
  assert t+' exit 0' in log
 assert 'sorryAx' not in log and 'failed' not in log
 print(g,len(names),re.search(r'Export SHA256 (\w+)',log)[1])
print('Distinct named roots',len(seen))
