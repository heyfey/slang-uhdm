# Pass 607 (r11u607repro): a constant golden types and ours leaves bare

Implementer pass. Census head: `ref_typespec` / none `under constant`
(census9 rank 4, 16 suite rows of 8 tests). Direction everywhere: LHS, `-`,
golden = Surelog v1.94; RHS, `+` = ours. No independent verifier ran yet
(the campaign's verifier follows).

## The eight targets, tabled

| test | where the constant stands | source | golden's ref_typespec | cluster |
|---|---|---|---|---|
| bits_cfg_struct | elaborated param_assign Rhs (assignment-pattern operation) of `K`, operands `tagWidth`/`idWidth` | `localparam ENTRY_BITS = $bits(entry_t)`, entry_t's members typedef'd `logic [K.tagWidth-1:0]` | named (work@bits_cfg_struct), the member's int_typespec | **A1, § sizeQueryMemberTs607: converts** |
| func_default_args | io_decl `q`'s default value (def listing) | `function int g(int p, int q = 3)` called `g(4)`, `G = g(1)` | unnamed, the formal's int_typespec | **B, § omittedDefaultTs607: object fixed, next difference** |
| GenForStructParamBound | elaborated unpacked range bound `dly [0:CFG.HSK.DLY]` of interface b: golden SHARES the pattern's nested operand object (parent: the for-loop condition) | depth-two read in a net dimension and a generate-for bound, named override | unnamed, member DLY's int_typespec | A2 residue |
| genloop_inst_no_override_pkg_param_child | per-instance param_assign of an imported PACKAGE parameter `PKG_DEFAULT`, operand `accum_cnt` | `PKG_DEFAULT.accum_cnt[0][1:0]` in a continuous assignment | named (instance), member's logic_typespec | A3 residue |
| BlackBePipeInt | package localparam pattern operand `paddr_width: 56` | another package localparam reads it as `(P.m == "inv") ? D.m : P.m` | named (bp_common_pkg), member's integer_typespec | A4 residue |
| param_shadows_wildcard_import | package q's typedef range `[W-1:0]`: `W` replaced by its value 10 | W a wildcard-imported package localparam | named (q::q::ptr_t), W's int_typespec | D residue |
| ibex_tracer | case item `INSN_ECALL` folded to the parameter's value; golden shares the param_assign's constant (parent param_assign) | package parameter `logic [31:0]` | named (work@ibex_tracer), the parameter's logic_typespec | D residue |
| const_func_case_chain | `return 64` etc. in a constant function's case arms (TopPackages listing), and for-loop init `0` | the arms the evaluator executed | unnamed, the function's return typespec / the loop var's | C residue |

Four mechanisms, all of them Surelog's ExprEval stamping a typespec IN PLACE
on an object the database keeps: (A) hierarchicalSelector types a struct
parameter's positional operand when it reduces `P.m`; (B) evalFunc's "set
args" loop types the actuals, a trailing literal default included; (C)
evalStmt types the returned / assigned constants of the arms it executed;
(D) a parameter reference folded to the parameter's own value object carries
the parameter's typespec. A has several entry points; the exporter already
models many (§ patMemberReadInPlaceTs498, § patMemberReadValueTs530,
§ patMemberReadDimTs530, § patMemberReadGenCondTs530,
§ patNestedMemberReadInPlaceTs570, § patElemMemberReadTs583). This pass adds
one entry point of A and mechanism B.

## Laws

### § sizeQueryMemberTs607 (R11U607_SIZEQUERYMEMBERTS_OFF)

Site: `stampInPlace498` in src/ModuleEmit.cpp (the scan), stamped by the
§ patMemberReadInPlaceTs498 stamp. Rule in golden's terms: in an instance's
parameter initializer, a size or bound query (`$bits`, `$size`, `$high`,
`$low`, `$left`, `$right`) whose argument is a bare name of a typedef, a
variable or a net of the instance types the instance's param_assign
positional operand of every member `P.m` read in that declaration's
dimensions (packed and unpacked, through the typedefs its type names,
recursively), with the member's typespec, named after the instance. Decoded
from UHDM templates/ExprEval.cpp:6258-6401 (the six names size the object's
typespec through ExprEval::size, which reduces each bound) and :4021-4033
(hierarchicalSelector types the operand).

Grid `cases/mem` (pristine -> pass, golden):

| cell | shape | golden | pristine | pass |
|---|---|---|---|---|
| m06 | `localparam N = $bits(t)`, `typedef logic [K.b-1:0] t` | typed | bare | typed, STRICT_EQUAL |
| m09 | `$bits(s_t)`, s_t a struct with a member of type t | typed | bare | typed, STRICT_EQUAL |
| m11 | `$bits(x)`, `logic [K.b-1:0] x` | typed | bare | typed, STRICT_EQUAL |
| m21 | `$bits(x)`, `t x` | typed | bare | typed, STRICT_EQUAL |
| m16 | `2 * $bits(t)` | typed | bare | typed, STRICT_EQUAL |
| m13b m13c m13d | in a child: default / override by package name / by local name | typed | bare | typed, STRICT_EQUAL |
| m20 m22 | `$size(x)`, `$high(x)` | typed | bare | typed (first difference elsewhere: the net's typespec) |
| m15 | `$bits(x)`, `logic x [K.b]` | param operand typed, and the range operand typed (work@top.x) | bare | param operand typed; the range operand stays a residue |
| m12 m12b | the query in a continuous assignment | bare | bare | bare |
| m23 | `$dimensions(x)` | bare | bare | bare |
| m13 | override by an assignment-pattern literal | bare | bare (ours writes the Rhs as a constant) | bare |
| m01 m04 m05 | a dimension read, no query | bare | bare | bare |

Coverage: of the 13 cells where golden types the operand through a size
query, the law reproduces 13 (m15's second object is another object).

### § omittedDefaultTs607 (R11U607_OMITDEFAULTTS_OFF)

Site: the io_decl emission in `emitTaskFuncs`, src/TaskFuncEmit.cpp (after
the formal's typespec is set); the scan `OmitDefaultScan607` beside
§ elabInvoked's ElabCallScan; state `omittedDefault607()` in LawState.h.
Rule in golden's terms: a formal's default value that is a constant carries a
ref_typespec (no name, parent the constant) to the formal's typespec when a
call made by an elaboration or continuous expression is positional, has no
empty slot and stops before that formal. In a package the elaborated
(TopPackages) listing carries it, the AllPackages listing stays bare. Decoded
from UHDM templates/ExprEval.cpp:8626-8646 (evalFunc appends
`reduceExpr(io->Expr())` of each trailing formal; a constant reduces to
itself) and :8686-8690 (the "set args" loop types each actual); Surelog
CompileHelper.cpp:5045-5135 (a named or empty slot becomes an INT:0
placeholder, so the default is not used).

Grid `cases/dflt`:

| cell | shape | golden | pristine | pass |
|---|---|---|---|---|
| d01 | `assign y = g(i)` | typed | bare | typed, STRICT_EQUAL |
| d05 d22 | package function, called qualified / wildcard-imported | TopPackages typed, AllPackages bare | bare | same as golden, STRICT_EQUAL |
| d12 | `localparam G = g(1)` | typed | bare | STRICT_EQUAL |
| d14 | `g(i, 1)`, two defaults | the last typed | bare | STRICT_EQUAL |
| d17 d18 d19 | nested in an operation / in a generate block / a net declaration assignment | typed | bare | STRICT_EQUAL |
| d23 | a string default | typed (string_typespec) | bare | STRICT_EQUAL |
| d02 | every actual given | bare | bare | bare |
| d09 d13 d21 | call in always_comb / a task in always_comb / through h() in always_comb | bare | bare | bare |
| d07 | no call | bare | bare | bare |
| d06 d06b d11 | the default is an operation / a name | bare | bare | bare |
| d03 | `logic [7:0] q = 3` | typed, vpiSize 8 | bare, 64 | typed, vpiSize 64 (pass 601's ground) |
| d10 | g(p) called in h's body, h(i) in a continuous assignment | typed | bare | bare (abstention) |
| d15 d16 d20 | an empty or named slot | the placeholder typed, default bare | bare | bare (abstention) |
| e1 | `gd(flip(a))`, flip's formal `inp` | typed | bare | typed, STRICT_EQUAL |
| v11u546repro b12_default_arg | `gd(flip(inp))`, the module net named like flip's formal | bare (evalFunc's selfRef return aborts the call first) | bare | bare (the first stage run typed it: the clause below came from that REGRESSION) |
| e2 | `gd(flip(4'd3))` | typed | bare | typed (first difference: golden folds the call) |
| d24 | `g(i) + g(i, 2)` | typed | bare | typed; next difference an older law's typespec on the actual 2 |

Coverage: of the 15 cells where golden types the default, the law reproduces
14 (d10 is the abstention).

The selfRef clause (ExprEval.cpp:8668-8684): evalFunc returns before the
defaults when a given actual is a nested call whose reduction still names one
of the nested callee's formals. Modelled on the nested call's own actuals (a
non-parameter name spelled like a formal of the nested callee); a name
introduced only through the nested body is not modelled.

## Clauses

See `CLAUSES` (one line each, the pairs named there).

## Switch identity

With `R11U607_OFF` set the pass binary writes the pristine bytes: 50 sources
(every case of the pass, func_default_args, bits_cfg_struct,
const_func_case_chain): 0 differ.

## Prediction (written before the stages)

- uhdm2rtlil: bits_cfg_struct converts (default, testflags).
  func_default_args moves bytes and stays not equal (next difference: golden
  folds `g(4)` in a continuous assignment to the constant 7, Surelog #4357;
  ours keeps the call). Other rows may move bytes where they call a function
  with a literal default from a continuous assignment (ibex_* and opentitan
  helpers): toward golden, no regression.
- surelog: no conversion; BlackBePipeInt and GenForStructParamBound unmoved
  at their first difference.
- probe: no regression; the new cases of the pass read new rows.
- sv-tests: not run (no target there); a row calling a function with a
  literal default from a continuous assignment would move toward golden.

## Residues

- GenForStructParamBound (A2): a depth-two member read in an interface's
  unpacked net dimension under a named override; golden shares the operand
  object itself (parented at the generate-for condition). Next pass.
- genloop_inst_no_override_pkg_param_child (A3): a package parameter's
  elaborated copy per instance, member read with selects in a continuous
  assignment; golden types `accum_cnt`'s operand, not `cause`'s.
- BlackBePipeInt (A4): a package localparam's pattern operand read by another
  package localparam through `?:`.
- param_shadows_wildcard_import, ibex_tracer (D): a folded parameter
  reference typed with the parameter's typespec (a range operand of a package
  typedef; a case item sharing the param_assign's constant).
- const_func_case_chain (C): the executed arms' return constants of a
  constant function, typed with the return typespec.
- d03: vpiSize of a typed default (pass 601). d10: a call from an evaluated
  body. m15: the unpacked range operand's own typespec.

## Stages (final binary, stages probe surelog uhdm2rtlil; exit 0)

- probe: regressions=0 conversions=3 changes=0 only-fresh=25 (the pass's
  cases). Conversions, all three a call leaving a literal default from a
  continuous assignment: r11u204verify/cases/DF/e04, v11u239repro/cases/MA/m12,
  v11u544repro/cases/C/c07_default_arg (not predicted by name; predicted as a
  class: "rows that call a function with a literal default from a continuous
  assignment").
- surelog: regressions=0 conversions=0 changes=0.
- uhdm2rtlil: regressions=0 conversions=2 (bits_cfg_struct default and
  testflags, predicted).
- sv-tests and downstream: not run (no target there; the verifier's gate).
- A first run of the stages read one REGRESSION, v11u546repro/cases/B/
  b12_default_arg (EQUAL -> NOT_EQUAL: the default typed where golden is
  bare); the selfRef clause of § omittedDefaultTs607 answers it (cases e1
  and b12 its pair); the second run is the one above.

Suite rows whose bytes moved with the verdict unchanged (every non-EQUAL
default-mode row of the two suites, pristine against the pass binary; the
eight Surelog-suite rows in nested directories, Earlgrey_0_1 MiniAmiq Rggen
Scoreboard SeqDriver SimpleUVM Tnoc YosysBigSimEllip, were not reached by the
scan): func_default_args only. It now stops at `assign y1 = g(4)`: golden
folds the constant call with an omitted argument to the constant 7 (Surelog
#4357, the v1.94 commit the test names), ours keeps the func_call.
