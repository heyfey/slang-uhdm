# Tests

Everything here runs from a fresh clone. The two reference corpora and the
reference producer are git submodules, tool and corpus locations resolve
relative to this repository, and the producer's golden databases are cached
after the first run.

## What the repository holds

| path | what |
|---|---|
| `third_party/Surelog` | the pinned Surelog: the producer binary once built, its `tests/` and `third_party/tests/` suites (one `<Name>.sl` command line per test) and `third_party/UVM` |
| `third_party/uhdm2rtlil` | the pinned uhdm2rtlil checkout; `test/<name>/dut.sv` (or `dut.v`, or a `project.f`) per test, and the same one level deeper in its four nested corpora `test/sv_tests`, `test/yosys_issues`, `test/sv_elab_issues` and `test/slang_issues` (rows named `<corpus>/<test>`) |
| `results/golden_surelog.csv`, `results/golden_uhdm2rtlil.csv` | the committed scoreboards: one row per test and mode (`name,mode,status,detail,blocked_by,strict`) |
| `results/golden_probe.csv` | the committed probe baseline: one row per probe case (`case,status,detail,strict`) |
| `results/golden_svtests.csv` | the committed sv-tests baseline: one row per test of the chipsalliance sv-tests suite (`case,status,detail,strict`; see the sv-tests stage below) |
| `results/downstream_uhdm2rtlil.csv` | the downstream verdicts (see the downstream gate below) |
| `results/gate_uhdm2rtlil.csv` | the uhdm2rtlil testflags rows alone (the older gate, v1.87 matrix) |
| `tests/probe/<pass>/<grid>/<case>/dut.sv` (or a lone `dut.v`, lexed as Verilog) | the probe-case regression set, judged by uhdm-cmp and uhdm-strictcmp against cached Surelog goldens (see tests/probe/README.md) |
| `tools/probe/` | per-pass evidence (READMEs, scripts, measurements, and the cases that still judge NOT_EQUAL) |

Two modes per test. In `default` mode both tools get only the sources. In
`testflags` mode Surelog gets the test's own command line and slang-uhdm gets
its translation. A `-D<name>=<value>` of that command line is also given to
slang-uhdm as an environment variable: Surelog takes a define as a variable
of its file lists (`${name}` in a `-f` file), and slang expands a file
list's variables from the environment.

What the harness hands the two tools (scripts/verify_golden.py, `row_commands`,
the one place every stage builds a row's commands):

- **Words.** A `.sl` command line is cut at any white space, as Surelog's
  regression.py cuts it. A word Surelog ignores is not given to slang-uhdm
  either: a number, a `.c`/`.cc`/`.cpp` or `.vlt` file, a `+` option other
  than `+incdir+`, `+define+` and `+libext+`, and the Verilator options
  Surelog skips (`--cc`, `--exe`, `-CFLAGS`, `-LDFLAGS`, `-bad`; Surelog does
  not take the next word as their argument).
- **Defines.** A define Surelog is given without a value (`-DX`,
  `+define+X`) is the empty text in Surelog and `1` in slang: slang-uhdm gets
  it as `-DX=` (`slang_define`), in every stage.
- **File lists.** Surelog gets its `-f <file>` unchanged. slang-uhdm gets the
  file's words, read as Surelog reads them (comments removed, `${name}`,
  `$name/` and `$(name)` expanded from the environment, then from the
  command line's `-D<name>=<value>`, words at white space, a nested `-f` read
  the same way, every path relative to the working directory), translated by
  the same table as the command line. In `default` mode too; a flag of the
  file the table cannot translate makes the row `UNTRANSLATABLE`.
- **Batch tests.** A test whose `.sl` says `-batch <file>` is one row per
  non-empty line of the file, named `<test>/<dir>/<stem>`: `<dir>` is the
  line's `-cd` directory (left out when it is `.`, its `..` steps dropped),
  `<stem>` the line's `-l` log name without `.log`, else its first source's
  name; a name two lines share gets `@<line>` from its second line on. Both
  tools run in the test's directory joined with `-cd`, and get the line's
  words, in both modes, as for a `.sl`. A batch test whose lines name VHDL
  sources keeps one row under its own name for them, status `VHDL`.
  `--filter` matches these row names.
