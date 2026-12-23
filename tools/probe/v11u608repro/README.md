# v11u608repro — verifier and completer of pass 608: one source, one database

Verified at the head of the branch (pass 608's patch was made six landings
earlier; applied with `git apply -3`, the `src/law/LawState.h` tail conflict
resolved by keeping both sections). The pass changes no database content: what
is judged is (1) every database keeps its content, (2) one binary writes one
byte sequence for one input whatever the run.

## Verdict

Second round (base ffd2cebfa, pins Surelog/UHDM v1.95): ACCEPT-WITH-FIX
again. The master's content scan of the landing gate found one first-wins
walk whose order decided CONTENT (the element typedef scan of a packed
array, tdMapIdOrder608); it is given golden's predicate as two laws of this
pass (section 7), and the rule for every new walk now requires the content
scan. First round:

ACCEPT-WITH-FIX. The implementer's five laws are kept as written (each
reproduced at the head, section 1). The audit (section 2) found more
order-dependent walks the implementer had not fixed (two of them named open by
it); they are converted here with the same helper under switches of this pass,
except four name lookups whose creation order moved two probe verdicts (left,
section 2b). A second, non-heap cause was found by the scan and fixed at its
key (§ rootBufferRankOrder608, section 2c). Final binary: the fifth of this
verification.

## Why the bytes followed the heap, and how a walk is written from now on

`Serializer::AllObjects()` is a snapshot sorted by object ADDRESS. A
`std::map` / `std::set` keyed by a pointer iterates in address order too, and
a slang `Symbol*` is no exception: slang's `BumpAllocator` takes 4 kB segments
from the same heap (`third_party/slang/source/util/BumpAllocator.cpp`
`allocSegment` = `::operator new`), so two symbols compare by where malloc put
their segments. Heap placement moves with the length of the `-o` path (malloc
size classes) and with slang's parse threads under load.

UhdmId (UHDM `Serializer_restore.cpp` `Serializer::Make`: `obj->UhdmId(++m_objId)`)
is assigned at creation from one counter, unique, never reused (a `DeepClone`
keeps the clone's fresh id; the exporter's own `UhdmId(id)` calls only restore
that). It is the creation order. Objects created during a walk are not in the
walk's snapshot, in either order (the old loop walked a snapshot too).

The database's bytes are the objects in creation order (ids) and the symbol
table in first-registration order. So a walk whose order is the address order
must not: create an object, register a string (a setter with a new string, or
a CONST getter that computes and caches a full name: `VpiFullName()` of
ref_obj, ref_typespec, hier_path, parameter, type_parameter, nets, variables,
every scope, gen_scope_array, gen_var, instance_array, named_event, primitive,
concurrent_assertions, constraint, property_decl, sequence_decl), append to a
list another walk reads in order, or decide "first wins" / "last wins".

**Rule for every new walk** (for the skills; second round): a pass that
changes the order of a walk proves "no content moved" by the content scan
(`scripts/content_scan.sh <its gate dir> <a sweep of the base binary> <out>`)
over all four stages (probe, surelog, uhdm2rtlil, svtests), not by the gate's
verdicts: every pair whose bytes differ must read STRICT_EQUAL against the
base's database, or be named with golden's reading. A walk whose order decides
content (a first-wins / last-wins choice among tied candidates) is found by
running the cells that make ties with the order REVERSED (section 7) and is
given a predicate, not an order. Then: walk
`objsByCreation608(s, "<switch>")` instead of `s.AllObjects()`; iterate a
pointer-keyed container through `byId608(container, <entry -> the UHDM object
it stands for>, "<switch>")`; sort a vector collected from either with
`idLess608` before acting on it; break a tie of a content-keyed sort with
`idLess608` (all three in `src/law/LawState.h`, pass 608). A walk that only
reads, or writes a field of the visited object from that object alone and
registers nothing, may stay as it is.

