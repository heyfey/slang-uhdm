# Pass 822 (implementer): the in-row census of Earlgrey_f49474bc, then causes by coverage

Direction in every diff: LHS, `<`, `-`, golden = Surelog v2.3; RHS, `>`,
`+` = ours.

## Step 0 (written before any edit of a source)

Target: the Surelog-suite row `Earlgrey_f49474bc` (611 files; new with
Surelog v2.3, so no older golden exists and neither pin "moved" it). Base
binary: the build of the base commit (pushed head 7a7dd56119 plus pass 820
as delivered).

- Default mode, base run b0 (earl/run.sh, 15:29, 6.8 GB): exit 0, uhdm-cmp
  NOT EQUAL; golden 9182177 objects, ours 8614030; golden-only keys 752868,
  ours-only 184721 (the numbers of pass 820's r5). First difference: under
  module_inst `work@prim_racl_error_arb` golden lists
  `packed_array_typespec top_racl_pkg::racl_policy_vec_t` (top_racl_pkg.sv
  55:11, `typedef racl_policy_t [NrRaclPolicies-1:0] racl_policy_vec_t;`)
  where ours has the int_typespec of the parameter
  `RACL_POLICY_VEC_DEFAULT` (58:13). Shape: a package parameter of a
  packed-array typedef type (`parameter racl_policy_vec_t
  RACL_POLICY_VEC_DEFAULT = '0;`) read by a module that wildcard-imports the
  package; nearest law: the parameter typespec laws of the import copy
  (§ pkgParamFoldOwnTs183's family).
- Testflags mode (`--top top_earlgrey`): CMP_NOTEQUAL on the same sources in
  pass 820's gate (its final binary is this base's sources); not re-run here
  before the edit (one export costs ten minutes and 7 GB).
- What moved it: the test is new with Surelog v2.3; every cause is a gap of
  the exporter against v2.3's output, located by the census below.

The census (Part 1) replaces the first difference as the measure: uhdm-cmp
stops at the first difference, the census reads every definition and every
elaborated instance.

## Part 1: the in-row census (default mode, base run b0)

The tool (`defcensus`, scratch; it includes tools/uhdm-strictcmp's source and
links UHDM) pairs every definition of golden's allPackages, topPackages,
allClasses, allInterfaces, allUdps, allPrograms, allModules with ours by name
and every elaborated instance (topModules, recursively through modules,
interfaces and generate scopes) by hierarchical name, and judges each with
`design::Compare` from a fresh context (sub-instances and ancestors marked
visited, and an object outside the item that failed once is skipped on a
retry, as uhdm-cmp compares an object once), then, when that is equal, with
the strict comparator's lister and field rules. Per item it writes the
verdict (EQUAL, CMP, STRICT), the field and the path of the first difference.
Calibrated on Earlgrey_0_1 (EQUAL row): 273 definitions and 2222 instances,
all EQUAL.

Command (one at a time, under the export lock, 13.5 min, 5.2 GB max RSS):

    (flock 9; (ulimit -v 14000000; /usr/bin/time -v timeout 3600 defcensus \
       <golden.uhdm> <ours.uhdm> <out.tsv> both)) 9> earl.lock

followed by `groups.py <out.tsv> def|inst` (group by verdict, field, path
shape and golden location; count, instances, example, smallest item).

### Definitions: 727, of which 366 EQUAL, 259 CMP, 102 STRICT

(105 allPackages: 76 equal; 105 topPackages: 73 equal; 514 allModules: 214
equal; 3 allClasses: 3 equal.) Groups by cause, the largest first (defs |
instances of those definitions that fail on the same cause | cause | example
| smallest definition):

| defs | inst | cause | example | smallest |
|---|---|---|---|---|
| 34 | 36 | CMP missing: golden reaches `package otp_ctrl_pkg` as the vpiInstance of a typespec where ours has none (prim_trivium_pkg::trivium_lfsr_seed_t through otbn_pkg; the holder is a heuristic) | allModules work@earlgrey_pd_aon | work@otbn_mod_result_selector (2350 rec) |
| 30 | 30 | STRICT file: the copy of `prim_mubi_pkg::mubi4_t` golden locates at lc_ctrl_pkg.sv:124:46 (a function formal), ours at prim_mubi_pkg.sv:22:3 | allPackages rom_ctrl_pkg | rom_ctrl_pkg (78 rec) |
| 29 | 205 | CMP kind: `aes_pkg::GCMIPoly` (aes_pkg.sv:98:42): golden an operation, ours the folded constant UINT:135 | topPackages aes_pkg | aes_pkg (1588 rec) |
| 28 | 9038 | STRICT fullname: a ref_typespec of `csrng_pkg::csrng_cmd_t.resv` | allPackages edn_pkg | rv_core_ibex_pkg (82 rec) |
| 23 | 643 | CMP missing: a ref_typespec under an operation of a tagged_pattern of a param_assign (tlul_pkg defaults) | allModules work@cheriot_access_check | work@tlul_data_integ_enc (1323 rec) |
| 16 | 22 | CMP value: range constant rram_ctrl_pkg.sv:370:20 INT:2 against UINT:2 | allModules work@rram_ctrl | work@rram_ctrl_mp_region_sel (4362 rec) |
| 12 | 20 | CMP name: `cap_cor_t` against `ibex_cheriot_pkg::cap_cor_t` | allModules work@ibex_cheriot_ex | work@ibex_trvk (8043 rec) |
| 8 | 15 | CMP extra: a ref_typespec of lc_ctrl_state_pkg::lc_state_t in a struct member | allPackages otp_ctrl_top_specific_pkg | topPackages otp_ctrl_top_specific_pkg (7820 rec) |
| 8 | 13 | CMP kind: `alert_handler_pkg::LpgMap` (14:58): operation against a 330-bit folded constant | topPackages alert_handler_pkg | alert_handler_pkg (451 rec) |
| 7 | 20 | CMP extra: a ref_typespec of aes_pkg::clearing_lfsr_seed_t | allModules work@aes_masked_inverse_gf2p4 | work@aes_sbox_canright (2904 rec) |
| 7 | 13 | STRICT name: `top_racl_pkg::racl_policy_sel_t` against `racl_policy_sel_t` | allModules work@aon_timer | work@rv_timer (20058 rec) |
| 7 | 9 | CMP children-count: csrng_pkg enum consts | allModules work@csrng | work@csrng_main_sm (937 rec) |
| 7 | 7 | CMP decompile: kmac_pkg.sv:277:20 a tagged_pattern constant | allModules work@kmac | work@kmac_errchk (2567 rec) |
| 6 | 6 | CMP extra: ref_typespec of spi_device_pkg::sram_type_e | allModules work@spi_cmdparse | work@spi_s2p (2414 rec) |
| 5 | 162 | CMP extra: ref_typespec of an aes_sbox_canright_pkg array parameter | allModules work@aes_dom_dep_mul_gf2pn | work@aes_dom_indep_mul_gf2pn (957 rec) |
| 5 | 5 | CMP extra: ref_typespec of cheriot_reg_pkg::NumAlerts | allModules work@cheriot | work@spid_readsram (3276 rec) |
| 5 | 352 | STRICT endcol: func_call prim_util_pkg::vbits (prim_diff_decode.sv:62:12) | allModules work@prim_alert_receiver | work@prim_diff_decode (448 rec) |
| 124 | - | 102 smaller groups of 1 to 4 definitions each (full list: census/b2.def.txt of the pass's scratch, reproducible with the command above) | | |

The racl_policy_vec_t first difference of uhdm-cmp (pass 820's candidate)
covers only top_racl_pkg's two listings.

### Elaborated instances: 32991, of which 26932 EQUAL, 3777 CMP, 2282 STRICT

| inst | cause | smallest instance |
|---|---|---|
| 885 | STRICT type: int_typespec (top_racl_pkg.sv:17:13) against integer_typespec (prim_util_pkg.sv:43:22) | ...u_otp_ctrl_ecc_reg (340 rec) |
| 620 | CMP kind: a range bound tlul_pkg.sv:87:21 constant INT:31 against an operation | ...u_rram_ctrl_rd.u_bus_intg (991 rec) |
| 483 | CMP decompile: prim_flop_en ResetValue `'b0` against `2'b0` | ...gen_prim_flop_en.u_prim_flop (141 rec) |
| 401 | STRICT fullname: ref_typespec of an interrupt generate scope | ...u_state_flop (115 rec) |
| 256 | CMP value: prim_subreg_arb.sv:11:36 INT:0 against UINT:0 | ...wr_en_data_arb_shadow (3027 rec) |
| 250 | CMP value: prim_subreg_shadow.sv:51:45 INT:0 against UINT:0 | ...u_io_meas_ctrl_shadowed_hi (823 rec) |
| 202 | STRICT endline: gen_scope_array gen_async_assert | ...u_decode_ping (400 rec) |
| 194 | CMP kind: aes_pkg::GCMIPoly (the definition group above) | ...u_aes_shift_rows (1981 rec) |
| 174 | STRICT file: a logic_typespec of prim_count | ...u_prim_count_rep_cntr (711 rec) |
| 169 | CMP missing: package otp_ctrl_pkg (the definition group above) | ...u_ispr_urnd_state_wdata_blanker (59 rec) |
| 162 | CMP extra: ref_typespec under aes_sbox_canright_pkg constants | work@aes_dom_dep_mul_gf2pn_unopt (795 rec) |
| 129 | CMP kind: prim_mubi_pkg.sv:22:23 range bound INT:3 against an operation | ...u_prim_mubi4_sync_cg_en (2997 rec) |
| 117 | CMP missing: port ref_obj clk_i (prim_flop_macros.sv:52:18) | ...u_checker_fsm.u_compare.u_state_regs (130 rec) |
| 113 | STRICT type: prim_blanker Width constant against ref_obj | ...u_blank_and (73 rec) |
| 80+80+62+49+49 | otbn_sec_add port var_select constants (INT:0 against an operation, size 32 against 64, ref_obj Stages) | ...u_prim_flop_en_g (143 rec) |
| 74+29 | CMP decompile: prim_flop / prim_flop_2sync ResetValue `1'b0` against `0` | ...u_sync_1 (110 rec) |
| 1481 | the rest, in groups of 70 or fewer (census/b2.inst.txt) | |

## Part 2: § wideNameCastKeepsOp822 (R11U822_WIDECASTOP_OFF)

The cause that covers the most definitions with one rule of golden (the
otp_ctrl_pkg group did not reproduce on a reduced source: cells o01 to o03
and a 13-file subset, all equal or with other causes; the mubi4_t location
group is a typespec-copy location question; both are left to a later pass).

`parameter bit [GCMDegree-1:0] GCMIPoly = GCMDegree'(1'b1) << 7 | ... << 0;`
with GCMDegree = 128. UHDM's ExprEval reduces a size cast wider than 64 bits
to a `BIN:` constant of the cast's width (templates/ExprEval.cpp:6451) and
`get_value` refuses a BIN, HEX or OCT constant wider than 64 bits (:2619),
so the shift over it (:4990) keeps its operation, and so does the `|` over
the shifts. The operation keeps its operands as reduced: the cast as a BIN
constant (decompile: the digits alone, size the width), a sized based
literal wider than 64 bits as written (`128'h1`, HEX:1), an unsized decimal
as UINT of size 64. The parameter itself has no value. In a module's own
elaborated listing the operation takes the parameter's typespec reference;
in a package's listing and an importer's listings it has none.

The law is the text at `wideCast822Kind` (src/ParamEmit.cpp); the record is
taken where the param_assign's folded value is set, the replacement runs
after every listing is built (`UhdmExporter::wideNameCastKeepsOp822`). The
clauses and their cases: CLAUSES. Cases (both modes, the base not equal,
the law's build STRICT_EQUAL): g19, g21, g22, g24, g26, g31, g32, g37, g39
convert; g11, g20, g27, g38 are equal on the base and stay byte-identical
(the boundaries and the generate abstention). Evidence not equal on either
binary under tools/probe/r11u822repro/cases/G: g08 (a reading continuous
assignment: golden keeps an unbound ref_obj and types the instance's
operation, residue), g16 (unary), g23 (a bitwise or of two leaves: golden
folds, decompile is pass 823's ground), g34 (a cast of a parameter), g30 (an
override).

`R11U822_OFF=1` and `R11U822_WIDECASTOP_OFF=1` give the base's bytes: 74
runs (37 cells, both modes) byte-identical to the base binary.

## Runs of the whole design (Earlgrey_f49474bc, default mode)

| run | binary | time, memory | uhdm-cmp first difference | objects ours; golden-only / ours-only keys | census: definitions equal of 727; instances equal of 32991 |
|---|---|---|---|---|---|
| b0 | base | 15:29, 6.8 GB | top_racl_pkg::racl_policy_vec_t 55:11 under work@prim_racl_error_arb | 8614030; 752868 / 184721 | 366; 26932 |
| l2 | this law | 21:46, 6.9 GB (beside other agents' work) | the same | 8617995; 748495 / 184313 | 385; 26980 |

Objects in l2 that neither golden nor b0 has (idlist23 keys): 0. Every one
of the 29 definitions and 194 instances whose first difference was
GCMIPoly moved: 19 definitions and 48 instances read EQUAL, the others read
their next cause (enum range bounds of aes_pkg, `3'b011` port decompile,
mubi typespec locations); no item that was equal before reads not equal,
no group grew. Testflags mode was not exported (time; its golden differs
only by `--top`).

No independent verifier ran on this pass yet (it is the master's to brief).
