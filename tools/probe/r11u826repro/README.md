# Pass 826 (implementer): four census groups of Earlgrey_f49474bc

Direction in every diff: LHS, `<`, `-`, golden = Surelog v2.3; RHS, `>`,
`+` = ours.

## Step 0 (written before any edit of a source)

Target: the open Surelog-suite row `Earlgrey_f49474bc` (611 files, new with
Surelog v2.3: no older golden, so neither pin "moved" it; every group is a
gap of the exporter against v2.3's output). Base: the local commit of wt/H
(pushed head d1744b020b plus passes 820 and 822 as delivered), binary
`pristine.bin` of the slot.

Base run e0 (earl/run.sh, default mode): exit 0, 10:47, 7.3 GB; uhdm-cmp
NOT EQUAL, first difference `packed_array_typespec
top_racl_pkg::racl_policy_vec_t` (top_racl_pkg.sv 55:11) under
`work@prim_racl_error_arb` (pass 820's r5 difference, not mine); golden
9182177 objects, ours 8617995; golden-only keys 748495, ours-only 184313.
Testflags mode: CMP_NOTEQUAL in the gate of pass 820 at the same first
difference (not exported again before the edit).

Base census (pass 822's tool, run e0, 8:08, 5.2 GB): definitions 727, of
which **385 EQUAL**, 236 CMP, 106 STRICT; instances 32991, of which **26980
EQUAL**, 3729 CMP, 2282 STRICT: the same numbers as pass 822's last export
(passes 818 and 819 do not reach the row). My groups' lines (definitions,
instances, verdict, field, path, place, smallest definition):

| group | defs | inst | census line | smallest |
|---|---|---|---|---|
| A | 23 | 643 | CMP missing-in-ours `param_assign/operation/tagged_pattern/operation/ref_typespec` | work@tlul_data_integ_enc |
| B | 16 | 22 | CMP value `parameter/ref_typespec/array_typespec/ref_typespec/logic_typespec/range/constant` rram_ctrl_pkg.sv:370:20 INT:2 / UINT:2 | work@rram_ctrl_mp_region_sel |
| B kin (instances) | - | 256 | CMP value `param_assign/constant` prim_subreg_arb.sv:11:36 INT:0 / UINT:0 | ...wr_en_data_arb_shadow |
| B kin (instances) | - | 250 | CMP value `param_assign/constant` prim_subreg_shadow.sv:51:45 INT:0 / UINT:0 | ...u_io_meas_ctrl_shadowed_hi |
| C | 12 | 20 | CMP name `.../typespec_member/ref_typespec/logic_typespec/ref_typespec/logic_typespec` ibex_cheriot_pkg.sv:36:11 `cap_cor_t` / `ibex_cheriot_pkg::cap_cor_t` | work@ibex_trvk |
| C | 3 | 5 | CMP name `parameter/ref_typespec/struct_typespec` prim_ram_2p_pkg.sv:11:11 `ram_1r1w_cfg_req_t` / `prim_ram_1r1w_pkg::ram_1r1w_cfg_req_t` | work@prim_ram_1r1w |
| C | 2 | 0 | CMP name `param_assign/constant/ref_typespec/logic_typespec/ref_typespec/logic_typespec` ibex_cheriot_pkg.sv:34:11 `otype_t` | topPackages ibex_cheriot_pkg |
| D | 9 | 23 | CMP extra-in-ours `H[param_assign/constant/ref_typespec/logic_typespec]~ref_typespec` | work@aes_shift_rows |
| D | 8 | 15 | CMP extra-in-ours `H[parameter/ref_typespec/struct_typespec/typespec_member/ref_typespec/logic_typespec]~ref_typespec` | topPackages otp_ctrl_top_specific_pkg |
| D | 6 | 6 | CMP extra-in-ours `H[param_assign/constant/ref_typespec/enum_typespec]~ref_typespec` | work@spi_s2p |
| D | 5 | 162 | CMP extra-in-ours `H[param_assign/parameter/ref_typespec/array_typespec/ref_typespec/logic_typespec]~ref_typespec` | work@aes_dom_indep_mul_gf2pn |
| D | 5 | 5 | CMP extra-in-ours `H[param_assign/parameter/ref_typespec/int_typespec]~ref_typespec` | work@spid_readsram |

Shapes found on the base (cells under the pass scratch, both binaries the
base):

- A: a package struct parameter whose assignment pattern has a member (or a
  positional element) that reads ANOTHER struct parameter of the package by
  its bare name (`a_user: TL_A_USER_DEFAULT` in tlul_pkg's
  `TL_H2D_DEFAULT`). In an importing module's definition listing (the
  materialized import copy) golden substitutes the read parameter's pattern
  operation at the reference and types it with a `ref_typespec` named
  after the module onto the read parameter's typespec; ours substitutes
  the same operation without the reference. Reproduced on a 6-file subset
  of the test and on a 20-line cell (A/a02). Nearest law: the
  `AGGUNQSPAN` arm (§ aggParamFoldUnqualWholeSpan158) that writes the
  substitution.
- B: an unpacked-array package parameter `parameter logic [W-1:0] P [N]`:
  the element's packed bound `W-1` in every listing but the package's own
  definition listing. Golden writes ExprEval::reduceExpr's fold: `INT:` for
  `-`, `*`, `/` (UINT for `+` of unsigned operands), at the span of the
  LEFT operand (`W`, 9:20-29); ours `UINT:` at the whole bound (9:20-31).
  Not the signedness of `W` (int, int unsigned, untyped all read INT) and
  not the function call that computes it in the test (a literal `W = 3`
  shows it). A scalar parameter with the same bound is equal on the base.
  Nearest law: § pkgParamUnpackedElemFoldConst's `mkc9` mint
  (ParamEmit.cpp, makeUnpackedArrayParamTs) and the encoding table of
  § rangeBoundReduceEnc33 / § dimExprBoundFold79 that the scalar and port
  builders already use. The instance kin (prim_subreg 11:36, 51:45) is a
  second cause: a `?:` fold over enum parameters (ExprEval's vpiConditionOp
  hands back the picked arm, whose enum value is `INT:`), reproduced on
  cell B/b20 (only INT/UINT and the const type differ).
- C: a package struct (or union) parameter imported by a module: in the
  module's copy of the parameter's struct typespec, a member typed by a
  package vector typedef with LITERAL bounds (`typedef logic [1:0]
  cap_cor_t`) binds its alias to the module listing's qualified typedef
  object (`ibex_cheriot_pkg::cap_cor_t`, parented at the module); golden
  binds a bare-named copy (`cap_cor_t`) parented at the alias reference.
  A member typedef with a PARAMETER bound (the folded twin) is already
  copied bare by the base (§ paramCloneImportedCopy). Reproduced on cell
  C/c04 (8 lines), union too (C/c05).
- D: does not reproduce on the subsets tried (D/d01-d03 cells, d10
  aes_shift_rows with aes_pkg and its packages, d11 spi_s2p with its two
  packages: equal at these places); the census's holder path reaches the
  object through ANOTHER module's listing (`@design(work@aes_dom_dep_mul_gf2pn_unopt)`),
  so the group depends on sharing across definitions.

## The laws

Three laws, each its own switch (`R11U826_OFF=1` gives the base's bytes on
every cell of the grid; each switch alone moves only its own group's
cells). Clauses and their cases: `CLAUSES`. Gate cases (EQUAL in both
modes): `tests/probe/r11u826repro/cases/{B,C}`; evidence and residues:
`tools/probe/r11u826repro/cases/{A,B,C}`.

### § impCopyPatSubstOpTs826 (R11U826_IMPSUBSTOPTS_OFF; group A)

ExprEmit.cpp records, at the substitution arm of
§ aggParamFoldUnqualWholeSpan158, the pattern operation that a bare-name
read of a struct package parameter becomes inside the pattern of a
module's import copy (definition listing); UhdmExporter.cpp binds it
design-final (the parameters' typespecs are built by the deferred drain,
after the emission: binding at the emission found none). The reference is
named after the module; its actual is the package parameter's typespec.
Only the definition listing (179 records on Earlgrey_f49474bc, all
there).

Residue, measured: where the read parameter's type has a parameter bound
(tlul_pkg's `tl_a_user_t`; cell a16 `logic [W-1:0] x`), golden's actual is
a clone with the bound folded (INT:4 at `W`), ours the package typespec
with the operation: group A (23 definitions) turns into the deeper groups
`.../tagged_pattern/operation/ref_typespec/struct_typespec/typespec_member/ref_typespec/logic_typespec/range/constant`
at tlul_pkg.sv:47:12 (17 definitions) and 98:12 (6). Tried and withdrawn:
binding the module's own import copy of the read parameter (it carries the
folded bounds, and matched a16 on the grid): on the census (export e1b) 30
equal instances (prim_fifo_sync's `storage` and `fifo_incr_wptr` under the
tlul adapters, `extra-in-ours H[gen_scope_array/gen_scope/logic_var]~ref_typespec`)
and 2 strict definitions (spi_host, spi_host_window) read CMP: a second
holder of that copy. A fresh folded clone per read is what golden writes
(Surelog's clone with uniquifyTypespec) and is the next step.

No case is equal as a whole: the package's own listings carry another
cause on every cell (golden substitutes an operation where ours keeps a
ref_obj or a constant), so A's cases are evidence under tools/.

### § arrElemBoundReduceEnc826 (R11U826_ARRELEMBOUNDENC_OFF; group B)

ParamEmit.cpp, makeUnpackedArrayParamTs: the folded element bound of a
PACKAGE unpacked-array parameter written as a binary expression takes
ExprEval::reduceExpr's encoding (the operator table of
§ rangeBoundReduceEnc33: INT for `-`, `*`, `/`, `%`, `**`; UINT for a `+`
of unsigned operands, shifts and bitwise operators) and the span of the
LEFT operand (§ dimExprBoundFold79's rule), in every listing but the
package's own definition listing, as the scalar parameter's builder
already does. The base minted UINT over the whole bound.

### § impCopyMemberTdBareCopy826 (R11U826_IMPMEMBERTDCOPY_OFF; group C)

TypeEmit.cpp, the struct and the union clone builders: in a module's
import copy of a package struct or union parameter
(§ paramCloneImportedCopy), a member typed by a package vector typedef
with LITERAL bounds (no folded twin) binds its alias to a bare-named copy
(`c_t`) parented at the alias reference, the package as its instance, as
the twin of a parameter-bound typedef already was. The base bound the
module listing's qualified `pkg::c_t` object. The copy holds its own
ranges and bound constants (§ opCloneMemberPkgTdCopy737's
copyRangesFresh737), as golden's clone does: sharing the listing object's
range vector (binary l7) left every C cell 54 dump lines further from
golden than the fresh copy (l8), with the same verdicts.

## Runs of the whole design (earl/run.sh, then the census)

Binaries frozen under the pass scratch. Equal = the census's EQUAL
definitions (of 727) and instances (of 32991). Every run: exit 0, uhdm-cmp
not equal at the same first difference as the base
(`top_racl_pkg::racl_policy_vec_t` 55:11 under work@prim_racl_error_arb).

| run | binary, laws on | time | memory | objects ours | equal defs | equal inst | A (23 / 643) | B (16 / 22) | C (12 / 20) | verdict moves against e0 |
|---|---|---|---|---|---|---|---|---|---|---|
| e0 | base | 10:47 | 7.26 GB | 8617995 | 385 | 26980 | 23 / 643 | 16 / 22 | 12 / 20 | - |
| e1 | l2: A (package typespec) | 15:38 | 7.04 GB | 8618174 | 385 | 26980 | 0 (deeper: 17 + 6 defs at tlul_pkg 47:12 / 98:12) | 16 / 22 | 12 / 20 | none (23 items change first difference) |
| e2 | l5: A (module's copy) + B | 13:06 | 7.13 GB | 8618174 | 385 | 26950 | 0 | 0 | 12 / 20 | 30 EQUAL->CMP, 18 CMP->STRICT, 7 STRICT->CMP |
| e1b | l5: A (module's copy) | 15:05 | 6.84 GB | 8618174 | 385 | 26950 | 0 | 16 / 22 | 12 / 20 | the same as e2: the moves are A's |
| e1c | l6: A (module's copy, definitions only) | 16:33 | 7.09 GB | 8618174 | - | - | - | - | - | not censused: the trace shows its 179 records all in definitions, so it is e1b's binding |
| e3 | l7: A (package typespec) + B + C (shared ranges) | 13:55 | 7.06 GB | 8618372 | 385 | 26979 | 0 (deeper, as e1) | 0 | 0 | 1 EQUAL->CMP (see below) |
| e4 | l8 (final): A + B + C (fresh ranges) | 13:22 | 6.95 GB | 8618966 | 385 | 26979 | 0 (deeper, as e1) | 0 | 0 | 1 EQUAL->CMP, the same (see below) |
| t0 | base, testflags (`--top top_earlgrey`; 32752 instances) | 15:18 | 6.88 GB | 8556029 | 385 | 26805 | 23 / 611 | 16 / 20 | 12 / 19 | - |
| t1 | l8, testflags | 13:45 | 7.35 GB | 8556976 | 385 | 26804 | 0 (deeper: 17 / 339 and 6 / 272 at tlul_pkg 47:12 / 98:12) | 0 | 0 | against t0: 1 EQUAL->CMP, the same register_file_shadow_i |

Testflags objects: t1 has 947 more than t0, the golden-only keys fall by
768 and the ours-only keys rise by 179 (law A's references, as in
default mode).

Objects: e3 adds 198 objects to e1 and the golden-only keys fall by the
same 198; e4 adds 594 to e3 and the golden-only keys fall by 594; the ours-only
keys of e4 against e0 differ by exactly 179 `ref_typespec '' 0:0
^operation` (law A's references: ours already writes 2132 more of that
key than golden on the base, at other sites, so A's references count as
ours-only by key; the census reads golden's reference at each of A's 23
definitions, whose first difference moves INTO it).

The one instance that leaves EQUAL in e3 and e4,
`...u_ibex_lockstep.gen_shadow_regfile_ff.register_file_shadow_i`, reads
`extra-in-ours ref_obj(TagSizeECC) :0:0 ^int_typespec` under ibex_pkg's
shared `int unsigned` typespec (ibex_pkg.sv:396:13). That object is the
base's: the database holds the same two `ref_obj 'TagSizeECC' 0:0
^int_typespec` in e0 and e4 (the icache definition and both icache
instances report it on the base). What changed is the census's order
state: its compare marks the golden chain of a failure reached through a
reference as compared for every later item (gSkip). On the base the parent
instance `u_ibex_lockstep` (compared just before, line 26976) failed in
group C, through ibex_pkg's objects, and marked them; with C fixed,
`u_ibex_lockstep` goes on to that same stray `ref_obj`, which marks
nothing (the golden side is null), so its child reaches it too. The
`ref_obj` hung on an `int_typespec` is a base defect outside my groups
(census group `parameter/int_typespec/ref_obj`, 2 definitions / 4
instances on the base, 3 / 5 now: the extra definition is ibex_lockstep,
whose first difference moved past C).

## Checks on the grid (final binary l8)

- `R11U826_OFF=1`: the base's bytes on every cell (A a01-a18, B b01-b20,
  C c01-c10 and the EB/EC kin cells), both modes.
- Each switch alone moves only its own cells: IMPSUBSTOPTS 12 A cells,
  ARRELEMBOUNDENC 14 B + 8 EB, IMPMEMBERTDCOPY 8 C + 5 EC.
- 1747 probe cases of the neighbouring laws (158, 177, 730, 694, 684, 725,
  728, 735, 242, 431, 680, 734, 638, 33, 79, 737, 752, 569, 210, 111):
  byte-identical, base against l8.
- Objects neither golden nor the base has (idlist23 keys, every cell, both
  modes): 0, except A/a12 in default mode (2 `ref_typespec ''
  ^operation`): golden writes them there too (the allModules listing of
  the cell is golden's); the key has no position, and the base already
  writes more of that key than golden elsewhere in the cell.
- The gate cases (tests/probe/r11u826repro/cases/B b01-b06, C c01-c04):
  STRICT_EQUAL in both modes (b06 already on the base).

Slip: the brief asks for the surelog stage after each law; it was not run
per law. The gate's surelog stage on the final binary stands for it.

## Groups not taken

- B kin (prim_subreg_arb.sv:11:36, prim_subreg_shadow.sv:51:45, 256 and
  250 instances): a `?:` over enum parameters, golden INT:0 (ExprEval's
  vpiConditionOp re-mints the picked arm as `INT:`), ours UINT:0. A fourth
  cause: not taken (three laws), cell
  `tools/probe/r11u826repro/cases/B/b20_ternary_enum_kin`.
- C's `ram_1r1w_cfg_req_t` (prim_ram_2p_pkg.sv:11:11, the struct's own
  name) and `otype_t` (in a package listing): other sites, not reached.
- D: not reproduced (see Step 0); nothing written.
