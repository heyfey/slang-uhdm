# Pass 597, verifier (v11u597repro)

Direction everywhere: LHS, `-`, golden = Surelog v1.94; RHS, `+` = ours.
Binaries: pristine = the base; law = the implementer's patch (md5 equal to
the implementer's own frozen binary); verified = law + the fix below.

## Verdict

**§ ctrlParentedEarlyLifetime597: ACCEPT-WITH-FIX.**

The mechanism holds on every held-out statement, scope and subroutine
kind. The flag the law sets went through the placement that
§ blockDeclAutomaticIsWrittenKw80 uses for a written `automatic`, and that
placement is wrong for one shape: a queue, dynamic or associative local
whose shape comes from a typedef (`q_t t;`). Golden writes the flag on the
array_var there (compileVariable's result, CompileStmt.cpp:1331). The law
wrote it on our element int_var, an object golden does not have. That was
11 cells of the held-out grid. Fixed under `R11V597_TDARRFLAG_OFF`.

## Fix: R11V597_TDARRFLAG_OFF

The site is src/StmtEmit.cpp, at the block-local site of the law. When the
flag comes from this law and the declarator has no dimension of its own,
the queue/dynamic factory and the associative factory write the flag on
the array_var instead of the element. Only the flag this law sets moves. A
written `automatic` and § subroutineLifetimeLocal494 keep their element
placement, so their bytes do not change (abstention, residue P/w494_*,
P/b494_*). Golden flags the array_var in those cells too: that gap belongs
to those older laws.

Pairs (golden: flag on the array_var / flag on the element):
- queue: residue/F/f01_if_td_q / cases/F/f02_if_anon_q
- dynamic: residue/F/f03_if_td_dyn / cases/F/f04_if_anon_dyn
- associative: residue/F/f05_if_td_as / cases/F/f06_if_anon_as

The typedef'd cells stay not equal on another object, already wrong in
pristine: our element int_var plus an anonymous array_typespec, where golden
has one array_var typed by `q_t`.

## Held-out grid (tools/probe/v11u597repro/flags.py, run_grid.sh)

Each cell is judged by vpiAutomatic on every variable object in every view
(the definition listing, the elaborated instance, ref_var and array
element), on golden, pristine, law and verified. The grid was built from
the construct's axes, not from the implementer's cases. 148 cells.

| axis | cells | golden flags a local pristine lacks | law reproduces | verified reproduces | flags the law adds that golden lacks | after fix |
|---|---|---|---|---|---|---|
| A statements (unique/priority if, else-if arms, case/casez/casex/case inside/randcase, @ in if and while, fork join/join_any/join_none, assert/assume/cover action and else, begin in begin, named, return, disable, wait fork, for in if, if in foreach/case, case in if, delay in while, wait in if, do in repeat, forever-fork, while-fork-while, three levels, repeat in for) | 36 | 23 | 23 | 23 | 0 | 0 |
| Z one pair per stopping kind under a passing `if` (while / for / foreach / case / #1 / @ / wait / repeat / forever) | 9 | 4 | 4 | 4 | 0 | 0 |
| B locals (for-init in if and at top, foreach var, two declarators, initializer, var, const, written automatic, `var t`; 40 data types: integer byte shortint bit/bit vec logic vec, packed 2-D, unpacked 1-D/2-D, queue, dyn, assoc[string]/[int], string, real, realtime, shortreal, time, struct/union packed/unpacked, enum, typedefs of int/logic vec/struct/union/enum/fixed array/string, int_t queue, class handle, event, chandle, type parameter, queue of struct, array of struct) | 49 | 44 | 44 (6 typed*) | 44 (6 typed*) | 0 | 0 |
| C where (static task/function, package task, interface instantiated/not, program, generate, $unit, class virtual/static/task/new/extern out-of-body automatic/plain virtual/static/pure-virtual impl, module/program/interface automatic headers with function or initial/always, DPI export, parameterized module twice) | 27 | 12 | 11 | 11 | 0 | 0 |
| F typedef'd queue/dyn/assoc against anonymous (if, while, for, static) | 9 | 7 | 3 | 7 | 4 | 0 |
| P typedef'd queue/dyn/assoc: law cells, package typedef, typedef of typedef, `q_t t[2]`, written automatic, § 494 begin | 18 | 18 | 3 (law cells 12) | 11 (law cells 12/12, 1 typed*) | 8 | 0 |

\* typed: the flag sits on golden's object, but the object's type differs
in both pristine and ours. Golden writes a `logic_var` for an anonymous
enum, struct, union or realtime block local, ours an enum_var /
struct_var / union_var / real_var. For `q_t t[2]`, golden writes an
array_var and ours a logic_var. The flag itself agrees.

Golden flags ours still lacks, by cell:
- C/c22_dpi_export (abstention): with `export "DPI-C" function f;`, our
  function loses its own `vpiAutomatic` (golden keeps it). The walk reads
  our task_func, so the local stays static. The first difference is the
  function's flag, not this law's.
- P/w494_*, P/b494_* (6): written `automatic` and § 494 cells place the flag
  on the element where golden flags the array_var. These are older laws'
  cells: pristine and verified write the same bytes there.

The implementer's own 60 cells were rerun with the law binary: the 59
cases read EQUAL, and s05 is unchanged. The verified binary writes the
same bytes as the law binary on all of them.

Notes from the grid:
- Golden stays static under `module automatic`, `program automatic` and
  `interface automatic` headers, for a plain function and for an
  `initial`/`always` with no subroutine (C/c16-c18, c20, c21, c24). Only a
  written `automatic` subroutine flags (c19). Pair c19/c18.
- Class methods: golden leaves block locals static under `virtual function
  automatic`, `static function automatic`, the pure-virtual implementation
  written `automatic` and `new` (c09, c10, c27, c12). A `task automatic`
  method and an out-of-body `function automatic C::f` flag (c11, c14c).
  Ours writes the same flags on all of them: the walk reads our task_func,
  whose flag equals golden's there.
- For-init variables and foreach variables stay static in golden and ours
  (b01-b04, a20, a33).
- A14: Surelog binds `if (c) assert (x) begin..end else begin..end`'s else
  to the `if`, slang to the assert. That structure difference was already in
  pristine. The local carries the flag on both sides. Disambiguated cell
  a14b is EQUAL.
- slang rejects a deferred assertion whose action is a block, so that cell
  was dropped as out of scope.

Clause table: the implementer's 15 B lines stand (pairs rerun: the golden
side as stated). The verifier added 10 B lines and 2 A lines
(tools/probe/r11u597repro/CLAUSES): one pair per stopping kind under a
passing `if`, the module-automatic header, automatic against static task,
the fix's three pairs, the DPI abstention and the fix's abstention.

## Switch identity (190 inputs: 138 held-out cells at the time, the implementer's 59 cases and its residue)

| binary + switch | against | same / total |
|---|---|---|
| verified, R11U597_OFF=1 | pristine | 190/190 |
| verified, R11U597_CTRLCHAIN_OFF=1 | pristine | 190/190 |
| verified, R11V597_OFF=1 | law | 190/190 |
| verified, R11V597_TDARRFLAG_OFF=1 | law | 190/190 |
| verified, R11U494_SUBLIFE_OFF=1 | pristine, R11U494_SUBLIFE_OFF=1 | 190/190 |

With pass 494's switch alone off, the verified binary writes what the base
writes with that switch off (163 of the 190 differ from the base with 494
on). The law does not fire without 494.

## Scan of the committed probe set (pristine against verified)

check_probe.py over the whole probe tree with the pristine and the
verified binary (40912 cases; 40744 committed cases outside the two 597
directories compared by md5):

- 38 committed databases change; the other 40706 are byte-identical.
- 65 variable objects change their vpiAutomatic count, and all 65 move
  TOWARD golden (golden's count reached on each). No flag is added that
  golden lacks.
- Verdicts: 37 NOT_EQUAL -> EQUAL (the implementer's 36 targets and
  r10v122repro/q3scope), no other move. One changed case stays not equal:
  r10rgg8repro/cells/a_intret (`logic_var m.f.b` gets golden's flag; its
  next difference is a decompile value, as before).
- Pristine: EQUAL 37370. Verified: EQUAL 37516 (+37 conversions, +109
  new verifier and implementer cases that pristine did not read equal).

## Predicted movers (written before the gate)

- probe: regressions=0; conversions = the implementer's 37 (36 targets
  and r10v122repro/q3scope); only-fresh = 59 (implementer) + 108 (verifier).
  r10rgg8repro/cells/a_intret moves bytes (toward golden), verdict unchanged.
  The fix changes no committed case's verdict.
- surelog: regressions=0, conversions=0. Rggen (default, testflags) moves
  bytes and stays CMP_NOTEQUAL.
- uhdm2rtlil: regressions=0, no mover, no byte change predicted.
- svtests: regressions=0; conversions=1,
  generated/basejump/bsg_test_BaseJumpSTL_bsg_nonsynth_modular_inverse.sv.
  generated/rggen/rggen.sv moves bytes and stays DIFFERENT.

## Gate (verified binary, stages probe surelog uhdm2rtlil svtests)

`tests/sweep.sh --corpus "probe surelog uhdm2rtlil svtests"` on the
frozen verified binary: exit 0.

    probe:      regressions=0 conversions=37 changes=0 only-fresh=167 only-committed=0
    surelog:    regressions=0 conversions=0 changes=0 only-fresh=0 only-committed=0
    uhdm2rtlil: regressions=0 conversions=0 changes=0 only-fresh=0 only-committed=0
    svtests:    regressions=0 conversions=1 changes=0

Predicted against observed: equal. The probe conversions are the 36 targets
and r10v122repro/q3scope; only-fresh 167 = 59 + 108. The sv-tests
conversion is generated/basejump/bsg_test_BaseJumpSTL_bsg_nonsynth_modular_inverse.sv
(DIFFERENT -> EQUAL). Each remaining TIMEOUT (Google testflags, sv-tests
uvm_tb_build_ss_tb) is a row the baseline records as TIMEOUT.

Rows whose bytes moved with the verdict unchanged, read against golden:
Rggen default and sv-tests generated/rggen/rggen.sv. On both, every
variable object's vpiAutomatic equals golden's (begin_addrss,
end_address). No uhdm2rtlil database moved: the law's trace scan found no
uhdm2rtlil row, and the stage reports no mover.

## Residues (tools/probe/v11u597repro/residue)

Ranked by relevance to this law:
1. F/f01, f03, f05, f07; P/i597_*, n597_*, x_pkgq, x_tdtd: typedef'd
   queue/dyn/assoc. The flag is now right. The first difference is our
   extra element int_var and the anonymous array_typespec, where golden has
   one array_var typed by the typedef.
2. P/w494_*, P/b494_*: the same placement in older laws' cells (written
   `automatic`, § 494): the flag is on our element, golden flags the array_var.
