# Pass 654 (r11u654repro): when golden folds a name or a call to its value

Implementer pass on base ba5be75b3 (slang v12.2, Surelog and UHDM v1.96,
uhdm2rtlil v0.71.4). Direction everywhere: LHS / `<` / golden = Surelog;
RHS / `>` = ours.

Two laws, both switched:

| Law | Switch | Site |
|---|---|---|
| § varInitPatEnumFold654 | `R11U654_VARINITPATENUM_OFF` | src/ExprEmit.cpp, `emitExpr` NamedValue arm (the fold); src/ModuleEmit.cpp, the struct-variable size adjust next to § structPosInitElemBits601; src/law/LawState.h `enumFoldSize654` |
| § keyValuePatKeepsSize654 | `R11U654_KEYVALPATSIZE_OFF` | src/ExprEmit.cpp, `SimpleAssignmentPattern`, the outermost-element resize |

`R11U654_OFF` drops both.

## 1. The six targets by cause

Read by dumping golden and ours (control sweep of ba5be75b3), paths
stripped, and by `uhdm-strictcmp`. Both modes read alike in every target.

| Test (rows) | First difference, view | Cause | Taken |
|---|---|---|---|
| PatternIndexKeyArray (s:/d, s:/t) | elab view, `pair_t va[int] = '{10:'{OFF, "switch10"}, ...}`: golden `constant` INT:1 size 64 for `OFF`, ours `ref_obj`; then the string `"switch10"` golden size 64, ours none | (a) an enum constant that is an element of a variable initializer's pattern is folded (§ varInitPatEnumFold654); (b) a positional pattern that is the value of an index key is nested: its elements are not resized to the element type (§ keyValuePatKeepsSize654; the string was resized to `string`'s width 0) | yes: both rows STRICT_EQUAL |
| yosys_issue_4318_package_param_cross_ref (u:/d, u:/t) | `test1 = my_const::MY_CONST;` in a package function: golden `constant` UINT:5 size 32 (the elaborated package's param_assign Rhs, cloned, unparented, no typespec) in both package views, ours a `ref_obj` bound to the def Rhs | (c) a package-QUALIFIED parameter in a PACKAGE subroutine body folds (Surelog's Package_scope arm, CompileExpression.cpp:3667-3709, m_elabMode); bare `MY_CONST` of the own package stays a ref (grid cases/qp: pkgfn_own_bare equal, pkgfn_own_qual folds); a module function body already folds (qp/modfn_int equal). Behind it two more: (d) when a module calls the function, golden's TOP-package copy of that constant gains a typespec to the function's return type and the cont_assign value points to the return type (ours: the parameter's type; qp/pkgfn_called vs pkgfn_int); (e) `test2::test2()` returning an `int` localparam is INT:5 / vpiIntConst in golden, ours UINT:5 | no: (c) is provable on cases/qp but alone converts nothing here, (d) and (e) are two more causes in the call evaluator (the same code as caCopyCallValueTs651 of pass 651 is moving); grid kept for the next pass |
| func_default_args (u:/d, u:/t) | elab `assign y1 = g(4);` (q defaults to 3): golden `constant` UINT:7, ours keeps the `func_call` | (f) UHDM v1.96's ExprEval::evalFunc binds omitted trailing arguments to their defaults (templates/ExprEval.cpp:8877-8897): the older law evalFuncOmittedDefaultKeepsCall196 now keeps calls golden folds (its own DF cases all differ from golden now; with its switch set the DF cells fall to 6-22 lines); behind it (g) a folded call's const type follows the evaluated operands (UINT for literal arguments, `g(4, 5)` golden UINT:9, ours INT:9; DF/d01 `f(1, 3)` too) and (h) `localparam int G = g(1)` typespec, pass 651's ground | no: (f) needs (g) to convert anything and the row needs pass 651; (f) and (g) are a pass of their own (the evaluator's value typing), not taken here |
| func_struct_array_member_cond_write (u:/d, u:/t) | a package function's `part_access_t [NumPart-1:0] acc` local and return: golden keeps the range `NumPart-1` as an operation over a bound ref_obj and the element as a `struct_var`, ours folds the range to 3 and writes a `logic_var` | packed array of a struct typespec written as a logic typespec with folded bounds: pass 653's ground (struct or packed-array typespec where ours writes a logic one) and 648's (packed-array bounds) | no: another pass's ground |
| unit_scope_param_slice (u:/d, u:/t) | elab gen-scope `assign y = {base_reg, RST_VAL[ZERO_BITS +: RO_BITS]};`: golden keeps unbound `ref_obj`s for the `$unit` parameters ZERO_BITS / RO_BITS, ours folds them | (i) a `$unit` parameter as an indexed part-select base and width in a generate-scope cont_assign stays an unbound ref (the always_ff in the same scope binds WR_BITS to the parameter); tail: `ALL_W'(...)` size casts golden types with `unsupported_typespec (ALL_W)` that ours lacks, a nameless ref_typespec of `y` | no: at least three causes, none sharing this pass's question beyond (i); not read further |
| ff_nested_cfg_guard (u:/d, u:/t) | `parameter cfg_t CFG = cfgp::CFG` (CFG = buildCfg(setUserCfg())): golden a 130-bit BIN `constant`, ours the `func_call` chain; 3700 dump lines behind it | (j) a struct parameter whose package value is a call of a call folds in golden; the tail (typespec owners of every member) is long | no: tail too long for one pass |

