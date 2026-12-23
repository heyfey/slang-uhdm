# v11u568repro: adversarial verification of pass 568

Verdict: **ACCEPT** (no pristine-right, patched-wrong cell found; no fix
was needed, the verified tree is the implementer's patch plus these cases).

Base 57c3f046f. Matrix slang v12.2, Surelog / UHDM v1.92. Direction in
every diff: LHS / `-` / golden = Surelog v1.92; RHS / `+` = ours. Verdicts
below are the gate's: EQUAL = uhdm-cmp equal and STRICT_EQUAL; STRICT_NE =
uhdm-cmp equal, strict differs; NOT_EQUAL = uhdm-cmp differs.

## Reproduction

- The patch applies to 57c3f046f as it is; the patched build is
  byte-identical to the implementer's frozen binary (same md5).
- Implementer grid (45 case dirs after the fence filter: tests/probe and
  tools/probe r11u568repro cases): 12 NOT_EQUAL -> EQUAL (w02 w04 w05 w07,
  g07-g11 g13, b11 b12), 6 controls EQUAL -> EQUAL, 4 NOT_EQUAL -> STRICT_NE
  (b01 b03 b06 b08), 2 STRICT_NE unchanged (b05 b10), 21 NOT_EQUAL unchanged.
  Every number of the implementer's grid table reproduces.
- Switch-off identity: `R11U568_OFF=1` writes the pristine binary's bytes
  on all 45 implementer cases, on all 93 cases of this pass (the one case
  slang rejects writes no database either way), on the uhdm2rtlil rows
  genscope_cond_fold_runtime_arm, param_array_wildcard,
  pkg_param_cast_width, struct_array_param_pattern,
  reordered_pattern_param_override,
  StructParameterInitializedWithPatternAndReferenced and the surelog rows
  FuncStructVal and ValueSize (default and testflags), and on the six moved
  probe rows (g4_neg102, r11u163 o01, r11u170verify o04 o05, r11v163 h01
  h05). Each single switch (`R11U568_OVCATXEXT_OFF`,
  `R11U568_LOOPBITLOGIC_OFF`, `R11U568_PATREFCLONE_OFF`) restores the
  pristine bytes on the cases of its own law.

## § pkgPatParamRefCloneRhs568: the condition decoded

CompileExpression.cpp `getValue` (:1054): for a name read in a package
(no instance), the component arms run in order: `getComplexValue`, then
the Value store (`getValue`, a constant minted from the Value: no parent,
no typespec, decompile from `StValue::decompiledValue`), then the
component's param_assigns (:1341-1372): `clone_tree(param->Rhs())`,
parent the param_assign. The golden grid shows the param_assign clone for
every constant Rhs in the definition-view package listing, not only for a
based literal: e14's `(N)` with `int N = 3` is golden's clone
(`3`, UINT, size 64, parent the param_assign 3:18, int_typespec); x37's
`P = "A"` is golden's clone (`"A"`, STRING, size 8). So "only when the
source Rhs is a based literal" is **not Surelog's condition**: it is a
narrowing on our side. It is safe where measured: on an unbased integer
Rhs the mint already writes the clone's bytes in the definition listing
(x36 `logic [2:0] P = 5`, x01 `P = 0`: no definition-listing hunk on
pristine), and an unbased `'0` / `'1` (which has an apostrophe) is cloned
right (x02, x03: golden `'0`, BIN, size -1, a ref_typespec without actual;
ours the same). The narrowing leaves a string Rhs (x37) as a residue.
The law is kept: wherever it fires on this grid (34 cases) and on the
open corpus rows (reordered_pattern_param_override,
struct_array_param_pattern) every object it writes is golden's object,
except x17 (`pk::P` written inside `pk`: value right, parent and typespec
as pristine wrote them, golden has neither) (the
definition-listing hunks it touches all close: e.g. x18 two patterns 4 ->
0, x41 three patterns 6 -> 0, x33 two packages with one name, x40 the
reference inside a concatenation member, x45 a 64-bit literal, x19 a
70-bit literal, x47 / x48 the package value read as a module parameter
default and as a member select). Where the law fires on FuncStructVal,
pkg_param_cast_width and the probe rows r11u232 ol12 / v11u232 lx00-lx04,
the database is strict-equal to pristine's (FuncStructVal and the probe
rows byte-identical).

