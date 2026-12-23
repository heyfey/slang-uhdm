# v11u793repro: verifier of pass 793 (r11u793repro)

Base: the pushed head 7a4f90fa9f (passes 769, 771 to 788 and 790 landed),
the implementer's patch applied as delivered.  Base binary: the master's
landing build of that head; patched binary: the tree's build with the
delivered patch (the same md5 as the implementer's final binary).  Cells
run with the campaign's cell runner against Surelog v1.96 golden, both
views (default and `-elabuhdm`).  Direction everywhere: golden = Surelog.

## Verdict

| Item | Verdict |
|---|---|
| elabPropCycleGuard793 (guard) | ACCEPT |
| caXzParamWidenClone793 (law 1) | ACCEPT-WITH-FIX: § xzWidenUnszDefault793v |
| ovUintAbove63Keeps64_793 (law 2) | ACCEPT-WITH-FIX: § uintUnsizedOperand793v |
| unitBoundGenScope793 (law 3) | ACCEPT |

## 1. Reproduction (item 1)

90 cells: the implementer's 42 equal cases, its residues, the crash grid X,
v11u769 D/d15 and d16, and the 15 head cases (plus vx21), base and patched,
both views.

- Verdicts: identical to the implementer's in both views.  The 15 head
  cases go from CMP_FAIL to STRICT_EQUAL in both views; the 42 cases are
  STRICT_EQUAL in both views.
- Exit status: patched 0 on every cell in both views (180 runs).  Base 139
  in the elaborated view on d16, x01, x02, x03, x05 and x07, 0 everywhere
  else.
- `R11U793_OFF=1`: the base's bytes on all 180 runs (the six crash cells
  crash again).  Each switch alone (`R11U793_ELABCYCLE_OFF`,
  `R11U793_XZWIDEN_OFF`, `R11U793_UINT64_OFF`, `R11U793_UNITGEN_OFF`)
  gives the base's bytes exactly on its own law's cells and leaves the
  others' patched bytes.

## 2. The guard (item 2)

(a) Walk and starts.  UHDM's `propagateParamAssign`
(templates/ElaboratorListener.cpp:34-105) follows class_defn -> extends'
class_typespec, class_defn -> variables, class_var -> its typespec's
actual, class_typespec -> class_defn, with no visited set; any cycle on
those edges reached from a start recurses without end.  The guard's DFS
follows the same four edges.  Its starts are `enterVariables`' (:107-127):
an in-hierarchy class_var whose class_typespec has param_assigns.  The
elaborator DeepClones the ref_typespec but, under
`uniquifyTypespec(false)`, keeps the actual typespec shared, so the
detached vector is the one the walk would read.  The guard sits inside
`if (elabUhdm == true)` (uhdm_main.cpp), so the default view never runs
it; every default-view database of every cell below is the base's.

Where it acts (trace `R11U793_TRACE=1`, elaborated view):

| Set | Cells | Guard fires | Base on those cells |
|---|---|---|---|
| every probe cell with a parameterized class (tests/probe, tools/probe, fenced) | 3610 | 6 (d16, x01, x02, x03, x05, x07) | 139 on all 6 |
| my grid G | 22 | 13 | 139 on all 13 |
| the master's y03 | 1 | 1 (variables n, aa) | 139 |
| Surelog rows BuildUVMPkg, SimpleUVM, BlackBePipeInt, Rggen, Earlgrey_0_1 | 5 | 0 | bytes identical base / guarded |

16 of the 3610 cells exit 3 or 4 on both binaries (slang rejections);
UVMNestedSeq and UVMSwitch are SLANG_REJECT rows.  Every cell where the
guard fires is a cell the base dies on; no cell where the base lives
changes.

(b) Shapes, grid tools/probe/v11u793repro/cases/G (exit status, elaborated
view; default view: base bytes and exit 0 on all 22):

