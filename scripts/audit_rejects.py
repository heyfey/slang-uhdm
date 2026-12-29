#!/usr/bin/env python3
"""The audit of every row of the baselines in which slang-uhdm wrote no database.

    audit_rejects.py --workdir DIR [--jobs 3] [--surelog-skip REGEX] [--stages ...]
                     [--svtests-control DIR] [--slang-extra "<options>"] [--out CSV]

For each such row the commands both tools are given are rebuilt exactly as the
harness of the row's stage builds them (scripts/verify_golden.py for the
Surelog and uhdm2rtlil corpora and the downstream stage, scripts/svtests for
sv-tests, scripts/check_probe.py for the probe cases). slang-uhdm runs again
with its whole output kept, Surelog runs again (unless the row matches
--surelog-skip) with its whole log kept, and the row gets ONE class:

  T  the translation: what the two tools were given differs (a source, a
     define, an include directory, a variable, a file list's content, the
     language version, the working directory, the lexing mode: Surelog in
     full SystemVerilog mode where slang-uhdm models its Verilog lexer for a
     non-`.sv` file, or the reverse). A word slang reads as a 1800-2017
     keyword where Surelog, lexing the file as Verilog, reads an identifier
     (VERILOG_MODE_IDENTIFIERS) is read by slang-uhdm under a keyword version
     that frees it (§ verilogKeywordSet844); a row still rejected there is
     one no keyword version reads: class S, its reason says so;
  V  a language slang does not read (VHDL);
  B  both tools report errors (Surelog wrote a database anyway, or none);
  X  a failure of slang-uhdm itself, not of slang: a signal ended the run,
     or the export threw after slang compiled the design without an error
     (exit 5 with its `slang-uhdm: exception:` line, § toolFailureExit848;
     an older binary printed the same exception as `slang-uhdm: error:`
     with a diagnostic at `source:`, the buffer Compilation::parseName
     reads a lookup's name from, never a file of the test);
  S  slang's own diagnostic on the input Surelog had: the class is the
     diagnostic (its warning option, else its message with names elided);
  ?  slang-uhdm writes a database now (with --slang-extra: the `verdict`
     column says what it reads against the cached golden, which is read only:
     EQUAL, CMP_NOTEQUAL, STRICT_NOTEQUAL, no golden, SLANG_CRASH).

--results names the directory of the csvs whose rows are audited (the
committed baselines by default, or the csv directory of a sweep).

The proof of T against S is a comparison of the INPUTS: every source file
Surelog preprocessed and every include file it opened (its `PP0122` and
`PP0123` lines) is looked up in what slang-uhdm was given (its source
arguments, the files of its file lists, its library directories and files,
its include directories); a file Surelog read that slang-uhdm could not find
is printed in the `inputs` column. Rows the --surelog-skip pattern excludes
(the designs too large to run beside a gate; DEFAULT_SKIP when the option is
not given) and rows on which Surelog gave no answer (its timeout, a signal)
are classified from slang's output alone and say so in the `inputs` and
`surelog` columns.

Writes DIR/audit.csv (one line per row) and prints the totals per stage and
class. Takes its locations from the harness (SURELOG_ROOT, UHDM2RTLIL_TESTS,
SVTESTS_ROOT, SLANG_UHDM, SURELOG) and from its arguments only.
"""
import argparse
import concurrent.futures
import csv
import os
import re
import resource
import shlex
import subprocess
import sys

HERE = os.path.dirname(os.path.abspath(__file__))
REPO = os.path.dirname(HERE)
sys.path.insert(0, HERE)
sys.path.insert(0, os.path.join(HERE, 'svtests'))
import verify_golden as vg  # noqa: E402


def portable(text):
    """vg.portable with the sv-tests checkout named `sv-tests`, as the sweep's
    svtests.csv names it: the checkout can sit outside the repository."""
    return vg.portable(text, **{'sv-tests': vg.svtests_root()})


