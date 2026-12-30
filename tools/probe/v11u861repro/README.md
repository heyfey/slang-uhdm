# Pass 861, verifier (v11u861repro)

Base: the pushed head 830417dbdc (every pass up to 857); the implementer's
patch (written on 7eb9549d4e, before passes 854, 856, 857) moved onto it
with `git apply -3`, no conflict marker. Direction everywhere: LHS, `-`,
`<`, golden = Surelog v2.3; RHS, `+`, `>` = ours. Cells are run by the cell
runner in both views (`--single-unit` plus the accept options; golden
`-sv -mt 0 -mp 0`, `-elabuhdm` for the elaborated view). Every cell is read
by verdict, by the uhdm-dump diff (parents included) and by the object keys
(idlist23: kind, name, line:col, parent kind and name) golden / base /
patched.

## Verdict per law

| law | site | written twice? | verdict |
|---|---|---|---|
| unknownSysCallIsSysCall861 (`R11U861_UNKSYSCALL_OFF`) | `emitExpr`, `case ExpressionKind::Invalid` (src/ExprEmit.cpp) | no: it builds slang's `CallExpression` of a placeholder system subroutine and hands it to the Call arm, the one writer of `sys_func_call`; the instance-name binding calls slang's `ArbitrarySymbolExpression::fromSyntax`, the binder `DumpVarsTask::bindArgument` calls (SystemTasks.cpp:471), every other argument slang's `Expression::bind` | ACCEPT-WITH-FIX: its second site was another rule (split below); four gaps named as abstentions |
| forInitBadShellIsAssign861 (`R11U861_FORINITSHELL_OFF`, split out by the verifier) | the for-loop arm's initializer branch (src/StmtEmit.cpp) | no; it was the second site of the law above under its switch, but it reads any bad shell over an assignment (XU/xu29: a name into an unknown module's instance), so it is a rule of its own | ACCEPT (own law, own switch, own clauses) |
| unknownVifPropIsBareLogicVar861 (`R11U861_UNKVIFPROP_OFF`) | the class property writer (src/UhdmExporter.cpp) | no: it sets the `vifProp6` road the defined interface takes | ACCEPT-WITH-FIX: wider than golden on an unpacked array (XV/xv05), fixed by § unknownVifArrayAbstains861v |
| forNoInitWritesNothing861 (`R11U861_FORNOINIT_OFF`) | the for-loop arm's last `else` | no (it writes nothing; the report only) | ACCEPT |
| badBlockKeepsItsSymbol861 (`R11U861_BADBLOCKSYM_OFF`) | `emitStmt`, `case StatementKind::Block` | no: it sets `blkSym158`, and the arm's one decision (a symbol makes the block a `named_begin` / `named_fork`) runs as for every block | ACCEPT-WITH-FIX: missed a design with no top (xb28 to xb30) and a parameterized package class (xb31); its unreached abstention is gone (§ badBlockInScopeOrBody861v) |

Verifier's laws (switches `R11V861_*`, master `R11V861_OFF`):

- § callArgLitParent861v (`R11V861_LITARGPARENT_OFF`; src/ExprEmit.cpp, the
  real and the time literal arms of `emitExpr`, helper before `emitExpr`): a
  real or time literal that is a direct argument of a call (system, user
  function or task, method) has the call as parent. The base wrote it with
  no parent for every call, known or not (`$display(9.6)`, XU/xu36); the
  integer and string literal arguments get their parent from the call arms
  (`isLiteralExpr` + `forceConstParent`), the real and time arms honoured only
  operation and bit-select parents. This is item (c): the parentless real
  constant of us03 and Icarus/vpi getp.v.
- § unknownVifArrayAbstains861v (`R11V861_VIFARRAY_OFF`; the class property
  writer): law 2 abstains when the declarator has unpacked dimensions.
