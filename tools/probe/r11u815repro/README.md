# Pass 815 (implementer): a defparam'd parameter's dependents read the defparam as an instance override

Direction in every diff: LHS, `<`, `-`, golden = Surelog v2.3; RHS, `>`,
`+` = ours.

## Step 0 (written before any edit of a source)

Base binary: the build of f7f7d5c52f (md5 c6dcef23518bc714620f28fa3f2160ba).
Both modes (the cell runner: Surelog `-parse` / `-parse -elabuhdm`, ours
without / with `--elabuhdm`). All twelve read CMP_FAIL in both modes on
the base; every exit status 0; no `ERR:` / `SNT:` in Surelog's logs.

| Target | shape | first difference (golden / ours) |
|---|---|---|
| r11u489 DS/ds02 | `A = 4'd15; B = A + 4'd1; defparam u.A = 20` | B's constant INT:21 size 64 / size 4 |
| r11u489 WM/wm09 | the same, `C = B + 4'd1; assign o = C`, defparam 6 | B INT:7 size 64 / 4 |
| r11u489 WM/wm10 | `B = A + 4'd1`, defparam 6 | B INT:7 size 64 / 4 |
| r11u489 WM/wm02 | `A = 4'd15; B = A + 1; assign o = B`, defparam 6 | B UINT:7 size 64 under the param_assign and a UINT:7 size 8 clone under the cont_assign / one INT:7 size 8 shared by both |
| r11u489 WM/wm08 | `A = 3'd7; B = A + A`, defparam 1 | the same: UINT:2 64 plus a clone / INT:2 8 shared |
| v11u489 VD/vd13 | `parameter logic [3:0] A = 4'd4; B = A + 1`, defparam 6 | the same: UINT:7 64 plus a clone / INT:7 8 shared |
| v11u487 VM/vm05 | `parameter logic [3:0] A = 4; B = A + 1`, defparam 20 | B UINT:21 / UINT:5 (and the clone 21 / 5) |
| v11u491 VT/vt53 | `parameter bit [7:0] A = 4'd4; B = ~A`, defparam `4'd6` | B UINT:9 / UINT:11 (size 4 both) |
| r11u487 DD/dd31, r11u489 NB/nb05 | `A = 4; B = ~A; assign o = B`, defparam 6 | B UINT:2^64-7 size 64 / UINT:2^32-5 size 32; the clone 249 / 251 |
| v11u489 VN/vn13 | the same, defparam 9 | 2^64-10 at 64 / 2^32-5 at 32; 246 / 251 |
| v11u489 VN/vn25 | the same, two instances, `defparam u2.A = 7` | u2's B 2^64-8 at 64 / 2^32-5 at 32; u1 equal |

