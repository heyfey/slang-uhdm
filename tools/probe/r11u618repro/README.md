# Pass 618 (r11u618repro): the type link golden gives a constant or an operation

Implementer pass. Base: the head of
`dev/slang-v12.2-surelog-v1.95-uhdm-v1.95-uhdm2rtlil-v0.71.3` (pass 615
landed). No independent verifier has run yet (pass 618's verifier follows).

Target: census heads 4, 6 and 19 (a `ref_typespec` golden gives a constant or
an operation and ours lacks), 17 tests / 34 rows.  Direction in every diff:
LHS / `-` / golden = Surelog; RHS / `+` = ours.

## 1. Census by cause (base binary)

Each row was rerun on the base binary and read against golden (uhdm-cmp's
first divergence, both dumps with paths normalised).  Grouped by what golden
does at the first differing object.

| cause | rows (d = default, t = testflags) | first divergence (golden) | this pass |
|---|---|---|---|
| A. an elaborated parameter value kept as an OPERATION, parameter of a type other than an integer atom (real, packed vector / struct / union, unpacked struct): Surelog stamps the parameter's typespec on any kept operation | DivByZeroWarning d/t (`parameter real p = 1.0/0.0`), iface_struct_field_param_width d/t (an unpacked struct parameter) | `operation` of the elab `param_assign` carries `ref_typespec` -> the parameter's typespec; ours none | § elabParamOpTsAnyType618; DivByZeroWarning also needs § realOperandKeepsText618 (its operands' decompile `1.0` / `0.0`, ours `1.000000`): 4 rows EQUAL |
| A'. the no-substitution mode's override kept as an operation of any operator | NoParamSubs t (`.P(~X)`) | `vpiBitNegOp` typed by P's `logic_typespec`; ours untyped (only an assignment pattern was typed) | § noSubstOpTsAnyOp618: EQUAL |
| F. a package typedef bound reading an imported COMPUTED package parameter (pass 570's residue F) | param_shadows_wildcard_import d/t | the substituted bound constant typed by the parameter's int_typespec; ours untyped (only a literal initializer registered one) | § foreignPkgBoundComputedTs618: the link lands; the rows stay open on the next object (residue R1) |
| C/D. a member typespec UHDM's `hierarchicalSelector` (ExprEval.cpp:4090-4220) stamps on pattern elements / struct member constants | GenForStructParamBound d/t, genloop_inst_no_override_pkg_param_child d/t, BlackBePipeInt d/t | constant `paddr_width: 56` typed by the member's integer_typespec; ours untyped | residue R2 |
| E. a constant function's folded return (the Emu497 replay stops at a loop condition reading a package parameter) | const_func_case_chain d/t | the function's evaluated return constant typed; ours none | residue R3 (evaluation) |
| an operation typed by a function return's `bit_typespec` | Tnoc d/t | as left | residue R3 (evaluation) |
| a case item reading an imported package parameter of concatenation init: golden SHARES the param_assign's Rhs constant (typed) | ibex_tracer d/t | the shared constant, typed | residue R4 (object sharing, pass 617's ground) |
| `'{default: P}` substitutes the parameter's operation: golden's def-view operation carries an unparented `ref_typespec` the substitution mutates | array2d_enum_struct_row_default d/t, array_default_struct_enum_member d/t, array_elem_field_write_whole_default d/t | as left | residue R4 (expression substitution, pass 617) |
| the outer cast operation (op 67) is missing | CastAssignmentPattern d/t | structural | residue R5 |
| an interface port's view (`work@top.c.sub`) param_assign through nested generates | GenForIfaceLocalparamNestedGen d/t | as left | residue R5 |
| the no-substitution package param_assign's pattern operation: golden types the `aes_pkg::ctrl_reg_t` pattern in the module copy | ParamNoSubst t | `ref_typespec (work@aes_core)` on the assignment pattern `operation` | residue R5 (not reached) |
| golden's location-less `logic_typespec` on a 2-D packed value | packed_param_ascending_inner_select d/t | as left | residue R5 |

## 2. The laws

### § elabParamOpTsAnyType618 (R11U618_ELABOPTSANY_OFF)

Site: `src/ParamEmit.cpp`, the elab-view operation stamp of an instance's
parameter value (the `rtOp9` arm).  Surelog `DesignElaboration.cpp:2938-2962`:
when the elaborated value of a parameter stays an operation,
`if (p) if (ts = p->getTypespec()) ... op->Typespec()->Actual_typespec(ts)`
(not for an unsupported typespec): every type.  The arm kept the integer atoms
only.  It now also takes a parameter typed `real`, any packed vector (logic,
bit, 2-D, signed, implicit with a range or a signing, a typedef), a packed
struct or union, and an unpacked struct.  The typespec is the parameter's own
(the shared definition typespec, bound by the pendingParamTs drain).

Abstentions: an untyped parameter (golden has no typespec to stamp); a
floating type written other than `real` (shortreal, realtime, a typedef of
real: our typespec object is a `real_typespec` where golden's is
`short_real_typespec` / `time_typespec` / the named typedef: those are type
emission's, not this link's).

### § realOperandKeepsText618 (R11U618_REALOPNDTEXT_OFF)

Site: `src/ExprEmit.cpp`, `RealLiteral`.  A real literal in an elab parameter
initializer decompiles in the `%f` form; an OPERAND of an operation the
elaborated value keeps (`1.0/0.0`) is compiled, never folded, and golden keeps
its source text (`vpiDecompile:1.0`, `0.0`).  Surfaced by the law above
(DivByZeroWarning's next object).

### § noSubstOpTsAnyOp618 (R11U618_NOSUBSTOPTS_OFF)

Site: `src/ParamEmit.cpp`, the `--disable-feature=parametersubstitution`
block.  The same Surelog rule in the no-substitution mode: the override kept
as an operation is typed by the parameter's typespec whatever the operator;
the existing arm typed an assignment pattern only.  It abstains when the
parameter's packed range names another parameter (`bit [size-1:0] P`): golden
types the operation there as well, but our typespec's range reference is bound
to an instance parameter golden leaves unbound, so the link would publish an
object golden lacks (the gate's first run read the surelog suite's
ParamComplexVerilator testflags move away; cases/NS ns12 ns13 ns15).  The probe stage runs the
default mode only, so its cells are `cases/NS`, judged by `nsgrid.sh` (here).

### § foreignPkgBoundComputedTs618 (R11U618_PKGBOUNDCOMPTS_OFF)

Site: `src/TypeEmit.cpp`, the foreign-package typedef bound substitution (the
`pkgTsParam9 && pkgTsForeign9` arm).  The substituted constant carries the
source parameter's typespec whatever its initializer; a computed one
(`$clog2(N)`, `N >> 7`, `4 + 6`, `N`) registered no `pkgParamConst` entry and
went out untyped.  Typed parameter: bind the parameter object's typespec.
Untyped (no range, no signing): a fresh instance-less `int_typespec` spanning
the declaration (the shape § modStructMemberPkgSubst9 mints).

The clause table is `CLAUSES` here.

## 3. Grid (cases under `tests/probe/r11u618repro/cases` read EQUAL; residues under `cases` here)

| grid | varies | base | this pass |
|---|---|---|---|
| OT (27 cells) | type: real, shortreal, realtime, typedef real, untyped, logic/bit vector, `[3:0]` implicit, `signed` implicit, logic signed, 2-D packed, integer, typedef vector, packed struct, packed union, unpacked struct; form: `/`, unary minus, sized operands, folded; place: module body, port-list parameter, localparam, generate block, interface, package, module instantiated twice with an override | 21 NOT_EQUAL | 19 EQUAL (ot01 02 04-10 13-17 19 21 26 27, ot11 equal before); open: ot03 ot18 ot25 (abstentions, type kind), ot20 (generate block site), ot22 (package: golden none either), ot12 (golden folds: pass 617), ot23 (unpacked struct: link lands, tagged-pattern typespecs open) |
| PB (19 cells) | initializer: literal, `$clog2`, shift, sum, reference; source type: int, int unsigned, integer, logic/bit [7:0], untyped, signed / ranged untyped; import: wildcard, explicit, qualified `p::W`; use: bound, `W + 0`, `2*W`, packed struct member, package localparam range | 14 NOT_EQUAL | 15 EQUAL (pb01 03 05 11 equal before); open: pb12 pb13 (signed / ranged untyped), pb18 (another site) |
| NS (16 cells, `nsgrid.sh`, no-substitution mode) | operator `~ & +` and concatenation, plain reference, literal source, target type int / bit / logic / untyped, a literal range or a range naming a sibling parameter (overridden or not), default operations | 12 NOT_EQUAL | 13 EQUAL; open: ns12 ns13 ns15 (range naming a parameter: abstention) |
| OK (5 cells) | string concat, unpacked array, enum cast, unpacked struct with a real member, concatenation | | unchanged except k4 (closer, still open on member patterns) |

Every cell was checked for an added object: no cell of this pass's binary has
an object (kind, location, parent kind) that neither golden nor the base has,
except ot12, where the link lands on our operation and golden's is on its
folded constant (pass 617's ground).  With `R11U618_OFF=1` the binary's dumps
are the base's bytes on the cells and the target rows tried.

## 4. Predicted movers

Conversions: surelog DivByZeroWarning d/t, NoParamSubs t;
uhdm2rtlil iface_struct_field_param_width d/t; the new probe cases.
No regression expected.

A first gate on an earlier binary (without § noSubstOpTsAnyOp618's range
abstention) read exactly these conversions, the 33 new probe cases EQUAL and
one regression: the surelog suite's ParamComplexVerilator testflags (`bit
[size-1:0] init` overridden with `{init_val}`: the linked typespec published
the instance parameter its range reference was bound to).  The abstention
was added and the gate run again on the final binary.

## 5. Residues

| residue | cause | rows |
|---|---|---|
| R1 | Surelog re-binds a wildcard-imported package parameter's param_assign onto the module's own same-named parameter (value 10 where ours keeps the module's 9): not a type link | param_shadows_wildcard_import d/t (2) |
| R2 | `hierarchicalSelector` stamps the member's typespec on pattern elements and member constants | GenForStructParamBound, genloop_inst_no_override_pkg_param_child, BlackBePipeInt (6) |
| R3 | evaluated function returns (Emu497 replay stops at a package-parameter loop condition) | const_func_case_chain, Tnoc (4) |
| R4 | object sharing / expression substitution (pass 617) | ibex_tracer, array2d_enum_struct_row_default, array_default_struct_enum_member, array_elem_field_write_whole_default (8) |
| R5 | structural singletons | CastAssignmentPattern (2), GenForIfaceLocalparamNestedGen (2), ParamNoSubst t (1), packed_param_ascending_inner_select (2) |

## 6. Gate and content scan (final binary)

`tests/sweep.sh --corpus "probe surelog uhdm2rtlil"`, exit 0: probe
regressions=0 (the 33 new cases EQUAL, only-fresh), surelog regressions=0
conversions=3 (DivByZeroWarning d/t, NoParamSubs t), uhdm2rtlil regressions=0
conversions=2 (iface_struct_field_param_width d/t): the prediction exactly.
The sv-tests and downstream stages were not run (no sv-tests row was in the
target; the master's landing gate runs every stage).

Content scan against the control sweep of the base: 85 databases moved.
33 are the new probe cases; 5 are the conversions; 2 are
param_shadows_wildcard_import d/t (open: the link lands, the first divergence
moves to residue R1).  The other 45 are the checkout's path, not content: the
control was swept in another checkout, and a `__FILE__` string constant
(its value, size and the columns after it) carries the path: the ibex and
prim rows of uhdm2rtlil (36, zero differing lines once the path, its columns
and sizes are normalised), the UVM rows of the surelog suite (SimpleUVM,
Scoreboard, MiniAmiq, SeqDriver: the differing objects are the path strings),
ApbSlave d/t (columns of a macro line; STRICT_EQUAL to golden) and Tnoc d/t
(raw bytes only, strictly equal).
