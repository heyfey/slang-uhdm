# Pass 840 (implementer): a size cast's width binds in the scope the cast is written in

Direction in every diff: LHS, `<`, `-`, golden = Surelog; RHS, `>`, `+` = ours.

## Step 0: the crash on the base

The base binary (head 305c061bbc) on uhdm2rtlil
`test/slang_issues/issue_1126_request_for_sign_compare_and_useless_v1/dut.sv`,
in both modes (`--single-unit` with and without `--nobuiltin`, the gate's
command lines) and also without `--single-unit`:

| view | exit |
|---|---|
| parse (folded) | 4, `unsupported constructs encountered: expression kind: Invalid` |
| `--elabuhdm` | 139 (SIGSEGV) |

Backtrace (release binary, gdb):

    #0 UHDM::ExprEval::reduceExpr(...)
    #1 UHDM::UhdmAdjuster::updateParentWithReducedExpression(...)
    #2 UHDM::VpiListener::listenSys_func_call(...)
    #4 UHDM::VpiListener::listenInteger_typespec(...)
    #6 UHDM::VpiListener::listenRef_typespec(...)
    #8 UHDM::VpiListener::listenOperation_(...)        the cast
    #11 UHDM::VpiListener::listenAssignment_(...)
    #15 UHDM::VpiListener::listenAlways(...)
    #17 UHDM::VpiListener::listenGen_scope_(...)
    #29 realMain                                       the --elabuhdm step

The gate reads the test CMP_NOTEQUAL in the parse view (the database is
written before exit 4). The smallest legal source that dies is the test's own
shape (cases/W/w00_gen_elem, slang accepts it without a diagnostic; the exit 4
is the exporter's own `Invalid` count, not slang's):

    module top(output logic [63:0] o);
      logic [1:0][31:0] a;
      for (genvar i = 0; i < 2; i++) begin
        always_comb a[i] = $bits(a[i])'(i);
      end
      assign o = a;
    endmodule

Golden (Surelog, parse view), the cast's typespec in the definition listing
and in each elaborated `genblk1[k]`:

    \_integer_typespec: , line:4:24, endln:4:35
      |vpiExpr:
      \_sys_func_call: ($bits), line:4:24, endln:4:29
        |vpiParent: \_operation: , line:4:24, endln:4:39
        |vpiArgument:
        \_bit_select: (work@top.a), line:4:32, endln:4:33          (genblk1[k]: work@top.genblk1[k].a)
          |vpiIndex: \_ref_obj: (work@top.i), line:4:32, endln:4:33 (genblk1[k]: work@top.genblk1[k].i)
        |vpiName:$bits

Golden's elaborated view (`-elabuhdm`) holds the same call with its
argument, the bit_select bound to `logic_var work@top.a` and the index to the
genvar `parameter work@top.genblk1[k].i`; Surelog's elaboration exits 0.

Ours (base), parse view: the definition listing's operation names an
`unsupported_typespec ($bits(a[i]))`, and each elaborated iteration an

    \_integer_typespec: , line:4:24, endln:4:35
      |vpiExpr:
      \_sys_func_call: ($bits), line:4:24, endln:4:29
        |vpiParent: \_operation: , line:4:24, endln:4:39
        |vpiName:$bits                                   <- NO vpiArgument

The adjuster dies on that argument-less `$bits` call: reduceExpr reads the
call's first argument, which our database does not hold. Golden never writes
a `$bits` call without its argument.

THE CAUSE: the exporter does not keep a size cast's width in slang's AST (a
`N'(x)` is a ConversionExpression to `logic [N-1:0]`); the size-cast arm of
ExprEmit binds the width syntax again, in the module body (`currentScope`),
the instance body (`castSiteScope57`, § castSizeElabScopeBind57), the
subroutine (§ castSizeSubrLocalBind401) or, for a continuous assignment of a
generate block, the block. A cast in a PROCESS whose width reads a name only a
narrower scope declares (the genvar `i` of a generate loop, a localparam of a
generate block or of a statement block, a loop variable) is bound in none of
them: the bind fails, the operand `a[i]` is an invalid expression, the
definition view mints the unsupported_typespec and the elaborated listing the
integer_typespec around an argument-less call. The cause is our database (an
object golden never writes), not UHDM's elaboration: with the width bound,
UHDM's adjuster reads the argument as it does on golden's database.