## 2. § varInitPatEnumFold654

Golden's rule, read on the grid (cases/pk, both modes): an enum constant
written as an element (positional, replicated) or a key value (index key,
`default:`, member key) of an assignment pattern that is the declaration
initializer of a variable of a module, an interface or a package is
substituted by its value: the enum_const's own stored value and decompile
(INT:1 for an implicit member, UINT:7 for `OFF = 7`, HEX:A / `4'hA` for
`4'hA`), at the name's span, unparented except under a member key. Its
size is the enum_const's (64 for an `int` enum, 2 for `logic [1:0]`) unless
the pattern adjust sizes it: an outermost positional element of an
integral array takes the element width (arr_enum_pos 32), an outermost
positional element of an unpacked struct whose every member has a width
takes Bits(struct) (sv_enum_byte 40, sv_lenum_byte 10, sv_byte_enum 40,
sv_enum_enum 64), exactly as an unsized literal does there
(structPosInitElemBits601).

Surelog: elabSignal compiles the initializer with Reduce::Yes against the
instance (NetlistElaboration.cpp:2461); compileAssignmentPattern forces
Reduce::Yes for its elements (CompileExpression.cpp:4750-4753), whose name
arm answers an enum constant with its value (instance->getValue, :3820).

| Clause | Pair or residue |
|---|---|
| B: an element or key value of a pattern, not the whole initializer | pk/arr_enum_one (`switch_e v[1] = '{OFF}`: constant) vs pk/enum_var (`switch_e v = OFF`: ref_obj) |
| B: a declaration initializer, not a procedural assignment | pk/struct_var vs pk/proc_struct (`initial v = '{OFF, ...}`: ref_obj) |
| B: a module (interface, package) variable, not a subroutine local | pk/struct_var vs pk/func_local (ref_obj) |
| B: not a procedural block's static local | pk/struct_var vs pk/block_static (ref_obj) |
| B: not a class property | pk/struct_var vs tools pk/class_prop (ref_obj; the cell differs elsewhere, base and patched alike) |
| B: the name is an enum constant | pk/struct_var vs tools pk/struct_var_var (a variable: ref_obj) |
| B: size Bits(struct) when every member has a width, own size otherwise | pk/sv_enum_byte (40) vs pk/sv_enum_str (64) |
| B: parented under a member key only | tools pk/struct_var_key (parent: the pattern) vs pk/struct_var (none) |
| A: inside another operation (`OFF + 1`) | tools pk/struct_var_expr: golden folds the whole operation to INT:2 at OFF's span |
| A: a parameter element | tools pk/struct_var_param, pk/assoc_struct_param: golden folds to UINT at 32 with a fresh int_typespec |
| A: generate-scope variable | tools pk/gen_struct_var: golden folds; ours writes no initializer at all there |
| A: interface variable, packed-struct variable | tools pk/iface_var, pk/packed_struct_var: ours writes a struct_net + net-decl cont_assign where golden lists a struct_var |
| A: a string first member | tools pk/sv_str_enum: the fold is right; the string before it is stamped at size 0 (base too) |

The same placements covered and equal: module array of enums (positional,
one element, replicated, `default:`, index keys on an associative array),
unpacked struct variable (positional, member-keyed residue above), arrays
of structs (positional, index keys, associative), a package variable (both
package views), an imported enum, a package-qualified `p::OFF` (the old
route folded it at 32; golden 64), explicit and hex enum values, a sized
enum, two instances of one module (sub_inst: the enum_const's size is
remembered by the member's declaration syntax, since the second instance
body's enumConstMap does not hold the enum_const).

## 3. § keyValuePatKeepsSize654

Golden's rule (cases/ks, both modes): a positional pattern written as the
value of a key of an enclosing pattern (`'{0: '{1, 2}, 1: '{3, 4}}`) is a
nested pattern: its elements keep their own size (64 for an unsized
literal, an 8-character string 64, `8'd1` 8), in a module variable, an
associative array, a function local and a procedural assignment; only an
outermost positional pattern sizes its elements at the element type
(`int va[2] = '{1, 2}`: 32). Ours emits key values with the outer
operation as parent and the positional-nesting flag clear, so the
outermost resize took them (int 32, byte 8, string 0).

| Clause | Pair or residue |
|---|---|
| B: the positional pattern's parent is a pattern operation (a key's value) | ks/arr2_idx (64) vs ks/arr1_pos (outermost: 32) |
| A: member-keyed nested pattern on the structured route | tools ks/member_int: golden 64 and unparented, ours 32 and parented; the site is not reached there |

