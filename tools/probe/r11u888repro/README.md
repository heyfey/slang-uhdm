# Pass 888 (implementer): the object golden writes for a declaration: a `time` or struct variable with an initializer, the open-array formals and the export of a DPI subroutine

Direction everywhere: LHS, `<`, golden = Surelog v2.3; RHS, `>`, ours.
Base: the scratch commit of slot A (pushed head 8275d66f21 plus passes 881,
884, 883 as verified); base binary `pristine.bin` of that tree.

## Step 0 (measured on the base binary, before any edit)

### The rows, both modes (harness, `vg.sh --filter`, golden cache hits)

| row | mode | status | first difference (uhdm-cmp / strict) | go | oo |
|---|---|---|---|---|---|
| Icarus decl_assign1.v | d, t | CMP_NOTEQUAL | module_inst vpiVariables: `time t = 0;` a time_var in ours, a logic_net + cont_assign in golden | 8 | 4 |
| Unisim STARTUPE2.v | d, t | CMP_NOTEQUAL | the same at `time CFGMCLK_PERIOD = ...` (71) | 8 | 4 |
| Unisim STARTUPE3.v | d, t | CMP_NOTEQUAL | the same | 8 | 4 |
| Verilator t_enum_name3.v | d | CMP_NOTEQUAL | `T_PS_Reg PS = 1'b1;` (member of enum type): struct_var + Expr in golden, struct_net + cont_assign in ours | 4 | 7 |
| Verilator t_display_string.v | d | STRICT_NOTEQUAL type | a func_call `foo` under the localparam's param_assign in ours; the real var's constant unparented | 1 | 4 |
| Verilator t_dpi_string.v | d | CMP_NOTEQUAL | a named_begin `DSM` under the gen_region (definition view) holding an assignment to a string_var: ours has none | 7 | 0 |
| Verilator t_dpi_qw.v | d | CMP_NOTEQUAL | `task set_value` + `export "DPI-C" task set_value;` 4 lines below: golden a task at 36:5 and an empty function at 40:5; ours one function at 36:5 | 4 | 3 |
| Verilator t_dpi_openfirst.v | d | CMP_NOTEQUAL | an import's open-array formal `input int i []`: golden an io_decl range [0:"unsized"] and an int_typespec; ours no range and a logic_typespec | 8 | 2 |
| Verilator t_dpi_open.v | d | CMP_NOTEQUAL | the same on 40 imports (bit, byte, int, logic; 1 to 3 open dimensions) | 161 | 8 |
| YosysTests issue_00314/top.v | d, t | CMP_NOTEQUAL | variables of a task body listed under the task in golden | 22 | 1 |
| Icarus pr377.v | d, t | CMP_NOTEQUAL | a second logic_net `A` with its typespec in ours | 0 | 12 |
| Verilator t_udp.v | d | CMP_NOTEQUAL | the REAL constant 0.1 of a primitive instance delay in golden | 4 | 3 |

(testflags of the Verilator rows: NO_DATABASE by the test's own flags.) The
numbers are the rows file's except pr377 (oo 12 now: the rows file gave no
count).

### The mechanisms (Surelog at the pin; golden the judge)

**M1. The object of a module-body data declaration: net or variable.**
Surelog `NetlistElaboration::elabSignal` (NetlistElaboration.cpp:2290-2410)
starts every signal as a NET, turns it into a variable for `var`, `const`,
non-static and a list of type keywords (int, integer, byte, longint, shortint,
string, real, realtime, shortreal, event, chandle, bit, an enum, a logic
without net keyword, a class scope), and for a struct typespec scans the
members: every member logic or struct keeps the net, any other member makes a
variable.  `time` (paIntegerAtomType_Time) and `reg` are NOT in the list: they
stay nets.  The initializer does not take part in the decision: a net with an
initializer gets a net-declaration cont_assign (:2980-3003), a variable holds
it as its expression.  The exporter decides the same question in
`makeVar` (TypeEmit.cpp; the reg arm, § timeModVarIsNet406's `time` arm, the
struct atom-member arm) and again in the struct branch of the module
elaborated listing (ModuleEmit.cpp; § structPortNetIsMemberScanOnly100's
member scan `memberDemotesToVar`, the pattern / literal init that forces a
net).  Each of them keeps an initializer clause that golden does not have:
  - § timeModVarIsNet406 abstains on `!declared->getInitializer()` ("the net
    road does not write the net-declaration assignment"): it does now (the
    net-decl loop writes one for every integral Variable listed as a
    logic_net, the road `reg x = 0;` takes: V/v05 is equal on the base).
  - the struct branch routes a literal or pattern initializer to the
    struct_net (`literalInitNet`, `patternInit`) before the member scan is
    asked: a struct whose member scan makes it a variable is a struct_var in
    golden whatever the initializer (S/s01, s04, s06, s08 against s03).
