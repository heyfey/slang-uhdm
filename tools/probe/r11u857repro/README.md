# Pass 857 (implementer): batch rows of the Surelog suite at a typespec's signedness, a net, a gate or primitive instance

Direction everywhere: LHS, `-`, golden = Surelog; RHS, `+` = ours.

## Step 0: the 28 rows on the base binary (pristine.bin), both modes

Run: `scripts/verify_golden.py --corpus surelog --mode both --filter <the 28 rows>`
(exit 0), then per row uhdm-cmp, the strict comparator and the object keys
(idlist23: kind, name, place, parent kind and name; LC_ALL=C multiset
difference). Every run of our binary exits 0; no death. `keys` = only
golden / only ours / golden's total. testflags rows of Verilator read
NO_DATABASE (the test suppresses UHDM output) in the control and on the base.

| row | default | testflags | keys (default) | first difference (uhdm-cmp) |
|---|---|---|---|---|
| YosysTests/architecture/xilinx_srl/top.v | CMP_NOTEQUAL | CMP_NOTEQUAL | 0/0/179 | logic_typespec of the PORT declaration `output [7:0] out` vpiSigned ours only (body `reg signed`) |
| YosysTests/simple/share_shr/top.v | CMP_NOTEQUAL | CMP_NOTEQUAL | 0/0/179 | same |
| YosysTests/backends/write_verilog_shift_shiftx/top.v | CMP_NOTEQUAL | CMP_NOTEQUAL | 0/0/461 | logic_typespec of the BODY `reg gnt_0` vpiSigned ours only (port `output signed`) |
| YosysTestSuite/arch/common/shifter.v | CMP_NOTEQUAL | CMP_NOTEQUAL | 0/4/152 | port typespec vpiSigned ours only; then the body initializer `reg signed [7:0] out = 0` (an `initial` only ours) |
| Verilator/t_math_signed2.v | CMP_NOTEQUAL | NO_DATABASE | 0/0/286 | `reg signed [7:0] delay_minmax[31:0]`: the element logic_typespec vpiSigned golden only |
| YosysTests/regression/issue_01126/top.v | CMP_NOTEQUAL | CMP_NOTEQUAL | 0/0/167 | a localparam's int_typespec (golden) against the function's integer_typespec (ours) |
| Icarus/ivltests/pr748.v | CMP_NOTEQUAL | CMP_NOTEQUAL | 1/1/411 | an int_typespec vpiSigned ours only, and a parameter value 6 / -2 |
| Icarus/ivltests/pr542.v | CMP_NOTEQUAL | CMP_NOTEQUAL | 4/0/145 | `parameter [3:0] DAC`: golden a logic_typespec with range, ours an int_typespec |
| YosysTests/frontends/verilog_lexer_interface_logic/top.v | CMP_NOTEQUAL | CMP_NOTEQUAL | 0/0/588 | `logic [31:0] paddr;` (a .v file) definition net vpiNetType 36 ours only |
| YosysTests/regression/issue_00342/top.v | CMP_NOTEQUAL | CMP_NOTEQUAL | 0/0/247 | same (`logic [DWIDTH-1:0] mem [DEPTH];`), and the typespec span (golden the `logic` keyword) |
| Yosys/svinterfaces/svinterface1_ref.v | CMP_NOTEQUAL | CMP_NOTEQUAL | 4/4/712 | same; then four range constants of a part_select without parent in ours |
| Yosys/svinterfaces/svinterface_at_top_ref.v | CMP_NOTEQUAL | CMP_NOTEQUAL | 4/4/886 | same |
| YosysTestSuite/svinterfaces/svinterface1_ref.v | CMP_NOTEQUAL | CMP_NOTEQUAL | 4/4/712 | same |
| YosysTestSuite/svinterfaces/svinterface_at_top_ref.v | CMP_NOTEQUAL | CMP_NOTEQUAL | 4/4/886 | same |
| Verilator/t_lint_implicit.v | CMP_NOTEQUAL | NO_DATABASE | 1/1/156 | implicit net `b`: golden at the gate terminal 12:22, ours at the assign 10:11 |
| Verilator/t_lint_implicit_port.v | CMP_NOTEQUAL | NO_DATABASE | 1/1/211 | implicit net: golden at the bare connection 15:31, ours inside an expression 14:52 |
| Verilator/t_interface_twod.v | CMP_NOTEQUAL | NO_DATABASE | 5/3/260 | interface array port (modport, interface_typespec) |
| Icarus/ivltests/specify1.v | CMP_NOTEQUAL | CMP_NOTEQUAL | 1/0/802 | `buf #(0.01) bc (...)`: the REAL delay constant golden only |
| Verilator/t_gate_basic.v | CMP_NOTEQUAL | NO_DATABASE | 1/0/523 | `not #(0.108) NT0 (...)`: same |
| Verilator/t_udp.v | CMP_NOTEQUAL | NO_DATABASE | 5/3/458 | `udp_mux2 #(0.1) m0`, `#0.1 m1`: same; then part_select constants, a typespec parent |
| Verilator/t_gate_implicit.v | CMP_NOTEQUAL | NO_DATABASE | 1/2/379 | implicit net `n3` (bufif1 input terminal / module positional connection) ours only |
| Icarus/ivltests/test_mos_strength_reduction.v | CMP_NOTEQUAL | CMP_NOTEQUAL | 1/3/694 | implicit nets of mos switch terminals ours only (n0, p0), `o` placed elsewhere |
| Verilator/t_var_set_link.v | CMP_NOTEQUAL | NO_DATABASE | 0/4/141 | `output [1:0] state; reg [1:0] state = 2'b11;`: an `initial` with the assignment only ours |
| Verilator/t_initial_edge.v | CMP_NOTEQUAL | NO_DATABASE | 0/8/277 | same, two ports |
| Unisim/verilog/src/unisims/BUFR.v | CMP_NOTEQUAL | CMP_NOTEQUAL | 2/2/1092 | gen_scope_array name genblk<n> |
| Verilator/t_tri_ifbegin.v | CMP_NOTEQUAL | NO_DATABASE | 2/2/309 | gen_scope_array genblk2 (golden) / genblk1 (ours) |
| Verilator/t_inst_signed.v | STRICT_NOTEQUAL | NO_DATABASE | 0/0/379 | strict: two ref_typespec full names work@t.sub / work@sub |
| Verilator/t_trace_packed_struct.v | CMP_NOTEQUAL | NO_DATABASE | 0/0/215 | vpiReordered on an operation ours only |

