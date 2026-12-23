# r11u775repro: a package enum written from two packages

Implementer pass. Base: the pushed head (passes up to 770 and 769 landed) plus
pass 773 as delivered, a local commit. No independent verifier has run yet;
the master assigns one.

## The cause

Take a package enum typedef `a::door_e`. Its writers are subroutine formals
that name it. Pass 775 covers the case where the writers stand in TWO
packages:
- the home package's own out-of-body definition `base::open(door_e d)`;
- an importing package's class with an out-of-body definition
  `derived::open(door_e d)` (cells x4, x5 of pass 773's verifier, and the
  master's x02).

Every landed law declined this container mix:
- § tfArgClassMethodOrder176 needs one unit;
- § tfArgOutsideClassOrder216 needs every outside writer to be a class
  method;
- § tfArgDefTopSplit176 declines a class writer beside outside writers;
- the one-container check declines the rest.

So the base kept the declaration span on EVERY object of the typedef: the
listings, the formals, and every copy. Golden moves all of them.

## Step 0 (sent to the master before any edit)

Verdicts on base.bin (parse / elab):
- x1, x2, x3: STRICT_EQUAL / STRICT_EQUAL.
- x4, x5: STRICT_NOTEQUAL line / STRICT_NOTEQUAL line.
- x02: CMP_FAIL / CMP_FAIL.

The search covered every .sv/.svh/.v/.vh file under Surelog/tests,
uhdm2rtlil/test, sv-tests/tests and sv-tests/third_party/tests: 10516 paths,
fenced before any file was opened. The shape is in no suite row:
- The 125 out-of-body definitions with an enum formal are all inside the UVM
  library. Their enums are uvm_pkg's own, so they are pass 773's shape.
- The formals that name another package's enum are package FUNCTIONS only:
  - pkg_func_case_return_by_name reads EQUAL in the baseline;
  - kmac_pkg and lc_ctrl_pkg sit in trees that are not rows;
  - PackedArrayHierPath is SLANG_REJECT.
- So no not-EQUAL row of golden_surelog.csv, golden_uhdm2rtlil.csv or
  golden_svtests.csv holds the shape. This pass is probe evidence. The
  uhdm2rtlil stage was not run.

## The rule (golden, decoded on grid T / R)

Surelog binds ONE elaborated object for the typedef in every importer.
- CompileHelper::importPackage inserts the package's data types
  (CompileHelper.cpp:174-181).
- compileTfPortList's `populateCoreMembers(type, type, ts)`
  (CompileStmt.cpp:2226) moves that object at each writer's compile.

The compile order:
1. The packages, in SOURCE order (AnalyzeFile.cpp:209,
   CompileDesign.cpp:2510). Each package is compiled twice, elaborated and
   then unelaborated (CompilePackage.cpp:61-70). Each compile moves the object
   by that package's own items: functions, tasks and out-of-body definitions.
2. The modules, the interfaces and the programs.
3. The classes, in the class map's KEY order (`<package>::<class>`).

The home package's DEFINITION listing is an object of its own. Only the home
package's own items move it.

Every clone reads the span the object had at the moment the clone was taken:

| holder | golden span | evidence |
|---|---|---|
| home package, unelaborated (allPackages): listing, parameter, formals | the home package's last own item, or the declaration if it has none | g01, g03 |
| home package, elaborated: listing, parameter; every formal; importer listings; module and class listings | the last writer of the whole compile | all |
| importing package Q, elaborated (topPackages): its import copy of a home parameter, and of a home subroutine's formal | the span BEFORE Q's own items | g01 `b::DEF` 11:28 |
| importing package Q, unelaborated (allPackages): the same copies | the span AFTER Q's own items | g01 `b::DEF` 19:29 |
| Q's own parameter (`parameter door_e MY`) | the last writer | g10 |
| a module, interface or program import copy of a home parameter | the span after EVERY package | g01, g06, g11, g14 (holders), h06, h07 |
| a module copy of Q's import copy (import through Q) | Q's elaborated copy | g12 |
| a module copy of Q's OWN parameter | the span after every package | g18 |
| a module's own parameter | the last writer | g08 |
| a class of Q: its import copy of a home parameter | the span when that class's compile starts (the class writers whose key sorts before it) | g01 9:31, g07 19:29 |

A typedef of a struct moves the same way (h03). A plain vector typedef has
no shared object (h04: equal on both binaries).

## The law

**§ pkgEnumCompileTimeline775** lives in src/UhdmExporter.cpp. Its switch is
`R11U775_TIMELINE_OFF` (`R11U775_OFF` drops the pass). It has three parts:
1. At the one-container decline, the selection.
2. Beside § 176's split writer, the application to the two listings.
3. A design-final drain after § 773's.

When it applies (all four must hold):
- an enum, struct or union typedef of a package;
- every writer stands in a package;
- the writers are in two packages or more;
- every earlier law declined the mix.

What it does:
- It builds the timeline: per package the writer before and after it, the
  writer after every package, the class writers in key order, and the last
  writer overall.
- The definition listing takes the home package's own last item. The
  elaborated object takes the last writer.
- Every object of the typedef's name still at the declaration span takes the
  span its holders read.
- Where ours shares one object among holders that read different spans, each
  other holder gets a clone, hung at its reference. Golden holds one object
  per holder there.
- An object the timeline placed is exempt from § cloneAggTsAtHomeListing241,
  which runs later (in finish241) and stamps every typespec inside an
  importer's copy of a home subroutine with the home definition listing's
  span. Golden g01: the unelaborated importer's copy `b::base::open::d`
  reads 19:29, the span after b's items, not the home listing's 11:28.
  Where § 241 makes a private copy of such an object, the copy keeps the
  timeline's span.
- A declaration in an included file lies outside every package's lines. Its
  package is the one whose listing holds a parameter or subroutine of its
  name at its location, the home package first (cases i01..i04). This
  answers the caution from the verification of pass 773.
- When two param_assigns in one scope name the same parameter (imported
  through two packages), the k-th assignment of the name reads the k-th
  parameter of the name. Ours binds both left sides to the first one (g12,
  g18 `work@top` #2).

Abstentions:
- **A writer package declared BEFORE the home package** (R/g15). Golden drops
  that importer's unelaborated package, so the cell is CMP_FAIL on both
  binaries. The law leaves the typedef and the bytes are the base's.
- **A holder in a generate scope** (R/g16, R/g17). Golden reads the last
  writer there. The law leaves the object, so it keeps the base's span. Both
  cells are CMP_FAIL at another head.
- **Not measured**: a class's own parameter, and a home class's import copy.
  The law leaves them.

## Grid (both modes; P = base.bin, N = final.bin)

The T cells are under tests/probe/r11u775repro/cases/T. All 31 read
STRICT_EQUAL on final.bin in both modes (62 databases). Every cell's Surelog
log is free of `ERR:` and `SNT:`, and every slang log is free of `error`.

The verdict alone is not the judge. The strict comparator excuses a span on
a named typedef reached through a reference when golden lists that typedef
at more than one span and ours is one of them. So every cell was also read
by a holder table: each enum or struct typespec as (listing, holder chain,
span), golden against ours.
- 30 of the 31 cells have no holder row that differs, in both modes.
- x3 has 6 (parse) and 5 (elab) differing rows. These are the base's own,
  and the base's bytes are unchanged there: the law does not fire on x3. They
  belong to § 216's class copies.

An earlier build read STRICT_EQUAL on every cell, yet held a wrong span on
the importer's copy of the home formal in every cell, plus a wrong span on
the second `work@top` param_assign in g12 and g18. The holder table found
them; the fixes above remove them.

| cell | shape | P | N |
|---|---|---|---|
| i01_param_in_include | the home parameter in an included file | line | EQUAL |
| i02_oob_in_include | the home out-of-body definition in an included file | file | EQUAL |
| i03_importer_oob_in_include | the importer's out-of-body definition in an included file | line | EQUAL |
| i04_importer_param_in_include | the importer's own parameter in an included file | line | EQUAL |

| cell | shape | P | N |
|---|---|---|---|
| x3_importer_inbody | the importer's in-body method (§ 216's ground) | EQUAL | EQUAL |
| x4_importer_oob_derived | the verifier's x4 | line | EQUAL |
| x5_importer_oob_noextend | the verifier's x5 | line | EQUAL |
| g01 | the importer's out-of-body method | line | EQUAL |
| g02 | the importer's package function | line | EQUAL |
| g03 | the home package without its own item | line | EQUAL |
| g04 | a qualified formal `a::door_e` | line | EQUAL |
| g05 | a task | line | EQUAL |
| g06 | two importing packages | line | EQUAL |
| g07 | home `z`: class key order | line | EQUAL |
| g08 | a module's own parameter | line | EQUAL |
| g09 | a home localparam | line | EQUAL |
| g10 | the importer's own parameter | line | EQUAL |
| g11 | an interface importer | line | EQUAL |
| g12 | a module importing both packages | line | EQUAL |
| g13 | a constructor | line | EQUAL |
| g18 | the importer's own parameter through a module import | line | EQUAL |
| h01 | an enum with a base type | line | EQUAL |
| h02 | two enums | line | EQUAL |
| h03 | a struct typedef | line | EQUAL |
| h04 | a vector typedef | EQUAL | EQUAL |
| h06 | two instances of an importer | line | EQUAL |
| h07 | a generate-for with 3 instances | line | EQUAL |
| h09 | a qualified package-function writer | line | EQUAL |
| h11 | a named import | line | EQUAL |
| h12 | two out-of-body definitions in the importer | line | EQUAL |
| h15 | an in-body method and a package function in the importer | line | EQUAL |

The residues are under tools/probe/r11u775repro/cases/R. Every one is CMP_FAIL
on both binaries. "Holders" counts the typespec copies against golden, base
then final.

| cell | first difference | holders, both modes |
|---|---|---|
| g14_program_importer | `program: work@prog`'s parameter listing (not this law's) | 26 and 27 move toward golden, 0 away |
| g15_importer_first_in_source | golden lacks the unelaborated package b; the law abstains | bytes are the base's |
| g16_gen_import | a generate-block constant (not this law's); the abstention | 24 move toward golden, 0 away |
| g17_gen_module_import | the same as g16 | 31 and 33 toward, 0 away |
| h10_alias_param | the alias listing under the module (`vpiInstance` package b) | 15 and 19 toward, 0 away |
| x02_two_pkgs_all_importers | see below | 51 and 56 toward, 0 away |

x02's first difference is the ref_typespec of the formal default's constant
(`door_e d2 = DEF` in derived::set): golden 14:39, ours has none (RHS null).
That is a cause of its own and the next head. The interface's param_assign
values also read class-time spans that the law does not model.

## Checks

- **Objects that neither golden nor the base has** (key = kind, name, parent
  kind; idlist195): 0 cells, both modes, over the grid T and R.
- **Switch off**: with `R11U775_OFF=1` or `R11U775_TIMELINE_OFF=1`, final.bin
  gives base.bin's bytes on every cell above. It also does so on the 1724
  case directories of passes 146, 176, 180, 193, 216, 219, 231, 299, 541,
  574, 587, 719, 761, 766, 769, 770 and 773, in both modes.
- **Landed cases**: with the law on, only 4 of those 1724 case directories
  change bytes. All 4 move from STRICT_NOTEQUAL to STRICT_EQUAL in both
  modes, with 0 holder rows that differ:
  - r11u176repro/cases/F3/s13_class_and_other_pkg
  - r11u216repro/cases/TW/w03
  - r11u216repro/cases/TW/w16
  - v11u219repro/cases/E/e11_pkg_decl_vs_name_order

  The 13 cases of pass 773 keep their bytes.
- **The fifth probe conversion, r10uvm32repro/t42a** (outside the 1724):
  - It reads STRICT_EQUAL in both modes.
  - Its holder rows that differ fall from 33/35 (base) to 5/5.
  - The enum `aen_t` is golden's everywhere.
  - Residue: the 5 rows left are the struct `ast_t` formal copies in the
    importers pb42, pc42 and pd42. Those are § 32 and § 241's private struct
    copies, which still read the home listing's 21:44. Golden reads the
    timeline's spans there (28:44 and 43:44). This law does not reach them
    (`ast_t copies=0 clones=0`).

## Gate prediction (written before the gate)

Stages run: probe, surelog, svtests. The uhdm2rtlil stage is not run, because
step 0 found no row with the shape there.
- **probe**
  - The 27 T cases are fresh EQUAL rows.
  - 4 CONVERSIONs: s13_class_and_other_pkg, TW/w03, TW/w16 and
    e11_pkg_decl_vs_name_order.
  - The base's own movers: the 13 fresh cases of pass 773. Any other line is
    the base's; I check it against base.bin.
  - No regression from this law.
- **surelog**: no mover.
- **svtests**: no mover from this law. Its writers in uvm_pkg are one package.
  The base's movers are pass 773's UVM conversions.

## Gates

**Gate 1** ran on an earlier build, before the holder-table check found the
three wrong copies. It exited 0.

| stage | regressions | conversions | changes | only-fresh |
|---|---|---|---|---|
| probe | 0 | 5 | 0 | 40 |
| surelog | 0 | 0 | 0 | — |
| svtests | 0 | 117 | 0 | — |

- probe: the 4 predicted conversions, plus r10uvm32repro/t42a, which I did
  not predict. The fresh rows are this pass's 27 cases and the 13 of
  pass 773.
- svtests: the 117 conversions are pass 773's UVM rows, the base's.

**Gate 2** ran on the final binary and exited 0, as predicted.

| stage | regressions | conversions | changes | only-fresh |
|---|---|---|---|---|
| probe | 0 | 5 | 0 | 44 |
| surelog | 0 | 0 | 0 | — |
| svtests | 0 | 117 | 0 | — |

- probe: the same 5 conversions as gate 1. The 44 fresh rows are this pass's
  31 cases and the 13 of pass 773.
- svtests: the 117 conversions are pass 773's, the base's.

**Content scan** against the head's control, which holds pass 773 as
verified. Outside this pass's own cases and pass 773's, the rows that moved:
- **Probe**
  - The 5 conversions.
  - r10uvm31repro/t41a. This law moves it: CMP_FAIL on both binaries, at a
    decompile head. Its differing holder rows fall from 23/32 to 0/0, and no
    object is new.
  - r11u123canon t07_nested_struct_dag16. Its bytes on base.bin and
    final.bin are identical, so this movement is the base's.
- **svtests**: 30 UVM and tnoc rows. Every one gives identical bytes with the
  pass on and with `R11U775_OFF=1`, so the movement is the difference between
  pass 773 as delivered and as verified, i.e. the base's.
