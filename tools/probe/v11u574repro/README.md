# v11u574repro — adversarial verification of pass 574 (eleven span / parent laws)

Verifier of r11u574repro. Base d681f6e1c (passes 572 and 573 landed; slang v12.2, Surelog and
UHDM v1.92, uhdm2rtlil v0.71). Direction everywhere: LHS / golden = Surelog v1.92, RHS = ours.

## Verdict: ACCEPT-WITH-FIX

Nine laws hold as written; four were narrowed (two of them twice-bounded) to what Surelog's
source and the golden grid show, each narrowing under its own `R11V574_<X>_OFF` (a `fixOn(574,
...)` guard: `R11V574_OFF=1` gives the implementer's bytes back, `R11U574_OFF=1` the base's).
The two laws the implementer could not source now have a Surelog source.

| law | switch | verdict | what the verifier found |
|---|---|---|---|
| § ppNoFormalAllActuals574 | PPALLACTUALS | ACCEPT | 8 new cells wrong→EQUAL (two/three pieces, nested parens, string piece, concat piece, `ifdef`, line continuation, module-name macro); 1-piece and formal macro controls unchanged; residue pp/p04 (a formal-less call inside another macro's body: golden collapses every later line onto line 3, P and N the same first difference) |
| § pkgEnumTfArgParamCloneFollows574 | PKGENUMCLONE | ACCEPT | task formal, two packages, override + default instance move to EQUAL; struct typedef and port-only controls unchanged; residues: interface parameter (ta t02, law abstains), generate-scope localparam (ta t08, moves toward golden, line residue). Tnoc: the law moves the enum clone under every `PORT_TYPE` parameter from the declaration 373:3-376:20 to the formal's token 388:5-388:19 |
| § gateTermConstParentGate574 | GATETERMPARENT | ACCEPT | every gate kind (n-input, buf/not, bufif/notif, nmos/pmos/cmos, tran/rtranif, UDP), arrays, gen-for, two instances: STRICT_EQUAL before and after, uhdm-dump moves to golden's (24/8/8/4/8/4/4/6/4 lines → 0) — the comparators do not read this parent, the dump does, and golden's vpiParent is the gate; strengths/delays, parameter, constant expression, op-first cases are pre-existing NOT_EQUAL and move toward golden |
| § ifacePortViewSuKeyword574 | PORTSUKW | ACCEPT-WITH-FIX | generic port connected WITHOUT a modport (`ser (interface p)`, `.p(i)`, ik k04): golden's io_decl names the instance's own net and has no fresh struct_net, so the law re-spanned a typespec with no golden twin (sorted dump +3/−3). Narrowed: `R11V574_PORTSUKWGEN_OFF`, state `genericPortNoMp574()` set around the port-view emission. k09 (`.p(i.user)`), k10 (`pi p`), k11, two decls, nested struct, two instances keep the law and read EQUAL |
| § ifaceFirstOrderedPathSel574 | IFACEFIRSTSEL | ACCEPT-WITH-FIX | BREAK: `B #(.W(2)) port(lsu.clk, lsu.rst)` and `B #(2, 3, 4) port(...)` were STRICT_EQUAL on the base and STRICT_NOTEQUAL patched (ic i03, i10, i13). Source: Surelog parses an ordered list as `udp_instantiation` (grammar/SV3_1aParser.g4: `identifier drive_strength? delay2? name_of_instance? ( output_terminal ...`) only when the parameter assignment fits `delay2` (none, or one or two ordered values); then NetlistElaboration::high_conn_ (NetlistElaboration.cpp:818, 1077-1084, the same path for paInterface_instantiation as for modules) compiles the first terminal as a Net_lvalue — the § firstOrderedPathSel161 decode. Narrowed: `R11V574_IFACEUDP_OFF` (`udpShapedInst574`). `#(2)`, `#(2, 3)`, `#(1+1)`, arrays, generate, two instances keep the law |
| § elseArmPromotedKeepsSpan574 | ELSEARMSPAN | ACCEPT-WITH-FIX | the law fired on blocks golden does not hold: § 48 promotes out of a NAMED else arm (gs s01, s10; uhdm2rtlil ibex_pmp `g_others`; probes a3_earl48, g5_hop95) and out of an unnamed arm holding any other member (s08 a net, s13 a localparam) — on v1.92 golden keeps those levels (`outer.b`, `genblk1.b`). The DesignElaboration.cpp:1572-1594 decode is the unnamed else block whose members are all if-generates (s02, s15 golden hoists them). Narrowed to that shape: `R11V574_ELSEARMSHAPE_OFF`. ibex_pmp, a3_earl48, g5_hop95 and both Earlgrey_0_1 rows are now byte-identical to the base |
| § letElabCloneActualParent574 | LETELABCLONE | ACCEPT | ternary, two formals, concat right side, unrelated op assign convert; nested let, default actual, select actual, call/sysfunc argument, two calls, two instances move toward golden. Not location-only by design: it re-parents and clones (one copy per use), as golden. Residues: net declaration assignment (l07) and a package let (l04) keep the actual at the cont_assign; a select target (l06) is a pre-existing part_select parent |
| § psConstBoundBitSelWhole574 | PSBOUNDBS | ACCEPT-WITH-FIX | BREAK at object level: a select in the THEN arm of a `?:` inside a bound (`v[(C ? W[1] : W[0])-1:0]`) keeps its index in golden — Surelog's grammar reads `constant_expression conditional_operator attribute_instance* expression COLON constant_expression` (grammar/SV3_1aParser.g4, constant_expression), so the then arm is an Expression primary — and the patched binary spanned it whole (b10, b16-b18, b20-b23 moved one object away). Narrowed: `R11V574_PSTERNTHEN_OFF`; all eight cases now EQUAL. Parameter vector bit, localparam array, two selects, uninstantiated module, case item, port connection move; residues b03 (struct member select), b05 (fullname), b15 (unary) |
| § connIpsBaseFoldFirstOperand574 | IPSFIRSTOPND | ACCEPT | Source found: CompileHelper::compileExpression reduces the operation (CompileExpression.cpp:4643-4651), ExprEval leaves the folded constant without a line, and the fallback `fC->populateCoreMembers(child, child, result)` (CompileExpression.cpp:4653-4658, `child = fC->Child(parent)` at :1928) locates it at the Expression's FIRST CHILD — the left operand of the outermost binary operation, parentheses included. Grid: shift, function-call, cast, unary, literal, localparam, conditional, multi-line, `-:`, if-scope leads all EQUAL; c04 (`O[i]*4`) moves its constant to golden and keeps a bit_select residue |
| § defGenPsBoundSel574 | DEFGENPSBOUND | ACCEPT | operand, target, bit-select index, function argument, uninstantiated module, ternary arm convert; concat (abstains), gen-if condition (abstains), `-:` in a gen-for (fullname residue) unchanged. Not location-only by design: SEL names the leaf by its own name (the § defGenPathSel161 decode) |
| § ansiPortPackedArrFullSpan574 | ANSIPORTFULL | ACCEPT-WITH-FIX | on a TYPE-PARAMETER element (`input T [1:0][1:0] d`) the law re-spanned a packed_array_typespec unreachable from the tree with no golden twin (golden holds none): three EQUAL rows changed bytes with identical dumps (uhdm2rtlil packed_2d_row_single_index both modes, probes r11u541repro TP/t07_two_dims, v11u541repro TP/tp07_multidim). Narrowed: `R11V574_ANSITYPEPARAM_OFF` (element written as a type parameter's TypeAlias); case pk k11. inout and shared-type ports move; residues: a function formal (k08, the law is header-port only), wire/var keywords, interface ports (pre-existing NOT_EQUAL, moved toward) |

## Reproduction

- Implementer's grid (112 cases, the verified binary): 56 STRICT_NOTEQUAL→EQUAL, 39 controls
  EQUAL→EQUAL, 7 STRICT_NOTEQUAL residues (gt11-13, hb11, hb19, pk04, ta06), 10 NOT_EQUAL residue
  cases under tools/probe; no pristine-right cell lost. Matches its README.
- Attack grid (147 cases, `judge.sh`; 114 under tests/probe/v11u574repro, 33 NOT_EQUAL or §161
  module twins under tools/probe/v11u574repro): per law, pristine→verified

      pp  2 EQ→EQ  8 SNE→EQ  1 SNE→SNE           ta  2 EQ→EQ 2 NE→NE 3 SNE→EQ 1 SNE→SNE
      gt  9 EQ→EQ (dump → golden)  4 NE→NE        ik  3 EQ→EQ 1 NE→NE 6 SNE→EQ 1 SNE→SNE
      ic  4 EQ→EQ 3 NE→NE 5 SNE→EQ 1 SNE→SNE      gs  2 EQ→EQ 5 NE→NE 6 SNE→EQ 1 SNE→SNE
      lt  2 EQ→EQ 4 NE→NE 4 SNE→EQ 7 SNE→SNE      bs  3 EQ→EQ 2 NE→NE 14 SNE→EQ 4 SNE→SNE
      cf  1 NE→NE 9 SNE→EQ 1 SNE→SNE              hb  1 EQ→EQ 2 NE→NE 6 SNE→EQ 2 SNE→SNE
      pk  4 EQ→EQ 5 NE→NE 1 SNE→EQ 1 SNE→SNE      icx (module § 161 twins) 2 EQ→EQ 2 SNE→SNE

  Zero pristine-right, verified-wrong cells. Every byte-moving non-converting case moves its dump
  toward golden's (dd.sh), sorted and unsorted, except none.
- On the implementer's binary the attack grid had 4 breaks (ic i03, i10, i13; bs b10 and the
  six `?:` variants one object each) — fixed above.

## Per-law on/off scan (perlaw.py, the verified tree before the ANSITYPEPARAM fix; that law's 22
rows rescanned after it)

