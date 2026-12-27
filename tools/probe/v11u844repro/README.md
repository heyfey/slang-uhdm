# Pass 844, verifier: the keyword set of a file Surelog lexes as Verilog

Verdict: **ACCEPT-WITH-FIX** for both laws of the task and for the harness
change.

- § verilogKeywordSet844 (uhdm_main.cpp): ACCEPT-WITH-FIX. Two admission
  gaps fixed under the verifier's switches: the second parse wrote a database
  where Surelog reports PA0208 (`this` as a net or a variable: golden with an
  error, read by the harness as none), and a second parse kept whose
  compilation fails printed ITS diagnostic in place of the base's (the
  master's y04). A third: the second load carried a `-v` library file's
  first tree over beside its own new reading (`duplicate definition`).
- § keywordNameLookup844 (src/law/LawState.h `kwName844`): ACCEPT-WITH-FIX.
  Its activation (a run with a mapping or a `begin_keywords`) was narrower
  than golden: an escaped identifier whose text is a keyword (`wire \type ;`,
  `\int `, `\local `) fails the same lookup in every run, the base included
  (`source:1:1: error: expected identifier`). Extended under the verifier's
  switch. No corpus row has one; Verilator/t_var_escape.v and YosysTests
  issue_00981/top.v fail the lookup of an escaped name that is no
  identifier (`\9num `, `\$10 `): another class, named (item 5).
- The harness change (a probe case that is a lone `dut.v`; the audit's
  lexing rule): ACCEPT-WITH-FIX: the audit's reason text for the keyword
  set was not true of rows whose second reading holds another error;
  reworded, the table written again (item 6).

Base: the scratch commit b6519f0b39 (the pushed head 12047b6149 plus pass 840
as verified). The task's patch merged onto it without a conflict
(rebased.bin, md5 f506f999936c4d7fc2421e78980dd643 = the tree's build at the
merge); the base's build is pristine.bin (edb48524c77d56cc914990c0d706616f).

## The verifier's fixes

