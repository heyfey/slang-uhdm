# Pass 858 (verifier): an instance of a module that no file defines

Verdict: **ACCEPT-WITH-FIX** (all five laws of the implementer accepted; eight
fixes of the verifier, each switched). Base: the pushed head 830417dbdc (every
pass up to 857); the implementer wrote and gated the pass on 40f5ce0280.
Pins slang v12.3, Surelog/UHDM v2.3, uhdm2rtlil v0.71.5. Direction: LHS,
`<`, golden = Surelog; RHS, `>` = ours. Every number below was measured on
this tree; the cells of the grids are under the verifier's scratch (not
committed), the cases that decide a clause are under
`tests/probe/v11u858repro/cases` (equal) and `tools/probe/v11u858repro/cases`
(residues).

## The merge with the head

The master's `git apply -3` left no conflict marker. Read line by line:

- `stubConnPorts307` against the head's `if (deepStub307) {` block
  (head 28867-29198, 332 lines): the head's block is byte-identical to the
  implementer's base's (passes 854 to 857 did not touch it), and the
  function's body equals it except the intended lines: the signature, `site`
  for `inst` (the parent scope and `connGenBlockScope61`), § unknownModOrderedPortName858's
  arm, § unknownModImplicitNet858's definition-net binding, § stubLiteralActualParent858's
  parent, and the `return m` moved to the caller. Nothing of a landed pass lost.
- The `UninstantiatedDef` arm stands first in `emitInstance`'s child-member
  loop; no other arm of that loop read an `UninstantiatedDef` (checked), so the
  `continue` drops nothing the base wrote.
