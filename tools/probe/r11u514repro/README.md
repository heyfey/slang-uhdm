# r11u514repro: eleven laws for the last open v1.88 sv-tests rows (implementer pass 514)

Base 5c2903910 (v1.88 matrix; passes 494 to 512 landed). Direction in every
diff: LHS / `-` / golden = Surelog v1.88; RHS / `+` = ours. No independent
verifier has run on this pass yet.

## Verdict

sv-tests, the 19 target rows (every open row except p733, p737, tnoc, the
eight testbenches/uvm_* and easyUVM/top): **12 convert to EQUAL** (11
DIFFERENT -> EQUAL, 5.7.2 STRICT_NOTEQUAL -> EQUAL), 7 stay DIFFERENT.
Predicted by name before measuring: the same 12. 40 random EQUAL sv-tests rows
(seed 514): 40 EQUAL on both binaries. Probe boundary (300 random gate cases,
seed 514, plus 484 cases whose source has a law's shape; 784): pristine
EQUAL 663 / STRICT_NOTEQUAL 49 / NOT_EQUAL 72, patched EQUAL 696 /
STRICT_NOTEQUAL 48 / NOT_EQUAL 40: 34 movers, every one toward golden, none
away. Grid: 76 cases, 60 EQUAL on the patched binary (moved to
tests/probe/r11u514repro/cases, check_probe 60 EQUAL of 60), 16 residues kept
here. `R11U514_OFF=1` gives dumps identical to the pristine binary on nine
grid cases, one per grid.

## Laws

| law | switch | Surelog v1.88 source | rule | abstains |
|---|---|---|---|---|
| § ansiGroupedVecPortDirected514 | R11U514_GROUPVEC_OFF | 6fbb79ac4f, CompileHelper.cpp:2066-2101 compileAnsiPortDeclaration (typed_no_dir); port_direction CompileModule.cpp:586; continuation CompileHelper.cpp:2246-2262 | an ANSI header with no direction keyword whose data type is `logic` / `reg` / `bit` takes the directed path with the inherited direction: the head keeps its place in the def net list, the port carries its vpiTypedef (the header typespec), the elab signal shares the header typespec, a continuation reuses the head's Signal; the signal stays a variable only while no direction keyword has been written yet (slNoType). Retires the v1.87 deferral/no-typedef/bare-typespec model in EmitHelpers.h ansiDirectionlessVarPort and § ansiLogicLeaderFollowerNet428 | other builtin types (`int k`, GA g10, residue) |
| § structRandMemberNamed514 | R11U514_RANDMEMBER_OFF | 4ee2dd6422, CompileType.cpp (Struct_union_member loop skips random_qualifier) | a `rand` / `randc` struct member compiles as an unqualified one; retires § structRandMemberVoid414 | nothing |
| § unitFwdTypedefAfterOrphan514 | R11U514_FWDAFTER_OFF | CompileHelper.cpp:1014-1060 and :1152-1177 (named-type branch, FileContent arm: tpclone = clone_tree(ts), Typedef_alias -> ts, pushed nowhere) | a bare `$unit` forward typedef AFTER its definition mints one unparented, uninstanced clone named t with an alias to the real typespec; the listed twin of § unitFwdTypedefTwin414 aliases the clone, so it reads in the weaklyReferenced tail | before the definition (f02), struct/union/enum (f10), package scope (f08, residue) |
| § modKwlessTypeParamListed514 | R11U514_KWLESSTP_OFF | 784014658a, CompileModule.cpp:721-744 | a keyword-less `type T = d` in a module parameter port list is a type_parameter of the module in both views; retires § modKwlessTypeParamDropped412 | nothing (order beside a value param, b03, residue) |
| § ifaceClassTypeParamLeaks514 | R11U514_IFACECLSTP_OFF | CompileModule.cpp:528-538 (stop points list Class_declaration, not an interface class) and :719-748 (+784014658a) | each type parameter of an `interface class` declared in a module body becomes a module type_parameter `work@<mod>.T` (def view: every declarator, at its name, default typespec parented at it; elab view: one per name, a def object shared) | a module with parameters of its own; value items (b11, residue) |
| § defGenCallPkgLastResort514 | R11U514_DEFGENPKG_OFF | d2c136d40b, CompileExpression.cpp:477-492 getTaskFunc last resort | an unqualified call in a def-view generate body binds the first package subroutine of that name (package order, imported or not, whatever slang resolved); a task binds as task_call; process path (ExprEmit) and continuous-assign syntax path (TypeEmit) | no package subroutine of the name (c03, c07); qualified calls (§ defGenQualPkgCallBinds18) |
| § constFuncFoldReturnTs514 | R11U514_FUNCFOLDTS_OFF | UHDM ExprEval::evalFunc (ExprEval.cpp:8533-8548, the return variable bound to func->Return()'s typespec) | the elab value of an UNTYPED parameter folded from a user function call carries a ref_typespec (named after the instance) to the function's return typespec and that type's width | implicit return type (f07), typed parameter (f03), both residues |
| § realLitValueBare514 | R11U514_REALBARE_OFF | 5a43a34477, CompileExpression.cpp:647-659 compileConst | a real literal's VpiValue is `REAL:` + its spelling with every `_` removed; the decompile keeps the spelling | literals without `_` (no change) |
| § instListOwnConns514 | R11U514_INSTLIST_OFF | 3d52c754a5, NetlistElaboration.cpp high_conn_ / getInterfaceInstance_ | each instance of `mod a(x), b(y);` reads its own connections; retires the donor rule elabConnDonor (ModuleEmit.cpp) | a UDP-shaped statement (still udp_instantiation, i04) |
| § letCallClonesBody514 | R11U514_LETCLONE_OFF | 3bf402654a, CompileHelper.cpp:4741-4822 compileTfCall | a let call is a clone of the let_decl body with each formal ref_obj replaced by its actual (compiled at the call's parent, span of the actual at the call site, by name or position), recursively through operands and call arguments; the clone is parented at the call site and the let_decl keeps its body | several calls of one let in one parent object (span lookup abstains) |

`R11U514_OFF=1` drops the pass. Per-pass state: LawState.h section "pass 514"
(ifaceClsTp514).

## Target rows (pristine 5c2903910 vs pass 514)

| row | pristine | pass 514 | law / residue (first differing object, golden vs ours) |
|---|---|---|---|
| chapter-11/11.12--let_construct | DIFFERENT | EQUAL | § letCallClonesBody514 |
| chapter-13/13.4.3--const-function | DIFFERENT | EQUAL | § constFuncFoldReturnTs514 |
| chapter-5/5.7.2-real-constants | STRICT_NOTEQUAL | EQUAL | § realLitValueBare514 |
| chapter-6/6.20.3--parameter_type | DIFFERENT | EQUAL | § modKwlessTypeParamListed514 |
| chapter-8/8.26.6.2--parameter_type_conflict | DIFFERENT | EQUAL | § ifaceClassTypeParamLeaks514 |
| hdlconvertor_std2017_p328 | DIFFERENT | EQUAL | § constFuncFoldReturnTs514 |
| hdlconvertor_std2017_p469 | DIFFERENT | EQUAL | § ansiGroupedVecPortDirected514 |
| hdlconvertor_std2017_p488 | DIFFERENT | EQUAL | § ansiGroupedVecPortDirected514 |
| hdlconvertor_std2017_p723 | DIFFERENT | EQUAL | § instListOwnConns514 |
| hdlconvertor_std2017_p729 | DIFFERENT | EQUAL | § defGenCallPkgLastResort514 |
| hdlconvertor_std2017_p780 | DIFFERENT | EQUAL | § defGenCallPkgLastResort514 |
| generic/typedef/typedef_test_0 | DIFFERENT | EQUAL | § unitFwdTypedefAfterOrphan514 |
| hdlconvertor_std2017_p489 | DIFFERENT | DIFFERENT | logic_typespec 12:42-12:52 vs array_typespec 12:42-13:25: the continuation `in_array [20:0]` of `logic[7:0] in1, in2,` is a logic_net with the header typespec in golden (CompileHelper.cpp:2246-2262 reuses the LAST port's unpacked dimension, none), ours an array_net; the same for a directed header (grid GA g09, g12, NOT_EQUAL on both binaries) |
| generic/typedef/typedef_test_18 | DIFFERENT | DIFFERENT | constant 19:19-19:20 vs unlocated constant: the range of the unpacked member `b[K:0]` ($unit parameter bound) is located with K folded (UINT:9 size 32, ref to K's int_typespec) in golden, unlocated UINT:0 in ours; no `rand` needed (grid RM r05, NOT_EQUAL on both) |
| generated/fx68k/fx68k | DIFFERENT | DIFFERENT | constant 2483:29-2483:39 UINT:336 size 32 with a ref_typespec (work@fx68k.nanoRom.nRam) to the $unit localparam's int_typespec vs size 64 and none: the C-style dimension `nRam[ NANO_DEPTH]` (5176 dump lines differ; more layers behind) |
| generated/rggen/rggen | DIFFERENT | DIFFERENT | design vs design (struct/order); v1.87 golden failed (SLANG_ONLY), 327657 dump lines differ |
| generated/scr1/scr1 | DIFFERENT | DIFFERENT | constant 36:16-36:35 (INT:11) vs operation 36:16-36:37: a range bound over SCR1_CSR_ADDR_WIDTH-1 folded in golden, kept in ours (33202 dump lines differ) |
| generated/utd-sv/utd-sv_ctu_jtag_id | DIFFERENT | DIFFERENT | logic_typespec (unlocated, range [9:1] of unlocated UINT constants) vs int_typespec 39:11-39:16 on the elab param_assign Rhs of `parameter [9:1] id3_m = 9'b0;`; it appears only with a bit-select read of the parameter (grid PU u01, u04, u05 NOT_EQUAL, u02, u03 EQUAL), with a folded per-instance cont_assign (golden `y[0] = P[1]` folds to 1'b0 on `9'b1`, Surelog 816fe535c2 / UHDM aabffcd) behind it |
| generated/utd-sv/utd-sv_ctu_mask_id | DIFFERENT | DIFFERENT | as ctu_jtag_id |

## Grids (tools/probe/r11u514repro/cases; EQUAL cases moved to tests/probe/r11u514repro/cases)

| grid | case | pristine | pass 514 |
|---|---|---|---|
| BT | b01_bare_real | NOT_EQUAL | EQUAL |
| BT | b02_param_kw | EQUAL | EQUAL |
| BT | b03_after_value | NOT_EQUAL | NOT_EQUAL |
| BT | b04_port_typed | NOT_EQUAL | EQUAL |
| BT | b05_two_bare | NOT_EQUAL | EQUAL |
| BT | b06_class_in_mod | EQUAL | EQUAL |
| BT | b07_class_value_param | EQUAL | EQUAL |
| BT | b08_class_param_kw | EQUAL | EQUAL |
| BT | b09_inst | NOT_EQUAL | EQUAL |
| BT | b10_iface_class | NOT_EQUAL | EQUAL |
| BT | b11_iface_value | NOT_EQUAL | NOT_EQUAL |
| BT | b12_iface_param_kw | NOT_EQUAL | EQUAL |
| CF | f01_int | NOT_EQUAL | EQUAL |
| CF | f02_integer | NOT_EQUAL | EQUAL |
| CF | f03_typed_lp | STRICT_NOTEQUAL #26 line | STRICT_NOTEQUAL #26 line |
| CF | f04_param | NOT_EQUAL | EQUAL |
| CF | f05_logic8 | NOT_EQUAL | EQUAL |
| CF | f06_pkg | NOT_EQUAL | EQUAL |
| CF | f07_implicit | NOT_EQUAL | NOT_EQUAL |
| CF | f09_decl_before | NOT_EQUAL | EQUAL |
| FT | f01_plain | EQUAL | EQUAL |
| FT | f02_fwd_before | EQUAL | EQUAL |
| FT | f03_fwd_after | NOT_EQUAL | EQUAL |
| FT | f04_fwd_both | NOT_EQUAL | EQUAL |
| FT | f05_fwd_used | EQUAL | EQUAL |
| FT | f06_fwd_logic | EQUAL | EQUAL |
| FT | f07_alias_chain | EQUAL | EQUAL |
| FT | f08_pkg_fwd_after | NOT_EQUAL | NOT_EQUAL |
| FT | f09_mod_fwd_after | EQUAL | EQUAL |
| FT | f10_struct_fwd_after | EQUAL | EQUAL |
| FT | f11_fwd_after_used | NOT_EQUAL | EQUAL |
| GA | g01_nodir_first | NOT_EQUAL | EQUAL |
| GA | g02_after_wire | NOT_EQUAL | EQUAL |
| GA | g03_after_input | NOT_EQUAL | EQUAL |
| GA | g04_vec_group | NOT_EQUAL | EQUAL |
| GA | g05_directed | EQUAL | EQUAL |
| GA | g06_output_group | NOT_EQUAL | EQUAL |
| GA | g07_bit | NOT_EQUAL | EQUAL |
| GA | g08_reg_out | NOT_EQUAL | EQUAL |
| GA | g09_unpacked | NOT_EQUAL | NOT_EQUAL |
| GA | g10_int_group | NOT_EQUAL | NOT_EQUAL |
| GA | g11_inst | NOT_EQUAL | EQUAL |
| GA | g12_directed_unpacked | NOT_EQUAL | NOT_EQUAL |
| IL | i01_positional | NOT_EQUAL | EQUAL |
| IL | i02_named | NOT_EQUAL | EQUAL |
| IL | i03_three | NOT_EQUAL | EQUAL |
| IL | i04_udp_shape | EQUAL | EQUAL |
| IL | i05_param | NOT_EQUAL | EQUAL |
| LT | t01_named | NOT_EQUAL | EQUAL |
| LT | t02_positional | NOT_EQUAL | EQUAL |
| LT | t03_two_calls | NOT_EQUAL | EQUAL |
| LT | t04_cont | NOT_EQUAL | EQUAL |
| PF | c01_local_shadow | NOT_EQUAL | EQUAL |
| PF | c02_import_gen | NOT_EQUAL | EQUAL |
| PF | c03_mod_func_gen | EQUAL | EQUAL |
| PF | c04_import_direct | EQUAL | EQUAL |
| PF | c05_unimported_first | NOT_EQUAL | NOT_EQUAL |
| PF | c06_qualified_gen | EQUAL | EQUAL |
| PF | c07_local_only | EQUAL | EQUAL |
| PF | c08_task_gen | NOT_EQUAL | EQUAL |
| PF | c09_for_gen | NOT_EQUAL | EQUAL |
| PF | c10_cont_gen | NOT_EQUAL | EQUAL |
| PU | u01_bitsel_use | NOT_EQUAL | NOT_EQUAL |
| PU | u02_no_use | EQUAL | EQUAL |
| PU | u03_whole_use | EQUAL | EQUAL |
| PU | u04_zero_based | NOT_EQUAL | NOT_EQUAL |
| PU | u05_ansi | NOT_EQUAL | NOT_EQUAL |
| RL | l01_sep_exp | STRICT_NOTEQUAL #10 value | EQUAL |
| RL | l02_sep_plain | STRICT_NOTEQUAL #7 value | EQUAL |
| RL | l03_param_real | STRICT_NOTEQUAL #2 value | EQUAL |
| RL | l04_no_sep | EQUAL | EQUAL |
| RM | r01_rand_bit | NOT_EQUAL | EQUAL |
| RM | r02_randc_arr | NOT_EQUAL | NOT_EQUAL |
| RM | r03_mod_struct_var | NOT_EQUAL | EQUAL |
| RM | r04_class_struct | NOT_EQUAL | EQUAL |
| RM | r05_norand_arr | NOT_EQUAL | NOT_EQUAL |

Gate cases (60, LAW file each): every grid row EQUAL on the patched binary
except the PU controls u02, u03 (no law; they stay here with the PU residues).

## Residues in the grids (first differing object, golden vs ours)

- BT b03: `#(parameter int W = 2, type T = ...)`: golden lists T before W in both views, ours W before T.
- BT b11: an interface class VALUE parameter `#(int N = 1)` leaks too (golden parameter work@top.N + param_assign); not modelled.
- CF f03: a typed `localparam int a = fun(3)`: golden ref to the function's return int_typespec (3:10), ours to the parameter's own (2:12) (STRICT line).
- CF f07: implicit return type: golden decompile `1` with an unlocated logic_typespec, ours `1'b1` and none.
- FT f08: a package forward typedef after its definition: golden lists a `p::t_t` twin with an alias and an instanced clone; not modelled.
- GA g09, g12: a continuation with its own unpacked dimension (p489's residue, above); GA g10: `int k` with no direction: golden port vpiTypedef and no int_var.
- PF c05: an unimported package's function bound in a gen block: golden matches the bind, ours also lists p::f twice in the module's vpiTaskFunc and orders the tail int_typespec differently.
- PU u01, u04, u05: the utd-sv residue (above).
- RM r02, r05: the typedef_test_18 residue (above).

## Movers

sv-tests (measured, 19 target rows + 40 random EQUAL rows, check_svtests.py
--filter, both binaries with this worktree's uhdm-strictcmp): the 12 rows of
the target table marked with a law, nothing else.

Probe (measured, 784 cases, check_probe.py --filter), 34 movers, all toward golden:
- NOT_EQUAL -> EQUAL (31): r10earl_repro/fc18, r10earl_repro/pu20, r10uvm125repro/g125_d_homes, r10v125repro/v5_homes, r11u112repro/grid/p/p01_seqinst, r11u177verify/cases/X/x05_partsel_bound_from_const_func, r11u401repro/cases/PC/pc01_proc_checker, r11u412repro/cases/TP/tp01, r11u414repro/cases/FT/ft03, r11u414repro/cases/RM/rm03, r11u415repro/cases/LT/lt05, r11u420repro/cases/AP/ap01, ap03, ap04, ap05, r11u428repro/cases/PP/pp02, pp06, pp07, pp08, pp09, v11u311repro/cases/VH/vh03_two_children_one_stmt, v11u319repro/cases/VE/ve20_vs_two_children, v11u414repro/cases/VQ/vq06, v11u428repro/cases/VF/vf01, vf02, vf04, vf05, vf06, vf07, vf09, vf11
- STRICT_NOTEQUAL -> EQUAL (2): r11u190verify/cases/US/u04, r11v124repro/rx/r13_ca_under
- NOT_EQUAL -> STRICT_NOTEQUAL (1): r11v184repro/cases/C/vc02_ca_gen_class differ:fullname(2)

Predicted before measuring (by shape, written down before the run): the
retired laws' own cases (r11u412 TP, r11u414 RM/FT, r11u428 PP and its
verifier's VF), the grouped-ANSI-port cases (r11u420 AP), let, real-literal,
instance-list, const-function and def-gen package-call cases. Named in
advance: tp01, rm03, the FT and PP cases; the remainder moved inside the
predicted shape classes (fc18, pu20, g125/v5_homes: def-gen package calls;
vh03, ve20: instance lists; lt05: let; x05: const function; p01_seqinst,
pc01: grouped ports). r11u414repro RM rm01 stays NOT_EQUAL (its `b[K:0]`
member is the typedef_test_18 residue).

Not measured here: the Surelog-suite, uhdm2rtlil and downstream stages and the
full probe stage; the landing sweep is the master's.
