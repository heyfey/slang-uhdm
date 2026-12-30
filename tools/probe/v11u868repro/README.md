# Pass 868, verifier (v11u868repro): ACCEPT-WITH-FIX

Base: the pushed head d2dcb9e7da (every pass up to 866). The implementer's
patch (written on 092da8b50b plus pass 865) moved onto it by the master with
`git apply -3`, no conflict marker. Direction everywhere: LHS, `-`, golden =
Surelog v2.3; RHS, `+` = ours. Cells are run in both views (the definition
view and `--elabuhdm`) with the accept options of `scripts/verify_golden.py`.
Binaries: the base's build (pristine), the moved patch's build (rebased), the
verified build (verified).

## Verdict per law

| law | verdict | site | written twice? |
|---|---|---|---|
| § modArrBoundBitsTypeFolds868 | ACCEPT-WITH-FIX | the bound of an instance array: emitModuleArray range and size form, emitDefGenStmts' generate-block listing range and size form | was: four save/set/restore texts with three tests of the home; now ONE guard (ArrBoundBits868v) with one home walk; the fold itself is defGenHdrBitsTypeFolds742's arm (one text) |
| § enumMemberSelFold868 | ACCEPT (writer merged) | emitContAssigns, a constant select of an enum member | the writer is now the arm of modParamSelFold520's writer (one block, two base kinds); the predicate stays its own (520 reads a parameter's declared range, this law slang's value of the select) |
| § keptCallOpArgReduces868 | ACCEPT-WITH-FIX | a call's argument loop (ExprEmit), after the parameter-actual fold | no: the second arm of "an actual of a kept call is reduced" (the parameter arm writes a name's value, this arm an operation's); both share `elabParamArgFold` |
| § selLhsLitOpReducerEnc868 | ACCEPT (predicate merged) | emitContAssigns, after selLhsOpFoldFresh269 | was: a second text of sizedFoldOverflowKeeps807; now pass 807's predicate is ONE lambda (`sizedOvfKeeps807`) both sites call. The encoder is caFoldEnc27 for both a whole and a select Lhs (the whole Lhs adds the adjust to the Lhs width: O pairs `_p` / `_s`). selLhsOpFoldFresh269 stays the writer where the reduced width is the Lhs width (its fold sized to the Lhs is then the reducer's own encoding); this law takes every other literal operation and skips when 269 fired, so no cell is written by both |

## The deaths (item a)

The size form's cast `arr.getParentScope()->asSymbol().as<InstanceBodySymbol>()`
stood inside modArrSizeFormSymbolic531's conjunction, whose clause
`arr.getParentScope()->asSymbol().kind == SymbolKind::InstanceBody` is
evaluated first: no array in a generate block reaches it (531 abstains
there). Cells, exit status of pristine / rebased / verified, both views:
A/a01 (generate-if, size form), a02 (generate loop), a03 (nested begin), a06
(case generate), a07 (child's generate block), a09 (interface array in a
generate block), a04 / a12 (interface's generate block, if and loop), a05
(interface body), a10 (top), a08 / a11 (range form): every run exit 0. The
guard (ArrBoundBits868v) now takes the scope and walks it; no cast of an
unchecked kind is left.

## What I changed (all in the pass's functions)

1. ArrBoundBits868v (ModuleEmit.cpp, before emitModuleArray): the four sites
   construct one guard; it saves, sets and restores `genHdrBits742()`.
   Byte-identical to the implementer's on every cell (2466 neighbour cells and
   the implementer's 64, both views) except where the two fixes below act.
2. § ifaceArrBoundBitsFolds868v (`R11V868_IFACEARR_OFF`): the implementer's
   "an array inside an interface abstains" was narrower than golden: golden
   folds `$bits(pkg::st_t)` at an interface array in an interface's generate
   block (A/a04 size form, A/a11 range form, both views; pair a33, the same
   source with `module` for `interface`). The abstention is gone; with the
   switch set the guard abstains in an interface as before.
3. § bitsTypeNameScope868v (`R11V868_BITSNAME_OFF`): the implementer's law
   wrote a constant where golden and the base keep the call: a module typedef
   in a generate block's array (A/a24 size, a31 range), a type imported into
   the module (a29), a class-scoped type `$bits(C::t5)` (a21), and with fix 2
   an interface's own typedef (a13). Golden resolves an unqualified type name
   in a generate block's listing in the block, not in the module (a22 / a23:
   the same array at the module top folds), and never a class scope (a28: a
   `$unit` typedef of the same width folds). The guard abstains on such a
   bound. Gap: a typedef declared inside the generate block (a27: golden
   folds, ours keeps, base bytes).
