# Pass 872 (verifier): which declaration of a name is the definition, the order of the tops, and the cast death

Direction everywhere: LHS, `-`, golden = Surelog v2.3; RHS, `+` = ours.
Base: the pushed head 2b59170af3 (passes up to 870). The implementer's patch
(slot G, older base 33ae40287d) was moved onto this base by the master; the
merge left no marker and every hunk stands in a function no later pass
changed in a way that touches it (pass 867's `-G`/`-P` block in
uhdm_main.cpp stands before the new block; passes 868 and 869 did not
change `srcOrderLess` or the Invalid arm of `emitExpr`).

## Verdict

| Law | Verdict |
|---|---|
| § firstDeclDefines872 (uhdm_main.cpp, before the compilation) | ACCEPT-WITH-FIX: the made declaration of an extern had no parser metadata (no time scale, no tree), slang rejected a design with a `timescale` (X/x11): fixed by § externKeepsDirectives872v |
| § includeTextOrder872 (`UhdmExporter::srcOrderLess`) | ACCEPT (the 64-step bound of the chain walk replaced by the walk to the end, no byte moves) |
| § propFormalCastOperand872 (`emitExpr`, Invalid arm) | ACCEPT-WITH-FIX: four more shapes of the same death (a select, a part-select, a member, a select index inside the cast) still died under `--elabuhdm`: fixed by § castSelectParens872v and the guard § castOperandNeverEmpty872v |

## THE DEATHS

The base dies (exit 139 under `--elabuhdm`, UHDM's UhdmAdjuster,
ExprEval::reduceExpr, vpiCastOp arm `operands[0]` of an empty operand list)
on every cast of an untyped or typed property formal whose operand slang
binds as Invalid. Cells (tools/probe and tests/probe v11u872repro C, both
views; our exit status base / implementer / verified):

| shape | default view | elaborated view |
|---|---|---|
| `logic'(x)` (D/d01, d03), `int'(x)` c02, sequence formal c05, `$past(logic'(x))` c11, `$rose` c12, clocking event c14, `logic'((x))` c15, `##1` c16, typedef cast c17, size cast c18, `!logic'(x)` c20, both sides of `|->` c22, cover/assume c23, an expression actual c26 | 4 / 0 / 0 | 139 / 0 / 0 |
| `logic'(x[0])` c07 | 4 / 4 / 4 | 139 / 139 / 4 |
| `logic'(v[x])` c08 | 4 / 4 / 0 | 139 / 139 / 0 |
| `logic'(x.f)` c31 | 4 / 4 / 4 | 139 / 139 / 4 |
| `logic'(x[1:0])` c32 | 4 / 4 / 4 | 139 / 139 / 4 |
| `x.f[0]`, `x[0][1]`, `x.f.g`, `x[1+:1]` under the cast (scratch cells) | 4 | 4 (verified) |
| `signed'(x)` c03, `const'(x)` c19, a cast in a sequence called by a property c21 | 4 / 0 / 0 | 139 / 0 / 0 |
| `type(x)'(y)` c04 (Surelog rejects it) | 4 / 4 / 4 | 139 / 4 / 4 |
| `logic'(x + 1)` c01, `logic'(x & y)` c09, disable iff c13, `?:` c25, a call c27, a let formal c06, a formal passed on c10, generate c28 | 0 | 0 (no death on the base) |

Exit 4 is the exporter's "unsupported constructs" with a database written.
On the verified binary no cell of this pass, of its implementer or of the
nine neighbouring passes dies in either view.

## What I changed (verifier fixes, each switched)

