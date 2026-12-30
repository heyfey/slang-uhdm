# Pass 864, verifier (v11u864repro)

Direction in every diff: LHS, `-`, `<`, golden = Surelog v2.3; RHS, `+`, `>` = ours.
Base: the pushed head 092da8b50b (every pass up to 863); base binary its
build (`pristine`).  The implementer's patch (tools/probe/r11u864repro) was
moved onto this head by the master without a conflict marker (`rebased`).
Every run of ours takes the gate's accept options (`SLANG_ACCEPT`).
Cells are judged in both views (parse, `--elabuhdm`) by the verdict chain
(uhdm-cmp, then the strict comparator) and by object keys (idlist23: kind,
name, line:col, parent kind and name, as a multiset), golden against base
against ours.

## Verdict

| law | verdict | site | the rule written twice? |
|---|---|---|---|
| arrayConnWrittenForm864 (R11U864_ARRCONNFORM_OFF) | ACCEPT-WITH-FIX | EmitHelpers.h `connWrittenForm864` / `arrayElemImpliedActual864`; ModuleEmit.cpp the module_array listing, emitInstance's element HighConn, emitInterfaceInstance's element HighConn | it was: its reader answered before the base's raw-text bare-identifier undo, which stayed as dead text of the same decision, and the scalar ref_module listing read the implicit form by a text of its own; now one reader (fixes bareUndoOneReader864v and the scalar's implicit test below) |
| primFormInstNotTop864 (R11U864_PRIMTOP_OFF) | ACCEPT-WITH-FIX | uhdm_main.cpp, before the compilation | no: the one place where a top list is made without the operator; but the exporter's one reader of "a --top was given" (uninstGrCaExplicitTopOnly428v) read the law's list as an operator's: fixed (primTopNotOperatorTop864v) |
| wildcardConnRefSpanOne864 (switch removed) | ACCEPT-WITH-FIX | EmitHelpers.h `wildcardConnRefOneColumn864`, called by the two old sites | it was three times (the helper and the two old copies behind R11U864_WILDSPANONE_OFF); now once: the two copies and the switch are gone, the two old switches guard the calls |

## Fixes (verifier)

1. **wildcardConnRefSpanOne864: one text.**  The two old five-line copies
   (wildcardConnRefSpan130 in emitInstance, ifaceWildcardConnRefSpan862 in
   emitInterfaceInstance) and the switch R11U864_WILDSPANONE_OFF that put
   them back are removed; `R11U130_WILDSPAN_OFF` and `R11U862_IFWILDSPAN_OFF`
   guard the helper's call at their sites.  No byte moves (below).
2. **§ dotStarPortOne864v (no switch): one writer of the `.*` port.**  The
   nameless port with the `.*` constant was written four times
   (the scalar ref_module listing, genRefModuleWildcardConn's generate path,
   unknownModWildcardConnPort404 and the law's module_array listing).  Three
   now call `dotStarPort864v` (ModuleEmit.cpp).  The fourth (404) keeps its
   text: its setters run in another order, which puts `.*` and `STRING:.*`
   into the database's string table in the other order (measured: the
   helper there changed the bytes of tools/probe r11u404repro UE/ue06,
   v11u404repro VE/ve02, ve03 and r11u858repro U/c05_wildcard, the dumps
   identical); one text there would move bytes for no content.
3. **§ bareUndoOneReader864v (R11V864_BAREUNDO_OFF): one reader of the
   bare-identifier undo.**  The law's reader (`connWrittenForm864` Bare,
   named or ordered) answered before the base's raw-text test in
   emitInstance in every case the test decides, so the test was dead text of
   the same decision.  It now runs only with the law off (its bytes are then
   the base's).  The reader decides an escaped name as golden does (A/a07
   `\x+y ` whole on every element, A/a31 its select twin).  And
   arrayElemUdpFormConnWhole526's switch decides the ordered bare form and
   the UDP-shaped list again: with `R11U526_ARRUDPWHOLE_OFF` set, the
   implementer's binary no longer gave the pre-526 bytes on 12 of the 89
   pass-526 cells (IA aa01, aa03, aa04, aa05, aa07, ...: the law had taken
   the ordered form over); the verified binary gives pristine's bytes with
   that switch on all 89, both views.
4. **The scalar ref_module listing reads the implicit form by the same
   reader** (`connWrittenForm864 == Implicit` in place of
   `npc && !npc->openParen`: the same predicate).  No byte moves.
