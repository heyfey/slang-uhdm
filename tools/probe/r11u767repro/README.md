# Pass 767 (r11u767): the UVM chain inside uvm_pkg after passes 762 and 763

Base: the pushed head 1771cab6a (pass 763) plus pass 762 round 2 as
delivered (a local base commit, never pushed; "base" below is that tree's
build, byte-identical to pass 762's final build). Target: BuildUVMPkg of
the Surelog suite in both modes (uhdm-cmp EQUAL, strict comparator
`file`), and the two strict-only sv-tests rows of the same family,
generated/uvm-examples/apb_protocol_monitor and uvm/uvm_files. Only causes
inside the package are taken; the causes in user code are pass 768's. The
equal UVM-style Surelog rows (SimpleUVM, SeqDriver, MiniAmiq, ApbSlave both
modes, Scoreboard default) were checked after every scratch build, and the
table of first divergences of the 156 UVM sv-tests rows was taken on the
final build. No Surelog run on a UVM row or on BuildUVMPkg: every golden
comes from the cache.

No independent verifier has run on this pass yet; the master assigns one.

## Result

| Row | Mode | Base | Final |
|---|---|---|---|
| BuildUVMPkg | default | CMP_EQUAL, STRICT_NOTEQUAL file | CMP_EQUAL, STRICT_EQUAL (238052 objects) |
| BuildUVMPkg | testflags | CMP_EQUAL, STRICT_NOTEQUAL file | CMP_EQUAL, STRICT_EQUAL (238052 objects) |
| apb_protocol_monitor | sv-tests | CMP_EQUAL, STRICT_NOTEQUAL file | CMP_EQUAL, STRICT_EQUAL (238495 objects) |
| uvm_files | sv-tests | CMP_EQUAL, STRICT_NOTEQUAL file | CMP_EQUAL, STRICT_EQUAL (238219 objects) |

## The chain by cause

| # | First divergence | Where | Cause | Law |
|---|---|---|---|---|
| 1 | BuildUVMPkg `class_typespec uvm_phase` 37529:13: golden located (the declaration's type token), ours a fresh one without file or span | `foreach (m_end_node.m_successors[succ])` in the out-of-body `uvm_phase::add`, `protected uvm_phase m_end_node` | Surelog's hier-path walk does not descend into a member of the class being compiled: the loop variable is a class_var sharing the ROOT property's class typespec, whatever the member is | § selfRootLoopVarSharesRoot767 |
| 2 | BuildUVMPkg `range` 37487:23 against our `ref_typespec <in>edges_t`: the loop variable listed a second, wrapped edges_t | `foreach (pred_of_succ[pred])` over the formal `output edges_t pred_of_succ` in `uvm_phase::get_predecessors_for_successors`, after `foreach (successors[s].m_predecessors[pred])` | § oobClsTdArrPropLoopVarShares753's late binding matched the second loop by its variable's NAME and swapped a listing that was already the typedef's own | § otherArrLoopVarKeepsListing767 |
| 3 | sv-tests `class_var uvm_lru_cache::size` 154:10: golden uvm_lru_cache.svh, ours uvm_cache.svh | `function uvm_lru_cache::size_t uvm_lru_cache::size();`, `size_t` a typedef of the base uvm_cache in another file | § inheritedTdRetRefVar762 located the return variable at the written type but kept the file of the typedef's span | § inhTdRetFileAtWritten767 |
| 4 | sv-tests `if_stmt` 125:5 ends 131 (golden) against 132, and every line of uvm_cmdline_report.svh up to the next macro call one less | `` `uvm_warning_context("MULTVERB", $sformatf(..., `UVM_STRING_QUEUE_STREAMING_PACK(verb_q)), ro); `` over six lines in `uvm_cmdline_verbosity::check` | the nested call in the actuals writes its own PUSH/POP after the outer POP, at the same output line, so its POP (its own line) wins for the text after the call | § ppNestedArgCallPopWins767 |

## The laws

### § selfRootLoopVarSharesRoot767 (src/StmtEmit.cpp, `R11U767_SELFROOT_OFF`)

