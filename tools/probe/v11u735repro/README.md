# Pass 735 (verifier): a package struct parameter read as an element of an unpacked-array parameter's pattern

Base: 7cdca07cd.  Implementer: tools/probe/r11u735repro.  The verifier's laws
are switched by `R11V735_<X>_OFF` (master `R11V735_OFF`); with every
`R11V735` switch on, the binary writes the implementer's bytes on every cell
measured (below).  Distances: `go` is the count of golden's order-free keys
not matched, `oo` the order-free objects of ours not in golden, both read as
base / verified.

## Verdict per law

| law | verdict |
|---|---|
| uarPkgElemOpSized735 | holds as written (pairs P/p1_cast_top against P/p2_cast_nested replace the two-property pair f02/f04) |
| uarPatElemPkgRefKept735 | narrowed by § uarRefValueForm735v: the boundary is the value form of the package parameter, not the type (the implementer's union clause is false: v6 union cast keeps, v1 struct literal substitutes) |
| uarPkgElemFlatten735 | narrowed and corrected by § pkgFlatNamedMember735v, § pkgFlatLeafForm735v and § pkgFlatNarrowElemOp735v |
| uarSelPatLeafKeepsCell735 | holds; disjoint from pass 733's unvaluedTableSelKeeps733 |

pkg_param_cast_width: STRICT_EQUAL in both modes (843 / 836 objects).

## What broke on the implementer's binary, and the fix

- The reference `p::C` inside `'{p::C}` was kept for every struct or union
  parameter.  Golden keeps it when the parameter's value is a member pattern
  (v2), a name (v4, v9), a cast (v5, v6) or a concatenation (v7), and
  substitutes the value when it is a literal (v1, v3, u1, u2, d06, p5) or a
  sum (v8).  § uarRefValueForm735v (`R11V735_REFFORM_OFF`, ExprEmit) keeps
  the reference for those five forms only; another form abstains to the base
  (v10, a replication, where golden keeps: a named residue no worse than the
  base).
- Flatten cloned a member written as the name of a package struct parameter
  (k1 `sub: SUBC`) as a reference object.  § pkgFlatNamedMember735v
  (`R11V735_FLATNAME_OFF`) flattens that parameter's member pattern at the
  name's span (k1b equal; k1 residue is the package listing, below); a name
  whose parameter value is not a pattern abstains (k1d).
- Flatten took a member's leaf from our listing where golden folds
  (k4 `{HALF'(HI), LO}`), cloned a cast's operand constant at the operand's
  span (k6 `signed'(LO)`), wrote a folded narrow sum with our listing's value
  type (f10) and wrote a replication with an unparented count (k5); a folded
  cast was sized by the member (f05 wrote 8 where golden writes 4).
  § pkgFlatLeafForm735v (`R11V735_FLATLEAF_OFF`) abstains on those and
  sizes the cast by its own width (f05 against p6).
- Flatten spliced the members into the array's pattern where golden writes
  the element as one operation sized by the struct: when every member is at
  most 64 bits and no struct member is given by a pattern (w2, w4, w5, w6,
  w8, v2, q04).  Golden splices with a member over 64 bits (w7 65 bits
  against w8 64; w5 is a 65-bit struct of narrow members and is one
  operation) or a struct member given by a pattern (w3 against w2).
  § pkgFlatNarrowElemOp735v (`R11V735_FLATNARROW_OFF`) writes the one
  operation; a struct member given otherwise without a wide member abstains
  (w9).

The clauses and their cases: tools/probe/v11u735repro/CLAUSES.  Four
implementer pairs that varied two properties were replaced in
tools/probe/r11u735repro/CLAUSES.

## The master's items

1. q03 (package cast forms): go 778/767 (default), 780/769 (elaborated); oo
   382/144, 373/137; idnew 0 in both modes (8 / 4 on the implementer's
   binary, as the master measured; 1 on an intermediate verifier build that
   cloned the k5 replication, now an abstention).  The six LOST keys
   (constants 8:32, 8:41 under a tagged pattern, operations 10:60 to 13:54)
   are golden's package listing of the array parameter, which the base fills
   with misplaced copies of the definition view (chain checked); the
   elaborated element is golden's.
2. q04 (other element types): go 343/339, 345/339; oo 118/50.  The LOST
   ref_typespec (14 / 13 / 10) is the definition view's 2-D copy.
3. q01 (array forms): go 1337/1312, 1323/1292; oo 497/138.  The LOST
   constants 0:0 under range and operation are base logic_typespec ranges
   that matched golden's array_typespec ranges by key.
4. q02 (readers, overrides): go 507/504, 511/506; oo 211/129, 270/188.
   Golden shares the definition's `assign a = Cfg[0]` once for all instances,
   overrides included (r1 equal, r8 equal).  A member or nested member read
   (r2, r3) is fresh per instance in golden and shared by base and pass (base
   ground); a variable index is shared (r4, the law's abstention g07); a
   compare (r6) and always_comb (r5) are equal.
5. Pass 733's unvaluedTableSelKeeps733 fires on an unvalued user-function
   initializer; uarSelPatLeafKeepsCell735 on a pattern initializer whose
   element is a pattern or a pattern-valued parameter.  Disjoint.  Pass 733
   landed after this base: its 66 probe cases, taken from its verified
   patch, are byte-identical on base and verified in both modes (the 735
   laws do not reach them); every case of pass 730 is byte-identical too.
   Pass 730's enum-array members never reach the flatten clone (the law
   abstains on any pattern-valued member that is not a packed struct).
6. Neighbours (4492 cells, passes 10 to 731 as listed in the brief, both
   modes): byte-identical except r11u728 G/g17 (CMP_FAIL to STRICT_EQUAL),
   H/h01 h03 h04 h05 (go 56/50, 75/73; oo 41/12, 67/38) and v11u728
   landing/h04 (go 226/227, oo 193/117: the extra LOST key is a ref_typespec
   under three base constants at 5:29, 5:48, 5:52, places where golden has
   none).
7. B pairs rerun on both binaries; non-minimal pairs replaced (above).
8. Switch-off identity over the implementer's cases, the master's cells, the
   verifier's cells, the neighbours and the three uhdm2rtlil rows (4614
   cells, both modes): `R11U735_OFF=1` is the base's bytes, `R11V735_OFF=1`
   the implementer's bytes, everywhere.  Each single switch moves only cells
   its law reaches.  The suite rows that give an unpacked-array parameter a
   pattern naming package parameters are pkg_param_cast_width and the
   pavona rows of uhdm2rtlil.

