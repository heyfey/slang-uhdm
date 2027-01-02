# Pass 886 (implementer): the string a connection reads from a parameter, and the stub's narrower-chain abstention

Direction everywhere: LHS, `<`, golden = Surelog; RHS, `>` = ours.

## Step 0 (measured on the base binary, before any edit)

Base: the pushed head 8275d66f21 plus pass 881 as verified; its binary
(`pristine`). Every row of the brief in both modes (default and testflags),
through the row's own `slang:` command of the control sweep, then uhdm-cmp
and the strict comparator against the cached golden, and the object-key
distance (`idlist23`: keys only golden has G-, only ours has O+):

| row | mode | exit | verdict | first difference | keys |
|---|---|---|---|---|---|
| ISERDESE3 | d, t | 0 | CMP_NOTEQUAL | stub `SIP_ISERDESE3_INST` (257:3) absent | G-39 O+0 |
| TX_BITSLICE_TRI | d, t | 0 | CMP_NOTEQUAL | stub absent | G-59 O+0 |
| TX_BITSLICE | d, t | 0 | CMP_NOTEQUAL | stub absent | G-111 O+0 |
| RX_BITSLICE | d, t | 0 | CMP_NOTEQUAL | stub absent | G-119 O+0 |
| HSDAC | d, t | 0 | CMP_NOTEQUAL | stub absent | G-123 O+0 |
| HSADC | d, t | 0 | CMP_NOTEQUAL | stub absent | G-131 O+12 |
| RXTX_BITSLICE | d, t | 0 | CMP_NOTEQUAL | stub absent | G-163 O+0 |
| BITSLICE_CONTROL | d, t | 0 | CMP_NOTEQUAL | stub absent | G-201 O+0 |
| GTHE4_COMMON | d, t | 0 | CMP_NOTEQUAL | stub absent | G-479 O+0 |
| ILKN | d, t | 0 | CMP_NOTEQUAL | stub absent | G-499 O+0 |
| GTYE4_COMMON | d, t | 0 | CMP_NOTEQUAL | stub absent | G-511 O+0 |
| CMAC | d, t | 0 | CMP_NOTEQUAL | stub absent | G-899 O+0 |
| CMACE4 | d, t | 0 | CMP_NOTEQUAL | stub absent | G-1035 O+0 |
| GTHE3_COMMON | d, t | 0 | CMP_NOTEQUAL | the stub's param_assign `SIM_RESET_SPEEDUP` absent | G-3 O+0 |
| GTHE3_CHANNEL | d, t | 0 | CMP_NOTEQUAL | stub absent (and 4 overrides) | G-1783 O+0 |
| GTYE3_CHANNEL | d, t | 0 | CMP_NOTEQUAL | stub absent (and 5 overrides) | G-1974 O+0 |
| PCIE_3_1 | d, t | 0 | CMP_NOTEQUAL | stub absent (and 2 overrides) | G-2563 O+0 |
| PCIE40E4 | d, t | 0 | CMP_NOTEQUAL | stub absent (and 2 overrides) | G-2473 O+0 |
| PCIE4CE4 | d, t | 0 | CMP_NOTEQUAL | stub absent (and 2 overrides) | G-2625 O+0 |
| UtdSV sctag_snpdp | d, t | 0 | CMP_NOTEQUAL | stubs `ff_instr0_poison`, `ff_instr1_poison`, `mux_snpdp_rq_winv_s1` absent | G-44 O+0 |

The counts of the rows file come back in both modes.

### The trace: which clause refuses which actual (both modes alike)

With `R11U858_TRACE`, `R11U866_TRACE`, `R11U863_TRACE`, `R11U882_TRACE`
(and the `R11V` ones) every one of the 19 Unisim rows abstains at ONE
clause, the same in both modes:

    UNKELAB_ABSTAIN_REDUCED <stub> <X>_REG          (pass 858's gate; UNKELAB_PARAM_ABSTAIN for GTHE3_COMMON's override)
    § boundParamConstTrusted863v abstain: narrower chain <X>_REG
    § stubParamConstTrusted866v abstain: <X>_REG

