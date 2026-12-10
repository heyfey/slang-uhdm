# v11u649repro: verification of pass 649

Adversarial verification (verify-pass) of r11u649repro: four laws over
the materialized copies of a wildcard-imported package parameter
(§ noPortListImpCopyElab649, § impFoldLocatedTyped649,
§ impDefCopyUnaryOpSpan649, § queryArgImpElabValue649). Base 55bd3d0be,
pins Surelog/UHDM v1.96, uhdm2rtlil v0.71.4.

## Verdicts

| Law | Verdict |
|---|---|
| § noPortListImpCopyElab649 | ACCEPT WITH FIX (§ pkgElabFoldGap649v, § impLeftoverGc649v) |
| § impFoldLocatedTyped649 | ACCEPT WITH FIX (§ pkgElabFoldGap649v, § impLeftoverGc649v) |
| § impDefCopyUnaryOpSpan649 | ACCEPT WITH FIX (§ pkgElabFoldGap649v) |
| § queryArgImpElabValue649 | ACCEPT WITH FIX (§ pkgElabFoldGap649v, § queryWholeFoldAbstain649v) |

## What broke on the implementer's binary, and the fixes

All four laws copy the ELABORATED package's fold of the parameter
(pkgValuePa38) to more places. Where the base's elaborated package folds
what golden keeps as an operation, the laws spread that gap:

1. Multi-dimensional packed type under an operator initializer
   (`parameter logic [1:0][3:0] P = 8'({4'h1, 4'h2})`): grid N
   n2_t_pkd2d and M pk2_castcat / pk2td were pristine STRICT_EQUAL and
   CMP_FAIL with the pass (right to wrong). Grid K (72 cells: two- and
   three-dimensional packed, a packed typedef, 12 initializers, with and
   without a port list) shows the boundary: a cast, unary, binary,
   replication initializer stays an operation in golden's elaborated
   package; a fill (`'1`, `'0`), a concatenation or a literal folds the same
   as one dimension. The first fence (any multi-dimensional type) reverted
   r11u131 o04 and r11u254 q04 (converted by the pass, a fill and a
   concatenation): the clause was narrowed to an operator initializer.
2b. Assignment pattern (found by the content scan of the first gate):
   impFoldLocatedTyped649 located the import copy's fold of a pattern
   (`parameter part_info_t [N-1:0] PartInfo = '{...}`), where golden holds
   no constant at that span, only the pattern operation (uhdm2rtlil
   genvar_param_slice_by_struct_array_member and
   loopvar_param_struct_elem_guard: five and one constants gained a
   location; the implementer's README read them as path noise). Grid P (20
   cells: a packed array of packed structs, a two-dimensional vector, a
   packed typedef, a struct, a vector; positional and default patterns;
   with and without a port list): the located copy moved no cell nearer
   (distance unchanged in all, one key golden lacks in each). Clause added:
   the laws abstain on a pattern initializer; both rows read the base's
   content again.
2. Unary plus (`+8'h3`): golden keeps the operation everywhere; the base's
   elaborated package folds; the three copying laws made the cells
   further (N n1_d_plusu, Q q3_d_plusu, G g03 / g07).
3. `$high`, `$low`, `$left`, `$right` of an imported parameter: golden
   folds the whole call, no argument stays; the law wrote a constant and a
   ts reference into the argument where the base had one ref_obj
   (Q q1_f_high, q01_high further).
4. Leftover objects (master note 2): the flipped definition listing goes
   through the port-list path, which leaves parentless constants (ternary
   +1, size cast of a negation 2 -> 6, ranged +2, fill +1); the typed fold's
   ts reference is replaced by a later arm and stays unreached (r11u141 g05,
   r11u131 p05, r11u254 q04 +1 / +2).

Fixes (switch `R11V649_OFF` for all, each its own switch):

