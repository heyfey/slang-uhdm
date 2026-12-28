# Pass 851, verifier (v11u851repro)

Base: the scratch commit 2e2a030103 (the pushed head 14f671f402 plus pass 847
as verified the second time). The implementer's patch was moved onto it by the
master (`git apply -3`, no conflict). Binaries: `pristine` (the base's
sources), `rebased` (base plus the implementer's patch), `verified` (base plus
the implementer's patch plus this README's fix and the two refactors below).
Direction everywhere: LHS, `<`, `-`, golden = Surelog v2.3; RHS, `>`, `+` =
ours. Equality: uhdm-cmp, then the strict comparator, collection on. Every
cell is run in both views (default and `-elabuhdm` / `--elabuhdm`) with the
cell runner; object keys by `idlist23` (kind, name, line:col, parent kind and
name; the parent name of the def-view module, `work@top` in golden and empty
in ours on every cell of the base too, is not counted).

## Verdicts

| law | verdict |
|---|---|
| § assertKeywordUnsupported851 | ACCEPT. Held-out grid H (every assertion expression kind slang has, in four positions) and K (where the keyword stands: a sequence declaration, an included file, a macro, a second line, an interface, a package, a generate-for, two instances, a CRLF file with a tab, a procedural assertion, two keywords on one line, nested `if`, `not`, a formal): no death, no object golden lacks in any cell. The line-text rule was written twice (a verbatim copy of sysCallTypeArgLineText825v's lambda): now one helper, `srlgCompiledLineText` (src/EmitHelpers.h), called by both. |
| § seqMatchRepDropped851 | ACCEPT-WITH-FIX. Golden drops the repetition with the match list ONLY when the parenthesized operand is a boolean expression or a sequence instance (`(a, v = x)[*2]`, `(a && b, ...)`, `(s, ...)`, `($rose(a), ...)`): 21 cells convert there. For a sequence OPERATION under the parenthesis (`(a ##1 b)[*2]`, `(a ##1 b, v = x)[+]`, the master's t5 t6 t7, the implementer's own abstention K/k09) the law wrote the sequence alone where golden writes an operation over it: the death became a database without golden's operation (by place golden-only 2, ours-only 2 per cell, t5 t6 t7 CMP_FAIL). Fixed by § seqParenOperation851v (below), which takes those cells first; the law now reaches only the boolean operand (its two clause lines are rewritten with golden pairs; its old pair k05/k07 was not a boundary: golden writes the same on both sides). |
| § sysCallArgNotValued851 | ACCEPT. Held-out grid S: 18 system functions x 3 parameter forms, 12 positions. The law converts every cell where golden keeps the located typespec (9 functions outside the reduce set, ranged untyped and typed parameter: 18 cells, plus `$signed($countones(P))` and a child instantiated twice); every function of the reduce set reads pn=SAME. The reduce set was written twice (837's `exprEvalUnreducible837` and this law's literal list): now one helper, `exprEvalReducesSysCall` (src/EmitHelpers.h), called by both. |
| § ppDefineInExpansion851 | ACCEPT. Held-out grid D (12 forms Surelog takes): 7 convert, 3 equal on both binaries, 2 move toward golden (d03 two defines in one macro: the cont_assign's start line, another mechanism; d09 a use in a localparam: the instance's folded constant spans the parentheses in golden, ours writes exactly what the base writes for the same define written in the file, d09b). The forms Surelog does NOT take: a `define on the SAME line as the macro that writes it (the master's y04 `define MK(n, v) `define n``_W v` and y06 `define TWO `define INNER 3`): Surelog reads the inner body up to the end of the expansion and reports `Syntax error: unexpected ';'` at `8<EOF>;` (SURELOG_FAIL), so they are out of the claim. |

## The verifier's law

§ seqParenOperation851v (`R11V851_SEQPARENOP_OFF`; `R11V851_OFF` drops it,
`R11U851_OFF` drops it with the pass; src/ModuleEmit.cpp, the
SequenceWithMatch arm of `emitAssertionExpr`, before seqMatchItemsDropped404
and § seqMatchRepDropped851). A parenthesized sequence `( seq [, items] )
[rep]` whose operand is a sequence operation (anything but a boolean
expression or a sequence instance: slang's `Simple` without a repetition) is
an operation over the parenthesis's span (Surelog's paSequence_expr arm,
CompileExpression.cpp: the operator type of the first node after the
sequence, then the compile of that node's sibling). Golden's table (grids R,
Q, W; every cell def view STRICT_EQUAL on the verified binary):

| form | no match list | one match item | two match items |
|---|---|---|---|
| no repetition | (slang: the sequence itself) | operation, no type: [seq, unsupported_expr `STRING:` unlocated] | operation, no type: [seq, unsupported_expr at the second item, the line] |
| `[*n]` | vpiConsecutiveRepeatOp 60: [seq, unsupported_expr `STRING:` unlocated] | no type: [seq, constant n (UINT, 64, ct 9, unparented, at the n)] | no type: [seq, unsupported_expr at the second item] |
| `[*m:n]`, `[*m:$]` | 60: [seq, empty unsupported_expr] | no type: [seq, range m:n (unparented, unparented bounds, `$` = STRING:$ size 1 ct 10)] | as above |
| `[*]`, `[+]` | 60: [seq, empty unsupported_expr] | no type: [seq, unsupported_expr at the `[*]`/`[+]`, the line] | as above |
| `[=n]`, `[->n]` | slang rejects (16.9.2: only a boolean takes them) | slang rejects | slang rejects |

Operand forms (golden, the same `[*2]` and one match item): drop to the
operand (§ seqMatchRepDropped851 and, without a repetition,
seqMatchItemsDropped404) for `a`, `a && b`, `!a`, `s`, `$rose(a)`, `a == b`;
the operation above for `a[*2]`, `a ##1 b`, `##1 a`, `a or b`, `a and b`,
`a intersect b`, `(a ##1 b)`, `a ##1 b ##1 c`, `a throughout (b ##1 c)`,
`first_match(a ##1 b)`, `a[->1]`, `a within b`, a nested `((a, v = x))`,
`s ##1 c`. A plain repetition of a name, a parenthesized name or a sequence
instance (`a[*2]`, `(a)[*2]`, `s[*2]`) is the Simple arm's and is not
touched (pn=SAME; `s[*2]` is CMP_FAIL on both binaries: ours writes
`property_inst` where golden writes a `ref_obj`, the base's residue).

Clauses: tools/probe/v11u851repro/CLAUSES (eight boundaries, each a minimal
pair; one abstention: a property in a generate block, W/w08, where the base
lists no property at all).

Coverage: the law fires in 95 def-view cells (R 18, Q 48, W 11, H 11, K 2,
N 1, the master's t5 t6 t7 and y02); golden writes the operation in every
one of them and the verified binary writes it in all 95: 90 are
STRICT_EQUAL, the other five are residues of other mechanisms at the same
place (K/k09 and N/n13: a property's local `logic x`, residue 1; H/a_87,
f_87, n_87: Surelog's precedence, residue 6). The implementer's binary
writes the operation in none of those it was run on (R, Q, W and the
master's cells): it writes the sequence alone, where the base died.

## The deaths

Census (every dut.sv / dut.v under this tree's tools/probe and the pass's
case directories under tests/probe, both views, database to `/dev/null`,
exit status and first message of each run): see "Census" below.

Deaths in this verifier's own grids (482 cells with the master's 15, both
views, exit status of each binary): the base exits 5 (`vector::_M_range_check`,
no database) in 113 cells per view and 4 (an unsupported construct noted,
database written) in 28; the implementer's binary and the verified binary
exit 0 in 449 and 3 in 33 per view, and never 4, 5 or by a signal. The 33
are rejections by slang, the same on all three binaries (`[=n]` or `[->n]`
on a sequence, `[*]` at the end of a consequent, a match item on a
non-local, `first_match(..)[*2]`, `a ##1 strong(b)`); 12 of them also read
SURELOG_FAIL, as do the master's y04 and y06 (exit 0 on every binary).

Every source that died on the base, read against golden now (def view /
elab view; by place golden-only / ours-only):

| cells | verified | by place |
|---|---|---|
| the master's t4 t5 t6 t7 | STRICT_EQUAL / STRICT_EQUAL (t7 elab: STRICT_NOTEQUAL fullname, a property's local variable, the base's residue on every twin) | 0/0 |
| the master's y01 | CMP_FAIL 39 / 74 lines | 6/1 def: `disable iff (rst)` in a property declaration (the twin t2 without first_match reads the same on the base: not this pass's) |
| the master's y02 | STRICT_EQUAL / STRICT_NOTEQUAL fullname | 2/2: the parent of a plain repetition's operand (`b[->2]`, `c[=1]`): ours the property_spec, golden the enclosing operation; the base writes the same parent on every `p |-> a[*2]` (R/c_n_r2, STRICT_EQUAL by verdict) |
| grid R, Q, W cells (98) | STRICT_EQUAL def; elab STRICT_NOTEQUAL fullname (the property's local `int v`, the base's residue) | 0/0 except Q i04 and i15 (`a[*2]`, `a[->1]` under the parenthesis): 1/1, the same repetition-operand parent as y02 |
| grid H, K first_match / strong / weak / if / case cells | STRICT_EQUAL, both views | 0/0; K/k08 (two instances) 0/3: three unreached logic_typespec, the base writes them on the twin without the keyword (k08b) |

Objects the pass writes that golden lacks or holds otherwise, by place:
0 in every cell except the named residues above (y01 disable iff; the
repetition-operand parent of y02 and Q i04/i15; H a/f/n_87, where Surelog
reads `X or Y |-> c` as `X or (Y |-> c)`, the base's tree shape, the added
key is the operation golden also writes; K/k08 as on the base twin). Cells
right before and wrong after: 0 (of 480, both views).

## Is the rule written twice? (item h)

`emitAssertionExpr` has 25 callers; every one tests the result (`if (auto*
e = emitAssertionExpr(...))`) and skips a null, so no null reaches an
operand list, but the list is then one operand short, and UHDM's lint at save
(`DetectSequenceInst::enterOperation`, `Operands()->at(1)` of every `|->` /
`|=>`) throws. The guarantee "every kind returns an object" is stated
nowhere: it is per kind inside the function. What still returns null after
the pass: the default arm for a kind with no keyword found (none in the grid),
`Binary` / `Unary` with an unmapped operator (every operator of slang's
BinaryAssertionOperator and UnaryAssertionOperator is mapped), the Simple arm
when emitExpr gives nothing. The grid H gives every kind slang has
(`accept_on`, `reject_on`, `sync_accept_on`, `sync_reject_on`,
`s_eventually`, `eventually [m:n]`, `s_eventually [m:n]`, `always`,
`always [m:n]`, `s_always [m:n]`, `nexttime`, `s_nexttime`, `nexttime [n]`,
`until`, `s_until`, `until_with`, `s_until_with`, `implies`, `iff`, `#-#`,
`#=#`, `not`, property `or` / `and`, sequence `or` / `and`, `intersect`,
`within`, `throughout`, a clocking event inside, `first_match` with match
items, `strong`, `weak`, `if`, `if`-`else`, `case`, a parenthesized match,
a sequence instance with arguments, a property instance, a nested
implication, `##[1:$]`, `##[*]`, `##[+]`, `[*0:$]`, `$rose`, `.triggered`,
`s[*2]`) as the whole property and as a consequent, and every sequence kind
as an antecedent of `|->`, `|=>` and `#-#`: 183 cells, both views. No run
of the verified binary dies. Kinds that are CMP_FAIL on both binaries with
pn=SAME (`s_eventually`, `eventually`, `always [m:n]`, `nexttime`,
`until_with`, `implies`, `iff`, `##[1:$]`, `##[+]`, sequence `or` / `and`
in an antecedent, `s2(a)`, `s[*2]`): not the pass's, the base writes them.

`disable iff` with first_match (K/k16, the master's t1): pn=SAME on both
binaries (another arm), no death.

## Golden table for an assertion keyword (kind by place)

`first_match`, `strong`, `weak`, property `if` / `case`: one unsupported_expr
at the keyword token, value `STRING:<line of the keyword in the compiled
file>`, parent the expression's parent, in every place of grids H and K: the
whole property (parent property_spec), an implication's either side, a
concatenation operand, under `not`, under `if`, a sequence declaration body
(parent sequence_decl), behind a macro (the expansion site's line), in an
included file (the including file's line of that number, K/k02), a CRLF line
(no `\r`, K/k12), a procedural assertion. Not reached: a property inside a
generate block (the base lists no property_decl there; F/f26, K/k07), a
property in an interface (K/k05, pn=SAME: the base writes none).

## Golden table for a system call in a parameter read (grid S, item d)

| function | golden keeps the parameter's located typespec | the law |
|---|---|---|
| `$countones $onehot $onehot0 $isunknown $countbits $isunbounded $dimensions $increment`, `$rtoi($itor(P))` | yes (ranged untyped and typed parameter; an int localparam is equal on both) | converts 18 of 18 |
| `$bits $size $high $low $left $right $clog2 $signed $unsigned` | no (the bare loc-less typespec) | pn=SAME |

The master's y03 (item d): golden keeps `sys_func_call ($countones)` /
`($onehot)` / the `$isunknown(M) ? 1 : W` operation / `$clog2(W) +
$countones(M)` unfolded in the elaborated param_assign, the argument being
the parameter's VALUE (`8'h3C`), where ours writes the folded constant;
`$bits(M) + W` is folded by golden too. That is the same reduce set read at
another place (the call is not reduced, so it stays a call), the neighbour
of caSysCallUnreducedShares837 (whole right side of a continuous
assignment), not of this law (which reads which names retype the
parameter). The same in S/x05 `$countones(P) & Q`: golden keeps the
operation, ours folds. Residue, not reached by any law of the pass; y03
by place 22/13 -> 22/9 (no object added).

## Item b: is a Surelog run with ERR:UH0700 a golden?

Surelog prints `[ERR:UH0700] Unsupported expression "<> ".` and
`[ERROR] : 1`, exits 4 and writes the database (measured on the master's
t5 under the memory and time caps). scripts/verify_golden.py takes the database Surelog wrote as the
golden whatever Surelog's exit status and error count (`uhdms = find_uhdm(work)`;
only a run that wrote none is SURELOG_FAIL or NO_UHDM). scripts/check_probe.py
does the same (`got = glob(... '*.uhdm')`; only "surelog wrote no database"
fails). The cell runner (run2.sh) the same. The two harnesses agree: such a
run is a golden. Not changed here.

## Item i: the three rows left

- issue_1782: minimal source (tools/probe/r11u851repro/cases/P/p01):

      module sub #(parameter int D = '{4,4}) (output logic [3:0] o);
        assign o = D[3:0];
      endmodule
      module top (output logic [3:0] o);
        sub #(.D(3)) u (.o(o));
      endmodule

  slang accepts it (the default is not used); with the default used
  (`sub u (.o(o));`) slang reports `error: assignment pattern for 'int'
  requires 32 elements but 2 were provided` (IEEE 1800-2017 10.9.1: a
  positional pattern for an integral type has one item per bit). Surelog
  exits 0 with no error and keeps the pattern as an operation (type 75) in
  the uninstantiated definition's param_assign. The source is ill-formed
  where its default is elaborated; slang binds no initializer for the
  overridden default, so the exporter has no expression there (the syntax is
  there: an export from syntax would be a pass of ours, not a fault of
  slang). The row is an open row; it enters the list of failing tests only
  on the user's word.
- issue_329 (M/m03, a pasted actual's column) and
  unpacked-structures-members-default-value (S, a member default folded):
  unchanged, the implementer's residues.
- U/u02: golden `1'b72` (BIN:72, size 1) for `val0[0]` of `4'b000x`: a
  Surelog wrong value (72 = 'x' - '0'; IEEE 1800-2017 11.5.1: the bit is x).
  No law writes it. Recorded with the campaign's uncommitted bug records.

## Switch-off identity

On 584 cells (this grid, the implementer's cases, the master's cells), both
views: with `R11U851_OFF=1` the verified binary writes the base's bytes in
every cell (828 runs byte-identical, 340 where both write no database with
the same exit status: the base's deaths and slang's rejections);
with `R11V851_OFF=1` it writes the implementer's bytes (1102 byte-identical,
66 both no database: slang's rejections). The two refactors (one reduce-set
helper, one line-text helper) change no byte: 649 cells (with pass 825's
cases) both views identical before and after them.

## Residues

1. A property's local `logic x` (the implementer's F/f13, f14, K/k05, k07,
   k09): golden lists the variable and an unreached assignment, ours not;
   the base on the twin without repetition (k07) the same.
2. Elab view: the fullname of a property's local `int v` (every R, Q, W
   cell with a match item): golden `work@top.p.v`, ours `v`; the base the
   same on every twin.
3. The parent of a plain repetition's operand (`a[*2]` and the like):
   golden the enclosing operation, ours the property_spec (the Simple arm's
   rule); the gate's verdict does not read parents; the base writes it on
   every `p |-> a[*2]`.
4. `disable iff` in a property declaration (y01, t1, t2, K/k16).
5. A property in a generate block or an interface (W/w08, K/k05, K/k07,
   F/f26): the base lists none.
6. `X or Y |-> c` read by Surelog as `X or (Y |-> c)` (H/*_87, H/*_61):
   Surelog's precedence (16.12: `|->` binds weakest), the base's shape.
7. A system call outside the reduce set kept unfolded by golden (y03,
   S/x01-x07, x12): the neighbour of caSysCallUnreducedShares837.
8. D/d03 (two defines in one macro: the first assign's start line) and D/d09
   (the instance's folded constant from a parenthesized macro body: as for a
   file define, d09b).
9. `s[*2]` and `s2(a)`: `property_inst` where golden writes a ref_obj /
   func_call (the base's).

## Surelog bugs

- `1'b72` for a bit-select of an x digit (U/u02; 11.5.1), record above.
- `X or Y |-> c` parsed as `X or (Y |-> c)` (16.12 Table 16-3: the
  implication operators have the lowest precedence of the property
  operators): minimal source H/a_87_cm_in_or and H/a_61_sor; golden's
  top operation is the `or` (type 27) with the implication under its second
  operand.
- A `define written on the same line as the macro that writes it (y04,
  y06): `Syntax error: unexpected ';'` at `3<EOF>;` (IEEE 1800-2017 22.5.1
  lets a macro text hold a directive; the body of the inner define ends at
  the end of the expanded line): Surelog rejects a source slang reads, out
  of the claim.

## The gate

Prediction (written before the gate; baselines are the pushed head's, which
lack pass 847):

- probe: conversions 8 (pass 847's seven: r11u209repro LV/l14,
  r11u284repro A/b05_func_local, r11v140repro mdi/m03_typedef_decl,
  v11u137repro brk/a14_pkg_var_and_typedef, v11u243repro D/d05_crosspkg,
  v11u301repro VI/vi07_typedef_lhs, v11u589repro DV/h29_pkg_type; this
  pass's r11u143verify cases/p139_ca/ca15_countones_param), changes 3 (pass
  847's r10sd5repro v6_no_import_control, r11v67repro grid/w9b,
  v11u243repro X/x01_qualint), fresh cases 182 (pass 847) + 43
  (r11u851repro) + 154 (v11u851repro), regressions 0. (A byte comparison
  of the base and the verified binary over the 2476 probe cases that hold a
  repetition after a parenthesis, an assertion keyword, a match item, one of
  the nine system functions or a continued `define, def view,
  `--single-unit`: one case moved, ca15.)
- surelog: no mover.
- uhdm2rtlil: conversions 12: pass 847's 8 (slang_issues issue_1283 and
  issue_1725, yosys_issues issue_5533 h0 and h1, both modes) and this
  pass's 4 (sv_tests isunknown_function and preproc_test_8, both modes).
- svtests: no mover.

Gate (`tests/sweep.sh --corpus "probe surelog uhdm2rtlil svtests"`, the
verified binary frozen): exit 0.

    probe       regressions=0 conversions=8 changes=3 only-fresh=378 only-committed=0
    surelog     regressions=0 conversions=0 changes=0 only-fresh=0 only-committed=0
    uhdm2rtlil  regressions=0 conversions=12 changes=0 only-fresh=0 only-committed=0
    svtests     regressions=0 conversions=0 changes=0

Every mover is the one predicted: the probe conversions and changes named
above, the twelve uhdm2rtlil conversions named above (8 of pass 847, 4 of
this pass). Fresh cases 378: 182 of pass 847, 43 of r11u851repro, 153 of
v11u851repro (the prediction said 154: one case fewer was moved), every one
EQUAL.

Census (33000 sources, 66000 runs, the verified binary; the base's census
over the same tree without this pass's cases for the comparison): exit 0
64702, 3 1064, 4 230, 5 2, signal 11 2. Against the base, source by source:
8 runs that died (exit 5, `vector::_M_range_check` at the lint of an
implication: v11u113repro f4/r06_nested_rep, v11u404repro VS/vs04,
v11u847repro D/w12_fm and D/w45_fmseq, both views) exit 0 now and read
STRICT_EQUAL against golden in both views but vs04's elab view
(STRICT_NOTEQUAL fullname, residue 2), by place 0/0; 6 runs that exited 4
(v11u420repro VS/vs06, vs32, v11u847repro D/w46_fmone, both views) exit 0;
no run changes otherwise. The deaths left are not this pass's and read the
same on the base: r11u592repro CA/c13_real_unbased (exit 5, `std::get:
wrong index for variant`, both views), v11u840repro K/l2_let_litcast and
K/y07_let_bits (signal 11, elab view), v11u511repro slfail/CQ/cq04_param
(exit 3 with the exporter's `std::get` message, both views).

Content scan (scripts/content_scan.sh, this gate's databases against the
control sweep of the pushed head 14f671f402, which lacks pass 847; run by
the master): content moved in 404 pairs: 378 fresh cases, 2 RAW_STRICT_EQUAL
(r11u123canon arms/t07_nested_struct_dag16, sv-tests tnoc: other bytes,
strict-equal content), 20 NOT_EQUAL and 6 STRICT_NOTEQUAL. Of the 26: the
gate's 11 probe movers and 12 uhdm2rtlil conversions (the uhdm2rtlil rows
read not equal to the control's bytes because they moved toward golden:
EQUAL in the gate), and three rows whose gate status does not move:
r11u119repro g1/a22_intalias_init (STRICT_NOTEQUAL endline), v11u243repro
C/c07_qual (STRICT_NOTEQUAL line), surelog Verilator/t_package.v default
(CMP_NOTEQUAL). Those three and t07 give the base's bytes on the verified
binary (byte comparison): they are pass 847's movers, none of this pass's.

## Landing check (master, land-change 1a)

The verified patch applied on the head above passes 846 and 843 of
the same landing: the merge was clean, and the pass's four directories
are the verifier's. The tree's build is the landing binary. Base binary:
the build of the head with passes 846 and 843.

- 233 held-out cells of earlier landings (231 with a golden in the
  elaborated view): every one keeps the base's bytes in both views, and
  so do the landing cells of the five landings before this one.
- The master's cells (`landing/z01` to `z04`, written before the
  implementer's report was read). On z01 (`first_match` in a sequence
  and in a property under `disable iff`) and z02 (repetitions of
  parenthesised sequences with match items) the base's export ends
  with an exception. z02 is STRICT_EQUAL now in the definition view
  and differs in a full name in the elaborated one (a property's
  local variable). z01 writes a database with 6 golden-only objects
  and 1 ours-only by place (11 and 2 elaborated): the `disable iff`
  difference the base has on every such property. z03 (system calls
  over parameters) moves 181 -> 168 differing dump lines (189 -> 176)
  with the same objects by place, z04 keeps the base's bytes.
- The pass's own 570 cells, in both views and again as one compilation
  unit. Of the 196 gate cases, in the definition view the base's
  export ends with an exception on 109 that are STRICT_EQUAL now, 33
  go from a structural difference to STRICT_EQUAL, 47 from a strict
  one, 7 keep their bytes. In the elaborated view 86 are STRICT_EQUAL
  and 110 differ in a full name only (the property's local variable:
  the gate reads the definition view).
- Of the residue cells the base's export ends with an exception on 22
  in the definition view: 17 are STRICT_EQUAL now, 5 write a database
  that is not equal. 21 cells write no database on either binary: slang
  rejects their sources with its own diagnostic (`[=n]` and `[->n]` on
  a sequence, a match item inline).
- Six residue cells have more differing dump lines than on the base and
  more objects without a partner by place: H/a_86, f_86, n_86
  (`first_match(a ##1 b) and (b ##1 c) |-> c`) and H/a_87, f_87, n_87
  (`(a ##1 b, v = x) or (b ##1 c) |-> c`). Golden reads these as
  `X and (Y |-> c)` and `X or (Y |-> c)`, against 16.12 (the
  implication binds weakest): the exporter writes the standard's
  tree, so no object under it shares golden's chain of parents. By
  kind, name and span without the parents the pass moves all six
  toward golden: golden-only 5 -> 4 and 8 -> 6 in the definition view
  (8 -> 6 and 12 -> 8 elaborated), ours-only unchanged. What the pass
  adds there is golden's `unsupported_expr` at the keyword and
  golden's operation over the parenthesis.
- D/d09_use_in_param (a `define written by a macro, used in a
  localparam): 20 -> 4 differing dump lines. The instance's constant
  moves from 5:22 to 5:23, where the definition's stands and where
  the file define of D/d09b puts it on both binaries. Golden's
  instance constant spans the parentheses (5:22 to 5:25).
- Every `dut.sv` under `tools/probe` on the landing binary, in both
  views (66,160 runs): no run ends by a signal. Two runs end by an
  exception of the export, both on r11u592repro CA/c13_real_unbased
  (`real a; assign a = '1;`, the base's, task 853), and two inside
  slang's own compilation (a packed tagged union read by `matches`).
  The eight runs on sequences that ended by an exception on the head
  exit 0.

### The landing gate

One gate for this pass and passes 846 and 843 below it, on the landing
binary of the three, all five stages, exit 0:

    probe       regressions=0 conversions=9 changes=2 only-fresh=392 only-committed=0
    surelog     regressions=0 conversions=61 changes=0 only-fresh=0 only-committed=0
    uhdm2rtlil  regressions=0 conversions=8 changes=0 only-fresh=0 only-committed=0
    downstream  regressions=0
    svtests     regressions=0 conversions=0 changes=0

This pass's part: 1 probe conversion (r11u143verify
p139_ca/ca15_countones_param), 196 of the fresh probe cases and 4 of
the uhdm2rtlil conversions (sv_tests isunknown_function and
preproc_test_8, both modes). The other movers are the two passes'
below. Content scan against the control sweep of the head: beside the
fresh cases, 5 rows of this pass moved content, the ones the verifier's
scan named (the probe mover and the two converted tests in both modes),
each read against its golden in "The gate". One probe case differs in
bytes and reads equal field by field, and eight sv-tests rows differ by
path only, as in every scan. No row reads SLANG_CRASH.
