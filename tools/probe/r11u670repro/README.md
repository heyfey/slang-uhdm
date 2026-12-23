# r11u670repro: pass 670

Implementer pass on eight suite targets, base 66ff7d707. Six laws:

| Law | Switch | Site |
|---|---|---|
| § timeBitsRoot64_670 | `R11U670_TIMEBITS_OFF` | src/ExprEmit.cpp `srlgBitsRootWidth95`, `bitsRootWidth95Applies`, the leg-3 arm of genCaConstRhsWhole433 |
| § unitOobBodyBindsAsUnitSub670 | `R11U670_UNITOOBEAGER_OFF` | src/ExprEmit.cpp bind gate (beside unitSubCondWindowBinds542); src/TaskFuncEmit.cpp body flag and the unitOobBodyArgRefUnbound432 walk; state in src/law/LawState.h |
| § blockImportOnModule670 | `R11U670_BLKIMPORT_OFF` | uhdm_main.cpp, a syntax rewrite before compilation (with a trial compile, as pass 527 does) |
| § replicationSelectIsReplication670 | `R11U670_REPSEL_OFF` | src/ExprEmit.cpp ElementSelect and RangeSelect arms; src/TypeEmit.cpp `emitSyntaxExpr` select arm; src/EmitHelpers.h `containsOperation` |
| § unpackedPatternNoRangeStamp670 | `R11U670_UNPPATOV_OFF` | src/ParamEmit.cpp, the range-derived override stamp |
| § widePatternFoldBinary670 | `R11U670_WIDEPATBIN_OFF` | src/ModuleEmit.cpp, the folded assignment-pattern cont_assign |

`R11U670_OFF=1` switches all six off. Clauses and their cases: `CLAUSES`.
Cases equal in both modes: tests/probe/r11u670repro/cases (143, with LAW
files). Residues: tools/probe/r11u670repro/cases.

## Table by cause, the eight targets (both modes)

The direction is golden (Surelog) against ours.

| Target | Mode | Cause | Law | Result |
|---|---|---|---|---|
| BitsTimeReal | d, t | `$bits` of a `time` or `realtime` name: golden folds it to UINT:64 (UHDM ExprEval size 64 since v1.93); ours kept the call (the "keep" that pass 95 measured on v1.87) | § timeBitsRoot64_670 | STRICT_EQUAL d, t |
| QueueSliceVarBound | d | the design listing of a `$unit` class's out-of-body function binds a local or formal in a statement condition and in an increment/decrement operand, as a `$unit` function does; law 432's walk stripped every actual | § unitOobBodyBindsAsUnitSub670 | STRICT_EQUAL d (t was equal) |
| BlockPackageImport | d, t | an import in a begin block of an initial is listed as a module-scope import | § blockImportOnModule670 | STRICT_EQUAL d, t |
| SelectOnConcat | d, t | `{2{c}}[11:8]` is the replication operation alone; ours wrote no Rhs and exited 4 | § replicationSelectIsReplication670 | STRICT_EQUAL d, t |
| func_param_table_wrapper_override | d, t | (1) ours stamps vpiOverriden on `RC`, an unpacked parameter valued by a pattern; golden does not | § unpackedPatternNoRangeStamp670 | fixed |
| | | (2) golden keeps the element range `W-1` unreduced in the instance pattern's typespec (fails on the base without any override: OV/o02) | none: residue | open |
| yosys_issue_6120_default_assignment_pattern | d, t | (1) a folded packed pattern wider than 64 bits: golden `72'b...`, BIN, vpiConstType 3; ours `'d` with a value cut to 64 bits | § widePatternFoldBinary670 | fixed |
| | | (2) the elaborated `assign m = '{default: X}` onto an unpacked array: golden keeps the tagged pattern, ours writes a constant (DP c01-c05) | none: residue | open |
| | | (3) the module variable `logic [1:0][7:0] ini = '{default: 8'hA5}`: ours has no vpiExpr in the definition view (DP i01, i04); this is now the first divergence | none: residue | open |
| genscope_comb_arrays | d, t | in a generate scope's process, a whole-name reference binds to the first top-level Lhs bit_select of that name (GA a01, a04-a07; module level equal, a02) | none: residue (rule not decoded) | open |
| yosys_issue_4318_package_param_cross_ref | d, t | three function-call folds (a package function body that folds to a constant; the elaborated fold typed by the return typespec; `test2::test2()` INT:5) | none: residue (passes 632, 645 left it too) | open |

