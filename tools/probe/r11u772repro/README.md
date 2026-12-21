# Pass 772 (r11u772): the UVM rows that stop at `retval` and at `packet_out/packet_in`

Base: the local commit c229af280a (passes 762, 766, 767 and 768 as
delivered; never pushed). "Base" below means that tree's build. The target
is 17 UVM sv-tests rows nobody owned: 9 stopped first at
`ref_typespec (<pkg>::uvm_re_match::retval)` and 8 at
`ref_typespec (work@packet_out/packet_in)`. The rows were run with our
binary against their cached goldens, two at a time, with the command line
the control sweep recorded; Surelog was never run on a UVM row or on
BuildUVMPkg. The equal UVM-style Surelog rows (SimpleUVM, SeqDriver,
MiniAmiq, ApbSlave and BuildUVMPkg in both modes, Scoreboard default) were
run after the builds that touched class code: every one kept the base's
bytes (md5 equal) and reads STRICT_EQUAL.

Cells run in both modes (default and `-elabuhdm` / `--elabuhdm`) with both
comparators. Surelog's logs are free of `ERR:` and `SNT:` and slang's of
`error` on every cell. Every cell that holds a class instantiates it in a
module. No cell uses `__FILE__`.

No independent verifier has run on this pass yet; the master assigns one.

## The rows, first divergence

