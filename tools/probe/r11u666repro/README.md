# r11u666: labelled statements, implicit `var` locals, the member leak's actual, and three binding and location rules (eight targets, seven laws)

Base `8ad517f19` (branch `dev/slang-v12.2-surelog-v1.96-uhdm-v1.96-uhdm2rtlil-v0.71.4`). Implementer, slot F.
No independent verifier has run yet (the campaign's verifier follows).
Direction everywhere: `<` / A = golden (Surelog), `>` / B = ours.

## 1. Table by cause (each row's own command line, both modes)

On the base every target exits 0. Six read CMP_FAIL in both modes. PkgParamAsFunctionArg reads
STRICT_NOTEQUAL file and ArrayExprFuncArg reads STRICT_NOTEQUAL line.

| test (corpus) | distance | cause (both modes the same) | law | after (d / t) |
|---|---|---|---|---|
| yosys_issue_538_labeled_statements (u) | 9 | `lbl2: if ...` is wrapped in a named_begin; golden names the if_else itself, spans it from the label, and writes its condition under the enclosing scope | labelNamesAtomicStmt666 | EQUAL / EQUAL |
| var_decl_in_block (u) | 6 | `var [7:0] x;` / `var signed [8:0] z;` block locals: the ref_typespec location is missing (golden: the implicit type's dims), and vpiSigned is missing | varImplicitTypeLocal666 | EQUAL / EQUAL |
| func_struct_return (u) | 4 | the leaked member value of `p.opcode = a` is the body's `a`; golden: the continuous assignment's actual `op` | memberLeakFormalIsActual666 | EQUAL / EQUAL |
| func_struct_local_return_comb (u) | 1 | (1) a package function's leak is also stamped on the allPackages listing; golden stamps the elaborated listing only. (2) `nbytes(c)` in the evaluated body stamps the formal `c`; golden leaves it bare | leakPkgTopListingOnly666, evalBodyFormalArgBare666 | EQUAL / EQUAL |
| ImportedFunctionCallAsInstantiatedModulePortValueInsideGenFor (u) | 4 | the definition view's port actual `the_function_name(some_wire)` inside a generate-for has no vpiFunction; golden binds the imported package function (pass 636's residue f45) | defGenPortCallPkgLastResort666 | EQUAL / EQUAL |
| PkgParamAsFunctionArg (u) | 3, strict | the bit-select fold `get_first(pkg::P)` is unlocated (0:0-0:1, pass 144's rule measured at an earlier pin); golden 14:25-14:26 | pkgParamBitSelFoldLoc666 | EQUAL / EQUAL |
| void_func_call_in_case_arm (u) | 5 | (1) the named output actual `EmitAlu(.opInfo(intOp), ...)` in a `$unit` function is unbound; golden binds the struct_var. (2) The element typespec of `output OpInfo [1:0]` points at the typedef's declaration (7:11); golden points at the reference (22:40), and ours writes an extra unparented packed_array_typespec | none (two causes, each its own road) | open |
| ArrayExprFuncArg (s) | 0, strict | `localparam int unsigned MAX_VADDR = MAX_VADDR_CNT(VADDR, CNT)`: golden types the folded constant with the function's return int (§ typedParamFoldTs519's rule); the evaluation replay does not run a call with an unpacked-array actual (trace: `keys 3 stamped 3 folds 0`), so 519 abstains | none (the replay's array arguments: an interpreter extension) | open |

The object checks on the six converted rows, both modes: idnew finds no key above both golden
and the base. No row has more unreached objects than on the base. The parent comparator exits
0. Its only reading is the import_typespec parent, which the base shows too (golden keeps one
unparented import_typespec shared by both views).

## 2. The laws

All seven laws are under pass 666. `R11U666_OFF=1` switches them all off.

1. **§ labelNamesAtomicStmt666** (`R11U666_LABELSTMT_OFF`; src/StmtEmit.cpp, the labelled-block
   arm and the for/foreach arm; class `LblSpan666`; state `lblCondStmt666`/`lblCondPfx666`).
   - Surelog CompileStmt.cpp:1009-1025 handles a labelled statement whose compiled result is an
     atomic_stmt: it names the statement (`VpiName(label)`) and re-locates its start to the label
     (`populateCoreMembers(label, InvalidNodeId)`). The end stays.
   - slang makes a block of every labelled statement. The law emits the inner statement in the
     block's place, named and spanned from the label.
   - The keyword-anchored spans (while, repeat, forever, return, for) are measured from the
     keyword, not from the label.
   - The condition of a labelled if or case keeps the enclosing prefix.
   - A labelled increment or decrement is an operation, not an atomic_stmt: the label is dropped.
2. **§ varImplicitTypeLocal666** (`R11U666_VARIMPLICIT_OFF`; src/StmtEmit.cpp `varImplicitTs666`,
   the block-local site, and src/TaskFuncEmit.cpp, the subroutine-local site).
   - Surelog CompileStmt.cpp:1261-1345: a procedural `var` with an implicit type is a logic_var.
   - Its ref_typespec is located at the Data_type_or_implicit node: the signing and dims, or a
     zero-width span at the name.
   - vpiSigned is set when the type is signed.
3. **§ memberLeakFormalIsActual666** (`R11U666_LEAKACTUAL_OFF`; recorded at the member-leak site
   and the call-argument site in src/ExprEmit.cpp, applied by the post pass in
   src/UhdmExporter.cpp; state `memberLeak666`, `leakActual666`, `leakActualGen666`).
   - ExprEval::evalFunc binds each formal to reduceExpr(actual) (ExprEval.cpp:8412-8470). A
     body write `s.m = formal` therefore leaks the actual object onto the typespec_member.
   - That object is the actual of the last definition-view continuous assignment, or of the last
     elaborated generate-scope one.
   - The actual is a net or variable reference, a literal, or an operation that does not fold.
4. **§ leakPkgTopListingOnly666** (`R11U666_LEAKPKGDEF_OFF`; the member-leak site): a package
   function's leak stays off the allPackages definition listing.
5. **§ evalBodyFormalArgBare666** (`R11U666_EVALFORMALARG_OFF`; the call-argument site,
   `argCtxOk`):
   - In the evaluated package body (the elaborated listing), a call's actual that is a bare
     formal of that body is not stamped with the callee's formal typespec.
   - evalFunc stamps the formal's bound value instead.
6. **§ pkgParamBitSelFoldLoc666** (`R11U666_PKGPARAMBITSEL_OFF`; src/ModuleEmit.cpp, at
   § callFoldFormalBitSelLoc144's site): a qualified package parameter actual locates the fold at
   the actual's start, with a one-column end (reduceBitSelect, ExprEval.cpp:2383, :2474-2479).
7. **§ defGenPortCallPkgLastResort666** (`R11U666_DEFGENPORTCALL_OFF`; src/ModuleEmit.cpp, the
   definition-view generate-block port actual call):
   - The call binds the first package function of its name. This is getTaskFunc's last resort,
     CompileExpression.cpp:408.
   - It is the same rule as § defGenCallPkgLastResort514, applied on the port road.

The clauses and their pairs are in `CLAUSES`.

## 3. Grids (tools/probe/r11u666repro/cases residues; tests/probe/r11u666repro/cases equal)

Both modes were run with `prun.sh`. All 100 cases under tests/probe/r11u666repro/cases are
STRICT_EQUAL in both modes. Each case moves only under its own law's switch (switch-by-switch
runs).

| grid | law | cells | default: equal / residue | elab: equal / residue | axes (equal unless named) |
|---|---|---|---|---|---|
| L | labelNamesAtomicStmt666 | 42 | 41 / l24 (Surelog rejects) | 41 / l24 | l20 generate-for 3, l22 generate-if with the module twice, l21 twice, l41 an unsized condition literal |
| V | varImplicitTypeLocal666 | 17 | 14 / v05 v10 v18 | 14 / v05 v10 v18 | v12 generate-for 3, v14 twice |
| M | memberLeakFormalIsActual666, leakPkgTopListingOnly666, evalBodyFormalArgBare666 | 34 | 30 / m14 m24 m28 m31 | 30 / the same | m25 generate-for 3 (the last iteration), m26 generate-if, m27 twice and in a generate block, m11 m30 import, m10 sized literal, m29 unsized integer; m28 `'1` is a residue |
| P | pkgParamBitSelFoldLoc666 | 14 | 6 / p02 p04 p06 p07 p08 p11 p12 p14 | 6 / the same | p13 twice; p11 generate-for 3 and p12 generate-if are residues (another road); p08 unsized is a residue (decompile) |
| G | defGenPortCallPkgLastResort666 | 9 | 9 / - | 9 / - | g02 g06 generate-for 3, g01 generate-if, g05 twice, g06 header import, g08 explicit import |

Object checks on every cell, both modes:
- idnew: no key above both golden and the base, except in three elab-mode cells (l20, l22 and
  v12). There, the generate-scope `always` subtree that golden does not list on the base (a
  base surplus, all unreached) is reshaped by the law. The object counts stay at or below the
  base's (l20 198 against 205, l22 180 against 184, v12 218 against 218), and the unreached
  counts are lower or equal.
- unreach: never above the base.
- Parent comparator: exit 0 on the L and V cells. On M and G cells the one reading is the
  base's import_typespec parent (m05, equal on the base, reads the same).

## 4. Residues by cause

1. void_func_call_in_case_arm d/t:
   - a named output actual of a `$unit` function call left unbound;
   - the element typespec's location in an `output T [1:0]` formal, plus an extra unparented
     packed_array_typespec.
2. ArrayExprFuncArg d/t: the evaluation replay does not fold a call with an unpacked-array actual
   (the call that would carry § typedParamFoldTs519's return typespec).
3. A parameter actual of an evaluated call: golden's member keeps the module's parameter object
   (M m24).
4. A call right side of a leaked member write (M m14). A literal argument in an evaluated body:
   golden folds the call (M m31).
5. An unbased unsized actual: golden adjusts the call's literal in place to the formal's width
   (M m28; the member already points at it).
6. Package-parameter bit-select folds:
   - in a generate block, or behind a wildcard import (P p04 p11 p12);
   - with an `int` parameter, or an unsized initializer (P p14 p08).
   Module localparam actuals are not folded by golden at all (P p02 p07).
7. A module-level `var` (V v05 v10). An unpacked-dims procedural `var` (V v18).
8. The import_typespec: golden keeps one unparented object shared by both views; ours writes
   one per view, parented. This is visible only to the parent comparator, and on the base too.

## 5. Gate (prediction written before the run)

Predicted movers:
- uhdm2rtlil, both modes: yosys_issue_538_labeled_statements, var_decl_in_block,
  func_struct_return, func_struct_local_return_comb,
  ImportedFunctionCallAsInstantiatedModulePortValueInsideGenFor, PkgParamAsFunctionArg.
  That is 12 conversions.
- Surelog: none of the targets. Other rows with a labelled atomic statement, an implicit-type
  procedural `var`, or a struct-member leak from a formal may convert too.
- probe: the 100 cases of tests/probe/r11u666repro.
- Expected regressions: none.

### Measured (the frozen final binary; `tests/sweep.sh --corpus "probe surelog uhdm2rtlil"`, exit 0)

- probe: `regressions=0 conversions=7 changes=0 only-fresh=100 only-committed=0`.
  - The 100 fresh cases are EQUAL.
  - The 7 conversions are bit-select folds over a qualified package parameter, the
    § pkgParamBitSelFoldLoc666 rule. Pass 144's rule (0:0-0:1) was measured at an earlier pin;
    these rows were open at this pin:
    - r11u144repro/grid/pf/a and pf/e;
    - r11u149verify/cases/pf/n04_concat_param_repl;
    - r11u546repro/cases/P/p01_whole_rhs, p06_child, p12_pkg_func_call;
    - v11u144repro/brk/pf/x3.
  - These were not named in the prediction.
- surelog: `regressions=0 conversions=0`.
- uhdm2rtlil: `regressions=0 conversions=12`. These are the 12 predicted, the six targets in
  both modes.
- Switch-off: `R11U666_OFF=1` gives the base binary's bytes on all 49,206 dut.sv of tests/probe,
  and on the 116 cases of this pass, in both modes.

### Content scan (our databases against the control sweep of the base)

`content moved: 166`:
- 100 are ONLY_SWEEP: the new cases.
- 55 are NOT_EQUAL and 11 STRICT_NOTEQUAL. Each moved row was read against golden.
  - probe: the 7 conversions above.
  - uhdm2rtlil: the 12 target conversions.
  - uhdm2rtlil const_func_case_chain d/t, open: § evalBodyFormalArgBare666 fires 3 times in
    get_conv_lane_formats. It removes the 3 surplus ref_typespecs under ref_obj cfg, lane_no and
    width. Keys to golden go from 67 to 64; idnew new=0; unreached 37 to 37. The row stays
    CMP_FAIL on other causes. This is a move toward golden.
  - The other rows were run again with the base binary on each row's own command line, from the
    row's directory. Ours then equals the base's bytes, so these moves are checkout-path noise
    (the control sweep ran in another checkout), not law moves:
    - the 18 ibex and prim_lfsr_perm rows, d/t;
    - the UVM rows ApbSlave, MiniAmiq, Scoreboard, SeqDriver and SimpleUVM.
