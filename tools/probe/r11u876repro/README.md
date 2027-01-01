# Pass 876 (implementer): the place of an object

Base: 3292cd2594 (every pass up to 872). Direction everywhere: LHS, `-`,
A, golden = Surelog v2.3; RHS, `+`, B = ours (slang v12.3 + exporter).

## Step 0: the rows on the base binary

Measured with the harness (`vg.sh --filter`, every golden a cache hit) on
the base's binary, both modes. Exit status of our binary 0 on every row.
Key distance = object keys (kind, name, start line:col, parent kind and
name) only golden has / only ours has (idlist23; an end-only difference
does not show there).

| row | mode | verdict | first difference (A golden / B ours) | keys |
|---|---|---|---|---|
| u:slang_issues/issue_329_double_backtick_in_macros | d,t | STRICT_NOTEQUAL col(6) | parameter `x_width` 12:23-12:30 / 12:25-12:32, param_assign, constant `1` 12:33 / 12:35 | 6/6 |
| u:slang_issues/issue_1782_slang_fails_nested_token_paste_macro | d,t | CMP_NOTEQUAL | (decompile first; the place part: variables at the `FIXED_VAR body line 22 / ours 8) | 36/18 |
| s:YosysTests/architecture/synth_anlogic_fsm/top.v | d,t | STRICT_NOTEQUAL endline(173) | module_inst end 90:10 / 93:10, cont_assign 86:9 / 87:9 | 160/160 |
| s:YosysTests/backends/write_smt2_fsm/top.v | d,t | same | same | 160/160 |
| s:YosysTests/backends/write_smv_fsm/top.v | d,t | same | same | 160/160 |
| s:Icarus/ivltests/udp_lfsr.v | d,t | STRICT_NOTEQUAL endcol(8) | operation `~i` (UDP terminal) 111:31-111:32 / 111:31-111:33 | 5/1 |
| s:Unisim/.../OBUFDS_GTE3.v | d,t | STRICT_NOTEQUAL endcol(1) | operation `~REFCLK_EN_TX_PATH_BIN` (gate terminal) 90:16-90:17 / -90:38 | 0/0 |
| s:Unisim/.../OBUFDS_GTE3_ADV.v | d,t | STRICT_NOTEQUAL endcol(1) | the same at 89:16 | 0/0 |
| s:Verilator/t_preproc_ifdef.v | d | STRICT_NOTEQUAL col(42) | sys_func_call `$display` after `` `ifdef A<tab> `` 17:2 / 17:10 | 21/21 |
| s:Verilator/t_func_dotted.v | d | STRICT_NOTEQUAL col(4) | delay_control `#1` after `` `ifndef verilator `` 104:2 / 104:19 | 2/2 |
| s:Icarus/ivltests/mem1.v | d,t | STRICT_NOTEQUAL col(2) | delay_control `` #`CLK `` 52:9 / 52:8 | 1/1 |
| s:Verilator/t_func_lib_sub.v | d | STRICT_NOTEQUAL col(2) | delay_control `` #`zednkw `` 95:17 / 95:16 | 89/158 |
| s:Icarus/ivltests/pr820.v | d,t | STRICT_NOTEQUAL col(1) | constant 15 (folded `((1<<WADDR)-1)`) 48:28-48:38 / 48:27-48:28 | 1/1 |
| s:Verilator/t_hierarchy_identifier.v | d | STRICT_NOTEQUAL endcol(6) | always / if_stmt / begin ending at `end : \0escaped___name` 33:31 / 33:26 | 0/0 |
| s:Verilator/t_inside.v | d | STRICT_NOTEQUAL endcol(466) | do_while of `` `checkh `` 36:7-36:323 / -36:321 (tokens after a `` `__FILE__ `` literal) | 189/189 |
| s:Verilator/t_xml_tag.v | d | STRICT_NOTEQUAL endcol(4) | func_call `f(...)` with a 736-column escaped string 40:6-40:740 / -40:736 | 0/0 |
| s:Verilator/t_interface_nest.v | d | STRICT_NOTEQUAL col(4) | ref_obj `i2a` of `i2a.i1.var1` 46:15-46:17 (at `i1`) / 46:18-46:22 (at `var1`) | 4/4 |
| s:Zachjs/basic/struct_shadow.sv | d,t | STRICT_NOTEQUAL line(84) | struct_typespec `StructD` 4:9 (first declaration) / 137:15 (the one in scope) | 6/6 |

