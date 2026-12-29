# Pass 854 (implementer): structural nested uhdm2rtlil rows left by passes 846 and 850

Direction in every diff: LHS, `-`, `<`, golden = Surelog v2.3; RHS, `+`, `>` = ours.
Base: the master's scratch commit 8367cab0c3 (pushed head 6d65b4ec8a plus
passes 846, 843, 851 as verified and pass 850 as its implementer delivered
it); base binary `pristine.bin`, the build of exactly that tree.

## Step 0 (written before any source edit)

### The rows on the base binary, both modes

Each row run with the `slang:` line of its `cmds.txt` (control sweep
base845) from the test's directory, our binary `pristine.bin`; golden the
cache directory the same file names.  `default` = `--single-unit`,
`testflags` = `--single-unit --nobuiltin`.  Exit status of ours / of
`uhdm-dump`, the chain's verdict (uhdm-cmp, then the strict comparator),
object keys (`idlist23`: kind, name, line:col, parent kind and name, as a
multiset) only golden has / only ours has.  Both modes read the same on
every row.

| row | exit (ours / dump) | verdict | keys g-only / ours-only | first difference |
|---|---|---|---|---|
| sv_elab_issues issue_240 h0 | 0 / 0 | CMP_FAIL | 2 / 1 | elaborated `array_var gen[0].mem` lacks golden's `attribute ram_block` (unparented); then the hier_path `gen[0].mem[addr]` on a left side: golden 16:5-16:8, ours 16:5-16:21; its bit_select golden 16:16-16:20 named `gen[0].mem[addr]`, ours 16:12-16:21 `work@top.gen[0].mem[addr].mem` |
| slang_issues issue_995 | 0 / 0 | CMP_FAIL | 7 / 0 | `typedef struct packed signed {int a, b;} int64;` in an always_comb's begin: golden's begin lists the struct_typespec (unparented) with its members in vpiTypedef, ours lists nothing (the variables' unsupported_typespec already agrees) |
| slang_issues issue_2057 | 0 / 0 | CMP_FAIL | 5 / 7 | the ref_typespec of a `property`-typed formal (`property q`) of a property_decl: golden's has no actual, ours a logic_typespec it mints (2 objects); the other keys are the parents of the cover/assert/property_decl (golden the elaborated module_inst `work@top`, ours unnamed), which no comparator reads |
| slang_issues issue_329 | 0 / 0 | STRICT_NOTEQUAL col | 6 / 6 | `parameter integer `WP(``port``) = 1` in a macro: the pasted name `x_width` golden 12:23 (the expansion point plus its offset in the fully expanded text), ours 12:25; its param_assign and constant likewise 2 columns right |
| slang_issues issue_2029 | 4 / 0 | CMP_FAIL | 19 / 6 | `x matches 5 ? 0 : 2`: our exit 4 "unsupported constructs encountered: complex conditional": the cont_assign and the assignment are written without a right side.  Golden: vpiConditionOp [vpiMatchOp [x, constant 5 parented at the match], 0, 2].  Behind it in the same row: `assign z2 = (x == 5) ? 0 : 2` with `int x = 5` (a VARIABLE) is folded in golden's elaborated view to `constant 0` (see the regrouping) |
| slang_issues issue_1152 | 0 / 0 | CMP_FAIL | 16 / 12 | a port that is an array of interfaces `bus iface [3:2]`: golden's array_typespec on the port and an interface_array (definition and instance), ours names the elements `iface[2]`, `iface[3]` as interface_insts |
| sv_elab_issues issue_67 | 0 / 0 | CMP_FAIL | 36 / 0 | explicit ANSI ports `output .p1(r[3:0])`: golden lists a port and a net `p1` (both views), a low conn ref_obj, a logic_typespec at the empty type, and in the elaborated view one `initial` per port with `p1 = r[3:0]` (unparented); ours writes no port at all |
| slang_issues issue_565 | 0 / 0 | CMP_FAIL | 15 / 32 | instance array `M m [N-1:0] (.a, .b)`: the definition's port holds a high conn in ours, none in golden; each element's high conn is the whole `ref_obj a` in golden, ours a `bit_select a[i]` with its index constant |
| slang_issues issue_1782 | 0 / 0 | CMP_FAIL | 36 / 18 | `parameter int DIN_INT = '{4,4}` overridden by the instance: golden keeps the default's operation (type 75) in the definition's param_assign, ours none (slang binds no initializer: an `int` takes no two-element pattern, IEEE 1800-2017 10.9.1); behind it, strict only: the nets named by a nested macro's formal `_var` golden 22:49 (inside FIXED_VAR's body), ours 8:24 |

### Minimal sources (tools/probe/r11u854repro/cases/S0, both views, base)

| cell | what | base verdict parse / elab |
|---|---|---|
| a240 | `(* ram_block *) logic [7:0] mem [7:0];` in a generate-for | CMP_FAIL / CMP_FAIL: the attribute is missing on the definition's declaration assignment (golden parents it there) and on the elaborated array_var |
| b240 | `gen[0].mem[addr] <= data;` | STRICT_NOTEQUAL endcol (both): the hier_path and bit_select spans and the bit_select's name |
| f995 | `typedef struct packed {...} st_t;` in an always_comb begin | CMP_FAIL (both): the begin's vpiTypedef |
| h2057 | `property p(x, property q)` | CMP_FAIL (both): the minted logic_typespec |
| l2029 | `assign z = x matches 5 ? 0 : 1;` | CMP_FAIL (both), exit 4 |
| i1152 | `module sub(bus iface [1:0])` | CMP_FAIL (both) |
| j67 | `module top (output .p1(r[3:0]))` | CMP_FAIL (both) |
| k565 | `M m [1:0] (.a)` | CMP_FAIL (both) |
| m329 | `parameter integer `WP(``port``) = 1` | STRICT_NOTEQUAL col (both) |
| n1782 | `parameter int D = '{4,4}` overridden | CMP_FAIL (both): golden's operation 75 in the definition |

### Regrouping by mechanism

| mechanism | Surelog step (lead) | exporter function | rows | nearest | after it |
|---|---|---|---|---|---|
| H. an assertion formal whose type is the `property`, `sequence` or `untyped` keyword: no typespec | CompileAssertion.cpp compilePropertyDeclaration 457-475, compileSequenceDeclaration 550-570: `compileTypespec` on the formal type's Data_type child, which the keyword types do not have, so the ref_typespec's actual is null | `makeTypespec` (TypeEmit.cpp), called by the four formal sites of ModuleEmit.cpp (module and interface property / sequence declarations) | 2057 | 2057 (2 objects) | the parents of the assertions (not compared) |
| D1. an attribute on a variable declared in a generate block | Surelog makeVar_ `obj->Attributes(sig->attributes())` on the elaborated variable; the definition's declaration assignment carries it too | the gen-scope variable builders | 240 | 240 (2/1) | D2 |
| D2. the spans of a hier_path on a left side and its last select | Surelog's hier_path compile (CompileExpression) | ExprEmit hier_path builder | 240 | 240 | - |
| L. a conditional whose predicate is `matches` with a bare constant pattern | CompileExpression.cpp:2816-2879 (the COND_PRED arm), the Pattern node compiled as an expression | `patternShape403` / `matchPattern403` / `buildMatchOp403` (EmitHelpers.h), shared by the `if` and the conditional sites | 2029 | 2029 (19/6, exit 4) | golden's fold of `(x == 5) ? 0 : 2` with `int x = 5` (a variable) in the elaborated view: the constants ground, and a value IEEE 1800-2017 10.3.2 does not allow (a continuous assignment follows its operands) |
| F. a typedef declared in a statement block | compileTypeDef (CompileHelper.cpp:589-600) pushes onto the enclosing scope's typespecs | StmtEmit begin builder (lists no typedef) | 995 | 995 (7/0) | - |
| K. an instance array's connection that is not split | | emitInstance's per-element high conn | 565 | (15/32) | |
| I. interface-array port | | | 1152 | (16/12) | |
| J. explicit ANSI ports | | | 67 | (36/0) | |
| M. the column of a pasted name in a nested expansion | | the macro column laws (pass 747, 836, 851) | 329 | (6/6, strict) | |
| N. an `int` parameter default `'{4,4}` | not a target: IEEE 1800-2017 10.9.1; slang binds no initializer | | 1782 | (36/18) | M (the nested formal's net place) |

Order taken: H (one law, the nearest row), D (the next nearest), L (the
exit 4 gap; the row keeps golden's fold), then by nearness.

None of the nine rows was moved by the pin (none is in
results/moved_by_slang-v12.3-surelog-v2.3.txt); all nine are rows the
nested uhdm2rtlil tests opened (results/opened_by_gate_coverage.txt).

## The laws

Four laws, each behind its switch (with all four switches set, the binary
writes the base's bytes on all 72 cells of the pass in both views).

### § assertFormalKeywordTypeNoTs854 (`R11U854_FORMALKWTS_OFF`), grid H

An assertion formal whose type is written with the `property`, `sequence`
or `untyped` keyword has no typespec: its ref_typespec has no actual.
Surelog's compilePropertyDeclaration / compileSequenceDeclaration
(CompileAssertion.cpp 457-475, 550-570) hand compileTypespec the formal
type's Data_type child, and a keyword type has none.  A data type keeps its
typespec (h04 `logic`, h07, h14 `bit`).  The rule is written once, at the
start of `makeTypespec` (TypeEmit.cpp), which every formal site (module and
interface property and sequence declarations) and every other declaration
goes through: the test is the declaration's type syntax kind, which only
these keyword types have.  Row: slang_issues issue_2057.

Verified by tools/probe/v11u854repro (pass 854's verifier): the
verifier added the formal of a sequence or property written with no type
of its own after a typed one (golden v11u854 H ha02 against ha23), under a
switch of its own named in its README.  The clause table is CLAUSES.

### § genDeclAttrs854 (`R11U854_GENDECLATTR_OFF`), grid D

A declaration inside a generate block carries its attribute instances
in both of golden's listings of it, where the base wrote none:

- the definition view's declaration statement (the named begin's
  `assignment`), with the attribute parented there;
- the elaborated gen_scope object.  For a variable, a fresh attribute per
  iteration, unparented (in the `-elabuhdm` view the elaborator's clone
  parents its own copy).  For a net, the attribute is parented at the net,
  and an array net's attribute is shared by the array_net and its element
  net.

The declarators of one declaration share one object (d11).  One function,
`genDeclAttrs854` (ModuleEmit.cpp), writes the objects for both views by
the same last-group rule as fillNetAttrs and the same value rule
(writeAttrValue).  The module-scope declaration (d01) keeps the base's
objects.  Row: sv_elab_issues issue_240 h0 (with the next law).

### § lhsGenArrayElemHpSpan854 (`R11U854_LHSGENHP_OFF`), grid P

A left side whose path starts at a generate-block array element
(`gen[0].mem[addr] <= d`) is not a variable either.  It takes the same
compileComplexFuncCall path as the instance-array and interface-port
elements of § lhsIfaceElemHpSpan551:

- the hier_path spans `gen` alone;
- a trailing element select spans its index and is named with the whole
  path.

The right side keeps the whole span (p02, p07, equal on the base).  The
rule is written at `lhsIfaceElemHpSpan551` (ExprEmit.cpp), the one function
the left sides of every assignment kind go through: its predicate now takes
a GenerateBlockArray head.  Row: sv_elab_issues issue_240 h0.

### § stmtScopeStructTdListed854 (`R11U854_BLKSTRUCTTD_OFF`), grid F

A struct, union or enum typedef of a statement block (begin, named begin,
initial, always_comb, task, function, a block inside a generate block) is
listed on the block, like the vector and other typedefs that
§ stmtScopeTdListedOnEnclosingScope157 already lists.  The typespec is
named for the typedef and has no parent.

- A struct or union spans its whole written type (`struct packed {...}`
  through the closing brace); the factory's span ended at the keywords.
- An enum is built by the exporter's enum builder (`buildEnumTs`), its
  constants under it, spanned over the whole typedef declaration (golden
  f12 4:5-4:30).

The rule is written in `stmtScopeTdListForm157` (EmitHelpers.h), the
classifier every statement scope's listing asks, and the builds and spans
in `makeStmtScopeTdListing157` (TypeEmit.cpp).  Row: slang_issues
issue_995.

## Grids (both views; base `pristine.bin`, final binary)

Cells under tests/probe/r11u854repro/cases (equal, with LAW files) and
tools/probe/r11u854repro/cases (residues and the withdrawn grid L): 74
cells, 148 cell views.

| grid | cells | equal on the base (views) | equal after (views) | equal before, not after |
|---|---|---|---|---|
| H (formals) | 14 | 10 | 22 | 0 |
| D (generate attributes) | 14 | 4 | 28 | 0 |
| P (generate-array left sides) | 9 | 4 | 14 | 0 |
| F (block typedefs) | 14 | 2 | 26 | 0 |
| L (withdrawn) | 12 | 4 | 4 | 0 |
| S0 (minimal sources) | 11 | 0 | 8 | 0 |
| all | 74 | 24 | 102 | 0 |

Objects (idlist23 keys with their place and parent) that the final
binary writes more often than both golden and the base, over all 148 cell
views: 0.  The cells of the neighbouring laws (tests/probe r10v157repro,
r11u157hp, r11u403repro, v11u403repro, r11u551repro, v11u551repro,
r11u640repro, v11u640repro, r11u753repro, v11u753repro, r11u836repro,
v11u836repro, r11u846repro, v11u846repro, r11u851repro, v11u851repro:
1102 cells), both views: the final binary's databases are byte for byte
the base's, with no death and no exit status that moved.

## The rows after the laws

| row | both modes | first difference left | mechanism |
|---|---|---|---|
| sv_elab_issues issue_240 h0 | STRICT_EQUAL (keys 0/0) | - | D1 + D2 |
| slang_issues issue_995 | STRICT_EQUAL (keys 0/0) | - | F |
| slang_issues issue_2057 | STRICT_EQUAL (keys 5/5: the parents of the property_decl and assertions, not compared) | - | H |
| slang_issues issue_329 | STRICT_NOTEQUAL col | the pasted name's column (S0/m329) | M |
| slang_issues issue_2029 | CMP_FAIL, exit 4 | `x matches 5` (grid L, withdrawn), then golden's fold (S0/l2029_fold) | L |
| slang_issues issue_1152 | CMP_FAIL | interface-array port (S0/i1152) | I |
| sv_elab_issues issue_67 | CMP_FAIL | explicit ANSI ports not written (S0/j67) | J |
| slang_issues issue_565 | CMP_FAIL | instance-array implicit `.a` (S0/k565) | K |
| slang_issues issue_1782 | CMP_FAIL | `int D = '{4,4}` overridden (S0/n1782), not a target | N |

## Stages run on the final binary (before the gate)

- uhdm2rtlil (both modes): regressions=0, conversions=22.  Six are this
  pass's: issue_240 h0, issue_995 and issue_2057, both modes.  The other
  16 are the base's (passes 843, 846, 851, 850: yosys_issues issue_3960 and
  issue_3773 v2, sv_tests debug-directives, isunknown_function and
  preproc_test_8, sv_elab_issues issue_78 v0, issue_191 r35 and issue_289).
- surelog (both modes): regressions=0, conversions=68.  Seven are this
  pass's; the base binary reads all four of those tests not equal (a
  filtered run):
  - YosysTests architecture/synth_xilinx_srl test17c.v, test17d.v and
    test17e.v, both modes: `(* keep *) reg a4;` in a generate region
    (§ genDeclAttrs854);
  - Verilator t_genfor_hier.v, default: `m1_b[the_other_genvar].m1_inst.v1
    = 1'b0;` on a left side (§ lhsGenArrayElemHpSpan854).

  The other 61 are the base's (passes 843 and 846, as the brief lists
  them).

## Residues

- H h08, h09 (a property or sequence declared in an instantiated
  interface) and h10 (in a generate block): the base writes no
  property_decl there at all.  That is another mechanism; the bytes stay
  the base's.
- P p04 (a continuous assignment's left side `gen[0].mem[3]`: golden's
  select fullname) and p06 (a part select at the end): the bytes stay the
  base's.
- F f04: an enum constant read by name in the block (`ii = B;`).  Golden
  binds `B` to an implicit `logic_net work@top.B` of the module.  IEEE
  1800-2017 6.10 creates implicit nets only in port and continuous
  assignment contexts, and 6.19 makes `B` an enum name visible in the
  block, so golden is wrong there.  The listing agrees; the cell moved
  toward golden (50 to 31 dump lines).
- S0/l2029_fold: `int x = 5; assign z = (x == 5) ? 0 : 1;`.  In the
  elaborated view golden folds the continuous assignment to `constant 0`
  although `x` is a variable (IEEE 1800-2017 10.3.2: a continuous
  assignment follows its operands).  This is the ground of the constants
  pass, not this pass's.
- Grid L: see above (measured, withdrawn).
- S0 i1152, j67, k565, m329, n1782: mechanisms I, J, K, M, N of the
  regrouping, not taken (four laws).

No independent verifier has run yet; the verify-pass is the master's to
schedule.

## Measured, withdrawn: a whole constant pattern (`x matches 5`), grid L

Grid L (l01-l12, both views) measured the conditional `x matches <constant>
? a : b`.  Golden compiles the Pattern node as an expression: vpiMatchOp
[x, the constant, parented at the match op], the match op ending after the
written pattern, parentheses included.  A law in patternShape403 /
matchPattern403 / buildMatchOp403 (EmitHelpers.h) made l01-l07 and l09
STRICT_EQUAL in both views, moved l10 toward golden, and removed the
row's exit 4.

It converts no row: issue_2029 stays blocked by golden's fold (below).  As
a fifth law it was over the pass's cap of four, so it was taken out.  Its
measured diff is kept in the scratch of the pass
(`emithelpers_n5.diff`, the three `wholeConstPatternIsExpr854` hunks) for
a later pass.  The L cases stay here as evidence.
