# r11u574repro — census heads 9, 11, 12, 13: strict `line` / `depth` / `col` / `endcol`

Implementer pass 574. Base 458690bb9 (the pushed head dc820146c plus the verified patch of
pass 572; slang v12.2, Surelog and UHDM v1.92, uhdm2rtlil v0.71).
Verified by v11u574repro (tools/probe/v11u574repro/README.md): four laws narrowed there
(§ psConstBoundBitSelWhole574 not in the then-arm of a `?:`, § ifaceFirstOrderedPathSel574 only
for a udp_instantiation-shaped instance, § elseArmPromotedKeepsSpan574 only for an unnamed else
arm holding if-generates alone, § ifacePortViewSuKeyword574 not for a generic port connected
without a modport); the two "no source" laws have their Surelog source named there.
Direction in every note: LHS / golden = Surelog v1.92, RHS = ours.

## The head is fourteen tests and eleven rules

27 target rows of 14 tests, all STRICT_NOTEQUAL on the base (uhdm-cmp equal; the strict
comparator reads a span or a depth). Read one by one (`uhdm-strictcmp`, `uhdm-dump` diffs):

| cluster | tests | first differing object (golden / ours) | rule | Surelog source | this pass |
|---|---|---|---|---|---|
| A | GenerateElseBlockNestedIf | def-view generate cont_assign, `fghr[pt.BTB_BTAG_SIZE-1:0]`: base `pt` 7:30-7:43 / 7:27-7:29, leaf with no full name / named through the scope | a path in a constant part-select bound is a constant_primary: SEL writer | CompileExpression.cpp compileSelectExpression (the § defGenPathSel161 decode) | § defGenPsBoundSel574, EQUAL both modes |
| B | IfGen3 | `all_true` gen_scope_array / gen_scope 14:12-18:8 / 15:7-15:40 | a named then-block promoted out of an unnamed else arm keeps begin..end on the pinned Surelog | DesignElaboration.cpp:1572-1594 (the unnamed else block takes the generic path) | § elseArmPromotedKeepsSpan574, EQUAL both modes |
| C | LetFormalSubst (default) | elab `twice(a)`: two `ref_obj a` parented at the operation / one shared object parented at the cont_assign | writeCont_assign clone_tree's a bound-target operation cont_assign | UhdmWriter.cpp:2124-2135 | § letElabCloneActualParent574, EQUAL |
| D | MacroNoArgsParenText | every span after the `module \`ICG (...)` line | a formal-less macro followed by `(...)` reproduces every comma-separated piece | PreprocessFile.cpp:988-997 | § ppNoFormalAllActuals574, EQUAL both modes |
| E | iface_inst_port_from_iface_port_member | `B port(lsu.clk, lsu.rst, ...)`: base `lsu` 21:14-21:17 / 21:10-21:13, leaf `clk` its own name / `work@...port.clk.clk` | first ordered actual of two or more is a Net_lvalue (Udp_instantiation parse): SEL | `surelog -d ast`; the § firstOrderedPathSel161 decode | § ifaceFirstOrderedPathSel574, EQUAL both modes |
| F | iface_member_named_pattern_width | port-view modport io_decl struct_net typespec 25:3-25:9 / 25:3-25:16 | the io_decl's net is the interface instance's own net, typed at the keyword | NetlistElaboration.cpp:1983-1998; § ifaceElabInlineSuKeyword130 | § ifacePortViewSuKeyword574, EQUAL both modes |
| G | lrm_tristate_gates | (1) gate terminal constant `1'b1`: parented at the gate / unparented; (2) see residues | writePrimTerms parents every terminal expression | UhdmWriter.cpp:4486-4487 | § gateTermConstParentGate574 (1); (2) residue |
| H | packed_struct_array_row_select_single_outer | ANSI port `s_t [0:0][2:1]` packed_array_typespec 15:32-15:46 / 15:32-15:41 | a port's packed array of a named type spans every dimension; a body declaration keeps the first | CompileType.cpp:2189-2199 (`last_Packed_dimension`) | § ansiPortPackedArrFullSpan574, EQUAL both modes |
| I | param_unpacked_array_elem_bound | `Widths[k]` in `bus[k][Widths[k]-1:0]` 20:27-20:36 / 20:34-20:35 | a bit_select in a constant part-select bound spans the whole select | CompileExpression.cpp:1613-1620 (Constant_primary / Constant_bit_select) | § psConstBoundBitSelWhole574, EQUAL both modes |
| J | typaram_sig_header_localparam | enum `fmt_pkg::fp_format_e` copies under module parameters 18:44-18:55 / 9:3-9:61 | the package function formal moves the shared enum before any module compiles; the module parameter's clone copies the moved span | CompileStmt.cpp:2130; CompileDesign.cpp:1724-1740 | § pkgEnumTfArgParamCloneFollows574, EQUAL both modes |
| K | unpacked_3d_subarray_actual | folded `[(i*2+w)*4 +: 4]` conn base constant 22:54-22:61 / 22:54-22:55 | the folded base spans the first operand of the outermost operation | golden grid (the pass-64 token rule is its identifier case) | § connIpsBaseFoldFirstOperand574, EQUAL both modes |
| L | ArrayExprFuncArg | elab `MAX_VADDR` folded constant's typespec: the function's return `int_typespec` 25:17 / the parameter's 34:12 | evalFunc's return typespec on a TYPED parameter | UHDM templates/ExprEval.cpp:8547-8564 | residue |
| M | ClogParam, ClogOfParamOfInstanceInitializedByStructMember | `$clog2(Depth)` argument: the override's own `hier_path Info.x` 16:15-30, parented at the top's param_assign / a separate copy | not decoded | | residue |