Two more things the grid showed at the same place, both in golden's terms:

- even where the width binds (a `$bits(a[0])` in a generate loop, cases/G
  g14), the DEFINITION view of a generate-block process wrote the
  unsupported_typespec named by the width's text for EVERY width form. That
  placeholder was measured for a width written as a parameter name (`P'(x)`);
  golden writes it only for a bare name (`P'(x)`, `(P)'(x)`: cases/D d05,
  d01, d08) and the integer_typespec for any other width (`(P+0)`, `(16+16)`,
  `$bits(a)`, `$bits(logic [7:0])` folded to UINT:8, `$clog2(i+2)`,
  `pk::W` folded to an int_typespec, a generate-if: d02-d04, d07, d09-d11,
  G g06, g11, g14). Surelog CompileType.cpp:2378-2395 (paConstant_expression
  as a cast type): a width that compiles to a ref_obj goes back to
  compileTypespec of the name, any other expression is an integer_typespec
  holding its value or the expression. This is what the uhdm2rtlil test's
  CMP_NOTEQUAL was (`integer_typespec` against `unsupported_typespec`).

## The laws

Both in src/ExprEmit.cpp, in the size-cast arm (`else if (currentScope ||
castBindScope)`) every non-literal width `<expr>'(x)` of every view goes
through; the helper castSiteInnerScope840 beside sizeCastBareParam506.

### § castWidthSiteScopeBind840 (switch R11U840_CASTWIDTHSCOPE_OFF)

When the width's bind in the arm's scopes (module or instance body,
castSiteScope57, the subroutine of § castSizeSubrLocalBind401, the generate
block of a continuous assignment) failed, no typespec is chosen yet (`!cts`:
a bare genvar keeps § genvarCastTgtUnsupTs411's placeholder) and the width is
not a bare name, the width is bound again in the innermost scope enclosing
the cast's syntax: from each scope the emit knows (the elaborated generate
block whose processes are emitted, castSiteScope57, the subroutine, the
module), descending member by member into the statement block, generate block
(of a loop: the first instantiated iteration, the copy the definition view
lists) or subroutine whose syntax is a parent of the cast. The first bind that
is not bad is the width; the arms below shape it as any width that bound
(golden folds it where it folds: the named-block and loop-variable cells).

### § defGenProcCastWidthExpr840 (switch R11U840_DEFGENWIDTHEXPR_OFF)

In the definition view of a generate-block process (defGenProcessEmit) the
unsupported_typespec placeholder named by the width's text is kept for a
width written as a bare name only; any other width falls through to the arms
below (the integer_typespec with vpiExpr or the folded value, as in the
elaborated copies).

`R11U840_OFF` drops both. With it set the binary gives the base's bytes on
every cell of the grid in both views (cells where the base dies die alike):
63 of 63 parse-view databases byte-identical (exit statuses alike), 46 of
46 elaborated ones (the other 17 die on both). Each switch alone leaves no
cell dying (parse view, the 55 cells of D G M W: exit 4 where the base had
it with R11U840_CASTWIDTHSCOPE_OFF, 0 everywhere with
R11U840_DEFGENWIDTHEXPR_OFF).

## The grid (tools/probe/r11u840repro/cases and tests/probe/r11u840repro/cases)

63 cells, each in the parse view and with `--elabuhdm` (Surelog `-elabuhdm`
for golden), base (pristine) against final; exit status of our binary
recorded per cell. Axes: the width form (`$bits` of a whole variable, an
element, a slice, a struct member, a type, a parameter; `$size`, `$clog2`, a
parameter name, a parenthesised name, a parameter expression, a literal
expression, a genvar expression, a bare genvar, a package parameter), the
index (genvar, generate-block localparam, constant, module parameter, loop
variable, foreach variable, subroutine argument), the site (always_comb,
always_ff, initial, a statement block of a process, a named block with a
localparam, a block variable, a continuous assignment, a function, a task, a
localparam, a parameter default), and the scope (module, generate loop with
two and three iterations, with and without begin, nested generate loops,
generate if, case generate, a module instantiated in a generate loop and a
generate loop inside the instantiated module).