Rows: decl_assign1 (2), STARTUPE2 (2), STARTUPE3 (2), t_enum_name3 (1).

**M2. A DPI import's open-array formal** (`input int i []`).  slang types it
`DPIOpenArrayType`, which no arm of the formal writer knows: the typespec
falls to the integral logic_typespec and the range arm (written for
`DynamicArrayType`) is skipped.  Golden writes it exactly as the dynamic-array
formal of an ordinary function (D/d01 against D/d14: the same io_decl, one
range [0:"unsized"] at the `[`, the element's typespec).  Rows: t_dpi_openfirst,
t_dpi_open.  Beside it: golden writes ONE range per unpacked dimension,
fixed and unsized alike (D/d16 ordinary `int i [][]`, d18 `int i [1:0][]`);
our dynamic arm writes the first unsized one only.

**M3. An `export "DPI-C"` item written BELOW its definition.**  Golden keeps
the definition as it is written (a task stays a task, unstamped) and adds at
the export's item an EMPTY function of the same name (vpiAccessType 3,
vpiDPICStr 2, vpiVisibility 1, the export item's span).  Ours stamps the
definition as a function.  This is pass 216's R2, named there and fenced out
(`dpiExportItem216` FENCE 3), but `comp.getDPIExports()` still stamps the
definition.  Rows: t_dpi_qw (D/d06 task, d07 function, d12, d13).

**M4 (not taken).** t_dpi_string: a string variable in a named block of a
generate region (a named_begin under the gen_region: no writer; pass 884's
verifier named it).  t_display_string: the value of a localparam initialised by
a function call (the constant-function fold, pass 887's ground).
issue_00314: the variables of a task body (the task's vpiVariables listing).
pr377: a port expression's second net.  t_udp: the delay of a primitive
instance.  Each its own mechanism (lines in the residue table below).

Order by rows converted: M1 (7 lines), M2 (2), M3 (1).

## Step 0 grid (base binary, both views; cases under cases/)

| cell | source | golden | base (d / e) |
|---|---|---|---|
| V/v01 | `time x = 0;` | logic_net + nda | CMP_FAIL / CMP_FAIL (time_var) |
| V/v02 | `time x;` | logic_net | equal (§ timeModVarIsNet406) |
| V/v03 | `integer x = 0;` | integer_var + Expr | equal |
| V/v04 | `realtime x = 0;` | time_var + Expr | equal |
| V/v05 | `reg x = 0;` | logic_net + nda | equal |
| V/v06 | `var time x = 0;` | time_var | equal |
| V/v07 | `typedef time tt; tt x = 0;` | time_var | equal |
| V/v08 | `time x = P;` | logic_net + nda | CMP_FAIL |
| V/v09 | generate block | (406's abstention) | CMP_FAIL |
| V/v10 | interface | (406's abstention) | CMP_FAIL |
| V/v11 | package | | equal |
| V/v12 | function local | | equal |
| V/v13 | `time x [1:0] = '{0,1};` | array_net + nda | CMP_FAIL |
| V/v14 | `wire time x = 0;` | logic_net + nda | equal |
| V/v15 | `time x = P + 2;` | logic_net + nda | CMP_FAIL |
| V/v16 | program | | equal |
| V/v17 | `time x = 0;` read in `initial` | logic_net + nda | CMP_FAIL |
| V/v18 | two instances | logic_net + nda each | CMP_FAIL |
| S/s01 | enum member, `= 1'b1` | struct_var + Expr | CMP_FAIL (struct_net + nda) |
| S/s02 | logic member, `= 1'b1` | struct_net + nda | equal |
| S/s03 | enum member, no init | struct_var | equal |
| S/s04 | enum member, `'{f: B}` | struct_var | CMP_FAIL (struct_net) |
| S/s05 | bit member, `= 1'b1` | struct_var | equal (2-state arm) |
| S/s06 | enum member, `'1` | struct_var | CMP_FAIL |
| S/s07 | enum member, generate block | struct_var | CMP_FAIL |
| S/s08 | enum member, `'{B}` | struct_var | CMP_FAIL |
| S/s09 | logic member, `'{1'b1}` | struct_net + nda | CMP_FAIL (a typespec listing, another mechanism) |
| S/s10 | enum member, interface | struct_var | CMP_FAIL |
| S/s11 | int member | struct_var | equal |
| S/s12 | enum member, `= P` | struct_var | equal |
| D/d01 | import `input int i []` | range + int_typespec | CMP_FAIL |
| D/d02 | import `input int i` | | equal |
| D/d03 | import `input logic [1:0] i []` | range + logic_typespec[1:0] | CMP_FAIL |
| D/d04 | import `input int i [][]` | two ranges | CMP_FAIL |
| D/d05 | import `input int i [1:0]` | | equal |
| D/d06 | task + export below | task + empty function | CMP_FAIL |
| D/d07 | function + export below | function + empty function | CMP_FAIL |
| D/d08 | import `output int o []` | range | CMP_FAIL |
| D/d09 | import task `input int i []` | range | CMP_FAIL |
| D/d10 | import `input bit i []` | range + bit_typespec | CMP_FAIL |
| D/d11 | import in a package | range | CMP_FAIL |
| D/d12 | task without formals + export below | | CMP_FAIL |
| D/d13 | export with a C name | | CMP_FAIL |
| D/d14 | ordinary `function f(input int i [])` | range + int_typespec | equal |
| D/d15 | ordinary, logic [1:0] element | | equal |
| D/d16 | ordinary `input int i [][]` | two ranges | CMP_FAIL (one range) |
| D/d17 | import packed open `input bit [] i` | bit_typespec with range [0:"unsized"] | CMP_FAIL |
| D/d18 | import `input int i [1:0][]` | two ranges | CMP_FAIL |
| D/d19 | import called with an array | | CMP_FAIL |

The cells that read STRICT_EQUAL on the final binary in both views moved to
`tests/probe/r11u888repro/cases/<grid>/<cell>` (33 cases, each with its LAW
file); the grid's other cells, the residues and the abstentions stay here
under `cases/`.

## The laws (four)

No `time`, struct or DPI row needed a change of slang v12.3 or of Surelog
v2.3 to be read: every target is an exporter decision (the rows were open
under the pin move; nothing here is new behaviour of either tool).

### § timeInitVarIsNet888 (R11U888_TIMEINITNET_OFF)

Rule: a module body's static `time` variable written with the keyword, no
`var`, no `const`, WITH an initializer is a logic_net and its initializer
is the net-declaration assignment (Surelog NetlistElaboration.cpp:2290-2321:
the isNet ladder has no paIntegerAtomType_Time and never reads the
initializer; :2980-3003 the assignment).  Written ONCE as
`timeDeclIsNet888` (src/EmitHelpers.h) and asked by the two sites that
decide it: `makeVar` (src/TypeEmit.cpp, the object: it returns no variable,
the net loop and the net-declaration loop of src/ModuleEmit.cpp write the
net and the assignment as they do for `reg x = 0;`) and the elaborated
cont_assign fold (src/ModuleEmit.cpp, § caConstVarFoldReducibleInit837's
site: a net's value is not read by the reduce, so `assign o = x;` keeps the
definition's cell).  It extends § timeModVarIsNet406 (the no-initializer
half, left as it was: its text is the same predicate without the
initializer; the two are not merged because an older law is not edited in
place) and takes the fold of the never-written `time` that v11u837 named as
its gap (CK none_time, now STRICT_EQUAL).

Abstains (named): a generate block and an interface (406's abstention: the
net road lists no net there, V/v09, V/v10), an unpacked array of time
(V/v13: golden an array_net, the array writer keeps the array_var), an
initializer holding a system call (V/v30 `time x = $time;`: golden the
net with the listed net as the assignment's left side and the call typed by
the declaration's typespec; the net road gets that wrong for its reg twin
too, V/v29 on the base, so the law would add a cloned left net golden does
not have).

### § structMemberVarInit888 (R11U888_STRUCTINITVAR_OFF)

Rule: a packed struct whose member scan makes it a variable
(`memberDemotesToVar`, § structPortNetIsMemberScanOnly100: a member that is
not logic or struct) is a struct_var holding a LITERAL initializer as its
expression; the literal no longer forces the struct_net + cont_assign
(`literalInitNet`, written for PartSelectInFor's all-logic struct, stays for
a net-like struct).  Surelog NetlistElaboration.cpp:2366-2378 (the member
scan decides before the initializer is read), :2458-2480 (a variable holds
it).  Site: the struct branch of the module's elaborated listing
(src/ModuleEmit.cpp).  Abstains: an assignment-pattern initializer (S/s04
structured, S/s08 positional: golden a struct_var too, but the struct_var
arm rebuilds the pattern only for a package typedef or an unpacked struct),
a port (S/s13), a generate block and an interface (S/s07, S/s10: other
writers).  S/s06 (`'1`) takes the struct_var and then differs at the
constant's value (`'1` kept where golden reduces it to UINT:1 size 1: the
value of a reduced constant, pass 887's ground).

### § dpiOpenArrayFormalIsDynamic888 (R11U888_DPIOPEN_OFF)

Rule: an unpacked DPI open-array dimension (`input int i []` of an
`import "DPI-C"` prototype; slang's DPIOpenArrayType) is written as the
dynamic-array formal of an ordinary function: the element's typespec and a
[0:"unsized"] range at the `[`.  And golden writes one such range per
dimension: a declarator whose dimensions are all unsized gets them all
(D/d04 import `[][]`, D/d16 the ordinary `[][]`, where the base wrote the
first only).  Written once as `dpiOpenUnpackedElem888` (src/EmitHelpers.h)
and asked by the typespec's element unwrap and leaf in `makeTypespec`
(src/TypeEmit.cpp) and by the formal's range arm (src/TaskFuncEmit.cpp).
Abstains: a packed open array (`bit [] i`, D/d17: golden puts the range on
the bit_typespec), a declarator mixing a sized dimension in (D/d18: the
fixed arm writes the first; its typespec is right now, the second range is
left).

### § dpiExportBelowProto888 (R11U888_DPIEXPBELOW_OFF)

Rule: an `export "DPI-C"` item written BELOW the definition it names leaves
the definition as written (a task stays a task, no DPI marks, its own span)
and adds at the export item an EMPTY function of the same name
(vpiAccessType 3, vpiDPICStr 2, vpiVisibility 1, the item's span, the
instance), listed at the export item's slot by § dpiExportListedAtExportItem216's
permutation.  This is pass 216's R2 (its README and FENCE 3 of
`dpiExportItem216`); slang's `getDPIExports()` still stamped the definition.
Site: `emitTaskFuncs` (src/TaskFuncEmit.cpp).  Abstains: a package (D/d23,
the package listing re-sort) and `$unit` (D/d24).  Structural guards with no
legal source: a class scope (an export item cannot stand there; slang
rejects it), a DPI import (never also an export), a generate scope (no item
table of its own).

## Clause table

`CLAUSES` holds one line per clause with its pair or its residue.  Every
pair is two cells that differ in the named property only.

## Grid after (final binary), both views

All 33 cases under tests/probe/r11u888repro read STRICT_EQUAL in both views
(14 V, 6 S, 13 D; 19 of them were CMP_FAIL on the base; the others are the
pairs' base-equal halves, unchanged).  Object keys (idlist23) of every case
against golden: no key neither golden nor the base has; the keys left
(v08, v07, s02) are parents of a shared typespec, the same as their
base-equal `reg` twins (v34, v33).  Right before and wrong after: 0.
Residues (tools/probe/r11u888repro/cases): V v09 v10 v13 v29 v30, S s04 s06
s07 s08 s09 s10 s12 s13, D d17 d18 d23 d24; every one byte-identical to the
base except s06 (kind right, value left) and d18 (typespec right, second
range left).

## Neighbours (base against final, byte for byte, both views)

3686 probe cells (the probe directories of passes 67, 100, 216, 305, 402,
406, 414, 420, 525, 632, 875, 883, 884 and every probe cell holding a DPI
item, a `time` declaration with an initializer or a `[]` formal): 35 cells
moved, all under tools/probe, none under tests/probe; no exit status moved.
Read against golden by object keys: every moved cell is nearer to golden or
the same distance (the same-distance ones are cells slang rejects: no
database on either side, the byte comparison of two absent files), and no
moved cell holds an object neither golden nor the base has (the three
`extra` keys are parents: a time_typespec under its ref_typespec where golden
parents it at the net, as the base-equal reg twin does).  Converted to
STRICT_EQUAL: r11u406 TM/tm03, r11u505 C/c01 E/e01 E/e04, r11u226verify
F/f11 F/f17, r11u229verify E/e08, v11u414 VA/va29, v11u523 VC/vc09, v11u591
S/s01 r11u591 T/t14, v11u837 CK/aff_time ini_time none_time, v11u875
E/v_time v_time_int v_time_lit.

## Residue table (rows not converted)

| row | first difference left | mechanism | minimal source |
|---|---|---|---|
| Verilator t_dpi_open.v | array_net `i_rl_p0_u1` vpiSize -3 where ours writes 5 (`reg x [-2:2]`) | the size Surelog writes for an unpacked range with a negative bound | cases/R/r04_reg_array_neg_range |
| Verilator t_dpi_string.v | a named_begin `DSM` under the gen_region holding an assignment | a bare named block in a generate region (no writer; pass 884's verifier named it) | cases/R/r02_gen_named_block_string |
| Verilator t_display_string.v | STRICT type: a func_call `foo` under a localparam's param_assign; a real var's constant unparented | the value of a localparam initialised by a user call (pass 887's ground) | cases/R/r03_localparam_string_call |
| YosysTests issue_00314/top.v | the task's begin at the parameter's line, the parameter's operation | a `parameter` declared in a task body (the task's listing) | cases/R/r01_task_body_param_vars |
| Icarus pr377.v | a second logic_net `A` with a range typespec in ours | a port expression `.A(A[2:1])` (pass 885's ground: a net at one declaration) | cases/R/r05_port_expr_select |
| Verilator t_udp.v | golden's REAL constant 0.1 of a primitive instance delay | the delay of a primitive instance | cases/R/r06_udp_real_delay |

## Gate prediction (written before the gate)

Conversions of this pass, Surelog stage: the 9 lines below.  The base's
(passes 881, 883, 884, the brief's list) come on top: 13 Surelog lines, one
change (t_math_signed2.v), 4 uhdm2rtlil lines.  uhdm2rtlil stage measured on
the final binary: regressions=0 conversions=4 changes=0, the four being
pass 881's LargeModuleParameter and EnumParameterInNestedModules; none of
this pass.  Probe stage: 33 fresh cases of this pass (plus the base's 314),
no regression.  sv-tests: no row expected to move status (no module-body
`time` with an initializer, no DPI open array in a compared row that is not
equal for other reasons already).  Content movers expected outside the
cases: the Unisim and Opentitan/ariane sources holding a module-body
`time x = <const>;` (FIFO18E1, MMCME4_ADV, PLLE2_ADV, the clk_rst_if family,
the cdc testbenches), the Verilator DPI rows (t_dpi_open and the other
`[]` formals) and the rows with a DPI export below its definition; all
still not equal for their other differences.  regressions=0 predicted in
every stage.

Surelog stage measured on the final binary before the gate:
regressions=0 conversions=30 changes=1.  Minus the base's 13 lines and its
change, 17 lines are this pass's: the 9 below and 8 the prediction did not
name, Unisim MMCME2_ADV.v, MMCME3_ADV.v, MMCME4_ADV.v and PLLE2_ADV.v in
both modes (their only difference was the module-body `time` with an
initializer: § timeInitVarIsNet888).  The prediction erred in counting them
as rows with other differences.

## Gate (final binary; stages probe, surelog, uhdm2rtlil, svtests): exit 0

probe regressions=0 conversions=0 changes=0 only-fresh=347 (the base's 314
and this pass's 33); evidence deaths=4, all four the known slang deaths of
results/known_deaths.txt (tu03_packed_fn, cq04_param in both views);
surelog regressions=0 conversions=30 changes=1 (as measured before the
gate); uhdm2rtlil regressions=0 conversions=4 (pass 881's); sv-tests
regressions=0 conversions=0 changes=0.

## Content scan (gate against control/base882)

398 databases moved; minus the base's 343 movers and this pass's 33 cases
(their own paths), 22 remain, all Surelog-suite rows: the 17 converted
lines, plus Unisim FIFO18E1.v and FIFO36E1.v in both modes (object-key
distance to golden 229 to 143, no key golden or the base lacks; left: the
typespecs of integer and int parameters inside their functions, another
mechanism) and Verilator t_dpi_open.v default (key distance 169 to 0; left:
the array_net vpiSize of `reg x [-2:2]`, R/r04).

## Keys neither golden nor the base has

Suite rows: 0.  Probe neighbours: 2 cells, r11u505 P/p15_pkg and
r11v54 grid/xb5, with this pass's cells V/v31 and V/v32 showing the same.
In each case the key belongs to an object golden also has, under another
parent.  With a `time` net whose initializer reads a package parameter
(`time x = pk::TP;`, `time x = A + B;` with A and B imported), golden
parents the folded constant at the cont_assign and the time_typespec at the
net.  Ours leaves the constant unparented and parents the typespec at its
ref_typespec.  The base shows the same parent difference on the `reg`
twins (V/v34, V/v33), so it comes from the net road the law sends these
declarations down, not from the law.  Both cells are nearer to golden than
on the base (28 to 17, 55 to 45 keys).  These are named residues.

## Rows converted (vg.sh --filter on the final binary, both modes)

Icarus decl_assign1.v (d, t), Unisim STARTUPE2.v (d, t), Unisim STARTUPE3.v
(d, t), Verilator t_enum_name3.v (d), t_dpi_openfirst.v (d), t_dpi_qw.v (d):
9 lines CMP_EQUAL and strict equal; object keys equal to golden's.
