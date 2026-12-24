# Pass 824, verifier (v11u824repro)

Verifier of pass 824 (r11u824repro). Base: a95dd88bc6 (the implementer wrote
the pass on d1744b020b; the master moved it over pass 820 with `git apply -3`).
Pins: slang v12.3, Surelog and UHDM v2.3, uhdm2rtlil v0.71.5.

## Verdict

| law | verdict |
|---|---|
| § defaultInstIfaceBound824 (`R11U824_DEFIFACEBIND_OFF`) | ACCEPT |
| § defaultInstIfaceRootParent824 (`R11U824_DEFINSTPARENT_OFF`) | ACCEPT |
| § defaultInstRoadsRootParent824v (`R11V824_ROADPARENT_OFF`, the verifier's) | new: four more roads of the same crash, found by the grid |

Overall: ACCEPT-WITH-FIX. The implementer's laws hold on every cell of the
grid below. The family was larger than the cases: four more roads that
build an instance slang leaves in no scope, and then read it, still died on
the rebased binary (eight cells in both views, exit 139). The fix parents
those instances at the root before the first read, at the place each one
is created. After the fix no cell of the grid dies.

## 1. The merge (items 1 and 2 of the brief)

The rebased binary is the tree's build (md5 equal). It gives the
implementer's final binary's bytes on all 21 of the pass's cells
(B, P, R, T and the 8 own cases), in both views. The two cells that are
refused (p03 exit 4, t02 exit 3) are refused by both binaries.

On the base: 15 of the 21 cells die in both views (exit 139, or exit 3
for t02, which is rejected unless `--top` is given). On the rebased
binary none dies. The only refusal is p03_nestname, exit 4 (an
unsupported Invalid expression; the database is still written, and its keys
are p03_nestname_noread's on the base: 0 objects above that).

Switch-off identity, both views:
- With `R11U824_OFF=1`: the base's bytes on every cell that does not die on
  the base, and the base's death on every cell that does. That is 2699 cells:
  the grid, the attack cells, the pass's cells, and the neighbour directories
  below. Result: 4694 views SAME, 558 SAME DEATH, 146 rejected on both.
- With one switch of the implementer's set: the other law's cells live and
  the switched law's cells die as on the base.
- With `R11V824_ROADPARENT_OFF=1`: the rebased binary's bytes on every cell
  of the grid, the attack cells and this pass's cases (1724 views SAME), and
  the rebased binary's death on the eight crash cells of the fix.

## 2. The grid (item a)

Generator: `gen_grid.py <out dir>`, 762 cells. Each cell holds an interface
`ifc #(W, N)` with a typedef, a modport `mon` and the definition `D`.
- Axes:
  - context: instantiated only under `if (0)` (`*if0`), or never instantiated
    (`*never`). Set C adds: only inside a never-instantiated definition with
    an interface port, inside one without, and only by a `bind`.
  - kind: module, interface (with an interface port), program.
  - port: modport, plain, array of interfaces, generic `interface`, generic
    `interface.mon`, nested interface, two ports of two interfaces, non-ANSI
    `ifc.mon m;`, non-ANSI `ifc m;`.
  - parameters: none, undefaulted value, undefaulted type, undefaulted
    unpacked array, defaulted, `W2 = $bits(m.d)` (slang rejects it).
  - reader: none, continuous assignment, `always_comb`, `always_ff` on the
    port's clock, generate-if on `m.W`, generate-for bounded by `m.N`, a port
    type `[$bits(m.d)-1:0]`, a variable type, a function body, a submodule
    passing the port on, a concurrent assertion, `typedef m.t`, a two-level
    `m.s.q`, a localparam `= m.W`, a modport expression.
  - the interface overridden `#(.W(8))` at the one instance (set E).
- Runs: each cell in both views. Each is run without flags, with
  `--single-unit`, with `--top top`, and with both.
- Attack cells under `cases/` and in the scratch grid: R (the root parent),
  S (the syntax test), T/F/U (the roads the pass did not drive), N (sources
  of older causes), and the master's y01/y02.

| | cells x views | runs per binary | base dies | rebased dies | verified dies |
|---|---|---|---|---|---|
| grid (762 cells) | 1524 | 6096 | 424 views | 0 | 0 |
| grid + attack + pass cells (836) | 1672 | 6612 | 500 views | 16 views (8 cells, below) | 0 |

slang refuses 306 compared views (exit 3: a top-level module with an
unconnected interface port, or `$bits(m.d)` in a parameter default).
Surelog errors on 108 views (the generic-port and `$bits`-in-parameter
cells). Neither is counted as evidence.

Verdict against golden on the cells where the base dies and the pass lives
(compared view): 140 EQUAL, 4 STRICT_NOTEQUAL, 292 not equal. Where the base
lives, the pass's bytes are the base's in every cell (0 DIFF of 1218 views).
The not-equal cells are not equal for older causes:
- golden makes a never-instantiated module with an undefaulted parameter a
  TOP; slang has no default to elaborate it with
  (cases/N/n01_assert_noiface, base alive, same shape);
- the generic port;
- the nested interface;
- the unpacked-array abstention b05.

Objects the pass lists above golden on the cells where the base died: 260,
by signature (type, name, parent). Each signature but one is one the base
writes above golden on a cell where it lives. The exception is P/p01's
folded constants, the implementer's named residue. Named sources:
- `ref_obj 'i' ^hier_path 'm.d[i]'`: C/bind_genfor_none (scratch grid);
- `logic_typespec 't' ^interface_inst`: Aif0/tdef_utype;
- `assert_stmt ^module_inst ''`: cases/N/n01_assert_noiface (golden puts
  it under the top instance only);
- `fullname m[0].W`, the four STRICT_NOTEQUAL arr_genif cells:
  cases/N/n02_arr_genif_inst, an instantiated definition, where the base
  writes the same.

## 3. The root parent and the syntax test (items b, c)

- R cells (all STRICT_EQUAL on the verified binary; the base dies on every
  one):
  - an upward reference `top.x` from the definition;
  - `$root.top.x`;
  - `top.i.v`;
  - the definition's own name in a reference `D.m.v`;
  - a definition named like an instance of the top (`u`);
  - a definition named like the top's interface instance (`i`), with `top2`
    reading `top.i.v`;
  - two tops.

  Golden's bytes are ours. The definition is listed once and never as a top.
- R7 (a submodule of the definition reads `top.x`): the same bytes on base
  and pass (not equal, older).
- S cells:
  - s2: the interface declared after the module. EQUAL.
  - s3: the interface in an included file. EQUAL.
  - s5: a macro gives the port. EQUAL.
  - s6: the port's modport is named `logic_t`. EQUAL.
  - s4 and s8: a package-scoped type `p::ifc`. The same bytes as the base,
    EQUAL.
  - n04, n05, s9: the syntax test can say "interface" where slang's port
    list says "variable":
    - n04: a type parameter named `ifc`;
    - n05: `import p::*` of a typedef `ifc`;
    - s9: a body typedef `ifc`.

    Bytes identical to the base in each: a parent given to an instance
    that needs none changes nothing written.
- Neighbour directories (tests/probe and tools/probe of passes 404, 440,
  444, 448, 527, 532, 536, 564, 696, 754, 105, 101, 99, 103, 402 and 606,
  r and v; 1819 cases, both views, `--single-unit`, the case's TOP or ARGS):
  - base against verified: 3498 views SAME, 0 DIFF, 0 deaths;
  - 70 cases refused without a top; with the top inferred, 102 more views
    are SAME and 38 are rejected on both.

## 4. What the fix found (item a, the roads not driven)

Every cell below died on the base AND on the rebased binary, with exit 139
(SIGSEGV) in `InstanceSymbol::resolvePortConnections` <- `getPortConnection`
<- `InterfacePortSymbol::getConnection` <- `lookupDownward`.

| cell | road | the read | the last frames of ours |
|---|---|---|---|
| X/x01_nest_porttype | pass 101, nested module, port list asked | `output logic [$bits(m.d)-1:0] q` | PortSymbol::getType <- finishElaboration <- Scope::elaborate <- exportDesign |
| X/x02_nest_genif | the same | `if ($bits(m.d) > 2)` | GenerateBlockSymbol::fromSyntax <- Scope::elaborate <- exportDesign |
| X/x03_iface_nonansi_porttype | pass 536, NON-ANSI interface, port list asked before the parent | `output logic [$bits(x.d)-1:0] q` | PortSymbol::getType <- Scope::elaborate <- exportDesign |
| X/x04_notop_recursive | no top, createInvalid | port types through the port | PortSymbol::getType <- exportDesign lambda #3 |
| X/x05..x08 | TypeEmit port-bound fold, interface default instance | `localparam int L = $bits(x.d)` read as `[m.L-1:0]` (generate block, `.*`, array element, parameter form) | ModportSymbol::fromSyntax <- Scope::find <- makeTypespec <- emitInstance |

Fix: § defaultInstRoadsRootParent824v (`R11V824_ROADPARENT_OFF`, also
dropped by `R11U824_OFF` / `R11V824_OFF`). One helper,
`rootParentDefault824v` (src/ModuleEmit.cpp). It parents the instance at the
root, where each of the four roads creates it, when the definition's syntax
declares an interface port (`defHasIfacePortSyntax824`): the shape the
implementer's law B gives its three roads. No guard at the dereference;
nothing in third_party.

| cell | base | rebased | verified | keys against golden |
|---|---|---|---|---|
| x01, x02 | 139 | 139 | 0 | 0 objects above golden (twins x01v, x02v: 0) |
| x03 | 139 | 139 | 4 (refusal) | the keys x03n writes on the base (port 'x' and its low-conn, above golden on both) |
| x04 | 139 (su) | 139 | 0 | 0 above golden (twin x04v: 0) |
| x05..x08 | 139 | 139 | 0 | 2 (x05, x06, x08) / 7 (x07) keys above the twin's: residue below |

Residue x05..x08: golden keeps all three port bounds `m.L-1` unfolded when the
interface's localparam reads through its interface port. On the literal twin
x05v and on the `$bits(logic [3:0])` twin x05w, golden folds two of them.
Ours folds two as on the twins, the base's fold. The keys above golden are
the folded constant and its ref_typespec at the bound, and the constant of
the param_assign that golden leaves without a parent. They are not an object
of a new kind. A trial that made the fold abstain when the default instance
is parented changed no byte (the default instance's value is an integer even
unconnected), so it was withdrawn.

## 5. The rows (item e)

Testflags mode, the row's command from cmds.txt, run from the test's
directory, three runs each:
- verified binary: exit 0, the same md5 every time;
- rebased binary: the same bytes;
- base: exit 139.

| row | golden | ours | only golden | only ours | first difference |
|---|---|---|---|---|---|
| rp32_r5p_degu_soc_top | 84160 | 62043 | 24070 | 1953 | `tcb_lite_pkg` 71:14 operation (golden) / ref_obj (ours) |
| rp32_r5p_mouse_soc_top | 24484 | 19642 | 5939 | 1097 | the same |
| rp32_soc_vfriendly | 84144 | 61658 | 23863 | 1377 | the same |

r01 on the base: the same first difference (golden `operation` at 11:37,
the base `ref_obj p::HSK_DEF`).

The `import_typespec 'tcb_lite_pkg'` of the newly listed
`tcb_lite_lib_error` is the shape the base writes for every listed
definition: 8 under definition views and one per instance; golden writes
none of them.

## 6. The master's y01, y02 (item 6)

| cell | base | verified | golden / ours objects | keys above golden against the variant without the never-instantiated definitions |
|---|---|---|---|---|
| y01 | 139 both views | 0 both views, CMP_NOTEQUAL | 522 / 299 | 0 new |
| y02 | 139 both views | 0 both views, CMP_NOTEQUAL | 452 / 285 | 2 keys, both the variant's own: chan's `logic_typespec ^type_parameter 'T'` and cp's second `struct_typespec` (golden moves them when never_c is present; ours keeps y02v's shape, which is golden's on y02v) |

The variants y01v and y02v are EQUAL on the base and on the verified binary.
Golden lists never_a, never_b and never_c as TOP instances (an older cause,
n01).

## Cases

- tests/probe/v11u824repro/cases/{G,R,S}: 22 cases, STRICT_EQUAL in the
  probe stage's form (Surelog `-parse -nobuiltin -nocache -sv`, ours
  `--single-unit --nobuiltin`). The base dies on every one. LAW
  `defaultInstIfaceBound824`.
- tools/probe/v11u824repro/cases/X: the cells of the verifier's law and its
  twins (not equal, older causes).
- tools/probe/v11u824repro/cases/N: sources of the older causes named above.

## Liveness

No sanitizer build. idlist23 reads all 1366 databases the verified binary
wrote on the grid, attack and pass cells: 0 failures. On the 540 views where
the base died, the objects WITHOUT a parent that ours has above golden are:
- 24 `interface_typespec 'mon'` and 24 `interface_typespec 'm'` (non-ANSI
  interface ports);
- 2 `logic_typespec 'lt'`.

The base writes each of them on the same port forms where it lives
(Bif0/nonansi_ca_none, Bif0/arr_tdef_none): an older cause.

## Surelog

No new Surelog bug. The implementer's record (p03: `fi u ();` inside `outer`
binds the file-level interface) was not re-examined.

## Gate (written before it ran)

Prediction. Every stage but downstream, on verified.bin:
- probe: `regressions=0 conversions=0 changes=0`. Fresh: the
  implementer's 8 cases and this pass's 22, every one EQUAL.
- surelog: `regressions=0`, no mover.
- uhdm2rtlil: `regressions=0 conversions=0 changes=3`: the three rows,
  testflags, SLANG_CRASH to CMP_NOTEQUAL. Default mode unchanged
  (SLANG_REJECT).
- svtests: `regressions=0`, no mover.
- No SLANG_CRASH in any csv.
- Content scan against the control: the 30 fresh cases and the 3 rows (no
  database before). The verifier's law fires only where the base died, so no
  other row.

## Gate (measured)

The gate ran on verified.bin with every stage but downstream. Exit 0.

| stage | line |
|---|---|
| probe | `regressions=0 conversions=0 changes=0 only-fresh=30 only-committed=0` (the 8 + 22 cases, all EQUAL) |
| surelog | `regressions=0 conversions=0 changes=0 only-fresh=0 only-committed=0` |
| uhdm2rtlil | `regressions=0 conversions=0 changes=3 only-fresh=0 only-committed=0` |
| svtests | `regressions=0 conversions=0 changes=0` |

- The three CHANGE lines are rp32_r5p_degu_soc_top, rp32_r5p_mouse_soc_top
  and rp32_soc_vfriendly, all testflags, SLANG_CRASH -> CMP_NOTEQUAL. Default
  mode stays SLANG_REJECT.
- There are 0 SLANG_CRASH in the four csvs.
- The movers are exactly the prediction.

Content scan against the base's control sweep, with strictcmp built against
UHDM v2.3:
- 72325 pairs differ in bytes.
- 72290 of them are STRICT_EQUAL and 2 are RAW_STRICT_EQUAL.
- 33 are ONLY_SWEEP: the 30 fresh cases and the three rows, none of which
  had a database before.
- No other row moved. This matches the prediction.

## Landing check (master, land-change 1a)

The verified patch applied on the head after passes 820 to 823 landed (the
merged sources hold exactly the verifier's change; every other file equal
to the verifier's tree); the tree's build is the landing binary. Base
binary: that head's build.

- The pass's own 66 single-file cells (30 gate cases and 36 residue
  cells), each in four views (parse and elaborated, with and without
  `--single-unit`). Gate cases, every view: the base dies on 29 and
  writes no database, the landing binary exits 0 on all 30 and they read
  STRICT_EQUAL (one was equal before). Residue cells: the base dies on
  16; the landing binary exits 0 on 15 of them (not equal) and slang
  rejects the last (T `t02_def_top`: a top with an unconnected interface
  port); the 20 others keep the base's bytes. No run of the landing
  binary dies.
- 186 held-out cells of earlier landings and of this one, parse and
  elaborated view: 184 keep the base's bytes. On `landing/z01`
  (never-instantiated modules with undefaulted parameters that read
  through interface ports) and `landing/z02` (a never-instantiated module
  with an undefaulted type parameter, and one instantiated only under
  `if (0)`, over an interface with a type parameter) the base dies in
  both views and the landing binary exits 0; both read not equal. Two
  older held-out cells have no golden in the elaborated view (Surelog
  v2.3 dies of a segmentation fault on them).
- By object keys, on the cells where the base writes a database: no
  cell-view holds a key above golden's count and the base's, and none
  loses a key golden holds. Where the base dies there is no base to
  compare with: the verifier's README reads those cells against golden
  and against the nearest source that does not crash.
- Cells right before and wrong after: 0.

### The landing gate

The full sweep (five stages) on the landing binary.

    probe       regressions=0 conversions=0 changes=0 only-fresh=30 only-committed=0
    surelog     regressions=0 conversions=0 changes=0 only-fresh=0 only-committed=0
    uhdm2rtlil  regressions=0 conversions=0 changes=3 only-fresh=0 only-committed=0
    downstream  regressions=0
    svtests     regressions=0 conversions=0 changes=0

The 30 fresh cases are the pass's own (8 of the implementer, 22 of the
verifier) and read EQUAL. The three changes are the three rows, in the
testflags mode: SLANG_CRASH to CMP_NOTEQUAL. No csv of the sweep holds a
SLANG_CRASH row.

The downstream stage ran twice. The three rows have a database for the
first time, the plugin does not read it (STATUS_DIFF, the Surelog lane OK,
ours READ_FAIL), and the stage as it stood counted the first verdict of a
row recorded as SLANG_REJECT as a regression: the sweep exited 1 on those
three rows alone. The stage now prints such a row as CHANGE (the harness
commit before this pass). Run again on the same binary it exits 0 with
three CHANGE lines, and its csv is the first run's byte for byte. The
baseline records the three verdicts.

The content scan against the sweep of the head before the pass: the 30
fresh cases and the three rows in the testflags mode, which have a
database now. No other row of a suite and no other probe case moved.
