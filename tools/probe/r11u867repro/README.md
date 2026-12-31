# Pass 867 (implementer): the typespec of a string-valued parameter, and the heads behind it

Direction everywhere: LHS, `-`, `<`, golden = Surelog; RHS, `+`, `>` = ours.

Base: the pushed head 2124cf8e4b plus passes 865 and 866 as verified (scratch
commit de5e471d72). Base binary: the slot's pristine build of exactly that
tree.

Verdict: three laws (§ shapedStrParamIntTs867 and § overrideStrNotStrParam867,
the two clauses of one decision `stringParamTs867`; § synRealLitConst867).
41 rows of the target list convert (24 YosysTests verific/sva, 17 ParamLine
commands); 14 Unisim tests move toward golden in both modes and stop at the
next head (D). D and E are measured and left (residues below). With
`R11U867_OFF=1` the final binary writes the base's bytes on 271 cases in
both views (every case of this pass, of v11u837 PP and SG).

## Step 0: the rows on the base binary (both modes)

All rows run through `scripts/verify_golden.py --filter` on the base binary
(`--mode both`), then read with uhdm-cmp, the strict comparator and the
object-key listing (idlist23). Every run exited 0 (no death); ParamLine
dut.sv@3 in testflags (`-Pp='b1002`) is SLANG_REJECT (`'b1002` is no
legal literal: slang's, not a target). Every other row reads CMP_NOTEQUAL.

Key distance = objects in golden / keys only golden has / keys only ours has.

| rows | mode | first difference (golden / ours) | distance |
|---|---|---|---|
| ParamLine dut.sv, @2..@10 (10 commands; the default mode passes no `-P`: one source, one golden) | d | `operation 21:8` of the generate condition `p == 12.12`: golden lists the operand `constant 12.12` (REAL:12.120000), ours has none | 169 / 1 / 0 |
| ParamLine @2 (`4'b1001`), @5 (`-12`), @6 (`12`), @8 (`0`) | t | the same operand | 78 / 1 / 0 |
| ParamLine dut.sv (`"BLAH"`), @4 (`'hFF`), @7 (`12.12`), @9 (`"STR.WITH.DOT"`), @10 (`"-STR"`) | t | the parameter `p = 1'b0` overridden on the command line: golden `int_typespec 2:5-2:23` with `range [0:0]` (the written default's), ours `string_typespec` (@4: ours another) | 78 / 5..8 / 1 |
| YosysTests verific/sva: seq_and, triggered, until, until_trig, consrep, gotorep, intersect, nonconsrep, repzero, seq_or, firstmatch, within | d, t | `parameter [32*8-1:0] trace_a = "____..."`: golden `int_typespec 3:12-3:22` with the declared range (operations `32*8-1`, `0`), ours `string_typespec` | 776..1516 / 143..291 / 37..85 |
| Unisim ISERDESE3, OSERDESE3, TX_BITSLICE, RX_BITSLICE, RXTX_BITSLICE, BITSLICE_CONTROL, CMACE4, GTHE3_CHANNEL, GTYE3_CHANNEL, HBM_ONE/TWO_STACK_INTF, PCIE40E4, PCIE4CE4, PCIE_3_1 | d, t | `localparam [40:1] DDR_DIS_DQS_REG = "FALSE"`: golden `int_typespec` with the range, ours `string_typespec` | 1678 / 73 / 3 (ISERDESE3) .. 94042 / 4901 / 2 |
| Icarus pr542.v; Unisim TX_BITSLICE_TRI, HSDAC, HSADC, ILKN, GTHE3_COMMON, GTYE3_COMMON, GTHE4_COMMON, GTYE4_COMMON, CMAC | d, t | the ELABORATED param_assign Rhs of a ranged untyped parameter that an expression READS (`parameter [3:0] DAC = 8; ... v[DAC]`): golden an unlocated `logic_typespec` with `range [3:0]` (UINT bounds, no spans), ours the parameter's located `int_typespec` | 145 / 4 / 0 (pr542) .. |
| Unisim FE, GTHE4_CHANNEL, GTYE4_CHANNEL, GTM_DUAL | d, t | `real X_REG = X;` (X `parameter real X = 100.00`): golden writes the initializer as a constant under the real_var (`UINT:100`, decompile `100`, typespec the parameter's real_typespec), ours none | 10002 / 9 / 0 (FE) .. |

The batch rows run their commands with the harness's accept options; the
Unisim rows did not hit the golden cache from the worktree's corpus path
(the harness ran Surelog on them in my scratch; every run finished; later
single-row runs use the main checkout's corpus, as heavy.sh does).

## The regrouping (by mechanism)

| # | mechanism (golden's step / our function) | minimal source | rows | nearest row | what stands after it |
|---|---|---|---|---|---|
| A | the typespec of an UNTYPED parameter whose implicit type writes a range or a signing and whose value is a string: Surelog compiles the declared implicit type (CompileHelper::compileParameterDeclaration / compileTypespec: int_typespec with the range), the value's kind does not choose the typespec. Ours: `makeParamTs`' string arm (src/ParamEmit.cpp) decides "string" from the initializer or the declared default without reading the implicit type; the gen-scope cont_assign's fold (src/ModuleEmit.cpp) decides it a second time on its own | cases/S/s01_rng_str (`parameter [3*8-1:0] p = "abc"`), S/s02 (overridden at an instance) | 12 sva tests x 2 modes, 14 Unisim tests x 2 | seq_and (776 / 143 / 37) | sva: 3 assert_stmt, constants under indexed_part_select (elaborated); Unisim: unknown instances (pass 866's residue), D, E |
| B | a REAL literal in an expression the exporter rebuilds from syntax (`emitSyntaxExpr`, src/TypeEmit.cpp: generate if / case / for conditions of the definition view) has no arm: the operand is dropped. Golden: decompile the text, 64 bits, `REAL:%f` of the value, vpiRealConst, parented at the operation; a DIRECT operand of a unary operator unparented (as the integer arms) | cases/R/r01_genif_real | ParamLine 10 (d) + 4 (t) | ParamLine (169 / 1 / 0) | none in ParamLine (distance 1) |
| C | a command-line override of an untyped parameter whose default is a sized literal: golden types by the default (int_typespec with range [0:0] at the declaration), ours by the override's form (string, real, unsized based) | ParamLine with `-Pp="BLAH"` | ParamLine 5 (t) | dut.sv (78 / 5 / 1) | B |
| D | the elaborated param_assign Rhs of a ranged untyped parameter that an expression reads: golden an unlocated logic_typespec with the range | cases/T/t01_rng_dec (read) against T/t04_rng_dec_nouse (not read: equal) | pr542 + 9 Unisim x 2 | pr542 (145 / 4 / 0) | Unisim: unknown instances |
| E | a variable initializer that reads a real parameter: golden writes the parameter's value as a constant under the variable | cases/E/e01_real_var_par | 4 Unisim x 2 | FE (10002 / 9 / 0) | FE: string_typespec under ref_typespec (3 keys) |

Order by rows converted: A (the sva sources are the first conversions; the
Unisim rows stand behind pass 866's unknown-instance residue), B (ParamLine
d: ten commands at distance 1), C (ParamLine t), D, E.

No row moved by slang v12.3 or Surelog v2.3 is among these: every head is a
rule of Surelog's compile (the implicit type's typespec, compileConst's real
arm) that the exporter did not write at the site; no row of the list reads
EQUAL on the release exporter's matrix in a form that a pin changed (the
ParamLine and verific/sva goldens hold the same objects as the rule says).

## The laws (three, one pass)

All three stand at the function every site goes through.

### § shapedStrParamIntTs867 (`R11U867_SHAPEDSTRTS_OFF`) and § overrideStrNotStrParam867 (`R11U867_OVSTRDEFAULT_OFF`)

ONE decision, `stringParamTs867(ps, strValue)` in src/EmitHelpers.h, asked
by both writers that decide "this parameter's typespec is a string_typespec":
makeParamTs' string arm (src/ParamEmit.cpp) and the generate-scope
cont_assign fold of a string parameter (src/ModuleEmit.cpp, the only other
writer that made that decision on its own: `untyped && strLitInit`). The
callers keep their own reading of the value; the decision takes the string
kind away where golden types otherwise:

1. (shapedStrParamIntTs867) the implicit type writes a packed range or a
   signing: Surelog compiles the declared implicit type
   (CompileHelper::compileParameterDeclaration -> compileTypespec: an
   int_typespec carrying the range and the signing); the value's form chooses
   the kind only for a bare implicit type. Pairs: S/s01 (`[3*8-1:0] p =
   "abc"`, int_typespec with the range) against S/s07 (`p = "abc"`,
   string_typespec); S/s05 (`signed p = "abc"`, int_typespec, signed) against
   S/s07. Held over: instance overrides (s02 string over string default, s06
   number over string default), a localparam (s08), a variable index read
   (s11, the verific/sva shape), a package (s14), an 8-bit string (s20), the
   elaborated view of every one.
2. (overrideStrNotStrParam867) a string that reaches a parameter with a SIZED
   based default (`1'b0`) as an override does not make a string parameter.
   The command line's `-P`/`-G` override is folded by slang into the top
   instance's initializer, so makeParamTs read the override as the value.
   Golden ParamLine (`parameter p = 1'b0`, `-Pp="BLAH"`): int_typespec at
   the declaration with the default's range [0:0]. Pair: C/c01 (`p = 1'b0`,
   `-Gp="AB"`) against C/c02 (`p = "x"`, the same override). Abstention: a
   real default (c06, golden real_typespec) and an unsized based default (c05
   equal on the base; 837v PD ub_str, real_str: the int arm wrote a located
   int_typespec neither golden nor the base has: measured on an earlier build
   of this pass, 4 cells with 2 novel keys each, so the clause is limited to
   the sized form). A decimal default is § untypedParamTsFromDefault837's.
   The C cells take the override on the command line (prun with
   `SLFLAGS='-Pp="AB"' OURFLAGS='-Gp="AB"'`), so they stay under tools/probe
   (the probe stage passes no flags).

Abstentions (named, base bytes or the base's wrong answer kept):
- a generate block's localparam (S/s16 ranged, s21 plain, s23 generate-if):
  emitGenScopes writes its own value (UINT digits) and typespec (an
  int_typespec over the declaration) and asks no string decision at all;
  golden STRING value and string_typespec / int_typespec with the range.
  Another writer, another pass.
- the elaborated param_assign constant's size or value: s05 (signed: golden
  vpiSize 32, ours 24), s13 (`[7:0] p = ""`: golden vpiSize 8, ours none),
  s15 (defparam: golden STRING:xyz, ours UINT, pass 865's defparam encoder).
- S/s09: a generate-scope cont_assign reading a ranged string parameter
  whole: golden copies the parameter's int_typespec under the folded
  constant; ours now a bare logic_typespec (base: a string_typespec). Still
  STRICT_NOTEQUAL; no novel key.

### § synRealLitConst867 (`R11U867_SYNREALLIT_OFF`)

`emitSyntaxExpr` (src/TypeEmit.cpp), the rebuilder of expressions from syntax
(the definition view's generate if / case / for conditions), had no arm for a
real literal: the operand was dropped from its operation. Golden
(compileConst's slRealConst arm, CompileExpression.cpp:650-665): decompile
the spelling, `REAL:` + the spelling without `_`, 64 bits, vpiRealConst,
located at the literal, parented at its operation; a DIRECT operand of a
unary operator unparented, as the integer arms of the same function. Pairs:
R/r01 (gen-if `p == 12.12`) against R/r02 (`p == 12`, the integer arm);
R/r11 (`p == -12.12`: unparented under the unary minus) against R/r01. Held
over: operand order (r04), `<` (r05), an unnamed block (r06), an exponent
(r08 `1.5e1` -> REAL:1.5e1), gen-for (r09), gen-case (r10), separators
(r12), a nested operation (r13), a ternary (r14), two instances (r15), an
if inside a generate loop (r16); r03 / r07 (a cont_assign, a procedural if:
the bound emitter, equal on both).

## Grid (final binary, both views)

110 cell-views (55 cells: S 22, R 16, T 13, E 4) plus 12 C cell-views with
the command-line override: right on both 38, converted 42 (+1 C cell in each
view), right on the base and wrong after 0, wrong on both 30. Objects that
neither golden nor the base has (idlist23 keys, count above both): 0 in
every cell-view.

## Rows (final binary, `scripts/verify_golden.py --filter`, both modes)

41 rows read CMP_EQUAL with the strict comparator equal:

| rows | modes | law |
|---|---|---|
| YosysTests verific/sva: consrep, firstmatch, gotorep, intersect, nonconsrep, repzero, seq_and, seq_or, triggered, until, until_trig, within | d, t (24) | shapedStrParamIntTs867 (the three assert_stmt and the indexed_part_select constants of step 0 were the same parameter's typespec, read through) |
| ParamLine dut.sv, @2 .. @10 | d (10) | synRealLitConst867 |
| ParamLine @2, @5, @6, @8 | t (4) | synRealLitConst867 |
| ParamLine dut.sv (`"BLAH"`), @9 (`"STR.WITH.DOT"`), @10 (`"-STR"`) | t (3) | overrideStrNotStrParam867 + synRealLitConst867 |

Left (first difference / mechanism; key distance base -> final, golden-only
/ ours-only, default mode):

| row | left | mechanism |
|---|---|---|
| ParamLine @4 (`-Pp='hFF`) t | golden instantiates `genblk4` (`p == 'hFF` true), ours does not: slang's reading of the `-G'hFF` value | slang's (not a target) |
| ParamLine @7 (`-Pp=12.12`) t | golden int_typespec [0:0] of the default, ours real_typespec (the REAL kind is decided from the type slang gives the override, makeParamTs `isFloating`): the real half of the same decision, not written (c06: a real default under a string override, golden real_typespec) | C (real kind) |
| ParamLine @3 t | slang rejects `'b1002` | slang's |
| Unisim BITSLICE_CONTROL 375/11 -> 335/1, CMACE4 1415/4 -> 1399/0, GTHE3_CHANNEL 3275/30 -> 3163/2, GTYE3_CHANNEL 3726/30 -> 3614/2, HBM_ONE_STACK_INTF 656/50 -> 456/0, HBM_TWO_STACK_INTF 1336/104 -> 920/0, ISERDESE3 73/3 -> 65/1, OSERDESE3 38/5 -> 22/1, PCIE40E4 4517/2 -> 4509/0, PCIE4CE4 4901/2 -> 4893/0, PCIE_3_1 5407/2 -> 5399/0, RXTX_BITSLICE 337/19 -> 273/3, RX_BITSLICE 263/18 -> 199/2, TX_BITSLICE 247/18 -> 183/2 | the elaborated param_assign Rhs of a read ranged localparam (`localparam [3:0] DATA_WIDTH_REG = DATA_WIDTH;`): golden an unlocated logic_typespec with the range | D |
| pr542, Unisim CMAC, GTHE3_COMMON, GTYE3_COMMON, GTHE4_COMMON, GTYE4_COMMON, HSDAC, HSADC, ILKN, TX_BITSLICE_TRI (unchanged) | the same | D |
| Unisim FE, GTHE4_CHANNEL, GTYE4_CHANNEL, GTM_DUAL (unchanged) | `real X_REG = X;`: golden the parameter's value as a constant under the real_var | E |

## Residues (minimal sources under tools/probe/r11u867repro/cases)

- D (T/t01_rng_dec, t02, t03, t05, t07, t08, t10_read_port): the
  elaborated param_assign Rhs of a ranged parameter takes an unlocated
  logic_typespec with the range when the parameter is read where Surelog's
  reducer resolves it through getValue (CompileExpression.cpp getValue ->
  setRange): a bit-select index in a cont_assign (t01 `v[P]`) and a port
  actual (t10) are missed by the base's read scans (§ caOperandScanRead49,
  § selectReadNeedsReduce50), which already get a cont_assign operand (t09)
  and a whole read (t13) right; a procedural read (t11) and a generate
  condition (t12) are int_typespec in golden and right on the base. The
  rule is those scans' extension, not written here (10 suite tests stand on
  it).
