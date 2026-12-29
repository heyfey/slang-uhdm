# AGENTS.md

Guidance for coding agents (Claude Code, Codex, Cursor) working in slang-uhdm.
Read README.md first: it states the claim this repository makes and the
numbers behind it. This file states how work here is done. The skills under
`.agents/skills/` give the step-by-step procedures.

## What this repository is

slang-uhdm exports a SystemVerilog design, compiled by slang, to a UHDM
database that is identical to the one the pinned Surelog writes for the same
sources. **Surelog's database is the specification.** Where Surelog's output
has a quirk, the exporter reproduces the quirk, because every consumer was
written against Surelog's output. slang, Surelog, UHDM and uhdm2rtlil are
pinned submodules and are never patched here.

## Equal means measured equal

A test is EQUAL only when the gate says so: `tests/sweep.sh` builds Surelog's
golden database for the test (cached), runs slang-uhdm on the same sources,
and both `uhdm-cmp` (UHDM's structural comparison) and `tools/uhdm-strictcmp`
(every field uhdm-cmp ignores: names, files, spans, decompile, size, value,
child order, the object every reference is bound to) read the pair equal. The committed baselines under `results/`
record every row's status **for the pin set of this branch**. A row that
leaves EQUAL fails the gate. A row that reaches EQUAL is promoted into the
baseline by the commit that earned it. See `.agents/skills/claim-equal/SKILL.md`.

A release branch has no open row. A `dev/<matrix>` branch is a matrix in
convergence: its baselines record the rows that are not equal yet as not
equal (the open rows), the gate holds every other row and every landing may
only move rows toward equal. Nothing outside the repository is needed to
judge a change: a fresh clone, the builds below and `tests/sweep.sh` are the
gate on any machine.

## Layout

| Path | Content |
|---|---|
| `src/*.cpp`, `include/UhdmExporter.h` | the exporter (ExprEmit, ModuleEmit, ParamEmit, StmtEmit, TaskFuncEmit, TypeEmit, UhdmExporter) |
| `src/law/LawSwitch.h`, `src/law/LawState.h` | the switch reader, trace writer and per-pass state of every law (instrumentation only) |
| `uhdm_main.cpp` | the command line |
| `tools/uhdm-strictcmp/` | the strict comparator |
| `tests/sweep.sh`, `scripts/*.py` | the five-stage gate and its harnesses |
| `scripts/setup_svtests.sh` | prepares the sv-tests checkout of the fifth stage (pinned commit, generated tests) |
| `scripts/census.py` | the first-divergence census of a sweep |
| `scripts/audit_rejects.py`, `tests/rejects_audit.csv` | the audit of every row in which slang-uhdm wrote no database: the inputs both tools were given, and its table |
| `scripts/content_scan.sh` | our databases of one sweep against our databases of a control sweep: the rows whose content a change moved, open rows included |
| `scripts/evidence_census.py`, `results/known_deaths.txt` | the census of deaths in stage one: slang-uhdm on every source under `tools/probe` in both views and on every case under `tests/probe` in the elaborated view, and the cells on which it is known to die, each with who owes the fix (the list only shrinks) |
| `results/golden_*.csv`, `results/downstream_uhdm2rtlil.csv` | the committed baselines |
| `tests/probe/<pass>/.../dut.sv` + `LAW` | the probe cases (one law each), stage one of the gate |
| `tools/probe/<pass>repro/` | per-pass evidence: README, grid scripts, measurements, residue cases |
| `tests/LAWS.md` | generated law index: law to pass, commits, switches, source sites, cases |
| `third_party/` | slang, Surelog (with UHDM), uhdm2rtlil |

## Build and gate

Prerequisites (Debian or Ubuntu names; found on a machine that had none of
them): GCC 11 or newer, **CMake 3.28 to 3.31** (the capnproto UHDM carries
rejects CMake 4; a distribution that ships 4.x needs 3.31 from cmake.org or
`pip install 'cmake==3.31.6'` first on `PATH`), and

    sudo apt install pkg-config swig uuid-dev zlib1g-dev libssl-dev libgoogle-perftools-dev libunwind-dev \
        tcl-dev libffi-dev libreadline-dev bison flex libfl-dev gawk help2man default-jre-headless \
        python3-dev python3-pip python3-venv python3-orderedmultidict

`zlib1g-dev` is not optional: Surelog reads a compressed source only when it
was built with zlib, so without it one test's golden does not exist. The
Python packages of sv-tests (`third_party/sv-tests/conf/requirements.txt`,
after the first run of `scripts/setup_svtests.sh` cloned it) go into a
virtual environment whose `bin` is first on `PATH` when the script runs.

    git submodule update --init --recursive
    cmake -B build -DCMAKE_BUILD_TYPE=Release && cmake --build build -j <N>
    make -C third_party/Surelog release CPU_CORES=<N>    # producer, uhdm-cmp, uhdm-dump (once per Surelog pin)
    (cd third_party/uhdm2rtlil && make CPU_CORES=<N>)    # its Yosys and plugin, for the downstream stage (once per pin)
    scripts/setup_svtests.sh                     # the sv-tests checkout of the fifth stage (once per pin)
    tests/sweep.sh --workdir <dir>               # the full gate; exit 0 required
    tests/sweep.sh --corpus probe                # one stage: probe | surelog | uhdm2rtlil | downstream | svtests
    tests/sweep.sh --corpus "probe surelog uhdm2rtlil svtests"   # a list of stages (here: all but downstream)

Never rebuild `build/slang-uhdm` while a sweep runs (sweeps invoke it). Before
a long sweep, freeze a copy of the binary (`cp` + `chmod 555`, for example
`build/slang-uhdm.frozen`) and point `SLANG_UHDM` at it; `verify_golden.py`
silently defaults to the main-tree binary. The two `make` builds take all
cores unless `CPU_CORES` limits them: choose `<N>` by memory, like `-j`.
uhdm2rtlil's build applies its own patch to the slang it carries, so
`git status` shows ` m third_party/uhdm2rtlil` afterwards: that is its
build, not a change of ours.

### Golden cache

Surelog's database for a test never changes while Surelog and the sources are
pinned, so the harness builds each golden once and keeps it under
`~/.cache/slang-uhdm-goldens` (`GOLDEN_CACHE=<dir>` relocates it, `=0`
disables it). Nothing is cached by hand: the key is Surelog's version line
plus the test's path and arguments relative to the corpus roots (plus the text
of a probe case), so an edited case, a moved case or a Surelog pin bump
rebuilds its golden on the next run, and a cache copied to another machine
serves it. The first full sweep on a machine builds every golden (the long
part); a cached sweep is several times shorter. A run in which Surelog
gave no golden by its own answer (it rejected the sources, wrote a database
with errors, or died of a segmentation fault) is cached as that outcome, so
Surelog is not run again on a test that is not expected to give a golden
(slang-uhdm runs on every row of every sweep, except an sv-tests row on
which Surelog died of a signal: nothing can be compared there). A timeout or a death by
another signal can be the machine's and is run again every sweep, unless a
deliberate run with `GOLDEN_CACHE_FAILURES=1` stores it.
Never prune the cache; a sweep's work directory is scratch.

