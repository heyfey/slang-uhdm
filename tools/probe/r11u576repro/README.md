# r11u576 — four `ref_typespec` heads: a call argument under `^`, a call argument inside a package pattern, a multi-dim packed array over a vector typedef

Base 86d5b97e2 (d681f6e1c plus the verified patch of pass 569). Target: the census heads
"golden has a `ref_typespec` we do not write" under an operation (rank 9), an unnamed parent
(rank 23), a logic_typespec (rank 24) and a ref_obj (rank 44): 26 rows of 14 tests.
No independent verifier has run on this pass yet.

Direction in every note: LHS / `-` / golden = Surelog v1.92; RHS / `+` = ours.


**Verifier note (v11u576, tools/probe/v11u576repro/README.md):** all three laws land, two with verifier fixes
(§ patArgConstAbstain576v; § tdElemMultiDimCutWriteNets576v, § tdElemMultiDimAbstain576v). The text below is the
implementer's report as delivered.

## Verdict

Three switched laws (`R11U576_OFF=1` drops the pass). They close the first divergence of four
of the fourteen target tests: func_struct_pattern_return_comb converts (2 rows),
lrm_package_export moves CMP_NOTEQUAL -> STRICT_NOTEQUAL (2 rows), typaram_pav_dims moves
CMP_NOTEQUAL -> STRICT_NOTEQUAL (2 rows), packed_typedef_elem_leaf_width moves to a later
layer (2 rows, still CMP_NOTEQUAL). Older open probe cases convert under laws 1 and 3 (below). The other ten tests are named residues below, with their
first differing object and the Surelog source that decides it. Gate numbers at the end.

## The clusters (first divergence of every target test, pristine binary)

| cluster | tests | parent object; what golden's `ref_typespec` points at | decided by | status |
|---|---|---|---|---|
| A. call argument under `^` | lrm_package_export | elaborated cont_assign `inc(a) ^ K`: the ref_obj actual `a`, ref -> the callee formal's typespec (shared) | UHDM templates/ExprEval.cpp:4638-4667 (v1.92 has a `vpiBitXorOp` case reducing both operands), evalFunc stamp :8427-8470 | **law 1**; new, corrects § nonReduceOpArgBare201 (its `^` entry predates the XOR arm) |
| B. call argument inside a package pattern | func_struct_pattern_return_comb | package function `mk`'s `return '{..., bytes: nbytes(c)}`: the ref_obj actual `c`, ref -> nbytes's formal typespec (shared), in BOTH package listings | src/DesignCompile/CompileExpression.cpp:4680-4684 (a Package component forces Reduce::Yes on pattern elements), :4228-4256 (user-call arm runs EvalFunc), ExprEval.cpp:8427-8470 | **law 2**; extends § pkgRetTopCallArgFormalTs8's window (that one is the top listing's `return` only) |
| C. multi-dim packed array over a vector typedef | typaram_pav_dims, packed_typedef_elem_leaf_width, typedef_chain_dims | the elaborated net's anonymous logic_typespec (`pair_t [1:0][0:0] wentry`): Elem ref -> a per-use named alias clone of the element typedef; Ranges = every dim; span ends at the first dim | Surelog compileTypespec over a named type with packed dims (CompileType.cpp) | **law 3**; extends the one-dim vector-typedef array path of makeTypespec (TypeEmit.cpp, `et9`) to two or more dims in the elaborated (tf-context) call |
| D. elaborated param_assign Rhs typed with the parameter's typespec | GenForIfaceLocalparamNestedGen, iface_struct_field_param_width, NoParamSubs (testflags), ParamNoSubst (testflags) | the instance's param_assign Rhs operation (a package parameter's pattern reached through an override, or `~X` under --disable-feature=parametersubstitution), ref -> the parameter's struct / logic typespec | DesignElaboration.cpp:2862-2895 (default-value operations typed with `p->getUhdmParam()`'s typespec), :2410-2440 (an override by a package parameter shares the package's complex value), NetlistElaboration.cpp:592-604 | residue (below) |
| E. `'{default: P}` on an unpacked array flattens the def-view localparam | array2d_enum_struct_row_default, array_default_struct_enum_member, array_elem_field_write_whole_default | the module's localparam param_assign Rhs in the DEFINITION listing: a flattened clone with a PARENTLESS ref -> the struct typedef | ExprEval.cpp:865-1060 flattenPatternAssignments (`rtps` minted at :1046-1048 without VpiParent); CompileExpression.cpp compileAssignmentPattern's `!ownParam` getValue substitution puts the parameter's value into the `default:` element | residue (below) |
| F. cast of an assignment pattern in a process | CastAssignmentPattern | `ent_t'{free: 1'b1, default: '0}` in always_ff (def listing): golden keeps the cast operation (vpiCastOp) typed ent_t over the pattern operation; ours folds the cast away | not decoded | residue |
| G. call argument that is an OPERATION, in a package function's `return` | Tnoc | tnoc_pkg::get_byte_size_width `return tnoc_clog2(tnoc_clog2(packet_config.max_data_width / 8) + 1)`: the operation actual `... + 1` (127:25-127:73), ref (fullname `tnoc_pkg::get_byte_size_width`) -> the outer callee formal's `bit [31:0]` typespec (66:37) | ExprEval.cpp:8441-8484: evalFunc reduces the actual and stamps the RESULT; an operation over a formal that does not fold comes back as the operation itself | residue; § pkgRetTopCallArgFormalTs8's window (and law 2's) with a non-ref_obj actual |

