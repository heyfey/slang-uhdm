# v11u511 — adversarial verification of pass 511 (tagged unions and pattern matching)

Verifier pass on base f5f8b80fa (v1.88 matrix), implementer patch r11u511 (98
files, applied clean). Pristine binary md5 d27267d7 (the implementer's);
patched build of the implementer's patch dd1076a3 (build-path dependent, the
implementer's 07e124c9); verified binary 392e0f74.

## Verdict: ACCEPT-WITH-FIX

No pristine-right -> patched-wrong cell anywhere (attack grid, probe keyword
stage, uhdm2rtlil corpus, Surelog suite, sv-tests selection). Three verifier
fixes, all coverage extensions of the implementer's laws (wrong -> right
cells), each under its own `fixOn(511, ...)` switch inside the law's own
`lawOn` guard, so `R11U511_OFF` and the law's switch drop them too:

| fix | switch | law it extends | cells |
|---|---|---|---|
| a generate scope's cont_assign with a bound Lhs is cloned like a module's: its pattern constants are parented in the elaborated copy (`inGenScopeCaRhs && caBoundLhsOpRhs17`); a gen-local Lhs is not cloned | R11V511_GENCA_OFF | § contAssignPatConstParent511 | cp06, cp21 (elab lines now equal; the cells stay CMP_NE on the def-view residue 1), cp20 the abstention |
| a tagged value under a `::` scope (package function, class method) takes the member too, joined by `::` (`pk::mk::b::d`, `work@C::set::i::k`); the implementer abstained | R11V511_TAGVALPKG_OFF | § taggedValueScopedName511 | te06, tv08 -> EQUAL |
| a tagged member whose value is itself a tagged pattern (`tagged a tagged q .v`, `tagged a tagged p 4'd3`) is compiled one tagged_pattern inside the other (the paTAGGED arm compiles its Expression, which reaches paTAGGED again, CompileExpression.cpp:2611-2625) | R11V511_NESTTAG_OFF (inside R11U511_TAGCONST_OFF) | § taggedConstValue511 | if14, cs07, cp09 -> EQUAL |

## The weak law: § contAssignPatConstParent511 — Surelog site located, rule confirmed

The implementer measured it on the golden only. The site:

* UhdmWriter::writeCont_assign clones the elaborated assignment when its Lhs
  is a reference bindVariable finds and its Rhs is an operation:
  `assign = (cont_assign*)UHDM::clone_tree(assign, &elaboratorContext)` with
  `ElaboratorContext elaboratorContext(&s, false, true)`
  (third_party/Surelog/src/DesignCompile/UhdmWriter.cpp:2127-2136; the other
  legs at :2115 delay, :2191 typed Lhs flatten, :2235, :2276, :2296).
* The generated `constant::DeepClone` copies the constant and sets
  `clone->VpiParent(parent)` whenever `uniquifyTypespec()` is on, its default
  (third_party/Surelog/third_party/UHDM/templates/clone_tree.cpp:230-240;
  ElaboratorListener.h:165 `uniquifyTypespec_ = true`; only the -elabuhdm
  full elaboration turns it off, UhdmWriter.cpp:5323).
* The definition never parents a pattern's literal: the paTAGGED arm sets
  `pattern->Pattern(compileExpression(...))` and the paPattern list arm pushes
  the operands, neither sets the literal's parent
  (CompileExpression.cpp:2611-2625, :2572-2609). So the copy is the only
  place the constants get one.
* An assignment the writer does not clone is the definition's own object in
  the instance (NetlistElaboration.cpp:822-832 pushes the component's
  cont_assigns): select Lhs, concatenation Lhs, implicit-net Lhs (cp01, cp02,
  cp03) — the exporter shares the object there as well, so those cells are
  EQUAL without a special case. Processes are shared the same way (co09, no
  elaborated copy), function bodies are not cloned (cp12, if16, cs03 EQUAL).
