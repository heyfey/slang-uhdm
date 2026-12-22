# Tests

Everything here runs from a fresh clone. The two reference corpora and the
reference producer are git submodules, tool and corpus locations resolve
relative to this repository, and the producer's golden databases are cached
after the first run.

## What the repository holds

| path | what | count |
|---|---|---|
| `third_party/Surelog` | the pinned Surelog: the producer binary once built, its `tests/` and `third_party/tests/` suites (one `<Name>.sl` command line per test) and `third_party/UVM` | 973 tests |
| `third_party/uhdm2rtlil` | the pinned uhdm2rtlil checkout; `test/<name>/dut.sv` (or `dut.v`, or a `project.f`) per test | 1699 tests |
| `results/golden_surelog.csv`, `results/golden_uhdm2rtlil.csv` | the committed scoreboards: one row per test and mode (`name,mode,status,detail,blocked_by,strict`) | 1946 + 3398 rows |
| `results/golden_probe.csv` | the committed probe baseline: one row per probe case (`case,status,detail,strict`) | one row per case |
| `results/golden_svtests.csv` | the committed sv-tests baseline: one row per test of the chipsalliance sv-tests suite (`case,status,detail,strict`; see the sv-tests stage below) | 2346 rows |
| `results/downstream_uhdm2rtlil.csv` | the downstream verdicts (see the downstream gate below) | 1699 rows |
| `results/gate_uhdm2rtlil.csv` | the uhdm2rtlil testflags rows alone (the older gate, v1.87 matrix) | 871 rows |
| `tests/probe/<pass>/<grid>/<case>/dut.sv` | the probe-case regression set, judged by uhdm-cmp and uhdm-strictcmp against cached Surelog goldens (see tests/probe/README.md) | see README.md for the count |
| `tools/probe/` | per-pass evidence (READMEs, scripts, measurements, and the cases that still judge NOT_EQUAL) | |

Two modes per test. In `default` mode both tools get only the sources. In
`testflags` mode Surelog gets the test's own command line and slang-uhdm gets
its translation.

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
  equal.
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
(within `--filter`).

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
listed in `results/golden_svtests.csv` (2346 tests, every `tests/**/*.sv` of
the checkout at `579f6484`) is run by `scripts/check_svtests.py` through
`scripts/svtests/svtests_matrix.py`: the test header is parsed as sv-tests'
own runner parses it; Surelog runs with sv-tests' Surelog recipe minus
`-noelab` (an unelaborated database is never comparable), its golden served
from the shared cache after the first build; slang-uhdm runs on the same
sources with the same include paths, defines and top; both tools read
Surelog's bundled UVM (the one `1800.2-*` tree under
`third_party/Surelog/third_party/UVM`; `1800.2-2020.3.1` at this pin, it moves
with the Surelog pin) for the `uvm` tag; then `uhdm-cmp` and `uhdm-strictcmp` judge the pair. The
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
`BOTH_REJECT`, `SLANG_CRASH`, `SURELOG_CRASH`, `TIMEOUT`. Two goals order
them: what slang accepts, slang-uhdm must
accept (a row leaving an accepting status for `SURELOG_ONLY`, `BOTH_REJECT` or
`SLANG_CRASH` is a REGRESSION); both-accepted pairs converge (`EQUAL` >
`STRICT_NOTEQUAL` > `DIFFERENT`, a step down a REGRESSION, a step up a
CONVERSION). Any other move is a CHANGE and is printed. The baseline of
this pin set reads EQUAL 1952, DIFFERENT 7, SURELOG_ONLY 48, BOTH_REJECT 330,
SLANG_ONLY 1, SURELOG_CRASH 7, TIMEOUT 1: every both-accepted row is EQUAL
except the seven sv-tests rows of "Tests that are not equal" below. A
landing promotes a conversion with
`check_svtests.py --write` or by copying the sweep's `svtests.csv` over the
baseline after a gate that read only the intended conversions.

## Tests that are not equal

26 tests that both tools compile are not EQUAL on this pin set, in both
modes: 8 of the Surelog suite (S), 11 of uhdm2rtlil (U), 7 of sv-tests
(V). They fail, and the counts of README.md count them as failing.

One of them is an open row, a target for the exporter: `FileLocalParam`
(S). With two parameters at compilation-unit scope, slang takes the
generate branch as Surelog does, and our database lacks the branch's
instance.

