# Pass 887, verifier: the size of a reduced constant

Direction everywhere: LHS, `-`, `<`, golden = Surelog v2.3; RHS, `+`, `>` = ours.

Base: the pushed head 135b6976ab (every pass up to 884, pass 883 included).
The implementer's patch was moved onto it by the master (`git apply -3`, no
conflict marker). Base binary: the build of exactly the base's sources.
Cells: the campaign's cell runner, both views (d: default, e: `--elabuhdm`),
the harness's accept options on our binary. Object keys: idlist23 (keys
whose count in the patched database is above both golden's and the base's).

No independent second verifier ran: this is the one verification of the pass.

## Verdict

- § defparamBoundActualSize887: ACCEPT-WITH-FIX. The rule is right where it
  fires and narrower than golden: golden's bound is the defparam VALUE reduced
  on its own at its own size, not only for unsized decimal literals. Extended
  by § dpBoundValueOwnSize887v (sized literals, their sums, a value check) and
  § dpWinsOverInstOverride887v (a defparam beside a `#()` override).
- § condPatElemOwnSize887: ACCEPT-WITH-FIX. Two breaks, fixed:
  § patElemOwnTypeWidth887v (an element with a type of its own: the law wrote
  the element type's width, 8, 16 or 64, where golden keeps 32) and
  § patElemPatternAbstains887v (a packed-level pattern element: a size on a
  constant golden does not write).

## The merge (item e)

The implementer's 55 cells (H, P, K, both views) on the moved binary against
the implementer's own final binary: byte-identical, 110 of 110. Pass 883's
pattern-level law does not meet the implementer's cells; it meets the law at a
packed-level element (cells B2 below, the break fixed by
§ patElemPatternAbstains887v).

Reproduced: every verdict of the implementer's grids H and P in both views
(one wording slip: P p13 reads STRICT_NOTEQUAL endcol in the e view, CMP_FAIL
in the d view; the README says both views read the same).

## Item (a): is a rule written twice, is each law at the root

### `isOverriddenParam` and the defparam

`isOverriddenParam` (src/EmitHelpers.h) compares the bound initializer's span
with the declaration's default: a `#()` actual has another span, a defparam
does not (slang keeps the default initializer and sets the value). It has 100
callers (ParamEmit 46, TypeEmit 14, ExprEmit 14, ModuleEmit 25, TaskFuncEmit
1). Three places already ask the defparam separately (`hopSetByDefparam755v`,
`dpSetter538` with its laws, boundFoldAsksCaFold871's leaf test (pass 871)).

Grid A (tools of the verifier's scratch; 473 cells, both views: 11 positions x
7 roads x 7 values; child `parameter s = 4; parameter l = 1;`):

| how many (position, value) cells | golden `#()` named = `#()` ordered | golden `#()` = defparam |
|---|---|---|
| 77 | 77 of 77 | 49 of 77 (28 differ) |

The 28 cells where golden's constant differs by road are at the bare packed
bound (5 values), `[l+3:0]` (3), the unpacked dimension `[l:3]` (5), the port
actual `.x(l)` (5), the case item (5) and the localparam `k = l` (5); at the
bit select, the part select, the continuous assignment, the child's override
and the generate condition the two roads give the same constant. At the bare
bound, golden by road:

| value | `#()` | defparam |
|---|---|---|
| `0` | UINT 64 | UINT 64 |
| `1 - 1` | INT 64 | UINT 64 |
| `32'd0` | INT 32 | UINT 32 |
| `4'd0` | INT 4 | UINT 4 |
| `'d0` | INT -1 | INT (no size) |
| `'0` | BIN `'b0` -1 | SCAL ct 17 (no size) |
| `Q` (top `Q = 0`) | UINT 32 | UINT 32 |

Golden does NOT treat a defparam like a `#()` override, so making
`isOverriddenParam` see the defparam would send 100 callers down the `#()`
road, wrong in 28 of 77 cells at the first positions measured: it is not the
smallest correct change. The law is a clause of the defparam road.

Is `defparamActualSize887` a second computation of a size pass 881's defparam
laws gave the parameter's own constant? No: the elaborated param_assign of `l`
holds the value at the FORMAL's width (UINT:0 size 32 for `0`, `1 - 1`, `4'd0`,
`32'd0`; INT 32 for `'d0`; SCAL 32 for `'0`), while the bound holds the
value's OWN size (64, 64, 4, 32; no size; no size). Same kind as the
param_assign's constant, another size: the law cannot copy it.

Golden's rule on the defparam road in one sentence: a read of the parameter
at a range bound (packed or unpacked) is the defparam expression reduced on
its own, without the formal's type: an unsized decimal literal 64, a sized
literal its width (any base, signed or not), a sum / difference / product its
operands' widest, UINT, with no typespec; `1'b0` / `1'b1` SCAL at 1, an
unsized based literal INT without a size, unary minus and `$clog2` INT at 64,
a shift 65, a reference the referenced constant's 32.

Grid H2 (240 cells: formal untyped, `int`, `[7:0]`, `integer`, `int unsigned`,
a reference default x 20 value forms x right / left / unpacked / port bound)
and H3 (96 cells: 24 sized forms x untyped / `int` / `[7:0]` formal):

| grid | base right | implementer right | verified right | right before, wrong after |
|---|---|---|---|---|
| H2 | 14 | 59 | 128 | 0 |
| H3 | 3 | 3 | 78 | 0 |
| A, bare bound column (43 cells) | 14 | 20 | 25 | 0 |

The gaps left (named abstentions, CLAUSES): `1'b0`/`1'b1`, unsized based
literals, a width above 64, unary minus, `$clog2`, shifts, references, and the
unpacked dimension (another builder: golden the same own size there, the
base's 32 kept: cases H h_fu_unp_*, A a_unp_r3dp_v0).

### § condPatElemOwnSize887: one statement or two

Grid P (741 cells: 9 initializers x 13 element forms x 5 element types with
the reader `X = A[2]`, and 6 other readers x 2 initializers x 13 elements) and
grid P2 (112 cells: 14 elements with a type of their own x 4 element types x
direct / conditional).

Golden's rule in one sentence: `X = A[i]` copies the constant Surelog stored
for the selected element: a pattern assigned to the array directly is stored
resized to the element type, except an element whose own type is `int` or a
user function's return type, which is stored at that type with its typespec; a
pattern chosen by a conditional (at any depth, then or else arm) is stored as
reduced, unresized.

Cells that break a reader that copies the wrong one: P i1pat_rlp_e03Y_tl8
(golden 8: the own-size reader writes 32) against P i2cond_rlp_e01lit_tl8
(golden 64: the resized reader writes 8); P2 d_tl8_yi (golden 32 with a
typespec: the resized reader writes 8) against d_tl8_yg (golden 8).

The law fires on the pattern itself and through conditionals (i1 to i4);
`'{default: v}`, `'{3{v}}`, a keyed pattern, another array parameter and a
conditional of two array parameters are not its arm (the base's bytes; golden
there mostly keeps `A[2]` as a bit select).

| grid | cells moved (e view) | X's size golden's after | a size neither golden's nor the base's | right before, wrong after |
|---|---|---|---|---|
| P (implementer) | 132 | 128 | 4 (i1pat rlp e05Yi and e11call under `logic [7:0]` and the typedef) | 0 |
| P2 (implementer) | 70 | 59 | 11 (d: calls and `Yi` under `int`, `logic [7:0]`, `shortint`) | 0 |
| P (verified) | 150 | 150 (94 strictly equal at X; the others keep a typespec or kind residue) | 0 | 0 |
| P2 (verified) | 83 | 83 (the typespec golden adds left) | 0 | 0 |

Breaks found and fixed:
- an element with a type of its own without a conditional (`Yi` an `int`
  parameter, `f(Y)` a function): the law wrote the element type's width (8
  under `logic [7:0]`, 16 under a typedef, 64 under `longint`), golden 32 with
  a typespec, the base 64: § patElemOwnTypeWidth887v writes the own type's
  width (a call's return width under a conditional too).
- a packed-level element (`logic [1:0][3:0] A [1:0] = '{'{..}, '{..}}`): the
  law wrote size 8 on an elaborated constant of `X` golden does not write:
  § patElemPatternAbstains887v leaves it to the base.

### The six slices (grid S, 60 cells: ten expressions at each site's position)

Sites: `boundReduceEnc33` (a range bound that is the expression: `[E:0]`),
`redW9` (`X = A[2]`, the pattern direct), `ovActualStoredWidth82` (a bare
bound over `#(.l(E))`), `litBoundOwnPar9` (a bare bound over `parameter l =
E`, not overridden), `own887` (`X = A[2]`, the pattern through a
conditional), `defparamActualSize887` (a bare bound over `defparam u.l = E`).
`Y = 4`, `W = 2` untyped. Cell: golden kind+size (t: with a typespec) / base
/ verified (`=`: as golden), elaborated view:

| expr | bre33 `[E:0]` | redW9 direct | ov82 `#()` | lit9 default | own887 cond | dp887 defparam |
|---|---|---|---|---|---|---|
| `1` | U64/=/= | U32/=/= | U64/=/= | U32/=/= | U64/U32/= | U64/U32/= |
| `8'd1` | D8/=/= | I32/U32/U32 | I8/U64/U64 | I8/=/= | I8/U32/U32 | U8/U32/= |
| `Y` | U32/=/= | U32/U64/= | U32/=/= | U32/=/= | U32/U64/= | U32/=/= |
| `Y + 1` | U64/=/= | U32/U64/= | U64/=/= | U64/=/= | U64/=/= | U64/U32/U32 |
| `Y + W` | U32/=/= | U32/U64/= | U32/U64/U64 | U32/U64/U64 | U32/U64/= | U32/=/= |
| `-Y` | I32/U64/U64 | I32/I64/= | I32/U64/U64 | I32/I64/I64 | I32/I64/I64 | I32/U32/U32 |
| `Y << 2` | U34/=/= | U32/U64/= | U34/U64/U64 | U34/=/= | U34/U64/U64 | U34/U32/U32 |
| `Y == 3` | B1/U64/U64 | B32/U64/U32 | B1/U64/U64 | B1/=/= | B1/U64/U64 | U32/=/= |
| `$clog2(Y)` | U64/=/= | U32/U64/= | U64/=/= | U64/=/= | U64/=/= | I64/U32/U32 |
| `f(Y)` | U64t/U64/U64 | U32t/U64/U32 | U64/=/= | U64/=/= | U32t/U64/U32 | U32t(value 1!)/U32/U32 |

(the `8'd1` and `f(Y)` dp887 cells: verified with § dpBoundValueOwnSize887v
and § patElemOwnTypeWidth887v.)

Golden's own reduced size is one rule at every site but the direct pattern
(which resizes): literal 64, untyped parameter 32, a sum its operands' widest
(`Y + W` 32, `Y + 1` 64), unary minus INT 32, a shift 32 + the amount,
`==` BIN 1, `$clog2` 64. Where two sites answer the same cell differently and
golden agrees with one:
- `Y + W`: `boundReduceEnc33` and `own887` answer 32 (golden), `ov82` and
  `lit9` answer 64.
- `Y << 2`: `boundReduceEnc33` and `lit9` answer 34 (golden), `ov82`,
  `own887` 64, `dp887` abstains (32).
- `Y + 1` at the defparam: `boundReduceEnc33`, `lit9`, `own887` 64 (golden),
  `dp887` abstains (the reference leaf).
- `-Y`: no site answers INT 32 (golden at all six).
- `Y == 3`: only `lit9` answers B1.
The cheapest merge first: `ovActualStoredWidth82` and `defparamActualSize887`
onto the size walk of `boundReduceEnc33` (`dimRedSzP33`): all three size a
bound, `dimRedSzP33` already answers `Y + W` and `Y << 2` as golden, and the
two others would pass the actual's / the defparam's expression to it in the
setter's scope.

## Item (b): what the pass did not do (the 20 rows left, default mode)

Traces of passes 9, 33, 82, 582, 584, 871, 879, 887 on the verified binary
over 13 of the rows (our binary only, the rows' own command lines; each
database STRICT_EQUAL to the control's where checked): no line of 582, 584 or
887 on any row; 879 only `readerAdjustSize879` on unrelated parameters
(FIFO18E2, RAMB18E2). Minimal cells under tools/probe/v11u887repro/cases/B.

| row | position | site that writes it today | asks | refusing clause / mechanism | minimal pair |
|---|---|---|---|---|---|
| scope2b | 30:15 `assign q = 1` (q implicit) | ModuleEmit continuous assignment | - | golden writes a second cont_assign under the instance; the implicit-net shape alone is equal (B s1a, s1b) | not reproduced |
| t_param_func | 17:12 bound `[p:0]`, p = a function over a concatenation | TypeEmit packed-range builder (`litBoundOwnPar9`: not a literal) | - | a constant function's result; the plain `f(9)` is equal (B s2a) | not reproduced |
| t_param_package | 22:17 `[params::P : 0]` | TypeEmit packed-range builder, scoped name | - | no arm for a scoped package name (size, ts, end column) | implementer's K k01 to k06 |
| t_inst_dff | 116:22 `RESET = {WIDTH{1'b0}}` | ParamEmit param_assign | - | a replication of an unsized-width parameter: golden BIN `'b0` -1; a sized `4'b0` also differs (B s4a, s4b) | s4a / s4b both open |
| ConcatOrder | 3:52 package `lg = ((N)==1) ? 1 : $clog2((N))` | ParamEmit param_assign of a package localparam | - | the package parameter's `?:` with `$clog2`: 32; the same in a module is equal | B s5a / s5b |
| BlackParrotStructParam | 42:29 `[max_cfgs:0]` unpacked dim of a parameter | TypeEmit `buildUnpackedRanges` | - | a package parameter (imported) at an unpacked dimension: golden a ref_typespec on the bound | B s6a / s6b |
| FIFO18E2, FIFO36E2 | 1483:23 `assign unr_ratio = (a>=b) ? a/b - 1 : 0` | ModuleEmit cont-assign fold of pass 27 | caFoldEnc27 | `rt27.kind != ConditionalOp` and `!caLhsBindVariableFinds25(lhs)`: the fold is only for an unbound generate-scope target; golden's unlocated constant comes from the instance's parameters (the module-level shape with localparams is equal: B o1a) | not reproduced |
| RAMB18E2, RAMB36E2 | 2534:21 `assign m = {D{1'b1}} >> (a-b)` | the same | caFoldEnc27 | `!caLhsBindVariableFinds25`: module-body target (B o2a equal) | not reproduced |
| URAM288_BASE, URAM288 | 821:40 `localparam [w-1:0] U = {w{1'bx}}` | ParamEmit param_assign | tryEval (x value) | the reduced value has x bits: every fold refuses an unknown value; golden BIN of 72 x | B o8a / o8b |
| t_clk_concat3 | 42:17 index `i_clks[-12]` of a port actual | ExprEmit element-select index | - | no fold of a unary minus at an index; the minimal shape reads equal by uhdm-cmp (endcol only, B o3a) | not reproduced |
| t_func_return | 7:16 `typedef logic [7-1:0]` in `$unit` | TypeEmit packed-range builder | boundReduceEnc33 not reached | not isolated: the minimal `$unit` typedef `[7-1:0]` reads equal (B o4a, o4b) | not reproduced |
| pr810 | 12:32 `parameter t = (A > B) ? A : B` of reals | ParamEmit elabRealExprParamValue584 (pass 584) | surelogArm584 | `ConditionalOp` is not an arm of `surelogArm584` (default: 0) | B o7a |
| Yosys, YosysTestSuite sat/sizebits | 16:28 `$size(y, (1+1))` | ExprEmit system-call argument | - | no fold of a constant argument of `$size` | B o5a |
| t_tri_unconn | 30:37 `.expval(~cyc[0])`, cyc an `integer` variable with `= 0` | ExprEmit port actual | - | golden folds a VARIABLE's initializer (a Surelog bug, below) | B o6a / o6b |
| t_tri_pull01 | 30:40 `.oe(cyc[1:0]==2'b00)` | the same | - | the same Surelog bug | B o6a / o6b |
| issue_50_bram_initialization | 467:32 `n == 1 ? 1 : log2(n)` | ParamEmit param_assign | surelogArm584 (integer) | a user function call under `?:`: no arm evaluates it | B o9a |

## Item (c): the abstentions and the values

h04, h09 to h12 on the verified binary: the base's bytes (both views), golden
INT 32, BIN `1'b0` 1, SCAL ct 17 1, INT without a size, INT -1. Golden's
wrong values met on the defparam road (none is written by a law of the pass):
- `defparam u.l = 4'd15 + 4'd1` with an untyped `l`: golden 16 at size 4,
  IEEE 1800-2017 11.6.1 gives 0 (the value's 4-bit width); the law's value
  check abstains there (slang 0), it fires for an `int` formal where slang's
  value is 16 as golden's (H3 fu_pr_b24 against fint_pr_b24).
- `defparam u.l = f(Y)` (a constant function): golden keeps the default 1
  with a typespec; slang and the base 5 (S s6dp887_x10).
- `defparam u.l = Q` inside a generate block: golden the default 1 (A
  p01bare_r4dpgen_vref); the base 0.
- `defparam u.l = 1 - 1` read by `localparam k = l`: the BASE writes the
  default 1 as k's value where golden and slang give 0 (A p11lp_r3dp_vsub),
  and with a `#(.l(1))` beside the defparam the base writes the `#()` value at
  a case item (A p10case_r6dpov_vsub): base residues, not this pass's.
Definition view: the definition section of every moved cell is
byte-identical to the base's (d view, 468 cells).

## Fixes (switches; with every switch of the pass set the base's bytes, with only these set the implementer's)

| law | switch | site | pair |
|---|---|---|---|
| § dpBoundValueOwnSize887v | R11V887_DPSIZED_OFF | `defparamActualSize887` (src/ParamEmit.cpp) | H h_fu_ad4 / h_fu_a0 |
| § dpWinsOverInstOverride887v | R11V887_DPOVER_OFF | the bound arm's condition (src/TypeEmit.cpp) | A a_r6dpov_v32d / a_r1named_v32d |
| § patElemOwnTypeWidth887v | R11V887_OWNTYPE_OFF | the element arm beside `own887` (src/ParamEmit.cpp) | P2 p2_d_tl8_yi / p2_d_tl8_yg |
| § patElemPatternAbstains887v | R11V887_PATLEVEL_OFF | the same | B2 k1_packed_direct (abstention) |

## Surelog bugs confirmed (records, not filed)

- A variable's initializer folded as a constant: `integer cyc = 0; c
  u(.e(~cyc[0]));` golden's port actual is the constant UINT:1 size 1, without
  the initializer the operation (B o6a / o6b). IEEE 1800-2017 11.2.1: a
  variable is not a constant expression.
- A defparam value with a constant function call: golden keeps the default
  (S s6dp887_x10). IEEE 1800-2017 23.10.1: the defparam's value replaces it.
- A sized defparam sum that overflows: golden 16 at size 4 (above).

## Cells

Under tests/probe/v11u887repro/cases (29, all STRICT_EQUAL on the verified
binary in both views, none equal on the base): H (the sized forms), A (the
defparam beside a `#()`, from a generate block, two levels up). Under
tools/probe/v11u887repro/cases: the residues (H, A), P2, B2, the six-slice
grid S and the minimal cells of item (b) (B).

## Object keys, exit status

No key above golden's and the base's in any moved cell of the verifier's
grids (468 cells in each view); exit status 0 on every cell but three `4'hx` bounds that
slang rejects on both binaries (exit 3).

## Prediction of the gate (written before it runs; verified binary, `probe surelog uhdm2rtlil svtests`)

- probe: regressions=0; fresh cases 58 (the implementer's 29 and the
  verifier's 29), all EQUAL; no committed case moves (the neighbour byte run
  moved no tests/probe case outside the pass). Evidence census: the four
  listed deaths inside slang, none new.
- surelog: regressions=0; conversions: the implementer's 8 lines
  (PatAssignOp and YosysTests simple/hierarchy, hierarchy_error,
  hierarchy_huge top.v, both modes). Possible further movers by content only
  (not predicted to convert): rows with a sized defparam value read as a bare
  bound, rows with `X = A[i]` over a call or an `int` parameter element.
- uhdm2rtlil: regressions=0, conversions=0.
- svtests: regressions=0, conversions=0.

## Item (d): the neighbours (base against the verified binary, byte for byte, both views)

The probe directories (tests/probe and tools/probe, implementer and
verifier) of passes 9, 19, 24, 33, 48, 49, 82, 109, 113, 144, 181, 188, 276,
402, 449, 520, 538, 578, 582, 584, 592, 643, 738, 751, 755, 779, 837, 842,
843, 859, 863, 865, 867, 871, 875, 879, 881, 883 and 887: 6269 sources x 2
views. No exit status moves, no death. Outside this pass's own cases six
sources move, the implementer's six, all in tools/probe, each toward golden
(uhdm-dump lines outside golden, base / verified; no key above golden's and
the base's):

| cell | d view | e view | verdict after |
|---|---|---|---|
| r11u863repro O d1_bin_o3_defp_dec | 54 / 50 | 54 / 50 | CMP_FAIL |
| r11u871repro K x14_elem | 25 / 23 | 8 / 6 | CMP_FAIL |
| r11u871repro M m03_patop | 25 / 23 | 8 / 6 | CMP_FAIL |
| r11u871repro M m06_hier | 8 / 4 | 8 / 4 | STRICT_EQUAL |
| v11u843repro F h01, h03 | 12 / 4 | 12 / 4 | STRICT_EQUAL |

No tests/probe case of another pass moves. (The other raw differences are
sources slang rejects: no database on either binary.)

## Switch-off identity (1801 cells: the implementer's 55, the verifier's grids A, H2, H3, S, P, P2, B, B2; both views)

- `R11U887_OFF=1`, and both implementer switches set: the base's bytes, 1801 of 1801.
- `R11V887_OFF=1`, and the four verifier switches set: the implementer's
  (the moved binary's) bytes, 1801 of 1801.
- The three cells that slang rejects (`4'hx` bounds) write no database on any binary.

## Late attacks (cells G, both views, verified binary)

- G g1 (defparam into `g[1]` of a generate-for), g2 (into an if-generate
  block, `8'd1 + 4'd1`), g3 (a bound inside the child's own generate-for,
  `16'h0002`, a second instance at its default): STRICT_EQUAL, the base
  CMP_FAIL.
- G g4 (a direct pattern with `fb(i)` and an `int` localparam inside a
  generate-for): the base's bytes; not equal on either binary (not
  taken further: a residue outside the pass's arm).

## The gate (verified binary, `probe surelog uhdm2rtlil svtests`): exit 0, as predicted

- probe: regressions=0 conversions=0 only-fresh=58; evidence cells deaths=4
  (the four known, inside slang).
- surelog: regressions=0 conversions=8 (PatAssignOp, YosysTests
  simple/hierarchy, hierarchy_error, hierarchy_huge top.v; default and
  testflags), the implementer's 8.
- uhdm2rtlil: regressions=0 conversions=0. svtests: regressions=0
  conversions=0.

## Content scan (our databases against the control sweep of the base)

77983 pairs with other bytes; content moved in 66: the 8 conversions above
(NOT_EQUAL against the control, EQUAL against golden) and the 58 fresh
probe cases (ONLY_SWEEP). No open row's content moved; the two
RAW_STRICT_EQUAL pairs (a probe case of pass 123, sv-tests tnoc) are
equal by the raw walk; their verdicts against golden did not move.

## Landing check (master, land-change 1a)

The verified patch was applied on the head that holds pass 885 (the
verifier's base did not hold it). The two passes change different
sources, so nothing merged: src/ParamEmit.cpp and src/TypeEmit.cpp
are the verifier's byte for byte. The base binary of this check is
the landing build of pass 885, both views, the collection on.

Held-out cells of the master (`landing/z01` to `z04`), written before
the patch was read:

| Cell | What it holds | Before | After |
|---|---|---|---|
| z01 | parameters whose values are operations, and range bounds that read them | not equal (fields, the same object keys) | the same bytes, both views |
| z02 | overridden parameters of child instances read in range bounds and in port actuals | STRICT_EQUAL | the same bytes, both views |
| z03 | values from an array parameter, a struct parameter, a package parameter and a constant function | not equal | the same bytes, both views |
| z04 | constant expressions on the right side of continuous assignments and in selects | STRICT_EQUAL | the same bytes, both views |

The pass acts on a defparam and on an element read of an array
parameter whose pattern stands under a conditional: none of the four
cells holds either, and none moves. No cell holds a key that neither
golden nor the base has.

Deaths: the patched binary was run on every source of the pass's four
directories (215 sources) in both views: every run exits 0.

Held cells (the landing cells of the earlier passes, pass 885's
included: 364 and 362 a view): every one writes the same bytes before
and after in each view. Two cells of the elaborated view,
`v11u771repro/landing/z02` and `v11u793repro/landing/z03`, were
compared by hand (the same bytes): Surelog did not give a golden for
them in this run. `v11u844repro/landing/z04` has no database on
either binary.

Own cells (211 a view): the 58 gated cases (29 of the implementer, 29
of the verifier) are STRICT_EQUAL after in both views (15 before). Of
the 153 evidence cells 46 are equal in the default view and 47 in the
elaborated view (38 and 39 before); the others are the residues the
two READMEs name. By reached object keys no cell view is further from
golden than before, six are nearer, and none holds a key that neither
golden nor the base has.

### The landing gate

The landing binary, all five stages, exit 0, one gate with pass 885:

    probe       regressions=0 conversions=0 changes=0 only-fresh=244 only-committed=0
    evidence    runs=151109 deaths=4 (the four listed, inside slang)
    surelog     regressions=0 conversions=15 changes=0 only-fresh=0 only-committed=0
    uhdm2rtlil  regressions=0 conversions=0 changes=0 only-fresh=0 only-committed=0
    downstream  regressions=0
    svtests     regressions=0 conversions=0 changes=0

This pass's rows are the ones the verifier's gate read: PatAssignOp
and YosysTests simple/hierarchy/top.v, simple/hierarchy_error/top.v
and simple/hierarchy_huge/top.v in both modes, and the 58 fresh
probe cases (29 of the implementer, 29 of the verifier), all EQUAL.
Content scan against the control sweep of the head: the 268 moved
databases are the 66 the verifier's scan names and the 202 of pass
885's verifier, and none else.