The Verilator rows are `-noelab` in testflags (NO_DATABASE): default only.
The other Yosys `*_fsm/top.v` rows (btor, firrtl, ilang, ...) are equal on
the base: their files do not hold the line ends below.

### The regrouping by mechanism

| mech | what golden does (Surelog step, a lead) | exporter function today | rows (tests) | nearest | after it |
|---|---|---|---|---|---|
| C. line ends | `top.v` ends three lines with `\r\r\n`: Surelog's lexer counts a line at `\n` only (ANTLR's line counter), slang counts a lone `\r` as a line end too: every later line one more in ours | `UhdmExporter::fileLineCol` (`sm->getLineNumber`) | 3 tests, 6 rows | write_smv_fsm (all three are one source) | nothing seen |
| O. unary operation as a primitive terminal | `~x` as a gate / UDP actual ends at the end of its operator | `setLoc` of the operation (ExprEmit, the primitive terminal's emission) | 3 tests, 6 rows | OBUFDS_GTE3 (1 object) | nothing seen |
| A. paste inside a nested macro call | the expansion stands where its text would stand if written at the call: `parameter integer x_width = 1` at 12:5 | `locLineCol` -> `macroInvLineCol` + `macroArgShift` (the one-line pasted expansion keeps the "pristine arithmetic", `pp166::significant` excludes pasted regions) | 1 nested test (2 rows); the place part of issue_1782 | issue_329 (6 objects) | issue_1782: the form of a constant (passes 871/875) |
| B. text after a conditional directive on its line | the directive and its argument are cut out of the line: the text after `` `ifdef A<tab> `` starts at column 1 (the tab at 1, `$display` at 2) | `fileLineCol` (no rule for a directive on the line) | 2 tests (t_preproc_ifdef, t_func_dotted), 2 rows | t_func_dotted (4 objects) | nothing seen |
| D. a delay written as a macro | `` #`CLK `` : the delay_control starts at the `#` (52:9); ours one column left | the delay_control's start (StmtEmit) computed from the expanded value's column | 2 tests, 3 rows | mem1 (2 objects) | t_func_lib_sub: nothing seen |
| F. escaped end label | a block that ends with `end : \name` ends at the label's start + length + 6 (the escaped identifier's width) | the always/if/begin end at the label's source end | 1 test | | |
| G. `` `__FILE__ `` in a body | tokens after the literal read its length with the quotes | `ppIntrinsic160` / `fileMacroLenNormal476` | 1 test | | (a case must not use `__FILE__`) |
| H. long escaped string | the func_call and constant end 4 columns further | string literal end | 1 test | | |
| I. folded constant span | the folded `((1<<WADDR)-1)` spans its expression | constant emission | 1 test (pr820) | | |
| J. a path's ref_obj | golden's ref_obj `i2a` stands at the next member `i1` | hier_path emission | 1 test | | |
| K. shadowed typedef | golden binds the struct_typespec to the FIRST `StructD` of the file: a binding, not a place | | 1 test | | residue |

Order by rows converted: C and O (3 tests each), A (the user's priority:
nested test first), B and D (2 tests each). Up to four laws: A, C, O, then
B or D.

Neither slang v12.3 nor Surelog v2.3 moved a row of this set.
`results/moved_by_slang-v12.3-surelog-v2.3.txt` names none of them. The
baselines from before the pin move hold none of them at this granularity
(per-file suite rows, nested uhdm2rtlil tests), so they are rows the gate
has covered since then, open on this matrix's base. Every place golden
gives here is the one that the Surelog source cited at each law computes.

## The laws (four)

Grid: `tools/probe/r11u876repro/cases` for the residues and the dropped B
grid, `tests/probe/r11u876repro/cases` for the equal cases. Every cell was
measured in both views (definition and `-elabuhdm`), base binary against
patched, golden by Surelog v2.3 run on the cell. Clauses and pairs:
`CLAUSES`.

| law | switch | site | rule | rows converted |
|---|---|---|---|---|
| § ppLeadPasteDropped876 | R11U876_LEADPASTE_OFF | `buildMacroExpansions` (UhdmExporter.cpp), a `macroRepls` record of -2 | a `` with an empty left side (it starts the body, or a blank or tab stands before it) and written text after it, in a one-line body: Surelog drops it from its text and slang keeps the pasted token at its written place | uhdm2rtlil issue_329 (d, t) |
| § loneCrNotLineEnd876 | R11U876_LONECR_OFF | `fileLineCol` (UhdmExporter.cpp), state `loneCr876()` in LawState.h | a `\r` not followed by `\n` ends no line and takes no column (Surelog counts lines at `\n`). Only a buffer holding such a `\r` is recounted | YosysTests synth_anlogic_fsm, write_smt2_fsm, write_smv_fsm (d, t each) |
| § gateDefUnaryTermOpSpan876 | R11U876_GATEUNARYOP_OFF | `buildGate` (ModuleEmit.cpp) | in the definition view, a gate or UDP terminal written as an unparenthesised unary operation spans its operator only (CompileHelper::writePrimTerms compiles `Child(expression)`). The elaborated view keeps the whole expression | Icarus udp_lfsr, Unisim OBUFDS_GTE3, OBUFDS_GTE3_ADV (d, t each) |
| § delayMacroValueAtHash876 | R11U876_DLYMACROHASH_OFF | `emitDelayControl` (StmtEmit.cpp) | a delay whose value is a macro (`` #`CLK ``, `` # `D ``) starts at its written `#`. The `#` correction otherwise steps one column back because the value's text is a macro location | Icarus mem1 (d, t), Verilator t_func_lib_sub (d); probe r11u160repro/cases/MA/m04 (an open probe row) |

