# Pass 816 (implementer): a crash of the binary on `'{default: D}` of an imported package struct parameter

Base: 258396185f (slang v12.3, Surelog and UHDM v2.3, uhdm2rtlil v0.71.5;
passes 803 to 810 and 812 landed).  Direction in every diff: LHS, `<`,
golden = Surelog; RHS, `>` = ours.

## Step 0 (written before any source edit)

Target: the crash cells of the brief (crash816 sources `m5_initial`,
`m1_always_comb`, and their origin
tools/probe/v11u523repro/cases/VT/vt04_unscoped_import), with the two
neighbours that do not crash (`m4_scoped_no_crash`: `p::st_t` and `p::D`
with no import; `m6_positional_no_crash`: `'{D, D}`).  Measured on the
base binary (scratch pristine.bin), parse view and elaborated view
(`--elabuhdm`), each with and without `--single-unit`, all with
`--nobuiltin`; golden is Surelog v2.3 `-parse` (and `-parse -elabuhdm`)
on the same single file, Surelog's log free of `ERR:` and `SNT:`.

- Verdict: m5, m1 and vt04 exit 139 (SIGSEGV) in all four settings, five
  runs each the same.  `--single-unit` is NOT what makes the crash: the
  binary dies without it too, in both views (the brief's "exit 0 without
  the flag" does not reproduce on this base).  m4 and m6 exit 0 and read
  STRICT_EQUAL in all four settings (m4 193 / 181 objects, m6 229 / 217).
- Place: gdb on the release binary: `typedefParentModel134`
  (src/UhdmExporter.cpp) calls a virtual through a freed object.  At the
  fault the walked object is a `string_typespec` (the member key `a` of
  `'{a: 2'b10, t: 1'b1}`) whose `VpiParent` (offset 0x20) is a
  `ref_typespec` that `UHDM::Serializer::Erase` freed earlier in the run.
  All seven Erase calls of the run are in `defaultParamPatternClone624`
  (src/ModuleEmit.cpp): the site's `ref_obj` `D`, then per tagged operand
  of the definition's `D` param_assign its `ref_typespec`, its constant
  and the `tagged_pattern`; the operand key's `string_typespec` is NOT
  erased.  typedefParentModel134 walks `s.AllObjects()` (every live
  object) up its parent chain (`inUnelabPkg`), and the surviving key's
  chain enters the freed `ref_typespec`.
- Switches: `R11U624_DEFAULTPARAM_OFF=1` (or `R11U624_OFF=1`) alone makes
  every crash cell exit 0 (the law does not run); `R11U134_TDPARENT_OFF=1`
  also hides it (the walk that reads the stale parent does not run);
  `R11U523_OFF`, `R11U134_CAUNPARENT_OFF`, `R11U212_OFF`,
  `R11V624_DPSITEOWN_OFF` do not.
- Shape: the definition's `D` is an IMPORTED parameter (`import p::*;`,
  the module lists `work@top.D` with `vpiImported:p` and its own
  param_assign copy).  In that copy the key's `string_typespec` is parented
  at the `ref_typespec` of its `tagged_pattern` (the copy is a deep clone:
  the clone parents the cloned actual at the cloned reference), where a
  module's own parameter parents it at the `tagged_pattern`.  The flatten
  of § defaultParamPatternClone624 erases the key's typespec only when it
  is parented at the `tagged_pattern` (`st->VpiParent() == otp`), so in the
  imported copy it frees the reference and keeps the key alive with a
  dangling parent.  `p::D` with no import gives the top no parameter `D`:
  the law does not run (m4).  `'{D, D}` has no `default:` key: the law
  does not run (m6).
- Mover: neither slang v12.3 nor Surelog v2.3.  The release exporter
  (land799.bin, slang v12.2, UHDM v1.96) dies the same way on m5, m1 and
  vt04 in all settings; vt04 was measured at pass 523 (before pass 624
  wrote the flatten) without a crash.  The cause came with pass 624
  (b5843a3fdb).
- What golden writes at the place (read on the base with
  `R11U624_DEFAULTPARAM_OFF=1`, which exits 0 and reads NOT_EQUAL): the
  definition's imported `D` param_assign Rhs is flattened (operands are
  the constants, a `ref_typespec` to `p::st_t` on the operation) and the
  `default:` site holds a clone of the instance's value: exactly what the
  law 624 writes when it runs to its end.  So the law's output is what
  golden wants; only its erase is wrong.
- Nearest law and its boundary: § defaultParamPatternClone624's flatten
  (and its § defaultFlattenEraseConstTs624v, which already erases a
  constant's typed reference with its actual when the actual is parented
  at the reference).  The key's typespec is the same shape one level up:
  the actual is owned by the reference that is erased.

## Root cause

Two laws, each right alone, meet in this cell:

1. § impCopyTagTsAtRef694 (src/ParamEmit.cpp, pass 694) moves the key's
   `string_typespec` of every tagged operand of a module's IMPORT COPY of a
   package parameter from the `tagged_pattern` to the key's
   `ref_typespec` (golden's parent there: Surelog's clone_tree DeepClones
   the actual with the cloned ref as its parent; pass 694's pair
   tests/probe/r11u694repro/cases/A/a01 / a29).
