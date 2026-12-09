# r11u643: constants whose text differs from golden's (census head 2): a shadowed import's phantom in a child instance, `$bits` of a struct over type parameters, a port bound that bound in the wrong scope

Base `553e908d0` (branch `dev/slang-v12.2-surelog-v1.96-uhdm-v1.96-uhdm2rtlil-v0.71.4`; round 1 was
written on `1c94cb2ca` and carried over), implementer, slot C.
No independent verifier has run yet (the campaign's verifier follows).
Direction everywhere: LHS, `<`, golden = Surelog v1.96; RHS, `>` = ours.

## 1. The targets by cause (both modes read; every target's first difference is the same in both)

| test | constant that differs (what it is, how it is written) | golden / ours | cause | taken |
|---|---|---|---|---|
| param_shadows_wildcard_import (u) d/t | the elaborated `u_mid` phantom param_assign of package `p`'s `W = $clog2(Words)` (line 14), whose Lhs is `mid`'s own `parameter int unsigned W = 9`; `dut`, the instantiating module, also has `W` | `10` / `9` | **PS**: the phantom of a shadowed import (§ ownParamPhantomElabPa547 writes the own value) keeps the IMPORT's value in a child instance whose instantiating scope sees a value parameter of that name; behind it **RS**: the elaborated port `u_mid.d`'s range bound `[W:0]` (a bare parameter name), vpiSize `32` / `64` | **yes**: § phantomKeepsImportUnderNamedParent643 (round 1) and § boundBindsInDeclBody643 (round 2): STRICT_EQUAL in both modes (the `q::ptr_t` parent of section 3 of round 1 is not a difference the comparators read) |
| bits_type_param (u) d/t | `localparam int unsigned ENTRY_BITS = $bits(entry_t)`, `entry_t` a packed struct whose members are typed by the module's type parameters `tag_t`, `id_t` (default `logic`), overridden at the instance | the definition's param_assign and the parameter object of both views `3` / `50` (the elaborated param_assign is `50` on both sides) | **BT**: Surelog sizes the module's typedef with every type parameter at its written DEFAULT | **yes** (round 2): § bitsStructTpDefaultsDef643: STRICT_EQUAL in both modes |
| iface_actual_child_port_name_outer_genscope (u, new with v1.96) d/t | `localparam bit L = is_local(i);` in a generate loop: the folded call of a `bit` function | `1'b0` BIN size 1, typespec the function's return `bit` / `0` UINT, the parameter's `bit` typespec | **FB**, not one rule: (1) in a GENERATE scope golden encodes the fold BIN `1'b0` (module level ours already does, f02/f08 equal); (2) the constant's typespec is the function's RETURN typespec for a scalar return (f01, f03, f06, f07 differ by that alone) but an unlocated `logic_typespec` for a vector return (f05, equal on the base); behind both the interface tail: the `bus_if #(.W(8), .LOCAL(L)) src_if (types)` instances' parameter typespecs (`work@bus_if.W`, `work@bus_if.LOCAL`, extra on our side) and the `types` interface-port actual (golden binds the HighConn `ref_obj types` through the `cfg_if` instance with its port and `interface_typespec`), 840 dump lines | no: two rules in the elaborated function fold (constCallEncoding, laws 557/621) and an interface tail. Pass 640's patch (read, not run) writes the port-view receiver typespec, the enclosing-parameter capture and ANSI-port attributes: none of it is the `types` port binding or this test's instance parameter typespecs, so 640 does not close the tail as far as its README and rules state; not measured with its binary |
| iface_member_packed_elem_select (u) d/t | the range bound `pt.ICCM_BANK_INDEX_LO` of a port, a member read of a struct parameter: golden shares the pattern member's constant `9'h004` (line 16) | `9'h004` HEX size 9 / `4` UINT size 64 | struct-parameter member read | no: pass 642's ground (struct parameter field reads) |
| MacroPasteName (s) d/t | `$display(\`stringify(\`name1))`: the string a macro builds by `` ` `` pasting a macro name | `"my_prefix_my_suffix"` / `"\`PREFIX_my_suffix"`; an undefined macro: `SURELOG_MACRO_NOT_DEFINED:...` | slang's preprocessor does not expand a macro name built by a paste inside a `` `" `` string (and Surelog's undefined-macro text) | no: preprocessor text, not the exporter's |
| BlackParrotComplex (s) d/t | `parameter A = A3[2]` with `parameter int A3[0:2] = {1, 2, 3}` (an unpacked-array CONCATENATION, not a pattern) | `1'b0` (and then a `BAD bad()` instance in a generate block) / `3` | Surelog's fold of an element select of a concatenation-initialized unpacked array parameter; behind it the operations of `output_dirs_sparse_lp` (line 45) and a typespec of `middle.A3` | no: three causes |
| Rggen (s) d/t | a range constant at line 30 of a package source (315k dump lines differ) | `1` / `0` | interface-instance parameter values since v1.96 | no: pass 640 moves Rggen's interface parameter |
| iface_actual_named_like_child_port (u, new with v1.96) d/t | head 26: a `module_inst` name; first an elaborated `ref_module` list of the parent | interface actual named like the child's port | no: not a cause of head 2 (interface actual binding) |
| instance_array_port_slice (u) d/t | head 26: an instance array's members (`LRUMuxes[0]`) and their sliced actuals | instance-array elaboration | no: not a cause of head 2 |

Also read in round 2 (coordinator's question): uhdm2rtlil **ff_nested_cfg_guard** d/t, after the
PS law, stops at the DEFINITION view's `child` param_assign 47:27 (`parameter cfg_t CFG =
cfgp::CFG` under `import cfgp::*;`): golden writes the package's folded 130-bit constant, ours the
substituted unreduced `buildCfg(setUserCfg())`.  Cause **DS**, not PS: a pair on golden
(tools/probe/r11u643repro/residue/DS) shows that the definition view folds the read when the own
parameter does NOT shadow the import (ds03, another name, equal on the base) and when nothing is
imported (ds02, equal), and only the shadowing cell ds01 differs: our definition listing drops the
import copy (§ ownParamDropsImportCopy547) and the read then substitutes the package's
definition-listing Rhs.  No parent condition: it is the definition-view twin of the drop, not the
elaborated phantom PS writes.  Not taken this round.

Taken: PS (round 1), BT and RS (round 2), each proven on a minimal-pair grid.

## 2. The laws

### § phantomKeepsImportUnderNamedParent643 (R11U643_PHKEEPIMP_OFF)

Site: `src/ParamEmit.cpp`, `emitParameters`, the § ownParamPhantomElabPa547 loop (the predicate
`parentSeesName643`), and the design-final drain of that law (`drainPaNameCopySrc38`); state
`phantomKeptLead643` in `src/law/LawState.h`.

Rule (golden of grid PS): a module that wildcard-imports a package parameter and declares its own
parameter of the same name lists, in its elaborated instance, the import's param_assign (the
phantom) with its Lhs bound to the own parameter.  § ownParamPhantomElabPa547 gives the phantom the
own value.  That holds for a top instance and for a child whose instantiating scope sees no value
parameter of that name; when the instantiating scope DOES see one, the phantom keeps the IMPORT's
own value: its constant (value, size, constant type, the import's typespec), and for a leading
(body-declared) own parameter the folded read of the name in a continuous assignment takes that
value and typespec too.  The own parameter object and the own param_assign keep the own value;
range bounds that read the name keep the own value (p27, p29, p35).

Surelog: NetlistElaboration.cpp:536-586 fills the elaborated param_assign from
`instance->getValue(name)` (ModuleInstance.cpp:143-204, ValuedComponentI.cpp:38-62); the name is
resolved through the value maps the parent's elaboration left, where the import's value stands.
The source names the mechanism; the boundary below is golden's.

"The instantiating scope sees a value parameter of that name": slang's unqualified lookup of the
name from the scope that holds the instantiation finds a `ParameterSymbol` declared in the parent
instance's body or one of its generate blocks (a header or body parameter, a localparam declared
after the instance, a genvar, which slang declares as a parameter of each loop block), or in a
package (the parent's header, body or explicit import, or a `$unit` wildcard import).

Clauses (tools/probe/r11u643repro/CLAUSES), each a minimal pair (first case: golden keeps the
import's value; second: golden takes the own value):

| clause | pair |
|---|---|
| the instantiating scope sees a value parameter of the name | PS/p08_child_lit_parentown_noimp, PS/p01_child_lit |
| the instance has an instantiating scope (top: own) | PS/p40_top_shadow_under_named_parent, PS/p39_top_shadow |
| the same name (another name: own) | PS/p08_child_lit_parentown_noimp, PS/p09_parent_other_param |
| a VALUE parameter: a type parameter of the name does not count | PS/p08_child_lit_parentown_noimp, PS/p26_parent_type_param |
| a value parameter: a net of the name does not count | PS/p10_parent_body_localparam, PS/p11_parent_net_named |
| declared in the parent's body (a grandparent's does not count) | PS/p08_child_lit_parentown_noimp, PS/p12_grandparent_own |
| a `$unit` member does not count | PS/p10_parent_body_localparam, PS/p25_unit_localparam |
| a package parameter the parent imports counts | PS/p05_child_lit_parentimp, PS/p01_child_lit |
| an imported one counts by name, whatever the package | PS/p17_parent_imports_other_pkg, PS/p19_parent_imports_unused |
| a leading (body) own parameter: the phantom and the name's folded read keep the import's value and typespec | PS/p22_body_shadow_child, PS/p38_body_shadow_child_noparent |
| abstention: an interface instance (pass 640's ground since v1.96) | residue PS/p20_parent_iface |
| abstention: a kept PATTERN value: golden's typespec reference under it has no parent and no name (Surelog shares the package's); ours keeps the instance's name | residue PS/p30_struct_cfg_parent_named (STRICT_NOTEQUAL fullname; base CMP_FAIL) |

Coverage of the grid PS (40 cells, `--nobuiltin` both sides, the cell runner run2.sh):
- golden differs from the base in 24 cells; the final binary reads 23 of them STRICT_EQUAL, p30
  STRICT_NOTEQUAL (fullname, the residue above), p20 (interface, abstains) unchanged;
- 14 cells where golden takes the own value read STRICT_EQUAL on both binaries, bytes identical
  (p01 p02 p03 p09 p11 p12 p16 p19 p25 p26 p31 p36 p37 p38, p39);
- objects neither golden nor the base has (`idnew.py`): 0 in every cell; the parent-level strict
  comparison (`--parent 3`) reads only the import_typespec parents every cell of the grid has on
  the base as well (p01, unchanged, has them), and in p24 / p33 the genblock constant and the
  `$unit`-imported `int_typespec` parents the base has.
- With `R11U643_OFF` or `R11U643_PHKEEPIMP_OFF` set, the database is the pristine binary's, byte
  for byte, in all 40 cells.

### § bitsStructTpDefaultsDef643 (R11U643_BITSTPDEF_OFF), round 2

Sites: `src/ParamEmit.cpp` `emitParameters` (the parameter's value, beside § pkgBitsTypeEnumZero459's
`zv459`: the parameter objects of both views and the definition's param_assign), `src/ExprEmit.cpp`
the `$bits` fold (an operand in the definition listing of the parameters, flagged by
`bitsDefView643` from `emitParameters`, and a continuous assignment in both views); the width model
`structTpDefaultBits643` / `tpDefaultWidth643` in `src/EmitHelpers.h`; state `bitsDefView643` in
`src/law/LawState.h`.

Rule (golden of grid BT): `$bits` of a packed struct or union typedef of a MODULE whose members reach
the module's type parameters, or of a module signal of that type, is sized with every type
parameter at its WRITTEN DEFAULT (the typedef is compiled once, in the definition; the override is
not bound there).  Golden writes that width in the definition's param_assign, on the parameter
object of both views and in a continuous assignment of both views; only the elaborated
param_assign of a parameter is re-evaluated in the instance and keeps the instance's width.  The
width walks typedef names, packed dimensions, nested packed structs (sum), unions (widest), and a
default naming another type parameter takes that one's default (b16).  slang keeps the written
default of an elaborated type parameter as `defaultValSyntax`.

Clauses (CLAUSES), the pairs: b01 / b04 (a struct over a type parameter vs one without), b01 / b02
(the type parameter itself is § bitsTypeParamArgNeverFolds53's kept call), b01 / b06 (overridden vs
not), b14 / b04 (nested struct; also b12 two parameters, b13 a vector default, b16 a default naming
a type parameter, b19 an `int` default), b07 / b04 (a module signal of the type), b11 / b01 (where it
stands); abstentions: b03, b05 (an alias or a vector of the type parameter: golden keeps the call in
the definition and folds the default in the elaborated param_assign), b17 (an interface's type
parameter, pass 641's ground), b18 (a union: golden also defaults the elaborated param_assign).

Coverage (22 cells, both modes, `--nobuiltin`): golden differs from the base in 16; the binary
reads 11 of them STRICT_EQUAL (b01 b07 b09 b11 b12 b13 b14 b16 b19 b20 b21); residues b03, b05,
b17 (abstained, bytes unchanged), b18 (union, nearer: its definition values right, the elaborated
param_assign left) and b15 (a struct member `tag_t [1:0]`: the values right, then a member
typespec reference `work@leaf.entry_t.tag` golden has and we do not, another cause); 6 controls
equal on both (b02 b04 b06 b08 b10 b22).

### § boundBindsInDeclBody643 (R11U643_BOUNDDECLBODY_OFF), round 2

Site: `src/TypeEmit.cpp` `makeTypespec`, the packed-dimension bound bind (`currentScope`).

Rule (golden of grid RS): a module port or signal declared `[W:0]` with `W` a parameter of the
module sizes the folded bound at the parameter's width (32) in every elaborated instance, whatever
the instance holds.  Ours bound the name in `currentScope`, which an elaborated instance's emission
leaves at the definition compiled LAST (§ castSizeElabScopeBind57 states it); once a module holds a
sub-instance, that is another module's, the bind failed and the bound fell to the bare 64.  The law
re-binds a FAILED bind in the declaration's own instance body; a bind that succeeds is untouched.

Pairs: rs01 / rs03 (a bare parameter name, golden 32, vs an expression `[W-1:0]`, golden 64), rs01 /
rs02 (with a child the stale bind failed, base 64; without, it succeeded, base 32; golden 32 on
both); abstention rs08 (a generate block's declaration: golden equals the base there).

Coverage (9 cells, both modes): golden differs from the base in 5 (rs01, rs04 untyped `W`, rs05 a
child that does not read the port, rs06 a child without parameters, rs09 two levels), all 5
STRICT_EQUAL; controls rs02, rs03, rs07, rs08 equal on both.

Both round-2 laws, all cells: `idnew.py` prints nothing (no object neither golden nor the base has);
`R11U643_OFF`, and each law's own switch on its grid, gives the base binary's bytes in every cell;
the parent-level comparison reads only the overridden type parameter's typespec parent that the
base-equal controls (b04) read as well.

## 3. Residues and what stands behind

- PS: residue/PS p20 (interface parent, pass 640's ground), p30 (pattern typespec full name).
- BT: residue/BT b03, b05 (alias, vector of the type parameter), b15 (member typespec reference),
  b17 (interface), b18 (union elaborated param_assign); no suite row known to stand on them.
- DS: residue/DS ds01 (ds02, ds03 its equal controls): ff_nested_cfg_guard d/t.
- FB: tools/probe/r11u643repro/cases/FB (f01-f08, the golden cells read):
  iface_actual_child_port_name_outer_genscope d/t, with its interface tail.
- BlackParrotComplex (three causes), MacroPasteName (preprocessor), iface_member_packed_elem_select
  (pass 642), Rggen (pass 640): section 1.

## 4. Movers (round 2, on base 553e908d0; written before the gate)

Predicted from a trace scan of the final binary (`R11U643_TRACE`) over every Surelog and uhdm2rtlil
suite row (2663, default mode command lines) and every probe case under tests/probe (46302), then
each firing row or case read against the base binary and golden:

- suite CONVERSIONS: uhdm2rtlil **bits_type_param** d/t (§ bitsStructTpDefaultsDef643) and
  uhdm2rtlil **param_shadows_wildcard_import** d/t (§ phantomKeepsImportUnderNamedParent643 with
  § boundBindsInDeclBody643), CMP_NOTEQUAL -> STRICT_EQUAL.
- suite content moved, verdict unchanged: uhdm2rtlil **ff_nested_cfg_guard** d/t (PS, as in round
  1; stops at cause DS) and Surelog **Earlgrey_0_1** d/t (PS fires 11 times, RS once; an open
  row: read in the content scan).
- the laws fire without changing a byte: uhdm2rtlil multiplier (equal row), ibex_top,
  ibex_top_tracing (RS; against the base run from the same checkout, STRICT_EQUAL).
- probe CONVERSIONS: r11u267repro/cases/O/o02, o07 (PS, round 1); the laws fire with the same
  bytes in O/o01, o04, o05, r10earl85repro g4/g5, r10earl109repro g2_stale109, g6_carrier109,
  v11u611repro VA/t06, v11u617repro TP b05, b11, b13, b18, v01; the 64 new cases of this pass
  (38 PS, 17 BT, 9 RS).
- sv-tests (stage not run by the implementer): no prediction from a scan; RS can move a row where a
  module holding a sub-instance declares a port or signal bounded by its own parameter's bare
  name and the stale scope failed to bind it; BT a module `$bits` of a struct over type parameters.

## 5. Gate (round 2)

`tests/sweep.sh --corpus "probe surelog uhdm2rtlil"` on the frozen final binary, base 553e908d0,
exit 0 (sv-tests and downstream not run: the verifier's and the master's gates):

- probe: `regressions=0 conversions=2 changes=0 only-fresh=64`: CONVERSION r11u267repro/cases/O/o02
  and o07 NOT_EQUAL -> EQUAL; the 64 new cases all EQUAL (strict).
- surelog: `regressions=0 conversions=0 changes=0 only-fresh=0 only-committed=0`.
- uhdm2rtlil: `regressions=0 conversions=4 changes=0`: CONVERSION bits_type_param default and
  testflags, param_shadows_wildcard_import default and testflags, CMP_NOTEQUAL -> CMP_EQUAL
  (strict equal).

Every verdict mover was predicted; no other verdict moved.

Content scan of the gate against control/553e908d0 (`scripts/content_scan.sh`): 50670
STRICT_EQUAL, 3 RAW_STRICT_EQUAL (Tnoc d/t, probe r11u123canon t07), 64 ONLY_SWEEP (the new
cases), 2 STRICT_NOTEQUAL and 51 NOT_EQUAL:

- the gate movers: probe O/o02, o07; uhdm2rtlil bits_type_param d/t, param_shadows_wildcard_import
  d/t.
- the predicted open row ff_nested_cfg_guard d/t: the child's phantom `CFG` now holds golden's
  folded package constant; dump distance to golden 4615 -> 4533 (d), 4561 -> 4479 (t); first
  difference unchanged: the definition view's `child` param_assign 47:27 (cause DS).
- Earlgrey_0_1 (predicted as content-moving): its pair reads STRICT_EQUAL; the laws fire there
  without changing a byte.
- the other 45 pairs (Surelog ApbSlave, MiniAmiq, Scoreboard, SeqDriver, SimpleUVM; uhdm2rtlil
  ibex rows and prim_lfsr_perm): rerun with the base binary on the row's own command line, each
  reads STRICT_EQUAL against the gate's database (the checkout path in a `__FILE__` string).  No
  other open row moved.

## Round 1 (base 1c94cb2ca, recorded)

Gate (`probe surelog uhdm2rtlil`): probe `regressions=0 conversions=2` (O/o02, o07), surelog and
uhdm2rtlil `regressions=0 conversions=0`; content scan: the two PS rows moved toward golden, 45
`__FILE__` noise pairs.
