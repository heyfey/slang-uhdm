# Pass 737, verifier (v11u737): § pkgTdOfNamedDimsWideTarget737, § pkgNamedDimsTdMemberBindsListing737, § hpNameScopedIdxFold737, § wideCastConcatFoldValue737, § elabVecArrMemberPatKept737, § elabVecArrAliasSize737, § memberCloneFoldEveryDim737, § opCloneMemberPkgTdCopy737, § opCloneFace3MemberTree737, § paramFace3StructClone737

Base d86b57872.  Implementer: tools/probe/r11u737repro.  Cells are run in
both modes (Surelog `-parse` / ours default; `-elabuhdm` / `--elabuhdm`),
golden on the left.  They are judged by uhdm-cmp and uhdm-strictcmp, by the
object keys (kind, name, line:col, parent kind and name) of golden, the base
and the patched binary ("g / p / n"), by the order-free distance of the
dumps (multiset of lines, ids normalised) and by a path distance (every
object keyed by its chain of ancestors in the dump).  A key read "above
golden" is examined by its dump place before it is called a new object.

## Verdict per law

| Law | Verdict |
|---|---|
| § pkgTdOfNamedDimsWideTarget737 | ACCEPT |
| § pkgNamedDimsTdMemberBindsListing737 | ACCEPT-WITH-FIX (§ tdMemberSpanEarlierUse737v) |
| § hpNameScopedIdxFold737 | ACCEPT (clause corrected: a scoped parameter index was already the base's) |
| § wideCastConcatFoldValue737 | ACCEPT |
| § elabVecArrMemberPatKept737 | ACCEPT |
| § elabVecArrAliasSize737 | ACCEPT |
| § memberCloneFoldEveryDim737 | ACCEPT |
| § opCloneMemberPkgTdCopy737 | ACCEPT-WITH-FIX (§ opCopyNamedDimsTgt737v) |
| § opCloneFace3MemberTree737 | ACCEPT |
| § paramFace3StructClone737 | ACCEPT |

The target row uhdm2rtlil struct_param_indexed_member_read converts in the
default and the testflags mode on the verified binary (gate below).

## The verifier's fixes

### § tdMemberSpanEarlierUse737v (R11V737_EARLIERUSE_OFF)

src/TypeEmit.cpp, the token walk of `pkgNamedDimsTdMember737`.  The span
law abstains when a token of the typedef's name stands before the first bare
member (golden spans L at that earlier use).  Two earlier uses do not take
the span in golden, and the abstention left L unspanned (0:0), a span golden
does not write:

- the name as the target of a typedef that puts a packed dimension on it
  (`typedef a_t [0:1] b_t;`): golden U u10 spans L at the later member,
  7:27; u11, the same line as `localparam a_t b_t = '0;`, spans it at the
  parameter's type 6:14 (B pair u10 / u11).  u12 (`typedef a_t b_t;`, no
  dimension) spans it at the typedef's target 6:11 and still abstains (A).
  The master's u01 `a_asc_t` (13:27) is this case.
- a scoped use (`p::a_t R;` before the bare `a_t Q;`): golden P p02 spans
  L at 10:5 (the bare member); against A a15 (first use bare).  Pass 737's
  own a11 / a21 had shown that a scoped member stamps nothing; the walk
  still counted it as an earlier use.  On the implementer's binary p02 read
  STRICT_NOTEQUAL `file` in both modes; now STRICT_EQUAL.

### § opCopyNamedDimsTgt737v (R11V737_OPCOPYNAMED_OFF)

src/TypeEmit.cpp, `buildStructTs` (the struct arm of
§ opCloneMemberPkgTdCopy737), helper `namedDimsTdNotFace3_737v`.  The copy
law wrote, for a member whose typedef is a packed dimension on a named type
that the FACE 3 predicate does not admit, its copy at the typedef's
declaration span (`logic_typespec 'a_t' 6:11 ^ref_typespec`, golden 0,
base 0, ours 1 per clone): U u06 (`typedef b_t [0:1] a_t` over another
dimension typedef), u08 (`typedef p::row_t [0:1] a_t` in package q) and
r11u730 C g4 / h3 (`typedef e_t [0:4][0:1] f_t`).  Golden writes the same
copy (bare name, ranges, the package as instance) at the member's bare type
name: 7:27, 8:27, 4:27.  The copy of a keyword vector typedef spans the
declaration in golden (U u13, u08 with `typedef logic [0:1][0:2][7:0] a_t`:
STRICT_EQUAL default, unchanged; r08, r17).  The copy now takes the member
type's span when the member is written with the bare name; a scoped member
name is not measured and keeps the declaration span.