## Residues (named, no worse than the base)

k1, k1c: the package listing of the array parameter keeps `ref_obj SUBC`
where golden substitutes (go 108/115, the base matched golden's keys with
misplaced copies).  k4, k6, f10, k5, k1d, w9, v10: abstentions (distance
equal to the base or better).  r2, r3, r7: per-instance cells of a member
read.  p7: an unsized member; p10: an interface range's full name; v2/w2:
golden's package listing.

## Predicted movers

uhdm2rtlil: pkg_param_cast_width in both modes (to EQUAL), nothing else.
probe: the fresh cases of r11u735repro and v11u735repro (only-fresh).
surelog and svtests: no mover (no source in either corpus gives an
unpacked-array parameter a pattern naming a package struct parameter).

## Gate and content scan

`tests/sweep.sh --corpus "probe surelog uhdm2rtlil svtests"` on the
verified binary, exit 0: probe regressions=0 conversions=0 only-fresh=46
(the two passes' cases); surelog regressions=0 conversions=0 changes=1
(Earlgrey_0_1 test flags CMP_NOTEQUAL to TIMEOUT: our run took 168 s and
180 s alone against the base binary's 148 s at load 7 to 15, timeout 180 s,
and wrote the base's bytes); uhdm2rtlil regressions=0 conversions=2
(pkg_param_cast_width, both modes); svtests regressions=0 conversions=0
changes=0.  As predicted.  Content scan against the control of 7cdca07cd:
the 46 fresh probe cases, pkg_param_cast_width in both modes, and two
RAW_STRICT_EQUAL rows (content equal); nothing else moved.

## Landing check (master, land-change 1a)

This pass landed under one gate with pass 729. The verified patch
applied on the head that holds passes 733, 732 and 734 (one
conflict, at the end of src/law/LawState.h: both kept); pass 729's
verified patch was applied on top and one binary built from both.
That binary against the head's binary, default mode and elaborated
mode, on the four held-out cells (`landing/`), the first B pair of
every law (16 cells) and the suite row's source: every run exits 0,
both tools accept every cell in both modes, no cell is further from
golden, no key stands above golden and the base.

| cell | default: order-free distance base to landing | elaborated |
|---|---|---|
| landing/q01_array_param_forms | 9530 to 9121 | 9454 to 8995 |
| landing/q02_readers_and_overrides | 3537 to 3428 | 3679 to 3552 |
| landing/q03_package_cast_forms | 5517 to 5302 | 5507 to 5313 |
| landing/q04_other_element_types | 2358 to 2325 | 2378 to 2325 |
| the row (pkg_param_cast_width) | 1293 to 1217, STRICT_EQUAL (was CMP_FAIL) | 1304 to 1219, STRICT_EQUAL (was CMP_FAIL) |

None of the four held-out cells reads equal: they hold the forms
the laws abstain on and the base's causes (golden's per-instance
copies of the struct typespec, fresh cells for member reads). q03
held eight keys above golden and the base on the implementer's
binary and holds none now. Of the 16 pair cells 7 convert in each
mode and one is equal before and after.

Named counts (the verifier's items 1 to 3 and the residue k1): in
q01, q03 and q04 and in the first cell of
pkgFlatNamedMember735v's pair some keys read lower than on the
base (constants and operations of the package listing, a
`ref_typespec` under an operation; that pair cell lacks 115 of
golden's objects where the base lacked 108): the base matched
those keys only with misplaced copies of the definition view, shown
by parent chain; the package listing still keeps `ref_obj SUBC`
where golden substitutes (the base's listing).

The pass's own 119 cells (tests/ and tools/, both pass directories)
on the landing binary against the verified binary, both modes: all
119 give the verified binary's bytes, with pass 729 beside.

### The landing gate

One gate for this pass and pass 729. `tests/sweep.sh` (all five
stages) on the binary built from both: exit 0, regressions=0 on
every stage. This pass's movers: uhdm2rtlil pkg_param_cast_width
converts in the default mode and with the test's flags
(CMP_NOTEQUAL to CMP_EQUAL, strict equal); its downstream row goes
from DIVERGENT to IDENTICAL. The 46 new probe cases read EQUAL. No
sv-tests row moves. Content scan against the control sweep of the
head: of this pass, content moved in the row (both modes) and the
new cases only; every other moved row is pass 729's and is named
in its README.