(First round's wording, kept:) walk
`objsByCreation608(s, "<switch>")` instead of `s.AllObjects()`; iterate a
pointer-keyed container through `byId608(container, <entry -> the UHDM object
it stands for>, "<switch>")`; sort a vector collected from either with
`idLess608` before acting on it; break a tie of a content-keyed sort with
`idLess608` (all three in `src/law/LawState.h`, pass 608). A walk that only
reads, or writes a field of the visited object from that object alone and
registers nothing, may stay as it is.

## 1. Reproduction at the head (implementer's claim)

Pristine = the head's binary, impl = the head + the implementer's patch, off =
impl with `R11U608_OFF=1`. The implementer's 22 rows, its 11 sightings and pass
609's sightings (52 rows), each at 8 `-o` path lengths (74 to 200), 2 at a time
(`rep/` of the scratch):

| binary | rows with more than one md5 |
|---|---|
| pristine | 37 of 52 |
| impl | 2 (r10v182repro v182_g_names, r11u291repro AN/n08_var_no_assign: the two the implementer named open) |
| off | 37; byte-identical to pristine at every length on 52 of 52 |

Reproduced. The head's later passes changed no row of the list into or out of
the effect (struct_param_func_config, SimpleUVM, lrm_nested_module, the probe
cases of § 193 / § 287 / § 134 all still vary on pristine).

The coordinator's sighting "r11u200dec P/g02 and P/g05 differ IN THE DUMP
between runs" is the WEAKORDER class, not content: uhdm-dump lists the weakly
referenced objects by UhdmId, the deep copies of § structCopyNestedAnnotDeep232
were minted in another order, so the k-th listed copy is another copy (with
another full name); the blocks sorted as a set are identical
(`blocks.py`, measured on both variants of both cases). Baseline EQUAL /
strict equal for both; with the fix one variant at every length.

## 2. The audit (every address-ordered walk at the head)

Sources read: every `AllObjects()` site of src/ (114 lines: 107 walks, 7
comments), and every iteration over a pointer-keyed or hashed container in
src/ and include/ (193 iterations; no `unordered_*` container is ever iterated,
no comparator compares pointers). Classes: (a) order-free; (b) bytes only
(mints, registers, ordered append, each result decided per object); (c) content
"first / last wins" among several candidates.

### 2a. AllObjects walks (107)

- (a): 92. 60 of them already sort by UhdmId (or a content key, or take the
  minimum id) before acting: § lawSCopyIdOrder186, § fullNameDrainIdOrder226v,
  § hpSelIdxTrailIdOrder258v, § recvArgMintIdOrder238v, § 261, and the walks
  of passes 134, 137, 180, 186, 206, 241, 245, 247, 249, 250, 253, 271, 273,
  291 (bindTpUseVars), 296, 308, 310, 312, 410, 420, 442, 446, 458, 460, 462,
  465, 478, 479, 554 (the reads), 565, 574. The others read only, or write
  the visited object from itself, or fill a count / lookup map
  (§ 16 repointModOwnedTs16, § 19, § 37, § 38, § 39, § 146v, § 173, § 192/449,
  § 209 (an empty name registers nothing), § 220, § 224, § 227, § 255, § 268,
  § 420 capture (min id), § 450, § 476 rebinds, § 482, § 484).
- (b), changed (11): § nestedDefChainName193 (nestNameIdOrder608),
  § defGenSelRefChainName287 (defGenSelNameIdOrder608),
  § tsHierPathElemNoName134 (tsHpNameIdOrder608),
  § structCopyNestedAnnotDeep232 (nestAnnotCopyIdOrder608) — the
  implementer's; and this verifier's: § anonAggMemberChainName291
  (anonAggNameIdOrder608: the setter, not the getter, registers — the getter
  is guarded by storedRtsFullName291), § pkgParamSelIdxComputedName554
  (pkgSelNameIdOrder608), § pkgCloneLocalRefBind9 with
  § builtinArrayReadBindsMintedFuncCall182 and § cloneBareBuiltinIsMethodCall605
  (pkgCloneBindIdOrder608: mints func_call / method_func_call),
  § cloneLocalArrayTsParented241's `refsOf241` lists (cloneArrRefsIdOrder608:
  getters on the listed variables), § modOutOfBodyMethodIsModuleTf420's rename
  (oobMethRenameIdOrder608), § lvHpIpsOperandChain244 (lvIpsChainIdOrder608),
  § 282 foldTsNameFinalDrain282's `cas` (caFinalNameIdOrder608).
- (c), changed (4): TypeEmit § cloneViaProviderTopClone476 `lv[tf].emplace`
  keeps the first loop variable of a name@line:col key (providerLvFirstIdOrder608);
  TypeEmit modPkgTdTopDescend16 and modTdClonePkgTopInstance16: one `seen` set
  shared by all instances with a depth cap of 8, so a shared node is
  descended only from the instance met first (instDescendIdOrder608, both);
  TypeEmit § thisImplicitNetBoth38's hits (thisHitsIdOrder608): the anchor is
  the FIRST hit of the smallest file:line:col, and tied hits (one position in
  several clones of a routine) differ in their parent chain, which decides
  where § thisNetFlatStreamPlace452 inserts the wire. The audit had read it
  as (a) ("tied hits share the span"); changed when the full scan's sv-tests
  UVM rows showed `work@<top>.this` moving within `vpiNet`. That movement
  turned out to have a second cause, outside the address-order class: see
  § rootBufferRankOrder608 below and section 3.
