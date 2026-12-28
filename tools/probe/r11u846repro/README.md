# Pass 846 (implementer): the let-formal crash, and nested uhdm2rtlil rows on structure

Direction in every diff: LHS, `-`, golden = Surelog; RHS, `+` = ours.
Base: the master's scratch commit (pushed head 12047b6149 plus pass 840 as
verified); base binary `pristine.bin` of that tree.

## Step 0 (written before any source edit)

### The rows on the base binary, both modes

`default` = the gate's default flags (`--single-unit`), `testflags` =
`--single-unit --nobuiltin`.  Exit status of our binary and of `uhdm-dump`,
the chain's verdict (uhdm-cmp, then the strict comparator), object keys
only golden has / only ours has (kind, name, line:col, parent kind and name;
`idlist23`).  Both modes read the same on every row.

| row | exit (ours / dump) | verdict | keys golden-only / ours-only | first difference |
|---|---|---|---|---|
| yosys_issues issue_3773 v2 | 0 / 0 | CMP_FAIL | 0 / 1 | a function-call argument `2 ** (52 - 1)` (constant operation, module function, every argument constant) carries the formal's ref_typespec in ours, none in golden |
| sv_elab_issues issue_240 h0 | 0 / 0 | CMP_FAIL | 2 / 1 | elaborated `array_var gen[0].mem` lacks golden's `attribute ram_block`; then the hier_path `gen[0].mem[addr]` spans and the bit_select's name and span |
| sv_elab_issues issue_78 v0 | 0 / 0 | CMP_FAIL | 1 / 2 | the typespec of `(width_gp)'(...)`: golden the parameter's own declaration int_typespec (7:5-7:28), ours an integer_typespec at the width (17:17) with a vpiExpr |
| yosys_issues issue_3960 | 0 / 0 | CMP_FAIL | 4 / 0 | a `generate ... endgenerate` region holding only `$info`: golden's def-view gen_region with an empty begin, and the elaborated module_inst's vpiSysTaskCall `info`; ours neither |
| slang_issues issue_1883 | 0 / 0 | CMP_FAIL | 2 / 4 | instance-array range `[$bits(pkg::st_t)-1:0]`: golden folds `$bits(...)` to a constant, ours keeps the sys_func_call (a folded constant: pass 845's ground) |
| slang_issues issue_995 | 0 / 0 | CMP_FAIL | 7 / 0 | `typedef struct packed signed {int a, b;} int64;` in an always_comb block: golden lists the struct_typespec with its members, ours lacks them (the begin's typespecs) |
| slang_issues issue_2057 | 0 / 0 | CMP_FAIL | 5 / 7 | a `property`-typed formal (`property q`): ours mints a logic_typespec golden lacks; assertions and property_decls parented at the elaborated module_inst in golden |
| sv_elab_issues issue_191 r35 | 0 / 0 | CMP_FAIL | 9 / 8 | a virtual class with a type parameter without default, called `cls#(bit)::func(0)`: golden lists the class_defn and its function and keeps the calls; ours lists no class and folds the calls |
| sv_elab_issues issue_289 | 0 / 0 | CMP_FAIL | 9 / 8 | the same as issue_191 r35 (a class whose type parameter has no default) |
| slang_issues issue_2029 | 4 / 0 | CMP_FAIL | 19 / 6 | `x matches 5 ? 0 : 2`: exit 4 is "unsupported constructs encountered: complex conditional" (a conditional whose predicate is a pattern match, IEEE 1800-2017 12.6: legal); the database is written with the conditional's operands missing |
| slang_issues issue_1152 | 0 / 0 | CMP_FAIL | 16 / 12 | a port that is an array of interfaces `bus iface [3:2]`: golden's array_typespec on the port and interface_array objects, ours names the elements iface[2], iface[3] |
| sv_elab_issues issue_67 | 0 / 0 | CMP_FAIL | 36 / 0 | explicit ANSI ports `.p1(r[3:0])`: golden writes initial blocks with assignments and their constants (36 objects) ours lacks |
| slang_issues issue_565 | 0 / 0 | CMP_FAIL | 15 / 32 | an instance array `M m [N-1:0] (.a, .b)` with implicit named ports: golden's port high conn is the whole `ref_obj a`, ours a bit_select per element |

### The crash cell on the base

tools/probe/v11u840repro/cases/K/l2_let_litcast (`let w(x) = 8'(x);
assign y = w(b);`): parse view exit 4 ("expression kind: Invalid"),
elaborated view signal 11 (exit 139), and `uhdm-dump` of what it wrote
aborts (134).  Golden: a let_decl whose body is operation 67 over an
integer_typespec and the operand `ref_obj x` (2:17); the use is the
expansion with `ref_obj b`.

The cause (slang, read at the pin): the default instance of a let
(`AssertionInstanceExpression::makeDefault`) binds a formal without an
actual as `badExpr(nullptr)` (MiscExpressions.cpp bindPort: no child, no
source range), and `Expression::create` then stamps the syntax of the
ENCLOSING parenthesized expression over the identifier's
(Expression.cpp: `result->syntax = &syntax` after the parenthesized case
re-enters `create`).  A cast always writes its operand in parentheses
(`8'(x)`, `signed'(x)`, `T'(x)`).  The exporter's let-formal arm of the
Invalid case (ExprEmit.cpp, the `letDeclScope` block) reads the formal's
name from the range (none) or from an IdentifierName syntax (it is a
ParenthesizedExpression): no name, the operand is dropped, the operation
has no operands, and the expansion is a clone of that body.  UHDM's
`reduceExpr` then reads the missing operand (listenLet_decl) and dies.
The same arm also misses a formal read under a select (`x[3:0]`: "range
select base") and a select of a default actual (`let w(x = 8'd1) =
x[3:0]`).

The let grid (scratch, generated: 12 forms + 8 more forms, 5 operand
variants, 13 places and uses; see "The let grid" below) on the base:
first 780 cells (1560 runs): parse view 151 runs exit 4; elaborated view
96 runs die (139) and 55 exit 4.

### Regrouping by mechanism

| mechanism | Surelog step (lead) | exporter function | rows | nearest | after it |
|---|---|---|---|---|---|
| A. elaboration system tasks of an instance body, and the gen_region of an explicit generate region that holds no generate item | UhdmWriter writeModule / writeElabModule `m->Elab_tasks(mod->getElabSysCalls())`; compileGenStmt(paGenerate_region) always makes the gen_region | ModuleEmit.cpp: the gen_scope Elab_tasks arm (one site, gen blocks only) and the gen-region loop of the definition | 3960 | 3960 (4/0) | nothing seen |
| B. a size cast whose width is a parenthesized parameter name binds the parameter's own typespec | compileTypespec of a primary that names a parameter | ExprEmit.cpp size-cast arm (`(P)'` falls to the integer_typespec + vpiExpr mint) | 78 | 78 (1/2) | not known |
| C. a constant operation actual of a module function in a call whose every actual is constant carries no formal typespec | evalFunc "set args" (reduceExpr on each actual; the formal's typespec goes on the reduced copy) | ExprEmit.cpp call-argument stamp (§ constOpArgBare750 has the package clause) | 3773 | 3773 (0/1) | none seen |
| D. attribute on an array variable in a generate block (elaborated view), hier_path spans | | | 240 | 240 (2/1) | the hier_path span quirk |
| E. a folded constant in an instance-array range | | | 1883 | | pass 845's ground |
| F. a typedef of a statement block | | | 995 | 995 (7/0) | |
| G. a class whose type parameter has no default | | | 191 r35, 289 | (9/8) | |
| H. a property-typed formal, assertion parents | | | 2057 | (5/7) | |
| I. interface-array port | | | 1152 | (16/12) | |
| J. explicit ANSI ports | | | 67 | (36/0) | |
| K. instance array with implicit named ports | | | 565 | (15/32) | |
| L. a conditional whose predicate is `matches` | | | 2029 | (19/6, exit 4) | |

Order taken: the crash first (the brief), then A, B, C by nearness.

## The let grid

`genlet.py <dir>` writes 1300 cells: 20 forms of a let body (a literal,
parameter, `$bits`, keyword, typedef, sign and const cast of the operand;
the bare formal in an addition, parentheses, a range select, a system call,
a bit select, an indexed part select, a concatenation, a conditional, a
negation, `$bits`; a cast of a bit select and of a range select), 5 operand
variants (`v1` a formal, `v2` a formal with a default and a written
actual, `v2d` the default used, `v3` the formal read twice, `v4` a let
calling a let), 13 places and uses (a let of the module, of a package, of a
generate block, each used in a continuous assignment, a process, a port
actual and a parameter value; a let of a function used in its return).
Every cell runs in both views (the parse view and `--elabuhdm` /
`-elabuhdm`), 2600 runs, with the exit status of our binary, of
`uhdm-dump` and of both comparators recorded.  Surelog gives no golden
(exit 4: it rejects the source) on 780 cells: every package let
(UH0701), every let of a function, every use in a parameter value; there
only the exit statuses count.

| binary | parse: exit 4 | elab: signal 11 (139) | elab: exit 4 | uhdm-dump aborts | STRICT_EQUAL of the 520 golden cells, parse / elab |
|---|---|---|---|---|---|
| base | 291 | 144 | 147 | 144 | 23 / 23 |
| final | 0 | 0 | 0 | 0 | 160 / 160 |

The final binary exits 0 on all 2600 runs, `uhdm-dump` reads every
database, and no comparator dies. No golden cell the base read STRICT_EQUAL
leaves it. Of the 520 golden cells per view, 137 parse and 137 elaborated
cells convert. 52 of the elaborated ones are cells where the base died.

Objects neither golden nor the base writes (`idlist23` keys; golden cells,
both views): 4 cells, each named here.

- c_pbit and c_psel v2d mod po, elaborated view: one unparented constant
  each. The exporter reads a let expansion at a port connection as the
  port's default value, because its range is the let body's, outside the
  instance. It folds it there, as the base does for every let at a port
  (n_add v1 mod po, byte-identical to the base). The base died on these
  two cells. Golden keeps the clone and also declares an implicit
  logic_net named by the let at the call. Residue
  `cases/L/l26_sel_default_port` (every port-actual cell of the grid is
  CMP_FAIL on that net, on the base too).
- n_bits v2 mod ca, elaborated view: `$bits(x)` of a written actual now
  folds as the base folds the same let without a default (n_bits v1 mod ca,
  byte-identical to the base). That is a constant at the let's `$bits`.
  Golden writes an unplaced constant sized to the left side. The base
  wrote a wrong `x` constant here.
- n_bits v2d mod ca, parse view (STRICT_EQUAL): golden's top module lists
  the definition's cont_assign object itself (one key). Ours lists a copy
  parented at the top module_inst. The comparators read the two as equal.

The 200 cells without golden in which ours writes an object the base does
not write break down by the base's exit status: 158 where the base died or
exited 4, and 42 where it exited 0. The 42 are all package lets, which
Surelog rejects (UH0701).

## The rows at the end

| row | converted | first difference left | mechanism |
|---|---|---|---|
| yosys_issues issue_3960 | yes, both modes (STRICT_EQUAL, keys 0/0) | - | A: elabTaskEveryScope846 + genRegionAlwaysListed846 |
| yosys_issues issue_3773 v2 | no (0/1) | as in step 0 | C, not taken |
| sv_elab_issues issue_78 v0 | no (1/2) | as in step 0 | B, not taken |
| sv_elab_issues issue_240 h0 | no (2/1) | as in step 0 | D |
| slang_issues issue_1883 | no (2/4) | as in step 0 | E (pass 845's ground) |
| slang_issues issue_995 | no (7/0) | as in step 0 | F |
| slang_issues issue_2057 | no (5/7) | as in step 0 | H |
| sv_elab_issues issue_191 r35, issue_289 | no (9/8) | as in step 0 | G |
| slang_issues issue_2029 | no (19/6, exit 4) | as in step 0 | L |
| slang_issues issue_1152 | no (16/12) | as in step 0 | I |
| sv_elab_issues issue_67 | no (36/0) | as in step 0 | J |
| slang_issues issue_565 | no (15/32) | as in step 0 | K |

The crash fix needed five laws, because the crash cell's grid showed five
distinct golden rules in the let body and its use. Mechanism A needed two.
That is seven laws, over the four the brief allows for the rows; the
reviewer should split them if that is wanted. Every law has its own switch,
and `R11U846_OFF=1` gives the base's database on all 84 case runs (dumps
compared without their header line, exit statuses equal, crashes
included).

## Movers predicted before the gate

- probe stage: the 39 new cases of tests/probe/r11u846repro, all fresh
  rows (all STRICT_EQUAL, both views, on the final binary). Also pass 840's
  78 fresh cases (r11u840repro, v11u840repro), which belong to the base.
- uhdm2rtlil stage: CONVERSION of yosys_issues issue_3960 in both modes
  (mine). CONVERSION of slang_issues issue_1126 in both modes (pass 840,
  the base's).
- content only: rows with an elaboration system task in a module or
  interface body, or an explicit generate region holding no generate item
  (elaborated `Elab_tasks`, the gen_region). Rows with a let whose body
  reads a formal in parentheses or under a select, or whose use is in
  another scope. Earlgrey_f49474bc, the base's.
- regressions: none. None of 1069 probe cases with a let, an elaboration
  task or a generate region outside this pass moves, byte for byte against
  the base in both views.

## Residues

- `cases/L/l18_gen_call`: a let of the module called inside a generate
  block. Golden keeps a func_call in the definition view. Ours expands it.
- `cases/L/l15_pkg_par`, `l16_pkg_lit`, `l25_pkg_par_nested`: package lets.
  Surelog rejects them (UH0701), so there is no golden.
  `pkgLetCastWidthBind846` removes the exit 4 (l25: exit 4 with the switch
  set, as on the base).
- `cases/L/l26_sel_default_port`: a let at a port connection (see above).

This README records the implementer's run only. An independent verifier
(v11u846) is the master's call. The gate's results are given in the
implementer's report.

## The laws

### § letFormalReadByName846 (R11U846_LETFORMAL_OFF) -- the crash

The function every let-formal read goes through is the let-formal arm of the
Invalid case (ExprEmit.cpp, `letDeclScope`) and its selects.  Golden's rule:
in a let_decl body a read of a formal is the formal, named by the written
identifier, whatever slang bound it to (unbound: `badExpr`; bound to its
default; the actual of a nested let's formal), and a select written on a
formal is a select named by the formal.  The rule is read from the
written syntax (`letFormalIdent846`, `letFormalSelName846`), so a read in
parentheses, a cast's operand, a sign cast, a select of a default, and a
let called inside a let's body reach it.  At a use, Surelog's clone
(§ letCallClonesBody514) substitutes the actuals the call WRITES (a
defaulted formal stays the formal; a written literal is compiled from its
text), and an actual of a let called inside another let's body takes the
outer call's argument (the call is found from the outer body's syntax).

### § letCloneCallScope846 (R11U846_LETCLONESCOPE_OFF)

The clone of a let body at a call is named in the call's scope: every full
name the let_decl wrote under `<scope>.<let>` reads `<call scope>` (golden
l05 `part_select x (work@top.x)` at the module's assign, `work@top.f.x` in a
function).  One site: after `cloneLetBodySubst514`, the one writer of the
clone (shared now by the call arm and by a let called in a let body).

### § letCastNameUnsupported846 (R11U846_LETCASTNAME_OFF)

A cast in a let body whose casting type is a bare name (`P'(x)`, `t_t'(x)`)
gets Surelog's placeholder `unsupported_typespec` named by the name, at the
one place every cast arm attaches its typespec (before the ref_typespec).
The same cast in a module body binds the parameter / typedef (l20, l24).

### § letDefaultNoFold846 (R11U846_LETDEFAULTNOFOLD_OFF)

The elaborated cont_assign reduction (`tryFoldConst`, Surelog's
writeCont_assign reduce) does not fold an expansion that reads a let
formal left to its default: the clone keeps the formal's name and the
reduction cannot resolve it (golden l21, l22); a written literal folds as
before (l23).

### § pkgLetCastWidthBind846 (R11U846_PKGLETWIDTH_OFF)

A size cast in a package let's body (`P'(x)` with `P` of the package)
binds its width in the package (slang binds it in the calling module and
reported "unsupported"; exit 4).  Surelog rejects every package let
(UH0701): no golden, the law only removes the exit 4 (residue cases l15,
l16).

### § elabTaskEveryScope846 (R11U846_ELABTASK_OFF)

UhdmWriter writes `Elab_tasks(getElabSysCalls())` on every instance it
writes (module_inst and interface_inst, both views), one object per
written task shared by every instance of the definition: the task of a
module body, of a generate region, of an interface body; the gen_scope arm
already existed and now goes through the same writer (`elabTaskCall846`),
which also writes the `@@BAD_SYMBOL@@` argument when the first argument is
not a string literal (golden e06, e07: the base wrote none in a generate
block).

### § genRegionAlwaysListed846 (R11U846_GENREGIONALWAYS_OFF)

compileGenStmt(paGenerate_region) makes a gen_region for every explicit
`generate ... endgenerate` of a module, with an empty begin when no item
inside emits a generate statement (an empty region, a genvar only, elab
tasks only); an interface's empty region has none (e10, equal on the
base).  Placed in source order among the regions the definition lists.
