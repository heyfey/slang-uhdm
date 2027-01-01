# Pass 877 (implementer): names in the hierarchy

Direction everywhere: LHS, `<`, golden = Surelog v2.3; RHS, `>` = ours.
Cells: `cases/<grid>/<cell>/dut.sv`, run both views (Surelog `-parse` /
`-parse -elabuhdm`, ours with `--single-unit` and the harness's accept
options, `--elabuhdm` for the elaborated view). The equal cells stand under
tests/probe/r11u877repro/cases (grids G, H1, H2, H3 and part of X); the
residues under tools/probe/r11u877repro/cases/X.  No independent verifier
has run yet (the verifier of pass 877 follows).

## Result

Four laws, eleven tests of the Surelog suite EQUAL (nine of the brief's
rows, two more named below) on the vg.sh run of the
final binary (both modes where the test runs both): Zachjs/relong fsm_tb,
simple_interface_tb, struct_tb (§ unknownInstPathRead877), Icarus dotinid,
mangle_1 (§ hierPathTokenText877), Verilator t_gen_index
(§ hierPathTokenText877 and § hierPathHeadIndexExpr877), Unisim BUFR,
Verilator t_tri_ifbegin, t_gen_intdot2 (§ genBlkSurelogCount877).  Left
with their mechanism: t_interface_gen5 (M4), read_verilog_generate/top.v
(M5), t_var_xref_gen and t_interface_gen12 (M6), const3, t_cast,
t_inst_signed (M7).  Also Yosys/sva/basic05.sv and
YosysTestSuite/sva/basic05.sv (both modes, § unknownInstPathRead877).
Grid: 66 cells equal (strict, both views) on the final binary, of which
36 were not equal on the base (both views); no cell equal on the
base moves; 6 residues (X).  Switch-off identity: `R11U877_OFF=1` gives
the base's bytes on all 78 cells of the pass and its neighbour movers,
both views.

## The gate

Three gates ran (stages probe, surelog, uhdm2rtlil, svtests). The first
(binary n3) failed in its probe stage on r11u848 B genfor_d and genfor_pl
and was stopped by its PID. The second (n5) failed on GenScopeHierPath3,
Yosys and YosysTestSuite simple/generate.v (both modes) and uhdm2rtlil
gen_test5 (both modes); see the two abstentions below. The third, on the
final binary, exits 0:

- probe: regressions=0 conversions=7 (the base's, see "Predicted
  movers"); the 66 cases of this pass are new rows, all EQUAL.
- evidence: 4 deaths, all known (slang v12.3 std::get, r11u853 tu03 and
  v11u511 cq04).
- surelog: regressions=0 conversions=47. 19 of them are this pass's (the
  11 tests named in "Result"). The other 28 are CMP_EQUAL in the control
  sweep of the base (passes 873 and 874, rows not yet promoted in this
  tree).
