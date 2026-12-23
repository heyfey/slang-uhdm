# Pass 756 (implementer): the BlackBePipeInt row

Target: BlackBePipeInt of the Surelog suite, both gate modes. On base
09dafc3b9 the row read CMP_NOTEQUAL in both modes. Surelog was never run on
the row: its goldens came from the cache. No independent verifier ran in this
pass; the verify-pass is the master's.

| mode | base | pass 756 |
|---|---|---|
| default | CMP_NOTEQUAL (first divergence 2568:18, a bare pattern constant) | STRICT_EQUAL, 372440 objects |
| testflags (`--elabuhdm`) | CMP_NOTEQUAL (same) | STRICT_EQUAL, 371460 objects |

## Chain of divergences

Both modes showed the same chain.

| # | first divergence | cause | law |
|---|---|---|---|
| 1 | bp_common_pkg 2568:18: golden's constant carries `ref_typespec (bp_common_pkg)` to the member's integer_typespec 1907, ours bare | a pattern element `cond ? P.m : x` with a constant condition is the read Surelog's vpiConditionOp hands back (ExprEval.cpp:5493-5534); law 583 only knew the bare read | § ternPickedMemberRead756 |
| 2 | 2047:16 in the readers of bp_multicore_1_*_cfg_p | the base's member value is itself a `?:` (or a read); the law follows it to the picked read | § ternPickedMemberRead756 (the base's side) |
| 3 | 14641 `dev_addr_width_gp'('h0_0???)`: golden `BIN:00000000????????????`, ours all `?` | the binary image of a size cast dropped the hex literal's leading zero bits (LRM 5.7.1 agrees with golden) | § castHexLeadZeroKept756 |
| 4 | topModules bp_be_pipe_int `proc_param_lp = all_cfgs_gp[bp_params_p]`: 2047:16 needs `ref_typespec (work@bp_be_pipe_int)` | an element select of an array-of-struct parameter is a struct value whose read members Surelog types in place (law 498) and whose bare reads take the member value (law 530) | § elemSelStructReadTs756 |
| 5 | 15454 `l2_banks_p = l2_features_p[e_cfg_enabled] ? proc_param_lp.l2_banks : 1` | a constant `?:` initializer is its picked arm for law 530; the arm not taken is not reduced | § ternValMemberReadTs756, § ternUnpickedArmUnread756 |
| 6 | 15772:51 `wire [..] pc = reservation.pc[0+:vaddr_width_p]`: the width constant needs the member's typespec | golden's fold is a clone of the param_assign's Rhs (parent the param_assign, the Rhs's typespec); ours minted an unparented bare constant (hier_path select) or cloned before law 530 typed the Rhs (plain select) | § hpSelParamCloneTs756, § ndaParamCloneMemberTs756 |
| - | default mode strict, 175 refs in bp_be_pkg's definition-listing copy of all_cfgs_gp: golden `bp_be_pkg`, ours `bp_common_pkg` | the named reference of cause 1 takes the importing package's name in an imported copy | § ternPickedMemberRead756 (imported copy) |

After 6 the row reads STRICT_EQUAL in both modes; no chain is left.

## Laws

- **§ ternPickedMemberRead756** (ModuleEmit.cpp, stampPatElemMemberRead583,
  `R11U756_TERNPICKREAD_OFF`). A package pattern element (or a base member's
  value) that is a constant-condition `?:` chain is replaced by the leaf it
  picks before law 583 reads it. In the reader package's definition listing
  the reference is named after that package when a condition on the path
  reads the same `P.m`; in an imported copy it is named after the importer.
  Abstains: a picked literal (c5, g4, h1), a reader outside a package (m1),
  and through law 583's own abstentions d1, d2, e2.
- **§ castHexLeadZeroKept756** (ParamEmit.cpp, unkBinCastImage526,
  `R11U756_HEXLEADZERO_OFF`). The binary image keeps the leading zero bits.
- **§ elemSelStructReadTs756** (ModuleEmit.cpp, elemSelPat756, used by
  stampInPlace498 and by the law 530 collection, `R11U756_ELEMSELREAD_OFF`).
- **§ ternValMemberReadTs756** (`R11U756_TERNVALREAD_OFF`) and
  **§ ternUnpickedArmUnread756** (`R11U756_TERNUNPICKED_OFF`), both at
  pickedArmSyntax756 and the law 498/530 walk.
