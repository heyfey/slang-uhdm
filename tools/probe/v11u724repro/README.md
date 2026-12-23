# v11u724repro — adversarial verification of pass 724 (casts in an elaborated generate scope)

Verifier of tools/probe/r11u724repro. Golden is Surelog v1.96. Every cell was run in both
modes (default and `--elabuhdm`), and every exit status was 0. Equality is judged with the collection on.
Object checks use the idlist195 keys `kind 'name' line ^parentkind 'pname'`.

## Verdicts

- § genCaOvrTypeParamCastBinds724: HOLDS, with fixes (KEEPPARENT, ENUMSPAN, QUALFORMAL below).
- § defGenPkgTdCastBindsListing724: HOLDS as written.
- § genCaPkgTdCastCopy724: HOLDS, with fixes. Its pattern clause is replaced by Surelog's
  re-clone rule (RECLONE, PATCOPY). The fixes also add KEEPPARENT, ENUMSPAN, QUALFORMAL and ALIASVEC.
- uhdm2rtlil typeparam_cast_in_genblock still converts: STRICT_EQUAL in both modes (606 objects
  in each mode).

## Fixes (switch `R11V724_<NAME>_OFF`; `R11V724_OFF` turns off all of them)

- § genCaPkgCastWriterReclone724v (RECLONE, src/ExprEmit.cpp): golden copies a package-typedef cast
  only under one of two conditions. Either the cast is the root of the right side, or the left side is
  a whole simple name declared outside the block and the right side is an operation. This is the
  writeCont_assign re-clone rule that § castEnumCaCopy693 already reads:
  `parent is cont_assign || caBoundLhsOpRhs17`. The implementer's law copied every cast under an
  operation. Grid u (forms of the left side) and grids v, w and y; pairs l01–l16 (CLAUSES).
- § genCaPkgCastPatternReclone724v (PATCOPY): the implementer's pattern clause (q15/q14, q17/q18)
  changed two things in one pair: the pattern, and a left side that is local to the generate block.
  With the left side outside the block, golden copies the pattern's elements (p01, p02). So the
  pattern clause yields to the re-clone condition. q14, q18 and r11u697 la14 still share. The
  uhdm2rtlil row genfor_local_unpacked_array_pattern_assign keeps the base's bytes in both modes.
- § genCaCastCopyKeepsParent724v (KEEPPARENT): the law's per-cast copies go into
  castSiteCopy685v(), so § contAssignLhsTsUnparented134 no longer unparents them. Law 134 resets
  every typespec that has the key of the left side's typespec; c04's `k` is typed pk::narrow_t.
  These copies are c04's twelve surplus parentless `pk::narrow_t` objects: 5 from the TP law and
  7 from the pkg law.
- § genCaEnumCopySpanFollows724v (ENUMSPAN): an enum copy is registered in castEnumCopy693(), so it
  takes its source's final span. When a package function's formal of the typedef moves the
  listing, golden's copy follows the formal's span (§ tfArgTypedefLastWriter146). The source is the
  elaborated package listing (pkgTopTypedefTs) when it exists. This fix decodes and fixes ve07_cast.
- § genCaPkgEnumQualFormalAbstain724v (QUALFORMAL): the enum's own package has a subroutine whose
  formal is written `pk::e_t`. Golden splits the listing (5:3 stays, the copy takes the formal's
  span), and §146/§176 do not model that split, so both laws abstain and the base's bytes stay.
  Residues e06, e07.
- § genCaPkgAliasVecAbstain724v (ALIASVEC): a bare cast to a vector typedef whose target is
  another typedef (c02 `av_t` over `v_t`). Golden's copy is `pa::av_t` 5:11, and the base binds
  its own `av_t` 6:11 object. The pkg law abstains. Residues a01–a03, which read the same on the
  base and the patched binary or nearer, with no new key.

## The master's items

1. c04: the twelve parentless copies are explained under KEEPPARENT. Parentless `pk::narrow_t`
   reads golden 12 / base 13 / verified 13. The ref_typespec parents (7 named '', 5 named `n_t`)
   equal golden's. The "three refs fewer" was a redistribution of names: ref^operation in the
   elaborated view reads golden 30, base 26, implementer 26, verified 30. Flat and default
   instances keep a single ref, as in the base. On verified, golden objects we lack go
   221 → 156 (default) and 250 → 160 (elaborated). Ours beyond golden goes 19 → 8 and 36 → 24.
   idnew 0.
