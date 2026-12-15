# Pass 740 (implementer): elaborated pattern casts, shared selects of unpacked-array parameters, generate-block locals of an outer typedef, the importing module's member typespecs

Base of round two: 7e30561d5 (passes 736, 737 and 738 landed).  Target rows
(uhdm2rtlil suite): `struct_array_param_pattern` (the pass),
`genvar_param_slice_by_struct_array_member`,
`genscope_packed3d_indexed_partsel`.  No independent verifier has run yet
(the campaign's verify-pass follows).

Round one (base b3b6a981f) converted no suite row; the master sent it back
(rebased on 7e30561d5, unchanged bytes of its laws) with a break in a
held-out cell, the module-copy typespecs of row 1, and the binding of row 3.
Round two is this README.

## Rows (round two, on 7e30561d5)

| row | mode | head | round one on the head | round two | converts |
|---|---|---|---|---|---|
| struct_array_param_pattern | default | CMP_FAIL | CMP_FAIL (4 reached hunks) | STRICT_EQUAL 2886 objects | yes |
| struct_array_param_pattern | test flags | CMP_FAIL | CMP_FAIL (4 hunks) | STRICT_EQUAL 2796 objects | yes |
| genscope_packed3d_indexed_partsel | default | CMP_FAIL | CMP_FAIL (27 hunks, parent-only; uhdm-cmp on vpiInstance) | STRICT_EQUAL 2883 objects (27 parent-only hunks) | yes |
| genscope_packed3d_indexed_partsel | test flags | CMP_FAIL | CMP_FAIL | STRICT_EQUAL 2793 objects | yes |
| genvar_param_slice_by_struct_array_member | both | CMP_FAIL (163 hunks) | CMP_FAIL (163) | CMP_FAIL (163; the malformed var_select gone) | no |

"Hunks" are the hunks of the diff of the reached dumps (ids and paths
stripped, the weaklyReferenced tail cut).  Neither comparator reads
vpiParent.

## Item 1: the break in the master's cell w01_package_array_patterns

Round one's binary wrote, in both modes, two constants without a span under
a continuous assignment (`assign a[1] = A3[2];`: a select left side, the
element of a package unpacked-array parameter written as a pattern), where
golden shares the definition's cell and the head writes a fresh cell with a
spanned constant.  The law, found by its switch
(R11U740_UARSELSHARE_OFF=1 gives the head's two spanned constants), is
§ uarSelSharesCell740 clause (1): it cleared unpackedParamSel, but a select
left side takes the !plainLhs branch of the share decision, which then
neither shares nor keeps the base's fresh path.  Minimal source:
tools/probe/r11u740repro/cases/W/w01_sel_lhs (`assign a[1] = A[1];`).
Fix: clause (1) now requires a whole-name left side; a select left side
gives the head's bytes (w01 back to the head's form, idnew empty in both
modes on the master's four cells).  Golden's shared cell for a select left
side stays a residue of the head (w01_sel_lhs STRICT_NOTEQUAL type).  The
whole-name and part-select left sides (W w02, w03, w04) read EQUAL.

## Item 2: struct_array_param_pattern, the chain build by build

| build | first divergence left | cause | law |
|---|---|---|---|
| rebased (round one on the head) | the substituted member constants of `lc_phase` in the MODULE's elaborated copy of `PartInfo` (33:116, 35:116, 37:116, 39:116): golden gives each a `ref_typespec (work@dut)` to the read parameter's logic_typespec; ours none (4 hunks, keys 342 / 5) | the module's elaborated copy of an imported unpacked-array parameter writes the member that reads a parameter of the package as the definition listing's copy does (§ impCopyMemberParamClone684) | b1 tried in the substitution path (did not fire: the member value is the NamedValue fold of the elaborated copy); b2 at the tagged-pattern value site |
| b2 | none: STRICT_EQUAL in both modes, reached dumps equal (0 hunks) | | § impElabArrMemberParamTs740 |

The typespecs the master listed beyond (logic_typespec 8:16, 9:16, ranges
with `ref_obj (pi_pkg::DecLcStRaw::DecLcStateWidth)`) are in the
weaklyReferenced tail: no comparator reaches them, and the row is
STRICT_EQUAL with them unwritten.

What "the module's copy" means, measured (cases/M, both modes): one
importer reading by a variable index (m01), an importer that never reads
the array (m02: the copy exists and carries the reference), two importers
(m03), an importer with a parameter port list (m04), an instance of the
importer (m05: named `work@dut.u`), an int parameter (m08), a constant
index (m12): all EQUAL.  Abstentions: a package-qualified member read (m11
`p::D`: golden bare), a parameter of another package (m10), a struct
(non-array) parameter (m07, equal on the head), a qualified array read
without import (m06, equal on the head).  m09 (an enum parameter) and m13
(an explicit import) gain the references golden writes and keep other
causes (definition-listing parents, enum-member values).

In the master's cell w02_importing_modules the law writes 12 references
(two per instance u0, u1, u2, u3, u5, u6), each one golden's; `idnew`
counts them as new because the head already writes 14 references on
constants elsewhere that golden lacks (golden 143, head 144, ours 156).
In u0 and u1 (`m_hdr`, overridden parameter port and a generate block)
golden names the first element's two references with an empty full name;
ours names them `work@dut.u0` (the head names the tagged_pattern's
reference the same way there): a residue of that cell.

## Item 3: genscope_packed3d_indexed_partsel, the `LHS: <null>`

uhdm-cmp's first difference (LHS null, RHS the module_inst) is the field
`vpiInstance` of the logic_typespec `box_t` bound by the ref_typespecs of
the four generate-scope locals `g_rho[0].rho_in`, `rho_out`, `g_rho[1].…`.
Read with a scratch walker over both databases (every ref_typespec, its
actual's id, Instance and parent): golden binds FOUR distinct copies of
`box_t` (one per local and generate instance), each with no parent and no
instance, `W-1` folded to a bare INT:15; ours (head and round one) binds
the module's one listing object (Instance and parent the module).  So round
one's § genVarBindsListedVecTd740 bound the wrong object for every ranged
module typedef; the copies are reached through the reference (the
collection keeps them).  The same holds in every round-one residue cell
(t01, t03 to t07, t10, t13, t14, t16, t17), a package typedef's copies
keep the package as their instance (t10, t15), and a bit typedef copies
too (t20).

Fix: § genVarVecTdCopy740 builds the copy as genVecTypedefListed700 does
for a typedef of the block (makeTypespec on the typedef's type syntax,
computed bounds folded bare, name, no parent, Instance null for a module
typedef and the package for a package one).  § genVarBindsListedVecTd740
keeps only what is not copied (the scalar typedef t12; the listing object
it binds keeps its parent through the gen-scope assign).  The row reads
STRICT_EQUAL in both modes; the 27 hunks left are vpiParent lines.

## Item 4: genvar_param_slice_by_struct_array_member

Cause 2 (the malformed name): the definition view's text parse of a
generate port connection cut index groups at the first `]`, so
`data_i[PartInfo[k].offset*8 +: PartInfo[k].size*8]` became two groups and
the multi-dimension path wrote a var_select with an index named
`PartInfo[k`.  § defGenConnNestedSelGroup740 closes a group at its matching
bracket; the select is then the indexed_part_select with hier_path operands
golden writes (definition listing equal but for parents: F f07, f09, f10).
Pairs: a nested select on both sides of `+:` (f07) and twice in the base
(f09, f10) against one nested select (f01, unchanged and EQUAL), a constant
index (f02), a plain parameter (f03), a genvar (f04).  The cells keep
elaborated-listing residues (golden folds `P[k].o + P[k].s` to a 4-bit
constant spanning `P[k].o` only, f09; the width expression's span and
encoding, f07).  The row keeps 163 hunks (cause 1 and its followers).

Cause 1 (golden keeps `{96'(..), 104'(..)}`): our fold is
§ pkgPackedConcatFolds496's predicate (EmitHelpers.h, a package
parameter's concatenation folds in the elaborated listing).  Golden keeps
the concatenation when an operand is a size cast whose fold Surelog's
ExprEval does not take into the concatenation: C c03 (96' and 104'), c06
(two 64' casts), c20 (`{1'b1, 64'(4'hA)}`) keep the operation, while c01
(`{8'(4'hA), 8'(4'hB)}`), c09 (40' casts), c17 (`{65'(4'hA), 1'b1}`) fold
and c11 (`{64'(4'hA), 8'h1}`) folds in the elaborated listing.  The
boundary is not a width rule I could state from these pairs (a 64-bit cast
keeps it last, folds it first; a 65-bit cast folds): not taken.

