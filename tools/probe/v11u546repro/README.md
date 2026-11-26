# v11u546: verification of r11u546 (gen-scope `reg` references, v1.88 nested-call evaluation, package-parameter actuals, reference actuals under an unreduced operation)

Verifier pass of tools/probe/r11u546repro. Base 95901f1f8 (pass 544 landed; the implementer's patch
was made at fd6796083 and rebased here without conflict outside tests/LAWS.md, which is regenerated).
Direction in every note: LHS / golden = Surelog v1.88; RHS = ours.

## Verdict

ACCEPT-WITH-FIX. Sixteen pristine-right / patched-wrong cells on legal SystemVerilog (fifteen from
the attack grid, one gate probe case: r11u200dec/cases/S/s14 EQUAL -> NOT_EQUAL), fixed under two
verifier switches; two NE->NE cells where the law wrote a new wrong object, fixed under a third.
`R11V546_OFF` drops all three fixes; `R11U546_OFF` drops the pass (fixes included).

| fix | switch | what broke (golden / patched) | cases |
|---|---|---|---|
| § genRegRefUnbound546 in net-declaration and variable initializers | R11V546_GENREGNDA_OFF | golden binds the block's `reg` in the same block's net-declaration and variable initializers wherever every operation above the reference is a binary operator: `wire [7:0] w = r;`, `r + 8'd1`, `(r + 8'd1) & 8'hf`, `r << 1`, `logic [7:0] w = r & d;`, `reg x = -1; logic [127:0] a = x;` (probe r11u200dec S s14, EQUAL on pristine, NOT_EQUAL on the patch: a gate break); under a unary operator, a concatenation or a conditional it stays unbound as the law has it (`~r`, `-r`, `{r}`, `{r, r} + 16'd1`, `s ? r : d`, `d[0] \|\| ~r`: uhdm2rtlil genscope_memory_pipe_shift_sync `wire rd_cmd_ready = rd_resp_ready[n] \|\| ~rd_resp_valid_pipe_reg;`). The fix files the dropped netMap entries again around the initializer and unbinds the non-binary positions | A a06 a24 a25 a27, F f01 f12 f16 f18 f20, probe s14 (a26 moves NE -> STRICT) |
| § nestedCallFoldStampsValue546 / § nestedCallFormalNameAbort546 fold test | R11V546_BASEDPARAM_OFF | `flip(flip(P))` with `localparam [3:0] P = 4'd6` (any declared type, module parameter or localparam): Surelog does not fold the nested call when its argument reads a parameter whose DECLARATION initializer is a based literal; golden stamps the nested func_call with the outer formal's typespec, the law removed it | B b19, E e01 e11 e23 e24 e27 |
| § nestedCallArgEvalStamp546 after an aborting actual | R11V546_NESTARG2ABORT_OFF | `g2(flip(inp), flip(4'd3))`, `g2(flip(inp), flip(a ^ b))`: the abort at actual 0 stops evalFunc before actual 1 is reduced, so `4'd3` / `a ^ b` stay bare; the law stamped them (NE on both binaries, the law's object newly wrong) | B b10 b11 (NE -> EQUAL) |

The fold test reads the declaration's initializer, not the instance override (E e26 `P = 6`
overridden by `4'd6` folds, e27 `P = 4'd6` overridden by `6` does not); a package parameter folds
whatever its initializer (E e04, e20); a plain decimal initializer folds with any declared type
(E e10 e14 e16-e19 e22).

## Reproduction (fd6796083 binaries, then the rebased final binary)

The implementer's 49 tests/probe cases: 44 EQUAL, 5 STRICT_NOTEQUAL (p01 p06 p12 `file`, p07 `line`,
p11 `type`), every grid cell of the README table reproduced on fd6796083 and again on the final
binary at 95901f1f8. The six tools/probe residues stay NOT_EQUAL on both binaries. Citations checked:
ExprEval.cpp:4102-4149 (exprRefsName), :4341-4364 (constantOperands), :6478-6509 (func_call reduce,
leaks_formal at :6494-6506), :8412 / :8429-8463 (set args, selfRef abort), :8464-8470 (stamp),
:8608 (return value); UHDM generated ref_obj.cpp:108-109 (DeepCopy's bindAny; the path is
third_party/Surelog/build/third_party/UHDM/generated/src, and the ModuleEmit comment's
"DeepClone" is DeepCopy).

