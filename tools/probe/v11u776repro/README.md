# Pass 776, verifier (v11u776repro): ACCEPT-WITH-FIX for both laws

Direction everywhere: LHS, `-`, golden = Surelog v1.96; RHS, `+` = ours. Base: the pushed head of
`dev/slang-v12.2-surelog-v1.96-uhdm-v1.96-uhdm2rtlil-v0.71.4` (passes 769, 771, 772, 773 landed), base
binary = the landing build of that head. The implementer's patch was moved onto this base by the master (no
conflict, `src/TaskFuncEmit.cpp` only); the moved tree was built and checked against the implementer's own
source hunk before any edit (identical).

| law | verdict | what changed |
|---|---|---|
| § pkgBodyReturnDefaultTs776 | ACCEPT-WITH-FIX | two fixes: the callee must be declared before the caller (§ pkgRetCalleeDeclaredFirst776v), an unbased unsized `'0` / `'1` default is not typed (§ tickZeroOneDefaultReplaced776v) |
| § parenCallReadsAsCall776 | ACCEPT-WITH-FIX | the `'0` / `'1` fix covers it too (a parenthesized call, elaborated view) |

The source change of the verifier is in `OmitDefaultScan607` in src/TaskFuncEmit.cpp: one member and two
switches beside the implementer's (`curSub776`, `declOrder776`, `tick01776`), one line in the package-return
visit (`curSub776 = &sub`), the declaration-order test after the implementer's own-package test, and the
`'0` / `'1` test in the loop that records an omitted default. No other site.

## 1. The implementer's numbers, reproduced on the moved tree

