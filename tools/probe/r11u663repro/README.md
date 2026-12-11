# Pass 663 (r11u663repro): a struct pattern parameter overriding a packed `bit` formal

Implementer pass on base d18247841 (slang v12.2, Surelog and UHDM v1.96,
uhdm2rtlil v0.71.4). Direction everywhere: LHS / `<` / golden = Surelog;
RHS / `>` = ours. No independent verifier has run on this pass yet.

Two laws, switched (the second added in a second round, section 8):

| Law | Switch | Site |
|---|---|---|
| § bitRangeOvPatReorder663 | `R11U663_BITRANGEOVPAT_OFF` (and `R11U663_OFF`) | src/ParamEmit.cpp: the admission of ovStructPatNonStructFormal108 in `emitParameters` (`bitRange663`, the abstentions `abst663`); the flat op75 road after `op2->Operands(opnds)` (reversal, `vpiReordered`); the packedArrayOp typespec arm (`opTs663`: the kept op75 keeps its first typespec reference) |
| § genCaParamBitSelFold663 | `R11U663_GENPARAMBITSEL_OFF` (and `R11U663_OFF`) | src/ModuleEmit.cpp `emitGenScopes`, the generate-scope continuous assignment's right side, after genCaEnumWholeRhsFold25 |

## 1. The targets by cause

Read on the base (control sweep of d18247841 and the pristine binary rerun
in this worktree), golden against ours, ids and paths stripped, both modes,
and with `uhdm-strictcmp`.

