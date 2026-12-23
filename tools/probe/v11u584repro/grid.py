#!/usr/bin/env python3
"""grid.py <case_dir>...  (env WT, PRISTINE, PATCHED) : per case, golden (cached in the case dir) + base (A) + pass (B) + R11U584_OFF (C);
per parameter listed in <case>/params, compare the elab param_assign block with golden.
Old header: grid.py run <case_dir>... : per case, golden (cached) + pristine (A) + patched (B) + R11U584_OFF (C);
per parameter listed in <case>/params, compare the elab param_assign block with golden.
Prints one line per cell: case param A~g B~g gval/gsize bval/bsize."""
import os, re, subprocess, sys
WT = os.environ['WT']  # the worktree (built)
SL = WT + '/third_party/Surelog/build/bin/surelog'
UB = WT + '/third_party/Surelog/build/third_party/UHDM/bin'
SC = WT + '/build/uhdm-strictcmp'
A = os.environ['PRISTINE']  # base binary
B = os.environ['PATCHED']  # pass binary

def sh(cmd, **kw):
    return subprocess.run(cmd, shell=True, capture_output=True, text=True, errors='replace', **kw)

def blocks(dump, pn):
    lines = dump.split('\n'); out = []; i = 0
    while i < len(lines):
        m = re.match(r'^( *)\\_param_assign:', lines[i])
        if m:
            ind = len(m.group(1)); j = i + 1
            while j < len(lines) and (len(lines[j]) - len(lines[j].lstrip(' ')) > ind): j += 1
            b = lines[i:j]
            if any(re.search(r'\\_(type_)?parameter: \(work@[^)]*\.' + re.escape(pn) + r'\)', x) for x in b): out.append(b)
            i = j; continue
        i += 1
    if not out: return ''
    b = out[-1]; res = []; skip = False; base = len(b[0]) - len(b[0].lstrip(' '))
    for x in b:
        if skip: skip = False; continue
        if 'vpiParent:' in x: skip = True; continue
        res.append(x[base:])
    return '\n'.join(res)

def summ(b):
    m = re.search(r'\|((?:UINT|INT|REAL|BIN|HEX|DEC|STRING):[^\n]*)', b)
    v = m.group(1) if m else ('op' + (re.search(r'vpiOpType:(\d+)', b).group(1) if re.search(r'vpiOpType:(\d+)', b) else '?'))
    s = re.search(r'vpiSize:(-?\d+)', b); d = re.search(r'vpiDecompile:([^\n]*)', b)
    ts = 'ts' if 'vpiTypespec' in b.split('vpiLhs')[0] else 'nots'
    return f"{v}/{s.group(1) if s else '-'}/{d.group(1) if d else '-'}/{ts}"

def run(d):
    d = os.path.realpath(d); dut = d + '/dut.sv'
    g = d + '/g/slpp_all/surelog.uhdm'
    if not os.path.exists(g):
        os.makedirs(d + '/g', exist_ok=True)
        sh(f'cd {d}/g && {SL} -parse -nobuiltin -nocache {dut} > surelog.log 2>&1')
        if os.path.exists(g): sh(f"{UB}/uhdm-dump {g} 2>/dev/null | sed '1d' > {d}/g.dump")
    if not os.path.exists(g):
        print(f'{os.path.basename(d)} SURELOG_FAIL'); return
    res = {}
    for tag, binp, env in (('a', A, ''), ('b', B, ''), ('c', B, 'R11U584_OFF=1 ')):
        r = sh(f'{env}{binp} {dut} --nobuiltin -o {d}/{tag}.uhdm > {d}/{tag}.log 2>&1; echo $?')
        if not os.path.exists(f'{d}/{tag}.uhdm'): res[tag] = 'SLFAIL' + r.stdout.strip(); continue
        if tag == 'c': continue
        sh(f"{UB}/uhdm-dump {d}/{tag}.uhdm 2>/dev/null | sed '1d' > {d}/{tag}.dump")
        c = sh(f'{UB}/uhdm-cmp {g} {d}/{tag}.uhdm').returncode
        s = sh(f'{SC} {g} {d}/{tag}.uhdm').stdout.strip().split('\n')[-1]
        res[tag] = 'EQ' if c == 0 and s.startswith('STRICT_EQUAL') else ('SNE' if c == 0 else 'NE')
    off = 'same' if sh(f'cmp -s {d}/a.uhdm {d}/c.uhdm').returncode == 0 else 'OFFDIFF'
    name = os.path.basename(d)
    print(f'## {name} A={res.get("a")} B={res.get("b")} off={off}')
    if not os.path.exists(d + '/g.dump'): return
    gd = open(d + '/g.dump', errors='replace').read()
    ad = open(d + '/a.dump', errors='replace').read() if os.path.exists(d + '/a.dump') else ''
    bd = open(d + '/b.dump', errors='replace').read() if os.path.exists(d + '/b.dump') else ''
    params = open(d + '/params').read().split() if os.path.exists(d + '/params') else ['P']
    for p in params:
        gb, ab, bb = blocks(gd, p), blocks(ad, p), blocks(bd, p)
        ca = 'R' if gb == ab else 'W'; cb = 'R' if gb == bb else 'W'
        print(f'{name:22s} {p:6s} {ca}->{cb}  g={summ(gb)}  b={summ(bb)}' + ('' if ca == 'R' and cb == 'R' else f'  a={summ(ab)}'))

if __name__ == '__main__':
    for d in sys.argv[1:]:
        run(d); sys.stdout.flush()
