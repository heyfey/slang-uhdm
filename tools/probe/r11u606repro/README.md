# Pass 606 (r11u606repro): a constant golden writes with another `vpiDecompile`

Implementer of pass 606 (Surelog/UHDM v1.94 matrix), census head rank 3
(`constant` / `constant` `|vpiDecompile`, 16 suite rows of 8 tests). No
independent verifier had run when this README was written; the campaign's
verifier follows the pass.

Direction in every diff: LHS / `-` golden (Surelog), RHS / `+` ours.

## The eight tests at the head (pristine binary of the base 786180a91)

The head is the first differing object only. The eight rows are six
different rules; two of them are this pass's laws.

| test | where the constant stands | source | golden | ours | cluster |
|---|---|---|---|---|---|
| Surelog TypeParamPortBits | elab `param_assign` Rhs of `localparam cfg_pkg::cfg_t Cfg` | `cfg_pkg::default_cfg($bits(apb_req_i.paddr), 32)`, the function body `default_cfg = '{AddrWidth: .., DataWidth: ..}` | `64'b0..0101 0..0100000`, size 64, `BIN:`, vpiBinaryConst (3) | `21474836512`, size 64, `UINT:`, 9 | A: § patStoreBinFold606 |
| uhdm2rtlil typeparam_port_bits_localparam | the same object, same source shape | same | same | same | A |
| uhdm2rtlil iface_param_port_width | the elab `din` port's range left bound (both `logic_typespec` copies of `[bus.DATA_WIDTH-1:0]`) | `bus_if #(.DATA_WIDTH(8)) bus(); bus_master m0(bus, din)` | `7`, size 64, `INT:`, 7 | `15` (the interface default 16, minus 1) | B: § portBoundFoldsConnected606 (moved by the pin) |
| uhdm2rtlil bits_type_param | def-view `param_assign` Rhs (and the parameter's value in both views) of `localparam int unsigned ENTRY_BITS = $bits(entry_t)`, `entry_t` a struct of two TYPE parameters | `btp_leaf #(.tag_t(logic [43:0]), .id_t(logic [4:0]))` | `3` (the defaults `logic`, `logic`, `logic`), UINT, size 64 | `50` (the instance's types) | C: residue (definition view at the type parameters' defaults) |
| Surelog BlackParrotComplex | elab `param_assign` Rhs of `bottom.A = A3[2]` | `parameter int A3[0:2] = {1, 2, 3}` (a CONCATENATION, not `'{}`) | `1'b0`, size 1, BIN (bit 2 of the 96-bit concat value), and then golden elaborates the `BAD bad()` generate branch | `3`, UINT | D: residue (Surelog folds the unpacked array as a packed concat; the generate branch it picks differs from slang's) |
| Surelog MacroPasteName | `$display` string argument | `` `stringify(`name1) `` with `` `PREFIX``_```SUFFIX `` | `"my_prefix_my_suffix"` | `` "`PREFIX_my_suffix" `` | E: residue (preprocessor: slang's macro text, out of the exporter's reach) |
| uhdm2rtlil iface_member_packed_elem_select | the right bound of `[pt.ICCM_BITS-1:pt.ICCM_BANK_INDEX_LO]` (dut port `addr_bank_o`, the weakly referenced typespec copies) | a bare member of a struct parameter whose value is a pattern | the PATTERN'S member literal object itself, `9'h004`, size 9, HEX, span 16:69 (shared, reparented) | a fresh `4`, UINT, size 64, span 60:56 | F: residue (a bare struct-parameter member as a range bound is the pattern's literal) |
| uhdm2rtlil yosys_issue_6406_sv_casts | elab `cont_assign` Rhs of `8'(3) - W'(5)` (and `8'(-1) + 8'd1`, `-W'(5)`) | size casts under an arithmetic operator | `-2` INT 7 size 8 (`256`, `-5`): the operation is not wrapped to its size | `254` UINT (`0`, `251`) | G: residue (Surelog's fold of size-cast operands) |

## Law 1: § patStoreBinFold606

Switch `R11U606_PATBIN_OFF` (src/TaskFuncEmit.cpp, Emu497::assign, inside
§ evalFuncSelBinForm553's store; the mark is dropped in exprStmt's
select / member Lhs arm).