## Attack grid (tests/probe/v11u546repro/cases EQUAL, tools/probe/v11u546repro/cases the rest)

cmp verdict, pristine 95901f1f8 > final. 159 cases written, 156 run (b20 `{4{inp[0]}}`: Surelog
killed by the timeout; c01b, c03: Surelog syntax errors on `f(sel)[0]`). On the final binary:
100 EQUAL (moved, LAW files), 14 STRICT_NOTEQUAL, 42 NOT_EQUAL. Pristine-right / final-wrong: 0.
Final golden-vs-ours dump-line distance on the 48 NE->NE cells of the grid (the residues of both passes): 24 closer, 24 unchanged, 0 farther.

| group | axis | cells (pristine>final) |
|---|---|---|
| A gen `reg` | hier read from outside, for/case/else/unnamed blocks, namesake module reg, nested writer, nda, function arg, memory, comb + ca, logic var, two instances, integer, signed init, concat, nested LHS, sibling read, two regs, ternary, instance port part/bit select, variable initializers (bare, operation, nested block, select, concat) | NE>EQ 10 (a01 a03 a05 a07 a09 a14 a17 a23 a28 a31), EQ>EQ 14, ST>ST 2 (a06 a25), NE>ST 1 (a26), NE>NE 4 (a04 a11 a13 a16) |
| F gen `reg` in initializers | for / if blocks, nda and variable initializers: bare, `+`, nested binary, `<<`, `&`, `^` with a port, `~`, `-`, `{r}`, replication, `{.., r[0]}`, conditional, `\|\|` over `~` | NE>EQ 8, EQ>EQ 11, NE>NE 3 (f13 f14 f17) |
| B nested calls | nda, port actual, 3 deep, mixed formals, outer formal name, part/bit select, op arg, named args, abort then fold / op / ref, default arg, package functions, parameter / always / nda / op / port folds, child parameters, depth-3 constant, second-arg nested, two-arg nested, conditional, function body, initial, recursion, unbounded recursion | NE>EQ 19, EQ>EQ 9, ST>ST 2 (b14 b19), NE>NE 6 (b03 b07b b16 b18 b24 b26) |
| C reference under op | unary, conditional, concat, constant / parameter beside, parameter arg, nda, always, `+1`, two args, nested, child, `&&` pair, part / indexed / bit select args, variable beside, port actual, `*`, `<<` | NE>EQ 6, ST>EQ 2, EQ>EQ 5, NE>NE 7 |
| D package parameter | struct, enum, int->int, narrow->wide, wide->narrow, port actual, second port arg, nested, two params, untyped, bit, signed, gen-for, explicit import, select, vector return, int->vector, conditional, child override, package function + struct, dependent localparam | NE>EQ 3 (d08 d19 d22), EQ>EQ 1, NE>ST 1 (d05 `file`), ST>ST 1, NE>NE 16 |
| E nested fold vs parameter kind | module param / localparam with implicit, `logic`, `int`, `signed`, untyped type, sized vs decimal initializer, overrides, package param, literal operation, two literals | NE>EQ 11, EQ>EQ 1, ST>ST 4, NE>ST 3, NE>NE 6 |

Residues (both binaries not equal), ranked by how often the face appears:

| face | cases | first divergence (golden / final) |
|---|---|---|
| package-parameter actual in other contexts | D d02 d02b d03 d04 d06 d07 d09-d14 d16 d20 d23 d24 | golden reduces the whole call (or the actual with another typespec) / ours keeps the call with the stamped constant; e.g. d03 `ge(pkg::EP)`, d04 int->int, d14 the gen-for cell |
| reference actual under an op the law abstains on | C c01 c04 c11 c14 c16 c18 c20 | golden bare / ours stamped (`{2'b0, sel[1]}` operation actual, concat, nested call, `&&` pair, port actual) |
| nested call folds where we keep the call | B b16 b18 b24, E e02 e04 e13 e20 | golden folds the nda / port actual / depth-3 / `4'd3 + 4'd1` / package-param chain whole |
| nested call stamp in port actuals / bit-select concat / op outer | B b03 b07b b26 | `child c(.i(flip(flip(inp))))`: golden bare ref_typespec / ours stamped |
| parameter typespec rebinding | E e15 e25 | the parameter's own ref_typespec (`localparam P = 4'd6`, `'h6`), not the call |
| module port referenced in a generate-block nda | F f13 f14 f17 (and the implementer's g10) | golden leaves `ref_obj s` / `d` (module ports) unbound / ours binds them |
| gen `reg` nested writers / LHS / two instances / signed init | A a04 a16 a11 a13 | the outer block's logic_net listing (a04 a16), a folded initializer constant (a11), a signed constant's typespec (a13) |

## Switch-off identity

Grid: 212 cases (the implementer's 49 + 6 residues, these 156, probe r11u200dec S s14) x 14 settings. `R11U546_OFF=1`
and all six law switches together: 212 of 212 byte-identical to the pristine 95901f1f8 binary. Each
switch alone changes only its own law's cases: GENREG 31, NESTABORT 20, NESTFOLD 23, NESTARG2 16,
CAOPREF 15, PKGPARAMARG 19, R11V546_GENREGNDA_OFF 12 (A a06 a24-a27, F f01 f12 f16-f18 f20, probe s14), R11V546_BASEDPARAM_OFF 12
(E e01 e03 e06 e11 e13 e15 e21 e23-e25 e27, B b19), R11V546_NESTARG2ABORT_OFF 2 (B b10 b11).
Outside the grid: 20 random tests/probe cases and 20 random CMP_EQUAL uhdm2rtlil rows (both modes,
40 databases) x 13 settings (pristine, final, `R11U546_OFF`, all six law switches together, each law
switch alone, each verifier switch alone): every database byte-identical to the pristine one (no
law fires on them).

## Gate (final binary, base 95901f1f8, against the master's control rows of that base)

Full stages, run once on the final binary (main-checkout harnesses at 95901f1f8, the worktree's
check_probe.py for the new cases), each against the control rows of the base with the fenced rows
dropped from both sides:

| stage | rows | unchanged | moved toward | moved away |
|---|---|---|---|---|
| probe | 36119 control + 149 new | 36114 | 5 (r11u144repro grid/pf a, e, r11u149verify pf n04, v11u144repro brk/pf x3 NOT_EQUAL -> STRICT_NOTEQUAL `file`; r11u48repro g1 NOT_EQUAL -> EQUAL) | 0 |
| new probe cases | 149 | | r11u546repro 44 EQUAL + 5 STRICT_NOTEQUAL (p01 p06 p12 `file`, p07 `line`, p11 `type`, as claimed); v11u546repro 100 EQUAL | |
| uhdm2rtlil d/t | 3066 | 3050 | 16 (below) | 0 |
| Surelog suite minus the fenced tests, d/t | 1758 | 1758 | 0 (NestedFuncSameFormal stays CMP_NOTEQUAL, as claimed) | 0 |
| sv-tests | 2346 | 2346 | 0 | 0 |
| downstream | 1533 | 1533 | 0 | 0 |

uhdm2rtlil movers, d and t each, all predicted by the implementer: const_fold_func,
genscope_reg_decl_init, genscope_two_procs_same_reg, NestedCallsOfTheSameFunction,
pow_exponent_self_determined CMP_NOTEQUAL -> CMP_EQUAL (strict equal);
genscope_memory_byte_enable_write, genscope_memory_pipe_shift_sync CMP_NOTEQUAL -> STRICT_NOTEQUAL
(`col`, 2 objects); PkgParamAsFunctionArg CMP_NOTEQUAL -> STRICT_NOTEQUAL (`file`, 1 object).
genscope_memory_pipe_shift_sync reads CMP_NOTEQUAL with the first verifier fix (every reference
bound in an initializer) and STRICT_NOTEQUAL with the final rule.

The five probe movers were not in the implementer's 300-case sample. No promotion was made
(results/*.csv untouched).