| Cell | Shape | Base | Guarded | Surelog -elabuhdm |
|---|---|---|---|---|
| g01 | array of its own specialization | 0 | 0, base bytes | golden, STRICT_EQUAL |
| g02 | queue of its own specialization | 0 | 0, base bytes | golden, STRICT_EQUAL |
| g03 | cycle of two (forward typedef) | 139 | 0 | dies |
| g04 | cycle of three | 139 | 0 | dies |
| g05 | through a typedef | 139 | 0 | dies |
| g06 | through a class typedef of a forward class | 139 | 0 | dies |
| g07 | through extends | 139 | 0 | dies |
| g08 | a class holding a cyclic and a non-cyclic generic | 139 | 0 | dies |
| g09 | the non-cyclic generic alone | 0 | 0, base bytes | golden |
| g10 | g09's holder beside a cyclic module variable | 139 | 0 | dies |
| g11 | interface variable | 139 | 0 | dies |
| g12 | package variable | 0 | 0, base bytes | dies |
| g13 | generate-if variable | 139 | 0 | dies |
| g14 | generate-for variable (3) | 139 | 0 (3 starts) | dies |
| g15 | class declared in the module | 0 | 0, base bytes | golden |
| g16 | program variable | 0 | 0, base bytes | golden |
| g17 | property of a non-generic class | 0 | 0, base bytes | golden |
| g18 | two instances, per-instance specialization | 139 | 0 (2 starts) | dies |
| g19 | value-parameter cycle | 0 | 0, base bytes | golden |
| g20 | non-generic self class inside a generic holder | 139 | 0 | dies |
| g21 | bare self name inside the generic class | 139 | 0 | dies |
| g22 | a generic whose type argument is a cyclic class | 0 | 0, base bytes | golden |

(c) The restore.  g10, the elaborated database against the default one:
the detached class_typespec `nd` (11:3) holds the same single param_assign
in both, in the same order.  The non-cyclic variable keeps the base's
propagation: g10's `hl`/`pl` param_assigns (class_defn and class_typespec,
the propagated copies included) equal g09's object for object (line numbers
aside), and y03's `holder`/`plain` param_assigns equal a cell holding only
`holder #(bit) h` (tools/probe/v11u793repro/cases/G/y03h_holder_only).

(d) Cost, `--elabuhdm` wall seconds, base / guarded, two runs each:
BuildUVMPkg 8.47 6.49 / 6.26 6.05; SimpleUVM 68.5 74.2 / 71.1 77.9;
BlackBePipeInt 2.97 2.90 / 2.92 3.02; Rggen 5.65 5.65 / 5.55 5.92;
Earlgrey_0_1 38.3 23.1 / 36.1 26.0 (the first run of each pair started
cold).  Within noise.

(e) No `getenv` is added (the one in the diff is a context line); no file
under third_party/ is touched.

## 3. Law 1, caXzParamWidenClone793 (item 3)

Grid tools/probe/v11u793repro/cases/L (48 cells), L2 (4) and L3 (1), held
out (written from the construct's axes before reading the implementer's B
cases), both views, judged by verdict and by object keys (kind, name,
parent kind, with and without the line) golden / base / patched.

