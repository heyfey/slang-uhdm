# Pass 803, verifier (v11u803repro)

Base cf6602bd5b (slang v12.3, Surelog and UHDM v2.3, uhdm2rtlil v0.71.5).
The implementer's patch was moved onto this base by the master (`git apply
-3`) and built in this worktree: md5 1e2a420bc1d634a23959292cf74a30ab, the
same as the implementer's final binary.  The verified binary is the tree's
build with the two fixes below: md5 006b0b16dbeadacc0c996257dd4ec5c6.
Equality is judged with the collection on.  Every cell ran in both views
(default and `--elabuhdm`), and the exit status of our binary, of
`uhdm-dump` and of both comparators was read on each.  Direction
everywhere: golden (Surelog) first, ours second.

## Verdict per law

| Law | Verdict |
|---|---|
| § pasteRunRunningLayout803 | ACCEPT-WITH-FIX.  The rebuilt layout matches slang v12.2's own (the release's exporter) on every token it moves; the abstentions hold.  The break: a method call written inside the run (`S``.len()`, `Q``.q.size()`; the master's y02) became a `ref_obj len` / `ref_obj size` that neither golden nor the base writes, because the run now lies in the actual's buffer and the parens probe read the source past the actual.  Fixed by § pasteRunTailInRun803v |
| § pasteJoinedWrittenEnd803 | ACCEPT-WITH-FIX.  A gap, not a break: an assignment pattern `'{` did not count as an open bracket in the object's token walk, so `'{3, NO``OP}` kept the base's end (one short of golden).  Fixed by § pasteJoinEndAposBrace803v |

Counts on every cell of this pass (implementer's 26 + 2 residues, the 40
converted and changed probe cases, the target, 81 held-out cells of mine,
the master's y01 and y02, 1942 neighbours), both views:

- objects, spans or fields the verified binary writes that golden holds
  otherwise and the base had right: **0** (the implementer's binary: 2
  cells, y02 and the held-out k09, a `ref_obj` for a written method call);
- object keys (type, name, parent type; idlist23) above both golden's and
  the base's count: **0** on the verified binary;
- exit status: every binary (base, implementer's, verified, verified with
  each switch set) gives the same status on every cell and view: 0, or 3/4
  where slang rejects the source (36 of the 4108 runs, every binary alike);
  `uhdm-dump` and both comparators ran to an answer on every database;
- tokens the law moves (lawTrace): 775 tokens in 117 cells; tokens where
  the law's running place differs from slang v12.2's: **0** (below, item 2);
- one map serves a macro used twice: yes (two calls on one line with
  actuals of different lengths, on two lines, from an included file, inside
  another macro's actual and three levels deep: all at golden's columns).

## Item 1: the merge, the switches

| cells | base | rebased | verified |
|---|---|---|---|
| 26 own cases | 6 STRICT_EQUAL, 20 STRICT_NOTEQUAL | 26 STRICT_EQUAL | 26 STRICT_EQUAL |
| 2 residues a01, a02 | STRICT_NOTEQUAL | base's bytes | base's bytes |
| 38 converted probe cases | STRICT_NOTEQUAL | STRICT_EQUAL | STRICT_EQUAL |
| 2 changed (ml01, two copies) | endcol(32) | endcol(12) | endcol(12) |
| uhdm2rtlil macro_double_token_paste | STRICT_NOTEQUAL endcol | STRICT_EQUAL | STRICT_EQUAL |

(both views alike.)  `R11U803_OFF=1` and `R11U803_PASTERUN_OFF=1
R11U803_JOINEND_OFF=1` give the base's bytes on all 69 cells in both
views.  Each switch alone isolates its law: with `R11U803_PASTERUN_OFF` the
19 cells law 2 carries keep the patched bytes and the 40 law 1 carries
take the base's; with `R11U803_JOINEND_OFF` the reverse; 8 cells (the
controls and the residues) are untouched by both.

Neighbours byte for byte (scratch `bytes5.sh`): 2054 cells (every case
under tests/probe and tools/probe of passes 128, 160, 166, 170, 184, 188,
223, 244, 401, 403, 416 and 747 with their verifiers, every probe case
whose sources hold a ``, found with `grep -rl '``'` over `dut.sv` and the
`.sv`/`.svh` files beside it, plus the cells of this pass and of the
master), both views, 4108 databases:

- `R11U803_OFF=1` on the verified binary = the base's bytes: 4078 of 4078
  databases (30 cells give no database on every binary: slang rejects them);
