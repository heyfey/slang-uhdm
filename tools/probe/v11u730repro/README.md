# v11u730repro — adversarial verification of pass 730 (enum arrays in package patterns)

This pass verifies tools/probe/r11u730repro. Golden is Surelog v1.96.

- Every cell ran in both modes, default and `--elabuhdm`. Every exit status was 0.
- No slang log has an error, except two illegal cells, which were rewritten. No Surelog log has an `SNT:` or `ERR:` line.
- Equality is judged with the collection on.
- Object checks use the idlist195 keys `kind 'name' line ^parentkind 'pname'`.
- "idnew" counts the keys that the patched database holds more often than both golden and the base.
- "site-dist" is the order-free key distance on the source lines of one parameter.

## Verdicts

| law | verdict |
|---|---|
| § pkgPosPatOperandReduce730 | HOLDS, with fixes: PKGELABSCOPED, and KEPTLEAF for the kept form |
| § pkgDefaultEnumReduce730 | HOLDS, with a fix: PKGELABSCOPED |
| § pkgEnumArrayTdMultiDim730 | HOLDS as written |
| § elabEnumArrMemberPatKept730 | HOLDS, with fixes: PKGELABTAGGED, KEPTSIZEBAIL, KEPTDEFONLY, and three abstentions, KEPTPKGFLAT, KEPTIMPLBASE and KEPTLEAF |
| § structCopyEnumArrMemberDeep730 | HOLDS as written |
| § impCloneMemberPatParent730 | HOLDS as written (parents only; checked with the parent comparison on) |
| § elabEnumArrTagTsParent730 | HOLDS as written (parents only; checked with the parent comparison on) |

- uhdm2rtlil default_pattern_enum_elem_rows still converts. It reads STRICT_EQUAL on the verified binary in both lines: the default line has 1039 objects and the testflags line 949.
- The master's cell m01 (pattern forms and dimensions) now reads STRICT_EQUAL in both modes. On the implementer's binary it was CMP_FAIL.

## Fixes

Each fix has a switch `R11V730_<NAME>_OFF`. `R11V730_OFF` turns all of them off.

- **§ pkgElabEnumArrPatTagged730v** (PKGELABTAGGED, ParamEmit.cpp and ExprEmit.cpp)
  - Where: a package struct parameter whose structured pattern sets an enum-array member by a pattern, in the package's ELABORATED listing.
  - Golden keeps the tagged definition tree there, not the flat walk. The member operation is sized at the member width, and an unparented member constant is parented at the outer operation (golden v/A2 a13u, CFG2).
  - The base flattened it, because a scoped reference `pb::ALT` sends the listing to the flat walk. The kept law then wrote parented constants that golden does not have.
  - The master's m02 goes from idnew 1 to 0. Pair: Q/q2 (scoped, equal) against Q/q3 (import).
  - The positional form is not measured and abstains (a15).
- **§ pkgElabScopedFoldAbstain730v** (PKGELABSCOPED)
  - Where: a non-struct package parameter read by its scoped name `pack::P`.
  - Golden folds the package's elaborated listing there, so the two round-one reduce laws abstain in that listing.
  - With the switch off, B/b4 has two keys above both golden and the base. Pair: B/b4 against B/b4u (import).
- **§ keptMemberSizeBail730v** (KEPTSIZEBAIL, ParamEmit.cpp flat walk)
  - Where: a member after a member that is set by a pattern. This is the expandPatternAssignment bail.
  - That member is not sized. Pair: W/w2 (equal; switch off gives CMP_FAIL) against W/w1 (equal both ways).
- **§ keptEnumArrDefaultOnly730v** (KEPTDEFONLY)
  - Where: an enum-array member set by one `'{default: E}`.
  - It is kept as a pattern, just as a member set positionally is.
  - Pair: Y/y1 (equal; switch off gives NOT_EQUAL) against Y/y8 (positional, equal both ways). Y/y2, y3, y6 and y7 (nested defaults, members before and after) are equal.
- **§ keptEnumArrAbstain730v** (three switches): the kept pattern abstains, so the base's fold stands.
  - KEPTIMPLBASE: an enum with no written base type. Golden's constants have another size (A/a05).
  - KEPTLEAF: a leaf that is not a bare enum name or a nested pattern of them, such as a cast or a parameter. Golden reduces it to a UINT-64 or literal constant (A/a07).
    - A nested `'{default: '{default: E}}` is read through its expanded elements, because slang binds a pattern default against no type.
  - KEPTPKGFLAT: the flat walk of a package listing. A positional scoped pattern there takes golden's definition tree (A/a15).
  - With each switch off, the cell has five or six keys above both golden and the base.

