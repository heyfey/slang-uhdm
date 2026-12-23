# v11u560repro — verifier of pass 560

Verdict: **ACCEPT** (no verifier fix; no pristine-right, patched-wrong cell found).

Matrix slang v12.2, Surelog and UHDM v1.92, uhdm2rtlil v0.71. Direction
everywhere: LHS, `-`, golden = Surelog; RHS, `+` = ours.

## Applying the patch

The implementer's patch was written on an older base. Applied with
`git apply -3` on the base that holds passes 556, 557, 558, 559 and 561: the
source hunks of src/EmitHelpers.h, src/ParamEmit.cpp and src/TaskFuncEmit.cpp
applied cleanly; src/law/LawState.h conflicted at the end of the file (pass
559's section and pass 560's section both appended). Resolved by keeping both
sections, pass 559 first; braces balance. Nothing else changed in the
implementer's source.

## Decoding check (Surelog v1.92 source)

- § unitImpPkgVarTsNoInst560: `NetlistElaboration::elabSignal` takes
  `fC = sig->getFileContent()` (the file of the signal's declaration, the root
  file for an included one) and compiles the typespec in that FileContent's
  scope with no instance when `sig` is on `fC->getSignals()`
  (NetlistElaboration.cpp:2210-2231). Packages are compiled in dependency
  order before `FunctorCompileFileContent` (CompileDesign.cpp:1725-1734), so
  the file-scope `importPackage` (CompileFileContent.cpp:82-92) pushes the
  package's complete signal list (its own plus those its package-scope
  imports pushed, CompileHelper.cpp:183-190; an explicit import filters by
  name), whatever the order of import and package in the file. Imports
  inside module, interface, program, class, package, function and task
  declarations are below the walk's stop points
  (CompileFileContent.cpp:58-67) and do not count. The implementer's
  condition (`unitImpPkgVarNoInst560`: a compilation-unit import in the
  package's root file that reaches the package through wildcard imports or
  explicit imports of the same name) is that rule.
- § unitDpiImportListed560: CompileFileContent.cpp:103-120. Measured on a C
  identifier (`import "DPI-C" c_add = function ...`), with and without
  `pure`/`context`: EQUAL.
- § dpiPureStamped560: CompileStmt.cpp:2199-2203 (`setFuncTaskQualifiers`),
  module, package, interface and program scope: EQUAL.
- § unitOobTaskOnDesign560: CompileFileContent.cpp:122-130.

## Reproduction (verifier's own build of base + patch)

- Implementer grid (15 cases under tests/probe/r11u560repro, 18 under
  tools/probe/r11u560repro): every verdict in its README table reproduced
  (pristine and patched).
- Target list (53 rows): 43 EQUAL, 2 STRICT_NOTEQUAL, 8 NOT_EQUAL on the
  patched binary: as claimed.
- Switch-off identity: with `R11U560_OFF=1` the patched binary writes the
  pristine binary's bytes (md5) on 116 cases: the 53 targets, the 32
  unpredicted probe movers and the implementer's 33 grid cases (overlaps
  counted once). 0 differ.

## Attribution of the movers the implementer did not predict

Each law switched off alone (`R11U560_<LAW>_OFF=1`); the law named is the
only one whose switch moves the case back to NOT_EQUAL.