- Residual notes, not changed: lawTrace arguments that call a task_func's
  `VpiFullName()` (25770/25845/30767 in the head's numbering) are evaluated
  even with tracing off; a task_func stores its full name at emission
  (TaskFuncEmit), so nothing registers; § aliasParamStoredRead480's getter
  registers only with R11U480_APSTORED_OFF set.

### 2b. Pointer-keyed container iterations (193)

- (a): 108 (lookup-set or count-map fills, per-key writes, minimum or
  ambiguity-guarded choices, debug output; and the walks already ordered:
  § grp54IdOrder261, § cloneTwinMintIdOrder221v, § 484 roots, § 460, § 269).
  Pass 604's `ifaceHomeInst604` is never iterated (only `.empty()` and `.find`);
  its design-final walk goes over `TopModules()`: (a).
- (b), changed (6 sites, 5 laws): § unitClsAggTdLastWriter235's `unitClsMoved235`
  (unitClsCloneIdOrder608, the implementer's); § pkgAliasOfKwBind250's K
  (kwAliasNameIdOrder608); § octUnszElabRespell423 (octRespellIdOrder608);
  § hpSelPortOrphanSibling284v's kept orphans (orphKeptIdOrder608); the mint
  sorts of § 205 / § 207 kept equal keys in address order
  (cloneMintTieIdOrder608: ties by the source's UhdmId; two sorts).
- (c), changed (62 loops, by the container): typedefTs and the other
  typespec-valued maps, first or last match (tdMapIdOrder608, 34 sites in
  TypeEmit, ParamEmit, TaskFuncEmit, ModuleEmit, UhdmExporter); defMap
  (defMapIdOrder608, 6: unknown-module stub, § cfgRefModWrittenDef566,
  § nestedModRep307 and its 307v reader, § ucpIfaceInstElabShape146,
  § unnamedConcatIfaceAnchor146); netMap and the NetMaps
  (netMapIdOrder608, 7: § genCaParamFoldOneHopPool95,
  materializeDefNetTs, § ifaceFirstSignalBindsRefs293, defView139 byLoc, ExprEmit re-emitted view
  name+location, § opCtxTargetAncestorBind208v, $bits bound refs); subMap
  (subMapIdOrder608, 3: § clsParamCallArgPkgSel432, § defGenCallPkgLastResort514,
  property formal call); parameter maps (paramMapIdOrder608, 6:
  § genCaOwnSymFirst's fallback scan, § genProcParamFold, § unitParamNameBindsDesign431,
  unbased-unsized override x2, pkgParamDefRhs); others (ptrMapIdOrder608, 6:
  enumConstMap, attrMap fallback, classRep25, pkgCloneHomeSub17,
  pkgArrTd250 bareOf, stampEvalFuncLocals497 `done`).
  Each loop iterates `byId608(container, <the object the loop selects>)`:
  among entries the predicate ties, the earliest-created object wins
  (the latest, for a last-wins map). Most of these comments say what was
  meant ("whichever instance was emitted FIRST", § genCaOwnSymFirst): address
  order only approximated it.
- (c), left (17), each with the reason:
  - NAME lookups over an interface's netMap, first match wins (ModuleEmit
    § modportExprPort: the const-member fold, the expression-port bind and the
    pendingModportExprRefs drain; and the ifaceFnRefFixups name match): the map
    also holds an imported package namesake the hoist files there, and creation
    order puts it (created first) ahead of the interface's own member. Changed
    in this pass's fourth binary and measured: tests/probe/r11v83repro/grid/
    b1_fnref and b2_mpexpr went EQUAL -> NOT_EQUAL in the gate (pristine: EQUAL,
    three runs each; with R11U608_NETMAPORDER_OFF: EQUAL). Reverted to the
    map's address order, per the rule (a walk whose creation order moves a
    verdict stays as it was). They stay a determinism exposure: the right
    order is "the interface's own member before an imported one", which is a
    predicate (a later pass's law), not an iteration order;
  - reverse lookups, every candidate maps to the SAME object, so no UHDM id
    separates them and a key order on slang symbols would need a stable
    symbol key (the buffer id is not one: slang assigns macro-expansion
    buffers during parsing): ModuleEmit § classImportsIdOrder261 tie
    (17988), § aliasOfTdSharedKeepsModName183 (19302), § castOperandLeafElab193
    (30168); TaskFuncEmit § pkgTdRangeViewFold18 (5923) and the formal
    elaborated view (7708); ExprEmit § varInitStrMethodArgDefNet154 (55594);
    ParamEmit § memberEnumCloneKeepsBase147 enum case (52061 head numbering);
  - emplace-first maps of an object to its definition object
    (ModuleEmit 4043, 22227, 22246, 29858, 67172 in head numbering): the
    candidates share the object (two symbols of one net); left as they were
    (a `byId608` keyed by that object would not separate them);
  - ParamEmit collectImportedParams § pkgExplicitImpParamReExport453 (11515):
    the first wildcard package that declares the name; the entries are slang
    package symbols with no UHDM object (two wildcard packages exporting one
    name is an ambiguous import in SystemVerilog, so slang rejects it before).
  None of the seventeen was seen to vary on any row (sections 3 and 4).

Totals: 300 walks audited (107 + 193); (a) 200; (b) 17 (11 + 6); (c) 83
(4 + 79); changed 83 (all 17 of (b), 66 of (c)); left 17 of (c), above. Plus
one key outside the walk classes (section 2c).

## 2c. A second source of run dependence: root BufferIDs (§ rootBufferRankOrder608)

Found by the full scan, not by the audit. slang's `SourceLoader::loadAndParseSources`
reads each command-line file inside its parallel `loadAndParse` (thread pool), so
a ROOT file's BufferID is the order the threads reached `readSource`: it moves
with the load and timing of the machine (and with anything that shifts thread
timing: path length, environment size). The syntax trees come back in slang's
file-entry order (the `fileSortKey` slang passes to `readSource`), which does not.
§ includeExpandedKey (EmitHelpers.h) keys a location by the (BufferID, offset)
chain from its root buffer, so every comparison of two locations under DIFFERENT
root files compared thread-order ids.

Measured on sv-tests uvm-examples/uvm_id_register with an instrumented binary
(same source, six `-o` lengths, then the fixed key): the root of the wire's
anchor (apb_agent_pkg.sv, `include "apb_monitor.svh"` at offset 1022) was buffer
2, 3 or 8 and the root of `s_my_config_id` (uvm_pkg.sv, `include "uvm_macros.svh"`
at offset 1353) buffer 1, 4, 5 or 6; § thisNetFlatStreamPlace452 put
`work@hvl_top.this` after `analysis_txn` (at 8 of 13) when uvm_pkg.sv's id was the
lower and before `s_my_config_id` (at 4 of 13) otherwise; block, anchor, every
offset identical. The trees (so the ranks) run hdl_top.sv, hvl_top.sv,
uvm_tb_pkg.sv, regmodel_pkg.sv, reg_dut.sv, apb_monitor_bfm.sv,
apb_driver_bfm.sv, apb_agent_pkg.sv, uvm_pkg.sv: the reverse of the command
line. With the rank, uvm_pkg.sv (9) follows apb_agent_pkg.sv (8): the wire is
before `s_my_config_id`, every run.

Fixed at the key: `UhdmExporter::exportDesign` ranks the buffers of
`comp.getSyntaxTrees()` (each tree's `getSourceBufferIds()`, in order) and
`includeExpandedKey` puts the rank in place of the ROOT's BufferID (a root not
ranked sorts after every ranked one, by id). The rank keeps slang's own file
order; it does not choose another. This IS a content decision on rows where the
old ids happened to compare the other way: the pristine binary's content on such
a row is itself not a function of the input (section 4 counts them).
Switch R11U608_ROOTRANK_OFF (state `rootRank608()` in LawState.h).

Other comparisons of BufferIDs across files (a `SourceLocation <`, a sort or key
on `buffer().getId()`: about 15 sites in src/, e.g. UhdmExporter.cpp
`srcOrderLess`'s fallback and the sort at UhdmExporter.cpp 26908) carry the same
exposure when the two locations sit under different ROOT files; they were not
changed (section 6).

## 3. Property (2): one md5 per row (measured)

`bin/` here holds the scan: `svrows.py` (sv-tests rows of
results/golden_svtests.csv with the harness's own command: every UVM row and a
seeded sample of 300 others), `lens.sh` / `fscan.sh` (each row at total `-o`
path lengths 80, 100, 120, 200, 6 at a time, through the sweep lock), with the
implementer's `listrows.py` / `run1.sh` for the other stages.

- Full scan, pristine (every probe / surelog / uhdm2rtlil / downstream row and
  457 sv-tests rows, 49,576 rows at 4 lengths): 119 rows with more than one md5
  (probe 53, svtests 53, uhdm2rtlil 8, downstream 3, surelog 2). Classes of
  the 119: SYMBOLS 108, IDS 6, WEAKORDER 5 by the 4-length dumps; but the
  pristine content of svtests uvm_id_register flips run to run (10 runs: the
  `this` wire before / after `s_my_config_id`, 6 / 4), section 2c.
- Full scan, second binary (before § thisHits / § rootRank): 0 rows with more
  than one md5. The final (fifth) binary was not given a full 4-length scan
  (the master's instruction): the 119 rows that varied on pristine at 4
  lengths: 0 vary. Load sample (20 largest rows, 4 a stage, 6 runs each, 6 at
  a time beside a running sweep): one md5 each. An earlier load run of the
  second binary (258 runs of the 100-row list) showed one md5 each too.

## 4. Property (1): content (measured)

Gate on the fifth binary (`--corpus "probe surelog uhdm2rtlil svtests"`):
regressions=0 conversions=0 changes=0 in all four stages; probe EQUAL=38953
NOT_EQUAL=829 STRICT_NOTEQUAL=2478 SLANG_FAIL=1, the same counts as the
pristine binary's gate through the same harness. Exit status 1 from the law
index check only (`law index STALE: tests/LAWS.md`: a CLAUSES line was reworded
after the index was generated; regenerated since, `--check` current).
Gate on the third binary: probe regressions=2, r11v83repro/grid/b1_fnref and
b2_mpexpr EQUAL -> NOT_EQUAL, from netMapIdOrder608 (bisected by switch); the
four name-lookup sites were reverted (section 2b) and both cases read EQUAL.
Bytes against pristine (both gates, same path length): 359 databases differ
(probe 172, svtests 172, uhdm2rtlil 12, surelog 3). Classified 278 of them
(pairclass.sh, the two work roots normalised): SYMBOLS 269, IDS 4, WEAKORDER 5,
CONTENT 0. The other 81 (UVM-sized sv-tests dumps, 12 uhdm2rtlil, 2 surelog)
were not classified (stopped). Classifier tested on a pair built to differ in
content (pass 607 case with R11U607_OFF): CONTENT.

## 5. Switch identity

300-row sample at total path 120, against pristine: R11U608_OFF=1 0 differ,
every switch of the pass together 0 differ (3 rows give no database either
way). The 345 moved rows that map to a scan row: R11U608_OFF=1 1 differs
(uvm_id_register: pristine's own content flips, section 2c); all switches 4
differ (uvm_id_register, uvm_many_to_one, uvm_slave_agent_multi_seq_item,
uvm_test_init). Rerun twice each: the all-off form gave pristine's md5 in one
run and another md5 in the next on uvm_many_to_one and uvm_test_init (and
equal on the third): with everything off the binary is the old, run-dependent
code, so "off = pristine bytes" holds only as far as pristine equals itself.

## 6. What is still open

- The 17 (c) walks left in section 2b, among them the four netMap name lookups
  (the right rule is a predicate: the interface's own member before an imported
  namesake; cases r11v83repro/grid/b1_fnref, b2_mpexpr).
- BufferID comparisons across root files other than § includeExpandedKey
  (about 15 sites, section 2c).
- The 81 byte movers not classified; no 4-length full scan of the final binary;
  the downstream stage was not gated.

## 7. Second round: the walk whose order decided content

### 7a. The site

The master's content scan (landing gate against a base sweep) read 5 pairs
not STRICT_EQUAL against the base: uhdm2rtlil
iface_array_port_elem_member_elem_read (default, testflags), surelog Tnoc
(default, testflags), svtests generated/tnoc. Bisected on the uhdm2rtlil test
with a temporary per-site numbering of the 68 class-(c) switches (not in the
patch): one site alone gives the base's database back, TypeEmit's element scan
of a packed array of a struct/enum typedef ("the first typedef ts whose alias
has this canonical type", tdMapIdOrder608; the elaborated-variable twin
decides with it). The tie: `types`' `typedef struct packed {...} flit_t` (line
9) and `fi`'s `typedef t.flit_t flit_t` (line 12, reached through the
interface port) have one canonical struct. Address order took line 9 at 10
references and line 12 at 7; creation order took line 12 at 13. Golden binds
line 9 at all 15 and has no line-12 typespec: Surelog resolves `t.flit_t` to
the interface's data type and returns that typedef's own typespec
(DesignCompile/CompileType.cpp:1088-1093), then renames it after the alias
(CompileHelper.cpp:1247): one object, the declaring typedef's.

### 7b. Finding the other content-deciding walks: the order reversed

A tie needs two candidates, and the corpus rarely has two. The grid
`grid/` (here and tests/probe/v11u608repro/grid) has 85 cells that MAKE ties:

| family | cells | axes |
|---|---|---|
| typedef (t, e, m, w) | 49 | one typedef name in two scopes (interface and an interface aliasing it through a port, package and a redeclaring importer, $unit and module, two packages, class and base class, generate block and parent, type parameter and typedef, function-local), alias chains (1, 2 deep, in the source interface or the user), forward use; the element of a packed array written as the alias or the original; variable, net, port; one or two instances; struct and enum |
| nets / variables (n) | 10 | port and inner local, interface member and package namesake, interface function and package function, generate copies, implicit nets, $bits, generate parameter |
| definitions (d) | 5 | nested and top-level module of one name, two parameterizations, two nested of one name, config |
| subroutines (s) | 6 | package and module function, method and base method, package function in generate, class-parameter call, two packages, two modules |
| parameters (p) | 6 | localparam shadowing an import, one name in two generate branches, $unit parameter, unbased-unsized overrides, package RHS, per-instance localparam |
| other maps (x, i) | 9 | enum constants in two scopes, class specializations, attributes, package function locals, package array typedef, typedef descent over two instances, `this`, struct-parameter copies |

Each cell was run on a temporary build whose byId608 / objsByCreation608 sort
DESCENDING when an environment variable is set (bin/revnote.txt), forward and
reversed on the same binary: two databases that differ (uhdm-strictcmp) mean
a walk's order decides content there. On the first round's rules: 12 cells
of 80, every one at the element typedef scan (TypeEmit, the variable form,
and in e02/e04 the net form): e01-e07, e12, e14, e15, m02, m04. The other 68
read STRICT_EQUAL forward against reversed: no other family's walk decided
content on any cell. The rows where it did, golden reading:

| cell | element written as | golden binds | first round (creation) | reversed |
|---|---|---|---|---|
| e05/e06, e03/e04, e07, e15, m04 | alias / original | the WRITTEN typedef's typespec (the alias's clone, a_t) | the original (wrong on the alias side) | the alias (wrong on the original side) |
| m02, e12 | alias in a module instantiated twice | the alias's clone | the original | the alias |
| e01, e14 | package alias | p::a_t | p::s_t | p::a_t |
| e08-e10, e13, t02, m01, m03, m05, m06, m08 (the break's shape) | alias through an interface port | the DECLARING typedef's object (renamed) | our alias object (line of the alias) at more references than the base (t02: 10 against 7) | not changed by reversing in these small cells: address order and both creation orders tie differently only in larger designs (the uhdm2rtlil test, Tnoc) |

### 7c. The laws (switches R11V608_*, under R11U608_OFF too)

- § ifPortAliasElemDeclaring608 (R11V608_IFPORTALIASELEM_OFF): when an alias
  after the written element is declared in ANOTHER interface's body (the
  type reached through an interface port), the element binds the typespec of
  the typedef that declares the struct (the last alias of the chain). Pairs:
  grid/e10 vs tests/probe/.../e15 (`typedef t.s_t r_t` against a local
  `typedef s_t r_t`: golden binds the declaring object, renamed r_t, against
  its own clone r_t), e10 vs m05 (chain of two in the source interface:
  golden binds the declaring s0_t object, not the intermediate s_t clone).
  Abstention: golden's rename of the declaring struct after the alias (and
  its reparenting, m01) is not reproduced: those cells stay not equal by name.
- § elemWrittenStructAlias608 (R11V608_ELEMSTRUCTALIAS_OFF): a packed array
  whose element is written as a typedef of a packed struct binds that
  typedef's typespec (by symbol, else by declaration syntax: the same typedef
  in another instance body of one definition). Pairs e05/e06 and e03/e04
  (the element written `a_t` against `s_t`, nothing else differs). Struct
  only (an enum alias is § packedElemAliasTypedef152's; e16 STRICT_EQUAL).
  Not the net form: tried on the net emitter's two scans too, it moved
  probe v11u525repro D/d11_alias and grid w01 AWAY from golden (golden binds
  the ORIGINAL at the struct_net and the alias at the element typespec); taken
  out there, the net scans keep creation order (residue below).

Both sit in TypeEmit's `writtenElemTs608`, called by the declared-variable
scan (before § packedElemAliasTypedef152, whose enum cell the first law takes
over for an alias reached through an interface) and the elaborated-variable
scan (before its declared-alias lookup). Cells (final binary vs base,
dump lines that differ from golden): every cell the laws move is moved
toward golden or to golden's object; 8 cells convert to STRICT_EQUAL (e03,
e05, e07, e12, e15, m02, m04 and probe v11u525repro D/d11_alias); no cell
moves away. The 22 cells (of 85) whose database the laws move, uhdm-dump
lines that differ from golden's:

| cell | base | final | base vs final |
|---|---|---|---|
| e01_pkg_alias_arr | 12 | 11 | 1 |
| e03_mod_alias_arr | 1 | 0 | 1 |
| e05_mod_local_alias_arr | 1 | 0 | 1 |
| e07_chain2_arr | 1 | 0 | 1 |
| e08_ifport_alias_arr_one | 96 | 95 | 1 |
| e09_ifport_alias_arr_two | 97 | 96 | 1 |
| e10_ifport_alias_rename_arr | 101 | 101 | 1 |
| e12_two_alias_mods | 3 | 0 | 3 |
| e13_enum_ifport_alias_arr_two | 47 | 46 | 1 |
| e14_pkg_alias_arr_two_users | 24 | 23 | 1 |
| e15_iface_local_alias_rename_arr | 33 | 32 | 1 |
| m01_mod_ifport_alias_arr | 104 | 104 | 1 |
| m02_mod_pkg_alias_arr | 2 | 0 | 2 |
| m03_ifport_alias_chain2_arr | 108 | 108 | 1 |
| m04_iface_local_alias_arr | 1 | 0 | 1 |
| m05_ifport_alias_of_alias_src | 102 | 102 | 1 |
| m06_ifport_alias_enum_one | 49 | 49 | 1 |
| m08_ifport_alias_port_arr | 102 | 102 | 1 |
| t02_ifport_alias_arr | 103 | 102 | 1 |
| w01_net_local_alias_arr | 2 | 1 | 1 |
| w03_net_pkg_alias_arr | 19 | 18 | 1 |
| w04_port_local_alias_arr | 15 | 13 | 2 |

