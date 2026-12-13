# Verifier pass 709 (v11u709repro): six laws accepted, five fixes

Adversarial verification of r11u709repro on the base 9645176e3 (Surelog and
UHDM v1.96, uhdm2rtlil v0.71.4). Direction everywhere: golden = Surelog,
ours = slang-uhdm. Equality is judged with collection on.

**relayed_typeparam_dependent_default (uhdm2rtlil) still converts on the
verified binary:** STRICT_EQUAL 594 objects (default, `--single-unit`) and
504 objects (testflags, `--single-unit --nobuiltin`), uhdm-cmp EQUAL in both,
bytes identical to the implementer's binary with the fixes on.

## Verdicts

| law | verdict | fix |
|---|---|---|
| § callRetDecLitInt709 | ACCEPT WITH FIX | § callRetDecLitShareTs709v, § callRetDecLitScalarBit709v |
| § tpCaUnparentNeedsDefaultUse709 | ACCEPT | none |
| § tpOvrAnonDfltMemberRefName709 | ACCEPT WITH FIX | § tpOvrAnonDfltBareDecl709v, § tpOvrAnonDfltOuterOnly709v |
| § tpOvrDfltStructMemberParent709 | ACCEPT WITH FIX | § tpOvrAnonDfltBareDecl709v (shared predicate) |
| § tpRelayDfltReparents709 | ACCEPT WITH FIX | § tpRelayDfltReparentsUnion709v |
| § tpRelayAnonDfltStructParent709 | ACCEPT | none |

## Fixes (switch, pair)

- **§ callRetDecLitShareTs709v** (`R11V709_SHARECATS_OFF`; ParamEmit.cpp
  records the INT constants law 1 wrote in `retDecLitConst709v()`,
  TaskFuncEmit.cpp's pass-519 typespec loop no longer abstains on them).
  With `assign s = P;` the INT constant is one shared object (golden too);
  golden binds its typespec ref to the function's return typespec (2:22),
  ours bound it to the parameter's (6:22). Every T cell (t01-t09, t11, t13,
  v1-v5) STRICT_EQUAL after the fix. Pair t02_ca8 against r11u515 p05.
- **§ callRetDecLitScalarBit709v** (`R11V709_SCALARBIT_OFF`): the law's
  exclusion of a scalar return had no pair; golden folds a scalar `bit`
  return INT:1 and a scalar `logic` return UINT:1. The exclusion is now
  kept for 4-state scalars only. Pair F/f23_bit_ret_scalar against
  F/f27_logic_scalar (one keyword).
- **§ tpOvrAnonDfltBareDecl709v** (`R11V709_BAREDECL_OFF`; TypeEmit.cpp
  `tpOvrAnonDflt709`, helper `tpInstBodies709v`): the shared predicate of
  laws 3 and 4 abstains when a port, net or variable is declared with the
  bare parameter type AND some instance overrides it with a type that is not
  a package typedef. There golden hangs the default struct under the net
  (`work@dut.u.map_i.idx`), a name and a parent no law writes; the laws
  wrote `work@gc.rule_t.idx`, a name golden never writes there (master
  cells m11, m14, s01, s02, s06, n02, a15). With a package typedef override
  golden keeps the laws' names (O o1 against o5: `pk::ov_t` against `ut_t`,
  the same struct; o4 against o6 for vector typedefs); a packed array of the
  type keeps them whatever the override (o8 against o3, one `[1:0]`).
  A first version abstained on every bare declaration; the O grid showed
  b02, b04, b09, b11 (package override) lose golden's names, so the
  boundary was narrowed: they are STRICT_EQUAL now and placed as cases.
- **§ tpOvrAnonDfltOuterOnly709v** (`R11V709_NESTED_OFF`; helper
  `tpNestedAnonDflt709v`): a struct nested in the anonymous default kept
  the law's prefix twice (`work@gc.rule_t.in.work@gc.rule_t.a`); golden
  writes `work@gc.rule_t.in.a`. The law now names the outer struct's
  members only. B/b03_nested STRICT_EQUAL.
