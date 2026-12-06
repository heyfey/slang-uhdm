# Pass 599, verifier (v11u599repro): § ctorLeadStmtKept599

Verdict: **ACCEPT** (one law, `§ ctorLeadStmtKept599`, switch
`R11U599_CTORLEAD_OFF`; no verifier fix).

Direction in every diff: LHS, `-`, golden = Surelog v1.94; RHS, `+` = ours.

## 1. Reproduction

- The implementer's patch applied cleanly on the base (3401222e2). The
  rebuilt binary is byte-identical to the implementer's frozen pass binary.
- Grid `tests/probe/r11u599repro/cases/G`: 33 cells, all STRICT_EQUAL on the
  pass binary; 22 move against the pristine binary (pristine CMP_FAIL each),
  11 controls keep the pristine bytes. Same as the README.
- Committed probe set, byte scan, pristine against pass binary (`--single-unit
  --nobuiltin`, as the probe harness runs): the 417 cases whose `dut.sv`
  writes a constructor, plus the 501 other cases with an `` `include ``.
  54 databases change: the 22 G cells of the pass and 32 older cases. Of the
  32, 31 read STRICT_EQUAL on the pass binary (the 31 conversions named by the
  implementer), and v11u195 A/a01 reads STRICT_NOTEQUAL (see §5).
  Each of the 31 conversions is equal under both comparators, so every
  changed constructor body there is golden's. In a01 the one changed body
  (`B::new`, `h = new; c = new;`) is identical to golden's.
- Switch identity: every cell of the implementer's grid and of this grid
  (369 cells: 33 + 336 compiled held-out cells) run under
  `R11U599_CTORLEAD_OFF=1` and under `R11U599_OFF=1`, byte-compared with the
  pristine binary: 738 runs, 0 differ.

## 2. The rule on golden v1.94

Surelog v1.94 `compileClassConstructorDeclaration` (CompileStmt.cpp:2638-2647,
:2697, a lead only) starts the count and the `begin` walk ON the first body
element of a port-less constructor when that element is a statement or
`super.new`, and still eats a leading block-item declaration. Golden confirms
it on every axis below.

Read in slang's terms: el[0] is the first element of slang's statement list.
A leading `typedef`, `localparam` or `import` is a declaration that Surelog
eats but slang does not list, so el[0] is then the element AFTER the eaten
one. That is exactly where golden starts the walk. So the law is right when
such a declaration leads and el[0] is a statement or `super.new` (cells
L/d_typedef_*, L/d_import_*, L/d_lparam_*, X/td_sup_only, X/lp_sup_*). It
abstains when el[0] is then a variable declaration (residue td_decl_stmt,
§4).

## 3. Held-out grid (built from the axes, not from the targets)

Every cell runs Surelog, the pristine binary and the pass binary. Each cell
is judged by every constructor subtree (`function (...new)` in every view of
the dump: class definition, package/module listing, out-of-body definition,
elaborated copies, specializations, importer clones), golden against each
binary. Generators live in the scratch area; the kept cells are under
`tests/probe/v11u599repro/cases` (62, all EQUAL/equal in the probe harness)
and `tools/probe/v11u599repro/residue` (7).

Axes:
- L, the leading element (45 forms x bodies of 1 to 4 elements): `int k;`,
  `int k = 3;`, `int k, m;`, `automatic` / `static` / `const`, `typedef`,
  `localparam`, `import P::*;`, a class handle with `= new`; `x = 1`,
  `this.x = 1`, `x <= 1`, `$display`, a function call, a member's method
  call, `if`, `if/else`, `case`, `for`, `foreach`, `while`, `repeat`,
  `do/while`, `forever break`, `fork join_none`, unnamed and named `begin`,
  `return`, `;`, `assert`, `-> ev`, `void'(randomize())`, `x++`, `++x`,
  `x += 1`, `h = new`, `h = new(3)`, `void'(g(1))`; `super.new()`,
  `super.new`, `super.new(1)`, `super.new(.a(1))`, `super.new(x + 1)`,
  `super.new(g(1))`, `super.new(r)`.
- F, what follows the lead: two declarations then a statement or `super.new`;
  declarations only; an empty body; `super.new` followed by `;`, by `return`,
  or by a `begin` with a local; `;` leading; a statement then a `for` with its
  own local. A declaration after a statement or after `super.new` is rejected
  by Surelog (2 cells, skipped).
- H, the header, each with bodies `super.new(1)`, `super.new(1); y = 2`,
  `x = 1; y = 2`, `x; y; z`, `int k; y = 2` and empty: `function new;`,
  `function new();`, `function new(int a);`, `function new(int a = 0);`, the
  end label `: new`. Also an `extern` prototype with the out-of-body
  definition in a package, written `()`/`()`, `()`/none and none/`()`.
