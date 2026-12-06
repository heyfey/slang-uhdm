#!/usr/bin/env python3
"""consts.py <dump> [line] -> every full constant listing: loc | decompile | size | value | ts actual"""
import re, sys
lines = open(sys.argv[1], errors='replace').read().split('\n')
want = sys.argv[2] if len(sys.argv) > 2 else None
out = []
for i, l in enumerate(lines):
    m = re.match(r'^(\s*)\\_constant: , (?:id:\d+, )?(?:file:[^,]*, )?line:(\d+:\d+)', l)
    if not m: continue
    ind = len(m.group(1))
    f = {}
    j = i + 1
    while j < len(lines):
        s = lines[j]
        k = len(s) - len(s.lstrip())
        if k <= ind or not s.strip().startswith('|') and k == ind + 2: 
            if k <= ind: break
        t = s.strip()
        if k == ind + 2 and t.startswith('|'):
            key = t[1:].split(':')[0]
            if key in ('vpiDecompile', 'vpiSize', 'vpiConstType'):
                f[key] = t.split(':', 1)[1]
            elif re.match(r'\|(BIN|UINT|INT|HEX|OCT|DEC|STRING|REAL|SCAL):', t):
                f['val'] = t[1:]
            elif key == 'vpiTypespec':
                # find actual
                for q in range(j + 1, min(j + 8, len(lines))):
                    if '|vpiActual:' in lines[q]:
                        f['ts'] = lines[q + 1].strip()[2:].split(', file')[0]
                        break
        j += 1
    if not f: continue  # reference only
    loc = m.group(2)
    if want and not loc.startswith(want + ':') and loc != want: continue
    out.append(f"{loc} | {f.get('vpiDecompile','')[:40]} | {f.get('vpiSize','')} | {f.get('val','')[:40]} | ts={f.get('ts','-')}")
for o in out: print(o)