For the other 25 the cause is known and lies in slang or in Surelog, not
in the exporter, so no pass takes them as a target; the baselines keep
their measured status. "Blocked by" names the tool: Surelog where its
database contradicts IEEE 1800-2017 (the exporter does not copy a wrong
value), slang where it gives the exporter nothing to export, both where
the two evaluate differently and the standard decides for neither. A
test enters the table with its cause shown on a minimal source; the
analyses and reproductions are kept outside the repository.

| Blocked by | Cause | Tests |
|---|---|---|
| Surelog | An element select of a multi-dimensional packed parameter folds to one bit of its value (7.4.5) | S `MultiDimParamFuncCall`; U `packed_param_ascending_inner_select`, `param_genscope_localparam_elem_override`, `param_packed_3d_elem_override`; V `generated/rggen/rggen.sv` |
| Surelog | An unpacked array concatenation parameter is evaluated as a packed vector, and a generate branch is chosen on that value (10.10) | S `BlackParrotComplex` |
| Surelog | An unsized fill assigned to a struct with a type-parameter member is sized by the parameter's default type in an instance that overrides it (6.20.3) | S `TypeParamMemberAccess` |
| Surelog | A parameter in an instance array's range, in a generate-if without begin/end, becomes an implicit net (6.10) | U `instance_array_port_slice` |
| Surelog | A `'{default: v}` actual of an unpacked array port is folded to one constant (10.9.1) | U `port_default_pattern_unpacked_array` |
| Surelog | `T [d] v` drops `[d]` when `T` is a typedef of a named type with a packed dimension (7.4.1) | U `typedef_chain_dims` |
| Surelog | Compilation-unit scope (3.12.1): a `$unit` struct member typed through a `$unit` import stays unresolved; `$bits` of a `$unit` typedef in another file binds an implicit net; a `$unit` variable takes a module's typedef of the same name | U `unit_struct_member_pkg_type`, `unit_typedef_bits_port_width`, `unit_typedef_var_shadow` |
| Surelog | A read of an unpacked struct variable's member is folded to the member's default value (7.2.2) | U `unpacked_struct_member_default` |
| Surelog | The class-scoped return type of an out-of-block method binds a `$unit` typedef of the same name (8.24) | V `hdlconvertor_std2012_p154_1`, `hdlconvertor_std2017_p190` |
| Surelog | An assertion in a module binds a clocking block's property of the same name | V `hdlconvertor_std2017_p482` |
| Surelog | A defparam written in a second top-level module is not applied (23.10.1) | V `hdlconvertor_std2017_p733` |
| slang | A module whose value or type parameter has no default gets no top instance (Surelog elaborates one) | S `TopParam`; U `valueless_param_ref_not_a_signal`; V `hdlconvertor_std2017_p737` |
| slang | A nested interface port gets no scope, so two modules of the design and the three instantiated under them cannot be listed | S `Tnoc`; V `generated/tnoc/tnoc.sv` |
| slang and Surelog | A macro name built by a `` paste beside another expansion: the two preprocessors paste in different orders and 22.5.1 orders neither | S `MacroPasteName` |
| slang and Surelog | A signed 64-bit parameter compared with an unsized decimal literal above 2^63: slang widens the literal (the comparison is false), Surelog compares 64 bits (true); 5.7.1 gives an unsized literal "at least 32 bits"; a generate branch is chosen on the result | S `UnsignedParam` |

One sv-tests row is not compared at all:
`generated/uvm-examples/uvm_tb_build_ss_tb.sv` (`TIMEOUT`): Surelog
runs into the harness's time limit, so no golden exists, and slang
rejects the sources.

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

Six Surelog tests (`DEFERRED` rows) are skipped by default because their
golden generation exceeds this machine's memory or the timeout;
`GOLDEN_DEFER=0` runs them.

## Pin moves

A commit that moves a pin records the rows the move opened or changed:
`results/moved_by_slang-v12.2.txt` (slang v12.2 with Surelog fixed),
`results/moved_by_surelog-v1.92.txt`, `results/moved_by_surelog-v1.94.txt`
(with uhdm2rtlil v0.71.2), `results/moved_by_surelog-v1.95.txt` (with
uhdm2rtlil v0.71.3) and `results/moved_by_surelog-v1.96.txt` (with
uhdm2rtlil v0.71.4). UHDM's schema changed in the moves to v1.94 and to
v1.95, so the prover moved with the anchor; it did not change in the move
to v1.96, and uhdm2rtlil v0.71.4 pins Surelog v1.96 itself. The rows the
strict comparator's reference-target field opened (v1.94 matrix) are named
in `results/opened_by_reference_target.txt`.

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
