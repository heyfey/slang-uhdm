# r11u536 — a crash fix for uninstantiated interface-ported interfaces under `--top`; subroutine-body parameters as statements; `$clog2` arguments in elaborated port selects

Implementer pass; no independent verifier has run yet. Base 9e7fd8fa6 (v1.88
matrix, passes 494-535 landed; the work started at 797f3109f and was rebased
twice, onto 3487ab117 and 9e7fd8fa6). Direction in every note: golden =
Surelog v1.88 (`-`, left), ours = slang-uhdm (`+`, right).

## Targets

| target | control 9e7fd8fa6 | this pass | last first difference |
|---|---|---|---|
| `--top` crash: an uninstantiated interface with an interface port whose body reads through it (v11u532 TA a01, a07, a23) | rc 139 | database written (CR k01-k04, k06, k07) | the cont_assign Rhs `t.q`: golden a hier_path of unbound ref_objs, ours none (slang binds an Invalid expression); the unreferenced module `a` reading through its port stays unlisted (§ unrefIfaceDefaultConn532 abstains on a nested interface port) |
| sv-tests generated/rggen/rggen.sv | DIFFERENT, first difference rggen_bit_field_counter.sv:76-77 | DIFFERENT, three layers further | rggen_maskable_register.sv:25 `register_if.write_data[1*HALF_WIDTH+:HALF_WIDTH]`: golden keeps the width `HALF_WIDTH` a ref_obj, ours folds it to 16 |
| sv-tests generated/scr1/scr1.sv | DIFFERENT, first difference scr1_tcm.sv:107:32 | DIFFERENT, one layer further | scr1_imem_router.sv:10:35, the elaborated `SCR1_ADDR_MASK` (overridden by the bare name `SCR1_TCM_ADDR_MASK`): golden the source parameter's Rhs `HEX:FFFF0000` / `32'hFFFF0000`, ours `UINT:4294901760` |

rggen's layers: (1) the function-body localparams (76-77) under the body
`begin`, (2) the cast `UP_VALUE_WIDTH'(0)` (82), (3) the ranged body
localparam `bit [WIDTH-1:0] MAX_VALUE` (105).

## Laws

`R11U536_OFF` drops every switched law of the pass.

