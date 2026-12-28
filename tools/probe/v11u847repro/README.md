# Pass 847, verifier (v11u847repro)

Base: the pushed head 85795e2661 with the implementer's patch moved onto it by
the master (`git apply -3`, no conflict). Base binary: the build of exactly
the base's sources (`pristine`); the implementer's binary on this base:
`rebased`; the verified binary: `verified`. Direction everywhere: LHS, `<`,
`-`, A = golden (Surelog v2.3); RHS, `>`, `+`, B = ours. Equality: uhdm-cmp,
then the strict comparator, collection on. Every cell is run in both views
(default and `-elabuhdm` / `--elabuhdm`). Grid generators and readers:
`bin/` (gen_y.py, gen_d.py, gen_i.py, gen_n.py; binds.py lists the object
every reference to a named declaration binds; ytab2.py prints the table
below; newlines.py lists the dump lines a binary writes at a place where
golden and the base write something else).

## Verdicts

| law | verdict |
|---|---|
| § elabSigUnrangedTdListing847 | ACCEPT-WITH-FIX: at a net the law bound the package's listing object and the net arm then re-parented that listing at the net (a parent golden does not write: package `pk` in golden, `logic_net dv` in ours; $unit: the design in golden). Fixed by § elabNetListingKeepsParent847v. Extended by § elabNetRangedListing847v (a gap: a body net binds the listing ranged or not). |
| § qualPkgTdDeclListing847 | ACCEPT |
| § leadRangedDelayAtHash847 | ACCEPT-WITH-FIX: its column arithmetic is not golden's rule. Golden starts the operation at the `##` token for every leading delay (`## [1:2]`, `##[ 1:2]`, `##/*c*/[1:2]`, `##` and the range on two lines, `##[*]`, `##[2:2]`, `##[0:2]`, `##[1:$]`); the law fired on `## [1:2]` and `##/*c*/[1:2]` and wrote a third column golden does not write (base 28, law 27, golden 26). Fixed by § leadDelayAtHashToken847v, which reads the token from the syntax at both arms (the single-element arm of this law and the nested arm of seqNestLeadingDelay406v, where the same arithmetic stands: the rule was written twice). |
| § iffCondOwnCopy847 | ACCEPT |

The verifier's laws (switches `R11V847_<X>_OFF`, `R11V847_OFF` drops all
five; the last two came back from the landing check, section 7):

