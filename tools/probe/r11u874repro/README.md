# Pass 874 (implementer): class members

Direction everywhere: LHS, `<`, golden = Surelog v2.3; RHS, `>`, ours.

## Step 0: the rows on the base (pristine.bin), both modes

Run through the harness (`vg.sh --filter`, every golden a cache hit, 16 of
16), keys by `idlist23` (golden against ours, place included).

| row | mode | status | first difference | keys only golden / only ours |
|---|---|---|---|---|
| GoogleSet5Of6/generic/member/class_member_test_16.sv | d | CMP_NOTEQUAL | class_defn lacks vpiMethod `subroutine` | 1 / 0 |
| GoogleSet1Of6/generic/member/class_member_test_44.sv | d | CMP_NOTEQUAL | class_defn lacks vpiMethod `new` | 4 / 0 |
| GoogleSet4Of6/generic/member/class_member_test_45.sv | d | CMP_NOTEQUAL | class_defn lacks vpiMethod `new` | 4 / 0 |
| GoogleSet2Of6/generic/class/class_test_35.sv | d | CMP_NOTEQUAL | class_defn lacks vpiMethod `set_port` | 4 / 0 |
| GoogleSet2Of6/generic/member/class_member_test_46.sv | d | CMP_NOTEQUAL | class_defn lacks vpiMethod `new` | 10 / 0 |
| GoogleSet5Of6/generic/member/class_member_test_35.sv | d | STRICT_NOTEQUAL col(1) | return logic_var 7:10 (golden) / 7:18 (ours) | 1 / 1 |
| GoogleSet6Of6/generic/member/class_member_test_36.sv | d | STRICT_NOTEQUAL col(1) | return logic_var 7:18 / 7:26 | 1 / 1 |
| GoogleSet3Of6/generic/member/class_member_test_37.sv | d | STRICT_NOTEQUAL line(1) | return logic_var 7:18 / 8:5 | 1 / 1 |
| GoogleSet6Of6/generic/member/class_member_test_38.sv | d | STRICT_NOTEQUAL col(1) | return logic_var 7:18 / 7:26 | 1 / 1 |
| GoogleSet1Of6/generic/member/class_member_test_53.sv | d | CMP_NOTEQUAL | ours writes vpiExtends (base `uvm_object`) | 0 / 3 |
| GoogleSet6Of6/generic/member/class_member_test_54.sv | d | CMP_NOTEQUAL | same | 0 / 3 |
| GoogleSet5Of6/generic/member/class_member_test_55.sv | d | CMP_NOTEQUAL | same | 0 / 3 |
| GoogleSet3Of6/generic/member/class_member_test_56.sv | d | CMP_NOTEQUAL | same | 0 / 3 |
| GoogleSet4Of6/generic/member/class_member_test_57.sv | d | CMP_NOTEQUAL | same (base `bar`) | 0 / 3 |
| ClassExtendParam | d, t | CMP_NOTEQUAL | (see K4) | 9 / 2 (d), 10 / 2 (t) |

Every Google row reads NO_DATABASE in the testflags mode (the test's flags
write none: `-nouhdm`), as in the baseline. Exit status of ours 0 on every
Google row, 4 (unsupported construct: the call of an undeclared
`uvm_report_warning`) on ClassExtendParam, as at the base's control sweep.
slang v12.3 or Surelog v2.3: the rows are open at the release of the older
matrix too (none is in `results/moved_by_slang-v12.3-surelog-v2.3.txt` as
moved by a pin); each mechanism below is the exporter's, not a pin's.

### Which function decides what (the exporter at the base)