- uhdm2rtlil: regressions=0 conversions=2 (sv_elab_issues/issue_67, both
  modes: pristine.bin gives CMP_EQUAL too, the base's).
- svtests: regressions=0 conversions=0 changes=0.

Content scan against the control sweep of the base: 90 rows moved. 66
are ONLY_SWEEP (the new cases). Of the 24 NOT_EQUAL, 19 are the
conversions. The other 5 are Unisim FIFO36E1 (both modes) and FIFO18E1
(default), where the two generate arrays of `INT_FIFO` are now golden's
`genblk7` and `genblk12` (base `genblk3` and `genblk6`), with key distance
to golden 229 down to 221, and Ariane2024 (default), where the tracer
interface's `tracer_if.*` hier_paths through an instance of a module no
file of the row defines are now written, with distance 102732 down to
102663. None of the five has an object (kind, name, parent kind and name)
above both golden's count and the base's.

## The writers (the table the brief asks for first)

| question | who writes it on the base | rows' objects |
|---|---|---|
| a hierarchical value `a.b.c` (hier_path, ref_obj / bit_select elements, index constants) | ExprEmit.cpp emitExpr, `case ExpressionKind::HierarchicalValue` (the one writer of a read or write of a hierarchical VALUE in every position: statement expression, system call argument, function argument, continuous assignment operand, both views; the elaborated clone copies what it wrote) | fsm_tb, simple_interface_tb, struct_tb (after the law), dotinid, mangle_1, t_gen_index |
| other hier_path writers | buildDottedHierPath, emitMixedHierPath, emitThisPathSelectErased (ExprEmit: parameter members, interface and class member chains), emitDroppedArg14 / emitDroppedCall14 / emitDroppedIdxCall26 (StmtEmit: dropped calls), emitSyntaxExpr (TypeEmit: syntax-only expressions), the connection and pattern builders of ModuleEmit | none of the rows |
| a read through an unknown module's instance | nobody: ExprEmit `case ExpressionKind::Invalid` drops it (`unsupported constructs: expression kind: Invalid`) | fsm_tb, simple_interface_tb, struct_tb |
| the name of an unnamed generate block / array | ModuleEmit.cpp emitGenScopes: slang's `getExternalName()` at every site (module scope through `shiftGenName9`, nested scopes through `genResetName9`, the hoist tests of § genBlkPerParent543 / § genBlkHoistAny543, the gate-terminal path of § genElseIfGateTermPath171) | BUFR, t_tri_ifbegin, t_gen_intdot2 |
| the full name of a ref_typespec | the typespec writers of TypeEmit / ParamEmit per owner (not touched: see M7) | const3, t_cast, t_inst_signed |

What changed: the HierarchicalValue arm became the writer of the unknown
path too (a `goto` from the Invalid arm; the arm's two reads of the target
symbol, § hpFnStaticTrailScopeJoin246 and the gen-target test, read a
pointer that is null there); every `getExternalName()` of a generate block
or array in emitGenScopes goes through one function, `genExtName877`, and
the module-scope model `unnamedStmtBlocks9` stands only with the law off.
No text became dead with the laws on except `shiftGenName9`'s shift (kept
for the switch).

## The laws

### § unknownInstPathRead877 (R11U877_UNKPATH_OFF; ExprEmit.cpp, Invalid arm and `unknownInstPath877`)