- § elabNetListingKeepsParent847v (`R11V847_NETLISTPARENT_OFF`,
  src/ModuleEmit.cpp, the net arm's `ts->VpiParent(n)`): the listing object
  § elabSigUnrangedTdListing847 binds is not re-parented at the net.
- § elabNetRangedListing847v (`R11V847_NETRANGED_OFF`, the clone arm's
  predicate): a body net (not a port) typed by a package logic typedef binds
  the listing ranged or not (golden `wire pk::t_t dv` with `logic [3:0]`
  binds `pk::t_t`, n01; the variable `pk::t_t dv` binds the copy, n02; the
  $unit ranged net keeps the copy, n03; a ranged port's elaborated variable
  binds the copy, Y/port_LR_Q).
- § leadDelayAtHashToken847v (`R11V847_LEADHASHTOKEN_OFF`,
  emitAssertionExpr's SequenceConcat arm): one element after a leading `##`
  (a DelayedSequenceExpr with no first operand) starts at the `##` token.
- § ndaLhsListingCopy847v (`R11V847_NDALHSCOPY_OFF`, emitContAssigns'
  net-declaration cell and the pending left-side typespecs after the top
  walk): the fresh left side of a net declaration assignment, when the net
  binds the listing, binds a copy of it (section 7).
- § unitNetAbstains847v (`R11V847_UNITNET_OFF`, the clone arm's
  predicate): a body net of a $unit typedef keeps the base's binding
  (section 7).

## 1. The merge and the switches

- Implementer's 81 cells (63 gate cases, 18 residues) on pristine and
  rebased, both views: per view 25 `name`, 5 `depth`, 3 `col` and 1 CMP_FAIL
  (t54) become STRICT_EQUAL; every other cell keeps its verdict.
  Reproduced. Four of the nine "abstentions" are NOT base bytes: t16, t20,
  t41, t48 move (the law reaches them; the binding becomes golden's, the
  cell stays not equal elsewhere: gp/gn dump lines t16 13/7, t20 33/27,
  t41 13/11, t48 17/11). The CLAUSES lines were rewritten to say so.
- Targets (tests/sweep.sh --corpus uhdm2rtlil --filter, both modes): base
  16 STRICT_NOTEQUAL; rebased 8 CONVERSION (issue_5533 h0, h1, issue_1283,
  issue_1725, each mode), 8 STRICT_NOTEQUAL.
- Switch-off identity on 713 cells x 2 views (implementer's and mine):
  `R11U847_OFF=1` = pristine bytes 1426/1426; every switch of both passes
  set = pristine bytes 1426/1426; `R11V847_OFF=1` = rebased bytes
  1426/1426 (re-measured on the verified binary: see the gate section).

| target (both modes) | base strict | first difference | keys G/S base | rebased | verified |
|---|---|---|---|---|---|
| yosys_issues/issue_5533 h0 | name | elaborated d, q bind a bare copy `yn_t` for `misc_types::yn_t` | 1/3 | EQUAL 0/0 | EQUAL |
| yosys_issues/issue_5533 h1 | name | the same, `types::yn_t` | 1/3 | EQUAL 0/0 | EQUAL |
| slang_issues/issue_1283 | col | the operation of `##[1:5] b` starts at the `[`+1 | 3/3 | EQUAL 2/2 (parent names only, item e) | EQUAL |
| slang_issues/issue_1725 | depth | the outer iff operation shares the inner condition | 4/0 | EQUAL 0/0 | EQUAL |
| slang_issues/issue_329 | col | macro token-paste columns | 6/6 | same | same |
| sv_tests/preproc_test_8 | endcol | macro defined inside an expansion | 2/2 | same | same |
| sv_tests/isunknown_function | type | `$isunknown(p)` operand typespec | 0/16 | same | same |
| sv_tests/unpacked-structures-members-default-value | type | `p1.lo` not folded to the member default | 4/2 | same | same |

## 2. One question: which object does a declaration typed by a typedef name bind

Held-out grid Y (gen_y.py, 532 cells, both views): 14 declaration kinds x 8
typedef kinds x 5 written forms. Typedef kinds: L `logic`, LR `logic [3:0]`,
B `bit`, I `int`, E `enum logic [1:0]`, SP `struct packed`, AA a typedef of a
typedef, ST `string`. Forms: Q `pk::T`, W bare after `import pk::*`, N bare
after `import pk::T`, X `px::T` through `export pk::T`, U a $unit typedef.
Golden's answer per cell (both views read the same table): L the package's
listing object, C a bare copy at the typedef, CL the definition view binds the
listing and the elaborated view the copy, D an object placed at the
declaration, DL both, u a $unit name, `-` not read (class properties: read
by verdict). Mark after the verified binary: `+` the base was wrong and is
golden's now, `*` both wrong, `~` binding golden's now but the base's was
another wrong one, none: the base was right and stays right. No cell is
marked base-right-and-wrong-after.

    decl    AA                B                 E                 I                 LR                L                 SP                ST
            Q W N X U         Q W N X U         Q W N X U         Q W N X U         Q W N X U         Q W N X U         Q W N X U         Q W N X U
    port    L*  L*  L*  L*  u*  L+  CL* CL* L+  u   L   L   L   L   u   L+  CL* CL* L+  u   CL  CL  CL  CL  u   L+  CL  CL  L+  u   L   L   L   L   u   .   .   .   .   .
    var     L*  L*  L*  L*  u   L+  L   L   L+  u   L   L   L   L   u   L+  L   L   L+  u   CL  CL  CL  CL  u   L+  L   L   L+  u   L   L   L   L   u   L+  L   L   L+  u
    net     L*  L*  L*  L*  u   .   .   .   .   .   L   L   L   L   u   .   .   .   .   .   L+  L   L   L+  u   L+  L   L   L+  u   L   L   L   L   u   .   .   .   .   .
    param   L*  L*  L*  L*  u*  L   C   C   L   u   L   L   L   L   u   L   C   C   L   u   L   C   C   L   u   L   C   C   L   u   L   L   L   L   u   L*  C*  C*  L*  u*
    ret     L   L   L   L*  u*  L   C   C   L*  u   L   L   L   L   u   L   C   C   L*  u   L   C   C   L*  u   L   C   C   L*  u   L   L   L   L   u   L   C   C   L*  u
    formal  D   D*  D*  D*  D   D   D   D   D*  D   D   D   D   D*  D   D   D   D   D*  D   D   D   D   D*  D   D   D   D   D*  D   D   D   D   D*  D   D*  D*  D*  D*  D*
    flocal  L+  L*  L*  L~  u*  L+  C   C   L+  u   L   L   L   L   u   L+  C   C   L+  u   L+  C   C   L+  u   L+  C   C   L+  u   L   L   L   L   u   L+  C   C   L+  u
    blocal  L   L   L   L*  u   L+  C   C   L+  u   L   L   L   L   u   L+  C   C   L+  u   L+  C   C   L+  u   L+  C   C   L+  u   L   L   L   L   u   L+  C   C   L+  u
    member  L   L   L   L*  u   L   C   C   L   u   L   L   L   L   u   L   C   C   L   u   L   C   C   L   u   L   C   C   L   u   L   L   L   L   u   L   C   C   L   u
    genfor  L   DL  DL  L*  u   L~  DL+ DL+ L~  u   L   DL  DL  L   u   L*  DL* DL* L*  u*  CL  CD  CD  CL  u   L+  DL+ DL+ L+  u   L   DL  DL  L   u   L*  DL* DL* L*  u*
    genif   L   DL  DL  L*  u   L~  DL+ DL+ L~  u   L   DL  DL  L   u   L*  DL* DL* L*  u*  CL  CD  CD  CL  u   L+  DL+ DL+ L+  u   L   DL  DL  L   u   L*  DL* DL* L*  u*
    iface   L   L   L   L*  u   L   L   L   L   u   L   L   L   L   u   L   L   L   L   u   CL  CL  CL  CL  u   L+  L+  L+  L+  u   L   L   L   L   u   L   L   L   L   u
    pkgvar  L*  L*  L*  L*  .   L*  L*  L*  L*  .   L   L   L   L   .   L*  L*  L*  L*  .   CL  CL  CL  CL  .   L*  L*  L*  L*  .   L   L   L   L   .   L   L   L   L   .

(class properties, `cprop`: the ten Q/X cells of B, I, LR, L, ST convert;
the other 30 keep the base's verdict.)

Golden's rule as one statement:

1. An enum or struct typedef: the listing, every declaration, every form.
2. A formal argument: an object of its own at the formal (D), every form.
3. Written `pk::T` (or `px::T` through an export): the listing, except the
   ELABORATED VARIABLE of a ranged bit/logic typedef (port variable, module
   or generate variable), which binds the copy; a body net binds the listing
   ranged or not.
4. Written bare after an import (wildcard or named): an elaborated signal
   (variable, net, interface variable, the elaborated generate variable)
   binds the listing unless it is a variable of a ranged typedef (copy); a
   declaration Surelog compiles (parameter, function return, subroutine and
   block local, struct member, the definition view of a generate variable)
   binds the copy.

Coverage on grid Y (cells where golden's binding differs from the base's):
70 reached (`+` 55, class properties 10, `~` 5), 92 not reached (`*`):
35 typedef-of-a-typedef cells (our package listing of `t_t` differs first:
another mechanism, t49), 12 package variables (golden's package structure
differs first, t59), 12 return/formal through an export (`px::T`: the
return's law is retPkgQualTdNoAlias196, which reads `pk::` only), 4 string
formals, 5 string parameters, 4 two-state ports after an import
(uhdm-cmp not equal first), and 20 GAP cells inside the laws' own domain:
the generate variable of an `int` or `string` typedef in every form
(genLocalVarClass mints a fresh typespec; t50).

How many functions decide it: the listing-or-copy decision for one
declaration is taken in at least nine places (emitInstance's clone arm,
emitInterfaceInstance's arm, materializeDefNetTs, the port clones
portVectorTypedefClone / emitTopPorts / emitPorts, emitGenScopes with
genLocalVarClass, bareScalarTypedefVarTs's LAW S walk, emitTaskFuncs's
body-local clone, importCloneBareTdAlias16, makeParamTs). The pass adds its
two predicates at five call sites in four functions. They are two clauses
of the one rule above (clause 3 for elaborated signals, clauses 3 and 4 for
compiled declarations) and could be one function of (declaration kind,
written form, typedef shape) consulted at every site; this pass does not
make that change (it would move every site's bytes at once and needs its own
gate), and the verifier's net clause is written at the same predicate as the
implementer's elaborated-signal clause.

### The nine abstentions, by place

| cell | golden | base | pass | boundary or gap |
|---|---|---|---|---|
| t12 `function pk::t_t f(pk::t_t a)` | return and formal bind the object at the formal (`pk::t_t` 6:32-6:36) in the definition view; the elaborated function's formal binds it too | the definition view is golden's; the elaborated formal binds a copy `t_t` 6:32-6:39 | base bytes | gap of the elaborated formal's site (another function), not these laws' |
| t16 `wire pk::t_t w` | listing `pk::t_t`, its end set to the net's written type (6:15), unparented | a copy `t_t` | listing bound (end 2:16): toward golden | reached; residue: the listing's end, vpiNetType |
| t20 `typedef reg` | listing; the elaborated object is a logic_var | copy, logic_net | listing, logic_net | reached; residue: the object kind |
| t41 interface importing the package | listing | copy | listing | reached; residue elsewhere |
| t48 `string` | listing | copy | listing | reached; residue: an unparented copy from another site |
| t49 typedef of a typedef | listing `pk::t_t` placed at the first typedef (2:11) | copy `t_t` 3:11 | base bytes | gap: our package listing of an alias of an alias differs first |
| t50 `int` generate variable | listing `pk::t_t` | fresh `int_typespec` 7:5 | base bytes | gap (genLocalVarClass) |
| t53 `real` | listing in both views | copy (definition), fresh `real_typespec` 6:3 (elaborated) | base bytes | gap (the real_var arm: § unitRealTdElabShares245 shares only a $unit real typedef) |
| t59 package variable | package structure differs first (uhdm-cmp) | | base bytes | another mechanism |

### The master's y01 to y04 (base / rebased / verified, both views)

| cell | base | rebased | verified |
|---|---|---|---|
| y01 | STRICT_NOTEQUAL fullname, 75 lines | same bytes | same bytes |
| y02 | STRICT_EQUAL | same bytes | same bytes |
| y03 | STRICT_NOTEQUAL depth | STRICT_EQUAL | STRICT_EQUAL (same bytes as rebased) |
| y04 | CMP_FAIL, 8 lines | same bytes | same bytes |

y01 stands outside both laws: its typedefs are ranged (`logic [3:0]`, an
alias of it, an enum); the differences are the typedef of a typedef through
an export (golden's `logic_typespec (tb::alias_t)` placed at ta's typedef,
line 1, ours `(alias_t)` at line 2), a module-qualified ref name
(`work@y01.tb::alias_t`) and the function's return and formal written bare
after a header import (golden: the listing of line 1 / an object at the
formal; ours a copy at line 6): the AA column and the export rows of the
table above, none of which this pass reaches.

## 3. The two small laws

Grid D (gen_d.py and four added cells; 50 cells, both views). Golden starts a
leading delay's operation at the `##` token in every cell where it has one.
On the verified binary: 30 cells STRICT_EQUAL; the law plus the fix converts
w01, w02, w04, w09-w11, w13-w17, w20, w23, w28, w32-w35, w41-w43 (implementer
alone: w01 w09-w11 w13-w17 w20 w28 w33, and w02/w32/w41/w42 moved to a
column golden does not write); w03 w05-w07 w21 w22 w24 w27 w29 w36-w38 w44
w46 stay uhdm-cmp not equal on another field (the operation's shape),
their start now golden's. w12 `first_match(##[1:2] b)` and w45
`first_match(a ##1 b)`: base, rebased and verified all exit 3 (`slang-uhdm:
error: vector::_M_range_check: __n (which is 1) >= this->size() (which is
1)`): a failure of the base on legal SystemVerilog, not this pass's; recorded
for the master.

Grid I (gen_i.py, 24 cells, both views): names, selects, operations, a
call, a literal, hierarchical names, `x or y iff c`, `x iff c or y`, two
iffs, a comma list, edges, `always`, `always_ff`, a clocking block event,
a property's and a sequence's clocking event, a task, a generate loop, a
`wait` beside: all 22 cells with an outer iff operation become
STRICT_EQUAL; the two edge cells keep their bytes. On `@(clk iff 1'b1)`
golden holds two constants (the inner one unparented); ours now two, both
parented (the base held one).

## 4. Neighbours

The law index names 55 laws at the functions the pass touches (the clone
arms, the typedef walk, the body-local clone, the SequenceConcat arm,
emitEventExpr); their 81 pass directories hold 3096 gate cases. Every probe
case of the gate (both views as the harness runs them) is compared byte for
byte with the control by the content scan; the moved ones are read below.

## 5. Comparator question and the rows left

(e) issue_1283: the objects are the two `property_decl` (q1, q2) listed
under the definition module of `uhdmallModules`. Field: vpiParent. Golden's
points at the ELABORATED top `module_inst` (named `work@top`, id 156 of
golden), ours at the definition `module_inst` (no vpiName). Both
comparators read the pair equal because neither reads that field by
identity: uhdm-cmp does not compare vpiParent, the strict comparator's
verdict runs with `--parent 0`; `--parent 1` (presence) and `--parent 2`
(kind) read equal; only `--parent 3` (kind and name) reads STRICT_NOTEQUAL
parent (4 objects). The same on base, rebased and verified. Not changed in
this pass.

(h) Rows left, golden's rule on a minimal source (next pass's ground):
- issue_329: the columns of a parameter, its param_assign and constant
  written through a macro whose body pastes the actual (`` a``b ``): golden
  places them 2 columns left of ours (12:23 against 12:25).
- preproc_test_8: a continuous assignment written by a macro that a macro
  expansion defined ends 2 columns later in golden (12:19 against 12:17).
- isunknown_function: `parameter [3:0] p; assign u = $isunknown(p);` the
  operand's typespec is an `int_typespec` at the parameter's packed range
  (2:13-2:18) in golden, a fresh `logic_typespec [3:0]` in ours (p01 against
  p03, where p is not read and the cell is equal).
- unpacked-structures-members-default-value: `assign o = p1.lo;` with
  member default `lo = c`: golden's elaborated cont_assign holds the folded
  constant `4'h5` at the default's place (4:20) where ours holds the
  hier_path `p1.lo` (s01).

## 6. Gate

Prediction (written before the run; base = the pushed head, whose baselines
hold passes 840, 842 and 844):
- probe: the implementer's 7 conversions (a14, d05, h29, vi07, r11u209repro
  LV/l14, r11u284repro A/b05_func_local, r11v140repro mdi/m03_typedef_decl)
  and 3 changes (w9b, x01, r10sd5repro v6_no_import_control) if their
  baseline rows are as on the implementer's base; possibly more cases that
  hold a body net typed by a ranged package typedef or a leading delay with
  a blank, a comment or `[*]` (unnamed: conversions or changes toward
  golden); fresh: the implementer's 63 + this pass's 116 = 179;
  regressions 0.
- uhdm2rtlil: 8 conversions (issue_5533 h0, h1, issue_1283, issue_1725, each
  mode); regressions 0.
- surelog: no mover predicted (an assertion with a leading `## [` or `##[*]`
  or a body net of a ranged package typedef could move toward golden).
- svtests: possibly chapter-16 rows with a leading unbounded or blank delay
  (conversions or changes); regressions 0.

Result (`tests/sweep.sh --corpus "probe surelog uhdm2rtlil svtests"` on
the verified binary, exit 0, golden cache 18895 of 18896):

    probe       regressions=0 conversions=7 changes=3 only-fresh=179 only-committed=0
    surelog     regressions=0 conversions=0 changes=0 only-fresh=0 only-committed=0
    uhdm2rtlil  regressions=0 conversions=8 changes=0 only-fresh=0 only-committed=0
    svtests     regressions=0 conversions=0 changes=0

The movers are the predicted ones, no more: the 7 probe conversions and 3
changes named above, the 8 uhdm2rtlil conversions; the "possibly" movers of
the surelog and sv-tests stages did not occur. No SLANG_CRASH; one sv-tests
TIMEOUT (uvm_tb_build_ss_tb.sv, as in the baseline).

Content scan against the control of the pushed head (strict comparator,
73935 rows): 73733 STRICT_EQUAL, 179 ONLY_SWEEP (the fresh cases), 23 moved:
- the 10 probe movers of the gate and the 8 target rows (as above);
- r11u119repro grid/g1/a22_intalias_init (verdict kept, STRICT_NOTEQUAL
  endline): dump lines against golden 23 -> 18 (default), 25 -> 22 (elab),
  no object added or removed against golden, toward golden;
- v11u243repro cases/C/c07_qual (STRICT_NOTEQUAL line kept): 64 -> 36,
  84 -> 42, no object added against golden;
- surelog Verilator/t_package.v default (CMP_NOTEQUAL decompile kept): the
  one change is an unparented `int_typespec package_type_t 13:12` golden
  does not hold, now not written (keys golden-only/ours-only 6/11 -> 6/10);
- RAW_STRICT_EQUAL r11u123canon arms/t07_nested_struct_dag16 (dumps
  identical to the base's) and sv-tests tnoc (raw walk equal, not exported
  here): byte layout only.
On every moved row and every cell: 0 objects added that golden lacks
(placed.py, idnew.py), 0 removed that golden holds, 0 cells right before and
wrong after, 0 cells that die. No independent agent verified the verifier's
three laws.

## 7. Back from the landing check: a net with an initializer

The master's landing check read N/n16_netinit (`wire pk::t_t dv = 4'h3;`,
ranged package typedef) further from golden than the base: 25 objects in
golden and the base, 21 under the first verified patch; the unranged n21 and
n22 the same way. The cause: golden writes a COPY of the listing that the
first patch did not write (the base wrote a misnamed one at the wrong net).

Is the rule written twice? No. The listing-or-copy decision for an
elaborated body net is one predicate at one site (emitInstance's clone arm:
the implementer's unranged clause and § elabNetRangedListing847v's net
clause are two disjuncts of it); the interface arm (emitInterfaceInstance)
calls the implementer's predicate function for interface variables and does
not reach nets (NI i13, i22: base bytes). The left side of the net's
declaration assignment had no rule of its own: it took makeTypespec's shared
object, which is now the listing the net binds. The new law decides it once,
keyed on what the predicate bound.

Grid NI (bin/gen_ni.py, 36 cells, both views; read with bin/tsref.cpp, which
prints every ref_typespec with the id of its parent and of the object it
binds). Golden, per cell, for the three net objects of `wire T dv = init;`
(the definition's net, the elaborated net, the cell's fresh left side):

| initializer | definition and elaborated net | left side | the listing's parent |
|---|---|---|---|
| a literal or a parameter (i01 i02 i05 i06 i07 i08 i23 i31 i33 i35) | the listing | a copy of the listing, parented at the left side's ref_typespec | none |
| an operation, folded or not (i09 i26 i27 i28 i29 i32 i36) | the listing | a copy, unparented | the package |
| an operation and a written `assign` onto the net (i30) | the listing | a copy, unparented | none |
| a net (i10 i21) | the listing | the module's net itself | none |

The copy: name `pk::t_t`, instance the package, the listing's start and
range with its two constants, the end of the net's written type (golden's
listing carries the same end; ours runs through the initializer: the
residue). The same for `tri`, `wand`, two nets in one declaration (one copy,
at the initialized net), two initializers (a copy each), every instance, a
type written through an export. A variable with an initializer (i14, i15)
has no declaration assignment: it binds the listing unranged, the copy
ranged (i15 converts under § elabSigUnrangedTdListing847). Golden writes the
copy also at a generate or interface net, a bare imported name, a
module-local typedef and a packed struct (i12 i13 i16 i18 i17): those nets
are not this pass's (base bytes, residue). The delay `wire pk::t_t #1 dv =
4'h3;` is legal (A.2.1.3 net_declaration: data_type_or_implicit then
delay3) and slang rejects it (`expected ';'`): not measured.

The $unit net (n05, i04): golden binds the listing at the elaborated net
too, but a later site of ours rebinds that net to an alias copy, so the
implementer's law only moved the copy within the weakly referenced list
(i04 elaborated view: dump lines against golden 11 on the base, 31 under the
first verified patch). § unitNetAbstains847v keeps the base's arm there.

Delivered: the copy written right (option 1), in emitContAssigns and the
pending left-side loop; the $unit net abstains.

Measures (verified2 binary, both views, 58 N and NI cells):
- every N and NI cell at or nearer golden than the base by dump lines, no
  cell further; by object keys (golden-only/ours-only) and by place
  (placed.py, idnew.py): 0 objects added that golden lacks, 0 removed that
  golden holds; no run dies (i11 is the slang rejection above, base and
  patched alike).
- n16: objects golden/base/ours 25/25/25 (default), 26/26/26 (elaborated);
  keys 3/3 -> 0/0; dump lines 21 -> 9 and 59 -> 9 (left: the listing's end
  5:25 against 5:15, and vpiNetType on the definition's net).
- n21: 16/16/16 and 17/17/17; keys 2/2 -> 0/0; lines 17 -> 7, 21 -> 7.
- n22: 20/21/20 and 21/22/21; keys 2/3 -> 0/0; lines 26 -> 16, 32 -> 16.
- over the 749 cells of both passes x 2 views: the two new switches off =
  the first verified binary's bytes 1498/1498; `R11U847_OFF=1` = base
  bytes 1498/1498; `R11V847_OFF=1` = the implementer's bytes 1498/1498.
  The cells that move against the first verified binary: the N and NI
  cells with an initializer, n05, i04, Y/net_L_U (base bytes again).

Prediction for the second gate: the 7 probe conversions and 3 changes and
the 8 uhdm2rtlil conversions of the first gate stand; fresh probe cases 182
(179 + NI i14 i15 i20); surelog and sv-tests: no mover predicted (a body
net of a package typedef with an initializer would move toward golden);
regressions 0.

Second gate (`tests/sweep.sh --corpus "probe surelog uhdm2rtlil svtests"`
on the verified2 binary, exit 0, golden cache 18895 of 18896):

    probe       regressions=0 conversions=7 changes=3 only-fresh=182 only-committed=0
    surelog     regressions=0 conversions=0 changes=0 only-fresh=0 only-committed=0
    uhdm2rtlil  regressions=0 conversions=8 changes=0 only-fresh=0 only-committed=0
    svtests     regressions=0 conversions=0 changes=0

The movers are the predicted ones. No SLANG_CRASH; the one sv-tests
TIMEOUT of the baseline. Content scan against the same control: 73733
STRICT_EQUAL, 182 ONLY_SWEEP, the same 23 moved rows as the first scan; 21
of them byte-identical to the first gate's databases. The two others:
sv-tests tnoc (RAW_STRICT_EQUAL against the control in both scans, byte
layout) and r11v67repro grid/w9b, whose `wire us_t x17` is a $unit net that
§ unitNetAbstains847v returns to the base's arm: dump lines against golden
48 (base) / 35 (first verified) / 37 (now), object keys golden-only/ours-only
7/15 -> 7/13 (default) and 7/13 -> 7/11 (elaborated), nothing added by
place, strict verdict name as in the first gate.

## Landing check (master, land-change 1a)

The second verified patch applied on the head, which holds task 848
above the verifier's base: the merge was clean, the four emitter sources
read as in the verifier's tree and `src/law/LawState.h` holds both
passes' state. The tree's build is the landing binary. Base binary: the
build of the head.

The first verified patch did not pass this check: on N/n16_netinit
(`wire pk::t_t dv = 4'h3;`) it left out the copy of the listing that
golden writes and the base wrote, and the cell stood further from golden
(section 7 is the verifier's answer). The numbers below are those of the
second patch.

- 233 held-out cells of earlier landings (231 with a golden in the
  elaborated view): every one keeps the base's bytes in both views, and
  so do the landing cells of the two landings before this one.
- The master's cells (`landing/z01` to `z04`, written before the
  implementer's report was read). z03 (an interface with a clocking
  block read from a module) goes from a strict difference in depth to
  STRICT_EQUAL in both views. z01 (typedefs reached through an import
  and an export), z02 (names pasted by macros) and z04 (a struct with
  member defaults read by system functions) keep the base's bytes: z02
  is STRICT_EQUAL, z01 differs in a full name, z04 is not equal in
  structure (8 dump lines).
- The pass's own 277 cells, in both views and again as one compilation
  unit. Of the 182 gate cases 134 go from a strict difference to
  STRICT_EQUAL, one from a structural difference to STRICT_EQUAL, 46
  were equal and keep their bytes, one is equal with other bytes. Of the
  residue cells none stands further from golden than on the base by
  dump lines. One reached key stands above the base's count
  (I/iv22_lit, a constant under an operation): by place it is golden's
  object (golden-only 1 -> 0, nothing past golden). N/n16_netinit reads
  21 -> 9 dump lines in the definition view and 59 -> 9 elaborated,
  n21 17 -> 7 and 21 -> 7, n22 26 -> 16 and 32 -> 16.
- D/w12_fm and D/w45_fmseq (`first_match` in a property) write no
  database on the base and none now: the export ends with exit status 5
  on both binaries. The pass does not cause it and does not fix it: the
  next pass on assertions owes the fix.
- Every `dut.sv` under `tools/probe` on the landing binary, in both
  views: no run ends by a signal or an exception that the base's run
  does not end by.

### The landing gate

One gate for this pass and pass 845 above it, on the landing binary,
all five stages, exit 0:

    probe       regressions=0 conversions=7 changes=3 only-fresh=285 only-committed=0
    surelog     regressions=0 conversions=0 changes=0 only-fresh=0 only-committed=0
    uhdm2rtlil  regressions=0 conversions=10 changes=0 only-fresh=0 only-committed=0
    downstream  regressions=0
    svtests     regressions=0 conversions=0 changes=0

This pass's part: the 7 probe conversions, the 3 probe changes, 182 of
the fresh probe cases and 8 of the uhdm2rtlil conversions
(slang_issues issue_1283 and issue_1725, yosys_issues issue_5533 h0
and h1, both modes). Content scan against the control sweep of the
head: beside the fresh cases, 21 rows of this pass moved content, the
ones the verifier's two scans named (the ten probe movers,
r11u119repro grid/g1/a22_intalias_init, v11u243repro C/c07_qual,
Verilator/t_package.v in the default mode and the four converted
tests in both modes), each read against its golden in sections 5
and 7. Eight sv-tests rows differ by path only, as in every scan. No
row reads SLANG_CRASH.
