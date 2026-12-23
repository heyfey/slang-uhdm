# Pass 603 (r11u603repro): the strict comparison's `fullname`

Implementer: pass 603. Base f72fad7f4 (dev/slang-v12.2-surelog-v1.94-uhdm-v1.94-uhdm2rtlil-v0.71.2).
Direction everywhere: LHS, `-`, golden = Surelog v1.94; RHS, `+` = ours.

## The fifteen targets: the objects whose full name differs

`build/uhdm-strictcmp <golden> <ours>` on each row (default mode; the
testflags rows read the same). One line per family of objects in a test.

| test | kind | golden | ours | family |
|---|---|---|---|---|
| ElseLoopGenerate (10) | ref_obj (port high/low conn) | `work@dut.genblk1.arr[0].clk`, `...genblk1.arr[0].r.clk` | `work@dut.arr[0].clk`, `...arr[0].r.clk` | S: splice path (this pass, § spliceConnPath603) |
| genif_else_bare_loop (12) | ref_obj (port high/low conn) | `work@dut.genblk1.arr[i].r.d` | `work@dut.arr[i].r.d` | S |
| TypeParamRelayNameCapture (15/14) | ref_obj `W` in a range of a typespec | `<in>r_t.data.W` | `<in>data_t.W` | T: parent chain of the type parameter's range under a struct member |
| typeparam_relay_name_capture (15) | same | `<in>r_t.data.W` | `<in>data_t.W` | T |
| enum_array_unpacked_elem_write (16) | ref_obj `W` in the base range of a cast's enum typespec copy | `work@...c_s[0].c_i[0].q_e.W` | (none) | C: cast typespec copy in a generate scope |
| typaram_pav_dims (3) | ref_typespec / logic_typespec / range | `<in>data_t`, logic_typespec unnamed | logic_typespec named `data_t` | A: typedef alias through a type parameter (the objects pair up shifted: a name, not only a full name) |
| typaram_typedef_2d (5) | ref_typespec / logic_typespec | `pair_t` / `<in>pair_t` | `entry_t` / `<in>entry_t` | A |
| TypedefAlias (5) | struct_typespec / ref_typespec | `pkg::struct_t` | `second_alias_t` | A |
| func_zero_arg_reads_signal (5) | struct_typespec / ref_typespec of members | `hdr_t` at 12, `id_t` struct | `hdr_t` at 15, logic_typespec | A |
| genloop_two_ff_halves_unpacked_elem (8) | ref_typespec of an indexed part select of an unpacked element | `...g_rf[0].rf.rf` | `...g_rf[0].rf` | single |
| struct_arrayfield_nested_read (4) | ref_typespec of a member select | `<in>arr` | `<in>bundle_t.arr` | single |
| genscope_memory_dyn_index (1) | ref_obj `N` in a hierarchical generate index `g[N-1].dout_reg` | `...g[N - 1].dout_reg.g.N` | `...g[N - 1].dout_reg.N` | single |
| AssignmentPatternInAssignmentPattern (1) | ref_typespec | `work@top` | (none) | single |
| concat_folded_replication_port_actual (1) | ref_typespec | (none) | `work@dut.u_c.data_i` | single |
| cond_pattern_packed_struct_array_elem (2) | ref_typespec | (none) | `work@dut` | single |

Family S (2 tests) is the one whose rule this pass states and lands. The
others are named above with golden's name and ours; see Residues.

## § spliceConnPath603 (R11U603_SPLICECONN_OFF)

**What golden writes.** Surelog's `reduceUnnamedBlocks_`
(third_party/Surelog/src/DesignCompile/DesignElaboration.cpp:3054, called at
:204 after `elaborateAllModules_`) splices an unnamed generate block out of
the instance tree and hoists its children (a named block, a loop's
iterations) into the enclosing scope.  Everything named from the tree after
that (gen_scope_array, gen_scope, module_inst, nets) carries the hoisted
path `work@dut.arr[0]`.  But NetlistElaboration ran BEFORE the splice and
named every port connection's ref_obj `parent->getFullPathName() + "." + sig`
(NetlistElaboration.cpp:1290, 1375, 1702, 3123) and every gate terminal the
same way, so those keep the PRE-SPLICE path: `work@dut.genblk1.arr[0].clk`
(high conn), `work@dut.genblk1.arr[0].r.clk` (low conn).  The rule is
general: it holds for a loop or a named block hoisted out of an unnamed
then arm, else arm (with or without begin..end), case item, for module
instances, interface instances and gates, for every descendant (a nested
named block, an instance inside the hoisted instance), and two spliced levels
compose (`genblk1.genblk1`).  An else-if body is two levels in Surelog's
expansion (`genblk1.genblk1`, the reading of § genElseIfGateTermPath171).
Only the ref_obj that IS the connection: an operand, a part select, a
member of a hier path inside the connection keeps its name (e13, e21).

