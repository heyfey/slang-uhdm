# r11u505 — § timeLitScaled505, § timeLitModuleUnit505: the Surelog v1.88 time-literal value

Base ac1920f14 (v1.88 matrix, passes 494 to 503 landed). Control sweep /tmp/int502 (pass 504
landed during this pass; its sweep /tmp/int504 reads the same on every row named here).
LHS is always golden (Surelog v1.88), RHS ours. No independent verifier has run on this pass yet.

## The head

142 sv-tests UVM rows, the Surelog suite's BuildUVMPkg and InterfaceModPort, and probe cases
r10buvm2repro/a4_macro, r10uvm29repro/t39a and t39c were STRICT_NOTEQUAL with a `value` head on a
time literal. Example: `9200s` (uvm_phase.svh:1499:32, `UVM_DEFAULT_TIMEOUT`). Golden has
UINT:9200000000000 and ours had UINT:9200000000000000, a thousand times larger.

## The rule (Surelog 967a9234f, #4236)

v1.87 (§ srlgTimeLitVal, src/EmitHelpers.h) parsed the magnitude as an integer, so `1.5ns` was 1.
It multiplied that by a fixed table with the ns and us factors swapped (ns 1e6, us 1e3) and never
read the timescale. v1.88 computes:

- magnitude: the literal's own text with `_` removed, read as a double. The tree-shape listener
  keeps the spelling now, at third_party/Surelog/src/SourceCompile/SV3_1aTreeShapeListener.cpp:747-760.
  CompileExpression.cpp:781-813 applies NumUtils::parseDouble. An unknown unit is Picosecond
  (TimeInfo.cpp:30-44).
- fs = magnitude x unit (s 1e15, ms 1e12, us 1e9, ns 1e6, ps 1e3, fs 1). Then
  fs = round(fs / precision) x precision, and value = llround(fs / unit)
  (CompileExpression.cpp:814-830).
- unit and precision: `component->getDesignElement()->m_timeInfo` (CompileExpression.cpp:816-827).
  The default is 1ns/1ns when the component has no design element or its TimeInfo is None. A field
  still at 0 falls back: the unit to 1ns, the precision to the unit.

Which component has a design element: only CompileModule.cpp:126 calls `setDesignElement`, and it
looks the element up by `m_module->getName()`. So:

| scope of the literal | design element | unit used |
|---|---|---|
| top-level module, interface (also any function, task, initial or always inside it) | yes | the module's TimeInfo |
| package, program, class (even one inside a module), $unit function | no | 1ns/1ns |
| nested module (`work@top::inner` is not in the element map) | no | 1ns/1ns |
| generate block (if, for, case; named or not; its functions and initials) | no, it is a gen-scope component | 1ns/1ns |
| parameter override `child #(.P(5ns))` | compiled in the parent | the parent's |

