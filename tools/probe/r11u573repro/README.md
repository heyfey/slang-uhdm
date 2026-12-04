# r11u573repro — census heads 7 and 8: golden `constant`, ours an `operation` or a `func_call`

Implementer pass 573. Base fbfad2970 (the pushed head fea3398d6 plus the verified patch of
pass 571; slang v12.2, Surelog and UHDM v1.92, uhdm2rtlil v0.71).
No independent verifier has run yet.
Direction in every note: LHS / golden = Surelog v1.92, RHS = ours.
EQUAL = uhdm-cmp equal and STRICT_EQUAL; STRICT_NE = uhdm-cmp equal, strict differs;
NOT_EQUAL = uhdm-cmp differs.

## The head is several rules

The 24 target rows (12 tests, both modes) share a first differing field (golden `constant`,
ours an `operation` or a `func_call`), not a rule. Read one by one on the base:

| cluster | tests | first differing object (golden / ours) | rule | Surelog source | this pass |
|---|---|---|---|---|---|
| A: package struct parameter folded from a pattern-returning call | StructParamConstFunction, pkg_struct_param_const_function, pkg_struct_param_default_const_function | `child`'s / `leaf`'s definition `param_assign Cfg` Rhs: `constant` 130-bit BIN / `func_call (default_cfg)` re-emitted from the package initializer | a module parameter read of a package parameter takes the package's complex value, which evalFunc has folded to the pattern's BIN constant | Surelog src/DesignCompile/CompileExpression.cpp:1075 (`pack->getComplexValue`), UHDM templates/ExprEval.cpp:8705-8717 and foldPatternToConstant :2702-2719 | § pkgStructCallRefFolds573 |
| B: the elaborated parameter fold's poison model predates v1.92 | FuncInModule, packed_func_formal_elem_width | FuncInModule: `next_data`'s range left `constant` INT:2 / `operation` over `func_call (get_next_n)`; packed_func_formal_elem_width: elaborated `param_assign NEXT` `constant` UINT:2 / `func_call (gnn)` | v1.92 folds a const call whose body reads a select of a function-scope value through a comparison, a ternary condition or a bitwise operator | measured: grid PO, and tools/probe/r10rgg12repro/cells/abl1 re-run on v1.92 (every row va to ve folds, with the right values) | § elabParamCallFoldsPoison573 |
| C: struct built by member writes through nested calls | ff_nested_cfg_guard | `child`'s definition `param_assign CFG` Rhs: `constant` 130-bit BIN / `func_call (buildCfg)` over `setUserCfg()` | the evalFunc member-leftover assembly (the memLeft post-pass, § pkgStructFuncAssembleBin family) with a struct formal fed by another package parameter's call, under an import of the package | not decoded | residue |
| D: import copy of a nested size cast | DivisionOfSize | definition listing's import copy `work@top.PartInvDefault` Rhs: `constant` UINT:1 size 3 with a logic_typespec, param value UINT:1 / `operation` `3'(3'(3'h1))` | the materialized import copy of a package parameter whose size-cast initializer folds | not decoded | residue |
| E: `-0.0` of a real localparam | real_param_condition | `param_assign N` Rhs: `constant` UINT:0 size 32 with the real_typespec / `operation` minus over REAL:0.0 | not ExprEval's vpiMinusOp arm (that one writes INT or REAL) | not decoded | residue |
| F: genvar substitution inside a pattern of a generate-scope assignment | genfor_local_unpacked_array_pattern_assign | `g_groups[0]`'s `assign mux_in = '{a_i[g*4 +: 4], ...}`, the indexed part select's base: `constant` INT:0 size 64 unparented / `operation` `g*4` | the genvar is substituted in a pattern element of an elaborated generate-scope continuous assignment | not decoded | residue |
| (large) | ibex_dummy_instr, ibex_if_stage, prim_lfsr_perm | not read (the brief: do not sink into them) | | | residue |

## Law 1 — § pkgStructCallRefFolds573 (switch R11U573_STRUCTCALLREF_OFF)

