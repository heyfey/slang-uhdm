# v11u562repro — verifier of pass 562 (§ specparamIsLocalparam562)

Verdict: **ACCEPT**. No pristine-right, pass-wrong cell on 107 cells (the
implementer's 42 cases, 64 new cases and a two-file design); the source of
the pass is unchanged.

Direction in every diff below: LHS, `-`, golden = Surelog; RHS, `+` = ours.

## Reproduction

- The implementer's patch applied to the branch head (pass 560 landed); the
  build is byte-identical to the implementer's frozen binary (same md5).
- Every row of the implementer's case table reproduced, cell for cell: S 20
  EQUAL (pristine NOT_EQUAL but the localparam control s20), residues s09 and
  s25 STRICT_NOTEQUAL, s26 and s27 NOT_EQUAL, s11 rejected by slang on both,
  s16 SURELOG_FAIL; U 11 EQUAL on both binaries, u09, u13, u14 NOT_EQUAL on
  both; v11u422repro VP/vp02 NOT_EQUAL to EQUAL; r11v23repro x08 NOT_EQUAL
  on both.
- Corpora: every file of the Surelog suite, the uhdm2rtlil corpus and
  sv-tests holding `specparam` (fence-filtered) belongs to a row that is
  rejected by slang or by Surelog (Unisim, Google, Icarus, Yosys,
  YosysTests, YosysTestSuite, Verilator, TestMacros, BlackParrot), or to a
  predicted mover (lrm_specparam_specify, 6.20.5--specparam,
  hdlconvertor_std2017 p125, p844, p884), or to a BOTH_REJECT row
  (6.20.5--specparam_inv, keywords). The uhdm2rtlil subdirectories that hold
  a specparam (sv_tests/, sv_elab_issues/, slang_issues/) are not rows of
  the corpus. So no row that was EQUAL holds a specparam the law can reach.

## Switch-off identity

With `R11U562_OFF=1` and with `R11U562_SPECPARAM_OFF=1`, the pass binary
writes the pristine binary's bytes on every case accepted by slang: the
implementer's S cases, vp02, x08 and every verifier case slang accepts
(0 differences; vgrid.sh prints `off=ID`). The same design run twice gives the same bytes on every
case. No case flips between accepted and rejected.

## Attack grid (vgrid.sh; `PRISTINE` and `SLANG_UHDM` name the binaries)

Cases that are EQUAL on the pass binary are probe cases under
tests/probe/v11u562repro/cases/VA (LAW specparamIsLocalparam562); all were
NOT_EQUAL on the pristine binary.

| axis | cases (all pristine NOT_EQUAL, pass EQUAL) |
|---|---|
| positions of other objects | a01 (specparam, wire, localparam on one line), a34 (localparam, specparam, parameter on one line), a04 (three declarators on three lines), a24 (`__LINE__` after a two-line declaration; the verifier measured it with `__FILE__` too, kept as `cases/LOC/a24_file_macro`: Surelog writes `__FILE__` as an absolute path, so that golden carries the checkout path and the case cannot be a probe case, as `tests/probe/README.md` says), a08 (block specparam, then a wire and a localparam after the block) |
| tokens and preprocessing | a02 (comments between every token), a03 (attribute), a05 (macro), a06 (`ifdef/`else), a45 (`default_nettype none), c06 (`timescale, real delay) |
| references | a12 (hierarchical `u.d`), a19 (path reads the block specparam before its declaration), a42 (cont-assign value), a43 (always), c02 (function), a49 (module body reads a block specparam as a delay), c08 (second block reads the first block's), c13 (child specparam named like the parent's parameter) |
| specify contents | a07 (three different reals as min:typ:max), a26 (edge path, rise/fall), a27 (setuphold, width, period, hold, recovery), a28 (`PATHPULSE$a$y`), c05 (if/ifnone paths), c12 (full path), c14 (showcancelled, pulsestyle), a44 (block holding only the specparam), c07 (module, block, block, module specparams interleaved) |
| scopes and instances | a14 (macromodule), a15 (nested module), a16 (one module of four), a33 (child in a generate loop), c11 (non-ANSI header), d01 (with the pass 527 port rewrite in the same module), b23b, b23c, b23f (parameter port list and localparam placement) |
| several files | a two-file design (child with a block specparam in one file, top with a module specparam in the other): EQUAL (run by hand; not a probe case, the probe harness takes one dut.sv) |

### The error guard (tools/probe/v11u562repro/cases/REJ: rejected by slang on both binaries)

a47 (specparam in a localparam value), a48 (in a generate condition), a52
(in a parameter override), a13 (defparam of a specparam), a51 (an error in
an unrelated module), a09 (block specparam named like a parameter), a10
(named like a net), a20 (two blocks declare the same name), a30, e01, e02
(used before its declaration), c10 (`(1 + 2) * 3`, a slang parse error).
Every rejected design stays rejected (trace: `abstain-prierror`); no
accepted design became rejected. The second arm of the guard (an error only
after the rewrite, `abstain-error`) fired on no case: slang treats a specify
block as part of the module scope, so every name conflict the move could
create is already an error as written. The arm is defensive.

### Residues of the law (tools/probe/v11u562repro/cases/RES; pristine NOT_EQUAL on all)

| case | pass verdict | first differing object (golden vs ours) |
|---|---|---|
| a23_param_port_list, b23e_ppl_lp_const, b23g_ppl_specify | NOT_EQUAL | the module_inst's vpiParamAssign ORDER. In a module with a parameter port list, golden lists every body `parameter`/`localparam` param_assign before the specparam's, whatever the source order; ours keeps source order. Decoded: CompileModule.cpp:932-943/1070 set ParameterPortListId at the port list and never clear it, so body parameter and localparam declarations are compiled with port_param = true (:1109-1158), while the specparam passes port_param = false (:1133-1135); NetlistElaboration::elab_parameters_ (NetlistElaboration.cpp:217-219 filters on port_param) is called with true first, then false (:792, :796). b23c (localparam before the specparam) and b23b (no localparam) are EQUAL, as the rule predicts. A follow-up law: in the elaborated instance of a module with a parameter port list, the param_assigns of converted specparams go last. |
| a50_spec_ranged_use, b51_spec_unranged_use (`specparam m = 8'h5A; assign y = m;`) | STRICT_NOTEQUAL | the elaborated param_assign Rhs constant (shared with the cont_assign) has as typespec the parameter's int_typespec (2:13-2:22) in golden; ours an unnamed logic_typespec [7:0]. The localparam control (b50 kind: `localparam m = 8'h5A`) is EQUAL with a logic_typespec in golden: here a specparam is not written as a localparam. |
| c09_paren_value (`specparam d = (2)`) | NOT_EQUAL | slang parses the parentheses as the declarator's pulse-control form, so the law abstains (as s27); golden lists `d`. |
| a46_pathpulse_mixed (`specparam PATHPULSE$ = (1), t = 2`) | NOT_EQUAL | the law abstains on the whole declaration; golden lists both parameters. |

### Pre-existing differences (cases/PRE: the same text with `localparam` is NOT_EQUAL too)

a17 (8'hff into a 2-bit wire), a21 (`1.5 * 2`), a32 (`a1:a1:a1`), a35 (gate
delay `and #d`), a40 (`-1`, `'b1`, `8'hFF`), c01 (delay in a generate
body), e03 (constant function call), e04 (`-8'sd3`). Not of this law.

