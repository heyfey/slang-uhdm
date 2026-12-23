# Pass 809, verifier: the reduced port actual of an elaborated child

Verdict: **ACCEPT-WITH-FIX** for all three laws of the implementer
(§ hcBareBoundPaClone809, § hcConstShiftFolds809,
§ udpConcatLvalueInside809), with four switched fixes of this verifier:
§ hcCloneNamedTsAbstains809v, § hcShiftZeroInConcatAbstains809v,
§ hcShiftCondAbstains809v, § udpConcatArrayAbstains809v. Each fix is an
abstention: where it acts, the verified binary writes the base's bytes.

Base: a4a50cf79c (passes 803, 805 and 806 beyond the implementer's base
3e0c19a73e). Direction everywhere: golden (Surelog v2.3) first, ours
second. Cells are judged by object keys (idlist23: kind, name, line:col,
parent kind and name; golden / base / patched), by the strict comparator
with and without `--parent 1`, and by uhdm-cmp, in both views (the parse
view and `-elabuhdm` / `--elabuhdm`).

## 1. The merge and the moved code of pass 804

- The moved patch is the implementer's line for line (`+`/`-` lines of
  r11u809.patch and r11u809.rebased.patch identical; `git diff HEAD` of
  the source equals the rebased patch).
- src/ParamEmit.cpp: the 187 removed lines against the body of
  `lshiftFoldSize804`, leading blanks dropped: identical but for (i) the
  member's header and comment, (ii) `return sz804(top);` in place of the
  old site's `if (auto w804 = sz804(scv); ...`, (iii) one added guard
  `if (!passigns) return std::nullopt;` before the loop over the
  param_assigns. The old site's `passigns` is `s.MakeParam_assignVec()`
  (never null), so (iii) cannot fire there; every identifier of the body
  is a local of the body, a parameter of the member (`body`, `passigns`,
  `top`) or a member function, so nothing binds to another object than
  before. Passes 805 and 806 changed src/ParamEmit.cpp elsewhere; the
  merged file holds their hunks whole (the diff against the base is the
  two hunks of the move only).
- Every cell of passes 804 and v804 (tests/probe and tools/probe, 323
  cells, both views): with `R11U809_OFF=1` the bytes of the base binary,
  with the 804 switches on and with each of `R11U804_LSHIFTWIDTH_OFF`,
  `R11V804_OWNOVERRIDE_OFF`, `R11V804_PARAMOPERAND_OFF`,
  `R11V804_SIGNING_OFF` set on both binaries: 3230 comparisons, all equal,
  every exit status 0, on the rebased binary and on the verified one. With
  the pass on, one cell moves: tools/probe/v11u804repro/cases/X/x12_port_actual
  (CMP_FAIL to STRICT_EQUAL in both views, the port-actual site the 804
  verifier named).

## 2. Reproduction (rebased binary, the implementer's cells)

The 38 cases, the 6 residues, r11u307repro NG/g05_concat_first and both
targets (their dut.sv), both views, base against rebased:

