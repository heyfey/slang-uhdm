#!/usr/bin/env python3
"""Compare slang-uhdm's UHDM against Surelog's, over either corpus, two ways.

Claiming "equal to golden" needs both halves of the picture, so every test can
be run in two modes:

  default   -- both tools get the source files and nothing else.  Isolates the
               emitter from all flag handling: if this fails, the model itself
               differs.
  testflags -- Surelog gets the test's own command line VERBATIM; slang-uhdm
               gets the same line with the UHDM-irrelevant parts removed
               (caching, threading, logging, preprocessor dumps, output paths).
               Nothing UHDM-relevant is ever dropped silently: an unimplemented
               UHDM-relevant flag classes the test UNTRANSLATABLE and names the
               flag.
  folded    -- diagnostic overlay for the -elabuhdm tests only: the test's own
               flags minus -elabuhdm on BOTH sides, comparing the folded models
               those tests never normally show.  Elab output is derived from
               the folded tree by shared UHDM library code, so a test that is
               folded-not-equal should be fixed folded-first; one that is
               folded-equal but testflags-not-equal is an elab-frontier bug.
               Tests without -elabuhdm produce no folded row (testflags already
               compares their folded model).

slang-uhdm deliberately does NOT mirror Surelog's whole CLI -- it is a UHDM
emitter, not a Surelog clone.  General compiler options are slang's business
and Surelog-only plumbing is nobody's.  The asymmetry lives here instead.

Corpora:
  surelog     third_party/Surelog/{tests,third_party/tests} -- one `<Name>.sl`
              command line per test (794 of them).
  uhdm2rtlil  third_party/uhdm2rtlil/test -- `dut.sv`/`dut.v` per dir, or a
              `project.f` filelist naming several sources plus directives;
              the four nested families (sv_tests, yosys_issues,
              sv_elab_issues, slang_issues) one directory deeper, named
              `<family>/<test>`.

Statuses: CMP_EQUAL, STRICT_NOTEQUAL, CMP_NOTEQUAL, SLANG_REJECT, SLANG_CRASH,
SURELOG_FAIL, NO_UHDM, UNTRANSLATABLE, NO_DATABASE, TIMEOUT, DEFERRED.
SLANG_CRASH is a run of slang-uhdm that a signal ended (detail `signal <n>`)
or that the export's own failure ended after slang compiled the design without
an error (exit 5, detail `exception: <message>`): never a rejection, and a
regression unless the baseline records the crash (an open row).
Since the strict flip (2026-09-24) a row is CMP_EQUAL only when uhdm-cmp reads
the pair equal AND uhdm-strictcmp reads it STRICT_EQUAL; a pair uhdm-cmp reads
equal that the strict comparator does not is STRICT_NOTEQUAL, with the strict
verdict in the detail column (and, as on every judge-equal row, in `strict`).
"""

import argparse
import concurrent.futures
import glob
import os
import re
import shlex
import shutil
import signal
import subprocess
import sys

# ---------------------------------------------------------------- locations
#
# Everything the sweep needs is resolved relative to THIS repository so a
# fresh clone runs the same two corpora the same way:
#   third_party/Surelog     the pinned Surelog (producer binary, its test
#                           suite, third_party/tests and third_party/UVM)
#   third_party/uhdm2rtlil  the pinned uhdm2rtlil checkout (its test/ corpus)
# The producer tools come from the Surelog submodule's build tree
# (build/bin/surelog, build/third_party/UHDM/bin/uhdm-{cmp,dump}); every
# location can be overridden by the environment variable of the same name.
REPO_ROOT = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
SURELOG_ROOT = os.environ.get('SURELOG_ROOT') or os.path.join(
    REPO_ROOT, 'third_party', 'Surelog')
UHDM2RTLIL_TESTS = os.environ.get('UHDM2RTLIL_TESTS') or os.path.join(
    REPO_ROOT, 'third_party', 'uhdm2rtlil', 'test')


def svtests_root():
    """The sv-tests checkout of the fifth stage: $SVTESTS_ROOT, else
    third_party/sv-tests (where scripts/setup_svtests.sh puts it), else a
    checkout next to this repository."""
    env = os.environ.get('SVTESTS_ROOT')
    if env:
        return env
    inside = os.path.join(REPO_ROOT, 'third_party', 'sv-tests')
    beside = os.path.join(os.path.dirname(REPO_ROOT), 'sv-tests')
    return inside if os.path.isdir(os.path.join(inside, 'tests')) or not os.path.isdir(beside) else beside


def default_jobs():
    """The default of every harness's --jobs: one job per core, limited by
    memory. A job (one Surelog, slang-uhdm, uhdm-cmp or Yosys run) is budgeted
    SWEEP_GB_PER_JOB gigabytes (default 5: the large rows of the corpora and
    the downstream equivalence check need several each)."""
    cpus = os.cpu_count() or 1
    try:
        with open('/proc/meminfo') as f:
            kb = int(next(l for l in f if l.startswith('MemTotal:')).split()[1])
    except (OSError, StopIteration, ValueError):
        return cpus
    per = float(os.environ.get('SWEEP_GB_PER_JOB', '5'))
    return max(1, min(cpus, int(kb / 2**20 / per)))


def portable(text, **roots):
    """`text` with this machine's locations replaced, so a csv written on one
    machine equals the csv of another: the repository root is dropped, each
    `name=path` root becomes `name` (the harnesses pass their work directory
    as `<work>`), the home directory becomes `~`."""
    # The corpus roots can be overridden to another location (SURELOG_ROOT,
    # UHDM2RTLIL_TESTS): they read as their place in the repository.
    roots = dict({'third_party/Surelog': SURELOG_ROOT,
                  'third_party/uhdm2rtlil/test': UHDM2RTLIL_TESTS}, **roots)
    subs = [(os.path.realpath(p), n) for n, p in roots.items() if p]
    subs += [(p, n) for n, p in roots.items() if p]
    subs += [(os.path.realpath(REPO_ROOT) + os.sep, ''), (REPO_ROOT + os.sep, '')]
    home = os.path.expanduser('~')
    if home and home != '/':
        subs.append((home, '~'))
    for a, b in sorted(set(subs), key=lambda ab: -len(ab[0])):
        text = text.replace(a, b)
    return text


WORK_ROOT = None    # a harness sets its --workdir here: portable() names it <work>


def _short(text, n=140):
    """A tool's message for the detail column: made portable FIRST, cut after,
    so the kept text does not depend on how long this machine's paths are."""
    return portable(text, **({'<work>': WORK_ROOT} if WORK_ROOT else {}))[:n]


def _tool(env, *candidates):
    """First existing candidate, else the first one (so the error names it)."""
    v = os.environ.get(env)
    if v:
        return v
    for c in candidates:
        if c and os.path.exists(c):
            return c
    return candidates[0]


SURELOG = _tool('SURELOG', os.path.join(SURELOG_ROOT, 'build', 'bin', 'surelog'),
                shutil.which('surelog'))
SLANG_UHDM = _tool('SLANG_UHDM', os.path.join(REPO_ROOT, 'build', 'slang-uhdm'))