- § pkgElabFoldGap649v (`R11V649_FOLDGAP_OFF`, ParamEmit.cpp): the
  predicate of cases 1, 2 and 2b (operator initializer of a
  multi-dimensional packed type; unary plus; assignment pattern); noPortListImpCopyElab649,
  impFoldLocatedTyped649, impDefCopyUnaryOpSpan649 and the QA fallback of
  crossPkgBoundFoldConst9 abstain on it (the base's bytes stand).
- § queryWholeFoldAbstain649v (`R11V649_QUERYWHOLE_OFF`, TypeEmit.cpp):
  queryArgImpElabValue649 abstains under the four whole-fold queries.
- § impLeftoverGc649v (`R11V649_LEFTOVERGC_OFF`, ParamEmit.cpp, called
  from uhdm_main.cpp before the save): the ids minted while noPort or
  impFold wrote a parameter (a window per parameter, plus the typed fold
  itself) are recorded in LawState `gcWin649v`; at the save the
  unreached objects inside a window, or parented on one, with what they
  reach unreached, are erased, except what an unreached object outside
  the windows reaches or what a kept object names as its parent. Nothing
  reached is touched.

## Master note 1: is every fence a golden boundary

Golden's importer definition listing equals golden's elaborated package
listing in every cell of every grid (both views, both modes). So each
fence is judged by golden's elaborated package:

- Assignment pattern: golden keeps it (N n00_ref / n1_d_pattern): boundary.
- Literal: both shapes are one object; no-op fence.
- Unbased fill: r11u141 g05 boundary holds (the fill's located copy).
- Struct, enum: base EQUAL either way; no-op.
- String, real: golden keeps the operation, base's elaborated package
  folds; the scalar clause excludes them: a base gap the fence keeps out
  (residue N n2_t_string, n2_t_real).
- Implicitly typed (no type, no range): golden keeps a cast-of-concat
  operation (N n2_t_ranged / n2_t_untyped: boundary), but folds an
  untyped `-3` in the definition listing (residue N n2_t_untyped_neg):
  the fence is a boundary for casts, not for negation; abstention, no
  worse than base.
- QA generate fence: golden keeps the read inside a generate block for
  literal and computed defaults (Q q00_ref / q5_p_genblk): boundary. The
  base substitutes a literal there (Q q6_lit_genblk): base gap, untouched.
- impDefCopyUnaryOpSpan649: our definition listing equals our elaborated
  package span in every cell; where the base's pkgElabUnaryFoldOpSpan274
  misses (`-3` into logic[7:0], double negation, parenthesized negation,
  reductions, logical not) the cells move nearer, not equal (residues N
  n1_d_neg, n1_d_negneg, n1_d_paren_neg, n1_d_redand, n1_d_castref).
- Note 4 (the older "bare" claim): the importedFold comment and r11u252's
  concatenation exclusion; only r11u252 F f15 / f16 move, to EQUAL.

## Master note 2: the 17 cells with new object keys

Counted all objects and the unreached ones (UhdmListener reach set) of
golden, base and final binary in every cell, both modes (scratch tool
objs.py). Golden has 0 unreached everywhere. Final binary:

| Category | Cells | Unreached base -> final | Reading |
|---|---|---|---|
| A: QA argument constant parented at the call, golden at the importer's param_assign | qa02 qa04 qa05 qa06 qa08 qa09, g1 a01 a03 a05 k03 | equal | the base's shape for a literal argument (qa01): same parent, reached |
| B: size cast of a literal | ic13 b01 b02 a02 qa08 | 5 -> 1 (default), 10 -> 6 (elab) | nearer |
| C: ternary | ic05 b18 | 2 -> 2 | was 3 on the implementer's binary; GC |
| D: `P = Q` | b13 | 3 -> 2 | nearer |
| E: ranged cast | h02 | 1 -> 1 | was +2; GC |
| F: signed cast | e05 b17 | 2 -> 1 | the reached constant at 3:30 (golden 3:40): residue, nearer (17 -> 9) |

No cell of any grid has more unreached objects than the base on the final
binary. One cell reads further by the per-key distance: Q q4_t_ranged
(10 -> 11), a category A shape (the constant replaces the base's ref_obj,
parented at the call) beside the base's own unreached ts reference;
residue.

## Grids (final binary, both modes)

| Grid | Cells | Base not equal | -> EQUAL | nearer | same | further | right->wrong |
|---|---|---|---|---|---|---|---|
| implementer cases | 43 | | 24 | | | 0 | 0 |
| implementer grid | 85 | | 28 | | | 0 | 0 |
| N (noPort, 101) | 100 + 1 Surelog fail | 74 | 32 / 33 | 27 / 26 | 15 | 0 | 0 |
| M (42) | 42 | 33 | 10 | 9 | 14 | 0 | 0 |
| Q (QA, 65) | 65 | 56 | 22 | 9 | 24 | 1 (q4_t_ranged) | 0 |
| K (multi-dim, 72) | 72 | | 4 | | | 0 | 0 |
| P (patterns, 20) | 18 + 2 slang rejects | 14 | 0 | 0 | 14 (base bytes) | 0 | 0 |
| candidates (20) | 20 | 15 | 8 | 2 | 5 | 0 | 0 |

Switch-off identity (final binary, 384 cells x 2 modes; 4 more cells slang
rejects): `R11U649_OFF=1`, the four `R11U649_*_OFF` together, give the
pristine bytes; `R11V649_OFF=1` and the three `R11V649_*_OFF` together give
the implementer's binary's bytes, on every cell.

Cases: tests/probe/v11u649repro/cases (G, K, L, N, Q; STRICT_EQUAL both
modes on the final binary). Residues: tools/probe/v11u649repro/residue.

## Predicted movers (written before the gate)

- probe: the implementer's conversions (r11u131 o04, p05; r11u141 g05;
  r11u252 F f15, f16; r11u254 q04; v11u114 m02) and changes (r11u210 p04,
  v11u192 k11); the new cases of r11u649repro and v11u649repro.
- surelog: none.
- uhdm2rtlil: DivisionOfSize, both modes, to EQUAL.
- svtests: none.
- content (written before the first gate): ParamTypespec,
  WildcardCastFold toward golden as on the implementer's binary;
  param_packed_2d_elem_select_int_typespec may keep the base's content.
- after the first gate (binary before 2b): the same, and
  genvar_param_slice_by_struct_array_member and
  loopvar_param_struct_elem_guard back to the base's content (2b);
  sv-tests: the UVM rows move by the checkout path only.

## Gate (probe, surelog, uhdm2rtlil, svtests; final binary)

Exit 0, law index current.

- probe: regressions=0 conversions=7 changes=2 only-fresh=76 (the 30
  cases of r11u649repro and 46 of v11u649repro, all EQUAL). Conversions:
  r11u131 o04_typedef_imp and p05_import, r11u141 g05_two_params_unread,
  r11u252 F f15 and f16, r11u254 Q q04_ctrl_unq, v11u114 set2 m02.
  Changes: r11u210 P p04 (file -> depth), v11u192 K k11_program_owner
  (value -> fullname). As predicted.
- surelog: regressions=0 conversions=0.
- uhdm2rtlil: regressions=0 conversions=2 (DivisionOfSize, both modes).
- svtests: regressions=0 conversions=0 changes=0.

## Content scan against the base's control sweep

294 pairs moved in content (the first gate's scan, before 2b, had 298).
Suite pairs, each rerun with the base binary on the row's own command line
in this worktree and compared with `uhdm-strictcmp --canon-fullname 2`:

- strictly equal to ours (the checkout path in `__FILE__` strings and
  included-file names is the only difference from the control): the 19
  ibex rows, prim_lfsr_perm (uhdm2rtlil, both modes), ApbSlave, MiniAmiq,
  Scoreboard, SeqDriver, SimpleUVM (surelog); the 156 UVM rows of
  sv-tests (sampled: uvm_agent_active, 18.13.1--urandom_3, easyUVM top,
  strictly equal). Tnoc (surelog, both modes) and sv-tests tnoc read
  RAW_STRICT_EQUAL; no law of the pass traces in sv-tests tnoc.
- content moved toward golden (uhdm-dump lines differing from golden,
  base -> final): ParamTypespec 169 -> 77 (both modes),
  param_packed_2d_elem_select_int_typespec 411 -> 396 (both modes; open
  rows, verdict unchanged), WildcardCastFold 840 -> 823 (default) and
  1062 -> 1045 (testflags; open, CW and CR remain), DivisionOfSize
  converted.
- genvar_param_slice_by_struct_array_member and
  loopvar_param_struct_elem_guard: moved on the implementer's binary (a
  located constant golden lacks), back to the base's content (2b).

uhdm2rtlil rows whose bytes moved and whose verdict stays not equal:
param_packed_2d_elem_select_int_typespec (both modes, toward golden).

## Residues

- G g03_plus, g05_bits_pk2_op, g07_bits_plus, g09_pk2_not_pl; N n1_d_plusu:
  the base's elaborated package folds what golden keeps (pkgValuePa38);
  the laws abstain, base bytes.
- Q q01_high, q1_f_high: golden folds the whole call; base bytes for the
  argument (the module copy still moves by impFoldLocatedTyped649, distance
  equal).
- Q q4_t_ranged: category A shape, per-key distance 10 -> 11, no new
  unreached object.
- Q q5_p_genblk, q6_lit_genblk: golden keeps the read in a generate block;
  the literal one is the base's gap.
- N n2_t_untyped_neg, n2_t_string, n2_t_real, n1_d_pattern, n2_t_ranged,
  n2_t_untyped, n1_d_neg, n1_d_negneg, n1_d_paren_neg, n1_d_redand,
  n1_d_castref; Q q1_f_size, q3_d_plusu, q4_t_pk2; L l06, l07; P
  p_sarr_pos_np, p_vec_dflt_np: see the clause table and the notes above.
- impLeftoverGc649v leaves the base's own leftovers (outside every
  window): no cell reaches golden's zero unreached where the base had any.

