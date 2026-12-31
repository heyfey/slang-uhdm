# Pass 875, verifier (v11u875repro): ACCEPT-WITH-FIX

Direction everywhere: LHS, `-`, `<`, golden = Surelog; RHS, `+`, `>` = ours.

Base: the pushed head e57870ebb8 (every pass up to 874) with the
implementer's patch moved onto it by the master (`git apply -3`, one
conflict in src/law/LawState.h resolved by keeping both sections: pass
874's `protoStub874` and this pass's two entries; read and right). Base
binary: the slot's pristine build of e57870ebb8. Control sweep: base874.

Verdict per law:

| law | site | verdict | the rule written twice? |
|---|---|---|---|
| § bitSelIndexNameRead875 | `srlgCaOperandScan49` (src/ParamEmit.cpp) | ACCEPT | no: one arm of the one reducer model; the type gate is the readFold arm's, shared with every older read |
| § portBareNameRead875 | `paramCaFoldRead`'s scan50 + the named-typedef gate `caReadThroughRealLhs` (src/ParamEmit.cpp) | ACCEPT-WITH-FIX (§ primTermBareNameRead875v: gate and UDP terminals) | no: one predicate (`srlgBareBodyParam875`) asked from the instance, unknown-module and (fix) primitive arms of one scan |
| § realParamVarInitConst875 | the elaborated variable writer (src/ModuleEmit.cpp) + `drainRealVarInit875` (src/ParamEmit.cpp) | ACCEPT-WITH-FIX (four fixes below) | YES: the integral arm above it states the same rule ("a variable initialised from a parameter takes the parameter's elaborated constant, a typespec reference named after the variable") with an encoder of its own; the real arm copies the param_assign's constant at the end of the design. Named for a merge pass (below) |

## 1. The merge and the implementer's grid on the moved patch

Pass 873 rewrote the child port writer after the implementer's base; the
port law reads port connections from slang's AST in `paramCaFoldRead`
(`InstanceSymbol::getPortConnections`, `UninstantiatedDefSymbol::
getPortConnections`), not from the port writer, so no hunk stands in a
function pass 873 changed. The implementer's 190 grid cells (cases/D, T, E,
both views) on rebased.bin against its final.bin results: the same verdict in
every cell (64 right on the base, 160 right after, 0 right before and wrong
after, 30 wrong on both); object keys neither golden nor the base has (idlist23,
every cell): 0, excess over both: 0.

## 2. The read table (item a): every position x golden

`parameter [3:0] P = 8` in `module top(input [10:0] v, input w, output [3:0] o)`
unless noted; BARE = golden's elaborated param_assign constant takes the
unlocated `logic_typespec [3:0]` (P is read), DECL = the declaration
typespec. Both views give the same answer in every cell. base / patched =
the binary's answer (patched = the verified binary).

