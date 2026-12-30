# Pass 869 (implementer)

Rows: four nested tests of uhdm2rtlil (issue_1152, issue_67, issue_2029,
issue_329), then five tests of its first directory level
(err_enum_instance_scope, rand_const, port_sign_extend,
various_port_sign_extend, lrm_inside_tolerance).  Base: the pushed head
092da8b50b plus pass 864 as verified (pristine.bin of slot G).  Direction in
every diff: LHS / `<` / golden = Surelog; RHS / `>` = ours.

## Step 0 (pristine.bin, before any edit)

Every row run with its own command line from the control sweep's
`cmds.txt` (the accept options included), golden from the cache.  uhdm2rtlil
rows are Surelog `-parse` without `-elabuhdm` in both modes (default and
testflags; testflags adds `--nobuiltin`), so "both modes" below are those two;
the cells of the grids are run in both VIEWS (`-parse` and `-parse -elabuhdm`).
keys = object keys (idlist23: kind, name, line:col, parent kind and name)
only golden has / only ours has.

| row | mode | exit | chain | keys | first difference (uhdm-cmp LHS) |
|---|---|---|---|---|---|
| slang_issues/issue_1152 | default | 0 | CMP_NOTEQUAL | 16/12 | the port `iface` of `submodule`: golden an `interface_array iface` with its range and an `array_typespec 11:18 ^port`; ours none |
| slang_issues/issue_1152 | testflags | 0 | CMP_NOTEQUAL | 16/12 | the same |
| sv_elab_issues/issue_67 | default | 0 | CMP_NOTEQUAL | 36/0 | golden's `logic_net p1` 7:10 and port `p1`; ours neither |
| sv_elab_issues/issue_67 | testflags | 0 | CMP_NOTEQUAL | 36/0 | the same |
| slang_issues/issue_2029 | default | 4 (unsupported: complex conditional; not a death) | CMP_NOTEQUAL | 19/6 | the assignment's Rhs `operation 32` over `operation 66 [x, constant 5]`; ours no Rhs |
| slang_issues/issue_2029 | testflags | 4 | CMP_NOTEQUAL | 19/6 | the same |
| slang_issues/issue_329 | default | 0 | STRICT_NOTEQUAL col | 6/6 | `parameter x_width`, its param_assign and constant: golden 12:23/12:33, ours 12:25/12:35 |
| slang_issues/issue_329 | testflags | 0 | STRICT_NOTEQUAL col | 6/6 | the same |
| err_enum_instance_scope | default | 4 (unsupported: class property type ErrorType) | CMP_NOTEQUAL | 5/0 | golden `enum_var k ^class_defn C` 27:21 with enum_typespec and `enum_const K`; ours none |
| err_enum_instance_scope | testflags | 4 | CMP_NOTEQUAL | 7/3 | the same, plus the enum `rs_t` of class D named in golden, nameless in ours |
| rand_const | default | 0 | CMP_NOTEQUAL | 6/6 | elaborated view: golden `logic_var rx` (vpiConstantVariable) for `const reg rx`, ours `logic_net rx` |
| rand_const | testflags | 0 | CMP_NOTEQUAL | 6/6 | the same |
| port_sign_extend | default | 0 | CMP_NOTEQUAL | 1/1 | `logic_typespec 58:2-58:29` of `reg signed [2:0] tmp8 [0:0]`: golden vpiSigned:1, ours unsigned |
| port_sign_extend | testflags | 0 | CMP_NOTEQUAL | 1/1 | the same |
| various_port_sign_extend | both | 0 | CMP_NOTEQUAL | 1/1 | the same (same source) |
| lrm_inside_tolerance | default | 0 | CMP_NOTEQUAL | 66/2 | `[8'd100 +/- 8'd5]`: golden the list op over `operation 11 [100, 5]` and `operation 24 [100, 5]`; ours the list over the two constants |
| lrm_inside_tolerance | testflags | 0 | CMP_NOTEQUAL | 66/2 | the same |

No row is in `results/moved_by_slang-v12.3-surelog-v2.3.txt`: none was moved
by the slang v12.3 or Surelog v2.3 pin.  rand_const and err_enum_instance_scope
were opened by the accept options (`results/opened_by_slang_options.txt`),
issue_1152 and issue_2029 by the gate's coverage of the nested tests.  No run
died.