2. § defaultParamPatternClone624's flatten (src/ModuleEmit.cpp, pass 624,
   older than 694) rewrites the top definition's `D` param_assign in place
   and erases each old operand: the key's `string_typespec` ONLY when it
   is parented at the `tagged_pattern`, then the `ref_typespec`, the
   constant and the `tagged_pattern`.

On an import copy (only there: a top's `import p::*;` or `import p::D;`,
in the module or at `$unit`, makes the top list `D`; `p::D` with no import
gives the top no `D` and the flatten does not run) the key is parented at
the `ref_typespec` since pass 694, so the flatten frees the reference and
keeps the key, which still points at it as its parent.  The container
that still holds it is the Serializer's object table: typedefParentModel134
(src/UhdmExporter.cpp) walks `s.AllObjects()`, every live object, up its
parent chain (`inUnelabPkg`), and calls a virtual through the freed
reference.  Whether the freed memory still reads as an object decides
whether the process dies (c07 elaborated view did not, with the same
bytes as the fixed binary).

Which single switch removes the crash (base binary, m5, both views):
`R11U624_DEFAULTPARAM_OFF` (no flatten), `R11U694_OFF` (the key stays at
the `tagged_pattern`, the flatten's test matches; with it the base's and
the patched bytes are identical on m5), `R11U134_TDPARENT_OFF` (the walk
does not run).  `R11U523_OFF` does NOT (§ pkgPatParamSubst523, named by the
brief, is not involved: it writes nothing in this cell).  `--single-unit`
plays no part: the base dies with and without it.

## The law

