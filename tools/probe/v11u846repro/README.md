# Pass 846, verifier (v11u846repro)

Verdict: ACCEPT-WITH-FIX.  Seven laws of the implementer (tools/probe/r11u846repro)
on the pushed head 85795e2661 (pass 846 moved onto it by the master, merge clean),
pins slang v12.3, Surelog and UHDM v2.3, uhdm2rtlil v0.71.5.  Five fixes of the
verifier, each switched (`R11V846_OFF` drops all five):

| fix | switch | site |
|---|---|---|
| § letCallLocatedByActual846v | R11V846_LETCALLMATCH_OFF | src/ExprEmit.cpp, the located-call search of emitLetInlined (argRangesOf) |
| § letActualFromCall846v | R11V846_LETACTUALBIND_OFF | src/ExprEmit.cpp, the formal loop of emitLetInlined |
| § letFormalBodyActual846v | R11V846_FORMALBODY_OFF | src/ExprEmit.cpp, the formal loop and the shared-body return of emitLetInlined; src/law/LawState.h letSelfActual846v |
| § letGenCallNotCloned846v | R11V846_GENNOCLONE_OFF | src/ExprEmit.cpp, emitLetInlined before the clone of § letCallClonesBody514 |
| § letCastPkgInstance846v | R11V846_LETCASTPKG_OFF | src/ExprEmit.cpp, the § letCastNameUnsupported846 block |

