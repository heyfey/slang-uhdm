# Pass 619 (r11u619repro): a package parameter golden replaces by its value

Implementer pass, verified by v11u619repro (ACCEPT-WITH-FIX: the fixes
§ modTdSubstOrphanErased619v and § pkgRealConvAbstain619v, the six idnew
cells read and brought into the gate; see tools/probe/v11u619repro/README.md). Grid:
`grid.sh <binary> <base binary> <workdir> [case dirs]` (MODE=elab for
`--elabuhdm`); the strictly equal cases live under
`tests/probe/r11u619repro/cases/`, the residues and the other cells under
`cases/` here. Clause table: `CLAUSES`.

## Surelog's rule

`CompileExpression.cpp:3884-3936` (compileExpression, the component
arm, under `Reduce::No`): a name found among the component's
param_assigns whose Lhs is an IMPORTED copy (`VpiImported`) with a
constant Rhs is replaced by `clone_tree(param_ass->Rhs())`; the clone
keeps the param_assign as its parent, takes the use site's location and,
when it has no typespec, gets `ref_typespec -> the Lhs typespec`. Every
place the definition compiles with `Reduce::No` and reaches that arm
substitutes; which places do is what the laws below measure.

## Census by cause (rows of the brief)

| Row (both modes) | Rule explains | First difference / cause |
|---|---|---|
| ibex_tracer (uhdm2rtlil) | whole | case item of a folded-concat package parameter: § caseItemPkgFoldTsAnyInit619; STRICT_EQUAL on the final binary in both modes |
| param_shadows_wildcard_import | part (618) | package `q`'s typedef bound W from `p` ($clog2): pass 618's § foreignPkgBoundComputedTs618 (in the base now); next: the ELABORATED value of the module's own same-named parameter (10 vs 9, pass 618's R1) |
| DivisionOfSize (surelog) | no | the module's import copy of `3'({3'({3'h1})})`: v1.95 golden folds it (located, typed) where § impSizeCastFoldLocated252 / § 111 encode v1.94's operation; plus `$bits(P)`'s argument substituted. Residue cells B/b05-b09 |
| OverriddenTableSelect | no | a multidimensional package parameter's unreduced Rhs kept by golden, folded by ours |
| param_genscope_localparam_elem_override | no | no package: a multidimensional generate-scope localparam kept as an operation |
| genvar_param_slice_by_struct_array_member | no | a 200-bit package concat of size casts kept as an operation by golden (wide value) |
| prim_lfsr_perm | no | a 160-bit package value: golden a BIN constant, ours an operation (wide value) |
| array2d_enum_struct_row_default, array_default_struct_enum_member, array_elem_field_write_whole_default | no | no package: a missing ref_typespec to struct `d_t` (618's R4) |
| packed_array_enum_alias_elem_read, packed_array_enum_alias_width | no | an enum constant read through an alias: golden keeps `op(ref_obj, 1)`, ours folds (617's C3) |
| ibex_dummy_instr, ibex_if_stage | no | golden folds the whole `LfsrWidth-1`, ours keeps the operation (617's C4) |

## Laws

- **§ modTdBoundPkgParamSubst619** (src/TypeEmit.cpp, emitSyntaxExpr's
  IdentifierName and ScopedName arms; set by emitTypedefs around a module
  vector typedef's makeTypespec, state `modTdBody619` / `modTdRefName619`
  in LawState.h; `R11U619_MODTDSUBST_OFF`). In a MODULE's vector typedef
  a bound's name that resolves to a package parameter is written as its
  value: a constant at the name (spanning `p::` for the qualified
  spelling), typed by the parameter's typespec through a ref named
  `<definition>.<typedef>`. A module parameter or localparam stays a
  ref_obj (e17, e18). Abstains on an interface (e25).
- (removed at rebase) the package-typedef arm this pass first wrote
  (a package typedef's bound naming another package's typed parameter
  with a computed initializer, typed by that parameter's typespec) is the
  rule pass 618 landed at the same site as § foreignPkgBoundComputedTs618
  (which also takes the untyped source); the hunk, its switch and its
  cases left the patch: C/c01 and C/c02 were 618's PB/pb02 and PB/pb01,
  C/c04 (the typedef's own package keeps the ref_obj) reads EQUAL on the
  base and is relabelled to 618's law.
- **§ caseItemPkgFoldTsAnyInit619** (src/ExprEmit.cpp, the case-item
  stamp beside § caseItemPkgFoldTs116 / § caseItemPkgFoldTsOps423;
  `R11U619_CIANYINIT_OFF`). The two older laws fence the stamp by the
  initializer's form; golden's boundary is "the import copy's Rhs is a
  constant": any initializer except a concatenation the package does not
  fold (§ pkgPackedConcatFolds496) and a value with x/z bits. Extends
  the site's predicate; the old bytes stand behind the switch.

`R11U619_OFF=1` gives the base's bytes: 188 runs (every cell, both
modes) byte-identical to the pristine binary.

## Grid coverage (final binary, 94 cells x 2 modes)

| | default | --elabuhdm |
|---|---|---|
| golden differs from the base | 50 | 48 |
| ours STRICT_EQUAL | 70 | 70 |
| moved to STRICT_EQUAL | 26 | 24 |
| base STRICT_EQUAL, ours not | 0 | 0 |
| cells where idnew prints a key | 2 | 4 |

The six idnew lines are a BASE object the law changes in place, not an
object the law adds beside one:

- F/f_ref, F/f_int_cast (both modes): key `ref_typespec ^constant`. The
  base already holds two unreached ref_typespecs under constants (13 in
  all against golden's 12, which counts the case-item stamp the base
  lacks); the law adds exactly golden's stamp (switch-on minus
  switch-off: one object, the reachable stamp; the walked count equals
  golden's).
- E/e22, E/e23 (--elabuhdm only): the base writes one unreached copy of
  the typedef's bound operation more than golden (2 `operation ^operation`
  against 1); the law turns that copy's `ref_obj W` into the constant
  as in the reached one, so base minus ours is a swap ref_obj ->
  constant + ref_typespec, no added copy.

The verifier read them object by object (tools/probe/v11u619repro): f_ref
and f_int_cast add golden's stamp only; e22 and e23 changed the adjuster's
orphan, which § modTdSubstOrphanErased619v now erases. All four are in
tests/probe.

## Residues

| Cause | Cells | Rows |
|---|---|---|
| import copy of a cast / concat value folded by v1.95 (law 252 / 111 are v1.94) | B/b05-b09, F/f_castcat, F/f_sizedcastref | DivisionOfSize x2 |
| the package's own param_assign value of a conditional / part select / function / negative literal | F/f_cond, F/f_psel, F/f_func, F/f_neg | - |
| a second clone of the module typedef the law does not reach (qualified / bare bound) | E/e16, E/e21 | - |
| a non-top module's typedef parent (pre-existing) | E/e24 | - |
| interface typedef (abstention) | E/e25 | - |
| typedef in a generate scope missing in the elaborated scope | E/e29 | - |
| function return / local variable range | E/e06, E/e07, E/e31 | - |
| unpacked typedef dimension: golden keeps the op with a substituted operand | E/e33 | - |
| package variable range: golden keeps `op(ref_obj W, 1)` | A/a06 | - |
| package typedef, int-encoded / logic foreign parameter (618's site; c07, untyped, reads EQUAL on the base since 618) | C/c08, C/c09 | - |
| wide package values, multidimensional parameters, enum alias, struct typespec (see the census) | - | the "no" rows above |

## Pass 617's abstentions

617's `tpOvrTdCloneKeepsDefRange617` abstains when a typedef bound holds a
qualified (TP/t20) or imported (TP/t26) package parameter because golden
substitutes it in the definition's typedef: § modTdBoundPkgParamSubst619
now writes that substituted definition object, so 617 may copy it and
drop both abstentions. `foreachLoopVarDeclVecTs617`'s abstention on
`pk::W` in a foreach variable's bound (FE/f23) is a variable's bound,
not a typedef's: this law does not reach it, the abstention stays.

## Predicted movers (written before the gate)

- uhdm2rtlil: ibex_tracer default and testflags to EQUAL (both read
  STRICT_EQUAL on the final binary by hand).
- surelog: none to EQUAL expected; rows with a module vector typedef bound
  by an imported package parameter or a case item of a computed package
  parameter may move inside (content scan).
- probe: no regression; the 30 new cases EQUAL.
- svtests / downstream (not run): no change expected; downstream
  ibex_tracer may follow its uhdm2rtlil row.

## Gate

`tests/sweep.sh --corpus "probe surelog uhdm2rtlil"` on the frozen final
binary, exit 0:

- probe: `regressions=0 conversions=13 changes=1 only-fresh=30`. The 30
  fresh are this pass's cases (all EQUAL). Not predicted: 13 older open
  cases convert, all case items of an imported package parameter with a
  computed initializer (r11u114repro/grid/f2/b01 b02 b06 b07 b09 b10,
  r11u210repro/cases/C/c01, v11u114repro/grid/set1/d11 d16 e01 e12,
  set2/m07, set3/e06); v11u114repro/grid/set1/e09 NOT_EQUAL ->
  STRICT_NOTEQUAL (fullname only).
- surelog: `regressions=0 conversions=0 changes=0` (as predicted).
- uhdm2rtlil: `regressions=0 conversions=2` (ibex_tracer default and
  testflags, as predicted).
- svtests, downstream: not run (predicted: no change; downstream
  ibex_tracer may follow its uhdm2rtlil row).

## Content scan (gate against the control sweep of 4079c0e9a)

97 pairs moved in content. The surelog UVM rows (SimpleUVM, MiniAmiq,
SeqDriver, Scoreboard), ApbSlave and 21 ibex / prim rows of uhdm2rtlil
read STRICT_EQUAL (`--canon-fullname 2`) against the PRISTINE binary run
on the gate's own command line in this worktree: the checkout path, not
the pass. What the pass moved:

| Row / case | Moved | Against golden |
|---|---|---|
| ibex_tracer (both modes) | conversion | EQUAL |
| ibex_top_tracing (both modes) | `ref_typespec ^constant` 3379 -> 3385 (golden 3465) | toward; idnew empty |
| param_shadows_wildcard_import (both modes) | one key (the q typedef bound's typespec) | toward; idnew empty; next: R1 value |
| probe r11u114repro/grid/f2/b13, v11u114repro/grid/set1/e03 | `ref_typespec ^constant` 3 -> 4 / 3 -> 5 (golden 4 / 5) | toward, idnew empty, both modes |
| probe r11u252repro/cases/F/f16_repl_operand_ctl, v11u114repro/grid/set2/m02 | 1 -> 2 (golden 4) | toward, idnew empty, both modes |
| probe v11u114repro/grid/set1/e09 | 3 -> 4 (golden 4) | toward (fullname left) |

The verifier's gate and content scan: tools/probe/v11u619repro/README.md.
