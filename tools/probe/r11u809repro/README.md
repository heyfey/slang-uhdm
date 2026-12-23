# Pass 809 (implementer): the reduced port actual of an elaborated child

Base: 3e0c19a73e (the pin move to slang v12.3, Surelog and UHDM v2.3,
uhdm2rtlil v0.71.5; the 7346 probe cases moved into the gate; pass 804).
Direction everywhere: golden (Surelog) first, ours second. Targets: the two
uhdm2rtlil v0.71.5 tests pass 805 named and did not take.

## Step 0 (written before any edit, on the base binary)

### shift_fold_port_actual (default and testflags)

- Verdict: CMP_NOTEQUAL in both modes (66 / 65 dump lines of golden / ours
  once the checkout paths are taken out, both modes alike).
- First difference: the elaborated child `u` of `rnd #(.P(8)) r`, port
  `in`, HighConn `e[P:0] | (p ? 1'b1 << P : 1'b0)`:
  1. the left bound `P` of the part-select `e[P:0]`: golden a constant that
     is a copy of the instance's param_assign right side (UINT:8, vpiSize
     32, a ref_typespec `work@shift_fold_port_actual.r` onto a COPY of the
     int_typespec of `parameter P = 3`, its parent left at the
     param_assign), at the span of `P`; ours keeps the ref_obj.
  2. `1'b1 << P` inside the conditional: golden a constant UINT:256 of
     vpiSize 9 at the span of the left operand `1'b1` (11:36-11:40); ours
     keeps the operation.
  The rest of the 66 lines is the int_typespec copy and the order of the
  weakly-referenced listing it moves.
- Shape: a port actual of a child instance that is an OPERATION over a
  part-select with a parameter bound and a conditional with a constant shift
  arm, inside a module instantiated with a parameter override.
- What moved it: neither pin. It is a new test of uhdm2rtlil v0.71.5 (an
  ONLY-FRESH row). On Surelog v1.96 with the release exporter the same two
  differences stand (131 dump lines, uhdm-cmp not equal); the v1.96 and v2.3
  goldens differ only in the shift's vpiSize (64 there, 9 here: Surelog
  v2.3's UHDM sizes a folded left shift from its left operand, the rule of
  § lshiftSizedOperandWidth804).
