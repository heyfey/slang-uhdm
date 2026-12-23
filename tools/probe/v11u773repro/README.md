# v11u773repro: verifier of pass 773

Verdict on § clsOobEnumParamCloneFollows773: **ACCEPT-WITH-FIX**.

The fix is one verifier law, § clsOobEnumParamPkgIdentity773v (switch
`R11V773_PKGPARAMID_OFF`). It addresses an import copy of a package
parameter declared in a file the package INCLUDES (uvm_pkg's
`UVM_DEFAULT_PATH`). The law classified such a copy as the module's own
parameter, because the parameter's line lies outside the package's own
line range. The copy then got the elaborated object's span.

Where that went wrong:
- On urandom_1 and the 117 converted rows, that span equals golden's by
  accident.
- On 22 open uvm-examples rows it wrote uvm_reg_block.svh 293:27, which
  golden has on none of those copies.
- On cell Y/y01, golden reads 10:22 and the law wrote 13:21.

The strict comparator reads y01 STRICT_EQUAL both ways (see "The
comparator's span excuse" below).

Three of the implementer's clause pairs were restated on minimal pairs.
The law gained one boundary (definitions, not prototypes) and named
abstentions, each a place where golden also moves the copies and the
binary gives the base's bytes.

Base: the head cae201e5d plus pass 769 as verified. That local commit
equals the pushed head df6061609e; pass 771 is not in it. The
implementer's patch was moved onto it without conflict.

Binaries:
- base: the landing build of 769, md5 55b2d4eab8b2;
- the implementer's law on this base: 03c95932cd13;
- verified (the law plus the fix): 4118ea843715.

The comparator is the campaign's strict comparator built against UHDM
v1.96. Surelog never ran on a row: every golden of a row is the cached
one.

## 1. The 156 UVM rows of sv-tests

| verdict | base | implementer's law | verified |
|---|---|---|---|
| STRICT_EQUAL | 10 | 127 | 127 |
| pass uhdm-cmp, strict difference | 117 (all: `file` of enum_typespec `uvm_pkg::uvm_door_e`) | 0 | 0 |
| fail uhdm-cmp | 29 | 29 | 29 |

The 29 rows that fail uhdm-cmp (on the base and after) break down as:
- 10 at class_typespec `uvm_resource` 53:3 (pass 771's head);
- 10 at ref_typespec `<pkg>::uvm_re_match::retval`;
- 8 at packet_in or packet_out (pass 772's);
- 1 at `package uvm_pkg`.

No row loses ground.

The base's `--max 50` lists hold only `uvm_door_e` objects: 4 on
urandom_1, 12 on property-uvm, 4 on uvm_agent_class_0.

What the law does on the rows (law traces and dumps):
- The law fires on 146 rows: every row but the 10 that are equal on the
  base.
- The implementer's version classifies the copies of `UVM_DEFAULT_PATH`
  as OWN on every row. That parameter is declared in uvm_reg_model.svh,
  which uvm_pkg.sv includes.

Effect on chapter-18 dynamic-constraint-modification_0 (converted):
- golden: every work@top copy at uvm_reg_block.svh 2293:47;
- implementer: every one at 293:27;
- verified: the instance copies at 2293:47; the definition module's
  copies keep the base's 293:27.

Effect on uvm_messaging_example (open):
- golden: work@top and messaging_pkg copies at 2293:47;
- implementer: the work@top copies at 293:27;
- verified: the instance copies and messaging_pkg's at 2293:47; the
  definition module's copies keep the base's 293:27.

The 29 open rows still fail at their heads on the verified binary. Every
one moved bytes, and the moves are the `uvm_door_e` parameter copies
read above.

Determinism: urandom_1 written twice by the verified binary gives one md5.

Cost, measured with the two binaries alternating, twice each:

| case | base | verified |
|---|---|---|
| urandom_1 | 4.35 s and 4.38 s, 311.8 MB | 4.42 s and 4.36 s, 312.9 MB |
| BuildUVMPkg | 3.73 s | 3.45 s, the base's bytes |

The table sums (1954 s, 1413 s, 2021 s) were taken under loads of 9 to
17 and say nothing about the walk. The walk is one pass over all
objects, then over the enum typespecs once per moved typedef (16
typedefs on uvm_messaging_example).

## 2. Switch-off identity

The cells are the 13 D cells, the master's x01 and x02, the 59 V, 5 X
and 3 Y cells, in both views.
- With the implementer's law alone: 260 of 260 pairs are byte-identical
  to the base under `R11U773_OFF=1` and under
  `R11U773_OOBPARAMCLONE_OFF=1`.
- With the verified binary, on 81 cells in both views (648 pairs, all
  byte-identical):
  - `R11U773_OFF=1` and `R11U773_OOBPARAMCLONE_OFF=1` give the base's
    bytes;
  - `R11V773_OFF=1` and `R11V773_PKGPARAMID_OFF=1` give the
    implementer's bytes.

## 3. The attack grid (held out: tests/probe/v11u773repro/cases/V, X, Y)

Every cell is a minimal variation of D/d01: package `p`, a plain enum,
class `c` with one out-of-body formal, and a wildcard importer `top` that
creates `c`. Each fixed item of that template was flipped by a cell:

| axis | cells |
|---|---|
| the type | v01 struct, v02 vector, v03 alias, v04 alias as formal, v05 enum with a base type, v50 anonymous enum parameter |
| where the enum is declared | v06 in the class, v07 in $unit, v08 in the module |
| how the formal names it | v09 a body local only, v10 a default naming a constant, v11 the scoped formal `p::e_t`, v12 unpacked, v13 queue, v14 two formals of one enum, v15 two enums in one method, v16 output, v17 ref, v18 const ref |
| the method | v19 the constructor, v20 static, v21 a parameterized class, v22 pure virtual without definition, v23 after another class's definition, v24 a plain package function (the ground of law pkgEnumTfArgParamCloneFollows574) |
| order | v25 definitions reversed against the prototypes, v26 two classes' definitions interleaved |
| the writer's package | v27 and X/x1 to x5 (the master's x02 cut down one property at a time) |
| where the parameter is declared | Y/y01 in a file the package includes, Y/y02 in the package's file, Y/y03 the same text included in the module |
| the parameter | v28 localparam, v29 cast, v30 by another parameter, v31 an expression, v32 an unpacked array, v52 an int parameter by a cast to the enum, v53 `$bits`, v54 a type parameter, v56 a struct with an enum member, v58 a package variable beside it |
| the importer | v33 import by name, v34 no import (scoped read), v35 the parameter read, v36 a program, v37 a generate block, v38 a $unit class, v49 no class instance |
| own parameters | v39 a port, v40 a localparam, v41 in a generate-if, v42 overridden, v43 two instances with different overrides, v44 an uninstantiated module, v45 generate-for of three with sized and unsized literals, v46 an instance in a generate block, v47 an interface's own, v48 the module on the line where the package ends, v51 an own int localparam by a cast, v55 an own type parameter, v57 a module variable, v59 an own parameter read by a variable |

Each cell was judged in both views by:
- the strict comparator's full list of differences, golden against base
  and golden against patched (a difference on the patched side alone is
  a break candidate);
- object keys (kind, name, parent kind) above both golden's and the
  base's count;
- the parameter copies' spans read from the dumps, golden against base
  against patched;
- the exit status of our binary and of uhdm-dump.

On the verified binary:
- no cell has a new difference or a surplus key;
- every exit status is 0;
- `--parent 3` shows no rise on the 100 cell runs that uhdm-cmp reads
  equal on the base.

Placement:
- 41 cells read STRICT_EQUAL in both views and are under tests/probe
  (40 of V and X, and Y/y03).
- The rest are residues under tools/probe: the abstentions in CLAUSES,
  the cells that fail uhdm-cmp on the base alike, and y01 and y02.

Where y01 and y02 stand: their instance copies are right, but their
definition modules' copies are the base's (golden 10:22, ours 13:21),
excused by the comparator. D/d01 has the same: its definition module's
P reads 8:28 against golden's 10:22 on both binaries, and it reads
STRICT_EQUAL.

### x02: an abstention, decoded

The cuts x1 to x5:
- x1 (package a and a top with `base h`) converts;
- x2 (x1 without `virtual`) converts;
- x3 (plus package b with an IN-BODY derived method) converts;
- x4 (package b's derived method OUT OF BODY, naming `door_e`) gives the
  base's bytes;
- x5 (x4 without `extends`) gives the base's bytes.

So the word that decides is not `virtual` and not the derived class. It
is an out-of-body writer in a package other than the enum's. That sends
law tfArgClassMethodOrder176 into its `splitIn176 && splitOut176` branch,
which `continue`s before this law's hunk.

Golden on x4 moves much more than the module's copies:
- package a's own `DEF` reads 16:28 and 22:39;
- package b's copies read 16:28 and 24:31;
- the class copies read 14:39;
- work@top.DEF reads 24:31, the formal of `derived::open` in b.

The base keeps 2:3-6:12 on all of these. That is a cause of its own, for
a later pass.

The UVM rows convert because every out-of-body definition with a
`uvm_door_e` formal stands in uvm_pkg itself.

### What the walk re-spans

The walk visits every enum_typespec that has:
- the typedef's name;
- the declaration span still in place (the file included);
- a reference as its holder (or no parent, with exactly one reference).

Its anchor is the nearest ancestor that is neither a typespec nor a
reference. The walk re-spans the copy only if the anchor is:
- a parameter, or
- a constant or an operation directly under a param_assign.

The anchor must also stand under a module or interface instance, or in
an importing package other than the typedef's own.

Not re-spanned:
- a variable's copy (v57, v58);
- the listings themselves (excluded by identity);
- a deeper cast or `$bits` (v51 to v53, equal on both binaries);
- a struct member (v56, an abstention).

On x01 the law moves 10 copies, every one under a parameter or
param_assign value and equal to golden's span:
- top's P and Q;
- u0 and u1's LP (port, own: the prototype 25:34);
- MINE (own localparam: the constructor prototype 24:25);
- the instances' P and Q.

On x02 it moves none.

## 4. The twins (law pkgEnumTfArgParamCloneFollows574, pass 766)

All 309 cases of r11u574repro, v11u574repro, r11u766repro and
v11u766repro (618 runs, both views) give the base's bytes on the patched
binary.

Is it one rule? Not as written. One rule underlies all three: at design
end, a module's copy of a package parameter typed by a moved enum reads
the definition listing as the last package compile left it, and a
module's own parameter reads the elaborated object as the class compile
left it. Today it is written three times, once per writer: a package
function (574), a writer outside the package (766), and a class's
out-of-body definition (773). One design-final site could state it for
all three if it knew both listings' final spans.

## 5. The implementer's clause table, line by line

- d01/d02, d03/d01, d04/d08, d09/d04, d05/d01, d06/d01: each pair differs
  in the named property alone. Kept.
- d11/d10 varies two properties (task against function, formal against
  return type). Restated as d10/d01; a task formal is a form of the
  formal.
- d07/d12 named two cells on the same side: a coverage statement, not a
  boundary. Taken out; the holders are covered by v43, v46 and v47.
- d13/d09 varies two properties. Restated as d13/d01.

## 6. The comparator's span excuse

This is for the user's decision; the comparator is not changed here.

uhdm-cmp compares no spans at all. The strict comparator, in its
default mode (`--canon-fullname 4`), excuses a span difference. The site
is `fieldDiffers` in tools/uhdm-strictcmp/uhdm-strictcmp.cpp, the
`mode >= 4 && k >= 5 && k <= 9 && ctx && a.refRoot && b.refRoot`
branch, built by `PairCtx`. The excuse applies to a named typespec root
reached through a ref_typespec on both sides. A different span there is
equal when golden lists that object of ours (keyed by type, name and
span) at more than one span across the aligned walk, and ours is one of
them (the USE-SITE rule of law r11u129).

The cell is tools/probe/v11u773repro/cases/Y/y01_param_in_included_file
(a residue, not an equal case).

Golden's objects for `p::e_t`:
- id 5 at 13:21, hung at the module_inst (the module's typedef object);
- id 29 at 10:22 in package p;
- ids 48, 54, 59 and 91, four private copies at 10:22, each under a
  ref_typespec.

Ours (verified) for `p::e_t`:
- id 8 at 10:22 in package p;
- id 17 at 13:21 at the module_inst;
- id 64 at 10:22 under a ref_typespec.

The definition module's `P` and its param_assign (the walk's records
#58, #64 and #69) are bound in golden to copies at 10:22. In ours they
are bound to the shared object 17 at 13:21. Golden lists object 17's
position both at 13:21 (its own object 5) and at 10:22, so the three
records are excused. `--canon-fullname 3` (no span excuse) reads
STRICT_NOTEQUAL line with exactly those three records. The implementer's
binary wrote 13:21 on the instance copies too: five records, all
excused.

Counts with the excuse off (span records, `--canon-fullname 3`):

| | cells (162 runs, both views) | UVM rows STRICT_EQUAL on the implementer's binary (127) |
|---|---|---|
| STRICT_EQUAL by the default mode but with span records | implementer 77 runs, verified 77 runs | all 127, on the implementer's and on the verified binary |
| the implementer's law above the base | 0 | 0 (equal to the base's count on all 127) |
| verified above the implementer | 0 | 0 |
| verified below the implementer | 2 (y01, both views: 5 to 3) | 117 (the `uvm_door_e` rows) |

So:
- The implementer's 117 conversions were equal ONLY by the excuse. Its
  law moved the copies from the declaration 181:4 to 293:27, a span
  golden does not give those copies, and the excuse-off count did not
  fall on any row.
- With the verified fix the instance copies read golden's 2293:47, and
  the count falls on all 117.

What still differs with the excuse off on the 127 rows:
- the definition modules' copies (the base's 293:27, untouched by the
  law);
- the copies of many other UVM typedefs (`uvm_severity`,
  `uvm_core_state`, `uvm_object_wrapper`, ...).

The 10 rows the base already reads equal carry the same. The probe
cases of this pass and its twins (D/d01: the definition module's P at
8:28 where golden has 10:22) are equal under the same excuse.

## 7. Residues

The A lines of CLAUSES name them, with what golden writes. Other
residues:
- v10 (elaborated view): first strict field `fullname` after the law,
  `line` on the base, with no new difference. The default value's
  fullname was already wrong on the base.
- v31, v32, v34, v35, v41, v45, v50, v54, v59: uhdm-cmp fails on the
  base alike. Where the law moves their bytes, it moves them only toward
  golden.
- y01, y02: see section 3.

Surelog bugs: none found.

## 8. Gate and content scan

Prediction (written before the gate; the tree's baselines are the head
cae201e5d's, without 769):
- probe: regressions=0. The fresh rows, all EQUAL:
  - the 13 cases of r11u773repro;
  - the 41 of v11u773repro;
  - the 67 of r11u769repro and v11u769repro (the base's).
- surelog: no mover.
- uhdm2rtlil: no mover.
- svtests: regressions=0 and 117 conversions, the `uvm_door_e` rows of
  section 1. The baseline holds them as not equal; the base alone takes
  them to STRICT_NOTEQUAL, this pass to EQUAL.
- No other mover.

### Result

The gate ran on verified.bin (md5 4118ea843715), stages probe, surelog,
uhdm2rtlil and svtests. It exits 0.

| stage | regressions= line |
|---|---|
| probe | `regressions=0 conversions=0 changes=0 only-fresh=121 only-committed=0` |
| surelog | `regressions=0 conversions=0 changes=0 only-fresh=0 only-committed=0` |
| uhdm2rtlil | `regressions=0 conversions=0 changes=0 only-fresh=0 only-committed=0` |
| svtests | `regressions=0 conversions=117 changes=0` |

- probe: the 121 fresh rows (13 + 41 + 67) all read EQUAL.
- svtests: the 117 conversions are exactly the `uvm_door_e` rows of
  section 1, all DIFFERENT -> EQUAL.

Movers = the prediction.

### Content scan

Against control/base769, the sweep of this base:
- 60577 pairs differ in bytes;
- 60492 read STRICT_EQUAL (the sweep's work-directory path inside each
  database: harness noise);
- 2 read RAW_STRICT_EQUAL (the known t07 and tnoc rows);
- 54 are ONLY_SWEEP (the new cases: 13 of r11u773repro, 41 of
  v11u773repro);
- 29 read STRICT_NOTEQUAL. They are exactly the 29 open UVM rows of
  section 1.

The 117 converted rows are not in the scan: the gate keeps no database
for an EQUAL row. Their conversions are in the gate. No suite row and no
uhdm2rtlil row moved content, so no downstream verdict can move.

The 29 open rows, read against their own goldens:
- The only keys that change are enum_typespec `uvm_pkg::uvm_door_e`.
- The order-free key distance to golden falls on every row (for
  example 101 to 97 on uvm_messaging_example).
- Dumps of uvm_messaging_example: the instance copies and
  messaging_pkg's copies of `UVM_DEFAULT_PATH` now read golden's
  2293:47.

One key in 21 of the rows ends above golden's count: `uvm_door_e`
2293:47 under a module_inst, golden 0, base 0, verified 2. These are
the base's own two objects (the copy ours shares among an importer's
references and hangs at the instance, D/d13's shape). The base has them
at 181:4; the law re-spans them to the span golden gives every one of
those references. No object, parent or reference is added.

## Landing check (master, land-change 1a)

The verified patch was moved onto the head that holds pass 772
(landed after the verifier's base was made; it does not touch this
pass's source); no conflict, the line count of
src/UhdmExporter.cpp equals the patch's and its change equals the
verifier's tree line for line. On the landing binary, against the
landing binary of the head, both modes, every run of our binary
exits 0 and no Surelog log of a cell holds an error:

- The 54 equal cases of this pass (implementer's 13, verifier's
  41): the landing binary gives the verified binary's bytes on
  every one and all read STRICT_EQUAL in both modes.
- Two held-out cells of the master, `landing/z01` and `z02`. z01
  (three enums and a struct; the constructor, a function with a
  default and a ref formal, a task, a return type; a module with a
  parameter port instantiated twice; a top importing two
  parameters by name) stays not equal and moves nearer golden
  (order-free distance 867 to 779 parse, 881 to 793 elaborated;
  objects beyond golden 28 to 18 and 21 to 11); nothing above
  golden's and the control's count, nothing lost. z02 (the enum
  named by an out-of-body method of a derived class in a second
  package) gives the control's bytes: the split-writer abstention
  the verifier names (cells X x4, x5).
- 74 further held-out cells of passes 745 to 772 and seven pair
  cells of pass 750: the control's bytes in both modes.

### The landing gate

The full gate on the landing binary exits 0 with no regression in
any stage: probe (the 54 cases of this pass as fresh rows, all
EQUAL), surelog, uhdm2rtlil, downstream, svtests. In the sv-tests
stage 125 UVM rows move from STRICT_NOTEQUAL to EQUAL: the 117
rows of the `uvm_door_e` field and the 8 packet rows (which pass
`uhdm-cmp` since pass 772 and had the same field left). Content
scan against the head's sweep: beside the 54 fresh cases, content
moved in the 21 open UVM rows of sv-tests and nowhere else (read
by the verifier on each: only `uvm_door_e` keys change and the
distance to golden falls; they stay DIFFERENT at heads of other
passes); 8 open sv-tests rows are byte-identical but for the
sweep's work-directory path. (A converted row's database is not
kept by the sweep, so the scan does not list it; the gate does.)