Four tests, seven rows, are strictly equal on the final binary: BitsTimeReal
d and t, BlockPackageImport d and t, SelectOnConcat d and t,
QueueSliceVarBound d (each reread on the row's own command line against the
cached golden).

## The laws

**§ timeBitsRoot64_670.** `srlgBitsRootWidth95` answers 64 per element for a
root declared `time` or `realtime`. A select into a `time` scalar answers 64
(a time_typespec has no range to strip), directly or through an unpacked
dimension. A qualified package name (`$bits(p::t)`) keeps the call (golden
b11; the bare name after `import p::*` folds, b18). In a generate scope the
call stays kept, as for every other name (genBodyBitsOuterNameKeeps429;
b21). In an elaborated generate scope with a select Lhs, our folded constant
takes the cont_assign as parent: the base built that parented constant in
leg 4 of genCaConstRhsWhole433 (golden b16 parents it).

**§ unitOobBodyBindsAsUnitSub670.** While the design listing's body of a
`$unit` class's out-of-body function is emitted, a reference in law 542's
condition window or an increment/decrement operand is recorded. The law 432 walk
keeps those actuals. Every QB cell equals its `$unit` free-function twin in QU,
which the base already gets right. The elaborated mode was already equal and
does not change (QB: 27/27 before and after).

**§ blockImportOnModule670.** A front-end rewrite moves an import out of a
begin-end or fork-join block nested in an initial, always or final construct
of a module or an interface. It is placed in the module's item list just
before that construct, with tokens and positions unchanged. A trial
compilation with any error undoes it. In both modes, the block forms give
golden's database, and ours on each block form matches the base on the
hand-hoisted twin (unreached counts included: m03 2/2, m09 18/18, m12 4/4,
m17 9/9 elaborated). Golden decides the abstentions: subroutine bodies, a
program, a generate block, a package, `$unit`, a class.

**§ replicationSelectIsReplication670.** A bit, part or indexed part select
of a multiple concatenation emits the replication operation at the select's
span. This holds in the AST emitter, and in the syntax emitter that writes a
generate block's definition view. `containsOperation` treats such a select as
an operation, so the instance view writes its own cont_assign, as it does for
`assign e = {2{c}};` (s02).

**§ unpackedPatternNoRangeStamp670.** A parameter with an unpacked dimension
valued by an assignment pattern takes no range-derived vpiOverriden stamp.
This removes the judged difference of func_param_table_wrapper_override. The
cells still differ by cause (2) (OV p14 p17 p19-p23 o01 o05 o06 o13: each one
line nearer golden, none equal), so they stay residues under tools/probe.

**§ widePatternFoldBinary670.** A folded pattern wider than 64 bits is
evaluated again in the instance body and written in binary. At 64 bits golden
keeps the decimal fold (w01). An x/z value abstains (d15).

## Grid (base / ours, cells strictly equal)

| Grid | Law | Cells | default | elaborated |
|---|---|---|---|---|
| BT | timeBitsRoot64_670 | 40 | 19 / 34 | 19 / 34 |
| QB | unitOobBodyBindsAsUnitSub670 | 27 | 10 / 27 | 27 / 27 |
| QU | (twins, controls) | 12 | 12 / 12 | 12 / 12 |
| BI | blockImportOnModule670 | 42 | 16 / 29 | 16 / 29 |
| SC | replicationSelectIsReplication670 | 17 | 2 / 17 | 2 / 17 |
| OV | unpackedPatternNoRangeStamp670 | 23 | 7 / 7 | 7 / 7 |
| DP | widePatternFoldBinary670 | 27 | 10 / 17 | 10 / 17 |
| GA | (residue) | 7 | 2 / 2 | 7 / 7 |

No cell is less equal than on the base. Exit status: ours is 0 in all 390
runs (195 cells, two modes). The base exits 4 on the 15 replication-select
cells. Per-key counts (idnew.py) print only unreached keys in strictly equal
cells: BI (the base's own extras on the hoisted twin), BT b07/b21 (unreached
copies of the fold in generate scopes), and SC s08/s10/s14 elaborated
(unreached first-compile copies). No new reached object lacks a parent; b16
was checked for that and fixed (see the law).

Unreached objects, base / ours:

