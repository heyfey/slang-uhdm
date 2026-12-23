# v11u768repro: verifier of pass 768

Base: the local commit 5c40072467 (the pushed head 8af2698e1 plus passes 762
and 766 as verified); pins slang v12.2, Surelog and UHDM v1.96, uhdm2rtlil
v0.71.4. The implementer's patch, moved onto this base by the master, is
applied uncommitted; "base" below is base.bin (that commit's build),
"rebased" the moved patch's build, "verified" the build of the tree as
delivered (the implementer's four laws plus the fix below). Direction in every
table: golden / base / ours.

## Verdict per law

| Law | Verdict | What the verifier changed (for pass 769, which stands on it) |
|---|---|---|
| § qualEnumFoldOutsideModule768 | ACCEPT-WITH-FIX | The fold itself is unchanged; where it folds outside a module it now sets a flag the fix below reads. Every held-out scope and value form converts (table V, E). |
| § qualEnumFoldConsumerParent768 | ACCEPT-WITH-FIX | The list is unchanged and right where it reaches; it was NARROWER than golden. Outside a module, the fold carried the module arm's "an operation takes the constant" rule and the list's "no consumer, no parent", which golden contradicts at a dozen positions: q01's two parentless constants, 84 cells per view of grids V and E (a key neither golden nor the base has), 44 of grid W and 29 of grid X (parse view); 0 on the verified binary. Fixed by § qualFoldConsumerParent768v. |
| § unitHoistBindsRefRhs768 | ACCEPT | Held-out pairs: a `$unit` wildcard import against a module-header import and against a named import; chains of two and three hops, two packages, an enum-valued chain and a localparam chain convert (table U). No change. |
| § impNetClsScopedTdUnsupported768 | ACCEPT | The placeholder's count, name, span (`C::`) and parent match golden in every cell where golden writes one (table H: six typedef kinds and six importer forms); it abstains where golden names it otherwise. No change. |

## The verifier's fix

### § qualFoldConsumerParent768v (src/ExprEmit.cpp, src/StmtEmit.cpp, src/law/LawState.h; `R11V768_FOLDPARENT_OFF`, all under `R11V768_OFF`)

Break (the master's q01, item 2): `a[p::GREEN] = ...` and
`return a[p::RED] + ...` in a `$unit` class method. Golden parents the folded
constant at the `bit_select`. The base keeps a `ref_obj` there. The rebased
binary writes the constant without a parent: a reached key
(`constant '' 39:7 ^-`) that neither golden nor the base has. The held-out
grid shows this is a rule, not one position. Surelog's package-scope arm
returns the constant without a parent, and each consumer decides whether to
adopt it. Golden's answer is the same in a module and in every scope the law
opens (grids V, W and X, cells `m_*` against `u_*`, `c_*`, `i_*`):

| Position of the folded `p::NAME` | golden parent | rebased | verified |
|---|---|---|---|
| index of a bit_select (`a[X]`, `aa[X]`, `q[X]`, `v[X]`, inside `$display`, in a continuous assignment) | bit_select | none | bit_select |
| index of a var_select (`m[X][Y]`) | var_select | none | var_select |
| condition of `if`, `if`/`else`, `else if`, `unique if` | if_stmt / if_else | none | the same |
| condition of an immediate assert, assume, cover | immediate_assert / assume / cover | none | the same |
| right side of a for statement's init assignment (declared or outside variable) | assignment | none | assignment |
| initializer of an interface variable (enum, int, logic, bit, byte) | the variable | none | the variable |
| operand of a unary operator (`-`, `+`, `!`, `~`, `&`, `|`, `^`, `~&`, `~|`, `~^`) | none | operation | none |
| element of a concatenation, count or element of a replication | none | operation | none |
| member or range bound of an `inside` set | none | operation | none |
| operand of a binary operator, ternary (all three), cast, left operand of `inside` | operation | operation | operation |
| procedural assignment right side, return, while / do-while / repeat / wait condition, for step, part select bounds, assignment pattern, function local initializer, case-inside item | none | none | none |
| call argument (5 kinds), case item, continuous assignment right side (law 2), case expression | the consumer | the consumer | the consumer |

The fix applies only where law 1 folds outside a module (the flag).
- Under an operation whose operator is unary, a concatenation, a replication,
  an `inside` set, or the list operation of an `inside` range, the constant
  is unparented.
- At a bit_select, var_select, immediate assert, assume or cover, a variable,
  or a for statement's init assignment, it is parented at the consumer.
- A constant still left without a parent is recorded; the if and if-else
  sites of StmtEmit.cpp parent it at the statement, as Surelog's
  `compileConditionalStmt` does for a parentless condition (the site of
  § randWithCallParentByConsumer288).

The module keeps the base's parents, which golden contradicts at the same
positions. That is a residue of the base's module arm, invisible to both
comparators' defaults, and pairs `V/m_*` show it.

Pairs (one property each): tests/probe/v11u768repro/cases/F, in CLAUSES.
On the verified binary all 27 cases read STRICT_EQUAL in both views, with
`--parent 3` against golden 0.

## The master's items (golden / base / patched)

### 1. The merge

- **The merged code.** § stmtCallArgTree762v (src/ExprEmit.cpp, the
  argument-tree walk of `stmtCallArgEarlyBound762`) decides whether an
  IDENTIFIER in a user call statement's argument tree binds early to the
  formal. Laws 1 and 2 act on a SCOPED name (`pkg::NAME`, the
  package-scope fold). The two predicates never read the same expression,
  and the merge is textual (separate hunks).
- **Cells mixing both.** Held-out cells X `ut_callstmt_formal`,
  `ct_callstmt_formal` and `*_callfunc_formal` hold a call statement with
  both a formal and a folded constant (`r.say(p::GREEN, n)`), and
  `*_voidcall` a `void'` call. Every one reads STRICT_EQUAL on the verified
  binary in the parse view, and the formal keeps golden's binding. In the
  elaborated view the `$unit` class method cells read `fullname` (the base's
  elaborated `$unit` class residue); the rest read STRICT_EQUAL.
- **The UVM table (156 rows).** It is below, on base.bin, rebased.bin and the
  verified binary. Base and rebased reproduce the implementer's base column
  and final column row for row.
- **Switch-off.** `R11U768_OFF=1` gives base.bin's bytes, and
  `R11V768_OFF=1` gives rebased.bin's bytes. Counts are under "Switch-off
  identity".
- **The 84 equal cases** read STRICT_EQUAL on rebased.bin and on the
  verified binary in both views.

The UVM rows of sv-tests (156, the implementer's list; builtin, parse view,
`--single-unit`), first divergence. Our binary ran on each row's own command
line against the cached golden; no Surelog run.

| First divergence | base.bin | rebased.bin | verified |
|---|---|---|---|
| `constant` 134:60 (`uvm_pkg::UVM_INFO`, cause 1) | 115 | 0 | 0 |
| `class_typespec (uvm_resource)` 53:3-53:32 (cause 5, pass 769) | 0 | 115 | 115 |
| CMP_EQUAL, STRICT_NOTEQUAL `file` | 2 | 10 | 10 |
| `class_typespec (uvm_resource)` 53:3-53:15 | 10 | 10 | 10 |
| `parameter UVM_ALL_ON` 288:28 (cause 3) | 8 | 0 | 0 |
| `ref_typespec work@packet_out` / `packet_in` | 5 / 3 | 5 / 3 | 5 / 3 |
| `decompile:` | 3 | 3 | 3 |
| a user package (bidirect_bus_pkg 3, apb_slave_agent_pkg 2, apb_agent_pkg, messaging_pkg, seq_arb_priorities_pkg, adpcm_pkg) and `package uvm_pkg` | 9 + 1 | 9 + 1 | 9 + 1 |

- The verified binary writes rebased.bin's bytes on all 156 rows: the fix
  never fires in them.
- The ten CMP_EQUAL rows are the eight generated uvm_classes_2 rows (this
  pass) and uvm-examples apb_protocol_monitor and uvm/uvm_files (the base's).
- Each switch alone, on 9 rows covering every head (3 of cause 1, 2
  uvm_classes_2 rows, one each of 53:3-53:15, a user package, packet_out,
  decompile):
  - `R11U768_OFF=1`: base.bin's bytes on all 9.
  - `R11U768_QUALENUMFOLD_OFF`: `constant 134:60` comes back on the three.
    The uvm_classes_2 rows stay STRICT_NOTEQUAL `file`, because law 3 alone
    converts them.
  - `R11U768_QUALENUMPAR_OFF`: no comparator head moves (the law writes
    parents only).
  - `R11U768_UNITHOISTREF_OFF`: `parameter UVM_ALL_ON` comes back on five.
  - `R11U768_IMPNETCLSTD_OFF`: `unsupported_typespec
    (uvm_resource_types::rsrc_q_t)` 1694:3 comes back on the three.

### 2. § qualEnumFoldOutsideModule768 and § qualEnumFoldConsumerParent768

- **q01**, from the master's run (rebased against base):
  - Golden 0 / base 0 / rebased 1 each of `constant 39:7 ^-` and
    `constant 40:14 ^-`.
  - Verified: both `^bit_select 'a'`, golden's. No key is above golden's
    and the base's count in either view.
  - Reached keys beyond golden: base 20, rebased 6, verified 4 (parse
    view). The four are `ref_obj 'LOW' 34:19`, the property initializer
    (the implementer's residue b15), and `enum_typespec` copies of another
    cause.
- **Positions.** Grid V is 36 positions by 13 scopes (`$unit` function,
  `$unit` task, `$unit` class in body, out of body and parameterized, a
  class in a module, a module function, an interface process, function and
  task, a program, a package function, the module). Grid W adds 55 operator
  and select forms in a module, a `$unit` function and a `$unit` class.
  Grid X adds 58 consumer and scope cells. The table above holds golden's
  answer for each position.
- **Scopes.**
  - Every `$unit` and interface scope folds and converts (strict equal) in
    both views.
  - The program's initial block keeps base bytes (the implementer's
    abstention; 14 cells CMP_FAIL on both binaries, byte-identical).
  - A package function keeps base bytes (a walk that reaches a package
    abstains: 34 cells byte-identical, the pair is V/pk_* against V/u_*).
  - A class in a module and a module function are the module arm (base
    bytes, equal).
  - Elaborated `$unit` class cells read `fullname` on both binaries (the
    base's).
- **The constant (grid E).** Six enum forms × three scopes × eight
  positions:
  - `int` with explicit values, `bit [1:0]` implicit, `logic [3:0]` hex,
    `bit [1:0]` binary, no base type implicit, explicit unsized decimal,
    `logic [2:0]` sized decimal.
  - Every cell converts with golden's value, radix, size and decompile. The
    radix and decompile laws of the module arm (411, 30) carry over.
  - The parent fix moves the bit-select and concatenation cells to golden's
    parent.
- **A package parameter `p::P`** in the same positions (grid PP): laws 1 and
  2 never touch it (base bytes). The only DIFF cells also hold a
  `p::RED` (a concatenation). Pass 764's value-form laws hold the parameter.
- **The property initializer** `p::verb_t lim = p::LOW;` in a `$unit` class:
  golden folds to `UINT:100`, ours keeps the `ref_obj` (residue b15, the
  implementer's).

### 3. § unitHoistBindsRefRhs768

Grid U has 87 cells: hops 1, 2 and 3; typed and untyped parameters; six
import forms (`$unit` wildcard, `$unit` named, two packages, none, module
header, module body); the chained parameter read and not read; Rhs an
operation, a bit select, a part select, a function call or a parenthesized
reference; a localparam chain; an enum chain; an instance override.

- **Converts in the parse view** (base CMP_FAIL → STRICT_EQUAL): typed
  chains of two and three hops with a `$unit` wildcard import (read or not),
  the same with two packages, the localparam chain and the enum chain. The
  design-level copy's reference binds golden's `parameter` where the base
  bound the Rhs `ref_obj`.
- **The elaborated view** is equal on both binaries.
- **Abstains with base bytes, equal on both:** a module-header or module-body
  import and a `$unit` named import (`import p::DEF;`). These are pairs
  against the wildcard import, so the clause "a `$unit` wildcard import" is
  measured.
- **One hop** is law 146's (a constant Rhs), equal on both.
- **Untyped chains** are CMP_FAIL on both binaries at another cause (the
  base's).
  - Untyped `$unit` wildcard and two-package chains of two and three hops
    move nearer: 2 to 4 dump lines fewer against golden, no new key.
  - With no import at all they are byte-identical.
- **Rhs a bit select, a part select or a function call:** CMP_FAIL on both,
  byte-identical (law 146's kinds; the law does not reach them, and neither
  did the base).
- **The instance override** `leaf #(.F(ALL))` moves nearer (2 lines) and
  stays CMP_FAIL at another cause.
- **The master's q02:** CMP_FAIL → STRICT_EQUAL (parse), equal on both
  (elaborated).
- **The `--parent 3` rise in U/u07** (2 → 36) is the comparator reaching
  objects after the binding converts (STRICT_NOTEQUAL `actual` →
  STRICT_EQUAL). The base and verified databases hold identical object keys,
  parents included.

### 4. § impNetClsScopedTdUnsupported768 (no equal case: object keys)

Grid H has 59 cells: six typedef kinds (specialization, `int unsigned`,
`logic [3:0]`, enum, packed struct, plain class) × six places of the declaration
(constructor out of body, constructor in body, function out of body, task out of
body, a constructor formal, a class property) under a module import, plus the
specialization and the vector under a `$unit` import, an interface, two
modules, a program and a package as importer, the classes in `$unit`, two
locals in one constructor, a parameterized class scope, a package-qualified
scope.

- **Count and key match golden** in every cell where golden writes a
  placeholder (25 cells per view). It is one per importer per
  constructor-local net copy (two modules: 2; two locals of `C::` in one
  constructor: 3 counting a repeat), named `C::td`, spanned over `C::`
  (18:5-18:9), parentless. Base 0.
- **Golden writes no placeholder** for a function or task local, an in-body
  constructor local, a property, or the classes in `$unit`. Ours writes none
  there either.
- **The vector typedef cells** flag one more golden object missing. That is a
  count coincidence: the law removes the base's own `logic_typespec 'nib_t'`
  copy on the net, where golden writes the placeholder. The "missing"
  constants belong to golden's per-variable `logic_typespec ''` ranges, which
  neither binary writes.
- **A constructor formal typed `C::td`:** golden 0, base 3, verified 3 (the
  law does not act; another law's surplus, base bytes).
- **Abstentions (residues):**
  - Parameterized scope `rt#(2)::q_t`: golden 1, ours keeps the base's 3.
  - `up::rt::q_t`: golden names it `up::q_t` spanned 18:5-18:13, ours 0
    (the implementer's h06, held out).
- **q03:** golden 2 / base 0 / verified 2 of each of `rt::q_t` and
  `rt::cnt_t`. None for `run()`'s locals, as golden.

### 5. Slips

- **a13 and a14** (tests/probe/r11u768repro/cases/A) are legal and read
  STRICT_EQUAL in both views. They differ in the one argument
  (`r.t(p::SEV_WARN)` against `r.t(SEV_WARN)`). Their LAW files name law 1
  (both) and law 2 (a13). No defect left by the script.
- **The 13 predicted probe conversions** read STRICT_EQUAL on base and
  patched in both views. With `--parent 3` against golden they go from 1–4
  parent differences on the base to 0, which the gate's comparator does not
  read. What moved is law 2 parenting the folded constant at its consumer:
  - the `cont_assign`: r11u303repro EP/e03_plain, r11u271repro
    N/n12_mod_two_inst_enum and N/n13_gen_enum, v11u303repro VE/ve04_nda,
    ve09_nested and ve10_gencase;
  - the `func_call`: r11u146repro fa/f5, r11u153verify fa/g11_alias_then_enum,
    v11u176repro PQ/q09_qual_prog, r11u492repro Q/q10_enum_td, v11u300repro
    VB/vb22_enum_formal;
  - the `case_item`: r11u542repro P/p3_modfn_case, v11u176repro
    PQ/q04_rtl_qual_enum_case.

### 6. `--parent 3` on cells uhdm-cmp reads equal on the base

The whole verifier grid plus the implementer's cells and the 13: 980 cells
per view.
- Parse view: 328 such cells, total parent differences against golden
  1015 → 904. One cell rises (U/u07, item 3: no parent moved).
- Elaborated view: 344 cells, 1455 → 1306, none rises.

### 7. The next cause (pass 769's)

X/x01 is byte-identical with `R11U768_OFF=1`. No law of this pass writes the
swapped `class_typespec` objects: law 4 reads only a written `C::td` name,
and x01's local is a specialization `q#(T)`.

### 8. The gate: below.

## Switch-off identity

On every cell of the verifier's grid, the implementer's 110 cells and the 13
of item 5, in both views:
- `R11U768_OFF=1` alone: 960 of 960 legal cells per view give base.bin's
  bytes. My fix is inert without law 1's flag.
- `R11V768_OFF=1`: 960 of 960 give rebased.bin's bytes (928 against the
  grids' rebased runs, 32 run directly).
- The 20 illegal generator cells exit with slang's error on all binaries.

The UVM spread is above. The neighbouring passes' probe cases (r11u762repro,
v11u762repro, r11u763repro, v11u763repro, r11u764repro, v11u764repro,
r11u765repro, v11u765repro, r11u766repro, v11u766repro: 535 cases) are
byte-identical between base.bin and the verified binary in both views.

## Residues

1. The module's fold keeps the base's parents (golden parents the index at
   the bit_select, an if condition at the if, and so on, and leaves unary,
   concatenation and `inside` operands parentless). Neither comparator's
   default reads it. Case tools/probe/v11u768repro/cases/F/f30_mod_bsel_index.
2. The implementer's: b15 (property initializer), b05 / prg_c07 (program),
   d08 / d09 (interface generate, second instance), a19, U u01–u04 / u06 /
   u09 / u10 (typespec parent), H (task_func listing), X/x01 (next cause).
3. Law 4: the parameterized class scope and the package-qualified scope
   (tools/probe/v11u768repro/cases/H). The other H cells under that
   directory record the importer forms (CMP_FAIL at the package's task_func
   listing first).

No Surelog error or crash on any cell; no Surelog bug recorded. Our binary
exits 0 on every legal cell in both views. Illegal sources of the generator
(an int assigned to an enum, a task called from a function, `new` without
its required argument) exit with slang's error on both binaries and are not
evidence.

## Prediction of the gate's movers (written before the gate)

The committed baselines are the pushed head's (8af2698e1), so the base's
movers (passes 762 and 766) show in this gate too; base.bin separates them.

- **probe:**
  - regressions=0.
  - Fresh rows: this pass's 84 (r11u768repro) and 34 (v11u768repro: 27 F
    and 7 U), plus the base's cases of r11u762repro (67), v11u762repro (118),
    r11u766repro (33) and v11u766repro (60).
  - Conversions and changes: the base's six (23 e05, 433 gc10, v158 g01,
    v193 pm01, v215 p07, v257 vg07) and four concatenation-target cells of
    pass 766. None of this pass: its probe moves are parents (the 13 of
    item 5), which the gate's comparator does not read.
- **surelog:** regressions=0. BuildUVMPkg both modes CMP_NOTEQUAL to
  STRICT_NOTEQUAL is the base's. SimpleUVM, SeqDriver, MiniAmiq and ApbSlave
  (both modes) and Scoreboard (default) stay STRICT_EQUAL with base bytes.
  No other row.
- **uhdm2rtlil:** regressions=0. ibex_top and ibex_top_tracing, both modes,
  converting, are the base's (pass 766). No row of this pass: the laws act
  in `$unit` code, interfaces and importing modules of packages with class
  typedefs. This stage was not run by the implementer; a mover here would be
  an interface row with a `pkg::NAME` enum read.
- **svtests:** regressions=0. Ten rows DIFFERENT to STRICT_NOTEQUAL: the
  eight generated uvm_classes_2 rows (agent, component, driver, env, monitor,
  scoreboard, sequencer, test) are this pass's; uvm-examples
  apb_protocol_monitor and uvm_files are the base's. No other row.

## Gate

`tests/sweep.sh --corpus "probe surelog uhdm2rtlil svtests"` on the frozen
verified binary, after the law index (`law index current`). Exit status 0.

| Stage | Line | Movers |
|---|---|---|
| probe | `regressions=0 conversions=6 changes=4 only-fresh=396 only-committed=0` | The base's six conversions (r11u23repro e05, r11u433repro gc10, r11v158repro g01, v11u193repro pm01, v11u215repro p07, v11u257repro vg07) and four concatenation-target changes (r11u173verify g03, r11u264repro n22, v11u255repro ve06, v11u303repro ve27). Fresh: 84 + 34 of this pass, 278 of passes 762 and 766. |
| surelog | `regressions=0 conversions=0 changes=2 only-fresh=0 only-committed=0` | BuildUVMPkg default and testflags CMP_NOTEQUAL to STRICT_NOTEQUAL `file` (the base's). |
| uhdm2rtlil | `regressions=0 conversions=4 changes=0 only-fresh=0 only-committed=0` | ibex_top both modes to CMP_EQUAL, ibex_top_tracing both modes to CMP_EQUAL (the base's, pass 766). |
| svtests | `regressions=0 conversions=10 changes=0` | DIFFERENT to STRICT_NOTEQUAL: the eight generated uvm_classes_2 rows (this pass) and uvm-examples apb_protocol_monitor and uvm/uvm_files (the base's). Totals: EQUAL=1796, STRICT_NOTEQUAL=10, DIFFERENT=153, TIMEOUT=1. |

Every mover is one the prediction names; nothing else moved.

## Content scan

`scripts/content_scan.sh` of the gate against the control sweep of the base
(passes 762 and 766 on 8af2698e1), with the campaign's strict comparator.
It reports 60435 pairs with different bytes: 60161 STRICT_EQUAL, 2
RAW_STRICT_EQUAL, 118 ONLY_SWEEP, 136 NOT_EQUAL and 18 STRICT_NOTEQUAL
`type`. 272 rows have moved content, so the exit status is 1.

- **ONLY_SWEEP (118):** the cases of this pass (84 of r11u768repro, 34 of
  v11u768repro).
- **RAW_STRICT_EQUAL (2):** the probe case r11u123canon t07 and sv-tests
  tnoc. These are the large pairs read by the raw walk, and both are known
  noise.
- **NOT_EQUAL (136) and STRICT_NOTEQUAL (18):** 154 rows, every one a UVM
  row of the table above. They are exactly the 156 rows less
  apb_protocol_monitor and uvm_files, whose base bytes are already the
  control's. No row outside the UVM list moved.
  - 123 of them are rows whose first divergence moved: cause 1, cause 3
    and the uvm_classes_2 rows.
  - The other 31 keep their head and differ after it, inside uvm_pkg: the
    ten 53:3-53:15 rows, three decompile, ten package and eight packet
    heads. All 18 STRICT_NOTEQUAL rows are among these 31.
  - On all 154 the verified binary writes rebased.bin's bytes, so these are
    the implementer's laws in uvm_pkg. My fix writes none of them.

## Landing check (master, land-change 1a)

The verified patch was moved onto the head that holds pass 767
(landed after the verifier's base was made): no conflict, the line
counts of the five sources equal the patch's and each source's
change equals the verifier's tree line for line. On the landing
binary, against the landing binary of the head, both modes, every
run of our binary exits 0 and no Surelog log of a cell holds an
error:

- The 118 equal cases of this pass (implementer's 84, verifier's
  34): the landing binary gives the verified binary's bytes on
  every one and all read STRICT_EQUAL in both modes.
- Three held-out cells of the master, `landing/z01` to `z03`. z02
  (a `$unit` import of parameters chained by reference: three
  typed hops, an untyped one, an expression, a localparam, two
  instances overriding by chained names) reads STRICT_EQUAL in the
  parse view (uhdm-cmp failed on the head) and stays STRICT_EQUAL
  elaborated. z01 (scoped enum constants in `$unit` subroutines, a
  `$unit` class and an interface, among them two array indexes)
  stays not equal and moves nearer golden (order-free distance 182
  to 60 in the parse view, 232 to 90 elaborated); the two
  parentless index constants the delivered pass wrote above golden
  are gone with the verifier's law. z03 (locals typed through a
  class scope, copied into an importing module and an importing
  interface) moves nearer (50 to 34, 76 to 60). No cell holds a key
  above golden's and the control's count, none loses a golden
  object.
- 62 further held-out cells of passes 745 to 767 and seven pair
  cells of pass 750: two not-equal cells move nearer golden (class
  code reading imported variables typed by class typedefs, 531 to
  516 and 608 to 593; importers of a package with constructor
  locals typed by class typedefs, 131 to 123 and 177 to 169),
  nothing above, nothing lost; the others give the control's bytes
  in both modes.

### The landing gate

Full gate on the landing binary: exit 0, `regressions=0` on all
five stages. sv-tests: the eight uvm_classes_2 rows move from
DIFFERENT to STRICT_NOTEQUAL `differ:file(2)` (they pass uhdm-cmp;
recorded in the baseline as the open rows they are). The 118 new
probe cases read EQUAL; no other probe row and no suite row changes
its status. The sv-tests tnoc row read TIMEOUT beside three builds;
run alone on the same binary it takes 57 s and writes a database of
the control's size, so its baseline row stays. Content scan against the
control sweep of the head, rows outside the new cases: 154 UVM rows
of sv-tests move (123 leave their first divergence, 31 keep it and
differ behind it, as the verifier read them); 38 equal probe cases
of older passes (scoped enum constants in an interface or a `$unit`
scope, passes 88 to 542) differ from the control only in fields the
comparators do not read: 32 gain golden's parent on the folded
constant or move nearer golden by dump lines (the count of parent
records that differ from golden falls in 31 and is unchanged in
one, none rises), six differ in ids only; seven sv-tests rows differ
in one byte, a digit of the sweep's work directory in a stored path.
No equal row's content moved away from golden.
