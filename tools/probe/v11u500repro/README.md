# v11u500 — verification of r11u500 (§ bitsTypeParamElabFolds500, § bitsTypeParamSigDefKeeps500, § bitsKeptArgBindsNet500, § defParamKeptSysCallArgBare500)

Verdict: **ACCEPT-WITH-FIX**. Base cc7a03478, implementer patch /tmp/r11u500.patch applied clean
(56 files). Binaries: pristine 175857dfcb089e16e0e5048d514dfed7, implementer ea03bffad92ae97c8a8e5fa26ddc831c,
final (with the two fixes below) 488d55705380c35a84f2e2fd2b7b5c3a. Control /tmp/int498.

## Reproduction (final binary)

- Full probe stage, 32418 control rows: 59 NOT_EQUAL -> EQUAL, 3 NOT_EQUAL -> STRICT_NOTEQUAL
  (r11v167 ts/t08, v11u110 a03_genfor_instarray, v11u93b107 r05_rt_ovr_samename), 0 away, 0 rows
  whose strict detail changed at the same status. The implementer's movers reproduce exactly; the
  three first-build regressions (r11u107 o05_top_chain, r11u152 t07_corpus_shape, r11v45 v8) are EQUAL.
- Implementer grid (23 gate cases): every cell as the README states (19 EQUAL, 4 STRICT_NOTEQUAL).
- uhdm2rtlil, 44 tests x 2 modes (24 whose sources read `$bits` and `type`, 20 random): bits_of_type_param,
  eval_module_stale_wire, type_param_override_elem_sel CMP_NOTEQUAL -> CMP_EQUAL (strict equal) both
  modes; every other row unchanged (48 CMP_EQUAL, 26 CMP_NOTEQUAL, 6 STRICT_NOTEQUAL, 2 SLANG_REJECT).
  packed_array_struct_port_sel reads CMP_NOTEQUAL on the pristine binary too, against CMP_EQUAL in
  results/golden_uhdm2rtlil.csv: not this pass.
- Surelog suite, the 6 tests reading `$bits` and a type parameter (control names, fenced excluded):
  unchanged (GenForBitsTypeParamNested, TypeParamBitsOverride CMP_EQUAL; PositionalTypeParam
  STRICT_NOTEQUAL; TypeParamBitsBoundType, TypeParamPortBits CMP_NOTEQUAL; ClassScope SLANG_REJECT).
- Boundary: 300 random probe cases outside the `type`/`$bits` filter, 300 of 300 byte-identical to pristine.

## Switch-off identity

| run | cases | byte-identical |
|---|---|---|
| `R11U500_OFF=1` final vs pristine, grid (23 + 3 implementer residues not run, 40 attack) | 63 | 63 |
| `R11U500_OFF=1` final vs pristine, every probe case reading `type` or `$bits` | 3235 | 3235 |
| `R11U500_OFF=1` final vs pristine, 20 random probe cases | 20 | 20 |
| `R11U500_OFF=1` final vs pristine, uhdm2rtlil 44 tests x 2 modes (2 rejects write nothing) | 86 | 86 |
| `R11V500_OFF=1` final vs implementer binary, grid | 63 | 63 |
| final vs implementer binary, every `type`/`$bits` probe case | 3235 | 3229 (the 6 attack cases of the fixes) |

Each switch alone on the grid changes only its own cases: ELABFOLD 39 databases, SIGDEFKEEP 14,
KEPTARGBIND 8, KEPTSYSARG 2, R11V500_PKGTP 2 (a33, a40), R11V500_CHAINDEF 3 (a18, a19, a38).

## Breaks found and fixed

1. **Package type parameter read from an instance** (att a33, a40): `$bits(pt2::pw_t)` in a module or
   interface localparam. Golden keeps the call in every view; pristine kept it; the implementer's
   law 1 folded it (`UINT:8`, `UINT:10`). `boundTypeParamTypespec` resolves a bare name through the
   ModuleInstance only. Fix: `bitsTypeParamElabFoldable500` (src/EmitHelpers.h) abstains when the type
   parameter is not inside an InstanceBody, under `fixOn(500, "R11V500_PKGTP_OFF")`. a33 and a40 are
   byte-identical to pristine again (residue: a package-level difference unrelated to the law).
