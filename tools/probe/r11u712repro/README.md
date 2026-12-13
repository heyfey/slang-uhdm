# Pass 712 (implementer): values golden's evaluator folds from a parameter read in a subroutine body

Base 360c69793 (slang v12.2, Surelog and UHDM v1.96, uhdm2rtlil v0.71.4).
One implementer, no verifier yet (the verify pass is the next seat).

## Table by cause (the eight targets, both modes)

Distances are object keys golden and ours do not share (`vis` without the
parent in the key, `all` with it; idlist on golden and on our database of
the row), default mode / testflags mode, base -> this pass.

| row | vis/all base | after | what differs (first three divergences, golden against ours) | cause | taken |
|---|---|---|---|---|---|
| yosys_issue_4318_package_param_cross_ref | 8/8, 8/8 | 0/0, 0/0, STRICT_EQUAL d+t | (1) `test1 = my_const::MY_CONST;` in a package function: golden a constant (the parameter's value, located on the qualified name), ours a bound ref_obj; (2) the folded call `a = test1::test1()` typed by the return `int` (9:12), ours by MY_CONST's typespec (6:14); (3) `b = test2::test2()` whose body reads its own package's `MY_CONST` bare: golden `INT:5` unlocated, ours `UINT:5` | (1) Surelog's paPackage_scope arm (CompileExpression.cpp:3667-3707) clones the parameter's value into the body in elaboration mode; (2) setValueInInstance stamps that untyped clone with the stored-under variable; (3) reduceExpr does not hand a body reference back as a constant, setValueInInstance's `c == nullptr` arm mints `INT:<v>` | yes, five laws below; the row converts in both modes |
| func_const_table_packed_elem_select | 6/14 | unchanged | (1) the weakly referenced copy of `rand_perm_t` made for the function formal: golden's first copy has its ranges folded (31, 0, 4, 0), ours keeps `RandWidth-1` and `$clog2(RandWidth)-1` with the `$clog2` argument bound to RandWidth's operation; (2) golden's copy of `rand_perm_t` parented at `RndCnstRandPermDefault` (10:11) is missing in ours; (3) four `int_typespec 9:13` copies golden holds | per-use typedef copies of a 2-D package typedef (pass 680's ground), not an evaluator value | no |
| genscope_member_partsel_func_bound | 12/32 | unchanged | (1) the user call in the part-select bound: golden spans the name only (52:44-52:53), ours the whole call; (2) the hier_path / indexed_part_select name drops the call text in golden (`r_q.ar.addr[31-:]`); (3) the elaborated call's argument `StrbW` is a constant `INT:8` parented at the param_assign in golden, a ref_obj in ours | spans and names Surelog writes for a user call inside a select bound, then a parameter-value substitution in the elaborated argument | no (not decoded this pass) |
| enum_funcsized_member_replication | 17/29 | unchanged | (1) golden's `enum_typespec efm_pkg::dec_lc_state_e` and its four enum_consts under the replication's operands, absent in ours; (2) five `int_typespec 17:13` copies; (3) ours an extra `constant 0:0` and an import_typespec | a typespec copy of a package enum under a replication operand, not a value fold | no |
| packed_func_formal_elem_width | 18/20 | unchanged | (1) golden folds `assign s0 = SUB[0]` (and s1, s2) to `constant 0:0`, ours keeps more of the select; (2) ours a `bit_typespec 58:14` with its ranges where golden has none; (3) `OFF[k]` is not folded in golden | the value of a parameter set by a constant function whose body loops over a packed formal; golden folds SUB but not OFF, the boundary was not found | no |
| port_default_pattern_unpacked_array | 20/20 | unchanged | (1) `.data_i('{default: 8'hA5})` of an unpacked-array port: golden's elaborated high conn is ONE constant `8'd255` (UINT:255, size 8), ours keeps the pattern; (2) `'{default: '0}` -> `8'd0`, `'{default: '1}` -> `8'd255`; (3) the generate-scope instance keeps a ref_obj named after the pattern text in ours | golden's value contradicts IEEE 1800-2017 (below) | no: LRM contradiction, the law abstains |
| func_const_eval_packed_param_bit | 28/32 | unchanged | (1) golden keeps `func_call g` / `func_call h` with their `ref_obj n` arguments (42:17, 43:17), ours folds both; (2) ours four `logic_typespec 40:5` with ranges and constants golden lacks; (3) four `constant 0:0` | a call golden's evaluator does not fold where slang's does | no (boundary not found) |
| struct_array_elem_pattern_assign | 28/52 | unchanged | (1) the `2'(k)` cast in the `g_leaf` pattern values: golden four constants 22:39, ours an operation with an integer_typespec and `ref_obj k`; (2) ours bit_selects and cont_assigns at 13:10, 14:10 golden lacks; (3) five ref_typespecs | the folded `2'(k)` (pass 683's ground) | no |

### port_default_pattern_unpacked_array against IEEE 1800-2017

Minimal source (the row): `module arb #(N = 4, DW = 8) (input logic [DW-1:0] data_i [N], ...)`
instantiated as `arb u2 (.data_i('{default: 8'hA5}), ...)`.
IEEE 1800-2017 10.9.1 (array assignment patterns: `default:` sets every
element not otherwise named) and 23.3.2.x / 6.22.2 (a port connection is an
assignment to the formal's type): the actual's value is an unpacked array of
four elements, each `8'hA5`.  Golden's elaborated high conn is the single
constant `8'd255` (UINT:255, size 8): neither the element value (A5) nor an
unpacked array.  Ours keeps the assignment pattern, which carries the LRM
value.  The law abstains; the row stays open; the record is the master's.

## Laws

All five are switched; with every switch set (or `R11U712_OFF`) the binary
writes the base's bytes on all 118 cell runs (59 cells, both modes) and on
the row in both modes.

1. **§ pkgTfQualParamFolds712** (`R11U712_QUALFOLD_OFF`, src/ExprEmit.cpp, the
   package-function arm of the package-parameter NamedValue): a package
   subroutine body reading a package parameter by its QUALIFIED name holds
   the parameter's value, located on the reference, unparented (as golden's
   home listings), no typespec.  Surelog: CompileExpression.cpp:3667-3707.
2. **§ qualReadStampsClone712** (`R11U712_QUALSTAMP_OFF`, src/TaskFuncEmit.cpp,
   the assignment arm of the evalFunc replay): that clone is stamped by the
   stored-under variable like a literal.
3. **§ qualReadFoldTakesStoreTs712** (`R11U712_QUALFOLDTS_OFF`,
   src/ModuleEmit.cpp, the param-backed call fold of an elaborated continuous
   assignment): a fold whose value came from a qualified read is typed by the
   stored-under variable (the clone evalFuncFoldRetTs497 writes), not by the
   parameter.
4. **§ ownPkgReadFoldIsInt712** (`R11U712_OWNREADINT_OFF`, src/ModuleEmit.cpp,
   same site): a bare read of the subroutine's own package's parameter on an
   assignment's right side, in a predefined-integer function, folds to
   `INT:<v>`, unlocated, sized by the continuous assignment's left side,
   typed through intFoldSharesRetTs660 (the declared typespec, no clone).
5. **§ ownParamReadIsInt712** (`R11U712_OWNPARAMINT_OFF`, src/ParamEmit.cpp,
   the flow model of callFoldFlowKind660): the same bare read of a parameter
   of the subroutine's own scope (package or module) is an INT flow; a
   package function's `return` abstains (compiled reduced), and so does a
   compilation-unit function reading a `$unit` parameter (u01, u02 and
   v11u287's ve14 stay UINT as on the base; the first gate caught ve14).

Clauses with their pairs and abstentions: `CLAUSES` in this directory.

## Grid

62 cells (tools/probe/r11u712repro/cases and tests/probe/r11u712repro/cases;
grids w: law 1, y and z: the call fold, g: placement, instances, generate,
pairs), each run in both modes (Surelog `-parse` with and without
`-nobuiltin`; ours `--single-unit` with and without `--nobuiltin`).

- 49 cells are not equal on the base; this binary makes 31 of them
  strictly equal in both modes, and the 11 cells equal on the base stay
  equal (44 cases under tests/probe/r11u712repro with the $unit cells u01,
  u02; 18 residues).
- Placement axes: one, two (g01) and three instances (g12); a generate-if
  (g03, equal); a generate-for of three (g02, g04, g05) and of two (g19);
  an interface function (g16, unchanged, a base difference elsewhere); an
  override (g15); a call from a module that imports the package (g13); a
  task (w12); a local (w10, g14, z06); an argument (z09, g18).
- Every run exits 0 (ours, uhdm-dump, both comparators); no slang error, no
  Surelog `SNT:`/`ERR:` in any cell.
- lcobjects.sh over both grids: FLAG only in g04 and g05 (generate-for of
  calls), named: golden reuses the function body's constant as the fold of
  every iteration and parents it at the last iteration's assignment, so its
  stamp `ref_typespec ^constant` and the body `constant 6:9` count once in
  golden; ours keeps the base's per-iteration folds and now carries the
  stamp golden has (idnew: `ref_typespec '' ^constant`, g04 also
  `constant 6:9 ^-`, golden's object under another parent).  No other cell
  has a key above golden's and the base's count; go_n <= go_p everywhere.

Residues (tools/probe/r11u712repro/cases): w01, w07, g20, g31 (bare imported
read in a package function), w09 (untyped), w13 (importer clone), g08
(sized decimal), y04 (`return q::P`), g21, z07 (logic return), g07 (hex
initializer), g02, g19 (generate select left side: 64 bits, shared
constant), g04, g05 (generate sharing), g15 (override: golden's value is
the definition's, 5 for an instance overridden to 7, against IEEE 1800-2017
23.10 parameter overriding; ours writes 7, the kind INT is taken), g16
(interface: golden's elaborated interface continuous assignment, absent on
the base), z08 (a base type difference).

## Gate

Prediction (written before the gate): CONVERSION yosys_issue_4318_package_param_cross_ref
default and testflags (uhdm2rtlil); the probe stage gains 44 new cases, all EQUAL;
no regression.  Byte movers among the open rows: rows whose package
functions read a qualified package parameter or whose functions read their
own scope's parameter on an assignment right side under a folded call.

First gate (binary before the $unit restriction): rc 1, one probe
REGRESSION v11u287repro/cases/VE/ve14_unitfn_param EQUAL -> NOT_EQUAL
(§ ownParamReadIsInt712 took a `$unit` function's home); surelog 0/0;
uhdm2rtlil the two predicted CONVERSIONs.  The law was restricted to the
measured homes (package, module body), every grid cell kept its bytes, and
the gate was run again on the final binary.

Stages run: probe, surelog, uhdm2rtlil (implementer); svtests and
downstream not run (the verifier and the landing gate run them).

Second gate (final binary), rc 0: probe regressions=0 only-fresh=44;
surelog regressions=0 conversions=0; uhdm2rtlil CONVERSION
yosys_issue_4318_package_param_cross_ref default and testflags,
regressions=0.  Content scan against the base's control sweep: 48 rows
moved = 44 new cases, the converted row in both modes, and two probe cases
whose status stays STRICT_NOTEQUAL (type) while their distance falls from
vis 5 to 4: r11u266repro/cases/S/s37_func_read and
v11u284repro/cases/VS/vs10_lp_in_func_unused (a module function's
`return P` of its own parameter, the class the prediction names), plus
r11u123canon/arms/t07_nested_struct_dag16 RAW_STRICT_EQUAL (no function or
parameter; the same line stands in six other passes' scans: sharing noise).