The first delivery held a sixth, letCloneScopeOwnBody846v (a clone that was
the let_decl's own body was not renamed).  It guarded the symptom of the
cause § letFormalBodyActual846v removes, fires on no cell after it (traced
over every cell of the verifier's lists) and is withdrawn; see "Back from the
landing check" at the end.

No independent second verifier ran on the verifier's fixes.

## The crash (master's item a)

Deaths of our binary and aborts of `uhdm-dump`, base against the verified binary,
both views:

| grid | cells x views | base: dies (139) | base: exit 4 | verified: dies | verified: exit 4 | verified: dump aborts |
|---|---|---|---|---|---|---|
| implementer's let grid (LG, 1300 cells) | 2600 | 144 | 438 | 0 | 0 | 0 |
| verifier's attack grid (AB 240 + AS 45 cells) | 570 | 87 | 151 | 0 | 4 | 0 |
| verifier's cases and residues (17: M, D, K, R) | 34 | 9 | 15 | 0 | 0 | 0 |
| pass cases + residues + master's y01-y04 (48) | 96 | 9 | 29 | 0 | 0 | 0 |
| neighbours: every probe case with a `let` (268) | 536 | 2 | 4 | 0 | 0 | 0 |

The four exits 4 left are two cells Surelog compiles: AS s08_innerexpr
(`let u(z) = 8'(z); let w(x) = u(x + 1);`, the base DIED in the elaborated view)
and AS s08b_innercast (`let w(x) = u(8'(x));`, the base exits 4 too): a let
called in a let's body with an argument that is not a bare formal; the nested
arm of § letFormalReadByName846 abstains and slang's dropped call stays
`expression kind: Invalid`.  No comparator died on any cell.  18 cells of the
attack grid are slang rejects (exit 3 on both binaries: a select of a let call,
a size cast of a real).

The cause: a let body whose formal read is written in parentheses (every cast,
`8'(x)`) was written as an operation WITHOUT its operand: slang binds the
formal of the default instance (makeDefault) as badExpr(nullptr) and stamps the
parenthesized syntax over it, the base's Invalid arm read a name only from a
bare identifier or a range, and UHDM's ElaboratorListener (listenLet_decl,
reduceExpr) dereferenced the missing operand: signal 11 in the elaborated view,
exit 4 in the definition view.  The fix is at that cause: § letFormalReadByName846
names the read by the written identifier (letFormalIdent846, parentheses
stripped).  Measured: with R11U846_LETFORMAL_OFF set ALONE the 144 cells of the
grid die again; with any other one of the five let switches set alone none
dies; with all five set the same 144 die (the base's).

## Switch-off identity

| run | cells x views | identical to | result |
|---|---|---|---|
| R11U846_OFF=1 R11V846_OFF=1 | LG 2600, attack 570, verifier's cases 34, pass cases 96 | base (pristine.bin) | all identical, exit statuses equal (deaths included) |
| R11V846_OFF=1 | LG 2600, attack 570 | the implementer's binary (rebased.bin) | all identical |
| R11U846_OFF=1 (rebased.bin) | LG 2600 | base | all identical |

## Generality of the let laws (master's item d)

The implementer's grid fixes ONE call per statement, the call as the whole
right side of a module's continuous assignment, process assignment, port
connection or parameter value; its golden cells are mod_ca, mod_pr, mod_po,
gen_ca, gen_pr, gen_po (function, parameter and package uses: Surelog errors).
Equal golden cells per place (each view the same):

| place | golden cells | base equal | implementer equal | verified equal |
|---|---|---|---|---|
| mod_ca | 95 | 23 | 90 | 90 |
| mod_pr | 70 | 0 | 70 | 70 |
| mod_po (port actual) | 95 | 0 | 0 | 0 |
| gen_ca / gen_pr / gen_po (let in a generate block) | 260 | 0 | 0 | 0 |
| total | 520 | 23 | 160 | 160 |

The 360 not equal: 95 port cells (golden declares an implicit `logic_net` named
by the let at the call, the Surelog bug below, and the base's port default fold),
260 generate cells (golden keeps a `func_call` and expands nothing: residue l18),
5 mod_ca cells (n_bits v1 v2 v4: golden folds `$bits` unlocated at 8 bits on a
fresh cell; n_neg v2d and n_tern v2d: a defaulted formal under `-` and `?:`).

The verifier's held-out grid varies what the implementer's fixed: two calls in
one expression (`w(b) + w(c)`), an expression actual (`w(b + c)`), a named
actual, a select actual, a call under a cast in a process (`8'(w(b))`), a let
declared in a process block, a net declaration assignment, a function's return,
a generate-if and a generate-for block, an interface, and 20 body forms
(`(P)'(x)`, `(P+0)'(x)`, `4'(x)`, casts of concatenations, of casts, of sums,
of a conditional, of a replication, of a system call, sign casts of selects,
`((x))`, ...), plus 45 single cells (typed formals, defaults reading a
parameter or another formal, two formals swapped by name, too few actuals,
chains of three lets, two inner calls, inner calls with expression or cast
arguments, a let without formals, a formal shadowing a net, a let in a range,
a generate condition, a parameter value, a port, package lets uncalled, called
`pk::w`, imported, a let in a function body, in an initial, in a program, in an
assertion, a module instantiated twice and with two parameter sets).

| grid | golden cell-views | base equal | implementer equal | verified equal | right before, wrong after |
|---|---|---|---|---|---|
| attack AB+AS | 498 | 12 | 154 | 229 | 0 |
| K (imported package lets) | 10 | 0 | 0 | 0 (8 judge-equal) | 0 |
| neighbours (268 let cases) | 536 | (baseline) | not run | 36 moved against the base, all toward golden | 0 |

Where the implementer's laws did not reach (the verifier's fixes take the
first two):
- the call is not singled out by the parent's span (two calls in one
  expression, a call in a function's return, a net declaration's assignment):
  the actual took the FORMAL's span (`ref_obj b` at 4:20 where golden has 5:16).
  The base writes the same at a body without parentheses (AB cadd_cab,
  csys_cab: base STRICT_NOTEQUAL at that field); § letCallLocatedByActual846v.
- a formal read only as another let's argument inside an operation
  (`let f(y) = g(y) ^ 4'd2;`): the clone kept `ref_obj y` (a reference golden
  does not write: golden `ref_obj a` at the call); § letActualFromCall846v.
- a let called under a cast in a process (`always_comb y = 8'(w(b));`, master's
  y01 `4'(sx(b))`): no 514 clone at all (residue D d05).
- a package let called through an import: not cloned (the actual keeps the
  formal's span, K k01, k05: STRICT_NOTEQUAL at the line).
- chains of three lets, an inner call with an expression argument, a let call as
  a let call's argument, two calls with the same actual (R r05).
- an interface's let_decls are not written at all (AB *_ifc: the base's, pn SAME).

## The master's cells y01 to y04 (dump lines against golden, definition / elaborated view)

| cell | base | implementer | verified | verdict (verified) |
|---|---|---|---|---|
| y01 | 184 / died | 54 / 244 | 36 / 227 | CMP_FAIL |
| y02 | 415 / 486 | 415 / 486 (base bytes) | 415 / 486 (base bytes) | CMP_FAIL |
| y03 | 28 / 130 STRICT_EQUAL | same bytes | same bytes | STRICT_EQUAL |
| y04 | 62 / 231 | base bytes | base bytes | CMP_FAIL |

y01 left: `4'(sx(b))` in the always_comb is not cloned (actual `b` at the
formal's 3:30, golden 7:25; the defaulted `n` written as the base's junk
`constant n UINT:0` where golden keeps `ref_obj n`); in `both`'s let_decl the
nested clone's `ref_obj p` is parented at the operation (golden: the let_decl).
y04: no difference is an elaboration task or a generate listing (the elaborated
dump's sys_task_call and gen_scope lines differ only in the order of the
weakly referenced listing); the differences are the class with a type
parameter without default (class_defn missing) and `(* keep *)` on the array.

## Objects the pass writes that golden lacks or holds otherwise (by place, placed.py)

Implementer's grid golden cells (verified binary): 14 cell-views, each named:
- c_sgn, c_uns v1 v2 v2d v4 mod_ca definition view (8, all STRICT_EQUAL):
  golden SHARES the definition's cont_assign with the top module_inst (its RHS
  is a `$signed` / `$unsigned` sys_func_call, UhdmWriter clones only an
  operation); ours writes a copy.  The base writes the same copy where it runs
  (c_sgn v2: base exit 0, the copy present); the comparators compare by
  structure, so a copy of an equal cell reads equal.  The share predicate of
  the top view (ModuleEmit.cpp, `containsOperation` on slang's Conversion) is
  the base's.  Not fixed.
- n_bits v2 v2d v4 mod_ca (definition view) and n_bits v2 (elaborated view): the
  same copy at a `$bits` right side, and in the elaborated view a folded
  constant located at the body (4:21, 64 bits) where golden's fold is
  unlocated, 8 bits.  The base's `$bits` fold.  Not fixed.
- c_pbit, c_psel v2d mod_po (elaborated view): one unparented folded constant
  at port `a` of `ui`: the base's port default fold of a let at a port (the base
  died there).  Port cells are residues (the Surelog bug below).
