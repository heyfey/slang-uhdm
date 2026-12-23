#!/usr/bin/env python3
"""grid.py CASEROOT OUTCSV BIN_A BIN_B : per case dut.sv: golden (surelog), db per bin,
uhdm-cmp, strictcmp, dump-diff count, downstream netlist (yosys lane) per bin."""
import os, sys, subprocess, glob, shutil, concurrent.futures, csv
sys.path.insert(0, '/home/heyfey/git-repos/slang-uhdm/scripts')
import downstream_uhdm2rtlil as ds
SUR = os.environ['SURELOG']; CMP = os.environ['UHDM_CMP']; DUMP = os.environ['UHDM_DUMP']
STRICT = os.environ.get('STRICT_CMP', '/tmp/wt_v11u523/build/uhdm-strictcmp')
root, outcsv, binA, binB = sys.argv[1:5]
work = os.path.join(os.environ['W'], 'gridwork', os.path.basename(root.rstrip('/')))
def run(cmd, cwd=None, t=300):
    try: return subprocess.run(cmd, cwd=cwd, capture_output=True, text=True, timeout=t)
    except subprocess.TimeoutExpired: return None
def dump(db, out):
    r = run([DUMP, db]); 
    with open(out, 'w') as f: f.write('\n'.join((r.stdout if r else '').splitlines()[1:]))
def one(rel):
    d = os.path.join(root, rel); w = os.path.join(work, rel.replace('/', '__'))
    shutil.rmtree(w, ignore_errors=True); os.makedirs(w)
    row = {'case': rel}
    for tag, flags in (('p', []), ('d', ['-DSYNTHESIS', '-filterprotected', '-d', 'vpi_ids', '-d', 'uhdm'])):
        gw = os.path.join(w, 'gold' + tag); os.makedirs(gw)
        run([SUR, '-parse', '-nobuiltin', '-nocache'] + flags + ['-sv', 'dut.sv', '-mt', '0', '-mp', '0', '-o', gw], cwd=d)
        g = glob.glob(gw + '/**/*.uhdm', recursive=True)
        if not g: row['gold_' + tag] = 'NOGOLD'; continue
        g = g[0]
        if tag == 'p': dump(g, os.path.join(w, 'gold.dump'))
        for b, bn in (('A', binA), ('B', binB)):
            o = os.path.join(w, f'{b}{tag}.uhdm')
            if os.path.exists(o): os.unlink(o)
            run([bn, 'dut.sv', '--single-unit', '--nobuiltin', '-o', o], cwd=d)
            if not os.path.isfile(o) or os.path.getsize(o) == 0: row[f'{b}_{tag}'] = 'REJECT'; continue
            if tag == 'p':
                c = run([CMP, g, o])
                if c is None or c.returncode != 0: st = 'NOT_EQUAL'
                else:
                    s = run([STRICT, '--max', '0', g, o]); txt = (s.stdout.strip().splitlines() or [''])[-1] if s else 'to'
                    st = 'EQUAL' if s and s.returncode == 0 else 'STRICT(' + txt[:40].replace(',', ';') + ')'
                dump(o, os.path.join(w, f'{b}.dump'))
                dd = run(['bash', '-c', f'diff {w}/gold.dump {w}/{b}.dump | grep -c "^[<>]"'])
                row[f'{b}_db'] = st; row[f'{b}_dd'] = dd.stdout.strip() if dd else '?'
            else:
                gs = row.get('_gs')
                if gs is None:
                    gs = ds.yosys_lane('t', 'gold', g, None, False, w, 300); row['_gs'] = gs
                ys = ds.yosys_lane('t', 'lane' + b, o, None, False, w, 300)
                if gs[0] != ys[0]: v = f'STATUS({gs[0]}/{ys[0]})'
                elif gs[0] not in ('OK', 'NO_GATES'): v = 'SAME_' + gs[0]
                else:
                    diff = [k for k in ('il', 'synth') if not ds.same(gs[2][k], ys[2][k], k)]
                    v = 'NET_SAME' if not diff else 'NET_DIFF(' + '+'.join(diff) + ')'
                row[f'{b}_net'] = v
    row.pop('_gs', None)
    return row
cases = sorted(os.path.relpath(os.path.dirname(p), root) for p in glob.glob(root + '/**/dut.sv', recursive=True))
cols = ['case', 'A_db', 'A_dd', 'B_db', 'B_dd', 'A_net', 'B_net', 'gold_p', 'gold_d', 'A_p', 'B_p', 'A_d', 'B_d']
with concurrent.futures.ProcessPoolExecutor(3) as ex, open(outcsv, 'w') as f:
    wr = csv.DictWriter(f, cols, extrasaction='ignore'); wr.writeheader()
    for r in ex.map(one, cases): wr.writerow(r); f.flush()
