# v11u590repro: verifier of pass 590 (§ defGenBareNamedTypeStmt590)

Base dfc66df37 (Surelog / UHDM v1.94, uhdm2rtlil v0.71.2, slang v12.2).
Direction: LHS / `-` / G = golden (Surelog v1.94); RHS / `+` / N = ours.
P = the pristine binary (base), N = the patched binary.

## Verdict

§ defGenBareNamedTypeStmt590: **ACCEPT-WITH-FIX**.

One break was found on a held-out grid and fixed under
`R11V590_BLKTDONLY_OFF` (`fixOn(590, ...)`, src/ModuleEmit.cpp, in the law's
predicate). Every other clause holds on golden. The clause table is
`CLAUSES` in this directory. It is the implementer's README table with the
pairs re-checked, the shadow clauses given minimal pairs and the fix's
clauses added.

## Reproduction

- The patched binary built from the implementer's patch is byte-identical
  to the implementer's frozen binary (same md5).
- Implementer grid, 139 cases, P -> N: 66 CMP_FAIL -> EQUAL, 9 CMP_FAIL ->
  STRICT_NOTEQUAL, 6 EQUAL and 1 STRICT_NOTEQUAL unchanged, 57 CMP_FAIL
  unchanged. This matches the report exactly. In every cell, N's def-view
  statements equal golden's or equal P's. No cell adds an object golden
  lacks.
- Switch-off identity was checked on 422 inputs: the 156 target cases, the
  implementer's cases and the verifier grid. Each comparison is `.uhdm`
  bytes.
  - Implementer binary with `R11U590_DEFGENNAMED_OFF=1`, and with
    `R11U590_OFF=1`, against pristine: 0 differ.
  - Verified binary with `R11U590_OFF=1`, and with
    `R11U590_DEFGENNAMED_OFF=1`, against pristine: 0 differ.
  - Verified binary with `R11V590_BLKTDONLY_OFF=1` against the implementer
    binary: 0 differ.
  - Verified binary against the implementer binary with no switch: 6
    differ. They are exactly the fix's cells: N/both_blkcls, N/lpt_blk,
    S/u_cls_blk_cls, S/u_st_blk_cls, S/u_st_blk_lpt, S/u_vec_blk_cls.

## The break and the fix

Golden resolves the bare name in the compilation unit unless a **typedef**
of the same generate block declares it. The implementer's `sameBlk590` took
any type symbol of the same block, including a class or a
`localparam type`. In those cells it skipped the unit lookup and wrote the
catch-all ref_var + unsupported_typespec where golden writes the unit's
object. The worst case also had an unresolved block lpt: the law abstained
and wrote nothing.

| case (G / P / implementer N) | G | P | N impl | N verified |
|---|---|---|---|---|
| S/u_st_blk_cls (unit struct T, block class T) | struct_var | - | ref_var+unsupported | struct_var |
| S/u_vec_blk_cls (unit vector T, block class T) | logic_var | - | ref_var+unsupported | logic_var |
| S/u_cls_blk_cls (unit class T, block class T) | class_var | - | ref_var+unsupported | class_var (EQUAL) |
| N/both_blkcls | struct_var | - | ref_var+unsupported | struct_var |
| S/u_st_blk_lpt (unit struct T, block `localparam type T`) | struct_var | - | - | struct_var |
| N/lpt_blk (block `localparam type T` only) | ref_var+unsupported | - | - | ref_var+unsupported |
| S/none_blk_cls (block class only) | ref_var+unsupported | - | ref_var+unsupported | ref_var+unsupported (EQUAL) |
| S/u_st_blk_vec, S/u_vec_blk_st, S/u_st_blk_st, S/u_cls_blk_vec (block typedef) | the block typedef's class | - | same | same |

Fix: `sameBlk590` stays set only when the type symbol is a TypeAlias whose
syntax is a TypedefDeclaration (a forward typedef included, N/blk_fwd).
Minimal pairs: S/u_st_blk_cls vs S/none_blk_cls; S/u_st_blk_lpt vs
N/lpt_blk; S/u_st_blk_vec vs N/sh_st_u (the block typedef still wins).

