# v11u526 — verification of pass 526 (r11u526)

Adversarial verifier of r11u526 (six laws, R11U526_OFF the pass). Base
5da6720e2 (passes 494-524 landed); the implementer's patch applied, then the
two verifier fixes below. Direction in every note: golden = Surelog v1.88,
ours = slang-uhdm. The final text is the numbers.

## Verdict: ACCEPT-WITH-FIX

| | |
|---|---|
| reproduced | the 12 tests/probe cases of r11u526 read EQUAL on the patched binary (ia05, ia06 EQUAL on both); the 26 tools/probe cases move toward golden as claimed (no cell moved away) |
| break found | `int'(<negative>)` in an enum member (`A = int'(-1)`): the law wrote `UINT:-1` (`to_string((int32_t)u)`), which dropped the decompile of the module cont_assign fold; downstream IDENTICAL on the pristine binary, DIVERGENT on the implementer's (case EC/ea01) |
| fixed (R11V526_ECAST_OFF) | the break, and the cast forms the implementer's grid did not vary, each measured on a golden grid (table below) |
| narrowed (R11V526_CALLSELF_OFF) | § pkgElabCallFoldWide526's abstain: a SELECT write of a vector result (`bset[n] = 1'b1`) is folded by Surelog (golden WS/sw03 BIN at 80); only a MEMBER write of a struct result keeps the func_call |
| switch-off identity | 138 of 138 databases: R11U526_OFF = the six R11U526_*_OFF together = the pristine binary's bytes; R11V526_OFF = the implementer's binary's bytes (table below) |

## Laws verified

| law | switch | verdict |
|---|---|---|
| § enumCastInitReduced526 | R11U526_ENUMCASTRED_OFF | holds for size, int', unsigned', signed', bit', logic / typedef casts at the implementer's operands; WRONG for negative int' (the break), negative signed parameters, the operand sizes of signed'/unsigned', x / z operands, enums wider than 64 bits, shortint/longint/integer casts: fixed under R11V526_ECAST_OFF |
| § ifacePathMultiSelVarSel526 | R11U526_IFPATHVARSEL_OFF | holds: constant, parameter, loop, genvar, arithmetic and function-argument indices, Lhs and Rhs, always_ff, 3-D members, packed second select (fa02 moves, residue elsewhere) |
| § ifaceArrSliceConnPartSel526 | R11U526_IFSLICEPS_OFF | holds: ascending and descending slices of ascending and descending arrays, ordered and named connections, two consumers, a generate block; parameter bounds abstain (sa03, golden READ_FAIL on its own) |
| § arrayElemUdpFormConnWhole526 | R11U526_ARRUDPWHOLE_OFF | holds: scalar broadcast, vector slice, capitals / digits / underscores, ascending ranges, generate blocks, named and ordered parameter overrides; written selects, expressions, concatenations and gate / UDP arrays keep their shape (aa02, aa05, aa06 unchanged) |
| § unkBinCastWildcardImage526 | R11U526_UNKCASTIMG_OFF | holds at the package parameter and its elaborated Rhs; the module import copy keeps the implementer's residue (wa01-wa04) |
| § pkgElabCallFoldWide526 | R11U526_PKGCALLWIDE_OFF | holds for concatenation, pattern and local-member-write builders (BIN, the struct decompile); narrowed for vector self-select writes (R11V526_CALLSELF_OFF); the other bodies are residues (below) |

## The two Surelog sites the implementer did not cite

| law | Surelog v1.88 site | what it does |
|---|---|---|
| § arrayElemUdpFormConnWhole526 | [NetlistElaboration.cpp:1216](../../../third_party/Surelog/src/DesignCompile/NetlistElaboration.cpp#L1216) (`high_conn_`, UDP-shaped `Net_lvalue` list) and [NetlistElaboration.cpp:1529](../../../third_party/Surelog/src/DesignCompile/NetlistElaboration.cpp#L1529) (`List_of_port_connections`, ordered and named) | every element of an instance array shares the one instantiation node; a bare identifier actual becomes `ref_obj <name>` with the whole net bound (the comment at :1223 "An instance-array member's actual must stay WHOLE"), a written select is compiled by `compileExpression` once, the same for every element (:1529, high_conn at :1685); nothing slices per element |
| § pkgElabCallFoldWide526 | [CompileHelper.cpp:4074](../../../third_party/Surelog/src/DesignCompile/CompileHelper.cpp#L4074) and [EvalFunc.cpp:87](../../../third_party/Surelog/src/DesignCompile/EvalFunc.cpp#L87) (`evalScheduledExprs`, called from CompilePackage.cpp:107); the member write at [ExprEval.cpp:7346](../../../third_party/Surelog/third_party/UHDM/templates/ExprEval.cpp#L7346) / [:7802](../../../third_party/Surelog/third_party/UHDM/templates/ExprEval.cpp#L7802) (`spliceMemberIntoWhole` :7234) | a package parameter whose value reduces to a constant gets that constant as its param_assign Rhs (EvalFunc.cpp:113), and a value wider than 64 bits stays off the Value store (:99-106, CompileHelper.cpp:4074-4083) but keeps its full BIN constant on the param_assign; a call the evaluator cannot reduce keeps the func_call. A member write of the function's own struct result goes through `typespec_member::Actual_value` + `spliceMemberIntoWhole`, which splices only when the base's whole value is a constant carrying a struct_typespec, so the `build = c; build.F = ...` builder over a pattern argument does not reduce (golden keeps the func_call) |

## The fix: enum cast forms (R11V526_ECAST_OFF, src/TypeEmit.cpp)

Golden grids EC/ea01-ea15 and EC/eb01-eb14 (every member of every enum read
off the golden dump). Each row is the rule the fix writes; the implementer's
binary wrote the third column.

| form | golden (the fix) | the implementer's binary | case |
|---|---|---|---|
| `int'(-1)`, `int'(-5)`, `int'(32'h8000_0001)`, `int'(-7)` | UINT:0 at 64 | `UINT:-1` / `UINT:-5` / `UINT:-2147483647` (no valid value; the module cont_assign fold lost its decompile) | ea01, eb12 |
| `8'(K)`, `6'(KN)`, K / KN a negative int parameter; `6'(S4)`, S4 `logic signed [3:0]` = -2 | UINT:<the bits at N> (253, 63, 62) | INT:-3 / INT:-1 / INT:-2 | ea03, eb04 |
| `signed'(4'hF)`, `signed'(8'h80)`, `signed'(3'b101)`, `signed'(8'hFE)`, `signed'(6'o77)` | INT:-(value & (2^(N-1)-1)): -7, 0, -1, -126, -31 | the two's complement: -1, -128, -3, -2, -1 | ea02, eb01, eb14 |
| `signed'(6'd33)`, `signed'(5'd20)` (decimal) | INT:<value> (33, 20) | -31, -12 | eb01, eb14 |
| `signed'(P)`, P `logic [3:0]` = 9 | INT:9 at 4 | INT:-7 | ea14 |
| `signed'(KN)` / `unsigned'(P)`, an int parameter; `signed'(5)`, `signed'(-2)`, `signed'(3 + 4)` | size 64 | size 32 | ea07, ea14, eb12, eb13 |
| `signed'('h9)` (unsized based) | size -1 | size 32 | eb13 |
| `unsigned'(-1)`, `unsigned'(KM)` (KM = -9) | UINT:<two's complement at 64> | UINT:<at 32> | ea14, eb12 |
| `unsigned'(S9)`, S9 `logic signed [7:0]` = -6 | UINT:250 at 8 | at 64 | eb12 |
| `unsigned'(8'hF0)` | HEX:F0 at 8 | UINT:240 at 64 | eb13 |
| `unsigned'(int'(7))` | decompile `$unsigned()` | `$unsigned(int'(7))` | ea07 |
| `4'('x)`, `4'(4'b1x0x)`, `8'('z)`, `8'(4'bx01z)` | BIN:<the operand's bits fitted to N, padded with an x / z top digit> (xxxx, 1x0x, zzzzzzzz, xxxxx01z) | INT:0 at 64 (the v1.87 form) | ea05, eb05 |
| `70'(5)`, `80'(7)`, `80'(64'hFFFF_FFFF_FFFF_FFFF)` (an enum wider than 64 bits, the value within 64) | UINT:<value> at N | INT:0 at 64 | ea06, eb05 |
| `shortint'(5)`, `shortint'(70000)`, `longint'(9)`, `shortint'(-2)`, `longint'(-5)` | UINT:<value at the width>, negative UINT:0 (4464 for 70000) | INT:0 at 64 | ea10, eb06 |
| `integer'(3)`, `integer'(-1)` | UINT:<the bits at 32> (3, 4294967295) | INT:0 at 64 | ea10, eb06 |
| `byte'(200)`, `byte'(5)` | INT:0 at 64 (the v1.87 form, kept) | the same | ea10, eb06 |

