# r11u819repro: a folded left shift is sized at its left operand's width plus the amount, at every fold site (Surelog v2.3)

Pass 819 of the convergence of slang v12.3, Surelog and UHDM v2.3,
uhdm2rtlil v0.71.5 (base: the pushed head d97968c080). A probe pass on the
ten open probe cases the move to Surelog v2.3 opened at one field, the
vpiSize of a folded left shift.

Direction in every diff: LHS, `-`, `<`, golden = Surelog; RHS, `+`, `>` = ours.

## Step 0 (written before any source edit; the base binary, both modes)

Both modes: the default database (`-parse` / no flag; definition view and
elaborated view) and `-elabuhdm` / `--elabuhdm`. Every target is CMP_FAIL
(uhdm-cmp not equal) in both modes on the base; the first difference in the
default mode is the one line below, and the other differing dump lines of the
default mode are `vpiParent` lines and listing order of objects under
`weaklyReferenced`, which the comparison does not read. In the
`-elabuhdm` mode the same size line differs, plus older differences of that
mode (the elaborated port/net listing) that are not this pass's.

| target | first difference (golden / ours) | shape at that place | exporter site (the law that writes 64) | moved by |
|---|---|---|---|---|
| tests/probe/r11u626repro/cases/T/t19_shl | gen-scope cont_assign Rhs constant UINT:8, vpiSize 35 / 64 | `assign lv = 1'b1 ? (32'd1 << 3) : 32'd0;` in `if (1) begin : g`, `lv` a gen-local `logic [31:0]` (unbound half) | § genTernArmReduced626 through `caFoldEnc27` (ModuleEmit) | Surelog v2.3 |
| tests/probe/v11u626repro/cases/U/u18_shl_sized | the same, UINT:8, 35 / 64 | `1'b1 ? (32'd1 << 4'd3) : 32'd0` | § genTernArmReduced626 / `caFoldEnc27` | Surelog v2.3 |
| tests/probe/v11u626repro/cases/U/u43_shl_ovf | the same, UINT:510, 9 / 64 | `1'b1 ? (8'd255 << 1) : 32'd0` | § genTernArmReduced626 / `caFoldEnc27` | Surelog v2.3 |
| tests/probe/v11u638repro/cases/P/p03_shl | elaborated port typespec range left bound UINT:4, 33 / 64 | `input T [N<<1:0] x`, `typedef logic [3:0] T`, `parameter int N = 2` | § tdElemPortDimFolds638 through `boundReduceEnc33` / `dimRedSzP33` (TypeEmit) | Surelog v2.3 |
| tests/probe/r11u25repro/grid/r10_shift | gen-scope cont_assign Rhs UINT:8, 35 / 64 | `assign lv = 32'd1 << 3;` in a generate block, unbound | § caNonTernFoldEnc27 / `caFoldEnc27` | Surelog v2.3 |
| tests/probe/r11u27repro/grid/Ua18_lshift_sized | the same, UINT:4, 33 / 64 (the brief's 35 is a slip: the source is `32'd2 << 32'd1`) | `assign lv = 32'd2 << 32'd1;` | § caNonTernFoldEnc27 / `caFoldEnc27` | Surelog v2.3 |
| tests/probe/r11u658repro/cases/A/a23_enum_shl | package typedef range left bound UINT:6, 33 / 64 | `typedef e_t [N<<1:0] arr_t`, `localparam int unsigned N = 3` | § pkgAggArrBoundReduce658 through `boundReduceEnc33` / `dimRedSzP33` (ParamEmit) | Surelog v2.3 |
| tests/probe/v11u658repro/cases/B/b05_shl | the same, UINT:8, 33 / 64 | `typedef op_e [0:WIDTH<<1] slots_t`, `parameter int WIDTH = 4` | § pkgAggArrBoundReduce658 | Surelog v2.3 |
| tests/probe/r11u433repro/cases/GL/gl06 | gen-scope cont_assign Rhs UINT:8, 34 / 64, on the two assignments whose Lhs is a select (`p[1]`, `p[7:4]`); the four whole-variable Lhs read 32 / 4 on both | `assign p[1] = W << 2;` with an untyped `parameter W = 2` | § genCaConstRhsWhole433 through `gcApply433` (ExprEmit) | Surelog v2.3 |
| tests/probe/r11u426repro/cases/EC/ec02 | the import-listing clone's enum constant K4 UINT:16, 11 / 64 | `K4 = 8'h2<<3` in an `enum int` imported through two packages | § enumLitArithImportCloneFolds426 (TypeEmit, the `anyShift ? 64` size) | Surelog v2.3 |

Why Surelog v2.3: UHDM's `ExprEval::reduceExpr` `vpiLShiftOp` /
`vpiArithLShiftOp` arm (third_party/Surelog/third_party/UHDM/templates/ExprEval.cpp:4989-5016,
UHDM f5eed07, the change pass 804 found first) sizes the folded constant
`w0 + s` where v1.96 wrote 64, when the reduced left operand is a constant of
vpiSize `w0` with `0 < w0 < 64` and value `v0 >= 0` that fits `w0` bits and
the amount `s` satisfies `0 <= s < 64 - w0`. Surelog v1.96 on r10_shift,
p03_shl and a23_enum_shl writes 64 at the place (run by hand, logs free of
`ERR:` and `SNT:`). slang v12.3 is not involved: the exporter's value and
every other field at the place are the base's, which were equal on the
release.

The nearest landed laws on the same fold: § lshiftSizedOperandWidth804
(the elaborated untyped parameter initializer, ParamEmit, its own
transcription of the rule), § hcConstShiftFolds809 (a port actual), and
§ caCatShiftSelfDet814 / § hcConcatReducesWhole814 (a shift inside a
concatenation: sized at the left operand's width, Surelog's
`shiftAtLeftWidth`). Those sites already write golden's size and are not
touched here.

## The rule (golden v2.3, minimal pairs under tests/probe/r11u819repro/cases)

A folded `L << S` or `L <<< S` is `UINT:<v0 << s>` at **w0 + s** when the
reduced left operand is a constant of vpiSize w0 with 0 < w0 < 64, its value
v0 >= 0 fits w0 bits, and 0 <= s < 64 - w0; at 64 otherwise. The value is
never cut (it fits w0 + s by construction: `8'd255 << 1` is UINT:510 at 9,
`8'hff << 2` UINT:1020 at 10). `>>` and `>>>` keep 64 (g02, g27: equal on
the base, unchanged). w0 by the left operand's form, all measured in the
generate-scope template G (`assign v = <E>;`, `logic [63:0] v` gen-local):

