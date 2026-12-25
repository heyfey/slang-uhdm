# Pass 835, verifier (v11u835repro)

Base: the pushed head dada99edf1 (passes up to 830) with the implementer's
patch moved on by `git apply -3`. Pins: slang v12.3, Surelog and UHDM v2.3.
Direction in every diff: LHS, `-`, golden = Surelog; RHS, `+` = ours.

## Verdict

| law | verdict | what changed |
|---|---|---|
| `§ unitReadValueRoundTrip835` | ACCEPT-WITH-FIX | three fixes: `§ wideSourceKeepsRef835v` (a source wider than 64 bits), `§ unitOpSourceAbstains835v` (a non-literal initializer), `§ paramHopRenders835v` (the localparam's decompile) |
| `§ rangeQueryBoundCopy835` | ACCEPT-WITH-FIX | one fix: `§ rqScopedNameKeeps835v` (a `pk::v` argument) |
| `§ constAdjustAtTarget835` | ACCEPT-WITH-FIX | two fixes: `§ adjustInvalidValueKeeps835v` (x/z first digit, the adjust reads no value), `§ initSharedByWholeRead835v` (an integer-atom variable read whole by a cont_assign) |

Every fix is a `fixOn(835, "R11V835_<X>_OFF")` switch: INVALID, WIDESRC,
PARAMHOP, RQSCOPED, INITREAD, UNITLIT. With every switch set (implementer's
and verifier's, or `R11U835_OFF=1`) the verified binary gives the base's bytes;
with the verifier's switches set (or `R11V835_OFF=1`) it gives the
implementer's (rebased) bytes. Measured on 326 cells (the pass's 81, the
verifier's 245) x 4 flag sets (default, `--elabuhdm`, `--single-unit`, both):
1304 of 1304 identical each way; exit status 0 on all but one cell slang
rejects (`M3/t14_enum`, an enum initialized by an integer: illegal, exit 3 on
every binary).

## 1. The merge and the target rows

The tree's build after the merge equals rebased.bin (md5 80c18cd8...). The
pass's 81 cells (tests/probe/r11u835repro and tools/probe/r11u835repro),
both views, base against rebased: the 40 LAW cases read STRICT_EQUAL in both
views (30 convert, 10 partners equal on the base too); the residue verdicts as
the implementer wrote, with one exception of wording: Q/q04, Q/q08, R/q03 and
R/c01 read STRICT_EQUAL by the gate's chain on the pass (they stay residues for
an object key, see 3).

The 53 target tests (106 rows), each on its own command line from the control
sweep's `cmds.txt` against the cached golden, both modes: base 0 equal; rebased
and verified 94 STRICT_EQUAL (the 40 number_test, the four
arrays-packed-quering-functions, array_queries, issue_93, issue_2691, both
modes); array_queries_multi_dim STRICT_NOTEQUAL `type` both modes; issue_604,
issue_38, issue_1169, issue_972, localparam_logic CMP_FAIL both modes. The
verified binary writes the rebased binary's bytes on all 106 rows. Exit status
of our binary and uhdm-dump 0 on every row.

## 2. Generality

### The shared step in the exporter

- adjustSize: `srlgAdjustSize` (ParamEmit.cpp) is the shared model and both
  constant laws call it: the adjust is not written again. The typespec
  classification that feeds it is: `srlgTsKOf835` is line for line the
  classification already inline in `adjustCopiedParamConst64` (elabCaPortParamPaCopy64) and in `clsParam8`; `adjustConstAtTarget835`
  re-parses the constant where `srlgEncFromConst` exists (it differs only in
  allowing an unsized HEX/OCT and excluding INT). The var-init half sits beside
  the bare-decimal arm (varInitUintMask414, the UINT arm of the same adjust,
  written inline), so a variable initializer's adjustSize is written twice at
  one site. The type-parameter abstention leaves golden's rule (adjust at the
  parameter's DEFAULT type) where tpVarInitSizedByDefault424 already finds
  that default for the bare-decimal arm.
- The shared model lacked one arm of Surelog's adjustSize: when
  `ExprEval::get_value` finds no value (a BIN/HEX/OCT wider than 64 bits, or
  whose digits do not begin with a digit of the base) adjustSize changes
  nothing. `§ adjustInvalidValueKeeps835v` asks that before both new callers of
  srlgAdjustSize (the older callers are left as they are).
- The Value round trip: no shared function existed; earlier arms model it
  inline (the override encoder ovEnc8, ovStructActualOwnEnc62, the
  param-hop comments of ParamEmit 17825-17860). `unitReadValueRoundTrip835`
  is generic in its body (a constant and a target), only its two call sites are
  `$unit`-specific. The rule is now written a further time, as a function.
- The range bound copy: `rangeQueryBoundLit835` is new; rangeQueryFoldUnconverted164
  and pass 173's arm fold the same queries to a value only.

### The held-out grid

`gen/gen.py` and `gen/gen2.py` (the verifier's sources, written without the
target tests) give 245 cells: M1 (63, the round trip: place of the declaration,
16 types, 13 literal forms, 26 read sites), M2 (54, range queries: 4 functions x
desc/asc/dim argument, 17 declaration forms, 16 read sites), M3 (71, the
adjust: 16 variable types, 15 literal forms, 14 places, 26 read-half cells), N
(21, x/z first digits), W (6, wide sources), L (12, localparam widths), P (5,
place of the queried variable), S (11, the shared initializer). Both views.
Judged by the dump lines the pass changes (against golden at the same place)
and by `tools/probe/v11u828repro/bin/placed.py`.

On the verified binary: 226 of 490 cell-views convert (CMP_FAIL to
STRICT_EQUAL), 24 more move toward golden with every changed line golden's,
0 right before and wrong after, 0 objects added past golden by place, 0
removed objects golden has. Before the fixes (rebased binary) 12 cell-views
went right to wrong (N v01 v03 v05 v07 v08 v09, both views, and M3/l12) and
10 more moved a wrong field to another wrong value (M1 b10, M2 d21, M3 k03, S
s01 s04 s05 s06 s09, L l02 l03 l04 decompile).

Coverage per law on the verifier's grid, parse view (cells where golden shows the law's rule; reached by the law; gaps):

