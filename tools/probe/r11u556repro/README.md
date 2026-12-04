# r11u556repro — the `$unit` declarations Surelog v1.92 moved

Implementer pass 556 on the matrix slang v12.2, Surelog and UHDM v1.92,
uhdm2rtlil v0.71. No independent verifier has run on this pass yet (the
verify-pass of slot B follows it).

Direction in every diff below: LHS, `-`, golden = Surelog; RHS, `+` = ours.

## The question

Between v1.88 and v1.92 Surelog changed how it treats file-scope (`$unit`)
declarations (third_party/Surelog commits `4bd606ca4b`, `7cc46e4a6d`,
`36d9a5bcbe`, `c7ac0a6abe`). 112 probe cases and two Surelog/uhdm2rtlil rows
left EQUAL because the goldens moved. Which v1.88 behaviours did v1.92
replace, and with what?

## The laws

### § unitVarImportedSignal556 — switch `R11U556_UNITVARIMPORT_OFF`

Source: `CompileModule::importUnitScopeSignals_`
(src/DesignCompile/CompileModule.cpp:254-302, called at :178 for a module and
:201 for an interface, commit 4bd606ca4b); typedef-typed and net declarations
at file scope compiled onto the FileContent by CompileFileContent.cpp:141-152
(commit 7cc46e4a6d).

Rule: every module and interface definition (not a program) gets, as one of
its own signals, each file-scope signal whose NAME occurs as any identifier
token in the definition's text, unless the definition declares a port or a
module-level net/variable of that name. The scan is lexical: a struct member
name (`s.label`), a shadowing function local, a reference inside a generate
block or a class all import the name. Candidates are the own file's signals
first, then every other file's; a name declared in two other files (not in
the own file) is ambiguous and dropped. The imported signals follow the
definition's own signals in NAME order (a `std::set`), after every port
group and before the nets a connection mints. They are elaborated exactly
as a module variable declared at the file-scope declaration: the def view
lists a `logic_net` with its typespec, the elaborated view the typed
variable with its initializer, and every reference binds to them.

Implementation: `unitVarImports556` (src/EmitHelpers.h) computes the list
(cached per definition in `unitVarImportCache556`, src/law/LawState.h);
`collectNetOrder` takes it as an extra group, so the four net listings (module
and interface, def and elaborated) emit it through the generic declaration
path. It supersedes on this matrix § unitVarRefMintsNet418,
§ unitVarNestedScopeAbstain418v, § ifcUnitVarRefMintsNet424 and
§ unitVarNetSourceOrder420 (v1.88 never elaborated the variable and
late-bound a wire at the first reference): the 418 and 424 walks abstain on an
imported symbol, so no wire is minted and 420 has nothing to move. The old
laws stay in the source with their switches (they still describe a program,
which v1.92 does not import into).

### § unitVarNamesakeBinds556 — switch `R11U556_UNITVARBIND_OFF`

The imported signal sits in the module's own Variables()/Nets(), so
`CompileHelper::bindVariable`'s by-name walk finds it like a module-body
declaration: a generate-local continuous-assignment target that shares its
name binds to it and its Rhs is sized to it (golden r11u418repro UV/uv13:
`work@top.g.un` -> `logic_var work@top.un`; r11u75repro grid/w8_unitname:
constant UINT:44 size 8). `unitImportFind556` answers the module-body lookup
where `Scope::find` misses, at the five sites that model that walk
(§ caLhsBindsUpScopes269, § genCaLhsGenLocal113's fence, the 118 namesake
walk, the 71 width walk, § caGenScopeLhsNamesakeBind74).

### § unitTaskListed556 — switch `R11U556_UNITTASKLISTED_OFF`

Source: CompileFileContent.cpp:66 adds `paTask_declaration` to the collected
kinds and :122-130 compiles a `$unit` task with `compileTask(..., false)`
(commit 36d9a5bcbe). The design's vpiTaskFunc lists `$unit` tasks with the
functions in source order (supersedes § unitTaskNotListed408), and a `$unit`
task carries no vpiMethod where a `$unit` function does (isMethod false;
golden r11u408repro UT/ut04: `twice` vpiMethod 1, `t2` none).

