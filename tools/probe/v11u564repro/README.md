# v11u564repro — adversarial verification of pass 564 (the type operator)

Verifier of r11u564repro on the matrix slang v12.2, Surelog and UHDM v1.92,
uhdm2rtlil v0.71. Base: the pushed head 114c12125 plus the verified patch of
pass 563 (package let calls); the implementer's patch applied with
`git apply -3`, every hunk clean (no 3-way merge in src/ExprEmit.cpp).

Direction in every diff below: LHS, `-`, golden = Surelog; RHS, `+` = ours.

## Verdict: ACCEPT-WITH-FIX

The four laws reproduce: TypeOperator (default, testflags) and
lrm_type_operator (default, testflags) read CMP_EQUAL with strict equal on
the verified binary, through the harness. No cell that the implementer's
binary had EQUAL leaves EQUAL, and no pristine-EQUAL cell regresses.

What broke: § typeOpEqualityFolds564 wrote a folded value that Surelog
v1.92's `foldTypeEquality` does not compute, in three families (all cells
pristine-wrong, so no verdict regression, but a wrong 0/1 in the
if-generate condition):

| family | cases | golden | implementer |
|---|---|---|---|
| width of a multi-dimension packed operand | f08 m08 m09 m10 m11 m12 | innermost range only | full width |
| parameter-sized operand, parameter overridden by the parent | f11 f28 m15 m16 m17 | sized with the DEFAULTS | sized with the instance's override |
| net declared with a net keyword and an implicit type, `signed` | f16 f24 m01 m03 m14 | unsigned | signed |

## The source of each refinement

All three sit inside § typeOpEqualityFolds564 (src/ExprEmit.cpp), each under
its own switch; `R11V564_OFF=1` drops all three and gives back the
implementer's binary's bytes.

* `R11V564_FOLDINNER_OFF` — `foldTypeEquality` sizes with
  `Bits(..., sizeMode=true)` (CompileExpression.cpp:7887-7890), which calls
  `ExprEval::size(..., full = !sizeMode = false)` (:5607-5608), and with
  `full` false only the LAST range of the typespec counts
  (third_party/UHDM/templates/ExprEval.cpp:1695-1709). `logic [3:0][7:0]`
  sizes 8. Also through a typedef of the whole packed type (m11). A typedef'd
  ELEMENT under a packed dimension (`byte_t [3:0] x`, m20) is not decoded:
  the fold abstains there.
* `R11V564_FOLDDEFAULTS_OFF` — the fold runs in `compileExpression` of the
  module DEFINITION (no instance): a parameter-sized operand is sized with
  the parameters' defaults whatever the instance overrides (an override
  `#(.W(4))` of `W = 8` still folds `type(x) == type(logic [7:0])` to 1;
  the elaborated view still takes the instance's branch). Our definition
  view is emitted from one instance's body, so the operands are resolved in a
  default instance of the definition (`InstanceSymbol::createDefault`, one
  per definition). A non-local parameter without a default abstains (f29:
  golden 0, not decoded).
* `R11V564_FOLDNETSIGN_OFF` — `getObject` compiles the Signal's TYPE node
  (CompileExpression.cpp:286-291); a net declared with a net keyword and an
  implicit type keeps `signed` on the Signal (CompileHelper.cpp:2378-2380,
  2441, 2454), not in the node, so its typespec is unsigned (`wire signed`,
  `tri signed`, `input wire signed`, ANSI and non-ANSI). `wire logic
  signed`, `reg signed`, `var signed`, `logic signed` and an `input signed`
  without a net keyword keep it (m02 m06 m07 f01 m13 m18). getObject asks
  the ports first (:270-276): a non-ANSI port declared again as a net
  (`input [7:0] a; wire signed [7:0] a;`, m19: golden 0, read off the port
  line) abstains, and so does an ANSI port continuing the previous header.

§ typeOpVarNoSign564's source, which the implementer did not cite, is now
in its comment (src/TypeEmit.cpp): CompileHelper.cpp:2600-2611 sets a
variable Signal's `is_signed` only when the data type's first child is an
integer-atom or real keyword, :2620-2622 when `signed` follows it (:2663);
`var type(...)`'s first child is the Type_reference node, and the variable
takes the Signal's signing (ElaborationStep.cpp:2211). Measured on s01-s08
and s14 (`int`, `logic signed`, `byte`, `int unsigned`, `real`, `string`,
`bit [5:0]`, `integer`, `shortint` inside `type(...)`): all EQUAL.

§ typeOpEqualityFolds564's comparison itself (`UhdmType`, `typespecSigned`,
`Bits`) was checked against the implementer's kind mapping on f03 f06 f07
f13 f14 f22 f25 f27 (`reg` vs `logic`, `integer` vs `int`, `int unsigned`,
`logic` vs `bit`, `int` vs `logic signed [31:0]`, `shortint`, signed `bit`):
golden and ours fold to the same value in each.

## The attack grid (verified binary)

`drivers/vgrid.sh <verified> <pristine> <implementer> <work>` runs every case
of this pass and of r11u564repro. 126 cells: 4 Surelog rejects, 3 slang
rejects (f10 n01: a name used before its declaration; a14), and