# The rows Surelog is not run on unless --surelog-skip says otherwise: the
# designs too large to run beside a gate (the UVM rows, Earlgrey, ibex, Tnoc,
# rggen, BlackBePipeInt, black-parrot, rp32, YosysOpenSparc, BuildUVMPkg) and
# the two batch commands on which Surelog allocates without end.  A default,
# so two runs of the script without the option read the same rows from
# Surelog's log (a row not run is classified from slang's output alone: class
# S where a run of Surelog that reports errors reads B; a skip pattern given
# in one run and not in the next flipped 112 rows between B and S).
DEFAULT_SKIP = (r'(?i)uvm|earlgrey|ibex|tnoc|rggen|BlackBePipeInt|black-parrot|black_parrot|rp32|'
                r'YosysOpenSparc|t_func_const_bad\.v|t_gen_self_return\.v')

NODB = {'SLANG_REJECT', 'SLANG_CRASH', 'BOTH_REJECT', 'SURELOG_ONLY', 'SLANG_FAIL', 'UNTRANSLATABLE',
        'NO_DATABASE', 'NO_UHDM', 'DEFERRED', 'TIMEOUT', 'SURELOG_CRASH', 'VHDL'}
NOT_RUN = {'UNTRANSLATABLE', 'NO_DATABASE', 'DEFERRED', 'SURELOG_CRASH', 'VHDL'}
VHDL_EXT = ('.vhd', '.vhdl', '.vho')


def is_vhdl(p):
    return p.lower().endswith(VHDL_EXT)


# ------------------------------------------------------------------ the rows

def results_csv(results, stage):
    """The csv of a stage in --results: a baseline's name (results/), else the
    name a sweep's work directory gives it (tests/sweep.sh --workdir)."""
    base = {'downstream': 'downstream_uhdm2rtlil.csv'}.get(stage, 'golden_%s.csv' % stage)
    p = os.path.join(results, base)
    return p if os.path.exists(p) else os.path.join(results, stage + '.csv')


def rows_surelog(results, stage):
    tests = vg.discover_surelog(None) if stage == 'surelog' else vg.discover_uhdm2rtlil(None)
    base = results_csv(results, stage)
    out = []
    for r in csv.DictReader(open(base)):
        if r['status'] not in NODB:
            continue
        job = dict(stage=stage, name=r['name'], mode=r['mode'], status=r['status'], detail=r['detail'])
        t = tests.get(r['name'])
        if t is None or r['status'] in NOT_RUN:
            out.append(job)
            continue
        dirpath, parts = t[0], t[1]
        cmds = vg.row_commands(dirpath, parts, r['mode'])
        if cmds is None or cmds[0] != 'run':
            out.append(job)
            continue
        sl, su = cmds[1], cmds[2]
        job.update(cwd=dirpath, sl=sl, su=su, env=vg.define_env(su)[1])
        out.append(job)
    return out


def rows_downstream(results):
    import downstream_uhdm2rtlil as ds
    tests = vg.discover_uhdm2rtlil(None)
    out = []
    for r in csv.DictReader(open(results_csv(results, 'downstream'))):
        if r['verdict'] not in NODB:
            continue
        job = dict(stage='downstream', name=r['name'], mode='downstream', status=r['verdict'], detail=r['detail'])
        t = tests.get(r['name'])
        if t:
            dirpath, parts = t
            rest = [p for p in parts if p not in ('-parse', '-nobuiltin', '-nocache')]
            sl = ['-parse', '-nobuiltin', '-nocache'] + ds.DOWNSTREAM_FLAGS + rest
            su, _b, _n, nobuiltin = vg.translate(vg.expand_command_files(sl, dirpath))
            if nobuiltin:
                su.append('--nobuiltin')
            job.update(cwd=dirpath, sl=sl, su=su + vg.SLANG_ACCEPT, env={})
        out.append(job)
    return out


