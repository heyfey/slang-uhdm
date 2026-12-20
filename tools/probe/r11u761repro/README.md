# Pass 761 (implementer): ibex_top and ibex_top_tracing, causes 10 to 13

Base: the local commit 02fd898232 (head 558c4dd6f plus pass 757 as
verified), Surelog and UHDM v1.96. Targets: uhdm2rtlil ibex_top and
ibex_top_tracing, both gate modes. Every cell was run in both modes (default
and `-elabuhdm` / `--elabuhdm`) against golden on the base binary and on
this pass's binary; exit statuses were 0 everywhere, no slang log holds
`error`, no Surelog log `ERR:` or `SNT:`. Cases: 66 cells STRICT_EQUAL in
both modes under tests/probe/r11u761repro/cases (D F G H K), 10 residues,
abstentions and the next cause under tools/probe/r11u761repro/cases.
Clause table: `CLAUSES` here. Switch-off identity: with `R11U761_OFF=1` the
final binary writes the base's bytes on every cell (152 of 152, both modes)
and on both rows in both modes. Earlgrey_0_1 (cached golden, never Surelog)
stays STRICT_EQUAL in both modes after every scratch build that touched an
import copy. No independent verifier has run yet.

## The chain (uhdm-cmp's first divergence, both modes alike)