| law | movers |
|---|---|
| § unitImpPkgVarTsNoInst560 | r11u432repro EB/eb01 eb03 eb07 eb09 eb10; r11u468repro SP/sp02 sp05 sp08; r11u469repro evidence/sister EU/eu01 eu02; v11u432repro VE/ve03 ve05; v11u456repro VR/vr08 VT/vt08; v11u468repro VS/vs02 vs04 vs10 vs11 vs12 vs13 vs15; the five NOT_EQUAL to STRICT_NOTEQUAL changes (r11u226verify V/v01_assoc_struct_unitcls, v11u219repro V/v01_fixed_enum_arr, r11u468repro SP/sp07, v11u432repro VE/ve08 ve11); sv-tests generated/hdlconv_std2017/hdlconvertor_std2017_p600.sv |
| § unitDpiImportListed560 | r10buvm13repro/a7_dpi13; Surelog DelayAssign (both modes; a file-scope `import "DPI-C"`); sv-tests generated/easyUVM/top.sv |
| § unitOobTaskOnDesign560 | r11u208verify SS/s05; r11u414repro TA/ta01; v11u412repro VD/vd04; v11u462repro VA/va01; v11u494repro VA/va26_extern_method; sv-tests generic/member/class_member_test_2, 3, 4, 6, 7, 8, 9 |
| § dpiPureStamped560 | none of the unpredicted movers (its cases: UD/ud03, ud05 and this pass's VD/d05, d10) |

## Attack grid

Driver: `grid2.sh <out> <case-dir>...` (`BINS="name=binary ..."`,
`SLFLAGS`, `SUFLAGS`; a case with a `FILES` file is compiled from those
files in order). Run in three modes: the probe mode (`-sv`, `--single-unit`),
separate units (no `--single-unit`), and Surelog `-fileunit`; the verdicts
were the same in all three.

Cases that are EQUAL on the patched binary and NOT_EQUAL on pristine are
under tests/probe/v11u560repro/cases (46 cases, probe harness: 46 EQUAL
patched, 46 NOT_EQUAL pristine):

| group | axis | cases |
|---|---|---|
| VA | import after the module, two packages and one import, a package with a net, import unused, explicit transitive (`q` imports `p::a`, file imports `q`), an explicit import of another name in the importer (`import p::w` in `q`; `p::v` keeps the stamp), an import before another package, package in an included file, import in an included file, a variable inside the package from an included file, two importers of one package, a file-scope class and a package class using the variables | a01 a02 a12 a15 a17 a18 a22 a23 a24 a26 a28 a31 a32 |
| VT | one variable per case: bit, byte, shortint, longint, time, integer, signed vector, packed 2-D, real, realtime, string, `var logic`, const, inline enum, class handle, parameterized class handle, queue of class handles, fixed unpacked int, fixed 2-D, initialized vector | t01-t08 t10 t11 t14-t17 t28 t29 t32 t38 t39 t41 |
| VD | file-scope DPI with a C identifier, pure + C identifier, context task with C identifier, every direction and a default, called from a class, declared after its use, chandle/string/byte/real returns, order among `$unit` tasks and functions; `pure` at package, interface, program and module scope, with a C identifier | d01 d02 d04 d06-d09 (unitDpiImportListed560), d05 d10 (dpiPureStamped560) |
| VO | interleaved out-of-body tasks and functions of two classes with `$unit` tasks and functions, a class-scoped return type and argument, virtual override with `super`, static task (uncalled), pure virtual prototypes in a virtual class | o04 o05 o06 o08 |

Cells of the type grid that are NOT_EQUAL on both binaries
(shortreal, event, chandle, enum with an explicit base, unpacked struct,
packed union, typedef-typed containers, type parameter, typedef'd class
handle, dynamic/associative/queue of int, initialized struct or typedef,
initialized queue): for each, the vpiInstance of every `p::` typespec was
read with an id dump and compared with golden. Every stamp the patch changes
is changed to golden's value; the remaining differences are present on the
pristine binary already (no typespec at all on a shortreal or chandle
variable in golden; the enum base typespec; a typedef'd class handle's
`unsupported_typespec (CT)`; a class's copy of a typedef-typed package
variable; the type parameter's typespec keeps the package in golden).
Controls (the same declarations with the import inside the module) give the
same verdict on both binaries.

Multi-file and residue cases (tools/probe/v11u560repro/cases):

| case | pristine | patched | note |
|---|---|---|---|
| PA/a20_mf_other_file (import in another file) | EQUAL | EQUAL | stamp kept, as Surelog |
| PA/a21_mf_both (import in both files) | NOT_EQUAL | EQUAL | |
| PA/a25_unit_class_mf | EQUAL | EQUAL | |
| PA/a29_mf_importer_elsewhere (importer and its file import in another file) | NOT_EQUAL | EQUAL | |
| PA/a30_mf_import_importer (package's file imports a package of another file that imports it) | NOT_EQUAL | NOT_EQUAL | every stamp equals golden; residue: golden materializes the cross-file imported `c` in `top` (not this law) |
| PA/a06_export_chain | NOT_EQUAL | NOT_EQUAL | `export p::*`: golden writes four `q::a` (and `q::b`) typespec references, two without vpiInstance and two with `q`; ours writes two (pristine: both with `q`; patched: both without). The count differs on both binaries; which golden copy each of ours corresponds to was not decoded. Not proven either way for the law; a residue of the export shape |
| PA/a10_class_handles, a11_type_param | NOT_EQUAL | NOT_EQUAL | pre-existing (typedef'd class handle, type parameter, a class's copy of a typedef-typed variable) |
| OA/o07_static_call_fn | NOT_EQUAL | STRICT_NOTEQUAL | a static out-of-body method called as `C::m()` from a module: golden's design entry has full name `work@top.C::m` (functions as well as tasks: § unitOobFuncOnDesign402's residue, now shared by tasks) |
| OA/o02_param_class | NOT_EQUAL | NOT_EQUAL | out-of-body task of a parameterized class: golden `unsupported_typespec (T)` for the argument type, ours `int_typespec` (pre-existing for functions) |
| DA/d11_unit_dpi_from_unit_task | NOT_EQUAL | NOT_EQUAL | the implementer's UT residue: inside a `$unit` task the arguments of a call are unbound in ours |
| DA/d03_export (in scratch only) | NOT_EQUAL | NOT_EQUAL | a file-scope `export "DPI-C"`: our `$unit` function takes the export's span and access type; pre-existing |

## Full gate

One full `tests/sweep.sh` run (all five stages) on the verified binary
(base + the implementer's patch, no verifier change), exit 0, law index
current. Its committed baselines are those before passes 559 and 561, so
their movers show too; they are listed apart.

    probe       regressions=0 conversions=87 changes=5 only-fresh=183
    surelog     regressions=0 conversions=2 changes=0
    uhdm2rtlil  regressions=0 conversions=2 changes=0
    downstream  regressions=0 (DIVERGENT=16 EQUIVALENT=52 IDENTICAL=1388, not excused=0)
    svtests     regressions=0 conversions=11 changes=0

Pass 560: probe 70 conversions (the implementer's 43 targets and its 27
other cases, attributed above), 5 changes NOT_EQUAL to STRICT_NOTEQUAL (the
five named above), 61 fresh cases all EQUAL (15 of the implementer, 46 of
this verifier); Surelog DelayAssign in both modes; sv-tests easyUVM/top.sv,
class_member_test_2, 3, 4, 6, 7, 8, 9 and hdlconvertor_std2017_p600.

Passes 559 and 561 (not this pass): probe r11u148share E/e05_local_unpk_arg,
r11u411repro TC/tc01-tc06, v11u411repro VT/vt01-04, vt07-11, v11u224repro
HX/hx07 and their 122 fresh cases; uhdm2rtlil func_local_array (both
modes); sv-tests chapter-8 8.8--typed_constructor.sv and
8.8--typed_constructor_param.sv.
