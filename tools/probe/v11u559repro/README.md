# v11u559repro — verifier of pass 559

Verdict: **ACCEPT-WITH-FIX**.

Base dc28b87b8 (72f825d1e + the verified pass 558; slang v12.2, Surelog and UHDM v1.92,
uhdm2rtlil v0.71), newer than the implementer's base (1b1d46ddd). The implementer's patch applied
with `git apply -3`; one conflict, src/law/LawState.h, where pass 556 and pass 559 each appended a
section at the end of the file: both kept (pass 556's `unitVarImportCache556`, then pass 559's
`varSelClobberMemo559`), braces balanced. Direction everywhere: LHS / golden = Surelog v1.92,
RHS = ours.

Drivers: `grid.sh <root> <outdir> <tag>=<binary>... -- <case dirs>` (two jobs; `run1.sh` runs
scripts/converge.sh, Surelog `-parse -nobuiltin -nocache`, ours `--nobuiltin`, then
uhdm-strictcmp: EQUAL / STRICT_NE / NE); `ident.sh <root> <reference bin> <bin> <outdir>
<env>...` (byte comparison of the .uhdm on the moved uhdm2rtlil rows in both modes, the
implementer's cases, the r11u148share E cases and the cases of this pass). Cells:
tests/probe/v11u559repro/cases (EQUAL or STRICT_NOTEQUAL on the verified binary, with `LAW`),
tools/probe/v11u559repro/cases (residues and controls, NE on the verified binary).

## Reproduced

The implementer's grid (tests/probe/r11u559repro, tools/probe/r11u559repro, r11u148share E/e05)
reads exactly as its README on my build of its patch and on the verified binary: v01 v03 v04 v06
v08 v09 e05 NE -> EQUAL, v07 v10 v11 v12 EQUAL -> EQUAL, v02 v05 NE -> NE.

## What broke

### 1. § loopRunsAssigns559 folds a call Surelog's run never finishes (pristine right, patched wrong)

| cell | shape | pristine | implementer | verified |
|---|---|---|---|---|
| L/l25 | `for (...) begin acc = i + a; $display("x"); end f = acc;`, static | EQUAL | STRICT_NE (UINT:3) | EQUAL |
| L/l28 | `$display` after the loop | EQUAL | STRICT_NE | EQUAL |
| L/l31 | `void'(g(i))` in the loop body | EQUAL | STRICT_NE | EQUAL |

Surelog's `ExprEval::evalStmt` has an arm for case, if / if-else, begin, named begin, assignment,
assign, repeat, for, return, while, do-while, continue, break and `++` / `--`
(third_party/Surelog/third_party/UHDM/templates/ExprEval.cpp:8099-8364); any other statement
(a system or user task call, a void'() call, foreach, ...) takes `default:` and sets invalidValue
(:8365-8373): the call is kept. Pristine kept these calls only because its definite-assignment walk
withheld RequireConstant for the static local; the law lifted that and slang folded. Controls
L/l26 (`$display` without a loop) and L/l27 (automatic) are STRICT_NE on pristine already: an older
residue of the fold sites (they fold whatever slang folds), not this pass.

Fix (src/EmitHelpers.h `evalStmtRuns559`, switch `R11V559_LOOPSTMT_OFF`): the law claims a loop
only when every statement of the subroutine is one evalStmt runs; otherwise it abstains (pristine
behaviour).

### 2. § varSelWriteClobbers559 writes values Surelog does not compute (wrong values; the model's own claim fails)

The model stored slang's CONVERTED right-hand side (`ae.right()` already has the target's width)
and read a whole clobber back as bit k whatever the stored constant's typespec. Surelog stores the
reduced right-hand side itself (setValueInInstance, ExprEval.cpp:7417, :7672, :7912-7917), and a
read `st[k]` of a whole constant is reduceBitSelect (:2054-2154) with getWordSize (:2860) of that
constant's typespec: the right-hand side's own (a formal's value carries the formal's typespec,
evalFunc :8478-8484; a local's stored value its own) or, for a literal, the array's element
typespec (:7896-7910). byte / shortint / longint and multi-range bit elements read 8 / 16 / 64 /
the last range's width; an int element reads 32 bits of a constant wider than 32; an int / byte
formal or an int local reads its own word.

| cell | shape | golden | pristine | implementer | verified |
|---|---|---|---|---|---|
| W/w35 | `st[1][2] = 4'b1010; f = st[1] ^ a` | 0 | 1 (NE) | 1 (NE) | 0 EQUAL |
| W/w36, X/x_neg_row31/33/40, W/w43 | `st[k][1] = -1` | 0 | 5 or call | 1 | abstains (pristine) |
| R/r11, R/r14 | `st[0] = 8'hF3` (literal or formal) on a 4-bit element | 243 | 3 | 3 | abstains |
| R/r01, r02, r03, r08 | clobber by a byte / int formal, an int local, unsized 6 into an int element | 7 | 1 | 1 | abstains |
| X/x_byte_wide, x_shortint_wide, x_longint_wide, W/w06 | wide clobber, byte / shortint / longint / bit [1:0][3:0] element | call kept | folded | folded | abstains |

All of these were NE on pristine too (no pristine-right cell broke), but the implementer's binary
folded with a value the model claimed is Surelog's and is not; the pass's own premise is that the
model writes only where Surelog really computes that value. The implementer's README states the
element-width guard ("a value wider than the element: slang truncates, Surelog keeps it") but the
guard read the converted value and never fired.

Fix (src/TaskFuncEmit.cpp `write559` and `clobRhs559`, switch `R11V559_CLOBSHAPE_OFF`): the
value stored is the self-determined right-hand side; a signed negative one abstains; an element
write wider than the element abstains; a clobber is modelled only for a literal or a bit / part
select of a formal (element type a bit / logic scalar or one-dimensional vector; an int / integer
element only for a sized literal of at most 32 bits) or a formal itself (a bit / logic scalar or
descending one-dimensional vector). Cost: W/w01-w03, X/x_byte_r0, x_shortint_r0, x_longint_r0
(byte / shortint / longint elements, golden equal to the model by a word-size wrap coincidence)
and X/x_sneg (`-4'sd1`) were EQUAL on the implementer's binary and abstain now (pristine output,
NE). None is a target or a gate row.

## Attack grid (golden = Surelog v1.92; pristine / implementer / verified)

§ varSelWriteClobbers559 (W, X, R): element widths 1-65, byte / shortint / int / integer /
longint / bit / logic / packed 2-D, signed, `[N]` `[0:N-1]` `[H:L]` `[1:2]`, 2-D unpacked, read
before any write, write before any element write, two writes of an element, writes in a loop / if /
else / case, return by `^ | & + - * << == ~`, a return statement, the value re-stored after, a
part-select write, indices a formal / local / expression, right-hand sides a literal / wide
literal / -1 / formal / formal bit / int local / expression, package function, two instances,
generate scope, localparam, non-constant actual. 84 cells (W 50, X 20, R 14), pristine ->
verified: 36 NE -> EQUAL, 11 EQUAL -> EQUAL, 3 STRICT_NE -> STRICT_NE, 34 NE -> NE (the residues
under tools/probe/v11u559repro/cases; among them v02 / v05's shape, `f = st[k]` returned
verbatim, and every cell the fix above makes abstain). No EQUAL cell leaves EQUAL.

§ loopRunsAssigns559 (L): bound a parameter / `<=` / decrementing / zero iterations / nested /
inner bound a formal / break or return in a nested block / while / do-while / repeat / declared
loop variable / bound a local / initializer a formal / one-arm assignment / self read / foreach /
two initializers / `!=` / compound step / enum bound / automatic / system task, void call, `++`.
Pristine -> verified: l02 l03 l05 l11 l18 l19 l20 l21 l22 l30 NE -> EQUAL; l25 l28 l31 EQUAL ->
EQUAL (broken by the implementer's binary, fixed); every other cell unchanged. l17 (`continue` after
the assignment): Surelog writes no database (crash); not a cell.

§ selLhsRootWrite559 (S): packed root bit writes in a loop, an index that is a call, a struct
member, an indexed part select, a concatenation target, a part select, unpacked root, an index
advanced in the body, static, an index read from a local's select. s01 s02 s07 s09 NE -> EQUAL,
s10 NE -> STRICT_NE, the rest unchanged; no break.

## Switch-off identity (cmp of the .uhdm, 118 databases: uhdm2rtlil func_local_array,
packed_func_formal_elem_width, func_table_index_var_select, func_plane_bitsel in both modes, the
implementer's 12 cases, the 18 r11u148share E cases, this pass's 80 cases)