- § badBlockInScopeOrBody861v (`R11V861_BLOCKSCOPE_OFF`; `badBlockSym861`
  in src/StmtEmit.cpp, state `blockBodiesWalked861v` in src/law/LawState.h):
  the symbol under the scope being written comes first (one per class
  specialization, per generate iteration), a body or class the root walk
  does not hold is walked once, and a block found nowhere closer takes the
  first symbol, members or not (the implementer's abstention for a block
  with members, unreached by any cell before, is gone: xb31 reached it and
  golden names the block).

## (a) Is a rule written twice

See the table. The two bindings are slang's own binders called, not copied
UHDM writers; the selection between them (a name whose lookup finds an
instance) restates `DumpVarsTask`'s test in six lines. The for-loop site was
a second rule under one switch: it is now § forInitBadShellIsAssign861 with
its own switch (an `R11U` switch, so `R11V861_OFF=1` gives the implementer's
bytes and `R11U861_OFF=1 R11V861_OFF=1` the base's) and its pair. The named
block: law 4 decides nothing about what a named block is; it hands the arm
the symbol slang dropped. `lateParentedStmt856v` (pass 856) is not read or
changed by it.

Golden per site, an unknown system call (both views; E = strict equal on the
verified binary, R = residue; the base is CMP_FAIL on every site where the
call is not dropped by golden too):

| site | cell | golden | verified |
|---|---|---|---|
| initial / final / always / always_ff statement | r11u861 US us01, XU xu01 xu02 | sys_func_call | E |
| non-blocking right side, as an operand | xu03, xu19 | sys_func_call | E |
| blocking right side | r11u861 US us05 | sys_func_call | E |
| continuous assignment right side | r11u861 US us11 | sys_func_call + ref_typespec | R (ref_typespec) |
| net declaration initializer | xu04 | sys_func_call + ref_typespec | R (ref_typespec) |
| parameter value | xu44 | sys_func_call | E |
| if condition, case expression, case item, wait | xu27, xu06, xu05, xu09 | sys_func_call | E |
| immediate assertion condition | xu11 | sys_func_call | E |
| concurrent assertion | xu46 | nothing (base equal) | E |
| constraint | xu10 | nothing (base equal) | E |
| delay `#($my_f(1))` | xu08 (known `$clog2` xu42 E) | sys_func_call | R (law not reached: bad timing control) |
| event control `@(posedge $my_f(clk))` | xu45 (xu47 control) | the event with the call | R (law not reached) |
| port connection | xu07 (known xu40 E) | two high conns | R (one of two written) |
| argument of a known call / of an unknown call | r11u861 US, xu24 | sys_func_call | E |
| fork, generate for (3 iterations), generate if | xu21, xu20, xu26 | sys_func_call | E |
| $unit function, package function, class method, task | xu23, r11u861 US | sys_func_call | E |
| for declaration initializer `int i = $my_f(1)` | xu18 | sys_func_call | E |
| for initializer shell, two initializers, step | r11u861 us18, xu31, xu32 | for-init assignment | E |
| `$t;` and `$t();` | xu12 | sys_func_call | E |
| arguments: string, real, hierarchical, empty slot, parameter / enum / member, ternary / concat / indexed select | xu13, xu14 xu35, xu16, xu25, xu22, xu28 | | E |
| argument: a type `$my_t(int)` | xu17 | int_var argument | R (argument reported) |
| argument: named `.x(a)` | r11u861 US us28 | | R (abstains, base bytes) |
| argument: a clocking event | (Surelog rejects the source) | | not a cell |

## (b) Earlgrey_f49474bc

tlul_adapter_sram.sv:517 is `if (DataXorAddr) begin : gen_data_xor_addr`
inside `always_comb` (a statement block, not a generate block). Golden, both
modes: 11 `named_begin 'gen_data_xor_addr' 517:34 ^if_else ''`. Object keys
(idlist23 with place) before (control base857) and after (this gate's
database):

| mode | golden-only before | ours-only before | golden-only after | ours-only after | keys above golden and base | `named_begin gen_data_xor_addr` golden / before / after |
|---|---|---|---|---|---|---|
| default | 746820 | 184554 | 746818 | 184552 | 0 | 11 / 10 / 11 |
| testflags | 734982 | 182926 | 734980 | 182924 | 0 | 11 / 10 / 11 |

The base named 10 of the 11 copies; the eleventh (the instance where a part
select of the concatenation is reversed and slang drops the block) was an
unnamed `begin`. After: golden's 11, parent `if_else` as in golden, both
modes: two keys toward golden, none away. Our binary was not run on the row
outside the gate.

## (c) The parentless real constant

Golden parents every real or time literal that is a direct argument of a
call: `$display(9.6)` (xu36), `$display(1.5e-3, 2.0)` (xr05), `$pow(2.0, 3)`
(xr06), `$sqrt(2.5)` (xu38), `$display(5ns)` (xr01, xr11), `f(2.5)` (xr03), a
method `c.m(2.5)` (xr12), a task `t(2.5)` (xr13), the unknown calls
(us03, xu14, xu35, xu37, xr02, xr04, xr14); the right side of `r = 9.6` and
`t = 5ns` has none (xr08, xr10). The base wrote none for any call. Fixed at
the two literal arms by § callArgLitParent861v. Every cell above now has a
dump diff of 0 against golden (parents included); before: 2 lines a literal.
Neither gate nor strict comparator reads parents, so no verdict moves.

## (d) The clauses, one step beyond

- Virtual interface property (law 2): `virtual undef_if #(4) v` xv01 E;
  defined `def_if #(4)` xv02 E; a method formal xv03 (golden and base
  equal, law not reached); a module variable xv04 (not the class property
  writer: base bytes, not equal, not this law's); a package variable xv08
  (equal on the base); `local` xv07 E; a parameterized class xv09 E; two
  declarators xv10 E; an unpacked array xv05: BROKEN by the law (a bare
  logic_var where golden has array_var + element logic_var, an object key
  neither golden nor the base has), fixed by the abstention. A typedef: the
  implementer's vi04 residue. `err_enum_instance_scope`: the ErrorType
  property there is `enum { K = 10 } k;` beside `typedef int K;` in class C
  (a redefinition slang is lenient on), no interface: law 2 does not fire
  and the row still reports.
- For statement (law 3): `for (; c;)` xf01, `for (;; s)` xf02, `for (i = 0;;)`
  xf03, `for (; c; i++, j++)` xf04, `for (int i = 0, j = 1; ...)` xf05,
  `for (byte i = 0, j = 1; ...)` xf06 (pass 856's arm), in a class method
  xf07, with a named body xf08: all equal on the base already and byte for
  byte the base's (the law writes nothing). Golden writes no
  vpiForInitStmt at all for an absent initializer (no empty list), as the
  r11u861 FI dumps show.

## (e) Reports removed where golden holds the object

Rows whose exit status moved from 4 to 0 on the gate (cmds.txt of the gate
against control base857): the 69 + 2 conversions, the four rows that were
equal already (EvalFunc, ForLoop, Verilator t_for_comma_bad, t_for_loop) and
seven not equal: RiscV (both modes), StructVar (both modes), Verilator
t_lint_unused (default), Zachjs/basic/for_decl (both modes). On each of the
seven the objects of the constructs the reports named (every
`sys_func_call`, `sys_task_call`, `for_stmt`, `begin`, `named_begin`,
`assignment` key, idlist23 with place) are golden's exactly: golden-only 0
and ours-only 0 on the gate (control: RiscV 5 golden-only, StructVar 1 and 2,
t_lint_unused 1, for_decl 0). The differences left are other ones (strict
comparator's first: RiscV a `logic_net`, StructVar a `struct_net`,
t_lint_unused a constant, for_decl a constant of a generate
`cont_assign`). No signal is lost. The constructs not taken still report
in the gate's census (MultiPort 12, nmos 2, complex conditional 13, class
array property element 7, port direction 2, CycleDelay 2, `expression kind:
Invalid` 42 cells).

## (f) The merge with the head

The implementer's for-loop hunks stand in the initializer branch
(`!fl.initializers.empty() && fl.loopVars.empty()`); pass 856's
§ forHeaderAtomVarKind856 stands in the loop-variable branch above it: no
shared line. The Block-arm hunk sits after `recoverBadBlockScope158` and before
the arm's own reads; pass 854's struct typedef listing reads the block's
symbol, which law 4 now gives a bad block too (xb27: a localparam member,
equal). Every gated case of passes 854, 856, 857 and 158 (tests/probe
r11u854repro, v11u854repro, r11u856repro, v11u856repro, r11u857repro,
v11u857repro, r11u158repro: 398 cases, both views, 796 runs) is byte for
byte the base's on the verified binary, exit 0 on all.

## (g) Conversions and residues

The gate's surelog conversions are the implementer's 69 lines exactly (38
tests: FSMBsp13, Icarus/ivltests concat1 concat2 pr534 pr639 time6, the 22
Icarus/vpi rows, NoBuiltinClassSysCall, YosysTests issue_00391 in both modes;
GoogleSet class_member_test_48 49 50, Verilator t_flag_bboxsys t_flag_csplit
t_flag_fi t_leak t_lint_comb_use t_unroll_complexcond in the default mode),
uhdm2rtlil the 2 (sv_elab_issues issue_50, both modes). None of them was
converted by passes 854, 856 or 857 meanwhile, and none of theirs moved
(regressions=0). Icarus/vpi/getp.v (testflags), run by hand on its own
command line: STRICT_EQUAL to golden with `--parent 1` too, no parentless
constant (the implementer's ours-above-both key there is gone).

Residues (first difference, golden's lines, mechanism):

- r11u861 US/us11, XU/xu04 (`assign w = $my_f(a)`, `wire [7:0] w = $my_f(a)`):
  `< |vpiTypespec: \_ref_typespec: (work@top) ... \_logic_typespec` on the
  sys_func_call; the continuous assignment writer stamps that ref_typespec
  from slang's call node type, which is the error type for the placeholder
  call.
- XU/xu07 (port connection): `< |vpiHighConn: \_sys_func_call: ($my_f) ...
  \_port: (i), line:1:30`: the elaborated port's high conn; that writer does
  not reach the Invalid arm.
- XU/xu08, xu45 (delay, event control): golden's call in the delay / event;
  slang gives an InvalidTimingControl, which never reaches `emitExpr`.
- XU/xu17 (`$my_t(int)`): `< |vpiArgument: \_int_var: (work@top)`: slang
  binds no data type in that argument (no AllowDataType), the argument stays
  reported.
- r11u861 US/us28 (named argument): the law abstains, base bytes.
- XU/xu29 (`for (i = u.x; ...)`, unknown module): the for-init assignment is
  golden's after § forInitBadShellIsAssign861; golden's `hier_path (u.x)`
  right side and the unknown module's `module_inst` are pass 858's ground.
- XV/xv05 (array of an unknown interface): golden `array_var v` over a
  `logic_var` element: abstains, base bytes.
- r11u861 VI/vi04 (typedef): golden's design-level `interface_typespec`.
- XB/xb34 (localparam in a block of a parameterized package class): only
  `< p::C::t::tb::L` against `> p::C::t::tb.L`, the base's residue of the
  same block when it binds (XB/xb35, byte for byte the same diff).
- XR/xr07 (`parameter real P = $sqrt(4.0)`): `< |vpiDecompile:4.0` against
  `> 4.000000`, the base's (pn SAME).
- XU/xu41 (`wire [7:0] w = $clog2(a)`, known): the base's strict difference
  (count), pn SAME.
- r11u861 BB/bb09: law 4 names the block as golden; the operands slang drops
  from the bad concatenation stay missing (slang gives no operands).

## Grids and identities

- The implementer's 53 cells reproduce in both views on the moved binary:
  every cell STRICT_EQUAL except us11, us28, vi04, bb09; us03 strict equal
  with the parent missing (gn=2), now gn=0.
- Verifier's held-out grid: 114 cells (XU 45, XV 9, XF 8, XB 37, XR 15),
  both views. 101 are STRICT_EQUAL on the verified binary and stand under
  tests/probe/v11u861repro/cases with LAW files; 13 residues under
  tools/probe/v11u861repro/cases. Three cells were dropped as not cells:
  `$my_t(@(posedge clk))` (Surelog syntax error), `$display(int)` and
  `undef_cls k;` (slang errors).
- Breaks found (right before or an object neither golden nor the base has):
  XV/xv05 (law 2), the parentless real constants (us03, getp; the base's
  too), XB/xb31 (a `sys_func_call` parented at an unnamed `begin`, golden
  `named_begin tb`). After the fixes: keys above both golden and the base,
  0 on every cell of both grids, both views; right-before-wrong-after 0.
- Exit status: the verified binary exits 0 or 4 on every cell of both
  views (14 runs exit 4, all residues); uhdm-dump 0 everywhere; the
  comparators 0, 1, 2 or 255 (not equal), no signal.
- Switch-off identity (byte for byte, both views, 165 case files):
  `R11U861_OFF=1 R11V861_OFF=1` = the base binary on 330 of 330 runs;
  `R11V861_OFF=1` = the implementer's moved binary on 330 of 330.

## Gate

Prediction, written before the gate: probe `regressions=0 conversions=0
changes=0 only-fresh=121` (the implementer's 20 cases and the verifier's
101); surelog `regressions=0 conversions=69`, the implementer's 69 lines
(38 tests), none of them converted by passes 854, 856, 857 meanwhile, none
lost to the fixes (law 2's abstention reaches no GoogleSet row: their
properties have no dimensions); uhdm2rtlil `regressions=0 conversions=2`
(sv_elab_issues issue_50, both modes); svtests `regressions=0 conversions=0
changes=0`. The content scan lists, beside the converted rows, the
implementer's RiscV, StructVar, t_lint_unused (both modes), for_decl and
Earlgrey_f49474bc (both modes), and rows where the real-literal parent moved
bytes only (not a strict difference).

The gate on the verified binary (`tests/sweep.sh --corpus "probe surelog
uhdm2rtlil svtests"`, exit 0):

- probe: `regressions=0 conversions=0 changes=0 only-fresh=121 only-committed=0`
- evidence census: `runs=143270 deaths=4 exit5=4 exit4=273`, all four the
  known slang deaths (r11u853 tu03, v11u511 cq04, both views), 0 new
- surelog: `regressions=0 conversions=69 changes=0 only-fresh=0 only-committed=0`
- uhdm2rtlil: `regressions=0 conversions=2 changes=0 only-fresh=0 only-committed=0`
- svtests: `regressions=0 conversions=0 changes=0` (the one TIMEOUT,
  uvm_tb_build_ss_tb, is TIMEOUT in the baseline and the control too)

Movers against the prediction: exactly as predicted in every stage.

Content scan (scripts/content_scan.sh, the gate against control base857,
strict comparator of the tree, the same binary as strictcmp.bin): 200 rows
moved: 121 ONLY_SWEEP (the new cases of both passes), 2 RAW_STRICT_EQUAL
(probe t07 and sv-tests tnoc, the known noise of every scan), 79 NOT_EQUAL:

- the 71 conversion lines of the gate (69 surelog, 2 uhdm2rtlil): control's
  not-equal database against the gate's equal one;
- RiscV (both modes), StructVar (both modes), Verilator t_lint_unused
  (default), Earlgrey_f49474bc (both modes): the implementer's list. Object
  keys golden-only / ours-only before and after (idlist23, place kept):
  RiscV 127/85 to 121/85 (each mode), StructVar 5/2 to 2/2 (default) and
  43/2 to 38/2 (testflags), t_lint_unused 6/4 to 4/4, Earlgrey above; keys
  above both golden and the base 0 on every one;
- Ariane2024 (default), outside the implementer's list: law 4 names 15
  blocks golden names (`axi_fsm`, `stall_issue`, ...; 209 assignment keys
  move from `^begin ''` to golden's `^named_begin`): golden-only 101672 to
  101490, ours-only 9557 to 9375. One key reads above both golden and the
  base: `ref_obj 'issue_instr_i' 138:18 ^named_begin 'stall_issue'`. It is
  the base's own object (one before, one after; the base parents it at the
  unnamed `begin`, golden writes a `hier_path 'issue_instr_i.fu'` there, the
  unknown-module ground of pass 858) whose parent block now carries golden's
  name: no object is added.

No uhdm2rtlil row moved bytes while staying not equal (issue_50 converts in
both modes). Zachjs/basic/for_decl moved its exit status only (no content).

No Surelog bug found. No Surelog run of the verifier outside the cell runner.

## Landing check (master, land-change 1a)

The verified patch applied on the head without a conflict: the
pass's four directories and the four sources are the verifier's,
byte for byte. The base binary is the build of the head, the landing
binary the build of the head with this pass. Every run takes the
options the gate gives slang.

The master's four cells (`landing/z01` to `z04`, written after the
verifier delivered: unknown system calls as statements, in a
condition, in an operand and in a function, with a string, a real and
a time argument; named blocks and a named fork that hold such a call,
with a `disable`; `for` statements without an initializer, with an
unknown call as the initializer and with no clause at all; class
properties typed by an interface no file defines, and real and time
literals as arguments of known calls): not equal on the base in both
views, STRICT_EQUAL on the landing binary in both views, with an empty
dump difference against golden.

The 254 landing cells of earlier landings: 252 give the base's bytes
in the definition view and 250 in the elaborated view (Surelog dies
on two there, so they have no golden, as before). `v11u844 z04` gives
no database on either binary. `v11u776 z02` moves toward golden in
both views (12 -> 10 keys only ours has, 11 -> 9 only golden has):
the real literal `2.0` that is an argument of a function call gets
the call as its parent, as in golden. The base writes that literal
twice where golden writes it once, so the key with golden's parent
stands twice: the base's second object, not a new one (the count of
objects is the base's).

The pass's own cells (167, both views): the 121 gated cases are
STRICT_EQUAL on the landing binary in both views; of the 46 evidence
cells none stands further from golden than on the base; by object
keys 252 cell-views are nearer, 82 the same, none further; no cell
holds a key above golden's and the base's count, and no unreached
object is new.

### The landing gate

One gate for passes 861, 862 and 858, on the landing binary of the
three, all five stages, exit 0:

    probe       regressions=0 conversions=3 changes=0 only-fresh=320 only-committed=0
    evidence    runs=143709 deaths=4 (the four listed, inside slang)
    surelog     regressions=0 conversions=1298 changes=2 only-fresh=0 only-committed=0
    uhdm2rtlil  regressions=0 conversions=18 changes=0 only-fresh=0 only-committed=0
    downstream  regressions=0
    svtests     regressions=0 conversions=6 changes=0

This pass's part: 69 of the surelog conversions, 2 of uhdm2rtlil's
and 121 of the fresh probe cases. In both modes: FSMBsp13,
NoBuiltinClassSysCall, issue_00391/top.v of YosysTests, of Icarus
ivltests concat1.v, concat2.v, pr534.v, pr639.v and time6.v and the
22 vpi sources by_name.v, event1.v, getp.v, hello_poke.v, hello_tf.v,
hello_vpi.v, mipname.v, nulls1.v, pokereg.v, pr521.v, pr686.v,
pr723.v, putp.v, putp2.v, realcb.v, realtime.v, realtime2.v,
scanmem.v, scanmem2.v, scanmem3.v, scopes.v and timescale.v, and of
uhdm2rtlil sv_elab_issues/issue_50. In the default mode:
class_member_test_49.sv and class_member_test_50.sv of GoogleSet1Of6,
class_member_test_48.sv of GoogleSet3Of6, and of Verilator
t_flag_bboxsys.v, t_flag_csplit.v, t_flag_fi.v, t_leak.v,
t_lint_comb_use.v and t_unroll_complexcond.v. A row belongs to the
pass whose verifier's gate read it as this gate does: every moved row
of the gate has one such pass. Content scan against the control sweep
of the head before the three passes: 1819 databases moved, and they
are the union of the three verifiers' scans (200 of this pass, 171 of
pass 862, 1449 of pass 858; Ariane2024 in the default mode is in this
pass's and in pass 858's).
