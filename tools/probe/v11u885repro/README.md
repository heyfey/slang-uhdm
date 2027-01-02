# Pass 885, verifier (v11u885repro): ACCEPT-WITH-FIX

Base: the pushed head 135b6976ab (passes up to 884). The implementer's patch
r11u885 was moved onto this base by the master (one conflict in
src/law/LawState.h, both sections kept). Pins: slang v12.3, Surelog and UHDM
v2.3. Direction everywhere: LHS, `<`, `-`, golden = Surelog; RHS, `>`, `+` =
ours. Every cell below is run in both views (parse and `--elabuhdm`) with the
harness's accept options, golden against the base binary and against the
verified binary, and read by the comparators' chain, by object keys
(idlist23: kind, name, line:col, parent) and by the fields the law writes.
Exit status of our binary, of uhdm-dump (three databases) and of both
comparators is recorded for every cell: 0 on every run of every grid below
(uhdm-cmp 255 = not equal, no signal), no Surelog failure on any cell.

## Verdict per law

| law | site | verdict | the rule written twice? |
|---|---|---|---|
| § evalBodyBlockLocalBare885 | TaskFuncEmit.cpp, the assignment arm of stampEvalFuncLocals497 | ACCEPT | no: it is one more clause of the one question "what does evalFunc's local_vars hold for this name" that the same function answers (the caller-seed shadow of the verifier of 497, forInitStampFirstOfName729); no other site decides the stamp of a body store |
| § genProcFoldUntypedOpBare885 | ExprEmit.cpp, the generate-process parameter fold (genProcParamFold) | ACCEPT | yes, by rule: "the read copies the parameter's elaborated constant, typespec included or absent" is also written at caFoldTsFollowsPa487 (the continuous-assignment fold, ParamEmit.cpp / TaskFuncEmit.cpp) and at the declared-type arms of the same fold (154, 266, 578); the answers agree on every cell of grid G; a merge would edit older laws in place, so it is not done here |
| § caOpCallNotReached885 | TaskFuncEmit.cpp, ElabCallScan (walk885) and bareFormalTsReached | ACCEPT-WITH-FIX | yes, and with two answers before the fix: the call's ACTUALS were stamped by the argument writer of ExprEmit.cpp (argCtxOk / stampCond48) where this law left the formals untyped; the fix § caOpCallArgsBare885v makes that writer ask the same set. Older narrower writings of the same question stay as they are: caOpConstArgBare516, caOpRefArgBare546, caCondReduceStop (the ternary condition), ndaOpCallArg9 |
| § ndaFreshLhsAttrCopy885 | ModuleEmit.cpp, emitContAssigns' fresh net-declaration-assignment left side | ACCEPT | no other writer copies a net's attributes onto that left side; the generate cell writer (n08, k28, k29) and the interface writer (k40, k41) are named gaps |

## Item (0): the database uhdm-dump could not print, and every cast of the patch

The arm of § ndaFreshLhsAttrCopy885 reads `nit->second` through
`(const UHDM::net*)` only after a switch on its UhdmType: logic_net,
struct_net, enum_net, integer_net, time_net, packed_array_net. All six derive
from `UHDM::net` (UHDM generated headers: `class X final : public net`) and
`net` holds `Attributes()`; array_net derives from `nets`, not `net`, and
takes the default arm (no read). The other casts of the patch: the clone of
an attribute (`clone_tree` of an `attribute` returns an `attribute`), the
begin / named_begin casts of evalBodyBlockLocalBare885 (each after its
UhdmType test), and slang's `as<>` in walk885 (each after its `kind` test).