- M, where the class lives, with the same bodies: `$unit`, package
  (imported), module, interface, program, generate block, a class nested in
  a class, a parameterized class with two specializations, two importers of
  one package, out-of-body in a module and in `$unit`.
- S, the class shapes: a `virtual` class with a statement body and with a lone
  `super.new` (instantiated through a subclass); an interface-class
  implementer with and without a base; `extends B(1)` with no `super.new`
  (two and one statements); a derived class with no constructor of its own
  under one that has one; a covergroup built in `new` (leading, alone,
  second); `super.new(this)`; `super.new(new)` (Surelog rejects it);
  `super.new("top", null)` alone; `super.new(.b(3))`; `super.new(, 3)`; a
  port-less base constructor under a lone `super.new()`; `n++` on a static
  property.
- X, edges: an attribute on the leading statement; `super.f()` as the lead
  (alone and with a statement); `typedef` then a declaration then a
  statement; `localparam` then `super.new` (alone and with a statement);
  `typedef` alone, then a statement, then `super.new`; a lone `super.new` with
  the end label; `super.new` with three and with four elements.
- N, the `null` argument: the base's formals with and without defaults, a
  port list against none, a leading declaration, alone, a UVM-like
  (forward-typedef'd, extern, protected) chain.

Each table lists: cells; moved cells (bytes differ from pristine); moved cells
whose constructor bodies equal golden's in every view; cells whose bodies
equal golden's on the pass binary against on pristine; objects the law adds
that golden lacks; objects golden has that ours lacks in those bodies.

| axis | cells | moved | moved, every body golden's | bodies = golden (pass / pristine) | added, golden lacks | golden has, ours lacks |
|---|---|---|---|---|---|---|
| L lead | 181 | 115 | 103 (+12: older fields, below) | 149 / 46 | 0 | older fields only |
| F follows | 12 (+2 Surelog rejects) | 5 | 5 | 11 / 6 | 0 | `int k; int m;` body (older, § 27) |
| H header | 48 | 24 | 24 | 48 / 24 | 0 | none in bodies; package oob with `$unit` import: a second `vpiMethod` (older) |
| M home | 66 | 40 | 40 | 65 / 25 | 0 | module oob: a second `vpiMethod` (older) |
| S shape | 16 (+1 Surelog reject) | 14 | 13 (+1 null parent) | 15 / 2 | 0 | `null` argument's `vpiParent` (older) |
| X edges | 13 | 9 | 6 (+3 older fields) | 9 / 3 | 0 | td_decl_stmt: the walk from `T k` (abstention) |
| N null | 8 | 6 | 1 (+5 null parent) | 1 / 0 | 0 | `null` argument's `vpiParent` (older) |

No cell goes from pristine-right to pass-wrong. In no cell does the law add an
object golden lacks. There were no fixes, so the before-fix and after-fix
columns are the same.

In the moved cells not counted as "every body golden's", the object the law
adds is golden's object at that place. What differs is an older field, the
same on pristine wherever pristine emits that object (shown on a cell where
nothing moves):
- `fork join_none`: no `vpiJoinType` (L/s_fork_1, unmoved, same difference).
- A constant argument of a call or of `super.new` (`g(1)`'s `1`, the
  `null` of `super.new(..., null)`): no `vpiParent`. Neither uhdm-cmp nor
  uhdm-strictcmp reads a constant's parent, so these cells are STRICT_EQUAL.
  Unmoved cells with the same gap: L/s_void_1, r11u599 G/g31, N/n3, N/n4.
- A leading `localparam`: ours lists a `parameter` / `param_assign` under the
  function, and the return `class_var` lacks the span Surelog takes from the
  eaten element. Same on pristine (L/d_lparam_1, _2 unmoved).
- An attribute on a statement: no `vpiAttribute` (older).

Coverage: golden shows the v1.94 behaviour (a leading statement or
`super.new` kept, the `begin` walk from it) in 214 held-out cells: the 213
moved cells plus td_decl_stmt. The law reproduces it in 213 of 214.

## 4. Clauses

| clause | kind | evidence |
|---|---|---|
| el[0] is a statement or `super.new`, not a variable declaration (implementer) | B | r11u599 G/g04_stmt_stmt / G/g29_lead_decl; G/g03_sup_stmt / G/g06_decl_sup_stmt |
| same, held-out: a leading `super.new()` against a leading `int k;` | B | v11u599 L/u_paren_2 / L/d_int_2 (one line differs) |
| same, held-out: a leading `case` against `int k = 3;` | B | v11u599 L/s_case_2 / L/d_init_2 (one line differs) |
| narrower than golden: when a declaration slang does not list (`typedef`) leads and el[0] is a VARIABLE declaration, golden starts the walk at that declaration; the law abstains and § constructorBodyElementShift27 eats it | A | tools/probe/v11u599repro/residue/td_decl_stmt |

The port list is not a clause of 599. With one, `firstCounted` and `walkFrom`
are already 0, and golden keeps the leading statement on both sides
(H/port_ss and H/parens_ss read the same body shape on golden). A leading
declaration is where they differ (H/port_ds against H/parens_ds); that is
§ constructorBodyElementShift27's cell, unchanged.

§ constructorBodyElementShift27 is not edited (the patch only adds lines
beside it). Its leading-declaration cell is still golden's on v1.94:
G/g29_lead_decl, G/g06_decl_sup_stmt, v11u599 L/d_int_2, L/d_init_2, F/f_decl2_sup
and H/parens_ds, all STRICT_EQUAL with the pass binary and with pristine.

## 5. Named items

- v11u195 A/a01 (CHANGE NOT_EQUAL to STRICT_NOTEQUAL): the law adds `h = new`
  to `B::new`'s begin, and that body is identical to golden's. The strict
  differences left are in `B::run`: a `ref_typespec` full name
  (`work@B::s::x` against `x`) and the end columns of two `bit_select`s.
  Not this law's objects.
- MiniAmiq `uvm_root::new` `super.new("__top__", null)` (four copies, line
  335): the `null` constant has no `vpiParent` on ours. That is the older
  gap above. It is in the implementer's own g30 and g32 too (golden:
  parent = the `method_func_call`; ours: none), and those read STRICT_EQUAL
  only because neither comparator reads a constant's parent. So nothing
  about MiniAmiq's context differs: the gap is general and older than the
  law (pristine has it on every `super.new(..., null)` it emits). MiniAmiq's
  `super.new` count, golden/pristine/pass: 1004 / 984 / 1000.