4. § keptOpArgOwnSize868v (`R11V868_KEPTSIZE_OFF`, ExprEmit.cpp): the
   implementer's reduced actual came out size 32 for `f(6/3)`, `f(2**1)`,
   `f(7%4)` on an `integer` formal (golden INT size 64, K/k03 k04 k07): slang
   types those actuals `logic signed[31:0]` (the trace prints it), so the
   formal-width re-stamp (`intFormal` reads the actual's type) re-sized them.
   The law's constant now carries a flag that keeps the re-stamp off when the
   FORMAL's declared type is an integer type. k01 `f(2-4)` (type `integer`)
   was right before and stays.
5. The one text of sizedFoldOverflowKeeps807 (no law, no switch): pass
   807's predicate moved unchanged into a lambda above the loop of
   emitContAssigns; its site calls it, and § selLhsLitOpReducerEnc868 calls
   it in place of the implementer's `ovf868`. Pass 807's and 814's probe
   directories (253 cells) and every neighbour cell are byte-identical. Where
   the two texts differed (the second text abstained on every parameter
   operand and on every operand it could not encode, and walked no cast,
   concatenation or replication): O/o27 `y[3:0] = P + 8'b00000001` with a
   fitting `localparam logic [7:0] P = 8'b00000001` now folds (golden folds:
   STRICT_EQUAL), its overflowing twin o26 keeps (golden keeps). This is the
   one cell where `R11V868_OFF=1` does not give the implementer's bytes.
6. § enumMemberSelFold868's writer moved into modParamSelFold520's (one
   block, the enum arm first): byte-identical everywhere.

## Switch-off identity

- `R11U868_OFF=1`: verified = pristine bytes on 245 cells x 2 views (the
  implementer's 64 and my 181): 490 SAME.
- the four law switches set together: 490 SAME.
- `R11V868_OFF=1`: verified = rebased bytes on the same 490 except
  O/o27_param_fit_s (both views): the merged predicate (5. above).
- verified against rebased on the 2466 cells of passes 864, 866, 742, 531,
  309, 146, 303, 269, 520, 579, 653, 726, 807, 865, 858 (tests/probe and
  tools/probe, implementer's and verifier's) and the pass's cells: identical
  except the 10 fix cells (a04 a11 a21 a24 a29 a31 k03 k04 k07 o27).
- rebased against pristine on those 2466 cells: 72 differ, all pass 269's:
  the 3 gate conversions (v11u269repro VO o09 o32 o41) and 33 cells of
  tools/probe (r11u269repro S/s05, v11u269repro VO o02..o74, VS vs03..vs16):
  every one of the 33 reads CMP_FAIL / STRICT_NOTEQUAL on the base and
  STRICT_EQUAL on rebased and verified, both views (toward golden).

## Reproduction of the implementer's grid

Every one of the 50 cases under tests/probe/r11u868repro reads STRICT_EQUAL in
both views on rebased and verified; the residues as named (b20 STRICT_NOTEQUAL
fullname in the definition view, d30 actual, the others CMP_FAIL with the base's
bytes). 0 exit status other than 0.

## Item (a): `$bits(<data type>)` at a bound, site x golden / base / verified

(R grid, `pkg::st_t` 6 bits; "call" = sys_func_call kept, "6" = UINT:6.)

| site | golden | base | verified | law |
|---|---|---|---|---|
| net packed range r01 | call | call | call | (none: golden keeps) |
| variable packed range r02 | call | call | call | (none) |
| port range r04 | call | call | call | (none) |
| genvar loop bound r11 | 6 | 6 | 6 | defGenHdrBitsTypeFolds742 |
| continuous assignment Rhs r16 | 6 | 6 | 6 | (base) |
| parameter's range r05 | 6 | call | call | gap (next pass) |
| typedef's range r06 | 6 | call | call | gap |
| struct member's range r07 | 6 | call | call | gap |
| delay r10 | 6 | none | none | gap |
| case-generate item r12 | 6 | call | call | gap |
| gate array r08 / r14 | 6 | none (no range written) | none | gap |
| UDP array r09 | slang rejects without --nobuiltin flags; not measured |  |  |  |
| module array range r13 / size a10 | 6 | call | 6 | § modArrBoundBitsTypeFolds868 |
| interface array in a module a09 / in an interface's generate block a04 a11 | 6 | call | 6 | § modArrBoundBitsTypeFolds868, § ifaceArrBoundBitsFolds868v |

So golden does NOT fold at every range bound (a net, a variable and a port
keep the call): the rule is not "the bound of a range" through one function
of ours. It folds at the instance array's dimension (compileInstantiation's
compileRanges), a parameter's, a typedef's and a member's range, a delay and
a case item: those five are other emitters' gaps, left to the next pass.

## Item (b): law 2, select form x base kind x site

| cell | form | base kind | site | golden | base | verified | law |
|---|---|---|---|---|---|---|---|
| S s01 / E e01 e02 | bit | enum member (1, 7, 8 bits) | cont assign | 1'b fold, end col 1 | bit_select | fold | enumMemberSelFold868 |
| E e03 / e19 / e30 | bit / part 32 / part 64 | 64- and 70-bit enum | cont assign | fold | bit_select | fold (next difference: K1's implied value over 64 bits, the base's) | enumMemberSelFold868 |
| E e29 | part, 65-bit result | 70-bit enum | cont assign | fold | part_select | part_select | abstains (gap) |
| E e05 | bit | signed enum | cont assign | fold | bit_select | fold (next: K0's value INT:-3, the base's) | enumMemberSelFold868 |
| E e07 | bit, out of range | enum | cont assign | 1'b0 unlocated | bit_select | bit_select | abstains (gap) |
| E e22 | reversed part | enum | cont assign | fold | part_select | part_select | abstains (gap) |
| E e08 e09 e28 | bit, index a parameter / localparam / override | enum | cont assign | fold | select | fold | enumMemberSelFold868 |
| E e16 | bit | module parameter | cont assign | fold at the value's column | fold | fold | modParamSelFold520 |
| E e17 | bit | enum-typed parameter | cont assign | fold at the parameter's value | bit_select | bit_select | gap of 520 (excludes enum types) |
| S s17 | bit | `pkg::M` | cont assign | located fold | select | select | abstains |
| S s10 / E e15 | bit | imported / `$unit` enum | cont assign | fold | select | fold | enumMemberSelFold868 |
| E e10 e11 e12 | under `~`, in a concatenation, a ternary arm | enum | cont assign | definition's cell | same | same | none |
| E e13 | bit | enum | port actual | fold | bit_select | bit_select | gap (another site) |
| S s08 | bit | enum | net declaration assignment | fold, net re-parented | select | select | abstains |
| S s18 / E e23 | bit | enum | generate scope | fold | select | select | abstains (another emitter) |
| E e14 | bit | enum | always block | select | select | select | none |
| S s23 | bit | enum | interface | fold | select | select | abstains |

The enum member is a second base kind of 520's reduce: the same constant
(BIN, `1'b` decompile for a bit, bare bits for a part), placed at the VALUE
object's column plus one (a parameter's value is located, an enum_const's
value is not: line 0, column 0, end column 1). The writer is one block now.