## Held-out grid (gen_grid.py; 129 cells)

Axes:
- N, the kind of name:
  - an import of a package typedef inside the block, explicit or wildcard,
    or a wildcard import in an enclosing block;
  - a `$unit` typedef declared after the module;
  - a forward typedef (`typedef T;`, `typedef struct T;`,
    `typedef class T;`);
  - a typedef of a typedef (vector, struct);
  - an enum with and without a range;
  - a union, packed and unpacked; an unpacked struct;
  - a packed array of a struct; a 2-D packed array; an unpacked array;
  - string, real, shortreal, event, chandle, time, longint, shortint,
    byte, integer, int, bit, logic, `bit signed [3:0]`, reg;
  - an interface class; a parameterized class as `T`, `T#()` and `T#(2)`;
  - `C::T`, `p::T` and `$unit::T`;
  - a type parameter with a default, without one, and overridden at an
    instance;
  - a module `localparam type`, a block `localparam type`, and a
    `localparam type` of a unit struct;
  - a user nettype;
  - a name that is both a unit typedef and a module type parameter, a
    module lpt, an outer-block typedef, an imported typedef, a module class
    or a block class;
  - a shadow pair for struct, enum and vector;
  - a file import plus a module typedef;
  - block typedefs of a typedef, of a unit alias, of a packed array of a
    struct, of an unpacked array, of string / real / byte / integer, of an
    unpacked union, of a ranged enum, of a signed bit vector; a forward
    typedef; two declarations;
  - a unit typedef of a parameterized class specialization and of an
    interface class;
  - a unit generic class over a module typedef;
  - one unit typedef used by two modules.
- E, the block enum copy: a localparam in the range, a typedef name as base
  type, a keyword base, `$clog2` in the range, a parameter as a value.
- S, the same-block shadow matrix: unit struct / vector / class / none
  against a block typedef struct / vector, a block class, a block alias, a
  block lpt, a module class, an outer-block class.
- D, the declaration:
  - an initializer: literal, expression, function call, system call,
    pattern, `'1`, `new`, `new()`;
  - several declarators with different dims, and one with an initializer;
  - an attribute instance; a packed dim over the name;
  - the false branch of a generate-if; a top whose only branch is not
    taken; a zero-iteration for;
  - three nested blocks; an unnamed block in a named one; a case
    generate; a for inside an if under a `generate` region;
  - a module instantiated twice with different parameters; an
    uninstantiated module;
  - an interface (unit and module typedef); a program.

Cells are judged by the def-view statements of the generate blocks
(defstmts.py) and the def-view named_begin text (defblocks.py), G against
P and N.
- 126 cells have a golden statement. The verified law reproduces the
  statement in 107 of them; 82 of these have a def-view block identical to
  golden.
  - The other 25 differ only in objects the law does not make. In 23 the
    pre-existing span of the shared `$unit` vector / atom typedef
    typespec, which the elaborated view already wrote in P, is spanned at
    the use instead of at the typedef. In 2 (N/lpt_blk, S/u_st_blk_lpt)
    golden has a param_assign of the block lpt ahead of the statement. In 1
    (D/u_attr) golden's assignment carries the attribute.
- 2 cells were already right in P (N/pkgscope `p::T`, N/blk_pas through the
  older arm).
- 17 are gaps: P = N, golden has a statement. They are named abstentions
  or outside the site:
  - D/u_zero (a zero-iteration for: no slang block);
  - D/u_pdim (`T [1:0] w`);
  - N/nettype (a net in slang);
  - N/pcls_e (`T#()`), N/clsscope (`C::T`), N/unitscope (`$unit::T`);
  - N/ua and N/pas (unit unpacked array, packed array of a struct);
  - N/time, N/sreal, N/chandle, N/event (unit var classes outside the
    table);
  - N/blk_real, N/blk_str, N/blk_byte, N/blk_integer, N/blk_ua (block
    var classes outside the table).