- `R11U559_OFF=1`, and the three law switches together: verified == pristine, 118/118.
- `R11V559_OFF=1`, and the two fix switches together: verified == implementer's binary, 118/118.
- The implementer's binary with `R11U559_OFF=1` or its three switches: == pristine, 38/38 (its own
  set: the rows, its cases, the E cases).

## Gate (one full sweep, all five stages, on the verified binary; base dc28b87b8's baselines)

    probe       regressions=0 conversions=18 changes=0 only-fresh=122 only-committed=0
    surelog     regressions=0 conversions=8 changes=0 only-fresh=0 only-committed=0
    uhdm2rtlil  regressions=0 conversions=4 changes=0 only-fresh=0 only-committed=0
    downstream  regressions=0
    svtests     regressions=0 conversions=0 changes=0

Exit 0. The base holds pass 558 unpromoted, so its movers read here too (the same 27 lines as
pass 558's verified gate: 17 probe conversions, ExplicitPort, ExplicitPortExpressions,
ExplictiPorts, PortExpr in both modes, uhdm2rtlil lrm_header_port_expr in both modes; its 32 new
cases are among the only-fresh). Pass 559's movers: uhdm2rtlil func_local_array default and
testflags CMP_NOTEQUAL -> CMP_EQUAL, probe r11u148share/cases/E/e05_local_unpk_arg NOT_EQUAL ->
EQUAL; only-fresh: the implementer's 10 cases (EQUAL) and this pass's 80 (72 EQUAL, 8
STRICT_NOTEQUAL: L l26 l27, S s04 s06 s10, X x_byte_wide x_shortint_wide x_longint_wide, all
STRICT_NE on pristine too). Exactly the implementer's predicted movers; nothing else.

No independent second verifier ran on the fixes of this pass.