What golden writes: a call of a constant function whose stored value is an
ASSIGNMENT PATTERN when the function returns (`f = '{a: x, b: y}`,
`return '{...}`, or a local holding one returned bare) folds to the BIN
constant the pattern denotes: `BIN:<bits>` at the return type's width,
vpiBinaryConst; the parameter writes it `<w>'b<bits>`, a continuous
assignment the bare bits. Surelog v1.94 (UHDM)
templates/ExprEval.cpp:8935-8952, evalFunc's return path, folds a
pattern-valued return with foldPatternToConstant (:2779-2797); UHDM commit
01422ac (#1178, first in v1.88, so not a pin-move change: these rows were
open before). Ours folded the same value as a decimal UINT. The law marks
the variable a pattern store wrote as BIN-form (bin553) so the two existing
writers (§ paramFoldSelBin575 for a parameter, § evalFuncSelBinForm553 for
a continuous assignment) rewrite it.

Grid cases/SF (each case's module output is `assign o = 0;` so the
parameter is not read; pristine -> pass binary). The cells that read
STRICT_EQUAL on the pass binary are under tests/probe/r11u606repro/cases/SF
(sf01 04 05 06 07 08 09 12 13 14 15 16 17 19 21 24, LAW
patStoreBinFold606); the others stay under tools/probe/r11u606repro/cases/SF
as residues:

| cell | shape | golden | pristine | law |
|---|---|---|---|---|
| sf01 | package fn, packed struct, `f = '{a: x, b: y}`, typed localparam | BIN 64 | UINT | STRICT_EQUAL |
| sf05 | module-local fn | BIN | UINT | STRICT_EQUAL |
| sf06 | 8-bit struct | `8'b01010011` | `83` | STRICT_EQUAL |
| sf09 | `return '{...}` | BIN | UINT | STRICT_EQUAL |
| sf12 | literal pattern | BIN | UINT | STRICT_EQUAL |
| sf13 | `'{default: x}` | BIN | UINT | STRICT_EQUAL |
| sf14 | positional pattern | BIN | UINT | STRICT_EQUAL |
| sf15 | continuous assignment `assign o = p::f(5, 32)` | bare bits | UINT | STRICT_EQUAL |
| sf16 | `t = '{...}; return t;` | BIN | UINT | STRICT_EQUAL |
| sf17 | untyped localparam | BIN | UINT | STRICT_EQUAL |
| sf19 | argument from an overridden parameter | BIN | UINT | STRICT_EQUAL |
| sf24 | continuous assignment of `return '{...}` | bare bits | UINT | STRICT_EQUAL |
| sf04 | the pattern as the parameter's own initializer (no call) | pattern op | same | EQUAL both (control) |
| sf07, sf08, sf21 | concat into an 8-bit vector, an int return, a 96-bit struct | as ours | same | EQUAL both (controls; sf21 is BIN by the base already) |
| sf20 | struct return, CONCATENATION `f = {x, y}` | the concat operation, unfolded | BIN | unchanged (residue, not this law) |
| sf26 | sf01 plus `f.b = y;` after the pattern | `func_call`, no fold | UINT | unchanged (the mark is dropped) |
| sf18, sf10, sf22, sf23 | member writes / member read | `func_call` | a fold | unchanged (residues: golden does not fold) |
| sf27 | UNPACKED struct return, pattern | BIN 64 | `func_call` (we do not fold) | unchanged (abstention) |
| sf02, sf03, sf11, sf25 | concat into longint / 64-bit vector, packed-array pattern, whole literal into a struct | other rules | | unchanged (residues) |

Coverage: golden writes the pattern's BIN fold in 13 cells (sf01, 05, 06,
09, 12-17, 19, 24, 27); the law reproduces 12 (abstains on sf27, where our
emission does not fold the call at all).

Clauses (also in CLAUSES):

| clause | kind | cases |
|---|---|---|
| the stored Rhs is an assignment pattern (Simple / Structured / Replicated) | B | sf01 / sf20 (concatenation: golden keeps the operation) |
| a later select or member write drops the mark | B | sf01 / sf26 |
| the pattern's type is integral (packed) | A | sf27 (golden folds an unpacked struct too; ours does not fold the call) |

Movers predicted (law 1): TypeParamPortBits and typeparam_port_bits_localparam
move bytes and stay not equal: their next difference is the definition
view's `apb_req_i.paddr` hier_path vpiSize (golden 1, the type parameter's
default `logic`; ours 5), cluster C. StructParamConstFunction,
func_struct_pattern_return_comb, pkg_struct_param_const_function (EQUAL)
and pkg_struct_param_default_const_function (not equal) hold pattern-
returning functions: run on the law-1 binary they keep their status.