## Grids (scratch, both modes, verified binary)

**The pass's 90 cases**
- 25 are equal in the default mode and 26 in elab (base: 6 equal; implementer: 24 and 25). D/da6 also converts now.
- No case that the implementer had equal is lost.

**One-property pairs (cases R/*)**
- These replace the implementer's B pairs, which varied 3 to 18 lines each.
- pp1, pm1, pm3 and pm4 are site-equal. pc1 and pc3–pc7 are STRICT_EQUAL.
- pd1 and pd3 are nearer (site-dist 8 to 2). pp6 is nearer (8 to 6) and pp3 is nearer (15 to 9).
- pc2 is nearer (49 to 25). ps1 is nearer (178 to 130).

**Attack cells**
- Equal: A a03, a09 and a13; A2 a16; Q q2; W w1 and w2; Y y1–y3 and y6–y8.
- a19 is equal in elab. In the default mode it reads STRICT_NOTEQUAL fullname (the residue below).

**The master's cells**

| cell | default mode | elab |
|---|---|---|
| m01 | STRICT_EQUAL | STRICT_EQUAL |
| m02 | idnew 0 (was 1) | idnew 0 (was 1) |
| m03 | idnew 2 (residue) | idnew 2 (residue) |
| m04 | nearer | nearer |

m04 per parameter, site-dist base to verified:

| parameter | default mode | elab |
|---|---|---|
| V0 | 20 to 2 | 20 to 2 |
| V1 | 8 to 2 | 8 to 2 |
| V2 (parameter operand) | 16 to 10 | 16 to 10 |
| M0 | 32 to 0 | 32 to 0 |
| M1 | 10 to 4 | 10 to 4 |
| PR0 | 8 to 2 | 8 to 2 |
| PR1 | 12 to 4 | 12 to 4 |
| PR2 (expression operand, abstains) | 5 to 5 | 5 to 5 |
| LV and PV (logic vectors, other causes) | 16 to 16 and 25 to 23 | 16 to 16 and 25 to 23 |

No key in m04 is above both golden and the base.

**Parent comparison** (`strictcmp.parent.bin --parent 2`) over the equal pass cases:
- The only parent differences left are in the typespec family: logic_typespec, enum_typespec, import_typespec and struct_typespec. These come from the base.
- With IMPCLONEOPPARENT off, one operation parent difference appears (C/c02, S/s03; one-property cell R/pi1).
- With ELABTAGTSPARENT off, five string_typespec parent differences appear (S/s03).

**Neighbours**
- The neighbour set has 3804 cases: passes 557–724 and the r10rgg and r10vrgg families. It was run on base and verified, both modes.
- 74 cases moved bytes.
  - 46 (default mode) and 43 (elab) are STRICT_EQUAL on both binaries. 3 are STRICT_NOTEQUAL fullname on both. 28 are CMP_FAIL on both.
  - None loses STRICT_EQUAL and none has idnew above 0.
  - Parent differences at level 2 total 1716 to 1652 in the default mode and 1847 to 1783 in elab.
- 20 cases are rejected by slang on both binaries (exit 3).

**Switch-off identity** over 159 cells in both modes and the 7 uhdm2rtlil candidate rows:
- `R11U730_OFF` and the seven U switches give the base's bytes.
- `R11V730_OFF` and the seven V switches give the implementer's bytes.
- Every single switch takes effect only on cells where its law fires.

## Residues (named, no key above golden that the base did not write)

- **C/l5, A a10/a12/a14 and the master's m03**
  - The header default `P = pack::D` copies the package pattern into the definition listing of `sub`.
  - Golden parents that copy's member operation at the tagged_pattern; the base and the law parent it at the outer operation. That object is the base's.
  - The law adds u1's elaborated copy, which golden writes with the same parent as ours. idnew counts the key because golden's four are split 3/1.
  - Not taken: a law of the header-default copy.
- **R/pp4, R/pp5 and P/pa4**
  - Golden parents the operand constant of the elaborated read at the cont_assign that reads it. The base parents it at the pattern operation, and that object is the base's.
- **A3/a19 (default mode)**
  - Golden's definition listing leaves a scoped `pk::IDLE` operand's constant unparented. The base parents it.
- **P/pa3, pa5, pa8, pa10 and pa11; Q/q1 and q4; A3/a19**
  - These read STRICT_NOTEQUAL fullname. Golden names an unlocated ref_typespec (`work@dut`, `work@dut.u1`, `<in>pb::tab_t`); ours leaves it empty.
  - The unlocated ref_typespec keys of the base and the verified binary are identical. The nameless object is the base's, and no wrong name is written.
- **P/b4**: fixed (PKGELABSCOPED).

## Surelog bugs

None found.

## Mover prediction (gate)

- uhdm2rtlil default_pattern_enum_elem_rows goes CMP_FAIL to STRICT_EQUAL in both lines.
- No other row converts, and there are no regressions.
- The content scan may list rows holding a packed array of an enum in a package pattern, with bytes moved and verdict unchanged.

## Gate result (verified binary, stages probe surelog uhdm2rtlil svtests)

Exit 0. `regressions=0` in every stage.

| stage | result |
|---|---|
| probe | conversions=0, only-fresh=44: the pass's 19 and the verifier's 25 new cases, all EQUAL |
| surelog | conversions=0 |
| uhdm2rtlil | conversions=2: default_pattern_enum_elem_rows, default and testflags lines, CMP_NOTEQUAL to CMP_EQUAL |
| svtests | conversions=0 |

The movers are as predicted.

The content scan was run against the control at 8ef957233. Content moved outside the pass's own cases in three places:

- the converting row itself (2 pairs)
- r11u123canon t07_nested_struct_dag16, RAW_STRICT_EQUAL (known, not this pass)
- the sv-tests tnoc database, RAW_STRICT_EQUAL (known, not this pass)

## Landing check (master, land-change 1a)

The verified patch applied on the head that holds passes 725 to 728
and 731 (one conflict, in src/law/LawState.h: both sides appended a
block; both kept). The landing binary against the head's binary,
default mode and elaborated mode, on the four held-out cells
(`landing/`), the first B pair of every law (22 cells) and the suite
row's source: every run exits 0, both tools accept every cell in both
modes, no cell is further from golden.

| cell | default: order-free distance base to landing | elaborated |
|---|---|---|
| landing/m01_pattern_forms_and_dims | 15500 to 4847, STRICT_EQUAL | 15538 to 4847, STRICT_EQUAL |
| landing/m02_readers_and_instances | 8710 to 3476 | 8864 to 3579 |
| landing/m03_struct_copies_per_reader | 11406 to 9136 | 11445 to 9118 |
| landing/m04_positional_and_default_operands | 5801 to 5482 | 5829 to 5510 |
| the row (default_pattern_enum_elem_rows) | STRICT_EQUAL (was CMP_FAIL) | STRICT_EQUAL (was CMP_FAIL) |

Of the 22 pair cells 13 convert in each mode, two are equal before
and after, the others are nearer or the base's bytes. With pass 728 in
the base the row still converts: its two-index reads of the kept
member stay the definition's hier_paths, as golden writes them.

Named counts. m03: the key `operation ^operation` at the two package
patterns reads 9 and 6 where golden reads 8 and 5 (base 3 and 3): the
member operation of the header default copy `P = pack::D`, which
golden parents at the tagged pattern and the base parents at the
outer operation (residue above; the object is the base's). m02 and the
first pair cell of pkgElabEnumArrPatTagged730v: one reference without
a parent fewer than the base (golden 10 / base 1 / landing 0, and
1 / 1 / 0; the second cell reads STRICT_EQUAL).

The pass's own 146 cells (tests/ and tools/, both pass directories) on
the landing binary against the verified binary of the old base, both
modes: 132 give the verified binary's bytes; 14 differ by the passes
landed since the base, none changes its verdict (eight read
STRICT_EQUAL on both) and none is further by the order-free distance.
On r11u730repro K k1, k2, k3 and k7 the landing binary gives the
head's bytes (the member operation parented at a tagged pattern there
is the head's, not this pass's).

### The landing gate

`tests/sweep.sh` (all five stages) on the landing binary: exit 0,
regressions=0 on every stage. Conversions: uhdm2rtlil
default_pattern_enum_elem_rows in the default mode and with the test's
flags (CMP_NOTEQUAL to CMP_EQUAL); its downstream row goes from
EQUIVALENT to IDENTICAL. The 44 new probe cases read EQUAL. Content
scan against the control sweep of the head: content moved in the
converted row (both modes) and nowhere else.
