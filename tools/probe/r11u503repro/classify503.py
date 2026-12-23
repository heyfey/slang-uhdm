import json,collections,re,sys
# usage: classify503.py [family]   (reads census_rows.json beside this script)
import os
R=json.load(open(os.path.join(os.path.dirname(os.path.abspath(__file__)),'census_rows.json')))
def cls(r):
    g,o=r['g'],r['o']; gd=g.get('vpiDecompile',''); od=o.get('vpiDecompile','')
    gs=g.get('vpiSize',''); os_=o.get('vpiSize','')
    if o['kind']!='constant': return 'ours_'+o['kind']+'_op'+o.get('vpiOpType','')
    if od in ("'0","'1") or od.startswith("'"): return 'unbased_ours'
    if gd in ("'0","'1"): return 'unbased_golden'
    if re.match(r"^\d+'s?b[01]+$",gd) and re.match(r'^-\d+$',od): return 'signed_lit'
    if re.match(r"^\d+'b0*[xXzZ]$",gd) and re.match(r"^1'b[xXzZ]$",od): return 'xz_1bit_extend'
    mg=re.match(r"^(\d+)'b([01xXzZ?]+)$",gd); mo=re.match(r"^(\d+)'s?b([01xXzZ?]+)$",od)
    if mg and mo and int(mg.group(1))>int(mo.group(1)) and re.search('[xXzZ?]',od): return 'xz_pad_wider'
    if mg and mo and mg.group(1)==mo.group(1): return 'xz_same_width_diff_digits'
    if g.get('vpiConstType')!=o.get('vpiConstType'): return f"ctype {g.get('vpiConstType')}->{o.get('vpiConstType')}"
    return 'value_or_size'
c=collections.defaultdict(list)
for r in R: c[cls(r)].append(r)
for k,v in sorted(c.items(),key=lambda kv:-len(kv[1])):
    st=collections.Counter(x['stage'] for x in v)
    print(len(v),k,dict(st))
    if len(sys.argv)>1 and k==sys.argv[1]:
        for x in v: print('   ',x['row'][:60],'|G',x['g'].get('vpiDecompile','')[:40],x['g'].get('vpiSize'),x['g'].get('vpiConstType'),'|O',x['o'].get('vpiDecompile','')[:40],x['o'].get('vpiSize'),x['o'].get('vpiConstType'),x['g']['parent'])
