# v11u729repro — adversarial verification of pass 729 (unpacked default fills, packed map typedefs, loop variables)

Verifier of tools/probe/r11u729repro. Golden is Surelog v1.96. Every cell was run in both modes
(default and `--elabuhdm`); every exit status was 0 except where slang rejects the source (K k16,
K2 k24 k25: `'{default: '{default: v}}` over a 2-D int array with an out-of-range index, not used).
Equality is judged with the collection on. Object checks use the idlist195 keys
`kind 'name' line ^parentkind 'pname'`: "go" is golden's objects we lack, "oo" ours beyond
golden, "idnew" keys above both golden's and the base's count.

## Verdicts

- § namedBasePackedDimsLocalIsRefVar729: HOLDS as written.
- § forInitStampFirstOfName729: HOLDS as written (J grid l01–l08 and the master's j04: per
  subroutine, the first loop of the NAME, not of the type).
- § defaultFillNestedIntArray729: HOLDS, one named residue (j01, below).
- § namedElemTypedefOneDimFolds729: HOLDS, with fixes (FILLREADCALL, NESTEDFILL, CASEDEFAULT,
  WIDERFIRST): the implementer's fold also folded calls golden keeps, and calls golden folds to a
  value the LRM contradicts.
- § paramRootSelIndexReadsParams729: HOLDS as written.
- § namedElemParamCopy729: HOLDS, with a fix (BARECOPY).
- § namedElemTdElemAliasClone729: HOLDS, one named residue (j03 `map2d_t`).
- § namedElemTdRetSharesTd729: HOLDS as written.
- § namedElemDefParamSharesTd729: HOLDS, one named residue (M m2: golden's copy is in neither
  binary; the base's object it removes is not golden's).
- § foldIndexReadTsCopy729: HOLDS; its three S pairs were not pairs of the law (its switch moves
  none of S s1 s3 s4 s12) and are replaced by F f1–f4.
- § defaultFillLeafReadShares729: HOLDS, with a fix (LEAFRESIZE); its narrower-left-side
  abstention is lifted.
- § defaultFillRangeOvStamp729: HOLDS as written.
- § ovPatTsNeedsContAssignRead729: HOLDS, with fixes (PORTREAD, COPYREADER); its pairs are
  replaced by one-property pairs (W grid).
- § ovPatFirstRowSize729: HOLDS as written.
- § ovPat2DBindsParamTs729: HOLDS, with a fix (COPYREADER: a generate-block parameter or a port
  connection reader binds a copy, V v38 W w07 w11).
- The two rows stay STRICT_EQUAL in both modes on the verified binary: ParamUnpacked2DDefault
  (507 / 540 objects) and param_2d_unpacked_default_map (733 / 869 objects). func_unpacked_table_param:
  see the content scan.

## Fixes (switch `R11V729_<NAME>_OFF`; `R11V729_OFF` turns off all of them)

- § unexpandedFillReadKeepsCall729v (FILLREADCALL, src/ParamEmit.cpp): the call
  § namedElemTypedefOneDimFolds729 folds stays a call when the run reads a parameter whose value is
  an unexpanded `'{default: v}`: an element that is not `int` (k02 k07 k09–k13 against k01 k08
  k14; k17, a typedef of int, folds), or an instance that overrides it by a default pattern
  (k18 against k19). Only the statements the run takes count: an `if` or a `case` whose condition
  reads only the call's arguments, parameters and literals is decided with the arguments
  (k28 against k29; j01, `case (sel)` per table).
- § nestedFillReadKeepsCall729v (NESTEDFILL): an `int` element filled by
  `'{default: '{default: v}}`: golden folds the call to an all-zero table (Z z1, j01 TC) where the
  LRM gives the run's value; the call stays as in the base (an abstention: no value golden lacks).
- § caseDefaultKeepsCall729v (CASEDEFAULT): a run that takes a case's `default` item: golden
  folds to a value that ignores the item (Z z2: zero; j01 TH: the value of item 3); the call stays.
  An item the argument matches folds to golden's value (Z z4).
- § widerThanFirstKeepsCall729v (WIDERFIRST, state firstFoldWidth729v in src/law/LawState.h): of
  the elaborated instances of one module, an instance whose typedef is wider than the FIRST
  instance's keeps the call (X x2 against x3; x5 x7 x8 x9 x10 per instance as golden; x11 none).
  This decodes B b15 and N n5.
