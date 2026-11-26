# r11u546: placement heads — gen-scope `reg` references, v1.88's nested-call evaluation, package-parameter actuals, reference actuals under an unreduced operation

Implementer pass. No independent verifier has run yet, and there was no full tests/sweep.sh run (the
master gates at landing). Base fd6796083 (passes 494-543 landed; the work started at 59c40ae70 and was
rebased twice, onto 3e518cbfe and fd6796083). Direction in every note: LHS / `-` / golden = Surelog
v1.88; RHS / `+` = ours.

## Census heads taken

From the HEAD census of the placement heads (row directories /tmp/int542). Each row was re-run at
base; every status matched the control.

| head | rows taken | first divergence (LHS golden / RHS ours) | law |
|---|---|---|---|
| 12 `<null>` / logic_net under gen_scope | genscope_reg_decl_init, genscope_memory_byte_enable_write, genscope_memory_pipe_shift_sync, genscope_two_procs_same_reg (d/t) | a cont_assign `ref_obj` naming a gen-local `reg`: no actual / the gen_scope's logic_net | § genRegRefUnbound546 |
| 36 `<null>` / ref_typespec under func_call | const_fold_func, NestedCallsOfTheSameFunction (d/t) | nested call actual `flip(inp)`, `aes_mul2(x)`: bare / stamped with the outer formal | § nestedCallFormalNameAbort546 |
| 9 ref_typespec under operation, 3 under constant | NestedFuncSameFormal (d/t; moves its first divergence only) | `outer(inner(a ^ b))`: the operation stamped with inner's formal / bare | § nestedCallArgEvalStamp546, § nestedCallFoldStampsValue546 |
| 20 `<null>` / ref_typespec under ref_obj | pow_exponent_self_determined (d/t) | `e >= 2**(f(sel))-1`, `e >= f(sel)`: `sel` bare / stamped | § caOpRefArgBare546 |
| 3 ref_typespec under constant | PkgParamAsFunctionArg (d/t) | `get_first(pkg::P)`: the substituted constant stamped with the formal / bare | § pkgParamConstArgTs546 |

Not taken (different faces, single tests, measured at base): rank 3's const_func_case_chain (a body
literal `return 32` stamped with the function's return typespec by the evaluation),
func_port_implied_dir (`output integer w = bar(4)`: the folded variable initializer carries bar's
return typespec), StructParamPatternInitCast (a package pattern member literal stamped with the
member type), bits_of_local_typedef (rank 13: span and typespec owner of a `$bits` fold),
typedef_chain_dims (ranks 19/32: packed_array_var vs logic_var), CastAssignmentPattern (rank 9:
cast pattern folded), inst_port_func_call_actual / PortActualFuncCall (rank 20: instance port
actuals, implicit nets), rank 8 and 34 rows (large diffs, not decoded).

## Laws

`R11U546_OFF` drops all six. All are in src/ExprEmit.cpp except § genRegRefUnbound546
(src/ModuleEmit.cpp, emitGenScopes' net loop). No per-pass state.

| law | switch | Surelog / UHDM | rule |
|---|---|---|---|
| § genRegRefUnbound546 | R11U546_GENREG_OFF | the elaborated references get their actual from `ref_obj::DeepCopy`'s `bindAny(VpiName())` (UHDM build/generated/src/ref_obj.cpp:108-109) | A generate block's `reg` local (net-ified as a logic_net, vpiNetType 48) is no longer filed in netMap: like the block's other logic_nets and struct_nets (§ genStructNetOwnRefUnbound525) the block's own cont_assign references stay unbound, with or without a declaration initializer. A reference from a nested block still binds through the one-hop namesake walk (g13, g14); an instance port actual still binds (g15, g17). |
| § nestedCallFormalNameAbort546 | R11U546_NESTABORT_OFF | v1.88 `ExprEval::evalFunc` (third_party/Surelog/third_party/UHDM/templates/ExprEval.cpp:8429-8463): an actual that is a user call left non-constant (reduceExpr keeps a call whose result names its formals, :6494-6509) is tested with `exprRefsName` (:4102-4149) against the NESTED callee's formal names; a hit returns nullptr before the stamp (:8464-8470) | That actual and every later actual of the call stay bare and unsized. The test reads the caller's spelling: `flip(flip(inp))` with a port `inp` and formal `inp` aborts (n02), `flip(flip(a))` does not (n01). |
| § nestedCallFoldStampsValue546 | R11U546_NESTFOLD_OFF | a nested call that folds hands evalFunc a NEW constant (the stored return value), and the stamp lands on it | The listing's nested func_call is not stamped when slang folds it to a constant (n05 `flip(flip(4'd3))`). |
| § nestedCallArgEvalStamp546 | R11U546_NESTARG2_OFF | the nested call is reduced by evaluating it (:6478-6509), and ITS binding loop stamps its own actuals first | Under a call that is a continuous assignment's whole right side, a constant or operation actual of a nested call (depth 2) is stamped with the nested formal's typespec (n05 `4'd3`, n12 `inner(a ^ b)`, n15). |
| § caOpRefArgBare546 | R11U546_CAOPREF_OFF | reduceExpr's constantOperands pre-check (ExprEval.cpp:4341-4364) refuses an operation beside a port, net or variable, so the call below it is never evaluated | The reference twin of § caOpConstArgBare516 in the elaborated view: a ref_obj / select actual of a call on such a path stays bare (r01 `e >= f(sel)`, r04 `e >= 2**(f(sel))-1`, r08 `e + f(sel)`). The definition view stays § opCtxRefArgBare201's. |
| § pkgParamConstArgTs546 | R11U546_PKGPARAMARG_OFF | a package parameter actual is substituted by its folded constant; evalFunc stamps it like any reduced actual (:8464-8470) | The constant (a PACKAGE parameter read; a module parameter stays a ref_obj) of a call that is a continuous assignment's whole right side wears the formal's typespec and keeps the parameter's own width (r10earl32repro a4_text e6). Abstains under an operation, in a process, in a formal's default (r10earl32repro v2_pos), in a net declaration assignment (p05). This is the rule r10earl32 R1 built and left out; its over-fires are the abstentions. |