| | cells | base deaths (exit 139, `--elabuhdm`) | base exit 4 | final deaths | final exit not 0 |
|---|---|---|---|---|---|
| all | 63 | 17 | 20 parse view, 3 elaborated (g10 g11 p04) | 0 | 0 |

STRICT_EQUAL, parse view: base 22 of 63, final 52 of 63. Elaborated view:
base 22 (17 died), final 52. No cell went from equal to not equal; no cell
holds a reached object (kind, name, line:col, parent) above both golden's and
the base's count, except D d06 (below), whose extra key is the definition
view's call golden holds too.

Per cell (parse view verdict base -> final; elaborated exit base -> final):
see p840 tables reproduced by `prun` (the run2 cell runner with exit status);
the cells that moved:

| cell | parse base -> final | elab exit base -> final, final verdict |
|---|---|---|
| W w00_gen_elem (the test's shape) | CMP_FAIL, exit 4 -> STRICT_EQUAL | 139 -> 0 STRICT_EQUAL |
| G g01 g05 g12 g16 g18 g22 g24 g27 (generate loop: always_comb, three iterations, `$size`, initial, `$bits(i)`, no begin, a begin block, always_ff) | CMP_FAIL, exit 4 -> STRICT_EQUAL | 139 -> 0 STRICT_EQUAL |
| G g07 g25 (generate-if / case-generate localparam index) | CMP_FAIL, exit 4 -> STRICT_EQUAL | 139 -> 0 STRICT_EQUAL |
| G g09, P p01 (named block localparam index) | CMP_FAIL, exit 4 -> STRICT_EQUAL | 139 -> 0 STRICT_EQUAL |
| G g10 g11, P p04 (`(i+1)`, `$clog2(i+2)`, `(i+0)`) | CMP_FAIL, exit 4 -> STRICT_EQUAL | exit 4 -> 0 STRICT_EQUAL |
| G g15 (generate localparam K = i) | CMP_FAIL, exit 4 -> STRICT_EQUAL | 139 -> 0 STRICT_EQUAL |
| G g23 (nested named generate loops) | CMP_FAIL, exit 4 -> STRICT_EQUAL | 139 -> 0 STRICT_EQUAL |
| G g06 g14, D d02 d03 d04 d07 d09 d10 d11, P p07 (definition view only) | CMP_FAIL -> STRICT_EQUAL | 0 -> 0, CMP_FAIL -> STRICT_EQUAL |
| G g28 (a generate loop inside a module instantiated in a generate loop) | CMP_FAIL -> STRICT_EQUAL | 0 -> 0 STRICT_EQUAL |
| G g30 (block variable `$bits(t)`) | CMP_FAIL -> STRICT_EQUAL | 0 -> 0 STRICT_EQUAL |
| G g29 (foreach), M m12 (for loop variable) | CMP_FAIL, exit 4 -> CMP_FAIL | 139 -> 0 CMP_FAIL (residue) |
| D d06 (`$bits(P)` in a generate loop) | CMP_FAIL -> CMP_FAIL (definition view now golden's) | 0 -> 0 CMP_FAIL (residue) |

Unmoved (bytes identical): G g02 g03 g04 g08 g13 (bind already in the right
scope or a bare name), D d01 d05 d08, M m01-m11 m13, P p02 p03 p05 p06 p08,
the bare-name abstentions G g19 g20 g21, and the cells with older causes
G g17 g26, M m09.

## Residues (tools/probe/r11u840repro/cases)

- G g29_foreach, M m12_loopvar, M m09_func: golden holds an implicit
  `logic_net work@top.k` of the module for the loop variable / argument `k`
  read in the width (Surelog's width compile does not see the loop or
  subroutine scope and declares the name as an implicit net); ours has no
  such net. Exit 0 in both views now (the base died on g29 and m12).
- D d06_bits_param: golden's elaborated copies fold `$bits(P)` to UINT:32,
  ours keep the call (the base did the same; the definition view is now
  golden's).
- D d01_paren_param: the elaborated copies of `(P)'(i)` are golden's
  integer_typespec (unresolved), ours the parameter's int_typespec (base the
  same).
- G g19, g20, g21, P p05 (a bare-name width `K'(x)` of a generate-block or
  statement-block localparam): golden's logic_typespec (generate block) or
  unsupported_typespec named K (statement block); the law abstains (base
  bytes).
- G g17 (constant typing of a child's parameter), G g26 (golden writes the
  task call as a func_call), older causes unrelated to the cast.

Coverage: of the 30 cells where golden writes the bound width (an
integer_typespec with the width's operands or its folded value) and the base
did not, the laws reproduce it in 27 (g29, m12 and d06 keep differences of
other objects, listed above).

## The test

uhdm2rtlil `slang_issues/issue_1126_request_for_sign_compare_and_useless_v1`,
the gate's command lines (`--single-unit`, default and `--nobuiltin`):

| mode | view | base | final |
|---|---|---|---|
| default | parse | exit 4, CMP_NOTEQUAL | exit 0, STRICT_EQUAL 221 objects |
| default | `--elabuhdm` | exit 139 | exit 0, STRICT_EQUAL 209 objects against Surelog `-parse -elabuhdm` |
| testflags | parse | exit 4, CMP_NOTEQUAL | exit 0, STRICT_EQUAL 131 objects |
| testflags | `--elabuhdm` | exit 139 | exit 0, STRICT_EQUAL 119 objects against Surelog `-parse -elabuhdm -nobuiltin` |

uhdm-dump exits 0 on every database.

## The probe directories at the site

The probe directories of the laws whose text stands in the size-cast arm
(r10earl57, r11v57, r11u113, r11u246, r11u294, r11u298, r11u401, r11u405,
r11u407, r11u411, r11u506, r11u753 and their v11u verifiers): 1444 cells,
each in the parse view and with `--elabuhdm`, base against final: every
database byte-identical, every exit status 0 on both binaries. No case moved.

## Gate (final binary, `tests/sweep.sh --corpus "probe uhdm2rtlil"`)

    probe:      regressions=0 conversions=0 changes=0 only-fresh=52 only-committed=0
    uhdm2rtlil: regressions=0 conversions=2 changes=0 only-fresh=0 only-committed=0
      CONVERSION slang_issues/issue_1126_request_for_sign_compare_and_useless_v1 default CMP_NOTEQUAL -> CMP_EQUAL
      CONVERSION slang_issues/issue_1126_request_for_sign_compare_and_useless_v1 testflags CMP_NOTEQUAL -> CMP_EQUAL

The 52 only-fresh rows are this pass's cases (EQUAL). The surelog and
sv-tests stages were not run (the verifier's gate reads them). Predicted
movers there: any row with a size cast inside a process of a generate block
whose width is not a bare name, or whose width names a statement block's or
a generate block's localparam or a loop variable; none is known to the pass.

## Content scan (gate against the control sweep of the base, probe and uhdm2rtlil stages)

    pairs with different bytes: 73032; STRICT_EQUAL 72977, RAW_STRICT_EQUAL 1,
    ONLY_SWEEP 52 (this pass's cases), NOT_EQUAL 2: content moved 54

The two NOT_EQUAL rows are the conversions,
uhdm2rtlil/{default,testflags}/slang_issues/issue_1126_request_for_sign_compare_and_useless_v1.
No open row moved.

## The search for more deaths (uhdm2rtlil, elaborated view)

Every uhdm2rtlil row of the gate (2886: the flat tests and the 924 nested
ones, default mode, the gate's own command line plus `--elabuhdm`), base
against final, exit status only, two jobs, through the sweep lock:

| base -> final | rows |
|---|---|
| 0 -> 0 | 2482 |
| 3 -> 3 (slang rejects the source, VHDL and error tests) | 402 |
| 139 -> 0 | 1: slang_issues/issue_1126_request_for_sign_compare_and_useless_v1 |
| 4 -> 4 | 1: slang_issues/issue_2029_conditional_operator_with_matches_is_constant (`unsupported constructs: complex conditional`, a `matches` conditional the exporter does not translate; another mechanism, no death) |

No other death in the base, none in the final binary.

No independent verifier has run on this pass yet.