## Item 5

The two enum casts whose golden value is not the LRM's (A/a05 `e_t'('1)`
UINT:1, A/a23 `e_t'(9)` UINT:9) keep their abstentions.

## Laws

### § elabPatMemberCastFolds740 (src/ExprEmit.cpp, R11U740_ELABPATCAST_OFF)

In the elaborated listing of a parameter whose struct pattern stays a tagged
tree (an element of an unpacked-array parameter's pattern: the package's
topPackages listing, the importing module's elaborated copy, a module's own
or overridden parameter in the instance), a cast member value folds to the
constant ExprEval writes, with patMemberCastEvalTable586's value and size
(a type cast UINT size 64, a size cast UINT at the cast's width, `int'` UINT
size 64).  The definition listing of a module's own parameter keeps the cast
(a08, unchanged).  Abstains where golden's value is not the LRM's (the
operand's value differs from the cast's: `e_t'(9)` a23; an unbased fill
other than `'0`: `e_t'('1)` a05).

### § uarSelSharesCell740 (src/ModuleEmit.cpp, R11U740_UARSELSHARE_OFF)

writeCont_assign shares the definition's cell when reduceExpr gives no
constant.  Two shapes the base still wrote fresh: (1) an element select of a
PACKAGE unpacked-array parameter whose element is written as a pattern (both
modes), under a whole-name left side only (round two: a select left side
abstains, W w01); (2) a select whose index is not a constant, over a module
or package unpacked-array parameter (default mode only: in the elaborated
mode golden writes a fresh cell per instance, as the base does).  Abstains
on a select of several dimensions (s26) and in a generate scope (s10).

