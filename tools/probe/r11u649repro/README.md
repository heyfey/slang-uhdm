# Pass 649 (r11u649repro): a folded value golden writes where ours keeps the operation

Base c00b8f0b6 (slang v12.2, Surelog and UHDM v1.96, uhdm2rtlil v0.71.4).
Implementer pass; no independent verifier has run yet.

## Table by cause

| Test (mode) | What differs first | Where, which view | Cause | Taken |
|---|---|---|---|---|
| DivisionOfSize (u, /d and /t) | `vpiDecompile`: golden a folded constant, ours the operation | the import copy of a package parameter (`$bits`-sized, cast over a concatenation) in the importer's definition listing and elaborated instance; the `$bits(P)` argument of a range bound | C1 (definition listing of an import copy in a module without a parameter port list), C1b (location and typespec of the fold), C2 (query argument over a non-literal package parameter) | yes |
| WildcardCastFold (s, /d and /t) | `vpiSize`: the import copy's fold | definition listing of the importer (no port list) | C1, C1b; behind them: `a inside {UCODE}` where golden substitutes the import copy's folded value (x/z digits) and ours keeps the reference (cause CW, residue WC/w01; the literal form w04 differs on the base too), and the ranged-untyped localparam's int_typespec range (cause CR, residue IF/h04, on the base for a literal) | C1, C1b; CW and CR not taken |
| ibex_dummy_instr (u /d), ibex_if_stage (u /d) | `vpiDecompile` | the elaborated clone of an imported package typedef's range (`W-1`, W a package parameter) is folded in golden (INT:31 at W's span, size 64) for a module element written with the bare imported name; golden also writes a fresh alias-target clone; the qualified `pk::t_t` is equal on the base | C3: typedef range fold through a wildcard import (residue TD/c04, c06, c07); the rows also hold parent-only differences in package tagged patterns | no |
| prim_lfsr_perm (u /d) | `vpiDecompile` | an override `.SP(PD)` with PD a multi-dimensional package parameter (concatenation kept as an operation): golden's instance param_assign Rhs is a folded constant shared with the continuous assignment, located at the formal's default; ours copies PD's operation (1-D is equal on the base) | C4 (residue OV/d04) | no |
| struct_array_elem_pattern_assign (u, /d and /t) | `vpiSize` | definition view writes `pick[2*n+1].h` as a bit_select where golden has a hier_path; the elaborated view folds `2'(k)` (genvar cast in a pattern) to an unparented constant | two separate causes (pass 642 left them) | no |

## Laws

### § noPortListImpCopyElab649 (ParamEmit.cpp, R11U649_NOPORTIMPELAB_OFF)

Golden's rule: a module's (or interface's) definition listing of a
materialized import copy of a TYPED (or ranged) package parameter is a
clone of the elaborated package's param_assign (CompileHelper.cpp,
importPackage), whether or not the importer has a parameter port list.
modDefImportShape writes that shape only for importers with a port list;
this law takes the other cell. The separate definition-view left side
(upLhs9) keeps its typespec clone under the flip. Clauses and pairs:
CLAUSES. Abstains: an implicitly typed parameter (golden keeps the
operation, e14), an unpacked array (as with a port list, e08), a
function scope, a struct-typed parameter (r11u268 Q, r11u61 h1), an
assignment-pattern default (Surelog DefaultPatternAssign, ic14) and a
literal default (r11u141 g05). The first gate run, without the last
four fences and without the generate fence of § queryArgImpElabValue649,
read 35 probe and 2 Surelog-suite regressions; every one reads the base
bytes again on the final binary.

### § impFoldLocatedTyped649 (ParamEmit.cpp, R11U649_IMPFOLDLOCTS_OFF)

Golden's rule: the folded import copy of a typed (or ranged) package
parameter is located at the initializer and carries the parameter's
typespec reference, in the definition listing and in the elaborated
instance; the older "bare constant" shape (no location, no typespec)
holds for implicitly typed parameters only (e14). A size cast of a
literal (`3'(1)`) abstains: impSizeCastFoldLocated252 already writes
the copy golden reads there, and this constant is not reached (stamping
it only added unreached objects: grid b01, f01, h01, measured by
switching the law off: same dump, fewer objects). Golden v1.95 and v1.96
read the same here; the older bare claim was measured on untyped cells.

### § impDefCopyUnaryOpSpan649 (ParamEmit.cpp, R11U649_IMPUNARYSPAN_OFF)

Golden's rule: in the importer's definition listing the folded copy of
a prefix-unary initializer sits at the operator token (`~3'h1` 3:30-31,
`-3` 2:22-23), as the package's elaborated listing writes it
(pkgElabUnaryFoldOpSpan274); the elaborated instance spans the whole
initializer.

### § queryArgImpElabValue649 (TypeEmit.cpp, R11U649_QUERYARGELAB_OFF)

