# v11u748repro — adversarial verification of pass 748 (round five)

The implementer's pass `r11u748repro` (15 laws, target row
`genvar_param_slice_by_struct_array_member` of the uhdm2rtlil corpus), carried onto
base 09dafc3b9 (beside pass 750) and verified there.  The verifier's fixes are
switched by `fixOn(748, "R11V748_<X>_OFF")`, all of them by `R11V748_OFF=1`.

## Verdicts

| Law | Verdict |
|---|---|
| § pkgCatCastWideKeeps748 | ACCEPT WITH FIX (§ catParamReadAbstain748v) |
| § defStructArrPatNoFlip748 | ACCEPT |
| § ovElemPatSubst748 | ACCEPT |
| § ovElemFirstSize748 | ACCEPT |
| § elemOvReaderKeepsPat748 | ACCEPT |
| § elemOvSelRef748 | ACCEPT |
| § memberConstMove748 | ACCEPT |
| § memberRangeMove748 | ACCEPT (residues E e20, e21 named) |
| § ovCatClone748 | ACCEPT |
| § ovIpsKeptWide748 | ACCEPT |
| § sharedMemberAbstain748 | ACCEPT (lift boundary measured, A grid) |
| § readerIpsMemberMove748 | ACCEPT WITH FIX (§ ipsReadReducible748v, § ipsSelectedElem748v, § ipsHolderCopy748v) |
| § overrideMemberCopy748 | ACCEPT (residue of Z z01/z02 found again on O o01, o05, o06, o08) |
| § constExprHierPathSpan748 | ACCEPT (gap: a net's range, K k15) |
| § genDefSelRefName748 | ACCEPT (gap: a module-level generate if and a generate case, K k10, k07; its two pairs are not minimal) |

The target row reads STRICT_EQUAL in both modes on the verified binary
(default 2225 objects, testflags 2135); the base reads NOT_EQUAL stage1 in both.
Earlgrey_0_1 writes the base's bytes in both modes (default and `--elabuhdm`).

## The merge onto 09dafc3b9

748's hunks are textually independent of pass 750's: in ParamEmit.cpp the 748
block follows 750's helper (§ phantomFoldReadTs750v) after
readByParamOrPort723v; in LawState.h 748's state follows 750's.  On the carried
binary every switch of the pass off (`R11U748_OFF=1`) writes the base's bytes on
all 160 cells of the pass in both modes, and on all 236 cells (the pass's and
the verifier's) with `R11U748_OFF=1 R11V748_OFF=1`; `R11V748_OFF=1` alone
writes the carried binary's bytes on all 236 cells in both modes and on the
row.  The implementer's 108 equal cases: 108/108 STRICT_EQUAL default; 106/108
elaborated (V v13, v14: the base's fullname residue, named by the implementer).

## Attack grid (cases/, equal ones under tests/probe/v11u748repro/)

- K (20 cells): the span law at every position.  Endcol to equal: k12 (left
  bit select index), k17 (right width), k18 (left width), k19 (procedural left
  width), k20 (generate if in a loop).  k01-k05 (variable arrays) are equal on
  the base and unchanged.  k14 (port connection width): the hier_path ends at
  golden's 14:22 (base 14:29), the cell stays CMP_FAIL for another cause.
  Gaps: k15 (a net's declared range: golden cuts, the law abstains on ranges),
  k10, k07 (golden names by the block; § genDefSelRefName748 fires only under an
  indexed part select in a named block): the base's residues, unchanged.
- J (13 cells): the forms of the reader's select.  Breaks found and fixed:
  j03/j04 (`lo*4+1`, `lo*4-1`: endcol and a copy of the whole expression where
  golden copies the holder), j07 (`/`: an unreduced hier_path left in the
  elaborated select), j09 (localparam index: a parentless range copy and the
  constant left in the pattern), j08 (the base of the select reads an element
  no child selects: golden reduces it in place and moves nothing; the pass moved
  that element's constant).
- A (7 cells): the lift of § sharedMemberAbstain748.  a02, a05-a07 equal
  (default; a02, a06, a07 elaborated keep the base's fullname); a01, a03, a04
  (simple part selects, plain own assignment) abstain at the base's distance.
- O (8 cells): § overrideMemberCopy748 across axes.  o02, o03 equal; o01, o05,
  o06, o08 are the named Z z01/z02 residue (golden moves the constants into a
  parentless select named `Wide`; key distance well below the base's);
  o04, o07 at the base's distance.
- E (22 cells) and F (4): neighbours of the earlier laws, three or more each.
  e09-e12, e19, e22, e20p, e21p equal in both modes.  Break found and fixed: e03
  (`localparam L = Big` of a wide package parameter: a 136-bit decimal UINT and
  a 0:0 logic_typespec; also a header default `wp::Big`).  e20 (unpacked
  dimension) and e21 (reads on both sides of one range) read closer to golden
  than the base (key distance 296 to 245, 301 to 246; e21 uhdm-cmp equal with
  the base's fullname) and are named residues.  e01, e13-e18 at or near the
  base's distance; e17 has one golden object fewer matched than the base
  (go 434 to 435, no new key), not attributed.

## The verifier's fixes

- § ipsReadReducible748v (`R11V748_IPSFORM_OFF`, ParamEmit.cpp
  ipsSideReads748v): a reader's select counts as a member read only when its
  side is the bare read or a `+ - *` tree over integer literals with one read and
  the element index is a literal or a genvar.  Off: J j07, j09 write a hier_path
  or a range copy golden does not (new keys); on: the base's distance.
- § ipsSelectedElem748v (`R11V748_IPSELEM_OFF`): only an element a child's
  parameter value selects gives its constant; another element's side is still
  reduced in place (golden j08: INT 20 at the first operand's span).  Pair J j08
  against j01; off j08 reads CMP_FAIL.
- § ipsHolderCopy748v (`R11V748_IPSHOLDER_OFF`): the reduced constant spans the
  first operand and the copy is of the operation holding the read.  Pair J j03
  (and j04) against j01; off they read endcol.
- § catParamReadAbstain748v (`R11V748_CATPARAMREAD_OFF`, EmitHelpers.h
  pkgCatCastWide748, memo in LawState.h): a wide package parameter that another
  parameter declaration takes by its bare or qualified name keeps the base fold.
  Pairs F f01 against f02, f03 against f04; off f01, f03, e03 read new
  `constant/range/logic_typespec 0:0` keys.

A first fix, a shape test on § memberRangeMove748's range reads (unpacked
dimension, reads on both sides), was taken out again: measured by key distance
the implementer's output on E e20 and e21 is nearer golden than the base's.

## Master's items

1. Merge: above.  Row: base NOT_EQUAL stage1, verified STRICT_EQUAL in both modes.
2. The surplus `ref_typespec '' 0:0 ^operation` keys of u01/u03 (and every
   FLAG cell of the grids) are the base's own objects: refs on the default
   pattern's copies (u03 PartDef 6:30 x4, u01 8:34 x6, row PartInfoDefault
   14:43 x3) matching a base object by fullname, span and parent; the refs on
   reached operations equal golden's.  No law of the pass writes them.
3. The six probe rows (r11u144 hg/d, r11u173verify sb/s01, v11u164 SB/s04,
   v11u225 FA/f04, v11u257 G/vg04, v11u523 VI/vi04) move only by losing their
   endcol differences; their fullname differences are the base's.  The
   remaining 916 cases of the neighbouring passes (144, 173, 164, 225, 257, 523,
   268, 496, 706, 723, 740, 745, 750 and their verifiers) write the base's bytes.
4. Lift boundary: A grid above.
5. Reader pairs: J grid above, CLAUSES.
6. Override axes: O grid above.
7. Earlier laws on the row: each switch alone on the row; OVELEMUNP,
   SHAREDMEMBER, MEMBERMOVE, MEMBERMOVEUNP, MEMBERMOVEPLAIN, MEMBERPARAMRANGE
   alone leave it EQUAL (the row does not need them; their cells do);
   CATCASTWIDE, DEFSTRUCTARR, OVELEMPAT, OVELEMSIZE, ELEMREADER, ELEMSELREF,
   MEMBERRANGE, OVCATCLONE, OVIPSKEPT, READERIPS, OVSLICE alone read
   CMP_NOTEQUAL; HPSPAN alone endcol, GENSELNAME alone fullname.
   § pkgCatCastWideKeeps748's two lost `logic_typespec 19:13 ^ref_typespec`:
   the base folds the definitions' (otp and part) param_assign right side to a
   constant 19:54-22:4 typed by a ref_typespec to a copy of the 19:13 typespec;
   the law keeps that right side the cast operation, so the fold's constant and
   its typespec pair are not written.  Golden's two counterparts hang under a
   param_assign's own left-side parameter copy, which neither the base nor the
   pass writes (the param_assign's left side is the module's parameter): both
   comparators read the row equal.
8. `--parent 1` on the 60 cell-modes uhdm-cmp reads equal on the base (all
   grids, both modes): the verified binary's parent-difference count equals
   the base's on every one (0 on 10, 2 on 31, 3 on 5, 4 on 14), and none
   leaves uhdm-cmp equal.
9. Gate: below.

## Expected movers of the gate (written before it)

Probe: 147 fresh rows (the implementer's 108, the verifier's 39), all EQUAL;
the six open rows of item 3 change from `differ:endcol` to `differ:fullname`.
Surelog: no change.  uhdm2rtlil: genvar_param_slice_by_struct_array_member
converts in both modes; no other change.  sv-tests: no change (the laws need a
package struct array read by an importer's child; the span law moves only
an element member path on a left side, in a width or bound, or in a generate
condition, and only toward golden).  ibex_top, ibex_top_tracing, Tnoc,
BlackBePipeInt and Earlgrey_0_1 write the base's bytes.

## Gate (the verified binary; probe, surelog, uhdm2rtlil, svtests), exit 0

- probe: `regressions=0 conversions=0 changes=6 only-fresh=147`; the 147 fresh
  rows (108 + 39) all EQUAL; the six changes are item 3's rows, as predicted.
- surelog: `regressions=0 conversions=0 changes=0`.
- uhdm2rtlil: `regressions=0 conversions=2 changes=0`:
  genvar_param_slice_by_struct_array_member, default and testflags,
  CMP_NOTEQUAL to CMP_EQUAL, as predicted.
- svtests: `regressions=0 conversions=0 changes=0`.

Movers against the prediction: none other.

Content scan against the base's control sweep: 155 rows moved: the 147 fresh
probe rows, the six probe rows of item 3 (STRICT_NOTEQUAL endcol against the
control), the target row in both modes (NOT_EQUAL against the control), and
two RAW_STRICT_EQUAL pairs that are not this pass's: r11u123canon arms/t07
(base, verified and verified with every switch off write the same bytes, as
the implementer measured) and sv-tests tnoc (the base and the verified binary,
run alike, write the same bytes).  ibex_top, ibex_top_tracing, Tnoc,
BlackBePipeInt read STRICT_EQUAL against the control; Earlgrey_0_1 writes the
base's bytes (measured directly).

## Surelog behaviour

No Surelog bug found or confirmed: every golden shape met here (the cut
hier_path span, the holder copy, the in-place reduction of an unselected
element) is consistent across the cells.

No independent verifier other than this pass ran on the verifier's own fixes.

## Landing check (master, land-change 1a)

The verified patch was written on the head it lands on; it applies
without a merge and the four sources equal the verifier's tree byte
for byte. On the landing binary, against the control binary of the
head, both modes, every run exits 0:

- The 147 equal cases of this pass (implementer's 108, verifier's
  39): the landing binary gives the verified binary's bytes on every
  one in both modes. All 147 read STRICT_EQUAL in the default view
  (the probe stage's); in the elaborated view 136 do and 11 keep the
  base's `fullname` residue of a member's reference typespec (V v13,
  v14; A a02, a06, a07; K k08, k11, k12, k17, k18, k19).
- genvar_param_slice_by_struct_array_member on the landing binary
  against the cached golden: `uhdm-cmp` exits 0 with no output and
  the strict comparator reads STRICT_EQUAL in both gate modes (2225
  and 2135 objects).
- Seven pair cells of pass 750's laws: the control's bytes.
- Eight held-out cells of the master over the five rounds
  (`landing/z01` to `z08`): `z04` and `z05` (children that read
  members of overriding elements; a member read in an always block
  and a function), `z06` (four partitions, two readers, int members)
  and `z08` (literal-index instances and a local wide parameter)
  read STRICT_EQUAL in both modes where the control reads CMP_FAIL;
  `z01` (wide concatenations of size casts of several widths), `z02`
  (a child struct parameter from an array element), `z03` (importers
  with and without parameter ports) and `z07` (member paths in
  conditions, targets, widths and bounds) stay not equal and stand
  nearer golden by the order-free dump distance (859 to 306, 7799 to
  7726, 3049 to 3044, 1031 to 812 in the default view). The two
  member-range cells of the earlier rounds (pass 750's landing set):
  one converts in both modes, the other gives a distance of 2979
  against the control's 2978.
- Keys of golden's of which a cell holds fewer than the control, all
  named: `z01` writes 8 of golden's 9 range constants of the two
  `logic_typespec` copies at lines 2 and 10 where the control writes
  10 (the control folds the parameter and types the fold's constant
  by its own typespec copy; the law keeps the cast operation, so
  that pair is not written; golden's counterpart hangs under a
  parameter copy owned by the param_assign, which neither binary
  writes: item 7 of the verification). Four cells (`z03`, the two
  cells of generate conditions and member ranges of the older sets,
  and `z02` in the elaborated view) write one span-less reference
  under an operation less than the control: the control's reference
  named by the child module on its definition copy of the pattern,
  which golden does not write (golden's references of that key are
  the importer's); § defStructArrPatNoFlip748 keeps the definition
  shape there. No comparator reads either.
- Keys above golden's and the control's count: span-less references
  under operations on `z06` (golden 10, control 11, landing 16;
  elaborated 22, 19, 28) and `z08` (7, 8, 11). They are the base's
  references on the default pattern's copies, one per copy the pass
  now keeps as golden does (item 2 of the verification: each matches
  a base object by name, span and parent; no law of the pass writes
  one). Both cells read STRICT_EQUAL in both modes.

### The landing gate

Full gate on the landing binary, exit 0, `regressions=0` on all
five stages. uhdm2rtlil: genvar_param_slice_by_struct_array_member
converts in both modes (CMP_NOTEQUAL to CMP_EQUAL with the strict
comparator equal). Downstream: the same test moves from DIVERGENT
to IDENTICAL. Probe: six open cases of older passes change and stay
open, each with fewer differences (r11u144 hg/d, r11u173verify
sb/s01, v11u164 SB/s04, v11u225 FA/f04, v11u257 G/vg04, v11u523
VI/vi04: the end column of a hier_path is golden's now, the
`fullname` difference is the base's); 147 new cases read EQUAL.
Surelog suite and sv-tests: no row moved. Content scan against the
control sweep: the row in both modes, the six probe cases, the new
cases, and nothing else of content: as the verifier predicted.
Four equal rows (isacode_fold in both modes, r11u294 PS/ps20,
r11u530 PD/pd04) differ from the control in bytes and read equal
by content; in isacode_fold the dumps are identical but for the
object ids.
