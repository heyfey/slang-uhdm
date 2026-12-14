# r11u729repro — a function table over a named element typedef, a nested default fill

Implementer pass 729. Base: 8ef957233 (dev/slang-v12.2-surelog-v1.96-uhdm-v1.96-uhdm2rtlil-v0.71.4).
No independent verifier has run yet (the verify pass follows).

Direction everywhere: LHS, `<`, golden = Surelog v1.96; RHS, `>` = ours.

## Result

Both rows convert, in both modes (round two). They share one source shape:
ParamUnpacked2DDefault (Surelog suite) and param_2d_unpacked_default_map
(uhdm2rtlil).

| row | mode | base | round one | round two |
|---|---|---|---|---|
| ParamUnpacked2DDefault | default | NOT_EQUAL | NOT_EQUAL | STRICT_EQUAL (597 objects) |
| ParamUnpacked2DDefault | testflags (`-elabuhdm`) | NOT_EQUAL | NOT_EQUAL | STRICT_EQUAL (540 objects) |
| param_2d_unpacked_default_map | default | NOT_EQUAL | NOT_EQUAL | STRICT_EQUAL (823 objects) |
| param_2d_unpacked_default_map | testflags | NOT_EQUAL | NOT_EQUAL | STRICT_EQUAL (733 objects) |

Round one's table by cause stands below. Round two removed the rest, in
this order (each divergence found by uhdm-cmp, then by a canonical dump
diff over every object, the unreachable ones included):

1. The function return and the definition view's parameter bound an alias
   clone of `map_t`. Golden binds the typedef itself
   (§ namedElemTdRetSharesTd729, § namedElemDefParamSharesTd729).
2. The typedef's element reference bound the bare `ent_t` typedef. Golden
   binds an unparented clone of it with an alias reference back to it, one
   per typedef declaration (§ namedElemTdElemAliasClone729).
3. Golden's weakly referenced evaluation leftovers were missing. These are
   the BIN constant the fold hands back (no parent), its typespec reference,
   the `map_t` copy that reference binds, and that copy's element and alias
   copies. Under `-elabuhdm` the copy's `2**W` operand is also reduced to an
   unparented `INT:16` (§ foldIndexReadTsCopy729 and its uhdm_main.cpp
   reduction).
4. The elaborated `IdMap` row had no vpiOverriden in the instance that keeps
   the default (§ defaultFillRangeOvStamp729).
5. The override `'{'{5, 1}, '{9, 2}}` had a typespec reference golden lacks,
   because nothing in a continuous assignment reads `IdMap`
   (§ ovPatTsNeedsContAssignRead729). It also had a size on the reordered
   first row (§ ovPatFirstRowSize729).

Golden's counts, for every object round two writes:

- The `ent_t` alias clone: one per typedef declaration over the element
  (M m5: 1, m7: 2), not one per instance.
- The fold leftover set (constant, reference, `map_t` copy, element copy,
  alias copy): one per parameter and instance that a continuous assignment
  selects with a non-constant index, not one per reader (S s2: 1, s4 two
  parameters: 2, s6 s7 s8 with one, two and three instances: 1 2 3, s9
  override: 2, s10 always_comb reader: 1). None for a constant index (s3), a
  whole read (R r2), a value that is not a call (s12), or a keyword vector
  typedef (s13).
- The `INT:16` reduction leftover: one per copy, under `-elabuhdm` only.

## Table by cause (the target shape)

