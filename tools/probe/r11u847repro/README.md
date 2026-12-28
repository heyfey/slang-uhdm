# Pass 847 (implementer, r11u847repro)

Base: the master's scratch commit of slot H (the pushed head plus passes 840
and 842 as verified); base binary `pristine.bin` of that tree. Direction
everywhere: LHS, `-`, `<`, A = golden (Surelog v2.3); RHS, `+`, `>`, B = ours.
Equality: uhdm-cmp, then the strict comparator, the collection on.

Targets: the eight nested uhdm2rtlil tests of the brief (16 rows), all
uhdm-cmp equal and STRICT_NOTEQUAL on the base.

## Step 0: the rows on the base (written before any source edit)

Every row was run by the `slang:` line of the control sweep's `cmds.txt`
from the test's directory with the base binary, against the cached golden
the same file names. Both modes (`default` = `--single-unit`, `testflags` =
`--single-unit --nobuiltin`) read the same: exit status 0, uhdm-cmp 0, the
strict comparator 2 on every row. Key distance = object keys (kind, name,
place, parent kind and name; `idlist23`) only golden has / only ours has.

| row | strict first field | first difference (A golden / B ours) | keys G/S |
|---|---|---|---|
| yosys_issues/issue_5533 h0 | name (2) | elaborated `logic_var` d, q of `top`: A binds `misc_types::yn_t` (the package listing), B a fresh bare copy `yn_t` | 1 / 3 |
| yosys_issues/issue_5533 h1 | name (2) | the same, `types::yn_t` | 1 / 3 |
| slang_issues/issue_1283 | col (2) | the operation of `##[1:5] b` (a leading ranged delay in a property declaration): A 8:22 (the `##`), B 8:23 | 3 / 3 (one key moved; two are parent names only) |
| slang_issues/issue_329 | col (6) | parameter, param_assign, constant of a macro with a token paste: A 12:23/12:23/12:33, B 12:25/12:25/12:35 | 6 / 6 (the same six by place) |
| sv_tests/preproc_test_8 | endcol (4) | cont_assign ends A 12:19 / B 12:17, its constant A 12:17 / B 12:16: a macro defined BY a macro expansion (`DEEPER`) | 2 / 2 |
| sv_tests/isunknown_function | type (1, walk diverged) | elaborated param_assign RHS constants: A bind the parameter's own `int_typespec` (8:12), B a fresh unplaced `logic_typespec [3:0]` | 0 / 16 |
| slang_issues/issue_1725 | depth (1, walk diverged) | `@(intf.cb iff intf.cb.ready)`: A's outer iff operation holds its OWN copy of the condition `intf.cb.ready` (hier_path + 3 ref_obj), B shares the inner operation's object | 4 / 0 |
| sv_tests/unpacked-structures-members-default-value | type (1, walk diverged) | elaborated `assign lo_o = p1.lo`: A writes the member's default constant `4'h5` (9:17), B the hier_path `p1.lo` | 4 / 2 |

Whether the pin move made them: every target is the same divergence under
the release matrix (Surelog v1.96 golden against the release exporter:
checked on the minimal cells of grid T, v1.96 golden binds the qualified
listing too); none is moved by slang v12.3 or Surelog v2.3.

### Regrouping by mechanism (minimal sources)

| mechanism | rows | minimal source | Surelog (lead) | ours |
|---|---|---|---|---|
| A. an elaborated signal's typespec is a clone only when it has ranges | 5533 h0, h1 | cases/T/t01_port (`typedef logic t_t;` in a package, `input pk::t_t d`) | CompileHelper::elabTypespec (CompileType.cpp:2580-2640) clones bit/logic/array/packed_array typespecs only `if (ranges)`; a package-scoped name resolves to the package typedef's own typespec (CompileType.cpp:1723-1780) | emitInstance's elaborated-signal clone arm (ModuleEmit.cpp, `typedefClone`), the interface arm, LAW S's rebind walk (TypeEmit.cpp bareScalarTypedefVarTs) for generate scopes |
| B1. a token of a macro with a `` paste: its column in Surelog's output text | issue_329 | the test itself (a macro calling a macro on a pasted actual) | PreprocessFile::evaluateMacro_ output columns | locLineCol: pp166 `significant()` excludes a pasted one-line region |
| B2. a macro defined inside another macro's expansion | preproc_test_8 | the test (`define INCEPTION(x) `define DEEPER (x)`) | the same | pp166 finds no definition (`defFound` false) |
| C. the start of a leading RANGED delay `##[l:r] e` | issue_1283 | cases/D/d01_range (pair d02_single `##1`, d05 `a ##[1:5] b`) | the operation starts at `##` | ModuleEmit SequenceConcat flat arm: `delayRange.start() - 2`, the range's `[` not counted (the nested arm of § seqNestLeadingDelay406v counts it) |
| D. `@(cb iff cond)` on a clocking block: the outer iff operation's own copy of the condition | issue_1725 | cases/I/i01_cbiff, i03 (pair i02 `@(posedge clk iff c)` equal) | the event control compile duplicates the condition | the event-control emitter shares one object |
| E. an elaborated param_assign RHS constant read only inside a system call keeps the parameter's typespec | isunknown_function | cases/P/p02_dec_used (`parameter [3:0] p = 4'd0; assign u = $isunknown(p);`; unread p03 equal) | CompileHelper::setRange runs on a reduced read only | ParamEmit's readFold arm counts the read inside `$isunknown(...)` and binds makeBareVecParamTs |
| F. an unpacked struct member's default read through the variable | unpacked-structures-members-default-value | cases/S/s02_member_lit | the elaboration reduces `p1.lo` to the member's default | ours keeps the hier_path; a constant golden folds: pass 845's ground |

Order by rows: A (2 tests), B (2 tests, two sub-causes), then C, D, E, F
(one each). The nearest row of each: A 5533 h1 (4 keys), B preproc_test_8
(4 keys), C issue_1283 (one key), D issue_1725 (4), E isunknown (16), F (6).

## The laws (four)

Grid T (61 cells), D (6), I (7), both views (parse and `--elabuhdm`), base
binary against the patched one against golden. The clause table is
`CLAUSES` (every B row a minimal pair, every A row a named residue).

### § elabSigUnrangedTdListing847 (R11U847_ELABTDLISTING_OFF)

An elaborated signal (a variable or port of a module, an interface
variable, a generate-scope variable) typed by a package or $unit typedef
whose listing object holds no range binds that listing object; only a
typedef with a range is copied. Surelog: CompileHelper::elabTypespec
(CompileType.cpp:2580-2640) clones a bit / logic / array / packed_array
typespec `if (ranges)` and returns every other one as it is. The predicate
is the listing object's shape (`elabSigTdKeepsListing847`, TypeEmit.cpp):
an integer atom, a string, a bit or logic typespec without ranges. Sites:
emitInstance's elaborated-signal clone arm (ModuleEmit.cpp), the interface
instance's clone arm, LAW S's rebind walk for generate scopes (TypeEmit.cpp
bareScalarTypedefVarTs).

Converted cells (both views): t01 t03 t06 t07 t08 t13 t14 t15 t17 t18 t19
t21 t23 t26 t28 t38 t40 t47 t52 (t17 t23 with the next law for their
definition view). Equal on base and patched: the ranged twins t02 t22 t24
t25 t27 t29 t30 t42 t44 t46, the imported module-scope names t04 t05 t43,
t09 (struct), t10 (module-local), t11 (localparam), t33 ($unit in a
generate scope: golden copies), t34 t35, t51.

### § qualPkgTdDeclListing847 (R11U847_QUALDECLLISTING_OFF)

A declaration Surelog compiles rather than elaborates (a subroutine's
local, a procedural block's local, a class property, a class method's
local, the definition view's generate-body variable) written with a
package-scoped typedef name `pk::T` binds the package's listing object,
ranged or not: the package-scope arm of compileTypespec
(CompileType.cpp:1723-1780) returns the TypeDef's own typespec, and only
the bare name's SimpleType arm (CompileType.cpp:940-955) clone_trees it
with a Typedef_alias. The written form is read off the syntax
(`qualPkgTdTypeSyntax847`): a registry of the declarators' places for the
LAW S walk, the declared type's syntax at TaskFuncEmit's body-local clone.

Converted: t32 t37 t54 t55 t56 t57 t58 t60 (and the definition view of
t17 t23). Equal on base and patched: the imported twins t36 t39 t45 t61.

### § leadRangedDelayAtHash847 (R11U847_LEADRANGESTART_OFF)

The operation of a sequence that starts with a ranged delay `##[l:r] e`
starts at its `##`: the flat SequenceConcat arm counted back two columns
from the range's start, which for a ranged delay is after its `[`.
Converted: d01 d03 d06 (and issue_1283). Equal on both: d02 (`##1`), d04
(inline assert, another arm), d05 (`a ##[1:5] b`).

