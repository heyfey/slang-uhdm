# Pass 881 (implementer): the text, kind and value of a constant golden and ours write at the same place

Direction everywhere: LHS, `-`, `<`, golden = Surelog v2.3; RHS, `+`, `>` = ours.

Base: the scratch commit 4b755239cf (the pushed head f33ea0ec70 plus pass
877 as verified plus pass 879 as its implementer delivered it). Base binary:
the slot's pristine build of exactly that tree. Control: base876 (the
landing sweep of the pushed head: passes 877 and 879 are not in it).

## Step 0: the rows on the base binary (written before any edit)

All 17 Surelog-suite rows and the 3 uhdm2rtlil rows of the brief, `vg.sh
--mode both --filter ...` on the base binary: every golden a `golden cache
hit` (Surelog ran on none of them); exit status 0 on every run (no death).
Default mode: CMP_NOTEQUAL on all 20. Testflags mode: the 8 Verilator rows
read NO_DATABASE in both tools (`-noelab`), every other row CMP_NOTEQUAL with
the same first difference and key distance as in the default mode. go / oo =
object keys only golden has / only ours has (idlist23: kind, name, place,
parent; default mode). The first difference is uhdm-cmp's (golden / ours);
it is the one the brief's leads name on every row (passes 877 and 879 did not
move it).

