# v11u853repro: verifier of pass 853 (deaths of the exporter, the death census)

Verdict per law:

| law | verdict |
|---|---|
| logicAndGuard853 (`R11U853_LOGICAND_OFF`) | ACCEPT. A repair of a guard. It writes the same bytes as the base on every run that did not die. |
| shortrealLhsNoAdjust853 (`R11U853_SREALNOADJ_OFF`) | ACCEPT. Its pairs reproduce. The residues sb_sreal and dec_sreal add nothing past golden. |
| slangExceptionCrash853 (`R11U853_SLANGEXC_OFF`) | ACCEPT. Exit 5 is read SLANG_CRASH by every harness that runs the binary. |
| census script and known list | ACCEPT-WITH-FIX: the list is kept per view, a timeout is run again alone, no `preexec_fn` under threads, byte-identical sources share one run (below). |
| § realFillKeepsDef853v (`R11V853_REALFILL_OFF`, new) | The verifier's fix for the value question (below). |

Base: the pushed head 6d65b4ec8a with pass 853 applied by the master (`git apply -3`, clean).

## The value question

`real a; assign a = '1;` In both views golden writes the elaborated
cont_assign's right side as `UINT:18446744073709551615`, size 64. The
definition keeps `'1` (BIN:1, size -1). The same happens at `realtime`, which
Surelog writes as a 64-bit `time_var`. At `shortreal` golden keeps `'1`, size
-1.

IEEE 1800-2017 gives 1.0 to the target and 1'b1 to the right side:
- 11.8.1: the type of an expression depends on its operands, not on the left side.
- 11.8.2 c): a non-real operand in a real context is evaluated self-determined, then converted to real.
- 5.7.1: a self-determined unbased unsized literal is one bit, unsigned: `'1` is worth 1.
- 6.12.1: converted to real, that is 1.0.
- 6.12: realtime is the same type as real.

No reading of the text gives 2^64-1 at real together with `'1` at shortreal:
a 64-bit context at real would mean a 32-bit one at shortreal. slang computes
1.0. In the master's cell lc853/cases/y02, `localparam real R = '1;
localparam int I = $rtoi(R); logic [I:0] x;` gives `x` the range [1:0] in our
elaborated dump (I = 1). Golden keeps `$rtoi` unfolded, and its argument is
the widened constant.

So golden's value is a fault of Surelog. The record (not filed) is
`bugs/surelog-real-unbased-fill-all-ones/README.md` in the campaign's work
area. The exporter does not write that value: § realFillKeepsDef853v
(src/ModuleEmit.cpp, `realFillKeepsDef853v`, one consumer in the elaborated
binary-literal adjust of `emitContAssigns`). It keeps golden's objects (the
fresh, located, parented constant that adjustSize clones) and writes in that
constant the definition view's value: `'1`, BIN:1, size -1, vpiBinaryConst.
The cells differ from golden in those four fields alone, in reached objects.
In the elaborated view golden also keeps, unreached, the definition's
cont_assign and its ref_obj. Ours does not, and that does not decide a cell.

The four cells the pass had made equal through that value are no longer
equal, with their cause in Surelog. They moved from tests/probe to
tools/probe/r11u853repro/cases (UU/u1_real_ca, UU/u1_rtime_ca, G/gsub_u1_real,
G/inst2_u1_real). Switch `R11V853_REALFILL_OFF` gives the implementer's bytes.
Not changed, being older sites of the base that write golden's value: a real
variable's initializer `real a = '1;` (UU/u1_real_vi, u1_rtime_vi) and
`localparam real R = '1` (UU/u1_real_param, the y02 param_assign). Those are
named for the master.

## Census of the evidence tree

The tree of this verification: base 6d65b4ec8a plus pass 853 plus these
cases, 32,745 cells, 65,490 runs. `--md5`: every run, with the digest of the
database, of stderr, and the status.

