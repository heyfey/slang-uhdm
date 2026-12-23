# v11u552repro: verification of pass 552 (r11u552)

Verifier of tools/probe/r11u552repro/README.md. Final base 82b0590e8
(pass 554); the pass was first verified at e82c87d50 and rebased onto
82b0590e8 (no conflict in source; tests/LAWS.md regenerated). Direction in
every diff: golden = Surelog v1.88, ours = slang-uhdm.

## Verdict

ACCEPT-WITH-FIX. The four laws reproduce and every claimed number
reproduces. The attack found one break and one abstain that did not hold;
both are fixed under switches of their own:

| fix | switch | site | what broke | fix |
|---|---|---|---|---|
| fileunit abstain | R11V552_FILEUNIT_OFF | src/ParamEmit.cpp (the § unitParamRefRhsTs552 guard), include/UhdmExporter.h `setFileUnit552`, uhdm_main.cpp (set when `--single-unit` is absent) | **break**: with Surelog `-fileunit` (slang-uhdm without `--single-unit`, verify_golden.py's translation) cases C/c_un_lplv4, C/c_intu_lpint, C/c_chain3 read EQUAL (2) / EQUAL / EQUAL on the pristine binary and STRICT_NOTEQUAL / STRICT_NOTEQUAL / NOT_EQUAL on the pass. Surelog's last-resort `$unit` lookup that the law reproduces is gated on `!fileunit()` (third_party/Surelog/src/DesignCompile/CompileExpression.cpp:3774) | the law abstains when the run is not single-unit |
| assignment-pattern abstain | R11V552_UNITPAT_OFF | src/ParamEmit.cpp (same guard) | the README's claimed abstain on an assignment-pattern `$unit` Rhs never fired: our `$unit` Rhs of a pattern initializer is already a folded constant, so the `vpiAssignmentPatternOp` test does not see it. C/c_struct_pat_{lpint,lplv4,lpun,pun}: pristine and pass both NOT_EQUAL, but the pass stamps `struct_typespec s_t` on our UINT constant where golden's elaborated value is the cloned pattern operation with no typespec (dump distance 194 -> 199 lines) | abstain on the slang initializer's kind (Simple / Structured / Replicated assignment pattern); these cells now equal the pristine bytes |

`R11V552_OFF=1` (or `R11U552_OFF=1`, which also drops the fixes) restores the
pass's own bytes / the pristine bytes.

## Citations checked

| README citation | read at the pin (Surelog 51a0770979, v1.88) |
|---|---|
| CompileExpression.cpp:5204 compilePartSelectRange | the definition starts at :5204; both halves compiled with the caller's `reduce` |
| CompileExpression.cpp:3774-3797 last-resort plain-name lookup | yes: scans every file's `param_assigns`, `clone_tree` of the Rhs; **gated on `reduce == Reduce::Yes && !fileunit()`** (the gate the pass missed, see the fix) |
| CompileExpression.cpp:84-106 substituteAssignedValue | yes (:84); refuses a concat / pattern only under `--disable-feature=parametersubstitution` |
| NetlistElaboration.cpp:542-575 param_assign minted from the Value | yes: `VpiDecompile(value->decompiledValue())`, `VpiSize`, `adjustSize` after |
| CompileHelper::adjustSize vpiHexConst fall-through, UHDM BaseClass::ComputeFullName | not re-read; the grids (UO/B, IW/A) confirm the stated behaviour |

## Reproduction (pristine 82b0590e8 vs the verified binary; same at e82c87d50)

| set | result |
|---|---|
| implementer gate cases (tests/probe/r11u552repro, 24) | pristine EQUAL 2, STRICT 4, NE 18; pass EQUAL 24 |
| implementer tool cases (tools/probe/r11u552repro, 24 runnable, `--top top`) | as claimed: w01 w04-w07 NE/STRICT -> EQUAL; w03 w08 w14 f01-f04 EQUAL both; w09 w10 w11 w16 f05 u04 u07 u08 y01-y04 not equal both (w11 134 -> 97, u04 95 -> 71, w16 18 -> 18 dump lines; w16's width leaf now named through the path as golden, the residue is golden's `HALF_WIDTH - 1` spacing) |
| sv-tests generated/scr1/scr1 | DIFFERENT -> EQUAL (gate table below) |
| Surelog Scr1SvTests default / testflags | CMP_NOTEQUAL -> CMP_EQUAL (gate table below) |
| probe r11u256repro M/m07, v11u264repro VG/vg06 | STRICT_NOTEQUAL -> EQUAL (gate table below) |

## Attack grid (tools/probe/v11u552repro/cases, tests/probe/v11u552repro/cases)

Run like the probe stage (`surelog -parse -nobuiltin -nocache -sv dut.sv -mt 0
-mp 0` vs `slang-uhdm dut.sv --single-unit --nobuiltin`), uhdm-cmp then
uhdm-strictcmp. 198 cases (196 run, 2 slang rejects); 0 pristine-right / patched-wrong cells on the
verified binary.

| grid | axis | cases | pristine -> verified |
|---|---|---|---|
| A (§ hierSelWidthLocalKeepDotted552, § ipsWidthPfxByPathInModule552) | interface-port member `p.d[b+:W]` with W a module localparam in always_comb, always_ff, initial, task, function (module localparam and function-local localparam), if-generate, for-generate, generate-block declaration, procedural block declaration, `-:`, typed localparam, if condition, function argument, concatenation of two selects, modport port, interface with its own select, hierarchical child select `u.r[H+:H]`; W a parameter port, a package parameter (qualified, imported), a localparam from a parameter port, two instances with different widths; child-port actual; array member `p.e[1][0+:H]` | 25 | NE/STRICT -> EQUAL 19; EQUAL both 2 (a03 package, a10); not equal both 4: a04 imported package width (STRICT fullname, bytes unchanged), a12 two instances (171 -> 140 lines), a15 child-port actual (227 -> 203), a17 array member (156 -> 146) |
| B (§ unsizedHexHopEnc552) | `$unit` parameter of type bit [31:0] / [0:0] / logic [7:0] / bit [63:0] / int / untyped / `[31:0]` / bit signed / logic, initialised by unsized hex (`'h`, `'H`, underscores, digits 0-9 only), sized hex, `'o`, `'b`, `'d`, plain decimal, `'0`, `'1`, x digits, `'sh`; formals untyped / bit [63:0] / logic [7:0] / int / unsized default / struct / type-parameter typed; package (qualified, imported) parameters; 1-3 hops with untyped, bit [15:0] and int middle parameters, octal and untyped chains; a localparam hop; two instances; generate-block instance; generate-block localparam; actuals `TCM \| 1`, `~TCM`, `TCM + TCM2`, `{TCM, 16'h0}`, `K + TCM`, `TCM - K`, `1 ? TCM : K` | 92 | NE -> EQUAL 42; EQUAL both 12 (sized hex, `'0`, concat, `TCM - K`); not equal both 38, bytes UNCHANGED on every non-hex literal and every operation actual (the law abstains); bytes moved but still not equal: b_unit_hexu_r32 (`parameter [31:0]` hop, 58 -> 34 lines), b_formal_un_unsz (95 -> 71, u04's face), h_genlp (89 -> 63), h_param_type (78 -> 54); h_struct_formal unchanged |
| C (§ unitParamRefRhsTs552) | `$unit` parameter int / int unsigned / logic [7:0] (sized and unsized hex) / untyped / `[15:0]` / localparam / expression / string / real / enum / struct (literal and assignment pattern) / concatenation / byte / int signed, read by `localparam int`, untyped localparam, `localparam logic [3:0]`, untyped parameter; enum- and struct-typed readers; parameter port default and overridden; child module localparam (two instances); generate if / for; function-local; range use; package parameter imported / qualified / package-internal reader; module localparam; `$unit` chain of three; interface; negative unsized; parenthesised | 81 | NE/STRICT -> EQUAL 30; NE -> STRICT endcol 2 (c_sg_lpun, c_sg_pun); EQUAL both 3; not equal both 44 (42 NE, 2 STRICT), of which the byte / enum / struct-literal / lv8 / two-modules / unit-from-module cells moved closer (dump distance down 2-14 lines) and the rest are unchanged (concat, real, r16, gen, genfor, mod_lp, struct_pat after the fix); 2 slang rejects (c_pkg_inner, c_str_lpint) |
| FU (`-fileunit` form of grids A, B, C; `fileunit.sh`) | every case above with Surelog `-fileunit` and slang-uhdm without `--single-unit` | 198 | before the fix: 3 pristine-right / pass-wrong (c_un_lplv4, c_intu_lpint, c_chain3); after: 0. A and B behave as in the single-unit grid (A 19 converted, B 42 converted); C converts 1, every other C cell keeps the pristine bytes |

Cases that judge EQUAL or STRICT_NOTEQUAL on the verified binary (single
unit) are in tests/probe/v11u552repro/cases (113: 108 EQUAL, 5
STRICT_NOTEQUAL: a04, c_paren, c_sg_lpint, c_sg_lpun, c_sg_pun); the 83
not-equal ones stay here with their LAW files.

## Residues (ranked by reach in the grids)

1. Non-hex unsized literals through an override hop (`'o`, `'b`, `'d`,
   plain decimal, `'1`, x digits, `'sh`, untyped `'0`): 29 B cells, untouched by this
   pass (the law is hex-only by design, as Surelog's other bases follow
   another path; u08 is the implementer's case).
2. `$unit` reader in a generate block, a function, or with a `[15:0]` /
   byte / enum / struct `$unit` type: 42 C cells still not equal; the
   law fires only for a module-scope parameter's elaborated value.
3. Override actual that is an operation over a hop parameter (`TCM | 1`,
   `~TCM`, `TCM + TCM2`, `K + TCM`): 4 B cells, unchanged.
4. Dotted select in a child-port actual (a15), on an interface-array member
   (a17) and with two differently parameterised instances (a12): closer, not
   equal.
5. rggen: see the gate table.

## Switch-off identity

| set | cells | `R11U552_OFF=1` = pristine bytes |
|---|---|---|
| implementer grid (48 runnable) + attack grid (196) + 20 random probe cases + 20 random uhdm2rtlil rows, single-unit, at 82b0590e8 | 286 | 286 |

Each switch alone, same 286 cells (verified binary): HSWDOTTED off moves 31
cells (back to pristine where IPSWMOD has no work), IPSWMOD 4 alone + 31
together with HSWDOTTED, UNSZHOP 60, UNITREFTS 64, UNITPAT 4 (the
c_struct_pat cells, back to the unverified pass's bytes), FILEUNIT 0 in single-unit mode;
the 40 random rows are unchanged by the pass and read pristine with every
switch.

## Gate (final binary at 82b0590e8 against the control rows of /tmp/int554, fenced rows excluded)

| stage | rows | moved |
|---|---|---|
| probe (tests/probe, worktree harness) | 36885 control + 137 new | 2 conversions (r11u256repro M/m07_ips_param_bounds, v11u264repro VG/vg06_gen_localparam_mix: STRICT_NOTEQUAL -> EQUAL), 0 regressions; new cases: r11u552repro 24 EQUAL, v11u552repro 108 EQUAL + 5 STRICT_NOTEQUAL (as recorded above); totals EQUAL 34057, STRICT_NOTEQUAL 2152, NOT_EQUAL 813 of 37022 |
| uhdm2rtlil, both modes | 3066 | 0 |
| Surelog suite, both modes, fenced tests excluded | 1758 | 2 conversions (Scr1SvTests default and testflags CMP_NOTEQUAL -> CMP_EQUAL), 0 regressions |
| sv-tests | 2346 | 1 conversion (generated/scr1/scr1.sv DIFFERENT -> EQUAL), 0 regressions |
| downstream (uhdm2rtlil Yosys flow) | 1533 | 0 |

rggen (sv-tests DIFFERENT, Surelog Rggen CMP_NOTEQUAL both modes, unchanged
status): first strict difference confirmed at rggen_or_reducer.sv:14:19
`list = '0`, golden constant BIN of 464 zeros (vpiSize 464, bit_typespec
9:5), ours BIN `0`, the face the implementer named; not decoded further.

No Surelog-suite row moved in either mode, including the testflags rows
that pass `-fileunit` (the mode the fileunit fix covers); the fix's own
evidence is grid FU.
