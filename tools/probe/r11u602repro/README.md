# r11u602repro — golden keeps an `operation` where ours wrote a folded `constant`

Pass 602, implementer. Head of the v1.94 census: `operation` (golden) against
`constant` (ours), `|vpiOpType`, golden-only, 24 suite rows of 12 tests.
Direction everywhere: LHS / `-` / G = golden (Surelog v1.94), RHS / `+` / S = ours.
No independent verifier had run when this README was written (the campaign's
verifier follows).

## 1. The twelve tests, tabled (first difference on the base binary)

| test | object golden keeps | place (strictcmp parent chain) | listing | group |
|---|---|---|---|---|
| ConstFuncNegRangeArray | `-1` (vpiMinusOp over constant 1) | array_typespec > range of a constant function's LOCAL `reg [31:0] local_array[1:-1]` | function in the module | **A** proc-local unpacked bound |
| packed_param_ascending_inner_select | `-1` (vpiMinusOp) | module_inst > parameter(P) > bit_typespec > range, `localparam bit signed [1:-1][0:3] P` | def and elab parameter | **B** module parameter's packed bound |
| foreach_comb | `N-1` (vpiSubOp over ref_obj N) | logic_typespec > range bound by the foreach `ref_var set_i` / loop var `i` | the definition's always_ff | C foreach binding (residue) |
| bits_pkg_typedef_alias | `$bits(..)-1` | module_inst > logic_net(d_i) > logic_typespec > range | elab | D typedef-alias / $bits range (residue) |
| packed_array_enum_alias_elem_read | `NumAgentsIdx + ..` (vpiAddOp) | packed_array_typespec > range | elab | D enum-alias packed range (residue) |
| packed_array_enum_alias_width | same as above | packed_array_typespec > range | elab | D (residue) |
| struct_member_elem_writes_update_range | `N-1` | package > struct_typespec > typespec_member(racl_vec) > logic_typespec > range | package | D struct member range (residue) |
| struct_member_typeparam_array | `N-1` | module_inst > type_parameter(bundle_t) > struct_typespec > typespec_member(arr) > packed_array_typespec > range | elab | D type-parameter struct member (residue) |
| int_param_logical_imply | `->` (vpiImplyOp) over reduced operands | module_inst > param_assign (ours: the folded constant shared with cont_assign) | elab | E implication not folded (residue) |
| OverriddenTableSelect | concatenation (vpiConcatOp, vpiReordered) | module_inst(m_default) > param_assign | elab, overridden param | F overridden multi-dim param value (residue) |
| genvar_param_slice_by_struct_array_member | concatenation (vpiConcatOp) | package > param_assign | package | F (residue) |
| param_genscope_localparam_elem_override | operation | gen_scope ... > param_assign | elab gen scope | F (residue) |

Groups A and B are one Surelog behaviour seen at two sites: a declaration
compiled without reduction keeps every non-literal bound as written, a
literal is a constant, a bare package parameter name is substituted.

## 2. Laws

### § procLocalUnpackedBoundKept602 — `R11U602_PROCDIMBOUND_OFF`

The RANGED unpacked dimension (`[l:r]`) of a fixed-size array declared in a
subroutine (function, task, class method) or a statement block (initial,
always, a named begin inside a function) keeps every non-literal bound as the
written expression: `[1:-1]` -> operation vpiMinusOp over constant 1,
`[1:0-1]` -> vpiSubOp, `[N:0]` -> ref_obj N, `[N-1:0]`, `[2*1:0]`, `[1:(-1)]`.
The same array at module scope folds (pd13, pd28). Surelog compiles a
procedural declaration's unpacked dimension with Reduce::No
(CompileStmt.cpp:1855-1857 tf item, :1298-1300 block item). Sites:
TaskFuncEmit.cpp (tf-item local array), StmtEmit.cpp (block-item local
array), TypeEmit.cpp `buildUnpackedRanges` mkBound (reads the flag like
`tfContext`); state `procLocalUnpackedDim602()` in LawState.h.
Abstains: a bound reading a package parameter (golden folds the bare name,
pd23/pd27, and keeps an operation over the folded constant, pd25 — residue),
a bound holding a call (`$bits(k)`, pd24 — golden binds `k` to a net ours does
not mint), a declaration inside a package (pd16: golden's two package
listings differ, one folds), and formals (io_decl ranges, not measured).

### § paramTsBoundKeptWritten602 — `R11U602_PARAMTSBOUND_OFF`

The packed range of a parameter declared directly in a module or interface
body keeps every non-literal bound as written, in the definition and in the
elaborated instance: beyond the binary operation and the parameter name the
older arm (`bareParamInParamTs`) already kept, a prefix unary operation
(`-1`, `~0`, `+0`, `!1`, `-K`), a parenthesized operation (`(1+1)` -> the
inner op) and a system call (`$clog2(4)`). A literal (also parenthesized)
stays a constant. Site TypeEmit.cpp, after the `bareParamInParamTs` arm.
Abstains: a NAME keeps the older arm's answer (golden folds a bare imported
package parameter, p26, and keeps an enum constant as ref_obj with its
actual, p30 — residues); a generate scope (golden folds, p19 / p29), a
package (q01-q05, p15: golden one listing folded, one kept) and $unit (p21).
No older law is overridden: the older arm's cells are untouched.

## 3. Grids (cases/PD, cases/PT; driver `grid.sh <work> <cases...>`)