where `<X>_REG` is `localparam [N:1] <X>_REG = <X>;` and `<X>` is an
untyped parameter set by a string literal shorter than N/8 characters
(`parameter DDR_CLK_EDGE = "OPPOSITE_EDGE"` under `[152:1]`). The first
refused actual per row: ISERDESE3 DDR_CLK_EDGE_REG, TX_BITSLICE_TRI and
TX_BITSLICE DELAY_FORMAT_REG, RX_BITSLICE DATA_TYPE_REG, HSDAC, HSADC,
GTHE4_COMMON, GTYE4_COMMON SIM_DEVICE_REG, RXTX_BITSLICE RX_DATA_TYPE_REG,
BITSLICE_CONTROL IDLY_VT_TRACK_REG, ILKN CTL_RX_PACKET_MODE_REG, CMAC and
CMACE4 CTL_RX_CHECK_ACK_REG, GTHE3_COMMON SIM_RESET_SPEEDUP_REG (the
override), GTHE3_CHANNEL and GTYE3_CHANNEL ALIGN_MCOMMA_DET_REG, PCIE_3_1
AXISTEN_IF_CC_PARITY_CHK_REG, PCIE40E4 and PCIE4CE4
AXISTEN_IF_ENABLE_MESSAGE_RID_CHECK_REG: the narrower-chain clause of the
shared trust test (`paramConstTrusted863v`, src/TypeEmit.cpp), asked by
`stubParamTrusted866v`.

### The whole table of the stubs' constants (scratch stubtab.py)

For each port of golden's stub whose high connection is a constant, golden's
four fields against OUR elaborated param_assign Rhs of the parameter the
actual names (the constant the stub's writer copies, connNamedConstFold866 /
paramReadConst866): 19 rows, default mode, 1110 constants (testflags the
same):

- 655 STRING constants; in EVERY one golden's vpiSize is 8 x the length of
  the value text; 421 equal ours, 234 differ ONLY in vpiSize: ours is the
  param_assign's (the declared range, `[40:1]` 40, `[152:1]` 152), golden
  the string's own width ("TRUE" 32, "OPPOSITE_EDGE" 104);
- every other constant (integers: BIN, HEX, UINT, INT, of every width and
  chain) equals ours, four fields;
