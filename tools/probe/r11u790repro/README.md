# r11u790repro: three UVM rows of sv-tests that each differ in one strict field

Base: the pushed head 749b03724b plus passes 783 and 786 as verified (a
local commit, the same sources as the landed head f7bde61710).
Implementer pass, with no independent verifier yet. The master assigns one.

## Step 0: the rows on the base

| Row | Verdict | First divergence |
|---|---|---|
| uvm_many_to_one | STRICT_NOTEQUAL type #91777 | the shared home ref_var `uvm_pkg::uvm_phase::add::pred` 917:40 (b_pkg's copy of the out-of-body `uvm_phase::add`, `foreach (with_phase.m_predecessors[pred])`): golden's array_typespec `edges_t` 443:11 carries a ref_typespec alias; ours is the class_defn's own `edges_t` (range first) |
| uvm_use_models_pipelined_get_put | STRICT_NOTEQUAL type #91923 | the same |
| uvm_ac_config_db | STRICT_NOTEQUAL actual, 4 objects | indexed_part_select `data` of `accesses[i0].data[i1*8+:8]` uvm_reg_map.svh 2245:38 in the sfr_agent_pkg and sfr_test_pkg copies of `uvm_reg_map::do_bus_access`: golden binds typespec_member `data`, ours is unbound |

uvm_many_to_one also holds cause A: after cause C, its 10 copies of the same
part-select were its only difference.

## § dottedPropOwnTsCopy790 (cause C)

src/ParamEmit.cpp, inside § cloneLvSharesHomeUnitTs465 (design-final).
Switch `R11U790_DOTPROPTS_OFF`.

Law 465 types the shared home object of an importer copy's loop variable
(§ cloneLoopVarShared37) with the typespec that the home package's elaborated
view gave its own loop variable. It does this under a $unit import of the
home package, direct or through a package chain: test.sv's file-level
`import uvm_pkg::*`, or the driver bfm's `import mbus_pipelined_agent_pkg::*`.
Once 465 has acted, law 774 (the class listing's answer) no longer sees a
placeholder there.

Golden: when the home foreach iterates a DOTTED reference to a class
property declared with the class's typedef (`w.m_p`, `x.m_p`,
`with_phase.m_predecessors`), the home object binds the PROPERTY's own copy
of the typedef: the typespec under the class variable of that name, whose
typedef alias is the class's typedef object. The law replaces 465's answer
with that copy when the copy's alias is exactly 465's answer and exactly one
class variable matches.

- c09 (dotted) against c02 (the bare property name): golden keeps the home's
  answer for a bare name.
- c01 against c03 (the same type written anonymously): there is no copy.
- c04: a dotted int queue property of a typedef. The scalar index's home takes
  the queue's copy as well.
- c05: the property read through a local handle.
- c06, c07 (controls): a local or a formal of the typedef, read by name,
  keeps the home's answer.
- c08 (control): no $unit import. That is law 774's ground, equal on the base.
- Coverage: the law reproduces golden in 4 of the 4 grid cells where golden
  shows the behaviour (c01, c09, c04, c05), in both modes.
- Not a clause: law 465's own predicate (a $unit import reaches the home).
  The law sits inside 465. Golden is the same on c01 and c08.

UVM firings on uvm_many_to_one: add::pred and add::succ (three loops each),
sync::succ, unsync::succ.

## § clsParentedPkgStructBinds790 (cause A)

src/UhdmExporter.cpp, in § cloneHierArrElemMember478. Switch
`R11U790_CLSPARENTSTRUCT_OFF`.

Law 478 binds a member that follows an array element in an import copy's
dotted path to the member of the array's element struct. It abstains when the
struct's parent is a class (am03 to am06: a struct typedef declared in a
class stays unbound in golden). On the rows, the clone's `accesses[i0]` is
bound to the elaborated home's `accesses`. Its element struct is the shared
object of `pure virtual function void order(ref uvm_reg_bus_op q[$])`
(uvm_reg_map.svh 68:40). Ours and golden alike parent that object at a class
that is written outside the packages: `test` of $unit in uvm_many_to_one,
`sfr_monitor_concrete` of the interface sfr_monitor_bfm in uvm_ac_config_db,
and in uvm_messaging_example a module (so that row bound already). Golden
binds the member all the same.