## Full gate on the verified binary (the pass binary, unchanged)

One run of `tests/sweep.sh` (all five stages) on the frozen pass binary, on
the base with pass 560 landed and promoted; exit 0. Every cmds.txt that ran
slang-uhdm names that binary (the 24 rows per mode that did not are
SURELOG_FAIL rows).

    probe       regressions=0 conversions=1 changes=0 only-fresh=68 only-committed=0
    surelog     regressions=0 conversions=0 changes=0 only-fresh=0 only-committed=0
    uhdm2rtlil  regressions=0 conversions=2 changes=0 only-fresh=0 only-committed=0
    downstream  regressions=0 (DIVERGENT=16 EQUIVALENT=51 IDENTICAL=1389 SLANG_REJECT=68 STATUS_DIFF=9; not identical and not excused=0)
    svtests     regressions=0 conversions=4 changes=0

Movers, exactly the implementer's predicted ones:
- probe: CONVERSION v11u422repro/cases/VP/vp02 NOT_EQUAL -> EQUAL; only-fresh
  68, all EQUAL (the implementer's 31, S 20 and U 11, and this pass's 37 VA).
- uhdm2rtlil: CONVERSION lrm_specparam_specify default and testflags.
- sv-tests: CONVERSION chapter-6/6.20.5--specparam.sv,
  hdlconvertor_std2017_p125, p844, p884 (DIFFERENT -> EQUAL).
- surelog: none.