# The options under which slang accepts what Surelog accepts
# (GOLDEN_EQUIVALENCE.md 2.12).  Surelog compiles sources that slang, read
# strictly, rejects: an instance of a module no file defines, a name used
# before its declaration, an index outside its range, an unknown system task.
# slang has an option for each of these leniencies, and every harness passes
# them to every slang-uhdm run, one by one: slang's `--compat all` bundle also
# holds --infer-input-ports-as-vars and --allow-hierarchical-const, which
# change the database of sources slang compiles without them, and
# --allow-toplevel-iface-ports, with which pinned slang dies on one test.
# The diagnostics are the ones `--compat all` leaves as warnings
# (third_party/slang/source/driver/CompatSettings.cpp).  The list is part of
# how a verdict is measured: a change of it measures the baselines again.
# SLANG_ACCEPT=0 in the environment runs slang as it is (the gate before the
# list existed).
SLANG_ACCEPT_FLAGS = [
    '--ignore-unknown-modules', '--allow-use-before-declare', '--allow-genblk-reference',
    '--relax-enum-conversions', '--relax-string-conversions', '--allow-bare-value-param-assigment',
    '--allow-merging-ansi-ports', '--allow-lib-module-redef',
]
SLANG_ACCEPT_DIAGS = [
    'duplicate-definition', 'bad-procedural-force', 'unknown-sys-name', 'nonstandard-hierarchical-cross',
    'nonstandard-string-concat', 'nonstandard-inside', 'mixed-var-assigns', 'multiple-cont-assigns',
    'multiple-always-assigns', 'misplaced-trailing-separator', 'initializer-required', 'string-int-concat',
    'nonstandard-null-edge', 'nonstandard-pattern-context', 'index-oob', 'range-oob', 'range-width-oob',
    'implicit-port-type-mismatch', 'split-distweight-op', 'dpi-pure-task', 'specify-condition-expr',
    'foreach-call-expr', 'dynamic-non-procedural', 'qualifiers-on-out-of-block', 'member-impl-not-found',
    'package-import-in-class', 'nonstandard-bare-assoc-pattern', 'literal-leading-underscore',
    'ref-arg-automatic', 'range-select-reversed', 'nonstandard-constraint-block', 'format-empty-arg',
    'format-too-many-args', 'clockvar-target-assign', 'cross-ident-in-binsof', 'ref-arg-in-fork-join',
    'cannot-index-scalar', 'string-in-constraint', 'virtual-arg-name-mismatch', 'undefined-param-override',
    'redefinition', 'redefinition-different-type', 'nonstandard-empty-assoc-pattern', 'virtual-iface-hier-ref',
    'udp-row-conflict', 'ifnone-edge-sensitive', 'nonstandard-stream-size-cast', 'format-type',
    'format-no-arg', 'format-unspecified-type', 'bind-type-not-found', 'randomize-override-visibility',
    'generic-class-scope', 'const-no-initializer', 'empty-class-params', 'qualifier-not-first',
]
SLANG_ACCEPT = ([] if os.environ.get('SLANG_ACCEPT') == '0' else
                SLANG_ACCEPT_FLAGS + ['-Wno-error=' + d for d in SLANG_ACCEPT_DIAGS])
# uhdm-cmp / uhdm-dump: the Surelog submodule's build tree first, then this
# tree's own in-tree build of the same UHDM commit, then PATH.
_UHDM_BINS = (os.path.join(SURELOG_ROOT, 'build', 'third_party', 'UHDM', 'bin'),
              os.path.join(REPO_ROOT, 'build', 'third_party', 'Surelog', 'third_party', 'UHDM', 'bin'))
UHDM_CMP = _tool('UHDM_CMP', *[os.path.join(d, 'uhdm-cmp') for d in _UHDM_BINS],
                 shutil.which('uhdm-cmp'))
UHDM_DUMP = _tool('UHDM_DUMP', *[os.path.join(d, 'uhdm-dump') for d in _UHDM_BINS],
                  shutil.which('uhdm-dump'))
# uhdm-strictcmp (tools/uhdm-strictcmp): uhdm-cmp's verdict first, then the
# judge-blind fields; fills the sweep's `strict` column on every row uhdm-cmp
# reads equal, and decides CMP_EQUAL against STRICT_NOTEQUAL. REQUIRED: a
# missing binary stops the sweep (the gate must not pass without its equality).
STRICT_CMP = _tool('STRICT_CMP', os.path.join(REPO_ROOT, 'build', 'uhdm-strictcmp'),
                   os.path.join(REPO_ROOT, 'build-intree', 'uhdm-strictcmp'),
                   shutil.which('uhdm-strictcmp'))

# ---------------------------------------------------------------- golden cache
#
# The golden side is IMMUTABLE: Surelog's database for a given (test dir,
# argv) never changes while the Surelog binary and test sources are pinned.
# Re-running Surelog on every sweep -- by every agent, every verifier, every
# gate -- regenerated byte-identical goldens thousands of times and dominated
# sweep wall-clock. Cache key: Surelog's version line + the test dir and argv
# spelled relative to the corpus roots (minus the run-local -o/-mt/-mp tail),
# so one cache serves every clone on a machine and can be copied between
# machines. The default location is ~/.cache/slang-uhdm-goldens; a fresh
# clone's first sweep fills it and every later sweep is served from it. Concurrent writers (worktree agents
# share this cache) stay safe via write-to-temp + atomic rename.
# GOLDEN_CACHE=0 disables; GOLDEN_CACHE=<dir> relocates.

import hashlib

_cache_env = os.environ.get('GOLDEN_CACHE', '')
CACHE_ENABLED = _cache_env != '0'
CACHE_ROOT = _cache_env if _cache_env not in ('', '0') else os.path.join(
    os.path.expanduser('~'), '.cache', 'slang-uhdm-goldens')


def _surelog_identity():
    """The producer's own version line ("VERSION: 1.87"), so the key is the
    same on every machine and every clone that runs the pinned Surelog."""
    try:
        out = subprocess.run([SURELOG, '--version'], capture_output=True,
                             text=True, timeout=60).stdout
    except (OSError, subprocess.SubprocessError):
        out = ''
    for line in out.splitlines():
        if line.startswith('VERSION'):
            return 'surelog ' + line.split(':', 1)[1].strip()
    st = os.stat(SURELOG)
    return '%s|%d|%d' % (SURELOG, st.st_mtime_ns, st.st_size)


def _surelog_revision():
    """The git commit the producer was built from, 12 hex digits, or 'norev'.

    Two Surelog builds of different commits can print the same version line,
    so the version line alone cannot name the goldens. The commit is read from
    the checkout that holds the binary (the pinned submodule by default)."""
    d = os.path.dirname(os.path.realpath(SURELOG))
    for _ in range(8):
        if os.path.exists(os.path.join(d, '.git')):
            try:
                out = subprocess.run(['git', '-C', d, 'rev-parse', 'HEAD'],
                                     capture_output=True, text=True, timeout=60).stdout.strip()
            except (OSError, subprocess.SubprocessError):
                out = ''
            if re.fullmatch(r'[0-9a-f]{40}', out):
                return out[:12]
            break
        up = os.path.dirname(d)
        if up == d:
            break
        d = up
    return 'norev'


_CACHE_BASE = None


def cache_base():
    """CACHE_ROOT/<surelog commit>: every golden lives under the commit of the
    producer that built it, so a moved Surelog pin never reads an old golden."""
    global _CACHE_BASE
    if _CACHE_BASE is None:
        _CACHE_BASE = os.path.join(CACHE_ROOT, _surelog_revision())
    return _CACHE_BASE


_IDENTITY = None


def _portable(s):
    """A path under a corpus root, spelled the same in every clone."""
    for tag, root in (('$SURELOG_ROOT', SURELOG_ROOT),
                      ('$UHDM2RTLIL_TESTS', UHDM2RTLIL_TESTS)):
        if s == root or s.startswith(root + os.sep):
            return tag + s[len(root):]
    return s


def _reaches_outside(sl_args):
    """True when any argument names a path outside the test's own directory
    (`..` or absolute; in any element of a `+`-separated list, as in
    `+incdir+.+../lib`). Surelog then spells `__FILE__` as an ABSOLUTE path,
    which lands in judged string constants (text and size), so the golden of
    such a test is specific to where the corpus is checked out."""
    return any(os.path.isabs(a) or
               any('..' in p.split('/') for p in a.split('+')) or
               a.startswith(('-I..', '-y..', '-v..'))
               for a in sl_args)


def golden_cache_dir(dirpath, sl_args):
    global _IDENTITY
    if _IDENTITY is None:
        _IDENTITY = _surelog_identity()
    parts = [_IDENTITY, _portable(dirpath)] + [_portable(a) for a in sl_args]
    if _reaches_outside(sl_args):
        parts.append(os.path.abspath(dirpath))   # per-location golden
    key = hashlib.sha1('\0'.join(parts).encode()).hexdigest()[:20]
    return os.path.join(cache_base(), key)


