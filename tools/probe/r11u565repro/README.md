# r11u565repro — how Surelog v1.92 writes a `$unit::` reference

Implementer pass 565 on the matrix slang v12.2, Surelog and UHDM v1.92,
uhdm2rtlil v0.71. No independent verifier has run on this pass yet.

Direction in every diff below: LHS, `-`, golden = Surelog; RHS, `+` = ours.

## The question

Pass 560 left the `$unit::` group open (its README, US/us01..us04): Surelog
UnitScopeReferences and uhdm2rtlil lrm_unit_scope (the same source as
tools/probe/r11u560repro/cases/US/us01_unit_scope), both modes, read
CMP_NOTEQUAL. Surelog v1.92 (commit c7ac0a6abe) carries a local change that
resolves `$unit::name`; the shapes it leaves are not the bare name's shapes.

## Verdict

Five laws, all in pass 565. The four target rows convert (filter runs on the
frozen binary: Surelog UnitScopeReferences default and testflags,
uhdm2rtlil lrm_unit_scope default and testflags, CMP_NOTEQUAL -> CMP_EQUAL,
regressions=0). Grid: 34 cases move NOT_EQUAL/STRICT_NOTEQUAL -> STRICT_EQUAL,
no case moves away from golden, every control holds.

| Law | Switch | Surelog v1.92 source | Rule |
|---|---|---|---|
| `§ unitScopedValueRefBare565` | `R11U565_UNITREF_OFF` | CompileExpression.cpp:7029-7033 (`unitScope && !List_of_arguments` returns `compileExpression(Class_scope_name)`), :7260-7290 (the empty-select arm that mints the ref_obj) | a `$unit::name` read of a parameter or variable in a statement, a continuous assignment or a variable initializer is a ref_obj named and full-named with the bare name, spanning the bare identifier, with no vpiActual |
| `§ unitScopedCallReparents565` | `R11U565_UNITCALL_OFF` | CompileExpression.cpp:7034-7053 (lookup by the bare name, `tf->VpiParent(call)` at :7050, `populateCoreMembers(Class_type_name, ...)` at :7052) | a `$unit::f(...)` call spans the `$unit` token, and the LAST compiled such call becomes the `$unit` subroutine's vpiParent: its full name and those of its owned objects are recomputed through the call (UHDM ComputeFullName skips the call link, so `work@dut.f`) |
| `§ unitScopedTypePortVar565` | `R11U565_UNITTYPEPORT_OFF` | NetlistElaboration.cpp:2179 (a paClass_scope type makes elabSignal's isNet false), CompileType.cpp:1653-1662 | a port typed `$unit::T` elaborates as a variable, as a `p::T` port does |
| `§ unitScopedTypeNoNetType565` | `R11U565_UNITTYPENT_OFF` | CompileType.cpp:1653-1662 (the `$unit` arm recurses on the bare name: no net type is attached) | a `$unit::T` port signal prints no vpiNetType |
| `§ unitScopedTypeVarAliasCopy565` | `R11U565_UNITVARCOPY_OFF` | CompileType.cpp:1653-1662 into compileDatastructureTypespec's SimpleType clone | an elaborated variable written `$unit::T` binds an aliased, uninstanced copy of the `$unit` typedef (Typedef_alias = the listing), where the bare spelling keeps the listing (port) or binds an unaliased copy (body variable) |

The call law's order of compilation, measured on the UC grid: the
compilation unit's own subroutines first; then module, interface and
program definitions sorted by name (uc08, uc09, uc13, uc20); within one
definition its subroutines before its items (uc18, uc19) and items in source
order (uc16, uc17). A candidate call inside a generate scope (compiled at
elaboration, last) or inside a package or class makes the law abstain for
that subroutine.

Each law alone, switched off on the w5 binary, breaks exactly the cases its
LAW file names (UNITREF: up01, up02, up06, up08, uv01, uv05; UNITCALL: the
18 UC cases; UNITTYPEPORT: ut01, ut07, ut09; UNITTYPENT and UNITVARCOPY: ut01,
ut02, ut06, ut07, ut09). No control breaks under any switch.

Switch-off identity: `R11U565_OFF=1` gives output byte-identical to the
pristine base binary on all 70 grid, US and AT/b05, b07 cases.

## Grid (pristine -> pass 565)

Cases under tests/probe/r11u565repro/cases (all STRICT_EQUAL on the pass
binary):

- UC (`§ unitScopedCallReparents565`): uc02..uc11, uc13, uc14, uc16..uc20,
  uc23 STRICT_NOTEQUAL -> STRICT_EQUAL; pk01_pkg_call_ctl EQUAL on both.
- UP (`§ unitScopedValueRefBare565`): up01, up02, up06, up08 NOT_EQUAL ->
  STRICT_EQUAL.
- UV: uv01, uv05 NOT_EQUAL -> STRICT_EQUAL; uv04_var_read_bare_ctl EQUAL on
  both.
- UT: ut01, ut02, ut06, ut07, ut09 NOT_EQUAL -> STRICT_EQUAL;
  ut04_cast_ctl, ut05_struct_port_ctl, the package controls pc01, pc02, pc04,
  pc06, pc07 and the bare controls ub01, ub02, ub07, ub08 EQUAL on both.

Residues and their controls under tools/probe/r11u565repro/cases (unchanged
verdict on both binaries; the laws abstain there):

- UC/uc12_generate, uc21_mod_and_gen: NOT_EQUAL, first object func_call (f)
  in the generate scope; the bare control uc26_generate_bare_ctl is
  NOT_EQUAL on pristine too (a generate-scope call is not modelled).
- UC/uc15_interface, uc22_iface_and_mod, uc24_iface_first_name: NOT_EQUAL,
  first object ref_typespec (work@dut.i.a) of the interface port; the bare
  control uc25_interface_bare_ctl is NOT_EQUAL on pristine too.
- UP/up03_param_localparam, up04_param_range: NOT_EQUAL, first object
  ref_obj (work@dut.$unit::K) / the range operation: in a constant
  expression Surelog's Constant_primary path (CompileExpression.cpp:4384,
  paClass_scope) writes `$unit::K` whole and unreduced, a different rule.
