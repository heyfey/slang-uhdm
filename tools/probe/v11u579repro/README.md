# v11u579repro — verifier of pass 579 (four laws: a fold of a parameter read in an elaborated continuous assignment)

Verifier pass 579. Base 1fa41faed (the pushed head, passes 577 and 578 landed; slang v12.2,
Surelog and UHDM v1.92, uhdm2rtlil v0.71). The implementer worked on an older base without pass
577; its patch applies as it is. Direction everywhere: LHS / golden = Surelog v1.92, RHS = ours.

Verdicts:

| law | switch | verdict |
|---|---|---|
| § paramElemSelValueFold579 | `R11U579_ELEMSELVAL_OFF` | ACCEPT-WITH-FIX (predicate rewritten on golden pairs; 516's narrow truncation corrected) |
| § caMemberPartSelFold579 | `R11U579_MEMBERPS_OFF` | ACCEPT-WITH-FIX (member walk and Lhs sizing rewritten) |
| § caMemberBitSelFold579 | `R11U579_MEMBERBS_OFF` | ACCEPT-WITH-FIX (same walk; index direction, word size, location rewritten) |
| § caBitTableCallWordFold579 | `R11U579_BITCALLWORD_OFF` (+ `R11V579_CALLWORDNARROW_OFF`) | ACCEPT-WITH-FIX (truncation into a narrower logic Lhs) |

The verifier's changes are inside the implementer's switches (with `R11U579_<X>_OFF=1` each law
gives the base binary's bytes), except the BITCALLWORD truncation, which has its own verifier
switch `R11V579_CALLWORDNARROW_OFF` (set: the implementer's untruncated word).

## Method

The judge is golden. The held-out grid, 142 cells, is under `tests/probe/v11u579repro/cases`
(78 cells that judge STRICT_EQUAL or STRICT_NOTEQUAL on the verified binary, each with a `LAW`
file) and `tools/probe/v11u579repro/cases` (64 cells that stay NOT_EQUAL: the residues, kept as
evidence of where golden stands). The axes: E (the element select of a packed table: the value's
form, the declared type, element width, x/z, override and defparam, the Lhs), P (the part select
of a struct parameter's member: the value's form, nesting, the member's type, the bounds, the
Lhs), S (the bit select of a member: the same plus the member's range direction and base, word
size, location), C (the bit-table call word: the function's body, the table's ranges, override,
the Lhs).

Drivers (all take locations from arguments or the environment):

- `grid2.sh golden <work> <case>...` builds golden for each case (Surelog, `-parse -elabuhdm`);
  `grid2.sh judge <work> <case>...` with `BINS=name=<binary> ...` judges binaries against it.
- `fires.sh <work> <case>...` (with `SLANG_UHDM`): which law switch changes the case's bytes, and
  whether the elaborated continuous assignments' right sides then equal golden's (`carhs.py`
  extracts them from a dump).
- `coverage.py <fires file> <work>`: per law, the cells where golden writes a constant where the
  base binary keeps the read (golden folds), how many the law reproduces, and the cells where the
  law fires and the right side is not golden's.

## Breaks found (base right, implementer wrong) and the other wrong fires

On the held-out grid the implementer's binary fired with a right side that is not golden's in
these cells (four of them base-right, patched-wrong: e01, p05, p20, s01):

| cell | law | golden | implementer | fix |
|---|---|---|---|---|
| e01 72-bit element into a narrower Lhs | ELEMSELVAL (516's table) | 72 bits kept | truncated | adjustSize truncates only through a logic element typespec with a value of 64 bits or fewer |
| e03 `bit` Lhs | ELEMSELVAL | truncated (element typespec logic) | kept | same condition (on the element typespec, not on the Lhs) |
| p05 / s24 a cast-valued struct | MEMBERPS / BS | keeps the path | folded | the walk fails on a cast operation |
| p20 / s01 a member that is itself a pattern | MEMBERPS / BS | keeps the path | folded | a walk that ends on an operation fails |
| p01 wide value, p16 bit Lhs, p17 struct Lhs | MEMBERPS | untruncated | truncated | adjustSize: truncate only into a logic Lhs and a value of 64 bits or fewer |
| p02 / s11 octal value | MEMBERPS / BS | bits read through hexToBin (Surelog's quirk) | the value's bits | `toBin579` transcribes toBinary |
| e02 e47 65+ bit elements, e10 implicit type, e04 keyed, e05 replicated, e23 conditional, e41 e45 operations, e12 defparam, e14 x/z, b18 typedef element, b24 / e31 reference to another table | ELEMSELVAL | the pattern operand, 0, or keeps | the slang value | each a clause below |
| s03 a pattern actual of a child | MEMBERBS | located at the actual's element | unlocated | abstain (a gap) |
| c08 a narrower logic Lhs | BITCALLWORD | truncated, bare-bit decompile | the whole word | `R11V579_CALLWORDNARROW_OFF` |

After the fixes: 0 cells where a law fires and golden differs (table below; b22 fires correctly
on `u1` and leaves `u2`, a pattern override, as a gap).

## § paramElemSelValueFold579: clauses and golden evidence

Surelog (read, not the judge): the bit_select / var_select arms of reduceExpr
(UHDM templates/ExprEval.cpp:6728-6918, :7015-7110) reduce the param_assign's Rhs; a constant
goes to reducePackedElemSelect (:2728-2822, the declared typespec as fallback :6745-6749); an
assignment-pattern operation hands back the operand; a multiconcat goes to reduceBitSelect.

| clause | class | evidence (fold / other side) |
|---|---|---|
| table four-state | B | e52 (`logic`, folds) / e37 (`bit`, golden the pattern operand) |
| explicit data type | B | e52 / e10 (implicit `[3:0][7:0]`, golden the operand `8'h2E`) |
| element ≤ 64 bits | B | e46 (64, folds) / e47 (65, golden the operand) |
| no x/z in the value | B | e52 / e14 (golden the operand) |
| value a positional or `default:` pattern, literal, concat, `'1`, cast, parameter reference | B | e53 / e04 (keyed, golden UINT 0), e55 / e05 (replicated, golden keeps), e52 / e23 (conditional, golden the operand), e52 / e54 (call in a pattern), e52 / e41 `*`, e45 `<<` (golden 0) |
| not `'0` | B | e57 / e56 (`'1` folds, `'0` keeps the select of a three-range table), e18 / e61 (two ranges: golden writes the literal's one bit `1'b0`) |
| not a pattern overridden by a pattern actual | B | b13 (literal actual, folds) / b26 (pattern actual, golden the operand) |
| no defparam (value equals the initializer's) | B | b12 / e12 (golden reads the default) |
| no typedef'd element | A | b18: golden types the element by the typedef (gap) |
| no reference to another multi-range table | A | b24 / e31: golden types by that table (gap) |
| e44 `+` | A | golden folds right; the law abstains on operations (gap) |
| no call (`f()`) | A | b05: golden types the element by the function's local (gap) |
| module instance, elaborated view, plain Lhs | A | e11 interface, e20 select Lhs, e21 net declaration assignment, b11 generate scope: golden folds (gaps) |

## § caMemberPartSelFold579 / § caMemberBitSelFold579: clauses and golden evidence

Surelog: decodeHierPath (ExprEval.cpp:2824-2985) over the param_assign Rhs; hierarchicalSelector
(:2987-4109) walks tagged / positional / `default:` patterns and slices a struct-typed constant;
a cast returns null; a walk that ends on an operation gives no constant; the part select slices
toBinary's string; the bit select reaches reduceBitSelect; adjustSize (CompileHelper.cpp
:4449-4660) sizes to the Lhs.

| clause | class | evidence |
|---|---|---|
| walk ends on a constant (not a cast, not a nested pattern) | B | p06 / p05, s17 / s24 (a literal value folds, a cast value keeps); p28 / p20 (a member given by a literal folds, by a pattern keeps; s01 the bit-select side) |
| tagged, positional, `default:` patterns, a literal sliced | B (all fold) | s08 s16 p24 positional, p28 literal, s17 literal unlocated |
| reference or call reached by the walk: the evaluated value | B | s05 (located at the reference), s22 / m12 (call: unlocated) |
| bit index from the LSB when the last range descends, from the MSB when it ascends | B | s19 `[11:4]`, s27 / s20 ascending |
| truncation into a logic Lhs, value ≤ 64 bits | B | p16 bit Lhs / p01 wide / p17 struct Lhs (all kept) against the logic narrower Lhs (truncated) |
| octal digits through hexToBin | B | p02, s11 |
| a pattern actual of a child (bit select) | A | s03 (golden locates at the actual's element: gap) |
| word size 1 members only (no byte, no multi-dimensional) | A | s25, s26 (golden folds by another word size: gaps) |
| no x/z bit | A | s29, s30, p29 (gaps) |
| int Lhs, select Lhs, interface, generate scope, indexed part select | A | p30, s15, s12 / p15, m06, m04 (gaps) |
| concat or function value of the whole struct | A | p07, p22 (gaps) |

## § caBitTableCallWordFold579: clauses and golden evidence

| clause | class | evidence |
|---|---|---|
| last write a select write | B | b21 (folds) / b20 (whole write last: keeps) |
| `bit` table | B | b04 / b05 (logic: element typed by the function's local) |
| narrower logic Lhs truncated, bit Lhs kept | B | c08 / c09 |
| straight-line body | A | c01 branch, c19 loop: golden folds (gaps) |
| constant index write | A | c15 (gap) |
| two ranges, both descending to 0 | A | c14, c17, c18 (gaps) |
| not overridden | A | c16 (gap) |
| plain Lhs | A | c12 (gap) |

## Coverage (held-out grid / implementer's grid)

| law | golden folds | law reproduces | fires and golden differs |
|---|---|---|---|
| ELEMSELVAL | 49 / 19 | 29 / 8 | 0 / 0 (b22: `u1` right, `u2` a gap) |
| MEMBERPS | 27 / 11 | 23 / 11 | 0 / 0 |
| MEMBERBS | 28 / 7 | 20 / 5 | 0 / 0 |
| BITCALLWORD | 19 / 4 | 11 / 4 | 0 / 0 |

"Golden folds": golden's elaborated continuous assignments hold more top-level constants than the
base binary's (`coverage.py`), or the law fires and equals golden. Gaps (golden folds, the law
abstains), held-out grid: ELEMSELVAL e02 e04 e07 e08 e10 e11 e12 e14 e20 e21 e23 e31 e34 e37 e41
e44 e45 e47 e54 e61 (most are the other side of a boundary above, where golden writes the pattern
operand or 0 rather than the element); MEMBERPS p07 p15 p29 p30; MEMBERBS s03 s12 s15 s18 s25 s26
s29 s30; BITCALLWORD c01 c12 c14 c15 c16 c17 c18 c19. Implementer's grid: b05 b11 b14 b18 b19
b22 (u2) b24 b25 b26 b28 b29, m04 m06.

Attack grid (base binary / verified binary; right = uhdm-cmp equal): held-out 142 cells: wrong
to right 68, right to right 10, wrong to wrong 64, right to wrong 0. Implementer's 49 cells
(tests/probe/r11u579repro and tools/probe/r11u579repro): wrong to right 26, right to right 6,
wrong to wrong 17, right to wrong 0. The implementer's 32 probe cases judge 31 STRICT_EQUAL and
b07 STRICT_NOTEQUAL on the verified binary, as reported.

A regression of the verifier's own rewrite, caught on the implementer's grid: m12 (a struct
parameter given by a package function's call) stopped folding, because at emitContAssigns time
our elaborated param_assign holds a `struct_var` for the call's result. The walk now treats a
`struct_var` Rhs as opaque when the parameter's initializer is a call and takes the member's
bits from slang's value (m12 back to STRICT_EQUAL; p22 and s22 now fold to golden's right side
and stay NOT_EQUAL on an earlier difference, the evalFunc stamp `UINT:3000` in the function).

The on/off scan showed the `'0` boundary: a first verified binary fired on the older probe cases
r11u254repro q02_ca_levels and p08_idx (`parameter logic [1:0][3:0][7:0] R3 = '0` in a package,
read `cp::R3[W-1][0]`), where golden keeps the var_select (the base binary folds there too, by
another law, and the cases stay STRICT_NOTEQUAL on that object). Cells e56 to e64 separate it:
the value `'0` is the boundary, not the package, the third range or the parameter index (e57,
e60, e62, e64 fold). The law no longer fires on q02 / p08 (base bytes); it fires on
v11u254repro vp10_macro_idx (`R3 = '1`), which goes NOT_EQUAL to EQUAL.

## Switch-off identity, interaction with pass 577, on/off scan, gate

Switch-off identity (`tools/probe/r11u579repro/switchoff.sh`, extended with the verifier's
switch and a run with the four law switches set together; the implementer's 49 cells and the
verifier's 142): `R11U579_OFF=1` gives the base binary's bytes on 191 of 191; the four law
switches together give them on 191 of 191; every law switch that moves a case alone gives the
base bytes (ELEMSELVAL 38 cases, MEMBERPS 34, MEMBERBS 25, BITCALLWORD 14; 79 move under none).
`R11V579_CALLWORDNARROW_OFF` moves c08 only, to the implementer's untruncated word (not the base:
BITCALLWORD still fires). The moved rows: see the on/off scan.

Interaction with pass 577 (§ elabCaSysCallRhsKeepsDef577 and the five other laws of that pass):
579 changes no byte of the 113 cases of tests/probe/r11u577repro and v11u577repro (`R11U579_OFF=1`
against the verified binary); `R11U577_OFF=1` changes no byte of the 191 cells of this pass, and
579 fires on the same 112 cells with 577 on or off.

On/off scan (`tools/probe/r11u579repro/onoff.py`, extended to mark a switch that alone gives the
switched-off bytes `=off`; the verified binary, both corpora in both modes and every probe case):
rows=43611 same=43507 DIFF=104 OFFDIFF=0 TIMEOUT=0. The 104: the four target tests in both modes
(8: DefaultPatternPackedWords ELEMSELVAL, GenIfStructParamPartSelect MEMBERPS,
packed_param_array_elem_if_arm BITCALLWORD, each `=off`; param_struct_field_partsel MEMBERPS and
MEMBERBS together), 26 cases of r11u579repro, 68 of v11u579repro, and two older probe cases:
r11u121repro/grid/s/s08_imp_ps (MEMBERPS; its continuous assignment now equals golden's, the case
stays NOT_EQUAL on an earlier object, as the implementer found) and v11u254repro/cases/P/
vp10_macro_idx (ELEMSELVAL, NOT_EQUAL to EQUAL). The implementer's 35, recounted: 26 of its 32
cases (six do not fire: residue or boundary cells), 8 rows, s08: 26 + 8 + 1 = 35.

Full gate (`tests/sweep.sh`, all five stages, the verified binary frozen; exit 0):

    probe       regressions=0 conversions=1 changes=0 only-fresh=110 only-committed=0
                CONVERSION v11u254repro/cases/P/vp10_macro_idx NOT_EQUAL -> EQUAL
    surelog     regressions=0 conversions=4 changes=0 only-fresh=0 only-committed=0
                CONVERSION DefaultPatternPackedWords default, testflags CMP_NOTEQUAL -> CMP_EQUAL
                CONVERSION GenIfStructParamPartSelect default, testflags CMP_NOTEQUAL -> CMP_EQUAL
    uhdm2rtlil  regressions=0 conversions=4 changes=0 only-fresh=0 only-committed=0
                CONVERSION packed_param_array_elem_if_arm default, testflags CMP_NOTEQUAL -> CMP_EQUAL
                CONVERSION param_struct_field_partsel default, testflags CMP_NOTEQUAL -> CMP_EQUAL
    downstream  regressions=0
    svtests     regressions=0 conversions=0 changes=0

only-fresh 110 = the implementer's 32 cases (31 EQUAL, b07 STRICT_NOTEQUAL) and the verifier's
78 (76 EQUAL, 2 STRICT_NOTEQUAL). The movers are the implementer's eight rows and vp10. Two
TIMEOUT rows, both recorded TIMEOUT in the baselines (Surelog testflags `Google`, a Surelog
timeout; sv-tests `uvm_tb_build_ss_tb`, both tools), were rerun alone on the verified binary: each TIMEOUT again (sv-tests 360.1 s on both tools), as recorded.

## Not proven

- The "golden folds" count is a count of top-level constants in the elaborated continuous
  assignments' right sides; a cell where golden folds to a different form (the pattern operand)
  counts as a fold the law does not reproduce.
- The member walk reads OUR elaborated param_assign; where our parameter value differs from
  Surelog's (s03, a pattern actual) the law abstains rather than reproduce.
- The gaps above are measured (golden folds) but not implemented.

## A second, independent verification and the pairs rerun at landing

The implementer's patch was also given to a second verifier that had the
standard brief and skills only, none of the points this verification was
told to attack. It reached the same verdict (every law kept, each with
fixes) and found on its own the replicated pattern, the member set by a
pattern, the octal setter, the truncation by the left side's type, and a
table whose only write is the select write. Its 115 cases were run on this
verification's binary at landing: none is right on the base and wrong
here; 82 pass the structural comparison (77 on the second verifier's own
binary); 33 are not equal on both.

Kept from it under `cases/second/`:
- `h17_init_then_sel` against `h22_whole_last`: the minimal pair for "the
  last write to the returned local is a select write" of
  § caBitTableCallWordFold579 (one added line, a whole write after the
  select write: golden folds the first and keeps the select in the
  second). The pair `b21` against `b20` given above for that clause varies
  the ports and the writes together.
- `h14_no_init_decl`: the select write is the local's only write; golden
  keeps the select; equal on both binaries.
- `g21b_struct_member_literal`: a gap. A bit select of a member whose
  struct value is given with a literal for that member: golden folds; not
  equal on the base and here.

The master reran at landing one pair per clause for six clauses: `e52`
against `e37`, `e46` against `e47`, `p06` against `p05`, `c08` against
`c09` differ in the one property and read as stated; `s19` against `s20`
changes the member's range and, with it, the index read.