# A run of Surelog that wrote no golden is cached when the outcome is
# Surelog's own answer for the sources: it ended by itself (it rejected the
# sources, or wrote a database and reported errors) or it died of a
# segmentation fault. The same Surelog on the same sources answers the same,
# so a later sweep reads the outcome and does not run Surelog again (a test
# that is not expected to give a golden is not run every time; our exporter
# still runs on it). An outcome the machine can cause is NOT cached: a
# timeout, or a death by any other signal (the kernel's out-of-memory kill, an
# abort on a failed allocation). The cache is first-write-wins and a hit
# short-circuits the run, so a cached flake would never get another chance.
# Such a row is retried every sweep, unless GOLDEN_CACHE_FAILURES=1 stores it
# (a deliberate run on a quiet machine, for a row the baseline already
# records as a timeout).
CACHE_FAILURES = os.environ.get('GOLDEN_CACHE_FAILURES', '') == '1'


def own_outcome(rc):
    # rc: a subprocess return code, or 'TIMEOUT'
    return isinstance(rc, int) and (rc >= 0 or rc == -signal.SIGSEGV)


def cache_store(cdir, uhdm_path, status_line, own=False):
    # own: the run wrote no golden and the outcome is Surelog's own (own_outcome)
    if uhdm_path is None and not (own or CACHE_FAILURES):
        return
    # A killed writer must not publish or strand state: 0-byte/partial uhdm
    # files are never published (audit found one 0-byte live entry and ~200
    # orphaned .tmp staging dirs, ~20GB, from sweeps killed mid-dump).
    if uhdm_path is not None and os.path.getsize(uhdm_path) == 0:
        return
    tmp = None
    try:
        os.makedirs(cache_base(), exist_ok=True)
        tmp = cdir + '.tmp%d' % os.getpid()
        os.makedirs(tmp, exist_ok=True)
        if uhdm_path:
            shutil.copy2(uhdm_path, os.path.join(tmp, 'golden.uhdm'))
            # (golden.dumphash is no longer written: the strict column
            # replaced the dump comparison.)
        with open(os.path.join(tmp, 'status'), 'wt') as f:
            f.write(status_line)
        if not os.path.isdir(cdir):
            os.replace(tmp, cdir)
        else:
            shutil.rmtree(tmp)
    except (OSError, subprocess.TimeoutExpired):
        pass  # cache is best-effort
    finally:
        if tmp and os.path.isdir(tmp):
            shutil.rmtree(tmp, ignore_errors=True)


def cache_load(cdir):
    # -> (status_line, uhdm_path_or_None, dumphash_or_None), or None on miss
    try:
        with open(os.path.join(cdir, 'status'), 'rt') as f:
            status_line = f.read()
    except OSError:
        return None
    up = os.path.join(cdir, 'golden.uhdm')
    if os.path.isfile(up) and os.path.getsize(up) == 0:
        return None  # corrupt entry: treat as miss
    hp = os.path.join(cdir, 'golden.dumphash')
    dh = None
    if os.path.isfile(hp):
        with open(hp, 'rt') as f:
            dh = f.read().strip()
    return (status_line, up if os.path.isfile(up) else None, dh)


UVM_DIR = os.path.join(SURELOG_ROOT, 'third_party', 'UVM')

SRC_EXTS = ('.v', '.sv', '.vh', '.svh', '.pkg', '.vlt')

# Deferred to a late phase (user decision 2026-07-27): golden generation for
# these OOMs or times out on this machine, failures are uncacheable by design,
# and re-running them to the timeout dominated every sweep's wall-clock
# (~25 min of a ~35 min both-modes sweep). They emit status DEFERRED without
# running either tool. GOLDEN_DEFER=0 disables (for the late-phase revisit on
# capable hardware); GOLDEN_DEFER=<comma-list> overrides the set.
_defer_env = os.environ.get('GOLDEN_DEFER', '')
if _defer_env == '0':
    DEFERRED_TESTS = set()
elif _defer_env:
    DEFERRED_TESTS = set(_defer_env.split(','))
else:
    DEFERRED_TESTS = {'Earlgrey_nexysvideo', 'Earlgrey_Verilator_01_05_21',
                      'Rsd', 'Xgate', 'YosysSmallBoom'}

# ---------------------------------------------------------------------------
# Surelog flag classification.
#
# Only the UHDM-relevant set matters to slang-uhdm.  Everything else is dropped
# here, on the harness side, so Surelog still runs with its full command line.

# Number of arguments each flag consumes, for splitting sources from options.
FLAG_ARITY = {
    '-d': 1, '-o': 1, '-l': 1, '-cache': 1, '-split': 1, '-mt': 1, '-mp': 1,
    '--threads': 1, '-odir': 1, '--Mdir': 1, '-writeppfile': 1, '-builtin': 1,
    '-y': 1, '-v': 1, '-map': 1, '-L': 1, '-top': 1, '--top-module': 1,
    '-bb_mod': 1, '-bb_inst': 1, '-cfg': 1, '-cfgfile': 1, '-batch': 1,
    '-f': 1, '-F': 1, '-wd': 1, '-cd': 1, '-exe': 1, '-pythonlistenerfile': 1,
    '-remap': 2, '-cmd_ign': 2, '-cmd_ren': 2, '-cmd_mrg': 2,
}

# Surelog SUBSTITUTES its own bundled UVM/OVM for any source file whose LEAF
# NAME is `uvm_pkg.sv` or `ovm_pkg.sv` (`Package/Precompiled.cpp`: the ctor
# registers exactly those two names, and `isFilePrecompiled` keys on the leaf
# alone).  A precompiled file is read from `<surelog-install>/pkg/work/*.slpp`
# with NO hash check, so the model Surelog emits describes the UVM that ships
# in the Surelog BUILD TREE (`bin/1800.2-<release>/src`; 1800.2-2017-1.0 when
# this was measured, 1800.2-2020.3.1 since Surelog v1.95), not the UVM the test
# actually named on its command line.
#
# Measured on `Scoreboard` (which compiles `third_party/UVM/uvm-1.2`): the
# golden's `uvm_pkg` holds 41 parameters led by `UVM_VERSION_STRING` and
# `UVM_HDL_MAX_WIDTH` at `dpi/uvm_hdl.svh:54` -- both 1800.2-2017-1.0.  The
# uvm-1.2 sources on the command line have 45 parameters led by the
# `uvm_*_copyright` strings with `UVM_HDL_MAX_WIDTH` at `dpi/uvm_hdl.svh:47`.
# Re-run Surelog with `-noprecompiledcache` and its 45 parameters match
# slang-uhdm's 45 name-for-name and line-for-line.
#
# So the substitution is not a model difference we could ever emit -- it is the
# golden describing a different source text.  It also makes the golden depend
# on the Surelog build tree rather than on the test, which is the same class of
# environment leak as `-mt`/`-mp` (already pinned to 0 on the golden side).
# The guard is applied ONLY when a precompiled leaf name is actually present,
# so the golden-cache key -- and therefore every cached golden -- is unchanged
# for every other test in both corpora.
PRECOMPILED_LEAVES = ('uvm_pkg.sv', 'ovm_pkg.sv')


def precompiled_guard(parts):
    """['-noprecompiledcache'] when any argument names a file Surelog would
    serve from its bundled precompiled package cache, else []."""
    for p in parts:
        if os.path.basename(p) in PRECOMPILED_LEAVES:
            return ['-noprecompiledcache']
    return []