Golden's rule: a `$bits`/`$clog2` argument naming an imported package
parameter is substituted by the parameter's value whatever its default
is written as: Surelog clones the importer's param_assign Rhs when it is
a constant. The base substituted only literal defaults (pkgParamConst);
the law falls back to the elaborated package's folded Rhs
(pkgValuePa38). A qualified spelling drops the typespec reference (and
the dropped reference is erased from the file). A value that is not a
constant (multi-dimensional concatenation, qa07) abstains, and so does
a call written inside a generate block, where golden keeps the read for
a literal and a computed default alike (scratch grid k01; r11u198 O,
r11u115 p12, v11u115 f1). The base's substitution of a LITERAL there
(k01) is a separate open gap, not touched.

## Grid

Cells under the scratch grids g1 (`$bits(P)` uses), g2 (value forms, no
port list), g5 (port list / no port list, interface, body forms), g6/g8
(port-list controls), g7 (ranged parameters), gq (query arguments), gw
(wildcard `inside`), g3 (typedef range), g4 (override); the cases and
residues here are a selection of them. Coverage and the object check
stand in the pass report.

Objects neither golden nor the base has (idnew): every key printed is
one of
- the `$bits` argument constant's parent: golden parents it at the
  param_assign it was cloned from, ours at the call; the base writes the
  same for a literal-valued parameter (qa01), so the parent records do
  not rise against the literal form;
- the second constant the base already writes and leaves unreached per
  import copy (one per view: ic13 counts 122 objects on the base, 125
  here: -2 for the folded operation, +4 for the restored left-side
  typespec clone golden has, +1 for the elaborated fold's reference);
  the same duplicate stands on the base with a port list (g6 f01);
- the ternary branch fold's parentless constants (ic05: 3 against the
  base's 2), exactly the base's count for the port-list form (g8 t01);
- the ranged castcat residue h02's references (the residue's base gap).

Per switch, no law changes only unreached objects: each switch set
alone either changes the dump or (§ noPortListImpCopyElab649 on size
casts of literals) leaves the dump and REMOVES three objects.

## Residues

- IC/e14 (untyped cast over a concatenation; the elaborated module copy
  is bare in golden, ours differs on the base already), IC/e08 (unpacked
  array), IC/e05 (signed cast: the elaborated package's fold differs,
  both header forms).
- IF/h01, h03, h04: ranged-untyped parameters, the range int_typespec
  gap of the base (h04, literal) remains.
- WC/w01, w04: `inside` over an imported parameter (cause CW).
- TD/c04, c06, c07: cause C3. OV/d04: cause C4.

## Predicted movers (written before the gate)

- uhdm2rtlil DivisionOfSize, default and testflags: to EQUAL.
- WildcardCastFold (both modes): stays open (CW, CR behind C1).
- ibex_dummy_instr, ibex_if_stage, prim_lfsr_perm,
  struct_array_elem_pattern_assign: stay open.
- No regression; other open rows may move closer (any module without a
  parameter port list importing a typed package parameter with a folded
  initializer).

## Grid coverage (final binary)

84 grid cells with a golden (one more Surelog rejects): golden differs
from the base in 48, the final binary is strictly equal in 28 of them
(the other 20 are the residues and causes not taken), and no cell equal
on the base leaves equal. Every case under tests/probe/r11u649repro
reads strictly EQUAL; every switch of the pass set gives the base bytes
on every case, residue and the regressed cases of the first run.

## Gate (probe, surelog, uhdm2rtlil; final binary)

- probe: regressions=0 conversions=7 changes=2. Conversions: r11u131
  o04_typedef_imp and p05_import, r11u141 g05_two_params_unread, r11u252
  F f15 and f16 (the definition listing of a folded import copy in an
  importer without a port list, the cells the stale "bare" claim left
  open), r11u254 Q q04_ctrl_unq, v11u114 set2 m02. Changes: r11u210 P p04
  (file -> depth), v11u192 K k11_program_owner (value -> fullname).
- surelog: regressions=0 conversions=0.
- uhdm2rtlil: regressions=0 conversions=2 (DivisionOfSize, both modes),
  as predicted.

## Content scan against the base's control sweep

96 pairs moved in content. Probe pairs: the conversions and changes
above. Suite pairs, each rerun with the base binary on the row's own
command line in this worktree:
- strictly equal to ours (only the checkout path inside `__FILE__`
  strings and included-file names differs from the control): the 19
  ibex rows, prim_lfsr_perm, genvar_param_slice_by_struct_array_member,
  loopvar_param_struct_elem_guard (both modes each), ApbSlave, MiniAmiq,
  Scoreboard, SeqDriver, SimpleUVM.
- content moved, toward golden: ParamTypespec (s, both modes; the
  import copy's cast fold, golden's operation count reached, 169 -> 77
  dump lines from golden), param_packed_2d_elem_select_int_typespec (u,
  both modes; same fold, 411 -> 396), WildcardCastFold (s, both modes;
  840 -> 823, CW and CR remain), DivisionOfSize (converted).
