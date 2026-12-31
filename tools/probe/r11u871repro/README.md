# Pass 871 (implementer): the form of a constant both tools write

Base: the pushed head d2dcb9e7da plus pass 868 as its implementer delivered
it (scratch commit 3bdcb2c082). Direction everywhere: LHS, `-`, golden =
Surelog v2.3; RHS, `+` = ours. The base's binary is the build of exactly the
base's sources.

## Step 0: the rows on the base, both modes (written before any edit)

Every row of the brief that may be run (the Surelog suite rows but the
black-parrot and Opentitan rows, which are read from the control sweep's
databases only; the three nested uhdm2rtlil tests) run on the base binary
through the harness (`vg.sh --filter`, modes default and testflags; every
golden a cache hit). Exit status of our binary 0 on every row: no death.
The first difference is uhdm-cmp's first pair; keys are the object-key
listing (`idlist23`: kind, name, parent kind and name; place left out):
keys only golden has / keys only ours has / golden's objects; "dump" is the
number of differing lines of the path-free `uhdm-dump` of golden against
ours over the whole database (reached part; the weaklyReferenced tail of
PHY_CONTROL left out).

testflags: the Verilator rows read NO_DATABASE in both tools (`-noelab`);
every other row reads CMP_NOTEQUAL with the same first difference as in the
default mode and the same key distance (lower counts: the elaborated tree).