## Landing check (master, land-change 1a)

On the head after pass 646, landing binary against the control binary of
that head, both modes, every cell read by the list of all objects
(`idlist`, `idnew.py`).

Held-out grid: 26 cells under `landing/` (h01 to h26) on the axis the
grids N, M and Q vary one property at a time from one reference cell:
what the package parameter is and depends on (a package localparam, a
parameter over another parameter of the same or another package, typed
by a package typedef, by an enum, a signed vector, a shift, a
replication, a ternary, a fill, a minus of a parameter), crossed with
where the importer reads it (a continuous assignment, always_comb, a
function body, a port range, a generate condition and loop bound, a
module localparam, `$clog2` and `$bits` in a range and a localparam, an
initial block, a concatenation) and who imports (a named import, the
header, a child instantiated twice, an interface, no import with a
qualified read).

- 22 of 26 read STRICT_EQUAL in both modes on the landing binary (13 of
  them not equal on the base: h01, h04 to h06, h11, h13, h16 to h20,
  h25, h26; the other 9 equal before and after).
- No cell has more objects beyond golden than the base, in either mode.
- h21 (an interface importer) moves from CMP_FAIL to STRICT_NOTEQUAL
  fullname: nearer, open.
- h22 (qualified read, no import) and h15 (enum-typed) keep the base's
  bytes; h23 (ternary read in a concatenation) is not equal before and
  after with the same objects.