## 6. Residues (tools/probe/v11u599repro/residue), ranked

1. td_decl_stmt: `typedef int T; T k; y = 2;`. Golden: begin { `k`
   assignment, `y = 2` }. Ours (pristine and pass): bare `y = 2`.
   This is the abstention of §4. A fix would read the first body item of
   the constructor's syntax and start at el[0] when that item is a
   declaration slang does not list.
2. d_two_2: `int k, m; y = 2;`. Surelog eats the whole multi-declarator
   declaration (one grammar element); § 27's count treats slang's two
   declarator statements as two elements and keeps `m`. Older (§ 27), same
   on pristine.
3. xpp_ss, modoob_ss: an out-of-body constructor with the package imported
   in `$unit`, or with the class in a module. Golden lists the definition as
   a second `vpiMethod` of the class in one view. Older, the same with an
   empty body (unmoved); the law's added statements there are golden's.
4. s_fork_2: `fork join_none` lacks `vpiJoinType`. Older.
5. d_lparam_3: the leading `localparam` is listed and the return `class_var`
   has no span. Older; the law's begin is golden's.
6. attr_stmt: an attribute on the leading statement is not emitted. Older.

## 7. Gate prediction (written before the gate ran)

Verified binary = the pass binary (no fix). Stages `probe surelog uhdm2rtlil
svtests`:
- probe: regressions=0. Conversions: the 16 targets (r10buvm32 g32a3,
  r10uvm114 g114_f_twopkg, r11u264 C/c04 c06 c07 c10, r11u566 EA/ea13_super_new,
  v11u144 brk/vf/x2, v11u264 VC/vc03 vc05 vc06 vc09 vc10 vc14, v11u277
  VC/vc03_nostmt, v11u449 VC/vc07) and 15 more (r10svs3 a5_ctornest, r10svs7
  p3_ctorstmt, r10uvm103 g103_a2, r10uvm27 t37a t37b t37c t37d, r10uvm69
  a3_recv, r10uvm90 g90_a2_shapes, r10v103 v103_c5_slots, r10v116 v116_u,
  r10v150 v150_e, r11u402 CG/cg02_two_cg, v11u240 P/p03 p11): 31. CHANGE:
  v11u195 A/a01 NOT_EQUAL to STRICT_NOTEQUAL. New rows: 33 (r11u599) + 62
  (v11u599), all EQUAL.
- surelog: regressions=0 conversions=0 changes=0. MiniAmiq's bytes move
  with its verdict unchanged.
- uhdm2rtlil: regressions=0 conversions=0 changes=0, no database moves. The
  one test of that corpus with a constructor, pkg_class_only, has a
  one-statement body.