- `emitGenScopes`: the arm stands after pass 854's generate laws and before the
  `Instance` arm, with the same gen-scope set-up as a known child
  (`genvarConnFold`, `genConnPrefix`, pass 525's genInstBind525v).
- `emitGates`' udp arm: pass 857's `buildDelay` is not reached by an unknown
  module (the definition-view udp writes no delay; cases/U c20 equal, my
  cell `foo #(2, 3) u1(b, a)` equal; `foo #3 u1(b, a)` and a strength abstain
  through the base, golden udp with a delay: not this pass).

## Reproduction (both views, cell runner with the accept options)

| what | implementer | verifier |
|---|---|---|
| cases/U and cases/R STRICT_EQUAL | 57 of 71 (44 gate cases, 13 grid cells) | 57 of 71, def and elab |
| `R11U858_OFF=1` against the base's bytes | 142 cmps, 0 differ | 142 of 142 identical |
| neighbours r11u307/v11u307/r11u404/v11u404 | 6 moved, toward golden | the same 6 plus my set (below) |

## The verifier's grid (held out: 349 cells, both views, exit status of every run)

Axes: the FORM of the actual (52 named and 52 ordered shapes: every parameter
kind, enum, genvar, every literal form, operators, ternary, calls, system
calls, concatenations, replications, selects with literal, parameter,
variable and genvar indices, 2-d select, member accesses, hierarchical name,
interface, variables of 25 declared types with and without an initializer),
the same actuals into a KNOWN module (47 cells: the known writer's reading),
connection styles and attributes, overrides (18 forms), arrays (6), where the
instance stands (13: two parents, parameterised parents, nested generate,
generate case, an interface's and a program's generate block, bind, a nested
module, a second top, a module never elaborated), names (escaped, celldefine,
a package's name), the udp shape (25 forms: delay, strength, nameless, one
actual, arrays, two and three instances, a mixed statement, in a generate
loop), implicit nets by site and shape (10), and 13 shapes slang cannot bind.

No death: every run of ours exits 0, 3 (slang rejects the source: both
binaries, 6 cells: an undeclared name in a select, an unknown function, an
undeclared `.zz`, an unknown parameter name or type in an override, an
interface instance into a known port) or 4 (the base's exit too: m4-like
hierarchical references); every `uhdm-dump` exits 0. Surelog fails on two
cells (`foo u1(.x(a), );`, `foo (.x(b), .y(a));`): not evidence.

On the implementer's binary 74 + 90 of the 344 held-out cells of the first
two grids were STRICT_EQUAL; 61 (and one of the five later cells) had an
object neither golden nor the base has (by kind, name, location and
parent): 60 breaks fixed below (15 literal port names, 12 unary folds, 19
int-variable folds, 3 binds, 3 nameless, 7 udp statements, 1 mixed
statement) and the two location residues R6, R7. On the verified binary 189 of
349 STRICT_EQUAL in each view, 0 cells right on the base and wrong after, and
two cells with a key beyond golden and the base, both only by location (named
residues R6, R7).

## Item (b): golden's table of actuals at an unknown instance's port

Surelog compiles every port actual with `Reduce::Yes` in `high_conn_`
(NetlistElaboration.cpp:1632), the same call for a known and for an unknown
module (the `!mod` road is only the parameters': `elab_parameters_`, :177).
Golden on the grid (high conn of the stub's port; pass = implementer's
binary; `abst` = the instance is not written, the base's bytes):

| actual | golden writes | pass | verified |
|---|---|---|---|
| net, logic/bit/byte/reg/enum/string variable (with or without an initializer), `real` without one, a `wire integer` | ref_obj | ref | ref |
| `int`/`integer`/`shortint`/`longint`/`const int`/`static int` variable WITH an initializer | the variable's own initializer object, re-parented at the port (`int k = a`: its ref_obj a) | ref_obj: **past** | abst (fix 3) |
| `real` with an initializer | its initializer constant | abst | abst |
| `shortreal`, `realtime` with an initializer | ref_obj | abst (narrower) | abst |
| a literal of any form | constant | constant | constant |
| unary operator over a literal (`-1`, `-4'd1`, `~1'b0`, `-(1)`) | one constant | operation: **past** | abst (fix 2) |
| `-1 + a` | operation with the folded `-1` | operation: **past** | abst (fix 2) |
| `-a`, `~a`, `a & c`, `{a, c}`, `{a, 1'b0}`, `4'(a)` | operation | operation | operation |
| parameter, localparam, package parameter, enum constant, genvar, `P + 1`, `1 + 2`, `f(2)`, `$clog2(4)`, `1ns`, `{1'b0, 1'b1}`, `PV[1]`, `SP.f` | one constant | abst | abst |
| `v[P]`, `v[P:0]`, `v[LP+1]`, `v[i+1]` (genvar), `v[idx]` | bit/part select, index reduced (a variable index named after the stub) | abst | abst |
| `{P, a}`, `{2{a}}`, `a ? c : 1'b0`, `f(v)`, `$signed(v)` | operation / func_call / sys_func_call with reduced parts | abst | abst |
| `sv.f`, `i0.q`, `top.a`, `sv.g[1]` | hier_path | abst | abst |
| `v[1]`, `w[1]`, `v[2:1]`, `v[1+:2]`, `m2[1][2]`, `v[i]` (genvar) | select | select | select |

Where the pass writes, it writes golden's kind; where it abstains the whole
instance keeps the base's bytes (no partial stub: the actuals are checked
before anything is written). The known module's writer (the same 47 actuals
into `bar`) is STRICT_EQUAL on 38 of them (the
`emitInstance` connection arm): the stub's writer is pass 307's nestedDeepInstStub307
port loop, a second writer of a high conn, which does not reduce. A general
clause that converts the abstained rows is that reduction for the stub's
writer: not taken here (the known writer's arm is keyed on slang's port
symbols, which an uninstantiated definition has none of). The 68 rows the
implementer's first gate converted and its last did not are of these
classes (parameters, real initializers, literal concatenations, indices,
member accesses; its README).

## Fixes of the verifier (src/ModuleEmit.cpp; `R11V858_OFF=1` turns all off)

With `R11V858_OFF=1` the verified binary writes the implementer's bytes on all
407 cells that write a database, both views; with `R11U858_OFF=1` the base's
bytes on all 412, both views.

1. **§ stubOrderedLitPortName858v** (`R11V858_LITPORTNAME_OFF`): an ordered
   literal actual names its port after its token text (Surelog reads the
   Primary_literal's child token: an Integral_number, a Real_number, a
   string_value carry their text; an unbased `'x` / `'z` its letter; the fixed
   tokens `1'b0 1'b1 1'bx 1'bX 1'B0 1'B1 1'Bx 1'BX 'b0 'b1 'B0 'B1 '0 '1` none).
   The implementer's clause "a literal leaves it unnamed" stood on `1'b0`, a
   fixed token: every other literal form (`4'h3`, `5`, `"ab"`, `1.5`, `1'h1`,
   `12`, `1_000`, `'x`) wrote an unnamed port where golden names it (15 cells).
2. **§ stubFoldUnaryLit858v** (`R11V858_FOLDUNARY_OFF`): a unary operator
   over a literal folds; the instance abstains (golden INT:-1 where the pass
   wrote an operation: 12 cells).
3. **§ stubFoldIntVarInit858v** (`R11V858_FOLDINTVAR_OFF`): an `int`,
   `integer`, `shortint` or `longint` variable with an initializer folds; the
   instance abstains (golden shares the initializer object; 19 cells, the
   clause "a variable with an initializer stays a reference" held for
   `logic`, `bit`, `byte`, `reg`, an enum, a string only).
4. **§ unknownBindAbstain858v** (`R11V858_BINDABSTAIN_OFF`): a `bind`
   directive's instance writes no stub (golden none; the pass wrote one under
   the target: 3 cells) and no definition-view udp.
5. **§ unknownNamelessAbstain858v** (`R11V858_NONAME_OFF`): `foo (b, a);` (no
   instance name) abstains in both laws (the pass wrote `work@top.` and a udp
   with prim_terms; golden `work@top.foo` and a udp without prim_term: 3 cells).
6. **§ udpStmtFirstConns858v** (`R11V858_UDPFIRSTCONN_OFF`): in a statement
   whose every instance is udp-shaped, every later instance's stub takes the
   FIRST instance's connections (high_conn_ picks the instance by name only
   among Hierarchical_instance nodes, NetlistElaboration.cpp:1252; a
   Udp_instance list lands on the first): 7 cells converted; the reducibility
   check reads those connections too.
