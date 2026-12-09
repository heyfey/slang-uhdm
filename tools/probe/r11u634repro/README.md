# r11u634: objects of a generate scope (ten uhdm2rtlil targets)

Base `516fd4853` (branch `dev/slang-v12.2-surelog-v1.95-uhdm-v1.95-uhdm2rtlil-v0.71.3`). Implementer, slot B.
No independent verifier has run yet (the campaign's verifier follows).

## 1. Census: the ten targets by cause (both modes; pristine binary on each row's own command line)

Direction: `<` golden = Surelog, `>` ours.

| test | first difference | cause | after this pass |
|---|---|---|---|
| gen_scope_two_blocks_same_local | a for-generate `always_comb` reads a local of its statement block: golden binds the ref_obj to the block's variable (v1.95 lateBinding, UhdmWriter.cpp:3645, the `uhdmbegin` arm), ours leaves it unbound | **L** (taken) | **converted, both modes** (its only difference) |
| genscope_comb_automatic_local | the same, an `automatic` local | **L** (taken) | **converted, both modes** |
| genscope_packed_be | (1) def-view statement for `be_t [WAYS-1:0] be` (a packed array over a module scalar typedef) missing in ours; (2) `32'(sel_i)` inside a procedural for: golden bare cast, ours bound; (3) the per-variable typedef clone's operation bound: golden unlocated and unparented | **D + C + V** (taken) | **converted, both modes** |
| hierpath_packed_elem_field_partsel | a written `c[i].tag[1:0]`: golden splits the tail (base path, ref_obj `tag`, unnamed part_select), ours one named part_select | **H** (taken) | **converted, both modes** (its only cause) |
| iface_array_elem_member_partsel | the hier_path name of an interface-array member select whose bound is written through a macro: golden the decompile (`[$clog2(...) - 1:0]`), ours `[:0]` | **N** (taken) | **converted, both modes** (its only cause) |
| genscope_member_partsel_func_bound | the name of a select bounded by a package function call (golden renders the call empty), the call's span, a folded constant argument, a binding | several (not taken) | unchanged; pass 632's formal law does not reach it (a package function, not a generate-scope formal) |
| gen_enum_const_parent_shadow | anonymous enum variables in generate blocks: def-view statement with a logic_var lhs and an enum_typespec, the elaborated enum_var missing, enum_const bindings, per-declarator typespec copies | E (not taken: four causes) | unchanged |
| genscope_struct_array_elem_member_write | def-view statement for a block-local struct typedef with an `ops2_t [2:0]` member (pass 590's "blk_pa" abstention) and its typespec copies | not taken | unchanged |
| genscope_func_stream_slice_param | thousands of lines: generate-block typedef and localparam folds | not taken | unchanged |
| genscope_func_typedef_multirange | the same family | not taken | unchanged |

Taken: L (2 tests), H (1), N (1), and D, C, V together (1).

## 2. The laws

Every law is switched (`R11U634_OFF` drops the pass); with a switch set the bytes are the pristine
binary's (checked on every grid cell, both modes; the V cells need the D switch too, since their
variables are D's).

### § loopGenProcLocalBinds634 (R11U634_LOOPGENLOCAL_OFF)

Site: `src/ExprEmit.cpp`, the generate-scope process NamedValue bind.  The local-bind arm that
already ran for if/case-generate scopes now runs in a for-generate scope too (`genScopeProcInLoop`),
except for an array net of the scope (not a block local).  Surelog v1.95's lateBinding binds a ref
to a `begin`'s Variables() before it tries ref_var.

### § genProcCastInForBare634 (R11U634_CASTINFOR_OFF)

Site: `src/ExprEmit.cpp`, the size-cast arm of the same bind.  Inside a procedural for statement
(header or body, `procForAllDepth9`) golden leaves the cast operand bare; elsewhere it binds.

### § defGenPackedNamedScalarStmt634 (R11U634_DEFGENPANAMED_OFF)

Site: `src/ModuleEmit.cpp`, the def-view generate statement arm for a packed array over a named
type.  A scalar typedef of the module scope now gets the statement (ref_var + unsupported_typespec)
the packed-struct and enum arms already wrote.  Abstains on a typedef of the block, of the
compilation unit, of a package (qualified) and an imported one.

### § vecTdCloneOpBoundBare634 (R11U634_VECTDOPBOUND_OFF)

Site: `src/TypeEmit.cpp`, emitVectorTypedefArrayVar (the pass 523 per-variable clone).  A bound of
the clone's logic_typespec written as an operation is golden's folded constant without parent,
file or span, when the typedef is a module's (or interface's), or the compilation unit's with a
package-qualified name in the bound (v15; probe cases r11u581 PR/p7_vararr and v11u581 V/v17_pkarrvar
convert).  A compilation-unit typedef whose bound is a literal operation, a macro or a unit
parameter keeps the location in golden (v11, v12, v14): the first gate of this pass, run before
this clause, regressed the Surelog suite's Scr1SvTests (scr1_arch_types.svh:23,
`typedef logic [\`SCR1_XLEN-1:0]`) on exactly that, and the clause was measured and added.  A
package's typedef abstains (v16, v17).

