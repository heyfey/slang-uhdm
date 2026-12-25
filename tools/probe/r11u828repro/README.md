# Pass 828: the three rp32 rows of uhdm2rtlil (testflags mode)

Implementer: pass 828 (r11u828repro). Base: the pushed head d6a83baf3c plus
pass 824 as verified (local commit 88248284de). Pins: slang v12.3, Surelog
and UHDM v2.3, uhdm2rtlil v0.71.5. Rows: `rp32_r5p_degu_soc_top`,
`rp32_r5p_mouse_soc_top`, `rp32_soc_vfriendly` (testflags: `--top <top>
--single-unit --nobuiltin`; default mode is SLANG_REJECT, out of scope).

Direction everywhere: golden = Surelog = LHS / `-` / `<`; ours = RHS / `+` / `>`.

## Step 0: the three rows on the base (written before any source edit)

### Export and chain (base binary, the row's command from the test's directory)

| row | exit | time | max RSS | uhdm-cmp | strict | first difference |
|---|---|---|---|---|---|---|
| rp32_r5p_degu_soc_top | 0 | 0.9 s | 97 MB | 255 (not equal) | 1 | `tcb_lite_pkg` 71:14: golden `operation` (parent the param_assign 32:31 of `TCB_LITE_HSK_DEF`, typespec ref onto `tcb_lite_hsk_t`), ours `ref_obj tcb_lite_pkg::TCB_LITE_HSK_DEF` |
| rp32_r5p_mouse_soc_top | 0 | 0.2 s | 72 MB | 255 | 1 | the same |
| rp32_soc_vfriendly | 0 | 0.8 s | 224 MB | 255 | 1 | the same |

### The gap is mostly not reached: all objects against reached objects

The brief's counts (golden 84160, ours 62043, ...) list every object of the
database (`idlist23`). Most of the gap is in the `weaklyReferenced` tail of
`uhdm-dump`, the objects no walk from the design reaches (golden writes
10222 top-level tail objects on degu, ours 5445): unreached objects do not
decide a verdict (COMMON, "Unreached objects no longer decide a landing").
The comparators read the REACHED objects. Measured by the dump's reached
keys (every object `uhdm-dump` prints in full outside the tail; key = list,
enclosing definition or instance, kind, name, line:col, parent kind; script
`dkeys.py` / `cmpk.py` of the pass scratch):

| row | golden (all) | ours (all) | golden reached | ours reached | reached keys only golden | reached keys only ours |
|---|---|---|---|---|---|---|
| rp32_r5p_degu_soc_top | 84160 | 62043 | 45332 | 44705 | 1455 | 828 |
| rp32_r5p_mouse_soc_top | 24484 | 19642 | 13974 | 13357 | 1240 | 623 |
| rp32_soc_vfriendly | 84144 | 61658 | 45317 | 44633 | 1291 | 607 |

### Listings, name by name

topModules: one top on each row, the same on both sides (`r5p_degu_soc_top`,
`r5p_mouse_soc_top`, `r5p_degu_soc_top`). allInterfaces: `tcb_lite_if` on
both. allPackages: the same. allModules: golden lists 19 / 13 / 19 modules,
ours one fewer on every row: `work@tcb_lite_lib_arbiter` (residue b05 of pass
824). Golden does not make `tcb_lite_lib_arbiter` a top under `--top`.

### The gap by cause (reached keys; degu / mouse / vfriendly)

