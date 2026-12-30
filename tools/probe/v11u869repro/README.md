# Pass 869, verifier (v11u869repro)

Base: the pushed head d2dcb9e7da (every pass up to 866), the implementer's
patch moved onto it by the master (`git apply -3`, no marker).  Pins slang
v12.3, Surelog and UHDM v2.3, uhdm2rtlil v0.71.5.  Direction in every diff:
LHS / `<` / golden = Surelog; RHS / `>` = ours.  Cells are run in both views
(`-parse` and `-parse -elabuhdm`) with the accept options of
scripts/verify_golden.py, judged by uhdm-cmp, the strict comparator and the
object-key listing (idlist23: kind, name, line:col, parent kind and name).

## Verdict: ACCEPT-WITH-FIX (all three laws)

| law | verdict | site | written twice? |
|---|---|---|---|
| § wholePatternConstExpr869 | ACCEPT | `patternShape403` / `matchPattern403` / `buildMatchOp403` (src/EmitHelpers.h) | it was: the case item's bare constant took its own position argument (0) and its own unparent-then-reparent text; now the case item asks the same whole-pattern arm (`kWholePattern869`, R11V869_ONEPAT_OFF), byte for byte on every probe case of passes 403 and 511 |
| § constVarRegElabVar869 | ACCEPT-WITH-FIX | one reader `regDeclIsVar869` (makeVar, emitGenScopes); `constVarDecl869` / `constDataDecl869` for vpiConstantVariable | it was: the const test stood as its own text at nine sites (two new ones of the pass with two different tests); now every site asks `constVarDecl869` (a symbol) or `constDataDecl869` (the definition view's declaration syntax); the `var` keyword of an ANSI port header (`ansiVarKeywordPort`) is asked by the same reader (R11V869_VARPORT_OFF); the procedural and subroutine locals are its two missing callers (R11V869_CONSTLOCAL_OFF) |
| § toleranceRangeBounds869 | ACCEPT | the ValueRange arm of `emitExpr` (src/ExprEmit.cpp) | the clone test (`contAssignView == 2 or a bound generate cont_assign`) was a second copy of contAssignPatConstParent511's (without its R11V511_GENCA_OFF switch); now both ask `caElabClone511`.  The literal test is the plain range's own (`insideMemberIsLiteral30`); the plain bound and the tolerance operand are parented at different places (the list against the bound's operation), so they stay two lambdas over one predicate |

## Reproduction (rebased.bin, the master's build of the moved patch)

- Probe directories of passes 403, 511, 864, 865, 866 (implementer's and
  verifier's, tests and tools, 647 cases, both views): 645 of 645
  byte-identical to the base per view; 2 cases have no database on either
  binary (slang rejects them: v11u511repro slfail te04, cq04).  The same on
  the verified binary.
- Implementer's grid (69 cells, both views): M 14/16, C 22/24, T 13/15
  STRICT_EQUAL in both views, E 0/14 (unchanged, M4 left), the residues
  m09, m16, t11, t15, c08, c11 as named.  0 cells right before and wrong
  after.  Reproduced.
- Rows (row's own command line from control/base866, golden from the cache;
  keys only golden / only ours):

| row | mode | base | verified | law (switch off gives the base) |
|---|---|---|---|---|
| rand_const | default, testflags | 6/6 CMP_FAIL | STRICT_EQUAL 129 / 39 objects | constVarRegElabVar869 |
| lrm_inside_tolerance | default, testflags | 66/2 CMP_FAIL | STRICT_EQUAL 289 / 199 | toleranceRangeBounds869 |
| Sv2023SoftUnionTolerance | default, testflags | 42/2, 34/2 CMP_FAIL | STRICT_EQUAL 471 / 368 | toleranceRangeBounds869 |
| Verilator/t_cover_toggle.v | default | 6/10 CMP_FAIL | STRICT_EQUAL 672 | constVarRegElabVar869 (`const reg aconst = '0;`) |
| issue_2029 | default, testflags | 19/6, rc 4 | 1/6, rc 0 | wholePatternConstExpr869 |
| issue_1152, issue_67, issue_329, err_enum_instance_scope, port_sign_extend, various_port_sign_extend | both | 16/12, 36/0, 6/6 (col), 5/0 and 7/3 (rc 4), 1/1, 1/1 | unchanged | none |

issue_2029: the one key only golden has is `constant 10:26` (line 10 `assign
z2 = (x == 5) ? 0 : 2;` folded to 0 by golden), the six only ours has are
the operation, its operands and constants of the same line: the base's
six, nothing new.  Our exit status 4 was the exporter's own tally
`slang-uhdm: unsupported constructs encountered: complex conditional`
(`noteUnsupported("complex conditional")`, src/ExprEmit.cpp ConditionalOp):
`patternShape403` refused a constant whole pattern, so the conditional was
dropped and counted.  slang's diagnostics are the same on both binaries;
the status changed because the law writes the conditional.

issue_67: both goldens are `-parse -nobuiltin -nocache -sv` (the
uhdm2rtlil harness adds no `-elabuhdm`, the test has no project.f), the
golden cache's status file reads `OK|` for both modes.  Confirmed.

## What golden writes for an explicit port `.p(expr)` (grid r11u869repro E)

1. A definition-view `logic_net p` at the port name, without typespec.
2. The port `p` (direction as written) with a LowConn `ref_obj work@m.p.p`
   (def view) bound to that net, and a vpiTypedef ref_typespec to a
   zero-width `logic_typespec` at the dot (`.`, line:col of the dot).
3. In the elaborated instance: `logic_net work@m.p` typed by its own copy of
   that zero-width typespec, under vpiNet; the port's LowConn `work@m.p`.
4. An input (or inout) port: a `cont_assign` with vpiNetDeclAssign, Lhs the
   net, Rhs the expression (`part_select r` with its constant bounds), span
   the port name.
5. An output port: an `initial` process holding the assignment `p = expr`
   spanning the port name, Lhs a `ref_obj p` bound to the net, Rhs the
   expression bound to `r`.
6. Both views carry 1 and 2; 3 to 5 are the elaborated half (Surelog
   NetlistElaboration.cpp:2980-3026, CompileHelper.cpp:2366-2420).
7. Ours writes none of it: `emitPorts` (def view) and `emitTopPorts` (top
   instance) skip a port with no internal symbol (`if (!internal)
   continue;`, src/ModuleEmit.cpp), and slang gives `.p(expr)` none.
8. The next pass writes the net and the port in `emitPorts` and
   `emitTopPorts`, the elaborated net, LowConn and typespec in the instance
   writer, the cont_assign (input) or the initial (output) beside it.
9. Its evidence is the parse view of grid E and the input ports; the
   elaborated view of an output or inout port was written while Surelog
   reported an error (below).
10. Not written in this pass.

## Fixes (all under the pass's switches; R11U869_OFF gives the base's bytes, R11V869_OFF the implementer's)

1. `R11V869_VARPORT_OFF` (in `regDeclIsVar869`): `output var reg q` /
   `input var reg d` are variables of golden's elaborated instance (b14,
   b15), a plain `output reg q` / `input reg d` the net (b37, b16).  The
   reader did not see the `var` of a port header; it now asks
   `ansiVarKeywordPort`, the reader makeVar already asks for `var logic`
   ports.
2. `R11V869_CONSTLOCAL_OFF` (StmtEmit.cpp block-local writer, TaskFuncEmit.cpp
   tf-item writer, both also under `R11U869_REGVAR_OFF`): a `const` local of
   a procedural block or subroutine carries vpiConstantVariable at every
   copy golden writes (b29 against b42, c08 against b46, b30 against b45).
   The implementer's residue c08 was this missing caller: it is now a case
   under tests/probe/r11u869repro/cases/C/c08.
3. `R11V869_ONEPAT_OFF` (StmtEmit.cpp pattern case item): the bare constant
   case item goes through the whole-pattern arm.  No byte moves (passes 403,
   511 probe cases, 645 of 645).
4. No switch (byte-identical refactors): `constVarDecl869` at the module
   (emitInstance), interface (emitInterfaceInstance), hoisted array
   (makeHoistHolder77), package (emitPackageVar), class property (four arms
   of emitClassDefn) and generate-block (emitGenScopes) sites;
   `constDataDecl869` at both definition-view generate sites (law 590's
   typed form and this pass's); `kWholePattern869` / `kTaggedValue869` name
   the position arguments -1 / -2 at every caller of patternShape403 and
   matchPattern403; `caElabClone511` is the clone test of
   contAssignPatConstParent511 and of this pass.

### vpiConstantVariable: site x test x golden / base / verified

| site | test before | test now | cell | golden | base | verified |
|---|---|---|---|---|---|---|
| module variable (emitInstance) | kind Variable and flag Const | constVarDecl869 | C c03 | 1 | 1 | 1 |
| interface variable | the same | constVarDecl869 | C c10 (`const reg`) | 1 (logic_var) | net, none | 1 |
| package variable (emitPackageVar) | the same | constVarDecl869 | C c18 | 1 | 1 | 1 |
| class property (scalar and three array arms) | `cp.flags` Const | constVarDecl869 | VC b09 | 1 | 1 | 1 |
| hoisted unpacked array (makeHoistHolder77) | kind and flag | constVarDecl869 | (pass 77's cells) | | | unchanged |
| generate block, elaborated (emitGenScopes, new) | flag Const | constVarDecl869 | C c21, VC b31-b33 | 1 | none | 1 |
| generate block, definition view, integer type (new) | `const` token | constDataDecl869 | C c21, c07 | 1 | none | 1 |
| generate block, definition view, typed (law 590) | `const` token | constDataDecl869 | (pass 590's cells) | | | unchanged |
| procedural block local | none | constVarDecl869 (fix 2) | VC b29, C c08 | 1 at 3 copies | none | 1 |
| subroutine local | none | constVarDecl869 (fix 2) | VC b30 | 1 at 4 copies | none | 1 |
| for-loop variable, port | not legal SystemVerilog (no `const` there) | | | | | |

`var` keyword readers: `hasVarKeywordDecl` (a body DataDeclaration, about
30 callers) and `ansiVarKeywordPort` (an ANSI port header) were and are the
two readers of the keyword; `regDeclIsVar869` is not a third one: it reads
both, plus the const flag, and is asked where a `reg` declaration decides
net against variable.

## Attack grid (held-out, 93 cells, both views; tests/probe/v11u869repro and tools/probe/v11u869repro)

Axes: law 1 the constant's form (unsized, x/z, localparam, enum member,
package constant, system call, real, concatenation, double parentheses,
negative), the place (nested conditional, a match in an arm, a case item
with an expression, with a guard, a struct member, a part select, a class
method, a generate if, two instances); law 2 the declaration (`const var
reg`, `const static reg`, `var logic`, `const int`, two packed dimensions,
`var reg` unpacked, typedef of a typedef, `var` over a reg typedef,
signed, two declarators, initialized), the scope (program, class,
generate if, nested generate block, function, task, initial and always
blocks, child instance in a generate loop, interface, package), the port
(`output var reg`, `input var reg`, `output reg`, `input reg`, `output var
logic`, `input var logic`, non-ANSI `var reg`), the reader (port actual,
hierarchical reference); law 3 real, signed negative, unsized operands, an
expression in parentheses, a call, a parameter pair, a signal center with a
literal tolerance, a relative tolerance in a case item, a constraint, a
dist, covergroup bins, wildcard bins, an assertion, `$`, a function, a class
method, two instances, a generate if, a generate loop with a local Lhs, a
plain range in a procedural `if` and a mixed list.

| law | cells | equal on base | equal verified (both views) | right before, wrong after | residue |
|---|---|---|---|---|---|
| wholePatternConstExpr869 | 22 | 3 | 19 | 0 | a05, a24 (package constant pattern: both the match and the case item, base's), a16 (generate if, definition view) |
| constVarRegElabVar869 | 46 | 17 | 38 | 0 | b06, b34 (unpacked, as c11), b11 (nested generate block, moved 50 to 20 lines), b12 (STRICT_NOTEQUAL fullname: the call's value folded by golden), b24, b41 (interface definition view: our `var` declaration carries vpiNetType 48 on the base already), b40 against b43 (a `var` declaration of a typedef has no vpiTypedefAlias copy on the base) |
| toleranceRangeBounds869 | 25 | 6 | 20 (d24 STRICT_NOTEQUAL on both) | 0 | d16, d23 (generate), d05 against d25 (call operand), d24 (plain range, base's) |

Coverage: of the 67 attack cells not equal on the base, 51 are
STRICT_EQUAL on the verified binary in both views; the 16 others are the
residues above, each also wrong on the base at the same object (eight of
them byte-identical to the base: b06, b34, b41, b43, a24, d24, d25 and the
definition-view half of a16, d16).

Objects neither golden nor the base has (idlist23 keys above both counts),
all cells both views: four cells, each the base's own convention at the
place, repeated per copy the law writes: C c16 and VC b40 (a second
parentless typespec `R` of a typedef'd variable: the base writes two for
`typedef logic R; R rx;`, VC b44, equal), VT d02 (the unary minus's
int_typespec, weakly referenced, parentless: the base's in the plain range
VT d24), VT d05 (the call argument's ref_typespec: the base's in the plain
range VT d25).  0 unnamed.

Two cells were dropped as not legal or rejected by slang: `x matches w`
with a variable `w` (not a constant pattern), and `if (x matches 4'b1?0?)`
(slang v12.3: "expected '?'" at the `)`, where the conditional operator form
of the same pattern parses).

Parents (`uhdm-strictcmp --parent 1`, for reading only): every tolerance
operand, bound, product, quotient and REAL 100.0 has golden's parent in
every STRICT_EQUAL cell.  The parent differences left are the base's: the
literal bound of a PLAIN range or a plain member in a continuous
assignment (T t05, t04, t09, t13, VT d12, d22: golden parents it, ours
not, the same on the base for t05), and the typespec of a typedef'd
variable (C c16, VC b35, b44, equal on the base).  So the plain range and
the tolerance do not make the same decision on golden today: golden's
clone parents both, `bound30` does not ask `caElabClone511` (a procedural
plain range, VT d21, has golden's parents).  The next pass that takes the
plain bound's parent asks the same predicate; it moves parent bytes only.

## Switch-off identity (verified binary, 162 cells x 2 views)

- R11U869_OFF=1: 324 of 324 byte-identical to the base.
- R11U869_PATCONST_OFF=1 on the M and VM cells: 76 of 76; R11U869_REGVAR_OFF=1
  on C and VC: 140 of 140; R11U869_TOLRANGE_OFF=1 on T and VT: 80 of 80.
- R11V869_OFF=1: 324 of 324 identical to the implementer's binary.
- Exit status 0 on every cell with the verified binary (the base exits 4 on
  30 M cells: "complex conditional").

## Surelog faults

`module m (inout .p(w[3:0])); wire [7:0] w; endmodule` on the pinned
Surelog v2.3, `surelog -parse -nobuiltin -nocache repro.sv` (and with
`-elabuhdm`): `[ERR:CP0363] repro.sv:1:18: Inout port "p" cannot have a
default value.`, one error, exit status 4, a database is written (2996 and
3028 bytes).  IEEE 1800-2017 23.2.2.2 (ansi_port_declaration ::= [
port_direction ] . port_identifier ( [ expression ] ), A.1.3) makes the
explicit port of any direction legal; the parenthesised expression is the
port expression, a default value is written `= expr` (23.2.2.4).  The check
is CompileDesign.cpp:1295-1325: it reads any expression after an ANSI port
name as a default.  The record
`surelog-explicit-output-port-with-a-select-reports-illegal-lhs` (UH0718,
`-elabuhdm` only, an output port) is a second fault with the same root (the
explicit port's expression taken as an initializer of the port's net): two
checks in two places of Surelog, one reading.

## Gate (written before the gate ran)

Prediction (the baselines are the pushed head's): probe only-fresh = 50
cases of r11u869repro (49 and c08) + 77 of v11u869repro = 127, no other
mover; surelog CONVERSION Sv2023SoftUnionTolerance (both modes),
Verilator/t_cover_toggle.v (default); uhdm2rtlil CONVERSION rand_const and
lrm_inside_tolerance (both modes); svtests none; regressions=0 in every
stage.  Content moved, still open: issue_2029 (both modes).  No death
beyond results/known_deaths.txt.

Result (verified binary; `tests/sweep.sh --corpus "probe surelog uhdm2rtlil
svtests"`, exit status 0):

| stage | line | movers | against the prediction |
|---|---|---|---|
| probe | regressions=0 conversions=0 changes=0 only-fresh=127 only-committed=0 | the 127 fresh cases, all EQUAL | as predicted |
| evidence | runs=144780 deaths=4 exit5=4 exit4=255 | the four deaths are the two known cells of results/known_deaths.txt (v11u511repro cq04, r11u853repro tu03) in both views; 0 deaths the base does not have; the pass's 197 evidence runs all ok | as predicted |
| surelog | regressions=0 conversions=3 changes=0 | CONVERSION Sv2023SoftUnionTolerance default, testflags; Verilator/t_cover_toggle.v default | as predicted; the implementer's three lines |
| uhdm2rtlil | regressions=0 conversions=4 changes=0 | CONVERSION lrm_inside_tolerance default, testflags; rand_const default, testflags | as predicted; the implementer's four lines |
| svtests | regressions=0 conversions=0 changes=0 | none (TIMEOUT=1 is uvm_tb_build_ss_tb.sv, the control's too) | as predicted |

Content scan against the control sweep of the base (strict comparator of
the brief): 75943 pairs, 75805 STRICT_EQUAL, 2 RAW_STRICT_EQUAL (the known
probe t07 and sv-tests tnoc), 127 ONLY_SWEEP (the fresh cases), 9
NOT_EQUAL: the 7 conversions and issue_2029 (both modes), the one open row
the pass moved: keys only golden / only ours 19/6 to 1/6, the six of ours
the base's own (line 10's fold), our exit status 4 to 0.  uhdm2rtlil rows
whose bytes moved while the verdict stayed not equal: issue_2029 (both
modes).

Suite rows with a `const reg`, `var reg` or `const var`: grep of the three
corpora finds Verilator/t_cover_toggle.v (`const reg aconst = '0;`:
converted, default; its testflags row writes no database), rand_const
(`const reg rx; const reg ry;`: converted, both modes), Google
class_member_test_13.sv (`protected const var int counted`: SLANG_REJECT
default, NO_DATABASE testflags, not run).  No sv-tests source and no
`input var reg` / `output var reg` port in any corpus.

## Landing check (master, land-change 1a)

The verified patch applied on the head without a conflict, and the eight
sources are the verifier's byte for byte (the head differs from the
verifier's base in one harness script only). The landing binary against
the binary of the head, both views, golden Surelog v2.3.

Held-out cells of the master (`landing/z01` to `z04`, written without the
pass's cases open):

- `z01` (`if (a matches 4'd3)` in an `always_comb` and
  `assign z = a matches K ? 1'b1 : 1'b0;` over a localparam): not equal
  before, STRICT_EQUAL in both views.
- `z02` (`const reg`, `var reg [1:0]` and a plain `reg` in a module, a
  `const reg` and a `var reg` in a generate block): not equal before,
  STRICT_EQUAL in both views.
- `z03` (`a inside {[C +/- 2], 40}` in a continuous assignment over a
  parameter, `a inside {[20 +%- 25]}` in an `always_comb`): not equal
  before, STRICT_EQUAL in both views.
- `z04` (`input var reg d`, `output var reg q`, a `const logic` local of
  an automatic function, `const static reg loc = 1'b0;` in a named
  block): not equal before and after, nearer (objects beyond golden 11
  to 5 in the definition view, 16 to 10 in the elaborated one; golden's
  objects we lack 7 to 1). What is left is the last declaration: golden
  writes no variable for `const static reg` in a block and reads `loc`
  as an implicit net of the module, and we write the block's variable
  as the base does. A residue; the form stands in no suite test.

No held-out cell has an object key neither golden nor the base has.

The landing cells of the earlier passes (288): 287 give the same bytes in
the definition view and 285 in the elaborated view. The others are
Surelog's deaths on v11u771 `z02` and v11u793 `z03` in the elaborated
view (as on every landing) and v11u844 `z04`, which gives no database on
either binary.

The pass's own cells, 162 a view: the 127 gated cases (50 of the
implementer, 77 of the verifier) are STRICT_EQUAL in both views; of the
35 evidence cells one (b12) moves from not equal to the strict column
and the others stay not equal, each a residue the sections above name.
By object keys 180 cell-views are nearer, 144 the same and none further.
Four cells hold a key above golden's and the base's count, the four the
verifier names with the base's convention behind each (c16 and b40 the
parentless typespec of a typedef'd declaration, d02 the unary minus's
typespec, d05 the call argument's). No run died.

### The landing gate

One gate for passes 869 and 868, on the binary that holds both, all five
stages, exit 0:

    probe       regressions=0 conversions=3 changes=0 only-fresh=281 only-committed=0
    evidence    runs=145136 deaths=4 (the four listed, inside slang)
    surelog     regressions=0 conversions=8 changes=0 only-fresh=0 only-committed=0
    uhdm2rtlil  regressions=0 conversions=8 changes=0 only-fresh=0 only-committed=0
    downstream  regressions=0
    svtests     regressions=0 conversions=0 changes=1

Three of the 8 conversions of the Surelog stage and four of the 8 of the
uhdm2rtlil stage are this pass's, the verifier's seven lines; the others
are pass 868's. 127 of the 281 fresh probe cases are this pass's (50 of
the implementer, 77 of the verifier), all EQUAL. The downstream verdict
of lrm_inside_tolerance and of rand_const moves from EQUIVALENT to
IDENTICAL. The one change of the sv-tests stage is `generated/tnoc/tnoc.sv`,
which passed the harness's time limit under the machine's load in this
run (DIFFERENT in the baseline and in both verifiers' gates); the
baseline keeps its row. Content scan against the control sweep of the
head: every moved database is one the scan of this pass's verifier or of
pass 868's verifier names (the conversions, slang_issues/issue_2029 in
both modes, YosysTests synth_xilinx_dsp/ug901b.v in both modes), and none
else.