- Nearest laws: foldBareParamBound / foldBareParamBoundIn (ModuleEmit.cpp,
  BasicOh: a bare parameter bound of a part-select HighConn becomes the
  parameter's 64-bit UINT; run only when the HighConn IS the part-select,
  so here it does not reach), § boundLeafValueKind629 (names the bare bound
  as a residue: "golden installs the param_assign's own constant there",
  tools/probe/r11u629repro/cases/BL/*_bare), § lshiftSizedOperandWidth804
  (the size table, written for an untyped parameter's initializer; its
  verifier lists the port actual `A << 4` as a site it does not reach).

### shift_selfdet_concat (default and testflags)

- Verdict: CMP_NOTEQUAL in both modes (70 / 94 dump lines).
- First difference: the definition view of `mid` lacks the ref_module of
  `sink u({1'b1 << P, 1'b0}, port)` (golden lists it with both ports; ours
  does not list the instance at all): the concatenation actual is taken for
  a UDP output (pass 805's cause (i), src/EmitHelpers.h
  `udpShapedInstanceSyntax` / `isNetLvalueSyntax`). Then the elaborated
  HighConn: golden folds `{1'b1 << P, 1'b0}` to a 2-bit constant BIN:00 at
  the concatenation's span (the shift self-determined at its left
  operand's one bit), ours keeps the concatenation; then the continuous
  assignments `cat`, `rep`, `sig`, `fit` (golden folds and drops spans).
- Shape: a concatenation of a constant shift and a literal, as a port
  actual and as the right side of continuous assignments.
- What moved it: a new test too; Surelog v2.3 writes 98 dump lines other
  than v1.96 (pass 805's measure). Not taken before shift_fold_port_actual.

## Grid (scratch cells, base binary, both views)

Every cell: `module m(input [3:0] i, output [3:0] o)` instantiated in
`mid #(parameter P = 2)` which `top` instantiates as `mid #(.P(3)) r`,
unless said otherwise.

| cell | actual of `u` | golden (parse view, elaborated `u`) | base |
|---|---|---|---|
| a01 | `e[P:0]`, mid is the top | P: copy of the param_assign constant (size 32, typespec copy) | 64-bit UINT, no typespec |
| a02 / a03 | `e[P:0]`, overridden / default | the same, the override's value 3 | the same 64-bit form |
| c12 | `e[P:0]`, `int unsigned P` | the same, the copy of its int_typespec | 64-bit form |
| c13 | `e[Q:0]`, `localparam Q = P + 1` | the same | equal but for the parent |
| c14 | `e[7:P]` (right bound) | the same | 64-bit form |
| b07 / c11 | `e[P:0] \| 4'd1` | the same copy inside the operation | ref_obj |
| b09 | `{b, e[P:0]}` | the same copy inside the concatenation | ref_obj |
| c02 / c04 | `e[P:0]` in a generate-if / for | ref_obj kept | equal |
| b08 | `e[P]` | equal | equal |
| a08 | `e[3:0] \| P` | P a fresh 64-bit UINT | equal |
| a04 / a05 / a06 / b05 | `1'b1 << P` (top, overridden, default, named) | constant UINT:8 size 4 at the span of `1'b1` | operation |
| b04 / b10 / a07 | the shift under `\|` / a conditional | the same constant | operation |
| c01 / c03 | the shift in a generate-if / for (3 iterations) | the same constant in each | operation |
| c08 | `Q << P`, `Q = 2'd1`, P = 1 | UINT:2 size 3 at `Q` | operation |
| c09 | `1 << P` | UINT:8 size 64 | operation |
| c10 | `1'b1 << P`, P = 6 | UINT:64 size 7 | operation |
| c06 | `1'b1 << e[1:0]` | operation | equal |
| b02 | `1'b1 << 3` | UINT:8 size 4 | operation |
| c07 | `(1'b1 << P) + 1` | UINT:9 size 64 at `(1'b1 << P)` | operation |
| b01 / b03 | `P + 1` (whole, under `\|`) | UINT:4 size 64 at `P` | operation |
| b06 | `4'd8 >> P` | UINT:1 size 64 | operation |

Surelog compiles every positional and named actual of an elaborated child
with `Reduce::Yes` (NetlistElaboration.cpp, high_conn_): every
sub-operation whose operands reduce to constants folds (to the left
operand's span), and a bare parameter bound of a part-select takes a clone
of the param_assign's right side (CompileExpression.cpp, the
`clone_tree(param->Rhs())` arm). Outside a generate scope only for the
bound (c02, c04 keep the reference).

## Laws

Three laws, each with its own switch; `R11U809_OFF=1` drops the pass.

1. **§ hcBareBoundPaClone809** (`R11U809_HCBOUNDCLONE_OFF`,
   src/ModuleEmit.cpp `hcBoundRecord809` / `hcBoundCloneDrain809`, the
   drain called from src/UhdmExporter.cpp after the 793 drain). A
   part-select bound of an elaborated child's port actual that is a bare
   parameter reference becomes a clone (`clone_tree`) of the instance's
   param_assign constant: its value, size and kind, its ref_typespec onto a
   copy of the typespec, its parent the param_assign, at the reference's
   span. The part-select may be the whole actual (the old
   foldBareParamBound site, which now records it) or nested under an
   operation or a concatenation (the walk of law 2). Only when the
   instance's scope steps up, past an instance array, to a module body;
   in a generate scope golden keeps the reference (§ genConnPselBoundKeepsRef632).
2. **§ hcConstShiftFolds809** (`R11U809_HCSHIFTFOLD_OFF`,
   `UhdmExporter::hcConstFolds809`, called before `p->High_conn(h)`). A
   left shift (`<<`, `<<<`) in the actual whose operands reduce to
   constants (literals, parameters, operations of them), and whose parent
   is not itself such an operation, folds to one UINT constant: the value
   shifted, the size from § lshiftSizedOperandWidth804's table (now the
   member `lshiftFoldSize804`, shared by both sites, not copied), at the
   left operand's span. As an operand of a concatenation that does not
   reduce, the shift is self-determined: the left operand's width, the
   value masked to it, the shift's own span.
3. **§ udpConcatLvalueInside809** (`R11U809_UDPCONCAT_OFF`,
   src/EmitHelpers.h `isNetLvalueSyntax`). A concatenation is a net_lvalue
   only when every element is one (IEEE 1800-2017 A.8.5); Surelog parses
   `m u(<net_lvalue>, ...)` as a udp_instantiation, with no ref_module in
   the definition view, only then. The base took any concatenation.

Clauses and their cases: `CLAUSES`. The cases under
tests/probe/r11u809repro/cases/{A,B,E} read STRICT_EQUAL in both views;
the residues are under cases/R here.

## Measured

- Grid (scratch cells a01..f08, both views, base against the pass): 41
  cells convert to STRICT_EQUAL (and the copy of shift_fold_port_actual),
  8 are byte-identical and stay equal (a08, b08, c02, c04, c06, e02, e04,
  e07), c13 stays equal with its bound's parent now golden's, 7 are
  byte-identical residues (b01, b03, b06, c07, d01, d11 a generate-if
  fullname as on the base, d12). No cell
  holds an object that neither golden nor the base has (idlist23 keys).
- Switches: `R11U809_OFF=1` gives the base's bytes in every cell, both
  views. Each switch alone gives the base's bytes on its own law's cells
  and the pass's on the others' (cells mixing laws give a third set, as
  they should).
- Coverage. Law 1: every non-generate part-select cell golden clones in
  (a01-a03, b07, b09, c11-c14, d02, d07, d13). Law 2: every left-shift
  cell golden folds whose parent does not reduce (a04-a07, b02, b04, b05,
  b10, c01, c03, c08-c10, d04, d05, f01-f08); not c07 (the enclosing
  operation folds, a residue) nor d01 (an interface's actual, another
  emission path). Law 3: e01, e03, e05, e06, e08 (every concatenation
  with a non-lvalue element).
- Neighbours (the case directories of passes 155, 171, 176, 200, 629, 632,
  662, 804 under tests/probe and tools/probe, 1638 cases, both views): every
  tests/probe case byte-identical. 21 tools/probe residues move, all toward
  golden, none with a new object: 18 now read STRICT_EQUAL (r11u629
  BL/pow_iu_bare, BL/pow_none_bare; r11u632 H/h10_top_bare_bound,
  S/s17_udp_literal_elem; v11u171 Q/c07_const_in_concat,
  Q/c12_op_in_concat; v11u176 UL/l05_lit_last_in_first; v11u629
  landing/b01_shifted_bounds; v11u632 G/g03_top_both_bare,
  W/w17_literal_in_concat_x, W/w18_string_in_concat,
  landing/g09_nested_gen_and_top, landing/s01, s02, s09; v11u662
  IV/n_prmsel, IV/prmsel; v11u804 X/x12_port_actual), 3 come nearer
  (r11u176 UD/u3_concat_lit_implicit, UD/u7_two_insts_one_stmt, v11u632
  landing/s03_string_in_concat).

## Residues

- b01 `P + 1`, b06 `4'd8 >> P`: golden folds every reducible operator
  (vpiSize 64); only the left shift's size rule is measured here.
- c07 `(1'b1 << P) + 1`: golden folds the enclosing addition (UINT:9,
  vpiSize 64); the law abstains under a reducible parent.
- d01: an interface instance's actual (golden folds there as well).
- d12 `Q << P` with `Q` overridden to `3'd1`: golden sizes from the
  override (4); the 804 table abstains.
- t02 `{1'b1 << P, 1'b0}` (shift_selfdet_concat's port): golden reduces
  the whole concatenation to BIN:00 of vpiSize 2 at its span. A fourth
  cause (with the folds of its continuous assignments), not taken: the
  brief stops at three laws. Law 3 already gives that test its ref_module.

No independent verifier ran inside this pass; the verify pass follows.
