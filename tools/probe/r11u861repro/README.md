# Pass 861 (implementer): the constructs the exporter leaves out (rows written with exit status 4)

Base: 7eb9549d4e (pristine binary of the slot). Direction everywhere: LHS,
`-`, `<`, golden = Surelog; RHS, `+`, `>` = ours.

## Step 0: the rows on the base, both modes, by construct

Measured with `scripts/verify_golden.py --filter` (default and testflags mode)
on the base binary, stderr kept by a wrapper; key distance from the object-key
listing (`idlist23`, key = kind, name, parent kind, parent name; place
dropped), golden-only / ours-only. Every row of the list exits 4 on the base
in every mode it runs (testflags: 14 rows are NO_DATABASE, the test passes
`-nouhdm` / `-noelab`).

| construct (exporter's own name) | call site | rows (default) | cells (census of the base, tools/probe + tests/probe) | golden at the place |
|---|---|---|---|---|
| `expression kind: Invalid`, a call of a system name slang does not know (`-Wunknown-sys-name`) | src/ExprEmit.cpp `emitExpr`, `case ExpressionKind::Invalid`, the last `noteUnsupportedAt` | 36: Icarus/vpi 22 (by_name, event1, getp, hello_poke, hello_tf, hello_vpi, mipname, nulls1, pokereg, pr521, pr686, pr723, putp, putp2, realcb, realtime, realtime2, scanmem, scanmem2, scanmem3, scopes, timescale), Icarus/ivltests 5 (concat1, concat2, pr534, pr639, time6), Verilator 6 (t_flag_bboxsys, t_flag_csplit, t_flag_fi, t_leak, t_lint_comb_use, t_lint_unused, t_unroll_complexcond: 7), FSMBsp13, NoBuiltinClassSysCall, RiscV, StructVar, YosysTests issue_00391, uhdm2rtlil sv_elab_issues/issue_50 | part of the 78 `expression kind: Invalid` cells | a `sys_func_call` named by the written name, its arguments bound like those of every system call (grid US below) |
| `expression kind: Invalid`, other causes | same site | 8: Ariane2024, ClassExtendParam, Yosys/sva/basic05, YosysTestSuite/sva/basic05, Zachjs/relong fsm_tb, simple_interface_tb, struct_tb, rp32 | rest of the 78 | a hierarchical reference into an instance of a module no file defines (`uut.read`, `dut.currentState`) and similar: pass 858's ground (the unknown module), not taken |
| `class property type: ErrorType` | src/UhdmExporter.cpp, class property writer | 4: GoogleSet1Of6 class_member_test_49, _50, GoogleSet3Of6 class_member_test_48 (a `virtual` interface no file defines), uhdm2rtlil err_enum_instance_scope (a redefinition slang is lenient on) | 0 | GoogleSet: a `logic_var` with no typespec, vpiAutomatic 1, vpiVisibility 1 |
| `for init form` | src/StmtEmit.cpp for-loop arm, `for (; c; s)` (no initializer, no loop variable) | 5: EvalFunc, ForLoop, Verilator t_for_comma_bad, t_for_loop (all four EQUAL: golden holds nothing there either), Zachjs/basic/for_decl (not equal for another difference, constants) | 9 | nothing: the report is noise |
| `port kind: MultiPort` | src/ModuleEmit.cpp port writer | 2: ExplictiPorts (EQUAL), Icarus contrib8.2 | 22 | not read in this pass |
| `gate primitive: nmos/pmos/rnmos/rpmos` | gate writer | 2: Icarus npmos2, rnpmos2 | 4 | not read in this pass |
| `complex conditional` | conditional writer | 1: uhdm2rtlil slang_issues/issue_2029 (`x matches 5`) | 6 | pass 854's withdrawn arm; golden folds the conditional (contradicts IEEE 1800-2017 10.3.2), not copied |
| `class array property element` | class property writer | 1: IbexGoogle | 12 | not taken (a large row, distance 49482/32244) |
| `port direction` | port writer | 1: Verilator t_var_ref (key distance 0/0) | 4 | not read in this pass |
| Ariane2024's others (`element select base`, `range select base`, `typedef target: ErrorType`) | | (Ariane2024) | | not taken |

Nearest rows (key distance golden-only/ours-only, default mode): hello_tf 1/0,
hello_vpi 1/0, scopes 1/0, class_member_test_48 2/0, time6 2/0, hello_poke,
nulls1, pokereg, pr723, scanmem x3, timescale, NoBuiltinClassSysCall,
t_flag_fi, t_leak, t_lint_unused 2/0. Every one of them is the unknown system
call or the class property of an unknown interface type: the object golden
has and we drop.

Order by rows: (1) the unknown system call, 36 rows; (2) the class property
of an error type, 3 to 4 rows; (3) `for (; c; s)`, 5 rows (4 equal: the exit
status only); (4) gate primitives / multiport, 2 rows each.

## Mechanism 1: a call of an unknown system name

slang (Lookup.cpp `SystemName` arm) finds no system subroutine, reports
`unknown-sys-name` (a warning under the accept options) and the call becomes
an `InvalidExpression` with no child: its arguments are never bound.
Surelog has no list of system names: every `$name(...)` is compiled by the
same `compileTfCall` road (CompileExpression.cpp / CompileHelper
`compileTfCallArguments`) into a `sys_func_call` named by the written name,
its arguments compiled like those of `$display`. So golden writes the call as
any other system call (grid US: statement and expression, with and without
parentheses, literal, net, select, operation, hierarchical, instance-name,
module-name, undeclared-name, event, nested call arguments, function, task,
class method, generate loop, continuous assignment, two parameterized
instances, both views).

The arm: at the Invalid arm of `emitExpr`, an Invalid node with no child whose
syntax is the system name or its invocation binds the written arguments in
the scope the node was bound in (found by a walk of the design that records,
for each such node, the innermost scope: instance body, generate block,
subroutine, class, statement block) and hands a `CallExpression` of a
placeholder system subroutine carrying the written name to the `Call` arm:
the object is what every system call is.

sv-tests row `generated/hdlconv_std2017/hdlconvertor_std2017_p371.sv`: the
construct it reports is `timing control: CycleDelay` (`##10;` in a program
with a default clocking), not one of the four below; not taken.

## The laws

All four stand in the function that reports the construct.

1. `§ unknownSysCallIsSysCall861` (`R11U861_UNKSYSCALL_OFF`), src/ExprEmit.cpp
   `emitExpr`, `case ExpressionKind::Invalid` (helpers `unkSysName861`,
   `UnkSysScan861`, `unkSysScopeOf861`, `UnkSysSub861`, `unkSysCall861` in the
   anonymous namespace before `emitExpr`; state `unkSysScope861`,
   `unkSysRoots861`, `unkSysSubs861` in src/law/LawState.h). The arm binds the
   written arguments in the scope the node was bound in and hands the
   `CallExpression` to the `Call` arm. An argument that names an instance is
   bound as `$dumpvars` binds its scope arguments
   (`ArbitrarySymbolExpression::fromSyntax`), every other argument as those
   of `$display`; an empty slot is an empty argument; a named argument makes
   the law abstain. Second site of the same law, src/StmtEmit.cpp, for-loop
   arm: an initializer that is a bad shell over an assignment (its right side
   holds such a call) is read as the assignment.
2. `§ unknownVifPropIsBareLogicVar861` (`R11U861_UNKVIFPROP_OFF`),
   src/UhdmExporter.cpp, the class property writer: a property of an error
   type whose written type (through typedefs) is a virtual interface is the
   bare `logic_var` golden writes for a virtual interface property (the
   existing `vifProp6` road); its `= null` initializer is read through the
   bad shell.
3. `§ forNoInitWritesNothing861` (`R11U861_FORNOINIT_OFF`), src/StmtEmit.cpp
   for-loop arm: `for (; c; s)` writes no vpiForInitStmt (golden holds none)
   and no longer reports `for init form`.
4. `§ badBlockKeepsItsSymbol861` (`R11U861_BADBLOCKSYM_OFF`), src/StmtEmit.cpp
   `emitStmt`, `case StatementKind::Block` (helpers `BlockBySyntax861`,
   `instBody861`, `badBlockSym861` before `emitStmt`; state
   `blockBySyntax861`, `blockBySyntaxWalked861`): a named block holding a bad
   statement (an unknown call) lost its symbol in slang
   (`Statement::bindBlock` returns the bad wrapper first); the symbol is
   found by the block's first statement's syntax among the design's
   statement blocks, the one of the instance body being written. Golden
   writes the `named_begin` / `named_fork` as for a block whose statements
   bind.

Every switch off gives the base's bytes on every cell of the grid (50 cells,
definition view, `cmp` of the databases).

