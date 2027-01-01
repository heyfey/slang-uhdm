# Pass 876, verifier (v11u876repro)

Base: e57870ebb8 (every pass up to 874), the implementer's patch moved onto it by
`git apply -3` (one conflict, `src/law/LawState.h`: pass 874's state and this pass's
at the same place, both sections kept). Pins: slang v12.3, Surelog and UHDM v2.3,
uhdm2rtlil v0.71.5. Direction everywhere: LHS, `<`, golden = Surelog; RHS, `>` = ours.

Verdict: **ACCEPT-WITH-FIX** on all four laws, with two fixes of mine and one
rewrite of a law's code that keeps its bytes.

| law | verdict | site | rule written twice? |
|---|---|---|---|
| ppLeadPasteDropped876 | ACCEPT-WITH-FIX (ppLeadPasteRun876v) | `buildMacroExpansions`, src/UhdmExporter.cpp: entries of the one-line body replacement map `macroRepls` | no: it adds the missing entry to pass 160's one-line layout; multi-line bodies are laid out by pass 166's rebuilt text, which drops every paste already |
| loneCrNotLineEnd876 | ACCEPT-WITH-FIX (loneCrLookupLine876v) | `fileLineCol`, src/UhdmExporter.cpp | partly: the '\n' line count also stands in lineDirectiveIgnored416 (same answer) and in the per-line maps of numLitWsShift (same answer, looked up by slang's line: fixed); the pp166 output model and the include line still answer by slang's count (named residues) |
| gateDefUnaryTermOpSpan876 | ACCEPT | the gate terminal writer of `emitGates`, src/ModuleEmit.cpp | no |
| delayMacroValueAtHash876 | ACCEPT, code rewritten as one rule | `emitDelayControl`, src/StmtEmit.cpp: inside the older step back | was: a second arm repairing the older step back; now one rule at it, the same bytes on every cell |

## 1. Reproduction

- rebased.bin (the master's build of this tree) against the implementer's final.bin on the
  implementer's 68 cells (tests and tools), both views: the same verdict on every cell (the
  merge lost nothing). Right before and wrong after: 0.
- Switch-off identity on rebased.bin: `R11U876_OFF=1`, and all four switches together: 136
  of 136 databases the base's bytes; each switch alone on its own grid letter: A 38, C 14,
  O 30, D 18 databases, all the base's bytes.
- The C cases hold their carriage returns: every C case of the tree has the md5 of the
  implementer's tree (c01 7 CR, c02 5, c03 1, c04 2, c07 12; c05 and c06 none), and
  `od -c` shows c03's lone `\r` between `a;` and the tab. The verified patch is taken with
  `git diff --binary`. Every LAW file and the CLAUSES name the case directories that exist.
- The merge: the ModuleEmit hunk stands after gateInBitSelIndexSpan402 in the terminal
  writer of `emitGates`; pass 873's readers (`defGateTermBinds873`, `udpFormTermBinds873v`)
  decide bindings elsewhere and do not return before it: the implementer's O cells read
  the same on rebased.bin. The UhdmExporter hunks stand in `buildMacroExpansions` and
  `fileLineCol`, which pass 874 did not change.

## 2. The attack grid (held out; scratch cells, both views)

Axes: the delay's form (`#5`, `# 5`, `#(5)`, `#(1:2:3)`, `#P`, `` #`M ``, `` # `M ``,
`` #(`M) ``, `` #`MF(1) ``, a `#` from a macro, the whole delay from a macro, an empty
macro, `#0`, `` #`Z ``, `` #(`M+1) ``, a sized, real, unit and identifier macro value) x
where (a procedural, intra-assignment, nonblocking intra, continuous, gate, net delay, a
bare delay statement, a fork, a task, a generate-for, `##1`, `@` with a macro signal,
`` @`EV ``, `` @ `CLK ``, `repeat (`N) @`, an intra-assignment repeat event, `` wait (`C) ``);
the paste's place (start of body, after a blank, after a tab, after `(`, between two formals,
formal and text, before a blank, at the end, two in a row, in a nested call's argument,
through another macro, a non-formal identifier, a formal-less macro) x the body (one line,
continued, multi-line second line) x what is measured (the pasted token, later tokens, two
objects on the line, two calls on one line, a call after a token, a generate, a function,
a typed actual, the end of an object spanning two pastes); the lone CR (after a macro
definition, a define after it, an include after it, a CR in the included file, an indented
include whose file's first line holds one, a `line directive, a string, a line and a block
comment, `\r\n\r`, the last byte, tabs after it, an expression and a module header spanning
it, the first line, nine kinds of declaration after it, a generate, two modules, a based
literal with blanks, an escaped identifier, a multi-line macro call, an `ifdef`) with the
newline form of nine of them; the gate terminal (a name, a select, `~a`, `!a`, `-a`, `+a`,
`&v`, `~&v`, `|v`, `~(a)`, `(~a)`, `~v[1]`, `a & b`, `a ? b : c`, `{a, b}`, `{2{a}}`, a
constant, a call, a hierarchical name, a cast, `~a & b`, `~~a`) x the place (first input,
last input) x the primitive (and, nand, xor, a 3-input xnor, not, a 2-output buf, bufif0
data, bufif1 enable, notif1 enable, nmos data and control, cmos, an unnamed gate, a gate
array, a declaration with two gates, a strength, a delay, a UDP first and last, a UDP
instance array, an unnamed UDP, a generate-for, a generate-if, a module instantiated twice,
a pullup, a terminal over three lines, `~ a`).