Residues the law moved toward golden without making them equal (sizes 32
to golden's 64, nothing else): tools ks/ca_idx_int (cont_assign of a
packed array; the def view differs elsewhere), ks/param_idx_int (a
localparam), pk/assoc_struct_param.

## 4. Grid coverage and object counts

Grid: cases/pk 40 cells, cases/ks 18 cells (two more ks cells, a
`default:` key over a nested pattern, are rejected by slang and dropped), both modes (default and
--elabuhdm), pristine against final binary, every cell's objects listed
(idlist195) for golden, base and patched; per key (kind, name, line,
parent kind) the excess over golden.

| | default | --elabuhdm |
|---|---|---|
| cells | 58 | 58 |
| STRICT_EQUAL on the base | 10 | 10 |
| STRICT_EQUAL on the final binary | 42 | 42 |
| cells equal on the base and not on the final binary | 0 | 0 |
| cells with a key above both golden's and the base's count (idcmp NEW/RISE) | 0 | 0 |

Summed excess over golden, all 116 cells: base 210 objects, final 144.
The 42 equal cells (both modes) are tests/probe/r11u654repro/cases/{pk,ks};
the 16 that are not are under tools/probe/r11u654repro/cases with the
cause in the clause tables above. Switch-off: `R11U654_OFF=1` on the
final binary gives the base's bytes over every probe case (section 6).

## 5. Predicted movers

- surelog: PatternIndexKeyArray default and testflags convert
  (CMP_NOTEQUAL to EQUAL); no other row moves in status.
- uhdm2rtlil: no row moves in status (a filtered run of the 25 rows whose
  sources hold a pattern under a key, before the gate: 0 conversions, 0
  regressions).
- probe: the 42 new cases of this pass read EQUAL; no existing case moves.
- content scan: open rows with a module or package variable initialized by
  a pattern holding an enum constant, or a key over a positional pattern,
  may move in content toward golden; none is known by name.

## 6. Gate

Switch-off: `R11U654_OFF=1` on the final binary against the base binary,
every probe case (47182, single unit, no builtins): every database
byte-identical.

Gate: `tests/sweep.sh --corpus "probe surelog uhdm2rtlil"` on the frozen
final binary, once.

- probe: `regressions=0 conversions=0 changes=0 only-fresh=42` (the 42
  cases of this pass, all EQUAL).
- surelog: `regressions=0 conversions=2`: PatternIndexKeyArray default and
  testflags, CMP_NOTEQUAL to CMP_EQUAL (strictly equal, 157 and 67
  objects), as predicted.
- uhdm2rtlil: `regressions=0 conversions=0`, as predicted.
- The run exited 1 for a reason outside the stages: the law-index check
  at its start read a paragraph sign this README had put on another pass's
  law name. The sign is gone, and `scripts/law_index.py --check` now reads
  the index current. No binary or case changed.

Content scan against the control sweep of ba5be75b3: 89 pairs moved. 42
are the new probe cases. 2 are the PatternIndexKeyArray conversions. The other
45 (Surelog UVM rows and ibex/prim rows of uhdm2rtlil, both modes) are
checkout-path noise, as are the 3 raw-equal pairs outside the count
(Tnoc in both modes, and one probe case). The base binary, rerun on
each row's own command line in this checkout, writes the same bytes as
the final binary on every one of them. No open row moved in content.

## 7. Not taken, evidence kept

cases/qp (14 cells) is the grid of cause (c): a qualified package
parameter in a package subroutine body. Golden folds it to the elaborated
package's param_assign Rhs (int 32, untyped 64, `8'h5` HEX size 8) in both
package views, unparented, without a typespec, as an assignment Rhs, a
return value, an operand, in a task; own-package qualified folds, own
package bare stays a ref; a module function already folds on the base. A
pass that takes it also owns (d) and (e) of the yosys row.

No independent verifier has run yet (the verifier of pass 654 follows).