Coverage on the grid (cells, both views alike):

| law | wrong on base, right after | right on base, right after (pairs) | wrong after |
|---|---|---|---|
| A | a01 a04 a06 a07 a08 a09 a12 a13 a17 a18 | a02 a03 a05 a10 a11 a14 a15 a16 | a19 (a string literal, another difference; 74 -> 16 diff lines) |
| C | c01 c03 c04 | c02 c05 c06 | c07 (a macro body with `\r\r\n` lines; 310 -> 12 diff lines) |
| O | o01 o03 o04 o05 o07 o08 o10 o12 o13 | o06 o09 o11 | o02, o14, o15: unchanged, other causes |
| D | d01 d03 d07 | d02 d04 d06 d09 | d05 unchanged, d08 (9 -> 5 diff lines) |

Each switch, and R11U876_OFF, gives back the base's bytes on every cell of
the grid in both views.

## The law not landed: B, a conditional directive cut from its line

The rule was measured and is handed on, because the brief allows four laws
and D converts more rows (3 suite rows plus a probe row, against B's 2).
On a build that carried it (grid `cases/B`, all 16 cells strictly equal,
and Verilator t_preproc_ifdef and t_func_dotted CMP_EQUAL in default mode),
the rule was:
- The text written after `` `ifdef/`ifndef/`elsif NAME ``, `` `else `` or
  `` `endif `` on the directive's line moves left by the directive's length.
- A directive that ends an inactive branch also takes that branch's text on
  the same line with it (b15 against b17, b16).
- Text before the directive keeps its place (b03).
- `` `timescale `` and `` `resetall `` keep their place (b09, b10).
- A `` `define `` body holds no directive of this kind (b14).

The implementation read slang's Directive trivia: the ConditionalBranch and
UnconditionalBranch directives, with an inactive branch being one that has
`disabledTokens`. It pushed `lineShifts` records. Its text is kept for the
next pass in the scratch of this pass; the grid stays under
`tools/probe/r11u876repro/cases/B`.

## The neighbours

The databases of every case of passes 100, 125, 160, 166, 170, 181, 188,
292, 402, 416, 449, 679, 738, 747, 751, 767, 803, 842, 843 and 865 (3119
cells) were compared byte for byte, base against patched, in both views.
Four cells moved, each toward golden, with no object key that neither
golden nor the base has:
- tests/probe/r11u160repro/cases/MA/m04: open STRICT_NOTEQUAL -> STRICT_EQUAL (law D).
- tools/probe/v11u679repro/cases/V/x04_udp_expr: 27 -> 23 diff lines (law O).
- tools/probe/v11u679repro/cases/V/z00_top: 37 -> 33 diff lines (law O).
- tools/probe/v11u679repro/landing/h03_generate_interface_struct_and_udp: 180 -> 176 diff lines (law O).

## The gate

Stages `probe surelog uhdm2rtlil svtests` on the final binary: exit 0.

| stage | regressions= line |
|---|---|
| probe | regressions=0 conversions=2 changes=0 only-fresh=43 only-committed=0 |
| surelog | regressions=0 conversions=15 changes=0 only-fresh=0 only-committed=0 |
| uhdm2rtlil | regressions=0 conversions=2 changes=0 only-fresh=0 only-committed=0 |
| svtests | regressions=0 conversions=0 changes=0 |

- Probe conversions: r11u160repro/cases/MA/m04 (law D) and
  v11u418repro/cases/VN/vn02, `xor (y, {a[0], b}, ~a[1])`, an open
  endcol row that law O converts (not in the prediction).
- Surelog conversions: mem1 (d, t), udp_lfsr (d, t), OBUFDS_GTE3 (d, t),
  OBUFDS_GTE3_ADV (d, t), t_func_lib_sub (d), and the three `*_fsm/top.v`
  tests (d, t each).
- uhdm2rtlil conversions: issue_329 (d, t).
- Evidence stage: the 4 known slang deaths of results/known_deaths.txt, no
  new one.
- Content scan against the control of pass 872: 62 databases moved. They
  are the 19 converted rows above and the 43 new cases. No other row's
  content moved.

## Movers predicted beyond the targets

- C: a lone `\r` stands in only the three YosysTests `*_fsm/top.v` files
  among the Surelog-suite, uhdm2rtlil and sv-tests sources (black-parrot not
  read).
- O: every definition-view gate or UDP whose terminal is a unary operation:
  Unisim primitives and Icarus UDP tests that are not equal yet may move
  their content without converting.
- A: one-line macro bodies with a leading `` (issue_329 here).
- D: `` #`MACRO `` delays (Icarus, Verilator, and the v11u160 MA cells).

## Residues

- issue_1782, its place part. Its variables stand at the `FIXED_VAR` body
  line 22 in golden and at the `DEF` body line 8 in ours. M/m01 shows it on
  a minimal pair (m02, with no `` `define `` inside the nested body, is
  equal). It is a multi-line body that holds a nested `` `define ``, which is
  not this pass's mechanism. No key moved; the row stays CMP_NOTEQUAL on
  its decompile (passes 871/875).
- Rows F to K in the step 0 table stay open: t_hierarchy_identifier,
  t_inside, t_xml_tag, pr820, t_interface_nest and struct_shadow.
- B: t_preproc_ifdef and t_func_dotted, rule above.
- Grid residues: A/a19, C/c07, D/d05, D/d08, O/o02, O/o14, O/o15.

## A possible Surelog bug (LRM-decidable)

`or g (y, a & b, b)`: the definition view writes only the ref_obj `a` for
the first input terminal (CompileHelper.cpp:3139 compiles the first child
of the expression), so the gate's terminal loses `& b`. IEEE 1800-2017
28.3 takes an expression as an input terminal. Cell O/o02. Not filed.

## Notes

- The Write tool removes CR bytes, so the CR cells (C/c01, c03, c04,
  tools C/c07) were written with printf in the scratch of this pass and
  then moved into place. Their bytes are the cases' content.
- No independent verifier has run yet: this is the implementer's record.
