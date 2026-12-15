# Pass 742 (implementer): ibex_top, then ibex_top_tracing

Base: d5ab923b4.  Targets, in the brief's order: the uhdm2rtlil row ibex_top
(both modes), then ibex_top_tracing (it instantiates ibex_top).  The lead was
pass 738's cause 3 (tools/probe/r11u738repro/cases/H, h13 against h10).  No
independent verifier has run on this pass yet.

**Result: neither row converts.**  ibex_top and ibex_top_tracing stay
CMP_NOTEQUAL in both modes.  Three causes of ibex_top's chain are taken, each
with its law; the fourth is named below and not taken.  Both rows move toward
golden and nowhere else (object keys golden and ours do not share, the same
in both modes for ibex_top: 11541 -> 11497; ibex_top_tracing 15347 -> 15303;
the strict comparator's walk of ibex_top, default mode: 318 records golden
holds and ours does not, and 350 the other way, -> 306 and 306).

## Table by cause

Direction: golden (Surelog) first, ours second.

| Row | Mode | What differs (first divergence first) | Cause | Taken |
|---|---|---|---|---|
| ibex_top | both | 1. the definition listing's port typespec clone `ibex_pkg::ibex_mubi_t` (`logic [IbexMuBiWidth-1:0]`) of an instantiated module that imports ibex_pkg: golden left bound INT:3 at `IbexMuBiWidth`'s span, ours the operation | the clone is the package typedef compiled again (Reduce::Yes); ours kept the operation under the non-top definition's port-dimension mode | § importedPkgVecDefCloneFolds742 |
| | both | 2. `work@ibex_top` nets `core_busy_d`, `core_busy_q`, `fetch_enable_buf`, `mcounteren_writable_buf` (type `ibex_mubi_t`): the definition net's typespec clone, golden folded, ours the operation | the same clone in a TOP definition, which ours built in the write-phase drain under the typedef-context mode | § topDefNetPkgTdCloneFolds742 |
| | both | 3. ibex_core (definition listing), `for (genvar i = 0; i < $bits(ibex_mubi_t); i++)`: golden the condition's `$bits` folded to UINT size 64, ours the sys_func_call | golden folds `$bits(<data type>)` in the header of a bare module-level generate construct | § defGenHdrBitsTypeFolds742 |
| | both | 4. the struct_typespec `ibex_pkg::pmp_cfg_t` reached from the package parameter `PmpCfgRst` and from ibex_core: golden four locations (ibex_core.sv 114:47-343:55, ibex_cs_registers.sv 134:46-134:56, ibex_pmp.sv 114:47-114:57, ibex_pkg.sv 433:11-439:4), ours ibex_core.sv 433:11-343:55 | a span assembled from several modules' uses (the start is ibex_pmp's port at line 114, the end ibex_core's declaration at line 343); a one-file probe did not reproduce it | not taken |
| ibex_top_tracing | both | 1. to 3. as ibex_top | as above | as above |
| | both | 4. as ibex_top | as above | not taken |

What stays after cause 4, in the walk of ibex_top (default mode): the enum
typespec `ibex_pkg::priv_lvl_e` under `cs_registers_i`, constants of
definition param_assigns, `gen_norams` port and net references (`ram_cfg_icache_*`),
`lfsr_seed_t` under if_stage_i, the prim_mubi_pkg function calls
(`mubi4_test_true_loose`, `mubi4_bool_to_mubi`, `mubi4_and_hi`): about ten
causes, not decoded.

## § importedPkgVecDefCloneFolds742 (src/ModuleEmit.cpp, portVectorTypedefClone; switch R11U742_DEFCLONEFOLD_OFF)