| law | switch | site | Surelog | rule |
|---|---|---|---|---|
| § uninstIfacePortedRootParent536 | none (crash fix) | src/UhdmExporter.cpp (exportDesign, the uninstantiated-interface default instances), src/ModuleEmit.cpp (`ifaceHasIfacePort536`, sharing the port scan of § uninstIfaceTdThroughPortSkip402) | n/a (slang: InstanceSymbol::resolvePortConnections, InstanceSymbols.cpp:830-831, `SLANG_ASSERT(scope)` compiled out in Release) | a default instance of an uninstantiated interface with an interface port (ANSI header: an `interface` port or a named type naming an interface, read from the syntax; a non-ANSI header: the body's port list) is parented at the root. createDefault leaves it in no scope, and a body read through the port resolves the instance's connections from a null parent scope. Parented at the root with no instance syntax, every interface port reads unconnected, the shape § unrefIfacePortedDefListed527 gives an unreferenced module. A portless or non-interface-ported interface is untouched. |
| § ansiFnBodyParamIsStatement536 | R11U536_FNBODYPARAM_OFF (the function model), R11U536_TASKPARAMTS_OFF (a task's typespec and signedness), R11U536_RANGENETSHARE_OFF (one implicit wire per name), R11U536_STMTPARAMCAST_OFF (`P'(x)` casts), R11U536_STMTPARAMRANGE_OFF (packed bounds) | src/TaskFuncEmit.cpp (`ansiFnBodyParams536`, `isTaskScopeParam9`, the task-scope parameter block of emitTaskFuncs, the single-statement wrapper), src/StmtEmit.cpp (the statement-list arm), src/ExprEmit.cpp (fnLocalParamRangeActual; the size-cast typespec arm) | CompileStmt.cpp:2593-2597 (the paTf_port_list arm of compileFunction never walks tf_item declarations), :611-660 (compileStmt's paParameter_declaration / paLocal_parameter_declaration case), :2655-2702 (the body `begin` for two or more items, located at the second item; a param_assign listed on the function, parented at the begin, not in its statements), :2598-2640 (the paren-less tf-item path: the function-level model) | a FUNCTION written with a port-list paren takes the task-scope model for its body parameters: no vpiParameter listing; the param_assign on the function, parented at the body begin (forced as for a task), never a statement; the Lhs at the whole `NAME = expr` span, vpiLocalParam, its declared typespec kept (none for an untyped declaration), unsigned, no value; named `<sub><sep><name>` (`p::f::A` in a package, whose typespec takes vpiInstance = the package); a multi-declarator declaration is one body item for the begin anchor. A read of the name binds the implicit module wire, and the wire a packed range of a local minted (`logic [A-1:0] t;`) is the one the body read binds. A width cast `P'(x)` on such a name is the unsupported_typespec named as written at the name. A packed bound of the declared type that is computed folds to a 64-bit constant at its first operand's span, INT when a signed operand reaches it, else UINT, and the typespec has no parent. A TASK's body parameter keeps its typespec and loses its signedness too (v1.88; with or without a paren). A class method abstains (f11, unmeasured path). |
| § connClog2ArgParamClone536 | R11U536_CLOG2ARGPARAM_OFF | src/ModuleEmit.cpp (emitInstance, the elaborated port-connection loop, before the concatenation naming), src/UhdmExporter.cpp (design-final drain at the head of final287), src/law/LawState.h (`clog2ArgClone536()`) | NetlistElaboration.cpp:1529-1531 (the actual compiled with Reduce::Yes and the parent instance), CompileExpression.cpp:1235-1269 (getValue's netlist param_assign arm: `clone_tree(param->Rhs())`), :6617-6660 (compileClog2 keeps the call) | inside a part select's range or a bit select's index of an elaborated module port actual, a `$clog2` argument that names a parameter of the instantiating instance is a deep clone of that instance's elaborated param_assign Rhs (its value and decompile as written: `HEX:00010000` / `32'h00010000` for a default, `UINT:65536` for a cast override; its size; its typespec, whose actual is cloned at design-final), still parented at the param_assign, at the reference's span. A whole `$clog2` actual (p07: golden folds UINT:16 at 64 bits), an operation argument (p08), `$bits` and `$signed` (p09, p11) and a non-constant Rhs abstain. |

## Grid (pristine 9e7fd8fa6 / this pass; EQ = uhdm-cmp and strict equal, NE not, RC = exit code)

| case | mode | pristine | this pass | home |
|---|---|---|---|---|
| CR/k01_modport (v11u532 a01) | --top | RC139 | NE | tools/probe/r11u536repro/cases/CR/k01_modport |
| CR/k02_inner_inst (a07) | --top | RC139 | NE | tools/probe/r11u536repro/cases/CR/k02_inner_inst |
| CR/k03_param_iface (a23) | --top | RC139 | NE | tools/probe/r11u536repro/cases/CR/k03_param_iface |
| CR/k04_nonansi | --top | RC139 | NE | tools/probe/r11u536repro/cases/CR/k04_nonansi |
| CR/k05_unread_port | --top | NE | NE (same bytes) | tools/probe/r11u536repro/cases/CR/k05_unread_port |
| CR/k06_generic | --top | RC139 | NE | tools/probe/r11u536repro/cases/CR/k06_generic |
| CR/k07_two_levels | --top | RC139 | NE | tools/probe/r11u536repro/cases/CR/k07_two_levels |
| CR/k08_used_too | --top | EQ | EQ (same bytes) | tools/probe/r11u536repro/cases/CR/k08_used_too |
| FL/f01-f10, f12-f22 (21 cases) | plain | NE 20, EQ 1 (f03, the paren-less control) | EQ 21 | tests/probe/r11u536repro/cases/FL |
| FL/f11_class_method | plain | NE | NE (same bytes, abstains) | tools/probe/r11u536repro/cases/FL/f11_class_method |
| PC/p01-p05, p10, p13 | plain | NE | EQ | tests/probe/r11u536repro/cases/PC |
| PC/p12_contassign (control) | plain | EQ | EQ | tests/probe/r11u536repro/cases/PC/p12_contassign |
| PC/p07_whole_clog2, p08_clog2_op_arg, p09_bits, p11_signed | plain | NE | NE (same bytes, abstain) | tools/probe/r11u536repro/cases/PC |

The `--top` cases cannot join the gate (the probe stage runs without `--top`);
they stay here. Every moved case reads EQUAL through scripts/check_probe.py
on this pass's binary.

## Predicted and observed movers

Predicted: the pass's own cases; rggen and scr1 (moved layers, both stay
DIFFERENT); possibly tnoc (its interfaces carry interface ports) and the ten
probe dirs whose interfaces have interface ports (r10itype_repro/t2,
r11u130repro/grid/g6/p02_nested_iface, r11u283repro/cases/I/i21_nested_view,
r11u313repro/cases/GQ/q13_iface_port_iface_gen, r11u405repro/cases/TN/tn01,
r11v130repro/grid/adv/n09_pv_iface_in_iface_port,
v11u309repro/cases/VG/vg05_gen_iface_child,
v11u313repro/cases/VM/vm42_bitsel_in_iface_port_view,
v11u402repro/cases/VT/vt03_iface_plain_port_ctl, v11u405repro/cases/VC/vc02);
no existing probe case declares a body parameter in an ANSI function.

Observed (this pass's binary on 9e7fd8fa6 against the control rows of
9e7fd8fa6): probe 823 cases (the pass's 29, every case under r11u527repro,
v11u527repro, r11u532repro, v11u532repro, r11u163repro, r11u402repro,
v11u402repro, r11u405repro, v11u405repro, the ten interface-port dirs above
and 300 random): EQUAL 775, STRICT_NOTEQUAL 38, NOT_EQUAL 10; the 794 earlier
cases all at their control status, the pass's 29 all EQUAL. Surelog suite, the
18 tests that run with a top, both modes (36 rows): 0 moved. uhdm2rtlil, the
60 tests that run with a top, both modes (120 rows): 0 moved. sv-tests, 40
random rows plus rggen, scr1 and tnoc (43): 0 status moved (rggen and scr1
DIFFERENT at the later first differences above, tnoc DIFFERENT, the known
exception). `R11U536_OFF=1` reproduces the pristine database byte for byte
on every grid case that does not crash on pristine (36 of 36, file paths
normalized); the six crash cases write a database either way.

## Residues

- CR: the Rhs of a cont_assign read through an unconnected interface port (golden a hier_path of unbound ref_objs; slang gives an Invalid expression) and the unlisted unreferenced module (k01-k04, k06, k07); k05 an unrelated first difference.
- FL/f11: a class method's body parameter (golden the same statement model, `work@c::f::A`), not enabled: compileClassFunction's path is unmeasured.
- PC/p07: a whole `$clog2(P)` actual folds to UINT at 64 bits in golden; p08 `$clog2(SZ+0)`: the argument parameter substituted with a typespec named by the formal chain; p09 `$bits(P)` and p11 `$signed(P)` fold in golden.
- rggen and scr1: the last first differences in the Targets table.