- § fillLeafReadResizes729v (LEAFRESIZE, src/ModuleEmit.cpp): a left side of another width takes
  the leaf as Surelog's adjustSize leaves it: an unsized literal's copy is masked to the left
  side's size, a BIN leaf on a narrower side keeps its low bits (value and decompile) and on a
  wider side keeps its size, a HEX or OCT leaf takes the side's size, a DEC leaf stays (Q q01–q14,
  all STRICT_EQUAL in both modes).
- § ovPatPortReadTypes729v (PORTREAD): a port connection of an instance reading the parameter
  counts as a reader (W w11 against w11b); the implementer's binary left w11 untyped.
- § ovPatCopyReaderKeepsCopy729v (COPYREADER): when a generate-block parameter or a port
  connection reads the parameter, golden binds a COPY of the array typespec; the tree keeps it and
  § ovPat2DBindsParamTs729 abstains (W w07 w11 w23 w25 w26, V v38: golden's objects lacking go
  29 → 18 on v38).
- § namedElemCopyBareAbstains729v (BARECOPY): § namedElemParamCopy729 abstains when the copy's name
  prefix is empty (A a5: a bare `map_t` copy neither golden nor the base writes; idnew 12 → 0).

## The master's items

1. j01. Golden keeps the call of TG (calls per table 34..41: golden 11111121); the patched
   binary folded all eight, the verified keeps TG (FILLREADCALL) and also TC and TH (NESTEDFILL,
   CASEDEFAULT: golden folds those two to values the LRM contradicts, item 6): `func_call
   'build' ^param_assign` per table golden 11111121, base 22222222, implementer 11111111,
   verified 11211122. The surplus range constants
   were one table's leftover set per fold: `constant 14:18 ^range` golden 28 / base 1 /
   implementer 32 / verified 26 (two tables fewer folded than golden).
   Default mode: golden's objects lacking 275 (base) → 9 (implementer) → 30 (verified; TC and TH
   are golden folds we do not write); ours beyond golden 168 → 83 → 47; idnew 18 → 1.
   Elaborated 255 → 9 → 28; 186 → 85 → 53; idnew 16 → 1. The one key left is the residue
   `constant '' 9:61 ^-` (E's default leaf; golden 1, base 1, verified 2; written by
   § defaultFillNestedIntArray729, not reproduced on E alone: E2 e1–e6 STRICT_EQUAL).
2. j02. The instance golden keeps is i5 (`.IdMap('{default: 7})`): an override by a default
   pattern is never expanded (k18 / k19). Verified: `func_call 'build_map' 18:30` golden 2 /
   verified 2; `constant 18:30 ^param_assign` 6 / 6. Default: lacking 280 → 4, beyond 206 → 1;
   elaborated 304 → 4, 305 → 8; idnew 0. The reader axis is the W grid: a continuous assignment
   (w01), a net-declaration assignment (w06), a generate-block localparam (w07), a generate-block
   assign (w08), a generate-for assign (w12), a port connection (w11) type the override; an
   always_comb (w02), always @* (w09), initial (w10), a function (w04), a module localparam
   (w05), a false generate branch (w19), an always_comb in a generate block (w20), no reader (w03)
   leave it untyped. Each clause has a one-property pair in CLAUSES.
3. j03. `logic_typespec 'ent_t' 6:11` without a parent: golden 3, base 3, verified 4. Golden's
   three are the element alias clones (no instance) of `map_t`, `map2d_t` and `amap_t`; the base's
   three carry an instance. § namedElemTdElemAliasClone729 writes golden's clone for `map_t` and
   `amap_t` but not for `map2d_t` (two written dimensions over `ent_t`: the element ref of the
   listing is not the typedef's own object there), and two of the base's instance-bearing clones
   stay. Residue, named. § namedElemDefParamSharesTd729 binds the definition-view T3/T4
   (package enum and struct elements) to the `emap_t`/`smap_t` packed_array listing where golden
   binds an enum/struct typespec named `emap_t`/`smap_t`; with the law off they bind an
   `int_typespec` (neither is golden's). With the law off j03 reads lacking 120, beyond 117;
   on, 147 and 74; the base 244 and 128: nearer than the base either way, a mixed move against
   its own off state, named here. Lacking 244 → 147 / 266 → 149 as the implementer's.
4. j04 and the J grid: the stamp is the first loop's of the NAME in the subroutine (J l01: two
   functions, each its own first; l02 a third loop; l03 nesting; l04 two runs; l05 a block-local
   `i`; l06 a generate-block function; l07 two initializer variables; l08 instances), all
   STRICT_EQUAL in both modes; C c6 c7 show the first of the name, not the first of the type.
5. uhdm_main.cpp holds two steps, neither an erase. § ovPat2DBindsParamTs729 binds the override
   tree's ref to the elaborated parameter's own array typespec after exportDesign, because the
   deferred drains mint that typespec after the tree. § foldIndexReadTsCopy729 reduces, after
   UhdmAdjuster, every operation under another operation in the bounds of the typedef copy a
   folded parameter's constant binds (ExprEval::reduceExpr in the copy's scope, the operand
   replaced by the reduced constant at the operation's span: `2**W` → `INT:16` in `2**W-1`).
   The copy is unparented, so the adjuster's leaveOperation never reaches it; golden's copy has the
   reduction because Surelog's adjuster ran before the constant was unparented. On pairs (F f1
   against f2 f3, f4 two copies) the copies have golden's kind, typespec, span and parent: F f1
   and f4 are STRICT_EQUAL in both modes. j01's surplus was the extra fold (item 1), not the copy.