43047 rows (probe set incl. both passes' cases, surelog and uhdm2rtlil corpora, both modes,
fence-filtered): DIFF 227 (on ≠ base, or the implementer's binary ≠ base), OFFDIFF 0
(`R11U574_OFF=1` = base everywhere), SWDIFF 0 (the eleven `R11U574_<X>_OFF` set = base
everywhere). Rows each law reaches outside this pass's own cases:

- DEFGENPSBOUND: GenerateElseBlockNestedIf ×2, genvar_param_slice_by_struct_array_member ×2,
  iface_member_packed_elem_select ×2, r11v154 pp/n5
- ELSEARMSPAN: IfGen3 ×2, a1_earl48, r11u530 GI gi01/gi10/gi11, v11u530 GI g_expr_cond,
  g_localparam_struct, g_region, g_select_cond
- LETELABCLONE: LetFormalSubst default, lt05, t04_cont, p18_local_and_pkg, v11u514 VL l05, l06,
  l09, l11-l14, a04_local_shadows
- PPALLACTUALS: MacroNoArgsParenText ×2
- PKGENUMCLONE: Tnoc ×2, typaram_sig_header_localparam ×2
- IPSFIRSTOPND: genvar_param_slice_by_struct_array_member ×2, unpacked_3d_subarray_actual ×2,
  v11u144 brk/el/x1, v11u424 VF vf01, vf06
- IFACEFIRSTSEL: iface_inst_port_from_iface_port_member ×2, v11u476 VI vi27
- PORTSUKW: iface_member_named_pattern_width ×2
- GATETERMPARENT: lrm_tristate_gates ×2, r11u418 UG ug10
- PSBOUNDBS: param_unpacked_array_elem_bound ×2, n03, r05, a25, e15, e16, r15, r24
- ANSIPORTFULL (after its fix): packed_struct_array_inner_range_slice ×2,
  packed_struct_array_row_select_single_outer ×2
- reached by the implementer's binary only (now base bytes): Earlgrey_0_1 ×2, ibex_pmp ×2,
  a3_earl48, g5_hop95 (ELSEARMSPAN), packed_2d_row_single_index ×2, t07_two_dims, tp07_multidim
  (ANSIPORTFULL).

Earlgrey_0_1 needs no sample: with the verified binary both modes are byte-identical to the base.

## EQUAL rows whose bytes change (verified binary)

- lt05, t04_cont, l09, l11, l12, l13, l14, a04_local_shadows (LETELABCLONE), ug10 (GATETERMPARENT):
  uhdm-dump lines differing from golden's go 2-8 → 0, sorted and unsorted — the vpiParent of the
  let actual (the operation) and of the gate's constant terminal (the gate) now read golden's,
  which uhdm-cmp and the strict comparator do not read. p18_local_and_pkg: 8 → 4.
- No other EQUAL row changes bytes (packed_2d_row_single_index, t07, tp07 were the
  ANSIPORTFULL orphan above, fixed).

## Location-only check (loc.sh, each law's own cases, switch on against off)

PPALLACTUALS, PKGENUMCLONE, PORTSUKW, ELSEARMSPAN, PSBOUNDBS, IPSFIRSTOPND, ANSIPORTFULL: spans
only. GATETERMPARENT: spans + parent only. LETELABCLONE: parent plus one cloned actual per extra
use (its rule). DEFGENPSBOUND and IFACEFIRSTSEL: spans plus the leaf's vpiFullName (the SEL
writer stores the bare name — their rule, golden-matched on every converting case).