| law | golden shows the rule | law reaches | gaps (golden same rule, law leaves the base) |
|---|---|---|---|
| unitReadValueRoundTrip835 | 58 | 47 | 11: pk::P, import (the implementer's u03), enum, packed struct, concat Lhs, implicit-net Lhs, generate-if, generate-for, net declaration assignment, int localparam of a BIN x, an operation initializer (c13, by the verifier's UNITLIT) |
| rangeQueryBoundCopy835 | 44 | 38 | 6 (+2 of the implementer's): expression bound, based-literal bound, size-style unpacked dimension, port connection, concat Lhs, select Lhs, and the implementer's typedef'd variable and parameter dimension argument |
| constAdjustAtTarget835 | 57 | 42 | 15: reg vector, interface variable, generate-if, generate-for, net with initializer, packed struct, 65-bit vector, unsized BIN, signed HEX, and the shared initializer (the verifier's INITREAD: s01 s04 s05 s06 s09, k03); plus the implementer's type-parameter variables v13/v14 |

The implementer's 21 abstentions: 9 are boundaries of golden (golden does
something else: U/a04 real Lhs size 64, U/u07 module parameter copies its
param_assign, Q/q06 parameter bound INT, Q/q07 `$size`, K/k06 select Lhs
another arm, K/k07 negative INT, K/k11 byte keeps the reference, U/a01 and
U/a02 reduce-or-keep of another arm), 8 are gaps (U/u03 import, U/a03 untyped
unsized, Q/q15 typedef, Q/q16 parameter dimension, K/k08 generate block, V/v13
and V/v14 type parameter, K/k10 the shared initializer), and 4 are not
abstentions at all: the law reaches Q/q04, Q/q08, R/q03 and R/c01 and they read
STRICT_EQUAL (kept as residues for the shared-object key, 3).

### Fixes (pairs in CLAUSES)

- `§ adjustInvalidValueKeeps835v`: N/v10 against v01, v02 against v01, v04
  against v03, v06 against v05, v12 against v07, M3/l04 against v09, M3/t03
  against v08.
- `§ wideSourceKeepsRef835v`: W/w01 (64 bits, folds) against W/w02 (65 bits,
  golden keeps the ref_obj; the base's constant stays, residue).
- `§ paramHopRenders835v`: L/l01 against l02 (`4'hA5`) and l03 (`16'hA5`);
  the L cells stay CMP_FAIL at the typespec of the folded localparam (the
  implementer's M8, another mechanism).
- `§ rqScopedNameKeeps835v`: P/p03 (import, golden folds) against P/p02
  (`pk::arr`, golden keeps the sys_func_call).
- `§ initSharedByWholeRead835v`: S/s02 (read in an expression) and S/s11
  (logic [31:0]) against S/s01 (int read whole: golden's initializer is the
  cont_assign's Rhs, size 4).
- `§ unitOpSourceAbstains835v`: residue tools/probe/v11u274repro/cases/VU/vu05_unit
  (`localparam logic [7:0] UB = ~8'h0F`: our param_assign INT:240, golden
  UINT:240; the base's read UINT:240 was right and the round trip turned it
  INT) and the four v11u552repro C/c_struct_pat_* cells (struct pattern).
  Cost: 11 neighbour cells the rebased binary moved toward golden keep the base
  (r11u636 U/u03 u07, r11u798 B/b05_repl, v11u552 c_concat_lplv4
  c_neg_unsized c_sg_lplv4, v11u636 U/u24, v11u799 G/g14 K/k06 landing/z01,
  M1/c13).

## 3. Objects by place

placed.py (golden, base, pass dumps; reached part): 0 objects the pass adds
past golden and 0 removed that golden has, on every cell of the pass, of the
verifier's grid, and on the 106 target rows, except the shared-bound cells:
an implicit-net Lhs of a range query (Q/q04, v11u164 RQ/r06, r11u173 rq/q02,
and the probe conversions r11u164 RQ/q07, v11u164 RQ/r13) where golden's Rhs
IS the range's bound object (printed once in full) and ours a distinct object
with the same fields; the base had a distinct object there too (with other
fields), so by place it is the base's object with golden's fields, 1 per cell.

## 4. The neighbours

tools/probe cells whose source holds a `$unit` parameter, a range query or a
variable with a literal initializer: 986 of 30,996, both views, base against
verified: 45 move (beside the pass's own); each read against its own golden
(cached by the cell runner): 35 to STRICT_EQUAL, 1 to STRICT_NOTEQUAL endcol
(toward), 7 toward with CMP_FAIL kept, 2 the shared-bound residue (3); 0 right
before and wrong after; exit status equal on all 1972 runs. The tests/probe
cases of every pass are the gate's probe stage and the content scan (6).

## 5. The master's held-out cells

| cell | view | base | verified | reached dump lines vs golden |
|---|---|---|---|---|
| y01 | parse / elab | CMP_FAIL | CMP_FAIL | 51 -> 21 (both) |
| y02 | parse / elab | CMP_FAIL | CMP_FAIL | 18 -> 10 (both) |
| y03 | parse / elab | CMP_FAIL | STRICT_EQUAL | 6 -> 0 |

(Whole dumps: y01 361 -> 331, y02 56 -> 48, as the master read.) What stays,
object by object: y01, the operand order of `{U_VEC, U_BYTE}` in a localparam
(golden `vpiReordered:1`, another mechanism) and the span of `-4'sd3` (golden
ends at the sign, another mechanism); the rest is the unreached tail. y02, the
`$left(dn)` of a localparam and the `$low(dn)` of the generate-for init keep
their sys_func_call in golden with the argument bound (`vpiActual`), ours
without the binding (another mechanism). None of the three steps of this pass
remains at a site of y01 or y02.

## 6. The gate

Prediction (written before it ran): probe `regressions=0`, conversions 3
(r11u164repro RQ/q07_high_var, v11u164repro RQ/r04_high_dim2, r13_var_implicit),
only-fresh 120 (40 of r11u835repro, 80 of v11u835repro), all EQUAL;
uhdm2rtlil `regressions=0 conversions=94` (the 47 tests above, both modes),
changes 2 (array_queries_multi_dim to STRICT_NOTEQUAL, both modes); surelog and
svtests no status change. Content scan: no row outside the targets moves.

Measured (`tests/sweep.sh --corpus "probe surelog uhdm2rtlil svtests"` on
the frozen verified binary, exit 0; golden cache 10120 of 10125 served):

- probe: EQUAL=70427 NOT_EQUAL=327 SLANG_FAIL=3 STRICT_NOTEQUAL=2043;
  `regressions=0 conversions=3 changes=0 only-fresh=120 only-committed=0`;
  the three conversions are the predicted ones, the 120 fresh cases all EQUAL.
- surelog: `regressions=0 conversions=0 changes=0 only-fresh=0 only-committed=0`.
- uhdm2rtlil: `regressions=0 conversions=94 changes=2 only-fresh=0 only-committed=0`;
  the 94 are the 47 tests of 1 in both modes, the 2 changes are
  array_queries_multi_dim CMP_NOTEQUAL to STRICT_NOTEQUAL `type`, both modes.
- svtests: EQUAL=1952 of 2346; `regressions=0 conversions=0 changes=0`.

As predicted, row for row.

Content scan (our databases against the control sweep of the base): 72901
pairs differ in bytes; 72680 STRICT_EQUAL; 2 RAW_STRICT_EQUAL
(r11u123canon t07_nested_struct_dag16, sv-tests tnoc: ids only); 120
ONLY_SWEEP, the fresh cases of r11u835repro and v11u835repro; 99 NOT_EQUAL:
the 3 probe conversions, and in uhdm2rtlil 48 tests x 2 modes, the 47
converted and array_queries_multi_dim (toward golden: its one remaining
difference is the `type` field). No other row moves.

## No Surelog bug

None found: every boundary above is Surelog's own code read on golden
(CompileHelper::adjustSize's invalid-value exit, CompileHelper.cpp:4539 and
UHDM ExprEval::get_value; the collectParams Value hop).

## Landing check (master, land-change 1a)

The verified patch applied on the head with pass 836 as verified (the two
passes were verified on one base and both edit src/ModuleEmit.cpp and
include/UhdmExporter.h; the merge was clean, and the lines this pass adds
to each source are exactly the verifier's). The tree's build is the
landing binary. Base binary: the build with pass 836 and without this
pass.

- The pass's own 209 single-file cells (120 gate cases and 89 evidence
  cells), each in four views (parse and elaborated, with and without
  `--single-unit`). Gate cases: 103 were not equal on the base and read
  STRICT_EQUAL, 17 were equal and keep their bytes. Evidence cells: 5
  more reach STRICT_EQUAL, 16 move and stay not equal, 68 keep the
  base's bytes (parse view. The elaborated view: 5, 16 and 68). No run
  of the landing binary dies.
- By reached keys, on 418 cell-views: 84 are nearer to golden than on
  the base, 334 at the same distance, none further.
- By place (`tools/probe/v11u828repro/bin/placed.py`), on the 14
  cell-views where the coarse listing counts a key above golden and the
  base: no object is added where golden holds none and none golden holds
  is removed. The keys are a range and a typespec that stand at golden's
  places after the pass and stood elsewhere before.
- 199 held-out cells of earlier landings (197 with a database in the
  elaborated view, as on the base): 198 keep the base's bytes in both
  views. One moves toward golden: parameters of the compilation unit
  whose range bounds name other such parameters, read in two instances
  and the top (by place one object of ours that golden lacks goes, none
  is added).
- The three cells written for this pass before the verifier's report:
  `landing/z03` (variables with a literal initializer of another width
  or base, never-written variables that are read) was not equal and
  reads STRICT_EQUAL in both views. `landing/z01` (parameters of the
  compilation unit, a package and the module, of several types and
  literal forms, read into targets of other widths) and `landing/z02`
  (array queries with and without the dimension argument, on packed and
  unpacked dimensions) move toward golden and stay not equal: what
  stands is the operand order of a concatenation of two parameters, the
  end column of a negative sized literal, and the binding of a query's
  argument (the verifier's reading: other mechanisms).
- Cells right before and wrong after: 0.

### The landing gate

One full gate ran for pass 836 and this pass together, on the build of
the tree that holds both (the two passes were verified on the same base,
each with its own gate of every stage but the downstream one). It exits
0:

- probe: `regressions=0 conversions=3 changes=0 only-fresh=273
  only-committed=0`. The 3 conversions are this pass's (three cases of
  pass 164 on an array query), and 120 of the fresh cases, all EQUAL.
  The other 153 are pass 836's.
- surelog: `regressions=0 conversions=0 changes=0 only-fresh=0
  only-committed=0`, the csv byte-equal to the baseline.
- uhdm2rtlil: `regressions=0 conversions=126 changes=2 only-fresh=0
  only-committed=0`. 94 conversions are this pass's (47 tests in both
  modes) and the 2 changes (one test from CMP_NOTEQUAL to
  STRICT_NOTEQUAL in both modes): the rows the verifier's gate moved,
  read the same here.
- downstream: `regressions=0`. 12 of this pass's tests go from
  EQUIVALENT to IDENTICAL.
- svtests: `regressions=0 conversions=0 changes=0`, the csv byte-equal
  to the baseline.

The content scan against the sweep of the base lists 159 rows whose
bytes moved and the 273 fresh cases: exactly the union of the rows the
two verifiers' scans list (99 for this pass: the 3 probe conversions and
48 tests of uhdm2rtlil in both modes).

This commit promotes the rows this pass earned, on top of the rows pass
836 promoted.
