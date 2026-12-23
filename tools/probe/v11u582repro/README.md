# v11u582repro: adversarial verification of pass 582 (§ elabWholeRealParamInt582, § ovRealParamValue582, § caWholeRealParamCopy582)

Base 8c8d04f3e (the pushed branch head; its source is the implementer's base
source). Matrix slang v12.2, Surelog / UHDM v1.92. Direction in every diff:
LHS / `-` / golden = Surelog v1.92; RHS / `+` = ours. Verifier of pass 582;
the implementer's README is tools/probe/r11u582repro/README.md.

## Verdict

| law | verdict |
|---|---|
| § elabWholeRealParamInt582 (`R11U582_WHOLEREAL_OFF`) | ACCEPT |
| § ovRealParamValue582 (`R11U582_OVREAL_OFF`) | ACCEPT |
| § caWholeRealParamCopy582 (`R11U582_CAWHOLEREAL_OFF`) | ACCEPT-WITH-FIX (`R11V582_FLOATLHS_OFF`) |

No cell of the held-out grid goes from right to wrong. The fix is for a
wrong-to-wrong cell that the pass made worse: § elabWholeRealParamInt582
turns the parameter's elaborated Rhs into UINT, and with that Rhs a read
at a whole-name `real`, `shortreal` or `realtime` Lhs matched no arm. The
elaborated cont_assign then fell back to the definition's whole object (no
Rhs and no Lhs of its own, strict `type` divergence at the cont_assign),
where pristine had written a wrong REAL value.

## 1. Reproduction

- The patch applies to 8c8d04f3e (`git apply -3`); the build printed `Built target slang_uhdm`.
- The implementer's 55 cases (tests/probe/r11u582repro and the residues
  under tools/probe/r11u582repro), pristine against the implementer's binary:
  30 NOT_EQUAL to EQUAL, 4 EQUAL to EQUAL (w02 w26 w30 o06), 21 NOT_EQUAL to
  NOT_EQUAL. This matches the implementer's README.
- The `diff` of every pair the implementer gives shows one property and
  nothing else: w01/w02, w03/w30, w07/w26, w34/w35, w07/w29, w38/w39,
  o01/o02, o05/o06, o02/o03, o02/o04, o08/o07, w01/w36, w37/w44, w01/w08.
  Golden was rerun on both cells of each pair. Some clauses cite single
  cases and no pair ("width: w24", "override road: o02 o03 o04 o09 w13",
  "real-typed: w08"). Those clauses are measured by the pairs in §3 instead.

## 2. Break and fix

| cell (tests/probe/v11u582repro/cases/...) | pristine | implementer | verified |
|---|---|---|---|
| FL/fl_real_3p0, FL/fl_real_1p0e10 (`real a; assign a = P;`) | NE | NE: cont_assign collapsed | EQ |
| FL/fl_shortreal_3p0, FL/fl_shortreal_1p0e10, FL/f56, FL/f58 | NE | SNE: collapsed | EQ |
| FL/fl_realtime_3p0, FL/fl_realtime_1p0e10 | NE | SNE: collapsed | EQ |
| FL/f51 (untyped `P = 3.0`), FL/f52 (`real P = 3`), FL/f53 (two reads), FL/f54 (`output real` port) | NE | NE | EQ |
| FLOV/x_ov_whole_real_lhs, FLOV/x_ov_whole_shortreal_lhs, FLOV/o46_ov_realtime_lhs | NE / SNE | NE / SNE | EQ |

What golden does at a whole-name floating Lhs is measured on the minimal pairs below.
FL/fl_real_3p0 vs FL/fl_logic32_3p0 (`real a` / `logic [31:0] a`): both
cells copy, UINT:3 size 32 with a ref to a clone of the real_typespec. The
copy is not specific to integral Lhs.
FL/fl_real_3p0 vs FL/fl_shortreal_3p0, and FL/fl_real_3p0 vs
FL/fl_realtime_3p0: `real` copies. `shortreal` and `realtime` install the
parameter's own constant, re-parented at the cont_assign, with no copy.
FL/fl_real_1p0e10 shows the masked value 1410065408 at size 32 for the
`real` copy.
FL/fl_real_3p0 vs FL/fl_real_2p5: with a fractional value the law stays out
(§ realParamReuseKeepsSize572 shares the REAL constant).

