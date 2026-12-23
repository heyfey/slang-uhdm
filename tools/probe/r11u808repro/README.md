# Pass 808 (implementer): OverriddenTableSelect and FuncStructVal after Surelog v2.3

Base: cf6602bd5b (slang v12.3, Surelog and UHDM v2.3, uhdm2rtlil v0.71.5;
the probe census 3 head). Direction in every diff: LHS, `<`, golden =
Surelog; RHS, `>` = ours.

## Step 0 (written before any source edit)

Measured on the base binary (the control sweep of cf6602bd5b, pairs
`surelog/default/<test>-*` and `surelog/testflags/<test>-*`), compared with
`uhdm-cmp` then the strict comparator; dumps read with the file paths
stripped. The release exporter (slang v12.2) writes the same dump as the
base on both tests (0 differing lines, `--single-unit`), and Surelog v1.96
on both sources writes what the release matched, so **slang v12.3 moved
neither test: Surelog v2.3 moved both**.

### OverriddenTableSelect (both modes CMP_NOTEQUAL in the baseline)

- Verdict: default and testflags: uhdm-cmp NOT equal, first difference
  (strict comparator, both modes) the `ref_typespec` of
  `work@top.m_override2.r.g[0].ones_lp`: golden has none (LHS `<null>`),
  ours has one (RHS), i.e. golden's parameter carries no value and no
  typespec.
- Shape: `localparam ones_lp = mat_p[1][i][0] + mat_p[1][i][1] +
  mat_p[1][i][2];` in a generate-for of a module whose packed 3-D
  parameter `mat_p` is overridden with a package constant (`TA`) whose
  selected bits are all 1: each addition `1'b1 + 1'b1` of two 1-bit
  sized unsigned constants overflows its width.  Golden (v2.3) keeps the
  param_assign's RHS an operation tree (`+` of `+`, leaves the folded
  1-bit BIN constants), writes no value on the parameter, and the
  continuous assignment `cnt[i] = ones_lp` reads a `ref_obj` to the
  parameter instead of the substituted constant.  The instances whose
  bits do not overflow (`m_default`, `m_override`, `TB`: sums 0 and 1)
  fold, golden and ours alike.  Surelog v1.96 folded `m_override2` too
  (`UINT:3`), as the base does.
- Mover: Surelog v2.3, commit 75c2731a66 "UHDM at #1272: do not fold an
  overflowing sized unsigned +, - or *" (UHDM fbe32cc0,
  `templates/ExprEval.cpp` `sizedUnsignedFoldOverflows`, used by the
  vpiAddOp, vpiSubOp and vpiMultOp arms of `reduceExpr`): when both
  reduced operands are constants of type binary, hex, octal or UInt,
  sized 1..63 bits, without x/z, and the exact result is negative or does
  not fit the wider operand's width, the operation is kept.
- Nearest law: § unreducedOpKeepsParam612 (ParamEmit.cpp,
  `unreducedOp612Walk`): the same output shape (kept operation, no value,
  references not substituted) for the operators reduceExpr has no arm for
  (`->`, `<->`, `===`, `==?`, `~^`).  Its boundary: its leaf-form clause
  (R11V612_LEAFFORM_OFF) abstains on an operand that is a select, a
  member, a package parameter or a cast; the target's operands are
  element selects of a parameter, so the target lies outside the
  writer 612 proved.  Rule named before code: ONE rule, the overflow of a
  sized unsigned +, - or *; it repeats in the three generate iterations
  of `m_override2` in both views.

### FuncStructVal (both modes CMP_NOTEQUAL in the baseline)

- Verdict: default and testflags: uhdm-cmp NOT equal at the first package
  of the design's package listing: golden lists `config_pkg` first, ours
  `cva6_config_pkg` (the source order).
- Shape: `cva6_config_pkg` (declared first in dut.sv) names
  `config_pkg::...` (types, `config_pkg::WT`, `config_pkg::NOC_TYPE_...`)
  of `config_pkg`, declared after it.
