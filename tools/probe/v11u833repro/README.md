# v11u833repro: verification of task 833 (the batch rows, the false rejects of the translation, § std2023Default833)

Verdict: accept with fixes. Batch rows: accept. File lists: accept. Tab:
accept. Valueless define: accept. § std2023Default833: accept (clause pairs
made minimal; the re-execution kept, section 5c). Audit: accept with fixes
(the keyword set as class T, 35 rows; the machine path removed from the
table). No database the base wrote moved.

The task changes the harness (scripts/verify_golden.py, scripts/check_probe.py,
scripts/downstream_uhdm2rtlil.py, scripts/svtests/svtests_matrix.py, the new
scripts/audit_rejects.py and tests/rejects_audit.csv, tests/README.md,
GOLDEN_EQUIVALENCE.md) and adds one law to uhdm_main.cpp (§ std2023Default833,
switch `R11U833_STD2023_OFF`). This verification read the harness diff whole,
ran one full sweep of the five stages on the delivered binary, the content scan
against the control sweep of the base, and compared what the two tools read row
by row on samples (Surelog's own `-verbose` listing against the files slang-uhdm
opened, traced with `strace`).

## 1. Changes of behaviour the implementer's report does not name

Measured by rebuilding the commands of every row with the base's harness and
with the patched one (each row's working directory, Surelog argv, slang-uhdm
argv, or the status the harness gives without a run) and listing the rows that
differ: 2743 Surelog-suite rows and 5770 uhdm2rtlil rows are unchanged, 65 and 2
differ, 36 batch rows are replaced by 10824 per-command rows.

1. **Every `+` option other than `+incdir+`, `+define+`, `+libext+` is now
   dropped** for slang-uhdm (`surelog_ignores` in `translate`); before, only
   `+liborder`, `+librescan`, `+libverbose`, `+nolibcell` and the
   IRRELEVANT_PREFIX options were, and any other `+` word made the row
   UNTRANSLATABLE. Surelog reads past every such word
   (CommandLineParser.cpp, the `CMD_PLUS_ARG_IGNORED` branch after
   `plus_arguments_`), so this is faithful; no existing row's command moved.
2. **A word that is a number, a `.c`/`.cc`/`.cpp` file or names `.vlt` is no
   longer a source** (`split_sources`, default mode). Surelog's `is_number` is
   wider than the harness's `isdigit` (any word of `-.0123456789`): no row of
   the corpora holds such a word outside an option's argument, so nothing
   differs today.
3. **Every existing row with a `-f` changed its slang-uhdm command, in both
   modes**, not only the three the report names: AzadiRTL, BasicOh,
   CoresSweRV, CoresSweRVMP, Earlgrey_0_1, Earlgrey_Verilator_0_1,
   Earlgrey_f49474bc, Ibex, IbexGoogle, SVSwitch, SimpleCmdLineTest (and their
   folded rows). Default mode passed `-f <file>` to slang verbatim; both modes
   now pass the file's words. Their Surelog commands, and so their cache keys,
   are unchanged. The scan (section 2) shows which databases moved.
4. **Default mode can now read UNTRANSLATABLE**, when a file list holds a flag
   the table cannot translate (no row does today).
5. **The valueless define reaches every stage**: besides Sky130Cell, the
   commands of ibex_top_tracing (`-DRVFI=`), Earlgrey, Earlgrey_0_1,
   Earlgrey_f49474bc (`+define+SYNTHESIS=`), RiscV (`+define+DEBUG=`), Ibex,
   Earlgrey_Verilator_0_1, the sv-tests rows with `:defines: TEST_VAR` or
   `VERILATOR`, and every downstream row (`-DSYNTHESIS=`) changed.
6. **The reason of a probe SLANG_FAIL row and of an sv-tests reject** is now
   slang's smallest error line (`reject_reason`), not the last line of stderr
   (check_probe.py) or the first error of the log (svtests_matrix.py). This is
   why the three other stages' scripts are in the diff (with the define
   spelling, and in the downstream stage the file-list expansion: no
   downstream test has a `-f`). The gate does not compare a reason.
7. **`--filter` matches the row name**, so `--filter '^Icarus$'` no longer
   selects the Icarus rows (`^Icarus/` does).