### Machine and operator settings

The repository names no machine. What depends on the machine is derived from
it or given by the operator:

- **Parallelism.** Every harness's `--jobs` defaults to one job per core,
  limited by memory (`SWEEP_GB_PER_JOB`, default 5 GB a job; see
  `scripts/verify_golden.py`). Choose the build's `-j` the same way: the large
  emitter sources need several GB per compiler.
- **Memory is the limit that kills work.** A build, a sweep and a harness run
  are heavy. Run one sweep at a time; never build while a sweep runs; when
  several agents share a machine, serialize their heavy commands with `flock`
  on one lock file per slot the machine can carry. Sweeps go through
  `scripts/sweep_lock.sh` (`SWEEP_LOCK_DIR` names the shared lock
  directory): it holds the one sweep lock and lets the master's landing
  gate go before an agent's own gate.
- **The sweep lock is what a campaign waits on.** A cached full gate is
  close to an hour beside the work of other agents (the Surelog stage 25
  minutes, the downstream stage 15, the sv-tests stage 11); with several
  passes in flight the lock is held without a pause. So a pass takes one full gate, not three: the
  implementer runs the probe stage and the stages its targets stand in,
  the verifier runs every stage but the downstream one, and the master
  runs the full gate at landing (converge-group §4).
- **Reproducibility constants are not machine settings.** `EQUIV_MEM_GB`
  (default 6, the address-space cap of the downstream equivalence check),
  the harness timeouts and the list of slang options every harness passes
  (`SLANG_ACCEPT`) are part of how a verdict is measured: change one and
  the baselines must be measured again.
- **Operator choices** (how many agents, which model and effort for spawned
  agents, where scratch lives) come from the user's prompt, or from an
  untracked `AGENTS.local.md` at the repository root when it exists: read it
  after this file. Pass model and effort explicitly in every agent brief.
- **Results live in files.** A background job can be killed (memory, a
  reboot). A number counts only when it is in a csv or a log of a run that
  finished; after an interruption, rerun the stage that has no complete file.

## How exporter code is written: laws

Every behaviour the exporter reproduces is a **law**: a `// § <name><pass>`
comment at the site that states what was measured in Surelog's source and on a
golden grid, a guard `lawOn(<pass>, "R11U<pass>_<LAW>_OFF")` from
`src/law/LawSwitch.h` so a reviewer can switch the law off and get the earlier
bytes back, optional `lawTrace(<pass>, "§ name", detail)` tracing, state in
`src/law/LawState.h`, and the cases that prove it under `tests/probe/<pass>/`
with a `LAW` file. A law states a general rule of Surelog's output, not the
shape of the test that showed it: every clause of its predicate is a
boundary golden shows on a minimal pair of cases or a named abstention where
golden does the same; a clause that is neither keeps the law from landing
(fix-one-test §5, verify-pass §2). Surelog's source is how a boundary is
found; golden is what proves it. The clauses and their cases stand in the
pass directory's `CLAUSES` file (fix-one-test §5).
`python3 scripts/law_index.py` regenerates `tests/LAWS.md`; the sweep fails
when it is stale or when a law's clause table is missing or names a case
that does not exist. Work is organised in numbered **passes**
(`r11u<N>repro` implementer, `v11u<N>repro` verifier); the next pass number
is one above the highest under `tools/probe/` and `tests/probe/`
(`ls tools/probe tests/probe | grep -oE 'r11u[0-9]+' | sort -t u -k 2 -n | tail -n 1`).
See `.agents/skills/fix-one-test/SKILL.md`.

