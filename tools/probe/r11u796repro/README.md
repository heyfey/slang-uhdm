# r11u796repro: package parameters typed by a typedef of a typedef

Pass 796 (implementer). Targets, from the brief:

1. A parameter typed by a typedef of a typedef in an imported package
   (`typedef bit [3:0] f0_t; typedef f0_t ff_t; parameter ff_t PA`; cell
   tools/probe/v11u791repro/cases/L/l02_td_of_td_depth2).
2. The instance of a typedef that is the ELEMENT type of another typespec
   (r11u737 A/a03, A/a17, r11u708 A/a15, r11u284 E/e02_lptype: the 45 cases
   where § ownAliasHeadNotElem791v abstains).
3. `typedef p1::ff_t ff_t`: golden's same-name links (v11u791 L/l04, M/m03).

Two laws landed for target 1; targets 2 and 3 are named residues (below).

## Golden's shape (step 0, read by object keys)

Every IMPORT COPY of the package parameter (the module's DEF and TOP
listings, once per import route; an importing package's DEF and TOP
listings) carries a deep copy of the typedef's whole alias chain, separately
under the parameter, under the param_assign's Lhs and under the Rhs
constant's reference:

    work@top.PA -> ff_t -> work@top.PA.ff_t -> f0_t -> work@top.PA.ff_t.f0_t -> f0_t (no alias)
    Rhs: work@top -> ff_t -> work@top.ff_t -> f0_t -> ...
    in a package: t::PA -> ff_t -> t::PA::ff_t -> f0_t -> t::PA::ff_t::f0_t -> f0_t

Each copy is parented at its reference, named bare; each alias reference is
named by its own copy's bare name (§ impTsAliasRefOwnName402v). Every link's
instance is the home's TOP package (`up#TOP`), except in a package
DEFINITION listing (`t#DEF`), whose param_assign Lhs and Rhs chains take the
home's DEF package (`up#DEF`); the parameter entry there keeps `up#TOP`.
The home package's own PA shares the listing `up::ff_t` (golden and ours).

The base shared the typedef's listing object from every copy (the
alias-of-alias shares of drainDefParamTs and patchParamTypespecs, measured
for a module's own typedef, which keeps them), and wrote no Typedef_alias on
the bare middle copy of a BIT target (it did for logic).