The fix sits inside the law's block (`lawOn(526, "R11U526_ENUMCASTRED_OFF")`),
so R11U526_OFF and R11U526_ENUMCASTRED_OFF remove it with the law.

## Attack grid

44 new cases (pristine 5da6720e2 against this pass with the two fixes, the
same base): scripts/check_probe.py status and dump-diff lines (DD), and the
downstream verdict of the uhdm2rtlil plugin (the downstream harness's `one()`
on each case, `-sv dut.sv`). EQUAL / NE = NOT_EQUAL. No case moved away on
the judge or on the downstream verdict. On the implementer's binary (before the
fixes) EC/ea01 read downstream DIVERGENT (pristine IDENTICAL): the one break.

| case | pristine 5da6720e2 | verified | downstream pristine | downstream verified | home |
|---|---|---|---|---|---|
| EC/ea01 | NE DD12 | NE DD3 | IDENTICAL | IDENTICAL | tools/probe/v11u526repro/cases/EC/ea01 |
| EC/ea02 | NE DD19 | EQUAL DD0 | DIVERGENT | IDENTICAL | tests/probe/v11u526repro/cases/EC/ea02 |
| EC/ea03 | NE DD24 | NE DD1 | DIVERGENT | IDENTICAL | tools/probe/v11u526repro/cases/EC/ea03 |
| EC/ea04 | NE DD20 | NE DD1 | DIVERGENT | IDENTICAL | tools/probe/v11u526repro/cases/EC/ea04 |
| EC/ea05 | NE DD20 | NE DD1 | DIVERGENT | IDENTICAL | tools/probe/v11u526repro/cases/EC/ea05 |
| EC/ea06 | NE DD16 | NE DD1 | DIVERGENT | IDENTICAL | tools/probe/v11u526repro/cases/EC/ea06 |
| EC/ea07 | NE DD16 | NE DD4 | DIVERGENT | IDENTICAL | tools/probe/v11u526repro/cases/EC/ea07 |
| EC/ea08 | NE DD32 | NE DD2 | DIVERGENT | IDENTICAL | tools/probe/v11u526repro/cases/EC/ea08 |
| EC/ea10 | NE DD12 | NE DD2 | EQUIVALENT | IDENTICAL | tools/probe/v11u526repro/cases/EC/ea10 |
| EC/ea11 | NE DD4 | EQUAL DD0 | EQUIVALENT | IDENTICAL | tests/probe/v11u526repro/cases/EC/ea11 |
| EC/ea12 | NE DD94 | EQUAL DD66 | STATUS_DIFF OK/NO_GATES | IDENTICAL | tests/probe/v11u526repro/cases/EC/ea12 |
| EC/ea13 | NE DD122 | NE DD114 | DIVERGENT | DIVERGENT | tools/probe/v11u526repro/cases/EC/ea13 |
| EC/ea14 | NE DD22 | NE DD7 | DIVERGENT | DIVERGENT | tools/probe/v11u526repro/cases/EC/ea14 |
| EC/ea15 | NE DD37 | NE DD6 | DIVERGENT | IDENTICAL | tools/probe/v11u526repro/cases/EC/ea15 |
| EC/eb01 | NE DD24 | NE DD2 | DIVERGENT | IDENTICAL | tools/probe/v11u526repro/cases/EC/eb01 |
| EC/eb04 | NE DD24 | EQUAL DD4 | DIVERGENT | IDENTICAL | tests/probe/v11u526repro/cases/EC/eb04 |
| EC/eb05 | NE DD40 | NE DD2 | DIVERGENT | IDENTICAL | tools/probe/v11u526repro/cases/EC/eb05 |
| EC/eb06 | NE DD20 | NE DD2 | EQUIVALENT | IDENTICAL | tools/probe/v11u526repro/cases/EC/eb06 |
| EC/eb09 | NE DD38 | NE DD21 | DIVERGENT | IDENTICAL | tools/probe/v11u526repro/cases/EC/eb09 |
| EC/eb12 | NE DD31 | NE DD6 | DIVERGENT | IDENTICAL | tools/probe/v11u526repro/cases/EC/eb12 |
| EC/eb13 | NE DD30 | NE DD2 | DIVERGENT | IDENTICAL | tools/probe/v11u526repro/cases/EC/eb13 |
| EC/eb14 | NE DD26 | EQUAL DD0 | DIVERGENT | IDENTICAL | tests/probe/v11u526repro/cases/EC/eb14 |
| IA/aa01 | NE DD112 | EQUAL DD4 | EQUIVALENT | IDENTICAL | tests/probe/v11u526repro/cases/IA/aa01 |
| IA/aa02 | NE DD216 | NE DD216 | STATUS_DIFF OK/NO_GATES | STATUS_DIFF OK/NO_GATES | tools/probe/v11u526repro/cases/IA/aa02 |
| IA/aa03 | NE DD112 | EQUAL DD4 | EQUIVALENT | IDENTICAL | tests/probe/v11u526repro/cases/IA/aa03 |
| IA/aa04 | NE DD76 | EQUAL DD4 | EQUIVALENT | IDENTICAL | tests/probe/v11u526repro/cases/IA/aa04 |
| IA/aa05 | NE DD195 | NE DD177 | EQUIVALENT | EQUIVALENT | tools/probe/v11u526repro/cases/IA/aa05 |
| IA/aa06 | NE DD438 | NE DD438 | IDENTICAL | IDENTICAL | tools/probe/v11u526repro/cases/IA/aa06 |
| IA/aa07 | NE DD144 | EQUAL DD0 | EQUIVALENT | IDENTICAL | tests/probe/v11u526repro/cases/IA/aa07 |
| IA/aa08 | NE DD134 | EQUAL DD26 | EQUIVALENT | IDENTICAL | tests/probe/v11u526repro/cases/IA/aa08 |
| IA/aa09 | NE DD76 | EQUAL DD4 | EQUIVALENT | IDENTICAL | tests/probe/v11u526repro/cases/IA/aa09 |
| IF/fa01 | NE DD172 | EQUAL DD14 | STATUS_DIFF OK/NO_GATES | IDENTICAL | tests/probe/v11u526repro/cases/IF/fa01 |
| IF/fa02 | NE DD77 | NE DD61 | IDENTICAL | IDENTICAL | tools/probe/v11u526repro/cases/IF/fa02 |
| IF/fa03 | NE DD683 | NE DD327 | STATUS_DIFF OK/NO_GATES | IDENTICAL | tools/probe/v11u526repro/cases/IF/fa03 |
| IF/fa04 | NE DD238 | EQUAL DD14 | STATUS_DIFF OK/NO_GATES | IDENTICAL | tests/probe/v11u526repro/cases/IF/fa04 |
| IF/fa05 | NE DD104 | EQUAL DD68 | STATUS_DIFF READ_FAIL/NO_GATES | IDENTICAL | tests/probe/v11u526repro/cases/IF/fa05 |
| IF/fa06 | NE DD444 | NE DD392 | EQUIVALENT | EQUIVALENT | tools/probe/v11u526repro/cases/IF/fa06 |
| IF/fa07 | NE DD175 | NE DD111 | STATUS_DIFF OK/NO_GATES | DIVERGENT | tools/probe/v11u526repro/cases/IF/fa07 |
| IF/fa08 | NE DD316 | NE DD154 | STATUS_DIFF OK/NO_GATES | IDENTICAL | tools/probe/v11u526repro/cases/IF/fa08 |
| IS/sa02 | NE DD136 | EQUAL DD116 | STATUS_DIFF OK/READ_FAIL | IDENTICAL | tests/probe/v11u526repro/cases/IS/sa02 |
| IS/sa03 | NE DD526 | NE DD486 | STATUS_DIFF READ_FAIL/OK | STATUS_DIFF READ_FAIL/OK | tools/probe/v11u526repro/cases/IS/sa03 |
| IS/sa04 | NE DD188 | EQUAL DD108 | STATUS_DIFF OK/READ_FAIL | IDENTICAL | tests/probe/v11u526repro/cases/IS/sa04 |
| IS/sb01 | NE DD156 | EQUAL DD116 | STATUS_DIFF OK/READ_FAIL | IDENTICAL | tests/probe/v11u526repro/cases/IS/sb01 |
| WC/wa01 | NE DD1082 | NE DD986 | STATUS_DIFF NO_GATES/OK | IDENTICAL | tools/probe/v11u526repro/cases/WC/wa01 |
| WC/wa02 | NE DD576 | NE DD544 | STATUS_DIFF NO_GATES/OK | STATUS_DIFF NO_GATES/OK | tools/probe/v11u526repro/cases/WC/wa02 |
| WC/wa03 | NE DD71 | NE DD71 | EQUIVALENT | EQUIVALENT | tools/probe/v11u526repro/cases/WC/wa03 |
| WC/wa04 | NE DD62 | NE DD48 | EQUIVALENT | EQUIVALENT | tools/probe/v11u526repro/cases/WC/wa04 |
| WS/sw01 | NE DD348 | NE DD337 | STATUS_DIFF NO_GATES/CRASH | DIVERGENT | tools/probe/v11u526repro/cases/WS/sw01 |
| WS/sw02 | NE DD819 | NE DD815 | IDENTICAL | IDENTICAL | tools/probe/v11u526repro/cases/WS/sw02 |
| WS/sw03 | NE DD222 | NE DD212 | STATUS_DIFF NO_GATES/CRASH | DIVERGENT | tools/probe/v11u526repro/cases/WS/sw03 |
| WS/sw04 | NE DD299 | NE DD291 | STATUS_DIFF NO_GATES/CRASH | DIVERGENT | tools/probe/v11u526repro/cases/WS/sw04 |