## The laws

1. **§ xorCallArgReduces576** (`R11U576_XORARG_OFF`, src/ExprEmit.cpp, the operator walk of
   § nonReduceOpArgBare201). v1.92's reduceExpr has a `case vpiBitXorOp`
   (third_party/Surelog/third_party/UHDM/templates/ExprEval.cpp:4638-4667) that reduces both
   operands exactly like `&` (:4609-4636), so a user call under `^` is evaluated and evalFunc
   stamps its actuals (:8427-8470). `^` therefore leaves the non-reducing operator list and takes
   the path of `+` / `&`: the definition listing's op-root clone stays bare
   (§ opCtxRefArgBare201), the elaborated listing and a call root stamp. `~^`, `===`, `!==`,
   `==?`, `!=?` keep their entry (ex12 `~^`, ex13 `===` bare in golden).
   Grid tests/probe/r11u576repro/cases/EX: ex01 ex05 ex07 ex10 ex11 ex14 ex16 ex17 stamped in
   golden, NOT_EQUAL -> STRICT_EQUAL; ex06 ex08 ex09 ex12 ex13 ex15 and exop* controls (equal on
   both). The r11u201 probe cases Q/q01 (STRICT_NOTEQUAL type), q09, q10 (NOT_EQUAL) convert.
   Residues tools/probe/r11u576repro/cases/EX ex02 ex03 (an exported typedef's name, cluster A'
   below), ex04 (`export base_pkg::*`: slang rejects the call, `use of undeclared identifier
   'inc'`; out of scope).

2. **§ pkgPatternCallArgTs576** (`R11U576_PKGPATARG_OFF`, src/ExprEmit.cpp, the call-argument
   stamp beside § pkgRetTopCallArgFormalTs8). A user call inside an element of an assignment
   pattern (through operations other than a conditional, tagged patterns and calls) in a
   PACKAGE subroutine body stamps each ref_obj actual with the callee formal's typespec, in
   every listing of that body: compileAssignmentPattern forces Reduce::Yes when the component is
   a Package (CompileExpression.cpp:4680-4684) whatever the statement, and both the elaborated
   package and its unelaborated twin are Packages. Same gates as law 8's window (callee bound
   and declared first, `pkgScopeInst`). Abstains on any actual that is not a ref_obj (not
   measured). Grid tests/probe/r11u576repro/cases/FA: fa01 fa02 fa03 fa06 fa08 fa10 NOT_EQUAL
   -> STRICT_EQUAL (return pattern, assignment `r = '{...}`, positional, no caller at all,
   different formal names); fa04 (`return nb(c)`), fa05 (member assignments), fa07 fa09 (module
   functions), fa11 (concatenation), fa12 (operation) bare controls.