2. c02: the `pb::s_t` double copy and the shared bare two-cast both come from the re-clone rule
   (RECLONE). `av_t` is handled by ALIASVEC. Golden objects we lack go 517 → 423 and 567 → 419.
   Ours beyond golden goes 29 → 19 and 32 → 22. idnew 0.
3. c01, casts by position: the law fires wherever golden names T. Two gaps remain, and both are as
   in the base: a net-declaration assignment (golden names it `n_t`) and the nested inner `w_t`.
   Golden objects we lack go 565 → 449 and 669 → 453. idnew 0.
4. c03, defaults and homes: every instance equals golden's form. A named T gets a copy for a
   package override and a placeholder for $unit, a local vector or a local struct; U is named.
   Golden objects we lack go 127 → 107 and 247 → 128. idnew 0.
5. Movers:
   - ve07_cast converts in both modes (ENUMSPAN, decoded above). It was STRICT_NOTEQUAL type and is
     now STRICT_EQUAL (211 and 191 objects).
   - c12_genif_override converts in both modes. It overrides by name and casts in a generate-if,
     which is the TP law's own ground. Golden objects we lack go 3 → 1 and 10 → 1.
   - c11_genif_pkimp is equal before and after, and nearer.
   - tools c10_genif_pkqual goes from STRICT_NOTEQUAL name to STRICT_EQUAL.
   - ff_whole_array_reset_varselect_elem_write and genscope_enum_array_port stay equal. Both now
     write golden's enum copies under ref_typespec (8 and 1, which the base writes 0 of). The
     order-free line distance to golden shrinks: 750→670 and 2063→839; 98→84 and 106→92.
   - ibex_cs_registers: see the content scan.
6. Rows not taken: the implementer's table (r11u724repro/README.md, "Table by cause"). Not verified.
7. Neighbours: all 977 cases of passes 113, 303, 646, 663, 694 and 715 (tests/ and tools/) were run
   in both modes on the base and the verified binary. Four move, all toward golden, with idnew 0:
   c10, c11, c12 and ve07 (above). Eight cases have no database on either binary, because slang
   rejects them. Two read SURELOG_FAIL (no golden).
8. B pairs: every pair of the implementer was rediffed. Each differs in one property, and golden
   differs across it. The exceptions are q15/q14 and q17/q18 (two properties), which are replaced.
   My pairs are in CLAUSES.
9. Switch-off identity:
   - Coverage: the 109 cells of both passes, the master's cells and the six uhdm2rtlil rows with
     casts in generate scopes, in both modes, with each switch. The 977 neighbours were checked
     against the summary configurations.
   - `R11U724_OFF` gives the base's bytes everywhere.
   - `R11V724_OFF` gives the implementer's bytes everywhere.
   - `R11V724_OFF` plus each `R11U724_<X>_OFF` gives the implementer's binary with that switch off.
   - Each of my switches moves only the cells of its own law: RECLONE 23, PATCOPY 6, ENUMSPAN 6,
     KEEPPARENT 4, QUALFORMAL 4, ALIASVEC 4.
   - No exit-status mismatch.

## Residues (no worse than the base, no new key)

- l06_sel_nested: STRICT_NOTEQUAL fullname in default mode. The inner cast is pre-existing.
- k05_tp_lhs_td_pk: fullname in both modes.
- a01–a03: ALIASVEC.
- e06, e07: QUALFORMAL.
- The implementer's p14, p15, q22 and q20 (elaborated leftover) stand as written. On the TP law, r01
  and r04 (a ternary and an xor on a plain left side, where golden names T and copies) and r02 stay
  open, as on the base.

## Gate

Prediction, written before the gate
(`tests/sweep.sh --corpus "probe surelog uhdm2rtlil svtests"`, verified binary):

- exit 0, and regressions=0 in every stage.
- probe: the new cases of both pass directories read EQUAL, and:
  - r11u113repro/grid/c/c12_genif_override converts NOT_EQUAL → EQUAL;
  - v11u303repro/cases/VE/ve07_cast converts STRICT_NOTEQUAL → EQUAL.
- uhdm2rtlil: typeparam_cast_in_genblock converts in default and testflags.
- surelog: none move. svtests: none move.
- Content scan: beyond the new cases and the conversions above, I expect these rows:
  - c11_genif_pkimp (equal, nearer);
  - ff_whole_array_reset_varselect_elem_write and genscope_enum_array_port (equal, nearer);
  - r11u123canon t07_nested_struct_dag16 (the known exception).
  - ibex_cs_registers is expected not to move.

