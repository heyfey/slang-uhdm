# v11u536 — verification of pass 536 (r11u536)

Verifier of tools/probe/r11u536repro/README.md. Measured first on 9e7fd8fa6,
then rebased onto **fd1081876** (pass 537 landed; the patch applied 3-way,
tests/LAWS.md regenerated) and re-measured there. The delivered patch is
`git diff fd1081876`. Direction: golden = Surelog v1.88 (`-`), ours = slang-uhdm (`+`).

## Verdict: ACCEPT-WITH-FIX

Every number the implementer claimed for the grid reproduced on our own
binaries. The full probe stage found one break: a pristine-right row that the
patch made wrong. Three of the claimed rules are also wrong or overreach on
cases the implementer did not try. Each of the four is fixed under its own
`fixOn(536, ...)` switch, and `R11V536_OFF` drops all four:

| switch | what broke | fix |
|---|---|---|
| R11V536_BITSELIDX_OFF | § connClog2ArgParamClone536 claimed "a bit select's index", but no case measured it. Golden folds the whole bit-select index to a 64-bit UINT, with `$clog2` alone (VC c02 `x[$clog2(SZ)]` UINT:4, c14 on an unpacked element) and inside an operation (c20 `x[$clog2(SZ)+1]` UINT:5, c23 a cast override). The law cloned the argument there, which moved ours further from golden (13 -> 25 and 26 -> 38 dump lines). | the law skips a bit_select index. These cells now match pristine byte for byte (they stay NE: the fold is a residue) |
| R11V536_GENSCOPE_OFF | **break** found in the full probe stage: tests/probe/v11u424repro/cases/VS/vs03 went from STRICT_NOTEQUAL to NOT_EQUAL. The instance is inside a generate block (`if (1) begin : g m u(.d(di[$clog2(W):0])); end`). There the instantiating scope is the gen scope, whose netlist holds no param_assign for W, so golden keeps the ref_obj `W`. The law cloned the Rhs. | the law abstains when the instance's parent scope is not an instance body. vs03 is back to its control bytes. New controls VC c25_genif_op and c26_genfor_part are EQUAL on both binaries and byte-identical |
| R11V536_RANGEINT_OFF | § ansiFnBodyParamIsStatement536's range fold: "INT when a signed operand reaches it, else UINT". No measured case is UINT. Golden is INT for every operation: `N-1` with N `logic [7:0]` (v38 r1), with N `int unsigned` (r3), `$clog2(N)-1` (r5), `N+N` (r6), `N-8'd1` (r7), and `W-1` with W a package `int` parameter (v35). | an operation always folds to INT. r1, r3, r5 and v35 convert to EQUAL; r6 keeps a size residue |
| R11V536_TSNOPARENT_OFF | every typespec that a body parameter keeps has no vpiParent in golden (FL f01/f07/f09/f12/f20; VF v02, v21, v35, v37). Ours kept the parameter as parent except on a folded ranged type. The comparators do not see this field (f01 was EQUAL either way); the dumps differ. | the typespec's parent is cleared when it is the parameter |

## Crash root cause, confirmed in gdb

The pristine 9e7fd8fa6 sources were built RelWithDebInfo in a separate build
directory (SLANG_ASSERT is compiled out, as in Release). gdb was run on CR/k01_modport with `--top top`.
The binary takes SIGSEGV in `Scope::getCompilation (this=0x0)`, called from
`InstanceSymbol::resolvePortConnections` at InstanceSymbols.cpp:833 (`scope->getCompilation()` after
`SLANG_ASSERT(scope)`). The call path is `emitInterfaceDef` -> `emitContAssigns` ->
`ContinuousAssignSymbol::getAssignment` -> `Lookup::qualified` -> `lookupDownward` ->
`InterfacePortSymbol::getConnection` -> `getPortConnection`. The default
instance has no parent scope. Full trace: gdb_k01_bt.txt. This confirms the
implementer's reading.

The crash does **not** need `--top`. 10 of the VK cells and CR k07 crash
(rc 139) on pristine without `--top`. All of them write a database on the
patched binary.

## Attack grid (fd1081876: pristine / final; EQ = uhdm-cmp and strict equal, NE not, SN strict-not-equal, RCn exit code)

| group | cells | pristine -> final |
|---|---|---|
| CR (implementer, --top and plain) | 16 | RC139->NE 7, RC3->RC3 6, EQ->EQ 2, NE->NE 1 |
| FL, PC (implementer) | 34 | NE->EQ 27, EQ->EQ 2, NE->NE 5 (f11, p07-p09, p11: abstain, same bytes) |
| VK crash class: 1-3 interface ports, modport, generic `interface`, array port, parameterised, instantiated and uninstantiated, non-ANSI, forward reference, nested pass-down; --top and plain | 30 | RC139->NE 20, EQ->EQ 3, NE->NE 5, SURELOG_FAIL 2 (x06: Surelog writes no db) |
| VF localparam law: interface, program, package, class, genblock; real, struct, enum, unpacked, typed and untyped; read/unread; nested begin; casts; ranges; tasks | 42 | NE->EQ 22, EQ->EQ 2 (abstain controls v06, v33), NE->SN 2, NE->NE 16 |
| VC $clog2 law: part, indexed, bit selects, nested instances, literals, package, genloop, generate if/for, positional, output, concat, ternary, derived | 26 | NE->EQ 7, EQ->EQ 2 (c25, c26: generate-block abstain), NE->NE 17 |
| tests/probe/v11u424repro/cases/VS/vs03 (the break) | 1 | SN->SN, byte-identical to pristine |

No cell crashes on the final binary. No cell is pristine-right and final-wrong.
The case directories are listed below. tests/probe/v11u536repro/cases holds
the 35 that read EQUAL; tools/probe/v11u536repro/cases holds the other 48.

## Residues (wrong on both, closest first)

- VC c01, c21 indexed part-selects (`+:`/`-:`): the law does not walk indexed_part_select; golden shape unmeasured.
- VC c02, c14, c20, c23: bit-select index folds whole to a 64-bit UINT in golden (abstain, see fix).
- VC c03, c09, c10-c13, c16, c18: the first difference is the child parameter W overridden by `$clog2(..)` (golden UINT size 32, ours INT size -1), not this law. The cloned argument matches golden.
- VC c04 (literal), c05 (imported package parameter), c08 (genloop parent): unchanged bytes.
- VF v38 r2, r8: a bare parameter as packed bound. Golden has a clone of that parameter's Rhs (`8'd3` DEC with its typespec); ours has a folded 64-bit constant.
- VF v38 r6 `N+N` (N logic [7:0]): golden INT of size 8, ours size 64.
- VF v02, v34: a function or task in an interface. Golden mints the implicit wire in the interface instance (`work@top.i.A`); ours mints none.
- VF v05, v42: a package function. Golden mints the implicit wire `work@top.M` in the calling module.
- VF v18: a module net of the same name exists. Golden binds that net (2:15); ours mints a second wire.
- VF v03 program: golden lists `work@prg.K` as a program parameter.
- VF v07 empty paren `f()`: the cont_assign Rhs is the folded call in golden (SN on type).
- VF v14 unpacked localparam, v15 constant function used in a parameter, v16 generate block, v21 two packed dimensions (not folded), v37 override value, v43 signed `byte`, v44 type parameter.
- VF v04, FL f11 class methods: abstain (same bytes).
- VK (and CR): an interface port read through an unconnected port. Golden has a hier_path of unbound ref_objs; ours has none. x09 under --top and x10, x13 differ for reasons unrelated to the law.

