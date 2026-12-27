# Pass 842 (implementer): the nested tests of uhdm2rtlil that are still open

Base: the master's head e2beab95f1 plus pass 837 as verified (scratch
commit 6c479d3ad9). Direction everywhere: LHS, `-`, `<`, golden = Surelog
v2.3; RHS, `+`, `>` = ours. No independent verifier ran on this pass yet
(the campaign's verifier follows).

## Step 0: the rows on the base (written before any source edit)

Each of the 12 tests was run with the base binary on the `slang:` line of
its `cmds.txt` in the control sweep, from the test's directory, in both
modes (default; testflags = `--nobuiltin`), against the cached golden;
chain uhdm-cmp, then the strict comparator. Keys: `idlist23` without the
place, golden-only / ours-only as set differences. Every run of our
binary and of `uhdm-dump` exits 0; every row reads NOT_EQUAL (uhdm-cmp
stage 1) in both modes, with the same key distance in both modes.

| row | golden-only / ours-only keys | first difference, reduced |
|---|---|---|
| sv_elab_issues/issue_191 (r35) | 8 / 7 | `virtual class C #(parameter type T)` (no default) with `static function f`, called `C#(logic)::f(0)` in a cont_assign: golden lists the class_defn under allClasses and keeps the func_call in the cont_assign (the elaborated instance shares the definition's cont_assign); ours lists no class and folds the elaborated call to `0` (r11u838 K/k01) |
| sv_elab_issues/issue_289 | 8 / 7 | the same (K/k01) |
| yosys_issues/issue_2212 | 41 / 0 | `assert_always` instantiates itself; golden lists it as a second top (a self-instantiation does not count as an instantiation), slang does not elaborate it as a top (no instance of it exists in slang's tree) |
| yosys_issues/issue_3960 | 4 / 0 | a generate region holding only `$info(...)`: golden keeps a gen_region and the elaboration task as a sys_task_call of the module (r11u838 G/g01) |
| sv_elab_issues/issue_67 | 36 / 0 | explicit ANSI ports `output .p1(r[3:0])`: golden lists nets and ports p1, p2 in the instance, ours none (the test source, 5 lines) |
| sv_elab_issues/issue_240 (h0) | 1 / 0 | `(* ram_block *)` on an array variable in a generate-for block: golden keeps the attribute; then strict: the hier_path `gen[0].mem[addr]`'s spans and the bit_select's name |
| slang_issues/issue_1152 | 15 / 11 | an interface-array port `bus iface [3:2]` connected to `bus iface[1:0]()`: golden's port typespec an array_typespec, ours an interface_typespec (the test source, 13 lines) |
| yosys_issues/issue_3618 | 1 / 8 | `to_int(narrow(X))`: golden gives the inner func_call the typespec of the outer function's formal and keeps the elaborated call unfolded, ours folds it to a constant (the test source) |
| yosys_issues/issue_4413 | 4 / 0 | `localparam [7:0] A = 8'hA0; assign o = $unsigned(A + b);`: the ELABORATED param_assign's constant, golden the loc-less bare logic clone, ours the parameter's int_typespec spanning `[7:0]` (L/l04 of this pass) |
| yosys_issues/issue_604 | 0 / 0 | an override `.M(4'b0110)` of an untyped parameter whose default is a replication `{2**K{1'b0}}`: golden keeps the BIN value at size 4, ours INT:6 size -1 (O/o01; a literal default o03, o04 equal) |
| sv_elab_issues/issue_38 | 0 / 0 | `localparam integer NB = N == 1 ? 0 : $clog2(N)-1`: golden INT:0, ours UINT:0; an `int` NB (835 T/t04) and the subtraction alone (T/t01) are equal, the `integer` ternary picking a subtraction (T/t03, T/t06) is not |
| slang_issues/issue_972 | 0 / 0 | parameters declared by a macro in the parameter port list: golden lists them at the macro's place, ours after every other parameter (P/p01; plain P/p02 and macro last P/p05 equal) |

### The regrouping by mechanism

| mechanism (Surelog step / exporter function) | rows | nearest | after it |
|---|---|---|---|
| 1. the order of declarations: Surelog orders a declaration by its place in the preprocessed text, a macro body's token at the place of the macro's use (the preprocessor expands in place) / `UhdmExporter::srcOrderLess`, which ranks a macro buffer after every file buffer (every parameter list goes through it in `emitParameters`) | issue_972 | issue_972 (0 keys) | nothing (P/p01, P/p03) |
| 2. the reduce of a cast's operand at the elaboration of a continuous assignment: the leading operand's parameter value, the instance's param_assign constant, takes the bare loc-less logic clone of its range (ElaborationStep / NetlistElaboration, the cast's reduce; golden is the judge) / the elaborated param_assign Rhs typespec in `emitParameters` | issue_4413 | issue_4413 (4) | nothing |
| 3. the value kind of a reduced `integer` localparam whose ternary picks a subtraction (ExprEval vpiSubOp INT) / the param valuation | issue_38 | 0 keys | not taken |
| 4. the Value of an override of an untyped parameter whose default is not a literal (no typespec on the parameter; the BIN/HEX encoding of the actual is kept) / untypedOvValueSize615's `noParamTypespec` abstention | issue_604 | 0 keys | not taken |
| 5. a class with a type parameter without default, called through a specialization (class listing; the instance shares the definition's cont_assign) | issue_191 r35, issue_289 | 15 | not taken |
| 6. a nested user-function call: the inner call's typespec is the outer formal's; golden does not fold it | issue_3618 | 9 | not taken |
| 7. single mechanisms of one row each: gen_region of an elaboration task (3960), explicit ANSI ports (67), attribute of a gen-scope array (240), interface-array port (1152) | | | not taken |
| 8. a self-instantiating module is a top in golden; slang builds no instance of it (needs slang's elaboration) | issue_2212 | | not a target |

Order by rows converted: every mechanism holds one row except 5 (two). 5
needs the class listing of a type-parameterized class without a default,
which slang does not specialize (no default specialization exists): not
taken. Mechanisms 1 and 2 are taken (0 and 4 keys, the nearest rows),
then 4 (0 keys; its cell grid O was already written in step 0).

## The laws

Grids: P (12 cells), L (25), O (15), each in both views (parse and
`-elabuhdm`), golden against the base (pristine) and ours; outputs under
the pass scratch, verdicts below. Clause table: CLAUSES. Equal cells moved
to tests/probe/r11u842repro/cases/{P,L,O} with a LAW file; the residues
stay under cases/ here.

### § macroBodyDeclOrder842 (`UhdmExporter::srcOrderLess`, R11U842_MACROBODYORDER_OFF)

Surelog sorts every declaration list by the place of the declaration in
the preprocessed text: the preprocessor expands a macro in place, so a
declaration from a macro body stands where the macro is used. Ours ranked
every macro buffer after every file buffer. The law compares a macro
location at its fully expanded location (the use); two locations of the
same expansion compare where they stand in the expanded text, a macro
argument's token at the place its formal holds in the body (p11). One
function, every user of the order (parameter lists in `emitParameters`,
packages, $unit typedefs, top modules, function bodies): the rule is
written once. macroArgParamOrder404 (argument at its original
location) gives the same order for an argument against a location
outside the macro, so the law supersedes it inside its own branch.

Grid P on the base: p01, p03, p07, p11 CMP_FAIL (pure reordering), the
other 8 STRICT_EQUAL. With the law: all 12 STRICT_EQUAL, both views; the 8
equal cells keep their bytes (pn SAME). Golden shows the rule at 4 sites
(port list p01, body p03, package p07, one expansion p11); the law reaches
every user of srcOrderLess; p06, p09, p10, p12 show the other users keep
golden's order.

### § castReducesOperand842 (`srlgOperandsOf49` in ParamEmit, R11U842_CASTREDUCEOP_OFF)

Surelog's reduce of a continuous assignment's right-hand side enters an
explicit cast (ExprEval.cpp vpiCastOp arm, 6160-6166: reduces
operands[0]) and the system calls $signed, $unsigned (6919-6927) and
$clog2 (6875-6879); a parameter read reached at the head of the operand
then takes the loc-less bare clone of its range in the elaborated
param_assign (the scan of passes 49 and 276, which already handled the
operation without a cast). Ours stopped the scan at the cast. The law adds
the cast and the three system calls as operations the scan enters
(implicit conversions excepted, they are not written).

Grid L on the base: 11 CMP_FAIL (l04, l05, l07, l12, l14, l17, l20, l21,
l22 move), l09, l19 CMP_FAIL and l03, l10 STRICT_NOTEQUAL (residues of
other mechanisms, below), 12 STRICT_EQUAL. With the law: l04, l05, l07,
l12, l14, l17, l20, l21, l22 STRICT_EQUAL both views; the residues are
byte-identical to the base; the 12 equal cells keep their bytes. Golden
shows the rule at 9 sites (5 forms: size cast, typedef cast, $unsigned,
$signed, $clog2; leading and stepped-over cast; typed, untyped, implicit
range; one and two instances); the law reaches the same forms (the three
named calls and every explicit conversion).

### § untypedNoTsOvLitEnc842 (the override render in ParamEmit, R11U842_NOTSOVENC_OFF)

An untyped parameter with no typespec (no type, range or signing, and a
default that is not a literal Surelog types: a replication, a
concatenation, an expression, a sized decimal) overridden by a literal
keeps the literal's own Value: Surelog's size step runs only `if (tps)`
(the text of untypedOvValueSize615), so nothing adjusts the constant.
Ours wrote the decimal fold INT size -1. The law runs the literal encoder
(srlgLitEnc through ovEnc8) without the consumer (srlgAdjustSize) for
such a parameter.

Grid O on the base: o01, o02, o06, o07, o08, o09, o11, o13, o14 CMP_FAIL;
o03, o04, o05, o12 STRICT_EQUAL; o10, o15 CMP_FAIL (abstentions). With the
law: o01-o09, o11-o14 STRICT_EQUAL both views; o10, o15 byte-identical to
the base. o12 (sized decimal default, already equal) changes its bytes
(the order of one logic_typespec in the file) and stays STRICT_EQUAL.
Golden shows the rule at 9 cells (binary, hex, sized decimal, octal
actuals; replication, concatenation, expression, sized-decimal defaults; a
generate loop); the law reaches literal actuals that srlgLitEnc encodes.

### Checks on every changed cell

Both views, every grid cell: our binary, uhdm-dump and both comparators
exit normally (no cell dies). 46 cells change bytes; none has an object
key (idnew.py) that neither golden nor the base has; no cell equal on the
base reads not equal with the laws. With R11U842_MACROBODYORDER_OFF,
R11U842_CASTREDUCEOP_OFF and R11U842_NOTSOVENC_OFF set, p01, p11, l07, l21,
o01, o12, o14 give the base's bytes in both views.

## The rows with the laws

| row | verdict | first difference left |
|---|---|---|
| issue_972 | STRICT_EQUAL both modes | none |
| issue_4413 | STRICT_EQUAL both modes | none |
| issue_604 | STRICT_EQUAL both modes | none |
| the other 9 | NOT_EQUAL, key distance unchanged | as in step 0 |

## Runs before the gate

- The base (pristine binary), stages `probe uhdm2rtlil`: probe
  regressions=22 (the 22 fresh cases of this pass not equal on the base;
  nothing else), conversions=8, changes=1 (r11u143verify ca15),
  only-fresh=161 (115 of pass 837, 46 of this pass); uhdm2rtlil
  regressions=0 conversions=32. These are the base's movers.
- The laws (the delivered binary), same stages: probe regressions=0,
  conversions=9 (the base's 8 and r10earl_repro/ve), changes=6 (the
  base's ca15 and r11u585 UC u11, u33, v11u585 UC c15, c68, c69: each
  moves toward golden, its golden-versus-ours diff a subset of the base's
  in both views, no new object key); uhdm2rtlil regressions=0
  conversions=38 (the base's 32 and issue_972, issue_4413, issue_604 in
  both modes).
- The laws, stage `surelog`: regressions=0 conversions=2
  (Icarus/ivltests/ptest011.v, both modes: overrides `#(4'd9)` of untyped
  parameters, § untypedNoTsOvLitEnc842).

Prediction for the gate (probe surelog uhdm2rtlil svtests): exit 0,
regressions=0 in every stage; probe conversions=9 changes=6; surelog
conversions=2; uhdm2rtlil conversions=38; svtests regressions=0 with any
conversion from the laws' forms (casts in continuous assignments,
overrides of untyped parameters, macro-declared parameters).

## The gate (final binary, stages probe surelog uhdm2rtlil svtests)

Exit 0. probe regressions=0 conversions=9 changes=6 only-fresh=161;
surelog regressions=0 conversions=2; uhdm2rtlil regressions=0
conversions=38; svtests regressions=0 conversions=0 changes=0. As
predicted.

Content scan against the control sweep of base 833: 220 moved (161
ONLY_SWEEP: the fresh cases of passes 837 and 842; 52 NOT_EQUAL, 7
STRICT_NOTEQUAL; 2 RAW_STRICT_EQUAL). Of the 61 not strictly equal or raw
pairs, 46 have the base's bytes (the same database in the base's sweep, or
for Verilator/t_bitsel_struct2.v the base binary's output: pass 837's
movers). This pass's: r10earl_repro/ve (EQUAL now), r11u585 UC u11, u33,
v11u585 UC c15, c68, c69 (toward golden, above), issue_972, issue_4413,
issue_604 in both modes, Icarus/ivltests/ptest011.v in both modes (EQUAL
now). sv-tests generated/tnoc reads RAW_STRICT_EQUAL (the raw walk).

## Residues

- L/l03 (`$unsigned(A)` alone): golden reparents the Rhs to the
  cont_assign; another mechanism.
- L/l09, L/l19 (reads in a generate block) and L/l10: golden keeps the
  parameter's int_typespec, the base's bare clone stands (pass 838's G
  residues).
- O/o10 (unsized based actual `'b0110`, golden BIN size -1) and O/o15 (an
  actual naming a parameter): the law abstains, bytes as the base.
- issue_38 (mechanism 3), issue_191 and issue_289 (5), issue_3618 (6),
  issue_3960, issue_67, issue_240, issue_1152 (7), issue_2212 (8): not
  taken.

None of the 12 was moved by the pins (slang v12.3, Surelog v2.3): each
first difference is a rule of the exporter read on this branch's golden;
the same first differences stood in pass 835's and 838's step 0.