## Nearest existing laws

- § defGenPsBoundSel574 EXTENDS § defGenPathSel161's route (`defGenRoute161`, src/TypeEmit.cpp):
  the walk now passes a part_select (and the width of an indexed part select) and answers SEL at
  the generate cont_assign; § structParamPathBaseAtMember137 is the module-level twin, already equal.
- § elseArmPromotedKeepsSpan574 REVERSES § elseArmFirstItemReplaces48's span half (measured on the
  Surelog before the DesignElaboration change); the member list half stays.
- § letElabCloneActualParent574 EXTENDS § letCallClonesBody514 (its shared actual is the input).
- § ppNoFormalAllActuals574 UPDATES the pp166 model (§ objMacroParenArgsTrimmed160 is the trimming).
- § ifaceFirstOrderedPathSel574 is the interface twin of § firstOrderedPathSel161 (module ports);
  it runs after § ifaceHcSelNamedByInst313, whose instance naming the SEL leaf does not take.
- § ifacePortViewSuKeyword574 is the port-view twin of § ifaceElabInlineSuKeyword130.
- § gateTermConstParentGate574 is NEW; § gateInBitSelIndexSpan402 is the nearest gate-terminal law.
- § ansiPortPackedArrFullSpan574 is the port exception to the first-dimension truncation at the
  packed-array-of-named-type site (src/TypeEmit.cpp, no law name on the base).
- § psConstBoundBitSelWhole574 joins the bit_select anchor rules (§ lvIdxBitSelAtIndex147,
  § bitSelParenIdxSpan181, § paramInitSysArgBitSelAtIndex421) as one more whole-select context.
- § pkgEnumTfArgParamCloneFollows574 is the package twin of § modEnumTfArgCloneFollows299 (same
  drain, the definition-name test dropped for a package move); the move itself is
  § tfArgTypedefLastWriter146's.
- § connIpsBaseFoldFirstOperand574 GENERALIZES the first-token rule of § connIpsBareBaseUint64's
  conn fold (src/ExprEmit.cpp, `genvarConnFold`).

## The laws

Every law reads `lawOn(574, "R11U574_<X>_OFF")`; `R11U574_OFF=1` drops them all.

| law | switch | site | grid (tests/probe/r11u574repro/cases) |
|---|---|---|---|
| § defGenPsBoundSel574 | R11U574_DEFGENPSBOUND_OFF | src/TypeEmit.cpp `defGenRoute161` | hb |
| § elseArmPromotedKeepsSpan574 | R11U574_ELSEARMSPAN_OFF | src/ModuleEmit.cpp gen-scope location | gs |
| § letElabCloneActualParent574 | R11U574_LETELABCLONE_OFF | src/ModuleEmit.cpp emitContAssigns (elab Rhs), src/ExprEmit.cpp emitLetInlined (record) | lt |
| § ppNoFormalAllActuals574 | R11U574_PPALLACTUALS_OFF | src/UhdmExporter.cpp pp166::expand | pp |
| § ifaceFirstOrderedPathSel574 | R11U574_IFACEFIRSTSEL_OFF | src/ModuleEmit.cpp interface port HighConn | ic |
| § ifacePortViewSuKeyword574 | R11U574_PORTSUKW_OFF | src/ModuleEmit.cpp modport io_decl struct_net | ik |
| § gateTermConstParentGate574 | R11U574_GATETERMPARENT_OFF | src/ModuleEmit.cpp gate prim_terms | gt |
| § ansiPortPackedArrFullSpan574 | R11U574_ANSIPORTFULL_OFF | src/TypeEmit.cpp packed array of a named type | pk |
| § psConstBoundBitSelWhole574 | R11U574_PSBOUNDBS_OFF | src/ExprEmit.cpp bit_select location; src/TypeEmit.cpp def-gen bit_select | bs |
| § pkgEnumTfArgParamCloneFollows574 | R11U574_PKGENUMCLONE_OFF | src/UhdmExporter.cpp § modEnumTfArgCloneFollows299's drain | ta |
| § connIpsBaseFoldFirstOperand574 | R11U574_IPSFIRSTOPND_OFF | src/ExprEmit.cpp genvar conn indexed part-select fold | cf |