| Cell | default | elaborated |
|---|---|---|
| BT b07 generate-for 3 | 13 / 10 | 17 / 14 |
| BT b12 twice | 0 / 0 | 30 / 14 |
| BT b19 instance array | 7 / 7 | 50 / 28 |
| BT b20 chain of 3 | 0 / 0 | 23 / 15 |
| SC s08 generate-for 3 | 7 / 7 | 29 / 38 |
| SC s09 twice | 0 / 0 | 25 / 25 |
| SC s14 instance array | 7 / 7 | 47 / 53 |
| SC s15 chain of 3 | 0 / 0 | 30 / 30 |
| SC s10 parameter count | | 6 / 12 |
| SC s16 generate-if | | 10 / 13 |
| BI m09 twice | 0 / 0 | 14 / 18 (hoisted twin on base: 18) |
| DP d13 generate-for 3 | 10 / 10 | 14 / 14 |
| DP d14 twice | 0 / 0 | 18 / 18 |
| OV p20 twice | 0 / 0 | 26 / 26 |
| OV p21 generate-for 3 | 10 / 10 | 73 / 73 |

## Residues by cause

- `time` unpacked array listed as array_net by golden, array_var by ours:
  BT b02, b03, b24 (the fold itself now matches golden).
- Generate-loop local `time`: golden logic_net: BT b16.
- Function-local `time`, the elaborated call fold: BT b06 (unchanged).
- Qualified package `logic` variable: the base folds `$bits(p::t)` where
  golden keeps the call: BT b25 (older, unchanged).
- Block import in a subroutine, program, generate block, package, `$unit`,
  class, or a duplicate: BI m01 m02 m06 m07 m10 m11 m13 m14 m15 (unchanged).
- The element range `W-1` unreduced in the instance pattern's typespec: OV
  o01 o02 o05 o06 o07 o09 o12 o13 p14 p17-p23.
- 6120 (2) unpacked default pattern in the elaborated cont_assign: DP c01-c05.
- 6120 (3) module variable packed default init without vpiExpr: DP i01 i04.
- Struct pattern widths: DP d08 d09 (unchanged). x/z wide default: DP d15.
- genscope_comb_arrays binding: GA a01 a03-a07.

## Predicted movers of the gate

The following rows go from not equal to EQUAL: surelog BitsTimeReal (default,
testflags), BlockPackageImport (default, testflags), SelectOnConcat (default,
testflags), QueueSliceVarBound (default). The probe stage gains 143 cases,
all EQUAL. No row should leave EQUAL. Other rows reading `$bits` of `time`
or `realtime`, selects of replications, block imports, or patterns wider than
64 bits may move toward golden; the content scan names them.

## Switch-off identity, gate, content scan

Switch-off: a probe sweep of the base binary and a probe sweep of the final
binary with `R11U670_OFF=1` give byte-identical databases (49,642) and
identical probe csvs. The only extra files are the 143 goldens built for the
new cases.

Gate `tests/sweep.sh --corpus "probe surelog uhdm2rtlil"` on the frozen final
binary: exit 0.

- probe: EQUAL=46687 NOT_EQUAL=634 SLANG_FAIL=1 STRICT_NOTEQUAL=2321,
  regressions=0 conversions=0 only-fresh=143 (all 143 EQUAL/equal).
- surelog: regressions=0 conversions=7 changes=0. The conversions are
  exactly the predicted ones: BitsTimeReal d t, BlockPackageImport d t,
  QueueSliceVarBound d, SelectOnConcat d t.
- uhdm2rtlil: regressions=0 conversions=0 changes=0.

Content scan against the control of 66ff7d707: 199 pairs moved (54
NOT_EQUAL, 2 STRICT_NOTEQUAL, 3 RAW_STRICT_EQUAL, 143 ONLY_SWEEP, the new
cases).

- The seven converted rows, plus func_param_table_wrapper_override d t and
  yosys_issue_6120 d t: real moves by this pass's laws, golden-ward and still
  open.
- Every other pair is path noise. The checkout path enters the database
  through `__FILE__` text and include paths. Rerunning the base binary on
  the row's own gate command line gives:
  - byte-identical databases for MiniAmiq, Scoreboard, SeqDriver,
    SimpleUVM and Tnoc;
  - STRICT_EQUAL for ApbSlave and the 36 uhdm2rtlil pairs (ibex_*,
    prim_lfsr_perm), run on the control's command lines;
  - a byte-identical database for the probe pair
    r11u123canon/t07_nested_struct_dag16 (against the base probe sweep).
- No open row moved other than the targets. Every older probe database is
  byte-identical between the base and the final binary.

No independent verifier has run on this pass yet (implementer pass).