- `R11V803_OFF=1` (or both verifier switches) = the implementer's bytes:
  4078 of 4078;
- verified differs from the implementer's binary on 7 cells only, all of
  them the fixes' own (y02, j22, k09, t01, t03, t06, t07).

## Item 2: law 1 against slang v12.2's own layout

The release's exporter (slang v12.2, `land799.bin`) gives every token of a
run the place v12.2's `Lexer::concatenateTokens` gave it.  Its databases
(UHDM v1.96, read with the v1.96 dump) against the verified binary's
(UHDM v2.3), as a multiset of (object kind, start, end) per cell:

| cells | identical span multiset | differ |
|---|---|---|
| passes 160, 416, 747 and verifiers, tests/probe and tools/probe (614 with a database) | 607 | 7: pb04, vp13, pb05 (golden = ours: v12.2's exporter was off there; pb04 and vp13 are this pass's conversions), z05 (ours nearer golden), p10, p21, p22 (abstentions: the law keeps the base's bytes) |
| own cases, residues, conversions, target (59 with a v12.2 database; r16, r17 and the target do not compile on v12.2) | 51 per view | 8: a01, a02 (abstentions), 6 where golden = ours |
| held-out L, J, K, O, T | all others | l13, l21, k01, k03, k04, k05 (abstentions, base's bytes); l03, j05, j11, j12, j14, j19, j20 (golden = ours) |

So on every token the law moves, its running place is v12.2's.  Where the
two differ the law abstains, and golden is at v12.2's place on the run's
own inner objects (the select's index, the ref_obj) but at neither place on
the objects enclosing the run (a01: golden ends the cont_assign at 7:29,
the base 7:31, v12.2 7:37; l13 5:39 / 5:41 / 5:50), so firing there would
move the enclosing ends away from golden: the abstentions are right.  One
gap: a body SYSTEM name on the left (`$bits``(V)`, k01, k04) is read as an
identifier; golden is at v12.2's place there (k01: 4:14-4:22, all objects)
while the law keeps the written place (4:24).  Its pair: k02 (`bits``(V)`,
a user function: golden at the written place, equal).  Not extended: on
k05 (two such calls on one line) v12.2's own exporter wrote end 2:3 for
every enclosing object, so the extension would import that; named as an
A clause.

"A moved token's written end is no other token's end": no counterexample.
Keys are (buffer, offset) and every expansion is its own buffer (a macro
used twice, nested or included reads one map without collision: L l01,
l02, l04, l16, o10, j13).  Within one body buffer the written tokens do not
overlap; the one token whose length differs from its written text is a
joined token, and the token right after a joined BODY token is not moved
(the abstention law 2 reads); after a joined ACTUAL token the moved tokens
are in the body buffer and the joined token in the actual's.

## Item 3: law 1's predicate, held-out cells

Cells under `tests/probe/v11u803repro/cases/{L,K,O,T}` (equal in both
views) and `tools/probe/v11u803repro/cases/{L,K,O}` (residues).  Axes:
the left operand (an actual's identifier, number `8``'d1`, `]` of
`rq[1]`, an actual of several tokens, a body identifier, a body keyword
`this`, a body system name `$bits`, `$clog2`, a body `]`, a body number);
the right operand (`.`, `[`, `(` of a call, `+`, a second formal, an empty
actual, `'d`); the run (5 tokens, ended by a blank, a tab, a block
comment, a line continuation, the end of the body, two runs in one body);
the same macro twice on one line and on two lines with actuals of
different lengths, from an included file, in another macro's actual, three
levels deep, a default actual; where it stands (continuous assign,
procedural statement, case item, function in a package, class method with
`this`, interface instance, port connection, parameter override, a
declaration's range and name, a typedef, a module instance name, a
generate-for of three iterations, a module instantiated three times in a
generate-for, an unsized literal actual).

| cell | base | verified | note |
|---|---|---|---|
| l04 l05 l07 l09 l10 l11 l12 l14 l15 l16 l18 l19 l20 l23 l24 o01 o03 o05 o07 o08 o09 | STRICT_NOTEQUAL | STRICT_EQUAL | the law works |
| l03 l25 o02 k02 k06 | STRICT_EQUAL | STRICT_EQUAL, base's bytes | controls |
| l01 l02 l28 o10 | STRICT_NOTEQUAL | default STRICT_EQUAL; elab STRICT_NOTEQUAL type | elab: two variables of one anonymous struct share a typespec_member in golden; the base has it too (not this pass) |
| l13 l21 l26 k01 k03 k04 k05 | STRICT_NOTEQUAL | base's bytes | abstentions (A clauses) |
| k07 k08 o04 o06 l27 | STRICT_NOTEQUAL or CMP_FAIL | nearer golden | the run is at v12.2's place; what remains is the columns of file tokens after the call (older laws) |
| k09 t01 t03 t06 t07, y02 | STRICT_NOTEQUAL | STRICT_EQUAL | the implementer's binary broke them (below) |
| l06 l08 l17 | SURELOG_FAIL | - | `(rq).value` is no legal select; not evidence |

## Item 4: law 2's predicate, held-out cells

`tests/probe/v11u803repro/cases/J` and `tools/probe/v11u803repro/cases/J`.
Axes: the excess (negative: an actual shorter than the formal's name, 1, 2
pastes with 1 and 2), the token after the joined one (`)`, `]`, `;`, `,`,
`.`, `+`, `}`, with a blank), the object (operation in parentheses, call,
select, concatenation, assignment pattern first and last, statement, port
list, declaration range, cast), what stands between (a string holding `)`
and `(`, an attribute `(* *)`, a ternary, a nested call of another macro,
an escaped identifier: Surelog fails on it), two calls on one line, two
joins in one body, a multi-line body, a generate-if.

| cell | base | verified |
|---|---|---|
| j11 j12 j13 j14 j19 j20 j21 j24 j27 | STRICT_NOTEQUAL | STRICT_EQUAL |
| j22 (`'{3, NO``OP}`) | STRICT_NOTEQUAL | STRICT_EQUAL (implementer's: base's bytes) |
| j01 j02 j03 j04 j05 j06 j08 j09 j15 j16 j17 j25 | STRICT_EQUAL | STRICT_EQUAL, base's bytes (silent) |
| j07 j18 | CMP_FAIL | CMP_FAIL, the moved ends toward golden |
| j26 (two joins, excesses 1 and 2) | STRICT_NOTEQUAL | STRICT_NOTEQUAL: the cont_assign now right; the second operand's end 2:1 is the base's |
| j10 | SURELOG_FAIL | - |
| j23 | slang rejects (`==` on an untyped pattern) | - |

Two joined pastes on one line: each object ends at its own excess (j14,
j26's cont_assign); the excesses do not add across objects.

## Fixes

1. § pasteRunTailInRun803v (`R11V803_RUNTAIL_OFF`, src/ExprEmit.cpp
   `methodParensWritten77`).  With the run laid in the actual's buffer, the
   method name's anchor now reads (argLedPasteRun747's text gives `len`),
   and the parens probe read the window past it from the source after the
   actual (`) + 1;`): no parens, so the § parensLessCallIsPathRefObj arm
   wrote `ref_obj work@top.len` where golden and the base write
   `method_func_call len`.  Fix: when the name lies in such a run, the text
   after it is the run's own remaining text; when the run ends at the name
   the probe refuses (reads parens-ful), as the base's anchor did.
   Pair: t01 (`S``.len()`, method_func_call) / t02 (`S``.len`, ref_obj);
   t03 and t06 (the run ends at the name) are the refusal.  Converts k09,
   t01, t03, t06, t07 and the master's y02 to STRICT_EQUAL.
2. § pasteJoinEndAposBrace803v (`R11V803_APOSBRACE_OFF`, src/UhdmExporter.cpp
   law 2's bracket walk).  `'{` opens a bracket as `{` does.  Pair: j22
   (`'{3, NO``OP}`) / j19 (`{2'b0, NO``OP}`).

Both under `lawFixOn(803, ...)`: `R11U803_OFF` and `R11V803_OFF` drop them.

## Item 5: neighbours

Of the 2054 cells, 49 change from the base (both views): the 40 converted
and changed probe cases, r11u223repro F f15, and 8 tools/probe cells, read
against golden field by field (`field.py`: dumps aligned line by line, or
the span multiset distance when the object count differs):

| cell | base | verified | moved fields |
|---|---|---|---|
| v11u747repro landing z04 | STRICT_NOTEQUAL | STRICT_EQUAL | 107 ends, 65 starts to golden |
| r11u744repro M m01 m04 m06 | STRICT_NOTEQUAL | STRICT_EQUAL | 13/9/13 ends, 5/3/5 starts to golden |
| v11u747repro landing z05 | STRICT_NOTEQUAL | STRICT_NOTEQUAL | span distance 98 -> 32 (default), 244 -> 84 (elab) |
| v11u747repro A a19 | STRICT_NOTEQUAL | STRICT_NOTEQUAL | 14 ends and 14 starts to golden, 22 nearer |
| v11u747repro A a22 | STRICT_NOTEQUAL | STRICT_NOTEQUAL | 30 fields nearer golden (43 -> 41, golden 40), none away |
| r11u177verify L l06 | CMP_FAIL | CMP_FAIL | 14 ends to golden, 3 nearer |
| r11u223repro F f15 | STRICT_NOTEQUAL | STRICT_NOTEQUAL | io_decl `v` end 6:30 -> 6:35 (golden 6:42; the start 6:34 is the base's) |

No start or end moved away from golden on any object; no new object key.

## Item 6: rows

Searched: `grep -rl '``'` over the Surelog suite (21 files), the
uhdm2rtlil tests (49) and sv-tests (2 test files, and the UVM library the
UVM rows include).  Every such row is in the gate's stages; the gate and the
content scan below read them all (equal rows by their verdict, open rows by
their content against the control).  By hand: the sv-tests UVM row
chapter-16/16.10--property-local-var-uvm and the Surelog suite's SimpleUVM
on base and verified: SimpleUVM byte-identical (the Surelog-suite UVM rows
do not move), the sv-tests row moves (one of the 156 conversions).

## Item 7: cost

User CPU and peak memory, four runs each, interleaved, on a loaded machine:

| row | base | verified |
|---|---|---|
| sv-tests chapter-16/16.10--property-local-var-uvm | 8.11 s, 308.8 MB | 8.05 s, 309.3 MB |
| Surelog SimpleUVM | 6.10 s, 251.5 MB | 5.08 s, 252.9 MB |
| Surelog YosysOpenSparc (slang rejects it, no database) | 1.21 s, 390.1 MB | 1.15 s, 391.4 MB |

No slowdown above the noise; memory +0.2 to +0.6 percent.

## Item 8: the master's y01 and y02

| cell | view | base | implementer | verified |
|---|---|---|---|---|
| y01 | default | STRICT_NOTEQUAL col | STRICT_EQUAL | STRICT_EQUAL |
| y01 | elab | STRICT_NOTEQUAL col | STRICT_EQUAL | STRICT_EQUAL |
| y02 | default | STRICT_NOTEQUAL endcol | CMP_FAIL: `ref_obj size` under the hier_path (NEW key) | STRICT_EQUAL |
| y02 | elab | STRICT_NOTEQUAL endcol | CMP_FAIL: 3 `ref_obj size` (NEW key) | STRICT_EQUAL |

## Residues

Ranked by how often the shape can occur:
1. K k01 k03 k04 k05: a body system name on the left of a paste
   (`$bits``(V)`): golden at v12.2's running place, the law keeps the
   written place (base's bytes).
2. L l13 (block comment after the run), l21 (`this``.N`), l26 (empty
   actual on the right), and the implementer's a01, a02, 747's p10, p21,
   p22: base's bytes; golden at neither layout on the enclosing objects.
3. L l01 l02 l28, O o10: elab only, a typespec_member shared by two
   variables of one anonymous struct (base alike).
4. J j26: the second of two joined pastes with different excesses ends at
   2:1 (base alike).  J j07 j18, L l27, O o04, o06, K k07 k08: the columns
   of file tokens after the call and the constant of a default parameter
   (other laws; base alike).

No Surelog bug found.  Surelog fails on `(rq).value` (l06 l08 l17: not
legal SystemVerilog, a select of a parenthesized primary) and on an escaped
identifier holding `)` (j10: `\a)b `, legal; not pursued, not evidence).

## Prediction (written before the gate)

Gate stages probe, surelog, uhdm2rtlil, svtests on verified.bin;
regressions=0 in every stage.  Probe: the implementer's 38 conversions and
2 changes (ml01 endcol(32) -> endcol(12)), 26 + 56 new cases
(r11u803repro and v11u803repro), nothing else.  surelog: no mover.
uhdm2rtlil: macro_double_token_paste default and testflags convert.
svtests: the 156 UVM rows convert, nothing else.

## Gate

`tests/sweep.sh --corpus "probe surelog uhdm2rtlil svtests"` on the frozen
verified.bin, through the sweep lock; exit 0.  Before it, the stages
surelog and uhdm2rtlil alone on the same binary: exit 0, the same lines.

| stage | regressions= line | movers |
|---|---|---|
| probe | regressions=0 conversions=38 changes=2 only-fresh=82 only-committed=0 | the implementer's 38 conversions (the same list), the 2 ml01 changes endcol(32) -> endcol(12); 82 new cases (26 + 56), all EQUAL and strictly equal |
| surelog | regressions=0 conversions=0 changes=0 only-fresh=0 only-committed=0 | none |
| uhdm2rtlil | regressions=0 conversions=2 changes=0 only-fresh=0 only-committed=0 | macro_double_token_paste default and testflags, STRICT_NOTEQUAL endcol(12) -> CMP_EQUAL |
| svtests | regressions=0 conversions=156 changes=0 | the 156 UVM rows, STRICT_NOTEQUAL -> EQUAL (the implementer's list) |

As predicted.  generated/uvm-examples/uvm_tb_build_ss_tb.sv reads TIMEOUT
as in the committed baseline and the control.

## Content scan

`scripts/content_scan.sh` of the gate against control/basecensus (the full
sweep of the base): 70142 pairs with other bytes; 70015 STRICT_EQUAL, 2
RAW_STRICT_EQUAL (probe t07 and sv-tests tnoc, as in every scan), 82
ONLY_SWEEP (the 82 new cases), 43 STRICT_NOTEQUAL: content moved 125.

The 43: the 38 probe conversions, the 2 ml01 changes, uhdm2rtlil
macro_double_token_paste in both modes (equal rows of the gate; the
sv-tests conversions keep no database), and one row outside the pass's
set: r11u223repro F f15 (open, endcol before and after): its io_decl `v`
ends at 6:35 where the base wrote 6:30, before its own start 6:34; golden
6:42.  Toward golden, no new object, no other field moved (item 5).

## Landing check (master, land-change 1a)

The verified patch applied on the head after passes 804, 805 and 806 (six
more commits than the head it was verified on; src/ExprEmit.cpp merged
without conflict, the applied change equal to the verifier's line for
line); the tree's build is the landing binary. Base binary: that head's
build.

- The pass's own 103 cells (the 82 gate cases of both directories and the
  21 residue cells), each in four views (parse and elaborated, with and
  without `--single-unit`): the 82 gate cases STRICT_EQUAL in every view
  (59 from a strict difference, 23 equal on the base), and four residue
  cells too in the parse view. 71 cells per view stand nearer to golden by
  dump lines, the others keep the base's bytes, none stands further.
- 150 held-out cells of earlier landings and of this one, parse and
  elaborated view: 148 keep the base's bytes. `landing/z01` (pasted tokens
  in ports, selects, names, a declaration and literals of a module with
  parameters) and `landing/z02` (pasted tokens in queue selects, method
  calls and a field of a class) move from a strict difference to
  STRICT_EQUAL in both views. Two older held-out cells have no golden in
  the elaborated view (Surelog v2.3 dies of a segmentation fault on them).
- By object keys (kind, name, line and column, parent kind), over all
  cells and views: no object of golden's lost, no reached object beyond
  golden that the base lacks. Three cells show a key above golden's and
  the base's count, each an object the base holds at another column:
  - L l19_genfor: `ref_obj g` under the hier_path moves from 7:2 to
    golden's 6:28 (golden's stands under the bit_select, as on the base).
  - L l24_multitok_actual_then_run: two index constants move from 7:23 to
    golden's 7:32 (golden's stand under the bit_select, as on the base).
  - O o04_param_override (a residue, not equal before and after): golden
    folds the read and ours keeps the path. Its two references move from
    6:16 to 6:15.

### The landing gate

The full sweep (five stages) on the landing binary, exit 0:

    probe       regressions=0 conversions=38 changes=2 only-fresh=82 only-committed=0
    surelog     regressions=0 conversions=0 changes=0 only-fresh=0 only-committed=0
    uhdm2rtlil  regressions=0 conversions=2 changes=0 only-fresh=0 only-committed=0
    downstream  regressions=0
    svtests     regressions=0 conversions=156 changes=0

The conversions: macro_double_token_paste, default and testflags, the 156
sv-tests rows that differed in end columns only, and 38 probe cases of
earlier passes. The two changes are ml01_macro_paste_lit and its withdrawn
copy, endcol(32) to endcol(12). The 82 fresh probe cases read EQUAL. No
row of sv-tests is left with a strict difference.

Content scan against the head's control sweep: content moved in 125 pairs:
the 82 fresh cases, the 38 converted probe cases, the 2 changed ones, the
converted uhdm2rtlil row in both modes, and one open probe case,
r11u223repro F f15, whose io_decl end moves from 6:30 to 6:35 where golden
has 6:42 (named by the implementer and the verifier above).
