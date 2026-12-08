# Pass 620 (r11u620repro): a signal of a parameter type takes the type the instance binds

Implementer pass. Base: 68150a5ed (dev/slang-v12.2-surelog-v1.95-uhdm-v1.95-uhdm2rtlil-v0.71.3).
Direction in every diff below: LHS / `-` / golden = Surelog v1.95; RHS / `+` = ours.
An independent verifier is expected to follow (campaign pass).

## The rule of the source

Surelog v1.95 commit b12f15bcdd ("A signal of a parameter type takes the type
the instance binds") changed `CompileType.cpp compileTypespec`: a type name
that is one of the INSTANCE's own type parameters
(`ModuleInstance::getTypeParams`, filled by DesignElaboration from a named
`.T(x)` and from a positional data-type actual, DesignElaboration.cpp ~2538 /
~2593) is resolved through `bindInstanceTypeParam` (~730): the typespec the
override compiled to in the PARENT's context (ElaborationStep.cpp ~1860) is
`clone_tree`d for this instance when it is self-contained (owned by a package,
or a `::` name with no owner).  Before, the definition's default was used.

What golden shows (grids below), as a rule of the source:

- Bound: a declaration written with the parameter's bare name `T` in the
  elaborated instance of a module (a port `T a`, a body net or variable
  `T r`, `var T r`, an unpacked array `T r [N]`) and a body signal of an
  interface, when the override is NAMED and its type is a PACKAGE typedef
  (vector, int, struct, union, enum, a typedef of a typedef, a packed array
  of a typedef), also when it reaches the instance through a relay `.T(T)`
  and when packed dimensions are written in the actual (they are dropped).
- Not bound: a positional override (the Parameter Surelog builds holds no
  package-owned typespec), a `$unit`, module-local, builtin or class-scoped
  actual, a default, a generate block's signal, a function's formal and local
  (x01), a typedef of `T` (x02), `T [1:0] r` / `T [1:0] a` (dimensions on the
  declaration: p02 unchanged, s05 another cause), an interface's own port.
- The clone: a vector / int typedef is named bare (`w_t`, the LAW S copy);
  a chain of typedefs is cloned link by link, each bare, each parented under
  the reference that holds it, its references named through the chain
  (`a_t`, `a_t.b_t`; `row_t.ut_e`); a struct/enum written with its body keeps
  its qualified name (the copy reads equal to the listing object); a typedef
  of a struct or enum typedef is a bare struct/enum copy (`a_t` with alias
  `pk::b_t`, members cloned, member links `a_t.x`).
- The kind follows the bound type: an all-logic struct is a `struct_net`
  (even `var T r`), an unpacked array of it an `array_net` of struct_nets;
  a struct whose member scan finds an enum / atom / 2-state member stays a
  `struct_var` and keeps the listing object; a vector keeps `logic_var`.
- The type parameter's own listed typespec is the bound clone (bare) when
  the override is written as a bare identifier (`.T(w_t)` through an import,
  `.T(T)` relay); a qualified `.T(pk::w_t)` lists the package's object.

## Census by cause (first table)

The 56 probe cases of cause D (tools/probe/r11u615repro/census.tsv), on the
final binary (default mode, the probe stage's):

| cause | laws that move the case | cases | STRICT_EQUAL |
|---|---|---|---|
| D-port: a port `T a` carries the default's typespec | tpPortBindsPkgOvr620 (+ chain clone) | 27 | 27 |
| D-port+net: struct port / signal is a struct_net of the bound type | tpPortBindsPkgOvr620, tpSigPkgOvrIsNet620, tpNetBindsPkgClone620, tpArrPkgOvrIsNet620 | 13 | 12 (vt21 residue) |
| D-net: body struct signal / array of struct | tpSigPkgOvrIsNet620, tpNetBindsPkgClone620, tpArrPkgOvrIsNet620 | 7 | 7 |
| D-list: listed type parameter is the bare clone (import / relay) | tpListBareBound620 (+ the above) | 7 | 7 |
| other: class parameter listing (v11u442 VM/vm06) | none | 1 | 0 |
| other: cast `tt'(i)` to T in a port connection (v11u551 CT/a09) | none (abstention) | 1 | 0 |

Total 53 of 56 STRICT_EQUAL. Residues: v11u305repro VT/vt21_tp_ovr_pkgstruct
(golden clones a body struct and names its member's package typedef bare:
abstention of tpNetBindsPkgClone620), v11u442repro VM/vm06 (another cause:
the class typespec's parameter listing; untouched bytes), v11u551repro
CT/a09_pkg_typedef_as_tp (a cast to T in a connection binds the bare clone
`p_t`; abstention, untouched bytes).

The seven suite tests (both modes, frozen final binary, verify_golden.py):

| test | before | after | reading |
|---|---|---|---|
| surelog TypeParamSignalOverride default | CMP_NOTEQUAL | CMP_EQUAL / strict equal | converted |
| surelog TypeParamSignalOverride testflags | CMP_NOTEQUAL | STRICT_NOTEQUAL fullname(1) | toward golden; the interface signal's body-struct clone names its member link through the signal in --elabuhdm (`work@dut.dif.req_payload.p::data_req_t.we`): the vt21 abstention |
| surelog ClassAliasScopeType (2 modes) | CMP_NOTEQUAL | CMP_NOTEQUAL, same first divergence | another cause (`narrowTsum` class alias struct) |
| surelog LocalParamShadowsImport / u2r local_param_shadows_import (2 modes each) | CMP_NOTEQUAL | same first divergence | another cause (a module parameter typed `p::copro_t`, not a type parameter) |
| u2r pattern_index_key_struct_array (2 modes) | CMP_NOTEQUAL | same first divergence | another cause (local `pair_t` struct) |
| u2r iface_typeparam_struct_member_bind (2 modes) | CMP_NOTEQUAL | CMP_NOTEQUAL, first divergence moved later | the interface signal binds now; next: the interface PORT view `work@dut.u.m` (cause of p11/x12) |
| u2r struct_port_array_elem_member_partsel (2 modes) | CMP_NOTEQUAL | CMP_NOTEQUAL, first divergence moved later | now at the body-struct clone's member typedef `reps_t` named bare (the vt21 abstention) |

## Laws

All under `R11U620_OFF`; each has its own switch.  With every switch set the
grid's databases are byte-identical to the pristine base (checked on every
cell, 0 differences).

| law | switch | site | rule |
|---|---|---|---|
| § tpPkgBound620 | (predicate) | src/EmitHelpers.h | the package typedef a named override binds, through relays and packed dims of the actual |
| § tpPortBindsPkgOvr620 | R11U620_TPPORT_OFF | ModuleEmit.cpp child port vpiTypedef | the port carries the clone (UhdmExporter::tpPkgBoundTs620) instead of the default |
| § tpSigPkgOvrIsNet620 | R11U620_TPNET_OFF | TypeEmit.cpp makeVar, ModuleEmit.cpp typeParamTyped | a bound struct port / signal is decided as a `pk::s_t` one is (struct_net), not the 112 / overridden-port struct_var; module bodies only |
| § tpNetBindsPkgClone620 | R11U620_TPNETTS_OFF | ModuleEmit.cpp elab signal typespec; net-decl-assign fresh Lhs | a struct/union net takes the clone (an alias typedef's bare struct copy), a struct_var keeps the parameter's object |
| § tpArrPkgOvrIsNet620 | R11U620_TPARRNET_OFF | TypeEmit.cpp emitArrayVar (the 547 site) | an unpacked array of a bound packed struct is an array_net |
| § ifaceTpBindsPkgOvr620 | R11U620_IFTP_OFF | ModuleEmit.cpp interface elab struct_net | an interface body signal takes the clone |
| § tpListBareBound620 | R11U620_TPLIST_OFF | ParamEmit.cpp type-parameter listing (pkg and relay arms) | a bare-written or relayed override lists the bare clone |

Clauses and their pairs: CLAUSES.

## Grid

Cases: tests/probe/r11u620repro/cases/{P,S,A,X} (43, strictly EQUAL on the
final binary, LAW files) and the residues tools/probe/r11u620repro/cases
(16).  Axes: declaration kind (port in/out, body net, `var`, `wire`,
unpacked array, packed dims, member select, element select, cast, `$bits`,
struct member of T, typedef of T, function formal/local); bound type kind
(vector, int, struct, union, enum, struct with enum member, typedef of
struct/enum, module-local, `$unit`, class, builtin) and binding form (named,
positional, default, relay, import); instance structure (once, twice
different, twice same, three levels, generate-for, generate-if, instance
array, interface child, grandchild port connection).

Default mode, 59 own cells + the 56 D cases (115):

- cells where golden differs from the base: 96 (base NOT_EQUAL /
  STRICT_NOTEQUAL)
- cells the final binary gets strictly equal: 96 of 115 (77 converted,
  19 equal before and after)
- cells still not equal: 19 (residues below), every one equal to or closer
  to golden than the base (dump-diff line counts never grow; 15 of them
  byte-identical to the base)
- cells with an object neither golden nor the base has (idnew.py): 1,
  P/p10_unpacked_port: the port's bare clone `w_t` golden has, beside the
  base's own (pre-existing, unreachable) aliased `w_t` that golden does not
  have.  No other cell.

`--elabuhdm` (the same 115 cells): 74 converted, 19 equal both; s11, s13
and v11u291 VT/vt36 STRICT_NOTEQUAL from NOT_EQUAL (the body-struct clone's
member links named through the signal in elab mode, the vt21 abstention).

## Residues (still not equal, by cause)

| cause | cells |
|---|---|
| positional override (golden: default at the base differs elsewhere) | P/p03, S/s08, A/a08 |
| `wire T r` net type (independent of the override: s24) | S/s20, S/s24, A/a07 |
| interface's own port | P/p11, X/x12 |
| packed dims on the signal `T [1:0] r` | S/s05 |
| array element typespec of an unpacked port / vector array (547 family) | P/p10, A/a02 |
| `$unit` typedef listing names | S/s09 |
| class typedef | P/p14 |
| alias struct with enum member: package listing names | S/s21 |
| function formal / local | X/x01 |
| typedef of T | X/x02 |
| body-struct clone with package-typedef member | v11u305 VT/vt21 |
| cast to T in a connection | v11u551 CT/a09 |
| class parameter listing | v11u442 VM/vm06 |

## Predicted movers (written before the gate)

- probe: the 53 D cases above (CONVERSION) and the 43 new cases of this pass
  (new rows); no other probe row moves.
- surelog: TypeParamSignalOverride default CONVERSION; TypeParamSignalOverride
  testflags CHANGE (CMP_NOTEQUAL -> STRICT_NOTEQUAL); details of
  iface_typeparam_struct_member_bind / struct_port_array_elem_member_partsel
  may change (still CMP_NOTEQUAL).  Rows whose design overrides a type
  parameter by name with a package type may change content while staying
  open (content scan).
- uhdm2rtlil: no CONVERSION predicted; the two rows above stay CMP_NOTEQUAL.
- sv-tests (not run by the implementer): rows overriding a type parameter by
  name with a package typedef may move toward golden; none predicted by name.

## Gate

`tests/sweep.sh --corpus "probe surelog uhdm2rtlil"` on the frozen final
binary (the implementer's stages; sv-tests and downstream not run): exit 0.

    probe       regressions=0 conversions=54 changes=0 only-fresh=43
    surelog     regressions=0 conversions=2 changes=2
    uhdm2rtlil  regressions=0 conversions=8 changes=0

Movers against the prediction:

- probe: the 53 predicted D cases, plus r11u184repro cases/T/t04_pkg_enum
  (not predicted: a cause-Z row of pass 615's census whose `T r` / ports of a
  named package-enum override now take the bound enum; the same rule).
  The 43 new cases read EQUAL (only-fresh).
- surelog: TypeParamSignalOverride default CONVERSION, testflags CHANGE to
  STRICT_NOTEQUAL fullname(1) (predicted); TypeParamOverride default
  CONVERSION and testflags CHANGE to STRICT_NOTEQUAL fullname(1) (not
  predicted by name: `resp_t err_resp` of a named package-struct override,
  the same rule; testflags is the vt21-type elab member-link name).
- uhdm2rtlil: 8 conversions not predicted by name, both modes each of
  TypeParameterAsPortTypeWithStruct, typaram_struct_array_elem_read,
  typaram_struct_array_pattern_write, typeparam_nested_member_port_actual:
  all a struct port / signal / array of a type parameter overridden by name
  with a package struct (the laws' own cells).  The four uhdm2rtlil target
  rows of the brief stay CMP_NOTEQUAL (other causes, table above).

## Content scan (gate against the control sweep of the base)

`scripts/content_scan.sh`: 83 NOT_EQUAL + 35 STRICT_NOTEQUAL pairs (and 3
RAW_STRICT_EQUAL), 43 ONLY_SWEEP (the new cases).  After the gate's movers
are set aside, 52 open rows remain; they were re-read by
running the PRISTINE base binary on each row's own command line in this
worktree and comparing that database with the gate's (`uhdm-strictcmp
--canon-fullname 2`), which removes the checkout-path noise of a worktree
scan (the embedded file paths of `$error` strings and file names):

| rows | reading |
|---|---|
| 45 (every ibex_* row both modes, prim_lfsr_perm, SimpleUVM, MiniAmiq, SeqDriver, ApbSlave, Scoreboard) | STRICT_EQUAL to the base: path noise only, no content moved |
| uhdm2rtlil iface_typeparam_struct_member_bind (2 modes) | moved: the interface body signal now binds `p::data_req_t` as golden does; the first divergence moved later (the interface port view `work@dut.u.m`, cause of P p11 / X x12) |
| uhdm2rtlil struct_port_array_elem_member_partsel (2 modes) | moved: the port / signal of the bound struct now golden's; first divergence later, at the body-struct clone's member typedef `reps_t` named bare (the vt21 abstention) |
| uhdm2rtlil typeparam_cast_in_genblock (2 modes) | moved: the first divergence moved from the instance `u`'s variables (now golden's) to a cast `narrow_chan_t'(...)` inside a generate block, golden `pk::narrow_t` (the a09 abstention: a cast to T) |
| probe v11u305repro VT/vt21_tp_ovr_pkgstruct | moved toward golden (dump diff 45 -> 8 lines), the vt21 abstention |

No open row moved away from golden.
