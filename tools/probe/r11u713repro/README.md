# Pass 713 (implementer): the `$unit` listing of a named typedef with packed dimensions

No independent verifier ran inside this pass; the campaign's verify-pass
follows it.

## Table by cause (targets of the brief, both gate modes)

Distances: `all` = object keys (kind, name, line:col, parent kind) golden
and ours do not share, `vis` = the same without the parent; base 1a0c01de6
against this pass's binary, default / testflags mode.

| Test | What differs (first divergence first) | Cause | Taken | default before -> after | testflags before -> after |
|---|---|---|---|---|---|
| typedef_packed_alias_elem_dyn_row_select (u) | (1) the `$unit` listing `LineT` (`typedef InsnPath [3:0] LineT`) at 13:44-13:49 (the child's port, the base's first use by definition name) where golden writes 23:3-23:29 (the top's `LineT readLineInsnList [2]`, the end moved to its unpacked dimension); (2) the elaborated element of `readLineInsnList` and its definition net bind a per-declaration named clone (10:9) where golden binds the listing object; (3) the definition net prints vpiNetType 36, golden none | (1) the span is the first use in elaboration order, the end the last unpacked module-level declarator; (2) the element of a `$unit` named-dims typedef binds the listing; (3) the never-rebound `$unit` typedef keeps no net type under unpacked dimensions | yes: § unitNamedDimsSpanElab713, § unitNamedDimsElemBindsListing713, § unitNamedDimsUnpackedNoNetType713 | 18/18 NOT_EQUAL -> 5/5 STRICT_EQUAL (the 5 keys are one unreached `InsnPath` copy of ours, collected objects that do not decide) | same |
| const_func_case_chain (u) | (1) the elaborated `CONV_INT` constant (`4'b1111`) binds the listing `pk::ifmt_logic_t` where golden binds the function local's copy `ifmt_logic_t` (alias -> listing, instance pk); (2) the override `m.ICFG` is `UINT:15` with a copy in `assign o = ICFG` where golden writes `BIN:1111` shared with the assignment; (3) golden's further evaluator copies of `fmt_logic_t` / `ifmt_logic_t` (most unreached) | (1) § typedParamFoldTs519 does not fire: the replay records no return owner for the call (retOwner empty, so foldsT519 stays empty) whenever the parameter is not read by a continuous assignment of its own scope (minimal cells F f10 BIN, f11 UINT: golden `v_t`, ours `pk::v_t`; f01, f02 read by `assign o = X` are equal); (2) the override path of § binParamContShares710 (F f08: both (1) and (2) on one 15-line cell); (3) pass 695/701 ground | no: (1) is the replay's return owner, pass 712's ground (the replay and the folds, in flight); (2) follows (1) in f08 and was not proven on pairs within the pass | 33/31 -> 33/31 | 33/31 -> 33/31 |
| param_dyn_elem_select (u) | (1) the parameter `UT` typed `pdes_pkg::fmt_ut_t` (`typedef ut_e [0:NFMT-1] fmt_ut_t`, an enum element) binds a logic_typespec where golden binds a deep packed_array_typespec clone with three enum_typespec copies; (2) the enum copies; (3) the concatenation operands' parents (golden none) | the package named-dims enum typedef as a parameter's type (pass 695's residue) | no: a deep-clone writer of its own, not reached this pass; (3) is parents only | 49/39 -> 49/39 | 49/39 -> 49/39 |
| ParamUnpacked2DDefault (s), param_2d_unpacked_default_map (u) | as pass 710 read: `ret` a ref_var with an implicit net, `'{default:}` expanded, `build_map()` folded to a 64-bit BIN, `map_t`/`ent_t` copies (first strict divergence: parameter `MapEntries`, ref_typespec `work@remap.IdTable.map_t`) | needs the replay of unpacked arrays | no | 79/67 and 128/112 -> same | 93/75 and 128/112 -> same |
| loopvar_param_struct_elem_guard (u) | first divergence `param_assign > operation` (the import copy of `Info`, pass 694's ground) | pass 694 ground | no | 121/119 -> same | same |
| struct_param_member_bit_select (u) | first divergence `package(p) > param_assign > operation` (`CFG_FN = build(CFG)`, pass 706's ground) | pass 706 ground | no | 151/137 -> same | same |

## Laws

### § unitNamedDimsSpanElab713 (R11U713_NDSPAN_OFF)

src/UhdmExporter.cpp, the `$unit` typedef branch for a typedef of a named
vector typedef with added packed dimensions (`typedef ele_t [1:0] sh_t;`,
Surelog's multi-clone graph).  The base located the listing object at the
type token of the first module member typed exactly by the typedef,
definitions read in NAME order; an unpacked array of the typedef was not a
use and the end never moved.  Golden (cells U):

- start and initial end: the type token of the FIRST use in elaboration
  order: the top module's own ports and signals in member order (an
  unpacked array of the typedef included), before its child instances,
  which follow depth-first in instance order (generate blocks walked for
  instances);
- then the end only: the LAST module-level variable or net declarator with
  unpacked dimensions, definitions in name order (UhdmWriter writeNets'
  end-only populate, as § pkgTdStretchFirstDim548 reads it for a package
  typedef): a declarator of several dimensions ends at its first dimension
  (U c26), an ANSI port never moves it (c20, c43), a dimension-less
  declarator never moves it, initializer or not (c23, c24).  The end can
  stand before the start (c25, c44: golden 10:3-4:13).

Abstains (the base's loop stays): a use declared in a generate block (c30,
c31: golden starts at the block's use even before an earlier module
signal), in a subroutine or procedural block (H h05: a function formal
starts golden's span; h03), an initialized unpacked declarator (c47), a
non-ANSI port header (c46, where golden moves no end and the base is
right), more than one top (c48).

### § unitNamedDimsElemBindsListing713 (R11U713_NDELEM_OFF)

src/TypeEmit.cpp (makeTypespec's array-element arm, and emitArrayVar's
element parent).  The element of a module-body variable `sh_t a [N]` of
such a `$unit` typedef binds the listing object itself, in the elaborated
element variable and the definition net, and the listing keeps the design
as its parent; the base bound § arrayElemTdClone42's per-declaration named
clone (parented at the element variable).  Pair: N n01 against n02 (a
`$unit` vector typedef keeps the clone); a package typedef of the same shape
is not this law's (n03).  Abstains: a net declaration (n05), a port's
internal variable (n10, U c20), a generate block's declaration (n07, n11).

### § unitNamedDimsUnpackedNoNetType713 (R11U713_NDNETTYPE_OFF)

src/ModuleEmit.cpp (emitModuleDef's definition-net net type).  The base's
`aliasOfAlias0` (the `$unit` typedef of a named vector typedef with packed
dimensions is never rebound by Surelog, so its definition net prints no net
type) read only a declarator without unpacked dimensions; with them
§ unpackedAliasNetType65's element fence took the `$unit` element alias for
a local one and printed 36.  Golden prints none (N n01, n06, the target).
Pair: N n01 against n02 (a `$unit` vector typedef prints 36).  Abstains: a
net declaration (n05, golden prints the keyword's 1), a port (n10), the
interface definition road (H h02, where golden prints none too: the
residue of this pass), a module-local typedef (n04).

Clauses and their cases: CLAUSES.

## Grid coverage (both modes)

Cells: tests/probe/r11u713repro/cases/U, N, H (39 cells, STRICT_EQUAL in
both modes on the final binary), residues tools/probe/r11u713repro/cases/U,
N, H (19 cells) and F (the const_func_case_chain decode: f08, f10, f11 not
equal, 8 more cells equal on the base and on this pass's binary).  The cells cover one,
two and three instances (N n08, n09), a generate-for of three instances
(n12), a generate-if instance (H h06), parameter overrides of the
dimension (H h01), two `$unit` named-dims typedefs (H h04), an
`always_comb` writer (n13), an ascending dimension (n14), several
declarators and dimensions (U c27, c26), name order and instance order
(c07, c13-c15, c28, c29), a net, a port, generate blocks, a subroutine
formal, a procedural local and an interface (the abstentions).

- Golden differs from the base in 48 of the 58 U, N, H cells; this pass
  gets 29 of them right (strictly equal in both modes); every other
  changed cell reads nearer golden.  Base-equal cells: 10, all still
  equal.
- Pass 695's `$unit` residues un/u02, u03, u05 read STRICT_EQUAL in both
  modes now.
- Objects neither golden nor the base has (idnew): 0 in every cell, both
  modes; lcobjects.sh flags none (no golden object lost, no new unreached
  object, no reached surplus).
- R11U713_OFF: 142 cell runs byte-identical to the base binary.
- No crash: exit status 0 of our binary in every cell, both modes; each
  cell is legal for slang and Surelog in both modes (no `error`, no `SNT:`
  or `ERR:`).

## Predicted movers (written before the gate)

uhdm2rtlil: typedef_packed_alias_elem_dyn_row_select converts to EQUAL in
default and testflags.  No other target row moves.  Probe cases of earlier
passes and Surelog suite rows that use a `$unit` typedef of a named vector
typedef with packed dimensions (arrays03's `typedef reg8_t [0:3]
reg2dim1_t;` shape) in a module may change toward golden (the listing's
span, an unpacked element's binding); no row is expected to leave EQUAL.

## Residues

- const_func_case_chain: the replay's return owner (F f10, f11; f08 adds
  the override's BIN form): pass 712's ground.
- `$unit` named-dims listing: generate-block uses (U c30, c31), subroutine
  and procedural uses (H h05, h03), initialized unpacked declarators (c47),
  two tops (c48), the interface's definition net type (H h02), a net
  declaration and a port of the shape (N n05, n10, U c20, c43), a package
  or module-local typedef of the shape (N n03, n04), scalar nets (U c11),
  initialized scalars (U c23, c24: an unrelated difference of golden's
  initializer).