| Test (rows) | What differs, where, view | Cause | New since passes 642/649/651 | Taken |
|---|---|---|---|---|
| StructPatternParamBitSelect (s:/d, s:/t) | the instance's param_assign of `parameter bit [31:0] RESETVALUE = '0` overridden by `p::RV` (a struct parameter valued by a keyed pattern): golden keeps the op75 (struct_typespec clone, operands reversed, `vpiReordered`), ours folds to a parentless constant; then (cause B) `RESETVALUE[i]` in the generate-for's continuous assignment: golden folds it to a 1-bit constant per iteration, ours keeps a bit_select | A: the packed-range `bit` formal that law 108 declined; B: the bit-select fold of a parameter read in a generate scope | A is new: pass 642 read the head as a fold; the boundary golden draws is the formal's keyword (`bit` keeps the pattern, `logic` / `reg` fold it) and the reversal is Surelog's reorderAssignmentPattern on a descending range | A taken (§ bitRangeOvPatReorder663): the first difference moves to cause B in both modes; B left (it stands in every generate-scope bit-select of a parameter, overridden or not, grid cells o46 o48 o49: another pass's ground) |
| reordered_pattern_param_override (u:/d, u:/t) | the same override, but a member of the package pattern reads a parameter; plus the parents of the package's tagged patterns, an import_typespec parent, an int_typespec | A with a parameter-valued member, and the package-level tagged-pattern shape of law 108's machinery | the parameter-member shape writes objects golden lacks under law 108 as well (int-formal twin I/i44) | not taken: the law abstains on a parameter-valued member (o44); unmoved |
| loopvar_param_struct_elem_guard (u:/d, u:/t) | the elaborated module's import copy of a packed array of struct patterns: golden keeps a reordered op75, ours folds; elaborated-package tagged-pattern parents; missing cont_assigns | an import copy of an array-of-struct pattern, not an override | the grid (cases/L) shows three causes interlocked | not taken |
| FuncStructVal (s:/d, s:/t) | a constant function's body fold (`499:39`, UINT against INT) under the struct pattern | constant-function evaluation | no | not taken: another pass's ground (constant calls, pass 660 in flight) |
| StructParamPatternInitCast (s:/d, s:/t) | a struct parameter valued by a function call | the named abstention of law 642 | no | not taken |
| StructPatternCompare (s:/t) | Surelog v1.96's write-back of compared members (#4392), long tail | v1.96 write-back | no | not taken |

The smallest cause golden pairs prove is A. It converts no suite row by
itself (StructPatternParamBitSelect keeps cause B); it moves
StructPatternParamBitSelect in both modes (first difference from the
param_assign to the generate scope's bit-select).

## 2. § bitRangeOvPatReorder663

Golden's rule, on the source: a module instance whose parameter is declared
as a packed array of `bit` with a descending first range (`bit [31:0]`) and
overridden by a reference to a struct parameter valued by a keyed assignment
pattern keeps that pattern as the param_assign's value: an op75 typed by a
clone of the struct typespec, its operands in REVERSED order, `vpiReordered`
set. Law 108 admits the range-less `bit` and predefined integer formals into
the same road; Surelog (DesignElaboration.cpp:2374ff stores the override as
the complex value; NetlistElaboration.cpp:254-450 keeps it and calls
reorderAssignmentPattern, CompileExpression.cpp:8112-8185) reverses the
operands when the formal's range at that level descends.

Clauses (CLAUSES): B the `bit` keyword (o01 / o11 `logic [7:0]` folds);
B the descending range (o01 / o08 `bit [0:7]`: kept, not reversed).
Abstentions (the base's bytes): a positional pattern (o07), a pattern
written with a type (o31), a member valued by a pattern (o21), by an
operator (o58, o61, o64-o66 golden unreversed; o62, o63 golden reversed:
no source rule separates them), by a parameter read (o44), a type- or
index-keyed setter (o50, Surelog rejects the source), an interface
instance (o55). Every abstained shape is one where law 108's own machinery
writes objects golden lacks on its int-formal twin (cases/I) or golden
keeps the package's tagged patterns.

The kept op75's typespec: the packedArrayOp arm made a second reference
to the formal's typespec when the first had no actual yet, which orphaned
the one mintParamOpClones fills with the struct clone (first try: a new
unreached ref_typespec); `opTs663` keeps the first.

## 3. Grid

Cases: tests/probe/r11u663repro/cases/O (strictly EQUAL, both modes, each
CMP_FAIL on the base), residues and pair partners under
tools/probe/r11u663repro/cases (O, I int-formal twins, L import-copy
tangle). Axes: formal keyword (bit / logic / reg / int / int unsigned /
byte unsigned / untyped / struct), signedness, 1-D and 2-D ranges,
ascending range, sized and unsized defaults; pattern by name in and out of
declaration order, positional, typed, nested, with an unsized based
member, a sized based, a decimal, a signed, a negative, an operator, an
enum constant, a cast, a parameter; the parameter in the package read
qualified, bare after a wildcard import, qualified after an import, a
module-local parameter, a package localparam, the formal's default;
positional override; instance once, twice (same and different actuals),
in a generate-for of three iterations, in a generate-if; an interface; a
member as the actual; bit-selects in a generate scope. Both modes
(default, --elabuhdm).

(Measurements: section 4.)

## 4. Measurements

Final binary built through build.sh (exit 0, `Built target slang_uhdm`),
frozen; every cell run with the pristine base binary and the final one,
default and `--elabuhdm`, golden from the Surelog of this worktree.

- 65 cells x 2 modes; exit status 0 in all 130 runs of the final binary;
  uhdm-dump, uhdm-cmp and uhdm-strictcmp read every database.
- 23 cells convert CMP_FAIL -> STRICT_EQUAL in BOTH modes; they are the
  cases under tests/probe/r11u663repro/cases/O (check_probe: EQUAL 23 of
  23, strict equal). Two more cells change and stay not equal: o40
  (bit-selects of the overridden parameter in a generate-for) and o41
  (the whole parameter read beside a bit-select): cause B, section 1.
  Every other cell is byte-identical to the base.
- Switch-off: `R11U663_OFF=1` and `R11U663_BITRANGEOVPAT_OFF=1` give the
  base's bytes in all 130 cell runs.
- Objects (idlist195 / idnew.py, both modes): one key prints,
  `ref_typespec '' 0:0 ^operation ''`, +1 in the 23 converted cells and
  +2 in o51 (two instances). It is the base's own: on the base an
  unreached (or weakly referenced, o06 o32) ref_typespec under the
  package pattern's operation stands in every cell with a package pattern
  parameter, base-equal cells included (o03, o14: golden 1, base 2). With
  the law the converted cell holds golden's reached reference plus that
  same object of the base, byte-identical in the base's and our dumps.
  No other key rises over golden's and the base's count.
- Unreached objects (unreach): new unreached = 0 in every cell, both
  modes; the unreached sets of base and patched are equal (ids stripped)
  in every cell.
- Totals (default / elab, golden-base-patched) of the base pair:
  o01 134-119-135 / 137-129-145; o08 (ascending, kept order) the same;
  o24 generate-for x3 243-196-244 / 287-285-339 (54 unreached in base and
  patched alike); o25 generate-if 139-124-140 / 153-154-172; o26 two
  instances 197-166-198 / 203-186-218. The patched total minus golden is
  the base orphan above in default mode; in elab mode it is the base's
  unreached set, unchanged.

Residues (tools/probe/r11u663repro/cases): the abstained shapes (o07 o21
o22 o31 o44 o50 o55 o58 o59 o61-o66, base bytes); the bit-select fold of
cause B (o40-o42, o46-o49); the pair partners golden folds or the base
already writes equal (o02 o03 o09 o11 o13-o15 o17-o19); a member as the
actual (o53, a part-select, not a pattern: base bytes); cases/I, the
int-formal twins under law 108; cases/L, the import-copy tangle of
loopvar_param_struct_elem_guard.

On the targets (rerun on each row's command line in this worktree, both
modes): StructPatternParamBitSelect moves in both modes (first difference
from the param_assign to the generate scope's bit-select; objects
golden/base/patched default 1059/1033/1093, own flags 1359/1475/1535; in
default mode the keys that still differ from golden are the 32 folded
bit-select constants against our 33 bit_selects and their ref_objs, and
the base orphan, with the unreached set unchanged); every other target is
byte-identical to the base.

Whole probe set (48624 cases, `dut.sv --single-unit --nobuiltin`, run in
this worktree): `R11U663_OFF=1` gives the base's bytes in every case; with
the law on, only the 23 new cases differ from the base; exit statuses
agree between base, switch-off and law on in every case.

## 5. Predicted movers of the gate

- probe: 23 new rows, `r11u663repro/cases/O/*`, EQUAL and strict equal; no
  other probe row moves (the whole-probe run above).
- surelog: StructPatternParamBitSelect, default and own flags: content
  moves, the row stays not equal (cause B); its recorded first
  divergence may change (a CHANGE line, no conversion). No other row.
- uhdm2rtlil: no row.

## 6. Gate

`tests/sweep.sh --corpus "probe surelog uhdm2rtlil"` on the frozen final
binary through heavy.sh: exit 0.

    probe cases: EQUAL=45641 NOT_EQUAL=652 SLANG_FAIL=1 STRICT_NOTEQUAL=2330 (of 48624)
    probe:      regressions=0 conversions=0 changes=0 only-fresh=23 only-committed=0
    surelog:    regressions=0 conversions=0 changes=0 only-fresh=0 only-committed=0
    uhdm2rtlil: regressions=0 conversions=0 changes=0 only-fresh=0 only-committed=0

Movers against the prediction: the 23 new probe rows, EQUAL and strict
equal, as predicted; StructPatternParamBitSelect kept its recorded first
divergence in both modes (no CHANGE line, the predicted content move is
read in the content scan); no other row.

## 7. Content scan

`scripts/content_scan.sh` of the gate against the control sweep of
d18247841: 53048 pairs differ in bytes; 52975 STRICT_EQUAL, 3
RAW_STRICT_EQUAL, 23 ONLY_SWEEP (the new probe cases), 47 moved
(45 NOT_EQUAL, 2 STRICT_NOTEQUAL). The pristine binary rerun on each moved
row's command line in this worktree reads STRICT_EQUAL
(`--canon-fullname 2`) against the gate's database for 45 of them: the
ibex and prim_lfsr_perm rows of uhdm2rtlil (both modes, 36), SimpleUVM,
MiniAmiq, SeqDriver (both modes), Scoreboard (default) and ApbSlave (both
modes): the checkout path, not content. The two that remain are
StructPatternParamBitSelect, default and own flags, the predicted mover:
read against golden, the instance's param_assign is now golden's (kept
op75, struct typespec clone, reversed, `vpiReordered`) and the first
difference is the generate scope's bit-select (cause B); the per-key
differences from golden fall from 37 lines to 4 (default) and from 51 to
18 (own flags), no key moves away from golden, the unreached set is the
base's. No uhdm2rtlil row moved in content.

## 8. Second round: cause B, § genCaParamBitSelFold663

What still differed in StructPatternParamBitSelect after the first law
(golden / ours, every key):
- default: 32 `constant ^cont_assign` / 0, `bit_select 'RESETVALUE' 18:30`
  1 / 33 and its `ref_obj 'i'` 1 / 33 (cause B: the definition listing's one
  plus 32 gen-scope copies); `ref_typespec ^operation` 2 / 4 (the base's
  unreached orphans, unchanged).
- own flags (`--elabuhdm`): the same cause-B keys (1 / 65 with the
  unreached elaborated copies); `ref_typespec ^parameter 'i'` 64 / 128,
  the ports `q`, `o`, `g` and their ref_objs and ref_typespecs 1-2 / 2-3:
  all of them unreached objects of the base (unreach, the same set on the
  base and patched), not read by either comparator.
Cause B was the only reached difference in both modes.

Golden's rule (Surelog's writeCont_assign reduces the elaborated right
side; law 520 measured the module-body twin): a continuous assignment in
a generate block whose WHOLE right side is a bit-select of the module's
own packed `bit` / `logic` vector parameter by a constant index folds to
a 1-bit BIN constant `1'b<bit>` parented at the assignment, the bit read
as law 520 reads it (modParamBitAt520: descending from the LSB, an
ascending range unflipped). Located at the default value's first column
(one column wide) when the parameter's value is its literal default or a
literal override; unlocated when the override is a reference to a struct
parameter valued by an assignment pattern.

Grid cases/B (both modes): converts b01 (for x3), b03 (literal index),
b04 (logic), b05 (literal override), b07 b08 (unsized `'0` / `'1`
defaults), b09 b10 (pattern override, with law one), b11 (generate-if),
b13 (localparam), b15 (nested loops), b19 (genvar expression index), b20
(two instances, different overrides), b21 (the module inside a generate
block), b22 (ascending logic range); and grid O's o40 (with law one), o48,
o49. Clauses in CLAUSES: B generate scope (b11 / b02), B whole right side
(b01 / b06), B location (b05 / b09); A an `int` parameter (b12: golden
folds, ours then shares the constant with the param_assign's value), a
qualified package parameter (b14), an indexed part-select (b16), a
concatenation (b17), an expression default (b23), an override by a package
parameter valued by a literal (o46).

Measurements on the frozen final2.bin (87 cells x 2 modes):
- exit status 0 in all 174 runs; the probe harness reads all 41 cases
  under tests/probe/r11u663repro EQUAL and strict equal;
- `R11U663_OFF=1`, and both law switches together, give the base's bytes
  in all 174 cell runs; `R11U663_GENPARAMBITSEL_OFF=1` alone gives the
  first delivery's (final.bin) bytes in all 174;
- objects: new unreached = 0 in every cell, both modes; the only key above
  golden's and the base's count is law one's named base orphan
  (`ref_typespec ^operation`); in `--elabuhdm` the law REMOVES unreached
  objects (the elaborated gen-scope copies: b01 31 -> 10, o40 72 -> 16,
  b15 133 -> 41), and no reached key rises beyond golden;
- StructPatternParamBitSelect (rerun on its command line, both modes):
  STRICT_EQUAL default (1223 objects) and own flags (1133); unreached
  default 2 -> 2, own flags 304 -> 80, no new unreached object.

Predicted movers of the second gate: surelog StructPatternParamBitSelect
converts, default and own flags; the new probe rows (cases/B, and o40 o48
o49 now under tests/probe) read EQUAL; no other probe row moves (the
whole-probe switch run below); a scan of the corpus sources for the shape
(a generate-scope `assign x = P[i];` of a module's packed vector
parameter) finds no other surelog or uhdm2rtlil test.

Whole probe set on final2.bin (48642 cases): `R11U663_OFF=1` gives the
base's bytes in every case; with both laws on only the 41 cases under
tests/probe/r11u663repro differ from the base; exit statuses agree in
every case.

## 9. Second gate

`tests/sweep.sh --corpus "probe surelog uhdm2rtlil"` on final2.bin
through heavy.sh: exit 0.

    probe cases: EQUAL=45659 NOT_EQUAL=652 SLANG_FAIL=1 STRICT_NOTEQUAL=2330 (of 48642)
    probe:      regressions=0 conversions=0 changes=0 only-fresh=41 only-committed=0
    surelog:    CONVERSION StructPatternParamBitSelect default CMP_NOTEQUAL -> CMP_EQUAL
                CONVERSION StructPatternParamBitSelect testflags CMP_NOTEQUAL -> CMP_EQUAL
                regressions=0 conversions=2 changes=0 only-fresh=0 only-committed=0
    uhdm2rtlil: regressions=0 conversions=0 changes=0 only-fresh=0 only-committed=0

Both converted rows read strict `equal`. Movers as predicted: the two
StructPatternParamBitSelect rows and the 41 new probe rows; no other row.

Content scan of the second gate against the control sweep of d18247841:
53066 pairs differ in bytes; 52975 STRICT_EQUAL, 3 RAW_STRICT_EQUAL, 41
ONLY_SWEEP (the new probe cases), 47 moved, the same 47 rows as the first
scan. 45 read STRICT_EQUAL (`--canon-fullname 2`) between the pristine
binary rerun on the row's command line in this worktree and the second
gate's database: the checkout path. The other 2 are the converted
StructPatternParamBitSelect rows. No open row moved; no uhdm2rtlil row
moved in content.