Attack grid: the same three families (sys_func_call copies: cuns, sgnsel, s25)
and the not-reached forms listed above; no object past golden that the
verifier's fixes add.  Neighbours: tests/probe v11u574 lt/l12_index moved its
actual from the formal's span to golden's 3:22 (its full name `work@dut.v.a`
is the base's, golden `work@dut.a`).

## Package lets (master's item b)

Surelog does NOT reject every package let: an uncalled package let compiles
(AS s16, STRICT_EQUAL on both binaries), a let imported by `import pk::*` or
`import pk::w` and called by its name compiles (AS s16c, K k01 to k05); only a
call written `pk::w(...)` is rejected (`[ERR:UH0748] "pk::w" names no member
of its package`, `[ERR:CP0337] Undefined user task/function "pk::w"`).  So
§ pkgLetCastWidthBind846 has a golden cell: K k05 (`import pk::w;`, width `P`
not imported): the base exits 4, the law binds the width in the package, the
database reads judge-equal (STRICT_NOTEQUAL only at the actual's line, the
package let is not cloned).  With R11U846_PKGLETWIDTH_OFF k05 exits 4.  The law
stays, with that evidence.  On the 42 `pk::w` cells (no golden) the implementer's
laws that write are letCastNameUnsupported846 and pkgLetCastWidthBind846, and
the verifier's letCastPkgInstance846v adds the package as the placeholder's
instance there (44 cell-views of the grid moved, all `pkg_` cells), the rule
golden shows on k01.

## The Surelog bug (master's item h)

Confirmed on the minimal source tools/probe/r11u846repro/cases/L/l26_sel_default_port
and on the verifier's z01 (`let w(x) = x + 1; sub ui(.a(w(b)), .o(y));`):
golden declares `logic_net work@top.w` at the call although `w` is a declared
let (golden dump of l26: `\_logic_net: (work@top.w), line:3:13, endln:3:14`,
parent `module_inst work@top`, `vpiName:w`); the same port connection with
`b + 1` written directly declares none (z02, STRICT_EQUAL on both binaries).  IEEE 1800-2017 6.10: an implicit net is declared only for an
identifier that is not declared.

## The verifier's cases

tests/probe/v11u846repro/cases/M (all STRICT_EQUAL in both views on the
verified binary; the base dies or exits 4 on m01 m02 m03 m06 m08 m09 m10 and
reads STRICT_NOTEQUAL on m04 m05): m01 two calls `w(b) + w(c)` of `4'(x)`, m02
the call in a function's return, m03 a net declaration's assignment, m04 two
calls of `8'(x + 1)`, m05 `8'($clog2(x))` in a function, m06 `P'(x)` in a
function, m07 a let called inside an operation of another let's body, m08 m09
m10 a formal left to its default with two calls, in a function, in a net
declaration.  Residues under tools/probe/v11u846repro/cases: D d04 (`w() +
w(c)`), D d05 (`8'(w(b))` in always_comb), K k01 (imported package let,
STRICT_NOTEQUAL at the actual's line), K k05 (named import, the golden cell of
§ pkgLetCastWidthBind846), R r05 (two calls with the same actual).  R r01
r02 (a body that is the formal alone) are STRICT_EQUAL after the second
delivery (see the last section).

## The two laws that are not let laws (master's item f)

Held out (verifier's cells att F, both views; base / verified):
§ genRegionAlwaysListed846: a region holding only a function (g01), only a
typedef (g02), an empty region in a module instantiated twice (g03), an empty
region beside a region with an assignment (g04): base CMP_FAIL, verified
STRICT_EQUAL (tests/probe/v11u846repro/cases/G); a region holding only a
localparam: the same bytes as the base (not equal at the localparam's size, 64
against golden's 32, the base's).  § elabTaskEveryScope846: `$info` in an
if-generate, in a for-generate, `$warning` in a program: STRICT_EQUAL on both;
a region's `$info` in a module instantiated twice (residue
tools/probe/v11u846repro/cases/F/f05): golden writes the sys_task_call under
each module_inst u1 and u2, ours under neither: 6 golden objects missing in the
base, 2 after; nothing past golden.  Right before, wrong after: 0 of 20 views.

## The rows left nearest to golden (master's item i, ground of a next pass)

- yosys_issues issue_3773 v2 (0/1): a function call's argument that is a
  constant operation (`f(2 ** 3)`, `f(2 + 3)`): golden writes NO vpiTypespec on
  the operation, ours a ref_typespec to the formal's logic_typespec; with a
  variable operand (`f(a ** 3)`) both write the same (STRICT_EQUAL).  Minimal
  pair: `assign y = f(2 + 3);` against `assign y = f(a ** 3);`.
- sv_elab_issues issue_78 v0 (1/2): a cast whose width is an untyped localparam
  (`(w)'(1'b1 << i)`, in the parameter port list or the body): golden's cast
  typespec is the int_typespec located at the localparam's declaration and its
  ref_obj is `w` without a full name; ours an integer_typespec at the use and
  the full name `work@top.w.w`.  Pair: the same cast with a literal width
  (`8'(...)`, equal in the base).
- sv_elab_issues issue_240 h0 (2/1): `gen[0].mem[addr]` on a left side: golden's
  hier_path spans the head `gen` (16:5 to 16:8) and the bit_select spans the
  index only, named by the path; ours spans the whole path and names the
  bit_select `work@top.gen[0].mem[addr].mem`; and `(* ram_block *)` on the
  array_var is missing.  No minimal pair built.
- slang_issues issue_2029: exit 4, the exporter's message `unsupported
  constructs encountered: complex conditional`: a conditional operator whose
  predicate is `x matches 5` (a pattern-matching conditional predicate,
  `assign z1 = x matches 5 ? 0 : 2;`).

## Gate on the verified binary

Prediction written before the gate (base 85795e2661, whose baselines hold passes
840, 842 and 844):
- probe: `only-fresh=53` (the implementer's 39 cases and the verifier's 14),
  CONVERSION of tests/probe v11u514repro VL/l05_two_in_one, v11u574repro
  lt/l09_sysfunc and lt/l13_two_calls (STRICT_NOTEQUAL to EQUAL, both views),
  a detail move of lt/l07_netdecl (elaborated view equal, definition view not)
  and lt/l12_index (the actual's line); regressions=0.
- uhdm2rtlil: CONVERSION of yosys_issues issue_3960 in both modes; no other.
- surelog: CONVERSION of the batch row YosysTestSuite various/elab_sys_tasks.sv
  in both modes; content moves without verdict: Verilator/t_gen_for.v.
- svtests: none.

Measured (`tests/sweep.sh --corpus "probe surelog uhdm2rtlil svtests"` on the
verified binary, exit 0, no SLANG_CRASH row):

| stage | regressions= line |
|---|---|
| probe | `regressions=0 conversions=3 changes=2 only-fresh=53 only-committed=0` (53 fresh, all EQUAL) |
| surelog | `regressions=0 conversions=4 changes=0 only-fresh=0 only-committed=0` |
| uhdm2rtlil | `regressions=0 conversions=2 changes=0 only-fresh=0 only-committed=0` |
| svtests | `regressions=0 conversions=0 changes=0` |

Against the prediction: probe as predicted (CONVERSION VL/l05, lt/l09, lt/l13;
CHANGE lt/l07 `differ:line(2) -> differ:depth(1)`, lt/l12 `differ:line(5) ->
differ:line(4)`); uhdm2rtlil as predicted (issue_3960, default and testflags);
surelog: four conversions where two were predicted: the batch row
`various/elab_sys_tasks.sv` converts under both of its corpus copies
(Yosys/ and YosysTestSuite/), each in both modes; svtests as predicted.

The thirteen targets (uhdm2rtlil default mode; golden-only / ours-only object
keys, control base844 against the gate):

| row | before | after | verdict after |
|---|---|---|---|
| yosys_issues issue_3960 | 4/0 | 0/0 | STRICT_EQUAL (both modes) |
| yosys_issues issue_3773 v2 | 0/1 | 0/1 | NOT_EQUAL |
| sv_elab_issues issue_78 v0 | 1/2 | 1/2 | NOT_EQUAL |
| sv_elab_issues issue_240 h0 | 2/1 | 2/1 | NOT_EQUAL |
| slang_issues issue_1883 | 2/4 | 2/4 | NOT_EQUAL |
| slang_issues issue_995 | 7/0 | 7/0 | NOT_EQUAL |
| slang_issues issue_2057 | 5/7 | 5/7 | NOT_EQUAL |
| sv_elab_issues issue_191 r35 | 9/8 | 9/8 | NOT_EQUAL |
| sv_elab_issues issue_289 | 9/8 | 9/8 | NOT_EQUAL |
| slang_issues issue_2029 | 19/6 | 19/6 | NOT_EQUAL (exit 4) |
| slang_issues issue_1152 | 16/12 | 16/12 | NOT_EQUAL |
| sv_elab_issues issue_67 | 36/0 | 36/0 | NOT_EQUAL |
| slang_issues issue_565 | 15/32 | 15/32 | NOT_EQUAL |

Content scan (our databases of the gate against our databases of the control
sweep of the base, strict comparator): 65 rows moved.  53 are the fresh probe
cases (ONLY_SWEEP).  The other 12, each read against golden:
- probe v11u514repro VL/l05_two_in_one, v11u574repro lt/l09_sysfunc,
  lt/l13_two_calls: converted (gate CONVERSION).
- probe v11u574repro lt/l07_netdecl: the elaborated view equal now, the
  definition view differs at depth instead of a line (golden nearer).
- probe v11u574repro lt/l12_index: the actual's location now golden's; the full
  name `work@dut.v.a` is the base's (golden `work@dut.a`).
- surelog Yosys/ and YosysTestSuite/ various/elab_sys_tasks.sv, both modes (4):
  converted.
- surelog Verilator/t_gen_for.v (default): golden-only keys 29 to 27, ours-only
  23 to 23 (the gen_region and its begin, which golden has).
- uhdm2rtlil yosys_issues issue_3960, both modes (2): converted.
Read by the raw walk, equal: probe r11u123canon arms/t07_nested_struct_dag16
(no let, no generate region, no elaboration task in its source) and sv-tests
generated tnoc (RAW_STRICT_EQUAL; the weaker walk, not read by hand: no Surelog
run on Tnoc).

## Back from the landing check (second delivery)

The master's landing check found one cell further from golden than the base in
a reached object (R r02_paren) and three cells with keys to name.  The
sections above describe the first delivery; this one replaces what differs.

### A let body that is the formal alone (§ letFormalBodyActual846v, R11V846_FORMALBODY_OFF)

The cause: for `let w(x) = x;` (or `(x)`, `((x))`) slang's expansion of
`w(b)` IS the actual (its syntax the let's body), so LetActualFinder found the
call itself as the actual of x; emitting it re-entered the call in flight,
whose shared-body return handed back the let_decl's own `ref_obj x`, and the
located argument's span was stamped on it.  One object then served as the
let_decl's expression and as the assignment's right side, and the
assignment read the unbound formal (r02: `y = x`).  The base, whose let_decl
had no expression, wrote `ref_obj b` at the formal's span.

Golden's rule (r01, r02 and the grid below): the call writes the actual, a
fresh object at the call's argument, bound to what it names (`ref_obj
work@top.b` at 3:16 under the cont_assign, actual the net b); the let_decl
keeps its own `ref_obj work@top.w.x` at the body.  The fix: when the actual
found for a formal is the expansion itself, the expansion is emitted as the
expression it is (the shared-body return gives way to the caller's arms for
it, state letSelfActual846v in src/law/LawState.h), then located at the
argument as every actual.  Functions touched: emitLetInlined (its formal loop
and its shared-body return).

Grid (tools/probe/v11u846repro cases B and tests/probe/v11u846repro cases B,
23 cells, a body `x`, `(x)`, `((x))` at a continuous assignment, a process, a
port actual, a net declaration, a let that calls it, a formal with a default
left to it and given, two calls, an expression actual, a select actual, a
function's return, a generate block), both views, golden views 46:

| binary | STRICT_EQUAL | STRICT_NOTEQUAL | CMP_FAIL | dies or exit 4 |
|---|---|---|---|---|
| base | 0 | 0 | 46 (22 with exit 4) | 22 exit 4 |
| first delivery | 8 (def, nest: the actual is not the expansion there) | 0 | 38 | 0 |
| second delivery | 36 | 2 | 8 | 0 |

Right before, wrong after: 0.  Not equal: the net declaration's definition
view (bare_nd, and AB pp_nd: the actual is right, the strict walk reaches the
other of golden's two `logic_net b` objects first; the base shows the same
depth difference on a net declaration with an operation body), the port actual
(the Surelog bug above: golden's implicit `logic_net work@top.w`), the
generate block (golden's func_call, below).

r01_bare and r02_paren against golden by place, both views: golden-only keys
2 to 0 (definition) and 4 to 0 (elaborated), ours-only 1 to 0 and 3 or 2 to 0,
nothing past golden: STRICT_EQUAL in both views (the base: CMP_FAIL, r02 exits
4).  The verifier's first-delivery guard letCloneScopeOwnBody846v (the
symptom) is withdrawn: after this fix it fires on no cell.

### A let call in a generate block (§ letGenCallNotCloned846v, R11V846_GENNOCLONE_OFF)

Golden writes every call of a let inside a generate block as a `func_call`
naming the let with its written argument (602 of 602 golden views of the
generate cells of the grids; the same let and call at module scope is a clone:
tests/probe/v11u846repro/cases/N n01 equal against
tools/probe/r11u846repro/cases/L l18).  The exporter does not write that
func_call for a module's let; the first delivery cloned the body there and
wrote objects golden lacks (l18: 6 past golden in the definition view, 3
elaborated).  The clone now abstains under a generate scope (the call's
parent chain), so the call keeps the base's shared body.  A body that is the
formal alone keeps the clone (the shared body would read the unbound
formal): its actual stands under the cont_assign where golden's is under the
func_call (B bare_gen, par_gen: one key past golden by its parent, the
actual golden also writes).  Function touched: emitLetInlined.

l18 by place after: definition view golden-only 5 to 2, ours-only 4 to 0,
nothing past golden; elaborated view golden-only 6 to 2, ours-only 4 to 3, one
key past golden: `part_select x` 2:14 under the generate scope's operation,
the elaborated copy of the let_decl's shared body (golden 2, base 0 because
the base's let_decl body had no `x` read, ours 3).  The 520 generate cell views
of the implementer's grid: nothing past golden.

### The three cells to name

- r11u846repro L l15_pkg_par and L l16_pkg_lit (`p::w(b)`, Surelog exits with
  UH0748 and writes the database): the key past golden is `ref_obj 'p::w'` at
  the call under the top module_inst's cont_assign (golden 1, base 0, ours 2),
  not an unsupported_typespec: no unsupported_typespec is reached or listed in
  either database (idlist and unreached lists of golden, base and ours, also
  in the master's own files lc846l/o_d/own_o054 and own_o055).  It is the
  copy of the cont_assign: golden's top module_inst shares the definition's
  cont_assign (its right side is a ref_obj, UhdmWriter clones only an
  operation), ours copies it (the base's share predicate, ModuleEmit.cpp,
  reads slang's let expansion as an operation).  STRICT_EQUAL.  Not made by
  § letCastPkgInstance846v.
- r11u846repro L l04_signed: the three keys past golden are exactly the copy
  of the `$signed` cont_assign of the top module_inst: the sys_func_call
  `$signed` 2:14, its ref_typespec, and `ref_obj b` 3:16 (golden one
  cont_assign 3:10 shared, base and ours two).  Nothing else.
- r11u846repro L l18_gen_call: above.

### The two deaths of the master's census

tools/probe/v11u840repro/cases/K/l2_let_litcast (`let w(x) = 8'(x);`) and
K/y07_let_bits (`let w(x) = $bits(a)'(x);`): the base dies (signal 11,
elaborated view) and exits 4 (definition view); the second delivery exits 0
in both views.  The law that removes the death: § letFormalReadByName846 (with
R11U846_LETFORMAL_OFF alone both die again; any other single switch: exit 0).
Against golden: l2 STRICT_EQUAL in both views, nothing past golden; y07
CMP_FAIL in both views, nothing past golden: golden keeps `$bits(a)`
unfolded as the cast's width expression (on the operation and the
integer_typespec), ours folds it to `UINT:12`.

