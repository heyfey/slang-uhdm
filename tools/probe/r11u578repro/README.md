# r11u578repro — census heads 14, 18, 36, 37, 39: an object under a different parent

Implementer pass 578. Base 7a69116e1 (the pushed head d681f6e1c plus the verified patches of
passes 569, 575 and 574; slang v12.2, Surelog and UHDM v1.92, uhdm2rtlil v0.71).
No independent verifier has run yet (the verify pass follows).
Direction in every note: LHS / golden = Surelog v1.92, RHS = ours.

## The heads are twelve tests and eight rules

24 target rows of 12 tests, all CMP_NOTEQUAL on the base; the census reduced each to a parent
(`vpiParent`) that golden writes and ours does not. Read one by one (`uhdm-cmp`, `uhdm-strictcmp`,
`uhdm-dump` diffs), the parent is in every case the visible end of a different OBJECT:

| cluster | tests (rank) | first differing object (golden / ours) | shared in golden? | rule | Surelog source | this pass |
|---|---|---|---|---|---|---|
| A | genloop_share_array_word_slice_writes, genloop_two_ff_halves_unpacked_elem, genscope_select_write_scoped_base (18) | the typespec of a parameter folded as an operand of an indexed part select's base inside a generate-scope process (`rnd_i[i*W+:W]`'s `W`): the declared `int_typespec` (`int`, signed) parented at the constant's ref_typespec / an unsigned int_typespec spanning the whole parameter declaration, unparented | no: one clone per ref_typespec | the elaborator deep-clones the process with uniquifyTypespec() on; ref_typespec::DeepCopy clones its actual under the clone | UHDM scripts/classes.py:186 (generated ref_typespec::DeepCopy) | § genProcIpsOperandDeclTsClone578 |
| B | indexed_partsel_declared_range_dyn, indexed_partsel_param_unsized_init (36) | the elaborated param_assign Rhs constant's typespec of `localparam [5:15] p` read as `p[11 + x -: 5]`: a fresh loc-less logic_typespec [5:15] with bare UINT bounds (no parent) / the parameter's located int_typespec (parented at the parameter) | no | the indexed_part_select arm of reduceExpr calls getObject on the NAME before it reduces the base, so CompileHelper::setRange rewrites the parameter's value typespec | UHDM templates/ExprEval.cpp:6964-6976; CompileExpression.cpp:331-338; CompileHelper.cpp:6382-6404 | § caIpsBaseNameRead578 (extends § selectReadNeedsReduce50 / § caOperandScanRead49) |
| B' | indexed_partsel_param_unsized_init (36, after B) | the CHILD instance's elaborated cont_assign `assign yp = p[11 + x -: 5]`: the definition's cell shared (names `work@sel.p`) / a fresh cell (names `work@dut.u_sel.p`) | yes: the definition's cont_assign | the base does not fold, so reduceExpr leaves invalidValue set and writeCont_assign never clones the cell | UHDM templates/ExprEval.cpp:6979-6984; UhdmWriter.cpp:2269-2283 | § childParamIpsDynShares578 |
| C | TimeLiteralScaling (14) | `assign t = 1ns;`: the definition's Rhs constant parented at the cont_assign / unparented; the elaborated cont_assign a fresh one whose constant carries decompile `10` and the Lhs size / the definition's cont_assign shared | no | a time literal Rhs is a literal of the cont_assign: writeCont_assign's constant arm clones the assign and adjustSize clones and sizes the constant | UhdmWriter.cpp:2269-2283; CompileHelper.cpp:4529-4543 | § caTimeLitRhsLiteral578 |
| D | unsized_literal_concat_width (39) | elaborated `assign c = {1, 2};`: the concatenation operation (operands UINT size 64) / a folded 64-bit BIN constant | no | reduceExpr's vpiConcatOp arm aborts the fold on a 64-bit vpiIntConst / vpiUIntConst operand of a multi-operand concatenation without a typespec | UHDM templates/ExprEval.cpp:5439-5486 | § caConcatUnsizedOperandNoFold578 |
| E | PkgTypedefMemberPackedDim, pkg_typedef_member_packed_dim (37) | struct member `ext_pkg::role_t [1:0] c_pkg`: a loc-less logic_typespec whose element is the PACKAGE's own `ext_pkg::role_t` (shared, parented at the package) / a wrapper located 19:5-19:26 whose element is a copy `role_t` (alias, unreduced range) | yes: the package typedef | the package-scope arm of compileTypespec wraps a logic / bit typedef with outer packed ranges without populateCoreMembers and with the typedef's own typespec as element | CompileType.cpp:1721-1747 | residue (below) |
| F | StructPatternParamBitSelect (39), reordered_pattern_param_override (14) | a struct-pattern parameter handed to a child's `bit [31:0]` parameter: golden keeps the reordered pattern operation (vpiReordered) as the override's elaborated Rhs; StructPatternParamBitSelect: ours folds to a constant `32'd6144`; reordered_pattern_param_override: ours keeps the pattern, but its `cause: DBG_CAUSE_NONE` element is golden's copy of the package param_assign Rhs (HEX `3'h0`, the parameter's int_typespec, parented at that param_assign) / a BIN:000 constant, unparented | yes (the package param_assign's Rhs parent) | not decoded | | residue |
| G | FuncStructVal (14) | the elaborated struct typespec member `VLEN`'s vpiExpr: the very constant `32` of `cfg.VLEN = (CVA6Cfg.XLEN == 32) ? 32 : 64` inside the constant function body (UINT, parented at the ternary 499:16-46) / a fresh loc-less INT:32 | yes (shared with the function body) | not decoded (ExprEval::evalFunc's struct-member store writes the taken arm's object into the member) | | residue |

## Nearest existing laws

- § genProcIpsOperandDeclTsClone578 is NEW at the generate-process fold of src/ExprEmit.cpp
  (§ genProcParamFold's arm); it takes the branch that § genProcParamFold's paSrc9 copy never
  takes (`prefix == selectBasePrefix`, an operand under the base operation) and leaves the
  decl-span int_typespec, golden's for an UNTYPED parameter, to that parameter (IT it05).
- § caIpsBaseNameRead578 EXTENDS § selectReadNeedsReduce50 / § caOperandScanRead49
  (src/ParamEmit.cpp paramCaFoldRead): one more right-side shape the reducer reaches.
- § caTimeLitRhsLiteral578 EXTENDS the literal handling of emitContAssigns (`literalRhs`, whose
  isLiteralExpr has no time literal) for the def parent, the elaborated fresh cell and its size.
- § childParamIpsDynShares578 NARROWS the unnamed child-instance rule `paramPartSelRhs` (a part
  select of a parameter folds fresh in a child's elaborated view) to the selects that fold.
- § caConcatUnsizedOperandNoFold578 is NEW beside the parameter-concat abstention of the
  general fold in emitContAssigns (src/ModuleEmit.cpp).
- Cluster E is the package twin of § modTdMemberCloneUnreduced569 (pass 569, module typedefs);
  left for a pass of its own (several unrelated divergences on the grid, below).

## The laws

Every law reads `lawOn(578, "R11U578_<X>_OFF")`; `R11U578_OFF=1` drops them all. No state.

| law | switch | site | grid (tests/probe/r11u578repro/cases) |
|---|---|---|---|
| § genProcIpsOperandDeclTsClone578 | R11U578_IPSOPNDTS_OFF | src/ExprEmit.cpp generate-process parameter fold | IT |
| § caIpsBaseNameRead578 | R11U578_IPSREAD_OFF | src/ParamEmit.cpp paramCaFoldRead | IR |
| § caTimeLitRhsLiteral578 | R11U578_CATIMELIT_OFF | src/ModuleEmit.cpp emitContAssigns | TL |
| § caConcatUnsizedOperandNoFold578 | R11U578_CATUNSIZED_OFF | src/ModuleEmit.cpp emitContAssigns general fold | CC |
| § childParamIpsDynShares578 | R11U578_IPSDYNSHARE_OFF | src/ModuleEmit.cpp emitContAssigns (`paramPartSelRhs`) | IR ir09, ir12-ir14 |

### Grid (golden on the pinned Surelog; base binary / this pass; one shape per case)

Driver: `grid.sh <work dir> <case dir>...` (SLANG_UHDM the binary).  Cases that judge EQUAL or
STRICT_NOTEQUAL on this pass are under tests/probe/r11u578repro/cases, the residue cases under
tools/probe/r11u578repro/cases.

- IT (§ genProcIpsOperandDeclTsClone578): it01 (`a[i*W+:W]`, a port, always_comb in a
  for-generate), it02 (a module variable), it03 (`parameter logic [7:0] W`, the clone is a
  logic_typespec), it09 (`integer`), it10 (`s*W*N`, nested operations, if-generate), it11
  (always_ff, both sides), it12 (`int unsigned`), it13 (`W*i`) NOT_EQUAL (it12
  STRICT_NOTEQUAL col) -> STRICT_EQUAL; controls STRICT_EQUAL on both: it05 (UNTYPED `parameter
  W`: golden keeps the decl-span int_typespec), it06 (module-level always), it07 (a generate
  cont_assign), it08 (`a[W+:W]`, the whole base).  Residue it04 (tools/probe): the law's object
  moves to golden's; `vd = '0` before the select binds golden's ref to the indexed_part_select
  (`vpiActual` an indexed_part_select, ours the logic_var), not decoded.
