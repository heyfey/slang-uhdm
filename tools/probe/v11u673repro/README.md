# Pass 673, verifier (v11u673repro)

Base 74979d4c1 (Surelog and UHDM v1.96, uhdm2rtlil v0.71.4). The implementer's
tree (tools/probe/r11u673repro, tests/probe/r11u673repro) was verified in
place; its binary reproduced byte for byte (same md5 as the implementer's
final binary). LHS / `<` / golden = Surelog; RHS / `>` = ours. Equal cases:
`tests/probe/v11u673repro/cases/<grid>` (each with a `LAW` file, strictly
EQUAL in both modes on the verified binary); residues:
`tools/probe/v11u673repro/cases/<grid>`. Clauses: `CLAUSES` here (the
verifier's fixes and added pairs) and the implementer's
`tools/probe/r11u673repro/CLAUSES` (three lines restated, below).

## Verdict per law

| law | switch | verdict | what broke | fix (switch) |
|---|---|---|---|---|
| § unitStmtCallArgBinds673 | R11U673_UNITCALLARG_OFF | ACCEPT-WITH-FIX | a statement call in the body of a delay control (`#1 g(t, a);`, `#1 begin g(t, a); end`) or of a `wait` bound its arguments where golden and the base leave them bare: cells N b15, b22, b24, b25, b26 equal on the base, CMP_FAIL on the implementer's binary | § unitCallUnderDelayBare673v (R11V673_DELAYBODY_OFF): no binding when a delay-control or `wait` statement encloses the reference inside the subroutine |
| § formalPkdElemTopTwin673 | R11U673_FORMALELEMTOP_OFF | ACCEPT (clause restated) | nothing broke (W grid, both modes, no new key). Its first clause named "another subroutine's scalar formal made the twin": the predicate reads no scalar formal. The twin exists for every package typedef; a scalar formal only RELOCATES it (golden v01: the twin at the scalar formal's type token), and without one (master v02's `T`, implementer v02) the element binds the twin at the declaration, byte-different but dump-identical. Restated on the source: a PACKAGE typedef (twin) against a `$unit` typedef (none), pair r11u673 V/v01 against W/w01 | none |
| § typeOpOperation673 | R11U673_TYPEOP_OFF | ACCEPT-WITH-FIX | (a) a typedef declared over a NAME (`typedef n_t m_t`, `typedef n_t [1:0] w_t`, `typedef p::pt_t lt_t`, `typedef C c_t`): golden writes no operand, the law bound the typedef (one key above golden and the base); (b) a module typedef (or one the module imports) named in a generate block: golden's DEFINITION copy of the block has no operand, its elaborated copies have it; (c) a based literal `4'd3` fell to "no operand" (an operation of two type operators where golden folds: the master's t03 line 16, seven keys) | § typeOpNamedTypedef673v (R11V673_TYPEDEFNAME_OFF), § typeOpGenModTypedef673v (R11V673_GENTYPEDEF_OFF), § typeOpVectorLit673v (R11V673_VECLIT_OFF) |
| § typeOpEqualityFolds673 | R11U673_TYPEOPFOLD_OFF | ACCEPT-WITH-FIX | (a) the master's t01: `type(string) !== type(string)` folded where golden keeps the operation (Surelog's width of a string, chandle, event or class typespec is invalid, no fold; F f01-f05, g16); (b) FALSE VALUES: two unpacked types of one kind (arrays, unpacked structs) folded with slang's width 0 = 0, so `type(a3_t) == type(a4_t)` (int[3] / int[4]) wrote 1 where golden writes 0 (F f06, f08, g03, g05, g12, g13, g15) | § typeOpFoldSized673v (R11V673_FOLDSIZE_OFF): kind and signing match on a typespec golden cannot size: no fold; on a type neither integral nor floating: the law abstains (the base's objects); and the based literal's operand is 32 bits (§ typeOpVectorLit673v) |
| § rootArgBare673 | R11U673_ROOTARGBARE_OFF | ACCEPT | nothing (R grid: `$printtimescale($root)`, a generate-for of three, two instances of a module, an interface, a sum of two system calls; both modes) | none |

No law is rejected; no row is lost.

## The master's findings, settled

- **t01 (the break).** Golden folds eight of the nine equalities with the
  values our law wrote (logic/bit 0, signed/unsigned 0, two struct typedefs
  with the same members 1, a struct against itself 1, enum against its base
  `!=` 1, real/shortreal `===` 0, int/integer `!=` 1, `[3:0]`/`[0:3]` 1);
  line 14 `type(string) !== type(string)` is not folded: Surelog's
  foldTypeEquality compares widths only when kind and signing match, and
  ExprEval::size marks a string (and chandle, event, class: its default arm)
  invalid, which returns no constant. Fixed (§ typeOpFoldSized673v); the
  attack grid F found the worse half: matching unpacked kinds folded with a
  false value. t01 now STRICT_EQUAL in both modes.
- **t03.** The seven keys above golden and the base were line 16
  `type(4'd3) == type(logic [3:0])`: golden types a based literal (Surelog's
  paType_reference arm: a constant's const type; vpiDecConst a signed
  int_typespec, vpiHexConst / vpiBinConst an unsigned one) and folds 0; the
  law gave no operand. Fixed (§ typeOpVectorLit673v); idnew 7 -> 0, 83 -> 44
  dump lines (default), 122 -> 61 (elaborated). Left: line 14 `type(s.f)`
  (slang writes `s.f` as a scoped name: the law abstains, the base's ref_obj;
  golden an operation with no operand), and the function's `return 8'h0`
  constant typespec (on the base too).
- **t04.** The law stays out (bytes identical to the base): `var type(a)`,
  `localparam type LT = type(a)`, `typedef type(a)` are types, not operands.
  Golden's three lines: our logic_net `x` (declared `td_t x`, td_t =
  `type(a)`) carries vpiNetType 36 where golden has none, and the
  logic_typespec of `LT`'s default is parented at the type_parameter in
  golden and unparented in ours. Both on the base.
- **v01 / v03 / v02.** v01 nearer (16 -> 8 lines default) and strict-only:
  golden's twin of `p::S` sits at package q's scalar formal `S x` (6:37),
  ours at the declaration (2:11): the relocation of the twin by a scalar
  formal of a PACKAGE subroutine, not the law. v03: the law moves no dump
  line; its first divergence is the same relocation by the CLASS method's
  scalar formal `p::S x` (7:27), then packed formals over `n_t`
  (logic_typespec against golden's packed_array_typespec, on the base). v02
  converts by the law's one clause (a package typedef's element binds the
  twin); the second typedef `T` without a scalar-formal user binds the twin
  too, dump-identical to the definition object. The predicate reads the
  source (a package typedef, a formal of a subroutine outside that package),
  not the order of emission: restated in the implementer's CLAUSES.
- **unitStmtCallArgBinds673** attacked (N grid, 29 cells): a task, `fork`,
  a nested call, an assignment pattern, a typed pattern, a hierarchical
  name, a static function, named arguments, a block, a named block, an
  operation, a conditional, a cast, a system call, a labelled statement,
  `@(a) g(...)`, a call after a delayed statement, `forever`, two calls,
  `join_none` all bind as golden; a package subroutine with no import and
  the master's n04 controls stay equal. The delay-control and `wait` bodies
  broke and are fixed.
- **typeOpOperation673 places** (P grid): case expression, case items
  (several in one arm, nested case), `if`, `while`, `assert`, conditional
  operator, module function, class method, package function, interface
  instantiated twice, a module instantiated three times with two type
  arguments in and out of a generate block (p04 STRICT_EQUAL both modes),
  generate-for of three. Residues: p01 (continuous assignment, the
  implementer's named abstention t42), p08 (localparam initializer, t39), p10
  (a package function: golden stamps vpiInstance = the package on the fresh
  typespec, ours none; 94 -> 4 lines), p12 (generate-for with a typedef of
  the block: § typeOpGenModTypedef673v's abstention).
- **rootArgBare673**: R grid above; `$dumpvars(1, $root)` is rejected by
  slang (not a case).
- **FuncArrayFormalMember** (Surelog, testflags) converts by
  § formalPkdElemTopTwin673: `function automatic void f(input op_t [3:0] ops,
  output op_t [3:0] mops)` in a module that imports `P::*` in its header,
  op_t a package struct typedef: the module-subroutine, input/output, struct
  clause. Measured on the verified binary: CMP_EQUAL both modes.

## Grids (verified binary; cells STRICT_EQUAL default / elaborated)

| grid | axis | cells | equal | residues |
|---|---|---|---|---|
| F (folds) | the type kinds of an equality (keyword, typedef of string / chandle / event / class, unpacked arrays fixed, dynamic, queue, associative, unpacked struct / union, packed union / struct, signing, reg, time, shortreal, byte, integer, enum) | 41 | 20 / 20 | 23 (unpacked kinds: abstained, the base's bytes; f16 typedef over a name) |
| O (operand form) | what `type(...)` names, as a case condition | 21 | 18 / 18 | o02 (class name: abstains), o03 (typedef of typedef with dims: the named typedef's listing), o12 (`chandle`: abstains) |
| P (places) | where the operator stands | 12 | 8 / 8 | p01, p08, p10, p12 |
| H (generate) | the typedef's declaring scope and import against a generate block | 17 | 12 / 12 | h02, h07, h12 (a typedef of the generate block), h14 (parent differences of golden's typedef copies), h17 (import in the block) |
| L (literals) | literal forms in `type(...)`, alone and in equalities | 16 | 15 / 15 | l04 (`'1`) |
| N (unit calls) | statement kinds and argument forms in a `$unit` subroutine | 28 | 28 / 28 | none |
| R ($root) | system calls, places, instances | 5 | 5 / 5 | none (r02 rejected by slang) |
| W (formal twin) | subroutine kind and place, enum, input default, export | 6 | 4 / 4 | w05 (typedef of a packed array of the typedef), w07 (return type) (w02 rejected by slang) |
| M (the master's 13) | | 13 | 9 / 9 | t03, t04, v01, v03 |

Object identity (`idlist195`, `idnew.py`, golden / base / verified, both
modes) on every cell above and on the implementer's 112 cells: no FLAG (no
key above golden's and the base's count, no reached object beyond golden
above the base, no new unreached object). Every run exits 0.

What every cell shares, and the cell that flips it: one module `top` (P04,
R04, W03, W04 two or three instances); the operator in an `initial` (P03
`always_comb`, P05, P06 function, P07 class, P10 package, P11 interface);
`==` (F f20, f21 `!=`, f13 `===` in t01, `!==` in t01); keyword operands
(O, H typedefs, L literals); no generate (H, P03, P12, R04).

## The master's 13 cells (dump lines golden against ours; idnew)

| cell | base d / e | implementer d / e | verified d / e |
|---|---|---|---|
| n01 | CMP_FAIL / EQ | EQ / EQ | EQ / EQ |
| n02 | CMP_FAIL / CMP_FAIL | EQ / EQ | EQ / EQ |
| n03 | CMP_FAIL / EQ | EQ / EQ | EQ / EQ |
| n04 | EQ / EQ | EQ / EQ | EQ / EQ |
| r01 | CMP_FAIL / CMP_FAIL | EQ / EQ | EQ / EQ |
| t01 | CMP_FAIL 178 / 338 | CMP_FAIL 33 / 62, idnew 1 | EQ / EQ |
| t02 | CMP_FAIL / CMP_FAIL | EQ / EQ | EQ / EQ |
| t03 | CMP_FAIL 215 / 334 | CMP_FAIL 83 / 122, idnew 7 | CMP_FAIL 44 / 61, idnew 0 |
| t04 | CMP_FAIL 3 / 3 | same bytes | same bytes |
| t05 | CMP_FAIL / CMP_FAIL | EQ / EQ | EQ / EQ |
| v01 | STRICT_NOTEQUAL 16 / 182 | STRICT_NOTEQUAL 8 / 174 | STRICT_NOTEQUAL 8 / 174 |
| v02 | STRICT_NOTEQUAL / STRICT_NOTEQUAL | EQ / EQ | EQ / EQ |
| v03 | CMP_FAIL 303 / 311 | 303 / 311 | 303 / 311 |

(EQ = STRICT_EQUAL.)

## Switch-off identity

On 268 cells (the implementer's 112, the verifier's grids, the master's 13),
both modes: with `R11U673_OFF=1` the verified binary writes the pristine
binary's bytes (0 differ); with `R11V673_OFF=1` it writes the implementer's
binary's bytes (0 differ). Cells each switch moves against all laws on
(default mode): UNITCALLARG 57, FORMALELEMTOP 29, TYPEOP 123, TYPEOPFOLD 76,
ROOTARGBARE 7; the verifier's TYPEDEFNAME 7, GENTYPEDEF 8, VECLIT 14,
FOLDSIZE 27, DELAYBODY 5.

## Predicted movers (written before the gate)

- probe: v11u408 VT/vt02 CONVERSION (the implementer's); the new cases of
  r11u673repro and v11u673repro read EQUAL.
- surelog: TypeOperatorExpr default and testflags CMP_NOTEQUAL -> EQUAL;
  FuncArrayFormalMember testflags STRICT_NOTEQUAL -> EQUAL (measured on the
  verified binary with a filtered run).
- uhdm2rtlil: void_func_call_in_case_arm default and testflags
  CMP_NOTEQUAL -> EQUAL (measured).
- sv-tests: chapter-6/6.23--type_op_compare.sv and chapter-20/20.14--coverage.sv
  DIFFERENT -> EQUAL (measured with a filtered run; the generated tests were
  grepped through scripts/fence.py: `type(` appears in these two and in
  6.23--type_op.sv, EQUAL before and after; `$root` in 20.14 only).
- No other mover; regressions=0 in every stage.

## Gate

One gate on the frozen verified binary, every stage but the downstream one
(`tests/sweep.sh --corpus "probe surelog uhdm2rtlil svtests"`), exit 0:

| Stage | Line |
|---|---|
| probe | regressions=0 conversions=1 changes=0 only-fresh=210 (v11u408 VT/vt02; the 210 new cases EQUAL) |
| surelog | regressions=0 conversions=3 (TypeOperatorExpr default, testflags; FuncArrayFormalMember testflags) |
| uhdm2rtlil | regressions=0 conversions=2 (void_func_call_in_case_arm default, testflags) |
| svtests | regressions=0 conversions=2 (6.23--type_op_compare, 20.14--coverage); EQUAL=1791 of 2346 |

The movers are the predicted ones, no other. Golden cache: 7673 of 7675
runs served.

## Content scan (against the control of the base)

`scripts/content_scan.sh` over the gate and the control sweep of the base:
438 pairs moved in content, 210 of them ONLY_SWEEP (the new cases), 4
RAW_STRICT_EQUAL; 228 rows read not equal, read through `scripts/fence.py`:

- probe, 21 rows: vt02 (the conversion); 17 rows EQUAL in golden before and
  after (r11u155 FN, v11u155 FN, r11u162 dfn, r11u236 E/e11, v11u152 KP/KY),
  where the pristine and the verified binary both read STRICT_EQUAL against
  golden; v11u236 C/c03, v11u304 VN vn38, vn39 open, the same distance to
  golden before and after (120, 244, 186 dump lines).
- surelog 13 and uhdm2rtlil 38 rows: the five predicted conversions; every
  other one (the UVM rows MiniAmiq, Scoreboard, SeqDriver, SimpleUVM,
  ApbSlave, the ibex rows and prim_lfsr_perm) is STRICT_EQUAL
  (`uhdm-strictcmp --canon-fullname 2`) between the gate's database and the
  pristine binary run in this checkout: the control was swept from another
  checkout, and these rows embed the checkout's path.
- svtests 156 rows (UVM-including tests of chapters 16 and 18, uvm and
  generated): a sample of 20 run by the pristine binary in this checkout is
  STRICT_EQUAL to the gate's database in all 20: path only.

No row moved by content outside the predicted conversions.

## Landing check (master, land-change 1a)

The verified patch on the head after pass 670 with pass 672 applied
(the two passes share one landing gate), landing binary against the
binary of that state: 13 held-out cells (`landing/`) and the first
pair of every clause table, 33 cells, both modes. Every run exits 0
and no cell is further from golden. Default mode: 24 convert to
STRICT_EQUAL, 5 stay equal, 4 stay open. With -elabuhdm: 20 convert,
9 stay equal, 4 stay open. No cell holds a key above golden's and the
base's count, none a new object without a parent; reached objects
beyond golden over all cells 318 to 48.

### The landing gate

One full gate for pass 672 and this pass together (both verified
before it started), on the binary of both patches, exit 0,
regressions=0 on all five stages. The rows of this pass, as the
verifier's gate predicted them: Surelog TypeOperatorExpr in both
modes and FuncArrayFormalMember in testflags mode; uhdm2rtlil
void_func_call_in_case_arm in both modes; sv-tests
chapter-6/6.23--type_op_compare and chapter-20/20.14--coverage; probe
one conversion (v11u408repro VT/vt02) and 210 new cases, all equal.
Downstream: no row of this pass. Content scan against the control
sweep: 20 probe cases of passes 152, 155, 162, 236 and 304 move in a
full name, as the verifier's scan read them (17 equal to golden
before and after; c03, vn38 and vn39 open at the same distance); no
open suite row moved besides the converted ones.
