# Pass 868 (implementer): what golden's elaboration folds to a constant and what it keeps

Base: the pushed head 092da8b50b (passes 859 and 863 landed) plus pass 865 as
its implementer delivered it (scratch commit c792a1b7e5). Direction
everywhere: LHS, `-`, golden = Surelog v2.3; RHS, `+` = ours. The base's
binary is the build of exactly the base's sources.

## Step 0: the rows on the base, both modes (written before any edit)

Every row of the brief (40 rows of the Surelog suite, six of uhdm2rtlil) run
on the base binary through `scripts/verify_golden.py --filter`, modes default
and testflags. Exit status of our binary 0 on every row (no death). The first
difference is uhdm-cmp's first pair; keys are the object-key listing
(`idlist23`: kind, name, parent kind and name, place left out, with
multiplicity): golden's objects / keys only golden has / keys only ours has.
testflags: the Verilator rows read NO_DATABASE in both tools (`-noelab`);
every other row reads CMP_NOTEQUAL with the same first difference as in the
default mode and the same key distance.

Note on the run: a `--filter` run from the worktree hashes the nine Unisim
batch rows to other golden cache keys than the gate (their `../glbl.v`), so
the harness built their goldens with the pinned Surelog in the row's work
directory; they were read from there. Three Verilator rows
(t_bitsel_struct2, t_array_packed_sysfunct, t_math_signed3) read a
`__FILE__` string first in such a run (the worktree's path against the main
checkout's); their first difference of the gate's own run is the one the
census names (a `$bits` / `$size` / `$signed` call), read after the string.

| row | default / testflags | first difference (golden / ours) | keys N / G / O (default) |
|---|---|---|---|
| u: slang_issues/issue_1883 | CMP_NOTEQUAL both | module_array range `[$bits(pkg::st_t)-1:0]` (25:14), both views: constant UINT:2 size 64 / sys_func_call `$bits` over a ref_obj | 236 / 2 / 4 |
| u: sv_elab_issues/issue_196 | CMP_NOTEQUAL both | elaborated param_assign `NumStages = int'($ceil($ln(1.0*NUM_OPERANDS)/...))`: the `$ln` argument `1.0*NUM_OPERANDS` is REAL:64.0 / the operation; then golden writes NO generate block for `for (stage_GEN = 0; stage_GEN < NumStages ...)` (it cannot evaluate `$ln`, NumStages stays an operation), ours the three IEEE iterations | 225 / 2 / 28 |
| u: yosys_issues/issue_50_bram | CMP_NOTEQUAL both | elaborated param_assign `nbit_read_addr = n_mem_elements == 1 ? 1 : log2(n_mem_elements)` (467:32): constant UINT:9 size 32 with a ref_typespec to the function's `integer` return typespec / the operation over the call kept | 6004 / 35 / 81 |
| u: yosys_issues/issue_3618 | CMP_NOTEQUAL both | THE REVERSE: `assign o = to_int(narrow(X))`: golden's elaborated cont_assign is the definition's (the call kept, no fold) and the inner func_call `narrow` carries a ref_typespec to to_int's FORMAL typespec (14:9); ours an elaborated cont_assign with the constant 4294967295 | 182 / 1 / 8 |
| u: slang_issues/issue_1782 | CMP_NOTEQUAL both | `parameter int DIN_INT = '{4,4}`: golden keeps the param_assign Rhs (an assignment pattern operation, 49:27) / ours writes none; then 400 lines of macro (token paste) locations | 492 / 22 / 4 |
| u: constfunc_local_array_neg_range | CMP_NOTEQUAL both | elaborated param_assign `avm2 = array_value(-2)` (the call golden cannot run, kept in both tools): the argument is INT:-2 size 64, span 18:33-18:34 (the `-` token), with a ref_typespec to the formal's `integer` typespec / the unary minus operation | 287 / 2 / 2 |
| Unisim RIU_OR.v | CMP_NOTEQUAL both | `localparam real SIM_VERSION_REG = SIM_VERSION` (`parameter real SIM_VERSION = 2.0`): golden UINT:2 with a real_typespec / ours a ref_obj; then golden INT:2000 where ours REAL:2000.0 | 928 / 2 / 1 |
| Verilator/t_bitsel_enum.v | CMP_NOTEQUAL / NO_DATABASE | elaborated cont_assign Rhs `ENUM_VAL[0]` (an enum constant's bit select): constant `1'b1` / bit_select | 170 / 3 / 0 |
| Yosys/simple/undef_eqx_nex.v (and YosysTestSuite) | CMP_NOTEQUAL both | `assign y[1] = 0/1;`: golden an elaborated cont_assign with INT:0 size 64 / ours the definition's (no fold); `0/0` and `0/1 === 32'bx` are kept by both | 172 / 4 / 0 |
| Verilator/t_func_real_param.v | CMP_NOTEQUAL / NO_DATABASE | param_assign 15:15 `get_real_one(1'b0)`: REAL:1.1 / func_call | 132 / 1 / 3 |
| Verilator/t_tri_graph.v | CMP_NOTEQUAL / NO_DATABASE | `assign ck[1:0] = {1'bz,{1{1'b0}}}`: golden an elaborated cont_assign with BIN:z0 size 2 / ours none | 157 / 5 / 0 |
| Icarus/ivltests/mcl2.v | CMP_NOTEQUAL both | THE REVERSE: cont_assign 43:21 `-1024'h18`: golden keeps the operation / ours INT:-24 size 6 | 472 / 4 / 2 |
| Verilator/t_param_bit_sel.v | CMP_NOTEQUAL / NO_DATABASE | `wire b = a[0]` (`parameter a = 1'b0`): golden's elaborated Rhs is the parameter's constant (18:18, BIN 1'b0) / ours a bit_select | 143 / 4 / 2 |
| Verilator/t_array_interface.v | CMP_NOTEQUAL / NO_DATABASE | THE REVERSE: an interface array index `ifs[return_3()]` (40:24): golden keeps the func_call / ours a constant with the decompile `return_3()` | 480 / 1 / 3 |
| Verilator/t_math_shift.v | CMP_NOTEQUAL / NO_DATABASE | THE REVERSE: elaborated param_assign 22:30: golden keeps the operation / ours a constant | 829 / 5 / 2 |
| Icarus/ivltests/function6.v | CMP_NOTEQUAL both | `wire w = f_0(1'b0)` (f_0 calls f_1): constant UINT:1 size 1 with a ref_typespec / func_call | 134 / 5 / 2 |
| Verilator/t_math_real.v | CMP_NOTEQUAL / NO_DATABASE | an elaborated port actual `cyc[4:0]` (24:31): BIN:00000 / part_select | 772 / 2 / 5 |
| Verilator/t_select_lhs_oob.v | CMP_NOTEQUAL / NO_DATABASE | an elaborated cont_assign Rhs reading `cyc` (an `integer` variable with an initializer, 11:17): golden the initializer's constant UINT:0 size 32 / ours a ref_obj | 492 / 7 / 1 |
| Verilator/t_struct_pat_width.v | CMP_NOTEQUAL / NO_DATABASE | THE REVERSE: an operation inside a pattern (19:13): golden keeps it / ours a constant | 213 / 8 / 0 |
| Verilator/t_clk_concat3.v | CMP_NOTEQUAL / NO_DATABASE | an elaborated port actual `i_clks[-12]`: the index is INT:-12 size 64 at the `-` token (42:17-42:18) / the unary minus operation | 427 / 6 / 7 |
| Verilator/t_math_pow4.v | CMP_NOTEQUAL / NO_DATABASE | THE REVERSE: elaborated param_assign 56:25: golden keeps the operation / ours a constant | 464 / 12 / 2 |
| Verilator/t_func_numones.v | CMP_NOTEQUAL / NO_DATABASE | `assign ... = NUMONES_8(r32[7:0])` folded by golden to `4'b1` (21:22, the function's literal) / the func_call | 273 / 16 / 0 |
| Verilator/t_func_return.v | CMP_NOTEQUAL / NO_DATABASE | a range bound 7:16: INT:6 / the operation | 320 / 7 / 11 |
| Icarus/ivltests/pr810.v | CMP_NOTEQUAL both | a real operation of parameters (12:32): REAL:1.176 / the operation | 199 / 3 / 18 |
| Zachjs/relong/gen_struct.sv | CMP_NOTEQUAL both | a genvar read inside a generate block (21:28): UINT:0 / ref_obj | 274 / 9 / 17 |
| Yosys/sat/sizebits.sv (and YosysTestSuite) | CMP_NOTEQUAL both | an operation `1+1` (16:28) inside an elaborated expression: UINT:2 / the operation | 219 / 13 / 15 |
| Verilator/t_tri_unconn.v | CMP_NOTEQUAL / NO_DATABASE | an elaborated port actual (30:37): UINT:1 size 1 / an operation | 1958 / 12 / 22 |
| Zachjs/basic/packed_array_shadow.sv, .v | CMP_NOTEQUAL both | `$bits(foolA)` of a task input that SHADOWS a module variable (63:59): golden UINT:2, the width of the MODULE's `logic [1:0] foolA`, where the task's `input [1:0][1:0] foolA` is 4 bits / sys_func_call | 1200 / 12 / 24 |
| Unisim RAMB18E2.v, RAMB36E2.v | CMP_NOTEQUAL both | an elaborated cont_assign (2534:21 / 3278:21): constant / operation | 16629 / 5 / 33 |
| Verilator/t_bitsel_struct2.v | CMP_NOTEQUAL / NO_DATABASE | (census) a `$bits` argument golden keeps, ours a constant | 379 / 20 / 16 |
| Unisim PLLE3_ADV.v, PLLE4_ADV.v | CMP_NOTEQUAL both | a parameter read `CLKFBOUT_PHASE` (126:40): constant / ref_obj | 9737 / 26 / 15 |
| Verilator/t_altera_lpm.v | CMP_NOTEQUAL / NO_DATABASE | THE REVERSE: a range bound 111:10 `128*8`-like: golden keeps the operation / ours UINT:1024 | 24924 / 25 / 8 |
| Sv2023SoftUnionTolerance | CMP_NOTEQUAL both | THE REVERSE: an operation 18:30 under an operation: golden keeps / ours the constant `8'd100` | 362 / 40 / 0 |
| Verilator/t_array_packed_sysfunct.v | CMP_NOTEQUAL / NO_DATABASE | (census) a system call folded by golden | 1807 / 5 / 41 |
| Verilator/t_math_signed3.v | CMP_NOTEQUAL / NO_DATABASE | (census) `$signed` of a constant folded by golden | 1002 / 30 / 20 |
| Unisim URAM288_BASE.v, URAM288.v | CMP_NOTEQUAL both | an operation 821:40 / 2027:40: constant / operation | 8915 / 50 / 5 |
| Unisim OSERDESE1.v | CMP_NOTEQUAL both | an elaborated cont_assign 1012:17: constant / operation | 10553 / 23 / 34 |
| Verilator/t_tri_pull01.v | CMP_NOTEQUAL / NO_DATABASE | an elaborated port actual 30:40: BIN:1 / an operation | 460 / 11 / 51 |
| Unisim DSP48E1.v | CMP_NOTEQUAL both | THE REVERSE: an operation 1635:36: golden keeps / ours a constant | 8210 / 86 / 36 |
| YosysTests/regression/issue_00940/TopEntity.v | CMP_NOTEQUAL both | an elaborated cont_assign with BIN:XXXXXXXX / ours the operation | 103621 / 780 / 782 |

### The regrouping, by mechanism (first reading; the grids below decide)

The first differences reduce to a few steps of Surelog (leads; golden is the
judge):

| mechanism (Surelog step, lead; our decider) | rows | nearest | after it |
|---|---|---|---|
| E1 the ELABORATED recompile of an expression with reduce on: a unary minus over a literal becomes a constant INT at the `-` token (a kept call's argument, a port actual's index) | constfunc_local_array_neg_range, t_clk_concat3 | constfunc (2/2, the field alone) | constfunc: the argument's ref_typespec to the formal's type |
| E2 `$bits(<type>)` folded by compileBits in the definition compile, at a bound our syntax emitter writes (a module_array range); ours keeps the call outside a typedef | issue_1883 | 2/4 | the module_typespec's place (not compared) |
| E3 writeCont_assign's reduceExpr of the whole Rhs (elaborated cont_assign): a select of an enum constant / of an untyped 1-bit parameter; `0/1`; a concat with z | t_bitsel_enum, t_param_bit_sel, undef_eqx_nex x2, t_tri_graph | t_bitsel_enum (3/0), undef_eqx_nex (4/0) | not read |
| E4 a user function's call: EvalFunc at an elaborated cont_assign / param_assign, and the reverse (a call of a call golden keeps) | function6, t_func_numones, t_func_real_param, issue_50_bram, issue_3618 (reverse), t_array_interface (reverse) | issue_3618 (1/8), function6 (5/2) | issue_3618: the inner call's ref_typespec to the outer formal's typespec |
| E5 a port actual / an operation reduced in elaboration | t_math_real, t_tri_unconn, t_tri_pull01, sizebits x2, t_func_return, pr810, RAMB x2, URAM x2, OSERDESE1, TopEntity | t_math_real (2/5) | |
| E6 the reverse: an operation golden keeps | mcl2, t_math_shift, t_math_pow4, t_struct_pat_width, t_altera_lpm, Sv2023SoftUnionTolerance, DSP48E1 | mcl2 (4/2) | |
| E7 a variable's initializer / a genvar / a real parameter read as a constant | t_select_lhs_oob, gen_struct, RIU_OR, PLLE3/4 | RIU_OR (2/1) | RIU_OR: a real parameter's value written UINT:2 (see IEEE notes) |
| IEEE: golden's value or structure contradicts IEEE 1800-2017 | packed_array_shadow x2 (`$bits` of a shadowed name reads the outer declaration: 6.21 / 13.3 scoping), issue_196 (a generate loop over a constant parameter written with no iteration: 27.4) | | not targets |

Ordered by rows that convert with the mechanism alone: E1 (constfunc first,
a nested test of the user's priority, the field alone), E2 (issue_1883),
E3, E4, then the rest.

## The table of what golden folds (expression kind x site x view)

Measured on golden grids in both views (default and `-elabuhdm`); the cells
are under `tests/probe/r11u868repro/cases/<grid>/` (equal) and
`cases/<grid>/` here (residues).

| expression | site | definition view | elaborated view | base | law |
|---|---|---|---|---|---|
| `$bits(<type>)` (package, local, imported, keyword, enum type) | module / interface array bound, range or size form, top, child or generate | UINT:<width> size 64 (keyword type: span the `$bits` token) | same | keeps the sys_func_call | modArrBoundBitsTypeFolds868 |
| `$bits(T)`, T a type parameter | module array bound | keeps the call | keeps | keeps (residue: golden's implicit nets) | none |
| `$clog2(4)` | module array bound | folds (base equal) | folds | equal | none |
| enum member bit / part / indexed part select | elaborated cont_assign, module body | the shared cell | fresh cell, unlocated BIN constant (bit: `1'bD`, end column 1; part: bare digits) | the shared select | enumMemberSelFold868 |
| enum member select under an operation | cont_assign | keeps | keeps | equal | none |
| `p::E[0]`, enum select in a generate block, net declaration, interface | | | golden folds | not equal | abstains (residues) |
| `-2`, `1+1`, `-32'sd2` as a kept call's actual | elaborated param_assign | the operation | constant at the first token, typed by the formal | the operation | keptCallOpArgReduces868 |
| `f(2)` literal actual | | | constant | equal | none |
| an operation of literals or of literal-valued parameters | elaborated cont_assign with a select Lhs | the shared cell | fresh cell, the reducer's encoding (`/ % * - **` and negation INT size 64; `+ << >> & \| ^` UINT size 64; `!` UINT size 1) | the shared cell | selLhsLitOpReducerEnc868 |
| `0/0`, a case equality with x | select Lhs | shared | shared | equal | none |

## The laws

1. **§ modArrBoundBitsTypeFolds868** (src/ModuleEmit.cpp: emitModuleArray's
   mkBound and its size form, emitDefGenStmts' module_array listing; switch
   `R11U868_MODARRBITS_OFF`). A module or interface array's dimension bound
   is compiled by compileInstantiation through compileRanges, whose
   `$bits(<data type>)` is compileBits with the type resolved: golden folds
   it in both views. The decider is the existing arm of emitSyntaxExpr under
   the context flag of § defGenHdrBitsTypeFolds742 (its type-parameter and
   module-parameter clauses kept). Abstains in an interface body.
2. **§ enumMemberSelFold868** (src/ModuleEmit.cpp: emitContAssigns; switch
   `R11U868_ENUMSEL_OFF`). writeCont_assign reduces the whole Rhs of an
   elaborated cont_assign: a constant select of an enum member (not
   package-qualified) becomes an unlocated BIN constant in a fresh cell.
3. **§ keptCallOpArgReduces868** (src/ExprEmit.cpp: a call's argument
   emission, beside the parameter-actual fold; switch
   `R11U868_KEPTOPARG_OFF`). A call golden keeps in an elaborated
   parameter's value has its actuals compiled with Reduce::Yes: a unary or
   binary operation over literals becomes a constant at its first token,
   typed by caFoldEnc27's encoding, with the formal's typespec stamped as on
   any folded actual.
4. **§ selLhsLitOpReducerEnc868** (src/ModuleEmit.cpp: emitContAssigns, after
   § selLhsOpFoldFresh269; switch `R11U868_SELOPENC_OFF`). The reduce of
   writeCont_assign for an operation of literals (and of parameters with a
   literal value) at a select Lhs, where 269 leaves the shared cell: the
   constant is the reducer's own encoding (caFoldEnc27), no adjustment to
   the Lhs width; it also converts three cells of v11u269repro (VO o09,
   o32, o41: `^` and a replication inside an operation). It abstains where
   § sizedFoldOverflowKeeps807 keeps the operation (an overflowing `+ - *`
   of two sized unsigned constants).

The clauses and their cases are in `CLAUSES`.

## Rows (after the four laws, both modes, verify_golden --filter)

Converted (CMP_EQUAL, strict equal): uhdm2rtlil issue_1883 (d,t),
constfunc_local_array_neg_range (d,t); Surelog Verilator/t_bitsel_enum.v
(d), Yosys/simple/undef_eqx_nex.v (d,t), YosysTestSuite/simple/undef_eqx_nex.v
(d,t).

Not converted: issue_196 (IEEE note: golden cannot evaluate `$ln`),
issue_3618 (the reverse: golden keeps `to_int(narrow(X))`), issue_50_bram,
issue_1782 (macro locations), t_clk_concat3 (a port actual's index `v[-1]`
in the default view: golden INT at the `-` token, ours the operation; its
site is not one of the four laws; cases/U/u05_port_idx), t_param_bit_sel
(an untyped 1-bit parameter select at a net declaration), t_tri_graph (a
concatenation with z), and the E4 to E7 rows.

## Stages and the prediction of the gate (written before the gate ran)

On the final binary: the uhdm2rtlil stage read regressions=0 conversions=4
(constfunc_local_array_neg_range d,t; issue_1883 d,t); the surelog stage
regressions=0 conversions=21, of which 16 are pass 865's (its gate reads
them CMP_EQUAL: defparam3.5, escape1, param_vec2, select3, t_gen_cond_bitrange_bad,
t_gen_cond_const, the three issue_00810 sources) and 5 are this pass's
(t_bitsel_enum d; Yosys and YosysTestSuite simple/undef_eqx_nex d,t).

Predicted for the gate: the same 25 suite conversions and 4 uhdm2rtlil
ones, regressions=0; in the probe stage this pass's cases (new rows, all
equal) and v11u269repro VO o09_xor, o32_p_xor, o41_repl_op converting
(both views); pass 865's probe movers as in its gate; the sv-tests stage
unmoved or only rows of a select-Lhs literal operation or an enum select
moving toward equal.

### The first gate and the change it asked for

The first gate (on the binary before the change below) read the probe stage
regressions=2: r11u807repro O/o30_sel_lhs and v11u807repro Z/z08_concat_lhs
(`8'b11111111 + 8'b00000001` at a select and a concatenation Lhs), which
selLhsLitOpReducerEnc868 folded where Surelog's reducer refuses an
overflowing sum of two sized unsigned constants
(§ sizedFoldOverflowKeeps807). The law now abstains on that ground (a `+ -
*` of two BIN / OCT / UINT operands narrower than 64 bits whose exact result
is negative or wider than the wider operand; a parameter operand there
abstains). Its other stages read: surelog regressions=0 conversions=21,
uhdm2rtlil regressions=0 conversions=4, sv-tests regressions=0
conversions=0. The rows above were run again on the final binary (the same
statuses), o30 and z08 read EQUAL again with the base's bytes, and the
cells of the neighbouring passes (807 included) were compared byte for
byte with the base. The second gate is the gate of this pass.

### The gate (second run, final binary) and the content scan

Exit 0. probe: regressions=0 conversions=3 (v11u269repro VO o09_xor,
o32_p_xor, o41_repl_op) only-fresh=81 (this pass's 50 cases, all EQUAL, and
pass 865's 31); evidence cells: deaths=4, all four listed as known; surelog:
regressions=0 conversions=21 (16 of pass 865, 5 of this pass); uhdm2rtlil:
regressions=0 conversions=4 (this pass); sv-tests: regressions=0
conversions=0. As predicted.

Content scan against the control of the base (head 092da8b50b, without pass
865): every moved database outside this pass's rows and cases was compared
with pass 865's gate. Byte-identical to pass 865's (its movers): the 16 rows
above and t_gen_cond_bitrange, issue_00935/top.v, picorv32.v,
YosysOpenSparc. Moved by this pass and not converted, each closer to golden
by object keys, with no object neither golden nor the base has:
issue_00810 Master_AXI_Read_Data_Channel.v (d,t; 91 keys from golden on the
base, 3 now: a param_assign the base lacks too), synth_xilinx_dsp/ug901b.v
(d,t; 34 to 32), Earlgrey_f49474bc (d,t; 843276 to 843272). Two databases
differ from both the control and pass 865's gate in bytes only (the strict
comparator cannot walk them, and the three runs give three different md5s):
svtests tnoc and probe r11u123canon t07_nested_struct_dag16, the noise of
those two.

## Findings

- A fresh elaborated cont_assign whose Lhs is a part select leaves the
  select's bound constants without a parent where golden parents them to
  the part_select; the strict comparator reads the cell equal. It is the
  base's shape (tests/probe/r11u269repro/cases/S/s06_unary has it on the
  base) and is not changed here.
- No independent verifier has run on this pass yet (implementer's record).