Grid K (tools/probe/v11u885repro/cases/K, equal cells under
tests/probe/v11u885repro/cases/K), every net class with an attribute and an
initializer, 40 cells x 2 views: reg, wire, logic, tri, wand, scalar wire,
signed reg, a struct net and a struct variable, an enum net and an enum
variable, integer, int, time, real, bit, packed-array wire and reg, unpacked
wire and reg (array_net), two declarators, the attribute on the second
declarator, `(* a *)`, `(* a = 1 *)`, `(* a = "s" *)`, two attributes, two
attribute instances, initializer a literal, an unsized literal, a net, an
operation, a parameter, none, a generate-if, a generate-for of three, an
interface (net and reg), an output-reg port with an initializer, a module
instantiated twice. Exit status 0 for our binary, uhdm-dump (g, p, n) and
both comparators in all 80 runs. Right on base and wrong after: 0. Object
keys neither golden nor the base has: 0. Attribute counts (golden / base /
verified): 2/1/2 in 23 cells (k01 k02 k04 k05 k12 k13 k16 k17(3/1/3)
k18-k21 k23-k25 k31-k36 k43(3/1/3)); gaps, golden copies and the law does
not reach: k09 time (2/1/1), k28 gen-if (3/2/2), k29 gen-for (7/4/4), k40
k41 interface (2/0/0).

## Item (a): the four tables

### caOpCallNotReached885 and argCtxOk: one decision

Grid A (tools/probe/v11u885repro/cases/A*; equal cells under
tests/probe/v11u885repro/cases/Aca, Anda): 23 expression forms x 5
positions + 5 constant positions, both views. F = the bare formal `N` typed
(io_decl ref_typespec), A = the actuals `n`, `i` stamped; golden / base /
verified, parse view (the elaborated view agrees, see the grid files).