3. **§ tdElemMultiDimTs576** (`R11U576_TDMULTIDIM_OFF`, src/TypeEmit.cpp makeTypespec, the
   vector-typedef packed-array form). A declaration with TWO OR MORE packed dims over a vector
   typedef (`p_t [1:0][0:0] x`) gets, in the elaborated (tf-context) call, the form the one-dim
   case already had: an anonymous logic_typespec whose span ends at the first dim, whose Ranges
   are every written dim, and whose Elem ref points at a per-use named alias clone of the
   element typedef (Typedef_alias -> the shared typedef, Instance = the typedef's); ours wrote a
   bare dim-less shell spanning every dim. Two limits, both measured on the open probe case
   tests/probe/r11u525repro/cases/T/t05_tp_two_hop_2d (`typedef word_t [1:0] pair_t;
   typedef pair_t [1:0][1:0] entry_t;`, word_t a type parameter), which a first version moved
   STRICT_NOTEQUAL -> NOT_EQUAL: the per-use clone is made only for an element typedef WRITTEN
   with a keyword type (`typedef logic [31:0] p_t`; one written over a type parameter or another
   typedef keeps the shared object), and the span cut to the first dim is a declaration's (a
   typedef's own target keeps its whole span, golden entry_t 3:11-3:28). With both, t05 reads
   its baseline again. Grid tests/probe/r11u576repro/cases/TD: td03 NOT_EQUAL -> STRICT_EQUAL;
   td08 (one dim) control. Residues tools/probe/r11u576repro/cases/TD td01 td02
   td04-td07: an element typedef that is itself a typedef of a typedef (`typedef w_t [1:0] p_t`)
   diverges earlier on the elaborated alias copies of `w_t` (golden's per-use `word_p` copies
   with Typedef_alias), on both binaries.

## Residues (first differing object after the laws)

- **lrm_package_export** (STRICT_NOTEQUAL name(1)): a logic_typespec 4:11-4:22 golden names
  `nib_t`, ours `base_pkg::nib_t` — the typedef reached through `export base_pkg::nib_t` in
  top_pkg's copy of `inc` (golden ex03: the formal `x`'s typedef copy under
  `ref_typespec (top_pkg::inc::x)`). Decided by Surelog's export handling of package typedefs
  (not located).
- **typaram_pav_dims** (STRICT_NOTEQUAL fullname(3)): the `data_t` alias ref of the one-dim
  `data_t [3:0] arr` elaborated typespec, golden fullname `work@typaram_pav_dims.data_t`, ours
  `data_t`, and the type parameter's default logic_typespec parent (golden none, ours the
  type_parameter).
- **packed_typedef_elem_leaf_width**: the elaborated PORT typespec of `Idx [DW-1:0][SR-1:0]
  ptr` (a `$unit` vector typedef over a `$unit` int localparam): the element clone's range bound
  is golden's reduced `INT:3` at 16:16-16:18, ours the unreduced `IW-1` operation (the port
  route builds the clone through the def-style path).
- **typedef_chain_dims**: the elaborated alias copies `word_p` (Typedef_alias -> word_p) the
  element typedefs `data_t` / `pair_t` point at; ours points at the shared object (grid TD td01
  td02). Further layers: golden's elaborated `arr` / `wentry` are logic_var with the element
  typespec, ours packed_array_var with ranges.
