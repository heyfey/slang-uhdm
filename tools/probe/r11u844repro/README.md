# Pass 844: a file Surelog lexes as Verilog is read by slang-uhdm under the keywords Surelog reads there (§ verilogKeywordSet844)

## Step 0: the measurements before any edit

Every Surelog run below is the pinned Surelog v2.3, `-parse -nobuiltin -nocache`
on a minimal source of this pass, under `(ulimit -v 5000000; timeout 120 ...)`;
a cell reads "golden" when Surelog's log holds no `ERR:` and no `SNT:` and it
wrote a database. The grid generator is `grid/gen_grid.py` (the cells it writes
are listed by word and place below); the mode cells are the one-line cell
`wire bit; ...` of the table below, reached in the way each line names.

### (a) Surelog's rule

**Which file is lexed as Verilog.** Surelog's lexer guards sixteen keyword
rules with `{ sverilog }?` (grammar/SV3_1aLexer.g4: `type`, `ref`, `new`,
`byte`, `bit`, `logic`, `var`, `context`, `expect`, `soft`, `global`, `do`,
`this`, `randomize`, `final`, `sample`); the flag is set once per parsed file
(ParseFile.cpp, `m_lexer->sverilog = (type == ".sv") || fullSVMode() ||
isSVFile(fileId)` where `type` is the path's extension, case kept; a
`` `begin_keywords `` directive overrides it for the whole file). Measured with
the cell `wire bit; assign bit = 1'b1; assign o = bit;` (golden = the file is
lexed as Verilog; a syntax error = SystemVerilog):