- **Language version.** slang-uhdm reads 1800-2017 unless it is told
  otherwise (`--std`); a source that slang rejects only because a construct
  needs 1800-2023 is read again at 1800-2023 (§ std2023Default833 in
  uhdm_main.cpp, tools/probe/r11u833repro/README.md).
- **Accept options.** Every slang-uhdm run of every stage ends with the
  options under which slang accepts what Surelog accepts (`SLANG_ACCEPT` in
  scripts/verify_golden.py: eight options such as
  `--ignore-unknown-modules` and `--allow-use-before-declare`, and
  `-Wno-error=<name>` for the diagnostics slang's `--compat all` leaves as
  warnings; GOLDEN_EQUIVALENCE.md 2.12 has the list and the three options
  that are left out). `SLANG_REJECT` is a row slang rejects with them. The
  list is a constant of the measurement: `SLANG_ACCEPT=0` runs without it,
  and the baselines hold only with it.
- **Reasons.** The `detail` of a row where slang-uhdm wrote no database is
  slang's smallest error line, in every stage (`reject_reason`).

`scripts/audit_rejects.py` rebuilds the commands of every row without a
database, runs both tools again with their whole output kept and gives each
row one class (T: the two tools were given different inputs; V: VHDL; B: both
tools report errors; X: a failure of slang-uhdm itself, not of slang: a signal,
or an exception of the export after a clean compile, which slang-uhdm reports
with exit status 5 and an older binary reported as `slang-uhdm: error:` with a
diagnostic at `source:`, the buffer slang's `Compilation::parseName` reads a
looked-up name from; S: slang's own diagnostic on the input Surelog read);
`tests/rejects_audit.csv` is its table (`--results` names the baselines or a
sweep's work directory). Surelog is not run on the designs too large to run
beside a gate (the script's `DEFAULT_SKIP`, unless `--surelog-skip` names
another pattern), and a Surelog run that gave no answer (its timeout, a
signal) counts as not run: such a row is classified from slang's output alone
and its `surelog` column says why, so two runs give one table. The lexing of a file that is not `.sv` is part of
the tool's input: Surelog lexes it as Verilog (unless `-sverilog`, or `-sv`
with no file after it, puts it in full SystemVerilog mode), where sixteen
SystemVerilog words are identifiers (`VERILOG_MODE_IDENTIFIERS` in the
script). slang-uhdm reads such a file with the 1800-2017 keywords and, when
that parse fails at those words, again under the newest keyword version that
frees the words it uses (§ verilogKeywordSet844 in uhdm_main.cpp); when that
second reading is not kept, the row prints the diagnostics of the first. A row
still rejected there is one no keyword version of slang reads (the file also
uses a SystemVerilog keyword that version does not have, or one of the
sixteen as a type) or one whose second reading holds another error of
slang's (an unknown module, a name used before its declaration): class S, its reason says `keyword set, slang's limit`. A row whose Surelog command is in full
SystemVerilog mode while slang-uhdm is not given `--sverilog` (or the reverse)
is class T (`lexing mode`).

**The gate's equality is strict (since 2026-09-24).** A row is `CMP_EQUAL`
only when `uhdm-cmp` finds no difference between the two databases AND
`tools/uhdm-strictcmp` reads them `STRICT_EQUAL`. The strict comparator runs
uhdm-cmp's own comparison first (so nothing uhdm-cmp rejects can pass) and
then walks both databases in the same order comparing the fields uhdm-cmp
never reads (name, definition name, full name, file basename, the four span
fields, decompile, size, value, constant type, child order, and the target
of every reference: its kind, name, file and span, field `actual`). The `strict`
column holds its verdict on every pair uhdm-cmp reads equal: `equal`, or
`differ:<first differing field>(<objects differing>)` (`differ:stage1`,
`timeout`). Typespec identity (Surelog copies a typespec per use where we
share one object) is canonicalised by the walk, together with the full names
and spans inside such a copy, and is outside the strict contract (the
identity residue is zero), see GOLDEN_EQUIVALENCE.md.

The statuses, best first:

| status | meaning |
|---|---|
| `CMP_EQUAL` (probe: `EQUAL`) | uhdm-cmp equal and strict-equal |
| `STRICT_NOTEQUAL` | uhdm-cmp equal, not strict-equal; the strict verdict is in `detail` and `strict` |
| `CMP_NOTEQUAL` (probe: `NOT_EQUAL`) | uhdm-cmp reads a difference |
| `SLANG_REJECT`, `SURELOG_FAIL`, `NO_UHDM`, `NO_DATABASE`, `UNTRANSLATABLE`, `TIMEOUT`, `DEFERRED` (probe: `SLANG_FAIL`, `SURELOG_FAIL`, `TIMEOUT`) | no comparison |
| `VHDL` | the commands of a batch test that name VHDL sources: neither tool runs (slang reads no VHDL); `detail` counts them (`<n> of <m> commands name VHDL sources`) |
| `SLANG_CRASH` | a signal ended slang-uhdm's run (`signal 11`: a crash of the exporter; `signal 9`: a kill by the machine, a row that was not measured), or the export failed after slang compiled the design without an error (`exception: <message>`: slang-uhdm exits 5, § toolFailureExit848 in uhdm_main.cpp; in sv-tests the same status, in the downstream stage the verdict `SLANG_CRASH`). Never a rejection. A regression, unless the baseline records the crash: a known crash is an open row until it is fixed |

The `STRICT_NOTEQUAL` rows of the baselines are the explicit residue of the
strict gate: the fail list of `tools/probe/r11u132map` (`fail_list.csv`,
`probe_fail_list.csv`) names each one's first differing object and the
emitter site that writes it. The gate stays red only on a regression
against them, exactly as the uhdm-cmp gate works.

## The law index

Every exporter rule is a law, `§ name` with the name ending in its pass
number, named in the source at its sites, in the pass README under
`tools/probe/<pass>/` and in the landing commit. `tests/LAWS.md` records the
map between laws, cases and commits: one entry per law with its commits,
its pass, its switches, its source files, its corpus tests, and its cases
by name in the gate (`tests/probe/`) and in the evidence (`tools/probe/`).
`scripts/law_index.py` generates it (`--law <name>` and `--case <dir>`
print one entry), and the sweep fails when it is stale.

How the map stays current while fixes land and cases move:

- Name the law in the commit message as `§ name`; the commits column is
  read from `git log`.
- Give every case dir under `tests/probe/` a `LAW` file (one law name per
  line), or name the law in the case's first line as `// § name`. A case
  moved from `tools/probe/` keeps its pass in its path; give it its `LAW`
  file when you move it. `scripts/law_index.py --stamp` writes the file
  wherever the pass README already determines the law.
- Run `python3 scripts/law_index.py` before committing a change to a law,
  a case or a README, and commit `tests/LAWS.md` with it.

Anchors are names, never line numbers: `grep -n '§ <law>' src include`
finds a law's sites at any commit, and a switch is an environment variable
name.

## Setup

    git submodule update --init --recursive           # the corpora, slang, and Surelog's UHDM + capnproto
    cmake -B build -DCMAKE_BUILD_TYPE=Release && cmake --build build -j 4   # slang-uhdm (slang + UHDM in-tree)
    make -C third_party/Surelog release               # the producer: build/bin/surelog, build/third_party/UHDM/bin/uhdm-{cmp,dump}

The judge (`uhdm-cmp`) and the dumper are taken from the Surelog submodule's
build tree first, then from this tree's own build of the same UHDM commit
(`build/third_party/Surelog/third_party/UHDM/bin`), then from `PATH`.

If Surelog and UHDM are already built elsewhere, point at them instead of
building the submodule:

    export SURELOG=/path/to/surelog UHDM_CMP=/path/to/uhdm-cmp UHDM_DUMP=/path/to/uhdm-dump

The variables `SLANG_UHDM`, `SURELOG_ROOT` and `UHDM2RTLIL_TESTS` override
the other locations the same way.

## Running

    tests/sweep.sh                     # probe cases, both corpora in both modes, the downstream gate, then sv-tests
    tests/sweep.sh --corpus probe      # the probe cases alone
    tests/sweep.sh --corpus svtests    # the sv-tests stage alone
    tests/sweep.sh --corpus uhdm2rtlil --filter '^ibex'

`tests/sweep.sh` exits 1 on a regression in any stage, or when any downstream
verdict is not IDENTICAL or the verdict recorded in
`results/downstream_uhdm2rtlil.csv`. The probe stage writes
`<workdir>/probe.csv` and each corpus stage `<workdir>/<corpus>.csv`;
`scripts/compare_results.py` joins each against its baseline
(`results/golden_probe.csv`, `results/golden_surelog.csv`,
`results/golden_uhdm2rtlil.csv`) and reads, per row:

- REGRESSION (exit 1): a row that leaves `CMP_EQUAL`; a `STRICT_NOTEQUAL` row
  whose status is no longer judge-equal; a row absent from the baseline (a
  new case or test) that is not `CMP_EQUAL` / `EQUAL`; a baseline row the run
  did not produce (a test or case that was not run, a probe case whose
  `dut.sv` is gone, a test the harness lost to an exception), except the rows
  the run's `--filter` excludes (`compare_results.py --filter REGEX`, matched
  as the harness matches it: on the test name, or the case path); a row of
  mode `harness` (verify_golden.py's record of an exception); a key listed
  twice in either csv; and in the probe stage any case uhdm-cmp does not read
  equal. After the probe cases the probe stage runs slang-uhdm on every
  `dut.sv` and `dut.v` under `tools/probe` in both views and on every case
  under `tests/probe` in the elaborated view (`scripts/evidence_census.py`,
  no database kept, some minutes at 6 jobs; byte-identical sources share one
  run; the cases under `tests/probe` are compared in the definition view
  only, so this is what reads them in the elaborated view) and fails on any run that
  dies (a signal, a run that passes the timeout twice, the second time alone,
  exit 5, an exception before the export) in a view
  `results/known_deaths.txt` does not list for its cell, and on a listed view
  that no longer dies or a listed cell that no longer exists (the list may
  only shrink). A `--filter` run skips it.
- CONVERSION: a row that enters `CMP_EQUAL`.
- CHANGE: any other status change, and a `STRICT_NOTEQUAL` row whose strict
  verdict changed, printed `old -> new` with the count delta when the first
  field is the same (`differ:line(30) -> differ:line(31) [line +1]`), so a
  larger residue on the same field is visible.

A pair is judge-equal only when the strict comparator agrees: its stage 1 is
uhdm-cmp's own Compare, so a pair it rejects there is `CMP_NOTEQUAL`
(`NOT_EQUAL`) whatever the binary at `UHDM_CMP` said, and `equal` needs the
comparator's own `STRICT_EQUAL` line (another binary at `STRICT_CMP`, such as
uhdm-cmp, which exits 0 on these arguments, reads nothing equal).