## Grid (cases/; equal cases moved to tests/probe/r11u556repro/cases)

Run with `grid.sh <out> <case-dir>...` (`SLANG_UHDM` names the binary).

| case | what it pins | pristine | pass 556 |
|---|---|---|---|
| UA/ua01_order | ports, body vars, two imports in NAME order (zz, aa -> aa, zz) | NOT_EQUAL | EQUAL |
| UA/ua02_gen | reference inside a generate block only: imported; gen ref unbound | NOT_EQUAL | EQUAL |
| UA/ua03_shadow_fn | only reference shadowed by a function local: still imported | NOT_EQUAL | EQUAL |
| UA/ua04_member | name only as a struct member: still imported | NOT_EQUAL | EQUAL |
| UA/ua05_write | procedural write of `bit failed` | NOT_EQUAL | EQUAL |
| UA/ua06_two_mods | two instances, a module declaring its own name | NOT_EQUAL | EQUAL |
| UA/ua07_typedef | typedef-typed `$unit` variable (7cc46e4a6d) | NOT_EQUAL | EQUAL |
| UA/ua08_ifc | interface and module | NOT_EQUAL | EQUAL |
| UA/ua09_noinit | no initializer, continuous read | NOT_EQUAL | EQUAL |
| UA/ua10_unref | never referenced: nothing imported (control) | EQUAL | EQUAL |
| UA/ua11_gen_decl | a generate block declares the name: still imported | NOT_EQUAL | EQUAL |
| UA/ua12_program | a program is not imported into (old 418 wire kept; control) | EQUAL | EQUAL |
| UA/ua14_class | only reference inside a class in the module | NOT_EQUAL | EQUAL |
| UA/ua17_tf_formal | task formal of the same name | NOT_EQUAL | EQUAL |
| UA/ua18_array_struct | struct and unpacked-array variables | NOT_EQUAL | EQUAL |
| UA/ua19_mod_order | imports after a declaration-only port, before a minted net | NOT_EQUAL | EQUAL |
| UA/ua23_nonansi_plain | non-ANSI ports, two imports | NOT_EQUAL | EQUAL |
| UN/un01_gen_namesake | gen-local variable target binds the imported namesake | NOT_EQUAL | EQUAL |
| UN/un03_no_namesake | control: no namesake | NOT_EQUAL | EQUAL |
| UT/ut01_task_only | a `$unit` task is listed | NOT_EQUAL | EQUAL |
| UT/ut02_func_task_func | source order with functions | NOT_EQUAL | EQUAL |
| UT/ut03_static_task_unused | an uncalled static task is listed | NOT_EQUAL | EQUAL |

## Residues (cases under tools/probe/r11u556repro/cases)

| case | first differing object (golden vs ours) |
|---|---|
| UA/ua13_param_same | a module `localparam label` beside `$unit int label`: Surelog imports (a parameter is no signal) and binds the module's `$display(label)` ref_obj to the imported logic_net; ours binds the parameter (slang's lookup). |
| UA/ua15_portname | the name only as a named connection `.label(v)`: uhdm-cmp equal under the law (NOT_EQUAL on pristine); STRICT_NOTEQUAL at #34 (golden ref_obj `label` work@top.u.label, ours ref_obj `v`), which the same source without the `$unit` variable also shows on pristine: not this law. |
| UA/ua16_unit_net | a file-scope `wire w = 4'd5;`: golden's elaborated view carries the net-declaration-assignment cont_assign (vpiNetDeclAssign 1); ours has none. |
| UA/ua20_explicit_port, UA/ua22_typed_var_port | fail the same way with no `$unit` variable at all on pristine (explicit-port net typespec; directionless-var port order): not this law. |
| UA/ua21_strength_port | elaborated `assign p = u1[0];` golden folds the initialized variable's bit to constant 1'b1; ours keeps the def-view cont_assign. The same happens with a module-local `int u1 = 1;` on pristine: not this law. |
| UN/un02_gen_namesake_repl (= v11u269repro VB/vb03_unit_var) | a gen-local NET target named like the imported `$unit` variable: golden binds the Lhs ref_obj to `logic_var work@top.u.w` and leaves the replication operand unparented; § caGenScopeLhsNamesakeBind74 refuses a Net target. |

