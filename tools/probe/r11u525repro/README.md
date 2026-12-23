# r11u525: the `vpiNetType` of package-struct signals, `var` declarations and module typedef chains

Base 05e128883 (v1.88 matrix, passes 494 to 523 landed). The pass started on 020eec0c1 and was rebased
onto 05e128883 when pass 523 landed. Pass 523's source is byte-identical to the verified patch the pass
first ran on. LHS / `-` = golden (Surelog v1.88), RHS / `+` = ours. This is the implementer pass. No
independent verifier has run yet. Measurements compare the law binary against pristine 05e128883, and the
rows are read against the control sweep /tmp/int523.

## Cluster

The rows whose first difference is `|vpiNetType` on a net: BitsSelectedMember (Surelog suite),
array2d_row_default_elem_write, array_default_struct_pattern, bits_pkg_typedef_alias,
comb_member_write_genscope_temp, lrm_unit_scope, lrm_var_keyword, packed_struct_array_member_read,
struct_array_elem_field_read and typed_net_packed_struct_array (uhdm2rtlil), in both modes. Two more
rows come from the module typedef chains that passes 510 and 524 left: typaram_typedef_2d and
typaram_pav_dims. At the base all of them were still CMP_NOTEQUAL. Pass 523 moved none of them.

## The laws

| law | switch | site | rule (Surelog source) |
|---|---|---|---|
| § pkgStructUnpackedWire525 | R11U525_PKGUNPWIRE_OFF | src/EmitHelpers.h; ModuleEmit def-view net listing; TypeEmit emitArrayNet element | `bindStructInPackage` (DesignCompile/ElaborationStep.cpp:1288-1301, reached from the Class_scope arm :1430-1440) sets the SIGNAL type to paNetType_Wire when `pkg::T` is a Struct whose `isNet()` holds (Design/Struct.cpp:44-63). writeNets (UhdmWriter.cpp:897) and elabSignal (`netKeyword ?: sig->getType()`) read that type. So an unpacked array of a flat package struct prints vpiNetType 1, both on the definition net and on the element struct_net of the elaborated array_net. |
| § pkgStructAliasNoWire525 | R11U525_PKGALIASNOWIRE_OFF | same sites + the elaborated pkg-struct arms | A package typedef written over a type name (`typedef base_t alias_t;`) is compiled to a DummyType that already has its typespec (CompileHelper.cpp:1026-1038). bindTypedefs_ never rebinds it (ElaborationStep.cpp:195-200, `noTypespec` false), so `getActual()` is not a Struct and no wire tag is printed. |
| § genPkgStructWire525 | R11U525_GENPKGWIRE_OFF | ModuleEmit emitGenScopes struct_net | The same Signal tag on a generate-block local written `pkg::T`, which is bound by the same bindPortType_ (DesignElaboration.cpp:2884). |
| § genStructNetOwnRefUnbound525 | R11U525_GENSTRUCTUNBOUND_OFF | ModuleEmit emitGenScopes | A generate block's struct_net goes into genScopeNets only, like its logic_net. A cont_assign naming the block's own local, with no namesake outside the block, stays unbound in golden (§ caGenScopeLhsNamesakeBind74's "no namesake" row; the actual comes from ref_obj::DeepClone's bindAny, UHDM ref_obj.cpp:108-109). The one-hop namesake walk still reaches the net through genScopeNets. |
| § defVarKwNoNetType525 | R11U525_DEFVARKW_OFF | src/EmitHelpers.h netTypeFor (definition view) | § caImportedPkgDefNetTypeVar80 at module scope. compileDataDeclaration's `var` arm (CompileHelper.cpp:2541-2550) steps past Var_type, so the Signal has slNoType, and getVpiNetType then gives 0. |
| § netKwPaStructDimsDropped525 | R11U525_NETKWPA_OFF | ModuleEmit elaborated signal routing | `wire T [d] x;` over a packed-struct typedef: compileNetDeclaration's type-name arm builds the Signal with no packed dimension (CompileHelper.cpp:2377-2378). elabSignal's Struct arm (NetlistElaboration.cpp:2459-2485) then makes a bare struct_net with net type 1 over the struct typespec. This is pass 112's k04 shape. Other keywords, unpacked dims and initializers abstain. |
| § tdChainTypeParamDummy525 | R11U525_TDCHAINTP_OFF | src/EmitHelpers.h aliasBind67 | A module typedef over a type parameter is bound to the Parameter (bindTypeDef_, ElaborationStep.cpp:829-856), not to a SimpleType. The bare name therefore prints no net type (the Dummy answer). |
| § tdChainBaseFirst525 | R11U525_TDCHAINORDER_OFF | src/EmitHelpers.h aliasBind67 | v1.88 binds a same-scope chain base-first (ElaborationStep.cpp:158-194), so the v1.87 order guard (`Unknown`) gives way to the walk: `entry_t` over `pair_t` over `logic [7:0]` prints 36. |
| § modTdElemRefParentName525 | R11U525_TDREFNAME_OFF | TypeEmit § modTdNamedElemWraps510 + uhdm_main.cpp pre-save | Surelog stores no name on the Elem ref (CompileType.cpp:2136). The name comes from the parent chain: `work@<mod>.<td>` when the typedef's logic_typespec is parented at the module, else the bare name. It is resolved just before the save, because the parent is only settled after emission. |
| § vecTdOverTypeParamNoWrap525 | R11U525_TDTPWRAP_OFF | TypeEmit emitVectorTypedefArrayVar; ModuleEmit var typespec | A typedef that reaches a type parameter gets no makeVar_ vector-typedef wrap (ElaborationStep.cpp:1809-1830). Its elaborated logic_var binds the typedef's own typespec, with the written dims dropped (NetlistElaboration.cpp:2486-2495). |