| Axis | Cells | Golden | Law |
|---|---|---|---|
| literal base | l01 `6'o7x`, l02 `8'hxz`, l03 `4'dx`, l04 `8'hx1` | not equal on the base by another field (2 dump lines; ours is no BIN constant) | does not fire (BIN only): gap, base bytes |
| digit | l05 `?`, b01 x, b04 z | clone | fires, STRICT_EQUAL |
| most significant digit | l06 x, l07 z, l08 0, l09 1, l21 `zx0x`, l22 `4'bx`, l23 `2'bz`, l24 `6'bx` | x/z-extended to the literal's size, then zeros | STRICT_EQUAL each |
| widths | l10 +1, l11 64, l12 65, l13 msd x onto 65, l17 `8'b1x0x` onto 16 | clone | STRICT_EQUAL each |
| parameter | l14 `logic [7:0]` holding `4'b..`, l15 `[5:0]` holding 6 bits, l16 `[5:0]` holding 4 bits, l46 `logic signed [3:0]`, l47 parenthesized, l43 `P = R` | clone | STRICT_EQUAL except l43 (no change: the value is not the reuse site's) |
| package / `$unit` parameter | l25 `pk::P`, l26 `$unit` P | not equal on the base elsewhere | no change: gap |
| left side | l18 `logic signed`, l19 `integer`, l20 `bit [7:0]`, l39 packed struct, l40 a variable, l44 a declared wire | clone | STRICT_EQUAL each |
| override | l30 unsigned over a signed default, l31 two instances two overrides plus a default, l32 known override over an x/z default, l49 sized over sized, l50 sized over `0`, l52 sized over `4'd0` | clone per instance | STRICT_EQUAL each |
| override, unsized | l27 `'b1x0x` over a sized default | adjusted in place | abstains (unsz793), base bytes |
| override, signed | l29 `4'sb1x0x` over an unsigned default | other | abstains, base bytes |
| default unsized based | l28 `4'b1x0x` over `'b0000` | clone WITHOUT a typespec | BREAK (fixed, below) |
| reader | l33 concatenation, l34 operand, l35 port connection, l42 generate-for reader | other shapes | no change |
| two readers | l36 8 and 16, l37 8 and 8 | one clone each | STRICT_EQUAL |
| two readers, narrow first | l38 2 then 8 | clone of the full value | no change (ours cut the shared constant first): gap |
| generate | l41 instance in a generate-if | clone | STRICT_EQUAL |
| two modules, same parameter name | l48 | one clone each | STRICT_EQUAL |
| unsized default, no override | l45 `'bz1x` | in place | abstains, base bytes |
| override narrower than its type | l53 `5'b1x1z0` over `3'bz1x` onto 6 | `6'b01x1z0` | abstains ("parameter type wider 5": ours already cut the constant, the base): gap |

Coverage: of the 42 held-out cells where golden clones a widened x/z
constant, the verified law gives STRICT_EQUAL in 35 (both views: l05 to
l24, l30, l31, l32, l36, l37, l39, l40, l41, l44, l46, l47, l48, l49, l50,
l52); it does not fire on l25, l26, l33, l38, l43, l53 (and y01's child
u1, l53's shape) and abstains on l28 after the fix: the base's bytes on
all seven.  Golden takes no clone on l01 to l04 and l54 (octal, hex,
decimal literals: the binary-only clause, pair L/l22 `4'bx` against
L3/l54 `4'hx`), l34 (operand), l35 (port), l42 (generate-for reader).

THE BREAK, L/l28 (both views):

    module sub #(parameter Q = 'b0000) (output [7:0] a);
      assign a = Q;
    endmodule
    module top(output [7:0] o);
      sub #(.Q(4'b1x0x)) u(.a(o));
    endmodule

Golden clones `8'b00001x0x` onto the cont_assign, and its constant carries
no typespec.  The base already writes an int_typespec with a range [3:0]
on the parameter's constant (L2/l51, a known override, the same without the
law).  The clone copied it: keys above golden's AND the base's count:
ref_typespec under constant 1/2/3, range under int_typespec 0/2/3,
constant under range 12/14/16, int_typespec under ref_typespec 0/1/2
(golden / base / patched).

Fix § xzWidenUnszDefault793v (`R11V793_UNSZDEF_OFF`, src/ModuleEmit.cpp
at the law's site): the law abstains when the parameter's DECLARED default
is an unsized based literal (the declarator's initializer text begins with
the quote).  Pair L2/l49 (default `4'b0000`: fires, STRICT_EQUAL) against
L/l28 (default `'b0000`: abstains, the base's bytes); the two files differ
in that token only.  l50 (default `0`, unsized decimal) and l52 (`4'd0`)
still fire and are STRICT_EQUAL: the boundary is the based unsized
literal, which is where the base writes the typespec (l51).

The design-final drain (`xzWidenCloneDrain793`, UhdmExporter.cpp after
`castRhsCloneDrain176`): it walks only the entries the site recorded (the
parameter's constant, the cont_assign, the left side's width, and the value
and size at read time), skips an entry whose cont_assign's Rhs another
drain rebound, and runs inside `exportDesign`, before uhdm_main's
elaborator and before the save-time collection: it reads no object the
collection removed.

## 4. Law 2, ovUintAbove63Keeps64_793 (item 4)

Golden's rule, from UHDM's ExprEval (templates/ExprEval.cpp:6717-6760,
read, not changed): `$unsigned` of a negative reduced constant masks the
value to that constant's OWN `VpiSize` and writes a UINT of that size.
Surelog's unsized literal reduces at size 64, so `$unsigned(-3)` is
2^64-3 at size 64; a sized operand keeps its width.  The grid
tools/probe/v11u793repro/cases/W (33 cells, held out) shows it, the
default `parameter P = 32` unless named:

| Cell | Actual | Golden | Base | Implementer | Verified |
|---|---|---|---|---|---|
| w01 | `$unsigned(-8'sd3)` | UINT 253, size 8 | INT 253, size -1 | base | base |
| w02 | `unsigned'(-8'sd3)` | UINT 253, size 8 | UINT 4294967293, size 32 | UINT 2^64-3, size 64: BREAK | base |
| w03 / w05 / w17 | `-32'sd3` / `-16'sd3` / `-4'sd1` | at 32 / 16 / 4 bits | INT, size -1 | base | base |
| w04 | `-64'sd3` | UINT 2^64-3, size 64 | INT 0 | base | base |
| w06 / w07 | `-'sd3` / `-'d3` | UINT 2^64-3 | INT 4294967293 | base | base |
| w08 | positional `#($unsigned(-3))` | UINT 2^64-3, 64 | UINT 4294967293, 32 | golden | golden |
| w09 / w19 | `-3 - 1` / `-3 * 2` | 2^64-4 / 2^64-6 | INT 32-bit | base | base |
| w10 / w11 | onto `int` / `integer` | UINT 4294967293 | `-3` | base | base |
| w12 / w13 / w15 | `logic [7:0]`, `[7:0]`, `$signed(-3)` | equal on the base | | base | base |
| w14 | `-2147483648` | 2^64-2^31 | INT 2147483648 | base | base |
| w16 / w18 | `$unsigned(-1)` / default `-1` | 2^64-1 / 2^64-3 | 32-bit | golden | golden |
| w20 / w23 | `int'(-3)` / `unsigned'(byte'(-3))` | the call, not folded | a constant | w20 base; w23 UINT 2^64-3: BREAK | base |
| w21 / w22 | `$signed($unsigned(-3))` / `$unsigned($unsigned(-3))` | 64-bit folds | 32-bit | base | base |
| w24 | `-N`, N a localparam | UINT 4294967293, size 32 | INT, -1 | base | base |
| w25 / w27 / w28 | defparam / a default with no override / `-i - 1` in a generate-for | other folds | | base | base |
| w26 | through a second instance level | 2^64-3 at both | 32-bit | top level golden (gn 12 -> 6), child as base (u14's residue) | same |
| w29 / w30 / w31 / w32 | two parameters / read by a child localparam / an interface / in a generate-if | 2^64-n | 32-bit | golden | golden |
| k01 | `unsigned'(-3)` | UINT 2^64-3, 64 | 32-bit | golden | golden |

THE BREAK: the law's predicate took any negative signed operand of up to
64 bits and sign-extended it to 64, so on w02 and w23 it wrote a value and
a size golden does not write (golden: 253 at 8 bits, and an unfolded call).

Fix § uintUnsizedOperand793v (`R11V793_UNSZOPND_OFF`, src/ParamEmit.cpp
inside the law's operand reader): the law fires only when the operand is
built of unsized integer literals under unary and binary operators and
implicit conversions (golden's 64-bit reduction).  Pair W/k01
`unsigned'(-3)` (fires, STRICT_EQUAL) against W/w02 `unsigned'(-8'sd3)`
(abstains, the base's bytes); the files differ in the operand's size only.
Every case of the implementer (u01 to u13, the six head cases) keeps its
bytes.

Coverage: of the 18 W cells where golden writes 2^64-n at size 64 (w04,
w06, w07, w08, w09, w14, w16, w18, w19, w22, w26, w27, w28, w29, w30, w31,
w32, k01), the law converts 8 (w08, w16, w18, w29, w30, w31, w32, k01) and
moves w26's top level to golden; the others keep the base's bytes (other
paths of ours; gaps, named in CLAUSES).  w21 (`$signed($unsigned(-3))`,
golden INT -9223372036854775805) and w25 (defparam: golden keeps the
default 32) are other folds.

Law 615's fits-32 skip: every case of r11u615repro and v11u615repro is
byte for byte the base's (section 6).

Surelog bug (internal record, not filed), confirmed at its source: the
implementer's u01 gives golden `UINT:18446744073709551613`, `vpiSize:64`
for `$unsigned(-3)` (ExprEval.cpp:6750-6760 masks to the reduced constant's
size, 64 for Surelog's unsized literal).  IEEE 1800-2017 11.4.3 and 20.5:
`$unsigned` returns its operand's value at its operand's width; `-3` is a
32-bit integer, so the value is 4294967293 at 32 bits.  The same evaluator
gets the sized forms right (w01, w03, w05: the operand's width).

## 5. Law 3, unitBoundGenScope793 (item 5)

Grid tools/probe/v11u793repro/cases/M (28) and M2 (6), held out, both
views:

| Axis | Cells | Result |
|---|---|---|
| `$unit` localparam, unpacked `[D]` | m01 | converts |
| typed `int` `$unit` localparam, unpacked / packed | m02, m30 / m03, m29 | unpacked converts; packed equal on the base already |
| packed `[D:0]`, `[D-1:0]` | m05 / m04 | converts / equal on the base |
| unpacked `[D-1:0]`, `[0:D]` | m06 / m07 | equal on the base / converts |
| `parameter` keyword at `$unit` | m08 | converts |
| sized literal `4'd6` | m09 | converts |
| `bit [3:0]` typed | m10 | converts |
| packed and unpacked in one declaration | m12 | converts |
| net, two variables | m11, m13 | equal on the base |
| generate-for of 3 | m16 | converts (per iteration) |
| nested generate-for inside generate-if | m31, m32 | converts / equal on the base |
| for -> if, else branch, case generate, unnamed block | m17, m18, m19, m24 | equal on the base, unchanged |
| two instances of the module | m21 | equal, unchanged |
| a module parameter shadowing the `$unit` name | m22 | equal, unchanged (not a `$unit` bound) |
| package parameter `pk::F`, imported `F` | m14, m15, m33 | CMP_FAIL on the base, unchanged: another cause |
| program's generate block | m20 | CMP_FAIL, unchanged: gap |
| a block localparam of the `$unit` one, a function local, a struct member | m23, m27, m28 | CMP_FAIL, unchanged: gaps |
| typedef in the block | m25 | equal, unchanged |
| a module-body typed `int` bound | m34 | equal, unchanged |

No cell gains a key above golden's and the base's count (both views).
Coverage: 18 M/M2 cells differ from golden on the base; the law converts
11 (m01, m02, m05, m07, m08, m09, m10, m12, m16, m30, m31: every cell
whose bound is a bare `$unit` parameter in a generate block of a module).
The 7 left are other constructs: a package bound (m14, m15, m33), a
program's generate block (m20), a block localparam (m23), a function local
(m27), a struct member (m28).

Law 520's own probe cases and its verifier's: byte for byte (section 6).

## 6. Neighbours (item 6)

Every case directory under tests/probe and tools/probe of passes 407, 427,
432, 487, 491, 520, 532, 533, 586, 615, 671 and 779, implementer and
verifier (2988 cells, through the fence), base against verified, both
views, by md5 and exit status:

- 2968 cells: the base's bytes in both views (38 of them exit 3 on both
  binaries: slang rejections).  That includes every case of r11u520,
  v11u520, r11u615, v11u615 and v11u533 (UPB b10z_*, b1z_*, UP p_w*).
- 15 cells: the head conversions (section 8).
- 5 cells move in content without a gate row (tools/probe), each toward
  golden, no key above golden's and the base's count, both views:

| Cell | Law (by its switch) | Verdict base -> verified (default / elab) | Dump lines to golden | Objects g / p / n |
|---|---|---|---|---|
| v11u427 VE/ve17 | caXzParamWidenClone793 | CMP_FAIL -> STRICT_EQUAL / same | 36 -> 0 | 57 / 51 / 57 |
| v11u491 VO/vo12 | caXzParamWidenClone793 | CMP_FAIL -> STRICT_EQUAL / same | 8 -> 0 | 55 / 54 / 55 |
| v11u432 VD/vd03 | unitBoundGenScope793 | CMP_FAIL -> CMP_FAIL | 35 -> 17 | 109 / 105 / 107 |
| r11u671 ax/f04_chain_genblock | unitBoundGenScope793 | CMP_FAIL -> STRICT_NOTEQUAL fullname | 16 -> 12 | 55 / 53 / 54 |
| r11u671 ax/f05_chain_genfor3 | unitBoundGenScope793 | CMP_FAIL -> STRICT_NOTEQUAL fullname | 42 -> 30 | 120 / 114 / 117 |

vd03 and vo12 were not in the implementer's neighbour set (1059 cells).
f04 and f05 are the implementer's named residue (golden names the
reference `work@dut.g.v`; ours leaves it unnamed).

## 7. The master's cells (item 7)

The master's held-out cells (lc793/cases, read only, not copied here),
verified binary, golden / base / patched object totals, keys above golden's
and the base's count, both views:

| Cell | View | Verdict base -> verified | Dump lines to golden | Objects g / p / n | Above | Lost |
|---|---|---|---|---|---|---|
| y01 | default | CMP_FAIL -> CMP_FAIL | 246 -> 158 | 551 / 515 / 545 | 0 | 0 |
| y01 | elab | CMP_FAIL -> CMP_FAIL | 441 -> 379 | 569 / 527 / 561 | 0 | 0 |
| y02 | default | CMP_FAIL -> CMP_FAIL | 107 -> 59 | 449 / 440 / 444 | 0 | 0 |
| y02 | elab | CMP_FAIL -> CMP_FAIL | 694 -> 646 | 513 / 505 / 509 | 0 | 0 |
| y03 | default | CMP_FAIL, base bytes | 69 -> 69 | 112 / 112 / 112 | 0 | 0 |
| y03 | elab | base 139, verified 0, Surelog 139 | no golden | | | |

- y01: the law clones for P (8, 16), L (8), T (8) and the child under its
  default (6); the cut child values `BIN:1x` and `BIN:x1z0` under the
  override `5'b1x1z0` are the BASE's (the base's dump has them; the law
  abstains there, "parameter type wider 5", because ours already cut the
  shared constant below its 5-bit type).  Golden's `6'b01x1z0` there is a
  gap, residue L3/l53 (the same shape alone).
- y02: law 2 moves u0 (`$unsigned(-3)`) and u1 (`unsigned'(-5)`, `.R($unsigned(-2))`)
  to golden; u4 `$unsigned(-8'sd3)` (golden UINT 253 at size 8, ours INT
  253) is outside the law (sized operand: the verified law's boundary, W/k01
  against W/w02; the base's bytes there); u2's `.Q($unsigned(-1))` onto `int Q`
  (golden UINT 4294967295, ours `-1`) is the typed abstention, residue
  W/w10 and w11.  Law 3: `r [D]`, `s [D]` and the nested generate-for's `u [E]` move to
  golden (alone each converts: M/m01, M2/m30, M2/m31); the package bound `pk::F` (M2/m33,
  M/m14) is another cause, CMP_FAIL on the base.
- y03: default-view bytes identical (base, verified, and
  `R11U793_OFF=1`); elaborated view: base 139, verified 0,
  `R11U793_OFF=1` 139, Surelog 139.  The guard fires on `n` and `aa` only;
  the non-cyclic `holder #(bit) h` keeps the base's propagation: its
  holder/plain param_assigns in the elaborated database equal those of
  G/y03h_holder_only (a cell holding only that variable).

## Residues, ranked

1. W gaps of law 2 (golden 2^64-n, ours the base's 32-bit value): w04,
   w06, w07, w09, w14, w19, w22, w26's child (the implementer's u14), w27,
   w28; typed `int` / `integer` (w10, w11, golden UINT 4294967293).
2. L gaps of law 1 (golden clones, ours shares): l25 package, l26 `$unit`,
   l33 concatenation, l38 narrow reader first, l43 `P = R`, l53 and y01's
   u1 (override already cut), l28 (unsized based default, after the fix).
3. M gaps of law 3: m20 (program generate block), m23, m27, m28; package
   bounds m14, m15, m33 (another cause).
4. r11u671 ax/f04, f05: STRICT_NOTEQUAL fullname (the implementer's).

## What every cell of my grids shares, and the cell that flips it

- Law 1: a module-level parameter read by an output port's continuous
  assignment; flipped by l40 (a variable), l44 (a wire), l41 (an instance
  in a generate-if), l25/l26 (package, `$unit`), l31 (several instances),
  l48 (two modules).  One file each, one top.  The reader is `assign`
  everywhere (procedural: the implementer's b09, an abstention).
- Law 2: one child module with output port `o`; flipped by w31 (an
  interface, no port), w26 (two levels), w32 (a generate-if), w29 (two
  overridden parameters), w08 (positional), w25 (defparam).
- Law 3: a module named `dut` with no ports; flipped by m26 (ports and a
  continuous assignment), m21 (two instances), m20 (a program).
- Guard: a module-level variable without an initializer, except y03
  (`initial n = new`); flipped by g11 (an interface), g12 (a package),
  g16 (a program), g13/g14 (generate), g17 (a class property).

## 8. Gate and content scan (item 8)

Prediction, written before the gate (verified binary, stages probe,
surelog, uhdm2rtlil, svtests; the baselines are the pushed head's):

- probe: regressions=0; 15 conversions, exactly the head cases
  (v11u427repro VX vx01 vx07 vx09 vx10 vx16 vx17, v11u407repro VX/vx02,
  v11u487repro VV/vv08, r11u491repro OB/ob22, r11u432repro UD/ud06,
  v11u586repro AO b13_unsigned_not_d32 o08_unsigned_neg_d32, v11u532repro
  CA/c04_unsigned_m1, r11u586repro OV v46_unsigned_neg
  v71_unsigned_neg_def8); 96 fresh rows, all STRICT_EQUAL (the
  implementer's 42 under tests/probe/r11u793repro, my 54 under
  tests/probe/v11u793repro).
- surelog, uhdm2rtlil, svtests: regressions=0, no conversion, no change.
- Content scan against the control of the base: the 15 conversions and the
  96 fresh rows; no other row (probe rows outside the pass's cases, the
  suite rows) moves in content, apart from the known noise of a scan (probe
  t07, sv-tests tnoc RAW_STRICT_EQUAL).

Gate, verified binary (`tests/sweep.sh --corpus "probe surelog uhdm2rtlil
svtests"` through the sweep lock, law index current), exit 0:

| Stage | regressions= line |
|---|---|
| probe | regressions=0 conversions=15 changes=0 only-fresh=96 only-committed=0 |
| surelog | regressions=0 conversions=0 changes=0 only-fresh=0 only-committed=0 |
| uhdm2rtlil | regressions=0 conversions=0 changes=0 only-fresh=0 only-committed=0 |
| svtests | regressions=0 conversions=0 changes=0 (EQUAL=1950 of 2346, TIMEOUT=1) |

The 15 CONVERSION lines are exactly the predicted head cases; the 96 fresh
rows are the 42 + 54 cases of the two pass directories.  Movers equal the
prediction.

Content scan (`scripts/content_scan.sh` against the control sweep of the
base, comparator built against UHDM v1.96): 62006 pairs differ in bytes;
61893 STRICT_EQUAL, 2 RAW_STRICT_EQUAL (probe r11u123canon t07 and sv-tests
tnoc, the known noise), content moved: 111 = 96 ONLY_SWEEP (the fresh
cases) + the 15 conversions (9 STRICT_NOTEQUAL, 6 NOT_EQUAL against the
base's database, each now STRICT_EQUAL to golden).  No other probe row and
no surelog, uhdm2rtlil or sv-tests row moves in content: no uhdm2rtlil row
whose bytes moved, so no downstream verdict can move.

No independent second verifier; the implementer's gate and this gate both
exit 0.

## Landing check (master, land-change 1a)

The verifier's base was the head before passes 792, 791 and 789
landed. The verified patch was moved onto the head that holds
them: five source files merge without conflict; in
src/law/LawState.h the pass's state block and the blocks of
passes 792 and 789 were all appended at the file's end: all kept,
this pass's last. The landing check judges the moved form. On the
landing binary, against the landing binary of the head, both
modes:

- The 96 equal cases of this pass (implementer's and verifier's):
  the landing binary gives the verified binary's bytes on every
  one and all read STRICT_EQUAL in both modes; every run exits 0.
- Three held-out cells of the master, `landing/z01` to `z03` (the
  y01 to y03 of the verifier's item 8). z01 (x and z parameters
  read by continuous assignments of several widths, a child
  module under a default and under an override) and z02
  (`$unsigned` and `unsigned'` of negative overrides onto untyped,
  `int` and sized parameters; `$unit` bounds in a module body, a
  generate-if and a nested generate-for): both fail `uhdm-cmp`
  before and after and move toward golden (dump-line distance 190
  to 40 and 85 to 45 in the default mode, 229 to 53 and 126 to 88
  in the elaborated mode), no key above golden's and the head's
  count, none of golden's objects lost; what is left is named in
  the verifier's gaps (an overridden instance, a sized operand, a
  typed parameter, a package bound). z03 (generic classes that
  reach themselves, as module variables): the default mode gives
  the head's bytes; in the elaborated mode Surelog and the head's
  binary die of a segmentation fault and the landing binary exits
  0 (with `R11U793_ELABCYCLE_OFF=1` it dies again): no golden
  exists there, so the cell is no equality evidence.
- 118 further held-out cells of passes 745 to 789 and seven pair
  cells of pass 750: the control's bytes in both modes (one cell
  of pass 771 has no golden in the elaborated view, as before).

### The landing gate

One full gate on the landing binary: exit 0, no regression in any
stage. Probe: the 15 conversions of section 8, nothing else; the
pass's 96 cases are fresh and EQUAL. No row of the Surelog,
uhdm2rtlil, downstream and sv-tests stages changes status.

Content scan against the head's sweep: the 15 converted cases are
the only databases that move; no other probe case and no suite
database changes even in bytes.
