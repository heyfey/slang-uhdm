# r11u511 — tagged unions and pattern matching under Surelog v1.88

Implementer pass on base f5f8b80fa (v1.88 matrix; passes 494-508 landed).
Every law is `§ <name>511`, switched by `lawOn(511, "R11U511_<LAW>_OFF")`;
`R11U511_OFF` drops all of them (byte-identical to the pristine binary on all
94 inputs tried: the 46 grid cases and the 47 cluster probe cases + TaggedUnionMatches).
No per-pass state (no LawState.h section). No independent verifier has run yet.

Source of the change: Surelog commit 67a4dc5b6d "Compile tagged unions and
pattern matching (#4258)". Before it, v1.87 dropped or mangled most of what
pass 403 reproduced (§ matchesOpPattern403, § patternCaseNoItems403,
§ patternVarImplicitNet403). Those laws stay in place as switched fallbacks
and the pass-511 laws sit on top of them.

## Census (control /tmp/int506, rows whose sources hold the keyword `tagged`)

`census511.py <control>`; fenced names dropped by word boundary before any open.

| stage | rows | control status |
|---|---|---|
| probe | 51 | 47 NOT_EQUAL (passes 137, 143, 237, 241, 402, 403 and their verifiers), 4 EQUAL (`tagged` only in a comment) |
| sv-tests | 12 | 11 DIFFERENT (chapter-7 unions/tagged 2, chapter-11 11.9 4, chapter-12 12.6.x 5), 1 BOTH_REJECT |
| Surelog | 16 | TaggedPattern 2, TaggedUnionMatches 2 (new in v1.88), PackedEnumArrayPattern 2 CMP_NOTEQUAL (`tagged` in a comment only, another head); 10 SLANG_REJECT/TIMEOUT/NO_DATABASE (AmiqEth, Google, NyuziProcessor, Verilator, YosysOpenSparc) |
| uhdm2rtlil | 4 | tagged_union_matches 2 CMP_NOTEQUAL; packed_typedef_elem_select 2 STRICT_NOTEQUAL (`tagged` in a comment, unchanged) |

## The laws (LHS = Surelog v1.88 golden)

| law | switch | site | rule (Surelog file:line) |
|---|---|---|---|
| § unionTaggedTs511 | R11U511_TAGGEDTS_OFF | TypeEmit buildUnionTs; the union copies in TypeEmit, UhdmExporter (3) copy the flag | `union tagged` sets vpiTagged on the union_typespec, packed or unpacked, every scope (CompileType.cpp:1819-1822). A plain union abstains (ts04) |
| § anyPatternVar511 | R11U511_ANYPAT_OFF | EmitHelpers.h matchPattern403 | `.name` is an any_pattern named by the variable over the whole `.name` Pattern node, at every position: whole pattern, tagged member value, every list element, the first included (CompileExpression.cpp:2506-2517; the first element compiles its Pattern node, :2582-2591, :2602-2607). `.*` is an any_pattern named `*` over `.*` (:2437-2445) except as a list's FIRST element, which is still compiled from the DOTSTAR token and stays the unsupported_expr (ap04) |
| § taggedConstValue511 | R11U511_TAGCONST_OFF | EmitHelpers.h patternShape403 | a tagged member's constant value (`tagged a 4'd3`) is accepted: the tagged_pattern's vpiPattern is the constant, unparented (golden v11u403 vp01; ap09, pc09, co08) |
| § patternVarNoBind511 | R11U511_PATVARNOBIND_OFF | ExprEmit NamedValue (PatternVar) | a read of a pattern variable is a ref_obj with its scope's full name and NO vpiActual, and no implicit wire is minted, even when a module variable has the same name (UhdmWriter.cpp:3305-3334 patternDeclares, :3337-3369 isPatternVariableUse, the skip at :3380). Replaces § patternVarImplicitNet403 |
| § matchCondOp511 | R11U511_MATCHCOND_OFF | ExprEmit ConditionalOp | `e matches p ? a : b` is the vpiConditionOp [predicate, a, b] (span e..b, both arms parented at it); the predicate is the vpiMatchOp, or the § condPredCompAnd511 operation (CompileExpression.cpp:2816-2879). Replaces the dropped arms of § matchesOpPattern403 |
| § condPredCompAnd511 | R11U511_COMPAND_OFF | EmitHelpers.h buildCondPred511 / condTermEnd511 / condPredShape511, used by StmtEmit (if) and ExprEmit (?:) | `&&&` terms are vpiCompAndOp (79). In an `if`: left-associative, one operation per `&&&`, [previous, term], span first term start .. that term's written end (parentheses included; the guard object itself spans the inner expression) (CompileExpression.cpp:2409-2435). In `?:`: ONE flat operation over every term, span first term .. SECOND term's end (set once, :2842; the pattern-free form retypes the binary op, :2877). Pattern-free `a &&& b` (if and ?:) was rejected before. Only the first term may carry a pattern |
| § patternCaseItems511 | R11U511_PATCASEITEMS_OFF | StmtEmit PatternCase | `case (e) matches` items are compiled (CompileStmt.cpp:1503-1506, :1540-1580): a case_item over the written item (pattern .. end of statement), vpiExpr the pattern parented at the item (setParentNoOverride, :1576) or vpiCompAndOp [pattern, guard] spanning the pattern .. written guard; the statement is the written one (slang's implicit pattern-variable block unwrapped, a written begin-end kept once); `default` is an item with only the statement, where it is written; a bare constant pattern is the constant parented at the item (pc08). A pattern § matchesOpPattern403 does not know keeps § patternCaseNoItems403's empty list |
| § taggedValueScopedName511 | R11U511_TAGVALNAME_OFF | ExprEmit TaggedUnion | the value of a tagged expression is emitted under the member-extended prefix: `tagged b d` is `ref_obj (work@dut.b.d)`, a named struct value's member ref_typespec `work@dut.p` (golden TaggedUnionMatches lines 24, 26; strict field `fullname`). Package-scoped prefixes (`::`) abstain |
| § contAssignPatConstParent511 | R11U511_CAPATCONST_OFF | ExprEmit ConditionalOp | in the ELABORATED copy of a continuous assignment (contAssignView 2) the pattern's constants are parented at the tagged_pattern / list operation holding them; the definition view and procedural code leave them unparented (co08, co10 against co09, co01). Measured on the golden; the Surelog-side site is not located (no explicit parenting in compileContinuousAssignment, CompileHelper.cpp:2615-2735; the elaboration clone is the likely source) |

## Grid (tools/probe/r11u511repro/cases, moved to tests/probe/r11u511repro/cases when EQUAL)

`scripts/converge.sh` verdict and dump-diff line count, pristine -> law binary.

| case | pristine | law |
|---|---|---|
| AP/ap01_tagged_var | DUMP_DIFF CMP_FAIL 13 | DUMP_MATCH PASS_CMP 0 |
| AP/ap02_tagged_star | DUMP_DIFF CMP_FAIL 5 | DUMP_MATCH PASS_CMP 0 |
| AP/ap03_list_later_star | DUMP_DIFF CMP_FAIL 18 | DUMP_MATCH PASS_CMP 0 |
| AP/ap04_list_first_star | DUMP_DIFF CMP_FAIL 1 | DUMP_MATCH PASS_CMP 0 |
| AP/ap05_list_first_var | DUMP_DIFF CMP_FAIL 14 | DUMP_MATCH PASS_CMP 0 |
| AP/ap06_two_vars | DUMP_DIFF CMP_FAIL 26 | DUMP_MATCH PASS_CMP 0 |
| AP/ap07_whole_var | DUMP_DIFF CMP_FAIL 12 | DUMP_MATCH PASS_CMP 0 |
| AP/ap08_whole_star | DUMP_DIFF CMP_FAIL 4 | DUMP_MATCH PASS_CMP 0 |
| AP/ap09_tagged_const_if | DUMP_DIFF CMP_FAIL 49 | DUMP_MATCH PASS_CMP 0 |
| CA/ca01_if_guard | DUMP_DIFF CMP_FAIL 86 | DUMP_MATCH PASS_CMP 0 |
| CA/ca02_if_two_guards | DUMP_DIFF CMP_FAIL 109 | DUMP_MATCH PASS_CMP 0 |
| CA/ca03_if_paren_guard | DUMP_DIFF CMP_FAIL 86 | DUMP_MATCH PASS_CMP 0 |
| CA/ca04_if_pure | DUMP_DIFF CMP_FAIL 65 | DUMP_MATCH PASS_CMP 0 |
| CO/co01_cond | DUMP_DIFF CMP_FAIL 77 | DUMP_MATCH PASS_CMP 0 |
| CO/co02_cond_uses_var | DUMP_DIFF CMP_FAIL 105 | DUMP_MATCH PASS_CMP 0 |
| CO/co03_cond_guard | DUMP_DIFF CMP_FAIL 133 | DUMP_MATCH PASS_CMP 0 |
| CO/co04_cond_two_guards | DUMP_DIFF CMP_FAIL 161 | DUMP_MATCH PASS_CMP 0 |
| CO/co05_pure_compand | DUMP_DIFF CMP_FAIL 108 | DUMP_MATCH PASS_CMP 0 |
| CO/co06_pure_three | DUMP_DIFF CMP_FAIL 100 | DUMP_MATCH PASS_CMP 0 |
| CO/co07_cond_star_proc | DUMP_DIFF CMP_FAIL 54 | DUMP_MATCH PASS_CMP 0 |
| CO/co08_tagged_const_cond | DUMP_DIFF CMP_FAIL 93 | DUMP_MATCH PASS_CMP 0 |
| CO/co09_tagged_const_proc | DUMP_DIFF CMP_FAIL 46 | DUMP_MATCH PASS_CMP 0 |
| CO/co10_list_const_assign | DUMP_DIFF CMP_FAIL 151 | DUMP_MATCH PASS_CMP 0 |
| PC/pc01_basic | DUMP_DIFF CMP_FAIL 89 | DUMP_MATCH PASS_CMP 0 |
| PC/pc02_guard_default | DUMP_DIFF CMP_FAIL 128 | DUMP_MATCH PASS_CMP 0 |
| PC/pc03_default_first | DUMP_DIFF CMP_FAIL 59 | DUMP_MATCH PASS_CMP 0 |
| PC/pc04_casez_unique | DUMP_DIFF CMP_FAIL 75 | DUMP_MATCH PASS_CMP 0 |
| PC/pc05_begin_stmt | DUMP_DIFF CMP_FAIL 84 | DUMP_MATCH PASS_CMP 0 |
| PC/pc06_guard_noparen | DUMP_DIFF CMP_FAIL 94 | DUMP_MATCH PASS_CMP 0 |
| PC/pc07_named_begin | DUMP_DIFF CMP_FAIL 75 | DUMP_MATCH PASS_CMP 0 |
| PC/pc08_const_pattern | DUMP_DIFF CMP_FAIL 56 | DUMP_MATCH PASS_CMP 0 |
| PC/pc09_tagged_const | DUMP_DIFF CMP_FAIL 100 | DUMP_MATCH PASS_CMP 0 |
| PV/pv01_shadow_module_var | DUMP_DIFF CMP_FAIL 6 | DUMP_MATCH PASS_CMP 0 |
| PV/pv02_in_function | DUMP_DIFF CMP_FAIL 27 | DUMP_DIFF PASS_CMP 14 |
| PV/pv03_two_ifs | DUMP_DIFF CMP_FAIL 18 | DUMP_MATCH PASS_CMP 0 |
| PV/pv04_nested_begin | DUMP_DIFF CMP_FAIL 15 | DUMP_MATCH PASS_CMP 0 |
| TS/ts01_mod_typedef | DUMP_DIFF CMP_FAIL 1 | DUMP_MATCH PASS_CMP 0 |
| TS/ts02_packed_anon | DUMP_DIFF CMP_FAIL 2 | DUMP_MATCH PASS_CMP 0 |
| TS/ts03_pkg_typedef | DUMP_DIFF CMP_FAIL 2 | DUMP_MATCH PASS_CMP 0 |
| TS/ts04_untagged_ctl | DUMP_MATCH PASS_CMP 0 | DUMP_MATCH PASS_CMP 0 |
| TS/ts05_in_struct | DUMP_DIFF CMP_FAIL 1 | DUMP_MATCH PASS_CMP 0 |
| TS/ts06_void_members | DUMP_DIFF CMP_FAIL 1 | DUMP_MATCH PASS_CMP 0 |
| TS/ts07_param_port | DUMP_DIFF CMP_FAIL 16 | DUMP_DIFF PASS_CMP 14 |
| TV/tv01_net_value | DUMP_DIFF CMP_FAIL 5 | DUMP_MATCH PASS_CMP 0 |
| TV/tv02_struct_value | DUMP_DIFF CMP_FAIL 9 | DUMP_MATCH PASS_CMP 0 |
| TV/tv03_func_value | DUMP_DIFF CMP_FAIL 5 | DUMP_MATCH PASS_CMP 0 |

44 cases moved to tests/probe/r11u511repro/cases with LAW files; check_probe on
them: EQUAL 44 of 44, strict equal 44. Two residues stay here (both uhdm-cmp
equal, strict different, both outside the tagged rules):

* PV/pv02_in_function: the union_typespec of a FUNCTION FORMAL of an unpacked
  union type: golden spans the type name at the formal (11:18-11:19), ours the
  declaration (3:11-7:4). An untagged unpacked union does the same (scratch r3);
  the packed untagged one is equal.
* TS/ts07_param_port: a union passed as a TYPE PARAMETER: golden spans the whole
  declaration (5:11-5:64), ours ends at the `tagged` keyword (5:23,
  § taggedUnionElabSpan137); an untagged one ends at `union` (scratch r2), so
  the type-parameter clone's span is the ground, not the tag.

## Predicted and measured movers

Binaries: pristine d27267d7fce201a5d4be125e79157758, law 07e124c98e89adb8034946ce73ce7a1d.
Measured with the main checkout's harnesses (--jobs 2), rows = the census rows
plus a boundary (seed 511: 300 random probe cases, 40 random sv-tests rows).

| stage | predicted | measured (pristine -> law) |
|---|---|---|
| probe cluster (47 NOT_EQUAL) | all toward golden | 44 EQUAL, 3 STRICT_NOTEQUAL (endcol), 0 NOT_EQUAL |
| probe, 4 cluster EQUAL (comment only) + 300 boundary | 0 | 0 movers (EQUAL 275 -> 319 is the cluster) |
| sv-tests 11 DIFFERENT | 11 | 11 DIFFERENT -> EQUAL (strict equal) |
| sv-tests 40 boundary + 1 BOTH_REJECT | 0 | 0 movers |
| Surelog TaggedPattern, TaggedUnionMatches (both modes) | 4 | 4 CMP_NOTEQUAL -> CMP_EQUAL strict equal |
| Surelog PackedEnumArrayPattern (2) | 0 | 0 (CMP_NOTEQUAL both, head `package fp_pkg` parameter) |
| uhdm2rtlil tagged_union_matches (2) | 2 | 2 CMP_NOTEQUAL -> CMP_EQUAL strict equal |
| uhdm2rtlil packed_typedef_elem_select (2) | 0 | 0 (STRICT_NOTEQUAL name(6) both) |

v1.87 baselines (results/): the 47 probe cases read 44 EQUAL + 3
STRICT_NOTEQUAL (tg02_sub, us08_tagged_child, g02_member, endcol) in
golden_probe.csv: the law binary restores exactly those statuses. The 11
sv-tests rows were EQUAL, TaggedPattern CMP_EQUAL strict equal; TaggedUnionMatches
and tagged_union_matches are new in v1.88 (absent from the baselines).

## Residues (first differing object, LHS golden)

* probe r11u137repro/grid/tg/tg02_sub, r11u402repro/cases/US/us08_tagged_child,
  v11u137repro/brk/cases/g02_member: STRICT_NOTEQUAL endcol of the ELAB
  union_typespec of a `union tagged packed` declared in an instantiated
  sub-module / as a struct member: golden ends after `packed` (3:22, 3:23,
  3:39), ours after `tagged` (§ taggedUnionElabSpan137); the same three were
  STRICT_NOTEQUAL endcol in the v1.87 baseline. tg01_top (the same
  declaration in the top module) is EQUAL with the 137 span, so the
  distinguisher is the instance context, not the tag; not decoded here.
* the grid residues pv02, ts07 above.
