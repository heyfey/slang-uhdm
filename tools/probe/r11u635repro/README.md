# Pass 635 (r11u635repro): five laws for three of six suite causes

Base 516fd4853. Implementer: one agent, no independent verifier has run yet
(a verify pass owns that).

## Census: the twelve target tests

| head | Surelog test | uhdm2rtlil twin | verdict on this pass |
|---|---|---|---|
| 44 | ImportPkgVarType | import_pkg_var_type | converted, both modes (one cause, one shape) |
| 34 | PkgTypedefMemberPackedDim | pkg_typedef_member_packed_dim | converted, both modes (two causes: the scoped member, the elaborated alias clone's instance) |
| 31 | InterfacePortMethodCall | iface_method_nested_query_call | converted, both modes |
| 30 | TypeParamPortBits | typeparam_port_bits_localparam | not taken: the first difference (hier_path vpiSize 1 against 5) is followed by 173 golden-only tail lines, and the twin also keeps `W_MEMBER[3:0]*W_PORT[3:0]` where ours folds |
| 42 | ClassAliasScopeType | pattern_index_key_struct_array | not taken: the two sources are not one shape, and both have long tails |
| 32 | SizeCastParamWildcard | inside_wildcard_pattern_member | not taken: golden folds a size cast of a `?`-digit literal to a BIN constant, and a long tail follows |

The census dumps live in the implementer's scratch; each verdict above is the
strict comparator's reading of the target in both modes (default, testflags).

## Laws

### § impPkgVarTdUnseenDefTs635 (src/ModuleEmit.cpp, emitImportedPkgVarNets)
With an object name (`import p1::word;`), `CompileHelper::importPackage`
(CompileHelper.cpp:127-205) copies only the entries named `word`, not the
data type. The Signal's type is then compiled in the importing module, where
`word_t` resolves to nothing. compileTypespec's last arm
(CompileType.cpp:1924-1933) builds an `unsupported_typespec` named `word_t`,
located at the type token, with no parent. The def-view net binds that object.
The predicate (`pkgVarTdUnseen635`) holds when:
- the variable or net has a bare-named alias type of its own package;
- the module imports it by name;
- the name is not visible in the module;
- no wildcard-imported package offers it.

Switch `R11U635_IMPVARTDUNSEEN_OFF`.

### § impPkgVarTdUnseenVarKind635 (src/ModuleEmit.cpp, emitHoistedPkgListing83)
The elaborated holder of such a variable stays a `struct_var`. elabSignal
reads the unsupported typespec, so the all-logic struct override
(NetlistElaboration.cpp:2133-2160) never makes it a net. A `wire` declaration
stays a `struct_net`. Switch `R11U635_IMPVARTDUNSEENKIND_OFF`.

### § pkgScopedVecMemberElemShares635 (src/TypeEmit.cpp, buildStructTs, struct and union arms)
A struct or union member written `pkg::t [d] m`, with t a logic or bit typedef
of a package, goes through the Package_scope arm (CompileType.cpp:1723-1846):
- the wrapper (logic_typespec, or packed_array_typespec for bit) is unlocated (no populateCoreMembers);
- its element refers to the package's own typedef object, with no alias clone;
- that object is the elaborated listing's copy (pq21: a parameter-sized typedef, whose elaborated copy alone holds the folded bound).

A later package's definition listing is built before that copy exists. The
element refs are therefore recorded (`pkgScopedElem635`, src/law/LawState.h)
and rebound after emission (src/UhdmExporter.cpp, beside
drainLocalEnumClone624). Switch `R11U635_PKGSCOPEDVECMEM_OFF`.

### § pkgAggElabAliasInstance635 (src/TypeEmit.cpp, the same arms)
When the aggregate is declared in a package, the per-use alias clone of a
bare-named member typedef (`k_t [1:0] m`) carries the typedef's instance in
the elaborated package listing as well as in the definition listing. A module
aggregate's elaborated clone has none (pq15, base rule).
Switch `R11U635_PKGAGGALIASINST_OFF`.

### § ifaceElemCallHierPath635 (src/ExprEmit.cpp, expression-position dotted call)
`a[0].g(x)` / `a[i].g(x)`, called through one element of an interface array in
expression position, is the same hier_path as `a.g(x)`. Its first element is
a bit_select:
- name `a`, full name `a[i]`, located at the base;
- a number index is a constant (UINT, size 64, no parent);
- a name index is a ref_obj parented at the path, with the scope-prefixed full name.

The method_func_call with its arguments follows. This is the element form
buildDottedHierPath already writes for `a[0].v`. Switch `R11U635_IFACEELEMCALL_OFF`.

The clauses and their cases are in `CLAUSES`.

## Grid

Cases that read STRICT_EQUAL are under `tests/probe/r11u635repro/cases/{IV,PQ,MC}`;
residues are under `tools/probe/r11u635repro/cases/{IV,PQ,MC}`. Every cell was
run in both modes against base and judged as follows:
- `idnew.py` (golden, base, ours) printed nothing for every cell in both modes.
- No cell holds an object that neither golden nor base has.
- The parent comparator (`--parent 3`) shows no new class of parent
  difference: the IV cells' `import_typespec` parent also shows on iv02/iv03,
  which are base-equal.

| group | cells | STRICT_EQUAL after (both modes) | of those, base not equal |
|---|---|---|---|
| IV (cause 44) | 20 | 14 | 12 |
| PQ (cause 34) | 22 | 14 | 11 |
| MC (cause 31) | 14 | 10 | 7 |

All five switches set together give base's dump, byte for byte, on iv01,
iv18, iv19, pq01, pq04, pq14, pq21, mc01, mc03 and mc16 in both modes.

Residues (cells that are not equal; each reads the same as base or nearer to
golden):
- iv07 (`p0::` vpiNetType), iv08 (file-level import), iv09 (module-local typedef), iv12 (interface: other diffs), iv13 (unpacked array), iv20 (wildcard-offered typedef);
- pq06 (enum vpiNetType), pq08 / pq09 / pq10 (module var / port / typedef: other causes), pq11 (two dims), pq12 (function formal: golden locates its wrapper), pq18 ($unit), pq22 (parameter-sized typedef reached bare: other cause);
- mc02 (definition copy of a generate continuous assignment), mc05 (port array: other causes), mc12 (variable member read in a generate), mc14 (two selects).

pq04 reads STRICT_EQUAL but differs under `--parent 3`: the alias clone binds
ep's own `ep::l_t` where golden binds sp's import copy. That binding is base's
too.

## Predicted movers (written before the gate)

Surelog stage: ImportPkgVarType, InterfacePortMethodCall and
PkgTypedefMemberPackedDim go from CMP_NOTEQUAL to STRICT_EQUAL, default and
testflags (6 rows). uhdm2rtlil stage: import_pkg_var_type,
iface_method_nested_query_call and pkg_typedef_member_packed_dim do the same
(6 rows). No regression. Other open rows with a package-scoped vector member,
an explicit import of a package variable or an interface-array element call
may move toward equal; the content scan lists them.

## Gate

Run once on the frozen final binary, stages probe, surelog and uhdm2rtlil.
Exit 0.

    probe       regressions=0 conversions=2 changes=0 only-fresh=38 only-committed=0
    surelog     regressions=0 conversions=6 changes=0 only-fresh=0 only-committed=0
    uhdm2rtlil  regressions=0 conversions=6 changes=0 only-fresh=0 only-committed=0

Movers against the prediction:
- The 12 predicted suite rows converted (ImportPkgVarType, InterfacePortMethodCall,
  PkgTypedefMemberPackedDim and their twins, default and testflags).
- Two probe rows converted that were not predicted:
  r11u279repro B/b13_module_struct_ctl and r11u305repro TQ/s05_packed_dim
  (STRICT_NOTEQUAL file -> EQUAL: the unlocated `pkg::t [d]` wrapper).
- The 38 only-fresh rows are this pass's cases.

## Content scan (against the control sweep of 516fd4853)

102 pairs moved content: 62 NOT_EQUAL, 38 ONLY_SWEEP (this pass's cases),
2 STRICT_NOTEQUAL.
- The 12 target rows.
- Path noise. Rerun with the base binary and ours in the same checkout, these
  read STRICT_EQUAL: ApbSlave, SimpleUVM, MiniAmiq, SeqDriver, Scoreboard, and
  every ibex_* row and prim_lfsr_perm (both modes). The control sweep ran in a
  checkout at another path, and `__FILE__` strings and columns carry it.
- Moved by the laws, open before and after, every one toward golden, with
  idnew printing nothing:
  - Tnoc (both modes; § ifaceElemCallHierPath635 on `receiver_if[i].get_ack()`
    and kin: every added object is one golden has in the same count; object-list
    distance to golden 1193059 -> 1187107);
  - struct_member_elem_writes_update_range (both modes; § pkgScopedVecMemberElemShares635;
    dump distance to golden 54 -> 47);
  - probe v11u290repro VT/vt19_struct_member_and_net (distance 46 -> 35).