- 31 of the 38 cases go CMP_FAIL or STRICT_NOTEQUAL to STRICT_EQUAL in
  both views; 7 are byte-identical and STRICT_EQUAL (b08, c02, c06, e02,
  e04, e07, and c13 moves with both STRICT_EQUAL: the bound's parent).
- g05_concat_first: STRICT_NOTEQUAL line to STRICT_EQUAL, both views.
- shift_fold_port_actual: CMP_FAIL to STRICT_EQUAL, both views.
- shift_selfdet_concat: CMP_FAIL in both, 164 to 106 dump lines (parse
  view), 23 to 22 keys above golden, 16 to 6 golden keys missing.
- Residues b01, b06, c07, d01, d12 byte-identical; t02 moves (law 3).
- `R11U809_OFF=1`: the base's bytes in all 47 cells, both views. Each
  switch alone takes back its own law (one switch set gives the base's
  bytes on the cells of that law alone and the pass's bytes on the cells
  of the others; d10, f01 and the targets mix two laws).
- Exit status 0 of both binaries on every cell.

## 3. Attack grid (verifier's, held out: tools/probe/v11u809repro and tests/probe/v11u809repro)

Template (K, S): `leaf #(parameter W = 4) (input [W-1:0] i, output
[W-1:0] o)` instantiated as `leaf #(.W(4)) u(<actual>, o)` in `mid
#(parameter P = 2)`, which `top` instantiates as `mid #(.P(3)) m` (named
override on purpose: `#(4)` positional with two terminals is udp-shaped).
U: `m (input [1:0] i, output o)` under `top`. Axes varied, with the cell
that flips each:

| axis | cells |
|---|---|
| parameter form (bound) | ranged k01, typed logic k02, defparam k03, operation right side k04, localparam k05, package import k06, package scoped k07, int k24, unsized based k25, no override k26, enum k22/k30/k31/k32, typedef logic k28, packed struct k29, typedef int z08/z12, package typedef z09, int localparam z07/z13 |
| bound form | `P-1` k08, `[P +: 4]` k09, `[0 +: P]` k10, both bounds k11, nested bit-select k27 |
| selected object | variable k12, struct member k14, array element k15 |
| where the select stands | `?:` arm k13, concatenation k12, `\|` everywhere else, whole k32/z12/z13 |
| connection and port | named k16, output k17, inout k18, child in a child k19, one child under three parents with different overrides k20, generate-for instance k21, interface instance k23 |
| shift operator and operands | `<<<` signed s01, hex left s39, 32-bit left s19, typed left s28, typed amount s26, unsized based amount s27, literal amount s14, x amount s15, negative amount s29, negative signed left s40, amount 0 z01/z02/z11 |
| shift parent | `&` s02, `^` s03, `==` s04, `<` s33, `\|\|` s34, `-` s31, `*` s32, `?:` condition s05/z05/z06, arm under a parameter condition s30, unary `~` s08/s09, cast s10, call s11, shift amount s07, replication s06, two shifts s36, a net left operand s37 |
| concatenation (self-determined) | overflow s16, fit s17, unsized left s20, generate-for amount g = 0..2 s21, named s25, shift first s38, amount 0 z03/z10, amount 1 z04 |
| udp shape, element kind | variable u01, bit-select u02, hierarchical name u03, constant first u04, call u05, unary u06, struct member u07, parameter u08, nested operation u18, unsized literal u19, parameter index u20, literal last u21, part-select with literal u22, a concatenation of nets u25 |
| udp shape, terminals and kinds | three u09/u10, one u11, interface u12/u13, program u14/u15, a real primitive u16, a gate u17, a generate block u23, an instance array u24 |

What every cell still shares: one file, the child's ports declared ANSI,
`.W(4)` on the K/S child, a module (not a package or interface) parent,
the parse view's `-nobuiltin`. Not varied: `.*` and `.name` connections
(no expression to act on).

Results, verified binary (judge = golden; base = pristine):

- 114 cells (K 32, S 35, U 25, Z 13, T 8, n01) plus the master's y01, y02.
- STRICT_EQUAL in both views and moved by the pass: 63 (K 16, S 24, U 10,
  Z 6, T 7). STRICT_EQUAL and byte-identical to the base: 15 (the law
  abstains, golden agrees). These 78 cells are tests/probe/v11u809repro.
- Residues (tools/probe/v11u809repro/cases/R, 36): byte-identical to the
  base in 32, toward golden in 4 (k08: the elaborated view now
  STRICT_EQUAL; s21: the folds of g = 1, 2; u05: the definition view's
  ref_module; n01: the ref_module). Every exit status 0 (our binary,
  uhdm-dump, both comparators), both views.
- Breaks found on the rebased binary and fixed (below): 4 classes, 12
  cells (9 named-type bounds, z03, z10, u24) plus the neighbour
  r11u185verify UD/u04_inst_array.
- y01: base CMP_FAIL / verified CMP_FAIL, 514 to 284 dump lines (parse
  view; 1674 to 1220 in the elaborated one); keys above golden 44 to 16
  (parse) and 64 to 8 (elaborated), golden keys missing 26 to 2 and 32 to
  8, none above golden's and the base's count. What is left is one
  object per instance `a`, `b`: u1's actual `{1'b1 << P, 2'b01, 4'd3 <<
  1}`, a concatenation whose every element reduces (golden: one constant
  at 7:31 on port `m`; ours keeps the concatenation, the law abstains),
  and golden's second elaborated `port m` of u1 that goes with it.
  Residue 1 below. u0 (part-select bound, `1'b1 << P` arm, `8'd1 << S`),
  u2 (the instance array, `8'b1 <<< 2`) equal golden by keys in both
  instances.