### § iffCondOwnCopy847 (R11U847_IFFCOPY_OFF)

In an event `@(x iff c)` without an edge, the outer iff operation holds
its own copy of the condition (compiled again, parented at the outer
operation); the base shared the inner object. Converted: i01 i03 i05 i07
(and issue_1725). Equal on both: i02 (an edge event has no outer
operation), i04 (no iff).

### Reach of each law (sites golden shows the rule at / sites the law reaches / written once)

- elabSigUnrangedTdListing847: golden shows it at four kinds of site
  (module signal, interface variable, generate variable of a logic or bit
  typedef, generate variable of an integer-atom typedef); the law reaches
  three (not genLocalVarClass's integer-atom generate variable, t50); one
  predicate, consulted at three sites (not written once).
- qualPkgTdDeclListing847: golden shows it at six kinds (subroutine local,
  task local, procedural block local, class property, class method local,
  definition view generate variable); the law reaches all six; one
  predicate, consulted at two sites (the LAW S walk and TaskFuncEmit's
  logic-typedef local clone).
- leadRangedDelayAtHash847: one kind (a leading ranged delay); reached at
  the flat SequenceConcat arm, the inline assertion arm was right already;
  written once.
- iffCondOwnCopy847: one kind (an event with iff and no edge); written
  once, at emitEventExpr.

## Rows

| row | base | patched |
|---|---|---|
| yosys_issues/issue_5533 h0 (both modes) | STRICT_NOTEQUAL name | STRICT_EQUAL |
| yosys_issues/issue_5533 h1 (both modes) | STRICT_NOTEQUAL name | STRICT_EQUAL |
| slang_issues/issue_1283 (both modes) | STRICT_NOTEQUAL col | STRICT_EQUAL |
| slang_issues/issue_1725 (both modes) | STRICT_NOTEQUAL depth | STRICT_EQUAL |
| slang_issues/issue_329 (both modes) | STRICT_NOTEQUAL col | the same (B1, residue) |
| sv_tests/preproc_test_8 (both modes) | STRICT_NOTEQUAL endcol | the same (B2, residue) |
| sv_tests/isunknown_function (both modes) | STRICT_NOTEQUAL type | the same (E, residue) |
| sv_tests/unpacked-structures-members-default-value (both modes) | STRICT_NOTEQUAL type | the same (F, residue) |

issue_1283's two property_decl keys differ by their parent's name on the
base and on the patched binary alike (golden's parent module_inst named
`work@top`, ours unnamed); the strict comparator reads the pair equal.

## Checks

- R11U847_OFF: byte identity with the base binary on all 81 cells, both
  views (162 of 162).
- No cell of any grid holds an object key (idlist23) that neither golden
  nor the base has.
- No cell dies (exit status 0 everywhere).

## Residues (minimal sources under tools/probe/r11u847repro/cases)

- B1 issue_329: the column of a token of a macro called on a pasted actual
  (Surelog's output-text columns of a pasted one-line region; pp166's
  `significant()` excludes pasted regions). Not attempted (the four laws).
- B2 preproc_test_8: a macro defined inside another macro's expansion
  (pp166 finds no definition). Not attempted.
- E isunknown_function: cases P (p01 p02 p04 p05 p06 wrong, p03 unread
  equal): a parameter read only inside `$isunknown(...)` keeps its own
  typespec in golden; ours binds makeBareVecParamTs's bare clone.
- F unpacked-structures-members-default-value: cases S (s01 s02): golden
  folds `p1.lo` to the member's default (pass 845's ground).
- T t12 (function return and formal `pk::t_t`), t16 (net), t20 (reg
  typedef), t41 (interface importing the package), t48 (string: an
  unparented copy from another site stays), t49 (typedef of a typedef),
  t50 (int typedef in a generate scope: genLocalVarClass), t53 (real), t59
  (package variable of another package's typedef).
- I i06 (module-local clocking block: ours writes it as a logic_net first).

No independent verifier has run on this pass yet (the verifier pass
follows).