Switch check: 55 grid cases x 10 settings (`slang-uhdm <case>/dut.sv --nobuiltin`, md5 of the database).
`R11U546_OFF=1` and all six switches together: 55 of 55 byte-identical to the pristine fd6796083
binary. Each switch alone changes only its own law's cases (table below). Delete the output before
each run: `-o` does not truncate.

## Grid (cmp, pristine fd6796083 -> this pass)

EQUAL cases are under tests/probe/r11u546repro/cases/{G,N,P,R}/ with LAW files (44 EQUAL, 5
STRICT_NOTEQUAL on this pass's binary: p01 p06 p12 `file` of the folded constant, p07 `line`,
p11 `type`, the last two unchanged from pristine). The residues stay in
tools/probe/r11u546repro/cases/.

| case | shape | pristine | this pass |
|---|---|---|---|
| G/g01 | gen `reg r;` always-driven, `assign q = r` | NE | EQ |
| G/g02 | the same with `= 8'h00` | NE | EQ |
| G/g03 | `reg r = 8'h5a; assign q = r` (constant folds) | EQ | EQ |
| G/g04 | gen `reg r; assign r = d; assign q = r` | NE | EQ |
| G/g05 | module-scope reg with init (control) | EQ | EQ |
| G/g06 | gen reg read in an always (control) | EQ | EQ |
| G/g07 | gen reg with a module-body namesake wire | NE | EQ |
| G/g08 | gen `logic r = 0` (a variable, control) | EQ | EQ |
| G/g09 | for-generate reg with init | NE | EQ |
| G/g11 | `assign q = r + 1` | EQ | EQ |
| G/g12 | scalar reg with init | NE | EQ |
| G/g13, g14 | reference from a nested gen block | EQ | EQ |
| G/g15, g17 | gen reg as an instance port actual | EQ | EQ |
| G/g16 | `reg t; assign t = r` (target reg) | NE | EQ |
| G/g18 | for-generate reg without init | NE | EQ |
| G/g19 | `assign q = r[3]` | EQ | EQ |
| N/n01 | `flip(flip(a))` (names differ) | EQ | EQ |
| N/n02 | `flip(flip(inp))`, port named like the formal | NE | EQ |
| N/n03, n09, n11 | `g(flip(a), 3)`, `g(4'd3, flip(a))`, `g(flip(a), b)` | EQ | EQ |
| N/n04 | `g(flip(inp), 3)`: the later constant stays bare and 64-bit | NE | EQ |
| N/n05 | `flip(flip(4'd3))` | NE | EQ |
| N/n06 | package `m2(m2(x))` in `m4(x)` | NE | EQ |
| N/n07 | the same with formal `y` | EQ | EQ |
| N/n08 | `flip(flip(a))` in a child instance | EQ | EQ |
| N/n12 | `outer(inner(a ^ b))` (package) | NE | EQ |
| N/n13 | `outer(inner(a))` | EQ | EQ |
| N/n15 | `flip(flip(a ^ b))` (module) | NE | EQ |
| N/n16 | `f2(f1(a))` | EQ | EQ |
| P/p01 | `assign a = get_first(pkg::P)` | NE | STRICT |
| P/p02 | `get_first(pkg::P) & b` | EQ | EQ |
| P/p04 | always_comb | EQ | EQ |
| P/p06 | in a child instance | NE | STRICT |
| P/p07 | localparam initializer | STRICT | STRICT |
| P/p09 | `get_first(pkg::P) + 2'd1` | EQ | EQ |
| P/p10 | int package parameter, int formal | NE | EQ |
| P/p11 | module parameter (control) | STRICT | STRICT |
| P/p12 | package function `pkg::get_first(pkg::P)` | NE | STRICT |
| R/r01 | `e >= eb(sel)` | NE | EQ |
| R/r02 | `P >= eb(sel)` (control, reduces) | EQ | EQ |
| R/r03 | `eb(sel) + 1` (control) | EQ | EQ |
| R/r04 | `e >= 2**(eb(sel))-1` | NE | EQ |
| R/r05 | `eb(sel) < e` | NE | EQ |
| R/r06 | r01 in a child instance | NE | EQ |
| R/r07 | `e >= eb(sel[2:0])` | EQ (strict differs) | EQ |
| R/r08 | `e + eb(sel)` | NE | EQ |