- (a) WHICH METHODS A CLASS LISTS: `UhdmExporter::emitTaskFuncs`
  (src/TaskFuncEmit.cpp), its item loop over `body.members()` plus the
  out-of-body definitions (`oobDefs`). A `Subroutine` member goes through the
  method writer; a `MethodPrototype` that is `pure` goes through the
  prototype shell writer (the pure arm, from the prototype alone); an
  `extern` prototype whose definition exists goes through the method writer
  with `protoOf` set (the class-body listing: vpiAccessType 2, the
  prototype's span, formals and return type from the prototype, no body);
  an `extern` prototype whose `getSubroutine()` is null (slang:
  `MemberImplNotFound`, a warning under the accept options) is DROPPED
  (`if (!impl9 || ...) continue;`). K1 and K4 (one of its mechanisms).
- (b) THE RETURN VARIABLE OF A METHOD AND ITS PLACE: the method writer in
  `emitTaskFuncs` (the block after "Function return: an anonymous variable"),
  `makeReturnVar` for the kind, and the place: `copyLoc(rv, ts)` (the
  return typespec's place) unless one of the listed laws (struct/enum/array,
  union 237, unit typedef 245, class typedef 412, scoped class 283, class
  typedef 200/202, signing 200, inline aggregate 299) moves it to the
  written return type. K2.
- (c) THAT AN `extends` IS WRITTEN AND ITS TYPESPEC: `UhdmExporter.cpp`,
  the pending-extends loop (`for (auto& pe : pend)`, after the classes are
  written): any non-null `getBaseClass()` writes an `extends` and a
  `class_typespec` named after the written base; slang's base is its
  ERROR TYPE when the lookup fails (ClassSymbols.cpp handleExtends sets the
  sentinel `&comp.getErrorType()` first). K3.

### The regrouping by mechanism

Minimal sources: tools/probe/r11u874repro/cases/K1 ... K4 (the grids).

| mechanism | Surelog step (lead; golden judges) | ours | rows | nearest | what follows in the rows |
|---|---|---|---|---|---|
| K1 an `extern` prototype without its out-of-block body is listed | CompileClass.cpp compile_class_method_ `paMethod_prototype` -> compileFunction / compileTask from the prototype; the body is never consulted | emitTaskFuncs drops the prototype | 5 Google rows + ClassExtendParam (4 of its keys) | class_member_test_16 (1 key) | nothing (the Google rows hold one class with one prototype) |
| K3 an `extends` whose base does not resolve | TestbenchElaboration.cpp bindBaseClasses_: an extends only when bindDataType_ gives a ClassDefinition or a type Parameter | pending-extends loop writes one for slang's error type | 5 Google rows | each 3 keys | the constraint (not this pass's ground) |
| K2 the place of a return variable whose type is `virtual [interface] I` | compileVariable: populateCoreMembers on the data type node (the whole written type); the typespec at the interface name | copyLoc(rv, ts): the typespec's place | 4 Google rows | each 1 key | nothing |
| K4a a type parameter's default that names a class declared LATER in the package | Surelog binds the name design-wide (class_typespec bound to the class_defn; RSP = REQ shares REQ's object) | slang's ordered lookup gives the error type: logic_typespec | ClassExtendParam (3 keys) | | K4b |
| K4b a call of an undeclared task (`uvm_report_warning(m_sequencer.get_full_name())`) in a generic class nobody specializes | golden keeps the func_call, its hier_path, ref_obj and method_func_call | slang binds no body of the generic class it never specializes, and the name binds nothing: the statement is dropped (exit 4) | ClassExtendParam (5 keys) | | |

Order by rows converted: K1 (5, and part of ClassExtendParam), K3 (5), K2 (4).
K4 is K1 for 4 of its 9 keys (`extern virtual function string get_full_name ();`
in `uvm_component`, no body); K4a and K4b are described, not taken (below).

## The laws

Three laws, switch `R11U874_OFF` drops all three. With every switch set the
binary writes the base's bytes: 64 cells x 2 views, `cmp` identical
(scratch offid.sh).

### § externProtoNoBodyListed874 (R11U874_NOBODYPROTO_OFF) — src/TaskFuncEmit.cpp, emitTaskFuncs item loop; classHandleRetTsName156

Surelog lists every `Method_prototype` of a class from the prototype alone
(CompileClass.cpp compile_class_method_: `paMethod_prototype` ->
compileFunction / compileTask over the prototype; the body is never read):
golden K1/a03 (no body) lists `function f` with vpiMethod 1, vpiAccessType 2,
vpiVisibility, the return int_var and the io_decl exactly as K1/a14 (the
same prototype with its body) does. slang gives no subroutine for a
prototype without a body (`MemberImplNotFound`, a warning under the accept
options, `getSubroutine()` null), and the base dropped the prototype. The
law runs the SAME writer the with-body prototype runs (the `protoOf` arm:
the class-body listing, from the prototype's formals and return type, no
body) over the stub slang itself mints for a prototype
(`SubroutineSymbol::createFromPrototype`), given the return variable slang's
fromSyntax gives a defined function (a function that is neither `new` nor
void); the stub is made once per prototype (state `protoStub874()` in
src/law/LawState.h). No definition is listed (none exists). The one writer
step that read the definition's syntax, the written name of a class-handle
return (§ classHandleRetTsNameUnlessSameHomeComponent156), reads the
prototype's return type for the stub (golden a08 names the class_typespec
`c`, as a23, the with-body twin, does).