A first version of this fix made the copy law abstain there; it removed the
object but moved u08 / g4 further by content (order-free +20 / +34 against
the implementer's binary), because the copy is golden's object with a wrong
span.  Against the implementer's binary the delivered fix reads (default;
elaborated the same): u06 order-free 2609 -> 2603, path 1035 -> 1017; u08
688 -> 682, path 344 -> 326; g4 1173 -> 1165, path 805 -> 775; h3 1032 ->
1024, path 763 -> 733; key distance -1 or -2 each, no key above golden and
the implementer's.  Against the base: u06 2954 -> 2603, u08 754 -> 682, g4
1207 -> 1165, h3 1144 -> 1024.  Two keys read above golden and the base in
g4 / h3 (`range 3:15` and `3:20 ^logic_typespec 'f_t'`, 4 / 6 / 7): the
copy's ranges, which golden's copies hold; the surplus is the base's member
clones (`'f_t' 3:11 ^typespec_member`, golden 0, base 6).

## The master's items

### 1. u01: 72 keys above golden and the base; four typespecs golden lacks

- 54 `constant ^operation` keys (g / p / n 2 / 3 / 4), 6 at 1 / 1 / 2 and 8
  `operation ^operation` at 3 / 3 / 4: golden writes four copies of each
  leaf constant, two of them parentless (`^-`) in the package listings; ours
  writes four, every one parented (the base's convention).  By dump place
  ours equals golden (path distance 0 on those keys).  The new copy is
  golden's kept operation under the module's param_assign.
- The four typespecs golden lacks (`p::a_asc_t 0:0 ^package`, its three
  `^ref_typespec` copies, `a_two_t 12:11 ^ref_typespec`,
  `a_other_t 29:11 ^ref_typespec`) were the two breaks fixed above: L of
  a_asc_t now spans 13:27, and the copies of a_two_t and a_other_t are
  golden's at 18:27 and 30:27 (golden writes two of each, ours one).  On the
  verified binary the 68 keys above golden and the base are the
  parentless-constant keys above, nothing else.
- `ref_typespec ^'a_asc_t'` 12 / 12 / 3: the base's 12 hung under the base's
  member clones (`'a_asc_t' 7:11 ^typespec_member`, golden 0).
- Distances on u01 (default, base -> implementer -> verified): order-free
  12097 -> 6305 -> 6249, key 2152 -> 1308 (v1) -> 1298, path 5175 -> 2632,
  objects beyond golden by path 707 -> 348.
- Split cells U u01..u05 (ascending, descending, literal, one level, three
  levels): STRICT_EQUAL in both modes.  u07 (two members) and u09 (a
  module's alias) differ by the parentless-constant keys only.

### 2. u02: hierarchical-path names per index form; paths per instance

- Golden folds `p::GA` -> 0, `p::GB][p::F2` -> [1][2], `p::IDX` -> 1,
  `e2::XB` -> 1, the part-select `[1][f][3:0]` and the always_comb path; it
  keeps the bare `GA`, `GB][F1`, `LI`, `g`.  The verified binary writes every
  one as golden.
- `hier_path 30:20` in the generate block: golden writes one (the
  definition's, `S.m[1][f]`); the base writes four (definition plus one per
  instance scope, three); elaborated six.  The pass renames the three
  surplus copies to golden's name; the definition copy keeps
  `S.m[p::GB][f]`, its index being a ref_obj and not a folded constant.  A
  gap of the base's (copy count), not a new object: residue.
- `p::tab_t 8:27 ^module_inst 'u2'` is the base's u2 object (7:11) with
  golden's span; `range 7:17 ^p::tab_t` 3 / 1 / 0 is the base's old-shape
  range, gone with it.

### 3. u03: value forms kept or folded (grid V, child `ch` overridden with p::P)

| cell | value | golden | verified |
|---|---|---|---|
| v01 | rows of unsized literals | operation, size 96 (48 x alias range 2) | kept, 96 |
| v02 | rows of sized literals | operation 96 | kept, 96 |
| v03 | `'0` | operation 96 | abstains (base) |
| v04 | cast `s_t'(0)` | operation 64, UINT:0 | abstains (base) |
| v05 | one vector literal (hex) | operation 96 | abstains (base) |
| v06 | positional pattern | operation 96 | kept, 96 |
| v07 | rows by parameter names | operation 96 | abstains (base) |
| v08 | `'{default: '0}` | operation 32, BIN:0 | abstains (base) |
| v09 | header default, no override | operation 96 | kept (STRICT_EQUAL both modes) |
| v10 | literal pattern at the instance | override's operation | abstains (base) |
| v11 | body localparam | operation 96 | kept (STRICT_EQUAL both modes) |

Every V cell moves toward golden (no object beyond golden by path);
`ref_typespec ^'tab_t'` 19 / 20 / 9 is item 1's parent shift.

### 4. u04: the value law, per changed constant

All ten changed constants equal golden's value, size and kind, each in
two listings: C1 big 2147483648 / 1024, mid 4294967296 / 128, w65
18446744073709551615 / 65; C4 mid 200 / 128, w65 5 / 65.  Each is also the
LRM's value (6.24.1, zero extension of an unsigned operand).  The order-free
distance does not move because the same count of `UINT:0` lines leaves (a
line swap, the objects being golden's).  The law does not fire on casts of
at most 64 bits (already golden), on concatenations wider than 64 bits
(golden keeps the operation), on a cast of a bare literal (golden folds it
another way; C c06), in the function body (golden folds to 1073741824, ours
keeps the operation: gap) or in the continuous assignment.  Attack cells
C: c02 `{-8'sd1}` 255, c03 `{Q}` 4294967297, c04 two bytes 65281 equal
golden; c06 an x bit abstains; c05 a replication and c07 a signed cast do
not fire.  No value is written that is the LRM's and not golden's; c07 is a
Surelog bug (below) where the law does not fire.

### 5. The row's own copies (grid W: a FACE 3 member `a_t m` beside `v_t w`)

w01 one instance, w02 two, w03 an override, w04 a generate loop of three,
w05 two modules, w06 two parameters, w07 a generate if.  No object kind is
new; the kept operations per instance and per parameter match golden's
count.  One key reads above golden: `logic_typespec 'v_t' 6:11
^typespec_member 'w'` 2 / 4 / 6 per parameter.  It is the
§ paramFace3StructClone737 struct clone's member clone of v_t, at golden's
dump place (golden parents it at the ref_typespec, ours at the member: the
base's parent convention).  v_t totals: golden 12, base 4, verified 8.
Distances (default, base -> verified): w01 order-free 2825 -> 1056, path
1139 -> 416; w04 5457 -> 2122, path 2117 -> 796.

### 6. Neighbours

Every case of passes 10, 111, 232, 242, 284, 471, 496, 534, 602, 618, 680,
691, 695, 698, 707, 708, 709, 714, 719-728 and 730-733 (tests/ and tools/,
5203 cells) by bytes, base against verified, both modes: 31 cells differ in
each mode (the 18 nonzero exits are slang's rejections, identical in both
binaries).  The 31 run against golden (PJOBS=2, Surelog timeout on; no
SURELOG_FAIL):

- value law, values equal golden's in every changed line: r11u242 F/f03
  (4 lines), r11u232 OL/ol11, ol12, ol13, ol14 (4 each), v11u232 LX/lx00-lx05
  (8 each).  Key distance unchanged, order-free unchanged or -2..-6.
- closer to golden by key, order-free and path distance: r11u111 grid
  f2/b18, f3/k14, f3/t03, f3/t10 (to STRICT_EQUAL), r11u284 E/e04 and
  v11u284 VE/ve04 (to STRICT_EQUAL), r11u707 oc/t04, v11u707 p/p08, r11u708
  A/a04, r11u730 C/h2, h7, S/t4, t9, v11u111 brk f3/x37, x39, y34, v11u707
  p/p07 (to STRICT_EQUAL), v11u730 R/pc2.  The one key above golden and the
  base in h2, h7, t4, t9 (`'pack::f_t' 4:27 ^module_inst 'work@dut'`) and
  x37 (`'q2::row_t' 7:27 ^package`) is the base's object (0:0 / 3:11) with
  golden's span; the parent name is the base's.
- r11u730 C/h3 and C/g4: see § opCopyNamedDimsTgt737v (base -> verified:
  h3 key 251 -> 249, order-free 1144 -> 1024; g4 241 -> 237, 1207 -> 1165).
- r11u708 A/a14 and B/b02: key 83 -> 79 / 99 -> 95, path 265 -> 225 /
  300 -> 260, order-free 499 -> 503 / 571 -> 575.  The base's two member
  clones `'row_t' 3:11 ^typespec_member` are gone and the member binds L,
  spanned 6:5 as golden; golden keeps one member clone `'row_t' 6:5`
  under the ref_typespec, which ours does not write (the +4 lines).  Named
  as a residue of § pkgNamedDimsTdMemberBindsListing737 in a struct of a
  package parameter read from a generate block's localparam.

### 7. The B pairs

All 29 rerun on both binaries in both modes.  Every pair differs in golden.
Multi-property pairs were replaced by one-property pairs (cells under
tests/probe/v11u737repro/cases/P; the CLAUSES file of the implementer is
edited, each replaced line marked "verifier's"):

| clause | was | now |
|---|---|---|
| WIDETARGET expression bound | a13 / a04 | a13 / P p01 |
| WIDETARGET no dimension | a06 / a01 | P p13 / a01 |
| WIDETARGET folded ranges | a05 / a03 | a05 / P p20 |
| TDMEMBER first bare use | a14 / a15 | a14 / P p15 |
| TDMEMBER union, other package | a20 / a18 | a20 / a11, a18 / a21 |
| TDMEMBER inner typedef | a02 / a01 | P p14 / a01 |
| HPSCOPEDIDX scoped enum | h01 / h03 | P p18 / h03 |
| HPSCOPEDIDX scoped parameter | h02 / h04 | h01 / h02 (h02 is the base's: the law does not fire) |
| VECARRPAT sized literals | e01 / e07 | e01 / P p04 |
| VECARRPAT wider than 64 | e03 / e02 | e02 / P p05 |
| VECARRPAT header default, instances | e10 / e11 | e10 / e01, e11 / P p07 |
| VECARRPAT element width | e05 / e06 | e05 / P p08 |
| VECARRSIZE, PARAMFACE3CLONE | e12 / e01 | e12 / P p16 |
| FOLDEVERYDIM | r05 / r01 | r05 / P p09 |
| FOLDEVERYDIM generate | r16 / r14 | r16 / P p10 |
| OPCLONETDCOPY | r17 / r18 | r17 / P p11 |
| OPCLONETDCOPY header pattern | r09 / r19 | r09 / r08 |
| OPCLONEFACE3, PARAMFACE3CLONE | f01 / r08 | f01 / P p12 |
| OPCLONEFACE3 two levels | f02 / f01 | P p17 / f01 |

Kept: a08 / a07, a11 / a21, a21 / a11, c01 / c02, c03 / c07, r08 / r10,
r11 / r12, r15 / r25 (one line, or one property in practice).  Every P cell
reads STRICT_EQUAL in the default mode on the verified binary; p01, p02,
p09, p10, p13, p14, p15, p17, p18, p19, p20 also elaborated; the others read
STRICT_NOTEQUAL `fullname` elaborated, the implementer's stated residue of
the E and R cells.

### 8. Switch-off identity

(see the section "Switch-off identity" below)

### 9. Passes 734, 735 and 729

Hunks of this pass beside theirs:

- ParamEmit.cpp `emitParameters` 30379-30620 (VECARRPAT / VECARRSIZE):
  729 edits emitParameters at 25329, 32688, 35147-35270; 734 at 21588-22087;
  735 at 32989.  Distinct arms; no line shared.
- ParamEmit.cpp `patchParamTypespecs` 53541-53579 (PARAMFACE3CLONE): 729
  edits `drainDefParamTs` 56653 and `makeParamTs` 49788; 734 `makeParamTs`
  50233.  PARAMFACE3CLONE's clone goes through makeTypespec, where 734's
  pkgBareBoundFoldConst734 (TypeEmit 12703) folds a bare package parameter
  bound: the merged binary must rerun F f01 / f02 and U u01..u05.
- ExprEmit.cpp 71233 (WIDECASTVAL) against 735's 68747 (uarPkgElemOpSized735):
  735 sizes the kept cast OPERATION of a concatenation wider than 64 bits in
  the package's elaborated listing; 737 sets the value of the folded
  CONSTANT of a concatenation of at most 64 bits.  Disjoint objects.
- TypeEmit.cpp `buildStructTs` / `buildUnionTs` (TDMEMBER, OPCLONETDCOPY,
  OPCLONEFACE3), `pkgNamedDimsTdMember737`: no hunk of 729, 734 or 735 there.
- One object two passes may write: 729's namedElemParamCopy729 types a
  MODULE parameter typed by a typedef with one packed dimension over a named
  element by a copy of the typedef's listing, also when the typedef is a
  package's.  737's § pkgTdOfNamedDimsWideTarget737 changes that listing
  (FACE 3 shape) when the element has several packed levels.  Cells X x01
  (`parameter p::tab_t P` over `typedef logic [0:2][7:0] row_t; typedef row_t
  [0:N-1] tab_t`) and x02 (one-level element, already FACE 3 by pass 111):
  this pass moves x01 toward golden (key 135 -> 76, order-free 844 -> 507)
  and leaves x02.  The merged code must copy the FACE 3 listing of x01 as
  729 copies x02's; run x01 and x02 on the merged binary.  729's
  namedElemTdElemAliasClone729 acts in `emitTypedefs` of an instance body
  (module typedefs) and this pass's listing law is package-only (a09
  abstains): no shared object there.

## Residues

- tools/probe/v11u737repro/cases/U u06, u08 (FACE 3 shapes the predicate
  does not admit: golden's FACE 3 tree is not written there, only the copy's
  span is golden's).  In u06 the range 5:17 of L `p::b_t` in the package
  listing (golden 1, base 1, ours 0) is lost: b_t is a FACE 3 typedef that
  is itself the target of another dimension typedef; the one-level twin
  u14 reads the same on the base (pass 111's shape), so it is the family's
  residue, carried to the wider target.  u07, u09 (parentless constants only), u10,
  u11, u12 (the rest of the u01 cell), V v01..v08, v10 (open by the rest of
  the cell; v03, v04, v05, v07, v08, v10 abstain), W w01..w07 (copies at the
  base's parent convention), C (attack cells, open by the rest of the cell),
  X x01, x02.
- The generate block's definition copy of a hierarchical path keeps
  `S.m[p::GB][f]` (item 2).
- The function-body cast and the bare-literal cast of item 4.
- r11u708 A/a14, B/b02 (item 6).
- X x01 / x02 (item 9).
- The implementer's residues stand as listed in tools/probe/r11u737repro;
  R r13 reads order-free distance 0 to golden in both modes (only the
  package listing's order differs).

## Surelog bug (not reported anywhere)

C c07: a package struct member `logic [1023:0] big` set by
`'{big: 1024'(signed'({8'hff})), one: 1'b1}`.  Surelog writes the member's
constant as `vpiSize:1024`, `INT:-127`, in both modes.  The LRM value is all ones (6.24.1: a size
cast of a signed operand sign-extends; `signed'({8'hff})` is -1 of 8 bits,
extended to 1024 bits of ones).  Neither -127 nor its encoding is the value
of any reading of the expression.  The law does not fire there (the base's
UINT:0 stands).

## Switch-off identity

Cells: every case of the neighbour passes of item 6 (5203), every case of
this pass (implementer's tests/ and tools/, the verifier's), the master's
four cells and the X cells: 5335 cells, both modes (10670 runs per binary
and setting).  Suite rows: grep of the uhdm2rtlil, Surelog and sv-tests
trees through fence.py for a typedef of a named type with a packed
dimension or a size cast of a concatenation: 61 uhdm2rtlil files (22 test
directories with a dut.sv, run here, both modes), 54 Surelog files (large
designs and .sl tests: by the gate and the content scan only), 0 sv-tests.

| setting | against | result |
|---|---|---|
| R11U737_OFF=1 R11V737_OFF=1 | the base's binary | 10670 / 10670 identical; suite 44 / 44 |
| R11V737_OFF=1 | the implementer's binary | 10670 / 10670 identical; suite 44 / 44 |
| each switch alone | the verified binary | moves only cells where its law traces |

Each switch alone (runs that differ from the verified binary, all of them
in cells where the law traces): WIDETARGET 76, TDMEMBER 128 (its trace
includes tdMemberSpanEarlierUse737v, which it gates), HPSCOPEDIDX 4,
WIDECASTVAL 38, VECARRPAT 106, VECARRSIZE 58, FOLDEVERYDIM 18,
OPCLONETDCOPY 60, OPCLONEFACE3 74, PARAMFACE3CLONE 68, R11V737_EARLIERUSE 6
(the master's u01, P p02, U u10), R11V737_OPCOPYNAMED 10 (the master's
u01, U u06, u08, r11u730 C g4, h3).  Suite: every switch but WIDECASTVAL
and the two fixes moves struct_param_indexed_member_read only; nothing else
moves.  The ten single-law runs were taken on the binary before the copy
span fix; the verified binary differs from that one in the five
OPCOPYNAMED cells only (10 runs), and OPCLONETDCOPY off reads the same
bytes on both.

## Gate

Prediction, written before the gate (stages probe, surelog, uhdm2rtlil,
svtests, on the frozen verified binary):

- uhdm2rtlil: two conversions, struct_param_indexed_member_read in the
  default and the testflags mode; no other movement.
- surelog, svtests: no status change.
- probe: only-fresh 84 (the implementer's 58 and the verifier's 26 cases
  under tests/probe/v11u737repro); one change, r11u242 F/f03
  (STRICT_NOTEQUAL differ:value -> differ:fullname); no regression.
- content scan against the control of d86b57872: the implementer's 69 moved
  rows (two conversions, nine value-law rows) and the only-sweep rows of
  the new cases; nothing else.  Known and not this pass's: r11u123canon
  t07_nested_struct_dag16 and the sv-tests tnoc database when they read
  RAW_STRICT_EQUAL.

Result (one run, through the campaign's sweep lock, frozen verified
binary), exit status 0, the golden cache serving 7673 of 7675 runs:

- probe: `regressions=0 conversions=0 changes=1 only-fresh=84 only-committed=0`;
  the change is r11u242 F/f03 `differ:value(52) -> differ:fullname(24)`.
- surelog: `regressions=0 conversions=0 changes=0 only-fresh=0 only-committed=0`
  (Earlgrey_0_1 read CMP_NOTEQUAL in both modes, as the baseline; the one
  TIMEOUT is the baseline's own row).
- uhdm2rtlil: `regressions=0 conversions=2 changes=0 only-fresh=0 only-committed=0`:
  struct_param_indexed_member_read default and testflags, CMP_NOTEQUAL ->
  CMP_EQUAL.
- svtests: `regressions=0 conversions=0 changes=0`.

Every mover is the predicted one.

Content scan against control/d86b57872 (exit 1, `content moved: 95`):
55948 STRICT_EQUAL; 84 ONLY_SWEEP, all of them this pass's new cases (58
implementer, 26 verifier); 2 NOT_EQUAL, the two converted rows; 9
STRICT_NOTEQUAL `value`: FuncStructVal default and testflags, r11u242 F/f03,
r11u232 OL/ol12, v11u232 LX/lx00..lx04, each the value law, every changed
value golden's (FuncStructVal 8 of 8 per mode against its own golden, the
probe cells as item 6); 2 RAW_STRICT_EQUAL, r11u123canon
t07_nested_struct_dag16 and the sv-tests tnoc database (known, not this
pass's).  Nothing else moved.

## Slips

- `sed -i` (a no-op substitution) on the verifier's own case file V
  v09_rowsdef/dut.sv; the file was then written whole.
- The first version of § opCopyNamedDimsTgt737v made the copy law abstain;
  the neighbour scan showed it moved two r11u730 cells further from golden
  by content.  Replaced by the span fix before the gate (above).
- The gate section and the scan paragraph of this README were written after
  the gate; the law index was regenerated and checked again after them.

## Landing check (master, land-change 1a)

The verified patch on the head two landings later (passes 735 and
729 beneath it; one textual conflict, in src/law/LawState.h, both
sections kept). Four held-out cells of the master (`landing/u01` to
`u04`: typedef forms, member reads and hierarchical paths, pattern
values, wide cast values), the 24 cases of the first pair of every
law, and the sources of struct_param_indexed_member_read,
FuncStructVal and genscope_packed3d_indexed_partsel, in the default
mode and with `-elabuhdm`, control binary of the head against the
landing binary:

- Every run exits 0; every cell is legal for both tools in both
  modes. No cell is further from golden by the order-free distance
  (u01 12097 to 6249, u02 8883 to 7669, u03 12113 to 5077, u04
  unchanged at 3351 with ten constants taking golden's value).
- struct_param_indexed_member_read reads STRICT_EQUAL in the
  default mode. With `-elabuhdm` (not a mode of this row in the
  gate) it goes from CMP_FAIL to STRICT_NOTEQUAL `fullname`: the
  residue of the E and R cells, a qualified package struct the base
  shares. FuncStructVal moves by the eight values;
  genscope_packed3d_indexed_partsel keeps the control's bytes.
- Pair cells: 16 of 24 convert in the default mode, 5 are equal
  before and after; with `-elabuhdm` 9 convert, 7 go from CMP_FAIL
  to STRICT_NOTEQUAL `fullname` (the same residue), 4 are equal
  before and after.
- Keys above golden's and the control's count, all named above:
  the constants and operations of a kept pattern under an operation
  (golden 2, control 3, landing 4, where golden holds two more
  copies without a parent: 68 keys in u01, 19 in u03, 66 in the
  row), and in u02 the hierarchical path `S.m[1][f]` (golden 1,
  landing 3, 6 with `-elabuhdm`; the control held four under
  another name) and one typedef copy under the instance at golden's
  span, which the control held at the typedef's span.
- Keys below the control's count: typespec references under the
  typedef copies (u01: golden 12, control 12, landing 3 under
  `a_asc_t`). The control's twelve hung under nine copies at spans
  golden does not have; the landing binary writes three copies, all
  at golden's span, of golden's eight. Shared keys rise; the copies
  not yet written are the residue named above.
- The pass's own 140 cases (both directories, tests and tools) on
  the landing binary against the verifier's binary: 139 give the
  same bytes in both modes; the residue A/a09 reads STRICT_EQUAL in
  both modes on the landing binary (CMP_FAIL on the verifier's
  base: a pass landed in between removes its other difference).
  The held-out cells and the three rows give the verifier's bytes.

### The landing gate

`tests/sweep.sh` (all five stages) on the landing binary: exit 0,
regressions=0 on every stage. Movers, all predicted: uhdm2rtlil
struct_param_indexed_member_read converts in the default mode and
with the test's flags (CMP_NOTEQUAL to CMP_EQUAL, strict equal);
its downstream row goes from STATUS_DIFF to IDENTICAL; the probe
case r11u242repro F/f03 changes its first strict difference from
`value(52)` to `fullname(24)` and stays open; the 84 new probe
cases read EQUAL. No sv-tests row moves. Content scan against the
control sweep of the head: the converted row in both modes,
FuncStructVal in both modes (eight values, golden's), and six
open probe cases of passes 232 and 242 by a value (golden's);
nothing else.