# No effect on the database: caching, threading, logging, preprocessor output,
# output location, Python hooks, GC, EDA-compat shims.  `-nopython` and
# `-gc`/`-nogc` were each measured at 0 dump-line change.
# NOTE `-noprecompiledcache` is listed here because dropping it from the SLANG
# side is right (slang has no such cache); it is emphatically NOT a no-op on the
# Surelog side -- see `precompiled_guard` above.
IRRELEVANT_NOARG = {
    '-parse', '-nocache', '-noprecompiledcache', '-nowritecache', '-nohash',
    '-createcache', '-writepp', '-lineoffsetascomments', '-outputlineinfo',
    '-pploc', '-ppextra_loc', '-filterdirectives', '-filtercomments',
    '-verbose', '-nostdout', '-profile', '-replay',
    '-noinfo', '-nonote', '-nowarning', '-lowmem',
    '-nopython', '-gc', '-nogc', '-init', '-pythonlistener',
    '-sv',  # `-sv <file>`: slang parses SystemVerilog unconditionally
    # Foreign simulator flags (VCS, Verilator) that appear in .sl files.  Surelog
    # accepts and ignores them: each was measured at 0 dump-line change.
    '-ast', '-PP', '-full64', '-notice', '-line', '-Os', '-quiet', '+v2k',
    '--assert', '--trace', '-output-split',
    # Options Surelog's parser does not know (CommandLineParser.cpp: an
    # unknown `-` option is reported CMD_MINUS_ARG_IGNORED and read past,
    # its next word is NOT consumed): Verilator options of a file list
    # (Earlgrey_Verilator_0_1's .vc: `-CFLAGS -I<dir>` gives Surelog an
    # include directory) and the deliberately bad option of
    # SimpleCmdLineTest's flist2.f.
    '--cc', '--exe', '-CFLAGS', '-LDFLAGS', '-bad',
}
IRRELEVANT_PREFIX = ('+vcs+', '+warn=', '+lint=', '+OVM_TESTNAME=', '-Wno-')


def surelog_ignores(word):
    """True for a word Surelog's parser reads past without effect
    (CommandLineParser.cpp, the loop over all_arguments): a `+` option other
    than +incdir+, +define+ and +libext+ (CMD_PLUS_ARG_IGNORED; +liborder,
    +librescan, +libverbose and +nolibcell are read and ignored too), and a
    word that is not an option but a number, a C or C++ file or a Verilator
    control file (is_number, is_c_file: `.c`, `.cc`, `.cpp`, and `.vlt`)."""
    if word.startswith('+'):
        return not word.startswith(('+incdir+', '+define+', '+libext+'))
    if word.startswith('-'):
        return False
    leaf = word.rsplit('.', 1)[-1] if '.' in os.path.basename(word) else ''
    return word.isdigit() or leaf in ('c', 'cc', 'cpp') or '.vlt' in word
# `-split <line number>` takes its number: read as a flag without one it left
# the number among the sources, and slang-uhdm rejected the test for a file
# named `30` (TestFileSplit, TimeUnit).
IRRELEVANT_ONEARG = {'-d', '-o', '-l', '-cache', '-odir', '--Mdir', '-mt', '-mp', '-split',
                     '--threads', '-writeppfile', '-pythonlistenerfile', '-builtin',
                     '-exe', '-wd', '-cd'}
IRRELEVANT_TWOARG = {'-remap', '-cmd_ign', '-cmd_ren', '-cmd_mrg'}

# UHDM-relevant, translatable.  slang-uhdm implements -bb_mod/-bb_inst with the
# same semantics and argument form as Surelog; only the dash count differs
# (slang's option registry requires `--` for multi-character names).
ONEARG_MAP = {'-y': '-y', '-v': '-v', '-map': '--libmap', '-L': '-L',
              '-top': '--top', '--top-module': '--top', '-f': '-f', '-F': '-F',
              '-bb_mod': '--bb_mod', '-bb_inst': '--bb_inst',
              '-cfg': '--cfg', '-cfgfile': '--cfgfile'}

# UHDM-relevant but not implemented in slang-uhdm: these BLOCK a comparison.
# (-bb_mod/-bb_inst and -cfg/-cfgfile were here until slang-uhdm implemented
# them; they are now in ONEARG_MAP.)
BLOCKING_NOARG = {'-diffcompunit', '-sepcomp', '-link',
                  '-pythonevalscript', '-pythonevalscriptperfile'}
BLOCKING_ONEARG = set()

# `--disable-feature=<a,b>` / `--enable-feature=<a,b>` take a COMMA LIST in one
# argv word, so they translate per FEATURE, not per flag: a feature slang-uhdm
# implements is passed through with Surelog's own spelling, anything else blocks
# the whole comparison.  A MIXED list blocks too -- dropping the unimplemented
# half would silently compare two different models (GOLDEN_EQUIVALENCE 2.3).
# Both of Surelog's features are implemented now, so nothing in this family
# blocks any more; the per-feature check stays because the table is the contract
# and a future Surelog feature must block on arrival, not be waved through.
IMPLEMENTED_FEATURES = {'parametersubstitution', 'letexprsubstitution'}

# Surelog emits no database at all: nothing to compare.
NO_DATABASE = {'-noparse', '-nocomp', '-noelab', '-nouhdm', '-parseonly'}


def split_sources(parts):
    """Split a Surelog argv into (sources, options), honouring flag arity."""
    sources, options = [], []
    i = 0
    while i < len(parts):
        p = parts[i]
        if p.startswith(('-', '+')):
            arity = FLAG_ARITY.get(p, 0)
            # `-sv <file>` forces one file to SystemVerilog; the file is still a
            # source, and slang needs no flag for it.
            if p in ('-sv', '-sverilog'):
                arity = 0
            options.append(p)
            options.extend(parts[i + 1:i + 1 + arity])
            i += 1 + arity
            continue
        if not surelog_ignores(p):
            sources.append(p)
        i += 1
    return sources, options


# Args that tell a tool WHERE the sources are, as opposed to shaping the model
# built from them: include paths, macro defines, library search, command files.
# `default` mode keeps these -- without them many tests cannot compile at all,
# and a comparison of two failed compiles measures nothing.  Model-shaping flags
# (-elabuhdm, -fileunit, -synth, -top, -P, -timescale, -cfg, -bb_*) are what
# `default` mode deliberately excludes.
LOCATION_ONEARG = {'-y', '-v', '-map', '-L', '-f', '-F', '-I', '--libext', '-Y'}
LOCATION_PREFIX = ('-I', '-D', '+incdir+', '+define+', '+libext+', '-U')

# Every LOCATION_ONEARG flag is spelled the same on both sides except `-map`,
# which slang spells `--libmap` (ONEARG_MAP already says so for testflags mode).
# Without this rename `default` mode handed slang a literal `-map`, which it
# rejects outright -- so the two -map tests read SLANG_REJECT with a harness
# error message rather than their real verdict.
LOCATION_RENAME = {'-map': '--libmap'}


# ---------------------------------------------------------------- file lists
#
# A `-f <file>` is read by Surelog its own way (CommandLineParser.cpp
# processArgs_): the file is found relative to the working directory, its
# comments are removed (StringUtils::removeComments: `//` to the end of the
# line, `#` at the start of a word), its variables are expanded
# (StringUtils::evaluateEnvVars: `${NAME}`, `$NAME/`, `$(NAME)`, from the
# environment first, then from the `-D<name>=<value>` of the command line;
# an unknown one expands to nothing), it is cut into words at white space and
# the words are read as if they stood on the command line in its place (a
# `-f` among them is read the same way, relative to the same directory). slang
# reads a command file with its own syntax (it took a `-CFLAGS` as `-C FLAGS`,
# an option it does not know as an error), so the harness gives slang-uhdm the
# words, translated by the same table as the command line. Surelog itself
# still gets the `-f`.

def _remove_comments(text):
    """StringUtils::removeComments, character for character."""
    out, c1, in_comment = [], '\0', False
    for c2 in text:
        if c2 == '/' and c1 == '/' and not in_comment:
            in_comment = True
            out.pop()
        if c1 in (' ', '#', '\0', '\t', '\n') and c2 == '#':
            in_comment = True
        if c2 == '\n':
            in_comment = False
        if not in_comment:
            out.append(c2)
        c1 = c2
    return ''.join(out)


def _expand_vars(text, variables):
    """StringUtils::autoExpandEnvironmentVariables: `${N}`, then `$N/` (the
    value gets a trailing `/`), then `$(N)`."""
    def value(n):
        v = os.environ.get(n)
        return v if v is not None else variables.get(n, '')

    def sub(pattern, fn):
        nonlocal text
        while True:
            m = re.search(pattern, text)
            if not m:
                return
            text = text[:m.start()] + fn(m.group(1)) + text[m.end():]
    sub(r'\$\{([^}]+)\}', value)
    sub(r'\$([a-zA-Z0-9_]+)/', lambda n: value(n) + ('/' if value(n) and not value(n).endswith('/') else ''))
    sub(r'\$\(([^}]+)\)', value)
    return text