State: `letActuals574()` at the end of src/law/LawState.h.

### Grid notes (golden on the pinned Surelog; each case one shape, controls named)

- hb (struct-parameter member path `P.W` in a bound): moved hb02, hb03, hb08, hb10, hb12, hb14,
  hb16 (generate if / for / nested, either bound, the indexed width); controls equal on the base:
  hb01, hb04 (module level), hb05/hb15 (module indexed), hb09/hb17 (always), hb18 (an operand).
  hb11 (indexed base in a generate) and hb19 (nested generate) keep a full-name residue, below.
- gs (promoted then-block): gs01, 03-06, 08, 10, 11, 13, 14, 17 move to EQUAL; gs02, gs07 (empty),
  gs09, gs15 (the else-of-inner block), gs16 (unnamed child) controls stay equal.
- lt: lt01 (`twice(a)`), lt07 (an operation actual), lt08 (the test) move; lt02-lt06 (single use,
  procedural, a select target) controls stay equal.
- pp: pp01 (multi-line), pp02, pp04 (spaces) move; pp03 (one piece) control.
- ic: ic01, ic05, ic07 (interface instance, ordered, two or more) move; ic02/ic04 (module), ic03
  (named) controls.
- ik: ik01 (struct), ik04 (signed struct) move; ik03 (named typedef) control.
- gt: gt11-gt13 (a constant terminal after an operation terminal: the emitter's const-parent
  state left it unparented) move in the dump; every gt case stays strict-equal or keeps the
  residue below; gt01-gt10 controls.
- pk: pk01-03, 07, 08, 10 (ANSI ports: input, output, 3 dims, $unit typedef, instance, enum) move
  to EQUAL; pk04 (non-ANSI) moves its typespec and keeps a variable-location residue; pk05 (body),
  pk06 (one dimension) controls.
- bs: bs01-05, 07-09, 11-14 move to EQUAL (module, generate for / if, always, function, both
  target kinds, parenthesized bound, indexed width); bs06 (a bit-select index), bs10 and bs15
  (indexed bases) controls.
- ta: ta01, ta05 (import), ta07 (localparam), ta09 (two writers) move to EQUAL; ta04 (no module
  parameter), ta08 (no writer) controls; ta06 keeps a residue (below).
- cf: cf01-cf05 move to EQUAL (parenthesized lead, single, nested, unparenthesized composite first
  operand, two parenthesized operands).

## Residues (first differing object after this pass)

- ArrayExprFuncArg (both modes): the elaborated `MAX_VADDR = MAX_VADDR_CNT(VADDR, CNT)` folded
  constant's ref_typespec reads the function's return int_typespec (25:17-25:29) in golden, the
  typed parameter's (34:12-34:24) in ours. ExprEval::evalFunc binds the return typespec
  (third_party/Surelog/third_party/UHDM/templates/ExprEval.cpp:8547-8564), but
  § constFuncFoldReturnTs514 abstains on a typed parameter after its grid f03; the difference to
  f03 is not decoded (an unpacked-array argument, a `static` function).