- 3 cells have no golden statement and none in N: D/u_prog (program),
  D/u_region_for (a for inside an if: no def-view statement in golden),
  N/pcls_2 (`T#(2)`).
- After the fix, no cell adds an object golden lacks.

Quirks the master asked to pin:
- "A module typedef shadows a unit typedef: the unit wins." Minimal pairs:
  N/sh_st_s vs N/sh_st_m (struct) and N/sh_en_s vs N/sh_en_m (enum). They
  differ only by the unit line, and golden writes struct_var / enum_var
  against ref_var. The vector instance is N/sh_vec_s vs N/sh_vec_m. The
  same holds for a module type parameter (N/both_tp vs N/tp_def), a module
  lpt, an outer-block typedef, a module class and an imported typedef.
- "A base range naming an identifier sizes every enum const 1." The pair
  E/lp_lit vs E/lp_par (`[1:0]` vs `[W-1:0]`) shows golden const vpiSize
  2 vs 1. The law reproduces it, and E/bt_name (a typedef name as base) too.

Not reached on the grid: the law's `uAbst590` guard (a unit generic class
the declaration's type is not a specialization of). N/both_pcls (unit
generic class T, module typedef T) is resolved to the unit class by the
law, and golden agrees (class_var).

## Cases

Cases EQUAL or STRICT_NOTEQUAL on the verified binary (49) are under
tests/probe/v11u590repro/cases with a LAW file. The others (80, CMP_FAIL in
the elaborated view or residues) are under tools/probe/v11u590repro/cases.
gen_grid.py writes the whole grid under one root. run3.sh runs a case
through golden, `PRI` and `NEW` and prints both verdicts and the def-view
statements.

## Full gate on the verified binary

One `tests/sweep.sh --workdir` run, all five stages:

    regressions=0 conversions=144 changes=12 only-fresh=131 only-committed=0   (probe)
    regressions=0 conversions=6 changes=0 only-fresh=0 only-committed=0       (surelog)
    regressions=0 conversions=20 changes=0 only-fresh=0 only-committed=0      (uhdm2rtlil)
    regressions=0                                                             (downstream)
    regressions=0 conversions=2 changes=0                                     (sv-tests)

The CONVERSION and CHANGE lines are identical, line for line, to the
implementer's gate:
- probe: 144 conversions and 12 NOT_EQUAL -> STRICT_NOTEQUAL changes.
- Surelog: GenTypeParamVarDecl, IfGenTypeBinding, TypeDefGenScope (both
  modes).
- uhdm2rtlil: the 10 tests of the report (both modes).
- sv-tests: bsg_wormhole_concentrator_in, bsg_wormhole_router.

The fix converts no gate row: its cells are this grid's. only-fresh 131 =
the implementer's 82 + this pass's 49 cases.

The sweep exited 1 for one reason only: its first step read tests/LAWS.md
as stale. This README had been written after the index was generated.
`python3 scripts/law_index.py` then `--check` passes. tests/LAWS.md is not
part of the patch; the master regenerates it.

No independent second verifier ran on the fix itself.

## Landing check (master, land-change 1a)

The patch was rebased on pass 589 (both passes append a section at the
end of src/law/LawState.h; both are kept).

Pairs rerun on golden v1.94, reading the declaration's variable in the
definition view of golden, of the base binary and of the landing binary:

- O/u_st against O/m_st (the typedef at unit level or in the module):
  golden writes a struct_var for the unit typedef and a ref_var for the
  module's; the base wrote no statement; the landing binary writes
  golden's in both.
