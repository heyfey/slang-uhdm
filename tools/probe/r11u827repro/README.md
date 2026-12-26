# Pass 827 (implementer): Earlgrey_f49474bc, census groups P, I, Q, R, F, H

Target: the open suite row `Earlgrey_f49474bc` (new with the Surelog v2.3 pin;
the row did not exist as a both-compile row before it). Groups A to D of the
same census belong to pass 826 and are not taken here.

## Step 0: the base

Base: the scratch base 7d6e4d40aa (cf401b9353 plus the delivered passes not
landed yet, pass 822 among them). Binary: the base's build, frozen as the
slot's pristine binary.

Whole-design export, default mode (the gate's suite setting, `--single-unit`),
through the campaign's export script: exit 0, 11:41 wall, 6.87 GB maximum
resident. uhdm-cmp: not equal; first difference
`packed_array_typespec (top_racl_pkg::racl_policy_vec_t)` at 55:11 under
`module_inst work@prim_racl_error_arb` (`vpiTypedefAlias` binding): a group
of pass 826, not of this pass. Objects: golden 9182177, ours 8617995.

Census of the base export (per-item first difference, both views):

    definitions: EQUAL 385, STRICT 106, CMP 236   (727)
    instances:   EQUAL 26980, STRICT 2282, CMP 3729   (32991)

The census is byte-identical to the last census of pass 822 (its delivered
binary), as expected: the base holds pass 822 as delivered.

The lines of this pass's groups (count of items, count of items whose first
difference it is, verdict, kind, path, golden site):

    def   34  36 CMP missing-in-ours H[parameter/ref_typespec/logic_typespec/ref_typespec/logic_typespec]~package otp_ctrl_pkg.sv:10:1   (P)
    def    8  13 CMP kind param_assign/operation alert_handler_pkg.sv:14:58                                                         (H)
    def    3   0 CMP missing-in-ours @design/package otp_ctrl_pkg.sv:10:1                                                          (P)
    def    2   0 CMP kind param_assign/operation rram_ctrl_pkg.sv:313:14                                                           (H)
    def    1   1 CMP kind parameter/ref_typespec/logic_typespec/range/constant tlul_pkg.sv:87:21                                    (R)
    inst 620 620 CMP kind parameter/ref_typespec/logic_typespec/range/constant tlul_pkg.sv:87:21                                    (R)
    inst 483 483 CMP decompile param_assign/constant prim_flop_en.sv:10:44                                                         (F)
    inst 169 169 CMP missing-in-ours @design/package otp_ctrl_pkg.sv:10:1                                                          (P)
    inst 129 129 CMP kind gen_scope_array/gen_scope/cont_assign/operation/ref_typespec/enum_typespec/ref_typespec/logic_typespec/range/constant prim_mubi_pkg.sv:22:23   (I)
    inst 117 117 CMP missing-in-ours port/ref_obj prim_flop_macros.sv:52:18                                                        (Q)
    inst  81  81 CMP kind (the same path as I) aes_pkg.sv:312:21                                                                  (I)
    inst  13  13 CMP kind param_assign/operation alert_handler_pkg.sv:14:58                                                        (H)

(P has further small lines, all `~package otp_ctrl_pkg.sv:10:1`, in
`census/b0.def.txt` and `census/b0.inst.txt` of the scratch.)

Testflags mode: the census of pass 822's verifier on the same delivered
binary reads definitions EQUAL 385 / STRICT 106 / CMP 236 and instances
EQUAL 26805 / STRICT 2259 / CMP 3688; the same group lines, R at 591
instances instead of 620.

Shapes of the sources (Earlgrey):

- I: `prim_mubi_pkg`: `parameter int MuBi4Width = 4; typedef enum logic
  [MuBi4Width-1:0] {...} mubi4_t;`, cast `mubi4_t'(x)` in a continuous
  assignment of a generate block of a module that imports the package.
- Q: `PRIM_FLOP_A` style macros of `prim_flop_macros.sv`: the instantiation is
  written in a macro body, its connections are macro arguments.
- R: `tlul_pkg`: `localparam logic [top_pkg::TL_DW-1:0] BlankedAData`, passed
  to `get_bad_data_intg(logic [top_pkg::TL_DW-1:0] data)`.
- F: `prim_flop_en #(.ResetValue(...))` relayed through hop parameters from a
  written `'0`.
- H: `localparam logic [NAlerts-1:0][NLpgWidth-1:0] LpgMap =
  alert_handler_reg_pkg::LpgMap;`.
- P: package `otp_ctrl_pkg` as `vpiInstance` of typespec copies.

## Which pin moved the targets

The row is new with the Surelog v2.3 pin (it was not a both-compile row
before), so every group is measured against Surelog v2.3 only. None of the
three laws depends on a slang v12.3 change: each is a rule of Surelog's
writer measured on minimal golden pairs (below), with the old exporter
behaviour on the definition of the target.

## The laws

### § ovFillHopUnsized827 (group F, `R11U827_FILLHOP_OFF`, src/ParamEmit.cpp)

