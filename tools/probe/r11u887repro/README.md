# Pass 887 (implementer): the size of a reduced constant

Direction everywhere: LHS, `-`, `<`, golden = Surelog v2.3; RHS, `+`, `>` = ours.

Base: the scratch commit of slot D (pushed head 8275d66f21 plus passes 881
and 884 as verified); base binary the build of exactly those sources. Cells:
the campaign's cell runner, both views (d: default, e: `--elabuhdm`), the
harness's accept options on our binary.

## Step 0: the rows on the base binary (both modes)

Every row through the harness (golden cache hit on all 41 row runs, no
Surelog run), exit status 0 everywhere, every line CMP_NOTEQUAL (the
testflags lines of the Verilator rows are NO_DATABASE by the test's own
`-noelab`). Key distance = object keys only golden has / only ours has
(idlist23), default mode (testflags the same unless named):

| group | row | modes | go/oo | first difference (golden / ours) |
|---|---|---|---|---|
| S | PatAssignOp | d,t | 0/0 | 9:39 UINT:30 size 32 / size 64 |
| S | YosysTests simple/hierarchy/top.v | d,t | 0/0 | 81:16 UINT:0 size 64 / size 32 |
| S | YosysTests simple/hierarchy_error/top.v | d,t | 0/0 | the same |
| S | YosysTests simple/hierarchy_huge/top.v | d,t | 0/0 | the same |
| S | Icarus scope2b.v | d,t | 3/0 | 30:15 UINT:1 size 1 / 64; the 3 golden-only keys are a second `cont_assign` (30:11) with its `ref_obj q` and constant under `module_inst inst`: another cause (a continuous assignment of the instance) |
| S | Verilator t_param_func.v | d | 4/0 | 17:12 UINT:10 32 / 64; golden-only keys: a `logic_typespec` with its range and two bounds at 22:15 (another cause) |
| S | Verilator t_param_package.v | d | 4/0 | 22:17 UINT:7 32 with a ref_typespec to an int_typespec (13:4) and end 22:25 / 64, none, 22:23: the golden-only keys are that ref_typespec and int_typespec (the same constant) |
| S | Verilator t_inst_dff.v | d | 3/5 | 116:22 BIN `'b0` -1 no ts / 32 with ts; other keys at 17:26 (a part select's bounds) and 39:4 |
| S | ConcatOrder | d,t | 62/11 (t 62/9) | 3:52 UINT:1 32 / 64; far by keys |
| S | BlackParrotStructParam | d,t | 107/10 (t 107/8) | 42:29 UINT:1 32 with ts / 64 none; far by keys |
| O | Unisim FIFO18E2, FIFO36E2 | d,t | 2/11 | an unlocated INT:0 size 6 / operation 32 (`?:`) at 1483:23 (1906:23) |
| O | Unisim RAMB18E2, RAMB36E2 | d,t | 5/33 | an unlocated UINT:1 size 32 / operation 23 at 2534:21 (3278:21) |
| O | Unisim URAM288_BASE, URAM288 | d,t | 50/5, 74/5 | 821:40 (2027:40) BIN 72 x digits size 72 / operation 34 |
| O | Verilator t_clk_concat3.v | d | 6/7 | 42:17 INT:-12 64 / operation 1 |
| O | Verilator t_func_return.v | d | 7/11 | 7:16 INT:6 64 / operation 11 |
| O | Icarus pr810.v | d,t | 3/18 | 12:32 REAL:1.176000 / operation 32 |
| O | Yosys, YosysTestSuite sat/sizebits.sv | d,t | 13/15 | 16:28 UINT:2 64 / operation 24 |
| O | Verilator t_tri_unconn.v | d | 12/22 | 30:37 UINT:1 size 1 / operation 4 |
| O | Verilator t_tri_pull01.v | d | 11/51 | 30:40 BIN:1 size 1 / operation 14 |
| O | uhdm2rtlil yosys_issues/issue_50_bram_initialization | d,t | 45/91 | 467:32 UINT:9 32 with ts / operation 32 |

The rows file's numbers come back on this base (passes 881 and 884 moved
none of them). Only the four rows with 0/0 keys (PatAssignOp and the three
hierarchy tests, 8 lines) can convert by the constant alone; every other
row holds another mechanism beside it (named in the table).

### The regrouping by mechanism