| row | d / t | first difference (golden / ours) | keys G / O of N (d) | dump |
|---|---|---|---|---|
| Unisim PHY_CONTROL.v | CMP_NOTEQUAL both | param_assign 95:39 `parameter integer RD_CMD_OFFSET_1 = 00`: decompile `0` / `00` | 0 / 0 of 3051 | 2 |
| Icarus pr860.v | CMP_NOTEQUAL both | param_assign 10:31 `AFTER_DC_WIDTH = M` (M a folded ternary): size 64 / 32 | 0 / 0 of 143 | 2 |
| PatAssignOp | CMP_NOTEQUAL both | param_assign 9:39 `X = arr[N]` (an `int` array parameter): size 32 / 64 | 0 / 0 of 196 | 2 |
| Icarus constadd.v | CMP_NOTEQUAL both | range bound 25:6 `['d4 + 'b110 : 0]`: INT:10 size -1 ct 7 / UINT:10 64 ct 9; and 26:6 `[10'h1 + 'd9 : 0]` INT size 10 / UINT 64 | 0 / 0 of 139 | 12 |
| UtdSV std-3.11.1-parameters.v | CMP_NOTEQUAL both | param_assign 12:22 of `parameter newconst = 3'h4;` declared AGAIN as `parameter newconst = 4;`: UINT:4 decompile `4` / HEX:4 `3'h4` | 0 / 0 of 261 | 12 |
| YosysTests faxi_master.v | CMP_NOTEQUAL both | param_assign 54:25 of `parameter F_LGDEPTH = 10` declared again in the body as `localparam F_LGDEPTH = C_AXI_ID_WIDTH` (3): value 3 / 10 | 0 / 24 of 3167 | (every width that reads F_LGDEPTH) |
| YosysTests simple/hierarchy{,_error,_huge}/top.v | CMP_NOTEQUAL both | port range bound 81:16 `[s-1:l]` with `defparam u.l = 0`: size 64 / 32 | 0 / 0 of 778, 766, 766 | 26 (also the shared port typespec's parent) |
| Verilator t_param_func.v | CMP_NOTEQUAL / NO_DATABASE | range bound 17:12 `[p:0]`, `p = sum(...)`: size 32 / 64 | 4 / 0 of 240 | 29 |
| Verilator t_param_package.v | CMP_NOTEQUAL / NO_DATABASE | range bound 22:17 `[params::P : 0]`: size 32 with a ref_typespec / 64, none | 4 / 0 of 176 | 35 |
| Verilator t_param_wide_io.v | CMP_NOTEQUAL / NO_DATABASE | range bound 13:9 `[P&7 - 1:0]` (P 97 bits): BIN of 97 digits / UINT:6 64 | 0 / 0 of 158 | 32 |
| Verilator t_param_long.v | CMP_NOTEQUAL / NO_DATABASE | param_assign 104:28 `parameter [255:0] L00 = 256'h0` (and the other L..): golden HEX:<digits> `256'h...` / UINT:0, decimal decompile | 0 / 0 of 1365 | 274 |
| u: LargeModuleParameter | CMP_NOTEQUAL both | param_assign of `logic [255:0] PARAM` (no default) overridden `#(.PARAM(0))`: UINT:0 `0` / HEX:0 `256'h0`; `'1`: BIN of 256 ones / UINT:0 | 0 / 0 of 201 | 36 (the six instances) |
| u: EnumParameterInNestedModules | CMP_NOTEQUAL both | param_assign 11:30 RESVAL overridden through two levels by an enum item `5'b11111`: BIN:11111 `5'b11111` / UINT:31 | 2 / 2 of 214 | |
| Unisim RAMB18E1.v | CMP_NOTEQUAL both | param_assign 368:34 `localparam [35:0] init_sdp = c ? {..} : {INIT_B, INIT_A}`: BIN of 36 zeros / UINT:0 | 22 / 21 of 29946 | |
| Unisim RAMB36E1.v | CMP_NOTEQUAL both | the same at 469:34 (72 bits) | 10 / 9 of 31419 | |
| Unisim FIFO18E1.v | CMP_NOTEQUAL both | 255:27 untyped `init_sdp = c ? {..} : {36'h0, INIT}`: BIN 72 / UINT:0 64 | 170 / 59 of 31767 | |
| Unisim FIFO36E1.v | CMP_NOTEQUAL both | 273:27 untyped `init_sdp = c ? {..} : INIT` (INIT `72'h0`): HEX:0 72 `72'h0` / UINT:0 64 | 170 / 59 of 31792 | |
| Verilator t_select_param.v | CMP_NOTEQUAL / NO_DATABASE | param_assign 7:34 `parameter [BMSB:BLSB] B = A[23:20]`: `1'b0011` size 1 / `4'b0011` 4 | 2 / 2 of 150 | |
| Verilator t_inst_dff.v | CMP_NOTEQUAL / NO_DATABASE | param_assign 116:22 `RESET = {WIDTH{1'b0}}`: `'b0` size -1, no typespec / size 32 with a ref_typespec | 3 / 5 of 675 | |
| Icarus scope2b.v | CMP_NOTEQUAL both | cont_assign 30:15 `assign q = 1` (q an implicit net): size 1 / 64 | 3 / 0 of 155 | |
| TypeParamMemberAccess | CMP_NOTEQUAL both | cont_assign 39:16 `assign fwd = '0` (a struct of a type parameter): size 8 / 56 | 9 / 9 of 879 | |
| MacroPasteName | CMP_NOTEQUAL both | $display string 14:14 `` `stringify(`name2(`PREFIX, `SUFFIX)) ``: `my_prefix_my_suffix` / `` `PREFIX_my_suffix `` | 0 / 0 of 102 | |
| Verilator t_lint_unused.v, t_sys_fread.v | CMP_NOTEQUAL / NO_DATABASE | `` `STRINGIFY(`TEST_OBJ_DIR) `` (TEST_OBJ_DIR not defined): `SURELOG_MACRO_NOT_DEFINED:TEST_OBJ_DIR!!!` / `` `TEST_OBJ_DIR `` | 0 / 0 of 219, 824 | |
| Yosys{,TestSuite}/errors/syntax_err09.v | CMP_NOTEQUAL both | a port default `input wire x = 1'b0`: BIN:0 `1'b0` size 1 / UINT:0 64 | 1 / 1 of 106 | |
| Zachjs cache_request.sv | CMP_NOTEQUAL both | a pattern member written through a macro, 51:26: INT:0 64 / a 32-digit BIN | 5 / 6 of 300 | |
| u: simple_abc9 | CMP_NOTEQUAL both | a constant `4'b001X`: BIN:001X 4 `4'b001X` / BIN:1x 2, no decompile | 3 / 6 of 3116 | |
| Verilator t_func_const.v | CMP_NOTEQUAL / NO_DATABASE | not the same object: golden a func_call's argument 33:54 `1'b1`, ours a typespec_member's default | 41 / 13 of 724 | |
| Verilator t_package_dimport.v | CMP_NOTEQUAL / NO_DATABASE | not the same object: golden a STRING `""` (unparented), ours UINT:10 at the overridden param_assign | 2 / 7 of 388 | |

### The regrouping, by mechanism (first reading)

| mechanism | rows | nearest | after it |
|---|---|---|---|
| P1 the decompile of an unsized decimal written with leading zeros at an elaborated param_assign (`integer P = 00`) | PHY_CONTROL | the field alone | nothing |
| P2 the size of an untyped parameter that is a bare read of another parameter's (or an element's) value (`B = M`, `X = arr[N]`) | pr860, PatAssignOp | the field alone, both | nothing |
| B1 the encoding of a range bound that is an operation of literals (unsized based literals: INT size -1; a sized one: its width) | constadd | two bounds | nothing |
| R a parameter declared twice in one scope (illegal by IEEE 1800-2017 3.13: golden's first declaration holds the LAST value) | std-3.11.1, faxi_master | std (12 lines) | faxi: every width that reads the parameter (slang's value is the first declaration's) |
| B2 a bound that reads a defparam'd parameter (golden the defparam value's own constant, 64) | hierarchy x3 | 26 lines | the shared port typespec's parent |
| B3 a bound that reads a function's result or a package parameter (golden 32 with a typespec) | t_param_func, t_param_package | 4 / 0 | |
| B4 a bound that is an operation over a parameter wider than 64 bits | t_param_wide_io | 32 lines | |
| W the form of a value over 64 bits (a 256-bit hex default; an unsized decimal override of a 256-bit parameter; `'1`) | t_param_long, LargeModuleParameter | 0 / 0 | |
| F the reduced form of a concatenation / conditional / enum value read across overrides | RAMB18E1, RAMB36E1, FIFO18E1, FIFO36E1, EnumParameterInNestedModules, t_inst_dff, t_select_param | EnumParameter (2 / 2) | many keys in the Unisim rows |
| C the size of a cont_assign's constant at its target | scope2b, TypeParamMemberAccess | | |
| S a macro inside a string literal | MacroPasteName, t_lint_unused, t_sys_fread | 0 / 0 | |
| E4 | syntax_err09 x2, cache_request, simple_abc9, t_func_const, t_package_dimport | | |

Ordered by rows that convert with the mechanism alone (rows at key distance
0 first): P2 (2 rows), P1 (1), B1 (1), R (std-3.11.1; faxi_master needs the
widths too), then B2 (3 rows, a second mechanism after it), W, B3, B4, F, C.

### Did the pin move open them?

None of the targets is in results/moved_by_slang-v12.3-surelog-v2.3.txt.
constadd and pr860 came into the baseline as not equal with the gate
coverage commit (results/opened_by_gate_coverage.txt: ONLY-FRESH
CMP_NOTEQUAL). PHY_CONTROL came in when the slang options changed
(results/opened_by_slang_options.txt: SLANG_REJECT -> CMP_NOTEQUAL). The
rules below were measured on Surelog v2.3 goldens, and they hold for the
encoder Surelog v2.3 carries (UHDM templates/ExprEval.cpp).

## The laws (src/ParamEmit.cpp, src/TypeEmit.cpp)

At each site the function that should answer already existed. The site now
asks it.

| law (switch) | site | the function now asked | text made dead |
|---|---|---|---|
| § unbasedDecElabDigits871 (`R11U871_DECDIGITS_OFF`) | emitParameters, the elaborated encoding block of pass 52 (after § atomTypedLitElabAdjust572) | the value the constant already holds (its `UINT:`/`INT:` digits, minus the leading zeros: what the `int` arm's srlgOvRender writes) | none. The `int` arm stays: on it the law finds the digits already in place. |
| § untypedRefTakesSourceSize871 (`R11U871_REFSIZE_OFF`) | emitParameters, the substitution-form copy (r9psc, bare parameter reference arm) | `elabParamPa`: the referenced parameter's emitted constant, whose form that site already copied | the old comment's "only the FORM is adopted; the width stays whatever this declaration's own rule computed" no longer holds for an untyped, unranged reader of a parameter that is not overridden. The clause `rc9->VpiSize() == 64` is now a special case of the law. |
| § condArmRefCopiesConst871 (`R11U871_ARMCOPY_OFF`) | emitParameters, § elabTernaryBranchFold (`tbLeaf9`) | `elabParamPa`: the leaf's emitted constant. The fold's own comment already said the leaf "contributes THAT parameter's already-emitted constant" | for a parameter leaf that is not overridden: `redW9`'s chain to the literal and the `UINT:` + digits re-mint. Both stay for member-read leaves, overridden leaves and leaves that were not emitted. |
| § boundFoldAsksCaFold871 (`R11U871_BOUNDCAFOLD_OFF`) | boundReduceEnc33 (every range bound the syntax walk reduces) | caFoldEnc27, the reduce encoder that every other fold uses (caLeafEnc27 gives an unsized based literal size -1 with its base's kind) | none. It is asked only where dimRedSzP33 cannot size the bound (an unsized based leaf), so every bound the walk sizes keeps its answer. |

Every law is guarded. Switch-off measurement: with all four switches off,
the final binary wrote the base's bytes in all 102 grid cells (`cmp` of
the two databases). The 102 are the 96 below, the two defparam cases, and
tests/probe v11u487repro VD vd17.

A DEFPARAM'd source or leaf is an abstention of REFSIZE, ARMCOPY and
BOUNDCAFOLD, like an overridden one. This was found by the first gate: its
probe stage read v11u487repro/cases/VD/vd17 EQUAL -> NOT_EQUAL. vd17 is
`localparam B = (A > 5) ? A : 3` with `defparam u.A = 6`. Golden's B has
size 64, the defparam value's own constant. ARMCOPY had copied A's constant
as it stands before the defparam road reshapes it (32). Grid K x21 and R
x07 (defparam cells):

- golden u.B is 64 and u.C is 64: the base's bytes again after the
  abstention.
- with `defparam v.A = 6'd7`, golden v.B and v.C are size 6. v.B is a
  residue on the base and after.
- R x07 `[N + 'd4 : 0]` with a defparam'd N: golden INT 64. It is a residue
  either way.

The first gate is in scratch only (rc 1). Its other stages are listed under
the prediction. With each switch off alone, the cells that
move are exactly that law's:

- DECDIGITS: D d02, x_integer, x_logic, x_more, x_place, x_sub_integer and
  M m01, in both views.
- REFSIZE: K x02, x03, x05, x06, x12, x13, x17 and M m02.
- ARMCOPY: K x13, x18, x19, x20.
- BOUNDCAFOLD: M m05 and R x01-x06, y01.

## Grids (scratch, both views; prun.sh with the base binary and the final logic)

102 cells on the final binary: 51 cases, each in the parse view and the
elaborated view. The cases are the 29 under tests/probe/r11u871repro, the
21 under tools/probe/r11u871repro (D, K, R, M) and tests/probe v11u487repro
VD vd17.

| | cells |
|---|---|
| wrong on the base, right after | 46 (23 per view) |
| right on the base, right after | 24 |
| right on the base, wrong after | 0 |
| wrong both (residues, see below) | 32 |
| objects that neither golden nor the base has (idlist23, multiset over every cell) | 0 |

The tests/probe cases' databases are byte-identical between the binary
before the defparam abstention and the final one.

The equal cases are under tests/probe/r11u871repro/cases (29 cases, both
views STRICT_EQUAL on the final logic). Residue cases are under
tools/probe/r11u871repro/cases. The case files were rewritten without the
residue lines: R x01 without v8, D x_more without its based literals, and
D x_place without its generate and package lines.

## Rows (vg.sh --filter, both modes, final logic)

STRICT_EQUAL in both modes: Icarus constadd.v (BOUNDCAFOLD), Icarus
pr860.v (REFSIZE), Unisim PHY_CONTROL.v (DECDIGITS).

Content moved, not equal: Unisim FIFO36E1.v (ARMCOPY). The 273:27
`init_sdp` constant is now golden's HEX:0 72 `72'h0`. The first difference
moved to a module_inst. The key distance is unchanged (170 / 59).

Every other row in the step 0 table reads as it did on the base.

Content scan of the gate against control base866: 103 rows moved. They are:

- 79 ONLY_SWEEP: the new probe cases of this pass and of pass 868.
- constadd, pr860 and PHY_CONTROL in both modes, Verilator t_mod_recurse
  default, and FIFO36E1 in both modes: this pass.
- t_bitsel_enum, the four undef_eqx_nex rows, constfunc_local_array_neg_range
  and issue_1883 (both modes), and the three v11u269repro VO cases: pass
  868.
- ug901b (both modes), r11u123canon t07 (RAW_STRICT_EQUAL) and sv-tests
  tnoc (RAW_STRICT_EQUAL): these stand in pass 868's own scan too.
- Surelog Ariane2024 default: this pass (REFSIZE). The moved constant is
  sram's `USER_WIDTH_ALIGNED = DATA_WIDTH_ALIGNED` (42:33): control size
  32, now 64. On the minimal case K x22_ovdep golden is 64 (base wrong,
  after STRICT_EQUAL in both views). The row's first difference from golden
  is the same before and after: the fpnew_pkg `fmt_unit_types_t` typespec.

## Residues (tools/probe/r11u871repro/cases)

| case | golden / ours | why it is left |
|---|---|---|
| D x_based | `'d007`, `8'd007` at any type: decompile `7` / `007` | the elaborated constant of a based literal is written at another site, before this block |
| D y_gen_pkg | generate localparam `integer G = 007`, `R = p::Q`: `7` / `007` | the generate scope's listing and a package read are other sites |
| D x_based2 | `parameter Q17 = 8'sd5`: size 32 / 8 | the size of a signed sized literal at an untyped parameter: another rule |
| K x04 | `B2/B3/B4 = A`, A = `W > 3`: size 1 / 32, 8 | adjustSize at the typed reader's typespec keeps the source's width 1 in golden |
| K x09 | `B1 = A`, A = `'b11`: size -1 / 32; `[7:0] B3 = A`: decompile `8'b11` / `'b11` | the reader of an unsized based literal does not reach the copy |
| K x10 | `[7:0] B3 = A`, A a 4-bit concatenation: size 4 / 8 | adjustSize, as x04 |
| K x11 | `B1 = A`, `int A`: golden carries a ref_typespec, ours none | the typespec of the reader (pass 264's area) |
| K x14 | `B1 = A[N]` of an `int` array: size 32 / 64 (PatAssignOp) | an element read: no constant of the source to copy; the element's type width |
| K x18 | `A1 = Z ? W : 7` with `int W`: golden adds an unlocated int_typespec; `[7:0] A3 = Z ? X : 7`: golden's typespec | the typespec, not the constant |
| K x21 | `defparam v.A = 6'd7`, `B = (A > 5) ? A : 3` and `C = A`: size 6 / 64 | a defparam'd source, an abstention: the defparam road's own size |
| R x07 | `[N + 'd4 : 0]` with `defparam u.N = 9`: INT 64 / UINT 64 | a defparam'd leaf, an abstention |
| R x04 | package typedef and parameter range: golden lists the folded bound and the operation in the other order | the order of the package listing |
| R y01 | `['b1 + 'b1 + 'd8 : 0]`: golden INT:10 with no size / -1 | a chain of three operands: golden's reduce mints it without a size |
| M m03 | PatAssignOp: as K x14 | |
| M m06 | hierarchy: `[s-1:l]` with `#(4)` and `defparam u.l = 0`: size 64 / 32, and the shared port typespec's parent first | the bound reads overridden parameters (the walk's stored widths); the parent comes first |
| M m08 | a parameter declared twice: golden's first declaration holds the last value | IEEE 1800-2017 3.13: illegal source, slang keeps the first |

## Rows left (by the function that decides the field)

- PatAssignOp: the element select's width (K x14).
- hierarchy x3: the port typespec's parent, then the overridden-leaf bound.
- std-3.11.1 and faxi_master: a duplicate parameter declaration (illegal
  source). Golden's value is the last declaration's.
- t_param_long, LargeModuleParameter: the form of a value over 64 bits.
- RAMB/FIFO: the reduced form of a concatenation conditional (FIFO36E1 moved
  one step).
- MacroPasteName: slang's preprocessor does not expand a macro name pasted
  inside a stringified argument (IEEE 1800-2017 22.5.1). This is slang's
  matter. t_lint_unused and t_sys_fread: golden's value is Surelog's error
  marker for an undefined macro. Neither is a target.
- t_select_param: golden keeps four digits at size 1
  (`surelog-sized-literal-wider-than-the-parameters-range-keeps-its-digits-at-the-range-size`,
  the internal record).

## Prediction for the gate (written before it; final binary, stages probe surelog uhdm2rtlil svtests)

- surelog: these CONVERSION lines are mine: Icarus/ivltests/constadd.v,
  Icarus/ivltests/pr860.v and Unisim/verilog/src/unisims/PHY_CONTROL.v, in
  both modes (6 lines). The surelog stage I ran before the gate (final
  binary) found a seventh: Verilator/t_mod_recurse.v default, which is
  ARMCOPY's. Switch-off: only R11U871_ARMCOPY_OFF takes it back to
  CMP_NOTEQUAL. The row is `localparam SCODEWIDTH = (CODEWIDTH<1) ? 1 :
  CODEWIDTH` through the recursive instances, whose taken arm is the
  parameter CODEWIDTH. Pass 868's 5 are beside them: t_bitsel_enum.v
  default and the two undef_eqx_nex.v, both modes. That stage read
  regressions=0 and changes=0.
- uhdm2rtlil: none of mine. Pass 868's 4 are there.
- probe: the 29 fresh cases of tests/probe/r11u871repro, and pass 868's
  (r11u868repro and the three v11u269repro VO conversions). Any older probe
  case that moves is mine only if the switch-off bisection names an 871
  switch.
- svtests: none.
- regressions=0 in every stage.

The first gate (the binary before the defparam abstention) read:

| stage | result |
|---|---|
| probe | the vd17 regression, the three v11u269repro conversions, 79 only-fresh |
| surelog | regressions=0, conversions=12: the 7 above and pass 868's 5 |
| uhdm2rtlil | regressions=0, conversions=4: pass 868's |
| svtests | regressions=0, conversions=0 |

The evidence stage's 4 deaths are the known ones of results/known_deaths.txt
(slang's std::get in a packed tagged union constant). The abstention
changes bytes only where a defparam sets the source, so the second gate is
expected to read the same with regressions=0 in probe.

## Verification

No independent verifier has run on this pass yet. The implementer's numbers
are the ones above.