| # | group | only golden | only ours | one golden object |
|---|---|---|---|---|
| 1 | A: a package parameter's PATTERN value read inside another assignment pattern (`'{HSK: TCB_LITE_HSK_DEF, BUS: TCB_LITE_BUS_DEF}`): in the package, in the copy of the package parameters in every importing definition, and in every elaborated interface instance | 802 / 702 / 589 | 192 / 152 / 86 | `operation 71:14 ^param_assign 32:31` with `tagged_pattern 33:17 ^operation`, `constant 33:17 ^tagged_pattern`, `ref_typespec ^tagged_pattern` |
| 2 | B: `tcb_lite_lib_arbiter` not listed (undefaulted unpacked-array parameter `PRI`, interface-array port) | 246 / 246 / 246 | 0 | `module_inst work@tcb_lite_lib_arbiter 19:1 ^design` |
| 3 | `ref_typespec ^operation` in the elaborated `tcb_lite_if` instances | 50 / 46 / 81 | 51 / 45 / 8 | the typespec ref of the CFG pattern operation of an interface instance |
| 4 | `constant ^operation` / `ref_obj ^operation` in the elaborated `tcb_lite_if` instances | 44 / 28 / 44 | 100 / 84 / 100 | range bounds `CFG.BUS.ADR-1` (golden an operation over constants, ours a ref_obj) |
| 5 | `ref_obj ^bit_select` in the generate scopes `gen_req[i]` of the demultiplexers | 36 / 36 / 36 | 36 / 36 / 36 | the same selects, other names or bindings |
| 6 | `ref_typespec ^constant` in the elaborated `tcb_lite_if` instances | 39 / 29 / 39 | 8 / 8 / 8 | |
| 7 | `ref_obj ^hier_path` in the generate scopes (`man[i].rsp.rdt` ...) | 20 / 20 / 20 | 20 / 20 / 20 | names of the path elements |
| 8 | `ref_obj ^hier_path` / `cont_assign` in `tcb_lite_lib_logsize2byteena` (definition and instance) | 20 / 20 / 20 | 75 / 41 / 75 | `hier_path (sub.req_dly[0].ndn)`: ours lists extra continuous assignments in a generate scope |
| 9 | `ref_typespec ^typespec_member` in `riscv_isa_c_pkg` | 17 / 0 / 17 | 17 / 0 / 17 | `riscv_isa_i_pkg::dec_t.ill` (golden `.`, ours `::`) |
| 10 | `ref_obj ^hier_path` in a function of `riscv_isa_c_pkg` (topPackages) | 14 / 0 / 14 | 14 / 0 / 14 | `ctl.opc` at 436:31 |

Shared across the three rows: groups 1, 2, 3-8 (the tcb_lite library); 9 and 10
are on the two degu rows only (the riscv packages). Group 1 alone is 55 % of
golden's reached surplus on degu and mouse, 46 % on vfriendly.

## The laws

Clauses and their cases: `CLAUSES`. Equal cases: tests/probe/r11u828repro;
grids and residues: cases/ here. Every switch off (`R11U828_OFF=1`) gives the
base's bytes on the three rows and on 3495 cells (passes 9, 49, 60, 61, 69,
108, 268, 404, 440, 444, 448, 523, 527, 532, 545, 554, 649, 659, 684, 694,
695, 730, 736, 740, 748, 811, 824 and this pass), both the probe form and
`--elabuhdm`: 6814 databases byte-identical, 176 cells where neither writes one.

### § arrPlaceholderInvalidRetry828 (R11U828_ARRPHRETRY_OFF; UhdmExporter.cpp) — cause B

The never-instantiated `tcb_lite_lib_arbiter` (an interface-array port and
the undefaulted unpacked-array parameter `PRI [IFN-1:0]`) was not listed: the
placeholder 8 of the array parameter is no array value, the Bad404 walk does
not look where its Invalid conversion sits, and pass 527's walk (an
interface-ported definition) then refused the body. When such a parameter
exists and the placeholder body holds an Invalid expression or statement, the
body is judged unbound, so pass 440's retries run (`'{default: 8}` first);
when none binds it, the first placeholder instance is kept as before. Golden
R r01 against r02 (the same definition defaulted), r04 (a procedural read by
index); r03 (no interface port) unchanged. Residue b05 of pass 824 (and b12)
read STRICT_EQUAL. Exit status 0 on every R cell in both views, with and
without `--single-unit` and `--top top`.

### § impCopyUnpStructKeepsTags828 (R11U828_UNPIMPTAGS_OFF; ParamEmit.cpp) — cause A, the importers

The importer's definition-listing copy of a package parameter of an UNPACKED
struct type, in a definition WITH a parameter port list, was flattened by
§ modDefImportShape's flip; golden keeps the tagged tree unless a member
select of the parameter is written somewhere (Surelog's flatten,
`ExprEval::flattenPatternAssignments`, runs on a select). The law keeps the
tags when the parameter's name is never member-selected in the sources (a
syntax scan built once: `N.m`, `p::N.m`, `N[i].m`). Grid B: b01, b02, b09,
b10 go from CMP_FAIL to the residue b04 has on the base (STRICT_NOTEQUAL
fullname: the elaborated import copy's typespec reference); b03, b07 (a
select) and b05, b11 (packed) unchanged.

### § pkgPatMemberPatParamClone828 (R11U828_PATPARAMCLONE_OFF; ExprEmit.cpp, ParamEmit.cpp drain) — cause A, the package

