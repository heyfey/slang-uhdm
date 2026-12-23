# r11u642: a struct parameter's member as a cast width folds in the elaborated pattern, and a 64-bit pattern-member cast keeps its bits

Implementer pass on base 972721929 (Surelog and UHDM v1.96, uhdm2rtlil
v0.71.4). Two laws, both of the same ground: a size cast inside the
assignment pattern of a struct-typed parameter, where the exporter still
wrote what Surelog v1.87 wrote and v1.88 onwards no longer writes.

Direction everywhere: LHS, `-`, golden = Surelog; RHS, `+` = ours.

## 1. The targets by cause

Every target row read golden against ours (uhdm-dump with ids and paths
stripped, uhdm-cmp's first difference, the strict comparator). Both modes
read alike in every row.

| test (stage) | first difference | where | cause | taken |
|---|---|---|---|---|
| StructParamFieldRange (s), cva6_struct_param_field (u) | golden `constant UINT:1` size 64, ours op67 over a void_typespec | the elaborated `param_assign I` (`'{x: Cfg.XLEN'(1), ...}`) | r11u109's spVoidCastValue109 (v1.87: the dotted cast keeps a void type); since v1.88 the dotted size cast folds; then r11u435's UB mask turns the 64-bit fold into UINT:0 | **yes**: § spDottedCastFolds642 + § patCastWideKeepsBits642, 4 rows convert |
| StructParamPatternInitCast (s) | golden op67 over logic_typespec [63:0] (operand UINT:1), ours a constant (size 1000000) | `INT`'s elaborated pattern, `Cfg` valued by `build_config(Base)` | a FUNCTION-valued struct parameter: golden keeps the cast operation (r11u109 case C models another shape) | no: the abstention of § spDottedCastFolds642 (cells a02, a14). It does not need pass 639's `T'{...}` rule. |
| StructPatternCompare (s, new), struct_param_compare_genif (u, new) | ours has `constant 1` under `param_assign` of the package that golden lacks; the package's elaborated listing of `SeedInfoPageSel` / `IsolatedPageSel` folds `{SeedBank, 3'd1}` to `BIN:0001` and binds `SeedInfoSel` to its param_assign's constant | package listing | v1.96 #4392 / UHDM #1244 (reduceCompOp compares packed struct patterns by value): the generate-if compare writes the reduced members back into the package's patterns | no: a long tail (10k dump lines), a write-back rule of its own |
| StructPatternParamBitSelect (s), reordered_pattern_param_override (u) | golden keeps the override actual `p::RV` as the reordered op75 (tagged members flattened), ours a folded constant | the instance's `param_assign` of an override by a package pattern parameter | an override actual that names a pattern-valued package parameter keeps the pattern | no (the same cause is the first difference of this pass's residues a06 and a12) |
| loopvar_param_struct_elem_guard (u, new) | golden keeps op75 (reordered) for the packed-array-of-struct package parameter, ours a constant; golden's member constants carry no parent | package listing of `Info` | a packed array of struct patterns in a package parameter | no |
| struct_array_elem_pattern_assign (u, new) | golden `constant UINT:0` size 2, ours op67 over integer_typespec of `2'(k)` | a continuous assignment's pattern in a for-generate | a genvar size cast in a continuous-assignment pattern, and a hier_path `pick[2*n+1].h` (not a struct parameter) | no |
| WildcardCastFold (s) | golden `BIN:00001000????????????`, ours op67 | package localparam `(dev_w)'('h0_8???)` | UHDM's wildcard image of a size cast (not a struct parameter) | no |
| FuncStructVal (s) | golden `constant UINT:32` size 64, ours another fold | the body of CVA6's `build_config` (499:39) | a constant function body's fold | no |
| struct_array_elem_field_partsel_write (u, new) | golden's hier_path ends `ref_obj data` + `indexed_part_select`, ours one `indexed_part_select data` | `beat_buf[TTL_BEAT].data[8*22%16+:8]` | a hier_path's last part select (not a struct-parameter fold) | no |