## Switch-off identity

- Grid at fd1081876 (149 cells), `R11U536_OFF=1`: byte-identical to pristine on all 122 cells that do not crash on pristine. The 27 pristine-crash cells write a database either way (the crash fix has no switch).
- At 9e7fd8fa6, the grid (146 cells) plus 20 random probe cases, run with every switch alone: no variant crashes. `R11U536_OFF` matches pristine on 139 of 139 cells that do not crash. The 20 probe cases are byte-identical to pristine under every variant. Each switch, when off, changes these numbers of cells against the full fix: FNBODYPARAM 53, TASKPARAMTS 6, RANGENETSHARE 3, STMTPARAMCAST 4, STMTPARAMRANGE 12, CLOG2ARGPARAM 22, R11V536_OFF 48, BITSELIDX 4, RANGEINT 6, TSNOPARENT 39.
- uhdm2rtlil, 20 random tests in both modes (40 rows, 38 databases), the same work directory, old output deleted first: `R11U536_OFF=1` and the full fix are both byte-identical to pristine. 0 rows moved against control.

## Gate (final binary at fd1081876 against the control rows of fd1081876, /tmp/int537)

Final binary at fd1081876: 4e7cde4a. Pristine fd1081876: /tmp/pris_fd1081876.bin, d2bc87f2.
Control rows: the master's integration sweep of fd1081876, /tmp/int537.
A break is any rc or status change on a row that was not CMP_NOTEQUAL, DIFFERENT or NOT_EQUAL.

