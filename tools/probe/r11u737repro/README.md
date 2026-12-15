# r11u737repro — struct_param_indexed_member_read (uhdm2rtlil), FuncStructVal, genscope_packed3d_indexed_partsel

Pass 737, implementer. Base d86b57872. One agent; no independent verifier ran
on this pass (a verify pass is the master's to schedule).

## Verdicts of the target rows (scratch runs, golden from the cache)

| row | mode | base | this pass | key distance all / no-parent, base -> pass |
|---|---|---|---|---|
| struct_param_indexed_member_read | default | NOT_EQUAL (uhdm-cmp) | STRICT_EQUAL 1941 objects | 750 / 434 -> 555 / 137 |
| struct_param_indexed_member_read | testflags | NOT_EQUAL (uhdm-cmp) | STRICT_EQUAL 1851 objects | 750 / 434 -> 555 / 137 |
| FuncStructVal | default | NOT_EQUAL | NOT_EQUAL (next cause, below) | 861 / 593 -> 861 / 593 |
| FuncStructVal | testflags | NOT_EQUAL | NOT_EQUAL (next cause, below) | 861 / 593 -> 861 / 593 |
| genscope_packed3d_indexed_partsel | default | NOT_EQUAL | NOT_EQUAL (unchanged) | 890 / 886 -> 890 / 886 |
| genscope_packed3d_indexed_partsel | testflags | NOT_EQUAL | NOT_EQUAL (unchanged) | 890 / 886 -> 890 / 886 |

Key distance: the multiset difference of `idlist195` keys (kind, name, span,
parent kind and name; "no-parent" drops the parent), golden against ours.
The remainder of the first row is golden's unreached objects.

## Table by cause

### struct_param_indexed_member_read (chain followed to STRICT_EQUAL in both modes)

| # | first divergence (comparator) | law that removes it | grid |
|---|---|---|---|
| 1 | `typedef fmt_unsigned_t [0:NUM_G-1] grp_fmt_alias_t` over a two-level target with a parameter bound: golden's FACE 3 family (L omitted from allPackages, listed in topPackages, element A, folded range, U copies with every target range folded); the base's FACE 3 predicate (pass 111) took one literal level only | § pkgTdOfNamedDimsWideTarget737 | A |
| 2 | the struct member `grp_fmt_alias_t PipeRegs` binds L itself and L takes the member type's span 28:5; the base bound a clone spanning 26:11 | § pkgNamedDimsTdMemberBindsListing737 | A |
| 3 | hier_path names `Impl.PipeRegs[p::ADDMUL]...`: golden writes the folded index `[0]`, `[3][1]` in the path's name and in its elements' full names | § hpNameScopedIdxFold737 | H |
| 4 | the elaborated param_assign's member PipeRegs: golden keeps the nested pattern operation (size 1024, 4096 for the alias member), the base folded one 1024-bit constant UINT:0 with a decimal decompile | § elabVecArrMemberPatKept737, § elabVecArrAliasSize737 | E |
| 5 | the member clone of `grp_fmt_unsigned_t [NUM_G-1:0][NUM_F-1:0][31:0]` in the elaborated package: golden folds every dimension, the base the first only | § memberCloneFoldEveryDim737 | R |
| 6 | the elaborated operation's struct clone: the member's alias binds a copy `grp_fmt_unsigned_t` (bare, package instance, every range folded); the base bound the package twin, which carries one range | § opCloneMemberPkgTdCopy737 | R |
| 7 | the same clone's FACE 3 member: golden copies L's whole tree (L' 28:5 -> A' -> A'' -> fmt_unsigned_t copies), names without the package | § opCloneFace3MemberTree737 | F |
| 8 | strict: the elaborated parameter Impl2's own struct clone; its FACE 3 tree has named references, the shared listing's are unnamed | § paramFace3StructClone737 | F |

Shared ground with pass 734 (not touched here): the package typedef bound
`NUM_G-1` of the row is folded by golden in the member clones; this pass
folds it only in `foldVectorTsBounds` (the module-side member clone) and in
the copies it writes, and no function of the package typedef listing itself
was edited.

### FuncStructVal

| # | first divergence | status |
|---|---|---|
| 1 | eight constants of `1024'({64'h8000_0000})` / `1024'({64'h40000000})` in config_pkg's elaborated listing: golden UINT:2147483648 / 1073741824 (the LRM value), the base UINT:0 (law r10fsv2 L4, measured on an older Surelog) | removed: § wideCastConcatFoldValue737 (grid C; golden keeps the operation once the concatenation is wider than 64 bits, c04, c05, c08) |
| 2 | `build_config_pkg::build_config`'s body: an assignment's operand constant is a different object (golden's is parented in the function body's operation; ours's parent chain is cut, uhdm-cmp `rhsPath: constant`); the stamped function-return struct copy's members (VLEN and the rest) bind the function body's constants in golden, a parentless INT constant in ours | not taken (a family of its own: the constants of a function evaluated for a parameter value) |
| 3 | the same copy's bit members: golden BIN 1'b1 with a bit typespec, ours INT:1 | not taken |

No scratch build removing causes 2 and 3 was made; the key distance does not
move with cause 1 (a value, not a key).

### genscope_packed3d_indexed_partsel

| # | first divergence | status |
|---|---|---|
| 1 | uhdm-cmp: the generate scope's variables `rho_in`, `rho_out` bind in golden parentless, instance-less copies of the module typedef `box_t` with folded ranges (`W-1` as INT:15, no span); ours binds the module's listing (which has an instance) | not taken |
| 2 | the typedef `box_t`'s span: golden 2:11-2:34 (the declaration), ours 5:5-5:10 (the generate-scope use) | not taken |
| 3 | the reference inside `box_t`'s range: golden `work@genscope_packed3d_indexed_partsel.box_t.W`, ours `box_t.W` | not taken |

Golden's values here are the LRM's; no Surelog bug. The causes are the module
typedef's per-use copies in a generate scope, not the multi-dimensional
select family.

## Laws

### § pkgTdOfNamedDimsWideTarget737 (src/EmitHelpers.h `tdOfNamedDims111`; `R11U737_WIDETARGET_OFF`)
The FACE 3 predicate of pass 111 (`typedef ut_e [d] T` over a one-level
vector typedef with literal bounds) takes a target with several packed levels
down to a logic scalar and a target bound that is an expression; the U copies
carry every target range folded (`packedRanges111`). Pairs: a08 (`logic
[3:0][7:0]` target) against a07 (one level, equal on the base); a13 (`[0:M-1]`
target) against a04; a06 (no dimension on the alias, not this family).
Abstains: a module typedef (a09), two alias dimensions (a10).

### § pkgNamedDimsTdMemberBindsListing737 (src/TypeEmit.cpp `pkgNamedDimsTdMember737`; `R11U737_TDMEMBER_OFF`)
A member of a package struct or union written with the name of a FACE 3
typedef binds L; a bare name stamps L with the member type's span once (the
first bare use), a scoped name leaves L unlocated. Pairs: a11 against a21;
a14, a15 (two members, two structs); a20 (union); a18 (another package).
Abstains on the span where an earlier token of the name stands (a22).
Residues: a23 (bare use in an importing module), a19 (wildcard import of
another package; moves toward golden), a16 (a module struct with `p::a_t`,
STRICT_NOTEQUAL name, unchanged), a24 (STRICT_NOTEQUAL fullname, from
CMP_FAIL).

### § hpNameScopedIdxFold737 (src/ExprEmit.cpp `hpScopedIdent737`, `hpNameBareIdxFold69`; `R11U737_HPSCOPEDIDX_OFF`)
An index group written as `<id>::<id>` folds like the bare identifier of
pass 69, in the path's name and in the full names of its elements and their
index references. Pairs h01 against h03 (bare imported enum keeps its text),
h02, h04, h06. Residue h05 (`p::E1 + 1`).

### § wideCastConcatFoldValue737 (src/ExprEmit.cpp, the r10fsv2 L4 block; `R11U737_WIDECASTVAL_OFF`)
The folded constant of a cast wider than 64 bits of a concatenation of at
most 64 bits carries the evaluated value. Pairs c01, c03, c07 against c02.
Abstains where golden keeps the operation (c04, c05, c08) and on a cast of a
bare literal (c06).

### § elabVecArrMemberPatKept737, § elabVecArrAliasSize737 (src/ParamEmit.cpp, beside pass 730's elabEnumArrMemberPatKept730; `R11U737_VECARRPAT_OFF`, `R11U737_VECARRSIZE_OFF`)
Takes pass 730's vector-element abstention: in a module's elaborated flat
walk of a struct parameter, a member that is a packed array of a logic or
bit scalar set by a positional pattern of integer literals stays the pattern
operation at the member width, literals at their source encoding. A member
typed by a FACE 3 typedef is sized at the width times the alias range (e12).
Pairs e01, e07 (unsized, sized), e03, e04 (nesting), e02, e05 (past 64
bits), e06, e10 (header default), e11 (two instances), e12 against e01.
Abstains: a name leaf (e08), an operation leaf (e09), a module with a
generate block (e13), a package's own flat walk (the base stands), a member
past the walk's size bail.

### § memberCloneFoldEveryDim737 (src/ModuleEmit.cpp `foldVectorTsBounds`; `R11U737_FOLDEVERYDIM_OFF`)
Every dimension of the member clone with an operation bound folds (the
existing fold took the first, and only when its left bound was an
operation). Pairs r05, r11, r14, r15, r16, r25 against r01, r12 (equal on the
base). Residue r13 (union; distance 4 -> 0, the base's listing order differs
first).

### § opCloneMemberPkgTdCopy737 (src/TypeEmit.cpp, the struct arm; `R11U737_OPCLONETDCOPY_OFF`)
In the elaborated pattern operation's struct clone a member typed by a
package vector typedef binds its own copy of the folded typedef: bare name,
parented at the alias reference, the package as instance, every range of the
member clone (`copyRangesFresh737`). Literal bounds take the copy from the
listing. Pairs r08, r17, r18, r19, r20, r09 against r10 (a cast default,
equal on the base). Residues r21 (override), r22 (wildcard import), r23,
r24 (`'1` value: the base's first divergence is elsewhere). Union members
abstain (not measured).

### § opCloneFace3MemberTree737 (src/TypeEmit.cpp `cloneTsTree737`; `R11U737_OPCLONEFACE3_OFF`)
The same clone binds a FACE 3 member to a copy of L's whole tree: every
logic_typespec, range and constant copied, names without the package, every
reference named `<member reference>.<typedef>` and a named copy's alias
reference one name further (`...grp_fmt_alias_t.fmt_unsigned_t`); a shared
object reached twice is copied twice; the U alias still pending at that time
is resolved as the top walk will bind it. Pairs f01, f02. Residue f04
(generate block, the kept-pattern arm abstains there).

### § paramFace3StructClone737 (src/ParamEmit.cpp, the qualified-package share; src/law/LawState.h `paramFace3Clone737`; `R11U737_PARAMFACE3CLONE_OFF`)
An elaborated parameter typed by a qualified package struct with a FACE 3
member does not share the package listing: it builds its own clone, whose
FACE 3 member copies the tree with names kept (`p::a_t`, `p::f_t`) and
references named `<parameter>.<struct>.<member>.<typedef>`. A struct without
such a member keeps the share (r08). Pairs f01, e12.

## Switch-off identity
With the ten switches set, every cell of the six grids in both modes
(80 + 80) and the three rows in both modes give the base's bytes.

## Residues and abstentions (tools/probe/r11u737repro/cases)
A a09 a10 a16 a19 a22 a23 a24; C c04 c05 c06 c08; E e08 e09 e13; F f03 f04;
H h05; R r13 r21 r22 r23 r24. In `--elabuhdm` the E and R cells read
STRICT_NOTEQUAL fullname (`work@dut.X.p::s_t.A` against the shared
listing's `p::p::s_t::A`), the base's share of a qualified package struct;
toward golden from CMP_FAIL.

## Surelog bugs
None found. Golden's values in the C grid are the LRM's; where the
concatenation is wider than 64 bits golden keeps the operation (no value to
judge).

## Predicted movers (written before the gate)
- uhdm2rtlil default and testflags: struct_param_indexed_member_read ->
  EQUAL.
- No row leaves EQUAL. Open rows with a package struct parameter whose
  member is a packed vector array set by a literal pattern, a FACE 3 package
  typedef, a scoped index in a hierarchical path, or a wide cast of a short
  concatenation may move toward golden (FuncStructVal's content moves, its
  status does not).
- The probe stage: the 58 new cases of this pass read EQUAL (the
  STRICT_NOTEQUAL elab-mode cells are not in the probe mode).