`CompileExpression` resolves `pkg::NAME` through the package's complex value
(CompileExpression.cpp:1075). For a package parameter whose initializer is a call of a function
that leaves an assignment pattern over its formals as its return value, evalFunc has already
folded that pattern to the BIN constant it denotes (ExprEval.cpp:8705-8717, foldPatternToConstant
:2702-2719: BIN at the struct width; this is the constant § pkgElabCallFoldWide526 writes in the
elaborated package listing). Measured on grid SP:

- the definition listing of the reading module (`parameter p::cfg_t C = p::DC`) holds that
  constant at the qualifier's span, decompile the bare bits, size W, vpiBinaryConst, its
  ref_typespec named after the listing (`work@child`) and bound to the struct typespec;
- the elaborated listing holds it at the whole read, decompile `<W>'b<bits>`, and the parameter
  object carries the BIN value;
- an override whose actual is a bare reference to such a parameter (`child #(.C(L))` with
  `localparam p::cfg_t L = p::DC`) is that value, `<W>'b<bits>` BIN, where ours wrote the wide HEX
  of § the generic wide arm (sp02, sp08; StructParamConstFunction `u_c.Cfg`);
- a module localparam initialised by a direct call of such a function (`localparam p::cfg_t L =
  p::mk(5, 9)`, sp13) is, in the elaborated listing, the same BIN at the whole call with decompile
  `<W>'b<bits>`; ours wrote UINT:0 with the decimal of the value.

Implementation: src/ParamEmit.cpp, `callReturnsPattern573` (one non-declaration statement in the
body: `return '{...}` or `<name> = '{...}`), the reading-parameter block before `pa->Rhs(rhs)`,
the override arm before the wide HEX arm, and the direct-call arm in the elaborated call fold
chain; state `structCallRefConsts573()` in src/law/LawState.h (the constants this law wrote, read
by the override arm). Abstains: 64 bits or fewer (sp05: a different encoding, residue), a builder
that writes a member of its own result (sp04, § pkgElabCallFoldWide526 keeps the call), member
writes (sp07, already EQUAL through the leftover assembly), an unqualified read after an import
(sp03) and a qualified read in a module that imports the package (sp12): both are the import
copy's territory (§ elabAggFoldYCopyDefNamed163), residues.

## Law 2 — § elabParamCallFoldsPoison573 (switch R11U573_PARAMPOISON_OFF)