- svtests: regressions=0, 7 conversions:
  chapter-8/8.15--super-default-new.sv, hdlconvertor_std2012_p134, p139,
  p148, hdlconvertor_std2017_p170, p175, p184_2.

## 8. Gate result

Run on the frozen verified binary (= the pass binary), `tests/sweep.sh
--corpus "probe surelog uhdm2rtlil svtests"`; exit 0.
- probe: `regressions=0 conversions=31 changes=1 only-fresh=95
  only-committed=0`. The 31 conversions are the 31 named in §7; the CHANGE is
  v11u195 A/a01 NOT_EQUAL -> STRICT_NOTEQUAL (fullname).
- surelog: `regressions=0 conversions=0 changes=0`.
- uhdm2rtlil: `regressions=0 conversions=0 changes=0`.
- svtests: `regressions=0 conversions=7 changes=0`, the 7 rows of §7.

Predicted = observed, row for row. No independent rerun of the downstream
stage; that runs in the master's landing gate.

## Landing check (master, land-change 1a)

The verified patch was rebased on passes 597 and 583 (no conflict; pass
597 stands in the same source file on a block local's lifetime). Judge:
the dump lines the landing binary adds or removes against the base
binary (the head), each counted in golden v1.94 (ids and source
directories removed); a line added that golden lacks is "beyond golden".

Pairs rerun (lines added / beyond golden):

| pair | statement or `super.new` side | declaration or port-list side |
|---|---|---|
| G/g04_stmt_stmt / G/g29_lead_decl | 18 / 0, STRICT_EQUAL | the base's bytes, STRICT_EQUAL |
| G/g03_sup_stmt / G/g06_decl_sup_stmt | 28 / 0, STRICT_EQUAL | the base's bytes, STRICT_EQUAL |
| L/u_paren_2 / L/d_int_2 | 28 / 0, STRICT_EQUAL | the base's bytes, STRICT_EQUAL |
| L/s_case_2 / L/d_init_2 | 63 / 0, STRICT_EQUAL | the base's bytes, STRICT_EQUAL |
| H/parens_ss / H/port_ss (a port list: the law cannot fire) | 18 / 0, STRICT_EQUAL | the base's bytes, STRICT_EQUAL |

The abstention residue/td_decl_stmt keeps the base's bytes.

Held-out cells (cases/landing, 24), on what stands around and inside
the leading statement and on how the class is used, which no grid of
the pass varied: the leading statement or `super.new` from a macro, an
`ifdef` around it, a declaration hidden by an `ifdef` that is not
taken, a leading declaration from a macro; a chain of three classes;
two classes of one unit whose constructors lead with a statement and
with a declaration, in both orders; a package class and a `$unit`
class; a leading `if`, `for`, `begin` and `foreach` that hold a block
local (the ground of pass 597) and a `begin` with a local after
`super.new`; a conditional expression; the object constructed in a
declaration initializer, never constructed, constructed only through a
derived class without a constructor; a protected constructor called
from a static method; a static counter; a base of another package; a
forward typedef; a string and a queue method; a `return` after the
leading statement.

| result | cells |
|---|---|
| base not equal, landing binary STRICT_EQUAL, no line beyond golden | 22 (18 to 100 lines added each) |
| the base's bytes, STRICT_EQUAL before and after (a leading declaration from a macro; a protected constructor) | 2 |
| a line added that golden lacks | 0 |

### The landing gate

Exit 0, `regressions=0` in the five stages; the movers are the
verifier's: 31 probe cases to EQUAL (the 16 targets and 15 of the same
rule), v11u195repro A/a01 NOT_EQUAL to STRICT_NOTEQUAL (three full
names in `B::run`, not this law's objects), 95 new cases, all EQUAL;
sv-tests chapter-8/8.15--super-default-new.sv, hdlconvertor_std2012
p134, p139, p148 and hdlconvertor_std2017 p170, p175, p184_2 to EQUAL.
No Surelog-suite, uhdm2rtlil or downstream verdict moves.

Bytes against the control sweep: in the Surelog suite MiniAmiq,
Scoreboard, SeqDriver and SimpleUVM (the UVM designs: constructors
that keep their leading `super.new`; the rows stay not equal at
earlier objects), no uhdm2rtlil and no downstream database.

The sv-tests stage of this gate ran twice. The first run was made with
10 sweep jobs on a machine of 6 cores beside other agents' builds:
every row ran about twice as slow and generated/tnoc/tnoc.sv (66
seconds on a quiet machine, limit 120) read TIMEOUT. The stage was run
again with the harness's default job count on the same binary: the row
reads DIFFERENT as in the baseline, and the promoted csv is that
run's.
