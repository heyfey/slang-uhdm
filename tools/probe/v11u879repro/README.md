# Pass 879 (verifier): the constant of a parameter that reads another

Direction everywhere: LHS, `-`, `<`, golden = Surelog v2.3; RHS, `+`, `>` = ours.

Base: the pushed head f33ea0ec70 (passes up to 876). The implementer's patch
(written on the head before pass 876) was moved onto it with `git apply -3`
without a conflict marker. Cell runner: both views (d: default, e:
`--elabuhdm`), the harness's accept options, exit status of our binary, of
`uhdm-dump` and of both comparators recorded per cell; object keys by
idlist23 (lcobjects.sh).

## Verdict

| law | verdict | site | written twice? |
|---|---|---|---|
| § realChainReadConst879 | ACCEPT | src/ParamEmit.cpp emitParameters (after elabRealExprParamValue584), predicate realChainSrc879, also asked by realParamVarInitConst875 (src/ModuleEmit.cpp) | the same statement as elabWholeRealParamInt582 (a real literal) and elabRealExprParamValue584 (a real operation): three arms of one rule, "the reader's constant is the source's settled constant resized at the reader's type", each at its own expression form; not merged (below) |
| § readerAdjustSize879 | ACCEPT | src/ParamEmit.cpp, the substitution arm of pass 9 (`r9psc`) beside untypedRefTakesSourceSize871; queue settledSize879 drained in drainPaNameCopySrc38 | the integral side of the same rule: untypedRefTakesSourceSize871 writes the untyped reader's width, this law the typed / ranged reader's and the settled -1 |
| § rangedStrLitElabWidth879 | ACCEPT | src/ParamEmit.cpp after elabStrLitParamDeclWidth; settledSize879 | the implicitly typed form of elabStrLitParamDeclWidth (typed parameters): one rule ("a string literal's constant takes the declared width") at two sites; the string clause of § readerAdjustSize879 is the reader's side of it |
| § realCaArm879 | ACCEPT-WITH-FIX | src/ModuleEmit.cpp emitContAssigns, the real right-side fold; asks surelogArm584 through surelogArm879 | not twice: it asks the one arm function of elabRealExprParamValue584 |
| § realCaArmLhsWidth879v (mine) | new | src/ModuleEmit.cpp, inside § realCaArm879 | the rule the base already writes for an integer operation's fold at the left side (C2 `*_iop`, base right) |

Fix: § realCaArmLhsWidth879v (`R11V879_CALHSWIDTH_OFF`, `R11V879_OFF`): the
integer constant of § realCaArm879 takes the width of an integral left side
(golden `assign o = P * 1000` INT:2000 at 8 into `logic [7:0]`, 16, 32 into
`int` / `integer`, 1 into `logic`, 64 into `[63:0]`; a real left side 64).
The implementer's law wrote 64 everywhere: kind and decompile golden's, size
the base's (21 cells of C / C2, both views, now STRICT_EQUAL; no other cell
moves: the implementer's 51 cells and every other grid cell are byte for byte
rebased.bin's). No break (a cell right on the base and wrong on the patch) was
found on 372 + 102 + 14 grid runs; no object key neither golden nor the base
has except the implementer's named X/a09 (below).