The module's TimeInfo is the `timescale` in force at its line. CompilationUnit::getTimeInfo
(CompilationUnit.cpp:67-81) takes the last directive of the same file at or before that line.
CompilationUnit::setCurrentTimeInfo (:101-109) carries the last directive into the next file of
the unit; slang's `--single-unit` preprocessor state, which the harness passes, does the same.
The module's own `timeunit` / `timeprecision` declarations then override it field by field
(SV3_1aTreeShapeListener.cpp:680-688, 738-745, 780-818; `getTimeValue` atoi's the magnitude).
The `-timescale=` option is never applied: CheckCompile.cpp:80-90 only logs it, and a test run
with `-timescale=1ps/1ps` measured 5ns as 5.

## The laws

- **§ timeLitScaled505** (`R11U505_TIMELITFS_OFF`): `srlgTimeLitVal505` transcribes the arithmetic.
  With the switch set, the v1.87 table comes back.
- **§ timeLitModuleUnit505** (`R11U505_TIMELITUNIT_OFF`): `timeScopeAt505` builds an index once
  from every syntax tree. Each record is the extent of a design element:
  - Module and interface declarations at depth 0 are *scaled*. They carry the directive timescale
    from the tree's ParserMetadata, overridden by their TimeUnitsDeclaration members.
  - Program, package, class, nested module and if/loop/case generate constructs are *default*.

  A literal takes the innermost extent that holds it. Its location is first mapped to its
  expansion site (getFullyExpandedLoc, which handles a macro such as `` `DLY ``), then up its
  include chain. With the switch set, every literal takes 1ns/1ns.
- Sites: src/ExprEmit.cpp (emitExpr TimeLiteral), src/ParamEmit.cpp (§ timeLitParamUint, the
  parameter's value) and src/UhdmExporter.cpp (§ classPropTimeLitInit2). They all go through
  `timeLitVal505` in src/EmitHelpers.h. State is in src/law/LawState.h, section "pass 505".
- `R11U505_OFF`, or `R11U505_TIMELITFS_OFF`, gives databases byte-identical to the pristine
  binary on all 66 grid cases (md5).

## Grid (cases/; golden = Surelog v1.88 -parse -nobuiltin)

Each case has 15 literals: 1s 1ms 1us 1ns 1ps 1fs 7fs 1.5ns 2.1ms 1_000ns 1500ps 2500ps 0.5ns 9200s 3.3ps.
These are the values golden reads on a literal-by-literal dump scan (P cases, parameter carriers):

| lit | none | 100ps/10ps | 1ns/1ps | 1ps/1fs | 10us/1ns | tu100ps tp10ps | tu10ns | tp1ps | tu1ps/1fs | ts1ns/10ps+tu1us | ts1us/1ns+tp1ps | tu1s tp1ms | tu10ns tp10ns |
|---|---|---|---|---|---|---|---|---|---|---|---|---|---|
| 1ms | 1000000 | 10000000 | 1000000 | 1000000000 | 100 | 10000000 | 100000 | 1000000 | 1000000000 | 1000 | 1000 | 0 | 100000 |
| 1ns | 1 | 10 | 1 | 1000 | 0 | 10 | 0 | 1 | 1000 | 0 | 0 | 0 | 0 |
| 1.5ns | 2 | 15 | 2 | 1500 | 0 | 15 | 0 | 2 | 1500 | 0 | 0 | 0 | 0 |
| 2.1ms | 2100000 | 21000000 | 2100000 | 2100000000 | 210 | 21000000 | 210000 | 2100000 | 2100000000 | 2100 | 2100 | 0 | 210000 |
| 2500ps | 3 | 25 | 3 | 2500 | 0 | 25 | 0 | 3 | 2500 | 0 | 0 | 0 | 0 |
| 9200s | 9200000000000 | 92000000000000 | 9200000000000 | 9200000000000000 | 920000000 | 92000000000000 | 920000000000 | 9200000000000 | 9200000000000000 | 9200000000 | 9200000000 | 9200 | 920000000000 |

Scope rows (S, G, under `timescale 1ps/1fs` unless named): only the module (s07 function, s11 task,
g08 initial/always), the interface (s03) and the module's macro and include text (s13) read 1000 for
1ns. The package (s01 with its own `timeunit 1ps`, s02, s08), program (s04, g13 with its own
`timeunit 1ps`), class (s05 in a package, s06 and g14 in a module), $unit function (s09), generate
block (s10, g01-g04, g06, g07) and nested module (e05) all read 1. Parameter overrides take the
parent's unit (e01, e04, g11: `child #(.P(5ns))` from a 1ps parent reads 5000 in a 1ns child). Two
files, `timescale 1ps/1fs` in a.sv and no directive in b.sv, compiled as one unit: b's 5ns reads
5000 on both sides (measured by hand, strict equal).

Verdicts (scratch grid run, pristine -> pass):

| group | cases | pristine | this pass |
|---|---|---|---|
| M ($time comparisons, 14 timescale combinations) | 14 | STRICT_NOTEQUAL value | 14 EQUAL |
| S (scopes) | 12 | 10 STRICT_NOTEQUAL value, s09 NOT_EQUAL | 11 EQUAL, s09 residue |
| G (generate, task, program, class) | 14 | 4 STRICT_NOTEQUAL value, 10 NOT_EQUAL | 4 EQUAL, 10 residues |
| C (carriers under 100ps/10ps) | 6 | c03 STRICT_NOTEQUAL, c02 EQUAL, 4 NOT_EQUAL | c03 EQUAL, c02 control, 4 residues |
| E (elaboration) | 5 | NOT_EQUAL | residues |
| P (parameter carriers) | 15 | NOT_EQUAL | residues |

The 30 EQUAL cases moved to tests/probe/r11u505repro/cases/{M,S,G,C}/ with LAW files. On the gate
harness (check_probe.py --filter '^r11u505repro/'): pristine 30 STRICT_NOTEQUAL, this pass 30 EQUAL.
The 17 cases whose value depends on a unit other than 1ns, and the 10 abstention cases (package,
program, class, generate under a non-1ns timescale), carry both laws. M/m01, m03 and m08 test the
arithmetic alone (their unit is 1ns). With `R11U505_TIMELITUNIT_OFF`,
17 cases fall back to STRICT_NOTEQUAL value (M 11, C/c03, G/g08, S/s03, s07, s11, s13).

c02_delays (tools/probe) is a control. A procedural `#1.5ns` writes delay_control's VpiDelay
string, not a constant (CompileHelper.cpp:3228-3235), and it is EQUAL on both binaries.

## Residues (tools/probe/r11u505repro/cases; first divergence, golden vs ours)

Every residue's golden value equals our scaled value. The divergence is elsewhere:

- **P/* (13 m-cases), p14, p15, E/e02, e03, e05, G/g12**: the ELABORATED param_assign Rhs of a
  time-literal parameter goes through adjustSize with the parameter's typespec. Untyped/int:
  size 32, masked, decompile (`1s` under 100ps -> 1410065408). `logic [7:0]`: size 8. `time`
  and `longint`: size 64 with a decompile. The package top view and the module's imported copies
  get the same treatment. Ours keeps the raw size-64 constant with no decompile. This is the next
  time-literal law; not taken here.
- **C/c05_expr, G/g11**: the elaborated fold of `P + 1ns` is decompiled and kept at size 64.
- **C/c06_contassign**: `assign #5ns` writes a constant with decompile `#5` and UINT:5, the
  delay token, unscaled.
- **C/c01_vars, G/g15**: module variable initialisers (`time v = 1s;`, `real q = 2.5ns`) differ in
  the elaborated variable listing.
- **C/c04_localparam_real**: `localparam realtime` is a time_typespec in golden, a real_typespec in ours.
- **E/e01, e04**: the elaborated child's `time q = P` variable.
- **G/g01-g04, g07**: the generate scope's statements (named_begin).
- **G/g05**: bare `generate ... endgenerate` items. Golden has both 7 and 7000 for `7ns` (the region
  is compiled twice); this pass scales it as module text.
- **G/g09**: an interface `time v` is a logic_net in golden.
- **S/s09_cu_func_ts**: a $unit function's io_decl typedef.
- A `timeunit` written at $unit level after a module is applied by Surelog to that preceding
  module (m_currentElement). slang rejects it ("time scale declaration must come before all other
  items"), so it is not modelled.

## Predicted and measured movers

Predicted from the census: the 142 UVM rows with the 1499:32 / 174:43 head, sv-tests 5.8-time-literals,
BuildUVMPkg and InterfaceModPort (an interface with no timescale: 5ns -> 5), the probe cases a4_macro,
t39a and t39c (class properties: 1ns), and no other row. A time literal outside a top module or
interface already read 1ns in golden.

| stage | rows measured | pristine | this pass |
|---|---|---|---|
| sv-tests (--filter, 29 rows: 20 UVM chapter-16/18/generated + 7 others + 5.8 + 5.7.2) | 29 | 29 STRICT_NOTEQUAL value | 24 EQUAL; 4 STRICT_NOTEQUAL depth(1); 5.7.2 unchanged value(2) |
| Surelog suite (verify_golden --filter, both modes) | BuildUVMPkg x2, InterfaceModPort x2 | STRICT_NOTEQUAL value(5) / value(4) | 4 CMP_EQUAL, strict equal |
| probe (300 random + 38 with a time literal) | 338 | | 3 movers (a4_macro, t39a, t39c: STRICT_NOTEQUAL value -> EQUAL), 335 unchanged |
| grid | 66 | | above |

The movers are exactly the predicted ones. r11u190verify/cases/US/u04 and sv-tests 5.7.2-real-constants
stay STRICT_NOTEQUAL value(2/4). Their head is a REAL literal with separators: golden REAL:236.123763e-12
versus ours REAL:236.123_763_e-12, which is not a time literal. It is the next value head of those two rows.

## Where the UVM rows' head moves next

All 18 sv-tests `generated/uvm-examples` rows (measured: uvm_ef_vif_config_db, uvm_id_register,
uvm_priority_arbitration, uvm_use_models_bidir_item_done) move from value(5) to **depth(1)**:

    A: bit_var first  apb_agent_pkg::uvm_component::m_set_cl_verb::first  uvm_component.svh 3062:14
    B: assignment                                                          uvm_component.svh 3064:25

Golden lists the function local `bit first` (uvm_component.svh:3062) where ours goes straight to
the assignment. This is the function-local family of pass 502 (§ tfItemLocalDeclaredAsData502),
seen in a package compiled together with a user package. Every other UVM row measured (chapter-16,
chapter-18, uvm_classes_0..3, testbenches) is EQUAL. The prediction for the full 144 STRICT_NOTEQUAL
rows: 125 EQUAL, 18 uvm-examples rows depth(1), and 5.7.2 at value(2).