| step | ibex_top_tracing | ibex_top | removed by |
|---|---|---|---|
| base | package ibex_pkg, RHS null: the elaborated `pmp_cfg_t` / `irqs_t` typedef spans (start 114:47 golden from ibex_pmp's formal; end stretched to 343:55 and 1314:68 by module signals in golden) | module_inst work@ibex_top whole; dump: `pmp_cfg_t` starts at 114:47 in golden | - |
| 1 | the start of `pmp_cfg_t`: writers in two modules (ibex_cs_registers 134:46, ibex_pmp 114:47) were declined by the one-container rule | same | § modWritersNameOrder761 |
| 2 | the end of `pmp_cfg_t` / `irqs_t`: ibex_tracer_pkg imports ibex_pkg, the top listing is the importer's clone, which never got the end stretch | (not in this row) | § pkgImportedTopStretch761 |
| 3 | ibex_top.sv 50:68 (`RndCnstIbexKey = RndCnstIbexKeyDefault`, 128 bits): golden types the elaborated constant with a clone of ibex_pkg's typespec 726:13 (range `SCRAMBLE_KEY_W-1` reduced to 127), ours with the module parameter's declared type | same parameter (ibex_top as the top) | § wideImpDefaultKeepsPkgTs761 |
| 4 | ibex_core.sv 1315:56, `logic rvfi_ext_stage_nmi [RVFI_STAGES+1]` with `localparam int RVFI_STAGES = WritebackStage ? 2 : 1`: golden folds `RVFI_STAGES+1` UINT size 64 at `RVFI_STAGES`, ours abstained (size 32, whole span) | - | § dimBoundTernLeafEnc761 |
| 5 (next, open) | ibex_core.sv 42:67, the override `.RndCnstLfsrPerm(RndCnstLfsrPerm)` of the `lfsr_perm_t` (2-D packed typedef, 160 bits) parameter: golden a parentless BIN constant with a nameless ref_typespec onto the typedef's package copy (721:11), ours HEX parented at the param_assign with a named ref_typespec. Minimal cells tools/probe/r11u761repro/cases/N5/n01_perm_ov_ref and n02_perm_ov_ref_mid reproduce the parent and typespec half (golden parentless, nameless ref, `perm_t` copy; ours parented, named, int_typespec) | uhdm-cmp still the whole module_inst; the dump's first difference is the parent of ibex_pkg's elaborated typedefs `ibex_mubi_t` / `lfsr_perm_t` (golden ibex_wb_stage, ours ibex_pmp: the module that reparents the shared typedef last, by name order, as in cause 1) | - |

Rows on the final binary: CMP_NOTEQUAL and STRICT_NOTEQUAL (NOT_EQUAL
stage1) in both modes, as on the base. Order-free dump-line distance to
golden (golden-only/ours-only lines, ids stripped), base to final:
ibex_top 59836/2036 to 59602/1947 (default), 59811/2011 to 59577/1922
(testflags); ibex_top_tracing 73909/2725 to 73657/2618, 73884/2700 to
73632/2593.

## Laws

### § modWritersNameOrder761 (R11U761_MODWRITERORDER_OFF; UhdmExporter.cpp, the typedef writer choice beside § clsAggTfArgLastWriter719)

Surelog compiles the packages, then the definitions in its definition map's
NAME order (byte order), each definition's subroutines in source order, and
compileTfPortList's populateCoreMembers(type, type, ts) moves the elaborated
package's shared typedef object at every formal written with it. So a
typedef written by formals in several modules or interfaces takes the span
of the formal of the definition whose name sorts last, the last in source
order inside it. Grid F (f01 f03 f04 f05 two modules convert; f02 f06 one
module, the landed one-container rule) and G (16 cells: file order
reversed, byte order, three writers, bare and qualified writers, interface
writers, enum, task writer, an uninstantiated writer). Declines as before:
a class writer, a program, a writer inside the typedef's package, an
out-of-body definition.

### § pkgImportedTopStretch761 (R11U761_IMPTOPSTRETCH_OFF; ParamEmit.cpp, the top-view share arm of an imported package)

The elaborated listing of a package that another package imports is the
importer's clone; writeNets' end-only populate reaches that object, so a
module signal `pk::s_t v [2]` stretches its end as for a package nobody
imports. Registered for a struct written in place; a union, a typedef of a
typedef and the definition object (no clone) stay. Grid H: h01 h05 h06 h08
h09 convert; h02 (no importer) and h04 (union) equal on both; h03 (an enum,
already stretched; its residue is a type field) and h07 (no unpacked
dimension; a full-name residue) stay.

### § wideImpDefaultKeepsPkgTs761 (R11U761_WIDEIMPDEFTS_OFF; UhdmExporter.cpp, applied design-final from sync587)

An instance's typed parameter left at its default, the default a bare read
of a package parameter whose value is wider than 64 bits: the elaborated
param_assign's Rhs constant is typed by a clone of the package parameter's
own typespec (instanced at the package), not by the declared type, and an
expression bound of that typespec's packed range is reduced in the clone
with reduceExpr's encoding at the left operand's span (§ rangeBoundReduceEnc33,
§ dimExprBoundFold79). Grid K: k15 k16 k17 k20 k22 k23 k24 k25 k26 k28 k29
convert; k27 (64 bits), k18 (8 bits), k21 (overridden), k14 (a constant a
continuous assignment reads whole), k19 (a qualified default, already a
package copy) and the controls k01-k13 equal on both. Residues: k03 k08 k11
k12 (base causes the law does not touch, pn SAME) and k30 (a read inside a
variable initializer `logic u = a & (|P)`: golden reads the param_assign's
constant there, ibex_top.sv 578 has this shape).

### § dimBoundTernLeafEnc761 (R11U761_TERNLEAFENC_OFF; TypeEmit.cpp, dimRedCtExpr79's ConditionalOp arm)

A name leaf whose initializer is a `?:` contributes the encoding of the arm
the condition picks (ExprEval reduces the condition and hands back the
arm's constant): `[S+1]` with `localparam int S = WB ? 2 : 1` folds UINT
size 64 at `S`. Grid D: d01 d03 d04 d06 d07 d08 d09 d10 d12 d13 convert;
d02 d05 equal on both; d12 / d13 separate the picked arm from the other.
Residue: d11 (an interface's definition listing keeps the written
operation, ours folds it; pristine had the same).

## Residues and Surelog bugs

The four laws reproduce Surelog's order and copy effects; none is a bug
decidable by the LRM. The residues are listed above per law.