| form (continuous assignment) | golden F,A | base | verified |
|---|---|---|---|
| `f(n,i)`, `~f`, `f & 8'hff`, `f & P`, `f & i[0]`, `f & st.a`, `f & g(i)`, `f & A` (enum), `f & top.w` (hierarchical), `{2{f}}`, `{8'h00, f}`, `8'hff & f`, `(f & 8'hff) \| 8'h01` | yes,yes | yes,yes | yes,yes |
| `f & w` (net), `f & v` (variable), `f & i` (port), `f & i[7:0]`, `s ? i : f`, `(f & 8'hff) \| w`, `f(1'b1,8'h03) & w`, `w & f` | no,no | yes,no | no,no |
| `1'b0 ? i : f`, `{i, f}` (f04, f06, f07 the condition, f15 in a generate block) | no,no | yes,yes | no,no (the implementer's patch alone: no,yes with a ref_typespec WITHOUT an actual: a field state neither golden nor the base has) |

| position | golden | base | verified |
|---|---|---|---|
| net declaration initializer | F = A = "the call is run": the whole initializer yes; any operation no in the definition view (ndaOpCallArg9's rule), the elaborated view as the continuous assignment | the formal typed everywhere | the net / variable / port / part-select / ternary / concatenation cells as golden (11 cells converted); the constant-operand cells keep the base (abstention, residue Anda/e04) |
| variable initializer | formal untyped in the definition view, no actual stamp | typed | base's bytes (the law does not read variable initializers; residue Avar) |
| port actual | formal typed, actuals never stamped | stamped | base's bytes (another writer, not this question) |
| procedural right side | not reached | not reached | equal in all 46 runs |
| parameter value, generate condition | formal typed | typed / untyped for the generate condition | base's bytes |

Golden's rule in one sentence: Surelog types a call's formals and stamps its
actuals in the same step, exactly when the reducer runs the call, and the
reducer runs a call under an operation only when every other operand of
every operation on its path is a constant, a parameter, an enum member, a
bit select, a member select, a hierarchical name, an operation or a call; a
net, variable or port reference, a part select, or a concatenation or
ternary operand of those stops it. Golden's two columns agree on every cell,
so one predicate answers both; the fix makes the actual writer ask the law's
set (below). The five kinds of the law's predicate are golden's boundary as
measured: bit select (e08), member (e10), hierarchical name (e20), enum
member (e19) pass; part select (e09), net, variable, port block.

### evalBodyBlockLocalBare885

Grid B (tests/probe/v11u885repro/cases/B, residues under
tools/probe/v11u885repro/cases/B), one axis at a time from `begin : blk reg
[7:0] t; t = 8'd5; f = t & x & y; end`, called from a continuous
assignment. Stamp on the stored literal, golden / base / verified:

| axis | cells | golden | base | verified |
|---|---|---|---|---|
| the outermost block, named or not, ANSI header with a begin, automatic, static, `$unit`, a generate block, a generate-for of three, two callers, called from a parameter | b01 b02 b07 b25 b36 b27 b29 b37 b38 b22 | bare | stamped | bare |
| types integer, int, logic, a typedef; values unsized decimal, unsized based, a wider sized literal, two stores | b13 b14 b15 b16 b18 b21 b39 b35 | bare | stamped | bare |
| an outermost-block variable stored from a nested block | b31 b42 | bare | stamped | bare |
| a nested block's variable (b03 b43), the function's declaration part (b04), an ANSI body without begin (b06), a variable at function level and in the block (b33) | | stamped | stamped | stamped |
| stores that are no plain name: bit select, part select, member, `+=`, `++`; a real; a parameter or an expression as value; a for header | b08 b09 b10 b11 b12 b17 b19 b20 b05 | as base | = golden | unchanged |
| called only procedurally, never called, a task, a class method | b23 b24 b30 b34 | bare | bare | unchanged |
| a package function (r21, b26), an interface function (b28) | | bare | stamped | bare; the cell stays open at another writer (the package typespecs' vpiInstance; the interface's net names) |

The package "abstention" of the implementer's CLAUSES is no abstention: the
law fires there and gives golden's store; its line is reworded. The law cuts
into one clause of § evalFuncLocalLitTs497 (the plain-name store arm) only.
497's own probe directories are byte-identical (neighbours, below). b22's
key reading (ref_typespec under a constant, golden 2, base 2, verified 1) is
a coincidence of keys: the removed object is the stamp at 9:11, which golden
does not have; golden's two are the actuals of the parameter's call, a
residue of the base.

### genProcFoldUntypedOpBare885

Grid G (tools/probe/v11u885repro/cases/G, equal cells under
tests/probe/v11u885repro/cases/G): 15 value forms x 6 positions. The sites
that decide whether the folded constant of a parameter read carries a
ref_typespec: genProcParamFold with genProcFoldTsKeepsScope154,
sgnLitElabFreshIntTs266, genProcIpsOperandDeclTsClone578 and this law
(generate-scope process); caFoldTsFollowsPa487 (continuous assignment); the
module-process read. On the generate-scope process (x01, x05 a generate-for
of three, x06 a select bound): untyped operation, `E+1`, a chain `D = E`, a
sized literal, a negative literal, `$clog2(4)`, a `parameter` operation:
golden bare / base int_typespec / verified bare (both views); an unsized
decimal literal, a declared type, an override by a literal or an operation:
golden typed, base = verified = golden; `'d2` and an override by a sized
literal: residues of another writer (size and value, pass 887's ground),
moved toward golden; a package parameter: residue (line). Module process
(x02) and a generate block's port actual (x04): right on the base in every
form, unchanged. A generate block's continuous assignment (x03): open on the
base in every form at the folded constant's size (pass 887's ground),
unchanged. One answer everywhere the two sites meet.

Unisim FIFO18E1 / FIFO36E1: see the content scan section.

### ndaFreshLhsAttrCopy885

Grid K above and the implementer's N. The copy is a second attribute object
parented at the fresh left side, same name, line:col and value as the net's
(golden the same: k01 `attribute 'keep' 4:6 ^logic_net 'r'` twice). Golden
has no attribute on the cont_assign itself in any cell. n08 "a different
writer": the generate-scope net declaration assignment is written by the
generate cell writer of ModuleEmit.cpp, which this law does not reach; golden
copies there too (k28, k29): gap, base's bytes.

## Item (b): the three Surelog bug claims (records under the campaign's bugs area, uncommitted)

| claim | own minimal source | golden | verdict |
|---|---|---|---|
| an attribute on an operator lands on the next net | S/s01 `assign y = a & (* mark = "op" *) b; reg q;` (s02 a wire) | `mark` under the operation AND under logic_net q 3:7; with the declaration before (s09) or no declaration after (s03): under the operation only | a wrong BINDING against IEEE 1800-2017 5.12: not copied; zinit_error is a failing-test candidate |
| an attribute on an instance lands on the next net | S/s04 `(* keep = "yes" *) sub u(.a(a)); reg q;` (s05 a wire) | `keep` under logic_net q | wrong BINDING (5.12): not copied; issue_00655's KEEP part is a failing-test candidate |
| `deassign {a, b}` keeps the first operand | S/s06; also `release {a, b}` (S/s08, new) | the statement holds ref_obj a alone; `deassign a` (s07) equal | wrong VALUE against IEEE 1800-2017 10.6.1 / 10.6.2 (variable_lvalue includes a concatenation, A.8.5): not copied; assign3.2D is a failing-test candidate |

## Item (c): the rows

Conversions: the 7 lines of the implementer (gate section). The 9 tests
left, first key on this base (control base883, golden = cached golden):

| row | only golden / only ours | first key | mechanism | minimal source |
|---|---|---|---|---|
| YosysTests simple/zinit_error/synth.v | 2/0 | attribute 'src' 167:22 ^logic_net '_22_' | attribute on an operator leaks onto the next net | S/s01 (Surelog bug) |
| YosysTests regression/issue_00655/top.v | 20/5 on base883; 6/5 after | attribute 'dont_touch' ^logic_net (the copies, converted); left: the KEEP leak and parentless constants | leak (Surelog bug) and constants | S/s04 |
| Icarus ivltests/assign3.2D.v | 1/5 | ref_obj 'a' 36:15 ^deassign | deassign of a concatenation | S/s06 (Surelog bug) |
| Verilator t_typedef_signed.v | 9/4 | logic_typespec 'rc_t' 8:9 ^design | a `$unit` typedef used by a submodule's port: golden lists its own object under the design, ours lists the object the port net binds | Q/q07 (`typedef logic signed [3:0] rc_t;` + `module Test(input rc_t rc ...)` instantiated): keys golden `logic_typespec 'rc_t' 1:9 ^design` and `^-`, its range and constants; ours `logic_typespec 'rc_t' 1:9 ^logic_net 'rc'`. q05 (the typedef on the top's own port) is equal: the submodule port is the property |
| Zachjs relong/struct.sv | 12/2 | logic_typespec 'Word_t' 3:9 ^design | the same | Q/q07 |
| Verilator t_typedef_port.v | 14/11 | logic_typespec 'threeansi_t' 6:9 ^design | the same, further | Q/q07 |
| yosys_issues issue_3618 (uhdm2rtlil) | 1/8 | ref_typespec ^func_call 'narrow' | a func_call's ref_typespec bound to the return type | (the row; not reduced here) |
| YosysTests regression/issue_01360/top.v | 2/4 | logic_net 'not_an_empty_interface' ^interface_inst | yes, the extension rule of pass 883's verifier: in a `.v` file Surelog reads `logic x;` of an interface as a logic_net without typespec (vpiNet of the instance), in `.sv` as a variable | pair Q/q01 dut.v (golden logic_net, CMP_FAIL) / Q/q02 dut.sv (equal) |
| Verilator t_lint_implicit_port.v | 0/0 (uhdm-cmp: the implicit logic_net's place) | logic_net 'implicit_also' 16:30 | an implicit net named only inside an operation of a port actual: golden binds the ref_obj to the implicit net (vpiActual), ours leaves it unbound | pair Q/q03 `.data(~imp)` (CMP_FAIL) / Q/q04 `.data(imp)` (equal) |

## The fix: § caOpCallArgsBare885v (ExprEmit.cpp, stampCond48 of the call-argument writer; R11V885_CAOPARGS_OFF)

`!(!currentTf && !currentSubSym && <the call is in caOpBlocked885()>)`, the
set filled by ElabCallScan (the call runs `elabInvoked` first, so the set is
built before the first read). Pairs (CLAUSES): A/e14 `{i, f}` bare against
A/e22 `{8'h00, f}` stamped; R2v/v01 (two calls of one function, one blocked:
the formal typed by the other, the blocked call's actuals bare) against
R2v/v06 (both reached). Converted: the implementer's residues f04, f06, f07,
f15 (both views), A/e13, A/e14, R2v v01-v05 (a generate-for of three, two
instances of one parameterized module, a nested call under a blocked call, a
net declaration in a generate block). With R11V885_OFF set the verified
binary gives the implementer's bytes, with R11U885_OFF and R11V885_OFF the
base's (switch identity below).

## Grid totals (cells x views, verified binary)

| group | cells x views | right on base | right after | right before, wrong after |
|---|---|---|---|---|
| implementer R1 / R1b / R2 / N / O | 46 / 16 / 30 / 24 / 6 | 22 / 12 / 10 / 12 / 4 | 40 / 16 / 28 / 17 / 4 | 0 |
| A (ca / nda / port / proc / var / const) | 46 / 46 / 46 / 46 / 46 / 10 | 26 / 2 / 2 / 46 / 0 / 4 | 46 / 22 / 2 / 46 / 0 / 4 | 0 |
| B | 82 | 35 | 75 | 0 |
| G | 180 | 85 | 120 | 0 |
| K | 80 | 43 | 63 | 0 |
| R2v | 12 | 2 | 12 | 0 |
| S, Q | 18, 14 | 6, 8 | 6, 8 | 0 |

Cells with an object key neither golden nor the base has: 0 in every grid.
Cells with a field value neither golden nor the base has: 0 after the fix
(the ref_typespec without an actual of f04 f06 f07 f15 A/e13 A/e14 was the
only one found).

What the grids have in common, and the cell that flips it: one function
(R2v v01 two calls, v03 two functions); one instance (R2v v02, K k43 two
instances); a module scope (generate-if, generate-for of three: B b29 b37,
G x05, K k28 k29, R2v v04 v05; interface B b28, K k40; package B b26;
`$unit` B b27); `.sv` files (Q q01 `.v`); the call's operand is a net
(every operand kind in A); a literal value (every value form in B, G).

## Switch-off identity

Over the implementer's 61 cells and every cell of A, B, G, K, R2v, both
views: R11U885_OFF=1 with R11V885_OFF=1 gives the base binary's bytes, and
R11V885_OFF=1 alone gives the implementer's (rebased) binary's bytes, on
every cell (counts in the gate section).

## Neighbours (base against verified, byte for byte, both views)

Every dut.sv / dut.v under the implementer's and verifiers' probe
directories of the 56 passes the implementer named plus 881, 883, 884
(12 200 cells, both views): no death, no exit status moved, no tests/probe
case moved. Moved, all under tools/probe: the implementer's four (v11u854
AT/at09, D/da23, v11u546 C/c18_bitsel_arg, r11u691 LS/l15) and, by the fix,
v11u236 A/k5_pos, B/b03; v11u282 VC/vc11; v11u516 C/c06 c10 c13 c18; v11u546
B/b26, C/c01 c04 c11 c14 c16; v11u607 dflt/c08 c09; v11u820 landing/z01.
Against golden: 15 of them reach STRICT_EQUAL in both views, B/b03 reaches
STRICT_NOTEQUAL (line), landing/z01 stays CMP_FAIL closer to golden (dump
lines 207 to 186); each moved toward golden and none gained an object key
golden and the base lack (VC/vc11's key listing shows fewer unreached
duplicates in the elaborated view, not a reached object).

## Gate

Prediction, written before the gate ran (verified.bin, stages probe, surelog,
uhdm2rtlil, svtests, against the pushed head's baselines): regressions=0 in
every stage; probe: no conversion, the fresh cases of this pass only (46 of
the implementer, 140 of the verifier); surelog: 7 conversion lines,
Yosys/simple/task_func.v (d,t), YosysTestSuite/simple/task_func.v (d,t),
YosysTests/regression/issue_00888/top.v (d,t), Verilator/t_func_endian.v
(d); uhdm2rtlil: none; svtests: none. Content scan against the control of
the base: those 7, issue_00655/top.v (d,t) toward golden, Unisim FIFO18E1.v
and FIFO36E1.v (d,t), and possibly open rows with a call beside a net under
an operation of a continuous assignment (the fix), each to be read against
golden.

Result (exit status 0, as predicted):

    probe:      regressions=0 conversions=0 changes=0 only-fresh=186 only-committed=0
    evidence:   runs=150729 deaths=4 exit5=4 exit4=288 (the four KNOWN slang
                std::get deaths of results/known_deaths.txt; none new)
    surelog:    regressions=0 conversions=7 changes=0 only-fresh=0 only-committed=0
                (the 7 predicted lines, no other)
    uhdm2rtlil: regressions=0 conversions=0 changes=0 only-fresh=0 only-committed=0
    svtests:    regressions=0 conversions=0 changes=0

Content scan against the control of the base (two jobs): 78119 pairs, content
moved 202 = 186 fresh probe cases of this pass + 16 NOT_EQUAL rows; 2
RAW_STRICT_EQUAL (r11u123 canon t07, sv-tests tnoc: no content move). No
uhdm2rtlil row, no UVM row moved. The 16, each against its own golden
(object keys, multiset; "new" = a key neither golden nor the base has):

| row | views | base g-only/ours-only | after | new | reading |
|---|---|---|---|---|---|
| Yosys/simple/task_func.v, YosysTestSuite/simple/task_func.v, issue_00888/top.v | d,t | | equal | 0 | the conversions |
| Verilator/t_func_endian.v | d | | equal | 0 | the conversion (t: SURELOG_FAIL row, bytes only) |
| YosysTests/regression/issue_00655/top.v | d,t | 20/5 | 6/5 | 0 | the attribute copies of § ndaFreshLhsAttrCopy885; left: the KEEP leak (Surelog bug) and constants |
| Unisim FIFO18E1.v, FIFO36E1.v | d,t | 170/59 | 170/57 | 0 | one fold of genblk12 (§ genProcFoldUntypedOpBare885): `int_typespec '' 604:5` golden 0 / base 3 / after 2 and its ref_typespec under the constant (golden 89 / base 93 / after 92): toward golden, still open at the other folds (pass 887's ground) |
| AzadiRTL | t | | | 0 | fpnew_top.sv:71 `in_valid_i & opgrp_in_ready[fpnew_pkg::get_opgroup(op_i)]`: golden's definition view leaves op_i bare, its elaborated view stamps it; base stamped both, after bare / stamped (the fix: the call beside a port under an operation); `ref_typespec ^ref_obj 'op_i'` golden 5 / base 10 / after 5, the only key moved |
| Earlgrey_f49474bc | d | | | 0 | 131 keys removed, none added: the actuals' stamps of blocked calls (`ref_typespec ^ref_obj` rvalid_d 0/14/0, write_pending_q 21/42/21, read_en_buf 23/34/23, write_en_q 22/32/22, addr_collision_q 1/11/1, lc_hw_debug_en_latched_q 0/5/0 and 17 more, each now golden's count; lc_raw_test_rma_buf 1/4/2 toward) and one copy of `enum_typespec 'lc_ctrl_pkg::lc_tx_t' 60:3 ^ref_typespec` (golden 0 / base 19 / after 18) with its subtree (its enum_consts, range, constants: each one fewer, inside an object golden does not write); `ref_typespec ^constant` 13 fewer (golden 420543 / base 389678 / after 389665: the stamps of constant actuals of the same blocked calls, golden's grid rule Aca/e21; not localized one by one: the key carries no line) |
| Earlgrey_f49474bc | t | | | 0 | the same 131 keys removed, none added (key diff identical to the parse view's) |

## Landing check (master, land-change 1a)

The verified patch was applied on the pushed head, which is the
verifier's base: the four sources are the verifier's byte for byte.
The base binary of this check is the landing build of pass 883, both
views, the collection on.

Held-out cells of the master (`landing/z01` to `z04`), written before
the verified patch was read:

| Cell | What it holds | Before | After |
|---|---|---|---|
| z01 | parameters declared inside subroutines and in instances of generate blocks | STRICT_EQUAL | the same bytes, both views |
| z02 | subroutine formals declared in the body, calls of functions with several return types | not equal | the same bytes, both views |
| z03 | nets and variables with attributes, a reg declared for a port, implicit nets | not equal in the definition view, STRICT_EQUAL in the elaborated view | STRICT_EQUAL in both views (the attribute copy on the fresh left side: one object key only golden had, now ours too) |
| z04 | typedefs of the compilation unit | not equal | the same bytes, both views |

No cell holds a key that neither golden nor the base has; z02 and z04
keep the base's own objects outside golden (3 and 6).

Deaths: the patched binary was run on every source of the pass's four
directories (378 sources) in both views: every run exits 0.

Held cells (the landing cells of the earlier passes, 360 and 358 a
view): every one writes the same bytes before and after in each view,
except `v11u820repro/landing/z01`, which moves toward golden in both
views (the object keys only ours has fall from 23 to 20 and from 17
to 16, the keys only golden has stay 4). Two cells of the elaborated
view, `v11u771repro/landing/z02` and `v11u793repro/landing/z03`, were
compared by hand (the same bytes): Surelog did not give a golden for
them in this run. `v11u844repro/landing/z04` has no database on
either binary.

Own cells (373 a view): the 186 gated cases (46 of the implementer,
140 of the verifier) are STRICT_EQUAL after in both views (78 before
in the definition view, 114 in the elaborated view). Of the 187
evidence cells 64 are equal in the definition view and 73 in the
elaborated view (60 and 68 before); the others are the residues the
two READMEs name. By reached object keys no cell view is further from
golden than before, and none holds a key that neither golden nor the
base has. One evidence cell, `cases/B/b22_called_from_param`, reads
one more key only golden has (a ref_typespec under a constant: golden
2, base 2, after 1): the object that went is the stamp at 9:11 that
golden does not have, and golden's two are the actuals of the
parameter's call, which the base lacks as well (item (a) above).

### The landing gate

The landing binary, all five stages, exit 0, one gate with pass 887:

    probe       regressions=0 conversions=0 changes=0 only-fresh=244 only-committed=0
    evidence    runs=151109 deaths=4 (the four listed, inside slang)
    surelog     regressions=0 conversions=15 changes=0 only-fresh=0 only-committed=0
    uhdm2rtlil  regressions=0 conversions=0 changes=0 only-fresh=0 only-committed=0
    downstream  regressions=0
    svtests     regressions=0 conversions=0 changes=0

This pass's rows are the ones the verifier's gate read: Yosys and
YosysTestSuite simple/task_func.v and YosysTests
regression/issue_00888/top.v in both modes, Verilator
t_func_endian.v in the default mode, and the 186 fresh probe cases
(46 of the implementer, 140 of the verifier), all EQUAL. Content
scan against the control sweep of the head: the 268 moved databases
are the 202 the verifier's scan names and the 66 of pass 887's
verifier, and none else.