The two NO_DATABASE testflags readings are the test's own `-noelab`-style
suppression and stay.

## Step 0: the regrouping by mechanism

Reduced sources: tools/probe/r11u857repro/cases/S (signedness), N (net type).

| mechanism | rows | nearest | what stands after it |
|---|---|---|---|
| SPLIT: a non-ANSI port declared twice (`output [7:0] o;` + `reg signed [7:0] o;`): golden's port-declaration typespec, body typespec and the net each carry the signing WRITTEN in their own declaration; ours stamps slang's merged type on all three (S s01 s02 s05 s06 s10 s11 against s03 s04) | xilinx_srl, share_shr, write_verilog_shift_shiftx, shifter.v | 0/0 (3 rows) | shifter.v: INIT below |
| VLOGVEC: in a `.v` root file Surelog's lexer has no `logic` keyword (§ vlogEnumBaseKwSpan235): `logic [N:0] x;` is a type NAME with a packed dimension, so the definition net has no vpiNetType and the typespec spans the identifier `logic` alone; ours stamps 36 and the whole span (the ranked residue named at ModuleEmit.cpp's Verilog-mode note) | verilog_lexer_interface_logic, issue_00342, the four svinterface `_ref.v` | 0/0 | issue_00342 the span (strict); svinterface: part_select constants (constants ground) |
| INIT: a body re-declaration with an initializer of a non-ANSI port (`output [1:0] s; reg [1:0] s = 2'b11;`): golden writes no initial / assignment; ours mints one | t_var_set_link, t_initial_edge, shifter.v | 0/4 | none seen |
| GATEDLY: a REAL delay on a gate or primitive instance (`not #(0.108)`, `buf #(0.01)`, `udp #0.1`): golden a REAL constant (vpiConstType 2), ours none | specify1, t_gate_basic, t_udp | 1/0 | t_udp: part_select constants, typespec parent |
| IMPLNET: which reference mints an implicit net and where it stands | t_lint_implicit, t_lint_implicit_port, t_gate_implicit, test_mos_strength_reduction | 1/1 | |
| ARRSIGN: `reg signed [7:0] m [3:0]` element typespec loses vpiSigned (S s07 s12; `wire signed` s09 right) | t_math_signed2 | 0/0 | |
| GENNAME: genblk<n> numbering of a generate scope array | BUFR, t_tri_ifbegin | 2/2 | |
| PARAMTS: a parameter's typespec / value (int against integer, logic against int, a value) — constants ground | issue_01126, pr748, pr542 | | |
| others: interface array port (t_interface_twod), ref_typespec full name (t_inst_signed), vpiReordered (t_trace_packed_struct) | 3 | | |

Order taken: SPLIT, VLOGVEC, INIT, GATEDLY (up to four laws).