The elaborated `param_assign` of a formal whose override actual names a hop
parameter that is itself overridden, each hop by the next one's name, the
first by a written `'0`. Surelog compiles every actual in the parent and
stores its Value with no adjustSize, so the unsized `'b0` Value travels the
chain and only the final formal sizes it: golden `'b0`, BIN:0, size the
formal's width. The base rendered the hop's own `<W>'b0` (or `0` through an
int hop). Earlgrey: `prim_flop_en #(.ResetValue(ResetValue))` under
`prim_flop_x_y_masked #(.ResetValue('0))` (483 instances), and the same shape
in `prim_fifo_sync` and others.

Grid (cells G, both views; the probe cases in `tests/probe/r11u827repro/cases/FH`):

| case | shape | golden | base | law |
|---|---|---|---|---|
| f01 | two hops, logic [W-1:0] formal, `.RV('0)` | `'b0` sz 2 | `2'b0` | `'b0` sz 2 |
| f02 | int formal | `'b0` sz 32 | `2'b0` | equal |
| f03 | three hops | `'b0` sz 2 | `2'b0` | equal |
| f04 | int hop | `'b0` sz 2 | `0` | equal |
| f05 | hop at its default `'0`, not overridden | `2'b0` | `2'b0` | abstains |
| f06 | `.RV(2'b0)` | `2'b0` | `2'b0` | abstains |
| f07 (tools) | defparam on the hop | INT:0 | 1 (unapplied) | abstains |
| f08 (tools) | untyped final formal | `'b0` sz -1 | `2'b0` | abstains (a later drain re-sizes) |

Also measured: W+2 formal (size 4), bit formal, bit hop, generate-if, all
equal with the law; a one-bit first hop is § scalarFillHopDecompile755's.

### § genCaPkgCastCopyElabListing827 (group I, `R11U827_GENCACOPYELAB_OFF`, src/ExprEmit.cpp)

§ genCaPkgTdCastCopy724's per-cast copy of a package typedef in an elaborated
generate scope's continuous assignment is taken from the package's
ELABORATED typedef listing (ranges folded), not the definition listing: a
range over a package parameter (`enum logic [MuBi4Width-1:0]`) reads
`constant INT:3` in golden's copy, where the base copied the `W-1`
operation. A range over literals reads the same in both listings (the 724
cases keep their verdicts; their bytes change: the copy's shared children are
the elaborated listing's). Earlgrey: `mubi4_t'(...)` in `prim_mubi4_sync`
and `sp2v_e'(...)` in the aes modules (129 + 81 instances, and the lc/mubi8
siblings).

| case | shape | golden | base | law |
|---|---|---|---|---|
| c01 | enum over a package parameter, for-generate | INT:3 | operation | equal |
| c02 | struct member over a package parameter | INT:3 | operation | equal |
| c03 | enum, select on the left side | INT:3 | operation | equal |
| c04 | the same in an always_comb of the scope | INT:3 | INT:3 | no copy, untouched |
| c05 (tools) | module typedef over the imported parameter | operation | operation | untouched (the case differs elsewhere, base residue) |
| c06 (tools) | vector typedef `logic [W-1:0] m_t` | INT:3 | operation | does not fire (residue) |

Also measured: if-generate, two instances, qualified `mp::m_t'(...)`.

### macroInstConnInRange827 (group Q): DROPPED AT THE MERGE

Pass 836 landed the same fix first (law macroInstConnInRange836 at the same
site of src/ModuleEmit.cpp, `R11U836_MACROINST_OFF`). The master kept pass
836's text; this law has no site and its switch `R11U827_MACROINST_OFF`
does nothing. Its five cases stay: m01, m02, m03 and m05 read equal on the
merged base by pass 836's law (CMP_FAIL with `R11U836_MACROINST_OFF` set)
and are further cases of that law (their LAW files name it); m04 is the
pair's control (the instance written in the file, untouched by either law);
m06 stays a residue under tools/probe. The verifier's comparison of the two
predicates is in tools/probe/v11u827repro/README.md (group Q). What follows
is the implementer's text as written.

