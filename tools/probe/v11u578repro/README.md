# v11u578repro — verifier of pass 578 (r11u578repro)

Verdict: **ACCEPT-WITH-FIX**.

Base e09d882df (the pushed head; its source is the implementer's base 7a69116e1). The
implementer's patch applies with `git apply -3`; the patched build is byte-identical to the
implementer's frozen binary (md5 bcea95cd3d669674e2b9901672993e7d), so its databases are the
implementer's on every row. Direction everywhere: LHS / golden = Surelog v1.92, RHS = ours.

| law | verdict |
|---|---|
| § genProcIpsOperandDeclTsClone578 | holds; narrower than Surelog's rule, no break; residues at07, at09 |
| § caIpsBaseNameRead578 | holds; no break on 18 new cells |
| § childParamIpsDynShares578 | holds; reach is the old `paramPartSelRhs` override only; no break on 12 new cells |
| § caTimeLitRhsLiteral578 | **one break, fixed** (`time` left side, TT tt04); the fix also converts tl05, tt23, tt25 |
| § caConcatUnsizedOperandNoFold578 | holds; a syntactic subset of Surelog's condition: four gaps named |

## Reproduction

- The implementer's grid (51 cases: 40 under tests/probe/r11u578repro, 11 residues under
  tools/probe/r11u578repro), pristine binary against the patched one: every cell as the README
  states (26 NE/SN -> EQ; tl05 SN on both; controls EQ on both; residues NE on both).
- `R11U578_OFF=1`: the patched binary writes the pristine binary's bytes on all 51 cases.
- Driver: `grid2.sh <work dir> <case dir>...` with PRISTINE and PATCHED binaries; it runs the
  probe harness's own arguments (Surelog `-parse -nobuiltin -nocache -sv dut.sv -mt 0 -mp 0`,
  ours `dut.sv --single-unit --nobuiltin`, from the case directory) and prints
  `base=<v> new=<v>`, `off=` (the patched binary with `R11U578_OFF=1` against the base, byte
  for byte) and BREAK for an EQ -> not-EQ cell. EQ = uhdm-cmp 0 and STRICT_EQUAL, SN = uhdm-cmp
  0 and strict not equal, NE = uhdm-cmp not equal.

## Surelog's condition against ours, law by law

### § caTimeLitRhsLiteral578 (break found and fixed)

Surelog (UhdmWriter.cpp writeCont_assign 2094-2295; CompileHelper.cpp adjustSize 4449-4560):
the Rhs constant reduces to itself with invalidValue false, so the cell is cloned
(`clone_tree`), `res = adjustSize(tps, .., uniquify=true)`, `res->VpiParent(assign)`. adjustSize
returns the constant UNTOUCHED (no clone, no resize, no decompile) when `tps` is null or when
`Bits(tps)` sets invalidValue: ExprEval::size() has no arm for `time_typespec` (its default arm
sets invalidValue), and Surelog writes `time` and `realtime` as `time_typespec`. Otherwise the
UINT arm clones, masks to the width and writes the decimal decompile.

Ours (implementer): every plain-Lhs time literal gets decompile = value, size = the Lhs width.
WIDER than Surelog's clause for a `time` / `realtime` Lhs:

- **TT tt04** `output time t; assign t = 2ns;`: EQ on the base, STRICT_NOTEQUAL decompile on the
  pass (golden's elaborated Rhs is the definition's constant, no decompile, size 64).
- Fix (R11V578_TIMELHS_OFF): a `time` / `realtime` Lhs takes the definition's constant itself
  (`defInfo->contAssigns[myIdx]->Rhs()`), re-parented at the fresh cell, as
  `res->VpiParent(assign)` does. tt04 EQ again; tt25 (two child instances, `time` Lhs)
  SN -> EQ.
- The same arm covers a SELECT Lhs (`t[0] = 3ns`), which the implementer left as residue tl05:
  golden's elaborated Rhs is again the definition's untouched constant (tl05, tt23 unpacked
  element; for packed selects tt21, tt22, tt26 the base already shares the whole definition cell
  and reads EQ). Fix (R11V578_TIMESELLHS_OFF): a select Lhs that reaches the fresh-cell path takes
  the definition's constant. tl05 and tt23 SN -> EQ.