Every move is toward golden: the count falls, or (e10, m01, m03, m05, m06,
m08) the binding moves from our alias object (the alias's line) to the
declaring struct, golden's object, whose name golden changes to the alias's
(the abstention; one dump line either way). The net scans (the struct_net
typespec) keep creation order: golden binds the original struct there and
creation order does too in every cell measured (w01-w03, d11); reversed,
e01, e02, e04 and e14 change at that scan, so its answer still rests on the
order (residue, 7g).

Switch identity: with both switches set, the final binary's database is the
first round's binary's, byte for byte, on all 85 cells; with R11U608_OFF it
is the pristine binary's, byte for byte, on all 85 cells and the uhdm2rtlil
test of the break.

### 7d. The three rows of the break

- uhdm2rtlil iface_array_port_elem_member_elem_read: against the BASE binary
  one reference differs, `work@top.receiver_if[0].flit.flit`'s ref_typespec:
  base line 12 (our alias object), final line 9 (golden's object). Line-9
  references: golden 15, base 10, first round 4, final 11. The other six
  line-12 references come from the alias object itself (the interface's
  typedef list and its members), which golden does not have (residue: the
  alias through an interface port has no object of its own in golden).
- Tnoc (surelog default/testflags, svtests generated/tnoc): the trace fires
  § ifPortAliasElemDeclaring608 only (`tnoc_flit -> tnoc_flit`, the same
  `typedef types.tnoc_flit tnoc_flit` shape); uhdm-cmp reads the final
  database equal to the base's; uhdm-strictcmp cannot walk Tnoc (canon
  overflow at 4,000,000 objects). Sample: section 7f.

### 7e. Property (2) on the final binary

One md5 per row over four `-o` path lengths (100, 120, 160, 200; the
uhdm2rtlil test with `--single-unit`, the cases with `--nobuiltin`), 126 rows:
the 85 grid cells, the uhdm2rtlil test of the break, and 40 probe cases of
the first round's varying families (r10v182repro v182_g_names, r11u200dec P,
r11u193repro NN, r11u287repro, r11u134repro, r11u291repro AN/n08). Final
binary: 0 rows with more than one md5. Pristine: 4 (v182_g_names, r11u200dec
P/g02, g04, g05).