Why the targets opened on v1.94: Surelog #4348 (f256c75221) unrolls a loop
that is the whole bare else arm (`else for (...) begin : arr`), elaborating
it through the unnamed-block path (`genblk1.arr[i]`) instead of one plain
scope `arr`; so the ports below it picked up the pre-splice `genblk1`.  The
behaviour itself is older (`else begin for ... end`, e2, reads the same and
was STRICT_NOTEQUAL on the base).

**The law.** `pushGenBlk9` already models the splice (`genHoists9`).  The
law records, in the hoist branch, each hoisted child's pre-splice path
(`<pre-splice path of the spliced block>.<child>`, the spliced block's own
path read through the enclosing hoisted blocks, doubled for an else-if
body), and after `emitBlock` of a block whose pre-splice path differs from
its emitted path rewrites the emitted prefix of every port high_conn /
low_conn ref_obj and gate terminal ref_obj below it (gen scopes, module and
interface instances, recursively).  Site: src/ModuleEmit.cpp
(`spliceConnRewrite603`, `spliceConnElseIf603`, `spliceConnRename603`, and
the two halves in `pushGenBlk9`); state: src/law/LawState.h pass 603.

### Clause table (also `CLAUSES`)

Grid: tools/probe/r11u603repro/cases/elseloop (cases moved to
tests/probe/r11u603repro/cases/elseloop when they read STRICT_EQUAL on the
final binary).

| clause | kind | evidence |
|---|---|---|
| the block was hoisted by the splice of an UNNAMED generate block | B | e2_begin_else_loop (`else begin`, golden `genblk1.arr[0].clk`) / e8_named_if_loop (`else begin : g`, golden `g.arr[0].clk`, no splice) |
| gate terminals too | B | e6_gate_in_loop (golden `genblk1.arr[0].clk`) / e22_gate_named_if_loop (named, no splice) |
| an else-if body counts twice | B | e2_begin_else_loop (`genblk1.arr`) / e15_elseif_loop (`genblk1.genblk1.arr`) |
| two spliced levels compose | B | e17_then_begin_loop (`genblk1.arr`) / e16_two_level_unnamed (`genblk1.genblk1.arr`) |
| only the ref_obj that is the connection | B | e2_begin_else_loop (`.d(t)`: `genblk1.arr[0].t`) / e21_operand_conn (`.d(t & d)`: the operand keeps `arr[0].r.d.t`) |
| abstains: the module_inst of a hoisted child that did not trigger the splice | A | e19_notrig_sibling (golden `work@dut.genblk1.genblk2.r1`, ours `work@dut.genblk2.r1`; its ports convert) |

A second guard, measured on the probe trace scan of the first build: the
gates whose terminals an older law already named by the elaboration path
(§ genElseIfGateTermPath171, § genElseBeginIfDepth176,
§ genBlkHoistTermPath543: `termScope171 != prefix` in emitGates) are
recorded (`spliceConnDone603`) and left alone.  Their path can begin with the
emitted one when the spliced block and its hoisted child share a name
(`genblk1` holding `genblk1`), so a prefix test re-prefixed them
(`work@dut.genblk1.genblk1.c` -> `...genblk1.genblk1.genblk1.c` on 34 EQUAL
probe cases of passes 171, 176, 182, 185, 543; all STRICT_EQUAL again on the
final binary).

### Grid (golden / pristine / patched)

Every cell judged by the full names of the port connection and gate terminal
ref_objs (the only objects the law writes), golden against pristine against
the final binary; `cases/` = tests/probe/r11u603repro/cases/elseloop, `res/`
= tools/probe/r11u603repro/cases/elseloop (residues).