## Residues (first differing object, not this pass's to close)

1. § elseArmFirstItemReplaces48 on v1.92: a NAMED else arm and an unnamed one with any non-if
   member are NOT collapsed by golden (`outer.b`, `genblk1.b`; gs s01, s08, s10, s13; ibex_pmp
   `g_others.g_region_addr_mask_zero_granularity`). Pre-existing CMP_FAIL; the next pass should
   restrict § 48's promotion to the shape § elseArmPromotedKeepsSpan574 now has.
2. § firstOrderedPathSel161 (modules) has the same udp_instantiation boundary: `S #(.W(2))
   port(lsu.clk, lsu.rst)` and `#(2, 3, 4)` are STRICT_NOTEQUAL on the base (icx m01, m03).
3. Let: net declaration assignment (l07) and package let (l04) keep the shared actual.
4. ANSI full span: a function formal (k08) still truncates; pk04 non-ANSI variable location.
5. bs b03 (`S.f[0]` member select bound), b05 (port-connection fullname), b15 (unary minus).
6. ik k01 (packed union member: pre-existing NOT_EQUAL, law does not reach), k04 (generic port:
   golden shares the instance net).
7. The implementer's residues stand (ArrayExprFuncArg, ClogParam, Clog...StructMember,
   lrm_tristate_gates, ta06, hb11, hb19, pk04).