### § lvBaseSelRangeTailSplit634 (R11U634_LVBASESELSPLIT_OFF)

Site: `src/ExprEmit.cpp`, the dotted-path RangeSelect arm.  A written `a[i].m[l:r]` (or `+:`/`-:`
with a literal base and width) whose first component carries one element select: the hier_path's
base token keeps its own span, a ref_obj names the member, and the part_select is unnamed.

### § dottedMacroBoundPretty634 (R11U634_DOTMACROBND_OFF)

Site: `src/ExprEmit.cpp`, the dotted (interface member) select name.  Pass 405's
hierSelMacroBoundPretty405 on the plain-member arm, carried over: a bound written through a macro
is named with Surelog's decompile (`ppIdxText92`).  Abstains on a package parameter leaf (golden
substitutes it) and on leaves other than literals, names and calls.

The clause pairs stand in `CLAUSES`.

## 3. Grid coverage (both modes)

| grid | cells | converted | equal both | open residues |
|---|---|---|---|---|
| L | 33 | 16 | 11 | l16, l17, l20, l23, l24 (l17, l20 improved) |
| C | 15 | 7 | 6 | c06, c08 |
| D | 12 | 5 | 0 | d02, d03, d04, d06, d09, d10, d11 (d11, a struct typedef, differs under --single-unit on both binaries) |
| V | 17 | 6 (v01, v05, v08, v09, v13, v15) + v04 by D | 2 (v06, v07) | v02, v03 (improved to STRICT_NOTEQUAL col), v10, v11, v12, v14, v16, v17 (abstained: bytes of the base) |
| H | 19 | 11 | 5 | h09, h10, h16 |
| N | 8 | 2 (n01, n04) | 4 | n07 (name now right, func_call span left), n08 |

The grid runner reads our side without `--single-unit`; the V and D cells were read again with
`--single-unit` (the probe stage's flags), and the probe stage of the gate reads every case so.

`idnew.py` (objects neither golden nor the base has) prints nothing on any cell in either mode.
The parent check (`--parent 3`) shows no parent difference added by these laws: the ones it lists on
h15, h17, h18 (struct_typespec `cam_t`: golden parent `design`, ours none), n01 (constants) and v03
were hidden in the base behind its stage-one failure and lie on objects these laws do not build.

## 4. Predicted movers (written before the gate)

- uhdm2rtlil, both modes: gen_scope_two_blocks_same_local, genscope_comb_automatic_local,
  genscope_packed_be, hierpath_packed_elem_field_partsel, iface_array_elem_member_partsel to EQUAL.
- probe: the new cases under `tests/probe/r11u634repro` read EQUAL; r11u581repro PR/p7_vararr,
  v11u576repro TD/k2portmod and v11u581repro V/v17_pkarrvar convert (STRICT_NOTEQUAL file to
  EQUAL, the V law; measured by the first gate).
- uhdm2rtlil: packed2d_ips_read converts too (both modes, the V law; first gate).
- Surelog suite: no status mover (Scr1SvTests stays EQUAL with the compilation-unit clause);
  content may move in for-generate processes reading block locals and in casts inside procedural
  for loops of generate scopes.

## 5. Where this pass meets pass 632

Pass 632 (not in this base) holds genFnFormalBoundKeepsRef632 (TypeEmit, makeTypespec) and
genConnPselBoundKeepsRef632 / udpSwallowGone632 (ModuleEmit, emitInstance).  No site is shared:
these laws sit in the ExprEmit bind and select arms, ModuleEmit's def-view generate statements and
TypeEmit's emitVectorTypedefArrayVar.  632's formal law does not reach the first difference of
genscope_member_partsel_func_bound (a package function) nor of the two genscope_func_* tests
(typedef/localparam folds).