- **Cluster D** (GenForIfaceLocalparamNestedGen d/t, iface_struct_field_param_width d/t,
  NoParamSubs t, ParamNoSubst t): first difference unchanged — the instance's param_assign Rhs
  operation lacks golden's ref to the parameter's typespec. Grid tools/probe/r11u576repro/
  cases/PA: pa01 pa02 pa04 pa05 pa06 pa07 equal (flat packed struct, override by a package
  parameter, module and interface); pa10 (nested UNPACKED struct over an interface) reproduces
  iface_struct_field_param_width's head; pa08 (flat unpacked) diverges earlier at a constant;
  pa09 pa11 pa12 (nested PACKED) diverge earlier in the PACKAGE listing (ours flattens the
  package parameter's pattern in place, golden keeps the tagged form); pa03 (override by a
  literal pattern) diverges at the typed operation itself. The distinguisher is packed versus
  unpacked plus nesting; the producing site (DesignElaboration.cpp:2862-2895 for default values,
  2410-2440 + NetlistElaboration.cpp:592-604 for overrides sharing a package complex value) is
  located but not proven per shape.
- **Cluster E** (array2d_enum_struct_row_default, array_default_struct_enum_member,
  array_elem_field_write_whole_default, both modes): unchanged. Grid
  tools/probe/r11u576repro/cases/AD: `'{default: PDef}` on an unpacked array target (ad01
  always_comb, ad04 assign, ad07 2-D row, ad08 initial) flattens the def-view localparam
  (positional constants, parentless ref -> the struct), substitutes the flattened operation into
  the `default:` tagged pattern and stretches the elaborated parameter typespec copy's end
  (2:11-4:12); ad02 ad03 ad05 ad06 (no default-pattern use, a struct target, a positional
  array pattern, an element write) are equal. Three coupled objects; not landed.
- **CastAssignmentPattern** (d/t): unchanged; the cast operation golden keeps over the pattern.
- **Tnoc** (d/t; read with a single-row filtered harness run and uhdm-cmp only): first
  differing object `ref_typespec (tnoc_pkg::get_byte_size_width)` under the `operation`
  127:25-127:73 (`tnoc_clog2(packet_config.max_data_width / 8) + 1`, the argument of the outer
  `tnoc_clog2` in a package function's `return`), actual the `bit_typespec` 66:37-66:40 of
  tnoc_clog2's formal `bit [31:0] n`; ours writes no ref. Deciding source
  ExprEval.cpp:8441-8484 (evalFunc stamps whatever reduceExpr returns for the actual; for an
  operation that reads a formal that is the operation object itself). Next step: extend
  § pkgRetTopCallArgFormalTs8 / § pkgPatternCallArgTs576 to operation actuals, with a grid of
  `return f(g(x) + 1)`, `return f(x + 1)`, `return f(x[3:0])` in package and module functions,
  and the ref's full name (the enclosing function's) measured.

## Drivers

- `grid.sh <work dir> <case dir>...` — one line per case (converge.sh with --single-unit, then
  uhdm-cmp and uhdm-strictcmp); SLANG_UHDM names the binary.