| left operand | w0 | cell | golden size |
|---|---|---|---|
| sized decimal / binary / hex literal `4'd1`, `4'b0101`, `4'hf` | 4 | g01, g25 | 7 |
| `4'sd3`, `4'sb1111` (signed literal: its digits unsigned) | 4 | g10 (residue, size right) | 7 |
| unsized decimal `1` | 64 | g03 | 64 |
| unsized based `'b1` | (64) | g15 | 64 |
| unsized based `'h1` | -1: golden keeps the operation | g14 (residue) | op |
| `parameter int N = 2` | 32 | g07 | 35 |
| untyped `parameter W = 2` | 32 | g08 | 35 |
| `localparam logic [5:0] L` | 6 | g30 | 9 |
| `int signed S = -2` (negative value) | - | g09 | 64 |
| `(4'd1 + 4'd2)` (an expression) | 4 (the add's max) | g11 | 7 |
| an enum constant `E2` (`logic [2:0]` base) | 3 | g21 (residue: ours keeps the op) | 6 |

and by the amount: a literal (g01), a parameter (g12, 6), an expression
(g26, 7), zero (g13, 4), past the left width (g04: 4 + 59 = 63), the sum past
63 (g05 `4'd1 << 60`: 64; g24 `32'd1 << 32`: 64 against g23 `<< 31`: 63), an
amount of 64 (g22: golden UINT:1 at 64, the host's shift modulo 64; the
base's operation is kept). A shift as an operand: `(4'd1 << 3) + 4'd1` (g18)
is golden 7 (the add's max of 7 and 4), `~(4'd1 << 3)` (g19) golden UINT:119
at 7, `{4'd1 << 3, 4'd0}` (g17) golden BIN at 8 (pass 814's
`shiftAtLeftWidth`, not this rule; ours keeps the operation on both
binaries, unchanged).

## The sites (where golden writes the new size, where it does not)

| site | exporter code | golden | cells |
|---|---|---|---|
| generate-scope cont_assign, unbound Lhs, non-ternary | `caFoldEnc27` (ModuleEmit), § caNonTernFoldEnc27 | w0 + s | g01 ... g30, r10_shift, Ua18 |
| the same, a ternary arm | `caFoldEnc27` through § genTernArmReduced626 | w0 + s | g20, t19, u18, u43 |
| the same in a generate-for of 3, in a module instantiated in a generate block | `caFoldEnc27` | w0 + s per iteration / instance | f02, f03 |
| the same with a genvar amount | another arm of ours (not `caFoldEnc27`) | w0 + s (4, 5, 6) | f01 (abstention) |
| elaborated generate-scope reducer, select Lhs | `gcApply433` (ExprEmit), § genCaConstRhsWhole433 | w0 + s | m03, gl06 |
| generate-scope cont_assign with a whole-variable Lhs that binds | `adjustSize` to the Lhs | the Lhs width (unchanged) | m02 |
| module-scope cont_assign | `adjustSize` to the Lhs | the Lhs width (32; 64 for a 64-bit Lhs) | m01 |
| keyword-type port and variable range bound | the packed-dim `emitBound` arm (TypeEmit), § rangeBoundReduceEnc33 | w0 + s | p01, p03, p06, p08 |
| typedef-element port range bound | `dimRedSzP33` through § tdElemPortDimFolds638 | w0 + s | p04, p03_shl |
| package enum-array typedef range bound | `dimRedSzP33` through § pkgAggArrBoundReduce658 | w0 + s | p11, a23, b05 |
| package keyword typedef, the module's per-use clone | another arm of ours | w0 + s | p09 (abstention) |
| size-form unpacked dimension `[4'd1 << 1]` | the size-form arm (TypeEmit, § dimExprBoundFold79) | w0 + s | p13, p17 |
| enum member, import clone and package elaborated listing | § enumLitArithImportCloneFolds426's folded size | w0 + s for one shift of two literals | e01, e05, ec02 |
| enum member with the shift deeper in the tree | the same | the tree's own size (11) | e04 (abstention) |
| parameter initializer (untyped) | § lshiftSizedOperandWidth804 (pass 804) | w0 + s | already equal |
| port actual | § hcConstShiftFolds809 (pass 809) | w0 + s | already equal (X2 probe cell) |
| procedural assignment, function return, generate condition, case item | no fold written | the operation | m04, m05, m06, m07 (equal, unchanged) |
| a concatenation operand | § caCatShiftSelfDet814 / § hcConcatReducesWhole814 | the left width | m08 (equal, unchanged), g17 |

No site was found where golden writes a folded left shift at 64 when the rule
gives w0 + s.

## The law

`§ shlFoldSumWidth819`, switch `R11U819_SHLWIDTH_OFF` (or `R11U819_OFF`). One
helper decides the size: `shlFoldSize819(w0, v0, s)` in src/EmitHelpers.h
(with `shlOperandVal819`, the value `get_value` reads: a literal's digits
unsigned, a signed constant its signed value), called from each site with
the site's own model of the reduced left size w0:

1. `caFoldEnc27` (src/ModuleEmit.cpp), the left-shift arm: w0 is the
   encoder's own `lsz27`, the values are slang's (`tryEval557` in the
   root's context). Replaces the 64 of § caNonTernFoldEnc27 (pass 27) and
   so of § genTernArmReduced626 (pass 626), § ternArmOwnEnc785 and every
   other caller of the encoder.
2. `gcApply433` (src/ExprEmit.cpp), the shift arm: w0 is the left leaf's
   size. Replaces the 64 of § genCaConstRhsWhole433 (pass 433).
3. `dimRedSzP33` (src/TypeEmit.cpp), a new left-shift arm (it fell to
   `dimRedSz79`'s 64): w0 is the function's own reduced size of the left
   operand, the values the operands bound in the declaring scope. Replaces
   the 64 of § rangeBoundReduceEnc33 (pass 33) and so of
   § tdElemPortDimFolds638 (pass 638), § pkgAggArrBoundReduce658 (pass 658)
   and the other `boundReduceEnc33` callers; the packed-dim `emitBound` arm
   asked `boundReduceEnc33` for an add only and now asks for a left shift
   too; the size-form unpacked dimension arm (§ dimExprBoundFold79, pass 79)
   takes the shift's size from it.
4. § enumLitArithImportCloneFolds426's folded size (src/TypeEmit.cpp, the
   `anyShift ? 64` of § enumConstLitArithRender188): when the whole
   initializer is one left shift of two integer literals, w0 the left
   literal's width (an unsized one is not claimed).

No older law's text is edited; with the switch set every site writes the
base's 64. No state (nothing in LawState.h). An operand whose value is not
known (an x or z digit, a value past 64 bits, no constant) keeps 64.

## Grid and coverage

69 cells (57 cases under tests/probe/r11u819repro/cases, 12 residues under
tools/probe/r11u819repro/cases) plus the ten targets, both modes (exit
status 0 of our binary on every cell; Surelog's logs free of `ERR:` and
`SNT:`). Every case
reads STRICT_EQUAL (uhdm-cmp equal and the strict comparator) in both modes
on the final binary; 28 of them were not equal on the base, 29 were equal
on the base and are byte-identical (the boundary partners: g02 g03 g05 g09
g15 g24 g27 g31 f05 f06 e02 e03 e06 e07 m01 m02 m04 m05 m06 m07 m08 p02 p05
p07 p10 p12 p14 p15 p16). The E cells use a `logic [10:0]` enum base: with
`enum int` Surelog's lint writes `[ERR:UH0721] Enum const size does not
match base type size` for `A = 8'h2 << 3` (the folded 11 against 32; the
target ec02 carries the same message for its `K3` and `K4`), so those cells
were rewritten before they were used as evidence; the partners are the
unsized `1 << 3` (64, no message) because a right shift draws the message
at every base. The ten targets read STRICT_EQUAL in both modes.

Coverage: of the 44 cells where golden writes w0 + s (the 28 converted
cases, the ten targets, and the residues g10 g19 g21 e04 f01 p09), the law
writes golden's size in 39 (g10 included, whose other difference is older);
it abstains on e04 (a shift deeper in an enum tree), f01 (a genvar amount)
and p09 (a package typedef's per-use clone; its package listing is right),
and on g19 and g21 ours keeps the operation on both binaries for an older
reason.

Residues (tools/probe/r11u819repro/cases; each reads the base's bytes except
g10 and p09, which move toward golden):

| cell | source at the place | first difference (golden / ours) | why |
|---|---|---|---|
| E/e04_pkg_enum_nested | `A = (8'h2 << 3) + 8'h1` | vpiSize 11 / 64 | abstention: a shift deeper in the tree |
| F/f01_genfor_genvar | `4'd1 << k`, genvar k in a generate-for of 3 | vpiSize 4, 5, 6 / 64 | abstention: folded by an arm that is not `caFoldEnc27` |
| F/f04_genfor_unsized | `'h1 << k` | golden keeps the operation / ours folds | older |
| G/g10_signed_lit | `4'sb1111 << 3` | size now 7 both; a typespec golden lists on the literal | older |
| G/g14_unsized_hex | `'h1 << 3` | operation / ours UINT:8 at 64 | older |
| G/g16_xz_left, G/g28_xz_amount | `4'b1x01 << 3`, `4'd1 << 4'b0x01` | golden folds the digits / ours keeps the operation | older (pass 814's verifier: Surelog defect) |
| G/g17_in_concat | `{4'd1 << 3, 4'd0}` | BIN:10000000 at 8 / the operation | older |
| G/g19_under_not | `~(4'd1 << 3)` | UINT:119 at 7 / the operation | older |
| G/g21_enum_left | `E2 << 3` | UINT:16 at 6 / the operation | older |
| G/g22_amount64 | `4'd1 << 64` | UINT:1 at 64 / the operation | older; Surelog defect (below) |
| P/p09_pkg_td | `typedef logic [N<<1:0] w_t` in a package, `p::w_t x` in a module | the elaborated per-use clone vpiSize 33 / 64 (the package listing now 33 both) | abstention |

Objects: in all cells of the grid, the ten targets, the 57 open probe cases
with a left shift and the six moved neighbour residues, both modes, no
patched database has an object key (type, name, parent type) that neither
golden nor the base has (idlist23), and the total object count of every
cell is the base's.

Switch: with `R11U819_OFF=1` or `R11U819_SHLWIDTH_OFF=1` the binary writes
the base's bytes on all 72 cells.

## Held-out neighbours

Every probe case of passes 22, 23, 25, 26, 27, 33, 38, 74, 79, 82, 426, 433,
435, 495, 626, 629, 638, 648, 658, 722, 761, 785, 804, 807, 809 and 814 and
their verifiers, tests/probe and tools/probe (3989 cells), `--elabuhdm`,
base against final: 3973 byte-identical, 16 moved: the ten targets and six
tools/probe residues, each toward golden (r11u27repro grid/u10_shift becomes
STRICT_EQUAL; r11u33repro grid/g1_shape33, v11u426repro VE/ve07 and VE/ve11
lose their size lines; r11u22repro grid/c11_implicitnet_lhs and
v11u426repro VB/vb19 exit 3 on both binaries, no database). The default
mode is the gate's probe stage and the content scan.

Of the 57 open probe cases whose source holds `<<`, only the ten targets
move (base against final, default mode).

## Surelog defect (IEEE 1800-2017 11.4.10)

`module top; if (1) begin : g logic [63:0] v; assign v = 4'd1 << 64; end endmodule`
(tools/probe/r11u819repro/cases/G/g22_amount64): golden's generate-scope
constant is `UINT:1` at 64. 11.4.10: the vacated bits are filled with
zeros, so `4'd1 << 64` is 0 in any context. `reduceExpr` shifts with the
host's `<<`, which takes the amount modulo 64 (pass 814's verifier recorded
it first). Not a target; the law gives the base's bytes there.

## Gate

Prediction, written before the gate (stages probe, surelog, uhdm2rtlil,
svtests, one run, on the final binary):

- probe: the ten targets convert (CONVERSION lines); the 57 cases of this
  pass are new and EQUAL; no REGRESSION; no other probe case changes
  verdict (of the 57 open probe cases with a left shift only the targets
  move, and the 3989 neighbour cells moved only toward golden).
- surelog, uhdm2rtlil, svtests: no verdict moves (`regressions=0`, no
  CONVERSION). An equal row cannot hold a folded left shift that the law
  re-sizes, because the pin move would have opened it; an open row's
  content can move only where it holds a generate-scope fold, a range
  bound or a size-form dimension written as one left shift, or an enum
  member that is one shift of two literals.

No independent verifier has run (implementer's README).