- y02: base CMP_FAIL / verified STRICT_EQUAL in both views (347 and 341
  objects); keys toward golden only (golden missing 20 to 0 and 24 to 4).

Coverage. § hcBareBoundPaClone809: golden clones (or folds) the bound in
31 cells of the grid; the law reproduces 18 (k01-k05, k11-k13, k16-k20,
k24-k26, z07, z13: every bare bound of a builtin-typed parameter outside
a generate scope, whole or nested, any port direction, named or
positional, under one, two and three parents); not k08 (a parameter
inside `P-1`), k14, k15 (a struct member, an array element), k23 (an
interface), and the 9 named-type cells (fix 1). Golden keeps the
reference for a package parameter (k06, k07), an indexed part-select
(k09, k10), a bit-select (k27) and a generate-for instance (k21): the law
does not act there. § hcConstShiftFolds809: golden folds the shift alone
in 28 cells; the law reproduces 28. Golden folds more (the whole actual or
an enclosing operation) in s05, z05, z06 (a conditional's condition), s08
(`~`), s11 (a call), s36 (two shifts under `\|`), n01/t02/y01 u1 (a
concatenation of constants): the law abstains with the base's bytes in
every one (no half-folded tree). Golden folds in s20, s29, s40, and at
amount 0 in a concatenation: abstentions. § udpConcatLvalueInside809:
golden lists the ref_module in 11 cells of the grid with a non-lvalue
element (u04, u05, u06, u09, u12, u14, u18, u19, u21, u22, u23: a
constant first or last, a call, a unary or nested operation, an unsized
literal, three terminals, an interface, a program, a generate block); the
law reproduces all 11 (u05: the definition view; its elaborated call is a
residue); it keeps the udp shape in the 10 cells whose elements are all
net_lvalues (a variable, a bit-select, a hierarchical name, a struct
member, a parameter name, a part-select, nets, in a module, an interface,
a program: golden agrees), one terminal stays a module instance (u11), a
real primitive and a gate are untouched (u16, u17: byte-identical), and the
instance array abstains (fix 4).

The rows of § lshiftSizedOperandWidth804's table at this site (cases T,
`e[3:0] | (<left> << P)`): golden's size in a port actual follows the
table row by row: a sized literal (a05, s14: w0 + s), an unsized literal
(c09: 64), a cast `4'(1)` (t01), a concatenation of constants (t02), a sum
of sized literals (t03), a parameter with a sized initializer (c08, t05),
an `int` parameter (t06: 32 + s), a parameter read from a parameter (t08),
w0 + s past 64 (t07, `60'd1 << 10`: 64): all STRICT_EQUAL. The table's
abstentions abstain here too: an untyped parameter of an unsized based
literal (t04, `Q = 'd1`: the base's bytes) and an overridden left
parameter (d12).

## 4. Fixes

1. **§ hcCloneNamedTsAbstains809v** (`R11V809_NAMEDTS_OFF`,
   src/ModuleEmit.cpp `hcBoundCloneDrain809`). On the rebased binary every
   bare bound whose parameter has a NAMED type (k22 enum localparam, k28
   typedef logic, k29 packed struct, k30/k31 enum parameter, k32 enum
   whole, z08/z12 `typedef int w_t`, z09 a package typedef) got a clone
   whose typespec copy golden does not write: golden's copy has no
   vpiInstance and names its members' ref_typespecs in the instance
   (`work@top.m.s_t.a`); ours copied the definition's typespec
   (vpiInstance `work@mid`, `work@mid.s_t.a`). z07 / z13 (`int`) against
   z08 / z12 (`typedef int`): golden clones in all four, ours equal on the
   int pair, a wrong typespec copy on the typedef pair. The law abstains
   when the param_assign constant's typespec has an Instance or a name:
   the base's bytes in all 9 cells.
2. **§ hcShiftZeroInConcatAbstains809v** (`R11V809_SHIFT0CAT_OFF`). A shift
   BY ZERO inside a concatenation (z03 `{b, 3'd1 << P}` with P = 0, z10
   `3'd1 << 0`, s21 the iteration g = 0 of a generate-for): golden writes
   the left operand's constant (5:23-5:27, no parent), the law wrote it at
   the shift's span parented at the concatenation, and in the elaborated
   view z03 and z10 held a second copy of the child's port `i` with its
   HighConn (6 keys above golden's and the base's count). The law
   abstains: the base's bytes in z03, z10; s21 keeps its folds for g = 1,
   2 (STRICT_NOTEQUAL endcol at the g = 0 operand, as the base had in
   the elaborated view). Against z04 (P = 1): STRICT_EQUAL, unchanged.
3. **§ hcShiftCondAbstains809v** (`R11V809_SHIFTCOND_OFF`). A shift that is
   a conditional's condition: golden reduces the whole conditional to its
   selected arm (s05: the part-select `e[3:0]`). The rebased binary did
   not fold there either (byte-identical on all cells with and without
   this switch); the abstention is written so the clause is the code's and
   not an accident of the size table.
4. **§ udpConcatArrayAbstains809v** (`R11V809_UDPARRAY_OFF`,
   src/EmitHelpers.h `udpShapedInstanceSyntax`). An INSTANCE ARRAY whose
   first terminal is a concatenation with a non-lvalue element: golden
   lists the module_array with the concatenation on its first port, the
   definition-view module_array listing (§ modArrUdpShapedNoDefListing662's
   path) wrote that port with an element of the concatenation on it
   (tools/probe/r11u185verify/cases/UD/u04_inst_array: port 9:24 holding
   `w1`, ref_obj `A` at 9:24 and 9:17, 4 keys above golden's and the
   base's count) or dropped it (u24). Abstain: the base's shape (no
   listing), the base's bytes.

Switch identity (verified binary, 199 cells: the implementer's 47, the
verifier's 116 with y01, y02, the 36 moved neighbours; both views):
the four verifier switches set together give the implementer's (rebased)
bytes on every cell; `R11U809_OFF=1` gives the base's bytes on every cell;
the 323 cells of passes 804 and v804 as in section 1.

## 5. Objects the pass writes that golden lacks

0 after the fixes, with three named readings where a key stands above
golden's and the base's count without being an object the pass writes:
t02, n01-shaped targets (shift_selfdet_concat, y01's u1),
v11u632 landing/s03_string_in_concat and u05: law 3 now writes the
definition view's ref_module and its port exactly as golden does, while
the elaborated HighConn keeps the base's operation tree (golden folds the
concatenation, or inlines the call, there): the same keys stand once in
the definition view (golden's) and once in the elaborated one (the
base's, unchanged), so the multiset count reads above both.

## 6. Neighbours

Searched: the probe directories of passes 155, 171, 176, 200, 307, 629,
632, 662, 804 and their verifiers (tests/probe and tools/probe), and a grep
of every dut.sv under tests/probe and tools/probe for an instance line
with a shift, a concatenation first actual or an identifier part-select
bound: 2346 cells (1712 tests/probe, 634 tools/probe; 56 of the
tools/probe cells are multi-file cases the cell runner cannot run, one
reads SURELOG_FAIL: pe_r02_nested_concat).

- tests/probe, base against verified, both views: one cell moves,
  r11u307repro NG/g05_concat_first (the conversion).
- tools/probe: 37 cells moved on the rebased binary; on the verified one
  36 move (r11u185verify UD/u04_inst_array is the base's bytes again, fix
  4), every one toward golden by keys:
  30 now STRICT_EQUAL in both views (r11u629 BL/pow_iu_bare,
  BL/pow_none_bare; EC/ec06; G/g03_top_both_bare, G/g05_positional_param;
  HC/h04; r11u632 H/h04, h06, h08, h10; v11u662 IV/n_prmsel, IV/prmsel;
  v11u629 landing/b01; v11u632 landing/g09, r01, s01, s02, s09; LC/r01;
  NP/p03; psb/x06; v11u171 Q/c07, Q/c12; S/s17; UD/u06; UL/l05; VG/vg05;
  W/w17, W/w18; xg/x01; v11u804 X/x12), 6 nearer (landing/s03 the
  definition-view reading of section 5; r11u176 UD/u3, UD/u7; r11u153verify
  xg/x02_modarr_bound_ps; r11u185verify X/x06_udp_genfold_positional),
  with golden keys missing / keys above golden (base to verified, parse
  view): u3 14/3 to 2/0, u7 31/13 to 12/7, x02 9/2 to 3/0, x06 13/21 to
  7/15, s03 11/4 to 1/2.

## 7. Rows

Prediction (written before the gate, verified binary): probe
`regressions=0`, conversions 1 (r11u307repro NG/g05_concat_first
STRICT_NOTEQUAL to EQUAL), only-fresh 116 (the implementer's 38, these
78), nothing else; surelog `regressions=0 conversions=0`; uhdm2rtlil
`regressions=0 conversions=2` (shift_fold_port_actual default and
testflags); sv-tests `regressions=0 conversions=0`. Content scan:
shift_selfdet_concat (both modes, toward golden: its ref_module), the
converted rows and the new cases; no other row.

Gate (verified binary, md5 a3276d9cd84cc0d0e1ef923ea4fa77dd, `--corpus
"probe surelog uhdm2rtlil svtests"`): exit 0.

| stage | line | against the prediction |
|---|---|---|
| probe | `regressions=0 conversions=1 changes=0 only-fresh=116 only-committed=0` | as predicted (g05_concat_first STRICT_NOTEQUAL to EQUAL) |
| surelog | `regressions=0 conversions=0 changes=0 only-fresh=0 only-committed=0` | as predicted |
| uhdm2rtlil | `regressions=0 conversions=2 changes=0 only-fresh=0 only-committed=0` | as predicted (shift_fold_port_actual default and testflags CMP_NOTEQUAL to CMP_EQUAL) |
| sv-tests | `regressions=0 conversions=0 changes=0` | as predicted (EQUAL 1952 of 2346; the one TIMEOUT, uvm_tb_build_ss_tb, is the baseline's) |

The surelog and uhdm2rtlil stages were queued as a run of their own
before the gate; with a landing gate and three jobs ahead in the sweep
lock that run was withdrawn before it started and the gate took its
place in line (the same stages, one lock hold instead of two).

Content scan against the control sweep of the base (strict comparator
built against UHDM v2.3): 70768 pairs differ in bytes, 70645 STRICT_EQUAL,
content moved in 121:

| rows | reading |
|---|---|
| 116 ONLY_SWEEP | the new probe cases (38 of the implementer, 78 of this verifier) |
| probe r11u307repro NG/g05_concat_first | the conversion |
| uhdm2rtlil shift_fold_port_actual default, testflags | the conversions |
| uhdm2rtlil shift_selfdet_concat default, testflags | open, moved toward golden: the definition view's ref_module `u` with both ports, exactly golden's objects; the elaborated HighConn keeps the base's concatenation (golden: BIN:00, vpiSize 2, at 13:10-13:27); dump lines 164 to 106, golden keys missing 10 to 3 (parse view) and 16 to 6 (elaborated); the keys above golden's count are the definition view's copy of objects the elaborated tree held in the base (section 5); no object that neither golden nor the base has |
| probe r11u123canon arms/t07_nested_struct_dag16, sv-tests tnoc | RAW_STRICT_EQUAL, the known noise of every scan |

No other row moved. A downstream verdict can move only on
shift_selfdet_concat (default, testflags): its database bytes moved while
its verdict stays not equal.

## Residues (ranked by what a next pass could take)

1. A concatenation whose every element reduces (shift_selfdet_concat's
   port, t02, n01, y01's u1): golden folds it whole to a BIN constant of
   the concatenation's width at its span (`{1'b1 << P, 1'b0}`, P = 8:
   BIN:00, vpiSize 2, 13:10-13:27, parent the port). The first difference
   left in shift_selfdet_concat; minimal source n01.
2. A parameter inside a bound operation (k08 `e[P-1:0]`): golden clones
   the parameter reference there too.
3. Named-type parameters (fix 1): golden's clone carries a copy of the
   instance's elaborated typespec.
4. Golden folds more around a shift: a conditional with a constant
   condition (s05, z05, z06), `~` (s08), a call (s11), two shifts (s36).
5. Shift forms the 804 table does not size: unsized left in a
   concatenation (s20), negative left or count (s29, s40), amount 0 in a
   concatenation (z03, z10).
6. Bounds under a struct member or an array element (k14, k15), an
   interface instance (k23, d01).
7. An instance array with a concatenation first terminal (u24,
   r11u185verify u04): the module_array listing of that port.

## Surelog bugs

None found. (Golden's elaborated view holds a second `port` object of
the child when its HighConn folds to a constant, shift_selfdet_concat
port `in`; Surelog's own output, reproduced by nothing here.)

## Landing check (master, land-change 1a)

The verified patch applied on the head after pass 808 landed (the six
merged sources hold exactly the verifier's change; every other file
equal to the verifier's tree); the tree's build is the landing binary.
Base binary: that head's build.

- The pass's own 158 single-file cells (the 116 gate cases of both
  directories and 42 residue cells), each in four views (parse and
  elaborated, with and without `--single-unit`): the 116 gate cases
  STRICT_EQUAL in every view (94 from not equal in the parse view, 95 in
  the elaborated one). 33 cells that reach STRICT_EQUAL show more
  differing dump lines than the base in one view (31 in the elaborated
  view, k01 and k02 in the parse view): as line multisets each dump
  equals golden's, the difference is the order in which the dump lists
  the typespecs. No cell is further from golden than the base.
- 154 held-out cells of earlier landings and of this one, parse and
  elaborated view: 152 keep the base's bytes. `landing/z01` (folded
  shifts and concatenations in the port actuals of a parameterized child,
  two instances and an instance array) moves from 514 to 284 differing
  dump lines in the parse view and from 1674 to 1220 in the elaborated
  one. `landing/z02` (concatenations as first actual of two modules, of a
  module whose first port is an output, and a primitive) reads
  STRICT_EQUAL in both views. Two older held-out cells have no golden in
  the elaborated view (Surelog v2.3 dies of a segmentation fault on
  them).
- By object keys (kind, name, line and column, parent kind), over all
  cells and views: no object of golden's lost. Three residue cells (R
  t02 and n01, a concatenation whose every element reduces; U u05, a
  call inside the concatenation) show keys above golden's and the base's
  count, as the verifier names above: the definition view's ref_module
  now holds golden's objects for the actual, and the instance's HighConn
  keeps the base's unreduced tree where golden holds one folded constant
  or a folded call, so the actual's operation, its constants and its
  reference are counted once in each place (t02: 2 against golden's 1
  and the base's 1). All three stand nearer to golden (t02: 89 to 31
  differing dump lines).

### The landing gate

The full sweep (five stages) on the landing binary, exit 0:

    probe       regressions=0 conversions=1 changes=0 only-fresh=116 only-committed=0
    surelog     regressions=0 conversions=0 changes=0 only-fresh=0 only-committed=0
    uhdm2rtlil  regressions=0 conversions=2 changes=0 only-fresh=0 only-committed=0
    downstream  regressions=0
    svtests     regressions=0 conversions=0 changes=0

The conversions: shift_fold_port_actual in both modes and r11u307repro NG
g05_concat_first. The 116 fresh probe cases read EQUAL. Downstream,
shift_fold_port_actual moves from EQUIVALENT to IDENTICAL.

Content scan against the head's control sweep: content moved in 121
pairs: the 116 fresh cases, the 3 conversions and the open row
shift_selfdet_concat in both modes, which moves toward golden (336 to 322
and 286 to 272 dump lines that differ as multisets). One more row has
other bytes and reads strictly equal to its control database:
BasicOh in both modes (not equal, its cause in Surelog). There the cloned
bounds of § hcBareBoundPaClone809 change the parent of 28 constants to the
param_assign, as golden has it (2933 to 2877 and 3016 to 2158 differing
dump lines).