def rows_svtests(results, control):
    import svtests_matrix as sm
    import json
    root = vg.svtests_root()
    third_party = os.path.join(root, 'third_party')
    libs = json.load(open(os.path.join(root, 'conf', 'runners', 'libs.json')))
    import glob
    uvm = sorted(glob.glob(os.path.join(vg.SURELOG_ROOT, 'third_party', 'UVM', '1800.2-*')))[0]
    libs['uvm'] = {'files': [os.path.join(uvm, 'src', 'uvm_pkg.sv')], 'incdirs': [os.path.join(uvm, 'src')]}
    ctl = {}
    if control:
        for r in csv.DictReader(open(os.path.join(control, 'matrix.csv'))):
            ctl[r['path']] = r
    out = []
    for r in csv.DictReader(open(results_csv(results, 'svtests'))):
        if r['status'] not in NODB:
            continue
        job = dict(stage='svtests', name=r['case'], mode='', status=r['status'], detail=r['detail'])
        sv = os.path.join(root, 'tests', r['case'])
        params = sm.parse_metadata(sv)
        sm.apply_libs(params, libs, third_party)
        work = '@OUT@'
        cmd, sverilog = sm.surelog_cmd(params, work)
        sl = cmd[1:cmd.index('-mt')]
        su = sm.slang_cmd(params, sverilog, '@OUT@')[1:-2]
        job.update(cwd=os.path.dirname(sv), sl=sl, su=su, env={}, tags=params['tags'],
                   should_fail=params['should_fail'])
        c = ctl.get(r['case'])
        if c:
            job['control_surelog'] = c['surelog'] + ' ' + c['surelog_msg'][:200]
        if r['status'] == 'SURELOG_CRASH':
            job.pop('su')      # the harness does not run slang-uhdm there
        out.append(job)
    return out


def rows_probe(results):
    import check_probe as cp
    out = []
    for r in csv.DictReader(open(results_csv(results, 'probe'))):
        if r['status'] not in NODB:
            continue
        d = os.path.join(REPO, 'tests', 'probe', r['case'])
        v = cp.is_verilog_case(r['case'])
        out.append(dict(stage='probe', name=r['case'], mode='', status=r['status'], detail=r['detail'],
                        cwd=d, sl=[a for a in (cp.SL_ARGS_V if v else cp.SL_ARGS) if a not in ('-mt', '0', '-mp')],
                        su=list(cp.SU_ARGS_V if v else cp.SU_ARGS) + vg.SLANG_ACCEPT, env={}))
    return out


# ------------------------------------------------------------------ the runs

def cap():
    resource.setrlimit(resource.RLIMIT_AS, (5000000 * 1024, 5000000 * 1024))
    os.nice(10)


def safe(name):
    return re.sub(r'[^A-Za-z0-9_.+-]', '_', name)


def golden_verdict(job, db, timeout):
    """What a database slang-uhdm wrote now reads against the cached golden of
    the row: EQUAL, CMP_NOTEQUAL, STRICT_NOTEQUAL, or the golden's absence
    (`no golden: <Surelog's outcome>`). Only the cache is read: Surelog is
    not run for this."""
    if job['stage'] in ('probe', 'downstream'):
        # a probe golden is keyed by the case's text, a downstream verdict is
        # the equivalence of two netlists: neither is a database comparison here
        return 'not compared (%s)' % job['stage']
    cdir = vg.golden_cache_dir(job['cwd'], job['sl'])
    hit = vg.cache_load(cdir) if cdir else None
    if not hit:
        return 'no golden in the cache'
    status_line, golden, _h = hit
    if not golden:
        return 'no golden: ' + status_line.split('|')[0]
    try:
        cp = subprocess.run([vg.UHDM_CMP, golden, db], capture_output=True, text=True, timeout=timeout)
    except subprocess.TimeoutExpired:
        return 'TIMEOUT'
    if cp.returncode < 0:
        return 'CMP_CRASH'
    if cp.returncode != 0:
        return 'CMP_NOTEQUAL'
    s = vg.strict_verdict(golden, db, timeout)
    return 'EQUAL' if s == 'equal' else ('CMP_NOTEQUAL' if s == 'differ:stage1' else 'STRICT_NOTEQUAL')