### § impElabArrMemberParamTs740 (src/ExprEmit.cpp, R11U740_IMPELABTS_OFF)

A module's elaborated copy of an imported package unpacked-array parameter
whose elements are struct patterns writes a member that reads a parameter
of that package by its bare name with a ref_typespec named after the
instance (`work@dut`, `work@dut.u`) onto the read parameter's Rhs typespec
(resolved at the design's end with § pkgPatMemberParamClone684's list).
State: impElabArrPkg740 (LawState.h), set by ParamEmit around the copy's
value.  Cases M; abstentions above.

### § genVarVecTdCopy740 (src/ModuleEmit.cpp, R11U740_GENVARTDCOPY_OFF)

A generate-block local typed by a ranged logic or bit typedef of the module
body or of a package binds its own copy of the typedef (per local and per
generate instance): the typedef's name at its type span, computed bounds
folded bare, no parent, no instance for a module typedef and the package for
a package one.  Abstains on a signed typedef (t22: golden's copy drops
vpiSigned, a typespec that contradicts the declared type: the base path
stays), on a typedef over a named element (no logic/bit listing, t21 and
v11u713 N/n03), and on a typedef of a typedef (r11u590 O/m_al, pw_al,
pe_al, q_al; v11u284 VA/va06, va14, va32: golden binds a listing object
there, no per-local copy).  The last abstention came from an aborted first
run of the round-two gate (binary without it): those seven probe cases
read CHANGE (line to name or col) with a copy golden does not write; the
gate was stopped and is rerun on the binary with the abstention.  With it,
§ genVarBindsListedVecTd740 binds those locals the listing object and the
seven cases read STRICT_EQUAL (predicted conversions below).

### § genVarBindsListedVecTd740 (src/ModuleEmit.cpp, R11U740_GENVARTD_OFF)

A generate-block local typed by a typedef declared outside the block that
§ genVarVecTdCopy740 does not copy (the scalar typedef t12) binds the
typedef's listing object as it stands (span, parent, name; the base a fresh
unnamed one); the gen-scope assign's left-side strip leaves that object's
parent (State genVarListed740).  An initialized local spans its name.