Residues (both binaries NOT_EQUAL, tools/probe/r11u546repro/cases):

| case | first divergence (golden / ours) |
|---|---|
| G/g10 | gen `wire r = d;`: the net-decl-assign's Rhs `ref_obj d` (a module port) unbound / bound |
| N/n10 | `g(k(a), 3)` with `k` returning a constant: golden evaluates `k(a)` to 5 (no stamp on the call) and folds the whole right side to 6 / ours stamps the call |
| N/n14 | `outer(inner(2'b10))`: golden folds to `BIN:11` with outer's return typespec / ours `UINT:3` (the NestedFuncSameFormal `z` row) |
| P/p03 | wildcard-imported `get_first(P)`: golden rebinds the package parameter's own typespec / ours a constant |
| P/p05 | `wire w = get_first(pkg::P)`: golden folds the whole initializer / ours keeps the call |
| P/p08 | the call in a generate block: golden folds / ours keeps the call |

The r10earl32repro arm files and r10earl_repro/vi.sv (package-parameter actuals in every context)
move toward golden on this binary; no object of ours is newly different (dump-diff line multiset
compared against pristine).

## Movers

Predicted by name before measuring: uhdm2rtlil genscope_reg_decl_init, genscope_two_procs_same_reg,
genscope_memory_byte_enable_write, genscope_memory_pipe_shift_sync, const_fold_func,
NestedCallsOfTheSameFunction, pow_exponent_self_determined, PkgParamAsFunctionArg (d and t each);
NestedFuncSameFormal stays CMP_NOTEQUAL (residue n14).

Measured on this pass's binary against the fd6796083 control (/tmp/int541), main-checkout
harnesses with `--filter`, fenced rows excluded:

| stage | rows | unchanged | moved |
|---|---|---|---|
| uhdm2rtlil (10 target tests + 60 random CMP_EQUAL, d/t) | 140 | 124 | 16 |
| Surelog suite (2 target tests + 40 random, d/t) | 84 | 84 | 0 |
| probe (300 random) | 300 | 300 | 0 |
| sv-tests (40 random) | 40 | 40 | 0 (regressions 0) |

The 16 movers are exactly the predicted ones:

| row (d and t) | control | this pass |
|---|---|---|
| uhdm2rtlil genscope_reg_decl_init | CMP_NOTEQUAL | CMP_EQUAL / strict equal |
| uhdm2rtlil genscope_two_procs_same_reg | CMP_NOTEQUAL | CMP_EQUAL / strict equal |
| uhdm2rtlil const_fold_func | CMP_NOTEQUAL | CMP_EQUAL / strict equal |
| uhdm2rtlil NestedCallsOfTheSameFunction | CMP_NOTEQUAL | CMP_EQUAL / strict equal |
| uhdm2rtlil pow_exponent_self_determined | CMP_NOTEQUAL | CMP_EQUAL / strict equal |
| uhdm2rtlil genscope_memory_byte_enable_write | CMP_NOTEQUAL | STRICT_NOTEQUAL (col(2): the `wa[3*n +: 3]` indexed_part_select span) |
| uhdm2rtlil genscope_memory_pipe_shift_sync | CMP_NOTEQUAL | STRICT_NOTEQUAL (col(2)) |
| uhdm2rtlil PkgParamAsFunctionArg | CMP_NOTEQUAL | STRICT_NOTEQUAL (file(1): the folded `x[1]` constant's location) |

Surelog NestedFuncSameFormal d/t stay CMP_NOTEQUAL: the first divergence moved from `x`'s
`a ^ b` stamp to `z = outer(inner(2'b10))`'s folded value (residue n14). The law trace
(`R11U546_TRACE`) fired in the sampled rows only on the movers above, NestedFuncSameFormal and one
probe case that stayed EQUAL.

The binary measured was built before a comment-only edit of the Surelog line citations in
src/ExprEmit.cpp.