### 7f. Tnoc: the moved references and golden's reading

Read by streaming uhdm-dump through a filter (bin/flt.sh: every reference to
a `tnoc_flit` typespec with the two lines naming its user), base binary,
final binary and golden, same command line and directory. Golden binds
`struct_typespec (tnoc_flit) line:106:11` (tnoc_types.sv, the declaring
typedef) at all 12746 references. Base: 9478 at line 106, the rest at our
alias objects (`typedef types.tnoc_flit tnoc_flit` in the interfaces: lines
21, 13, 42; residue, as in 7d). The final binary moves 3 references, every
one from an alias line to line 106, golden's:

| user | base | final | golden |
|---|---|---|---|
| work@tnoc.receiver_if[0].flit.flit | line 21 | line 106 | line 106 |
| ...u_route_selector.g_vc_merging[0].g.u_merger.u_vc_mux.g_internal_port.flit.flit | line 13 | line 106 | line 106 (125 of 125) |
| ...g_switch[0].u_switch.u_mux.g_flit.flit.flit | line 42 | line 106 | line 106 (60 of 60) |

The law fires 9409 times (trace); everywhere else it agrees with the base.
Sample of 12 users of the final binary's line-106 bindings (bin/flt.sh
output, seeded shuffle): 7 bound at line 106 in golden too, 5 users golden
does not have (port-side `flit` variables of modport connections), 0
elsewhere.

### 7g. What is still decided by order

- The net form's element scans (TypeEmit `emitPackedStructArrayNet`,
  `packedStructArrayElemTs`, tdMapIdOrder608 creation order): reversed, the
  struct_net typespec of e01, e02, e04, e14 changes. Creation order agrees
  with golden (the original struct) in every cell measured; the rule (the
  struct_net binds the original, the element typespec the written typedef)
  is a predicate for a later pass, cases grid/w01-w04 and probe
  v11u525repro D/d11_alias.
- The 17 class-(c) walks the first round left in address order (section
  2b), among them the four netMap name lookups (r11v83repro grid b1_fnref,
  b2_mpexpr). The reverse probe does not reach them (they do not go
  through byId608); none of the 85 cells shows them deciding content.
- BufferID comparisons across root files other than § includeExpandedKey
  (section 2c).

### 7h. Gate and content scan (final binary)

`tests/sweep.sh --corpus "probe surelog uhdm2rtlil svtests"`, exit 0:

    probe       regressions=0 conversions=2 changes=0 only-fresh=41 only-committed=0
    surelog     regressions=0 conversions=0 changes=0 only-fresh=0 only-committed=0
    uhdm2rtlil  regressions=0 conversions=0 changes=0 only-fresh=0 only-committed=0
    svtests     regressions=0 conversions=0 changes=0

    CONVERSION r11u161gen/cases/al/e14_mod_alias_struct_ctl STRICT_NOTEQUAL differ:name(2) -> EQUAL
    CONVERSION v11u525repro/cases/D/d11_alias STRICT_NOTEQUAL differ:name(2) -> EQUAL

The 41 only-fresh rows are this round's cases (tests/probe/v11u608repro/grid),
all EQUAL. probe EQUAL=38578 NOT_EQUAL=1611 SLANG_FAIL=1 STRICT_NOTEQUAL=2406;
sv-tests EQUAL=1785 DIFFERENT=174 (of 2346).

