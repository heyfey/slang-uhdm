# Pass 848, verifier (v11u848repro)

Verifier of task 848 (tools/probe/r11u848repro: § escapedNameLookup848,
§ escapedPathNames848, § toolFailureExit848). Base: the pushed head
85795e2661, task 848 merged onto it by the master (`git apply -3`, clean).
Pins: slang v12.3, Surelog and UHDM v2.3, uhdm2rtlil v0.71.5.

## Verdict

| law | verdict |
|---|---|
| escapedNameLookup848 | ACCEPT-WITH-FIX: 14 escaped-identifier texts still ended in the catch (exit 5) in both views; fixed by § parseNameCheck848v |
| escapedPathNames848 | ACCEPT-WITH-FIX: a base-compiled cell moved away from golden (a struct-member path whose member's text starts with a backslash); fixed by § pathSourceForm848v |
| toolFailureExit848 | ACCEPT (mechanics reproduced on all four harnesses) |
| the harness change | ACCEPT; the audit table is this pass's run (see "Audit") |

## 1. The merge and the switch-off identity

The rebased binary of the master has the implementer's md5
(caf8050dff6c17afdfa3a734a3ae40dc). On the implementer's 236 cells (62 gate
cases, 174 residue and control cells), both views, the pristine binary of
the base against the rebased binary with `R11U848_OFF=1`, and with the three
switches `R11U848_ESCLOOKUP_OFF`, `R11U848_ESCPATHNAME_OFF`,
`R11U848_TOOLFAIL_OFF` set: 472 runs each, 0 differences in database bytes,
stderr or exit status. With the pass on: 120 runs the base ended with exit 3
write a database; of the 352 runs the base compiled, 24 move (12 path cells
in both views, every one CMP_FAIL to STRICT_EQUAL: genblk_kw, genblk_o,
genblk_pl, hier_kw, hier_o, hier_pl, B genfor_d, genfor_pl, hiermid_pl,
ifcinst_pl, instpath_pl, C selfpath_pl; the implementer's README says 6),
the rest are byte-identical.

The verified binary (with both fixes): with `R11U848_OFF=1` the base's
bytes, text and exit status on all 390 cells of both passes (780 runs);
with `R11V848_OFF` (or each of `R11V848_PARSECHECK_OFF`,
`R11V848_PATHSRC_OFF`) the implementer's binary's bytes.

## 2. Part A: the second grammar (§ escapedNameLookup848)

Held-out grid H (tools/probe/v11u848repro/cases/H and tests/probe/v11u848repro/H):
56 escaped-identifier texts on one net, both views (a select whose content
is no expression, a lone backslash, a quote, a backtick inside a select,
comments, `$root`, `$unit`, `local`, `super`, `this`, `new`, `null`,
`$display`, `8'h3`, `::` at the start and the end, a lone `.`, `#` with and
without a list, `(a)`, a backslash inside, a leading digit, `a..b`, ...).

nameText848 calls 14 of them a name and parseName still throws on them:
`a[\b]`, `\`, `a[']`, `a["]`, `` a[`x] ``, `a#(=)`, `a[1:]`, `a[//]`,
`a[*]`, `a[+]`, `a[1+]`, `a#(.x)`, `a[[]]`, `a#(())`. On the implementer's
binary they exit 5 (28 runs). Grid K (the 16 kinds of the implementer's
grid A x 5 of these texts, both views): 110 of 160 runs exit 5.

The cause. 76 of the 90 lookup sites hold the name of ONE symbol (a value
text: `Token::valueText()`, `Symbol::name`, a VpiName written from one
symbol), 14 hold source text (a `toString()`/raw text of a scoped or dotted
name, whitespace removed or trimmed; TypeEmit 31575, 40409, 40438, 42075,
42122, 42563, TaskFuncEmit 7519, ParamEmit 62858, 71507, ModuleEmit 6164,
95204, 95636, 96209, EmitHelpers 7854), and five symbol-name sites read a
ref_obj's VpiName that some builders set from raw source text (`pkg::x`):
not every caller holds a symbol's name, so the rule "a name that is not a
simple identifier is looked up escaped" does not hold at the one function
without splitting the callers (90 edits). The grammar is needed as the
filter between the two; what it cannot be is the judge of what throws.

Fix § parseNameCheck848v (src/law/LawState.h, `R11V848_PARSECHECK_OFF`):
the text kwName844 hands over (after the keyword escapes of pass 844) is read
with slang's own `Compilation::tryParseName` (the parse `lookupName` makes,
diagnostics collected) when it holds anything but a letter, digit or `_`; a
text whose parse reports a diagnostic is handed over as the one escaped
identifier. A text the parse accepts is handed over as before: only runs
that threw change. Result: 0 runs of 772 (every cell of both passes, both
views) end in the catch; the 14 texts are STRICT_EQUAL in both views; grid
K: 0 runs exit non-zero.

Pairs: H/net_c02 (`a[\b]`) against H/net_c37 (`a[$]`), H/net_c07
(`a#(=)`) against cases/H/net_c35 (`a#(1)`), H/net_c03 (`\`) against
cases/H/net_c29 (`a\b`).

Binding of the path-shaped texts (grid P), against golden: a net `\a.b `
beside an instance `a` with a net `b` (p01), a net `\a[0] ` beside an array
`a` (p02), a net `\f#(1) ` beside a class `f` (p04): STRICT_EQUAL in both
views on the base and the patched binary (the strict comparator reads the
object every reference binds: each reference of `\a.b ` binds the net
`\a.b `, `a.b` binds the instance's net, as golden). A net `\p::q ` beside
a package `p` with a parameter `q` (p03): golden binds `\p::q ` to the
package parameter `p::q` (Surelog reads the escaped name as a scoped name),
ours to the net (IEEE 1800-2017 5.6.1: one identifier): CMP_FAIL on both
binaries, the same bytes. Without the package (p03n) golden leaves the
references unbound (the implementer's quirk 1). Every text holding `::`
(H c21, c22, c23, c47, c55, c58) reads the same: the unbound-reference quirk.

The third bare lookup (src/EmitHelpers.h 7854, boundFormOk648v): it takes
the ScopedName's source text with all white space removed; it cannot throw
on a name an escaped identifier holds (the backslash form parses); `\p ::W`
becomes `\p::W`, one escaped identifier, and the lookup finds nothing (a
wrong `false`, as on the base): no cell measured, the base's bytes.

## 3. Part B (§ escapedPathNames848)

The walk visits every hier_path whose VpiName holds a backslash, and its
path elements of kinds ref_obj, bit_select, part_select,
indexed_part_select, var_select; it changes the name and full name of
those objects only. Its premise "every builder names a path from the
source text" is not so: a path through struct members is joined from the
members' names (value texts). The member `\\x ` (value `\x`) gives the path
`v.\x`; the walk read `\x` as the source form of `\x ` and wrote `v.` with
an element named `` (golden `v.\x`, element `\x`; the base wrote golden's
names). Cells Q/q_mem and Q/q_memmid: STRICT_NOTEQUAL `col` on the base
(judge-equal), CMP_FAIL on the implementer's binary, both views: a
base-right, patched-wrong cell. K/member_t2 (`\\ `): the same (`v.`).

Fix § pathSourceForm848v (uhdm_main.cpp, `R11V848_PATHSRC_OFF`): the walk
rewrites a path only when its name stands as a whole token in the source
text of the path's lines (the file the path or its nearest parent names).
The columns cannot be used: on a line with escaped identifiers the
exporter writes Surelog's preprocessed columns (the master's y02: the path
`\blk~ [1].\gw^` at column 60, in the source at 44). Result: q_mem,
q_memmid back to the base's bytes, K/member_t2 STRICT_NOTEQUAL `col`
(golden's names), every other cell of both passes the implementer's bytes
(y02 included). Pair: cases/Q/q_mem against Q/q_hier (the same name
`\\x `, through a struct member and through an instance). Abstention:
cases/Q/q_hsp (`u . \abc`: the implementer's law abstains there too).

Why not at the builders: 37 `MakeHier_path` sites, most of them inside
`emitExpr`; a value-text builder could not be told from a source-text one
by its text (the same text `\x` means two things), so the walk now asks
the source. Moving the rule to the builders is the next pass's ground.

Golden writes a backslash in a name: yes, where the escaped identifier's
value text holds one (`v.\x` of `\\x `, the element `\`); the walk no longer
removes it.

Abstentions of the implementer's law (11 of 34 path cells): an escaped
identifier holding `.`, `[`, `]` or `:` (genblk_dot, genblk_br, genblk_dc,
hier_*, grid K genblk/hier with `a[\b]`, `a[+]`, `a[']`): golden names
the element by the whole value text (`a[\b].w`), the builders cut the
source text there: a gap of the builders. The escaped select index
(B/idxpath_pl, golden `u.mem[abc]`): a gap.

## 4. Part C (§ toolFailureExit848) and the harnesses

A wrapper script that plays the binary (it ran the implementer's binary where a
database was wanted, then exited as the row says): one Surelog row
(Icarus escape2a.v), one probe case, one sv-tests row and one downstream
row (sv_tests/escaped-identifiers):

| binary | verify_golden | check_probe | check_svtests | downstream |
|---|---|---|---|---|
| exit 5, no db, exception line | SLANG_CRASH `exception: ...` | SLANG_CRASH | SLANG_CRASH | SLANG_CRASH |
| exit 5 with a db | judged (CMP_EQUAL) | judged (EQUAL) | SURELOG_ONLY | judged |
| exit 3, no db | SLANG_REJECT | SLANG_FAIL | SURELOG_ONLY | SLANG_REJECT |
| exit 4 with a db | judged | judged | SURELOG_ONLY | judged |
| signal, no db | SLANG_CRASH `signal 11` | SLANG_CRASH | SLANG_CRASH | SLANG_CRASH |
| signal after a db | SLANG_CRASH | SLANG_CRASH | (not run) | SLANG_CRASH |
| exit 5 without the line | SLANG_REJECT | - | - | - |

sv-tests reads an exit 4 with a database as a rejection (SURELOG_ONLY): the
base's reading, no sv-tests row exits 4. The downstream baseline holds 387
SLANG_REJECT rows; the same tests in the uhdm2rtlil stage read SLANG_REJECT
with a slang diagnostic and no row of any baseline is SLANG_CRASH, so no
committed downstream row changes by the new reading of a signal (the
master's landing gate runs the stage).

Exit statuses of uhdm_main.cpp: 1 (command line), 2 (processOptions), 3
(slang reported errors; an exception before the compile is clean), 4
(unsupported constructs, database written), 5 (an exception after a clean
compile). By reading (no cell): an error slang finds lazily during the
export is a diagnostic added to the compilation, not a throw (exit 0, the
diagnostic unreported); a slang assertion or any std::exception the export
raises after the clean compile exits 5, before it exits 3. With
`R11U848_TOOLFAIL_OFF` the base's exit 3 and text (identity runs above).

## 5. The search

(see the gate section for the corpus)

Exception sources of the exporter: no `throw`/`exit`/`abort` of its own in
src/ (one rethrow, ExprEmit 33372); 61 `std::stoll`/`stoul`/`stoi` calls on
texts the exporter wrote; grid X (10 cells: 64-bit and 128-bit values in
parameters, ranges, overrides, conditions, a 2^31-1 width): no throw.

SLANG_REJECT reasons of the five baselines that are not a slang diagnostic
at a file of the test: 15 groups where `reject_reason` picked a SOURCE line
of slang's snippet that holds the word `error` (Icarus memidx.v, scope3.v,
array5.v, pr567.v, ClockingDrive, ElabSysCall, Verilator t_assert_comp_bad.v,
...: slang diagnostics); `IncompTitan` (a diagnostic cut at 120 columns);
ParamFileNoTop testflags (`'X' is not a valid top-level module`, slang's
driver); sv-tests uvm_alu_config_analysis (`No such file or directory`, a
file list of the test); the 3 probe SLANG_FAIL rows (their detail is the
case path); downstream (387 rows, no detail recorded); and the 17 rows of
this task at `source:` (15 Surelog, 2 uhdm2rtlil).

Exit 4 (unsupported constructs, a database written and compared as
written): 10 probe cases of the gate exit 4, 9 of them EQUAL: `port kind:
MultiPort` (r11u146repro ucp u1_inst, u3_two_inst), `for init form`
(r11u597repro K k02, k06, k08, S s10, s11; v11u597repro A a19, Z z02),
`packed dimension shape` (v11u434repro VS vs09, NOT_EQUAL at a
decompile: an open probe row). The constructs are reported unsupported
where the database is golden's: the report over-counts; no exit-4 row
lacks an object of golden's by the report. Surelog suite: EvalFunc,
ExplictiPorts, ForLoop (both modes) exit 4 in the implementer's gate.

## 6. The master's cells, the residue S, the quirks

| cell | base (d / e) | implementer (d / e) | verified (d / e) |
|---|---|---|---|
| y01 | exit 3 / exit 3 | STRICT_NOTEQUAL endcol, 20 / 52 lines | the same bytes |
| y02 | exit 3 / exit 3 | CMP_FAIL, 72 / 266 lines | the same bytes |
| y03 | STRICT_EQUAL | STRICT_EQUAL, the same bytes | the same bytes |
| y04 | CMP_FAIL 96 / 153 | the base's bytes | the base's bytes |

(An intermediate build of this pass, which looked for a path's name at its
column, moved y02 to 112 / 308 lines: the columns are Surelog's on that
line; the delivered check reads the path's lines, y02 has the implementer's
bytes.) y02's ground besides the names: the reference columns (residue S),
a `ref_obj` span, and a genvar read folded by golden in a generate block's
net initialiser (not about escaped names). y04: `\bus[1] .\d<0>` keeps the
base's names (the `[` abstention), and `\bus[1] ` read as a select is the
builders' gap.

Residue S, golden's columns on a line with an escaped identifier (grid
cases/S, both views):

| cell | golden | ours |
|---|---|---|
| s1 `parameter int \abc = 3;` | parameter 3:17 to 3:26 | 3:17 to 3:24 |
| s3 `\abcdefgh` (longer name) | to 3:31 | to 3:29 (+2 whatever the length) |
| s2 two escaped parameters | each +2 at its own end, the second's start the source's | |
| s4, s5 an escaped net before or after a plain parameter | equal | equal |
| Q q_mem2 a member after `\x ` in a struct | its typespec reference column +4 | the source's |

So it is not one rule of the line: a parameter named by an escaped
identifier ends 2 columns later, an object after an escaped identifier on
the line starts 4 columns later per escaped identifier before it (Surelog's
`#~@x#~@` for `\x `), the path elements of a member path take other spans
again. The next pass's ground.

Surelog quirks (the implementer's three):
1. confirmed: references to an escaped name holding `::` are unbound
   (H c21, c22, c23, c47, c55, c58); beside a package `p` with `q`, golden
   binds `\p::q ` to the package's `q` (P p03): IEEE 1800-2017 5.6.1 makes
   `\p::q ` one identifier.
2. confirmed: `ifc.\a.b p` with a modport `\a.b `: golden types `p` as a
   `logic_net` (`work@sub.p`).
3. NOT confirmed, the reverse: in A/module_dc (`module \a::b`) GOLDEN
   writes `work@a::b.a`, OURS `work@a::b::a` (STRICT_NOTEQUAL fullname on
   the base and on both patched binaries): a fault of ours, the next
   pass's ground, not Surelog's.

## Prediction for the gate (written before it ran)

Base 85795e2661 (its baselines hold pass 844's promotions):
- probe: 0 regressions; fresh cases: the implementer's 62 and this pass's
  77, every one EQUAL.
- surelog: conversions Icarus escape2a.v, escape2b.v, escape2c.v, mangle.v,
  escape3.v, YosysTests issue_00981/top.v (both modes), Verilator
  t_var_escape.v (default): 13; changes Icarus escape1.v and YosysTests
  issue_00940/TopEntity.v (both modes, SLANG_REJECT to CMP_NOTEQUAL): 4.
- uhdm2rtlil: conversions sv_tests/escaped-identifiers (both modes): 2.
- svtests: none. No SLANG_CRASH row.

## Gate

`tests/sweep.sh --corpus "probe surelog uhdm2rtlil svtests"` on the
verified binary (md5 9cf73d43246f785af6be533328f5d62f), through the sweep
lock:

    probe       regressions=0 conversions=0 changes=0 only-fresh=139 only-committed=0
    surelog     regressions=0 conversions=13 changes=4 only-fresh=0 only-committed=0
    uhdm2rtlil  regressions=0 conversions=2 changes=0 only-fresh=0 only-committed=0
    svtests     regressions=0 conversions=0 changes=0

Exit status 1, by one cause: `law_index.py --check` at the start read the
index stale (six residue cells, cases/S, were written after the check);
the index was regenerated after the run and `--check` reads it current.
The movers are the prediction, row for row: the 13 conversions and 4
changes of the Surelog suite named above, sv_tests/escaped-identifiers in
both modes, 139 fresh probe cases (62 + 77), all EQUAL. No row is
SLANG_CRASH; no row of any stage exits 5. sv-tests TIMEOUT
uvm_tb_build_ss_tb.sv is the baseline's.

The rows that now compile and are not equal: Icarus escape1.v (both modes,
CMP_NOTEQUAL: the defparam override value `16'h0040`, golden vpiConstType 9,
ours 5; cases/C of the implementer, the same with a plain name: pass 842's
override literal law does not reach a defparam: the next pass's ground) and
YosysTests issue_00940/TopEntity.v (both modes; 780 object keys of
golden's not ours, 782 of ours not golden's, of 103621. First differences:
the condition `1'b0` of an `if` in an always block on the escaped clock
`\$d(%,%) [1:1]` has no vpiParent in ours (golden: the if_stmt), and the
typespec of `wire signed [63:0] wild;` ends at column 21 in golden, 14 in
ours (after `signed`): neither is about the escaped name itself).
escape1.v: 220 object keys each, none apart: the constant type alone.

## Audit (tests/rejects_audit.csv)

`scripts/audit_rejects.py` through the sweep lock (the corpus variables
the gate's), on the verified binary, `--results` the gate's probe, surelog,
uhdm2rtlil and svtests csvs plus the committed downstream baseline, the
default skip. Against the committed table, row by row:

- 18 rows leave the table: the 17 rows this pass converted or moved to
  CMP_NOTEQUAL (Surelog suite 15, uhdm2rtlil sv_tests/escaped-identifiers
  2) and downstream sv_tests/escaped-identifiers (IDENTICAL in a downstream
  run of the verified binary; the committed downstream baseline still reads
  SLANG_REJECT there, so the script listed it with class `?`, "slang-uhdm
  wrote a database now": it is not written).
- 271 rows on which the default skip kept Surelog from running: the
  committed row is kept (its `surelog` column is Surelog's measured answer,
  this run has none). Written as the script wrote them, 102 of them flip B
  to S and 63 more change their `inputs` and `surelog` columns: the skip
  pattern `uvm` matches the `+incdir+` of the bundled UVM that 102
  Surelog-suite rows carry (10 of them use UVM: class_test_40 to 47,
  SimpleClass), so an audit run can not read them without running Surelog
  on UVM. The implementer's 114 flips were the same cause (102) plus the
  committed table's own rows without a Surelog log (12).
- 20 rows differ in `reason`: the committed reason is longer than 200
  characters (304), the script (at the base too) cuts it at 200: the same
  text, cut.
- No other difference: no class X row, no row in which slang-uhdm exits 5
  or dies, every class equal.

Two runs outside the lock (without the gate's corpus variables, scratch
only) gave the same classes as this one; their sv-tests paths were not
made portable (the checkout outside the worktree), the reason they were
not installed.

## Landing check (master, land-change 1a)

The verified patch applied on the head, which is the verifier's base
(the merge was clean, and the eleven changed files and the 551 new
files read as in the verifier's tree). The tree's build is the landing
binary. Base binary: the build of the head.

- 233 held-out cells of earlier landings (231 with a golden in the
  elaborated view): every one keeps the base's bytes in both views. The
  three Verilog cells of the last landing that compile stay STRICT_EQUAL
  with the base's bytes, and the fourth is rejected as before.
- The master's cells (`landing/z01` to `z04`, written before the
  implementer's report was read). z01 (ports, nets, parameters, an
  instance and its named connections, all with escaped names that hold
  `+`, `.`, `$`, `#`, `::`, `[0]` or start with a digit) and z02
  (escaped names of a struct type and its members, a function and its
  argument, an instance, a generate block, read through hierarchical
  paths) are rejected by the base and compile now. z01 is equal in
  structure and differs in an end column (20 dump lines in the
  definition view, 52 elaborated). z02 is not equal (72 and 266 dump
  lines). z03 (keywords and plain names written escaped) is
  STRICT_EQUAL before and after with the same bytes. z04 (escaped names
  of an enum type and its members, an interface, a modport and an
  instance named `\bus[1] `) keeps the base's bytes and is not equal.
- The pass's cells that are a lone `dut.sv` (408), each in four views
  (the two views, each also as a single compilation unit): of the 139
  gate cases 97 are rejected by the base and STRICT_EQUAL now, 15 go
  from not equal to STRICT_EQUAL and 27 are STRICT_EQUAL before and
  after with the same bytes. Of the 269 residue and boundary cells 219
  keep their bytes, 49 are rejected by the base and compile now (13
  STRICT_EQUAL, 24 equal in structure, 12 not equal), one goes from not
  equal to STRICT_EQUAL, and none leaves equal.
- By object keys no cell-view loses a reached key against the base or
  holds one above golden's and the base's count.
- No run of the landing binary dies or ends without a database on any
  cell.

### The landing gate

One full gate of five stages on the landing binary (exit 0), against the
head's baselines:

- probe: `regressions=0 conversions=0 changes=0 only-fresh=139
  only-committed=0`: the task's 139 cases.
- surelog: `regressions=0 conversions=13 changes=4`: seven batch
  commands are EQUAL: `Icarus/ivltests/escape2a.v`, `escape2b.v`,
  `escape2c.v`, `mangle.v` and YosysTests `issue_00981/top.v` in both
  modes and `Verilator/t_var_escape.v` in the default mode (all rejected
  before), and `Icarus/ivltests/escape3.v` in both modes (not equal
  before). `Icarus/ivltests/escape1.v` and YosysTests
  `issue_00940/TopEntity.v` compile now and read CMP_NOTEQUAL in both
  modes (section 6: a defparam value's constant type, and two
  differences that do not stand at an escaped name).
- uhdm2rtlil: `regressions=0 conversions=2 changes=0`:
  `sv_tests/escaped-identifiers` is EQUAL in both modes.
- downstream: `regressions=0`: `sv_tests/escaped-identifiers` reads
  IDENTICAL.
- svtests: `regressions=0 conversions=0 changes=0`.

The 4 rows that compile now and are not equal are open rows, named in
`results/opened_by_gate_coverage.txt` (item 8). No row of any stage reads
SLANG_CRASH: no run of the gate ends in the new exit status.

The content scan against the sweep of the head lists the 139 fresh cases,
the 17 databases of the rows the task compiles and the two of
`escape3.v`, and nothing else: no other database of a row that was
compared before moved.