- HSADC's 12 other constants are the initializers of `real VIN0_N_real =
  1.0;` variables, which golden moves under the ports (§ connVarInitActual882:
  the 12 keys only ours has are the same constants under their variables):
  no other cause;
- GTHE3_COMMON's missing param_assign: golden `STRING:TRUE` size 32 where
  ours (the override reader's copy) would be 40.

So ONE mechanism stands behind all 19 rows: golden's read of a parameter's
STRING value at a connection (port actual and named override of a stub, and
a known child's port, below) has the string's own width, not the
parameter's; the trust clause that refuses the chain is right to refuse as
long as the copy writes the param_assign's size. The O row (sctag_snpdp) is
another form: the index of a select is an operation (`instr0[22-1]`, from
`JBI_HDR_SZ-1`), which the stub's gate refuses (§ stubReducedActualWritten866
a05; a known child's writer is not golden's there either: pass 882's
residues c04, c05, a11): not in group T's table; left (below).

### The regrouping

| mechanism | rows | nearest | after it |
|---|---|---|---|
| M1: a parameter's STRING constant read at a connection is sized at the string's own width (Surelog: the StValue of the parameter's stored Value, `Value::getSize` of a string is 8 x the text's length; NetlistElaboration high_conn_ / elab_parameters_ read the Value, not the param_assign Rhs; the param_assign alone is resized, `adjustSize`) | 19 Unisim rows | GTHE3_COMMON (G-3) | to be read after the law |
| M2: the stub's trust test refuses a narrower chain that ours writes as golden does | the same 19 (the gate of M1) | ISERDESE3 (G-39) | |
| M3: a select index that is an operation at a stub | sctag_snpdp | | pass 882's residue |

### The minimal pairs (grid S and N of cases/, both views)

Golden's port constant against golden's and our param_assign (scratch
portc.py; `ELAB` = the elaborated view, the definition view keeps a ref_obj
in every cell):

| cell | source | golden param_assign | golden port / override | base port |
|---|---|---|---|---|
| S s01_chain | `S = "ABC"; [40:1] SR = S` stub | STRING:ABC 40 | STRING:ABC 24 | stub abstains |
| S s02_direct | `[40:1] SR = "ABC"` stub | 40 | 24 | 24 (written before § rangedStrLitElabWidth879 settles the param_assign at 40) |
| S s03_chain_eq | `S = "ABCDE"; [40:1] SR = S` | 40 | 40 | 40 |
| S s04_untyped | `S = "ABC"; SR = S` | 24 | 24 | 24 |
| S s05_two_hop | `[40:1] S1 = S; [40:1] SR = S1` | 40 | 24 | abstains |
| S s06_wider_str | `S = "ABCDEFG"; [40:1] SR = S` | 40 | 56 | 40: WRONG ON THE BASE (the stub is written) |
| S s07_param | `parameter [40:1] SR = S` | 40 | 24 | abstains |
| S s08_genif, s09_genfor | the stub in a generate-if / -for (3) | 40 | 24 each | abstains |
| S s10_known | a KNOWN child `foo` | 40 | 24 | 40: WRONG ON THE BASE |
| S s27_known_genfor | a known child in a generate-for | 40 | 24 x3 | 40 x3: WRONG |
| S s11_ovr | `foo #(.Q(SR))` stub override | 40 | 24 | abstains |
| S s29_ovr_genfor | the override in a generate-for | 40 | 24 x3 | abstains |
| S s12_ovr_known | a known child's override | 40 | 24 | 24 (another writer) |
| S s15_typed_s, s16_typed_wide_s | `parameter [23:0]` / `[31:0] S = "ABC"` | 40 | 24 | abstains |
| S s17_mid_ovr | `S` overridden `"AB"` by the parent | 40 | 16 | abstains |
| S s18_logic | `localparam logic [39:0] SR = S` | 40 | 24 | abstains |
| S s24_escape | `S = "A\tB"` | STRING:A\tB 40 | 32 (the value TEXT's length, 4) | abstains |
| S s28_direct_wider | `[40:1] SR = "ABCDEFG"` | 40 | 56 | 56 |
| S s30_logic_narrow_direct | `logic [15:0] SR = "ABC"` | 16 | 24 | 16: WRONG |
| S s31_rng_narrow_chain | `S = "ABC"; [15:0] SR = S` | 16 | 24 | 16: WRONG |
| S s33_int_from_str | `S = "AB"; int SR = S` | STRING:AB 32 | 16 | abstains |
| S s26_strlp | `string SR = S` | 24 | 24 | 24 |
| S s22_concat_s | `S = {"AB", "C"}` | STRING:ABC 40 | 24 | abstains; OUR param_assign is BIN 24 bits (pass 881's ground) |
| S s23_empty | `S = ""` | STRING: 40 | STRING: 0 | abstains; OUR param_assign is UINT:0 (pass 881's ground) |
| S s25_strtype | `parameter string S` | 40 | 24 | ours a ref_obj at the port (the base writes it; our param_assign is no constant) |
| N n01..n15 | integer chains narrower than the type (`A = 1'b1; [3:0] P = A`, `int P = A`, `logic [7:0] P = A` with `4'hA`, `2'b10`, `4'sd3`, `[1:0] A = 2`, `byte A`, two hops, generate-for, override, `v[P]`, `3'd5`) | = ours in every cell | = golden's param_assign in every cell | abstains (narrower chain) |
| S s13, s14, s20, s21 | `1'b1`, `24'h414243`, `integer 8` into `[3:0]`, `3'd5` | = ours | = param_assign | s20 written, others abstain |

Reading: (1) golden's read of a STRING value at a connection is 8 x the
value text's length in all 27 string cells (port of a stub, port of a known
child, override of a stub; module body, generate-if, generate-for; direct
and chained; range wider and narrower than the string; a parameter, a
localparam, a typed string source, an overridden source); the param_assign
beside it keeps the declared width. The base's copy writes the
param_assign's size: wrong where that is not the text's width and the
writer writes (s06, s10, s27, s30, s31), abstaining where the narrower
chain clause refuses. (2) For integers, golden's connection read IS its
param_assign, and ours is golden's param_assign in every N cell (passes 879
and 881): the narrower-chain clause refuses cells where the copy is right.

## Laws

Two laws, both in the stub writer's ground; no other function touched.

### § connStrReadWidth886 (R11U886_STRWIDTH_OFF)

src/ModuleEmit.cpp `connReadSize886`, asked by the two readers of a
parameter's constant at a connection: `connNamedConstFold866`'s copy of
`paramReadConst866` (the known child's port in emitInstance's connection arm
AND the stub's port through § stubActualConnWindow866: one function) and
§ stubOverrideParamRead866's copy (the stub's named override). Rule: a
STRING constant is written at 8 x the length of its value text (golden in
every string cell of grid S, both views; Surelog's StValue, Value.h:448,
`m_size(val.size())`). The param_assign itself is not touched (it keeps the
declared width, as golden's does). Not merged with § rangedStrLitElabWidth879:
that law settles the param_assign design-final and lets the readers copy the
literal's width by timing (S s02, s28 were right on the base for that reason
alone); the new rule gives the readers the width from the value in every form,
so 879's timing is no longer what makes a reader right (879's text stays: it
decides the param_assign).

