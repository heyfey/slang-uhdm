# Pass 648 (r11u648repro): packed-dimension bounds golden keeps as an operation or folds, over named element types

Base d79308a9f (slang v12.2, Surelog/UHDM v1.96, uhdm2rtlil v0.71.4).
Implementer pass; its independent verifier follows (v11u648repro).

## 1. Table by cause

The census head (golden `operation` where ours has a `constant`, first field
`vpiOpType`) covers 8 tests / 15 rows. Read golden against ours in both modes:

| test (rows) | what differs, where, view | cause | taken |
|---|---|---|---|
| struct_member_elem_writes_update_range (u, /d /t) | a struct member `p::t [W-1:0] f` over a package logic typedef: the member's range is the operation in the member-scoped definition view and the folded left-span constant in the elaborated view; ours folded / kept the whole span; a scoped name's dims were not found at all | the bound views of a typedef-element member (§ tdElemMemberBoundViews648) and the dims of a package-qualified named type (§ scopedNamedDimBounds648) | yes: CONVERTED both modes |
| packed_array_enum_alias_width, packed_array_enum_alias_elem_read (u, /d /t) | (1) the output port `p::e_t [N:0]` is a packed_array_var in golden, a logic_net in ours; (2) the bound `NumAgentsIdx+1` (an enum constant) folds INT at the left operand in the typespec and in the variable's range; ours UINT over the whole text | (1) § scopedEnumPortPaVar648; (2) § patBinBoundViews648, § enumConstReducesInt648, § pavBinBoundFold648 | yes (299 to 76 difflines); open: (3) the override value `NumCopies(NumAgentsIdx+2)` INT:5 vs ours UINT:5 (a parameter value site; residue OV/ep); (4) the enum alias typedef's range `TxWidth-1`: operation and constant swapped between the alias and its base copy; (5) an int_typespec in another order in the tail |
| OverriddenTableSelect (s, /d) | the instance's elaborated param_assign keeps the definition's concatenation (VpiReordered, operands reversed, typed by the parameter's bit typespec; CompileHelper.cpp:4060-4290, isMultidimensional gives Reduce::No); and the selects that read the parameter are resolved to the concatenation's operands, shared and reparented | a multi-dimensional packed parameter's value is kept unreduced in elaboration, with select resolution on top | no: two layers deep, 3010 difflines; grid PA (8 cells, all fail on base and ours) is the start |
| param_genscope_localparam_elem_override (u, /d /t) | the same: a generate-scope localparam reading an overridden multi-dimensional parameter's element keeps the operation; plus a UINT on the parameter object | the same cause as OverriddenTableSelect | no (6304 difflines) |
| genvar_param_slice_by_struct_array_member (u, /d /t) | first difference the same head, then a 5729-line tail | not cut | no |
| bits_pkg_typedef_alias (u, /d /t) | `$bits(pk::alias_t)` (an alias of a struct typedef) not folded in golden; ref_obj spans end at `pk::`; `pk::pk::alias_t` naming | a typedef of a typedef: pass 647's ground (in flight) | no |
| struct_member_typeparam_array (u, /d /t) | member ref_typespec names inside a `localparam type` struct (`work@dut.bundle_t.hdr` vs `hdr`); the definition view's `entry_t [N-1:0]` operation; an elaborated port constant INT at N; an extra struct_typespec in the tail | the type-parameter clone part is pass 647's ground; the rest not cut | no |

Passes in flight named here and left: 643 (child parameter shadowing a
wildcard package parameter, `$bits` of a struct with type-parameter members,
a range bound named by a parameter), 645 (name vs value), 646 (constant
sizes; packages), 647 (the typespec a reference binds in a generate-loop
localparam, a typedef of a typedef, a type-parameter clone).

## 2. Laws (switch `R11U648_<NAME>_OFF`)

- § scopedNamedDimBounds648 (src/EmitHelpers.h namedTypeDimBounds,
  SCOPEDDIMS): a package-qualified named type `p::t [..] x` carries its
  packed dims on the rightmost name of the ScopedName; read them there, as
  for the imported spelling `t [..] x`. Golden is the same on both spellings.
- § scopedEnumPortPaVar648 (src/ModuleEmit.cpp, the port route,
  SCOPEDENUMPORT): a scoped ENUM leaf port with packed dims is a
  packed_array_var, as the imported spelling and as the older scoped-struct
  rule.
- § tdElemMemberBoundViews648 (src/TypeEmit.cpp, the lts branch, TDMEMBOUND):
  a struct member over a logic typedef element with a binary packed bound:
  the member-scoped definition view keeps the operation, every other view
  folds at the left operand with reduceExpr's encoding.
- § patBinBoundViews648 (src/TypeEmit.cpp, the packed_array_typespec over a
  struct/enum leaf, PATBINBOUND): a binary bound keeps the operation in the
  definition view and folds at its left operand with reduceExpr's encoding
  (`-` INT, `+` UINT unless an operand reduces INT) elsewhere.
- § enumConstReducesInt648 (src/TypeEmit.cpp dimRedCt79, ENUMCONSTINT): an
  enum constant operand reduces INT whatever the enum's base type; ours
  answered UINT for every name that is not a parameter.
- § pavBinBoundFold648 (src/TypeEmit.cpp emitPackedStructArrayVar's mkBound,
  PAVBINBOUND): the variable's own range copy folds every binary bound as the
  typespec copy does, not only `<head>-<digits>`.
- § pkgTdPackedDimsWrapped648 (src/ModuleEmit.cpp materializeDefNetTs,
  PKGTDWRAP): Surelog v1.88 (commit ff34ff4110, CompileType.cpp:1803-1830)
  wraps the outer packed dims of a package-qualified logic/bit typedef in a
  fresh logic_typespec whose Elem is the typedef; the older law that shared
  the typedef and stretched its span (pass 290) is skipped. The wrapper of
  the scoped spelling is unlocated at its start, ends at the first
  dimension's end, and binds the typedef with no per-use clone; the typedef
  keeps its span.

Clauses and their pairs: CLAUSES.

## 3. Grid

`cases/` (tools: residues and controls) and tests/probe/r11u648repro/cases
(28 cases, strictly EQUAL, each with LAW). Grids: EB (named element bounds,
ports/variables/struct members, imported/scoped), EC (enum and typedef
elements with `N-1`, `N+1`, `K3+1`, `K3-1` bounds), PV (ports, enum / struct
/ logic typedef, imported / scoped), ER (logic typedef element, bound
shapes), OV (parameter override value encoding), PA (multi-dimensional
parameter assigns; the cause not taken).

Coverage on the final binary (73 cells): golden differs from the base in 46
cells; ours is strictly EQUAL in 49 cells, of which 22 were not equal on the
base (all now under tests/probe); no cell equal on the base is lost. Cells with an object neither golden nor the
base has: 0 new objects. idnew.py prints keys in 14 cells: every one is an
UNREACHED object the base already wrote (the base's leftover wrapper
typespecs at the declaration's line and the base's extra
packed_array_typespec), whose content or parent key the laws changed
(a constant now an operation with its ref_obj; a parent logic_net now none);
no object is reachable that golden lacks.

Residues (tools/probe/r11u648repro/cases): EB m_td_id (plain identifier
bound), EB/EC/ER/PV ports over a scoped logic typedef (port_td, port_tds,
port_t_*, ou_t_s, in_t_s: the port typespec route), ER var_td_ref (bound `N`
alone), EC var_t_ep (vector-typedef packed_array_var range encoding), EC
var_e_em / port_e_em (the definition ref_obj K3 unbound and an int_typespec
order), OV ep (override value), PA all (not taken), EB port_tp (type
parameter, base and ours alike).

## 4. Predicted movers (written before the gate)

- uhdm2rtlil struct_member_elem_writes_update_range default and testflags:
  CMP_NOTEQUAL to EQUAL.
- packed_array_enum_alias_width / _elem_read: stay not equal (content moves).
- No Surelog suite row predicted to move; no regression.
- Probe: the 28 new cases EQUAL; no older case moves.

## 5. Gate

Stages run: probe, surelog, uhdm2rtlil (`tests/sweep.sh --corpus "probe
surelog uhdm2rtlil"`) on the frozen final binary; exit 0.

- surelog: regressions=0 conversions=0 changes=0.
- uhdm2rtlil: regressions=0 conversions=2: struct_member_elem_writes_update_range
  default and testflags CMP_NOTEQUAL to CMP_EQUAL (as predicted).
- probe: regressions=0 conversions=13 changes=1 only-fresh=28 (the 28 new
  cases, EQUAL). Not predicted: 13 cases of passes 290 (T) and its verifier
  (VT) NOT_EQUAL to EQUAL, and T/t09_no_range NOT_EQUAL to STRICT_NOTEQUAL
  (name). They are the scoped package-typedef nets the pass-290 law shared;
  on Surelog v1.96 golden wraps them (§ pkgTdPackedDimsWrapped648), so the
  older law's own cases had been open since the pin moved past v1.88.

Content scan against the base's control sweep: 104 pairs moved (28 are the
new cases). Suite rows read against golden (normalized dumps, golden vs
control / golden vs ours):
- struct_member_elem_writes_update_range /d /t: converted.
- packed_array_enum_alias_width, _elem_read /d /t: 297 to 74 difflines.
- LogicTypespec (Surelog suite) /d /t: 53 to 50; `p::t [1:0][7:0] x`, the
  two-dim residue of § pkgTdPackedDimsWrapped648 (CLAUSES).
- ApbSlave, MiniAmiq, Scoreboard, SeqDriver, SimpleUVM, the ibex rows and
  prim_lfsr_perm: the base binary rerun on the row's own command line gives
  the same normalized dump as ours: a checkout path inside included-file
  names and `__FILE__` columns, not content.
- Tnoc: RAW_STRICT_EQUAL; no law of this pass fires in it (trace).
Probe rows moved and still open (290 T t01, t08, t16, t25, t26; VT vt01,
vt02, vt08, vt17): every one closer to golden than on the base.