Content scan (`scripts/content_scan.sh`, here the work area's copy of it) of
this gate against the base binary's sweep: 47135 pairs differ in bytes,
46887 read STRICT_EQUAL, 41 are this round's new cases (no base row), 207 do
not read STRICT_EQUAL:

| rows | reading |
|---|---|
| 2 probe: r11u161gen al/e14_mod_alias_struct_ctl, v11u525repro D/d11_alias | the gate's two CONVERSIONs (to EQUAL against golden) |
| 3 Tnoc (surelog default, testflags; svtests generated/tnoc) | canon overflow (uhdm-strictcmp cannot walk 4,000,000 objects); uhdm-cmp equal to the base's; 3 references moved, each to golden's object (7f) |
| 1 probe r11u123canon arms/t07_nested_struct_dag16 | canon overflow by design; `--no-canon` STRICT_EQUAL against the base |
| 45 uhdm2rtlil / surelog (the ibex rows, prim_lfsr_perm, ApbSlave, MiniAmiq, Scoreboard, SeqDriver, SimpleUVM) and 156 svtests (UVM and chapter-18/16 UVM rows) | the WORKTREE's path, not the laws: `__FILE__` strings (constant values and spans) hold the source path, and this gate ran in another checkout than the base sweep. Each of the 45 and a spread sample of 32 of the 156, re-run with the BASE binary in this worktree with the row's own command line, reads STRICT_EQUAL against this gate's database |

So no row's content moved but the two conversions and the three Tnoc rows,
each toward golden. One limit of the scan, measured: on uhdm2rtlil
iface_array_port_elem_member_elem_read the final database reads STRICT_EQUAL
against the base's although one reference binds another struct_typespec
(the line-12 alias object in the base, golden's line-9 object here; 7d): the
scan does not separate two typespecs of one name and type. The uhdm2rtlil rows
whose bytes moved while their verdict stayed not equal (downstream stage):
none by content; iface_array_port_elem_member_elem_read (default, testflags)
by that one reference.

## 8. Third round: where the written element stands (§ subrFormalAbstain608)

### 8a. The break the master's held-out cells found

Held-out cell `ctx/ha13_func_arg`: `function automatic logic [15:0] f(a_t [1:0] v)`
with `typedef s_t a_t` in the module, called with a constant.  Golden binds
the module's `struct_typespec a_t` at the io_decl AND at the actual's constant
and writes no `packed_array_typespec` for that formal (the dimension is
dropped; non-ANSI: an `unsupported_typespec` named a_t).  Ours writes the
formal's `packed_array_typespec` and, for the call, a deep CLONE of it as the
constant's typespec (element included).  The base's element is the first
typedef by creation (s_t), so the clone held an `s_t` struct under a
ref_typespec; with § elemWrittenStructAlias608 the element is a_t and the
clone became a NEW `struct_typespec a_t` under a ref_typespec, with its
members, ref_typespecs and logic_typespecs: 14 objects (kind, name, line,
parent kind) that neither golden nor the base holds (ours-only dump lines
192 -> 286).  The class is every subroutine formal: function (ANSI with and
without a direction, non-ANSI, output), task (ANSI, non-ANSI), class method
(ctx c01-c05, c13, c30; new objects in c01-c03, the others moved without a
golden twin).

Fix: § subrFormalAbstain608 (TypeEmit, the declared-variable scan): when the
declaration is a `FormalArgument`, neither law of this pass fires; the
element keeps the base's creation-order typedef (base bytes in all seven
cells).  Golden's form there (alias bound, dimension dropped) is not written:
a residue for a later pass.  Switch R11V608_FORMALABSTAIN_OFF.

### 8b. The context grid (ctx/, judged by object identity)

`bin/ctxrun.sh <cell> <base> <patched>` runs golden, base and patched;
`bin/idnew.py` (IDLIST = an object lister) lists every (kind, name, line,
parent kind) the patched database holds more often than BOTH golden and the
base.  A cell with any such object is a break, whatever its verdict.

44 context cells (c01-c32 the module alias `typedef s_t a_t`, k01-k12 the
interface-port alias `typedef t.s_t r_t`): function and task arguments (ANSI,
non-ANSI, with and without direction, output), function return, locals of a
function, task, always, initial and named begin, class property, class method
argument, struct and union member, `typedef a_t [1:0] arr_t` with a variable,
cast, `$bits`, parameter and localparam type, module port (ANSI, non-ANSI),
interface variable, modport member, net, generate-loop variable, package
variable, program variable, checker variable; plus 27 of the master's held-out
cells (h*; 71 cells in all).

| binary | cells with a new object | moved from base | conversions |
|---|---|---|---|
| second round | 4 (c01, c02, c03, ha13) | 48 | c27, c29 and 10 held-out |
| third round (final) | 0 | 40 | the same |

Moved cells on the final binary, by ours-only dump lines against golden:
toward golden in 21 (ha01 ha02 ha04 ha05 ha06 ha08 ha10 ha15 ha16 ha17 c27 c29
STRICT_EQUAL; ha03 ha19 hi02 c12 c19 c20 c21 c24 c26 one or two lines); equal
line counts in the rest, read binding by binding:
- ha09 ($unit alias): the element binds a_t as golden; our a_t object stands
  at the alias's line 2:9, golden's at the struct's 1:9 (older difference of
  that object);
- ha12, c06-c11, c15 (locals, function return, union member): the binding
  moved inside a packed_array_typespec golden does not hold (no object
  added, no golden twin);
- ha14, c14, hi01, hi03, hi06-hi08, k01, k10, k11: golden binds a third
  object (the renamed declaring struct): the named rename abstention.

Abstentions where the law does not fire (base = final):
- ha07, hi05 (packed UNION alias): our emitter writes no packed_array_typespec
  for a packed union array (golden binds the union alias as element); outside
  both scans;
- ha11 (alias in a generate block): golden writes an unsupported_typespec a_t;
  ours too, nothing to choose;
- hi04 (not an array): the element laws do not apply; the row differs at the
  rename of the declaring struct (rename abstention);
- c16, c17, c18, c22, c23, c25, c28, c31, c32 and k02-k09, k12: bytes unchanged.

Switch identity on the 71 cells: R11V608_FORMALABSTAIN_OFF=1 gives the second
round's bytes in every cell; R11U608_OFF=1 gives the pristine base's bytes in
every cell.