- UP/up05_param_alone, up07_param_call_arg, up09_param_var_init: NOT_EQUAL,
  elaborated constant-folding differences (first object a decompile or
  constant of the folded value).
- UV/uv02_var_write: NOT_EQUAL, ref_obj (work@dut.$unit::@@BAD_SYMBOL@@)
  (golden writes an unresolved lvalue).
- UV/uv03_var_bitsel: NOT_EQUAL, ref_obj (work@dut.$unit::uv) spanning the
  whole `$unit::uv` under a bit select.
- UT/ut03_net (`wire $unit::word_t w;`): NOT_EQUAL, logic_net (work@dut.w),
  the typespec span (golden 2:9-4:21); the package control pc03_net_ctl is
  NOT_EQUAL the same way. The net-type law abstains on a body net
  declaration.
- UT/ut08_func_arg: STRICT_NOTEQUAL on both, as its package control
  pc08_func_arg_ctl; ub03_net_bare_ctl STRICT_NOTEQUAL on both.

`output var word_t z` with a bare `$unit` typedef (and `inout`) has no golden:
Surelog v1.92 fails on it; those cases were dropped.

## Movers

Predicted (a `$unit::` grep over the gate's corpora, fence-filtered): the four
target rows; tests/probe/v11u561repro/cases/AT/b05, b07 (`$unit::C::new`, a
class scope; no law fires, no move); no sv-tests row. Observed on the full
gate (all five stages, exit 0, regressions=0 in each): the four target rows
convert (Surelog UnitScopeReferences and uhdm2rtlil lrm_unit_scope, default
and testflags, CMP_NOTEQUAL -> CMP_EQUAL) and nothing else of this pass
moves: every other CONVERSION and CHANGE line of the gate (probe 85
conversions, 5 changes, 163 only-fresh cases; Surelog DelayAssign; sv-tests
10) is a mover of the unpromoted passes 560 and 563, line for line the same
as in their own gates. b05 and b07 stay EQUAL.