A dotted name whose head is an instance, written in the same module,
interface or program declaration, of a definition no file defines (slang:
an UninstantiatedDefSymbol under `--ignore-unknown-modules`; every read
through it an InvalidExpression with no child) is written by the
HierarchicalValue arm: hier_path with one element per name part, the leaf
named `<scope>.<leaf>` and unbound, the head bound in the elaborated view
by the binder that binds every head (golden `ref_obj u` actual
`module_inst work@top::sub (work@top.u)`).  Surelog: CompileExpression's
hier_path arm builds the path from the syntax, binding is late.  The
InvalidExpression has no range: the arm takes the name syntax's.
Grid H1 (u_disp, u_disp3, u_asgn, u_cont, u_fcall: base drops the
operand, now equal; u_known, mon2: a known module, equal and unmoved) and
X (x01 procedural lvalue, x02 continuous lvalue, x04 inside a generate
block, x05 in an interface, x13 an operand: all equal; x03 an instance
array of an unknown module: the path is right, the module_array golden
writes around the instance is pass 858's ground, residue).

### § hierPathTokenText877 (R11U877_HPTOKTEXT_OFF; ExprEmit.cpp, HierarchicalValue arm)

An element of a hierarchical path is its tokens: an escaped identifier by
its value (golden `\c.d . \y.z` is hier_path `c.d.y.z` with ref_obj `c.d`
and `y.z`, spanned by `nameSpan`, Surelog's name+6 width), an index by its
preprocessed tokens (`u[`IDX].s` is `u[1].s`, bit_select `u` with the
constant 1 at the macro's column).  The base split the raw source text at
every dot.  Where the token text equals the raw text but for blanks the
base's road is kept (every other path).  Grid H2 (mac_a, mac_d, macop_a,
genm_a, genmop_a, genmop_f: base not equal, now equal; lit_a, lit_d, op_a,
op_d, gen_a: equal, unmoved), H3 (esc0_a, esc1_a, esc1_d, esc2_a,
escsel_dot: base not equal, now equal; plain0_a equal, unmoved), X (x06
lvalue, x07 continuous assignment: equal).  The spans stay measured on the
source text where its dots are the name's; a selected escaped element
spans Surelog's width of its name (`\abc [1]` 7:14-7:23, the width
§ escapedPathNames848 gives the paths it renames: r11u848 B genfor_pl,
genfor_d unmoved; escsel_dot `\a.b [1].w`, which 848 left, now equal).
Abstentions: an escaped name holding a bracket (r11u848 A genblk_br
`\a[0] .w`: golden one ref_obj `a[0]`, the element builders read a bracket
as a select; the base's bytes stay), a `$root.` head (x16_rootesc: golden
writes the tokens there too), a select on the last element (x14_escsel:
the element select over the path is another writer).

The first gate of this pass (n3) failed in its probe stage on r11u848 B
genfor_d and genfor_pl (EQUAL to STRICT_NOTEQUAL endcol: the law took the
paths § escapedPathNames848 renames after the export and measured their
spans on the tokens); the neighbour list had not held pass 848.  It was
stopped by its PID, the spans and the bracket abstention above were added,
and every case of passes 844 and 848 (481 cells, r and v, tests and tools)
was run base against the new binary byte for byte and strict: every cell
equal on the base stays equal; tools/probe/v11u848repro Q/q_hsp and
r11u848 B genfor_dot go from CMP_FAIL to STRICT_EQUAL.

### § hierPathHeadIndexExpr877 (R11U877_HEADIDX_OFF; ExprEmit.cpp, HierarchicalValue arm)

The head of a path is its first name part whatever the path's length; the
base read the left operand of the outermost `.`, the head only in a path of
two elements, so `g[0 + 1].u.s` wrote ref_obj `g[0 + 1]` where golden writes
bit_select `g` with the operation index, as it does for `g[0 + 1].s` (H2
genop_a against genop2_a; t_gen_index `bar_inst[`START + 1].i_bar.r`).
Abstention: a head indexed by a bare name keeps the base's road.  In a
path of three or more elements golden writes that index as a ref_obj,
unfolded (`steps[PREV].outer[LAST_START].val`: ref_obj
`work@gen_test.steps[4].outer[0].inner[0].genblk1.PREV`), where the base's
road for a two-element path folds a generate localparam (gen_test4).  The
second gate found it: GenScopeHierPath3, Yosys and YosysTestSuite
simple/generate.v and uhdm2rtlil gen_test5 went CMP_EQUAL to CMP_NOTEQUAL
(the law handed the bare `PREV` to the folding road); with the abstention
they are CMP_EQUAL again (vg.sh, both modes) and H2 genid3_a (the same
construct, reduced) is equal on the base and on the final binary.

### § genBlkSurelogCount877 (R11U877_GENBLKCOUNT_OFF; ModuleEmit.cpp `genBlkShift877`, `genExtName877`)

Surelog's counter of a parent (DesignElaboration.cpp:909-912 per parent,
1009-1036 `sl_collect_all(nodeId, types, stopPoints)`, 1126-1135 an unnamed
seq/par block steps it, 1195-1209 every conditional or loop generate
construct steps it) against slang's 27.6 number.  The shift of a construct
is (unnamed begin/fork blocks reached from the items before it without
crossing a stop point) minus (bare generate blocks before it, which slang
numbers and Surelog does not), over the member list the construct stands in
(generate regions flattened), at module, interface, program and generate
block scope.  Grid G (g01-g28) and X (x08 interface, x10 case in a named
block, x11 loop, x15 final / always_comb, x17 an if whose body is a loop):

| cell | golden | base | final |
|---|---|---|---|
| g02 always begin, g03 initial begin holding case begins, g15 fork, g27 initial begin | genblk2 | right | right |
| g08 if/else begins under always, g20 case-item begins, g18 one if begin | genblk3, 3, 2 | genblk1 | right |
| g11 if-generate scope, g12 named scope, g13 loop scope | `.genblk2` | `.genblk1` | right |
| g14 function, g19 task, g16 named block, g17 blocks in a named block, g21/g22 no begin | genblk1 | right | right |
| g23 assertion action block | genblk2 | genblk1 | right |
| g24 bare named generate block before | genblk1 (slang genblk2) | genblk2 | right |
| x18 bare UNNAMED generate block after a counted block | genblk2 (and its place) | genblk1 | genblk1 (abstention) |
| x09 else-if arm, x12 directly nested if | genblk2 wrapping genblk1 | genblk1, no wrap | genblk2, no wrap (structure: residue) |

Coverage: of the 15 cells where golden's number differs from slang's, the
law reproduces 13 (x18 abstains; x09 and x12 get the number, not the
structure).

## Neighbours

Passes 844 and 848: see § hierPathTokenText877 above.  Every case of the
passes whose laws stand in the functions touched (130,
404, 422, 432, 511, 574, 862, 864, 543, 603, 167, 157, 181, 611, 246, 210,
678, 171, 858, 447, 861, 94, 518, 69, 154, 205, 290, 178, 9, 48, 296, 525,
650, 653, 655; tests/probe and tools/probe, r and v, 4232 cells), both
views, base against n2 (the binary before the last ModuleEmit fix) byte
for byte: 8 cells move, all toward golden: r11u858 U/m4_hier_ref and
v11u861 XU/xu29 (a path through an unknown module: CMP_FAIL to
STRICT_EQUAL, both views), v11u611 VC/v13, landing/c05_nested_gen,
landing/y_c05_nested_gen (`g[N-1].h[N-1].r`: CMP_FAIL to STRICT_NOTEQUAL
in the definition view, STRICT_EQUAL elaborated; what is left is the
parent and full name of the deeper index `h[N - 1]`'s operation, golden
`...r.h.N` under bit_select `h`, ours under the hier_path: no new object,
the same 16 operations); the rest of the DIFF lines are cells on which both
binaries exit 3 or 5 with no database (multi-file cells run alone, the
listed slang death of v11u511 cq04).  No cell has an object (kind, name,
parent kind and name) above both golden's and the base's count but those
three parent-only moves (counted with idlist23 over every grid cell and
the movers).

## Predicted movers of the gate

Surelog stage: the nine conversions above, and (read on the second gate,
not predicted before it) Yosys/sva/basic05.sv and YosysTestSuite/sva/basic05.sv
in both modes: `uut.read` through `demo uut`, a module no file of the
test defines (§ unknownInstPathRead877).  Otherwise: the paths through
an unknown module stand in the three Zachjs testbenches (alu_tb's `dut.`
paths reach a module given on its command line), escaped path elements in
dotinid and mangle_1, a macro index in t_gen_index, the counted blocks in
BUFR, t_tri_ifbegin, t_gen_intdot2; a row equal today whose number would
move needs an unnamed block under a procedural if/case or inside a
generate block before an unnamed construct, which golden counts, so such a
row is not equal today.  uhdm2rtlil and sv-tests: no conversion predicted;
a content move is possible on rows with an unnamed block before an unnamed
generate construct (read in the scan).  Probe: the cases of this pass are
new rows; no earlier case moves (the first gate's seven probe CONVERSION
lines, r11u112 t08_int_td, r11u301 p16_nonansi_port, r11u412 or05, r11u574
pk04_nonansi, v11u206 d03, v11u413 va06, v11u483 vi10, are the base's:
pristine.bin gives them STRICT_EQUAL too, both views; passes 873 and 874
are in the base, their rows not yet promoted in this tree).

## Residues (tools/probe/r11u877repro/cases/X)

- x03_uarr: `u[0].s` through an unknown module ARRAY: the path is equal;
  the module_array golden writes for the unknown array (pass 858's ground).
- x09_gelseif, x12_gdirect: golden wraps a taken else-if arm whose body is
  a begin block, and a directly nested if, in a scope of their own
  (`genblk2.genblk1`); the number is right after the law.
- x14_escsel: `\c.d . \y.z [1]`: the element select over the path is
  written by another writer from the raw text.
- x16_rootesc: `$root.top.\c.d .s`: the `$root` head abstains; golden
  writes the escaped element by its value there too.
- x18_bareunnamed: a bare unnamed generate block in a generate region
  (golden genblk2 after a counted block, and the span of the block); M4
  (t_interface_gen5's bare block named by what it holds) is the same
  construct.

## Rows left, with their mechanism

| row | first difference after the laws | mechanism |
|---|---|---|
| Verilator/t_interface_gen5.v | golden names a bare `generate begin ... end` holding `intf my_intf` `my_intf` | M4 (x18 is its cell) |
| YosysTests/.../read_verilog_generate/top.v | ours writes a scope for an empty case item `0 : begin end` | M5 |
| Verilator/t_var_xref_gen.v, t_interface_gen12.v | strict full name and end of a bit_select element of a path into a generate array in the elaborated clone | M6 |
| Icarus/const3.v, Verilator/t_cast.v, t_inst_signed.v | strict full name of a ref_typespec under a CONSTANT (const3, t_inst_signed: a sized literal in a definition's continuous assignment: golden `work@t.sub`, the instance path), a cast's typespec (t_cast) | M7: the typespec of a constant is pass 875's and 871's ground; not taken |

Minimal sources of the mechanisms left (tools/probe/r11u877repro/cases/M,
both views, the same on both binaries): m5_emptycase (ours writes
`genblk1` for `0 : begin end`, golden nothing), m6_genarr_lhs
(`assign i_mem.row[0].mem[0] = ...`: golden bit_select full name
`work@top.i_mem.row[0].mem[0].row` 9:16-9:22, ours `i_mem.row[0]`
9:16-9:19), m7_const_inst (`3'sh7` in `sub`'s continuous assignment:
golden ref_typespec full name `work@top.sub`, ours `work@sub`); M4 is
x18_bareunnamed.

No death: every cell and row exits 0 or 4 on both binaries.


## Step 0: the rows on the base (pristine.bin of the base 72bfd7ed1d)

Measured with the harness (vg.sh, `--mode both`, every golden a cache hit).
go / oo: object keys (idlist23: kind, name, line:col, parent kind and name)
only golden has / only ours has, default mode (testflags the same where it
runs; `-` = the test suppresses UHDM output in that mode).

| row | default | testflags | go | oo | first difference |
|---|---|---|---|---|---|
| Zachjs/relong/fsm_tb.v | CMP_NOTEQUAL | CMP_NOTEQUAL | 3 | 0 | `$monitor` argument `dut.currentState`: golden hier_path (ref_obj `dut`, ref_obj `currentState` full name `work@top.currentState`); ours drops the argument |
| Zachjs/relong/simple_interface_tb.v | CMP_NOTEQUAL | CMP_NOTEQUAL | 4 | 0 | the same, `dut.consumer.local_shift` (three elements) |
| Zachjs/relong/struct_tb.v | CMP_NOTEQUAL | CMP_NOTEQUAL | 6 | 0 | the same, two arguments `dut.data_out`, `dut.mode_out` |
| Icarus/ivltests/dotinid.v | CMP_NOTEQUAL | CMP_NOTEQUAL | 3 | 5 | `\c.d . \y.z` : golden hier_path `c.d.y.z`, ref_obj `c.d`, `y.z`; ours `\c.d . \y.z` split at every dot (four ref_obj) |
| Icarus/ivltests/mangle_1.v | CMP_NOTEQUAL | CMP_NOTEQUAL | 3 | 5 | the same source |
| Verilator/t_gen_index.v | CMP_NOTEQUAL | - | 12 | 8 | `bar_inst[`START].i_bar.r`: golden `bar_inst[8].i_bar.r` with bit_select `bar_inst` index constant 8 (and `[8 + 1]` an operation); ours the macro text, ref_obj `bar_inst[`START]` |
| Verilator/t_var_xref_gen.v | STRICT_NOTEQUAL | - | 2 | 2 | strict fullname/endcol of a bit_select of a path through a generate array (`work@t.i_mem.cxrow_inst[0].cmem_xrow[0].cxrow_inst` 21:30 / ours `i_mem.cxrow_inst[0]` 21:27) |
| Verilator/t_interface_gen12.v | STRICT_NOTEQUAL | - | 1 | 1 | the same shape (`work@t.bar.foo.my_gen_block[0].baz.my_gen_block`) |
| Unisim/.../BUFR.v | CMP_NOTEQUAL | CMP_NOTEQUAL | 2 | 2 | gen_scope_array `genblk5` / ours `genblk3` |
| Verilator/t_tri_ifbegin.v | CMP_NOTEQUAL | - | 2 | 2 | nested gen_scope_array `genblk2` / ours `genblk1` |
| Verilator/t_gen_intdot2.v | CMP_NOTEQUAL | - | 8 | 8 | `genblk3`, `genblk5[i]` / ours `genblk4`, `genblk6[i]` (and a constant's parent, not mine) |
| Verilator/t_interface_gen5.v | CMP_NOTEQUAL | - | 8 | 10 | a bare `generate begin ... end` holding `intf my_intf`: golden gen_scope_array `my_intf`, ours `genblk2`/`genblk3` |
| YosysTests/.../read_verilog_generate/top.v | CMP_NOTEQUAL | CMP_NOTEQUAL | 0 | 2 | an empty `case` item `0 : begin end` : ours writes gen_scope_array `genblk2`, golden none |
| Icarus/ivltests/const3.v | STRICT_NOTEQUAL | STRICT_NOTEQUAL | 3 | 3 | ref_typespec full name: golden none, ours `work@main` |
| Verilator/t_cast.v | STRICT_NOTEQUAL | - | 2 | 4 | ref_typespec full name golden `work@t` / ours none; logic_typespec `tocast_t` 8:12 / ours 9:12 (walk diverged) |
| Verilator/t_inst_signed.v | STRICT_NOTEQUAL | - | 0 | 0 | ref_typespec full name `work@t.sub` / ours `work@sub` |

Every row's status is the one the pushed head records (results/golden_surelog.csv):
passes 873 and 874 in the base moved none of them.

### The regrouping by mechanism

Minimal cells, both views, on the base (grids under cases/):

- **M1, a hierarchical path through an instance of an UNKNOWN module**
  (cases/H1). `--ignore-unknown-modules` makes `dut` an uninstantiated
  definition; slang gives every read through it an `InvalidExpression`
  with no child (`slang-uhdm: unsupported constructs: expression kind:
  Invalid`, exit 4), and ours drops the operand in every position:
  `$display` argument (u_disp, three elements u_disp3), procedural rhs
  (u_asgn), continuous assignment rhs (u_cont), user function argument
  (u_fcall). Golden writes the same hier_path it writes for a known
  module (u_known, mon2: equal on the base), with no actual on the leaf;
  the head's actual in the elaborated view is the unknown module's
  module_inst. Not a system-task question: the brief's lead (H1 = a system
  task's argument) is the symptom. Rows: fsm_tb, simple_interface_tb,
  struct_tb (3). Surelog: CompileExpression's hier_path arm builds the
  path from the syntax, binding is late (no definition, no actual).
  Ours: ExprEmit.cpp `case ExpressionKind::Invalid` (no arm for it); the
  one writer of a path is the `HierarchicalValue` arm of the same switch.
- **M2, the TEXT of a path element** (cases/H2, H3). The HierarchicalValue
  arm builds the path from the expression's raw source text split at
  every `.`: an ESCAPED identifier (`\c.d`, `\c `) keeps its backslash and
  trailing blank and splits at a dot inside its name (H3 esc0, esc1, esc2,
  esc1_d), and a MACRO inside an index (`u[`IDX].s`, `u[`IDX + 1].s`,
  `g[`IDX].u.s`) keeps the macro's name, so the index is no number and no
  bit_select is written (H2 mac_a, mac_d, macop_a, genm_a). The same paths
  written with literal indices (lit_a, lit_d, op_a, op_d, gen_a) are equal
  on the base. Golden: each element is its token text (an identifier's
  value, `c.d`; the expanded index, `u[1]`). Rows: dotinid, mangle_1,
  t_gen_index (3).
- **M3, the number of an unnamed generate block** (cases/G). Surelog
  (DesignElaboration.cpp:1009-1036, 1126-1135, 1195-1209) counts, per
  parent instance or generate scope, every conditional or loop generate
  construct AND every unnamed `begin`/`fork` block reached from the scope's
  items without crossing a stop point (a block, a function or task
  declaration, a generate construct); a bare generate block
  (`begin : namedif2 ... end` in a generate region) is collected as a stop
  point and counts nothing. slang counts the generate constructs and the
  bare blocks (IEEE 1800-2017 27.6). The base models one case of it: a
  process whose statement is an unnamed block, at module scope only
  (ModuleEmit.cpp emitGenScopes, `unnamedStmtBlocks9`). Golden on the grid:
  g02, g03, g15 (counted, base right), g08, g18, g20 (blocks under a
  procedural if/case: counted, base wrong), g11, g12, g13 (inside an if,
  a named if and a loop generate block: counted, base wrong), g14, g19
  (function and task bodies: not counted), g16, g17 (a named block and
  blocks inside it: not counted). Rows: BUFR (blocks under an `if` of an
  `always`), t_tri_ifbegin (an `always @* begin` inside a generate block),
  t_gen_intdot2 (a bare named generate block) (3).
- **M4, a bare generate block in a generate region named by what it holds**
  (t_interface_gen5: golden gen_scope_array `my_intf`). One row.
- **M5, an empty generate block** (read_verilog_generate/top.v: golden
  writes no scope for `0 : begin end`). One row.
- **M6, the full name of a bit_select element of a path through a generate
  array in the elaborated clone** (t_var_xref_gen, t_interface_gen12).
  Two rows, strict only.
- **M7, the full name of a ref_typespec** (const3, t_cast, t_inst_signed):
  three owners, three different answers; three strict rows.

| mechanism | rows | nearest row (go+oo) | what stands after it |
|---|---|---|---|
| M1 unknown-instance path | fsm_tb, simple_interface_tb, struct_tb | fsm_tb (3) | unknown (read after the law) |
| M2 element text | dotinid, mangle_1, t_gen_index | dotinid (8) | element places (Surelog's columns of an escaped name) |
| M3 genblk count | BUFR, t_tri_ifbegin, t_gen_intdot2 | BUFR, t_tri_ifbegin (4) | t_gen_intdot2: a constant's parent |
| M7 ref_typespec full name | const3, t_cast, t_inst_signed | t_inst_signed (0) | t_cast: a typespec's place |
| M6 | t_var_xref_gen, t_interface_gen12 | t_interface_gen12 (2) | |
| M4 | t_interface_gen5 | (18) | |
| M5 | read_verilog_generate/top.v | (2) | |

Order taken: M1, M3, M2, then M7 if the seat's time allows.