## Hard rules

- **Do not patch the submodules** (slang, Surelog, UHDM, uhdm2rtlil) or the
  sv-tests checkout. The harnesses give slang the options under which it
  accepts what Surelog accepts (`SLANG_ACCEPT` in scripts/verify_golden.py,
  GOLDEN_EQUIVALENCE.md 2.12); the sources slang still rejects are out of
  scope, not bugs to fix here.
- **`results/*.csv` change only by promotion**: the exact rows a gated sweep
  read as conversions, in the commit that lands the fix. Never edit a row to
  make a gate pass. The one other change is the record of a pin move: the
  commit that moves a pin copies the csvs of the full sweep it measured over
  `results/` and names the rows the pin moved (bump-matrix skill). A change
  of what equal means is the user's decision; its commit measures the
  baselines again the same way and names the rows it opened
  (`results/opened_by_reference_target.txt` is the one so far). A
  correction of what the gate covers (a corpus the harness did not
  discover, a harness fault that kept a test from being compared) is
  recorded the same way (`results/opened_by_gate_coverage.txt`).
- **The tests listed as blocked** (results/README.md, "Tests that are not
  equal") have their cause in slang or in Surelog: no pass takes one as a
  target, and nothing in the exporter is fitted to one test. A test enters
  that table only on the user's word, with its cause shown on a minimal
  source; any other both-compile test that is not equal is an open row.
- **Never commit** a `.uhdm` golden (tied to the UHDM commit; the cache builds
  it), a patch file whose content landed in `src/`, or a file that names a
  path of one machine (a home directory, a session scratch directory): a
  script takes its locations from its arguments or the environment. (The
  records of old passes under `tools/probe/` and the old scoreboards under
  `results/` keep the paths they were measured with; they are history, not
  inputs of the gate.)
- **Push, merge to `main` and tag only on the user's instruction.** Commits
  are local until then. Keep a `dev/` branch pushed once the user has asked
  for it to be on the remote: work that exists on one disk only is lost with
  that disk.
- **No per-pass headers**, no `getenv` outside `src/law/LawSwitch.h`.
- **A refactor of instrumentation** (switches, traces, headers) lands only
  with every database byte-identical (full sweep + md5 comparison against a
  control sweep). Exporter logic is refactored only when the gate stays clean.
- **One landing = one commit**: law, cases, pass README, `tests/LAWS.md`,
  promoted rows together, and the message names the laws as `§ name` (the
  law index reads them from `git log`). A message holds what lasts: the
  law, the measured result, the residues, the pointer to the evidence. No
  scratch paths, no hashes of scratch binaries, no date of an instruction.
- **Work in the checkout you were given.** A git worktree is for concurrent
  agents only: when another agent builds or sweeps in the same checkout at the
  same time, each takes its own worktree at the same base (a worktree needs
  its own build). An agent writes only under its pass directory, the files
  its law touches and its scratch. Never `git stash`. Never touch another
  agent's processes or files.
- **A landing in the main tree takes a verify-pass first** when the resource
  defaults allow a second agent; a lone agent records in its pass README that
  no independent verifier ran.

## Skills

| Skill | Use it when |
|---|---|
| `.agents/skills/claim-equal/` | you are about to say a test, a case or a row is EQUAL |
| `.agents/skills/fix-one-test/` | one test or case is not equal and you want to make it equal |
| `.agents/skills/verify-pass/` | you are the adversarial verifier of another agent's fix |
| `.agents/skills/land-change/` | you integrate a verified fix into the main tree: gate, promote, index, commit |
| `.agents/skills/converge-group/` | many tests are not equal and you want to drive the group to zero |
| `.agents/skills/bump-matrix/` | a pin moves (slang, Surelog/UHDM, uhdm2rtlil) or a release is cut |

Claude Code reads them through `.claude/skills`, Cursor through
`.cursor/skills` (both symlinks to `.agents/skills`).

## Documents

| Document | Content |
|---|---|
| README.md | the claim, the pass rates, the release matrix |
| GOLDEN_EQUIVALENCE.md | the definition of the target, the two modes, the flag policy, the decisions |
| tests/README.md | the gate: stages, statuses, baselines, golden cache, downstream and sv-tests stages |
| results/README.md | the pinned versions, the row counts of their baselines, the tests that are not equal |
| tests/probe/README.md, tools/probe/README.md | the probe set and the evidence tree |
| tests/LAWS.md | the law index |
