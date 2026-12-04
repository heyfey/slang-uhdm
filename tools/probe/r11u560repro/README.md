# r11u560repro — the file-scope rules of Surelog v1.92 that pass 556 left open

Implementer pass 560 on the matrix slang v12.2, Surelog and UHDM v1.92,
uhdm2rtlil v0.71. No independent verifier has run on this pass yet.

Direction in every diff below: LHS, `-`, golden = Surelog; RHS, `+` = ours.

## The question

Pass 556 decoded the `$unit` variable import and the `$unit` task listing of
v1.92.  What did v1.92 change for the other file-scope declarations: package
imports at file scope, DPI imports, out-of-body class methods, `$unit::`
references?  Target: 53 probe cases (EQUAL against v1.88's goldens, NOT_EQUAL
after the pin move and after pass 556), plus seven sv-tests rows the master
named (generic/member/class_member_test_2, 3, 4, 6, 7, 8, 9) and
generated/easyUVM/top.sv.

Measuring tool (not part of the gate): a 10-line program linked against UHDM
that prints `visit_designs` with `vpi_show_ids(true)`, so that a ref_typespec's
vpiActual can be followed to the typespec object and its vpiInstance read (the
dump prints a referenced typespec on one line; uhdm-cmp's `typespec::Compare`
reads `Instance()`).

## The laws

### § unitImpPkgVarTsNoInst560 — switch `R11U560_PKGVARNOINST_OFF`

Source: a file-scope `import p::*` / `import p::v` runs
`CompileHelper::importPackage` on the FileContent
(src/DesignCompile/CompileFileContent.cpp:82-92), whose Nets arm
(CompileHelper.cpp:183-190) pushes the package's own Signal objects onto the
FileContent's signal list.  v1.92's `NetlistElaboration::elabSignal`
(NetlistElaboration.cpp:2210-2231, commit 7cc46e4a6d) compiles the typespec of
any signal found on its own FileContent's list in the FileContent's scope with
no instance, so `compileTypespec`'s closing stamp (CompileType.cpp:2416-2418)
writes the FileContent's (null) instance instead of the package.

Rule (golden grid PI): the vpiInstance of a package variable's typespec is
null when the variable's home package P is written in the same root file as a
file-scope import that pushes the variable — an import of P itself (wildcard,
or explicit naming the variable), or of a package that imports P (transitively,
at package scope).  It holds in P's ELABORATED copy (topPackages; the
definition copy holds cloned signals and keeps the stamp) and in BOTH copies of
any other package that lists the shared signal through its own import
(v11u465repro VL/vl04: `a::pa` null in allPackages and topPackages, `h::pa`
null in topPackages only).  A typedef name (the element's, through unpacked
dimensions) resolves to the typedef's own typespec and keeps the stamp
(PI/pi03: `T t`, `E e`, `S st` keep it; `C h`, `int`, `logic [3:0]`, `string`,
`real`, `integer` lose it); a container's element and an associative index
typespec lose it (PI/pi08).  The module copies already carried no instance.

Implementation: `unitImpPkgVarNoInst560` (src/EmitHelpers.h) decides;
`emitPackageVar` (src/ParamEmit.cpp) sets `pkgVarNoInst560()`
(src/law/LawState.h) for the duration of the variable and the four vpiInstance
stamps (scalar, dynamic element, associative index, fixed-array element) read
it.  No earlier law is superseded: it narrows the stamp of
§ caPkgListingIsTheSignalVector79's listing and of the import clones.

### § unitDpiImportListed560 — switch `R11U560_UNITDPI_OFF`

Source: CompileFileContent.cpp:103-120 (commit 36d9a5bcbe) compiles a
file-scope `import "DPI-C"` prototype onto the FileContent
(`compileFunctionPrototype` / `compileTaskPrototype`, `insertFunction` /
`insertTask`).  The design's vpiTaskFunc lists it in source order with the
`$unit` functions, and a call links it (golden v11u416repro VO/vo06: pf, cf,
F; `cf(3)` -> function cf).  The prototype compilers never set vpiMethod
(CompileStmt.cpp:2329/2518/2713 are the body compilers), so the listed entry
carries none (UD/ud01).  Supersedes on this matrix the v1.88 rule "a DPI import
declared at compilation-unit scope is not in the model" (the `continue` in
emitTaskFuncs, kept with this switch).  A call written in a `$unit` function
body before the import is still the no-link arm (§ unitFwdCallNoLink403's
order).

### § dpiPureStamped560 — switch `R11U560_DPIPURE_OFF`

Source: `CompileHelper::setFuncTaskQualifiers` walks the DPI header's keywords
and its Pure_keyword arm stamps vpiDPIPure (CompileStmt.cpp:2199-2203), at
module scope and at file scope alike.  We never wrote it for a DPI import
(UD/ud05: module-scope `import "DPI-C" pure function` NOT_EQUAL on pristine,
`-|vpiDPIPure:1`).

