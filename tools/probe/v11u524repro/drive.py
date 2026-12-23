#!/usr/bin/env python3
# drive.py ROOT OUTCSV TAG [--nodown]: probe status + downstream verdict for every ROOT/**/dut.sv
import sys, os, glob, csv, concurrent.futures, shutil
sys.path.insert(0, '/home/heyfey/git-repos/slang-uhdm/scripts')
import check_probe as cp, downstream_uhdm2rtlil as ds
root, out, tag = sys.argv[1], sys.argv[2], sys.argv[3]
nodown = '--nodown' in sys.argv
cp.ROOT = root
work = f'/tmp/v11u524_drive/{tag}'
shutil.rmtree(work, ignore_errors=True); os.makedirs(work)
rels = sorted(os.path.relpath(os.path.dirname(g), root) for g in glob.glob(root + '/**/dut.sv', recursive=True))
def job(rel):
    r = cp.check(rel, work + '/p', 120)
    dv = ''
    if not nodown:
        try:
            row = ds.one(rel.replace('/', '__'), os.path.join(root, rel), ['-parse','-nobuiltin','-nocache','-sv','dut.sv'], work + '/d', 300)
            dv = row['verdict'] + ('(' + row['differs'] + ')' if row.get('differs') else '')
        except Exception as e:
            dv = 'HARNESS_ERROR:' + str(e)[:60]
    return [rel, r[1], r[2].replace(',', ';'), r[3], dv]
os.makedirs(work + '/p', exist_ok=True); os.makedirs(work + '/d', exist_ok=True)
with concurrent.futures.ThreadPoolExecutor(max_workers=3) as pool:
    rows = list(pool.map(job, rels))
with open(out, 'w', newline='') as f:
    w = csv.writer(f); w.writerow(['case', 'status', 'detail', 'strict', 'down']); w.writerows(rows)