Do not commit on a nonzero exit.
It prints the status histogram per mode, every changed row, and how many
producer runs were served from the golden cache.

Direct harness use:

    python3 scripts/verify_golden.py --corpus surelog --mode both --out out.csv --workdir /tmp/wd
    python3 scripts/compare_results.py out.csv results/golden_surelog.csv
    python3 scripts/check_probe.py --out probe.csv --workdir /tmp/pw
    python3 scripts/compare_results.py probe.csv results/golden_probe.csv
    python3 scripts/check_svtests.py --out svtests.csv --workdir /tmp/sw   # compares against results/golden_svtests.csv itself
    # a filtered run: give the compare the same REGEX, or every other baseline row fails as not run
    python3 scripts/verify_golden.py --corpus uhdm2rtlil --mode both --out f.csv --filter '^ibex'
    python3 scripts/compare_results.py f.csv results/golden_uhdm2rtlil.csv --filter '^ibex'

## The downstream gate (uhdm2rtlil)

`scripts/downstream_uhdm2rtlil.py` proves that slang-uhdm's database drives
the downstream consumer to the same result as Surelog's. For every
uhdm2rtlil test two lanes run uhdm2rtlil's own flow (`read_uhdm` through the
Yosys plugin, RTLIL before and after `hierarchy`/`proc`/`opt`, `synth`, the
gate-level netlist): one from the database the pinned Surelog (the golden producer) writes
with uhdm2rtlil's flags, cached in the golden cache, one from slang-uhdm's.
uhdm2rtlil's own Surelog can be a few commits past the release it names;
the lane follows this repository's pin, and `UHDM2RTLIL_SURELOG` overrides. The verdict
per test is IDENTICAL (same Yosys status, the same RTLIL and the same
netlist; the RTLIL is compared in canonical order, because the plugin writes
modules, a module's items and the updates of a sync rule in the order of
pointer-keyed maps, which follows the heap layout of the run and not the
database: `canon_rtlil` in the script), EQUIVALENT (texts differ but uhdm2rtlil's `test_equivalence.sh`
proves the netlists equivalent), DIVERGENT, STATUS_DIFF, SLANG_REJECT or
SURELOG_FAIL (no reference). Every test must be IDENTICAL or the verdict
`results/downstream_uhdm2rtlil.csv` records for it (a reviewed verdict, or
a recorded SLANG_REJECT): a row that leaves IDENTICAL for SLANG_REJECT fails,
since the downstream command line (`-DSYNTHESIS`) can reach a rejection the
corpus stages never see, and so does a baseline test the run did not produce
(within `--filter`). A test the baseline records as SLANG_REJECT that
has a database now (a crash that was fixed, a source slang accepts now) had
no verdict before: its first verdict is printed as `CHANGE` and recorded by
the landing, as the corpus stage records the same row. A test the baseline
records as STATUS_DIFF that reads DIVERGENT went one step along the flow
(the plugin reads our database now, and the netlists differ): it was not
equivalent and is not, so it is printed as `CHANGE` and recorded by the
landing too. The other direction fails.

