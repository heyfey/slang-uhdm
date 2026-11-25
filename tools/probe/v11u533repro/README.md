# v11u533 — verifier of pass 533 (r11u533)

Base: **3487ab117** (v1.88 matrix, passes 494 to 532 and 534 landed). The implementer measured on d56b7638f;
the patch was re-applied 3-way at 797f3109f (one LawState.h conflict next to pass 534's record, both kept) and
again at 3487ab117 (clean). The attack grid and the switch-off check were run at both bases with identical
verdicts; the gate is at 3487ab117. Direction: LHS = golden = Surelog v1.88, RHS = ours. Binaries: pristine
3487ab117 (md5 3bcde0b7), final (md5 b4c2fe6f).

## Verdict: ACCEPT-WITH-FIX

Three verifier fixes, all inside the implementer's laws:

| fix | law | what broke (pristine field right, patched wrong) | change |
|---|---|---|---|
| R11V533_SIZEDARM_OFF | § ternArmEncKeeps533 | a SIZED literal arm (`4'd7`, `64'd5`, `4'd3`): the patch read it as the arm's own UINT; golden keeps INT / constType 7 at the folded call (TEA b4_sized, li_lit, hex_sized c1, TEB mixsz, mixsz2, sz_clog) | a sized IntegerLiteral arm classifies as not-an-arm (v1.87 Int); only an unsized literal or a call arm reads its own encoding |
| R11V533_UNSZOCT_OFF | § caUnsizedParamReuseResize533 | an OCTAL parameter value (`localparam R = 'o17`, `'o7777777777777`, `'o777`) read by a cont_assign: golden does not resize the shared constant; it rewrites the param_assign Rhs to UINT size -1 and gives the cont_assign a fresh UINT at the Lhs width. The patch set the shared OCT constant's size to the Lhs width (pristine had -1, the golden's size): dump diff 8 -> 16 lines on 16 cells | the octal arm abstains (residue below) |
| R11V533_REUSEUNTYPED_OFF | § caUnsizedParamReuseResize533 | full probe stage: tests/probe v11u301repro VS vs01_unsized_based (`assign v[3:0] = Z`, Z = 'hF: golden keeps 32, the patch resized to the whole net's 8) and v11u491repro VA va19 (`bit [3:0] A` overridden by `'b11111`: the typed parameter's form) went EQUAL -> NOT_EQUAL, both through this law (each switch alone: only R11U533_UNSZPARAMREUSE_OFF restores them) | the law fires only for an UNTYPED parameter (implicit type, no packed dimensions) read whole by a non-select Lhs, the scope its README states; both cases EQUAL again |

Golden per-call rule seen on the way (not implementable per function, residue): the folded value of a ternary
call takes the encoding of the arm the CALL selects — unsized literal or call arm UINT, sized literal arm INT
(TEB mixsz `(v > 3) ? 7 : 4'd2`: f(5) UINT:7, f(1) INT:2). With both fixes, arms of different classes keep the
v1.87 Int, as the implementer's te03 abstention.

No case of the attack grid went from EQUAL (pristine) to not EQUAL; the first two breaks were field-level inside
cases NOT_EQUAL on both binaries, the third two gate rows of the full probe stage (the implementer ran 639 of
35 000 probe cases).

## Reproduction (d56b7638f, implementer's binary rebuilt from the patch)

Implementer's grid (tests/probe/r11u533repro 15 cases + tools/probe/r11u533repro 3 residues): 15 EQUAL (strict
equal), te03, tz04, ub03 NOT_EQUAL, as claimed; pristine 5 EQUAL (te05, tz02, up01, up03, up04), as claimed.
At 797f3109f with the final binary: the same 15 / 3.

## Attack grid (333 cells, tools/probe/v11u533repro/attack_grid.csv; pristine vs final at 3487ab117)

| grid | axis | cells | pristine EQUAL | final EQUAL | final STRICT_NOTEQUAL | converted |
|---|---|---|---|---|---|---|
| UB | `'b` x/z at every position (`'b1z 'b1x 'bx1 'b11z 'b001z 'b1_z 'b1? 'bz 'b10x1 'b0x`), signed `'sb..`, net declarations, `'h/'o/'d` x/z, at Lhs widths 1, 31, 32, 33, 64, 65; ports, comparisons, generate, types, instances | 28 | 7 | 15 | 0 | 8 |
| UBB | one literal per case (`'b1z 'b10z 'b01x 'sb1z 'sb10z 'b1x0`) onto int, integer, logic, signed logic [39:0], wire, bit [32:0]; ==, ===, \|, ternary, concat | 39 | 2 | 34 | 0 | 32 |
| UP | unsized parameters `'h 'o 'b 'd 'sh` at widths 1-65, two reads of one parameter at different widths, net decl, compare, instance override, generate, package, port parameters, signed / int Lhs | 13 | 0 | 3 | 0 | 3 |
| UPA | one parameter per case, 8 values x 8 widths (1, 8, 31, 32, 33, 40, 64, 65) | 64 | 0 | 40 | 0 | 40 |
| UPB | `'h80000000 'h1x 'b1z 'b10z 'hz 'b0 'h0` x 6 Lhs types | 42 | 6 | 30 | 0 | 24 |
| TZ | `'0` parameters in patterns: widths, bit / signed / int / plain-0, instances with overrides, cont_assign pattern, nested, generate, port list, multi-dim, 'x / 'z / '1 | 9 | 0 | 2 | 0 | 2 |
| TE | ternary returns: return types (int, integer, logic, bit, signed, enum, struct, typedef, shortint, byte, longint), mixed arms, nested, conditions with selects / calls / parameters / concats, uses in ranges / generate / loops / cont_assign / always, locals, package, instances | 14 | 0 | 1 | 0 | 1 |
| TEA | one function per case (34 shapes x each selected arm + all) | 104 | 10 | 47 | 4 | 37 (+4 to STRICT_NOTEQUAL) |
| TEB | unsized hex arms, sized / unsized mixes, `$clog2` vs sized, call-call, negative, 'x arm, generate condition, ranges, parameter of parameter, cont_assign | 20 | 2 | 5 | 3 | 3 (+3) |
| total | | 333 | 27 | 177 | 7 | 150 (+7) |