6. Values against the LRM. The two rows: `IdTable` by default reads golden
   `0x3210321032103210` = LRM (BaseOffset 4, NumUniq 4, both entries `{0, 0}`); with the override
   `'{'{5, 1}, '{9, 2}}` (IdMap[1] = {5, 1}, IdMap[0] = {9, 2}: ret[9] = 2, ret[5] = 1) golden
   `0x3210322032103210` = LRM; the verified binary writes both (STRICT_EQUAL). No law writes a
   value golden has that the LRM contradicts: where golden's value contradicts the LRM the law
   keeps the call (NESTEDFILL, CASEDEFAULT) or abstains (v30). Surelog bugs, below.
7. typedef_chain_dims and func_unpacked_table_param: the content scan (below).
8. Neighbours (passes 140, 145, 151, 167, 196, 273, 405, 406, 557, 572, 620, 691, 698, 708,
   709, 714, 719–724; 3219 cases of tests/ and tools/, through scripts/fence.py), base against
   verified, both modes: 18 move. 12 tests cases convert to STRICT_EQUAL (the implementer's twelve:
   r11u140 dfl d01 d03 d04, r11v140 dfl f06, r11u145 dfi i04, r11u151struct DEFPAT p03, r11u405 UA
   ua01 ua04 ua05 ua06, v11u405 VA va01 va06). r11v140 dfl f05 (tests) stays STRICT_NOTEQUAL
   endcol, lacking 2 → 1 / 4 → 1. tools: r11v140 dfl f02 converts (STRICT_EQUAL both modes);
   r11u405 UA ua07, v11u405 VA va03, r11v145 dfi x05 and r11v140 dfl f04 move toward golden by the
   object lists (lacking 10 → 9 / 6 → 3; 18 → 17 / 20 → 17; 7 → 6 / 9 → 6; 7 → 6 / 8 → 6). f04
   elaborated reads one key above (`ref_obj 'o' 3:10 ^cont_assign` 4 / 4 / 5): it is the lhs of
   golden's weakly-referenced u2 leftover cont_assign, which the verified binary now writes
   (golden's object); the base's u leftover it keeps is the base's residue.
9. B pairs: rerun on the verified binary in both modes with the law trace (fires on the first
   case and not the second) or, where the law has no trace, with its switch (moves the first case
   only). The implementer's ovPatTsNeedsContAssignRead729 pairs (v23/v22 two properties; v7/v21,
   v33/v30, v31/v30, v38/v30) and the foldIndexReadTsCopy729 S pairs (the law does not move them)
   are replaced (tools/probe/v11u729repro/CLAUSES); the narrower-left-side abstention of
   § defaultFillLeafReadShares729 is removed (LEAFRESIZE).