### Switch-off identity of the second delivery

| run | cell views | identical to | result |
|---|---|---|---|
| R11U846_OFF=1 R11V846_OFF=1 | LG 2600, attack 570, verifier's cases 34, pass cases 96, B 46 | base | all identical, exit statuses equal |
| R11V846_OFF=1 | LG 2600, attack 570, B 46 | the implementer's binary | all identical |

The binary of the second delivery is byte-identical to the one the grids were
read on, on 4012 cell views.

### Crash census of the second delivery

The master's method (every `dut.sv` and `dut.v` under tools/probe of this
tree, both views, 64158 runs): no run ends by a signal, none exits 5.  Exit
statuses: 0 62918, 3 1010, 4 230.  The base of this pass predates the head's
exit 5 for an export that fails after a clean compile: the six runs the head
reads exit 5 (r11u592repro CA c13_real_unbased, v11u113repro grid f4
r06_nested_rep, v11u404repro VS vs04, both views) exit 3 here with the same
exceptions; v11u511repro slfail CQ cq04_param exits 3 with `std::get: wrong
index for variant` on the head too.  The two cells that die on the head
(v11u840repro K l2_let_litcast, y07_let_bits) exit 0.

### Gate of the second delivery

Prediction written before the gate (against the control of the base):
- probe: `only-fresh=71` (the implementer's 39, the verifier's 14 of the first
  delivery, B 17 and N 1), CONVERSION of v11u514repro VL/l05_two_in_one,
  v11u574repro lt/l09_sysfunc, lt/l13_two_calls; CHANGE of lt/l07_netdecl and
  lt/l12_index; regressions=0.
