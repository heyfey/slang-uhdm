import json, re, glob, os, sys
R = sys.argv[1]
rows = json.load(open(R + '/census_rows.json'))
raws = {os.path.basename(f): f for f in glob.glob(R + '/raw/*.cmp')}
n = 0
for r in rows:
    if r[4] != '?': continue
    cand = [f for b, f in raws.items() if b.startswith(r[3] + '__' + re.sub(r'\W', '_', r[2]) + '_') and re.fullmatch(re.escape(r[3] + '__' + re.sub(r'\W', '_', r[2])) + r'_[0-9a-f]+\.cmp', b)]
    if len(cand) != 1: continue
    t = open(cand[0]).read()
    m = re.search(r'LHS: <null>\nRHS:\n(.*)', t, re.S)
    if not m: continue
    B = m.group(1).split('\n')
    k = next((l.split(':')[0].strip() for l in B if re.match(r'\s*\w+: ', l) and not l.startswith('decompile')), '?')
    par = next((B[i + 1].strip()[2:].split(':')[0] for i, l in enumerate(B[:-1]) if l.strip() == '|vpiParent:'), '?')
    r[4:8] = ['<null>', k, 'under ' + par, 'ours-only']; n += 1
json.dump(rows, open(R + '/census_rows.json', 'w'))
print('reparsed', n)