Not reached by this pass (other v1.92 rules, measured first divergences):

- File-scope `import p::*` package-variable copies (r11u468repro IU, v11u468repro
  VI, r11u477repro RF, r11u403repro FE, v11u403repro VI, r11u465repro LV,
  v11u465repro VL, v11u459repro VF, r11u214dec E/k01, r11u226verify V/v01,
  r10uvm223repro a8_unit): uhdm-cmp `LHS: <null>` against `package p`; the
  difference is the multiplicity of the package's variable/typespec copies in
  the unreachable tail (golden 6 `int_var (p::v)`, ours 4 in r11u468 IU/iu01).
- File-scope `import "DPI-C"` (r11u245repro US/u20_dpi_extern, v11u416repro
  VO/vo06_dpi_between): v1.92 compiles it (CompileFileContent.cpp:103-120),
  lists the function on the design's vpiTaskFunc and links the call's
  vpiFunction; ours lists nothing.
- Out-of-body class methods at file scope (r11u402repro UO/uo03, v11u402repro
  VO/vo04, r11u432repro TN/tn08, tn11, v11u408repro VT/vt09, v11u410repro
  VO/vo03, r11u301repro PV/v07_dpi_ctl, v11u299repro VU/vu21): first object
  the class's Variables/Methods listing.
- `$unit::name` references (c7ac0a6abe; Surelog UnitScopeReferences,
  uhdm2rtlil lrm_unit_scope): first divergence `logic_net work@dut.z`
  (`output $unit::word_t z`) golden no vpiNetType, ours 36; then the
  `$unit::unit_mix(...)` func_call span and the `$unit::UNIT_K` ref_obj.
- r10vbuvm31repro/gv31a6 (NOT_EQUAL -> STRICT_NOTEQUAL under the law): the
  `int ud_empty[] = {};` initializer's array_var full name (golden
  work@v31m6.ud_empty, ours empty); a module-local `int d[] = {};` shows the
  same on pristine, so it is not a `$unit` rule.
- r11u424repro UI/ui11: STRICT_NOTEQUAL on the assertion action block's
  `begin` full name (golden work@top.d, ours work@m); the same with a
  module-local `label` on pristine, so it is not a `$unit` rule.

## Measurements

Switch-off identity: with `R11U556_OFF=1` the pass binary writes the pristine
binary's bytes on all 22 cases of this pass and six cases of the superseded
laws (28 of 28 byte-identical).

Final full gate (`tests/sweep.sh`, one run, all five stages, frozen pass
binary):

    probe       regressions=0 conversions=71 changes=2 only-fresh=22
    surelog     regressions=0 conversions=0 changes=0
    uhdm2rtlil  regressions=0 conversions=0 changes=0
    downstream  regressions=0 (DIVERGENT=16 EQUIVALENT=53 IDENTICAL=1387)
    svtests     regressions=1 conversions=4 changes=0

- probe conversions: 65 of the 113 target cases, and six other cases of the
  rows Surelog v1.92 moved, all `$unit` variables or tasks
  (r10uvm148repro/g148_b_scope, r11u426repro CV/cv05, v11u224repro LX/ld06,
  v11u424repro VI/vi13, v11u429repro VB/vb24, v11u481repro VA/va50).
  only-fresh: the 22 cases of this pass, all EQUAL.
- probe changes, both toward golden: r10vbuvm31repro/gv31a6 and
  r11u424repro UI/ui11, NOT_EQUAL -> STRICT_NOTEQUAL (residues above).
- svtests conversions: hdlconvertor_std2017 p230, p332, p530, p728 (`$unit`
  tasks, § unitTaskListed556).
- svtests REGRESSION chapter-5/5.6.4--compiler-directives-debug.sv is not this
  law: the pristine binary writes the byte-identical database on the same
  command.  The row reads `` `__FILE__ ``: in the agent worktree
  `third_party/sv-tests` is a symlink, Surelog expands the path as given and
  slang the resolved one (golden decompile under `.../wt/B/third_party/...`,
  ours under the main checkout).  On the main checkout the two paths agree.