def command_line_variables(parts):
    """The `-D<name>=<value>` of a Surelog command line: CommandLineParser
    registers each as a variable of its file lists (registerEnvVar)."""
    out = {}
    for a in parts:
        if a.startswith('-D') and len(a) > 2:
            k, _, v = a[2:].partition('=')
            if k:
                out.setdefault(k, v)
    return out


def expand_command_files(parts, cwd, variables=None, _depth=0):
    """`parts` with every `-f <file>` replaced by the file's words, read as
    Surelog reads them. A file that cannot be read stays `-f <file>` (both
    tools then report it)."""
    if variables is None:
        variables = command_line_variables(parts)
    out, i = [], 0
    while i < len(parts):
        p = parts[i]
        if p == '-f' and i + 1 < len(parts) and _depth < 32:
            try:
                with open(os.path.join(cwd, parts[i + 1]), errors='replace') as f:
                    text = f.read()
            except OSError:
                out += parts[i:i + 2]
                i += 2
                continue
            words = [w for w in re.split(r'[ \n\t\r]+', _expand_vars(_remove_comments(text), variables)) if w]
            out += expand_command_files(words, cwd, variables, _depth + 1)
            i += 2
            continue
        out.append(p)
        i += 1
    return out


def location_args(parts):
    """Extract the point-at-and-parse-the-sources args.

    Returns (shared, surelog_only).  `-sv`/`-sverilog` is Surelog-only: it is a
    parse-mode switch, not a model-shaping one, and Surelog genuinely needs it
    (a `.v` file holding class syntax is 10 syntax errors and no database
    without it) whereas slang parses SystemVerilog unconditionally.
    """
    shared, surelog_only = [], []
    i = 0
    while i < len(parts):
        p = parts[i]
        if p in LOCATION_ONEARG:
            shared += [p, parts[i + 1]] if i + 1 < len(parts) else [p]
            i += 2
            continue
        if p in ('-sv', '-sverilog'):
            if p not in surelog_only:
                surelog_only.append(p)
        elif p.startswith(LOCATION_PREFIX) and p not in ('-D', '-I'):
            shared.append(p)
        i += 1
    return shared, surelog_only


def slang_define(word):
    """A define of Surelog's command line, spelled for slang. Surelog gives a
    define written without a value (`-DX`, `+define+X`) the empty text
    (CommandLineParser: `-D` and splitEqArg_ store ""), slang gives it `1`
    (measured: `-DUNIT_DELAY` made the Sky130 cells' `udp \\`UNIT_DELAY inst`
    read `udp 1 inst`, a syntax error, where Surelog read `udp inst`). So a
    name without `=` gets an empty `=`."""
    if word.startswith('+define+'):
        items = [x for x in word[len('+define+'):].split('+') if x]
        return '+define+' + '+'.join(x if '=' in x else x + '=' for x in items)
    if word.startswith('-D') and len(word) > 2 and '=' not in word:
        return word + '='
    return word


def translate(parts):
    """Surelog argv -> (slang argv, blocking flags, nodb flags, nobuiltin).

    `blocking` non-empty means the comparison must not run: the two tools would
    be solving different problems.
    """
    args, blocking, nodb = [], [], []
    fileunit = False
    nobuiltin = False   # slang-uhdm, like Surelog, emits builtins by default
    i = 0
    while i < len(parts):
        p = parts[i]
        if p in IRRELEVANT_TWOARG:
            i += 3
            continue
        if p in IRRELEVANT_ONEARG:
            i += 2
            continue
        if p in IRRELEVANT_NOARG:
            i += 1
            continue
        if p in NO_DATABASE:
            nodb.append(p)
        elif p in BLOCKING_NOARG:
            blocking.append(p)
        elif p in BLOCKING_ONEARG:
            blocking.append(p)
            i += 2
            continue
        elif p == '-nobuiltin':
            nobuiltin = True
        elif p == '-elabuhdm':
            args.append('--elabuhdm')
        elif p == '-fileunit':
            fileunit = True
        elif p == '-sverilog':
            # Not a no-op on the database: without it Surelog lexes a root
            # file that is not `.sv` in Verilog mode, and slang-uhdm models
            # that lexer (§ svModeAllFiles188 in uhdm_main.cpp). The flag
            # tells slang-uhdm that Surelog read every file as SystemVerilog.
            args.append('--sverilog')
        elif p == '-synth':
            args.append('--synth')
        elif p == '-formal':
            args.append('--formal')
        elif p == '-filterprotected':
            # Not a no-op: it drops `translate_off`..`translate_on` regions
            # and re-counts the lines after them (§ filterProtected120 and
            # § fpLineFiller120 in uhdm_main.cpp).  uhdm2rtlil's flow passes it.
            args.append('--filterprotected')
        elif p in ONEARG_MAP:
            args += [ONEARG_MAP[p], parts[i + 1]]
            i += 2
            continue
        elif p.startswith('-timescale='):
            args += ['--timescale', p.split('=', 1)[1]]
        elif p.startswith('--disable-feature=') or p.startswith('--enable-feature='):
            feats = [f for f in p.split('=', 1)[1].split(',') if f]
            if feats and all(f in IMPLEMENTED_FEATURES for f in feats):
                args.append(p)          # same spelling on both sides
            else:
                blocking.append(p)
        elif p.startswith(('-D', '+define+')):
            args.append(slang_define(p))
        elif p.startswith(('-I', '+incdir+', '+libext+')):
            args.append(p)  # slang parses the plus-delimited Verilog forms itself
        elif p.startswith('-P') and '=' in p:
            args.append('-G' + p[2:])          # top-level parameter override
        elif p.startswith('-pvalue+') and '=' in p:
            args.append('-G' + p[len('-pvalue+'):])
        elif surelog_ignores(p):
            pass                                # Surelog reads past it (surelog_ignores)
        elif p.startswith('+') or p.startswith('-'):
            if p.startswith(IRRELEVANT_PREFIX):
                pass                            # measured DB-neutral
            else:
                blocking.append(p)              # unknown: never guess
        else:
            args.append(p)                      # a source file
        i += 1

    # Surelog compiles all files as ONE unit unless -fileunit; slang's default
    # is per-file, so the flag sits on the opposite side of the same choice.
    if not fileunit:
        args.append('--single-unit')
    return args, blocking, nodb, nobuiltin


# ---------------------------------------------------------------- discovery

def _find_files(dirpath, pattern):
    return sorted(os.path.relpath(m, dirpath)
                  for m in glob.glob(os.path.join(dirpath, pattern)))


def preprocess_sl(sl_path, dirpath):
    """Fold a `.sl` file into argv, mirroring Surelog's scripts/regression.py."""
    with open(sl_path, 'rt') as strm:
        cmdline = strm.read().strip()
    cmdline = cmdline.replace('\r', '').replace('\\', '').replace('\n', ' ').strip()
    cmdline = re.sub(r'[.\\/]+[\\/]UVM', UVM_DIR, cmdline)
    for ext in ('*/*.v', '*/*.sv'):
        if ext in cmdline:
            cmdline = cmdline.replace(ext, ' '.join(_find_files(dirpath, ext)))
    cmdline = re.sub(r'-mt\s+(max|\d+)', '', cmdline)
    cmdline = re.sub(r'-mp\s+(max|\d+)', '', cmdline)

    out = []
    # regression.py hands Surelog `cmdline.split()`: words at ANY white space.
    # Split at spaces only, YosysOldAes's `.sl` (two names after a tab) gave
    # slang-uhdm files named "\trtl/aes_sbox.v".
    for part in cmdline.split():
        if ('*' in part or '?' in part) and part.endswith(('.v', '.sv', '.pkg')):
            out.extend(_find_files(dirpath, part))
        else:
            out.append(part)
    return out


