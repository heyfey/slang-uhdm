# Pass 806 (implementer): three tests Surelog v2.3 added to its suite

Direction in every diff: LHS, `<`, `-`, golden = Surelog v2.3; RHS, `>`,
`+` = ours.

## Step 0 (written before any edit of a source)

Base binary: the build of 57f2a4245c (the pin-move head). Both modes
(cell runner, Surelog `-parse` / `-parse -elabuhdm`, ours without /
with `--elabuhdm`); the gate's baselines read all three CMP_NOTEQUAL in
both modes.

| Test | default | testflags | first difference (uhdm-cmp) |
|---|---|---|---|
| `PatternPackedNonConst` | CMP_FAIL, 160 dump lines | CMP_FAIL, 288 | golden `tagged_pattern (7)` where ours `bit_select a` |
| `DefParamLocalparam` | CMP_FAIL, 28 | CMP_FAIL, 106 | golden constant `4` (size 64) where ours `32` (size 32), `param_assign Set` of `top.c1` |
| `ExplicitImportPrecedence` | CMP_FAIL, 394 | CMP_FAIL, 470 | `module_inst explicit_is_narrow`: ours lists a second `parameter OtpWidth` (reg_pkg's, UINT 2) golden lacks |

### PatternPackedNonConst (new test, Surelog da201d2b98)

Shape: `assign agg = '{7: a[0], 6: a[0], default: a[1]};` and
`assign dflt = '{default: a[2]};` into a whole `logic [7:0]` net; values
are selects, not constants (`cst = '{7: 1'b1, 0: 1'b1, default: 1'b0}`
folds to 8'd129 in both).

What moved it: Surelog v2.3. `CompileHelper::expandPatternAssignment`
(v2.3 CompileHelper.cpp:5940, 6229) now returns the pattern unchanged when
the default or an index-keyed value does not reduce to a constant; v1.96
folded both patterns to 8'd0 (Surelog v1.96 on the same source, read
here). Ours wrote neither: the elaborated re-emit of a pattern drops the
tags (ExprEmit "Re-emitted (instance) patterns drop the tags", gated by
`keepTags639`), so ours lists the bare selects. The test was never equal
on the release either (v1.96 folded, we did not).

Two differences:
1. ELAB view: golden keeps the tagged tree (`tagged_pattern (7)` /
   `(6)` / nameless default, each with its `ref_typespec` to the key's
   integer / string typespec), the select under it named through the
   tagged pattern (`work@dut.7.a`, `work@dut.6.a`; the nameless default's
   `work@dut.a`). Ours: bare `bit_select`s. Nearest law: the tag-dropping
   re-emit, whose boundary is `keepTags639` (a pattern under a cast).
2. DEF view: the index constant of `a[0]` inside a tagged pattern value
   has `vpiParent` = the bit_select in golden, none in ours. Present in
   v1.96 golden too (Surelog v1.96 run on the test): not moved by either
   pin, an old difference this new test is the first to show.

### DefParamLocalparam (new test, Surelog 79b2e9367d)

Shape: `parameter Width = 32, Set = Width;` in the child, the parent
writes `defparam c1.Width = 4; defparam c2.Width = L` (a localparam) and
`defparam c3.Width = P`.

What moved it: Surelog v2.3. `DesignElaboration::collectParams_` now
applies a defparam on the instance as an override BEFORE the defaults
are folded, so `Set` follows the defparam'd Width (golden 4 / 5 / 3,
UINT size 64, no typespec; the cont_assign `o = Set` 4 / 5 / 3 size 8).
v1.96 kept Set at the pre-defparam 32, and that is exactly what our law
§ dpDepPreDefparamValue487 reproduces (its trace fires on all three
instances: `Set UINT:32`, and § caFoldValueFollowsPa487 copies it into
the cont_assign). The same move opened the probe cases of passes 487,
489 and 491 (r11u487repro DD, CT; r11u489repro WM, DS, NB; r11u491repro
UB, SS; v11u487repro VD; results/moved_by_slang-v12.3-surelog-v2.3.txt).
The defparam'd parameter's own value (Width) is already right in ours
(§ ovDefparamWinsValue485). A defparam on a LOCALPARAM is not what this
test writes (the defparams target `Width`, a parameter; only the VALUE
names a localparam), so 23.10.1 does not exclude it.

### ExplicitImportPrecedence (new test, Surelog 2483785048)

Shape: `import reg_pkg::*; import macro_pkg::OtpWidth;` (and the
reverse order) in a module header, both packages declaring parameter
OtpWidth.

What moved it: Surelog v2.3. `CompileHelper::importPackage` now drops
the wildcard clone of a name that is explicitly imported (in either
order), and `collectParams_` lets an explicit import contribute only its
item. v1.96 kept both clones; ours lists both (the reg_pkg clone first),
in both views, with their param_assigns, and the elaborated instance's
`OtpWidth` parameter binds reg_pkg's (line 9) where golden's is
macro_pkg's (line 14). Nearest law: the imported-parameter clone listing
of the module (UhdmExporter / ModuleEmit wildcard import clones).