| cause | golden / ours (base) | taken |
|---|---|---|
| (a) `map_t ret = '0;` in `build_map` | `ref_var` / `packed_array_var` | § namedBasePackedDimsLocalIsRefVar729 |
| (a') the module wire `ret` | a `logic_net` at `return ret` (24:12) / none | the wire clause of the same law (see Laws) |
| (b) the second `for (int unsigned i ...)` | its constants stamp the FIRST loop's `int_typespec` (evalFunc keeps the first `i` by name) / its own | § forInitStampFirstOfName729 |
| (c) `IdMap [MapEntries-1:0][0:1] = '{default: {32'b0, 32'b0}}` | a nested `array_expr` per dimension over one shared BIN leaf / operation 75 over a tagged pattern | § defaultFillNestedIntArray729 |
| (d1) `IdTable = build_map()` not folded | the elaborated call folds (one written packed dimension over a named element) / the gate counted two dimensions | § namedElemTypedefOneDimFolds729 |
| (d2) the fold's form | BIN `64'b...` (the select write's form) / UINT: the run stopped at `ret[IdMap[i][0]]` (the index reads a parameter) | § paramRootSelIndexReadsParams729 |
| (d3) the parameter's typespec | a copy of the `map_t` listing (instance, range, element `ent_t` copy with alias to a second copy) / an alias clone | § namedElemParamCopy729 |
| (e) evaluation leftovers | weakly referenced BIN constant, its typespec copy, `ent_t` alias clone / two `map_t` alias clones | no (residue T/t1) |

## Laws

Six laws; each switch off brings the base's bytes back (all 93 grid cells, both
modes, identical dumps with every `R11U729_*_OFF` set).

- **§ namedBasePackedDimsLocalIsRefVar729** (TaskFuncEmit.cpp
  `ownNamedAliasLocalIsRefVar484`, `R11U729_PACKEDALIASLOCAL_OFF`): a
  subroutine local typed by a typedef whose written base is a named typedef
  WITH packed dimensions (`typedef ent_t [3:0] map_t`) is a `ref_var`, as §
  484's bare alias is: compileTypedef takes the DummyType branch for a named
  base whatever dimensions follow (CompileType.cpp:421 falls to the ref_var
  arm). The wire clause (ExprEmit.cpp, the § 481/549 mint): such a local takes
  the module wire only when the function body holds a `for` loop or a
  `begin` block, at the first reference outside them (N n1 n3 at `return
  ret`, n2 at `ret = 0`; a1 b1 none).
- **§ forInitStampFirstOfName729** (TaskFuncEmit.cpp
  `stampEvalFuncLocals497`, `R11U729_FORINITFIRST_OFF`): evalFunc's
  `local_vars` keeps a for-init variable by NAME and never removes it
  (UHDM ExprEval.cpp 8596-8616), so a later loop's variable of the same name
  stamps the first loop's typespec, unless an enclosing local of that name
  is visible.
- **§ defaultFillNestedIntArray729** (ParamEmit.cpp,
  `R11U729_DEFFILLNESTED_OFF`): a parameter of two or more unpacked
  dimensions of the `int` keyword with `'{default: v}` is a nested
  `array_expr` per dimension over ONE shared leaf (CompileHelper.cpp
  ~3570-3790): an unsized literal UINT size 32, a sized literal in its own
  form, a concatenation of sized literals one BIN of its bits (size
  min(32, width), no decompile). `logic [31:0]` and `integer` elements are not
  expanded (d20 d21). Abstains on `'1`, a negated literal, an overridden or
  imported parameter.
- **§ namedElemTypedefOneDimFolds729** (ParamEmit.cpp,
  `R11U729_NAMEDELEMDIM_OFF`): Surelog's isMultidimensional counts the
  parameter's OWN typespec's ranges; `ent_t [N:0]` has one, so the elaborated
  call folds (our gate counted canonical packed dimensions, two).
- **§ paramRootSelIndexReadsParams729** (TaskFuncEmit.cpp,
  `R11U729_SELIDXPARAM_OFF`): an index of a select write in a call run from a
  parameter initializer reads parameters (reduceExpr reaches the same getValue
  functor § paramRootCondReads575 reads); a continuous assignment's call does
  not (g04). An element select only: an indexed part select abstains (G/g07;
  the first gate read Surelog suite Func128Bits CMP_EQUAL to STRICT_NOTEQUAL
  there, `calcBaseAddrs[i * ADDR_WIDTH +: ADDR_WIDTH]`, golden's return copy
  leaving its range names empty).
- **§ namedElemParamCopy729** (ParamEmit.cpp,
  `R11U729_NAMEDELEMCOPY_OFF`): the parameter is typed by a copy of the
  typedef's listing (instance, range with names under `<param>.map_t`,
  element reference `<param>.map_t` to an `ent_t` copy with no instance whose
  alias `<param>.map_t.ent_t` binds a second copy that keeps it). Applied in
  the definition view too: a module below the top writes it there (the uhdm2rtlil
  row's `work@remap.IdTable`), and a top module's folded call binds it (f9).

### Round two laws

Each has a `R11U729_*_OFF` switch. With every switch off, all 185 grid cells
in both modes give dumps identical to the base's.

- **§ namedElemTdElemAliasClone729** (TypeEmit.cpp,
  `R11U729_TDELEMCLONE_OFF`). Applies to a module typedef of packed
  dimensions over an element typedef that is written with a keyword. Its
  element reference binds an unparented clone of the element typedef, with
  no instance and with an alias reference back to the typedef. M m1 has the
  clone; m4, whose element is a typedef over another typedef, binds that
  typedef. A `bit` element (m8) abstains.
- **§ namedElemTdRetSharesTd729** (TaskFuncEmit.cpp,
  `R11U729_RETSHARETD_OFF`). The return variable of such a typedef binds the
  typedef itself and keeps the return type's span. A keyword two-dimensional
  vector typedef keeps the alias clone (L k2).
- **§ namedElemDefParamSharesTd729** (ParamEmit.cpp,
  `R11U729_DEFPARAMSHARE_OFF`). The definition view's parameter of such a
  typedef binds the typedef itself. § namedElemParamCopy729 no longer runs
  there.
- **§ foldIndexReadTsCopy729** (TaskFuncEmit.cpp, `R11U729_FOLDTSCOPY_OFF`;
  the reduction is in uhdm_main.cpp). A parameter folded from a call that a
  continuous assignment of its scope selects with a non-constant index
  (`T[i]`) gets golden's evaluation leftover set: an unparented constant
  (the folded value, decompile the bare bits), its typespec reference, a
  copy of the typedef with no instance, and the element and alias copies.
  Under `-elabuhdm`, UhdmAdjuster reduces an operation under an operation in
  the copy's bounds, which its own walk never reaches; uhdm_main.cpp does
  the same after the adjuster.
- **§ defaultFillLeafReadShares729** (ModuleEmit.cpp,
  `R11U729_FILLLEAFREAD_OFF`; one-dimensional registration
  `R11U729_FILLLEAFREAD1_OFF`). A continuous assignment that reads one
  element of an expanded `'{default: v}` parameter takes the expansion's
  leaf. A sized literal's or a concatenation's leaf is held itself and
  re-parented (D d4 d5 d7 d14, Q q1 q3 q4). An unsized literal's leaf is
  copied at its span (D d2 d6 d11 d13, V v2). A narrower left side abstains
  (Q q2).
- **§ defaultFillRangeOvStamp729** (ParamEmit.cpp, `R11U729_FILLOVSTAMP_OFF`).
  An `int` parameter whose `'{default: v}` Surelog expands is stamped
  vpiOverriden in an instance that overrides a parameter named in one of its
  unpacked dimensions. The stamp holds even though the array itself is not
  overridden (V v1 v2 v8 v10 v12 v13 v17). No stamp for constant dimensions
  (v3), for no override (v4), for a `byte` element (v18), or for an index key
  beside the default (v11).
- **§ ovPatTsNeedsContAssignRead729** (ParamEmit.cpp,
  `R11U729_OVPATTSREAD_OFF`). This refines § ovUnpackedArrActualTree529: over
  a descending dimension, the override tree is typed only when the instance
  reads the parameter in either of these:
  - a continuous assignment, including a net declaration's assignment
    (V v7 v23 v31 v33);
  - an assignment or a parameter inside a generate block (v32 v38).

  It is untyped when nothing reads the parameter (v19), and when only an
  always_comb (v22), a function (v20 v21) or a module-level localparam (v30)
  reads it.
- **§ ovPatFirstRowSize729** (ParamEmit.cpp, `R11U729_OVPATROWSIZE_OFF`).
  Among the row patterns of such an override, only the first written row
  carries a size. Over a descending dimension that row is reordered to last
  (V v7 v34). An ascending dimension keeps it first (v35, base-equal).
- **§ ovPat2DBindsParamTs729** (ParamEmit.cpp and uhdm_main.cpp,
  `R11U729_OVPAT2DTS_OFF`). The typed override tree of a parameter with two
  or more unpacked dimensions binds the elaborated parameter's own array
  typespec (V v33 v36 v37). A one-dimensional tree keeps a copy of its own
  (r11u529 HP h06 h07).

Clauses and their cases: CLAUSES. Cases that are STRICT_EQUAL in both modes
are under tests/probe/r11u729repro/cases (C: 12, D: 11, G: 4, L: 1, M: 2,
Q: 3, R: 3, T: 3, V: 20; 59 cases). The full grids, residues included, are
under tools/probe/r11u729repro/cases. Round two added L (g10), R (g11),
S (g12), M (g13), Q (g14) and V (g15). Over the 185 grid cells, 78 are
STRICT_EQUAL in both modes, against 17 on the base. No cell is less equal
than on the base, by the canonical dump diff over every object.

## Residues

Round one's three residues:

- **The extra elaborated range-operation copy** (T t1 t2, E e1 e3, F f8).
  It was the return's alias clone, removed by
  § namedElemTdRetSharesTd729. T t1 t2, E e1 and F f8 are now STRICT_EQUAL
  in both modes. E e3 stays, at the local binding named under the third
  residue.
- **The default-fill leaf left without a parent** (D d4 d5 d7 d14). Taken by
  § defaultFillLeafReadShares729: these cells and D d2 d6 d11 d13 are
  STRICT_EQUAL in both modes. D d8 `'1` and D d9 `-1` stay abstained. D d17
  (overridden instances) is still not equal.
- **The definition-view copy** (H h01 h03 h04, F f9, A cells). The copy is
  gone (§ namedElemDefParamSharesTd729). These cells now stop at causes of
  their own:
  - H h01 h03: a whole read `assign o = P` of the parameter. Golden types
    the constant by an unbound, locationless logic_typespec of the outer
    range only. Not written.
  - F f9 and E e3: a local `map_t r;` with no initializer binds the base's
    alias clone where golden binds the typedef.
  - A a1 a2 a4 a5 a6: a select write with a constant index
    (`ret[1] = 4'd3;`). Golden binds the written reference's actual to the
    select itself and writes one more module-level object. This cause was
    already there on the base. A a3 is unchanged from the base.

Other residues:

- V v30 (a module-level localparam `Q = P[0][1]` over a descending override):
  golden folds Q to 1, where IEEE 1800-2017 7.4.6 reads P[0][1] = 2 (P[0] is
  the last row `'{9, 2}`). Not modelled.
- V v31 (a net declaration reading the override): golden folds the
  initializer to a constant; ours keeps the var_select. Not taken.
- V v14 (`'{default: 8'h82}` over `int unsigned`): golden keeps the literal's
  HEX form in the one-dimensional expansion. Not taken (§ 140's expansion).
- B/b6 (enum element), B/b7 (process local), E/e7 (enum element), G/g06 and
  H/h05 (generate-block parameters): unchanged.
- B/b8 (`ent_t [1:0][3:0]`). This is the minimal source, confirmed on
  Surelog 1.96 with `surelog -parse -nobuiltin -nocache dut.sv`, and with
  `-elabuhdm` added:

      typedef logic [3:0] ent_t;
      typedef ent_t [1:0][3:0] map_t;
      function automatic logic [3:0] f(int k);
        map_t ret;
        ret = '0;
        ret[1][1] = 4'd3;
        return ret[0][k];
      endfunction
      assign o = f(1);

  In both modes, the elaborated cont_assign's Rhs is a constant with
  `vpiSize:4`, `BIN:1` and `vpiConstType:3`, with no decompile, typed
  `work@dut` -> the return's `logic_typespec` 4:22-4:33. By IEEE 1800-2017
  the value is 0:
  - `'0` fills every bit (5.7.1);
  - the write `ret[1][1] = 3` changes element [1][1] only (7.4.6, indexing
    of a packed array);
  - `f(1)` returns `ret[0][1]`, an element that was never written
    (13.4.3, constant functions).

  So the law keeps abstaining.

## Other target rows (read, not taken)

| row | first divergence (base) | key distance |
|---|---|---|
| struct_array_param_pattern (u) | `pi_pkg` param_assign `DecLcStateWidth = 5`: golden none at that position / ours a UINT constant typed by `int_typespec` 7:13 | 398 |
| ibex_dummy_instr (u) | the range of a module parameter's copy of a package typedef: golden `INT:31` at 720:18-720:27 / ours the `LfsrWidth-1` operation | 610 |
| FuncStructVal (s) | an operand at 499:39: golden `UINT:32` under the operation / ours an unparented `INT:32` | 861 |

No scratch build removed a cause on these three rows: the brief's chain of
three divergences per row is not met for them.

## Predicted movers, round two (written before the gate)

Status conversions:

- ParamUnpacked2DDefault, default and testflags (surelog);
- param_2d_unpacked_default_map, default and testflags (uhdm2rtlil);
- the probe stage: only-fresh = 59 (this pass's gate cases).

No regression.

Content movers beyond those rows, one class per law:

- a module typedef of packed dimensions over a keyword element typedef (the
  element alias clone);
- a function returning such a typedef, and a definition-view parameter of
  it;
- a folded call parameter of such a typedef selected by a non-constant
  index in a continuous assignment;
- an `int` parameter filled by `'{default: v}`, read element-wise by a
  continuous assignment, or with an unpacked dimension naming an overridden
  parameter;
- an overridden unpacked-array parameter over a descending dimension that
  nothing in a continuous assignment reads, or with two or more dimensions;
- func_unpacked_table_param (round one's class).

## Predicted movers, round one

Status: none expected (the two target rows stay NOT_EQUAL). Content: the two
target rows in both modes; rows with a parameter-folded function that reuses
a for-loop variable name, writes a select indexed by a parameter, or
declares a local of a typedef over a named element with packed dimensions;
rows with a 2-D `int` unpacked parameter filled by `'{default: ...}`.

## Gate

`tests/sweep.sh --corpus "probe surelog uhdm2rtlil"` on the frozen final
binary, after `scripts/law_index.py` and its `--check`.

Round two (the delivered binary, a new work directory): exit 0.

    probe      regressions=0 conversions=12 changes=0 only-fresh=59 only-committed=0
    surelog    regressions=0 conversions=2 changes=0 only-fresh=0 only-committed=0
    uhdm2rtlil regressions=0 conversions=2 changes=0 only-fresh=0 only-committed=0

The conversions:

- surelog: ParamUnpacked2DDefault, default and testflags, CMP_NOTEQUAL to
  CMP_EQUAL;
- uhdm2rtlil: param_2d_unpacked_default_map, default and testflags,
  CMP_NOTEQUAL to CMP_EQUAL;
- probe: twelve cases of other passes, all STRICT_NOTEQUAL differ:file(1) to
  EQUAL. Each is a one-dimensional `'{default: <unsized>}` parameter read
  element-wise by a continuous assignment, now a copy of the leaf at its
  span (§ defaultFillLeafReadShares729): r11u140 dfl d01 d03 d04, r11v140
  dfl f06, r11u145 dfi i04, r11u151struct DEFPAT p03, r11u405 UA ua01 ua04
  ua05 ua06, v11u405 VA va01 va06.

The prediction named the rows and the probe class; it did not count the
twelve probe conversions.

Content scan of this gate against the base's control sweep: 80 moved, of
55136 pairs whose bytes differ. Of the 80:

- 59 ONLY_SWEEP: this pass's cases.
- One RAW_STRICT_EQUAL: r11u123canon arms t07, which moved bytes only.
- 20 judged unequal:
  - the twelve probe conversions above;
  - r11v140 dfl f05_expr, the same leaf-copy class. Its leaf copy now has
    golden's span and parent. It stays STRICT_NOTEQUAL endcol, the
    baseline's cause. By the canonical dump against golden it went from 62
    lines to 43.
  - ParamUnpacked2DDefault and param_2d_unpacked_default_map, both modes
    (the targets);
  - func_unpacked_table_param, both modes. Two fields changed: the constant
    of the second `for (int unsigned i ...)` loop's initializer, in the
    definition and the elaborated tree, now binds the first loop's
    `int_typespec` 19:12, as golden does (§ forInitStampFirstOfName729).
    By the canonical dump against golden it went from 1644 lines to 1640;
    the row stays CMP_NOTEQUAL.
  - typedef_chain_dims, both modes (uhdm2rtlil, CMP_NOTEQUAL before and
    after). § namedElemTdElemAliasClone729 writes golden's four unparented
    `word_p` alias clones and binds golden's 40 references to them. The
    base's four unparented `data_t` and `pair_t` copies, which golden lacks,
    are unchanged. Counting occurrences of object keys against golden, the
    distance went from 156 to 116 in each mode. Five keys moved closer and
    none moved further. The canonical line diff grows by 6 (292 to 298)
    only because of how diff aligns the added clones.

No other row moved.

Round one, first run (binary before the part-select abstention): exit 1, probe
regressions=0 (only-fresh=19), surelog regressions=1 (Func128Bits default
CMP_EQUAL to STRICT_NOTEQUAL fullname(3), caused by
§ paramRootSelIndexReadsParams729 on an indexed part select; fixed by the
abstention above) and one change (Earlgrey_0_1 testflags CMP_NOTEQUAL to
TIMEOUT, load), uhdm2rtlil regressions=0.

Second run (the delivered binary): exit 0.

    probe      regressions=0 conversions=0 changes=0 only-fresh=19 only-committed=0
    surelog    regressions=0 conversions=0 changes=0 only-fresh=0 only-committed=0
    uhdm2rtlil regressions=0 conversions=0 changes=0 only-fresh=0 only-committed=0

Content scan against the base's control sweep: 25 moved. The 19 new probe
cases (ONLY_SWEEP); ParamUnpacked2DDefault and param_2d_unpacked_default_map
in both modes (predicted; NOT_EQUAL before and after, distances above);
func_unpacked_table_param in both modes (predicted class: its second
`for (int i ...)` loop's constants now stamp the first loop's
`int_typespec`, § forInitStampFirstOfName729; object keys unchanged, 198,
the row stays CMP_NOTEQUAL). No other row moved.

Before the gate: the neighbouring probe families (r10rgg*, r10vrgg*,
r11u/v11u 140 145 481 484 497 510 519 525 549 553 559 575 579 606 691 715
717 721-724 and this pass, 1626 cases) read against golden_probe.csv with no
status change; the first such run found r11u481 RN/rn50 (a block local of
`typedef logic [3:0] T`) losing its wire to the wire clause, fixed by
requiring a named element under the packed dimensions. Every
`R11U729_*_OFF` set: all 93 grid cells, both modes, dumps identical to the
base's.