Implementer's grid on this binary: the 12 tests/probe/r11u526repro cases EQUAL
(10 moved, ia05 and ia06 EQUAL on both); the 26 tools/probe/r11u526repro cases
all move toward golden or stay (ec05 reaches STRICT_NOTEQUAL `differ:fullname`);
downstream of those 26: 15 move toward golden, 10 stay, ws03 IDENTICAL -> EQUIVALENT
(the RTLIL differs only by one autoidx number, `$pub@1054` / `$pub@1055`; the
package Rhs now IS golden's func_call, the pristine one was a decimal UINT; the
law's, not a fix's: R11U526_PKGCALLWIDE_OFF gives IDENTICAL back), no other
moves away.

## Residues (ranked by downstream effect)

| rank | cases / rows | first differing object (golden / ours) |
|---|---|---|
| 1 | WS/sw01 R, O; WS/sw03 N | a wide package function the v1.88 evaluator cannot reduce (a loop of 128-bit shifts, a 65-bit literal return, an 80-bit xor of a local): golden keeps the func_call, ours the BIN image of the true value (downstream DIVERGENT; CRASH on the pristine binary) |
| 2 | WS/sw04 | a wide arithmetic return (`-72'(2)`, `96'(3) << 64`): golden UINT of Surelog's 64-bit evaluation at the declared width with the decimal decompile (18446744073709551614, 3), ours the BIN image (DIVERGENT; CRASH on the pristine binary) |
| 3 | WS/sw03 B | a vector built by a self select write: golden BIN with the bits as decompile, ours BIN without decompile |
| 4 | IF/fa07 | `p.d[w][k].b` (a struct member after the selects): golden two bit_selects `p.d[w]`, `p.d[w][k]`, ours `ref_obj d[w][k]` (the pristine shape; downstream STATUS_DIFF -> DIVERGENT) |
| 5 | IF/fa02 | `p.d[w][7:5]` (a part-select after the index): golden one var_select [w, part_select 7:5], ours part_select `p.d[w][7:5]` (the law abstains on a range select) |
| 6 | IF/fa06 | `assign i[1].d[0][0] = a` in the top (an interface-array element, no port): golden ref_obj `d` + an unnamed var_select, ours one var_select named `d` (pristine bit_select `d[0]`) |
| 7 | IF/fa03, fa08 | index-object names inside the var_select (`d[g / 4][(g / 2)%2][g%2]` in a generate loop, `p.d[s][s[0]]`) |
| 8 | IS/sa03 | a slice with parameter bounds `b[L:L-1]` (the law abstains; golden READ_FAIL on its own) |
| 9 | IA/aa02, aa05, aa06 | written selects, `~b`, a concatenation and an empty connection, gate and UDP arrays: the law does not apply (pristine = verified) |
| 10 | EC (ea01, ea07, ea08, ea14, ea15, eb01, eb05, eb06, eb12, eb13) | the module cont_assign fold of an enum member: golden decompile the value and the BASE width (32 for int), ours no decompile and the member's size (the implementer's residue, another site) |
| 11 | EC/ea13, ea14 C, eb09 | an enum typedef in a function scope (missing from our module listing); `(3'(2))` parenthesised (not a cast initializer); a typedef'd base's range listing |
| 12 | WC/wa01-wa04 | the module import copy of the package parameter (the implementer's residue); octal / decimal / > 64 wildcard casts abstain |

## Switch-off identity

Same output path, the old database deleted first, every switch unset but the
named ones. pris = pristine 5da6720e2 binary, impl = the implementer's binary.

| set | databases | R11U526_OFF = pris | six R11U526_*_OFF = pris | R11V526_OFF = impl | moved by the pass |
|---|---|---|---|---|---|
| tests/probe/r11u526repro + v11u526repro cases | 29 | 29 | 29 | 29 | 27 |
| tools/probe/r11u526repro + v11u526repro cases | 60 | 60 | 60 | 60 | 52 |
| 20 random probe cases (seed 526) | 20 | 20 | 20 | 20 | 0 |
| 20 random uhdm2rtlil rows + the 9 rows the pass moves | 29 | 29 | 29 | 29 | 9 |

Each single switch alone changes only its own law's rows (grid: ENUMCASTRED 6,
IFPATHVARSEL 8, IFSLICEPS 4, ARRUDPWHOLE 9; tools: 26, 6, 3, 3, UNKCASTIMG 7,
PKGCALLWIDE 7; uhdm2rtlil: 1, 2, 1, 2, 1, 2).

