# Pass 882 (implementer): the actual of a connection to a module no file defines

Base: the pushed head f33ea0ec70 plus passes 877 and 878 as verified (the
scratch commit of slot C). Base binary: the build of exactly those sources.
Direction in every diff: `<` / LHS golden (Surelog), `>` / RHS ours.

## Step 0 (written before any source edit)

### Every row on the base binary, both modes

All rows exit 0 (our binary). Verdict CMP_NOTEQUAL in every row-mode that has
a database (`t_param_first_a.v` and `t_mod_interface_array1.v` have no
testflags database: `-noelab`, NO_DATABASE by the harness). First difference
and object-key distance (keys only golden has `<` / only ours has `>`,
idlist23, the same in both modes):

| group | row | < | > | first key | where the base stops |
|---|---|---|---|---|---|
| I | UtdSV/sctag_snpdp.v | 44 | 0 | bit_select `instr0` 103:14 ^port `q` | UNKELAB_ABSTAIN_REDUCED `instr0[`JBI_HDR_SZ-1]` (3 stubs: index an operation) |
| I | Verilator/t_param_first_a.v (d) | 11 | 0 | constant 24:20 | UNKELAB_ABSTAIN_REDUCED `varwidth[X:0]` (a part select, parameter bound) |
| C | UtdSV/sparc_exu_shft.v | 135 | 0 | bit_select `ecl_shft_shift1_e` 151:49 ^port `sel0` | UNKELAB_ABSTAIN_REDUCED `{shifter_input_b1[15:0], {48{1'b0}}}` (3 stubs) |
| V | Unisim RFADC.v | 174 | 12 | constant 221:22 ^port `VIN0_N` | UNKELAB_ABSTAIN_REDUCED `VIN0_N_real` (real variable with an initializer) |
| V | Unisim GTHE3_COMMON.v | 3 | 0 | constant 768:0 (override Rhs) | the stub is written; UNKELAB_PARAM_ABSTAIN on the override `.SIM_RESET_SPEEDUP(SIM_RESET_SPEEDUP_REG)` |
| V | Unisim GTHE4_COMMON.v | 479 | 0 | constant 1000:21 ^port | stubParamConstTrusted866v on `SIM_DEVICE_REG` (863v: narrower chain) |
| V | Unisim GTYE4_COMMON.v | 511 | 0 | constant 1000:15 ^port | the same, `SIM_DEVICE_REG` |
| V | Unisim HSADC.v | 131 | 12 | constant 198:22 ^port `VIN0_N` | the same, `SIM_DEVICE_REG` (and real variables after it) |
| V | Unisim HSDAC.v | 123 | 0 | constant 324:16 ^port `SIM_DEVICE` | the same, `SIM_DEVICE_REG` |
| V | Unisim CMAC.v | 899 | 0 | constant 2187:30 ^port | the same, `CTL_RX_CHECK_ACK_REG` |
| V | Unisim CMACE4.v | 1035 | 0 | constant 1958:19 ^port | the same, `CTL_RX_CHECK_ACK_REG` |
| V | Unisim ILKN.v | 499 | 0 | constant 1355:14 ^port | the same, `CTL_RX_PACKET_MODE_REG` |
| V | Unisim PCIE_3_1.v | 2563 | 0 | constant 8098:0 | the same, `AXISTEN_IF_CC_PARITY_CHK_REG` |
| V | Unisim PCIE40E4.v | 2473 | 0 | constant 12278:0 | the same, `AXISTEN_IF_ENABLE_MESSAGE_RID_CHECK_REG` |
| V | Unisim PCIE4CE4.v | 2625 | 0 | constant 13228:0 | the same |
| N | Unisim ISERDESE3.v | 41 | 1 | constant 258:18 ^port `DATA_WIDTH` | the same, `DDR_CLK_EDGE_REG` |
| N | Unisim BITSLICE_CONTROL.v | 203 | 1 | constant 159:37 ^param_assign | the same, `IDLY_VT_TRACK_REG` |
| N | Unisim RX_BITSLICE.v | 123 | 2 | constant 115:42 ^param_assign | the same, `DATA_TYPE_REG` |
| N | Unisim RXTX_BITSLICE.v | 169 | 3 | constant 135:45 ^param_assign | the same, `RX_DATA_TYPE_REG` |
| N | Unisim TX_BITSLICE.v | 115 | 2 | constant 102:42 ^param_assign | the same, `DELAY_FORMAT_REG` |
| N | Unisim TX_BITSLICE_TRI.v | 63 | 2 | constant 326:18 ^port `DATA_WIDTH` | the same, `DELAY_FORMAT_REG` |
| N | Unisim GTHE3_CHANNEL.v | 1787 | 2 | constant 1053:40 ^param_assign | the same, `ALIGN_MCOMMA_DET_REG` |
| N | Unisim GTYE3_CHANNEL.v | 1978 | 2 | constant 1195:40 ^param_assign | the same, `ALIGN_MCOMMA_DET_REG` |
| O | UtdSV/efc_lib.v | 22 | 5 | module_array `u_lat` 48:17 (ours a ref_module) | no stub abstention (the stub `u_lat[0]` is written): the definition view's instance array |
| O | Verilator/t_mod_interface_array1.v (d) | 25 | 24 | int_typespec 6:1 / 8:18, interface_array `tl_intf` | no stub abstention: the interface array |

### (1) Every place the exporter abstains from a stub instance, with the rows

Trace words of § unknownModElabInst858 (R11U858_TRACE) on the 25 rows,
default mode (the loop returns at the FIRST abstaining connection, so each
row shows one word; a row's later connections are read again after each law):

| trace word | cause | rows |
|---|---|---|
| UNKELAB_ABSTAIN_REDUCED through § stubParamConstTrusted866v | a bare parameter actual whose constant pass 863's guard does not trust: `localparam [40:1] X_REG = X;` with `parameter X = "TRUE"` (§ boundParamConstTrusted863v "narrower chain": a 32-bit string under a 40-bit range) | 19: every V row but RFADC and GTHE3_COMMON, every N row |
| UNKELAB_PARAM_ABSTAIN (the override) | the same untrusted parameter as a named override value | 1: GTHE3_COMMON |
| UNKELAB_ABSTAIN_REDUCED, stubActualWrites866 false | a form the stub gate does not list: an index that is an operation (sctag_snpdp), a part-select bound that is a parameter (t_param_first_a), a replication of literals inside a concatenation (sparc_exu_shft), a real variable with an initializer (RFADC) | 4 |
| none | another mechanism (instance arrays) | 2: efc_lib, t_mod_interface_array1 |

The other words (UNKELAB_ABSTAIN_SHAPE, _STMT, _DEFINED, _MULTIDIM, _DIM,
§ unknownBindAbstain858v, § unknownNamelessAbstain858v) do not stand in any
row of this pass.

### (2) The writer of a defined child's port actual, and the pairs

The known instance's connection arm (emitInstance) and the stub's port
(`stubActualExpr866`) already share ONE writer: the elaborated connection
window (`ConnWindow866v`), `connNamedConstFold866` for a bare name, then
`emitExpr`. The stub's difference is only its GATE: `stubActualFolds858`
says the actual reduces, `stubActualWrites866` lists the reducible forms
the window is proven on, and outside the list the stub abstains.

Grid P (tools/probe/r11u882repro/cases/P, my cells; the verifier of 878's 30
forms plus three parameter reads): each form twice, `s_` the stub (`sz` no
file defines) and `k_` the same source with `module sz(input [7:0] d,
output q); endmodule` appended. Golden's high connection of the elaborated
`u1.d` is the same object in the two cells of every pair (kind, value,
size, typespec, place) except the stub's own port fields (no direction, no
low connection) and the full name of a part select (`work@dut_top.u1.d.v`
under a stub, `work@dut_top.v` under a known child; the stub writer already
writes it, s_c06 equal). Base verdicts (default | elaborated view):

| form | k_ (known child) | s_ (stub) |
|---|---|---|
| c01..c03, c06, c09, c11, c13..c20, c22, c27..c30, p01..p03 | equal / equal | equal / equal |
| c04 `v[4-1]`, c05 `v[P+1]` | CMP_FAIL / endcol (ours an operation in the default view, a constant 8:15-8:18 in the elaborated one; golden INT:3 at the first operand 8:15-8:16 in both) | ABSTAIN |
| c07 `v[P:0]`, c08 `v[P+:2]`, c10 `{2{1'b0}}`, c12 `{v[3:0], {4{1'b0}}}`, c23 `fz(v)` | equal / equal | ABSTAIN |
| c21 real variable with an initializer | NOTEQUAL (ours `ref_obj rv`; golden the variable's own initializer constant 2:13, re-parented at the port) | ABSTAIN |
| c26 `$clog2(Q)` | CMP_FAIL / CMP_FAIL | ABSTAIN |

Grid Q (the Unisim shape): `localparam [40:1] SR = S;` with `parameter S =
"TRUE"` read as the whole actual: the known child is CMP_FAIL in both views
(ours vpiSize 40, golden 32: the size of the parameter's constant), the same
for a 1'b1 under [3:0] and a 2 under [63:0]; `S = "TRUEX"` (exact width)
and an untyped `localparam SR = S` are equal at both sites. So the 19
Unisim rows stop at the constant of a parameter read, which is wrong at a
known child's port too: the text and size of a folded constant (pass 881's
ground, and § boundParamConstTrusted863v's guard): NOT this pass; the stub
keeps abstaining there.

### (3) What is left of the abstention once the stub asks the writer

The forms where the known child's port is golden's and the stub abstains:
c07, c08, c10, c12, c23 (law 1). The forms where the known child's port is
NOT golden's either, so asking the writer alone does not give golden's
object: c04/c05 (the index operation: the writer's fold), c21 (the real
variable's initializer: the writer's read of a variable), c26 (`$clog2` of
a parameter), the narrower parameter chain of grid Q (pass 881).

### The regrouping by mechanism

| mechanism | rows | nearest | after it |
|---|---|---|---|
| M1 the stub's gate leaves out forms the shared writer writes as golden does (part-select bound, indexed part-select base, replication of literals, a user call) | t_param_first_a, sparc_exu_shft | t_param_first_a (11) | read again after the law |
| M2 a variable with an initializer read as a port actual: golden's high connection is the declaration's initializer object (Surelog: the variable's Value under Reduce::Yes), at a known child and a stub alike | RFADC (HSADC after M4) | RFADC (174) | the Unisim rows' later ports |
| M3 a bit-select index that is an operation folds to one constant at the first operand's span, at a known child and a stub alike | sctag_snpdp | sctag_snpdp (44) | read again |
| M4 the constant of a typed parameter that reads a narrower parameter (size) | 18 V and N rows + GTHE3_COMMON's override | GTHE3_COMMON (3) | NOT this pass (pass 881 / 863v) |
| M5 instance arrays in the definition view | efc_lib, t_mod_interface_array1 | | NOT this pass |

M3 was not attempted: the index fold is a change of the KNOWN writer (every
connection that indexes with an operation, at a known child too) and the
place of the folded constant (the first operand's span) is pass 880's
ground. sctag_snpdp keeps its three abstentions.

## The laws

Grids (scratch cells of this pass, the ones that carry a clause are under
`cases/`): P (Step 0), Q (the narrower chain), R (the forms of law 1: named,
ordered, generate-for, generate-if; `s_` stub, `k_` known child), V (a
variable read as an actual: 13 types x literal / none / parameter /
operation initializer x written later x named / ordered, two instances, a
generate-for, an operation over the variable), W (attack cells: a
replication under an operation, in a conditional, nested, of a parameter,
with a localparam count, a count that is an operation, genvar bounds, a
stub under a child instance, two stubs).

### § stubActualKnownForm882 (R11U882_STUBFORM_OFF)

The stub's gate (`stubActualWrites866`) now admits, and its writer
(`stubConnPorts307`) folds as the known instance's arm does:

* a part select or indexed part select whose bound is a non-genvar
  parameter, or an operation over parameters and literals: outside a
  generate block the bound is folded through the known arm's own functions
  (`foldBareParamBound`, `hcBoundRecord809`, `foldBareParamBoundIn`);
  inside a generate block golden keeps the reference and names it
  `<select full name>.<parameter>` (R gf_*, gi_*);
* a replication of literals: the whole actual is `replBinConst54`'s
  binary constant with the typespec reference named after the port (after
  the stub instance in an ordered connection, whose port has no name); a
  replication nested in a concatenation, a conditional or a replication
  goes through `foldConnReplNested54` (§ catReplFoldUnparented675 comes
  with it).

The emitUnknownInsts858 untrusted-parameter visitor reads the new bounds
too, so an untrusted parameter in a bound still abstains.

Abstentions kept (the stub's actual stays unwritten, pn=SAME): an ordered
part select with a parameter bound, a replication whose count is an
operation (`{P+1{1'b1}}`) or whose body is a parameter (`{2{H}}`,
`{2{H[1:0]}}`), a replication of a genvar select, a function call (the known
arm's call folds, law 636, are not shared), an index that is an operation
(M3), the narrower chain (M4).

### § connVarInitActual882 (R11U882_VARINIT_OFF)

A NAMED connection whose whole actual is a variable of a value kind of
Surelog's `getValue` (CompileExpression.cpp: int_var, integer_var, real_var,
short_int_var, long_int_var; slang int, integer, shortint, longint, real)
with a constant initializer is written as that initializer's constant,
re-parented at the port, its typespec reference named after the port
(`work@dut_top.u1.d`). At a known child (the emitInstance arm after
`emitExpr`) and at a stub (the end of `stubActualExpr866`) alike. The
stub's gate admits a named variable of any other kind (a reference, golden
too: byte, realtime, shortreal, logic) and a value variable without an
initializer or with a literal or parameter initializer; a value variable
with an operation initializer keeps the abstention.

Pairs: ordered stays a reference (k_o_int_lit), no initializer stays a
reference (k_n_int_none), a byte or a realtime stays a reference; a
variable written later still reads the initializer (k_n_int_litw).

### Grid totals on the final binary (both views; moved = bytes differ from the base)

| grid | cells | moved | to strict EQUAL in both views | broke |
|---|---|---|---|---|
| P | 62 | 6 | 6 | 0 |
| Q | 36 | 0 | 0 | 0 |
| R | 130 | 41 | 41 | 0 |
| V | 164 | 46 | 43 | 0 |
| W | 76 | 20 | 20 | 0 |

The 3 V movers that are not equal (s_n_realtime_expr, s_n_shortreal_expr,
s_n_shortreal_param): the stub is now written and its actual is golden's
reference; the difference left is the variable's own initializer (a
parameter in a realtime / shortreal initializer), the same difference the
known child has on the base: residue of the variable writer, not of a port.
No k_ cell moved except the value-variable cells of law 2. Objects neither
golden nor the base has (idlist23 key counts, every cell of the five grids
in both views): 0. R11U882_OFF: 1016 cell-views, every one byte-identical
to the base.

### Rows (vg.sh, both modes, final binary)

| row | base (d) < / > | final | |
|---|---|---|---|
| Verilator/t_param_first_a.v | 11 / 0 | CMP_EQUAL strict equal (d); testflags NO_DATABASE as base | law 1 |
| UtdSV/sparc_exu_shft.v | 135 / 0 | CMP_EQUAL strict equal, both modes | law 1 |
| Unisim RFADC.v | 174 / 12 | CMP_EQUAL strict equal, both modes | law 2 |
| UtdSV/sctag_snpdp.v | 44 / 0 | 44 / 0 (abstains: M3) | |
| the 18 V/N Unisim rows, GTHE3_COMMON | | unchanged key distance (M4) | |
| efc_lib, t_mod_interface_array1 | | unchanged (M5) | |

RFADC's 11 typespec keys of the last step before equality are the
multiplicity of golden's shared typespec copies; uhdm-cmp and the strict
comparator read the pair equal.

### Neighbours (byte comparison, base against final, both views)

Every case of tests/probe/{r,v}11u<N>repro for N in 54, 181, 188, 307, 402,
449, 675, 738, 751, 752, 809, 842, 843, 858, 865, 866, 873, 875, 877, 878:
5330 runs, 0 moved. Predicted movers of the gate: the three rows above in
the surelog stage; none in the probe stage outside this pass's cases; none
in uhdm2rtlil or sv-tests.

Stages before the gate (final binary): uhdm2rtlil regressions=0
conversions=0 changes=0. Surelog: regressions=0; against the control
sweep of the base (passes 876, 877, 878) exactly five row-modes move, all
to CMP_EQUAL strict equal: RFADC (both modes), sparc_exu_shft (both
modes), t_param_first_a (default). The harness's other 35 conversions and
one change (t_tri_array_bufif) against the committed baselines are
passes 877 and 878's, the same in the control.

The gate (probe, surelog, uhdm2rtlil, sv-tests on the final binary): every
stage regressions=0. Probe: one conversion not predicted,
tests/probe/r11u204verify/cases/V191/rp2 STRICT_NOTEQUAL name(2) -> EQUAL
(`real r = 1.0; realtime q = 2.0;` read as named actuals of a defined
child: § connVarInitActual882 on the real variable, the realtime one stays
a reference); this pass's 38 cases EQUAL. Content scan against the base's
control sweep: the five row-modes, rp2 and the 38 new cases; two
RAW_STRICT_EQUAL pairs (r11u123canon t07_nested_struct_dag16, byte-identical
base against final when run alone; sv-tests tnoc, where no law of this pass
fires: empty R11U882 trace).

### Merge candidates, not merged

The known arm's inline part-select bound block (emitInstance) and this
pass's stub step call the same functions but are two sites; the known
arm's replication fold at depth 0 (ReplicationPassedToInstance) and the
stub step's `replBinConst54` call likewise. No function was left dead.