A member of a struct pattern that is a bare reference to a parameter of the
same package whose value is a member-keyed pattern of constants is written as
Surelog's getValue clone (`clone_tree(param->Rhs())`, CompileExpression.cpp
4998-5016 and 1428-1460): an operation at the reference's span, parented at
that parameter's param_assign, typespec reference named after the package
onto the typedef's struct typespec (bound design-final to what the
parameter's own reference ends on), tagged patterns, constants and key
references copied. In the elaborated package listing a packed member is not
folded to its value first. The importer's definition-listing copy gets the
same typespec reference named after the importer. Golden A a01, a06, a11
read STRICT_EQUAL; a03, a04, a05, a07 are left with the base's elaborated
residue only (their three package and definition listings equal golden's).
Abstains: a qualified reference (a08), a positional value (a09), a value
holding a nested pattern (a10).

## The three rows after each law (reached keys only golden / only ours)

| step | degu | mouse | vfriendly |
|---|---|---|---|
| base | 1455 / 828 | 1240 / 623 | 1291 / 607 |
| + arrPlaceholderInvalidRetry828 | 1266 / 850 | 1051 / 645 | 1056 / 610 |
| + impCopyUnpStructKeepsTags828 | 706 / 606 | 583 / 439 | 1056 / 610 |
| + pkgPatMemberPatParamClone828 (final) | 628 / 602 | 509 / 435 | 978 / 606 |

Every step: exit 0 on all three rows (0.2 to 1.3 s, under 240 MB), the chain
uhdm-cmp 255, strict 1: none converts. The arbiter is listed on all three
(cause B: 246 keys a row, 9 left: the range fold of residue 6). vfriendly's
packed package values move with the packed clause (A a06, a11, a12).
First differences after the laws: degu and vfriendly `rv64_csr_pkg` enum
constant `CAUSE_IRQ_RSV_0` 329:3 (its decompile), mouse `hier_path
sub.req_dly[0].ndn` 85:22 in `tcb_lite_lib_logsize2byteena` (residue 4).
Reached objects ours writes more often than golden and the base: 3 a row, the
arbiter's three range constants (residue 6).

## Causes left, in order of keys (degu / mouse / vfriendly, only golden)

1. Cause A in the ELABORATED interface instances inside other instances
   (`tcb_lite_if` under the demultiplexers, the logsize converter, gpio,
   uart): 228 / 224 / 589. Golden copies the nested member value into an
   instance whose CFG parameter is passed down; ours does not. Minimal source
   cases/E/e01_sub_iface. Also the elaborated import copy's typespec
   reference (golden unnamed, none on a parameter whose members read
   another): every cell of grids A and B.
2. `ref_typespec ^operation`, `constant ^operation`, `ref_typespec ^constant`
   in the elaborated `tcb_lite_if` instances (range bounds `CFG.BUS.ADR-1`):
   about 125 / 95 / 164.
3. `ref_obj ^bit_select` and `ref_obj ^hier_path` in the demultiplexers'
   generate scopes: 56 each row.
4. The names of selects through an interface port: ours writes the source
   text of the index, spaces included (`sub.req_dly[0              ].ndn`);
   golden writes `sub.req_dly[0].ndn` for a constant index and
   `sub.req_dly[].ndn` for an index that is not a literal. Minimal source
   cases/L/l01_select_spaces (`i.q[0    ].n`, `i.q[i.D].s`).
5. An overridden 1-bit parameter whose value is x (`CFG_VLD_ILL` of r5p_lsu,
   `.CFG_VLD_ILL(CFG.VLD_ILL)`): golden's elaborated param_assign Rhs is the
   declaration's constant `1'bX` / `BIN:X`; ours `UINT:x` (dumped as
   `UINT:0`, decompile `x`). Minimal source cases/L/l02_x_override.
6. The definition listing's fold of a range written `N-1` in a typedef and a
   formal (ours a constant, golden the operation): 9 keys a row on the
   arbiter, cases/R/r05 and r06 (base residue on the defaulted twin).
7. `riscv_isa_c_pkg`: typespec member references (`.` against `::`, 17) and
   a function's hier_path `ctl.opc` (14), degu rows only.

## Objects neither golden nor the base has

Measured per cell on every grid cell and every neighbour cell the law moved
(`excess.sh`: idlist23 keys, then reached keys with listing and scope plus
the unreached tail with each object's parent). idlist23's key (kind, name,
place, parent kind and name) counts 1 to 7 on a03, a05, a07, e01 and pass
684's landing m01: every one is a collision of that key between an object
golden writes in one listing and the base's surplus in another (the
elaborated import copy); the finer keys read 0. One cell reads 2 on the finer
keys: R r05, the two range constants of the residue 6 above, which the
base writes for the defaulted twin r06.

## Gate and content scan

The gate on the final binary (stages probe, surelog, uhdm2rtlil, svtests;
exit 0): probe `regressions=0 conversions=0 changes=0 only-fresh=39` (pass
824's 30 cases and this pass's 9), surelog `regressions=0 conversions=0
changes=0`, uhdm2rtlil `regressions=0 conversions=0 changes=3` (the three
rows SLANG_CRASH -> CMP_NOTEQUAL, the base's mover), svtests
`regressions=0 conversions=0 changes=0`. As predicted before the run.

Content scan against the control sweep of the pushed head without pass 824:
44 rows moved. 41 are databases the control does not have (pass 824's 30
cases, this pass's 9 cases... and the three rows, listed as ONLY_SWEEP), two
RAW_STRICT_EQUAL (bytes only). Outside them: `Earlgrey_f49474bc` in both
modes (still CMP_NOTEQUAL). Read against its golden by idlist23 keys (our
binary is not run on it): 638 objects added, 372 of them toward golden (the
copies of `CfgAllowRd`, `CfgNoAccess` ... in `rram_ctrl_pkg` 256-270: tagged
patterns, constants and key typespecs, golden's count reached exactly); 306
ref_typespec keys (`^operation`, `^tagged_pattern`, a key without place)
count past golden. The same shape reduced (cases/A/a13_eg_shape: enum
members, a pattern parameter read by a struct member and by array
elements, an importer) reads golden's typespec references in the package,
elaborated package and definition listings exactly, and the base's
elaborated surplus (4 against golden's 3) unchanged: the 306 are that
key's collision with the base's surplus, no object golden lacks (finer
keys 0 on a13).

No independent verifier has run on this pass yet.