- Mover: Surelog v2.3, commit 561f1fc721 (#4525, "packages compiled in
  import order (#3846)"): `Design::orderPackages`
  (src/Design/Design.cpp:559) orders the packages after the packages they
  import or name (`p::x`), a stable topological order of the declaration
  order, a cycle left as declared.  Surelog v1.96 compiled the packages in
  file order and logged `[ERR:EL0514] dut.sv:63:62: Undefined variable:
  config_pkg::WT`; v2.3 compiles `config_pkg` first, so (1) the package
  listings are in the new order, (2) `cva6_config_pkg`'s references to
  `config_pkg` fold (WT, NOC_TYPE_AXI4_ATOP become constants), (3)
  `build_config_pkg`, which reads `cva6_config_pkg::cva6_cfg`, folds more.
  Per-package dump lines changed v1.96 -> v2.3 golden: cva6_config_pkg 38,
  config_pkg 909, build_config_pkg 2629.
- Nearest laws: the base models Surelog's file order of packages at many
  independent sites (§ fwdPkgRefClassScopeSpan227 and the forward-reference
  ref_obj, § pkgLateTsEarlierPkgOnly454v, § pkgTransImpEarlierOnly465v, the
  timeline of pass 775, and the listing order itself).  The rule is one
  (the compile order is the topological order), but it is read at every
  site that compares package positions.

## The laws

### § sizedUnsOverflowKeeps808 (switch R11U808_OVFKEEP_OFF)

Sites: ParamEmit.cpp `overflowKeeps808` / `red808`, read by
`unreducedOp612Walk` (an overflowing `+`, `-`, `*` sets the walk's `found`,
so every consequence § unreducedOpKeepsParam612 already writes follows: the
kept operation with its leaves folded, no value and no typespec on an
untyped parameter, readers keep a ref_obj); ExprEmit.cpp
`srlgSizedUnsOverflow808`, read by `srlgReduceOpFold86`'s vpiAddOp,
vpiSubOp and vpiMultOp arms (an inner overflowing subtree of a kept tree
stays an operation instead of folding).  Transcribed from UHDM fbe32cc0
`sizedUnsignedFoldOverflows` (third_party/Surelog/third_party/UHDM/templates/
ExprEval.cpp:4734, used at :5052, :5275, :5315).

Clauses and pairs: `CLAUSES` (17 boundaries, 4 abstentions).  Grid
`cases/OV` (43 cells, both views): of the cells where golden keeps the
operation in a module, a port parameter's default or a typed parameter, the
law reproduces it in all 17 (o01 o03 o10 o12 o13 o15 o19 o20 o21 o24 o25
o26 o28 o32 o38 o39, and o20's inner subtree); the folding twins stay base
bytes (o02 o04-o09 o11 o14 o16 o17 o18 o27 o31 o33 o34 o36 o37 o40 o41
o42 o43).  Hex quirk: `4'hF + 4'h1` folds in golden (the helper scans the
whole `HEX:F` string for x/z).

Abstentions (residues, `tools/probe/r11u808repro/cases/OV`):
- `o23_gen`: a generate-scope localparam.  Golden keeps the operation, no
  value or typespec on the parameter, the gen-scope cont_assign reads an
  unbound `ref_obj`; the generate emitter (ModuleEmit.cpp, the gen-scope
  param_assign builder near § genLpLiteralValueForm745) never consults
  unreducedOp612, and neither does it for `===` (`1'b1 === 1'b1` in a
  generate block is wrong on the base too).  THIS IS THE TARGET'S SHAPE.
- `o22_pkg`: a package parameter (golden: no value, no typespec, the
  module's `pk::p` a ref_obj); the law moves it 78 -> 19 dump lines, the
  typespec and the reader substitution stay (612's package boundary).
- `x02_select`: an operand that is a select of a parameter; golden folds
  `m[0]` to a constant at the name's span (decompile `1'b1` for a literal
  parameter, none for the target's overridden one) and keeps the `+`;
  612's leaf-form clause abstains on selects, so does this law.
- `o29_xz`: an x/z digit (golden folds `2'b1x + 2'b11` to UINT:4; base and
  law keep an operation: a different, older difference).

### § pkgCompileOrderTopo808 (switch R11U808_PKGORDER_OFF)

Site: UhdmExporter.cpp, the user-package list that both package listings
(`AllPackages`, `TopPackages`) and the emission order are built from.
Transcribed from Surelog src/Design/Design.cpp:559 `Design::orderPackages`
(referencedPackages: import items, package_scope, class_scope; deps a
std::set, visited before the package; a stable DFS over the declaration
order).  Pairs: `CLAUSES` (3 boundaries, 2 abstentions).  Cells PO (both
views): f20, f22, f23, f24 convert to STRICT_EQUAL, f21 (no dependency)
stays base bytes.  `f08_name_order_typedef` (residue) shows the name order on typedef references (golden
y, z, c; ours now y, z, c), a cell not equal for the forward-typedef cause
(f05).  `f01_module_reads` converts up to the residual f02 has with the
packages in dependency order (the module's read `a::X` carries a typespec
golden does not write: an older difference, not this pass's).

Abstentions: `f17_cycle` (a cycle; Surelog reports EL0514 there, not
evidence: declaration order kept); `f05_fwd_typedef` (a typedef of a
package named before it is declared: the base writes the v1.96 file-order
copy, golden v2.3 binds the package compiled first; one of the many
file-order models below).

## Predicted movers (written before the gate)

- probe: the 37 new cases of this pass read EQUAL; CONVERSIONs possible
  among the open forward-package cases (r11u227repro FW, v11u227repro
  BF/BN/BP, the order grids of passes 401, 454, 465, 775) and among open
  cases with an overflowing sized binary or octal `+`, `-`, `*` in a
  module parameter; no REGRESSION (an EQUAL row cannot hold a reversed
  package dependency or such an overflow: golden v2.3 differs there).
- surelog: no conversion; FuncStructVal's content moves (package order);
  OverriddenTableSelect's does not.  No regression.
- uhdm2rtlil and svtests: no mover predicted.

## Gate (stages probe, surelog, uhdm2rtlil, svtests; exit 0)

- probe: regressions=0 conversions=2 only-fresh=37 (this pass's cases).
  `v11u227repro/cases/BF/bf10_func_body_stream` (moved by
  R11U808_PKGORDER_OFF: package order) and `v11u487repro/cases/VT/vt04`
  (`3'b101 + 2'b11` overflows 3 bits: moved by R11U808_OVFKEEP_OFF), both
  of the predicted classes.
- surelog, uhdm2rtlil, svtests: regressions=0 conversions=0 changes=0.
- Switches: with R11U808_OFF=1 the binary writes the base's bytes on all
  130 grid cells in both views.  No independent verifier has run yet.

## OverriddenTableSelect: not converted (residue)

The law is right on the rule (cells o01..o43) but the target's
`ones_lp` stands in a generate block (o23_gen) and its operands are
element selects of an overridden parameter (x02_select).  Golden's kept
tree in `m_override2.r.g[k]`: leaves the selected bits as constants at the
parameter NAME's span (13:26-13:31, no decompile), an inner `+` that fits
folded to UINT at the first operand's full span (g[1]: 13:26-13:40), the
gen-scope cont_assign `cnt[i] = ones_lp` an unbound ref_obj.  Next step: a
generate-scope arm of 612/808 in the gen-scope param_assign builder, then
a select leaf fold for the kept tree.  Content of the row is unchanged by
this pass (dump identical to the base's in both modes).

## FuncStructVal: not converted (residue)

§ pkgCompileOrderTopo808 lists config_pkg first; dump distance (paths
stripped) default 11529/8368 -> 4135/974, testflags 15782/12625 ->
7643/4486.  The first difference after it: `cva6_config_pkg`'s
`NOCType: config_pkg::NOC_TYPE_AXI4_ATOP` (106:16) golden a folded
constant, ours the unresolved forward ref_obj.  The base holds a family of
laws fitted to v1.96's file-order compile of this very test (§ r10fsv3
S1..S9, § pkgEnumParamFold401's forward-reference test, §
fwdPkgRefClassScopeSpan227, § pkgLateTsEarlierPkgOnly454v, §
pkgTransImpEarlierOnly465v, the pass 775 timeline): each compares package
positions by source order.  Next step: one rank table of
§ pkgCompileOrderTopo808's order, read by each of those sites under a
switch of a later pass.