Comments: every comment of the pass that cited Surelog's source as the proof
(NetlistElaboration::elab_parameters_, CompileHelper adjustSize, "the arm
Surelog's ExprEval takes") is reworded to what golden shows; the stale queue
name `strLitWidth879` in a comment is `settledSize879`.

## (0) The deaths

The implementer's "4 deaths in 423's residue cases" are
tools/probe/r11u423repro/evidence/residue_cases/g1a and g1b, both views,
exit status 4 on base and patch alike: `slang-uhdm: unsupported constructs
encountered: element select base` (uhdm_main.cpp: the database IS written,
exit 4 reports an unsupported construct). Not a signal, not exit 5, not an
exception: not a death in the sense of results/known_deaths.txt; Surelog
rejects both sources (their README). The two databases are byte for byte the
base's. Its nb.sh counted every status above 1 as "DEATH" (also exit 4 of
r11u294 dc11, v11u294 vd12, v11u511 cp10 / if13, exit 3 of v11u511 te04:
slang's rejection, and exit 5 of v11u511 cq04: the listed slang death). Our
binary dies on no cell of this pass, of mine or of the neighbours.

## Merge

rebased.bin against the implementer's final.bin on its 51 cells, both views:
102 of 102 runs byte-identical; 35 cases STRICT_EQUAL in both views; 16
residues as named. Every switch of the pass set (and `R11U879_OFF=1`): 102 of
102 runs the base's bytes.

## (a) The table: source x reader x read (elaborated view)

Cells tools/probe/v11u879repro/cases/A (22 sources x 12 readers, unread), F
(4 sources x initializer form x place), W (5 sources x 12 reads), R (chains,
order). Per param_assign golden / base / patched (`=` all golden's, `N`
patched golden's and base not, `x` neither). Summary, elaborated view (the
definition view keeps the reference everywhere, in golden and ours):

| source | untyped | real | realtime / shortreal | integer / int | `[7:0]` `[63:0]` `signed [7:0]` (ranged untyped) | `logic [3:0]`, typedef t16 |
|---|---|---|---|---|---|---|
| real 2.5, -2.5, 1.0/4, untyped 2.5 | G REAL:%f 64 no ts; N | G REAL 64 ts real; N | G REAL 64 ts own kind; x (base ref) | G REAL 64 ts own; N | G REAL 64 ts int; x (abstains) | G REAL 64; N |
| real 2.0, 1.5*2, -2.0, untyped 3.0 | G UINT/INT 64; N | 64; N | 64 / 32; x | 32; N | 8 / 64 / 8; x | 4 / 16; N |
| real 5.0e9, 1.0e17 | G UINT 64; N | 64; N | 64 / masked 32; x | masked at 32 (705032704); N | masked (0); x | masked (0, 61952); N |
| integer 5, `integer` 12, `'d7`, `16'd500`, `[7:0] 8'd200` | G the source's kind at the reader's width; `=` except `[63:0]` (N) and the unsized untyped reader (-1: N) | = | x (base's typespec kind) | = | `[63:0]` N, others = | = |
| `8'hA5` | = (8) | G `64'hA5` 64; x | x | G `32'hA5`; N (integer) = (int) | `[63:0]` `64'hA5` N; `[7:0]` = | narrower `4'hA5`: x (abstains) ; t16 N |
| `'h1f` | G `'h1f` -1; N | = | x | = | G `64'h1f` / `8'h1f`; x (abstains: unsized) | = |
| `4'b1010` | = (4) | G 4; x | x | G 4; N | G 4; N | = |
| `64'h1_0000_0000` at a narrower reader | = | = | x | G `32'h100000000` 32; x | G `8'h100000000` 8; x (abstains: narrower) | x |
| `8'shF0` | G 32 (!); x (base 8) | x (base ref) | x | G `32'hF0`; moved toward golden (typespec kind is golden's `int` for every reader: not this law) | `[63:0]` N | narrower x |
| `"AB"` | = | = | x | = | `[63:0]` N | = |
| `-3` | = | x (base ref) | x | = | = | = |

Golden's rule, one sentence per column: the reader's elaborated constant is
the source's settled constant (value, constant type, decompile) resized at the
reader's declared type: untyped keeps the source's width (an unsized based
literal settles at -1, a real at 64), `real` / `realtime` 64, `shortreal`,
`integer`, `int` 32, a range or a typedef its width (UINT masked to it, a HEX
decompile re-rendered at it, a BIN narrower than it kept at its own width); a
value with a fraction is REAL at 64 whatever the reader.

Initializer form (F): `(P)` and a conditional arm are the bare read (golden
the source's constant; the law takes `(P)`, the arm is condArmRefCopiesConst871's
ground and stays open for a real source); `P + 0` and `-P` are folds (golden
UINT / INT of the value: `-P` of `8'hA5` INT:-165 at 8 for the untyped
reader, the base UINT:91 64: open, not this pass). Two and three hops: golden
the source's constant at every hop; the law follows them (F hop3, R o01, o05,
W2 r20_chain2), except a ranged reader of a real whole source at the first hop
(W1, the ranged abstention) and `[63:0] W2 = W1` over a fraction (golden REAL,
base UINT:3: the base's substitution arm, open).

Place: a module, a module instantiated twice with an override, a defparam'd
source: the law gives golden's per-instance value (F r20_sub_override,
r20_defparam). An interface: golden is the module's constant when unread
(F r20_iface), shared with the reading continuous assignment when read (x08):
the law abstains on both (a gap on the unread side). A generate block: ours
writes no elaborated param_assign for the block's own parameters (F *_genif,
*_genfor: a missing structure of the base, not this law). A package reader
(`localparam real X = pk::R`): abstains, golden the constant. A class: golden
writes no elaborated copy; nothing to compare.

Reads (W, source `'h1f`, reader untyped): not read, read in a procedural
assignment, a generate condition, another parameter's initializer, a range
bound, `$display`: golden -1, the law -1. Read as the bare right side of a
continuous assignment: golden the assignment's width (8, 32, 64; two
assignments of 8 and 64: 64), the base and the law the same (abstention).
Read as an operand of a comparison in a continuous assignment, or as a port
actual: golden -1, the law abstains at the base's 32 (W/u1f_cmp, u1f_port).
So "abstains on a reader the body reads" is wider than golden's boundary:
golden's boundary is the bare right side of a continuous assignment, which
SHARES the reader's constant and sizes it; the read predicate the law asks
(paramNameIsRead / paramCaFoldRead) is a list of positions that also holds
the operand and the port. Named gap, residues W/u1f_cmp, W/u1f_port. For
`8'hA5` at `[63:0]` and the real sources, every read position above gives
the same constant (W: 31 cells STRICT_EQUAL on the patch).