7. **§ udpShapeIsTheStatement858v** (`R11V858_STMTUDP_OFF`): the udp parse is
   the statement's: `foo u1(o1, a), u2(.x(c));` is a module_instantiation and
   u1's ordered ports are named (law 2 read the instance alone: 1 cell).

8. **§ unknownExternAbstain858v** (`R11V858_EXTERN_OFF`, in `unknownDef858`, so
   both laws read it): a name an `extern module` declaration gives is a
   definition for Surelog (golden: the full instance `work@m (work@top.mm)`
   with the declared ports and nets); slang finds no body and leaves the
   instance uninstantiated, and the laws wrote a stub `work@top::m`. Found by
   the content scan of the first gate on the Surelog suite row
   UnitElabExternNested (both modes: one key beyond golden and the base,
   two stubs neither has); cases/E extern_mod, extern_udp, extern_after
   (the declaration after the instance) abstain now, the base's bytes.

Clauses and pairs: `CLAUSES` (this directory); the implementer's c03/c16 clause
now names the fixed token `1'b0`.

## Item (a): is a rule written twice

- § unknownModElabInst858: the stub header is a new writer
  (`emitUnknownInsts858`) beside `emitInstance`'s header for pass 307's nestedDeepInstStub307
  (the deep stub has an `InstanceSymbol`, the unknown one an
  `UninstantiatedDefSymbol`; the fields agree: name, full name, scoped def
  name, statement span, no def file). The ports are pass 307's nestedDeepInstStub307
  one port loop (`stubConnPorts307`, one more caller): written once. The
  parameter + param_assign of a named override is a new writer (Surelog's
  `elab_parameters_` `!mod` arm, which no known instance reaches; pass 307's
  stub abstains on overrides, so the two stubs do not share it yet: the
  deep stub with an override could call it, unmeasured).
