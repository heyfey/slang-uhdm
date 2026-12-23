# v11u612repro — verifier of pass 612 (§ unreducedOpKeepsParam612)

Verdict: **ACCEPT-WITH-FIX** for § unreducedOpKeepsParam612 (R11U612_UNREDOP_OFF),
with two verifier laws: § unreducedOpWalkStops612v (switches
R11V612_CALLSTOP_OFF, R11V612_CONDARM_OFF, R11V612_OPLIST_OFF,
R11V612_LEAFFORM_OFF) and § ovRefAbstains612v (R11V612_OVREF_OFF), all under
R11V612_OFF.

## Reproduction

- The worktree was the implementer's patch (git apply -R --check passes), the
  build had nothing to do, `build/slang-uhdm` had the md5 of its final binary.
- The implementer's 71 cases (tests/probe/r11u612repro IM 23, tools/probe
  residues 48), pristine against its binary: 19 NOT_EQUAL -> EQUAL, the 4
  controls EQUAL both, every residue grid (PC, MD, FE, RG) byte-unchanged:
  reproduced. With R11U612_OFF every one of them is the pristine bytes.
- But the A clauses "the law abstains" did not leave the base's bytes:
  i09 / i23 (package: the package listing's P became an operation with
  typespec-less leaves), i15 (the conditional's elaborated value became the
  taken arm's constant at the arm's span), i24 (Q became a ref_obj). Fixed
  below: with the verified binary i09, i15, i23 and Q of i24 are base bytes.
- The 11 older probe cases the off-scan read as moved: 3 runs law on + 3
  runs R11U612_UNREDOP_OFF sequentially and 10 more runs in parallel (2 at a
  time) each: every run of a case gives one md5, equal to the implementer's
  gate database (law on). So the bytes depend neither on the switch nor, in
  16 runs per case, on the run; the off-scan's databases were deleted, so the
  differing bytes cannot be shown. Pass 608's subject, reported only.

## Breaks of the implementer's law (pristine right or closer, patched wrong)

The predicate was a syntactic scan of the initializer for six operators,
following parameter references. Golden's rule is reduceExpr's evaluation:

| cell | source | golden | pristine | implementer | verified |
|---|---|---|---|---|---|
| OP/w_tern_else | `B ? 2 : (A -> B)` | constant | EQ | arm constant at the arm's span (NE) | EQ |
| OP2/w_tern_f | `0 ? (A -> B) : 2` | constant | EQ | NE | EQ |
| AS/assoc_paren_r | `A ? B : (C -> D)` | constant | SN | NE | SN (base bytes) |
| AS/assoc_ceq_bare | `A ? B : C === D` | constant | SN | NE | SN (base bytes) |
| AX/r_tern | `Q = 1 ? 2 : P` | constant | NE | arm constant (NE) | EQ |
| OP/w_bits_imp, w_bits_ceq, w_size_ceq, w_clog2_imp, OP2/w_clog2_imp2, AX/r_bits | `$bits(A -> B)`, `$size({A === B, 1'b0})`, `$clog2((A -> B) + 4)`, `Q = $bits(P)` | constant | constant | sys_func_call kept (added object golden lacks) | constant (base bytes) |
| OP/w_tern_cond, IM/i15 | `(A -> B) ? 1 : 2` | operation | constant | arm constant | base bytes |
| OP/w_signed_iff | `$signed(A <-> B)` | call with the iff operation | constant | call with a folded constant argument | base bytes |
| AX/t_enum_imp, t_unit_imp, t_pkg_ops, t_struct_ceq, t_string_eq, t_typebits, OP3/s_sel_ceq, s_bit_imp | operands: enum constant, `$unit` / package parameter, struct member, string parameter, `$bits(T)`, bit / part select | operation, operands constants | constant | operation with ref_obj / hier_path / select / call operands golden lacks | base bytes |
| OP/w_cast8_ceq, w_cast_imp | `8'(A === B)`, `int'(A -> B)` | cast operation, typespec ref -> the parameter's int | constant / operation | the cast's own typespec (points elsewhere) | base bytes |
| IM/i24, AX/r_chain_bare, OP2/r_arm_reads | `Q = P`, `R = Q`, `Q = (A == 5) ? P : 2` | P's operation shared | constant | ref_obj | base bytes |
| AX/r_child_ovr, AX/p_child_parent_param | `m #(.X(P))` | operation at the actual's span, operands constants, parent the child's reader | constant | operation with ref_obj operands (the § r9c7 override substitution path) | base bytes |
| OP/u_plus | (verifier extension tried) `+A` | operation, operand unparented | constant | constant | base bytes (the extension was dropped) |

Missing operator (golden keeps, law did not): binary XNOR `A ~^ B`,
`A ^~ B` (vpiBitXNorOp has no reduceExpr arm): b_bxnor1, b_bxnor2,
w_xnor_add, w_tern_t_xnor, r_xnor: NE -> EQ with the verified binary.