| binary | runs | deaths | signal | exit 5 | exit 3 + exception | exit 4 | rejected | wall time at 6 jobs |
|---|---|---|---|---|---|---|---|---|
| base (pristine.bin) | 65490 | 24 | 2 | 18 | 4 | 244 | 996 | 2.1 min (the new script) |
| verified, `R11U853_OFF=1 R11V853_OFF=1` | 65490 | 24 | 2 | 18 | 4 | 244 | 996 | (2 jobs) |
| verified | 65490 | 14 | 2 | 12 | 0 | 244 | 996 | 2.4 min (load 14) |

With every switch off, the per-run list is byte-identical to the base's
(`cmp` of the two `--list` files).

Base against verified: 16 runs differ.
- 10 deaths become exit 0: c13_real_unbased and the four moved cases.
- 4 exit-3 runs become exit 5: cq04_param and tu03_packed_fn, d and e.
- SR/sb_sreal, d and e, closer to golden.

Not one other run moves. The verified binary's 14 deaths are all KNOWN.
The slowest runs are 7.7 s (v11u228repro FR/d16) and 2.4 s, far under the
120 s timeout.

The 10 runs the base kills that the known list does not name are all the
task's: `real`/`realtime` `'1` at a cont_assign.
- r11u592repro CA/c13_real_unbased
- the four cases moved to tools/probe, d and e

All 14 known runs die on the base. On the base tree four of them are not
in the implementer's list: pass 847's D/w12_fm and D/w45_fmseq, both views,
`first_match` in a property, owed by pass 851. They are added. Stage one
failing on them is the list doing its job.

§ logicAndGuard853 is a repair of a guard and writes no new rule:
- With `R11U853_LOGICAND_OFF=1` alone, every run that does not die is
  byte-identical to the verified binary.
- The ParamEmit site cannot be reached with a value that is not an integer.
  It requires `!overridden`, an integral parameter type, and an integral
  slang value. Its `defaultInit` is then the parameter's own initializer,
  bound with that integral type, so its evaluation is an integer or empty.
- Six defparam cells give the same bytes on base, verified, and verified
  with the switch off: an int parameter with a real default, `'1` defaults,
  a real parameter, a defparam into a generate scope, a hierarchical
  defparam, a defparam of a shortreal parameter that a second parameter
  reads.

### The class of the mistake

Every `&&` or `||` chain in src/ and uhdm_main.cpp with an operand of type
`logic_t` next to a `.integer()` read: an SVInt comparison, an SVInt bit
select, an SVInt reduction. The scanner is `and/scan.py` in the verifier's
scratch.

The scan finds two chains with an access a guard has to protect, the two
sites of the law. The other sites the implementer lists are
`i < width && iv[i] == logic_t(1)`, which is defined:
`SVInt::operator[](int32_t)` returns x out of range (slang
source/numeric/SVInt.cpp:1445-1448). There is one more: ModuleEmit
`ie579.kind == UnbasedUnsized && ie579.as<UnbasedUnsizedIntegerLiteral>().getLiteralValue() == logic_t(0)`.
It reads an `as<>` of the wrong kind when the left side is false. That is
undefined behaviour with no observed effect, since slang's asserts are off
and the result is discarded.

Proposed for a later pass, not written here: one helper, `bool
intIs(const ConstantValue&, F pred)`, that tests `cv && cv.isInteger()` and
returns `(bool)pred(cv.integer())`, plus a lint in `law_index.py --check`
that fails on a `&&` or `||` whose operand matches
`\.integer\(\)\s*(==|!=|<|>|<=|>=)` without a `(bool)` cast. The lint makes
the mistake impossible to land again. No cell dies at the other sites, so
they are not rewritten in this pass.

### The census script (the gate's from now on)

What changed in `scripts/evidence_census.py`:
- The known list is kept per view: `<cell> <views d|e|de> <owner>`. A
  cell known to die in the elaborated view only no longer hides a new
  death in the default view. A listed view that stops dying is STALE.
- A listed cell whose file is gone is STALE, with that message.
- A timeout is run once more, alone, after the pool. A run that passes the
  timeout twice does not end on its source: a hang is a death. A run that
  ends the second time was the machine's load.