3. C/c22_dpi_export: our function drops `vpiAutomatic` under `export "DPI-C"`.
4. P/x_q2, B/bt_enum, bt_realtime, bt_spacked, bt_sunpacked, bt_upacked,
   bt_uunpacked: variable class (golden logic_var / array_var, ours
   enum/real/struct/union/logic_var); the flag agrees.
5. Already wrong in pristine, not lifetime: B/bt_td_int, bt_td_logicvec,
   bt_td_string, bt_td_q_elem (the typedef's listing typespec), bt_param_type
   (the typespec location of a type parameter), b08_const
   (`vpiConstantVariable` missing), b10_var_noType (strict only), C/c06
   (program variable as logic_net), c07 (generate-block task call read as
   func_call by golden), c14c (out-of-body method reference binding, as
   r11u597 s05), c20 (program automatic initial local listing),
   A/a14 (dangling-else structure), F/f08, f09 (typedef'd queue structure,
   no flag involved).

## Landing check (master, land-change 1a)

The patch was rebased on passes 595, 592 and 596; it applies without a
conflict.

The judge reads every object that carries `vpiAutomatic` in golden v1.94,
in the base binary (the head) and in the landing binary, object by object.

Pairs rerun:

| pair | flags in golden | base | landing binary |
|---|---|---|---|
| K/k01_if / K/k02_for_as_if | 3 / 2 | 2 / 2 | 3 / 2 |
| K/k03_while / K/k12_foreach | 3 / 3 | 2 / 3 | 3 / 3 |
| K/k07_forever / K/k13_delay | 3 / 2 | 2 / 2 | 3 / 2 |
| L/l01_func_auto / L/l02_func_plain | 3 / 0 | 2 / 0 | 3 / 0 |
| L/l01_func_auto / L/l06_written_static | 3 / 2 | 2 / 2 | 3 / 2 |
| L/l08_class_method_auto / L/l07_class_method | 3 / 0 | 2 / 0 | 3 / 0 |
| residue/F/f01_if_td_q / F/f02_if_anon_q (the fix) | 3 / 3 | 2 / 2 | 3 / 3, each on golden's object |
| residue/F/f05_if_td_as / F/f06_if_anon_as (the fix) | 3 / 3 | 2 / 2 | 3 / 3, each on golden's object |

Every flag the landing binary adds is on an object golden flags; the
other side of each pair keeps the base's bytes.

Held-out cells (cases/landing, 24) on the axis the grids varied least,
how the local is used and how often it is seen: the same name in both
arms; a local that shadows a formal and one that shadows a module
variable; reads in deeper blocks, in a `for` and in an `if`; a `begin`
in a `begin`; a subroutine-scope local beside; two callers and two
instances; a package function with two importers; recursion; a `while`
in a `for` (stopped) beside an `if` after it (passed); an `if` in a
`case` in an `if`; three initializers; labelled blocks with end labels;
a `forever` in an `if` in a task; the arms of an else-if chain with an
int, a struct and a vector; a plain function with a written `automatic`
local and an unwritten one; an interface function called through the
instance; a class method written `automatic` beside one that is not; a
function in a `for` generate; a `do-while` with an `if` inside; an
`always_comb` with no subroutine; an `if` without `begin` over a
`while`; a `$unit` function with two callers; a program's task with a
`const` and two declarators.

| result | cells |
|---|---|
| base not equal, landing binary STRICT_EQUAL | 20 |
| STRICT_EQUAL on both, the base's bytes (u16 a plain function, u21 no subroutine) | 2 |
| not equal on both, closer (u19 generate, u24 program) | 2 |

34 flags are added in the 24 cells; each is on an object golden flags,
and no flag golden has is missing after the law.

### The landing gate

Exit 0, `regressions=0` in the five stages; the movers are the verifier's:
probe 37 conversions (the 36 targets and r10v122repro/q3scope) and 167
new cases, all EQUAL; sv-tests
generated/basejump/bsg_test_BaseJumpSTL_bsg_nonsynth_modular_inverse.sv
to EQUAL. No Surelog-suite, uhdm2rtlil or downstream verdict moves.

Bytes against the control sweep: in the Surelog suite only Rggen (both
modes; it stays not equal at a `'0` constant golden sizes by its target),
no uhdm2rtlil and no downstream database.

### Correction to the landing commit's message

The message of the landing commit says that "a delay or event control,
`wait` and a fork still stop" the walk. That sentence is wrong in two
kinds; the clause table is right. What golden shows: `for`, `foreach`,
`case`, a delay control and `wait` stop the walk (pairs K/k12, K/k13,
K/k14, Z/z01 to z07); an event control passes, as it already did in
§ subroutineLifetimeLocal494's walk (pair Z/z06_if_evctl against the
delay control), and so does a fork arm (the implementer's grid: a fork
arm under a `while` carries the flag).
