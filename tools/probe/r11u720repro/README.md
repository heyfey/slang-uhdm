# Pass 720 (implementer): the interface listings, struct-array actuals and shared bound leaves of iface_port_elab_array_count

No independent verifier ran inside this pass; the campaign's verify-pass
follows it.

## Table by cause (targets of the brief, both gate modes)

Distances: `all` = object keys (kind, name, line:col, parent kind) golden
and ours do not share, `vis` = the same without the parent; base f56c573e8
against this pass's binary.

| Test | What differs (first divergence first) | Cause | Taken | default before -> after | testflags before -> after |
|---|---|---|---|---|---|
| iface_port_elab_array_count (u) | (1) the interface's typedef listing: ours the imported `cfg_t`, `hsk_t` first and the own `req_t` after them, golden one list in bare-name order; (2) the own struct typedef `req_t` ends at its type in ours, golden at the first unpacked dimension of the last array of it (`req_t req_s_dly [0:CFG.HSK.DLY]`, 14:34); (3) the definition cont_assign's pattern `'{dat: req}` keeps the definition's variable in ours, golden the primary instance's; (4) the second instance's elaborated struct-array element (and its modport port view's) has no typespec actual in ours; (5) the leaf constant of `[0:CFG.HSK.DLY]`: golden one shared leaf per instance, typed by a reference named by the last array written; ours one leaf per range | (1) to (5) are this pass's laws | yes: § ifcOwnImpTdNameMerge720, § ifcStructArrTdEndMove720, § ifcDefCaPatternRebind720, § ifcElabStructElemSecondInst720, § ifaceBoundLeafSharedLast720 | 136/128 NOT_EQUAL -> 130/122 STRICT_EQUAL (the keys left are unreached objects and the parents of two bit-select index constants; the comparators read neither) | same |
| func_unpacked_table_param (u) | (1) the parameter `PERM`, typed by the module's own unpacked typedef `perm_lists_t`: golden binds a copy of the listing (alias to the listing, parented at the parameter; in the elaborated view a copy whose alias is a further copy), no vpiSize; ours an anonymous array_typespec at the declaration with vpiSize 1; (2) the typedef listing ends at 8:47 in golden (first unpacked dimension), 8:57 in ours (a function-local use); (3) the loop variable's int_typespec line, 19 in golden and 22 in ours; (4) ours writes typespecs on two call-argument constants; (5) golden keeps `PERM[0][i]` as a var_select in the generate-for, ours folds it | (1) a copy writer for a module-local unpacked typedef as a parameter type; (5) the function-call fold | no: (1) was tried and taken out (binding the listing itself left cell u01 CMP_FAIL; golden's copy and its elaborated second copy need a writer of their own); residues under residue/row2 (u01 typedef, u02 own dimensions, u05 package typedef, u06 typedef plus a dimension) | 198/142 -> 198/142 | 198/142 -> 198/142 |
| pkg_param_cast_width (u) | (1) the enum copy's vpiInstance is `sha3_pkg` in golden and `kmac_pkg` in ours; (2) vpiSize 256 on the cast operation inside the pattern; (3) golden keeps ref_obj `kmac_pkg::AppCfgLcCtrl` in `pd`'s default, ours inlines the pattern, with a long tail after it | not decided | no: not reached this pass | 282/212 -> 282/212 | same |

## Laws

### § ifcOwnImpTdNameMerge720 (R11U720_IFCTDMERGE_OFF)

src/ModuleEmit.cpp, emitImportArtifacts, the interface branch.  The
interface's typedef listing (definition and instance) holds the typedefs
of a wildcard-imported package and the interface's own typedefs as ONE
list in bare-name order (Surelog's DataTypeMap, a std::map keyed by the
bare name); the base put the imported ones first.  Pair: TO t01 (`req_t`
after `cfg_t`, `hsk_t`: moves) against t02 (`a_t` before them: the base's
order is already golden's).  Cells: t03 (three own typedefs around the
imported ones), t04 (an import inside the body), t06 (two instances and
three generate-for instances with overrides).  Abstains on an
import_typespec entry, an empty name or a duplicate bare name.  Residue:
residue/t05_explicit_import (an explicit `import p::cfg_t`: the order is
now golden's, but golden lists no `hsk_t` and names the member reference
through the package, both in the base already).

### § ifcStructArrTdEndMove720 (R11U720_IFCTDEND_OFF)

src/ModuleEmit.cpp, emitInterfaceDef's definition-net loop.  An
interface's OWN struct typedef used by an unpacked array declarator ends
at the first unpacked dimension of the last such declarator (writeNets'
end-only populate, as defNetTypedefEndWrite134 reads it for a module).
Pairs: TE e01 (`req_t a [0:1]`, the end moves) against e02 (no dimension,
the end stays); e03 (two arrays, the last one wins) against e01.  A
package typedef is not the interface's own: e04 (the law does not fire;
golden keeps the package listing's span).

### § ifcDefCaPatternRebind720 (R11U720_IFCPATREBIND_OFF)

src/ModuleEmit.cpp, the rebind of an interface definition cont_assign's
operands to the primary instance's elaborated variables now walks into a
tagged pattern's value.  Pair: TP p01 (`'{dat: req}`, the pattern's
operand is rebound) against p02 (a plain `req`, rebound already).  Cell:
p03 (two instances: the primary's variables).

### § ifcElabStructElemSecondInst720 (R11U720_IFCELEMSITE_OFF)

src/ModuleEmit.cpp, the interface elaboration's struct-array branch and
the port view's modport unpacked-struct member branch.  slang mints a new
typedef symbol per instance body, so the second instance found no
typespec for the element of `req_t a [..]`; the law falls back to the
typedef's listing by syntax (typedefTsSite62).  Pair: TE e06 (two
instances: the second element had no actual) against e05 (one instance,
right in the base).  Cell: e07 (the second instance through a modport
port view).

### § ifaceBoundLeafSharedLast720 (R11U720_BOUNDLEAFSHARE_OFF)

src/TypeEmit.cpp at law 624's site, with pvModport720 and boundLeaf720 in
src/law/LawState.h, and src/ModuleEmit.cpp's modport port-view branch.
When an interface instance's parameter is overridden by a parameter
(`bus_if #(.CFG(C1))`) and a struct-field path of it (`CFG.HSK.DLY`) is
read only as the bound of unpacked array declarators of the interface,
golden writes ONE leaf constant per instance for all those bounds and for
the arrays of each modport port view of that instance: its parent is the
last range written, and its typespec is a reference to the member's
int_typespec named by the last array written (in a modport port view, by
the array's bare name).  Pairs: TS s02 (two arrays: one shared leaf named
by the second) against s01 (one array: the base's own leaf is golden's);
s04 (two arrays and a modport port view) against s03 (one array and a
view).  Cells: s08 (a struct element array with a modport member), s09
(the override given through the instantiating module's header
parameter), s10 (three instances, each with its own shared leaf).
Abstains (residues under residue/): s06 (an inline pattern override:
golden's shared leaf is untyped), s07 (no override: untyped too, and it
was not equal in the base either), s05 (a generic interface port view
reads its own default leaf: closer than the base, not equal).

## Grid

Every case of tests/probe/r11u720repro reads STRICT_EQUAL in both modes
with this pass's binary.  The cases that are not equal in the base are
e01, e03, e05, e06, e07, t01, t03, t04, t06, p01 (default mode), p03
(default mode), s02, s03, s04, s08, s09 and s10.  With the five switches
off, the binary writes the base's dumps byte for byte on every case,
residue and the row, in both modes (31 sources x 2 modes).

## Predicted movers of the gate

- uhdm2rtlil iface_port_elab_array_count: NOT_EQUAL -> EQUAL (both
  modes).
- No row is expected to leave EQUAL.  Other interface rows with
  wildcard-imported typedefs, own struct arrays or struct-field bounds
  may change content without changing status.
