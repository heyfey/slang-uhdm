# r11u774repro: the 21 UVM rows of sv-tests that still fail uhdm-cmp

Base: the pushed head cae201e5d plus pass 769 as verified, pass 771
without its law-4 hunk, and passes 772 and 773 as delivered (a local
commit). Implementer pass. No independent verifier has run yet; the master
assigns one.

## Step 0: the rows on the base

- 20 rows stop at a golden `constant` where ours writes a ref_obj: the
  enum operand of `uvm_component::...` `return (... != UVM_...)` at
  uvm_component.svh 3426:48, in the importing packages' copies.
- uvm-examples/uvm_param_vif_config_db: the same cause. uhdm-cmp names a
  wrong package for it (it pairs the wrong package after a failed match);
  the strict walk shows the same divergence as the other 20.
- The 8 packet rows of pass 772 read STRICT_EQUAL.
- 12 sampled equal rows read STRICT_EQUAL. The suite rows (SimpleUVM,
  SeqDriver, MiniAmiq, ApbSlave in both modes, Scoreboard, BuildUVMPkg in
  both modes) read STRICT_EQUAL.

## § impCloneRetEnumOperandFold774

Switch `R11U774_IMPCLONEENUM_OFF`; src/StmtEmit.cpp, at law
oobClsRetEnumOperandFold762's site.

An importing package's copy of an out-of-body subroutine (a class method or
a package function) folds a bare package enum constant operand of the
return's top operation into a constant, as the class listing's copy does
(law 762) and the home listing does (law 407). The copy's reference has no
actual (the import clone's ref_obj is unbound), so the name is resolved
through the home package, then the enum constant map.

Cases tests/probe/r11u774repro/cases/P, clauses in CLAUSES. Residues:
tools/probe/r11u774repro/cases/P/p04_class_enum (an enum declared inside
the class: an enum_typespec name difference in the parse view, unchanged
from the base) and p12_param_operand (a package parameter operand: golden
folds it into a constant with a ref_typespec to an int_typespec copy).

## § cloneHomeLoopVarClsListing774

src/UhdmExporter.cpp, a pass run before the save after law
oobClsTdArrPropLoopVarShares753's binder. Switch `R11U774_CLONEHOMELV_OFF`.

An importer's copy of a subroutine binds its foreach loop variable to the
home's object of that variable (law cloneLoopVarHomeObject183: a ref_var
with the home name, listed by no foreach). Golden types that object with
the typespec the class listing's loop variable has, when that variable is
getSimpleVarFromTypespec of the decoded typespec and shares it. Ours kept
the placeholder named for the variable, or, over a formal of the class's
array typedef, the clone's degraded object of that formal (law 36).

The law takes the class listing's variable when it is an array_var or a
class_var, or a scalar variable over a dotted member reference; one object
across all class listings, or nothing. UVM sites: uvm_phase::add
(`foreach (with_phase.m_predecessors[pred])`, then
`foreach (m_end_node.m_successors[succ])`),
uvm_phase::get_adjacent_predecessor_nodes
(`foreach (p.m_predecessors[next_p])`, golden an unlocated int_typespec),
uvm_phase::get_predecessors_for_successors
(`foreach (pred_of_succ[pred])`).

Abstentions: a scalar loop variable over a bare name (r11u248 S/s03,
r11u244 N/n12, v11u238 D/d02, v11u244 E/e07). Golden binds the iterated
array's own typespec there, and our class listing variable differs from
golden's in those cells (an int_var where golden lists an array_var), so
taking ours would move a wrong object. With the loose rule these four
changed bytes and stayed NOT_EQUAL; with the abstention they keep the
base's bytes. Residues: Q/q05 and q09 (a queue property of a typedef: the
home object is an unnamed array_typespec on the base, golden the
typedef's listing; unchanged).

Conversions outside this pass: tests/probe/v11u265repro/cases/VB/vb02 and
tools/probe/v11u258repro/cases/VA/va16 read STRICT_EQUAL in all four modes
(STRICT_NOTEQUAL on the base).

## § cloneClsScopedFormalWritten774

src/TaskFuncEmit.cpp, in law classScopedTdImportCopyUnsupported36's
branch. Switch `R11U774_CLONESCOPEDFML_OFF`.