- surelog: CONVERSION of various/elab_sys_tasks.sv under Yosys/ and
  YosysTestSuite/, both modes; content move of Verilator/t_gen_for.v.
- uhdm2rtlil: CONVERSION of yosys_issues issue_3960, both modes.
- svtests: none.

Measured (`tests/sweep.sh --corpus "probe surelog uhdm2rtlil svtests"` on
the binary of the second delivery, exit 0, no SLANG_CRASH row), as predicted:

| stage | regressions= line |
|---|---|
| probe | `regressions=0 conversions=3 changes=2 only-fresh=71 only-committed=0` (71 fresh, all EQUAL) |
| surelog | `regressions=0 conversions=4 changes=0 only-fresh=0 only-committed=0` |
| uhdm2rtlil | `regressions=0 conversions=2 changes=0 only-fresh=0 only-committed=0` |
| svtests | `regressions=0 conversions=0 changes=0` |

Content scan against the control of the base: 83 rows moved, 71 of them the
fresh probe cases (ONLY_SWEEP); the other 12 are the rows of the first
delivery's scan, each with the same bytes as in the first delivery's gate
(the 3 probe conversions, lt/l07, lt/l12, the 4 elab_sys_tasks rows, issue_3960
in both modes, Verilator/t_gen_for.v: golden-only 29 to 27, ours-only 23 to 23);
RAW_STRICT_EQUAL dag16 and tnoc as before.  No row moved by the second
delivery's fixes outside its cases.

