# r11u587repro: census head "uhdm-cmp equal, strict `type` difference" (implementer pass 587)

Base 09354cff4 (the pushed head 66e14838e plus the verified patches of
passes 585 and 583). Matrix slang v12.2, Surelog / UHDM v1.92. Direction in
every diff: LHS / `-` / golden = Surelog v1.92; RHS / `+` = ours. No
independent verifier has run on this pass yet.

## Target rows and clusters

Ten rows, five tests (uhdm2rtlil corpus), default and testflags. All ten
read uhdm-cmp equal and `tools/uhdm-strictcmp` STRICT_NOTEQUAL with the
first differing field `type` (the KIND of the object at one position of the
strict walk). The head is a shared field, not a shared rule: two clusters.

| cluster | tests | first differing object (golden / ours) | source construct | rule | this pass |
|---|---|---|---|---|---|
| F | foreach_index_signed_shift | the typespec under the `ref_var data_i` of `foreach (data_i[i])` (dut.sv 25:13): golden `logic_typespec` 10:30-10:41 (`element_t`'s default `logic [3:0]`), ours a bare unlocated `array_typespec` | a foreach in an `always_comb` of a module over an ANSI input port `element_t [Width-1:0] data_i` (packed array of a type parameter) | the iterated reference binds the typespec the ELABORATED instance declares under the name (§ foreachElabDeclTs587) | closed (both rows CMP_EQUAL / equal) |
| E | rp32_r5p_alu, rp32_r5p_bru, rp32_r5p_mdu, rp32_r5p_wbu | in the ELABORATED listing of `riscv_priv_pkg`, struct `csr_adr_t` member `perm`'s enum `csr_perm_t`, its base range left bound (riscv_priv_pkg.sv 31:21): golden `constant` INT:1 (the reduced `2-1`), ours the `operation` `2-1` | `riscv_isa_i_pkg` wildcard-imports `riscv_priv_pkg` and declares its OWN `typedef logic [12-1:0] csr_adr_t`, shadowing the imported struct of that name | a typedef that an importer's own typedef shadows is listed in its home package's elaborated view as the elaborated typedef, never as the definition object (§ pkgShadowedTdTopOwn587) | closed (all eight rows CMP_EQUAL / equal; alu and wbu also held a later `file` difference of `riscv_isa_pkg::isa_t` that the same law closes) |

## Decode

### F — the iterated reference of a foreach

Surelog compiles `foreach (<name>[...])` (CompileStmt.cpp paFOREACH) with
`compileVariable(..., Reduce::No)` on the name: `compileTypespec` on an
identifier that names no type falls out of `compileDatastructureTypespec`'s
tail as an `unsupported_typespec` named like the identifier, and the ref_var
is registered for late typedef binding (CompileType.cpp compileVariable,
the `ref_var` arm). `UhdmWriter::lateTypedefBinding` (UhdmWriter.cpp, the
`module_inst` arm, ~2840-2900) walks the parents of the reference and, at
the module instance, looks the name up in its `Variables()` (found even when
the variable has no typespec), then `Parameters()`, then `Ports()` (with a
typespec), then `Nets()` (with a typespec), and binds what it found. The
instance it reads is the ELABORATED one, so the binding is the elaborated
declaration's typespec: for `T [3:0] d` (T a typedef or a type parameter)
the elaborated variable's or net's, which is T's typespec (the packed
dimension lives on the declaration); for `logic [3:0][3:0] d` the whole
`logic_typespec` spanning both dimensions; for a packed array of a struct or
enum typedef nothing (that `packed_array_var` has no typespec: golden's
ref_typespec has no actual). The definition's statement takes the FIRST
elaborated instance's binding (cases FI).