The importer's copy of an out-of-body method whose formal is written
`C::td` (C the method's class) degrades like the bare name (law 36), but
keeps the name as written. Without a direction keyword it spans the
qualifier `C::` alone (compileTfPortList's placement, law
clsScopeFormalQualSpan234); with one, the whole type. UVM:
`uvm_cache::set_max_size(uvm_cache::size_t max_size=256)` (golden
`uvm_cache::size_t` 206:39-206:50, ours `size_t` to 206:56) and
`uvm_lru_cache::m_update(uvm_lru_cache::node_type node)`.

Abstention: a typedef of the method's own class (R/r05 `typedef cache
this_t`: golden a class_typespec `ap::this_t`, a separate rule). Residue:
R/r03 (a bare-name formal; unchanged from the base).

## Neighbour scan

Every case of tests/probe and tools/probe that imports a package, has an
out-of-body definition and a foreach or a scoped formal, plus the cases of
passes 762, 407, 127, 772, 768 and their verifiers (1001 cases): base.bin
against the final binary, bytes. Changed: this pass's cases, the three
conversions of law 1 (tools/probe/r11u772repro/cases/N/n01, n02,
tools/probe/v11u762repro/cases/G/g15: STRICT_EQUAL in all four modes) and
the two of law 2 above. With all three switches set, all 1001 keep the
base's bytes.

## Rows after the laws

The first divergence of the strict walk (scratch comparator, past stage
one), the 21 rows, after each law:

- base: 20 rows at the golden `constant` at uvm_component.svh 3426:48,
  uvm_param_vif_config_db the same.
- law 1: 19 rows at golden array_typespec `edges_t` 443:11 where ours wrote
  the placeholder `pred` 917:40 (uvm_phase::add); 2 rows
  (uvm_many_to_one, uvm_use_models_pipelined_get_put) stop at uhdm-cmp on
  `uvm_cache::size_t` 206:39.
- law 2 (first form, array_var only): 19 rows at class_typespec
  `uvm_phase` 485:13 against the placeholder `succ` 938:40.
- law 2 (class_var too): 19 rows at array_typespec `edges_t` against our
  unsupported `edges_t` 1542:65 (get_predecessors_for_successors).
- law 3 and law 2 (final): 16 rows fail uhdm-cmp; the strict walk stops at
  the next cause below. 3 rows pass uhdm-cmp (STRICT_NOTEQUAL, field
  `actual`): uvm_messaging_example, uvm_priority_arbitration,
  uvm_priority_grab_lock. 2 rows (uvm_many_to_one,
  uvm_use_models_pipelined_get_put) stop at law 2's home object: golden
  binds a copy of `edges_t` that carries a typedef_alias, ours the copy
  without it (residue).

uhdm-cmp's own first line on the 16 rows names
`uvm_resource_types::rsrc_q_t` 1694:3 or an instance. That is its pairing
after a failed match; the strict walk passes those objects.

The next cause, not implemented (the fourth): in an importing package's copy of
`uvm_phase::sync` and `unsync`, `if (!visited.exists(succ))` (visited a
local `edges_t`, succ the loop variable of `foreach
(node.m_successors[succ])`), golden binds the argument `succ` to the
ref_var `visited` (uvm_phase.svh 1771:13). Ours binds it to the loop
variable. Minimal cell tools/probe/r11u774repro/cases/X/x01 (parse view
only; the elaborated views read equal) against x02 (no importer: equal).
After that, uvm_phase_hopper.svh 758 `foreach (edges[succ])` with a local
`uvm_phase succ;` that shadows the loop variable: golden types the home
object with the local's class_typespec 756:7. Ours keeps the placeholder:
the class listing's loop variable is the local's ref_var, which law 2
does not take.

Suite rows (SimpleUVM, SeqDriver, MiniAmiq, ApbSlave in both modes,
Scoreboard, BuildUVMPkg in both modes): base.bin's bytes after every
scratch build. The 12 sampled equal rows read STRICT_EQUAL on the final
binary.

New objects: 0. This is measured on unique objects (kind and location)
beyond golden and the base, on every changed cell in four modes and on
uvm_ac_config_db and uvm_many_to_one. The renamed `C::td` objects of law 3
are the base's objects with golden's name. They lack golden's parent
ref_typespec, on the base too.

## Surelog bugs

- `foreach (m_end.m_succ[s])` in an out-of-body method (a foreach over a
  member of a class property): elaborated mode reports
  `[ERR:UH0725] Unresolved hierarchical reference ""` (Q/q03 ne, be). The
  reference is legal (LRM 12.7.3, a foreach over an array named by a
  hierarchical member reference).
- `m = c.m;` with `c` a formal typed `cache::this_t` (`typedef cache
  this_t;` in class cache): elaborated mode reports `[ERR:UH0725]
  Unresolved hierarchical reference "c.m"` (scratch record; the case was
  rewritten without the member read). `c` is a handle of class cache and
  `m` its member (LRM 8.4, 8.22).

## Gate (probe, surelog, svtests on the final binary), exit 0

- probe: regressions=0 conversions=1 (v11u265 VB/vb02) only-fresh=145 (the
  new cases of this pass and of the passes in the base).
- surelog: regressions=0 conversions=0.
- svtests: regressions=0 conversions=128 against the committed baseline.
  Against control/base773 the only status moves are the three rows
  predicted below (DIFFERENT to STRICT_NOTEQUAL, field actual).

## Content scan (against control/base773: the head with 769, 772, 773, without 771)

Content moved: 49. These are the 27 new cases of this pass (ONLY_SWEEP),
v11u265 VB/vb02 (the conversion), and the 21 open UVM rows. The 10 chain
rows among them also differ by pass 771, which the base holds and the
control does not. Two rows differ in bytes but read STRICT_EQUAL
(r11u123canon arms t07_nested_struct_dag16, generated/tnoc/tnoc).

## Gate prediction (written before the gate)

- probe: no regression. New rows: the cases of tests/probe/r11u774repro,
  all EQUAL. Conversion: tests/probe/v11u265repro/cases/VB/vb02_foreach_member
  (STRICT_NOTEQUAL to EQUAL).
- surelog: no regression, no conversion expected.
- svtests: no regression. No UVM row reaches EQUAL (the fourth cause
  holds all 21). Three rows move from CMP_NOTEQUAL to STRICT_NOTEQUAL
  (uvm_messaging_example, uvm_priority_arbitration,
  uvm_priority_grab_lock).