def run_row(job, workdir, skip, extra, timeout, reuse=False):
    d = os.path.join(workdir, job['stage'], job['mode'] or 'row', safe(job['name']))
    os.makedirs(d, exist_ok=True)
    res = dict(slang_rc='', slang_log='', surelog_rc='', surelog_log='')
    if reuse and os.path.exists(os.path.join(d, 'slang.log')):
        res.update(slang_rc='reused', slang_log=os.path.join(d, 'slang.log'),
                   slang_db=os.path.exists(os.path.join(d, 'slang.uhdm')))
        if os.path.exists(os.path.join(d, 'surelog.log')):
            res.update(surelog_rc='reused', surelog_log=os.path.join(d, 'surelog.log'))
            return res
        job = dict(job)
        job.pop('su', None)          # slang's log is kept; Surelog runs where it has none
    if 'su' in job:
        db = os.path.join(d, 'slang.uhdm')
        if os.path.exists(db):
            os.unlink(db)
        su = [vg.SLANG_UHDM] + job['su'] + extra + ['-o', db]
        env = dict(os.environ, **job.get('env', {}))
        try:
            p = subprocess.run(su, cwd=job['cwd'], capture_output=True, text=True, timeout=timeout,
                               env=env, preexec_fn=cap)
            rc, txt = p.returncode, (p.stderr or '') + (p.stdout or '')
        except subprocess.TimeoutExpired:
            rc, txt = 'TIMEOUT', ''
        open(os.path.join(d, 'slang.log'), 'w').write(shlex.join(su) + '\n' + txt)
        res.update(slang_rc=rc, slang_log=os.path.join(d, 'slang.log'), slang_db=os.path.exists(db))
        if isinstance(rc, int) and rc < 0:
            res['verdict'] = 'SLANG_CRASH signal %d' % -rc
        elif res['slang_db'] and extra:
            res['verdict'] = golden_verdict(job, db, timeout)
            os.unlink(db)       # an option run keeps the verdict, not the database
    if 'sl' in job and not (skip and skip.search(job['name'] + ' ' + ' '.join(job['sl']) + ' ' + job.get('tags', ''))):
        o = os.path.join(d, 'surelog')
        sl = [vg.SURELOG] + job['sl'] + ['-verbose', '-mt', '0', '-mp', '0', '-o', o]
        try:
            p = subprocess.run(sl, cwd=job['cwd'], capture_output=True, text=True, timeout=120, preexec_fn=cap)
            rc, txt = p.returncode, (p.stdout or '') + (p.stderr or '')
        except subprocess.TimeoutExpired:
            rc, txt = 'TIMEOUT', ''
        open(os.path.join(d, 'surelog.log'), 'w').write(shlex.join(sl) + '\n' + txt)
        res.update(surelog_rc=rc, surelog_log=os.path.join(d, 'surelog.log'))
    return res


# ------------------------------------------------------------------ the class

def errors_of(log):
    try:
        lines = open(log, errors='replace').read().splitlines()[1:]
    except OSError:
        return []
    return [l for l in lines if re.search(r'\berror\b', l)]


def diag_class(line):
    m = re.search(r'\[-W([a-z0-9-]+)\]', line)
    if m:
        return m.group(1)
    m = re.search(r'(?:fatal )?error: (.*)$', line)
    msg = m.group(1) if m else line
    msg = re.sub(r"'[^']*'", "'X'", msg)
    msg = re.sub(r'\d+', 'N', msg)
    return msg.strip()[:80]


def surelog_counts(log):
    try:
        txt = open(log, errors='replace').read()
    except OSError:
        return None
    c = {}
    for k in ('FATAL', 'SYNTAX', 'ERROR'):
        m = re.findall(r'\[\s*%s\] : (\d+)' % k, txt)
        c[k] = int(m[-1]) if m else 0
    files = re.findall(r'\[INF:PP0122\] Preprocessing source file "([^"]+)"', txt)
    # PP0123 is printed before the include is opened: a file that does not
    # exist is followed by PP0101 and was not read
    incs = [f for f in re.findall(r'\[INF:PP0123\] Preprocessing include file "([^"]+)"', txt) if os.path.isfile(f)]
    first = next((l for l in txt.splitlines() if re.match(r'\[(ERR|SNT|FTL):', l)), '')
    return c, files, incs, first


