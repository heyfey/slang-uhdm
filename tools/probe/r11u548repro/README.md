# r11u548repro — typespec, package and system-call heads (census c862089fc)

Implementer pass 548, base 63dd0f712 (pass 546 landed; rebased from 95901f1f8).
No independent verifier has run yet.

Direction in every note: LHS / golden = Surelog, RHS = ours.

## Verdict

Six switched laws. Rows converted on the gate's own harness (both modes):

| row | before | after |
|---|---|---|
| uhdm2rtlil bits_of_anonymous_packed_type d/t | CMP_NOTEQUAL | CMP_EQUAL, strict equal |
| surelog BitsOfPackedType d/t | CMP_NOTEQUAL | CMP_EQUAL, strict equal |
| uhdm2rtlil tf_formal_array_elem_select d/t | STRICT_NOTEQUAL line(5) | CMP_EQUAL, strict equal |
| uhdm2rtlil func_formal_elem_member_dyn_read d/t | STRICT_NOTEQUAL line(11) | CMP_EQUAL, strict equal |
| uhdm2rtlil array2d_row_default_elem_write d/t | STRICT_NOTEQUAL endcol(8) | CMP_EQUAL, strict equal |
| uhdm2rtlil param_port_bare_type d/t | CMP_NOTEQUAL | STRICT_NOTEQUAL fullname(3) |
| surelog ParamPortBareType d/t | CMP_NOTEQUAL | STRICT_NOTEQUAL fullname(3) |

bits_cfg_struct and typedef_bits_child_port_actual (census rank 66) move their
first divergence forward (the `$bits(entry_t)` call is kept) but stay
CMP_NOTEQUAL: the next head is the typedef bound `K.tagWidth`, golden a
`hier_path` over `ref_obj K`.

## Laws

| law | switch | site | Surelog source | rule |
|---|---|---|---|---|
| § sysCallKwVecTypeArg548 | R11U548_KWVECARG_OFF | src/ExprEmit.cpp (§ sysCallKwTypeArgNameSpan131's predicate), src/TypeEmit.cpp (the syntax-view sys_func_call) | CompileExpression.cpp:5961-5970 (compileBits takes the paIntVec_* keyword as the typespec node); :4494-4511 (unsupported_expr with `STRING:<line>`) | `$bits/$size(logic\|bit\|reg [..]..)`: the call and its fold span the name token; in the definition view the unfolded call's arguments are one unsupported_expr at the keyword plus one per packed dimension at the range between the brackets, payload the source line. `signed` abstains (b03). |
| § bareTypePortParamFirst548 | R11U548_BARETYPEFIRST_OFF | src/ParamEmit.cpp emitParameters | CompileModule.cpp:719-745 (paParameter_port_list loop compiles keyword-less items), :747 (keyword-led items at the walk), CompileHelper.cpp:3750 (append in compile order) | a parameter port item written without `parameter`/`localparam` (`type T = ..`, `int B = 2`) leads the module's vpiParameter list, both views, relative order kept. |
| § pkgTdStretchFirstDim548 | R11U548_STRETCHDIM_OFF | src/UhdmExporter.cpp pendingPkgTsStretch drain | UhdmWriter writeNets `populateCoreMembers(InvalidNodeId, dimensions, ts)` | the end-only move of a package typedef's object by a module declarator with two or more unpacked dimensions ends at the FIRST dimension; a declarator with an initializer keeps the whole-declarator end. |
| § tfArgUnpackedFormalWrites548 | R11U548_UNPKFORMAL_OFF | src/EmitHelpers.h tfArgWriterCanon548, used by § unitAggTfArgLastWriter155 (UhdmExporter.cpp) and § modAggTfArgLastWriter155 (TypeEmit.cpp) | CompileStmt.cpp:1958-1973 (compileTfPortList: ranges onto the io_decl, then compileTypespec + populateCoreMembers on the data-type node) | a formal `<typedef> name [dims]` is a writer of the typedef's shared object like `<typedef> name`. |
| § dimDottedBaseResolves548 | R11U548_DIMDOTNAME_OFF | src/ExprEmit.cpp r9DimNamesResolved | compileBits / isFullySpecified | a `.`-separated ScopedName in a bound (`K.tagWidth`) is resolved exactly when its base is (only `::` is a package name). |
| § dimTypeNameFullySpec548 | R11U548_DIMTYPENAME_OFF | src/ExprEmit.cpp r9DimNamesResolved, r9TypeFullySpec548 | compileBits (an inner `$bits(T)` over a not fully specified T stays a call over a ref_obj) | a typedef name inside a bound is resolved exactly when that typedef is fully specified, in the caller's view. |

No per-pass state; src/law/LawState.h is unchanged.

## Grids (pristine 63dd0f712 -> pass 548)

Moved to tests/probe/r11u548repro/cases (every one strict-equal on the pass
binary): BK b01 b02 b04 b06 b07 b08 b09 b13 (all were CMP_FAIL or endcol
before), PB p01-p08 (p02, p04 equal before: explicit `parameter type`, leading
bare `type`), SD s01 s04 s06 (endcol before) and s02 s03 s07 (controls: one
dimension, a 2-D enum, a module typedef), UA u01 u02 u04 u06 (line before) and
u03 (control: a plain formal also writes), BF f05 (control).

Residues, here under cases/:

| case | first differing object (golden) |
|---|---|
| BK/b03 `$bits(logic signed [7:0])` | signed abstains, sys_func_call shape not decoded |
| BK/b05 `$bits(t8 [1:0])` | slang reads the argument as a select; not decoded |
| BK/b10, BK/b11 `$size(logic [..])` | sys_func_call ($size) 3:18 kept, ours folds |
| BK/b12 `$bits(logic)+6` in a port range | not this law |
| SD/s05 2-D package-typedef array with an initializer | not this law (CMP_FAIL both binaries) |
| UA/u05 2-D union formal | union_var a, a separate head (dump diff 20 -> 8 lines) |
| BF/f01-f04, f07, f08 | first divergence moved; next head the `K.a` hier_path / sys_func_call in the typedef bound |
| BF/f06 | CMP_FAIL -> PASS_CMP; strict `file` of a folded constant |

## Movers

Predicted by a fence-safe shape scan of the uhdm2rtlil and Surelog trees
(`$bits(logic [`, bare `type`/value continuations in `#(..)`, `pkg::t x[..][..]`,
unpacked formals of a typedef, dotted names in bounds): the seven tests above.
Measured on the shape rows (both modes), the 300-case random probe boundary,
60 random CMP_EQUAL uhdm2rtlil rows (both modes) and 40 random sv-tests rows:
no row other than the seven moved; see the pass report for the numbers.

## Not taken (census ranks owned, no law)

rank 21 enum_const, 22 func_call under assignment, 25 int_typespec parent (the
golden object is the parameter's `int` keyword typespec), 26, 28 (FACE 3 with
an enum element: § pkgTdOfNamedDimsListing111 accepts a `logic` element only),
31, 39, 42, 47, 49-51, 56 (`{1, 2}` unsized concat: golden keeps the
operation), 57, 58, 59 (all in the weaklyReferenced tail of the dump; the
judge's head needs uhdm-cmp), 63, 64's iface face (anonymous struct span is
`struct` alone on some copies, `struct packed` on others), 67 done, 68 done.
