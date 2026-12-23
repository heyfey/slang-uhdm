# Pass 621 (r11u621repro): a constant golden writes with another text, size or value

Implementer pass (census heads 4 `vpiDecompile`, 9 `vpiSize`, 13 the value,
13 suite tests). Base: 318958a0e, the head of
`dev/slang-v12.2-surelog-v1.95-uhdm-v1.95-uhdm2rtlil-v0.71.3`. A verifier
follows (pass 621's verify-pass); none has run yet.

Direction everywhere: LHS / `-` / G = golden (Surelog), RHS / `+` / O = ours.

## 1. Census by cause (both modes read alike on every row)

Read from the control sweep of the base (uhdm-cmp first divergence, both
dumps with paths normalised, the whole dump diff counted).

| test | head | the constant (G vs O) | source construct | cause | taken |
|---|---|---|---|---|---|
| ConstFuncNegRangeArray | INT | `localparam avm1 = array_value(-1)` G `INT:-7` ct 7, O `UINT:0` ct 9 (and av0/avp1 INT vs UINT) | an untyped localparam folding a call of an `integer` function whose result is an element of a local unpacked array filled with `i * 7` | **F**: the kind of a const-call fold is the kind of the value as it flowed through EvalFunc (UHDM ExprEval.cpp evalFunc :8925-8996 returns the stored constant object verbatim for a non-logic return) | **yes**: § constCallValueKind621, the row converts |
| CompoundAssignRhsAlias | vpiSize | `b = 2` in `f_add_b` (def view) G size 32, O 64; five functions | the RHS constant of `b = 2` is MUTATED to the return width by EvalFunc (the returned object is that constant; the int return adjusts its size in place) | **F2**: evaluator aliasing writes back into the AST | no (residue; plus INT/UINT of three more params and unordered tail typespecs) |
| CastStructMemberSize | vpiSize | range bound `pt.LO` G = the pattern member's constant (span in the package's `'{...}`, size 32, int typespec), O UINT size 64 at the reference | a bare member read of a struct parameter whose value is an assignment pattern, standing alone as a range bound | **S**: hierarchicalSelector hands back the pattern operand (cloned) | no: decoded, grid `cases/RB` b04/b05/b09 (below) |
| iface_member_packed_elem_select | vpiDecompile | `pt.ICCM_BANK_INDEX_LO` G `9'h004` HEX size 9 at the pattern, O UINT 4 size 64 | the same as CastStructMemberSize | **S** | no (and 4800 more dump lines) |
| ibex_cs_registers | vpiSize | `logic [PMP_ADDR_MSB:0] PMPRstAddr[..]` G size 32 + int typespec ref, O 64 bare | a bare imported package parameter as a bound of a PARAMETER's own type | **P1**: § typedPkgBoundElabSize113 fences out a Parameter declaration (Variable/Net/Port only) | no: grid RB b06/b07/b11/b12 (b11 a scalar param writes a ref_obj where golden folds: pass 619's ground) |
| paramod_override_inlined_localparam | INT | `HtCapacity` read in `a_i[HtCapacity-1:0]` (u_m0) G `INT:4` (the param's value: a `2**IdWidth` arm), O `UINT:4` (from `int unsigned`) | a parameter read substituted into an expression of an elaborated port connection | **P2**: the substituted read takes the parameter's VALUE constant's kind, not the declared type's | no (and 190 more dump lines: type-parameter typespec order) |
| union_array_elem_member_write | INT | `ev_t evt [Ev_Count]` G operand `INT:3` size 4, O `UINT:3` | an enum constant substituted in an unpacked size dimension | **E**: the enum constant's value object is INT | no (the row also has `union_var` vs `logic_var`) |
| paramod_wide_array_param | vpiSize | `cord_dims_p = dims_p` overridden `.cord_dims_p(2)`: G 64, O 32 | an untyped parameter whose default is a REFERENCE, overridden | **O**: § untypedOvValueSize615's "no typespec keeps the evaluator's size" for a reference default | no (250 more lines: array_typespec order) |
| yosys_issue_6406_sv_casts | vpiDecompile | G `INT:-2` size 8, O `UINT:254` (and `256` vs `0`, `-5` vs `251`) | signed casts of a typedef'd 8-bit value | **C**: cast fold signedness | no (and a union_typespec ours mints) |
| bits_type_param | vpiDecompile | `ENTRY_BITS = $bits(entry_t)` in the instance: G 3 (the type parameters' DEFAULTS), O 50 | `$bits` of a struct whose members are type parameters, overridden | **T**: Surelog evaluates with the defaults (pass 620's ground: types bound by the instance) | no |
| BlackParrotComplex | vpiDecompile | `parameter A = A3[2]` with `int A3[0:2] = {1,2,3}`: G `1'b0`, O 3 | an element of an unpacked parameter initialised by a CONCATENATION | **K**: Surelog folds the concat as packed bits; the generate-if then instantiates BAD | no |
| Rggen | vpiDecompile | G 1, O 0 at rggen 30:22, and 260000 more lines | many | several | no |
| MacroPasteName | vpiDecompile | G `"my_prefix_my_suffix"`, O `` "`PREFIX_my_suffix" `` | a macro used inside a `` `" `` string of another macro | **M**: preprocessor (slang keeps the text) | no |

Causes by tests: S 2, F 1 (+F2 1), P1 1, P2 1, E 1, O 1, C 1, T 1, K 1, M 1, Rggen.
F was taken first: it is the only cause whose row converts with one law, and
its grid (116 cells) shows a general rule of EvalFunc.

## 2. The law

### § constCallValueKind621 (R11U621_CALLKIND_OFF)

Site: `src/ParamEmit.cpp`, `constCallEncoding` (the encoding of a foldable
const-function call that initialises an UNTYPED parameter, consumed by the
general arm of the elaborated param_assign fold), and the model
`callKindModel621` above it. No state.

Surelog: UHDM `templates/ExprEval.cpp` evalFunc (:8644-8996) executes the
body and, for a return typespec that is not a `logic_typespec`, returns the
constant object the executed statements left in the return variable
verbatim (:8925-8996); the `logic_typespec` arm re-encodes it UINT
(:8955-8988). reduceExpr's arms build `INT:` for vpiMinusOp, vpiSubOp,
vpiMultOp, vpiDivOp, vpiModOp, vpiPowerOp; vpiAddOp is INT when an operand
is; a variable keeps the object stored into it. So the kind of the fold is
the kind of the value as it flowed. The base classified the return
assignment's own shape only, and the `return <e>;` form not at all (except a
ternary or a select).

The rule, for a predefined-integer return:

- `return <e>;` folds as `<f> = <e>;` (FR: twelve operator pairs, golden
  identical in each);
- `-`, `*`, `/`, `%`, `**`, unary `-`: INT; `&`, `|`, `^`, `<<`, `>>`, `~`:
  UINT whatever the operands; `+`: INT when an operand is INT, UINT when both
  are UINT; an unsized decimal literal: UINT;
- a read of a local variable, or an element read of a local unpacked array,
  is the kind every store to it agrees on (a fixed point over the body;
  declaration and for-loop initialisers are stores);
- anything else is Unknown, and Unknown keeps the base's shape arms.

And for every return type: `&&` and `||` fold UINT (golden `UINT:1` for a
logic, a bit and an int return; the base put them in the boolean-BIN set
with the comparisons).

Clauses and pairs: `CLAUSES` (16 lines). Abstentions (residues under
`cases/`): a `bit [..]` return (FL b04a/b04r: golden flows the kind there
too), stores that disagree (k13: golden follows the executed order), a
compound assignment or `++` (k12, k15), a sized literal (k16: stored into an
`int` golden reads INT), a formal argument (a05, r05: golden takes the call's
argument's kind; the base's § "formal returned" arm writes the formal's
signedness), and `~x`'s digits (a11, r11, k03: golden masks the negative
value to 32 bits, `UINT:4294967292`; the kind is right, the digits are the
base's).

Grids (`grid.sh <binary> <case dirs>` judges a cell as the probe stage
does; WORK names a scratch directory):

| grid | cells | not equal on the base | made equal by the law | still not equal (both binaries; none moved away) |
|---|---|---|---|---|
| FN (return types, typed/untyped param) | 14 | 3 | 2 | f13 (an implicit 1-bit return, BIN digits) |
| FR (12 operators x assign/return) | 24 | 12 | 8 | a05 r05 (formal: abstention), a11 r11 (`~` digits) |
| FV (locals, arrays, loops) | 12 | 8 | 8 | - |
| FK (operands, literals, stores) | 21 | 12 | 5 | k03 (digits), k09 (unary plus: golden keeps the call unfolded), k12 k13 (abstentions), k15 (strict, compound), k16 (abstention), k18 (formal: abstention) |
| FL (logic / bit / int return x 9 shapes x 2 forms) | 48 | 31 | 9 | b03-b05 a/r (bit return: abstention, golden INT), comparison size (b02, i02), select size (i05, l05), concat (b01, i01, l01 strict), `->` (l09: golden leaves 3 at 64) |

Coverage: of the 66 cells that are not equal on the base, the law makes 32
equal; 13 more are this law's named abstentions (bit return 6, formal 3,
disagreeing / compound / sized stores 4), 5 are `~` and implicit-return
digits, the rest other causes (comparison and select widths, concat strict,
`->`, unary plus). No cell moved away. Cells with an object neither golden
nor the base has: 0 (`tools/probe/v11u608repro/bin/idnew.py`, every cell).
Switch-off identity: `R11U621_OFF=1` writes the pristine binary's bytes on
every cell and on ConstFuncNegRangeArray.

Cases: the 85 cells that read EQUAL on this pass's binary are under
`tests/probe/r11u621repro/cases/` (LAW `constCallValueKind621`); the residues
stay here under `cases/`.

## 3. Decoded, not taken: cause S (grid `cases/RB`, residues all)

A range bound that is a bare read of a struct parameter's member, the
parameter's value an assignment pattern (directly or through a package
localparam), is golden's pattern OPERAND constant: its span (inside the
`'{...}`), its literal's encoding (`9'h004` HEX size 9; `15` UINT size 32
after the member's int), and a ref_typespec to the member's typespec (named
after the declaring variable for a module item, b09; empty for a port, b04).
Ours is the folded value, UINT at 64, at the reference. b04 (right bound of a
port), b05 (left bound), b09 (a module variable) read it; a qualified
package parameter `p::W` (b03) reads the parameter's constant at the
reference's span with size 32 and its typespec, ours a span of `p` alone at
64. The bound builder's general arm in `TypeEmit.cpp` (the `R10E24_BNDDBG`
trace prints `bound=pt.B par=- bp=0 sz=64`) is the site. Not taken: the
constant golden clones is the one our package emission writes for the
pattern, and the law needs that object (or its four fields and the member
typespec) at the bound; the ref_typespec's name differs by home.

## 4. Movers

Predicted (before the stages ran): CONVERSION ConstFuncNegRangeArray
default and testflags (surelog); no other conversion among the 13 targets.
Possible CHANGE on rows where an untyped parameter folds a call of an
integer-returning function with a `return` statement, a result read from a
local, or a `&&` / `||` body: rows of the EvalFunc / ConstFunc families of
the Surelog suite and the uhdm2rtlil const-function tests. No probe case of
an earlier pass may move.

Observed: exactly the prediction. The surelog stage reads two CONVERSIONs
(ConstFuncNegRangeArray default and testflags) and no CHANGE; the
uhdm2rtlil stage and the probe stage read no mover (the probe stage's 85
only-fresh rows are this pass's new cases, all EQUAL).

## 5. Stages

`tests/sweep.sh --corpus "probe surelog uhdm2rtlil"` on the frozen final
binary, exit 0:

    probe       regressions=0 conversions=0 changes=0 only-fresh=85
    surelog     regressions=0 conversions=2 changes=0
                CONVERSION ConstFuncNegRangeArray default CMP_NOTEQUAL -> CMP_EQUAL
                CONVERSION ConstFuncNegRangeArray testflags CMP_NOTEQUAL -> CMP_EQUAL
    uhdm2rtlil  regressions=0 conversions=0 changes=0

Not run: svtests (no sv-tests row among the targets; the law reaches only an
untyped parameter folding a user const-function call, the verifier's gate
reads that stage) and downstream (the master's landing gate).

Content scan (scripts/content_scan.sh, this run against the control sweep of
the base, the three stages run): 47868 pairs differ in bytes; 47733
STRICT_EQUAL, 3 RAW_STRICT_EQUAL, 85 ONLY_SWEEP (the new cases), 47 moved:
ConstFuncNegRangeArray (both modes: the conversion), and 46 rows of the known
worktree-path noise (the ibex and prim rows of uhdm2rtlil, SimpleUVM,
MiniAmiq, SeqDriver, Scoreboard: a `__FILE__` string; ApbSlave: a column).
Each of those 46 was run again with the PRISTINE binary in this worktree from
its cmds.txt line, and every one reads STRICT_EQUAL (`uhdm-strictcmp
--canon-fullname 2`) against this run's database: the pass did not touch
them. No open row moved.