# ---------------------------------------------------------------- batch tests
#
# A test whose `.sl` says `-batch <file>` is a list of compiles: Surelog
# (main.cpp batchCompilation) runs each non-empty line of the file as one
# whole command line, its words cut at spaces, tabs and carriage returns,
# with `-cd <dir>` the directory its relative paths start from. Each line is a
# row of its own, named `<test>/<dir>/<stem>`: the line's `-cd` directory
# (left out when it is `.`, its `..` steps dropped) and its `-l` log name
# without `.log`, else its first source's name; a name two lines would share
# gets `@<line>` (the line of the batch file) from its second line on. Both
# tools run in the test's directory joined with `-cd`, which is not passed on.
# A line that names a VHDL source (slang reads no VHDL) runs neither tool:
# the test keeps one row, status VHDL, that counts them.

VHDL_EXTS = ('.vhd', '.vhdl', '.vho')
BATCH_VHDL = {}     # <test> -> the detail of its VHDL row


def _batch_rows(name, dirpath, parts):
    i = parts.index('-batch')
    rows, vhdl, total = {}, 0, 0
    try:
        with open(os.path.join(dirpath, parts[i + 1]), errors='replace') as f:
            lines = f.read().split('\n')
    except (OSError, IndexError):
        return {name: (dirpath, parts)}
    for lineno, line in enumerate(lines, 1):
        words = [w for w in re.split(r'[ \t\r]+', line) if w]
        if not words:
            continue
        total += 1
        cd, args, j = '.', [], 0
        while j < len(words):
            if words[j] == '-cd' and j + 1 < len(words):
                cd = words[j + 1]
                j += 2
                continue
            args.append(words[j])
            j += 1
        sources, _ = split_sources(args)
        if any(s.lower().endswith(VHDL_EXTS) for s in sources):
            vhdl += 1
            continue
        log = args[args.index('-l') + 1] if '-l' in args[:-1] else ''
        stem = (log[:-4] if log.endswith('.log') else log) or (
            os.path.basename(sources[0]) if sources else 'line%d' % lineno)
        where = '/'.join(p for p in os.path.normpath(cd).split('/') if p not in ('.', '..', ''))
        row = re.sub(r'[\s,]', '_', '/'.join(p for p in (name, where, stem) if p))
        if row in rows:
            row += '@%d' % lineno
        rows[row] = (os.path.normpath(os.path.join(dirpath, cd)), args)
    if vhdl:
        BATCH_VHDL[name] = ('%d of %d commands name VHDL sources (slang reads no VHDL)' % (vhdl, total))
        rows[name] = (dirpath, parts)
    return rows


def discover_surelog(pattern):
    """One test per `*.sl`, exactly as regression.py scans; a batch test is
    one row per command of its batch file (_batch_rows)."""
    tests = {}
    for root in (os.path.join(SURELOG_ROOT, 'tests'),
                 os.path.join(SURELOG_ROOT, 'third_party', 'tests')):
        for dirpath, _dirs, files in os.walk(root):
            for fn in files:
                if not fn.endswith('.sl'):
                    continue
                name = fn[:-3]
                sl = os.path.join(dirpath, fn)
                parts = preprocess_sl(sl, dirpath)
                found = (_batch_rows(name, dirpath, parts) if '-batch' in parts
                         else {name: (dirpath, parts)})
                for n, t in found.items():
                    if pattern and not re.search(pattern, n):
                        continue
                    tests[n] = t
    return dict(sorted(tests.items(), key=lambda kv: kv[0].lower()))


def parse_project_f(path):
    """uhdm2rtlil filelist: `# key: value` directives plus source lines."""
    srcs, directives = [], {}
    with open(path, 'rt') as strm:
        for raw in strm:
            line = raw.rstrip('\r\n').strip()
            if not line:
                continue
            m = re.match(r'^#\s*([a-z]+)\s*:\s*(.*)$', line)
            if m:
                directives[m.group(1)] = m.group(2).strip()
                continue
            if line.startswith('#'):
                continue
            srcs.append(line)
    return srcs, directives


# uhdm2rtlil keeps four corpora one directory deeper, each test named
# `<family>/<test>` by its own runner (run_all_tests.sh globs `sv_tests/*/`,
# core_sweep.py's NESTED_FAMILIES sweeps the other three): the converted
# chipsalliance/sv-tests and the issue corpora of yosys, sv-elab and slang.
UHDM2RTLIL_NESTED = ('sv_tests', 'yosys_issues', 'sv_elab_issues', 'slang_issues')


def _uhdm2rtlil_names():
    """The test directories of the corpus: every first-level directory, then
    every directory of a nested family as `<family>/<test>`."""
    names = sorted(os.listdir(UHDM2RTLIL_TESTS))
    for fam in UHDM2RTLIL_NESTED:
        d = os.path.join(UHDM2RTLIL_TESTS, fam)
        if os.path.isdir(d):
            names += [fam + '/' + n for n in sorted(os.listdir(d))]
    return names


def discover_uhdm2rtlil(pattern):
    """One test per dir; `project.f` overrides the dut.sv/dut.v default."""
    tests = {}
    for name in _uhdm2rtlil_names():
        dirpath = os.path.join(UHDM2RTLIL_TESTS, name)
        if not os.path.isdir(dirpath):
            continue
        if pattern and not re.search(pattern, name):
            continue
        srcs, directives = [], {}
        pf = os.path.join(dirpath, 'project.f')
        if os.path.isfile(pf):
            srcs, directives = parse_project_f(pf)
        if not srcs:
            for cand in ('dut.sv', 'dut.v'):
                if os.path.isfile(os.path.join(dirpath, cand)):
                    srcs = [cand]
                    break
        if not srcs:
            continue
        # The reference runner (test/test_uhdm_workflow.sh + project_files.sh)
        # passes `-parse -nobuiltin -nocache`, the project's own surelog
        # directive, and `-sv` whenever ANY source is .sv.
        opts = ['-parse', '-nobuiltin', '-nocache']
        opts += shlex.split(directives.get('surelog', ''))
        lang = directives.get('lang')
        if lang:
            opts += shlex.split(lang)
        elif any(s.endswith('.sv') for s in srcs):
            opts.append('-sv')
        if 'top' in directives and '-top' not in opts:
            opts += ['-top', directives['top']]
        tests[name] = (dirpath, opts + srcs)
    return tests


# ---------------------------------------------------------------- execution

def find_uhdm(workdir):
    hits = []
    for sub in ('slpp_all', 'slpp_unit'):
        hits += sorted(glob.glob(os.path.join(workdir, sub, '*.uhdm')))
    return hits


def strict_verdict(golden, ours, timeout):
    """The `strict` column: uhdm-strictcmp on a CMP_EQUAL pair. 'equal' when
    every walked object matches on name, definition name, full name, file
    basename, span, decompile, size, value and constant type in the same
    order; else 'differ:<first differing field>(<objects differing>)'."""
    # 'equal' needs the comparator's own STRICT_EQUAL line: another binary at
    # STRICT_CMP (uhdm-cmp prints its usage and exits 0 on these arguments)
    # must not read every pair equal.
    try:
        r = subprocess.run([STRICT_CMP, '--max', '0', golden, ours], capture_output=True,
                           text=True, timeout=timeout)
    except subprocess.TimeoutExpired:
        return 'timeout'
    if r.returncode == 0 and r.stdout.startswith('STRICT_EQUAL '):
        return 'equal'
    field, n = '', ''
    for line in r.stdout.splitlines():
        if line.startswith('STRICT_NOTEQUAL '):
            field = line.split(' ', 1)[1].strip()
        if 'objects_differing=' in line:
            n = line.split('objects_differing=')[1].split()[0]
    if r.returncode == 1:
        return 'differ:stage1'
    return f'differ:{field}({n})' if n else f'differ:{field or "?"}'


# The limit of slang-uhdm's own run and of the comparison of its database.
# `--timeout` (180 s) is Surelog's limit: a Surelog that runs on is a row
# without a golden, and such a row is run again every sweep. The exporter
# ends by itself, and on the largest design of the suite (a golden of
# 558 MB, 9.2 million objects) it needs ten minutes: a row that is slow is
# compared, not counted as a timeout. `SLANG_UHDM_TIMEOUT=<seconds>` sets
# it; it is part of how a verdict is measured, like `--timeout`.
OURS_TIMEOUT = int(os.environ.get('SLANG_UHDM_TIMEOUT', '1800'))