The source reads `Ports()` before `Nets()`, but golden does not show it:
for an input port `T [3:0] d` the elaborated port's typespec is the whole
declaration (`logic_typespec` 2:19-2:26 over T) and its net's is T, and
golden binds T (FG/inport_tdpk*, FG/inport_tdpk2*, f/f03_td_port*: the
binding object equals golden's in all three after the drain reads Nets
before Ports; read Ports first, it bound the whole declaration and added
the port typespec's subtree golden lacks there). Why the source's order
does not show in golden is not decoded (the elaborated port may not carry
its typespec yet when the binding runs); the law follows golden:
Variables, then Nets, then Ports.

Ours: a port minted a bare `array_typespec` in the deferred drain of
UhdmExporter (`pendingForeachArrayTs`, which only knows array variables and
array ports), and a variable or net bound the DEFINITION's declaration
(§ foreachPackedRefDeclTs443, whose README lists the ANSI input port as its
residue 3 and the two-dimensional packed variable as residue 4: both are
this rule).

### E — a shadowed typedef in its home package's elaborated listing

A package consumed by another package shares its typedef objects into its
elaborated listing: the importer's copy when the import built one, else
the definition object (ParamEmit emitPackage, the `pkgImportedByPkg`
share). Since § pkgLocalTdBeatsImport541 the import builds no copy of a
typedef the importer's own typedef shadows, so the share fell back to the
definition object, whose bounds are unreduced. Golden lists the elaborated
typedef there (bounds reduced) whether or not an importer shadows it:
Surelog's wildcard import emplaces the home package's datatypes into the
importer's map before the local typedef overwrites the name
(DesignComponent.cpp:108-117, CompileHelper.cpp:163-168, :686-692), so the
home datatype is compiled in the importer's elaboration like the others.

## Laws

| law | switch | rule | abstains |
|---|---|---|---|
| § foreachElabDeclTs587 | R11U587_FEELABDECL_OFF (R11U587_OFF drops the pass) | src/StmtEmit.cpp (predicate, at § foreachPackedRefDeclTs443) and src/UhdmExporter.cpp (the `pendingForeachArrayTs` drain): a foreach in a module's always / initial process over a variable, or a port's net or variable, declared in that module's own body, with no array_typespec found by the drain's existing arms, binds the typespec of the elaborated instance's declaration of the name: `Variables()` (found even without a typespec), then `Nets()`, then `Ports()`, each but the first with a typespec; the definition's statement (shared by the instances) the first elaborated instance's in depth-first order. When the elaborated instance declares nothing of the name, § foreachPackedRefDeclTs443's binding stands | a subroutine (FA/a02), a generate block (FA/a01), an interface (FA/a03) or program; a module net that is no port (FG/net_*); a name declared outside the module's own body |
| § pkgShadowedTdTopOwn587 | R11U587_SHADOWTDTOP_OFF | src/ParamEmit.cpp (emitPackage, the share of a package imported by a package): in the elaborated listing of a package, a typedef with no import copy whose name an importing package (one that wildcard-imports this package) declares as its own typedef is not shared from the definition listing; it falls through to the elaborated build. With the law, a bare type name of a subroutine formal written in a package that declares its own typedef of that name no longer counts as a writer of the imported typedef of the same name (src/UhdmExporter.cpp, § tfArgTypedefLastWriter146's name-keyed writer scan) | an enum typedef (e/e13, e/e10: the elaborated build keeps the definition's unreduced base there); a package that a module, interface or program also wildcard-imports (v11u259repro VM/vm02_local_shadow_td; e/e15* against e/e14*); a typedef whose copy exists (unchanged); an explicit import (e/e12, first differs elsewhere) |

## Clauses and their golden evidence

Case paths are relative to `tests/probe/r11u587repro/cases/` (gated) or
`tools/probe/r11u587repro/cases/` (residues, marked *).

§ foreachElabDeclTs587:

| clause (as in the code) | evidence |
|---|---|
| binds the ELABORATED declaration's typespec, not the definition's | (B) FG/var_vec2 against FG/var_vec: the two-dimensional `logic [3:0][3:0] d` binds the elaborated `logic_var`'s typespec 2:3-2:19 (both dimensions) where the definition's net has 2:3-2:14; the one-dimensional control binds the same object on both sides. Also FG/var_tppk (`T [3:0] d`, T a type parameter): golden binds T's 1:33, the definition's declaration is `T [3:0]` 2:3-2:10 |
| `Variables()` found even without a typespec | (B) FG/inport_stpk*, FG/var_stpk* (packed array of a struct typedef: golden's ref_typespec has no actual; ours now also none) against FG/inport_td (a typedef with no dimension: golden binds T) |
| then `Nets()`, then `Ports()` | (B) FG/inport_tppk against FG/inport_tdpk*: the same port shape over a type parameter and over a typedef; golden binds T in both, the elaborated net's typespec, where the elaborated port's typespec is the whole declaration (inport_tdpk*: ours binds T after the law; its strict verdict stays NOT_EQUAL at the port's own listing). FG/inport_vec, FG/inwire_vec, FG/outport_vec: the port's net (variable) and the port carry one typespec, both orders agree |
| the definition takes the FIRST elaborated instance's | (B) FI/i01_two_inst against FI/i03_two_inst_ovr_first: the same two instances, the override on the second or on the first; golden binds the default `logic [3:0]` 1:33 in i01 and the override `logic [7:0]` 8:12 in i03. FI/i04_top_and_def: an instance inside a generate block is reached depth-first |
| module always / initial process (`inProcessEmit`, not `inGenScopeProc`, not `currentTf`, `implicitNetModule` a module_inst) | (A) FA/a02_function* (golden binds 1:33 there too, ours the bare array_typespec: abstention), FA/a03_interface* (golden 1:36, ours the definition's 2:3), FA/a01_gen_block* (golden: `unsupported_typespec` in the definition listing, the elaborated element in the instance: a different rule). FA/a04_initial_port (an `initial`) is covered |
| a Variable or a Net symbol of the module's own InstanceBody (Module definitions) | (A) the same three FA residues for other homes; other symbol kinds (a parameter, a class member) are other laws' ground |
| a Net abstains unless it is a port's internal symbol | (A) FG/net_tdpk*, FG/net_stpk*, FG/net_enpk*, FG/net_vec2*: golden binds the elaborated `logic_net`'s typespec (T, S, E, the whole span); ours lists that wire in its elaborated view as a `packed_array_var` / `logic_var`, so the lookup would read the wrong declaration (FG/net_tppk*: it would move golden's 2:8-2:15 to 1:33). Residue of our elaborated net listing, not of this law |
| the binding is the declaration's FINAL typespec (re-read at the end of the export; LawState foreachElabDeclSync587) | (B) FI/i05_tp_override_pkg* with and without the re-read: `T [1:0] d` with T overridden by `p::data_t`; at the drain our elaborated declaration still reads the type parameter's local `data_t` wrapper (a typespec plus a ref_typespec over `p::data_t`, which golden lacks there), a later pass rebinds it to `p::data_t`, which golden binds. The same in uhdm2rtlil foreach_typeparam_packed_array_elems. (i05 first differs elsewhere: residue) |
| no array_typespec found by the drain's existing arms (an unpacked array keeps them) | FA/a06_unpacked_port (control, unchanged and EQUAL) |

§ pkgShadowedTdTopOwn587:

| clause | evidence |
|---|---|
| a typedef the importer shadows with its own typedef | (B) e/e08_vec_member against e/e09_vec_member_noshadow* (they differ in the importer's typedef name `s_t` / `r_t` alone): golden reduces `2-1` in both; ours now in e08; e09 is an independent residue (the importer's struct copy keeps the member's vector typedef unreduced: the copy's members are rebound only to enum / struct copies built before it). e/e02 against e/e06_q_noshadow (the same pair with an enum member: e06 was already right through the import copy) |
| the importer wildcard-imports this package | (A) e/e12_explicit_import* (first differs at the importer's import_typespec listing, before this field) |
| not an enum | (A) e/e13_enum_shadow_noagg*, e/e10_enum_shadow*: golden reduces the shadowed enum's base too; the fall-through build keeps it unreduced (the enum base fold of TypeEmit ~13960 reads `pkgImportedByPkg` and leaves it to an import copy that does not exist) |
| a package that a module, interface or program also wildcard-imports abstains | (A) e/e15_str_shadow_ifcimp* against e/e14_str_shadow_nodesignimp* (the same packages, e15 adds `interface ifc; import p::*;`): golden binds the copy function's `slice.path` member to the shared object re-parented by the interface's import (`work@ifc.p::slice_t.path`, four references); acting there loses one of them (measured: 3 of 4), and the probe case v11u259repro VM/vm02_local_shadow_td goes from EQUAL to STRICT fullname. In e14 the law acts: the strict records do not change, and the full dump's difference from golden's falls from 185 to 105 lines (the elaborated `p::slice_t` in the weakly referenced tail). e15 keeps the base's bytes. e/e16_pk_shadow_modimp* (a module also imports the package; golden reduces `2-1` in every listing, ours in none on all three binaries): a separate residue the abstention does not change |
| the importer's bare-name formal writes its own typedef | (B) probe v11u541repro PL/pl15_func_return_in_pkg (`input t v` in b beside b's own `typedef logic [7:0] t` and `import a::*`): golden's elaborated a::t keeps 2:11-2:58; with the fresh elaborated object and the name-keyed writer, ours moved it to 7:35-7:36 (STRICT line). Without the law the move skipped the elaborated object because it was the definition object |
| the definition object is the share's only source (no import copy) | e/e06_q_noshadow, e/e04_enum_only, e/e05_enum_lit: unchanged and EQUAL |

## Coverage

§ foreachElabDeclTs587, on the cells of grids FG (home: variable, input
port, input wire port, output port, net; declared type: `logic [3:0]`,
`logic [3:0][3:0]`, typedef, typedef with one and two packed dimensions,
type parameter with and without a packed dimension, packed struct, packed
enum, `bit` typedef with a dimension, typedef of a typedef; the two
`wire bit` cells slang rejects are not in the grid), f, FI and FA inside the
law's homes (every cell but FG/net_* and FA/a01-a03): 56 cells. Golden binds
the elaborated declaration's typespec in every one. Ours binds golden's
object (kind, name, location, subtree) in 4 before the law and 49 after.
The 7 others bind the elaborated declaration we list, of golden's kind and
name, whose own listing differs from golden's: FG/*_bitpk* (inport,
outport, var: `bit_typespec` without golden's range child: before the law a
bare `array_typespec` for the ports and the definition's declaration for
the variable), FG/*_tdtd* (inport, inwire, outport, var: golden's `T` is an
unlocated copy, ours the located typedef with the same subtree; the strict
record diff shrinks from 227 to 161 lines in inport_tdtd). Cells where the
law adds an object golden lacks at the same place: 0. Cells where golden's
object was bound before and is not after: 0 (the net abstention exists for
that reason: FG/net_tppk would move from golden's 2:8-2:15 to 1:33).

Outside the homes the law does not act: FG/net_* (10 cells, bytes
identical to the base), FA/a01, a02, a03 (bytes identical).

§ pkgShadowedTdTopOwn587, grid e (home package typedef kind: enum, vector,
struct with an enum member, struct with a vector member; importer: shadows
it, does not, explicit import; home unimported): golden lists the reduced
bound in the elaborated listing in every imported cell. The law acts in the
shadowed non-enum cells e02, e08, e11 (and the struct of e10's home) and
reproduces golden's listing in e02, e08, e11 (e10 first differs at its
enum, an abstention); the shadowed enum cells e10, e13 abstain. Cells
where the law adds an object golden lacks: 0 (e01, e03, e07, e09, e10, e12,
e13 keep the base's bytes).

## Rows outside the grids that the law moves

- uhdm2rtlil foreach_comb (both modes): the second foreach of the test
  (`logic [7:0]` packed variable, `dut.sv` 7:10-7:23) bound a bare
  `array_typespec`; it now binds golden's `logic_typespec` 7:10-7:23. The
  row stays CMP_NOTEQUAL (first difference `decompile`, elsewhere).
- uhdm2rtlil foreach_typeparam_packed_array_elems (both modes): the
  reference bound a bare `array_typespec`, now golden's `p::data_t`. The
  row stays CMP_NOTEQUAL (`decompile`, elsewhere).
- probe r11u238repro/cases/F/f03 and r11u443repro/cases/PV/pv03:
  STRICT_NOTEQUAL endcol -> EQUAL (443's residue 4, the two-dimensional
  packed variable, closed by the elaborated declaration's span).
- probe cases whose bytes change while the database reads the same (object
  order only: the full dumps are identical on both binaries):
  r11u131repro/inet/n03_foreach, n07_sub_foreach; r11u443repro PF/pf09, PV/pv01, pv02, pv09, pv10, pv14,
  pv18, pv19, pv20. All stay EQUAL.
- the other probe cases the scan lists: see "On/off scan" below.
- probe r11u541repro/cases/RP/r01_import_shadow_struct,
  r02_import_shadow_unused, r04_import_shadow_struct_used
  (§ pkgShadowedTdTopOwn587): EQUAL on both; the full dump moves toward
  golden's (lines of full-dump difference r01: 98 -> 76, r02: 135 -> 45,
  r04: 88 -> 0), the elaborated listing of the shadowed typedef in the
  weakly referenced tail.

## On/off scan

`onoff.py` over every probe case and every surelog and uhdm2rtlil row in
both modes (44385 runs), the frozen binary of this patch against itself
with R11U587_OFF and against the base's binary: `rows=44385 same=44295
DIFF=90 TIMEOUT=0 OFFDIFF=0`. Switch-off identity holds on every row. The
90: the ten target rows, the two foreach rows above (4 runs), 24 cases of
this pass and 52 probe cases of other passes. No surelog row changes.

The 52 other probe cases, strict verdict base -> this binary (the full-dump
difference from golden's in lines, sorted when only the order moves):

- EQUAL -> EQUAL, full dump identical: r11u131repro inet/n03_foreach,
  n07_sub_foreach; r11u443repro PF/pf09, PV/pv01, pv02, pv09, pv10, pv14,
  pv18, pv19, pv20; v11u443repro VP/vp01, vp02, vp03, vp07, vp10, vp15,
  vp19, vp20, vp24, vp26, vp28, vp29, vp30; v11u445repro VB/vb23, VI/vi10,
  VN/vn20 (§ foreachElabDeclTs587: the same bindings, another object order).
- STRICT -> EQUAL (§ foreachElabDeclTs587): r11u238repro F/f03,
  r11u443repro PV/pv03, v11u443repro VP/vp09, vp22 (endcol: the
  two-dimensional packed declaration's span), v11u510repro v48 (type), v49
  (line).
- STRICT -> EQUAL (§ pkgShadowedTdTopOwn587): v11u541repro PL/pl12_scoped_use
  (fullname; dump 148 -> 60).
- EQUAL -> EQUAL, the full dump toward golden's (§ pkgShadowedTdTopOwn587,
  the elaborated listing of the shadowed typedef in the weakly referenced
  tail): r11u541repro RP/r01 98 -> 76, r02 135 -> 45, r04 88 -> 0;
  v11u464repro VT/vt01 25 -> 0; v11u541repro PL/pl01 98 -> 76, pl02 416 ->
  362, pl03 25 -> 0, pl07 90 -> 0, pl08 116 -> 26, pl09 135 -> 45, pl10 167
  -> 123, pl15 90 -> 0 (sorted; the writer clause), pl16 92 -> 12, pl18 92
  -> 2, SC/sc10 118 -> 28.
- NOT_EQUAL -> NOT_EQUAL, the full dump toward golden's: v11u285repro
  VC/vc01_hdr_both 171 -> 144, vc02_shadow_same_name 59 -> 49,
  vc18_local_alias 76 -> 58.

sv-tests: covered by the law trace (R11U587_TRACE) of the full gate's run;
see the pass report.

## Grid verdicts (base -> this binary; strict comparator)

Gated (tests/probe/r11u587repro/cases, 28 cases, every one STRICT_EQUAL on
this binary): FA/a04 NOT_EQUAL -> EQUAL, FA/a05 NOT_EQUAL -> EQUAL, FA/a06
EQUAL (control); f/f01 STRICT(type) -> EQUAL, f/f02 STRICT(line) -> EQUAL,
f/f04 NOT_EQUAL -> EQUAL; FI/i01 STRICT(type) -> EQUAL, i02, i03, i04
NOT_EQUAL -> EQUAL; FG/inport_tppk, outport_tppk STRICT(type) -> EQUAL,
inport_vec, inport_vec2, inwire_vec, inwire_vec2, outport_vec,
outport_vec2 NOT_EQUAL -> EQUAL, var_tppk STRICT(line) -> EQUAL, var_vec2
STRICT(endcol) -> EQUAL, var_vec and net_vec EQUAL (controls); e/e02
STRICT(type) -> EQUAL, e08, e11 NOT_EQUAL -> EQUAL, e04, e06 EQUAL
(controls), e05 EQUAL on both, its full dump now identical to golden's (the
base's weakly referenced tail lacked the elaborated `p::s_t` golden lists
there: 67 lines of dump difference -> 0).

Residues (tools/probe/r11u587repro/cases), NOT_EQUAL or STRICT on both
binaries; the iterated reference's binding equals golden's in every F
residue but those named in Coverage, the first difference lies elsewhere:
f/f06_tp_vec_port, FG/inport_tp, inwire_tp, outport_tp (STRICT(type) ->
STRICT(col): the port's own `T [3:0]` typespec span), FG/var_tp (STRICT
line, the variable's typespec), f/f03_td_port, f/f05_td_var, FG/*_td,
*_tdpk, *_tdpk2, *_stpk, *_enpk, inwire_tppk (the elaborated port or
variable listing of a typedef-element declaration), *_bitpk, *_tdtd (see
Coverage), FG/net_* but net_vec (abstention), FA/a01, a02, a03
(abstentions); e/e01, e03, e07 (an UNIMPORTED package's struct with an
enum member: ours reduces the enum base in the DEFINITION listing too,
golden does not: the `memberUsed9 && !homeImported9` fold of TypeEmit
~13985, a separate cluster), e09, e10, e12, e13, e14, e15, e16
(abstentions and residues of the clause table); FI/i05_tp_override_pkg
(the binding equals golden's, the case first differs elsewhere).

## Drivers

- `gen_fg.py <outdir>`: writes grid FG (55 cells; the two `wire bit`
  cells slang rejects were deleted after generation; the cells that judge
  EQUAL or STRICT on this binary were then moved to tests/probe).
- `onoff.py`: the byte scan of every probe case and every surelog /
  uhdm2rtlil row in both modes, the pass switch on and off, per-law switches
  for each differing row, `--pristine` for the switch-off identity (pass
  577's driver with this pass's switches).

## Tests not closed

None of the ten target rows remains open. The residues above are the next
clusters on this ground: our elaborated port and variable listing of a
typedef-element declaration (FG/*_tdpk*, *_td), of a `bit` typedef array,
of a typedef of a typedef; the elaborated listing of a module net written
as a variable (FG/net_*); the shadowed enum's elaborated base (e10, e13); a package
struct copy's vector-typedef member (e09); the definition-listing enum fold
of an unimported package (e01, e03, e07).
