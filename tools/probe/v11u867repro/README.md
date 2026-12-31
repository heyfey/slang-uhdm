# Pass 867 (verifier): the typespec of a string-valued parameter, the real literal on the syntax road

Direction everywhere: LHS, `-`, `<`, golden = Surelog; RHS, `+`, `>` = ours.

Base: the pushed head d2dcb9e7da (passes up to 866). The implementer's patch
(r11u867, written on a scratch commit with the same sources) was moved onto
it by `git apply -3` without a conflict; every hunk stands in a function no
pass after the implementer's base changed. Base binary: the slot's pristine
build of exactly the base; the implementer's: the tree's build of the moved
patch (md5 c5f2c958, equal to its `final.bin`); verified binary
`verified.bin` (the tree's build of this patch).

## Verdict

ACCEPT-WITH-FIX, law by law:

| law | site | verdict | written twice? |
|---|---|---|---|
| § shapedStrParamIntTs867 (`R11U867_SHAPEDSTRTS_OFF`) | `stringParamTs867` (src/EmitHelpers.h), asked by makeParamTs' string arm | ACCEPT, with a fix at its second caller | it was asked twice: makeParamTs and the generate-scope fold of `emitGenScopes`, the fold using the answer to decide whether to fold at all; now the fold copies makeParamTs' typespec (§ genFoldParamTs867v) and the predicate `implicitTypeShaped867` is the one that § untypedParamPlainStrDefault837v wrote on its own (merged: 837v reads it) |
| § overrideStrNotStrParam867 (`R11U867_OVSTRDEFAULT_OFF`) | moved into `declaredDefaultIsString837` (src/EmitHelpers.h), the reader of the written default | ACCEPT, merged | yes: it was a second test of the default's form after 837's reader; it is now that reader's clause (a sized based default says "not a string" as an unsized decimal one does), predicate `sizedBasedDefault867` |
| § synRealLitConst867 (`R11U867_SYNREALLIT_OFF`) | `emitSyntaxExpr`'s real-literal arm (src/TypeEmit.cpp) | ACCEPT, with a fix at the unary list | yes: the constant was a fourth copy of the real-literal encoder; it now calls `realDelayConst857` (moved from src/ModuleEmit.cpp into src/EmitHelpers.h, pass 857's encoder of the same object); golden writes the same object on both roads (table L) |

Fixes of the verifier (each switched, each `// § <name>867v`):