### § unitOobTaskOnDesign560 — switch `R11U560_UNITOOBTASK_OFF`

Source: v1.92 compiles every file-scope task_declaration
(CompileFileContent.cpp:66, :122-130, commit 36d9a5bcbe); an out-of-body
`task cls::t ... endtask` is one, so it joins the out-of-body functions on the
design's vpiTaskFunc, named `cls::t`, in source order, no vpiMethod (golden
r11u402repro UO/uo03, UO/uo01, uo02 here).  A constructor
(class_constructor_declaration, not collected) is still listed nowhere
(UO/uo03_ctor).  Extends § unitOobFuncOnDesign402 to tasks; supersedes the
task half of § unitOobDefsNotInClass402's "a TASK is listed nowhere".

## Grid

Equal cases are under tests/probe/r11u560repro/cases; residues and controls
of residues stay under tools/probe/r11u560repro/cases.  Run with
tools/probe/r11u556repro/grid.sh <out> <case-dir>... (`SLANG_UHDM` names the
binary).

| case | what it pins | pristine | pass 560 |
|---|---|---|---|
| PI/pi01_int | wildcard import, same file | NOT_EQUAL | EQUAL |
| PI/pi03_types_ctl | control: import inside the module | EQUAL | EQUAL |
| PI/pi04_mod_import | control: import inside the module | EQUAL | EQUAL |
| PI/pi05_other_pkg | only the imported package changes | NOT_EQUAL | EQUAL |
| PI/pi07_init | initialized variables | NOT_EQUAL | EQUAL |
| PI/pi11_transitive | file imports a, a imports h | NOT_EQUAL | EQUAL |
| PI/pi12_home_import_shared | file imports h, a imports h | NOT_EQUAL | EQUAL |
| UD/ud01_dpi_fn | file-scope DPI function, call linked, no vpiMethod | NOT_EQUAL | EQUAL |
| UD/ud02_dpi_task | file-scope DPI context task | NOT_EQUAL | EQUAL |
| UD/ud03_dpi_unused | uncalled pure DPI function: listed, vpiDPIPure | NOT_EQUAL | EQUAL |
| UD/ud04_dpi_order | source order among `$unit` functions | NOT_EQUAL | EQUAL |
| UD/ud05_mod_pure_ctl | module-scope pure DPI: vpiDPIPure | NOT_EQUAL | EQUAL |
| UO/uo01_task | out-of-body task listed on the design | NOT_EQUAL | EQUAL |
| UO/uo02_task_fn_order | task and function in source order | NOT_EQUAL | EQUAL |
| UO/uo03_ctor | constructor not listed, task listed | NOT_EQUAL | EQUAL |

Target list (53 cases): 43 EQUAL on the pass binary (see the gate below).

## Residues (first differing object, golden vs ours)

Under tools/probe/r11u560repro/cases:

- PI/pi02_explicit, PI/pi09_typedef_explicit: an EXPLICIT file-scope import
  (`import p::v;`) materializes `v` in every module of the file (golden def
  view `logic_net work@top.v`; pi09: typed `unsupported_typespec (T)` since T
  is not imported); we materialize only wildcard imports.  Not a v1.92 change
  (importPackage has done it all along); not measured further.
- PI/pi03_types: the package's class `C` lists the package's typedef-typed
  signals too (`p::C::t`, `p::C::st`) when the package is imported at file
  scope (golden class_defn p::C vpiVariables); ours lists the plain ones only.
- PI/pi06_param_dep, pi10_param_dep_wild (and their control pi06_ctl,
  NOT_EQUAL on pristine without any file import): the `W-1` range of a package
  variable; a pre-existing difference.  PI/pi08_arrays (control pi08_ctl
  NOT_EQUAL on pristine): `array_var p::q` shape, pre-existing.
- US/us01..us04 (`$unit::name`, commit c7ac0a6abe; Surelog UnitScopeReferences
  and uhdm2rtlil lrm_unit_scope): three rules, not landed:
  us02 `output $unit::word_t z` is a logic_var with no vpiNetType in golden
  (a Class_scope type makes elabSignal's isNet false, NetlistElaboration.cpp
  :2180, as `p::word_t` does — control us07 EQUAL), ours a logic_net with
  vpiNetType 36; us03 `$unit::UNIT_K` is a ref_obj `UNIT_K` spanning the bare
  name (4:25-4:31) with no vpiActual (compileExpression of the Class_scope_name
  node), ours spans 4:18 and binds the parameter (control us05 EQUAL); us04
  `$unit::unit_mix(a)` func_call spans 6:14-6:19 in golden and the listed
  `$unit` function's full names read `work@dut.unit_mix` (STRICT_NOTEQUAL;
  control us06 EQUAL).