| grid | cells | base wrong, verified right | right on both | wrong on both | Surelog rejects | right before, wrong after |
|---|---|---|---|---|---|---|
| A paste | 24 | 15 | 7 | 2 | 0 | 0 |
| C lone CR | 22 + 9 newline forms | 13 | 2 + 9 | 5 (+2 slang rejects) | 0 | 0 |
| D delay | 83 | 17 | 40 | 20 (+1 slang reject) | 5 | 0 |
| O terminal | 57 | 27 | 14 (15 elaborated) | 14 (+2 slang rejects) | 0 | 0 |

The same counts in both views except O (one cell more right on both in the elaborated
view). Every cell: exit status 0 on both binaries, or the base's own 3 (slang rejects:
a CR inside a line comment or a string, `` #`M`M ``, `~~a`) or 4 (the exporter's
"unsupported construct": a cycle delay, a UDP instance array); uhdm-dump and both
comparators ran on every database. Object identity (`idlist23`, keys type, name, parent
type and name; a key whose count in ours exceeds both golden's and the base's): 0 in 253
cells x 2 views, and 0 on the five neighbour movers. The five cells where Surelog fails
are a syntax error of its own (`x = # 5 1;`, `#4'd5`), at once: not evidence.

### (a) D: is the delay law at the root