## Law 2: § portBoundFoldsConnected606

Switch `R11U606_PBCONN_OFF` (src/TypeEmit.cpp, the packed-range bound
emission, just before the older default-substitution block `if
(ifacePortBound && elabInstanceTs)`).

What golden writes: a module signal's packed range bound that reads an
interface parameter through a TYPED interface port and is an operation
over it (`input wire [bus.DATA_WIDTH-1:0] din` with `bus_if.master bus`)
is folded, in the elaborated view, at the value of the interface instance
the port is connected to (golden v1.94: `bus_if #(.DATA_WIDTH(8))` gives
7). The older code (no law name; the comment "...but only in the
DEF/generic view") substituted the interface DEFINITION's default (15),
which is what v1.92 wrote: iface_param_port_width was EQUAL before the pin
move and is listed in results/moved_by_surelog-v1.94.txt. The port view's
own members keep the default (`m0.bus.data` [15:0] in golden;
§ pvMultiParamFoldsDefault600 untouched). The law takes the cell over
under its switch; the older block is not edited.

Grid tools/probe/r11u606repro/cases/IP (the din / body-signal bound in
the elaborated view; golden / pristine / pass binary):

| cell | shape | golden | pristine | law | verdict on the pass binary |
|---|---|---|---|---|---|
| ip01 | `bus_if.master bus`, positional connection, `#(.DATA_WIDTH(8))`, `[bus.DATA_WIDTH-1:0] din` | 7 | 15 | 7 | STRICT_NOTEQUAL line |
| ip02 | named connection | 7 | 15 | 7 | STRICT_NOTEQUAL line |
| ip03 | plain typed port `bus_if bus` | 7 | 15 | 7 | STRICT_NOTEQUAL line |
| ip05 | a body signal `logic [bus.DATA_WIDTH-1:0] t` | 7 | 15 | 7 | STRICT_NOTEQUAL line |
| ip07 | two receivers, overrides 8 and 4 | 7, 3 | 15, 15 | 7, 3 | STRICT_NOTEQUAL line |
| ip09 | `[bus.DATA_WIDTH-K:0]`, K a receiver parameter | 7 | 15 | 7 | STRICT_NOTEQUAL line |
| ip10 | `bus.W-1`, W an interface localparam | 7 | 15 | 7 | STRICT_NOTEQUAL line |
| ip11 | positional override `#(8)` | 7 | 15 | 7 | STRICT_NOTEQUAL line |
| ip12 | `parameter int DATA_WIDTH` | 7 | 15 | 7 | STRICT_NOTEQUAL line |
| ip13 | `[bus.DATA_WIDTH+0:0]` | 8 | 16 | 8 | STRICT_NOTEQUAL line |
| ip04 | no override (control) | 15 | 15 | 15 | STRICT_NOTEQUAL line on both |
| ip06 | bare `[bus.DATA_WIDTH:0]` | the interface param_assign's own constant (8, shared) | 16 | 16 (abstains) | STRICT_NOTEQUAL line on both |
| ip08 | generic `interface bus` | the operation, unfolded | 15 | 15 (abstains) | NOT_EQUAL on both |

Coverage: golden folds at the connected instance in 10 cells (ip01-03,
05, 07, 09-13); the law reproduces the value in all 10. None reads
STRICT_EQUAL, so every IP case is a residue under tools/probe: the one
remaining difference (also in the control ip04, pristine) is the
interface instance's param_assign Rhs, which golden writes as the constant
it reduced for the receiver's `bus.DATA_WIDTH` (its span 5:51-5:65, parent
the bound's operation) where ours writes the override's own constant
(`line` and the ref_typespec's full name, two objects). That sharing is
the remainder of iface_param_port_width (next cluster).

Clauses:

| clause | kind | cases |
|---|---|---|
| the port is a typed interface port, not generic `interface bus` | B | ip03 / ip08 (golden keeps the operation unfolded on the generic port) |
| the bound is an operation, not a bare `bus.P` | B | ip01 / ip06 (golden writes the interface param_assign's own constant) |

## Residues (clusters C-G above)

- C, bits_type_param (and the next difference of TypeParamPortBits /
  typeparam_port_bits_localparam): the definition view is folded at the
  type parameters' DEFAULTS. Grid cases/BT: bt01 (`$bits` of a struct of
  two type parameters, overridden: golden def 3, ours 50; the elaborated
  parameter OBJECT keeps 3 too, the elaborated param_assign 50), bt05 (one
  type parameter: 2 vs 45); controls bt02 (`$bits(tag_t)`: the call is kept
  in both), bt03 (no override), bt04, bt06 (a value parameter: the call is
  kept). The sites are ParamEmit's parameter value and definition Rhs,
  which take the instance body's value; the next pass reads the value from
  the definition's default instance (moduleDefaultInst) there.
- D, BlackParrotComplex: `A3 = {1, 2, 3}` folds as a 96-bit packed value
  and `A3[2]` as its bit 2 (`1'b0`); golden then elaborates the `BAD`
  generate branch. slang's elaboration differs; out of the exporter's
  reach.
- E, MacroPasteName: the string's text is the preprocessor's.
- F, iface_member_packed_elem_select: a bare member of a pattern-valued
  struct parameter as a range bound is the pattern's member literal object
  (shared, 9'h004 HEX size 9); neighbour of pass 602.
- G, yosys_issue_6406_sv_casts: Surelog folds `8'(3) - W'(5)` to INT -2
  (size 8), `8'(-1) + 8'd1` to 256, `-W'(5)` to -5: the result is not
  wrapped to the cast width; `W'(5) + 8'hff` is (UINT 4).

## Predicted movers (written before the stages ran)

- probe: the 16 new cases under tests/probe/r11u606repro (new rows, all
  STRICT_EQUAL). No earlier probe case leaves its status: an EQUAL case
  with an interface-port operation bound can only be one whose connected
  value equals the default (no byte moves), and the pattern-store mark
  only rewrites a fold whose function's value was a pattern. Earlier
  not-equal cases may CHANGE toward golden.
- surelog: TypeParamPortBits (both modes) moves bytes, stays CMP_NOTEQUAL
  (next: the definition view's `apb_req_i.paddr` vpiSize, cluster C).
  No conversion.
- uhdm2rtlil: iface_param_port_width CMP_NOTEQUAL -> STRICT_NOTEQUAL
  (both modes); typeparam_port_bits_localparam moves bytes, stays
  CMP_NOTEQUAL. No conversion, no regression (measured on the law-2 binary:
  iface_array_elem_cfg_param, iface_cfg_mem, iface_cfg_param_def_pass,
  iface_nested_param_field, iface_param_2level, iface_zero_width_field,
  iface_param_width_per_inst, iface_ff_genvar_partsel keep EQUAL;
  StructParamConstFunction, func_struct_pattern_return_comb,
  pkg_struct_param_const_function keep EQUAL).
- sv-tests (not run by the implementer): no row predicted to move; the
  scan of the stages' traces names any row where a law fired.

## Observed (stages probe, surelog, uhdm2rtlil on the final binary; sv-tests and downstream not run)

    probe       regressions=0 conversions=0 changes=1 only-fresh=16
    surelog     regressions=0 conversions=0 changes=0
    uhdm2rtlil  regressions=0 conversions=0 changes=2

- probe: the 16 new cases (only-fresh, all EQUAL). One CHANGE not
  predicted, toward golden: r11u164repro/cases/PV/a06_mp_ordered_two
  NOT_EQUAL -> STRICT_NOTEQUAL differ:line(2), law 2 (an interface-port
  operation bound; it now stops at the same shared param_assign-constant
  span as the IP grid).
- uhdm2rtlil: CHANGE iface_param_port_width (both modes) CMP_NOTEQUAL ->
  STRICT_NOTEQUAL differ:line(2), as predicted.
- Bytes moved with the verdict unchanged (pristine against final, md5):
  TypeParamPortBits (both modes), typeparam_port_bits_localparam (both
  modes), now stopping at the definition view's `apb_req_i.paddr`
  hier_path vpiSize (golden 1, ours 5; cluster C). Every other suite row
  where a law of the pass fired (traces: StructParamConstFunction,
  func_struct_pattern_return_comb, pkg_struct_param_const_function,
  pkg_struct_param_default_const_function, iface_cfg_mem,
  iface_scalar_localparam, iface_struct_field_partsel) is byte-identical to
  pristine.
- Switch identity: with R11U606_OFF set, the pass binary writes the pristine
  bytes on all 45 grid cells (SF, IP, BT).
