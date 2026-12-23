# v11u550 — adversarial verification of pass 550 (r11u550)

Verdict: **ACCEPT-WITH-FIX** (one break on legal SystemVerilog, fixed under
`fixOn(550, "R11V550_CAIDX_OFF")`).

Bases: reproduced and gated at 04310a0c7 (pass 548 landed); patch rebased onto
99c2d1ae9 (pass 549 landed), grid and switch-off re-run there. The full gate
stages listed below ran at 04310a0c7, against that base's control rows; the
landing chain re-gates at 99c2d1ae9.

LHS = golden (Surelog v1.88), RHS = ours.

## Citations

| claim | checked |
|---|---|
| third_party/Surelog/third_party/UHDM/templates/ExprEval.cpp:5801-5806 | yes: the comment on the `1ULL << 64` UB, then `mask = (cast_to >= 64) ? ~0ULL : ...` |
| ExprEval.cpp:8533-8550 | yes: `funcReturnTypespec` from `func->Return()`, the function-name `logic_var` under a ref_typespec to it |
| "writeCont_assign reduces the Rhs and runs adjustSize against the Lhs" | yes, third_party/Surelog/src/DesignCompile/UhdmWriter.cpp:2096 onward: the `simplified == false` arm calls `reduceExpr`, then `adjustSize(tps, ...)` with `tps` = the Lhs typespec, only on the first clone (`cloned == false`) |
| grid size | the claim says "31 of 41 grid cases". The trees hold 30 (18 in tests/probe, 12 in tools/probe; grid I has no i05). All 30 were measured here |

## The break and the fix

`§ lhsIdxIpsRvalueSpan550` also fired in a CONTINUOUS assignment's target.
Case tools/probe/v11u550repro/cases/I/ia19_ca_genvar_base and tests/probe/v11u550repro/cases/I/ia06_contassign_param:
`assign w[P[0 +: 2]*4 +: 4] = a;` and `assign w[P[4 +: 2]] = a[0];`. Golden
spans the index's indexed_part_select whole (4:12-4:21, 5:12-5:21). Pristine
matched that (cmp equal, strict equal). The law gave 4:14-4:20 (strict
NOT_EQUAL on col/endcol, 4 objects). The procedural copy with the same
parameter base (ia17) reads selector-only in the golden. So the distinguisher is
the assignment kind, not the base kind.

Fix: the law abstains when the select's syntax lies inside a
`ContinuousAssign` (`caLhsSyntax550v`, src/ExprEmit.cpp, the helper before
`caLhsNotPlainName282` and the condition at the law site). Switch
`R11V550_CAIDX_OFF`. With the fix, ia06 is EQUAL and identical to the pristine
binary. ia19 (generate-scope copy) is back to the pristine binary's single
residual difference. No other grid or attack case changes bytes with the fix.

## Attack grid (fixed binary vs pristine, uhdm-cmp/strict)

65 new cases; slang rejects two of them (ea15: a continuous assignment to a real; ia18: a non-constant
continuous-assignment index), which are dropped, leaving 63.

Counts include the implementer's 30 cases (93 cases in all, 55 EQUAL).

| grid | cases | wrong->right | right->right | wrong->wrong | right->wrong |
|---|---|---|---|---|---|
| W size casts (1..128 bits, chain narrow/wide, signed/negative, all-ones, param width W'(x), parameter override, port actual, cont assign, generate condition, package param) | 21 | 9: g7 w08 wa02 wa03 wa04 wa07 wa09 wa10 wa13 | 3: wa05 wa06 wa11 | 9: g1-g6 (the implementer's residues, each closer), wa01 (signed `64'(N)` N=-5), wa08 (signed int operand), wa12 (package-scoped `64'(BS)` read through an import) | 0 |
| I LHS index ips (+: and -:, nested, under + ternary shift ~, compound and ++, call in index, struct member, task, function, generate for, two-level, concat element, target ips base, procedural and continuous with a parameter base) | 27 | 18: i01 i02 i03 i04 i06 i08 ia01 ia02 ia04 ia07 ia09 ia10 ia11 ia13 ia14 ia15 ia16 ia17 | 4: i07 i10 ia12, **ia06 (right->wrong on the implementer's binary, fixed)** | 5: i09; ia03, ia08 (the ips is the BASE of an indexed part-select: parent `indexed_part_select`, outside the law's parent set; golden selector-only); ia05 (function body: the call fold diverges first); ia19 (same single difference as pristine) | 0 after the fix |
| F call-initialized ports (int/logic/integer/typedef/enum/struct/implicit returns, system call, constant, parameter, ANSI, package function, two ports, two tops with the same function name, non-top instance, call under an operator) | 21 | 4: f01 fa01 fa08 (non-top) fa15 | 1: f03 | 16: the law fires on f02 f04 f05 fa02 fa05 fa07 fa11 fa12 fa13 fa14, each closer by dump-diff lines (fa07 102->83, fa11 144->125, fa13 88->75, fa02 81->75, fa14 126->120, ...); f06 fa03 fa04 fa06 fa09 fa10 untouched (abstain) | 0 |
| E enum folds (wider, narrower, equal, 1-bit, signed negative, logic/bit bases, typedef, package/imported, enum-typed target, part/concat/member targets, generate block, net decl, non-top, 40-bit enum into 32) | 24 | 14: e01-e04 e06 e07 ea01 ea02 ea05 ea06 ea11 ea14 ea16 ea17 | 2: ea04 ea13 | 8: ea03 (8->6 lines), ea10 (14->12), ea18 (18->16) closer; e05 ea07 ea08 ea09 ea12 untouched | 0 |

