# Pass 721, verifier (v11u721repro)

Verifier of tools/probe/r11u721repro. Base 6a0c4717a (slang v12.2, Surelog/UHDM v1.96,
uhdm2rtlil v0.71.4). Direction everywhere: LHS, `<`, golden = Surelog; RHS, `>` = ours.
Every cell ran in both modes (default and `--elabuhdm`, `--nobuiltin`). Every cell is
legal for both tools: no slang `error`, no Surelog `SNT:` or `ERR:`. Three one-property
cells that slang rejected were dropped. Every exit code was checked: our binary,
uhdm-dump and both comparators.

Cells were judged three ways:

- by the list of all objects (kind, name, line, parent kind);
- by object identity: each object's parent and each reference's actual, by id;
- by the order-free distance of the dumps.

## Verdict per law

| Law | Verdict |
|---|---|
| § locTdPackedArrParamTs721 | ACCEPT-WITH-FIX (copyUnreducedMember721v) |
| § structArrPatKept721 | ACCEPT; its named residue (a genvar or constant read in a continuous assignment) stays, see Residues |
| § structArrElabCopy721 | ACCEPT-WITH-FIX (copyUnreducedMember721v, pkdPatCloneChain721v) |
| § structLevelOrder721 | ACCEPT |
| § unpStructPatCloneChain721 | ACCEPT-WITH-FIX (tagPatCloneParent721v, tagPatLeafUnparented721v, unpStructOvrAbstain721v) |
| § qualStructArrUnloc721 | ACCEPT |

The uhdm2rtlil row pattern_index_key_struct_array still converts in both modes (gate
below).

§ structArrElabCopy721 looks up the alias's own definition in the definition map by
name (defLocalAggTd721). It keeps no state, so nothing moves to src/law/LawState.h.

## The verifier's fixes

Every fix has its own switch, `fixOn(721, "R11V721_<NAME>_OFF")`. The master switch
`R11V721_OFF` turns all of them off. The pairs are in CLAUSES.

1. **§ copyUnreducedMember721v** (R11V721_COPYUNRED_OFF; ParamEmit.cpp
   copyUnreducedMembers721v, called at both copy sites).
   - The case: a struct member written with a module vector typedef whose range reads
     a parameter.
   - Golden's copy of the struct is clone_tree of the listing. It keeps the member's
     unreduced `W-1` operation, and the alias binds a clone of the module typedef
     object, named `<alias ref>.w_t.W`. The parameter's copy keeps that object's
     instance; the operation's copy has none.
   - The base's copy folded the range and aliased a parentless shared fold twin. This
     was the master's y04 item.
   - Pairs: W/w01 against W/w09 (the same struct over `logic [3:0] w_t`), and W/w10
     against W/w11 for the unpacked array.
2. **§ pkdPatCloneChain721v** (R11V721_PKDCHAIN_OFF; patchParamTypespecs). The kept
   PACKED operation goes through the same clone chain as the unpacked one: an index
   key's element under its tagged_pattern, the member keys renamed through the key's
   reference, and the key typespec at the reference. This was the master's y02 MIX item.
   - Pair: P/p04_desc_keyed against P/p00_desc_named.
   - Also P/p06 against P/p04 (ascending).
3. **§ tagPatCloneParent721v** (R11V721_TAGCHAIN_OFF; unpStructPatCloneChain721). A
   member key's nested pattern operation is parented at its tagged_pattern, as clone_tree
   does for every tagged_pattern. The y02 NST item.
   - Pair: N/n05 (nested pattern) against N/n06 (literal).
4. **§ tagPatLeafUnparented721v** (R11V721_TAGLEAF_OFF). In that clone, the constant
   operands of a member's positional pattern have no parent.
   - Pairs: N/n05 against N/n06 (packed), and N/n07 against N/n08 (unpacked).
   - n05 and n07 reach the same object keys as golden (go 0, oo 0). Their order-free
     distance is 409 and 255 on the base, 2 and 2 patched.
5. **§ unpStructOvrAbstain721v** (R11V721_UNPOVR_OFF; emitParameters). An instance that
   overrides an unpacked parameter with a pattern mints no reference of its own. The
   implementer's mint wrote 18 surplus objects in that instance.
   - Pair: O/o05 (override) against O/o06 (default).
   - With the fix, o05's surplus is gone; it still binds the op reference golden binds.

## Master's items

Objects are given as golden-only and ours-only, base then patched. The order-free
distance (ofd) is base then patched.

1. **y04 (typedef copy without a parent):** STRICT_EQUAL in default mode (ofd 4321 to
   0). In `--elabuhdm` the ofd is 4391 to 20.
2. **y01 (surplus copies):**
   - default: oo 142 to 58, go 705 to 43, ofd 4172 to 398;
   - elab: oo 145 to 61, go 711 to 44, ofd 4282 to 438.
   - idnew 1: u3's parentless constant 3:32. The base o01 has the same form; it is a
     residue.