| mechanism | rows | nearest | after it |
|---|---|---|---|
| M1 a range bound reading a parameter set in the instance by a DEFPARAM: golden's bound is the defparam value's own reduced constant (an unsized decimal 64), ours the declaration's 32 | hierarchy, hierarchy_error, hierarchy_huge (6 lines) | 0/0 | nothing (the 0/0 rows) |
| M2 the constant of `X = A[i]` over an unpacked `int` array parameter whose initializer is a CONDITIONAL of patterns: golden the selected element's own reduced constant (unsized literal 64, a sum its operands' widths, a parameter its width), ours the element-typed 32 for a literal and 64 for an operation | PatAssignOp (2 lines) | 0/0 | nothing |
| M3 a continuous assignment's folded right side at the left side's width | scope2b | 3/0 | the instance's second cont_assign |
| M4 a package parameter read by a scoped name at a range bound: size and ts of the parameter's constant | t_param_package | 4/0 | nothing beyond that constant (ts and end column are the same object) |
| M5 a constant function's result at a range bound | t_param_func | 4/0 | a logic_typespec at 22:15 |
| M6 a replication of an unsized-width parameter | t_inst_dff | 3/5 | a part select's bounds, a net's typespec |
| M7..M12 the O group, one position each (range bound, bit-select index, port actual, `$size` argument, param_assign, continuous assignment): golden folds, the arm writes the operation | 14 tests | t_clk_concat3 6/7 | each holds more key differences than the constant (none converts by the fold alone) |

M1 and M2 are taken (8 lines, the only ones the constant alone converts).

### Who decides the cells today

- M1: the packed-range bound builder of src/TypeEmit.cpp (the bare
  parameter-name bound arm: § boundOverriddenParamWidth24's per-instance
  override test `ovrHere24`, § rangeBoundStoredWidth82's `ovW82`,
  § elabPortBoundIntParamTs109, § overriddenBoundParamNoFoldTs19, the
  literal-parameter fold `litBoundOwnPar9`). `ovrHere24` asks
  `isOverriddenParam`, which sees an instantiation override and NOT a
  defparam; § boundReadsParamConst863 abstains on both roads. So a
  defparam'd parameter takes the declaration's width (32) in every arm.
- M2: the element-select arm of pass 9 in src/ParamEmit.cpp emitParameters
  (`redW9`, the BlackBePipeInt comment): it resizes the constant of an
  untyped `X = A[i]` whenever the selected element is not a literal, to 64
  for every operation, and never for a literal; golden's boundary is whether
  the array's initializer reaches the pattern THROUGH A CONDITIONAL.

### One function?

