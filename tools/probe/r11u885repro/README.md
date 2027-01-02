# Pass 885 (implementer): an object at one declaration

Base: the pushed head 7e26ef7dff plus pass 882 as verified plus pass 881 as
delivered (scratch commit a5640bd8fe). Pins: slang v12.3, Surelog and UHDM
v2.3. Direction everywhere: LHS, `<`, `-`, golden = Surelog; RHS, `>`, `+` =
ours.

## Step 0: the rows on the base binary

Measured with the harness (`vg.sh --filter`, both modes, every golden a cache
hit) on the base's binary. Exit status of our binary 0 on every row; every row
reads CMP_NOTEQUAL (the Verilator rows are `-noelab` in testflags:
NO_DATABASE, default only). Keys = object keys (idlist23: kind, name,
line:col, parent kind and name) only golden has / only ours has, default mode.

| row | modes | first difference (golden / ours) | keys |
|---|---|---|---|
| s:Yosys/simple/task_func.v | d,t | ours a ref_typespec (`work@task_func_test03.test.TEST`, actual the integer_typespec 77:4) under the constant `0` of `for (i = 0; ...)` 78:13, `i` declared in the function's body block `begin : TEST integer i;`; golden none | 0/1 |
| s:YosysTestSuite/simple/task_func.v | d,t | the same source | 0/1 |
| s:YosysTests/regression/issue_00888/top.v | d,t | ours a ref_typespec (actual an int_typespec 8:1 minted at the localparam's declaration) under the constant `2` folded from `DATADEPTH` in `data2[i][DATADEPTH-2:0]` of a generate-for's always block, `localparam DATADEPTH = 2**SELWIDTH;`; golden the constant without a typespec | 0/4 |
| s:Verilator/t_func_endian.v | d | ours a ref_typespec under the io_decl `Nibble` (`input Nibble;`, 81:13), actual an unlocated logic_typespec; the only calls stand in a ternary arm of continuous assignments, `noswap ? in[..] : EndianSwap(nibble, in[..])`; golden none | 3/5 |
| u:yosys_issues/issue_3618_incorrect_output_when_clog_used_in | d,t | golden a ref_typespec (`work@top`, actual the function's return typespec 14:9) under the func_call `narrow` 17:20; ours none | 1/8 |
| s:Verilator/t_lint_implicit_port.v | d | golden the implicit logic_net `implicit_also` 16:30 among the module_inst's nets; ours has the object in another collection | 0/0 |
| s:YosysTests/simple/zinit_error/synth.v | d,t | golden the attribute `src` 167:22 under the logic_net `_22_` (`reg [0:0] _22_ = 1'h0;` 168, no attribute of its own): the attribute is the one written inside the expression `! (* src = "../top.v:77" *) pre` of line 167 | 2/0 |
| s:YosysTests/regression/issue_00655/top.v | d,t | golden attributes on nets declared `(* dont_touch = "true" *) reg x = 1'd0;` (the elaborated net-declaration assignment's left side) that ours lacks; and `KEEP` of an instance `(* KEEP = "TRUE" *) STARTUPE2 ...` on the next reg `storage_2` | 20/5 |
| s:Verilator/t_typedef_signed.v | d | the design's typedef `rc_t` 8:9 (a `$unit` vector typedef used by a port): golden's listed object is its own, ours is the object the port binds | 9/4 |
| s:Zachjs/relong/struct.sv | d,t | the same for `Word_t` 3:9 (a `$unit` vector typedef used by a member of a `$unit` struct and by variables) | 12/2 |
| s:Verilator/t_typedef_port.v | d | the same head, further | 14/11 |
| s:YosysTests/regression/issue_01360/top.v | d,t | golden a logic_net `not_an_empty_interface` in the interface_inst, ours a logic_var (a `.v` file) | 2/4 |
| s:Icarus/ivltests/assign3.2D.v | d,t | golden's `deassign {a,b,c,d}` holds the ref_obj `a` alone; ours the concatenation | 1/5 |

None of these rows is named in `results/moved_by_slang-v12.3-surelog-v2.3.txt`
as moved by slang v12.3 alone: the first differences are exporter rules on
this matrix (Surelog v2.3's evaluator, elaborator and listener), not inputs
slang changed.

### The reductions (both views, base binary, cells under tools/probe/r11u885repro/cases)

| cell | row | golden / base |
|---|---|---|
| R1/r01_fn_namedbegin_for | task_func | for-init `i = 0`, `i` in the function's body block: no ref_typespec / a ref_typespec to `i`'s integer_typespec |
| R1/r20_fn_nested_for | (pair) | the same block one level deeper (`begin begin : blk integer i; ... end end`): golden stamps, base equal |
| R1/r09_fn_begin_store, r10_fn_local_store | (pair) | `t = 8'd5;`, `t` in the body block / declared at the function level: golden bare / stamped |
| R1/r12_sv_fn_begin_store, r11_sv_fn_local_store | (pair) | the same in an ANSI function: bare / stamped |
| R1b/b01_gen_psel_lp | issue_00888 | `localparam D = 2**W;` folded in a generate-for's always block: no typespec / a ref_typespec to a minted int_typespec |
| R1b/b04_gen_psel_lp_plain | (pair) | `localparam D = 2;`: golden's copy carries the parameter's int_typespec, base equal |
| R2/f01_tern_call | t_func_endian | `assign o = s ? i : f(n, i);`, `input N;`: io_decl bare / typed |
| R2/f02_direct_call | (pair) | `assign o = f(n, i);`: typed in both, base equal |
| N/n01_attr_reg_init | issue_00655 | `(* dont_touch = "true" *) reg r = 1'd0;`: the elaborated net-declaration assignment's left side carries a copy of the attribute / none |
| N/n02_attr_reg | (pair) | `(* dont_touch = "true" *) reg r;`: no such assignment; base equal |
| N/n05_leak_expr_attr | zinit_error | `assign y = ! (* src = "x" *) b; reg r = 1'd0;`: golden puts `src` on `r` |
| N/n06_leak_inst_attr | issue_00655 (KEEP) | `(* KEEP = "TRUE" *) sub u(...); reg r;`: golden puts `KEEP` on `r` |
| O/o03_deassign_concat | assign3.2D | `deassign {a, b};`: golden the ref_obj `a` alone |
| O/o01, o02 | issue_01360 | `logic x;` in an interface instantiated before or after its declaration (.sv): equal on the base: the row's property is another (see the table of rows left) |

### The regrouping by mechanism

| mech | golden's rule (Surelog step: a lead, golden the judge) | exporter function today | rows | nearest |
|---|---|---|---|---|
| R1a | evalFunc (UHDM templates/ExprEval.cpp:9060) runs the function's outermost begin/named_begin statements directly (:9273-9320) and never emplaces that block's Variables into local_vars (a nested block's go through evalBlock_ :8540); setValueInInstance's stamp (:8505-8520) is local_vars[name] else the left side's own typespec, so a store to a body-block variable is not stamped | stampEvalFuncLocals497's replay (TaskFuncEmit.cpp, § evalFuncLocalLit497 and its followers: the assignment arm types every store's literal by the variable's typespec) | task_func (Yosys, YosysTestSuite: 4 rows) | 0/1 |
| R1b | the generate-scope process clones the instance's param_assign constant with its ref_typespec; an untyped parameter whose value is an operation has no typespec on that constant | the generate-process parameter fold (ExprEmit.cpp, § genProcParamFold's arm with § genProcFoldTsKeepsScope154): it always writes a ref_typespec, minting an int_typespec at the declaration for an untyped parameter | issue_00888 (2 rows) | 0/4 |
| R2 | the evaluator reaches a call of a continuous assignment's right side only where reduceExpr runs it: the whole right side, or under operations whose other operands are constant; a net or variable operand elsewhere in the operation stops it (constantOperands pre-check), so the bare formal is never typed | bareFormalTsReached's roots (TaskFuncEmit.cpp, ElabCallScan: every call of an elaboration or continuous expression) | t_func_endian (1 row) | 3/5 |
| N | writeCont_assign clones the net for the net-declaration assignment's left side (clone_tree copies vpiAttribute) | the net-declaration assignment writer of emitInstance (ModuleEmit.cpp, the fresh `lnet`): no attributes | issue_00655 (part of 2 rows) | 20/5 |
| N-leak | an attribute instance that Surelog does not attach where it stands (an operator's, an instantiation's) is attached to the next net declaration | none | zinit_error (2 rows), issue_00655 (the KEEP part) | 2/0 |
| U | the design's `$unit` typedef listing is an object of its own, the uses bind copies | the `$unit` typedef listing (the listed object is the first use's) | t_typedef_signed, struct.sv (2), t_typedef_port | 9/4 |
| R3 | a func_call's ref_typespec named by the module, bound to the return typespec | the func_call writer | issue_3618 (2 rows); MultiDimParamFuncCall (listed) stands on the same head | 1/8 |
| O1 | `deassign {a,b,c,d}` keeps the first operand | none | assign3.2D (2 rows) | 1/5 |
| O2 | a `logic` in an interface instance of a .v file | | issue_01360 (2 rows) | 2/4 |

Order taken (by rows they would convert, then distance): R1a (4 rows), R1b
(2), R2 (1), N (the attribute copy: part of issue_00655, which still holds
the leak, so it converts no row by itself). The four laws of the pass; U, R3
and the O rows go to the table of rows left.

## The laws

Every grid below is both views (parse and `--elabuhdm`), golden against the
base binary and against final.bin, by the comparators' chain and by object
keys (idlist23). Cells under `tests/probe/r11u885repro/cases` are equal in
both views on final.bin; cells left under `tools/probe/r11u885repro/cases`
are residues or abstentions. Clauses and their pairs: `CLAUSES`.

### § evalBodyBlockLocalBare885 (TaskFuncEmit.cpp, stampEvalFuncLocals497's assignment arm; R11U885_BODYBLOCKLOCAL_OFF)

A clause of § evalFuncLocalLit497: evalFunc runs the statements of the
function's OUTERMOST begin / named begin directly and never emplaces that
block's variables into local_vars, so setValueInInstance finds no typed
local for a plain-name store to such a variable and the literal stays bare
(r01 named begin, r05 begin, r09 a store, r12 an ANSI function, r13 with a
parameter, r17/r19 followed by the return, r22 in a generate block). A
variable declared one block deeper goes through evalBlock_ and keeps the
stamp (r07, r20); one the function itself lists keeps it whatever block
also lists it (r10, r11: an ANSI function's body variables are listed by the
function and by its implicit block). A select's store (r23) is another arm
and is right on the base. Abstention: a package function (r21) takes the
stamp as golden does, the row stays open at the package typespecs'
vpiInstance.

### § genProcFoldUntypedOpBare885 (ExprEmit.cpp, the generate-process parameter fold; R11U885_GENFOLDOPBARE_OFF)

A clause of § genProcParamFold: the fold clones the instance's param_assign
constant. An untyped parameter whose value is an operation or a name
(b01 `2**W`, b05 `W`, b06 `W+1`, b07 a `parameter`) has no typespec on that
constant, so the folded constant is bare; a literal value carries the
implicit int_typespec (b04, the pair) and a declared type its declared
typespec (b03). Outside a generate scope the fold is another writer (b02,
equal on the base); three generate iterations (b08) are equal on both.

### § caOpCallNotReached885 (TaskFuncEmit.cpp, ElabCallScan and bareFormalTsReached; R11U885_CAOPCALL_OFF; state caOpBlocked885 / reachRoots885 in LawState.h)

A clause of the bare-formal stamp's roots: reduceExpr reaches a user call of
a continuous assignment's right side (or of a net declaration's initializer)
only through operations whose DIRECT operands pass its constantOperands
pre-check; a ref_obj it cannot value (a net, a variable, a port, a formal)
or a part select refuses the operation and the call under it is never run,
so the function's bare formals get no typespec. Pairs: f03 `f(n,i) & i`
against f08 `f(n,i) & 8'hff`; f12 a part select operand; f11 a replication
over nets passes (only direct operands are read, and the replication is an
operation); f01/f05 a conditional's arm beside a net condition against f02
the call as the whole right side; f13 a net declaration's initializer
against f14. Residue (not this law's writer): where the call is not reached
the ACTUALS of the call keep the base's formal stamp, golden leaves them
bare (f04 a constant condition, f06 a concatenation, f07 the call as the
condition, f15 in a generate block): the actual-stamp writer of ExprEmit
(`argCtxOk`) has its own predicate; every such cell moved toward golden and
has no object golden and the base lack. f09 (`1'b0 ? 8'h0 : f(..)`, golden
ran the call and left the actuals bare) is the base's.

### § ndaFreshLhsAttrCopy885 (ModuleEmit.cpp, emitContAssigns' fresh net-declaration-assignment left side; R11U885_NDALHSATTR_OFF)

writeCont_assign's left side of an elaborated net declaration assignment is
a clone of the listed net, and clone_tree copies vpiAttribute: golden lists
each attribute under the net and again under the fresh left side (n01, n04 a
vector, n07 two attributes, n09 a wire, n11 an operation initializer). No
initializer, no left side (n02, n03). An initializer that is a net shares
the listed net as the left side (n10: no copy). Abstentions: a declaration
in a generate block is written by the generate cell writer (n08, golden
copies there too); an unpacked array's listing is an array_net, not a net
(n12: the base's bytes; reading it as a net was the first build's slip, it
read a foreign member on r11u297repro VI/v13_unpacked_and_init and wrote a
database uhdm-dump could not print; the arm now reads only the net classes).

### Grid counts (cell x view, final.bin)

| group | cells x views | right on base | right after | wrong after | right before, wrong after |
|---|---|---|---|---|---|
| R1 (R1a) | 46 | 22 | 40 | 6 | 0 |
| R1b | 16 | 12 | 16 | 0 | 0 |
| R2 | 30 | 10 | 20 | 10 | 0 |
| N | 24 | 12 | 17 | 7 | 0 |
| O (table) | 6 | 4 | 4 | 2 | 0 |

Cells with an object neither golden nor the base has (idlist23 keys, every
cell, both views): 0. The elaborated view of R1b b01/b05-b07 and of N
n01/n04/n07/n09/n11 is equal on both binaries with other bytes: the same
dump (R1b: the minted int_typespec no longer exists), N: the attribute key
golden has and the base lacked.

### The rows on final.bin (vg.sh, both modes)

| row | modes | status |
|---|---|---|
| Yosys/simple/task_func.v | d,t | CMP_EQUAL strict equal, keys 0/0 |
| YosysTestSuite/simple/task_func.v | d,t | CMP_EQUAL strict equal, keys 0/0 |
| YosysTests/regression/issue_00888/top.v | d,t | CMP_EQUAL strict equal, keys 0/0 |
| Verilator/t_func_endian.v | d | CMP_EQUAL strict equal; keys 3/3 as on the base (parentless constants and a typespec's parent the strict comparator excuses) |
| YosysTests/regression/issue_00655/top.v | d,t | CMP_NOTEQUAL: keys 20/5 to 6/5; the next difference is the leak (`KEEP` of an instance on `storage_2`) and parentless constants |

## The neighbours, base against final.bin byte for byte

Every dut.sv / dut.v under the implementer's and verifier's probe
directories of passes 497 519 521 533 537 691 729 516 546 601 646 710 712
754 786 553 515 575 718 820 154 266 578 282 167 717 607 664 880 271 428 438
847 297 620 873 181 188 402 449 738 751 842 843 865 60 236 750 850 666 614
640 836 854 878 (the laws standing in the functions this pass touches, and
the token-place and operation-end passes the brief names), 11 561 cells,
both views, with the harness's accept options: no death, no exit status
moved, and outside this pass's own cases four cells move, all under
tools/probe, all from a difference to STRICT_EQUAL in both views:

| cell | law that moves it | base / final.bin |
|---|---|---|
| tools/probe/v11u854repro/cases/AT/at09 | ndaFreshLhsAttrCopy885 | CMP_FAIL / STRICT_EQUAL (parse view; elaborated equal on both) |
| tools/probe/v11u854repro/cases/D/da23_region_reg_init | ndaFreshLhsAttrCopy885 | CMP_FAIL / STRICT_EQUAL (parse view) |
| tools/probe/v11u546repro/cases/C/c18_bitsel_arg | caOpCallNotReached885 | CMP_FAIL / STRICT_EQUAL both views |
| tools/probe/r11u691repro/cases/LS/l15_begin_local | evalBodyBlockLocalBare885 | CMP_FAIL / STRICT_EQUAL both views |

No case under tests/probe outside this pass moves.

## The stages before the gate, and the prediction of the gate's movers

The surelog and uhdm2rtlil stages, once each on final.bin (heavy.sh), read
against the committed baselines and then our databases against the control
sweep base880 (content_scan.sh, two jobs):

- surelog: regressions=0 conversions=15. Of the base (pass 882): RFADC.v
  (d,t), sparc_exu_shft.v (d,t), t_param_first_a.v; (pass 881, confirmed
  byte-identical on the base binary): std-3.11.1-parameters.v (d,t),
  t_param_long.v. This pass: Yosys/simple/task_func.v (d,t),
  YosysTestSuite/simple/task_func.v (d,t), issue_00888/top.v (d,t),
  t_func_endian.v (d).
- surelog content (27 pairs): the conversions above; pass 881's open movers
  (faxi_master.v d,t and t_altera_lpm.v byte-identical to the base binary;
  Tnoc d,t and YosysOpenSparc by name); this pass's open movers:
  issue_00655/top.v (d,t: the attribute copies, keys 20/5 to 6/5) and
  Unisim FIFO18E1.v and FIFO36E1.v (d,t): one folded constant of the
  generate block genblk12 loses the ref_typespec to a minted int_typespec,
  golden's constant there is bare (genProcFoldUntypedOpBare885).
- uhdm2rtlil: regressions=0 conversions=4, all pass 881's
  (EnumParameterInNestedModules, LargeModuleParameter, d,t); content: those
  four pairs only.

Prediction for the gate: regressions=0 in every stage; the probe stage
converts pass 882's r11u204verify V191/rp2 and lists the fresh cases of
passes 881, 882 and this pass (46 under tests/probe/r11u885repro); the
surelog and uhdm2rtlil lines as above; the sv-tests stage moves no row
(no function this pass touches has a cell of its shapes that moved).

## The table of rows not converted

| row | mechanism | minimal source | why not taken |
|---|---|---|---|
| YosysTests/simple/zinit_error/synth.v (d,t) | N-leak: golden attaches an expression's attribute instance to the next net declaration | N/n05_leak_expr_attr: `assign y = ! (* src = "x" *) b; reg r = 1'd0;` | wrong binding against IEEE 1800-2017 5.12 (an attribute instance on an operator applies to the operator); reported, not copied |
| YosysTests/regression/issue_00655/top.v (d,t) | N-leak: an instance's attribute lands on the next reg | N/n06_leak_inst_attr: `(* KEEP = "TRUE" *) sub u(...); reg r;` | wrong binding against IEEE 1800-2017 5.12 (the attribute applies to the instantiation); the N part converted |
| Verilator/t_typedef_signed.v, Zachjs/relong/struct.sv (d,t), Verilator/t_typedef_port.v | U: the design's `$unit` typedef listing is its own object, the uses bind copies | (the rows) | a listing law beside thousands of bound typedefs: beyond four laws |
| yosys_issues/issue_3618_... (d,t) | R3: a func_call's ref_typespec named by the module, bound to the return typespec | (the row) | beyond four laws |
| Icarus/ivltests/assign3.2D.v (d,t) | O1: `deassign {a,b,c,d}` keeps the first operand | O/o03_deassign_concat | wrong binding against IEEE 1800-2017 10.6.1 (deassign takes a variable_lvalue; a concatenation is one) |
| YosysTests/regression/issue_01360/top.v (d,t) | O2: a logic in an interface of a .v file is a logic_net in golden | O/o01, o02 (.sv: equal on the base) | not reduced to a standalone cell |
| Verilator/t_lint_implicit_port.v (d) | an implicit net in another collection | (the row) | not measured in this pass |