Probe cases (tests/probe/v11u608repro/ctx, all STRICT_EQUAL on the final
binary): ha01 ha02 ha04 ha05 ha06 ha08 ha10 ha15 ha16 ha17 c16 c27 c29 c32.

### 8c. Gate and content scan (final binary)

Predicted before the run: probe regressions=0 with the two conversions of
round two and the 14 new ctx rows (55 rows only in the fresh sweep with the
41 of round two); surelog, uhdm2rtlil, svtests 0/0.

Gate (probe surelog uhdm2rtlil svtests), exit 0:
- probe: regressions=0 conversions=2 (r11u161gen al/e14_mod_alias_struct_ctl,
  v11u525repro D/d11_alias, STRICT_NOTEQUAL name -> EQUAL) only-fresh=55;
- surelog, uhdm2rtlil, svtests: regressions=0 conversions=0.

Content scan (`--canon-fullname 2`) against the control sweep of the base:
209 rows not STRICT_EQUAL, each read:
- 2 STRICT_NOTEQUAL name: the two conversions;
- 199 NOT_EQUAL and 2 STRICT_NOTEQUAL col (ApbSlave default/testflags): the
  checkout path (`__FILE__`, and a column inside a macro expansion that
  carries it).  The 199 are the round-two set; the base binary run from
  this worktree reads STRICT_EQUAL against ours on ApbSlave (both configs);
- 3 RAW_STRICT_NOTEQUAL (Tnoc surelog default/testflags, sv-tests tnoc):
  byte-identical (surelog) and raw-walk STRICT_EQUAL (sv-tests) to round
  two's databases: the three references moved to golden's line 106 (7f);
- 2 STRICT_NOTEQUAL line (uhdm2rtlil iface_array_port_elem_member_elem_read,
  default/testflags): § ifPortAliasElemDeclaring608 moves one reference from
  the local alias `flit_t` (line 12) to the declaring typedef (line 9); golden
  binds all 7 references at line 9, ours now 7 of 7 (control 6 of 7); the row
  stays CMP_NOTEQUAL at an older decompile difference;
- 1 RAW_STRICT_EQUAL (probe r11u123canon t07_nested_struct_dag16): no law of
  this pass fires there (trace), ids only.

## Landing check (master, land-change 1a)

Three landings were attempted. The first (round one's patch) passed
the full gate with no mover and was stopped by the byte comparison: the
walk of section 7a had moved content in open rows. The second (round
two's patch) was stopped by the held-out sample below: the
function-argument cell (a13) gained a `struct_typespec` with its members
that neither golden nor the base has. This is the check of round three's
patch, built at the head.

Rerun pairs (base binary against the landing binary, golden v1.95):
`e05 | e06` differ in the element's written name (`a_t` against `s_t`)
and nothing else; the first goes from a strict difference (`name`) to
STRICT_EQUAL, the second is byte-identical to the base and equal.
`e10 | e15` (`typedef t.s_t r_t` against a local `typedef s_t r_t`): on
e10 the element moves from our alias object to the declaring struct
(golden's object, which golden renames: the named abstention), e15 goes
to STRICT_EQUAL.

Held-out sample, 39 cells in two sets, each written from e05 or e10 with
one thing changed, judged by verdict, by dump lines and by object
identity (an object, by kind, name and parent kind, that the landing
binary has and neither golden nor the base has):

- 27 cells on the form of the declaration: two dimensions, a port-fed
  variable, `var`, unpacked of packed, chains of three aliases bound at
  the end and in the middle, a packed union, a signed struct, an alias
  at `$unit`, a wildcard import, a generate block, a local of
  `always_comb`, a function argument, a struct member, two variables,
  two instances, a parameter-sized range, a typedef of the array, a
  class property; through the interface port: a modport, the same name
  on both sides, two hops, not an array, a union, a parameterized
  source interface, a local alias of the port alias, two fields.
- 12 cells on what stands beside it: the same type in a variable and in
  a function argument (both orders, and with the alias in a package), an
  enum alias, an alias of an array alias, an interface variable read
  through a hierarchical name, a type-parameter alias, a forward
  typedef, two aliases of one struct, a generate loop, the port alias in
  a module and in a function argument of the interface.

Read: 12 cells go from a strict difference to STRICT_EQUAL, 7 more move
toward golden by two lines, 8 are byte-identical to the base (the
function argument among them: § subrFormalAbstain608), and 12 keep
their distance, the binding at the declaring struct (the rename
abstention), at our alias object where golden locates its own
elsewhere, or inside a `packed_array_typespec` golden does not write. Objects neither golden nor the base has: 0 in the 39 cells.
A cell right before and wrong after: 0.

One cell moves a binding to a third object, a residue: an alias of a
packed ARRAY of an alias (`typedef a_t [1:0] arr_t; typedef arr_t
brr_t; brr_t [1:0] x;`). Golden binds the element to a struct it names
`brr_t`, the base bound `s_t`, the landing binary binds `a_t`: neither
is golden's object, and we write no `brr_t` struct.

### The landing gate

Exit 0, `regressions=0` in the five stages, the movers the verifier
predicted and no other: `r11u161gen/cases/al/e14_mod_alias_struct_ctl`
and `v11u525repro/cases/D/d11_alias` to EQUAL, 55 new probe cases, all
EQUAL. No suite row, no sv-tests row and no downstream verdict moves.

Content against the control sweep (`scripts/content_scan.sh`, the
comparator without the excuses made for golden's copies): 387 pairs
differ in bytes, 325 of them in bytes only (the order the walks of this
pass now fix). Content moved in the two converted cases, in
iface_array_port_elem_member_elem_read (both modes: the one reference
of section 7d, to golden's object) and in Tnoc (both modes, and
sv-tests' tnoc; read by the raw walk: the three references of section
7f, to golden's object). No other pair moved content.
