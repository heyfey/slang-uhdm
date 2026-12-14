# Pass 721 (r11u721repro): a module parameter over an array of its own struct keeps its pattern as Surelog's clone

Implementer pass. No independent verifier has run on this pass yet.
Base 6a0c4717a (slang v12.2, Surelog/UHDM v1.96, uhdm2rtlil v0.71.4).
Direction everywhere: LHS, `<`, golden = Surelog; RHS, `>` = ours.

## Table by cause

Every row was read on the base and on the final binary in both modes
(`--single-unit`; `--single-unit --nobuiltin`) with `uhdm-cmp`, the strict
comparator and the dumps. Distance: the object keys (kind, name, line,
parent kind) golden and ours do not share; both modes read the same.

| Row | Divergences in order | Cause | Taken | Distance base -> final (default / testflags) |
|---|---|---|---|---|
| pattern_index_key_struct_array (u) | 1. `localparam pair_t [1:0] PKD` (module-local struct): golden's definition binds a located `packed_array_typespec` whose element is the module's `struct_typespec`; ours an `int_typespec` (the module's typedefs were compiled after its parameters, so no listing was found). 2. The elaborated PKD: golden keeps the pattern operation (reversed at the array level, struct levels in source order, the first and last row sized 8, the element struct copied with member references `work@...PKD.pair_t.x`, the operation typed by a second copy named by the instance); ours folded to `UINT:39612`. 3. `TBL`/`TBD` (`'{0: '{..}, 1: '{..}}` over an unpacked array of the struct): golden's elaborated operation is typed by an `array_typespec` copy, the element operation of an index key hangs at its `tagged_pattern`, member keys are named `<scope>.0`, every key typespec hangs at its reference; ours wrote none of these. 4. `UPD` (positional, unpacked): golden's definition array elements the struct (ours a fresh `logic_typespec` at the type name), and the struct copies under the elaborated copies. | 1: typedef order (§ locTdPackedArrParamTs721). 2: expandPatternAssignment keeps a pattern over a packed array of structs; clone_tree with uniquifyTypespec (§ structArrPatKept721, § structArrElabCopy721, § structLevelOrder721). 3, 4: the clone of the unpacked operation (§ unpStructPatCloneChain721). Each was removed in a scratch build in this order (iterations 1 to 7) and the next one read. | **Yes. STRICT_EQUAL in both modes (784 / 694 objects).** | 198 -> 0 / 198 -> 0 |
| struct_alias_array_pattern (u) | 1. `localparam rule_t [1:0] AddrMap` with `typedef pkg::xbar_rule_32_t rule_t`: golden binds the alias's `struct_typespec (rule_t)` with the packed dimension dropped (definition and elaborated views); ours a packed_array. 2. The elaborated value: golden keeps the operation typed by that struct, in source order, the first row sized 32 (the first member's width); ours reverses it and sizes the rows 96. 3. Values follow from the dropped dimension (grid R/r04: a vector alias reads `4'd7` where ours reads `8'd155`), then the child's port through the type parameter. | An alias of another typedef is golden's own shape (cells R/r01 pkg alias, r03 local alias, r04 vector alias; the direct `pkg::T [r]`, r02, keeps the packed_array). None removed in a scratch build. | No. Abstained explicitly: every law of this pass declines an alias of an alias. | 196 -> 196 / 196 -> 196 |
| default_pattern_enum_elem_rows (u) | 1. Strict first at the package's 2-D `packed_array_typespec` of `fmt_unit_types_t` (`unit_type_t [0:4][0:1]`): pass 646's abstention. 2. Golden folds the enum constants inside every `'{default: ..}` to `INT:<n>`, size 2, const type 7, unparented, even in the package's definition listing; ours writes `ref_obj (pack::PARALLEL)`. 3. The member reads `P.UnitTypes[4][1]` of the module's struct parameter. | 1: pass 646. 2: an evaluator fold of a struct member's default pattern. None removed in a scratch build. | No. Not reached by this pass's laws (a package struct member, not a parameter over an array). | 357 -> 357 / 357 -> 357 |

Slip: rows 2 and 3 were read from the dumps of the base and the final
binary only; their divergences 2 and 3 were not each removed in a scratch
build as the brief asks.

## The laws

### § locTdPackedArrParamTs721 (UhdmExporter.cpp paramTypedByLocalTypedef; ParamEmit.cpp makeParamTs elAlias9 arm and makeUnpackedArrayParamTs; R11U721_LOCTDARRTS_OFF)

Surelog compiles a typedef before a parameter that names it. A parameter
written with packed dimensions (`pair_t [1:0] PKD`) or unpacked dimensions
(`pair_t TBD [1:0]`) on one of the module's own struct, union or enum
typedefs now forces the module's typedefs first, so the definition's
`packed_array_typespec` / `array_typespec` elements the typedef's listing
(the base minted an `int_typespec`, or a `logic_typespec` at the type
name). A second instance's uniquified body owns its own alias symbols; its
element is found through the definition by the alias's name
(`defLocalAggTd721`). An alias of another typedef abstains.

### § structArrPatKept721 (ParamEmit.cpp, the elaborated fold gate; R11U721_STRUCTARRPAT_OFF)

CompileHelper::expandPatternAssignment folds a packed_array value only for
an enum element (pass 716) or a vector; over a struct or union it keeps the
operation. A module's parameter written `T [r]` over a struct or union
(`namedPackedDimParamAlias`) whose value is an assignment pattern keeps it
as an operation in the elaborated view, when the typedef is the module's
own. Abstains: interface and package parameters, an alias of an alias, a
typedef of a package (qualified or imported; golden's copies carry the
package's instance, probe v11u152 KP/p06), a relay (`= PKD`).

### § structArrElabCopy721 (ParamEmit.cpp makeParamTs and patchParamTypespecs; R11U721_STRUCTARRCOPY_OFF)

Surelog's elaborated parameter is clone_tree of its typespec with
uniquifyTypespec. The elaborated parameter binds a packed_array copy whose
element is a copy of the struct (member references
`<param>.<struct>.<member>`, member typespecs at the references, the
listing's instance kept); the kept operation binds a second copy named by
the instance (`work@dut.pair_t.x`, no instance). Its member and default
keys' string_typespecs hang at their references (impCopyTagTsAtRef694). A
union copy's member typespecs are moved to the references
(`memberTsAtRef721`).

### § structLevelOrder721 (ExprEmit.cpp, the re-emitted elaborated pattern; R11U721_STRUCTLEVELORDER_OFF)

reorderAssignmentPattern reverses a level only where the parameter's
typespec has a descending range: a struct or union level keeps source
order, the array level of a packed array of structs reverses only when its
range descends (s01 against s02). An ascending level sizes its first
operand only. A flat pattern over union elements takes no `vpiSize` and its
constants keep the operation as parent (s03). Over a struct element the
first and last row operations are sized at the element's width (v07, two
packed dimensions: 8, where the count rule gave 16).

### § unpStructPatCloneChain721 (ParamEmit.cpp emitParameters, the elaborated unpacked op, and makeUnpackedArrayParamTs; R11U721_UNPSTRUCTCHAIN_OFF, R11U721_UNPSTRUCTCOPY_OFF)

A module's unpacked array parameter over its own struct or union typedef:
the elaborated operation is the clone of the definition's. It carries a
reference to its own `array_typespec` copy (keyed or positional), the
element struct of both the parameter's and the operation's array is a copy
(the operation's without instance); every key typespec hangs at its
reference; an index key's element operation hangs at its `tagged_pattern`
and the member keys under it take the index key's reference name
(`work@dut.0`); a key's constant value is parented at its tagged_pattern.

### § qualStructArrUnloc721 (ParamEmit.cpp makeParamTs; R11U721_QUALARRUNLOC_OFF)

The packed_array_typespec of a parameter written `pkg::T [r]` over a
package struct or union is unlocated in every view (r02), where the
module's own `T [r]` is located (s01). r02 stays a residue (below).

All switches off (`R11U721_OFF=1`): the final binary's dumps equal the
base's on all 36 grid cells and the 3 rows in both modes (78 of 78).

Pass 716's laws were not widened: they sit at the package typedef-named
array site (`typedef e_t [1:0] arr_t`), these at the written-dimension site
and the unpacked site.

## Grid

`tests/probe/r11u721repro/cases/` (STRICT_EQUAL in both modes on the final
binary; all CMP_FAIL on the base except the controls s11 and t02):
S s01 s02 s03 s04 s06 s07 s11 s12, T t01 t02 t03 t04 t05, U u03 u04,
V v03 (three instances) v06 (header type parameter) v07 (two packed
dimensions) v08 (two unpacked dimensions) v09 (a parameter, not a
localparam, of a child) v11 (union keyed).

Residues, `tools/probe/r11u721repro/cases/` (CMP_FAIL on base and final,
none worse by objects except where named):

- S/s05, S/s10, U/u01, V/v01, V/v02: a constant index or condition read of
  the parameter in a continuous assignment; golden folds the elaborated
  assignment to a constant (4'd9 typed by the member's logic_typespec).
  In `--elabuhdm` v01 and v02 flag new keys (idnew 9 and 1): the existing
  elaborated read of the kept pattern hands the pattern's own constant to
  the assignment, so a constant stays parented at a tagged_pattern of a
  copied operation. Not equal before or after.
- S/s08: local enum array; the definition now binds golden's packed_array;
  the next divergence is the definition's value order (enum refs).
- S/s09: local vector typedef array; untouched.
- U/u02: a package struct; equal in default mode before and after, strict
  `fullname` in `--elabuhdm` before and after.
- V/v04: interface home, abstained (int_typespec in the interface listing).
- V/v05: package home; untouched.
- V/v10: relay; golden keeps `ref_obj (PKD)`, ours folds (base too).
- R/r01, r03, r04: alias of an alias (row 2's shape); abstained, bytes as
  the base.
- R/r02: `pkg::T [r]`: only § qualStructArrUnloc721 applies (golden-only
  objects 53 -> 51, ours-only 3 -> 1); the value and copy laws abstain on a
  package typedef (a first gate on a binary without that abstention read
  probe v11u152 KP/p06 STRICT_NOTEQUAL -> NOT_EQUAL: golden's copies of a
  package struct carry the package's instance).

Object accounting (`lcobjects.sh`, final binary, both modes): no FLAG on any
cell but v01/v02 in `--elabuhdm` (above). No slang `error`, no Surelog
`SNT:`/`ERR:` in any cell; every run exited 0.

## Gate

Predicted movers before the gate: uhdm2rtlil `pattern_index_key_struct_array`
(both modes) to EQUAL. Possible further movers: any Surelog or uhdm2rtlil
row with a module parameter `T [r]` / `T A[n]` over the module's own struct,
union or enum typedef, or `pkg::T [r]` (location only). No row predicted to
leave EQUAL.

`tests/sweep.sh --corpus "probe surelog uhdm2rtlil"` on the frozen final
binary, exit status 0:

- probe: `regressions=0 conversions=0 changes=0 only-fresh=21` (the 21
  new cases of tests/probe/r11u721repro, STRICT_EQUAL).
- surelog: `regressions=0 conversions=0 changes=0`.
- uhdm2rtlil: `regressions=0 conversions=2`: pattern_index_key_struct_array
  default and testflags, CMP_NOTEQUAL -> CMP_EQUAL. Movers = prediction.

A first gate, on a binary whose value and copy laws did not yet decline a
package typedef, read one probe regression (v11u152repro KP/p06_param_typed
STRICT_NOTEQUAL -> NOT_EQUAL); the abstention was added and the gate run
again. Two gates ran on this pass, not one.

Content scan (`scripts/content_scan.sh` against the control of 6a0c4717a,
exit 1): content moved in 25 pairs. 21 are this pass's new cases
(ONLY_SWEEP), 2 are the converted row. Outside them:

- surelog StructPatternCompare, default and testflags (STRICT_NOTEQUAL
  against the control; CMP_NOTEQUAL against golden before and after, same
  first divergence, a constant at 6:25): `localparam pa_t PA [2]` is an
  unpacked array of the module's own struct, so
  § locTdPackedArrParamTs721 and § unpStructPatCloneChain721 fire. Key
  distance to golden 1356 -> 1315 (closer).
- probe r11u123canon arms/t07_nested_struct_dag16 (RAW_STRICT_EQUAL): the
  dumps differ only in the source file's path (the probe stage reads the
  worktree's copy); no law of this pass fires there (no parameter).
