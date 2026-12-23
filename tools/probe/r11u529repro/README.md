# r11u529 — downstream residues of pass 526: typedef-named locals, unpacked-array overrides, unsized based literals

Implementer pass; no independent verifier has run yet. Base c9d570ba6 (passes
494-526 and 525 landed). Target: the 36 downstream rows pass 526 left
DIVERGENT / STATUS_DIFF / EQUIVALENT (tools/probe/r11u526repro/census.md, one
responsible object each). Direction in every note: golden = Surelog v1.88
(`-`), ours = slang-uhdm (`+`).

Six laws in four clusters, all switched (`R11U529_OFF` drops the pass). Four
target rows move to IDENTICAL; no measured row moves away.

## Laws

| law | switch | site | Surelog | rule |
|---|---|---|---|---|
| § tdArrLocalBareVar529 | R11U529_TDARRBARE_OFF | src/TaskFuncEmit.cpp (subroutine-body fixed-size local arm, `tdArrUseCopy529`), src/StmtEmit.cpp (begin-block local) | CompileStmt.cpp:1216 (the array_var wrapper only `if (unpackedDimensions)`), CompileType.cpp:220-235 and :246 (getSimpleVarFromTypespec, typedef arm: a bare array_var, its ref bound to the resolved typespec) | a subroutine or block local written as the NAME of an unpacked-array typedef with no declarator dimension (`perm_t p;`) is ONE bare array_var: name, full name, the lifetime flag on the array_var itself (it is compileVariable's result), no vpiArrayType, vpiRange, vpiReg or element listing. Its reference binds the typedef's per-reference COPY (clone of the listing object: bare name, vpiTypedefAlias back to the listing object, ranges and element copied with root-named references `perm_t.W` / `perm_t`, vpiInstance kept only for a package home). A scoped written name (`pk::nib_t n;`) binds the listing object; a named-typedef element (`typedef b_t pair_t [2];`, the rule of `unpackedArrayTypedefCopies`) is a `ref_var` over the listing object. Ours wrapped every such local like a declarator array over an anonymous array_typespec and listed the element twice. A declarator dimension (`nib_t n [2];`), an importer's copy and a class method abstain. `copyArrayTypedefTs` was tried for the copy and read CMP_FAIL on t05 (it shares the range bound operation and drops the element's package vpiInstance); the copy is UHDM's clone_tree of the listing object. |
| § tdArrInstSigByDecl529 | R11U529_TDARRINST_OFF | src/ModuleEmit.cpp (instance signal arm "a signal declared straight from an unpacked-array typedef") | one module compile, every instance elaborated from it (ElaborationStep.cpp:2022 typespec arm, the rule the arm already transcribes) | an instance body whose own TypeAlias has no listing object (a parameterized or second instance: slang mints a TypeAlias per body) finds it by the typedef's declaration syntax, so `mask_t Mask;` is the bare array_var in every instance; ours fell to emitArrayVar's declarator wrapper (vpiSize, vpiRandType, vpiArrayType, element vpiReg) there. |
| § ovUnpackedArrActualTree529 | R11U529_OVARRACT_OFF | src/ParamEmit.cpp (emitParameters, the generic Rhs tail and the Rhs operation typespec stamp) | NetlistElaboration.cpp:453-475 (`elab_parameters_`: an override that is no scalar is compiled from the instantiation's own node in the parent, `compileExpression(pmod, tpm->getNodeId(), ...)`) | the elaborated param_assign of an UNPACKED-array parameter overridden by an assignment pattern (`#(.P('{11, 12}))`) is the override's tree at the instantiation, its operands at their digits; ours wrote the declaration default `'{0, 3}` (the plugin read `o.P[0]` as 0). Its operation carries no typespec over a `[N]` or ascending dimension (h02, h09) and keeps the parameter's array typespec over a descending one (`[1:0]`, h06, h07). A parameter-name override (h05) and packed arrays abstain. |
| § caUnsizedBasedLitLhsWidth529 | R11U529_UNSZLHSW_OFF | src/ModuleEmit.cpp (emitContAssigns, the shared-literal Rhs) | UhdmWriter.cpp:2262-2283 (reduce leg: clone the cell, `adjustSize(tps, ..., uniquify)`, `res->VpiParent(assign)`), CompileHelper.cpp:4398 (size = Bits(Lhs typespec) unless decimal) and :4613 (HEX / OCT last arm `c->VpiSize(size)` on the object itself), :4590-4611 (BIN `orig_size == -1` tail) | an unsized based literal (`'h5`, `'h80000000`, `'b1010`, `'o17`, `'sh80000000`) as the whole Rhs of a module cont_assign onto a whole-name integral Lhs: the definition's shared constant takes the Lhs width in both views and is parented at the elaborated cell. Ours kept size -1 (the plugin sign-extended bit 31: yosys_issue_6346). A decimal literal, x/z digits, an unbased fill, a binary literal worth 1 (the existing clone arm) and a select Lhs abstain. |
| § ndaUnsizedBasedLitNetWidth529 | R11U529_UNSZLHSW_OFF | src/ModuleEmit.cpp (emitContAssigns, net-declaration assignment) | the same reduce leg and adjustSize arms | `wire [39:0] n = 'h80000000;`, `wire signed [39:0] ww = 'sh80000000;`: the hex / octal unsized literal keeps its own encoding (HEX, decompile as written) at the net's width; ours kept size -1 and re-encoded a signed one as the 32-bit negative INT. |
| § unszSignedLitCmpZeroExt529 | R11U529_UNSZCMP_OFF | src/ExprEmit.cpp (tryFoldConst) | UHDM templates/ExprEval.cpp:1788-1810 (reduceExpr compares `get_uvalue` of both operands as int64_t) | a comparison folded in a cont_assign reads an unsized SIGNED based literal (hex/oct/bin, value negative at 32 bits) as its digits' unsigned value: `('shFFFFFFFF == -1)` and `('shFFFFFFFF < 0)` fold to 0 (slang and the LRM: 1). A sized or decimal literal and a parameter context abstain. |

Per-pass state: `tdArrBareLocals529()` in src/law/LawState.h (the bare array_vars, so § subroutineLifetimeLocal494 writes the lifetime flag on the array_var).

## Targets (downstream, the 36 rows of pass 526's census, at c9d570ba6)

| test | control c9d570ba6 | this pass | object |
|---|---|---|---|
| func_local_typedef_unpacked_array | DIVERGENT | IDENTICAL | § tdArrLocalBareVar529 (uhdm2rtlil row CMP_NOTEQUAL -> STRICT_NOTEQUAL `differ:line`, an int_typespec span) |
| net_whole_assign_genscope_inst | DIVERGENT | IDENTICAL | § tdArrLocalBareVar529, § tdArrInstSigByDecl529 (row stays CMP_NOTEQUAL on other objects) |
| hier_child_param_read | DIVERGENT | IDENTICAL | § ovUnpackedArrActualTree529 (row CMP_EQUAL strict-equal) |
| yosys_issue_6346_unsized_literal_bit31 | DIVERGENT | IDENTICAL | § caUnsizedBasedLitLhsWidth529, § ndaUnsizedBasedLitNetWidth529, § unszSignedLitCmpZeroExt529 (row CMP_EQUAL strict-equal) |
| the other 32 | unchanged | unchanged | residues, objects as in tools/probe/r11u526repro/census.md |

## Grid (pristine c9d570ba6 / this pass; DD dump-diff lines, CMP uhdm-cmp, S strict, then the downstream verdict of the plugin)

| case | pristine | this pass | home |
|---|---|---|---|
| HP/h01 |DD73 CMP! S! DIVERGENT |DM CMP= S= IDENTICAL | tests/probe/r11u529repro/cases/HP/h01 |
| HP/h02 |DD73 CMP! S! EQUIVALENT |DM CMP= S= IDENTICAL | tests/probe/r11u529repro/cases/HP/h02 |
| HP/h03 |DM CMP= S= IDENTICAL |DM CMP= S= IDENTICAL | tests/probe/r11u529repro/cases/HP/h03 |
| HP/h04 |DD73 CMP! S! EQUIVALENT |DM CMP= S= IDENTICAL | tests/probe/r11u529repro/cases/HP/h04 |
| HP/h05 |DD92 CMP! S! EQUIVALENT |DD92 CMP! S! EQUIVALENT | tools/probe/r11u529repro/cases/HP/h05 |
| HP/h06 |DD98 CMP! S! DIVERGENT |DD78 CMP= S! IDENTICAL | tools/probe/r11u529repro/cases/HP/h06 |
| HP/h07 |DD56 CMP! S! EQUIVALENT |DD36 CMP= S! IDENTICAL | tools/probe/r11u529repro/cases/HP/h07 |
| HP/h08 |DD115 CMP! S! DIVERGENT |DD44 CMP= S= IDENTICAL | tests/probe/r11u529repro/cases/HP/h08 |
| HP/h09 |DD80 CMP! S! EQUIVALENT |DM CMP= S= IDENTICAL | tests/probe/r11u529repro/cases/HP/h09 |
| TA/t01 |DD72 CMP! S! DIVERGENT |DM CMP= S= IDENTICAL | tests/probe/r11u529repro/cases/TA/t01 |
| TA/t02 |DD88 CMP! S! DIVERGENT |DD18 CMP= S= IDENTICAL | tests/probe/r11u529repro/cases/TA/t02 |
| TA/t03 |DD92 CMP! S! EQUIVALENT |DD4 CMP= S= IDENTICAL | tests/probe/r11u529repro/cases/TA/t03 |
| TA/t04 |DD92 CMP! S! EQUIVALENT |DD4 CMP= S= IDENTICAL | tests/probe/r11u529repro/cases/TA/t04 |
| TA/t05 |DD150 CMP! S! DIVERGENT |DM CMP= S= IDENTICAL | tests/probe/r11u529repro/cases/TA/t05 |
| TA/t06 |DD110 CMP! S! DIVERGENT |DD6 CMP= S= IDENTICAL | tests/probe/r11u529repro/cases/TA/t06 |
| TA/t07 |DD49 CMP! S! DIVERGENT |DM CMP= S= IDENTICAL | tests/probe/r11u529repro/cases/TA/t07 |
| TA/t08 |DD93 CMP! S! DIVERGENT |DD4 CMP= S= IDENTICAL | tests/probe/r11u529repro/cases/TA/t08 |
| TA/t09 |DD76 CMP! S! EQUIVALENT |DD76 CMP! S! EQUIVALENT | tools/probe/r11u529repro/cases/TA/t09 |
| TA/t10 |DD88 CMP! S! DIVERGENT |DD4 CMP= S= IDENTICAL | tests/probe/r11u529repro/cases/TA/t10 |
| TA/t11 |DD170 CMP! S! DIVERGENT |DD176 CMP= S= IDENTICAL | tests/probe/r11u529repro/cases/TA/t11 |
| TA/t12 |DD85 CMP! S! DIVERGENT |DD60 CMP= S= IDENTICAL | tests/probe/r11u529repro/cases/TA/t12 |
| UL/u01 |DD4 CMP! S! IDENTICAL |DM CMP= S= IDENTICAL | tests/probe/r11u529repro/cases/UL/u01 |
| UL/u02 |DD4 CMP! S! IDENTICAL |DM CMP= S= IDENTICAL | tests/probe/r11u529repro/cases/UL/u02 |
| UL/u03 |DD4 CMP! S! IDENTICAL |DM CMP= S= IDENTICAL | tests/probe/r11u529repro/cases/UL/u03 |
| UL/u04 |DD10 CMP! S! DIVERGENT |DM CMP= S= IDENTICAL | tests/probe/r11u529repro/cases/UL/u04 |
| UL/u05 |DD4 CMP! S! IDENTICAL |DM CMP= S= IDENTICAL | tests/probe/r11u529repro/cases/UL/u05 |
| UL/u06 |DD4 CMP! S! IDENTICAL |DM CMP= S= IDENTICAL | tests/probe/r11u529repro/cases/UL/u06 |
| UL/u07 |DD4 CMP! S! IDENTICAL |DM CMP= S= IDENTICAL | tests/probe/r11u529repro/cases/UL/u07 |
| UL/u08 |DD4 CMP! S! IDENTICAL |DM CMP= S= IDENTICAL | tests/probe/r11u529repro/cases/UL/u08 |
| UL/u09 |DM CMP= S= IDENTICAL |DM CMP= S= IDENTICAL | tests/probe/r11u529repro/cases/UL/u09 |
| UL/u10 |DD6 CMP! S! DIVERGENT |DM CMP= S= IDENTICAL | tests/probe/r11u529repro/cases/UL/u10 |
| UL/u11 |DD6 CMP! S! DIVERGENT |DM CMP= S= IDENTICAL | tests/probe/r11u529repro/cases/UL/u11 |
| UL/u12 |DD4 CMP! S! DIVERGENT |DM CMP= S= IDENTICAL | tests/probe/r11u529repro/cases/UL/u12 |
| UL/u13 |DM CMP= S= IDENTICAL |DM CMP= S= IDENTICAL | tests/probe/r11u529repro/cases/UL/u13 |
| UL/u14 |DD4 CMP! S! IDENTICAL |DM CMP= S= IDENTICAL | tests/probe/r11u529repro/cases/UL/u14 |
| UL/u15 |DD4 CMP! S! IDENTICAL |DD4 CMP! S! IDENTICAL | tools/probe/r11u529repro/cases/UL/u15 |
| UL/u16 |DD4 CMP! S! IDENTICAL |DD4 CMP! S! IDENTICAL | tools/probe/r11u529repro/cases/UL/u16 |
| UL/u17 |DD6 CMP= S= IDENTICAL |DD6 CMP= S= IDENTICAL | tests/probe/r11u529repro/cases/UL/u17 |
| UL/u18 |DD4 CMP! S! DIVERGENT |DM CMP= S= IDENTICAL | tests/probe/r11u529repro/cases/UL/u18 |
| UL/u19 |DM CMP= S= IDENTICAL |DM CMP= S= IDENTICAL | tests/probe/r11u529repro/cases/UL/u19 |
| UL/u20 |DM CMP= S= IDENTICAL |DM CMP= S= IDENTICAL | tests/probe/r11u529repro/cases/UL/u20 |
| UL/u21 |DD4 CMP! S! IDENTICAL |DD4 CMP! S! IDENTICAL | tools/probe/r11u529repro/cases/UL/u21 |
| UL/u22 |DD4 CMP! S! IDENTICAL |DM CMP= S= IDENTICAL | tests/probe/r11u529repro/cases/UL/u22 |

TA t09 (`nib_t n [2];`, a declarator dimension over the typedef) and HP h05
(a parameter-name override) are the abstain boundaries; h03 (packed array),
u09 (procedural), u13 (decimal), u17 (select Lhs), u19, u20 read equal on
both binaries (boundary controls). No cell moves away on any axis.

## Measurements (binary: this pass at c9d570ba6; control: the master's c9d570ba6 rows)

| measurement | rows | moved | detail |
|---|---|---|---|
| downstream: the 36 targets + 60 random CMP_EQUAL uhdm2rtlil rows (seed 529) + the scan hits (below) | 101 | 4 | the four targets above -> IDENTICAL; no IDENTICAL / EQUIVALENT row moves |
| uhdm2rtlil judge, the same rows, both modes | 202 | 8 | hier_child_param_read, yosys_issue_6346_unsized_literal_bit31, yosys_issue_6305_wide_unsized_literal CMP_NOTEQUAL -> CMP_EQUAL strict-equal; func_local_typedef_unpacked_array CMP_NOTEQUAL -> STRICT_NOTEQUAL (both modes each) |
| probe: 300 random cases (seed 529) + the scan hits | 356 | 0 | |
| sv-tests, 40 random rows (seed 529) | 40 | 0 | EQUAL 40 |
| scripts/check_probe.py on tests/probe/r11u529repro (36 moved cases) | 36 | | EQUAL 36 of 36, strict equal 36 |
| switch identity, the 43 grid cases | 43 | | R11U529_OFF = pristine bytes 43/43; the five R11U529_*_OFF together = pristine 43/43 |

Predicted movers, by a source scan of tests/probe and the uhdm2rtlil tests
(fenced paths dropped before opening): typedef-named locals
func_local_typedef_unpacked_array, net_whole_assign_genscope_inst (+ 10 probe
hits); unsized based literals yosys_issue_6346_unsized_literal_bit31,
yosys_issue_6305_wide_unsized_literal, integers-unsized,
integers-left-padding (+ 1 probe hit); unpacked-array overrides
hier_child_param_read, param_array_wildcard, func_unpacked_table_param (+ 45
regex hits). Observed movers are a subset: the four targets and 6305; the
probe hits did not move (their shapes are the abstaining ones).

## Residues

| row / case | first differing object (golden / ours) |
|---|---|
| UL u15, u21 | a parameterized module instantiated at several widths: golden's shared constant carries the LAST elaborated instance's width (24), ours the width of the instance whose cell reaches the shared-literal arm (the others take another arm) |
| UL u16 | the same literal in a generate-scope cont_assign (the gen-scope builder, not this law's site): size -1 / 40 |
| HP h06, h07 | the typed override tree's element reference full name: golden `work@top.o.D`, ours `work@top.o` (strict `fullname` only; cmp equal, downstream IDENTICAL) |
| HP h05 | a parameter-name override `#(.P(L))`: golden the parent's value tree, ours the default (abstains) |
| TA t09 | a declarator dimension over the typedef (`nib_t n [2]`): golden array_var of array_var (abstains) |
| func_local_typedef_unpacked_array | an int_typespec span (golden line 11, ours 21) |
| func_local_array_elem_fold | the loop of `f_loop`: § evalFuncLoopBodyRunsOnce287 cannot evaluate `k < 2` with `k` a function-scope `integer` initialised in the for header, so the body is left unclaimed and the fold reads 0 (golden 216172782113783809) |
| yosys_issue_6120_default_assignment_pattern | `'{default: ...}` in a declaration initialiser (golden vpiExpr, ours none), the elaborated default pattern (golden tagged_pattern, ours bare constant), the 128-bit fold (golden BIN bits, ours UINT:0 with a decimal decompile) |
| the other 30 targets | unchanged; objects as in tools/probe/r11u526repro/census.md |