5. **§ primTopNotOperatorTop864v (R11V864_PRIMTOPNOTOP_OFF).**  The law hands
   slang a `--top` list of its own; the exporter's one reader of "was a top
   given" (`comp.getOptions().topModules.empty()`, uninstGrCaExplicitTopOnly428v)
   then took the explicit-top path and dropped the generate region's
   `assign o = a` (cont_assign 6:12 and its two refs) of an uninstantiated
   `module m #(parameter W)` that golden keeps: B/b27 (`a #4 u(...)`) against
   its twin B/b26 (`a #(4) u(...)`): golden keeps it in both, base keeps it
   in b26, the implementer's binary dropped it in b27 (keys g-only 61 base
   -> 66).  The law now records that the list is its own
   (`primTopSynth864v()`, LawState.h) and the reader reads "none".  Both
   cells stay CMP_FAIL for another mechanism (golden elaborates the
   default-less `m` as a top and names the design `work@m`; ours, base and
   patched, `work@top`): residues under tools/probe.

## Reproduction (rebased binary, the implementer's 36 cells, both views)

Every verdict of the implementer's grid table reproduced: K 21 cells (5
right on base, 21 right after), K2/k20 base bytes, T 8 cells (t01 to t05
converted, t02 and t08 equal on both, t06 and t07 the residue), E 6 cells
(e02 equal on both, the others the residue, bytes unchanged).  Objects
neither golden nor the base has: 0.  Switch-off identity on the 36 cells
and my 49 attack cells (170 databases): `R11U864_OFF` = pristine's bytes;
`R11U864_ARRCONNFORM_OFF` + `R11U864_PRIMTOP_OFF` = pristine's bytes;
`R11U864_WILDSPANONE_OFF` = the rebased binary's bytes.  On the verified
binary: `R11U864_OFF` = pristine's bytes, `R11V864_OFF` = the rebased
binary's bytes (182 databases).

Which law converts each suite row (rebased binary, each law's switch set on
the row, golden from the cache):

| row | converted by |
|---|---|
| surelog PoundParam (`dffr #4 park_reg(...)`) | primFormInstNotTop864 |
| surelog ParamOverrideNoParensPorts (`a #66 new_adder(...)`) | primFormInstNotTop864 |
| surelog Icarus/ivltests/z2.v (`bar #3 bar1()`) | primFormInstNotTop864 |
| surelog Verilator/t_interface_array_nocolon_bad.v (interface arrays `.x(X)`) | arrayConnWrittenForm864 (Bare) |
| uhdm2rtlil issue_565 (`M m [N-1:0] (.a, .b)`) | arrayConnWrittenForm864 |
| uhdm2rtlil issue_868, param_override_no_parens_ports | primFormInstNotTop864 |

## Where the trial compilation fires, and what it costs

A Perl scan of every Verilog/SystemVerilog source under the Surelog suite,
its third_party tests, the uhdm2rtlil tests and sv-tests (its tests and
third_party cores, black-parrot and Earlgrey included; files under 3 MB)
for `T #<value> name (` with T a declared module, interface or program of
the same file: 11 instantiations in 7 sources.  Every other primitive-form
instantiation of a non-gate type names a UDP (`BUFG`, `drec`, `U_drec`,
`udp_mux2`) or a module no source declares (`dff_s` in utd-sv and UtdSV,
`d_edge_ff` in hdlconvertor p836): the law does not fire there.  Run with
the law's trace, the trial compilation fires on: surelog PoundParam,
ParamOverrideNoParensPorts, Icarus/ivltests/z2.v (both modes), Verilator/
t_param_no_parentheses.v (default; testflags writes no database), uhdm2rtlil
issue_868 and param_override_no_parens_ports (both modes): 11 runs.  It does
not fire on z1.v (`bar` is also instantiated `bar #(456) bar2()`).  Cost on
the largest of them (PoundParam): 0.01 s and 42 MB, base and patched alike;
exit status 0 and the same stderr on all 11 runs, base and patched.  No
Earlgrey, black-parrot or other large row has the form.

What a given top list changes (B cells, both views, golden / base / ours):