`R11U525_OFF` drops the whole pass. With it set, the law binary writes byte-identical databases to pristine
05e128883 on all 44 grid cases and the 10 uhdm2rtlil rows (54 of 54 cmp-identical).

## Grid (pristine 05e128883 -> law; uhdm-cmp / strict, downstream yosys lane)

Cases marked † moved to tests/probe/r11u525repro/cases/ with LAW files. check_probe judges them on the law
binary: 22 EQUAL, 9 STRICT_NOTEQUAL (name 4, fullname 4, endcol 1).

| case | shape | pristine | law | net (law) |
|---|---|---|---|---|
| W w01† | `p::t m [2]` | NOT_EQUAL | EQUAL | same |
| W w02† | `p::t m [2][3]` | NOT_EQUAL | STRICT endcol | same |
| W w03† w04† w07† w08† | int / nested / imported / bit member (controls) | EQUAL | EQUAL | same |
| W w05† w10† | `p::ta v`, ports (alias of a struct typedef) | NOT_EQUAL | STRICT fullname | same |
| W w09† | `input p::t a [2]` | NOT_EQUAL | EQUAL | same |
| W w12† | unpacked pkg struct in a child, 2 instances | NOT_EQUAL | EQUAL | same |
| G g01† g06† | gen-if / gen-for `p::t r` | NOT_EQUAL | EQUAL | same |
| G g03† | gen imported bare `t r` (unbound refs only) | NOT_EQUAL | EQUAL | same |
| G g02† g05† | nested / int member (struct_var controls) | EQUAL | EQUAL | same |
| P p04† p05† | `wire t [2:0] w`, `wire p::t [2:0] w` | NOT_EQUAL | EQUAL | NET_DIFF -> same |
| P p01† p02† p03† p06† | ports and body `p::t [N-1:0]` (controls) | EQUAL | EQUAL | same |
| V v01† v02† v04† v07† | `var logic [3:0] v;`, scalars, init, child | NOT_EQUAL | EQUAL | same |
| T t01† t04† t06† | two-hop chain over a type parameter | STRICT fullname | STRICT name | same |
| T t02† | one hop (b7 shape) | STRICT name | STRICT name | same |
| T t05† | two hops, 2-D | NOT_EQUAL | STRICT fullname | diff (both) |
| T t08† | `data_t [1:0] arr`, data_t over a type parameter | NOT_EQUAL | STRICT fullname | diff (both) |

