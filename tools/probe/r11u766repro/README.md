# Pass 766 (implementer): ibex_top_tracing and ibex_top to EQUAL

Base: the local commit afb208d10f (f7941e39d plus pass 764 as verified),
Surelog and UHDM v1.96. Targets: uhdm2rtlil ibex_top_tracing and ibex_top,
both gate modes (goldens from the cache; Surelog was never run on them, on
Earlgrey_0_1 or on any other suite row). Every cell was run in both modes
(default and `-elabuhdm` / `--elabuhdm`) against golden on the base binary and
on this pass's binary; exit statuses were 0 everywhere, no slang log holds
`error`, no Surelog log `ERR:` or `SNT:`. Cases: 33 cells STRICT_EQUAL in both
modes under tests/probe/r11u766repro/cases (C G H R S); the multi-file cells
(F, run with `mf.sh` here: `ROOT_DIR`, `PRISTINE`, `PATCHED`), the pairs that
stay not equal on another cause and the residues under
tools/probe/r11u766repro/cases (F G S). Clause table: `CLAUSES` here.
Switch-off identity: with `R11U766_OFF=1` the final binary writes the base's
bytes on 86 of 86 single-file cells (43 cells, both modes) and on both rows
(default mode). Earlgrey_0_1 stays STRICT_EQUAL in both modes. No independent
verifier has run yet.

## The rows

| row | mode | base | final |
|---|---|---|---|
| ibex_top_tracing | default | STRICT_NOTEQUAL `file`, 125 objects | STRICT_EQUAL 260269 objects |
| ibex_top_tracing | testflags | STRICT_NOTEQUAL `file`, 125 objects | STRICT_EQUAL 260179 objects |
| ibex_top | default | NOT_EQUAL stage1 (uhdm-cmp: `logic_var work@ibex_top.ic_tag_req` bound where golden has none) | STRICT_EQUAL 213581 objects |
| ibex_top | testflags | NOT_EQUAL stage1 (the same) | STRICT_EQUAL 213491 objects |

## The chain

| step | ibex_top_tracing (both modes) | ibex_top (both modes) | removed by |
|---|---|---|---|
| base | 125 objects: the `ibex_pkg::pmp_cfg_t` struct_typespec copies read golden's file ibex_core.sv with the span 114:47-343:55 where ours says ibex_pmp.sv; golden's ibex_pmp.sv 114:47-114:57 and ibex_cs_registers.sv 134:46-134:56 where ours keeps other states; `priv_lvl_e` (ibex_pmp.sv 132:48 against ibex_pkg.sv 216:3); one operation at ibex_top.sv 940:7 against 939:12 | uhdm-cmp: `gen_norams` `assign unused_ram_inputs = (\|ic_tag_req) & ... & (\|NumAddrScrRounds);` binds | - |
| 1 | the listing's file after the write-time end stretch | - | § tdEndStretchKeepsFile766 |
| 2 | the import copies of a unit compiled between two writers | - | § pkgCopyWriterSnapshot766 |
| 3 | the instance param_assign copies of a moved enum (`MSTATUS_RST_VAL`, `DCSR_RESET_VAL`, `MSTACK_RESET_VAL`) | the same | § elabCopyFollowsOutsideMove766 |
| 4 | the copies taken before the stretch: import copies after the last writer, the param_assign pattern copies, the elements of the `PMPRstCfg` array param_assign copies | the same | § preStretchCopy766 |
| 5 | ibex_tracer's copies (it reaches ibex_pkg only through ibex_tracer_pkg): ibex_pkg.sv 433:11 | - | § viaPkgImportCopyAtPkg766 |
| 6 | ibex_top.sv 940:7 against 939:12, the `{a, b} = ...` target in `gen_lockstep`'s definition view | the same | § defGenCaConcatLhsAtFirst766 |
| 7 | fullname: u_ibex_tracer's param_assign op ref of `ExcCauseIrqNm` (ibex_pkg.sv 347): golden bare, ours `work@ibex_top_tracing.u_ibex_tracer` | - | § memberReadOwnDef766 |
| 8 | fullname: the `NumAddrScrRounds` fold in `gen_norams` | the binding of `ic_tag_req` and the fold's parent and name | § genCaOwnLocalLhsParamNoBind766, § genCaOwnLocalUnaryFoldHangs766 |

## Laws

### § tdEndStretchKeepsFile766 (R11U766_STRETCHFILE_OFF; UhdmExporter.cpp applyW)