**EQUIVALENT is not proof of the same design.** uhdm2rtlil's equivalence
script (`equiv_make`, `equiv_simple`, `equiv_induct`, `equiv_status -assert`)
can pass two netlists that differ in function. Example: the test
`foreach_comb` writes `q_o[i] <= 1'b1` under `if (set_i[i])` in a `foreach`
inside `always_ff`. Surelog's lane synthesizes three `$_DFFE_PN0P_`
flip-flops `q_o_reg[0..2]`; the slang lane (v1.88 matrix, HEAD 1254ec2e8,
database CMP_NOTEQUAL) synthesizes `assign q_o = 3'h0`, because the plugin
drops the loop body. The check still reports "Proved 4 previously unproven
$equiv cells" and the row reads EQUIVALENT. Read an EQUIVALENT row whose
netlists differ as open until its database is equal; the check lives in the
pinned uhdm2rtlil submodule and is not changed here.

**The stage catches breaks; it is not a target.** No pass aims at a
downstream verdict on a row whose database is not equal; the database is
fixed first and the netlist follows (GOLDEN_EQUIVALENCE.md §2.8).

It needs the downstream toolchain built once inside the submodule:

    cd third_party/uhdm2rtlil && git submodule update --init --recursive
    make          # its Yosys fork (out/current/bin/yosys), its Surelog, build/uhdm2rtlil.so