No target contradicts IEEE 1800-2017: the kept tags are a representation
choice, a defparam's value reaching the dependents is 23.10 (the
pre-defparam value was the older bug), and an explicit import shadowing
a wildcard one is 26.3.

## Laws

Four laws for the three targets: PatternPackedNonConst's one Surelog
change (the pattern no longer folds) needs two, the tags kept (a) and
the names its clones take under a kept tag (b), and (b) is a rule of its
own: it also converts a cell of § unpackedCaPatternKeepsTags680's ground
(p24) that the pin had opened. Clauses and cases: `CLAUSES`.

### § packedCaPatternKeepsTags806 (R11U806_PACKEDPATTAGS_OFF), src/ModuleEmit.cpp

The elaborated module-scope cont_assign `<whole packed vector> = '{...}`
with a keyed pattern none of whose member/type keys is used, whose value
does not fold (slang's constant evaluation of the right side fails), and
whose default and index values are no parameter or enum name: the
re-emit keeps the tags (it joins § unpackedCaPatternKeepsTags680's
`keepTags680` and pass 639's cast-pattern flag `castPatKeepTags639`). A
constant `default:` standing first is resized to 1 (Surelog's
defaultPatternAssignment resizes it to the element size; '1 becomes the
unsigned 1).

### § keptTagCloneChainName806 (R11U806_TAGCLONENAME_OFF), src/ModuleEmit.cpp

After the cont_assign is emitted with kept tags (806's or 680's): every
reference (ref_obj, bit/part/indexed-part select, and its own
ref_typespec) under a tagged_pattern with a name, whose full name is
stored, takes the name UHDM's BaseClass::ComputeFullName gives a clone
with none stored (the chain through the tag, `work@dut.7.a`;
`chainFullName284`). Surelog's clone_tree stores none, so the getter
computes the chain; the nameless default's chain skips the tag.

### § defparamIsOverride806 (R11U806_DPOVERRIDE_OFF), src/ParamEmit.cpp

Two sites. In the walk of § dpDepPreDefparamValue487 a defparam'd
parameter of an instantiated body (not a top module) without an
instantiation actual values its dependents from the defparam's own value
(slang's constant) instead of the pre-defparam default. In the loop of
§ bareOvRefUint64_487 a bare dependent's constant takes the size the
defparam's value has in Surelog: an unsized decimal 64, a sized literal
its width, the name of a parameter of the defparam's scope initialised
by an unsized decimal 32 (base already) or by a binary operation 64;
other names and value forms abstain (trace `abstainSize`).

### § explicitImportShadowsWildcard806 (R11U806_XIMPSHADOW_OFF), src/ParamEmit.cpp

In `collectImportedParams`, after the per-item occurrences are built:
for every parameter name some explicit item (import or a package's
export item) names, every occurrence but the last explicit one is
dropped (Surelog v2.3 importPackage: a wildcard item skips an explicitly
imported name, an explicit item drops the earlier imported clone of its
name before it adds its own). A dropped clone is not brought back by the
reference fallback scans.

## Grid (both modes, on the frozen binary of the last build)

| Grid | cells | equal before (both modes) | equal after (both modes) |
|---|---|---|---|
| P (patterns) | 35 | 5 (p05 p09 p10 p15 p25) | 28 |
| D (defparams) | 17 | 1 (d04) | 14 |
| X (imports) | 14 | 1 (x04) | 13 |
| targets | 3 | 0 | 3 |

With `R11U806_OFF=1` every cell of the grid and the three targets is
byte-identical to the base in both modes; each switch alone turns back
its own target (the name switch leaves PatternPackedNonConst with the
tags but not the names). No cell lists an object key (idlist23) neither
golden nor the base lists. No Surelog log of a cell holds `ERR:` or
`SNT:`, no log of ours an error.

## Held-out neighbours (both modes, base against the law)

Whole probe directories, base against the patched binary, one out dir
per pass directory: r11u680 v11u680 r11u639 v11u639 (pattern site, every
cell byte-identical), r11u485 v11u485 r11u487 v11u487 r11u489 v11u489
r11u491 v11u491 (defparam site), r11u196 r11u451 r11u453 v11u453 r11u471
v11u471 and every probe case with an explicit import or export item and
a parameter (import site); 1229 cells in the first run, 1343 in the
second, each in both modes.

Neighbour results. No cell equal on the base leaves equal in either
mode. Every cell whose content moved moved toward golden (fewer dump
lines against golden, no object key neither golden nor the base lists):
58 probe cases convert in both modes, all rows the pin opened (results/
moved_by_slang-v12.3-surelog-v2.3.txt): r11u487 DD dd01 dd03 dd05 dd09
dd11 dd13 dd15 dd17 dd19 dd20 dd23-dd26; r11u489 WM wm01 wm03 wm05 wm06
wm11 wm12; r11u491 SS ss07, UB ub01 ub05-ub09; v11u487 VD vd02 vd05-vd07
vd12 vd14-vd18 vd22 vd26, VV vv12; v11u489 VU vu39; v11u491 VB vb10
vb14, VC vc25; r11u471 EX ex01; r10uvm201 g201_e_explicit; r11u214dec D
g03_unitimp_explicit; r11u215 I i09; r11u218dec IP i09_explicit_item;
r11u581 PR p2_import, UT ut12 ut14; v11u215 IP p01_explicit_then_wild;
v11u462 VS vs06; v11u477 VR vr05; v11u547 SH a01_explicit_plus_wild;
v11u581 Q q44_impW_clog; v11u768 U h2_t_unitname_n. 31 more opened
import cases (r11u252 u11, r11u471 ex04 ex06, v11u453 vx03 vx12, v11u467
vu02 vu09 vu10 vu15 vu16, v11u471 vx02 vx05 vx07 vx08 vx10, ...) and
r11u489 DS ds02, WM wm02 wm08-wm10, v11u489 VD vd13 move toward golden
and stay open for other causes. Four cells (r11u487 DD dd31, r11u489 NB
nb05, v11u489 VN vn13, v11u491 VT vt53) differ in bytes only (identical
dumps: a string of the symbol table).

The first defparam law fired on a top module's own parameter (v11u487
VD vd09, `defparam top.A = 6` written in top, equal on the base); golden
keeps the pre-defparam dependent there, and the law now reads
instantiated bodies only (clause in CLAUSES). The first import law kept
an export item beside the explicit import (r11u471 EX ex01 moved from 3
copies to 2, golden 1); x13 and x14 showed the rule is "the last
explicit item stays", and the law reads so now.

## Residues

| Case | Law | What stays |
|---|---|---|
| P p11_net_decl | 806a | a net declaration assignment: another site; the base's name difference stays |
| P p12_genfor, p13_genfor_whole | 806a | a cont_assign in a generate scope: golden keys the tag with a string typespec; another site |
| P p19_param_dflt, p22_enum_dflt | 806a | golden substitutes the parameter's or the enum's constant inside the kept tag: abstained |
| P p26_cond_arm | 806a | a pattern under a conditional arm: another emit path |
| P p28_int_target | 806a | an int target: another emit path, the law does not fire |
| D d15, d16, d17 | 806c | the value follows; the size of the bare dependent's constant abstains (64, 64, INT size 8 in golden) |
| X x07_pkg_scope | 806d | the package's listing reads golden's; the module's `pc::R` constant differs for another cause |

## Predicted movers (written before the gate)

- Surelog stage: PatternPackedNonConst, DefParamLocalparam and
  ExplicitImportPrecedence convert in both modes. Content may move in
  rows the pin opened that hold a defparam on an instance parameter with
  dependents, an explicit import beside a wildcard import of the same
  parameter name, or a keyed pattern with a non-constant value onto a
  whole packed vector (a cont_assign); no equal row leaves equal.
- Probe stage: the 58 cases listed above convert, and the 55 new cases
  of this pass read equal (no baseline row yet). No `regressions=`.
- uhdm2rtlil and sv-tests stages: no row leaves equal; a conversion is
  possible only where one of the three shapes stands.

## Gate (probe surelog uhdm2rtlil svtests, the frozen final binary; exit 0)

    probe:      regressions=0 conversions=60 changes=2 only-fresh=55 only-committed=0
    surelog:    regressions=0 conversions=6 changes=0 only-fresh=0 only-committed=0
    uhdm2rtlil: regressions=0 conversions=0 changes=0 only-fresh=0 only-committed=0
    svtests:    regressions=0 conversions=0 changes=0

Surelog: PatternPackedNonConst, DefParamLocalparam and
ExplicitImportPrecedence convert in both modes, as predicted. Probe: the
58 predicted cases and two more defparam cases outside the neighbour
set (v11u499 VA va12_defparam, v11u538 dp e37_neg_localparam_dep; both
read again on cells in both modes, no new object key); the two changes
(v11u261 VC vc18_export_qual, v11u581 S s36impW) move from NOT_EQUAL to
STRICT_NOTEQUAL; the 55 cases of this pass read equal.

## Content scan (against the control sweep of the pin-move head)

158 rows moved: the 55 new cases, the 60 probe conversions, the six
surelog conversions, 35 open probe rows all measured above (toward
golden), and one uhdm2rtlil row outside the cases: lrm_package_export
(both modes, open, CMP_NOTEQUAL before and after): `package top_pkg;
import base_pkg::*; export base_pkg::K;` lists K once in golden, twice
in the base, once now (846 dump lines against golden from 1113; no new
object key). Every other pair differs in bytes only (STRICT_EQUAL).

No independent verifier has run on this pass yet.