| row | go / oo | first difference (golden / ours) | what else differs (dump diff) |
|---|---|---|---|
| UtdSV std-3.11.1-parameters (d, t) | 0 / 0 | 12:22 elaborated param_assign `newconst = 3'h4` (declared again at 13 as `= 4`): `4` UINT size 3 / `3'h4` HEX | the elaborated parameter `newconst`: golden at 12:11 (the first declaration) with UINT:4, ours at 13:11 with HEX:4; the second param_assign's typespec |
| Verilator t_param_long (d) | 0 / 0 | 104:28 the param_assign of `i.L00` set by `defparam i.L00 = 256'h...cdef`: `256'h...cdef` HEX / a 72-digit decimal with the value line `UINT:0` | the same on every `L*` parameter; nothing else |
| Verilator t_param_no_parentheses (d) | 0 / 0 | 42:28 `PAR1MINUS1 = PAR1DUP-2-1` in `m1 #PAR m1()`: INT:-1 / INT:2 | golden applies none of the three bare `#value` overrides (m1's PAR1 0, m3's PAR 10, m2's PAR2 10); ours applies them (3, 3, 2) |
| Verilator t_param_wide_io (d) | 0 / 0 | 13:9 the range bound `P&7 - 1` over `parameter[96:0] P`: a 97-digit BIN with no size prefix, size 97 / `6` UINT 64 | the same at the four bound constants of `in` and `out`; nothing else |
| Verilator t_select_param (d) | 2 / 2 | 7:34 `parameter [BMSB:BLSB] B = A[23:20]` (BMSB, BLSB declared after B): `1'b0011` BIN size 1 / `4'b0011` size 4 | the range of B |
| Verilator t_sys_fread (d) | 2 / 2 | 42:22 a string literal holding `` `TEST_OBJ_DIR `` (undefined): STRING `SURELOG_MACRO_NOT_DEFINED:TEST_OBJ_DIR!!!` 328, ending at 42:65 / the written text 104, ending at 42:37 | |
| Verilator t_lint_unused (d) | 4 / 4 | 31:25 the same string form | |
| Yosys, YosysTestSuite errors/syntax_err09 (d, t) | 2 / 2 | 1:25 the port default of `input wire x = 1'b0`: `1'b0` BIN 1 / `0` UINT 64 | the port's typespec place (golden 1:16 `wire`, ours 1:21) and vpiNetType of the port's lowconn |
| Verilator t_package_dimport (d) | 3 / 8 | 32:38 `parameter RAND_NUM_MAX = ""` of `sub_false`, set by `defparam sub_false.RAND_NUM_MAX = MAX_COUNT` inside the same generate block: golden the default `""` (shared, no param_assign parent) / ours `10` with vpiConstType STRING and a string_typespec | the function-call folds of DATA_WIDTH, WIDTH |
| Verilator t_func_const (d) | 43 / 15 | 33:54 `bigparam = f_return_struct(1'b1, ...)`: golden keeps the func_call with its argument `1'b1` / ours folds to a struct constant | pass 879's ground (what golden folds) |
| YosysTests issue_00810 faxi_master (d, t) | 0 / 24 | 54:25 `parameter F_LGDEPTH = 10` (declared again at 148 as `localparam F_LGDEPTH = C_AXI_ID_WIDTH`, 3): `3` UINT 32 / `10` | the elaborated parameter F_LGDEPTH: golden at 54:13, ours at 148:13; ranges over F_LGDEPTH (golden 27, 127, ... where ours has none) |
| Zachjs relong/cache_request.sv (d, t) | 6 / 7 | 51:26 the enum name `CACHE_READ` in a function's return pattern: `0` INT 64 / 32 binary digits BIN 32 | |
| Unisim FIFO18E1 (d, t) | 170 / 59 | 255:27 `localparam init_sdp = (FIFO_MODE == "FIFO18_36") ? {36'h0,INIT[35:34],...} : {36'h0, INIT}`: `72'b0...0` BIN 72 / `0` UINT 64 | many |
| Unisim RAMB18E1 (d, t) | 22 / 21 | 368:34 `localparam [35:0] init_sdp = (...) ? {INIT_B[17:16],...} : {INIT_B, INIT_A}`: `36'b0...0` BIN 36 / `0` UINT 36 | |
| Unisim RAMB36E1 (d, t) | 10 / 9 | 469:34 the same at [71:0]: `72'b0...0` BIN 72 / `0` UINT 72 | |
| BlackParrotComplex (d, t) | 12 / 1 | 82:17 `parameter int A3[0:2] = {1, 2, 3}; parameter A = A3[2];`: `1'b0` BIN 1 / `3` UINT 64 | |
| u: EnumParameterInNestedModules (d, t) | 2 / 2 | 11:30 `parameter enum_t RESVAL = ENUM_ITEM` of `u_ctrl_reg_shadowed`, overridden `.RESVAL(CTRL_RESET)` (CTRL_RESET = top's ENUM_ITEM = `5'b11111`): `5'b11111` BIN 5 / `31` UINT 5 | |
| u: LargeModuleParameter (d, t) | 0 / 0 | the unlocated constant of `dut #(.PARAM(0)) d1()` (`parameter logic [255:0] PARAM`): `0` UINT 256 / `256'h0` HEX 256 | |
| u: simple_abc9 (d, t) | 3 / 6 | 263 `assign o = { 1'b1, 1'bx }` (o 4 bits): golden the reduced unlocated constant `4'b001X` / ours the concatenation | pass 879's ground (a continuous assignment's right side reduced) |

Which tool moved them: none of the rows is in
`results/moved_by_slang-v12.3-surelog-v2.3.txt`; the rules below are measured
on Surelog v2.3 goldens.

### The regrouping, by mechanism (written before any edit)

| # | mechanism | rows | nearest | after it |
|---|---|---|---|---|
| O | the constant of an OVERRIDDEN parameter (a defparam or an instance's parameter value assignment) in the instance's listing: golden keeps the form of the value's source literal (a based literal wider than 64 bits its `N'h` text, `0` a decimal at the formal's width, an enum item's `5'b11111`), ours re-renders it by width (decimal up to 64 bits: wrong value line above 64; `N'h` HEX at a width above 64 for a decimal source) | t_param_long, LargeModuleParameter x2, EnumParameterInNestedModules x2 (5) | t_param_long, LargeModuleParameter (0 / 0) | none seen |
| D | a parameter declared TWICE in one scope (illegal, IEEE 1800-2017 6.20; accepted by both tools): golden's elaborated parameter is one object at the first declaration, and the first declaration's param_assign carries the LAST declaration's value (resized at the first's size) | std-3.11.1-parameters x2, faxi_master x2 (4) | std-3.11.1 (0 / 0) | faxi_master: the ranges over F_LGDEPTH |
| W | a fold WIDER than 64 bits or of a concatenation: golden a BIN constant of the fold's width (a range bound over a 97-bit parameter: 97 digits, no size prefix; a concatenation: `N'b...` also at 36 bits) / ours a decimal | t_param_wide_io, FIFO18E1 x2, RAMB18E1 x2, RAMB36E1 x2 (7) | t_param_wide_io (0 / 0) | the Unisim rows: many |
| P | a port's default value (`input wire x = 1'b0`): golden the literal `1'b0` BIN 1 / ours the folded `0` UINT 64 | syntax_err09 x4 | syntax_err09 (2 / 2) | the port's typespec place and net type |
| E | an enum name read in a pattern: golden the enum's INT Value at 64 / ours BIN at the base width | cache_request x2 | | |
| V | the value differs and GOLDEN's value contradicts the standard or ignores a construct: t_param_no_parentheses (the bare `#value` override, outside 1800-2017 A.4.1.1, is dropped by Surelog), t_package_dimport (a defparam of an instance in the same generate block is dropped: 23.10.1 applies it), BlackParrotComplex (`A3[2]` of `{1, 2, 3}` is 3: 7.4.5 / 10.10; golden `1'b0`), t_select_param (`[BMSB:BLSB]` with BMSB = 7, BLSB = 4 is 4 bits, 6.20.2; golden size 1) | 6 | | not targets: recorded |
| S | a macro name inside a string literal (undefined): golden substitutes its marker text | t_sys_fread, t_lint_unused | | to be measured: 22.5.1 |
| K | golden keeps an operation / call where ours folds, or folds where ours keeps (pass 879's ground) | t_func_const, simple_abc9 x2 | | not this pass |

Order by rows the mechanism would convert: O (t_param_long and
LargeModuleParameter have nothing else), W (t_param_wide_io has nothing
else), D (std-3.11.1 has nothing else), then P and E.

## Golden's rule: the constant of an overridden or redeclared parameter (one table)

Every cell is a minimal source under `cases/` (grids L, O, P, W, E, D, S, V),
read in both views; golden = Surelog v2.3 (run on the cells only), base =
the pristine binary. The function every site goes through on Surelog's side
is the Value round trip of an overridden parameter
(DesignElaboration::collectParams_ / CompileHelper::adjustSize, modelled in
ParamEmit.cpp by `srlgEncFromConst` / `srlgAdjustSize` / `srlgOvRender` /
`srlgOvValue`): the override's Value (an LValue up to 64 bits, a string
Value for a hex literal above 64 bits, a scalar Value for `'0` / `'1`, a
string Value for a string literal) re-rendered at the formal.

| road | actual / value | formal | golden (value, ct, decompile, size) | base | cells |
|---|---|---|---|---|---|
| defparam | sized hex, size > 64 | any | HEX of the digits as written, 5, `<size>'h<digits>`, the literal's size | decimal, value line UINT:0 (wrong) or UINT of the low bits | P a01 (vs a02 64'h5: UINT), O o13, L l01 |
| defparam | sized other base, value <= 64 bits | typed > 64 | UINT of the value, 9, decimal, formal width | HEX form | P a03 (vs a04), O o04, o12 |
| defparam | unsized based | typed > 64 | INT of the value, 7 | HEX | P a05 (vs a06 decimal: UINT, equal) |
| defparam | unsized decimal | typed <= 64 over a based default | UINT of the digits, 9 | the default's `64'h0` | P a08 (vs a09) |
| defparam | `'0` / `'1` | any (8, 64, 72, untyped) | SCAL:<bit>, 17, `<bit>`, ours' size | UINT of the ones under 5 | P a11, a14, a15, a17, a18 |
| defparam | string literal | any (64, 72, 256, untyped) | STRING:<text>, 6, `<text>`, ours' size | decimal of the bits, UINT:0 above 64 | P a22 - a25, t_param_long |
| defparam | sized non-hex, value > 64 bits | > 64 | `72'h0` (LOST: not copied) | UINT:0 beside the decimal (wrong) | P a12, a16 (ours now: the hex form of the value) |
| defparam | a parameter name | any | the source's constant, re-rendered | mixed | P a10, a19, a21 (abstain) |
| #() | unsized decimal | typed > 64 | UINT of the literal's digits, 9, formal width | HEX `256'h0` | W w01 (vs w03 at 64: base equal), O o07 |
| #() | sized 'd / 'o | typed > 64 | INT 7 / UINT 9 | HEX / OCT | W w04, w05 |
| #() | `'1` / `'0` | typed > 64 | BIN of w ones, bare digits / equal already | decimal, UINT:0 | W w06 (vs w07) |
| #() | a parameter name with a UINT constant / HEX constant | typed > 64 | that UINT / equal already | HEX | W w08 (vs w09) |
| #() | an operation | typed > 64 | UINT of the value | HEX | W w10 (abstain) |
| #() | a name that reaches an enum member through parameters (overridden hops included) | any | the member's own encoding (`5'b11111`) | decimal UINT | E e01, e04, e06, e07 (vs e02 direct, e03 decimal member) |
| #() | the same through a defparam'd hop | any | the DEFAULT's member (golden drops the defparam) | slang's value | E e05 (abstain) |
| redeclaration | a name declared 2 or 3 times in one scope | untyped | every param_assign: the LAST declaration's Value adjusted at the FIRST's type, its own size; every left side the first parameter; each parameter object its own value line (none for a name); each constant its own declaration's typespec | the first declaration's value | D d01 - d07 (d06 single: control) |

## The laws (src/ParamEmit.cpp, emitParameters' elaborated post-passes)

1. **§ dpWideLitValue881** (`R11U881_DPWIDE_OFF`): the defparam road, the
   rows of the table above marked defparam, arms (a) - (g) in the comment.
   Where § dpBasedValueUint865 stops (a literal or a formal above 64 bits,
   the fill literals, strings).
2. **§ ovWideFormalLitForm881** (`R11U881_OVWIDE_OFF`): the `#()` road at a
   typed formal wider than 64 bits.
3. **§ ovEnumRefChain881** (`R11U881_OVENUMCHAIN_OFF`): inside the
   `enumCstOv8` arm (§ enumConstOvEnc): the override's bound name is walked
   through parameter initializers (up to 8 hops; an instantiation's override
   is the hop's initializer in slang) to an enum member.
4. **§ dupParamValueByName881** (`R11U881_DUPPARAM_OFF`): a name declared
   more than once in one elaborated scope. The parameter objects' value
   lines and the later constants' typespecs are written design-final
   (`dupParam881()` in LawState.h, drained in drainPaNameCopySrc38, after
   § paramValueIsDefRhs124 wrote the listing values).

Where golden's value is not the one IEEE 1800-2017 gives (lost wide values,
dropped defparams, the bare `#NAME`, the undefined-macro marker, `A3[2]`),
nothing is copied: the records stand outside the repository.

One value ours writes that golden does not: arm (e) of law 1 and the wide
'd / 'o arm of law 2 write the hex form of a literal's value above 64 bits
where the base wrote `UINT:0` beside a non-zero decimal text (a fault of
ours whatever golden says; golden loses the value: `72'h0`, INT:0).
Switching the law off gives the base's bytes (checked on P a01, a22, W w01,
E e04, D d01: each switch alone gives the base binary's database byte for
byte).

## Cells

148 cell-views (74 cells, both views) on the final binary: 53 cells
STRICT_EQUAL in both views (the 39 cases under tests/probe/r11u881repro,
all STRICT_EQUAL in both views, are copies of them), the rest named
residues (CLAUSES, A lines) or evidence of golden's departures (S, V).
Object keys (idlist23: kind, name, place, parent): no cell and no row of
mine has a key that neither golden nor the base has (148 cell-views, 32
row databases: 0).

## Neighbours (base against the final binary, byte for byte, both views)

Prediction (written before the run): the laws move only elaborated
param_assign constants of (1) defparam'd parameters with a literal above
64 bits, a fill literal, a string literal or an unsized decimal over a
based default; (2) `#()` overrides at typed formals above 64 bits; (3)
overrides that reach an enum member through names; (4) names declared
twice. Expected movers: pass 755 / 865 / 867 cells with defparam fill or
string values, pass 764 cells with 160-bit formals, pass 871's redeclared
name; no case under tests/probe outside this pass.

Run: 6725 cases (passes 8, 9, 12, 13, 27, 33, 38, 52, 124, 181, 188, 252,
402, 423, 427, 449, 475, 483, 485, 487, 489, 491, 503, 522, 538, 573, 601,
738, 751, 755, 764, 799, 806, 815, 835, 842, 843, 859, 863, 865, 867, 871,
875, 879: implementer's and verifier's, tests/probe and tools/probe), no
death, no exit status change. The first run (an earlier build) moved 40
cases; 29 of them (pass 764's and v764's 160-bit cells) were the `#()`
name arm copying a source's `UINT:<digits>` wider than 64 bits (no LValue
holds it; golden BIN or no constant), now fenced: the name arm reads a
source whose own initializer is a decimal literal and whose value fits 64
bits. On the final binary 11 cases move, none under tests/probe:

| case | golden / base / final at the moved constant | verdict |
|---|---|---|
| v867 D/d_dec0, D/d_sz1b0, landing/z04; v865 DV/rg_w65; r871 M/m08_redecl; r867 S/s15_rng_str_defp | the final's constant is golden's | toward (6 STRICT_EQUAL in both views) |
| v867 D/d_str | `"AB"` STRING size 16 / UINT:16706 size 8 / STRING:AB size 8 | toward (the size is not this pass's) |
| v755 H/h11_defparam_fill | SCAL:0 / BIN:0 / SCAL:0 | toward |
| v755 H/h18_defparam_zero | UINT:0 ct 9 / `1'b0` BIN / UINT:0 ct 9 | toward |
| v188 Q/q06, v751 T/spec_this | neither binary writes a database (exit 3 on both) | not a move |

One case the earlier build moved toward golden is back at the base's bytes
with the fence: v764 W/w25_sizecast160_2d (golden UINT:1 where the source
is a cast: named abstention of law 2).

## The rows of the brief on the final binary

Converted (vg.sh `--filter`, both modes, every golden a cache hit):
UtdSV std-3.11.1-parameters (default, testflags; law 4), Verilator
t_param_long (default; laws 1 (a) and (g)), uhdm2rtlil LargeModuleParameter
(default, testflags; law 2), EnumParameterInNestedModules (default,
testflags; law 3 through the overridden hop): 7 rows.

THE TABLE OF EVERY ROW NOT CONVERTED (key distance go / oo unchanged from
step 0 unless named; first difference on the final binary):

| row | group | first difference now | why not this pass |
|---|---|---|---|
| Verilator t_param_no_parentheses | V | the same (42:28) | golden drops the bare `#PAR` override (outside A.4.1.1): not copied; cases/V v01 |
| Verilator t_package_dimport | V | the same (32:38) | golden drops a defparam inside the generate block (23.10.1): not copied; cases/V v02 |
| BlackParrotComplex (d, t) | V | the same (82:17) | golden `A3[2]` of `{1,2,3}` = `1'b0` (7.4.6): not copied; cases/V v03 |
| Verilator t_select_param | V | the same (7:34) | golden size 1 for a range over later parameters; the minimal form v04 reads equal, the row's trigger is narrower; not copied |
| Verilator t_sys_fread, t_lint_unused | S | the same | golden writes its undefined-macro marker as the string's text (22.5.1: an error, no text): not copied; cases/S s01 (s02 defined macro: equal) |
| YosysTests faxi_master (d, t) | D | 109:14 a range bound `F_LGDEPTH-1` over the redeclared name: golden INT:2 (the last declaration's 3) / ours INT:9 (slang binds the read to the first declaration's 10); oo 24 unchanged | the first difference moved past the redeclared parameter's own param_assign (law 4); a READ of a redeclared name is another site (every reader of the name), not measured here |
| Verilator t_param_wide_io | W | the same (13:9) | a range bound folded over a 97-bit parameter: golden's BIN of 97 digits: a fifth mechanism (the brief's four laws are used) |
| Unisim FIFO18E1, RAMB18E1, RAMB36E1 (d, t) | W | the same | a concatenation fold kept as BIN at its width: the same fifth mechanism, and many other differences |
| Yosys / YosysTestSuite syntax_err09 (d, t) | P | the same (1:25) | a port default keeps its literal: another road, and the port typespec / net type differ too |
| Zachjs cache_request.sv (d, t) | E | the same (51:26) | an enum name in a function's return pattern: golden INT at 64: another road |
| Verilator t_func_const, u: simple_abc9 (d, t) | K | the same | pass 879's ground |

## The gate (final binary, stages probe surelog uhdm2rtlil svtests)

Exit 0. probe: regressions=0 conversions=0 only-fresh=154 (this pass's
39 cases among them, every one EQUAL); evidence cells: 4 deaths, all
KNOWN (slang's std::get in TaggedPattern::evalImpl, r11u853repro), no
new one; surelog: regressions=0 conversions=34 (this pass's std-3.11.1
d, t and t_param_long d; the rest are the base's 877/879 rows the
baseline has not promoted yet); uhdm2rtlil: regressions=0 conversions=4
(LargeModuleParameter d, t; EnumParameterInNestedModules d, t); sv-tests:
regressions=0 conversions=0 (EQUAL 1961 of 2346). Prediction: no
regression, 7 conversions; measured: the same.

## The content scan (the gate's databases against the control sweep of the base)

content moved: 238 = 154 ONLY_SWEEP (the new probe cases of 877..881)
+ 84 NOT_EQUAL. The lists of pass 877's and 879's movers were not on
disk, so the subtraction was measured instead: the base binary was run
again on every moved surelog row (vg.sh, both modes): 70 of the 79
surelog pairs are byte-identical between the base binary and the final
one (not this pass: the control sweep predates 877/879). The 9 that are
this pass's, with the sv-tests and uhdm2rtlil pairs:

| row | site | against golden |
|---|---|---|
| std-3.11.1 (d, t), t_param_long (d); uhdm2rtlil LargeModuleParameter, EnumParameterInNestedModules (d, t) | the laws' own sites | converted |
| faxi_master (d, t) | law 4 at the redeclared parameter | toward (the first difference moved to 109:14, see the rows table) |
| Verilator t_altera_lpm (d) | `defparam WR_FE.lpm_mode = "WRITE"` on an untyped string parameter: base UINT:375042692165 (the bytes of the text read as a number), final STRING:WRITE, golden STRING:WRITE | toward (golden's size 40 against our 32 is size where the text is equal: not this pass's) |
| YosysOpenSparc (d) | three `defparam mem_harnessN.memfilename = "memoryN.hex"` on an untyped string parameter: law 1 (g) (trace) | the form of case a24 (STRICT_EQUAL); the row's dump is too large to read the site in the time of a run; first difference unchanged (126010:9) |
| Tnoc (d, t), sv-tests tnoc | law 3, 1001 sites (trace): an interface's `PORT_TYPE` reached through `.PORT_TYPE(PORT_TYPE)` hops to `TNOC_*_PORT`: base UINT:1 / UINT:0 ct 9, final BIN `1'b1` / `1'b0` ct 3 | toward: golden writes `1'b1` BIN ct 3 at the site read (u_flicer_fifo, line 9:35); every moved line over the first gigabyte of the dumps is this one change; first difference unchanged (54:29) |

No pair outside this pass's own sites and cases moved.