- § castOperandNeverEmpty872v (src/ExprEmit.cpp, the Conversion arm where the
  cast operation's operand list is built; `R11V872_CASTNOOPND_OFF`): when the
  operand's emission gives nothing, the operand is written from the cast's
  syntax (parentheses stripped) by the syntax emitter; if that gives nothing
  either, the cast is not written. THE GUARD: no cast operation without an
  operand reaches the adjuster, whatever slang gives. The second branch (no
  cast at all) is reached by no cell I could write (16 shapes tried): it is
  a safety net, not a measured rule; the master may cut it.
- § castSelectParens872v (src/ExprEmit.cpp, the formal-indexed select of the
  Invalid arm; `R11V872_CASTSEL_OFF`): the select's syntax is read through
  the cast's parentheses, as the implementer's law reads an identifier.
- § externKeepsDirectives872v (uhdm_main.cpp, inside the new block;
  `R11V872_EXTERNMETA_OFF`): the made declaration gets the metadata slang's
  own visitor (`ParserMetadata::fromSyntax`) computes for it, before the
  later members are dropped; the drops are applied after the conversions
  (deferred, same members, same result).
- § includeTextOrder872: the two chain walks of `srcOrderLess` run to the end
  of the include chain instead of 64 steps (an included buffer points at
  the buffer that includes it, which was opened before it; slang stops at
  `--max-include-depth`, 1024): identical bytes below 65 levels.
- The implementer's CLAUSES: one abstention added (R/r11, below).

Every fix of mine is a `lawFixOn(872, ...)` switch: `R11U872_OFF=1` turns
the implementer's laws and mine off together.

## Item (a): is a rule written twice, is the place right

| question | function that answers it today | this pass |
|---|---|---|
| which declaration of a name is the definition | slang `Compilation::createDefinition` (the last of a same-library pair wins); nothing of ours before | the new block (first wins, an ANSI `extern` first is the definition): the only place; nothing else of ours decides it, so nothing became dead |
| is a name instantiated | slang `globalInstantiations` (parser metadata: still holds the names a dropped declaration instantiates); uhdm_main's syntax walk `instantiated` (bind carriers, § primFormInstNotTop864) on the rewritten trees | two answers now differ for a name only a dropped declaration instantiates: slang's says instantiated (no top: golden's U/u10), the walk says not; the walk decides only a bind carrier and a primitive-form instantiation, neither met in a cell of a dropped declaration |
| is it a top | slang `getRoot().topInstances` (from globalInstantiations) narrowed by § primFormInstNotTop864's trial compilation and the synthetic bind tops | the trial compilation compiles the rewritten trees, the same trees the design is made from: what it measured holds |
| in which order do the tops stand | `std::stable_sort(orderedTops, srcOrderLess)` | § includeTextOrder872 inside `srcOrderLess`; the "walk a location to its root file" helper is written five more times (src/UhdmExporter.cpp root741v and rootLoc9, ModuleEmit.cpp designTsRootLoc206, ExprEmit.cpp rootOf, pass 817's root file): those callers pass ROOT locations to `srcOrderLess`, where the new chain compare does nothing; a shared helper would be a refactor, no behaviour is written twice |
| what names the design | `"work@" + orderedTops[0]` | follows from the order, no code |

The readers of the rewritten trees, each a cell, golden / base / verified:
the definition view writes nothing for the empty member (all K, R, X cells,
default view); the fabricated `;` keeps the dropped member's leading trivia,
the directives in it keep their effect (R/r02 `timescale`, r03
`default_nettype none`, r04 `celldefine`, r10 `unconnected_drive`, r09
comments, r05 a `define` inside the dropped body used later: all EQUAL);
attributes before a dropped module (r01), a `bind` to the duplicated name
(r06), a `defparam` into the kept one (r07), a dropped body slang rejected
before (r08: base exit 3, verified EQUAL), an end label (r13), a `$unit`
parameter between the two (r14): EQUAL. A package after the dropped module
(r12) differs at the same 17 dump lines as its control without a duplicate
(r12c): not this pass.

### Kinds and forms (default / elaborated view; golden / base / verified)

| cell | what | golden | base | verified |
|---|---|---|---|---|
| K/k01 | `package p` twice | lists both packages, the first one's W used | both, first's W | same as base (CMP_FAIL, pn same): not in the law's kinds |
| K/k02 | UDP `primitive u` twice | one `udp_defn` | both | same as base: residue, golden keeps the first primitive |
| K/k03 | `checker c` twice | `ref_module` | `checker_inst` | same as base (another cause) |
| K/k04 | class in `$unit` twice | | EQUAL | EQUAL |
| K/k05 | `macromodule a` then `module a` | first | exit 3 | EQUAL |
| K/k06 | three declarations | first | exit 3 | EQUAL |
| K/k07 | `a` and `A` | two modules | EQUAL | EQUAL |
| K/k08 | `\a ` then `a` | one module, the first | exit 3 | EQUAL |
| K/k09 | the second under `ifdef` | | EQUAL | EQUAL |
| K/k10 | instance connects the SECOND's port by name | Surelog error (no gated golden) | exit 0 | exit 3 |
| K/k11 | duplicate nested inside a module (no root member) | | CMP_FAIL | same bytes (untouched) |
| K/k12 | `module u` then `primitive u` | | EQUAL | EQUAL |
| K/k13 | `interface a` then `module a` | the interface | CMP_FAIL | EQUAL |
| K/k14 | `program a` then `module a` | Surelog error | exit 3 | exit 0 (no gated golden) |
| K/k15 | two files, no `--single-unit` | first | exit 3 | EQUAL |
| K/k16 | one file included twice | | EQUAL | EQUAL |
| K/k17 | `-y` library against a source file | source wins | EQUAL | EQUAL |
| K/k22 | `-v` file first on the command line | source wins | EQUAL | EQUAL |
| K/k23 | `-f` file naming the files in the other order | Surelog error (first is the other one) | exit 0 | exit 3, consistent with golden's error |
| K/k18 | duplicate with other parameters, override by name | first | CMP_FAIL | EQUAL |
| K/k20, k21 | two uninstantiated; duplicate after its instance, two names | first | CMP_FAIL | EQUAL |
| X/x01 | two externs, then the module | first extern | CMP_FAIL | EQUAL |
| X/x02, x03, x04 | `extern interface`, `extern program`, `extern macromodule` | header only | CMP_FAIL | EQUAL |
| X/x05 | extern with an interface port | | CMP_FAIL | EQUAL |
| X/x06, x20 | extern header differs from the module (one file, two files) | the extern's | exit 3 | EQUAL |
| X/x07 | attribute before `extern` | Surelog rejects | exit 3 | exit 3 |
| X/x08 | comment and `define` before the extern | | CMP_FAIL | EQUAL |
| X/x09, x10 | `extern module m();`, `extern module m;` | | CMP_FAIL | EQUAL |
| X/x11 | `timescale` before the extern | design | CMP_FAIL | implementer: exit 3; verified EQUAL |
| X/x12, x13 | `default_nettype none`, `celldefine` before the extern | | CMP_FAIL | EQUAL |
| X/x14 | extern after the instance, no module | | CMP_FAIL | EQUAL |
| X/x15, x16, x17, x18, x19 | typed ports; the extern in an included file; generate; extern then interface; `import` in the header | | CMP_FAIL / exit 3 | EQUAL (x19 STRICT_EQUAL, 4 unreached keys) |
| X/x21 | extern inside a module (not a root member) | | CMP_FAIL | same bytes (untouched) |
| X/x22 | extern then `module m(.*)` | Surelog errors | | (no gated golden) |
| X/x23 | module, then an extern with a different header | | EQUAL | EQUAL |

Pass 858 / 866 (a module no file defines): their 125 cells give the base's
bytes; an extern of an undefined module is now its header (X/x14, E/e01).

e02 (an `extern module` then the `module`) is a design without the module's
body: IEEE 1800-2017 23.5 makes the module after the extern the definition
(the extern only declares the header). An internal record with the minimal
source and Surelog's output stands in the campaign's bug records (not
committed). "The first of two modules wins" is the tools' usual
choice where 1800-2017 3.12.1 / 23.2 leave a duplicate name in one library
undefined behaviour of the tool (most tools report an error or warn); it is
a legal choice, not a fault.

## Item (b): the callers of srcOrderLess with an include in the middle

O grid, both views (golden / base / verified): an include inside a package
(o02: params), included twice (o05), three levels (o06), a macro defined in
the included file and used later (o07), a sibling include (o09), `-I` (o10),
a file on the command line AND included (o11), inside a module's parameter
port list (o13), localparams in a module body (o14), a package between tops
(o21): CMP_FAIL on the base, EQUAL verified. Already EQUAL and unchanged:
a class body (o03), a function body (o04), a define-only include (o08),
functions (o15), classes in a package (o16), typedefs in a package (o17),
`$unit` parameters (o18), a generate block (o19), a macro use after the
include (o20). Not equal before and after with the same bytes: nets and
variables of a module body around an include (o01, o12): golden lists the
included `b` first (by line, not by place); the net order is not asked of
`srcOrderLess`. Pass 404's and 842's cells (macro order in the same
function): byte-identical, below.

## Item (d) and (e) and (f): see the gate section and the lines below

(e) Listed tests, for the user's decision (no code). Measured on the
control sweep's databases of the base against the cached goldens (object
keys, golden-only / ours-only):
1. issue_2212 (a module instantiated only by itself): golden lists its
   definition in `allModules` (a `module_inst` at 41:1) with its nets and
   processes and makes it no top; slang gives it no instance. 41 / 0.
2. slang offers `InstanceSymbol::createDefault(comp, definition)` (all
   parameters with defaults) and `createInvalid` (parameters forced null);
   the exporter already calls both for unreferenced definitions (§ 404,
   § 440, the no-top fallback).
3. The exporter would write the definition-view module of such a definition
   from a default instance, with no design top.
4. That serves issue_2212 (41 keys); the Zachjs relong rows have the same
   shape (113 / 114 keys, the implementer's numbers).
5. TopParam (15 / 8), valueless_param_ref_not_a_signal (469 / 11) and
   issue_00603 (41 / 7) are the other listed cause: a top with a
   default-less parameter (golden elaborates `work@top` with it; slang makes
   no top, `--top top` is "not a valid top-level module").
6. A default instance does not serve those: createDefault needs every
   default; only createInvalid would, and golden's values are the ones
   Surelog derives for a parameter without a value.
7. UnsignedParam (3 / 0, a generate branch) has its own listed cause (a
   64-bit compare), not this shape.
8. So one listed row (issue_2212) and the two Zachjs rows are the shape a
   default instance would serve; issue_00603 is not.
9. The finding "not a slang limit" holds for issue_2212's shape only.
10. Nothing was changed for these rows.

(f) UnitLibrary: Surelog's `-cfgfile configs.cfg` reads the config
declarations of that file and `-cfg top` (`-cfg bad`, a missing one) names
the config that drives elaboration. slang reads a config as an ordinary
source declaration: the equivalent is `configs.cfg` among the sources and
`--top top:config`. The row would compile the same sources plus that file;
whether slang accepts its library references (`libw.libw:config`, libraries
the map does not declare) is not measured. No change here.

(g) The implementer's README states its sv-tests grep slip and that the
full scan list is the file `scan`; both are in its report and in its
README's measured section (the `scan` slip in the report only).

## Residues

- U/u10 (the implementer's): a module only the dropped duplicate
  instantiates is listed by golden.
- R/r11: a module nested in the dropped duplicate is listed by golden as
  `work@a::n` under the kept `a` (added to the implementer's CLAUSES as an
  abstention).
- K/k02: golden keeps the first of two `primitive`s; ours writes both
  (the law's kinds are module, interface, program).
- C/c07 `logic'(x[0])`: golden's bit_select at the index's span (4:10), ours
  at the select's (4:8-4:12), STRICT_NOTEQUAL col; C/c31 `logic'(x.f)`: the
  member ref's full name (`work@m.p.f` against `f`).
- C/c03 `signed'(x)`: golden a `$signed` sys_func_call, ours a cast operation
  holding golden's ref_obj `x` (the parent kind differs: not this pass).
- E/e05 non-ANSI extern (the implementer's abstention). The suite row
  UnitElabExternNested carries one (`extern module m (a,b,c,d);`
  instantiated as `m mm (.*)`): golden lists `work@m` with four implicit
  nets, base and verified none (W/w01, W/w03 not equal; W/w02, W/w04, the
  same without `m`, STRICT_EQUAL on the verified binary).

## Switch-off identity (verified binary)

- `R11U872_OFF=1`: 308 of 308 runs (154 cells, both views) the base's bytes.
- the six switches set (`R11U872_FIRSTDECL_OFF`, `R11U872_INCLUDEORDER_OFF`,
  `R11U872_PROPCASTOP_OFF`, `R11V872_CASTNOOPND_OFF`, `R11V872_CASTSEL_OFF`,
  `R11V872_EXTERNMETA_OFF`): 308 of 308 the base's bytes.
- my three switches set: 308 of 308 the implementer's (rebased.bin) bytes.
- the implementer's numbers: its 38 cells reproduce in both views (15 EQUAL on
  the base, 36 on the patched binary, U/u10 and E/e05 not equal).
- neighbours (passes 130, 404, 842, v842, 858, 862, 864, v864, 866, 867,
  v867: 870 cells, both views): 1740 of 1740 runs byte-identical base
  against verified (1732 exit 0 on both, 8 exit 4 on both).

## Grid totals (verified binary)

154 cells (the implementer's 38 and my 116), both views: 41 EQUAL on the
base, 126 on the verified binary in each view; right on the base and wrong
after: 0. Cells with an object neither golden nor the base has: c03 (golden's
ref_obj under another parent kind), c07 (golden's bit_select at another
column), x19 (4 unreached keys, STRICT_EQUAL); in the elaborated view the
cells where the base died list golden's objects (strict comparator EQUAL).

## Gate prediction (written before the gate)

- probe: regressions=0, only-fresh = 24 (implementer) + 61 (mine) = 85.
- surelog: the implementer's 8 conversions (ComplexEscaped d,t; SimpleTask
  d,t; TestFileSplit d,t; Verilator t_mod_dup_bad.v d; t_mod_dup_ign.v d);
  no other mover (no suite row holds an ANSI extern with a directive before
  it, and the cast shapes I fixed appear in no suite row I know).
- uhdm2rtlil: none.
- svtests: the 4 lines (p347 SURELOG_ONLY -> DIFFERENT; p372, p751, p757
  DIFFERENT -> EQUAL).

## Gate (measured)

Verified binary (md5 b97ce7e2817c47387bb5214762813ada), stages probe,
surelog, uhdm2rtlil, svtests; exit 0; golden cache 18895 of 18896 runs.

- probe: `regressions=0 conversions=0 changes=0 only-fresh=85 only-committed=0`
  (the implementer's 24 cases and my 61).
- evidence census: `runs=145760 deaths=4 exit5=4 exit4=268`, signal=0,
  timeout=0; the 4 deaths are the known pinned-slang cells of
  results/known_deaths.txt; deaths the base does not have: 0.
- surelog: `regressions=0 conversions=8 changes=0`: ComplexEscaped d,t;
  SimpleTask d,t; TestFileSplit d,t; Verilator/t_mod_dup_bad.v d;
  Verilator/t_mod_dup_ign.v d. As predicted.
- uhdm2rtlil: `regressions=0 conversions=0 changes=0`. As predicted.
- svtests: `regressions=0 conversions=4 changes=0`: p347 SURELOG_ONLY ->
  DIFFERENT; p372, p751, p757 DIFFERENT -> EQUAL. As predicted. One TIMEOUT
  row (uvm_tb_build_ss_tb) reads TIMEOUT in the control too.

p347 (now compiled by both): the first difference is the instantiation of
the checker `common_checks` (golden `module_inst` / `udp` with ports, ours
`checker_inst`), the shape of K/k03 without any duplicate: another head, not
this pass (21 golden-only / 3 ours-only keys).

## Content scan (against the control sweep of the pushed head, two jobs)

76372 pairs differ in bytes; 76266 STRICT_EQUAL, 2 RAW_STRICT_EQUAL, 104
content moved: 86 ONLY_SWEEP (the 85 new probe cases and p347), 12
NOT_EQUAL, 6 STRICT_NOTEQUAL. Outside the conversions, the rows moved, by
object keys (golden-only / ours-only, base -> verified; NEW = keys above both
golden's and the base's count):

| row | base | verified | NEW | reading |
|---|---|---|---|---|
| Assertions d | 96 / 47 | 12 / 2 | 2 | toward; the 2 are `assert_stmt a2`, `property_decl toggles` with the parent name idlist reads empty, as on D/d02, which the base makes EQUAL |
| Assertions t | 131 / 75 | 12 / 2 | 2 | same |
| UnitElabExternNested d, t | 90 / 0 | 45 / 7 | 7 | toward; the 7 are the type parameter `TP` of `extern module a #(..., parameter type TP ...)` in a `.v` file: golden writes a value `parameter TP` there for a MODULE as well, and the base writes the same 7 objects for the module (W/v01 module against W/v02 extern: the same 120 dump lines apart from golden): the Verilog lexing of `type`, not this pass |
| IbexGoogle d, t | 51521 / 34283 | 51521 / 34283 | 0 | the key sets are unchanged, the order moved (the implementer's reading: an included file's package parameters at their include); the strict comparator's first difference is the same before and after |
| UVMNestedSeq d, t | 419434 / 16042 | 419394 / 16002 | 4 | toward; the 4 are golden's `import_typespec` lines 296 / 297 (base 295 / 296) with the parent kind the base also writes |
| sv-tests p752 | 76 / 81 | 3 / 14 | 8 | toward; the 8 are the `.*` connection of an interface port written as a `hier_path` named by the raw text, which the base writes for the same shape without a duplicate (W/p752c): another head |
| sv-tests p779 | 62 / 23 | 23 / 3 | 3 | toward; golden's `import_typespec p 5:8` with the base's parent kind |

No uhdm2rtlil row's bytes moved.

## Landing check (master, land-change 1a)

The verified patch on the head that holds every pass up to 870; the base
binary is that head's, both views, the collection on. The patch applied
with no conflict and the three sources hold exactly the verifier's delta.

Held-out cells of the master (`landing/z01` to `z04`, written before the
verified patch was read): two `module leaf` with other ports, the first
instantiated by name (z01); an `extern module` before the module of that
name, instantiated (z02); `int'(x)` and `logic'(x)` of property formals
under a clocking event, asserted (z03); an `interface` and a `module`
each declared twice, the first interface instantiated (z04). All four
are not equal on the base and STRICT_EQUAL on the patched binary in both
views; z01, z02 and z04 hold exactly golden's object keys, z03 differs
from golden in the parent of five objects only (the assertions, the
property declarations and one constant, the same five on the base; the
parent is not part of equal). On z03 the base binary dies of signal 11
in the elaborated view; the patched binary exits 0.

Deaths: the patched binary was run on every source of the pass's four
directories (154 sources) in both views: no signal and no exit 5. The
base dies of signal 11 on 25 of them in the elaborated view (the death
of § propFormalCastOperand872 and the shapes the verifier added).

Held cells (the landing cells of the earlier passes, 304 a view): 303
write the same bytes before and after in each view; the other one is
`v11u844repro/landing/z04`, where neither binary writes a database
(Surelog dies on it in the elaborated view).

Own cells (150 a view): the 85 gated cases are STRICT_EQUAL after in both
views (6 before). Of the 65 evidence cells 34 are STRICT_EQUAL after (32
before), 2 read STRICT_NOTEQUAL, 23 stay not equal, on 4 Surelog gives
no database and on 2 slang rejects the source. By object keys 105 cell
views are nearer golden, 124 the same, none further; no cell is further
in reached objects. Three cells hold a key neither golden nor the base
has, each named by the verifier: `X/x19` (reads STRICT_EQUAL), `C/c03`
(golden writes a `$signed` call there) and `C/c07` (golden's bit-select
stands at the index's column).

### The landing gate

The gate of this pass alone, on the landing binary, all five stages,
exit 0:

    probe       regressions=0 conversions=0 changes=0 only-fresh=85 only-committed=0
    evidence    runs=145782 deaths=4 (the four listed, inside slang)
    surelog     regressions=0 conversions=8 changes=0 only-fresh=0 only-committed=0
    uhdm2rtlil  regressions=0 conversions=0 changes=0 only-fresh=0 only-committed=0
    downstream  regressions=0
    svtests     regressions=0 conversions=4 changes=0

The eight conversions of the Surelog stage and the four changed rows of
sv-tests are the verifier's twelve lines (p347 goes from compiled by
Surelog only to compiled by both and different). The 85 fresh probe
cases (24 of the implementer, 61 of the verifier) are all EQUAL.
Content scan against the control sweep of the head: the 104 moved
databases are the 104 the verifier's scan names (the 85 fresh cases and
p347, the eleven converted rows, and the rows toward golden: Assertions
and UnitElabExternNested in both modes, UVMNestedSeq, sv-tests p752 and
p779), and none else.