## Grids

Cells in tools/probe/r11u861repro/cases (residues and grid) and
tests/probe/r11u861repro/cases (equal cases with LAW files), run by the cell
runner in both views (`--single-unit` plus the accept options; golden
`-elabuhdm` for the elaborated view). Every cell is STRICT_EQUAL in both
views except the residues below.

- US (unknown system call): statement and expression, with and without
  parentheses, literals, net, part and bit select, operation, condition,
  assignment right side, `$display` argument, hierarchical name, instance
  name, module name, undeclared name, event, nested unknown call, function,
  task, generate loop, two parameterized instances, class method, interface,
  package function, always_comb, named-block local, assertion action (us25,
  golden holds nothing, equal on the base), empty slot, for-loop
  initializer, nonblocking assignment.
- VI (virtual interface of an interface no file defines): bare, `virtual
  interface`, modport, static, protected with `= null`, package class,
  module class, typedef (residue).
- FI (for loops): no initializer, `i = 0` (control), `for (;;)`, in a
  function, in a generate, no step: equal on the base already (golden holds
  nothing), the law removes the report only.
- BB (bad named blocks): named begin, known-call control, two parameterized
  instances, nested named block, event control, named fork, package class
  task, package class task with a nested named block.

## Residues

- US/us11 `assign w = $my_f(a);`: the call is written; golden's ref_typespec
  on the right-hand sys_func_call (stamped for system calls by the
  continuous assignment writer from slang's call node) is not. Another site.
- US/us28 `$my_t(.x(a))`: a named argument, the law abstains (base bytes).
- VI/vi04: through a typedef the property is written; golden's design-level
  `interface_typespec` of the typedef is not (the typedef writer).
- US/us03: a real literal argument (`9.6`) is written without its parent, as
  the base writes it for `$display(9.6)` (the Call arm, not this pass's).
  The same parentless real constant is in Icarus/vpi/getp.v (testflags).
- BB/bb09 (the shape of Earlgrey_f49474bc's tlul_adapter_sram.sv:517,
  `if (DataXorAddr) begin : gen_data_xor_addr` holding a part select that is
  reversed in one instance): the law names the block `gen_x` as golden does
  in both views; the operands slang drops from the bad concatenation stay
  missing (not this pass's). The content scan's Earlgrey_f49474bc move is
  this block (`begin` to `named_begin gen_data_xor_addr`, read with
  uhdm-strictcmp control against the gate's database; the row was not run).

## Rows (the list of the brief, `verify_golden.py --filter`, both modes)

Converted (CMP_NOTEQUAL to CMP_EQUAL, strict equal), 39 tests:

- surelog, both modes: FSMBsp13, Icarus/ivltests concat1, concat2, pr534,
  pr639, time6; Icarus/vpi by_name, event1, getp, hello_poke, hello_tf,
  hello_vpi, mipname, nulls1, pokereg, pr521, pr686, pr723, putp, putp2,
  realcb, realtime, realtime2, scanmem, scanmem2, scanmem3, scopes,
  timescale; NoBuiltinClassSysCall; YosysTests/regression/issue_00391.
- surelog, default mode (the testflags row is NO_DATABASE): GoogleSet1Of6
  class_member_test_49, _50, GoogleSet3Of6 class_member_test_48;
  Verilator t_flag_bboxsys, t_flag_csplit, t_flag_fi, t_leak,
  t_lint_comb_use, t_unroll_complexcond.
- uhdm2rtlil, both modes: sv_elab_issues/issue_50.

Still EQUAL, no longer exit 4: EvalFunc, ForLoop, Verilator t_for_comma_bad,
t_for_loop.

Not equal and exit 0 now (another difference, not this pass's): RiscV,
StructVar (a struct_net typespec), Verilator t_lint_unused (a constant's span
from a macro), Zachjs/basic/for_decl (constants).

Still exit 4, not taken: the 8 rows of the unknown-module ground (Ariane2024
also for selects of an error base), ExplictiPorts (EQUAL) and contrib8.2
(MultiPort), npmos2 and rnpmos2 (MOS gate arrays), IbexGoogle (class array
property element), t_var_ref (port direction), uhdm2rtlil issue_2029
(complex conditional), err_enum_instance_scope, and the sv-tests row p371
(CycleDelay).

No independent verifier has run on this pass at the time of writing (the
campaign's verifier runs after the implementer).