## 2. The laws

### § spDottedCastFolds642 (R11U642_DOTCASTFOLD_OFF), src/ModuleEmit.cpp

r11u109's spVoidCastValue109 rebuilt the elaborated struct-pattern value's
`Cfg.M'(x)` as an operation over a void_typespec: Surelog v1.87 typed the
cast through `getValue("Cfg")`. Since v1.88 (commit 818c5a8cfa, recorded by
r11u506's dottedSizeCastLogicTs506) `CompileExpression.cpp:3327-3421` builds a
size cast of width `Cfg.M`, and the elaborated value's `Reduce::Yes` folds it
through ExprEval's vpiCastOp arm (`templates/ExprEval.cpp:6144-6200`) like any
size cast: a constant UINT of the operand at the cast's width. ParamEmit's
member fold already writes that constant, so the law makes r11u109's
`voidCast109` answer "not a void cast" for case A (the parameter's
elaborated value is a pattern operation). Case B (a struct_var) and case C
(a constant) are values of a constant function: golden keeps the cast as
op67 over a logic_typespec there (a02, a14, StructParamPatternInitCast), and
the law leaves them alone.

### § patCastWideKeepsBits642 (R11U642_PATCASTWIDE_OFF), src/ParamEmit.cpp and src/ExprEmit.cpp

r11u435's patMemberSizeCastUbMask435 masks a struct-pattern member's size
cast of 64 bits or more with Surelog's old UB shift (`64'(1)` UINT:0). UHDM
b864e32 (in every tag since v1.88) fixed the shift
(`mask = cast_to >= 64 ? ~0ULL : ...`); r11u550's sizeCastWideKeepsBits550
took that fix to the param_assign fold, never to the pattern member. The law
passes the same `wideKeeps` to `srlgSizeCastUbMask93` at both 435 sites (the
elaborated member in ParamEmit, the DEF/package member in ExprEmit), so a
cast of 64 bits or more keeps the operand's low 64 bits: unsigned
(`64'(64'hFFFF_FFFF_FFFF_FFFF)` UINT:18446744073709551615, `128'(1)` UINT:1)
and signed (`64'(K)` with `int K = 9` INT:9, `66'(K)` with K = -2 INT:-2). A
cast narrower than 64 masks as before.

## 3. The grid (tools/probe/r11u642repro/cases, tests/probe/r11u642repro/cases)

Pristine `P`, law binary `N`, against Surelog v1.96 golden. Object identity
(`tools/probe/v11u608repro/bin/idnew.py`): no cell has an object that neither
golden nor the base has.