def slang_inputs(job):
    """What slang-uhdm was given: (files, library dirs, library files, include dirs)."""
    files, ydirs, vfiles, incs = set(), [], set(), []
    cwd = job['cwd']

    def ab(p):
        return os.path.realpath(os.path.join(cwd, os.path.expandvars(p)))

    def walk(args, depth=0):
        i = 0
        while i < len(args):
            a = args[i]
            if a in ('-f', '-F') and i + 1 < len(args):
                fp = ab(args[i + 1])
                try:
                    txt = open(fp, errors='replace').read()
                except OSError:
                    txt = ''
                txt = re.sub(r'//[^\n]*|#[^\n]*', '', txt)
                if depth < 8:
                    walk(shlex.split(txt, posix=True) if '"' in txt else txt.split(), depth + 1)
                i += 2
                continue
            if a in ('--libmap', '--cfgfile') and i + 1 < len(args):
                todo = [ab(args[i + 1])]
                while todo:
                    mp = todo.pop()
                    if mp in vfiles:
                        continue
                    vfiles.add(mp)
                    try:
                        txt = re.sub(r'//[^\n]*', '', open(mp, errors='replace').read())
                    except OSError:
                        txt = ''
                    md = os.path.dirname(mp)
                    for m in re.finditer(r'(?m)^\s*include\s+([^;\s]+)\s*;', txt):
                        todo.append(os.path.realpath(os.path.join(md, m.group(1))))
                    for m in re.finditer(r'\blibrary\s+\w+\s+([^;]*);', txt):
                        for pat in re.split(r'[,\s]+', m.group(1)):
                            if pat and not pat.startswith('-'):
                                import glob as _g
                                full = os.path.join(md, pat)
                                if pat.endswith('/'):
                                    full += '*'
                                vfiles.update(os.path.realpath(x) for x in _g.glob(full))
                i += 2
                continue
            if a == '-y' and i + 1 < len(args):
                ydirs.append(ab(args[i + 1])); i += 2; continue
            if a == '-v' and i + 1 < len(args):
                vfiles.add(ab(args[i + 1])); i += 2; continue
            if a in ('-I', '--include-directory') and i + 1 < len(args):
                incs.append(ab(args[i + 1])); i += 2; continue
            if a.startswith('+incdir+'):
                incs.extend(ab(x) for x in a[len('+incdir+'):].split('+') if x); i += 1; continue
            if a.startswith('-I'):
                incs.append(ab(a[2:])); i += 1; continue
            if a.startswith(('-', '+')):
                if a in ('--top', '-G', '--libmap', '--timescale', '--bb_mod', '--bb_inst', '--cfg',
                         '--cfgfile', '-L', '--std', '-o'):
                    i += 2
                    continue
                i += 1
                continue
            files.add(ab(a))
            i += 1
    walk(job['su'])
    return files, ydirs, vfiles, incs


def inputs_check(job, sl_files, sl_incs, odir='', errs=()):
    files, ydirs, vfiles, incs = slang_inputs(job)
    missing = []
    for f in sl_files:
        r = os.path.realpath(f)
        if odir and r.startswith(os.path.realpath(odir) + os.sep):
            continue        # a file Surelog writes itself (its VHDL translation)
        if r in files or r in vfiles or os.path.dirname(r) in [os.path.realpath(y) for y in ydirs]:
            continue
        if os.path.isfile(r) and os.path.getsize(r) == 0:
            continue        # an empty file (a `.map` Surelog reads from its directory unasked) holds nothing
        missing.append(r)
    for f in sl_incs:
        r = os.path.realpath(f)
        dirs = incs + [os.path.dirname(x) for x in files | vfiles]
        if any(r.startswith(os.path.realpath(dd) + os.sep) for dd in dirs):
            continue
        # slang also finds an include by its path from the including file's
        # directory (`../../models/x.v`): it is missing only when slang says so
        if not any(os.path.basename(r) in e and re.search(r'No such file|could not find|not found', e)
                   for e in errs):
            continue
        missing.append('inc:' + r)
    extra = [f for f in files if f not in {os.path.realpath(x) for x in sl_files} and os.path.exists(f)]
    return missing, extra


UNKNOWN_RE = re.compile(r"unknown (?:module|package|class or package|interface|macro or compiler directive) '`?([A-Za-z_$][\w$]*)'"
                        r"|'([^']+)': No such file or directory")


def definitions_check(errs, read):
    """For each name slang reports unknown (a module, a package, a macro) or
    each include it does not find: where, in the files Surelog read, that
    name is defined, or which include file of that name Surelog opened."""
    out = []
    names = set()
    for e in errs:
        for m in UNKNOWN_RE.finditer(e):
            names.add(('def', m.group(1)) if m.group(1) else ('inc', m.group(2)))
    for kind, n in sorted(names)[:6]:
        hit = ''
        if kind == 'inc':
            hit = next((f for f in read if os.path.basename(f) == os.path.basename(n)), '')
        else:
            pat = re.compile(r'(?m)^\s*(?:`define\s+%s\b|(?:module|macromodule|package|interface|program|primitive|class|config)\s+(?:automatic\s+|static\s+)?%s\b)'
                             % (re.escape(n), re.escape(n)))
            for f in read:
                try:
                    if pat.search(open(f, errors='replace').read()):
                        hit = f
                        break
                except OSError:
                    pass
        out.append('%s %s: %s' % (kind, n, ('Surelog read it in ' + portable(hit)) if hit else 'Surelog read none'))
    return '; '.join(out)


