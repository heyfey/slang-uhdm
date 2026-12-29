#!/usr/bin/env python3
"""The death census: slang-uhdm on every `dut.sv` and `dut.v` under tools/probe
(the evidence tree: the sources of earlier passes that are not gate cases) and
under tests/probe (the gate's cases), with no database kept. The evidence tree
is run in both views. The gate's cases are run in the elaborated view only:
the probe stage compares each of them in the definition view, where a case
that dies cannot read equal.

A run of slang-uhdm on a source slang compiles without an error must end with
a database: exit 0, or exit 4 (a database is written and the tool names what
it left out). A run that ends by a signal, by the timeout, by exit 5 (an
exception: § toolFailureExit848 in the export, § slangExceptionCrash853 in
slang's compilation) or by exit 3 with an exception text and no diagnostic of
slang (the same exception read by a binary older than pass 853) is a DEATH.
Exit 3 with slang's own diagnostic is a source slang rejects: not a death.
A run that passes the timeout is run once more, alone, after the others: a
run that passes it again does not end on its source (a hang), a death like a
signal; one that ends the second time was the machine's load and is read by
its second run. A run that passes the memory cap ends in std::bad_alloc
(exit 5) or a signal: a death.

    scripts/evidence_census.py [--jobs N] [--workdir DIR] [--timeout S] [--mem-gb G]
                               [--known results/known_deaths.txt] [--list FILE] [--md5]

The binary is SLANG_UHDM (default build/slang-uhdm), as in every harness. Each
cell is run in its own directory as the probe stage runs a case
(`dut.sv --single-unit --nobuiltin` with the harness's SLANG_ACCEPT options,
and `--elabuhdm` for the second view),
under an address-space cap and a timeout. Sources that are byte-identical
(same file name, same text, no `include) are run once per view and the
verdict is given to every copy (without --md5: the database of a copy names
its own path). The script prints one summary line

    evidence cells: runs=<n> deaths=<n> exit5=<n> exit4=<n>

then every death, and exits 1 when a run dies in a view the known list does
not name for its cell, or when a listed view of a cell no longer dies (the
list may only shrink: a landing that fixes a known death removes its line or
its view). The known list is one line per cell,
`<cell path> <views> <who owes the fix>`, the views `d` (default), `e`
(--elabuhdm) or `de`; `#` starts a comment.
"""
import argparse
import hashlib
import os
import re
import subprocess
import sys
import threading
import time
from concurrent.futures import ThreadPoolExecutor

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
import verify_golden as vg  # noqa: E402

ROOT = vg.REPO_ROOT
SLANG_DIAG = re.compile(r':\d+:\d+: error: ')
VIEWS = ('d', 'e')


# a tree and the views its cells are run in
TREES = ((('tools', 'probe'), ('d', 'e')), (('tests', 'probe'), ('e',)))


def cells():
    """[(cell, views)]"""
    out = []
    for tree, views in TREES:
        for d, _, files in os.walk(os.path.join(ROOT, *tree)):
            for f in files:
                if f in ('dut.sv', 'dut.v'):
                    out.append((os.path.relpath(os.path.join(d, f), ROOT), views))
    return sorted(out)


def run(rel, view, a, slot, timeout):
    d, f = os.path.split(os.path.join(ROOT, rel))
    out = os.path.join(a.workdir, 'o%d.uhdm' % slot())
    cmd = [vg.SLANG_UHDM, f, '--single-unit', '--nobuiltin'] + vg.SLANG_ACCEPT + ['-o', out]
    if view == 'e':
        cmd.append('--elabuhdm')
    # The caps are set by a shell that then becomes the binary (exec): a
    # preexec_fn is not safe in a process that runs threads.
    cap_kb = int(a.mem_gb * 2**20)
    cmd = ['sh', '-c', 'ulimit -c 0; ulimit -v %d; exec "$@"' % cap_kb, 'sh'] + cmd
    try:
        os.remove(out)
    except OSError:
        pass
    t0 = time.monotonic()
    try:
        p = subprocess.run(cmd, cwd=d, stdin=subprocess.DEVNULL,
                           capture_output=True, text=True, errors='replace', timeout=timeout)
    except subprocess.TimeoutExpired:
        return [rel, view, 'timeout', 'timeout %ds' % timeout, [], 'timeout', time.monotonic() - t0]
    el = time.monotonic() - t0
    rc, err = p.returncode, p.stderr
    dig = ''
    if a.md5:
        # the database's digest, the stderr's and the status: two binaries'
        # --list files compare byte for byte
        try:
            with open(out, 'rb') as fh:
                dig = hashlib.md5(fh.read()).hexdigest()
        except OSError:
            dig = '-'
        dig = '%s/%s/%d' % (dig, hashlib.md5(err.encode()).hexdigest()[:12], rc)
    return [rel, view] + list(classify(rc, err)) + [dig, el]