| position | cell | golden | base | patched |
|---|---|---|---|---|
| CA right side, whole `P` | A/a01 | BARE | BARE | BARE |
| `P & 4'h1`, `P & {4{w}}`, `{4{w}} & P` | a02, a03, a04 | BARE | BARE | BARE |
| `~P`, `P == 4'd8`, `P + 1`, `4'd1 << P`, `(P & 4'h1) \| 4'h2` | a05, a06, a07, a56, a57 | BARE | BARE | BARE |
| `(P)`, `4'(P)`, `$clog2(P)` | a19, a54, a55 | BARE | BARE | BARE |
| `?:` arm, condition a net `w ? P : 0` | a08 | DECL | DECL | DECL |
| `?:` arm, condition a literal | a09 | BARE | BARE | BARE |
| `?:` condition `(P == 8) ? .. : ..` | a10 | BARE | BARE | BARE |
| concatenation member `{w, P}` | a11 | DECL | DECL | DECL |
| concatenation member `{w[0], P}` | B/b09 | BARE | BARE | BARE |
| replication member `{2{P}}`, count `{P{w}}` | a12, a13 | BARE | BARE | BARE |
| bit-select index `v[P]` (NEW, § bitSelIndexNameRead875) | a14, B/b05, a70, a71 | BARE | DECL | BARE |
| unpacked select `m[P]` | a61 | BARE | DECL | BARE |
| `v[P] \| v[P-1]`, `v[P] ^ v[0]` | a60, a62 | BARE | DECL | BARE |
| `v[P] & w` / `w & v[P]` (a net operand first) | D/s02, s03 | DECL | DECL | DECL |
| `1'b1 ? v[P] : w[0]` / `1'b1 ? v[P] : w` | B/b07 / b17 | BARE / DECL | DECL / DECL | BARE / DECL |
| `{1'b0, v[P]}` / `{w[0], v[P]}` | B/b18 / b08 | BARE / DECL | DECL / DECL | BARE / DECL |
| `v[P + 1]` / `v[w + P]` | B/b01 / b02 | BARE / DECL | DECL / DECL | BARE / DECL |
| select base `P[1:0]` | a15 | BARE | BARE | BARE |
| part-select bound `v[P:5]` | a16 | DECL | DECL | DECL |
| indexed part-select base `v[P+:2]`, width `v[0+:P]` | a17, a18 | DECL | DECL | DECL |
| a bare index in a generate block `if (1) assign o = v[P]` / `v[P[2:0]]` | B/b03 / b04 | DECL / BARE | DECL / DECL | DECL / BARE |
| a bare index in a for-generate | a65 | DECL | DECL | DECL |
| CA in an interface `assign o = v[P]` | a64 | BARE | DECL | BARE |
| CA left index `assign o[P] = w` | a52 | DECL | DECL | DECL |
| port actual `.a(P)` (NEW, § portBareNameRead875) | a20, B/b13 | BARE | DECL | BARE |
| `.a((P))`, `.a(P + 1)`, `.a({w, P})`, `.a({P})` | a21, a22, a23, B/b12 | DECL | DECL | DECL |
| `.a(P[2:0])` (a select of it) | a24 | BARE | BARE | BARE |
| `.a(v[P])` (an index inside an actual) | a59 | DECL | DECL | DECL |
| ordered `sub u(P, o)` / `sub u((P), o)` | a25 / a58 | BARE / DECL | DECL / DECL | BARE / DECL |
| two bare actuals `.a(P), .b(R)`, an unconnected output beside | a66, a67 | BARE | DECL | BARE |
| implicit named `.a`, wildcard `.*` (a parameter named `a`) | a68, a69 | BARE | DECL | BARE |
| unknown module `xsub u(.a(P))` | a26 | BARE | DECL | BARE |
| gate terminal `buf g(o[0], P)` (FIX § primTermBareNameRead875v) | a27, T/q_rng | BARE | DECL | BARE |
| UDP terminal `pu g(o[0], P)` (FIX) | a28, Q/u_bare | BARE | DECL | BARE |
| gate terminal `(P)`, `P + 1`; UDP `(P)`, `P + 1` | Q/q_paren, q_op, u_paren, u_op | DECL | DECL | DECL |
| gate terminal `P[3]`, `and g(o, P, w)`, gate array, in if- / for-generate (FIX) | Q/q_sel, q_and, q_array, q_genif, q_genfor | BARE | DECL | BARE |
| gate in an untaken branch | Q/q_untaken | DECL | DECL | DECL |
| interface instance port `ifc i(.a(P))` | a29 | BARE | DECL | BARE |
| parameter override `#(.S(P))` | a30 | DECL | DECL | DECL |
| net declaration assignment `wire [3:0] n = P`, `wire n = v[P]` | a31, a63 | DECL | DECL | DECL |
| variable initialiser `logic [3:0] r = P` | a32 | DECL | DECL | DECL |
| range bound of a net, a variable, a port | a33, a34, a35 | DECL | DECL | DECL |
| delay `assign #P` | a36 | DECL | DECL | DECL |
| generate condition, loop bound, case item | a37, a38, a39 | DECL | DECL | DECL |
| procedural: right side, `o = v[P]`, left index, if condition, case expression, loop bound, `$display(P)` | a40, a51, a41, a42, a43, a44, a45 | DECL | DECL | DECL |
| function argument `f(P)`, function body `return P[0]` | a46, a48 | DECL | DECL | DECL |
| immediate and concurrent assertion | a47, a53 | DECL | DECL | DECL |
| specify path delay `(w => o) = P` | a49 | DECL | DECL | DECL |
| localparam right side `Q = P` | a50 | DECL (Q BARE) | same | same |

