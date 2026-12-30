# Pass 859 (implementer): what a constant is at a target, one rule for every site

Base: the pushed head 7eb9549d4e (passes up to 855, the gate with the accept
options). Direction everywhere: LHS, `-`, golden = Surelog v2.3; RHS, `+` =
ours. The base's binary is the build of exactly the base's sources
(md5 db821fb7f3fe...).

## Step 0: the rows on the base, both modes (written before any edit)

Every row of the brief (44 batch rows of the Surelog suite, six nested tests
of uhdm2rtlil) run on the base binary through `scripts/verify_golden.py
--filter`, modes default and testflags. Exit status of our binary 0 on every
row (no death). The first difference is uhdm-cmp's first pair (the object,
its parent, the fields that differ); the key distance is the object-key
listing (`idlist23`: kind, name, parent kind and name; keys only golden
has / keys only ours has / golden's objects), default mode.

testflags: the 17 Verilator rows read NO_DATABASE in both tools (`-noelab`,
the test suppresses the database); every other row reads the same status and
the same first difference as in the default mode (the key counts are lower by
the elaborated tree).

| row | default / testflags | first difference (object at parent: golden / ours) | keys G / O of N |
|---|---|---|---|
| Icarus/contrib/fifo.v | CMP_NOTEQUAL / CMP_NOTEQUAL | constant at range 58:19: BIN:111 size 3 `3'b111` / INT:7 size 64 | 0 / 0 of 717 |
| Icarus/ivltests/constadd.v | CMP_NOTEQUAL both | constant at range 25:5: INT:10 size -1 / UINT:10 size 64 | 0 / 0 of 139 |
| Icarus/ivltests/defparam3.5.v | CMP_NOTEQUAL both | param_assign 27:17 constant: vpiConstType 9 (UINT) / 5 | 0 / 0 of 425 |
| Icarus/ivltests/escape1.v | CMP_NOTEQUAL both | param_assign 23:11 constant: consttype 9 / 5 | 0 / 0 of 220 |
| Icarus/ivltests/function6.v | CMP_NOTEQUAL both | cont_assign 17:9 Rhs: constant UINT:1 (the function call folded) / func_call f_0 | 5 / 2 of 134 |
| Icarus/ivltests/param_tern.v | CMP_NOTEQUAL both | constant at range 32:9: size 33 / 64 | 0 / 0 of 248 |
| Icarus/ivltests/param_vec2.v | CMP_NOTEQUAL both | param_assign 27:9 constant: `2'b00` size 2 / `3'b00` size 3 | 0 / 0 of 180 |
| Icarus/ivltests/pr860.v | CMP_NOTEQUAL both | param_assign 10:14 constant: size 64 / 32 | 0 / 0 of 143 |
| Icarus/ivltests/scope2b.v | CMP_NOTEQUAL both | the instance `inst`'s cont_assign 30:11 (`assign q = 1`, q implicit): golden a fresh instance cont_assign, Rhs UINT:1 size 1; ours shares the definition's (size 64) | 3 / 0 of 155 |
| Icarus/ivltests/select3.v | CMP_NOTEQUAL both | param_assign 43:15 constant: consttype 9 / 5 | 0 / 0 of 246 |
| MacroPasteName | CMP_NOTEQUAL both | `$display` argument: STRING `my_prefix_my_suffix` (macro expanded in the string) / `` `PREFIX_my_suffix `` | 0 / 0 of 102 |
| Unisim .../DIFFINBUF.v | CMP_NOTEQUAL both | the constant of `localparam X = 0` (61:32): golden has a ref_typespec to an int_typespec, ours none | 6 / 0 of 1328 |
| Unisim .../DPHY_DIFFINBUF.v | CMP_NOTEQUAL both | the same (58:31) | 4 / 0 of 1114 |
| Unisim .../HARD_SYNC.v | CMP_NOTEQUAL both | the same (58:26) | 2 / 0 of 848 |
| Unisim .../IBUFDS_DPHY.v | CMP_NOTEQUAL both | the same (59:31) | 4 / 0 of 1220 |
| Unisim .../IDDRE1.v | CMP_NOTEQUAL both | the same (58:43) | 2 / 0 of 1112 |
| Unisim .../INBUF.v | CMP_NOTEQUAL both | the same (58:34, `localparam IBUF_LOW_PWR_TRUE = 0;`) | 2 / 0 of 915 |
| Unisim .../OBUFDS_DPHY.v | CMP_NOTEQUAL both | the same (56:35) | 2 / 0 of 842 |
| Verilator/t_bitsel_enum.v | CMP_NOTEQUAL / NO_DATABASE | cont_assign 20:11 Rhs: constant `1'b1` (the select of a parameter folded) / bit_select ENUM_VAL[0] | 3 / 0 of 170 |
| Verilator/t_const_overflow_bad.v | CMP_NOTEQUAL / NO_DATABASE | param_assign 8:22 constant: INT:0 / DEC:123456789012345678901234567890 (`94'd...`) | 0 / 0 of 195 |
| Verilator/t_func_real_param.v | CMP_NOTEQUAL / NO_DATABASE | param_assign 15:15: REAL:1.100000 (the call folded) / func_call get_real_one | 1 / 3 of 132 |
| Verilator/t_gen_cond_const.v | CMP_NOTEQUAL / NO_DATABASE | param_assign 50:6 constant: `4'b0` at 50:13 / `4'b1111` at 22:15 (another parameter's value) | 0 / 0 of 199 |
| Verilator/t_gen_defparam.v | CMP_NOTEQUAL / NO_DATABASE | param_assign 41:14 constant: UINT:10 / UINT:8 (a defparam's value) | 0 / 0 of 300 |
| Verilator/t_inst_dff.v | CMP_NOTEQUAL / NO_DATABASE | param_assign 116:14 constant: size -1, no typespec / size 32 with a ref_typespec | 3 / 5 of 675 |
| Verilator/t_math_width.v | CMP_NOTEQUAL / NO_DATABASE | param_assign 12:20 constant: UINT:15 / BIN:1 `'b1` | 0 / 0 of 285 |
| Verilator/t_package_dimport.v | CMP_NOTEQUAL / NO_DATABASE | constant 32:38 (a string parameter's value): STRING `""` / UINT:10 at a param_assign | 2 / 7 of 388 |
| Verilator/t_param_bit_sel.v | CMP_NOTEQUAL / NO_DATABASE | cont_assign 19:10 Rhs: constant `1'b0` (folded select of a parameter) / bit_select a[0] | 4 / 2 of 143 |
| Verilator/t_param_ceil.v | CMP_NOTEQUAL / NO_DATABASE | constant 43:22 parented at the cont_assign 49:11 INT:4 / parented at the param_assign 43:15, UINT:4 | 0 / 2 of 238 |
| Verilator/t_param_func.v | CMP_NOTEQUAL / NO_DATABASE | constant at range 17:11: size 32 / 64 | 4 / 0 of 240 |
| Verilator/t_param_long.v | CMP_NOTEQUAL / NO_DATABASE | param_assign 104:22 constant: HEX 256-bit / UINT:0 with a decimal decompile | 0 / 0 of 1365 |
| Verilator/t_param_package.v | CMP_NOTEQUAL / NO_DATABASE | constant at range 22:16: size 32 + ref_typespec int / size 64, none | 4 / 0 of 176 |
| Verilator/t_param_wide_io.v | CMP_NOTEQUAL / NO_DATABASE | constant at range 13:8: BIN 97 bits / UINT:6 size 64 | 0 / 0 of 158 |
| Verilator/t_static_elab.v | CMP_NOTEQUAL / NO_DATABASE | param_assign 34:28 constant: INT:-559038736 / UINT:0 | 0 / 0 of 177 |
| Verilator/t_sys_fread.v | CMP_NOTEQUAL / NO_DATABASE | constant 42:22: STRING `SURELOG_MACRO_NOT_DEFINED:TEST_OBJ_DIR!!!` / `` `TEST_OBJ_DIR `` (an undefined macro inside a string) | 0 / 0 of 824 |
| Verilator/t_trace_param.v | CMP_NOTEQUAL / NO_DATABASE | param_assign 18:15 constant: UINT:12 at 18:60 / INT:12 at 18:48 | 3 / 5 of 269 |
| Yosys/errors/syntax_err09.v | CMP_NOTEQUAL both | the port default `input wire x = 1'b0`: BIN:0 size 1 `1'b0` / UINT:0 size 64 | 1 / 1 of 106 |
| YosysTestSuite/errors/syntax_err09.v | CMP_NOTEQUAL both | the same | 1 / 1 of 106 |
| YosysTests/regression/issue_00810/src/Master_AXI_Read_Sequencer.v | CMP_NOTEQUAL both | param_assign 30:33 constant: INT:0 `0` / DEC:0 `'d0` | 12 / 0 of 344 |
| YosysTests/regression/issue_00810/src/Master_AXI_Write_Sequencer.v | CMP_NOTEQUAL both | the same (35:33) | 12 / 0 of 423 |
| YosysTests/regression/issue_00810/src/skid_buffer_fsm.v | CMP_NOTEQUAL both | the same (64:33) | 12 / 0 of 590 |
| YosysTests/regression/issue_00867/top.v | CMP_NOTEQUAL both | constant at range 25:32: UINT:1024 / INT:1024 | 0 / 0 of 3348 |
| YosysTests/simple/hierarchy/top.v | CMP_NOTEQUAL both | constant at range 81:11: size 64 / 32 | 0 / 0 of 778 |
| YosysTests/simple/hierarchy_error/top.v | CMP_NOTEQUAL both | the same | 0 / 0 of 766 |
| YosysTests/simple/hierarchy_huge/top.v | CMP_NOTEQUAL both | the same | 0 / 0 of 766 |
| u: slang_issues/issue_1883_unexpected_error_when_connecting_packed_struct | CMP_NOTEQUAL both | operand 25:14: constant UINT:2 (`$bits(pkg::st_t)` folded) / sys_func_call $bits | 2 / 4 of 236 |
| u: sv_elab_issues/issue_196_unroll_limit_exhausted_on_constant_function | CMP_NOTEQUAL both | `$ln` argument 15:43: constant REAL:64.0 (`1.0*NUM_OPERANDS` folded) / operation | 2 / 28 of 225 |
| u: sv_elab_issues/issue_38_issue_with_memory_inference_on_variables | CMP_NOTEQUAL both | constant at range 12:17: INT:0 / UINT:0 | 0 / 0 of 279 |
| u: yosys_issues/issue_3618_incorrect_output_when_clog_used_in | CMP_NOTEQUAL both | the func_call `narrow` 17:20 has a ref_typespec (logic_typespec 14:9) in golden, none in ours | 1 / 8 of 182 |
| u: yosys_issues/issue_50_bram_initialization | CMP_NOTEQUAL both | param_assign 467:15: constant UINT:9 (the expression with `log2(...)` folded) / operation | 35 / 81 of 6004 |
| u: sv_tests/unpacked-structures-members-default-value | STRICT_NOTEQUAL both | `assign lo_o = p1.lo` (lo has the member default `= c`, c = 4'h5): golden's Rhs is the constant HEX:5 `4'h5` (9:17), ours the hier_path p1.lo | 4 / 2 of 218 |

### The regrouping, by mechanism

None of the 44 rows and none of the six nested tests has its first difference
at a site of `litAtTarget` (a literal at the target of a net declaration, a
variable's initializer or a continuous assignment of a module or generate
scope). Every first difference is a constant, but written by another step:

| mechanism (Surelog step, lead; exporter function) | rows | nearest row | after it |
|---|---|---|---|
| R: the constant of an elaborated RANGE bound (Surelog: `CompileHelper::compileRange` reduces the bound expression, `ExprEval::reduceExpr`; the value's encoding and size are the reduce's: a parameter read keeps the parameter's own constant, a folded operation is INT/UINT of the expression's size). Ours: the range emission in src/TypeEmit.cpp (`makeTypespec` ranges) writes the slang-evaluated bound as a 64-bit UINT/INT | 11 suite rows (fifo, constadd, param_tern, t_param_func, t_param_package, t_param_wide_io, issue_00867, hierarchy, hierarchy_error, hierarchy_huge) + nested issue_38 | fifo (0/0) | not read |
| P: the constant of a PARAM_ASSIGN (Surelog: `CompileHelper::compileParameterDeclaration` / elaboration's `ElaborationStep::bindParameters` with the Value round trip; ours src/ParamEmit.cpp `tryFoldConst`, `foldSigned9`, `isIntEncoded`, `paramIntEnc`): constant type (defparam3.5, escape1, select3: UINT where ours HEX; 00810 x3: INT `0` where ours DEC `'d0`; t_const_overflow_bad, t_static_elab, t_math_width, t_param_long, t_trace_param), size (param_vec2, pr860, t_inst_dff), value of an override (t_gen_defparam a defparam, t_gen_cond_const), the param constant's typespec (the seven Unisim rows: `localparam X = 0` has golden's ref_typespec to an int_typespec; t_package_dimport a string parameter), the param constant read by a cont_assign (t_param_ceil: golden's constant parented at the cont_assign) | 25 suite rows | defparam3.5 (0/0) | not read |
| F: a CONSTANT FUNCTION CALL or a system query folded in elaboration (Surelog: `CompileHelper::EvalFunc` / `reduceExpr` of a func_call, `$bits`, real arithmetic) | function6, t_func_real_param + nested issue_1883, issue_196, issue_50 | t_func_real_param (1/3) | not read |
| S: the bit select of a parameter folded to a constant (Surelog `reduceBitSelect`) | t_bitsel_enum, t_param_bit_sel | t_bitsel_enum (3/0) | not read |
| D: a port's default value written as the folded value (`input wire x = 1'b0`: golden keeps the literal) | syntax_err09 x2 | 1/1 | not read |
| I: the instance view's continuous assignment (S7 of pass 855: golden writes a fresh cont_assign per instance, its Rhs adjusted at the target; ours shares the definition's) | scope2b | 3/0 | not read |
| M: a macro inside a string literal (Surelog's preprocessor expands it; slang, by IEEE 1800-2017 22.5.1, does not substitute macros inside a string literal): a slang input, not a target | MacroPasteName, t_sys_fread | 0/0 | - |
| U: a read of an unpacked struct member with a member default (golden substitutes the default's constant) | nested unpacked-structures-members-default-value | 4/2 | - |
| T: the typespec of a function call's result (`narrow` with a ranged return) | nested issue_3618 | 1/8 | - |

So the four laws of this pass (the three site merges and the model) are not
expected to convert any of these rows: the measure of the laws is the grid
of pass 855's verifier (tools/probe/v11u855repro, 35 literal forms x 8 sites
x 9 targets, both views): the count of cells where a site reads golden after
and did not before. The rows are named, by mechanism and function, for the
next pass (section "Rows left").

slang v12.3 or Surelog v2.3 moved none of these rows to this pass's ground:
every first difference above is the base's emission of a constant in another
function (R, P, F, S, D, I, U, T) or a preprocessor input (M). No row of the
batch is closer to golden after the pass; no row's database moved (the 44
rows and the six nested tests re-run by `--filter` on the pass's binary give
byte-identical `slang.uhdm` to step 0, both modes).

## The laws (src/ModuleEmit.cpp, `litAtTarget`)

The site's clause text is CALLED, not copied: the ModuleNda arm's 529 / 533
block became the function-local `unszBasedAtTarget529` (verbatim), the 843
literal test `sgnHexOct843`; the GenNda arm, the VarInit arm and the ModuleNda
arm ask them. With `R11U859_OFF` the pass's binary writes the base's bytes on
every cell measured (the 280 cells of v11u855's grid G and the 50 cells of
this pass, both views: 660 runs, 0 differ).

| law | switch | what |
|---|---|---|
| `§ genNdaAsModuleNda859` | `R11U859_GENNDA_OFF` | a generate scope's net declaration (if block, every iteration of a for, every instance) asks the ModuleNda arm with the module body's view; abstains (the base's GenNda arm) where the literal is signed with its sign bit set and narrower than the net |
| `§ varInitAsNda859` | `R11U859_VARINIT_OFF` | a variable's initializer takes the net declaration's clauses: (1) an unsized based literal the base's arms leave unsized, the 529 / 533 clauses; (2) a signed sized hex or octal literal, 843; (3) a signed sized binary literal, adjustSize's binary arm (`slAdjustBinConst`) with adjustSize's `signedLhs` (`adjustSignedLhs859`: an int, logic or bit typespec that is signed), and the literal's own int_typespec unsigned at a target that is not signedLhs; abstains at a real target of an unsized literal and where the sign bit is set and the target is wider |
| `§ xzBinWidensAtTarget859` | `R11U859_XZWIDEN_OFF` | a sized binary literal with an x/z digit narrower than the target widens (adjustSize's x/z arm, `slAdjustBinConst`): the module or generate net's elaborated cell, the variable's initializer where the arms leave it narrower (real, shortreal) |

The fourth law of the brief (one size-adjustment model) is not taken: the
three models (`litAdjustAtTarget843`, `slAdjustBinConst`, `srlgAdjustSize`)
answer the same at every cell the grid has where two of them apply; this pass
calls the one each site already asks and adds no fourth. The third law of the
brief (the generate continuous assignment takes the instance view's resize)
is not taken: golden's 263 Gcao cells that differ are the instance view's
FRESH cont_assign per instance (S7 of pass 855), an object identity the
generate scope's emission does not have (named in "Rows left").

The clauses and their cases: `CLAUSES` (equal cases under
tests/probe/r11u859repro/cases, residues under tools/probe/r11u859repro/cases).

### IEEE 1800-2017 notes (values golden writes that are not copied)

- `wire [7:0] w = 4'shA` (and every wider target): golden writes `HEX:A` at
  the net's size, the value 10; IEEE 1800-2017 11.8.2 / 10.7 sign-extends the
  signed operand to the target's width, -6. The base writes `INT:-6` at the
  literal's size at the module net (§ signExtValueKept843v); no new site
  takes golden's value (N n15 abstains, grid L16 at Mvar stays).
- `wire [39:0] w = 8'sb11110000`, `logic [7:0] v = 2'sb10`: golden's
  "widening quirk" (INT:1035087118335, INT:191: the bits shifted left and
  filled with ones) against the sign extension (-16, -2). The base copies
  that quirk at the module net and in S7; this pass does not extend it to
  the generate net (N n10) or to the variable (V v16).

## The grid (v11u855's cells G, both views, section A of the dump)

Cells per site, base → pass (eq = golden's constant at the site):

| site | NE → eq | eq → NE | NE → NE |
|---|---|---|---|
| Gnda | 84 | 0 | 20 |
| Fnda | 84 | 0 | 20 |
| Mnda | 8 | 0 | 16 |
| Mvar | 58 | 0 | 75 |
| Mca | 0 | 0 | 55 |
| Gvar | 0 | 0 | 361 |
| Gcai | 0 | 0 | 20 |
| Gcao | 0 | 0 | 263 |

The Gnda / Fnda / Mnda cells left are the ModuleNda arm's own (L16 `4'shA`,
L17 `2'sb10`, L33 `8'sb11110000` at a wider or signed net: the IEEE notes;
L33 at a signed 8-bit net: the literal's int_typespec sign). The Mvar cells
left: L16 / L17 / L33 (IEEE), a real target (vt7: golden sizes every literal
at 64; L04-L14, L19, L30, L31, L34, L35), L28 (a time literal `10ns`, not
emitted as a constant at the variable), L03 (`-3` at a byte), L29 (a string
at a byte).

My cells (50, both views): 28 convert to STRICT_EQUAL (N n02 n03 n05 n06
n08 n14; V v01-v04 v07 v09 v10 v12 v13 v15 v17 v19-v24; X x01 x04 x07 x09
x11), 13 stay equal, 9 stay not equal (residues). Objects ours has more often
than both golden and the base (`idlist23` keys with multiplicity, every run
whose database moved: 100 runs of my cells and the neighbours below, 62 of
the grid): 0.

### The neighbouring laws' cells

Every cell (a `dut.sv`) of the probe and evidence directories of passes 424,
414, 503, 529, 533, 546, 585, 592, 835, 843 and 855 (2363 cells, both views,
grid G of v11u855 apart) against the base: no case under tests/probe moves;
17 evidence cells under tools/probe move, each nearer golden:

- STRICT_EQUAL now: v11u546 A/a11_two_insts, r11u855 D1/g D2/g D3/g,
  v11u835 M3/l05_unsized_bin M3/l11_signed_hex, r11u843 N/n14, v11u503
  ZA/d18_ca_netdecl (all generate nets or variables of this pass's clauses);
- not equal, smaller difference: v11u843 T/u01-u05, v01, v03, v04 (8 lines
  of the dump fewer each in the default view, the remaining lines are the
  IEEE abstentions `4'shA`, `4'shF`, `2'sb10`), v11u533 UB/generate (44 → 14
  lines; the remaining difference is the generate cont_assign `assign o1 =
  'b1z`, Gcao).

The first build of law 2 wrote a value neither golden nor the base writes at
`logic [7:0] v = 12'shABC` (843's size with the base arm's signed value,
found on v11u843 T/v01_logic): clause (2)'s cell is final now (case V v24).

### The suites

The surelog and uhdm2rtlil stages on the pass's binary (before the gate):
regressions=0, conversions=0 in both. No suite row's status moves: the sites
these laws reach (a generate scope's net declaration, a module variable's
initializer, a narrower x/z binary literal) are not the first difference of
any open row.

## Residues (tools/probe/r11u859repro/cases)

| case | what | owner |
|---|---|---|
| N n09 `8'sb11110000` at a generate `wire [7:0]` | value right (INT:240), the literal's int_typespec keeps vpiSigned:1 where golden clears it (adjustSize's `!signedLhs` arm at a net) | the net's typespec half of clause (3), next pass |
| N n10, n15 | the IEEE abstention | not a target |
| N n11 `localparam int P = 300; wire [7:0] w = P` in a generate block | the read stays a ref_obj; golden substitutes the parameter's constant (`substNdaParamRefs` runs at the module body only) | next pass |
| V v06 `real v = 'b101` | golden size 64 at a real target | next pass (a real target's clause) |
| V v16 | the IEEE abstention | not a target |
| V v18 a generate block's variable | the generate scope's variable is emitted by emitGenScopes, not the VarInit site (grid Gvar, 361 cells) | next pass: Gvar asks VarInit |
| X x05 `4'sbx10z` at `wire [7:0]` | the value widens with the sign digit; the literal's int_typespec and the cont_assign's order differ | next pass |
| X x08 a packed struct net | the struct typespec of the net is another difference (not the constant) | next pass |

## Rows left (for the next pass)

Every batch row stays (step 0's table): R ranges (src/TypeEmit.cpp
`makeTypespec`, the bound constant), P param_assign constants (src/ParamEmit.cpp
`tryFoldConst`, `foldSigned9`, `isIntEncoded`, `paramIntEnc`), F folded
function and system calls, S folded bit selects of parameters, D port
defaults, I the instance view's fresh cont_assign (S7), U the struct member
default, T a func_call's typespec; M is slang's input (not a target).

No independent verifier has run on this pass yet (the verifier of pass 859
is the next seat).