### § defGenConnNestedSelGroup740 (src/ModuleEmit.cpp, R11U740_NESTSELGROUP_OFF)

In the definition view's text parse of a generate port connection, an
index group closes at its matching bracket (cases F above).

The clause table is CLAUSES.

## Grids

All cells under cases/ (A, S, T, M, W, F, C) run in both modes (default and
`-elabuhdm`/`--elabuhdm`), legal for both tools.  The equal ones are under
tests/probe/r11u740repro/cases/; the rest are residues or boundaries named
in CLAUSES.  Scratch tools: a reference walker (every ref_typespec with its
actual's id, Instance and parent) built against UHDM's library.

## Gate prediction (round two, written before the gate)

- probe stage: regressions=0; this pass's 59 cases only-fresh; the 33
  conversions the aborted run read (v11u590 D and N, r11u590 O u_*,
  v11u245 G and V, r11u149, r11u242, r11u495, r11u538, v11u242 y08,
  v11u523 vc15) plus seven more (r11u590 O m_al, pe_al, pw_al, q_al;
  v11u284 VA va06, va14, va32); one change (v11u242 Y/y07_vec, fullname to
  type, as in round one).
- uhdm2rtlil stage: struct_array_param_pattern and
  genscope_packed3d_indexed_partsel convert to EQUAL in both modes
  (4 conversions); no regression.
- surelog stage: no regression; rows with a generate-block local of a
  module or package vector typedef, or an importing module of a package
  unpacked-array struct parameter, may move toward golden in the content
  scan, and may convert.

## Gate (round two, final binary)

`tests/sweep.sh --corpus "probe surelog uhdm2rtlil"`, exit 0:
- probe regressions=0 conversions=40 changes=1 only-fresh=59
  only-committed=0 (the 40 conversions as predicted; the change is
  v11u242 Y/y07_vec, fullname to type, as in round one);
- surelog regressions=0 conversions=0 changes=0 (the one testflags TIMEOUT
  is the baseline's);
- uhdm2rtlil regressions=0 conversions=4 changes=0:
  struct_array_param_pattern and genscope_packed3d_indexed_partsel,
  CMP_NOTEQUAL to CMP_EQUAL in both modes.

Content scan against the head's control sweep (content_scan.sh): 110
pairs moved, all read: 59 this pass's cases (only in the sweep); 41 probe
cases (the 40 conversions and y07_vec); the three target rows in both
modes (two EQUAL, genvar_param_slice_by_struct_array_member without the
malformed var_select); and two open rows of one shape, uhdm2rtlil
struct_param_compare_genif and surelog StructPatternCompare, both modes:
an instance of a module with overridden parameter ports whose generate
block compares a struct localparam with an element of the imported array.
There § impElabArrMemberParamTs740 writes the member references golden
writes (golden holds one per member constant of each instance's copy), but
golden leaves their full name empty where ours names the instance (the
head names the tagged_pattern's reference the same way there); reached
lines 849 to 837 and 990 to 978, hunks 128 to 132 and 169 to 173.  The
same residue is the master's cell w02 (u0, u1).  Pairs that do not show
it: M/m14 (overridden instance, EQUAL), m15 and m16 (a generate condition
reading an element, with and without override: the member references
equal golden's, one unrelated ref_obj full name left).

## Residues of round two

- Golden's empty full name of the member reference in an overridden
  instance whose generate block compares a struct localparam with an array
  element (above): the trigger is not isolated by m14 to m16.
- W/w01_sel_lhs: golden shares the definition's cell under a select left
  side; ours keeps the head's fresh cell.
- T/t15: the definition listing's reference names `p::box_t` (head).
- T/t22: signed typedef (golden's copy without vpiSigned; abstained).
- F/f07, f09, f10: elaborated folds of a member read in an indexed select
  (golden's size and span).
- C: the concatenation-of-casts boundary (item 4 cause 1).

M/m14_override_instance was added to tests/probe after the gate (EQUAL in
both modes on the final binary by the cell runner; not yet read by a
gate).