- UT/ut01, ut02 (= v11u408repro VT/vt02): inside a `$unit` task, the argument
  of a call to another `$unit` task binds the caller's formal in golden
  (`ref_obj outer.o` -> `io_decl o`); ours leaves it unbound.  The same two
  tasks in a module are EQUAL on pristine (UT/ut03_mod_ctl).  The site that
  leaves the `$unit` case unbound was not found.

Target cases still not equal on the pass binary:

| case | first differing object |
|---|---|
| r11u214dec E/k01_unitclass, v11u403repro VI/vi06_assoc_array, v11u465repro VL/vl24 | the class copy (§ unitInclClassImports468) of a package associative array of class handles: golden's `class_typespec (W)` spans the whole declaration (4:1-4:12 `W a[string]`), ours the type name (4:1-4:2) |
| r11u226verify V/v01_assoc_struct_unitcls, v11u219repro V/v01_fixed_enum_arr | STRICT_NOTEQUAL: a multi-line package typedef's struct/enum typespec ends at the typedef's end in golden (endline), at its first line in ours |
| r11u245repro US/u20_dpi_extern | the listed DPI function's return var: golden `int_var (c_f.ui_t)` at the typedef name 5:25, ours `int_var (c_f)` at the typedef's own `int` 3:9 (a `$unit` typedef return type of a DPI prototype) |
| v11u424repro VP/vp06 | `unsupported_typespec (C::T)`: golden leaves a class-scoped typedef of an out-of-body return type unresolved, ours resolves it |
| v11u113repro brk2/a21_unit_var | a `$unit` variable `logic [P:0] uv` with a `$unit` parameter P: golden's range constant is size 32 with P's typespec, ours size 64 untyped |
| v11u269repro VB/vb03_unit_var | (pass 556's un02) a gen-local NET target named like the imported `$unit` variable: golden binds `logic_var work@top.u.w`; § caGenScopeLhsNamesakeBind74 refuses a net target |
| v11u408repro VT/vt02 | UT above |

## Measurements

Switch-off identity: with `R11U560_OFF=1` the pass binary writes the pristine
binary's bytes on all 86 cases (the grid and the 53 target cases).

sv-tests (filter run on the pass binary): generated/easyUVM/top.sv and
generic/member/class_member_test_2, 3, 4, 6, 7, 8, 9 DIFFERENT -> EQUAL.

Final full gate (`tests/sweep.sh`, one run, all five stages, the frozen pass
binary; the committed baselines are those of 7787f1d4f, so pass 556's movers
appear too and are separated below by the base gate of slot B):

    probe       regressions=0 conversions=141 changes=7 only-fresh=62
    surelog     regressions=0 conversions=2 changes=0
    uhdm2rtlil  regressions=0 conversions=0 changes=0
    downstream  regressions=0 (DIVERGENT=16 EQUIVALENT=53 IDENTICAL=1387)
    svtests     regressions=0 conversions=34 changes=0

The sweep exited 1 on one line only, `law index STALE` (tests/LAWS.md was
regenerated before this README was written; the index is the master's to
regenerate at landing and is not in the patch).

This pass's movers (pass 556's 71 conversions, 2 changes, 47 cases and 4
sv-tests conversions removed):

- probe: 70 conversions, the 43 target cases above and 27 cases of the same
  shapes (r10buvm13repro/a7_dpi13, r11u208verify SS/s05, r11u414repro TA/ta01,
  r11u432repro EB/eb01 eb03 eb07 eb09 eb10, r11u468repro SP/sp02 sp05 sp08,
  r11u469repro evidence/sister EU/eu01 eu02, v11u412repro VD/vd04,
  v11u432repro VE/ve03 ve05, v11u456repro VR/vr08 VT/vt08, v11u462repro
  VA/va01, v11u468repro VS/vs02 vs04 vs10 vs11 vs12 vs13 vs15, v11u494repro
  VA/va26_extern_method); 5 changes, all NOT_EQUAL -> STRICT_NOTEQUAL
  (r11u226verify V/v01_assoc_struct_unitcls, v11u219repro V/v01_fixed_enum_arr,
  r11u468repro SP/sp07, v11u432repro VE/ve08, ve11); the 15 cases of this pass
  (only-fresh), all EQUAL.
- surelog: DelayAssign, both modes (a file-scope DPI import).
- svtests: 30 conversions: generic/member/class_member_test_2, 3, 4, 6, 7, 8,
  9 and generated/easyUVM/top.sv (the rows the master named), 21
  chapter-16 `*-uvm.sv` rows and hdlconvertor_std2017_p600.