Narrower, named: a `real` / `shortreal` Lhs (tt05, tt27: golden sizes to 32, Surelog's real
width, decompile `2`; ours stays size 64 without decompile; the real-vs-net declaration differs
first in tt27, tt13); a time-literal net declaration assignment and variable initialiser
(implementer's tl08, tl10) and a generate-scope cont_assign (tl09).

### § childParamIpsDynShares578

Surelog: the definition's cont_assign is shared unless (a) the delay is a ref, (b) the Lhs binds
by name and the Rhs is an operation, (c) flattenPatternAssignments returns an operation, (d)
reduceExpr returns a constant with invalidValue false, (e) DetectUnsizedConstant finds a
size -1 constant. Ours: the law only clears the pre-existing child-instance override
`paramPartSelRhs` (a RangeSelect of a parameter folds fresh) when the select is indexed and does
not evaluate; it decides nothing for any other cont_assign, so its reach is that override's, not
every elaborated continuous assign. Attack BD (bit select `P[x]`, select Lhs, untyped unsized
`P`, `int P`, two levels, a localparam copy, a generate scope, a net declaration, a foldable base
`P[Q +: 2]`, `P[x[1:0] +: 2]`, an un-overridden instance, a second foldable assign beside it):
no break; bd04, bd07-bd11, bd13 SN/NE -> EQ. Out-of-range constant base (`P[7 +: 2]`, where
Surelog leaves the select unfolded and shares) is rejected by slang (`-Wrange-oob` error) and so
out of scope.

### § caIpsBaseNameRead578

Surelog: every `getObject` on a parameter name rewrites the parameter value's typespec through
setRange when the instance Value carries a range (CompileExpression.cpp:331-338,
CompileHelper.cpp:6382-6404); reduceExpr calls getObject for ref_obj, part_select,
indexed_part_select (before its base, ExprEval.cpp:6964) and var_select always, and for
bit_select only after its index folded. Ours adds the indexed part select at the top of a
module cont_assign Rhs, owner-body parameters only. Attack BR (read before and after a plain
read, a bit select and a part select beside it, `int` / `integer` / untyped / `logic [31:0]` /
typedef'd, a package parameter, a port connection, a module parameter, a constant base, `-:` on
an ascending range, a function, a concatenation, a localparam copy): no break; br06, br09, br11,
br12, br15, br17, br18 NE -> EQ. br10 (`p[q +: 2]`, the base folds) NE on both: not this law.

### § genProcIpsOperandDeclTsClone578

Surelog: the elaborator deep-clones a generate-scope process with uniquifyTypespec() on; the
generated `ref_typespec::DeepCopy` (UHDM scripts/classes.py:183-189) clones the ACTUAL under
the clone (`clone->Actual_typespec(obj->DeepClone(clone, context))`), for every ref_typespec of
the cloned tree. Ours: only the operand of an operation in an indexed part select's base, typed
parameter (other operand positions are § genProcParamFold's paSrc9 copy). Attack AT (`-:`,
`(i+1)*W-1`, a part select, a bit select, initial, nested generate, typedef'd type,
`logic signed [7:0]`, two processes, a generate localparam, two instances overridden and not,
two statements, `W*i+W`, `always @`): no break; at01, at02, at10, at11, at13-at16 NE -> EQ,
at03 (`localparam int L = W`) NE -> SN. Residues: at07 (an `initial` in a generate scope: golden
does not fold `W` at all, a `ref_obj`; our fold predates the law), at09 (a typedef'd parameter
type: golden's clone also clones the typedef alias chain; ours closer, 39 -> 36 dump lines).

### § caConcatUnsizedOperandNoFold578

Surelog (ExprEval.cpp:5330-5486): each operand that is not a constant, concat or pattern is
REDUCED first; the fold aborts when a reduced operand is a 64-bit vpiIntConst / vpiUIntConst in
a concatenation of more than one operand whose own typespec does not give a narrower element
width. Ours: an operand that is syntactically an unsized decimal literal (optionally under unary
`-`/`+`). No break (DC 20 cells). Narrower, named gaps (golden keeps the operation, ours folds,
the same on the base): dc03 `{$clog2(8), 1'b0}`, dc20 `{1 + 1, 1'b0}` (operands that REDUCE to a
64-bit integer), dc04 `{{1, 2}, 1'b0}` (a nested concatenation operand), dc09 `{1, 2} | 64'd0`
(inside an operation), dc14 an untyped parameter `= {1, 2}`. Proven abstentions (golden folds):
`'d2`, `'h2` (dc07, dc08: other encodings), replications (dc05, dc06), `{P, 1'b0}` with an
untyped parameter (dc01: golden folds, ours keeps the operation through the older parameter-
concat abstention); dc02 (`{P, 1'b0}`, `int P`: NE on both, the law does not fire, not
decoded here).

## Dump check (switch on against switch off, own cases)

- § genProcIpsOperandDeclTsClone578 (it01, it03, it11): the folded constant's int_typespec
  (span from the whole declaration to the type keyword, vpiSigned, parent at the ref_typespec);
  for `logic [7:0]` the clone with its range and bound constants. Golden has each. One dump-only
  remainder: golden also parents the ORIGINAL declared typespec (weakly referenced) at
  `ref_typespec (work@dut)`, ours leaves it unparented; neither comparator reads it.
- § caIpsBaseNameRead578 (ir01, ir02): int_typespec -> loc-less logic_typespec, its range and
  two UINT bounds, no parent. On-dump equals golden's.
- § childParamIpsDynShares578 (ir09, ir13): the elaborated cell is the definition's (names,
  full names, parents of the cell, its select, its refs). On-dump equals golden's.
- § caConcatUnsizedOperandNoFold578 (cc01, cc09): the operation and its operand constants
  against the folded constant. On-dump equals golden's.
- § caTimeLitRhsLiteral578 with the fix (tt04, tt25, tl05, tt23): the elaborated Rhs is the
  definition constant (parent, no decompile, own size).

## Switch-off identity

`R11U578_OFF=1` on the verified binary = the pristine binary's bytes on 146 grid cases;
`R11V578_TIMELHS_OFF=1 R11V578_TIMESELLHS_OFF=1` = the implementer's binary's bytes on the same
146 cases (the fix moves exactly tt04, tt23, tt24, tt25, tl05). The on/off scan
(tools/probe/r11u578repro/onoff.py, both verifier switches added to its attribution list) on the
verified binary, every surelog and uhdm2rtlil row in both modes and every probe case (fence
filtered): `rows=43388 same=43301 DIFF=87 OFFDIFF=0 TIMEOUT=0`. The suite rows that move are
the implementer's fourteen (TimeLiteralScaling, genloop_share_array_word_slice_writes,
genloop_two_ff_halves_unpacked_elem, genscope_select_write_scoped_base,
indexed_partsel_declared_range_dyn, indexed_partsel_param_unsized_init,
unsized_literal_concat_width, both modes), each by the same switch as in the implementer's scan;
the rest are this pass's own probe cases (24 r11u578repro, 49 v11u578repro). The verifier
switches move only tl05, tt23 (R11V578_TIMESELLHS_OFF) and tt04, tt25 (R11V578_TIMELHS_OFF): no
suite row and no older probe case.

