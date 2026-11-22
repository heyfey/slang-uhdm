# r11u512repro: seven laws for v1.88's sv-tests rows (implementer pass 512)

Base c90079028 (v1.88 matrix; passes 494 to 511 landed). Direction in every
diff: LHS / `-` / golden = Surelog v1.88; RHS / `+` = ours. No independent
verifier has run on this pass yet.

## Verdict

sv-tests, the 51 open rows (all not-equal rows of the control except the
three known exceptions p733, p737, tnoc): **23 convert DIFFERENT -> EQUAL**,
27 stay DIFFERENT, 1 stays STRICT_NOTEQUAL (5.7.2). Predicted by name before
measuring: the same 23. 40 random EQUAL sv-tests rows: 40 EQUAL on both
binaries. Probe boundary (300 random gate cases, seed 512, plus 194 cases
whose source has a law's shape): pristine EQUAL 405 / STRICT_NOTEQUAL 31 /
NOT_EQUAL 58, patched EQUAL 443 / STRICT_NOTEQUAL 34 / NOT_EQUAL 17 (of 494):
41 movers, every one toward golden, none away.

## Laws

| law | switch | Surelog v1.88 source | rule | abstains |
|---|---|---|---|---|
| § logEquivIsIffOp512 | R11U512_IFFOP_OFF | 7f03cd70cd, UhdmWriter.cpp:252-257 getVpiOpType | `a <-> b` is operation vpiIffOp (68), was vpiEqOp (14); vpiIffOp has no prettyPrint row and is not in the reducer's switch, so the decompile table gives none and § caReduceOpKindGate276 stops at it like `->` | nothing (op type) |
| § asgExprDesugars512 | R11U512_ASGEXPR_OFF | fa0d4754d3, CompileExpression.cpp:2954-3020 (Variable_lvalue arm) | `( lv <op>= e )` used as an expression: operation(82) [lv, rhs], lv and a plain `=`'s rhs parented at the operation (a leaf constant too); a compound form's rhs is operation(<binary op>) at the same span over [a second read of lv, e], both parented at it | the statement form (an `assignment` object) |
| § packedStructSigned512 | R11U512_STRUCTSIGNED_OFF | af5d24c8da, CompileType.cpp:1797-1813 | `struct packed signed` writes VpiSigned on the struct_typespec; every struct_typespec copy carries it with VpiPacked | `unsigned`, plain, unions (no VpiSigned on union_typespec) |
| § indexKeyNamesPattern512 | R11U512_IDXKEYNAME_OFF | 1aa3f4a1d4, CompileExpression.cpp:4720-4733 | an array-pattern index key that is a bare integral literal (decimal or based: `1`, `2'd2`, `'h3`) names its tagged_pattern with the literal's text; its ref_typespec is named `<prefix>.<key>` | a parameter or expression key (k04: golden string_typespec, residue), the one-tick forms |
| § enumRangedExpands512 | R11U512_ENUMRANGED_OFF | c7e0a7860f, CompileType.cpp:1351-1460 (inline / module typedef), CompileHelper.cpp:875-1003 (typedef) | ranged members expand to name<i>; the running value follows an explicit member; an indexed constant is `INT:<base + (i - first)>`, decompile the digits, size the base width (64 without base): a DESCENDING range counts down (`enum {a=3, s[3:1], t}`: 4 3 2, t 7). Retires § enumRangedMemberSurelogVal412 | non-ranged members (slang's value) |
| § enumXzReplReduced512 | R11U512_ENUMXZREPL_OFF | 997a88ab53, CompileType.cpp:1392-1414, CompileHelper.cpp:905-930 | a member initialised by `{N{1'bx}}` / `{N{1'bz}}` (§ enumXzReplInitZero412's shape) takes the reduced constant: `BIN:` N x's (uppercase X) or z's (lowercase z), size N | a $unit enum (e06, residue) |
| § unitXzLitWidens512 | R11U512_UNITXZWIDEN_OFF | f5b4881cad, CompileHelper.cpp:4376-4450 adjustSize | the $unit half of § xzLitWidens503: a typed $unit parameter's sized binary literal holding x/z/? is x/z-extended to its own width, then zero- (sign-, `'s`) extended to the declared width: `BIN:`, decompile `<w>'b<v>`, size w, on the param_assign Rhs and the parameter value | untyped, same width, hex |
| § concatSelectNameless512 | R11U512_CATSEL_OFF | d5cf992412, CompileExpression.cpp:4019-4027, :5171-5201 compileSelectOnExpression | `{b, c}[9:6]` is a nameless part_select spanning the range, bounds unparented, Actual_group the concatenation (parented at it, spanning the whole primary); `{b, c}[9]` a nameless bit_select spanning the index. Precedes § concatRangeSelIsConcat401 | indexed part-selects and non-literal bounds (v11u401 CS vs01, residue) |

`R11U512_OFF=1` drops the pass. No per-pass state (LawState.h unchanged).

## Census of the 51 open rows (pristine c90079028, uhdm-cmp head; strict line for the STRICT row)

Script: `python3 tools/probe/r11u512repro/census512.py WORK ROWS OUT.json` over a
check_svtests.py work directory, UHDM_CMP and STRICT_CMP set.

| row | pristine first divergence (LHS golden -> RHS ours) | pass 512 law | status at 512 | residue |
|---|---|---|---|---|
| chapter-11/11.12--let_construct.sv | ref_obj -> ref_obj, `\|vpiName:a` |  | DIFFERENT | L: a let call is inlined as a CLONE of the body with every formal ref replaced by the actual (Surelog 3bf402654a, CompileHelper.cpp:4743-4820), the clone parented at the call site; ours hands back the let_decl body object itself (the v1.87 shape, emitLetInlined) |
| chapter-11/11.3.6--assign_in_exp-sim.sv | operation -> constant, `\|vpiParent:` | § asgExprDesugars512 | EQUAL |  |
| chapter-11/11.3.6--assign_in_exp.sv | operation -> constant, `\|vpiParent:` | § asgExprDesugars512 | EQUAL |  |
| chapter-11/11.3.6--assignment_in_expression-sim.sv | operation -> constant, `\|vpiParent:` | § asgExprDesugars512 | EQUAL |  |
| chapter-11/11.3.6--assignment_in_expression.sv | operation -> constant, `\|vpiParent:` | § asgExprDesugars512 | EQUAL |  |
| chapter-11/11.3.6--two_assign_in_expr-sim.sv | ref_obj -> operation, `\|vpiName:b` | § asgExprDesugars512 | EQUAL |  |
| chapter-11/11.3.6--two_assign_in_expr.sv | ref_obj -> operation, `\|vpiName:b` | § asgExprDesugars512 | EQUAL |  |
| chapter-11/11.4.12--concat_op-bit_select.sv | part_select -> operation, `\|vpiFullName:work@top` | § concatSelectNameless512 | EQUAL |  |
| chapter-13/13.4.3--const-function.sv | constant -> constant, `\|vpiSize:32` |  | DIFFERENT | F: untyped localparam folded from a constant function call: golden constant size 32 plus a ref_typespec to the function return typespec (int_typespec 20:10); ours size 64, no typespec |
| chapter-5/5.11-arrays-key-index.sv | tagged_pattern -> tagged_pattern, `\|vpiName:1` | § indexKeyNamesPattern512 | EQUAL |  |
| chapter-5/5.7.2-real-constants.sv | uhdm-cmp equal; strict `#125 value` |  | STRICT_NOTEQUAL | V: STRICT value(2), uhdm-cmp equal |
| chapter-6/6.19--enum_xx.sv | enum_const -> enum_const, `\|BIN:XXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXX` | § enumXzReplReduced512 | EQUAL |  |
| chapter-6/6.19.2--enum_sequence.sv | enum_typespec -> enum_typespec, `\|vpiName:step0` | § enumRangedExpands512 | EQUAL |  |
| chapter-6/6.19.2--enum_sequence_range.sv | enum_typespec -> enum_typespec, `\|vpiName:stop11` | § enumRangedExpands512 | EQUAL |  |
| chapter-6/6.20.3--parameter_type.sv | module_inst -> <null>, `under design` |  | DIFFERENT | M: a module_inst under design that golden lists and ours does not |
| chapter-7/structures/packed/signed.sv | struct_typespec -> struct_typespec, `\|vpiSigned:1` | § packedStructSigned512 | EQUAL |  |
| chapter-8/8.26.6.2--parameter_type_conflict.sv | module_inst -> <null>, `under design` |  | DIFFERENT | M: a module_inst under design that golden lists and ours does not |
| generated/binary_op/11.4.7--binary_op_log_equiv.sv | operation -> operation, `\|vpiOpType:68` | § logEquivIsIffOp512 | EQUAL |  |
| generated/easyUVM/top.sv | function -> <null>, `under func_call` |  | DIFFERENT | C: golden func_call binds a clone of the class method parented at the call (CompileDesign.cpp:287-346); ours has no function |
| generated/fx68k/fx68k.sv | constant -> constant, `\|vpiSize:32` |  | DIFFERENT | D: C-style unpacked dimension `nRam[ NANO_DEPTH]` (2483:29-39) sized from its folded constant (Surelog c99b16d9bd): golden vpiSize 32 |
| generated/hdlconv_std2017/hdlconvertor_std2017_p328.sv | constant -> constant, `\|vpiSize:32` |  | DIFFERENT | F (as 13.4.3: `localparam addr_width = clogb2(ram_depth)`, `function integer`) |
| generated/hdlconv_std2017/hdlconvertor_std2017_p469.sv | logic_net -> logic_net, `\|vpiName:a` |  | DIFFERENT | N: logic_net vpiName order (golden a, ours b) |
| generated/hdlconv_std2017/hdlconvertor_std2017_p488.sv | logic_net -> logic_net, `\|vpiName:clk` |  | DIFFERENT | N (golden clk, ours res) |
| generated/hdlconv_std2017/hdlconvertor_std2017_p489.sv | logic_net -> logic_net, `\|vpiName:en` |  | DIFFERENT | N (golden en, ours in2) |
| generated/hdlconv_std2017/hdlconvertor_std2017_p723.sv | ref_obj -> ref_obj, `\|vpiName:stim2` |  | DIFFERENT | R: ref_obj stim2 (5:6) golden vs stim1 (4:10) ours |
| generated/hdlconv_std2017/hdlconvertor_std2017_p729.sv | function -> <null>, `under package` |  | DIFFERENT | P: function p::f under package golden-only |
| generated/hdlconv_std2017/hdlconvertor_std2017_p780.sv | function -> <null>, `under package` |  | DIFFERENT | P |
| generated/logical_equivalence_operator_sim/11.4.7--logical_equiv_operator_0.sv | operation -> operation, `\|vpiOpType:68` | § logEquivIsIffOp512 | EQUAL |  |
| generated/logical_equivalence_operator_sim/11.4.7--logical_equiv_operator_1.sv | operation -> operation, `\|vpiOpType:68` | § logEquivIsIffOp512 | EQUAL |  |
| generated/logical_equivalence_operator_sim/11.4.7--logical_equiv_operator_2.sv | operation -> operation, `\|vpiOpType:68` | § logEquivIsIffOp512 | EQUAL |  |
| generated/logical_equivalence_operator_sim/11.4.7--logical_equiv_operator_3.sv | operation -> operation, `\|vpiOpType:68` | § logEquivIsIffOp512 | EQUAL |  |
| generated/rggen/rggen.sv | design -> design, `struct/order` |  | DIFFERENT | O: design struct/order (pristine SLANG_ONLY in the v1.87 baseline) |
| generated/scr1/scr1.sv | constant -> operation, `\|vpiDecompile:11` |  | DIFFERENT | S: constant (golden, decompile 11) vs operation (ours) at 36:16 |
| generated/simple_logical_operators_sim/11.4.7--simple_equiv_logical_operator.sv | operation -> operation, `\|vpiOpType:68` | § logEquivIsIffOp512 | EQUAL |  |
| generated/utd-sv/utd-sv_ctu_jtag_id.sv | logic_typespec -> int_typespec, `\|vpiParent:` |  | DIFFERENT | U: `parameter [9:1] id3_m = 9'b0;` golden an unlocated logic_typespec, ours a located int_typespec (grid PR p01, the bare shape, is EQUAL on both binaries: the context differs) |
| generated/utd-sv/utd-sv_ctu_mask_id.sv | logic_typespec -> int_typespec, `\|vpiParent:` |  | DIFFERENT | U: `parameter [9:1] id3_m = 9'b0;` golden an unlocated logic_typespec, ours a located int_typespec (grid PR p01, the bare shape, is EQUAL on both binaries: the context differs) |
| generic/number/number_test_10.sv | constant -> constant, `\|vpiDecompile:32'b0000000000000000000000000000000X` | § unitXzLitWidens512 | EQUAL |  |
| generic/number/number_test_11.sv | constant -> constant, `\|vpiDecompile:32'b0000000000000000000000000000000X` | § unitXzLitWidens512 | EQUAL |  |
| generic/number/number_test_12.sv | constant -> constant, `\|vpiDecompile:32'b0000000000000000000000000000000z` | § unitXzLitWidens512 | EQUAL |  |
| generic/number/number_test_13.sv | constant -> constant, `\|vpiDecompile:32'b0000000000000000000000000000xxxx` | § unitXzLitWidens512 | EQUAL |  |
| generic/number/number_test_14.sv | constant -> constant, `\|vpiDecompile:32'b0000000000000000000000000000zzzz` | § unitXzLitWidens512 | EQUAL |  |
| generic/typedef/typedef_test_0.sv | ref_typespec -> <null>, `under int_typespec` |  | DIFFERENT | T0: ref_typespec under int_typespec golden-only |
| generic/typedef/typedef_test_18.sv | typespec_member -> typespec_member, `\|vpiName:i` |  | DIFFERENT | T18: typespec_member name i, span 18:12 golden vs 18:8 ours |
| testbenches/uvm_agent_active.sv | func_call -> ref_obj, `\|vpiArgument:` |  | DIFFERENT | C: `X::type_id::create(..)`: golden func_call `X::create` at the class token with its arguments, bound to a clone of X::create carrying one param_assign per class parameter (the file-level `import uvm_pkg::*` parameters), CompileDesign.cpp:287-346; ours ref_obj (law 501 abstains, generic) |
| testbenches/uvm_agent_env.sv | func_call -> ref_obj, `\|vpiArgument:` |  | DIFFERENT | C: `X::type_id::create(..)`: golden func_call `X::create` at the class token with its arguments, bound to a clone of X::create carrying one param_assign per class parameter (the file-level `import uvm_pkg::*` parameters), CompileDesign.cpp:287-346; ours ref_obj (law 501 abstains, generic) |
| testbenches/uvm_agent_passive.sv | func_call -> ref_obj, `\|vpiArgument:` |  | DIFFERENT | C: `X::type_id::create(..)`: golden func_call `X::create` at the class token with its arguments, bound to a clone of X::create carrying one param_assign per class parameter (the file-level `import uvm_pkg::*` parameters), CompileDesign.cpp:287-346; ours ref_obj (law 501 abstains, generic) |
| testbenches/uvm_driver_sequencer_env.sv | func_call -> ref_obj, `\|vpiArgument:` |  | DIFFERENT | C: `X::type_id::create(..)`: golden func_call `X::create` at the class token with its arguments, bound to a clone of X::create carrying one param_assign per class parameter (the file-level `import uvm_pkg::*` parameters), CompileDesign.cpp:287-346; ours ref_obj (law 501 abstains, generic) |
| testbenches/uvm_monitor_env.sv | func_call -> ref_obj, `\|vpiArgument:` |  | DIFFERENT | C: `X::type_id::create(..)`: golden func_call `X::create` at the class token with its arguments, bound to a clone of X::create carrying one param_assign per class parameter (the file-level `import uvm_pkg::*` parameters), CompileDesign.cpp:287-346; ours ref_obj (law 501 abstains, generic) |
| testbenches/uvm_scoreboard_env.sv | func_call -> ref_obj, `\|vpiArgument:` |  | DIFFERENT | C: `X::type_id::create(..)`: golden func_call `X::create` at the class token with its arguments, bound to a clone of X::create carrying one param_assign per class parameter (the file-level `import uvm_pkg::*` parameters), CompileDesign.cpp:287-346; ours ref_obj (law 501 abstains, generic) |
| testbenches/uvm_scoreboard_monitor_agent_env.sv | func_call -> ref_obj, `\|vpiArgument:` |  | DIFFERENT | C: `X::type_id::create(..)`: golden func_call `X::create` at the class token with its arguments, bound to a clone of X::create carrying one param_assign per class parameter (the file-level `import uvm_pkg::*` parameters), CompileDesign.cpp:287-346; ours ref_obj (law 501 abstains, generic) |
| testbenches/uvm_scoreboard_monitor_env.sv | func_call -> ref_obj, `\|vpiArgument:` |  | DIFFERENT | C: `X::type_id::create(..)`: golden func_call `X::create` at the class token with its arguments, bound to a clone of X::create carrying one param_assign per class parameter (the file-level `import uvm_pkg::*` parameters), CompileDesign.cpp:287-346; ours ref_obj (law 501 abstains, generic) |

Remaining clusters by rows: C (testbenches 8 + easyUVM 1 = 9, the clone
road), N 3, F 2, M 2, P 2, U 2, then singletons L, D, R, O, S, T0, T18, V.

## Grids (tools/probe/r11u512repro/cases, EQUAL cases moved to tests/probe/r11u512repro/cases)

| grid | case | pristine | pass 512 |
|---|---|---|---|
| IFF | c01_cont | NOT_EQUAL | EQUAL |
| IFF | c02_proc | NOT_EQUAL | EQUAL |
| IFF | c03_param | NOT_EQUAL | NOT_EQUAL |
| IFF | c04_multibit | NOT_EQUAL | EQUAL |
| IFF | c05_paramimply | NOT_EQUAL | NOT_EQUAL |
| AE | a01_sub | NOT_EQUAL | EQUAL |
| AE | a02_add | NOT_EQUAL | EQUAL |
| AE | a03_plain | EQUAL | EQUAL |
| AE | a04_nested | NOT_EQUAL | EQUAL |
| AE | a05_operand | NOT_EQUAL | EQUAL |
| AE | a06_shift_var | NOT_EQUAL | EQUAL |
| AE | a07_plain_operand | EQUAL | EQUAL |
| AE | a08_select | NOT_EQUAL | EQUAL |
| AE | a09_func | NOT_EQUAL | EQUAL |
| SS | s01_signed | NOT_EQUAL | EQUAL |
| SS | s02_unsigned | EQUAL | EQUAL |
| SS | s03_typedef | NOT_EQUAL | EQUAL |
| SS | s04_union | EQUAL | EQUAL |
| SS | s05_param | NOT_EQUAL | NOT_EQUAL |
| IK | k01_one | NOT_EQUAL | EQUAL |
| IK | k02_sized | NOT_EQUAL | EQUAL |
| IK | k03_hex | NOT_EQUAL | EQUAL |
| IK | k04_param | NOT_EQUAL | NOT_EQUAL |
| IK | k05_paramarr | NOT_EQUAL | EQUAL |
| IK | k06_proc | NOT_EQUAL | EQUAL |
| IK | k07_struct | STRICT_NOTEQUAL #19 endcol | STRICT_NOTEQUAL #19 endcol |
| EN | e01_desc | NOT_EQUAL | EQUAL |
| EN | e02_pkg_base | NOT_EQUAL | EQUAL |
| EN | e03_anon_base | NOT_EQUAL | EQUAL |
| EN | e04_explicit_after | NOT_EQUAL | EQUAL |
| EN | e05_xz_int | NOT_EQUAL | EQUAL |
| EN | e06_xz_typedef | NOT_EQUAL | NOT_EQUAL |
| EN | e07_xz_z4 | NOT_EQUAL | EQUAL |
| EN | e08_xz_x16 | NOT_EQUAL | EQUAL |
| UX | u01_int_x | NOT_EQUAL | EQUAL |
| UX | u02_logic8_z1 | NOT_EQUAL | NOT_EQUAL |
| UX | u03_untyped | EQUAL | EQUAL |
| UX | u04_signed | NOT_EQUAL | EQUAL |
| UX | u05_samewidth | EQUAL | EQUAL |
| UX | u06_localparam_read | NOT_EQUAL | NOT_EQUAL |
| UX | u07_hex | EQUAL | EQUAL |
| CS | c01_proc | NOT_EQUAL | EQUAL |
| CS | c02_cont | NOT_EQUAL | EQUAL |
| CS | c03_func | NOT_EQUAL | EQUAL |
| CS | c04_operand | NOT_EQUAL | EQUAL |
| CS | c05_bitsel | NOT_EQUAL | EQUAL |
| CS | c06_bitsel_cont | NOT_EQUAL | EQUAL |
| PR | p01_implicit_range | EQUAL | EQUAL |

Gate cases (39, LAW file each): IFF c01 c02 c04; AE a01-a09; SS s01-s04;
IK k01 k02 k03 k05 k06; EN e01-e05 e07 e08; UX u01 u03 u04 u05 u07; CS c01-c06.

## Residues in the grids (first differing object, golden vs ours)

- IFF c03, c05: an elaborated parameter folded from `<->` / `->`: golden keeps the operation (operands substituted), ours folds to a constant; the same on both binaries and for `->`, so not this law.
- SS s05: a signed struct parameter `P = 8'hc8`: golden `HEX:c8`, ours `INT:-56` (pristine too).
- IK k04: a parameter key `'{K:5}`: golden string_typespec `K`, ours integer_typespec INT:2 (pristine too). k07: struct_var endcol (pristine too).
- EN e06: a $unit typedef enum `tb={32{1'bx}}`: golden `BIN:` 32 X and decompile 32 X, ours lowercase and `{32{1'bx}}` (the computed-init arm).
- UX u02, u06: a $unit parameter read in a module variable's initializer: golden keeps the ref_obj under the var (vpiExpr), ours folds (pristine too).
- PR p01: EQUAL on both binaries (the utd-sv parameter shape alone; residue U needs its context).

## Movers

sv-tests (measured, 51 + 40 rows, check_svtests.py --filter): the 23 rows of
the census table marked with a law, DIFFERENT -> EQUAL; nothing else moves.

Probe (measured on the 494-case boundary, check_probe.py --filter), all
NOT_EQUAL on the pristine binary:
- to EQUAL (38): r11u107repro/grid/t11_tp_struct_signed, r11u130repro/grid/g8/k01_struct_signed, r11u130repro/grid/g8/k02_struct_signed_sub, r11u130repro/grid/g8/k07_iface_struct_signed, r11u141verify/cases/p130_ifsukw/i02_iface_in_gen, r11u141verify/cases/p130_susign/k04_program_struct, r11u146repro/grid/tp/t2_signed, r11u147repro/dfp/s5_idx_and_default, r11u195repro/cases/T/t04, r11u19repro/grid/s05_mod_packedvec_indexed, r11u279repro/cases/K/k05_signed_port, r11u279repro/cases/K/k07_var_signed, r11u401repro/cases/AP/ap01_double, r11u401repro/cases/AP/ap02_single, r11u401repro/cases/CS/cs01_concat_select, r11u401repro/cases/LE/le01_equiv, r11u401repro/cases/LE/le02_equiv_bits, r11u412repro/cases/ER/er01, r11u412repro/cases/ER/er02, r11u412repro/cases/ER/er03, r11v130repro/grid/adv/c01_typedef_struct_signed, r11v130repro/grid/adv/c02_nested_struct_signed, r11v130repro/grid/adv/c04_port_struct_signed, r11v130repro/grid/var/k07_var_struct_signed, r11v167repro/cases/ts/t03, v11u146repro/cases/tp/v1_signed, v11u260repro/cases/VC/vc10_signed_enum, v11u276repro/cases/VR/vr07_equivalence, v11u279repro/cases/VA/va16_signed_struct, v11u305repro/cases/VW/vw13_struct_signed, v11u401repro/cases/AP/vs01_quad, v11u401repro/cases/AP/vs03_stmt, v11u401repro/cases/CS/vs02_assign, v11u401repro/cases/CS/vs03_nested, v11u401repro/cases/LE/vs01_nested, v11u412repro/cases/VE/ve02, v11u412repro/cases/VE/ve09, v11u93b107repro/brk/q13_signed_nodim
- to STRICT_NOTEQUAL (3): r11u130repro/grid/g8/k05_struct_signed_init differ:endcol(4), v11u195repro/cases/T/t05 differ:col(2), v11u291repro/cases/VA/va05_signed_union_nested differ:fullname(8).

Predicted before measuring: the struct-signed, `<->`, assignment-in-expression,
index-key, ranged-enum and concat-select cases of the probe tree (grep of the
sources); r11u412repro ER er01 .. er03 and v11u412repro VE ve02, ve09 read
golden again under § enumRangedExpands512. Shape cases that stay NOT_EQUAL:
v11u401repro CS vs01_idx_part (indexed part-select, abstains), LE vs02_param
(IFF c03's residue), v11u112repro brk/k/b3d_signed_packarr_member
(struct_typespec span, not the flag).

Not measured here: the Surelog-suite, uhdm2rtlil and downstream stages, and
the full probe stage; the landing sweep is the master's.