10. Switch-off identity over 3339 cases (this pass's, the master's cells, the neighbours' 3219,
   the rows, the verifier's grids), both modes: `R11U729_OFF=1 R11V729_OFF=1` gives the pristine
   binary's bytes in all 6678 runs; `R11V729_OFF=1` gives the implementer's binary's bytes in all
   6678. Per switch (ablation on every grid cell): each implementer switch moves only cells its
   law names.
11. The gate: below.

## Residues

- j01 `constant '' 9:61 ^-`: one unparented copy of E's default leaf more than golden and the
  base (§ defaultFillNestedIntArray729), only beside the other tables of the cell.
- j01 TC, TH and Z z1 z2: golden folds to a value the LRM contradicts; the call stays (base).
- j03 `map2d_t`: no element alias clone (above); two instance-bearing base clones stay.
- M m2 (and m1 m3 m4 m8 m9 m11, K k12): golden's definition-view parameter copy
  (`work@dut.map_t` bound by the param_assign constant) is in neither binary.
- X grid: the base's keyword-element path (xb1) folds where golden keeps the call for a wider
  instance; not touched.
- v30 (and W w05 w14 w21 w23 w24): golden's reordered value of a localparam read of the override.
- F f2 f3: a constant index or a literal value: no copy (golden neither); 4 and 1 of golden's
  objects still lacking, as in the base's shape.

## Surelog bugs found (records only, not filed)

1. A nested default pattern: tools/probe/v11u729repro/cases/Z/z1
   (`parameter int unsigned C [1:0][0:1] = '{default: '{default: 0}}`, a function that seeds
   `ret[i] = (i + 1) % 4` and writes `ret[C[i][0]] = C[i][1]`). Surelog, both modes:
   `T`'s param_assign rhs `constant BIN:00000000000000000000000000000000` (size 32). LRM
   1800-2017 10.9.1 (a default key applies to every element; a nested pattern for the
   sub-array) and 13.4.4 (constant function evaluation): `0x03210320`.
2. A case `default` item in a constant function: Z z2 (`case (sel) 0: … 1: … default:
   ret[3] = 4'd3; endcase`, called `build(5)`). Surelog, both modes: `BIN:000…000` (32 bits).
   LRM 12.5 (the default item runs when no item matches): `0x00003000`. In j01 the same
   default branch (sel 7) folds to the value of item 3.
3. v30 (tools/probe/r11u729repro/cases/V/v30): `P [N-1:0][0:1]` overridden by
   `'{'{5, 1}, '{9, 2}}`, `localparam int unsigned Q = P[0][1]`. Surelog, both modes: Q's
   param_assign `constant UINT:1` (decompile 1, size 32); LRM 10.9.1 / 7.4.6 (the pattern's
   first item is the element at the left bound, index 1): P[0][1] = 2. Base and verified write 2.

## Predicted movers (written before the gate)

- surelog: ParamUnpacked2DDefault, default and testflags, CMP_NOTEQUAL → CMP_EQUAL.
- uhdm2rtlil: param_2d_unpacked_default_map, default and testflags, CMP_NOTEQUAL → CMP_EQUAL.
- probe: conversions = 12 (the neighbours' twelve of item 8); only-fresh = 59 (r11u729repro)
  + 53 (v11u729repro) = 112; no regression.
- svtests: no status mover expected; content movers among rows with for loops in constant
  functions, `'{default: v}` fills of unpacked `int` arrays read element-wise, and packed
  typedefs over keyword element typedefs.
- Content movers: func_unpacked_table_param and typedef_chain_dims (toward golden), rows of
  the implementer's classes; rows where the implementer folded a call the verified keeps read as
  the base.

## Gate

`tests/sweep.sh --corpus "probe surelog uhdm2rtlil svtests"` through the sweep lock on the frozen
verified binary, after `scripts/law_index.py` and its `--check`: exit 0.

    probe      regressions=0 conversions=12 changes=0 only-fresh=112 only-committed=0
    surelog    regressions=0 conversions=2 changes=0 only-fresh=0 only-committed=0
    uhdm2rtlil regressions=0 conversions=2 changes=0 only-fresh=0 only-committed=0
    svtests    regressions=0 conversions=0 changes=0

The movers are the predicted ones: the neighbours' twelve probe cases (item 8),
ParamUnpacked2DDefault and param_2d_unpacked_default_map (default and testflags,
CMP_NOTEQUAL → CMP_EQUAL), 112 new cases.

Content scan against the base's control sweep: 133 moved of 55358 pairs whose bytes differ:
112 ONLY_SWEEP (the two passes' cases); the twelve probe conversions; r11v140 dfl f05 (open,
toward golden: item 8); the four row entries; r11u123canon t07_nested_struct_dag16 and the
sv-tests tnoc database (RAW_STRICT_EQUAL, known and not this pass's); and the two open rows of
item 7, read by the object lists against each row's own golden:

- typedef_chain_dims (default and testflags): golden's objects lacking 14 → 4, ours beyond
  golden 25 → 25, no key above golden's and the base's count, no golden key lost.
- func_unpacked_table_param (default and testflags, STRICT_NOTEQUAL line): object lists
  unchanged (lacking 162, beyond 36); the move is the loop variable's field
  (§ forInitStampFirstOfName729), toward golden.

## Landing check (master, land-change 1a)

This pass landed under one gate with pass 735. The verified patch,
written on a base eight landings back, applied on the head with
pass 735 beside it with two conflicts: src/ModuleEmit.cpp (pass 726
and this pass each added a block at the same place of the
continuous-assignment emitter: both kept, pass 726's first) and the
end of src/law/LawState.h (both kept). One binary was built from
both passes. That binary against the head's binary, default mode
and elaborated mode, on the four held-out cells (`landing/`), the
first B pair of every law (42 cells) and the three suite rows'
sources: every run exits 0, both tools accept every cell in both
modes, no cell is further from golden.

| cell | default: order-free distance base to landing | elaborated |
|---|---|---|
| landing/j01_default_fill_forms_and_reads | 1616 to 308 | 1564 to 359 |
| landing/j02_instances_overrides_and_readers | 1627 to 16 | 1918 to 71 |
| landing/j03_map_typedef_elements | 1532 to 1035 | 1680 to 1103 |
| landing/j04_loop_variables | 12 to 0, STRICT_EQUAL | 12 to 0, STRICT_EQUAL |
| ParamUnpacked2DDefault | STRICT_EQUAL (was CMP_FAIL) | STRICT_EQUAL (was CMP_FAIL) |
| param_2d_unpacked_default_map | STRICT_EQUAL (was CMP_FAIL) | STRICT_EQUAL (was CMP_FAIL) |
| func_unpacked_table_param | STRICT_EQUAL (was STRICT_NOTEQUAL `line`) | STRICT_EQUAL (was STRICT_NOTEQUAL `line`) |

func_unpacked_table_param converts on the head because pass 733,
landed since this pass's base, removed its other causes; the one
field left was the stamp of the second for-loop variable of one
name (forInitStampFirstOfName729). Of the 42 pair cells 21 convert
in each mode and four are equal before and after.

Named counts: j01 holds the unparented `constant 9:61` twice
(golden once, the base once: the residue of the nested fill, item 1
above) and j03 the unparented `logic_typespec 'ent_t' 6:11` four
times (golden three, the base three: item 3 above). In j01 and in
the first cells of the pairs of caseDefaultKeepsCall729v and
widerThanFirstKeepsCall729v the key `ref_typespec` under
`logic_typespec 'map_t'` reads one below golden where the base read
above it (j01: golden 14, the base 18, landing 13): those are the
tables whose call stays because golden's folded value contradicts
the LRM or the law abstains, so golden's copy for the fold is not
written; the base's count stood above golden with other copies.

The pass's own 314 cells (tests/ and tools/, both pass directories)
on the landing binary against the verified binary, both modes: all
314 give the verified binary's bytes, eight landings later and with
pass 735 beside; 169 read STRICT_EQUAL in each mode.

### The landing gate

One gate for this pass and pass 735. `tests/sweep.sh` (all five
stages) on the binary built from both: exit 0, regressions=0 on
every stage. This pass's movers, all predicted: Surelog
ParamUnpacked2DDefault and uhdm2rtlil param_2d_unpacked_default_map
convert in the default mode and with the test's flags (CMP_NOTEQUAL
to CMP_EQUAL, strict equal); uhdm2rtlil func_unpacked_table_param
converts in both (STRICT_NOTEQUAL `line` to equal: the for-loop
stamp, with pass 733 in the base); the downstream row of
param_2d_unpacked_default_map goes from STATUS_DIFF to IDENTICAL.
Twelve older probe cases convert (r11u140repro dfl d01, d03, d04;
r11u145repro dfi i04; r11u151struct DEFPAT p03; r11u405repro UA
ua01, ua04, ua05, ua06; r11v140repro dfl f06; v11u405repro VA va01,
va06: each was one `file` field from equal); the 112 new probe
cases read EQUAL. No sv-tests row moves. Content scan against the
control sweep of the head: of this pass, the three rows, the twelve
cases, r11v140repro dfl f05 (toward golden, still open) and
uhdm2rtlil typedef_chain_dims in both modes (an open row: golden's
objects missing 14 to 4, none added beyond golden, item 7 above).