- N/sh_st_s against N/sh_st_m (one line: the unit typedef beside the
  module's): struct_var against ref_var in golden and in the landing
  binary.
- S/u_st_blk_cls against S/none_blk_cls (one line: the unit typedef
  beside a block class of the same name): struct_var against ref_var in
  golden and in the landing binary (the verifier's fix).
- E/lp_lit against E/lp_par (`[1:0]` against `[W-1:0]` as the enum's
  base range): the block copy's enum constants are sized 2 against 1 in
  golden and in the landing binary.

All 23 boundary pairs of CLAUSES differ in one to three source lines,
except O/g_st against O/go_st (six: the typedef moves from the block to
the enclosing block).

Held-out cells (cases/landing/, 24 cells from O/u_st with one thing
changed). The axis is what else stands in the generate block and where
the declaration stands in it, which the two grids varied least: after a
`logic` declaration, an `assign`, an `always_comb`, a function, a
localparam, an interface instance; the variable used in the block and
from outside by a hierarchical name; two declarations of one type and of
two unit types; a unit class beside the struct; both branches of an
if-else; a default case branch; a block inside the block; two blocks;
a `for` of two iterations with a unit and with a block typedef; a block
without `begin`; a child instance; the same type declared in the module
too; a module typedef used in two blocks; an enum with an initializer.

| | cells |
|---|---|
| base not equal, landing binary STRICT_EQUAL | 21 |
| base not equal, landing binary STRICT_NOTEQUAL `line` (b01, b21: a unit vector typedef) | 2 |
| not equal before and after (b10: a unit enum with an initializer; 33 differing dump lines before, 8 after) | 1 |

Read by what the law adds (dump lines the landing output has and the
base lacks, against golden's count of the same line): in 22 cells every
added line is one golden has. In b01 and b21 two lines exceed golden's
count; read object by object, the statement and its variable are
golden's, and the count is unbalanced by the older object the verifier
names above (the `$unit` vector typedef's typespec, spanned at the use
and parented at the variable where golden spans it at the typedef and
parents it at the design; the base has it too). Cells right before and
wrong after: 0.

### The landing gate

Exit 0, `regressions=0` in the five stages; the movers are the verifier's:
probe 144 conversions and 12 changes NOT_EQUAL -> STRICT_NOTEQUAL, Surelog
suite GenTypeParamVarDecl, IfGenTypeBinding, TypeDefGenScope, uhdm2rtlil
the ten tests named above, sv-tests the two BaseJump wormhole rows; no
downstream verdict moved. Of the 131 new probe cases 102 read EQUAL and 29
read STRICT_NOTEQUAL (line, name or type of the `$unit` typedef's typespec,
the older residue named above): the gate accepts a judge-equal new case, and
these 29 are open rows of the probe baseline until that residue closes.

Databases whose bytes moved against the control while the verdict stayed
(the row has another first difference), read line by line on the dumps with
ids removed (a line's count before the pass, after it, and in golden):

| row (default mode) | lines that changed count | toward golden | away | distance to golden before -> after |
|---|---|---|---|---|
| genfor_local_unpacked_array_pattern_assign | 16 | 14 | 2 | 463 -> 450 |
| genscope_member_partsel_func_bound | 15 | 15 | 0 | 273 -> 254 |
| genscope_packed3d_indexed_partsel | 21 | 21 | 0 | 5036 -> 4994 |
| genscope_struct_array_elem_member_write | 16 | 16 | 0 | 369 -> 348 |
| typeparam_genscope_struct | 16 | 16 | 0 | 407 -> 386 |
| unpacked_elem_packed_row_select | 44 | 43 | 1 | 324 -> 216 |
| ibex_cs_registers | 34 | 34 | 0 | 7719 -> 7635 |
| ibex_top | 186 | 186 | 0 | 68616 -> 68095 |
| ibex_top_tracing | 186 | 186 | 0 | 84493 -> 83972 |

The two lines that move away in the first row are the bare `|vpiActual:` and
`|vpiParent:` labels (one and three more than before, where ours already
had more than golden): the statement the law writes is golden's, and the
labels count an older object golden lacks. Earlgrey_0_1 and Tnoc of the
Surelog suite also moved bytes with the verdict unchanged; their dumps are
too large to count this way and were not read.
