# Pass 701 (r11u701repro): element clones of vector typedefs from other scopes; port-view import copies

Implementer pass on base d33621410 (Surelog / UHDM v1.96, uhdm2rtlil v0.71.4).
No independent verifier had run when this README was written.

## Table by cause (golden against the base, both modes)

Distances: `all` = object keys golden and ours do not share, `vis` = the same
with the parent left out of the key (default / testflags where they differ).
Rows whose bytes the final binary does not move keep their distances.

| target | before all/vis | after all/vis | verdict after | chain of causes the comparators read | taken |
|---|---|---|---|---|---|
| u iface_array_member_logic_elem | 58/38 | 12/2 | **STRICT_EQUAL both modes** | (1) uhdm-cmp: the port view's element `logic_var` of `T din [2]` binds a copy of `iamlp::T` with a TypedefAlias and a parent (golden: an unparented, unaliased clone per elaborated variable, Instance the package; 9 of them); (2) strict: the definition net's copies of `iamlp::T` share the listing's range and keep the typedef's end (golden: own range, end at the unpacked dimension); after both, nothing | (1) § tdElemElabCopyOtherScope701, (2) § pkgTdElemDefCloneOwnRange701 |
| u iface_member_packed_elem_select | 175/159 | 174/160 | **STRICT_EQUAL both modes** | strict only, one object: the ref_typespec of the import copy of a package pattern parameter in the port view `work@dut.iccm.iccm_mem_export` (golden: named by the view, parented at the operation; ours unnamed, unparented, law 131's walk); after it, nothing (the vis +1 is an unreached key) | § pvImpPatCopyRefNamed701 |
| s GenForIfaceLocalparamNestedGen | 72/54, 70/52 | same | NOT_EQUAL | (1) the port view `c.sub`'s param_assign `CFG`: golden's operation (14:45) is typed by `p::cfg_t` with a ref named `work@top.c.sub`, ours lists the operand operation (12:37) and an int-typed constant without the view's ref; (2) ours lists an extra parameter `BYT` in the view; (3) the `p::bus_t` struct copies (8 fewer); (4) the generate scope array `c.aligned` | no: port-view parameter copies of struct-valued localparams (694/689 ground) |
| u iface_port_elab_array_count | 136/128 | same | NOT_EQUAL | (1) the interface definition's typedef listing order (golden: the imports `p::cfg_t`, `p::hsk_t` first, then `req_t`); (2) `req_t`'s end stretched to the unpacked dimension of `req_s_dly` (14:34); (3) range objects shared across lines 12/14; (4) `bs.req` logic_var against golden's logic_net; (5) 22 missing `p::hsk_t` struct copies | no: interface-local struct listings and pattern-parameter copies (695's ground) |
| s PackedEnumArrayPattern | 142/142 | same | NOT_EQUAL | (1) a module parameter typed by a package typedef of a packed array of an enum: golden writes a per-parameter packed_array_typespec copy with alias, ours a logic_typespec; (2) the constant's value form (BIN with typespec against UINT); (3) 10 enum typespec copies | no: near pass 695's packed-array typedef face |
| u pattern_index_key_struct_array | 198/158 | same | NOT_EQUAL | (1) the definition view's parameter typespecs: `TBL` golden binds the struct array, ours a logic_typespec 15:14; `PKD` golden packed_array_typespec, ours int_typespec; (2) tagged_pattern refs named `.0` / `.1` | no (adjacent to pass 699) |
| u struct_alias_array_pattern | 196/194 | same | NOT_EQUAL | (1) the module's listing of `rule_t` (a struct_typespec with TypedefAlias to `pkg::xbar_rule_32_t`); (2) `AddrMap`'s typespec (golden `rule_t`, ours int / packed_array); (3) its rhs: golden operation (op 75) with tagged patterns, ours a constant | no: struct alias typedef listings |
| u func_unpacked_table_param | 198/142 | same | NOT_EQUAL | (1) the parameter typespec: golden the typedef's array_typespec `perm_lists_t` (8:11-8:47), ours an anonymous array_typespec at the declaration with an extra vpiSize; (2) the typedef's end (8:47 against 8:57); (3) constant refs; (4) a var_select in the generate block | no |
| u pkg_struct_param_default_const_function | 159/153 | same | NOT_EQUAL | (1) golden folds `Cfg.DataWidth` and the other continuous-assignment rhs to BIN constants with an int typespec, ours keeps the hier_path (an evaluator fold); (2) 6-7 missing struct copies | no |
| u pkg_param_cast_width | 282/212 | same | NOT_EQUAL | (1) the parameter listing's owning package (`sha3_pkg` against `kmac_pkg`); (2) operand parents, a missing vpiSize:256; (3) golden's ref_obj `kmac_pkg::AppCfgLcCtrl` where ours substitutes the pattern operation | no |
| u default_pattern_enum_elem_rows | 357/349 | same | NOT_EQUAL | (1) golden folds the enum-constant refs inside a package parameter's default pattern to INT constants of size 2, ours writes ref_obj (an evaluator fold); (2) many enum typespec copies | no |