8. **YosysOldAes's Surelog argv changed** (the tab): new cache key, its two
   goldens are built anew.
9. **The 30 VHDL rows no longer run Surelog** (four of them were TIMEOUT rows
   in testflags mode: the sweep is shorter by those runs).
10. scripts/audit_rejects.py builds the downstream rows' commands with a copy
    of the downstream stage's translation, not by calling it (one
    implementation is the claim of the documents: a nit).
11. **tests/rejects_audit.csv named a machine path** in 373 sv-tests rows,
    and holds nine of the script's twelve columns; the script read
    `--results` only under the baselines' file names (section 6, fixed).
12. **Two new batch rows are not cached and rerun Surelog every sweep**
    (Verilator/t_gen_self_return.v TIMEOUT, Verilator/t_func_const_bad.v
    SIGABRT on a failed allocation: section 3).

Nothing changes the command, the arguments, the working directory, the cache
key, the timeout or the verdict of an existing row beyond items 3, 5, 8 and 9
(item 6 changes only a reason's text).

## 2. No database of an existing row moves

One full sweep of the five stages (tests/sweep.sh, 6 jobs, frozen copy of
the tree's build), then scripts/content_scan.sh against the control sweep of
the base (pass 831, the head this patch stands on).

Statuses against the committed baselines:

| stage | regressions | conversions | changes | only in the sweep | only in the baseline |
|---|---|---|---|---|---|
| probe | 0 | 0 | 0 | 6 (the six new cases, EQUAL) | 0 |
| surelog | 5016 = 4980 new batch rows that are not equal + 36 old batch rows gone | 3 | 32 | 10808 | 36 |
| uhdm2rtlil | 0 | 4 | 2 | 0 | 0 |
| downstream | 0 | 2 (to IDENTICAL; the stage prints no line for them) | 1 | | |
| svtests | 0 | 0 | 0 | | |

No row the baseline holds left its status for a worse one. The conversions:
SimpleCmdLineTest default (the `-f` list), YosysOldAes both modes (the tab),
lrm_array_map and lrm_soft_union both modes (the law). The changes: 30 VHDL
rows (SLANG_REJECT or testflags TIMEOUT to `VHDL`), Sv2023SoftUnionTolerance
and lrm_inside_tolerance both modes (SLANG_REJECT to CMP_NOTEQUAL: compiled at
1800-2023, an open row each). The downstream csv differs from
results/downstream_uhdm2rtlil.csv in three rows, the same three: lrm_array_map
and lrm_soft_union IDENTICAL, lrm_inside_tolerance EQUIVALENT (was
SLANG_REJECT). No SLANG_CRASH in any stage; the TIMEOUT rows are the
baseline's (sv-tests uvm_tb_build_ss_tb, downstream issue_6016 both TIMEOUT)
and the one new batch row of section 3. Reasons changed on rows whose status
did not: 4 Surelog-suite rows (the `-f` rows, whose slang now reads the list's
files: a later file's error), 3 probe rows and 122 sv-tests rows (the reason
is now the first error, item 6 of section 1). The golden cache served 18893
of 18896 Surelog runs.

The content scan: 79323 pairs of databases differ in bytes; 72984 are
STRICT_EQUAL and 2 RAW_STRICT_EQUAL (t07_nested_struct_dag16 and the sv-tests
Tnoc row, both too large for the re-expanded walk, as on every scan of this
base); 6337 are ONLY_SWEEP, rows without a database in the control: the six
new probe cases, 3952 default and 2373 testflags Surelog-suite rows (the
3949 + 2371 batch rows with a database, SimpleCmdLineTest, YosysOldAes and
Sv2023SoftUnionTolerance) and the three lrm rows in both modes of uhdm2rtlil.
No pair holds any other verdict and no database of the control is missing:
no database the base wrote moved. Every database the patch adds belongs to
a row the base rejected, never compared, or did not have.

## 3. The batch rows are true comparisons

**(a) Names and counts.** Counted from the batch files themselves (every
non-empty line of the 33 `-batch` files of the Surelog suite, each source word
classed by extension): 21965 lines, 5404 that name Verilog/SystemVerilog
sources, 16561 that name VHDL only. Per test: GoogleSet1Of6..6Of6 189 each,
Icarus 697, ParamLine 10, Sky130Cell 186, Sky130Udp 23, TestBatchMode 2,
Unisim 250, UtdSV 300, Verilator 837, Yosys 253, YosysTests 1309,
YosysTestSuite 281, Zachjs 122; the 15 VHDL-only tests (Ghdl*, Nvc*,
IeeeVhdlPackages, VhdlCompliance*) one `VHDL` row each. The sweep has the same
5404 rows per mode: names `<test>/<path of the first source>`, unique, `@<n>`
only where one source is named by several lines (ParamLine `dut.sv@2..@10`),
at most 103 characters, no machine path; a second discovery gives the same
names in the same order. ParamLine's ten default rows are one command ten
times (default mode drops `-P`): ten equal rows, honest but redundant.

Batch rows of this sweep (on the base of pass 831):

| mode | CMP_EQUAL | CMP_NOTEQUAL | STRICT_NOTEQUAL | SLANG_REJECT | SURELOG_FAIL | TIMEOUT | NO_DATABASE |
|---|---|---|---|---|---|---|---|
| default | 3613 | 309 | 27 | 1259 | 195 | 1 | 0 |
| testflags | 2176 | 183 | 12 | 947 | 115 | 0 | 1971 |

(The implementer's gate, on an older binary, read 37 default STRICT_NOTEQUAL:
ten Icarus/Yosys rows read `differ:line` there and equal here, from the base,
not from the task.) The TIMEOUT is Verilator/t_gen_self_return.v, Surelog's
(slang-uhdm writes its database at once); it is not cached and costs its
timeout every sweep. Verilator/t_func_const_bad.v is a SURELOG_FAIL that is
not cached either: Surelog aborts on a failed allocation (tcmalloc,
`std::bad_alloc`; under a 5 GB cap after 20 s), a death by SIGABRT, which the
cache counts as the machine's. Without a cap it allocates until the allocator
fails, every sweep: a cost and a memory risk for the sweep to record.

Every batch row was checked by script for the same sources, defines (up to
the `=` of a valueless define), include directories, tops and libraries on the
two sides: default 5404 of 5404, testflags 3433 of 3433 (1971 NO_DATABASE).

**(b) Inputs, per status (default mode).** 197 rows: CMP_EQUAL 40,
STRICT_NOTEQUAL 37 (all the implementer's gate had), CMP_NOTEQUAL 40,
SLANG_REJECT 40, SURELOG_FAIL 40, drawn at random with UVM rows replaced. For
each, Surelog was run again with `-verbose` and slang-uhdm under `strace -e
openat`: the files Surelog preprocessed (PP0122/PP0123) equal the files slang
opened in 197 of 197, the defines and include directories are the same, the
tops the same. Surelog's fresh database is uhdm-cmp equal and STRICT_EQUAL to
the cached golden in 155 of 157 rows with a golden; the two others
(Verilator/t_inside.v, t_dpi_open.v) differ only in a `__FILE__` string that
holds the checkout's path. The 39 rows without a golden have none in a fresh
run either. 3613 default CMP_EQUAL rows: 80 hold no design object; 72 of them
are files that declare none (comments, directives, configuration files), 8 are
Google preprocessing tests whose only design element sits in an `` `ifdef `` of
a macro the test does not define (desc_test_10, 16, 9, 7, 17, 18, 6, 8):
golden is empty too. 348 groups of byte-identical databases (1127 rows) are
different sources with the same content in a database that holds vpiFile;
strict equality compares the file, so no group is one row compared against
another's golden.

**(c) "unknown module".** 30 SLANG_REJECT rows of 9 tests whose reason is
`unknown module`: Surelog wrote a database for all 30 (its own run, cached
golden equal). 29 hold `[WRN:EL0500] Cannot find a module definition for
"work@<m>::<X>"`: Surelog keeps the instance unresolved and goes on, slang
rejects; the inputs are the same, so these are slang's own diagnostic (class
S). The 30th, Yosys/sva/basic04.sv, `bind top ...` with no module `top`:
Surelog reports only `[WRN:EL0506] No top level module`.

Accept.

## 4. File lists, the tab, the valueless define

Each on a minimal source of this verification (scratch, not kept: the sources
are written out below) against Surelog v2.3 run on the same command.

**File list** (`-f`), Surelog `-parse -DSETV=3 -f list2.f -verbose`, the list:

    // a comment line with fake.sv
    +incdir+inc   # a hash comment other.sv
    ${UNSET_V833}sub/a.sv
    $UNSET2_V833/b.sv
    top.sv
    -f sub/nested.f          (holds `c.sv`)
    -DVV=$(SETV)

Surelog preprocesses `sub/a.sv`, `b.sv`, `top.sv`, `inc/defs.svh` (include),
`c.sv` (the nested list's word is read from the working directory, not from
`sub/`; `sub/c.sv` exists and is not read), drops both comments, expands the
unset variables to nothing (`$UNSET2_V833/` to nothing, no `/`) and `$(SETV)`
from the command line's `-DSETV=3`. The harness gives slang-uhdm
`-DSETV=3 +incdir+inc sub/a.sv b.sv top.sv c.sv -DVV=3` in both modes, and
the two databases are STRICT_EQUAL (117 objects). The base harness handed
slang `-f list2.f`, which slang read with its own syntax (`$UNSET2_V833/b.sv`
became `/b.sv`: rejected). A list that holds two `$( )` on one text loses
everything between them: Surelog does the same (its regex `\$\(([^}]+)\)` is
greedy, StringUtils.cpp autoExpandEnvironmentVariables), and so does the
harness, which copies it; measured on a second list, both read `sub/a.sv b.sv`
only. `-F` is not a Surelog option (CommandLineParser.cpp has no `-F`; its
next word would be read as a source): no test of the corpora uses it, and the
harness passes it to slang as a command file, as before.

**Tab.** Surelog's scripts/regression.py hands Surelog `cmdline.split()`
(line 386): words at any white space, so the `.sl` of YosysOldAes names
`rtl/aes_key_expand_128.v` and `rtl/aes_sbox.v`, and the harness now says the
same for both tools; a batch line is cut at space, tab and carriage return, as
batchCompilation's `tokenize(line, " \r\t")` (main.cpp). The row's Surelog
argv changed with it, so its golden is built under a new cache key (two
goldens).

**Valueless define.** One source read with `-DX`, `+define+X`,
`+define+X+Y=1` and `-DX -DY=1`:

    `ifdef X assign o = 1; `else assign o = 2; `endif
    localparam int A = 3 `X ;          // the VALUE of X
    `ifdef Y assign q = `Y + 4; `else assign q = 0; `endif

Surelog takes `X` as defined and empty (`o = 1`, `A = 3`). slang with the
base's `-DX` reads `3 1 ;` and rejects the file (`expected ';'`); with the
harness's `-DX=` / `+define+X=` / `+define+X=+Y=1` the four databases are
STRICT_EQUAL to golden (166 and 167 objects). Accept.

## 5. § std2023Default833

**(a) The boundary on golden.** Cell runner (prun.sh: golden, the base
binary, the patched binary), `--nobuiltin`:

| construct (case) | golden (Surelog v2.3) | base | patched |
|---|---|---|---|
| `union soft` (std2023/soft_union) | database, 0 errors | rejected (WrongLanguageVersion) | STRICT_EQUAL 123 |
| array method `map` (std2023/array_map) | database | rejected | STRICT_EQUAL 82 |
| `inside` `+/-` (cases/inside_tolerance) | database | rejected | CMP_NOTEQUAL (the range object: an exporter gap, open) |
| triple-quoted string (golden_rejects/triple_quote) | SYNTAX 1, ERR PP0116: no golden | rejected | database written, outside the claim |
| `` `ifdef `` expression (golden_rejects/ifdef_expr) | SNT PP0106: no golden | rejected | database, outside the claim |
| `class :final` (golden_rejects/class_final) | SNT PA0207: no golden | rejected | database, outside the claim |
| `default` argument (golden_rejects/default_arg) | SNT PA0207: no golden | rejected | database, outside the claim |
| `ref static` (golden_rejects/ref_static) | SNT PA0207: no golden | rejected | database, outside the claim |
| `type enum` restriction (golden_rejects/type_restriction) | SNT PA0207: no golden | rejected | database, outside the claim |

Held-out cells of this verification (the construct in other places):

| cell | golden | base | patched |
|---|---|---|---|
| `union soft` typedef in a package, used in a module | database | rejected | STRICT_EQUAL 125 |
| `map(x)` with a named iterator over a queue, in a function | database | rejected | CMP_NOTEQUAL; the same function with `sum` reads STRICT_EQUAL on both binaries: the `map` call is an exporter gap, open |
| `inside` `+%-` | database | rejected | CMP_NOTEQUAL (as `+/-`) |
| `union soft packed` as a packed struct member | database | rejected | STRICT_NOTEQUAL endcol |
| `union soft` variable in a generate-for of 3 | database | rejected | CMP_NOTEQUAL; the same cell with `union packed` reads the same 42 dump lines away from golden on the base binary: the union variable of a generate scope is an exporter gap of its own, not of the law |
| `union soft` beside an unknown module | database (EL0500 warning) | rejected | rejected: `unknown module`, printed once |
| `map` beside a 64-bit `'h123456789` | database | rejected | STRICT_EQUAL 134 |

No cell the base compiles moves (the law fires only where the base wrote no
database). Accept.

**(b) A 1800-2023 construct beside a construct whose meaning the 1800-2023
reading moves.** The second reading is at 1800-2023 for the whole source:

| cell | golden | patched |
|---|---|---|
| `union soft` + `class automatic` (cases/soft_union_class_automatic, v11u833 ca_soft) | database | rejected at 1800-2023 (`expected identifier` at `automatic`) |
| `union soft` + `` `timescale `` in a module (cases/soft_union_timescale, v11u833 ts_soft) | database | rejected (`directive is not allowed inside a design element`) |
| `union soft` + `localparam P = 12345678901` (cases/soft_union_wide_dec) | database | CMP_NOTEQUAL, 12 dump lines from golden; the literal alone at 1800-2017 (cases/wide_dec_2017) is 6 lines from golden on both binaries |

slang's 1800-2023 reading moves more than these three (its source tests
`LanguageVersion::v1800_2023` in Constraints.cpp, CoverSymbols.cpp,
ParameterSymbols.cpp, CallExpression.cpp, MiscSystemFuncs.cpp, StdPackage.cpp,
LiteralExpressions.cpp, NumberParser.h and the preprocessor): every row the
law reads again is a row the base rejected, so none of it can move a database
the gate holds; a row that reads not equal after the second reading is an open
row and says so. The clause table names these as abstentions. The implementer's
boundary pairs of the third and fourth clause were not minimal
(`class_automatic` against `soft_union`: different modules); they are replaced
by the pairs tools/probe/v11u833repro/cases/ca_packed | ca_soft and
ts_packed | ts_soft, which differ in `packed` / `soft` (and the member width a
packed union needs) only: STRICT_EQUAL on both binaries for `packed`, rejected
by the 1800-2023 reading for `soft`.

**(c) How the second compile is made.** After `driver.createCompilation()`,
when no `--std` was given (`driver.options.languageVersion` empty: a user's
`--std`, on the command line or in a command file, decides alone) and the law
is on, the compilation's diagnostics are searched for `diag::WrongLanguageVersion`.
`getAllDiagnostics()` is cached by the compilation and is the call
`driver.reportCompilation` makes next: a source without the diagnostic costs a
loop over its diagnostics and nothing else (Earlgrey_f49474bc has none: it
compiles once, its database is byte-identical in the scan and its time is in
section 8). With the diagnostic, nothing has been reported yet: the process
replaces itself (`execv("/proc/self/exe")`, then `execvp(argv[0])`) with the
same argv plus `--std=1800-2023`; the database path, the environment and the
file descriptors are the same, the exit status is the second reading's, and
the appended `--std` stops any second exec (no loop). Measured: patched
`su.sv -o r.uhdm` is byte-identical to `su.sv --std 1800-2023 -o u23.uhdm`;
`--std=1800-2017` given by the user stays rejected; `R11U833_STD2023_OFF=1`
gives the base's rejection (rc 3, same text); `strace -e execve` shows one
re-execution; slang's diagnostics are printed once (the first process reports
nothing). The one thing printed twice is a warning slang-uhdm writes itself
before the check (`--cfg` of a configuration that does not exist: `undefined
configuration` twice on stderr; no database byte depends on it). The brief
asked for the in-process form where the mechanism is fragile. It is kept: it
parses no text (it reads the diagnostic's code), and a fresh process is the one
state that is exactly `--std=1800-2023`'s, whereas building the compilation
again inside `realMain` would replay everything `realMain` does before that
point on top of the state the first pass left (the globals it sets, such as
`g_svAllFiles188`, the trial compilations of § blockImportOnModule670 and
§ specparamIsLocalparam562) and keep the first compilation's memory alive
beside the second. The tree is Linux-only already
(src/law/LawSwitch.h reads `/proc/self/cmdline`). No `getenv` outside
src/law/LawSwitch.h. Accept.

## 6. The audit

scripts/audit_rejects.py run again on this sweep (`--results` the sweep's
work directory, 3 jobs, in chunks; the rows of UVM, Earlgrey, ibex, Tnoc,
rggen, BlackBePipeInt, black-parrot and rp32 designs not run with Surelog,
`--surelog-skip`): 6416 rows, against the 6419 of the implementer's table.
The three gone are the downstream lrm rows the law compiles. Every other row
keeps its class except 35 S rows that are now T:

| class | implementer | this sweep |
|---|---|---|
| S (slang's own diagnostic on the input Surelog read) | 2689 | 2654 |
| B (both tools report errors) | 947 | 947 |
| V (VHDL) | 757 | 757 |
| T (different inputs) | 0 | 35 |
| `-` (not run: NO_DATABASE, VHDL rows, ...) | 2021 | 2021 |
| `?` (slang-uhdm writes a database now) | 5 | 2 |

**The 35 T rows** (17 rows in both modes, YosysOpenSparc in default only)
are the keyword set: a slang error points at one of the sixteen words Surelog
lexes as an identifier in a file that is not `.sv` (no `-sverilog`, not named
by `-sv`), where Surelog is clean. Per word: `do` (YosysTests
issue_00134, issue_00785, wreduce_memx, xilinx_ug901 bytewrite_ram_1b), `bit`
(Icarus drive_strength3, scope5; Yosys and YosysTestSuite simple/memory.v),
`ref` (UtdSV pad_jbusl, pad_jbusr), `logic` (UtdSV sparc_ffu_ctl_visctl),
`type` (YosysBigSimAmber23), `new` (Icarus udp_lfsr), `expect` (Icarus
fifo.v), `byte` (Icarus gencrc.v), `context` (YosysOpenSparc). The row's
reason column keeps slang's first error, which can be a later one (memory.v:
`redefinition of 'rst'`, the port named `bit` above it is the T). Measured on
five of them (fifo, scope5, sparc_ffu_ctl_visctl, issue_00785 top.v,
port_sign_extend): Surelog reads them with 0 errors and writes a golden;
slang's `--map-keyword-version 1364-2005+<absolute glob>` lets slang parse
them, but 1364-2005 demotes every SystemVerilog keyword, not the sixteen, and
the exporter's own name lookups then fail (`source:1:1: error: expected
identifier`); a relative glob matches nothing. Not fixed here (brief): the
next task needs a keyword set of the sixteen words per non-`.sv` file and an
exporter that reads names under it. 14 more default rows hold one of the
sixteen words as a name in a Verilog-lexed file while slang's errors point
elsewhere (Yosys svinterfaces `*_tb.v` and YosysTests issue_00342 / alu
testbenches `logic` or `ref`, PoundParam, UnitElabExternNested, UnitPackage
`.pkg` `bit`, YosysBigSimPong `new`, YosysIce40 `sample`): they stay S, as
slang's first diagnostic is its own, and they are the next candidates of the
same fix.

**Samples.** 20 rows per class at random (seed 8331): S 20 of 20 `same`
inputs, Surelog clean or not run by the skip, reasons slang's own (unknown
module with Surelog's `Surelog read none` for the module, undeclared
identifiers, redefinitions, index out of bounds); T 20 of 20 the word at the
column is one of the sixteen in a `.v` file, Surelog clean; B 20 of 20 both
report errors (Surelog's code in the column: PP0101, CP0316, EL0552, UH0737,
PA0207 ...); V 20 of 20 a VHDL source; `-` 20 of 20 NO_DATABASE or VHDL. My
own 61 S rows (default, 9 tests and the batch tests, rerun by hand with
Surelog's `-verbose` and slang under `strace`): 61 of 61 the same files,
defines and include directories: no T among them.

**A machine path in the committed table.** 373 sv-tests rows of the
implementer's tests/rejects_audit.csv held
`~/<checkout directory of one machine>/third_party/sv-tests/...` in the reason
and surelog columns: the sv-tests checkout was not one of `portable`'s roots.
Fixed in the script (`portable` names it `sv-tests`, as the sweep's
svtests.csv does) and the table rewritten from this sweep's audit, in the
implementer's nine columns. `--results` now also takes a sweep's work
directory (the baseline names were the only ones read).

## 7. Documents

tests/README.md and GOLDEN_EQUIVALENCE.md describe the words, the defines, the
file lists, the batch rows and the `VHDL` rows, the language version and the
reasons as the code does them; `VHDL` is in the table of statuses (every
other status the patched scripts print stood there before). No machine path,
no record of who decided what on which day and none of the words the
release documents avoid in the added text. Corrected here: GOLDEN_EQUIVALENCE said the audit "proves, per
row, that every file Surelog read reached slang-uhdm"; it checks the rows
Surelog is run on, and classifies the rows of the designs too large to run
beside a gate from slang's output alone: now said so. Added: the keyword set
as the one input difference that stands (both documents), that `--filter`
matches the batch rows' names, and that `--results` of the audit takes a
sweep's work directory too.

## 8. Cost

Stage times of this sweep against the control sweep of the base (end of the
previous stage to the end of the stage's csv; both through the same lock, 6
jobs, cached goldens):

| stage | control | this sweep |
|---|---|---|
| probe | about 3 min | 3 min |
| surelog | 25.0 min (4036 rows) | 25.5 min (12792 rows) |
| uhdm2rtlil | 0.4 min | 0.4 min |
| downstream | 14.4 min | 14.5 min |
| svtests | 11.0 min | 10.9 min |

The 10824 new rows cost about half a minute: their goldens are cached and the
30 VHDL rows (four testflags TIMEOUT rows among them) no longer run Surelog.
The golden cache served 18893 of 18896 Surelog runs; the three others are the
two uncached Surelog failures of section 3 and the sv-tests TIMEOUT the
baseline holds. Earlgrey_f49474bc carries no WrongLanguageVersion and compiles
once.

## Fixes of this verification

- scripts/audit_rejects.py: the sixteen words of Surelog's Verilog lexing
  (`VERILOG_MODE_IDENTIFIERS`, `keyword_identifier`) give class T; `portable`
  names the sv-tests checkout; `--results` reads a sweep's work directory as
  well as the baselines (`results_csv`); the docstring's T names the keyword set.
- tests/rejects_audit.csv: rewritten from this sweep's audit (no machine path;
  35 T rows; the three lrm downstream rows gone).
- tools/probe/r11u833repro/CLAUSES: clauses 3 and 4 name minimal pairs
  (tools/probe/v11u833repro/cases/ca_packed | ca_soft, ts_packed | ts_soft).
- GOLDEN_EQUIVALENCE.md: the audit checks the rows Surelog is run on, not
  "proves per row"; the keyword set stated as the input difference that stands.
- tests/README.md: `--filter` matches batch row names; the audit's
  `--results` and the keyword-set T rows.
- No change to the exporter, uhdm_main.cpp or the gate's harnesses.

## Gate

Binary: the tree's build at the base of pass 831 with this patch (md5
98671631d00376b6b2e23d9d85767d6e; the base's build
21cbc4a8cd1a7863088a6f2cee960a08), frozen. One sweep of the five stages,
exit 1 by design (the surelog stage lists the new batch rows that are not
equal as regressions only-fresh and the 36 batch rows they replace as
only-committed): probe 0 regressions, surelog 0 regressions of a row the
baseline holds, uhdm2rtlil 0, downstream 0 (not identical and not excused =
0), sv-tests 0. Golden cache 18893 of 18896. Content scan against the
control: 72984 STRICT_EQUAL, 2 RAW_STRICT_EQUAL, 6337 ONLY_SWEEP, no other
verdict. `python3 scripts/law_index.py --check`: current (tests/LAWS.md is
the master's). The rows the landing promotes: the conversions and changes of
section 2 and the 10808 new batch rows with the statuses of this sweep.

Slips of this verification: one run of a scratch script of mine started
Surelog on SimpleClass1, whose sources hold uvm_pkg.sv (the brief forbids
Surelog on a UVM row), and, through a relative `-o`, wrote six `kw/`
directories into the worktree's corpus, removed at once; one comparison ran
with the corpus root set to another checkout's path (read only); one line of
scripts/audit_rejects.py was changed with `sed` instead of the Edit tool
(the `portable` calls; read back and checked); the tail of another
agent's gate log was read once (read only).

The verification was made in a worktree of its own by an agent other than the
implementer.

## Landing check (master, land-change 1a)

The verified patch applied on the head (the verifier's base plus passes
838 and 827, which edit other files; the merge was clean, and every file
of the patch reads as in the verifier's tree). The tree's build is the
landing binary. Base binary: the head's build.

- 214 held-out cells of earlier landings (212 with a golden in the
  elaborated view, as on the base) keep the base's bytes in both views:
  the second compile is not reached by a source of 1800-2017.
- The pass's 21 single-file cells in four views: the 6 gate cases read
  STRICT_EQUAL (2 that slang rejected on the base, 4 that were equal
  and keep their bytes). Of the 15 evidence cells, Surelog rejects 6
  (the constructs of 1800-2023 it does not read: no golden), 2 that
  slang rejected compile and are not equal (the open constructs), 4
  give no database on either binary (a construct of 1800-2023 beside
  one the 2023 mode rejects), and 3 keep the base's bytes. No run
  dies.
- Two commands of the batch tests make Surelog allocate without end
  (`Verilator/t_func_const_bad.v`: 12 GB in 32 seconds,
  `Verilator/t_gen_self_return.v`: 8 GB in 88 seconds, both ending in
  `std::bad_alloc` under a limit). Their outcome was stored in the
  golden cache by a run under a memory limit with
  `GOLDEN_CACHE_FAILURES=1`, so a sweep reads SURELOG_FAIL for both and
  does not run Surelog on them. On a machine without that cache entry
  the first sweep runs both without a limit.

### The recording sweep

One sweep of all five stages on the build of the tree, against the
baselines before the correction. It exits 1, as a sweep that meets rows
the baselines do not hold must:

- probe: `regressions=0 conversions=0 changes=0 only-fresh=6
  only-committed=0`: the 6 cases of the language-version rule, EQUAL.
- surelog: `regressions=5012 conversions=3 changes=32 only-fresh=10808
  only-committed=36`. The 10808 fresh rows are the 5404 commands of the
  18 batch tests in two modes, 4976 of them not equal, rejected or
  without a golden (each a `REGRESSION ONLY-FRESH` line). The 36 rows
  only the baseline held are the 18 batch tests they replace. The 3
  conversions are SimpleCmdLineTest (default mode) and YosysOldAes.
  The 32 changes are the 15 tests of VHDL commands in two modes (to
  `VHDL`) and Sv2023SoftUnionTolerance (from SLANG_REJECT to
  CMP_NOTEQUAL).
- uhdm2rtlil: `regressions=0 conversions=4 changes=2`: lrm_array_map
  and lrm_soft_union are equal, lrm_inside_tolerance is not equal.
- downstream: `regressions=0`: lrm_array_map and lrm_soft_union read
  IDENTICAL, lrm_inside_tolerance EQUIVALENT.
- svtests: `regressions=0 conversions=0 changes=0`.

Against the verifier's sweep, taken before passes 838 and 827, the
Surelog stage differs in three rows: `Unisim/verilog/src/unisims/
SYSMONE1.v` and `SYSMONE4.v` are equal now (both modes), and
`Verilator/t_gen_self_return.v` reads SURELOG_FAIL where it read
TIMEOUT (the cache entry above).

The content scan against the sweep of the base: 6337 databases of rows
that had none before, and no other entry. No database of a row that was
compared before moved.

The five baselines are copied from this sweep, and
`results/opened_by_gate_coverage.txt` holds its compare lines.
