# r11u544: four laws from pass 539's census, ranks 14, 21 and 27 (Surelog v1.88)

Implementer pass. No independent verifier has run yet, and there was no full tests/sweep.sh run (the
master gates at landing). Taken at 84089ceea, rebased onto c862089fc (pass 542 landed); every number
below was measured at c862089fc against the control sweep of that commit and the pristine binary of that commit.
Direction in every note: LHS / `-` / golden = Surelog v1.88; RHS / `+` = ours.

## Heads taken (pass 539's census, tools/probe/r11u539repro/census.md)

| rank | head | tests | this pass |
|---|---|---|---|
| 27 | operation / operation / `vpiSize` | typedef_unpacked_array_elem_select, typedef_2d_unpacked_elem_select, pkg_param_cast_width | § patOpSizeRun544 + § patOpUnpackedElemWidth544: the two typedef tests to CMP_EQUAL, strict-equal (4 rows); pkg_param_cast_width is another face (a cast inside a TAGGED pattern of a package parameter, golden sizes it 256 in the top listing; residue) |
| 14 | constant / operation / `vpiSize` | typeparam_cast_bound_type, TypeParamCastBoundType, genvar_exprfold_ancestor_shadow, fold_one_bit_op_width | § elabConnCastFoldReduced544: typeparam_cast_bound_type and genvar_exprfold_ancestor_shadow to CMP_EQUAL, strict-equal (4 rows); TypeParamCastBoundType to STRICT_NOTEQUAL (fullname of a ref_typespec, `...sid_i.sid_t` vs `...sid_i`); fold_one_bit_op_width is the concat-fold face (residue, below) |
| 21 | func_call / <null> / under assignment | genscope_func_stream_slice_param, genscope_func_typedef_multirange, prim_lfsr_perm | § defGenCallKeepsArgs544: the head moves on all three (next: a gen-scope logic_var / typedef inside the gen block for the first two; a 160-bit BIN constant for prim_lfsr_perm) |
| 31 | ref_typespec / <null> / under ? | array2d_enum_struct_row_default, array_default_struct_enum_member, array_elem_field_write_whole_default | not taken (residue, below) |
| 28 | package / package / `vpiName` | enum_funcsized_member_replication, PackedEnumArrayPattern, param_dyn_elem_select | not taken (residue, below) |

## Laws

`R11U544_OFF` drops all four.  On all 64 grid cases, `R11U544_OFF` and the four switches set together
each give databases byte-identical to the pristine c862089fc binary's (128 pairs, 0 differ).