- **§ ndaParamCloneMemberTs756** (the law 530 stamp, `R11U756_NDACLONETS_OFF`)
  and **§ hpSelParamCloneTs756** (ExprEmit records the fold, ModuleEmit
  drainHpSelClone756 drains it, state hpSelParamClone756 in LawState.h,
  `R11U756_HPSELCLONE_OFF`).

`R11U756_OFF` drops all seven: with it the 146 grid databases (73 cells, two
modes) and both target databases are byte-identical to the base binary's.

## Grids

tests/probe/r11u756repro/cases (strictly equal in both modes, LAW files) and
tools/probe/r11u756repro/cases (residues), 73 cells, both modes:

| grid | content | base to pass 756 |
|---|---|---|
| A | package pattern elements with `?:` | 13 CMP_FAIL to STRICT_EQUAL (b1 b2 c1 c2 c4 c6 c7 c8 c9 e1 e3 e4 i2); b3 b4 equal before and after; residues a1-a4 c5 d1 d2 e2 i1 i3 i4 m1 |
| F | bases whose member value is a `?:` or a read | f1 f2 f3 g1 g3 h2 to STRICT_EQUAL; g2 h3 equal both; residues g4 h1 |
| P | element select of an array-of-struct parameter | p1 p3 p6 p7 p8 CMP_FAIL to STRICT_NOTEQUAL fullname (the unnamed reference p2 shows without the law); p4 equal both; p5 residue |
| Q | module localparams initialized by `?:` | q1 q2 q4 q6 to STRICT_EQUAL; q5 equal both; q3 to the p2 state |
| R | parameter folds in selects of net declarations | r4 r8 r10 r11 r12 to STRICT_EQUAL; r1 r2 r3 r5 r9 equal both; residues r6 (testflags equal) r7 r13 |
| X | size casts of hex literals with unknown digits | x1 x3 x4 x5 x8 x9 to STRICT_EQUAL; x2 x6 x7 equal both |

idnew prints nothing on every cell; lcobjects.sh flags nothing (go_n never
above go_p, no new unreached object) in either mode.

## Predicted movers

Written before the gate.

- Surelog suite: BlackBePipeInt default and testflags, CMP_NOTEQUAL to
  EQUAL. No other suite or uhdm2rtlil row is predicted to move.
- Probe stage: the new cases of this pass (EQUAL), and four NOT_EQUAL rows of
  passes 250 and 252 that read STRICT_EQUAL against golden with this binary:
  r11u250repro/cases/T/t01_tern_pick, r11u250repro/cases/T/t08_gen_scope_reader,
  r11u250repro/decode/B/b01_tern_member_fold, r11u252repro/cases/S/s11_bin_member.
  Eight more rows of those passes move toward golden and stay NOT_EQUAL
  (t07, d02, d04, s01, s02, s03, s05, s16; idnew nothing, go_n below go_p).
  The cases of passes 583, 498, 526, 720, 736, 740 and 745 are byte-identical
  to the base in both modes.

## Gate

`tests/sweep.sh --corpus "probe surelog uhdm2rtlil"` on the frozen final
binary: exit 0.

| stage | regressions | conversions | changes | only-fresh |
|---|---|---|---|---|
| probe | 0 | 11 | 8 | 47 (this pass's cases, all EQUAL) |
| surelog | 0 | 2 (BlackBePipeInt default, testflags) | 0 | 0 |
| uhdm2rtlil | 0 | 0 | 0 | 0 |

Probe movers against the prediction: the four predicted conversions
(t01, t08, b01, s11) and, unpredicted, r11u224repro TP tp02 tp05 tp09 tp10
tp12 tp15 and r11u236repro BP bp02 to EQUAL; changes NOT_EQUAL to
STRICT_NOTEQUAL on r11u236repro BP bp03, v11u236repro E e06 and the predicted
t07 s01 s02 s03 s05 d02. Every unpredicted mover moves by
§ ternPickedMemberRead756 alone (each switch off in turn). d04 and s16 move
toward golden and keep their verdict.

Content scan against the control sweep of 09dafc3b9: 70 rows moved, 47 of
them the new cases, 21 the probe movers above together with d04 and s16, and
BlackBePipeInt in both modes. One more row reads RAW_STRICT_EQUAL
(r11u123canon arms t07_nested_struct_dag16); its bytes are identical to the
base binary's, so it is a difference of the control, not of this pass.

## Surelog bugs

None recorded. The m1 residue (a module's own `X.a` folding to "inv" in
golden) looks like a Surelog evaluation oddity; it was not chased.