| Build | 9 `retval` rows | 8 `packet` rows |
|---|---|---|
| base | `ref_typespec (<pkg>::uvm_re_match::retval)` | `ref_typespec (work@packet_out/packet_in)` |
| + § importCloneEvalLocalArgTs772, § caseItemLateAnyInit772 | `unsupported_typespec (edges_t)` 1448:4 (uvm_phase.svh, an importer's copy of `uvm_phase::get_adjacent_predecessor_nodes`) | CMP_EQUAL; strict `endline` of enum_typespec `uvm_pkg::uvm_core_state` (pass 770's), then a `file` at uvm_resource_defines.svh:53 (pass 771's) |
| + § clsArrTdLocalCloneUnsupported772 | `unsupported_typespec (uvm_phase::edges_t)` 411:3 (uvm_phase_hopper.svh, `sync_phase`) | unchanged |
| + § clsScopedArrTdLocalCloneUnsupported772 | golden `constant` 0 against our `ref_obj UVM_NONE` at uvm_component.svh 3426:48 (an importer's copy of `uvm_component::get_recording_enabled`), see "Next head" | unchanged |

The rows `generated/easyUVM/top` and the seven `testbenches/uvm_*` rows
are the 8 packet rows; the nine `generated/uvm-examples/*` rows are the
retval rows.

## Law 1: § importCloneEvalLocalArgTs772 (src/ExprEmit.cpp)

Switch `R11U772_CLONEEVALLOCAL_OFF`. § evalBodyUnboundLocalArgTs614 stamps
the typespec of a formal on an unvalued local passed to a subroutine call
when UHDM's `ExprEval::evalFunc` evaluates the callee (a same-package
function calls it in a top-level return), in the home package's elaborated
listing only. Surelog's `CompileHelper::importPackage` clones the functions
of the home package's ELABORATED twin into every importing package, and
`ref_obj::DeepClone` copies the ref_typespec, so each importer's copy, in
both of its listings, carries the stamp. The law opens § 614's view gate
for a copy emitted by an import (wildcard: `pkgImportCloneEmit`; explicit
item and class-method clone: `importCopyTsInst`), not for the enum-only
copy (`importCloneEmit`).

UVM: `uvm_re_match`'s `retval` (the DPI output argument of `uvm_re_exec`)
in every user package that imports uvm_pkg.

Grid `cases/I` and `cases/R`. Converted in both modes: i01, i05, i06,
i08, i09, r02. Controls equal before and after: i02 (no caller in the
home), i04 (a module importer holds no copy), i07 (the local assigned
first). Residues (tools/probe): i03, an explicit import item: the copy is
stamped as golden and the cell stops at the base's own head of the
explicit-import copy (#58 golden `int_var up::rm`, ours `io_decl re`), the
head i11 shows with no caller at all; i10 (generate scope): stamped, stops
at an `int_var ap::k` listed in the generate scope; r01 and r03: a caller
in the importer (§ 614's l15 abstention) stamps the importer's top copy
and the caller's constant argument in golden, the law abstains.

## Law 2: § caseItemLateAnyInit772 (src/ExprEmit.cpp)

Switch `R11U772_CILATEANYINIT_OFF`. § caseItemPkgFoldTsAnyInit619 types the
constant a case item folds from an imported package parameter whatever
initializer reached the value; the LATE path (§ caseItemPkgFoldTsLate423, a
parameter declared by a package vector TYPEDEF, whose typespec binds after
the bodies) accepted only a literal or an operation of literals. The law
widens the late path to the same initializer set as § 619: any integer
value without x or z bits, a concatenation only when the package folds it,
no real conversion.

UVM: `UVM_CHECK_FIELDS = UVM_MACRO_EXTRAS+2` (type `uvm_field_flag_t`),
read as a case item in the `uvm_field_*` macro bodies of a `$unit` class
(`packet_out`, `packet_in`).

Grid `cases/K`. Converted in both modes: k01 ($unit class, instantiated),
k02 (module function), k04 (package class), k05 (bare parameter), k07
(a concatenation the package folds), k08 (`$clog2`), k09 (conditional),
k12, k14 (logic typedef, no x/z). Controls: k03 (`if`, no case item), k13
(plain vector, § 619's path), k17 (procedural assignment). Residues: k06
(x/z value: golden keeps the reference; the cell stops at the base's
`ref_typespec (p)` head), k10 (always_comb) and k11 (generate-for): the
item reads as golden, the cells stop at the base's `ref_typespec (p::f_t)`.

## Law 3: § clsArrTdLocalCloneUnsupported772 (src/TaskFuncEmit.cpp, `clsArrTdLocalCloneUnsup772`)

Switch `R11U772_CLSARRTDLOCAL_OFF` (both spellings). A local declared by the
bare name of a class typedef whose target is an unpacked array is a
ref_var (§ oobLocalClassArrTdIsRefVar747, § nameBasedArrayTdDeclIsRefVar166)
bound to the typedef's array_typespec. In an importing package's copy of
the out-of-body method (the gate of § classScopedTdImportCopyLocalUnsupported198)
golden binds an `unsupported_typespec` named as written, spanned at the
written type name, instanced at the home package and parented at the
local's ref_typespec: `importPackage` clones the placeholder the home body
was first compiled with, before `bindTypedefs_` swaps the home's own.
§ 198 is the scalar twin; its array fence is this law's ground (the 747
and 166 arms run before § 198's site and never reach it).

UVM: `uvm_phase::get_adjacent_predecessor_nodes`'s `edges_t predecessors;`
(`typedef bit edges_t[uvm_phase];`).

Grid `cases/A`. Converted in both modes: a01 (associative, class key),
a02 (int key), a03 (queue), a04 (dynamic), a05 (fixed), a09 (block local).
Controls: a06 (scalar, § 198), a07 (no importer), a10 (a formal), a16 (a
module importer). Residues: a13 (class-handle element through § 166, two
importers, generate: the copies read as golden, the cell stops at the
base's generate `named_begin`), a08 (a package typedef), a11 (array
return), a12 (declarator array of a scalar class typedef), a14 (task,
string-keyed), a15 (in-body method): each stops first at a base head of
the home's own listing.

## Law 4: § clsScopedArrTdLocalCloneUnsupported772 (the same function)

Switch `R11U772_CLSSCOPEDARRTDLOCAL_OFF`. The scoped spelling `Owner::td`
of the same local (§ scopedClassArrTdLocalIsClassVar747's class_var) takes
the same placeholder in the importer's copy, named `Owner::td` and spanned
over `Owner::` only (the paClass_scope node § classScopedTdDeclTsUnsupported11
decodes).

UVM: `uvm_phase_hopper::sync_phase`'s `uvm_phase::edges_t edges;`.

Grid `cases/S`. Converted in both modes: s01 (a method of another class),
s03 (block local), s04 (the owner's own method), s06 (queue), s09 (two
importers, task). Controls: s02 (no importer), s07 (in-body method).
Residues: s08 (generate scope: stops at the base's generate
`named_begin`); s05 (a SCALAR `Owner::td`, § 198's arm): STRICT_NOTEQUAL
`endcol` on the base and after, golden spans `Owner::` (9:5-9:9) where
§ 198 spans the whole written type (9:5-9:16), § 198's residue, not
touched here.

## New objects

Every cell, both modes: no object key (kind, name, parent kind) in ours
that neither golden nor the base holds. Laws 3 and 4 parent the
placeholder at its ref_typespec as golden does (§ 198's own placeholders
stay unparented in one listing, the base's shape).

## Next head

After four causes the 9 retval rows stop at one head, not fixed here
(the brief's limit of four causes): in an importing package's copy of the
out-of-body method `uvm_component::get_recording_enabled`
(`return (uvm_verbosity'(recording_detail) != UVM_NONE);`), golden folds
the home package's enum constant `UVM_NONE` to `constant` 0 (UINT, size 64)
parented at the comparison; ours keeps `ref_obj
(<pkg>::uvm_component::get_recording_enabled::UVM_NONE)`. Minimal cells
`cases/N`: n01 (the cast spelling) and n02 (`detail != N_NONE` on an enum
member) read CMP_FAIL at that object in both modes, before and after this
pass; n03 (no importer) is STRICT_EQUAL.

The 8 packet rows stand at pass 770's head (the strict `endline` of
enum_typespec `uvm_pkg::uvm_core_state`) and then pass 771's.

## Reproduce

Cells: each case directory holds `dut.sv`; Surelog `-parse -sverilog
dut.sv` (and with `-elabuhdm`), ours `slang-uhdm dut.sv -o out.uhdm` (and
`--elabuhdm`), then `uhdm-cmp` and `build/uhdm-strictcmp`. The switches
give the base's bytes on every cell.
