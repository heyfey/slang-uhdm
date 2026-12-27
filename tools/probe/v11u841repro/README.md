# Pass 841 (verifier): ACCEPT-WITH-FIX

Base: the pushed head 92a1a11b96 of
`dev/slang-v12.3-surelog-v2.3-uhdm-v2.3-uhdm2rtlil-v0.71.5` (pass 837 as
verified, pass 827, the gate-coverage correction). The implementer's patch
was written on an older base (a583cb4679 plus pass 837 as delivered); the
master moved it here with `git apply -3` (no conflict marker). Pins slang
v12.3, Surelog/UHDM v2.3. Direction in every diff: LHS, `<`, golden =
Surelog; RHS, `>` = ours.

Verdict per law:

| law | verdict | what changed |
|---|---|---|
| § hcReducibleOpFolds841 | ACCEPT-WITH-FIX | its operator list was narrower than the evaluator's: § evalUnaryLogOrFolds841v adds `!`, the six reductions and `\|\|` |
| § ifaceElemIdxParam841 | ACCEPT-WITH-FIX | it wrote UINT:v of 32 bits for a parameter whose default is an operation (golden INT of 64): § paramValueOfLiteralOnly841v |
| § gateArrBoundReduce841 | ACCEPT-WITH-FIX | it wrote a ref_obj `pk::Q` golden lacks (golden substitutes the package value): § gateArrBoundForeignRefAbstains841v; the same value fix as above |
| § mergedPortImplicitIsLogic841 | ACCEPT-WITH-FIX | the port's logic_typespec took the body's signing: § implicitPortSignFromDecl841v |

## 1. The merge and the 22 targets

pristine.bin is the base's build (md5 af262cfd97b8...), rebased.bin the
master's build of the merged tree (b195fb040a64..., equal to the tree's
build). The 22 targets, both modes (`scripts/verify_golden.py --corpus
uhdm2rtlil --mode both`), status and object keys (golden only / ours only,
idlist23):

| row | base | rebased and verified | keys base -> after |
|---|---|---|---|
| slang_issues/issue_896 | CMP_NOTEQUAL | EQUAL (both modes) | 0/8 -> 0/0 |
| sv_elab_issues/issue_70 | CMP_NOTEQUAL | EQUAL | 3/1 -> 0/0 |
| sv_elab_issues/issue_191 r26 | CMP_NOTEQUAL | EQUAL | 6/2 -> 0/0 |
| sv_elab_issues/issue_259 | CMP_NOTEQUAL | EQUAL | 6/2 -> 0/0 |
| yosys_issues/issue_4151 h0 | CMP_NOTEQUAL | EQUAL | 2/2 -> 0/0 |
| slang_issues/issue_1759 | CMP_NOTEQUAL | same bytes | 1/5 |
| slang_issues/issue_1705 | CMP_NOTEQUAL | same bytes | 2/2 |
| slang_issues/issue_1782 | CMP_NOTEQUAL | same bytes | 36/18 |
| slang_issues/issue_2029 | CMP_NOTEQUAL | same bytes | 19/6 |
| slang_issues/issue_2057 | CMP_NOTEQUAL | same bytes | 5/7 |
| slang_issues/issue_565 | CMP_NOTEQUAL | same bytes | 15/32 |
| slang_issues/issue_995 | CMP_NOTEQUAL | same bytes | 7/0 |
| sv_elab_issues/issue_196 | CMP_NOTEQUAL | same bytes | 2/28 |
| sv_elab_issues/issue_78 | CMP_NOTEQUAL | same bytes | 1/2 |
| yosys_issues/issue_50 | CMP_NOTEQUAL | same bytes | 45/91 |
| yosys_issues/issue_3773 v2 | CMP_NOTEQUAL | same bytes | 0/1 |
| slang_issues/issue_1283 | STRICT_NOTEQUAL col | same bytes | 3/3 |
| slang_issues/issue_1725 | STRICT_NOTEQUAL depth | same bytes | 4/0 |
| slang_issues/issue_329 | STRICT_NOTEQUAL col | same bytes | 6/6 |
| sv_tests/preproc_test_8 | STRICT_NOTEQUAL endcol | same bytes | 2/2 |
| yosys_issues/issue_5533 h0 | STRICT_NOTEQUAL name | same bytes | 1/3 |
| yosys_issues/issue_5533 h1 | STRICT_NOTEQUAL name | same bytes | 1/3 |