(`YOSYS`, `UHDM2RTLIL_PLUGIN`, `UHDM2RTLIL_SURELOG` and `UHDM2RTLIL_ROOT`
override the locations. `EQUIV_MEM_GB` caps the address space of a row's
equivalence check (default 6 GB; a check killed by the cap reads as not
equivalent, like a timeout), because the largest designs' checks took the
machine's whole memory. To reuse a toolchain built in another checkout, set
the three binaries and put that checkout's `out/current/bin` on `PATH` for
`test_equivalence.sh`; leave `UHDM2RTLIL_ROOT` at this clone's submodule, since
the slang lane reads the corpus stage's databases. The stage's Surelog
goldens are cached per checkout location, because the plugin's output shifts
with the length of the source paths a database carries, so the first
downstream run of a new clone rebuilds its goldens. The Yosys fork needs bison 3.6 or newer. Its
CMake turns tcl, readline, libffi and zlib off by itself when their headers
are missing; only if configure still fails, pass the matching
`-DYOSYS_WITHOUT_*=ON` options. The build applies uhdm2rtlil's own patch to
the slang it carries, so `git status` shows ` m third_party/uhdm2rtlil`
afterwards.)

    tests/sweep.sh --corpus downstream
    python3 scripts/downstream_uhdm2rtlil.py --out out.csv --baseline results/downstream_uhdm2rtlil.csv