- ClogParam, ClogOfParamOfInstanceInitializedByStructMember (both modes): the elaborated child's
  `$clog2(Depth)` argument is, in golden, the very `hier_path Info.x` object the override carries
  (16:15-16:30, parented at the top's param_assign); ours writes a separate copy (3:31-3:36) under
  the sys_func_call. Not decoded (the substitution of an overridden parameter in the child's
  localparam initializer).
- lrm_tristate_gates (both modes) and grid gt11-gt13: a reference inside an operation terminal
  of a gate (`bufif1 g2(bus, b, en_b & ~en_a)`, the `en_a` under `~`) holds, in golden's walk, a
  logic_net `en_a` (4:30-4:34) parented at the reference; ours binds the module net. The dumps
  are now identical. Not decoded (a clone of the bound net under the reference).
- grid ta06: a second module whose parameter is overridden by the enum parameter shares one
  clone parented at the package in ours; golden has one clone per parameter.
- grid hb11, hb19: a full name on a ref_obj / ref_typespec (pre-existing, the strict `fullname`
  head).
- grid pk04: a non-ANSI port's packed_array_var at the port list position (4:12) in golden, at
  the declaration (6:24) in ours.

## Scan, gate, files

Switch-off identity: with `R11U574_OFF=1`, every grid case (112, both binaries built from this
tree) and every row of the scan below writes the base binary's bytes.

On/off byte scan (`onoff.py`, the probe set and the surelog and uhdm2rtlil corpora in both
modes, fence-filtered): `rows=42892 same=42749 DIFF=143 OFFDIFF=0 TIMEOUT=0`. The 143 rows:

- the 102 cases of this pass's grid (tests/probe/r11u574repro: every moved case named above);
- 18 surelog / uhdm2rtlil rows: the 10 target tests (GenerateElseBlockNestedIf, IfGen3,
  LetFormalSubst default, MacroNoArgsParenText, iface_inst_port_from_iface_port_member,
  iface_member_named_pattern_width, packed_struct_array_row_select_single_outer,
  param_unpacked_array_elem_bound, typaram_sig_header_localparam, unpacked_3d_subarray_actual,
  each mode except LetFormalSubst testflags), lrm_tristate_gates (law gt, residue stays), and
  Earlgrey_0_1, Tnoc, genvar_param_slice_by_struct_array_member, ibex_pmp,
  iface_member_packed_elem_select, packed_2d_row_single_index,
  packed_struct_array_inner_range_slice (both modes; verdict unchanged, sampled below);
- 36 earlier probe cases: 19 convert to EQUAL (listed with the gate), g_expr_cond loses two of
  its four strict differences, e15_ips_width moves its col/endcol to golden's and keeps the
  full name, l05_two_in_one moves 8 dump lines toward golden (28 to 20 differing) and stays
  STRICT_NOTEQUAL, a1_earl48 / a3_earl48 / g5_hop95 (CMP_FAIL by their names) move a
  gen_scope_array span to golden's 61:12-63:8 / 51:12-53:8 / 26:12-29:8, and lt05, ug10, t04_cont,
  t07_two_dims, p18_local_and_pkg, l09, l11-l14, tp07_multidim, a04_local_shadows read
  STRICT_EQUAL before and after (serialization order or a parent the comparators read equal; the
  dumps of l09 and lt05 move to golden's).

Sample of the corpus rows that move without a verdict change (uhdm-dump lines differing from
golden's dump, laws off / laws on, default and testflags):
genvar_param_slice_by_struct_array_member 6295/6285, 6245/6235;
iface_member_packed_elem_select 5671/5606, 5573/5508; lrm_tristate_gates 130/126, 80/76;
packed_struct_array_inner_range_slice 280/200, 230/150; ibex_pmp 43264/43264 both modes
(the span of gen_scope_array g_region_addr_mask_zero_granularity moves, a scope golden does
not hold); packed_2d_row_single_index 682/682 (serialization order only, the dumps are
identical). No row moves away from golden. Earlgrey_0_1 and Tnoc were not sampled: a text dump
of their goldens is over a gigabyte and was abandoned.

Gate (`tests/sweep.sh`, the frozen binary, exit 0): `regressions=0` in all five stages.
Probe: 19 CONVERSIONs (r11u233verify N/n03, r11u242repro R/r05, r11u425repro OB/ob02 [pass 572],
r11u530repro GI/gi01, gi10, gi11, r11v140repro sca/a25, r11v154repro pp/n5, v11u144repro brk/el/x1,
v11u246repro PE/e16, v11u248repro R/r15, R/r24, v11u424repro VF/vf01, vf06, v11u476repro VI/vi27,
v11u514repro VL/l06, v11u530repro GI/g_localparam_struct, g_region, g_select_cond), 2 CHANGEs
(v11u160repro CP/y06 [pass 572], v11u530repro GI/g_expr_cond fullname 4 to 2), only-fresh 246
(this pass's 102 and pass 572's 144). Surelog: 11 CONVERSIONs (ComplexExprSize and
ParamUnsignedLiteralSignext both modes [pass 572]; GenerateElseBlockNestedIf, IfGen3,
MacroNoArgsParenText both modes, LetFormalSubst default). uhdm2rtlil: 12 CONVERSIONs (the six
target tests, both modes). Downstream and sv-tests: no change.

Drivers: `grid.sh <work dir> <case>...` (judge cases, SLANG_UHDM the binary),
`onoff.py --workdir <dir>` (SLANG_UHDM the binary, PRISTINE the base binary: rows whose bytes
move with R11U574_OFF, and rows whose switched-off bytes differ from the base).
Residue cases (CMP_FAIL on every binary): cases/gs/gs12, gt/gt04, gt/gt07, hb/hb13, ik/ik02,
pk/pk09, pk/pk11, ta/ta02, ta/ta03, ta/ta10.