`subroutinePoisonsEvalFunc` and § elabParamCallCmpPoison12 (r10rgg8, r10rgg12) kept an
elaborated parameter's const call symbolic when the body reads a select of a function-scope value
through a comparison, a ternary condition or a bitwise / logical operator. That was measured on an
older Surelog. On v1.92 golden folds every such call: PO po01 (`acc += ((a[i] != 0) ? 1 : 0)`,
rggen's get_next_n), po02 (the same over a local copy), po03 (`a[i] & 8'h3`), po07 (accumulator
declared, then written) hold the constant in the param_assign, in a range bound reading it and in
a continuous assignment reading it; the r10rgg12 ablation cell abl1 re-run on v1.92 folds every row
it kept. The model is dropped for the elaborated parameter fold (the `csub9` fold gate) and for
§ elabParamCallCmpPoison12's symbolic test (`elabParamCallSymbolic`). Other readers of
`subroutinePoisonsEvalFunc` (srlgEvalFuncFolds, srlgParamCallUnvalued) are unchanged: no grid
cell reached them.

## Grid (golden = Surelog v1.92; pristine = the base binary, new = this pass)

Gate cases: tests/probe/r11u573repro/cases (SP, PO, each with a LAW file). Evidence and residues:
tools/probe/r11u573repro/cases. Driver: `grid.sh <work dir> <case dir>...` (SLANG_UHDM names the
binary).

| case | pristine | new |
|---|---|---|
| SP/sp01_port_default | NOT_EQUAL | EQUAL |
| SP/sp02_body_lp_override | NOT_EQUAL | EQUAL |
| SP/sp06_pattern_ctrl (control: pattern, no call) | EQUAL | EQUAL |
| SP/sp07_local_member_writes (control: member writes) | EQUAL | EQUAL |
| SP/sp08_two_level | NOT_EQUAL | EQUAL |
| SP/sp09_return_pattern | NOT_EQUAL | EQUAL |
| SP/sp10_override_pattern_ctrl (control) | EQUAL | EQUAL |
| SP/sp11_override_literal (definition listing default) | NOT_EQUAL | EQUAL |
| SP/sp13_module_direct_call | NOT_EQUAL | EQUAL |
| PO/po01_formal_cmp_tern | NOT_EQUAL | EQUAL |
| PO/po02_local_cmp_tern | NOT_EQUAL | EQUAL |
| PO/po03_formal_bitand | NOT_EQUAL | STRICT_NE type (as the po04 control) |
| PO/po04_formal_plain_add (control: no poison) | STRICT_NE type | STRICT_NE type |
| PO/po05_formal_logand (control: not poisoned) | STRICT_NE type | STRICT_NE type |
| PO/po06_no_select (control) | STRICT_NE file | STRICT_NE file |
| PO/po07_local_decl_then_write | NOT_EQUAL | EQUAL |
| tools SP/sp03_unqual_import | NOT_EQUAL | NOT_EQUAL (residue) |
| tools SP/sp04_self_member_write (law abstains) | NOT_EQUAL | NOT_EQUAL (residue) |
| tools SP/sp05_narrow | NOT_EQUAL | NOT_EQUAL (residue) |
| tools SP/sp12_positional_pattern | NOT_EQUAL | NOT_EQUAL (residue) |
| tools SP/sp14_member_read | NOT_EQUAL | NOT_EQUAL (residue) |
| tools SP/sp15_member_read_pattern_ctrl (control) | EQUAL | EQUAL |
| tools SP/sp16_member_read_literal_ctrl | NOT_EQUAL | NOT_EQUAL (residue) |
| tools PO/po01..po06 (with `assign w = P`) | po01-03 NOT_EQUAL | STRICT_NE (the read's typespec, see below) |

The PO controls' strict difference (po04, po05, po06, pristine and new) is not this law: a fold
whose function body is a plain accumulation carries another typespec in golden.

Switch-off identity: with R11U573_OFF=1, and with both law switches set, the new binary writes
databases byte-identical to the pristine binary's on all 37 grid cells (tests/probe and tools
cases, and the PO variants).

## Residues (first differing object after this pass)

- SP sp03 / sp12 (an import of the package in the reading module): elaborated `param_assign C`
  Rhs: golden the constant at C's own param_assign, decompile `<W>'b<bits>`; ours the import
  copy's constant (§ elabAggFoldYCopyDefNamed163 re-parents to DC's param_assign, bare-bits
  decompile; sp03 keeps the func_call). Golden's import copy `DC` in the elaborated module listing
  also decompiles `<W>'b<bits>` where ours writes the bare bits. Not landed: the import copy is
  shared with the 163 / 140 / 264 machinery.
- SP sp14 / sp16 (pkg_struct_param_default_const_function's next divergence): an elaborated
  continuous assignment reading a member of a struct parameter whose value is a BIN constant
  (`assign w = C.b;`): golden folds it to the member's bits (BIN, bare-bits decompile, the member's
  width, the member's typespec, no location); ours keeps the hier_path. A pattern-valued parameter
  (sp15) folds to the pattern element and is EQUAL. Not decoded on the Surelog side.
- SP sp05 (64 bits or fewer): the package's elaborated Rhs is BIN at 32 with the bare bits in
  golden, UINT in ours (the § pkgElabCallFoldWide526 residue ws02).
- SP sp04: the law abstains (golden keeps the call); the first difference is the typespec of the
  call's argument constant in the child's definition listing.
- FuncInModule (now STRICT_NE, one field): NEXT_N's folded Rhs ref_typespec binds the function
  local `int next_n` (golden 55:5), ours the parameter's `int` (67:15). po07 has the same body
  shape and is EQUAL: the distinguisher is not the local's declaration form (the actual is
  OFFSET_LIST, a parameter whose own Rhs is a kept call over a multidimensional parameter).