# The words Surelog's lexer reads as keywords only in a file it lexes as
# SystemVerilog (grammar/SV3_1aLexer.g4, the rules guarded by `{ sverilog }?`):
# in a file it lexes as Verilog each is an identifier. A file is lexed as
# Verilog unless its extension is exactly `.sv` or Surelog runs in full SV
# mode (`-sverilog`, or `-sv` not followed by a file); the file form `-sv
# <file>` does not change the lexer (measured, tools/probe/r11u844repro), and
# an included file takes its includer's mode. slang-uhdm reads such a file
# under a keyword version that frees the words it uses where one exists
# (§ verilogKeywordSet844); a row the audit still finds here is one no
# keyword version of slang reads (another SystemVerilog keyword in the same
# file, or one of the words as a type) or whose second reading holds another
# error of slang's (an unknown module, an order of declarations), and the
# tool printed the first reading's diagnostics: slang's limit.
VERILOG_MODE_IDENTIFIERS = {'type', 'ref', 'new', 'byte', 'bit', 'logic', 'var', 'context', 'expect', 'soft',
                            'global', 'do', 'this', 'randomize', 'final', 'sample'}


def full_sv_mode(sl):
    """Surelog's full SystemVerilog mode: `-sverilog`, or `-sv` with no file
    after it (CommandLineParser.cpp: `-sv` takes the next word as a file only
    when it does not start with `-`)."""
    return '-sverilog' in sl or any(a == '-sv' and (i + 1 == len(sl) or sl[i + 1].startswith('-'))
                                    for i, a in enumerate(sl))


def keyword_identifier(job, errs):
    """The word of VERILOG_MODE_IDENTIFIERS a slang error points at (or ends
    just after) in a file Surelog lexes as Verilog, else ''."""
    sl = job.get('sl') or []
    cwd = job.get('cwd', '')
    if full_sv_mode(sl):
        return ''
    for e in errs:
        m = re.match(r'(.+?):(\d+):(\d+): (?:fatal )?error:', e)
        if not m:
            continue
        p = os.path.join(cwd, m.group(1))
        if p.endswith('.sv'):
            continue
        try:
            line = open(p, errors='replace').read().split('\n')[int(m.group(2)) - 1]
        except (OSError, IndexError):
            continue
        col = int(m.group(3)) - 1
        w = re.match(r'[A-Za-z_][A-Za-z0-9_$]*', line[col:])
        if w and w.group(0) in VERILOG_MODE_IDENTIFIERS:
            return w.group(0)
        b = re.search(r'([A-Za-z_][A-Za-z0-9_$]*)\s*$', line[:col])
        if b and b.group(1) in VERILOG_MODE_IDENTIFIERS:
            return b.group(1)
    return ''


def lexing_mode_differs(job):
    """Surelog in full SV mode while slang-uhdm models the Verilog lexer (no
    `--sverilog`), or the reverse: the two tools read a non-`.sv` file in
    different modes (a uhdm2rtlil test whose `top` directive puts `-sv` before
    `-top` gives Surelog full SV mode)."""
    sl, su = job.get('sl') or [], job.get('su') or []
    cwd = job.get('cwd', '')
    srcs = [a for a in su if not a.startswith(('-', '+')) and not a.endswith('.sv')
            and os.path.isfile(os.path.join(cwd, a))]
    return bool(srcs) and full_sv_mode(sl) != ('--sverilog' in su)


def tool_failure_of(res):
    """The run's failure of slang-uhdm itself (class X), else None."""
    rc = res.get('slang_rc')
    if isinstance(rc, int) and rc < 0:
        return 'signal %d' % -rc
    try:
        log = open(res['slang_log'], errors='replace').read().split('\n', 1)[-1]
    except (OSError, KeyError, TypeError):
        return None
    tf = vg.tool_failure(rc if isinstance(rc, int) else vg.TOOL_FAILURE_RC, log)
    if tf:
        return tf
    m = re.search(r'^slang-uhdm: error: (source:\d+:\d+: .*)$', log, re.M)
    return ('exception: ' + m.group(1)) if m else None


