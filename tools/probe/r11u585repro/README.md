# r11u585repro — audit of eight landed laws reached in one suite test each

Auditor pass 585. Base 4fa0c09ab (69cc02c87 plus the verified patch of pass 580; slang v12.2,
Surelog and UHDM v1.92, uhdm2rtlil v0.71). No independent verifier has run yet.
Direction in every note: LHS / `-` / golden = Surelog v1.92, RHS / `+` = ours.
EQUAL = uhdm-cmp equal and STRICT_EQUAL; STRICT_NE = uhdm-cmp equal, strict differs;
NOT_EQUAL = uhdm-cmp differs.

The question per law: is it a general rule of golden, a real narrow quirk, or a predicate
shaped on its one target test? Each law got a HELD-OUT grid written from the construct's
axes (scope, declaration style, value form, operand kind, Lhs kind, view), not from its
target or its cases. Every clause of the predicate as it is in the code is classified:
(B) a boundary golden shows on a minimal pair (two case paths whose `diff` is the one
property), (A) an abstention where golden does the same just outside, (N) not measured,
(W) wider than golden. Golden is the judge; Surelog's source was read only for where to look.

Tools: `grid.sh <binary> <workdir> <case dir>...` (scripts/converge.sh + build/uhdm-strictcmp,
one line per case); `onoff.py` (the byte scan of the four switches of this pass over the probe
set and both suites, both modes, fence-filtered; adapted from r11u577repro/onoff.py).
Cases: tests/probe/r11u585repro/cases/<grid>/ (EQUAL or STRICT_NE on the pass binary, each
with a LAW file), tools/probe/r11u585repro/cases/<grid>/ (NOT_EQUAL: residues of other
layers, named below).

## Verdicts

| law | target test | verdict | change |
|---|---|---|---|
| § realParamReuseKeepsSize572 | RealLiteralSeparators | SHAPED and generalised | § ndaRealConstKeepsSize585 (R11U585_NDAREAL_OFF) |
| § unsignedConcatArgKept572 | ComplexExprSize | SHAPED and generalised (operands); contexts not generalised | § unsignedConcatParamCastOps585 (R11U585_UNSCATOPS_OFF) |
| § ifacePortViewSuKeyword574 | uhdm2rtlil iface_member_named_pattern_width | GENERAL (within the reach of its arm) | none |
| § ppNoFormalAllActuals574 | MacroNoArgsParenText | GENERAL | none |
| § genCaCastOrphanOperandNames577 | uhdm2rtlil ff_whole_array_reset_varselect_elem_write | SHAPED (object-kind list) and generalised | § genCaCastOrphanPathCallOps585 (R11U585_CASTORPHANPC_OFF); converts r11u204verify K/k1 |
| § elabCaSysCallRhsKeepsDef577 | BitsSelectedMember | GENERAL | none |
| § caTimeLitRhsLiteral578 | TimeLiteralScaling | SHAPED (context) and generalised for net declarations | § ndaTimeLitDecompile585 (R11U585_NDATIMELIT_OFF) |
| § childParamIpsDynShares578 | indexed_partsel_param_unsized_init | GENERAL | none |

`R11U585_OFF=1` drops the four new laws. Every law reached all eight.

## 1. § realParamReuseKeepsSize572 (grid RE, 39 cells)

