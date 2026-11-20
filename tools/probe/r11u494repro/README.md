# r11u494 — a subroutine local takes the lifetime of its subroutine (pass 494)

Base 0d377880d (the matrix bump to Surelog v1.88 / UHDM v1.88). Implementer pass; no
independent verifier has run yet. One law, one switch:

| Law | Switch | Sites |
|---|---|---|
| § subroutineLifetimeLocal494 | `R11U494_SUBLIFE_OFF` (or `R11U494_OFF`) | `lifetimeChainAutomatic494` (src/EmitHelpers.h), the block-local loop of `emitStmt` (src/StmtEmit.cpp, the `auto80` flag read at the four factories), the subroutine-body locals of `emitTaskFuncs` (src/TaskFuncEmit.cpp, after every factory has run) |

`R11U494_TRACE=<dir>` writes one `subroutineLifetimeLocal494` line per local marked.

## The rule (Surelog v1.88)

Surelog commit 785ff68e66 ("Give a function local the lifetime of its subroutine",
#4260) changes the statement-level `CompileHelper::compileDataDeclaration`
(third_party/Surelog/src/DesignCompile/CompileStmt.cpp):

- :1140-1150. `automatic_status` used to start `false`. It now starts as the
  `VpiAutomatic()` of the first `function` / `task` on `pstmt`'s VpiParent chain. The walk
  stops with `false` at a module_inst, package, interface_inst, program or class_defn, or at a
  null parent.
- :1152-1161. A written `automatic` or `static` overrides the default, as before.
- :1212. The flag is written on `compileVariable`'s result. An array local's ELEMENT carries
  it and its array_var wrapper (made after it, :1214) does not.
- The subroutine's own `VpiAutomatic` is its written `automatic` qualifier only
  (`setFuncTaskQualifiers`, :2077-2080, called at :2171 for a task and :2542 for a function,
  before the body is compiled). The exporter already writes that flag on the task_func, so the
  law reads the emitted task_func.

The walk sees the parent chain as it stands DURING compilation. `compileStmt` parents a
statement only after compiling it (:1084), so a local inside an if / case / loop / delay /
wait body meets a parentless statement and stays static. Three constructs keep the chain
whole:

- begin / fork, which are parented before their items (:335, :430);
- event control, which is parented before its body (:1391);
- immediate / deferred assertions, whose action blocks are compiled against the assertion's
  own pstmt (src/DesignCompile/CompileAssertion.cpp:289-296, :383-390).

The tf-item production (a paren-less function header, or a task with body io:
`compileTfPortDecl`, :1827 `var->VpiAutomatic(!is_static)`) is unchanged. It was already
automatic unless `static` is written (§ tfItemLocalAutomaticIsNotWrittenStatic139). This law
fires only under the block-item production (`blockItems9` in TaskFuncEmit) and on begin/fork
block locals.

## Grid (golden = Surelog v1.88, flags read per variable from both dumps)

Cases that judge EQUAL on the law binary (cmp and strict) moved to
tests/probe/r11u494repro/cases/ with a LAW file. The rest stay under cases/ here.

| Case | Cell | Golden | Pristine | Law |
|---|---|---|---|---|
| FA/fa01_body_int | `function automatic f(); int t;` | 1 | 0 | 1 (EQUAL) |
| FA/fa02_plainfunc_int | `function f(); int t;` | 0 | 0 | 0 (EQUAL) |
| FA/fa03_staticfunc_int | `function static f(); int t;` | 0 | 0 | 0 (EQUAL) |
| FA/fa04_written_static | `static int s` / `automatic int u` in an automatic function | 0 / 1 | 0 / 1 | 0 / 1 (residue R1) |
| FA/fa05_begin_local | local of a body `begin` | 1 | 0 | 1 (EQUAL) |
| FA/fa06_named_begin | local of a named begin | 1 | 0 | 1 (EQUAL) |
| FA/fa07_if_begin | body local r / if-body begin local t | 1 / 0 | 0 / 0 | 1 / 0 (residue R1) |
| FA/fa08_for_begin | r / for-body begin t / for-init i | 1 / 0 / 0 | 0 / 0 / 0 | 1 / 0 / 0 (residue R1) |
| FA/fa09_nested_begin | begin in begin | 1 | 0 | 1 (EQUAL) |
| FA/fa10_struct_logic_bit | struct, logic, bit, integer, fixed-array element / array_var | 1 x5 / 0 | 0 | 1 x5 / 0 (EQUAL) |
| FA/fa11_tfitem_form | paren-less header local | 1 | 1 | 1 (residue R2) |
| FA/fa12_task_auto | `task automatic` / plain task local | 1 / 0 | 0 / 0 | 1 / 0 (EQUAL) |
| FA/fa13_pkg_func | package automatic / plain function, both views | 1,1 / 0,0 | 0 | 1,1 / 0,0 (EQUAL) |
| FA/fa14_class_method | class `function f` / `function automatic g` / `task automatic h` | 0 / 1 / 1 | 0 / 0 / 0 | 0 / 1 / 1 (EQUAL; v11u494 moved it to tests/probe) |
| FA/fa15_module_auto_hdr | `module automatic` with a plain function | 0 | 0 | 0 (EQUAL) |
| FA/fa16_module_initial | initial-block begin local | 0 | 0 | 0 (EQUAL) |
| FA/fa17_queue_class | queue / dynamic element, array_var, class handle | 1 / 0 / 1 | 0 | 1 / 0 / 1 (EQUAL) |
| FA/fa18_fork_case | fork-arm begin local / case-item begin local | 1 / 0 | 0 / 0 | 1 / 0 (EQUAL) |
| FA/fa19_init_decl | initialised locals, a multi-declarator | 1 x3 | 0 | 1 x3 (residue R1) |
| FA/fa20_while_begin | r / while-body t / repeat-body w | 1 / 0 / 0 | 0 | 1 / 0 / 0 (EQUAL) |
| FB/fb01_cls_noparen_named | paren-less class method, named-type locals | 1 | 1 | 1 (residue R2) |
| FB/fb02_loops_ctrl | foreach / do / `#1` / forever body locals; `@(ev) begin` local; array element | 0 / 0 / 0 / 0; 1; 1 | 0 | equal to golden (EQUAL) |
| FB/fb03_fork_in_begin | named fork in begin, fork-item decl, plain task | 1 / 1 / 0 | 0 | 1 / 1 / 0 (EQUAL) |
| FB/fb04_labeled_begin | `lbl: begin` | 1 | 0 | 1 (EQUAL) |
| FB/fb05_cls_outofbody | out-of-body `function automatic C::f` / `function C::g` | 1,1 / 0,0 | 0 | 1,1 / 0,0 (residue R1) |
| FB/fb06_iface_prog_gen | interface, program and generate-block automatic functions | 1 x3 | 0 | 1 x3 (EQUAL; v11u494 moved it to tests/probe) |
| FB/fb07_unit_func | `$unit` automatic function, int + queue element | 1 / 1 | 0 | 1 / 1 (EQUAL) |
| FB/fb08_multi_inst | parameterized module with two instances | 1 x3 | 0 | 1 x3 (EQUAL) |
| FB/fb09_task_noio_tfitem | `task automatic tk;` without io / with body io | 1 / 1 | 0 / 1 | 1 / 1 (residue R2) |
| FB/fb10_assert_evnest | assert pass/fail action locals; `@(e1) @(e2) begin`; `if (x) @(e1) begin`; written static | 1 / 1; 1; 0; 0 | 0 | equal to golden (EQUAL) |

On the law binary, no grid cell has a vpiAutomatic difference.

## Residues (not this law; ours and golden agree on every vpiAutomatic flag)

- R1. A v1.88 constant typespec face: golden's constant on a function-local assignment carries
  a `ref_typespec` (fa04, fa07, fa08, fa19 first divergence `ref_typespec` under `constant`). The
  same face appears in fa14, fb05 and fb06 (typespec listing / class_typespec). It is another
  v1.88 cluster.
- R2. The tf-item local's span: golden locates it at the name (4:9), ours at the data type
  (4:5) (fa11, fb01, fb09 `tio`). The flag agrees.

## Measurements

Binary: /tmp/wt_r11u494/build (frozen copy); pristine /home/heyfey/git-repos/slang-uhdm/build188;
control sweep /tmp/bump188. "Old" means the v1.87 baselines under results/.

- Probe cluster (1383 cases with a vpiAutomatic head; every one is NOT_EQUAL in the control):
  - back to the old status: 983 (885 EQUAL, 97 STRICT_NOTEQUAL, plus 1 that was
    STRICT_NOTEQUAL and is now EQUAL);
  - still NOT_EQUAL: 393, all with a head of another cluster (341 `ref_typespec`, 42
    `constant`, the rest logic_typespec / func_call / int_typespec / begin);
  - 7 EQUAL in the old baseline read STRICT_NOTEQUAL (type / fullname / line fields, other
    clusters).
  - Across the 497 rows that are not EQUAL, 0 have a vpiAutomatic difference on an object both
    sides have. 3 have a multiplicity difference, not a flag difference.
- Boundary: 300 random probe cases outside the cluster (seed 494). New status = control
  status for 300 of 300 (253 EQUAL, 19 STRICT_NOTEQUAL, 28 NOT_EQUAL, unchanged).
- surelog corpus, 20 tests x 2 modes: 24 rows CMP_EQUAL/strict equal again (AllPackageSignal,
  ApbSlave, BitSelectPartSelectInFunction, ForeachFunction, FuncBindGen, FuncParam,
  FuncStructValSimple, IncompFunc, PackedEnumVar, PackFuncParent, TaskBind, UnsizedFunc). 16
  rows still CMP_NOTEQUAL, 0 vpiAutomatic differences in any of them. Earlgrey_0_1's head is a
  `logic_typespec` range. The other seven have a `ref_typespec` (R1) head: ArrayVarName,
  EvalFunc, FuncArgDirection, FuncInModule, PackageBind, StructParamFuncBodyFieldCompare,
  StructParamPatternInitCast.
- uhdm2rtlil corpus, 28 tests x 2 modes: 40 rows CMP_EQUAL/strict equal again. 16 rows still
  CMP_NOTEQUAL with an R1 head and 0 vpiAutomatic differences: const_arg_loop, func_local_compound_xor, func_upto,
  ImportedFunctionCallInModuleAndSubmodule, PatternInFunction,
  SelectGivenBySelectOnParameterInFunction, struct_param_func_loop, VarInFor.

## Predicted movers

Every row whose golden carries `vpiAutomatic:1` on a block-item local of a subroutine written
`automatic` (or on a begin / fork / event-control / assertion-action local reached without an
intervening if / case / loop / delay / wait), and nothing else. This is the cluster list
(vpiAutomatic on int / struct / logic / bit / class / integer / packed_array / enum / string /
ref / byte / union / time vars). Rows outside it do not move (the boundary sample above). The
full gate on the main tree has not been run here.