Slang v12.3 or Surelog v2.3: none of the taken rows is a pin-move row
(results/moved_by_slang-v12.3-surelog-v2.3.txt); each is an older gap of ours
measured on v2.3 golden.  For GATEDLY the base's own comment ("a single delay
drops the list and takes the whole `#(...)` span") describes a min:typ:max
operation golden v2.3 writes only for a written min:typ:max (D d08); whether
an older Surelog wrote it for `#(5)` was not measured.

## The laws

All four are switched (`R11U857_OFF` drops the pass); with the switch set the
binary gives the base's bytes on all 116 cells of the pass (both views,
`cmp`).

### § splitPortWrittenSign857 (R11U857_SPLITSIGN_OFF)

The decision: a non-ANSI port written twice (`output [7:0] o;` and
`reg signed [7:0] o;`) is TWO declarations in Surelog, each compiling its own
data type (compilePortDeclaration, compileNetDeclaration, compileTypespec per
declaration), so the port declaration's typespec, the body typespec and the
net each carry the signing WRITTEN in their own declaration.  slang merges
both into one symbol whose type is signed when either declaration says so,
and the base stamped that merged sign on all three.  The rule is written once
(src/EmitHelpers.h `splitPortWrittenSign857`) and read where the signing of a
logic/bit typespec is decided (TypeEmit.cpp makeTypespec, the else-arm every
non-special typespec goes through) and where the elaborated net's vpiSigned
is decided (ModuleEmit.cpp, the module net).  The three earlier slices of the
same decision (§ splitPortIntRedeclLogicTs180, § splitPortRealRedeclLogicTs191,
§ implicitPortSignFromDecl841v: the port typespec of an `integer`, `real` or
`bit` body) stay and fire first; this law is their general case for a
four-state body.  Written type that is no integer-vector keyword (a typedef,
`integer`) keeps the type's sign.

Grid S (both views), base -> pass: s01 s02 s05 s06 s10 s11 s13 s14 wrong ->
STRICT_EQUAL; s03 s04 s15 right -> right; s07 s12 (ARRSIGN, not this law)
unchanged; s18 (interface split port) unchanged, abstention.

### § vlogVecKwIsTypeName857 (R11U857_VLOGVEC_OFF)

Surelog's Verilog-mode lexer (a root file that is not .sv, no -sverilog, no
1800 `begin_keywords`) has no `logic` or `bit` keyword (SV3_1aLexer.g4
`LOGIC: 'logic' { sverilog }?`), so `logic [3:0] v` is a type IDENTIFIER with a
packed dimension.  CompileType's slStringConst arm spans the typespec at the
identifier alone (the range kept), and writeNets' getVpiNetType of a signal
typed by an unresolved name answers 0.  § vlogEnumBaseKwSpan235 had the span
for an enum base only, and the Verilog-mode note at vlogUnresolvedLogicNet
(ModuleEmit.cpp) left the vector's net type as a ranked residue.  The test is
one member function (TypeEmit.cpp `vlogVecKwIsTypeName857`), read in
makeTypespec's span arm (every declared logic/bit typespec) and at the two
definition-net net-type sites (module, interface).

Grid V (dut.v cells, both views): v01 v03 v04 v05 v10 v11 v13 v14 v16 v18
wrong -> STRICT_EQUAL; v02 v07 v12 v15 right -> right; v09 (generate block)
and v19 (subroutine local) unchanged, residues: golden writes a ref_var there.
Neighbour cells moved: tools/probe/r11u237repro/cases/VM/k12 STRICT_NOTEQUAL ->
STRICT_EQUAL; tools/probe/v11u235repro/cases/vk/k13 CMP_FAIL -> CMP_FAIL with
76 -> 55 dump lines from golden (left: the typedef `typedef logic [3:0] t_t`
span and `t_t u`'s net type, the typedef abstention);
tools/probe/v11u235repro/cases/vk/k02 has no golden (Surelog rejects it).

### § splitPortBodyInitNoInitial857 (R11U857_SPLITINIT_OFF)

The output-port-initializer arm (ModuleEmit.cpp, the loc-less `initial`
§ portInitAssignAtHeader146 places) read the initializer of the port's
internal symbol, which for a split port is the BODY re-declaration's
(`output [1:0] s;` + `reg [1:0] s = 2'b11;`).  Golden writes the initial only
for an initializer written in the port declaration (I i07 non-ANSI, i04
ANSI); the body variable's own initializer gives none in either view (i01,
i02 scalar, i05 `logic`).  Grid I: i01 i02 i05 wrong -> STRICT_EQUAL; i03 i04
i07 right -> right.

### § gateDelayValueAsWritten857 (R11U857_GATEDLY_OFF)