| pristine | implementer | verified | cells |
|---|---|---|---|
| not equal | EQUAL | EQUAL | 68 |
| STRICT_NOTEQUAL | EQUAL | EQUAL | 4 |
| not equal | not equal | EQUAL | 7 (f08 f11 f28 f30 f32 m16 m17: the refinements) |
| not equal | STRICT_NOTEQUAL | STRICT_NOTEQUAL | 1 (n07 anonymous enum) |
| STRICT_NOTEQUAL | STRICT_NOTEQUAL | STRICT_NOTEQUAL | 5 |
| not equal | not equal | not equal | 41 (residues) |

No pristine-right, patched-wrong cell; no implementer-EQUAL cell lost.
Switch-off identity: `R11U564_OFF=1` on the verified binary equals the
pristine binary byte for byte on all 119 cells with a database and on the
moved rows (TypeOperator, VarType, lrm_type_operator, both modes);
`R11V564_OFF=1` equals the implementer's binary on all 119 cells; each
`R11V564_*_OFF` alone gives the implementer's bytes back on its own cases
(f08; f11, m16; f16, m19).

The fold's value equals golden's on every cell where it fires (58 fold
cells). Cases that judge EQUAL or STRICT_NOTEQUAL on the verified binary are
under `tests/probe/v11u564repro/cases/V/` with a `LAW` file; the residues
stay in `cases/V/` here.

Axes covered: name operands that are ANSI / non-ANSI / implicit / `inout`
ports, body `logic`/`reg`/`var`/`bit`/`int`/`integer`/`byte`/`shortint`/
`int unsigned` variables, `wire`/`wand`/`tri` nets, signed and unsigned,
packed 1-D/2-D/3-D, typedef'd, unpacked, struct and enum variables;
operand pairs of two names, two data types, the same name twice; all four
operators and both outcomes; one, two and differently parameterized
instances, parameter overrides from the parent, dependent defaults,
package-constant defaults, type-parameter overrides, interface ports;
`type(name)` as variable, net, port, function return type, localparam
value type, two localparam types; data types `int`, `logic signed`, `byte`,
`int unsigned`, `real`, `string`, `bit`, `integer`, `shortint`, enum,
struct, for variables, nets, ports, localparams and header defaults.

## Residues (first differing object, golden first)

Fold (the fold abstains or the elaborated design differs; none is a wrong
fold value on the verified binary):

* f04 f05 f16 f24 m01 m03 m08 m09 m10 m11 m12 m14 m15 — the fold's value
  equals golden's, but golden's ELABORATED view takes the branch its own
  fold names, while slang elaborates by the LRM's type matching
  (`logic [8-1:0]` vs `logic [0:7]`, `bit [7:0]` vs `byte unsigned`, the
  innermost-range width, the lost net signing, a type-parameter default):
  first difference a `gen_scope_array` of the other branch.
* f18 `((type(a) == type(...)))` — golden folds through the parentheses
  (constant spanning the inner expression); ours abstains (operation).
* f23 `logic x [4]` vs `type(logic)` — golden 1 (unpacked dimensions are not
  in the typespec); ours abstains, and slang elaborates the other branch.
* f29 a parameter without a default — golden 0; ours abstains.
* m19 non-ANSI port redeclared as a signed net — golden 0 off the port
  line; ours abstains.
* m20 `byte_t [3:0] x` vs `type(logic [3:0])` — golden 1; ours abstains.

Name and data-type laws (all pristine-wrong, the laws abstain or a
neighbouring object differs):

* n05 unpacked referent `logic [3:0] x [2]` — golden `logic_var t` (no
  unpacked dimension), ours an array.
* n08 `wire type(a) n`, s09 `wire type(logic signed [3:0]) n`, s15
  `input type(logic signed [3:0]) a` — the net's / port's own fields
  (`logic_net`).
* n10 a function return type, n11 a localparam's value type `type(a)` —
  golden's typespec at the referent's span; ours abstains (the declaration
  is not a module variable or net).
* n17 inside an interface — the laws key on a module.
* n18 n19 a declaration in a generate block; n21 `type(a[3:0])` — golden
  writes no typespec; ours one.
* n25 non-ANSI port redeclared as a net — golden reads the port line's type
  (`input [3:0]`), ours the net's.
* s10 `type(enum ...)` — golden's `enum_typespec` differs at the first
  member.
* m02 m07 — the referent net `wire logic signed n` / `var signed [7:0] v`
  differs before the fold (`logic_net`), unrelated to pass 564.

## Gate

Full gate (`tests/sweep.sh`, all five stages, cached goldens) on the
verified binary, base 114c12125 + pass 563's verified patch: exit 0.

    probe       regressions=0 conversions=15 changes=0 only-fresh=144
    surelog     regressions=0 conversions=2 changes=0
    uhdm2rtlil  regressions=0 conversions=2 changes=0
    downstream  regressions=0
    svtests     regressions=0 conversions=1 changes=0

Pass 564's movers: TypeOperator default and testflags, lrm_type_operator
default and testflags (CMP_NOTEQUAL -> CMP_EQUAL); 84 fresh probe rows (23
r11u564repro, 61 v11u564repro). Pass 563's movers on the same base: the 15
probe conversions (r11u415repro LT lt01 lt02 lt04 lt06 lt08, v11u415repro
VL vl02 vl03 vl06 vl08 vl09 vl10 vl13 vl16, v11u514repro VL l03_pkg_let
l18_pkg_two_modules), its 60 fresh rows, and the sv-tests row
hdlconvertor_std2017_p292 (DIFFERENT -> EQUAL). No other mover.
