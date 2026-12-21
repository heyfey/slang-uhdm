# v11u775repro: verification of pass 775 (a package enum written from two packages)

Verifier pass. Base: the pushed head (passes up to 773 landed, 773 as its
verifier left it). Pass 775 was written on an older local base and moved
onto this head by the master; git merged it without a conflict.

## Verdict

| law | verdict |
|---|---|
| § pkgEnumCompileTimeline775 (R11U775_TIMELINE_OFF) | ACCEPT-WITH-FIX |
| § timelineRhsHolder775v (R11V775_RHSHOLDER_OFF), verifier fix | new |
| § timelineImportPath775v (R11V775_IMPORTPATH_OFF), verifier fix | new |

The implementer's law holds on its 31 cases and on 26 new equal cells of a
held-out grid. Two kinds of holder the law placed with the wrong moment (the
strict comparator passed them; the holder table found them) are fixed by the
two verifier laws. The file-static set of the implementer's patch is moved
into src/law/LawState.h (`timelineDone775()`) and cleared at the start of
every design's drain.

Regions of src/UhdmExporter.cpp this pass changes: the file-scope externs
before exportDesign (the static set removed), the § 241 walk in finish241
(the implementer's two lines), the Timeline775 state beside OobMove773, the
one-container decline of the § 176 writer selection, the listing
application beside § 176's split writer, and the drain after the 773 drain
(both verifier laws are inside the drain).

## The judge: the holder table

Every enum, struct or union typespec line of the three dumps (golden, base,
patched) is keyed by its holder chain (ancestor objects and field labels up
to twelve levels, the `weaklyReferenced` section cut off), and the spans
under one key are compared as multisets. `gn` counts the keys where patched
differs from golden, `gp` where the base does, `away` the keys where the
base equals golden and patched does not. Objects neither golden nor the base
has: `(kind, name, parent kind)` from idlist195, a key whose patched count is
above both.

## Item 1: the merge

The moved patch's changed lines equal the implementer's patch line for line
(only LAW files differ in order). The 773 drain runs before the 775 drain and
the 775 selection `continue`s before the 773 selection, so one typedef is
taken by one of them: one writer package goes to the landed laws, two or more
to this one.

| set | cells | rebased against base | verdict on rebased |
|---|---|---|---|
| pass 773 cases (r11u773repro, v11u773repro) | 54, both modes | byte-identical, 108 of 108 | STRICT_EQUAL 108 of 108 |
| pass 775 cases (r11u775repro T) | 31, both modes | 29 move, 2 identical (x3, h04) | STRICT_EQUAL 62 of 62 |
| holder table of the 31 | 62 databases | | gn=0 on 60; x3 6 / 5 (the base's, bytes identical) |

Switch-off identity (verified binary; base = land771.bin; 1990 case
directories: every probe directory of passes 146, 176, 180, 193, 216, 219,
231, 241, 265, 285, 299, 541, 574, 587, 719, 761, 766, 769, 770, 773, this
pass's 31, the 38 cells of my grid and the four held-out cells; both
modes):

| run | equal to | cells |
|---|---|---|
| `R11U775_OFF=1` | base | 3980 of 3980 |
| `R11U775_TIMELINE_OFF=1` | base | 3980 of 3980 |
| `R11V775_OFF=1` | rebased.bin (the implementer's law alone) | 3980 of 3980 |
| switch on | base | all but the pass's cells, my cells, the held-out cells and the 4 named conversions (s13_class_and_other_pkg, TW/w03, TW/w16, e11_pkg_decl_vs_name_order), both modes |

Exit status: 0 everywhere but two r11u146repro grid cells (ucp/u1_inst,
u3_two_inst) on which the base exits 4 too, byte-identical.

Suite and UVM rows with the switch on: BuildUVMPkg (worktree copy of
uvm_pkg.sv, `--single-unit`) base 4.03 s / 268 MB, verified 4.05 s / 275 MB,
one md5 for both outputs; sv-tests 16.11--sequence-subroutine-uvm base
5.15 s, verified 5.09 s, one md5. Every other suite row: the content scan
below.

## Item 2: the timeline, step by step (my held-out grid, cases/A)

Every cell starts from the implementer's g01 shape with one change; both
modes; verdict base -> verified, holder table, new objects.

| cell | the step varied | verdict | gp -> gn (parse / elab) | new |
|---|---|---|---|---|
| o01_module_between_pkgs | a module declared between the packages | line -> EQUAL | 36->0 / 41->0 | 0 |
| o02_uninstantiated_module | an uninstantiated module with a parameter `SP = DEF` | line -> EQUAL | 45->0 / 51->0 | 0 |
| o03_program_importer | a program importer | CMP_FAIL both | 42->4 / 47->4 | 0 |
| c01_third_imports_both_nowriter | a third package importing both, no writer; the module imports it | line -> EQUAL | 48->3 / 55->3 | 0 |
| c02_third_imports_both_writer | the same with a package function writer | line -> EQUAL | 52->0 / 57->0 | 0 |
| c03_third_imports_b_only | a third package importing only the importer | line -> EQUAL | 48->2 / 53->2 | 0 |
| c04_third_class_param_copy | a class in the third package (in-body writer) | line -> EQUAL | 53->0 / 62->0 | 0 |
| c05_third_class_only_a | c04 without `import b::*` | line -> EQUAL | 51->0 / 59->0 | 0 |
| c06_b_own_param_in_c | c02 plus an own parameter of the importer | line -> EQUAL | 58->0 / 63->0 | 0 |
| w01_importer_dpi | the importer's only writer a DPI import | EQUAL both, bytes identical | 9 / 9 | 0 |
| w02_importer_iface_class_proto | a pure virtual prototype of an interface class | EQUAL both, identical | 6 / 5 | 0 |
| w03_importer_variable_only_between | a package with a variable only, between two writers | CMP_FAIL both | 48->1 / 53->1 | 0 |
| w04_module_function_writer | a module function writer (outside the packages) | line both, identical | 38 / 44 | 0 |
| w05_importer_typedef_of_enum | a typedef of the enum in the importer | EQUAL both, identical | 3 / 3 | 0 |
| w06_importer_task_inbody_class | an in-body task of an importer class | EQUAL both, identical | 6 / 5 | 0 |
| w07_three_writers_last_cls_vs_pkgfn | three writer packages, the last a package function | line -> EQUAL | 48->0 / 53->0 | 0 |
| k01_key_vs_source_across_pkgs | `b::a_cls` against `a::z_cls` | line -> EQUAL | 36->0 / 41->0 | 0 |
| k02_nested_class | a nested class in the importer class | line -> EQUAL | 41->0 / 49->0 | 0 |
| k03_derived_class_oob | the importer class derived from the home class | line -> EQUAL | 36->0 / 41->0 | 0 |
| k04_param_class_oob | a parameterized importer class and a specialization | line -> EQUAL | 36->0 / 41->0 | 0 |
| k05_class_param_typed_enum | a class parameter typed by the enum | line -> EQUAL | 37->0 / 42->0 | 0 |
| k06_unit_class_writer | a `$unit` class writer | line both, identical (the law stands back) | 37 / 42 | 0 |
| k07_home_class_import_copy | a home class's localparam `BL = DEF` | CMP_FAIL / line -> EQUAL | 37->0 / 42->0 | 0 |
| t01_union | a packed union typedef | line -> EQUAL | 35->0 / 39->0 | 0 |
| t02_enum_in_struct_member | a struct with an enum member, the formal the struct | line -> EQUAL | 17->0 / 22->0 | 0 |
| t03_unpacked_array_typedef | an unpacked array typedef as the formal | CMP_FAIL both, identical | 1 / 2 | 0 |
| f01_module_own_param_ref | a module's own parameter `P = DEF` | line -> EQUAL | 38->0 / 43->0 | 0 |
| f02_module_own_param_lit | `P = D2` | line -> EQUAL | 38->0 / 43->0 | 0 |
| f03_iface_own_param_ref | an interface's own parameter `IP = DEF` | line -> EQUAL | 45->0 / 50->0 | 0 |
| f04_iface_own_param_lit | `IP = D2` | line -> EQUAL | 45->0 / 50->0 | 0 |
| f05_importer_own_param_ref | the importer's own `MY = DEF` | line -> EQUAL | 38->1 / 43->1 | 0 |
| f06_importer_own_param_lit | `MY = D2` | line -> EQUAL | 38->0 / 43->0 | 0 |
| f07_module_own_param_cast | `P = door_e'(1)` | line -> EQUAL | 39->0 / 44->0 | 0 |
| i05_include_in_two_pkgs | one file with a writer function included by both packages | CMP_FAIL both | 40->11 / 48->11 | 0 / 3 (weak) |
| i06_include_in_module | a parameter `IP = DEF` included into the module | line -> EQUAL | 38->0 / 43->0 | 0 |
| b01_one_writer_pkg | one writer package (the importer's method takes an int) | EQUAL both, identical | 3 / 3 | 0 |
| b02_second_writer_other_enum | the second writer names another enum of the home | line both, identical | 13 / 15 | 0 |
| b03_two_classes_one_importer | two writer classes, one importer package, none in the home | line both, identical | 30 / 34 | 0 |

Coverage: of the 28 cells where golden moves the typedef across two writer
packages, the verified law reaches golden's holder table in 22 (both modes),
moves 6 toward golden with a residue (o03, c01, c03, w03, f05, i05), and
moves no holder away (away=0 in every cell). The 10 cells outside the shape
(one writer package, a writer outside the packages, a writer that is no
out-of-body or package subroutine of a second package, t03) keep the base's
bytes.

Before the fixes (rebased.bin) the same grid read gn > 0 on c01..c04, c06,
f01, f03, f05, i06, o02, all STRICT_EQUAL: the comparator excuses a span on
a named typedef reached through a reference when golden lists it elsewhere.
On the master's y01 the rebased binary moved one holder away from golden
(elab `c::zed::SDEF`: golden and base 18:29, rebased 27:30).

Not varied: two source files on the command line in both orders (the cell
runner takes one file; not measured), a `$unit` or class-scoped enum (not a
package typedef: outside the predicate), a generate scope (the implementer's
abstention g16 / g17, unchanged).

## Item 3: one rule or two at the boundary with pass 773

One writer package (b01, b02, b03, and pass 773's 54 cases): the law does
not select (`units775.size() > 1` fails), bytes are the base's. Two writer
packages: this law. A file included by two packages (i05) is two writer
packages: the law fires, 40 -> 11 holder keys toward golden; in elab three
weakly referenced function copies `b::shared_fn` (golden 2, base 0, verified
3, the parent chains of the copies hung at dead references); residue. A
file included into the module (i06): equal.

## Item 4: the three late corrections

(a) The § 241 exemption: every probe directory of passes 241, 265 and 285
(the laws at that site) is byte-identical with the switch on (in the 1990
above). (b) The included-file assignment: i01..i04 equal, i06 equal, i05 a
residue. (c) The k-th parameter of a name: it changes no binding. It chooses
which parameter object the drain reads `VpiImported` and the location from,
for the holder of a second param_assign of one name; it runs only inside the
drain (under R11U775_TIMELINE_OFF) and only for a typedef the law selected.
Pairs g12 / g18 of the implementer hold.

## Item 5: state

`g_done775` is gone; `timelineDone775()` in src/law/LawState.h, cleared at
the start of every drain. The § 241 file-scope vectors it stood beside are
cleared after their own use in finish241, so they were no precedent for a
set never cleared. Clones: 0 cells with an object neither golden nor the base
has in reached objects; parentless objects: the base's count in every cell.

## Item 6: the held-out cells (holder table keys, parse / elab)

| cell | verdict base -> verified | gp | rebased gn | verified gn | away |
|---|---|---|---|---|---|
| y01 | line -> STRICT_NOTEQUAL fullname (an import_typespec walk, not this law) | 158 / 191 | 29 / 26 (1 away, elab) | 9 / 9 | 0 |
| y02 | CMP_FAIL both | 152 / 168 | 35 / 28 | 20 / 15 | 0 |
| x01 (773) | CMP_FAIL both, bytes identical | 23 / 23 | 23 / 23 | 23 / 23 | 0 |
| x02 (773) | CMP_FAIL both | 108 / 121 | 50 / 55 | 54 / 59 | 0 |

y01's nine keys left: copies taken through a chain of two importers (the
module `leaf` imports c, which imports a and b) and the interface's own
parameter constants; x02's first difference stays the formal default's
ref_typespec (the implementer's next head).

## Item 7: --parent

`strictcmp.parent.bin --parent 3`, golden against base and against verified,
on every cell where uhdm-cmp reads the base equal (131 databases: the pass's,
my grid, the held-out cells): the count rises on none.

## The verifier laws

§ timelineRhsHolder775v: a constant copied from another parameter's value
keeps that parameter's param_assign as its parent in ours (a base defect:
golden parents it to its own param_assign). The drain read the holder from
the parent and gave `P = DEF`'s constant the import copy's moment. The fix
finds the param_assign whose right side the constant is. Pair: g01 / f01
(golden adds a constant at the last writer).

§ timelineImportPath775v: a copy taken through another importing package P
(vpiImported P). Of a home parameter it reads P's elaborated copy (golden
c04: `c::zed::DEF` 11:28 beside the direct copy's 17:31; c05 without
`import b::*` has only the direct one). Of P's own parameter or P's
subroutine it reads the moment of the package or class that holds the copy,
as a home copy does (golden c06 `c::MY` 20:29 / 26:32; c02 without the
parameter). Pairs: c05 / c04 and c02 / c06.

Each fix switched off on its cells (both modes): RHSHOLDER_OFF gives f01 and
f03 gn=1 again, IMPORTPATH_OFF gives c01 8, c02 6, c03 7, c04 8 / 7, c06 11.

## Residues (tools/probe/v11u775repro/cases/R)

| cell | first holder left (golden / verified) | base |
|---|---|---|
| c03_third_imports_b_only | `c::base::open::d` (a home subroutine copied through b only): 11:28 / 19:29 | declaration span |
| c01_third_imports_both_nowriter | one `work@top.DEF` copy through c's copy of b's copy: 11:28 / 19:29 | declaration span |
| f05_importer_own_param_ref | `b::MY = DEF` constant (ours shares one constant with the copy): 18:31 / 11:28 | declaration span |
| w03_importer_variable_only_between | `b::v` (a variable binds the object itself): 21:31 / 11:28 | declaration span |
| o03_program_importer | the program's typedef listing ours does not write (g14's head) | the same |
| i05_include_in_two_pkgs | 11 keys; 3 weakly referenced function copies | 40 keys |
| k07_home_class_import_copy | parse CMP_FAIL at another head; holders equal | |
| t03_unpacked_array_typedef | CMP_FAIL, the law does not fire | identical |
| b02, b03, k06, w04 | one writer package or a writer outside the packages: the law stands back | identical |

## Surelog bugs

None found.

## Gate prediction (written before the gate)

Stages probe, surelog, uhdm2rtlil, svtests on verified.bin.
- probe: `regressions=0`; CONVERSION: r11u176repro F3/s13_class_and_other_pkg,
  r11u216repro TW/w03, TW/w16, v11u219repro E/e11_pkg_decl_vs_name_order,
  r10uvm32repro t42a; only-fresh: the 31 cases of r11u775repro and the 26 of
  v11u775repro.
- surelog, uhdm2rtlil, svtests: `regressions=0`, no mover.
- content scan against the head's control: the five conversions, the 57
  fresh cases, r10uvm31repro t41a (toward golden, still CMP_FAIL), and the
  known noise (t07, the tnoc row, PATH_ONLY rows). No suite row, no UVM row.

## Gate

Stages probe, surelog, uhdm2rtlil, svtests on verified.bin; exit 0; golden
cache 7673 of 7675 runs.

| stage | regressions | conversions | changes | only-fresh |
|---|---|---|---|---|
| probe | 0 | 5 | 0 | 57 |
| surelog | 0 | 0 | 0 | 0 |
| uhdm2rtlil | 0 | 0 | 0 | 0 |
| svtests | 0 | 0 | 0 | |

Probe conversions: r10uvm32repro/t42a, r11u176repro F3/s13_class_and_other_pkg,
r11u216repro TW/w03 and TW/w16, v11u219repro E/e11_pkg_decl_vs_name_order:
the prediction, exactly. Fresh: the 31 + 26 cases.

Content scan against the head's control (strictcmp.bin): content moved 63 =
the 57 fresh cases, the 5 conversions, and r10uvm31repro/t41a (CMP_FAIL on
both; holder keys 26 / 37 -> 0 / 0, no new object: toward golden). Noise as
known: r11u123canon t07_nested_struct_dag16 and the sv-tests tnoc row read
RAW_STRICT_EQUAL. No suite row, no uhdm2rtlil row, no UVM row moved.

## Landing check (master, land-change 1a)

The pass lands in one gate with pass 774, on top of it. The
verified patch was moved onto the head plus pass 774 (which holds
a walk at another site of src/UhdmExporter.cpp); no conflict: the
merged file with pass 774's hunk taken out is the verifier's file
byte for byte, and src/law/LawState.h's change equals the
verifier's. On the landing binary (both passes), against the
landing binary of the head plus pass 774, both modes, every run of
our binary exits 0:

- The 57 equal cases of this pass (31 of the implementer, 26 of
  the verifier): the landing binary gives the verified binary's
  bytes on every one and all read STRICT_EQUAL in both modes.
- Two held-out cells of the master, `landing/z01` and `z02`, and
  the held-out cell of pass 773 of this shape (its `landing`
  cell with a derived class in a second package). All three move
  much nearer golden in both views (order-free distance, parse:
  3495 to 1286, 4898 to 896, 2200 to 1252; golden's objects
  missing 424 to 166, 651 to 74, 286 to 174). z01 reads
  STRICT_NOTEQUAL on the head (first field `line`) and on the
  landing binary (first field `fullname`, an import walk that is
  not this law's). The parentless enum typespec copies are the
  head's, each one placed at a span of the timeline (2, 6 and 5
  objects, the head's counts); golden has none without a parent.
  Named residues on z01: (a) the enum's copies number 82 against
  golden's 78 (the head: 26): the law gives a holder its own
  clone where the head shared one object, on four holders more
  than golden; (b) the struct's copies at the first writer's span
  under a ref_typespec number 2 (golden 19, the head 11): the head
  held every copy at that span, the law moves nine of them to the
  later spans, where golden holds 30 and ours now 12; which
  copies exist at all is the head's (33 of golden's 51). The
  verifier's holder table reads these as the cell's nine
  remaining holder rows, down from 158, none moved away from
  golden.
- 82 further held-out cells of passes 745 to 776 and seven pair
  cells of pass 750: the control's bytes in both modes.

### The landing gate

One full gate for passes 774 and 775 on the landing binary that
holds both: exit 0, no regression in any stage. This pass's
movers: five probe cases from STRICT_NOTEQUAL to EQUAL
(r10uvm32repro t42a, r11u176repro F3/s13_class_and_other_pkg,
r11u216repro TW/w03 and TW/w16, v11u219repro
E/e11_pkg_decl_vs_name_order) and its 57 cases fresh and EQUAL.
The other movers of the gate are pass 774's. Content scan against
the head's sweep: beside both passes' cases and conversions,
content moved in r10uvm31repro t41a (toward golden, still open:
this pass) and in the 21 open UVM rows of sv-tests (pass 774);
nowhere else.
