# Pass 723 (implementer)

Targets (uhdm2rtlil suite rows, in the brief's order): enum_funcsized_member_replication,
packed_func_formal_elem_width, struct_array_elem_pattern_assign,
loopvar_param_struct_elem_guard, struct_param_member_bit_select.

Result on the cell runner (both modes, `--single-unit` and `--single-unit --nobuiltin`):
enum_funcsized_member_replication and loopvar_param_struct_elem_guard read STRICT_EQUAL;
the other three are not taken and unchanged (bytes identical to the base).

## Table by cause

| test | what differs (golden against ours) | where | view | cause | taken |
|---|---|---|---|---|---|
| enum_funcsized_member_replication | range 21:27 of the import copy of `ext_dec_lc_state_t`: golden INT:5 at P's span, ours UINT over the whole bound | module import copy of a package packed-array-of-enum typedef | elaborated | the reduced-bound table refused an operand chain reaching a user function call | yes, § boundCallLeafSubInt723 |
| enum_funcsized_member_replication | enum base 18:23 inside the enum the twin element binds: golden a copy with INT:4 at W's span, ours bound the shared definition enum with the operation | twin of the package typedef | both | the twin's element shared the listing's enum | yes, § enumArrTwinElemCopy723 |
| enum_funcsized_member_replication | full name of that copy's base reference: golden `work@<top>.efm_pkg::dec_lc_state_e`, ours `efm_pkg::ext_dec_lc_state_t.efm_pkg::dec_lc_state_e` | same | module views | the module's import write names its listing; the copy did not follow | yes, § enumArrTwinElemCopy723 (late naming) |
| loopvar_param_struct_elem_guard | the elaborated import copy of `p::Info` (packed array of packed struct, named pattern) folded to `24'd...`; golden keeps the pattern | module_inst param_assign | elaborated | the fold chain kept only the positional element form | yes, § elabStructArrPatKept723 |
| loopvar_param_struct_elem_guard | kept pattern's operation: golden's typespec ref named `work@dut`, vpiSize only on the source-first element (stored last after the reversal) | same | elaborated | the import copy's shape | yes, § elabStructArrPatKept723 (import half) |
| packed_func_formal_elem_width | `assign s0 = SUB[0]` folded by golden to a 16-bit BIN constant from evaluating gsl(N); `OFF[i]` (gol(SUB)) not folded; SUB's typespec is the formal's | elaborated continuous assignment | elaborated | Surelog's evaluator fold of a function-sized select | no: an evaluator fold with no grid this pass |
| struct_array_elem_pattern_assign | `2'(k)` cast folded per genvar iteration to a size-2 UINT constant (pass 717 grid G), then constant parents of the pattern, 25:27/25:31 parents, extra bit_selects and cont_assigns at 13:10 and 14:10 | generate scopes | elaborated | per-iteration cast fold | no |
| struct_param_member_bit_select | the elaborated package `build(CFG)` argument substituted by golden's flat pattern; ours keeps `ref_obj p::CFG`; the Tab member a 32-bit BIN | package function call fold | elaborated | pass 715's ground (call-argument substitution) | no |

## Laws

### § boundCallLeafSubInt723 (TypeEmit.cpp, `R11U723_BOUNDCALLINT_OFF`)
A range bound reduced through the § rangeBoundReduceEnc33 table (dimRedCt79 /
dimRedCtExpr79) whose root operator is `-`, `*`, `/`, `%` or `**` is INT at 64
whatever its operands reduce to. The table refused every chain that reaches a
user function call (`N-1`, `N = 32/W`, `W = u::f(21)`) and moved the bound to
the UINT whole-text fallback. Golden is INT on the call side as on the literal
side (A/a09 against A/a10; a11/a12 `N+1`; a13 `N*2-1`; a17 `N = W*2`; a18 W
in the bound; a19 `N = W+1`; a20 a package-local function; a15 two instances).

### § enumArrTwinElemCopy723 (ParamEmit.cpp, ModuleEmit.cpp, `R11U723_ENUMARRCOPY_OFF`)
The twin (`cl`) of a package packed-array-of-enum typedef (laws
pkgEnumArrayTdAgg646 / pkgAggArrBoundReduce658) binds its nameless element
reference to a copy of the enum, as golden does: the same name, location and
enum constants, a logic or bit base of one range whose bounds are copied when
they are constants and become `INT:<value>` at size 64 located at the first
operand when they are an operation over a reference (A/a24 against A/a31).
After the import-write pass (§ enumImportParentLastWriter180's drain) the
copy's base reference takes the name the importing module's listing of the
enum was given (`work@dut.p::e`); with no importing listing it keeps the
package's name (`p::p::e`, A/a27, and the earlier probe cases
tests/probe/r11u658repro A/a01_enum_sub, r11u646repro EA/ea02_enum_port). It
abstains, with a trace, on any other base shape.

### § elabStructArrPatKept723 (ParamEmit.cpp, ModuleEmit.cpp, `R11U723_STRUCTARRPAT_OFF`)
A parameter outside a package whose type is written as a packed array (not a
typedef name) of a packed struct or union element keeps its assignment
pattern (named or positional) as the pattern operation in the elaborated
listing (Surelog's expandPatternAssignment folds a logic_typespec target and a
packed array of enums only). In an import copy the operation's typespec
reference is named by the instance (named late, the reference is attached
after the parameter loop) and the stored-first element pattern carries no
vpiSize (L/l01 against l03). The module's own kept named pattern hangs its
elaborated tag string_typespecs at their refs (L/l03 against l18).

## Chains and distances (both modes equal; all / vis / odist from the row runner)

| row | base | after |
|---|---|---|
| enum_funcsized_member_replication | CMP_FAIL, 29 / 17 / 120 | STRICT_EQUAL, 19 / 7 / 48 |
| loopvar_param_struct_elem_guard | CMP_FAIL, 121 / 119 / 757 | STRICT_EQUAL, 66 / 64 / 446 |
| packed_func_formal_elem_width | CMP_FAIL, 20 / 18 / 94 | unchanged |
| struct_array_elem_pattern_assign | CMP_FAIL, 52 / 28 / 152 | unchanged |
| struct_param_member_bit_select | CMP_FAIL, 151 / 137 / 945 | unchanged |

(The remaining key distances of the two converted rows are objects of
unreached copies and parents the comparators do not judge.)

enum_funcsized_member_replication, by scratch build:
1. build 1 (§ boundCallLeafSubInt723): CMP_EQ, STRICT_NOTEQUAL type, 29 / 17 / 110.
2. build 2 (the enum copy): STRICT_NOTEQUAL fullname, 19 / 7 / 48.
3. build 5 (the copy's base reference named by the module's listing): STRICT_EQUAL.

loopvar_param_struct_elem_guard:
1. build 2 (the kept pattern): CMP_FAIL, 68 / 64 / 450 (L/l03 converts).
2. build 3 (size on the source-first element only): STRICT_NOTEQUAL fullname, 68 / 64 / 449.
3. build 5 (the operation's typespec reference named by the instance): STRICT_EQUAL, 66 / 64 / 446.

## Grids

Cells under tests/probe/r11u723repro/cases (equal, both modes) and
tools/probe/r11u723repro/cases (residues). Grid A (range folds and enum
arrays): a09, a10, a12, a13, a15, a17 to a20, a24 to a29 convert to
STRICT_EQUAL; a07, a11 and a31 are equal on the base and stay equal. Grid L (packed arrays of
structs): l01, l03, l08, l12, l16, l20 convert from CMP_FAIL to STRICT_EQUAL.

Residues (first differing object):
- A/a16: an unpacked output port of the typedef: the module_inst's variables differ (other cause; moved, still CMP_FAIL).
- A/a21: a packed array of a struct over the call bound: STRICT name on the struct copy.
- A/a23: enum base `(W*1)-1`: type on the enum copy, unchanged.
- A/a30: generate-for variable of the typedef: golden lists `work@dut.g[0].v`, ours does not (base too).
- L/l02, l18: positional element patterns: the operand order of the element operations.
- L/l04: logic-vector array: STRICT file, unchanged (fold side of a pair).
- L/l05: vec_t array: typespec kind (logic vs int), unchanged.
- L/l07: qualified read without import: golden reorders the kept pattern, ours does not.
- L/l09: enum array: BIN fold side of a pair, unchanged.
- L/l10: typedef-named array abstains: typespec of `arr_t`, unchanged.
- L/l13: ascending range: golden keeps source order, ours reorders.
- L/l15: header parameter with an override: the override's folded constant.
- L/l17: read in a generate block: hier_path name `Info[[0]].a`.
- L/l19: module typedef: typespec kind before the pattern.
- L/l21: relay `localparam = Info`: golden's ref_obj against our constant.

Checks: slang logs carry no error, Surelog logs no `SNT:`/`ERR:`; every exit
status 0; lcobjects.sh flags no cell (go_n <= go_p, idnew 0) in both modes;
with `R11U723_OFF=1` the binary writes the base's bytes on every cell and on
the five rows in both modes.

## Predicted movers of the gate

- uhdm2rtlil stage: enum_funcsized_member_replication and
  loopvar_param_struct_elem_guard to EQUAL in both modes; no other row.
- surelog stage: none predicted; a mover would hold a package packed array of
  an enum typedef with an operation in the enum's base range, a bound reduced
  through a call-derived parameter, or a packed-array-of-struct parameter
  with a pattern value.
- probe stage: the new cases under tests/probe/r11u723repro equal; no other
  case moves.

## First gate and its fix

The first gate (binary before the last change) read probe regressions=128,
surelog regressions=2 (PackedEnumArrayPattern, both modes), uhdm2rtlil
regressions=2 (param_dyn_elem_select, both modes), all `fullname` on the enum
copy's base reference: the copy was named `<pkg>::<typedef>.<pkg>::<enum>`
where golden writes `<pkg>::<pkg>::<enum>` when no importing module renames
it (cases of passes 646, 658 and 716 with a package packed-array-of-enum
typedef). The copy now takes the package name; the 128 probe cases, the two
rows and A/a27 read STRICT_EQUAL on the fixed binary.

## Gate (final binary)

`tests/sweep.sh --corpus "probe surelog uhdm2rtlil"`, exit status 0:
probe regressions=0 conversions=0 only-fresh=24 (the cases of this pass, all
EQUAL); surelog regressions=0 conversions=0; uhdm2rtlil regressions=0
conversions=4 (enum_funcsized_member_replication and
loopvar_param_struct_elem_guard, both modes), as predicted. The sv-tests and
downstream stages were not run.

## Content scan (final gate against control 47ea8dc78)

content moved: 53, of which 24 are the new cases (ONLY_SWEEP). The rest:
- r11u123canon t07_nested_struct_dag16 (RAW_STRICT_EQUAL): the known exception.
- surelog Tnoc, both modes: the known sv-tests-side exception named in the brief.
- 17 probe cases of passes 646, 658 and 716 (imports of a package
  packed-array-of-enum typedef: r11u646 EA/ea10, ea15; r11u658 A/a48, a53;
  r11u716 A/a36; v11u646 E/enum_otherpkg_import, mod_var_import; v11u658
  B/b74, b75, b77, b90, b91, b92, b93, b95, b97, b102): our bytes moved by
  fullname (the enum copy's base reference, now named by the importing
  module); every one still EQUAL to golden in the gate.
- uhdm2rtlil enum_funcsized_member_replication and
  loopvar_param_struct_elem_guard, both modes: the two conversions.
- uhdm2rtlil open rows, both modes, all nearer golden (all / vis / odist,
  base -> final): struct_alias_array_pattern 196/194/1289 -> 165/163/1128;
  pattern_index_key_struct_array 198/158/1032 -> 177/137/918;
  genvar_param_slice_by_struct_array_member 730/712/4657 -> 518/492/3447.
  Slips (keys the final binary writes more often than golden and the base):
  struct_alias_array_pattern one `ref_obj AddrMap 30:55` under the port
  `addr_map_i` (golden one, ours two); genvar_param_slice_by_struct_array_member
  four `constant 24:36/24:49/25:36/25:49` under a tagged_pattern (golden
  parents two of each under an operation). Not fixed in this pass.

No independent verifier ran inside this pass; a verify-pass follows.
