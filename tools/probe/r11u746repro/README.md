# Pass 746 (implementer): the Rggen row

Target: the Rggen row of the Surelog suite. On base 8333cafb5 it read
CMP_NOTEQUAL in both modes and stood 5043 object keys from golden in
default mode (3197 only in golden, 1846 only in ours); 8421 in testflags.
No independent verifier ran in this pass; the verify-pass is the master's.

| mode | base | pass 746 |
|---|---|---|
| default | CMP_NOTEQUAL, 5043 keys (name and type, no parent) | STRICT_EQUAL, 324387 objects, 4791 keys |
| testflags (`--elabuhdm`) | CMP_NOTEQUAL, 8421 keys | STRICT_EQUAL, 582541 objects, 4669 keys |

The keys that stay are objects neither comparator reaches (unreached copies
of parameters and typespecs on both sides; collection is on).

## Chain of divergences

| # | first divergence | cause | law |
|---|---|---|---|
| 1 | `rggen_or_reducer.sv:30:22`, the `list_index += 1` literal: golden `UINT:1`, ours `0` | Surelog v1.96 copies a compound assignment's Rhs constant before writing (UHDM templates/ExprEval.cpp:7795, chipsalliance/Surelog#4214): the saturated literal of compoundLitWriteBackSat2 and the array of satArrArgFirstElem5 are no longer written | § compoundLitKept746 |
| 2 | default: `u_mux.g.u_reducer.g_reduce`, ours the else arm, golden the if arm; testflags: a range `66:10`, golden `INT:0`, ours `INT:6` | the poison clause of genIfUnvaluedFuncParam7: under v1.96 a single-index select of a function's formal or local is read under comparisons (get_next_n's `sub_n_list[i] != 0`) | § genIfPoisonBitwise746 |
| 3 | testflags only, `depth` at the 388228th object: the param_assigns of the port view `register_if` that the hier_path `register_if.address` reaches (u_decoder's `i_address`) bind 15 parameter copies golden does not have | law 164 shared the first view's minted Lhs copy and left the later views' copies; UHDM's elaborator clone of the hier_path's view bound one of them | § pvLhsDefParam746 |

## Laws

- **§ compoundLitKept746** (UhdmExporter.cpp, `R11U746_COMPOUNDLITKEPT_OFF`):
  the compound write-back pre-pass still runs for its other products, its
  literal and array values are dropped. Grid C (one, two and three
  instances, a generate scope) and the real or_reducer at N=2, 20, 25, two
  instances and Rggen's own multiplicity: golden keeps `UINT:1` in every
  cell.
- **§ genIfPoisonBitwise746** (ParamEmit.cpp, `R11U746_GENIFPOISON_OFF`,
  state `bitwiseFormals746` in LawState.h): the v1.96 poison set. Still
  poisons: a part-select or indexed part-select of an element, a select
  with two indices (pass 573's v1.92 set), `~^` with a select operand, and a
  formal's single-index select as a direct operand of `&`, `|`, `^` when
  the call passes a parameter written as an assignment pattern or a
  replication. No longer poisons: every other operator, a local under `&`,
  and a formal under `&` whose argument is a parameter written as a
  concatenation, `'0` or a function call, or a literal written in the call.
  Grid P (36 equal cases under tests/probe, 12 evidence cases under
  `cases/P` here that keep other open divergences of a packed
  pattern-valued parameter or of `~^`).
- **§ pvLhsDefParam746** (ModuleEmit.cpp beside law 164,
  `R11U746_PVDEFLHS_OFF`): the Lhs of a definition-named port-view
  param_assign is the definition listing's own parameter (golden: no
  parameter of that name under any view). Grid V, testflags mode: the base
  diverges in v01 (generate scope, an array-port receiver), v04 (named
  instance), v06 (plain interface port), v07 (three receivers), v08 (no
  package); v02 (no generate scope) and v03 (no array-port receiver) were
  already equal; all seven are STRICT_EQUAL with the law, in both modes.
  Abstains when the definition holds no parameter of the name or the
  values differ (not reached on the grid or on Rggen; 685 firings on
  Rggen).

Clause table: `CLAUSES`.

## Switch-off identity

`R11U746_OFF=1` and the three switches together give the base's bytes on
Rggen in both modes (md5 equal to the base binary's databases).

## Residues

- the poisoning side of the `&` argument boundary (`cases/P/f1_pat_and`,
  `h3_repl_and`, `h5_pat_or`) and `cases/P/p_xnor` keep their arm right and
  another divergence: the instance value of a packed parameter written as
  an assignment pattern (golden keeps the operation), not this pass's
  ground.
- r10vrgg5repro `v3_retlast`, `v4_single`, `v8_postzero`: the literal now
  matches golden; they keep a ref_typespec divergence of their own.

## Predicted movers (before the gate)

- Surelog suite: Rggen default and testflags CMP_NOTEQUAL -> EQUAL.
- probe: r10rgg6repro/cells/rec_p2_n4_yes_typed_param,
  r10rgg7repro/cells/m_sat_13x, r10rgg7repro/cells/p_noarg_n8 NOT_EQUAL ->
  EQUAL; r11u130repro/grid/g6/p13_struct_param_const one fullname
  difference fewer.
- uhdm2rtlil: none.
