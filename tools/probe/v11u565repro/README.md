# v11u565repro — adversarial verification of pass 565 (`$unit::` references)

Verifier of r11u565repro on the matrix slang v12.2, Surelog and UHDM v1.92,
uhdm2rtlil v0.71. Direction everywhere: LHS, `-`, golden = Surelog; RHS,
`+` = ours.

## Verdict: ACCEPT-WITH-FIX

Every number of the implementer's README reproduces: the rebuilt patched
binary is byte-identical to the implementer's, its 42 probe cases read 34
moves (NOT_EQUAL or STRICT_NOTEQUAL -> STRICT_EQUAL) and 8 controls equal on
both binaries, the 19 residue cases keep their verdicts, and `R11U565_OFF=1`
is byte-identical to the pristine base on 131 cases (the implementer's, the
verifier's, UnitScopeReferences, lrm_unit_scope, v11u561 AT/b05 and b07).

No attack cell was pristine-right and patched-wrong as a whole database. But
three attacks showed the laws rewriting OBJECTS that pristine wrote the way
golden does, or claiming a rule Surelog does not apply, inside cells that are
not equal on either binary, and on a23 the law kept a cell from becoming
equal. Each is fixed by a switched narrowing (with `R11V565_OFF=1` the
verified binary is byte-identical to the implementer's on all 131 cases):

| Fix | Switch | Broke | Surelog v1.92 decode |
|---|---|---|---|
| `§ unitScopedCallElabAbstains565` | `R11V565_UNITCALLELAB_OFF` | a `$unit::f` call in a port connection, a parameter (value or override), a module variable's or net's initializer, or a program is compiled by Surelog at ELABORATION, after every definition, so it is "last": golden a21/a28 `function (work@dut.v.f)`, a25/a26 `work@dut.u.a.f`, a01/a29 `work@dut.p.f`, a31 `work@dut.f`, a23 (a call reduced away in a parameter override) `function (f)` with bare names. The law's rank (unit subroutines, then definitions by name, then source order) does not model that and reparented the subroutine to a definition-time call (a23: `work@c.f` where pristine wrote golden's `f`). | NetlistElaboration.cpp:1529 (port actuals), :2328 (sig->getDefaultValue()), DesignElaboration.cpp parameter values; CompileDesign.cpp:1737-1743 (programs compile after all modules). The law now abstains for a subroutine any such call names; the sites are found in the syntax (unitScopedCallElabSite565), since a folded parameter call is never emitted. |
| `§ unitScopedCallShadowSkips565` | `R11V565_UNITCALLSHADOW_OFF` | a `$unit::f` call written in a module that declares its own `f` or imports a package `f`: Surelog looks the call up by its BARE name from the component (getTaskFunc), binds the local or imported `f` and reparents THAT one; the `$unit` `f` stays a design listing with bare names (golden a33 `function (f)` beside `function (work@dut.f)`, a34 beside `function (p::f)`). The law reparented the unit `f` (`work@dut.f`). | CompileExpression.cpp:7037-7050. Such a call is no candidate (unitScopedCallShadowed565: the caller module/interface/program's tasks and functions, and its header or body imports of a package that declares the name). |
| (in `§ unitScopedValueRefBare565`'s context) | `R11V565_UNITREFCONST_OFF` | the constant_expression slots inside an expression: both bounds of `a[x:y]`, the width of `a[b+:w]` / `a[b-:w]`, the count of `'{N{...}}`. Golden writes `$unit::K` whole there (b01 `ref_obj (work@dut.a.$unit::K)`, b03/b19 width `work@dut.$unit::W`, b17 count), the same Constant_primary rule as the implementer's residue up03; the law wrote the bare `K`. The indexed BASE is an expression and keeps the law (golden b03/b19 `ref_obj (K)`). | SV3_1aParser.g4 constant_range, indexed_range (`expression part_select_op constant_expression`); CompileExpression.cpp:4384. Abstains there (pristine bytes). |

## What "last" means in Surelog (the call law's order)

Read from CompileDesign::compilation_ (CompileDesign.cpp:1714-1782) and
CompileModule::compile (CompileModule.cpp:175-180) and measured:
1. the compilation unit's own subroutines (FunctorCompileFileContent);
2. module and interface definitions in the definition map's (name) order
   (a16 `Zed`/`abc`, uc08/uc09); within one definition the FUNCTION and
   DEFINITION phases (subroutine bodies, parameters, data declarations) before
   the OTHER phase (continuous assignments, processes, assertions, instances)
   in source order (a14, a15, a24, a30, uc16-uc19);
3. programs (after every module: CompileDesign.cpp:1742);
4. classes (after programs), packages are compiled before all of these;
5. elaboration: port actuals, parameter values, signal initializers,
   generate scopes.
The law models 1-2; it abstains on 3 (program), 4 (class, package) and 5.
Measured but abstained, not modelled: a22 (a parameter declared before a
module function: golden picks the function, so parameters interleave with
subroutines in source order in the DEFINITION phase).

Multiple instances (a04), an uninstantiated second top (a05), nested calls
(a06, a07), a system-task argument (a08), recursion (a10), locals and a
typedef'd return and struct argument (a11), a bare call next to a `$unit::`
one (a18), a unit function declared after the module (a20), a statement-level
local initializer (a27), a task with a function argument (a35): golden equal.

## Attack grid (pristine / implementer / verified)

Cases under tests/probe/v11u565repro/cases (judged by the probe stage) and
residues under tools/probe/v11u565repro/cases. Driver: `grid.sh <out>
<case-dir>...` with `BINS="name=path ..."`.

- VC (call order, `§ unitScopedCallReparents565`): a04 a05 a06 a07 a08 a10
  a11 a16 a17 a18 a20 a24 a27 a30 a35: SNE / EQ / EQ.
- VE (`§ unitScopedCallElabAbstains565`): a23 SNE / SNE / EQ; a01 a21 a28 a29
  a31 SNE / SNE / SNE (the subroutine's names are pristine's again).
- VS (`§ unitScopedCallShadowSkips565`): a33 a34 SNE / SNE / SNE (the unit
  subroutine's names are golden's again; the residue is the call's binding).
- VR (`§ unitScopedValueRefBare565`): b02 (replication `{K{a}}`, Surelog's
  multiple_concatenation count is an expression) b04 b07 b08 b13 b14 b15 b16
  b20 NE or SNE / EQ / EQ; b06 NE / SNE / SNE.
- VT (type laws): c01 (inout) c04 (typedef of a typedef) c06 (non-ANSI)
  c11 (`$unit::T` next to bare `T`) NE / EQ / EQ; c02 (enum) c03
  (struct/union) c09 (parameter, cast) EQ on all three.

Residues (NE on all three binaries; first differing object):
- VC/a02, a25, a26, a32: port-connection call (abstained); a02/a32 also
  differ elsewhere (`ref_typespec` of the port actual).
- VC/a03, a22: parameter-initializer call (`func_call ($unit::f)` kept
  unreduced in golden's param_assign).
- VC/a09, a14, a15, a19: `ref_typespec (work@dut...)` of an operation
  operand in the elaborated view (not a pass-565 object; the subroutine's
  names equal golden).
- VC/a12 (SNE on all): a class method's call wins (`work@C::m::f`); the law
  abstains on a class.
- VR/b01, b03, b17, b19: constant slots (golden `$unit::K` whole), see above.
- VR/b05 (a `$unit::K` shadowed by a module localparam `K`): the elaborated
  bare ref gets a vpiActual golden does not write.
- VR/b09 (an enum member `$unit::RUN`), b12 (a net declaration initializer):
  golden bare, the law does not reach them (under-reach, pristine bytes).
- VR/b10 (`$clog2($unit::K)` folding), b18 (a size cast).
- VT/c05 (dimensions on a `$unit::T` port), c07 (golden `class_var` for a
  `$unit::T` local in a function or task), c08 (interface variable), c10 (two
  instances), c12 (signed and int typedefs), c13 (ref port).

Dropped (slang rejects a `$unit::` reference inside a package): a package
function calling `$unit::f`, a package function reading `$unit::K`, a
package variable typed `$unit::T`.

## Switch-off identity

- verified binary, `R11U565_OFF=1`: byte-identical to the pristine base on
  131 cases.
- verified binary, `R11V565_OFF=1`: byte-identical to the implementer's
  binary on the same 131 cases.

## Gate

One full gate (all five stages) on the verified binary; its numbers are in
the verifier's report to the master.