| law | switch | what |
|---|---|---|
| § thisNamesNoVariable844v (uhdm_main.cpp, in § verilogKeywordSet844's admission) | `R11V844_THISDECL_OFF` | the second parse is not kept when it reads `this` as the name of a data declaration or a net declaration of a mapped file (Surelog SV3_1aTreeShapeListener.cpp PA_RESERVED_KEYWORD: a Variable_decl_assignment or Net_decl_assignment named `this` is an error, also in a Verilog-lexed file) |
| § secondParseCompiles844v (uhdm_main.cpp, the same admission) | `R11V844_TRIALCOMPILE_OFF` | the second parse is kept only when a trial compilation of it holds no error; otherwise the first parse stands and the row prints the base's diagnostics and exit status, byte for byte |
| § escapedKeywordLookup844v (src/law/LawState.h, in `kwName844`) | `R11V844_ESCLOOKUP_OFF` | `kwName844` escapes a keyword segment in every run, not only in a mapped one; outside a mapped run `this` and `new` keep their text everywhere and `super`, `local` inside a dotted or scoped name (the lookups the base made with them succeed and stay as they were) |
| § libraryCarryByPath844v (uhdm_main.cpp, the second load's library carry) | `R11V844_LIBPATH_OFF` | a `-v` library file is named on the command line, so the second load reads it again under a new buffer; the first parse's tree of the same path is no longer carried over a second time (it was: slang reported `duplicate definition of 'sub'` on `dut.sv -v sub.v` with `wire bit;` in sub.v, where golden reads the row) |

`R11V844_OFF=1` turns the four off (with them off the binary is the
implementer's, measured below); `R11U844_OFF=1` with `R11V844_OFF=1` is the
base.

## Item 1: the merge and the switch-off identity

The cell runner is `runv.sh` of the verifier's scratch: Surelog (no `-sv`:
the file's name decides; `-parse -nobuiltin -nocache`, `-elabuhdm` in the
elaborated view) and five runs of ours per cell: the base (pristine.bin),
the verified binary, the verified binary with `R11U844_OFF=1 R11V844_OFF=1`,
the implementer's binary (rebased.bin) and the verified binary with
`R11V844_OFF=1`. 458 cells, both views (916 cell-views): the master's y01 to
y04, the implementer's 21 gate cases and 5 residue cells, and the
verifier's grids below.

| identity | result |
|---|---|
| every switch of the task off against the base: database bytes | 122 written, 122 identical; 794 written by neither |
| the same: exit status and stderr bytes | 916 of 916 identical |
| only the verifier's switches off against the implementer's binary: database bytes | 608 written, 608 identical; 308 by neither |
| the same: exit status and stderr bytes | 916 of 916 identical |
| every cell the verified binary rejects: stderr against the base's | 302 of 302 identical (the implementer's binary printed the second parse's diagnostic in 102 cell-views of 51 cells: y04, m04, m06, m07, the three `-v` cells, l02, the 32 `logic`/`bit`-type cells and the 15 `always_comb` cells of grid `c`) |
| exit status of ours | 0 or 3 only; uhdm-dump 0 on all 736 databases; uhdm-cmp 0/255 and uhdm-strictcmp 0/1/2 (no signal) |

The 35 T rows and 14 candidates of the implementer's table are rows of the
gate: their reading is the gate's (section 7), the small ones also by the
cell grid where the implementer had a minimal source.

## Item 2: the master's cells, and the admission of the second parse

| cell | golden | base | implementer | verified |
|---|---|---|---|---|
| y01 (ports, nets, a reg, parameters, a genvar, a generate label) | written, 0 errors | rejected | STRICT_EQUAL both views | STRICT_EQUAL both views (237 / 214 objects) |
| y02 (module, function, task, formals, instances, named connections, override, defparam, hierarchical reads) | written | rejected | STRICT_EQUAL | STRICT_EQUAL (332 / 352) |
| y03 (macros, a hierarchical read) | written | rejected | STRICT_EQUAL | STRICT_EQUAL (168 / 160) |
| y04 (`logic [1:0] x;` in one module, `wire new; reg var;` in the other) | written, 0 errors | rejected, `7:8: expected a declaration name` | rejected, prints `2:3: use of undeclared identifier 'logic'` (the second parse's) | rejected, prints the base's bytes (`7:8: expected a declaration name` ...), exit 3 |

What the tool prints for a row whose second parse is not kept: the first
parse's diagnostics, the base's bytes and exit status (measured: 302 of 302
rejected cell-views). That is the reading of the file under 1800-2017, the
one the user gave the tool; the second reading is an attempt the tool makes
on its own.

**The admission** (implementer: no parse error and no 1800-2017 keyword
outside the sixteen lexed as an identifier, none of the sixteen lexed as a
keyword, in a mapped file). How it is decided: every token of the second
parse's trees (the skipped tokens of error recovery too) whose root file is
mapped. Under 1364-2005 every SystemVerilog keyword is an identifier, so a
SystemVerilog construct of a mapped file shows as such an identifier and
the second parse is dropped; what remains are the sixteen themselves written
as keywords (`logic x;`), which 1364-2005 reads as identifiers: a type name
the elaboration cannot resolve. The grid below found no source on which
slang accepts such a reading without an error; two gaps did exist and are
fixed (`this` and the trial compilation, above).

Grid `c` (generated by `gen.py`): each of the sixteen as a name (a net; `this`
as a port), crossed with ten SystemVerilog constructs (`always_comb`, `logic`
as a type, `int`, `unique case`, an `interface`, `'0`, `++`, `inside`, a
`typedef`, `bit` as a type) in the same file, and for six words (bit, new,
do, soft, type, global) in ANOTHER file of the command, `.v` and `.sv`, with
and without one compilation unit: 300 cells, 600 cell-views.

| outcome (600 cell-views) | count |
|---|---|
| the base compiles (randomize, sample: no slang keyword) and is unchanged | 36 (28 equal, 8 not equal at the `logic`/`bit` typespec: item 3) |
| reached by the task, compiled and STRICT_EQUAL | 300 |
| reached, compiled, not equal | 28: the `logic` or `bit` TYPE in the other `.v` file, read at 1800-2017 by the first parse (item 3's class); none at the name |
| rejected by both | 0 |
| rejected by us only | 236: slang's limit. The word beside a SystemVerilog keyword 1364-2005 takes (`always_comb`, `int`, `unique`, `interface`, `inside`, `typedef`) or beside one of the sixteen as a type (`logic`, `bit`): no keyword version of slang reads the file; 1800-2009/2005 (soft, global) keep `logic`/`bit` keywords and the admission drops them. The 32 `always_comb` cells also hold slang's own `cannot assign to a net within a procedural context` (Surelog accepts) |

**A database written from a second parse that golden does not write: 0** on
the verified binary over the 916 cell-views and on the gate (section 7). On
the implementer's binary: 22 cell-views (11 cells: `this` declared as a
net or a variable, `wire`, `tri`, `reg`, `integer`, `real`, a vector, a
function's and a named block's local, `wire this = a;`, a non-ANSI `reg
this` or `wire this` beside `output this`; Surelog PA0208, golden with an
error, which the harness reads as none). One more pair of cells writes a
database golden does not write on both binaries, the base included: Surelog
given `-sv` with no file after it (full SystemVerilog mode) and our tool not
given `--sverilog` (cells `lexmode/sv_alone_end`, the harness's translation:
section 6).

The `this` boundary (Surelog SV3_1aTreeShapeListener.cpp: PA_RESERVED_KEYWORD
for a Variable_decl_assignment or Net_decl_assignment named `this`): golden
with the error at the 11 places above; a name, golden's, as an ANSI port, an
ANSI `output reg`, a non-ANSI `output this` and `output reg this`, a task's
formal, a genvar, a parameter, a module, an instance, a subroutine, a label
(cases `tests/probe/v11u844repro/this/`, residues
`tools/probe/v11u844repro/cases/this/`).

## Item 3: Surelog's rule against the tool's

**Files** (cells `d`, a `.v`-style cell `wire bit;`):

| how the file reaches the tools | Surelog | the tool | verdict |
|---|---|---|---|
| `dut.v`, `dut.vh`, `.svh`, `.SV`, `.vlog`, `.verilog`, `.txt`, no extension | Verilog | Verilog | equal (STRICT_EQUAL) |
| `dut.sv` | SystemVerilog | SystemVerilog | rejected by both |
| `-sv dut.v` (and inside a `-f` file) | Verilog (reproduced: the file form does not change the lexer although ParseFile.cpp reads `isSVFile`) | Verilog | equal |
| `-sverilog dut.v` (harness: `--sverilog`) | SystemVerilog | SystemVerilog | rejected by both |
| `dut.v -sv`, `-sv -nocache dut.v` (full SV mode) | SystemVerilog | Verilog: the harness gives no `--sverilog` | we write, golden none (section 6) |
| `-f files.f` | Verilog | Verilog | equal |
| `dut.sv -v sub.v` | Verilog for sub.v | Verilog | implementer: rejected by us only (`duplicate definition`); verified: equal |
| `dut.sv -y lib +libext+.v` | Verilog | Verilog | equal |
| `dut.sv -y lib +libext+.sv` | SystemVerilog | SystemVerilog | rejected by both |
| `.vh` included from `.v` / from `.sv` | the includer's mode | the includer's mode (mapped with the includer) | equal / rejected by both |

**Macros across files of the two modes** (one compilation unit): a macro of
a `.v` file holding `bit` as a name, expanded in a `.sv` file: Surelog lexes
the expansion as SystemVerilog (syntax error), we reject: both. The reverse
(`.sv` macro, `.v` use) and a `.v` macro used in another `.v` file: golden,
we reject (the law does not reach a macro defined in another file: the
error's file is not the file whose token is the word). A `.vh` included
from a mapped `.v` AND from a `.sv` file: the mapping follows the path, so
the `.sv` inclusion is read under 1364-2005 too; its `logic` fails the trial
compilation: rejected by us only, the base's diagnostics.

**Where the first parse succeeds and the readings differ** (cells
`b`, `firstparse`): the sixteen written as KEYWORDS in a `.v` file, which
slang reads as 1800-2017 keywords and Surelog as identifiers. The task does
not touch these (bytes = base on all 42 cell-views); they are an open class
of the lexing mode, named here:

| construct in a `.v` file | golden | ours (base = task) |
|---|---|---|
| `logic [1:0] q;` | written: the `logic_typespec` spans the word only (2:3-2:8), no `vpiNetType` on the net | CMP_NOTEQUAL: typespec 2:3-2:14 (with the range), `vpiNetType:36` |
| `bit [1:0] q;`, `byte q;` | written: the typespec spans the word only | STRICT_NOTEQUAL endcol (bit), CMP_NOTEQUAL (byte) |
| `this.x` in a class | written | STRICT_NOTEQUAL endcol |
| `do ... while`, `final`, `ref` formal, `expect`, `soft` constraint, `global clocking` | syntax error (no golden) | written (base's: outside the claim) |
| `new[2]`, `parameter type`, `randomize()`, a covergroup's `sample()` | golden with errors (none for the harness) | written (base's) |
| `var [1:0] q;` | written | CMP_NOTEQUAL, the same in a `.sv` file (another mechanism) |

The rule of the first three lines can be stated once (a type keyword of the
sixteen in a Verilog-lexed file is a type NAME to Surelog: its typespec
spans the word), but it is a law on the database's content, not on the
input: not fixed here; the rows it holds are open rows of that class.

## Item 4: the lookups

`grep -n 'parseName\|fromText\|lookupName\|Lexer' src/*.cpp src/*.h
src/law/*.h uhdm_main.cpp`: 87 `lookupName(` calls of the seven emitter
sources go through `kwName844`. NOT through it: three calls in
src/EmitHelpers.h (7854 `boundFormOk648v`, a ScopedName in a range bound;
16568 `addOvRisk109`, each identifier of an addition over an overridden
parameter; 16626 `memberReadEnc109`, `a.b` over a parameter). Measured on
cells `l` (both views): an overridden parameter named `bit` in a bound
(`[bit+1:0]`) and `var` beside `W` reach the second and pass (STRICT_EQUAL:
the path is not taken with a keyword name there); the first and third need
a hierarchical name in a constant expression, which slang rejects itself
(`reference to 'W' by hierarchical name is not allowed`, l02, golden
reads it). The two `fromText` calls parse fixed texts of the exporter.

| site (Verilog-lexed file) | golden | ours |
|---|---|---|
| `u.bit.w` (a keyword in the middle), `u.new.w`, `u.new`, `u.this`, `bit.w` (first) | the name as written | STRICT_EQUAL |
| an upward `this.x` (a module named `this`) | written | STRICT_EQUAL |
| `defparam new.var = 3` | written | STRICT_EQUAL |
| `u.do` (a task call) | `method_func_call` | CMP_NOTEQUAL: `task_call`; the same with a plain name (`u.dox`): the base's mechanism |
| a function named `byte` called in a `localparam` | written | STRICT_EQUAL |
| `final.w` (generate-if label), `do[1].w` (generate-for label) | written | STRICT_EQUAL |
| struct member, enum constant, modport, package, class | not in the Verilog set: `struct`, `enum`, `modport`, `package`, `class` are keywords there | (the second parse is dropped) |
| an escaped keyword name `\type `, `\int ` in a `.sv` or `.v` file | the text (`type`) | base and implementer: rejected `source:1:1: expected identifier`; verified: STRICT_EQUAL |
| `\local ` | the text | base: rejected; verified: STRICT_EQUAL |
| `\new `, `\typ ` | the text | STRICT_EQUAL on every binary |
| `u.\int .w`, `u.\foo .w` | `u.int.w`, `u.foo.w` | CMP_NOTEQUAL: the hierarchical path keeps the backslash (`u.\int .w`); the base writes the same for any escaped name: another mechanism, residue `cases/hier/escaped_int_mid` |
| `\this ` | Surelog PA0208 (golden with an error) | written, the base's bytes |

## Item 5: the new open rows and the rest of the class

The gate's movers (section 7) are the implementer's set, row for row; the
verifier's four laws move no row of the four stages (they keep the first
parse, or reach no corpus row). First difference of each row the task
compiles that is not equal (uhdm-cmp, then a dump diff), and whether it
stands on a keyword name:

| row | first difference | on a keyword name |
|---|---|---|
| Icarus/contrib/fifo.v (both) | a range bound over a parameter: golden `3'b111` (BIN, size 3), ours `7` (INT, size 64) | no (`expect` is a port elsewhere) |
| Icarus/ivltests/drive_strength3.v (both) | the gate delay `#(1,1)` of `buf (weak0,weak1)`: ours writes a `vpiDelay` operation golden has not | no |
| Icarus/ivltests/udp_lfsr.v (both) | the span of `~i` in a port connection (endcol 32 against 33) | no (`new` is a reg elsewhere) |
| Keywords1364 (both) | the delay `#(d, 0)` of an instance (an operation where golden has another shape) | no (`int` is the connection beside it, equal) |
| YosysOpenSparc (default) | the decompile of a sized constant | no |
| port_sign_extend, various_port_sign_extend (both) | the span of the `logic_typespec` of `reg signed [2:0] tmp8 [0:0]` | no (the module named `ref` is equal) |

**The rest of the class.** `kwsearch.py` over the gate's SLANG_REJECT rows
of the Surelog and uhdm2rtlil stages: a row whose Verilog-lexed sources (and
their inclusions) hold one of the sixteen as a token. 50 row-views of 25
rows, each with its reason (the gate's detail, the audit class, and a traced
run of ours where the class was not plain):

| rows | word | reason |
|---|---|---|
| ClassFuncProto, ModPortTest | bit, logic | B: golden with errors (Surelog CP0317, CP0311) |
| PoundParam | logic | S: `missing '(' in parameter list` (slang's grammar, the base's first error) |
| UnitElabExternNested | logic, type | S: `missing implementation for extern module` |
| UnitPackage | bit | S: `use of undeclared identifier` (a `.pkg` file's order) |
| UtdSV/pad_jbusl.v, pad_jbusr.v, Yosys and YosysTestSuite svinterfaces (8 rows), issue_00134/testbench.v, issue_00342/testbench.v, simple/alu/testbench.v, wreduce_memx/testbench_.v | ref, logic, do | S: `unknown module` (the sources name a module of another file: slang's elaboration) |
| UtdSV/sparc_ffu_ctl_visctl.v | logic (`wire logic;`) | traced: the second parse is read and not kept by § secondParseCompiles844v: `unknown module 'dff_s'`; the base's diagnostics |
| Yosys/simple/memory.v, YosysTestSuite/simple/memory.v | bit | S: `redefinition of 'rst'` |
| YosysBigSimAmber23 (both) | type | traced: the second parse is not kept (its error: under 1364-2005 `identifier 'SVC' used before its declaration` in a23_functions.v, an include order slang rejects in one unit) |
| YosysBigSimPong, YosysIce40 | new, sample | S: `design element does not have a time scale defined` |
| issue_00134/top.v | do | S: `cannot assign to a net within a procedural context` |

No row of the class is left whose reason is the second parse. Two rows the
verifier predicted to move did not: Verilator/t_var_escape.v and
YosysTests/regression/issue_00981/top.v stay SLANG_REJECT with
`source:1:1: expected identifier`. Traced: the lookup that fails is of an
escaped name whose text is no identifier at all (`\9num `, `\$10 `), not a
keyword; `kwName844` escapes keyword segments only. That is another class
(escaped names whose text is not a simple identifier, the base's
mechanism), named for a later pass.

## Item 6: the harness, the audit, the documents; item (i)

**The probe harness.** A directory with `dut.v` and no `dut.sv` is a case
lexed as Verilog (Surelog `-parse -nobuiltin -nocache dut.v -mt 0 -mp 0`,
key over the first four; ours `dut.v --single-unit --nobuiltin`); a
`dut.sv` case keeps `SL_ARGS[:5]` in its key, unchanged. A directory with
both files is a `dut.sv` case whose key hashes the `dut.v` text too (every
non-LAW file of the directory, as before). On the verifier's run of the
probe stage of passes 830 to 849 (860 cases): 860 EQUAL, goldens built now 16
(the verifier's new cases), from the cache 844 (every older case and the
implementer's 21). The law index reads `dut.v` cases (`tests/LAWS.md` lists
them); its `--check` passes.

**`-sv` with no file after it.** Surelog's full SystemVerilog mode. The
harness puts `-sv` before `-top` in 196 uhdm2rtlil rows (a `top` directive
and a `.sv` source) and Surelog's suite row Rsd has `-sv` before an option;
slang-uhdm is not given `--sverilog` there. Only one such row has a
non-`.sv` source (mriscv_bind_sva, CMP_EQUAL, its first parse clean: the
task does not reach it). The translation is not changed here: it would move
the rows of svModeAllFiles188; named, as the implementer did.

**The audit.** `scripts/audit_rejects.py` on the verifier's gate (the
Surelog, uhdm2rtlil, sv-tests and probe csvs of the gate; the downstream
baseline; sv-tests control the gate's matrix; Surelog not run on the rows of
the implementer's skip pattern, whose Surelog columns are the committed
table's, Surelog being pinned): 6390 rows, the implementer's row set.
Classes: S 2661, `-` 2021, B 947, V 757, `?` 4, T 0, the implementer's
totals. The `?` rows (slang-uhdm writes a database now, the downstream
baseline has not measured them since): downstream sv_tests/begin-keywords,
port_sign_extend, various_port_sign_extend; Surelog SimpleCmdLineTest
testflags (as in the committed table: a row whose database is suppressed).
Against the implementer's table: equal byte for byte but 20 row-views of 10
rows, all class S of the keyword set, every difference made by
§ secondParseCompiles844v (the row prints the first reading's diagnostics
now, so the audit finds the word at the first error and reads the row as
the keyword set): PoundParam, UtdSV/pad_jbusl.v, UtdSV/pad_jbusr.v,
UtdSV/sparc_ffu_ctl_visctl.v, Yosys/simple/memory.v,
YosysTestSuite/simple/memory.v, YosysBigSimAmber23,
YosysTests/regression/issue_00134/testbench.v and top.v,
YosysTests/simple/wreduce_memx/testbench_.v (both modes each; the
reason column, and for sparc_ffu_ctl_visctl.v and Amber23 testflags the
diag and the definitions slang names). The reason text of that class said
`no keyword version of slang reads the file`, which is not so for these
rows: the second reading parses and holds another error of slang's (traced:
sparc_ffu_ctl_visctl.v `unknown module 'dff_s'`, Amber23 `used before its
declaration`). The verifier changed the text (and the script's comment and
tests/README.md) to `the reading under a keyword version that frees it was
not kept (no keyword version reads the file, or that reading holds another
error of slang's)` and wrote the table again from the run: 
`tests/rejects_audit.csv` of the verified patch is that table. Its rows
outside the 20 are the implementer's bytes. Leaving the committed table: the
implementer's 26 row-views (the 25 the task compiles, and
Verilator/t_gen_self_return.v default, a `?` row of the committed table
that is SURELOG_FAIL in the baselines, no row of a reject); nothing else;
t_var_escape and issue_00981 stay in it (item 5).

**The documents.** GOLDEN_EQUIVALENCE.md 2.2, tests/README.md and
tests/probe/README.md say what the tool does: the first reading stands, the
second (newest version freeing the words used) only after a failure in
Verilog-lexed files at the words, kept when it has no error, compiles, lexes
no other keyword as a name and names no net or variable `this`; not kept,
the first reading's diagnostics; `--map-keyword-version`, `--sverilog`,
`--std` decide alone; escaped keyword names are looked up as names; a
lone `dut.v` probe case. No "exception", no record of who decided what, no
count of the audit's classes in either document.

**Item (i): `__FILE__` in cached goldens.** Of the 126605 goldens of the
current Surelog in the cache, 570 hold an absolute path as a STRING value
(a `__FILE__` expansion): 353 the main checkout's path, 217 the path of
another checkout (`.../wt/bump/...`: UVM 1800.2-2020.3.1 and uvm-1.2
sources, IncompTitan's sources). Joined with the `golden cache hit` lines
of the control sweep base841 (every stage): the 353 serve 168 Surelog-suite,
165 sv-tests and 20 uhdm2rtlil row-views; of the 217 only IncompTitan (both
modes) is served, a SLANG_REJECT row that compares nothing. So no compared
row reads a golden holding another checkout's path today; a golden that does
would differ in value by the harness alone (the key holds the relative path,
the value the absolute one). uhdm2rtlil sv_tests/debug-directives is an
exporter row (the implementer's reading: golden's STRING constant against
our folded UINT), confirmed.

## Residues

| case | first difference / reason |
|---|---|
| `cases/trial/y04`, `m04_vh_both`, `m06_defv_type_usesv`, `m07_defv_kwmacro_usesv` | rejected by us only: one of the sixteen as a type beside another as a name; no keyword version of slang reads the file (slang's limit) |
| `cases/macro/m02`, `m03`, `m13` | rejected by us only: a macro defined in another file holds the word; the law does not reach it |
| `cases/macro/m01`, `m12` | rejected by both |
| `cases/firstparse/*` | first parse clean, the lexing mode differs (item 3's table) |
| `cases/lexmode/sv_alone_end` | Surelog in full SV mode, the tool not told (harness) |
| `cases/hier/escaped_int_mid` | the hierarchical path keeps the escaped spelling (the base's mechanism) |
| `cases/this/*` | Surelog PA0208: no golden; the first parse stands |
| `cases/lib/v_file`, `cases/lib/y_dir` | STRICT_EQUAL on the verified binary (library cases cannot be probe cases: they need their own command line) |

## Surelog bugs

None confirmed by this pass. Surelog's `-sv <file>` does not make the file
SystemVerilog (`isSVFile` is read in ParseFile.cpp, measured without
effect): the LRM does not define the option; not a bug of the language.

## Item 7: the gate and the content scan

`tests/sweep.sh --corpus "probe surelog uhdm2rtlil svtests"` on the frozen
verified binary (the tree's build, the md5 in the report), after
`scripts/law_index.py` and its `--check`. Exit status 0.

    probe       regressions=0 conversions=0 changes=0 only-fresh=115 only-committed=0
    surelog     regressions=0 conversions=10 changes=9 only-fresh=0 only-committed=0
    uhdm2rtlil  regressions=0 conversions=4 changes=4 only-fresh=0 only-committed=0
    svtests     regressions=0 conversions=0 changes=0

No SLANG_CRASH in any stage. The movers against the prediction written
before the gate (`predict.txt` of the verifier's scratch):

| mover | predicted | read |
|---|---|---|
| probe: 52 + 26 fresh cases of passes 840 (the base) | yes | yes |
| probe: 21 fresh cases r11u844repro, 16 v11u844repro | yes | yes (115 fresh, all EQUAL) |
| surelog CONVERSION SLANG_REJECT to CMP_EQUAL (both modes): Icarus/contrib/gencrc.v, Icarus/ivltests/scope5.v, YosysTests bytewrite_ram_1b.v, issue_00785/top.v, wreduce_memx/top_.v | yes | yes |
| surelog CHANGE SLANG_REJECT to CMP_NOTEQUAL (both): Icarus/contrib/fifo.v, Icarus/ivltests/drive_strength3.v, Keywords1364; to STRICT_NOTEQUAL endcol (both): Icarus/ivltests/udp_lfsr.v; to CMP_NOTEQUAL (default): YosysOpenSparc | yes | yes |
| uhdm2rtlil CONVERSION (both): slang_issues/issue_1126 (the base's pass 840) and sv_tests/begin-keywords (the task) | yes | yes |
| uhdm2rtlil CHANGE SLANG_REJECT to CMP_NOTEQUAL (both): port_sign_extend, various_port_sign_extend | yes | yes |
| surelog Verilator/t_var_escape.v, YosysTests/regression/issue_00981/top.v leave SLANG_REJECT (escapedKeywordLookup844v) | yes | NO: they stay SLANG_REJECT; their failing lookup is of an escaped name that is no identifier (item 5) |
| svtests | none | none |

The begin_keywords rows: 1364_2005, BeginKeywords and the chapter-5 5.6.4
begin-keywords test stay CMP_EQUAL (their databases byte-identical to the
control, below), sv-tests 5.6.4 EQUAL; Keywords1364 and uhdm2rtlil
sv_tests/begin-keywords move as listed; Verilator t_dpi_vams, t_vams_basic,
t_vams_wreal stay SLANG_REJECT (`use of undeclared identifier`, slang's own:
the VAMS keywords are not the sixteen), t_preproc_kwd SURELOG_FAIL.

**Content scan** (`scripts/content_scan.sh` against the control sweep
base841): 73601 database pairs whose bytes differ (every other pair is
byte-identical, the begin_keywords rows that stay equal among them); 73455
of them STRICT_EQUAL (ids and the symbol table only).

| verdict | rows | reading |
|---|---|---|
| ONLY_SWEEP | 140 | the 115 fresh probe cases above and the 25 row-views the task compiles (19 Surelog, 6 uhdm2rtlil): every one a listed mover |
| NOT_EQUAL | 4 | uhdm2rtlil slang_issues/issue_1126 (both modes) and Surelog Earlgrey_f49474bc (both modes): pass 840 of the base, predicted |
| RAW_STRICT_EQUAL | 2 | probe r11u123canon/arms/t07_nested_struct_dag16 and sv-tests generated/tnoc: other bytes, strictly equal. t07 measured: the verified binary writes the base's bytes (pristine.bin, md5 equal, run twice); the control's bytes are the control binary's, not this task's; both rows read RAW_STRICT_EQUAL in the scans of passes 838, 840 and 842 against the same control |

No row outside the task's own cases and the base's pass 840 moved.

## Landing check (master, land-change 1a)

The verified patch applied on the head, which holds passes 840 and 842
(the merge was clean, and the sixteen changed files and the 140 new
files read as in the verifier's tree). The tree's build is the landing
binary. Base binary: the build of the head.

- 233 held-out cells of earlier landings (231 with a golden in the
  elaborated view): every one keeps the base's bytes in both views. The
  task changes what the tool reads, not what it writes for a design it
  read before.
- The master's cells (`landing/z01` to `z04`, each one `dut.v`). z01
  (`type`, `ref`, `new` and `do` as ports), z02 and z03 are rejected on
  the base and read STRICT_EQUAL in both views. z04 holds `logic` as a
  type in one module and `new` and `var` as names in another: golden
  reads it, no keyword version of slang does, and the tool rejects it
  with the base's diagnostics, byte for byte.
- The task's cells that are a lone `dut.sv` (10): five gate cases read
  STRICT_EQUAL in four views (the two views, each also as a single
  compilation unit), three of them rejected on the base; three evidence
  cells are rejected by Surelog too; the two library cells need a
  command line and are read by the gate's harness only.
- No run of our binary dies on any cell.

### The landing gate

One full gate of five stages on the landing binary (exit 0), against the
head's baselines:

- probe: `regressions=0 conversions=0 changes=0 only-fresh=37
  only-committed=0`: the task's 37 cases.
- surelog: `regressions=0 conversions=10 changes=9`: five batch
  commands in both modes are EQUAL (`Icarus/contrib/gencrc.v`,
  `Icarus/ivltests/scope5.v`, YosysTests `bytewrite_ram_1b.v`,
  `issue_00785/top.v` and `wreduce_memx/top_.v`). `Icarus/contrib/fifo.v`,
  `Icarus/ivltests/drive_strength3.v` and `Keywords1364` in both modes
  and `YosysOpenSparc` in the default mode compile now and read
  CMP_NOTEQUAL, `Icarus/ivltests/udp_lfsr.v` reads STRICT_NOTEQUAL
  (`endcol`). None of the first differences stands at a keyword name
  (item 5).
- uhdm2rtlil: `regressions=0 conversions=2 changes=4`:
  `sv_tests/begin-keywords` is EQUAL in both modes, `port_sign_extend`
  and `various_port_sign_extend` compile now and read CMP_NOTEQUAL.
- downstream: `regressions=0`: the three tests of uhdm2rtlil that
  compile now read IDENTICAL.
- svtests: `regressions=0 conversions=0 changes=0`.

The 13 rows that compile now and are not equal are open rows, named in
`results/opened_by_gate_coverage.txt` (item 7). The audit's table lost
the three downstream rows that hold a database now.

The content scan against the sweep of the head lists the 37 fresh cases
and the 25 rows the task compiles, and nothing else: no database of a
row that was compared before moved.