## The fixes (src/ParamEmit.cpp `unreducedOp612Walk`, and the § r9c7 override path)

§ unreducedOpWalkStops612v:
1. CALLSTOP: a system call anywhere in the initializer abstains.
2. CONDARM: `?:` evaluates its condition (slang EvalContext over the
   parameter's scope) and walks only the taken arm; a condition that holds a
   kept operator (directly or through a kept parameter) or does not evaluate
   abstains. slang binds `A ? B : C -> D` as `A ? B : (C -> D)` where
   Surelog binds `(A ? B : C) -> D`: an unparenthesized `->` / `<->` right arm
   (the conditional's syntax) counts as the kept root (the target
   int_param_logical_imply needs it).
3. OPLIST: BinaryXnor joins the list.
4. LEAFFORM: an operand that is not a module parameter or a literal (enum
   value, package / `$unit` parameter, member access, element / range select,
   explicit cast, string parameter) abstains, and so does a root value that
   is a bare parameter reference (or a root conditional whose taken arm is
   one).

§ ovRefAbstains612v: the override path that substitutes an unreduced
parameter's initializer (`exprElabParamUnreduced`) abstains when the read
parameter is one the law kept.

Older laws: `elabParamOpLeafValueFold85`'s site is changed by the
implementer only (the shared-operation return under its own switch); with
R11U612_OFF every cell is the pristine bytes.

## Attack grid (held out: tools/drivers here; results grid.txt, grid_elabuhdm.txt, coverage.txt)

Axes, every one varied: the operator (all unary, arithmetic, shift,
comparison, equality, bitwise, logical, `?:` in condition / taken / untaken
arm, inside both sides, concatenation, replication, streaming, casts
`int'`/`8'`/`signed'`/`unsigned'`, `$clog2 $bits $size $signed $unsigned
$countones $onehot $isunknown`, min:typ:max, each wrapped around a kept
operator: OP, OP2, AS); the value / operand type (int, int unsigned,
integer, bit, logic 4/32/64/65, signed 8, real operands, x/z in `===` and
`==?`, enum constant, struct member, string, `$unit`, package, `$bits(T)`,
selects, unsized `'x`: AX t_*, OP3); the place (localparam, body parameter,
header default, child with literal / expression / parent-parameter
override, child default, override of an operand, two instances, program,
class, function-local, typedef / net range, generate if / for, variable
initializer, enum value, case item, default argument, interface, unread,
read in always_comb, read in a range, two parameters in one declaration,
other names: AX p_*); the readers (chain, bare chain, two readers, a reader
using P twice, reader plus continuous assignment, child override, generate,
`$bits`, `$clog2`, `?:` with P in condition / arm / operand, untyped, body
parameter, header, child with and without override, interface: AX r_*, OP2
r_*); `--elabuhdm` (16 cells, ELAB).

Invariants of this grid and the cell that flips each: one top module (p_child_*,
p_two_inst, p_iface_param, p_program, p_class); one file and `$unit` empty
(t_unit_imp); A, B declared together (p_sep_decl); names A/B/P (p_names);
P read by a continuous assignment (p_unread, p_always_read, p_range_read);
int value type (t_*); default mode (ELAB).

Totals (239 default cells + 16 elabuhdm, verified binary): pristine-right /
verified-wrong: 0; pristine EQ and verified EQ: 46 default + 1 elabuhdm (3 of
them implementer-NE: w_tern_else, w_tern_f twice); NE -> EQ 82 default (75 the
implementer's law, 7 the fixes) + 11 elabuhdm; implementer-EQ / verified-not-EQ: none
except the deliberate abstentions i24 / r_chain_bare (SN -> base NE) where the
SN came from a ref_obj golden lacks.

Coverage judged at the parameter's value object (held-out cells, 168
param-cells): golden keeps (operation or call) where the base folds in 90;
the verified binary writes golden's block in 60, an operation that differs
only in a pre-existing field in 4 (w_inside_imp, w_inside_rhs, w_repl_ceq:
the definition listing's replication-count / operand parent, base the same;
r_chain_bare: P's typespec, golden restamped by the shared bare reader),
abstains (base bytes) in 26. Golden folds in 58: unchanged in 57, moved to
golden in 1. Moved away: 0.

Switch-off identity: R11U612_OFF on all 255 cells = pristine bytes (255/255);
R11V612_OFF = the implementer's bytes (255/255).

## Predicted movers (written before the gate)

- probe: v11u401repro/cases/LE/vs02_param NOT_EQUAL -> EQUAL; only-fresh 88
  (23 r11u612repro + 65 v11u612repro, all EQUAL).
- uhdm2rtlil: int_param_logical_imply default and testflags -> EQUAL.
- surelog: none. svtests: none.

## Residues (tools/probe/v11u612repro/cases, base bytes unless named)

Ranked by the cells they hold: leaf forms the folds do not fold (8 cells),
calls golden keeps or folds (8), bare readers sharing P's operation (3),
overrides reading a kept parameter (2), conditions holding the operator (2),
casts (2), unary `+` (1), generate-block readers (r_gen, gen abstention of
the implementer), parenthesized arms (assoc_paren_r, assoc_ceq_bare: SN in
the base, unchanged).

## Gate (verified binary, `--corpus "probe surelog uhdm2rtlil svtests"`, exit 0)

    probe:      regressions=0 conversions=1 changes=0 only-fresh=88 only-committed=0
    surelog:    regressions=0 conversions=0 changes=0 only-fresh=0 only-committed=0
    uhdm2rtlil: regressions=0 conversions=2 changes=0 only-fresh=0 only-committed=0
    svtests:    regressions=0 conversions=0 changes=0

Conversions: v11u401repro/cases/LE/vs02_param NOT_EQUAL -> EQUAL;
int_param_logical_imply default and testflags CMP_NOTEQUAL -> CMP_EQUAL; the
88 fresh rows EQUAL. Exactly the prediction.

## Run-to-run instability (reported for pass 608)

Byte comparison of this gate against the implementer's gate: surelog 0 of
1200 databases differ, uhdm2rtlil 1 of 3100 (lrm_nested_module default,
CMP_EQUAL in both), probe 12 of 42123 outside the pass's cases
(r11u159verify ps/s02, v11u307 VR/vr10, r11u307 NR/r09 NR/r26, v11u307
VD/vd23, v11u295 VN/vn04, v11u297 VN/vn02, v11u291 VA/va06, r11u199verify
N/n03, v11u298 VN/vn12, v11u232 NX/nx08, r11u297 NM/m10). Each rerun alone
(verified x3, verified with R11U612_OFF x3, pristine x1) gives this gate's
bytes; the implementer's gate holds the outlier. Same file size, uhdm-dump
identical, first differing byte early in the file (2218, 2970, 3518):
serialization order, not content, and not this law.
The 11 cases of the implementer's off-scan: stable over 16 runs each (law on
and off), equal to the implementer's gate.

## Landing check (master, land-change 1a)

The landing binary (the verified patch on the head after pass 609)
against the head, judged at golden.

The 28 cases of the B lines of `CLAUSES`: every pair holds. The kept
side is strictly EQUAL where the head was not (17 cases), the folding
side is byte-unchanged (8 EQUAL on both, 3 not equal on both for
other differences: `IM/i19_lp_eq`, `AS/assoc_paren_r`,
`OP2/w_clog2_imp2`); `AX/r_bits` moves toward golden (P keeps its
operation, the reader through `$bits` abstains).

24 held-out cells from another template (`cases/landing/`:
configuration parameters of a design, not the operator grid: an enable
implication, a mode matched with `===`, `==?` and `!==` against `x`
digits, a power-of-two check, a vector XNOR, children with overrides,
an interface, a package, the readers of such a parameter):

| | cells |
|---|---|
| not equal on the head, strictly EQUAL now | 16 (c01 to c08, c11, c14, c17 to c20, c22, c24) |
| EQUAL on both (unary `~^` reduction folds: not the law's operator) | 1 (c23) |
| byte-unchanged, the law abstains | 4 (c09 package, c10 operator in a condition, c13 range bound, c16 enum operands) |
| nearer golden, not equal | 3 (c12, c15, c21) |
| farther from golden | 0 |

The three nearer cells, read by object:

- c12, a generate `if` over a parameter whose value is `A === B`:
  the parameter is golden's operation now. What stays is not this
  law's: golden elaborates the `else` branch (the condition it cannot
  reduce reads as false), we elaborate the branch slang takes.
- c15, the parameter passed to a child (`leaf #(.X(P))`): P is
  golden's operation now; the child's X stays the base's constant
  where golden copies the operation at the actual's span
  (§ ovRefAbstains612v, the residue the verifier named).
- c21, two kept operators in a concatenation
  (`{A === B, A !== B}`): both operations are written with golden's
  operands. In the elaborated copy golden marks the concatenation
  `vpiReordered` and lists the operands in reverse; we list them in
  source order.

Residues for a later pass: the generate branch golden takes over an
unreduced condition (c12), the reordered concatenation (c21).

### The landing gate

Exit 0, `regressions=0` in the five stages, the movers the verifier
predicted and no other: int_param_logical_imply to EQUAL (both modes),
`v11u401repro/cases/LE/vs02_param` to EQUAL, 88 new probe cases, all
EQUAL. No sv-tests row and no downstream verdict moves.

Bytes against the control sweep: no database of the Surelog suite
moves; in uhdm2rtlil and the downstream stage only
int_param_logical_imply. The sv-tests stage keeps the databases of its
open rows; each differs in bytes from the control sweep's and each
reads strictly equal to it with the same size (38 compared by content,
the largest one left out): the order of serialization, not content.