### One function?

The statement exists three times in code: elabWholeRealParamInt582 (a
literal), elabRealExprParamValue584 (an operation, surelogArm584),
§ realChainReadConst879 (a bare read, realChainSrc879) for the real side;
the substitution arm of pass 9 with untypedRefTakesSourceSize871 and
§ readerAdjustSize879 for the integral side; boundReadsParamConst863 and
realParamVarInitConst875 copy the settled constant to a bound and a
variable. The function that would answer every site is "the settled constant
of parameter P at a reader of type T" (source constant from elabParamPa, then
the resize of the table above). realChainSrc879 is only the source lookup of
one form; surelogArm584 is the one arm function (asked by 584 and 879). The
merge is not small (seven sites, three of them drained at the end of the
design, each with its own abstentions): not done; the table above and this
paragraph are the delivery for the merge pass.

### The order of the drains

drainPaNameCopySrc38 runs, at the end of the design, in this order: (1)
settledSize879 (§ rangedStrLitElabWidth879's range widths, then
§ readerAdjustSize879's -1, in the order the readers were written, which is
declaration order), (2) drainBoundReadsParamConst863 (a range bound copies
the param_assign constant: value, decompile, type AND size), (3)
drainRealVarInit875 (a variable initializer copies it likewise). The order is
required: 863 and 875 copy the size of a param_assign constant that (1)
settles, so (1) first (R/o04 `logic [B:0] v` with B = A = `'h3`: golden's
constants of A and B -1, equal on the patch). Inside (1) a chain reader asks
its source's constant to be -1 already, so a source is settled before its
reader: declaration order gives that in a module (R/o01, a three-hop chain,
-1 at every hop). It breaks where the order is not the chain's: a reader
declared BEFORE its source (slang accepts the forward reference, R2/o10:
golden -1, ours the base's UINT:31 at 32, abstains) and a chain whose middle
reader a continuous assignment shares (R/o02: golden -1 for the last reader,
ours 32 because the middle constant is 8). Golden's value does not depend on
the order in any of these cells: the design-final moment is our writing order,
not golden's boundary.

## § realCaArm879: the values (elaborated view, cells C, C2, C3)

P = 2.0, Q = 3.0, F = 0.5, B = 1.0e10, N = -4.0, U = 6.0 untyped, K = 7;
left side `logic [63:0]` unless named.

| right side | golden | base | patched | IEEE value | verdict |
|---|---|---|---|---|---|
| `P * 1000` | INT:2000 64 | REAL:2000.0 | INT:2000 | 2000 | form, copied |
| `P * Q` | INT:6 | REAL | INT:6 | 6 | copied |
| `P + Q` | UINT:5 | REAL | UINT:5 | 5 | copied |
| `P - 5`, `5 - P`, `-P` | INT:-3, INT:3, INT:-2 | REAL | same as golden | same | copied |
| `(P + 1) * 2`, `C * 3` (C = P), `U * 4` | INT:6, INT:6, INT:24 | REAL | golden's | same | copied |
| `F + P`, `2.0 * P`, `P * 1000.0`, `F * 1000` | REAL:2.5, 4.0, 2000.0, 500.0 | = | = | = | the law abstains, golden the real arm |
| `B * 1` (1e10) | INT:10000000000 | REAL | REAL (abstains: beyond 2^31) | 1e10 | gap (value agrees) |
| `B * B` | INT:7766279631452241920 | REAL:1e20 | REAL (abstains) | 1e20 | golden's value wraps at 2^64: a wrong VALUE, not copied |
| `Q / 2` | INT:1 | REAL:1.5 | REAL:1.5 (abstains) | 1.5 | golden truncates: a wrong VALUE, not copied |
| `P / 2` | INT:1 | REAL:1.0 | REAL:1.0 (abstains) | 1.0 | gap (value agrees) |
| `P ** 2` | INT:4 | UINT:4 | UINT:4 (abstains) | 4 | gap (form) |
| `P > 1` | 1'b1 size 1 | = | = | 1 | not the law |
| `(P > 1) ? P : Q` | UINT:2 unlocated | UINT:2 located | = base | 2 | another law's |
| `N * 2`, `N + 1` | INT:-8, INT:-3 | REAL | REAL (abstains: N = -4.0 is a unary operation, not a real literal) | same | gap |
| `P * K` | INT:14 | REAL | REAL (abstains: K integer) | 14 | gap |
| overridden instance `P * 1000`, P = 3.0 | INT:3000 | REAL | REAL (abstains) | 3000 | gap |
| real variable `r * 1000`, function result `f() * 1000`, real port | REAL / REAL / operation | operation / UINT / = | = base | | not the law (no parameter) |
| left side `logic [7:0]`, `[15:0]`, `int`, `integer`, `logic`, `signed [7:0]` | INT at 8, 16, 32, 32, 1, 8 | REAL 64 | INT at the width (§ realCaArmLhsWidth879v) | | the size is the form the base writes for `K * 1000` there |
| left side `real` | INT 64 | REAL 64 | INT 64 | | copied |

Where the law fires the value is the IEEE 1800-2017 11.3.1 real value
(whole, below 2^31), so only the form (UINT / INT against REAL) is copied.
Where the two arithmetics differ (a product beyond 2^63, a division that
truncates) the law abstains and the base's REAL stays (internal record under
the campaign's bugs directory, not committed). `R % 2` and a shift of a real
are illegal (slang rejects) and not cells.

## The string law

`parameter`/`localparam [8*4:1] S = "ab"` (shorter) 32, `[8*2:1] "ab"`
(exact) unchanged, `[8*2:1] "abcd"` (longer) 16 with the value field
STRING:abcd in golden, the base and the patch (golden sizes at the range; the
value field is not touched by the law: the declared width is the IEEE width,
the value field is the same in all three), an escape `"a\n"` 32, a zero-based
`[31:0]` 32, a `signed [31:0]` 32, a parameter like a localparam: STRICT_EQUAL.
A `string`-typed parameter and `logic [31:0]` typed: the law does not act
(elabStrLitParamDeclWidth's ground; the untyped and `[8*6:1]` readers are
golden's). The empty string: golden STRING at 32, the base UINT:0 at its
readers: open (S/empty). An overridden one: the abstention; golden 32 at the
parameter, 24 (the actual's) at the untyped reader, ours 32 (S/override,
base's). A generate loop's own: ours no elaborated copy (S/genfor). A reader
of it, ranged or untyped, copies the literal's width (S2/portread: the port
actual 8 while the parameter is 64): one rule at two sites, the reader's side
being § readerAdjustSize879's string clause.

## (b) What golden folds: expression x position (cells FT, both views)

Module `parameter A = 3; parameter B = 5;` a constant function `f(x) = x+1`;
one line per expression at each position. Definition view: golden keeps every
expression as written (operation, call, select, reference) at every position,
ours the same except the delay (ours wraps every delay in an operation 38,
golden the bare expression: open, not this pass's).

Elaborated view, golden (ours where it differs):

| expression | param / localparam | CA right side | net decl | var init | range bound | port actual | case item | proc RHS, delay |
|---|---|---|---|---|---|---|---|---|
| `1 + 2` | UINT:3 64 | UINT:3 32 unloc | UINT:3 64 | operation | UINT:3 64 | UINT:3 64 | UINT:3 64 | kept |
| `A + 1` | UINT:4 64 | UINT:4 32 unloc | 64 | operation | 64 | 64 | 64 | kept |
| `A + B` | UINT:8 32 (ours 64) | 32 | 32 | operation | 32 | 32 | 32 | kept |
| `-A` | INT:-3 32 (ours 64) | INT:-3 32 | 32 | operation (ours none) | INT:-3 32 (ours UINT:0 64) | 32 | 32 | kept |
| `A > 1 ? 4 : 5` | UINT:4 64 | 32 | 64 | operation (ours none) | 64 | 64 | constant | kept |
| `{A[1:0], 2'b01}` | BIN:1101 4 | operation | operation | operation | BIN 4 (ours UINT:13 64) | BIN 4 (ours operation) | operation | kept |
| `{2{2'b10}}` | BIN:1010 4 | BIN 4 unloc | operation | operation | BIN 4 (ours UINT:10 64) | BIN 4 | operation | kept |
| `A << 2` | UINT:12 34 | 32 | 34 | operation | 34 | 34 | 34 | kept |
| `A == 3` | BIN:1 1 | BIN:1 1 | 1 | operation | BIN (ours UINT:1 64) | 1 | 1 | kept |
| `$clog2(A)` | UINT:2 64 | 32 unloc | 32 unloc | sys_func_call (ours none) | 64 | 64 (ours sys_func_call) | 64 | kept |
| `$bits(A)` | UINT:32 64 | 32 | 32 (ours 64) | UINT:32 32 (ours none) | 64 | 64 (ours sys_func_call) | 64 | kept |
| `$signed(A)` | INT:3 size 1 (ours UINT:3 64) | INT:3 32 (ours BIN 32 digits) | INT 32 unloc (ours sys_func_call) | sys_func_call (ours none) | INT 32 (ours UINT 64) | INT 32 (ours sys_func_call) | INT 32 | kept |
| `$countones(A)` | sys_func_call (ours UINT:2) | sys_func_call | sys_func_call | sys_func_call (ours none) | sys_func_call (ours UINT:2) | sys_func_call | sys_func_call | kept |
| `f(A)` | UINT:4 32 | INT:4 32 unloc (ours UINT) | INT 32 unloc (ours UINT) | func_call | UINT 64 | UINT 64 (ours func_call) | UINT 64 | kept |
| `A[1:0]` | BIN:11 2 | BIN 2 unloc | BIN unloc (ours part_select) | part_select | BIN 2 (ours UINT:3 64) | BIN 2 | BIN 2 | kept |
| `int'(A)` | UINT:3 64 (ours operation) | UINT 32 | UINT 64 | operation | UINT 64 (decompile) | UINT 64 | UINT 64 | kept |
| `A` | UINT:3 32 | UINT:3 32 | 32 | UINT:3 32 | 32 | 32 | constant | kept |

The generate condition: golden writes no condition in the elaborated view
(the chosen gen_scope only), the definition view keeps the expression.

Golden's rule in four sentences: (1) in the elaborated view every position
whose value the elaboration needs (a parameter, a range bound, a port actual
of an instance, a case item, a continuous assignment's or net declaration's
right side) is folded to a constant, except `$countones` (kept as a call
everywhere) and, at a continuous assignment / net declaration / case item, a
concatenation or replication (kept as an operation); (2) a variable
initializer, a procedural right side and a delay keep the written expression
(only a bare parameter and `$bits` fold at a variable initializer); (3) a
folded constant takes the width of the expression's self-determined type at
a parameter or range bound (64 for an operation of unsized literals and
`$clog2` / `$bits`, 32 for an operation of two 32-bit parameters, 34 for a
shift, the select's width), the left side's width at a continuous assignment;
(4) the constant's kind follows the expression (BIN for a concatenation, a
select or a comparison; INT for a signed result `-A`, `$signed`, a signed
function at a continuous assignment; UINT otherwise). Ours differs in the
cells marked: those are the open rows' mechanisms (M6 to M11 of the
implementer's README), not this pass's.

## (b) The rows

First difference left on the verifier's gate databases (default mode; uhdm-cmp,
golden first). Every brief row not converted still stops at a node of another
mechanism; none stops at a constant of this pass's laws:

| group | row | golden | ours |
|---|---|---|---|
| O | Icarus pr810 | constant at a param_assign (real 1.176) | operation 32 (a real operation of parameters) |
| O | Unisim RAMB18E2, RAMB36E2 | constant UINT:1 at a cont_assign | operation 23 |
| O | Unisim URAM288, URAM288_BASE | constant 72 at a param_assign | operation 34 |
| O | Verilator t_clk_concat3 | constant at a bit_select index | operation |
| O | Verilator t_func_return | constant at a range bound | operation 11 |
| O | Verilator t_tri_pull01, t_tri_unconn | constant at a port actual | operation 14 / 4 |
| O | Yosys / YosysTestSuite sizebits | constant at a `$size` argument | operation 24 |
| O | YosysTests issue_00940 | constant BIN:XXXXXXXX at a cont_assign | operation 34 |
| R | Verilator t_select_lhs_oob | constant at a cont_assign | ref_obj cyc |
| R | Zachjs gen_struct | constant UINT:0 (genvar) | ref_obj i |
| R | Verilator t_param_bit_sel | constant at a cont_assign | bit_select |
| R | Verilator t_math_real | constant at a port actual | part_select |
| C | t_array_packed_sysfunct, packed_array_shadow .sv/.v | constant | sys_func_call `$bits` |
| C | t_math_signed3 | constant at a cont_assign | sys_func_call `$signed` |
| C | function6, t_func_numones, t_func_real_param | constant | func_call |
| K | t_altera_lpm, t_math_pow4, t_math_shift, t_struct_pat_width | operation (kept) | constant (folded) |
| K | t_bitsel_struct2 / t_array_interface | sys_func_call `$bits` / func_call (kept) | constant |
| X | ISERDESE3, TX_BITSLICE_TRI, TX_BITSLICE, RX_BITSLICE, RXTX_BITSLICE, BITSLICE_CONTROL | gen_scope generate_block1 | none (a generate block) |
| X | GTHE3_CHANNEL, GTYE3_CHANNEL | the module_inst (child count) | |

Converted: PLLE3_ADV, PLLE4_ADV, RIU_OR (R), OSERDESE3 (X), IDELAYE3,
ODELAYE3, both modes.

## Prediction of the gate's movers (written before the gate)

- probe: regressions=0; conversions none outside this pass's and my fresh
  cases (35 + 78, all EQUAL); every tests/probe case of the 21 neighbouring
  passes of the brief (and the implementer's list, 5057 cells, both views) is
  byte for byte the base's on my binary; 17 tools/probe residue cells of
  other passes move, each toward golden (12 to STRICT_EQUAL).
- surelog: regressions=0; conversions exactly the implementer's 12 lines:
  IDELAYE3, ODELAYE3, OSERDESE3, PLLE3_ADV, PLLE4_ADV, RIU_OR, both modes (my
  fix does not reach them: every `X_BIN = X_REG * 1000` of the Unisim rows has
  a `[63:0]` left side).
- uhdm2rtlil: regressions=0, conversions=0. svtests: regressions=0,
  conversions=0.
- evidence census: the two listed slang deaths, nothing else.

## Neighbours

The probe cases of passes 9, 27, 33, 38, 52, 423, 475, 487, 520, 578, 582,
584, 592, 755, 837, 859, 863, 865, 867, 871, 875, 876 and the implementer's
list (10, 49, 79, 252, 264, 276, 294, 401, 427, 511, 649, 779), implementer
and verifier directories, tests/probe and tools/probe: 5057 cells x 2 views,
base against the verified binary byte for byte: every tests/probe cell the
base's (r11u423repro and v11u475repro read whole, ud10 and vh03 among them);
17 tools/probe cells move: r11u582 WR w11, w21, w32; r11u592 PV p44; r11u867 S
s13; r11u871 K x04, x09, x10; r11u875 E e18; v11u582 RS b22, r04w; v11u863 E
e16, H h18; v11u871 A a03, a05, landing z02 (the master's lead cell); v11u875
E i_chain. Against golden: every one fewer dump lines than the base (gn <
gp), 12 STRICT_EQUAL (w11, w21, w32, p44, s13, x04, x10, e18, b22, r04w, z02,
i_chain), no object key above golden's and the base's count. The same run on
rebased.bin lists the same 17 cells.

## Residues (tools/probe/v11u879repro/cases)

Ranked by how much they would move: the ranged untyped reader of a real
(A s01, s02; F W1): golden the constant at the range under the reader's own
typespec; the read abstention at an operand or a port (W u1f_cmp, u1f_port);
the ranged untyped reader of an unsized HEX (A s07, F u1f_hop3) and the real
reader of a HEX (A s06, F hA5_hop3: golden the decompile re-rendered); an
interface reader (F r20_iface); generate blocks (F *_genif, *_genfor, S
genfor: no elaborated param_assign of ours); the chain gaps (R o02, R2 o10,
o11); § realCaArm879's gaps (C big31, div_even, mul_neg, plus_neg,
mixed_int_param, sub_override, pow) and its two not-copied values (C big53,
div_odd); strings (S empty, override, signed_rng reader, logic_typed reader,
stringtyped reader); the base's own (A s05, s09, s15, s16, s18, s20, s22:
shortreal / realtime typespec kinds, the signed hex source, narrower HEX
decompiles; F cond, neg, plus0, pkg_reader, u1f_neg, u1f_cond; C cond,
realvar, funcres). FT holds the fold table's cells with their map files.

## The gate

One gate on the verified binary (the tree's build with § realCaArmLhsWidth879v),
`tests/sweep.sh --corpus "probe surelog uhdm2rtlil svtests"`, exit status 0:

- probe: regressions=0 conversions=0 changes=0 only-fresh=113 (the 35
  implementer cases and the 78 of this directory, every one EQUAL).
- evidence census: runs=147636 deaths=4, all listed slang deaths
  (r11u853 tu03_packed_fn, v11u511 cq04_param, both views); exit4=276, the
  base's.
- surelog: regressions=0 conversions=12, exactly the prediction (IDELAYE3,
  ODELAYE3, OSERDESE3, PLLE3_ADV, PLLE4_ADV, RIU_OR, both modes).
- uhdm2rtlil: regressions=0 conversions=0. svtests: regressions=0
  conversions=0 changes=0.

Content scan against the control sweep of the base (2 jobs): 41 databases
moved (NOT_EQUAL), the same 41 as the implementer's scan: 40 Unisim lines (the
12 conversions and 28 open) and Verilator t_param_value.v; 113 ONLY_SWEEP, all
this pass's cases; 2 RAW_STRICT_EQUAL (r11u123 t07, sv-tests tnoc: bytes only).

The 28 open Unisim lines and t_param_value against golden (uhdm-dump lines
outside golden, base / patched; object keys patched holds beyond golden and
the base: 0 in every one): BITSLICE_CONTROL 482 / 472, FIFO18E2 383 / 382,
FIFO36E2 428 / 427, GTHE3_CHANNEL 6699 / 3962, GTYE3_CHANNEL 36270 / 36207,
ISERDESE3 181 / 175, MMCME2_ADV, MMCME3_ADV, MMCME4_ADV 277 / 195, PLLE2_ADV
226 / 225, RXTX_BITSLICE 418 / 395, RX_BITSLICE 335 / 318, TX_BITSLICE 311 /
296, TX_BITSLICE_TRI 210 / 197 (testflags alike), t_param_value 9 / 6. Every
changed line is golden's line (FIFO and PLLE2: a reader's size 32 or 40 now
golden's 64; GT*: `RX_PROGDIV_CFG` / `TX_PROGDIV_CFG` readers a constant
UINT:0 under the real typespec, golden's); no row moved away from golden.

## Landing check (master, land-change 1a)

The verified patch moved onto the head that holds passes 877 and 878
(the verifier's base was one landing older) without a conflict; the
base binary of this check is the landing build of pass 878, both views,
the collection on. src/ModuleEmit.cpp, src/ParamEmit.cpp and
src/law/LawState.h hold exactly the verifier's delta.

Held-out cells of the master (`landing/z01` to `z04`): operations over
parameters and literals in continuous assignments, ranges and
initialisers (z01); a parameter read as a reference or a select: bit,
part, indexed part, a struct member, a real (z02); system functions
and a constant function with constant arguments (z03); what stays an
expression: shifts, powers and patterns with a signal operand (z04).
None of the four becomes equal: they hold the groups the pass left
open (the verifier's table of item (b)). z02 moves toward golden in
both views (the dump lines outside golden go from 99 to 84 and from
223 to 206; by object keys 4 and 9 before, 3 and 7 after); z01, z03
and z04 write the same bytes before and after (z04 is STRICT_EQUAL in
the elaborated view and differs by a full name in the definition
view). What is left in them: the size of a folded constant (z01:
golden 32 and 5 where ours writes 64), a constant where ours keeps an
indexed part-select of a parameter (z02), the value and size of a
system function folded over a parameter (z03).

Deaths: the patched binary was run on every source of the pass's four
directories (197 sources) in both views: every run exits 0.

Held cells (the landing cells of the earlier passes, 336 and 338 a
view): every one writes the same bytes before and after, but
`v11u871repro/landing/z02`, which is not equal for uhdm-cmp on the
base and STRICT_EQUAL on the patched binary in both views.
`v11u844repro/landing/z04` has no database on either binary.

Own cells (193 a view): the 113 gated cases are STRICT_EQUAL after in
both views (14 before). The 80 evidence cells keep their verdict (2
STRICT_EQUAL before and after; the others are the residues the two
READMEs name). By object keys 136 cell views are nearer golden, 248
the same. One cell holds an object neither golden nor the base has, in
both views: `X/a09_var_init_chain`, the implementer's named residue (a
constant under a real variable where golden has it under the
continuous assignment; golden-only keys go from 7 to 3). No other
cell view holds a reached object above golden's and the base's count.

### The landing gate

One gate for this pass and pass 880, which landed in the next commit:
the landing binary holds both, all five stages, exit 0:

    probe       regressions=0 conversions=11 changes=3 only-fresh=244 only-committed=0
    evidence    runs=148854 deaths=4 (the four listed, inside slang)
    surelog     regressions=0 conversions=20 changes=0 only-fresh=0 only-committed=0
    uhdm2rtlil  regressions=0 conversions=0 changes=0 only-fresh=0 only-committed=0
    downstream  regressions=0
    svtests     regressions=0 conversions=0 changes=0

This pass's part, by the rows its verifier's gate read the same way:
the 12 lines of the Surelog stage named above and the 113 fresh probe
cases (35 of the implementer, 78 of the verifier), all EQUAL. The
other 8 lines, the 11 conversions and 3 changes among the earlier
probe cases and 131 fresh cases are pass 880's. Content scan against
the control sweep of the head: the 308 moved databases are the 154
this pass's verifier names (its 113 cases, the 12 converted lines, the
28 Unisim lines and Verilator t_param_value.v, which move toward
golden and stay open) and the 154 pass 880's verifier names, and none
else.