- `idnew.py` prints a key in two cells:
  - h16 (`logic [$clog2(W)-1:0] b`): `constant 6:17` under the
    sys_func_call. Golden has the same constant with the param_assign as
    its parent: the verifier's named residue (the query argument's
    constant is parented at the call, a parent field; the cell reads
    STRICT_EQUAL). The first pairs of the query laws (QA qa02_plus,
    Q q02_bits) show the same key.
  - h14 (`parameter w_t W = w_t'(3 + 1)`, a parameter typed by a package
    typedef and cast to it): golden's importer listing holds a constant
    spanning the cast (3:21 to 3:32); the base keeps the cast operation
    there; the landing binary writes the constant, at the operand's span
    (3:26), because the base's own elaborated package folds there (not
    this pass's). Objects beyond golden 14 to 10, golden's objects
    missing 18 to 21 (the base's operation carried a copy of the
    typedef's typespec that golden holds elsewhere), dump lines
    differing 155 to 144: nearer, open, a residue.

First clause pair of every law, rerun in both modes: golden differs
across each pair as stated. The pair of impFoldLocatedTyped649
(if01_castcat_pl / ic11_hex_np) varies the initializer and the port
list together; written clean as `landing/X_f1_operator_initializer` /
`X_f2_literal_initializer` (the port list kept, the initializer alone
changed): the operator cell converts (CMP_FAIL to STRICT_EQUAL, both
modes), the literal cell is equal on both binaries with the same bytes.

### The landing gate

Full gate on the landing binary at the head after pass 646: exit 0,
`regressions=0` on all five stages. uhdm2rtlil DivisionOfSize, default
and testflags, to CMP_EQUAL; probe 7 conversions (r11u131 o04 and p05,
r11u141 g05, r11u252 F f15 and f16, r11u254 q04, v11u114 m02), 2 changes
(r11u210 p04 to `depth`, v11u192 k11 to `fullname`) and 76 new cases,
all EQUAL; Surelog suite, sv-tests and downstream: no verdict moved.
These are the verifier's predicted movers and no other.

Content scan against the control sweep: the converted rows, the new
cases and three open tests in both modes, each read against golden by
the list of all objects (objects beyond golden, golden's objects
missing, before to after):

| row | beyond golden | golden's missing |
|---|---|---|
| ParamTypespec, default | 15 to 5 | 21 to 12 |
| ParamTypespec, testflags | 18 to 8 | 21 to 12 |
| WildcardCastFold, default | 50 to 26 | 82 to 62 |
| WildcardCastFold, testflags | 77 to 53 | 82 to 62 |
| param_packed_2d_elem_select_int_typespec, both | 28 to 10 | 25 to 10 |

`idnew.py` prints one key in ParamTypespec and in the converted
DivisionOfSize: the constant of the `$bits` argument under the
sys_func_call, which golden holds with the param_assign as its parent
(the parent residue above; DivisionOfSize reads STRICT_EQUAL, and
STRICT_NOTEQUAL parent with `--parent 3`, where the base is not equal).

Byte comparison: Surelog suite 22 of 1252, uhdm2rtlil 36 of 3182,
downstream 20 of 1595. Beyond the rows above, every one reads
STRICT_EQUAL against the control's database, and `uhdm-dump` of the two
is identical line for line. Two kinds, by the list of all objects:
- unreached objects fewer, nothing added (§ impLeftoverGc649v erases
  what the import-copy laws minted inside a window the base also left
  objects in): AssignmentPatternInAssignmentPattern 4, Earlgrey_0_1 129,
  HierPathStructTypespec 1, IntegerConcat 1, LogicArrayParam 2,
  ParamConstPush 1, genloop_inst_no_override_pkg_param_child 2,
  lrm_package_export 10. In Earlgrey_0_1, default mode, 12 of the 129
  erased unreached objects had the key of an object golden holds and
  ours lacks (golden's missing 23225 to 23237 by key count); they were
  not reachable in ours before either.
- the same objects, numbered differently (a law mints an object the
  collector erases, and the ids after it shift): OverriddenTableSelect,
  ParamCast, ParamOverload2, 2DParameterOfInstance,
  block_local_packed_struct_array_dyn_write,
  dyn_elem_member_slice_compound_write,
  enum_funcsized_member_replication,
  func_const_table_packed_elem_select,
  pkg_packed2d_localparam_elem_addr_decode, prim_lfsr_perm and the ibex
  rows (in the downstream stage also ibex_core and ibex_lockstep).