Depth 1 (`typedef bit [3:0] ff_t`, pass 409): ours parents the chain at the
parameter and the constant shares it; golden copies under each reference
(s01: golden 36 typespecs, ours 31). That is comparator-equal only (s01, s05,
t02 STRICT_EQUAL) and is not rewritten here (master's condition 2).

## Law A: § pkgTdOfTdBitMidAlias796 (`R11U796_BITMIDALIAS_OFF`)

Site: src/ParamEmit.cpp, the package typedef emission's alias-of-alias
branch. The bare middle copy of a package typedef of a typedef whose target
is a BIT type gets the Typedef_alias the LOGIC one already gets (deferred
through pendingAliasChainTgt to the target's top listing object). Golden:
`up::ff_t -> f0_t -> up::f0_t` for bit and logic alike; the base wrote
`RHS: <null>` at the middle's alias, the first uhdm-cmp divergence of every
bit cell of grid T.

| clause | B/A | pair or residue |
|---|---|---|
| the middle copy is a bit_typespec (logic already has it) | B | tests/.../T/t14_d2_modparam (CMP_FAIL -> STRICT_EQUAL) against tests/.../T/t24_d2_modparam_logic (STRICT_EQUAL, same bytes) |
| the target is written as a plain name | B | t01 against tools/.../T/t18_d2_qualtd (golden has no bare middle for `up::f0_t`) |
| the target's own target is not a packed array of a typedef | B | t01 against tools/.../T/t20_d2_pkdarr (golden lists it as packed_array_typespec) |

## Law B: § impTdOfTdChainCopy796 (`R11U796_TDTDCHAIN_OFF`)

Helper impTdTdChain796 (src/UhdmExporter.cpp, after impTsChain402): a deep
copy of a typedef's alias chain under a reference (impTsCopy402 for the
head, impTsChain402 for the rest), every link at one instance. Sites:

- drainDefParamTs (definition listings): the import copy's parameter
  reference and its Rhs reference are recorded (LawState tdTdRecs796) and
  copied right after pendingAliasChainTgt binds the middle's alias
  (UhdmExporter.cpp). Instance: home TOP; in a package definition listing
  the Lhs (parented at its param_assign) and the Rhs take the home's DEF.
- patchParamTypespecs (elaborated module listings): the alias-of-alias share
  becomes a chain copy at the home's TOP.
- tdTdTopPkg796 (elaborated package listings, before § 133): a TopPackages
  import copy whose definition twin holds a chain gets its own, parameter
  and Rhs.
- § impPaLhsDisjointClone133's Lhs copy: a Lhs cloned from a parameter that
  holds a chain gets its own chain (home DEF in a package definition
  listing, the chain's instance elsewhere).

| clause | B/A | pair or residue |
|---|---|---|
| an import copy of a package parameter | B | t01 (CMP_FAIL -> STRICT_EQUAL) against t14 (module's own parameter: law A only) |
| the declared type is a typedef of a typedef | B | t01 against tests/.../T/t02_d1_mod (plain typedef: 409's copy, same bytes) |
| integral packed array canonical type | B | t01 against tests/.../T/t07_d2_enum (golden shares the enum chain, same bytes) |
| struct target | A | tools/.../T/t08_d2_struct (golden copies one head aliased to the target's listing) |
| int / scalar bit target | A | tools/.../T/t05_d2_int, t23_d2_scalarbit (golden 3 heads, base already 7 from another writer) |
| target written qualified | A | tools/.../T/t18_d2_qualtd, t22_d2_otherpkg (golden copies two links; our listing keeps a middle) |
| the target's target is a typedef or a packed array of a typedef | A | tools/.../T/t03_d3_mod, t20_d2_pkdarr (our listing chain is not golden's) |
| instance home TOP, package DEF listing's Lhs/Rhs home DEF | B | tools/.../T/t17_d2_pkgonly against t01 |
| a second elaborated listing of the same parameter in one scope | A | tools/.../T/t19_d2_export (ours lists PA twice in work@top, golden once) |
| a package parameter neither listed nor parented at its param_assign | A | tools/.../Y/y02_import_routes (`r::PB`: golden's third Lhs, ours parented at the package) |

## Grid T (both views, against land791.bin)

| cell | base | patched |
|---|---|---|
| t01 bit depth 2, module importer; t06 logic; t09 localparam; t10 explicit `import up::PA` | CMP_FAIL | STRICT_EQUAL |
| t14 module parameter of the imported type | CMP_FAIL | STRICT_EQUAL (law A) |
| t02 plain typedef, t07 enum, t24 logic module parameter | STRICT_EQUAL | same bytes |
| t17 package-only importer, t19 export | CMP_FAIL | STRICT_NOTEQUAL line (residue R1) |
| t04 (= l02), t13 class importer, t15 variable, t16 generate | CMP_FAIL | CMP_FAIL, typespecs under golden 44 -> 5 (t04), 40 -> 10 (t13), 21 -> 8, 24 -> 6 |
| t03 depth 3, t12 qualified read, t23 scalar bit | CMP_FAIL | CMP_FAIL, law A only, toward golden |
| t05 int, t08 struct, t11 module's own typedef, t18, t20, t21, t22 | CMP_FAIL | same bytes |

Measures on every moved cell (grid T, S, y02, the moved neighbours, both
views): idlist195 (kind, name, parent kind): no triple that neither golden
nor the base has. Per typespec key (kind, name, parent chain to the third
non-typespec ancestor, instance): no key above both golden and the base
except instance-only differences (counted without the instance: 0):
(a) the third link law A gives pass 402/408's unit-import and class chains
(tools/probe r11u409 IM/im11, v11u409 VI/vi04, v11u402 VI2/vj03, r11u408
UC/uc02) carries those chains' DEF instance, where golden has TOP on every
link of them (the 402 chain's instance, base); (b) t16's `up::f0_t` module
listing moves TOP -> DEF, golden's instance for that listing, the object
parented at the generate instance by the base.

Switches: `R11U796_OFF=1` gives land791.bin's bytes on all 72 databases of
grid T, S, y02, l02/l04/m03 and the element cells.

## Master's held-out y02

Typespecs golden / base / patched: parse 475 / 246 / 393, elab 460 / 241 /
385. Missing (by key, parse) 386 -> 239. What is still missing: `ff_t`
(PA's depth-1 chains, 123) and `sl_t` (PC's depth-1 chains, 96), the
409 depth-1 shape (comparator-equal shape, not rewritten); `gg_t` 13 (the
abstained `r::PB` Lhs and the TOP-module route count); 4 class typespecs.

## Held-out neighbours

Probe directories of passes 112, 243, 279, 402, 408, 409, 467, 478, 587,
708, 737, 787, 788, 790, 791, 250, 284, 18, 187 and their verifiers (2315
cases, both views): 4596 same bytes, 22 rejected by both binaries alike, 12
moved = six residue cells under tools/probe (r11u408 UC/uc02, r11u409 IM/im11,
r11u791 C/c04_td_of_td, v11u402 VI2/vj03_unit_import_chain, v11u409 VI/vi04,
v11u791 L/l02_td_of_td_depth2), all CMP_FAIL before and after, all toward
golden (under-golden typespecs 37 -> 15, 53 -> 32, 3 -> 3, 34 -> 12, 37 -> 15,
44 -> 5), measured as above.

## Residues

- R1 (t17, t19, also in t04/l02, t13): a module listing's copy of `up::ff_t`
  reached through `import t::*` has the target's span (3:11-3:20) and an
  alias in golden; ours the typedef name's span (4:11-4:15), no alias. Base.
- R2 (t03, t20): our listing chain at depth 3 and for a packed array of a
  typedef is not golden's (an extra middle; a bit_typespec where golden has
  packed_array_typespec).
- R3 (t18, t21, t22; target 3, v11u791 L/l04 and M/m03 same bytes): a
  qualified target `typedef p1::f0_t ff_t` has no bare middle in golden
  (the listing aliases the target's listing; the import copy is two links,
  the second at the target's home TOP). Ours keeps a middle copy. One rule
  for the listing, then law B's copy applies; not done here.
- R4 (t05, t08, t23): non-vector targets (int, struct, scalar bit): another
  writer already copies seven heads where golden has three (int, scalar), or
  golden copies one head aliased to the listing (struct).
- R5 (target 2, the element head; r11u737 A/a17, A/a03, r11u708 A/a15,
  r11u284 E/e02_lptype, all STRICT_EQUAL, instance only): golden's TOP and
  DEF package listings SHARE `p::a_t` and `p::f_t` (parented at the TOP
  package, the DEF instance written by the definition walk,
  § topPkgTdDefWalkKeepsDef231); ours parents `p::a_t` at the DEF package and
  keeps `p::f_t`'s TOP listing at TOP. The element head's instance follows
  from which listing object the element reference binds: a listing-sharing
  cause in the 231/737 writer, more than one rule; 46 probe cases, 64
  element-headed targets (v11u791 README).
- R6 (y02 `r::PB`, t19): ours' import-route listing counts differ from
  golden's (a third PB in r#DEF parented at the package, a second PA in
  work@top); law B abstains there.
- R7 (pass 402/408 chains): the unit-import and class chains are instanced at
  the home's DEF where golden has TOP (base); law A lengthens them by
  golden's third link, which follows the chain.

## Gate (final binary, stages probe surelog uhdm2rtlil svtests, exit 0)

- probe: `regressions=0 conversions=0 changes=0 only-fresh=128
  only-committed=0`; the 8 new cases of this pass read EQUAL (strict equal),
  the other 120 are the unpromoted cases of passes 791 and 792 in the base.
- surelog: `regressions=0 conversions=0 changes=0`.
- uhdm2rtlil: `regressions=0 conversions=0 changes=0`.
- svtests: `regressions=0 conversions=2 changes=0`: uvm_param_vif_config_db
  and uvm_wait_for_signal, the conversions of passes 791 and 792 (base).

Content scan (the gate against control base791): 62036 pairs differ in
bytes, 62026 STRICT_EQUAL, 2 RAW_STRICT_EQUAL (r11u123canon
arms/t07_nested_struct_dag16 and sv-tests tnoc, the raw walk, as in pass
791's scan), 8 ONLY_SWEEP (the new cases of this pass). Content moved: the
8 new cases only. No suite row's database moved in content.

The prediction written before the gate (no mover of this pass in any
stage) held.

Surelog bugs: none found.

No independent verifier ran inside this pass; the master's verifier pass
follows.
