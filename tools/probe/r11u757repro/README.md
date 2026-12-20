# Pass 757 (implementer): ibex_top and ibex_top_tracing, causes 6 to 9

Base: the local commit d69b13687a (head 25b4d8e6b plus pass 752 as
verified), Surelog and UHDM v1.96. Targets: uhdm2rtlil ibex_top_tracing and
ibex_top, both gate modes. Every cell was run in both modes (default and
`-elabuhdm` / `--elabuhdm`) against golden on the base binary and on this
pass's binary; exit statuses were 0 everywhere, no slang log holds
`error`, no Surelog log `ERR:` or `SNT:` (three cells that failed that
check were deleted: an enum typed `'0` that slang rejects and a Surelog
syntax error). Cases: 92 cells STRICT_EQUAL in both modes under
tests/probe/r11u757repro/cases (U V W X Y), 27 residues and abstentions
under tools/probe/r11u757repro/cases. Clause table: `CLAUSES` here.
No independent verifier has run yet.

## The chain (both rows, both modes; uhdm-cmp's first divergence)

| step | first divergence | removed by |
|---|---|---|
| base | prim_ram_1p_pkg.sv 19:55, the definition listing's import copy of `RAM_1P_CFG_REQ_DEFAULT = '0` (golden `'0` size 12, ours `12'b0`) | § impDefCopyUnbasedZeroRaw757 |
| 1 | prim_ram_1p.sv 45:27, `assign cfg_rsp_o = RAM_1P_CFG_RSP_DEFAULT;` in the never-elaborated prim_ram_1p (golden the copy's `'0` constant at the read, parented to the copy's param_assign; ours an unbound ref_obj) | § impBareReadNoInstFolds757 (+ § impBareReadZeroRaw757 for the vector form) |
| 2 | prim_ram_1p_adv.sv 110:42, `mubi4_test_true_loose(req_q)`: ours stamped the formal's typespec on the actual, golden leaves it bare (prim_ram_1p_adv is instantiated only inside the never-elaborated prim_ram_1p_scr) | § nestedDefOnlyNeverElab757 |
| 3 | prim_ram_1p_scr's vpiTaskFunc: golden lists the five explicitly imported prim_mubi_pkg functions (its lines 102-106) before the two functions of its `include` at line 512, ours after | § expImportTfSourceOrder757 |
| 4 (next, open) | ibex_top_tracing: ibex_tracer_pkg's import copy of `ibex_pkg::ExcCauseIrqSoftwareM = '{irq_ext: 1'b1, ...}` (ibex_pkg.sv 341): golden parents each member constant at its tagged_pattern, ours leaves them parentless (minimal cell tools/probe/r11u757repro/cases/N/n01_pkg_import_pattern, a package importing a package that holds a struct pattern localparam). ibex_top: uhdm-cmp now reports the whole module_inst work@ibex_top; the dump's first difference is ibex_pmp's struct_typespec pmp_cfg_t span (114:47 golden, 433:11 ours) | - |

Rows on the final binary: CMP_NOTEQUAL and STRICT_NOTEQUAL (NOT_EQUAL
stage1) in both modes, as on the base; order-free dump-line distance to
golden (golden-only/ours-only lines, ids stripped): ibex_top 59886/2070
to 59836/2036 (default), 59861/2045 to 59811/2011 (testflags);
ibex_top_tracing 73959/2759 to 73909/2725, 73934/2734 to 73884/2700.

## Laws

### § impDefCopyUnbasedZeroRaw757 (R11U757_IMPDEFZERORAW_OFF; ParamEmit.cpp, the typed unbased fold and § unbasedModFold9's struct arm)

The definition listing's import copy of a typed package parameter
initialized by `'0` is the package's elaborated row cloned
(CompileHelper::importPackage): the package keeps `'0` at the type width
(size W, BIN:0), and golden writes the same in the definition listing
whether or not the module has a parameter port list and whether or not it
is elaborated (grid U, 35 cells: port none / `#()` / int / struct /
localparam; never, once, both; wildcard header, body, explicit, qualified
read, no import; struct, union, vector typedef, plain vector, int; `'0`
`'1` sized pattern `'x`). Only the elaborated listing respells `<W>'b0`.
§ modDefImportShape's flip (a module WITH a parameter port list) sent the
copy through the module respelling. The arm runs in a definition listing
only through that flip, so the predicate is `defViewOrig9`. Pairs: U/u_port_int against
U/u_elab_once_int (the instance listing `12'b0`), U/u_port_int against
U/u_init_o_int (`'1`: 4095 in package and copy, another arm). Held-out
grid V (width 1, 70 bits, two instances with an override, a generate-for
reader, an interface with a parameter port, a package importing a package,
a type parameter port, signed, multidimensional, a package localparam):
every cell that moved converts. Residues: U/u_init_x_* (`'x`: golden `'X`
size 12 in package and copy, the base `'bX` size -1: a package cause),
U/u_port_struct (a parameter defaulted to the package parameter: size 12
in golden, -1 ours), U/u_type_int_* (an `int` typedef's typespec name, the
base's), V/v_gen_for (the elaborated read: golden mints a constant at the
read, ours shares the copy's).

Neighbour § uninstFillUnsized752 sizes the `'0` of a module's own
continuous assignment (a fill of an assignment's left width, kept -1
where no instance runs adjustSize); this law respells the import copy's
param_assign value, which golden sizes at the type width in every view.
They are different objects and one rule does not cover both: the copy's
size comes from the package row, the fill's from an instance.

### § impBareReadNoInstFolds757 (R11U757_BAREREADFOLD_OFF; ExprEmit.cpp before the struct reference arm; state caDefNoInst757 in LawState.h, set in ModuleEmit's continuous-assignment loop)

A bare read (through an import) of a packed struct or union package
parameter initialized by a literal, as a continuous assignment's right side
(or an operand in it) in the definition listing of a module that has no
instance, is the clone of the import copy's value: golden W/w_none_never_imp
`'0` BIN:0 size 12, parented to the copy's param_assign, the ref_typespec
named after the module; ours kept an unbound ref_obj. The law routes the
read to the integral fold the vector-typed read already takes. Pairs and
abstentions in CLAUSES: qualified (W/w_int_never_q, pass 752's),
pattern initializer (W/w_ip_never, golden keeps the reference), own
localparam (W/w4_own_lp_never, the base's). Abstentions: an elaborated
module (W/w_*_once*: golden shares ONE constant between the definition and
the instance, parented at the definition's cont_assign, its typespec named
after the instance; ours keeps the base's objects there), a procedural read
(W/w2_proc_never), more than 64 bits (W/w2_w70_never), unknown bits
(W/w2_ix_never). Converted: w_int_never_imp, w_none_never_imp, w_ih_never,
w_io_never, w_pop_never, w_pcat_never, w2_union_never, w2_gen_never,
w2_decl_never, w2_twice_never, V/v_read_never.

### § impBareReadZeroRaw757 (R11U757_BAREREADZERO_OFF; ExprEmit.cpp, the fold's based-literal arm, after § pkgUnbasedTypedFoldBin752)

The same bare read of a typed package parameter initialized by `'0`, folded
as a continuous assignment's right side in the definition listing, keeps
the copy's `'0` spelling: golden `'0` BIN:0 vpiBinaryConst at the type
width where ours wrote `0` UINT (W/w_tvec_never, w_traw_never,
w_tint_never, w2_tvec_pop_never, w2_tvec_pcat_never). Pairs:
W/w_tvec_never against W/w3_tvec_never_q (qualified: `12'b0`, pass 752's)
and W/w3_tvec_io_never (`'1`: 4095). Abstentions: a procedural read
(W/w4_tvec_proc_never), an untyped parameter (W/w4_untyped_never, golden
`'0` size -1, pass 405's ground). In an elaborated module the field moves
toward golden (W/w_tvec_once 187 to 179 diff lines) without converting.

### § nestedDefOnlyNeverElab757 (R11U757_NESTDEFONLY_OFF; UhdmExporter.cpp addDefOnlyModule)

A module whose only instances stand inside a never-elaborated definition
(a definition listed from its default instance, § defOnlyNoArgTs) is never
elaborated either: golden lists it from the definition compile alone
(X/x_nested: `ram` instantiated by `mid`, which is reached only through
`if (0)`; the call actual bare). Ours entered it through the default
body's walk as an ordinary definition (the actual stamped, a cast's
typespec named `pk::pk::mb_t` against golden's `work@ram.pk::mb_t`). The
law adds it to defOnlyDefs when defAllInstCount is 0. Pairs: X/x_nested
against X/x2_nested_elab (`mid` elaborated: golden stamps) and
X/x2_nested_also_elab (a second, elaborated `ram`: golden stamps).
Converted: x_nested, x_nested_gen (generate-for in `mid`), x_nested_genif,
x_nested_two_levels. Not reached: a definition instantiated inside an
unreferenced module (X/x_nested_unref: Surelog and slang make that module
a top, equal on both).

### § expImportTfSourceOrder757 (R11U757_EXPIMPTFORDER_OFF; ModuleEmit.cpp, the module's import task_func listing)

A module lists an explicitly imported subroutine and its own subroutines
in source order (golden Y/y_own_after: fa, fb, own; Y/y_own_before: own,
fa, fb; Y/y_own_after_rev follows the import order). Ours appended the
imported ones after every own subroutine. The slots these subroutines hold
are refilled in the members' order; every other entry keeps its slot.
Converted: y_own_after, y_own_after_rev, y_own_after_elab, y_mixed
(import, own, import, own), y_task (a task), y_dpi_after (an exported
DPI function, the ibex shape). Abstention: a wildcard import after an own
subroutine (Y/y_own_before_wild: golden own first, the base hoists the
wildcard group; base bytes). Y/y_own_after_genfor converts in the default
mode and moves closer in the elaborated one (612 to 440 diff lines; the
rest is the elaborated function binding, the base's).

## Switch-off identity

`R11U757_OFF=1` on the final binary gives the base binary's bytes on all
119 cells in both modes (238/238) and on both rows in both modes.

## Surelog bugs

None found.

## Prediction of movers (written before the gate)

Probe stage: only-fresh rows: the 92 new cases of r11u757repro (all EQUAL)
and pass 752's 223 cases (r11u752repro, v11u752repro: the committed
baselines do not hold pass 752); conversions: pass 752's three
(r11v131repro pat/k09_gen_read, v11u438repro VA/va09, VN/vn04). No
regression. Surelog stage: no status change. uhdm2rtlil stage: no status
change; content moves on ibex_top and ibex_top_tracing in both modes.

## Gate

`tests/sweep.sh --corpus "probe surelog uhdm2rtlil"` on the frozen final
binary (md5 f409842139db), through the sweep lock: exit 0.

- probe: regressions=0 conversions=3 changes=0 only-fresh=315
  only-committed=0. Conversions: r11v131repro pat/k09_gen_read,
  v11u438repro VA/va09 and VN/vn04 (pass 752's, predicted). Only-fresh:
  the 92 cases of r11u757repro and pass 752's 223 (all EQUAL).
- surelog: regressions=0 conversions=0 changes=0 (both modes).
- uhdm2rtlil: regressions=0 conversions=0 changes=0 (both modes).
- svtests and downstream: not run (no target there; the laws act on
  definition listings of never-elaborated modules, import copies and bare
  imported reads, ground sv-tests rows can stand on: the verifier's gate
  reads it).

Observed movers = predicted movers.

## Content scan

`scripts/content_scan.sh` of this gate against the master's control
sweep 951533987 (the control of the head with pass 752; it holds pass 752's
cases, so they do not show): 58498 pairs differ in bytes, content moved in
96: the 92 new cases (ONLY_SWEEP), ibex_top and ibex_top_tracing in both
modes (NOT_EQUAL to the control; nearer golden, the distance table above),
and r11u123canon arms/t07_nested_struct_dag16 (RAW_STRICT_EQUAL: the
canonical walk overflowed; the final binary writes the base binary's
bytes on it, checked directly). No other row moved.
