# Pass 848 (implementer): rows the tool rejected by its own fault

Task 848 of the convergence campaign. Base: task 844 as verified on the
pushed head (every pass up to 842). Three laws:

| law | switch | site | rule |
|---|---|---|---|
| § escapedNameLookup848 | `R11U848_ESCLOOKUP_OFF` | src/law/LawState.h `kwName844` (with `nameText848`, `kwName848`); src/EmitHelpers.h addOvRisk109, memberReadEnc109 | a name handed to slang's `Scope::lookupName` whose text is no name in source form is the value text of one identifier: it is handed over as that escaped identifier |
| § escapedPathNames848 | `R11U848_ESCPATHNAME_OFF` | uhdm_main.cpp `escPathNames848`, right after `exportDesign()` | a hier_path and its elements are named by the value text of each escaped identifier, as golden names them |
| § toolFailureExit848 | `R11U848_TOOLFAIL_OFF` | uhdm_main.cpp `main` (and `cleanCompile848` in src/law/LawState.h) | an exception of the export after slang compiled the design without an error exits 5, `slang-uhdm: exception: <message>`; every harness reads it SLANG_CRASH |

`R11U848_OFF` drops the pass. With it set the binary gives the base's bytes,
output and exit status on every cell of this pass (464 runs: every case
directory under tools/probe/r11u848repro and tests/probe/r11u848repro, both
views; `offid.sh`, see "Measurement").

No independent verifier has run yet (an implementer's README).

## Step 0: the rows on the base

Every one of the 17 rows ends the same way on the base binary: slang
compiles the design without an error, the export throws a
`std::runtime_error` from slang's `Compilation::parseName`
(third_party/slang/source/ast/Compilation.cpp:1495), `main` catches it
(§ uncaughtExitsReject160), prints `slang-uhdm: error: <what>` and exits 3,
and the harness records SLANG_REJECT. The throw, by a backtrace of it
(`gdb -batch -x g.gdb`: a breakpoint on `Compilation::parseName` keeps the
text it is handed, `catch throw` prints it with the stack):

    #0 __cxa_throw
    #1 slang::ast::Compilation::parseName(std::string_view) [clone .cold]
    #2 slang::ast::Scope::lookupName(std::string_view, LookupLocation, bitmask<LookupFlags>) const
    #3 slang_uhdm::UhdmExporter::mintUnitEnumNets(...)::{lambda(SyntaxNode const&)#2}  (src/ModuleEmit.cpp: body.lookupName(kwName844(nm)), nm = an IdentifierName's valueText())
    ... emitModuleDef, exportDesign, realMain, main

| row | modes | exit | message | text handed to lookupName |
|---|---|---|---|---|
| uhdm2rtlil sv_tests/escaped-identifiers (and its downstream row) | default, testflags | 3 | `source:1:1: error: expected identifier` | `-clock` (`\-clock `) |
| Icarus/ivltests/escape1.v | both | 3 | `expected identifier` | `$I178` (`\$I178 `) |
| Icarus/ivltests/escape2a.v, escape2b.v, escape2c.v | both | 3 | `expected identifier` | `6Y_A` (`\6Y_A `) |
| Icarus/ivltests/mangle.v | both | 3 | `source:1:1: error: expected directive name` | `` `~!-_=+\|[]{};:'"",./<>? `` |
| Verilator/t_var_escape.v | default (testflags suppresses the database) | 3 | `expected identifier` | `9num` (`\9num `) |
| YosysTests/regression/issue_00940/TopEntity.v | both | 3 | `expected identifier` | `$d(%,%)` |
| YosysTests/regression/issue_00981/top.v | both | 3 | `expected identifier` | `$10` |

One caller, one kind of text: every row throws at the FIRST lookup of a
module whose text names an escaped identifier, mintUnitEnumNets' walk of
the module's whole syntax, and the text is a token's `valueText()`: the
escaped identifier without its backslash. The other callers that hold such
a text are never reached on the base (grid A, below: every cell that ends
by the catch ends there). The texts are of three shapes: a leading digit
(`9num`, `6Y_A`), a leading `$` that is not `$unit`/`$root` (`$10`,
`$I178`, `$d(%,%)`), a leading operator or backtick (`-clock`, `` `~! ``).
A text that starts like an identifier and goes on with an operator
(`busa+index`) does not throw: parseName reads `busa` and drops the rest,
and the lookup finds nothing (or another object named `busa`).