Every pristine-EQUAL cell stays EQUAL (27 of 27). The 177 final-EQUAL cells are moved to
tests/probe/v11u533repro/cases/<grid>/ with a LAW file; the 156 others stay in tools/probe/v11u533repro/cases.
Of the 149 cells NOT_EQUAL on both binaries, 23 carry a golden-differing line the pristine did not: all in
objects the pristine already had wrong (dangling int_typespec order, TEA c_range / c_sel / unszhex folded calls
the golden leaves as func_call, UPB `'b0` size 1 vs ours 32 -> 40) — no field the pristine had right.

## Residues (first differing object, golden first)

- octal unsized parameter read by a cont_assign (UPA v2 v7, UP p_w*, signedlhs): param_assign Rhs UINT:<v> size -1
  plus a fresh cont_assign UINT at the Lhs width; ours the shared OCT constant (size -1, the pristine form).
- per-call ternary arm encoding (TEB mixsz / mixsz2 / sz_clog, implementer's te03): the selected arm decides.
- ternary calls the golden leaves unfolded (TEA hex_sized c0, st_sized c0, w12_sized c0, c_range, TEB unszhex,
  l8_unszhex): golden func_call, ours a constant (pristine too).
- TEA c_sel c1 `(v[0]) ? 1 : 2` with v = 2: golden folds to 1 (ours 2, pristine 2).
- signed `'sh7f` parameter (UPA v6), `'sb1z` / `'sb10z` on net declarations and integer (UB n_w*, s_w*, UBB
  sb1z_int, sb1z_integer, sb10z_integer): int_typespec order and vpiSigned on dangling typespecs.
- TZ `'0` members inside a cont_assign pattern, nested patterns, generate scope, multi-dim and 'x / 'z (z04-z09).

## Switch-off identity (md5 of uhdm-dump, final binary at 3487ab117; the same counts at 797f3109f)

| set | cells | R11U533_OFF=1 vs pristine 3487ab117 |
|---|---|---|
| implementer's grid + attack grid + 20 random probe cases (seed 5331) | 371 | 0 differ |
| 20 random uhdm2rtlil rows, both modes (same work directory, old output deleted) | 36 databases | 0 differ |

Each switch alone vs pristine on its own grid's cells: UNSZBINXZ 72 / 0 differ, UNSZPARAMREUSE 123 / 0, PATZEROBIN
13 / 0, TERNARMENC 143 / 0; on the other cells each equals the final binary except UNSZBINXZ on UPB b10z (6
cells), where § caUnsizedParamReuseResize533 reads `'b10z`'s value through § unszBinXzPrefixMask533's
unszLitHasValue529 arm (both laws' cases, LAW files name both). R11V533_OFF=1 moves 47 of the 371 cells (the two
fixes' cells).

## Gate (final binary at 3487ab117 against the control rows of 3487ab117)

| stage | rows | moved away | moved toward | detail |
|---|---|---|---|---|
| probe (full, tests/probe) | 35 328 | 0 | — | control 35 136 rows unchanged; new 192 = r11u533repro 15 EQUAL + v11u533repro 177 EQUAL (all strict equal); EQUAL 32 231, STRICT_NOTEQUAL 2 089, NOT_EQUAL 1 008 |
| uhdm2rtlil, both modes (whole corpus) | 3 066 | 0 | 2 | param_struct_pattern_cast_child_const default / testflags CMP_NOTEQUAL -> CMP_EQUAL (strict equal), as claimed |
| Surelog suite, both modes, minus the fenced tests | 1 758 | 0 | 2 | EvalFunc default / testflags CMP_NOTEQUAL -> STRICT_NOTEQUAL `differ:line(1)`, as claimed |
| sv-tests (all) | 2 346 | 0 | 0 | EQUAL 1 936, DIFFERENT 5, regressions 0, conversions 0 |
| downstream (full) | 1 533 | 0 | 0 | IDENTICAL 1 366, EQUIVALENT 68, DIVERGENT 21, STATUS_DIFF 10, SLANG_REJECT 66, SURELOG_FAIL 2, as the control |

Before the third fix (final binary at 797f3109f), the full probe stage read 2 rows away (vs01_unsized_based, va19);
the gate was stopped there, the fix made, and every stage above re-run on the fixed binary at 3487ab117.