- `onoff.py` — the on/off byte scan (pass 573's driver, with `--keys` to rerun a row list).

## Where the laws fire (on/off scan)

`onoff.py` on the final binary, `R11U576_OFF` against the binary as is, over the probe set and
both suites in both modes (fenced tests dropped): rows=42930, 59 change bytes, 0 timeouts.
With `R11U576_OFF=1` the binary writes the pristine bytes on every grid case, every changed
probe case (109 cases) and every changed suite row (14 rows).

- Law 1 (§ xorCallArgReduces576), 34 probe cases: the 8 EX movers; r11u201repro Q/q01 q09 q10,
  S/s06; r11u155repro UF/f12 f13 f18 f19; v11u155repro UF/g03 g04 g05; r11u162verify mag/m04,
  uag/u05; r11u182verify K/k03; r11u208verify OA/o03, X/x04; v11u201repro X/x01 x02 x03;
  v11u299repro VE/ve07; v11u432repro VU/vu10; v11u114repro set1/e10; and uhdm2rtlil
  lrm_package_export d/t. Every one is a user call under `^`.
- Law 2 (§ pkgPatternCallArgTs576): the 6 FA movers and uhdm2rtlil
  func_struct_pattern_return_comb d/t.
- Law 3 (§ tdElemMultiDimTs576): TD/td03, v11u111repro brk/f6/x64_two_dims_positional,
  r11u290repro T/t01 t08 t16 t25 t26, v11u290repro VT/vt01 vt02 vt08 vt17, surelog
  LogicTypespec d/t, uhdm2rtlil packed_typedef_elem_leaf_width, typaram_pav_dims,
  typedef_chain_dims d/t. On the 290 family and LogicTypespec (a PACKAGE-qualified element
  typedef, `pkg::T [1:0][7:0] x`) the listing is unchanged (the same dump, the same first
  divergence and the same dump-diff length as pristine): the typespec the law builds there is
  not reached from the design (another site supplies the listed one), so only unreachable bytes
  move. Golden's object there is a span-less, parentless anonymous logic_typespec with the
  shared package typedef as Elem (open, the r11u290 cluster).

Probe verdicts on the final binary, baseline -> now:
NOT_EQUAL -> EQUAL: r11u155 UF/f12 f13, r11u162 mag/m04 uag/u05, r11u182 K/k03, r11u201 Q/q09
Q/q10 S/s06, r11u208 OA/o03 X/x04, v11u201 X/x01 x02 x03, v11u432 VU/vu10;
STRICT_NOTEQUAL -> EQUAL: r11u201 Q/q01;
NOT_EQUAL -> STRICT_NOTEQUAL: r11u155 UF/f18 (line), f19 (line), v11u155 UF/g03 g04 g05 (line),
v11u299 VE/ve07 (line), v11u111 x64_two_dims_positional (file);
unchanged NOT_EQUAL: the 290 family above, v11u114 set1/e10 (same head, dump diff 432 -> 404
lines). New cases: 34 EQUAL under tests/probe/r11u576repro.

Predicted before the scan: the target rows func_struct_pattern_return_comb (conversion),
lrm_package_export (to STRICT_NOTEQUAL), the r11u201 Q cases q01 q09 q10 (the `^` cases of
§ nonReduceOpArgBare201's grid). Not predicted: the other `^` probe cases of passes 155, 162,
182, 208, 201v, 299, 432, 114 (every one a call under `^`, all moving toward equal) and the
law-3 cases outside TD; a first version of law 3 also moved r11u525 T/t05_tp_two_hop_2d and
uhdm2rtlil typaram_typedef_2d away from their baseline, which set the two limits of law 3.

## Gate

One full gate (`tests/sweep.sh`, all five stages) on the final binary, after `tests/LAWS.md` was
regenerated: exit 0, `regressions=0` on every stage.

- probe: EQUAL=35128 NOT_EQUAL=725 SLANG_FAIL=1 STRICT_NOTEQUAL=2253 (of 38107);
  regressions=0 conversions=15 changes=7 only-fresh=98 (33 EQUAL here; 65 from pass 569's
  r11u569repro / v11u569repro: 61 EQUAL, 4 STRICT_NOTEQUAL). The 15 conversions and 7 changes
  are the probe verdicts listed above.
- surelog: regressions=0 conversions=0 changes=0 (LogicTypespec d/t change unreachable bytes
  only; Google testflags TIMEOUT is in the baseline).
- uhdm2rtlil: regressions=0 conversions=2 changes=4: func_struct_pattern_return_comb d/t
  CMP_NOTEQUAL -> CMP_EQUAL; lrm_package_export d/t CMP_NOTEQUAL -> STRICT_NOTEQUAL name(1);
  typaram_pav_dims d/t CMP_NOTEQUAL -> STRICT_NOTEQUAL fullname(3).
- downstream: regressions=0.
- sv-tests: regressions=0 conversions=0 changes=0 (the one TIMEOUT is in the baseline).

No independent verifier has run on this pass.