## The sv-tests stage

Since 2026-10-15 the fifth stage runs the chipsalliance
[sv-tests](https://github.com/chipsalliance/sv-tests) suite: every test
listed in `results/golden_svtests.csv` (every `tests/**/*.sv` of
the pinned checkout) is run by `scripts/check_svtests.py` through
`scripts/svtests/svtests_matrix.py`: the test header is parsed as sv-tests'
own runner parses it; Surelog runs with sv-tests' Surelog recipe minus
`-noelab` (an unelaborated database is never comparable), its golden served
from the shared cache after the first build; slang-uhdm runs on the same
sources with the same include paths, defines and top; both tools read
Surelog's bundled UVM (the one `1800.2-*` tree under
`third_party/Surelog/third_party/UVM`, which moves with the Surelog pin) for the `uvm` tag; then `uhdm-cmp` and `uhdm-strictcmp` judge the pair. The
checkout is not a submodule (only the gate needs it, and it carries 19
submodules of its own): `scripts/setup_svtests.sh` clones it at the pinned
commit into `third_party/sv-tests`, fetches the cores and test collections
its generators read and generates the tests (`SVTESTS_ROOT=` names another
location; a checkout next to this repository, `../sv-tests`, is found too).
It is read-only to the campaign. A full gate without it fails; a `--corpus`
run of other stages does not need it.

The statuses: `EQUAL` (both accept, uhdm-cmp equal and strict-equal),
`STRICT_NOTEQUAL` (both accept, uhdm-cmp equal, the strict verdict in `strict`),
`DIFFERENT` (both accept, uhdm-cmp not equal), `SLANG_ONLY`, `SURELOG_ONLY`,
`BOTH_REJECT`, `SLANG_CRASH`, `SURELOG_CRASH`, `TIMEOUT`. On a row where
Surelog died of a signal (`SURELOG_CRASH`) slang-uhdm is not run: no golden
exists to compare with. slang-uhdm accepts a row when it writes a database
with exit status 0 or 4 (4: slang compiled the source and the tool names the
constructs it left out); such a row is compared, as in the other stages. Two goals order
them: what slang accepts, slang-uhdm must
accept (a row leaving an accepting status for `SURELOG_ONLY`, `BOTH_REJECT` or
`SLANG_CRASH` is a REGRESSION); both-accepted pairs converge (`EQUAL` >
`STRICT_NOTEQUAL` > `DIFFERENT`, a step down a REGRESSION, a step up a
CONVERSION). Any other move is a CHANGE and is printed. The baseline's
status counts are in results/README.md. A landing promotes a conversion with
`check_svtests.py --write` or by copying the sweep's `svtests.csv` over the
baseline after a gate that read only the intended conversions.

## Tests that are not equal