Measured (verified binary, `tests/sweep.sh --corpus "probe surelog uhdm2rtlil svtests"`):
exit 0.

- probe: regressions=0 conversions=2 changes=0 only-fresh=87. The conversions are c12_genif_override
  (NOT_EQUAL → EQUAL) and ve07_cast (STRICT_NOTEQUAL type(1) → EQUAL). The 87 new cases (65 of the
  implementer's, 22 of mine) read EQUAL.
- surelog: regressions=0 conversions=0 changes=0.
- uhdm2rtlil: regressions=0 conversions=2. typeparam_cast_in_genblock goes CMP_NOTEQUAL → CMP_EQUAL in
  both default and testflags.
- svtests: regressions=0 conversions=0 changes=0.

All of these match the prediction.

Content scan against the base's control sweep (47ea8dc78): 95 rows moved.

- 87 are the new cases (ONLY_SWEEP).
- The conversions: c12_genif_override, ve07_cast, and typeparam_cast_in_genblock (both modes).
- ff_whole_array_reset_varselect_elem_write and genscope_enum_array_port, both modes, are equal rows
  before and after. The scan reads `fullname` between our two databases: the enum copies golden
  writes, now written (item 5).
- r11u123canon t07_nested_struct_dag16 and sv-tests tnoc read RAW_STRICT_EQUAL. These are the known
  exceptions (same content read by the raw walk).
- ibex_cs_registers does not move: its bytes equal the base's.
- c11_genif_pkimp is not listed (strict-equal between the sweeps); I had predicted it would be.

Against the prediction, the scan added tnoc (a known exception) and dropped c11.

No independent check of this verifier's fixes ran beyond this pass's own grid.

## Landing check (master, land-change 1a)

The verified patch on the head that holds passes 719 to 723 (it
applies without a conflict; the pass keeps no state of its own),
against that head's binary. Four held-out cells (`landing/c01` to
`c04`) and the 14 cases of the seven clause pairs, both modes;
every run exits 0, every cell is legal for both tools in both
modes.

| cell | default: distance base to landing (golden's objects missing; objects beyond golden) | elaborated |
|---|---|---|
| c01 type-parameter casts in five instances: generate-for, ternary, concatenation, nested casts, a net declaration | 3562 to 2659 (554 to 438; 110 to 54) | 4237 to 2794 (658 to 442; 141 to 66) |
| c02 written package casts: two packages with one struct name, union, enum, vector typedef, aliases, a pattern, two instances | 3381 to 2571 (517 to 423; 29 to 19) | 3809 to 2690 (567 to 419; 32 to 22) |
| c03 type-parameter defaults and overrides by package, `$unit`, local vector and local struct types | 768 to 656 (127 to 107; 41 to 29) | 1594 to 837 (247 to 128; 44 to 38) |
| c04 instances under generate blocks, positional overrides and a relay module | 1516 to 996 (221 to 156; 19 to 8) | 1760 to 1071 (250 to 160; 36 to 24) |

No key above golden's and the base's count in any cell; no cell
holds fewer of golden's objects than the base; no new object.

B pairs: the law's side of every pair converts (STRICT_EQUAL in
both modes); the other side of § defGenPkgTdCastBindsListing724,
§ genCaOvrTypeParamCastBinds724 and § genCaPkgTdCastCopy724 is
equal on both binaries; both sides of the verifier's pairs
convert (each side is a form the rule decides).

### The landing gate

Full gate on the landing binary: exit 0, regressions=0 on all five
stages. Movers: uhdm2rtlil typeparam_cast_in_genblock converts
(default and testflags) and its downstream row goes from
EQUIVALENT to IDENTICAL; the probe cases r11u113repro
grid/c/c12_genif_override and v11u303repro cases/VE/ve07_cast
convert; 87 new probe cases, all EQUAL; Surelog and sv-tests: no
mover. Content scan against the sweep of the previous head: the
row, the two probe cases, the new cases and the EQUAL uhdm2rtlil
rows ff_whole_array_reset_varselect_elem_write and
genscope_enum_array_port in both modes, which now write golden's
enum copies under their references and stay STRICT_EQUAL (item 5
of the verification). The sv-tests tnoc database reads strictly
equal to the previous head's (its dump holds the sweep's work
directory).