The type axis at the old position `assign o = P & 4'h1` (T/o_*), at the bit-select
index (implementer's T/i_*), at the port (T/p_*) and at the gate terminal (T/q_*):
ranged, signed, logic, bit, ascending, typedef'd and a localparam take the bare
typespec; integer, int, untyped and `[0:0]` keep theirs; an untyped sized literal
has no typespec at all: the same answers at all four positions. ONE gate (the
readFold arm of `patchParamTypespecs`) decides for every read; the two new reads
only add a name to the read set (`names`), and the port read also feeds the
named-typedef gate (`caReadThroughRealLhs`, one more input to the one gate).

What the table says. Two statements cover it:
1. A continuous assignment's right side is reduced by UHDM's reducer, and P is
   read where that reduction reaches P's name. The reducer's own stops decide
   (a non-constant condition stops an arm; a bare NET operand stops a select
   beside it, a select of a net does not; a concatenation member after a bare
   net stops; part-select bounds and indexed part-selects are not reduced; a
   generate block's bare index is not). That is a control flow, not a syntax
   position: `{w, P}` DECL against `{w[0], P}` BARE, `1'b1 ? v[P] : w` DECL
   against `: w[0]` BARE. `srlgCaOperandScan49` is the model of that walk (one
   function); § bitSelIndexNameRead875 is its bit_select arm (the index is
   reduced), not a new position. The list of entries in tests/LAWS.md
   (49, 276, 520, 578, 582, 592, 779, 837, 859, 863, 865, 867, 875) are arms
   and stops of the one walk; golden's table is irregular in syntax, so the
   model stays a walk and is not replaced by one sentence over positions.
2. A port connection's actual (a module, an interface, an unknown module, a
   gate, a UDP; named, ordered, implicit or wildcard; in the body or in an
   instantiated generate block) reads P when it IS P's name or a select of
   P; nothing else at a port reads. That one sentence holds at every port
   cell above; with the fix it is ONE predicate at one site (scan50:
   `srlgHarvestSelBases50` for the select, `srlgBareBodyParam875` for the
   name) asked by every instance kind. Pass 50's select-base harvest at the
   port and this law's bare name are the two halves of it (no text to remove).
Every other position (declarations, ranges, delays, generate constructs,
procedural code, subroutines, assertions, specify, overrides) is no read.

The 16 D rows that did not convert do not stand on this table: their first
difference left is the unknown-module stub of pass 866 or a localparam chain
(section 5).

## 3. The variable initialiser (item a.2, b)

`real r = P` unless noted; golden's initialiser of the elaborated variable.

| variable | parameter | initialiser | golden | base | patched |
|---|---|---|---|---|---|
| real, realtime, integer, int, logic [7:0], bit, byte | real 2.5 | `P` | REAL:2.5 size 64, ref_typespec named after the variable to a copy of the real_typespec | nothing | the same (E/v_*) |
| int, integer, logic [7:0], bit, byte (whole value) | real 3.0 / 1.0 / -2.0 | `P` | UINT:3 / INT:-2 at the VARIABLE's width (32, 8, 1) | nothing | 64 in the moved patch; the variable's width with FIX § realVarInitWholeSize875v |
| shortreal | real | `P` | constant parented at the param_assign, reference named after the module | nothing | nothing (abstains) |
| time | real | `P` | no time variable at all (a logic_net `r` and a cont_assign) | a time_var | the moved patch minted a constant and a reference under the base's time_var (neither golden nor the base has them); FIX § realVarInitNoTimeVar875v: nothing |
| real | real, untyped real, integer, int, untyped int, ranged, time | `P` | the parameter's constant with its typespec | real / untyped real: nothing; integral: the integral arm (right) | right on every one |
| real | realtime | `P` | the constant with a time_typespec | nothing | the moved patch copied the base's real_typespec (wrong kind, an excess key); FIX § realVarInitRealtimeParam875v: nothing |
| real | shortreal | `P` | short_real_typespec | the base writes real_typespec at the parameter itself | nothing (pcv not real) |
| real | real | `(P)` | the constant (the name) | nothing | right (E/i_paren) |
| real | real | `P + 0`, `P * 2.0`, `real'(P)` | the folded constant, the same rule | a reference / operation | unchanged (abstains: an expression) |
| real | real | `-P` | an operation over a constant parented at the param_assign | | unchanged |
| real | `localparam real Q = P` | `Q` | Q's constant (REAL:2.5, Q's real_typespec): the same rule | nothing; Q's param_assign a reference | unchanged (abstains, pass 871's ground) |
| real | package `pk::P` | `pk::P` | constant without typespec | nothing | unchanged (abstains) |
| real (interface) | interface parameter | `P` | the same rule | a reference | unchanged (abstains) |
| real | `#(.P(4.5))` two instances, `#(.P(4))` | `P` | the override's value per instance | nothing | right (E/i_override2, i_override_int) |
| real | defparam `u1.P = 4.5` | `P` | REAL:4.5 | nothing; our param_assign holds the declared 2.5 | the moved patch copied 2.5 (a value golden does not write); FIX § realVarInitValueAgree875v: nothing |
| generate block, for-generate, task local | real | `P` | an assignment statement (other writer) | | unchanged |
| function local, class property, automatic and static procedural variable | real | `P` | right on the base | | unchanged |
| program variable | real | `P` | STRICT_NOTEQUAL value on both (another cause) | | unchanged |
| reg [8*3:1], wider, ranged string parameter, localparam, header | `parameter X = "abc"` | `X` | right on the base (the integral arm) | | unchanged |
| string | `parameter string X = "abc"` | `X` | STRING:abc size 24 with a string_typespec reference named after the variable: the same rule | nothing | unchanged (named gap: no row stands on it) |