What moved them: **Surelog v2.3**, its commit 79b2e9367d
(DesignElaboration::collectParams_: "a DEFPARAM targeting THIS instance is
an override like `#(...)`: apply it BEFORE the default assignments").
Surelog v1.96 (run on the same twelve sources) writes every dependent from
the pre-defparam value (ds02 B 16, wm02 B INT:16, dd31 B 2^32-5 at 32,
vt53 11, vm05 5), which is what § dpDepPreDefparamValue487 and the laws of
489 and 491 on top of it reproduce; v2.3 writes the defparam's value. slang
v12.3 did not move them: our databases are the ones the base wrote against
the v1.96 golden.

The control (brief item 3): the same twelve sources with the defparam
replaced by the instance override `m #(.A(v)) u(o)` (cases/O). Golden of
each control equals golden of its defparam case in every line except
`vpiOverriden:1` on the overridden param_assign (and, in vt53, the
defparam'd A's own constant UINT:6 against the override's INT:6, a field of
A that ours already writes golden's way). So v2.3's rule is the brief's
reading: a defparam applied to an instance is an instance override for the
dependents. Ours on the controls: STRICT_EQUAL in both modes for ten of
eleven (O/vm05 is CMP_FAIL like vm05). The base's override path is golden's;
the defparam path is not, at three sites, each one law of the base that
reads the instance's override actual from the instantiation syntax and the
default when there is none:

1. sizes (ds02, wm09, wm10): § unboundedAddSize489's `sized489` reads A's
   default 4'd15 as a sized leaf and writes slang's self-determined 4; with
   `R11U489_ADDSIZE_OFF=1` all three read STRICT_EQUAL. The size is not
   § sizedUnsOverflowKeeps808's or § sizedFoldOverflowKeeps807's: no sum in
   the three overflows (6 + 1, 20 + 1 in 64 bits), and golden writes a
   folded constant, not an operation.
2. `~A` (dd31, nb05, vn13, vn25, vt53): § dpDepBitNegUint489 values the
   operand from the instantiation actual or the default (4, size 32; vt53
   `4'd4`) where golden values it from the defparam (6, an unsized decimal
   actual's 64; vt53 `4'd6`, size 4).
3. form (wm02, wm08, vd13): under the walk of § dpDepPreDefparamValue487 /
   § defparamIsOverride806 the dependent takes the defparam's value but
   keeps the form slang's type gives it (slang types an untyped parameter
   with a defparam by its DEFAULT, 4'd15: B INT, shared by ModuleEmit's
   reuse gate); golden's B is Surelog's reduceExpr over A's override Value
   (an unsized decimal: UINT size 64), `A + 1` UINT size 64.

vm05 is not a target: golden values `B = A + 1` from the unmasked 20 while
A is `logic [3:0]` (A's own constant is UINT:4), and the override control
O/vm05 does the same; IEEE 1800-2017 6.20.2 converts a typed parameter's
value to its type and 23.10 applies the override before the dependent is
evaluated, so B is 5 by the standard (the value ours writes).

## The rule (golden, on minimal pairs)

Surelog v2.3 reads `defparam u.A = v` on an instance as the instance
override `#(.A(v))` for the dependents, when the defparam is applied that
way: the instantiation does not override A itself (Surelog's
`overridenParams` skip: G g21, g34, N n09 keep the actual's reading), the
instance is not a top module (§ defparamIsOverride806's `instantiated806`),
the defparam is written in the definition of an ancestor (a parent, a
grandparent through `x.u.A`, the top by `top.u.A`, through generate-if and
generate-for blocks: G g22, g27, g35, g36, g42, N n10, n13, n15, n19; a
sibling's `defparam top.u.A` is not applied, G g20, g25, g32, N n08), and
one defparam of the name (two: golden takes the last, G g26, g33, g37, N
n11; the laws abstain with § dpTwiceAbstains806v). The operators: `+`
(UINT when every operand is UINT), `~` (operand size from the value), `-`,
`*`, `<<`, `|`, `?:` (G g02 to g06: the base already writes golden's). The
value forms: an unsized decimal, a sized decimal or hex, a negated decimal,
`2 + 4`, a name of the writing scope's parameter; an unsized BASED value
(`'d6`, `'h6`) is not read as the override (G g38, g40, N n06, n18: golden
writes A's constant as an INT and its dependents another way: abstained).
The control: without a defparam the instance override's golden is the
same (cases/O): the rule is the override's, and the base's override path
already writes it.

## Laws (src/ParamEmit.cpp, all in the elaborated instance walk of § dpDepPreDefparamValue487; `R11U815_OFF=1` drops the pass)

Shared predicate `dpAct815`: the defparam's written value when the
defparam is applied as above (no instantiation actual, instantiated806,
§ dpWriterAbove806v, not § dpTwiceAbstains806v, not an unsized based
literal), else nullptr.

1. § dpLeafSizeReadsDefparam815 (R11U815_SIZELEAF_OFF). In
   § unboundedAddSize489's `sized489`, a leaf parameter whose dpAct815
   value is an unsized decimal, a negated one or a sum of two is not a
   sized leaf: the size law does not resize the sum to slang's width (4),
   it keeps 64 as under the override (ds02, wm09, wm10; G g35, g36). A
   sized value keeps the base's reading (G g31, golden 4; and the bare
   copies of 806 under `8'd6`, r11u806 D d10_sized_bare, v11u806 D e11,
   e28, e29, E f04, v11u499 VA va12_defparam, which an earlier build broke
   by reading the defparam's size as slang's width); a name abstains (G
   g46: golden the name's size 32).
2. § dpBitNegReadsDefparam815 (R11U815_BITNEG_OFF). In § dpDepBitNegUint489,
   the operand's source is the dpAct815 value, read as an instantiation
   actual (`isAct`): an unsized decimal 64, a sized literal its width
   (vt53, N n02, n17 `4'h6`), a negative decimal (N n12: golden UINT:1 at
   64), a typed A (int, logic [5:0]: N n04, n05, 64 as an unsized
   actual), a bare name through § bitNegBareNameActual491 (N n14) when the
   defparam is written in the instantiating scope's definition (one
   written above it abstains: N n16).
3. § dpAddUintForm815 (R11U815_ADDFORM_OFF). In the walk, after the value
   of a dependent is computed: UHDM's ExprEval vpiAddOp
   (templates/ExprEval.cpp:5025) is an unsigned operation when no operand is
   an INT, DEC, STRING or REAL constant, sized by the larger operand. The
   defparam'd parameter is a UINT operand when its dpAct815 value is an
   unsized decimal (64), a sized decimal or hex (its width), `2 + 4` (64)
   or a name of an untyped parameter of the writing scope initialised by
   an unsized decimal (32); an unsized decimal literal is a UINT of 64; a
   dependent the law made UINT is a UINT of 64 (G g15 chain). An untyped
   dependent whose initializer is a `+` tree of such leaves with one of
   size 64, written by the base as an INT with a non-negative value,
   becomes UINT of size 64; ModuleEmit's reuse gate then declines it and
   the reading cont_assign takes a UINT clone at its own width
   (§ caFoldValueFollowsPa487), as golden (wm02, wm08, vd13; G g08, g09,
   g13, g15 to g18, g22, g27, g42; toward golden in g14, g28, g29, g39,
   where A's own constant is another cause). `A + 4'd1` (an INT operand,
   G g10), `A - 1` (G g02) and `-2` (G g19) keep the base's INT.

The older laws are not edited. Where v2.3 contradicts one of their
clauses, the new law decides first under its switch:
- § dpDepBitNegUint489's "a defparam on A is applied after the dependents
  are valued (nb05, nb06)": the pair dd31 (defparam, now ~6 at 64) against
  O/dd31 (`#(.A(6))`, the same golden).
- § unboundedAddSize489's "or the pre-defparam 4'd15" leaf: wm10 against
  O/wm10.
- § dpDepPreDefparamValue487's "the constant takes the new digits in its
  own form": wm02 against O/wm02.

Clauses and cases: `CLAUSES`.

## Grid (both modes)

87 cells: the 12 targets, 10 override controls (cases/O), 47 G cells
(G g02 to g48: sums, sizes, operators, forms, places), 18 N cells (N n02 to
n19, `~A`). Every exit status 0 in both binaries and both modes; uhdm-dump
and both comparators exit normally; no `ERR:` / `SNT:` in any Surelog log,
no error in ours.

| | cells | STRICT_EQUAL on the base (both modes) | STRICT_EQUAL on the law (both modes) |
|---|---|---|---|
| targets | 12 | 0 | 11 (vm05 stays: LRM, below) |
| O controls | 10 | 9 | 9 (O/vm05 stays) |
| G | 47 | 14 | 26 |
| N | 18 | 1 | 13 |

35 cells convert (11 targets, 12 G, 12 N); no STRICT_EQUAL cell of the base
leaves it. G g14, g28, g29, g39, g44, g45, g47 move toward golden and stay
open (A's own constant, or the bare copy of g44: residues below). The 48
cells STRICT_EQUAL on the law (26 G, 13 N, 9 O) are the cases of
tests/probe/r11u815repro; the 27 others stay under
tools/probe/r11u815repro/cases.

Switches: `R11U815_OFF=1` gives the base's bytes on all 87 cells in both
modes. Each switch alone turns back exactly its own cells:
SIZELEAF ds02 wm09 wm10 G g35 g36 g44 g45 g47; BITNEG vt53 dd31 nb05 vn13
vn25 N n02 to n05 n07 n10 n12 to n15 n17 n19; ADDFORM wm02 wm08 vd13 G
g08 g09 g13 to g18 g22 g27 to g29 g39 g42.

Object keys (idlist23: type, name, line:col, parent), every cell, both
modes: no key above both golden's and the base's count (0 cells).

## Held-out neighbours

Every probe case under tests/probe and tools/probe whose source holds a
`defparam` (450 outside this pass; the laws read only a defparam entry of
slang's hierarchy override node, so a case without one is byte-identical),
both modes, base against the law: 11 move, all CMP_FAIL to STRICT_EQUAL,
exactly the 11 targets; every other cell byte-identical (two cells slang
rejects, v11u212 D/d04, v11u562 REJ/a13_defparam, write no database in
either binary). No new object key in any of them. This set holds every case
of passes 485, 487, 489, 491, 806, 807 and 808 with a defparam.

## Residues (tools/probe/r11u815repro/cases)

| Case | first difference (golden / ours) | cause |
|---|---|---|
| O/vm05 (and the target v11u487 VM/vm05) | B UINT:21 / UINT:5 | Surelog bug by IEEE 1800-2017 6.20.2 (below) |
| G g07, g44 | bare `B = A` of a sized default: UINT:6 64 under the param_assign plus a clone / INT shared (g07); UINT / INT (g44) | § defparamIsOverride806's bare-copy site |
| G g14 | A's own constant (`4'sd5` default): size 64 without typespec / 4 with an int typespec | A's own constant under a defparam |
| G g19, g45 | A's own constant `-2`: size 64 / 4 | the same |
| G g28, g46 | A's own constant from `P`: UINT size 32 / INT size 4; g46 B INT:7 size 32 (law abstains) | the same |
| G g29, g47 | A's own constant `2 + 4`: UINT 64 / INT 4 | the same |
| G g39, g41 | A's own constant `4'h6`: UINT / HEX form | the same |
| G g38, g40, N n06, n18 | unsized based value: A INT:6, B INT:7 size 4 (g40), `~A` UINT:0 at 64 (n06, n18) | another road in golden, abstained |
| G g20, g25, g32, N n08 | a sibling's defparam: golden ignores it, ours applies it to A | slang applies it; A's own value |
| G g26, g33, g37, N n11 | two defparams: golden the last, slang the first | abstained (806v) |
| G g43 | bare `B = A` under `8'd6` with a reader | 806's bare-copy site |
| G g48 | `A = 8'd15` with `defparam u.A = 4'd6`, `A + 4'd1`: size 4 / 8 | a sized value of another width (law abstains) |
| N n16 | a name value in a defparam written above the instantiating scope | abstained |

## Surelog bug (LRM-decidable; not a target)

    module m #(parameter logic [3:0] A = 4) (output logic [7:0] o);
      localparam B = A + 1; assign o = B; endmodule
    module top; logic [7:0] o; m u(o); defparam u.A = 20; endmodule

Surelog v2.3 writes A's elaborated constant UINT:4 (20 converted to
`logic [3:0]`) and B UINT:21 (with the cont_assign's clone 21): B is
evaluated from the unconverted 20. IEEE 1800-2017 6.20.2: a value parameter
with a type specification takes values of that type (the override is
converted to it), and 23.10 / 23.10.1: the override replaces the default
before the dependents are evaluated; so B = 4 + 1 = 5. The same with
`m #(.A(20)) u(o)` (O/vm05).

## Predicted movers (written before the gate)

- probe: the 11 targets convert (r11u487 DD/dd31; r11u489 DS/ds02, NB/nb05,
  WM/wm02, wm08, wm09, wm10; v11u489 VD/vd13, VN/vn13, vn25; v11u491
  VT/vt53); the 48 new cases of this pass read equal (only-fresh); no
  regression; v11u487 VM/vm05 stays open.
- surelog, uhdm2rtlil, sv-tests: no row converts and none regresses; a
  content move is possible only in a row with a defparam on an instance
  parameter (no instantiation actual) read by `+`, `~` or a sized sum.