The older correction is unnamed base code (wave-3a, b16862289a: "slang's DelayControl range
starts at the value for some forms; Surelog's pound_delay_value always includes the `#`"):
it steps one column back whenever the range's text does not start with `#`. slang's range
starts at the value only for a delay bound from a parameter list (`DelayControl::fromParams`,
`Delay3Control::fromParams`: a net's and a gate's delay); a `DelaySyntax` delay
(`DelayControl::fromSyntax`) starts at its `#` already, and its text reads empty only when
the value is expanded from a macro. So the implementer's arm fires exactly where the step
back was wrong. I wrote it as ONE rule at the step back (no second `setLoc`): "a delay
control starts at its written `#`: the step back is for a range that does not start at the
`#` of its DelaySyntax". The same bytes as the implementer's arm on my 83 D cells and the
implementer's 9, both views (rebased.bin against verified.bin: identical).

Golden / base / verified at the first difference (procedural delay, line 14):

| form | golden delay_control | base | verified |
|---|---|---|---|
| `#5`, `# 5`, `#(5)`, `#(1:2:3)`, `#P`, `#0`, `` #(`M) ``, `` #(`M+1) `` | = base | right | right |
| `` #`M ``, `` #`Z ``, `` #`MF(1) ``, real, unit | 14:5-14:7 | 14:4 | = golden |
| `` # `M `` | 14:5 | 14:4 | = golden |
| `` `H 5 `` (`#` from a macro) | 14:5-14:8 | 4:10-14:8 (the definition) | the base's (abstains) |
| `` `DL `` (whole delay from a macro) | = base | right | right |
| `` #`E 5 `` (an empty macro) | `#5` text, no ref | a vpiDelay ref_obj (CMP_FAIL) | the base's |
| an identifier macro `` #`T `` (T = P) | CMP_FAIL on the base | | the base's place, same structure |

By position, `` #`M ``: procedural, intra-assignment, nonblocking intra, a bare delay
statement, fork, task, generate (3 iterations): verified = golden; a gate's, a net's and
a continuous assignment's delay: the place is right on the base (fromParams), the
continuous assignment's and the net's constant lack golden's `vpiDecompile:#5` and the
gate's `` # `M `` reads `#5` where golden has `# 5` (CMP_FAIL on both, unmoved: the
decompile of a macro value, another cause; residues D/r2, D/r3). `##1`: unsupported on
the base (exit 4). Event controls `@(posedge `CLK)`, `` @`EV ``, `` @`CLK ``, `` @ `CLK ``,
`repeat (`N) @`, `` wait (`C) ``: right on the base and verified. So "the range reads
empty" is not a general hole: the event control's place is right, and the decompile of a
macro value is the other site that reads empty text (named, not this pass's).

### (a) C: the functions that count lines

| function | what it does with a lone CR |
|---|---|
| slang `SourceManager::getLineNumber` / `getColumnNumber` | ends a line (every caller that reads them directly) |
| `fileLineCol`, § loneCrNotLineEnd876 | counts '\n' only, the column skips the CR: Surelog's (the law) |
| `fileLineCol`, lineDirectiveIgnored416 | counts '\n' only in a buffer that holds a `line directive: the same answer (C cell line_dir equal) |
| numLitWsShift's buffer scan (numLitWsShifts, lit166Map, escIdClamp146) | '\n' only, raw columns: Surelog's lines, but read at slang's line and column: after a lone CR the based literal's squeeze and the escaped identifier's run were missed (2:35 for golden 2:34, 2:25 for 2:31): fixed, § loneCrLookupLine876v |
| includeFirstLineColShift125 (`line == 1`) | slang's line: an included file whose first line holds a lone CR lost the shift (1:43 for golden 1:45): fixed under the same switch |
| `lineShifts`, emptyRedefineObjLine130 | built and read by slang's line and column: consistent, no wrong answer seen |
| `pp166` output model (ppOutputLine166's `mapK`) and `ppPushLine160Adjust` | lines of the records by slang's count: a file token on a line with a macro call after a lone CR reads slang's line (C/r1: 4:23 for golden 3:23, the column golden's; with `R11U166_LINE_OFF` 3:23): a second counter with another answer, a residue |
| `macroInvLineCol` | a body is one line when it holds no '\n': a CR is no line end (Surelog's) |
| `locLineCol`'s multi-line branch | the definition line by slang's count: the implementer's abstention c07 |
| `srcOrderLess` | offsets: no line counting |

"Applied on the way out, after the lookups keyed by slang's line": the lookups are
`redefLost130`, `numLitWsShift`, `escIdClamp146`, `lit166Map`, the include shift and
`lineShifts`. Two of them (`lineShifts`, `redefLost130`) are built by slang's line and stay
right; the three '\n'-counted maps and the include test gave wrong answers after a lone CR
(cells C/c2, c4, c6, each against its newline form c3, c5, c7, equal on the base): they
now read the line by '\n' and the raw column. Per buffer: an included file with a lone CR
while the including file has none converts (cell inc_has_cr), a CRLF file keeps the base's
bytes (c02). `\r\r\n` and `\r\n\r`, tabs after a CR, a CR as the last byte, an expression
and a header spanning a CR (start and end), nine kinds after a CR, a generate: verified =
golden. A CR in a line comment or a string: slang rejects the source. Surelog DELETES a
lone CR: a define line runs on past it (C/r4: golden's macro body holds `assign c`) and
`endmodule\rmodule` reads as one identifier (C/r5): structure differences, residues.

### (a) A: the paste and the layouts

Every cell with a paste whose left side is empty in a one-line body converts (15), the
pastes with text on the left (between formals, formal and text, before a blank, at the end,
after `(`) are right on the base and unchanged. Pass 166's rebuilt text already drops every
paste of a MULTI-LINE body (A/a6_cont_line, multi_second: equal on the base): there are two
layouts, pass 160's one-line replacement map and pass 166's rebuilt text, older than this
pass; the law adds the missing entry to the first and is no third one. The pair:
tests/probe/v11u876repro/cases/A/a1_lead_blank_wire (one line, converts) against
tests/probe/v11u876repro/cases/A/a6_cont_line (continued, right on the base). Found: a
doubled paste `` wire ````p``_w `` (golden 3:8, base 3:12, implementer 3:10, a column
neither has): § ppLeadPasteRun876v. Residues: a call written in another macro's body (A/r1:
golden reads the OUTER definition line 2; ours keeps the call's line, the column now
golden's) and a pasted actual of a nested call (A/r2: the end on the next line on the base
already, unmoved; issue_1782's shape). issue_1782 place part: a multi-line body with a
nested `define, unmoved (the implementer's M/m01).

### (a) O: the terminal

| terminal | golden (definition view) | base | verified |
|---|---|---|---|
| `~a`, `!a`, `-a`, `+a`, `&v`, `~&v`, `|v`, `~(a)`, `~v[1]`, `~ a` | operation at the operator, operand ref_obj at its own place, parent the operation | the whole operation | = golden (whole object: STRICT_EQUAL) |
| a name, a select, `{a,b}`, `{2{a}}`, a constant, a hierarchical name, a cast | = base | right | right |
| `(~a)` | the base's span differs, another cause | | the base's |
| `a & b`, `a ? b : c` | ref_obj `a` alone (`& b` lost) | the whole operation | the base's (not copied; record) |
| `~a & b` | the operation `~a` only, 3:13-3:15 | the whole | the base's |
| `f(a)` | func_call | CMP_FAIL elsewhere | the base's |

By primitive: and, nand, xor, xnor (3 inputs), not, buf (2 outputs), an unnamed gate, two
gates in one declaration, strength, delay, a UDP first and last input, a module
instantiated twice, a pullup beside it, a terminal over three lines: verified = golden. An
enable gate and the switches (bufif0, bufif1, notif1, nmos, cmos) are right on the base
(no definition-view terminal). A gate array: golden's definition-view operations at the
operator (verified writes them, the cell stays CMP_FAIL elsewhere). Generate-for and
-if: CMP_FAIL on the base, unmoved. The elaborated tree (`uhdmtopModules`) is untouched in
all 57 O cells. Surelog's reduction of a binary terminal to its first operand contradicts
IEEE 1800-2017 28.3 (`input_terminal ::= expression`): an internal record is written.

### (b) Law B and the paste law

1. Both say: Surelog's text of a line is the written line minus what its preprocessor cut;
   every later column of the line moves left by the cut.
2. Law B pushes its cut into `lineShifts` (file lines, keyed by slang's line and column),
   the paste law into `macroRepls` (one-line body lines, keyed by body offset).
3. Both tables are older than this pass and already serve that one function, in two forms:
   a file token reads `lineShifts` in `fileLineCol`, a body token reads `macroRepls` in
   `macroInvLineCol` / `macroArgShift`; neither law writes a third correction.
4. So they are the same layout rule at two directives: the next pass should give the two
   tables one reader, "the column of a token in Surelog's text of this line", and land law
   B as an entry of it.
5. Law B also keys by slang's line: in a buffer with a lone CR it would need the line by
   '\n' that § loneCrLookupLine876v uses (no such cell in its grid).

## 3. Fixes (switched, each with its own name and switch)

- § ppLeadPasteRun876v (`R11V876_PASTERUN_OFF`, src/UhdmExporter.cpp, in the law's loop): a
  `` `` `` right after a cut leading `` `` `` has an empty left side too. Pair
  tests/probe/v11u876repro/cases/A/a2_two_in_row (golden 3:8) against
  tests/probe/v11u876repro/cases/A/a1_lead_blank_wire.
- § loneCrLookupLine876v (`R11V876_CRLOOKUP_OFF`, `fileLineCol`): in a buffer that holds a
  lone CR, the '\n'-counted maps (numLitWsShift, escIdClamp146, lit166Map) and the
  include's first-line test read the line by '\n' and the raw column. Pairs
  C/c2_esc_after against C/c3_esc_after_lf, C/c4_numlit_after against
  C/c5_numlit_after_lf, C/c6_inc_cr_indent against C/c7_inc_cr_indent_lf (all under
  tests/probe/v11u876repro/cases).
- The delay law's code: rewritten as one rule at the step back (same switch, same name,
  same bytes).

Switch-off identity on verified.bin, 257 cells x 2 views (the implementer's 68 and mine):
`R11U876_OFF=1` the base's bytes on all 514 databases (the 2 of a source slang rejects
write none on both); `R11V876_OFF=1`, and my two switches together, rebased.bin's bytes on
all 514.

## 4. Neighbours

The probe cells of passes 100, 160, 166, 171, 176, 185, 402, 404, 418, 422, 679, 865, 872
and 873 (1957 cells, tests and tools, both views), base against verified, byte for byte:
3750 views identical, 142 no database on both (slang rejects), 12 exit 4 on both, 10
moved: r11u160 MA/m04 and v11u418 VN/vn02 convert (STRICT_EQUAL in both views), and the
three v11u679 cells x04_udp_expr, z00_top, landing/h03 (CMP_FAIL both): each changes two
lines, both golden's lines (an operation of a gate terminal at its operator), 4 diff lines
fewer. vn02 converts by § gateDefUnaryTermOpSpan876: `xor (y, {a[0], b}, ~a[1]);`, the
last terminal `~a[1]` of an unnamed gate, golden operation 3:22-3:23 (base 3:22-3:27).

## 5. Residues (ranked by what a next pass could take)

1. C/r1_macro_after: the pp166 output model's line by slang's count after a lone CR.
2. D/r2, D/r3: the decompile of a macro delay value of a continuous assignment, a net and
   a gate.
3. A/r1_via_macro: a body reached through a call in another body: golden's outer
   definition line.
4. C/r3_include_after: text of a file included after a lone CR: the include's line by slang.
5. C/r2_macro_ml_after, A/r2_nest_arg, D/r1_hash_from_macro, O/r3_or_first_parnot:
   unmoved, the base's.
6. C/r4, C/r5: Surelog deletes a lone CR (structure). O/r1, O/r2: Surelog's wrong value.

## 6. Gate

Prediction (written before the gate): probe conversions 2 (r11u160 MA/m04, v11u418
VN/vn02), only-fresh 69 (the implementer's 43 and my 26); surelog 15 conversion lines
(Icarus mem1.v and udp_lfsr.v, Unisim OBUFDS_GTE3.v and OBUFDS_GTE3_ADV.v, YosysTests
synth_anlogic_fsm, write_smt2_fsm and write_smv_fsm, each in both modes; Verilator
t_func_lib_sub.v default); uhdm2rtlil 2 (issue_329 in both modes); svtests 0;
regressions 0 in every stage. My fixes reach only a buffer with a lone CR (161 files of
the corpora outside black-parrot) and a doubled paste: I expect no further conversion,
and content moves only in rows whose files hold a lone CR with a based literal with
blanks, an escaped identifier or an indented include on such a line.

Gate on verified.bin (`tests/sweep.sh --corpus "probe surelog uhdm2rtlil svtests"`), exit 0:

| stage | line |
|---|---|
| probe | regressions=0 conversions=2 changes=0 only-fresh=69 only-committed=0 |
| surelog | regressions=0 conversions=15 changes=0 only-fresh=0 only-committed=0 |
| uhdm2rtlil | regressions=0 conversions=2 changes=0 only-fresh=0 only-committed=0 |
| svtests | regressions=0 conversions=0 changes=0 (TIMEOUT 1: uvm_tb_build_ss_tb, TIMEOUT in the baseline and the control too) |

Deaths census: runs=146472 deaths=4, all four in results/known_deaths.txt (r11u853 TU/tu03_packed_fn
and v11u511 CQ/cq04_param, each view); 0 new. The movers are the prediction, row for row.

Content scan against the control of the base (two jobs): 88 databases moved: the 17
conversion lines of the suites, the 2 probe conversions and the 69 fresh cases; two pairs
RAW_STRICT_EQUAL (probe t07, sv-tests tnoc: the known walk noise). No other row moved: the
rows the implementer left (pr820, t_hierarchy_identifier, t_inside, t_xml_tag,
t_interface_nest, struct_shadow, t_preproc_ifdef, t_func_dotted, issue_1782) are the
base's content, and so is every row of the 161 files with a lone CR outside black-parrot
(YosysTests architecture 44, simple 23, backends 10, frontends 4, equiv 3, misc 2;
Google chapter-11 8; Icarus 7; YosysBigSim 12; YosysTestSuite 3; Ibex, CoresSweRV,
CoresSweRVMP 2 each; sv-tests veer cores 4; uhdm2rtlil 14) except the three `*_fsm/top.v`
rows that convert. No uhdm2rtlil row moved its bytes while staying not equal.

The rows left (control's database against golden, strict comparator's first object):

| row | golden | ours | mechanism |
|---|---|---|---|
| Icarus pr820.v | constant 15 48:28-48:38 | 48:27-48:28 | the span of a folded `((1<<WADDR)-1)` |
| Verilator t_hierarchy_identifier.v | always 29:4-33:31 | -33:26 | an end label `end : \name` (escaped identifier width) |
| Verilator t_inside.v | do_while 36:7-36:323 | -36:321 | tokens after a `__FILE__` literal in a body |
| Verilator t_xml_tag.v | func_call f 40:6-40:740 | -40:736 | a long escaped string's end |
| Verilator t_interface_nest.v | ref_obj i2a 46:15-46:17 | 46:18-46:22 | a hierarchical reference placed at its first name |
| Zachjs struct_shadow.sv | struct_typespec StructD 4:9 | 137:15 | the first declaration, not the one in scope |
| Verilator t_preproc_ifdef.v | $display 17:2 | 17:10 | law B: a conditional directive cut from its line |
| Verilator t_func_dotted.v | delay_control 104:2 | 104:19 | law B |
| uhdm2rtlil issue_1782 | CMP_NOTEQUAL decompile (operation 49:27-49:33) | | the form of a constant; place part a multi-line body with a nested define |

## Landing check (master, land-change 1a)

The verified patch moved onto the head that holds passes 875 and 871
(the verifier's base was two landings older); the base binary is that
head's, both views, the collection on. One conflict, in
src/law/LawState.h (pass 875's state and this pass's appended at the
same place): both sections are kept. The four sources hold exactly the
verifier's delta and the sixteen case files with a carriage return are
byte-identical to the verifier's tree.

Held-out cells of the master (`landing/z01` to `z04`): macros whose
one-line body starts with a paste (z01); delays whose value is a macro,
procedural, at a continuous assignment, a net and a gate (z02); gate
terminals written as unary operations, bare and parenthesised (z03); a
file with `\r\r\n` line ends and a lone carriage return between two
assignments (z04). None is equal on the base. z01 and z04 are
STRICT_EQUAL on the patched binary in both views. z02 stays not equal
and is nearer golden (14 differing dump lines before, 4 after; 37 and
17 in the elaborated view; no key only one side has is left): what is
left is the decompiled text `#5` and `#2` of a macro delay value at a
continuous assignment and a gate, the verifier's residues D/r2 and
D/r3. z03 stays STRICT_NOTEQUAL and is nearer golden (24 lines before,
4 after): what is left is the terminal `(~a)`, whose prim_term golden
spans with its parentheses (6:15 to 6:19) and ours without (6:16 to
6:18), on both binaries: the row `(~a)` of the verifier's table O.

Deaths: the patched binary was run on every source of the pass's four
directories (111 sources) in both views: exit 0 on every one.

Held cells (the landing cells of the earlier passes, 324 a view): every
one writes the same bytes before and after in each view.
`v11u844repro/landing/z04` has no database on either binary, and
Surelog dies on two cells in the elaborated view (`v11u771repro/
landing/z02`, `v11u793repro/landing/z03`), as on the base.

Own cells (107 a view): the 69 gated cases are STRICT_EQUAL after in
both views (24 before). The 38 evidence cells keep their verdict (5
STRICT_EQUAL, 22 STRICT_NOTEQUAL, 11 not equal for uhdm-cmp). By object
keys 74 cell views are nearer golden, 140 the same, none further; 866
cell views were compared in reached objects, none further. Four
evidence cells (A/r1_via_macro, C/r1_macro_after, C/r4_define_after,
C/r5_two_mod) hold places neither golden nor the base writes, in the
same number as before: each is a named residue of section 5, where the
pass gives the column golden has and the line is still the base's (a
macro reached through another body, the output model's line after a
lone carriage return, a define line that Surelog runs on past one).

### The landing gate

The gate of this pass alone, on the landing binary, all five stages,
exit 0:

    probe       regressions=0 conversions=2 changes=0 only-fresh=69 only-committed=0
    evidence    runs=147363 deaths=4 (the four listed, inside slang)
    surelog     regressions=0 conversions=15 changes=0 only-fresh=0 only-committed=0
    uhdm2rtlil  regressions=0 conversions=2 changes=0 only-fresh=0 only-committed=0
    downstream  regressions=0
    svtests     regressions=0 conversions=0 changes=0

The conversions are the verifier's: fifteen lines of the Surelog stage,
the nested test issue_329 in both modes, and the probe cases
r11u160repro MA/m04 and v11u418repro VN/vn02. The 69 fresh probe cases
(43 of the implementer, 26 of the verifier) are all EQUAL. Content scan
against the control sweep of the head: the 88 moved databases are the
88 the verifier's scan names, and none else.

Seven more databases change bytes and read equal to the control's in
every field the two comparators read (six cases of pass 730 and the
uhdm2rtlil row default_pattern_enum_elem_rows in the testflags mode):
a typedef copy that no reference reaches is named `pack::f_t` where the
base named it `f_t`. No source of the seven holds a carriage return.
The cause is not a rule of this pass: the post-pass of pass 730 walks
the serializer's object map, which is ordered by address, and the
buffer table of § loneCrNotLineEnd876 is one more allocation before it
(`R11U876_LONECR_OFF=1` gives the base's bytes on the seven; without
`--single-unit` both binaries already write `pack::f_t`). Every one of
the seven is EQUAL to golden before and after.