Not in this pass. The table of pass 879 (b) and the two mechanisms here
say the same thing: golden's constant is the expression's own reduced
constant (an unsized decimal literal 64, a parameter its constant's width,
a sum its operands' widest, other operators 64), RESIZED to a declared type
only where Surelog runs its adjustSize against one (a typed parameter, the
element type of a pattern assigned to an array directly, a continuous
assignment's left side). The exporter holds that "own reduced constant"
in several places that each answer a slice of it: `boundReduceEnc33` (a
sum at a range bound, over syntax), `redW9` (an array element, over the
AST, with "every operation 64"), § rangeBoundStoredWidth82's
`ovActualStoredWidth82` (an instantiation actual, through references), the
literal-parameter fold `litBoundOwnPar9`, and now `own887` (inside the
element arm) and `defparamActualSize887` (a defparam value). A merge into
one function `reducedOwnSize(expr)` with the resize at the callers is the
next merge pass's work: the callers differ in what they read (syntax at a
range bound, the AST at a parameter) and in which existing laws abstain,
and each of them holds byte-for-byte cases of earlier passes. This pass
wrote its two rules as the smallest changes at the functions that decide
the two mechanisms and names the overlap here.

## The laws

### § defparamBoundActualSize887 (`R11U887_DEFPARAMBOUND_OFF`)

Site: src/TypeEmit.cpp, the packed-range bound builder's bare
parameter-name arm (beside `ovW82`); the answer from
`defparamActualSize887` in src/ParamEmit.cpp (it reads the defparam's
written value with `dpSetter538` of pass 538). A bare read of a parameter
that a DEFPARAM sets in this instance, when the written value is made of
unsized decimal literals only (`0`, `1 - 1`, with parentheses): the bound is
UINT (INT where the arm's own `intEnc` says so) at 64 with no typespec, the
size the instantiation road (`#(.l(0))`, `#(4, 0)`) already writes. The
lead: Surelog reduces the bound through the instance's stored Value of the
parameter, which for an override (both roads) is the value object the
override's expression reduced to, not the declaration's (an unsized decimal
reduces at 64).

Grid H (port `input [s-1:l] d`, `parameter l = 1` untyped unless named;
elaborated view; the definition view holds no override; both views give the
same verdicts):

| cell | set by | golden | base | patched |
|---|---|---|---|---|
| h01 | none | UINT:1 32 | = | = |
| h02 | defparam `0` | UINT:0 64 | 32 | 64 (STRICT_EQUAL) |
| h03 / h06 / h08 | `#(.l(0))`, `#(4, 0)`, `#(.l(1))` | UINT 64 | = | = |
| h04 | `#(.l(32'd0))` | INT:0 32 | UINT 64 | = base (residue: instantiation road) |
| h05 | defparam `32'd0` | UINT:0 32 | = | = |
| h09 | `#(.l(1'b0))` | BIN `1'b0` 1 | UINT 64 | = base (residue) |
| h10 | defparam `1'b0` | SCAL:0 ct17 1 | UINT 32 | = base (residue) |
| h11 | defparam `'d0` | INT:0 no size | UINT 32 | = base (residue) |
| h12 | `#(.l('d0))` | INT:0 -1 | UINT 64 | = base (residue) |
| h13 | defparam `1 - 1` | UINT:0 64 | 32 | 64 (STRICT_EQUAL) |
| h14 | `#(.l(1 - 1))` | INT:0 64 | = | = |
| h15 / h16 | defparam / `#()` of `P` (top `P = 0`) | UINT:0 32 | = | = |
| h17 | `parameter int l`, defparam `0` | UINT:0 64, no ts | 32 with ts | golden's (STRICT_EQUAL) |
| h18 | `parameter int l`, `#(.l(0))` | 64 | = | = |
| h19 | a generate-for of three, defparam `g[1].u.l = 0` | 64 at g[1], 32 at the others | 32 | golden's (STRICT_EQUAL) |
| h20, h22 | a net, a variable | 64 | 32 | 64 (STRICT_EQUAL) |
| h21 | two instances, one defparam'd | 64 / 32 | 32 / 32 | golden's (STRICT_EQUAL) |

Coverage: of the 7 defparam cells whose value is unsized decimal, 7
golden after (0 before); of the 22 cells, 0 right before and wrong after.
The kind golden writes on the two roads differs for based literals (h04
INT against h05 UINT, h09 BIN against h10 SCAL): those cells are the
instantiation road's and the based-literal residue, left.

### § condPatElemOwnSize887 (`R11U887_CONDPATELEM_OFF`)

Site: src/ParamEmit.cpp emitParameters, the element-select arm of pass 9
(`redW9`, elaborated view, an untyped unranged `X = A[i]` over a fixed
unpacked array parameter). When the array's initializer is the pattern
itself, golden's constant is the element resized to the element type: the
law leaves the element-typed fold standing for every element but a member
access (the base resized an operation element to 64). When a conditional
chose the pattern, golden's constant is the element's own reduced constant:
an unsized decimal literal 64 (the base: the element type's width), a sum
its operands' widest (an untyped parameter set by an unsized decimal
literal 32, a typed or ranged parameter its width; the base 64), a read of
such a parameter its width (the base 64). Everything else keeps the base's
answer (`redW9`).

Grid P (`localparam int A [2:0] = ...; localparam X = A[2];`, elaborated
view; definition view unchanged; both views the same verdicts):

| cell | initializer of A | element | golden | base | patched |
|---|---|---|---|---|---|
| p01 / p03 | pattern | `30` | 32 | = | = |
| p02 | pattern, `logic [7:0]` | `30` | 8 | = | = |
| p09 | pattern, `shortint` | `30` | 16 | = | = (other typespec difference) |
| p13 | pattern | `Y + Z` | 32 | 64 | 32 (pattern element fold left: residue) |
| p15 | pattern | `Y + 1` | 32 | 64 | 32 (residue as p13) |
| p21 | pattern | `Y` (Y a ternary) | 32 | 64 | 32 (residue as p13) |
| p27 | pattern | `Z - Y` | INT:10 32 | UINT 64 | UINT 32 (kind left) |
| p06 / p12 | `T ? .. : ..` (else / then) | `30` | 64 | 32 | 64 (STRICT_EQUAL) |
| p18 | the same, `logic [7:0]` | `30` | 64 | 8 | 64 (STRICT_EQUAL) |
| p10 | conditional | `Y + Z` | 32 | 64 | 32 (STRICT_EQUAL) |
| p16 | conditional | `Y + 1` | 64 | = | = |
| p17 | conditional | `Y` | 32 | 64 | 32 (STRICT_EQUAL) |
| p20 | conditional | `Y + Z`, `[7:0]` | 8 | 64 | 8 (STRICT_EQUAL) |
| p22 | conditional | `Y` (a ternary) | 64 | = | = |
| p11 | conditional | `8'd30` | INT:30 8 | UINT 32 | = base (residue) |
| p23 / p24 | conditional | `Z - Y`, `Y * Z` | INT 64 | UINT 64 | = base (kind residue) |
| p19 | conditional, `int X` | `30` | 32 with ts | = | = (the arm does not act) |
| p25 | conditional in a generate-for | `Y + Z` | 32 with ts | = | = (another arm; other differences) |
| p26 | conditional in two instances (T = 0, 1) | `Y + Z` / `1` | 32 / 64 | 64 / 32 | golden's (STRICT_EQUAL) |

Coverage: of the 13 cells whose size the base writes wrong, 13 golden's
size after; 0 right before and wrong after. PatAssignOp (`'{x + y, ...}`
under a conditional) is p10.

## The rows after the two laws (vg.sh on the patched binary, both modes)

| row | result | first difference left / mechanism |
|---|---|---|
| PatAssignOp d, t | CMP_EQUAL, STRICT_EQUAL | converted (M2) |
| YosysTests simple/hierarchy, hierarchy_error, hierarchy_huge top.v d, t | CMP_EQUAL, STRICT_EQUAL | converted (M1) |
| scope2b d, t | open | 30:15 the continuous assignment's constant at the left side's width (M3) beside a second cont_assign golden writes under the instance |
| t_param_func d | open | 17:12 a constant function's result at a range bound (M5), a logic_typespec at 22:15 |
| t_param_package d | open | 22:17 the package parameter's constant at a scoped-name bound (M4: cells K) |
| t_inst_dff d | open | 116:22 the replication of an unsized-width parameter (M6) |
| ConcatOrder, BlackParrotStructParam | open | their size clause (a `?:` with `$clog2` in a package localparam; a struct member) and 60 to 100 other keys |
| the 14 O rows | open | unchanged: their first difference is the operation ours keeps (M7 to M12) |

## Prediction of the gate's movers (written before the gate)

- probe: regressions=0; the 29 fresh cases of tests/probe/r11u887repro
  EQUAL; no committed case moves (the neighbour run moved none in
  tests/probe). Evidence census: the two listed slang deaths only.
- surelog: regressions=0; conversions: PatAssignOp and the three YosysTests
  hierarchy top.v rows, both modes (8), plus the 8 lines of passes 881 and
  884 in the base. Content movers beyond them: rows with a defparam of an
  unsized decimal value read as a bare range bound (candidates: the
  Surelog DefParam* tests, Yosys / YosysTestSuite hierdefparam and paramods,
  Icarus defparam*, Verilator t_gen_defparam, t_param_named*, oh, or1200
  spram rows) and rows with `X = A[i]` over a conditional pattern
  (BlackBePipeInt, which pass 9's comment names) or an operation element.
- uhdm2rtlil: regressions=0, conversions 4 lines of pass 881; movers maybe
  issue_171_support_for_defparam and the mixxref_defparam rows.
- svtests: regressions=0, conversions=0.

## The gate (final binary, `probe surelog uhdm2rtlil svtests`, exit 0)

    probe       regressions=0 conversions=0 changes=0 only-fresh=228 only-committed=0
    evidence    runs=149941 deaths=4 (the listed slang deaths) exit5=4 exit4=284
    surelog     regressions=0 conversions=16 changes=0
    uhdm2rtlil  regressions=0 conversions=4 changes=0
    svtests     regressions=0 conversions=0 changes=0

This pass's part: the 8 surelog lines PatAssignOp and the three YosysTests
hierarchy top.v rows, both modes, and the 29 fresh cases of
tests/probe/r11u887repro (all EQUAL, strict equal). The other 8 surelog
lines, the 4 uhdm2rtlil lines and 199 fresh cases are passes 881 and 884 of
the base. As predicted, except that none of the other defparam rows of the
prediction moved (their defparam'd parameters are not read as a bare bound,
or their values are not unsized decimals).

Content scan against the control sweep of the pushed head (2 jobs): 255
databases moved. Subtracting the 220 databases passes 881 and 884 move
(briefs' base movers list) leaves: the 8 converted lines, the 29 fresh
cases, and r11u123canon arms t07 (RAW_STRICT_EQUAL: bytes only, the
known noise pass 879's verifier names). Every suite row of the base movers
list (Tnoc both modes, YosysOpenSparc, UtdSV std-3.11.1, t_altera_lpm,
t_interface_array_nocolon, t_interface_gen12, t_param_long, t_var_xref_gen,
read_verilog_generate, faxi_master, LargeModuleParameter,
EnumParameterInNestedModules) was run again with the base binary: byte
equal (Tnoc, YosysOpenSparc) or STRICT_EQUAL under `--canon-fullname 2` to
the gate's database: this pass does not touch them. No open row moved.

Deviation from the brief: the separate `surelog` and `uhdm2rtlil` stage
runs before the gate were not made (the two laws were final after one
build; the gate read those stages once).

## Object keys

newkeys.sh (idlist23: keys whose count in the patched database is above
both golden's and the base's): 0 in every cell of H, P, K and of the
neighbour cells that moved, both views.

## Neighbours (byte for byte, base against patched, both views)

The probe directories (tests/probe and tools/probe, implementer and
verifier) of passes 9, 19, 24, 33, 48, 49, 82, 109, 113, 144, 181, 188,
276, 402, 449, 520, 538, 578, 582, 584, 592, 643, 738, 751, 755, 779, 837,
842, 843, 859, 863, 865, 867, 871, 875, 879, 881: 6008 sources x 2 views.
No exit status moves, no death. Six sources move, in both views, all in
tools/probe (no tests/probe case moves), each toward golden with no key
above golden's and the base's:

| cell | before / after (uhdm-dump lines outside golden) | verdict after |
|---|---|---|
| r11u863repro O d1_bin_o3_defp_dec (defparam `5`) | 54 / 50 | CMP_FAIL (its other differences) |
| r11u871repro K x14_elem (pattern element `10 + 20`) | 25 / 23 (e 8 / 6) | CMP_FAIL |
| r11u871repro M m03_patop | 25 / 23 (e 8 / 6) | CMP_FAIL |
| r11u871repro M m06_hier | 8 / 4 | STRICT_EQUAL |
| v11u843repro F h01, h03 | 12 / 4 | STRICT_EQUAL |

(The 23 other lines of the raw comparison are sources slang rejects: no
database on either binary.)

Switch-off identity: every cell of this pass (60 sources, both views) with
`R11U887_OFF=1`, and with both switches set, writes the base's bytes.

## Residues (tools/probe/r11u887repro/cases)

- H h04, h09, h12: the instantiation road's sized and based actuals
  (golden the actual's own constant: INT 32, BIN 1, INT -1; ours UINT 64).
- H h10, h11: defparam `1'b0`, `'d0` (golden SCAL:0 ct17 1, INT:0 without a
  size; ours UINT 32).
- P p13, p15, p21, p27: the size is golden's now; the pattern element of the
  elaborated param_assign of `A` is an operation in ours where golden folds
  it to a constant (another mechanism).
- P p11 (a sized literal element under a conditional), p23, p24 (INT kind of
  a difference and a product): left.
- P p04, p05, p07, p08, p09, p14, p19, p25: cells whose difference is
  elsewhere (typespecs, a bound that shares the constant, a continuous
  assignment's width); not this pass's.
- K k01 to k06: a package parameter read by a scoped name at a range bound
  (t_param_package's mechanism M4): golden UINT at 32 with a ref_typespec to
  an int_typespec and the span of the whole scoped name; ours 64 without a
  typespec ending at the package name, plus other differences in every cell
  (14 to 33 dump lines). Not taken: the next lead.
