# Pass 880 (implementer): the place of an object, second pass

Base: the pushed head 4c64e98305 plus pass 876 as verified (scratch commit
458c94dac6). Pins: slang v12.3, Surelog and UHDM v2.3. Direction everywhere:
LHS, `-`, A, golden = Surelog; RHS, `+`, B = ours.

## Step 0: the rows on the base binary

Measured with the harness (`vg.sh --filter`, every golden a cache hit, both
modes) on the base's binary. Exit status of our binary 0 on every row. Key
distance = object keys (idlist23: kind, name, start line:col, parent kind and
name) only golden has / only ours has.

| row | mode | verdict | first difference (A golden / B ours) | keys |
|---|---|---|---|---|
| s:Verilator/t_preproc_ifdef.v | d | STRICT_NOTEQUAL col(42) | sys_func_call `$display` after `` `ifdef A<tab> `` 17:2 / 17:10 | 21/21 |
| s:Verilator/t_func_dotted.v | d | STRICT_NOTEQUAL col(4) | delay_control `#1` after `` `ifndef verilator `` 104:2 / 104:19 (and 129) | 2/2 |
| s:Icarus/ivltests/port-test4a.v | d,t | STRICT_NOTEQUAL line(3) | logic_typespec of port `a` declared twice: 14:7 (the second `input a;`) / 13:7 (the first) | 3/3 |
| s:Icarus/ivltests/port-test4b.v | d,t | STRICT_NOTEQUAL line(3) | the same for `output b;` twice: 16:8 / 15:8 | 3/3 |
| s:YosysTests/.../jtag_tap_spartan6.v | d,t | STRICT_NOTEQUAL line(7) | implicit logic_net `sel`: 43:26 (its first use, `assign shift = g_shift & sel;`) / 53:7 (the port connection `.SEL(sel)` that declares it) | 1/1 |
| s:Zachjs/basic/struct_shadow.sv | d,t | STRICT_NOTEQUAL line(84) | struct_typespec `StructD`: 4:9-4:49 (the typedef) / 137:15-137:22 (the type name of the last `input StructD e;` of a function) | 6/6 |
| s:Verilator/t_mem_multi_io2.v | d | STRICT_NOTEQUAL col(4) | array_typespec of `output wire [15:0] o34 [3:0];` 29:11 (at `wire`) / 29:16 (at the packed range) | 4/4 |
| s:Verilator/t_select_bad_range3.v | d | STRICT_NOTEQUAL col(1) | the same shape, 14:11 / 14:16 | 1/10 |
| s:Icarus/ivltests/pr820.v | d,t | STRICT_NOTEQUAL col(1) | constant 15 folded from `((1<<WADDR)-1)` 48:28-48:38 (the operand `(1<<WADDR)`) / 48:27-48:28 | 1/1 |
| s:Verilator/t_hierarchy_identifier.v | d | STRICT_NOTEQUAL endcol(6) | always / if_stmt / begin ending at `end : \0escaped___name` 33:31 / 33:26 | 0/0 |
| s:Verilator/t_inside.v | d | STRICT_NOTEQUAL endcol(466) | do_while of `` `checkh `` 36:7-36:323 / -36:321 (tokens after a `` `__FILE__ `` literal in a body) | 189/189 |
| s:Verilator/t_xml_tag.v | d | STRICT_NOTEQUAL endcol(4) | func_call `f(...)` with a 730-column escaped string 40:6-40:740 / -40:736 | 0/0 |
| s:Verilator/t_interface_nest.v | d | STRICT_NOTEQUAL col(4) | ref_obj `i2a` of `i2a.i1.var1` 46:15-46:17 (at `i1`) / 46:18-46:22 (at `var1`) | 4/4 |
| u:slang_issues/issue_1782_slang_fails_nested_token_paste_macro | d,t | CMP_NOTEQUAL decompile | golden an operation 49:27-49:33 where ours has a constant (pass 879's ground); place part: a multi-line body with a nested `define | 36/18 |

The Verilator rows are `-noelab` in testflags (NO_DATABASE): default only.
None of these rows is named in `results/moved_by_slang-v12.3-surelog-v2.3.txt`;
the pass 876 records (both READMEs) read the same first differences on the
pushed head, so neither slang v12.3 nor Surelog v2.3 moved them: they are open
rows of the gate's coverage on this matrix.

### The reductions (tools/probe/r11u880repro/cases/S, both views, base binary)

| cell | row | golden / base at the first difference | Surelog log |
|---|---|---|---|
| s01_ifdef_tab | t_preproc_ifdef | `$display` 5:2 / 5:10 | clean |
| s02_ifndef_endif | t_func_dotted | delay_control 4:2 / 4:19 | clean |
| s03_dup_input | port-test4a | logic_typespec 3:7 / 2:7 | `ERR:CP0346 Multiply defined net or variable "a"` |
| s04_dup_output | port-test4b | logic_typespec 4:8 / 3:8 | `ERR:CP0346` |
| s05_implicit_first_use | jtag_tap_spartan6 | logic_net `sel` 5:18 (first use) / 6:13 (the connection) | clean |
| s06_tf_input_typedef | struct_shadow | struct_typespec `T` 1:9-1:42 (the typedef) / 5:11-5:12 (the `T` of `input T e;`) | clean |
| s07_wire_unpacked_port | t_mem_multi_io2, t_select_bad_range3 | array_typespec 2:11 / 2:16 | clean |
| s08_folded_paren | pr820 | constant 15: 3:20-3:26 / 3:19-3:20 | clean |
| s09_escaped_end_label | t_hierarchy_identifier | always 3:4-6:31 / -6:26 | clean |
| s10_line_macro_body | t_inside (control) | `` `__LINE__ `` in the same body: STRICT_EQUAL on the base; the row's cause is the `` `__FILE__ `` literal, which a case may not hold | clean |
| s11_string_escapes | t_xml_tag | STRICT_EQUAL on the base: the simple escapes are not the cause (see the table of rows left) | clean |
| s12_iface_path | t_interface_nest | ref_obj `i2a` 10:15-10:17 / 10:18-10:22 | clean |

### The regrouping by mechanism

| mech | what golden does (Surelog step: a lead) | exporter function today | rows | nearest | after it |
|---|---|---|---|---|---|
| B. conditional directive cut from its line | the preprocessor writes the active text of the line without the directive (SV3_1aPpTreeShapeListener's conditional handlers) | `fileLineCol` reads `lineShifts`; no entry for a directive | t_preproc_ifdef, t_func_dotted (2) | t_func_dotted (2/2) | nothing seen on pass 876's trial build |
| L1. duplicate port declaration | the typespec of the LAST declaration | the port's typespec writer | port-test4a, port-test4b (4 rows) | | Surelog rejects the source (ERR:CP0346): not evidence, see below |
| L2. implicit net placed at its first reference | the implicit net stands at the first reference in the module's text | the implicit net writer (slang declares it at the port connection) | jtag_tap_spartan6 (2 rows) | 1/1 | |
| L3. a typedef's typespec re-placed by a subroutine port | every reference to the typedef binds to the typedef's struct_typespec at the typedef | a tf port declaration of a typedef type writes the shared typespec's place | struct_shadow (2 rows) | 6/6 | |
| C1. unpacked array of a net with a net type keyword | the array_typespec starts at the net type keyword | the array_typespec's start (the packed range) | t_mem_multi_io2, t_select_bad_range3 (2) | t_select_bad_range3 | |
| C2. folded expression's span | the folded constant spans the first operand | constant emission of a folded range bound | pr820 (2 rows) | | |
| C3. escaped end label | the end label's width is the escaped name's + 5 | end of the block at the label's end | t_hierarchy_identifier (1) | | |
| C4. `__FILE__` literal in a body | the literal's text length | ppIntrinsic160 | t_inside (1) | | no case possible |
| C5. a long escaped string | 4 columns wider | string literal end | t_xml_tag (1) | | |
| C6. hierarchical path's ref_obj | at the path's second name | hier_path emission (pass 877's writer) | t_interface_nest (1) | | pass 877's ground, measured last |
| N. nested test | the form of a constant | | issue_1782 (2 rows) | | pass 879's ground |

Order: B (the merge and law B, 2 rows), L2 and L3 (2 rows each), C1 (2
rows), then the rest as far as the budget of four laws goes. L1 is not a
target: both tools call the source illegal (IEEE 1800-2017 23.2.2.1 allows one
port declaration per port; Surelog ERR:CP0346, slang `-Wredefinition`), so
no cell of it is evidence.

## The merge: ppLineTextShift (a refactor, no law: no switch, byte-identical; the verifier's decision, v11u880repro)

The two tables that moved a column on one line, `lineShifts` (file lines,
key buffer and slang line, records `{column, delta}`) and `macroRepls` (the
lines of a one-line macro body, records `{start, end, delta, defLine}`), had
two readers: the file-line loop at the end of `fileLineCol` and the
same-line-formal window loop of `ppBodyLineCol160`, plus `macroArgShift`'s
own sum. They now have ONE reader, `UhdmExporter::ppLineTextShift(loc, line,
pos, from)` (include/UhdmExporter.h, src/UhdmExporter.cpp): a file location
sums the `lineShifts` records of its line whose column lies in `[from,
pos)`, a macro location sums the `macroRepls` records of its body line that
end at or before `pos` (the static helper `ppReplShift880`, which
`ppBodyLineCol160` calls for its window). The text that became dead: the
file-line loop of `fileLineCol`, the window loop of `ppBodyLineCol160` and
the tail sum of `macroArgShift` (all three replaced by calls). Measured
byte-identical: build 1 (merge and law B only) against the base on all 41
cells of this pass that law B does not move, both views; the neighbours'
3647 cells below move only where a law of this pass moves them.

A law that cuts text from a line adds a record to one table; law B is the
first that does so under the merged reader.

## The laws

| law | switch | site | what golden does |
|---|---|---|---|
| § condDirectiveCutFromLine880 (B) | R11U880_CONDDIRCUT_OFF | `buildMacroExpansions` (src/UhdmExporter.cpp): a record in `lineShifts` per directive | Surelog's preprocessor does not forward `ifdef`, `ifndef`, `elsif`, `else`, `endif`, `undef`, `undefineall` to the parser text (SV3_1aPpTreeShapeListener: they have no `forwardToParser`), so the text after one on its line moves left by the directive's width (and by the inactive text when the directive ends an inactive branch); `timescale`, `resetall`, `begin_keywords`, `pragma`, `line` and the other forwarded directives keep their text |
| § portArrTsAtNetKeyword880 (A) | R11U880_PORTARRKW_OFF | `portArrTsStart880` (src/ModuleEmit.cpp), called at the three array_typespec start sites of a port (materializeDefNetTs deferred arm, the write-phase arm, emitPorts' inline arm) | the array_typespec of a port declared `wire [..] p [..]` (a net type keyword over an implicit data type, ANSI or not) starts at the net type keyword; with a data type keyword (`wire logic`) it starts at the data type, without a net type at the packed range (slang's place) |
| § implicitNetAtFirstRef880 (L) | R11U880_IMPNETFIRSTREF_OFF | `implicitNetFirstRef880` (src/ModuleEmit.cpp), the definition view's implicit net placement in `emitModuleDef` | Surelog's module compile meets the names in the order of the module items and writes the implicit net at the first one it meets: a continuous assignment or a procedural block of the module written before the connection that declares it in slang; a reference inside a generate block does not count; the elaborated view has its own law (pass 873's elabImplicitNetAnchor873) and is not moved |
| § tfNonAnsiFormalNoWrite880 (T) | R11U880_NONANSIFORMAL_OFF | `lastFormalTok155` (src/UhdmExporter.cpp), pass 155's list of writers of a $unit aggregate typedef's place | compileTfPortList's populateCoreMembers runs on the ANSI port list only; a formal declared in the subroutine's body (`task t; input T e;`) is no writer, so the typedef stays at the typedef (or at the last ANSI writer) |

`R11U880_OFF` switches all four off. Each switch, and `R11U880_OFF`, gives
the base's bytes on every cell its law moves, both views (171 runs, all
SAME).

## The grids (tests/probe/r11u880repro/cases/<grid>, tools/probe for residues)

Both views, the base binary (P) against the patched one (N), every golden
from the pinned Surelog (the cell runner, all Surelog logs clean).

- B (law B, 23 cells here plus pass 876's 16 under tools/probe/r11u876repro/cases/B):
  wrong on the base and equal after, both views: 876's b01-b07, b11, b13,
  b15-b17; b20-b23, b27, b30-b32, b34-b37, b39, b40, b42, b43, S s01, s02.
  Equal on the base and the same bytes after: 876's b09 (resetall), b10
  (timescale), b12 (own line), b14 (define body); b25, b26, b38 (in a macro
  body), b33 (pragma), b41 (begin_keywords). Surelog rejects b24 (a
  directive in a macro's actual argument: PP0110), b28 (default_nettype
  followed by code) and b29 (celldefine followed by a module): removed, not
  evidence.
- A (law A, 18 cells): wrong and equal after: a01, a04, a06, a10, a13
  (`tri`), a14 (no packed range), a17 (two ports), a18 (two unpacked
  dimensions); equal and the same bytes: a02, a07, a09, a11 (body
  declarations), a03 (no net keyword), a05 (`logic`), a08 (`reg`), a12
  (`wire logic`: golden at `logic`), a16 (ANSI `var logic`). Residue a15.
- L (law L, 12 cells): wrong and equal after: l01 (an assignment before the
  connection), l03 (always), l06 (two assignments), l08 (inside a
  concatenation), l11 (initial); equal and the same bytes: l02 (the
  connection first), l04 (a gate terminal first), l05 (another instance's
  input first), l07 (generate-for), l09 (no earlier use), l10 (generate-if),
  l12 (a connection inside an operation first).
- T (law T, 15 cells): wrong and equal after: t01 (task input), t02
  (function input), t04 (the port only), t05 (two tasks: golden at the
  typedef, the base at the last formal), t10 (output), t12 (an ANSI formal
  before a body one: golden at the ANSI one), t14 (a union), t15 (a $unit
  function); equal and the same bytes: t03 (ANSI), t06 (a package typedef),
  t07 (an enum), t09 (a local variable), t13 (a body formal before an ANSI
  one). Residues t08, t11.

Right on the base and wrong after: 0 cells. Cells where our patched output
holds an object key (idlist23) that neither golden nor the base has: 0 (every
patched cell either reads STRICT_EQUAL or reads the base's bytes).

## Neighbours (base against patched bytes, no golden, both views)

The cells of passes 100, 119, 125, 146, 155, 160, 166, 170, 181, 188, 223,
299, 402, 416, 449, 548, 589, 738, 751, 842, 843, 858, 865, 873, 876 (r and
v, tests/probe and tools/probe): 3647 cells, 7294 runs, 7234 SAME, 30 with
no database on either binary, 30 DIFF. The DIFF runs: pass 876's 14 B cells
above, and three cells read against golden, each wrong on the base and
STRICT_EQUAL after in both views: tests/probe/v11u155repro/cases/NA/u04
(`input wire a [2];`, law A), tests/probe/v11u223repro/cases/A/a20_include_macro
(`` `ifdef NOPE int `else UVM_FILE `endif `` inside a formal list, law B),
tools/probe/v11u873repro/cases/A/an14_out_conn (an assignment before the
connection, law L). The two tests/probe cases are open rows of the probe
baseline (STRICT_NOTEQUAL): conversions. No death, no exit status that
differs between the binaries.

## The rows after the laws (vg.sh on the patched binary, goldens cached)

| row | mode | after | law |
|---|---|---|---|
| Verilator/t_preproc_ifdef.v | d | CMP_EQUAL, strict equal | B |
| Verilator/t_func_dotted.v | d | CMP_EQUAL, strict equal | B |
| YosysTests/.../jtag_tap_spartan6.v | d, t | CMP_EQUAL, strict equal | L |
| Zachjs/basic/struct_shadow.sv | d, t | CMP_EQUAL, strict equal | T |
| Verilator/t_mem_multi_io2.v | d | CMP_EQUAL, strict equal | A |
| Verilator/t_select_bad_range3.v | d | CMP_EQUAL, strict equal | A |
| the other eight rows and issue_1782 | | unchanged (issue_1782: the same bytes in both modes) | |

Six tests, eight rows.

## The stages before the gate (the patched binary, heavy.sh)

- uhdm2rtlil: regressions=0 conversions=2 (issue_329_double_backtick_in_macros,
  both modes: pass 876's, equal in the base's control sweep and the same
  bytes from the base binary). issue_1782's bytes do not move.
- surelog: regressions=0 conversions=23: the eight rows above, and fifteen
  that are equal in the base's control sweep (pass 876's: mem1, udp_lfsr,
  OBUFDS_GTE3, OBUFDS_GTE3_ADV, synth_anlogic_fsm, write_smt2_fsm,
  write_smv_fsm in both modes, t_func_lib_sub default).

Prediction for the gate: surelog and uhdm2rtlil as above; probe
regressions=0 with the conversions of v11u155repro NA/u04 and v11u223repro
A/a20_include_macro (and pass 876's), this pass's 65 cases new; svtests
regressions=0.

## The gate (final binary, stages probe, surelog, uhdm2rtlil, svtests: exit 0)

- probe: regressions=0 conversions=13 changes=3 only-fresh=134. Ours: the
  two predicted (v11u155 NA/u04, v11u223 A/a20_include_macro) and nine the
  neighbour list did not hold: r11u162verify naa/a05_child_generated,
  r11v169repro gc/gw01, gw03, gw04, gw05, gw08, gw09, v11u495repro
  SZ/a09_nonansi (law A), v11u236repro E/e15 (law B). r11u160repro MA/m04
  and v11u418repro VN/vn02 are pass 876's (equal in the base's control).
  The three changes are law A's and each comes closer to golden (cell runner,
  both views, fewer diff lines, no object key that neither golden nor the
  base has): r11u182verify G/g01, G/g04 col(3) to col(1), r11v169repro
  gc/gw10 col(3) to fullname(2). What is still left in g01 and g04 is the
  second ANSI port that inherits its header (`output wire [3:0] a [2], b
  [2]`): golden starts b's array_typespec at the inherited `wire` (6:20),
  ours at its packed range (6:25). That is a residue clause of law A for a
  later pass. gw10 then shows a fullname difference of pass 169's ground.
  Evidence: 4 deaths, all listed in results/known_deaths.txt (slang's).
- surelog: regressions=0 conversions=23 (as predicted).
- uhdm2rtlil: regressions=0 conversions=2 (as predicted, pass 876's).
- svtests: regressions=0 conversions=0 changes=0.

## The content scan (the gate against the base's control sweep, 2 jobs)

Content moved in 88 databases: the 65 new cases of this pass (ONLY_SWEEP),
the probe conversions and changes above, the eight converted surelog rows,
and one open row: Verilator/t_interface_modport.v (default, CMP_NOTEQUAL at
an unrelated decompile difference before and after). In that row law B moves
the module_inst `c2` from 42:37 to 42:2 and `c4` from 49:39 to 49:2
(`` `ifdef VERILATOR counter_ansi `else counter_nansi `endif c2 (...) ``), and
golden holds both new keys. The key distance goes from 6/45 to 4/43, with no
key that neither golden nor the base has. No uhdm2rtlil row's bytes moved.

## The rows left (residues), with their minimal sources

| row | minimal source | mechanism | whose |
|---|---|---|---|
| port-test4a, port-test4b (4 rows) | S/s03, s04: `input a; input a;` | golden's typespec is the second declaration's; both tools call the source illegal (Surelog ERR:CP0346) | not evidence; not a target |
| pr820 (2 rows) | S/s08: `reg [3:0] mem[0:((1<<W)-1)];` | golden's folded constant 15 spans the first operand `(1<<W)` 3:20-3:26, ours the open parenthesis 3:19-3:20 | a fold's span (pass 879's ground) |
| t_hierarchy_identifier (d) | S/s09: `end : \0escaped___name` | golden's block ends 5 columns later (the escaped label's trailing space and width) | open; measured only |
| t_inside (d) | none (the row's cause is a `` `__FILE__ `` literal in a macro body; S/s10 with `` `__LINE__ `` is equal) | the literal's length in the expanded line | a case may not hold `__FILE__` |
| t_xml_tag (d) | none: S/s11 (the simple escapes) is equal on the base | a 730-column string literal 4 columns wider in golden; cause not found | open |
| t_interface_nest (d) | S/s12: `assign i2a.i1.var1 = 1;` | golden's ref_obj `i2a` at `i1` (10:15-10:17), ours at `var1` | the hierarchical path writer (pass 877) |
| issue_1782 (2 rows) | | a constant where golden has an operation (decompile); the place part did not move | pass 879 |
| (cells) A/a15 | `output [7:0] o [1:0]; wire [7:0] o [1:0];` | golden's array_typespec is the port declaration's 2:11, ours the body's 3:9 | another "which declaration" cause |
| (cells) T/t08 | `typedef logic [3:0] T;` with `input T e;` in a task body | ours writes a copy of the typedef at the formal 5:11, golden at the typedef 1:9 | the vector typedef clone of the formal (TaskFuncEmit, law 223's site) |
| (cells) T/t11 | a module-local struct typedef named by a body formal | golden 2:11 the typedef, ours 5:11 | another writer than pass 155's list |

Surelog rejects b28 (`` `default_nettype wire `` followed by code on its
line) and b29 (`` `celldefine `` followed by a module on its line) with
syntax errors, and b24 (a directive inside a macro's actual argument) with
PP0110; slang accepts all three. Whether the LRM allows the first two (a
directive followed by text on its line) was not decided here: a possible
Surelog bug, not recorded further.