PD (proc-local unpacked): 28 cells (strict-equal ones under
tests/probe/r11u602repro/cases/PD, the rest here). Golden keeps the bound
written in 20 (pd01, 03-12, 16-20, 22, 24-26; in pd16 one of the two package
listings); the law reproduces it in 17 (pd01, 03-12, 17-20, 22, 26). Golden
folds in pd02 (literal), pd13/14/15/28 (module scope), pd23/pd27 (package
name) and in one listing of pd21 (generate block, the other listing keeps
it: not touched by the law); the law leaves every one as it was. Not reproduced (abstentions): pd16
(package), pd24 (call), pd25 (package name inside an op).

PT (parameter packed range): 34 cells. Golden keeps the bound written in 26
cells (module/interface, non-literal); the law reproduces it in 15 new cells
(p01, 04, 05, 07, 08, 09, 10, 12, 13, 14, 16, 18, 20, 22, 27) plus the
older arm's 4 (p03, 06, 11, 28). Golden folds in p02, p17 (literals), p25,
p26 (package names), p19/p29 (generate), p21 ($unit): the law leaves them.
Not reproduced: p30 (enum ref_obj), p23 (an unpacked dimension of a
parameter, another site), the package cells q01-q05/p15.

Verdicts, pristine -> patched: every cell that moved moved toward golden;
none left PASS_CMP. Cells that moved and still differ do so at a later object
(p10 a ref_typespec, p20 the interface's bit_select fold, pd12 the constant
function's value encoding, pd26 the call's return). Switch-off identity:
`R11U602_OFF=1` writes the pristine bytes on all 62 grid cells.

Strict residues among the PASS_CMP cells (kept under tools/probe): the PT
unary cells (p01, 04-08, 12-14) differ only in the value of the UNLOCATED
typespec of the parameter's value (golden `UINT:65535` for `-1`, a 16-bit
wrap; ours `UINT:-1`), p09 a bit_typespec vs logic_typespec there, p17 a
column, p27 two ref_typespec full names; pd19/pd20/pd22 the call `f(0)`
golden leaves unfolded.

## 4. Predicted movers (written before the stages ran)

- probe: the new cases of tests/probe/r11u602repro only. No earlier case
  predicted (grep of the shapes finds none).
- surelog: ConstFuncNegRangeArray bytes move (both modes), verdict stays
  CMP_NOTEQUAL (next layer: the constant function's value `INT:-7` ct 7
  against ours `UINT:0` ct 9).
- uhdm2rtlil: packed_param_ascending_inner_select bytes move (both modes),
  verdict stays (next layer: the parameter value constant's typespec).
  constfunc_local_array_neg_range is SLANG_REJECT (no move).
- svtests: none predicted (a source scan finds no proc-local ranged
  non-literal unpacked bound and no module parameter with a unary bound).

## 5. Residues (targets not closed and what each stops at)

- C foreach_comb: golden binds the foreach `ref_var` and loop var to an
  extra, UNFOLDED copy of the port's typespec (`N-1` operation), minted at
  the end of the tail; ours (§ foreachElabDeclTs587) binds the first
  elaborated instance's folded typespec. Two instances (cell
  scratch fe2: `N=5`, `N=7`) show golden's copy is unfolded, not either
  instance's. Next: decode the copy in UhdmWriter lateTypedefBinding.
- D (bits_pkg_typedef_alias, packed_array_enum_alias_*, struct_member_*):
  a range bound in an elaborated / package typespec reached through a typedef
  alias, an enum-alias element, a struct member of a package or a type
  parameter, golden keeps the op; each test has 20-30 further hunks.
- E int_param_logical_imply: golden does not fold `->` / `<->` (vpiImplyOp
  50 over the reduced operands) in the elaborated param_assign, and the
  elaborated cont_assign reading P is the definition's (P not substituted);
  ours folds to 1 and substitutes.
- F OverriddenTableSelect, genvar_param_slice_by_struct_array_member,
  param_genscope_localparam_elem_override: a multi-dimensional / struct
  parameter value kept as the written concatenation (vpiReordered) where an
  override or a package param feeds it; thousands of further dump lines.
- ConstFuncNegRangeArray after this pass: the constant function's result
  encoding (golden `INT:7` ct 7 for an `integer` function reading a local
  array, ours `UINT` ct 9 — also for a positive-bound array, scratch cells).
- packed_param_ascending_inner_select after this pass: the parameter value
  constant's ref_typespec / width (golden `1'b1` with a logic_typespec ref).

## 6. Stages on the final binary

`tests/sweep.sh --corpus "probe surelog uhdm2rtlil svtests"`, exit 0:

    probe       regressions=0 conversions=0 changes=0 only-fresh=21 only-committed=0
    surelog     regressions=0 conversions=0 changes=0
    uhdm2rtlil  regressions=0 conversions=0 changes=0
    svtests     regressions=0 conversions=0 changes=0

The 21 fresh probe rows are this pass's cases, all EQUAL / strict equal.
Downstream stage not run (the master's landing gate).

Byte movers (every surelog and uhdm2rtlil row rerun with the base binary,
databases compared byte for byte): exactly the predicted four,
ConstFuncNegRangeArray and packed_param_ascending_inner_select in both
modes, verdict unchanged (CMP_NOTEQUAL; first difference moved to the next
layer of section 5). Prediction = observation. sv-tests: no verdict moved
(its databases hold their work directory and were not byte-compared).