| law | switch | site | Surelog | rule |
|---|---|---|---|---|
| § patOpSizeRun544 | R11U544_PATSIZERUN_OFF | src/ExprEmit.cpp, the SimpleAssignmentPattern arm's re-emitted stamp (§ inlineUnpackedArrayPatternNoFirstSize91's site) and `patOpReduces544` | CompileHelper::expandPatternAssignment (CompileHelper.cpp:6048-6080): per operand `reduceExpr`, `get_uvalue`, then `adjustOpSize` (writes VpiSize), then `if (invalidValue) return` — the flag is never reset | An elaborated outermost positional pattern sizes EVERY operand up to and including the first one Surelog cannot reduce, not operand 0 only. Reducible: literals, integral value parameters and genvars, unary / binary / conditional operators, casts and user calls over them. Abstains: a parameter initializer, an unbased fill past operand 0 (adjustUnsized rewrites its value), an unpacked-struct target (probe v11u420repro VT/vt10, r11u134repro ca/ca01), an inline unpacked array (law 91). |
| § patOpUnpackedElemWidth544 | R11U544_PATUNPELEMW_OFF | same stamp | adjustOpSize's `uhdmarray_typespec` arm (CompileHelper.cpp:5567-5579): `Bits(Elem_typespec)` | Over a TYPEDEF'd unpacked array the operand width is the typedef's innermost element (`typedef int unsigned perm_t [R][W]`: a row pattern is sized 32), and an element that is itself a typedef is the element (`typedef row_t tab_t [2]`: 128). We wrote slang's bit width, 0 for an unpacked row. |
| § elabConnCastFoldReduced544 | R11U544_CONNCASTFOLD_OFF | src/ExprEmit.cpp, the Conversion arm after § elabConnWrittenCastFold83 | NetlistElaboration::high_conn_ recompiles the actual with Reduce::Yes (NetlistElaboration.cpp:1527-1530); UHDM ExprEval vpiCastOp (templates/ExprEval.cpp:5615-5928): a type parameter resolves by name in the instance (:5664-5711); integer_typespec arm `UINT:<v & mask>`, size = width, 64-bit mask `~0`; logic_typespec arm the same at the typespec's width; int_typespec arm `UINT:<(int32)v>` size 64 | An elaborated port actual's cast whose operand reduces (a parameter expression, a genvar) folds to a location-carrying constant with the cast's span; so does a cast to a typedef / type parameter of a logic vector, literal operand included (law 83 refuses those). Abstains: a bare SIGNED parameter under a size cast (golden mints `INT:` plus a signed logic_typespec: g14 e, i), a negative value (g14 q), a width over 64, enum / struct targets, `signed'()` (g14 k), a call argument, a part-select bound. |
| § defGenCallKeepsArgs544 | R11U544_DEFGENCALLARGS_OFF | src/ExprEmit.cpp, the GenerateBlock branch of the unlinked call (§ defGenCallPkgLastResort514's site) | CompileHelper::compileTfCall (CompileHelper.cpp:4620-4760) compiles the written arguments whether or not getTaskFunc found the function | A definition-view call to a function declared in a generate block is unlinked but carries its arguments. |

## Grid (tests/probe/r11u544repro/cases, residues in tools/probe/r11u544repro/cases; `grid.sh`)

Pristine -> this pass, uhdm-cmp / strict (EQ/NE).  No cell moved away.

| grid | cells | pristine EQ | this pass EQ | moved toward golden | residues (first divergence) |
|---|---|---|---|---|---|
| g27 pattern operand size | 17 | 3 | 16 (n strict NE: a typedef ref fullname) | 13 | o: `ref_typespec (row_t)` naming of a typedef-of-typedef (size fixed) |
| g14 cast in a port actual | 17 | 1 | 13 | 12 | e, i (bare signed param: INT + signed typespec), k (`signed'`), q (negative) |
| g21 gen-local function call | 7 | 1 | 2 | 1 | a, d, e, f, g: a typedef declared in the generate block (gen_scope vpiTypedef) |
| g14c concat fold (not taken) | 6 | 2 | 2 | 0 | a, c, d, f: an elaborated cont_assign concat of reducible operands folds to a location-less BIN constant |
| g28 package typedef of an enum packed array (not taken) | 8 | 0 | 0 | 0 | the definition listing omits the typedef; the top listing is a packed_array_typespec with a TypedefAlias to an unnamed copy (pass 111's FACE 3 shape with an enum element) |
| g31 struct localparam read in a `default:` pattern (not taken) | 9 | 6 | 6 | 0 | a, c, g: golden replaces the definition param_assign Rhs by the flattened pattern (getValue, CompileExpression.cpp:1340-1365) and spans the struct typespec to the reader's line |

## Rows (verify_golden.py --mode both, c862089fc control)

Predicted movers (by name, from the pristine dumps): typedef_unpacked_array_elem_select,
typedef_2d_unpacked_elem_select (law 27 + elem width), typeparam_cast_bound_type, TypeParamCastBoundType,
genvar_exprfold_ancestor_shadow (cast fold), the three rank-21 tests (head moves, not equal).  Observed:

| corpus | rows | result |
|---|---|---|
| uhdm2rtlil, the 14 head tests, both modes | 28 | CONVERSION 8: typedef_unpacked_array_elem_select, typedef_2d_unpacked_elem_select, typeparam_cast_bound_type, genvar_exprfold_ancestor_shadow, default + testflags, CMP_NOTEQUAL -> CMP_EQUAL, strict-equal; regressions 0 |
| Surelog suite, TypeParamCastBoundType, PackedEnumArrayPattern | 4 | CHANGE 2: TypeParamCastBoundType CMP_NOTEQUAL -> STRICT_NOTEQUAL (fullname); regressions 0 |
| probe boundary: every probe case whose source holds a positional pattern, a cast in a connection or a generate-block function (2745) plus 300 random (`sample.py`, seed 544) | 3017 | regressions 0, conversions 0, changes 0 |
| uhdm2rtlil boundary, 60 random CMP_EQUAL tests, both modes | 120 | regressions 0 |
| sv-tests boundary, 40 random | 40 | regressions 0 (EQUAL 40) |
| this pass's probe cases (tests/probe/r11u544repro) | 31 | EQUAL 30, STRICT_NOTEQUAL 1 (g27 n_td_elem_typedef, fullname of a typedef ref) |
| downstream (break check only), the 7 head tests + 20 random | 27 | 0 verdicts changed against the control (genscope_func_stream_slice_param and genscope_func_typedef_multirange DIVERGENT, prim_lfsr_perm EQUIVALENT, as before) |

An earlier build fired § patOpSizeRun544 on unpacked-struct targets and regressed two probe cases
(r11u134repro/grid/ca/ca01: golden keeps 64 on a nested `'{1'b1, 1}`; v11u420repro/cases/VT/vt10: a
string operand of width 0); the law now abstains on an unpacked-struct target and never writes a zero
width past operand 0.  Both read EQUAL on the final binary.

## Residues (first divergence on the final binary)

- pkg_param_cast_width (rank 27): `NSPrefixW'(...)` inside a TAGGED pattern member of a package
  parameter; golden sizes the cast operation 256 in the top package listing and the module's elaborated
  default reads `kmac_pkg::AppCfgLcCtrl` as a ref_obj where we inline the pattern.
- fold_one_bit_op_width (rank 14): g14c, the elaborated cont_assign concat of reducible operands.
- rank 21: the gen-scope typedef layer (g21 a/d/e/f/g) and prim_lfsr_perm's 160-bit BIN constant.
- ranks 28, 31: g28, g31 above.