The gate delay builder (ModuleEmit.cpp `buildDelay`, every gate and switch
instance) read integer literals only and wrapped a single parenthesised value
in a min:typ:max operation.  Golden: a REAL literal is a REAL constant
(vpiConstType 2, decompile and value the spelling: `REAL:0.5`); `#0.5` is the
delay-control constant `#0.5` / `UINT:0.5` (as § delayLiteralValueText152 at a
continuous assignment); a parenthesised delay of one value that is no
min:typ:max is that value's bare constant at its own span (`#(5)`: constant 5
at the 5); a written min:typ:max keeps the operation (d08).  Grid D: d01 d02
d03 d04 d07 wrong -> STRICT_EQUAL; d08 d09 d10 right -> right; d05 d06 (udp
instances, whose delay another road reads) unchanged, abstention.

Objects neither golden nor the base has (idlist23 keys, every cell of the D,
V and neighbour grids, both views): 0.

## Predicted movers of the gate (written before the gate)

- probe: the 3 CONVERSION lines and 110 fresh cases of passes 853/850, and
  this pass's 39 cases (tests/probe/r11u857repro) as ONLY-FRESH equal; no
  regression (the neighbour dirs moved only in evidence cells, toward golden).
- surelog: the 26 rows above as CONVERSION; possibly other Verilog-mode rows
  with a `logic [..]` body variable, a split signed port or a gate delay as
  CONVERSION; no REGRESSION.
- surelog stage measured on the final binary before the gate:
  regressions=0 conversions=32: the 26 rows below and Verilator t_table_fsm,
  Yosys and YosysTestSuite simple/dff_init (both modes), YosysTests
  issue_01022 (both, STRICT_NOTEQUAL endcol -> CMP_EQUAL).
- uhdm2rtlil: measured on it2: regressions=0, the 8 CONVERSION lines of
  passes 853/850, none of this pass.
- svtests: no mover predicted (sv-tests rows are .sv; a split port or gate
  delay row could move toward equal).

## The gate (stages probe, surelog, uhdm2rtlil, svtests; exit 0)

probe regressions=0 conversions=3 only-fresh=149 (110 of passes 853/850 and
39 of this pass); evidence cells: the 4 known deaths only; surelog
regressions=0 conversions=32 (as predicted); uhdm2rtlil regressions=0
conversions=8 (passes 853/850); svtests regressions=0 conversions=0.
Content scan against the control of base 851: 195 moved = the 43 movers,
the 149 fresh cases and 3 STRICT_NOTEQUAL (vp03 of pass 850's movers,
issue_01022 both modes, converted by this pass).  Outside them, rows whose
content moved without a status change: YosysTests simple/zinit_error (both
modes, key distance 2/12 -> 2/0) and Verilator t_udp (5/3 -> 4/3), both
toward golden, no object neither golden nor the base has.
No independent verifier has run yet (a verify pass follows).

## Rows after the pass (it2, both modes)

Converted (CMP_EQUAL and STRICT_EQUAL, key distance 0 or unchanged ids):
Icarus specify1 (both), Verilator t_gate_basic, t_initial_edge, t_var_set_link,
Yosys and YosysTestSuite svinterface1_ref and svinterface_at_top_ref (both),
YosysTestSuite shifter (both), YosysTests xilinx_srl, write_verilog_shift_shiftx,
verilog_lexer_interface_logic, issue_00342, share_shr (both): 26 rows of 44.
(The svinterface rows keep 4/4 key differences by idlist23 that the
comparators do not read as a difference: the strict comparator with
`--parent 1` names four part-select constants whose parent golden leaves
unset; with the default it reads them equal.)

Left (residues, each with its mechanism and a cell under
tools/probe/r11u857repro/cases/):

| Mechanism | Rows | Cell | First difference |
|---|---|---|---|
| IMPLNET | t_lint_implicit, t_lint_implicit_port, t_gate_implicit, test_mos_strength_reduction (both) | R/impl01, R/impl02 | the place (and existence) of an implicit net Surelog mints at a gate terminal |
| ARRSIGN | t_math_signed2 | S/s07, S/s12 | signing of a `reg signed` unpacked array's element typespec |
| GENNAME | BUFR (both), t_tri_ifbegin | R/gen01 | the number of a nested unnamed generate block, parse view |
| PARAMTS | issue_01126 (both), pr748 (both), pr542 (both) | R/par01 | the typespec of a localparam whose value is a function call |
| REORD | t_trace_packed_struct | R/reord01 | vpiReordered on a nested pattern of a packed struct array |
| UDP delay | t_udp | D/d05, D/d06 | a udp instance's delay (golden writes it, ours none) |
| other | t_interface_twod, t_inst_signed | - | not decoded |