def reject_reason(output):
    """The reason of a run of slang-uhdm that wrote no database, in every
    stage: the smallest line of its output that says `error`, else its last
    line. The smallest, not the first: slang reads the files of a library
    map's wildcard in directory order, which differs between machines, and so
    does the error it prints first (measured: LibraryIntercon named cmp.sv on
    one machine and top.sv on another)."""
    tail = (output or '').strip().splitlines()
    return min((l for l in tail if 'error' in l.lower()), default=tail[-1] if tail else '')


# slang-uhdm's exit status when the export threw after slang compiled the
# design without an error (uhdm_main.cpp, § toolFailureExit848): a failure of
# the tool, not a rejection by slang. Every stage reads it SLANG_CRASH (in
# sv-tests and downstream the stage's own crash status), detail
# `exception: <message>`, as it reads a run a signal ended.
TOOL_FAILURE_RC = 5


def tool_failure(rc, output):
    """`exception: <message>` when the run ended by the tool's own failure
    (exit TOOL_FAILURE_RC with its `slang-uhdm: exception:` line), else None."""
    if rc != TOOL_FAILURE_RC:
        return None
    for l in (output or '').splitlines():
        if l.startswith('slang-uhdm: exception: '):
            return 'exception: ' + l[len('slang-uhdm: exception: '):].strip()
    return None


def define_env(su_args):
    """(environment of the slang-uhdm run, the variables added to it).

    Surelog registers every `-D<name>=<value>` as a variable of its file
    lists too (CommandLineParser: registerEnvVar), so `${name}` in a `-f`
    file reads the define. slang expands a file list's variables from the
    environment only: the define goes there, or a list written with
    `${PRJ_DIR}/...` names files under `/` and slang-uhdm rejects a test
    Surelog compiles (the Surelog suite's Ibex)."""
    added = {}
    for a in su_args:
        if a.startswith('-D') and len(a) > 2:
            k, _, v = a[2:].partition('=')
            if re.fullmatch(r'[A-Za-z_][A-Za-z0-9_]*', k):
                added[k] = v
    return dict(os.environ, **added), added


def compare(name, mode, dirpath, sl_args, su_args, workroot, timeout):
    # The corpora share test names (CaseInside, VarSelect, ...), so the workdir
    # must be disambiguated by the test's source dir or a stale slang.uhdm from
    # the other corpus silently un-rejects a SLANG_REJECT row.
    # The hash is of the portable path (relative to the corpus root), so a
    # row's work directory has the same name in every checkout.
    work = os.path.join(workroot, mode,
                        name + '-' + hashlib.sha1(portable(dirpath).encode()).hexdigest()[:8])
    os.makedirs(work, exist_ok=True)

    # Golden side: cache first (immutable per Surelog binary + dir + argv).
    cdir = golden_cache_dir(dirpath, sl_args) if CACHE_ENABLED else None
    hit = cache_load(cdir) if cdir else None
    golden_uhdm = None
    golden_dumphash = None
    if hit:
        status_line, golden_uhdm, golden_dumphash = hit
        with open(os.path.join(work, 'cmds.txt'), 'wt') as f:
            f.write('surelog: (golden cache hit %s)\n' % cdir)
        if not golden_uhdm:
            st, _, det = status_line.partition('|')
            return (name, mode, st, det, '', '')
    else:
        # A database an earlier run left here would be taken for this run's
        # golden when Surelog writes none (find_uhdm globs the directory).
        for sub in ('slpp_all', 'slpp_unit'):
            shutil.rmtree(os.path.join(work, sub), ignore_errors=True)
        sl_argv = [SURELOG] + sl_args + ['-mt', '0', '-mp', '0', '-o', work]
        with open(os.path.join(work, 'cmds.txt'), 'wt') as f:
            f.write('surelog: ' + shlex.join(sl_argv) + '\n')
        try:
            sl = subprocess.run(sl_argv, cwd=dirpath, capture_output=True,
                                text=True, timeout=timeout)
        except subprocess.TimeoutExpired:
            if cdir:
                cache_store(cdir, None, 'TIMEOUT|surelog timeout')   # only with GOLDEN_CACHE_FAILURES=1
            return (name, mode, 'TIMEOUT', 'surelog timeout', '', '')

        uhdms = find_uhdm(work)
        if not uhdms:
            tail = (sl.stdout or sl.stderr or '').strip().splitlines()
            st = 'SURELOG_FAIL' if sl.returncode else 'NO_UHDM'
            det = _short(tail[-1]) if tail else f'rc={sl.returncode}'
            if cdir:
                cache_store(cdir, None, st + '|' + det, own=own_outcome(sl.returncode))
            return (name, mode, st, det, '', '')
        if len(uhdms) > 1:
            det = f'{len(uhdms)} databases (fileunit)'
            if cdir:
                cache_store(cdir, None, 'NO_UHDM|' + det, own=own_outcome(sl.returncode))
            return (name, mode, 'NO_UHDM', det, '', '')
        golden_uhdm = uhdms[0]
        if cdir:
            cache_store(cdir, golden_uhdm, 'OK|')
            h2 = cache_load(cdir)
            if h2:
                golden_dumphash = h2[2]

    slang_out = os.path.join(work, 'slang.uhdm')
    # SLANG_REJECT classification keys on this file's ABSENCE — a leftover from
    # a prior run in a reused workdir would fake a live comparison.
    try:
        os.unlink(slang_out)
    except FileNotFoundError:
        pass
    su_argv = [SLANG_UHDM] + su_args + ['-o', slang_out]
    su_env = define_env(su_args)
    with open(os.path.join(work, 'cmds.txt'), 'at') as f:
        f.write('slang:   ' + ''.join(f'{k}={shlex.quote(v)} ' for k, v in sorted(su_env[1].items())) +
                shlex.join(su_argv) + '\n')
    try:
        su = subprocess.run(su_argv, cwd=dirpath, capture_output=True, text=True,
                            timeout=max(timeout, OURS_TIMEOUT), env=su_env[0])
    except subprocess.TimeoutExpired:
        return (name, mode, 'TIMEOUT', 'slang timeout', '', '')
    # A run that a signal ended is not a rejection: slang rejects a source by
    # exiting. A segmentation fault is a crash of the exporter, and a kill
    # (the kernel's out-of-memory killer) is a run that measured nothing. Both
    # read SLANG_CRASH, which compare_results.py takes as a regression (unless
    # the baseline records the crash as an open row); before
    # this, a killed run with no database read `SLANG_REJECT rc=-9`.
    # The exit status goes into the row's log (an exit 4, unsupported
    # constructs with a database written, is found there).
    with open(os.path.join(work, 'cmds.txt'), 'at') as f:
        f.write(f'slang-rc: {su.returncode}\n')
    if su.returncode < 0:
        return (name, mode, 'SLANG_CRASH', f'signal {-su.returncode}', '', '')
    tf = tool_failure(su.returncode, su.stderr)
    if tf and not os.path.exists(slang_out):
        return (name, mode, 'SLANG_CRASH', _short(tf), '', '')
    if not os.path.exists(slang_out):
        return (name, mode, 'SLANG_REJECT',
                _short(reject_reason(su.stderr or su.stdout)) or f'rc={su.returncode}', '', '')

    try:
        cp = subprocess.run([UHDM_CMP, golden_uhdm, slang_out],
                            capture_output=True, text=True,
                            timeout=max(timeout, OURS_TIMEOUT))
    except subprocess.TimeoutExpired:
        return (name, mode, 'TIMEOUT', 'uhdm-cmp timeout', '', '')
    if cp.returncode != 0:
        # The dump column (byte identity, phase-3 metric) is only gate-relevant
        # on CMP_EQUAL rows (match->differ demotion). Dumping the slang side of
        # every not-equal test -- including the multi-million-line designs --
        # bought nothing; skipped, recorded as ''.
        tail = (cp.stdout or cp.stderr or '').strip().splitlines()
        return (name, mode, 'CMP_NOTEQUAL', _short(tail[0]) if tail else '', '', '')
    strict = strict_verdict(golden_uhdm, slang_out, max(timeout, OURS_TIMEOUT))
    if strict == 'differ:stage1':
        # The strict comparator's stage 1 is uhdm-cmp's own Compare: a pair it
        # rejects is not judge-equal, whatever the binary at UHDM_CMP said.
        return (name, mode, 'CMP_NOTEQUAL', 'uhdm-strictcmp stage 1: not equal', '', '')
    if strict != 'equal':
        # The strict flip: judge-equal but not strict-equal.
        return (name, mode, 'STRICT_NOTEQUAL', strict, '', strict)
    return (name, mode, 'CMP_EQUAL', '', '', strict)