- IR (§ caIpsBaseNameRead578): ir01 (`localparam [5:15] p`, `p[11 + x -: 5]`), ir02 (`[7:0]`,
  `p[x +: 2]`), ir03 (`localparam logic [7:0]`), ir04 (`p[1 + x -: 2]`) NOT_EQUAL ->
  STRICT_EQUAL; controls STRICT_EQUAL on both: ir05 (`p[x]`, a bit select: index first, stops),
  ir07 (always_comb, not reduced), ir08 (`p[x +: 2] | 2'b0`, the pre-scan stops at a part
  select), ir10 (`p[3:2]`, folds whole).  Residues: ir06 (a generate-scope cont_assign: the
  law's typespec moves to golden's; the base ref `x` carries no vpiActual in golden),
  ir11 (`wire [1:0] t = p[x +: 2]`, a net declaration assignment: golden bare, ours located; the
  net-declaration arm of the read model is not extended here).
- IR (§ childParamIpsDynShares578): ir09 (child `P[x +: 2]`, STRICT_NOTEQUAL fullname), ir13
  (two instances, ascending range, `-:`) -> STRICT_EQUAL; controls ir12 (`P[1 +: 2]`, folds:
  fresh cell), ir14 (`P[3:2]`) STRICT_EQUAL on both.