§ flattenKeyTsOwnedByRef816 (src/ModuleEmit.cpp, in
defaultParamPatternClone624's flatten loop), switch `R11U816_KEYTSREF_OFF`
(`R11U816_OFF` drops the pass): the key's `string_typespec` is erased with
the `ref_typespec` it hangs on when its parent is that reference (as well
as when its parent is the `tagged_pattern`, the base's test).  The key has
no other holder than the reference's `Actual_typespec`, and the flatten
erases the reference: the object goes where its owner goes, no stale
parent pointer is left.  It is not a liveness test at the crash line.
With the switch set the binary is the base, crash included (checked: 132
runs over the pass's cells and a spread of the width cells, byte-identical
or the same exit status, the crash cells 139 on both).

Clause (CLAUSES): the key's parent is the reference (an import copy) and
not the `tagged_pattern` (a parameter the module declares): pair
C/c01_import_initial (law fires, crash on the base) /
C/c06_own_localparam (the base's erase, the law does not fire, EQUAL on
both binaries, byte-identical).  The parent itself is golden's by pass
694's pair.  No abstention: an erased reference never leaves its key
behind.

Golden is not changed by the law in any reached object: the key is
unreachable once the flatten replaced its operand (UHDM's collection on
save erases it in the base too; c07's elaborated view, which the base
survives, is byte-identical on both binaries).

## Grid (tools/probe/r11u816repro/cases, tests/probe/r11u816repro/cases)

Gate flags (`--single-unit --nobuiltin`), parse view `p` and elaborated
view `e` (`--elabuhdm`); golden Surelog v2.3 `-parse` (`-elabuhdm`), logs
free of `ERR:`/`SNT:`.

| cell | shape | base p / e | patched p / e |
|---|---|---|---|
| C/c01_import_initial | `import p::*;` `initial v = '{default: D};` | 139 / 139 | STRICT_NOTEQUAL fullname / same |
| C/c02_import_always_comb | always_comb | 139 / 139 | STRICT_NOTEQUAL fullname |
| C/c03_import_named | `import p::st_t; import p::D;` | 139 / 139 | STRICT_NOTEQUAL fullname |
| C/c04_unit_import | `import p::*;` at `$unit` | 139 / 139 | STRICT_NOTEQUAL fullname |
| C/c05_import_assign | `assign v = '{default: D};` | 139 / 139 | STRICT_NOTEQUAL fullname |
| C/c07_import_two_sites | two `initial` sites | 139 / STRICT_NOTEQUAL | STRICT_NOTEQUAL fullname (e: byte-identical to base) |
| C/c09_import_ff | always_ff `<=` | 139 / 139 | STRICT_NOTEQUAL fullname |
| C/c10_import_parameter | package `parameter` | 139 / 139 | STRICT_NOTEQUAL fullname |
| C/c11_import_keys_reversed | `'{t: .., a: ..}` | 139 / 139 | STRICT_NOTEQUAL fullname |
| C/c14_import_three_keys | three members | 139 / 139 | STRICT_NOTEQUAL fullname |
| tests C/c06_own_localparam | D declared in the module | EQUAL / EQUAL | same bytes |
| tests C/c15_own_parameter_named | module `parameter` | EQUAL / EQUAL | same bytes |
| tests C/c08_import_genblk | site in a generate-for (3 iterations): 624 does not run | EQUAL / EQUAL | same bytes |
| tests C/c12_scoped_no_import | `p::D`, no import | EQUAL / EQUAL | same bytes |
| tests C/c13_import_positional | `'{D, D}` | EQUAL / EQUAL | same bytes |
| tests R/r01_import_plain_read | `initial v[0] = D;` (no default site) | EQUAL / EQUAL | same bytes |
| crash816 m1, m5; v11u523repro VT/vt04 | the brief's sources | 139 / 139 | STRICT_NOTEQUAL fullname |

Each crash cell gives the same bytes with and without `--single-unit` on
the patched binary, and the same bytes as the base binary under
`R11U694_OFF=1` (the base's non-crashing path) except c04 (where pass 694
moves other reached objects); object keys (idlist23: kind, name, parent
kind) of every cell, both views: 0 objects that neither golden nor the
base (the base's own database, or its `R11U694_OFF` database where the
base dies) has.

## Residue (one cause, not this pass's root)

Every crash cell, now uhdm-cmp equal, reads STRICT_NOTEQUAL at ONE field:
the `ref_typespec` of the TOP INSTANCE's `D` param_assign Rhs operation
(the elaborated listing).  Golden: parented at the operation, full name
`work@top`, bound to the package's `p::st_t` (2:11-2:52).  Ours: no
parent, no full name, bound to the module's import listing copy
(2:11-7:13; the strict comparator does not read that span).  The base
writes the same reference when the flatten does not run
(`R11U624_DEFAULTPARAM_OFF`), so it is not the law's.  Minimal pair:
tests R/r01_import_plain_read (`initial v[0] = D;`: golden too leaves
that reference without a parent, EQUAL) / C/c01_import_initial
(`initial v = '{default: D};`: golden parents it).  The site in a
generate block (c08) leaves golden's reference unparented too, as 624
leaves the site.  A first try (parent the instance's reference at its
operation when 624 clones it) did not fire: the reference ours writes
there is not yet on the operation 624 reads, so the writer is a later
step; not decoded in this pass.

## Width of the crash (base binary, exit status only)

- Search: every dut.sv under tests/probe and tools/probe holding the token
  `import` and a `default` key (`grep -lE 'default[[:space:]]*:'`; also
  case `default:` items): 607 cells; then every other dut.sv with a
  `'{ ... default:` pattern: 1403 cells.  2010 cells, `--single-unit
  --nobuiltin`, parse and `--elabuhdm`, 2 jobs (scratch bin/width.sh).
- Result: ONE cell exits with a signal, tools/probe/v11u523repro/cases/VT/
  vt04_unscoped_import (139 both views); 8 cells exit 3 (slang rejects the
  source; the same on the patched binary).  One cause, this one.
- Suites: every Surelog-suite and uhdm2rtlil row runs in the gate with
  `--single-unit` already (scripts/verify_golden.py adds it to every row
  without `-fileunit`); the control sweep of the base (base812) has no row
  of either suite, nor any probe case, whose run died (statuses: no crash
  status; SLANG_REJECT details are slang errors).  The probe stage
  (scripts/check_probe.py) runs every case with `--single-unit
  --nobuiltin`, parse view only; the sv-tests stage with `--single-unit`
  (scripts/svtests/svtests_matrix.py).  So every gate stage runs the
  binary under `--single-unit`; the crash shape was in no gate case (vt04
  is a residue cell under tools/probe).
- Patched binary on the same 2010 cells, both views: byte-identical to the
  base on all 4002 databases the base writes, vt04 exits 0.

## Predicted movers

The law changes only runs that freed an object a later step reads: on
every measured cell the bytes are the base's.  Probe stage: the six new
cases of this pass (EQUAL on the base too, fresh cases), nothing else.
Surelog and uhdm2rtlil suites: none.  sv-tests: none.  Content scan: no
row outside the pass's own cases.

## Gate (final binary, stages probe, surelog, uhdm2rtlil, svtests; exit 0)

    probe      regressions=0 conversions=0 changes=0 only-fresh=6 only-committed=0
    surelog    regressions=0 conversions=0 changes=0 only-fresh=0 only-committed=0
    uhdm2rtlil regressions=0 conversions=0 changes=0 only-fresh=0 only-committed=0
    svtests    regressions=0 conversions=0 changes=0

The six fresh probe rows are this pass's cases, all EQUAL.  As predicted.
The downstream stage was not run (the master's landing gate runs it; no
uhdm2rtlil row's bytes can move: the binary is byte-identical to the base
wherever the base writes a database).

Content scan against the control sweep of the base (base812): 71357 pairs
differ in bytes; 71349 STRICT_EQUAL, 6 ONLY_SWEEP (the six fresh cases), 2
RAW_STRICT_EQUAL (probe r11u123canon arms/t07_nested_struct_dag16 and
sv-tests generated/tnoc/tnoc: both read RAW_STRICT_EQUAL in the scans of
earlier passes too; t07 is byte-identical between the base and the final
binary when run in this worktree, and the law writes no trace there).
"content moved: 6" are the six fresh cases.  No row outside the pass's
own cases.

No independent verifier has run on this pass yet.