def row_commands(dirpath, parts, mode):
    """What the two tools get for one row: ('run', Surelog argv, slang-uhdm
    argv), or ('status', status, detail, blocked_by) where no comparison runs.
    The one place the harness builds a row's commands (scripts/audit_rejects.py
    reads it too).  slang-uhdm's argv ends with SLANG_ACCEPT."""
    c = _row_commands(dirpath, parts, mode)
    if c and c[0] == 'run':
        return (c[0], c[1], c[2] + SLANG_ACCEPT)
    return c


def _row_commands(dirpath, parts, mode):
    # The file lists (`-f`) read as Surelog reads them, for slang-uhdm only:
    # Surelog keeps its `-f`.
    xparts = expand_command_files(parts, dirpath)
    if mode == 'default':
        # Both tools get the sources plus only the args saying where to find
        # them; no model-shaping flag on either side.  `-parse` is not a test
        # option, it is what makes Surelog emit a database at all.  Surelog's
        # default is one compilation unit, so slang needs --single-unit to match
        # that default, and Surelog's default also parses its builtin classes.
        sources, _options = split_sources(parts)
        loc, sl_only = location_args(parts)
        # Surelog's parse-mode switch `-sverilog` reaches slang-uhdm as
        # `--sverilog`: the golden is built with it, so slang-uhdm must not
        # model the Verilog-mode lexer for that test.
        su_mode = ['--sverilog'] if '-sverilog' in sl_only else []
        # A file list reaches Surelog whole in this mode too: slang-uhdm gets
        # its words, translated like a command line.
        su_loc, nobuiltin, i = [], False, 0
        while i < len(loc):
            if loc[i] == '-f' and i + 1 < len(loc):
                words = expand_command_files(loc[i:i + 2], dirpath, command_line_variables(parts))
                if words[:1] == ['-f']:
                    su_loc += words
                else:
                    a, blocking, _nodb, nb = translate(words)
                    if blocking:
                        return ('status', 'UNTRANSLATABLE',
                                'UHDM-relevant flag not implemented in slang-uhdm', ' '.join(blocking))
                    su_loc += [w for w in a if w != '--single-unit']
                    nobuiltin = nobuiltin or nb
                i += 2
                continue
            su_loc.append(slang_define(LOCATION_RENAME.get(loc[i], loc[i])))
            i += 1
        su = su_mode + su_loc + list(sources) + ['--single-unit'] + (['--nobuiltin'] if nobuiltin else [])
        return ('run', ['-parse'] + precompiled_guard(sources) + loc + sl_only + sources, su)

    if mode == 'folded':
        su_args, blocking, nodb, nobuiltin = translate(xparts)
        if blocking or nodb or '-elabuhdm' not in parts:
            return None
        if nobuiltin:
            su_args.append('--nobuiltin')
        return ('run', precompiled_guard(parts) + [p for p in parts if p != '-elabuhdm'],
                [a for a in su_args if a != '--elabuhdm'])

    su_args, blocking, nodb, nobuiltin = translate(xparts)
    if nodb:
        return ('status', 'NO_DATABASE', 'test suppresses UHDM output', ' '.join(nodb))
    if blocking:
        return ('status', 'UNTRANSLATABLE', 'UHDM-relevant flag not implemented in slang-uhdm',
                ' '.join(blocking))
    if nobuiltin:
        su_args.append('--nobuiltin')
    return ('run', precompiled_guard(parts) + parts, su_args)


def run_one(name, dirpath, parts, modes, workroot, timeout):
    if name in DEFERRED_TESTS:
        return [(name, m, 'DEFERRED',
                 'late-phase: golden uncacheable on this machine', '', '')
                for m in modes if m != 'folded']
    if name in BATCH_VHDL:
        return [(name, m, 'VHDL', BATCH_VHDL[name], '', '') for m in modes if m != 'folded']
    results = []
    for mode in ('default', 'folded', 'testflags'):
        if mode not in modes:
            continue
        cmds = row_commands(dirpath, parts, mode)
        if cmds is None:
            continue
        if cmds[0] == 'status':
            results.append((name, mode, cmds[1], cmds[2], cmds[3], ''))
        else:
            results.append(compare(name, mode, dirpath, cmds[1], cmds[2], workroot, timeout))
    return results


def main():
    ap = argparse.ArgumentParser()
    ap.add_argument('--corpus', choices=['surelog', 'uhdm2rtlil'], required=True)
    ap.add_argument('--mode', default='both',
                    choices=['default', 'testflags', 'folded', 'both', 'all'],
                    help="'both'=default+testflags; 'all' adds the folded overlay")
    ap.add_argument('--out', required=True)
    ap.add_argument('--workdir', default='/tmp/verify_golden')
    ap.add_argument('--jobs', type=int, default=default_jobs())
    ap.add_argument('--timeout', type=int, default=180)
    ap.add_argument('--filter', default=None)
    args = ap.parse_args()

    for env, tool in (('SURELOG', SURELOG), ('SLANG_UHDM', SLANG_UHDM),
                      ('UHDM_CMP', UHDM_CMP), ('UHDM_DUMP', UHDM_DUMP),
                      ('STRICT_CMP', STRICT_CMP)):
        if not os.path.exists(tool):
            sys.exit(f'missing tool: {tool} (set ${env}, or build the '
                     f'third_party/Surelog submodule / this tree; see tests/README.md)')
    for what, root in (('Surelog suite', os.path.join(SURELOG_ROOT, 'tests')),
                       ('uhdm2rtlil corpus', UHDM2RTLIL_TESTS)):
        if not os.path.isdir(root):
            sys.exit(f'missing {what}: {root} (git submodule update --init)')

    mode_sets = {'both': ['default', 'testflags'],
                 'all': ['default', 'testflags', 'folded']}
    modes = mode_sets.get(args.mode, [args.mode])
    tests = (discover_surelog(args.filter) if args.corpus == 'surelog'
             else discover_uhdm2rtlil(args.filter))
    print(f'{len(tests)} tests in {args.corpus}; modes={",".join(modes)}; '
          f'strict comparator {STRICT_CMP}', flush=True)
    os.makedirs(args.workdir, exist_ok=True)
    global WORK_ROOT
    WORK_ROOT = args.workdir

    rows = []
    with concurrent.futures.ThreadPoolExecutor(max_workers=args.jobs) as pool:
        futures = {pool.submit(run_one, n, d, p, modes, args.workdir,
                               args.timeout): n
                   for n, (d, p) in tests.items()}
        for done, fut in enumerate(concurrent.futures.as_completed(futures), 1):
            try:
                rows.extend(fut.result())
            except Exception as exc:
                rows.append((futures[fut], 'harness', 'SURELOG_FAIL',
                             f'{exc}'[:140], '', ''))
            if done % 25 == 0:
                print(f'  {done}/{len(tests)}', flush=True)

    rows.sort(key=lambda r: (r[0].lower(), r[1]))
    with open(args.out, 'wt') as f:
        f.write('name,mode,status,detail,blocked_by,strict\n')
        for name, mode, status, detail, blocked, strict in rows:
            detail = portable(detail, **{'<work>': args.workdir}).replace(',', ';').replace('\n', ' ')
            f.write(f'{name},{mode},{status},{detail},{blocked},{strict}\n')

    for mode in modes:
        counts = {}
        for _n, m, status, _d, _b, _dm in rows:
            if m == mode:
                counts[status] = counts.get(status, 0) + 1
        total = sum(counts.values())
        print(f'\n[{mode}] {total} tests')
        for k, v in sorted(counts.items(), key=lambda kv: -kv[1]):
            print(f'  {k}: {v}')


if __name__ == '__main__':
    main()
