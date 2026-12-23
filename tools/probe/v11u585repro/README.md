# v11u585repro — verification of audit pass 585

Verifier of pass 585 (tools/probe/r11u585repro). Base 8c8d04f3e (passes 579 and 580 landed;
pass 579 was not on the auditor's base). slang v12.2, Surelog and UHDM v1.92, uhdm2rtlil v0.71.
Direction: LHS / `-` / golden = Surelog v1.92, RHS / `+` = ours. EQUAL = uhdm-cmp equal and
STRICT_EQUAL; STRICT_NE = uhdm-cmp equal, strict differs; NOT_EQUAL = uhdm-cmp differs.
"Right" in the cell tables below = EQUAL.

The held-out grid was written from the construct's axes before the auditor's cases were read
(net kinds, value forms, parameter kinds, cast kinds, widths, units, path and call shapes).
Cases: tests/probe/v11u585repro/cases/<grid>/ (EQUAL or STRICT_NE on the verified binary, with
a LAW file), tools/probe/v11u585repro/cases/<grid>/ (NOT_EQUAL residues, and the IK / BS cells
of the two sampled GENERAL verdicts).

## Verdict per new law

| law | verdict | fix (switch) |
|---|---|---|
| § ndaRealConstKeepsSize585 | ACCEPT | none |
| § unsignedConcatParamCastOps585 | ACCEPT-WITH-FIX | the cast operand narrowed to the casts golden folds alike (R11V585_UNSCATCAST_OFF); a parameter whose value is a struct assignment pattern declines (R11V585_UNSCATSTRUCTPAT_OFF) |
| § genCaCastOrphanPathCallOps585 | ACCEPT | none |
| § ndaTimeLitDecompile585 | ACCEPT-WITH-FIX | a `time` net abstains (R11V585_TIMENET_OFF) |

`R11V585_OFF=1` drops the three fixes (the auditor's bytes); `R11U585_OFF=1` drops the four
laws and the fixes with them (the pristine bytes).

## Reproduction of the auditor's numbers (own build of the patch at 8c8d04f3e)

- The 132 cases of tests/probe/r11u585repro: 126 EQUAL, 6 STRICT_NE (CO/o14, UC/u03 u04 u11
  u22 u33), as reported; the 31 residues under tools/probe/r11u585repro NOT_EQUAL or STRICT_NE
  on both binaries; tests/probe/r11u204verify/cases/K/k1 wrong on pristine, EQUAL on the pass.
- Every pair the auditor gives was `diff`ed: each differs in one line, the one property
  (RE g16/g36, g02/g19, g21/g35; UC u32/u20, u32/u34, u32/u35, u02/u33, u32/u03, u32/u04;
  CO o04/o15, o05/o16, o07/o17; IK k02/k13; BS s01/s10; IR i01/i04). Both cells of each were
  rerun on golden: golden differs across every pair as claimed (o17 is wrong on both binaries
  for an older reason: a ref_typespec on the uncast call). No pair varies more than its property.
- The fixes change none of the auditor's 164 cases nor k1 (bytes identical, 199 runs with the
  auditor's patch built alone against the verified build).

## Interaction with pass 579

- Pass 585 on 579's cases: the 110 cases of tests/probe/r11u579repro and v11u579repro, verified
  binary with and without `R11U585_OFF=1`: 110 identical.
- Pass 579 on 585's cases: the auditor's 163 cases and the 189 held-out cells, verified binary
  with and without `R11U579_OFF=1`: 352 identical.

## 1. § ndaRealConstKeepsSize585 — ACCEPT

| clause (code) | class | evidence |
|---|---|---|
| RHS a constant of vpiRealConst | B | auditor RE/g21_lit_netdecl vs RE/g35_dec_netdecl (minimal, golden 64 vs 8); held-out RE/r01_wire_lit (`2.5`) vs RE/r24_ctl_int (`25`) |
| the net is integral (`getType().isIntegral()`) | vacuous | every net type is integral (a `real` net is not legal SV; a time net r37 and a 64-bit net r35 are already 64) |
| the initializer is a parameter whose real value is whole: abstain | B | auditor RE/g02 vs g19 (assign) and its net-declaration twin: held-out RE/r13_lparam (`3.75`, golden REAL 64) vs tools RE/r20_wholeparam (`4.0`, golden UINT:4 size 8); r29 (`1e2`) and r43 (a whole `shortreal`) abstain alike |
| a whole real LITERAL does not abstain | B | RE/r10_wholelit (`2.0`: golden REAL 64) against r20 (a whole parameter: UINT) |
| both net-declaration sites (module loop, generate scope) | A, generalised | RE/r31_gen_lit |

Held-out grid RE (44 cells). Cells where golden keeps a REAL constant at 64 at a net
declaration: 28. The law reproduces 20 (wire, tri, wand, uwire, `wire logic`, signed, 1-bit,
100-bit, `1e3`, `2.0`, `1_0.5`, a localparam, an untyped parameter, two nets in one
declaration, a typedef'd net, a struct net, `shortreal`, an `integer` net, a generate scope,
parentheses), 3 more are already 64 (r35 64-bit net, r37 `time` net, and r38, the source of r35, not kept); 5 are residues of
another layer where ours writes no constant at all: r14 (a package parameter: ours a ref_obj),
r26 (a child overridden with `2.25`: ours UINT:2 size 32), r33 (a negative real parameter: ours
a ref_obj), r40 (a parameter of a real expression: ours a ref_obj), r42 (a parameter copied from
another: ours a ref_obj). Coverage 23 of 28. Cells where the law acts and golden does not: 0
(the whole-valued parameters r20 r29 r41 r43, the int parameter r34, the expressions r12 r16
r17 r18 r39 are untouched). Right-to-wrong: 0.

## 2. § unsignedConcatParamCastOps585 — ACCEPT-WITH-FIX

What broke: the law accepted EVERY explicit cast and EVERY parameter as an operand. Golden's
concat reduce takes an operand only when its own reduce comes back a constant, and the cast
reduce (UHDM templates/ExprEval.cpp:5629-5960) answers only some typespecs, and some with
other bits. On the held-out grid the auditor's law acted in 18 cells where golden does not
write the same fold (16 where golden keeps the `$unsigned` call or folds to other bits, none
right before: all pristine-wrong, wrong-to-wrong):

| cell (tests or tools /probe/v11u585repro/cases/UC/) | operand | golden | auditor's law |
|---|---|---|---|
| c12_cast_byte, c61_byte_cast_param | `byte'(…)` | call kept | folded 12 bits |
| c76_enumtd (and c50, the same source) | an enum typedef cast | call kept | folded |
| c72_struct_cast | a struct typedef cast | call kept | folded |
| c64_int_cast64 | `int'(5)` with a literal | call kept | folded 36 bits |
| c66_int_alone | `{int'(5)}` | size 64 | size 32 |
| c45_bittd_cast, c74_bittd6 | a `bit` typedef cast | a 1-bit operand (size 5) | the typedef's width |
| c13_cast_signed, c78_signed_neg_lit | `signed'` of a value with its top bit set | BIN 1111…, other bits | slang's bits |
| c15_cast_sel, c68_cast_sel_op, c69_cast_ips | a cast of a range / indexed part select of a parameter (also inside an operation) | call kept | folded |
| c41_struct_pattern, c88_struct_pat, c83_pattern_chain, c84_pattern_override | a parameter whose value is a STRUCT assignment pattern (written, copied, overriding) | call kept | folded |

Fix (smallest, switched, inside the law): R11V585_UNSCATCAST_OFF keeps a cast only when it is
`unsigned'(…)`, or a cast to a size / a keyword scalar or vector (`4'(…)`, `W'(…)`, `logic'`,
`bit'`), a typedef of a 4-state vector, `integer'`, `shortint'` or `longint'`, and the cast's
operand holds no range select; R11V585_UNSCATSTRUCTPAT_OFF declines a parameter whose
initializer (followed through parameter copies) is an assignment pattern of a packed struct or
union type. Helpers unsCatCastFolds585v / unsCatParamStructPat585v above emitGenScopes.

| clause (code, after the fix) | class | evidence |
|---|---|---|
| operand a parameter read | A, generalised (auditor) | held-out folds alike with logic, byte, signed, untyped based, enum-typed, struct-typed (literal value), computed, bit, package, imported, overridden, defparam, header, type-parameter-typed, function-valued, part-select-valued parameters: c01 c04 c05 c06 c08 c11 c23 c30 c31 c32 c33 c39 c57 c59 c60 |
| … not a struct-pattern value | B | UC/c87_struct_lit (`localparam s_t Q = 4'b1001`, folds) vs UC/c88_struct_pat (`= '{a:2'd2, b:2'd1}`, same bits, call kept); a vector pattern folds (c86); a pattern default overridden by a literal folds (c85) |
| operand an explicit cast | A, generalised (auditor) | c16 c17 c22 c24 c25 c28 c44 c46 c47 c49 c53 c55 c62 c63 c65 c67 c70 c71 c73 c75 c77 c79 c80 c81 c82 |
| … `signed'` declines | B | UC/c53_unsigned_cast4 vs tools UC/c13_cast_signed (`unsigned'(Q)` vs `signed'(Q)`, Q = 4'h9). Abstention: c54 (`signed'` of 4'h5, golden folds alike) |
| … a `byte` cast declines | B | UC/c49_size8_cast `8'(5)` vs UC/c12_cast_byte `byte'(5)` |
| … an `int` cast declines | B | UC/c67_integer_cast `integer'(5)` vs UC/c64_int_cast64 `int'(5)` |
| … a 2-state typedef declines | B | UC/c75_logictd6 (`typedef logic [5:0] t6`) vs tools UC/c74_bittd6 (`typedef bit [5:0] t6`) |
| … an enum typedef declines | B | UC/c77_plaintd4 (`typedef logic [3:0] e_t`) vs UC/c76_enumtd (`typedef enum logic [3:0] {…} e_t`) |
| … a struct typedef declines | N→kept as a decline | UC/c72_struct_cast (call kept); no minimal folding twin (a struct cast of the same width is the property itself) |
| … `time'` / a typedef of `int` decline | not measured, declined | no cell; the decline keeps pristine bytes |
| … no range select in the cast's operand | B | UC/c47_cast_wholeparam `4'(Q)` vs UC/c15_cast_sel `4'(Q[5:2])`; c68 (inside an operation) c69 (`+:`) alike; a bit select folds (c55 c80) |
| unchanged 572 clauses (`$unsigned`, a concat argument, no wider than the Lhs, ≤ 64 bits) | B | auditor's pairs, rerun; held-out c37 (narrow Lhs), c34/c36 (64, 63 bits fold) vs c35 (65: call kept) |

Held-out grid UC (85 cells; c10 c14 c50 repeat the sources of c87 c75 c76 and are not kept as cases). Cells where golden folds to BIN at the concat width without a
decompile: 60. Verified law reproduces 54; not: c13 c78 (`signed'`, top bit set: golden's
bits), c54 (`signed'`, top bit clear: the abstention), c66 (`{int'(5)}`: golden 64), c45 c74
(a `bit` typedef: golden a 1-bit operand). Coverage 54 of 60 (auditor's: 55 of 60, with 18
cells acting where golden does not). Cells where the verified law acts and golden does not: 0.

Contexts not generalised by the auditor (a part-select Lhs, a net declaration, a generate
scope): what it would take. The fold lives in emitContAssigns' written-`assign` loop, in the
`if (!rhs && topView && sysFold)` arm (ModuleEmit.cpp, § unsignedConcatArgKept572), and
`sysFold` is computed only when the definition's RHS is a sys_func_call AND the Lhs is a plain
NamedValue (the gate just after `std::optional<ConstantValue> sysFold;`). A net-declaration
`wire [31:0] o = $unsigned({P, 4'h3});` never enters that loop: it goes through the net loop
at the top of emitContAssigns (`for (auto& it : collectNetOrder(body))`, the initializer
emitted by `emitExpr(*dt->getInitializer(), ca, …)` then sized by the "Surelog sizes a
bare-decimal RHS" block). The next pass would factor the operand test (572 + 585 + these
fixes) into one helper and call it there on `stripImplicitConv(*dt->getInitializer())`,
building the BIN constant at the concat width in place of the emitted call when the
definition view of the net's assignment kept the call; the part-select Lhs needs the gate's
NamedValue test widened and adjustSize's target taken from the selected width.

## 3. § genCaCastOrphanPathCallOps585 — ACCEPT

| clause (code) | class | evidence |
|---|---|---|
| a hier_path below the cast recurses into its elements | B | auditor CO/o05_member vs o16_member_nocast (minimal); held-out CO/p01_path (`4'(st.a)`, bare names) vs CO/p16_ctl_nocast_path (`st.a`: scope names) |
| every path element a ref_obj (a path with a select declines) | A | golden orphans those too, but names them by the stored path text (`st.a[j].a`, `st.a[j * 2+:2].a.j`), which the chain rule does not give: tools CO/p03_pathbit, CO/p20_path_ips (residues, ours `work@top.g[0].st.a[j].a`); auditor's d05 note is this abstention, not a boundary |
| a sys_func_call recurses into its arguments | B | auditor CO/o07 vs o17; held-out CO/p05_unsigned vs CO/p17_ctl_nocast_sys |
| the sys_func_call carries no typespec | vacuous | no sys_func_call gets a typespec inside emitExpr (the setters are in buildUnpackedRanges and the post passes), so the clause never decides at this point |

Held-out grid CO (33 cells: paths of two and three names, an interface path, a struct in the
generate scope, a gen-local target, typedef / size casts, `$unsigned` `$signed` `$countones`
`$countbits`, nested calls, calls of selects and paths, operations mixing paths, calls and
references). Cells with a path or a call below the cast where golden names the operands by
the orphan chain: 26. The law gives golden's names in 24; not: p03 p20 (the abstention).
Coverage 24 of 26. Three of the 24 stay NOT_EQUAL on another field: p13 q01 q02 (tools; a
reference inside an OPERATION that is a call's argument below the cast has no vpiActual in
golden, with or without a path: q02 `$unsigned(z ^ z)`). Outside the law: tools CO/p12
(`signed'(st.a)` is emitted as a `$signed` call, which golden gives a typespec), CO/p27 (a user
function call, declined). Acts where golden does not: 0. Right-to-wrong: 0.

## 4. § ndaTimeLitDecompile585 — ACCEPT-WITH-FIX

What broke: TL/l10_timenet `wire time w = 9ns;` EQUAL on pristine, NOT_EQUAL on the pass:
golden writes the bare UINT (no decompile) on a `time` net, the law added `9`. A typedef of
`time` (tools TL/l26_td_time) and two time nets in one declaration (tools TL/l27_time_multi)
alike (both NOT_EQUAL for another reason on both binaries). Fix R11V585_TIMENET_OFF: the law
abstains when the net's canonical type is the predefined `time`.

| clause (code) | class | evidence |
|---|---|---|
| initializer a time literal | B | auditor TL/t20 vs t21 (integer twin) |
| the constant a UINT | domain | a time literal reduces to UINT |
| the net integral | vacuous | every net type |
| verifier: the net is not `time` | B | TL/l10_timenet vs TL/l25_w64_9ns (`time` vs `[63:0]`, golden no decompile vs `9`) |

Held-out grid TL (27 cells: widths 1, 2, 8, 16, 32, 64, 65; fs, ps, ns, us, s; `timescale`,
none, `timeunit`; a fractional value, a rounding one, a value over the width, a signed net, a
`tri`, an `integer` net, two nets in one declaration, parentheses, a child, a generate scope;
the `time` nets; the written-`assign` control l17). Net-declaration cells where golden writes
the masked decimal decompile: 24 (23 in TL and RE/r19). The law reproduces 24 of 24. Acts where golden does not: 3 before the fix (l10 l26 l27), 0 after.

## The sampled GENERAL verdicts

§ ifacePortViewSuKeyword574 (12 held-out cells, tools IK/k01–k12; k10 `inout` and k11 `union
soft` are rejected by slang): EQUAL where the struct-member branch is taken (k01 k03 k06 k07
k09 k12). Golden shows the same keyword span outside the branch's reach: k02 (a packed union
member: golden builds a struct_net for it, 8 keyword-span union typespecs against our 4; ours
lacks the net), k04 (an unpacked array of an anonymous struct: golden a doubled struct_net
`work@top.i.m.m` with the keyword-span typespec, ours an array_net), k08 (struct and union in
one modport: the union half). The predicate is general; the branch it sits in (`isStruct()`
of the member) is narrower than golden: the first differing object is the net, not the span,
as the auditor's table says (its k03 k14). Verdict GENERAL within its branch: confirmed.

§ elabCaSysCallRhsKeepsDef577 (15 held-out cells, tools BS/b01–b15). With the law switched off
b01 b03 b04 b05 b07 b10 b15 turn wrong: the law carries every system-call form (`$countones`,
`$onehot`, parentheses, a bit select of the path, `$countbits`, `$clog2`) at the top module;
`$signed` (b12), a user function (b02), an operation (b08 b09) are right through other arms.
Golden shows the same rule (the elaborated assignment IS the definition's object) where the
law does not reach: in a CHILD instance (b14_child_packed, b13_child) golden's instance
vpiContAssign is the definition's own cont_assign (names `work@c.k`), ours a fresh clone named
in the instance (`work@top.u.k`); in a generate scope (b06) and with a select Lhs (b11) golden
puts a typespec on the call. These were named by pass 577 as residues; the verdict "GENERAL"
holds for the top module only, not for the rule.

## Attack grid counts (verified binary; 214 cells: RE 44, TL 27, UC 85, CO 33, IK 10 runnable, BS 15)

| pristine → verified | RE | TL | UC | CO | IK | BS |
|---|---|---|---|---|---|---|
| wrong → right | 19 | 23 | 49 | 21 | 0 | 0 |
| right → right | 10 | 2 | 7 | 4 | 6 | 11 |
| wrong → wrong | 15 | 2 | 29 | 8 | 4 | 4 |
| right → wrong | 0 | 0 | 0 | 0 | 0 | 0 |

(before the fixes, on the auditor's law: TL right → wrong 1, l10.)

## Switch-off identity (498 sources: the auditor's 163 cases, k1, 110 cases of pass 579, the held-out cells)

- `R11U585_OFF=1` against the pristine binary: 498 identical.
- the four law switches together against pristine: 498 identical.
- `R11V585_OFF=1`, and the three fix switches together, against the auditor's patch built alone: 498 identical.

## Residues (first differing object), ranked by reach

1. UC context: a net declaration, a part-select Lhs, a generate scope (auditor u05 u06 u08): the
   fold path is not reached (see § 2).
2. RE: a real parameter that ours does not fold at a net declaration (package r14, negative r33,
   expression r40, copy r42, generate localparam r25: ours a ref_obj), a real override (r26:
   ours UINT:2 size 32; r27 whole override: ours size 32, golden 8).
3. UC: `signed'` (c13 c78 golden's bits; c54 the abstention), `{int'(…)}` (c66 size 64), a `bit`
   typedef cast (c45 c74: golden a 1-bit operand).
4. CO: a path with a select below the cast (p03 p20: golden the stored path text); a reference
   in an operation that is a call's argument (p13 q01 q02: golden no vpiActual).
5. § 577 child instance sharing (b13 b14) and § 574 union / array-of-struct members (k02 k04 k08).

## What is not proven

- The `time'(…)` cast and a typedef of `int` (declined without a cell); a struct-typed cast has
  no minimal folding twin.
- The sys_func_call typespec clause of § genCaCastOrphanPathCallOps585 is read as vacuous from
  the code; no cell reaches it.
- One full gate on the verified binary (below); the auditor's 43829-row on/off scan was not rerun
  (the fixes only narrow the law and change none of the auditor's 164 cases).

## Gate

See the verifier's report for the five regressions= lines of the full gate on the verified binary.

## Pairs rerun at landing

The master reran these pairs on golden with the base binary and with the
landing binary, which is the first build that holds this pass together
with passes 581 and 582 (`diff` of the two sources, then both cells
through `scripts/converge.sh`).

| law, clause | pair | `diff` of the sources | golden | landing binary |
|---|---|---|---|---|
| § ndaRealConstKeepsSize585, the initializer is a REAL constant | `RE/r01_wire_lit` against `RE/r24_ctl_int` | `2.5` against `25` | `REAL:2.500000` size 64 against `UINT:25` size 8 | both dumps match golden; r01 was not equal before |
| the same law, a parameter with a whole value abstains | `RE/r13_lparam` against `landing/m2_wholeparam_same_name` | `LR = 3.75` against `LR = 4.0` | the net's constant is `REAL:3.750000` size 64 against `UINT:4` size 8 | r13 uhdm-cmp equal (was not); m2 not equal before or after: we write size 32 |
| the same law, a whole literal does not abstain | `landing/m3_wholelit_same_value` against `landing/m2_wholeparam_same_name` | `w = 4.0` against `LR = 4.0; w = LR` | `REAL:4.000000` size 64 against `UINT:4` size 8 | m3 matches golden (was not equal) |
| § unsignedConcatParamCastOps585, a `byte'` cast declines (fix) | `UC/c49_size8_cast` against `UC/c12_cast_byte` | `8'(5)` against `byte'(5)` | the folded `BIN:000001010011` against no folded constant (the call stays) | c49 uhdm-cmp equal (was not); c12 keeps its verdict |
| the same law, a struct-pattern value declines (fix) | `UC/c87_struct_lit` against `UC/c88_struct_pat` | `Q = 4'b1001` against `Q = '{a:2'd2, b:2'd1}` | the folded `BIN:10010011` against none | c87 matches golden (was not equal); c88 keeps its verdict |
| § genCaCastOrphanPathCallOps585, a path below a cast | `CO/p01_path` against `CO/p16_ctl_nocast_path` | `4'(st.a)` against `st.a` | (names of the operand; read by the verdict) | both keep uhdm-cmp equal; p16 matches golden before and after |
| § ndaTimeLitDecompile585, the net is not `time` (fix) | `TL/l10_timenet` against `TL/l25_w64_9ns` | `wire time w` against `wire [63:0] w` | `UINT:9` with no decompile against `UINT:9` with decompile `9` | both dumps match golden; l10 was equal and keeps its bytes, l25 was not equal |

The verifier's pair for the whole-value abstention (`RE/r13_lparam`
against `RE/r20_wholeparam`) changes the parameter's name with its value,
and its pair for the whole literal (`RE/r10_wholelit` against r20) changes
the value with the form; the two `landing/` cells differ in the one
property each. They read the same as the verifier's.

Where this pass meets pass 582 (`landing/m2_wholeparam_same_name`): a net
declaration that reads a whole-valued real parameter. Golden sizes the
integer to the net (`UINT:4` size 8); pass 582 makes the parameter's
value an integer of size 32 and this pass abstains, so the net's constant
is size 32. The cell was not equal before either pass and is a residue of
both.
