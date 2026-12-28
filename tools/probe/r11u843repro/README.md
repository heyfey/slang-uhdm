# Pass 843 (implementer): the batch rows whose first difference is a constant's size or text

Base: the master's scratch commit b87a18fee4 (pushed head 85795e2661 plus
pass 845 as verified). Rows: the 62 batch rows of the brief (the Surelog
suite's `-batch` commands) and the two nested tests of uhdm2rtlil it names
first. Direction everywhere: LHS, `-`, `<`, golden = Surelog v2.3; RHS,
`+`, `>` = ours.

## 0. Step 0 (written before any source edit)

### 0.1 The rows on the base binary, both modes

Measured with the base binary through `scripts/verify_golden.py --filter`
(the gate's own command lines), golden from the cache or, for the Unisim
rows, built by the harness; uhdm-cmp, then the strict comparator; key
distance = idlist23 keys only golden has / only ours has. Our binary,
uhdm-dump and both comparators exit 0 on every row (uhdm-cmp's 255 is
"not equal"). The 15 Verilator rows have no testflags row (the test
suppresses UHDM output); every other row reads the same in both modes.

| row | cmp | keys g/o | first difference (golden / ours) |
|---|---|---|---|
| Icarus constadd | NE | 0/0 | range bound `'d4 + 'b110`: INT:10 size -1 const 7 / UINT:10 size 64 const 9 |
| Icarus param_band, param_bor | NE | 0/0 | `parameter A0 = & 4'b1111` value: UINT:1 size 1 / size 64 |
| Icarus param_binv | NE | 0/0 | `parameter A0 = ~(4'b1010)`: UINT:5 size 4 / size 64 |
| Icarus param_tern | NE | 0/0 | range bound `[PARM16:0]`, `PARM16 = PARM08 << 1`: size 33 / 64 |
| Icarus pr860 | NE | 0/0 | `parameter M = (!ABS) ? 7 : WIDTH_IN` value: size 64 / 32 |
| Verilator t_flag_werror, t_flag_wfatal | NE | 0/0 | `wire [3:0] foo = 6'h2e`: HEX size 4 / size 6 |
| YosysTests simple/hierarchy, hierarchy_error, hierarchy_huge | NE | 0/0 | range bound `[s-1:l]` of an instance with `#(4)`: UINT:0 size 64 / size 32 |
| Icarus param_vec2 | NE | 0/0 | `parameter [s_ack-1:0] Ack_Wait = 2'b 00` (int typespec): `2'b00` size 2 / `3'b00` size 3 |
| Verilator t_const_overflow_bad | NE | 0/0 | an overflowing decimal literal at an `int` parameter: INT:0 size 201 / DEC text size 201 |
| Verilator t_gen_defparam | NE | 0/0 | a defparam's value: UINT:10 / UINT:8 |
| Verilator t_math_width | NE | 0/0 | `parameter [3:0] A_W4 = A_ONE` (`A_ONE = '1`): UINT:15 / BIN `'b1` |
| Verilator t_param_long | NE | 0/0 | a 256-bit HEX parameter value: HEX text / decimal text |
| Verilator t_param_wide_io | NE | 0/0 | a range bound of a 97-bit parameter: BIN size 97 / UINT:6 size 64 |
| Verilator t_vlt_warn | NE | 0/0 | `reg w = 2'b11`: BIN:1 size 1 decompile `1` / `2'b11` size 2 |
| Yosys(TestSuite) asicworld lfsr_updown (2) | NE | 0/0 | `` `WIDTH'b01100011`` (macro `8 `): decompile `8 'b01100011` (the space kept) / `8'b01100011` |
| Yosys(TestSuite) simple/macros (2) | NE | 0/0 | `` `SIZE'ha``: decompile `4 'ha` / `4'ha` |
| Yosys(TestSuite) asicworld v2k_reg (2) | NE | 0/0 | `8'shF0` at a continuous assignment: HEX `8'shF0` / INT:-16 |
| Icarus string4 | NE | 0/1 | `assign A = "hi"` (A 32 bits): STRING size 32 / 16 |
| Unisim BUFG_GT, BUFG_PS | NE | 2/0 | `reg [144:1] X_REG = X;` X a string parameter: STRING size 144 / 80, 120 |
| YosysTests issue_01243 | NE | 1/1 | `reg [1:0] r = (1'h0)`: HEX size 2 / 1 |
| Icarus scope2b | NE | 3/0 | `assign q = 1` to an implicit net: UINT:1 size 1 / size 64 |
| Unisim DSP_MULTIPLIER | NE | 3/0 | `reg [16:1] X_REG = X;` string: 16 / 8 |
| Verilator t_param_func, t_param_package | NE | 4/0 | a range bound read from a parameter: size 32 / 64 |
| Verilator t_gen_cond_const | NE | 2/2 | a gen-scope param_assign at another place (golden 50:13, ours 22:15) |
| Verilator t_sys_fread | NE | 67/67 | an undefined macro in a string: golden `SURELOG_MACRO_NOT_DEFINED:TEST_OBJ_DIR!!!` / `` `TEST_OBJ_DIR`` |
| Yosys(TestSuite) errors/syntax_err09 (2) | NE | 2/2 | an ANSI port default `input wire x = 1'b0`: BIN `1'b0` / UINT:0 size 64 |
| Verilator t_inst_dff | NE | 3/5 | `parameter RESET = {WIDTH{1'b0}}`: `'b0` size -1, no typespec / size 32 with a logic_typespec |
| Unisim BUFCE_LEAF, BUFCE_ROW, BUFGCE | NE | 9/0, 9/0, 11/0 | `reg [40:1]` / `[64:1] CE_TYPE_REG = CE_TYPE` string: 40, 64 / 32 |
| Verilator t_package_dimport | NE | 3/8 | a package parameter's value: STRING `""` / UINT:10 |
| YosysTests issue_00810 (3 rows) | NE | 12/0 | an `int` localparam `= 1'd0`-style value: INT:0 const 7 / DEC `'d0` const 1 |
| Zachjs cache_request | NE | 6/7 | INT:0 size 64 / BIN 32 zeros |
| Unisim VCU, JTAG_SIME2, BUFGCE_DIV, ODDRE1, DSP_A_B_DATA, DSP_OUTPUT, DSP_PREADD_DATA, BUFGCTRL, DSP_ALU, DSP48E2 | NE | 15/0 to 100/0 (JTAG 10/6) | `reg [w:1] X_REG = X;` (JTAG: `reg [14*8:0] n = "TestLogicReset"`): STRING size w / the string's own |
| Verilator t_gen_cond_bitrange | NE | 2/28 | as t_gen_cond_const |
| Unisim FIFO18E2, FIFO36E2 | NE | 31/20, 40/23 | `localparam [64:1] X_REG = X` (string): STRING size 64 / 32 |
| YosysTests picorv32, issue_00935 | NE | 116/58 | `parameter [31:0] P = 32'h 0000_0000`: HEX / UINT:0 |
| Unisim FIFO18E1, FIFO36E1 | NE | 174/63 | a 72-bit parameter value: BIN / HEX size 72 / UINT:0 size 64 |

The two nested tests of uhdm2rtlil (both modes, same reading):

| row | cmp | keys g/o | first difference |
|---|---|---|---|
| sv_elab_issues/issue_38 | NE | 0/0 | range bound reading `localparam integer NB = N == 1 ? 0 : $clog2(N)-1`: INT:0 size 32 const 7 / UINT:0 (pass 845's residue 2, its t01) |
| yosys_issues/issue_3618 | NE | 1/8 | the inner func_call `narrow(X)` of `assign o = to_int(narrow(X))`: golden a ref_typespec to the function's logic_typespec / none |

Slang v12.3 or Surelog v2.3: every batch row was first measured on the
v12.3/v2.3 matrix (the gate's coverage correction made each command a
row); none is a row the pin move opened.

### 0.2 The regrouping by mechanism

| mechanism (Surelog step: a lead; golden judges) | rows | nearest | after it |
|---|---|---|---|
| M1 a constant at a continuous assignment or a net declaration assignment re-sized at the target: `UhdmWriter::writeCont_assign` hands the reduced Rhs to `CompileHelper::adjustSize(tps, ...)` (UhdmWriter.cpp:2172, :2290; CompileHelper.cpp:4539), tps the Lhs's own typespec (a net declaration) or the typespec of the net or variable the Lhs name binds to in the MODULE (`bindVariable`, CompileStmt.cpp:3551); a string constant takes the target's size in place (adjustSize's value-less arm), a HEX constant its size, a BIN constant narrower than the target keeps its low digits (exporter: the net-declaration emission and the cont_assign emission of `emitContAssigns`, ModuleEmit.cpp; the generate-scope twin at ModuleEmit.cpp:53330 sizes a string literal at the Lhs for every gen-scope Lhs) | 16 Unisim string rows, string4, JTAG_SIME2, t_flag_werror, t_flag_wfatal, t_vlt_warn, issue_01243, scope2b (a UINT at an implicit net), FIFO18E2, FIFO36E2 (the param_assign twin, NetlistElaboration's adjustSize) | string4 (0/1), t_flag_* (0/0) | the Unisim rows: further keys (9 to 100 golden-only); to be read after the law |
| M2 the size of a folded integer value: ExprEval's per-operator size (a reduction 1, `~` the operand's, a shift the operand's plus the amount, a conditional 64) and the size a range bound's constant keeps (exporter: ParamEmit's value encoding, `foldSigned9` and its twins, and the range-bound emission) | constadd, param_band, param_bor, param_binv, param_tern, pr860, hierarchy (3), t_param_func, t_param_package, t_param_wide_io, issue_38 | param_band (0/0) | to be read |
| M3 a literal's own text kept as its decompile: a macro-pasted size with a space (`8 'b...`), a HEX parameter value (`32'h 0000_0000`, 256-bit HEX), a signed HEX at a cont_assign (`8'shF0`) (exporter: the literal encoder) | lfsr_updown (2), macros (2), v2k_reg (2), t_param_long, picorv32, issue_00935, FIFO18E1, FIFO36E1, param_vec2, issue_00810 (3), t_math_width, t_const_overflow_bad | lfsr_updown (0/0) | to be read |
| M4 an ANSI port's default value | syntax_err09 (2) | | |
| M5 a replication parameter value's size and typespec | t_inst_dff | | |
| M6 others: a defparam's value (t_gen_defparam), a gen-scope param_assign's place (t_gen_cond_const, t_gen_cond_bitrange), an undefined macro in a string (t_sys_fread: Surelog's text), a package string parameter (t_package_dimport), cache_request, a func_call's typespec (issue_3618) | 7 | | not taken first |

Order taken: M1 (the most rows, one Surelog step: adjustSize at the
assignment's target), then M3 and M2 as far as the time allows.

## 1. The laws

Three laws, each at the function the mechanism goes through, each a rule of
golden measured on the grids below and switched off by its own variable
(with every switch set the databases of all 97 cells of this pass, both
views, are byte-identical to the base's).  The clauses and their pairs are
in `CLAUSES`.

### 1.1 § litAdjustAtTarget843 (R11U843_LITADJ_OFF)

`CompileHelper::adjustSize` (third_party/Surelog/src/DesignCompile/
CompileHelper.cpp:4539-4776) re-sizes IN PLACE the constant
`UhdmWriter::writeCont_assign` (UhdmWriter.cpp:2106-2290) hands it, at the
typespec of the assignment's target: the Lhs's own typespec for a net
declaration assignment, else the typespec of the net or variable
`bindVariable` (CompileStmt.cpp:3551) finds for the Lhs name, which looks in
a module's nets and variables only.  Golden, on the grids N (net declaration
assignments), A (explicit assignments), S (strings), I (interfaces and
instances):

- a sized HEX or OCT literal takes the target's size, narrower or wider; its
  text stays (N n01 `wire [3:0] w = 6'h2e` size 4, n02, n05; A a01 a02 a05;
  a signed one `4'shA` too, which the base re-encoded as INT, N n11 n17, A
  a11 a24, where `4'sb1010` keeps the base's encoding, n19);
- a sized BIN literal wider than a four-state (logic) target keeps its low
  digits and decompiles as the bare digits (N n03 `reg w = 2'b11` `BIN:1`,
  n10 n15, A a03 a10); narrower it is unchanged (n04, a04), into a `bit`
  target unchanged (a23);
- a string literal takes the target's size (A a16 a22, S s01-s03 s06 s08
  s09 s11 s14 s16-s22, s28 from a macro), and so does a variable's string
  initializer (S s12 wider, s25 narrower; a `string` variable keeps 8 bits a
  character, s23);
- a DEC literal is unchanged (N n06 n07, A a06);
- only a constant whose value `ExprEval::get_value` reads is re-sized (every
  arm of adjustSize stands under `!invalidValue`): a string of more than 32
  characters keeps its size (S s27 against s26), a HEX or OCT literal with
  an x or z digit too (pass 503's cases r11u503 XZ z11, v11u503 ZA d01 d02);
- the target is found only for a plain name (a part-select keeps the
  literal, A a19), declared in a module body (an interface body keeps it,
  I i01 i02), with a typespec (an implicit net keeps it, A a25 a26); in a
  generate scope the elaborated cell sizes at a target of the module body
  (A a17) and keeps the literal for a target declared in the generate block
  (A a18, a20 a string);
- the instance view holds the definition's constant for a string literal as
  it already did for a based literal: one object for every instance (S s17
  two instances, I i03 i04; the base folded the string to a fresh UINT in
  each instance).

Sites: the net declaration assignment and the cont_assign install of
`emitContAssigns` (ModuleEmit.cpp), the same two of `emitGenScopes`, the
instance view's share of a literal Rhs (`!signExt9` arm), the variable
initializer emission; the rule itself is `litAdjustAtTarget843` and
`litValued843` (EmitHelpers.h); the target is `caLhsAdjustBind106`'s.

The older law this one takes over: the generate-scope string rule (no law
name; the wave-62 commit 26168bc8f6, "string-param folds to a STRING
constant sized at the LHS width in gen-scope CAs", ModuleEmit.cpp at
`A gen-scope CA RHS that is a bare STRING LITERAL is sized to the LHS
width`) sized every gen-scope string at the Lhs; under this switch it
abstains for a target declared in the generate block and for a string of
more than 32 characters (golden A a20, S s18).  Its own text is unchanged.

### 1.2 § macroSizeBlankKept843 (R11U843_MACROSIZESP_OFF)

A based literal whose size is a macro (`` `W'b01100011``) decompiles as the
preprocessed text: Surelog pastes the macro body with the blanks that
follow its last token on the `define line, before a line comment or the
line end, so `` `define W 8 // c`` gives `8 'b01100011` (golden M m03, m10
three blanks, m11 a parameter value, m12 a HEX), `` `define W 8// c`` and
`` `define W 8`` none (m08, m02 m05 m06), a size passed as a macro argument
none (m07).  The line-end form is the rows' own (asicworld lfsr_updown,
`` `define WIDTH 8 `` with a trailing blank, which the tools of this
session cannot write into a case).  A blank between a written size and its
tick is still dropped (§ sizeTickSpaceDropped403).  Site: the IntegerLiteral
arm of `emitExpr` (ExprEmit.cpp); the rule is `macroSizeBlank843`
(EmitHelpers.h).

### 1.3 § unaryFoldOperandSize843 (R11U843_UNARYSIZE_OFF)

An untyped parameter whose initializer is a unary bitwise or logical
operator over a sized literal folds at UHDM ExprEval's own size:
vpiBitNegOp takes the reduced operand's vpiSize (UHDM templates/
ExprEval.cpp:5344-5376), vpiNotOp and the reductions 1 (:5382-5395,
:5419-5436); that is slang's type of the parameter.  Golden P p01 `&
4'b1111` 1, p08 `^`, p09 `!`, p10 `|`, p02 `~(4'b1010)` 4, p04 `~(8'd5)` 8,
p12 a parameter port, where the base wrote 64; a binary operator keeps its
own rule (p03 p06), a parameter operand already read right (p11).  Site:
the param_assign size choice of `emitParameters` (ParamEmit.cpp).

### 1.4 Grid counts (both views alike)

90 cells a view (A, I, M, N, P, S): right on the base 30, right after 84,
right on the base and wrong after 0.  Objects that neither golden nor the
base has (idlist23 keys, multiset): 0 in every cell.  The six cells left
wrong are the abstentions of `CLAUSES` (n14, p05, p07, s05, s15, s24).

## 2. The rows

The surelog stage on the final binary: 57 conversions, 0 regressions, no
row outside the brief's moved.  The uhdm2rtlil stage: 6 conversions, 0
regressions, of which 4 are the base's (slang_issues issue_1759 and
sv_tests parameter_range, both modes, pass 845) and 2 this pass's
(sv_tests debug-directives, both modes: a `__FILE__` string of more than 32
characters at a 2048-bit target, which golden keeps at its own size; the
base's difference was the strict comparator's `file`).

| row | modes | result | law |
|---|---|---|---|
| Icarus param_band, param_bor, param_binv | 2 each | EQUAL | unaryFoldOperandSize843 |
| Icarus string4 | 2 | EQUAL | litAdjustAtTarget843 |
| Unisim BUFG_GT, BUFG_PS, DSP_MULTIPLIER, BUFCE_LEAF, BUFCE_ROW, BUFGCE, VCU, JTAG_SIME2, BUFGCE_DIV, ODDRE1, DSP_A_B_DATA, DSP_OUTPUT, DSP_PREADD_DATA, BUFGCTRL, DSP_ALU, DSP48E2 (16) | 2 each | EQUAL | litAdjustAtTarget843 |
| Verilator t_flag_werror, t_flag_wfatal, t_vlt_warn | 1 each | EQUAL | litAdjustAtTarget843 |
| YosysTests issue_01243 | 2 | EQUAL | litAdjustAtTarget843 |
| Yosys(TestSuite) v2k_reg (2 rows) | 2 each | EQUAL | litAdjustAtTarget843 (signed HEX kept) |
| Yosys(TestSuite) lfsr_updown, macros (4 rows) | 2 each | EQUAL | macroSizeBlankKept843 |

30 rows, 57 row-modes.  The 32 rows left keep their step-0 first
difference (0.1), each a mechanism of its own:

| row(s) | first difference left | mechanism | minimal source |
|---|---|---|---|
| constadd | range bound `'d4 + 'b110`: INT size -1 / UINT 64 | M2: an unsized fold in a range keeps INT | cases/R/constadd |
| param_tern | `[P16:0]`, `P16 = P8 << 1`: size 33 / 64 | M2: a shifted parameter's size in a range | cases/R/param_tern |
| pr860 | conditional parameter value: size 64 / 32 | M2: a conditional fold | none reproduces on a cut (the row's own text) |
| hierarchy, hierarchy_error, hierarchy_huge | range bound of an instance with `#(4)`: 64 / 32 | M2 | none reproduces on a cut |
| t_param_func, t_param_package | range bound from a parameter: 32 / 64 | M2 | none reproduces on a cut |
| t_param_wide_io | range bound of a 97-bit parameter: BIN 97 / UINT 64 | M2 | cases/R/t_param_wide_io |
| param_vec2 | `parameter [s-1:0] P = 2'b 00` (int typespec): `2'b00` / `3'b00` | M3: the literal's text at a ranged parameter | cases/R/param_vec2 |
| t_math_width | `parameter [3:0] A_W4 = A_ONE` (`'1`): UINT:15 / BIN | M3 | cases/R/t_math_width |
| t_param_long, t_const_overflow_bad, picorv32, issue_00935, issue_00810 (3), FIFO18E1, FIFO36E1 | a typed parameter's literal value: golden's text or INT / ours re-encoded | M3: a typed parameter's literal | none reproduces on a cut |
| FIFO18E2, FIFO36E2 | `localparam [64:1] X = "NONE"`: int typespec / string typespec | the parameter's typespec | cases/S/s05 |
| scope2b | `assign q = 1` at an implicit net: UINT size 1 / 64 | an unsized decimal at an implicit net | none reproduces on a cut |
| syntax_err09 (2) | ANSI port default `1'b0`: BIN / UINT 64 | M4 | cases/R/syntax_err09 |
| t_inst_dff | `{WIDTH{1'b0}}` parameter | M5 | none reproduces on a cut |
| t_gen_defparam, t_gen_cond_const, t_gen_cond_bitrange, t_sys_fread, t_package_dimport, cache_request | as in 0.1 | M6 | not cut |
| issue_38, issue_3618 (uhdm2rtlil, nested) | as in 0.1 | M2 (pass 845's residue), a func_call's typespec | not cut |

## 3. Residues and abstentions

The abstentions are the `A` lines of `CLAUSES`: a BIN literal with x or z
digits (n14: golden pads it through adjustSize's x/z arm at the target
width, `8'b0000001x`), a typed parameter's unary fold (p05: golden folds
`~` at the operand's 4 bits, value 5, ours at 8, value 245), an unsized
operand (p07), a string concatenation (s15: golden folds it to one STRING
constant), a ranged localparam with a string value (s05: golden's typespec
is int), an `int` variable's string initializer read by an assignment
(s24: golden parents the constant at the assignment; its size this law
moved).  A block comment after a `define body (m09) is rejected by Surelog.
No Surelog bug was found.  No independent verifier has run on this pass
yet.