The chains of the nine rows not taken were read off the dumps and the
comparators' first divergence of the base binary; their causes were not
removed in a scratch build (the three laws move no byte of them).

Shared cause: § tdElemElabCopyOtherScope701 and § pkgTdElemDefCloneOwnRange701
are the one cause of row 1; § pvImpPatCopyRefNamed701 the one cause of row 7.
None of the three reaches another target.

## Laws (all switched; `R11U701_OFF` gives the base bytes on the 50 grid cells, the 22 target runs and the one open mover)

- **§ tdElemElabCopyOtherScope701** (`R11U701_TDELEMSCOPE_OFF`, TypeEmit.cpp
  makeTypespec, with `ifaceElabElem701` set by ModuleEmit.cpp
  emitInterfaceInstance). Surelog's elabSignal hands every SimpleType element
  to elabTypespec (ElaborationStep.cpp:2087, CompileType.cpp:2580-2660), which
  clones the typedef's own logic_typespec when it has ranges whatever scope
  declares the typedef. So a `logic` vector typedef of a package (wildcard,
  explicit, header import; a qualified name in a generate block) or of
  `$unit`, the element of a fixed unpacked array variable of a module body or
  of its generate blocks, and a package, `$unit` or interface-local typedef
  of an interface array variable in the elaborated home and port views, bind
  a clone per elaborated variable: no Typedef_alias, no parent, Instance the
  package for a package typedef and none otherwise. Law 517 did this for a
  module typedef in its own module only. Abstains: `bit` (e09, i11), `reg`
  (e23), `var` (e24), a qualified spelling outside a generate block (e02,
  i03), a dynamic array (e28, not reached).