| fix | switch | site | what broke or stayed wrong |
|---|---|---|---|
| § genFoldParamTs867v | `R11V867_GENFOLDTS_OFF` | emitGenScopes' fold of an outer string parameter read in a generate-scope cont_assign (src/ModuleEmit.cpp) | asking law 1 and law 2 there made the fold fall through: golden's STRING value (right on the base) became `UINT:<digits>` (G g_sz, A a33, a34) or a ref_obj (Y y12). The fold is golden's whatever the type; only its typespec is the parameter's: `makeParamTs(ps, false, true)` (the one decision, 837 included: G g_dec converts too) |
| § sgnNoImpliedRange867v | `R11V867_SGNNORANGE_OFF` | makeParamTs' implied range of a based default (src/ParamEmit.cpp) | law 1 sent `parameter signed p = 1'b0` under a string override (C i_xsgn, c_xsgn) to the int arm, which writes an implied `[0:0]` golden does not write for a written signing (the base writes it in N x01 too): 4 reached objects above golden and the base |
| § unaryParenOperandDirect867v | `R11V867_UNARYPAREN_OFF` | emitSyntaxExpr's unary arm (src/TypeEmit.cpp) | the list the law extended tested the operand's kind without its parentheses: `-(1.5)`, `-((1.5))`, `!(1.5)` (and the integer arms' `-(5)`, `-(4'd5)`, base already) parented the constant golden leaves unparented |
| § cliBasedLetterDigits867v | `R11V867_CLIHEXDIGIT_OFF` | the `-G` translation of uhdm_main.cpp | ParamLine `@4` testflags is not slang's: our own translation called `'hFF` (no decimal digit) no number and gave slang the STRING `"'hFF"`; `'h0FF` was a number. It converts |

With `R11V867_OFF=1` the verified binary writes the implementer's bytes, and
with `R11U867_OFF=1 R11V867_OFF=1` the base's bytes, on every cell of both
grids in both views (110 + 286 + 34 + 12 cell-views; the two of A a02 have no
golden and no run, below).

## Item (a): is a rule written twice

### "Is this parameter a string parameter": site x test

`grep -n MakeString_typespec src/*.cpp src/*.h`: 28 sites; two decide string
against int for an untyped parameter from its value (makeParamTs' string arm,
the generate-scope fold); the others are typed `string` (a declared type, a
cast, a pattern key, a class property, a foreach variable). A generate
block's own localparam is written by emitGenScopes' localparam arm, which
writes its own UINT value and an int_typespec over the declaration and asks
no string decision (s16, s21, s23: the implementer's abstention, kept).

| site | test (verified) | golden / base / verified (cell, both views) |
|---|---|---|
| module parameter, ranged | makeParamTs: 837 reader, then law 1 | int / string / int (s01, A a12 asc, a13 `[W-1:0]`, a14 `[8*2:1]`, a23 longer, a24 shorter, a36 unused) |
| module parameter, signing | the same | int signed / string / int (s05 residue size; A a10 `unsigned`, a11 `signed [15:0]` convert) |
| parameter port with the keyword | the same | int / string / int (A a01) |
| parameter port without the keyword | - | Surelog rejects `#(parameter Q = 1, [15:0] P = "ab")` (A a02: no golden, not a cell) |
| localparam (module, signed) | the same | int / string / int (s08, A a31) |
| package parameter | the same | int / string / int at the parameter (s14, A a30); a30's read `pk::P` keeps the base's surplus copy (residue F) |
| class parameter | the same | A a03 wrong on both, bytes unchanged (pn SAME): the class parameter is not reached by the law |
| interface / program parameter | the same | int at the parameter; a04, a05 wrong on both at other objects (a05: residue F) |
| generate-block localparam | emitGenScopes' arm, no string test | s16, s21, s23: abstention (another writer) |
| function-local localparam | makeParamTs | A a06: the parameter right, the fold's surplus copy (residue F) |
| the elaborated copy | makeParamTs (one function, both views) | every cell above in `--elabuhdm` |
| an instance's string override | makeParamTs | int / string / int (A a32, a37 two instances, one overridden) |
| a generate-scope fold of the parameter | was stringParamTs867 (implementer), now a copy of makeParamTs' typespec (§ genFoldParamTs867v) | STRING value + int_typespec / STRING + string / STRING + int (G a33, g_sz, g_dec; g_str string on all three) |
| a defparam's string | makeParamTs | the typespec is right on the base already; the constant's encoding (STRING:AB, golden; UINT, ours) is pass 865's encoder (D d_sz1b0, d_str, d_dec0, s15) |
| an unknown module's stub (pass 866's `stubOverride`) | not a typespec decision: the stub writes the actual's constant | not reached (below, item f) |
| a read in a cont_assign / a port actual / a range | the parameter's typespec copy, or residue D | A a07, a08: wrong on both (D) |

### Law 2 and pass 837's reader

`declaredDefaultIsString837` answered -1 (abstain) for every non-string
default other than an unsized decimal (§ untypedParamDecimalDefault837v,
which abstained because the int arm wrote a located int_typespec neither
golden nor the base had for a real and an unsized based default). For `1'b0`
it abstained, so makeParamTs fell back to the bound initializer, which under
a string override IS the override: "string". Law 2 corrected exactly that
abstention, a test of the same written default, so it belongs in that
reader: a sized based default answers 0. Clause by clause:

| clause | 837 reader (base) | implementer | verified |
|---|---|---|---|
| string default | 1 | 1 | 1 |
| unsized decimal default | 0 | 0 | 0 |
| sized based default (`1'b0`, `8'hFF`, `(1'b0)`, a macro of one) | -1 | -1, then law 2 in stringParamTs867: not a string | 0 (law 2, here) |
| real, unsized based, expression, `'0` | -1 | -1 | -1 |
| a signed / ranged implicit type with a string default | -1 (837v PLAINSTR) | -1, then law 1 | -1, then law 1 (the predicate merged) |

Byte identity of the merge: the verified binary with only `R11V867_OFF=1`
equals the implementer's on every cell; with every switch on it equals the
implementer's on all of pass 837's probe directories but the cells the
verifier's fixes move (neighbour table below).

### Law 3: literal form x road (table L)

Each cell writes the literal twice: `if (p == LIT)` (definition view of a
generate condition: the syntax road) and `always ... if (r == LIT)` (the
bound expression: the AST road). Decompile | size | value | const type, read
raw by the strict comparator's dump; golden is the same on both roads in
every cell.

| literal | golden, both roads | base AST | base syntax | verified syntax |
|---|---|---|---|---|
| `1.0` | 1.0 / 64 / REAL:1.0 / 2 | = | none | = |
| `1.5e3` | 1.5e3 / 64 / REAL:1.5e3 / 2 | = | none | = |
| `1e-3` | 1e-3 / 64 / REAL:1e-3 / 2 | = | none | = |
| `1_0.0_1` | 1_0.0_1 / 64 / REAL:10.01 / 2 | = | none | = |
| `0.0` | 0.0 / 64 / REAL:0.0 / 2 | = | none | = |
| `0.30000000000000004` | the text / 64 / REAL:the text / 2 | = | none | = |
| `1.0e300` | 1.0e300 / 64 / REAL:1.0e300 / 2 | = | none | = |
| `-1.5`, `+1.5`, `!1.5`, `-(-1.5)` | the operand 1.5 / 64 / REAL:1.5 / 2, unparented under the unary operator | = | none | = (parent too) |
| `-(1.5)`, `-((1.5))`, `!(1.5)` | the same, unparented | = | none | = with § unaryParenOperandDirect867v (the implementer's: parented) |
| `1.5ns` (a time literal) | no decompile / 64 / UINT:2 / 9 | = | none | none: another syntax kind, no arm (residue R q_ftime) |
| `1step` | only in a delay or clocking context, not an expression operand: not a cell | | | |

One encoder: `realDelayConst857` (spelling, 64, `REAL:` + the spelling
without `_`, vpiRealConst) is now the constant of both pass 857's delays and
law 3's arm. Two more copies of the same four lines stand in
src/UhdmExporter.cpp (§ classPropRealInitRawValue29, a class property's real
initializer and its negated form): left as they are (another pass's code; a
call would be byte-identical), named here for the master.

Unary: golden unparents a real literal under every unary operator (`-`, `+`,
`!`) and under two (`-(-1.5)`: the inner literal, a direct operand of the
inner minus). The AST road has its own rule for the same shape (the bound
emitter, right on the base: R r_* cells).

## Item (b): emitSyntaxExpr's callers with a real literal

`grep -n 'emitSyntaxExpr(' src/*.cpp`: 164 call sites (TypeEmit 72,
ModuleEmit 77, ParamEmit 7, ExprEmit 4, UhdmExporter 3, TaskFuncEmit 1). One
cell per class, both views, golden / base / verified:

| class (cell) | base | verified | byte change |
|---|---|---|---|
| generate if (B b01, R r01) | wrong | EQUAL | yes |
| generate case (b02) | wrong | EQUAL | yes |
| generate-for condition `i < 2.5` (b18) | wrong | EQUAL | yes |
| generate-for bound by a call `$rtoi(2.5)` (b03) | wrong | wrong | yes, toward (residue R) |
| a call argument in a generate if (b04 `$rtoi(1.5) == p`; b17 nested in `==`) | wrong / wrong | wrong / EQUAL | yes |
| a range bound `[$rtoi(1.5):0]` (b05) | wrong | wrong | yes, toward (residue R) |
| a delay `#1.5`, `#(1.5, 2.5)`, a gate delay (b06, b07, b20) | EQUAL | EQUAL | none |
| a parameter default, an override, a defparam (b08, b09, b10) | EQUAL | EQUAL | none |
| a specparam, an attribute (b11, b12) | EQUAL | EQUAL | none |
| a port default `input real i = 1.5` (b13) | wrong | wrong | none |
| an assertion's argument, a `$display` argument, a cont_assign fold (b14, b15, b16) | EQUAL | EQUAL | none |
| a generate-block localparam `1.5 * 2.0` (b19) | wrong | wrong | none |
| a ternary in a generate if (b21), a real default read in a generate if under an override (b22) | wrong | EQUAL | yes |

No cell right on the base is wrong now (0 of 44 cell-views). The 12
verific/sva rows convert by law 1 alone (switch check below); none of their
constructs is a real literal on the syntax road (their delays are `##1`).

## Item (c): the predicates, one step beyond

Law 1 (A, both views): see the site table. An explicit type (`logic [15:0]`,
`bit`, `reg`, `integer`, `int`, `string`, a typedef: A a16-a22) is not
implicit: right on both, bytes unchanged. A concatenation and a replication
(a25, a26) and two packed dimensions (a15) are wrong on both, bytes
unchanged: the law reads `strValue` from a string LITERAL initializer only;
golden types them int_typespec as well (residue Z, the next pass's: the law
would extend its value test to a string-valued concatenation). A value that
is not a string under a shaped type (a29) does not move. A string through
another parameter `P = Q` (Q a plain string parameter, a27) is right on both;
the reverse (a ranged Q, a plain P, a28) converts. The int_typespec itself
field by field (s01, a12, a13): the declared range with its located
operations, unsigned, parented at the parameter, located at the range, a
fresh object per view: golden's.

Law 2 (C, by default x road; both views): every sized based default
(`1'b0`, `8'hFF`, `(1'b0)`, a macro of `1'b0`) converts under a string
override from the command line (Ccli) and from an instantiation (Cinst):
the law's rule is about every string override, not the command line alone;
`4'd3` (a decimal sized default) is right on both. `'b0` and a real default
abstain (wrong on both, the base's bytes); `'0`, `0`, `1`, an expression, a
negated literal, a string are right on both. The defparam road (Cdefp) does
not reach the law: the typespec is right on the base there and the residue is
the constant's encoding (pass 865's). A typed `logic [3:0] p = 1'b0` and a
ranged `[3:0] p = 1'b0` under the same override (c_xtyped, c_xrng) are
wrong on both for another cause (golden instantiates `g`, slang's comparison
of the truncated override); a signed `signed p = 1'b0` (c_xsgn) converts
with § sgnNoImpliedRange867v (the implementer's binary: 3 objects above
golden and the base, the implied `[0:0]`).

## Item (d): the implementer's 30 cell-views wrong on both

Unchanged on the verified binary but for s09 (closer: golden-only 4 -> 0):

| cells | mechanism | first difference (golden / ours) | against the base |
|---|---|---|---|
| T t01 t02 t03 t05 t07 t08 t10 (14) | D | the elaborated param_assign Rhs typespec: unlocated logic_typespec with the range / the parameter's int_typespec | identical bytes |
| E e01 (2) | E | a constant UINT:100 under the real_var / none | identical bytes |
| S s16 s21 s23 (6) | a generate block's localparam (another writer) | STRING value, string_typespec or ranged int_typespec / UINT, int_typespec over the declaration | identical bytes |
| S s05 s13 s15 (6) | the elaborated constant's size or value (passes 859, 863, 865) | vpiSize 32 / 24 (s05); size 8 / none (s13); STRING:xyz / UINT (s15) | moved toward (the typespec) |
| S s09 (2) | the elaborated param_assign Rhs typespec | int_typespec copy / logic_typespec | moved toward (verified: the fold now golden's) |

## Item (e): the rows

Gate: below. ParamLine by hand (vg.sh, every row a golden cache hit, the
verified binary): `dut.sv` and `@2`..`@10` default, testflags `dut.sv`, `@2`,
`@4`, `@5`, `@6`, `@8`, `@9`, `@10` CMP_EQUAL with the strict comparator
equal; `@3` testflags SLANG_REJECT; `@7` testflags CMP_NOTEQUAL.

- `@3` testflags: Surelog `-Pp='b1002`, ours `-Gp='b1002`. slang: `'p='b1002'
  is not a valid form of parameter override` (rc 3). Surelog: BIN:1002, a
  binary value with the digit 2. IEEE 1800-2017 5.7.1: a binary number's
  digits are 0, 1, x, z, ?; `'b1002` is no number. Surelog's acceptance of
  an illegal value, not the harness (the translation copies the value) and
  not slang's reading of legal input.
- `@4` testflags: Surelog `-Pp='hFF`, ours `-Gp='hFF`. Not slang: OUR
  translation (uhdm_main.cpp, the `-G` value scan) counted only decimal
  digits, so `'hFF` was "not a number" and went to slang as the string
  `"'hFF"` (`$bits(p)` 32, the comparison false); `'h0FF` and `'d255` were
  numbers. § cliBasedLetterDigits867v: the row converts.
- `@7` testflags: golden int_typespec with the default's `[0:0]` (the
  written default decides), ours real_typespec from slang's real override:
  the real half of the same decision (makeParamTs' real arm reads the
  override's type), not written.

Which law converts each group (one row of each, the switch set):
verific/sva seq_and both modes with `R11U867_SHAPEDSTRTS_OFF` CMP_NOTEQUAL
(law 1); ParamLine `dut.sv` default with `R11U867_SYNREALLIT_OFF`
CMP_NOTEQUAL (law 3); ParamLine `dut.sv` testflags with
`R11U867_OVSTRDEFAULT_OFF` CMP_NOTEQUAL (law 2); with no switch all six
rows CMP_EQUAL, strict equal (vg.sh, 88 golden cache hits, no Surelog run).

## Item (f): residues D, E, F, K, R, Z

- D (T t01 ... t10; 24 Unisim tests, Icarus pr542): golden's elaborated
  param_assign Rhs of a ranged parameter read where the reducer resolves it
  is an unlocated logic_typespec with the range; ours the parameter's int
  typespec. The writer: the elaborated param_assign emission of
  makeParamTs' copy (§ caOperandScanRead49, § selectReadNeedsReduce50 are
  the read scans that would extend).
- E (e01): `parameter real P = 100.00; real r = P;`: golden writes
  `constant UINT:100` (decompile 100) under the real_var. With `P = 100.5`
  golden writes `REAL:100.500000`: Surelog prints an integral real value as
  an unsigned integer. The value is numerically the parameter's (IEEE
  1800-2017 6.12: the variable holds the real 100.0); it is golden's own
  form of the same value, not a contradiction of 6.12 or 10.5, so it is to
  be reproduced (no bug record). The writer: the real_var initializer of the
  elaborated module.
- F (F a05 a06 a30 a34 y12): ours writes a typespec copy under a folded
  read where golden writes none (a package parameter read by scope, a
  program's variable initializer, a function's localparam, a generate-for
  read, a nested generate scope); on the base the copy was a bare
  string_typespec, now the parameter's int_typespec with its range (one
  object becomes four). Every cell is closer to golden in total (a30 13 ->
  6, a05 7 -> 5, a06 9 -> 8, a34 29 -> 4, y12 21 -> 12 keys) and the
  parameter's own typespec is golden's; the added objects are the base's
  surplus copy's content, named here; the copy's writer (the read fold) is
  the next pass's.
- K (K i_xsgn x03 x04 x05 x12 x14 y09 y11 i_xrng i_real i_ub_b0): the
  elaborated constant's size of a signed or ranged string-overridden
  parameter (s05's), slang's comparison of a truncated override, the real
  and unsized-based abstentions of law 2.
- R (q_ftime, r_ftime, b03, b04, b05, b13, b19): a time literal on the
  syntax road (no arm), a call's or a range's real argument on the syntax
  road (closer, other objects), a port default, a generate-block real
  localparam.
- Z (a03 a04 a07 a08 a15 a25 a26 x10 x11): another object first (a class
  parameter, an interface's variable, residue D at a port actual and a
  range, two dimensions, a concatenation or replication value).
- Pass 866's string chain at an unknown module's stub: the stub writes the
  actual's constant, and its width through a chain that ends in a string
  literal needs the chain's parameter typed: law 1 now types a shaped one
  int, so the stub's width could read the parameter's declared range (the
  next pass's; the 17 Unisim tests stop at D first).

## Item (g): the slips

The implementer's step-0 run without the corpus roots ran Surelog on the
Unisim rows; every number of its README's step 0 for those rows came from
that run (a golden built by the same Surelog version from the same sources
as the cache's, so the numbers stand). No harness run of this pass ran
Surelog on a row: vg.sh, every `cmds.txt` a cache hit. One slip of the
verifier: the comment line of its own case H/h02 was rewritten with
`sed -i` (a comment, no measured byte; the case was measured after).

## Grids (verified binary, both views)

| grid (cell-views) | all | right on both | converted | right -> wrong | wrong on both | novel keys |
|---|---|---|---|---|---|---|
| implementer's S / R / T / E | 44 / 32 / 26 / 8 | 16 / 6 / 10 / 6 | 14 / 26 / 2 / 0 | 0 | 14 / 0 / 14 / 2 | s11: the base's part-select width parent (one unparented constant above golden, two on the base) |
| implementer's C (flags) | 12 | 8 | 2 | 0 | 2 | 0 |
| A (law 1 sites, predicates; a02 not a cell) | 70 | 20 | 28 | 0 | 22 | a05 a06 a30: residue F |
| Cinst (law 2 at an instance, generate folds) | 40 | 18 | 12 | 0 | 10 | 0 |
| Cdefp (law 2 by defparam) | 28 | 0 | 0 | 0 | 28 (bytes unchanged) | 0 |
| Ccli (law 2, command line) | 34 | 16 | 10 | 0 | 8 | 0 |
| R (literal x road) | 52 | 0 | 48 | 0 | 4 (time literal) | 0 |
| B (callers of emitSyntaxExpr) | 44 | 22 | 12 | 0 | 10 | 0 |
| X / Y (unary, signing, folds) | 28 / 24 | 4 / 6 | 10 / 12 | 0 | 14 / 6 | y12: residue F |
| H (command line) | 4 | 2 | 2 | 0 | 0 | 0 |

Our binary exits 0 on every cell in both views (448 runs without flags,
the flag cells in their grids); uhdm-dump and both comparators read every
database. A a02 (`#(parameter Q = 1, [15:0] P = "ab")`) is rejected by both
tools (an implicit type without the keyword in a parameter port list): not
a cell.

Axes the grids share and their flips: one module or `sub` + `top` (flip: two
instances a37, y12); the string read whole by a cont_assign (flip: unused
a36, a port actual a07, a range a08, a bit select s01, a part select s11);
names `p`, `P` (fixed: the law reads no name); `[15:0]` (flip: ascending,
`[W-1:0]`, `[8*2:1]`, two dimensions, signing only); a module scope (flip:
package, class, interface, program, function, generate if, generate for,
nested generate); one file.

## Neighbours

Every case of the probe directories of passes 124, 186, 427, 514, 564, 580,
618, 659, 677, 690, 742, 835, 837, 838, 857, 859, 863, 865, 866 (3940
cases, both views), base against verified, byte for byte, before the gate:
15 cases move (30 case-views), all under tools/probe (no gate case moves);
two more write no database on either binary (r11u564 A/a14_alwaysvar,
v11u514 VR/r03_rand_packed_struct: slang rejects; exit status equal). Read
against golden (golden-only / ours-only keys, base -> verified, default
view):

| case | base | verified | |
|---|---|---|---|
| v11u837 PP/rng_si | 12 / 3 | 0 / 0, STRICT_EQUAL both views | converts (837v's residue of law 1) |
| v11u837 PP/sgn_si | 2 / 2 | 0 / 0 | toward (s05's size left) |
| r11u837 SC/s08 | 5 / 1 | 4 / 0 | toward (law 3) |
| v11u837 SG/castreal ceil floor ln pow realtobits rtoi sqrt _gen | 4 / 1 (ceil) | 3 / 0 | toward (law 3), each |
| r11u618 OT/ot20 | 14 / 0 | 12 / 0 | toward (law 3) |
| v11u618 landing/b01_in_class | 7 / 1 | 5 / 1 | toward (law 3) |
| r11u659 A/a14_signed_unr | 1 / 21 | 1 / 3 | toward (§ sgnNoImpliedRange867v) |
| v11u427 VS/vs06 | 0 / 6 | 0 / 0 | toward (§ sgnNoImpliedRange867v; the elaborated view the same) |

No novel key in any of them, no exit status changed. Pass 837's probe
directories (665 cases, both views): the verified binary and the
implementer's write the same bytes on every one (the merge of law 2 into
837's reader moved no byte there).

## Prediction for the gate (written before it)

- probe: regressions=0; only-fresh = 31 (r11u867) + 61 (v11u867); no
  conversion of a baseline row.
- surelog: regressions=0; conversions = the implementer's 41 lines plus
  ParamLine `dut.sv@4` testflags (§ cliBasedLetterDigits867v): 42. Content
  moves without conversion: the 14 Unisim tests of the implementer in both
  modes, ParamLine `@7` testflags; a row with a signed untyped parameter
  with a sized default, a generate-scope read of a string parameter or a
  parenthesized literal under a unary operator in a generate condition may
  move (not enumerated).
- uhdm2rtlil: regressions=0, no conversion. svtests: regressions=0, no
  conversion.

## Gate and content scan

`tests/sweep.sh --corpus "probe surelog uhdm2rtlil svtests"` on the frozen
verified binary, exit 0 (golden cache: 18895 of 18896 runs served):

- probe: regressions=0 conversions=0 changes=0 only-fresh=92 (31 + 61, every
  one EQUAL) only-committed=0.
- evidence cells: runs=144843 deaths=4, all four on known_deaths.txt (slang's
  std::get on a packed tagged union constant, r11u853 tu03 and v11u511 cq04,
  both views); none the base does not have.
- surelog: regressions=0 conversions=42 changes=0: the implementer's 41
  (24 verific/sva, 17 ParamLine) and ParamLine `dut.sv@4` testflags (§
  cliBasedLetterDigits867v), as predicted.
- uhdm2rtlil: regressions=0 conversions=0. svtests: regressions=0
  conversions=0.

Content scan against the base's control sweep (strict comparator,
canon-fullname 2): 71 NOT_EQUAL, 92 ONLY_SWEEP (this pass's probe cases), 2
RAW_STRICT_EQUAL (a probe case of pass 123, sv-tests tnoc), the rest
STRICT_EQUAL. The 71: the 42 movers and 29 open rows, the 14 Unisim tests
of the implementer in both modes and ParamLine `@7` testflags, as
predicted. Read against golden (golden-only / ours-only keys, base ->
verified; the same in both modes):

| row | base | verified |
|---|---|---|
| BITSLICE_CONTROL | 375 / 11 | 335 / 1 |
| CMACE4 | 1415 / 4 | 1399 / 0 |
| GTHE3_CHANNEL | 3275 / 30 | 3163 / 2 |
| GTYE3_CHANNEL | 3726 / 30 | 3614 / 2 |
| HBM_ONE_STACK_INTF | 656 / 50 | 456 / 0 |
| HBM_TWO_STACK_INTF | 1336 / 104 | 920 / 0 |
| ISERDESE3 | 73 / 3 | 65 / 1 |
| OSERDESE3 | 38 / 5 | 22 / 1 |
| PCIE40E4 | 4517 / 2 | 4509 / 0 |
| PCIE4CE4 | 4901 / 2 | 4893 / 0 |
| PCIE_3_1 | 5407 / 2 | 5399 / 0 |
| RXTX_BITSLICE | 337 / 19 | 273 / 3 |
| RX_BITSLICE | 263 / 18 | 199 / 2 |
| TX_BITSLICE | 247 / 18 | 183 / 2 |
| ParamLine `@7` testflags | 5 / 1 | 4 / 1 |

Every open row is closer; no row holds an object neither golden nor the
base has (0 novel keys); no row right on the base is wrong now. The Unisim
numbers are the implementer's to the key (the verifier's fixes do not
reach them); the next difference is residue D.

## Landing check (master, land-change 1a)

The verified patch on the head that holds passes 869 and 868, with
pass 870 under it; the base binary is that state's, both views, the
collection on.

Held-out cells of the master (`landing/z01` to `z04`, written before the
patch was read): string values on untyped parameters with a range, a
signing or neither, in a module (z01) and in a package with reads of
them (z03); real literals inside properties (z02); string overrides
from an instantiation and from a defparam on a ranged, a sized and a
string default (z04). z02 is STRICT_EQUAL on the base and on the patched
binary with the same bytes (the AST road writes these literals). z01,
z03 and z04 are not equal before and after and nearer. By object keys
z01 and z04 hold exactly golden's keys now (the base lacked 18 and 16
of them and held 6 and 4 beyond): what stays is the value of one
constant, the string on a signed implicit type in z01 (residue K) and
the defparam's string in z04 (the defparam's value encoding). z03 goes
from 69 of golden's keys missing and 23 beyond golden to 1 and 9
(definition view): what stays is residue F, the copy of the typespec
at the read of a package parameter (the copy is now an int_typespec
with its range and two bounds where the base held a string_typespec,
four keys neither golden nor the base has at that place).

Held-out cells of earlier landings: 300 in the definition view, 298 in
the elaborated view. 298 and 296 give the base's bytes. `v11u843 z02`
(a localparam with a range and a string value) moves toward golden in
both views (golden's keys missing 17 to 2, beyond golden 2 to 1); the
other is `v11u844 z04`, on which Surelog dies.

The pass's own cells, 176 a view: the 92 gated cases are STRICT_EQUAL in
both views. Of the 84 evidence cells 30 are equal before and after, one
becomes STRICT_EQUAL in both views, five (three in the elaborated view)
reach structural equality and keep a strict difference, 48 (50) stay
not equal.

By object keys, every object counted: 202 cell views nearer to golden,
150 the same, none further. Counted over the reached objects no cell
is further from golden either. Three cells hold keys above golden's and
the base's count, a05, a30 and y12 in both views: the four keys of
residue F named above (the typespec copy at a read fold, which the base
writes too with another kind), each cell nearer in total (a05 from 7 to
5 keys off, a30 from 13 to 6, y12 from 25 to 16). No new unreached
object, no death.

### The landing gate

One gate for passes 870 and 867, on the binary that holds both, all five
stages, exit 0:

    probe       regressions=0 conversions=0 changes=0 only-fresh=185 only-committed=0
    evidence    runs=145555 deaths=4 (the four listed, inside slang)
    surelog     regressions=0 conversions=54 changes=0 only-fresh=0 only-committed=0
    uhdm2rtlil  regressions=0 conversions=0 changes=0 only-fresh=0 only-committed=0
    downstream  regressions=0
    svtests     regressions=0 conversions=0 changes=0

42 of the 54 conversions of the Surelog stage are this pass's, the
verifier's 42 lines; the others are pass 870's. 92 of the 185 fresh
probe cases are this pass's (31 of the implementer, 61 of the
verifier), all EQUAL.
Content scan against the control
sweep of the head: every moved database is one the scan of this pass's
verifier or of pass 870's verifier names (the 54 conversions, and of
this pass the fourteen open Unisim tests in both modes and ParamLine
`@7` with the test's flags), and none else.