| cell | the axis | base | verified |
|---|---|---|---|
| T/t03, B/b04, B/b17 | an uninstantiated module beside, the tops' order, two real tops | CMP_FAIL | STRICT_EQUAL |
| T/t01 | the design's name (`work@b`, base `work@a`) | CMP_FAIL | STRICT_EQUAL |
| B/b08 | a program as a second top | CMP_FAIL | STRICT_EQUAL |
| B/b05 | the module also instantiated hierarchically (`a #(4) v`): the law does not fire | STRICT_EQUAL | the same bytes |
| B/b07 | an interface named in the form (`ifc #4 u ()`): slang makes it no top; no change | STRICT_EQUAL | the same bytes |
| B/b10 | a bind (`bind b chk c (.i(i))`) | CMP_FAIL | STRICT_EQUAL |
| B/b11 | a config (`config cfg; design work.b;`) | CMP_FAIL | STRICT_EQUAL |
| B/b18 | a `$unit` variable read through the instance | CMP_FAIL | STRICT_EQUAL |
| B/b22, B/b23 | a chain (`top` -> `b #2 ub` -> `a #4 u`), a default-less parameter on the middle module | CMP_FAIL | STRICT_EQUAL |
| B/b24, B/b19 | an ordered list (`m2 #2 g(z, x)`, `a #4 u (i, o)`) | CMP_FAIL | STRICT_EQUAL |
| B/b25 | two modules named in the form | CMP_FAIL | STRICT_EQUAL |
| B/b13, B/b16 | `# 4` with a space; an instance array `a #4 u [1:0]` | CMP_FAIL | STRICT_EQUAL |
| library (`-v lib/a.v`, a by-hand cell, scratch) | the named module in a library file: it is no declared module of the trees the walk reads; no fire | STRICT_EQUAL | the same bytes |
| B/b01, B/b02, B/b03 | a gate `nand #5 g`, a UDP `u1 #3 g`, an undeclared `X #66 u`: the law must not move them | as before | the same bytes |
| B/b12, B/b21 | `a #P u`, a package `P`: tops right; golden keeps the default (8) where ours applies `P` (4): t_param_no_parentheses' mechanism | CMP_FAIL | CMP_FAIL, keys 0/0 |
| B/b14 | `a #4 u1(...), u2(...)`: golden elaborates `u2`; ours (base and patched) does not | CMP_FAIL | CMP_FAIL, no object golden lacks |
| B/b27 | an uninstantiated default-less module with a generate region beside the form | CMP_FAIL | CMP_FAIL (fix 5) |

The form itself: golden applies a bare NUMBER (`#4`, `#66`, `# 4`: t01,
PoundParam, b13 converted, the parameter overridden) and does NOT apply a
bare IDENTIFIER (`#P`, `#PAR`: b12, b21, t_param_no_parentheses: the
parameter keeps its default and has no vpiOverriden).  That is the open row
t_param_no_parentheses.v (keys 0/0, values only) and the next pass's.
A real value (`#1.5`) and a module without parameters (`m2 #2 g(...)`) are
rejected by slang (both binaries, no database): not cells.

## The written form, the site and the law that decides it (golden: every element gets the WRITTEN actual)

