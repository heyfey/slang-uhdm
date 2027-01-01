# Pass 880 (verifier): the place of an object, second pass

Base: the pushed head f33ea0ec70 (every pass up to 876). Pins: slang v12.3,
Surelog and UHDM v2.3, uhdm2rtlil v0.71.5. The implementer's patch applied
with `git apply -3` by the master (no conflict); `rebased.bin` has the md5 of
the implementer's `final.bin` (d96ff3be), so the implementer's numbers were
measured on exactly these sources. Direction everywhere: LHS, `-`, golden =
Surelog; RHS, `+` = ours.

## Verdict

| law / change | verdict | site | the rule written twice? |
|---|---|---|---|
| the merge `ppLineTextShift` (+ `ppReplShift880`) | ACCEPT AS A REFACTOR, NOT A LAW: the paragraph sign and its two CLAUSES lines are taken out | include/UhdmExporter.h, src/UhdmExporter.cpp (`fileLineCol`, `ppBodyLineCol160`, `macroArgShift`) | no: it is the one reader of the two tables; the three loops it replaced are gone |
| § condDirectiveCutFromLine880 | ACCEPT-WITH-FIX (§ condDirectiveEscNameAbstain880v) | `buildMacroExpansions`, one record per directive in `lineShifts` | no: an entry of the one table, read by the one reader; pass 876's own `ppLeadPasteDropped876` writes the other table |
| § portArrTsAtNetKeyword880 | ACCEPT | `portArrTsStart880`, asked at the three writers of a port's array_typespec start | no: one function for the three writers |
| § implicitNetAtFirstRef880 | ACCEPT-WITH-FIX (§ implicitNetTfBodyFirst880v) | `implicitNetFirstRef880` (emitModuleDef, the definition view) | no: pass 873's elabImplicitNetAnchor873 is another rule (the elaborated view, the keepers only), see below |
| § tfNonAnsiFormalNoWrite880 | ACCEPT | pass 155's `lastFormalTok155` list of writers | no: the list of writers is one list, now "the ANSI formals" |

## (a) The merge is a refactor

- Zero moved bytes, measured: `rebased.bin` with `R11U880_OFF=1` against the
  base's binary (`pristine.bin`) on every case of the probe directories of
  the passes whose laws read `lineShifts` or `macroRepls` or stand in the
  functions the pass touches (100, 119, 125, 130, 146, 155, 160, 162, 166,
  169, 171, 176, 182, 185, 223, 236, 404, 416, 495, 872, 873, 876; r, v and
  r11v, tests/probe and tools/probe): 2972 cells, both views, 5944 runs: 5834
  SAME, 110 with no database on either binary, 0 DIFF, the same exit status on
  every run. The same with the verified binary (`R11U880_OFF=1
  R11V880_OFF=1`): see "Switch-off identity".
- Read: the three replaced loops and the reader sum the same records under
  the same conditions (`fileLineCol` already built the tables before its
  last step, `macroArgShift`'s position is always a macro location, the
  `ppBodyLineCol160` window keeps its `[from, pos)` bounds).
- Direct reads of the two tables that are left (src/UhdmExporter.cpp), each
  not a column sum of one position, so no call of the reader:
  `ppBodyLineCol160` finds the body's `macroRepls` entry (`rit`) to walk the
  formals of a multi-line actual and then calls `ppReplShift880`; the builder
  `buildMacroExpansions` writes and sorts both tables (the `lineShifts`
  records of a top-level call and the 880 records; the `macroRepls` records
  and their two later passes that read earlier records of the same body to
  anchor nested ones). No other reader exists (`grep -n 'lineShifts\|macroRepls'
  src include`).
- So it is a refactor (AGENTS.md: exporter logic refactored while the gate
  stays clean): no paragraph sign in the four comments, no CLAUSES lines; the
  implementer's README heading is changed the same way. The law index has no
  law `ppLineTextShift880` any more.

## (a) The tables of the laws (golden / base / patched), both views

### § condDirectiveCutFromLine880: directive x where it stands

Golden's rule: the directives Surelog's preprocessor does not forward
(`ifdef`, `ifndef`, `elsif`, `else`, `endif`, `undef`, `undefineall`) are
written as nothing in the line, so the text after one moves left by its
width, and a directive that ends an inactive branch takes the branch's text
of that line with it; the forwarded ones keep their text.