The verified binary writes the rebased binary's bytes on all 22 rows, both
modes. (Key distances of issue_1782, issue_2029, issue_329, issue_50 and
issue_1283 differ from the implementer's table: it counted keys another way;
these are idlist23 multisets of `type name line:col parent`.)

The merge, measured: the 966 cases of r11u/v11u 837, 809 and 827 (tests
and tools) and of r11u841, both views, on pristine.bin and rebased.bin:
with `R11U841_OFF=1` every database is the base's byte for byte (966 of
966, both views); the cases that move are pass 841's own and five tools
cells of pass 809 (R/b01, b06, c07; v11u809 R/s08, s36), all now
STRICT_EQUAL. Nothing to repair in the merge: pass 837's verifier
abstentions stand in other functions (no edited condition is shared).

## 2. Generality

| law | written at | sites golden shows the rule | sites the law reaches | written twice? |
|---|---|---|---|---|
| hcReducibleOpFolds841 | `reduceYesFold841` (one static function of ModuleEmit.cpp) called from `hcConstFolds809` (port actual) and the gate-array range | port actual, gate-array bound, parameter override and assignment pattern (issue_1759, E4 rows), the index of a select of a net (a66), a system call (a10), a bit-select of a parameter (a11), a gate terminal (a42) | 2 (port actual of a module instance, gate-array bound) | not twice, but its domain is short of golden's: parameter overrides live in ParamEmit.cpp, which cannot call a static function of ModuleEmit.cpp; moving `reduceYesFold841` to EmitHelpers.h is what keeps the next site from writing the fold again |
| ifaceElemIdxParam841 | `ifaceIdxParam841` + `ifaceIdxParamElab841`, two call sites (definition, elaborated) | interface element index; also a net's bit-select index (a66), a modport selection (b12) | 1 (interface array element) | the value is computed from slang's ConstantValue, a second copy of what law 1 reads from the instance's param_assign (pValue841); the two agree only for a literal default (b05: they did not) |
| gateArrBoundReduce841 | `bound841` in `emitGates` | gate array; module instance array (pass 146's `mkBound`, ModuleEmit.cpp:18591, already keeps the written bound: c19 equal on the base) | 1 | yes: "the bound of an instance range keeps the written expression in the definition view" is written at the module array (146) and again at the gate array (841) |
| mergedPortImplicitIsLogic841 | `makeTypespec` (TypeEmit.cpp), the integral fallback | every body re-declaration of a non-ANSI port with no data type: bit, logic, reg, int, a typedef, an enum, a packed struct (d05 to d12: golden logic at the port) | the two-state integral body only (bit, var bit, bit signed); typedef/enum/struct bodies take another path (gap) | no |

(i) The operators. UHDM's `ExprEval::reduceExpr` has arms for the shifts,
`+ - * / % **`, the comparisons `< <= > >= == !=`, `& | ^`, `&& ||`, unary
`-` `~` `!`, the six reductions, the conditional, concatenation,
replication, cast and patterns, and none for `=== !== ~^` (binary) and
unary `+`. Golden follows the evaluator: every operator with an arm folds
(a01 `!W`, a02 to a04, a55 to a58), every operator without one keeps its
operation (a05, a06, a46, a48; there golden replaces the parameter read by
its value inside the kept operation, a gap the law names). The law's list
was the implementer's measured subset (no `!`, no reductions, no `||`):
not a boundary golden shows, so the verifier's § evalUnaryLogOrFolds841v
adds them; concatenation, replication and cast stay with their own laws
(814; a08, a09 equal on the base).
Operand forms: an unsized, a sized, a signed, a based literal, a parameter,
a localparam chain, a typed (int, int unsigned) parameter, a negative and a
zero parameter, a real and a string parameter, an enum constant, a genvar,
a function-valued localparam, a shadowing generate-block parameter, a
two-levels-down overridden parameter: all fold (A cells). x, z, `/0` and
`%0` give no constant (golden keeps the operation; A gap).
Connections and places: named, positional (h22, a44), parenthesized,
multi-line, macro-written (a24 to a26), an int and a one-bit port (a40,
a41), an instance array (a23), two instances (a52), generate if and for
(h18, h19, a20, a43, a62), two levels down (a22, a53). `.name` and `.*`
cannot carry an expression; an output or inout actual cannot be an
operation over parameters; an interface port has no such actual.
Only part of the actual reduces (`x & (P + 1)`, h01, a27, a60): the inner
operation folds, at its first child.
(ii) The same mechanism at other sites: issue_1759 (assignment pattern) and
the E4 rows (parameter values) are compiled by Surelog's
compileAssignmentPattern / the param_assign Value round trip, not by the
port actual's call; the law's function does not serve them. The function
that would hold the rule once is `reduceYesFold841` with its three functors
(value of a parameter read, admission, placement), if it moves to
EmitHelpers.h.
(iii) y01 on the verified binary: by place onlyG 7 -> 3, onlyO 21 -> 10
(rebased 7 -> 4, 21 -> 12; the reduction `|K` now folds). Left, site by
site: `u2.b(K)` a bare typed parameter (golden 8'h5a, ours the ref_obj);
`u2.b({4'h3, 4'(P)})` a concatenation with a cast (golden BIN 00110011);
`u3.b(8'($clog2(L)))` a cast of a system call (golden UINT:3 of 8); the
order of two weakly-referenced integer_typespecs.
(iv) Pass 809's left shift: the shift arm runs first in `walk809` and
returns; `vpiLShiftOp` is not in the law's list, so the shift is not dead
code and is decided once (by 809). Whether the evaluator's `<<` arm would
give 809's sizes was not measured (809's table sizes `1'b1 << P` by the
left operand's width plus the amount, the evaluator by its own arm).
Law 2: the exporter builds the index of an interface-array element at
three places (`ifaceElemIndexRange`: definition port, elaborated bit-select
and its constant); the law is at two of them. b01 (genvar) stays
§ genvarIdxFoldRerender14's (equal on the base); b17 (a net bit-select)
is another site and equal. Not reached: an enum constant, a package
parameter, a parenthesized index, a modport selection `arr[K].mp`, a
two-dimensional array, an int unsigned or integer parameter (A).
The three implementer abstentions: x10 (overridden: golden vpiSize 64
against x11's 32) is a boundary on a pair; x09 (sized: golden INT of the
width) and x05 (an operation) are gaps.
Law 3: g11 abstains because golden writes the base's constant for an
overridden parameter (it would otherwise write UINT of 32 where golden has
64 bits, the x10 encoding): a boundary.
Law 4: golden writes the port declaration's logic_typespec for every body
re-declaration (d05 to d12): "logic" is the rule, `bit` is what showed it.
The law reaches the integral two-state fallback only; typedef, enum and
struct bodies stand on another path with further differences (the port's
low-conn name `work@top.o.o`), a gap.

## 3. The moved rows (Tnoc, Earlgrey, Ibex)

Read with idlist23 on the databases the gate (verified binary) and the
control sweep base837 kept, default mode; golden only / ours only:

| row | control (base) | verified | moved objects |
|---|---|---|---|
| Tnoc | 752088 / 337441 | 751718 / 337441 | +370 golden keys, 0 removed, 0 past golden |
| Earlgrey_f49474bc | 746861 / 184606 | 746834 / 184552 | +27 constant at `.d_i(!ActiveHigh)` (prim_rst_sync.sv:45), -27 operation and -27 ref_obj golden lacks; 0 past golden |
| Ibex | 131004 / 100699 | same bytes (both modes) | none |

Earlgrey moves by the verifier's § evalUnaryLogOrFolds841v (`!` of a
parameter); the rebased binary does not move it. Tnoc against the
implementer's gate database: the implementer's writes 18 int_typespec and
18 ref_typespec more (keys golden has more of in both); they are the
interface-index constants of a parameter whose default is an operation,
which § paramValueOfLiteralOnly841v leaves to the base (b05: the
implementer's value is UINT of 32 where golden has INT of 64). Nothing the
base has is removed.

Earlgrey_f49474bc: its sources (609 files) hold reducible operations over
parameters at instances mostly as PARAMETER overrides (`.Width(NumShares *
SecAddWidth)`, 10 of the 21 forms) and, at port actuals, inside selects of
nets (`cmd_stage_ack[NumApps-1]`, `nonce_q[NonceWidth-1:0]`,
`lc_escalate_en[NumAgents+1]`) or as a width cast (`(StackDepthW+1)'(1'b1)`,
otbn_stack.sv:97). The law reaches neither: a part-select is equal on the
base (a65), a bit-select index is a gap (a66), a cast is pass 814's ground
(a67 equal). So the law's predicate is narrower than golden's rule at the
select index; it is not a missed actual of the law's own form.

## 4. The batch rows

The 5404 batch and per-command rows of the Surelog suite (names with `/`):
on the base binary (`scripts/verify_golden.py --corpus surelog --mode
default --filter /`) every status equals results/golden_surelog.csv
(CMP_EQUAL 3615, SLANG_REJECT 1259, CMP_NOTEQUAL 307, SURELOG_FAIL 196,
STRICT_NOTEQUAL 27); on the verified binary the gate's surelog stage reads
them with regressions=0 conversions=0 changes=0. No batch row converts.

## 5. Objects by place

placed.py (golden, base, pass dumps) on every cell, both views, verified
binary: added past golden 0, removed golden-has 0, on the 440 grid cells
(220 cases: 73 of the implementer, 147 of the verifier) and the 11 moved
neighbour cells (22 cells); new
keys (idnew, idlist23) 0. Exit status 0 of both binaries, uhdm-dump and both
comparators on every cell (the UDP array c24: exit 4, unsupported, on base
and pass alike).

## 6. The neighbours

Byte comparison base against verified, both views, of the probe
directories of passes 809, 814, 804, 311, 518, 526, 662, 309, 402, 176,
171, 146, 303, 531, 180, 277, 627, 155, 547, 558, 836, 9, 137, 648, 14,
497, 125 (4063 cases) and 837, 827 (above): 0 moved under tests/probe; 11
moved under tools/probe (r11u809 R/b01, b06, c07; v11u809 R/s08, s36;
r11u814 P/p25; v11u311 VP/vp08, VT/vt07; v11u303 VT/vt11 now STRICT_EQUAL;
r11u311 GI/g30, v11u518 ve/param_idx closer); read against their goldens by
place: 0 added past golden, 0 removed; cells right before and wrong after:
0. The verifier's fixes move no neighbour cell (verified against rebased:
only the verifier's own cells differ).

## 7. The master's cells

| cell | view | base | verified | by place onlyG / onlyO |
|---|---|---|---|---|
| y01 | default | NOT_EQUAL | NOT_EQUAL | 7 -> 3 / 21 -> 10 |
| y01 | elab | NOT_EQUAL | NOT_EQUAL | 7 -> 3 / 20 -> 9 |
| y02 | both | NOT_EQUAL | same bytes | 0/4, 8/3 |
| y03 | both | NOT_EQUAL | same bytes | 2/2, 2/4 |

Nothing added past golden, nothing of golden's removed.

## The verifier's grid

147 cases (A port actuals 68, B interface index 22, C gate bounds 31, D
non-ANSI ports 26), both views: 294 cells. Axes varied: the
operator (every arm of the evaluator and four without one), the operand form
(above), the parameter's declaration (untyped, int, int unsigned, integer,
logic range, real, string, sized default, operation default, function
default, overridden, generate-block, shadowing, package scoped, imported,
explicitly imported, $unit), the place (module body, generate if, generate
for, two levels down, instance array, two instances), the connection
(named, positional, parenthesized, multi-line, macro), the child's port
type (vector, int, one bit), the gate kind (and, nand, or, xnor, buf,
bufif0, UDP), the body type of a non-ANSI port (bit, var bit, bit signed,
bit unsigned, bit vectors, shortint, integer, time, int unsigned, longint,
wire, reg, typedef, enum, struct) and the order of declarations.
What all cells share: one file, one top; a child named `sub` with ports
`a`/`y` (A) or `p` (B); the actual is always an input; the A cells' value
`W = 3` (flipped: a35 negative, a63/a64 zero, a29 division by zero).

| 220 cases (73 implementer's + 147 verifier's), both views | cells |
|---|---|
| right on the base, right after | 58 |
| wrong on the base, right after | 274 |
| wrong on the base, wrong after (residues) | 108 |
| right on the base, wrong after | 0 |
| an object neither golden nor the base has | 0 |
| a cell that dies | 0 |
| SURELOG_FAIL (not evidence) | 0 (a program with a non-ANSI output port: Surelog's syntax error, dropped) |

Coverage of law 1 with the fix (the verifier's A grid, cases where golden
folds an operation of a port actual over parameters): 50 of 54 reproduced
(48 now equal, a15 and a44 folded right with a base difference elsewhere);
the 4 left are gaps (a10 system call, a11 bit-select of a parameter, a66 a
select index, a42 a gate terminal). In 9 more cases golden does not fold
(a05, a06, a46, a48, a13, a14, a29, a30, a36) and the law does not either.
Without the fix: 36 of 54 (the 14 `!`, reduction and `||` cases missed).

## The verifier's fixes

All four are under `R11V841_OFF` and their own switches; with
`R11V841_OFF=1` the verified binary writes the rebased binary's bytes, with
`R11U841_OFF=1 R11V841_OFF=1` the base's, on all 5173 cells, both views
(the 966 merge cells, the 4063 neighbour cells, the 73 implementer's cells,
the 147 verifier's cells, minus duplicates).

| fix | switch | pair |
|---|---|---|
| § evalUnaryLogOrFolds841v | R11V841_MOREOPS_OFF | A/a01 `!W` (fold) against A/a06 `+W` (kept); A/a04 `W \|\| 0` against A/a05 `W === 3` |
| § paramValueOfLiteralOnly841v | R11V841_LITVALUE_OFF | B/b05 `K = 3 - 1` (abstains) against B/b22 `K = 2`; C/c29 against C/c30 |
| § gateArrBoundForeignRefAbstains841v | R11V841_GATEFOREIGN_OFF | C/c08 `pk::Q-1` (abstains, the base's bytes) against C/c31 `localparam Q` |
| § implicitPortSignFromDecl841v | R11V841_IMPLSIGN_OFF | D/d04 `output o; bit signed o;` (unsigned port) against D/d27 `output signed o; bit signed o;` |

## Residues

Under tools/probe/v11u841repro/cases (48 cases) and the implementer's six;
ranked by how many cells golden folds there: the operations the evaluator
does not reduce with a parameter substituted (a05, a06, a46, a48, a13,
a14, a29, a30, a36); a select index (a66, the Earlgrey form); a typed or
enum gate bound (c06, c07, c16, c18, c20, c21); the interface index forms
not reached (b02 to b04, b07, b12, b13, b15, b19 to b21); the typedef,
enum and struct port bodies (d05 to d07, d12, d19); package parameters in
a gate bound (c08, c25 to c27: base bytes). The C cells with `out[3:0]`
terminals (c01, c03, c10, c14, c28) carry a further difference of the
base: a part-select gate terminal (golden part_select, ours ref_obj).

## Surelog bugs

One, not in the pass's ground: `program prg(o); output o; endprogram` (a
non-ANSI program port) is `[SNT:PA0207] dut.sv:2:2: Syntax error:
unexpected 'output'` in Surelog v2.3 (exit 3; the same text as a module
parses), legal per IEEE 1800-2017 A.1.7 (`program_item ::=
port_declaration ;`). Kept as an internal record with its minimal repro (not
committed, not filed); the grid cell D/d20 was dropped.

## Prediction for the gate (written before it ran)

probe: regressions=0; only-fresh = 67 (r11u841) + 90 (v11u841); no
conversion. surelog: regressions=0; conversions: the batch rows' (section
4); the content of Tnoc (both modes) moves. uhdm2rtlil: regressions=0, 10
conversions: issue_896, issue_70, issue_191 r26, issue_259, issue_4151 h0,
both modes. svtests: regressions=0, no conversion; the content of tnoc
moves. Content scan: the probe cases of both passes, the 10 converted rows,
Tnoc and tnoc.

## The gate

`tests/sweep.sh --corpus "probe surelog uhdm2rtlil svtests"` on the
verified binary (frozen copy), after `scripts/law_index.py` and its
`--check`: exit 0.

    probe:      regressions=0 conversions=0 changes=0 only-fresh=157 only-committed=0
    surelog:    regressions=0 conversions=0 changes=0 only-fresh=0 only-committed=0
    uhdm2rtlil: regressions=0 conversions=10 changes=0 only-fresh=0 only-committed=0
    svtests:    regressions=0 conversions=0 changes=0
                (BOTH_REJECT=330 DIFFERENT=7 EQUAL=1952 SLANG_ONLY=1
                 SURELOG_CRASH=7 SURELOG_ONLY=48 TIMEOUT=1, as committed)

The 10 conversions are the predicted ones (issue_896, issue_70, issue_191
r26, issue_259, issue_4151 h0, both modes). No SLANG_CRASH row in any
stage. The one TIMEOUT (uvm_tb_build_ss_tb) is TIMEOUT in the baseline
and in the control.

Content scan (`scripts/content_scan.sh` against the control sweep base837,
uhdm-strictcmp): 73475 pairs with different bytes, 73298 STRICT_EQUAL, 1
RAW_STRICT_EQUAL (probe r11u123 t07, a shared-DAG case, ids only), 157
ONLY_SWEEP (the 67 + 90 new cases of the two passes), 19 NOT_EQUAL. The
19, each read against golden by place (idlist23, golden only / ours only,
control -> verified):

| row | modes | control | verified | why |
|---|---|---|---|---|
| the 5 converted uhdm2rtlil rows | 2 each (10) | | EQUAL | the laws |
| Tnoc, sv-tests tnoc | 2 + 1 | 752088 / 337441 | 751718 / 337441 | section 3 |
| Earlgrey_f49474bc | 2 | 746861 / 184606 | 746834 / 184552 | section 3, `!ActiveHigh` |
| Unisim DSP48E1 | 2 | 98 / 48 | 93 / 43 | gate-array bounds `[MSB_P:0]` (lines 371 to 378): ref_obj kept, one constant (golden's multiset exactly) |
| Verilator t_gate_basic | default | 4 / 1 | 1 / 0 | gate-array bound `BITS-1`: operation over ref_obj, as golden |
| Verilator t_tri_array_bufif | default | 39 / 13 | 39 / 13 | same keys; the gate-array bound constant `DW-1` becomes golden's INT:3, vpiConstType 7, endcol 19 (was UINT:3, 9, 21) |

Every moved object is golden's (added past golden 0 on every row; removed
copies were surplus to golden's multiset). No status changes outside the
10 conversions. Against the prediction: DSP48E1, t_gate_basic and
t_tri_array_bufif (law 3, gate arrays of the Surelog suite) and Earlgrey
(the verifier's `!` fix) move and were not predicted; all move toward
golden.

## Landing check (master, land-change 1a)

The verified patch applied on the head, which is the verifier's base (the
two sources and the 426 new files read as in the verifier's tree). The
tree's build is the landing binary. Base binary: the head's build.

- 220 held-out cells of earlier landings (218 with a golden in the
  elaborated view) keep the base's bytes in both views.
- The master's three cells written before the report was read
  (`landing/z01` to `z03`): z01 (port actuals: literals, parameter
  arithmetic, a concatenation with a cast, `$clog2`, a comparison) is
  not equal before or after and moves toward golden: by place 7 objects
  only golden has before and 3 after, 21 only ours before and 10 after
  (20 and 9 in the elaborated view), none added past golden and none
  golden has removed. What is left in it is the verifier's list: a bare
  typed parameter as an actual, a concatenation with a cast, a cast of a
  system call, the order of two typespecs. z02 (arguments of functions,
  tasks and system tasks) and z03 (macros that write ranges,
  declarations and calls) keep the base's bytes (not reached).
- The pass's 211 cells in four views (the two views, each also as a
  single compilation unit, which reads as its view in every cell). The
  157 gate cases read STRICT_EQUAL: 137 that were not equal on the base
  and 20 that keep their bytes. Of the 54 evidence cells, in the
  definition view 2 pass uhdm-cmp and stop at the strict comparator, 26
  others move and 26 keep their bytes. In the elaborated view 2 stop at
  the strict comparator, 26 others move and 26 keep their bytes. No cell
  that was equal is not equal after. No run dies.
- By object keys, over the two views of every cell: 306 nearer to
  golden, 116 the same, 0 further. No cell holds a reached key above
  golden's and the base's count.
- One evidence cell, `A/a15_signed_lit` (`-4'sd3 + W` as an actual), has
  a longer elaborated dump after (52 to 53 lines of difference) while it
  passes uhdm-cmp now: by place 2 objects only golden has before and 1
  after, 4 only ours before and 1 after, none added past golden.

### The landing gate

The full gate of five stages on the build of the tree (exit 0), against
the head's baselines:

- probe: `regressions=0 conversions=0 changes=0 only-fresh=157
  only-committed=0` (the pass's 157 cases).
- surelog: `regressions=0 conversions=0 changes=0 only-fresh=0
  only-committed=0`.
- uhdm2rtlil: `regressions=0 conversions=10 changes=0`: the 5 tests of
  the verifier's list in both modes.
- downstream: `regressions=0`: slang_issues issue_896 from EQUIVALENT to
  IDENTICAL.
- svtests: `regressions=0 conversions=0 changes=0`.

The content scan against the sweep of the head lists the 10 converted
rows, the pass's 157 cases and the 9 databases of rows that stay open,
the ones the verifier read against their goldens by place: Tnoc (both
modes) and sv-tests tnoc, Earlgrey_f49474bc (both modes), and the batch
rows `Unisim/verilog/src/unisims/DSP48E1.v` (both modes),
`Verilator/t_gate_basic.v` and `Verilator/t_tri_array_bufif.v` (the
default mode). Nothing else moved.