Residues (stay in this directory, first line names the law; golden first divergence, ours):

- G g04: gen-scope `p::ta r` (alias) is a struct_net in golden. Ours is a struct_var, from the gts re-typedef rule of the generate road.
- T t03, t07: the vec two-hop chain. The net type is now right; next, golden's elaborated `word_t` is a Typedef_alias clone (`ref_typespec (word_t)` RHS null). This is pass 510's a1-a5 face.
- T t09 (and the uhdm2rtlil row typaram_pav_dims): `pair_t [1:0][0:0] we`. Golden's definition-net typespec is anonymous at 3:3-3:15 with Elem -> pair_t and 2 ranges. Ours is empty at 3:3-3:20, built on a road not found in this pass.
- T t10, t11: a vector typedef (no type parameter) with written dims. Golden has the Typedef_alias clone (`ref_typespec (word_t)` RHS null).
- V v03 (`var w_t v`: the elaborated var's Typedef_alias ref), v05 (interface `var`: the interface definition net), v06 (`var reg`: the elaborated module listing), v08 (gen `var`: named_begin).
- W w06 (`p::ta v [2]`), w11 (a cross-package alias): the elaborated struct_net. W w13 (an unpacked pkg struct with an initializer): the operation.

## Movers

Predicted by name before measuring: the 12 cluster rows (both modes), pass 510/517 module-typedef grid
cases touched by the ref-name law, and nothing among the random rows.

- uhdm2rtlil (202 tests, both modes: the cluster, every test whose sources carry the scanned shapes
  (tools/probe/r11u525repro/predict.py), and 60 random CMP_EQUAL tests): **10 conversions**, 0 regressions.
  The conversions, CMP_NOTEQUAL -> CMP_EQUAL in both modes, are array_default_struct_pattern,
  comb_member_write_genscope_temp, lrm_var_keyword, struct_array_elem_field_read and
  typed_net_packed_struct_array. 4 rows changed: array2d_row_default_elem_write -> STRICT_NOTEQUAL endcol and
  typaram_typedef_2d -> STRICT_NOTEQUAL fullname, both modes. The 120 random rows are unchanged.
- Downstream (the same 202 tests): typed_net_packed_struct_array EQUIVALENT -> IDENTICAL. No other verdict
  moved, and the 60 random tests are all IDENTICAL.
- Surelog suite (72 tests, both modes, fenced names excluded): BitsSelectedMember testflags CMP_NOTEQUAL ->
  CMP_EQUAL; default -> STRICT_NOTEQUAL fullname. 0 regressions.
- probe (r11u510repro, v11u510repro, r11u517repro, v11u517repro: 89 cases, plus 300 random): 0 regressions.
  1 change, v11u510repro/cases/v37 STRICT fullname(6) -> name(4), toward golden through
  § modTdElemRefParentName525. That case was not named in the prediction.
- sv-tests (40 random): 0 changes.
- Not run: the full gate.

## Residue rows

- bits_pkg_typedef_alias: golden leaves `$bits(pk::alias_t)` unfolded (`ref_obj work@dut.d_i.pk::alias_t`). Downstream EQUIVALENT.
- lrm_unit_scope: golden writes `unsupported_typespec ($unit::word_t)` and a logic_var for the `$unit::` port, and a `ref_obj` for `$unit::unit_mix(...)`.
- packed_struct_array_member_read: golden lists the port as a packed_array_net. Ours lists a packed_array_var (the genReadPort9 rule; its read is in a generate-block instance actual). Downstream EQUIVALENT.
- typaram_pav_dims: grid t09's face (see above).