3. **y02 (index-keyed packed doubling):** idnew 0.
   - oo 37 to 5 (default) and 40 to 8 (elab); go 616 to 87.
   - ofd 3866 to 566 (default) and 3876 to 576 (elab).
4. **y03 (homes and read positions):** oo 32 to 29, go 402 to 349, ofd 2478 to 2142.
   Only lines 12, 13 and 16 moved; the rest is the residue of a constant read.
5. **StructPatternCompare:** objects moved in both modes, with no new key.
   - go 1233 to 1196 (default) and 1292 to 1255 (elab).
   - oo 123 to 119 and 120 to 116.
   - Every per-kind change goes toward golden; no kind moves away. For example:
     - struct_typespec pa_t 37:11 at the ref, +2 matched;
     - typespec_member sel and addr, +2 each;
     - range 37:33, 37:50 and 39:23;
     - string_typespec 39:43, 39:58 and 39:69 at their tagged_pattern, one surplus
       fewer each;
     - array_typespec 39:14, +1.
6. **Neighbours:** 614 case dirs from r/v11u152, 716, 646 and 649 and the passes they
   touch, both binaries, both modes.
   - 6 movers: r11u716 B/b01, b02 and b05, in each mode. All three are nearer to golden;
     b05 converts to STRICT_EQUAL in both modes.
   - No regression.
   - Four cells fail on both binaries: KD_d05, KV_v04 and KY_y05 (slang errors) and
     landing_e11 (Surelog fails).
7. **Emission order:** § structLevelOrder721 only reorders the operands of a kept
   operation, which no other law reads.
   - It holds on the one-property P grid: p01 asc, p03 positional, p07 and p08 flat,
     p09 2D, p22 and p23 at 8 bits.
   - The suites read it in the gate and the content scan below.
8. **B pairs:** the implementer's pairs differ in 2 to 12 source lines. They are
   replaced by the one-property grid P/p00 to p31, built from one template.
   - Golden differs across every pair. For example:
     - p00 against p01: vpiReordered 1/0;
     - p00 against p04: keyed;
     - p22 against p23: struct against union;
     - p22 against p21: vector;
     - p22 against p20: enum;
     - p00 against p09: 2D;
     - p00 against p12: literal;
     - p00 against p05: default;
     - p31 against p30: generate;
     - p04 against p10: packed against unpacked.
   - 20 P cells are STRICT_EQUAL in both modes.
   - p12, p13, p19 and p20 are nearer; p21 and p25 (vector element) keep the base's
     bytes; p24 (enum cast) is nearer.
9. **Switch-off identity** (verified binary, 775 case dirs, both modes):
   - With `R11U721_OFF=1 R11V721_OFF=1`, 772 of 775 match pristine's bytes in each
     mode.
   - With `R11V721_OFF=1` alone, 772 of 775 match the implementer's binary in each
     mode.
   - The other 3 are v11u152 cells that slang rejects (exit 3 on every binary; there is
     no database).
   - Each fix switch alone moves only cells of its own shape:
     - COPYUNRED: W/w01, w02, w03, w10, Y/y04;
     - PKDCHAIN: P/p04, p06, p14, N/n01, n05, Y/y02;
     - TAGCHAIN: N/n01, n03, n05, n07, Y/y02;
     - TAGLEAF: N/n05, n07;
     - UNPOVR: O/o05, o07, Y/y01.
10. **Gate:** see Gate.

## Residues

All of these are in `tools/probe/v11u721repro/cases/`, and none is worse than the base
unless named.

- **G/g02, G/g04 (`--elabuhdm`):** a generate-for continuous assignment
  `g ? PKD[i].x : ...` whose condition is the bare genvar. It is the implementer's
  named abstention clause of § structArrPatKept721, the constant read; it is the same
  shape as V/v01.
  - Golden folds the read to `constant 3:62 ^cont_assign`.
  - Ours keeps a reached parentless `operation 3:57` with its tagged patterns (idnew 9
    and 10). UHDM's own UhdmAdjuster clones the hierarchical selection
    (ExprEval::hierarchicalSelector, then clone_tree), so the reader is in the
    elaborator, not the exporter.
  - The ofd still falls: 433 to 124 (g02) and 485 to 170 (g04).
  - G/g01 (`PKD[i].x`), G/g03 (`PKD[g].x`) and G/g05 (`(g == 1) ? ...`) flag nothing.
  - Not fixed; this is for the master to judge.
- **N/n05, N/n07:** ofd 2 against golden, same object keys.
- **O/o01, O/o05, O/o07:** override instances. They have no surplus after
  unpStructOvrAbstain721v; the rest is the constant read.
- **P/p12, p13, p19, p20, p21, p24, p25:** literal, concatenation, unpacked default,
  enum and vector elements, each beyond this pass.