The control sweep of the pushed head (control/base842), rows whose output
holds `slang-uhdm: error:` printed by the catch: Surelog suite 17 (15
`expected identifier`, 2 `expected directive name`), uhdm2rtlil 4
(`expected identifier`: escaped-identifiers and begin-keywords, both
modes), downstream 2 (the same two tests; its csv keeps no detail, the
committed audit table names them), sv-tests 0 (every `slang.log` of the
control read), probe 0 (its three SLANG_FAIL rows are slang's own errors:
r10buvm31repro/g31a3, r11u412repro UD/ud02, v11u412repro VU/vu01).
Keywords1364 and begin-keywords are converted by task 844 in the base.

## Part A: § escapedNameLookup848

`kwName844` is the one function every name lookup of the exporter goes
through (task 844 routed every `lookupName(` call there; the two of
src/EmitHelpers.h that took the bare text, addOvRisk109 and
memberReadEnc109, a token's valueText each, go through it now by
`kwName848`, which keeps the bare text under the switch; the third,
boundFormOk648v at line 7854, holds a ScopedName's RAW text with white
space removed, whose escapes are written with their backslash: parseName
reads it as the source did and cannot throw on it, so it stays).

The rule, at the top of `kwName844`: `nameText848(text)` reads the text as
parseName's grammar does (segments joined by `.` or `::`, each a simple
identifier, an escaped identifier, `$unit` or `$root`, with selects and a
`#(...)` list, white space and comments between tokens). A text that is not
such a name is the value text of one identifier (IEEE 1800-2017 5.6.1: an
escaped identifier holds any printable character but white space) and is
handed over as `\` + text + ` `, whose value text is the text: the lookup
finds the object and never throws. A text that is such a name is handed
over as before (the 844 keyword escape applies to it as it did).

Grid A (`gridA.py`; the cells that are strictly equal on this pass's binary
stand under tests/probe/r11u848repro/A with a LAW file, the others, residues
and controls, under tools/probe/r11u848repro/cases/A; the same for grids B
and C): 16 kinds of object
(net, variable, parameter, port, instance, module, generate block,
function, task, typedef, struct member, enum constant, interface, modport,
package item, hierarchical path segment) crossed with 11 names (`\9num `,
`\$10 `, `\a+b `, `\-x `, `\a.b `, `\a::b `, `` \`x ``, `\a[0] `, `\int `,
`\abc `, and the plain `abc` as control), both views (parse, `--elabuhdm`):

| | parse | elab |
|---|---|---|
| cells | 176 | 176 |
| end by the catch, base | 44 | 44 |
| end by the catch, now | 0 | 0 |
| base right (STRICT_EQUAL), now wrong | 0 | 0 |
| base compiled, bytes moved | 6 (the path law, below; each now STRICT_EQUAL) | 6 |
| caught on base, STRICT_EQUAL now | 36 | 36 |
| caught on base, compiles, not equal now | 8 (spans, residue S) | 8 |

The cells the base compiled keep their bytes under the lookup law (the
`\a+b ` cells too: the lookup now finds `a+b` where the base found nothing,
and nothing the exporter writes moved). Grid B (places a name stands,
`gridB.py`, 4 names at 12 places and 2 at a thirteenth) and grids C, D, E
(below) add 60 cells per view; over all of them no run ends by the catch and every exit status of
our binary, uhdm-dump and both comparators is 0 or a verdict.

Clauses (CLAUSES): the boundary is a text that is no name in source form
(`9num`: A/net_d, caught on the base, golden's now) against one that is
(`abc` of `\abc `: A/net_pl, the base's bytes); abstention: a text that is
a name in source form though the identifier is one name (`a::b` of
`\a::b `: A/net_dc, golden leaves its references unbound, ours binds them,
as the base did; `a.b` and `a[0]` are equal on the base and stay).

## Part B: § escapedPathNames848

The rows again on the binary with part A only: escape2a/b/c.v, mangle.v,
t_var_escape.v (default), issue_00981/top.v and sv_tests/escaped-identifiers
CMP_EQUAL in every mode they have (13 rows). Left, grouped by mechanism:

1. **Hierarchical path names** (escape1.v; grid A genblk, hier; grid B
   hiermid, ifcinst, instpath, genfor; the 844 verifier's residue
   tools/probe/v11u844repro/cases/hier/escaped_int_mid). Golden writes
   `$I178.a.rcv` for `\$I178 .a.rcv`, elements `$I178`, `a`, `rcv`; ours wrote
   the source text, `\$I178 .a.rcv` and `\$I178 `. Surelog's preprocessor
   writes an escaped identifier `\abc ` as `#~@abc#~@`
   (SV3_1aPpTreeShapeListener::enterEscaped_identifier) and every name it
   reads from the tree has the sequence removed (SV3_1aTreeShapeListener:
   `regex_replace(ident, EscapeSequence, "")`): a name is the identifier's
   value text, wherever it stands. The exporter takes every other name from
   slang's symbols, whose names are value texts already (every place of
   grid B but paths is equal: a port's low connection, a named port
   connection, a defparam, `$bits`, a procedural assignment). Only the
   hier_path builders take names from the SOURCE text (rawText and the split
   at `.`, at several arms of emitExpr). The law therefore stands once, after
   the export and before the elaborator (in the elaborated view golden binds
   `9num` of `\9num .w` to the generate scope, which the renamed path then
   does too): in the name and full name of every hier_path and of its
   elements, an escaped identifier (a `\` at the start or after a `.`, up to
   white space or the end) is written without the backslash and without the
   white space that ends it. Abstains (the base's names stay): an escaped
   identifier holding `.`, `[`, `]` or `:` (the builders cut the text there:
   golden's `a.b` is one element, ours two; A/genblk_dot, genblk_br,
   genblk_dc), and a `\` anywhere else in the path's names (an escaped index,
   `u.mem[\abc ]`, which the builder writes without the white space that
   ends it: B/idxpath_pl, golden `u.mem[abc]`).
   Converted cells: A genblk and hier with `\9num `, `\$10 `, `\-x `,
   `` \`x `` (the lookup law too), `\a+b `, `\int `, `\abc `; B hiermid,
   ifcinst, instpath with `\9num ` and `\abc `, genfor with `\9num ` and
   `\abc `, C selfpath_pl, the 844 residue escaped_int_mid (both views).
2. **A defparam's value** (escape1.v, the only difference left there:
   object keys equal, 220 of 220): golden writes the overriding value of
   `defparam \$I178 .a.init = 16'h0040;` with `vpiConstType` 9 (UINT),
   ours 5 (HEX). Not about escaped names: the same with a simple module
   name (C/defp_np against C/defp_esc, the same one difference). Left to
   the passes on parameter values.
3. **Spans after an escaped identifier** (strict only: grid A member,
   param, pkg; grid B idx, paramov, range; grid D). Golden's columns of a
   parameter, a member select and the refs on the line of an escaped
   identifier differ from the source columns (param `\abc = 3` endcol 27,
   ours 25; `v.\abc` ref col 12, ours 17): Surelog lays out the line it
   preprocessed, where `\abc ` became `#~@abc#~@`. No row of this task needs
   it; left as a residue (A/param_pl: STRICT_NOTEQUAL endcol, the plain
   A/param_np strict-equal).
4. **TopEntity.v** (issue_00940, both modes): compiles, CMP_NOTEQUAL. First
   difference: `assign c$i_328 = ({8 {1'bx}});`, golden a constant
   `XXXXXXXX` (size 8), ours the replication operation; then typespec
   sharing and the spans of `wire signed [63:0]` typespecs. Object keys:
   golden 103621, ours 103623, 804 keys only golden's and 806 only ours.
   Not about escaped names (the fold of a replication, other passes'
   ground).

Golden pairs of § escapedPathNames848 (CLAUSES): A/genblk_pl (`\abc .w`)
against A/genblk_np (`abc.w`): golden writes the same names, the law makes
ours the same; A/hier_pl against A/hier_np (an escaped name after a `.`);
the abstentions A/genblk_dot, A/genblk_br, A/genblk_dc, B/idxpath_pl.
Coverage: of the 34 path cells with an escaped name (grids A, B, C), the
law reproduces golden's names in 23 (all STRICT_EQUAL now); the 11 left are
the abstentions (A genblk and hier with `\a.b `, `\a::b `, `\a[0] `; B
hiermid, ifcinst, instpath, genfor with `\a.b `; B idxpath_pl).

## Part C: § toolFailureExit848, the harnesses, the audit

- uhdm_main.cpp: `realMain` sets `cleanCompile848()` when slang reported
  no error (before the bind-port excuse). An exception caught in `main` with
  the flag set prints `slang-uhdm: exception: <what>` and exits 5; without
  it (an exception during parsing, or while slang reported errors that the
  bind-port excuse lets go on) it prints `slang-uhdm: error:` and exits 3
  as before. Pair: E/bind_ok (exit 5 under `R11U848_ESCLOOKUP_OFF`) against
  E/bind_err (the same source with an unresolved path in the bind's port
  connection, slang's error excused: exit 3). With the lookup law on, both
  write a database. pass 160's S7 (tools/probe/r11u160repro/cases/S7/s01,
  `\W#1 `): slang compiles it WITHOUT an error (the brief's premise that
  slang reports errors there does not hold): under the base it exits 3,
  with the lookup law off 5, with the pass 0 and a database (Surelog fails
  the source: no golden; the case is not gated).
- Exit 4 (unsupported constructs) is written after the database is saved:
  every harness compares such a row. verify_golden.py now writes
  `slang-rc: <n>` into each row's cmds.txt and check_probe.py a
  `<case>.uhdm.rc` file for a run that did not exit 0, so the gate's work
  directory says which rows exit 4 (count in "Search").
- scripts/verify_golden.py: `TOOL_FAILURE_RC = 5`, `tool_failure()`; a run
  that exits 5 with no database is SLANG_CRASH, detail `exception: <message>`
  (Surelog suite and uhdm2rtlil stages). scripts/check_probe.py: the same
  for the probe stage. scripts/svtests/svtests_matrix.py: slang status
  CRASH, agreement SLANG_CRASH, `slang_msg` the exception line.
  scripts/downstream_uhdm2rtlil.py: a run a signal ended or that exits 5
  is the verdict SLANG_CRASH (detail `signal <n>` / `exception: ...`), never
  excused unless the baseline records it (it was SLANG_REJECT before, a
  signal too). compare_results.py already takes a fresh SLANG_CRASH as a
  regression; its doc names the new reading.
- scripts/audit_rejects.py: class X, a failure of slang-uhdm itself (a
  signal; exit 5 with its exception line; or, from an older binary,
  `slang-uhdm: error:` with a diagnostic at `source:`, the buffer parseName
  reads a lookup's name from, never a file of a test). SLANG_CRASH rows are
  audited. On the committed table the 18 rows at `source:` (the rows of
  step 0 and the downstream row of escaped-identifiers) were class S; on
  this pass's binary every one writes a database: the 17 rows of the gated
  stages leave the table (they are no longer without a database) and the
  downstream row reads `?`. The table is the committed one with those 18
  rows taken from a run of the script on this pass's binary over the gate's
  csvs; no other row's slang-uhdm outcome moved (the gate's reject sets are
  the base's minus those rows). Class X after the change: 0.
- tests/README.md: the SLANG_CRASH status and the audit's classes.

## Search: rows that end by the tool's own fault

Over the gate of this pass (probe, Surelog suite, uhdm2rtlil, sv-tests) on
the delivered binary:

| stage | rows the tool's own fault ends, base | now |
|---|---|---|
| Surelog suite | 15 (exception at `source:`) | 0 |
| uhdm2rtlil | 2 (escaped-identifiers, both modes; begin-keywords is 844's) | 0 |
| downstream (not in the gate; audit) | 1 (escaped-identifiers) | 0 (writes a database) |
| sv-tests | 0 | 0 |
| probe | 0 | 0 |

No row of any stage exits 5, none ends by a signal, no `slang-uhdm:
exception` or `slang-uhdm: error:` line at `source:` in any log; no csv
holds SLANG_CRASH. Exit 4 (a database written, judged as usual): 18 rows'
`cmds.txt` (EvalFunc, ExplictiPorts, ForLoop, Zachjs for_decl.sv,
Verilator t_for_loop.v and t_for_comma_bad.v, Icarus contrib8.2.v,
npmos2.v, rnpmos2.v, both modes where the row has two, and uhdm2rtlil
slang_issues/issue_2029 in both modes) and 10 probe cases (r11u146repro
ucp u1/u3, r11u597repro K k02/k06/k08 and S s10/s11, v11u434repro VS vs09,
v11u597repro A a19 and Z z02). sv-tests' slang status: 0 for 1960 rows, 3
for 378, NOT_RUN 7, 2 for 1, none 4 or 5. The probe stage's three SLANG_FAIL
cases exit 3 on slang's own errors (g31a3, UD/ud02, VU/vu01).

## Measurement

Scripts in the pass's scratch (not committed): `cell.sh`/`grid.sh` (golden
once per cell under `ulimit -v 5000000; timeout 120`, the base and the
patched binary, uhdm-dump, uhdm-cmp, the strict comparator, every exit
status), `gridA.py`, `gridB.py`, `offid.sh` (R11U848_OFF against the base:
bytes, stderr, exit status), `gdbrows.sh` with `g.gdb` (step 0).

The gate (`tests/sweep.sh --corpus "probe surelog uhdm2rtlil svtests"`,
the delivered binary) exits 0:

    probe       regressions=0 conversions=0 changes=0 only-fresh=99
    surelog     regressions=0 conversions=23 changes=13
    uhdm2rtlil  regressions=0 conversions=4 changes=4
    svtests     regressions=0 conversions=0 changes=0

Task 844's lines in it (the tree's baselines are those before 844): 37 of
the fresh probe cases; in the Surelog suite 10 conversions (gencrc.v,
scope5.v, bytewrite_ram_1b.v, issue_00785/top.v, wreduce_memx/top_.v, both
modes) and 9 changes (fifo.v, drive_strength3.v, udp_lfsr.v, Keywords1364
in both modes, YosysOpenSparc default); in uhdm2rtlil 2 conversions
(begin-keywords, both modes) and 4 changes (port_sign_extend,
various_port_sign_extend, both modes). This pass's: the 62 cases of
tests/probe/r11u848repro (all EQUAL); Surelog conversions escape2a/b/c.v,
mangle.v, issue_00981/top.v (both modes), t_var_escape.v (default) and
escape3.v (both modes: CMP_NOTEQUAL to CMP_EQUAL, the decompile of
`top.\cpu3 ` and `\top .cpu3` paths, § escapedPathNames848), changes
escape1.v and TopEntity.v (both modes, SLANG_REJECT to CMP_NOTEQUAL, first
differences under Part B 2 and 4); uhdm2rtlil conversions
escaped-identifiers in both modes.

Content scan against the sweep of the landed head with 844
(`scripts/content_scan.sh`): 81 rows moved: the 62 cases of this pass, the
17 rows that compile now (ONLY_SWEEP), and escape3.v in both modes (golden's
now). Every other database is strictly equal to the control's.

## Surelog quirks met (LRM-decidable; recorded, not targets)

- `wire \a::b ; assign \a::b = i; assign o = \a::b ;` (A/net_dc): golden
  leaves both references unbound (no `vpiActual`); IEEE 1800-2017 5.6.1
  makes `\a::b ` one identifier, so they name the net. Ours binds them (the
  base did too): CMP_NOTEQUAL left.
- `modport \a.b (input a);` used as `ifc.\a.b p` (A/modport_dot): golden
  types the port `p` as a logic_net instead of binding the modport `a.b`
  (5.6.1, 25.5); ours binds the modport.
- `module \a::b` (A/module_dc): golden joins the module's member full names
  with `::` (`work@a::b::a`) where its other names use `.`.