| how the file reaches Surelog | result |
|---|---|
| `dut.v`, `dut.vh`, `dut.svh`, `dut.SV`, `dut.vlog`, `dut.verilog`, `dut.txt` | golden (Verilog) |
| `dut.sv` | 3 syntax errors (SystemVerilog) |
| `-sv dut.v` (the file form), also with an absolute path | golden (Verilog: the file form does NOT change the lexer in v2.3) |
| `dut.v -sv` (the flag alone: full SV mode) and `-sverilog dut.v` | 3 syntax errors |
| `dut.v` that `` `include``s `b.svh` / `b.sv` holding the cell | golden (an included file takes its includer's mode) |
| `dut.sv` that `` `include``s `b.vh` holding the cell | 3 syntax errors (the includer's mode) |
| a library file: `dut.sv -v sub.v`, `dut.sv -y l +libext+.v` | golden (the library file's own name decides) |
| `dut.sv -y l +libext+.sv`; `-sverilog dut.sv -v sub.v` | 3 syntax errors |
| `` `begin_keywords "1364-2005"`` in `dut.sv` | golden; `` `begin_keywords "1800-2017"`` in `dut.v`: 3 syntax errors |

So the rule is the ROOT file's: a file given on the command line or found
in a library is lexed as Verilog unless its extension is exactly `.sv` or
the flag `-sverilog` (or `-sv` alone) is given; an included file is lexed in
its includer's mode.

**Which word, at which place.** The grid `grid/` (16 words x 10 places, each
as `dut.v` and as `dut.sv`, the same text): the word as a net, a variable
(`reg`), a port, a parameter, an instance name, a module name, a function, a
task, a genvar, a block label.

| word | `dut.v` (Verilog-lexed) | `dut.sv` |
|---|---|---|
| type ref new byte bit logic var context expect soft global do final | golden at all 10 places | syntax errors at all 10 places (`new` as a block label too) |
| this | golden as port, parameter, instance, module, function, task, genvar, label; ERR PA0208 `Reserved keyword: this` as a net and as a variable (no golden) | the same: Surelog's parser takes `this` as a name in eight places in a `.sv` file too |
| randomize, sample | golden at all 10 places | golden at all 10 places (not keywords of Surelog's parser at these places) |

Golden writes the object under the word as written, like any other name (the
net `bit` is `logic_net work@top.bit`, vpiName `bit`). In a `.sv` file the
thirteen words are syntax errors in Surelog as in slang: there the rule is the
file's and both tools reject.

### (b) What slang offers

slang v12.3 has the keyword versions of `` `begin_keywords`` (LexerFacts.cpp)
and `--map-keyword-version <version>+<pattern>[,...]` (Driver.cpp), which pushes
the version for every buffer whose full path matches a pattern (svGlobMatches:
`*`, `?`, `...` are wildcards, `,` separates patterns) and RESTORES the
unmapped version for a buffer that does not match, an included one too
(Preprocessor::pushSource): an included file does not inherit its includer's
mapping. The keyword version changes the lexer's keyword table and nothing else
(Lexer::lexToken; the parser and the elaboration do not read it). Of the
sixteen words:

| version | keywords among the sixteen |
|---|---|
| 1800-2017, 1800-2012 | the thirteen (`type ref new byte bit logic var context expect soft global do final`) and `this` |
| 1800-2009 | the same less `soft` (and less `implements interconnect nettype`) |
| 1800-2005 | the same less `soft` and `global` (and less every 2009 addition) |
| 1364-2005 ... 1364-1995 | none, and no SystemVerilog keyword at all (`always_ff`, `int`, `package`, `extern`, ... are identifiers) |

`randomize` and `sample` are never keywords of slang. No version equals
Surelog's Verilog set (every SystemVerilog keyword less the sixteen). Every
row of the list, read by the base binary with every non-`.sv` source (and
every non-`.sv` file of its include directories) mapped by its absolute path
(`rows.py`):

| row (default mode) | 1800-2017 (today) | 1800-2009 / 1800-2005 | 1364-2005 | 1364-1995 |
|---|---|---|---|---|
| Icarus contrib/fifo.v (`expect`), contrib/gencrc.v (`byte`), ivltests drive_strength3.v and scope5.v (`bit`) | syntax error at the word | the same | parses; the exporter fails: `source:1:1: error: expected identifier` | as 1364-2005 |
| Icarus ivltests/udp_lfsr.v (`new`) | syntax error | the same | parses, database written | the same |
| YosysTests bytewrite_ram_1b.v, issue_00785/top.v, wreduce_memx/top_.v (`do`) | syntax error | the same | parses; exporter fails as above | bytewrite_ram_1b: `generate` is not a 1995 keyword |
| YosysOpenSparc (`context`, t2.v) | syntax error | the same | parses; exporter fails | |
| Yosys and YosysTestSuite simple/memory.v (`bit`) | syntax error | the same | parses; slang's own `redefinition of 'rst'` | |
| YosysTests issue_00134/top.v (`do`) | syntax error | the same | parses; slang's own `cannot assign to a net within a procedural context` | |
| UtdSV sparc_ffu_ctl_visctl.v (`logic`) | syntax error | the same | parses; slang's own `unknown module 'dff_s'` (Surelog reads no `dff_s` either and keeps the instance unresolved) | |
| UtdSV pad_jbusl.v, pad_jbusr.v (`ref`) | `unknown module` (and the syntax errors) | the same | parses; `unknown module` | |
| YosysTests issue_00134/testbench.v, wreduce_memx/testbench_.v (`do`); issue_00342 and alu testbench.v | `unknown module 'top'` | the same | issue_00342: `use of undeclared identifier 'logic'` | |
| YosysBigSimAmber23 (`type`, a23_decode.v) | syntax error | the same | parses; slang's own `identifier 'SVC' used before its declaration` | |
| YosysBigSimPong (`new`, top.v) | syntax errors at the word, and slang's own timescale and duplicate-definition errors | the same | parses top.v; the timescale and duplicate-definition errors stay | |
| YosysIce40 (`sample`) | slang's own timescale, duplicate-definition, unknown-module errors | the same | the same | |
| Yosys/YosysTestSuite svinterfaces `*_tb.v`, `*_wrapper.v` | `unknown module 'TopModule'` | the same | `use of undeclared identifier 'logic'`: these files use `logic` as a TYPE, which Surelog's Verilog lexer reads as an identifier (the § svModeAllFiles188 laws) | |
| svinterfaces `*_ref.v` | compile today (EQUAL rows) | | rejected: `logic` as a type | |
| UnitElabExternNested (middle.v) | slang's own `missing implementation for extern module` | the same | `extern` is no keyword: syntax error | |
| UnitPackage (`.pkg`) | slang's own `use of undeclared identifier 'SIZE'` | the same | `package` is no keyword: rejected | |
| PoundParam (dut.v) | slang's own `missing '(' in parameter list` | the same | the same | |

So no fixed version is right for every file: 1800-2009 and 1800-2005 free none
of the words these rows use (only `soft`, `global`); 1364-2005 frees all of
them but takes every SystemVerilog keyword with it, and the `*_ref.v` rows,
which compile today, are rejected under it (their `logic` types). Mapping every
Verilog-named file from the start (candidate (i)) moves compiled rows; it is
excluded.

### (c) The exporter's parses of text

`grep -n 'fromText\|SyntaxTree::\|parseName\|Lexer\|Preprocessor'` and the
calls they stand for:

- `Scope::lookupName(name)` (slang Scope.cpp) parses `name` with
  `Compilation::parseName`, a Preprocessor with DEFAULT options: the 1800-2017
  keywords whatever the source's mapping. A name that is one of those keywords
  (`expect`, `bit`, ...) is a parse error and parseName THROWS
  (`source:1:1: error: expected identifier`), which § uncaughtExitsReject160
  turns into exit 3. The exporter calls `lookupName` at 87 sites in the seven
  emitter sources (src/*Emit.cpp, src/UhdmExporter.cpp); every one is handed
  a name taken from the design (a symbol's name, a token's text), so every one
  fails on a keyword-named object. This is the exporter failure of the rows
  above under 1364-2005.
- `SyntaxTree::fromText` (UhdmExporter.cpp, §§ 404 and 440): fixed texts of the
  exporter's own; `SyntaxTree::fromBuffer` (uhdm_main.cpp): the builtin text.
  Neither reads a design name.
- `driver.sourceLoader.loadAndParseSources(driver.createParseOptionBag())`
  (uhdm_main.cpp, § fpAbstainOnMatcherSplit120v): the second parse takes the
  driver's keyword mapping with the option bag.

### The rule of the tool (decided from the above)

Candidate (ii): the first parse is the base's, 1800-2017 for every file. Only
when it holds parse errors, all of them in files Surelog lexes as Verilog and
each such file holding one of the sixteen words as a slang keyword, those
files (and the files they include) are parsed again under the newest keyword
version that frees exactly the words they use, and the second parse is kept
only when it clears every parse error of those files AND lexes no other word
differently from Surelog (no keyword of 1800-2017 outside the sixteen read as
an identifier). Otherwise the first parse stands, diagnostics and all. A run
whose first parse has no error never reaches the branch: its bytes are the
base's by construction. The exporter's name lookups go through one function
that hands slang an escaped identifier for a keyword name, active only in a
run that reads a file under a mapped keyword version.

### The probe stage

A case is a directory with `dut.sv` (Surelog: `-sv dut.sv`, the existing key);
a directory with `dut.v` and no `dut.sv` becomes a Verilog-lexed case
(Surelog: `dut.v` without `-sv`, slang-uhdm: `dut.v`), keyed with its own
producer arguments. The key of a `dut.sv` case is computed from the same
inputs as before (proved on the probe stage: `golden cache hit` for every old
case).

## Step 1 and 2: the laws

- **§ verilogKeywordSet844** (uhdm_main.cpp, after the first parse; switch
  `R11U844_VERILOGKEYWORDS_OFF`). The rule above. The version per file group:
  only `soft` used → 1800-2009; a subset of `soft`, `global` → 1800-2005;
  anything else → 1364-2005. The files mapped are the failing root files and
  the files they include (slang restores the unmapped version for an
  unmatched included buffer). A library tree (`-y`, `-v`) of the first parse
  that the second load does not find again (slang's SourceLoader skips a file
  the source manager already holds) is carried over, re-parsed under the
  mapping when it is one of the mapped files. It abstains when the user gave
  `--map-keyword-version`, `--sverilog` or `--std` (which sets slang's
  default keyword version), when a path holds a glob character, and when the
  second parse holds any error or lexes a word differently from Surelog. The
  trace (`R11U844_TRACE`) names the version and each mapped path, or
  `abstain: second parse`.
- **§ keywordNameLookup844** (src/law/LawState.h, `kwName844`; switch
  `R11U844_KWLOOKUP_OFF`). Every one of the 87 `lookupName(` calls of the
  exporter hands its name through `kwName844`: in a run that reads some
  source under another keyword version than 1800-2017 (a kept mapping of
  § verilogKeywordSet844, a user's mapping, or a source holding
  `` `begin_keywords``), each identifier segment of the name that is a
  1800-2017 keyword is written as an escaped identifier (`\bit `) so that
  slang's `parseName` (1800-2017 keywords) reads a name; `this`, `super`,
  `local`, `new` keep their meaning inside a dotted or scoped name. In every
  other run the name is passed unchanged (the function returns the view it
  was given).

Every database of a run whose first parse is clean is the base's: the
branch is not entered, and `kwName844` is the identity. Measured: the 320
grid cells, the mode cells and the cases with both switches off read the same
exit status, the same diagnostics and the same database bytes as the base's
binary (323 runs, 0 different); with the laws on, every `.sv` cell is
byte-identical to the base and every Verilog-lexed cell of the thirteen words
(less `this` as a net or a variable) is STRICT_EQUAL to golden.

## Step 3: the cases

`tests/probe/r11u844repro/` (all STRICT_EQUAL, judged by the probe stage):

- `words/<word>/dut.v`, one per word of the sixteen: the word at the ten
  places, each place its own module (`this` without the net and variable
  places, Surelog's PA0208). `randomize` and `sample` are the partners on
  which the law does not fire (no keyword of slang): § verilogKeywordSet844,
  § keywordNameLookup844.
- `include/dut.v` with `b.vh`: the included file is mapped with its includer.
- `version/soft_2009`, `version/global_2005`: `soft` or `global` beside
  `always_comb`, read under 1800-2009 / 1800-2005; `version/bit_1364`: `bit`
  beside `always @*`, read under 1364-2005.
- `beginkw/dut.sv`: `` `begin_keywords "1364-2001"`` with `logic` a
  variable: § keywordNameLookup844 alone (the base rejects it in the exporter's
  lookup; § verilogKeywordSet844 does not fire on a `.sv` file).

Residues and partners under `cases/` (not judged by the gate):
`bit_always_comb` (no keyword version reads it, the row stays rejected while
golden reads it: slang's limit), `this_net` (Surelog PA0208, no golden; the law
writes a database), `sv_words/bit` (the `words/bit` text as `.sv`: both tools
reject), `inc_sv` (the `include` text with a `.sv` includer: both reject),
`beginkw_none` (the `beginkw` text without the directive: both reject). The
clauses are in `CLAUSES`.

## Step 4: uhdm2rtlil sv_tests/debug-directives

The row's one difference (`differ:file(1)`) is the constant of
`` `__FILE__``. Both tools expand it to the absolute path of the file (the
value of ours decodes to the same path as golden's when both run on the same
checkout). Golden keeps the macro's text as a STRING constant with the macro's
location (size 8 x the path's length); slang-uhdm writes the assignment's
folded value: an unsized UINT at the target's width (2048 bits) with no
location. That is a difference of the exporter, an open row, not of the
harness (measured again on a minimal `assign f = `__FILE__;`: the same
difference). A note for the harness: the value of a golden that holds an
absolute path is the path of the checkout that built it, while the golden
cache keys by the relative path; a cached golden of this row read from
another checkout would differ in value even once the form is golden's.

## Step 5: the audit

`scripts/audit_rejects.py`: the lexing rule is Surelog's measured one (the
file form `-sv <file>` does not make a file SystemVerilog; only `-sverilog`
or `-sv` with no file after it do). A row still rejected at one of the
sixteen words in a Verilog-lexed file is class S (`keyword set, slang's
limit`: no keyword version of slang reads that file). A new class-T
comparison: `lexing mode`, Surelog in full SystemVerilog mode while
slang-uhdm models its Verilog lexer for a non-`.sv` source (no
`--sverilog`), or the reverse. Found by it: uhdm2rtlil `mriscv_bind_sva`,
whose `top` directive puts `-sv` before `-top` (full SV mode for Surelog)
while slang-uhdm is not given `--sverilog`; the row is CMP_EQUAL in both
modes, so it is named, not changed.

Rerun on the gate's sweep (Surelog not run on the large and UVM rows; for
those its columns are the committed table's, Surelog being pinned): 6390
rows, class T empty, S 2661, B 947, V 757, `-` 2021, `?` 4 (the three
downstream rows the downstream baseline has not measured since they compile:
sv_tests/begin-keywords, port_sign_extend, various_port_sign_extend; and
SimpleCmdLineTest testflags, as before). The 35 T rows of the committed table
left it as compiled rows (25) or became S with slang's own diagnostic (the
rest); YosysBigSimAmber23 default is the one row the audit reads as
`keyword set, slang's limit`.

## Rows reached (surelog stage, both modes, final binary)

| row | before | now |
|---|---|---|
| Icarus contrib/gencrc.v, ivltests/scope5.v; YosysTests bytewrite_ram_1b.v, issue_00785/top.v, wreduce_memx/top_.v | SLANG_REJECT | CMP_EQUAL (both modes) |
| Icarus contrib/fifo.v | SLANG_REJECT | CMP_NOTEQUAL: a parameter range bound, golden `3'b111` (the folded value, size 3), ours `7` (size 64) |
| Icarus ivltests/drive_strength3.v; Keywords1364 | SLANG_REJECT | CMP_NOTEQUAL: the delay `#(d, 0)` of a gate instance (golden writes no operation where ours writes the `#(...)` list) |
| Icarus ivltests/udp_lfsr.v | SLANG_REJECT | STRICT_NOTEQUAL `endcol(8)`: the end column of an operation one past golden's |
| YosysOpenSparc (default) | SLANG_REJECT | CMP_NOTEQUAL: decompile of a sized constant |
| uhdm2rtlil sv_tests/begin-keywords (§ keywordNameLookup844) | SLANG_REJECT | CMP_EQUAL (both modes) |
| uhdm2rtlil port_sign_extend, various_port_sign_extend (a module named `ref`) | SLANG_REJECT | CMP_NOTEQUAL: the signed `logic_typespec` of a port |
| YosysBigSimAmber23 default (`--single-unit`) | SLANG_REJECT | SLANG_REJECT at `type` (a23_decode.v:175): the law abstains, the second parse of the single unit with the failing file and its includes mapped keeps syntax errors; with every file of the row mapped slang reports its own `identifier 'SVC' used before its declaration`, as the testflags mode now does |
| the other T rows and candidates | SLANG_REJECT | SLANG_REJECT, slang's own diagnostic after the keyword set is right (unknown module, redefinition, procedural net assignment, identifier used before its declaration, timescale, extern, package, parameter list) |