What stays open: a let call in a generate block (golden's func_call, not
written; the formal-alone body's actual under the cont_assign; l18's
elaborated copy of the shared body), a net declaration's actual in the
definition view (the net binding the strict walk reaches), a port actual (the
Surelog bug), the residues named above.


## Landing check (master, land-change 1a)

The second verified patch applied on the head, which holds task 848 and
passes 847 and 845 above the verifier's base: the merge was clean, the
pass's four directories are the verifier's and `src/law/LawState.h`
holds every pass's state. The tree's build is the
landing binary. Base binary: the build of the head.

The first verified patch did not pass this check: on R/r02_paren (a let
whose body is the formal alone) the cell stood further from golden than
on the base, and three cells held a reached key above golden's count
without a name (the section before this one is the verifier's answer).
The numbers below are those of the second patch.

- 233 held-out cells of earlier landings (231 with a golden in the
  elaborated view): every one keeps the base's bytes in both views, and
  so do the landing cells of the three landings before this one.
- The master's cells (`landing/z01` to `z04`, written before the
  implementer's report was read). z01 (three lets, one with a default,
  called in assignments and under a cast in a process): in the
  definition view golden-only objects by place 24 -> 2 and ours-only
  9 -> 2, nothing past golden. In the elaborated view the base dies of a
  segmentation fault and the landing binary writes a database with 4
  golden-only and 3 ours-only objects: the actual of the let called
  under a cast in a process keeps the place of the let's body (the
  residue D/d05). z02, z03 and z04 hold no let and keep the base's
  bytes (z03 is STRICT_EQUAL).