Cases that read EQUAL on the fixed binary: tests/probe/v11u550repro/cases/{E,F,I,W}
(37, each with a LAW file). The others are under tools/probe/v11u550repro/cases.

## Residues (ranked by reach)

1. I ia03/ia08: an indexed part-select that is the base of another indexed
   part-select inside a procedural target (`v[wa[s[0 +: 2] +: 3]] <= d`,
   `v[s[2 +: 3] -: 2] = ..`) keeps the whole span, but the golden reads
   selector-only. The parent is `indexed_part_select`, which the law leaves
   out.
2. E ea07/ea08/ea09/ea12: enum member into a part-select, concatenation or
   member target, and in a generate scope: the fold size is still the
   enum_const's.
3. W wa01/wa08/wa12: the signed arm (the implementer's residue 1) and a
   package-scoped cast parameter.
4. F: the ANSI header initializer keeps the func_call (golden). The value
   encoding (UINT at the return width) is unchanged by the law.

## Switch-off identity

| set | R11U550_OFF=1 vs pristine (md5) | single switches |
|---|---|---|
| 30 implementer grid cases + 62 attack cases, at 04310a0c7 | 92 of 92 identical (ia17 measured separately) | each of CASTWIDE, LHSIDXIPS, INITCALLTS, ENUMFOLDW changes only its own grid's cases. R11V550_CAIDX_OFF changes only ia06 and ia19 |
| the same 93 cases (ia17 added), at 99c2d1ae9 | 93 of 93 identical | verdicts identical to 04310a0c7 |
| 20 random probe cases | 20 of 20 identical; patched = pristine on all 20 | - |
| 20 random uhdm2rtlil rows, both modes (38 databases; 2 rejects) | 38 of 38 identical; patched = pristine on all 38 | - |

## Gate (fixed binary at 04310a0c7, against that base's control rows)

| stage | rows | moved away | moved toward |
|---|---|---|---|
| probe | 36689 (36634 + 55 new) | 0 | 1: v11u187repro/cases/T/t31 STRICT_NOTEQUAL -> EQUAL (a procedural `s.f[i[0+:2]] = ..`, the law's shape); the 55 new cases are all EQUAL |
| uhdm2rtlil, both modes | 3066 | 0 | 8, exactly the claim: func_port_implied_dir d/t CMP_NOTEQUAL -> CMP_EQUAL; genscope_memory_byte_enable_write, genscope_memory_pipe_shift_sync, packed_dim_index_is_part_select d/t STRICT_NOTEQUAL -> CMP_EQUAL |
| Surelog suite minus the fenced tests, both modes | 1758 | 0 | 4, exactly the claim: CastSize64 d/t, AnonEnumRanged d/t CMP_NOTEQUAL -> CMP_EQUAL (strict equal) |
| sv-tests | 2346 | 0 | 0 (the harness's scr1 and rggen lines against results/ are in the control rows too) |
| downstream (uhdm2rtlil Yosys flow) | 1533 | 0 | 0 (IDENTICAL 1380, EQUIVALENT 58, DIVERGENT 18, STATUS_DIFF 9, as the control) |

The implementer's unmeasured rows: usb_fs_nb_pe is in Opentitan, Earlgrey and
IncompTitan (SLANG_REJECT) and in Earlgrey_nexysvideo (DEFERRED). bp_cce_reg
is in BlackParrot, BlackUcode and BlackUnicore (SURELOG_FAIL). None of them
reaches a comparison, in the control or here.