def classify(job, res):
    """-> (class, reason, inputs, surelog)."""
    st = job['status']
    if st in NOT_RUN or ('su' not in job and st != 'SURELOG_CRASH'):
        return ('-', st + ': ' + (job.get('detail') or ''), '', '')
    if st == 'SURELOG_CRASH':
        return ('-', 'Surelog died of a signal; slang-uhdm is not run', '', job.get('control_surelog', ''))
    errs = errors_of(res['slang_log'])
    reason = min(errs) if errs else ''
    sl = surelog_counts(res['surelog_log']) if res.get('surelog_log') else None
    sl_txt, inputs = '', 'not run (--surelog-skip)'
    # A Surelog run that gave no answer (its timeout, a signal: the machine's
    # as much as Surelog's) is not a clean run: its empty log read `clean`
    # and made a row of class B read S in one run and B in the next.  It is
    # read as a row Surelog was not run on, and says so.
    src = res.get('surelog_rc')
    if sl and (src == 'TIMEOUT' or (isinstance(src, int) and src < 0)):
        sl = None
        sl_txt = 'no answer (%s)' % (src if src == 'TIMEOUT' else 'signal %d' % -src)
        inputs = 'not compared (Surelog gave no answer)'
    missing = []
    if sl:
        c, files, incs, first = sl
        n = c['FATAL'] + c['SYNTAX'] + c['ERROR']
        sl_txt = ('errors=%d %s' % (n, first[:160])) if n else 'clean'
        missing, extra = inputs_check(job, files, incs, os.path.join(os.path.dirname(res['surelog_log']), 'surelog'),
                                      errs)
        inputs = ('MISSING ' + ' '.join(portable(m) for m in missing[:4])) if missing else (
            'same (%d files%s)' % (len(files), ', %d more given to slang' % len(extra) if extra else ''))
        if not files:
            inputs = 'Surelog read no file'
        defs = definitions_check(errs, files + incs)
        if defs:
            inputs += '; ' + defs
    elif job.get('control_surelog'):
        sl_txt = job['control_surelog']
    allsrc = [a for a in job['su'] if not a.startswith(('-', '+'))]
    if res.get('slang_db'):
        return ('?', 'slang-uhdm wrote a database now', inputs, sl_txt)
    tf = tool_failure_of(res)
    if tf:
        return ('X', "slang-uhdm's own failure: " + tf, inputs, sl_txt)
    if any(is_vhdl(a) for a in allsrc) or any(re.search(r'\.vhdl?:\d+', e) for e in errs):
        return ('V', 'VHDL source', inputs, sl_txt)
    whole = '\n'.join(errs)
    if '-batch' in job['sl']:
        return ('T', 'a batch test: slang-uhdm was given ' + ('no source' if job['mode'] == 'default' else 'the batch file as a source') + ': ' + reason, inputs, sl_txt)
    if 'no input files' in whole:
        return ('T', 'no source reached slang-uhdm: ' + reason, inputs, sl_txt)
    if 'use the --std option' in whole:
        return ('T', 'language version: ' + reason, inputs, sl_txt)
    if re.search(r"unknown command line argument|command file '[^']*': No such file", whole):
        return ('T', 'file list syntax: ' + reason, inputs, sl_txt)
    if re.search(r"error: '\s", whole):
        return ('T', 'source name with white space: ' + reason, inputs, sl_txt)
    if missing:
        return ('T', 'input differs: ' + reason, inputs, sl_txt)
    if lexing_mode_differs(job):
        return ('T', 'lexing mode: Surelog reads %s non-.sv source in %s mode: ' % (
            'a', 'SystemVerilog' if full_sv_mode(job['sl']) else 'Verilog') + reason, inputs, sl_txt)
    kw = keyword_identifier(job, errs)
    if kw:
        return ('S', "keyword set, slang's limit: '%s' is an identifier in a file Surelog lexes as Verilog "
                "and the reading under a keyword version that frees it was not kept (no keyword version "
                "reads the file, or that reading holds another error of slang's): " % kw + reason, inputs, sl_txt)
    if job['stage'] == 'svtests' and st == 'BOTH_REJECT':
        return ('B', reason, inputs, sl_txt)
    if sl and sl_txt != 'clean' and not sl_txt.startswith('errors=0'):
        return ('B', reason, inputs, sl_txt)
    return ('S', reason, inputs, sl_txt)