The definition listing's per-module clone of a wildcard-imported package
vector typedef (pass 9's importedPkgVecPortClone) is the package typedef
compiled again, so its range bounds fold as in the package: INT at the left
operand's span for `W-1`.  Ours folded it for a top module and kept the
operation for an instantiated one (defPortDim, which keeps an overridable
module parameter's bound; a package typedef reads none).  Pairs: A/a01 against
A/a02 (the same module as top, already folded), A/h13 against A/h10 (pass
738's ibex shape), A/a01 against A/a04 (a qualified port binds the shared
object, no clone).  Abstains on a bound that is a bare name (`[W:0]`,
`[W-1:R]`): golden's constant there is sized 32 with a reference to the
parameter's typespec (A/b01, A/b06).  Grid: 2 and 3 instances (a05, a06),
generate-for of 3 (a07), generate-if (a08, a16), two instances in a parent's
generate-if (a18), three levels (a13), an override (a12), operator forms
(b02, b03, b11, b12), two packages (b20), struct and mixed ports (b14, b17).

## § topDefNetPkgTdCloneFolds742 (src/ModuleEmit.cpp, materializeDefNetTs typedefClone branch; switch R11U742_TOPNETPKGFOLD_OFF)

The definition net's clone of a package vector typedef folds its range in a
top definition too (built by the write-phase drain under tfContext, where ours
kept `W-1`).  A module typedef's clone keeps the operation in golden; a $unit
one is pass 638's (unitElemCloneRangeFolds638).  Pairs: C/c01 against C/c08 (module
typedef), C/c01 against C/c06 (qualified, the shared object), C/c01 against
C/c17 (non-top, folded on the base).  Abstains on a bare-name bound (C/c15).
Grid: port and child (c02, c03), two nets (c04), always_ff (c05), explicit
and body imports (c09, c10), wire (c14), initialised net (c16), 2 and 3
instances fed by the net (c18, c19), generate-for of 3 (c20), generate-if
(c21).

## § defGenHdrBitsTypeFolds742 (src/TypeEmit.cpp, emitSyntaxExpr's $bits arm; src/ModuleEmit.cpp, emitDefGenStmts; state genHdrBits742 in src/law/LawState.h; switch R11U742_GENHDRBITS_OFF)

In the definition listing, the header of a bare module-level generate
construct (a gen_for's init and condition, a gen_if's condition, a gen_case's
condition) holds `$bits(<data type>)` folded: UINT, size 64, the type's width;
the span is the whole call for a named type (`$bits(t_t)`, `$bits(p::t_t)`)
and the `$bits` name for a keyword type (`$bits(int)`, `$bits(logic [3:0])`).
The whole condition of a case-generate takes no parent (golden, as for the
fold of `$bits(a)`); an operand keeps its operation.  Pairs: D/d01 against
D/d23 (a loop inside a loop keeps the call), D/d08 against D/d24 (in a
`generate` region) and D/d27 (nested if), D/d18 against D/d31 (case in a
region), D/d01 against D/d07 (a signal argument, the base's fold), D/d12
against D/d28 (a module typedef over a module parameter keeps the call),
D/d18 against D/d40 (the parent), D/d01 against D/d22 (`$size` keeps the
call), D/d12 against D/d47 (a module typedef over a module localparam keeps
the call), D/d48 against D/d46 (a module struct over a localparam read as
`Cfg.AW` keeps the call), D/d48 against D/d45 (`$bits(TP)` of a type
parameter keeps the call; a module struct over TP folds).  The last three
pairs were written after the first gate (below) read four rows and two probe
cases leave equal: the Surelog rows PositionalTypeParam (`$bits(T)` of a type
parameter in a generate-if) and TypeParamPortBits (`$bits(req_t)`, a struct
over `Cfg.AddrWidth`), and the probe cases r11u500repro TB/tb13 and
v11u500repro att/a10 (`$bits` of a type parameter).  Grid: top and non-top (d01, d02), qualified (d04), keyword types
(d06, d11, d36), struct, enum and $unit typedefs (d21, d38, d37), a package
parameter in the type (d30), the init (d19), if-else and else-if (d26, d32),
two uses (d14), a loop body loop (d15), 2 and 3 instances (d42, d35), in a
parent's generate-for of 3 (d43) and generate-if (d44).  Cells with
`$bits(logic [K-1:0])` over a module parameter or localparam are not legal
for Surelog (UH0700, unsupported expression) and were dropped.

## Grid coverage

Every cell in both modes on the final binary.  Equal in both modes: 92 cells
under tests/probe/r11u742repro (LAW files; h10 and h13 copied from pass 738).
Residues under tools/probe/r11u742repro: A/b01, b06 (abstentions), A/b08,
b09, b10, b13, b15 and their `_top` twins (other causes, failing on the base
as top modules too), A/a15, a17 (the clone folds as golden; the net type of a
module in a false branch differs), C/c11, c13 (other causes), C/c15
(abstention), D/d33 (interface, not in the law), D/d41 (a package parameter as
the whole case condition, another cause).  Object check over the grid in both
modes: no new key (idnew), no unnamed rise, every moved cell toward golden.
Switch-off identity: with the three switches off, every cell of the pass and
pass 738's H cells, both modes, are byte-identical to the base binary
(246/246).

The probe cases of the neighbouring passes (111, 638, 690, 725, 730, 734,
737, 738 with their verifiers, tests/probe and tools/probe: 1537 cases, both
modes) were compared byte for byte between the base and the binary before the
type parameter boundary (the final binary differs from it only on `$bits` of
a type parameter or of a struct over a member select; the gate's probe stage
read every tests/probe case of those passes on the final binary):
3052 of 3074 runs identical.  The 22 that move are residues under tools/probe
that now read STRICT_EQUAL in both modes: pass 738's H/h01 to h05, h13, h15
(cause 3 of ibex_top, now § importedPkgVecDefCloneFolds742) and pass 734's
A/a06, a11, a12, a13 (top-module nets of a package vector typedef, now
§ topDefNetPkgTdCloneFolds742); no new key, every moved key toward golden.

A run of every uhdm2rtlil row of the control sweep (both modes) on the scratch
binary before the gate: only ibex_top and ibex_top_tracing change bytes.

## Surelog bugs found

None decided by the LRM.  (Surelog rejects `$bits(logic [K-1:0])` over a
module parameter in a generate-for header, UH0700; legal SystemVerilog, but no
database, so no law there.)

## Gates

First gate (stages probe, surelog, uhdm2rtlil; the binary before the type
parameter boundary): exit 1.  probe regressions=2 (r11u500repro TB/tb13 EQUAL
-> NOT_EQUAL, v11u500repro att/a10 STRICT_NOTEQUAL -> NOT_EQUAL), surelog
regressions=4 (PositionalTypeParam and TypeParamPortBits, both modes,
CMP_EQUAL -> CMP_NOTEQUAL), uhdm2rtlil regressions=0.  All six are
§ defGenHdrBitsTypeFolds742 folding `$bits` of a type parameter, or of a
module struct whose member width reads `Cfg.AddrWidth` (a member select the
first predicate skipped); the boundary above fixes them (each reads its base
verdict again on the final binary, both modes).

Second gate (the same stages; final binary): exit 0.  probe regressions=0
(only-fresh=92, every new case EQUAL); surelog regressions=0, no mover;
uhdm2rtlil regressions=0, no conversion.  The surelog row Google (testflags)
reads TIMEOUT, as in the baseline.  This matches the prediction below.

Content scan against the base's control sweep: content moved on 96 pairs.
92 are the new probe cases (ONLY_SWEEP).  The other four are uhdm2rtlil
ibex_top and ibex_top_tracing in both modes (NOT_EQUAL against the control,
toward golden: object keys not shared with golden 11541 -> 11497 and 15347 ->
15303; idnew prints nothing).  One probe pair reads RAW_STRICT_EQUAL (bytes
only).  No other row moved.

## Predicted movers (written before the second gate)

- uhdm2rtlil ibex_top and ibex_top_tracing, both modes: content changes
  toward golden, stay CMP_NOTEQUAL.  No other uhdm2rtlil row moves.
- Probe stage: the 92 new cases of tests/probe/r11u742repro read equal; no
  other case leaves its verdict.  regressions=0.
- Surelog stage: no row leaves equal.  regressions=0.