Surelog's UhdmWriter writeNets calls `populateCoreMembers(InvalidNodeId,
dims, ts)` at write time; it sets the end AND the file from the end node
(FileContent.cpp 674-737). When a writer outside the package moved the
listing first, the stretch keeps the start, takes the end and the end's file.
Grid F (multi-file): f02, f04, f05, f06 convert in both modes; f01 and f03
stay equal.

### § pkgCopyWriterSnapshot766 (R11U766_COPYSNAP_OFF; UhdmExporter.cpp, the § tfArgOutsideCopyOrder193 lambda)

Definitions compile in name order after the packages; each writer's compile
moves the listing; an import copy is clone_tree'd at the importer's compile.
With writers in two or more definitions, an importer holds the state of the
last writer whose definition name sorts strictly before its own: a private
clone at that writer's span. Pair S s01 (two writers, importers between)
against s12 (one writer, the § 193 rule alone).

### § viaPkgImportCopyAtPkg766 (R11U766_VIAPKG_OFF; the same lambda)

A definition that does not import the package itself (nor does its
compilation unit) holds the copy its importing package took: the declaration
state. Pair S s06 (via a second package) against s07 (direct): golden 2:11-5:4
against the writer's 16:30-16:34, ours now the same. Both cells stay CMP_FAIL
on another cause (see residues).

### § elabCopyFollowsOutsideMove766 (R11U766_ELABCOPY_OFF; UhdmExporter.cpp, the drain before § castEnumCaCopy693)

Elaboration copies are taken after every compile: an instance param_assign's
pattern copy of an enum typespec still at the declaration span takes the
writer's span and file, an instance parameter's own typespec the listing's
final span. Grid S s02 (a module struct's enum member), s03 (a package
struct's), s04 (the enum parameter itself, equal on the base).

### § preStretchCopy766 (R11U766_PRESTRETCH_OFF; the same drain, and `opArr766` at the end of exportDesign)

The end stretch is written at write time, after compilation and elaboration,
so a copy taken before it holds the last writer's span and file: an import
copy in a unit compiled after the last writer (when the end was stretched)
and the value elaboration copies into a param_assign (a private copy per
reference, stretched or not). For an array pattern parameter the
param_assign's operation reaches the listing through the declared array
typespec, shared with the parameter's own: the operation gets its own array
copy whose element is the pre-stretch clone; the parameters keep the
stretched listing (golden ibex `PMPRstCfg`: 2 parameter copies at
ibex_core.sv 114:47-343:55, 3 param_assign copies at ibex_pmp.sv
114:47-114:57; cell S s08 against s09 shows the same split). That part runs
after the last passes, which substitute the param_assign operations.

### § defGenCaConcatLhsAtFirst766 (R11U766_GENCATLHS_OFF; ModuleEmit.cpp emitDefGenStmts)

A continuous assignment's concatenation target is located at its first
operand (the module-body rule in ExprEmit); the definition-view generate
statement did not apply it. Pair C c01 / c02 against c03.

### § memberReadOwnDef766 (R11U766_MEMREADOWN_OFF; ParamEmit.cpp impPatCopyFirstListing215)

§ impPatMemberReadKeepsParent215v keys on a member select of the parameter
anywhere in the design. Golden parents the listing's op ref only when the
listing's own definition reads the member (or a package or the compilation
unit does, or the parameter is an element of a selected concatenation,
§ impPatConcatSelReadParents252: probe r11u252repro/cases/S s13 and s17,
which the first gate of this pass read as regressions before that clause
was kept); a read in a sibling module leaves the first-listing rule (bare
ref) in force. Grid R r01-r04 (via a package, direct, the reader sorting
before or after) against tools/probe/r11u215repro/cases/I/i16 (the module
itself reads) and i13 (a package reads).

### § genCaOwnLocalLhsParamNoBind766 (R11U766_OWNLHSPARAM_OFF; ModuleEmit.cpp, the generate-scope continuous assignment's bindability test)

A module parameter read on the right side made the module signals there
bindable. When the target is a variable of THIS generate block golden leaves
them unbound (h01-h06, h11, h14; g02, g03, g06); a module variable target
binds (h17, h07), an ancestor block's variable is unbound already (h08).

### § genCaOwnLocalUnaryFoldHangs766 (R11U766_OWNLHSHANG_OFF; the same site, after the right side is emitted)

In that unbound assignment a module parameter read directly under a unary
operator is compileExpression's getValue clone, which the unary arm pushes
without re-parenting: it hangs at the instance's param_assign and its
reference reads the instance (`work@top`; ibex `work@ibex_top`,
`work@ibex_top_tracing.u_ibex_top`). A binary operand (h11), a select of the
parameter (h14) and a direct operand (h03, h05) are parented at their
operation. A for-generate block hangs on the base already (h16).

## Residues

- tools/probe/r11u766repro/cases/G/g05_param_only (`assign x = |P;`, the
  right side only the unary read): golden folds the whole side to one
  constant (size 1, no location) and leaves the target unbound; ours keeps the
  operation. CMP_FAIL default (as on the base), STRICT_NOTEQUAL `file`
  -elabuhdm (as on the base). Not on either row.
- S s01, s12, s13 in -elabuhdm: the strict walk diverges on a struct listing
  shared by instance parameters (its members first visited through another
  holder; golden has private copies). Not equal on the base either; s01 and
  s13 default are equal.
- S s06 / s07 / s08 / s09: CMP_FAIL on the import copies of an array
  pattern parameter (golden writes param_assign operations with private
  typespec copies; ours the shared listing). Not equal on the base either.
  The objects the laws move match golden in them (read with a typespec
  listing tool: spans per holder).

## Gate and scan

The first gate on the first final binary (probe, surelog, uhdm2rtlil) read 4
regressions: probe r11u252repro/cases/S s13_concat_select and s17_wide_40
and surelog BlackBePipeInt in both modes (fullname, 2 and 21 objects): §
memberReadOwnDef766 had dropped the concatenation-select names of
§ impPatConcatSelReadParents252. With that clause kept, the second gate on
the final binary exits 0: probe regressions=0 conversions=6 changes=4
(the conversions and the changes are concatenation targets, two-writer and
member-read cells of earlier passes), surelog regressions=0, uhdm2rtlil
regressions=0 conversions=4 (ibex_top and ibex_top_tracing, both modes).
The content scan against the control of f7941e39d moves, outside this pass's
and pass 764's cases, those probe rows and r11u761repro G g04 (equal before and
after), r11v163repro ip e04 (not equal before and after), and uhdm2rtlil
rp32_r5p_alu and rp32_r5p_wbu (equal to golden before and after in both modes).

## Surelog bugs

None decided by the LRM: the moves, the stretch and the unparented clone are
Surelog's object-sharing behaviour, not a language question.