issue_67's golden: the gate's goldens of the row are `-parse` without
`-elabuhdm` in both modes and Surelog's status is `OK|` in both (no
`ERR:UH0718`: that error is logged only under `-elabuhdm`, pass 864's
verifier).

## The regrouping (step 0)

| mechanism | rows | Surelog step (lead) | exporter function | nearest row | what stands after it |
|---|---|---|---|---|---|
| M1 a `matches` whose whole pattern is a constant | issue_2029 (2) | CompileExpression.cpp, the paPattern / matches arm: a constant pattern is compiled as the expression itself, parented at the match operation | ExprEmit.cpp ConditionalOp, `patternShape403` / `matchPattern403` (EmitHelpers.h) refuse a constant at the top | issue_2029 19/6 | nothing seen |
| M2 a `const` variable declared `reg` / `logic` in the elaborated view | rand_const (2) | the elaborated variable of a declaration with `const` is a variable (vpiConstantVariable) where the definition view keeps the net | the elaborated net/variable writer (ModuleEmit.cpp) | rand_const 6/6 | nothing seen |
| M3 an `inside` range with a tolerance `[A +/- B]`, `[A +%- B]` | lrm_inside_tolerance (2) (twin: surelog Sv2023SoftUnionTolerance) | CompileExpression.cpp, the value_range arm with a tolerance: the two bounds as operations | ExprEmit.cpp, the writer of an inside operation's range | lrm_inside_tolerance 66/2 | the constants of a plain range of the same list (9:50, 9:59) parented in golden |
| M4 an explicit ANSI port `.name(expr)` | issue_67 (2) | the port of a port expression: an implicit net named by the port, a port with its own typespec, an `initial` assignment for an output | ModuleEmit.cpp `emitPorts` and the port arms | issue_67 36/0 | not known before M4 |
| M5 an interface-array port `bus iface [3:2]` | issue_1152 (2) | the port's interface_array with an array_typespec; one interface_inst in the elaborated view | ModuleEmit.cpp the interface port writer | issue_1152 16/12 | not known |
| M6 the sign of the element typespec of a signed unpacked array | port_sign_extend, various_port_sign_extend (4) | the element logic_typespec keeps `signed` | TypeEmit.cpp | 1/1 | the VALUE of `1'sb1` (golden 1, ours -1): passes 859/863/865's ground, so the rows do not convert by M6 alone |
| M7 a token-pasted name inside a macro expansion | issue_329 (2, strict only) | the preprocessor's column of a pasted token | the location of an expansion's token | 6/6 | nothing |
| M8 a class property whose type slang makes an ErrorType after a redefinition | err_enum_instance_scope (2) | Surelog keeps the enum; slang gives `ErrorType` for the property after `-Wno-error=redefinition` | none: slang does not give the type | 5/0 | NOT A TARGET: needs slang |

Order by rows converted (two each, both modes): M1, M2, M3 and M4 are taken
(each converts its row alone as far as step 0 shows); M5 and M7 are left for
want of laws (four at most); M6 converts no row alone; M8 needs slang.

After the work: M1, M2 and M3 landed as three laws; M4 was measured on its
grid (cases/E, below) and left: it is a residue of this pass, not a law.

## Verdict

Three laws.  rand_const and lrm_inside_tolerance read STRICT_EQUAL in both
modes; issue_2029's `matches` objects are golden's, the row stays open at a
fold that is not this pass's ground (Residues).  No independent verifier
has run yet (the verifier of pass 869 does).

## The laws

### § wholePatternConstExpr869 (R11U869_PATCONST_OFF)

Sites: `patternShape403`, `matchPattern403`, `buildMatchOp403`
(src/EmitHelpers.h), the one route of every `matches` (conditional
operator, `if`, `&&&` predicate, case-matches).