| cell | what | P | N |
|---|---|---|---|
| A/a01_pkgpat | `Cfg = cfg_pkg::DefaultCfg`, width 16 | CMP_FAIL | STRICT_EQUAL |
| A/a02_funcdef (residue) | `Cfg = build_config(Base)` | CMP_FAIL | CMP_FAIL, same bytes |
| A/a03_directpat | `Cfg = '{XLEN: 32'd16, ...}` | CMP_FAIL | STRICT_EQUAL |
| A/a04_positional | positional pattern | CMP_FAIL | STRICT_EQUAL |
| A/a05_defaultkey | `'{default: 32'd16}` | CMP_FAIL | STRICT_EQUAL |
| A/a06_override (residue) | the pattern given at the instance | CMP_FAIL | CMP_FAIL, same bytes (first difference: the override actual, §1) |
| A/a07_typedef | a typedef instead of `localparam type` | CMP_FAIL | STRICT_EQUAL |
| A/a08_shl | the cast under `<<` and `\|` | CMP_FAIL | STRICT_EQUAL |
| A/a09_param | `parameter` instead of `localparam` | CMP_FAIL | STRICT_EQUAL |
| A/a10_w64 | width 64, the VLEN member (both laws) | CMP_FAIL | STRICT_EQUAL |
| A/a11_genblk (residue) | the localparam in a generate block | CMP_FAIL | CMP_FAIL, same bytes (first difference: `it_t` in the generate block, unsupported_typespec) |
| A/a12_twoinst (residue) | two instances, one override | CMP_FAIL | CMP_FAIL, nearer golden (544 -> 501 dump lines); first difference the override actual |
| A/a13_noplain (control) | no pattern: `localparam logic [15:0] I = Cfg.XLEN'(1)` | STRICT_EQUAL | STRICT_EQUAL, same bytes |
| A/a14_pkgfunc (residue) | `Cfg = cfg_pkg::FnCfg`, FnCfg a function call | CMP_FAIL | CMP_FAIL, same bytes |
| B/b01_elab_w64 | `64'(all ones)` in a module pattern | STRICT_NOTEQUAL value | STRICT_EQUAL |
| B/b02_elab_w63 | 63-bit members and casts | STRICT_EQUAL | STRICT_EQUAL, same bytes |
| B/b03_elab_w64_signed | `64'(K)`, `int K = 9` | STRICT_NOTEQUAL value | STRICT_EQUAL |
| B/b04_elab_w63_signed | `63'(K)` | STRICT_EQUAL | STRICT_EQUAL, same bytes |
| B/b05_elab_w65_neg (residue) | `65'(-1)` | STRICT_NOTEQUAL value | STRICT_NOTEQUAL value (x unchanged, y fixed) |
| B/b06_elab_w128 | `128'(1)` | STRICT_NOTEQUAL value | STRICT_EQUAL |
| B/b07_pkg_w64 | `64'(all ones)` in a package pattern | STRICT_NOTEQUAL value | STRICT_EQUAL |
| B/b08_pkg_w63 | 63 bits, package | STRICT_EQUAL | STRICT_EQUAL, same bytes |
| B/b09_pkg_w64_small, B/b10_elab_w64_small | `64'(5)` | STRICT_NOTEQUAL value | STRICT_EQUAL |
| B/b11_elab_c63, B/b12_pkg_c63 | 64-bit member, `63'(all ones)` (pair of b01, b07) | STRICT_NOTEQUAL value | STRICT_EQUAL |

The older grids re-read on v1.96 golden: tests/probe/r11u109repro/grid
(63 cells): 18 convert (f1 f02 f03 f04 f07 f08 f09 f11 f12 f17 f19 f21 f22
p01 p02 p04 p05 p06 p09), 31 stay equal with the same bytes, 14 stay not
equal (8 of them move: b01_casts and b02_shl in bytes only, c04, c06, f20,
f24, p03, p07 nearer golden or the same distance, no new object).
tests/probe/r11u435repro, v11u435repro and r11u550repro (131 cells): 32
convert (PD pd01 pd02 pd05; PM pm01 pm02 pm04 pm05 pm06 pm09 pm10 pm13 pm17
pm18 pm19 pm29; PS ps03 ps12 ps15; VD vd01 vd02; VM vm01 vm03 vm04 vm05
vm06 vm07 vm08 vm10 vm14 vm15 vm17 vm18), 92 stay equal with the same bytes,
pd03 / vd06 lose their value differences (the type difference at the range
constant stays, it was behind them), vm02 / vm16 move nearer golden.

Coverage. § spDottedCastFolds642: every cell where golden folds a dotted
cast that the base kept as a void cast (a01 a03 a04 a05 a07 a08 a09 a10,
the 18 r11u109 cells) reads the fold; the function-valued cells are the
abstention. § patCastWideKeepsBits642: every cell where golden keeps a
64-bit-or-wider member cast's bits and the base masked it is right, but the
`65'(-1)` operand (b05, vm02), which the member branch does not reach.

Switch-off identity: with `R11U642_OFF=1` (and with both switches set) the
law binary writes the pristine bytes on all 171 cells of these grids.

## 4. Residues