Fix (src/ModuleEmit.cpp, under § caWholeRealParamCopy582):
- The gate's Lhs clause `lf.type->isIntegral()` becomes `isIntegral() ||
  FloatingType` (the floating arm behind `lawFixOn(582, "R11V582_FLOATLHS_OFF")`).
- A `shortreal` or `realtime` Lhs takes the parameter's own constant: `rhs`
  is that constant and its parent is the cont_assign.
- A `real` Lhs takes the copy at size 32.

`R11V582_FLOATLHS_OFF`, `R11V582_OFF` and `R11U582_OFF` each drop the fix.

## 3. Clause tables, as the predicate reads in the code

Classes: B = a boundary golden shows on a minimal pair; A = an abstention
(golden does the same just outside the clause; residue kept); N = not
measured; W = wider than golden. Paths: T = tests/probe/r11u582repro/cases,
V = tests/probe/v11u582repro/cases, RV = tools/probe/v11u582repro/cases/RS,
RI = tools/probe/r11u582repro/cases.

§ elabWholeRealParamInt582 (ParamEmit, after the elaborated Rhs emit)

| clause | class | evidence |
|---|---|---|
| `topView` | B | every cell: the definition listing keeps the literal (golden REAL, decompile as written), the elaborated one converts |
| `!inPackage` | B | T/WR/w38_pkg_unread_module vs RI/WR/w39_pkg_unread_package (golden UINT:2 size 32 / REAL decompile "2.0" size 32) |
| `!isImported` | A | the import copy: golden UINT:3 in the importing module (RV/b27_pkg_import, RI/WR/w27); ours REAL. A gap, another producer |
| Rhs is a `vpiRealConst` constant | A | golden also converts an operation or a reference: `-2.0` INT:-2 (RV/a14_lit_neg, RV/b09_int_neg), `-0.0` UINT:0 (RV/a15_lit_negzero), `P = A` (RV/b22_param_from_param). Ours emits an operation or a ref_obj there |
| value from slang's real (`isReal` / `isShortReal`), else the RealLiteral initializer | B | T/WR/w07_int_whole vs T/WR/w26_int_frac (`int R = 2.0` / `2.5`); held out: V/WR/b05_logic_s8, b06_bit4, b14_longint_big |
| `bits582 > 0` (floating or integral type) | B for each kind it accepts | T/WR/w34 vs RI/WR/w35 (real / realtime: 32 masked / 64); w07 vs w29 (int / byte). No legal type outside these two kinds takes a real literal as a constant (a packed struct is integral) |
| whole: `trunc(d) == d` | B | T/WR/w01 vs T/WR/w02; held out: the whole forms V/WR/a02 `20e-1`, a03 `2_0.0`, a04 `0.0`, a07 `1e19`, a08 2^32, a11 2^63, a20 `1.5e3` (all EQ); V/WR/a19_frac (2.25: golden REAL) |
| range `> -9.2e18 && < 1.8e19` | A | RV/a12_lit_2p64 (2^64: golden UINT:0 size 32), RI/WR/w42 |
| negative becomes INT | not reachable on this road | a negative literal is an operation here (A above). Measured on the override road |

§ ovRealParamValue582 (ParamEmit, override arm)

| clause | class | evidence |
|---|---|---|
| fraction: REAL:%f size 64 | B | T/OR/o01 vs T/OR/o02; held out: V/OV/o12_pos_frac (by position), o25_ov_neg_frac, o44_ov_frac_sel_lhs; V/FLOV pairs |
| negative whole: INT | B | T/OR/o02 vs T/OR/o03; held out: V/FLOV/f50 (real Lhs), f55 (realtime Lhs), V/OV/x_ov_neg_lhs8_signed |
| non-negative whole: UINT masked to Bits | B | T/OR/o02 vs T/OR/o04; T/OR/o08 vs RI/OR/o07 (real / realtime) |
| `bits582 > 0` | as above | |
| out of range keeps the old arm's bytes | A | RV/o40_ov_1e20: golden UINT:0 decompile "0"; ours keeps the old arm's decompile `-9223372036854775808` |
| the arm itself (an override value the old arm read as real) | B | held out: by position (o11), defparam (o13), two levels (o15), a parent's parameter (o16), an expression (o17), integer override of a real parameter (o20), generate loop (o21), instance array (o22), untyped (o42), two instances, one overridden (x_two_inst_mixed): all EQ |

§ caWholeRealParamCopy582 (ModuleEmit, emitContAssigns)

| clause | class | evidence |
|---|---|---|
| `topView` | B | the definition cont_assign keeps the ref_obj in every cell |
| Rhs is a parameter name | B | T/WR/w21 (`R + 1`, A: golden folds, residue); V/WR/r16w_cast (`int'(P)`) is EQ through other arms |
| Lhs is a whole name (`NamedValue`) | B | T/WR/w01 vs T/WR/w36 (`o` / `o[7:0]`). A: a concatenation or member Lhs, where golden shares the parameter's object (RV/r06w_concat_lhs, RV/r08w_struct_lhs). Pre-existing for every UINT parameter: RV/i_concat and RV/i_struct (`int P = 3`) are STRICT_NOTEQUAL on pristine in the same way |
| Lhs integral, or (fix) floating | B | V/FL/fl_logic32_3p0 vs V/FL/fl_real_3p0 (both copy); real / shortreal / realtime pairs in §2. The implementer's integral-only clause was narrower than golden; the fix extends it |
| `ovParamRhs == &sym \|\| (!ovParamRhs && !typedParamRhs && !noDefOvRhs)` | B / A | override road, held out: V/OV/o11, o13, o15, o16, o17, o21, o22, o42. `!typedParamRhs` never holds for a real parameter (slang's value is real), so the clause does not narrow anything. `!noDefOvRhs` is A: RI/OR/o10 |
| elaborated Rhs is UINT / INT | B | T/WR/w01 vs T/WR/w02 (whole / fraction: copy / REAL shared under § realParamReuseKeepsSize572); V/FL/fl_real_3p0 vs V/FL/fl_real_2p5 |
| parameter real-typed (`FloatingType`) | B | an `int` parameter takes the typed-parameter arm (the same copy). The clause decides which arm writes the copy, not what golden writes |
| an interface's cont_assign | A | RV/b25_interface, RI/WR/w17 (pre-existing; an `int` parameter shows the same) |

## 4. Held-out grid

Drawn from the construct's axes before reading the implementer's cases:
- the written form of the literal (20 forms);
- the declared type (real, shortreal, realtime, time, integer, int, longint, logic signed, bit, untyped, typedef, type parameter);
- parameter or localparam, header or body, `$unit`, class, program, interface, generate, package, import;
- override (position, name, defparam, two levels, a parent's parameter, an expression, untyped, integer, generate loop, instance array, negative, out of range);
- 19 read sites, each whole and fractional;
- net declaration assignments (typed and untyped, whole, fractional and big);
- floating Lhs kinds.

157 cells. Where they are:
- the cells EQUAL on the verified binary that this README cites are in tests/probe/v11u582repro/cases (57);
- the residues cited above are in RS (29);
- the rest are in tools/probe/v11u582repro/cases/GRID (71);
- the generator of the first 109 is `mk_grid.py`.

`grid.sh <out> <case> P=<pristine> I=<implementer> F=<verified>` runs one cell
through Surelog and each binary, and judges it by uhdm-cmp and uhdm-strictcmp.
`ident.sh` is the switch-off identity of one cell.

| pristine > verified | cells |
|---|---|
| wrong > right | 73 (implementer's binary: 56) |
| right > right | 24 (bytes unchanged in all 24) |
| wrong > wrong | 60 |
| right > wrong | 0 |

Coverage on the held-out grid:
- § elabWholeRealParamInt582 and § ovRealParamValue582, at the elaborated
  param_assign Rhs. Golden writes the integer and pristine wrote REAL at 80
  cell positions; the laws reproduce 77. The misses are a12 (2^64, out of
  range), b27 (import copy) and o41 (an untyped real parameter overridden by
  an integer: the typespec kind, not this law). Six more cells where golden
  writes the integer and we emit an operation or a reference: a14, a15, b09,
  r19w, b22, b26.
- § caWholeRealParamCopy582 fires in 63 cells, 51 EQ. In the other 12 the
  copy's fields equal golden's and the divergence is pre-existing: the
  shortreal / realtime typespec kind (b30 b31 f57 o23 x_int_lhs_from_realtime
  x_realtime_to_real_lhs), the typedef alias (b16), the type-parameter
  typespec span (b17 o30), the literal span inside parentheses (a13), the
  untyped override's int_typespec (o18), the old arm's decompile out of
  range (o40).
- Cells where a law acts and golden does not: 0 for each law.
- Cells where golden copies or shares and the law stays out: concatenation
  and member Lhs (r06w r08w o43), net declaration (n_*, r01w), interface
  (b25), generate scope (r14w).

## 5. Where this pass meets § realParamReuseKeepsSize572 and § ndaRealConstKeepsSize585

- A cont_assign read of a fractional real parameter is decided by
  § realParamReuseKeepsSize572: the REAL constant is shared and keeps size
  64 (V/WR/r09f, a19_frac, r07f; T/WR/w02).
- A whole value is decided by § caWholeRealParamCopy582: after
  § elabWholeRealParamInt582 the Rhs is UINT, which the 572 arm never sees
  (its R11V572_REALWHOLE_OFF abstention is no longer reached for these reads).
- With the three switches set (and with R11U582_OFF) the 572 bytes come back byte for byte (§7).
- Net declaration assignment, golden (RV/n_*, RV/r01w_nda, r01f_nda):

| cell | golden param_assign Rhs | golden constant at `wire [7:0] n = P;` | ours, verified binary |
|---|---|---|---|
| `real P = 3.0` | UINT:3 size 32 | UINT:3 size 8 at the reference's span, ref to a real_typespec clone | UINT:3 size 32, the parameter's object, no typespec clone |
| `P = 3.0` (untyped) | UINT:3 size 32 | UINT:3 size 8, ref to a location-less real_typespec | the same as typed |
| `real P = 1.0e10` | UINT:1410065408 size 32 | UINT:0 size 8 (masked to 8 bits) | UINT:1410065408 size 32 |
| `real P = 3.5`, untyped `3.5` | REAL:3.500000 size 64 | REAL:3.500000 size 64 | REAL size 8 (pristine too) |
| `wire [63:0] n = P` (`3.0`) | UINT:3 size 32 | UINT:3 size 64 | size 32 |
| override `#(.R(3.0))` / `#(.R(3.5))` | as above | size 8 / size 64 | size 32 / size 8 |

  A law of the shape "a REAL constant at a net declaration keeps size 64, a
  whole-valued parameter abstains" matches golden on the fractional cells
  (n_real_3p5, n_untyped_3p5, r01f_nda, n_ov_real_frac). It touches no
  whole cell of this pass: after this pass those constants are UINT, not
  REAL. The whole cells are a residue of neither pass. Golden copies there,
  masked and sized to the net, with the cloned real_typespec: the same rule
  as § caWholeRealParamCopy582 at a cont_assign, not reached on our net
  declaration road. The two landings commute on the cells measured here.

## 6. sv-tests

The sv-tests stage (2346 rows) was run three times under the machine lock:
- the verified binary with `R11U582_TRACE=<dir>`;
- the verified binary with `R11U582_OFF=1`;
- the pristine binary.

Results:
- The trace directory stayed empty: none of the three laws fires on any sv-tests row.
- The three verdict csvs are byte-identical: EQUAL=1939, DIFFERENT=5,
  TIMEOUT=1 as in the baseline, regressions=0 conversions=0 changes=0.
- The sources explain it. In the pinned checkout, typed real parameters
  (`parameter|localparam real|shortreal|realtime`): 0 files. An untyped
  parameter initialised with a real literal: 2 files, both fractional
  (4.76, 1.55), where law 1 abstains, law 3 needs an integer Rhs, and there
  is no override.
- Real parameters are common in the Surelog and uhdm2rtlil suites, not in
  this sv-tests checkout. A firing there is ruled out by the trace, which
  logs every firing of each law, not by sampling.

## 7. Switch-off identity

There are 211 cells: the held-out grid and the implementer's cases and residues. For each cell the bytes were compared four ways:
- verified binary with R11U582_OFF = pristine: 211 of 211;
- verified binary with all four switches set = pristine: 211 of 211;
- verified binary with R11V582_FLOATLHS_OFF = the implementer's binary: 211 of 211;
- verified binary with R11V582_OFF = the implementer's binary: 211 of 211.

## 8. Residues (first differing object), ranked by reach

1. A concatenation or member Lhs reading a UINT parameter. Golden shares the
   parameter's object; ours shares the definition's cont_assign whole. This
   is pre-existing for every integer parameter (RV/i_concat, RV/i_struct).
   The pass moves whole real parameters into the same gap (RV/r06w, r08w,
   o43).
2. The net declaration assignment of a whole real parameter (§5).
3. Real negation and real expressions (a14 a15 b09 r19w), `P = A` (b22),
   generate scope (b26 r14w), import copy (b27), interface (b25): as the
   implementer listed.
4. A port connection (RV/r10w_portconn). Golden high_conn UINT:3 size 64;
   ours UINT:3 size 32 (pristine REAL:3.000000 size 64).
5. An operand (RV/r04w_operand `P + 1`): golden UINT:4, ours REAL:4.0.
6. defparam with a fractional value (RV/o14): golden REAL:4.75 at the
   param_assign; ours the default's 1.5, pristine too.
7. Out of range (a12 at 2^64, o40): golden UINT:0.
8. The shortreal / realtime typespec kind (x_realtime_to_real_lhs, f57).

## 9. Not proven

- Whether the adjustSize clone set (real copies; shortreal and realtime
  share) holds for an INT value at a `real` Lhs from a non-override road.
  No such cell exists: a negative default is an operation.
- An override out of range: the decompile is the old arm's.
- No independent verifier ran on the verifier's fix.

## Pairs rerun at landing

The master reran five pairs on golden with the base binary and the
verified one (`diff` of the two sources, then both cells through
`scripts/converge.sh`). Each pair differs in one line and in the one
property named; golden reads as the tables say.

| law, clause | pair | `diff` of the sources | golden | verified binary |
|---|---|---|---|---|
| § elabWholeRealParamInt582, the value is whole | `WR/w01_real_whole` against `WR/w02_real_frac` (r11u582repro) | `2.0` against `2.5` | `UINT:2` size 32 twice (the elaborated Rhs and the copy at the assign) against `REAL:2.500000` everywhere | both dumps match golden; w01 was not equal before, w02 was and keeps its bytes |
| § ovRealParamValue582, a fraction stays REAL | `OR/o01_ov_frac` against `OR/o02_ov_whole` (r11u582repro) | `.R(2.5)` against `.R(2.0)` | `REAL:2.500000` against `UINT:2` size 32 twice | both dumps match golden; neither was equal before |
| § caWholeRealParamCopy582, the Lhs is a whole name | `WR/w01_real_whole` against `WR/w36_sel_lhs` (r11u582repro) | `assign o = R;` against `assign o[7:0] = R;` | two `UINT:2` (a copy at the assign) against one (no copy) | w01 matches golden; w36 uhdm-cmp equal, was not |
| the same law, the Lhs is integral or floating (the verifier's fix) | `FL/fl_real_3p0` against `FL/fl_logic32_3p0` | `real a;` against `logic [31:0] a;` | `UINT:3` size 32 twice in both: golden copies at a `real` Lhs as at an integral one | both dumps match golden; neither was equal before |
| the same law, the Rhs is an integer | `FL/fl_real_3p0` against `FL/fl_real_2p5` | `3.0` against `2.5` | `UINT:3` twice against `REAL:2.500000` everywhere | both dumps match golden; fl_real_2p5 was equal and keeps its bytes |
