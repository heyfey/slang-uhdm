# Pass 719 (r11u719): `$unit` alias copies, class formals, scoped vector ports

## Chains by cause

| Row (suite) | Cause | Law / status | all/vis removed |
|---|---|---|---|
| ClassAliasScopeType (s) | a class struct typedef is moved by its own method's formal `input T driver[]` | § clsAggTfArgLastWriter719 | default 33/27 to 6/6 alone |
| ClassAliasScopeType (s) | the `$unit` alias `typedef MyBaseT::T alias_t` is a copy of the base listing at the base's span | § unitAliasTdAtBaseClone719 | default 33/27 to 31/25 alone |
| ClassAliasScopeType (s) | the `$unit` nettype `narrowTsum` over the struct is the same copy, and its net binds it | § unitAliasTdAtBaseClone719 (net binding) | together: 0/0 both modes |
| foreach_typeparam_packed_array_elems (u) | `input p::data_t [1:0] d` elaborates as a packed_array_var (logic_var element), ours a logic_net | § scopedVecTdPortPaVar719 | 66/58 to 20/20 alone |
| foreach_typeparam_packed_array_elems (u) | the scoped port's typespec has no location and its element binds the package listing (ours: located, a per-declaration clone) | § scopedVecTdPortTsShared719 | 66/58 to 48/40 alone; together 0/0 |
| foreach_typeparam_packed_array_elems (u) | (third) the elaborated var binds the per-variable named copy `data_t`, not the listing | part of § scopedVecTdPortPaVar719 | in the 20 above |
| StructParamPatternChildOverride (s) | (1) the type parameter `it_t = struct packed {logic [Cfg.XLEN-1:0] ...}`: golden types the child's `it_t INT` and refs with a folded logic_typespec; ours writes 3 extra anonymous struct copies whose member ranges keep `Cfg.XLEN-1` (hier_path) | not attempted | open |
| StructParamPatternChildOverride (s) | (2) `DefaultCfg`: golden has a parameter copy under an unparented param_assign with struct `cfg_pkg::cfg_t` copies at the references; ours one struct parented at the parameter | not attempted | open |
| StructParamPatternChildOverride (s) | (3) `import_typespec cfg_pkg`: golden unparented, ours parented at the module_inst (both views) | not attempted | open |
| typeparam_cast_in_genblock (u) | (1) a cast to a type parameter inside a generate-for: golden's ref is named `narrow_chan_t` and binds a per-cast copy of `pk::narrow_t` parented at the ref (5 copies: 15 members, 15 ranges, 30 constants); ours an unsupported_typespec | not attempted (laws 113, 121 territory, Surelog 56bd537501) | open |
| typeparam_cast_in_genblock (u) | (2) golden has two unparented `cont_assign` (32:12, `gen_o[i] = ...`) of the generate body that ours lacks | not attempted | open |
| typeparam_cast_in_genblock (u) | (3) the type parameter's default `logic` typespec: golden parented at the type_parameter, ours unparented | not attempted | open |
| LocalParamShadowsImport (s), local_param_shadows_import (u) | (1) the elaborated `CoproInstr` param_assign (dut 30:44, dec 32:59): golden writes the package value's expanded assignment pattern (tagged patterns, string member typespecs, per-pattern struct copies of copro_t and resp_t); ours a reference or folded constant; most of the 456 | not attempted | open |
| LocalParamShadowsImport, local_param_shadows_import | (2) `NbInstr = p::NbCompInstr`: golden a parameter copy under an unparented param_assign; ours the parameter at the module_inst | not attempted | open |
| LocalParamShadowsImport, local_param_shadows_import | (3) `import_typespec p` parent (as above) and the type parameter's struct parented at the type_parameter | not attempted | open |

The three last rows' chains are decoded from the object keys of the
golden/ours pair (all of the listed keys belong to the named cause); no
scratch build removing each of them was made in this pass.

## Distances (all= / vis=, idlist keys)

| Row | mode | before | after |
|---|---|---|---|
| ClassAliasScopeType | default | 33/27 | 0/0 STRICT_EQUAL |
| ClassAliasScopeType | testflags | 35/29 | 0/0 STRICT_EQUAL |
| foreach_typeparam_packed_array_elems | default | 66/58 | 0/0 STRICT_EQUAL |
| foreach_typeparam_packed_array_elems | testflags | 66/58 | 0/0 STRICT_EQUAL |
| StructParamPatternChildOverride | both | 103/87 | 103/87 |
| typeparam_cast_in_genblock | both | 113/109 | 113/109 |
| LocalParamShadowsImport | default / testflags | 456/428, 481/455 | unchanged |
| local_param_shadows_import | both | 456/428 | 456/428 |

## Laws

- § unitAliasTdAtBaseClone719 (`R11U719_UNITALIASTD_OFF`, UhdmExporter.cpp
  design-final sync, ModuleEmit.cpp net binding). A `$unit` typedef whose
  written type names a struct or union typedef (an alias), and a `$unit`
  user nettype over one, is in golden a `clone_tree` of the immediate
  target's listing (a package typedef: its elaborated listing): the base's
  span, a vpiTypedefAlias reference bound to the base, the base's instance;
  member references named `alias.member`, a named member type its own copy
  (§ aliasCloneMemberTdClone690's). Every net of the nettype binds the copy
  in both views.
- § clsAggTfArgLastWriter719 (`R11U719_CLSAGGARG_OFF`, UhdmExporter.cpp,
  the pass-146 writer machinery). A struct or union typedef declared in a
  class and written as a formal of one of that class's own methods is moved
  to the last such formal (Surelog compileTfPortList's populateCoreMembers on
  the shared object), as law 146 does for a package typedef. A formal of
  another class (derived, nested, `Base::T` elsewhere) is not a writer.
- § scopedVecTdPortPaVar719 (`R11U719_SCOPEDVECPORT_OFF`, ModuleEmit.cpp
  port arm). The scoped-spelling variable rule of law 77 with written packed
  dims: `pkg::T [d] x`, T a package vector typedef, elaborates as the
  packed_array_var the body declaration of the same spelling gives
  (emitVectorTypedefArrayVar).
- § scopedVecTdPortTsShared719 (`R11U719_SCOPEDVECPORTTS_OFF`,
  TypeEmit.cpp). The same port's wrapper typespec, both views: no location,
  its element the package listing (law 18's per-declaration clone is not
  made).

Pairs and abstentions: `CLAUSES`. With the four switches off the binary
writes the base's bytes on every cell of the grids (83 cells, both modes).

## Grids

`tests/probe/r11u719repro/cases` (58 cases, STRICT_EQUAL in both modes):
A (class and nettype aliases), B (class formals), D (`$unit` aliases),
E (scoped vector ports). 43 of them were not equal on the base.
Residues in `tools/probe/r11u719repro/cases` (25 cells, none worse than the
base): D d04 d13 d17 (packed alias binding), d14 d20 d21 d22 d24, B b14 c01
c03 c04 c06, E e11 e13 e15 e16 e17 e18 e19, F f01-f05 (the
typeparam_cast_in_genblock decode; f02 and f04 are the equal controls).

## Gate

Predicted movers: ClassAliasScopeType (Surelog, both modes) and
foreach_typeparam_packed_array_elems (uhdm2rtlil, both modes) convert;
other rows with a `$unit` struct alias or nettype, a class struct typedef
written as a method formal, or a `pkg::T [d]` vector port may move in
content (listed by the content scan below).

No independent verifier ran in this pass (implementer only).
