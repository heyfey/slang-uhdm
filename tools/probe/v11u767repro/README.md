# Pass 767, verifier (v11u767): the UVM chain inside uvm_pkg

Base: the local commit 5c40072467 (the pushed head 8af2698e1 plus passes
762 and 766 as verified). The implementer's patch (r11u767), written on an
older base, was moved onto it by the master without conflict; "base" below
is the build of that commit (md5 11bb6797...), "rebased" the implementer's
patch on it (md5 1cdd546e...), "verified" the tree of this README. Pins:
slang v12.2, Surelog and UHDM v1.96, uhdm2rtlil v0.71.4. Every golden is
Surelog v1.96's; no Surelog run on a UVM row, on BuildUVMPkg or any large
row (the goldens came from the cache).

## Verdict per law

| Law | Verdict |
|---|---|
| § selfRootLoopVarSharesRoot767 | ACCEPT. Every clause stands on a pair. The `$unit`-import abstention is golden's boundary, not the rows' shape: F/f01, f02, f03 (the import in the module header, in the module body, a `$unit` import of another package) give golden's class_var and convert; a12 and f04 (the class not used) give the int_var fallback. The law was NARROWER than golden on four axes (a `this.` prefix, a path of two properties, an own-typed property after a property of another class, a root inherited from the base class). These were gaps, not breaks; golden shows the same rule there, so the verifier's law § selfRootPathLoopVar767v extends it. |
| § otherArrLoopVarKeepsListing767 | ACCEPT. Its I grid (k02's axes: the order of the loops, three arrays, the same array twice, two properties, a property through a handle, two methods, local / formal / property arrays) has i03, i04 and i08 converting and every other cell keeping the base's bytes and equal. Every probe case of passes 753, 755 and 762 keeps the base's bytes in both modes. |
| § inhTdRetFileAtWritten767 | ACCEPT. Its G grid converts every two-file shape: both name orders (g01: the derived class sorts before the base, the path § inheritedTdRetSpan762v fixed), three levels (g02, g03), the prototype in an included file (g04), the definition in an included file (g05) and a parameterized base (g06). The one-file twins (g01s, g02s, g06s) and the all-in-one-include cell (g07) keep the base's bytes. |
| § ppNestedArgCallPopWins767 | ACCEPT-WITH-FIX. h15 was a break: a second call on the line where the first call ends. The base read it EQUAL, the patched build STRICT_NOTEQUAL, because the shift ran on after a call that resyncs that line. h07 moved away from golden: after an `` `include `` golden's lines resync, ours stayed shifted (14 diff lines against golden became 86). h17 was shifted twice on the rest of the call's last line (the model's POP record already moved it). Fixed by § ppNestShiftFromNextLine767v, § ppNestCallOnEndLineResyncs767v and § ppNestIncludeResyncs767v (one switch, `R11V767_PPNESTRESYNC_OFF`). |

## Item 1: the moved patch and the rows

The tree's build had rebased.bin's md5 (1cdd546e...) before the first cell.
The implementer's 39 cells read in both modes on the moved build exactly
as its README says (every verdict and object count). The master's k01, k02
and k03 read on it exactly as its s2_d / s2_e runs on pass 762's verified
binary: k02 and k03 convert in both modes, k01 moves nearer (CMP_FAIL;
gn 300 / gp 340 default, 1221 / 1287 elaborated).

BuildUVMPkg (our binary on the worktree's copy of the corpus, both cached
goldens; the slang command is the same in both modes):

| Binary | default uhdm-cmp / strict | testflags uhdm-cmp / strict |
|---|---|---|
| base | EQUAL / STRICT_NOTEQUAL file | EQUAL / STRICT_NOTEQUAL file |
| rebased | EQUAL / STRICT_EQUAL 238052 objects | EQUAL / STRICT_EQUAL 238052 objects |
| verified | the rebased build's bytes | the rebased build's bytes |

Each switch alone on rebased, BuildUVMPkg against the default golden:
`R11U767_SELFROOT_OFF` brings back `file` (class_typespec uvm_phase
37529:13 without a span), `R11U767_OTHERARR_OFF` brings back `type`
(range 37487:23 against our `ref_typespec <in>edges_t`),
`R11U767_INHRETFILE_OFF` and `R11U767_PPNESTPOP_OFF` leave it STRICT_EQUAL
(pp_output/uvm_pkg.sv is already preprocessed and holds no
uvm_lru_cache::size). In uvm_files and apb_protocol_monitor (base against
rebased: 304 dump lines each) `R11U767_SELFROOT_OFF` brings back the 6
lines of the uvm_phase class_typespec (485:13) and `R11U767_PPNESTPOP_OFF`
the 298 lines of uvm_cmdline_report.svh 125 to 161;
`R11U767_INHRETFILE_OFF` and `R11U767_OTHERARR_OFF` move bytes the dump
does not print (the file of the return variables; a typespec binding).

The sv-tests rows and four of the five equal UVM-style rows read CMP_FAIL
on EVERY binary when run on the worktree's copy of the corpus: golden's
`__FILE__` strings hold the main checkout's path (`decompile` of
uvm_factory.svh 157:88), which no comparator option canonicalizes. Their
verdicts are the gate's (heavy.sh reads the main checkout's corpus); on my
runs I read bytes. SimpleUVM, SeqDriver, MiniAmiq, ApbSlave (both modes)
and Scoreboard (default): rebased.bin and the verified build give base.bin's
bytes. Scoreboard testflags: slang exits 3 on every binary, the same log
(no database; the base's state). `R11U767_OFF=1` on rebased.bin gives
base.bin's bytes on BuildUVMPkg, uvm_files and apb_protocol_monitor (the
BuildUVMPkg pairs run from the same working directory: the database
depends on it).

`--parent 3` on BuildUVMPkg against golden: over the walk the base can
make (it stops at the `type` record #137825), base and rebased list the
same 1263 parent records. With only law 1 switched off (law 2 on, so the
walk is complete), the rebased and law-1-off databases list the same 2682
parent records (plus law 1's one `file` record). Laws 1 and 4 add no
parent difference. Law 2's own effect cannot be walked on the base,
because the base's walk breaks at the record law 2 fixes.

The table of first divergences of the 156 UVM sv-tests rows, base (the
control sweep of the base, int766) against the verified build (my gate),
is under "Gate and content scan".

## Item 2: § selfRootLoopVarSharesRoot767

Cells: tools/probe/v11u767repro/cases/E (the held-out grid, from the
minimal a10 template; each cell differs from its partner in the named
property alone) and F (the `$unit`-import boundary). Equal ones are also
under tests/probe/v11u767repro/cases with LAW files. Loop variables read
with `bin/loopvars.py`-style extraction from the dumps (kind, span, bound
typespec), golden / base / verified, both modes:

| Cell | Path | Golden loop variable | Base | Verified | Verdict base -> verified (both modes) |
|---|---|---|---|---|---|
| e00 (= a10) | `R.M`, R own | class_var -> ph 5:15 | array_var | golden's | CMP_FAIL -> STRICT_EQUAL |
| e05 | R a static property | class_var -> ph 5:15 | array_var | golden's | -> STRICT_EQUAL |
| e06 | R a LOCAL of the own class | (base's) | equal | unchanged | STRICT_EQUAL both |
| e06p | e06 with the property root | class_var | array_var | golden's | -> STRICT_EQUAL |
| e07p | the root own, class derived from b | class_var | | golden's | -> STRICT_EQUAL |
| e08 | root typed by the BASE class, method of the derived | array_var map_t 3:13 | int_var | unchanged | CMP_FAIL both (base's residue) |
| e08p | root typed by the derived (own) class | class_var | int_var | golden's | -> STRICT_EQUAL |
| e09 | parameterized class | class_var | | golden's | -> STRICT_EQUAL |
| e10 | class in a module | int_var | int_var | unchanged | CMP_FAIL both (abstains: no home package) |
| e11 | class in `$unit` | int_var | int_var | unchanged | CMP_FAIL both (same) |
| e12 | a task | class_var | | golden's | -> STRICT_EQUAL |
| e13 | M a dynamic array | class_var | | golden's | -> STRICT_EQUAL |
| e14 | M fixed 2-D, two loop variables | class_var x, y -> ph 5:15 | array_var x, y | golden's | CMP_FAIL both (the base's other differences), nearer: 168 -> 154 dump lines default, 308 -> 282 elaborated |
| e15 | the loop inside `if ... begin` | class_var | | golden's | -> STRICT_EQUAL |
| e16 | in-body `this.R.M` | ref_var only | same | unchanged | CMP_FAIL both (base's) |
| e01 | `this.R.M` | class_var -> ph 5:15 | array_var map_t | rebased: array_var (GAP); verified: golden's | CMP_FAIL both (the listing, see residues) |
| e17 | `this.R.Q` (queue) | class_var -> ph 4:15 | array_var | rebased: GAP; verified: golden's | CMP_FAIL both (listing) |
| e02 | `R.R.M` | class_var -> ph 5:15 | int_var | rebased: GAP; verified: golden's | -> STRICT_EQUAL (verified only) |
| e03 | `R.Q.M`, Q another class | class_var -> R 8:15 | int_var | rebased: GAP; verified: golden's | -> STRICT_EQUAL (verified only) |
| e03b | `Q.M` | array_var map_t 3:13 | int_var | unchanged | CMP_FAIL both (base's residue) |
| e04 | `Q.B.M`, B in class q typed ph | class_var -> B 4:5 | int_var | rebased: GAP; verified: golden's | -> STRICT_EQUAL (verified only) |
| e07 | root inherited from base class b | class_var -> m_up 4:15 | int_var | rebased: GAP; verified: golden's | -> STRICT_EQUAL (verified only) |

The `$unit`-import abstention (the master's question: golden's boundary
or the rows' shape?):

| Cell | The import | Golden | Base | Verified |
|---|---|---|---|---|
| a12 | `import p::*;` in `$unit`, class used | int_var | int_var | int_var |
| f04 | in `$unit`, class NOT used by the importer | int_var | int_var | int_var |
| f01 | in the module header | class_var -> ph 6:15 | class_var unlocated | golden's: STRICT_NOTEQUAL file -> STRICT_EQUAL both modes |
| f02 | in the module body | class_var | unlocated | golden's, converts both modes |
| f03 | `$unit` import of ANOTHER package | class_var | unlocated | golden's, converts both modes |
| f05-f08 | `$unit` import of p over this., two-level, other.own, inherited | int_var | int_var | int_var (the extension abstains too) |

So the abstention is golden's: a `$unit` import of the home package, used
or not, and nothing else (a12 against f02 is a minimal pair). It is the
predicate of pass 403's § dottedPropRootUnitImport403, which the law
keeps. Surelog's elaborated run of a12 prints `ERR:UH0725`; f01-f08 have
no `ERR:` in either mode.

k01 on the verified build: s, key (string key), i (queue), r and c (fixed
2-D) take golden's class_var -> node 7:15 (rebased already); t
(`this.m_next.m_succ`, the master's gap) and d (`m_next.m_next.m_succ`)
now take it as well; own (a bare property loop) keeps array_var map_t
(golden's). k01 stays CMP_FAIL (the `this.` listing hier_path and the base's other
differences): 300 -> 288 dump lines default, 1221 -> 1207 elaborated.
Golden binds a loop variable over a path to the declaration typespec of the
FIRST property on the path typed by the method's own class, wherever that
property stands. The implementer's predicate (the immediate root, declared
in the method's own class, the dotted spelling) is the case of that rule
where the root is that property. Coverage, both modes, of the 25 cells
where golden writes that class_var (a01, a07-a11, e00-e05, e06p, e07,
e07p, e08p, e09, e12-e15, e17, f01-f03): the rebased build 19 (not e01,
e02, e03, e04, e07, e17), the verified build 25; plus k01's t and d.

## Item 3: § otherArrLoopVarKeepsListing767

Every probe case of passes 753, 755 and 762 (r11u and v11u directories),
base.bin against rebased.bin, both modes: the same bytes (part of the
4436-run byte comparison of item 5). Held-out grid I (template b03; the
loop variable named `pred` everywhere), both modes:

| Cell | Arrays, in loop order | Base | Verified |
|---|---|---|---|
| i01 | property, local of the same typedef | STRICT_EQUAL | the base's bytes |
| i02 | property, local `bit [int]` | STRICT_EQUAL | the base's bytes |
| i03 | formal (`output`), THEN property | STRICT_NOTEQUAL type | STRICT_EQUAL |
| i04 | property, formal (`ref`), local | STRICT_NOTEQUAL type | STRICT_EQUAL |
| i05 | the same property twice | STRICT_EQUAL | the base's bytes |
| i06 | two properties of the typedef | STRICT_EQUAL | the base's bytes |
| i07 | property, then a property through a handle `m_end.m_successors` | STRICT_NOTEQUAL file | STRICT_EQUAL (law 1 there) |
| i08 | property in one method, formal in another | STRICT_NOTEQUAL type | STRICT_EQUAL |
| i09 | formal, formal | STRICT_EQUAL | the base's bytes |
| i10 | property, formal, in the class body | STRICT_EQUAL | the base's bytes |

k02 (one name over several arrays of two methods) converts in both
modes. No cell moved away from golden; the law takes nothing from a loop
over the same property or another property (i05, i06), which pass 753's
late binding still binds.

## Item 4: § inhTdRetFileAtWritten767

The automatic merge put the file assignment right before the span the
landed law sets, inside the branch § inheritedTdRetSpan762v reaches too.
Held-out grid G, return variables' file and span, both modes:

| Cell | Shape | Base | Verified |
|---|---|---|---|
| g01 | derived `alru` sorts BEFORE base `zcache` (762v's path), base in an include | STRICT_NOTEQUAL file | STRICT_EQUAL |
| g01s | g01 in one file | STRICT_EQUAL | the base's bytes |
| g02 | three levels, base and mid in two includes | STRICT_NOTEQUAL file | STRICT_EQUAL |
| g02s | g02 in one file | STRICT_EQUAL | the base's bytes |
| g03 | derived-first, three levels, two includes | STRICT_NOTEQUAL file | STRICT_EQUAL |
| g04 | the prototype in an included file, definition in dut.sv | STRICT_NOTEQUAL file | STRICT_EQUAL |
| g05 | the definition in an included file | STRICT_NOTEQUAL file | STRICT_EQUAL |
| g06 | parameterized base `cache #(type T)` in an include | STRICT_NOTEQUAL file | STRICT_EQUAL |
| g06s | g06 in one file | STRICT_EQUAL | the base's bytes |
| g07 | base, derived and definition all in one include | STRICT_EQUAL | the base's bytes |

The law reaches every path, both name orders included.

## Item 5: § ppNestedArgCallPopWins767

(a) Before anything else, base.bin against rebased.bin byte for byte, both
modes, on every probe case whose sources hold a macro call with actuals
(1012 case directories) and on every case of the pp model's passes (119,
160, 166, 168, 219, 251, 574) and of passes 403, 753, 755, 762: 2218 case
directories, 4436 runs, every exit status 0. Only these moved: the pass's
own D cases (d01, d04, d07-d11) and r11u403repro FD fd06 / fd07 (law 1,
item 6). The suite rows (Earlgrey_0_1, BlackBePipeInt, the ibex rows, the
UVM-style rows) are read by the content scan of the gate against the
base's control.

