# r11u552repro: scr1 and rggen under v1.88 (implementer pass 552)

Base 04310a0c7, rebased onto 99c2d1ae9 (pass 549), c93bdea9f (pass 550) and
6b3ca26c2 (pass 551) before the final measurement. Direction in every diff:
LHS / `-` / golden = Surelog v1.88; RHS / `+` = ours. No independent verifier
has run on this pass yet.

Targets: sv-tests generated/scr1/scr1 and generated/rggen/rggen (DIFFERENT at
the base), the Surelog suite's Scr1SvTests and Rggen (CMP_NOTEQUAL, both
modes). Known exceptions p733, p737 and tnoc are left alone.

## Laws

| law | switch | site | Surelog v1.88 source | rule | abstains |
|---|---|---|---|---|---|
| § hierSelWidthLocalKeepDotted552 | R11U552_HSWDOTTED_OFF | src/ExprEmit.cpp, the dotted-base (interface port member / hierarchical) range select, after `selWidthParamFold` | CompileExpression.cpp:5204 compilePartSelectRange compiles both halves with the caller's reduce; a definition statement is compiled once with Reduce::No | § hierSelWidthLocalKeep405 / § hierSelWidthCtxModItem405v on the dotted shape: a MODULE localparam width of `p.m[b+:W]` stays the `ref_obj` and the select's name keeps `W` in a procedural statement, a continuous assignment and a generate-block declaration; only a module-item declaration initializer and an elaborated child-port actual substitute | a package parameter, a parameter port (never folded here) |
| § ipsWidthPfxByPathInModule552 | R11U552_IPSWMOD_OFF | src/ExprEmit.cpp ipsWidthPfx224 | UHDM BaseClass::ComputeFullName joins the parent chain (pass 224's citation) | the width reference of a dotted path's trailing indexed part select is named through the path in a module scope too (`work@unref.register_if.write_data[0+:BUS_WIDTH].BUS_WIDTH`), with `.` | an empty scope prefix |
| § unsizedHexHopEnc552 | R11U552_UNSZHOP_OFF | src/ParamEmit.cpp ovEnc8 (the override-actual encoder), IntegerLiteral and NamedValue arms | ExprBuilder keeps an unsized hex literal as a HEX StValue; CompileHelper::adjustSize's vpiHexConst fall-through sets VpiSize only; NetlistElaboration.cpp:542-575 mints the instance's param_assign from the Value (`decompiledValue()` = `<size>'h<digits>`) | an override actual that names a parameter whose initializer is an UNSIZED hex literal (`.SCR1_ADDR_MASK(SCR1_TCM_ADDR_MASK)` over `bit [31:0] SCR1_TCM_ADDR_MASK = 'hFFFF0000`) is HEX at the hop parameter's declared width: `32'hFFFF0000`, ours the decimal fallback UINT:4294901760; an untyped hop parameter leaves it unsized (`'hFFFF0000`, the final formal sets the size) | a literal written at the override itself, any base but `h`, x / z digits |
| § unitParamRefRhsTs552 | R11U552_UNITREFTS_OFF | src/ParamEmit.cpp (generic Rhs tail of emitParameters, records) + src/UhdmExporter.cpp final287 (stamps, after every other typespec pass); state `unitRefPas552()` in src/law/LawState.h | CompileExpression.cpp:3774-3797: the Reduce::Yes plain-name lookup ends with every file's param_assigns and returns clone_tree of the `$unit` parameter's Rhs (gate substituteAssignedValue :84-106) | the elaborated value of a parameter initialised by a bare `$unit` parameter name carries the `$unit` parameter's typespec (scr1_pipe_tdu.sv:75 `localparam int unsigned MTRIG_NUM = SCR1_TDU_MTRIG_NUM`: golden scr1_tdu.svh:18:11, ours scr1_pipe_tdu.sv:75:12); an untyped parameter gets the ref_typespec it lacked | an overridden parameter, a qualified name, a concatenation / assignment-pattern `$unit` Rhs |

`R11U552_OFF=1` drops the pass.

## Target rows (pristine e82c87d50 control vs pass 552 at e82c87d50)

| row | control | pass 552 | first difference now (golden vs ours) |
|---|---|---|---|
| sv-tests generated/scr1/scr1 | DIFFERENT | EQUAL (cmp + strict) | none |
| Surelog Scr1SvTests default / testflags | CMP_NOTEQUAL / CMP_NOTEQUAL | CMP_EQUAL strict equal / CMP_EQUAL strict equal | none |
| sv-tests generated/rggen/rggen | DIFFERENT | DIFFERENT | rggen_or_reducer.sv:14 `list = '0;` in `get_sub_n_list` (function local `bit [N-1:0][15:0] list`, called from `localparam SUB_N_LIST = get_sub_n_list(N)`): golden BIN of 464 zeros, size 464 (N = 29, the first run's width written into the body literal, § evalFuncUnsizedFill516's mechanism), ours BIN:0 size 1 |
| Surelog Rggen default / testflags | CMP_NOTEQUAL | CMP_NOTEQUAL | the same face (detail `decompile:`) |

## Face ladder

scr1 (sv-tests and the suite row), in the order the first divergence moved:

1. i_imem_router / i_dmem_router `SCR1_ADDR_MASK` elaborated param_assign (`32'hFFFF0000` HEX vs UINT:4294901760): fixed, § unsizedHexHopEnc552.
2. scr1_pipe_tdu.sv:75-76 `MTRIG_NUM` / `ALLTRIG_NUM` elaborated Rhs typespec (strict `file(2)`): fixed, § unitParamRefRhsTs552.
3. none: EQUAL.

rggen:

1. rggen_maskable_register.sv:25 `register_if.write_data[1*HALF_WIDTH+:HALF_WIDTH]` (golden keeps the width `ref_obj`, ours folded 16): fixed, § hierSelWidthLocalKeepDotted552 + § ipsWidthPfxByPathInModule552 (the width reference's full name).
2. next: rggen_or_reducer.sv:14 (row table above). Grid RF f01-f04 (the same function shape, one instance, N overridden or not, two instances) read EQUAL on both binaries, so the face needs rggen's recursion (`rggen_or_reducer` instantiates itself with `N = NEXT_N`, the while loop) to reproduce; not decoded.

## Grid (pristine e82c87d50 / pass 552; EQUAL = uhdm-cmp and uhdm-strictcmp equal)

Moved to tests/probe/r11u552repro/cases (24 cases, LAW files; `check_probe.py --filter r11u552repro` on the worktree: pass 552 EQUAL 24 of 24; pristine EQUAL 2, STRICT_NOTEQUAL 4, NOT_EQUAL 18):

| grid | cases | pristine | pass 552 |
|---|---|---|---|
| IW interface-port member `p.m[b+:W]`, W a module localparam, module instantiated | w02 always_comb, w12 generate-block wire, w13 `-:`, w15 bare width, w17 parameter-port width (§ ipsWidthPfxByPathInModule552 alone), w18 two reads in an if | NE (w17 STRICT) | EQUAL |
| UO override actual naming a parameter with an unsized hex initializer | u01 `$unit bit [31:0]`, u02 value differs from the default, u03 module parameter, u05, u09 `logic [31:0]`, u10 `int`, u11 untyped hop (`'hFFFF0000` stays unsized), u12 `int` formal, u13 `logic [31:0]` formal, u14 a localparam two levels up, u15 package parameter, u16 narrower hop `bit [15:0]` | NE | EQUAL |
| UO | u06 sized hop literal (control) | EQUAL | EQUAL |
| XU parameter initialised by a bare `$unit` parameter, no folded read | y06 `int unsigned`, y07 untyped, y08 a `$unit` chain, y09 a parameter port default | STRICT / NE | EQUAL |
| XU | y05 module localparam (control) | EQUAL | EQUAL |

Here (tools/probe/r11u552repro/cases; `grid.sh`-style runs with `--top top`, the probe stage runs none; measured on the pass binary at 6b3ca26c2, the same law code):

| grid | cases | pristine | pass 552 | note |
|---|---|---|---|---|
| IW unreferenced interface-ported module (rggen's shape) | w01, w04, w05, w06, w07 | NE (w05 STRICT) | EQUAL | needs `--top top` |
| IW | w03 plain port, w08 `[W-1:0]`, w14 package width (controls) | EQUAL | EQUAL | |
| IW | w09 / w10 module-item net / variable initializer, w11 elaborated child-port actual | NE | NE, unchanged | golden folds the BASE leaves in the name (`[1 * 16+:16]`), ours keeps `HALF_WIDTH`: a separate face |
| IW | w16 width an operation `[0+:HALF_WIDTH-1]` | NE | NE (18 lines, the width leaf now named through the path) | golden spaces the operator in the select name (`HALF_WIDTH - 1`), ours does not |
| UO | u04 untyped formal with an unsized default, u07 `int` decimal hop, u08 unsized binary hop | NE | NE (u04 closer: 95 -> 71 lines) | u04/u07: the definition view's formal ref_typespec; u08: binary is not this law |
| UO | x01 two root files, the scr1 chain (`--single-unit`) | NE | EQUAL | multi-file |
| XU | y01-y04 the same parameter also read in `assign o = M` | STRICT / NE | STRICT / NE, closer | golden's folded read of M (the shared clone) carries A's typespec too; ours keeps M's. Not in scr1 |
| XU | x02 two root files (`--single-unit`) | STRICT | STRICT | the same folded-read residue |
| RF | f01-f04 function-local fill under an overridden N; f05 | EQUAL (dumps differ in the unreachable tail); f05 NE | unchanged | rggen's next face does not reproduce here |

## Switches

`R11U552_OFF=1` on the pass-552 binary gives databases byte-identical (md5) to pristine e82c87d50 on IW w02, w15, UO u01, u11, XU y06, y07.

## Boundary (pass 552 at e82c87d50 vs the e82c87d50 control, /tmp/int553)

| set | rows | moved |
|---|---|---|
| probe: 300 random (seed 552) + 106 predicted (every case with a dotted indexed part select whose width is a name, every case with a typed parameter initialised by an unsized hex literal) | 406 | 2 conversions, 0 regressions: r11u256repro/cases/M/m07_ips_param_bounds and v11u264repro/cases/VG/vg06_gen_localparam_mix, STRICT_NOTEQUAL fullname -> EQUAL (predicted shape: the width reference named through the path) |
| Surelog suite, every row (fenced rows excluded), both modes | 1758 | 2 conversions (Scr1SvTests default and testflags CMP_NOTEQUAL -> CMP_EQUAL), 0 regressions |
| uhdm2rtlil, 60 random CMP_EQUAL rows, both modes | 120 | 0 |
| sv-tests, 40 random + the 2 targets | 42 | 1 conversion (generated/scr1/scr1 DIFFERENT -> EQUAL), 0 regressions |

Predicted movers by name before measuring: scr1 (sv-tests), Scr1SvTests (both modes), rggen and Rggen with no status change. Observed: those, plus the two probe conversions above.

Runners (scratch): `grid.sh <case> top` = `surelog -parse -nobuiltin -nocache --top-module top dut.sv` vs `slang-uhdm dut.sv --nobuiltin --top top`; `xgrid.sh` the two-file form with `-I<case>` and `--single-unit`; each then uhdm-cmp and uhdm-strictcmp.