Rule golden shows: a REAL constant keeps its own size 64 at an integral destination
(adjustSize's get_value is invalid for a vpiRealConst). The law reproduced it only in the
reuse arm of an elaborated written `assign` of a parameter. The same rule at a
net-declaration assignment (a literal or a parameter, module, child, generate scope, an
`integer` net) was not reproduced: ours wrote the net width.

| clause (code) | class | evidence |
|---|---|---|
| `ctR9 == vpiRealConst` (the reused constant is REAL) | B | RE/g16_untyped_real_ca (`localparam R = 1.25`, kept 64) vs RE/g36_untyped_int_ca (`= 125`, sized 8) |
| reached only in the reuse arm of a written `assign` (`caReuseParamConst9`, topView) | A, generalised | golden keeps 64 at a net declaration: RE/g02_param_ca vs RE/g03_param_netdecl (both 64 in golden; ours 8 in g03 before); g21 g22 g24 g25 g31 g33 g34 |
| `!reuseSel301` | vacuous | reuseSel301 is set only for UINT / size -1 constants, never REAL (g10 part-select Lhs reaches the law) |
| Lhs integral | vacuous | a real Lhs is never resized (pass 572 re04) |
| `ctR9 != vpiDecConst` | vacuous | a REAL constant |
| verifier: a whole-valued real parameter abstains | B | RE/g02_param_ca (`1.25`: REAL 64) vs RE/g19_param_whole_ca (`3.0`: golden UINT:3 size 8, a copy) |

New law § ndaRealConstKeepsSize585: at both net-declaration sites (emitContAssigns, emitGenScopes)
a REAL constant is not resized to the net; a whole-valued real parameter abstains (residue
R-RE of pass 572, RE/g23). Its own pair: RE/g21_lit_netdecl (`wire [7:0] w = 1.25;`, golden
64) vs RE/g35_dec_netdecl (`= 125`, golden 8).

Coverage (cells where golden writes a REAL constant at an integral destination, 24): before
10, after 19. The five missing differ first in another layer: g04 (variable initializer:
ours has no constant), g07 g08 (generate scope written `assign`: ours keeps a ref_obj / no
constant), g12 (a real override: ours UINT), g20 (interface: ours lacks the instance's cont_assign). Cells where the exporter
acts and golden does not: 0.

## 2. § unsignedConcatArgKept572 (grid UC, 35 cells)

Rule golden shows: `$unsigned({...})` whose concat reduces folds to BIN at the concat's width
with no decompile. The concat reduce (ExprEval.cpp:5344-5360) reduces every operand that is
not itself a concat or a pattern and keeps it when it is a constant; the law accepted only
sized literals and unary reductions.

| clause (code) | class | evidence |
|---|---|---|
| `$unsigned` (not `$signed`) | B | UC/u32_lits_ref vs UC/u20_signed_call (golden INT:65363) |
| the argument is a concatenation | B | UC/u32_lits_ref vs UC/u34_bare_lit (golden re-sizes the definition's constant, NOT_EQUAL residue of pass 572 uc13) |
| operand: sized literal without x/z, or a unary reduction | A, generalised | golden folds the same with a parameter operand and an explicit cast: u02 u18 u21 u23 u24 u27 u28 u29 u30 (parameters, typed, untyped, header, `int`, expression-valued), u10 u25 u31 (casts) |
| any other operand declines | B (kept) | a select of a parameter: UC/u02_param_op vs UC/u33_paramsel_same (golden keeps the call); a nested concat: u32 vs u03_nested; a binary operation: u32 vs u04_binop_op; an x/z value (u26) fails the evaluation |
| concat no wider than the Lhs | B | UC/u32_lits_ref vs UC/u35_narrow_lhs (the existing truncation) |
| verifier: <= 64 bits | B | pass 572 verifier uw01 vs uw02 |
| context: whole-name Lhs of an elaborated `assign` whose definition RHS is the call (the sysFold arm) | A, not generalised | golden folds the same in a part-select Lhs (u05), a net declaration (u06), a generate scope (u08); ours keeps the call there: the sysFold arm is not reached, a different emitter path; residues |

New law § unsignedConcatParamCastOps585: in the law's operand loop, a parameter read and an
explicit cast are accepted (the evaluation, width and x/z guards of the law stay).
Coverage (cells where golden folds to BIN at the concat width with no decompile, 24: u01 u02
u05 u06 u08 u09 u10 u12-u18 u21 u23-u25 u27-u32): before 9 (literal and reduction operands),
after 21; missing the three context cells u05 u06 u08. Acts where golden does not: 0.

## 3. § ifacePortViewSuKeyword574 (grid IK, 14 cells)

| clause (code) | class | evidence |
|---|---|---|
| the member typespec is anonymous (`VpiName().empty()`, not a package typedef) | B | IK/k02_struct_in (golden keyword span 2:3-2:9) vs IK/k13_local_typedef (golden the typedef's span) |
| struct or union typespec | B for struct; union reached | IK/k14_union: golden keyword spans `union`; ours fails earlier (interface_inst, pre-existing, pass 574 k01) |
| the struct-member branch of the modport io_decl (canonical type a struct) | A behind another layer | k03 (unpacked array of an anonymous struct: golden a doubled struct_net with the keyword span, ours an array_net) and k04 (packed array: net vs var kind) differ first in the object; not reachable by this law |
| verifier: not a generic port connected without a modport | B | pass 574 verifier k04 vs k09 |

The law fires in 8 of the first 12 held-out cells (k01 output, k02 input, k06 interface with
ports, k07 `wire`, k08 enum member, k10 two instances, k11 modport chosen at the connection,
k12 generate instance; k05 `var` is EQUAL through another arm); all EQUAL except
k07 (`wire struct`: ours a logic_net) and k08 (enum member: net vs var), whose first difference
is the net kind. Coverage of cells where the object exists on both sides: 8 of 8. Verdict
GENERAL; nothing changed.

## 4. § ppNoFormalAllActuals574 (grid PP, 10 cells)

The rule (Surelog appends "(" + every actual joined by "," + ")" after a formal-less macro)
is the code. Held-out: a function call built from a macro name with two and three arguments,
spaces and tabs in the pieces, pieces across two lines, expression pieces, an instance with
named connections. The law fires in 7 cells, 6 EQUAL; PP/p04_inst_named moves its spans to
golden's and differs first in an instance port's high-conn (another layer). Controls: a one
argument call (p06), object-like macros (p07, p08).

| clause | class | evidence |
|---|---|---|
| no formals, followed by `(...)` | defines the construct | a macro with formals takes the substitution path |
| `actuals.size() > 1` | vacuous | with one actual both branches write the same text (p06) |

Verdict GENERAL; nothing changed.

## 5. § genCaCastOrphanOperandNames577 (grid CO, 17 cells)

Rule golden shows (§ genCaCastRhsRefUnnamed198's): every object below the top cast of a
generate-scope `assign` to a select reads its chain name below the cast. 577 added the
indexed part select to the kinds § 198 accepts; a member path and a system call below the cast
were still declined, ours named them by the generate scope.

| clause (code) | class | evidence |
|---|---|---|
| an indexed part select below the cast is accepted | B | CO/o04_ips (bare names) vs CO/o15_ips_nocast (scope names); fires for `+:`, `-:`, a member base, inside an operation (o04 o10 o11 o12) |
| any other kind declines (default) | A, generalised for a member path of plain names and a system call | CO/o05_member vs CO/o16_member_nocast (golden `a` vs `work@dut.g[0].a`); CO/o07_syscall vs CO/o17_syscall_nocast (o17 also differs first in a ref_typespec on the call); o13 |
| a user function call declines | kept | o06 o14: golden differs first elsewhere (a typespec reference on the argument golden lacks) |
| a member path with a select element declines | A, kept | pass 577 verifier CO d05: golden's indexed part select reads a stored name `x.f[s * 4+:4]` that the chain rule does not give (the law took it to a different two-object fullname difference; restricted back to pristine bytes) |

New law § genCaCastOrphanPathCallOps585 (ExprEmit.cpp castRhsClearable198): a hier_path whose
elements are all ref_obj, and a sys_func_call without a typespec reference, recurse.
Coverage (held-out cells where golden names the operands below the cast by the short chain, 13
measured: o01-o05 o07-o13): before 10, after 13. Acts where golden does not: 0.

## 6. § elabCaSysCallRhsKeepsDef577 (grid BS, 14 cells)

Every RHS form around the path `a[k].strb`: system calls (`$isunknown`, `$countbits`, `$onehot`,
`$signed`, `$bits` of a whole element), a function call, a concatenation, a cast, a ternary, a
part select, the plain path, a unary operator, a replication, a system call inside an
operation. 14 of 14 EQUAL on the base binary; the law fires on the three system calls whose
argument is the selected path.

| clause | class | evidence |
|---|---|---|
| the elaborated RHS is a system call | B | BS/s01_isunknown (law fires: the index hangs at the path) vs BS/s10_syscall_in_op (`... ^ 1'b1`: cloned operation, the index at the bit_select); both EQUAL |
| contAssignView == 2 | context | the elaborated view only |

Other RHS kinds already read golden's shape through other laws. Verdict GENERAL; nothing changed.
Residues named by pass 577 (generate scope, child instance sharing) are not this law's.

## 7. § caTimeLitRhsLiteral578 (grid TL, 22 cells)

Rule golden shows: a time literal reduces to a UINT that adjustSize masks to the destination
and gives a decimal decompile, as an integer literal. The law covers a written `assign`
(module, child, `int` Lhs, fractions, `ps`, a narrower Lhs, parentheses: t01 t06-t08 t10 t11
t15 EQUAL). At a net-declaration assignment golden does the same (decompile, masked value)
and ours wrote no decompile.

| clause (code) | class | evidence |
|---|---|---|
| RHS is a time literal | domain | TL/t01_ca vs TL/t22_ca_int_lit_ctl: the elaborated constant is the same in golden (`2`); the integer literal was already right |
| the written `assign` path (emitContAssigns) | A, generalised for net declarations | TL/t02_netdecl, t13 (generate scope), t16 (`[3:0]`, UINT:4), t17, t18 (`20ps` -> 0), t20 (`integer`), pass 578 tl10 |
| verifier: `time` / `realtime` Lhs takes the definition's constant | B | pass 578 verifier tt04 |
| verifier: a select Lhs takes the definition's constant | B | pass 578 tl05 |
| real / shortreal / realtime Lhs | A, not generalised | t05 (`real`: golden size 32, decompile `2`; ours 64, no decompile); t14 t19 differ first in the variable kind |
| variable initializer, generate-scope written `assign` | A, not generalised | t03 (golden the initializer as vpiExpr of the variable, ours none), t04 (generate: ours shares the definition's constant); other emitter paths |

New law § ndaTimeLitDecompile585 at both net-declaration sites. Coverage (cells where golden
shows the decompiled time-literal constant: t01-t08 t10 t11 t13 t15-t18 t20, 17): before 8,
after 14 (+ t02 t13 t16 t17 t18 t20); missing t03 t04 t05. Acts where golden does not: 0.

## 8. § childParamIpsDynShares578 (grid IR, 12 cells)

| clause | class | evidence |
|---|---|---|
| a child instance (prefix has a scope) | context of the override it clears | IR/i11_top_ctl (top: already shared) |
| an indexed (not simple) range select of a parameter | B | the law fires for `+:` and `-:` (i01 i02), a localparam copy (i07), an override (i08), parentheses (i09), a select index (i10) |
| the select does not evaluate | B | IR/i01_ips_plus (`P[x +: 2]`, shared cell) vs IR/i04_ips_const_ctl (`P[1 +: 2]`, folded) |

12 of 12 EQUAL on the base binary (bit select, concat and operation around the select read
golden through other arms). Verdict GENERAL; nothing changed.

## Grid (base binary = pristine, pass binary = this pass; `moved` = the pass binary writes other bytes)

| case | pristine | pass 585 | moved |
|---|---|---|---|
| RE/g01_lit_ca | PASS_CMP STRICT_EQUAL | objects PASS_CMP STRICT_EQUAL | same |
| RE/g02_param_ca | PASS_CMP STRICT_EQUAL | objects PASS_CMP STRICT_EQUAL | same |
| RE/g03_param_netdecl | CMP_FAIL NOT_EQUAL | PASS_CMP STRICT_EQUAL | MOVED |
| RE/g04_param_varinit | CMP_FAIL NOT_EQUAL | CMP_FAIL NOT_EQUAL stage1 | same |
| RE/g05_param_always | PASS_CMP STRICT_EQUAL | objects PASS_CMP STRICT_EQUAL | same |
| RE/g06_lit_always | PASS_CMP STRICT_EQUAL | objects PASS_CMP STRICT_EQUAL | same |
| RE/g07_param_gen | CMP_FAIL NOT_EQUAL | CMP_FAIL NOT_EQUAL stage1 | same |
| RE/g08_genparam_gen | CMP_FAIL NOT_EQUAL | CMP_FAIL NOT_EQUAL stage1 | same |
| RE/g09_pkg_ca | CMP_FAIL NOT_EQUAL | CMP_FAIL NOT_EQUAL stage1 | same |
| RE/g10_param_partsel | PASS_CMP STRICT_EQUAL | objects PASS_CMP STRICT_EQUAL | same |
| RE/g11_hdr_param_ca | PASS_CMP STRICT_EQUAL | objects PASS_CMP STRICT_EQUAL | same |
| RE/g12_child_override | CMP_FAIL NOT_EQUAL | CMP_FAIL NOT_EQUAL stage1 | same |
| RE/g13_child_default | PASS_CMP STRICT_EQUAL | objects PASS_CMP STRICT_EQUAL | same |
| RE/g14_realtime_ca | CMP_FAIL NOT_EQUAL | CMP_FAIL NOT_EQUAL stage1 | same |
| RE/g15_shortreal_ca | CMP_FAIL NOT_EQUAL | CMP_FAIL NOT_EQUAL stage1 | same |
| RE/g16_untyped_real_ca | PASS_CMP STRICT_EQUAL | objects PASS_CMP STRICT_EQUAL | same |
| RE/g17_param_ca_int | PASS_CMP STRICT_EQUAL | objects PASS_CMP STRICT_EQUAL | same |
| RE/g18_param_portconn | PASS_CMP STRICT_EQUAL | objects PASS_CMP STRICT_EQUAL | same |
| RE/g19_param_whole_ca | CMP_FAIL NOT_EQUAL | CMP_FAIL NOT_EQUAL stage1 | same |
| RE/g20_param_iface | CMP_FAIL NOT_EQUAL | CMP_FAIL NOT_EQUAL stage1 | same |
| RE/g21_lit_netdecl | CMP_FAIL NOT_EQUAL | PASS_CMP STRICT_EQUAL | MOVED |
| RE/g22_param_netdecl32 | CMP_FAIL NOT_EQUAL | PASS_CMP STRICT_EQUAL | MOVED |
| RE/g23_param_whole_netdecl | CMP_FAIL NOT_EQUAL | CMP_FAIL NOT_EQUAL stage1 | same |
| RE/g24_lit_whole_netdecl | CMP_FAIL NOT_EQUAL | PASS_CMP STRICT_EQUAL | MOVED |
| RE/g25_hdr_param_netdecl | CMP_FAIL NOT_EQUAL | PASS_CMP STRICT_EQUAL | MOVED |
| RE/g26_int_param_netdecl | CMP_FAIL NOT_EQUAL | CMP_FAIL NOT_EQUAL stage1 | same |
| RE/g27_lit_neg_netdecl | PASS_CMP STRICT_EQUAL | objects PASS_CMP STRICT_EQUAL | same |
| RE/g28_lit_whole_ca | PASS_CMP STRICT_EQUAL | objects PASS_CMP STRICT_EQUAL | same |
| RE/g29_expr_netdecl | PASS_CMP STRICT_EQUAL | objects PASS_CMP STRICT_EQUAL | same |
| RE/g30_lit_varinit | PASS_CMP STRICT_EQUAL | objects PASS_CMP STRICT_EQUAL | same |
| RE/g31_lit_netdecl_int | CMP_FAIL NOT_EQUAL | PASS_CMP STRICT_EQUAL | MOVED |
| RE/g32_shortreal_netdecl | CMP_FAIL NOT_EQUAL | CMP_FAIL NOT_EQUAL stage1 | MOVED |
| RE/g33_lit_netdecl_child | CMP_FAIL NOT_EQUAL | PASS_CMP STRICT_EQUAL | MOVED |
| RE/g34_lit_netdecl_gen | CMP_FAIL NOT_EQUAL | PASS_CMP STRICT_EQUAL | MOVED |
| RE/g35_dec_netdecl | PASS_CMP STRICT_EQUAL | objects PASS_CMP STRICT_EQUAL | same |
| RE/g36_untyped_int_ca | PASS_CMP STRICT_EQUAL | objects PASS_CMP STRICT_EQUAL | same |
| RE/g37_litexpr_whole_netdecl | PASS_CMP STRICT_EQUAL | objects PASS_CMP STRICT_EQUAL | same |
| RE/g38_paramexpr_whole_netdecl | PASS_CMP STRICT_EQUAL | objects PASS_CMP STRICT_EQUAL | same |
| RE/g39_paramexpr_frac_netdecl | PASS_CMP STRICT_EQUAL | objects PASS_CMP STRICT_EQUAL | same |
| UC/u01_lits | PASS_CMP STRICT_EQUAL | objects PASS_CMP STRICT_EQUAL | same |
| UC/u02_param_op | CMP_FAIL NOT_EQUAL | PASS_CMP STRICT_EQUAL | MOVED |
| UC/u03_nested | PASS_CMP STRICT_NOTEQUAL | PASS_CMP STRICT_NOTEQUAL type | same |
| UC/u04_binop_op | PASS_CMP STRICT_NOTEQUAL | PASS_CMP STRICT_NOTEQUAL type | same |
| UC/u05_partsel_lhs | CMP_FAIL NOT_EQUAL | CMP_FAIL NOT_EQUAL stage1 | same |
| UC/u06_netdecl | CMP_FAIL NOT_EQUAL | CMP_FAIL NOT_EQUAL stage1 | same |
| UC/u07_always | PASS_CMP STRICT_EQUAL | objects PASS_CMP STRICT_EQUAL | same |
| UC/u08_gen | CMP_FAIL NOT_EQUAL | CMP_FAIL NOT_EQUAL stage1 | same |
| UC/u09_child | PASS_CMP STRICT_EQUAL | objects PASS_CMP STRICT_EQUAL | same |
| UC/u10_cast_op | CMP_FAIL NOT_EQUAL | PASS_CMP STRICT_EQUAL | MOVED |
| UC/u11_paramsel_op | PASS_CMP STRICT_NOTEQUAL | PASS_CMP STRICT_NOTEQUAL file | same |
| UC/u12_redparam_op | PASS_CMP STRICT_EQUAL | objects PASS_CMP STRICT_EQUAL | same |
| UC/u13_dec_op | PASS_CMP STRICT_EQUAL | objects PASS_CMP STRICT_EQUAL | same |
| UC/u14_oct_op | PASS_CMP STRICT_EQUAL | objects PASS_CMP STRICT_EQUAL | same |
| UC/u15_signed_op | PASS_CMP STRICT_EQUAL | objects PASS_CMP STRICT_EQUAL | same |
| UC/u16_int_lhs | PASS_CMP STRICT_EQUAL | objects PASS_CMP STRICT_EQUAL | same |
| UC/u17_bin_op | PASS_CMP STRICT_EQUAL | objects PASS_CMP STRICT_EQUAL | same |
| UC/u18_untyped_param_op | CMP_FAIL NOT_EQUAL | PASS_CMP STRICT_EQUAL | MOVED |
| UC/u19_concat_in_op | PASS_CMP STRICT_EQUAL | objects PASS_CMP STRICT_EQUAL | same |
| UC/u20_signed_call | CMP_FAIL NOT_EQUAL | CMP_FAIL NOT_EQUAL stage1 | same |
| UC/u21_intparam_op | CMP_FAIL NOT_EQUAL | PASS_CMP STRICT_EQUAL | MOVED |
| UC/u22_untyped_dec_param_op | PASS_CMP STRICT_NOTEQUAL | PASS_CMP STRICT_NOTEQUAL type | same |
| UC/u23_two_params | CMP_FAIL NOT_EQUAL | PASS_CMP STRICT_EQUAL | MOVED |
| UC/u24_param_bin_op | CMP_FAIL NOT_EQUAL | PASS_CMP STRICT_EQUAL | MOVED |
| UC/u25_cast_hex_op | CMP_FAIL NOT_EQUAL | PASS_CMP STRICT_EQUAL | MOVED |
| UC/u26_param_x_op | CMP_FAIL NOT_EQUAL | CMP_FAIL NOT_EQUAL stage1 | same |
| UC/u27_param_dec_op | CMP_FAIL NOT_EQUAL | PASS_CMP STRICT_EQUAL | MOVED |
| UC/u28_hdrparam_op | CMP_FAIL NOT_EQUAL | PASS_CMP STRICT_EQUAL | MOVED |
| UC/u29_untyped_dec_param | CMP_FAIL NOT_EQUAL | PASS_CMP STRICT_EQUAL | MOVED |
| UC/u30_param_expr_val | CMP_FAIL NOT_EQUAL | PASS_CMP STRICT_EQUAL | MOVED |
| UC/u31_cast_param | CMP_FAIL NOT_EQUAL | PASS_CMP STRICT_EQUAL | MOVED |
| UC/u32_lits_ref | PASS_CMP STRICT_EQUAL | objects PASS_CMP STRICT_EQUAL | same |
| UC/u33_paramsel_same | PASS_CMP STRICT_NOTEQUAL | PASS_CMP STRICT_NOTEQUAL file | same |
| UC/u34_bare_lit | CMP_FAIL NOT_EQUAL | CMP_FAIL NOT_EQUAL stage1 | same |
| UC/u35_narrow_lhs | PASS_CMP STRICT_EQUAL | objects PASS_CMP STRICT_EQUAL | same |
| IK/k01_struct_out | PASS_CMP STRICT_EQUAL | objects PASS_CMP STRICT_EQUAL | same |
| IK/k02_struct_in | PASS_CMP STRICT_EQUAL | objects PASS_CMP STRICT_EQUAL | same |
| IK/k03_struct_arr_unpacked | CMP_FAIL NOT_EQUAL | CMP_FAIL NOT_EQUAL stage1 | same |
| IK/k04_struct_arr_packed | CMP_FAIL NOT_EQUAL | CMP_FAIL NOT_EQUAL stage1 | same |
| IK/k05_struct_inout_var | PASS_CMP STRICT_EQUAL | objects PASS_CMP STRICT_EQUAL | same |
| IK/k06_struct_ports_iface | PASS_CMP STRICT_EQUAL | objects PASS_CMP STRICT_EQUAL | same |
| IK/k07_struct_wire | CMP_FAIL NOT_EQUAL | CMP_FAIL NOT_EQUAL stage1 | same |
| IK/k08_struct_enum_member | CMP_FAIL NOT_EQUAL | CMP_FAIL NOT_EQUAL stage1 | same |
| IK/k09_pkgtype_ctl | PASS_CMP STRICT_EQUAL | objects PASS_CMP STRICT_EQUAL | same |
| IK/k10_two_insts | PASS_CMP STRICT_EQUAL | objects PASS_CMP STRICT_EQUAL | same |
| IK/k11_mp_in_conn | PASS_CMP STRICT_EQUAL | objects PASS_CMP STRICT_EQUAL | same |
| IK/k12_gen_inst | PASS_CMP STRICT_EQUAL | objects PASS_CMP STRICT_EQUAL | same |
| IK/k13_local_typedef | PASS_CMP STRICT_EQUAL | objects PASS_CMP STRICT_EQUAL | same |
| IK/k14_union | CMP_FAIL NOT_EQUAL | CMP_FAIL NOT_EQUAL stage1 | same |
| PP/p01_func_two | PASS_CMP STRICT_EQUAL | objects PASS_CMP STRICT_EQUAL | same |
| PP/p02_func_spaces | PASS_CMP STRICT_EQUAL | objects PASS_CMP STRICT_EQUAL | same |
| PP/p03_func_three | PASS_CMP STRICT_EQUAL | objects PASS_CMP STRICT_EQUAL | same |
| PP/p04_inst_named | CMP_FAIL NOT_EQUAL | CMP_FAIL NOT_EQUAL stage1 | same |
| PP/p05_multiline | PASS_CMP STRICT_EQUAL | objects PASS_CMP STRICT_EQUAL | same |
| PP/p06_one_arg_ctl | PASS_CMP STRICT_EQUAL | objects PASS_CMP STRICT_EQUAL | same |
| PP/p07_concat_body | PASS_CMP STRICT_EQUAL | objects PASS_CMP STRICT_EQUAL | same |
| PP/p08_sysfunc | PASS_CMP STRICT_EQUAL | objects PASS_CMP STRICT_EQUAL | same |
| PP/p09_func_expr_args | PASS_CMP STRICT_EQUAL | objects PASS_CMP STRICT_EQUAL | same |
| PP/p10_tab_spaces | PASS_CMP STRICT_EQUAL | objects PASS_CMP STRICT_EQUAL | same |
| CO/o01_ref | PASS_CMP STRICT_EQUAL | objects PASS_CMP STRICT_EQUAL | same |
| CO/o02_bitsel_concat | PASS_CMP STRICT_EQUAL | objects PASS_CMP STRICT_EQUAL | same |
| CO/o03_partsel | PASS_CMP STRICT_EQUAL | objects PASS_CMP STRICT_EQUAL | same |
| CO/o04_ips | PASS_CMP STRICT_EQUAL | objects PASS_CMP STRICT_EQUAL | same |
| CO/o05_member | PASS_CMP STRICT_NOTEQUAL | PASS_CMP STRICT_EQUAL | MOVED |
| CO/o06_funccall | CMP_FAIL NOT_EQUAL | CMP_FAIL NOT_EQUAL stage1 | same |
| CO/o07_syscall | PASS_CMP STRICT_NOTEQUAL | PASS_CMP STRICT_EQUAL | MOVED |
| CO/o08_ternary | PASS_CMP STRICT_EQUAL | objects PASS_CMP STRICT_EQUAL | same |
| CO/o09_repl | PASS_CMP STRICT_EQUAL | objects PASS_CMP STRICT_EQUAL | same |
| CO/o10_ips_member | PASS_CMP STRICT_EQUAL | objects PASS_CMP STRICT_EQUAL | same |
| CO/o11_ips_minus | PASS_CMP STRICT_EQUAL | objects PASS_CMP STRICT_EQUAL | same |
| CO/o12_ips_xor | PASS_CMP STRICT_EQUAL | objects PASS_CMP STRICT_EQUAL | same |
| CO/o13_member_xor | PASS_CMP STRICT_NOTEQUAL | PASS_CMP STRICT_EQUAL | MOVED |
| CO/o14_funccall_ips | PASS_CMP STRICT_NOTEQUAL | PASS_CMP STRICT_NOTEQUAL fullname | same |
| CO/o15_ips_nocast | PASS_CMP STRICT_EQUAL | objects PASS_CMP STRICT_EQUAL | same |
| CO/o16_member_nocast | PASS_CMP STRICT_EQUAL | objects PASS_CMP STRICT_EQUAL | same |
| CO/o17_syscall_nocast | CMP_FAIL NOT_EQUAL | CMP_FAIL NOT_EQUAL stage1 | same |
| BS/s01_isunknown | PASS_CMP STRICT_EQUAL | objects PASS_CMP STRICT_EQUAL | same |
| BS/s02_func | PASS_CMP STRICT_EQUAL | objects PASS_CMP STRICT_EQUAL | same |
| BS/s03_concat | PASS_CMP STRICT_EQUAL | objects PASS_CMP STRICT_EQUAL | same |
| BS/s04_cast | PASS_CMP STRICT_EQUAL | objects PASS_CMP STRICT_EQUAL | same |
| BS/s05_ternary | PASS_CMP STRICT_EQUAL | objects PASS_CMP STRICT_EQUAL | same |
| BS/s06_partsel | PASS_CMP STRICT_EQUAL | objects PASS_CMP STRICT_EQUAL | same |
| BS/s07_path | PASS_CMP STRICT_EQUAL | objects PASS_CMP STRICT_EQUAL | same |
| BS/s08_unary | PASS_CMP STRICT_EQUAL | objects PASS_CMP STRICT_EQUAL | same |
| BS/s09_repl | PASS_CMP STRICT_EQUAL | objects PASS_CMP STRICT_EQUAL | same |
| BS/s10_syscall_in_op | PASS_CMP STRICT_EQUAL | objects PASS_CMP STRICT_EQUAL | same |
| BS/s11_signed | PASS_CMP STRICT_EQUAL | objects PASS_CMP STRICT_EQUAL | same |
| BS/s12_countbits | PASS_CMP STRICT_EQUAL | objects PASS_CMP STRICT_EQUAL | same |
| BS/s13_bits_whole | PASS_CMP STRICT_EQUAL | objects PASS_CMP STRICT_EQUAL | same |
| BS/s14_onehot | PASS_CMP STRICT_EQUAL | objects PASS_CMP STRICT_EQUAL | same |
| TL/t01_ca | PASS_CMP STRICT_EQUAL | objects PASS_CMP STRICT_EQUAL | same |
| TL/t02_netdecl | CMP_FAIL NOT_EQUAL | PASS_CMP STRICT_EQUAL | MOVED |
| TL/t03_varinit | CMP_FAIL NOT_EQUAL | CMP_FAIL NOT_EQUAL stage1 | same |
| TL/t04_gen | CMP_FAIL NOT_EQUAL | CMP_FAIL NOT_EQUAL stage1 | same |
| TL/t05_real_lhs | CMP_FAIL NOT_EQUAL | CMP_FAIL NOT_EQUAL stage1 | same |
| TL/t06_child | PASS_CMP STRICT_EQUAL | objects PASS_CMP STRICT_EQUAL | same |
| TL/t07_int_lhs | PASS_CMP STRICT_EQUAL | objects PASS_CMP STRICT_EQUAL | same |
| TL/t08_frac | PASS_CMP STRICT_EQUAL | objects PASS_CMP STRICT_EQUAL | same |
| TL/t09_op_ctl | PASS_CMP STRICT_EQUAL | objects PASS_CMP STRICT_EQUAL | same |
| TL/t10_ps_unit | PASS_CMP STRICT_EQUAL | objects PASS_CMP STRICT_EQUAL | same |
| TL/t11_narrow | PASS_CMP STRICT_EQUAL | objects PASS_CMP STRICT_EQUAL | same |
| TL/t12_always | PASS_CMP STRICT_EQUAL | objects PASS_CMP STRICT_EQUAL | same |
| TL/t13_gen_netdecl | CMP_FAIL NOT_EQUAL | PASS_CMP STRICT_EQUAL | MOVED |
| TL/t14_shortreal_lhs | CMP_FAIL NOT_EQUAL | CMP_FAIL NOT_EQUAL stage1 | same |
| TL/t15_paren | PASS_CMP STRICT_EQUAL | objects PASS_CMP STRICT_EQUAL | same |
| TL/t16_netdecl_narrow | CMP_FAIL NOT_EQUAL | PASS_CMP STRICT_EQUAL | MOVED |
| TL/t17_netdecl_frac | CMP_FAIL NOT_EQUAL | PASS_CMP STRICT_EQUAL | MOVED |
| TL/t18_netdecl_ps | CMP_FAIL NOT_EQUAL | PASS_CMP STRICT_EQUAL | MOVED |
| TL/t19_realtime_lhs | CMP_FAIL NOT_EQUAL | CMP_FAIL NOT_EQUAL stage1 | same |
| TL/t20_netdecl_int | CMP_FAIL NOT_EQUAL | PASS_CMP STRICT_EQUAL | MOVED |
| TL/t21_netdecl_int_lit_ctl | PASS_CMP STRICT_EQUAL | objects PASS_CMP STRICT_EQUAL | same |
| TL/t22_ca_int_lit_ctl | PASS_CMP STRICT_EQUAL | objects PASS_CMP STRICT_EQUAL | same |
| IR/i01_ips_plus | PASS_CMP STRICT_EQUAL | objects PASS_CMP STRICT_EQUAL | same |
| IR/i02_ips_minus | PASS_CMP STRICT_EQUAL | objects PASS_CMP STRICT_EQUAL | same |
| IR/i03_bitsel | PASS_CMP STRICT_EQUAL | objects PASS_CMP STRICT_EQUAL | same |
| IR/i04_ips_const_ctl | PASS_CMP STRICT_EQUAL | objects PASS_CMP STRICT_EQUAL | same |
| IR/i05_ips_concat | PASS_CMP STRICT_EQUAL | objects PASS_CMP STRICT_EQUAL | same |
| IR/i06_ips_op | PASS_CMP STRICT_EQUAL | objects PASS_CMP STRICT_EQUAL | same |
| IR/i07_localparam | PASS_CMP STRICT_EQUAL | objects PASS_CMP STRICT_EQUAL | same |
| IR/i08_ips_override | PASS_CMP STRICT_EQUAL | objects PASS_CMP STRICT_EQUAL | same |
| IR/i09_ips_paren | PASS_CMP STRICT_EQUAL | objects PASS_CMP STRICT_EQUAL | same |
| IR/i10_ips_selbase | PASS_CMP STRICT_EQUAL | objects PASS_CMP STRICT_EQUAL | same |
| IR/i11_top_ctl | PASS_CMP STRICT_EQUAL | objects PASS_CMP STRICT_EQUAL | same |
| IR/i12_gen_in_child | PASS_CMP STRICT_EQUAL | objects PASS_CMP STRICT_EQUAL | same |

## Residues (tools/probe/r11u585repro/cases, NOT_EQUAL on both binaries; first differing object, golden / ours)

- RE g04 (`logic [7:0] v = R`): golden a REAL constant as the variable's vpiExpr / none.
  g07 g08 (generate-scope written `assign` of a real parameter): golden the constant / ref_obj
  or none. g09 (package real read in a module): golden a constant (the package value sized 32, the read a REAL constant size 64) / ours a ref_obj `pk::R`. g12 (a real
  override): golden REAL:2.75 size 64 / UINT:2. g14 g15 g32 (realtime, shortreal): golden
  time_typespec / short_real_typespec, ours real_typespec. g19 g23 (whole-valued real
  parameter, R-RE of pass 572): golden UINT at the Lhs width / REAL. g20 (interface): golden
  a cont_assign in the interface instance with the constant / ours the constant at its param_assign. g26 (an `int` parameter onto a net declaration): golden size 8 / 32.
- UC u05 u06 u08 (part-select Lhs, net declaration, generate scope): golden folds to BIN at
  the concat width / ours keeps the call (the sysFold arm is not reached there). u20
  (`$signed`): golden INT:65363 / BIN. u26 (x digits in a parameter): golden an elaborated
  cont_assign with `16'b0000000001x10011` / ours shares the definition's. u34 (`$unsigned(8'h53)`, pass 572 uc13).
- IK k03 (unpacked array of an anonymous struct member: golden a doubled struct_net / an
  array_net), k04 k08 (net / var kind), k07 (`wire struct`: struct_net / logic_net), k14
  (union, pass 574 k01: interface_inst).
- PP p04 (instance by macro): the spans now match; golden's port high-conn ref_obj / none.
- CO o06 (`T'(f(z))`): golden no typespec reference on the argument / ours one; o17
  (`$unsigned(z)` without a cast): golden a ref_typespec on the call / ours none.
- TL t03 (variable initializer: golden the constant as the variable's vpiExpr / none), t04
  (generate-scope written `assign`: golden a fresh constant with decompile / the shared
  definition constant), t05 (`real` Lhs: golden size 32, decompile `2` / size 64), t14 t19
  (shortreal / realtime output: net vs var kind first).

Earlier passes' residues this pass converts (byte change, EQUAL by grid.sh; not in the probe
harness, they live under tools/probe): tools/probe/r11u578repro/cases/TL/tl10 (`wire [63:0] w
= 5ns`) and tools/probe/v11u572repro/cases/UC/u02_params (`$unsigned({A, B})` of two
parameters).

## Switch-off identity

904 cases (the 163 of this grid and the 741 under r11u572/574/577/578repro and their
verifiers, tests/ and tools/): `R11U585_OFF=1`, and the four switches set together, write the
pristine (base) binary's bytes on every one. With the laws on, 32 cases change bytes: the 30
moved cells of this grid and the two earlier residues above. A first version of
§ genCaCastOrphanPathCallOps585 also changed tests/probe/v11u577repro/cases/CO/d05 (a member
path with a select element) from one two-object fullname difference to another; the law
was restricted to paths of plain names and d05 keeps its bytes.

## On/off scan (onoff.py, the pass binary with and without R11U585_OFF, and the base binary)

43829 rows (probe, surelog and uhdm2rtlil in both modes, fence-filtered): 30 DIFF, 0 OFFDIFF
(the switched-off bytes equal the base binary's on every row), 0 TIMEOUT. The DIFF rows: the
29 moved cells of this pass's probe cases (each named by one switch alone), and
tests/probe/r11u204verify/cases/K/k1 (R11U585_CASTORPHANPC_OFF: `T'(s.a)` in a generate
scope, STRICT_NOTEQUAL fullname(2) -> EQUAL by grid.sh: golden's `a` reads its bare name).
No suite row changes bytes. Predicted movers of the gate: probe r11u204verify/cases/K/k1
STRICT_NOTEQUAL -> EQUAL; 132 new cases r11u585repro (126 EQUAL, 6 STRICT_NOTEQUAL); plus
pass 580's movers on the base.

Gate results: gate.txt in this directory (written after the law index).
