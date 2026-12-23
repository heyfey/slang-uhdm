# r11u647repro: a package struct's copy behind a type parameter, and a path whose middle select is an operator expression

Implementer pass 647 (base eea998409; slang v12.2, Surelog and UHDM v1.96,
uhdm2rtlil v0.71.4; every golden is Surelog v1.96's). No independent
verifier had run when this README was written.

## Table by cause (the three brief tests, both modes)

Each row was read on its own command line from the control sweep
eea998409 (golden from the cache, ours from the pristine binary), first
object by uhdm-cmp, then every object (strict comparator, idlist, parent
chains). LHS = golden, RHS = ours.

| test | what differs | where, which view | cause | taken |
|---|---|---|---|---|
| struct_port_array_elem_member_partsel | `ref_typespec (work@dut.u_m.nd_req_i ... reps.reps_t)` reads `logic_typespec (reps_t)` (vpiInstance p, the declaration's span) where ours reads the listing `p::reps_t` | the elaborated child `u_m`: the copies of `p::nd_req_t` behind the port, both modes | C1: a type parameter overridden by a package struct typedef (`.nd_req_t(p::nd_req_t)`) holds per port / net a deep copy of the package's object in which every package scalar typedef reads its bare pre-qualification name; ours shared the listing (pass 637's abstention TA ta12; tpPkgBoundTs620's "written with its body" arm) | **yes**, § tpPkgAggCopyBare647 |
| struct_port_array_elem_member_partsel | `nd_req_i.d_req[d-2].reps[31:0]` in a generate-for: golden a `bit_select d_req` with the operation as its index, names spaced `d - 2`; ours a `ref_obj` named by the raw text `d_req[d-2]` | definition view (hier_path text emitter, CFC route) and elaborated view (ExprEmit dotted range-select arm) | C2: a middle component of a path selected by an operator expression | **yes**, § defGenCfcMidOpIdxSel647 (definition view), § elabHpMidOpIdxSel647 (elaborated view) |
| struct_port_array_elem_member_partsel | the elaborated index's parent: the bit_select (golden) where the plain path has it at the hier_path | elaborated view, the path an arm of `valid_i ? ... : '0` | C2 (a clause of it: an unbased unsized literal operand beside the path) | **yes**, inside § elabHpMidOpIdxSel647 |
| struct_param_indexed_member_read | a struct member typed by a typedef of a typedef that adds a packed dimension (`grp_fmt_alias_t`): golden binds the package's shared listing `p::grp_fmt_alias_t`, located at the member's first bare use; ours a bare LAW S copy with an alias | the package listing and every binding | C3: the listing a `typedef t1 [N:0] t2` binds (pass 16's LAW S copy, bareScalarTypedefVarTs, excludes an alias of an alias but not an alias that adds a dimension); grid TA (39 cells) shows the rule at every position but also other causes per position | no (grid kept as evidence: tools/probe/r11u647repro/cases/TA) |
| struct_param_indexed_member_read | a long tail (1128 dump lines) behind C3 | many | not cut | no |
| stamped_gen_param | a gen-loop localparam typed `q2::row_t` (a typedef of a packed array of an enum typedef, pass 111's FACE-3 form) binds a located 3:11 copy; golden's copy is unlocated and its element reference reads `<in>q2::row_t` | elaborated gen scopes | C4: pass 111's FACE-3 copy at a localparam (SG sg06) | no |
| stamped_gen_param | the elaborated constant's typespec: golden the VALUE's type (`row_t`, the member element clone), ours the declared `q2::row_t`; sg07 / sg10 show the constant's typespec is present or absent by shape | elaborated gen scopes | C5 | no |
| stamped_gen_param | the definition view's hier_path `q2::IMPL.UnitTypes[grp]` (span, bit_select full name) | definition view | C6: a package-qualified path in a parameter assignment, not this pass's route | no |
| stamped_gen_param | a range's parent, a width constant's parent (parent field only) | elaborated view | C7 | no |

C1 and C2 are the only causes of struct_port_array_elem_member_partsel;
with both laws the two rows read STRICT_EQUAL (643 and 553 objects). The
other two tests keep their first difference: C3 is the general rule the TA
grid shows (golden binds the shared listing at every position of the
`dim` form, unlocated when referenced qualified, located at the first bare
reference), but every cell of the grid also carries a second cause, so no
pair isolates it on the pins of this pass; C4 to C7 are pass 111's and pass
161's ground and need their own grids. None of them needs passes 643 to
646.

## The laws

### § tpPkgAggCopyBare647 (R11U647_PKGAGGCOPY_OFF), src/ModuleEmit.cpp, src/ParamEmit.cpp

Surelog v1.96 (CompileType.cpp bindInstanceTypeParam) compiles every
declaration written with the type parameter's name against the instance's
override and takes a UHDM `clone_tree` of the bound typespec. The clone of
a package struct or union written with its body copies every typespec its
members reach, the Typedef_alias target of a scalar typedef member
included, and the copy of that scalar typedef carries the name it had
before UhdmWriter qualified the package listing: `w_t`, vpiInstance the
package, the declaration's span. Pass 620's tpPkgBoundTs620 returns the
listing object for a struct written with its body (its copy reads equal
when nothing inside is renamed); this law mints the deep copy
(pkgAggCopy647, clone_tree, then the bare rename) at each port and net
where something is renamed (pkgAggRenames647). Golden (PK):

- one copy per port, unparented; one per net, parented at the net unless a
  continuous assignment writes the net whole (the rule pass 637 measured
  for module typedefs; pk17 against pk20, pk21);
- a copy is minted for a net only when the net is listed (a port's internal
  net that the module does not list mints none: the target);
- the type parameter keeps the package's object for a qualified override
  (`.T(pk::s_t)`, pk03), and a copy parented at the parameter for a bare
  imported override (`.T(s_t)`, pk19, pass 620's tpListBareBound620 arm);
- members written inline (pk04) or an enum member (pk14) rename nothing:
  the base's sharing stands.

### § defGenCfcMidOpIdxSel647 (R11U647_DEFHPOPIDX_OFF), src/TypeEmit.cpp

The definition view of a path on the right side of a generate-for
continuous assignment (pass 161's CFC route, defGenRoute161 = 2) whose
MIDDLE component is selected by an operator expression
(`nd_req_i.d_req[d-2].reps[31:0]`): golden's `bit_select d_req` spans the
member name, stores the path so far as Surelog decompiles it
(`nd_req_i.d_req[d - 2]`), its index operation is parented at the
hier_path and its references store no full name (read through the path:
`<scope>.<hp name>.d`). The trailing part-select or indexed part-select
stores the decompiled path too. Ours stored the scope-qualified text and
parented the index at the select.

### § elabHpMidOpIdxSel647 (R11U647_HPOPIDX_OFF), src/ExprEmit.cpp, src/ParamEmit.cpp, uhdm_main.cpp

The elaborated view of a dotted path ending in a range select whose
component (base or middle) is selected by an operator expression: golden
a `bit_select` named by the component's base, spanning it, full name the
path so far spaced as Surelog decompiles it, its index the operation
(unfolded in the default mode). The path's name and full name and the
trailing select's full name spell the index spaced (`d - 2`). The index is
parented at the hier_path, or at the select when the operation the path is
an operand of has an unbased unsized literal operand (`v ? p : '0`,
`p & '1`; golden HP h06, h10, h15 against h13, h14, h08, h12). Inside an
if or case generate block golden names the path through the parameter's
value (`s.arr[2 - 1]`): the law abstains there (q10). Under --elabuhdm
the elaborator folds the index of each generate copy and leaves the old
operation and a value constant unreached; golden saves with garbage
collection on, so they leave the file before the save
(hpOpIdxOrphans647).

## Grids

Under tools/probe/r11u647repro/cases (residues) and
tests/probe/r11u647repro/cases (cases that read strictly EQUAL in both
modes on the final binary):

- PK (23 cells): the package struct override. 16 cases, 7 residues
  (pk01, pk07 module typedefs: pass 637's ground; pk02 equal on the base;
  pk11, pk16 bit / int member: the base's package listing lacks the
  member's Typedef_alias; pk13 ordered override; pk22 body net: the
  definition view's net type).
- HQ (14 cells) and HP (15 cells): the operator-indexed middle component.
  26 cases, 3 residues (h09 concatenation operand: pass 161's route 0 in
  the definition view; q10 if-generate; q11 base component in the
  definition view).
- TA (39 cells) and SG (10 cells): evidence for C3 and C4 to C7, not taken;
  every cell reads the same bytes with the pass's binary as with the base.

Measured with tools/probe/r11u647repro/bin/mk_ta.py (TA generator) and the
cell runner of the campaign (golden, base, ours per cell; strict
comparator; idlist of every object; parent chains).

## Coverage

Final binary, every cell in both modes (default and --elabuhdm; the two
modes read the same verdicts), golden against the base and ours:

| grid | cells | golden differs from the base | ours right | still open | equal on the base, not equal now |
|---|---|---|---|---|---|
| PK, HP, HQ | 52 | 42 | 33 | 9 (residues below) | 0 |
| TA, SG (evidence, causes not taken) | 49 | 40 | 0 | 40 (bytes unchanged) | 0 |

- Switch off (`R11U647_OFF=1`): 202 of 202 runs (101 cells, two modes)
  write the base's bytes.
- Objects neither golden nor the base has (idnew): none in the default
  mode. Under --elabuhdm the elaborator's own unreached pre-clone generate
  paths (the base holds them too, the same number of objects: golden saves
  with garbage collection, so it holds none) read under the law's names
  (`nd_req_i.d_req[d - 2]...`, a bit_select where the base had a ref_obj
  `d_req[d-2]`), and the definition-view select of h03 / q03 now has
  golden's key while the base's unreached elaborated copies keep theirs:
  re-keyed objects, not new ones. The operation and value constants the
  elaborator leaves when it folds the law's index are swept
  (hpOpIdxOrphans647).
- Parent records (strictcmp --parent 3): no cell that was measurable on
  the base rises (q03 6 -> 5); the parent-only records left in converted
  cells are the base's (a `$unit` typedef's design parent in HQ, the
  package union listing's parent in pk15, the import typespec of pk19, the
  literal part-select bounds under a `?:` in h06 / the target).
- Targets: struct_port_array_elem_member_partsel default and testflags
  read STRICT_EQUAL (643 and 553 objects), idnew empty against the base;
  their parent-only records (a gen-local variable's typespec, the literal
  bounds of `reps[31:0]`) are the base's. stamped_gen_param and
  struct_param_indexed_member_read keep their first difference (bytes of
  the first difference unchanged).

## Predicted movers (written before the gate)

- uhdm2rtlil struct_port_array_elem_member_partsel default and testflags:
  CMP_NOTEQUAL -> STRICT_EQUAL (conversions, the target).
- No regression. Open rows whose content may move: Rggen (Surelog suite,
  `register_if[6+7*i+6].value[0+1*l+:1]` in a generate loop: an operator
  base index of an indexed part-select path), rows with a type parameter
  overridden by a package struct holding a scalar typedef member.

## Gate (final binary, stages probe, surelog, uhdm2rtlil)

Exit 0; `regressions=0` in every stage.

- probe: `regressions=0 conversions=5 changes=0 only-fresh=42`. The 42
  fresh rows are this pass's cases. The 5 conversions were not in the
  prediction: r11u255repro C/c09 and E/e07, v11u255repro C/vc02_arm_exprsel
  and r11v178repro hx/x08_genfor (a generate path whose middle select is an
  operator expression: § defGenCfcMidOpIdxSel647, § elabHpMidOpIdxSel647),
  and v11u305repro VT/vt21_tp_ovr_pkgstruct (pass 620's abstention, a
  package struct override whose member is another package typedef:
  § tpPkgAggCopyBare647).
- surelog: `regressions=0 conversions=0 changes=0`.
- uhdm2rtlil: `regressions=0 conversions=2`:
  struct_port_array_elem_member_partsel default and testflags, as predicted.

## Content scan (gate against the control sweep eea998409)

51033 pairs differ in bytes; 50936 STRICT_EQUAL, 3 RAW_STRICT_EQUAL, 42
ONLY_SWEEP (the new cases), 94 with content moved:

| rows | verdict | read |
|---|---|---|
| the 5 probe conversions above | STRICT_NOTEQUAL fullname / name | gate conversions |
| struct_port_array_elem_member_partsel (2) | NOT_EQUAL | gate conversions |
| ibex rows and prim_lfsr_perm (uhdm2rtlil, 36), MiniAmiq, Scoreboard, SeqDriver, SimpleUVM (surelog, 7), ApbSlave (2, a column) | NOT_EQUAL / STRICT_NOTEQUAL col | the checkout path in a `__FILE__` string: the pristine binary run in this worktree on each row's own command line reads STRICT_EQUAL (--canon-fullname 2) against the gate's database, 45 of 45 |

No open row moved. Rggen (predicted as a possible content mover) did not
move.

## Residues

| cause | cells / rows |
|---|---|
| a bit or int scalar typedef member: the base's package listing lacks the member's Typedef_alias (golden has it), the copy inherits it | PK pk11, pk16 |
| an ordered override (another first difference) | PK pk13 |
| a body net `wire T v = i;` (the definition view's net type) | PK pk22 |
| module-local struct typedefs (pass 637's ground) | PK pk01, pk07 |
| a concatenation operand in the definition view (pass 161's route 0) | HP h09 |
| an if-generate block: golden names the path through the parameter's value | HQ q10 |
| an operator index on the BASE component in the definition view | HQ q11 |
| C3 (typedef of a typedef with an added dimension: the shared listing) and its tail | struct_param_indexed_member_read (2 rows); TA grid |
| C4 to C7 (pass 111's FACE-3 copy at a gen localparam, the constant's value type, a package-qualified parameter path, parents) | stamped_gen_param (2 rows); SG grid |
