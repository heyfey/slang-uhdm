# r11u532repro: the last two open v1.88 sv-tests rows (implementer pass 532)

Base d56b7638f (v1.88 matrix; passes 494 to 531 landed; first measured on
65303aebf, rebased twice). Direction in every diff: LHS / `-` / golden =
Surelog v1.88; RHS / `+` = ours. No independent verifier has run on this pass
yet.

## Verdict

sv-tests generated/rggen/rggen and generated/scr1/scr1 stay DIFFERENT, each
one to three layers further on (rows table below). Five switched laws, 18 grid
cases moved into the gate (tests/probe/r11u532repro, EQUAL 18 of 18 on the
patched binary by `check_probe.py --filter '^r11u532repro/'`; pristine
d56b7638f EQUAL 3, NOT_EQUAL 15). Boundary against the d56b7638f control
(/tmp/int530): 0 status moves (table below).

## Laws

| law | switch | Surelog v1.88 source | rule | abstains |
|---|---|---|---|---|
| § unrefIfaceDefaultConn532 (UhdmExporter.cpp, extends § unrefIfacePortedDefListed527) | R11U532_IFACEDEFCONN_OFF | UhdmWriter.cpp:5181-5245 (every parsed module in allModules, the pass-527 citation); the def-view reads of an interface port bind the interface's members | the default instance of an UNREFERENCED interface-ported module is connected the way slang connects a top-level one under `--allow-toplevel-iface-ports` (`InstanceSymbol::connectDefaultIfacePorts`, the compilation flag set only while the connections resolve): `p.v` binds the interface member, so § unrefIfacePortedDefListed527's abstain-invalid no longer fires and the definition is listed | a port's interface with an interface port of its own (Tnoc `tnoc_flit_if(tnoc_types types)`: slang resolves the nested connection from an unparented default instance and crashes, SLANG_REJECT rc=-11 measured before the guard; TI i13); a generic `interface` port (no definition to instantiate: TI i03) |
| § unrefIfaceArrPortNoIfaceArray532 (UhdmExporter.cpp, the post-pass of § unrefIfacePortedDefListed527) | R11U532_UNREFIFARR_OFF | NetlistElaboration.cpp:3005-3020 mints the interface_array of an array interface port in an instance's netlist; UhdmWriter.cpp:4548-4556 hands it to the module | a module no instance reaches has no netlist: its def view lists no interface_array for an array interface port (`rggen_register_if.host register_if[REGISTERS]`); the port's array_typespec stays | a module some instance reaches (golden apb_adapter keeps it) |
| § unitXFileMisevalRetired532 (ParamEmit.cpp srlgMisevalSyntax, extends § unitXFileBoundResolves527) | R11U532_XFILEMISEVAL_OFF | CompileExpression.cpp:3774-3797 (Reduce::Yes lookup ends with every other file's param_assigns, clone_tree of the Rhs :3792) | a `$unit` parameter of another root file no longer dangles in a generate condition or an elaborated parameter value (retires the cross-root arm of § genIfUnitMisevalFalse / § elabUnitMisevalNoFold): scr1_pipe_csr.sv:692 elaborates `mtvec_base_rw` as golden | the Rhs substituteAssignedValue refuses (CompileExpression.cpp:84-106: a concatenation or assignment pattern); never-valued parameters (unitParamNoValue) keep their arm |
| § unitParamBoundElabRhsForm532 (UhdmExporter.cpp, extends § unitParamBoundElab527) | R11U532_UBRHSFORM_OFF | CompileExpression.cpp:3792 clone_tree(param_ass->Rhs()) | the elaborated bound that is a bare `$unit` parameter takes the Rhs as written to the `$unit` param_assign: value, size, const type, decompile (scr1_dm.sv:270 `[SCR1_DBG_COMMAND_TYPE_WDTH:0]` with `= 5'd31 - 5'd24`: INT:7 size 32 with the Rhs's int_typespec, ours UINT:7 size 64); a sized-literal Rhs of an untyped parameter keeps its ref_typespec with no actual (UR r03 `3'd7`: DEC:7 size 3) | the two values denote different integers; a non-integer value form |
| § castOvSimpleValue532 (ParamEmit.cpp, the override-actual fold) | R11U532_CASTOV_OFF | templates/ExprEval.cpp:4802-4826 (UHDM): `~` masks to its operand constant's size, every other operator works on 64-bit values | an explicit cast override actual (`32'(~M + 1'b1)`, `int'(7+1)`, `unsigned'(9)`) folds like an arithmetic actual: UINT at the default literal's width (adjustSize), where the fallback wrote INT size -1; the value is the cast operand reduced UHDM's way (CO o01 `~M` of a 16-bit M: UINT:16, not slang's 'hffff0010; o08 `A + 8'h01` UINT:256; o09 `-A` UINT:4294967293) | an operand shape the evaluator does not model keeps slang's value |

`R11U532_OFF=1` gives dumps identical to pristine d56b7638f on CO o01, UR r01,
r11u527repro UE u03, TI i01, r11u527repro TM t03. No per-pass state.

## Target rows (pristine vs pass 532)

| row | pristine | pass 532 | last first difference (golden vs ours) |
|---|---|---|---|
| generated/rggen/rggen | DIFFERENT (allModules 20 vs 17) | DIFFERENT | allModules 20 vs 20; rggen_avalon_adapter, rggen_avalon_bridge, rggen_native_adapter def views identical to golden. Next: rggen_bit_field_counter.sv:76-77, the function-local `localparam int UP_VALUE_WIDTH = rggen_clip_width(...)` of `calc_count_next_simple`: golden scopes the two parameters under a `begin` at 77:5-77:82 (parameter span 76:21-76:79, unsigned), ours lists them on the function (span 76:21-76:35, vpiSigned) and the begin at 80:5 |
| generated/scr1/scr1 | DIFFERENT (scr1_pipe_csr.sv:694, `mtvec_base_rw` vs `mtvec_base_ro_rw`) | DIFFERENT | closed: the generate choice (§ unitXFileMisevalRetired532), scr1_dm.sv:270 bound form (§ unitParamBoundElabRhsForm532), scr1_top_axi.sv:367 i_tcm `SCR1_TCM_SIZE` override (§ castOvSimpleValue532). Next: scr1_tcm.sv:107 `.addra(imem_addr[$clog2(SCR1_TCM_SIZE)-1:2])` in i_tcm: golden substitutes the parameter by the clone of i_tcm's param_assign Rhs (constant UINT:65536 size 32, 107:32-107:45, ref_typespec onto the default's int_typespec), ours keeps ref_obj SCR1_TCM_SIZE |