| residue | first difference (golden vs ours) | cause |
|---|---|---|
| A/a02_funcdef, A/a14_pkgfunc, StructParamPatternInitCast | golden op67 over logic_typespec, ours r11u109's arms | function-valued struct parameter (abstention) |
| A/a06_override, A/a12_twoinst | the override actual: golden op75, ours a folded constant | an override by a pattern keeps the pattern (StructPatternParamBitSelect's cause) |
| A/a11_genblk | `it_t` read in a generate block: golden unsupported_typespec | a `localparam type` read from a generate block |
| B/b05_elab_w65_neg | golden UINT:18446744073709551615 at size 65, ours the 65-bit value | the member branch does not reach a unary-minus operand (abstention) |
| r11u109 f1 f20_sub | golden `INT:3` ct7, ours `UINT:3` ct9 | the fold of `Cfg.XLEN'(4) - 1` is signed in golden |
| r11u109 f1 f24_shladd | golden UINT:2, ours UINT:0 | `1 << 65` keeps Surelog's shift modulo 64 |

## 5. Predicted movers (written before the gate)

* Surelog suite: StructParamFieldRange default and testflags CONVERSION.
  StructParamPatternChildOverride: bytes only (the law no longer leaves
  r11u109's unreachable rebuilt operands in the file; dump identical, strict
  equal against the base), no status change.
* uhdm2rtlil: cva6_struct_param_field default and testflags CONVERSION.
* Probe: the 18 r11u109 cells and 32 r11u435 / v11u435 cells of §3
  CONVERSION; the moved non-equal cells of §3 may print CHANGE (pd03, vd06,
  vm02, vm16 and the r11u109 f1 cells). The new r11u642 cases read EQUAL.
* sv-tests (not run by this implementer): no mover predicted. The only
  sv-tests sources with a 64-bit-or-wider size cast in a pattern are the
  ariane configuration packages, whose rows are BOTH_REJECT.
* No downstream verdict is a target.

## 6. Gate

Stages probe, surelog and uhdm2rtlil on the frozen law binary (sv-tests and
downstream not run by the implementer).

Probe: `regressions=0 conversions=54 changes=3`. The 50 conversions of §3
plus four that §5 did not name but that carry the same shape, a dotted size
cast in a struct-pattern value over a pattern-valued parameter
(§ spDottedCastFolds642): r11u134repro/grid/hp/hp05 (`'{a: Cfg.W'(1), ...}`),
r11u167repro/cases/rs/r10, r11u192repro/evidence/residue/pat_m06 and
r11u195repro/cases/S/s06 (`'{S: Cfg.XLEN'(1), M: Cfg.XLEN'(3)}`). CHANGE:
pd03 and vd06 (value -> the type difference behind it), vm02 (value(2) ->
value(1)), as predicted.

Surelog suite: `regressions=0 conversions=2` (StructParamFieldRange, both
modes, CMP_EQUAL and strict equal). uhdm2rtlil: `regressions=0
conversions=2` (cva6_struct_param_field, both modes, strict equal).

Content scan of the gate against the base's control sweep: 125 pairs moved
in content (19 more are the new cases). Suite: the four target rows; the 36
ibex / prim uhdm2rtlil rows, the UVM rows (SimpleUVM, MiniAmiq, SeqDriver,
Scoreboard), ApbSlave and Tnoc are the worktree-path noise: the pristine
binary run on each row's own command line in this worktree writes a
database STRICT_EQUAL (`--canon-fullname 2`) to the gate's (Tnoc: the same
bytes), so the pass did not touch them. Probe: the gate's movers, and open
cells whose verdict did not move, each read against golden with
`idnew.py` (no object neither golden nor the base has) and the dump
distance: r11u109 f1 c04 c06 f20 f24 p03 p07 (above), v11u435 vm16 (125 ->
123), r11u301repro SC c01 c04 c06 c07 c09 c10 c12 and v11u301repro VC vc04
vc05 (all nearer golden: 225 -> 182, 423 -> 380, 217 -> 174, 220 -> 180,
203 -> 182, 225 -> 182, 374 -> 288, 102 -> 59, 374 -> 288: the dotted cast
folds there too, the cells stay open by other differences), and
r11u123canon arms/t07_nested_struct_dag16 (canon overflow, byte-identical to
the pristine database when rerun alone).