Grid tests/probe/r11u874repro/cases/K1 (25 cells): function / task / `new`;
no argument, `;` without parentheses, one, several, directions, a default;
return void, int, own class, a class typedef; `extern`, `extern virtual`,
`extern static`, `extern protected`, `extern local`; with the body (a14,
a22, a23: the base's bytes); `pure virtual` (a19: the base's bytes); in
$unit, a package (a16), a module (a17), a parameterized class (a18) and
its specializations (a25, one in a generate-if), a package class used by a
module instantiated three times in a generate-for (a24), the class used by
a module (a20); both views. Base: 0 of 21 bodiless cells right; after: 21
of 21 STRICT_EQUAL in both views, the 4 base cells unchanged (STRICT_EQUAL,
byte-identical). Right before and wrong after: 0.

Clauses: CLAUSES.

### § unboundBaseNoExtends874 (R11U874_UNBOUNDBASE_OFF) — src/UhdmExporter.cpp, the pending-extends loop

Surelog writes a class's vpiExtends only when the base name binds
(TestbenchElaboration.cpp bindBaseClasses_: an extends when bindDataType_
gives a ClassDefinition or a type Parameter; otherwise CP0328 "Undefined
base class" and nothing). slang's base is its error type when the lookup
fails (ClassSymbols.cpp handleExtends). The law: an error-typed base that is
not one of the class's own type parameters writes no extends, no
class_typespec and no ref_typespec. Abstains where Surelog's design-wide
binding reaches a class slang's ordered lookup misses: a class of the
written name declared in a scope enclosing the class (after it too) or at
the top of any compilation unit (residue K3/b02, `class c extends bar;`
before `class bar;`: golden binds it and lists c in bar's
vpiDerivedClasses; the base and the patched binary write the extends
unbound, same bytes).

Grid tests/probe/r11u874repro/cases/K3 (14 cells + 2 residues): undeclared
base in $unit (b01), in a package (b10), in a module (b11), a package class
used under a generate-for (b16); a specialization of an undeclared class
(b06); a class of a package that is not imported (b03); with a constraint
(b12); declared before (b09), declared through a package scope (b14), a
specialization of a declared class (b15), a typedef of a class (b05), a type
parameter (b04, b17, b18): the base's bytes. Base: 0 of 7 right where golden
writes no extends; after: 7 of 7 STRICT_EQUAL both views; the 7 others
unchanged. Residues: b02 (abstention above), b08 (`super.new()` with an
undeclared base: golden keeps the method_func_call `super.new`, slang binds
no call and the body's statement is missing in both binaries; the extends is
right after the law). Surelog logs CP0328 on every undeclared-base cell (and
EL0514 on b08's `super`): that error IS the construct (the Google rows'
goldens carry it); slang logs no error on them (an unused class's base is
never reported).

### § virtIfaceRetVarAtWrittenType874 (R11U874_VIFRETSPAN_OFF) — src/TaskFuncEmit.cpp, emitTaskFuncs (both writers of a return variable)

The place of a function's return variable is its typespec's place
(`copyLoc(rv, ts)` in the method writer, `copyLoc(prv, pts)` in the
prototype writer), which is right wherever the typespec spans the written
type. Surelog places the variable at the Data_type node (compileVariable:
populateCoreMembers on it, the § tfSigningSpanFollowsCompilePath200 decode)
and the interface_typespec of `virtual [interface] I[ #(..)][.mp]` at the
interface NAME, so for that type alone the two differ: golden c01 `function
virtual vif f();` logic_var 3:12-3:23 (from `virtual`), interface_typespec
3:20-3:23; c07 `virtual vif #(8)` ends at its `)`; c06 `.mp` at the modport;
c15 (`virtual interface` on one line, the name on the next) from the
`virtual` of the first line. Why the other token: the typespec of a virtual
interface is compiled from the interface name, and the variable from the
data type that starts with the `virtual` keyword. One helper
(`virtIfaceRetSpan874`) called by the two writers: in-class methods (c01-c07,
c11, c12), module functions (c13, c17), an `extern` prototype's listing and
its out-of-block definition (c14), a pure virtual prototype (c16), a package
class under a generate-for (c19).

Grid tests/probe/r11u874repro/cases/K2 (20 cells + 1 residue): base 0 of 15
VirtualInterfaceType cells right; after 15 of 15 STRICT_EQUAL both views;
the 5 other cells (class, int, package-scoped class, a `virtual vif` formal
and property, a class return beside an interface) unchanged. Residue c10
(`typedef virtual vif vif_t; function vif_t f();`: golden writes a ref_var
at the written type, ours a logic_var at the typedef; another mechanism, the
kind of a return through a typedef of a virtual interface).

## Predicted movers (written before the gate)

From a text scan of the three corpora and the UVM sources
(scratch shapes.py: an `extern` prototype whose `::name` no file of its
directory holds; an `extends X` no file of the directory declares) and the
baseline statuses:

- § externProtoNoBodyListed874: the five Google K1 rows convert
  (class_member_test_16, _44, _45, _46, class_test_35); ClassExtendParam
  moves toward golden (both modes, 4 keys of 9 / 10) and stays open. Every
  other compiled row with the shape holds the body (the UVM `uvm_packer`
  prototypes are bodied by a macro); SimpleClass, BindMethod,
  ClassMethodCall, SimpleClass2, BitSelectHier, AmiqEth,
  t_interface_modport_export and Google class_test_32/33/34 are
  SLANG_REJECT. No uhdm2rtlil or sv-tests row (sv-tests' tests hold no
  bodiless prototype by the scan).
- § unboundBaseNoExtends874: the five Google K3 rows convert
  (class_member_test_53 to _57). The UVM chapter-16/18 Google rows extend
  classes of the UVM package they import (bases resolve: no move). No
  uhdm2rtlil row; sv-tests rows only where a class extends a base no source
  of the command declares (none expected).
- § virtIfaceRetVarAtWrittenType874: the four Google K2 rows convert
  (class_member_test_35 to _38); no other source of the three corpora
  writes a `virtual` interface return type (grep).
- Probe cases: only this pass's own (new) cases; the gate shows the
  conversions of passes 868 and 869 beside them (not this pass's).

## Not taken (K4), described

- K4a, tools/probe/r11u874repro/cases/K4/d01_fwd_class_tparam_default: `class
  a #(type REQ = item, type RSP = REQ)` with `class item` declared after it
  in the package. Golden: both type parameters bind one class_typespec
  `item` (3:24-3:28) with vpiClassDefn p::item. slang: the forward class
  name does not resolve (its ordered lookup; `--allow-use-before-declare`
  does not reach a type), so ours writes a logic_typespec per parameter.
  Writing golden's object needs a by-name class binding of our own beside
  slang's: not attempted here.
- K4b, cases/K4/d02_undeclared_call: a call of a task no file declares, in
  the body of a generic class nobody specializes. Golden keeps func_call,
  hier_path, ref_obj and method_func_call; slang binds nothing for the
  name and the exporter writes no statement (exit 4, "unsupported"). Needs
  a symbol slang does not give.
- Measured on a cell, not a case: a call of a bodiless extern method
  (`extern function int f(int a);` and `return f(1);` in the same class)
  is a slang error ("use of undeclared identifier"), so no source slang
  accepts calls a stub: the stub is reached by the listing only.

## Results (implementer's gate, stages probe surelog uhdm2rtlil svtests, exit 0)

- probe: regressions=0 conversions=5. v11u413repro VA/va06 and v11u483repro
  VI/vi10 (`function automatic virtual SBus pick(...)`, a module function
  returning a virtual interface: STRICT_NOTEQUAL col -> EQUAL) are this
  pass's (§ virtIfaceRetVarAtWrittenType874); v11u269repro VO o09_xor,
  o32_p_xor, o41_repl_op are pass 868's. Plus this pass's new cases
  (ONLY_FRESH).
- surelog: regressions=0 conversions=22. This pass's 14: Google
  class_member_test_16, _44, _45, _46, class_test_35 (K1); _53 to _57 (K3);
  _35 to _38 (K2), default mode (the Google rows have no testflags golden).
  ClassExtendParam moves in both modes (4 keys toward golden) and stays
  open on K4a/K4b. Passes 868/869's 8: Sv2023SoftUnionTolerance (2 modes),
  Verilator t_bitsel_enum, t_cover_toggle, Yosys and YosysTestSuite
  undef_eqx_nex (2 modes each).
- uhdm2rtlil: regressions=0 conversions=8, all passes 868/869's
  (constfunc_local_array_neg_range, lrm_inside_tolerance, rand_const,
  slang_issues/issue_1883, both modes). Nothing of this pass, as predicted.
- svtests: regressions=0 conversions=0.
- evidence census: deaths=4, all KNOWN (r11u853repro tu03, v11u511repro
  cq04: std::get in slang), none new.
- Content scan against the control of the base: the moved databases are
  exactly the 14 Google rows, ClassExtendParam (2 modes) and va06/vi10;
  r11u123canon t07_nested_struct_dag16 RAW_STRICT_EQUAL (the base binary
  writes the same bytes on the cell, known from pass 624); tnoc sv-tests
  ONLY_SWEEP (TIMEOUT in the control). Object keys neither golden nor the
  base has (idlist23): 0 on every moved row and every grid cell.

No independent verifier has run on this pass yet.