Surelog (CompileExpression.cpp, the paPattern arm under the conditional's
match) compiles a WHOLE pattern that is a constant expression (`x matches 5`,
`x matches (2 + 3)`, `x matches 4'b1?0?`) as the expression itself: the
vpiMatchOp's second operand is the expression's own object (a constant, an
operation), parented at the match, where a constant inside a tagged or
structure pattern stays the pattern's `constant` leaf (pass 403).  The match
ends at the pattern's written end, so a parenthesized constant pattern ends
it at its `)` (slang binds the ParenthesizedPattern away, Patterns.cpp:54)
while the expression inside keeps its own span (m07).  Before the law,
`patternShape403` refused a constant at the top and the whole conditional
was dropped (rc 4, "unsupported: complex conditional").

### § constVarRegElabVar869 (R11U869_REGVAR_OFF)

Reader: `regDeclIsVar869` (src/EmitHelpers.h), asked by `makeVar`
(src/TypeEmit.cpp; module, interface and child-instance signals) and by
`emitGenScopes`' reg-local test (src/ModuleEmit.cpp; a generate block's
signals).  Plus vpiConstantVariable on a generate block's `const` variable
in both views (`emitGenScopes`, `emitDefGenStmts`).

Surelog's `elab_signal_` sets isNet false for `sig->isConst() ||
sig->isVar()` before it reads the `reg` keyword
(NetlistElaboration.cpp:2291-2292), so a `reg` declared `const` or with
`var` is a logic_var of the elaborated instance (vpiConstantVariable for
`const`, NetlistElaboration.cpp:2596) and only a plain `reg` stays the
vpiReg logic_net.  The definition view is unchanged (it was golden's).

### § toleranceRangeBounds869 (R11U869_TOLRANGE_OFF)

Site: the `ExpressionKind::ValueRange` arm of `emitExpr`
(src/ExprEmit.cpp), the one writer of an `inside` range.

Surelog (CompileExpression.cpp:2133-2196) writes `[A +/- B]` as the list of
two bounds vpiSubOp [A, B] and vpiAddOp [A, B], each spanning A..B, and
`[A +%- B]` with the delta vpiDivOp [vpiMultOp [A, B], REAL 100.0] (the
REAL constant at B's span).  The operands are made with `makeBound`'s
parent and pushed: a literal operand stays unparented (golden's
literal-in-list rule) except in the elaborated copy of a continuous
assignment, whose clone parents it (t01 elab view).  A plain range keeps
the base's list (t05).  IEEE 1800-2023 11.4.13 gives the same bounds.

## Grids (n3.bin = final.bin; both views; P pristine, N patched)

| grid | cells | N equal (both views) | P equal | pristine-right patched-wrong | not equal on N |
|---|---|---|---|---|---|
| M (matches) | 16 | 14 | 3 (m13-m15) | 0 | m09, m16 (residue, A) |
| C (const / var reg) | 24 | 22 | 9 | 0 | c08, c11 (residue, A) |
| T (tolerance) | 15 | 13 | 1 (t05) | 0 | t11, t15 (residue, A) |
| E (explicit ANSI port, M4) | 14 | 0 | 0 | 0 | all (M4 not done) |

Objects neither golden nor the base has, over the 110 cells of M, C and T
(idlist23 keys of ours absent from golden and pristine): 0 in every cell.

Neighbouring probe cases: the 1333 cases under tests/probe whose source
holds `matches`, `inside`, `const`, `var reg` or a tolerance, both views,
pristine against n3: 2666 of 2666 byte-identical.

## Rows (n3.bin, row.sh with the row's own command line)

| row | default | testflags |
|---|---|---|
| rand_const | STRICT_EQUAL 129 objects | STRICT_EQUAL 39 objects |
| lrm_inside_tolerance | STRICT_EQUAL 289 objects | STRICT_EQUAL 199 objects |
| issue_2029 | CMP_NOTEQUAL keys 1/6 (was 19/6, rc 4 -> 0) | the same |
| issue_1152, issue_67, issue_329, err_enum_instance_scope, port_sign_extend, various_port_sign_extend | unchanged | unchanged |

Predicted movers (before the gate): CONVERSION rand_const and
lrm_inside_tolerance (both modes, uhdm2rtlil); content moved, still open:
issue_2029 (both modes), Surelog Sv2023SoftUnionTolerance (both modes, the
same tolerance source; its first difference at step 0 is the soft union's,
so it may stay open).  No sv-tests row has a tolerance, a `const`/`var` reg
or a whole constant pattern (grep over the checkout).  No regression.
Beside them the base's (pass 864's) movers, which the committed baselines do
not hold: 7 CONVERSION lines in the surelog stage, 6 in the uhdm2rtlil stage
(issue_565, issue_868, param_override_no_parens_ports), its probe cases.

uhdm2rtlil stage on n3.bin (before the gate): regressions=0, conversions=10
= rand_const and lrm_inside_tolerance in both modes plus the base's 6.

## Gate (final.bin = n3.bin; stages probe, surelog, uhdm2rtlil, svtests; exit 0)

| stage | regressions= line | conversions of this pass | the base's |
|---|---|---|---|
| probe | regressions=0 conversions=0 only-fresh=118 | 49 fresh cases (r11u869repro) | 69 fresh (r11u864repro, v11u864repro) |
| surelog | regressions=0 conversions=10 | Sv2023SoftUnionTolerance (both modes), Verilator/t_cover_toggle.v (default; `const reg aconst = '0;`, § constVarRegElabVar869; not predicted: the prediction grepped Surelog/tests only, not its third_party tests) | 7 (PoundParam, ParamOverrideNoParensPorts, Icarus z2.v both, t_interface_array_nocolon_bad.v default) |
| uhdm2rtlil | regressions=0 conversions=10 | rand_const, lrm_inside_tolerance (both modes) | 6 (issue_565, issue_868, param_override_no_parens_ports) |
| svtests | regressions=0 conversions=0 | none | none |