- **Q/q01, Q/q02, Q/q05:** qualified or imported package struct. The value and copy
  laws abstain (the implementer's clause); only § qualStructArrUnloc721 acts.
- **W/w05** (a scalar struct parameter, not an array) and **W/w07** (a nested struct):
  outside the law, with the base's bytes.
- **Y/y01, y02, y03:** see Master's items.

## Gate

Predicted movers, written before the gate:

- uhdm2rtlil pattern_index_key_struct_array: CMP_NOTEQUAL to EQUAL in both modes.
- probe: only-fresh = 21 + 39 new cases (r11u721repro and v11u721repro), all
  STRICT_EQUAL; no regression.
- surelog and svtests: no status change.
- The content scan moves StructPatternCompare (closer, as in item 5) and the new
  cases. The known noise rows (r11u123canon t07_nested_struct_dag16, the sv-tests tnoc
  database) may read RAW_STRICT_EQUAL.

`tests/sweep.sh --corpus "probe surelog uhdm2rtlil svtests"`, run through the
campaign's lock on the frozen verified binary, exited with status 0. One gate ran.

- probe: `regressions=0 conversions=0 changes=0 only-fresh=60` (21 cases from
  r11u721repro and 39 from v11u721repro).
- surelog: `regressions=0 conversions=0 changes=0`.
- uhdm2rtlil: `regressions=0 conversions=2`. pattern_index_key_struct_array goes
  CMP_NOTEQUAL to CMP_EQUAL in default and testflags.
- svtests: `regressions=0 conversions=0 changes=0`.

The movers equal the prediction.

Content scan (`scripts/content_scan.sh`) against the control of 6a0c4717a, exit 1:
content moved in 64 pairs.

- 60 are the new cases (ONLY_SWEEP).
- 2 are the converted row (NOT_EQUAL against the control).
- 2 are StructPatternCompare, default and testflags (STRICT_NOTEQUAL against the
  control). It moves closer to golden, per item 5.
- Known noise, RAW_STRICT_EQUAL: r11u123canon t07_nested_struct_dag16 and the sv-tests
  tnoc database.

## Landing check (master, land-change 1a)

The verified patch on the head that holds passes 717 to 722 (it
applies without a conflict; the pass keeps no state), against that
head's binary. Four held-out cells (`landing/y01` to `y04`), the
22 cases of the eleven clause pairs and the two residue cells
G/g02 and G/g04, both modes; every run exits 0, every cell is
legal for both tools in both modes.

| cell | default: distance base to landing (golden's objects missing; objects beyond golden) | elaborated |
|---|---|---|
| y01 header parameters over the module's own struct, five instances with overrides | 4172 to 398 (705 to 43; 142 to 58) | 4282 to 438 (711 to 44; 145 to 61) |
| y02 unions, enums, nested structs, index-keyed and default patterns | 3866 to 566 (616 to 87; 37 to 5) | 3876 to 576 (616 to 87; 40 to 8) |
| y03 homes (module, generate scope, interface, package) and read positions | 2478 to 2142 (402 to 349; 32 to 29) | 2578 to 2242 (412 to 359; 39 to 36) |
| y04 two modules with a struct typedef of the same name, a member typed by a parameter-dependent typedef | 4321 to 0, CMP_FAIL to STRICT_EQUAL | 4391 to 20 (702 to 0; 36 to 3), CMP_FAIL to STRICT_EQUAL |

Named counts. y01: the parentless `constant 3:32` reads 2 where
golden has 1 and the base 0: the leaf of the pattern-overriding
instance's operation, the form the base writes in O/o01 (item 2
of the verification). G/g02 and G/g04, elaborated view only: the
distance falls (433 to 124, 485 to 170) and golden's objects
missing fall (67 to 11, 74 to 18), while objects beyond golden
rise (12 to 19, 6 to 22) with nine and ten keys above golden and
the base: the parentless `operation 3:57` with its tagged
patterns and constants that UHDM's own adjuster clones when it
selects the element of the kept operation; golden folds that read
to a constant. This is the named constant-read residue of
§ structArrPatKept721; in the default view both cells are nearer
with fewer objects beyond golden (18 to 16, 24 to 22).

B pairs: the law's side of every pair converts (STRICT_EQUAL in
both modes) or reads nearer (§ qualStructArrUnloc721's first
case, 346 to 330; the first cases of § tagPatCloneParent721v and
§ tagPatLeafUnparented721v, 409 to 2; § unpStructOvrAbstain721v's
first case, 106 to 8; § copyUnreducedMember721v's second case,
483 to 88); the abstention side of § locTdPackedArrParamTs721 and
§ structArrPatKept721 keeps the base's bytes. No cell further
from golden; no cell holds fewer of golden's objects than the
base.

### The landing gate

Full gate on the landing binary: exit 0, regressions=0 on all five
stages. Movers: uhdm2rtlil pattern_index_key_struct_array converts
(default and testflags) and its downstream row goes from DIVERGENT
to IDENTICAL; 60 new probe cases, all EQUAL; Surelog and sv-tests:
no mover. Content scan against the sweep of the previous head: the
row, the new cases and the open Surelog row StructPatternCompare
in both modes, which moves toward golden without a new object and
stays not equal (item 5 of the verification). The sv-tests tnoc
database reads strictly equal to the previous head's (its dump
holds the sweep's work directory).