- The memory cap and core limit are set by `sh -c 'ulimit ...; exec'`, not
  by a `preexec_fn`. The Python documentation calls `preexec_fn` unsafe in a
  process that runs threads, and it forces a full `fork` of the growing
  Python process for every run. The implementer's script spent 20 minutes of
  system time per census on those forks. This is most of the cost: the
  census took 8.5 minutes with the implementer's script and 2.1 minutes
  with this one, on the base, at 6 jobs.
- Byte-identical sources (same file name and text, no `` `include ``) are run
  once per view, and every copy gets the verdict. In the full tree 724 of
  32,734 sources are copies of another evidence cell (2 %). Another 1,381
  equal a gate case, but the probe stage runs gate cases in the default
  view only, so their elaborated view would go unchecked if they were
  dropped; they are kept. With `--md5` every copy is run, because a
  database names its own path.
- `--times N` prints the N slowest runs.

The verdict is the same with the old script and the new one (per cell and
view, the same status) on an 853-cell subset of the tree with the base
binary. On the full tree, the base census reads the same deaths as the
implementer's on every cell the two trees share.

Attacks, run with a fake binary over a tree made for them (`attack/` in
the scratch):

| case | read as |
|---|---|
| a hang | DEATH, timeout twice, the second run alone |
| a source slow once | ok, the second run read |
| a signal | DEATH |
| exit 5 | DEATH |
| a run over the memory cap | DEATH (here exit 1 with MemoryError; a real binary ends in std::bad_alloc, exit 5, or a signal) |
| a death in one view of a `dut.v` with that view listed | KNOWN |
| a copy that dies where the list names one view only | the other view is a DEATH |
| a listed cell that is fine | STALE |
| a listed cell that is gone | STALE, "does not exist" |

A `--filter` run skips the census. tests/README.md now says so, with the
views and the timeout rule. The list holds no machine path.

One gap, not changed here and named for the master: the probe stage runs
the 70,000 gate cases in the default view only, so no gate checks the
elaborated view of a gate case for a death. The census could cover it at
about the same cost again.

### Exit 4: what the exporter does not write

Five of the implementer's constructs were read on minimal sources of the
verifier's own (tools/probe/v11u853repro/cases/X4), golden's objects
against ours by idlist23:

| construct | cell | golden-only reached objects |
|---|---|---|
| gate primitive: nmos (an instance array) | X4/nmos | switch_array, switch_tran n, 3 prim_term, range, 2 constants, ref_obj a c y: a gap |
| timing control: CycleDelay | X4/cyc | delay_control, assignment, constant, ref_obj y: a gap |
| complex conditional (`matches`) | X4/ccond | 4 operation, 6 constant, 2 ref_obj x: a gap |
| class property type: FixedSizeUnpackedArrayType (`int m [2][bit [7:0]]`) | X4/clsasc | array_var m, 2 array_typespec, range, int_var, int_typespec ...: a gap |
| typedef target: QueueType | X4/tdq, X4/tdqp | no exit 4 here: `typedef int q_t [$:4]` and `[$:P]` used by a variable are STRICT_EQUAL. A 2-D `int m [2][3]` class member (X4/clsarr) is STRICT_EQUAL too. The construct needs the implementer's shape. |

The implementer's other readings stand as written in its README.

### The known list at landing

Passes 846 and 851 land before this task, and their landing binary exits 0
on the `let` and sequence cells. So at landing the master deletes six lines
of results/known_deaths.txt, which would otherwise read STALE and fail stage
one:
- v11u840repro K/l2_let_litcast
- v11u840repro K/y07_let_bits
- v11u113repro f4/r06_nested_rep
- v11u404repro VS/vs04
- v11u847repro D/w12_fm
- v11u847repro D/w45_fmseq

Two lines stay, both slang's: v11u511repro CQ/cq04_param de and
r11u853repro TU/tu03_packed_fn de. The script reads a shorter list as it
is; nothing else changes.

## The death search (verifier's grid)

`gen_death.py` writes 1732 cells:
- 14 kinds of value: real, shortreal, realtime, string, event, chandle, a
  class handle, an unpacked array, an unpacked struct, a queue, an
  associative array, an enum, an unpacked tagged union, a packed tagged
  union. Each comes as a localparam constant where the type allows one, and
  as a variable.
- 77 places: the operands of the arithmetic, logical, relational, equality,
  bitwise, reduction, shift and conditional operators, `inside`, unary
  minus and not; a select base, index and indexed part select; a
  concatenation and a replication; `int'` and `signed'`; `$bits`, `$rtoi`,
  `$realtobits`, `$clog2`, `$display` and `$sformatf`.
- More places: a localparam and its `$bits`; a parameter override, a typed
  parameter override and default, and a defparam; an untyped and a typed
  port actual, and a port default; a function argument, return and default
  argument; a generate if condition and for bound; a case item and a case
  expression, `case inside`; a delay, a min:typ:max delay and an event
  control; an immediate assertion, a property and a sequence; `let` with and
  without an argument; a constant function's local and return; a procedural
  assignment, an initializer, a cont_assign and the unbased unsized `'1`
  and `'0`; a generate for of three iterations; a submodule overridden in a
  generate loop; an interface member; a struct member; an array element; a
  class member; `repeat`, `for`, `wait`, `if`; a streaming concatenation.

| | cells | runs |
|---|---|---|
| slang compiles | 957 | 1914 |
| died on the base | 6 (`'1` at real, shortreal, realtime, constant and variable forms) | 12, all std::get in emitContAssigns: this task's |
| died on the verified binary | 0 | 0 |
| Surelog gives a golden | | 1446 of the 1914 |
| verified bytes equal to the base's | | 1434: every run that did not die on the base |
| right on the base, wrong after | | 0 |

The 12 runs that died on the base were read against golden by place. At
real and realtime they differ from golden in the value of
§ realFillKeepsDef853v alone, plus the base's own localparam typespec
(real_typespec where golden writes short_real_typespec and time_typespec:
the implementer's named residue). At shortreal they differ in that typespec
alone.

## Every source that died on the base, read against golden

| source | view | verdict, verified | golden-only reached objects | ours-only reached objects |
|---|---|---|---|---|
| c13_real_unbased, UU/u1_real_ca, UU/u1_rtime_ca, G/gsub_u1_real, G/inst2_u1_real | d, e | CMP_FAIL | none | none |
| the 20 other dying UU *_ca and G cells of the implementer ('0 'x 'z at real and realtime, every literal at shortreal) | d, e | STRICT_EQUAL (gate cases of tests/probe/r11u853repro) | none | none |
| cq04_param, TU/tu03_packed_fn | d, e | exit 5, no database; Surelog rejects the source (`unexpected 'tagged'`), no golden | | |

In the first row the only difference is the four value fields of
§ realFillKeepsDef853v, where golden's value is Surelog's fault. In the
elaborated view golden also has two unreached objects (the definition's
cont_assign and its ref_obj, under weaklyReferenced).

## slang's exception (§ slangExceptionCrash853)

The backtrace of the throw in cq04_param, by gdb on the verified binary:
- `__cxa_throw`, `std::__throw_bad_variant_access`
- `slang::ast::TaggedPattern::evalImpl`, then `Pattern::eval`,
  `ConditionalExpression::evalImpl`, `ASTContext::eval`
- `ParameterSymbol::getValue`, `InstanceCacheKey::InstanceCacheKey`,
  `DiagnosticVisitor::tryApplyFromCache`, `Compilation::elaborate`
- `Compilation::getSemanticDiagnostics`, `Compilation::getAllDiagnostics`,
  `realMain`

So the throw happens before slang reports anything. The base exits 3 with
`slang-uhdm: error: std::get: wrong index for variant`. The verified binary
exits 5 with `slang-uhdm: exception: ... (in slang's compilation, before the
export)`, in both views.

How each harness reads it (code read, with the run above):
- verify_golden.py, check_probe.py, downstream_uhdm2rtlil.py: `tool_failure`
  matches exit 5 plus the `slang-uhdm: exception: ` prefix, and there is no
  database: SLANG_CRASH with the detail.
- svtests_matrix.py: exit 5 with no database is CRASH, and the agreement is
  SLANG_CRASH, ahead of everything but a run Surelog crashed on.

The source is one Surelog rejects. In the Surelog, uhdm2rtlil and probe
stages a test with no golden returns SURELOG_FAIL before slang-uhdm runs, so
such a row reads SURELOG_FAIL there. It reads SLANG_CRASH (a regression) in
the sv-tests stage, and in the census of stage one it is a death the known
list names.

Pass 160's S7 (`\W#1`) no longer throws on the pinned slang. Base and
verified both exit 0 on it, so its reading is unchanged. An exception after
slang reported errors still exits 3: the flag is set after
`reportDiagnostics`, and § toolFailureExit848's arm comes first.

The text "in slang's compilation" also covers uhdm_main.cpp's own work before
`createCompilation`: § specparamIsLocalparam562's syntax rewrites and
§ std2023Default833's diagnostic scan. An exception there is ours, but it is
read as a crash (exit 5) all the same. Only the wording would be wrong.

## The master's cell y02

`localparam real R = '1` and `= 4'b1111`, with `$rtoi` of each as a range
bound. There is no death on the base or the verified binary, and the bytes
are the same. Both are CMP_FAIL against golden:
- Golden keeps `$rtoi(R)` unfolded: a sys_func_call whose argument is the
  constant UINT:18446744073709551615 (the same widening, at a param_assign).
- Ours folds it to 1 and 15, the values slang computes.

That is a gap of the base in `$rtoi` folding and the older param_assign
value, not this task's.

## Prediction for the gate (written before it ran)

- probe: `regressions=0`, no CONVERSION or CHANGE. only-fresh = the pass's 28
  cases left under tests/probe/r11u853repro (32 less the four moved), all
  EQUAL. Evidence cells: 14 death runs, all KNOWN (l2_let_litcast e,
  y07_let_bits e, r06_nested_rep de, vs04 de, w12_fm de, w45_fmseq de,
  cq04_param de, tu03_packed_fn de). No DEATH line, no STALE line.
- surelog, uhdm2rtlil, svtests: `regressions=0`, no mover. No suite row reaches
  the site: a row that died there would read SLANG_CRASH, and no row is
  recorded so.
- content scan against control/base845: only the pass's 28 cases (ONLY_SWEEP)
  and the known noise (t07, the hdlconvertor, rggen and tnoc rows).

## Measured

The gate ran on the verified binary (verified.bin, the tree's build):
`tests/sweep.sh --corpus "probe surelog uhdm2rtlil svtests"`. Exit 0.

| stage | result |
|---|---|
| probe | `regressions=0 conversions=0 changes=0 only-fresh=28 only-committed=0`; the 28 are the pass's cases, all EQUAL |
| evidence cells | `runs=65490 deaths=14 exit5=12 exit4=244`, 64,042 runs made; 14 KNOWN, no DEATH, no STALE; 3.4 min at 6 jobs under a load of 14 |
| surelog | `regressions=0 conversions=0 changes=0 only-fresh=0 only-committed=0` |
| uhdm2rtlil | `regressions=0 conversions=0 changes=0 only-fresh=0 only-committed=0` |
| svtests | `regressions=0 conversions=0 changes=0`; TIMEOUT=1 (uvm-examples/uvm_tb_build_ss_tb, TIMEOUT in the baseline and in the control as well) |

The movers are as predicted: the 28 cases and nothing else. The census
inside the gate shares runs between byte-identical sources. Its status per
cell and view is the same as the full `--md5` census of the same binary
(no sharing), compared with `diff`.

Content scan: the master ran it against control/base845 with
strictcmp.bin, on this gate's directory.
- 74,199 pairs: 74,169 STRICT_EQUAL, 28 ONLY_SWEEP (the pass's 28 cases),
  2 RAW_STRICT_EQUAL (probe t07_nested_struct_dag16 and sv-tests tnoc, the
  known noise).
- Content moved: 28, all the pass's cases. No open row moved.

## Landing check (master, land-change 1a)

The verified patch applied on the head that holds passes 846, 843 and
851: the merge was clean, and the task's three directories are the
verifier's. The six lines of `results/known_deaths.txt` whose cells
those passes fixed are removed, as the verifier asked: the list holds
the two cells that die inside slang. The tree's build is the landing
binary. Base binary: the build of the head.

- 233 held-out cells of earlier landings (231 with a golden in the
  elaborated view): every one keeps the base's bytes in both views, and
  so do the landing cells of the six landings before this one.
- The master's cells (`landing/z01` and `z02`, written before the
  implementer's report was read). On z01 (`'1` and `'0` assigned to a
  `real`, a `shortreal` and a `realtime`) the base's export ends with
  an exception in both views. It writes a database now. By place no
  reached object is without a partner in either view: the cell differs
  from golden in the value of the two constants at `real` and
  `realtime` (golden's 64-bit all-ones, which the standard does not
  give: the bug record of this task), and in the elaborated view golden
  keeps a leftover continuous assignment per statement at the top
  instance that nothing reaches. z02 (`$rtoi` of a real localparam in
  a range) keeps the base's bytes.
- The task's own 166 cells, in both views and again as one compilation
  unit. Of the 28 gate cases the base's export ends with an exception
  on 20 that are STRICT_EQUAL now, and 8 keep their bytes. Of the
  residue cells 131 keep their bytes, the base's export ends with an
  exception on 4 that write a database now (the four cells that differ
  from golden in the wrong value only), SR/sb_sreal moves toward golden
  (elaborated view, by place: ours-only 2 -> 0, nothing lost that
  golden has), and TU/tu03_packed_fn writes no database on either
  binary (the exception inside slang: exit 3 before, exit 5 now).
- Every `dut.sv` and `dut.v` under `tools/probe` on the landing binary,
  in both views, with the census of this task (66,440 runs): no run
  ends by a signal or a timeout, 4 end by an exception, all four
  listed (the two cells of slang's packed tagged union, both views),
  no death that is not listed and no listed one that no longer dies.
- Beyond the evidence cells, on the base binary (the head): the 74,558
  gate cases under `tests/probe` in the elaborated view, which no
  stage runs: no run dies. The rows of the two suites that compile
  without UVM, with `--elabuhdm` added where the row lacks it (11,319
  runs under a cap of 5 GB): no run ends by a signal, and two sources
  end with `std::bad_alloc`: the design Tnoc, and uhdm2rtlil's
  slang_issues issue_1889, 19 lines, where UHDM's own elaboration
  step interprets a function's loop of 2^32 rounds without a bound.
  Surelog dies on the same source in the same view, in the same step
  of the library, so no golden exists there and no row of the gate
  runs it.

### The landing gate

One gate for this task and pass 850 above it, on the landing binary of
the two, all five stages, exit 0. It is the first gate whose stage one
runs the census of this task:

    probe       regressions=0 conversions=3 changes=0 only-fresh=110 only-committed=0
    evidence    runs=66510 deaths=4 (the four listed, inside slang)
    surelog     regressions=0 conversions=0 changes=0 only-fresh=0 only-committed=0
    uhdm2rtlil  regressions=0 conversions=8 changes=0 only-fresh=0 only-committed=0
    downstream  regressions=0
    svtests     regressions=0 conversions=0 changes=0

This task's part: 28 of the fresh probe cases and nothing else, as the
verifier's gate read. Content scan against the control sweep of the
head: beside the fresh cases, no row of this task moved content. The 11
rows that moved are pass 850's. Eight sv-tests rows differ by path
only, as in every scan. No row reads SLANG_CRASH.