- packed_func_formal_elem_width: next divergence `assign s0 = SUB[0];` in the elaborated module:
  golden `constant` 16'b0000000000000010, ours the bit_select of the multidimensional parameter.
- ff_nested_cfg_guard, DivisionOfSize, real_param_condition,
  genfor_local_unpacked_array_pattern_assign: unchanged, see the cluster table.

## Movers

On/off byte scans (tools/probe/r11u573repro/onoff.py, slang-uhdm only, every row of the surelog
and uhdm2rtlil corpora in both modes and every probe case, fence-filtered; 42662 rows each):

- R11U573_STRUCTCALLREF_OFF: 12 rows differ, exactly the predicted ones: StructParamConstFunction
  (surelog, both modes), pkg_struct_param_const_function and pkg_struct_param_default_const_function
  (uhdm2rtlil, both modes) and the six SP cases of this pass that move (sp01, sp02, sp08, sp09,
  sp11, sp13). No other probe case.
- R11U573_PARAMPOISON_OFF: 54 rows differ. Predicted: FuncInModule, packed_func_formal_elem_width,
  Rggen, the PO cases and the old rggen cells (r10rgg6repro, r10rgg7repro, r10vrgg5repro,
  r10vrgg6repro, 34 cells, all NOT_EQUAL in results/golden_probe.csv). Not named beforehand:
  MultiDimParamFuncCall (`NEXT`), const_func_case_chain (`CONV_INT`) and func_upto (`C_CONST` in the
  deep generate scopes): the same law (traced), and golden folds each of them. Every mover moved
  toward golden: 30 of the 34 old cells became uhdm-cmp equal; the others, and the six corpus rows
  (all CMP_NOTEQUAL before and after), have a smaller dump difference (Rggen 486388 -> 486124
  lines, func_upto 139643 -> 123253, const_func_case_chain 1196 -> 1099, MultiDimParamFuncCall
  362 -> 315) and a first divergence that is the same object or a later one.

Target rows after this pass (verify_golden, --filter):

| row | base | new |
|---|---|---|
| StructParamConstFunction (both modes) | CMP_NOTEQUAL | EQUAL |
| pkg_struct_param_const_function (both modes) | CMP_NOTEQUAL | EQUAL |
| FuncInModule (both modes) | CMP_NOTEQUAL | STRICT_NOTEQUAL line (one object, above) |
| pkg_struct_param_default_const_function (both modes) | CMP_NOTEQUAL | CMP_NOTEQUAL (moved: the member-read residue) |
| packed_func_formal_elem_width (both modes) | CMP_NOTEQUAL | CMP_NOTEQUAL (moved: the `SUB[0]` residue) |
| the seven others | CMP_NOTEQUAL | CMP_NOTEQUAL (untouched) |

## Full gate (tests/sweep.sh, the frozen binary of this pass, base fbfad2970 baselines)

    probe       regressions=0 conversions=4 changes=29 only-fresh=69 only-committed=0
    surelog     regressions=0 conversions=2 changes=2 only-fresh=0 only-committed=0
    uhdm2rtlil  regressions=0 conversions=8 changes=0 only-fresh=0 only-committed=0
    downstream  regressions=0
    svtests     regressions=0 conversions=0 changes=0

This pass: surelog StructParamConstFunction (both modes) CMP_NOTEQUAL -> CMP_EQUAL, FuncInModule
(both modes) CMP_NOTEQUAL -> STRICT_NOTEQUAL line(1); uhdm2rtlil pkg_struct_param_const_function
(both modes) CMP_NOTEQUAL -> CMP_EQUAL; probe r10vrgg6repro/cells/v_paramport_default NOT_EQUAL ->
EQUAL and 29 old rggen cells NOT_EQUAL -> STRICT_NOTEQUAL (line); the 16 cases of this pass
(only-fresh: 12 EQUAL, 4 STRICT_NOTEQUAL). The rest of the movement lines (uhdm2rtlil
func_casez_wildcard_items, func_local_dyn_indexed_partsel_write,
func_local_packed2d_outer_partselect, probe l05_function_body, b17_tf_bounds, f01 and 53
only-fresh cases) are pass 571's, on the base and not yet promoted.