* The generate-scope writer reaches the same clone for a bound Lhs
  (§ genCaBoundLhsOperationRhsUnbindsRhs17's population): golden cp21 parents
  the constant in g[0] and g[1], cp20 (gen-local Lhs) leaves it unparented.
  The implementer's site covered contAssignView 2 only: fix 1 above.

The implementer's rule stands with the site and the generate extension.

## Reproduction (verified binary unless noted; main-checkout harnesses, --jobs 2)

| claim | measured |
|---|---|
| probe cluster: the 47 NOT_EQUAL rows holding `tagged` -> 44 EQUAL + 3 STRICT_NOTEQUAL | 47 -> 44 EQUAL + 3 STRICT_NOTEQUAL endcol (r11u137repro/grid/tg/tg02_sub, r11u402repro/cases/US/us08_tagged_child, v11u137repro/brk/cases/g02_member) |
| implementer's 44 moved cases EQUAL | 44 of 44 EQUAL (43 NOT_EQUAL -> EQUAL, ts04 control EQUAL both) |
| probe boundary 0 moved | probe stage filtered to every case whose dut.sv holds `union`, `tagged`, `matches` or `&&&` (441 cases, pristine == control /tmp/int509 on 441 of 441): 308 EQUAL, 32 STRICT_NOTEQUAL, 11 NOT_EQUAL unmoved; 0 breaks. 20 random probe cases byte-identical to pristine |
| sv-tests 11 DIFFERENT -> EQUAL | 11 -> EQUAL strict equal (chapter-7 unions/tagged basic, packed; 11.9 x4; 12.6.1 x3, 12.6.2, 12.6.3); 8 other keyword rows + 41 random rows: 0 moved |
| Surelog TaggedPattern, TaggedUnionMatches both modes -> CMP_EQUAL | 4 rows CMP_NOTEQUAL -> CMP_EQUAL strict equal |
| Surelog suite (879 names x 2 modes = 1758 rows, fenced excluded) | 6 rows differ from the control: the 4 above, and StringRange x2 = pass 509's conversion (control is HEAD = base + 509; pristine base reads CMP_NOTEQUAL, same as the law binary) |
| uhdm2rtlil tagged_union_matches both modes -> CMP_EQUAL | 2 rows -> CMP_EQUAL strict equal |
| uhdm2rtlil corpus (3066 rows) | 6 rows differ from the control: the 2 above, and const_func x2, rotate x2 = pass 509's (law binary bytes == pristine bytes on both) |
| R11U511_OFF=1 byte-identical to pristine | 159 of 159 inputs (46 implementer grid + 93 attack + 20 random probe) and 40 of 40 uhdm2rtlil rows (20 rows x 2 modes, replayed from the harness command lines in the same work directory, output deleted first) |

The fix-only delta: the verified binary differs from the implementer's patch
build on 7 of the 159 inputs (the 7 fix cells), and `R11V511_OFF=1` restores
the implementer's bytes on all 159. The whole-corpus stages (uhdm2rtlil,
Surelog suite) and the sv-tests selection ran on the intermediate binary
(implementer + fixes 1 and 2, md5 bc977019); the probe keyword stage, the
sv-tests selection and every corpus row whose sources hold `tagged`
(Surelog 11 names, uhdm2rtlil 2 names, both modes) were rerun on the verified
binary with identical statuses. Fix 3 is reachable only through a `tagged`
pattern.

## Switch-off check

* `R11U511_OFF=1`: pristine bytes, 159 of 159 + 40 of 40 (above).
* The nine law switches set together (R11V511 fixes left on): pristine bytes,
  159 of 159 and 40 of 40 uhdm2rtlil rows — the pass-403 laws
  (§ matchesOpPattern403, § patternCaseNoItems403, § patternVarImplicitNet403)
  come back exactly.