| cell | shape | golden | pristine | patched |
|---|---|---|---|---|
| cases/e1_bare_else_loop | `else for` bare | `genblk1.arr[i].*` | `arr[i].*` (10) | STRICT_EQUAL |
| cases/e2_begin_else_loop | `else begin for` | `genblk1.arr[i].*` | 10 differ | STRICT_EQUAL |
| cases/e3_bare_if_loop | then arm bare loop | `genblk1.arr[i].*` | 10 differ | STRICT_EQUAL |
| cases/e17_then_begin_loop | `if begin for` | `genblk1.arr[i].*` | 10 differ | STRICT_EQUAL |
| cases/e10_named_if_in_unnamed_if | named block hoisted | `genblk1.arr.*` | 5 differ | STRICT_EQUAL |
| cases/e11_nested_inst | instance inside the hoisted instance | `genblk1.arr[i].r.u.*` | 22 differ | STRICT_EQUAL |
| cases/e12_nested_named_block | named block below the loop | `genblk1.arr[i].s.*` | 10 differ | STRICT_EQUAL |
| cases/e15_elseif_loop | else-if body | `genblk1.genblk1.arr[i].*` | 10 differ | STRICT_EQUAL |
| cases/e16_two_level_unnamed | two spliced levels | `genblk1.genblk1.arr[i].*` | 10 differ | STRICT_EQUAL |
| cases/e21_operand_conn | `.d(t & d)` | port refs only; operands keep | 8 differ | STRICT_EQUAL |
| cases/e23_iface_port | interface instance + port | `genblk1.arr[i].bi`, `.c.b` | 6 differ | STRICT_EQUAL |
| cases/e6_gate_in_loop | gate in the loop | `genblk1.arr[i].clk` (selects keep) | 2 differ | STRICT_EQUAL |
| cases/e4_noif_loop, e9_unnamed_loop_in_if, e14_region_loop, e8_named_if_loop, e20_gate_named_block, e22_gate_named_if_loop | no splice / named parent / older law | as ours | STRICT_EQUAL | STRICT_EQUAL (unchanged bytes) |
| res/e19_notrig_sibling | non-triggering hoisted sibling | ports `genblk1.genblk2.r1.*`, module_inst `work@dut.genblk1.genblk2.r1` | 11 differ | ports right; module_inst differs (abstention) |
| res/e7_case_default_loop | case-default bare loop | `genblk1.arr[i].*` | fullname + line | fullname right; gen_scope line differs (another rule) |
| res/e5_named_block_in_unnamed_if | bare named begin..end in an else body | `genblk1.arr.*` | NOT_EQUAL (Surelog compiles the block as a statement) | the 5 names it moves are golden's |
| res/e13_highconn_forms | struct member actual `.k(s.f)` | port refs `genblk1...` | NOT_EQUAL (other object) | the 16 names it moves are golden's, counted one by one |
| res/e18_elseif_bare_loop | `else if (C) for` bare | one scope `arr`, genvar unbound (Surelog #4348 covers only the plain else) | NOT_EQUAL | unchanged |

Coverage: of the cells where golden's connection names differ from the
base's (e1-e3, e5, e6, e7, e10-e13, e15-e17, e19, e21, e23: 16 cells), the
law reproduces every connection name in all 16; the one object it abstains
on is the module_inst full name of e19 (and v11u543 VA/a15), which is not a
connection.  On the six cells where golden names our way it changes no byte.

Switch identity: R11U603_OFF=1 and R11U603_SPLICECONN_OFF=1 each write the
pristine binary's bytes on all 23 grid cells (cmp).

## Prediction (written before the stages ran)

- probe: the 18 new cases under tests/probe/r11u603repro read EQUAL (new
  rows); v11u543repro/cases/VA/a15 CHANGE STRICT_NOTEQUAL fullname(9) ->
  fullname(1) (its 8 port refs convert, its module_inst `u2` is the
  abstention); no other probe case moves (trace scan of all 41221 cases on
  the first build: the law fired on those 19 cases and on 34 older gate
  cases; those 34 read STRICT_EQUAL against golden on the final binary, run
  one by one).
- surelog: ElseLoopGenerate default and testflags CONVERSION to EQUAL.
- uhdm2rtlil: genif_else_bare_loop default and testflags CONVERSION to EQUAL
  (database bytes move; downstream verdict to be read by the landing gate).
  No other suite row moves (trace scan of every surelog and uhdm2rtlil test,
  default arguments: the law fires on these two only).
- svtests: no row moves (trace scan of the 2346 rows: no firing).

## Gate (final binary; stages probe surelog uhdm2rtlil svtests, no downstream)

    probe:      regressions=0 conversions=0 changes=1 only-fresh=18
                CHANGE v11u543repro/cases/VA/a15 STRICT_NOTEQUAL fullname(9) -> fullname(1)
                (the 18 new cases r11u603repro/cases/elseloop: EQUAL)
    surelog:    regressions=0 conversions=2 changes=0
                CONVERSION ElseLoopGenerate default / testflags -> CMP_EQUAL
    uhdm2rtlil: regressions=0 conversions=2 changes=0
                CONVERSION genif_else_bare_loop default / testflags -> CMP_EQUAL
    svtests:    regressions=0 conversions=0 changes=0

Observed movers = predicted movers, row for row.  uhdm2rtlil rows whose
database bytes moved: genif_else_bare_loop (both modes) only; its downstream
verdict is the landing gate's to read.  The downstream stage was not run.

No independent verifier has run yet (implementer of a campaign pass; the
verifier follows).

## Residues

- tools/probe/r11u603repro/cases/elseloop/e19_notrig_sibling (and probe
  v11u543repro/cases/VA/a15): the module_inst of a hoisted child that did
  NOT trigger the splice keeps the spliced block in its own full name
  (golden `work@dut.genblk1.genblk2.r1`, ours `work@dut.genblk2.r1`):
  its m_parent stays the spliced block (ModuleInstance.cpp:383, the reading
  of § genBlkHoistNoTrig543, which names the gen_scope_array but not the
  instance).  The next law: the module_inst full name of a child of a
  non-triggering hoisted block takes genBlkNoTrig543's instance path.
- e7_case_default_loop: names right; the loop's gen_scope / gen_scope_array
  under a case-generate `default:` bare loop span line 13 (the instance
  item) in golden, 12 (the loop) in ours (strict `line`).
- e5_named_block_in_unnamed_if: Surelog compiles a bare named `begin : arr`
  inside an unnamed else body as a procedural block (cont assign becomes an
  assignment under `begin`); NOT_EQUAL, another rule.
- e13_highconn_forms: NOT_EQUAL on another object (the `.k(s.f)` struct
  member actual); every name the law moves is golden's.
- e18_elseif_bare_loop: `else if (C) for ...` bare: Surelog v1.94 still
  elaborates the loop body once as a plain scope `arr` (#4348 covers the
  plain else only); NOT_EQUAL, unchanged by the law.

The other thirteen targets (table at the top) are not this rule:
- T (TypeParamRelayNameCapture, typeparam_relay_name_capture): the ref_obj
  `W` in the range of a type parameter's default `logic [W-1:0]` reached
  through a struct member: golden's parent chain runs through the member
  (`<in>r_t.data.W`), ours through the type parameter (`<in>data_t.W`): a
  typespec copy / parent question, not a path.
- C (enum_array_unpacked_elem_write): the `W` of the base range of the cast
  `q_e'(...)` enum typespec copy in a generate scope: golden
  `work@...c_s[0].c_i[0].q_e.W`, ours no full name.
- A (typaram_pav_dims, typaram_typedef_2d, TypedefAlias,
  func_zero_arg_reads_signal): a typedef alias (through a type parameter or
  a package alias) is a differently named typespec object in golden
  (`pkg::struct_t` vs `second_alias_t`, `pair_t` vs `entry_t`); the strict
  pairing shifts, so it is more than a full name.
- singles: genloop_two_ff_halves_unpacked_elem (`...g_rf[0].rf.rf` vs
  `...g_rf[0].rf`, the ref_typespec of an indexed part select of an
  unpacked element), struct_arrayfield_nested_read (`<in>arr` vs
  `<in>bundle_t.arr`), genscope_memory_dyn_index (the index `N` of
  `g[N-1].dout_reg`: `...dout_reg.g.N` vs `...dout_reg.N`),
  AssignmentPatternInAssignmentPattern (a ref_typespec `work@top` vs none),
  concat_folded_replication_port_actual (a ref_typespec none vs
  `work@dut.u_c.data_i`), cond_pattern_packed_struct_array_elem (two
  ref_typespecs none vs `work@dut`).