def main():
    ap = argparse.ArgumentParser(description=__doc__, formatter_class=argparse.RawDescriptionHelpFormatter)
    ap.add_argument('--workdir', required=True)
    ap.add_argument('--results', default=os.path.join(REPO, 'results'))
    ap.add_argument('--jobs', type=int, default=3)
    ap.add_argument('--stages', default='surelog,uhdm2rtlil,svtests,probe,downstream')
    ap.add_argument('--surelog-skip', default=DEFAULT_SKIP,
                    help="regex on name, Surelog arguments and tags: rows Surelog is not run on (default: the designs "
                         "too large to run beside a gate, DEFAULT_SKIP; '' runs Surelog on every row)")
    ap.add_argument('--no-surelog', action='store_true')
    ap.add_argument('--svtests-control', default='', help='a sweep directory of the sv-tests stage (its matrix.csv)')
    ap.add_argument('--slang-extra', default='', help='options added to every slang-uhdm run')
    ap.add_argument('--filter', default='')
    ap.add_argument('--out', default='')
    ap.add_argument('--timeout', type=int, default=600)
    ap.add_argument('--reuse', action='store_true', help='classify from the logs of an earlier run in --workdir')
    a = ap.parse_args()
    vg.WORK_ROOT = a.workdir
    jobs = []
    st = a.stages.split(',')
    if 'surelog' in st:
        jobs += rows_surelog(a.results, 'surelog')
    if 'uhdm2rtlil' in st:
        jobs += rows_surelog(a.results, 'uhdm2rtlil')
    if 'downstream' in st:
        jobs += rows_downstream(a.results)
    if 'svtests' in st:
        jobs += rows_svtests(a.results, a.svtests_control)
    if 'probe' in st:
        jobs += rows_probe(a.results)
    if a.filter:
        jobs = [j for j in jobs if re.search(a.filter, j['name'])]
    skip = re.compile(a.surelog_skip) if a.surelog_skip else None
    if a.no_surelog:
        skip = re.compile('.')
    extra = shlex.split(a.slang_extra)
    print(f'{len(jobs)} rows', flush=True)
    out = a.out or os.path.join(a.workdir, 'audit.csv')
    os.makedirs(a.workdir, exist_ok=True)
    rows = []
    with concurrent.futures.ThreadPoolExecutor(a.jobs) as ex:
        futs = {ex.submit(run_row, j, a.workdir, skip, extra, a.timeout, a.reuse): j for j in jobs}
        for i, f in enumerate(concurrent.futures.as_completed(futs), 1):
            j = futs[f]
            res = f.result()
            cls, reason, inputs, slt = classify(j, res)
            rows.append(dict(stage=j['stage'], name=j['name'], mode=j['mode'], status=j['status'], cls=cls,
                             diag=diag_class(reason) if cls in 'SBT' and reason else '',
                             reason=portable(reason)[:200], inputs=portable(inputs)[:300], surelog=portable(slt)[:200],
                             slang_rc=res['slang_rc'], surelog_rc=res['surelog_rc'],
                             verdict=res.get('verdict', '')))
            if i % 100 == 0:
                print(f'  {i}/{len(jobs)}', flush=True)
    rows.sort(key=lambda r: (r['stage'], r['name'].lower(), r['mode']))
    cols = ['stage', 'name', 'mode', 'status', 'cls', 'diag', 'reason', 'inputs', 'surelog', 'slang_rc', 'surelog_rc',
            'verdict']
    with open(out, 'w', newline='') as f:
        w = csv.DictWriter(f, fieldnames=cols)
        w.writeheader()
        for r in rows:
            w.writerow(r)
    tot = {}
    for r in rows:
        k = (r['stage'], r['mode'], r['cls'])
        tot[k] = tot.get(k, 0) + 1
    for k in sorted(tot):
        print(' '.join(k), tot[k])
    print('wrote', out)


if __name__ == '__main__':
    main()