- **§ pkgTdElemDefCloneOwnRange701** (`R11U701_TDELEMDEFRANGE_OFF`,
  ModuleEmit.cpp materializeDefNetTs; TypeEmit.cpp LAW S's net half;
  `defRangeTs701` in LawState.h). The definition net of a variable declared
  over a package or `$unit` `logic` vector typedef binds a clone whose packed
  range is its OWN (parented at it, bounds the listing's constants) and whose
  end is the first unpacked dimension's when the declarator has one (fixed
  4:10, initialized 4:10, dynamic 4:9). The declaration's clone is shared
  with the elaborated element unless § tdElemElabCopyOtherScope701 fired for
  the declaration (`elabDetached701`): a shared clone is copied (unparented)
  for the net, an unshared one changes in place so every definition-side
  reference sees it (uhdm2rtlil typedef_packed_alias_elem_dyn_row_select,
  `$unit` `InsnPath icReadDataOut [2]`: golden 24:29); LAW S's net half moves
  the ranges to its re-qualified copy. Abstains: qualified spelling
  (golden binds the package's shared listing object, e02), `reg` (e23), an
  explicit net (e26).
- **§ pvImpPatCopyRefNamed701** (`R11U701_PVIMPPATREF_OFF`, ParamEmit.cpp,
  law 131's walk in drainShareDefParamTs). In an interface PORT view (an
  interface_inst without Parameters) the import copy of a package pattern
  parameter keeps a reference named by the view and parented at the copy's
  operation (golden P/p01, p09: `work@top.d.p`, `work@top.gb[i].d.p`); the
  home view and the module listings keep the unnamed one (p08). The copy's
  own reference is named in place; a shared one is replaced (as law 302).

Clauses, pairs and abstentions: `CLAUSES`. Cases: tests/probe/r11u701repro/cases
(E, L, P; 28 strictly equal), residues tools/probe/r11u701repro/cases (22).

## Grid (base -> final, golden distance all / vis; no cell gains a key above golden's and the base's count)

E (modules): e01 e04 e06 15->9 / 9->5 ... all STRICT_EQUAL: e01, e04, e05,
e06, e08, e11, e12, e17, e19, e20, e21, e22, e25 (converted), e03, e07, e13
(equal before and after). Residues: e02 (qualified, unchanged), e09 (bit,
unchanged), e10 (no range, unchanged), e14, e15, e16, e23, e26, e27
(unchanged), e18 (32 -> 5 bytes, STRICT_NOTEQUAL name: a gen-block definition
net), e24 (28 -> 4, STRICT_NOTEQUAL fullname as before), e28 (34 -> 3,
CMP: the dynamic array's elaborated element).

L (interfaces): i01, i02, i04, i05, i06, i07, i09 converted (and pass 696's
residues l1, l3, l5); i03 / l4 (qualified), i08 / l2 (scalar), i10, i11
unchanged.

P (port views): p01, p09 converted; p04, p08, p11 equal before and after;
p02, p03, p05, p06, p10 move one object each toward golden (other differences
stay), p07 unchanged.

## Predicted movers (before the gate)

Conversions: u iface_array_member_logic_elem and u iface_member_packed_elem_select,
both modes. Byte movers that stay open: any row with a package or `$unit`
`logic` vector typedef as the element of a module or interface unpacked array
variable, or an interface port view of an interface that imports a package
pattern parameter.

## Gate and content scan (measured)

Final gate (the final binary; stages probe, surelog, uhdm2rtlil) and the
first gate (the binary before the in-place arm) read the same: exit 0, `regressions=0` in
probe, surelog and uhdm2rtlil; conversions: the two target rows in both modes
(4) and probe v11u289repro/cases/VI/vi13_modport_iface_pkg (STRICT_NOTEQUAL
fullname -> EQUAL); 28 new probe cases EQUAL. The content scan against the
control read 82 pairs moved (the same 82 after both gates). 30 are rows EQUAL in both sweeps. Of the 23 open
pairs, the base binary rerun on each row's own command line gives the gate's
bytes for ibex_cs_registers, ibex_dummy_instr, ibex_if_stage, ibex_top,
ibex_top_tracing and prim_lfsr_perm (both modes): the control's bytes are not
the base binary's there (a `$error` / report-call string constant column, the
checkout path), not this pass. The Surelog UVM rows (MiniAmiq, Scoreboard,
SeqDriver, SimpleUVM, Tnoc) move by the checkout path in `__FILE__`
expansions: the final binary and the base binary on the control's own command
line write identical bytes. One open row is this pass's:
typedef_packed_alias_elem_dyn_row_select (both modes), all 34 -> 32, vis 28 ->
28, still NOT_EQUAL; that measurement led to the in-place arm above. Its
`InsnPath` objects: golden 7 unparented + 2, base 7 + 1 at the logic_var + 2,
final 9 + 2: the law splits the base's shared element/definition clone into
golden's two forms (the elaborated clone, the definition clone 9:9-24:29),
and the count stays above golden's by the base's two extra alias clones
under `LineT` (`typedef InsnPath [3:0] LineT`, the packed-array-of-typedef
ground of pass 695/648), which no law of this pass makes.

grid P p10: go 52 -> 53. The base's port-view operation held two references
(the copy's own, parented, and law 131's fresh unparented one); the law names
the copy's own in place, so the fresh unparented one, which matched one of
golden's unparented references by key, is no longer written.