The law keeps the abstention only for a struct that stands inside the
parenting class's span (same file, between its start and end), which is
where a class declares it. A class also lists a parented object among its
typedefs, so that listing cannot tell the two cases apart.

- a02 (a class written in the module parents the formal's struct) against
  a01 (the struct declared in a class): golden binds a02 and leaves a01
  unbound. The two cases differ in where the struct is declared; a01 also
  drops the pure virtual formal, which is what parents the object.
- a03 (control): no class in the module. Equal on the base.

## Rows (our binary on each row's own command line)

| Row | Base | After both laws |
|---|---|---|
| uvm_many_to_one | STRICT_NOTEQUAL type | STRICT_EQUAL (after C alone: actual=10) |
| uvm_use_models_pipelined_get_put | STRICT_NOTEQUAL type | STRICT_EQUAL |
| uvm_ac_config_db | STRICT_NOTEQUAL actual | STRICT_EQUAL |
| uvm_ef_vif_config_db (one of pass 783's rows) | STRICT_EQUAL | STRICT_EQUAL |

The object-key listing finds 0 keys beyond golden and the base on all three
converted rows. With `R11U790_OFF` the binary gives the base's bytes on
uvm_many_to_one.

## Cells

- Grid: every case here, in the parse and the elaborated mode. Surelog logs
  are free of `ERR:` and `SNT:`, and every exit status is 0.
- New objects (a key that neither golden nor the base has): 0 in every cell
  and mode.
- With `R11U790_OFF` the binary gives the base's bytes on every case in both
  modes.
- Neighbours, base against this binary, bytes, both modes: 2258 dut.sv cells
  of passes 37, 183, 241, 265, 459, 465, 478, 482, 753, 774, 777 and 781 with
  their verifiers. Only this pass's cases move. The few cells slang rejects
  give no database with either binary.

## Gate prediction (written before the gate; stages probe, surelog, svtests)

These counts are against the committed baselines, which do not yet promote
passes 783 and 786.

- probe: regressions=0. Conversions are 786's 19. Fresh rows are the 12 cases
  here, all EQUAL, plus the fresh rows of r11u783, v11u783, r11u786 and
  v11u786.
- surelog: regressions=0, conversions=0. No suite row moves.
- svtests: regressions=0, conversions=8. Five are pass 783's (the base):
  uvm_ef_vif_config_db, uvm_id_register, uvm_use_models_bidir_get_put,
  uvm_use_models_bidir_item_done, uvm_use_models_unidirectional. Three are
  this pass's: uvm_many_to_one, uvm_use_models_pipelined_get_put and
  uvm_ac_config_db.

## Gate on the final binary (probe, surelog, svtests), exit 0

The gate came out exactly as predicted:
- probe: regressions=0 conversions=19 (pass 786's) only-fresh=358. All 12
  of this pass's cases read EQUAL.
- surelog: regressions=0 conversions=0.
- svtests: regressions=0 conversions=8. These are the five of pass 783 and
  this pass's uvm_ac_config_db, uvm_many_to_one and
  uvm_use_models_pipelined_get_put.

The content scan against control/base786 (the sweep of exactly this base)
reads content moved: 12. All 12 are this pass's fresh cases (ONLY_SWEEP).
No open row moved. The two RAW_STRICT_EQUAL pairs (r11u123canon t07, tnoc)
are the usual ones.

## Surelog bug (recorded, not a target)

c02's first form, `foreach (m_p[q]) q.m_p[this] = 1;` in an out-of-body
method of class C (the loop variable is a key of `bit m_p[C]`):
`-elabuhdm` reports `[ERR:UH0725] Unresolved hierarchical reference
"q.m_p[this]"`. The reference is legal: LRM 7.8.4 makes `q` a key of type C,
and 8.22 allows a member access through a handle. The case was rewritten
without the read.