- E (E/e01_real_var_par): `parameter real P = 100.00; real r = P;` golden
  writes `constant UINT:100` (decompile `100`, the parameter's real_typespec)
  under the real_var, ours nothing.
- A at a generate block's localparam (S/s16, s21, s23); the size or value of
  the elaborated constant (S/s05, s13, s15); S/s09 (the copy of the
  parameter's typespec under a generate-scope fold).
- The Unisim string chain through an unknown instance (pass 866's verifier's
  G/p_str_chain, § stubParamConstTrusted866v): a WIDTH of a constant read
  through a chain that ends in a string literal; not reached in this pass
  (the 17 Unisim tests stand first on D).

## Neighbours

Every case of the probe directories of passes 124, 186, 564, 580, 618, 690,
742 (emitSyntaxExpr's laws), 835, 837, 838, 859, 863, 865, 866 (the
parameter's typespec and the param_assign constant), 2633 cases in both
views, base against final, byte for byte: 13 cases move (26 case-views), all
under tools/probe (no gate case moves), every one toward golden by idlist23
keys with no novel key: v11u837 PP/rng_si (the 837 verifier's residue of
this very rule) converts to STRICT_EQUAL in both views; PP/sgn_si (golden-only
3 -> 1: the elaborated size of A's s05); r11u837 SC/s08, v11u837 SG/*_gen
(eight cells: a real literal in a generate condition, golden-only -1 or -2
each), r11u618 OT/ot20 and v11u618 landing/b01_in_class (real operands of a
generate condition: 14 -> 12, 7 -> 5). No exit status changed; one case
(r11u564 A/a14_alwaysvar) writes no database on either binary (exit 3).

## Prediction for the gate (written before it)

- surelog: my 41 conversions above, plus the base's 148 (passes 865 and 866,
  in the master's landing gate). Content moves without conversion: the 14
  Unisim tests of the table above in both modes (toward golden), and any
  suite row with a ranged or signed string parameter or a real literal in a
  generate condition (not enumerated). regressions=0.
- probe: only-fresh = my 31 cases + the base's 188; conversions: the base's
  1; regressions=0.
- uhdm2rtlil: no conversion predicted; regressions=0.
- svtests: no conversion predicted; regressions=0.

## Result (the gate: stages probe surelog uhdm2rtlil svtests on the final binary, exit 0)

- probe: regressions=0 conversions=1 (the base's) only-fresh=219 (31 of
  this pass + 188 of the base), as predicted.
- evidence cells: deaths=4, all four the KNOWN slang exits 5 of
  results/known_deaths.txt (r11u853 TU/tu03_packed_fn, v11u511 CQ/cq04_param,
  both views); signal 0, timeout 0.
- surelog: regressions=0 conversions=191: the 41 of this pass (above) and
  150 of the base (passes 865 and 866; predicted 148: the base's count, not
  a row of this pass); every row EQUAL in the base's own sweep is EQUAL here.
- uhdm2rtlil: regressions=0 conversions=0. svtests: regressions=0
  conversions=0.
- Content scan against the base's integration sweep: 71 rows moved, every
  one a target: the 41 conversions, the 14 Unisim tests of the rows table in
  both modes (28), ParamLine @4 t (golden-only 8 -> 3, ours-only 1 -> 0) and
  @7 t (5 -> 4, 1 -> 1). No moved row outside the target list. Novel keys
  (idlist23, ours above both golden and the base): 0 in every moved Unisim
  and ParamLine row, as in every grid cell.