- CC (§ caConcatUnsizedOperandNoFold578): cc01 (`{1, 2}`), cc02 (`{1'b1, 2}`), cc08 (`{-1, 2}`),
  cc09 (`{1, 'h2, 1'b0}`) NOT_EQUAL -> STRICT_EQUAL; controls STRICT_EQUAL on both: cc03
  (`{1'b1, 2'b10}`), cc04 (`{32'd1, 32'd2}`), cc07 (generate scope), cc10 (always_comb).
  Residues (unchanged): cc05 (`{7}`, one operand: folds, golden's decompile is the 32-bit
  binary string), cc06 (`localparam logic [63:0] P = {1, 2}`: the typed concatenation folds at
  its element width; the param_assign Rhs differs, not decoded).
- TL (§ caTimeLitRhsLiteral578): tl01 (`100ps/10ps`, `1ns`), tl02 (no timescale), tl03 (32-bit
  Lhs: size 32), tl04 (real `2.1ms`, `1_0ns`, a `timeunit` module), tl11 (two instances)
  NOT_EQUAL -> STRICT_EQUAL; tl05 (select Lhs `t[0] = 3ns`) STRICT_NOTEQUAL on both, its
  definition constant now parented as golden's (22 -> 18 differing dump lines; golden's
  elaborated cell shares that constant, ours writes a fresh one); controls STRICT_EQUAL on both:
  tl06 (`assign t = 10`), tl07 (a real literal).  Residues (unchanged): tl08 (`logic [63:0] u =
  2ns`: golden's elaborated variable carries the initializer as vpiExpr, ours none), tl09 (a
  generate-scope cont_assign, emitted by emitGenScopes), tl10 (`wire [63:0] w = 5ns`: golden's
  elaborated constant carries decompile `5`).