## Gate

Full gate (`tests/sweep.sh`) on the verified binary, rc 0:

    probe       regressions=0 conversions=18 changes=1 only-fresh=216 only-committed=0
    surelog     regressions=0 conversions=7  changes=0
    uhdm2rtlil  regressions=0 conversions=12 changes=0
    downstream  regressions=0 (not identical and not excused=0)
    svtests     regressions=0 conversions=0 changes=0

Only-fresh: r11u574repro 95 EQUAL + 7 STRICT_NOTEQUAL, v11u574repro 94 EQUAL + 20 STRICT_NOTEQUAL.
Probe change: v11u530repro GI/g_expr_cond fullname(4) → fullname(2). Surelog conversions:
GenerateElseBlockNestedIf ×2, IfGen3 ×2, LetFormalSubst default, MacroNoArgsParenText ×2.
uhdm2rtlil conversions: iface_inst_port_from_iface_port_member, iface_member_named_pattern_width,
packed_struct_array_row_select_single_outer, param_unpacked_array_elem_bound,
typaram_sig_header_localparam, unpacked_3d_subarray_actual (both modes each). Earlgrey_0_1 did not
time out.

## Drivers

`judge.sh <work> <case dir>...` (PRIS, PAT binaries), `dd.sh <case work>` (dump lines from golden),
`loc.sh <work> <SWITCH> <dut.sv>...` (switch on/off dump classes), `perlaw.py` (per-law scan:
SLANG_UHDM, PRISTINE, optional V0, `--root <checkout>`).