- Nine probe conversions (parse view, the probe stage's): r10buvm8repro v21_s1, v21_s2, v5b8; r11u300repro
  RX/h02_onedefault; v11u300repro VB/vb18_default_used; v11u477repro VP/vp05, VP/vp08; v11u504repro
  VK/k35_default_used, VN/n13_positional_default: CMP_FAIL on the base, STRICT_EQUAL on the pass binary and on
  the verified binary. In the elaborated view all nine are STRICT_EQUAL on the base already and stay so (the
  bytes change in order only: same objects by kind, name, line and parent).
- The 62 cases of tests/probe/r11u776repro: parse 31 CMP_FAIL to STRICT_EQUAL, 31 unchanged; elaborated
  6 CMP_FAIL to STRICT_EQUAL (d42, d43, e01, e07, p03, p06), 56 STRICT_EQUAL on both (25 of them change in
  order only). Nothing moves away from golden.
- Residues tools/probe/r11u776repro (10 cells): as the README says, except H/h08 (below).
- Switch identity, 564 cell-modes (the nine, the 62, the 10 residues, the verifier's grids, y01, y02; both
  views): `R11U776_OFF=1` gives the base's bytes on 564 of 564; `R11V776_OFF=1` gives the moved pass binary's
  bytes on 564 of 564. Each switch alone touches only its own cells: `R11U776_PKGRETDEFAULT_OFF` differs from
  the base only on the parenthesized cells (P, L, VP/vp05); `R11U776_PARENCALL_OFF` differs from the base only on
  package-return cells (VP/vp08 needs both laws); `R11V776_DECLORDER_OFF` only on O and S/s06;
  `R11V776_TICK01_OFF` only on H/h08, V/v04, V/v05, L/l23.
- Exit status: our binary, `uhdm-dump`, `uhdm-cmp` and the strict comparator on every cell-mode: binary 0 and
  dump 0 on all 564; the comparators answer equal or not-equal (no crash).

## 2. Breaks found

### 2.1 A callee declared after the caller (§ pkgRetCalleeDeclaredFirst776v, `R11V776_DECLORDER_OFF`)

The package compiles its functions in declaration order: a reduced return reaches only a function compiled
before the caller. On the moved pass binary:

| cell (uncalled package, module `assign z = a`) | golden | base | pass | verified |
|---|---|---|---|---|
| O/o02 `f; c` | typed | bare (CMP_FAIL) | typed (EQUAL) | typed (EQUAL) |
| O/o01 `c; f` | bare | bare (EQUAL) | typed (CMP_FAIL) | bare (EQUAL) |
| O/o04 `c; f`, `return p::f(x)` | bare | EQUAL | CMP_FAIL | EQUAL |
| O/o06 `c; f`, c called from an initial | bare | EQUAL | CMP_FAIL | EQUAL |
| O/o05 `f; c; g`, `return f(x) + g(x)` | f typed, g bare | CMP_FAIL | f and g typed | EQUAL |
| O/o07 package q before p | typed | CMP_FAIL | EQUAL | EQUAL |
| O/o03 package q after p | bare | CMP_FAIL | adds the type | base bytes |
| O/o08 q in an include before p | typed | CMP_FAIL | EQUAL | EQUAL |
| O/o09 q in an include after p | bare | CMP_FAIL | adds the type | base bytes |
| E/e02a `c` calls itself | typed | CMP_FAIL | EQUAL | EQUAL |
| E/e02b `c` calls `d` declared after it | bare | EQUAL | EQUAL | EQUAL |
| T/t01 two files `q.sv p.sv` (RUN beside it) | typed | bare | typed | bare (abstains) |
| T/t01 two files `p.sv q.sv` | bare | bare | typed | bare |

Fix: under the package-return scan, a callee other than the caller itself is reached only when slang's
`isBeforeInCompilationUnit(callee, caller)` is true; a callee in another compilation unit abstains (named
abstention T/t01, measured by hand, not a probe case: a probe case is one `dut.sv`).

Gap this leaves: the moved pass binary turned S/s06 (`c; f`, c called from a continuous assignment,
tools/probe/v11u776repro/cases/CS) EQUAL by accident: golden types it there through the evaluated body of a
continuous call (607's d10 abstention, not this law). The verified binary gives the base's bytes there.

### 2.2 An unbased unsized `'0` / `'1` default (§ tickZeroOneDefaultReplaced776v, `R11V776_TICK01_OFF`)

Surelog's evaluator does not type an unbased unsized `'0` or `'1` default in place: it replaces it with a sized
copy (decompile `11111111`) and types the copy. In the elaborated view the original constant stays in the
database (under `weaklyReferenced`) and golden leaves it bare. The pass typed the original: an object neither
golden nor the base has. Measured: H/h08 (elab: typed `ref_typespec` under constants golden 1, base 1, pass 2),
V/v04 `int y = '1`, V/v05 `logic [7:0] y = '0`, and L/l23 (a parenthesized call in a module, elab: golden 1,
base 0, pass 2). `'x` and `'z` are typed in place, in both views (W/w04, W/w05 STRICT_EQUAL). Fix: the two laws
of this pass (a package return, an unwrapped parenthesized call) do not record a `'0` / `'1` default; a bare
call of § omittedDefaultTs607 keeps its bytes (its own elab surplus on L/l24 is the base's, unchanged).
Cost: H/h08 and W/w03 in the parse view go back to the base's bytes (they were not equal either way: golden's
typed constant is the sized copy, pass 601's ground).

## 3. The attack grid (held out: written from the construct's axes before reading the implementer's cells)

Grids under tools/probe/v11u776repro (residues) and tests/probe/v11u776repro (92 STRICT_EQUAL cases with LAW
files). Every cell in both views, base / pass / verified against golden. Two templates: the package called
from a continuous assignment (`assign z = p::c(a)`, the "called" grid) and the same package with no call
(`assign z = a`, the "uncalled" grid); the module grids L for law 2.

| axis | cells | golden | verified |
|---|---|---|---|
| where the return stands (uncalled) | R r00 plain, r01 two returns, r02 a second return, r09 after an assignment, r10 after a declaration with a call initializer, r13 after an assignment to the name | typed (r10: only the returned call) | STRICT_EQUAL |
| | R r03 for, r04 case item, r05 named block, r06 assignment to the name, r07 while, r08 repeat, r11 forever, r12 do-while | bare | STRICT_EQUAL (base bytes) |
| | R r20 void `return;`, r21 void call statement, r22 both | bare | STRICT_EQUAL |
| the same, called from a continuous assignment | CR r03, r05, r06, r08, r11, r12 | typed (the evaluated body) | base bytes: residue, outside the law |
| scope of the caller | S s02 interface, s03 program, s04 static method of a package class | bare | STRICT_EQUAL |
| | S s05 package never named, s06 callee after, s07 / s07b scoped / unscoped own package, s09 imported by the module, s12 non-ANSI ports, s13 a chain of two | typed (s06 bare) | STRICT_EQUAL |
| | S s01 `$unit`, s10 module function calling a package function (both called from a continuous assignment) | typed (evaluated body) | base bytes: residue |
| the call's position in the returned expression | E e01 twice, e02 recursive, e04 system function argument, e05 nested `f(f(x), 1)`, e06 both arms of a conditional, e07 `(f(x) + 1)`, e08 `((f(x)))`, e09 `signed'`, e10 `16'`, e11 `$bits`, e12 unary minus, e13 concatenation, e14 product, e15 shift right, e16 shift by a formal, e17 index, e18 logical, e20 also called from the module, e21 cross package two defaults, e23 one callee from two packages | typed | STRICT_EQUAL |
| | E e03 a method on a class handle | bare | STRICT_EQUAL |
| | E e22 `import q::*` inside p and `q::f` | typed in AllPackages and TopPackages | TopPackages only: toward golden, residue |
| the argument list | K k01 two left out, k03 `f()`, k05 middle given | typed | typed; residues for other reasons (golden folds `return x` into a struct_var; k05: the base's typed actual `6`) |
| | K k02 last by name, k04 all given, k06 empty slot, k07 all named | bare (k02: placeholder) | base bytes |
| the default's form (clean template W) | sized, `'x`, `'z`, `8'bx`, unsized into int, string, real, time, shortreal, bit, byte, `32'h10` | typed | STRICT_EQUAL |
| | `-1`, `1 + 2` | bare (an operation) | STRICT_EQUAL |
| | `'0`, `'1` (logic and int) | the replaced sized copy | base bytes (fix 2.2) |
| | unsized `3` into `logic [7:0]`, `16'hffff` into `logic [7:0]` | typed, resized | typed, size differs (pass 601's ground) |
| the default's form (template V: typedef, enum name, struct pattern, class `null`, parameter expression, formal name, cast) | V | typed where a literal; bare otherwise | no object golden lacks; cells not equal for the template's own declarations |
| declaration order | O, E/e02a, E/e02b, T/t01 | section 2.1 | section 2.1 |
| generate and instances | G g01 package return called in a generate-for, g02 two instances, g03 unsized default under a generate-if | typed | STRICT_EQUAL (g03: size, pass 601) |
| law 2 (module) | L l01 `((f(a))) + 1`, l02 `(f(a) + 1)`, l03 `int'`, l04 port connection, l05 localparam, l07 concatenation operand, l08 argument of another call, l11 net declaration, l13 `signed'`, l14 `32'`, l15 parameter, l16 generate-for, l17 generate-if, l19 two instances, l20 sized default in a generate-for, l22 a package function | typed | STRICT_EQUAL |
| | L l09 always_comb, l10 variable initializer, l12 every actual given | bare | STRICT_EQUAL |
| | L l06 generate case item | typed | bare: residue (the scan does not reach a case item) |
| | L l18 `(f(.x(a)))` named | INT:0 placeholder | base bytes (607's named-call residue) |
| | L l21 unsized default under a generate-if | typed, sized | typed, size differs (601) |
| | L l23 `'1` parenthesized; l24, l25 `'1` bare (607's own) | sized copy | l23 base bytes (fix 2.2) |

What all cells share and how it was flipped: one package or module per cell (O/o07, E/e21, E/e23 two
packages, T/t01 two files); the callee before the caller (flipped by O); the call by position (K, L/l18); one
instance (G/g02, L/l19); no generate (G, L/l16, l17, l20, l21); the formal `int` (W, V); a function with a
return value (R/r20 to r22); the caller uncalled or called from a continuous assignment (both grids, and O/o06
an initial).

Coverage, parse view, uncalled package-return cells where golden types an omitted default (implementer's D, E,
H, M and the verifier's R, S, E, G, O, W): the verified binary reproduces it in every cell but the import
abstentions (H/h06, H/h07, E/e22 AllPackages copy), the two-unit abstention (T/t01) and the `'0` / `'1`
replacements (W/w02, w03, w09, w20, H/h08).

Object identity (`idlist195`, key kind, name, line, parent kind and name; both views): no cell of any grid has
a key above both golden's and the base's count, except K/k05 (parse) whose count reads one above: the line of
each typed constant shows the verified binary adds golden's (`4`, line 2) and keeps the base's own typed
actual `6` (line 3); no new object by place. Typed `ref_typespec` objects under constants, golden / base /
verified, are in the grid tables of the verifier's scratch; none above golden's count except K/k05 above.

`--parent 3`: on the 307 cell-modes where `uhdm-cmp` reads equal on the base, the strict comparator's
`--parent 3` result against golden is the same for the base and the verified binary on all 307.

## 4. The master's held-out cells

- y01 (parse): golden types 6 constants under the default listing, the base 4, the verified binary the same 6
  as golden (q::g's `b = 3` and `c = 8'd5`, reached by `return t + q::g(x)` at the top level of h3; f's `b = 7`
  is typed on the base already by `P = f(1)`). Not equal for other objects. Elaborated: unchanged (golden's
  list on both).
- y02 (parse): golden types q::n's `4'hA` and `1`, q::r's `1.5`, q::s's `"x"`, q::n's `4'h3` actual and the
  module's three `4`; the verified binary adds the four defaults golden types (through a1's
  `return q::n(x)`, a4's `return q::r(x) + ...`, a5's `return q::s(x)` and the parenthesized
  `(q::n(d))`), and keeps the base's own typed `2.0` actual (line 28, the base's). Elaborated: unchanged.
  The verified binary equals the pass binary on both.

## 5. Neighbour passes at this scan (item 3)

The probe directories r11u607repro, v11u607repro, r11u660repro, v11u660repro, r11u546repro, v11u546repro,
r11u614repro, v11u614repro, tests and tools, 1056 cases, both views, base against verified: 1052 identical, two
rejected by slang on both, two moved, both in tools/probe (evidence, not gate rows) and both toward golden:
r11u614repro L/l03_pos_omit (a package function `return (f(e) == 0)`: parse CMP_FAIL to STRICT_EQUAL) and
v11u660repro X/x05_cast_omit (`int'(f(1))`: golden's typed default added, the base's own typed constant kept).

## 6. Residues, ranked by reach

1. The evaluated body of a continuous call (CR/*, CS/s06, S/s01, S/s10 and 607's d10, d22): golden types a
   default reached anywhere in the body of a function a continuous assignment calls; 607's ground.
2. The `'0` / `'1` replacement (W/w02, w03, w09, w20, H/h08, L/l23): golden types a sized copy, pass 601's.
3. The import abstention (H/h06, H/h07, E/e22): golden types the importing package's copy.
4. A callee in another compilation unit (T/t01).
5. A generate case item (L/l06).
6. Named calls and empty slots (D/d11, D/d30, D/d48, K/k02, K/k06, K/k07, L/l18): 607's placeholder.

## 7. Gate (every stage but downstream, on the frozen verified binary)

Prediction written before the gate: probe regressions=0, conversions=9 (the nine of section 1), only-fresh =
62 (r11u776repro) + 92 (v11u776repro) = 154; surelog, uhdm2rtlil, svtests: regressions=0, no mover. Content
scan against the head's control sweep: the nine and the 154 new cases, nothing else.

Gate (`tests/sweep.sh --corpus "probe surelog uhdm2rtlil svtests"` through the sweep lock, on the frozen
verified binary, after the law index): exit 0.

| stage | regressions | conversions | changes | other |
|---|---|---|---|---|
| probe | 0 | 9 | 0 | only-fresh=154 (62 + 92, all EQUAL), only-committed=0 |
| surelog (both modes) | 0 | 0 | 0 | |
| uhdm2rtlil (both modes) | 0 | 0 | 0 | |
| svtests | 0 | 0 | 0 | sv-tests EQUAL=1931 of 2346 |

The nine CONVERSION lines are exactly the nine of section 1. Movers = prediction.

Content scan (scripts/content_scan.sh, the strict comparator built against UHDM v1.96, against the head's
control sweep): 60801 pairs differ in bytes; 60636 STRICT_EQUAL; content moved in 163: the nine conversions
(NOT_EQUAL against the control, EQUAL against golden in the gate) and the 154 new cases (ONLY_SWEEP); the two
RAW_STRICT_EQUAL pairs are the probe case t07 and the sv-tests tnoc row, as in every scan. No other row: no
Surelog-suite database differs in bytes from the control (SimpleUVM, SeqDriver, MiniAmiq, ApbSlave,
Scoreboard, BuildUVMPkg in both modes byte-identical; Scoreboard testflags is rejected by slang on both), the
21 sv-tests UVM pairs that differ in bytes read STRICT_EQUAL, and the one uhdm2rtlil pair
(typeparam_default_twin_inst) reads STRICT_EQUAL: rerun from its own directory, the base and the verified
binary write the same bytes as the control there. No uhdm2rtlil row's content moved, so no downstream verdict
can move.

## 8. Slips

- One removal of Surelog's own `slpp_all` output directories under the verifier's scratch was written inside a
  compound command (the two-file measurement), against the brief's form for removals.
- To rerun the uhdm2rtlil row above from its own directory, one shell changed into the main checkout's corpus
  directory (read only; the outputs went to the verifier's scratch).
- Census (item 6): tools/probe/r11u776repro/census.tsv names probe directories and probe cases only, no suite
  row and no machine path; its README section 0 says how it was made. The implementer's prediction file named
  68 new cases; the count is 62.

## Landing check (master, land-change 1a)

The verified patch applies on the pushed head without conflict
(the verifier's base is that head); src/TaskFuncEmit.cpp's change
equals the verifier's tree line for line. On the landing binary,
against the landing binary of the head, both modes, every run of
our binary exits 0:

- The 154 equal cases of this pass (62 of the implementer, 92 of
  the verifier): the landing binary gives the verified binary's
  bytes on every one and all read STRICT_EQUAL in both modes.
- Two held-out cells of the master, `landing/z01` and `z02`
  (package functions returning calls that leave defaults out in
  several statement forms; defaults of a typedef, a real and a
  string formal, parenthesized calls in a module instantiated
  twice and in a generate loop): both stay not equal at other
  objects and move nearer golden in the parse view (order-free
  distance 23 to 11 and 117 to 101), no key below the head's count
  and none above golden's. In the elaborated view their distance
  to golden is unchanged; the bytes differ from the head's in the
  order of objects alone.
- 78 further held-out cells of passes 745 to 773 and seven pair
  cells of pass 750: the control's bytes in both modes.

### The landing gate

The full gate on the landing binary exits 0 with no regression in
any stage: probe (9 conversions, the nine predicted cases; the 154
cases of this pass fresh and EQUAL), surelog, uhdm2rtlil,
downstream and svtests without a mover. Content scan against the
head's sweep: content moved in the nine converted cases and the
154 fresh ones and nowhere else; 29 open sv-tests rows are
byte-identical but for the sweep's work-directory path.