Values (E/x_*): `3`, `-0.0`, `1e3`, `1_000.0`, `0.5`, `1.0e-3`, `-2.25` right
after; `1.5e20` (whole, outside 64 bits): golden UINT:0 at the param_assign and
the variable, a wrong value against IEEE 1800-2017 6.12 (a real is converted by
rounding to the nearest integer, here 150000000000000000000, not 0): not copied,
the base's bytes (E/x_big_frac, e06); `parameter integer P = 2.5`: golden keeps
REAL:2.5 at the integer parameter's param_assign (IEEE 1800-2017 6.20.2 with
10.8: the value is converted to the parameter's type, 3): Surelog's, a residue
of the integral arm (x_integer_from_real); `parameter realtime P = 1.5ns`: the
time literal abstains (x_timelit).

One rule, two texts: the integral arm (ModuleEmit.cpp, "A PARAM-ref init ...
FOLDS") computes the value from slang's constant and sizes it at the variable;
the real arm copies the parameter's param_assign constant at the end of the
design. With the whole-size fix both size a whole value at the variable; the
string case is a third instance of the same rule. The order: the real arm needs
a drain because the parameter's elaborated param_assign is written after the
variables. That is a third deferred copy of "the elaborated constant of
parameter P" (`drainPaNameCopySrc38`, `drainBoundReadsParamConst863`,
`drainRealVarInit875`), all three run from `drainPaNameCopySrc38` over
`elabParamPa` / `elabParamConst`. The smallest unification, for a merge pass:
one deferred-copy queue keyed by the parameter symbol ("copy P's settled
constant into this object at the end of the design") that the integral arm,
the real arm, the string case and the two older drains enqueue into; not small
enough for this pass.

## 4. Fixes (each switched, each with its own comment at the site)

| fix | switch | site | what | pair |
|---|---|---|---|---|
| § primTermBareNameRead875v | R11V875_PRIMREAD_OFF | scan50 in `paramCaFoldRead` (doInst takes `PrimitiveInstance`) | a gate's or a UDP's terminal is a port connection: the name and the select base are read | T/q_rng against Q/q_paren, q_op; Q/u_bare against u_paren; Q/q_genif against q_untaken; T/q_rng against T/q_integer |
| § realVarInitWholeSize875v | R11V875_WHOLESIZE_OFF | ModuleEmit.cpp (the width written at the mint) and `drainRealVarInit875` | a whole value is sized at the variable, a fraction stays 64 | E/v_int_whole against E/v_int; v_logic8_whole against v_logic8 |
| § realVarInitValueAgree875v | R11V875_VALAGREE_OFF | `drainRealVarInit875` | the copy is made only when the param_assign holds slang's value of the instance's parameter (a defparam'd one does not) | E/i_defparam_two against E/i_override2 |
| § realVarInitNoTimeVar875v | R11V875_TIMEVAR_OFF | ModuleEmit.cpp, the arm's condition | a `time` variable mints nothing | E/v_time against E/v_int |
| § realVarInitRealtimeParam875v | R11V875_RTPARAM_OFF | ModuleEmit.cpp, the arm's condition | a `realtime` parameter mints nothing | E/p_realtime against E/p_real |

Nothing else in the pass's functions, names or switches changed.

## 5. Grids and counts (verified binary)

| | cells (both views) |
|---|---|
| all (implementer's 95 + mine 207, two illegal cells of mine dropped) | 604 |
| right on the base | 241 |
| right after | 482 |
| right on the base and wrong after | 0 |
| wrong on both | 118 + 4 STRICT_NOTEQUAL on both (named residues, causes of other passes) |
| an object key neither golden nor the base has; a key above both counts (idlist23) | 0; 0 |

The value forms of P at both new reads (cases/V: `8`, `4'd8`, `'h8`, `'1`,
`4'b1000`, `4'bx000` at `v[P]`, `.a(P)` and `.a(P)` in a three-iteration
for-generate; 36 cells): golden BARE in all, base DECL, verified BARE, every
one STRICT_EQUAL after, no key outside golden. They are counted above.

Switch-off identity (bytes, every compiled cell of cases/A, B, E, Q, T and the implementer's, both views): with
`R11U875_OFF=1 R11V875_OFF=1` the verified binary equals the base binary on
608 of 608 views (568 + cases/V and B/b17, b18); with `R11V875_OFF=1` it
equals rebased.bin (the implementer's patch) on 608 of 608.

Neighbours (item e): the probe cases of passes 49, 276, 520, 578, 582, 592,
779, 837, 842, 851, 859, 863, 865, 867, 873 (implementer and verifier
directories, tests/probe and tools/probe: 3213 cases, both views), base against
verified, byte for byte: 6326 views identical, 76 views rejected by slang on
both (exit 3, v11u851 H/R cells), 24 views moved = 12 cases, every one
CMP_FAIL on the base and STRICT_EQUAL after, no key outside golden:
tests/probe/v11u276repro VR/vr22_xor_index (an open probe row: the gate's
conversion), tools/probe/r11u867repro E/e01 and T/t01, t02, t03, t05, t07,
t08, t10, tools/probe/v11u582repro GRID/r02f_varinit and r02w_varinit,
tools/probe/v11u867repro Z/a07_port_actual (residue cells of earlier passes
now right).

## 5b. The rows (vg.sh on the verified binary, both modes, every golden a cache hit)

8 rows convert in both modes (pr542, FE, GTHE4_CHANNEL, GTYE4_CHANNEL,
GTM_DUAL, GTYE3_COMMON, HBM_ONE_STACK_INTF, HBM_TWO_STACK_INTF): the
implementer's 16 lines reproduced. The 20 that do not (keys only golden has /
only ours has, idlist23 multiset, default mode; base = control base874):

| row | base go/oo | after go/oo | first difference left | mechanism |
|---|---|---|---|---|
| OSERDESE3 | 22/1 | 2/1 | 82:37 `localparam real SIM_VERSION_REG = SIM_VERSION`: golden a constant, ours a ref_obj | a chained real parameter's elaborated constant (pass 871's ground) |
| ISERDESE3 | 65/1 | 41/1 | 86:37 the same chain; then the SIP_ISERDESE3_INST stub | chain + pass 866's unknown-module stub |
| TX_BITSLICE_TRI | 95/2 | 63/2 | 92:42 `localparam real REFCLK_FREQUENCY_REG = REFCLK_FREQUENCY`, 94:37 SIM_VERSION_REG; then the SIP stub | chain + stub |
| TX_BITSLICE | 183/2 | 115/2 | 102:42, 104:37 the same chains; SIP stub | chain + stub |
| RX_BITSLICE | 199/2 | 123/2 | 115:42, 117:37 chains; SIP stub | chain + stub |
| RXTX_BITSLICE | 273/3 | 169/3 | 135:45, 138:37 chains; SIP stub | chain + stub |
| BITSLICE_CONTROL | 335/1 | 203/1 | 159:37 chain; SIP stub | chain + stub |
| GTHE3_CHANNEL | 3163/2 | 1787/2 | 1053:40 `localparam real RX_PROGDIV_CFG_REG = RX_PROGDIV_CFG`, 1152:40; SIP stub | chain + stub |
| GTYE3_CHANNEL | 3614/2 | 1978/2 | 1195:40, 1314:40 chains; SIP stub | chain + stub |
| GTHE3_COMMON | 303/0 | 3/0 | the SIP_GTHE3_COMMON_INST instance's param_assign of SIM_RESET_SPEEDUP | the unknown-module stub's overrides (pass 866 / 878) |
| HSADC | 135/12 | 131/12 | SIP_HSADC_INST: golden a module_inst with ports | stub |
| HSDAC | 127/0 | 123/0 | SIP_HSDAC_INST ports | stub |
| ILKN | 599/0 | 499/0 | SIP_ILKN_INST ports | stub |
| GTHE4_COMMON, GTYE4_COMMON | 799/0, 859/0 | 479/0, 511/0 | SIP_* ports | stub |
| CMAC, CMACE4 | 1215/0, 1399/0 | 899/0, 1035/0 | SIP_* ports | stub |
| PCIE_3_1, PCIE40E4, PCIE4CE4 | 5399/0, 4509/0, 4893/0 | 2563/0, 2473/0, 2625/0 | SIP_* ports (two unlocated constants of the stub's parameters first in key order) | stub |

Every one moves toward golden and none gains a key ours alone has. The
implementer's group "string-variable initialiser constants" (the BITSLICE
rows, GTHE3_CHANNEL, GTYE3_CHANNEL) is not what golden shows: their first
difference is the same `localparam real X_REG = X` chain as OSERDESE3 (a real
parameter, not a string variable); a `reg [8*N:1] X_REG = X` string variable
initialiser is right on the base (E/s_reg_*). So nine rows stand on the
chained real parameter (pass 871's ground: the verifier of 871 in slot G, not
merged here) and eighteen on pass 866's stub (pass 878's ground; HSDAC, ILKN,
GTHE4_COMMON confirmed by their first key left). The string variable of a
`string` parameter (E/s_string_var) is the same rule as
§ realParamVarInitConst875 for a string, a named gap with no row on it.

## 6. Prediction of the gate's movers (written before the gate)

- probe: conversion of v11u276repro VR/vr22_xor_index; the implementer's 30
  and my 65 new cases EQUAL (fresh); no other mover.
- surelog: the implementer's 16 lines (Icarus pr542.v; Unisim FE.v,
  GTHE4_CHANNEL.v, GTYE4_CHANNEL.v, GTM_DUAL.sv, GTYE3_COMMON.v,
  HBM_ONE_STACK_INTF.v, HBM_TWO_STACK_INTF.v; both modes); no other.
- uhdm2rtlil: no mover. svtests: no mover.
- content scan: the conversions, the fresh cases, Earlgrey_f49474bc in both
  modes (open); any row with a gate or UDP terminal that is a ranged parameter
  (toward golden).

## 7. The gate and the content scan

`tests/sweep.sh --corpus "probe surelog uhdm2rtlil svtests"` on the frozen
verified binary (md5 148f995785969e61a4068c43ec05b361), exit 0:

- probe: `regressions=0 conversions=1 changes=0 only-fresh=95 only-committed=0`
  (CONVERSION v11u276repro/cases/VR/vr22_xor_index NOT_EQUAL -> EQUAL; the 95
  fresh cases: the implementer's 30 and my 65, all EQUAL). Evidence cells:
  runs=147030 deaths=4, all four KNOWN (slang v12.3's std::get, r11u853 TU/tu03
  and v11u511 CQ/cq04, both views); deaths the base does not have: 0.
- surelog: `regressions=0 conversions=16 changes=0`: pr542, FE, GTHE4_CHANNEL,
  GTYE4_CHANNEL, GTM_DUAL, GTYE3_COMMON, HBM_ONE_STACK_INTF,
  HBM_TWO_STACK_INTF in both modes, exactly the prediction and the
  implementer's 16 lines.
- uhdm2rtlil: `regressions=0 conversions=0 changes=0`.
- svtests: `regressions=0 conversions=0 changes=0` (the one TIMEOUT,
  uvm_tb_build_ss_tb, is TIMEOUT in the baseline and the control).

Content scan against base874 (two jobs, outside the lock): content moved in
154 databases: the 95 fresh cases, vr22_xor_index, the 28 rows of the pass in
both modes (the 16 conversions and the 20 open rows of section 5b, each toward
golden), and Earlgrey_f49474bc in both modes (open before and after). Known
noise: t07_nested_struct_dag16 and tnoc RAW_STRICT_EQUAL. No uhdm2rtlil row and
no other suite or sv-tests row moved: the gate-terminal fix moved no row.

Earlgrey_f49474bc (read from the databases of this gate and of base874,
idlist23, both modes): keys only golden has 746818 -> 746816, only ours
184552 -> 184554; the whole difference between base and verified is four keys
in each mode: `logic_typespec '' 0:0 ^- ''`, `range '' 0:0 ^logic_typespec ''`
and two `constant '' 0:0 ^- ''`: the unlocated typespec `[183:0]` of rv_plic's
`parameter logic [NumSrc-1:0] LevelEdgeTrig = '0` (read only as
`.le_i(LevelEdgeTrig)`), its range, and the range's two bound constants
UINT:183 / UINT:0. The two constants are the two "keys only ours has": golden
writes the same two bounds under its own bare typespec (cases/K k1 to k7, the
same shape: a package-bound range, `'0`, a header parameter, instantiated:
golden BARE, verified STRICT_EQUAL); the key of an unparented bound constant
carries neither parent nor location, and the base already holds 18596 such keys
where golden holds 2664, so the multiset count cannot place them; on the
minimal cell they are golden's ids 114/115 against ours 122/123. Nothing else
in the row moved.

## Landing check (master, land-change 1a)

The verified patch on the head that holds pass 874; the base binary is
that head's, both views, the collection on. The patch applied with no
conflict and the four sources hold exactly the verifier's delta.

Held-out cells of the master (`landing/z01` to `z04`, written before the
verified patch was read): a ranged parameter as a bit-select's index, as
the bare actual of a port and as the base of an indexed part-select
(z01); a typedef'd, a signed, a local and an `integer` parameter as
indexes, bare and inside an operation (z02); `real`, `realtime` and
`integer` variables initialised from real and integer parameters in a
module instantiated twice, once overridden (z03); a parameter and a
select of one as actuals of an instance of a module no file defines, in
a generate loop (z04). None is equal on the base. z01, z02 and z03 are
STRICT_EQUAL on the patched binary in both views. z04 stays not equal
and is nearer golden (30 keys only golden has before, 22 after; 48 and
40 in the elaborated view; none only ours has): what is left is the
instance of the undefined module itself, which golden writes and ours
does not.

Deaths: the patched binary was run on every source of the pass's four
directories (410 sources) in both views: exit 0 on every one.

Held cells (the landing cells of the earlier passes, 316 a view): 314
write the same bytes before and after in each view. `v11u841repro/
landing/z01` is not equal before and after and nearer golden (19 keys
apart before, 15 after; 27 and 25 in the elaborated view): its `.b(K)`
is a bare port actual, and `K` now takes the unlocated typespec with
its range and bounds. In the elaborated view the cell now shows one
unlocated `logic_typespec` more than golden holds: it is the base's own
(the signed typespec under the constant of the cast `4'(P)` at 16:41),
which shared its key with golden's bare typespec of `K` while ours had
none. `v11u844repro/landing/z04` has no database on either binary
(Surelog dies on it in the elaborated view).

Own cells (406 a view): the 95 gated cases are STRICT_EQUAL after in
both views (24 before). Of the 311 evidence cells 119 are STRICT_EQUAL
before and after (124 in the elaborated view), 122 go from not equal to
STRICT_EQUAL (135), 70 stay not equal (52). By object keys 432 cell
views are nearer golden, 380 the same, none further; 1448 cell views
were compared in reached objects, none further. Five evidence cells of
grid K (the shape of Earlgrey's rv_plic parameter) are STRICT_EQUAL
after and hold one key only ours has above the base's count: a bound
constant of the unlocated typespec whose parent differs from golden's
(the parent is not part of equal).

### The landing gate

The gate of this pass alone, on the landing binary, all five stages,
exit 0:

    probe       regressions=0 conversions=1 changes=0 only-fresh=95 only-committed=0
    evidence    runs=147052 deaths=4 (the four listed, inside slang)
    surelog     regressions=0 conversions=16 changes=0 only-fresh=0 only-committed=0
    uhdm2rtlil  regressions=0 conversions=0 changes=0 only-fresh=0 only-committed=0
    downstream  regressions=0
    svtests     regressions=0 conversions=0 changes=0

The sixteen conversions of the Surelog stage are the verifier's sixteen
lines, the probe conversion is v11u276repro VR/vr22_xor_index, and the
95 fresh probe cases (30 of the implementer, 65 of the verifier) are all
EQUAL. Content scan against the control sweep of the head: the 154
moved databases are the 154 the verifier's scan names (the 95 fresh
cases and vr22, the pass's 28 rows in both modes, Earlgrey_f49474bc in
both modes), and none else.