An instantiation written in a macro body (`PRIM_FLOP_A`-style macros,
`prim_sparse_fsm_flop`'s `u_state_regs`): the in-range test that tells a
written connection from a port's declared default compared the connection's
expansion point (a file location) with the instance's syntax range, which
lies in the expansion's buffer, so every connection read as a default and
lost its HighConn. The range compared is now the outermost macro usage the
instance expands from. Golden keeps every HighConn (117 instances).

| case | shape | golden | base | law |
|---|---|---|---|---|
| m01 | macro, connections as arguments | 4 HighConns | none | equal |
| m02 | default macro arguments | 4 | none | equal |
| m03 | a macro expanding another | 4 | none | equal |
| m04 | the same instantiation written in the file | 4 | 4 | untouched |
| m05 | implicit named `.clk_i` in the body | 4 | none | equal |
| m06 (tools) | an unconnected port with a declared default | default constant | default constant | stays a default; the case differs elsewhere (base residue) |

## Groups not taken

- R (`tlul_pkg.sv:87:21`, 620 instances): reproduced. Pair cells R r03 / r04
  of the scratch: `tlul_pkg::get_bad_data_intg(tlul_pkg::BlankedAData)` in a
  module makes the first module that imports `tlul_pkg` list the imported
  parameter `BlankedAData` with the ref_typespec of the function formal's
  unfolded `logic_typespec` (range operation at the formal), where golden
  binds its folded copy (constant 6:21 INT:31); the actual `32'h0` is equal.
  Every law switched off still reproduces it: a core binding, not a law's;
  site not found. Left for a next pass (three laws taken).
- H (`alert_handler_pkg.sv:14:58`, 8 definitions / 13 instances) and P
  (`otp_ctrl_pkg` as vpiInstance, 34 definitions / 169 instances): not
  reduced in this pass.

## Runs

| run | binary | mode | wall | max RSS | equal defs | equal inst | note |
|---|---|---|---|---|---|---|---|
| b0 | base | default | 11:41 | 6.87 GB | 385 | 26980 | Step 0 |
| l1 | the three laws (before the untyped-formal abstention of § ovFillHopUnsized827) | default | 11:19 | 6.91 GB | 385 | 27637 | groups F, I, Q gone |
| f | final (the delivered binary) | default | 12:30 | 6.85 GB | 385 | 27637 | census byte-identical to l1 |
| t3 | final (the delivered binary) | testflags | 14:47 | 6.87 GB | 385 | 27462 | against 26805 of the base's testflags census |

The three laws were built and measured together (one build), so one export
stands for all three; each group is the work of one law.

Census after the laws (default mode, l1): definitions EQUAL 385 / STRICT 106 /
CMP 236 (unchanged); instances EQUAL 27637 / STRICT 2508 / CMP 2846. Item by
item against the base: 657 items CMP to EQUAL, 226 CMP to STRICT, 20 CMP
items with a later first difference, no item worse, no item new or lost.
The 903 items that moved had as base first difference group F (492,
`param_assign/constant` decompile, prim_flop_en and siblings such as
prim_fifo_sync), group I (290, the enum range in a generate scope's cast) and
group Q (118, `port/ref_obj`), and 3 items of group P whose holder changed.
The groups F, I and Q are gone; R (620), P (169) and H (13) stand. Lines that
grew hold only items exposed by the removed first differences (later
differences the base already had behind them): the enum copy's file and line
(golden's copy follows a subroutine formal in another package, 185 + 82 + 17
items), `ref_obj(Width)` full name and a type-parameter cast in
`prim_sparse_fsm_flop` (27 + 14), an `int_typespec` in prim_fifo_sync (4).
The key census of the export: golden-only keys 748495 to 747999, ours-only
keys 184313 unchanged.

Testflags (t3) against the base's testflags census: the same moves, 657 CMP
to EQUAL, 226 CMP to STRICT, no item worse; R at 591, P 169, H 13.

## Checks

- `R11U827_OFF=1` gives the base's bytes on every cell of the grids and on
  every case of this pass, both views (132 databases byte-identical).
- The neighbour probe directories of the laws at the three sites (passes 15,
  28, 62, 80, 137, 162, 166, 172, 174, 260, 427, 429, 503, 552, 685, 693, 710,
  724, 755, implementer and verifier, tests and tools): 4534 databases
  byte-identical, 52 cases differ, all of the § 724 family (the copy's shared
  children are now the elaborated listing's); every one keeps its verdict
  (STRICT_EQUAL stays; tools/probe/v11u724repro/landing c02, c04 and
  ls/l06_sel_nested stay not equal with the same difference count).
- Exit status: no case changes it (the non-zero ones are slang's own errors
  on cases that need more files, the same on both binaries).
- Objects neither golden nor the base has: 0 cells of 98 (grid cells both
  views and the § 724 family), by the object-key listing.
- The 15 cases under tests/probe/r11u827repro read STRICT_EQUAL with the
  delivered binary (11 of them not equal on the base); the 5 cases under
  tools/probe/r11u827repro are the residues and the boundaries whose case
  differs elsewhere.
- Gate (stages probe, surelog, uhdm2rtlil, svtests) on the delivered binary:
  exit 0; `regressions=0 conversions=0` in every stage; probe only-fresh 102
  (the 15 cases of this pass and 87 of pass 822, which the baseline does not
  hold yet); the three uhdm2rtlil SLANG_CRASH rows unchanged.
- Content scan against the control sweep of the head before pass 822: 112
  rows moved. 102 ONLY_SWEEP (this pass's and pass 822's cases); Earlgrey
  NOT_EQUAL in both modes (the laws' groups); STRICT_NOTEQUAL fullname on
  four § 724 cases (pc/q04_gen_enum, es/e02_fnarg, es/e05_fnarg_otherpkg,
  ls/l14_plain_enum_op) and on the uhdm2rtlil rows
  ff_whole_array_reset_varselect_elem_write and genscope_enum_array_port in
  both modes: the per-cast enum copy now shares the elaborated listing's
  children; every one of them stays equal to golden in the gate. Two
  RAW_STRICT_EQUAL (a probe case of pass 123 and sv-tests tnoc).
- No independent verifier ran in this pass (the verifier is a separate pass).