- § unknownModOrderedPortName858, § stubLiteralActualParent858: inside the one
  stub port loop; a known instance's port is named by its formal and its
  literal parented at the port by the known writer, so no rule is repeated.
- § unknownModUdpDefView858: pass 307's nestedPosInstUdp307 udp writer in `emitGates`,
  one more condition: written once (the array arm is new).
- § unknownModImplicitNet858: a branch inside `implicitNetKeptInElab`, the one
  decision; but the known instance's branch keeps an implicit net named inside
  a concatenation (`bar k(.y({n1, n2}))`: base 2 nets, golden 0;
  tools/probe/v11u858repro/cases/I/known_concat), the same golden rule the
  stub branch states: the rule is written for the stub only. Not changed
  here (it moves known-instance rows); the next pass's ground.

## Residues

- R1 the reducible actuals of item (b) (the instance abstains).
- R2 M4: a hierarchical reference into the unknown instance (`u1.y`, m4,
  D hier_self): golden hier_path, slang an invalid expression.
- R3 the definition view's `module_array` of an unknown instance array (i01-i03,
  my R arr_param, arr_size4, arr_neg, arr_noconn, O named_on_array).
- R4 type, bare-name, genvar and reduced-expression overrides (p06, p09, l08; my
  O `$clog2(8)`, `{2'b01, 2'b10}`, `-4'sd3`, `pkg::PP`, `1 << 3`, `5ns`, `'1`).
- R5 a two-dimension instance array (abstains), a time literal, a cast
  (`4'(a)`: full name of the operand, SN), an attribute on a connection.
- R6 the elaborated implicit net's location when the name is first written
  inside a concatenation and then bare (cases/I unk_concat_two_stub: golden at
  the bare actual, ours at the first appearance; as r04).
- R7 the definition-view udp's concatenation terminal (`foo u1({o[0], o[1]}, a)`):
  columns of the operation and its selects (pass 307's nestedPosInstUdp307 writer).
- R8 the implicit net of an unknown instance in a generate block (I
  unk_genif_bare: one key short), a nameless instance (golden's udp without
  prim_term), a `bind`'s instance (base's ref_module stays).
- R9 a stub inside a generate scope the base already names or places
  otherwise than golden: the stub follows the base's scope (golden's object
  by kind, name and full name, under golden's other parent). Surelog suite
  ParamBitSelect (both modes: `if` inside a generate loop, golden parents
  the stub at `genblk1[0]`, the base has a scope `genblk1[0].genblk1`) and
  Ariane2024 default (`fakeram45_256x64` under `genblk2` where golden has
  `genblk2.genblk1`: 48 keys, all under that scope). The scope is the
  base's (the census's gen_scope heads), not this pass's.
- R10 issue_00655 jtag_tap_spartan6 (both modes, STRICT_NOTEQUAL line(7)):
  the implicit net `sel` of the stub's actual is located at the actual
  (53:7) in both views; golden locates the definition's net at its first
  use, 43:26 (the R6/r04 mechanism; 44 keys from golden before, 12 now).
- R11 an extern module's instance (fix 8): golden's full instance is not
  written.

## Gate (stages probe, surelog, uhdm2rtlil, svtests; the verified binary)