- The pass's own 88 cells, in both views and again as one compilation
  unit. Of the 71 gate cases, in the definition view 61 go from a
  structural difference to STRICT_EQUAL, 4 from a strict difference to
  STRICT_EQUAL and 6 were equal and keep their bytes. In the elaborated
  view 47 go from a structural difference to STRICT_EQUAL, 4 from a
  strict one, 6 keep their bytes, and on 14 the base dies of a
  segmentation fault where the landing binary is STRICT_EQUAL.
- Of the 17 residue cells none stands further from golden than on the
  base by place (K/k05_imp_named has more dump lines in the elaborated
  view, 41 -> 86, from the order of the unreached list: by place
  golden-only 2 -> 2, ours-only 3 -> 2). On 3 of them the base dies in
  the elaborated view and the landing binary writes a database.
- Reached keys above golden's and the base's count, each with its name:
  L/l04_signed (the three objects of the copied `$signed` assignment:
  golden shares one assignment where the base's sharing rule copies
  it), L/l15_pkg_par and L/l16_pkg_lit (`ref_obj p::w` of the same
  copy), B/bare_gen and B/par_gen (a body that is the formal alone in a
  generate block: the actual stands under the assignment, golden's
  under its `func_call`), L/l18_gen_call in the elaborated view (the
  copy of the let_decl's shared body), R/r05_dup_calls (two calls with
  one actual: the actual keeps the formal's place, golden's stands at
  each call's argument). Every other flagged cell is golden's object by
  place (golden-only down, nothing past golden).
- Every `dut.sv` under `tools/probe` on the landing binary, in both
  views (65,256 runs): no run ends by a signal. The two cells the head
  kills (v11u840repro K/l2_let_litcast and K/y07_let_bits, elaborated
  view) exit 0. The runs that end by an exception are the head's own
  (a `real` assigned `'1`, a sequence repetition, `first_match`, a
  packed tagged union read by `matches`): no run ends by one that the
  base's run does not end by.

### The landing gate

One gate for this pass and passes 843 and 851 above it, on the landing
binary of the three, all five stages, exit 0:

    probe       regressions=0 conversions=9 changes=2 only-fresh=392 only-committed=0
    surelog     regressions=0 conversions=61 changes=0 only-fresh=0 only-committed=0
    uhdm2rtlil  regressions=0 conversions=8 changes=0 only-fresh=0 only-committed=0
    downstream  regressions=0
    svtests     regressions=0 conversions=0 changes=0

This pass's part: 3 probe conversions (v11u514repro VL/l05_two_in_one,
v11u574repro lt/l09_sysfunc and lt/l13_two_calls), the 2 probe changes
(v11u574repro lt/l07_netdecl and lt/l12_index), 71 of the fresh probe
cases, 4 of the surelog conversions (various/elab_sys_tasks.sv under
Yosys and YosysTestSuite, both modes) and 2 of the uhdm2rtlil
conversions (yosys_issues issue_3960, both modes). The other movers are
the two passes' above. Content scan against the control sweep of the
head: beside the fresh cases, 12 rows of this pass moved content, the
ones the verifier's scan named (the five probe movers, the four
converted row-modes of elab_sys_tasks.sv, issue_3960 in both modes and
the open row Verilator/t_gen_for.v in the default mode), each read
against its golden in "Gate of the second delivery". One probe case
differs in bytes and reads equal field by field, and eight sv-tests
rows differ by path only, as in every scan. No row reads SLANG_CRASH.