def classify(rc, err):
    """(status, message, unsupported constructs) of one run."""
    first = next((l.strip() for l in err.splitlines()
                  if re.search(r'exception|error|unsupported|kind:', l, re.I)), '')
    if rc < 0:
        return 'signal', 'signal %d %s' % (-rc, first), []
    if rc == 0:
        return 'ok', '', []
    if rc == 4:
        lines = err.splitlines()
        i = next((k for k, l in enumerate(lines) if 'unsupported constructs encountered' in l), len(lines))
        return 'exit4', '', [l.strip() for l in lines[i + 1:] if l.startswith('  ')]
    if rc == 5:
        return 'exit5', first, []
    if rc == 3:
        if not SLANG_DIAG.search(err) and 'slang-uhdm: error:' in err:
            return 'exit3exc', first, []
        return 'reject', '', []
    return 'exit%d' % rc, first, []


def source_key(rel):
    """The key under which byte-identical sources share one run, or None."""
    with open(os.path.join(ROOT, rel), 'rb') as fh:
        b = fh.read()
    if b'`include' in b:
        return None   # its text is not all of its input
    return os.path.basename(rel), hashlib.md5(b).hexdigest()


def read_known(path):
    """{cell: (views, owner)}; a line without a view field names both views."""
    known = {}
    if os.path.exists(path):
        for line in open(path):
            w = line.split('#', 1)[0].split()
            if not w:
                continue
            if len(w) > 1 and re.fullmatch(r'[de]{1,2}', w[1]):
                known[w[0]] = (set(w[1]), ' '.join(w[2:]))
            else:
                known[w[0]] = (set(VIEWS), ' '.join(w[1:]))
    return known