The decision the brief asked for: slang and Surelog v1.88 evaluate the scr1
condition the same way (26 == 26); the difference was the exporter's v1.87
model (§ genIfUnitMisevalFalse's cross-root arm), so the row stays in scope.

## Grid (pristine d56b7638f / pass 532; EQUAL = uhdm-cmp and uhdm-strictcmp equal)

| grid | cases | pristine | pass 532 | where |
|---|---|---|---|---|
| CO cast override actual | o01-o05, o07-o10 | NOT_EQUAL | EQUAL | tests/probe |
| CO | o06 typed `int` parameter (control) | EQUAL | EQUAL | tests/probe |
| UR elaborated `$unit` bound, Rhs form | r01-r03, r05, r07, r08 | NOT_EQUAL | EQUAL | tests/probe |
| UR | r04 typed, r06 top-level (controls) | EQUAL | EQUAL | tests/probe |
| TI `--top top`, unreferenced interface-ported module | i01, i02, i04, i05, i06, i09, i10, i11 | NOT_EQUAL | EQUAL | here (the probe stage runs no `--top`) |
| TI | i12 no reads (control) | EQUAL | EQUAL | here |
| TI | i03 generic `interface p` | NOT_EQUAL | NOT_EQUAL (no definition to connect; abstains, pristine bytes) | here |
| TI | i07 child connected through the port | NOT_EQUAL | NOT_EQUAL, closer (187 -> 30 dump lines): the child's def view reached through the default body lists no port (pass 527's TM t04 residue) | here |
| TI | i08 modport `import` task | NOT_EQUAL | NOT_EQUAL, closer (50 -> 11): golden port low_conn actual logic_net and interface_typespec (bi), ours the modport typespec (m) | here |
| TI | i13 interface with an interface port | NOT_EQUAL | NOT_EQUAL (abstain-nested, pristine bytes) | here |
| XG two root files, `$unit` parameter in a generate condition | g03 the scr1 chain | NOT_EQUAL | NOT_EQUAL, closer (42 -> 14): the generate choice now golden's | here |
| XG | g01, g02, g04-g06, g09, g10 | NOT_EQUAL | NOT_EQUAL, unchanged: the def-view condition ref_obj of a `$unit` parameter carries vpiActual parameter in golden, none in ours (also the one-file control g10; not this law) | here |
| XG | g07, g08 | EQUAL | EQUAL | here |
| r11u527repro TM t03, UE u03 | pass 527 residues | NOT_EQUAL | EQUAL | tools/probe (pass 527's) |

Runners (scratch): `tgrid.sh` = `surelog -parse -nobuiltin -nocache
--top-module top dut.sv` vs `slang-uhdm dut.sv --nobuiltin --top top`;
`xgrid.sh` = `surelog -parse -nobuiltin -nocache -I<case> a.sv b.sv` vs
`slang-uhdm -I<case> a.sv b.sv --single-unit --nobuiltin`; `cgrid.sh` the
same without `--top`; each then uhdm-cmp and uhdm-strictcmp.

## Boundary (patched d56b7638f vs the d56b7638f control rows)

| set | rows | moved |
|---|---|---|
| probe: 300 random (seed 532) + every r11u527repro / v11u527repro case + 82 cases with a cast-shaped override actual (predicted movers of § castOvSimpleValue532) | 440 | 0 (EQUAL 413, STRICT_NOTEQUAL 17, NOT_EQUAL 10, as control) |
| Surelog suite, every test run with `-top` (22, incl. Rggen, Scr1SvTests, Tnoc), both modes | 44 | 0 (Tnoc read SLANG_REJECT rc=-11 before the abstain-nested guard) |
| uhdm2rtlil, every test with a top (61), both modes | 122 | 0 |
| sv-tests: 40 random (seed 5321) + the 2 targets | 42 | 0 |

Predicted movers by name: rggen and scr1 (sv-tests), Rggen and Scr1SvTests
(Surelog suite), none with a status change; observed: all four DIFFERENT /
CMP_NOTEQUAL on both binaries (the two sv-tests rows' first differences moved
as in the rows table; the two suite rows' bytes were not compared).