- PE (cluster E, residue cases only): pe01 (package `ep::two_t [1:0]` member, logic), pe02
  (bit), pe03 (two dimensions).

## Residues (first differing object after this pass)

- genloop_two_ff_halves_unpacked_elem (both modes, now STRICT_NOTEQUAL fullname(8)): the
  ref_typespec of the folded `W` in the WIDTH `W/2` of `rf[i][0+:W/2]` (an indexed part select
  inside a var_select, generate-scope always_ff) is named `...g_rf[0].rf.rf` in golden (the
  indexed part select's own full name), `...g_rf[0].rf` in ours.  A full-name rule of names under
  a nested select in a generate-process clone: the strict `fullname` head of pass 577; left there.
- PkgTypedefMemberPackedDim, pkg_typedef_member_packed_dim (both modes, cluster E): struct member
  `ext_pkg::role_t [1:0] c_pkg` in a package struct: golden's member typespec is a loc-less
  logic_typespec (packed_array_typespec for a `bit` typedef) whose element ref reads the
  PACKAGE's own `ext_pkg::role_t` (the shared object, parented at the package, its range
  reduced); ours a wrapper located at the type through the last dimension, its element a copy
  `role_t` with an alias and the unreduced range.  Source: CompileType.cpp:1721-1747 (the
  package-scope arm: no populateCoreMembers on the wrapper, `resultRef->Actual_typespec(result)`
  with result the typedef's `SimpleType::getTypespec()`).  The grid pe01-pe03 shows further
  divergences on the same shape (the package typespec itself, the module-level twin), so the
  cluster was left for a pass of its own; § modTdMemberCloneUnreduced569 is the module twin.
- StructPatternParamBitSelect (both modes, cluster F): `csr #(.RESETVALUE(p::RV)) u`: golden's
  elaborated param_assign Rhs of `u.RESETVALUE` is the package's REORDERED pattern operation
  (13:23-13:50, vpiReordered, its struct ref_typespec named `work@dut.u`, parented at the
  child's param_assign); ours a folded constant `32'd6144` (31:21-31:26).  Not decoded: which
  read of the child parameter (a bit select in a for-generate cont_assign) keeps the pattern.
- reordered_pattern_param_override (both modes, cluster F): we keep the reordered pattern, but
  its `cause: DBG_CAUSE_NONE` operand is, in golden, a constant at the reference's span
  (18:17-18:31) carrying the package parameter's own encoding (HEX `3'h0`, size 3, its
  int_typespec 9:3-9:34) and parented at the PACKAGE's param_assign (9:13-9:34): the package
  parameter's Rhs substituted with the parent it already had; ours a BIN `000` constant,
  unparented.  Not decoded (the substitution site in Surelog's pattern reorder).
- FuncStructVal (both modes, cluster G): the elaborated `config_pkg::cva6_cfg_t` member `VLEN`
  carries as vpiExpr the very constant `32` of `cfg.VLEN = (CVA6Cfg.XLEN == 32) ? 32 : 64` in the
  constant function body (UINT, 499:39-41, parented at the ternary 499:16-46: shared with the
  function body); ours a fresh loc-less INT:32.  Not decoded (ExprEval::evalFunc's struct
  member store keeping the taken arm's object).

## Target rows (verify_golden.py, both modes, this pass)

EQUAL (CMP_EQUAL, strict equal) in both modes: genloop_share_array_word_slice_writes,
genscope_select_write_scoped_base, indexed_partsel_declared_range_dyn,
indexed_partsel_param_unsized_init, unsized_literal_concat_width, TimeLiteralScaling (12 rows).
genloop_two_ff_halves_unpacked_elem moves CMP_NOTEQUAL -> STRICT_NOTEQUAL fullname(8) (residue
above).  Unchanged CMP_NOTEQUAL: FuncStructVal, PkgTypedefMemberPackedDim,
StructPatternParamBitSelect, pkg_typedef_member_packed_dim, reordered_pattern_param_override.

## On/off scan (onoff.py)

Every row of the surelog and uhdm2rtlil corpora in both modes and every probe case (fence
filtered), this pass's binary as is, with `R11U578_OFF=1`, and the base binary:
`rows=43313 same=43275 DIFF=38 OFFDIFF=0 TIMEOUT=0`.  The 38 rows that move are exactly the
predicted ones: the 26 cases of this pass (IT it01-03, 09-13; IR ir01-04, ir09, ir13; CC cc01,
02, 08, 09; TL tl01-05, tl11) and the 12 suite rows of the seven tests of clusters A-D (each
moved only by its own law's switch; indexed_partsel_param_unsized_init and ir13 by both
§ caIpsBaseNameRead578 and § childParamIpsDynShares578).  With every law off the databases are
the base binary's bytes on every row (OFFDIFF=0); on the 48 grid cases as well.

## Residue cases (tools/probe/r11u578repro/cases, one line each)

- it04: § genProcIpsOperandDeclTsClone578 (its typespec right; the ref's vpiActual differs)
- ir06: § caIpsBaseNameRead578 (generate scope; the base ref's vpiActual differs)
- ir11: § caIpsBaseNameRead578 (a net declaration assignment, not covered)
- cc05: § caConcatUnsizedOperandNoFold578 (one operand, folds; the decompile differs)
- cc06: § caConcatUnsizedOperandNoFold578 (a parameter's typed concatenation, not covered)
- tl08: § caTimeLitRhsLiteral578 (a variable initializer, not covered)
- tl09: § caTimeLitRhsLiteral578 (a generate-scope cont_assign, not covered)
- tl10: § caTimeLitRhsLiteral578 (a net declaration assignment, not covered)
- pe01, pe02, pe03: cluster E, the package twin of § modTdMemberCloneUnreduced569 (not changed here)

## Gate (tests/sweep.sh, full, on this pass's frozen binary; base 7a69116e1)

Exit 0.  `regressions=0` in all five stages.  Probe: conversions=46 changes=2 only-fresh=481;
surelog: conversions=11; uhdm2rtlil: conversions=24 changes=2; downstream: not identical and
not excused=0; sv-tests: conversions=0 changes=0.  This pass's rows (the on/off scan moves no
other row): surelog TimeLiteralScaling (both modes) CMP_NOTEQUAL -> CMP_EQUAL; uhdm2rtlil
genloop_share_array_word_slice_writes, genscope_select_write_scoped_base,
indexed_partsel_declared_range_dyn, indexed_partsel_param_unsized_init,
unsized_literal_concat_width (both modes) CMP_NOTEQUAL -> CMP_EQUAL; CHANGE
genloop_two_ff_halves_unpacked_elem (both modes) CMP_NOTEQUAL -> STRICT_NOTEQUAL fullname(8).
Its 40 gate cases are only-fresh: 39 EQUAL, tl05 STRICT_NOTEQUAL file(2).  Every other
conversion and change of the gate belongs to passes 569, 575 and 574 (on the base, not yet
promoted).  The surelog testflags TIMEOUT (Google) is held by the baseline.