- **§ tpRelayDfltReparentsUnion709v** (`R11V709_RELAYUNION_OFF`): law 5 lifted
  pass 611's relay abstention for a union default too and named it `idx.W`,
  a name golden never writes. The union keeps the abstention (the base's
  bytes); residue b06 (CMP_FAIL on the base already: ours lacks the
  definition's union copy).

## The master's seven items (golden / base / patched)

1. **The 611 cases** (272 cells, both modes): 269 byte-identical to the
   base; 3 moved, all nearer. r11u611 A/a17 STRICT_NOTEQUAL fullname ->
   STRICT_EQUAL 243 (order-free distance 6 -> 0 both modes); v11u611 VA/t03
   and VD/o9 CMP_FAIL both, distance 82 -> 76 default, 88 -> 82 elab
   (missing 15 -> 15, beyond 9 -> 9; sub's d_t default moved from
   ^type_parameter `work@sub.d_t.W` to ^typespec_member a
   `work@dut.u.y.a.W`, golden's object line for line). Every 611 abstention
   case (o2, o3, o8, o10, o13, x01, x03c, x12, x15m, x16, x34, x02*, g01,
   g02, g05, t04) keeps the base's bytes.
2. **n02, n04**: base bytes on the verified binary. n02's three differing
   objects (addr_t 4:27 and idx_t 6:26 golden no parent, ours
   ^type_parameter: the 611 continuous-assignment abstention; `$unit`
   my_rule_t golden ^design plus endcol 1:84 against 1:22) are no member
   refs; n04's (addr_t 11:27; interface w_t override 27:14; interface pay_t
   default 5:40 golden ^struct_net p) are interface or default-use objects
   outside the laws' predicate. Interface member names stay the base's
   (residue clause).
3. **n03**: distance 155 -> 145 default, 161 -> 151 elab; missing 26 -> 23,
   beyond 19 -> 16; no new key. Golden copies the relayed default once per
   receiving instance (type_parameter `work@top.u.um.ua.rule_t`, `...ub...`)
   at every level; law 6 covers the single receiver and abstains on two.
   Residue.
4. **n01**: 60 parameters; 19 constants moved, all 19 to golden's fields
   (G `8'd12`, H, L, M, W); none moved away; not-equal 31 -> 12 (B, C, D,
   F are the base's). Suite: 4 files (18172 fenced) hold a decimal-literal
   return folded into a parameter: tnoc_axi_utils.sv, func_clog2_const_eval
   (CMP_EQUAL, holds), otbn_pkg.sv, the target row.
5. **Switches** (892 cell-runs, 446 cells x 2 modes, on the fixed binary
   before BAREDECL was narrowed): none 892 equal to it; `R11U709_OFF=1` 892
   of 892 byte-identical to the base. Per switch, equal to base / to the
   fixed binary / neither: RETDECINT 778/762/0, CADFLTUSE 664/866/10,
   ANONDFLTREFS 664/810/66, OVRDFLTPARENT 648/830/62, RELAYREPARENT
   658/850/32, RELAYSTRUCT 652/858/30, SHARECATS 648/838/54, SCALARBIT
   654/886/0, BAREDECL 626/866/26, NESTED 648/886/6, RELAYUNION 648/888/4,
   R11V709_OFF 632/798/88. Every cell a law's switch changes is a cell where
   that law's trace fires (0 exceptions), except RELAYUNION's 4 (b06, r02:
   its guard sits before the trace).
6. **The converting row**: STRICT_EQUAL both modes; object counts missing
   12 -> 8, beyond 5 -> 1. The 9 remaining keys are golden's extra copy of
   `logic [IdxWidth-1:0]` under a ref_typespec (61:54, 61:56, 61:45, 61:44,
   ref_obj IdxWidth, 59:38, 61:38) and addr_t 75:48's override parent: no
   reference, value or name of this pass. StructParamPatternChildOverride:
   struct_typespec 11:26 moves to ^type_parameter it_t, its refs
   `work@top.dut.it_t.S_SW`, `.M_SW` (golden's); missing 33 -> 32,
   beyond 72 -> 71, no new key.
7. **Grids**: no FLAG from lcobjects on any grid (910 lines); no cell
   further from golden by order-free distance; 258 cells nearer; newx
   reports no line beyond golden that the base did not have, except n01's
   `vpiConstType:7` (16 default, 12 elab), the INT constants of item 4.

## Grids (tools/probe/v11u709repro/cases, scratch measured both modes)

- F (law 1 axes: width, sign, base, typedef, scope, args, nesting, scalar):
  equal cases f02-f10, f12, f16, f18, f19, f22, f24, f23, f27.
- T (law 1 with `assign s = P`): t01-t09, t11, t13, f04b, v1-v5.
- B, O (laws 3 and 4: declaration shape, override form): b01, b02, b03,
  b04, b05, b07, b09, b10, b11, o1, o4, o7, o8.
- M2 (laws 3 and 6: depth, generate, mixed overrides, relays): a06, a09-a12,
  r01, r03, r05, r07, r08.

## Residues (tools/probe/v11u709repro/cases)

- law 1 not reached, golden INT: f14, f15 (generate localparam), f11
  (override written as the call), f13 (package parameter, golden DEC, the
  base writes INT), f01 (`8'sd100`, signed literal typespec), f20 (enum),
  f21 (untyped, two instances), t10 (`P+1`), t12 (generate CA); f17 Surelog
  rejects (CP0337); f25, f26 other sites.
- laws 3 and 4: o2, o3, o5, o6 (bare port with a non-package override:
  golden's net-parented struct, no law writes it); a03, a05, a07, a08, a13,
  a14, a15 (other causes: typedef endcol, body parameter name, line).
- laws 5 and 6: b06, r02 (union relay), b08 (relay with a bare port), r04
  (nested relay names), r06 (renamed relay lacks golden's copy), n03.
- master cells n01-n04 (items 2-4).

## Gate prediction (written before the gate ran)

- uhdm2rtlil relayed_typeparam_dependent_default: converts, both modes.
- surelog StructParamPatternChildOverride: content moves (nearer), status
  stays.
- probe: the new cases of r11u709repro and v11u709repro are fresh rows,
  every one EQUAL; no other probe row moves.
- No regression in any stage. Rows embedding the checkout path (ibex, prim,
  UVM) may differ in bytes only; proven against the base binary under
  `--canon-fullname 2`.

## Gate

`tests/sweep.sh --corpus "probe surelog uhdm2rtlil svtests"` on the
verified binary, exit 0:

- probe: regressions=0 conversions=0 changes=0 only-fresh=129
  only-committed=0 (the 72 implementer cases and 57 verifier cases, every
  one EQUAL and strict equal).
- surelog: regressions=0 conversions=0 changes=0.
- uhdm2rtlil: regressions=0 conversions=2 changes=0
  (relayed_typeparam_dependent_default default and testflags,
  CMP_NOTEQUAL -> CMP_EQUAL).
- svtests: regressions=0 conversions=0 changes=0.

Content scan against the control sweep of the base: 58038 pairs with
different bytes, 205 moved by content. Four are this pass's:
relayed_typeparam_dependent_default and StructParamPatternChildOverride,
both modes. The other 201 (ibex, prim, the UVM rows of surelog and sv-tests)
embed the checkout path: the base binary rerun in this worktree on each
row's command reads STRICT_EQUAL against the gate's database under
`--canon-fullname 2`, 201 of 201.

The movers match the prediction. Switch identity on the verified binary
(910 cells x 2 modes): `R11U709_OFF=1` 910 of 910 byte-identical to the
base, no switch 910 of 910 identical to the verified binary.

## Landing check (master, land-change 1a)

The verified patch on the head that holds passes 702 to 710 (the
state header merged by taking both sides; the sources applied
without a conflict), built in the main tree, against the binary of
that head. Four held-out cells (`landing/`) and the twenty-two
cases of the eleven clause pairs, default and `-elabuhdm`: every
run exits 0, no cell is further from golden than the base by
order-free distance, none holds fewer of golden's objects or more
objects beyond golden, no key stands above golden's and the base's
count and the object lists flag nothing. Distance of the dumps to
golden (base to patched; golden's objects missing; objects beyond
golden), default mode, then the elaborated mode:

| cell | default | elaborated | verdict |
|---|---|---|---|
| n01 parameters folded from functions: four literal forms through one `case`, a conditional return, a four-state return type, `byte`, an untyped parameter, a module's own function, the argument overridden and a genvar | 632 to 620 (92; 12) | 936 to 916 (126; 15) | CMP_FAIL |
| n02 the anonymous default struct used by default, with other parameters overridden, in a generate-for, and replaced by a `$unit` typedef | 18 to 18 (3; 3) | 126 to 126 (3; 15) | STRICT_NOTEQUAL, the base's bytes |
| n03 a relay over three levels to two receiving instances, the whole type assigned | 155 to 145 (26 to 23; 19 to 16) | 161 to 151 (26 to 23; 19 to 16) | CMP_FAIL |
| n04 a package struct default, a nested anonymous default, an anonymous union default, an interface | 36 to 36 (3; 5) | 112 to 112 (3; 14) | STRICT_NOTEQUAL, the base's bytes |

n02 and n04 differ from golden in objects outside the laws'
predicate (the continuous-assignment abstention's defaults,
`$unit` and interface objects: the verifier's item 2); n03 is the
residue of a default relayed to two receivers. The clause pairs
read as the laws state in default mode. In the elaborated mode the
first case of the two relay pairs and the second case of the union
pair go from the base's 18 differing objects to 2 and stay
STRICT_NOTEQUAL on a reference binding the base already has
(golden binds a `W` inside the relayed default to the
grandchild's parameter): the residue the implementer named.

### The landing gate

Full gate on the landing binary: exit 0, regressions=0 on all five
stages. Movers: uhdm2rtlil relayed_typeparam_dependent_default
converts (default and testflags); 129 new probe cases, all EQUAL;
Surelog, the downstream stage and sv-tests: no mover. Content scan
against the sweep of the previous head: that row and the open row
the pass moves nearer (StructParamPatternChildOverride), both
modes; every other database is identical.