## Item (b): law 3

What decides that golden keeps the call is the base's keep/run decision
(evalFunc's failure: `f(-2)` reads `a[-2]`, out of range), not this law. The
law fires on every call OURS keeps: K/k13 k14 (a two-argument function golden
does not keep: it writes the function's body expression) is a cell where the
law reduces an actual of a call golden does not have (named residue; the
keep/run decision is the next pass's). Clauses: `callArgDepth == 1` (k16
nested: abstains), `inParamInit && !paramInitDef && !paramInitPkg` (k27
package parameter: abstains; the definition listing keeps the operation, as
golden), `~` (k08: abstains, golden INT:-2 at the `~`). Coverage on my grid:
golden reduces the actual in 17 cells, the law in 12 (k01-k07, k18, k19,
k21, k25, k28 STRICT_EQUAL; k15 named: reduced without the stamp).

## Item (b): law 4, plain against select Lhs (O grid)

Every operator: the select Lhs's constant is the reducer's own encoding
(caFoldEnc27's type and size); the whole Lhs's is the same type re-sized to
the Lhs width (o06 `6|3`: UINT:7 size 8 plain, size 64 select; o21 `33'd1 +
33'd1`: INT:2 size 8 plain, size 33 select; o08 `2&&1`: size 1 select). One
encoder, the adjust is the difference. Converted by the law: o01-o06, o08,
o09, o16, o17, o19, o21, o22, o24, o27 (with 5.), o30 (both views). Gaps:
comparisons o10-o12, `~` o13, a reduction o14, a 65-bit sum o23, an enum
operand o29 (golden folds, the law abstains).

## Item (g): the bound constants of a fresh part-select Lhs

Under `--parent 1`, the cells that read STRICT_EQUAL without it and differ
in the parent: this pass's D d23 d28 d31 d35 d39 (both views) and B b20
(elaborated), my O grid's 16 select-Lhs cells (both views), pass 269's
tools/probe residues 32 of 33 (both views). The left and right bound
constants of the elaborated part_select / indexed_part_select Lhs carry no
parent where golden parents them at the select: emitContAssigns' fresh cell
emits the Lhs through emitExpr's select arm. Not repaired here (not one line
in this pass's code).

## Item (e)

- issue_196: minimal source I/i01 (`localparam int N = int'($ln(8.0));` and a
  generate loop to N): golden writes no generate block (it cannot evaluate
  `$ln`), ours two. IEEE 1800-2017 20.8.2: the real math functions "may be
  used in constant expressions" (11.2.1), so a loop bound computed with `$ln`
  is a constant and 27.4 elaborates its iterations: golden's missing blocks
  contradict the standard. Not copied; an internal record.
- issue_3618: minimal source I/i02 (`assign o = to_int(narrow(X))`): golden
  keeps the nested call (structure, the value of the expression is the
  standard's either way): reproducible, the next pass's row.

## Item (f)

- The macro override (F/f01, and f02 the same without macros: identical
  diffs): golden's `assign y = D` at `u1` is INT:16 size 8; ours UINT:16 size
  8. Not this pass's ground: the Rhs is a bare parameter name (no operation,
  no select Lhs); the constant comes from the cont_assign's whole-parameter
  read, which takes the encoding of the parameter's value constant (UINT, the
  param_assign) instead of the reduce encoding of the override's `*` (INT):
  pass 865's ground (the constant of an overridden parameter).

## Attack grid: axes and what every cell shares

A (law 1, 34 cells): home (top, child, generate if / loop / case / nested
begin, interface body, interface generate), form (range, size, two
dimensions), the type (package struct, keyword, $unit typedef, module
typedef, class typedef, imported, block typedef, type built from a
localparam), the bound (bare, `-1`, `*2`, in a concatenation, a genvar), the
element (module, interface, program, unknown module), `$bits` of a signal.
E (law 2, 30 cells): width 1 / 8 / 32 / 64 / 65 / 70, signed, implied and
explicit value, x digit, ascending range, parameter-sized base, index forms
(constant, parameter, localparam, override, genvar, out of range), select
forms (bit, part, reversed, indexed down), contexts (operand, concatenation,
ternary, port actual, always block, two assignments), `$unit` typedef,
enum-typed parameter. K (law 3, 28 cells): 20 actual forms, second and named
actual, nested call, system function, default / override / typed / package
parameter, `integer` / `int` / `logic [7:0]` formal, two instances. O (law
4, 72 cells): 36 operator / width / operand forms, each with a select Lhs
and a whole Lhs twin. What all share: one source file, `--nobuiltin`, no
`timescale`, ANSI ports.

## Prediction (written before the gate)

- probe: CONVERSION v11u269repro VO o09_xor, o32_p_xor, o41_repl_op;
  only-fresh = the implementer's 50 plus my 104; regressions=0.
- surelog: CONVERSION Verilator/t_bitsel_enum.v default,
  Yosys/simple/undef_eqx_nex.v default and testflags,
  YosysTestSuite/simple/undef_eqx_nex.v default and testflags (5 lines; pass
  865's 16 are in the base); YosysTests issue_00810
  Master_AXI_Read_Data_Channel.v stays EQUAL; regressions=0.
- uhdm2rtlil: CONVERSION constfunc_local_array_neg_range default and
  testflags, slang_issues/issue_1883 default and testflags; regressions=0.
- svtests: no mover.

## Gate and content scan

Gate on verified (md5 8c5671498c84b34e9b105c5eff608795), stages probe,
surelog, uhdm2rtlil, svtests: exit 0.

- probe: CONVERSION v11u269repro VO o09_xor, o32_p_xor, o41_repl_op;
  `regressions=0 conversions=3 changes=0 only-fresh=154 only-committed=0`.
- evidence: `runs=144923 deaths=4 exit5=4 exit4=283`; the 4 deaths are the
  known slang ones (r11u853 tu03, v11u511 cq04, both views), the same as the
  base; 0 the base does not have. The only non-ok cell the base lacks is my
  R/r09_udp_array (exit 4: slang rejects the UDP array, not a death).
- surelog: CONVERSION Verilator/t_bitsel_enum.v default, Yosys and
  YosysTestSuite simple/undef_eqx_nex.v default and testflags;
  `regressions=0 conversions=5 changes=0`. Master_AXI_Read_Data_Channel.v
  CMP_EQUAL in both modes.
- uhdm2rtlil: CONVERSION constfunc_local_array_neg_range and
  slang_issues/issue_1883 default and testflags;
  `regressions=0 conversions=4 changes=0`.
- svtests: `EQUAL=1958`, `regressions=0 conversions=0 changes=0`.

Every mover as predicted.

Content scan against the base's control sweep: 75972 pairs with other bytes,
75802 STRICT_EQUAL, 2 RAW_STRICT_EQUAL (r11u123canon t07, sv-tests tnoc:
equal content), 154 ONLY_SWEEP (this pass's new gate cases), content moved
168 = 154 new cases + the 12 gate conversions above + one open row in both
modes: YosysTests synth_xilinx_dsp/ug901b.v, keys golden-only / ours-only
1 / 33 on the base, 0 / 32 verified (default and testflags; a constant moves
from an operation to a cont_assign as golden has it), no key neither golden
nor the base has. Cells right before and wrong after: 0.

## Landing check (master, land-change 1a)

The verified patch applied without a conflict on the head that holds pass
869 as verified (the verifier's base held neither). The two sources the
pass changes, src/ExprEmit.cpp and src/ModuleEmit.cpp, are pass 869's
state plus exactly the verifier's lines. Where the passes meet: pass 869
moved the clone test of the tolerance range and of pass 511's pattern
constant into one predicate in src/ExprEmit.cpp, and marks a `const`
declaration in the two generate-block writers of src/ModuleEmit.cpp in
which this pass sets its bound guard; no hunk of the one stands inside a
hunk of the other. The landing binary against the binary of the head
plus pass 869, both views, golden Surelog v2.3.

Held-out cells of the master (`landing/z01` to `z04`, written without the
pass's cases open):

- `z01` (`leaf u [$bits(six_t)-1:0] (...)` over a `$unit` typedef and
  `leaf v [$bits(shortint)] (.a(16'h00ff), ...)`): not equal before and
  after, nearer (197 to 147 differing lines in the definition view): both
  bounds fold as golden's. What is left is the base's: golden writes the
  constant actual `16'h00ff` at the array's port and at each element's,
  and we write neither.
- `z02` (a part select, a bit select and an indexed part select of the
  members of an 8-bit enum at three continuous assignments): not equal
  before, STRICT_EQUAL in both views.
- `z03` (`parameter int P = f(-3, 2 * 4);` read by a continuous
  assignment): not equal before and after, the same bytes. Golden runs
  this call (INT:5); the law is about a call golden keeps and does not
  fire.
- `z04` (`assign y[3:0] = 4'd2 + 4'd5;`, `y[7:4] = A << 1` over a
  localparam, `w[0] = 1'b1 & 1'b0`, `w[3:1] = 3'd7 - 3'd2`): not equal
  before, STRICT_EQUAL in both views. Its six bound constants of the
  three part selects carry no parent where golden parents them at the
  select: item (g) above, the writer of pass 269's fresh cell.

The landing cells of the earlier passes (292, pass 869's four among
them): 291 give the same bytes in the definition view and 289 in the
elaborated view. The others are Surelog's deaths on v11u771 `z02` and
v11u793 `z03` in the elaborated view (as on every landing) and v11u844
`z04`, which gives no database on either binary.

The pass's own cells, 247 a view: the 154 gated cases (50 of the
implementer, 104 of the verifier) are STRICT_EQUAL in both views. Of the
93 evidence cells 8 are equal before and after, one more in the
definition view and four more in the elaborated one become equal, and
the others stay not equal, each a residue the sections above name. By
object keys 226 cell-views are nearer, 268 the same and none further.
The cells with a key above golden's and the base's count: the 22 cells
of a part-select Lhs in both views (item (g): the bound constants
without a parent), and four cells with one to three keys each: a16 (the
constant of a folded `$bits` inside a concatenation, parented at the
operation), a20 (a program array, three objects fewer beyond golden
than the base), k13 and k14 (the constants of a second operation actual,
residues of law 3 with as many or fewer objects beyond golden than the
base). No run died.

### The landing gate

One gate for passes 869 and 868, on the binary that holds both, all five
stages, exit 0:

    probe       regressions=0 conversions=3 changes=0 only-fresh=281 only-committed=0
    evidence    runs=145136 deaths=4 (the four listed, inside slang)
    surelog     regressions=0 conversions=8 changes=0 only-fresh=0 only-committed=0
    uhdm2rtlil  regressions=0 conversions=8 changes=0 only-fresh=0 only-committed=0
    downstream  regressions=0
    svtests     regressions=0 conversions=0 changes=1

Five of the 8 conversions of the Surelog stage and four of the 8 of the
uhdm2rtlil stage are this pass's, the verifier's nine lines, and so are
the three probe conversions (cases of pass 269); the others are pass
869's. 154 of the 281 fresh probe cases are this pass's (50 of the
implementer, 104 of the verifier), all EQUAL. The one change of the
sv-tests stage is `generated/tnoc/tnoc.sv`, which passed the harness's
time limit under the machine's load in this run; the baseline keeps its
row. Content scan against the control sweep of the head: every moved
database is one the scan of this pass's verifier or of pass 869's
verifier names, and none else.