Clauses (CLAUSES): B a STRING constant against an integer one (S s01_chain
`"ABC"` 24 against S s14_hex_narrow `24'h414243`, which keeps the
param_assign's 40); B the width differs from the declared one (s01 against
s03_chain_eq, `"ABCDE"` under `[40:1]`, unchanged); A an empty string
(s23_empty: our param_assign is UINT:0, not a STRING constant).

### § stubNarrowChainRead886 (R11U886_NARROWCHAIN_OFF)

src/TypeEmit.cpp `paramConstTrusted863v` (the shared trust test) takes the
stub's ask (`stubRead886`, a new defaulted argument; the range bound's ask of
§ boundReadsParamConst863 is unchanged), and `stubParamTrusted866v`
(src/ModuleEmit.cpp) asks it for the WHOLE actual and the override's value
(`whole`, a new defaulted argument; an index, a count and a part-select bound
keep the old ask). There the narrower-chain clause of
§ boundParamConstTrusted863v (`A = 1'b1; [3:0] P = A`) no longer refuses,
where the chain is one ours writes as golden does: grid N (integers) golden's
port constant is its param_assign, and ours is golden's param_assign in every
cell (passes 879 and 881); grid S (strings) through § connStrReadWidth886.
The older law's comment (§ stubParamConstTrusted866v, "a narrower chain
(cu_narrow)") names this law.

Clauses, all abstentions (golden writes the stub there, ours keeps the base's
bytes; residue cases under cases/):
- only the stub's whole actual / override: N n13_sel `v[P]` (our index stays
  the reference `P` where golden's is `1'b1`: the index fold of the stub
  refuses the chain by its own road); N n19_bound (a range bound: the
  bound's ask is not the stub's, unchanged);
- every parameter of the chain a module's: S s34_genlocal (a generate
  block's `localparam [40:1] SR = S`: our param_assign UINT:4276803, golden's
  STRING);
- no parameter of the chain overridden: N n16_mid_ovr (`mid #(.A(4'h3))`:
  our param_assign decompile `4'h3` under 8 bits, golden `8'h3`), N
  n18_mid_ovr_str (ours 40 bits, golden 1); S s17_mid_ovr abstains with them
  (golden 16, which § connStrReadWidth886 would give: an abstention wider
  than needed, named);
- the chain ends at an integer literal with no x or z bit (N n17_xz: our
  param_assign is the reference `A`, golden's `8'b000000x1`) or a non-empty
  string literal (S s23_empty; S s22_concat_s `{"AB", "C"}`: ours BIN).

### Coverage

Grid S and N (56 cells, both views, the stub in a module body, a generate-if,
a generate-for of three; a known child; a stub's override; a parameter and a
localparam; ranged, logic-typed, int-typed, string-typed; direct and chained,
one and two hops; an overridden source):

| | cells |
|---|---|
| strictly equal on the patched binary, both views (moved to tests/probe/r11u886repro/cases) | 37 (of which 8 equal on the base too: s02, s03, s04, s12, s20, s26, s28, n09) |
| base wrong, patched equal | 29 |
| base right, patched wrong | 0 |
| moved and still not equal (toward golden, no novel key) | n02, n07, n15, s33 (G-9 -> G-2: golden's `int` ref_typespec under the port constant, which ours lacks at every `int` parameter read at a connection: n20_int_lit `int P = 1`, n21_known_int a known child, n22_int_wide_chain, all on the base: another cause, the connection constant's typespec); n05 (G-7 -> G-0 by keys; left: `A = 4'sd3`'s own param_assign, golden INT:3 at 32, ours at 4: pass 881's ground) |
| unchanged residues | n13, n16, n17, n18, n19, s17, s22, s23, s25 (`parameter string S`: ours a ref_obj at the port on the base and after: our param_assign of SR is no constant), s34, o01 |

Cells with an object neither golden nor the base has (idlist23): 0 of 56,
both views.

The string rule where golden shows it: 29 string cells of grid S; the port
or override constant is golden's four fields in 24 (s33 among them, whose
port constant lacks only the `int` ref_typespec); s17, s22, s23, s25 and s34
keep the base's bytes (an overridden source; our param_assign not a STRING
constant or a generate block's).