2. **Member chain under a struct default** (att a19, a38 leaf2, a39): law 2 kept every member/select
   chain in the definition view. Golden folds `$bits(r.a)` = `UINT:4` and `$bits(r.b)` = `UINT:2` when
   the default (`pm::s_t`) has the member (Surelog `decodeHierPath` walks the default's typespec);
   keeps only the bare `$bits(r)` (`unbound_type_param_arg`), a member missing from the default
   (`$bits(r.c)`, a38 leaf2; tb11's default `logic`) and a union member (a39). Fix:
   `defaultResolvesChain500` (src/EmitHelpers.h) compiles the written default in the parameter's
   scope and walks the chain (struct members, array/integral selects; a union does not resolve);
   law 2 claims a chain only when the default does not resolve it, under
   `fixOn(500, "R11V500_CHAINDEF_OFF")` (src/ExprEmit.cpp `srlgBitsFoldArg`). a19 now differs from golden
   only in the elaborated u2 (golden sizes the member through the DEFAULT even when overridden,
   `UINT:4` for a `logic [9:0]` member: pristine residue).

## Attack grid (40 cases; pristine / implementer / final)

| case | axis | pristine | implementer | final |
|---|---|---|---|---|
| a01 a02 | defaults chained at three / two levels, each level overridden | NOT_EQUAL | EQUAL | EQUAL |
| a26 | parent relays its own type parameter into a chained child | NOT_EQUAL | EQUAL | EQUAL |
| a21 | body `localparam type loc_t = d_t` (abstains) | NOT_EQUAL | EQUAL | EQUAL |
| a03 a04 a05 a06 a07 | default package typedef / struct / enum / unpacked array / atoms | NOT_EQUAL | EQUAL | EQUAL |
| a08 | overrides by packed arrays of 1-3 dimensions | NOT_EQUAL | EQUAL | EQUAL |
| a14 | `$clog2`, products, conditional, `%` of two type parameters | NOT_EQUAL | EQUAL | EQUAL |
| a15 a27 | nested pass-through; generate-for / generate-if instances | NOT_EQUAL | EQUAL | EQUAL |
| a16 | interface with a type parameter, with and without override | NOT_EQUAL | EQUAL | EQUAL |
| a31 | string type parameter beside a sized one | NOT_EQUAL | EQUAL | EQUAL |
| a29 | `$bits(r)` in a function body and an always block | NOT_EQUAL | EQUAL | EQUAL |
| a36 | two signals over two type parameters in one sum | NOT_EQUAL | EQUAL | EQUAL |
| a17 | program with a type parameter (control) | EQUAL | EQUAL | EQUAL |
| a10 | `$bits(T)` in a generate condition | NOT_EQUAL | STRICT_NOTEQUAL (value) | STRICT_NOTEQUAL |
| a35 | kept `$bits(r)` passed to a function with a parameter actual | NOT_EQUAL | STRICT_NOTEQUAL (line) | STRICT_NOTEQUAL |
| a34 | signal over the type parameter in a generate block (control) | STRICT_NOTEQUAL | STRICT_NOTEQUAL | STRICT_NOTEQUAL |
| a33 a40 | package type parameter from a module / interface | NOT_EQUAL | NOT_EQUAL (**break**) | NOT_EQUAL (= pristine bytes) |
| a19 | member of a signal over a struct default | NOT_EQUAL | NOT_EQUAL (**break**: def view kept) | NOT_EQUAL (def view right) |
| a38 | member select / member missing from the default | NOT_EQUAL | NOT_EQUAL | NOT_EQUAL |
| a39 | member of a signal over a packed-union default | NOT_EQUAL | NOT_EQUAL | NOT_EQUAL (def view kept as golden) |
| a09 a11 a12 a13 a18 a20 a22 a23 a24 a25 a28 a30 a32 a37 | residues (below) | NOT_EQUAL | NOT_EQUAL | NOT_EQUAL |

Every NOT_EQUAL -> NOT_EQUAL cell was checked object by object (dump hunks of pristine vs final,
each matched against the golden): no hunk where pristine matches golden and final does not.
Gate cases (EQUAL or STRICT_NOTEQUAL on the final binary, LAW files): tests/probe/v11u500repro/att
(21). Residues: tools/probe/v11u500repro/cases (19).

## Residues (first differing object on the final binary, LHS golden), ranked by law relevance

1. a20: `d_t ua [4]` / `d_t [1:0] pa`: golden keeps `$bits(ua)` in the definition (the signal's type
   name is the type parameter), ours folds; law 2 claims only a signal whose type IS the alias.
2. a38: `$bits(r.a[0])` (select of a member): golden keeps the call in every view, ours folds.
3. a19: elaborated `$bits(r.a)` under an override: golden sizes the member through the default.
4. a39: elaborated `$bits(r.w)` of a union member: golden keeps, ours folds.
5. a18: definition `$bits(r[0])` under `logic [7:0]`: golden `UINT:1`, ours `UINT:8` (pristine too).
6. a11: `$bits(d_t)` in an elaborated port connection and value override: golden folds, ours keeps
   (the r11v120 t08 family the implementer names).
7. a12: elaborated cont_assign `$bits(d_t) * 2`: golden keeps the operation, ours folds `INT:10`.
8. a13: `localparam D = width()`: golden keeps the func_call, ours folds (constant function).
9. a22 (`unsupported_typespec pair_t`), a25 (struct default over a type parameter: struct_typespec
   vs logic_typespec), a30 (class_typespec), a32 (`id_t` vs `pn::id_t` typespec name), a23/a33/a40
   (package object), a24 (positional override constant), a09 (`'1` constant), a28 (`'0` constant),
   a37 (interface `logic_var` vs `logic_net`): unrelated to the four laws.
