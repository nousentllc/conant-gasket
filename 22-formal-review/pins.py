import json,sys,subprocess
from pathlib import Path
for dep in json.loads(Path('lake-manifest.json').read_text())['packages']:
 d=Path(sys.argv[1])/dep['name']
 rev=subprocess.check_output(['git','-C',str(d),'rev-parse','HEAD'],text=True).strip()
 if rev!=dep['rev']: raise RuntimeError('unexpected revision '+dep['name'])
 print(dep['name'],rev)
