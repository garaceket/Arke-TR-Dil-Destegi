import sys, os, glob, json, re
root = sys.argv[1]
out = sys.argv[2]
def decode(v):
    if v.startswith("'"):
        assert v.endswith("'"); return v[1:-1].replace("''","'")
    if not v.startswith('"'): return v
    assert v.endswith('"'), v
    inner=v[1:-1]; o=[]; i=0
    while i<len(inner):
        c=inner[i]
        if c!='\\': o.append(c); i+=1; continue
        n=inner[i+1]
        if n=='n': o.append('\n'); i+=2
        elif n=='t': o.append('\t'); i+=2
        elif n in '\\"/': o.append(n); i+=2
        elif n=='u': o.append(chr(int(inner[i+2:i+6],16))); i+=6
        else: raise Exception(v)
    return ''.join(o)
files = sorted(glob.glob(os.path.join(root,'crates','*','locales','*.yml')))
rows=[]
for f in files:
    entries=[]
    for line in open(f,encoding='utf-8').read().splitlines():
        if line.lstrip().startswith('#') or line.startswith('_version') or not line.strip(): continue
        if line.startswith('  '):
            lang,val=line[2:].split(':',1)
            entries[-1][1][lang]=decode(val.lstrip())
        elif line.endswith(':'):
            entries.append((line[:-1],{}))
        else: raise Exception(line)
    for k,l in entries:
        rows.append({'file':os.path.relpath(f,root).replace('\\','/'),'key':k,'en':l.get('en'),'de':l.get('de'),'tr':l.get('tr')})
json.dump(rows,open(out,'w',encoding='utf-8'),ensure_ascii=False,indent=0)
print(len(rows), sum(len(r['en'] or '') for r in rows))
from collections import Counter
print(Counter(r['file'] for r in rows))