Prediction, written before the gate: `regressions=0` in every stage; probe
only-fresh 57 (the implementer's 44 and my 13 cases); surelog the
implementer's 1194 conversions and its 4 changes, plus at most a few rows
whose stubs have ordered literal actuals or a multi-instance udp statement
(no conversion lost: every cell a fix changes was not equal on the
implementer's binary); uhdm2rtlil 6 (custom_map_incomp,
undefined_module_refused, undefined_paramod_blackbox, both modes); svtests 6
(the six utd-sv rows); the census of deaths: the four known slang cells.

First gate (fixes 1 to 7; exit 0): probe `regressions=0` only-fresh=57;
evidence runs=143180 deaths=4 (the four known slang cells, none new);
surelog `regressions=0 conversions=1214 changes=2` (the implementer's 1194
and 20 more: IN_FIFO, OUT_FIFO, issue_00342 testbench, svinterface1_tb,
svinterface_at_top_tb, _tb_wrapper, _wrapper in Yosys and YosysTestSuite,
both modes; each is equal on the implementer's binary on this head as
well, so they are the pass on the later base, not the fixes; the changes
are issue_00655 jtag_tap_spartan6 both modes, line(7), R10); uhdm2rtlil
`regressions=0 conversions=6`; svtests `regressions=0 conversions=6`.
Its content scan against the control of 857: 1394 NOT_EQUAL, 57 ONLY_SWEEP
(the probe cases), 1451 moved; 174 not-equal rows among them, read by
placed keys (kind, name, full name, file, span, and the parent's): 156
nearer golden, 11 farther or level, past keys in UnitElabExternNested (fix
8), ParamBitSelect and Ariane2024 (R9), jtag_tap_spartan6 (R10); the
others' past keys were the file path of the golden's checkout only.

Second gate (all eight fixes, the delivered binary). Prediction, written
before it ran: the first gate's lines exactly (probe 57, surelog 1214 and 2,
uhdm2rtlil 6, svtests 6, deaths 4 known, `regressions=0`); the scan the
same rows but UnitElabExternNested (both modes) back to the base's bytes.

Measured (exit 0): probe `regressions=0 conversions=0 changes=0
only-fresh=57`; evidence runs=143182 deaths=4 (the four known, 0 new);
surelog `regressions=0 conversions=1214 changes=2`, the same lines as the
first gate; uhdm2rtlil `regressions=0 conversions=6`; svtests
`regressions=0 conversions=6`. Content scan: 1392 NOT_EQUAL, 57
ONLY_SWEEP, 1449 moved: the first scan's rows less UnitElabExternNested in
both modes, as predicted. With every switch of the pass off the delivered
binary writes the base's bytes on all 415 cells of each view; with the
verifier's switches off, the implementer's on all 407.

## Landing check (master, land-change 1a)

The verified patch applied on the head with passes 861 and 862 on it,
without a conflict (`src/ModuleEmit.cpp` holds pass 862's hunks and
this pass's side by side). The pass's four directories, the header
and this pass's hunks of `src/ModuleEmit.cpp` are the verifier's. The
base binary is the build of the head with passes 861 and 862, the
landing binary the build with this pass on top. Every run takes the
options the gate gives slang.

The master's four cells (`landing/z01` to `z04`, written after the
verifier delivered), all not equal on the base in both views:

- `z01` (named connections to nets, selects, a concatenation and an
  operation, two instances of one unknown module, an ordered and a
  named parameter override, an open connection) and `z03` (a list of
  instances in one statement, a second statement, an override) are
  STRICT_EQUAL on the landing binary in both views, with an empty
  dump difference against golden.
- `z02` (ordered connections with literals, unknown instances in a
  generate loop and a generate `if`) stands nearer: 71 keys from
  golden on the base, 17 on the landing binary (definition view; 96
  and 28 elaborated). What is left is the verifier's R2 and R8: the
  instance whose actual is a hierarchical name is not written.
- `z04` (an instance array of an unknown module, an implicit net as
  an actual and inside a concatenation, a known module beside them)
  stands nearer: 42 keys on the base, 19 on the landing binary in
  both views. What is left is the verifier's R3: golden's
  `module_array` of the instance array.

No cell holds a key above golden's and the base's count.

The 262 landing cells of earlier landings give the base's bytes in
both views (Surelog dies on two in the elaborated view, so they have
no golden, as before; `v11u844 z04` gives no database on either
binary).

The pass's own cells (91, both views): the 57 gated cases are
STRICT_EQUAL on the landing binary in both views; of the 34 evidence
cells none stands further from golden than on the base; by object
keys 154 cell-views are nearer, 28 the same, none further, and no
unreached object is new. One evidence cell holds a key above golden's
and the base's count, the verifier's R6
(`cases/I/unk_concat_two_stub`: the implicit net stands at the name's
first use where golden has it at the bare actual: a location). The
383 cells of passes 861 and 862 give the base's bytes but two
evidence cells of pass 861 (`XU/xu29`, `XU/xu30`: an unknown system
call beside an unknown module), which move toward golden; `xu30` is
STRICT_EQUAL in both views now.

The row ParamBitSelect, which the verifier reads two placed keys
further (R9): by kind, name, line and the parent's kind it stands
nearer in both modes (only golden has: 6 keys on the base, 4 on the
verifier's binary; only ours has: 4 and 4; objects 167 / 165 / 167):
golden's stub instance is written, under the scope the base already
places otherwise than golden.

### The landing gate

One gate for passes 861, 862 and 858, on the landing binary of the
three, all five stages, exit 0:

    probe       regressions=0 conversions=3 changes=0 only-fresh=320 only-committed=0
    evidence    runs=143709 deaths=4 (the four listed, inside slang)
    surelog     regressions=0 conversions=1298 changes=2 only-fresh=0 only-committed=0
    uhdm2rtlil  regressions=0 conversions=18 changes=0 only-fresh=0 only-committed=0
    downstream  regressions=0
    svtests     regressions=0 conversions=6 changes=0

This pass's part: 1214 of the surelog conversions and the 2 changes,
6 conversions of uhdm2rtlil, the 6 of sv-tests and 57 of the fresh
probe cases. The Surelog suite's 1214 are 613 tests: 601 in both
modes and 12 commands of Verilator in the default mode.

| Family | Tests |
|---|---|
| YosysTests | 422 (simple 110, regression 97, frontends 65, backends 64, architecture 48, equiv 33, bigsim 2, misc 2, verific 1) |
| UtdSV | 126 |
| Zachjs | 19 (relong 15, basic 4) |
| Yosys | 12 |
| Verilator | 12 (default mode) |
| YosysTestSuite | 7 |
| Unisim | 6 (BUFHCE.v, BUFMRCE.v, ILKNE4.v, IN_FIFO.v, OUT_FIFO.v, RFDAC.v) |
| Icarus | 1 (ivltests/contrib8.3.v) |
| single tests | 8 (AaFirstTest, BlackboxMissingDef, CastShift, ConcatRadix, GenerateModule, LeftPadding, OrderedPortUnkownModule, PartSelectRange) |

The 2 changes are YosysTests
regression/issue_00655/verilog/submodule/rtl/jtag_tap_spartan6.v in
both modes: equal for `uhdm-cmp` now, 7 line numbers left for the
strict comparator. uhdm2rtlil: custom_map_incomp,
undefined_module_refused and undefined_paramod_blackbox, in both
modes; downstream the three go to IDENTICAL (two from STATUS_DIFF,
one from DIVERGENT). sv-tests: utd-sv_fpu_cnt_lead0_53b.sv,
utd-sv_fpu_cnt_lead0_64b.sv, utd-sv_fpu_denorm_frac.sv,
utd-sv_fpu_in2_gt_in1_frac.sv, utd-sv_sparc_exu_aluzcmp64.sv and
utd-sv_sparc_exu_div_32eql.sv. A row belongs to the pass whose
verifier's gate read it as this gate does: every moved row of the
gate has one such pass. Content scan against the control sweep of
the head before the three passes: 1819 databases moved, the union of
the three verifiers' scans (1449 of this pass; Ariane2024 in the
default mode is in this pass's and in pass 861's).
