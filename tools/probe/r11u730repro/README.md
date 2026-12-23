# Pass 730 (implementer)

Targets (uhdm2rtlil suite rows unless marked, in the brief's order):
default_pattern_enum_elem_rows, struct_param_indexed_member_read,
genvar_param_slice_by_struct_array_member, genscope_packed3d_indexed_partsel,
struct_param_compare_genif and the Surelog row StructPatternCompare (one source
shape, taken last).

Result (round two): default_pattern_enum_elem_rows converts to STRICT_EQUAL
in both modes (its default command line, 1039 objects, and its testflags
line, 949 objects; base CMP_FAIL in both). Round one moved it toward golden
(dump-diff lines 2309 to 2032, without parent lines 1639 to 1420); round two
takes its remaining two causes (the elaborated member pattern, the per-reader
struct copies) and two parent laws the grids asked for. The other five rows
are byte-identical to the base (named below). Seven laws, each switched;
with the switches set the binary writes the base bytes.

No independent verifier ran in this pass (implementer only; the verify pass is
the master's to schedule).

## Table by cause

Distances are dump-diff lines golden against ours (ids and file paths
stripped), then the same without vpiParent lines. Both modes (the row's
default command line and its testflags line, `--single-unit`) read the same
for every row.

| test | what differs (golden against ours) | where | view | cause | taken |
|---|---|---|---|---|---|
| default_pattern_enum_elem_rows | the `default:` values PARALLEL/DISABLED of the five rows of the package localparam DEFAULT_NOREGS: golden INT constants of the enum literal, ours ref_obj | package listings and the importing module's copies | all | the enum fold of a package pattern reached keyed members only (pkgEnumFold6), not `default:` | yes, § pkgDefaultEnumReduce730 |
| default_pattern_enum_elem_rows | `fmt_unit_types_t` (`unit_type_t [0:4][0:1]`): golden one packed_array_typespec with both ranges and an Elem bound to the enum, twin the same; ours the first range only, no Elem | package typedef listing and twin | all | pkgEnumArrayTdAgg646 wrote one dimension | yes, § pkgEnumArrayTdMultiDim730 |
| default_pattern_enum_elem_rows | the elaborated module parameter P (= DEFAULT_NOREGS): golden keeps the member's nested pattern (op75 per row, tagged_pattern defaults, size = member width), ours a folded UINT 327685 | module_inst param_assign | elaborated | the struct flat walk folds a packed-array member's pattern (ParamEmit, the tryEval557 arm) | yes (round two), § elabEnumArrMemberPatKept730 |
| default_pattern_enum_elem_rows | per-reader struct_typespec copies: golden's members bind a deep copy of the enum-array typedef chain (bare name, ref names `<chain>.pack::s_t.member`), ours bind the shared listing | typespec copies | both | copy depth of the per-reader struct copy | yes (round two), § structCopyEnumArrMemberDeep730 |
| struct_param_indexed_member_read | the typedef-of-typedef listing `p::grp_fmt_alias_t`: golden at the use span 28:5, ours an extra listing at the declaration 26:11; its range `NUM_G-1` golden INT:3, ours the operation | package typedef listing | all | typedef alias of a typedef with an expression range | no: other ground (typedef alias listing) |
| struct_param_indexed_member_read | hier_path names keep `p::ADDMUL` where golden folds `[0]` | module | elaborated | member read of an indexed struct parameter | no |
| struct_param_indexed_member_read | nested pattern literals unparented | package | both | parents only | no |
| genvar_param_slice_by_struct_array_member | a 200-bit package parameter: golden keeps the concatenation of two casts (op33 of op67), ours a folded BIN constant of 200 bits | package param_assign | elaborated | cast concatenation fold | no: another pass's ground (cast fold) |
| genvar_param_slice_by_struct_array_member | golden writes BIN on the parameter's value in the module copy, ours none; a UINT:0 golden writes, ours not | module copies | elaborated | the same fold, downstream | no |
| genscope_packed3d_indexed_partsel | the generate-scope typedef box_t: golden located at the declaration 2:11, ours at the use 5:5 | generate scope typespec | both | typedef listing location in a generate scope | no |
| genscope_packed3d_indexed_partsel | its range reference full name: golden `work@<top>.box_t.W`, ours `box_t.W` | same | both | same | no |
| struct_param_compare_genif, StructPatternCompare | a struct parameter member compared in a generate-if: golden a 4-bit BIN constant, ours the op33 concatenation of two UINT constants | generate scope | elaborated | concatenation of a struct pattern folded | no (round two: golden's value is the LRM value, 11.4.12; the law is the package elaborated listing's fold of the concatenation, an abstention of 707 (t04, t11); not written this round) |
| struct_param_compare_genif, StructPatternCompare | golden writes a bit_typespec reference on the folded operand, ours none (two places per scope) | same | elaborated | same | no |

Shared causes: the two first rows of the table share the package-pattern enum
fold only with each other; rows 5 and 6 share all their first divergences.

## Laws

### § pkgPosPatOperandReduce730 (ExprEmit.cpp, `R11U730_PKGPOSPAT_OFF`)
A positional operand of a pattern in a PACKAGE parameter's initializer that
is a bare enum constant of an enum with a written base type is, as a keyed
member value already is, the constant of the enum member's own literal form:
Surelog compiles every operand of a package pattern with Reduce::Yes
(CompileExpression.cpp:4751-4755 and the positional arm at :4797). Both
package listings leave it unparented; an importing module's copies parent
it at the pattern's operation (P/p01 against P/p02, the module's own
pattern, which keeps the ref_obj; P/pa1, pa3, pa10, pa11 for one, two,
three instances and a generate-for). A bare parameter of the same package
in the same place is, in the package's definition listing, the clone of
its value (the pkgPatParamRefCloneRhs568 road), parented at the
parameter's param_assign (P/pb1, pb4, pb6, pb7, pb10). Abstentions: an
enum with no written base type (P/pc1, golden size 64), a pattern of an
unpacked array type (P/pa9), a parameter of an enum type (P/b8), the
parameter in the elaborated listing (golden sizes it by the parameter's
type), a parameter of another package (P/pb2).

### § pkgDefaultEnumReduce730 (ExprEmit.cpp, `R11U730_PKGDEFENUM_OFF`)
The `default:` value of such a pattern that is a bare enum constant is the
enum member's literal-form constant under the default tagged_pattern
(Surelog's tagged arm reduces through getValue, CompileExpression.cpp:
4885-4893, whatever the key), unparented in the package listings and
parented at the tagged_pattern in an importing module's copies (D/d01;
D/da1 against the module's own D/da2; da10 three instances, da11 a
generate-if, da5 a top-level default). Abstentions: no written base type
(D/da3), an unpacked array (D/da8, golden an array_expr).