No death: the evidence cells list only known ones.

Content scan against control/base863: 24 NOT_EQUAL, 118 ONLY_SWEEP (the
fresh probe cases of this pass and of the base), the rest STRICT_EQUAL.
Of the 24: this pass's 7 conversions (Sv2023SoftUnionTolerance both modes,
t_cover_toggle.v default, rand_const and lrm_inside_tolerance both modes);
issue_2029 (both modes), open, moved toward golden (keys 19/6 -> 1/6, the
`matches` objects now golden's); the base's 15 (its 13 conversions and the
two open rows t_interface_array_nocolon.v and t_param_no_parentheses.v).
No other row moved.

## Residues

- issue_2029: line 10 `assign z2 = (x == 5) ? 0 : 2;` with `int x = 5`:
  golden folds the conditional to `constant 0` (the variable's initializer
  read as a constant); ours keeps the operation.  A fold of a variable's
  value: constant values and folds are passes 859/863/865/868's ground.
- m09 / t11 (generate block, definition view): the uninstantiated block's
  statement drops a conditional with a pattern and a range list of any form
  on the base already (m16 `.v`, t15 plain range); the elaborated view of
  both is golden's.  Its own writer, not this law's.
- c08: a `const reg` local of an `initial` block: golden's variable carries
  vpiConstantVariable, ours not (the procedural-local writer).
- c11: `const reg [1:0] rx [2]`: golden an array_var (vpiConstantVariable,
  vpiRandType, vpiArrayType), ours the array_net (the unpacked-array writer
  of makeVar has its own net decision).
- issue_67 / M4 (cases/E e01-e14): an explicit ANSI port `.p(expr)`.
  Golden: a definition-view logic_net `p` without typespec; the port's
  LowConn ref_obj `work@m.p.p` bound to it with a zero-width logic_typespec
  at the dot; in the elaborated view the net typed by its own copy, the
  LowConn `work@m.p`, and for an input a cont_assign (vpiNetDeclAssign) Rhs
  the expression, for an output an `initial` assignment `p = expr` (span the
  port name, the Lhs ref_obj unbound) (NetlistElaboration.cpp:2980-3026,
  CompileHelper.cpp:2366-2420).  `emitPorts` and `emitTopPorts` skip a port
  with no internal symbol (`if (!internal) continue;`), so all of it is
  missing.  Under `-elabuhdm` Surelog logs an error for e01, e03-e06, e08-e10,
  e14 (pass 864's verifier: UH0718).
- M5 issue_1152 (interface-array port), M6 (sign of a signed unpacked
  element typespec plus the value of `1'sb1`), M7 issue_329 (column of a
  pasted macro token), M8 err_enum_instance_scope (slang ErrorType): not
  taken, as in the regrouping.
