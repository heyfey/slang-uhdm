#!/usr/bin/env python3
# enum.py <repo>: one line per (row, mode): id \t cwd \t json(slang-uhdm args without -o)
import sys, os, json, glob
repo = sys.argv[1]
sys.path.insert(0, os.path.join(repo, 'scripts'))
import verify_golden as vg
from fence import fenced
out = []
for corpus, disc in (('surelog', vg.discover_surelog), ('uhdm2rtlil', vg.discover_uhdm2rtlil)):
    for name, (d, parts) in sorted(disc(None).items()):
        if fenced(name) or fenced(d):
            continue
        sources, _ = vg.split_sources(parts)
        loc, sl_only = vg.location_args(parts)
        su_mode = ['--sverilog'] if '-sverilog' in sl_only else []
        su = su_mode + [vg.LOCATION_RENAME.get(a, a) for a in loc] + list(sources) + ['--single-unit']
        out.append((f'{corpus}/{name}/default', d, su))
        su_args, blocking, nodb, nobuiltin = vg.translate(parts)
        if not nodb and not blocking:
            if nobuiltin: su_args.append('--nobuiltin')
            out.append((f'{corpus}/{name}/testflags', d, su_args))
import downstream_uhdm2rtlil as ds
for name, (d, parts) in sorted(vg.discover_uhdm2rtlil(None).items()):
    if fenced(name) or fenced(d):
        continue
    rest = [p for p in parts if p not in ('-parse', '-nobuiltin', '-nocache')]
    su, blocking, nodb, nobuiltin = vg.translate(['-parse', '-nobuiltin', '-nocache'] + ds.DOWNSTREAM_FLAGS + rest)
    if nobuiltin: su.append('--nobuiltin')
    out.append((f'downstream/{name}', d, su))
root = os.path.join(repo, 'tests', 'probe')
for g in sorted(glob.glob(os.path.join(root, '**', 'dut.sv'), recursive=True)):
    d = os.path.dirname(g); rel = os.path.relpath(d, root)
    out.append((f'probe/{rel}', d, ['dut.sv', '--single-unit', '--nobuiltin']))
for i, d, a in out:
    print(f'{i}\t{d}\t{json.dumps(a)}')