### § pkgEnumArrayTdMultiDim730 (ParamEmit.cpp, `R11U730_ENUMARRMULTIDIM_OFF`)
A package typedef of a packed array of an enum written with several packed
dimensions on the bare enum name (`typedef e_t [0:4][0:1] f_t;`) is one
packed_array_typespec carrying every range in source order, its alias twin
the same, and both Elem references bind the enum (Surelog's compileTypespec
pushes one range per packed dimension of the one named type,
CompileType.cpp:2303-2313). The arm of pkgEnumArrayTdAgg646 wrote the
first dimension alone and no Elem. Further dimensions with literal bounds
only (M/m01 against M/m02; m03 three dimensions, m04 descending, m05/m06
as a struct member, m07 qualified read, m08 unread, m09 two instances,
m10 three descending dimensions in a struct). Abstentions: an expression
bound (M/mb3), a struct element (M/mb4, not this arm).

### § elabEnumArrMemberPatKept730 (ParamEmit.cpp flat walk, ModuleEmit.cpp cont_assign; `R11U730_ELABENUMARRPAT_OFF`)
Round two. In the elaborated flat walk of a struct parameter, a member whose
type is a packed array of an enum (any number of dimensions) set by an
assignment pattern is kept as golden keeps it: the member's pattern operation
(op75, size the member width), default rows as tagged_pattern with the enum
literal's INT constant parented at the tagged_pattern, positional elements
folded to the enum literal parented at the operation (the ground of
557/707/721/723 widened under this pass's switch; the older law is not
edited). A whole read `assign o = P.U` of that member has no value to fold
with: the elaborated cont_assign is the definition's. Pairs: c3/h6 (enum
elements, STRICT_EQUAL) against c3/h2, h7 (vector elements, unchanged:
golden keeps those with other sizes, 50/200 on the row); c3/g2 (default)
against g3 (positional); h6 package struct against h5 (module struct);
h1 (one dimension) against g2 (two); read by cont_assign (g2), by nothing
(l1, STRICT_EQUAL; c3/g5, STRICT_EQUAL), by a generate condition (l2);
one, two, three instances (g2, l3, l4); an override (l5). Abstentions:
vector elements (h2, h3, h4's vector member, h7); under `--elabuhdm` a read
of a PACKAGE parameter (g3, h1, l9: golden folds to an unlocated BIN
constant; a module's own parameter keeps the definition's, g1, h5).
Residue (not modelled, toward golden): when the parameter is read by member
select (D.U) golden writes typespec references on the outer and member
operations (c3/g2, h1, l3 first divergence); the generate-condition read
`D.U[0][0]` is golden's var_select (l2).

### § structCopyEnumArrMemberDeep730 (UhdmExporter.cpp; `R11U730_STRUCTCOPYDEEP_OFF`)
Round two. Each per-reader struct_typespec copy (parented at a reference or
a parameter) whose member binds a package typedef of a packed array of an
enum gets its own copy of the typedef chain, as golden's clone_tree does:
the typedef copy parented at the member reference, its alias reference named
`<member ref>.<name>` binding a nameless twin, the Elem references binding
enum copies whose base references bind logic copies. A copy read by a
scope's OWN parameter (not an import copy) takes the typedef under its
qualified name (`pack::f_t`, references `<member ref>.pack::f_t`); an import
copy takes the bare name. Golden counts per cell (struct / packed array /
enum) are met, never exceeded: g2 4/9/9, l3 6/13, l4 8/17 (2 and 3
instances), and no cell of the grids writes more copies than golden or the
base. Pairs: t/t1 (an enum-array member, own parameter, STRICT_EQUAL)
against t4 (a vector-element array), t2 (a vector member), t3 (a bare enum
member), t5 (a variable, not a parameter) — all unchanged; c3/h5 and g1
(STRICT_EQUAL) against g4 (vector elements). Residue (toward golden, the
base's): golden writes more struct copies than we do where a package
parameter is read whole by an importing module (t6-t10 golden 5, ours 3);
not this law's copy depth.

### § impCloneMemberPatParent730 (ExprEmit.cpp; `R11U730_IMPCLONEOPPARENT_OFF`)
Round two, parents only (neither comparator reads them; the rule that no
parent golden lacks is written asked for it). The import copy's definition
listing parents a member value kept as a pattern operation at its
tagged_pattern, as it does a constant; the package's own listing and the
elaborated views keep the outer operation (c3/g2, h1, l1: the base's key
counts restored). A concatenation member stays at the operation (K/k1
`addr: {A, B}`). Residue: a module parameter's default that names a
package parameter (C/l5 `P = pack::D`) is another copy road; its operation
stays at the outer operation (one parent).

### § elabEnumArrTagTsParent730 (ExprEmit.cpp; `R11U730_ELABTAGTSPARENT_OFF`)
Round two, parents only. The `default` tag string_typespec of a tagged
pattern inside the kept member pattern of the elaborated walk hangs at the
tagged_pattern's reference (golden's clone; c3/g1: golden 3 sets under
ref_typespec(work@dut), 2 under tagged_pattern).

## Grids

Cells under tools/probe/r11u730repro/cases (P, D, M) and the equal ones under
tests/probe/r11u730repro/cases. Both modes (`--nobuiltin`, and
`-elabuhdm`/`--elabuhdm`): exit status 0 everywhere, no Surelog SNT:/ERR:
(one cell where Surelog dies, a function of the typedef as formal, dropped).
No cell further from golden than the base in either mode. Cells reading
STRICT_EQUAL in both modes that did not on the base: P/p01, D/d01, M/m01,
m03, m04, m05, m07, m08, m09, m10 (and the duplicate of m01); a generate-for
of three instances (P/pa11) reads STRICT_EQUAL in the elab mode.

lcobjects (golden objects missing, base against patched): go_n <= go_p in
every cell, both modes. idnew: two cells, both named:
- P/b4 (a packed-array-of-enum package localparam read by `pack::P`): two
  constants at the operands, unparented. Golden folds the whole pattern in the
  elaborated listing; the base wrote a surplus operation there with ref_obj
  operands, which now are constants (the surplus count is the base's).
- P/pa4 (P.a read in a generate-for of two instances): a constant at the
  operand under an operation. The import copy's constant joins the base's own
  surplus of that key (the folded P.a reads, which golden parents at the
  cont_assign and the base at an operation).

Residue: P/pa3, pa5, pa8, pa10 read STRICT_NOTEQUAL on one fullname (the
elaborated copy's pattern typespec reference, golden `work@dut.u1`, ours
none; base CMP_FAIL before it).

### Round two grids

Cells: tools/probe/r11u730repro/cases/C (law C: c3 g2-g4, h1-h4, h7; l2-l9),
S (law D: t2-t10), K (the concatenation cells of the item-2 rows, k1-k7,
unchanged but for parents restored); equal cases tests/probe/r11u730repro/
cases/C/c01 (h6), c02 (l1), c03 (g5), S/s01 (t1), s02 (h5), s03 (g1). Every
cell of every grid (P, D, M, c1, c2, C, S, K: 107 cells; g/mb8, where Surelog dies, dropped) in both modes: exit
status 0 of our binary, uhdm-dump and both comparators; no cell further from
golden than the base; STRICT_EQUAL 30 cells in the default mode and 31 in
the elab mode (round one: 25). lcobjects: go_n <= go_p everywhere; idnew
only the round-one residues P/b4, P/pa4 and the named residue C/l5 (one
parent). No cell writes more struct, packed-array or enum typespecs than
golden or the base.

## Neighbouring probe families

r10rgg*, r10vrgg*, r11u/v11u 640-729 (3585 cases that hold a package):
byte-identical to the base.

Round two (the frozen binary, both modes; with the cases of 557, 707, 721,
723 under tests/ and tools/: 4001 cases): 42 cases change bytes, in both
modes alike (r11u688 Q 16, r11u689 GC 1, r11u711 P 7, v11u663 R 3, v11u688 C
4, v11u694 H 1, v11u711 V 3, v11u720 F 4, N 2, r11u723 tools L 1); all 84
runs are STRICT_EQUAL before and after where they were, every one closer to
golden in dump lines (the parents of import copies' member patterns), no
idnew. None of the 452 cases of 557/707/721/723 ends further from golden.

## Predicted movers

Round two: conversions default_pattern_enum_elem_rows (uhdm2rtlil, both
modes); no regression; content changes in the 42 probe cases above (still
EQUAL); the surelog corpus: none predicted.

Round one: 
No status change in the gate. Content: default_pattern_enum_elem_rows (both
modes) toward golden; any row with a package parameter whose positional or
default pattern value is a bare enum constant, or a package typedef of a
multi-dimensional packed array of an enum.

## Gate (probe, surelog, uhdm2rtlil; frozen binary)

- probe: regressions=0 conversions=0 changes=0 only-fresh=13 (this pass's 13
  cases, all EQUAL); surelog: regressions=0 conversions=0 changes=0;
  uhdm2rtlil: regressions=0 conversions=0 changes=0.
- The sweep exited 1 on its first step alone: the law index was stale when it
  started (this README did not exist yet, so the index had no pass for the
  laws). Regenerated after; `law_index.py --check` reads current.
- Content scan against the control sweep of the base: 55068 STRICT_EQUAL, 1
  RAW_STRICT_EQUAL, 13 ONLY_SWEEP (the new cases), 2 NOT_EQUAL:
  default_pattern_enum_elem_rows in both modes, the predicted mover, read
  against golden above (toward golden). Nothing else moved.

## Gate, round two (probe, surelog, uhdm2rtlil; frozen binary final2)

- probe: regressions=0 conversions=0 changes=0 only-fresh=19 (this pass's 19
  cases, all EQUAL); surelog: regressions=0 conversions=0 changes=0;
  uhdm2rtlil: regressions=0 conversions=2 changes=0 (default_pattern_enum_elem_rows
  default and testflags, CMP_NOTEQUAL to CMP_EQUAL, strict equal as measured
  above). Exit status 0. As predicted.
- Content scan against the control sweep of the base: 55082 STRICT_EQUAL, 1
  RAW_STRICT_EQUAL (r11u123canon t07, the same pair as round one), 19
  ONLY_SWEEP (the new cases), 2 NOT_EQUAL: default_pattern_enum_elem_rows in
  both modes, the converted row. The 42 neighbour probe cases whose bytes
  changed read STRICT_EQUAL against the control (parents only). Nothing else
  moved.