A test both tools compile that is not EQUAL fails, and every count counts
it as failing. It is an open row, a target for the exporter, unless its
cause is shown on a minimal source to lie in slang or in Surelog: Surelog
where its database contradicts IEEE 1800-2017 (the exporter does not copy a
wrong value), slang where it gives the exporter nothing to export, both
where the two evaluate differently and the standard decides for neither.
Such a test keeps its measured status in the baselines and no pass takes it
as a target. The tests that are not equal with the pinned versions, each
with the blocking tool and its cause, are listed in
[results/README.md](../results/README.md#tests-that-are-not-equal). The
analyses and reproductions are kept outside the repository.

## The golden cache

Surelog's database for a test never changes while the producer and the
sources are pinned, so the harness builds each golden once and caches it under
`~/.cache/slang-uhdm-goldens` (`GOLDEN_CACHE=<dir>` relocates it,
`GOLDEN_CACHE=0` disables it). The cache key is Surelog's version line plus
the test directory and arguments spelled relative to the corpus roots, so the
same cache serves every clone on a machine and can be copied to another
machine. A test whose arguments reach outside its directory (`../ibex/rtl`,
the UVM trees) embeds its absolute source path in judged `__FILE__` strings,
so its golden is keyed per checkout location and rebuilt once per clone.
A probe case's key also holds its text (every file of the case dir but
`LAW`): the corpora are pinned submodules, but a case can be edited in place,
and it must not be judged against the golden of its old text.
The first sweep on a machine is the long one because it runs the producer on
every test. Later sweeps are served from the cache. That holds for a run
that gave no golden too, when the outcome is Surelog's own answer for the
sources: Surelog ended by itself (it rejected the sources, or wrote a
database and reported errors) or died of a segmentation fault. The cache
keeps the status, the exit code and the message, and a later sweep reads
them (the row's `cmds.txt` says `golden cache hit`); slang-uhdm still runs
on the row. A timeout, and a death by any other signal (the kernel's
out-of-memory kill, an abort), can be the machine's doing and is not
cached: the row is run again every sweep. `GOLDEN_CACHE_FAILURES=1` stores
those too; use it with `--filter` on a row the baseline already records as
a timeout, on a quiet machine.

Two commands of the batch test `Verilator` make Surelog allocate without
end (`t_func_const_bad.v`: 12 GB in half a minute, `t_gen_self_return.v`:
8 GB in a minute and a half), and the harness sets no memory limit. Before
the first sweep on a machine, store their outcome once under a limit:

    (ulimit -v 8000000; GOLDEN_CACHE_FAILURES=1 python3 scripts/verify_golden.py \
        --corpus surelog --mode default --jobs 1 --workdir <dir> --out <csv> \
        --filter 'Verilator/t_(func_const_bad|gen_self_return)\.v$')

Both rows then read `SURELOG_FAIL` from the cache, as the baseline records
them.

The harness has two time limits. `--timeout` (180 s) is Surelog's: a
Surelog that runs past it gives no golden. slang-uhdm's own run and the
comparison of its database have `SLANG_UHDM_TIMEOUT` (1800 s): the
exporter ends by itself, and on the largest design of the Surelog suite
(`Earlgrey_f49474bc`, a golden of 558 MB) it runs for ten minutes and
needs 7 GB, so that row is compared instead of counted as a timeout.

Six Surelog tests (`DEFERRED` rows) are skipped by default because their
golden generation exceeds this machine's memory or the timeout;
`GOLDEN_DEFER=0` runs them.

## Pin moves

A commit that moves a pin measures the baselines again and records the rows
the move opened or changed in `results/moved_by_<pin>.txt`. It also updates
results/README.md, the page that names the pinned versions and holds
everything bound to them: the row counts, the tests that are not equal and
the list of these records.

## Updating the scoreboards

`results/golden_*.csv` change only when a row's status changes on purpose (a
conversion). Edit the exact row, then regenerate the
`GOLDEN_EQUIVALENCE.md` table with `python3 scripts/accounting.py --md` in the
same commit.

A landing promotes a row by re-baselining it: a `STRICT_NOTEQUAL` row that
the landing's sweep reads `CMP_EQUAL` is a CONVERSION, and the landing commits
the row as `CMP_EQUAL` (empty detail, strict `equal`) in the same commit,
likewise a probe case in `results/golden_probe.csv`. `check_probe.py --out`
writes that file's exact shape and order, so on a clean run the sweep's
`<workdir>/probe.csv` is byte-identical to the baseline, and re-baselining the
probe is `cp <workdir>/probe.csv results/golden_probe.csv` after a gate that
read only the intended conversions and changes. A `STRICT_NOTEQUAL` row
whose strict verdict changed (a CHANGE) is re-baselined with its new verdict
when the landing explains it. The baselines are written with LF line endings
(the scoreboards were CRLF before 2026-09-24, which broke the canary scripts'
last-column reads).