## Attack grid (tests/probe/v11u568repro/cases/V{B,G,W}; residues under tools/probe/v11u568repro/cases)

pristine > verified.

VB (package `pk`, `parameter s_t V = '{a: 4'd1, c: P}` unless noted):

| case | P / shape | verdict |
|---|---|---|
| x01 | `P = 0` | STRICT_NE > STRICT_NE (abstains, bytes unchanged) |
| x02, x03 | `'0`, `'1` | NOT_EQUAL > NOT_EQUAL (definition listing now golden's; top view remains) |
| x04, x05, x07, x09, x10, x20, x21, x27, x38, x39, x42, x43, x44 | `3'd0`, `3'sh1`, typed `logic [2:0]`, narrower / wider typed, `int`, `bit [2:0] = 'h5`, signed, `int = 'h5`, `logic = '1`, `logic [2:0] = 3'sh5`, `logic [3:0] = 3'h5`, `byte` | NOT_EQUAL > NOT_EQUAL, definition listing closed, top view remains |
| x08, x15, x19, x24, x25, x28, x29, x30, x33, x40 | localparam, `3'o5`, `70'h1`, reordered names, `8'h41`, underscores, `3'H5`, `'b101`, two packages with one name `P`, `P` inside a concatenation member | NOT_EQUAL > STRICT_NE |
| x06, x26 | `3'bx0z`, `3'hx` | NOT_EQUAL unchanged (residue: golden the clone, ours a ref_obj) |
| x11, x12, x13, x14 | `3'h0 + 1`, `-3'sh1`, chain `P = Q`, enum value | unchanged (abstain) |
| x16 | pattern in a package function body | NOT_EQUAL, the `V` member closed; the function's pattern is the residue (golden the clone, ours a ref_obj) |
| x17 | `pk::P` written inside `pk` | NOT_EQUAL, value now golden's; golden takes the Value path (no parent, no typespec); ours keeps the parent / typespec pristine already wrote (residue) |
| x22, x23 | positional pattern, `default: P` | unchanged (abstain) |
| x31 | nested pattern | NOT_EQUAL, definition listing closed |
| x32 | pattern in an importing module | STRICT_NE unchanged (abstain) |
| x34 | package never read | NOT_EQUAL, definition listing closed |
| x35 | `pa::P` from another package | unchanged (abstain) |
| x36, x37 | `logic [2:0] P = 5`, `P = "A"` | unchanged (abstain; x37 residue: golden the STRING clone) |
| x41 | three patterns on one `P` | NOT_EQUAL, definition listing closed |
| x45 | `64'hFFFF_FFFF_FFFF_FFFF` | NOT_EQUAL, definition listing closed |
| x46 | `P` imported from another package into `pk2` | STRICT_NE unchanged (abstain; golden the clone with parent pk's param_assign) |
| x47, x48 | `V` as a module parameter default, `pk::V.c` | NOT_EQUAL, definition listing closed |

VG (`for (genvar i ...) assign o[i] = m[i] & K` unless noted):

| case | K / shape | verdict |
|---|---|---|
| y02, y05, y06, y07, y08, y09 | `bit signed`, `reg [3:0]`, `bit K = 1` (unbased), `logic [3:0] = 5`, `= '1`, `= 4'd9` | NOT_EQUAL > EQUAL |
| y10, y11, y16-y21, y28 | read as a select index, ternary condition inside an operation, `+`, the whole Rhs, `[0:3]` ascending, two parameters, `4'hA + 4'h1` Rhs, a localparam, compare inside a ternary | NOT_EQUAL > EQUAL |
| y12, y26, y27 | always_comb in the loop, part-selects of `K` | EQUAL > EQUAL (abstain) |
| y01 | `logic signed [3:0] K = 4'sh5` | NOT_EQUAL > NOT_EQUAL: value now golden's; golden's elaborated Rhs (and the clone of it) carries a location-less signed int_typespec, ours the logic_typespec, the same object pristine writes on the Rhs itself (residue of the Rhs, not of the law) |
| y03, y04 | `integer`, untyped | unchanged (abstain) |
| y13, y14, y22 | generate-if inside the loop, nested loop, loop inside a generate-if | unchanged (abstain; residues) |
| y15 | `4'bx01z` | unchanged (abstain) |
| y23 | `pk::K` | unchanged (abstain) |
| y24, y25 | two instances, overridden / default | unchanged (abstain; residues) |

VW (`leaf #(.T(<override>))`, `logic [7:0] T [1:0]`):

| case | override | verdict |
|---|---|---|
| z01, z02, z03, z07, z09, z11, z13, z15, z16, z17 | `{8'bx, 8'bz}`, `{8'bX_1, 8'bZ_0}`, `?`, mixed full and short, positional override, `[0:1]`, `X` / `?` mixed, `T [2]`, `xz` / `?x` leads, `{{4'bx, 4'b1}, 8'bz}` | NOT_EQUAL > EQUAL |
| z10 | `{8'b1x, 8'b0z}` (zero pad control) | EQUAL > EQUAL |
| z04, z05, z06 | a `'h`, a `'d`, a replication element | unchanged (the fold bails) |
| z12 | packed `logic [1:0][7:0]` | unchanged |
| z14 | the same text as a default, no override | unchanged |
| z08 | `{16'bx1}` for a two-element array | slang rejects (out of scope) |

No case changed from EQUAL or STRICT_NE to a worse verdict; no patched run
crashed (rc 0 on every case slang accepts).

## Residues (first differing object, verified binary)

1. x06 / x26: a package pattern member naming a parameter whose Rhs is a
   based literal with x / z: golden the clone, ours a ref_obj (the arm
   abstains on them).
2. x16: the same reference inside a package function's pattern: golden the
   clone, ours a ref_obj.
3. x37: a string Rhs: golden the STRING clone (`"A"`, size 8), ours UINT:65
   (the law's based-literal narrowing).
4. x46: a parameter imported into another package: golden the clone with
   pk's param_assign as parent and pk's typespec; ours parent the operation,
   a location-less int_typespec.
5. x17: `pk::P` inside `pk`: golden the Value-store constant (no parent, no
   typespec).
6. y01: signed literal Rhs typespec (location-less int_typespec in golden).
7. y13, y14, y22, y24, y25, y23, y15: loop-CA reads the law does not reach.

## Full gate on the verified binary (base 57c3f046f, exit 0)

    probe       regressions=0 conversions=6 changes=0 only-fresh=61 only-committed=0
    surelog     regressions=0 conversions=0 changes=0 only-fresh=0 only-committed=0
    uhdm2rtlil  regressions=0 conversions=4 changes=0 only-fresh=0 only-committed=0
    downstream  regressions=0
    svtests     regressions=0 conversions=0 changes=0

Conversions: probe r10earl102repro/g4_neg102, r11u163repro/cases/oa/o01,
r11u170verify/cases/oa/o04 and o05, r11v163repro/cases/oa/h01 and h05;
uhdm2rtlil genscope_cond_fold_runtime_arm and param_array_wildcard
(default and testflags). These are the implementer's predicted movers,
no others. The 61 fresh probe rows are the 18 implementer cases and the 43
cases of this pass, each at the verdict of the grid above (EQUAL or
STRICT_NOTEQUAL).