## Cases

tests/probe/v11u578repro/cases (73 EQ, 2 SN on the verified binary): AT, BD, BR, TT, DC.
tools/probe/v11u578repro/cases (20 NE residues): at07, at09, br10, dc01-dc09 (not dc10-dc13),
dc14, dc20, tt05, tt08 (a `time` localparam read: not this law), tt10 (`assign #1ns`: not this
law), tt13 (`realtime` port: golden a logic_net, ours a variable), tt24 (a `time` unpacked
array port: net against variable), tt27 (`shortreal`: the same).

## Gate (tests/sweep.sh, full, on the verified binary; base e09d882df)

Exit 0; `regressions=0` in all five stages. Probe: conversions=0 changes=0 only-fresh=115 (the
40 cases of r11u578repro and 75 of v11u578repro). Surelog: conversions=2 (TimeLiteralScaling,
both modes, CMP_NOTEQUAL -> CMP_EQUAL). uhdm2rtlil: conversions=10
(genloop_share_array_word_slice_writes, genscope_select_write_scoped_base,
indexed_partsel_declared_range_dyn, indexed_partsel_param_unsized_init,
unsized_literal_concat_width, both modes, -> CMP_EQUAL), changes=2
(genloop_two_ff_halves_unpacked_elem, both modes, CMP_NOTEQUAL -> STRICT_NOTEQUAL fullname(8)).
Downstream: regressions=0. sv-tests: conversions=0 changes=0. The surelog testflags TIMEOUT
(one row) is held by the baseline. Movers = the implementer's predicted movers, no other row.