## Gate (final binary, base 5da6720e2, against the control rows of that base)

| stage | rows | result |
|---|---|---|
| probe (tests/probe, every case) | 34639 | regressions 0; conversions 5 (r11u154repro/gs/g2, r11u307repro/cases/GA/a03_positional, r11u307repro/cases/NG/g13_array, r11v147repro/brk/pos/w10_modarr, v11u305repro/cases/VM/vm07_instarr); the 29 new cases (12 r11u526, 17 v11u526) EQUAL strict-equal; EQUAL 31515 -> 31549 |
| uhdm2rtlil, both modes | 1533 x 2 | regressions 0; conversions 12 (arraycells, enum_sized_cast_member, gen_scope_iface_member_clk_actual, iface_2d_member_elem_select, iface_array_slice_actual, instance_array_port_split, both modes) |
| Surelog suite minus the fenced tests, both modes | 794 x 2 | regressions 0, conversions 0, changes 0 |
| sv-tests | 2346 | regressions 0, conversions 0, changes 0 |
| downstream | 1533 | 10 rows move, none away: STATUS_DIFF 17 -> 10, IDENTICAL 1350 -> 1356, EQUIVALENT 73 -> 74, DIVERGENT 25 -> 25; arraycells EQUIVALENT -> IDENTICAL; enum_sized_cast_member, gen_scope_iface_member_clk_actual, iface_2d_member_elem_select, iface_array_slice_actual -> IDENTICAL; instance_array_port_split DIVERGENT -> IDENTICAL; inside_wildcard_pattern_member DIVERGENT -> EQUIVALENT; pkg_struct_param_const_function CRASH -> EQUIVALENT; pkg_struct_param_default_const_function, struct_param_member_bit_select CRASH -> DIVERGENT |

Every headline number of the implementer's README reproduces on the full
stages (the implementer ran samples): probe 5, uhdm2rtlil 12, downstream 42
targets STATUS_DIFF 17 -> 10 with the same 5 IDENTICAL, 2 EQUIVALENT and the 3
crashes gone, arraycells EQUIVALENT -> IDENTICAL, sv-tests 0.

## Open for the master

- tools/probe/r11u526repro/cases/WS/ws03 (the implementer's own residue
  case, not a corpus row): downstream IDENTICAL on the pristine binary,
  EQUIVALENT on this pass. The database moved TO golden (the package Rhs of
  `build(BASE)` is now golden's func_call); the RTLIL differs only in one
  autoidx (`$pub@1054` / `$pub@1055`), the synthesized netlists are equal.
  Left as is: undoing it means writing the wrong decimal UINT again. No corpus
  row of the downstream stage moved away.
- No independent re-verification of the two verifier fixes ran (a verifier
  fixes; the master's landing sweep is the next gate).