| cell | where | golden / base / patched |
|---|---|---|
| r11u880 B b20-b23, b27, b30-b32, b34-b37, b40, b42, b43, 876 B b01-b07, b11, b13, b15-b17 | after code, before code, two on a line, nested, inactive text, `undef`, `undefineall`, a `line` after it, the next line, a generate view | wrong on the base, equal after |
| VB/vb01 | an object that spans an inactive `else` branch (end column) | equal after |
| VB/vb02 | an inactive branch that holds NEWLINES inside a statement (end line and column) | equal after (the line from pass 160's inactive-region law, the column from this one) |
| VB/vb03, vb15 | two nested active, three on a line | equal after |
| VB/vb04 | after a macro call on the same line (both tables' records on one line) | equal after |
| VB/vb05, vb14 | `` `timescale `` / `` `resetall `` (forwarded) then `` `ifdef `` on the same line | equal after |
| VB/vb06 | an inactive `ifdef` between two tokens of one statement (only `;` after it) | equal on the base, the same bytes |
| VB/vb07 | the inactive text starts on the line before, `` `endif `` then code | equal after |
| VB/vb08 | in an ANSI port list | equal after |
| VB/vb10, vb11 | an inactive `else`, an `elsif` chain | equal after |
| VB/vb12 | `` `endif // comment `` | equal after |
| VB/vb13, vb18 | inside a procedural `begin`, inside a generate `begin` | equal after |
| VB/vb16, vb17 | `` `undef `` then `` `ifdef ``; tabs | equal after |
| VB/vb20, vb21 | a plain macro name (vb09's pair); an escaped identifier of the code after the directive | equal after |
| VB/vb09, vb19 | the MACRO NAME of the directive is an escaped identifier (`` `ifdef \A+ ``, `` `undef \Q+ ``) | golden `assign b` at 3:8, base 3:24, the implementer's 3:14: a place neither has. Fixed: § condDirectiveEscNameAbstain880v, the line gets no record (base bytes), a residue |
| 876 B b09, b10, b12, b14, 880 b25, b26, b33, b38, b41 | `resetall`, `timescale`, own line, in a `define` body (one-line and multi-line), `pragma`, `begin_keywords` | equal on the base, the same bytes (the body cells are the abstention: slang's body tokens carry no directive trivia) |
| b39 | after a lone carriage return | equal after; bytes checked with `od -c` (`;\r`ifndef`), shipped with `git diff --binary` |

Directives not measured in a cell: `include` (the cell runner compiles one
file), `protect`, `unconnected_drive`; they are forwarded or replaced by
Surelog and the law writes no record for them (its switch lists the seven
kinds above only). What Surelog rejects: `` `celldefine `` followed by code on
its line (PP0106 "unexpected 'module'"): legal by IEEE 1800-2017 22.10 (the
LRM asks a line of its own only for `include`, 22.4), an internal record of a
Surelog bug. `` `default_nettype wire module m ...;`` on one line: Surelog
ACCEPTS my cell (the implementer's b28 put other code there). A directive
inside a macro's actual argument (PP0110): 22.5.1 does not say that a
directive may stand in an actual; not decided, no record, no evidence.

### § portArrTsAtNetKeyword880: declaration x view (array_typespec start)

Golden's rule: a port's array_typespec starts at the first token of the
port's written type, which is the net type keyword when the data type is
implicit; a written data type (keyword or a typedef name) starts it at the
data type.

| cell | declaration | golden / base / patched |
|---|---|---|
| 880 A a01, a04, a06, a10, a13, a14, a17, a18 | `output wire [15:0] o [1:0]` ANSI and not, input, `wire signed`, `tri`, no packed range, two ports, two unpacked dims | at `wire` / at the range / at `wire` (equal) |
| VA/va04, va05, va08-va13, va15, va16 | `wor`, the net keyword from a MACRO, a parameter dimension, `wire signed` without a range, a PROGRAM port, a module instantiated twice, the header split over two lines, non-ANSI `wor signed`, `inout tri`, a list of a `wire` and a plain port | equal after, both views |
| VA/va07 | the port of a module instantiated in a generate-for (3 iterations) | equal after, both views |
| VA/va03 | `input wire T a [2]` (a typedef) | golden at `T` 2:22 = base = patched (the law abstains: the data type is written) |
| 880 A a12 | `input wire logic [7:0] i [1:0]` | golden at `logic` = base = patched |
| VA/va14, 880 a02, a07, a09, a11 | a net declared in the body that is no port (`wire [3:0] w [2];`) | equal on the base, same bytes: not a port, no fourth writer |
| VA/va06 | an INTERFACE port `interface I (input wire [3:0] a [2])` | golden writes no array_typespec for it (CMP_FAIL of another cause, the same bytes): no fourth writer to ask |
| VA/va01 | ANSI `output wire [3:0] a [2], b [2]` (b inherits the header) | golden a and b at 1:18 (`wire`); base both at 1:23; patched a 1:18, b 1:23 (the base's place, unchanged): the law's predicate reads b's own header (an ImplicitAnsiPort without a net keyword) and abstains; a residue of a later clause, closer (diff lines 16 to 8) |
| VA/va02 | non-ANSI `output wire [3:0] a [2], b [2];` | golden a at 2:10 and NO array_typespec for b (67 objects against our 77, CMP_FAIL of another cause); patched a and b at 2:10 (one declaration, one header); the key of b is the base's surplus object moved to its header's keyword, no object added |
| 880 A a15 | non-ANSI port redeclared in the body | the abstention, golden at the port declaration |

A function argument cannot carry a net type; a UDP port has no unpacked
dimension. The three sites are the three writers of a port's array_typespec
start: the definition net's deferred arm (`materializeDefNetTs`), the top
ports (`emitTopPorts`) and `emitPorts`' inline arm.

### § implicitNetAtFirstRef880 (+ § implicitNetTfBodyFirst880v): where an implicit net stands

Golden's rule, the definition view: the implicit net stands at the first
reference in the module's own subroutine bodies (tasks and functions, in
text order, wherever they are written), else at the first reference in the
module's continuous assignments and procedural blocks before the connection
or terminal that declares it, else there. Generate blocks, net declaration
assignments and variable initializers do not count. The elaborated view
(pass 873) places the ELABORATED net at its first keeper (a gate terminal or
a bare-name connection) only: another walk of other syntax, so two laws. A
pair that shows the two views differ: 873's N n01 (`assign b = ...; or g(z,
a, b);`: the elaborated net at the gate) against 880's L l01 (the definition
net at the assignment).

| cell | golden | base | implementer | verified |
|---|---|---|---|---|
| L l01, l03, l06, l08, l11; VL vl02 (always_comb, nested), vl03 (final), vl04 (event control), vl05 (`assign #1`), vl06 (two modules), vl08 (`default_nettype tri`), vl10 (a gate declares it), vl11 (two levels), vl14 (LHS of a later assign), vl15 (an input connection), vl16 (a parameterized module) | at the assignment / block | at the connection | equal | equal |
| VL/vl01, vl20 | a function before the instance: at the function's reference | connection | connection (NOTEQUAL) | equal |
| VL/vl17, vl27, vl28, vl31 | a function AFTER the instance (and after an assignment): at the function | connection | connection / the assignment (vl28: 5:13 is the connection; the implementer wrote the assignment's place in vl24) | equal |
| VL/vl24 | assignment, function, connection: at the FUNCTION 6:28 | 7:13 | 5:18, the assignment: a place neither golden nor the base has (a break) | equal |
| VL/vl25 | three functions, the second and third name it: at the second 8:30 | 7:13 | 7:13 | equal |
| VL/vl18, vl26 | a task: at the task's reference | connection | connection / assignment (vl26: a break like vl24) | at the task (CMP_FAIL of another cause, diff lines 16 to 12, 18 to 12) |
| VL/vl29 | connection, then assignment: at the connection | equal | equal | equal (vl28's pair) |
| VL/vl30 | a function inside a generate block: at the assignment | connection | assignment | assignment (the d view CMP_FAIL of another cause) |
| VL/vl12, L l07, l10 | only in / from a generate block | connection, equal on the base, same bytes | | |
| VL/vl19 | `wire w = g & sel;` before: at the connection | equal, same bytes | | |
| VL/vl21 | `logic v = sel;` before: at the connection (CMP_FAIL of another cause) | same bytes | | |
| VL/vl09 | the reference is a macro's expansion: golden at the reference 6:18 | connection | abstains | abstains (residue) |
| VL/vl07, vl13 | an instance array; initial + always + an implicit `assign w` | CMP_FAIL of other causes, closer (19 to 11, 18 to 12 diff lines) | | |

### § tfNonAnsiFormalNoWrite880: typedef kind x where x the formal

Golden's rule: the writers of a $unit aggregate typedef's place are exactly
the ANSI formals (the last one compiled wins); a formal declared in the
subroutine's body, of any direction, is no writer.

| cell | typedef / formal | golden / base / patched |
|---|---|---|
| 880 T t01, t02, t04, t05, t10, t12, t14, t15 | struct / union, task and function, input and output, ANSI before body | wrong, equal after |
| VT/vt01, vt02, vt03, vt04 | a function's body `output`, a task's `inout`, `ref` (automatic), `input T e, f;` | wrong, equal after |
| VT/vt06 | body, ANSI, body (three tasks): at the ANSI one | wrong, equal after |
| VT/vt08 | a task of an interface | wrong, equal after |
| VT/vt09, vt12, vt13 | no signal of the type; a $unit task; a function with return type T | wrong, equal after |
| VT/vt07 | `input var T e;` | CMP_FAIL of another cause, closer (29 to 19) |
| VT/vt05, vt10, vt11, 880 t03, t06, t07, t13 | a typedef of a typedef, a union with an ANSI formal after, a package import, ANSI, a package typedef, an enum | equal on the base, the same bytes |
| 880 T t08 / t11 | a vector typedef / a module typedef | residues (other writers) |

"A formal in the body is no writer" is the complement of the positive rule
"the ANSI formals write": the list of pass 155 now holds exactly golden's
writers among the subroutine formals. Two abstentions of four typedef kinds
are other writers (the vector typedef's clone at the formal, TaskFuncEmit;
the module typedef), not clauses of this law's predicate.

## The attack grid and what all cells share

94 cells of mine (VA 16, VB 21, VL 31, VT 13, E 2, X 5 after pruning the
bisection cells) plus the implementer's 78, both views. Shared by every cell
and flipped where it matters: one file (an included file not measured),
`module m` the top (a program and an interface in va10, va06, vt08), one
instance (va11, vl06), plain names (escaped names in vb09, vb19, vb21), no
macro (vb04, va05, vl09), spaces (tabs vb17, a lone CR b39).

Right on the base and wrong after: 0 cells. Cells where the patched output
has an object key (kind, name, place, parent) that neither golden nor the
base has, both views: on the implementer's binary 6 (vb09 d and e: the
escaped directive name; va02: b's surplus typespec moved; vt09: the
typespec at golden's place with the base's missing parent); on the verified
binary: vb09 and vb19 give the base's bytes; va02 and vt09 are the base's own
objects moved to golden's place (not an added object). vl24 and vl26 (the
implementer's net at a place neither golden nor the base has) are equal or
at golden's place.

## Switch-off identity

- The verified binary with `R11U880_OFF=1 R11V880_OFF=1` against
  `pristine.bin`, and with `R11V880_OFF=1` alone against `rebased.bin`
  (the implementer's), on my 94 cells and the implementer's 78, both views:
  362 runs SAME, 2 with no database on any binary, 0 DIFF. On the 2972
  neighbour cells, both views (5944 runs each): all off against pristine
  5834 SAME, R11V880_OFF against the implementer's 5834 SAME, the verified
  binary against the implementer's 5834 SAME (my two fixes move no
  neighbour), 110 with no database on any binary, the same exit status on
  every run.

## (b) The rows left

| row | first strict line on the base | mechanism | minimal source |
|---|---|---|---|
| Icarus port-test4a.v, port-test4b.v (d, t) | differ:line(3): logic_typespec of `a` 14:7 / 13:7 | golden takes the SECOND of two `input a;` declarations. Surelog: `[ERR:CP0346] ...:3:7: Multiply defined net or variable "a"` and still writes the database; the cache holds it as `OK` and the gate compares it. slang: `warning: redefinition of 'a' [-Wredefinition]`, an error by default made a warning by the accept option `-Wno-error=redefinition`. The test's own comment: "Duplicate port declarations should generate an error". IEEE 1800-2017 23.2.2.1: a port declared in a port declaration is declared; a second declaration of the same name in the same scope is a redeclaration (3.13). The decision to keep comparing it is the master's | r11u880 S/s03, s04 |
| Icarus pr820.v (d, t) | col(1): the folded constant 15 of `((1<<WADDR)-1)` 48:28 / 48:27 | the span of a folded constant (pass 879's ground) | S/s08 |
| Verilator t_hierarchy_identifier.v (d) | endcol(6): always / if_stmt ending at `end : \0escaped___name` 33:31 / 33:26 | golden ends an object that ends at an ESCAPED identifier at the identifier's start column + the name's length + 6 (pass 604's width of every escaped identifier), also a block's begin label (named_begin 4:42) and end label; ours ends it at the lexeme's end. The master's cell `\blk+0` (10:30 / 10:24) is the same. Not three lines at one writer (it is the end of every span through setLoc); not written | E/e01 (plain label, equal) / e02 (escaped, always 6:28 / 6:23) |
| Verilator t_inside.v (d) | endcol(466) | a `` `__FILE__ `` literal in a macro body (the path's length) | no case may hold `__FILE__` |
| Verilator t_xml_tag.v (d) | endcol(4): func_call 40:740 / 40:736 | FOUND: a string literal that holds a BACKTICK is preprocessed again by Surelog (SV3_1aPpTreeShapeListener::enterString calls evaluateMacroInstance on its text), and there a backslash run that ends at a space (`\x1f ` of the row's string) is lexed as an ESCAPED IDENTIFIER and written `#~@x1f#~@`: 4 columns more for everything after it on the line | X/z1 `$display("\a b`c");` (constant 2:20-2:32 / -2:28) against z2 (no backtick) and z3 (no space after `\a`), both equal; X/x06 the row's string, x09 its prefix up to the backtick |
| Verilator t_interface_nest.v (d) | col(4): ref_obj `i2a` 46:15 / 46:18 | the hierarchical path's first ref_obj at the next name (pass 877's writer) | S/s12 |
| uhdm2rtlil issue_1782 (d, t) | CMP_NOTEQUAL decompile | pass 879's ground; its bytes do not move | |

## Slips (mine)

- Two edits of src/ModuleEmit.cpp (the § implicitNetTfBodyFirst880v
  visitor) were made with a Python exact-string replacement instead of the
  Edit tool (the result is the same text; every other edit with the Edit tool).
- One wait wrapped `build.sh` in `timeout 170` (it was still waiting for the
  build lock and compiled nothing; the next build.sh run built nothing new).
- One grid call ran with no case (the cell runner then ran its default,
  pass 589's cells, into my scratch).

## Prediction (written before the gate)

- probe: regressions=0; conversions = the implementer's 11 earlier cases
  (v11u155 NA/u04, v11u223 A/a20_include_macro, r11u162verify naa/a05,
  r11v169 gc/gw01, gw03, gw04, gw05, gw08, gw09, v11u495 SZ/a09_nonansi,
  v11u236 E/e15); changes = 3 (r11u182verify G/g01, G/g04, r11v169 gc/gw10);
  fresh = the implementer's 65 cases and my 66. My two fixes move no case of
  the 2972 neighbour cells (measured), so no other mover.
- surelog: the 8 conversion lines (t_preproc_ifdef, t_func_dotted,
  t_mem_multi_io2, t_select_bad_range3 default; jtag_tap_spartan6,
  struct_shadow both modes), nothing else.
- uhdm2rtlil: no mover. svtests: no mover.

## The gate (verified binary, stages probe, surelog, uhdm2rtlil, svtests)

`tests/sweep.sh --corpus "probe surelog uhdm2rtlil svtests"` through
heavy.sh on the frozen verified binary (md5 c76c07be): exit 0; golden cache
18895 of 18896 runs served.

- probe: regressions=0 conversions=11 changes=3 only-fresh=131
  only-committed=0: exactly the predicted 11 conversions and 3 changes
  (g01, g04 col(3) to col(1); gw10 col(3) to fullname(2)); 131 fresh = 65
  of the implementer and 66 of mine, every one EQUAL.
- evidence census: runs=147564 deaths=4 exit5=4 (signal 0, timeout 0), the
  four known deaths inside pinned slang of results/known_deaths.txt; no death
  the base does not have.
- surelog: regressions=0 conversions=8 changes=0: the 8 predicted lines.
- uhdm2rtlil: regressions=0 conversions=0 changes=0.
- svtests: regressions=0 conversions=0 changes=0 (the one TIMEOUT,
  uvm_tb_build_ss_tb, is a TIMEOUT in the baseline and in the control).

Movers against the prediction: none outside it.

## The content scan (the gate against control/base876, two jobs)

77017 pairs compared (every probe case, every suite row the stages keep,
the uhdm2rtlil and sv-tests rows, UVM rows among them): 76861 STRICT_EQUAL,
2 RAW_STRICT_EQUAL (the known scan noise), 131 ONLY_SWEEP (the new cases),
23 STRICT_NOTEQUAL: the 14 probe movers, the 8 converted suite lines and one
open row, Verilator/t_interface_modport.v (default). Read against its own
golden by object keys: golden/ours 6/45 on the base, 4/43 after; the two
moved keys are module_inst `c2` 42:37 to 42:2 and `c4` 49:39 to 49:2 (law B,
`` `ifdef VERILATOR counter_ansi `else counter_nansi `endif c2 (...) ``),
both golden's; no key neither golden nor the base has; the strict
comparator's first line (a decompile of `c_data`) and its 31 lines are the
same before and after. No uhdm2rtlil row and no sv-tests row moved (the
UVM rows byte-identical in content).

## Landing check (master, land-change 1a)

The verified patch moved onto the head that holds passes 877 and 878
and, under it in the same landing, pass 879 as verified (the verifier's
base held none of the three) without a conflict; the base binary of
this check is the landing build of pass 879, both views, the collection
on. include/UhdmExporter.h and src/UhdmExporter.cpp hold exactly the
verifier's delta, and src/ModuleEmit.cpp holds it on top of pass 879's.
The case with a lone carriage return (`B/b39_after_lone_cr`) has the
verifier's bytes.

Held-out cells of the master (`landing/z01` to `z04`): conditional
directives inside a line, with active and inactive text beside them
(z01); ports declared again in the body (z02); columns after macros
with arguments, `inside` and a hierarchical name (z03); a shadowed
struct typedef and an interface port (z04). z01 differs by a column on
the base and is STRICT_EQUAL on the patched binary in both views (the
dump lines outside golden go from 108 to 4 and from 116 to 2: what is
left are parents); z02, z03 and z04 are STRICT_EQUAL on both binaries
in both views, with the same bytes.

Deaths: the patched binary was run on every source of the pass's four
directories (170 sources) in both views: every run exits 0.

Held cells (the landing cells of the earlier passes, 340 and 342 a
view): every one writes the same bytes before and after in each view.
`v11u844repro/landing/z04` has no database on either binary.

Own cells (166 a view): the 131 gated cases are STRICT_EQUAL after in
both views (34 before). Of the 35 evidence cells 8 are STRICT_EQUAL
after in the definition view (5 before) and 11 in the elaborated view
(7 before); the others are the residues the two READMEs name. By
object keys 210 cell views are nearer golden, 116 the same. Three
cells hold, in both views, one key that neither golden nor the base
has, each an object of the base at another place and none an added
object: `T/t04_port_only` and `VT/vt09_no_signal` (both STRICT_EQUAL:
the key that differs is the parent's) and `VA/va02_nonansi_list` (the
verifier's named residue: golden writes no typespec for the second
name of a non-ANSI list, and the base's surplus object moves to the
net keyword; keys only ours has 13 before, 12 after). No other cell
view holds a reached object above golden's and the base's count.

### The landing gate

One gate for pass 879, which landed in the commit before, and this
pass: the landing binary holds both, all five stages, exit 0:

    probe       regressions=0 conversions=11 changes=3 only-fresh=244 only-committed=0
    evidence    runs=148854 deaths=4 (the four listed, inside slang)
    surelog     regressions=0 conversions=20 changes=0 only-fresh=0 only-committed=0
    uhdm2rtlil  regressions=0 conversions=0 changes=0 only-fresh=0 only-committed=0
    downstream  regressions=0
    svtests     regressions=0 conversions=0 changes=0

This pass's part, by the rows its verifier's gate read the same way:
the 8 lines of the Surelog stage named above, the 11 conversions and 3
changes among the earlier probe cases and the 131 fresh probe cases
(65 of the implementer, 66 of the verifier), all EQUAL. The other 12
lines and 113 cases are pass 879's. Content scan against the control
sweep of the head: the 308 moved databases are the 154 this pass's
verifier names (its 131 cases, the 14 earlier probe cases, the 8
converted lines and Verilator t_interface_modport.v, which moves toward
golden and stays open) and the 154 pass 879's verifier names, and none
else.