* Each switch alone moves only inputs on which its law traces (`R11U511_TRACE`);
  0 exceptions. Inputs moved per switch: TAGGEDTS 122, ANYPAT 68,
  PATVARNOBIND 44, MATCHCOND 38, TAGCONST 24, COMPAND 22, PATCASEITEMS 19,
  TAGVALNAME 17, CAPATCONST 12, R11V511_GENCA 2, R11V511_TAGVALPKG 2,
  R11V511_NESTTAG 3 (each of the last three restores the implementer's bytes).
* The union copies (TypeEmit aggImportCloneCopy32, three in UhdmExporter) copy
  vpiTagged unswitched; it is false whenever the source flag is off.

## Attack grid (tests/probe/v11u511repro/cases, check_probe statuses)

96 cases written along the axes the grid did not vary: packed / unpacked /
anonymous / typedef'd / nested / all-void / signed / struct-member / array
tagged unions; package, class, interface, port, function formal and return
scopes; tagged expressions void and valued, in assign, cont-assign, task,
final, function, nested, package function, class method, part-select,
concat, parameter values; `matches` in if (0 to 4 guards, parenthesised,
whole `.v`, nested tagged, void member, function, task, final, generate),
in `?:` (procedural, cont-assign, 1-4 guards, `.*`, nested arms, function
return, generate), in case/casex/priority/unique items (guards, `default`
first/middle/last, nested tagged, struct items, function, task, generate);
the cont-assign constant parent across Lhs shapes (select, concat, implicit,
net-decl, port, generate, two instances, interface, delay, unsized arms,
nested conditionals); pattern-variable reads shadowing module variables
(case, ?:, else branch, false arm, guard, generate, named blocks,
`default_nettype none`); untagged/plain controls. 3 cases have no golden
(Surelog writes no database: a localparam `matches`, a tagged function
argument, a parameter of tagged type; tools/probe/v11u511repro/slfail).
93 cells: 77 wrong -> right, 5 right -> right (controls cq09, cs06, if19,
tu10, cp19), 11 wrong -> wrong, **0 right -> wrong**.

| case | pristine | verified |
|---|---|---|
| CP/cp01_sel_lhs | NOT_EQUAL | EQUAL |
| CP/cp02_concat_lhs | NOT_EQUAL | EQUAL |
| CP/cp03_implicit_lhs | NOT_EQUAL | EQUAL |
| CP/cp04_net_decl_assign | NOT_EQUAL | STRICT_NOTEQUAL differ:depth(1) |
| CP/cp05_output_port | NOT_EQUAL | EQUAL |
| CP/cp07_sub_two_inst | NOT_EQUAL | EQUAL |
| CP/cp08_guard_const | NOT_EQUAL | EQUAL |
| CP/cp09_nested_tagged_const | NOT_EQUAL | EQUAL |
| CP/cp11_unsized_arm | NOT_EQUAL | EQUAL |
| CP/cp12_func_body | NOT_EQUAL | EQUAL |
| CP/cp13_delay | NOT_EQUAL | EQUAL |
| CP/cp14_list_first_const | NOT_EQUAL | EQUAL |
| CP/cp15_iface | NOT_EQUAL | EQUAL |
| CP/cp16_pkg_union | NOT_EQUAL | EQUAL |
| CP/cp17_nested_cond | NOT_EQUAL | EQUAL |
| CP/cp18_cond_in_op | NOT_EQUAL | EQUAL |
| CP/cp19_nda_union_ctl | EQUAL | EQUAL |
| CQ/cq01_proc_guard3 | NOT_EQUAL | EQUAL |
| CQ/cq02_ca_guard4 | NOT_EQUAL | EQUAL |
| CQ/cq03_ca_star | NOT_EQUAL | EQUAL |
| CQ/cq05_in_func_return | NOT_EQUAL | EQUAL |
| CQ/cq06_nested_arm | NOT_EQUAL | EQUAL |
| CQ/cq07_pure_compand_ca4 | NOT_EQUAL | EQUAL |
| CQ/cq08_paren_guard_ca | NOT_EQUAL | EQUAL |
| CQ/cq09_untagged_ctl | EQUAL | EQUAL |
| CS/cs01_guard_chain_items | NOT_EQUAL | EQUAL |
| CS/cs02_casex_default_mid | NOT_EQUAL | EQUAL |
| CS/cs03_in_function | NOT_EQUAL | EQUAL |
| CS/cs05_initial_priority | NOT_EQUAL | EQUAL |
| CS/cs06_plain_case_ctl | EQUAL | EQUAL |
| CS/cs07_nested_tagged_items | NOT_EQUAL | EQUAL |
| CS/cs08_task_case | NOT_EQUAL | EQUAL |
| CS/cs09_two_guards_one_item | NOT_EQUAL | EQUAL |
| CS/cs10_gen_case_matches | NOT_EQUAL | EQUAL |
| CS/cs11_unique_case_noparen_guard | NOT_EQUAL | EQUAL |
| IF/if00_guards | NOT_EQUAL | EQUAL |
| IF/if01_guards | NOT_EQUAL | EQUAL |
| IF/if02_guards | NOT_EQUAL | EQUAL |
| IF/if03_guards | NOT_EQUAL | EQUAL |
| IF/if10_pure_four | NOT_EQUAL | EQUAL |
| IF/if11_guard_uses_var | NOT_EQUAL | EQUAL |
| IF/if12_whole_dot | NOT_EQUAL | EQUAL |
| IF/if14_nested_tagged | NOT_EQUAL | EQUAL |
| IF/if15_void_member | NOT_EQUAL | EQUAL |
| IF/if16_in_func | NOT_EQUAL | EQUAL |
| IF/if17_in_task | NOT_EQUAL | EQUAL |
| IF/if18_final | NOT_EQUAL | EQUAL |
| IF/if19_plain_if_ctl | EQUAL | EQUAL |
| IF/if20_star_positions | NOT_EQUAL | EQUAL |
| IF/if21_gen_if_in_always | NOT_EQUAL | EQUAL |
| PV/pv01_case_shadow | NOT_EQUAL | EQUAL |
| PV/pv02_cond_shadow_ca | NOT_EQUAL | EQUAL |
| PV/pv03_gen_scope_read | NOT_EQUAL | EQUAL |
| PV/pv04_named_block_read | NOT_EQUAL | EQUAL |
| PV/pv05_default_nettype_none | NOT_EQUAL | EQUAL |
| PV/pv06_after_scope_same_name | NOT_EQUAL | EQUAL |
| PV/pv07_select_on_var | NOT_EQUAL | EQUAL |
| PV/pv10_guard_modvar | NOT_EQUAL | EQUAL |
| TE/te01_void_assign | NOT_EQUAL | EQUAL |
| TE/te02_value_expr | NOT_EQUAL | EQUAL |
| TE/te03_cont_assign_tagged | NOT_EQUAL | EQUAL |
| TE/te05_nested_tagged_expr | NOT_EQUAL | STRICT_NOTEQUAL differ:endcol(2) |
| TE/te06_pkg_tagged_expr | NOT_EQUAL | EQUAL |
| TE/te07_task_body | NOT_EQUAL | EQUAL |
| TE/te08_final_tagged | NOT_EQUAL | EQUAL |
| TU/tu01_unpacked_anon_var | NOT_EQUAL | EQUAL |
| TU/tu02_nested_tagged | NOT_EQUAL | EQUAL |
| TU/tu03_class_member | NOT_EQUAL | EQUAL |
| TU/tu04_iface_member | NOT_EQUAL | EQUAL |
| TU/tu05_port | NOT_EQUAL | EQUAL |
| TU/tu06_func_formal_ret | NOT_EQUAL | EQUAL |
| TU/tu07_all_void | NOT_EQUAL | EQUAL |
| TU/tu08_packed_signed | NOT_EQUAL | EQUAL |
| TU/tu09_struct_of_tagged | NOT_EQUAL | EQUAL |
| TU/tu10_untagged_unpacked_ctl | EQUAL | EQUAL |
| TV/tv02_func_value | NOT_EQUAL | EQUAL |
| TV/tv03_partsel_value | NOT_EQUAL | EQUAL |
| TV/tv04_nested_value | NOT_EQUAL | EQUAL |
| TV/tv05_sub_inst_ca | NOT_EQUAL | EQUAL |
| TV/tv06_param_value | NOT_EQUAL | EQUAL |
| TV/tv07_concat_value | NOT_EQUAL | EQUAL |
| TV/tv08_class_value | NOT_EQUAL | EQUAL |

Residue cells (tools/probe/v11u511repro/cases, scripts/run.sh dump-diff line count):

| case | pristine | verified |
|---|---|---|
| CP/cp06_genblk | CMP_NE | CMP_NE dump D22 |
| CP/cp10_struct_pattern_named | CMP_NE | CMP_NE dump D108 |
| CP/cp20_gen_local_lhs | CMP_NE | CMP_NE dump D24 |
| CP/cp21_gen_loop_bound | CMP_NE | CMP_NE dump D22 |
| CQ/cq10_gen_ca | CMP_NE | CMP_NE dump D29 |
| CS/cs04_struct_items | CMP_NE | CMP_NE dump D79 |
| IF/if13_struct_pattern_named | CMP_NE | CMP_NE dump D81 |
| PV/pv08_else_branch_modvar | CMP_NE | CMP_NE dump D2 |
| PV/pv09_false_arm_modvar | CMP_NE | CMP_NE dump D2 |
| TU/tu12_array_of_tagged | CMP_NE | CMP_NE dump D4 |
| TV/tv01_gen_scope_value | CMP_NE | CMP_NE dump D27 |

## Residues, ranked (first differing object, LHS golden; none moved by this pass's laws toward wrong)

1. **Generate-scope definition view drops the pattern** (cp06, cp20, cp21,
   cq10, tv01; 5 cells): the def view of a generate block is emitted from
   syntax (TypeEmit.cpp emitSyntaxExpr, the ConditionalExpression arm emits
   `predicate->conditions[0]->expr` only), so `x matches tagged a 4'd3 ? ..`
   reads `ref_obj (work@top.g.x)` where golden has the vpiMatchOp, and a
   `tagged b d` Rhs is dropped with the gen-scope union_var. Same bytes on
   pristine.
2. **Named-member and whole structure patterns** (if13, cp10, cs04; 3
   cells): `'{p: .a, q: 4'd2}`, `'{4'd1, .w}` as a whole pattern or item;
   patternShape403 abstains; golden writes Surelog's own mangling
   (`ref_obj (work@top.p.q)` bound to an implicit net).
3. **A module variable read named like an enclosing pattern variable**
   (pv08 else branch, pv09 false arm; 2 cells, vpiActual only): Surelog's
   late binding skips any read whose NAME an enclosing if/if_else/case_item/
   conditionOp pattern declares (UhdmWriter.cpp:3337-3369, the skip at :3380),
   so the module variable read outside the pattern's scope is unbound; ours
   binds it (slang resolves it to the module variable). pv01, pv06 (reads in
   default items / after the if) are EQUAL.
4. **Unpacked array of a tagged union** (tu12; 1 cell): elab `union_var`
   vs our `logic_var` for `u arr [2]`.
5. STRICT_NOTEQUAL: cp04 (net-decl-assign Rhs reference to a union variable
   bound to `logic_net`, depth), te05 (nested tagged EXPRESSION
   `tagged a (tagged q d)`: the inner tagged_pattern ends at the member name
   in golden, endcol).
6. The implementer's residues pv02_in_function, ts07_param_port and the three
   endcol STRICT_NOTEQUAL rows (§ taggedUnionElabSpan137) are unchanged.

## Fence

No fenced test was opened, run or copied. Every row list was built by
scripts/lists.py (fenced names read from the FENCED= line, dropped by word
boundary before any open, never printed). One breach to report: while
looking for how tests/sweep.sh handles the fence, the verifier printed
tests/FENCED.md in its own tool output (the file holds the names); nothing
was run or opened from it.

## Scripts (tools/probe/v11u511repro/scripts; paths are the verifier's scratch)

run.sh (golden once per case, dump diff + uhdm-cmp per binary), sw.sh (output
md5 per switch config + trace), allnine.sh, u2rsw.py (uhdm2rtlil replay from
the harness cmds.txt), lists.py (fenced-free row lists).