| stage | rows | moved vs control | breaks | notes |
|---|---|---|---|---|
| probe (full, tests/probe incl. the new cases) | 35556 | 0 | 0 | 64 new cases (29 r11u536 + 35 v11u536), all EQUAL. EQUAL 32515, STRICT_NOTEQUAL 2135, NOT_EQUAL 906. The first full run, before R11V536_GENSCOPE_OFF existed, moved v11u424repro/cases/VS/vs03 from STRICT_NOTEQUAL to NOT_EQUAL |
| uhdm2rtlil, whole corpus, both modes | 3066 | 2 | 0 | conversions: func_local_localparam_inlined default and testflags, CMP_NOTEQUAL -> CMP_EQUAL (strict equal) |
| Surelog suite minus the 4 fenced tests, both modes | 1758 | 0 | 0 | the 8 fenced rows were not run |
| sv-tests, all | 2346 | 1 | 0 | generated/rsd/rsd.sv SURELOG_CRASH -> TIMEOUT, the Surelog side under load. Rerun alone it reads SURELOG_CRASH on both the final and the pristine binary. rggen, scr1 and tnoc stay DIFFERENT, as in control. EQUAL 1936 |
| downstream (uhdm2rtlil plugin), all | 1533 | 1 | 0 | func_local_localparam_inlined EQUIVALENT -> IDENTICAL (improvement). IDENTICAL 1369 |

Promotion candidates (for the master; results/*.csv are not edited here):
the uhdm2rtlil rows func_local_localparam_inlined (default, testflags) and
the downstream row func_local_localparam_inlined.

## Case index (evidence under tools/probe/v11u536repro/cases)

| law | cases |
|---|---|
| § ansiFnBodyParamIsStatement536 | v02_iface_fn v03_program_fn v04_class_static v05_pkg_logic v07_empty_paren v14_unpacked v15_const_fn v16_genblk v18_shadow_net v21_multidim v34_task_in_iface v37_two_inst_override v38_r2_logic_bare v38_r6_logic_plus_logic v38_r8_bare_int v42_two_modules_pkgfn v43_signed_typed v44_param_type_ref |
| § connClog2ArgParamClone536 | c01_indexed_up c02_bitsel c03_nested_three c04_literal c05_pkg_import c08_genloop c09_int_param c10_derived c11_output c12_positional c13_shadow c14_unpacked_elem c16_top_level c18_string_param c20_bitsel_op c21_indexed_down_op c23_cast_ov_bitsel_op |
| § uninstIfacePortedRootParent536 | x01_two_ports x02b_three_ports x03_array_port x05_inst_and_uninst x06_generic_nonansi x07_always_fn x08_pass_down x10_typedef_port x11_forward x12_mixed_ports x13_mod_reads_iface x14_nonansi_modport x15_param_port_type |
