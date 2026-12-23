# Pass 728 (implementer): package struct-pattern parameters read through calls, member selects and casts

Base e13c3ad63. Targets (uhdm2rtlil rows, both modes, all=/vis= distances):
struct_param_member_bit_select 151/137, struct_alias_array_pattern 196/194,
func_unpacked_table_param 198/142, pkg_param_cast_width 282/212.

No independent verifier has run on this pass at the time of writing.

## Table by cause

| test | what differs (golden / ours) | where | view | cause | taken |
|---|---|---|---|---|---|
| struct_param_member_bit_select | the argument of `build(CFG)` in the package's elaborated listing: an op75 clone of CFG's elaborated pattern (member typespecs on the members the function touches) / a ref_obj to CFG | package `allPackages`/`topPackages` param_assign of the call-valued parameter, and the module copy of that call | elaborated package listing, module copy | § callArgPatParamClone728 | yes |
| struct_param_member_bit_select | hier_path name `Cfg.Tab[i][2:0]` / `Cfg.Tab[i][j[2:0]]` | cont_assign Rhs | definition and elaborated module | § hpSelIdxSelectDecompile728 | yes |
| struct_param_member_bit_select | elaborated cont_assign Rhs: the whole member constant (adjustSize: logic member truncated to the Lhs bits) / the hier_path tree | topModules cont_assign | elaborated module | § caMemberMultiSelWholeFold728 | yes |
| struct_param_member_bit_select | the definition listing's copy of a package pattern holds the member concatenation as a BIN constant / the concat operation | allModules param_assign | definition | § pkgPatCopyConcatFold728 | yes |
| struct_alias_array_pattern | the parameter typespec of `<typedef alias> [dims]`: the typedef's own typespec / int_typespec or a packed_array_typespec (grid E e01 e03 e04 e06 e08; direct `pkg::r_t [1:0]` e02 and a type parameter e05 are packed_array_typespec in golden) | param typespec | definition and elaborated | makeParamTs / pendingDefParamTs (ParamEmit) | no |
| struct_alias_array_pattern | the elaborated value of a packed array of struct patterns keeps op75 / a 192-bit UINT fold | param_assign Rhs | elaborated | the package-typedef twin of § structArrPatKept721 | no |
| func_unpacked_table_param | PERM's typespec: the typedef's array_typespec (perm_lists_t) shared / a fresh unnamed array_typespec with vpiSize 1 | parameter typespec | definition and elaborated | parameter typespec of an unpacked-array typedef | no |
| pkg_param_cast_width | the cast in a package struct pattern member is sized 256 (the member) / the operand's width | package elaborated listing | elaborated package | pkgElabCastMemberSize728 | yes |
| pkg_param_cast_width | `pd`'s definition listing: golden flattens the package's elaborated pattern into the unpacked-array pattern's operands / `'{kmac_pkg::AppCfgLcCtrl}` with a ref_obj (grid H h01 h03 h04 h05; h02, a non-array parameter, equal) | allModules param_assign | definition | an unpacked-array pattern naming a package pattern parameter | no (residue) |

The two modes (default and testflags = `--single-unit --nobuiltin`) read
the same causes on every target.

## Laws

- **§ callArgPatParamClone728** (ExprEmit.cpp, `R11U728_ARGPATCLONE_OFF`).
  Surelog's evalFunc binds a call's argument by value: when a package's
  parameter is valued by a call whose actual is a bare package parameter
  valued by a struct pattern, the elaborated listing writes the argument
  as an op75 clone of that parameter's elaborated pattern (operands in
  member order, constants copied from the elaborated listing; a member the
  function reads through the formal or writes through its result carries
  a ref_typespec onto the member's typespec). The module copy of the call
  (a module parameter defaulting to the call-valued package parameter)
  holds the same clone, parented at the call, only when the package's own
  listing keeps the call (a04: a call the package folds is a constant in
  the copies too) and the package parameter is named qualified (J j03). The typespec references are bound design-final
  (UhdmExporter.cpp, after drainPaNameCopySrc38).
- **§ hpSelIdxSelectDecompile728** (ExprEmit.cpp, `R11U728_HPSELIDX_OFF`).
  In the hier_path name of nested selects over a struct member, an index
  that is a one-level element select, a one-level range (or indexed part)
  select, or a binary operation over one-level range selects is written by
  ppIdxText92 of its selector (decodeHierPath's text), not by the full
  expression.
- **§ caMemberMultiSelWholeFold728** (ModuleEmit.cpp,
  `R11U728_MULTISELFOLD_OFF`). ExprEval::decodeHierPath pushes `[k]` only
  for bit_select elements, so an elaborated continuous assignment of a
  plain-name Lhs reading two or more selects of a member of a struct
  parameter gets the whole member value; writeCont_assign's reduce arm then
  runs adjustSize: a logic member's BIN constant is truncated to the low
  Lhs bits (decompile = the bits), a bit member keeps it whole, a HEX
  member keeps digits and decompile at the Lhs width (adjustSize's last
  arm). Typespec reference onto the member's typespec, bound design-final.
  A later read of the same member in the same instance shares the first
  read's constant (adjustSize works on it in place). The predicate is
  computed before the cont_assign share decision (shareCell301), which it
  blocks.
- **§ pkgPatCopyConcatFold728** (ParamEmit.cpp,
  `R11U728_COPYCATFOLD_OFF`). A module's definition listing of a parameter
  whose default names a package struct-pattern parameter holds a copy of
  the package's elaborated value: a member written as a concatenation of
  sized literals is the BIN constant § pkgPatCatMemberFold114 writes in
  the package, parented at its tagged_pattern.
- **pkgElabCastMemberSize728** (REJECTED by the verifier and taken out of
  the source: see tools/probe/v11u728repro/README.md, item 3) (ExprEmit.cpp,
  `R11U728_CASTMEMBERSIZE_OFF`). In a package's elaborated listing a cast
  of a concatenation that is a struct pattern member is sized by the
  member width (adjustOpSize / expandPatternAssignment,
  CompileHelper.cpp:5717-5852), when golden's elaboration expands the
  package parameter's own value: a module BODY reads it outside a call's
  arguments (g02), or a module header parameter's unpacked-array pattern
  names it as an element (g17, target 4's shape). A header default naming
  it bare (g15) does not, nor does no read (g12). A call's argument is an
  abstention: golden sizes it where the function returns its argument
  (g16, g14) and not where the function builds another struct (v11u714 E
  P1, r11u242 F f01 f02, r11v167 fb b01 b04 b05, v11u714 X X6 X8, r11u232
  OL ol12, v11u232 LX lx00-lx04, the surelog row FuncStructVal).

Clauses and pairs: CLAUSES. All switches off: the base bytes (190 runs
over every grid cell, both modes).

## Chain per target (all=/vis=, default and testflags read the same)

- struct_param_member_bit_select: 151/137 -> 129/111 (argument clone) ->
  121/109 (hier_path index name, clone parent at the call) -> STRICT_EQUAL
  (whole-member fold) in both modes (1022 and 932 objects).
- struct_alias_array_pattern: 196/194, unchanged (read, not taken).
- func_unpacked_table_param: 198/142, unchanged (read, not taken).
- pkg_param_cast_width: 282/212; the first divergence (the cast size in
  the package listing, a field, not an object) is removed by
  pkgElabCastMemberSize728 (one diff line nearer golden in each mode);
  golden's second size, on the module copy, is another object (G g17
  keeps it open); the next divergence is the `pd` definition listing
  (residue, grid H).

## Grid (tests/probe/r11u728repro/cases: strictly equal; tools/probe/r11u728repro/cases: residues)

Default mode: 45 of 95 cells strictly equal on this binary, 39 of them
not equal on the base (43 cells under tests/probe); elaborated mode 34; no cell farther from golden than the base
(golden-diff lines), in either mode. Cross axes: two instances, three
generate-for instances (I i01 i02), a static function (J j05), a named
always_comb block under an if (J j06) equal; generate-if and
generate-for scopes (I i03 i04) and the import axis (J j01-j04: a
wildcard import in the module, in `$unit`, in the module header, an
explicit import) improve but stay open, on divergences the base already
has in the import listings (a call-valued package parameter read bare
through an import, an imported concatenation copy). Elaborated mode (`-elabuhdm` / `--elabuhdm`): the
cells that read `STRICT_NOTEQUAL fullname` (A t01, B b01 b11 b12 b13, D
d10, F f07, I i01) differ in one weakly referenced ref_typespec of the
elaborator's struct clone (`work@dut.P.p::s_t.b` in golden); the base
reads the same on D d05 and on a control without any of these laws, so it
is not this pass's.

Objects (lcobjects, both modes, final binary): flags only on I i03, I
i04 and J j03, `idnew` only; oo and go fall against the base in every
cell; no new unreached object. The keys: I i03 i04, golden's
generate-scope fold works in place on the parameter's elaborated
operand constant (resized, re-parented at the generate cont_assign),
the law abstains there; J j03, one ref_typespec that is the base's
surplus module copy of the call (golden keeps a ref_obj) beside the
package clone golden has. Two keys found on the way were fixed: the
definition copy's folded constant now has golden's parent (the
tagged_pattern), and the module-copy arm abstains on a package
parameter read bare through an import (J j03). Parents
(strictcmp.parent `--parent 3`): no cell equal on the base rises;
parentless constants in the reached region fall against the base.

Residues by cause: single select over a member (C c01 c02 c03 c04 c05, F
f03: an unlocated word typed by the member); a call written in a module
(B b08 b09 b10); qualified or positional actuals (B b02 b15); non-pattern
actuals (B b03 b04 b05; A a01-a06, t02, t03); generate-scope hier_path (I
i03 i04); target 2 (E), target 4's unpacked-array copy (H), cast shapes
(G g03 g05 g06 g08; g13 g14 g15 g17: the module copy's size, another
object, and a header read through a call the law abstains on).

## Predicted movers (written before the gate)

- uhdm2rtlil struct_param_member_bit_select: converts in default and in
  testflags.
- No other suite row changes its verdict; the content scan may list
  surelog or uhdm2rtlil rows that read a package struct-pattern parameter
  through a call, a nested member select or a cast in a package pattern.

## Gate

Gate 1 (an earlier binary, `--corpus "probe surelog uhdm2rtlil"`):
exit 1, probe `regressions=8`: pkgElabCastMemberSize728 then sized the
cast for every package parameter, and golden writes no size where a
module reads the parameter only as a call's argument in a header
default (r11u242 F f01 f02, r11v167 fb b01 b04 b05, v11u714 E P1, X X6
X8). The read predicate above (pairs g02/g12, g02/g15, g17/g15) fixes
it; the eight read byte-identical to the base on the final binary.
surelog `regressions=0`, uhdm2rtlil `regressions=0 conversions=2` in
gate 1.

Gate 2 (the body-read predicate, call arguments counted): exit 0,
`regressions=0` in all three stages, uhdm2rtlil `conversions=2`; its
content scan showed the same size on open rows that read the package
parameter only as a call's argument from a module-body `parameter`
(surelog FuncStructVal, both modes, 12 casts; probe r11u232 OL ol12,
v11u232 LX lx00-lx04), all away from golden. Call arguments no longer
count; those rows and the eight cases of gate 1 read byte-identical to
the base on the final binary.

Gate 3 on the final binary (`--corpus "probe surelog uhdm2rtlil"`):
exit 0; probe `regressions=0 conversions=0 changes=0 only-fresh=43`,
surelog `regressions=0 conversions=0`, uhdm2rtlil `regressions=0
conversions=2` (struct_param_member_bit_select default and testflags,
CMP_NOTEQUAL -> CMP_EQUAL, strictly equal: as predicted). Content scan
against the control e13c3ad63: 47 rows moved: this pass's 43 cases, the
two conversions, pkg_param_cast_width in both modes (one line nearer
golden each: the package listing's cast size 256, golden's), and the
known exception r11u123canon t07_nested_struct_dag16
(RAW_STRICT_EQUAL). No other open row moved.