(b) Held-out grid H (template: a module, `` `W(A, B, C) `` expanding to a
one-line call, `` `J(q) `` / `` `K(a, b) `` nested; text after the call on
later lines), both modes:

| Cell | Shape | Base | Rebased | Verified |
|---|---|---|---|---|
| h00 | no nested call | EQUAL | base bytes | base bytes |
| h01 | nested on the middle line | endline | EQUAL | EQUAL |
| h02 | nested on the FIRST line | endline | EQUAL | EQUAL |
| h03 | nested on the LAST line (no shift) | EQUAL | base bytes | base bytes |
| h04 | two nested on two lines (the last wins) | endline | EQUAL | EQUAL |
| h05 | three levels, the middle one over two lines | endline | EQUAL | EQUAL |
| h06 | a nested call spanning lines, its own nested first | endline | EQUAL | EQUAL |
| h07 | an `` `include `` on the line after the call | line (14 dump lines) | endline (86 dump lines): AWAY from golden | EQUAL |
| h08 | an `` `ifdef `` block after the call (no resync) | endline | EQUAL | EQUAL |
| h09 | a `` `line `` directive after the call (no resync) | endline | EQUAL | EQUAL |
| h10 | the call in an included file | line | EQUAL | EQUAL |
| h11 | the outer call inside a macro body | line | base bytes | base bytes (residue) |
| h12 | the nested text inside a string | CMP_FAIL | base bytes | base bytes (the base's) |
| h13 | in a package function | endline | EQUAL | EQUAL |
| h14 | in an interface | endline | EQUAL | EQUAL |
| h15 | a second call on the first one's last line | EQUAL | endline: BREAK | base bytes, EQUAL |
| h16 | h15 without the nested call | EQUAL | base bytes | base bytes |
| h17 | text after the call on its last line | endline | line (shifted twice) | EQUAL |
| h18 | two nested calls on one line | endline | EQUAL | EQUAL |
| h19 | h17 without the nested call | EQUAL | base bytes | base bytes |
| h20 | an `` `include `` BEFORE the call | endline | EQUAL | EQUAL |

Golden's resyncs: the next POP-writing call (d10), a call that starts on
the outer call's last line (h15), the return from an `` `include `` (h07).
Not `` `ifdef `` (h08) and not `` `line `` (h09). The implementer's d01-d11
and the master's k03 stay EQUAL on the verified build.

## Item 6: r11u403repro FD fd06 and fd07

Both are law 1's rule, not a coincidence. fd06 (`foreach (m_end.m_s[succ])`
in the out-of-body `C::add`, `C m_end`, no import) is law 1's own shape:
golden class_var -> C 5:3 (m_end's type); the base bound the key's
typespec 4:11; STRICT_NOTEQUAL line -> STRICT_EQUAL both modes. fd07 holds
a formal-root loop (`fp.m_s[succ]`: golden and both binaries -> 4:11) and
then fd06's loop with the same name: its loop variable moves from 4:11 to
golden's 5:3. The default strict reading is EQUAL on both binaries (its
excuses take one same-named class typespec for the other); with
`--canon-fullname 2` the base reads STRICT_NOTEQUAL line and the verified
build STRICT_EQUAL, both modes. The other cells of r11u403repro and
v11u403repro keep the base's bytes.

## Item 7: `--parent`

On every cell of the run (the implementer's grid, E, F, G, H, I, k01-k03,
FD) where uhdm-cmp reads the base equal, 156 cell-and-mode pairs, the
strict comparator's `--parent 3` count against golden on the verified
build is never above the base's; it falls on 10.

## The verifier's laws

- § selfRootPathLoopVar767v (src/StmtEmit.cpp, right after the law,
  `R11V767_SELFROOTPATH_OFF`). In a method compiled outside its class C,
  `foreach (P1. ... .Pk.M[i])` whose path elements are all class
  properties (after an optional `this.`) gives a class_var bound, in the
  same drain as the law, to the declaration typespec of the FIRST Pj typed
  by C. It fires only where the law did not, under the same `$unit` gate
  (the dotted spelling: pass 403's; `this.`: § classPropIterThisRefVar21's
  class-property gate). Pairs: e03 / e03b, e04, e07, e01 / e16; F/f05-f08
  for the abstention.
- § ppNestShiftFromNextLine767v, § ppNestCallOnEndLineResyncs767v,
  § ppNestIncludeResyncs767v (src/UhdmExporter.cpp, the pp model and
  locLineCol, one switch `R11V767_PPNESTRESYNC_OFF`):
  - the file shift starts on the line after the call; the rest of its last
    line is the model's POP record's (h17 / h19);
  - a POP-writing call that starts on the previous call's last line cancels
    its shift (h15 / h17);
  - the return from an `` `include `` resyncs from the line after the
    directive (h07 / h01).

All four are under `lawFixOn(767, ...)`: `R11U767_OFF` or `R11V767_OFF`
switches them off.

## Switches and identity

On 110 cells (the implementer's 39, E, F, G, H, I, k01-k03, FD), both
modes, 220 runs each, every exit status 0:

- the verified build with `R11U767_OFF=1` gives base.bin's bytes 220 of 220;
- with `R11V767_OFF=1` it gives rebased.bin's bytes 220 of 220.

Rows: with `R11U767_OFF=1` the verified build gives base.bin's bytes on
BuildUVMPkg, uvm_files and apb_protocol_monitor. With `R11V767_OFF=1`,
and with nothing set, it gives rebased.bin's bytes on all three (the
verifier's laws do not reach the target rows).

## Gate and content scan

Prediction, written before the gate (`tests/sweep.sh --corpus "probe
surelog uhdm2rtlil svtests"` on the frozen verified build; the committed
baselines are the pushed head 8af2698e1's, so passes 762 and 766 move
rows as the BASE's movers):

- probe: regressions=0. Mine: one conversion, r11u403repro/cases/FD/fd06.
  The fresh rows are the 27 cases of r11u767repro and the 55 of
  v11u767repro. The base's: the cases of r11u762repro, v11u762repro,
  r11u766repro and v11u766repro as fresh rows; six conversions (23 e05,
  433 gc10, v158 g01, v193 pm01, v215 p07, v257 vg07); four changes (the
  concatenation-target cells).
- surelog: regressions=0, conversions=2 (BuildUVMPkg default and
  testflags), nothing else.
- uhdm2rtlil: regressions=0. Mine: none. The base's: ibex_top and
  ibex_top_tracing, both modes.
- svtests: regressions=0, conversions=2 (apb_protocol_monitor,
  uvm_files); any other mover is the base's, separated with the control.

A fix to the implementer's cases. The 11 gated D cases defined
`` `define uvm_file `__FILE__ ``. Surelog writes `__FILE__` as an absolute
path, and the probe golden cache keys a case by its relative path and
text, so the cached goldens (built in the implementer's worktree) hold that
worktree's path. In any other checkout, the main checkout's landing gate
included, ten of them read NOT_EQUAL `decompile` (my first gate:
`regressions=10`, all ten `REGRESSION ONLY-FRESH (not equal)
r11u767repro/cases/D/d01-d10`). In tests/probe/r11u767repro/cases/D the
line is now `` `define uvm_file "dut.sv" `` (the evidence copies under
tools/probe keep the original). The law is untouched: a predefined macro
writes no POP, and `uvm_file` stands in the outer macro's body, not in the
actuals. On fresh goldens, both modes: d01, d04, d07-d11 convert
(STRICT_NOTEQUAL endline -> STRICT_EQUAL), d02, d03, d05, d06 keep the
base's bytes and are equal: the same verdicts as before the change.

Measured (verified build; probe stage rerun into the same work
directory after the D-case fix; the law index `--check` passed before
both runs):

- probe: `regressions=0 conversions=7 changes=4 only-fresh=360`, exit 0.
  The conversions are fd06 (mine) and the base's six, the changes the
  base's four concatenation cells, as predicted. All 82 fresh rows of
  this pass (27 r11u767repro, 55 v11u767repro) and all 278 of passes
  762 and 766 read EQUAL.
- surelog: `regressions=0 conversions=2 changes=0`: BuildUVMPkg default
  and testflags, CMP_NOTEQUAL -> CMP_EQUAL (STRICT_EQUAL 238052 objects).
- uhdm2rtlil: `regressions=0 conversions=4 changes=0`: ibex_top and
  ibex_top_tracing, both modes (the base's).
- svtests: `regressions=0 conversions=2 changes=0`: apb_protocol_monitor
  and uvm_files, DIFFERENT -> EQUAL. The one TIMEOUT
  (uvm_tb_build_ss_tb) times out in the base's control too.
- The first gate ran all four stages; its only failure was the probe
  stage's ten D cases above (exit 1). With the rerun, every stage reads
  `regressions=0`, as predicted.

First divergences of the 156 UVM rows, base against verified: unchanged
for 154 rows (115 constant 134:60, 10 uvm_resource class_typespec, 8
UVM_ALL_ON parameter, 8 packet ref_typespec, 9 user package heads, 3
decompile, 1 uvm_pkg). The two rows that were CMP_EQUAL STRICT_NOTEQUAL
`file` read EQUAL.

Content scan against the base's control (`scripts/content_scan.sh`,
strict comparator): 240 rows moved.
- 82 ONLY_SWEEP: this pass's fresh cases.
- BuildUVMPkg, both modes (`file`, then `type`): the two target sites
  (37529:13 class_typespec uvm_phase, 37487:23 range). The verified
  database is STRICT_EQUAL to golden.
- 154 sv-tests UVM rows (`file`): every UVM row of the suite except the
  two that are now EQUAL, nothing outside it. A sample of four (16.10,
  18.13.5, 18.7, uvm_component_class_1) moves at the same shared uvm_pkg
  site, the class_var `uvm_lru_cache::size` (uvm_lru_cache.svh 154:10),
  which is the content BuildUVMPkg and uvm_files carry equal to golden.
  The first divergence of each of these rows lies before that site and
  did not move.
- fd06 and fd07 (`line`): fd06 is EQUAL; fd07 moves toward golden
  (described above).
- 2 RAW_STRICT_EQUAL: identical content.

## Residues

1. E/e01, E/e17, k01 (`this.R.M`): golden lists the iterated array as the
   hier_path `R.M` (ref_obj R, ref_obj M); the base and the verified build
   list a `ref_var M` (§ classPropIterThisRefVar21 treats `this.R.M` like
   `this.M`). The loop variable is golden's on the verified build; the
   cells stay CMP_FAIL.
2. E/e03b and E/e08: a path with no property of the own class. Golden
   gives the member's array_var (map_t 3:13); the base and every build give
   int_var. This is not this pass's rule.
3. H/h11: an outer call written inside a macro body. Golden differs from
   the base in `line` there, unchanged by the pass.
4. The implementer's residues stand: A/a06 (CMP_FAIL before and after),
   A/a12 (the base's class-listing difference), and the user-code UVM
   rows' missing `ref_var succ` reader.
5. E/e10, E/e11 (a class in a module, in `$unit`): golden's int_var, the
   base's and ours; the base's other differences keep them CMP_FAIL.

## Surelog bugs

- Confirmed, and wider than the implementer's record (LRM 1800-2017
  12.7.3: a loop variable has the index type of the array).
  - Surelog types it by the first property on the written path whose type
    is the class being compiled, whatever the array is: cases/E/e04
    `foreach (m_q.m_back.m_map[x])` gives `class_var x` over
    `class_typespec (ph)` 4:5, the declaration of `ph m_back` in class q.
  - It also does so for a fixed 2-D array (e14: both `x` and `y` class_var).
  - In the elaborated mode the same.
- The pp line record of the implementer's cause 4 is confirmed with two
  more boundaries: a call on the outer call's last line, and an
  `` `include `` (h15, h07). It is a location matter, not an LRM one.

## Landing check (master, land-change 1a)

The verified patch stands on the head it was verified on (the
verifier's base held passes 762 and 766 as they landed); the four
sources equal the verifier's tree byte for byte. On the landing
binary, against the landing binary of the head, both modes, every
run of our binary exits 0 and no Surelog log of a cell holds an
error:

- The 82 equal cases of this pass (implementer's 27, verifier's
  55; eleven of them with an include file beside `dut.sv`): the
  landing binary gives the verified binary's bytes on every one and
  all read STRICT_EQUAL in both modes.
- Three held-out cells of the master, `landing/z01` to `z03`. z02
  (one loop variable name over several arrays of two methods) and
  z03 (macro calls in the arguments of calls over several lines,
  in a module and in a package class) read STRICT_EQUAL in both
  modes (STRICT_NOTEQUAL `file` and `endline` on the head). z01
  (loops over arrays reached through a handle of the own class:
  two-level roots, a `this.` root, two loop variables, a queue, an
  in-body method) stays not equal and moves nearer golden
  (order-free distance 84 to 34 in the parse view, 131 to 53
  elaborated; the `this.` root is the gap the verifier's path law
  closes), with no key above golden's and the control's count and
  no golden object lost.
- 59 further held-out cells of passes 745 to 766 and seven pair
  cells of pass 750: the control's bytes in both modes.

### The landing gate

Full gate on the landing binary: `regressions=0` on all five
stages. Conversions: BuildUVMPkg of the Surelog suite, default and
testflags, STRICT_NOTEQUAL `differ:file(2)` to equal by both
comparators (two baseline lines promoted; the suite stands at 621
of 629 tests both tools compile); apb_protocol_monitor and
uvm_files of sv-tests, STRICT_NOTEQUAL to EQUAL (two lines
promoted); the probe case r11u403repro FD fd06 (a `line`
difference), as the verifier predicted. The 82 new probe cases read
EQUAL. Content scan against the control sweep of the head, rows
outside the movers and the new cases: 154 UVM rows of sv-tests
differ from the control's database in `file` fields (the shared
package objects whose file and line the laws move; the rows stay
not equal at their first divergence; the same objects read equal to
golden in BuildUVMPkg and uvm_files); r11u403repro FD fd07 stays
equal and moves nearer golden in the part the comparators do not
read (46 to 44 sorted dump lines); seven sv-tests rows differ in
one byte, a digit of the sweep's work directory in a stored path.
No equal row's content moved away from golden.

The sweep's exit status was 1 for one reason: its law index check
read `tests/LAWS.md` stale, because the master appended the landing
check above to this README while the sweep waited for the sweep
lock (the index attributes the landing cells by what the README
says of them). The index was regenerated after this section was
written, and the index check with the probe stage was run again on
the same binary: exit 0, `regressions=0`.