## Switches

`R11U886_OFF=1` (the whole pass) gives the base's bytes on every case of the
probe directories of passes 307, 858, 863, 866, 873, 875, 877, 878, 879, 880,
881, 882, 883 (implementer and verifier) and of this pass (2883 + 37 cases,
both views) and on the Unisim rows ISERDESE3, GTHE3_COMMON, HSADC.

## The neighbours, base against patched, byte for byte (both views)

The probe directories above (2920 dut.sv, both views): moved only
tools/probe/r11u882repro/cases/Q/k_str_narrow and s_str_narrow and
tools/probe/v11u866repro/cases/G/g2_cu_narrow and p_str_chain (residues of
passes 882 and 866 for exactly this cause): all four STRICT_EQUAL after in
both views (keys G-5 / G-3 / G-7 -> 0, novel 0); no tests/probe case moved.
Exit statuses unchanged everywhere (86 cells exit 3 or 4 on both binaries,
slang's rejections).

## My rows after the laws (vg.sh --filter on the frozen binary, both modes)

38 lines CMP_EQUAL with the strict comparator equal: the 19 Unisim tests in
both modes (every row `golden cache hit`). Keys G-0 O+0 in every one.
UtdSV sctag_snpdp stays CMP_NOTEQUAL (G-44 O+0, unchanged).

## The rows left

| row | modes | first difference | mechanism | case |
|---|---|---|---|---|
| UtdSV/sctag_snpdp.v | d, t | stubs `ff_instr0_poison`, `ff_instr1_poison`, `mux_snpdp_rq_winv_s1` absent (golden: `bit_select instr0` with its index folded, 103:14) | a select index that is an operation over literals (`instr0[22-1]`) at a stub: § stubReducedActualWritten866 refuses it (a05), and the known child's writer is not golden's there either (pass 882 residues c04, c05, a11): the fold of an operation index, shared by both sites, not this pass's table | cases/O/o01_idx_op |

## The surelog stage (heavy.sh, the final binary, before the gate)

`regressions=0 conversions=41 changes=0`: the 38 lines of the 19 Unisim
tests and pass 881's three (UtdSV std-3.11.1-parameters.v both modes,
Verilator t_param_long.v). Content scan of that stage against
control/base882: 47 databases move, the 38 conversions and 9 that are pass
881's movers (briefs' list); on those 9 our database is byte for byte the
base binary's (vg.sh runs of the base on the same rows): this pass moves
nothing in the Surelog suite but its conversions.

## Predicted movers of the gate

- surelog: 38 CONVERSION lines of this pass (the 19 Unisim tests, both
  modes) and 3 of pass 881; no REGRESSION; no other content mover (the
  stage above).
- uhdm2rtlil: no CONVERSION of this pass, no REGRESSION.
- probe: the 37 new cases of tests/probe/r11u886repro (EQUAL); no earlier
  case moves (none moved in the byte comparison above).
- svtests: no mover.

## The gate (stages probe, surelog, uhdm2rtlil, svtests; the final binary)

Exit 0. probe: `regressions=0 conversions=0 changes=0 only-fresh=128`, the
37 cases of this pass and pass 881's 91 (all EQUAL equal); evidence: the
two known slang deaths (v11u511 cq04_param), no new one. surelog:
`regressions=0 conversions=41 changes=0` (above). uhdm2rtlil:
`regressions=0 conversions=4 changes=0`, all pass 881's
(EnumParameterInNestedModules, LargeModuleParameter, both modes; our
databases there byte for byte the base binary's). svtests:
`regressions=0 conversions=0 changes=0`.

## Content scan of the gate against control/base882

180 rows moved: 38 NOT_EQUAL the Unisim conversions of this pass, 37
ONLY_SWEEP its new cases, and 105 the movers of pass 881 as listed for this
base (14 NOT_EQUAL, 91 ONLY_SWEEP). No other row. One RAW_STRICT_EQUAL
(r11u123canon t07_nested_struct_dag16): the base and the final binary write
it byte for byte the same, the difference is the control's.

The prediction held: every mover is one of the above.