| written form | module array listing | module array element | interface array element | UDP-shaped list | array of an unknown module (pass 858) |
|---|---|---|---|---|---|
| bare identifier `.a(a)` | the base (`getSymbolReference`) | arrayConnWrittenForm864's reader (fix 3; was the base's raw-text undo) | arrayConnWrittenForm864 (k18) | — | not reached (A/a18: golden a module_array, ours a ref_module: residue) |
| ordered bare `(a)` | the base | arrayConnWrittenForm864's reader under 526's switch (fix 3) | arrayConnWrittenForm864 (k19) | arrayElemUdpFormConnWhole526 (the same reader, its switch) | — |
| escaped `\x+y ` | the base | arrayConnWrittenForm864 (A/a07, base wrong) | arrayConnWrittenForm864 (A/a28) | — | — |
| implicit `.a` | arrayConnWrittenForm864 (the scalar's listing by the same reader, fix 4) | arrayConnWrittenForm864 | arrayConnWrittenForm864 | — | — |
| `.*` | arrayConnWrittenForm864 + dotStarPortOne864v | arrayConnWrittenForm864 + wildcardConnRefSpanOne864 | the same | — | not reached |
| concatenation | arrayBcastConcatActual420 | arrayElemConcatConnWhole422 | — | — | — |
| select (ordered) / operation | modArrListWrittenActual662 | arrayElemWrittenConnWhole662 | abstention (K2/k20, A/a24: golden the select on every element) | — | — |
| hierarchical name `top.a` | the base | not reached (A/a08: golden whole, ours slang's slice: residue) | — | — | — |
| literal | the base | not reached (A/a11, t_interface_array_nocolon.v's `.x(1'b1)`: residue) | — | — | — |

The decision is one rule of golden (NetlistElaboration compiles every
element's connection from the written actual); the exporter writes it per
form in four laws (420/422, 526, 662, 864), each a form of its own, none
deciding the same form twice after fix 3.  A merge of 422, 662 and 864 into
one "bind the written actual" reader is the natural next step; it moves no
golden-facing byte and is not done here (three landed laws' switches would
have to be kept apart).

## Attack grid (held-out; tools/probe/v11u864repro and tests/probe/v11u864repro)

A: 31 cells of the instance-array connection (ranges `[3:0]`, `[2]`,
`[0:0]`, two dimensions; ports scalar, the actual's width, width/N, unpacked;
actuals bare, escaped, hierarchical, select, operation, literal, empty
`.a()`, unconnected; named, ordered, implicit, `.*` first, `.*` last, `.*`
between named and implicit; input, output, inout, wire; an interface port
with and without a modport fed by an interface array; an unknown module's
array; a generate-if and a generate-for of three; a module both as an array
and as a scalar; a parameter override).  B: 25 cells of the top list.

| grid | cells | right on base | right after (verified) | right before, wrong after |
|---|---|---|---|---|
| A | 31 | 3 (a23, a27, a31) | 25 | 0 |
| B | 25 | 4 (b01, b02, b05, b07) | 18 | 0 |

Coverage (A): of the 25 cells where golden shows the law's behaviour on an
array element or its listing (every A cell but a08, a18, a24 and the
right-on-base a23, a27, a31), the law reproduces it in 22; a10 (`.a(~a)`,
pass 662's operation) and a11 (a literal) move toward golden only at their
implicit `.b` and stay open at the other port; a17 (`.*` of an interface
port without a modport) moves toward golden (keys 4/12 -> 1/7) and stays
open.  Objects neither golden nor the base has: 0 on every A and B cell,
both views, but B/b27's design name `work@top` (base `work@a`, the twin
b26's `work@top` on base and patched alike; golden `work@m`, the
default-less module's mechanism).

What every A cell shares and the cell that flips it: one module `M` with
ports `a`, `b` (a16/a17 an interface port, a29/a30 three ports); actual
names equal to the formal names (a07, a14, a28 other names); one instance
(a20 two); the array at module scope (a19, a25 generate); 1-bit ports
(a04, a05, a21 vectors); no parameter (a21).

Crashes: none.  Every run of ours exits 0 or, where slang rejects the
source or the exporter reports an unsupported construct (A/a11, A/a24,
K2/k20: `element select base`, exit 4 on base and patched alike), the same
status on both binaries.

## Surelog bugs

- `ERR:UH0718 Illegal lhs of type wire "p".` (exit 4, database written)
  on `module m (output .p(r[3:0])); logic [7:0] r; endmodule` in the
  elaborated view only (`-parse -elabuhdm`; the parse view exits 0).  The
  same for `output .p(r)`, `output .p({r[1], r[0]})` and two explicit
  outputs; an explicit INPUT `input .p(r[3:0])` exits 0 in both views.
  IEEE 1800-2017 23.2.2.2 (explicit port expressions,
  `port ::= [port_expression] | . port_identifier ( [port_expression] )`):
  an output's port expression is any net or variable lvalue, `r[3:0]` of a
  `logic` variable is one.  Golden does write a database there, with an
  error: the cells that are evidence for issue_67 are the parse view of
  every explicit-port cell and the elaborated view of the input ones (E/e03).

## Prediction for the gate (written before it ran)

- probe: the implementer's 26 cases and my 43 cases EQUAL; no other case
  moves; `regressions=0`.  Evidence census: the four known deaths only.
- surelog: CONVERSION of PoundParam, ParamOverrideNoParensPorts and
  Icarus/ivltests/z2.v, both modes, and Verilator/t_interface_array_nocolon_bad.v
  default (7); content moves, status open: Verilator/t_interface_array_nocolon.v
  default and Verilator/t_param_no_parentheses.v default; `regressions=0`.
- uhdm2rtlil: CONVERSION of issue_565, issue_868 and
  param_override_no_parens_ports, both modes (6); `regressions=0`.
- sv-tests: no mover; `regressions=0`.

## What changed in the pass's functions, names and switches (for pass 868)

- `R11U864_WILDSPANONE_OFF` is gone; `wildcardConnRefOneColumn864`
  (EmitHelpers.h) is called by emitInstance under `R11U130_WILDSPAN_OFF`
  and by emitInterfaceInstance under `R11U862_IFWILDSPAN_OFF`; the old
  copies are removed.
- New `dotStarPort864v(s, parent, range, loc)` (ModuleEmit.cpp, after
  `elabConnDonor`): the `.*` port of the scalar ref_module listing, of the
  generate path and of the module_array listing.
- emitInstance's element HighConn: the base's raw-text bare undo runs only
  with `R11U864_ARRCONNFORM_OFF` or `R11V864_BAREUNDO_OFF` set; the law's
  call skips the ordered bare form and the UDP-shaped list when
  `R11U526_ARRUDPWHOLE_OFF` is set.
- The scalar ref_module listing's implicit test is
  `connWrittenForm864(child, *conn) == ConnForm864::Implicit`.
- New `primTopSynth864v()` (LawState.h), set by primFormInstNotTop864 in
  uhdm_main.cpp when it hands slang its own list; read by the 428v site
  (`noTop428v`) under `R11V864_PRIMTOPNOTOP_OFF`.

## Residues (ranked by the rows behind them)

| residue | cells | golden | ours |
|---|---|---|---|
| a bare identifier parameter value `#P` | B/b12, B/b21; the open row t_param_no_parentheses.v | the parameter keeps its default, no vpiOverriden | the value applied |
| a literal actual on an interface or module array (`.x(1'b1)`) | A/a11; the open row t_interface_array_nocolon.v (keys 6/0 left: the port `x` with its constant on module_array foo1 and sub1) | the port and the constant on the listing | none |
| a hierarchical name actual on an array (`.a(top.a)`) | A/a08 | the whole actual on every element | slang's slice |
| an array of a module no file defines | A/a18 | a module_array | a ref_module (pass 858/866 ground) |
| the second instance of one primitive-form list | B/b14 | `u2` elaborated | no `u2` |
| a default-less uninstantiated module elaborated as a top | B/b26, B/b27 | `work@m` a top | not elaborated (the base) |
| the generate-block primitive form | T/t06, T/t07 (the implementer's) | the block's ref_module | none |
| an interface array connected by a select (the abstention) | K2/k20, A/a24 | the select on every element | the base |
| `.*` of an interface port without a modport | A/a17 | (keys 1/7 left) | |

## Gate and content scan

Gate on the verified binary (`--corpus "probe surelog uhdm2rtlil svtests"`),
exit 0, against the committed baselines of the head (which hold every
landed pass, so every mover is this pass's):

| stage | line | movers |
|---|---|---|
| probe | `regressions=0 conversions=0 changes=0 only-fresh=69 only-committed=0` | the implementer's 26 cases and my 43, all EQUAL |
| evidence census | `runs=144177 deaths=4 exit5=4 exit4=281` | the four known deaths (r11u853 TU/tu03, v11u511 CQ/cq04, two views each, inside slang), 0 new |
| surelog | `regressions=0 conversions=7 changes=0` | PoundParam, ParamOverrideNoParensPorts, Icarus/ivltests/z2.v (both modes), Verilator/t_interface_array_nocolon_bad.v (default) |
| uhdm2rtlil | `regressions=0 conversions=6 changes=0` | issue_565, issue_868, param_override_no_parens_ports (both modes) |
| sv-tests | `regressions=0 conversions=0 changes=0` | none (TIMEOUT uvm_tb_build_ss_tb.sv, as in the control) |

Movers against the prediction: as predicted in every stage.  Against the
implementer's lines (7 surelog, 6 uhdm2rtlil): the same 13 rows.

The target rows still open, keys golden-only / ours-only on the control
sweep and on this gate (uhdm2rtlil, both modes the same): issue_1152 16/12
(an interface-array port), issue_67 36/0 (explicit ANSI ports), issue_2029
19/6 (`matches`), issue_1782 36/18 (an assignment-pattern parameter),
issue_329 0/0 (a macro column), issue_395 0/2 (`wire q, q;`),
unpacked_struct_member_default 8/4, issue_6365 13/10, issue_3618 1/8,
issue_1759 1/5, issue_50_bram 45/91, instance_array_port_slice 7/18,
port_sign_extend 1/1, various_port_sign_extend 1/1,
port_default_pattern_unpacked_array 4/20: no key moved on any of them.

Content scan (scripts/content_scan.sh against the control sweep base863,
strict comparator the brief names): 75634 pairs with other bytes, 75548
STRICT_EQUAL, 2 RAW_STRICT_EQUAL (probe r11u123 t07 and sv-tests tnoc, the
known noise), content moved 84: 69 ONLY_SWEEP (the 69 new cases) and 15
NOT_EQUAL: the 13 conversion rows and two open rows, both closer to golden
with no object golden or the base lacks:

| open row | keys g-only / ours-only, control -> gate | NEW | golden's first difference left |
|---|---|---|---|
| surelog Verilator/t_interface_array_nocolon.v default | 21/18 -> 6/0 | 0 | the module_array `foo1` (and `sub1`) port `x` with the constant of `.x(1'b1)` (a literal on an array: residue) |
| surelog Verilator/t_param_no_parentheses.v default | 0/53 -> 0/0 | 0 | a param_assign constant `-1` (`m1 #PAR m1()`: golden does not apply a bare identifier value) |

No uhdm2rtlil row moved bytes while staying not equal (all six movers
converted): no downstream verdict can move elsewhere.

## Landing check (master, land-change 1a)

The verified patch applied on the head (the verifier's base: no merge),
the landing binary against the head's binary, both views, golden Surelog
v2.3.

Held-out cells of the master (`landing/z01` to `z04`, written without the
pass's cases open):

- `z01` (an instance array `leaf u [2:0] (.a, .b, .y(y))`: two implicit
  connections, one a vector, and a named one): not equal on the head,
  STRICT_EQUAL in both views.
- `z02` (`leaf u [0:1] (.q(q), .*)`: a wildcard after a named connection,
  an ascending range): not equal on the head, STRICT_EQUAL in both views.
- `z03` (`a #4 u(x, y)` in a module `b` beside a second real top `c`): not
  equal on the head (three tops and the design named after `a`),
  STRICT_EQUAL in both views (two tops).
- `z04` (an instance array of a module with an interface port, connected
  in order to an interface array `(w, e)`): STRICT_EQUAL before and after,
  the same bytes.

No held-out cell has an object key golden lacks.

The landing cells of the earlier passes (274): 272 give the head's bytes
in the definition view and 270 in the elaborated view. The others:
v11u830 `z02` moves toward golden in both views (two keys only ours had
are gone, none new); Surelog dies on v11u771 `z02` and v11u793 `z03` in
the elaborated view (as on every landing), and v11u844 `z04` gives no
database on either binary.

The pass's own cells (92): the 69 gated cases are STRICT_EQUAL in both
views (15 were on the head), and two evidence cells more. By object keys
128 cell-views are nearer, 54 the same and 2 further: `cases/B/b14` of
the verifier's evidence in both views, flagged. Its source is
`a #4 u1 (...), u2 (...)`: golden elaborates both instances under `b`,
and neither binary writes `u2`. The head wrote `a` as a second top, and
the objects of that wrong top carried the keys of golden's `u2` (a key
holds the object's kind, name, place and its parent's kind and name, not
the instance above). The landing binary writes one top, as golden does,
and the keys of `u2` are now counted as missing: 18 to 39 keys only
golden has, 12 to 0 keys only ours has, and the dump's difference to
golden falls from 434 lines to 244. It is the verifier's residue "the
second instance of one primitive-form list", named, not a new one.
`cases/B/b27` is flagged for five keys neither golden nor the head has:
the design and its top module are named `work@top` where the head named
them `work@a` and golden `work@m` (golden elaborates the uninstantiated
default-less module as a top: the verifier's residue, the same on the
twin `b26`). No run died.

### The landing gate

The gate on the landing binary, all five stages, exit 0:

    probe       regressions=0 conversions=0 changes=0 only-fresh=69 only-committed=0
    evidence    runs=144185 deaths=4 (the four listed, inside slang)
    surelog     regressions=0 conversions=7 changes=0 only-fresh=0 only-committed=0
    uhdm2rtlil  regressions=0 conversions=6 changes=0 only-fresh=0 only-committed=0
    downstream  regressions=0
    svtests     regressions=0 conversions=0 changes=0

The 13 conversions are the verifier's: PoundParam,
ParamOverrideNoParensPorts and ivltests/z2.v of Icarus in both modes,
t_interface_array_nocolon_bad.v of Verilator in the default mode, and of
uhdm2rtlil slang_issues/issue_565, slang_issues/issue_868 and
param_override_no_parens_ports in both modes. The 69 fresh probe cases
(26 of the implementer, 43 of the verifier) are all EQUAL. Downstream,
the three uhdm2rtlil tests go from EQUIVALENT to IDENTICAL. Content
scan against the control sweep of the head: 84 databases moved, the 69
new cases, the 13 conversions and two open rows that move toward golden
(t_interface_array_nocolon.v and t_param_no_parentheses.v of
Verilator): the verifier's scan.