def main():
    ap = argparse.ArgumentParser(description=__doc__, formatter_class=argparse.RawDescriptionHelpFormatter)
    ap.add_argument('--jobs', type=int, default=vg.default_jobs())
    ap.add_argument('--workdir', default=os.path.join(os.environ.get('TMPDIR', '/tmp'), 'slang-uhdm-evidence'))
    ap.add_argument('--timeout', type=int, default=120)
    ap.add_argument('--mem-gb', type=float, default=6.0)
    ap.add_argument('--known', default=os.path.join(ROOT, 'results', 'known_deaths.txt'))
    ap.add_argument('--list', help='write one line per run here: <status> <view> <cell> <message>')
    ap.add_argument('--md5', action='store_true',
                    help='add to each --list line the digest of the database, of stderr and the status '
                         '(every copy of a source is run)')
    ap.add_argument('--times', type=int, default=0, metavar='N', help='print the N slowest runs')
    a = ap.parse_args()
    os.makedirs(a.workdir, exist_ok=True)
    vg.WORK_ROOT = a.workdir
    known = read_known(a.known)

    local, lock, nxt = threading.local(), threading.Lock(), [0]

    def slot():
        if not hasattr(local, 'n'):
            with lock:
                local.n = nxt[0]
                nxt[0] += 1
        return local.n

    all_cells = cells()
    rep, keys, todo = {}, {}, []
    for c, views in all_cells:
        k = keys[c] = None if a.md5 else source_key(c)
        for v in views:
            if k is not None and (k, v) in rep:
                continue
            if k is not None:
                rep[(k, v)] = c
            todo.append((c, v))
    with ThreadPoolExecutor(max_workers=a.jobs) as pool:
        res = list(pool.map(lambda cv: run(cv[0], cv[1], a, slot, a.timeout), todo))
    # a timeout under the load of the pool is run once more, alone
    for i, r in enumerate(res):
        if r[2] == 'timeout':
            res[i] = run(r[0], r[1], a, slot, a.timeout)
            if res[i][2] == 'timeout':
                res[i][3] = 'timeout %ds twice, the second run alone: it does not end' % a.timeout
    for k in range(nxt[0]):
        try:
            os.remove(os.path.join(a.workdir, 'o%d.uhdm' % k))
        except OSError:
            pass
    # every copy of a source gets its representative's verdict
    byrep = {(r[0], r[1]): r for r in res}
    full = []
    for c, views in all_cells:
        k = keys[c]
        for v in views:
            src = rep[(k, v)] if k is not None else c
            r = list(byrep[(src, v)])
            if src != c:
                r[0] = c
                r[3] = (r[3] + ' ' if r[3] else '') + '(the run of its copy %s)' % src
            full.append(r)
    res = full

    if a.list:
        with open(a.list, 'w') as f:
            for rel, view, st, msg, uns, dig, _ in res:
                f.write('%s %s %s %s%s\n' % (st, view, rel, vg._short(msg or '; '.join(uns), 200),
                                             ' | ' + dig if dig else ''))

    dying = ('signal', 'timeout', 'exit5', 'exit3exc')
    deaths = [r for r in res if r[2] in dying or re.fullmatch(r'exit(?![345]$)\d+', r[2])]
    n = {s: sum(1 for r in res if r[2] == s) for s in ('exit5', 'exit4', 'exit3exc', 'signal', 'timeout', 'reject')}
    print('evidence cells: runs=%d deaths=%d exit5=%d exit4=%d (%d runs made: byte-identical sources share one)'
          % (len(res), len(deaths), n['exit5'], n['exit4'], len(todo)))
    print('  (%s)' % ', '.join('%s: %d cells, view%s %s' % ('/'.join(t), sum(1 for c, _ in all_cells
                                                                         if c.startswith('/'.join(t) + os.sep)),
                                                          's' if len(vs) > 1 else '', '+'.join(vs))
                              for t, vs in TREES))
    print('  (signal=%d timeout=%d exit3 with an exception and no diagnostic of slang=%d, rejected by slang=%d)'
          % (n['signal'], n['timeout'], n['exit3exc'], n['reject']))
    rc = 0
    dead = set()
    for rel, view, st, msg, _, _, _ in deaths:
        dead.add((rel, view))
        views, owner = known.get(rel, (set(), None))
        if view in views:
            tag = 'KNOWN (%s)' % owner
        else:
            tag = 'DEATH'
            rc = 1
        print('%s %s %s %s %s' % (tag, st, view, rel, vg._short(msg)))
    listed = os.path.relpath(a.known, ROOT)
    for rel in sorted(known):
        views, owner = known[rel]
        for v in sorted(views):
            if (rel, v) in dead:
                continue
            if not os.path.exists(os.path.join(ROOT, rel)):
                print('STALE %s %s %s: listed in %s but the cell does not exist: remove its line'
                      % (rel, v, owner, listed))
            else:
                print('STALE %s %s %s: listed in %s but no longer dies in this view: remove it'
                      % (rel, v, owner, listed))
            rc = 1
    cons = {}
    for rel, _, st, _, uns, _, _ in res:
        for u in set(uns):
            cons.setdefault(u, set()).add(rel)
    if cons:
        print('exit 4 constructs (cells): ' + '; '.join(
            '%s (%d)' % (u, len(c)) for u, c in sorted(cons.items(), key=lambda kv: (-len(kv[1]), kv[0]))))
    if a.times:
        slow = sorted((r for r in res if '(the run of its copy' not in r[3]), key=lambda r: -r[6])[:a.times]
        print('slowest runs: ' + '; '.join('%.1fs %s %s' % (r[6], r[1], r[0]) for r in slow))
    return rc


if __name__ == '__main__':
    sys.exit(main())