`foreach (R.M[i])` in a method body compiled outside its class, R a
property of that class whose type is the class itself: the loop variable
is a class_var bound to R's own class typespec (the one R's variable binds
in the class listing), whatever M is. Golden cases/A: a07 (M keyed by the
class), a08 (keyed by another class), a09 (a typedef keyed by another
class), a10 (keyed by int), a11 (a queue typedef), a01 (the UVM shape)
against a02 and a05 (R a handle of ANOTHER class: the member's index), a03
(the root a formal of the own class: the typedef's array_var) and a04 (in
the class body: the member's answer). A `$unit` import of the home
package withholds the root (§ dottedPropRootUnitImport403's int_var
fallback, golden a12 int_var, the law abstains; the user-code UVM rows):
a first build without that abstention moved the 134 user-code UVM rows'
first divergence to `int_var uvm_phase::add::succ` 938:40, which the
abstention removed. The binding is made in exportDesign
once every class is listed (state `selfRootLoopVarTs767`, LawState.h).

### § otherArrLoopVarKeepsListing767 (src/UhdmExporter.cpp, `R11U767_OTHERARR_OFF`)

In the drain of § oobClsTdArrPropLoopVarShares753 (oobPropLoopVarBind753):
a loop variable whose foreach lists a ref_var of ANOTHER name bound to a
real typespec (not the placeholder a property loop lists) keeps its
listing. Golden B/b03 (`foreach (m_predecessors[pred])` then
`foreach (pred_of_succ[pred])`) against b04 (the second variable named
`q`); b01/b02 (the UVM shape, the property loop nested) equal before and
after; b_*_formal (every direction) equal before and after.

### § inhTdRetFileAtWritten767 (src/TaskFuncEmit.cpp, `R11U767_INHRETFILE_OFF`)

The return variables § inheritedTdRetRefVar762 places at the written type
take that type's FILE too. Golden C/c01 (the base class and its typedef in
an included file; prototype and definition in dut.sv: all three in
dut.sv) against c02 (one file, equal before).

### § ppNestedArgCallPopWins767 (src/UhdmExporter.cpp pp166 model and locLineCol, `R11U767_PPNESTPOP_OFF`)

SV3_1aPpTreeShapeListener::enterMacroInstanceWithArgs writes the outer
call's PUSH, its text and its POP (line = call line + newlines of the
actuals) before the tree walk reaches the macro instances written inside
the actuals; each of those writes its own PUSH and (a call with actuals
always, one without only when its text holds a newline) its POP, at the
same output line, and the last-inserted record wins
(ParseFile::buildLineInfoCache_). So the text after the outer call maps to
the LAST nested call's line plus the newlines of its own actuals, until the
next call that writes a POP (which resyncs its whole line). The model's
POP record takes the nested line (the tokens of a one-line outer text and
the text before it on its line, d11), and file tokens after the outer call
read the shift (state `ppNestPop767`, LawState.h). Golden D: d01, d04, d07
(two nested: the last wins), d08 (the nested call's own newline counts),
d09 (a nested macro without actuals whose text holds a newline), d10 (the
next call resyncs), d11 against d02 (no nested call), d03 (one line), d05
and d06 (a one-line macro without actuals: no POP).

## Switches and identity

`R11U767_OFF=1` (and each law's own switch) gives the base's bytes: every
cell of cases/A, B, C and D in both modes reads the base build's bytes with
`R11U767_OFF=1` on the final build (68 of 68).

## The 156 UVM rows

First divergence (uhdm-cmp, then the strict comparator) of every row, the
base build against the final build, both taken in full:

| First divergence | Base | Final |
|---|---|---|
| `constant` 134:60 (user code, pass 768) | 115 | 115 |
| `class_typespec (uvm_resource)` 53:3 | 10 | 10 |
| `parameter (UVM_ALL_ON)` 288:28 | 8 | 8 |
| a user package (`package:` heads) | 9 | 9 |
| `ref_typespec work@packet_in` / `work@packet_out` | 8 | 8 |
| `decompile` | 3 | 3 |
| `package uvm_pkg` | 1 | 1 |
| STRICT_NOTEQUAL file (apb_protocol_monitor, uvm_files) | 2 | 0 |
| STRICT_EQUAL | 0 | 2 |

Only the two target rows moved their head. The equal UVM-style Surelog
rows stay STRICT_EQUAL (SimpleUVM, SeqDriver, MiniAmiq, ApbSlave both
modes, Scoreboard default; Scoreboard testflags is the base's rc=3 of the
strict comparator, unchanged).

## Residues

- tools/probe/r11u767repro/cases/A/a06_root_other_class_plain_key_decl
  (`foreach (m_a.m_map[x])`, m_a a handle of another class whose map is a
  typedef of that class): CMP_FAIL before and after, both modes; not a
  BuildUVMPkg cause.
- tools/probe/r11u767repro/cases/A/a12_unit_import: CMP_FAIL before and
  after (a class listing under the `$unit` import, the base's); its loop
  variable, the abstention, is golden's int_var. Evidence in the default
  mode only: Surelog's elaborated run prints `ERR:UH0725 Unresolved
  hierarchical reference "succ.m_predecessors[end_node]"`.

Every other cell: Surelog's log free of `ERR:` and `SNT:` and slang's of
`error`, both modes; a class is instantiated in a module in at least one
cell of every law (A, B, C all; D d01).

## Surelog bugs

- cause 1 (LRM 1800-2017 12.7.3: the loop variable of an associative
  array has the index type): cases/A/a10, `typedef bit map_t[int];
  protected map_t m_map; protected ph m_end_node;` and, in `function int
  ph::add();`, `foreach (m_end_node.m_map[x]) add++;`: golden types `x` as
  a class_var over `class_typespec (ph)` 5:15 (m_end_node's type), not int.
- cause 4: the line of the text after a multi-line macro call whose
  actuals hold a macro call is the nested call's (cases/D/d04: the code
  after `` `uvm_warning_context("M",\n `J(q),\n ro); `` reads one line
  less). Not an LRM matter (locations), recorded for the evidence.

## Cells

tools/probe/r11u767repro/cases/A (the loop-variable grid), B (the formal
loop after a property loop), C (the return type in another file), D (the
nested macro call). The equal cases with LAW files are under
tests/probe/r11u767repro/cases.
